#!/usr/bin/env bash
# p74 party_residue.sh -- the fourth class.
#
# The five bodies at normalised length 10 are not licences.  They are the R
# convention written by `usethis::use_mit_license()`:
#     YEAR: 2026
#     COPYRIGHT HOLDER: Somebody
# `grant_fingerprint.py`'s _COPYRIGHT regex strips "COPYRIGHT HOLDER:" but NOT
# "YEAR:", so a copyright YEAR survives into the grant and the fingerprint splits
# five grant-less files on it.  They also normalise to 10, not 0, so they evade
# the gate's own emptiness flag.
#
# HYPOTHESIS: the real MIT text for these repositories lives in LICENSE.md, which
# pass 73's census never fetched because LICENSE returned 200 first.
set -u
echo -e "slug\tfile\thttp\tbytes\tfirst_line"
for slug in Reyanda/uknpm QizhiSu/fcmsafety datazoompuc/datazoom.amazonia \
            USEPA/CompTox-ToxCast-tcpl WangLabCSU/faers; do
    br=$(grep -P "^\Q${slug}\E\t" ../p73-ellipsis-class/norm_final.tsv | head -1 | cut -f2)
    for f in LICENSE.md LICENCE.md license.md; do
        url="https://raw.githubusercontent.com/${slug}/${br}/${f}"
        tmp=$(mktemp)
        code=$(curl -s -o "$tmp" -w '%{http_code}' "$url")
        if [ "$code" = "200" ]; then
            printf '%s\t%s\t%s\t%s\t%s\n' "$slug" "$f" "$code" "$(wc -c < "$tmp" | tr -d ' ')" "$(head -1 "$tmp" | cut -c1-60)"
        fi
        rm -f "$tmp"
    done
done
