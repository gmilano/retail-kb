#!/usr/bin/env python3
r"""p76 recensus.py -- re-normalise the whole committed census under FOUR
normalisers and attribute every change to the patch that caused it.

    python3 -I recensus.py FETCHED_TSV BODY_DIR PREPATCH_GATE > recensus.tsv

The four arms exist because the two patches act on the SAME line stream and
could interact.  One combined before/after would not tell you which edit moved a
body, and `76-P2` asks specifically whether the `year:` edit still yields 17
WHEN `_TITLE` IS BOUND AT THE SAME TIME.

    A  orig        both regexes unpatched   -- the CONTROL arm
    B  year-only   PATCH 1 only
    C  title-only  PATCH 2 only
    D  both        the LANDED gate, imported from its real path

CONTROL, asserted before the report is believed (and the reason arm A exists at
all): arm A is the pre-patch gate read out of git at the pinned ref, so it MUST
reproduce pass 73's stored `norm_len` and `fingerprint12` for every one of the
1,418 rows.  Any mismatch means the comparison is void.

`75-D1` BINDS: stdout here IS the data file, so every control line and every
diagnostic goes to stderr.  `75-D6` BINDS: this script's exit code is a verdict
only because it is set deliberately at the end, not inherited from a loop.
"""
import hashlib
import importlib.util as u
import os
import re
import sys

_here = os.path.dirname(os.path.abspath(__file__))


def _load(path, name):
    spec = u.spec_from_file_location(name, path)
    mod = u.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


fetched, bodydir, prepatch = sys.argv[1], sys.argv[2], sys.argv[3]

# Arm D: the LANDED gate, at its real committed path -- not a copy.
gate = _load(os.path.join(_here, '..', 'p65-right-to-repair', 'grant_fingerprint.py'), 'gate')
# Arm A: the PRE-patch gate, read out of git at the pinned ref.
old = _load(prepatch, 'gate_prepatch')

_PUNCT = gate._PUNCT
_CR_ORIG = old._COPYRIGHT
_CR_NEW = gate._COPYRIGHT
_TI_ORIG = old._TITLE
_TI_NEW = gate._TITLE


def norm(raw: bytes, cr, ti):
    kept = []
    for line in raw.decode('utf-8', errors='replace').splitlines():
        s = line.strip().lstrip('>').strip()
        if not s or cr.match(s) or ti.match(s):
            continue
        kept.append(s)
    folded = re.sub(r'\s+', ' ', ' '.join(kept)).strip().lower().translate(_PUNCT)
    return hashlib.sha256(folded.encode()).hexdigest()[:12], len(folded)


ARMS = (('orig', _CR_ORIG, _TI_ORIG), ('year', _CR_NEW, _TI_ORIG),
        ('title', _CR_ORIG, _TI_NEW), ('both', _CR_NEW, _TI_NEW))

# ---- controls, BEFORE the corpus read, captured so they cannot reach stdout --
import contextlib
import io
_buf = io.StringIO()
with contextlib.redirect_stdout(_buf):
    gate._controls()
print('# landed-gate controls, asserted BEFORE the corpus read (69-D2, 75-D1):',
      file=sys.stderr)
for _l in _buf.getvalue().splitlines():
    if _l.strip():
        print(f'#   {_l}', file=sys.stderr)
# Arm A must be the UNPATCHED regexes, or there is nothing to compare against.
assert 'year' not in _CR_ORIG.pattern, 'arm A is not the pre-patch gate'
assert '{0,30}' not in _TI_ORIG.pattern, 'arm A is not the pre-patch gate'
assert 'year' in _CR_NEW.pattern and '{0,30}' in _TI_NEW.pattern, \
    'arm D is not the patched gate'
print('# arm A = pre-patch regexes, arm D = landed regexes (asserted)', file=sys.stderr)

rows = [l.rstrip('\n').split('\t') for l in open(fetched) if l.strip()][1:]
print(f'# corpus rows: {len(rows)}', file=sys.stderr)

print('slug\tbranch\tpath\traw\t'
      + '\t'.join(f'{a}_fp\t{a}_len' for a, _, _ in ARMS)
      + '\tstored_len\tstored_fp\tcontrol')
mismatch = 0
for r in rows:
    slug, branch, path, http, bytes_, md5got, md5st, agree, stored_len, stored_fp = r[:10]
    if http != '200':
        continue
    f = os.path.join(bodydir,
                     slug.replace('/', '%') + '__' + path.replace('/', '%'))
    raw = open(f, 'rb').read()
    out = []
    for name, cr, ti in ARMS:
        fp, ln = norm(raw, cr, ti)
        out.append((fp, ln))
    ctl = 'OK' if (out[0][0] == stored_fp and str(out[0][1]) == stored_len) else 'MISMATCH'
    if ctl == 'MISMATCH':
        mismatch += 1
        print(f'# CONTROL MISMATCH {slug} {path}: arm A gave {out[0]} '
              f'stored {stored_fp}/{stored_len}', file=sys.stderr)
    print('\t'.join([slug, branch, path, bytes_]
                    + [x for fp, ln in out for x in (fp, str(ln))]
                    + [stored_len, stored_fp, ctl]))

print(f'# control arm A vs pass 73 stored: {len(rows) - mismatch}/{len(rows)} reproduce',
      file=sys.stderr)
sys.exit(1 if mismatch else 0)
