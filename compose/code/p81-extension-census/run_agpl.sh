#!/usr/bin/env bash
# p81: pass 80 nomination (2) -- fetch every G81 body and run the AGPL discriminator as a PAIR
# (case-sensitive as published, case-insensitive as patched). Printing BOTH is the measurement.
set -uo pipefail
: > agpl_scan.tsv
while IFS=$'\t' read -r slug br path rawlen fp; do
  safe="${slug//\//__}__${path//\//_}"
  code=$(curl -s -o "gnu_bodies/${safe}" -w '%{http_code}' \
    "https://raw.githubusercontent.com/${slug}/${br}/${path}")
  if [ "$code" != "200" ]; then
    printf '%s\t%s\t%s\tNOT-FETCHED\t-\t-\t-\t-\n' "$slug" "$br" "$path" >> agpl_scan.tsv; continue
  fi
  got=$(wc -c < "gnu_bodies/${safe}")
  r=$(./agpl_test.sh "gnu_bodies/${safe}")
  printf '%s\t%s\t%s\t%s\t%s\t%s\n' "$slug" "$path" "$got" "$rawlen" "$r" >> agpl_scan.tsv
done < gnu_population.tsv
echo "done: $(wc -l < agpl_scan.tsv) rows" >&2
