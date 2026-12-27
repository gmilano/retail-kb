#!/usr/bin/env bash
# p75 manifest_probe.sh -- the file a LICENCE-FILENAME sweep can never see.
#
# WHY: the R-package convention writes `LICENSE` as exactly
#     YEAR: 2024
#     COPYRIGHT HOLDER: Some Person
# because CRAN REQUIRES it to.  The GRANT is declared in the package manifest
# `DESCRIPTION` as `License: MIT + file LICENSE`.  Every probe this KB has ever
# run looks for files NAMED like a licence, so the grant for this whole
# population is in a file the census structurally cannot reach.
#
#   ./manifest_probe.sh < slug<TAB>branch > manifest.tsv
set -u
printf 'slug\tbranch\thttp\tbytes\tLicense_field\n'
while IFS=$'\t' read -r slug branch; do
    tmp=$(mktemp)
    code=""
    for attempt in 1 2 3; do
        code=$(curl -sS -L --max-time 45 -o "$tmp" -w '%{http_code}' \
               "https://raw.githubusercontent.com/${slug}/${branch}/DESCRIPTION" 2>/dev/null)
        [ "$code" = "200" ] && break
        [ "$code" = "404" ] && break
        sleep $((attempt * 2))
    done
    if [ "$code" = "200" ]; then
        field=$(grep -iE '^License:' "$tmp" | head -1 | sed 's/^[Ll]icense:[[:space:]]*//' | tr -d '\r')
        printf '%s\t%s\t200\t%s\t%s\n' "$slug" "$branch" "$(wc -c < "$tmp" | tr -d ' ')" "${field:-<no License: field>}"
    else
        printf '%s\t%s\t%s\t-\t-\n' "$slug" "$branch" "$code"
    fi
    rm -f "$tmp"
done
