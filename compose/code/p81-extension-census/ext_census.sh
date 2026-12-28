#!/usr/bin/env bash
# p81 instrument 1 -- EXTENSION CENSUS FROM THE TARBALL. Pays pass 80's headline nomination:
# "take the extension census from the tarball FIRST, then classify, THEN ask the question --
# never the reverse" (80-D-extension / Noise #399: a list typed from memory covered 1 of 20
# code files while the slot HITing on it).
#
# Usage: ext_census.sh <owner/repo> <branch>   -> TSV: slug branch entries ext count
# Writes the raw entry list to trees/<owner>__<repo>.txt so the census is auditable.
set -uo pipefail
slug="$1"; br="${2:-main}"
safe="${slug//\//__}"
mkdir -p trees
url="https://codeload.github.com/${slug}/tar.gz/refs/heads/${br}"
if ! curl -sfL "$url" 2>/dev/null | tar -tzf - > "trees/${safe}.txt" 2>/dev/null; then
  echo -e "${slug}\t${br}\tNOT-REACHABLE\t-\t-"; exit 0
fi
# 80-D6: strip vendored trees before counting. Enumeration does not replace the vendor distinction.
grep -vE '/(node_modules|vendor|third_party|\.git)/' "trees/${safe}.txt" \
  | grep -v '/$' > "trees/${safe}.files"
n=$(wc -l < "trees/${safe}.files")
if [ "$n" -eq 0 ]; then echo -e "${slug}\t${br}\t0\t-\t-"; exit 0; fi
# extension = final dot-suffix of the basename, lowercased; extensionless files report as (none)
awk -F/ '{print $NF}' "trees/${safe}.files" \
  | awk '{ if (match($0,/\.[A-Za-z0-9_+-]+$/)) e=tolower(substr($0,RSTART)); else e="(none)"; print e }' \
  | sort | uniq -c | sort -rn \
  | awk -v s="$slug" -v b="$br" -v n="$n" '{print s"\t"b"\t"n"\t"$2"\t"$1}'
