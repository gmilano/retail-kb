#!/usr/bin/env python3
"""p84 — the DECLARED gated surface of a tree, as `crbnos/carbon`'s own LICENSE clause 2 declares it.

Clause 2 declares Enterprise files as the UNION of two surfaces:
  (a) every file under `packages/ee/`        -- a PATH-PREFIX surface
  (b) every file whose BASENAME contains `.ee.` -- a BASENAME-INFIX surface

Pass 83 measured only (b) and under-counted the declared surface by 8.6x, from a clause pass 82
had already quoted in full (=> Pattern P83-5). This instrument computes BOTH and their union,
because 84-P1 is sealed on the UNION and nothing else.

In-file markers are NOT used here. Pass 83 section 3 is what happens when a marker is read as a
population, and 84-P1's probe set explicitly excludes them.

Directories (paths ending in '/') are never files. The unit is FILES, at both surfaces.
"""
import sys, os

PREFIX = "packages/ee/"
INFIX = ".ee."


def surfaces(paths):
    a, b = [], []
    for p in paths:
        if p.endswith("/"):
            continue                       # directory entry, not a file
        if p.startswith(PREFIX):
            a.append(p)
        if INFIX in os.path.basename(p):   # literal infix of the BASENAME, never the path
            b.append(p)
    return sorted(set(a)), sorted(set(b))


def main():
    if len(sys.argv) < 3:
        print("usage: surface.py trees/<key>.files <out-prefix>", file=sys.stderr)
        sys.exit(1)
    src, out = sys.argv[1], sys.argv[2]
    with open(src, encoding="utf-8", errors="replace") as fh:
        paths = [l.rstrip("\n") for l in fh if l.strip()]
    files = [p for p in paths if not p.endswith("/")]
    a, b = surfaces(paths)
    union = sorted(set(a) | set(b))
    for name, rows in (("surface_a", a), ("surface_b", b), ("gated_union", union)):
        with open(f"{out}.{name}", "w", encoding="utf-8") as fh:
            fh.writelines(r + "\n" for r in rows)
    print(f"source\t{src}")
    print(f"paths_total\t{len(paths)}")
    print(f"files_total\t{len(files)}")
    print(f"surface_a_packages_ee\t{len(a)}")
    print(f"surface_b_basename_ee\t{len(b)}")
    print(f"gated_union\t{len(union)}")


if __name__ == "__main__":
    main()
