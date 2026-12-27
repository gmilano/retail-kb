#!/bin/bash
# pass 66 probe battery — prints "count<TAB>query" for each declared probe.
# Every count comes from gh api search/repositories total_count, one call per query.
while IFS= read -r q; do
  [ -z "$q" ] && continue
  n=$(gh api -X GET search/repositories -f q="$q" -f per_page=1 --jq '.total_count' 2>/dev/null)
  printf '%s\t%s\n' "${n:-ERR}" "$q"
  sleep 2
done
