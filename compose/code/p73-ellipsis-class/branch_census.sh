#!/usr/bin/env bash
# p73 branch_census.sh — get default_branch + stars + pushed_at + badge licence for a slug
# list, using BATCHED `repo:` queries on search/repositories.
#
# WHY BATCHED SEARCH AND NOT repos/{slug}:
#   `gh api repos/{slug}` is HTTP 403 on this session ("GitHub access to this repository is
#   not enabled for this session") — 22nd consecutive pass. search/repositories accepts up to
#   ~40 `repo:` qualifiers per query and returns default_branch, so one query replaces 40
#   refused calls.
#
# 71-D3: items are read UNSORTED, in the order the API returns them.
# 72-D4: slugs the API does NOT return are PRINTED BY NAME to a second file, never counted.
#
# Usage: ./branch_census.sh <slugs.txt> <out.tsv> <notreturned.txt> [batch]
# Output TSV: slug  default_branch  stars  pushed_at  badge_spdx
set -uo pipefail
IN="${1:?}"; OUT="${2:?}"; MISS="${3:?}"; BATCH="${4:-40}"
: > "$OUT"
total=$(wc -l < "$IN"); n=0
while read -r -a chunk; do
  q=""; for s in "${chunk[@]}"; do q+="repo:$s "; done
  gh api -X GET search/repositories -f q="$q" -f per_page=100 \
    --jq '.items[] | [.full_name,.default_branch,.stargazers_count,.pushed_at,(.license.spdx_id // "NONE")] | @tsv' \
    >> "$OUT" 2>/dev/null
  n=$((n+${#chunk[@]}))
  echo "batched $n/$total" >&2
  sleep 2
done < <(xargs -n "$BATCH" < "$IN")
# 72-D4: name the shortfall, do not count it
cut -f1 "$OUT" | sort -uf > "$OUT.seen"
sort -uf "$IN" | comm -23 - "$OUT.seen" > "$MISS"
echo "returned=$(cut -f1 "$OUT" | sort -u | wc -l) not_returned=$(wc -l < "$MISS") of $total" >&2
