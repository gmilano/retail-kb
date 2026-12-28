#!/usr/bin/env bash
# p83 — marker B: count FILES in an extracted tree whose CONTENT carries `@license Enterprise`.
# Separate instrument from gated.py on purpose: marker B needs bodies, marker A does not,
# and 82-D2 is what happens when one pattern is asked to play two roles.
# Usage: ./content_marker.sh <extracted-tree-dir> <outfile>
set -u
dir="$1"; out="$2"
# -r recursive, -l files-with-matches, -I skip binaries, fixed string.
grep -rlI -F '@license Enterprise' "$dir" 2>/dev/null | sed "s|^${dir%/}/||" | sort > "$out"
echo "content_marker_files $(wc -l < "$out")"
