#!/bin/bash
# pass 66 — existence + default branch by `git ls-remote --symref`, never curl -sI.
while read -r slug; do
  [ -z "$slug" ] && continue
  out=$(timeout 40 git ls-remote --symref "https://github.com/$slug" HEAD 2>&1)
  if echo "$out" | grep -q '^ref: '; then
    printf '%-52s EXISTS  %-10s %s\n' "$slug" "$(echo "$out" | sed -n '1s|ref: refs/heads/\([^\t]*\).*|\1|p')" "$(echo "$out" | awk '/HEAD$/{print substr($1,1,12)}' | tail -1)"
  else
    printf '%-52s ABSENT-OR-PRIVATE (%s)\n' "$slug" "$(echo "$out" | head -1 | cut -c1-48)"
  fi
done
