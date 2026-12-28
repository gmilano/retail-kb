#!/usr/bin/env bash
# p84 controls — RUN BEFORE ANY MEASUREMENT OF THIS PASS (168-R1).
# Controls 1-8 are pass 83's, inherited unchanged so a regression in them is visible.
# Controls 9-14 are NEW and pay nomination (1) of pass 83: the fixture corpus now contains a
# LICENCE FILE and a CI CHECK, which is exactly what 83-D1 escaped through.
set -u
pass=0; fail=0
chk () { if [ "$2" = "$3" ]; then echo "PASS  $1  ($3)"; pass=$((pass+1));
         else echo "FAIL  $1  expected=$2 actual=$3"; fail=$((fail+1)); fi }

# ---- 1-2: marker A, the '.ee.' BASENAME infix -------------------------------
chk "A-positive: 6 of 6 true '.ee.' basenames match" 6 \
    "$(python3 gated.py ctl_paths_pos.files | awk -F'\t' '$1=="basename_ee_files"{print $2}')"
chk "A-negative: 0 of 8 decoys match" 0 \
    "$(python3 gated.py ctl_paths_neg.files | awk -F'\t' '$1=="basename_ee_files"{print $2}')"
# ---- 3: marker A reads the BASENAME, never the PATH -------------------------
chk "A-scope: a '.ee/' DIRECTORY in the path is not a hit" 0 \
    "$(printf 'src/.ee/handler.ts\n' > ctl_dirpath.files; python3 gated.py ctl_dirpath.files | awk -F'\t' '$1=="basename_ee_files"{print $2}')"
# ---- 4: directories are excluded; the unit is FILES -------------------------
chk "A-unit: a directory entry 'x.ee./' is not a FILE hit" 0 \
    "$(printf 'packages/x.ee./\n' > ctl_dirent.files; python3 gated.py ctl_dirent.files | awk -F'\t' '$1=="basename_ee_files"{print $2}')"
# ---- 5-6: the content marker, positive and negative -------------------------
rm -rf ctl_tree && mkdir -p ctl_tree/a ctl_tree/b
printf '/* @license Enterprise */\nexport const x = 1\n' > ctl_tree/a/gated.ts
printf '/* @license MIT */\nexport const y = 2\n'        > ctl_tree/b/open.ts
printf 'Enterprise sales enquiries welcome.\n'           > ctl_tree/b/README.md
chk "B-positive: the one gated file is found" 1 \
    "$(./role_marker.sh ctl_tree '@license Enterprise' ctl_b | awk -F'\t' '$1=="naive"{print $2}')"
chk "B-negative: '@license MIT' and the bare word Enterprise are not hits" 0 \
    "$(rm -rf ctl_tree/a; ./role_marker.sh ctl_tree '@license Enterprise' ctl_bneg | awk -F'\t' '$1=="naive"{print $2}')"
# ---- 7: the tarball-root stripper -------------------------------------------
printf 'carbon-main/packages/x.ee.ts\ncarbon-main/a/b/c.ts\n' > ctl_raw.txt
chk "root-strip: 'a/b/c.ts' survives with BOTH components" "a/b/c.ts" \
    "$(sed 's|^[^/]*/||' ctl_raw.txt | sed -n 2p)"
# ---- 8: the status reader takes the LAST status line (181-R1) ---------------
printf 'HTTP/1.1 302 Found\r\nHTTP/2 200 \r\n' > ctl_hdr.txt
chk "status: a 302 followed by a 200 reads as 200" "200" \
    "$(grep -E '^HTTP/' ctl_hdr.txt | tail -1 | tr -d '\r' | awk '{print $2}')"

# ============================================================================
# NEW IN p84 — the fixture gap 83-D1 escaped through. Every fixture above is
# SOURCE CODE; a marker that counts its own grant and its own CI check passes
# all eight. Controls 9-14 put GOVERNANCE BYTES in the corpus.
# ============================================================================
rm -rf ctl_gov && mkdir -p ctl_gov/packages/api/src/billing ctl_gov/.github/workflows ctl_gov/scripts ctl_gov/docs
# the grant itself, quoting the marker it defines  (83-D1, first half)
printf 'Carbon Commercial License\n\nFiles marked `@license Enterprise` are Enterprise files.\n' \
  > ctl_gov/LICENSE
# the CI check that ENFORCES the marker  (83-D1, second half -- the 4 marked_not_declared files)
printf 'name: licence-check\njobs:\n  grep:\n    run: grep -rl "@license Enterprise" packages/\n' \
  > ctl_gov/.github/workflows/check-license.yml
# the enforcement SCRIPT, outside .github/
printf 'const MARKER = "@license Enterprise";\nexport function verifyLicenseHeaders() { return MARKER }\n' \
  > ctl_gov/scripts/verify-license.ts
# a GENUINE gated source file -- the only thing either marker should keep
printf '/* @license Enterprise */\nexport const seat = 1\n' \
  > ctl_gov/packages/api/src/billing/stripe.ee.ts
# a decoy that mentions the words but is not marked
printf 'See LICENSE for Enterprise terms. The @license tag is documented here.\n' \
  > ctl_gov/docs/licensing.md

out=$(./role_marker.sh ctl_gov '@license Enterprise' ctl_gov_res)
chk "9  gov-naive: the naive marker counts the grant, the CI check and the script" 4 \
    "$(echo "$out" | awk -F'\t' '$1=="naive"{print $2}')"
chk "10 gov-role: the ROLE filter removes exactly the three governance files" 3 \
    "$(echo "$out" | awk -F'\t' '$1=="governance_removed"{print $2}')"
chk "11 gov-role: one genuine gated SOURCE file survives" 1 \
    "$(echo "$out" | awk -F'\t' '$1=="role"{print $2}')"
chk "12 gov-role: and it is the right file" "packages/api/src/billing/stripe.ee.ts" \
    "$(cat ctl_gov_res.role)"
# NEGATIVE control on the filter itself: it must not eat ordinary source
printf 'packages/api/src/billing/stripe.ee.ts\nsrc/licenseChecker.go\nsrc/app.ts\n' > ctl_gov_neg.in
chk "13 gov-role NEGATIVE: an ordinary .ts/.go source path is NOT governance" 0 \
    "$(printf 'src/app.ts\nsrc/main.go\n' > ctl_src.in; ./role_marker.sh ctl_src.in X ctl_src --paths | awk -F'\t' '$1=="governance_removed"{print $2}')"
# and it MUST catch a grant file with an extension, and LICENCE spelled the British way
chk "14 gov-role: LICENSE.md, LICENCE and COPYING.txt are all governance" 3 \
    "$(printf 'LICENSE.md\nLICENCE\ndocs/COPYING.txt\n' > ctl_gov2.in; ./role_marker.sh ctl_gov2.in X ctl_gov2 --paths | awk -F'\t' '$1=="governance_removed"{print $2}')"

echo "---"
echo "CONTROLS: ${pass} PASS / ${fail} FAIL"
[ "$fail" -eq 0 ] || exit 1
