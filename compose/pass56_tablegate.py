#!/usr/bin/env python3
r"""Table-hygiene gate for the retail KB — pass 56.

PASS 56 FIX, and it is the one that matters: a SEPARATOR must contain a dash.
The inherited regex r'\|[\s:\-|]+\|' ALSO matches '|  |  |', so every EMPTY
DATA ROW was being silently classified as a separator and could never be
reported.  Caught by this gate's own POSITIVE CONTROL, asserted BEFORE the
corpus scan — which is the only reason it was caught at all.  Fourth
consecutive pass in which the defect was in the MEASURER, not the corpus.

PASS 55 FIX, preserved: stripping code spans is correct for MARKER
adjudication and WRONG for EMPTINESS.  A cell holding only `b262f799f7c7`
is FULL.  The emptiness test therefore reads RAW cells.

Adjudication is STRUCTURAL, by position: a pipe row followed by a separator
occupies a HEADER slot, which is not a data slot; fenced blocks are inert;
a transposed table (first column holds row labels) is REPORTED, not failed.

Usage:  python3 -I compose/pass56_tablegate.py [root]
Exit 1 if any defect is found; AssertionError if any control misfires.
"""
import re, sys, pathlib

SEP = re.compile(r'\|[\s:\-|]*-[\s:\-|]*\|$')   # <-- must contain a dash
MARKERS = {'nombre','repo','licencia','name','license','licence','description',
           'descripcion','tbd','xxx','placeholder','ejemplo','example','todo','n/a'}
TRANSPOSED_LABELS = ('rung','measurement','id','metric')


def _strip_code(s):
    """For MARKER adjudication only.  Never for emptiness."""
    return re.sub(r'`[^`]*`', '', s)


def scan(text):
    lines = text.split('\n')
    infence = False
    data = hdr = sep = empty = marker = transposed = 0
    for i, line in enumerate(lines):
        if line.lstrip().startswith('```'):
            infence = not infence
            continue
        if infence:
            continue
        s = line.strip()
        if not (s.startswith('|') and s.endswith('|') and s.count('|') >= 2):
            continue
        if SEP.fullmatch(s):
            sep += 1
            continue
        nxt = lines[i + 1].strip() if i + 1 < len(lines) else ''
        if SEP.fullmatch(nxt):
            hdr += 1
            continue
        data += 1
        cells = [c.strip() for c in s.strip('|').split('|')]
        # EMPTINESS: raw cells (pass 55 defect (b))
        if cells and all(c == '' or set(c) <= set('—-– ') for c in cells):
            empty += 1
        # MARKER: stripped cells, and only when EVERY cell is a marker
        if cells and len(cells) > 1:
            norm = [_strip_code(c).strip().lower().strip('*_ ') for c in cells]
            if all(n in MARKERS for n in norm):
                marker += 1
        if cells and len(cells) > 1 and cells[0].strip('*').lower() in TRANSPOSED_LABELS:
            transposed += 1
    return dict(data=data, headers=hdr, separators=sep,
                empty=empty, marker_as_data=marker, transposed=transposed)


def controls():
    """Three positives must FIRE, three negatives must stay SILENT."""
    assert scan("| Nombre | Repo | Licencia |\n|---|---|---|\n| Nombre | Repo | Licencia |\n")['marker_as_data'] >= 1, 'POS1 header-as-data must fire'
    assert scan("| a | b |\n|---|---|\n|  |  |\n")['empty'] >= 1, 'POS2 empty row must fire'
    assert scan("| a | b |\n|---|---|\n| — | — |\n")['empty'] >= 1, 'POS3 em-dash row must fire'
    assert scan("| a | b |\n|---|---|\n| `b262f799f7c7` | `laravel-` |\n")['empty'] == 0, 'NEG1 code-span cell is FULL'
    assert scan("```\n| not | a | table |\n```\n")['data'] == 0, 'NEG2 fenced block inert'
    neg3 = scan("| Rung | Mechanism |\n|---|---|\n| 1 | none |\n")
    assert neg3['empty'] == 0 and neg3['marker_as_data'] == 0, 'NEG3 transposed is not a defect'


def main(root='.'):
    controls()
    print('controls: 3 positive FIRE, 3 negative SILENT (asserted pre-scan)')
    tot = dict(data=0, headers=0, separators=0, empty=0, marker_as_data=0, transposed=0)
    for p in sorted(pathlib.Path(root).rglob('*.md')):
        for k, v in scan(p.read_text()).items():
            tot[k] += v
    print(f"{tot['data']} data rows · {tot['headers']} headers · {tot['separators']} separators")
    print(f"  empty data rows : {tot['empty']}")
    print(f"  marker-as-data  : {tot['marker_as_data']}")
    print(f"  transposed (reported, NOT a defect): {tot['transposed']}")
    return 1 if (tot['empty'] or tot['marker_as_data']) else 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1] if len(sys.argv) > 1 else '.'))
