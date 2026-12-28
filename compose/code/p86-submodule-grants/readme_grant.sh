#!/usr/bin/env bash
# p86 — 86-D5 / Pattern. A grant can live in PROSE in the README and in NO file at all.
# 41 spellings cannot see it. This reads the README of every slug still unlicensed at 41.
set -u
printf 'slug\treadme\tgrant_prose\n'
while read -r slug; do
  [ -z "${slug:-}" ] && continue
  body=$(curl -s -L --max-time 20 "https://raw.githubusercontent.com/${slug}/HEAD/README.md" 2>/dev/null)
  if [ -z "$body" ]; then printf '%s\tNO_README\t-\n' "$slug"; continue; fi
  line=$(printf '%s\n' "$body" | grep -iE 'licen[sc]ed? (under|:)|copyright and licen|GPL|MIT|Apache|BSD|proprietary' \
         | grep -viE '^\[licen[sc]e-image\]|shields\.io' | head -1 | cut -c1-150 | tr -d '\t')
  printf '%s\tYES\t%s\n' "$slug" "${line:-NONE_FOUND}"
done
