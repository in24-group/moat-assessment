#!/usr/bin/env bash
# ops-liveness.sh — is the operation actually running, or does it only exist in the repo?
#
# Usage: ops-liveness.sh [repo-root]
#
# Moat 8 ("hard to keep running") is scored on what is operated, not on what is
# written. A scheduler definition in the repo is build; a scheduler that fired this
# week is operation. This script gathers the evidence in one pass:
#   1. repo inventory — tracked files and lines by top-level directory
#   2. scheduler and worker definitions in the repo (cron, launchd, systemd, vercel
#      crons, GitHub Actions schedules, queue/worker entry points, Dockerfiles)
#   3. whether anything on this machine references the repo: loaded LaunchAgents
#      (macOS), user crontab, running processes
#   4. log files inside the repo (including git-ignored ones): last modified,
#      last line, and the spread of dates they cover
#   5. typed collections or models with no implementation (names declared in a
#      types file but with no matching model/schema file)
# Read-only. Prints paths and tails only; never prints secrets.
set -eu
ROOT="$(cd "${1:-.}" && pwd)"
cd "$ROOT"
hr () { printf '\n=== %s ===\n' "$1"; }

hr "1. Inventory (tracked files, lines, by top-level dir)"
if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "commit: $(git log -1 --format='%h %ad %s' --date=short 2>/dev/null | cut -c1-100)"
  echo "last 5 commit dates: $(git log -5 --format='%ad' --date=short | tr '\n' ' ')"
  git ls-files -z | tr '\0' '\n' | grep -Ev '(^|/)(node_modules|dist|build|\.next|vendor)/' \
    | awk -F/ '{d=(NF>1)?$1:"(root)"; c[d]++} END{for(k in c) printf "%6d  %s\n", c[k], k}' | sort -rn | head -20
else
  echo "(not a git repo)"; find . -maxdepth 1 -mindepth 1 -not -name '.*' | head -30
fi

hr "2. Scheduler / worker definitions in the repo"
git ls-files -co --exclude-standard 2>/dev/null | grep -Ei '(crontab|\.plist$|\.service$|\.timer$|vercel\.json|\.github/workflows/|Dockerfile|Procfile|fly\.toml|render\.yaml|launchd|scheduler|worker|cron|queue|heartbeat|watcher)' | head -40 || true
echo "-- schedule keys inside tracked config:"
git ls-files -co --exclude-standard 2>/dev/null | grep -Ei '\.(json|ya?ml|toml|plist)$' | grep -Ev '(^|/)(node_modules|\.next|dist)/|package-lock\.json' | tr '\n' '\0' | xargs -0 grep -nEi '"?(crons?"|schedule|StartCalendarInterval|StartInterval|cron:)' 2>/dev/null | cut -c1-160 | head -20 || true
echo "-- scheduler libraries in package manifests:"
grep -hoEi '"(node-cron|cron|agenda|bull|bullmq|bree|croner|pg-boss|celery|apscheduler|sidekiq|whenever)"' package.json */package.json requirements*.txt pyproject.toml Gemfile 2>/dev/null | sort -u || true

hr "3. On this machine: anything pointing at $ROOT"
if command -v launchctl >/dev/null 2>&1; then
  echo "-- LaunchAgents referencing the repo:"
  for p in ~/Library/LaunchAgents/*.plist; do
    [ -f "$p" ] || continue
    if grep -q "$ROOT" "$p" 2>/dev/null; then
      lbl="$(basename "$p" .plist)"
      state="$(launchctl print "gui/$(id -u)/$lbl" 2>/dev/null | grep -E 'state =|runs =|last exit code' | tr -s ' ' | tr '\n' ';')"
      echo "   $lbl  ${state:-(not loaded)}"
    fi
  done
fi
echo "-- crontab lines referencing the repo:"
crontab -l 2>/dev/null | grep -F "$ROOT" || echo "   (none)"
echo "-- running processes referencing the repo:"
pgrep -fl "$ROOT" 2>/dev/null | cut -c1-140 | head -10 || echo "   (none)"

hr "4. Log files in the repo (tracked or ignored): age and span"
export LC_ALL=C
find . -type f \( -name '*.log' -o -name '*.log.*' -o -name 'heartbeat*' \) -not -path '*/node_modules/*' -not -path '*/.next/*' -not -path '*/.git/*' -not -path '*/chrome*/*' -not -path '*/Profile*/*' 2>/dev/null | head -40 | while read -r f; do
  grep -Iq . "$f" 2>/dev/null || continue   # skip binary logs
  mod="$(stat -f '%Sm' -t '%Y-%m-%d %H:%M' "$f" 2>/dev/null || stat -c '%y' "$f" 2>/dev/null | cut -c1-16)"
  first="$(grep -oE '20[0-9]{2}-[0-9]{2}-[0-9]{2}' "$f" 2>/dev/null | head -1)"
  last="$(grep -oE '20[0-9]{2}-[0-9]{2}-[0-9]{2}' "$f" 2>/dev/null | tail -1)"
  echo "$f  modified $mod  dates ${first:-?}..${last:-?}"
  echo "   last: $(tail -1 "$f" 2>/dev/null | cut -c1-140)"
done
[ -z "$(find . -type f -name '*.log' -not -path '*/node_modules/*' 2>/dev/null | head -1)" ] && echo "   (no log files in the repo; check the hosting platform's logs instead)"

hr "5. Declared-but-unimplemented collections (interfaces without a model file; hint only, value types are expected here)"
types="$(git ls-files 2>/dev/null | grep -Ei '(^|/)types\.(ts|js|py)$' | head -5)"
models="$(git ls-files 2>/dev/null | grep -Ei '(^|/)(models?|schemas?)/' | sed -E 's#.*/##; s#\..*##' | tr 'A-Z' 'a-z' | sort -u)"
if [ -n "$types" ]; then
  for t in $types; do
    grep -oE '^export interface [A-Z][A-Za-z]+(Doc|Record|Row|Entity|Document)?' "$t" | awk '{print $3}' | while read -r n; do
      low="$(echo "$n" | tr 'A-Z' 'a-z')"
      echo "$models" | grep -qE "^${low}s?$" || echo "   $t: $n has no models/ or schemas/ file"
    done
  done | head -20
else
  echo "   (no types file found)"
fi
