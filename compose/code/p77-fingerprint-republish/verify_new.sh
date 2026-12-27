#!/usr/bin/env bash
# Pass 77: verify each candidate row at the bytes before it is published.
# existence: git ls-remote --symref (exit code + default branch). licence: raw.githubusercontent.
set -u
BODYDIR="${1:?usage: verify_new.sh BODYDIR}"; shift
printf 'slug\texists\tbranch\tlic_path\tlic_http\traw_bytes\n'
for slug in "$@"; do
  sym=$(git ls-remote --symref "https://github.com/$slug" HEAD 2>/dev/null)
  if [ -z "$sym" ]; then printf '%s\tNO\t-\t-\t-\t-\n' "$slug"; continue; fi
  br=$(printf '%s\n' "$sym" | awk '/^ref:/{sub("refs/heads/","",$2); print $2; exit}')
  [ -n "$br" ] || br=main
  found=""
  for p in LICENSE LICENSE.md LICENSE.txt LICENCE COPYING license; do
    code=$(curl -s -D - -o "$BODYDIR/$(echo "$slug" | tr '/' '_').$(echo "$p" | tr '/' '_')" --max-time 25 \
      "https://raw.githubusercontent.com/$slug/$br/$p" 2>/dev/null | grep -E '^HTTP' | tail -1 | awk '{print $2}')
    if [ "$code" = "200" ]; then
      sz=$(wc -c < "$BODYDIR/$(echo "$slug" | tr '/' '_').$(echo "$p" | tr '/' '_')")
      printf '%s\tYES\t%s\t%s\t200\t%s\n' "$slug" "$br" "$p" "$sz"; found=1; break
    else
      rm -f "$BODYDIR/$(echo "$slug" | tr '/' '_').$(echo "$p" | tr '/' '_')"
    fi
  done
  [ -n "$found" ] || printf '%s\tYES\t%s\tNONE_OF_6\t404\t0\n' "$slug" "$br"
done
