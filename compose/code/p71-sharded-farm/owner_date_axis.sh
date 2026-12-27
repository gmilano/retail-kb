#!/bin/bash
# pass 71 -- THE DATE AXIS, PER OWNER. The detector 70-R1 proved owner_concentration.sh lacks.
#
# 68-R6 counts how many repositories ONE owner holds in a top-20. A sharded farm defeats it
# by construction: one repository per account per vertical drives top-2 share to its FLOOR
# (the 88-account factory scored 2.3 %, the BEST in this KB's history). What a factory cannot
# hide is that it RAN ONCE -- 88 unrelated accounts sharing one `pushed_at` date.
#
# 71-P3 supplies the null this detector needs: over 814 of this KB's own resolved published
# slugs the modal calendar date holds 5.77 % (391 distinct dates). So a high single-date
# share is a real signal and not an artefact of everyone pushing on the same Tuesday.
#
# CHANNEL: `gh api users/{login}` and `gh api repos/{slug}` are both 403 on this session.
# `search/repositories -f q=user:<login>` is NOT, and returns pushed_at per repository.
#
# 70-D4 IS THE TRAP THIS SCRIPT IS WRITTEN AGAINST. Pass 70's farm bar was "owner holds
# >= 100 repositories" and it selected FOR legitimacy: aws-samples (9,741 repos, 0 % at zero
# stars) satisfied it while each factory account, holding ONE repository, did not. Repository
# COUNT is not the axis. The axis is the DATE, crossed with the zero-star share.
#
# Usage: ./owner_date_axis.sh <login> [login ...]
set -u
printf '%-26s %7s %7s  %-12s %7s %8s  %s\n' 'OWNER' 'REPOS' 'SAMPLE' 'MODAL DATE' 'SHARE' '0-STAR' 'READ [unit: repositories]'
for o in "$@"; do
  # 71-D3, FOUND BY THIS PASS IN THIS SCRIPT: `-f sort=updated` was here and it
  # INFLATES the date-share metric by returning the 100 MOST RECENTLY UPDATED repositories,
  # which cluster on recent dates BY CONSTRUCTION. Measured on the same accounts, same day:
  #     Alpha-Park  sort=updated 100.0 %  ->  unsorted 11.0 %   (9.1x)
  #     aws-samples sort=updated  31.0 %  ->  unsorted  6.0 %   (5.2x)
  #     Shopify     sort=updated  26.0 %  ->  unsorted  5.0 %   (5.2x)
  # It inflated MOST on the account that most looks like a farm, which is the 70-D4 shape
  # exactly: a metric that selects for the answer you went looking for. The sort is REMOVED.
  j=$(gh api -X GET search/repositories -f q="user:$o" -f per_page=100 2>/dev/null)
  tot=$(printf '%s' "$j" | jq -r '.total_count // 0')
  [ "${tot:-0}" = "0" ] && { printf '%-26s %7s %7s  %-12s %7s %8s  %s\n' "$o" '0' '0' '-' '-' '-' 'no repositories returned (68-D6: no verdict)'; continue; }
  dates=$(printf '%s' "$j" | jq -r '.items[].pushed_at' | cut -dT -f1)
  n=$(printf '%s\n' "$dates" | grep -c .)
  md=$(printf '%s\n' "$dates" | sort | uniq -c | sort -rn | head -1)
  mc=$(printf '%s' "$md" | awk '{print $1}'); mv=$(printf '%s' "$md" | awk '{print $2}')
  zs=$(printf '%s' "$j" | jq -r '.items[].stargazers_count' | awk '$1==0{z++} END{print z+0}')
  printf '%-26s %7s %7s  %-12s %6.1f%% %7.1f%%  %s\n' "$o" "$tot" "$n" "$mv" \
     "$(awk -v a="$mc" -v b="$n" 'BEGIN{print 100*a/b}')" \
     "$(awk -v a="$zs" -v b="$n" 'BEGIN{print 100*a/b}')" \
     "q=user:$o"
done
