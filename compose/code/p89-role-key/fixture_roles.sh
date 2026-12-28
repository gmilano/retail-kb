#!/usr/bin/env bash
# p89 -- ASSERT THE BINDING, NOT THAT IT RAN.  The decisive assertion is NEGATIVE: the pair
# (frappe/hrms, MIT) -- the exact mis-attribution 88-G2 named and pass 88's repair acted on --
# must NOT appear in the output.  A fixture that only checks the right pairs are present would
# pass on the BROKEN instrument too, because the broken one emits both.
set -u
cd "$(dirname "$0")" || exit 1
pass=0; fail=0
ck() { if [ "$2" = "$3" ]; then pass=$((pass+1)); printf '  OK    %s (%s)\n' "$1" "$2";
       else fail=$((fail+1)); printf '  FAIL  %s: got=%s expected=%s\n' "$1" "$2" "$3"; fi; }

E=$(bash role_key.sh --one fixtures/edge.tsv | sort -u)
printf -- '--- edge table (2 slug columns) ---\n'
ck "frappe/hrms keeps GPL"            "$(echo "$E" | grep -c '^frappe/hrms	GPL$')"            1
ck "MIT binds to frappe/frappe-ui"    "$(echo "$E" | grep -c '^frappe/frappe-ui	MIT$')"       1
ck "frappe/hrws NOT given MIT"        "$(echo "$E" | grep -c '^frappe/hrms	MIT$')"            0
ck "valhalla keeps MIT"               "$(echo "$E" | grep -c '^valhalla/valhalla	MIT$')"      1
ck "BSD binds to prime_server"        "$(echo "$E" | grep -c '^kevinkreiser/prime_server	BSD$')" 1
ck "valhalla NOT given BSD"           "$(echo "$E" | grep -c '^valhalla/valhalla	BSD$')"      0
ck "medusa NOT given AGPL"            "$(echo "$E" | grep -c '^medusajs/medusa	AGPL$')"       0
ck "total pairs = 8 (4 edges x 2)"    "$(echo "$E" | grep -c .)"                               8

S=$(bash role_key.sh --one fixtures/single.tsv | sort -u)
printf -- '--- single-slug control (must be UNCHANGED by the rule) ---\n'
ck "odoo keeps LGPL"                  "$(echo "$S" | grep -c '^odoo/odoo	LGPL$')"             1
ck "vendure keeps GPL"                "$(echo "$S" | grep -c '^vendure-ecommerce/vendure	GPL$')" 1
ck "total pairs = 4"                  "$(echo "$S" | grep -c .)"                               4

printf '\nPASS=%d FAIL=%d\n' "$pass" "$fail"
[ "$fail" -eq 0 ]
