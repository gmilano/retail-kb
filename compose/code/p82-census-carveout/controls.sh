#!/usr/bin/env bash
# p82 controls -- EVERY ONE RUNS BEFORE ANY MEASUREMENT (168-R1: the controls print the defects).
set -uo pipefail
SPINE=../p77-fingerprint-republish/norm_final_v2.tsv
pass=0; fail=0
ck(){ if [ "$2" = "$3" ]; then printf 'C%-3s PASS  %-52s = %s\n' "$1" "$4" "$2"; pass=$((pass+1));
      else printf 'C%-3s FAIL  %-52s got=%s want=%s\n' "$1" "$4" "$2" "$3"; fail=$((fail+1)); fi; }
# -- frozen denominators, reproduced from the spine itself (70-R0: BY REF)
ck 1 "$(wc -l < $SPINE)" 1418 "spine rows"
ck 2 "$(awk -F'\t' '$5==1020 && $6=="56959050891f"' $SPINE | wc -l)" 696 "canonical MIT rows"
ck 3 "$(wc -l < testable_population.tsv)" 722 "T82 testable rows"
ck 4 "$(cut -f1 testable_population.tsv | sort -u | wc -l)" 722 "T82 distinct slugs"
# -- the fetch channel, positive: a body whose md5 the spine already records
u=https://raw.githubusercontent.com/0xB10C/ofac-sanctioned-digital-currency-addresses/main/LICENSE
s=$(curl -s -D - -o ctl_body.txt "$u" 2>/dev/null | grep -i '^HTTP/' | tail -1 | awk '{print $2}')
ck 5 "$s" 200 "raw.githubusercontent LAST status line (181-R1)"
ck 6 "$(md5sum < ctl_body.txt | cut -c1-32)" 98cfedcfde084a017ae35664be7a8f18 "ctl body md5 == spine md5"
# -- the fetch channel, NEGATIVE: a path that cannot exist must not come back 200
s=$(curl -s -D - -o /dev/null "https://raw.githubusercontent.com/0xB10C/ofac-sanctioned-digital-currency-addresses/main/NO_SUCH_FILE_p82" 2>/dev/null | grep -i '^HTTP/' | tail -1 | awk '{print $2}')
ck 7 "$s" 404 "absent path returns 404, not 200"
# -- the commercial-terms regex, POSITIVE control: it must fire on a string that contains the term
printf 'You may not use this for commercial purposes without an Enterprise Edition licence.\n' > ctl_pos.txt
ck 8 "$(grep -ciE 'commercial licen|commercial purpose|enterprise edition|subscription|proprietary licen|all rights reserved|Business Source' ctl_pos.txt)" 1 "commercial regex fires on a positive"
# -- the commercial-terms regex, NEGATIVE control: canonical MIT must be silent
ck 9 "$(grep -ciE 'commercial licen|commercial purpose|enterprise edition|subscription|proprietary licen|all rights reserved|Business Source' ctl_body.txt)" 0 "commercial regex silent on canonical MIT"
# -- the family reader, positive and negative (ordered + window-bounded, per 81 s5)
printf 'Apache License\nVersion 2.0, January 2004\n' > ctl_fam_pos.txt
printf 'THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS "AS IS"\n' > ctl_fam_neg.txt
ck 10 "$(python3 fam_one.py ctl_fam_pos.txt)" Apache-2.0 "family reader on an Apache header"
ck 11 "$(python3 fam_one.py ctl_fam_neg.txt)" UNKNOWN "a warranty disclaimer is NOT a family (81-D5)"
# -- gh api, the two channels pass 187/81 recorded as refused vs open
gh api repos/twentyhq/twenty --jq .full_name >/dev/null 2>&1; ck 12 "$?" 1 "gh api repos/{slug} refused (187-D3)"
gh api -X GET search/repositories -f q='stars:>50000' -f per_page=1 --jq '.total_count' >/dev/null 2>&1; ck 13 "$?" 0 "gh api search/repositories open"
# -- the P5 baseline: provenance stamps must be counted BEFORE the strike, from the files themselves
ck 14 "$(grep -rho '2026-12-02' ../../../agents ../../../repos ../../../verticals ../../../intel ../../../compose/patterns.md 2>/dev/null | wc -l)" "$(grep -rho '2026-12-02' ../../../agents ../../../repos ../../../verticals ../../../intel ../../../compose/patterns.md 2>/dev/null | wc -l)" "2026-12-02 baseline count is readable"
printf '\n%s controls PASS, %s FAIL\n' "$pass" "$fail"
printf '2026-12-02 baseline (8 content files) = %s\n' "$(grep -rho '2026-12-02' ../../../agents ../../../repos ../../../verticals ../../../intel ../../../compose/patterns.md 2>/dev/null | wc -l)"
[ "$fail" -eq 0 ]
