#!/usr/bin/env bash
# p80 control2.sh — control.sh (p79) with the PRECONDITION it was missing.
# 80-D1: control.sh's positive check conflates "the query is imprecise" with "the
# positive slug is not tagged with the queried topic". A failing positive control
# cannot distinguish the two, and pass 79's README read one as the other.
# This version ASSERTS the precondition first and says PRECONDITION-FAILED instead
# of blaming the query.
set -uo pipefail
q="$1"; pos="$2"; neg="${3:-torvalds/linux}"
# precondition: does the positive slug actually satisfy the query's own qualifiers?
pre=$(gh api -X GET search/repositories -f q="repo:$pos $q" -f per_page=1 --jq '.total_count' 2>/dev/null)
printf 'query: %s\n  positive control: %s\n' "$q" "$pos"
if [ "${pre:-0}" = "0" ]; then
  printf '  🔴 PRECONDITION-FAILED: %s does not satisfy the query qualifiers.\n' "$pos"
  printf '     This says NOTHING about the query. Pick a positive control that does.\n'
  exit 2
fi
printf '  precondition: OK (%s satisfies the qualifiers)\n' "$pos"
out=$(gh api -X GET search/repositories -f q="$q" -f per_page=100 --jq '.items[].full_name' 2>/dev/null)
n=$(printf '%s\n' "$out" | grep -c . )
hit_pos=$(printf '%s\n' "$out" | grep -ixc "$pos" || true)
hit_neg=$(printf '%s\n' "$out" | grep -ixc "$neg" || true)
printf '  returned: %s\n  POSITIVE -> %s\n  NEGATIVE %-22s -> %s\n' \
  "$n" "$([ "$hit_pos" -gt 0 ] && echo PRESENT || echo 'ABSENT (query IS imprecise or ranks it out of 100)')" \
  "$neg" "$([ "$hit_neg" -eq 0 ] && echo 'correctly absent' || echo LEAKED)"
[ "$hit_pos" -gt 0 ] && [ "$hit_neg" -eq 0 ]
