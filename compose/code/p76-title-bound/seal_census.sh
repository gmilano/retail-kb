#!/usr/bin/env bash
# p76 seal_census.sh -- the seal-time counts, ZERO network calls, from the
# already-committed census alone.  Run BEFORE the first research search.
#
# 70-R0: the denominator of this pass is THIS REPOSITORY, so it is addressed BY
# REF.  The census file is byte-identical at pass 74 HEAD (71f9c4d, the ref the
# nomination pinned) and at pass 75 HEAD (4d31c6f, this seal's ref): blob
# 45a45e7653de9482d6cd2bfafe33de48c50c0179 at both.  That identity is asserted
# here rather than assumed, because the bar below is transcribed from a
# nomination written against the EARLIER ref.
set -u
cd "$(dirname "$0")/../../.."
CENSUS=compose/code/p73-ellipsis-class/norm_final.tsv
A=71f9c4df3508f176b68b8d833d19b484969fcf7f
B=4d31c6f00227014fd658f3315385518fcacda78f

ba=$(git rev-parse "$A:$CENSUS"); bb=$(git rev-parse "$B:$CENSUS")
echo "census blob at p74 HEAD : $ba"
echo "census blob at p75 HEAD : $bb"
[ "$ba" = "$bb" ] && echo "IDENTICAL -- the bar's denominator did not move between the two refs" \
                  || { echo "BLOB MOVED -- the transcribed bar must be re-scoped"; exit 1; }
echo
awk -F'\t' '{n=$5; t++; if(n==0)z++; if(n<=40)f++; if(n==10)r++; if(n<400)h++}
  END{printf "bodies            = %d [unit = bodies]\n", t;
      printf "normalise to 0 B  = %d\n", z;
      printf "normalise <= 40 B = %d\n", f;
      printf "normalise == 10 B = %d\n", r;
      printf "normalise <  400 B= %d\n", h}' "$CENSUS"
echo "distinct fingerprints = $(cut -f6 "$CENSUS" | sort -u | wc -l)"
echo
echo "THE 0 B CLASS, NAMED (72-D4) -- this is 76-P1's denominator:"
awk -F'\t' '$5==0 {printf "  %-52s %-12s raw=%s B\n", $1, $3, $4}' "$CENSUS"
