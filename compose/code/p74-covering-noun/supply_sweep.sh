#!/usr/bin/env bash
# p74 supply_sweep.sh -- 74-P10: does the retail-agent supply sweep still yield?
# Bar: >=100 stars, pushed within 30 days, NOT already a published slug at ece7ff3.
set -u
: > sweep_raw.tsv
for q in "retail AI agent" "agentic commerce" "retail agent shopping" \
         "ecommerce AI agent" "order management retail" "retail forecasting AI"; do
    gh api -X GET search/repositories \
        -f q="${q} pushed:>2026-11-27 stars:>=100" -f sort=updated -f per_page=50 \
        --jq '.items[]|[.full_name,.stargazers_count,.pushed_at[0:10],(.license.spdx_id//"NONE"),(.description//"")[0:95]]|@tsv' \
        >> sweep_raw.tsv 2>/dev/null
done
sort -u sweep_raw.tsv -o sweep_raw.tsv
echo "raw hits (deduped) = $(wc -l < sweep_raw.tsv)"
