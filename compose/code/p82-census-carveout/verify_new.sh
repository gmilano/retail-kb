#!/usr/bin/env bash
# p82 instrument 8 -- verify EVERY candidate repo at the bytes before it may enter a table.
set -uo pipefail
printf 'slug\tref\tlicense_path\tstatus\tbytes\tself_name\n'
for slug in "$@"; do
  ok=0
  for ref in main master; do
    for p in LICENSE LICENSE.md LICENSE.txt LICENCE COPYING; do
      s=$(curl -s -D - -o v.tmp --max-time 20 "https://raw.githubusercontent.com/${slug}/${ref}/${p}" 2>/dev/null | grep -i '^HTTP/' | tail -1 | awk '{print $2}')
      if [ "$s" = "200" ]; then
        cp v.tmp "new_${slug//\//__}"
        printf '%s\t%s\t%s\t200\t%s\t%s\n' "$slug" "$ref" "$p" "$(wc -c < v.tmp)" "$(python3 fam_one.py v.tmp)"
        ok=1; break 2
      fi
    done
  done
  [ "$ok" -eq 0 ] && printf '%s\t-\t-\tNO GRANT FILE FOUND\t0\t-\n' "$slug"
done
