#!/bin/bash
# pass 67 — existence by `git ls-remote --symref`, NEVER `curl -sI` (uniform 403 through this proxy).
# Prints the MEASURED default branch, which is what the licence fetch must use.
#
# CAVEAT SEALED AT §0.1 AND REPRODUCED AGAIN THIS PASS (66-D3): through this proxy an absent
# repository, a private one and a MISTYPED SLUG all surface as
#   fatal: could not read Username for 'https://github.com'
# Absence is therefore distinguishable from EXISTENCE (a `ref:` line) but NOT from a permission
# failure. Any absence this prints must be re-checked against a search result before publication.
#
# Usage: ./exists.sh slugs.txt    (one owner/repo per line; put a negative control LAST)
while read -r s; do
  [ -z "$s" ] && continue
  out=$(GIT_TERMINAL_PROMPT=0 git ls-remote --symref "https://github.com/$s" HEAD 2>&1)
  if echo "$out" | grep -q '^ref:'; then
    br=$(echo "$out" | awk '/^ref:/{print $2}' | sed 's|refs/heads/||')
    sha=$(echo "$out" | awk '/HEAD$/&&!/^ref:/{print substr($1,1,12)}' | head -1)
    printf '%-56s EXISTS  br=%-10s %s\n' "$s" "$br" "$sha"
  else
    printf '%-56s NO-REF-LINE (absent OR denied OR mistyped): %s\n' "$s" "$(echo "$out" | head -1 | cut -c1-60)"
  fi
done < "$1"
