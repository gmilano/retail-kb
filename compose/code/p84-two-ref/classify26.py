#!/usr/bin/env python3
"""p84 — 83-G3 / nomination (2): classify the DECLARED-BUT-UNMARKED files by WHAT THEY EXPOSE.

Pass 83 found 26 files inside `crbnos/carbon`'s declared gated surface that carry NO
`SPDX-LicenseRef` marker. The nomination's reason: *manifests and AGENTS.md are what gets copied
into a proposal* -- an unmarked file in a gated surface is the one a studio hands a client without
knowing it is Enterprise.

The classes are about ROLE, not language, and every path lands in exactly one (first match wins):
  manifest   package.json / lock files / tsconfig / toml / cfg  -- copied into builds
  doc        .md .mdx .txt -- copied into proposals
  ci         .github/** and other workflow/config yaml
  asset      images, fonts, csv, sql seed data
  source     anything else with a code extension
  other      no extension or unrecognised
"""
import sys, os

MANIFEST = {"package.json", "package-lock.json", "pnpm-lock.yaml", "yarn.lock", "bun.lockb",
            "tsconfig.json", "composer.json", "composer.lock", "cargo.toml", "pyproject.toml",
            "requirements.txt", "go.mod", "go.sum", "deno.json", "turbo.json", "project.json"}
DOC_EXT = {".md", ".mdx", ".txt", ".rst", ".adoc"}
CI_EXT = {".yml", ".yaml"}
ASSET_EXT = {".png", ".jpg", ".jpeg", ".svg", ".gif", ".ico", ".woff", ".woff2", ".ttf",
             ".csv", ".sql", ".webp", ".mp4", ".pdf"}
CODE_EXT = {".ts", ".tsx", ".js", ".jsx", ".mjs", ".cjs", ".py", ".go", ".rs", ".rb", ".php",
            ".java", ".kt", ".cs", ".sh", ".sql", ".css", ".scss", ".html", ".vue", ".svelte",
            ".prisma", ".graphql", ".json"}


def classify(p):
    b = os.path.basename(p).lower()
    ext = os.path.splitext(b)[1]
    if b in MANIFEST:
        return "manifest"
    if ext in DOC_EXT or b in {"agents.md", "readme", "changelog"}:
        return "doc"
    if p.startswith(".github/") or ext in CI_EXT:
        return "ci"
    if ext in ASSET_EXT:
        return "asset"
    if ext in CODE_EXT:
        return "source"
    return "other"


def main():
    if len(sys.argv) < 2:
        print("usage: classify26.py <pathlist> [outfile]", file=sys.stderr)
        sys.exit(1)
    with open(sys.argv[1], encoding="utf-8") as fh:
        paths = [l.strip() for l in fh if l.strip()]
    rows = [(classify(p), p) for p in paths]
    counts = {}
    for c, _ in rows:
        counts[c] = counts.get(c, 0) + 1
    nonsource = sum(v for k, v in counts.items() if k != "source")
    print(f"total\t{len(rows)}")
    for k in sorted(counts):
        print(f"{k}\t{counts[k]}")
    print(f"NON_SOURCE_TOTAL\t{nonsource}")
    if len(sys.argv) > 2:
        with open(sys.argv[2], "w", encoding="utf-8") as fh:
            for c, p in sorted(rows):
                fh.write(f"{c}\t{p}\n")


if __name__ == "__main__":
    main()
