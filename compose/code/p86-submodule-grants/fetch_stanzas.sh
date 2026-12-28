#!/usr/bin/env bash
# p86 — STEP 1. The 133 stanzas are NOT committed in this KB: `gitmodules.tsv` records
# status/bytes/submodules/first_path only, and NO `url =` line exists anywhere under
# compose/code/ (verified by grep at seal time). So the 29 bearer bodies must be re-fetched
# before any grant can be read. 181-R1: `curl -sI` is 403 for everything; read the LAST HTTP line.
set -u
printf 'bearer\tstanza_name\turl_raw\tslug\n'
while IFS=$'\t' read -r bearer n; do
  [ -z "${bearer:-}" ] && continue
  curl -s -L -D "h.$$" -o "b.$$" --max-time 25 \
    "https://raw.githubusercontent.com/${bearer}/HEAD/.gitmodules" 2>/dev/null
  st=$(grep -E '^HTTP/' "h.$$" 2>/dev/null | tail -1 | tr -d '\r' | awk '{print $2}')
  if [ "${st:-}" != "200" ]; then
    printf '%s\tFETCH_%s\t-\t-\n' "$bearer" "${st:-NOSTATUS}"; continue
  fi
  if [ ! -s "b.$$" ]; then
    printf '%s\tEMPTY_BODY_200\t-\t-\n' "$bearer"; continue
  fi
  cp "b.$$" "gm_$(echo "$bearer" | tr '/' '_').gitmodules"
  name=""
  while IFS= read -r line; do
    case "$line" in
      *'[submodule'*) name=$(printf '%s' "$line" | sed -E 's/.*\[submodule[[:space:]]*"?([^"]*)"?\].*/\1/') ;;
      *url*=*)
        raw=$(printf '%s' "$line" | sed -E 's/^[[:space:]]*url[[:space:]]*=[[:space:]]*//' | tr -d '\r')
        # normalise: https://github.com/o/r(.git), git@github.com:o/r(.git), ../o/r, ssh://...
        slug=$(printf '%s' "$raw" \
          | sed -E 's#^(https?://|ssh://)?(git@)?(www\.)?github\.com[:/]##' \
          | sed -E 's#^\.\./##' | sed -E 's#\.git$##' | sed -E 's#/$##')
        case "$slug" in
          */*/*|'') slug="NONGITHUB" ;;
          */*) : ;;
          *) slug="NONGITHUB" ;;
        esac
        case "$raw" in *github.com*|../*) : ;; *) slug="NONGITHUB" ;; esac
        printf '%s\t%s\t%s\t%s\n' "$bearer" "${name:-NONAME}" "$raw" "$slug"
        ;;
    esac
  done < "b.$$"
done < bearers.tsv
rm -f "h.$$" "b.$$"
