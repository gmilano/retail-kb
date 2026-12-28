#!/usr/bin/env bash
# p87 C2: fetch candidate build files of the SUPERPROJECT from raw.githubusercontent.com.
# 181-R1: curl -sI is 403 on this session for everything; use -D - and read the LAST HTTP/ line.
set -u
BEARER="${1:-snowplow/snowplow}"
mkdir -p bodies
: > fetched.tsv
while IFS= read -r sp; do
  [ -z "$sp" ] && continue
  out="bodies/$(echo "$sp" | tr '/' '__')"
  code=$(curl -s -L -D - -o "$out" \
          "https://raw.githubusercontent.com/$BEARER/HEAD/$sp" \
         | grep -E '^HTTP/' | tail -1 | awk '{print $2}')
  code="${code:-000}"
  if [ "$code" = "200" ]; then
    printf '%s\t%s\t%s\t%s\n' "$BEARER" "$sp" "$code" "$(wc -c < "$out")" >> fetched.tsv
  else
    printf '%s\t%s\t%s\t%s\n' "$BEARER" "$sp" "$code" 0 >> fetched.tsv
    rm -f "$out"
  fi
done < spellings.txt
echo "--- status histogram ---"; awk -F'\t' '{print $3}' fetched.tsv | sort | uniq -c | sort -rn
