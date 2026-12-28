#!/usr/bin/env bash
# p85 — gh api search/repositories is the channel measured as WORKING (gh api repos/{slug} is 403).
# 84-D3: a 4-term AND query returned total_count=0 over a field of 523. Queries here are 2 terms max,
# and EVERY query prints its own total_count as a positive control on the field's existence.
set -u
q="$1"; n="${2:-12}"
echo "### QUERY: $q"
gh api -X GET search/repositories -f q="$q" -f sort=updated -f order=desc -f per_page="$n" \
  --jq '"total_count=\(.total_count)"' 2>&1 | head -1
gh api -X GET search/repositories -f q="$q" -f sort=updated -f order=desc -f per_page="$n" \
  --jq '.items[] | [.full_name, (.license.spdx_id // "NONE"), (.stargazers_count|tostring), (.pushed_at[0:10]), ((.description // "-")[0:95])] | @tsv' 2>&1
