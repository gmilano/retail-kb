#!/bin/bash
# pass 67 — fetch the licence BYTES on the MEASURED default branch, eight spellings.
# Never hardcode /main/: this pass measured `master`, `19.0`, `20.0`, `develop` and `trunk`.
#
# 66-D2 FIX, and it is the reason this loop is written this way: pass 66's fetch script ended with
# `[ -z "$found" ] && printf ...`, which makes the script's exit status FALSE whenever the last file
# WAS found. 22 of 22 licences fetched correctly and it reported failure. This script therefore
# tracks a counter and exits 0 on a clean run, and the OUTPUT is what you read, not the status.
#
# Usage: ./fetch_lic.sh branches.txt outdir    (lines of "owner/repo branch")
out="${2:-lic}"; mkdir -p "$out"; n=0; miss=0
while read -r s br; do
  [ -z "$s" ] && continue
  hit=""
  for f in LICENSE LICENSE.md LICENSE.txt LICENCE LICENCE.md COPYING LICENSE-MIT license; do
    code=$(curl -s -o "$out/.tmp" -w '%{http_code}' "https://raw.githubusercontent.com/$s/$br/$f")
    if [ "$code" = "200" ]; then
      safe=$(echo "$s" | tr '/' '_'); mv "$out/.tmp" "$out/$safe.lic"
      printf '%-56s %-10s %-14s %7s B\n' "$s" "$br" "$f" "$(wc -c < "$out/$safe.lic")"
      hit=1; n=$((n+1)); break
    fi
  done
  if [ -z "$hit" ]; then printf '%-56s %-10s NO-GRANT-FILE at 8 spellings\n' "$s" "$br"; miss=$((miss+1)); fi
done < "$1"
rm -f "$out/.tmp"
echo "fetched=$n  no-grant=$miss"
exit 0
