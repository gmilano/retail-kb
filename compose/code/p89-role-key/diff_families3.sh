#!/usr/bin/env bash
# p89 -- NOMINATION 2, PAID AS A FILE.  Regenerates the family disagreement table on the
# ROLE-AWARE key and writes it BESIDE p87's, which is left exactly as published.  Passes 87 and
# 88 both published a diff over the broken key; neither re-derived the key.
set -u
cd "$(git rev-parse --show-toplevel)" || exit 1
D=compose/code/p89-role-key
R=compose/code/p87-tsv-repair
norm() { echo "$1" | tr '[:lower:]' '[:upper:]' | sed -E 's/-?V?[0-9]+(\.[0-9]+)*$//; s/^GPL.*/GPL/; s/^AGPL.*/AGPL/; s/^LGPL.*/LGPL/; s/^APACHE.*/APACHE/; s/^NONE$|^NO_GRANT_FILE$/NONE/'; }
printf 'slug\trecorded\tsource_tsv\treclassified\n' > "$D/family_diff3.tsv"
while IFS=$'\t' read -r slug fam src; do
  new=$(awk -F'\t' -v s="$slug" '$1==s{print $2; exit}' "$R/slug_new.tsv")
  [ -z "${new:-}" ] && continue
  [ "$(norm "$fam")" != "$(norm "$new")" ] && printf '%s\t%s\t%s\t%s\n' "$slug" "$fam" "$src" "$new" >> "$D/family_diff3.tsv"
done < "$D/recorded3.tsv"
n3=$(( $(wc -l < "$D/family_diff3.tsv") - 1 )); n2=$(( $(wc -l < "$R/family_diff2.tsv") - 1 ))
echo "p87 family_diff2.tsv (first-slug key): $n2 disagreements"
echo "p89 family_diff3.tsv (role-aware key): $n3 disagreements"
echo
echo "=== rows p87 ASSERTED that the role-aware key does NOT (mis-attributions retired) ==="
comm -23 <(tail -n +2 "$R/family_diff2.tsv" | cut -f1,2 | sort -u) \
         <(tail -n +2 "$D/family_diff3.tsv" | cut -f1,2 | sort -u) | tee "$D/retired.tsv" | wc -l
head -12 "$D/retired.tsv"
echo
echo "=== the 88-G2 regression control: (frappe/hrms, MIT) must be ABSENT ==="
printf '  family_diff2 (p87, broken key): '; grep -c '^frappe/hrms	MIT	' "$R/family_diff2.tsv" || true
printf '  family_diff3 (p89, role key):   '; grep -c '^frappe/hrms	MIT	' "$D/family_diff3.tsv" || true
printf '  and frappe/frappe-ui keeps its MIT in recorded3: '; grep -c '^frappe/frappe-ui	MIT' "$D/recorded3.tsv" || true
