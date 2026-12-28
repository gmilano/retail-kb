#!/usr/bin/env bash
set -u
. ./classify6.sh
. ../p86-submodule-grants/classify3.sh
: > compare36.tsv
printf 'body\tslug\tclassify3\tclassify6\n' >> compare36.tsv
find .. -path '*bodies*' -type f ! -name '*.sh' | sort | while read -r b; do
  slug=$(awk -F'\t' -v f="${b#../}" 'NR>1 && $1==f{print $2; exit}' reclass.tsv)
  printf '%s\t%s\t%s\t%s\n' "${b#../}" "${slug:-?}" "$(classify3 "$b")" "$(classify6 "$b")" >> compare36.tsv
done
tot=$(( $(wc -l < compare36.tsv) - 1 ))
echo "bodies=$tot  changed=$(awk -F'\t' 'NR>1 && $3!=$4' compare36.tsv | wc -l)"
echo "UNKNOWN: classify3=$(awk -F'\t' 'NR>1 && $3=="UNKNOWN"' compare36.tsv | wc -l) -> classify6=$(awk -F'\t' 'NR>1 && $4=="UNKNOWN"' compare36.tsv | wc -l)"
echo; echo "=== transitions ==="; awk -F'\t' 'NR>1 && $3!=$4{print $3" -> "$4}' compare36.tsv | sort | uniq -c | sort -rn
echo; echo "=== final family distribution (classify6) ==="; awk -F'\t' 'NR>1{print $4}' compare36.tsv | sort | uniq -c | sort -rn
