#!/usr/bin/env bash
# p80 meta.sh — stars, default branch, archived, API license field for every member of D80.
# gh api repos/{slug} is 403 for this session (4th pass), so metadata comes from
# search/repositories with the repo: qualifier, which returns the same repo object.
set -uo pipefail
: > meta.tsv
while read -r slug; do
  out=$(gh api -X GET search/repositories -f q="repo:$slug" -f per_page=1 \
        --jq '.items[] | [.full_name,.default_branch,.stargazers_count,.archived,(.license.spdx_id // "NO-LICENSE-FIELD"),.pushed_at] | @tsv' 2>/dev/null)
  if [ -z "$out" ]; then
    printf '%s\tNOT-REACHABLE\t-\t-\t-\t-\n' "$slug" >> meta.tsv
  else
    printf '%s\n' "$out" >> meta.tsv
  fi
  sleep 2
done < population.txt
cat meta.tsv
