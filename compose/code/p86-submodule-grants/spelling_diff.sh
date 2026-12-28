#!/usr/bin/env bash
# p86 — 86-P2 scored. Keep only FILE-SHAPED tokens: a grant stem plus an extension or a
# hyphen/underscore suffix. A bare noun ("licence", 3,360 occurrences) is prose, not a filename —
# that is the embarrassing result this slot pre-registered, and it is why the filter exists.
set -u
cd "$(dirname "$0")" || exit 1
L26="LICENSE LICENSE.md LICENSE.txt LICENCE LICENCE.md LICENCE.txt license license.md license.txt licence licence.md licence.txt License License.md License.txt Licence.txt LICENSE-MIT LICENSE.MIT MIT-LICENSE MIT-LICENSE.txt LICENSE-APACHE COPYING COPYING.txt COPYING.md NOTICE LICENSE-GPL"
./spelling_corpus.sh 2>/dev/null | awk '{print $2"\t"$1}' \
  | grep -iE '^(licen[sc]e|copying|notice|unlicense)([-._][A-Za-z0-9.]+)+\b' \
  | grep -viE 'spdx_id|-(tracker|metadata|file|read|filename|bearing|shaped|cell|column|row|sweep|list|probe|body|bodies|note|notes|text|header|only|free|aware|less|wide|like|based|style|aside|axis|data|name|names|gate|rate|mix|count|counts|era|debt|claim|facts|fact|check|layer|plane|tier|trap|class|case|clause|regime|table)$' \
  | sort -u > derived.tsv
printf '%-26s %-8s %s\n' TOKEN OCCURS IN_26_LIST
new=0; tot=0
while IFS=$'\t' read -r tok n; do
  tot=$((tot+1)); inl=no
  for s in $L26; do [ "$s" = "$tok" ] && { inl=yes; break; }; done
  [ "$inl" = no ] && new=$((new+1))
  printf '%-26s %-8s %s\n' "$tok" "$n" "$inl"
done < derived.tsv
echo "---"
echo "file-shaped tokens derived : $tot"
echo "ABSENT from the 26-list    : $new"
