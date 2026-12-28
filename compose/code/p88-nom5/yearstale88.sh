#!/usr/bin/env bash
# p88 / 88-P4 -- THE COPYRIGHT-YEAR STALENESS DETECTOR (87-G2, Pattern P87-5), and its
# false-positive rate, which 87 left completely unmeasured on a sample of ONE.
#
# Rule: take the LATEST 4-digit year in a `Copyright` line of LICENSE, and the LATEST 4-digit
# year in a `Copyright` line of README.md.  LICENSE strictly older => STALE.
# Reachability is a PRECONDITION and is counted: a slug counts toward the 12 only if BOTH files
# return 200.  `curl -sI` is 403 in this session (181-R1) so status comes from `curl -D -` and
# the LAST HTTP line.  snowplow/snowplow is EXCLUDED -- it is the known positive, and including
# it would measure the case instead of the population.
set -u
status_and_body() { # url -> prints "CODE<TAB>body" (body only when 200)
  local u="$1" hdr bdy code
  hdr=$(mktemp); bdy=$(mktemp)
  curl -s -L --max-time 20 -o "$bdy" -D "$hdr" "$u" 2>/dev/null
  code=$(grep -E '^HTTP/' "$hdr" | tail -1 | awk '{print $2}')
  printf '%s\t%s' "${code:-000}" "$(cat "$bdy")"
  rm -f "$hdr" "$bdy"
}
latest_year() { grep -iE 'copyright' | grep -oE '(19|20)[0-9]{2}' | sort -n | tail -1; }

want=${1:-12}; got=0; probed=0; stale=0
printf 'slug\tbranch\tlic_year\treadme_year\tverdict\n'
while read -r slug; do
  [ "$got" -ge "$want" ] && break
  probed=$((probed+1))
  for br in main master; do
    lic=$(curl -s -L --max-time 20 -w '\n%{http_code}' "https://raw.githubusercontent.com/$slug/$br/LICENSE" 2>/dev/null)
    lc=$(printf '%s' "$lic" | tail -1)
    [ "$lc" = 200 ] && break
  done
  [ "$lc" = 200 ] || continue
  rme=$(curl -s -L --max-time 20 -w '\n%{http_code}' "https://raw.githubusercontent.com/$slug/$br/README.md" 2>/dev/null)
  rc=$(printf '%s' "$rme" | tail -1)
  [ "$rc" = 200 ] || continue
  ly=$(printf '%s' "$lic" | sed '$d' | latest_year)
  ry=$(printf '%s' "$rme" | sed '$d' | latest_year)
  [ -z "$ly" ] && ly=NONE; [ -z "$ry" ] && ry=NONE
  if [ "$ly" != NONE ] && [ "$ry" != NONE ] && [ "$ly" -lt "$ry" ] 2>/dev/null; then
    v=STALE; stale=$((stale+1))
  elif [ "$ly" = NONE ] || [ "$ry" = NONE ]; then v=NO_YEAR
  else v=OK; fi
  got=$((got+1))
  printf '%s\t%s\t%s\t%s\t%s\n' "$slug" "$br" "$ly" "$ry" "$v"
done < slugs_all.txt
printf '# reached=%s probed=%s stale=%s\n' "$got" "$probed" "$stale"
