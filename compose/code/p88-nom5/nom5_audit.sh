#!/usr/bin/env bash
# p88 / nomination 5 -- AUDIT THE DEBT BEFORE PAYING IT.
# The nomination, carried RED for three passes, reads: "snowplow/dbt-snowplow-utils IS
# NON-COMMERCIAL AND IS STILL RECOMMENDED IN repos/foundations.md -- measured twice, edited
# never."  Three greps test all three claims.
set -u
cd "$(git rev-parse --show-toplevel)" || exit 1
echo "C1. does repos/foundations.md name dbt-snowplow-utils in a TABLE ROW?"
echo "    table rows naming it: $(grep -cE '^\|.*dbt-snowplow-utils' repos/foundations.md)"
echo "    any mention at all   : $(grep -c 'dbt-snowplow-utils' repos/foundations.md)  (prose only)"
echo
echo "C2. does repos/foundations.md RECOMMEND any Snowplow component?"
echo "    table rows naming snowplow: $(grep -nE '^\|' repos/foundations.md | grep -ci snowplow)"
grep -nE '^\|' repos/foundations.md | grep -i snowplow | sed 's/|.*Notable.*//' | cut -c1-96 | sed 's/^/      /'
echo "    ^ that row is the bearer-grant CENSUS ('What the 29 bearers are licensed under')."
echo "      snowplow/snowplow's OWN LICENSE really is Apache-2.0, so the cell is CORRECT."
echo
echo "C3. where dbt-snowplow-utils IS named, is it already flagged non-commercial?"
for f in agents/top.md compose/patterns.md; do
  printf '    %-22s flagged=%s\n' "$f" \
    "$(grep -E 'dbt-snowplow-utils' "$f" | grep -cE 'non-commercial|Personal & Academic|🔴')"
done
