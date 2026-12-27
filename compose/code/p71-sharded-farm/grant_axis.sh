#!/bin/bash
# pass 71 -- THE GRANT AXIS at 6 spellings on the MEASURED default_branch.
#
# 70-R2 measured the 88-account factory at 100.0 % with NO grant file at these exact six
# spellings. 71-P4 asks what this KB's OWN published corpus scores on the same instrument,
# because a detector with no reading on the clean population is not a detector, it is an
# anecdote.
#
# TWO RULES THIS SCRIPT ENFORCES, both from this KB's own defect log:
#   * THE BRANCH IS MEASURED, NEVER ASSUMED. A hardcoded /main/ reports a false 404 on every
#     repository whose default branch is `master`, `trunk` or `develop`. Read from
#     `git ls-remote --symref`.
#   * THE STATUS IS READ FROM `curl -s -D -`, NEVER FROM `curl -sI`. On this session
#     `curl -sI` returns `HTTP/1.1 200 Connection Established` -- the PROXY's CONNECT reply,
#     not the origin's status -- so a pass that reads it sees 200 for everything, including
#     files that do not exist. 181-R1, reproduced for the 20th consecutive pass.
#     raw.githubusercontent.com is NOT 403 on this session, so the GET is the real probe.
#
# Usage: ./grant_axis.sh <slug> [slug ...]
set -u
SPELL='LICENSE LICENSE.md LICENSE.txt LICENCE COPYING LICENSE-MIT'
echo "# spellings probed: $SPELL"
echo "# branch: measured per repository via ls-remote --symref (never a hardcoded main)"
printf '%-62s %-9s %s\n' 'SLUG' 'BRANCH' 'GRANT FILES FOUND  [unit: repositories]'
n=0; none=0; unreach=0
for s in "$@"; do
  n=$((n+1))
  br=$(git ls-remote --symref "https://github.com/$s" HEAD 2>/dev/null | awk '/^ref:/{print $2}' | sed 's|refs/heads/||')
  if [ -z "$br" ]; then
    printf '%-62s %-9s %s\n' "$s" '-' 'UNREACHABLE/EMPTY (66-D3) -- excluded from the denominator'
    unreach=$((unreach+1)); continue
  fi
  hits=''
  for L in $SPELL; do
    c=$(curl -s -D - -o /dev/null "https://raw.githubusercontent.com/$s/$br/$L" 2>/dev/null | awk '/^HTTP/{s=$2} END{print s}')
    [ "$c" = "200" ] && hits="$hits $L"
  done
  if [ -z "$hits" ]; then printf '%-62s %-9s %s\n' "$s" "$br" '** NO GRANT FILE at 6 spellings **'; none=$((none+1));
  else printf '%-62s %-9s %s\n' "$s" "$br" "$hits"; fi
done
den=$((n-unreach))
echo "--- probed=$n  reachable(denominator)=$den  no-grant=$none  unreachable=$unreach"
[ "$den" -gt 0 ] && awk -v a="$none" -v b="$den" 'BEGIN{printf "--- NO-GRANT SHARE = %d/%d = %.1f %%   [unit: repositories]\n", a, b, 100*a/b}'
