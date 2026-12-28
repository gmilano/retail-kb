#!/usr/bin/env bash
# p89 -- 89-P3.  IS `pushed_at` A CHANNEL, WHERE THE README COPYRIGHT-YEAR CHANNEL WAS 1 IN 30?
# 88-P4 was REFUTED at 0 and, more importantly, 0 OF 30 COMPUTABLE: READMEs do not carry
# copyright years.  88-G3 nominated re-specifying against git dates or pushed_at.  This tests the
# CHANNEL FIRST, before any detector is built on it -- the step pass 88 skipped.
# `gh api repos/{slug}` is HTTP 403 in these sessions; `gh api search/repositories` works and
# returns pushed_at, so that is the channel measured.
set -u
cd "$(git rev-parse --show-toplevel)" || exit 1
D=compose/code/p89-unknown-cause
# The first 30 DISTINCT slugs appearing in repos/foundations.md tables, enumerated at run time.
grep -ohE 'github\.com/[A-Za-z0-9._-]+/[A-Za-z0-9._-]+' repos/foundations.md \
  | sed 's#github\.com/##' | sed 's#\.git$##' | awk '!seen[$0]++' | head -30 > "$D/slugs30.tsv"
echo "slugs enumerated: $(wc -l < "$D/slugs30.tsv")"
printf 'slug\tpushed_at\tstars\tspdx\n' > "$D/pushed89.tsv"
while read -r s; do
  r=$(gh api -X GET search/repositories -f q="repo:$s" -f per_page=1 \
        --jq '.items[0] | "\(.pushed_at)\t\(.stargazers_count)\t\(.license.spdx_id // "null")"' 2>/dev/null)
  # 89-D8: the jq output is only trusted if it LOOKS like a date.  The first run let
  # pytorch/torchrec through carrying an API error object (`{"message": ...`), which is neither
  # empty nor the string "null", so the resolved-count filter accepted it and the staleness
  # arithmetic printed "24324 months".  Same family as media's 187-D3: a figure computed inside
  # the success branch.  A channel test that counts its own errors as successes measures nothing.
  printf '%s' "$r" | grep -qE '^20[0-9][0-9]-[0-9][0-9]-[0-9][0-9]T' || r=$'UNRESOLVED\t-\t-'
  printf '%s\t%s\n' "$s" "$r" >> "$D/pushed89.tsv"
  sleep 0.7
done < "$D/slugs30.tsv"
tot=$(( $(wc -l < "$D/pushed89.tsv") - 1 ))
res=$(tail -n +2 "$D/pushed89.tsv" | awk -F'\t' '$2!="UNRESOLVED" && $2!="null" && $2!=""' | wc -l)
echo
echo "pushed_at RESOLVED: $res of $tot"
echo "BAR >=25 -> $([ "$res" -ge 25 ] && echo HIT || echo REFUTED)"
echo
echo "=== staleness, now that the channel is known ==="
tail -n +2 "$D/pushed89.tsv" | awk -F'\t' -v today="$(date +%Y-%m-%d)" '
  $2!="UNRESOLVED"{ y=substr($2,1,4)+0; m=substr($2,6,2)+0;
    ty=substr(today,1,4)+0; tm=substr(today,6,2)+0; months=(ty-y)*12+(tm-m);
    if(months>=24) stale++; else if(months>=12) aging++; else fresh++ }
  END{printf "  pushed within 12 months: %d\n  12-24 months: %d\n  24+ months (stale): %d\n", fresh+0, aging+0, stale+0}'
echo
echo "=== the unresolved, named (an informed gap, not silence) ==="
tail -n +2 "$D/pushed89.tsv" | awk -F'\t' '$2=="UNRESOLVED"{print "  "$1}'
