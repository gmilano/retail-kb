#!/usr/bin/env bash
# p73 grant_census12.sh — `72-D1` REPAIRED. Fetch the licence body at TWELVE spellings,
# BOTH CASES, on the MEASURED default branch, and SAVE THE BODY so it can be normalised.
#
# WHAT 72-D1 WAS: pass 72's sealed census used SIX spellings, ALL UPPERCASE-initial, and
# therefore published `woocommerce/woocommerce` (lowercase `license.txt`, 19,288 B, the
# largest GPL platform in retail) and `MentionNetwork/awesome-agentic-commerce` (lowercase
# `license`, 7,048 B) as GRANT-LESS. The pass's own channel control had already fetched the
# first of those two files. 2 of 3 no-grant verdicts in its on-plane set were FALSE.
#
# THE REPAIR, exactly as pass 72 §9 prescribed it: twelve spellings minimum, both cases,
# AND THE SET PRINTED IN THE OUTPUT. The 6-spelling set is NOT patched anywhere; it is
# re-run separately by `sixspell_compare.sh` so the sealed population and the corrected one
# are both legible (no instrument is edited to make this pass's corpus pass).
#
# Rules enforced:
#   - branch comes from the census TSV (field 2), MEASURED; never a hardcoded /main/
#   - 71-D2: status read from curl's %{http_code}, never from body emptiness
#   - 66-D3: no-grant is re-checked with ls-remote before the absence is published
#   - the winning spelling is recorded, so the case question stays answerable later
# Output TSV: slug  branch  spelling  http  bytes  md5
set -uo pipefail
IN="${1:?usage: grant_census12.sh <probe.tsv> <out.tsv> <bodydir>}"
OUT="${2:?}"; BODY="${3:?}"
mkdir -p "$BODY"
SPELLINGS="LICENSE LICENSE.md LICENSE.txt license license.md license.txt LICENCE licence COPYING copying LICENSE-MIT LICENSE-APACHE"
echo "SPELLING SET (${0##*/}), in probe order, $(echo $SPELLINGS | wc -w) spellings: $SPELLINGS" >&2

probe_one() {
  local slug="$1" branch="$2" sp code tmp md5
  tmp=$(mktemp)
  for sp in $SPELLINGS; do
    code=$(curl -s -o "$tmp" -w '%{http_code}' \
      "https://raw.githubusercontent.com/${slug}/${branch}/${sp}")
    if [ "$code" = "200" ]; then
      md5=$(md5sum < "$tmp" | cut -d' ' -f1)
      [ -s "$BODYDIR/$md5" ] || cp "$tmp" "$BODYDIR/$md5"
      printf '%s\t%s\t%s\t%s\t%s\t%s\n' "$slug" "$branch" "$sp" "$code" \
        "$(wc -c < "$tmp")" "$md5"
      rm -f "$tmp"; return 0
    fi
  done
  if git ls-remote "https://github.com/${slug}" HEAD >/dev/null 2>&1; then
    printf '%s\t%s\tNONE-AT-12\t404\t0\t-\n' "$slug" "$branch"
  else
    printf '%s\t%s\tUNREACHABLE\t000\t0\t-\n' "$slug" "$branch"
  fi
  rm -f "$tmp"
}
export -f probe_one; export SPELLINGS; export BODYDIR="$BODY"
cut -f1,2 "$IN" | xargs -P 12 -L 1 bash -c 'probe_one "$0" "$1"' > "$OUT"
echo "probed=$(wc -l < "$OUT") of in=$(wc -l < "$IN") bodies_saved=$(ls -1 "$BODY" | wc -l)" >&2
