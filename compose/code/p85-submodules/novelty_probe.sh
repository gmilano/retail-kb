#!/usr/bin/env bash
# p85 — 85-P5 and 85-P3 clause 2: is a token NEW to this KB?
# 84-D1: the first run of this instrument reported 32/32 NEW because KB=../.. resolved to compose/ and
# all eight denominator files were MISSING, with grep's stderr swallowed. It would have published the
# best web-sweep result in this KB's history from a denominator of zero files.
# THE FIX IS NOT A FIXTURE. Pattern P84-6: assert the denominator EXISTS, then assert a known-present
# token is found in it, before any token is called new.
set -u
KB="${KB:-/home/user/retail-kb}"
FILES="agents/top.md agents/trending.md repos/foundations.md repos/trending.md verticals/solutions.md intel/market.md intel/trends.md compose/patterns.md"
miss=0
for f in $FILES; do [ -s "$KB/$f" ] || { echo "MISSING DENOMINATOR: $KB/$f" >&2; miss=1; }; done
[ "$miss" = 0 ] || { echo "ABORT: denominator incomplete" >&2; exit 2; }
# positive control: a phrase this KB published itself must be FOUND.
ctl='Rewiring retail in Europe'
if ! grep -qF "$ctl" $(for f in $FILES; do echo "$KB/$f"; done); then
  echo "ABORT: positive control '$ctl' NOT FOUND — the probe cannot see its own corpus" >&2; exit 3
fi
echo "control OK: '$ctl' found in corpus" >&2
printf 'token\toccurrences\tverdict\n'
while IFS= read -r tok; do
  [ -z "${tok:-}" ] && continue
  n=$(grep -oF "$tok" $(for f in $FILES; do echo "$KB/$f"; done) 2>/dev/null | wc -l)
  if [ "$n" -eq 0 ]; then printf '%s\t0\tNEW\n' "$tok"; else printf '%s\t%s\tHELD\n' "$tok" "$n"; fi
done
