#!/usr/bin/env bash
set -u
. ./classify6.sh
fail=0
chk() { got=$(classify6 "$1"); if [ "$got" = "$2" ]; then echo "  PASS $3 -> $got"; else echo "  FAIL $3 -> $got (expected $2)"; fail=1; fi; }
echo "TRAP 1 -- too wide (85-D2/86-D8)"
chk wc_license.txt GPL "woocommerce license.txt"
echo "TRAP 2 -- too narrow (87)"
chk ../p81-extension-census/gnu_bodies/formbricks__formbricks__LICENSE AGPL "formbricks (carve-out preamble, line 7)"
chk ../p81-extension-census/gnu_bodies/foodcoops__foodsoft__LICENSE.md AGPL "foodsoft (line 4)"
chk ../p81-extension-census/gnu_bodies/crbnos__carbon__LICENSE         AGPL "carbon (line 4)"
chk ../p81-extension-census/gnu_bodies/afkzonagroup__plotline__LICENSE AGPL "plotline (line 4)"
echo "TRAP 3 -- a NOTICE with no title line (87)"
chk ../p73-ellipsis-class/bodies/8d175890ba2f4404a02094256ad8e03d.txt Apache-2.0 "Apache-2.0 notice header"
echo "TRAP 4 -- a title sharing its line with a version or copyright (87)"
chk ../p73-ellipsis-class/bodies/2d19a19b6b779ccf3d0b9c73c1003c6f.txt MIT "'MIT License - Copyright 2019 ...'"
chk ../p73-ellipsis-class/bodies/fd10d988dbbd1856a29e66107cd2d9b6.txt GPL "'GNU GENERAL PUBLIC LICENSE Version 2, June 1991'"
chk ../p81-extension-census/gnu_bodies/papyrussolution__OpenPapyrus__LICENSE AGPL "'GNU Affero General Public License version 3'"
chk ../p81-extension-census/gnu_bodies/mledoze__countries__LICENSE ODbL "'## ODC Open Database License (ODbL)'"
chk ../p74-covering-noun/bodies/34f4dee22a0e.txt CC "'Attribution 4.0 International'"
chk ../p81-extension-census/bodies/gaepdit__caers-api__LICENSE PUBLIC_DOMAIN "Unlicense ('free and unencumbered')"
chk ../p81-extension-census/bodies_ctl/neg_noterm.txt Apache-2.0 "'Apache License Version 2.0, January 2004'"
echo "REGRESSION controls"
chk ../p81-extension-census/bodies/VROOM-Project__vroom__LICENSE BSD "vroom (BSD)"
chk ../p81-extension-census/gnu_bodies/matomo-org__matomo__LICENSE GPL "matomo (GPL-3)"
echo "NEGATIVE control"
printf 'This project is cool.\nNo licence here.\n' > /tmp/neg6.$$; chk /tmp/neg6.$$ UNKNOWN "README-like file"; rm -f /tmp/neg6.$$
echo "FIXTURE_FAIL=$fail"; exit $fail
