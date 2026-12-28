#!/usr/bin/env bash
# p86 — 86-D3 GUARD. `NONE_AT_26_SPELLINGS` is produced by 26 consecutive 404s, and a repository
# that DOES NOT EXIST returns exactly that. "Exists but unlicensed" and "gone" are different
# findings and only one of them is about licensing. Existence via `git ls-remote`, the channel
# this KB has used for existence since pass 1 (gh api repos/{slug} is 403 on this session).
set -u
printf 'slug\texists\trefs\n'
while read -r slug; do
  [ -z "${slug:-}" ] && continue
  if out=$(GIT_TERMINAL_PROMPT=0 timeout 30 git ls-remote "https://github.com/${slug}" 2>/dev/null); then
    n=$(printf '%s\n' "$out" | grep -c . )
    [ "$n" -gt 0 ] && printf '%s\tYES\t%s\n' "$slug" "$n" || printf '%s\tEMPTY_REPO\t0\n' "$slug"
  else
    printf '%s\tNO\t-\n' "$slug"
  fi
done
