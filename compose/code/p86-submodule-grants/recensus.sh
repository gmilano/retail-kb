#!/usr/bin/env bash
# p86 — FINAL CENSUS. Re-reads every body already fetched this pass through classify3 (the
# title-LINE rule) and re-probes anything still unresolved at 41 spellings. One table, one rule.
set -u
cd "$(dirname "$0")" || exit 1
. ./classify3.sh
SPELLINGS="LICENSE LICENSE.md LICENSE.txt LICENCE LICENCE.md LICENCE.txt license license.md license.txt licence licence.md licence.txt License License.md License.txt Licence.txt LICENSE-MIT LICENSE.MIT MIT-LICENSE MIT-LICENSE.txt LICENSE-APACHE COPYING COPYING.txt COPYING.md NOTICE LICENSE-GPL LICENSE-2.0.txt LICENSE-2.0 LICENSE.rst LICENSE.html COPYRIGHT COPYRIGHT.txt UNLICENSE UNLICENSE.txt LICENSE-BSD LICENSE-APACHE-2.0 LICENSE.TXT LICENSE.MD LICENSE-EE LICENSE.AGPL.txt COPYING.LGPL NOTICE.md LICENSE-AGPL-3.0 LICENSE-CC-BY-4.0 LICENSE-MIT.md"
printf 'slug\tspelling\tstatus\tbytes\tfamily\n'
while read -r slug; do
  [ -z "${slug:-}" ] && continue
  found=0
  for sp in $SPELLINGS; do
    curl -s -L -D "h.$$" -o "b.$$" --max-time 20 "https://raw.githubusercontent.com/${slug}/HEAD/${sp}" 2>/dev/null
    st=$(grep -E '^HTTP/' "h.$$" 2>/dev/null | tail -1 | tr -d '\r' | awk '{print $2}')
    [ "${st:-}" = "200" ] || continue
    b=$(stat -c%s "b.$$"); [ "$b" -gt 0 ] || continue
    fam=$(classify3 "b.$$")
    if [ "$fam" = POINTER ]; then
      tgt=$(head -3 "b.$$" | grep -oE '\(([A-Za-z0-9._/-]+)\)' | tr -d '()' | head -1)
      if [ -n "${tgt:-}" ]; then
        curl -s -L -o "p.$$" --max-time 20 "https://raw.githubusercontent.com/${slug}/HEAD/${tgt}" 2>/dev/null
        [ -s "p.$$" ] && { fam="$(classify3 "p.$$")_via_${tgt}"; b=$(stat -c%s "p.$$"); sp="${sp}->${tgt}"; }
      fi
    fi
    printf '%s\t%s\t200\t%s\t%s\n' "$slug" "$sp" "$b" "$fam"; found=1; break
  done
  [ "$found" = 1 ] || printf '%s\t-\tNONE_AT_45_SPELLINGS\t-\t-\n' "$slug"
done
rm -f "h.$$" "b.$$" "p.$$"
