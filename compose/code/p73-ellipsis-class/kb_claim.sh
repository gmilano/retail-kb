#!/usr/bin/env bash
# p73 kb_claim.sh — for a slug, print what THIS KB's own published rows SAY its licence is.
# The exposure is not "the file is short"; it is "we told a studio it was permissive".
# Reads at a PINNED REF (70-R0). Prints the row, so the claim is quotable, never inferred.
set -uo pipefail
ref="${1:?need ref}"; shift
for slug in "$@"; do
  echo "######## $slug"
  for f in agents/top.md repos/foundations.md verticals/solutions.md agents/trending.md repos/trending.md compose/patterns.md; do
    git show "$ref:$f" 2>/dev/null | grep -F "github.com/$slug" | while IFS= read -r line; do
      lic=$(printf '%s' "$line" | grep -ohiE '\b(MIT|Apache-2\.0|BSD-3-Clause|BSD-2-Clause|ISC|CC0-1\.0|MIT-0|0BSD|GPL-[23]\.0|AGPL-3\.0|LGPL|MPL-2\.0|WTFPL|OSL-3\.0|Unlicense|proprietary|NOASSERTION)\b' | sort -u | tr '\n' ',' )
      printf '  [%s] licence-strings-in-row: %s\n' "$f" "${lic:-NONE}"
    done
  done
done
