#!/usr/bin/env bash
# p87 C3: does a build file reference a restricted submodule BY PATH?
# grep -F on the path = literal (NOT the url), per the sealed probe set.
set -u
: > coupling87.tsv
printf 'slug\tpath\tref_file\tref_line\tref_text\n' >> coupling87.tsv
while IFS=$'\t' read -r slug path; do
  hit=0
  for b in bodies/*; do
    [ -e "$b" ] || continue
    while IFS=: read -r ln txt; do
      [ -z "${ln:-}" ] && continue
      printf '%s\t%s\t%s\t%s\t%s\n' "$slug" "$path" "$(basename "$b" | tr '_' '/' | sed 's|//|/|')" "$ln" "$(echo "$txt" | cut -c1-120)" >> coupling87.tsv
      hit=1
    done < <(grep -nF -- "$path" "$b" 2>/dev/null)
  done
  [ "$hit" = 0 ] && printf '%s\t%s\t%s\t%s\t%s\n' "$slug" "$path" "NONE" "0" "" >> coupling87.tsv
done < paths87.tsv
echo "--- coupled slugs ---"; awk -F'\t' 'NR>1 && $3!="NONE"{print $1}' coupling87.tsv | sort -u | wc -l
echo "--- uncoupled slugs ---"; awk -F'\t' 'NR>1 && $3=="NONE"{print $1}' coupling87.tsv | sort -u | wc -l
