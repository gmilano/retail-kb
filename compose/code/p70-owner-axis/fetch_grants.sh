#!/bin/bash
# pass 70 — READ THE GRANT FROM THE BYTES, ON THE MEASURED DEFAULT BRANCH (method obligation 4).
#
# NEVER a hardcoded /main/: this pass measured `ucraft-com/POS-Awesome` on `develop`,
# `odoo/odoo` on `20.0`, `CacheControl/json-rules-engine` and `wbond/vat-moss.js` on
# `master` -- 4 of 31 sampled published slugs are NOT on `main`, so a hardcoded path is
# a 13 % false-404 rate on this corpus.
#
# The branch comes from `git ls-remote --symref`; the body from raw.githubusercontent.com
# (the only non-GitHub-API host reachable on this session); the identity from
# grant_fingerprint.py, never from the API's `license.spdx_id`, which 66-R7 showed is a
# badge and not the bytes.
#
# Usage: ./fetch_grants.sh <outdir> <owner/repo> [owner/repo ...]
set -u
out="${1:?usage: $0 <outdir> <slug>...}"; shift
mkdir -p "$out"
printf '%-46s %-10s %-16s %8s  %s\n' 'SLUG' 'BRANCH' 'FILE' 'RAW B' 'NOTE'
for s in "$@"; do
  br=$(git ls-remote --symref "https://github.com/$s" HEAD 2>/dev/null | awk '/^ref:/{print $2}' | sed 's|refs/heads/||')
  if [ -z "$br" ]; then printf '%-46s %-10s %-16s %8s  %s\n' "$s" '-' '-' '-' 'no default branch (unreachable or EXISTS-EMPTY)'; continue; fi
  n=$(echo "$s" | tr '/' '~'); got=
  for f in LICENSE LICENSE.md LICENSE.txt LICENCE COPYING LICENSE-MIT; do
    code=$(curl -s -o "$out/$n.lic" -w '%{http_code}' "https://raw.githubusercontent.com/$s/$br/$f" 2>/dev/null)
    if [ "$code" = "200" ]; then got="$f"; break; fi
  done
  if [ -z "$got" ]; then rm -f "$out/$n.lic"
    printf '%-46s %-10s %-16s %8s  %s\n' "$s" "$br" 'NONE' '-' '*** NO GRANT FILE at 6 spellings ***'; continue; fi
  sz=$(wc -c < "$out/$n.lic")
  # 404-body guard: pass32 anchored the GitHub 404 body at 14 raw bytes / digest 10715a69ef79
  note=''; [ "$sz" -lt 40 ] && note='*** SUSPICIOUS: under 40 B, check for a 404 body ***'
  printf '%-46s %-10s %-16s %8s  %s\n' "$s" "$br" "$got" "$sz" "$note"
done
