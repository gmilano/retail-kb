#!/usr/bin/env bash
# p72 classify.sh — fetch ONE representative body per distinct md5 and print its
# identifying lines, so the grant is classified from BYTES READ, never from a badge.
set -uo pipefail
IN="${1:?}"
for md5 in $(cut -f6 "$IN" | grep -v '^-$' | sort -u); do
  row=$(awk -F'\t' -v m="$md5" '$6==m{print $1"\t"$2"\t"$3; exit}' "$IN")
  slug=$(echo "$row" | cut -f1); br=$(echo "$row" | cut -f2); sp=$(echo "$row" | cut -f3)
  n=$(awk -F'\t' -v m="$md5" '$6==m' "$IN" | wc -l)
  body=$(curl -s "https://raw.githubusercontent.com/${slug}/${br}/${sp}")
  echo "================ md5=$md5  n=$n  bytes=$(printf '%s' "$body" | wc -c)"
  echo "REPRESENTATIVE: $slug"
  echo "--- title line:    $(printf '%s\n' "$body" | grep -m1 -iE 'licen[sc]e|copyright' )"
  echo "--- has WARRANTY disclaimer: $(printf '%s' "$body" | grep -ciE 'AS IS.*WITHOUT WARRANTY|WITHOUT WARRANTY OF ANY KIND')"
  echo "--- has LIABILITY clause:    $(printf '%s' "$body" | grep -ciE 'IN NO EVENT SHALL')"
  echo "--- has permission grant:    $(printf '%s' "$body" | grep -ciE 'Permission is hereby granted')"
  echo "--- apache appendix marker:  $(printf '%s' "$body" | grep -ciE 'APPENDIX: How to apply the Apache License')"
  echo "--- apache full marker:      $(printf '%s' "$body" | grep -ciE 'Terms and Conditions for use, reproduction')"
  echo "--- first 2 lines:"; printf '%s\n' "$body" | sed -n '1,2p' | sed 's/^/      /'
  echo "--- last 2 lines:";  printf '%s\n' "$body" | tail -2 | sed 's/^/      /'
done
