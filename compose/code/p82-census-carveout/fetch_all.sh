#!/usr/bin/env bash
# p82 instrument 4 -- fetch all 722 testable licence bodies. LAST status line (181-R1).
set -uo pipefail
one(){
  IFS=$'\t' read -r slug ref path net fp md5 <<< "$1"
  safe="${slug//\//__}__${path//\//_}"
  u="https://raw.githubusercontent.com/${slug}/${ref}/${path}"
  st=$(curl -s -D - -o "bodies/${safe}" --max-time 30 "$u" 2>/dev/null | grep -i '^HTTP/' | tail -1 | awk '{print $2}')
  [ -z "$st" ] && st=ERR
  if [ "$st" = "200" ]; then b=$(wc -c < "bodies/${safe}"); m=$(md5sum < "bodies/${safe}" | cut -c1-32)
  else rm -f "bodies/${safe}"; b=0; m=NONE; fi
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$slug" "$path" "$st" "$b" "$m" "$md5" "$([ "$m" = "$md5" ] && echo same || echo DIFF)"
}
export -f one
printf 'slug\tpath\tstatus\tbytes\tmd5_now\tmd5_spine\tbyte_identity\n' > fetched.tsv
cut -f1-7 testable_population.tsv | xargs -P 8 -I{} bash -c 'one "$@"' _ {} >> fetched.tsv 2>/dev/null
printf 'DONE rows=%s  http200=%s  diff=%s\n' "$(($(wc -l < fetched.tsv)-1))" "$(awk -F'\t' 'NR>1&&$3==200' fetched.tsv|wc -l)" "$(awk -F'\t' 'NR>1&&$7=="DIFF"' fetched.tsv|wc -l)"
