#!/usr/bin/env bash
# p87 (87-P3): re-probe the UNSELECTED published ?/NONE tier at 45 spellings.
set -u
mkdir -p bodies
: > sweep45.tsv
printf 'slug\tspelling\tstatus\tbytes\n' >> sweep45.tsv
while IFS= read -r slug; do
  [ -z "$slug" ] && continue
  found=0
  while IFS= read -r sp; do
    [ -z "$sp" ] && continue
    out="bodies/$(echo "$slug" | tr '/' '_')__$sp"
    code=$(curl -s -L -D - -o "$out" "https://raw.githubusercontent.com/$slug/HEAD/$sp" \
           | grep -E '^HTTP/' | tail -1 | awk '{print $2}')
    if [ "${code:-000}" = "200" ]; then
      printf '%s\t%s\t200\t%s\n' "$slug" "$sp" "$(wc -c < "$out")" >> sweep45.tsv
      found=1
    else
      rm -f "$out"
    fi
  done < spellings45.txt
  [ "$found" = 0 ] && printf '%s\t-\tNONE_AT_45\t-\n' "$slug" >> sweep45.tsv
done < qmark_tier.txt
echo "--- slugs with at least one grant file at 45 spellings ---"
awk -F'\t' 'NR>1 && $3=="200"{print $1}' sweep45.tsv | sort -u | wc -l
echo "--- slugs with none ---"
awk -F'\t' 'NR>1 && $3=="NONE_AT_45"{print $1}' sweep45.tsv | sort -u | tee still_none45.txt | wc -l
