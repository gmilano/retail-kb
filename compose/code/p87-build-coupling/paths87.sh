#!/usr/bin/env bash
# p87 C1: build the probe INPUT from bytes already committed to this KB. ZERO network.
# Parses the committed .gitmodules body of snowplow/snowplow (pass 86, 39 stanzas) into
# (slug, path) and inner-joins it to the 15 verdict=DIVERGENT rows of divergence86.tsv.
# Emits paths87.tsv. Exits non-zero if the join does not produce exactly 15 rows (Pattern P84-6).
set -u
P86=../p86-submodule-grants
GM=$P86/gm_snowplow_snowplow.gitmodules
DIV=$P86/divergence86.tsv
for f in "$GM" "$DIV"; do [ -r "$f" ] || { echo "FATAL input missing: $f" >&2; exit 2; }; done

# stanza -> path/url pairs. git config keys are CASE-INSENSITIVE (86's unusable token), so match -i.
awk '
  /^[[:space:]]*\[submodule /      { name=$0; path=""; url=""; next }
  /^[[:space:]]*[Pp][Aa][Tt][Hh][[:space:]]*=/ { sub(/^[^=]*=[[:space:]]*/,""); path=$0 }
  /^[[:space:]]*[Uu][Rr][Ll][[:space:]]*=/     { sub(/^[^=]*=[[:space:]]*/,""); url=$0 }
  (path!="" && url!="") { print path "\t" url; path=""; url="" }
' "$GM" | sed 's/[[:space:]]*$//' > stanza_pairs.tsv

# url -> owner/repo, stripping scheme, host and a trailing .git
awk -F'\t' '{
  u=$2
  sub(/^[a-zA-Z+]+:\/\//,"",u); sub(/^git@/,"",u); sub(/^[^\/:]*[:\/]/,"",u)
  sub(/\.git$/,"",u)
  print u "\t" $1
}' stanza_pairs.tsv | sort -u > slug_path.tsv

awk -F'\t' 'NR>1 && $1=="snowplow/snowplow" && $5 ~ /DIVERGENT/ {print $3}' "$DIV" | sort -u > div15.txt

join -t$'\t' -1 1 -2 1 <(sort -t$'\t' -k1,1 slug_path.tsv) <(sort div15.txt) \
  > paths87.tsv

n=$(wc -l < paths87.tsv); d=$(wc -l < div15.txt)
echo "DENOMINATOR ASSERTION: divergent=$d joined_with_path=$n"
[ "$d" -eq 15 ] || { echo "FATAL: divergent rows != 15 (got $d)" >&2; exit 3; }
[ "$n" -eq 15 ] || { echo "FATAL: joined rows != 15 (got $n) -- a zero reported now would be a parse artefact" >&2; exit 4; }
echo OK
