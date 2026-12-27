#!/bin/bash
# pass 70 — THE OWNER AXIS. Implements pass 69 section 9's nominated probe set.
#
# WHY THIS EXISTS
# ---------------
# 69-P1 was refuted at the SLUG level (1 already / 18 new) and inverted at the OWNER
# level (6 of 7 owners already present). The spine check matches slugs; the continuity
# on these planes is at the owner. This instrument measures the owner.
#
# 70-D? WARNING, CHANNEL: `gh api users/{login}` and `gh api repos/{slug}` are HTTP 403
# on this session ("GitHub access to this repository is not enabled for this session"),
# for the 19th consecutive pass. The repository COUNT is therefore taken from
# `search/repositories?q=user:<login>` total_count, which is a SEARCH index figure and
# can lag a fresh account. The unit is printed beside every number, per 69-R0.
#
# Per owner it prints, each with its UNIT:
#   - repositories (search index total_count)
#   - largest single-day pushed_at share over a <=100-repo sample      [unit: repos/day]
#   - share of that sample at 0 stars                                  [unit: % of sample]
# The zero-source-file share is a separate instrument (manifest_probe.sh) because it
# needs a network fetch per repository, not per owner.
#
# A FARM is not defined here. The figures are printed and the reader decides; 68-R6 only
# says measure concentration BEFORE reading a ceiling, not what the threshold is.
#
# Usage: ./owner_axis.sh asgard-ai-platform hmmhmmhm ...
set -u
printf '%-26s %9s %28s %18s\n' OWNER REPOS 'BIGGEST ONE-DAY PUSH' '0-STAR SHARE'
printf '%-26s %9s %28s %18s\n' '----- [unit: login]' '[repos]' '[repos on one date / sample]' '[% of sample]'
for o in "$@"; do
  j=$(gh api "search/repositories?q=user%3A${o}&sort=pushed&order=desc&per_page=100" 2>&1)
  if ! printf '%s' "$j" | head -c1 | grep -q '{'; then
    printf '%-26s %9s   API ERROR: %s\n' "$o" '?' "$(printf '%s' "$j" | head -1 | cut -c1-60)"; continue
  fi
  printf '%s' "$j" | OWNER="$o" python3 -I -c "
import json,sys,os
from collections import Counter
d=json.load(sys.stdin); items=d.get('items',[])
tot=d.get('total_count',0); o=os.environ['OWNER']
if not items:
    print('%-26s %9d   EMPTY SAMPLE -- no verdict (68-D6)' % (o,tot)); raise SystemExit
days=Counter((r.get('pushed_at') or '')[:10] for r in items)
day,dn=days.most_common(1)[0]
zero=sum(1 for r in items if r['stargazers_count']==0)
print('%-26s %9d %13s %4d/%-3d %7s %6d/%-3d = %5.1f%%' % (
    o, tot, day, dn, len(items), '', zero, len(items), 100*zero/len(items)))
"
done
