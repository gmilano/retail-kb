#!/usr/bin/env bash
# p80 prose_yield.sh — record the UNFILTERED yield of each mandated prose query,
# with stars, BEFORE any filtering. 80-P5 is sealed against this file.
set -uo pipefail
: > prose_yield.tsv
while IFS= read -r q; do
  gh api -X GET search/repositories -f q="$q" -f per_page=30 -f sort=stars \
    --jq ".items[] | [\"$q\",.full_name,(.stargazers_count|tostring),(.license.spdx_id // \"NO-LICENSE-FIELD\"),((.description // \"-\")[0:70])] | @tsv" 2>/dev/null >> prose_yield.tsv
  sleep 3
done < queries.txt
echo "rows: $(wc -l < prose_yield.tsv)"
