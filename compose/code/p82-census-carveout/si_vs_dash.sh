#!/usr/bin/env bash
# p82 instrument 3 -- TEST the inherited source limit "curl -sI is 403 for everything" (82-P3).
# Every URL is probed BOTH ways and the LAST status line is read (181-R1), because the proxy
# emits its own "HTTP/1.1 200 Connection Established" first and a naive `head -1` reads THAT.
set -uo pipefail
N=${1:-60}
printf 'slug\tpath\tstatus_sI\tstatus_dashD\tagree\n'
awk -F'\t' -v n="$N" 'NR<=n{print $1"\t"$2"\t"$3}' testable_population.tsv |
while IFS=$'\t' read -r slug ref path; do
  u="https://raw.githubusercontent.com/${slug}/${ref}/${path}"
  a=$(curl -sI --max-time 25 "$u" 2>/dev/null | grep -i '^HTTP/' | tail -1 | awk '{print $2}')
  b=$(curl -s -D - -o /dev/null --max-time 25 "$u" 2>/dev/null | grep -i '^HTTP/' | tail -1 | awk '{print $2}')
  [ -z "$a" ] && a=ERR; [ -z "$b" ] && b=ERR
  if [ "$a" = "$b" ]; then ag=yes; else ag=NO; fi
  printf '%s\t%s\t%s\t%s\t%s\n' "$slug" "$path" "$a" "$b" "$ag"
done
