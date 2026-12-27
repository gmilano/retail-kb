#!/usr/bin/env bash
# p75 supply_sweep.sh -- the >=100 star / pushed-in-30-days sweep.
#
# 75-D4, fixed here and recorded: the first run of this sweep used
# `in:name,description,readme`.  A README match is matched by every awesome-list
# that MENTIONS the term, so 40 of 47 hits were curated lists -- `public-apis`
# at 506,644 stars came back for "shopping agent".  A README is not a subject.
# The qualifier is now `in:name,description` and the set is PRINTED (72-D1).
set -u
QUERIES="agentic+commerce retail+agent ecommerce+agent shopping+agent \
commerce+protocol retail+inventory+ai point+of+sale+ai product+catalog+ai \
merchant+agent checkout+agent"
echo "# queries ($(echo $QUERIES | wc -w)), in:name,description only: $QUERIES" >&2
for q in $QUERIES; do
    gh api -X GET search/repositories \
      -f q="$(echo "$q" | tr '+' ' ') in:name,description pushed:>2026-11-27 stars:>=100" \
      -f sort=stars -f per_page=20 \
      --jq ".items[] | \"$(echo "$q" | tr '+' ' ')\t\(.full_name)\t\(.stargazers_count)\t\(.license.spdx_id // \"null\")\t\(.pushed_at[0:10])\t\(.default_branch)\t\((.description // \"\") | gsub(\"\t\";\" \") | .[0:110])\"" 2>/dev/null
done | sort -t$'\t' -k3 -rn | awk -F'\t' '!seen[$2]++'
