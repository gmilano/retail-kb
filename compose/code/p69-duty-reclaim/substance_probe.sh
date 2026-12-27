#!/bin/bash
# pass 69 — THE SUBSTANCE PROBE. Implements rule 69-R3.
#
# WHY THIS EXISTS
# ---------------
# Pass 68 published `virbahu/ai-returns-processor` as "a canonical MIT grant over nothing":
# a 4 KB repository advertising "production-ready" and "Enterprise-grade" whose `main.py`,
# `src/main.py`, `app.py`, `setup.py` and `returns_processor.py` all returned HTTP 404.
# That verdict was reached by GUESSING FIVE FILENAMES. It happened to be right. It cannot
# distinguish "no source file" from "source file I did not guess".
#
# On this plane the question is unavoidable: `topic:customs-clearance` returns 14
# repositories of which several are freight-forwarder content marketing, and
# `topic:customs-broker` returns 7 of which three are EXAM STUDY GUIDES. A star count and a
# licence file cannot tell a library from a brochure.
#
#   A BLOBLESS SHALLOW CLONE ANSWERS IT EXACTLY, IN ONE CALL, AND IT IS CHEAP.
#     git clone --depth 1 --filter=blob:none <url>
#   fetches the commit and the TREE and no file contents, so `git ls-files` prints the
#   repository's COMPLETE manifest. `git show HEAD:LICENSE` then lazily fetches that one
#   blob, which is the licence READ FROM THE BYTES on the MEASURED default branch --
#   obligation 4 -- without guessing a URL or a spelling.
#
# CHANNELS, MEASURED THIS SESSION (record them; they change between sessions):
#   WORKING : gh api search/repositories, gh api search/code, git ls-remote --symref,
#             git clone --depth 1 --filter=blob:none, raw.githubusercontent.com
#   REFUSED : gh api repos/{slug}        -> HTTP 403 "not enabled for this session"
#             gh api repos/{slug}/git/trees -> HTTP 403 (same)
#             curl -sI                  -> 403 for everything (18th consecutive pass)
# `search/repositories` still returns `default_branch`, so the measured branch survives the
# loss of `gh api repos/{slug}`. DO NOT hardcode /main/ (obligation 4).
#
# 66-D3 CAVEAT, APPLIED TO EVERY ABSENCE: an absent repository, a private one and a mistyped
# slug are indistinguishable on this channel. "GONE" below means "not reachable", never
# "deleted".
#
# Usage: ./substance_probe.sh <workdir> <owner/repo> [owner/repo ...]
# Exit status is NOT the result -- read the output (66-D2).
set -u
wd="${1:?usage: $0 <workdir> <owner/repo> ...}"; shift
[ "$#" -eq 0 ] && { echo "usage: $0 <workdir> <owner/repo> ..."; exit 2; }
mkdir -p "$wd"

CODE_RE='\.(py|js|mjs|cjs|ts|tsx|jsx|go|rs|java|kt|rb|php|cs|c|h|cpp|hpp|swift|scala|clj|ex|exs|pl|sh|sql|vue|svelte|dart|r|m)$'

printf '%-62s %-6s %-10s %5s %5s %5s  %s\n' SLUG EXISTS BRANCH FILES CODE TESTS VERDICT
for s in "$@"; do
  name=$(printf '%s' "$s" | tr '/' '_')
  sym=$(git ls-remote --symref "https://github.com/$s" HEAD 2>/dev/null | head -1)
  if [ -z "$sym" ]; then
    printf '%-62s %-6s %-10s %5s %5s %5s  %s\n' "$s" GONE - - - - 'not reachable (66-D3: absent|private|typo)'
    continue
  fi
  br=$(printf '%s' "$sym" | sed -n 's#ref: refs/heads/\([^\t]*\).*#\1#p')
  d="$wd/$name"
  [ -d "$d" ] || git clone -q --depth 1 --filter=blob:none "https://github.com/$s" "$d" 2>/dev/null
  if [ ! -d "$d/.git" ]; then
    printf '%-62s %-6s %-10s %5s %5s %5s  %s\n' "$s" yes "$br" - - - 'clone refused; manifest UNKNOWN'
    continue
  fi
  files=$(git -C "$d" ls-files | wc -l)
  code=$(git -C "$d" ls-files | grep -ciE "$CODE_RE")
  tests=$(git -C "$d" ls-files | grep -ciE '(^|/)(tests?|spec|__tests__)/|[._-](test|spec)\.' )
  if   [ "$code" -eq 0 ]; then v='*** NO CODE FILE -- document/brochure, not software ***'
  elif [ "$tests" -eq 0 ]; then v="code, NO TESTS"
  else v="code + tests"; fi
  printf '%-62s %-6s %-10s %5s %5s %5s  %s\n' "$s" yes "$br" "$files" "$code" "$tests" "$v"
done

echo
echo "=== LICENCE, READ FROM THE BYTES ON THE MEASURED BRANCH (obligation 4)"
printf '    %-56s %-26s %8s %8s\n' SLUG FILE RAW_B NORM_B
for s in "$@"; do
  name=$(printf '%s' "$s" | tr '/' '_'); d="$wd/$name"
  [ -d "$d/.git" ] || continue
  found=0
  for f in LICENSE LICENSE.md LICENSE.txt LICENCE LICENCE.md COPYING COPYING.txt LICENSE-MIT license license.md UNLICENSE NOTICE; do
    if git -C "$d" cat-file -e "HEAD:$f" 2>/dev/null; then
      raw=$(git -C "$d" show "HEAD:$f" 2>/dev/null | wc -c)
      norm=$(git -C "$d" show "HEAD:$f" 2>/dev/null | python3 -I -c "
import sys,re
t=sys.stdin.read()
t=re.sub(r'(?im)^\s*(the\s+)?(mit|isc|bsd)\s+licen[cs]e.*$','',t)
t=re.sub(r'(?im)^\s*copyright.*$','',t)
print(len(re.sub(r'\s+',' ',t).strip()))
")
      printf '    %-56s %-26s %8s %8s\n' "$s" "$f" "$raw" "$norm"
      found=1; break
    fi
  done
  [ "$found" -eq 0 ] && printf '    %-56s %-26s %8s %8s\n' "$s" '*** NO GRANT FILE (12 sp.)' - -
done
