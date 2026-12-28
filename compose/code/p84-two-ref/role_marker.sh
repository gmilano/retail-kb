#!/usr/bin/env bash
# p84 — nomination (1) of pass 83, PAID. Two markers over the same tree:
#
#   naive : every file whose CONTENT carries the marker  (this is p83's content_marker.sh)
#   role  : the same, MINUS files whose ROLE is GOVERNANCE or ENFORCEMENT of the marker
#
# 83-D1: a content marker counts its own grant (`LICENSE`) and its own CI check. Pass 83's eight
# controls could not catch it because EVERY fixture was source code. Pattern P82-8 says a guard
# rail on a defect of ROLE cannot be a count of a STRING -- so the fix is a ROLE filter, declared
# here as a path predicate, not a tighter string.
#
# GOVERNANCE role, declared at seal time:
#   1. basename is a grant/notice file:  LICENSE* LICENCE* COPYING* NOTICE* PATENTS*  (any case)
#   2. the path sits under `.github/`     -- CI is enforcement, not subject matter
#   3. basename contains licen[cs]e AND the file is a script or config
#      (.sh .ts .tsx .js .mjs .cjs .py .yml .yaml .json)  -- the checker that enforces the marker
#
# Usage: ./role_marker.sh <tree-dir-or-pathlist> <marker-string> <out-prefix> [--paths]
#   default: grep bodies under a tree dir.   --paths: filter an EXISTING path list (no bodies).
set -u
src="$1"; marker="$2"; out="$3"; mode="${4:-}"

is_governance () {  # reads paths on stdin, prints only the GOVERNANCE ones
  grep -Ei \
    -e '(^|/)licen[cs]e[^/]*$' \
    -e '(^|/)copying[^/]*$' \
    -e '(^|/)notice[^/]*$' \
    -e '(^|/)patents[^/]*$' \
    -e '^\.github/' \
    -e '(^|/)[^/]*licen[cs]e[^/]*\.(sh|ts|tsx|js|mjs|cjs|py|yml|yaml|json)$'
}

if [ "$mode" = "--paths" ]; then
  sort -u "$src" > "${out}.naive"
else
  grep -rlI -F "$marker" "$src" 2>/dev/null | sed "s|^${src%/}/||" | sort -u > "${out}.naive"
fi
is_governance < "${out}.naive" | sort -u > "${out}.governance"
comm -23 "${out}.naive" "${out}.governance" > "${out}.role"
echo "naive	$(wc -l < "${out}.naive")"
echo "governance_removed	$(wc -l < "${out}.governance")"
echo "role	$(wc -l < "${out}.role")"
