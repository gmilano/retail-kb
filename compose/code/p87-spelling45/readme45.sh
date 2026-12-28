#!/usr/bin/env bash
set -u
: > readme45.tsv
printf 'slug\treadme_status\tbytes\tlicence_named\tevidence\n' >> readme45.tsv
while IFS= read -r slug; do
  [ -z "$slug" ] && continue
  hit=""; st=""; by=0
  for rf in README.md readme.md README README.rst; do
    code=$(curl -s -L -D - -o rm.tmp "https://raw.githubusercontent.com/$slug/HEAD/$rf" | grep -E '^HTTP/' | tail -1 | awk '{print $2}')
    if [ "${code:-000}" = "200" ]; then st=200; by=$(wc -c < rm.tmp); break; fi
  done
  if [ "${st:-}" = "200" ]; then
    ev=$(grep -ioE '(MIT|Apache[- ]?2\.0|AGPL(-3\.0)?|GPL(v?[23])?|BSD(-[23]-Clause)?|ISC|MPL(-2\.0)?|Unlicense|CC[ -]BY[A-Za-z0-9.-]*|proprietary|all rights reserved)[^.]{0,40}licen[cs]e|licen[cs]e[^.]{0,30}(MIT|Apache|AGPL|GPL|BSD|ISC|MPL|Unlicense)' rm.tmp | head -1)
    [ -n "$ev" ] && hit=YES || hit=no
    printf '%s\t200\t%s\t%s\t%s\n' "$slug" "$by" "$hit" "$(echo "$ev" | cut -c1-70)" >> readme45.tsv
  else
    printf '%s\t%s\t0\tno_readme\t\n' "$slug" "${code:-000}" >> readme45.tsv
  fi
  rm -f rm.tmp
done < still_none45.txt
echo "README reachable: $(awk -F'\t' 'NR>1 && $2=="200"' readme45.tsv | wc -l) / $(( $(wc -l < readme45.tsv) - 1 ))"
echo "LICENCE NAMED IN README: $(awk -F'\t' 'NR>1 && $4=="YES"' readme45.tsv | wc -l)"
