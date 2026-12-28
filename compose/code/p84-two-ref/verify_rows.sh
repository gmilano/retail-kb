#!/usr/bin/env bash
# p84 — verify a candidate row AT THE BYTES before it is published.
# Method inherited from p83: existence + licence body fetched from raw.githubusercontent.com at the
# ref HEAD resolves to (never a guessed `main` -- pass 83 found 4 of 7 platforms do not default to
# main), status read from the LAST HTTP/ line (181-R1, `curl -sI` is 403 at this proxy), byte
# length recorded, and the FIRST CLAUSE TITLE read from the body -- never from a badge.
set -u
spellings="LICENSE LICENSE.md LICENCE LICENCE.md LICENSE.txt COPYING COPYING.md LICENSE-MIT LICENSE-APACHE license LICENSE.MD Licence License.md MIT-LICENSE NOTICE"
printf 'slug\tlic_file\thttp\tbytes\tfirst_clause_title\n'
while read -r slug; do
  [ -z "${slug:-}" ] && continue
  found=""
  for sp in $spellings; do
    url="https://raw.githubusercontent.com/${slug}/HEAD/${sp}"
    curl -s -L -D hdr.tmp -o body.tmp --max-time 60 "$url"
    st=$(grep -E '^HTTP/' hdr.tmp | tail -1 | tr -d '\r' | awk '{print $2}')
    if [ "${st:-}" = "200" ]; then
      bytes=$(stat -c%s body.tmp)
      title=$(grep -m1 -vE '^[[:space:]]*$' body.tmp | tr -d '\r' | cut -c1-60)
      printf '%s\t%s\t%s\t%s\t%s\n' "$slug" "$sp" "$st" "$bytes" "$title"
      found=1; break
    fi
  done
  [ -n "$found" ] || printf '%s\t-\tNONE_AT_%s_SPELLINGS\t0\t-\n' "$slug" "$(echo $spellings | wc -w)"
done < candidates.txt
