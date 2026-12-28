#!/usr/bin/env bash
# Run the extension census over every member of D81, using the BRANCH recorded in the spine
# (80-D2: check the BRANCH before believing an absence).
set -uo pipefail
: > census_raw.tsv
while IFS=$'\t' read -r slug br path rawlen normlen fp; do
  echo "[census] $slug @ $br" >&2
  ./ext_census.sh "$slug" "$br" >> census_raw.tsv
done < population.tsv
echo "[census] done: $(wc -l < census_raw.tsv) rows" >&2
