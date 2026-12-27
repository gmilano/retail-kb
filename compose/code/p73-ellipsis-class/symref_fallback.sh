#!/usr/bin/env bash
# p73 symref_fallback.sh — for slugs that batched `repo:` search did NOT return, read the
# default branch from `git ls-remote --symref` instead, and settle EXISTENCE on that channel.
#
# WHY: `repo:<slug>` returns HTTP 422 with the message "the listed users and repositories
# cannot be searched either because the resources do not exist OR you do not have permission
# to view them". THAT MESSAGE IS A DISJUNCTION AND THEREFORE NOT A MEASUREMENT. Measured this
# pass: `repo:facebook/Ax` is 422 while `ls-remote https://github.com/facebook/Ax` is exit 0.
# A second channel is the only thing that resolves which arm of the disjunction holds.
#
# 66-D3: an absence is never published until a second channel has been asked.
# Output TSV: slug  branch_or_state  source
set -uo pipefail
IN="${1:?}"; OUT="${2:?}"
: > "$OUT"
while read -r slug; do
  [ -z "$slug" ] && continue
  sr=$(git ls-remote --symref "https://github.com/$slug" HEAD 2>/dev/null); rc=$?
  if [ "$rc" -ne 0 ]; then
    printf '%s\tUNREACHABLE\tls-remote-exit-%s\n' "$slug" "$rc" >> "$OUT"; continue
  fi
  br=$(printf '%s\n' "$sr" | awk '/^ref:/{sub("refs/heads/","",$2); print $2; exit}')
  [ -z "$br" ] && br="HEAD-no-symref"
  printf '%s\t%s\tls-remote-symref\n' "$slug" "$br" >> "$OUT"
done < "$IN"
echo "live=$(grep -vc UNREACHABLE "$OUT") unreachable=$(grep -c UNREACHABLE "$OUT") of $(wc -l < "$IN")" >&2
