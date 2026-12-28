#!/usr/bin/env bash
# p81: dominant SOURCE extension per repository, defined in the seal BEFORE the census:
# the extension with the highest file count among those classify_ext.sh returns CODE for.
# Emits: slug  files  dominant_ext  count  share_of_code  in_pass80_list
set -uo pipefail
P80=".py .ts .js .go .rs .java"
awk -F'\t' '$3!="NOT-REACHABLE"{print $1}' census_raw.tsv | sort -u | while read -r slug; do
  tot=$(awk -F'\t' -v s="$slug" '$1==s{print $3; exit}' census_raw.tsv)
  best=""; bestn=0; codetot=0
  while IFS=$'\t' read -r ext n; do
    [ "$(./classify_ext.sh "$ext")" = "CODE" ] || continue
    codetot=$((codetot+n))
    if [ "$n" -gt "$bestn" ]; then bestn=$n; best=$ext; fi
  done < <(awk -F'\t' -v s="$slug" '$1==s{print $4"\t"$5}' census_raw.tsv)
  if [ -z "$best" ]; then echo -e "${slug}\t${tot}\tNO-CODE-FILES\t0\t-\t-"; continue; fi
  inlist=NO; for e in $P80; do [ "$e" = "$best" ] && inlist=YES; done
  share=$(awk -v a="$bestn" -v b="$codetot" 'BEGIN{printf "%.1f%%", (b?100*a/b:0)}')
  echo -e "${slug}\t${tot}\t${best}\t${bestn}\t${share}\t${inlist}"
done
