#!/bin/bash
# pass 70 — RANKED DUMP WITH DESCRIPTIONS, for the sense-read 70-P5 requires.
#
# WHY THIS EXISTS
# ---------------
# 70-P5's floor says "all 20 descriptions read, not the top 5". owner_concentration.sh
# prints owners and a ceiling; it does NOT print what the repositories ARE. A slot that
# turns on a sense-read needs the text in front of the reader, in the commit, so the
# verdict can be re-derived by someone who was not there.
#
# Prints: rank, stars, slug, default_branch, pushed date, licence as the API reports it
# (NOT as truth -- 66-R7 requires the bytes), and the description truncated to 96 chars.
#
# Usage: ./rank.sh 'topic:agent-skill' [more queries ...]
set -u
for q in "$@"; do
  enc=$(python3 -I -c "import urllib.parse,sys;print(urllib.parse.quote(sys.argv[1]))" "$q")
  j=$(gh api "search/repositories?q=${enc}&sort=stars&order=desc&per_page=20" 2>&1)
  if ! printf '%s' "$j" | head -c1 | grep -q '{'; then
    printf '=== %-34s API ERROR: %s\n' "$q" "$(printf '%s' "$j" | head -1 | cut -c1-80)"; continue
  fi
  printf '%s' "$j" | python3 -I -c "
import json,sys
d=json.load(sys.stdin); items=d.get('items',[])
print('=== %-34s total_count=%s  ranked=%d' % ('$q', d.get('total_count','?'), len(items)))
if not items:
    print('    EMPTY RESULT SET -- no verdict (68-D6)'); raise SystemExit
for i,r in enumerate(items,1):
    lic=(r.get('license') or {}).get('spdx_id') or '-'
    desc=(r.get('description') or '(no description -- resolve by manifest, do not guess)')[:96]
    print('  %2d %6d* %-52s %-14s %-12s %s' % (i, r['stargazers_count'], r['full_name'],
          lic, (r.get('pushed_at') or '')[:10], desc))
"
done
