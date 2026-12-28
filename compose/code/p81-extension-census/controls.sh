#!/usr/bin/env bash
# p81 instrument 4 -- CONTROLS, run BEFORE any measurement (168-R1: a control prints the defect).
# Every control states what it proves and what a failure accuses. 80-D1: a control with no
# precondition accuses the wrong thing, so each control here declares its precondition first.
set -uo pipefail
pass=0; fail=0
chk() { if [ "$2" = "$3" ]; then echo "  OK   $1 ($2)"; pass=$((pass+1)); else echo "  FAIL $1: got '$2' want '$3'"; fail=$((fail+1)); fi; }

echo "== C1 extension classifier: positive, the extension pass 80 OMITTED =="
chk ".mjs is CODE"        "$(./classify_ext.sh .mjs)"  "CODE"
echo "== C2 extension classifier: the six pass 80 DID seal =="
for e in .py .ts .js .go .rs .java; do chk "$e is CODE" "$(./classify_ext.sh $e)" "CODE"; done
echo "== C3 extension classifier: negatives (a census must not count docs as code) =="
chk ".md is DOC"   "$(./classify_ext.sh .md)"   "DOC"
chk ".json is DATA" "$(./classify_ext.sh .json)" "DATA"
chk ".png is OTHER" "$(./classify_ext.sh .png)" "OTHER"

echo "== C4 AGPL test: PRECONDITION -- the control bodies must exist and be non-empty =="
mkdir -p ctl
printf 'GNU AFFERO GENERAL PUBLIC LICENSE\n   Version 3, 19 November 2007\n\n  13. Remote Network Interaction; Use with the GNU General Public License.\n' > ctl/agpl_positive.txt
printf 'GNU GENERAL PUBLIC LICENSE\n   Version 3, 29 June 2007\n\n  13. Use with the GNU Affero General Public License.\n' > ctl/gpl_negative.txt
printf 'Mozilla Public License Version 2.0\n\n1.12. "Secondary License" means ... GNU Affero General Public License, Version 3.0 ...\n' > ctl/mpl_trap.txt
for b in ctl/agpl_positive.txt ctl/gpl_negative.txt ctl/mpl_trap.txt; do
  [ -s "$b" ] && echo "  OK   precondition: $b exists, $(wc -c < $b) B" || { echo "  FAIL precondition: $b"; fail=$((fail+1)); }
done
echo "== C5 AGPL test: the PAIR reproduces 80-D4 on a positive control =="
r=$(./agpl_test.sh ctl/agpl_positive.txt)
chk "AGPL positive: case-sensitive returns the FALSE ZERO" "$(echo "$r" | cut -f1)" "0"
chk "AGPL positive: case-insensitive returns 1"            "$(echo "$r" | cut -f2)" "1"
chk "AGPL positive: title class"                           "$(echo "$r" | cut -f3)" "AGPL"
echo "== C6 AGPL test: negative control -- GPL-3.0 must NOT be called AGPL =="
r=$(./agpl_test.sh ctl/gpl_negative.txt)
chk "GPL negative: insensitive count is 0" "$(echo "$r" | cut -f2)" "0"
chk "GPL negative: title class"            "$(echo "$r" | cut -f3)" "GPL"
echo "== C7 AGPL test: the MPL-2.0 TRAP this KB documented in repos/foundations.md =="
echo "  (MPL-2.0 NAMES the Affero GPL in 1.12; a body-matching reader that tests GNU before"
echo "   Mozilla misreads every MPL-2.0 file as AGPL. The title reader must say NOT-GNU.)"
r=$(./agpl_test.sh ctl/mpl_trap.txt)
chk "MPL trap: title class is NOT-GNU" "$(echo "$r" | cut -f3)" "NOT-GNU"

echo "== C8 population extraction is REPRODUCIBLE from the committed spine =="
./extract_pop.sh > /tmp/p81pop.check 2>/dev/null
chk "D81 reproduces"  "$(cmp -s population.tsv /tmp/p81pop.check && echo same || echo differs)" "same"
chk "D81 cardinality" "$(wc -l < population.tsv | tr -d ' ')" "41"
./extract_gnu_pop.sh > /tmp/p81gnu.check 2>/dev/null
chk "G81 reproduces"  "$(cmp -s gnu_population.tsv /tmp/p81gnu.check && echo same || echo differs)" "same"
chk "G81 cardinality" "$(wc -l < gnu_population.tsv | tr -d ' ')" "165"
chk "81-P1 subject is a MEMBER of D81, not its seed" \
    "$(cut -f1 population.tsv | grep -cx 'agentcentral-to/agent-central-mcp')" "1"

echo
echo "CONTROLS: $pass passed, $fail failed"
[ "$fail" -eq 0 ] || exit 1
