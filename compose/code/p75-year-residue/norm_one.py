#!/usr/bin/env python3
"""p75 norm_one.py -- print "<norm_len> <fp12>" for one body, using the
COMMITTED, UNPATCHED gate.  Used by spelling_probe.sh so that `75-P1`'s
">= 400 B" test is adjudicated by the gate this KB actually ships."""
import importlib.util as u
import os
import sys

_here = os.path.dirname(os.path.abspath(__file__))
spec = u.spec_from_file_location(
    'gf', os.path.join(_here, '..', 'p65-right-to-repair', 'grant_fingerprint.py'))
gf = u.module_from_spec(spec)
spec.loader.exec_module(gf)
with open(sys.argv[1], 'rb') as fh:
    fp, ln, _ = gf.normalise(fh.read())
print(f'{ln} {fp}')
