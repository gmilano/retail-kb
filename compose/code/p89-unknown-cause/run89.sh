#!/usr/bin/env bash
# p89 -- RUN. Re-derives classify7 over the WHOLE enumerated corpus rather than reading
# multi88.tsv's third column, so the 44 is reproduced and not inherited (Pattern P84-6), then
# runs cause89 over exactly the bodies classify7 calls UNKNOWN.
set -u
cd "$(git rev-parse --show-toplevel)" || exit 1
D=compose/code/p89-unknown-cause
C7=compose/code/p88-multi-family/classify7.sh
: > "$D/reclass89.tsv"
while read -r b; do printf '%s\t%s\n' "$b" "$(bash "$C7" --one "$b")" >> "$D/reclass89.tsv"; done \
  < <(bash "$D/enumerate89.sh")
echo "corpus enumerated: $(wc -l < "$D/reclass89.tsv")"
printf 'body\tcause\n' > "$D/cause89.tsv"
awk -F'\t' '$2=="UNKNOWN"{print $1}' "$D/reclass89.tsv" | while read -r b; do
  printf '%s\t%s\n' "$b" "$(bash "$D/cause89.sh" --one "$b")" >> "$D/cause89.tsv"
done
echo "UNKNOWN bodies: $(( $(wc -l < "$D/cause89.tsv") - 1 ))"
