#!/usr/bin/env bash
set -u
: > tsv_inventory.tsv
printf 'file\trows\tfamily_col\theader\n' >> tsv_inventory.tsv
find ../.. -name '*.tsv' -type f | sort | while read -r f; do
  hdr=$(head -1 "$f")
  col=$(echo "$hdr" | tr '\t' '\n' | grep -niE '^(family|sub_family|bearer_family|licen[cs]e|lic|fam)$' | head -1 | cut -d: -f1)
  rows=$(( $(wc -l < "$f") - 1 ))
  printf '%s\t%s\t%s\t%s\n' "${f#../../}" "$rows" "${col:-NONE}" "$(echo "$hdr" | tr '\t' ',')" >> tsv_inventory.tsv
done
echo "total TSVs: $(( $(wc -l < tsv_inventory.tsv) - 1 ))"
echo "with a family column: $(awk -F'\t' 'NR>1 && $3!="NONE"' tsv_inventory.tsv | wc -l)"
