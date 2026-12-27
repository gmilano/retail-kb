#!/usr/bin/env bash
# p74 verify_new.sh -- existence by ls-remote EXIT CODE (181-R1: curl -sI is 403
# for everything on this session and cannot discriminate), then the licence body
# READ AT THE BYTES from raw.githubusercontent.com and normalised, never the badge.
# 72-D2 / Pattern P72-6: no exit code is ever read through a pipe.
set -u
echo -e "slug\texists\tdefault_branch\tlic_file\thttp\traw_b\tnorm_b\tfingerprint\tverdict"
while IFS=$'\t' read -r slug badge; do
    [ -z "${slug:-}" ] && continue
    out=$(mktemp)
    git ls-remote --symref "https://github.com/${slug}" HEAD > "$out" 2>&1
    rc=$?
    if [ "$rc" -ne 0 ]; then
        printf '%s\tNO(rc=%s)\t-\t-\t-\t-\t-\t-\t-\n' "$slug" "$rc"; rm -f "$out"; continue
    fi
    br=$(grep -m1 '^ref:' "$out" | sed 's|^ref: refs/heads/||; s|\tHEAD$||')
    rm -f "$out"
    [ -z "$br" ] && br=main
    found=0
    for f in LICENSE LICENSE.md LICENSE.txt LICENCE COPYING license license.txt license.md; do
        tmp=$(mktemp)
        code=$(curl -s -o "$tmp" -w '%{http_code}' "https://raw.githubusercontent.com/${slug}/${br}/${f}")
        if [ "$code" = "200" ]; then
            read -r n fp <<< "$(python3 -I norm_one.py "$tmp")"
            v="read"
            [ "$n" = "1020" ] && v="CANONICAL-MIT"
            [ "$n" = "8383" ] && v="CANONICAL-APACHE-2.0"
            [ "$n" = "29003" ] && v="CANONICAL-GPL-3.0"
            [ "$n" -lt 400 ] 2>/dev/null && v="CONVEYS-NOTHING-CANDIDATE(<400B)"
            printf '%s\tYES\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$slug" "$br" "$f" "$code" "$(wc -c < "$tmp"|tr -d ' ')" "$n" "$fp" "$v"
            rm -f "$tmp"; found=1; break
        fi
        rm -f "$tmp"
    done
    [ "$found" -eq 0 ] && printf '%s\tYES\t%s\t-\t404-on-8-spellings\t-\t-\t-\tNO-GRANT-FILE\n' "$slug" "$br"
done
