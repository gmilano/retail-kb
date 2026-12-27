#!/usr/bin/env python3
"""p74 classify.py -- the DIFF-AND-CLASSIFY step pass 73 nominated and this KB lacked.

Pass 73 found ONE licence (`agentcentral-to/agent-central-mcp`) in which every
"Software" reads "Metadata", normalising to EXACTLY canonical MIT's 1,020 B, so
badge + filename + existence + raw size + normalised length ALL report canonical
MIT and all five are wrong.  It surfaced by accident as a length collision.

This script turns that accident into a probe: for every body that shares a
normalised LENGTH with another body but not its FINGERPRINT, diff the two
character-by-character and classify the substitution as

    NOUN SWAP    -- a covering noun replaced throughout; the GRANT'S SUBJECT moves
    TYPOGRAPHIC  -- brackets/quotes/punctuation only; no normative clause moves
    CLAUSE EDIT  -- a sentence or clause added, deleted or reworded

CONTRACT (69-D2): the synthetic controls below are asserted BEFORE any corpus
body is read.  A classifier that cannot tell a noun swap from a bracket swap
must not be allowed to answer.

Usage:  python3 -I classify.py fetched.tsv bodies/ > report.txt
"""
import collections
import difflib
import importlib.util
import pathlib
import re
import sys

_HERE = pathlib.Path(__file__).resolve().parent
_spec = importlib.util.spec_from_file_location(
    'gfp', _HERE.parent / 'p65-right-to-repair' / 'grant_fingerprint.py')
_gfp = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(_gfp)
normalise = _gfp.normalise

# The covering nouns a licence grant can be narrowed by swapping.  "software" is
# MIT's; the others are what a narrowing author reaches for.
_COVERING = {'software', 'metadata', 'code', 'content', 'data', 'work', 'works',
             'library', 'documentation', 'materials', 'material', 'product',
             'service', 'specification', 'document', 'font', 'model', 'dataset',
             'database', 'api', 'sdk', 'template', 'theme', 'plugin'}
# Characters whose substitution carries no normative weight.
_TYPO = set('[]{}()<>"\'`,.;:-_*/\\|~ ')


def _words(s):
    return re.findall(r"[a-z0-9]+", s)


def _tokens(s):
    """Words and single punctuation marks as SEPARATE tokens.

    PASS-74 DEFECT, caught by this script's own noun-swap POSITIVE control before
    a single corpus body was read, and fixed here rather than worked around:
    diffing at CHARACTER level splits `software` -> `metadata` into the fragment
    pair `softwar` -> `metadat`, because difflib keeps the shared trailing `a`
    and any shared prefix.  Neither fragment is a word, so the covering-noun test
    could never fire and the control was classified CLAUSE EDIT -- a FALSE
    NEGATIVE on the exact phenomenon this pass exists to find.  The noun test
    therefore runs on a TOKEN sequence; the typographic test keeps the character
    diff, because bracket swaps are character-sized by nature.
    """
    return re.findall(r"[a-z0-9]+|[^a-z0-9\s]", s)


def classify(a: str, b: str):
    """a = anchor (majority), b = candidate (minority).  Both FOLDED text."""
    # --- character diff: the differing-character count and the typographic test.
    sm_c = difflib.SequenceMatcher(None, a, b, autojunk=False)
    cops = [op for op in sm_c.get_opcodes() if op[0] != 'equal']
    diff_chars = sum(max(i2 - i1, j2 - j1) for _, i1, i2, j1, j2 in cops)
    pairs = [(a[i1:i2], b[j1:j2], i1) for _, i1, i2, j1, j2 in cops]

    # --- token diff: the noun-swap and clause-edit tests.
    ta, tb = _tokens(a), _tokens(b)
    sm_t = difflib.SequenceMatcher(None, ta, tb, autojunk=False)
    tops = [op for op in sm_t.get_opcodes() if op[0] != 'equal']
    mapping = collections.Counter()
    word_insdel = 0
    other_repl = 0
    for tag, i1, i2, j1, j2 in tops:
        fa, fb = ta[i1:i2], tb[j1:j2]
        if tag == 'replace' and len(fa) == 1 and len(fb) == 1:
            x, y = fa[0], fb[0]
            if x in _COVERING and y in _COVERING and x != y:
                mapping[(x, y)] += 1
                continue
        if tag in ('insert', 'delete'):
            if any(re.fullmatch(r'[a-z0-9]+', t) for t in fa + fb):
                word_insdel += 1
                continue
        if tag == 'replace' and any(re.fullmatch(r'[a-z0-9]+', t) for t in fa + fb):
            other_repl += 1

    # NOUN SWAP: a consistent covering-noun mapping applied more than once, and
    # NOTHING ELSE word-bearing moved.
    if mapping and word_insdel == 0 and other_repl == 0:
        (src, dst), hits = mapping.most_common(1)[0]
        if hits >= 2:
            detail = ' + '.join(f'{s_}->{d_} x{n_}' for (s_, d_), n_ in mapping.most_common())
            return 'NOUN SWAP', detail, diff_chars, pairs

    # TYPOGRAPHIC: every differing CHARACTER is punctuation or whitespace.
    chars = set()
    for frag_a, frag_b, _ in pairs:
        chars |= set(frag_a) | set(frag_b)
    if chars and chars <= _TYPO:
        return 'TYPOGRAPHIC', 'punctuation/brackets only: ' + ''.join(sorted(chars)), diff_chars, pairs

    # CLAUSE EDIT: anything that moves words.
    if mapping or word_insdel or other_repl:
        bits = []
        if mapping:
            bits.append('noun ' + ' + '.join(f'{s_}->{d_} x{n_}' for (s_, d_), n_ in mapping.most_common()))
        if word_insdel:
            bits.append(f'{word_insdel} insert/delete')
        if other_repl:
            bits.append(f'{other_repl} reword')
        return 'CLAUSE EDIT', '; '.join(bits), diff_chars, pairs
    return 'UNCLASSIFIED', 'no class fits', diff_chars, pairs


