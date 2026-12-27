#!/usr/bin/env bash
# p72 distribution.sh — join the grant census to the body classification and print
# the template distribution: md5 x bytes x normalised-grant x holder x count.
set -uo pipefail
G="${1:?grants.tsv}"; B="${2:?bodies dir}"
printf '%-13s %6s %7s %5s  %s\n' MD5 BYTES NORM N HOLDER
for md5 in $(awk -F'\t' '$6!="-"{print $6}' "$G" | sort -u); do
  n=$(awk -F'\t' -v m="$md5" '$6==m' "$G" | wc -l)
  bytes=$(awk -F'\t' -v m="$md5" '$6==m{print $5; exit}' "$G")
  norm=$(python3 -I /tmp/retail-kb/compose/code/p65-right-to-repair/grant_fingerprint.py \
         --fingerprint "$B/$md5.txt" 2>/dev/null | awk 'NR==3{print $3}')
  holder=$(grep -m1 -iE 'copyright' "$B/$md5.txt" | sed 's/^[[:space:]]*//; s/Copyright (c) 2026 //; s/Copyright 2026 //')
  printf '%-13s %6s %7s %5s  %s\n' "${md5:0:12}" "$bytes" "${norm:--}" "$n" "$holder"
done
