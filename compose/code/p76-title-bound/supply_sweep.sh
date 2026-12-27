#!/usr/bin/env bash
# p76 supply_sweep.sh -- 76-P7.  `75-D4` BINDS: the pass-75 sweep used
# `in:name,description,readme` and 40 of 47 hits were awesome-lists, with
# `public-apis` returning at 506,644 stars for "shopping agent".  A README is
# not a subject.  This sweep queries `in:name,description` ONLY, and every hit
# is read before it is published.
set -u
OUT="$1"
printf 'query\tslug\tstars\tlicense\tpushed\tdescription\n' > "$OUT"
while IFS= read -r q; do
    [ -z "$q" ] && continue
    gh api -X GET search/repositories \
        -f q="$q in:name,description" -f sort=stars -f order=desc -f per_page=30 \
        --jq ".items[] | [\"$q\", .full_name, (.stargazers_count|tostring),
              (.license.spdx_id // \"NONE\"), (.pushed_at // \"\"|split(\"T\")[0]),
              (.description // \"\" | gsub(\"[\\t\\n]\";\" \") | .[0:110])] | @tsv" \
        2>/dev/null >> "$OUT"
    sleep 2
done <<'Q'
shopping agent
retail agent
commerce agent
agentic commerce
retail ai assistant
product catalog agent
merchandising ai
inventory agent
storefront agent
price optimization retail
planogram
shelf detection
Q
echo "rows: $(($(wc -l < "$OUT") - 1))"
