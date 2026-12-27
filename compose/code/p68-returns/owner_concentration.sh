#!/bin/bash
# pass 68 — OWNER CONCENTRATION. Implements rule 68-R6.
#
# WHY THIS EXISTS
# ---------------
# `topic:reverse-logistics` returns 54 repositories. Six of its top TWENTY by stars
# belong to one account, `virbahu`, which holds 401 repositories, 94 of them pushed on
# 2026-03-20, ALL 4 KB, 91 of a 100-repo sample at 0 stars. A second account,
# `ishandutta2007`, holds 6,798 repositories of which 6,329 are named `Awesome-*`
# (93.1 %), and owns the #1 by stars of `topic:returns-management` -- at 2 stars.
#
# On a plane whose genuine star ceiling is 23 stars, a farm's 1 star is competitive.
# Star rank is a POPULATION statistic, and on a thin vertical the population is farms.
#
#   Run this BEFORE you read a star ceiling, not after you have published it.
#
# Pass 67's nomination for pass 68 named `virbahu/reverse-logistics-optimizer` as
# "the entire open-source answer this pass saw". It is one of 401.
#
# Usage: ./owner_concentration.sh 'topic:reverse-logistics' [more queries ...]
for q in "$@"; do
  enc=$(python3 -I -c "import urllib.parse,sys;print(urllib.parse.quote(sys.argv[1]))" "$q")
  j=$(gh api "search/repositories?q=${enc}&sort=stars&order=desc&per_page=20" 2>&1)
  if ! printf '%s' "$j" | head -c1 | grep -q '{'; then
    printf '=== %-32s API ERROR: %s\n' "$q" "$(printf '%s' "$j" | head -1 | cut -c1-80)"; continue
  fi
  printf '%s' "$j" | python3 -I -c "
import json,sys
from collections import Counter
d=json.load(sys.stdin); items=d.get('items',[])
print('=== %-32s total_count=%s  ranked=%d' % ('$q', d.get('total_count','?'), len(items)))
if not items:
    print('    EMPTY RESULT SET -- no verdict (a zero over an empty corpus is 68-D6)'); raise SystemExit
c=Counter(r['owner']['login'] for r in items)
for login,n in c.most_common(4):
    flag='  <-- FARM RISK' if n>=3 else ''
    print('    %-26s %2d/%d of top-%d = %5.1f%%%s' % (login,n,len(items),len(items),100*n/len(items),flag))
top=items[0]
print('    ceiling: %s  %d*  (owner holds %d of the top %d)' % (top['full_name'],top['stargazers_count'],c[top['owner']['login']],len(items)))
conc=sum(n for _,n in c.most_common(2))
print('    TOP-2-OWNER CONCENTRATION: %d/%d = %.1f%%  %s' % (conc,len(items),100*conc/len(items),
      '*** DO NOT PUBLISH THIS CEILING AS THE FIELD ***' if conc/len(items)>=0.3 else 'acceptable'))
"
done
