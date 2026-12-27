#!/usr/bin/env bash
# p75 verify_new.sh -- publication gate for every NEW row.
# Existence by `git ls-remote --symref` EXIT CODE read on its OWN LINE.
# Licence by FETCHING AND NORMALISING THE BODY on the MEASURED default branch --
# never from the badge (`73-P5`: NOASSERTION means nobody classified it).
# `curl -sI` is 403 on this session (181-R1) and is not used anywhere here.
set -u
HERE="$(cd "$(dirname "$0")" && pwd)"
printf 'slug\tbadge\tbranch\texists\tlic_path\tlic_raw\tlic_norm\tlic_fp\n'
while IFS=$'\t' read -r _q slug stars badge pushed branch _desc; do
    git ls-remote --symref "https://github.com/$slug" HEAD >/dev/null 2>&1
    rc=$?
    [ "$rc" -ne 0 ] && { printf '%s\t%s\t%s\tEXIT-%s\t-\t-\t-\t-\n' "$slug" "$badge" "$branch" "$rc"; continue; }
    hit=""
    for f in LICENSE LICENSE.md LICENSE.txt LICENCE LICENCE.md license license.md \
             license.txt COPYING LICENSE-MIT LICENSE-APACHE; do
        tmp=$(mktemp)
        code=$(curl -sS -L --max-time 30 -o "$tmp" -w '%{http_code}' \
               "https://raw.githubusercontent.com/$slug/$branch/$f" 2>/dev/null)
        if [ "$code" = "200" ]; then
            read -r n fp <<< "$(python3 -I "$HERE/norm_one.py" "$tmp")"
            printf '%s\t%s\t%s\tOK\t%s\t%s\t%s\t%s\n' \
                "$slug" "$badge" "$branch" "$f" "$(wc -c < "$tmp" | tr -d ' ')" "$n" "$fp"
            hit=1; rm -f "$tmp"; break
        fi
        rm -f "$tmp"
    done
    [ -z "$hit" ] && printf '%s\t%s\t%s\tOK\tNONE-on-11-spellings\t-\t-\t-\n' "$slug" "$badge" "$branch"
done
