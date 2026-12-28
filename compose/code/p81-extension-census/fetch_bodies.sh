#!/usr/bin/env bash
# p81: fetch every D81 licence body at the EXACT branch+path the spine records.
set -uo pipefail
: > fetched.tsv
while IFS=$'\t' read -r slug br path rawlen normlen fp; do
  safe="${slug//\//__}__${path//\//_}"
  code=$(curl -s -o "bodies/${safe}" -w '%{http_code}' \
    "https://raw.githubusercontent.com/${slug}/${br}/${path}")
  got=$(wc -c < "bodies/${safe}" 2>/dev/null || echo 0)
  # 70-R0 / cross-check: does the fetched body still match the length the spine recorded?
  if [ "$code" = "200" ] && [ "$got" = "$rawlen" ]; then m=LEN-MATCH
  elif [ "$code" = "200" ]; then m="LEN-DRIFT(spine=$rawlen)"
  else m=NOT-FETCHED; fi
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$slug" "$br" "$path" "$code" "$got" "$fp" "$m" >> fetched.tsv
done < population.tsv
