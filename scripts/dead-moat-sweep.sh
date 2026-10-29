#!/usr/bin/env bash
# dead-moat-sweep.sh — find defensibility language in a repo that the ten-moat
# frame treats as dead or as a head start, so each hit can be re-labelled.
#
# Usage: dead-moat-sweep.sh [repo-root] [--all]
#   Default: docs and copy only (md, txt, html, mdx, rst, json, yaml).
#   --all:   also search source files for the DEAD and MOATWORD classes
#            (HEADSTART and POSTURE stay docs-only: "whitespace" and
#            "does not exist" in code are never market claims).
#   In a git repo only tracked and untracked-but-not-ignored files are searched,
#   so build output, runtime data, browser profiles and logs never appear.
#   Outside git it falls back to a directory walk with a fixed exclusion list.
#   Prints file:line:text for every hit, grouped by class, then a count per class.
#
# Classes:
#   DEAD      words Walling names as no-longer-protective
#   HEADSTART first-mover / whitespace language (a head start, not a moat)
#   GUESS     incumbent-roadmap guesses used as a defence (moat 10's trap: only
#             "they cannot without cost X to themselves" counts)
#   POSTURE   "differentiated", "unique", "secret sauce" (product language, not a moat)
#   MOATWORD  every use of the word "moat" itself, to check each is stated in the frame
#
# Large registers and audit logs (VALIDATION.md, AUDIT-*.md, decision logs) produce
# many hits that are quotations or already re-labelled. Read standing documents and
# outward material first; treat register hits as context.
set -eu

ROOT="${1:-.}"
MODE="${2:-}"

DOC_EXT='md|txt|html|mdx|rst|json|yaml|yml'
CODE_EXT='ts|tsx|js|jsx|py|go|rs|swift|kt|java|rb'

EXCLUDES=(--exclude-dir=node_modules --exclude-dir=.git --exclude-dir=dist --exclude-dir=build --exclude-dir=.next --exclude-dir=.nuxt --exclude-dir=vendor --exclude-dir=.graphify --exclude-dir=coverage --exclude-dir=.memsearch --exclude-dir=.claude --exclude-dir=.memory --exclude-dir=cache --exclude-dir=.cache --exclude-dir=.turbo --exclude-dir=.venv --exclude-dir=__pycache__ --exclude-dir=data --exclude-dir=logs --exclude='*.log' --exclude='*.jsonl' --exclude='*.min.js' --exclude='*.lock' --exclude='package-lock.json')

IN_GIT=0
if git -C "$ROOT" rev-parse --is-inside-work-tree >/dev/null 2>&1; then IN_GIT=1; fi

# files matching an extension regex, newline-separated
file_list () {
  local ext="$1"
  if [ "$IN_GIT" = 1 ]; then
    git -C "$ROOT" ls-files -co --exclude-standard -z \
      | tr '\0' '\n' \
      | grep -Ei "\.(${ext})$" \
      | grep -Ev '(^|/)(node_modules|\.git|dist|build|\.next|vendor|coverage|\.memsearch|\.claude|\.graphify)/' \
      | grep -Ev '(package-lock\.json|\.min\.js|\.lock)$' \
      | sed "s|^|$ROOT/|" || true
  fi
}

sweep () {
  local label="$1"; shift
  local pattern="$1"; shift
  local include_code="$1"; shift
  local ext="$DOC_EXT"
  if [ "$include_code" = "code" ] && [ "$MODE" = "--all" ]; then ext="${DOC_EXT}|${CODE_EXT}"; fi
  echo "=== $label ==="
  local out
  if [ "$IN_GIT" = 1 ]; then
    out="$( { file_list "$ext" | tr '\n' '\0' | xargs -0 grep -niE -- "$pattern" 2>/dev/null || true; } | cut -c1-240 )"
  else
    local globs=()
    for e in $(echo "$ext" | tr '|' ' '); do globs+=(--include="*.$e"); done
    out="$(grep -rniE "${EXCLUDES[@]}" "${globs[@]}" -- "$pattern" "$ROOT" 2>/dev/null | cut -c1-240 || true)"
  fi
  if [ -n "$out" ]; then printf '%s\n' "$out"; fi
  echo "--- $(printf '%s' "$out" | grep -c . || true) hit(s)"
  echo
}

sweep "DEAD — features, code, integrations, switching costs, UX" \
  "unique feature|killer feature|years of (development|effort|work)|complex(ity)? (of|in) (the|our) code|clever code|proprietary (code|algorithm|engine)|our integrations?|integration breadth|integrates with (any|every|all)|\bany data (source|subscription|vendor)|switching cost|\block-?in\b|\bstick(y|ier|iest|iness)\b|users? (are|is) invested|invested (effort|time)|familiar(ity)? (ux|ui|interface)|hard to (build|replicate|copy|clone|reproduce)" code

sweep "HEADSTART — first-mover and whitespace language" \
  "first[- ]mover|first to market|no ?body (has|does|offers|ships|sells|found|is doing|has built|else)|no (one|product|software|tool|vendor) (exists|does|offers|found|combines|has built|is doing)|not found (anywhere|combining)|found combining|does ?n[o']t exist (yet|today|anywhere)?\b.*(product|software|tool|market)|there (are|is) none|\bunoccupied\b|white ?space (in|market|confirmed)|empty (globally|market)|\buntapped\b|\bgreenfield\b|never been (a|done)|blue ocean|ahead of (the market|everyone|competitors)" docs

sweep "POSTURE — differentiation words used as defence" \
  "\bdifferentiat(or|ed|ion)\b|secret sauce|unique(ly)? (positioned|placed|able|value)|our edge|competitive (edge|advantage)|\bdefensib(le|ility)\b|barrier(s)? to entry|\busp\b|unique selling" docs

sweep "GUESS — incumbent-roadmap guesses used as defence (moat 10 trap)" \
  "outside their (model|scope|focus|remit)|(structural )?incentive (is )?(low|weak|lacking)|nothing indicates|no sign(s)? (they|it|of)|unlikely to (ship|build|enter|bother)|won'?t bother|not (their|a) priority|(they|it) (would|will) never (ship|build|do)|too (small|niche) for (them|a platform|an incumbent)|not on (their|its) roadmap|has(n't| not) shown (any )?interest" docs

sweep "MOATWORD — every use of 'moat'" \
  "\bmoats?\b" code
