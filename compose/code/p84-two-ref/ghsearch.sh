#!/usr/bin/env bash
# p84 — repository channel. Pass 83 s"cross-region reading" 4: "The channel that pays for this
# industry is the repository, not the report." gh api search/repositories is the one GitHub API
# endpoint measured as WORKING in this session class (repos/{slug} and users/{login} are 403).
set -u
q="$1"; label="$2"
gh api -X GET search/repositories --raw-field q="$q" -f sort=updated -f per_page=30 \
  --jq '.total_count as $t | "TOTAL\t\($t)", (.items[] | [.full_name, (.license.spdx_id // "NONE"), (.stargazers_count|tostring), (.pushed_at|.[0:10]), ((.description // "") | .[0:95])] | @tsv)' \
  2>&1 | sed "s/^/${label}\t/"
