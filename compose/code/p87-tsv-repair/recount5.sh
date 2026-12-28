#!/usr/bin/env bash
set -u
. ./classify5.sh
. ../p86-submodule-grants/classify3.sh
: > compare35.tsv
printf 'body\tslug\tclassify3\tclassify5\n' >> compare35.tsv
find .. -path '*bodies*' -type f ! -name '*.sh' | sort | while read -r b; do
  slug=$(awk -F'\t' -v f="${b#../}" 'NR>1 && $1==f{print $2; exit}' reclass.tsv)
  printf '%s\t%s\t%s\t%s\n' "${b#../}" "${slug:-?}" "$(classify3 "$b")" "$(classify5 "$b")" >> compare35.tsv
done
tot=$(( $(wc -l < compare35.tsv) - 1 ))
echo "bodies=$tot  changed=$(awk -F'\t' 'NR>1 && $3!=$4' compare35.tsv | wc -l)"
echo "UNKNOWN: classify3=$(awk -F'\t' 'NR>1 && $3=="UNKNOWN"' compare35.tsv | wc -l) -> classify5=$(awk -F'\t' 'NR>1 && $4=="UNKNOWN"' compare35.tsv | wc -l)"
echo; echo "=== transitions ==="; awk -F'\t' 'NR>1 && $3!=$4{print $3" -> "$4}' compare35.tsv | sort | uniq -c | sort -rn
echo; echo "=== final family distribution (classify5) ==="; awk -F'\t' 'NR>1{print $4}' compare35.tsv | sort | uniq -c | sort -rn
