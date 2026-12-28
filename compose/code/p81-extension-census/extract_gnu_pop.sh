#!/usr/bin/env bash
# p81 second population (nomination 2 of pass 80): the bodies the published AGPL test may have
# mis-classified. G81 := every row of `norm_final_v2.tsv` whose raw licence body is > 20,000 B.
# GNU-family grants are the only licences in this census at that size (MIT ~1.0 KB,
# Apache-2.0 ~11 KB, GPL/AGPL/LGPL ~34-35 KB), so the length band names the GNU candidates
# WITHOUT reading a title line -- which is the point: the title line is what 80-D4 got wrong.
set -euo pipefail
SPINE="${1:-../p77-fingerprint-republish/norm_final_v2.tsv}"
awk -F'\t' '$4>20000 {print $1"\t"$2"\t"$3"\t"$4"\t"$6}' "$SPINE" | sort
