#!/usr/bin/env python3
"""p83 — count the GATED SURFACE of a repository tree.

Two independent markers, deliberately kept apart (82-D2: a pattern read in the wrong
role is this KB's most-reproduced defect class):

  A) BASENAME marker  — the basename contains the literal infix `.ee.`  (crbnos/carbon)
  B) CONTENT marker   — the file contains `@license Enterprise`          (twentyhq/twenty)

Marker A is computed from the path list alone and needs no file bodies.
Marker B needs bodies and is therefore computed by `content_marker.sh`, never here.

`.ee.` is matched as a LITERAL INFIX of the BASENAME, not of the path, and not as a
regex: `committee.ts`, `free.exe`, `a.eex` and `src/.ee/x.ts` must all MISS.
Directories (paths ending in `/`) are excluded — the unit is FILES.
"""
import sys, os

INFIX = ".ee."

def basename_hits(paths):
    out = []
    for p in paths:
        if p.endswith("/"):
            continue                      # directory entry, not a file
        b = os.path.basename(p)
        if INFIX in b:                    # literal infix of the BASENAME
            out.append(p)
    return out

def main():
    if len(sys.argv) < 2:
        print("usage: gated.py trees/<key>.files", file=sys.stderr); sys.exit(1)
    path = sys.argv[1]
    with open(path, encoding="utf-8", errors="replace") as fh:
        paths = [l.rstrip("\n") for l in fh if l.strip()]
    files = [p for p in paths if not p.endswith("/")]
    hits = basename_hits(paths)
    print(f"source\t{path}")
    print(f"paths_total\t{len(paths)}")
    print(f"files_total\t{len(files)}")
    print(f"basename_ee_files\t{len(hits)}")
    with open(path.replace(".files", ".ee_hits"), "w", encoding="utf-8") as fh:
        for h in sorted(hits):
            fh.write(h + "\n")

if __name__ == "__main__":
    main()
