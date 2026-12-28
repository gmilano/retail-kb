#!/usr/bin/env bash
# p86 — 86-P2, STRICT. Two defects corrected here, both printed by a control:
#  86-D6  The loose filter returned 123 tokens, ABOVE the ~60 bar the seal named as indicting the
#         regex: English compound adjectives ("licence-laundering", "notice-window") are hyphenated
#         prose, not filenames.
#  86-D7  The strict filter then returned ZERO over a denominator known non-empty. Cause: the rows
#         were "TOKEN<TAB>COUNT" and the regexes anchored with `$` — end of LINE, not end of FIELD,
#         so no token could ever match. Caught ONLY because Pattern P84-6 forbids reporting a zero
#         before asserting the denominator. Mirror of media's 187-D4 (a trailing \b rejecting plurals).
set -u
cd "$(dirname "$0")" || exit 1
L26="LICENSE LICENSE.md LICENSE.txt LICENCE LICENCE.md LICENCE.txt license license.md license.txt licence licence.md licence.txt License License.md License.txt Licence.txt LICENSE-MIT LICENSE.MIT MIT-LICENSE MIT-LICENSE.txt LICENSE-APACHE COPYING COPYING.txt COPYING.md NOTICE LICENSE-GPL"
./spelling_corpus.sh 2>/dev/null | awk '{print $1"\t"$2}' | sort -k2,2 -u > counts.tsv
awk -F'\t' '{print $2}' counts.tsv \
  | grep -E '^(licen[sc]e|LICEN[SC]E|Licen[sc]e|copying|COPYING|notice|NOTICE|[Uu]nlicense|UNLICENSE)([-._][A-Za-z0-9.+-]+)+$' \
  | grep -E '\.(md|txt|rst|html|MD|TXT|Txt|php)$|[-._](MIT|APACHE|APACHE-2\.0|BSD|GPL|AGPL|LGPL|AGPL-3\.0|EE|CC-BY-4\.0|OPENLDAP|2\.0|SOURCE|RELEASE|COMMERCIAL|LESSER|Version-3)$' \
  | sort -u > derived_strict.txt
tot=$(grep -c . derived_strict.txt || true)
echo "DENOMINATOR ASSERTION (Pattern P84-6): strict file-shaped tokens = $tot"
[ "$tot" -gt 0 ] || { echo "ABORT: zero over a corpus of $(grep -c . counts.tsv) tokens — instrument at fault, not the corpus."; exit 2; }
printf '%-30s %-8s %s\n' TOKEN OCCURS IN_26_LIST
new=0
while read -r tok; do
  n=$(awk -F'\t' -v t="$tok" '$2==t{print $1}' counts.tsv | head -1)
  inl=no; for s in $L26; do [ "$s" = "$tok" ] && { inl=yes; break; }; done
  [ "$inl" = no ] && { new=$((new+1)); mark="** ABSENT"; } || mark=""
  printf '%-30s %-8s %-4s %s\n' "$tok" "${n:-?}" "$inl" "$mark"
done < derived_strict.txt
echo "---"
echo "file-shaped tokens (strict) : $tot"
echo "ABSENT from the 26-list     : $new"
