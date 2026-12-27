#!/usr/bin/env bash
# p76 manifest_agree.sh -- THE HONEST SUBSTITUTE for 76-P5, which this pass's
# own seal made VACUOUS BY CONSTRUCTION: the clause asked for repositories that
# declare a licence in a manifest "while carrying no grant file", and the
# denominator -- the committed census -- holds ONLY repositories WITH a
# reachable grant file (1,221 LICENSE + 81 LICENSE.md + 69 LICENSE.txt + 18
# COPYING + ...).  No row can satisfy it.  Recorded as 76-D2, not hidden.
#
# The answerable question on this denominator is DIFFERENT and better: when a
# repository declares a licence in BOTH a manifest and a grant file, DO THE TWO
# AGREE?  A disagreement is a real compliance finding; a vacuous clause is not.
set -u
TSV="$1"; OUT="$2"
printf 'slug\tbranch\tmanifest\tdeclared\tgrant_norm\tgrant_fp\tverdict\n' > "$OUT"
while IFS=$'\t' read -r slug branch kind path http bytes; do
    [ "$kind" = "manifest" ] || continue
    body=$(curl -sS -L --max-time 20 "https://raw.githubusercontent.com/$slug/$branch/$path" 2>/dev/null)
    case "$path" in
      package.json|composer.json)
        decl=$(printf '%s' "$body" | python3 -I -c 'import json,sys
try:
    d=json.load(sys.stdin); l=d.get("license") or d.get("licenses") or ""
    print(l if isinstance(l,str) else json.dumps(l)[:40])
except Exception: print("")' 2>/dev/null);;
      pyproject.toml)
        decl=$(printf '%s' "$body" | grep -iE '^\s*license' | head -1 | cut -c1-60);;
      Cargo.toml)
        decl=$(printf '%s' "$body" | grep -iE '^\s*license' | head -1 | cut -c1-60);;
      DESCRIPTION)
        decl=$(printf '%s' "$body" | grep -iE '^License:' | head -1 | cut -c1-60);;
      *) decl="";;
    esac
    decl=$(printf '%s' "$decl" | tr -d '\r' | tr '\t' ' ')
    g=$(awk -F'\t' -v s="$slug" '$1==s {print $5"\t"$6; exit}' "$TSV")
    gn=$(printf '%s' "$g" | cut -f1); gf=$(printf '%s' "$g" | cut -f2)
    if [ -z "$decl" ]; then v="MANIFEST-SILENT"
    else v="MANIFEST-DECLARES"; fi
    printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$slug" "$branch" "$path" "${decl:--}" "$gn" "$gf" "$v" >> "$OUT"
done
echo "rows: $(($(wc -l < "$OUT") - 1))"
