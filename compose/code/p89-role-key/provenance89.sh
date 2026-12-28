#!/usr/bin/env bash
# p89 -- 🥇 THE DISAGREEMENT TABLE'S `recorded` COLUMN DOES NOT ALWAYS APPEAR IN THE FILE IT CITES.
# Found while decomposing 89-P2's retirements.  family_diff2.tsv row:
#   LimeSurvey/LimeSurvey  LGPL  code/p81-extension-census/agpl_v3.tsv  BSD
# agpl_v3.tsv is HEADERLESS (its first line is data) and LimeSurvey's row there reads
#   LimeSurvey/LimeSurvey  LICENSE  BSD  0  AGREE
# There is no LGPL in it.  This asks the only question that matters about a provenance column:
# is the recorded value ON the slug's own row in the source it names?
set -u
cd "$(git rev-parse --show-toplevel)" || exit 1
R=compose/code/p87-tsv-repair; D=compose/code/p89-role-key
printf 'slug\trecorded\tsource_tsv\ton_row\n' > "$D/provenance89.tsv"
ok=0; bad=0; missing=0
while IFS=$'\t' read -r slug fam src rest; do
  f="compose/$src"
  if [ ! -f "$f" ]; then printf '%s\t%s\t%s\tSOURCE_MISSING\n' "$slug" "$fam" "$src" >> "$D/provenance89.tsv"; missing=$((missing+1)); continue; fi
  # the slug's own row(s) in that file, tab-delimited, exact field match on the family value
  if awk -F'\t' -v s="$slug" -v v="$fam" '{for(i=1;i<=NF;i++) if($i==s){for(j=1;j<=NF;j++) if($j==v){found=1}}} END{exit !found}' "$f"; then
    printf '%s\t%s\t%s\tYES\n' "$slug" "$fam" "$src" >> "$D/provenance89.tsv"; ok=$((ok+1))
  else
    printf '%s\t%s\t%s\tNO\n'  "$slug" "$fam" "$src" >> "$D/provenance89.tsv"; bad=$((bad+1))
  fi
done < <(tail -n +2 "$R/family_diff2.tsv")
tot=$((ok+bad+missing))
echo "rows audited in p87 family_diff2.tsv: $tot"
echo "  recorded value IS on the slug's own row in the cited file: $ok"
echo "  recorded value is NOT anywhere on that row:                $bad  ($(awk -v a=$bad -v b=$tot 'BEGIN{printf "%.1f",a*100/b}')%)"
echo "  cited source file does not exist:                          $missing"
echo
echo "=== the same audit over p89's role-aware family_diff3.tsv ==="
ok3=0; bad3=0
while IFS=$'\t' read -r slug fam src rest; do
  f="compose/$src"; [ -f "$f" ] || continue
  if awk -F'\t' -v s="$slug" -v v="$fam" '{for(i=1;i<=NF;i++) if($i==s){for(j=1;j<=NF;j++) if($j==v){found=1}}} END{exit !found}' "$f"; then ok3=$((ok3+1)); else bad3=$((bad3+1)); fi
done < <(tail -n +2 "$D/family_diff3.tsv")
echo "  on-row: $ok3    NOT-on-row: $bad3  ($(awk -v a=$bad3 -v b=$((ok3+bad3)) 'BEGIN{if(b)printf "%.1f",a*100/b; else print 0}')%)"
