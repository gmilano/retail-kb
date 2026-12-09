#!/usr/bin/env python3
"""pass32: TWO fingerprints per licence, because one cannot answer the question.

sha256ns      -> whole file, whitespace deleted   (the fleet's inherited column)
sha256ns_op   -> OPERATIVE text only: everything BEFORE the Apache-2.0
                 "END OF TERMS AND CONDITIONS" boundary (the licence's OWN legal
                 boundary: everything after it is instructional, not operative), whitespace deleted.

Why: Apache-2.0's appendix CONTAINS A PLACEHOLDER the licence itself tells the
owner to replace ("Copyright [yyyy] [name of copyright owner]"). So a whole-file
digest difference can mean either
  (a) the owner typed their name in the blank  -> legally irrelevant, or
  (b) somebody edited the GRANT               -> the only case that matters.
The operative digest separates them. If sha256ns_op equals the verbatim anchor,
the grant is untouched no matter what the whole-file digest says.
"""
import hashlib, sys

MARKER = b"END OF TERMS AND CONDITIONS"

def _ns(b: bytes):
    return bytes(c for c in b if c not in b" \t\r\n\v\f")

def fp(raw: bytes):
    whole = _ns(raw)
    i = raw.find(MARKER)
    op = _ns(raw[:i]) if i != -1 else whole
    return (hashlib.sha256(whole).hexdigest()[:12], len(whole),
            hashlib.sha256(op).hexdigest()[:12], len(op),
            "yes" if i != -1 else "no")

if __name__ == "__main__":
    print(f"{'file':<58} {'whole':<13} {'wlen':>6}  {'OPERATIVE':<13} {'oplen':>6}  appdx")
    for p in sys.argv[1:]:
        d, n, do, no, has = fp(open(p, "rb").read())
        print(f"{p.split('/')[-1][:57]:<58} {d:<13} {n:>6}  {do:<13} {no:>6}  {has}")

# ---------------------------------------------------------------------------
# Anchors measured by retail pass 32 (2026-12-09). Re-run this file to check.
#
#   Apache-2.0  operative  7b2ba0abe66a / 7694   (5 owners, 7 files, 4 distinct
#                                                 whole-file digests)
#   Apache-2.0  whole      ddacef491153 / 8641   (appendix placeholder VERBATIM;
#                                                 raw 11324, 11357 AND 11358 all
#                                                 collapse here)
#   Apache-2.0  whole      c3716932c584 / 7717   (appendix DELETED - GS1 style)
#   GPL-3.0     whole      db4017480bce / 28640  (3 independent owners, incl. two
#                                                 150k-star controls)
#   AGPL-3.0    whole      a3693c3e84ec / 28156
#   GitHub raw 404 body    10715a69ef79 / 12     ("404: Not Found", 14 raw bytes)
#                                                 ANY licence digest equal to this
#                                                 is a 404, not a licence.
#
# NON-CANONICAL Apache-2.0 found on this plane (GitHub still badges both
# "Apache-2.0"); the whole-file column cannot separate these from an owner
# writing their name in the appendix blank, which is why the operative digest
# exists:
#   openepcis/openepcis-dpp-ready  op d15857288ad5 / 7697 (+3)
#   odal-node/dpp-core             op da6b9fed94f9 / 7698 (+4, and §4(d) altered:
#                                     "excluding any notices" for "excluding
#                                     those notices")
#
# WARNING, learned the hard way in this pass: cutting at "APPENDIX: How to apply"
# instead of "END OF TERMS AND CONDITIONS" yields c3716932c584 / 7717 as the
# "operative" digest -- which COLLIDES with the whole-file digest of an
# appendix-stripped Apache-2.0. Anchor on the legal boundary, which nobody
# deletes, not on a heading, which owners do.
# ---------------------------------------------------------------------------
