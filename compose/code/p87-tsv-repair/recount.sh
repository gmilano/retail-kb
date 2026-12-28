#!/usr/bin/env bash
set -u
. ./classify4.sh
. ../p86-submodule-grants/classify3.sh
: > compare34.tsv
printf 'body\tslug\tclassify3\tclassify4\n' >> compare34.tsv
find .. -path '*bodies*' -type f ! -name '*.sh' | sort | while read -r b; do
  slug=$(awk -F'\t' -v f="${b#../}" 'NR>1 && $1==f{print $2; exit}' reclass.tsv)
  printf '%s\t%s\t%s\t%s\n' "${b#../}" "${slug:-?}" "$(classify3 "$b")" "$(classify4 "$b")" >> compare34.tsv
done
tot=$(( $(wc -l < compare34.tsv) - 1 ))
chg=$(awk -F'\t' 'NR>1 && $3!=$4' compare34.tsv | wc -l)
u3=$(awk -F'\t' 'NR>1 && $3=="UNKNOWN"' compare34.tsv | wc -l)
u4=$(awk -F'\t' 'NR>1 && $4=="UNKNOWN"' compare34.tsv | wc -l)
echo "bodies=$tot  changed=$chg"
echo "UNKNOWN: classify3=$u3 -> classify4=$u4"
echo; echo "=== transitions ==="; awk -F'\t' 'NR>1 && $3!=$4{print $3" -> "$4}' compare34.tsv | sort | uniq -c | sort -rn
