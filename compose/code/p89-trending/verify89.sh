#!/usr/bin/env bash
# p89 -- READ THE GRANT FILE, DO NOT INFER IT.  The API `license` field is a THIRD-PARTY
# ASSERTION (88-P3): NOASSERTION and NONE are records of what the API answered, not of absence.
# Every row published this pass is probed at four spellings on two branches before it is called
# unlicensed.  `curl -sI` is 403 in these sessions (15th pass), so `curl -s -o /dev/null -w` is used.
set -u
cd "$(git rev-parse --show-toplevel)" || exit 1
D=compose/code/p89-trending
printf 'slug\tapi_field\tread_result\tbytes\tfirst_line\n' > "$D/verified89.tsv"
while IFS=$'\t' read -r slug api; do
  got=""; sz=0; fl=""
  for br in main master; do
    for sp in LICENSE LICENSE.md LICENSE.txt COPYING; do
      code=$(curl -s -o "$D/bodies/tmp.$$" -w '%{http_code}' "https://raw.githubusercontent.com/$slug/$br/$sp")
      if [ "$code" = "200" ]; then
        got="$sp@$br"; sz=$(wc -c < "$D/bodies/tmp.$$"); fl=$(grep -v '^[[:space:]]*$' "$D/bodies/tmp.$$" | head -1 | cut -c1-54)
        cp "$D/bodies/tmp.$$" "$D/bodies/$(echo "$slug" | tr '/' '_')__$sp"; break 2
      fi
    done
  done
  rm -f "$D/bodies/tmp.$$"
  [ -z "$got" ] && got="NO_GRANT_FILE@4_spellings_x_2_branches"
  printf '%s\t%s\t%s\t%s\t%s\n' "$slug" "$api" "$got" "$sz" "$fl" >> "$D/verified89.tsv"
done <<ROWS
frmoretto/agentic-standards-map	CC-BY-4.0
mrkhoa99/ecomminux	Apache-2.0
Trapa-Eureka/retail-mcp	MIT
dlazy-ai/ecommerce-skills	MIT
XXm222/ecommerce-batch-listing	Apache-2.0
Stviat/retail-insight-agent	MIT
Monokayser/ai-ecommerce-analytics	MIT
nexscope-ai/nexscope-ecommerce-skills	NONE
qwqess121/ecommerce-ai-skills	NONE
nexscope-ai/nexscope-ecommerce-api	NOASSERTION
medusajs/medusa	NOASSERTION
ROWS
awk -F"\t" "{printf \"%-42s %-14s %-42s %8s  %s\\n\", \$1,\$2,\$3,\$4,\$5}" "$D/verified89.tsv"
