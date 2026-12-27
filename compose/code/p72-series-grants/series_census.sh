#!/usr/bin/env bash
# p72 series_census.sh — retrieve the FULL genpark-agentic-commerce series with metadata.
# 71-D3: NO sort= parameter. The default relevance order is not a measurement and is not
#        reported as one; only the SET and its per-repo fields are used.
# 71-D2: every call tests the PARSED field (.items|length), never the string body.
# Usage: ./series_census.sh <out.tsv>
set -uo pipefail
OUT="${1:-series.tsv}"
: > "$OUT"
total=$(gh api -X GET search/repositories -f q='user:Alpha-Park "genpark-agentic-commerce" in:name' \
        -f per_page=1 --jq '.total_count' 2>/dev/null)
case "$total" in ''|*[!0-9]*) echo "FATAL: total_count unparseable (71-D2)"; exit 2;; esac
echo "total_count=$total" >&2
for page in 1 2; do
  n=$(gh api -X GET search/repositories -f q='user:Alpha-Park "genpark-agentic-commerce" in:name' \
      -f per_page=100 -f page="$page" \
      --jq '.items[] | [.full_name, .default_branch, (.pushed_at|split("T")[0]), (.license.spdx_id // "NONE"), .stargazers_count, .size] | @tsv' \
      2>/dev/null | tee -a "$OUT" | wc -l)
  echo "page $page -> $n rows" >&2
  [ "$n" -eq 0 ] && break
done
echo "retrieved=$(wc -l < "$OUT") of total_count=$total" >&2
