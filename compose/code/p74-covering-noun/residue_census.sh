#!/usr/bin/env bash
# p74 residue_census.sh -- probe LICENSE.md for every repository the census
# recorded at normalised length 10 ("year: YYYY"), and report whether the real
# grant was sitting one spelling away the whole time.
set -u
echo -e "slug\tbranch\tmd_http\tmd_bytes\tmd_norm\tmd_fp\tcanonical_MIT"
while IFS=$'\t' read -r slug branch; do
    for f in LICENSE.md LICENCE.md license.md License.md; do
        tmp=$(mktemp)
        code=$(curl -s -o "$tmp" -w '%{http_code}' "https://raw.githubusercontent.com/${slug}/${branch}/${f}")
        if [ "$code" = "200" ]; then
            read -r n fp <<< "$(python3 -I norm_one.py "$tmp")"
            can="no"; [ "$n" = "1020" ] && can="YES"
            printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$slug" "$branch/$f" "$code" "$(wc -c < "$tmp" | tr -d ' ')" "$n" "$fp" "$can"
            rm -f "$tmp"; continue 2
        fi
        rm -f "$tmp"
    done
    printf '%s\t%s\t%s\t-\t-\t-\t-\n' "$slug" "$branch" "404-on-all-4-spellings"
done
