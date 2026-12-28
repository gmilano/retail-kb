#!/usr/bin/env bash
# p89 -- 🔴 THE DENOMINATOR COUNTS FILES, NOT LICENCE BODIES.
# Passes 84-88 all re-enumerated "the bodies committed under compose/code/*/bodies*" and pass 88
# corrected the figure from 376 to 377 -- a one-body correction, published as a rigour finding.
# This script asks the question none of them asked: how many DISTINCT licence bodies is that?
set -u
cd "$(git rev-parse --show-toplevel)" || exit 1
D=compose/code/p89-unknown-cause
bash "$D/enumerate89.sh" | xargs md5sum | sort > "$D/hashes89.tsv"
F=$(wc -l < "$D/hashes89.tsv"); U=$(awk '{print $1}' "$D/hashes89.tsv" | sort -u | wc -l)
echo "files enumerated:        $F"
echo "distinct body contents:  $U"
echo "duplicate files:         $((F-U))  ($(( (F-U)*1000/F ))‰ -> $(awk -v a=$((F-U)) -v b=$F 'BEGIN{printf "%.1f", a*100/b}')%)"
echo
echo "=== most-duplicated bodies ==="
awk '{print $1}' "$D/hashes89.tsv" | sort | uniq -c | sort -rn | head -5 | while read -r n h; do
  printf '%2dx  %s\n' "$n" "$(grep "^$h" "$D/hashes89.tsv" | awk '{print $2}' | sed -E 's#compose/code/([^/]+)/.*#\1#' | sort | tr '\n' ' ')"
done
echo
echo "=== duplication is ACROSS instrument directories, not within ==="
awk '{print $1}' "$D/hashes89.tsv" | sort | uniq -c | awk '$1>1{print $2}' | while read -r h; do
  grep "^$h" "$D/hashes89.tsv" | awk '{print $2}' | sed -E 's#compose/code/([^/]+)/.*#\1#' | sort -u | wc -l
done | sort | uniq -c | awk '{printf "  %s duplicate-group(s) span %s instrument director(y/ies)\n", $1, $2}'
echo
echo "=== the UNKNOWN residue, de-duplicated ==="
join -j1 <(awk '{print $2"\t"$1}' "$D/hashes89.tsv" | sort -k1,1 | awk -F'\t' '{print $1" "$2}' | sort) \
         <(tail -n +2 "$D/cause89.tsv" | awk -F'\t' '{print $1" "$2}' | sort) 2>/dev/null \
  | awk '{print $2}' | sort -u | wc -l | xargs -I{} echo "distinct contents among the 44 UNKNOWN files: {}"
