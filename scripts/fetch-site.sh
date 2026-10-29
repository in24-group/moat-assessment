#!/usr/bin/env bash
# fetch-site.sh — pull a public website's standard pages into a folder so the
# moat assessment can read them and dead-moat-sweep.sh can grep them.
#
# Usage: fetch-site.sh <https://example.com> <outdir> [--max 40]
#
# Fetches the pages a defensibility assessment needs (home, pricing, about,
# terms, privacy, security/trust, docs, integrations, partners, customers,
# blog, changelog, status, careers), then up to --max URLs from the sitemap.
# Saves each as <outdir>/<slug>.html and writes <outdir>/MANIFEST.tsv with
# url, HTTP status, bytes, fetched-at (UTC). Read-only; sends a plain UA.
# Evidence from a fetched page is cited as "URL (fetched YYYY-MM-DD)".
# If this machine has no outbound network (a sandbox), use the host's
# web-fetch tool for the same list of paths and record the dates by hand.
set -u
URL="${1:?usage: fetch-site.sh <url> <outdir> [--max N]}"; OUT="${2:?outdir}"; MAX=40
[ "${3:-}" = "--max" ] && MAX="${4:-40}"
URL="${URL%/}"; mkdir -p "$OUT"; UA="Mozilla/5.0 (moat-assessment; read-only)"
PATHS=( "" pricing plans about company team terms terms-of-service tos legal privacy security trust compliance docs api developers integrations partners resellers affiliates customers case-studies testimonials blog changelog releases updates status careers jobs faq press contact sitemap.xml )
man="$OUT/MANIFEST.tsv"; printf 'url\tstatus\tbytes\tfetched_utc\tfile\n' > "$man"
fetch() { # $1 url  $2 slug
  local f="$OUT/$2.html" code
  code=$(curl -sL -m 25 -A "$UA" -o "$f" -w '%{http_code}' "$1" 2>/dev/null || echo 000)
  local bytes=0; [ -f "$f" ] && bytes=$(wc -c < "$f" | tr -d ' ')
  if [ "$code" = "200" ] && [ "$bytes" -gt 0 ]; then
    printf '%s\t%s\t%s\t%s\t%s\n' "$1" "$code" "$bytes" "$(date -u +%Y-%m-%dT%H:%MZ)" "$2.html" >> "$man"
    echo "200 $1 ($bytes bytes)"
  else
    rm -f "$f"; echo "$code $1"
  fi
}
for p in "${PATHS[@]}"; do slug="${p:-home}"; slug="${slug//\//_}"; fetch "$URL/$p" "$slug"; done
if [ -f "$OUT/sitemap.xml.html" ]; then
  n=0
  grep -oE '<loc>[^<]+</loc>' "$OUT/sitemap.xml.html" | sed -E 's#</?loc>##g' | while read -r u; do
    n=$((n+1)); [ "$n" -gt "$MAX" ] && break
    slug=$(printf '%s' "$u" | sed -E 's#^https?://[^/]+/?##; s#[^A-Za-z0-9._-]+#_#g; s#^$#home#')
    [ -f "$OUT/$slug.html" ] || fetch "$u" "sm_$slug"
  done
fi
echo; echo "manifest: $man ($(($(wc -l < "$man") - 1)) pages). Next: dead-moat-sweep.sh $OUT"
