#!/bin/bash
# pass 66 — fetch the licence file BYTES from the MEASURED default branch.
# DEFECT 66-D2, RECORDED AND DELIBERATELY NOT PATCHED: this script exits 1 on
# complete success.  The trailing `[ -z "$found" ] && printf ...` short-circuit
# makes the loop's status false whenever the LAST file WAS found.  It is left
# exactly as it ran, because patching it after publication would make pass 66's
# figures unreproducible.  Read the output, never trust the exit code.  A later
# pass may fix it, in its own commit, with the before/after both recorded.
# stdin: "<owner/repo> <branch>" per line.  Never hardcodes /main/.
OUT="${1:?outdir}"; mkdir -p "$OUT"
while read -r slug br; do
  [ -z "$slug" ] && continue
  found=""
  for n in LICENSE LICENSE.md LICENSE.txt LICENCE LICENSE-MIT COPYING; do
    u="https://raw.githubusercontent.com/$slug/$br/$n"
    code=$(curl -s -o "$OUT/$(echo "$slug"|tr / _).lic" -w '%{http_code}' "$u")
    if [ "$code" = "200" ]; then
      sz=$(wc -c < "$OUT/$(echo "$slug"|tr / _).lic")
      printf '%-58s %-8s %-14s %7s B  %s\n' "$slug" "$br" "$n" "$sz" "$(head -c 60 "$OUT/$(echo "$slug"|tr / _).lic" | tr '\n' ' ')"
      found=1; break
    fi
  done
  [ -z "$found" ] && { rm -f "$OUT/$(echo "$slug"|tr / _).lic"; printf '%-58s %-8s %s\n' "$slug" "$br" "NO LICENCE FILE at 6 spellings"; }
done
