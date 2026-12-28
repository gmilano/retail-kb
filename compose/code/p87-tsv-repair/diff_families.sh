#!/usr/bin/env bash
# p87 C6 (87-P2): join the re-classified families to the families the committed TSVs recorded.
set -u
: > recorded.tsv
awk -F'\t' 'NR>1 && $3!="NONE"{print $1"\t"$3}' tsv_inventory.tsv | while IFS=$'\t' read -r rel col; do
  f="../../$rel"
  [ -r "$f" ] || continue
  # find a slug-ish column (one containing a '/')
  slugcol=$(awk -F'\t' 'NR==2{for(i=1;i<=NF;i++) if($i ~ /^[^ \/]+\/[^ \/]+$/){print i; exit}}' "$f")
  [ -z "${slugcol:-}" ] && continue
  awk -F'\t' -v sc="$slugcol" -v fc="$col" -v src="$rel" 'NR>1 && $sc ~ /\// && $fc!="" && $fc!="-" {print $sc"\t"$fc"\t"src}' "$f" >> recorded.tsv
done
echo "recorded (slug,family) pairs: $(wc -l < recorded.tsv)"

: > family_diff.tsv
printf 'slug\trecorded\tsource_tsv\treclassified\n' >> family_diff.tsv
while IFS=$'\t' read -r slug fam src; do
  new=$(awk -F'\t' -v s="$slug" 'NR>1 && $2==s{print $3; exit}' reclass.tsv)
  [ -z "${new:-}" ] && continue
  # normalise: GPL family names vary in spelling between passes
  r=$(echo "$fam" | tr '[:lower:]' '[:upper:]' | sed -E 's/-?[0-9]+(\.[0-9]+)?$//; s/^GPL.*/GPL/; s/^AGPL.*/AGPL/; s/^LGPL.*/LGPL/; s/^APACHE.*/APACHE/')
  n=$(echo "$new" | tr '[:lower:]' '[:upper:]' | sed -E 's/-?[0-9]+(\.[0-9]+)?$//; s/^GPL.*/GPL/; s/^AGPL.*/AGPL/; s/^LGPL.*/LGPL/; s/^APACHE.*/APACHE/')
  [ "$r" != "$n" ] && printf '%s\t%s\t%s\t%s\n' "$slug" "$fam" "$src" "$new" >> family_diff.tsv
done < recorded.tsv

echo "DISAGREEMENTS: $(( $(wc -l < family_diff.tsv) - 1 ))"
echo; echo "=== distinct TSV files carrying at least one disagreement ==="
awk -F'\t' 'NR>1{print $3}' family_diff.tsv | sort | uniq -c | sort -rn
