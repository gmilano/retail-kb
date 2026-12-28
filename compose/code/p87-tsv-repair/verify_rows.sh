#!/usr/bin/env bash
# p87 C8: a row is not publishable until its repo RESOLVES. git ls-remote, because curl -sI is
# 403 on this session (15th pass) and gh api repos/{slug} is refused (session repo scoping).
set -u
: > verified87.tsv
printf 'slug\tfamily\texists\tsource_body\n' >> verified87.tsv
while IFS=$'\t' read -r slug fam body; do
  if git ls-remote "https://github.com/$slug" HEAD >/dev/null 2>&1; then ex=YES; else ex=NO; fi
  printf '%s\t%s\t%s\t%s\n' "$slug" "$fam" "$ex" "$body" >> verified87.tsv
done < candidates.tsv
echo "--- existence ---"; awk -F'\t' 'NR>1{print $3}' verified87.tsv | sort | uniq -c
