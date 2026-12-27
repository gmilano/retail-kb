#!/usr/bin/env bash
# p72 boundary_probe.sh — THE NAMED BOUNDARY, as nominated by pass 71 §9.
# Draws non-commerce genpark-* repositories and probes them for the 643-byte
# commerce template, to answer: does that body appear OUTSIDE agentic-commerce?
# 67-D5: the sample is drawn by deterministic STRIDE in code, never hand-picked.
# 71-D3: no sort=.
set -uo pipefail
POOL="${1:-pool.tsv}"; STRIDE="${2:-10}"
: > "$POOL"
for page in $(seq 1 10); do
  n=$(gh api -X GET search/repositories -f q='user:Alpha-Park genpark in:name' \
      -f per_page=100 -f page="$page" \
      --jq '.items[] | select(.name | test("genpark-agentic-commerce") | not)
            | [.full_name, .default_branch, (.pushed_at|split("T")[0])] | @tsv' \
      2>/dev/null | tee -a "$POOL" | wc -l)
  echo "page $page -> $n non-commerce rows" >&2
  [ "$n" -eq 0 ] && break
done
echo "pool=$(wc -l < "$POOL") non-commerce genpark-* repositories retrieved" >&2
awk -v s="$STRIDE" 'NR % s == 1' "$POOL"
