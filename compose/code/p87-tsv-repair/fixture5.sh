#!/usr/bin/env bash
set -u
. ./classify5.sh
fail=0
chk() { got=$(classify5 "$1"); if [ "$got" = "$2" ]; then echo "  PASS $3 -> $got"; else echo "  FAIL $3 -> $got (expected $2)"; fail=1; fi; }
echo "TRAP 1 -- too wide (85-D2 / 86-D8): GPL-2.0 whose preamble recommends the LGPL"
chk wc_license.txt GPL "woocommerce license.txt (19,288 B)"
echo "TRAP 2 -- too narrow (new, 87): title behind a preamble"
chk ../p81-extension-census/gnu_bodies/formbricks__formbricks__LICENSE AGPL "formbricks (title at line 7, carve-out preamble)"
chk ../p81-extension-census/gnu_bodies/foodcoops__foodsoft__LICENSE.md AGPL "foodsoft (line 4)"
chk ../p81-extension-census/gnu_bodies/crbnos__carbon__LICENSE         AGPL "carbon (line 4)"
chk ../p81-extension-census/gnu_bodies/afkzonagroup__plotline__LICENSE AGPL "plotline (line 4)"
echo "TRAP 3 -- shape 2 (new, 87): an Apache NOTICE with no title line at all"
chk ../p73-ellipsis-class/bodies/8d175890ba2f4404a02094256ad8e03d.txt Apache-2.0 "Apache-2.0 notice header"
echo "REGRESSION controls -- what pass 86 got right must not move"
chk ../p81-extension-census/bodies/VROOM-Project__vroom__LICENSE BSD "vroom (BSD, 1,296 B)"
chk ../p81-extension-census/gnu_bodies/matomo-org__matomo__LICENSE GPL "matomo (GPL-3, 35,146 B)"
echo "NEGATIVE control"
printf 'This project is cool.\nNo licence here.\n' > /tmp/neg5.$$; chk /tmp/neg5.$$ UNKNOWN "a README-like file"; rm -f /tmp/neg5.$$
echo "FIXTURE_FAIL=$fail"; exit $fail
