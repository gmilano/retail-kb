#!/usr/bin/env python3
"""p81 instrument 5 -- read the COVERING NOUN out of a grant's operative sentence.

The MIT grant defines its own subject by a parenthesised quoted term:
    ... a copy of this software and associated documentation files (the "Software"), to deal
    in the Software without restriction ...
That defined term is the covering noun: it is what the grant actually covers. Pass 74 found
`agentcentral-to/agent-central-mcp` had substituted `software` -> `metadata` nine times. This
reads the term for every member of D81, so the class can be counted rather than anecdotal.

Reported per body:
  defined_term   the parenthesised quoted defined term, lowercased, or NONE
  grant_verb     the object of "to deal in <X>" / "to use <X>", lowercased, or NONE
  n_software     occurrences of the word 'software' (case-insensitive)
  n_term         occurrences of the defined term
  verdict        CANONICAL  = term is 'software'
                 SWAPPED    = term is present and is NOT 'software'
                 NO-TERM    = no parenthesised defined term at all
"""
import re, sys, pathlib, unicodedata

# curly quotes are normalised first: pass 73's gate already established they are not a finding
QUOTES = {'\u201c':'"','\u201d':'"','\u2018':"'",'\u2019':"'",'\u00ab':'"','\u00bb':'"'}
def norm(t):
    for k,v in QUOTES.items(): t=t.replace(k,v)
    return re.sub(r'\s+',' ', t)

# 81-D2: `(the "License")` is Apache-2.0's OWN boilerplate defined term, not a covering-noun
# swap. Apache bodies are excluded from the swap test by their self-name, not by the term.
# 81-D3: `microsoft/accessibility-insights-web` writes `(the Software)` with NO quotation marks,
# which the quoted-only pattern reported as NO-TERM. An unquoted defined term is still a defined
# term; the two spellings are matched separately and BOTH counts are reported, never merged.
TERM  = re.compile(r'\(\s*(?:the\s+)?["\']([A-Za-z][A-Za-z \-]{0,40}?)["\']\s*\)')
TERMU = re.compile(r'\(\s*the\s+([A-Za-z][A-Za-z \-]{0,40}?)\s*\)')
APACHE = re.compile(r'^\s*Apache License', re.I)
DEAL = re.compile(r'to\s+(?:deal|use|utilize)\s+(?:in\s+)?the\s+([A-Za-z]+)', re.I)

rows=[]
for p in sorted(pathlib.Path('bodies').iterdir()):
    if not p.is_file(): continue
    raw = p.read_text(errors='replace')
    t = norm(raw)
    is_apache = bool(APACHE.match(raw.lstrip()))
    m = TERM.search(t)
    spelling = 'quoted'
    if not m:
        m = TERMU.search(t); spelling = 'unquoted' if m else 'none'
    term = m.group(1).strip().lower() if m else None
    d = DEAL.search(t)
    verb = d.group(1).lower() if d else None
    n_sw = len(re.findall(r'\bsoftware\b', t, re.I))
    n_tm = len(re.findall(r'\b'+re.escape(term)+r'\b', t, re.I)) if term else 0
    if is_apache: v='APACHE-NOT-MIT'          # 81-D2
    elif term is None: v='NO-TERM'
    elif term=='software': v='CANONICAL'
    else: v='SWAPPED'
    rows.append((p.name, term or 'NONE', spelling, verb or 'NONE', n_sw, n_tm, v))

for r in rows:
    print('\t'.join(str(x) for x in r))
print('---', file=sys.stderr)
from collections import Counter
c=Counter(r[6] for r in rows)
for k in ('CANONICAL','SWAPPED','NO-TERM','APACHE-NOT-MIT'):
    print(f'{k:10} {c.get(k,0)}', file=sys.stderr)
print(f'TOTAL      {len(rows)}', file=sys.stderr)
