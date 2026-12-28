#!/usr/bin/env bash
# p89 -- THE FIXTURE ASSERTS EXPECTED ANSWERS, NOT THAT THE SCAN RAN (86-D8, and 87-D2 where
# pass 87 reproduced it, and 88's fixture7.sh which caught two real defects this way).
#
# TWO assertions per cause fixture, and the second is the one that matters:
#   1. cause89 names the cause the fixture was built to exhibit.
#   2. classify7 ACTUALLY returns UNKNOWN for it -- otherwise the cause is being computed for a
#      body that classify7 would have classified, and the taxonomy is describing nothing.
# Plus two NEGATIVE controls: bodies classify7 must classify, for which no cause may be claimed.
set -u
cd "$(dirname "$0")" || exit 1
C7=../p88-multi-family/classify7.sh
F=fixtures
pass=0; fail=0
chk() { # chk FILE EXPECTED_CAUSE EXPECT_UNKNOWN(yes|no)
  local f="$F/$1" exp="$2" expunk="$3" got cls
  got=$(bash cause89.sh --one "$f" 2>&1 | tr -d '\n')
  cls=$(bash "$C7" --one "$f" 2>&1 | tr -d '\n')
  if [ "$got" = "$exp" ]; then pass=$((pass+1)); else fail=$((fail+1)); fi
  printf '%-22s cause=%-24s expected=%-24s %s\n' "$1" "$got" "$exp" \
    "$([ "$got" = "$exp" ] && echo OK || echo '*** FAIL ***')"
  if [ "$expunk" = yes ]; then
    if [ "$cls" = UNKNOWN ]; then pass=$((pass+1));
    else fail=$((fail+1)); printf '  %-20s classify7=%s expected=UNKNOWN *** FAIL ***\n' coupling "$cls"; fi
  else
    if [ "$cls" != UNKNOWN ] && [ -n "$cls" ]; then pass=$((pass+1));
    else fail=$((fail+1)); printf '  %-20s classify7=%s expected=NOT-UNKNOWN *** FAIL ***\n' negctl "$cls"; fi
  fi
}
chk c1_empty.txt          C1_EMPTY               yes
chk c2_beyond_window.txt  C2_BEYOND_WINDOW       yes
chk c3_long_title.txt     C3_TITLE_OVER_80       yes
chk c4_nottitle.txt       C4_NOTTITLE_EXCLUDED   yes
chk c5_no_titleword.txt   C5_NO_TITLEWORD        yes
chk c6_unlisted.txt       C6_UNLISTED_FAMILY     yes
chk c7_no_language.txt    C7_NO_LICENCE_LANGUAGE yes
chk c8_other.txt          C8_OTHER               yes
# Negative controls: these must NOT be UNKNOWN.  Their cause value is not asserted -- a cause
# for a classified body is meaningless -- so EXPECTED is set to whatever keeps the check honest.
printf -- '--- negative controls (classify7 must classify these) ---\n'
neg() { local f="$F/$1" want="$2" cls; cls=$(bash "$C7" --one "$f" 2>&1 | tr -d '\n')
  if [ "$cls" = "$want" ]; then pass=$((pass+1)); else fail=$((fail+1)); fi
  printf '%-22s classify7=%-14s expected=%-14s %s\n' "$1" "$cls" "$want" \
    "$([ "$cls" = "$want" ] && echo OK || echo '*** FAIL ***')"; }
neg neg_mit.txt    MIT
neg neg_apache.txt Apache-2.0
printf -- '\nPASS=%d FAIL=%d\n' "$pass" "$fail"
[ "$fail" -eq 0 ]
