#!/usr/bin/env bash
# p88 -- A FIXTURE THAT ASSERTS THE EXPECTED ANSWER, NOT THAT THE SCAN RAN.
# 86-D8 and 87-D2 are the same defect twice: a "fix" that made the corpus worse, shipped
# because the only check was that the script exited 0.  Every case below names the answer it
# must get, and the script exits non-zero if any case disagrees.
set -u
cd "$(dirname "$0")" || exit 1
. ./classify7.sh
R="$(git rev-parse --show-toplevel)"
G="$R/compose/code/p81-extension-census/gnu_bodies"
fail=0
check() { # check LABEL FILE EXPECTED
  local got; got="$(classify7 "$2")"
  if [ "$got" = "$3" ]; then printf 'PASS  %-34s %s\n' "$1" "$got"
  else printf 'FAIL  %-34s got=%s want=%s\n' "$1" "$got" "$3"; fail=1; fi
}
# POSITIVE control, declared in 87-G1 §13: esphome is "two base licenses: MIT and the GNU
# GENERAL PUBLIC LICENSE" and must come back MULTI naming both.
check "POS esphome/esphome" "$G/esphome__esphome__LICENSE" "MULTI:GPL+MIT"
# NEGATIVE control, declared in 87-G1 §13: matomo is single GPL-3.0 and must NOT be MULTI.
check "NEG matomo-org/matomo" "$G/matomo-org__matomo__LICENSE" "GPL"
# REGRESSION control: 87-G1 established GPL is the CORRECT single value for LimeSurvey.
check "NEG LimeSurvey/LimeSurvey" "$G/LimeSurvey__LimeSurvey__LICENSE" "GPL"
# HIERARCHY control: a real AGPL body must be AGPL, never MULTI:AGPL+GPL -- the trap that would
# turn every AGPL body into a false MULTI.  SELECTED BY TITLE, not by a whole-body grep: the
# first version of this control grepped the whole file for "AFFERO" and picked AbianS/posandbox,
# which is GPL-3.0 whose SECTION 13 is headed "Use with the GNU Affero General Public License".
# classify7 answered GPL and the CONTROL was wrong.  Measured over gnu_bodies: 61 name Affero in
# the first 5 lines (real AGPL) and 91 name it only deeper (GPL-3.0 s13).  A whole-body Affero
# detector mislabels 91 of 165 bodies, and this fixture is the only reason that is known.
AG="$(for f in "$G"/*; do head -5 "$f" | grep -qiE 'AFFERO GENERAL PUBLIC LICEN[CS]E' && echo "$f" && break; done)"
[ -n "$AG" ] && check "HIER-pos $(basename "$AG" | cut -c1-18)" "$AG" "AGPL"
# ...and the body that broke the first control is now a control of its own, with GPL as the
# answer it must give.
check "HIER-neg AbianS/posandbox" "$G/AbianS__posandbox__LICENSE" "GPL"
exit $fail
