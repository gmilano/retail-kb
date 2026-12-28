#!/usr/bin/env bash
# p85 — the per-slug body of gitmodules_probe.sh, factored out so the SAME semantics can run under
# `xargs -P`. Identical logic to the sealed sequential script: one curl, status from the LAST HTTP/
# line, submodule count from `[submodule` headers. Parallelism is a speed change, not a method change.
set -u
slug="$1"
t=$(mktemp -d)
curl -s -L -D "$t/h" -o "$t/b" --max-time 25 "https://raw.githubusercontent.com/${slug}/HEAD/.gitmodules" 2>/dev/null
st=$(grep -E '^HTTP/' "$t/h" 2>/dev/null | tail -1 | tr -d '\r' | awk '{print $2}')
st="${st:-NO_STATUS}"
if [ "$st" = "200" ]; then
  b=$(stat -c%s "$t/b")
  n=$(grep -cE '^[[:space:]]*\[submodule' "$t/b")
  p=$(grep -E '^[[:space:]]*path[[:space:]]*=' "$t/b" | head -1 | sed 's/.*=[[:space:]]*//' | tr -d '\r' | cut -c1-60)
  printf '%s\t200\t%s\t%s\t%s\n' "$slug" "$b" "$n" "${p:--}"
else
  printf '%s\t%s\t-\t-\t-\n' "$slug" "$st"
fi
rm -rf "$t"
