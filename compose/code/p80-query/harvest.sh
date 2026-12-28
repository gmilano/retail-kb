#!/usr/bin/env bash
# p80 harvest.sh — topic-gated harvest (Pattern P78-1: select by TOPIC, not by keyword).
# Every query here is topic-gated; the prose queries mandated by the ingest task returned
# total_count=0 this pass and could not be harvested from at all (80-P5).
set -uo pipefail
: > harvest.tsv
while IFS= read -r q; do
  gh api -X GET search/repositories -f q="$q pushed:>2026-11-01" -f per_page=40 -f sort=updated \
    --jq ".items[] | [.full_name,(.stargazers_count|tostring),(.license.spdx_id // \"NO-LICENSE-FIELD\"),(.pushed_at[0:10]),((.description // \"-\")|gsub(\"[\\t\\n]\";\" \")|.[0:88])] | @tsv" 2>/dev/null >> harvest.tsv
  sleep 3
done < topics.txt
sort -u harvest.tsv -o harvest.tsv
echo "unique rows: $(wc -l < harvest.tsv)"
