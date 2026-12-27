#!/usr/bin/env bash
# p75 fetch_corpus.sh -- fetch every body the COMMITTED census recorded, at the
# exact slug/branch/path it recorded, and report md5 agreement against the
# stored column.  Foreground only (73-D1).  An absence is published only after a
# RETRY (73-D4: a dropped request is not a licence absence).
#
#   ./fetch_corpus.sh <norm_final.tsv> <body_dir> > fetched.tsv
#
# Bodies are written OUTSIDE the repository by design: 1,418 licence files are
# other people's copyrighted text and are not this KB's to redistribute.  Only
# the TSV of measurements is committed.
set -u
TSV="$1"; DIR="$2"; mkdir -p "$DIR"
export DIR

fetch_one() {
    IFS=$'\t' read -r slug branch path rawlen normlen fp md5 <<< "$1"
    url="https://raw.githubusercontent.com/${slug}/${branch}/${path}"
    out="$DIR/$(printf '%s' "$slug" | tr '/' '%')__$(printf '%s' "$path" | tr '/' '%')"
    code=""
    for attempt in 1 2 3; do
        code=$(curl -sS -L --max-time 45 -o "$out" -w '%{http_code}' "$url" 2>/dev/null)
        [ "$code" = "200" ] && break
        sleep $((attempt * 2))
    done
    if [ "$code" = "200" ]; then
        got=$(md5sum < "$out" | cut -d' ' -f1)
        bytes=$(wc -c < "$out" | tr -d ' ')
        agree=$([ "$got" = "$md5" ] && echo SAME || echo DIFF)
        printf '%s\t%s\t%s\t200\t%s\t%s\t%s\t%s\t%s\t%s\n' \
            "$slug" "$branch" "$path" "$bytes" "$got" "$md5" "$agree" "$normlen" "$fp"
    else
        rm -f "$out"
        printf '%s\t%s\t%s\t%s\t-\t-\t%s\tMISSING\t%s\t%s\n' \
            "$slug" "$branch" "$path" "$code" "$md5" "$normlen" "$fp"
    fi
}
export -f fetch_one

printf 'slug\tbranch\tpath\thttp\tbytes\tmd5_got\tmd5_stored\tagree\tnorm_len_p73\tfp_p73\n'
# shellcheck disable=SC2016
< "$TSV" xargs -d '\n' -P 6 -I{} bash -c 'fetch_one "$@"' _ {}
