#!/usr/bin/env bash
# p76 convention_probe.sh -- 76-P4 and 76-P5.
#
# 76-P4: the REUSE-style `LICENSES/` DIRECTORY convention (75-G3), found by
#        accident on openfoodfacts/openfoodfacts-python, 1 of 1 probed.  No flat
#        filename spelling set this KB has ever run can reach it.
# 76-P5: the PACKAGE MANIFEST as the grant declaration -- never probed at scale
#        by this KB, 9 of 9 on R's DESCRIPTION.
#
# The probed set is a DETERMINISTIC sample of the committed census -- every Nth
# row -- so it is reproducible and is NAMED in the scorecard (72-D4), not
# recorded as a cardinality.  181-R1: curl -sI is 403 here; status comes from
# curl's own %{http_code}.
set -u
TSV="$1"; STEP="$2"; OUT="$3"
printf 'slug\tbranch\tkind\tpath\thttp\tbytes\n' > "$OUT"
export OUT
probe_one() {
    slug="$1"; branch="$2"
    for spec in \
        "licdir:LICENSES/MIT.txt" "licdir:LICENSES/Apache-2.0.txt" \
        "licdir:LICENSES/MIT.md"  "licdir:LICENSES/GPL-3.0-or-later.txt" \
        "reuse:.reuse/dep5" "reuse:REUSE.toml" \
        "manifest:package.json" "manifest:pyproject.toml" \
        "manifest:Cargo.toml" "manifest:composer.json" "manifest:DESCRIPTION"
    do
        kind="${spec%%:*}"; path="${spec#*:}"
        code=$(curl -sS -L --max-time 20 -o /tmp/p76probe.$$ -w '%{http_code}' \
               "https://raw.githubusercontent.com/$slug/$branch/$path" 2>/dev/null)
        if [ "$code" = "200" ]; then
            b=$(wc -c < /tmp/p76probe.$$ | tr -d ' ')
            printf '%s\t%s\t%s\t%s\t200\t%s\n' "$slug" "$branch" "$kind" "$path" "$b" >> "$OUT"
        fi
        rm -f /tmp/p76probe.$$
    done
}
export -f probe_one
awk -F'\t' -v s="$STEP" 'NR % s == 1 {print $1"\t"$2}' "$TSV" \
  | xargs -d '\n' -P 8 -I{} bash -c 'IFS=$'"'"'\t'"'"' read -r a b <<< "{}"; probe_one "$a" "$b"' _
echo "probed slugs: $(awk -F'\t' -v s="$STEP" 'NR % s == 1' "$TSV" | wc -l)"
echo "hits: $(($(wc -l < "$OUT") - 1))"
