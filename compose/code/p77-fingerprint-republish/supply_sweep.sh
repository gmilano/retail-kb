#!/usr/bin/env bash
# Pass 77 agent/repo supply sweep. Channel: gh api search/repositories (verified working this session).
# Emits TSV: slug, stars, pushed, license_spdx, description
set -u
OUT="${1:?usage: supply_sweep.sh OUTFILE}"
: > "$OUT"
QUERIES=(
  'agentic commerce in:name,description'
  'shopping agent in:name,description'
  'retail agent AI in:name,description'
  'ecommerce AI agent in:name,description'
  'agentic checkout in:name,description'
  'universal commerce protocol in:name,description'
  'agent payments protocol in:name,description'
  'store associate AI in:name,description'
  'planogram shelf AI in:name,description'
  'merchandising agent in:name,description'
  'price optimization agent in:name,description'
  'product catalog agent in:name,description'
)
for q in "${QUERIES[@]}"; do
  for page in 1 2; do
    gh api -X GET search/repositories \
      -f q="$q pushed:>2026-06-01" -f sort=stars -f order=desc \
      -f per_page=100 -f page="$page" \
      --jq '.items[] | [(.full_name|ascii_downcase), .stargazers_count, (.pushed_at|.[0:10]), (.license.spdx_id // "NONE"), ((.description // "")|gsub("[\t\n\r]";" ")|.[0:110])] | @tsv' \
      >> "$OUT" 2>/dev/null
    sleep 2
  done
done
sort -u -t$'\t' -k1,1 "$OUT" -o "$OUT"
echo "rows: $(wc -l < "$OUT")"
