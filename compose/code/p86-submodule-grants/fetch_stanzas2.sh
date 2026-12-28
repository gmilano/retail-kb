#!/usr/bin/env bash
# p86 — STEP 1, CORRECTED. Two defects found by the controls in the first run:
#
#   86-D1  The key glob `*url*=*` is CASE-SENSITIVE in bash. `ZoneMinder/zoneminder`'s second
#          stanza writes `Url = ` with a capital U. **git's config parser is case-INSENSITIVE
#          for keys**, so that IS the submodule's URL and git reads it. The probe dropped it:
#          4 stanzas, 3 urls, and the sealed denominator of 133 came back 132. Caught by C3.
#          Exact mirror of 85-D1: there, raw.githubusercontent.com was case-SENSITIVE for a
#          FILENAME and the probe assumed otherwise. Same axis, opposite polarity, both cost a row.
#
#   86-D2  A relative `url = ../name.git` resolves against the SUPERPROJECT's remote, so from
#          `ariakit/ariakit` it is `ariakit/plus` and from `traccar/traccar` it is
#          `traccar/traccar-web`. The first normaliser stripped `../` and then rejected the
#          result for having no slash — filing 2 live GitHub slugs as NONGITHUB.
set -u
printf 'bearer\tstanza_name\turl_raw\tslug\tresolution\n'
while IFS=$'\t' read -r bearer n; do
  [ -z "${bearer:-}" ] && continue
  f="gm_$(echo "$bearer" | tr '/' '_').gitmodules"
  [ -s "$f" ] || { printf '%s\tNO_BODY\t-\t-\tno_body\n' "$bearer"; continue; }
  owner="${bearer%%/*}"
  name=""
  while IFS= read -r line; do
    key=$(printf '%s' "$line" | tr -d '\r' | sed -E 's/^[[:space:]]+//' | cut -d= -f1 \
          | tr -d '[:space:]' | tr '[:upper:]' '[:lower:]')
    case "$line" in
      *'[submodule'*)
        name=$(printf '%s' "$line" | sed -E 's/.*\[submodule[[:space:]]*"?([^"]*)"?\].*/\1/'); continue ;;
    esac
    [ "$key" = "url" ] || continue
    raw=$(printf '%s' "$line" | tr -d '\r' | sed -E 's/^[[:space:]]*[Uu][Rr][Ll][[:space:]]*=[[:space:]]*//')
    res=absolute; slug=""
    case "$raw" in
      ../*)   # relative to the superproject remote: ../x.git -> {owner}/x
        res=relative
        slug="${owner}/$(printf '%s' "$raw" | sed -E 's#^\.\./##; s#\.git$##; s#/$##')" ;;
      *github.com[:/]*)
        slug=$(printf '%s' "$raw" \
          | sed -E 's#^(https?://|ssh://)?(git@)?(www\.)?github\.com[:/]##; s#\.git$##; s#/$##') ;;
      *) res=nongithub; slug="NONGITHUB" ;;
    esac
    if [ "$slug" != "NONGITHUB" ]; then
      case "$slug" in
        */*/*) res=nongithub_deep; slug="NONGITHUB" ;;
        */*) : ;;
        *)   res=unparsed; slug="NONGITHUB" ;;
      esac
    fi
    printf '%s\t%s\t%s\t%s\t%s\n' "$bearer" "${name:-NONAME}" "$raw" "$slug" "$res"
  done < "$f"
done < bearers.tsv
