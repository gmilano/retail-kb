#!/usr/bin/env bash
# p87 C7: the classifier fixture asserts the EXPECTED ANSWER on BOTH traps (86-D8's lesson).
set -u
. ./classify4.sh
fail=0
chk() { got=$(classify4 "$1"); if [ "$got" = "$2" ]; then echo "  PASS $3 -> $got"; else echo "  FAIL $3 -> $got (expected $2)"; fail=1; fi; }
echo "TRAP 1 (too wide, 85-D2/86-D8): GPL-2.0 whose preamble recommends the LGPL"
chk wc_license.txt GPL "woocommerce/woocommerce license.txt"
echo "TRAP 2 (too narrow, new this pass): title behind a preamble"
chk ../p81-extension-census/gnu_bodies/formbricks__formbricks__LICENSE  AGPL "formbricks (title at non-empty line 7)"
chk ../p81-extension-census/gnu_bodies/foodcoops__foodsoft__LICENSE.md     AGPL "foodsoft (line 4)"
chk ../p81-extension-census/gnu_bodies/crbnos__carbon__LICENSE          AGPL "carbon (line 4)"
chk ../p81-extension-census/gnu_bodies/afkzonagroup__plotline__LICENSE  AGPL "plotline (line 4)"
echo "NEGATIVE control: a body with no licence title at all must stay UNKNOWN or fall to a body rule"
printf 'This project is cool.\nNo licence here.\n' > /tmp/neg.$$; chk /tmp/neg.$$ UNKNOWN "a README-like file"; rm -f /tmp/neg.$$
echo "REGRESSION control: the families pass 86 got RIGHT must not move"
chk ../p81-extension-census/bodies/VROOM-Project__vroom__LICENSE BSD "vroom (BSD body)"
chk ../p81-extension-census/gnu_bodies/matomo-org__matomo__LICENSE GPL "matomo (GPL-3 body)"
echo "FIXTURE_FAIL=$fail"; exit $fail
