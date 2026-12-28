#!/usr/bin/env bash
# p79 control.sh — pays nomination 1 of pass 78: a POSITIVE/NEGATIVE control on SEARCH QUERIES.
# 78-D2 was caught by eye, not by an instrument. This is the instrument.
#   POSITIVE: the query must return a repo this KB has ALREADY published as retail.
#   NEGATIVE: the query must NOT return a repo this KB knows is non-retail.
# Exit non-zero if either control fails, so a query is never trusted on its own say-so.
set -uo pipefail
q="$1"; pos="$2"; neg="${3:-torvalds/linux}"
out=$(gh api -X GET search/repositories -f q="$q" -f per_page=100 --jq '.items[].full_name' 2>/dev/null)
n=$(printf '%s\n' "$out" | grep -c . )
hit_pos=$(printf '%s\n' "$out" | grep -ixc "$pos" || true)
hit_neg=$(printf '%s\n' "$out" | grep -ixc "$neg" || true)
printf 'query: %s\n  returned: %s\n  POSITIVE %-42s -> %s\n  NEGATIVE %-42s -> %s\n' \
  "$q" "$n" "$pos" "$([ "$hit_pos" -gt 0 ] && echo PRESENT || echo ABSENT)" \
  "$neg" "$([ "$hit_neg" -eq 0 ] && echo 'correctly absent' || echo 'LEAKED')"
[ "$hit_pos" -gt 0 ] && [ "$hit_neg" -eq 0 ]
