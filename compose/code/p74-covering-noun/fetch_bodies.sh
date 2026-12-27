#!/usr/bin/env bash
# p74 fetch_bodies.sh -- fetch the 22 representative bodies of the work set.
#
# One representative per DISTINCT NORMALISED BODY, at the branch and path pass 73
# recorded.  Bodies sharing a fingerprint are byte-identical after normalisation,
# so these 22 cover all 941 repositories on a multi-fingerprint length.
#
# 73-D1: runs in the FOREGROUND and prints its own final summary line.
# 72-D2 / Pattern P72-6: no exit code is ever read through a pipe.
set -u
WS="${1:-workset.tsv}"; OUT="${2:-bodies}"; MAN="${3:-fetched.tsv}"
mkdir -p "$OUT"; : > "$MAN"
n=0; ok=0; fail=0
while IFS=$'\t' read -r nlen fp cnt role slug branch path raw; do
    [ -z "${fp:-}" ] && continue
    n=$((n+1))
    url="https://raw.githubusercontent.com/${slug}/${branch}/${path}"
    dest="$OUT/${fp}.txt"
    code=$(curl -s -o "$dest" -w '%{http_code}' "$url")
    if [ "$code" = "200" ]; then
        md5=$(md5sum "$dest" | cut -d' ' -f1)
        bytes=$(wc -c < "$dest" | tr -d ' ')
        ok=$((ok+1))
    else
        md5="-"; bytes="-"; fail=$((fail+1)); rm -f "$dest"
    fi
    printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' \
        "$nlen" "$fp" "$cnt" "$role" "$slug" "$branch" "$path" "$code" "$bytes" "$md5" >> "$MAN"
done < "$WS"
echo "fetched=${ok} failed=${fail} attempted=${n}"
