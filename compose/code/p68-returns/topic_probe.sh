#!/bin/bash
# pass 68 — topic/phrase probe with the count AND the star ceiling, per 67-R4.
# One topic is never THE topic: this prints the result count and the top-N by stars
# for every probe given, so the sibling-topic comparison is mechanical rather than
# a matter of which probe the pass happened to run first.
#
# Usage: ./topic_probe.sh 'topic:rma' 'topic:returns-management' ...
for q in "$@"; do
  enc=$(python3 -I -c "import urllib.parse,sys;print(urllib.parse.quote(sys.argv[1]))" "$q")
  j=$(gh api "search/repositories?q=${enc}&sort=stars&order=desc&per_page=8" 2>&1)
  if ! echo "$j" | head -c1 | grep -q '{'; then
    printf '=== %-34s API ERROR: %s\n' "$q" "$(echo "$j" | head -1 | cut -c1-90)"; continue
  fi
  n=$(echo "$j" | python3 -I -c "import json,sys;print(json.load(sys.stdin).get('total_count','?'))")
  printf '=== %-34s total_count=%s\n' "$q" "$n"
  echo "$j" | python3 -I -c "
import json,sys
for r in json.load(sys.stdin).get('items',[]):
    lic=(r.get('license') or {}).get('spdx_id') or 'NONE'
    print('    %-52s %6d* %-14s %-9s %s' % (r['full_name'], r['stargazers_count'], lic,
          r.get('default_branch',''), (r.get('description') or '')[:66].replace(chr(10),' ')))
"
done
