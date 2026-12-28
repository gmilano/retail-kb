#!/usr/bin/env bash
# p89 -- 🔴 89-D5: slug89.sh IMPLEMENTED ONLY HALF THE SEALED RULE.
# `89-P6` seals: "a slug counts as recovered only if it comes from the body's filename OR FROM A
# SIBLING TSV IN THE BODY'S OWN INSTRUMENT DIRECTORY."  slug89.sh read filenames only and
# returned 3 of 7 -- a REFUTED verdict produced by an instrument narrower than its own bar.
# Scoring that would have been scoring against a rule this pass did not seal.  Both channels here.
set -u
cd "$(git rev-parse --show-toplevel)" || exit 1
D=compose/code/p89-unknown-cause
slug_of_name() {
  local n; n=$(basename "$1")
  printf '%s' "$n" | grep -qE '^[0-9a-f]{12}(\.txt)?$|^[0-9a-f]{32}(\.txt)?$' && { echo ""; return; }
  local base="${n%%__[Ll][Ii][Cc][Ee][Nn]*}"; base="${base%%__NOTICE*}"
  [ "$base" = "$n" ] && base="${n%%__*}"
  if printf '%s' "$base" | grep -q '__'; then printf '%s\n' "${base%%__*}/${base#*__}"
  elif printf '%s' "$base" | grep -q '_'; then printf '%s\n' "${base%%_*}/${base#*_}"
  else echo ""; fi
}
slug_of_sibling() { # look the body's stem up in any .tsv of its own instrument directory
  local b="$1" stem dir
  stem=$(basename "$b"); stem="${stem%.txt}"; dir=$(dirname "$b")/..
  # 89-D6: this pattern used `[^\n]*` between the slug and the stem.  Inside a POSIX bracket
  # expression `\n` is NOT a newline escape -- it is the two characters backslash and `n`, so
  # `[^\n]*` means "no backslash and NO LETTER n".  grep is line-based, so the correct token is
  # `.*`.  The tell was that it recovered `stateset/stateset-icommerce` (branch `master`, no `n`)
  # and silently missed `elastic/elasticsearch` and `ejosterberg/opensalestax-medusa` (branch
  # `main`, which has one).  1 of 3, and the 2 misses looked exactly like absence.
  grep -rhoE "[A-Za-z0-9._-]+/[A-Za-z0-9._-]+.*${stem}" "$dir" --include='*.tsv' 2>/dev/null \
    | head -1 | grep -oE '^[A-Za-z0-9._-]+/[A-Za-z0-9._-]+'
}
printf 'body\tfrom_name\tfrom_sibling\tslug\tchannel\n' > "$D/slug89b.tsv"
while read -r b; do
  n=$(slug_of_name "$b"); s=""
  [ -z "$n" ] && s=$(slug_of_sibling "$b")
  if   [ -n "$n" ]; then printf '%s\t%s\t\t%s\tFILENAME\n'  "$b" "$n" "$n" >> "$D/slug89b.tsv"
  elif [ -n "$s" ]; then printf '%s\t\t%s\t%s\tSIBLING_TSV\n' "$b" "$s" "$s" >> "$D/slug89b.tsv"
  else                   printf '%s\t\t\t\tNONE\n'           "$b"          >> "$D/slug89b.tsv"; fi
done < <(bash "$D/enumerate89.sh")
tot=$(( $(wc -l < "$D/slug89b.tsv") - 1 ))
echo "=== CORPUS-WIDE SLUG RECOVERY over $tot bodies ==="
tail -n +2 "$D/slug89b.tsv" | awk -F'\t' '{print $5}' | sort | uniq -c | sort -rn
rec=$(tail -n +2 "$D/slug89b.tsv" | awk -F'\t' '$5!="NONE"' | wc -l)
echo "recovered by EITHER channel: $rec of $tot ($(awk -v a=$rec -v b=$tot 'BEGIN{printf "%.1f",a*100/b}')%)"
echo "distinct repositories named: $(tail -n +2 "$D/slug89b.tsv" | awk -F'\t' '$4!=""{print $4}' | sort -u | wc -l)"
echo
echo "=== 89-P6 RE-MEASURED against the rule as SEALED ==="
awk -F'\t' '$3 ~ /^MULTI:/{print $1"\t"$3}' <(tail -n +2 compose/code/p88-multi-family/multi88.tsv) \
 | while IFS=$'\t' read -r b fam; do
    s=$(awk -F'\t' -v b="$b" '$1==b{print $4}' "$D/slug89b.tsv"); ch=$(awk -F'\t' -v b="$b" '$1==b{print $5}' "$D/slug89b.tsv")
    printf '  %-34s %-38s %s\n' "$fam" "${s:-<UNRECOVERABLE>}" "$ch"
  done
echo -n "  => traced to a slug: "
awk -F'\t' '$3 ~ /^MULTI:/{print $1}' <(tail -n +2 compose/code/p88-multi-family/multi88.tsv) \
 | while read -r b; do awk -F'\t' -v b="$b" '$1==b && $4!=""{print "x"}' "$D/slug89b.tsv"; done | wc -l | tr -d ' '
