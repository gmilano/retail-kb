#!/usr/bin/env bash
# p84 (inherited verbatim from p83) — fetch a repository's tree as a tarball from codeload.github.com and list it.
# Channel choice is MANDATED by pass 82 §15: codeload, NOT `gh api repos/{slug}` (403 this session).
# Writes:  trees/<owner>__<repo>.files   (one path per line, tarball-root prefix STRIPPED)
#          trees/<owner>__<repo>.root    (the tarball's top-level directory name = identity evidence)
#          trees/<owner>__<repo>.status  (the LAST HTTP status line — 181-R1)
# Usage: ./fetch_trees.sh owner/repo [ref]      ref defaults to HEAD (resolves the real default branch)
set -u
slug="$1"; ref="${2:-HEAD}"
key="${slug//\//__}"
mkdir -p trees tarballs
url="https://codeload.github.com/${slug}/tar.gz/${ref}"
# 181-R1: `curl -sI` is unreliable at this proxy; use -D - and read the LAST status line.
curl -s -L -D "trees/${key}.hdr" -o "tarballs/${key}.tar.gz" --max-time 600 "$url"
grep -E '^HTTP/' "trees/${key}.hdr" | tail -1 | tr -d '\r' > "trees/${key}.status"
status=$(awk '{print $2}' < "trees/${key}.status")
echo "slug=${slug} ref=${ref} status=${status} bytes=$(stat -c%s "tarballs/${key}.tar.gz" 2>/dev/null || echo 0)"
if [ "$status" != "200" ]; then
  echo "NOT 200 — no tree written for ${slug}" ; exit 2
fi
# tar -tzf gives every path; the first component is the tarball root (repo-ref), stripped below.
if ! tar -tzf "tarballs/${key}.tar.gz" > "trees/${key}.raw" 2>"trees/${key}.tarerr"; then
  echo "TAR FAILED for ${slug}: $(head -1 "trees/${key}.tarerr")" ; exit 3
fi
head -1 "trees/${key}.raw" | cut -d/ -f1 > "trees/${key}.root"
sed 's|^[^/]*/||' "trees/${key}.raw" | grep -v '^$' > "trees/${key}.files"
echo "root=$(cat "trees/${key}.root") paths=$(wc -l < "trees/${key}.files")"
