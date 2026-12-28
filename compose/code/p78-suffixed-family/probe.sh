#!/usr/bin/env bash
# Pass 78 — the suffixed dual-licence probe, over the WHOLE 1,418.
# Probe set transcribed verbatim from intel/trends.md pass 77 §12 (67-R4).
# Controls C1 (positive), C2 (negative), C3 (count computed OUTSIDE the success branch),
# C5 (curl -D -, LAST status line per 181-R1).
set -u
SPINE="compose/code/p73-ellipsis-class/norm_final.tsv"
OUT="${1:?usage: probe.sh <outfile>}"
: > "$OUT"

probe_one() {
  local slug="$1" branch="$2" cur="$3" cand="$4"
  local code
  # 181-R1: read the LAST status line, so a redirect chain is not mistaken for the answer.
  code=$(curl -s -D - -o /dev/null --max-time 20 \
         "https://raw.githubusercontent.com/${slug}/${branch}/${cand}" 2>/dev/null \
         | awk '/^HTTP\//{c=$2} END{print c+0}')
  printf '%s\t%s\t%s\t%s\t%s\n' "$slug" "$branch" "$cur" "$cand" "${code:-000}"
}
export -f probe_one

# One job per (row x candidate spelling). Branch is READ from the spine, never guessed.
awk -F'\t' 'BEGIN{OFS="\t"}
  {split("LICENSE-APACHE LICENSE-MIT LICENSE-BSD LICENSE-APACHE-2.0 LICENSE-MIT.md", C, " ");
   for(i=1;i<=5;i++) print $1,$2,$3,C[i]}' "$SPINE" \
| xargs -P 24 -n 4 bash -c 'probe_one "$0" "$1" "$2" "$3"' >> "$OUT"

# C3: the figure is computed here, from the file on disk, AFTER the loop — never inside it.
echo "ROWS_IN_SPINE=$(wc -l < "$SPINE")"
echo "PROBES_WRITTEN=$(wc -l < "$OUT")"
echo "HTTP_200=$(awk -F'\t' '$5==200' "$OUT" | wc -l)"
echo "HTTP_404=$(awk -F'\t' '$5==404' "$OUT" | wc -l)"
echo "HTTP_OTHER=$(awk -F'\t' '$5!=200 && $5!=404' "$OUT" | wc -l)"
