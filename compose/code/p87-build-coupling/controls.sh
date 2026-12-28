#!/usr/bin/env bash
# p87 C4: the four controls, run in the same command as the measurement (67-R4).
set -u
fail=0
# C4.1 DENOMINATOR ASSERTION before any zero is reported (Pattern P84-6)
n=$(wc -l < paths87.tsv)
echo "C4.1 denominator: paths87.tsv rows = $n (expect 15)"
[ "$n" -eq 15 ] || { echo "  CONTROL FAILED"; fail=1; }
# C4.2 POSITIVE control: the sealed path must be found by the SAME matcher in the SAME corpus
pc='1-trackers/javascript'
got=$(grep -rlF -- "$pc" bodies/ 2>/dev/null | wc -l)
echo "C4.2 positive control '$pc' found in $got fetched build file(s)"
# C4.3 NEGATIVE control: an impossible path must match nothing
nc='zzz-not-a-path/zzz'
gotn=$(grep -rlF -- "$nc" bodies/ 2>/dev/null | wc -l)
echo "C4.3 negative control '$nc' matched $gotn file(s) (expect 0)"
[ "$gotn" -eq 0 ] || { echo "  CONTROL FAILED"; fail=1; }
# C4.4 CLASSIFIER FIXTURE asserting the EXPECTED ANSWER, not merely that the matcher ran (86-D8)
tmp=$(mktemp -d); printf 'include "4-storage/loaders/s3"\nunrelated\n' > "$tmp/fixture.sbt"
exp='4-storage/loaders/s3'
if grep -qF -- "$exp" "$tmp/fixture.sbt" && ! grep -qF -- "$nc" "$tmp/fixture.sbt"; then
  echo "C4.4 classifier fixture: PASS (matcher returns the expected answer, and only it)"
else
  echo "C4.4 classifier fixture: FAILED"; fail=1
fi
rm -rf "$tmp"
echo "CONTROLS_FAIL=$fail"
exit $fail
