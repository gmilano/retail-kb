#!/usr/bin/env bash
# p82 instrument 1 -- NAME THE POPULATION (72-D4: a population is NAMED, never a cardinality).
# T82 = every row of the pass-77 census spine norm_final_v2.tsv that is NOT canonical MIT,
# i.e. every row that CAN carry a length excess over its family's canonical body.
# Canonical MIT is defined by the spine's own normalised fingerprint, not by a title or a length.
# Columns of the spine: slug, ref, path, raw_bytes, net_bytes, fingerprint12, md5
set -uo pipefail
SPINE=../p77-fingerprint-republish/norm_final_v2.tsv
awk -F'\t' '!($5==1020 && $6=="56959050891f")' "$SPINE" > testable_population.tsv
printf 'spine_rows\t%s\n'  "$(wc -l < "$SPINE")"
printf 'canonical_MIT\t%s\n' "$(awk -F'\t' '$5==1020 && $6=="56959050891f"' "$SPINE" | wc -l)"
printf 'T82_testable\t%s\n'  "$(wc -l < testable_population.tsv)"
