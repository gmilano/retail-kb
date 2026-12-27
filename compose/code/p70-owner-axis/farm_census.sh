#!/bin/bash
# pass 70 — FARM CENSUS: the metric that catches a SHARDED farm.
#
# WHY THIS EXISTS
# ---------------
# 68-R6 says: measure top-2-owner concentration in the top 20 BEFORE reading a star
# ceiling, because on a thin vertical the population is farms. It was written against
# `virbahu` (401 repositories, 6 of one top-20) -- a CONCENTRATED farm.
#
# Pass 70 measured 10.0 % top-2 concentration on all three nominated retail-agent topics,
# the MINIMUM POSSIBLE for a 20-row ranking, and nearly booked it as a healthy field.
# Then `"skill suite derived from"` returned a population in which every repository sits
# under a DIFFERENT account holding about two repositories.
#
#   A SHARDED FARM SCORES BEST ON `owner_concentration.sh`. One repo per account per
#   vertical drives top-2 concentration to its floor BY CONSTRUCTION.
#
# So owner concentration cannot be the farm detector. What a factory cannot hide is that
# it RAN ONCE: the shared `pushed_at` DATE across accounts that have nothing to do with
# each other. This instrument prints that distribution, plus licence and owner spread.
#
# Usage: ./farm_census.sh '"skill suite derived from"' [more queries ...]
set -u
for q in "$@"; do
  enc=$(python3 -I -c "import urllib.parse,sys;print(urllib.parse.quote(sys.argv[1]))" "$q")
  : > /tmp/.fc.$$
  for p in 1 2 3 4; do
    gh api "search/repositories?q=${enc}&sort=stars&order=desc&per_page=100&page=${p}" 2>/dev/null >> /tmp/.fc.$$
    echo >> /tmp/.fc.$$
  done
  QUERY="$q" python3 -I -c "
import json,sys,os,re
from collections import Counter
items=[]; total=None
for line in open('/tmp/.fc.$$'):
    line=line.strip()
    if not line: continue
    try: d=json.loads(line)
    except Exception: continue
    if total is None: total=d.get('total_count')
    items.extend(d.get('items',[]))
seen=set(); u=[]
for r in items:
    if r['full_name'] not in seen: seen.add(r['full_name']); u.append(r)
print('=== %s   total_count=%s   retrieved=%d unique   [unit: repositories]' % (os.environ['QUERY'],total,len(u)))
if not u: print('    EMPTY -- no verdict (68-D6)'); raise SystemExit
owners=Counter(r['owner']['login'] for r in u)
days=Counter((r.get('pushed_at') or '')[:10] for r in u)
lics=Counter(((r.get('license') or {}).get('spdx_id') or 'NO GRANT FILE') for r in u)
print('    OWNERS: %d distinct for %d repositories = %.2f repos/owner   [unit: repos per login]'
      % (len(owners), len(u), len(u)/len(owners)))
print('    max repos held by any one owner: %d  -> top-2-owner share of the set: %.1f%%'
      % (owners.most_common(1)[0][1], 100*sum(n for _,n in owners.most_common(2))/len(u)))
d0,n0=days.most_common(1)[0]
print('    PUSH DATES: %d distinct; modal date %s holds %d/%d = %.1f%%   [unit: repos on one date]'
      % (len(days), d0, n0, len(u), 100*n0/len(u)))
for d,n in days.most_common(5): print('        %s  %4d' % (d,n))
print('    LICENCES (API badge, not bytes):')
for l,n in lics.most_common(6): print('        %-16s %4d = %5.1f%%' % (l,n,100*n/len(u)))
vert=Counter()
for r in u:
    m=re.search(r'-(ecommerce|retail|security|seo|datascience|devops|finance|healthcare|legal)\$', r['name'])
    vert[m.group(1) if m else '(other)'] += 1
print('    TRAILING VERTICAL TOKEN in the repo name:')
for v,n in vert.most_common(10): print('        %-12s %4d' % (v,n))
stars=sorted((r['stargazers_count'] for r in u), reverse=True)
print('    STARS: max=%d  median=%d  min=%d   [unit: stargazers]' % (stars[0], stars[len(stars)//2], stars[-1]))
"
  rm -f /tmp/.fc.$$
done
