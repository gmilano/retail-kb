#!/usr/bin/env bash
# p75 spelling_probe.sh -- for every body the census records BELOW 400 B
# normalised, probe every other spelling on the RECORDED branch and report each
# one that answers 200 with its normalised length.
#
# Pattern P74-3 is obeyed literally: EVERY spelling is probed and EVERY 200 is
# reported.  A 200 is the FIRST answer, not THE answer, so this script never
# stops at the first hit -- the hits are published and the ORDER is visible.
# 72-D1: the spelling set is PRINTED, not merely used.
#
#   ./spelling_probe.sh <norm_final.tsv> <max_norm_len> <scratch_dir> > probe.tsv
set -u
TSV="$1"; MAXLEN="$2"; SCRATCH="$3"; mkdir -p "$SCRATCH"
HERE="$(cd "$(dirname "$0")" && pwd)"
export SCRATCH HERE

SPELLINGS="LICENSE LICENSE.md LICENSE.txt LICENSE.rst LICENCE LICENCE.md LICENCE.txt \
license license.md license.txt licence licence.md licence.txt \
License License.md License.txt Licence Licence.md \
COPYING COPYING.md LICENSE-MIT LICENSE-MIT.md LICENSE-APACHE LICENSE.Rmd"
export SPELLINGS
echo "# spelling set ($(echo $SPELLINGS | wc -w) spellings): $SPELLINGS" >&2

probe_one() {
    IFS=$'\t' read -r slug branch path rawlen normlen fp md5 <<< "$1"
    for f in $SPELLINGS; do
        [ "$f" = "$path" ] && continue          # the file the census already read
        tmp="$SCRATCH/$(printf '%s' "$slug" | tr '/' '%')__$f"
        code=""
        for attempt in 1 2 3; do
            code=$(curl -sS -L --max-time 45 -o "$tmp" -w '%{http_code}' \
                   "https://raw.githubusercontent.com/${slug}/${branch}/${f}" 2>/dev/null)
            [ "$code" = "200" ] && break
            [ "$code" = "404" ] && break        # 404 is an answer; only retry failures
            sleep $((attempt * 2))
        done
        if [ "$code" = "200" ]; then
            read -r n nfp <<< "$(python3 -I "$HERE/norm_one.py" "$tmp")"
            printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' \
                "$slug" "$branch" "$normlen" "$f" "$(wc -c < "$tmp" | tr -d ' ')" "$n" "$nfp" \
                "$([ "$n" -ge 400 ] && echo FULL-GRANT || echo SHORT)"
        fi
        rm -f "$tmp"
    done
}
export -f probe_one

printf 'slug\tbranch\tcensus_norm\tspelling\traw\tnorm\tfp\tverdict\n'
awk -F'\t' -v m="$MAXLEN" '$5 < m' "$TSV" \
  | xargs -d '\n' -P 6 -I{} bash -c 'probe_one "$@"' _ {}
