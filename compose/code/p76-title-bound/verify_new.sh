#!/usr/bin/env bash
# p76 verify_new.sh -- existence + licence BODY for each candidate.
# 181-R1: `git ls-remote` exit code is read ON ITS OWN LINE, never through a
# pipe.  `curl -sI` is 403 on this session, so bodies are fetched with `curl -D -`
# and the LAST status line is read.  75-D6: this script's exit code is NOT a
# verdict -- read the TSV.
set -u
DIR="$1"; shift
mkdir -p "$DIR"
printf 'slug\texists\tlicense_path\thttp\tbytes\n'
for slug in "$@"; do
    git ls-remote --symref "https://github.com/$slug" HEAD >/dev/null 2>&1
    rc=$?
    ex=$([ $rc -eq 0 ] && echo EXISTS || echo "ABSENT(rc=$rc)")
    if [ "$ex" != "EXISTS" ]; then printf '%s\t%s\t-\t-\t-\n' "$slug" "$ex"; continue; fi
    found=""
    for br in main master; do
      for p in LICENSE LICENSE.md LICENSE.txt LICENCE LICENCE.md COPYING LICENSE-MIT LICENSE-APACHE; do
        out="$DIR/$(printf '%s' "$slug" | tr '/' '%')__$p"
        code=$(curl -sS -L --max-time 30 -o "$out" -w '%{http_code}' \
               "https://raw.githubusercontent.com/$slug/$br/$p" 2>/dev/null)
        if [ "$code" = "200" ]; then
            printf '%s\t%s\t%s\t200\t%s\n' "$slug" "$ex" "$br/$p" "$(wc -c < "$out" | tr -d ' ')"
            found=1; break
        fi
        rm -f "$out"
      done
      [ -n "$found" ] && break
    done
    [ -z "$found" ] && printf '%s\t%s\tNONE-ON-8-SPELLINGS\t404\t-\n' "$slug" "$ex"
done
