#!/usr/bin/env python3
"""pass63: strip MARKDOWN before you strip SEMANTICS.

WHY THIS EXISTS -- measured on the shop-trading-hours plane, retail pass 63.

`compose/pass57_mitnorm.py` is CORRECT about MIT and BLIND to Markdown. Run over
the 7 MIT licence files censused this pass it returned the canonical pass-57
instance on 6 of 7:

    fe2a9817987f / 1020   x6
    2d7495bca8c5 / 1121   x1   <- spatie/opening-hours, 1,715*, the LARGEST
                                  repository on this plane

The deviation was decomposed by CONTROLLED VARIANT, not by reading:

    baseline spatie LICENSE.md                      1121
    + inject a YEAR into the copyright line          1078   (-43)
    + strip the markdown '#' from the title line     1097   (-24)
    + both                                           1054   (-67)
    canonical MIT                                    1020   (-34 residual)

    => 43 B  yearless copyright line: COPYR requires \\d{4} and spatie writes
             "Copyright (c) Spatie bvba <info@spatie.be>" with NO YEAR
       24 B  the title line is "# The MIT License (MIT)"; the leading '# '
             defeats TITLE, which is not anchored past markdown syntax
       34 B  SEVENTEEN markdown blockquote '> ' line prefixes -- the grant is
             wrapped in a markdown quote block

*** NOT ONE BYTE OF THE 101 IS IN THE OPERATIVE GRANT. ***
Word-for-word, spatie's grant is canonical MIT. The file is a FAITHFUL MIT
licence that three independent mechanisms of ONE instrument all mis-measure,
and every one of those mechanisms is MARKDOWN RENDERING SYNTAX.

LAW 63-R1: a licence normaliser must strip MARKDOWN BEFORE it strips SEMANTICS.
`LICENSE.md` is not `LICENSE`. A title regex anchored at ^ cannot see past '# ',
a copyright regex anchored at ^ cannot see past '> ', and a word digest counts
every '>' as a word. The three defects COMPOUND and all three are invisible to
a reader, because a renderer hides exactly the characters that break the tool.

THE BROADER CLAIM, and the reason this is not a spatie bug: the fleet's licence
instruments were all written against `LICENSE`, the plain-text filename, in an
ecosystem that increasingly ships `LICENSE.md`. The normaliser is not wrong
about licences. It is wrong about FILE FORMAT, and file format is not something
a licence instrument has ever been asked to model.

Usage:  python3 -I pass63_mdnorm.py LICENCE_FILE [LICENCE_FILE ...]
        python3 -I pass63_mdnorm.py --self-test
No network, no third-party imports. Importing this module has NO side effects
(fleet law 3043-R6); the self-test is reached only through the CLI.
"""
import hashlib
import re
import sys
import unicodedata

# Per-line markdown prefixes, applied repeatedly: '> > ', '#### ', '- ', '* '.
MD_PREFIX = re.compile(r"^(?:\s*(?:>|#{1,6}|[-*+]|\d+\.)\s*)+")
TITLE = re.compile(r"^(the\s+)?mit\s+licen[cs]e\s*\(?(mit)?\)?\s*$", re.I)
# Deliberately tolerant of a MISSING year -- that is the spatie case.
COPYR = re.compile(r"^copyright\s*(\(c\)|\u00a9|\(\u00a9\))?\s*(\d{4}(\s*[-,\u2013]\s*\d{4})?)?\s*\S*", re.I)


def demarkdown(text):
    """Strip per-line markdown syntax. Returns (clean_text, artefacts_removed)."""
    out, removed = [], 0
    for line in text.splitlines():
        stripped = MD_PREFIX.sub("", line)
        if stripped != line:
            removed += 1
        out.append(stripped)
    return "\n".join(out), removed


def normalise(raw):
    """-> (digest12, length, artefacts). Markdown, title and copyright removed."""
    text = unicodedata.normalize("NFKC", raw.decode("utf-8", "replace"))
    text = text.replace("\u2019", "'").replace("\u201c", '"').replace("\u201d", '"')
    text, artefacts = demarkdown(text)
    kept = []
    for line in text.splitlines():
        probe = line.strip()
        if TITLE.match(probe) or COPYR.match(probe):
            continue
        kept.append(line)
    words = " ".join(" ".join(kept).split())
    return hashlib.sha256(words.encode()).hexdigest()[:12], len(words), artefacts


SELF_TEST = [
    # (name, bytes, expect_canonical)
    ("plain MIT, year present",
     b"MIT License\n\nCopyright (c) 2025 Paul Wang\n\nPermission is hereby granted.\n", True),
    ("markdown MIT, blockquoted, yearless",
     b"# The MIT License (MIT)\n\nCopyright (c) Spatie bvba <info@spatie.be>\n\n> Permission is hereby granted.\n", True),
    # NEGATIVE CONTROL: the gate must still SEE a changed grant.
    ("grant TEXT altered -> must NOT match the plain file",
     b"MIT License\n\nCopyright (c) 2025 Paul Wang\n\nPermission is hereby DENIED.\n", False),
    # NEGATIVE CONTROL: an empty grant must not be laundered into a licence.
    ("title + copyright only, NO grant",
     b"# MIT License\n\n> Copyright (c) 2025 Nobody\n", False),
]


def self_test():
    base, _, _ = normalise(SELF_TEST[0][1])
    ok = 0
    print(f"{'case':<48} {'digest':<13} {'len':>5} {'artefacts':>9}  result")
    for name, blob, expect_canonical in SELF_TEST:
        d, n, a = normalise(blob)
        if name.startswith("title + copyright only"):
            passed = (n == 0)
            verdict = "EMPTY detected" if passed else "LAUNDERED - FAIL"
        else:
            passed = (d == base) == expect_canonical
            verdict = "as expected" if passed else "FAIL"
        ok += passed
        print(f"{name:<48} {d:<13} {n:>5} {a:>9}  {verdict}")
    print(f"\nself-test: {ok}/{len(SELF_TEST)} passed")
    return ok == len(SELF_TEST)


if __name__ == "__main__":
    args = sys.argv[1:]
    if not args:
        sys.exit(__doc__)
    if args[0] == "--self-test":
        sys.exit(0 if self_test() else 1)
    groups = {}
    print(f"{'file':<46} {'NORMALISED':<13} {'len':>6} {'md':>4}  verdict")
    for path in args:
        with open(path, "rb") as fh:
            d, n, a = normalise(fh.read())
        if n == 0:
            v = "*** EMPTY - NO TERMS GRANTED ***"
        elif (d, n) == ("fe2a9817987f", 1020):
            v = "canonical MIT (pass 57 instance)"
        else:
            v = "UNRECOGNISED - read it by hand"
        print(f"{path.split('/')[-1][:45]:<46} {d:<13} {n:>6} {a:>4}  {v}")
        groups.setdefault((d, n), []).append(path)
    print("\n=== distinct normalised values ===")
    for (d, n), paths in sorted(groups.items(), key=lambda kv: -len(kv[1])):
        print(f"  {d} / {n:>6} B  x{len(paths)}")
