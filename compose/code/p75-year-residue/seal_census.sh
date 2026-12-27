#!/usr/bin/env bash
# p75 seal_census.sh -- the seal-time denominator, ZERO network calls.
# Reads only the COMMITTED census of pass 73. Reproduces every figure in
# compose/predictions_pass75.md §0.
set -u
T="${1:-../p73-ellipsis-class/norm_final.tsv}"
awk -F'\t' '{n=$5; tot++; if(n==0)z++; if(n<=40)le40++; if(n==10)l10++; if(n<400)lt400++}
  END{printf "bodies=%d  norm0=%d  <=40B=%d  ==10B=%d  <400B=%d\n", tot, z, le40, l10, lt400}' "$T"
echo "--- the <=40B population, NAMED (72-D4):"
awk -F'\t' '$5<=40{printf "%s\t%s\t%s\t%s\n", $5, $1, $3, $2}' "$T" | sort -n
