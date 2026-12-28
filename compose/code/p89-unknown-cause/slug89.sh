#!/usr/bin/env bash
# p89 -- RECOVER THE SLUG FROM A BODY FILENAME, AND SEPARATE THE TWO KINDS OF DUPLICATE.
# 🔴 The first reading of "134 duplicate files" was WRONG and this script is the correction.
# The most-duplicated body (49x) is the VERBATIM GPL-3.0 TEXT.  Forty-nine different
# repositories shipping byte-identical GPL-3.0 is not a double-count -- it is forty-nine real
# grant files.  A denominator of "licence bodies" is only inflated where the SAME REPOSITORY is
# stored twice, which happens because this corpus uses TWO filename conventions at once:
#   compose/code/p79-verify/bodies/frappe__erpnext__license.txt   (owner__repo__file)
#   compose/code/p81-extension-census/bodies/frappe_erpnext__license.txt  (owner_repo__file)
# Same repository, same bytes, two files, counted twice in every denominator since pass 79.
set -u
cd "$(git rev-parse --show-toplevel)" || exit 1
D=compose/code/p89-unknown-cause

slug_of() { # slug_of FILENAME -> owner/repo, or empty when unrecoverable
  local n; n=$(basename "$1")
  case "$n" in
    [0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f]*) 
      # md5 / short-hash names carry no slug at all
      printf '%s' "$n" | grep -qE '^[0-9a-f]{12}(\.txt)?$|^[0-9a-f]{32}(\.txt)?$' && { echo ""; return; } ;;
  esac
  # strip the trailing file-role segment (__license.txt, __LICENSE, __NOTICE, __LICENSE.md, ...)
  local base="${n%%__[Ll][Ii][Cc][Ee][Nn]*}"; base="${base%%__NOTICE*}"
  [ "$base" = "$n" ] && base="${n%%__*}"
  # owner__repo  ->  owner/repo   |   owner_repo -> owner/repo (single underscore convention)
  if printf '%s' "$base" | grep -q '__'; then printf '%s\n' "${base%%__*}/${base#*__}"
  elif printf '%s' "$base" | grep -q '_'; then printf '%s\n' "${base%%_*}/${base#*_}"
  else echo ""; fi
}

printf 'body\tmd5\tslug\n' > "$D/slug89.tsv"
while read -r h f; do printf '%s\t%s\t%s\n' "$f" "$h" "$(slug_of "$f")" >> "$D/slug89.tsv"; done \
  < <(awk '{print $1" "$2}' "$D/hashes89.tsv")

tot=$(( $(wc -l < "$D/slug89.tsv") - 1 ))
withslug=$(tail -n +2 "$D/slug89.tsv" | awk -F'\t' '$3!=""' | wc -l)
echo "bodies:                         $tot"
echo "slug recoverable from filename: $withslug  ($(awk -v a=$withslug -v b=$tot 'BEGIN{printf "%.1f", a*100/b}')%)"
echo "slug NOT recoverable (hashed):  $((tot-withslug))"
echo
echo "=== TRUE double-counts: same slug AND same bytes, in 2+ files ==="
tail -n +2 "$D/slug89.tsv" | awk -F'\t' '$3!=""{print $2"\t"$3}' | sort | uniq -c | awk '$1>1' \
  | tee "$D/truedupes.tsv" | wc -l | xargs -I{} echo "duplicate (slug,bytes) groups: {}"
echo -n "redundant FILES from those groups: "
awk '{s+=$1-1} END{print s+0}' "$D/truedupes.tsv"
echo
echo "=== same bytes, DIFFERENT slugs (legitimate: a standard licence text) ==="
tail -n +2 "$D/slug89.tsv" | awk -F'\t' '$3!=""{print $2"\t"$3}' | sort -u | awk -F'\t' '{print $1}' \
  | sort | uniq -c | sort -rn | head -3 | awk '{printf "  %s distinct repositories ship byte-identical %s\n", $1, substr($2,1,12)"..."}'
echo
echo "=== 89-P6: can the 7 MULTI bodies be traced to a slug? ==="
awk -F'\t' '$3 ~ /^MULTI:/{print $1"\t"$3}' <(tail -n +2 compose/code/p88-multi-family/multi88.tsv) | while IFS=$'\t' read -r b fam; do
  s=$(slug_of "$b"); printf '  %-28s %-22s %s\n' "$fam" "${s:-<UNRECOVERABLE>}" "$(basename "$b" | cut -c1-34)"
done
