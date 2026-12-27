#!/usr/bin/env bash
# p75 url_gate.sh -- every github.com/<owner>/<repo> URL ADDED by this pass must
# resolve. Existence from `git ls-remote --symref` EXIT CODE read on its OWN LINE
# (never `$?` after a pipe -- this KB's third-pass defect). `curl -sI` is 403 on
# this session (181-R1) and is not used.
set -u
git diff -U0 -- '*.md' \
  | grep '^+' \
  | grep -ohE 'github\.com/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+' \
  | sed 's#github\.com/##' | sed 's/[.),]*$//' | sort -u > /tmp/p75urls.$$
total=0; bad=0
while read -r slug; do
    total=$((total+1))
    git ls-remote --symref "https://github.com/$slug" HEAD >/dev/null 2>&1
    rc=$?
    if [ "$rc" -ne 0 ]; then bad=$((bad+1)); echo "  DEAD exit=$rc  $slug"; fi
done < /tmp/p75urls.$$
echo "url_gate: $total distinct slugs added, $bad dead"
rm -f /tmp/p75urls.$$
[ "$bad" -eq 0 ]
