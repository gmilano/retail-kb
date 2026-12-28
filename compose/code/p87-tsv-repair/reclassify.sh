#!/usr/bin/env bash
# p87 C5 (87-P2): re-run pass 86's CORRECTED classifier (classify3, 3-line title) over every
# licence body this KB has committed, and diff against the family its own TSVs recorded.
# ZERO network: every input is a file already in the tree.
set -u
. ../p86-submodule-grants/classify3.sh   # defines classify3()

: > reclass.tsv
printf 'body_file\tslug\tnew_family\n' >> reclass.tsv
find .. -path '*bodies*' -type f ! -name '*.sh' | sort | while read -r b; do
  base=$(basename "$b")
  # resolve a slug from the filename where the convention carries one
  slug=$(echo "$base" \
    | sed -E 's/\.(txt|md)$//' \
    | sed -E 's/__(LICEN[CS]E|NOTICE|COPYING|LICENSE-EE|LICENSE-MIT|LICENSE-APACHE)([.-][A-Za-z0-9]+)?$//I' \
    | sed -E 's/^([^_]+)__([^_].*)$/\1\/\2/; t; s/^([^_]+)_([^_].*)$/\1\/\2/')
  case "$slug" in *[0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f]*) case "$slug" in */*) ;; *) slug="HASHED" ;; esac ;; esac
  case "$slug" in */*) ;; *) slug="HASHED" ;; esac
  printf '%s\t%s\t%s\n' "${b#../}" "$slug" "$(classify3 "$b")" >> reclass.tsv
done
echo "bodies classified: $(( $(wc -l < reclass.tsv) - 1 ))"
echo "with a resolvable slug: $(awk -F'\t' 'NR>1 && $2!="HASHED"' reclass.tsv | wc -l)"
echo; echo "=== family distribution over the committed corpus ==="
awk -F'\t' 'NR>1{print $3}' reclass.tsv | sort | uniq -c | sort -rn
