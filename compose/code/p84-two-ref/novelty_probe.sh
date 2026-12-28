#!/usr/bin/env bash
# p84 — 84-P5: is a token the regional sweep named ALREADY in this KB?
# Denominator: the 8 content files, which is what "placeable finding" means in this KB.
# Generated, never hand-typed: 187-D5 measured 4 of 9 hand-typed rows wrong against 0 of 100 generated.
#
# 84-D1: the first version of this script used KB=../.. -- which resolves to `compose/`, not the repo
# root -- so every path was missing, stderr was swallowed by 2>/dev/null, and ALL 32 tokens returned
# "NEW". The zero was a missing file, not an absent token. It was caught because `Rewiring retail in
# Europe` is a phrase pass 83 PUBLISHED, so "NEW" was impossible. CONTROLS NOW ENFORCE THAT:
#   - every file in the denominator is asserted to exist before any token is read
#   - a POSITIVE control token that must be held, and a NEGATIVE one that must be new
set -u
KB=../../..
FILES="$KB/agents/top.md $KB/agents/trending.md $KB/repos/foundations.md $KB/repos/trending.md
       $KB/verticals/solutions.md $KB/intel/market.md $KB/intel/trends.md $KB/compose/patterns.md"

# ---- precondition: the denominator must EXIST. A missing file is not a zero. ----
missing=0
for f in $FILES; do [ -s "$f" ] || { echo "MISSING DENOMINATOR FILE: $f" >&2; missing=$((missing+1)); }; done
[ "$missing" -eq 0 ] || { echo "ABORT: ${missing} of 8 content files missing -- every count would be a false zero" >&2; exit 2; }
echo "precondition: 8 of 8 content files present, $(cat $FILES | wc -l) lines total" >&2

count () { grep -oFih -- "$1" $FILES 2>/dev/null | wc -l; }

# ---- controls on the probe itself ----
pos=$(count "Rewiring retail in Europe")   # pass 83 PUBLISHED this -- must be > 0
neg=$(count "zzqx-not-a-token-9471")       # must be exactly 0
echo "CONTROL positive 'Rewiring retail in Europe' = ${pos} (must be >0)" >&2
echo "CONTROL negative 'zzqx-not-a-token-9471'     = ${neg} (must be 0)"  >&2
[ "$pos" -gt 0 ] && [ "$neg" -eq 0 ] || { echo "ABORT: probe controls failed" >&2; exit 3; }

printf 'region\ttoken\tprior_hits\tverdict\n'
while IFS=$'\t' read -r region token; do
  [ -z "${token:-}" ] && continue
  n=$(count "$token")
  if [ "$n" -eq 0 ]; then v="NEW"; else v="held"; fi
  printf '%s\t%s\t%s\t%s\n' "$region" "$token" "$n" "$v"
done < tokens.tsv
