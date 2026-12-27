#!/usr/bin/env python3
r"""pass 67 — the YEARLESS COPYRIGHT LINE, and why `pass57_mitnorm.py` rejects canonical MIT.

WHAT THIS IS, AND WHAT IT IS NOT
--------------------------------
This is a DIAGNOSTIC, not a patch.  Method obligation §5 of this KB says RUN the
committed instruments and **re-measure, never repair**.  `compose/pass57_mitnorm.py`
is therefore left exactly as it is; this file demonstrates its defect and measures
the cost, so that a later pass can fix it deliberately rather than silently.

THE DEFECT
----------
    pass57_mitnorm.py:76   COPYR = re.compile(r"^copyright\s*(\(c\)|\u00a9)?\s*\d{4}", re.I)
    grant_fingerprint.py:48      r'(?:copyright\b|\(c\)|\u00a9|all rights reserved\b).*$'

The older instrument REQUIRES a four-digit year on the copyright line.  A holder is
free to omit it, and Mage-OS does:

    Copyright (c) Mage-OS Association

That line is not stripped, its 34 bytes travel into the digest, and a byte-for-byte
canonical MIT licence is reported as "UNRECOGNISED - read it by hand".  Measured on
this plane: 2 of 7 MIT-family files, both of them real Magento RMA modules, and the
normalised-length delta is 1054 - 1020 = 34 B, which is exactly len(that line) + 1.

WHY IT MATTERS MORE THAN THE CASE DIFFERENCE PASS 66 FOUND
----------------------------------------------------------
Case folding changes a DIGEST.  This changes a VERDICT: it turns a permissive grant
a studio may build on into a file flagged for manual legal review.  A false negative
on a licence gate is the expensive direction.

CONTRACT
--------
Controls are asserted BEFORE any corpus is read, per this KB's standing rule that
the defect has been in the MEASURER for seven passes running.

Usage:
    python3 -I yearless_copyright.py --self-test
    python3 -I yearless_copyright.py LICENSE [LICENSE ...]
"""
import re
import sys

# The two anchors, copied verbatim from the committed instruments. Not imported:
# this file must keep working if either instrument is edited, and must show what
# it was compared against on the day it ran.
COPYR_WITH_YEAR = re.compile(r"^copyright\s*(\(c\)|\u00a9)?\s*\d{4}", re.I)
COPYR_ANY = re.compile(r'^(?:copyright\b|\(c\)|\u00a9|all rights reserved\b).*$', re.I)


def classify(text: str):
    """-> (n_copyright_lines, n_stripped_with_year, n_stripped_year_free, bytes_left_behind)."""
    total = stripped_year = stripped_any = left = 0
    for raw in text.splitlines():
        line = raw.strip()
        if not COPYR_ANY.match(line):
            continue
        total += 1
        if COPYR_WITH_YEAR.match(line):
            stripped_year += 1
        else:
            stripped_any += 1
            left += len(raw) + 1          # the newline travels with it
    return total, stripped_year, stripped_any, left


def _self_test() -> int:
    rows = [
        ("canonical, with year", "MIT License\n\nCopyright (c) 2026 A B\n\nPermission...",
         (1, 1, 0, 0), "both instruments agree"),
        ("YEARLESS holder - the defect", "MIT License\n\nCopyright (c) Mage-OS Association\n\nPermission...",
         (1, 0, 1, 34), "older instrument leaves 34 B"),
        ("year-free, (c) only", "(c) Some Foundation\n\nPermission...",
         (1, 0, 1, 20), "older instrument leaves the line"),
        ("all rights reserved", "Copyright (c) 2026 X. All rights reserved.\n\nterms",
         (1, 1, 0, 0), "year present, stripped by both"),
        ("no party line at all", "MIT License\n\nPermission is hereby granted...",
         (0, 0, 0, 0), "nothing to strip"),
    ]
    ok = 0
    print("controls asserted PRE-SCAN:")
    for name, text, want, note in rows:
        got = classify(text)
        good = got == want
        ok += good
        print(f"  {'PASS' if good else 'FAIL'}  {name:<30} got={got} want={want}  ({note})")
    print(f"\nself-test: {ok}/{len(rows)} passed")
    return 0 if ok == len(rows) else 1


def main(argv) -> int:
    if "--self-test" in argv or not argv:
        return _self_test()
    print(f"{'file':<52} {'cpy':>4} {'+yr':>4} {'-yr':>4} {'B left':>7}  verdict")
    affected = 0
    for path in argv:
        try:
            text = open(path, encoding="utf-8", errors="replace").read()
        except OSError as exc:
            print(f"{path[:52]:<52}  UNREADABLE: {exc}")
            continue
        total, with_year, year_free, left = classify(text)
        if year_free:
            verdict = f"DEFECT REPRODUCES - {left} B survive pass57_mitnorm"
            affected += 1
        elif total:
            verdict = "both instruments agree"
        else:
            verdict = "no party line"
        print(f"{path.split('/')[-1][:52]:<52} {total:>4} {with_year:>4} {year_free:>4} {left:>7}  {verdict}")
    print(f"\n{affected} of {len(argv)} file(s) hit the yearless-copyright defect.")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