# ---------------------------------------------------------------- controls
_MIT = b"""MIT License

Copyright (c) 2026 Alice Ashford

Permission is hereby granted, free of charge, to any person obtaining a copy of
this software and associated documentation files (the "Software"), to deal in
the Software without restriction, including without limitation the rights to
use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of
the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND.
"""
_NOUN = _MIT.replace(b'software', b'metadata').replace(b'Software', b'Metadata') \
            .replace(b'SOFTWARE', b'METADATA')
_BRACKET = _MIT.replace(b'(the "Software")', b'[the "Software"]')
_CLAUSE = _MIT.replace(b'THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND.\n', b'')


def _controls():
    base = normalise(_MIT)[2]
    v_noun, why_n, _, _ = classify(base, normalise(_NOUN)[2])
    v_typo, why_t, _, _ = classify(base, normalise(_BRACKET)[2])
    v_cl, why_c, _, _ = classify(base, normalise(_CLAUSE)[2])
    assert v_noun == 'NOUN SWAP', f'noun-swap POSITIVE control failed: {v_noun} ({why_n})'
    assert v_typo == 'TYPOGRAPHIC', f'typographic NEGATIVE control failed: {v_typo} ({why_t})'
    assert v_cl == 'CLAUSE EDIT', f'clause-edit control failed: {v_cl} ({why_c})'
    # Identity control: a body must not differ from itself.
    assert classify(base, base)[0] == 'UNCLASSIFIED', 'identity control failed'
    print('controls (asserted PRE-SCAN): noun swap DETECTED as NOUN SWAP | '
          'bracket swap DETECTED as TYPOGRAPHIC | deleted disclaimer DETECTED as '
          'CLAUSE EDIT | identity SILENT')


def main():
    _controls()
    man = [l.rstrip('\n').split('\t') for l in open(sys.argv[1]) if l.strip()]
    root = pathlib.Path(sys.argv[2])
    groups = collections.defaultdict(list)
    for r in man:
        groups[int(r[0])].append(r)

    print(f'\nwork set: {len(man)} representative bodies over {len(groups)} multi-fingerprint lengths\n')
    verdicts = collections.Counter()
    repos_by_verdict = collections.Counter()
    out_rows = []
    for nlen in sorted(groups, key=lambda k: -sum(int(r[2]) for r in groups[k])):
        rows = sorted(groups[nlen], key=lambda r: -int(r[2]))
        counts = [int(r[2]) for r in rows]
        tie = len(counts) > 1 and counts[0] == counts[1]
        anchor = rows[0]
        apath = root / f'{anchor[1]}.txt'
        print(f'=== normalised length {nlen} B  |  {sum(counts)} repositories  |  '
              f'{len(rows)} distinct bodies  |  {"TIE - NO MAJORITY, anchor is a FREE CHOICE" if tie else "majority n=" + str(counts[0])}')
        if not apath.exists():
            print(f'    ANCHOR BODY NOT RETRIEVED ({anchor[4]}) -- group cannot be diffed\n')
            continue
        a = normalise(apath.read_bytes())[2]
        print(f'    anchor   {anchor[1]} n={counts[0]:<4} {anchor[4]}')
        for r in rows[1:]:
            bpath = root / f'{r[1]}.txt'
            if not bpath.exists():
                print(f'    MISSING  {r[1]} n={r[2]:<4} {r[4]} (http={r[7]})')
                continue
            b = normalise(bpath.read_bytes())[2]
            v, why, dc, pairs = classify(a, b)
            verdicts[v] += 1
            repos_by_verdict[v] += int(r[2])
            print(f'    {v:<13} {r[1]} n={r[2]:<4} {r[4]}')
            print(f'        why={why}   differing_chars={dc}   edits={len(pairs)}')
            for frag_a, frag_b, off in pairs[:3]:
                print(f'        @{off}: {frag_a!r} -> {frag_b!r}')
            out_rows.append((nlen, r[1], r[2], r[4], v, why, dc, len(pairs), 'TIE' if tie else 'MAJORITY'))
        print()

    print('=== CLASSIFICATION, unit = minority bodies ===')
    for v, n in verdicts.most_common():
        print(f'  {v:<13} bodies={n:<4} repositories={repos_by_verdict[v]}')
    print(f'  TOTAL         bodies={sum(verdicts.values()):<4} repositories={sum(repos_by_verdict.values())}')
    with open('classification.tsv', 'w') as f:
        for row in out_rows:
            f.write('\t'.join(str(x) for x in row) + '\n')
    print(f'\nwrote classification.tsv ({len(out_rows)} rows)')


if __name__ == '__main__':
    main()
