#!/usr/bin/env bash
# p74 url_gate.sh -- verify EVERY github.com URL published by pass 74.
#
# 181-R1: `curl -sI` returns 403 for every GitHub URL on this session (re-probed
# at seal time), so it cannot distinguish a live repository from a dead one and
# the task brief's instruction to use it is deliberately not followed.  Existence
# is the `git ls-remote --symref` EXIT CODE, read on its own line, never through
# a pipe (72-D2 / Pattern P72-6).
set -u
ok=0; bad=0
while read -r slug; do
    [ -z "$slug" ] && continue
    out=$(mktemp)
    git ls-remote --symref "https://github.com/${slug}" HEAD > "$out" 2>&1
    rc=$?
    if [ "$rc" -eq 0 ]; then
        ok=$((ok+1))
    else
        bad=$((bad+1)); echo "  DEAD rc=${rc}  ${slug}"
    fi
    rm -f "$out"
done
echo "live=${ok} dead=${bad} total=$((ok+bad))"
