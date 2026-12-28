#!/usr/bin/env bash
# p87 C6b -- 87-D1 FIX. The first cut detected "family columns" by HEADER NAME, and a header
# literally named `license` holds a FILENAME (LICENSE, LICENSE.md, license.txt, COPYING).
# 1,563 "disagreements" were mostly `LICENSE -> GPL`: a filename compared against a family.
# CORRECT RULE: a column is a family column if its VALUES are drawn from the classifier's own
# vocabulary. Detected by value, never by header.
set -u
VOCAB='^(AGPL|GPL|LGPL|MPL|MIT|BSD|ISC|Apache-2\.0|APACHE|CC|ODbL|OSL|BUSL|SSPL|ELASTIC|PUBLIC_DOMAIN|POINTER|UNKNOWN|SNOWPLOW_LUL|SNOWPLOW_NONCOMMERCIAL|NO_GRANT_FILE|NONE)'

: > recorded2.tsv
find ../.. -name '*.tsv' -type f | sort | while read -r f; do
  rel="${f#../../}"
  case "$rel" in *p87-tsv-repair*) continue;; esac
  nf=$(awk -F'\t' 'NR==1{print NF}' "$f")
  slugcol=$(awk -F'\t' 'NR>1{for(i=1;i<=NF;i++) if($i ~ /^[A-Za-z0-9._-]+\/[A-Za-z0-9._-]+$/){print i; exit}}' "$f")
  [ -z "${slugcol:-}" ] && continue
  for ((c=1;c<=nf;c++)); do
    [ "$c" = "$slugcol" ] && continue
    tot=$(awk -F'\t' -v c="$c" 'NR>1 && $c!="" && $c!="-"{n++} END{print n+0}' "$f")
    [ "$tot" -lt 3 ] && continue
    hit=$(awk -F'\t' -v c="$c" -v v="$VOCAB" 'NR>1 && $c!="" && $c!="-" && toupper($c) ~ toupper(v){n++} END{print n+0}' "$f")
    # a family column: at least 80% of its non-empty values are in the vocabulary
    [ $(( hit * 100 / tot )) -lt 80 ] && continue
    awk -F'\t' -v sc="$slugcol" -v c="$c" -v src="$rel" 'NR>1 && $sc ~ /\// && $c!="" && $c!="-"{print $sc"\t"$c"\t"src}' "$f" >> recorded2.tsv
  done
done
sort -u recorded2.tsv > r2.tmp && mv r2.tmp recorded2.tsv
echo "VALUE-DETECTED (slug,family) pairs: $(wc -l < recorded2.tsv)"
echo "distinct TSVs with a real family column: $(awk -F'\t' '{print $3}' recorded2.tsv | sort -u | wc -l)"

# Only compare against a body that is a LICENCE body, not a NOTICE (control B)
awk -F'\t' 'NR>1 && $2!="HASHED" && $1 !~ /NOTICE|COPYRIGHT|LICENSE-EE/{print $2"\t"$3}' reclass.tsv | sort -u > slug_new.tsv

: > family_diff2.tsv
printf 'slug\trecorded\tsource_tsv\treclassified\n' >> family_diff2.tsv
norm() { echo "$1" | tr '[:lower:]' '[:upper:]' | sed -E 's/-?V?[0-9]+(\.[0-9]+)*$//; s/^GPL.*/GPL/; s/^AGPL.*/AGPL/; s/^LGPL.*/LGPL/; s/^APACHE.*/APACHE/; s/^NONE$|^NO_GRANT_FILE$/NONE/'; }
while IFS=$'\t' read -r slug fam src; do
  new=$(awk -F'\t' -v s="$slug" '$1==s{print $2; exit}' slug_new.tsv)
  [ -z "${new:-}" ] && continue
  [ "$(norm "$fam")" != "$(norm "$new")" ] && printf '%s\t%s\t%s\t%s\n' "$slug" "$fam" "$src" "$new" >> family_diff2.tsv
done < recorded2.tsv
echo; echo "REAL DISAGREEMENTS: $(( $(wc -l < family_diff2.tsv) - 1 ))"
echo; echo "=== by TSV file ==="; awk -F'\t' 'NR>1{print $3}' family_diff2.tsv | sort | uniq -c | sort -rn
echo; echo "=== by (recorded -> reclassified) ==="; awk -F'\t' 'NR>1{print $2" -> "$4}' family_diff2.tsv | sort | uniq -c | sort -rn | head -12
