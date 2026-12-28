#!/usr/bin/env bash
# p83 — does a slug resolve to a repository at all, and WHICH repository?
# Answers 82-D5 (slug-shaped strings probed as repositories) and 82-G2 (verdicts taken
# on 2 refs only) without `gh api repos/{slug}`, which is 403 in this session, and without
# `github.com/{slug}`, which is 403 for EVERY slug and is therefore NOT an existence test (82-D4).
#
# codeload's `tar.gz/HEAD` resolves the REAL default branch, and the tarball's root directory
# carries the repository's CURRENT name — so a renamed or redirected slug reveals itself.
# Usage: ./identity_probe.sh owner/repo
set -u
slug="$1"; key="${slug//\//__}"
mkdir -p ident
curl -s -L -D "ident/${key}.hdr" -o "ident/${key}.tgz" --max-time 300 \
     "https://codeload.github.com/${slug}/tar.gz/HEAD"
st=$(grep -E '^HTTP/' "ident/${key}.hdr" | tail -1 | tr -d '\r' | awk '{print $2}')
by=$(stat -c%s "ident/${key}.tgz" 2>/dev/null || echo 0)
root=""; n=0
if [ "$st" = "200" ] && tar -tzf "ident/${key}.tgz" > "ident/${key}.raw" 2>/dev/null; then
  root=$(head -1 "ident/${key}.raw" | cut -d/ -f1)
  n=$(wc -l < "ident/${key}.raw")
fi
printf '%s\t%s\t%s\t%s\t%s\n' "$slug" "$st" "$by" "${root:-NONE}" "$n"
