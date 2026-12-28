#!/usr/bin/env bash
# p83 controls — RUN BEFORE ANY MEASUREMENT OF THIS PASS.
# 168-R1: every defect this pass declares must be printed by a control, not found by hand.
# Each control is a POSITIVE and a NEGATIVE on the same matcher, over bytes committed here.
set -u
pass=0; fail=0
chk () { # chk <name> <expected> <actual>
  if [ "$2" = "$3" ]; then echo "PASS  $1  ($3)"; pass=$((pass+1));
  else echo "FAIL  $1  expected=$2 actual=$3"; fail=$((fail+1)); fi
}

# ---- Controls 1-2: marker A, the '.ee.' BASENAME infix ----------------------
# ctl_paths_pos.txt holds 6 paths that MUST match; ctl_paths_neg.txt holds 8 that MUST NOT.
chk "A-positive: 6 of 6 true '.ee.' basenames match" 6 \
    "$(python3 gated.py ctl_paths_pos.files | awk -F'\t' '$1=="basename_ee_files"{print $2}')"
chk "A-negative: 0 of 8 decoys match"               0 \
    "$(python3 gated.py ctl_paths_neg.files | awk -F'\t' '$1=="basename_ee_files"{print $2}')"

# ---- Control 3: marker A must not read the PATH, only the BASENAME ----------
# 'src/.ee/handler.ts' has '.ee.'-free basename but '.ee/' in the path. It MUST miss.
chk "A-scope: a '.ee/' DIRECTORY in the path is not a hit" 0 \
    "$(printf 'src/.ee/handler.ts\n' > ctl_dirpath.files; python3 gated.py ctl_dirpath.files | awk -F'\t' '$1=="basename_ee_files"{print $2}')"

# ---- Control 4: directories are excluded; the unit is FILES -----------------
chk "A-unit: a directory entry named 'x.ee./' is not a FILE hit" 0 \
    "$(printf 'packages/x.ee./\n' > ctl_dirent.files; python3 gated.py ctl_dirent.files | awk -F'\t' '$1=="basename_ee_files"{print $2}')"

# ---- Controls 5-6: marker B, the '@license Enterprise' CONTENT marker -------
rm -rf ctl_tree && mkdir -p ctl_tree/a ctl_tree/b
printf '/* @license Enterprise */\nexport const x = 1\n' > ctl_tree/a/gated.ts
printf '/* @license MIT */\nexport const y = 2\n'        > ctl_tree/b/open.ts
printf 'Enterprise sales enquiries welcome.\n'           > ctl_tree/b/README.md
chk "B-positive: the one gated file is found"  1 "$(./content_marker.sh ctl_tree ctl_b.txt | awk '{print $2}')"
chk "B-negative: '@license MIT' and the word Enterprise alone are not hits" 0 \
    "$(rm -rf ctl_tree/a; ./content_marker.sh ctl_tree ctl_b_neg.txt | awk '{print $2}')"

# ---- Control 7: the tarball-root stripper -----------------------------------
# A tarball lists 'repo-ref/path'; .files must carry 'path', and must not eat a
# second path component. Positive: two components survive. 
printf 'carbon-main/packages/x.ee.ts\ncarbon-main/a/b/c.ts\n' > ctl_raw.txt
chk "root-strip: 'a/b/c.ts' survives with BOTH components" "a/b/c.ts" \
    "$(sed 's|^[^/]*/||' ctl_raw.txt | sed -n 2p)"

# ---- Control 8: the status reader takes the LAST status line (181-R1) -------
printf 'HTTP/1.1 302 Found\r\nHTTP/2 200 \r\n' > ctl_hdr.txt
chk "status: a 302 followed by a 200 reads as 200" "200" \
    "$(grep -E '^HTTP/' ctl_hdr.txt | tail -1 | tr -d '\r' | awk '{print $2}')"

echo "---"
echo "CONTROLS: ${pass} PASS / ${fail} FAIL"
[ "$fail" -eq 0 ] || exit 1
