#!/usr/bin/env bash
# p81 instrument 8 -- IN-FILE CARVE-OUT DETECTOR.
# Pass 80 enumerated every recommended foundation for a SECOND grant file and found 3 of 24
# open-core. twentyhq/twenty shows the method's blind spot: its carve-out is appended to the
# PRIMARY grant, in the SAME file, so a second-file enumeration cannot see it at all.
# The detector is the LENGTH EXCESS over the canonical body of the declared family.
# Canonical lengths, verified against the bodies in this corpus:
#   AGPL-3.0 34523 B   GPL-3.0 35149 B   LGPL-3.0 7652 B (header form varies)
set -uo pipefail
printf 'slug\tpath\tclass\tbytes\texcess_over_canonical\tcommercial_terms_in_same_file\n'
while IFS=$'\t' read -r slug path cls net agree; do
  safe="${slug//\//__}__${path//\//_}"
  f="gnu_bodies/${safe}"; [ -f "$f" ] || continue
  b=$(wc -c < "$f")
  case "$cls" in AGPL) canon=34523;; GPL) canon=35149;; *) canon=0;; esac
  [ "$canon" -eq 0 ] && continue
  ex=$((b-canon))
  # only an EXCESS can carry extra terms; a deficit is a truncation or a variant header
  [ "$ex" -gt 100 ] || continue
  hit=$(grep -ciE 'commercial licen|enterprise edition|subscription|proprietary licen|@license Enterprise|Business Source' "$f" || true)
  printf '%s\t%s\t%s\t%s\t+%s\t%s\n' "$slug" "$path" "$cls" "$b" "$ex" "$hit"
done < <(awk -F'\t' '{print $1"\t"$2"\t"$3"\t"$4"\t"$5}' agpl_v3.tsv)
