#!/usr/bin/env bash
# p84 — 84-P1: does the DECLARED gated surface differ between two refs?
# Probe set declared at seal time: two tarballs -> tar -tzf -> strip root -> surface.py ->
# `comm` over SORTED path lists. The in-file markers are not used.
# Usage: ./tworef.sh owner/repo <refA> <refB>
set -u
slug="$1"; refA="$2"; refB="$3"
keyA="${slug//\//__}@${refA}"; keyB="${slug//\//__}@${refB}"
for r in "$refA" "$refB"; do
  ./fetch_trees.sh "$slug" "$r" || { echo "FETCH FAILED at ref=$r"; exit 2; }
  # fetch_trees.sh keys by slug only; move the per-ref result aside before the next fetch
  mv "trees/${slug//\//__}.files"  "trees/${slug//\//__}@${r}.files"
  mv "trees/${slug//\//__}.root"   "trees/${slug//\//__}@${r}.root"
  mv "trees/${slug//\//__}.status" "trees/${slug//\//__}@${r}.status"
done
python3 surface.py "trees/${keyA}.files" "trees/${keyA}" | sed "s/^/[${refA}] /"
python3 surface.py "trees/${keyB}.files" "trees/${keyB}" | sed "s/^/[${refB}] /"
sort "trees/${keyA}.gated_union" > u_a.txt
sort "trees/${keyB}.gated_union" > u_b.txt
comm -23 u_a.txt u_b.txt > only_in_A.txt
comm -13 u_a.txt u_b.txt > only_in_B.txt
comm -12 u_a.txt u_b.txt > in_both.txt
a=$(wc -l < only_in_A.txt); b=$(wc -l < only_in_B.txt); both=$(wc -l < in_both.txt)
echo "---"
echo "only_in_${refA}	${a}"
echo "only_in_${refB}	${b}"
echo "in_both	${both}"
echo "symmetric_difference	$((a+b))"
if [ "$((a+b))" -eq 0 ]; then
  echo "VERDICT	BYTE-IDENTICAL PATH SETS -> 84-P1 FALSIFIER FIRES -> REFUTED"
else
  echo "VERDICT	DIFFER BY $((a+b)) FILES -> 84-P1 bar (>=1) MET"
fi
