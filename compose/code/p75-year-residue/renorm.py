#!/usr/bin/env python3
"""p75 renorm.py -- re-normalise the whole committed census under BOTH
normalisers and report the patch's blast radius.

    python3 -I renorm.py fetched.tsv BODY_DIR > renorm.tsv

Emits one row per body:
    slug branch path raw_bytes  orig_len orig_fp  patch_len patch_fp  verdict
verdict is UNCHANGED | CHANGED-TO-ZERO | CHANGED-NONZERO.

CONTROL, asserted before the report is believed: `normalise_orig` here is a
verbatim copy of the committed gate, so it MUST reproduce pass 73's stored
`norm_len` and `fingerprint12` for every row.  Any mismatch means the COPY is
wrong and the whole comparison is void -- printed to stderr and exit 1.
"""
import importlib.util as _u
import os
import sys

# `python3 -I` drops the script's own directory from sys.path, so the companion
# module is loaded BY PATH, beside this file, and never from the cwd.
_here = os.path.dirname(os.path.abspath(__file__))
_spec = _u.spec_from_file_location('year_patch', os.path.join(_here, 'year_patch.py'))
_yp = _u.module_from_spec(_spec)
_spec.loader.exec_module(_yp)
normalise_orig, normalise_patched = _yp.normalise_orig, _yp.normalise_patched
# 75-D1, found by reading this script's OWN output file: `_controls()` prints to
# stdout, and stdout here IS the data file.  The first run wrote seven lines of
# control text into renorm.tsv as if they were corpus rows.  A control must never
# be able to contaminate the measurement it guards, so its output is captured and
# re-emitted on stderr beside the other diagnostics.
import contextlib
import io
_buf = io.StringIO()
with contextlib.redirect_stdout(_buf):
    _ctl = _yp._controls()
assert _ctl == 0, 'year_patch controls must pass before any corpus read'
print('# year_patch controls, asserted BEFORE the corpus read (69-D2):', file=sys.stderr)
for _line in _buf.getvalue().splitlines():
    if _line.strip():
        print(f'#   {_line}', file=sys.stderr)

fetched, bodydir = sys.argv[1], sys.argv[2]
rows = [l.rstrip('\n').split('\t') for l in open(fetched) if l.strip()][1:]

mismatch = []
out = []
counts = {'UNCHANGED': 0, 'CHANGED-TO-ZERO': 0, 'CHANGED-NONZERO': 0}
zero_before = zero_after = 0

for slug, branch, path, http, nbytes, md5got, md5st, agree, p73len, p73fp in rows:
    if http != '200':
        continue
    fn = f"{bodydir}/{slug.replace('/', '%')}__{path.replace('/', '%')}"
    raw = open(fn, 'rb').read()
    ofp, olen, _ = normalise_orig(raw)
    pfp, plen, _ = normalise_patched(raw)
    if olen != int(p73len) or ofp != p73fp:
        mismatch.append((slug, path, p73len, p73fp, olen, ofp))
    if olen == 0:
        zero_before += 1
    if plen == 0:
        zero_after += 1
    if ofp == pfp:
        v = 'UNCHANGED'
    elif plen == 0:
        v = 'CHANGED-TO-ZERO'
    else:
        v = 'CHANGED-NONZERO'
    counts[v] += 1
    out.append((slug, branch, path, len(raw), olen, ofp, plen, pfp, v))

if mismatch:
    print(f'CONTROL FAILED: {len(mismatch)} rows do not reproduce pass 73', file=sys.stderr)
    for m in mismatch[:10]:
        print('  ', m, file=sys.stderr)
    sys.exit(1)

print('slug\tbranch\tpath\traw\torig_len\torig_fp\tpatch_len\tpatch_fp\tverdict')
for r in out:
    print('\t'.join(str(x) for x in r))

print(f'# CONTROL: {len(out)}/{len(out)} rows reproduce pass 73 norm_len AND fingerprint exactly',
      file=sys.stderr)
print(f'# bodies={len(out)}  UNCHANGED={counts["UNCHANGED"]}  '
      f'CHANGED-TO-ZERO={counts["CHANGED-TO-ZERO"]}  '
      f'CHANGED-NONZERO={counts["CHANGED-NONZERO"]}', file=sys.stderr)
print(f'# CONVEYS-NOTHING (0 B): before={zero_before}  after={zero_after}', file=sys.stderr)
