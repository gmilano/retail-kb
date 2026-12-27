#!/bin/bash
# pass 66 — ranked results for one query. Args: <sort> <n> <query...>
S="$1"; N="$2"; shift 2
gh api -X GET search/repositories -f q="$*" -f sort="$S" -f order=desc -f per_page="$N" \
  --jq '.items[] | [.full_name, (.stargazers_count|tostring), (.license.spdx_id // "NONE"), .default_branch, (.pushed_at|.[0:10]), ((.description // "")|.[0:95])] | @tsv' 2>/dev/null
