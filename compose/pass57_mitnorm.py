#!/usr/bin/env python3
"""pass57: the MIT normaliser, and WHY pass32's digest cannot do this job.

`compose/pass32_licfp.py` digests the whitespace-stripped licence and splits the
operative text at Apache-2.0's own "END OF TERMS AND CONDITIONS" boundary. Run
over retail pass 57's 15 licence files it hit its published anchors EXACTLY, in
both columns, out of sample:

    v0lcanofish/evidencetrace            whole ddacef491153/8641
                                     OPERATIVE 7b2ba0abe66a/7694   (raw 11358 B)
    sudharsanasri04-afk/SanFortis-RxAuth whole db4017480bce/28640  (GPL-3.0)

...and produced TWELVE DISTINCT DIGESTS for twelve MIT files (885-914 B). That
is not a bug. It is structural:

    Apache-2.0 and GPL-3.0 put the copyright holder in a post-"END OF TERMS"
    APPENDIX that the licence itself instructs the owner to fill in.
    MIT puts the holder's NAME AND YEAR INSIDE THE OPERATIVE GRANT.

So a whitespace-stripped digest CAN anchor Apache/GPL and CAN NEVER anchor MIT:
every distinct owner is a distinct digest, by construction. Two instruments are
necessary, and THE LICENCE FAMILY SELECTS THE INSTRUMENT.

Normalise: NFKC, fold curly quotes, drop the title line in both spellings, drop
the copyright line anchored at ^copyright\\s*(\\(c\\)|(c))?\\s*\\d{4}, then digest
the WORDS (word-level join, so a reflowed file collapses to the same value).

MEASURED, retail pass 57 (2026-12-17), 12 of 12 MIT files on the prescription-
medicine serialisation plane:

    fe2a9817987f / 1020 B   x12   (raw range 1057-1087 B)

Healthcare pass 44 independently measured 1020 B on 7 of 7 MIT files in another
industry, plane and repository. Nineteen files, two industries, one LENGTH. The
digest PREFIX differs between the two passes because the two normalisers differ
in detail; THE LENGTH is the replicated quantity and the length is what is
claimed.

*** Pass 56 standing obligation #10 -- "re-measure, never repair; every length
*** is an INSTANCE, never a constant" -- is honoured ON PURPOSE. Do not inherit
*** 1020. Re-run this file. The events that would move the number (a relicence,
*** a reformat, a new MIT variant) are exactly what the length exists to detect.

THE EMPTY-LICENCE GATE (new, pass 57):

    e3b0c44298fc / 0 B  ==  sha256("")[:12]

A licence file whose NORMALISED value is e3b0c44298fc contains a title line and
a copyright line AND NOTHING ELSE -- no grant, no warranty disclaimer, no terms.
Caught live on this plane:

    NBrain-Studio/nbrain-gs1-pharma-supply-mena   main/LICENSE, 115 raw bytes
      "MIT License" + one Copyright line. Nothing more.
      grep -ic "permission is hereby granted" -> 0
      grep -ic "without warranty"             -> 0
      GitHub API license.spdx_id              -> NOASSERTION  (CORRECT)
      a human reading line 1                  -> "MIT"        (WRONG)

This is the FOURTH licence state in the fleet's taxonomy, after (1) file
present, (2) file absent, (3) declared in prose with non-OSI riders
(healthcare 44). It INVERTS state (3): there, prose said GPL and the truth was
worse than any reading; here the FILE says MIT and the truth is that no licence
was granted at all.

Usage:  python3 -I pass57_mitnorm.py LICENCE_FILE [LICENCE_FILE ...]
No network, no third-party imports, standard library only.
"""
import hashlib
import re
import sys
import unicodedata

EMPTY = hashlib.sha256(b"").hexdigest()[:12]   # e3b0c44298fc

TITLE = re.compile(r"(the\s+)?mit\s+licen[cs]e\s*\(?(mit)?\)?", re.I)
COPYR = re.compile(r"^copyright\s*(\(c\)|\u00a9)?\s*\d{4}", re.I)


def normalise(raw: bytes):
    """-> (digest12, word_length). Title and copyright lines removed."""
    text = unicodedata.normalize("NFKC", raw.decode("utf-8", "replace"))
    for a, b in (("\u2018", "'"), ("\u2019", "'"), ("\u201c", '"'), ("\u201d", '"')):
        text = text.replace(a, b)
    kept = []
    for line in text.splitlines():
        s = line.strip()
        if not s:
            continue
        if TITLE.fullmatch(s):
            continue
        if COPYR.match(s):
            continue
        kept.append(s)
    words = " ".join(" ".join(kept).split())
    return hashlib.sha256(words.encode()).hexdigest()[:12], len(words)


if __name__ == "__main__":
    if len(sys.argv) < 2:
        sys.exit(__doc__)
    groups = {}
    print(f"{'file':<58} {'NORMALISED':<13} {'len':>6}  verdict")
    for path in sys.argv[1:]:
        with open(path, "rb") as fh:
            digest, length = normalise(fh.read())
        if digest == EMPTY:
            verdict = "*** EMPTY LICENCE - NO TERMS GRANTED ***"
        elif (digest, length) == ("fe2a9817987f", 1020):
            verdict = "canonical MIT (pass 57 instance)"
        else:
            verdict = "UNRECOGNISED - read it by hand"
        print(f"{path.split('/')[-1][:57]:<58} {digest:<13} {length:>6}  {verdict}")
        groups.setdefault((digest, length), []).append(path)
    print("\n=== distinct normalised values ===")
    for (digest, length), paths in sorted(groups.items(), key=lambda kv: -len(kv[1])):
        print(f"  {digest} / {length:>6} B  x{len(paths)}")
