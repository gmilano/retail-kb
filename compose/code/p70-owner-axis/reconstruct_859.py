#!/usr/bin/env python3
r"""pass 70 - RECONSTRUCT OR RETIRE `eaf9b7a559ea` @ 859.  Pays a FIFTH-pass debt.

WHY THIS EXISTS
---------------
This KB carries `eaf9b7a559ea` @ 859 as a published MIT licence identity in FIVE
live table rows (`agents/top.md`, four of them with raw sizes 1,062 / 1,071 /
1,073 / 1,086 B).  Passes 66, 67, 68 and 69 each inherited the obligation to
"reconstruct or formally retire" it and each carried it forward unpaid.  Pass 70
sealed it as `70-P9` so that it is SCORED rather than promised again.

THE QUESTION, stated so it can be answered either way: is there a normalisation
of a canonical MIT body in this repository's own published corpus that yields
both the digest `eaf9b7a559ea` and the length 859?

METHOD: a GRID, not a guess.  Four independent axes, every combination applied to
each body, and the full 12-prefix digest compared - never a length match alone,
because a length match with a different digest is a COLLISION and would be worse
than no answer at all.

  title/copyright : keep | drop          (drop = the current generation's rule)
  whitespace      : delete | fold-to-one-space
  case            : as-is | lower
  punctuation     : keep | strip (the current generation's _PUNCT table)

16 combinations per body.  If none reproduces the pair, the fingerprint cannot be
derived from the bodies this KB published under it, and 70-P9's falsifier fires:
it is FORMALLY RETIRED rather than carried a sixth time.

Usage: python3 -I reconstruct_859.py <licence-file> [...]
"""
import hashlib, itertools, re, sys

TARGET_FP, TARGET_LEN = 'eaf9b7a559ea', 859
_COPYRIGHT = re.compile(r'^copyright\b', re.I)
_TITLE = re.compile(r'^(the\s+)?mit\s+licen[cs]e\b.*$', re.I)
_PUNCT = {ord(c): None for c in '.,;:()[]{}"\'`*_-\u2018\u2019\u201c\u201d\u2013\u2014'}

def variants(raw: bytes):
    text = raw.decode('utf-8', errors='replace')
    for drop, ws, low, punct in itertools.product((False, True), repeat=4):
        lines = []
        for line in text.splitlines():
            s = line.strip().lstrip('>').strip()
            if not s:
                continue
            if drop and (_COPYRIGHT.match(s) or _TITLE.match(s)):
                continue
            lines.append(s)
        t = ' '.join(lines)
        t = re.sub(r'\s+', '', t) if ws else re.sub(r'\s+', ' ', t).strip()
        if low:
            t = t.lower()
        if punct:
            t = t.translate(_PUNCT)
        name = '%s/%s/%s/%s' % ('drop' if drop else 'keep', 'del' if ws else 'fold',
                                'lower' if low else 'as-is', 'strip' if punct else 'keep')
        yield name, hashlib.sha256(t.encode()).hexdigest()[:12], len(t)

def main(paths):
    print('TARGET: %s @ %d   [unit: normalised characters]' % (TARGET_FP, TARGET_LEN))
    print('%-52s %-26s %-14s %6s  %s' % ('FILE', 'VARIANT title/ws/case/punct', 'DIGEST', 'LEN', 'VERDICT'))
    hit = coll = 0
    for p in paths:
        raw = open(p, 'rb').read()
        for name, fp, n in variants(raw):
            v = ''
            if fp == TARGET_FP and n == TARGET_LEN:
                v = '*** RECONSTRUCTED ***'; hit += 1
            elif n == TARGET_LEN:
                v = 'LENGTH COLLIDES, DIGEST DOES NOT -- not a match'; coll += 1
            elif fp == TARGET_FP:
                v = 'DIGEST matches at a DIFFERENT length -- impossible, investigate'; coll += 1
            if v:
                print('%-52s %-26s %-14s %6d  %s' % (p.split('/')[-1][:51], name, fp, n, v))
    print('--- bodies=%d  variants/body=16  reconstructions=%d  length-only collisions=%d'
          % (len(paths), hit, coll))
    print('VERDICT: %s' % ('RECONSTRUCTED' if hit else
          'NOT REPRODUCIBLE from these bodies by any of the 16 variants -- 70-P9 falsifier fires'))
    return 0 if hit else 1

if __name__ == '__main__':
    sys.exit(main([a for a in sys.argv[1:] if not a.startswith('--')]))
