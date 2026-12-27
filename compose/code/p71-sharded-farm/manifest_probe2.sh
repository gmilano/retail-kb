#!/bin/bash
# pass 71 -- MANIFEST PROBE v2: THE ARCHIVE AXIS. Pays pass 70 nomination 1.
#
# 70-P2 reported 5 of 31 published slugs as "ZERO SOURCE FILES -- BROCHURE". Reading the
# five killed the headline: one was a specification, one a CC0 list, one an EXISTS-EMPTY
# repository, one a remote-MCP manifest -- and ONE, `YucongDuan/...`, holds 106 source files
# INSIDE A 4.4 MB ZIP. `git ls-tree` sees the zip as one blob with no code extension, so the
# probe called a repository with 106 source files empty of source.
#
# 70-D3 named it and recorded it NOT repaired, nominating the fix. This is the fix.
#
# THE AXIS: a tree holding .zip/.tar/.tar.gz/.tgz/.7z/.rar is ARCHIVE-BEARING. The probe
# CANNOT see inside without fetching the blob, so it does not claim to: ARCHIVE-BEARING is
# reported as a SEPARATE, THIRD state and explicitly NOT as "has source" or "zero source".
#
#   70-D3's lesson, applied: a shape is reported as a shape. The classifier adds a state
#   rather than guessing which of the two existing ones the new shape belongs in.
#
SRC_EXT='py|js|ts|tsx|jsx|java|go|rs|rb|php|c|h|cc|cpp|cs|swift|kt|scala|sh|bash|sql|r|m|mm|pl|lua|dart|ex|exs|clj|vue|svelte|ipynb|ps1|zig|hs|jl|f90|vb|asm|sol|tf|proto'
ARC_EXT='zip|tar|tar\.gz|tgz|7z|rar|gz|bz2|xz'
set -u
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
echo "# source extensions: $SRC_EXT"
echo "# archive extensions: $ARC_EXT"
printf '%-62s %6s %5s %5s %5s  %s\n' 'SLUG' 'FILES' 'SRC' 'MD' 'ARC' 'VERDICT  [unit: files in HEAD tree]'
n=0; z=0; a=0; u=0; e=0
for s in "$@"; do
  n=$((n+1)); d="$work/r$n"
  if ! git clone -q --filter=blob:none --no-checkout --depth 1 "https://github.com/$s" "$d" 2>/dev/null; then
    printf '%-62s %6s %5s %5s %5s  %s\n' "$s" '-' '-' '-' '-' 'UNREACHABLE (66-D3)'; u=$((u+1)); continue
  fi
  files=$(git -C "$d" ls-tree -r HEAD --name-only 2>/dev/null)
  if [ -z "$files" ]; then
    printf '%-62s %6s %5s %5s %5s  %s\n' "$s" '0' '0' '0' '0' 'EXISTS-EMPTY (zero commits -- 70-D1)'; e=$((e+1)); continue
  fi
  tot=$(printf '%s\n' "$files" | grep -c .)
  src=$(printf '%s\n' "$files" | grep -ciE "\.($SRC_EXT)$")
  md=$(printf '%s\n'  "$files" | grep -ciE '\.(md|mdx)$')
  arc=$(printf '%s\n' "$files" | grep -ciE "\.($ARC_EXT)$")
  if   [ "$src" -gt 0 ]; then v='has source'
  elif [ "$arc" -gt 0 ]; then v='*** ARCHIVE-BEARING -- source may be inside, NOT inspected (71-P5) ***'; a=$((a+1))
  else v='zero source, no archive'; z=$((z+1)); fi
  printf '%-62s %6s %5s %5s %5s  %s\n' "$s" "$tot" "$src" "$md" "$arc" "$v"
done
echo "--- probed=$n  has-source=$((n-z-a-u-e))  zero-source-no-archive=$z  ARCHIVE-BEARING=$a  empty=$e  unreachable=$u"
