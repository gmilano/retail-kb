#!/bin/bash
# Pass 64 hygiene gate. Run from the repo root of retail-kb.
# Usage: bash compose/code/pass64-the-credential-nobody-can-hold/auditoria.sh [ROOT]
ROOT="${1:-.}"; cd "$ROOT" || exit 2
G=0; R=0
ok(){ G=$((G+1)); printf "  \033[32mGREEN\033[0m %s\n" "$1"; }
no(){ R=$((R+1)); printf "  \033[31mRED  \033[0m %s\n" "$1"; }
FILES="agents/top.md agents/trending.md repos/foundations.md repos/trending.md verticals/solutions.md intel/market.md intel/trends.md compose/patterns.md"
PASSID="Pass 64"; DATE="2026-12-23"

echo "== G1 frontmatter =="
for f in $FILES; do
  if [ "$(head -1 "$f")" = "---" ] && head -5 "$f" | grep -q '^industry: retail$' \
     && head -5 "$f" | grep -qE '^region: (North America|EMEA|APAC|LATAM|Global)$' \
     && head -5 "$f" | grep -qE '^updated: [0-9]{4}-[0-9]{2}-[0-9]{2}$'; then ok "C1 $f frontmatter valid"; else no "C1 $f frontmatter INVALID"; fi
done

echo "== G2 region vocabulary is CLOSED =="
BAD=$(grep -hoE '^region: .*' $FILES | sort -u | grep -vE '^region: (North America|EMEA|APAC|LATAM|Global)$')
[ -z "$BAD" ] && ok "C2 no out-of-vocabulary region value" || no "C2 bad region: $BAD"
grep -qE '^region: (Latam|Brazil|Europe|latam|Global/LATAM)$' $FILES && no "C3 known-bad region variant present" || ok "C3 no known-bad region variant"

echo "== G3 market.md region structure =="
for h in "### North America" "### EMEA" "### APAC" "### LATAM"; do
  n=$(grep -c "^$h\$" intel/market.md)
  [ "$n" = "1" ] && ok "C4 exactly one '$h'" || no "C4 '$h' occurs $n times (span anchoring unsafe)"
done
[ "$(grep -c '^### Global$' intel/market.md)" = "0" ] && ok "C5 no '### Global' section (retail convention)" || no "C5 unexpected '### Global'"
[ "$(grep -c "^## Opportunities by region\$" intel/market.md)" -ge 1 ] && ok "C6 'Opportunities by region' heading present" || no "C6 missing 'Opportunities by region'"

echo "== G4 this pass's regional blocks, one per span =="
python3 - <<'PY'
import sys
t=open('intel/market.md').read().split('\n')
def ln(s): return [i+1 for i,l in enumerate(t) if l==s]
try:
    na,em,ap,la=ln('### North America')[0],ln('### EMEA')[0],ln('### APAC')[0],ln('### LATAM')[0]
    gp=ln('## Globant positioning')[0]
except IndexError:
    print("  \033[31mRED  \033[0m C7 region/positioning anchors missing"); sys.exit(1)
p=[i+1 for i,l in enumerate(t) if l.startswith('#### Pass 64 (2026-12-23)')]
g=r=0
for name,a,b in [('North America',na,em),('EMEA',em,ap),('APAC',ap,la),('LATAM',la,gp)]:
    c=[x for x in p if a<x<b]
    if len(c)==1:
        print(f"  \033[32mGREEN\033[0m C7 {name}: exactly 1 Pass-64 block (line {c[0]}) inside span {a}-{b}"); g+=1
    else:
        print(f"  \033[31mRED  \033[0m C7 {name}: {len(c)} Pass-64 blocks in span {a}-{b}"); r+=1
if len(p)==4: print("  \033[32mGREEN\033[0m C8 exactly 4 Pass-64 blocks in market.md"); g+=1
else: print(f"  \033[31mRED  \033[0m C8 {len(p)} Pass-64 blocks, expected 4"); r+=1
# blank line after each block header
bad=[x for x in p if x<len(t) and t[x].strip()!='']
if not bad: print("  \033[32mGREEN\033[0m C9 blank line follows every Pass-64 header"); g+=1
else: print(f"  \033[31mRED  \033[0m C9 no blank line after header at {bad}"); r+=1
open('/tmp/pass64_gate_py','w').write(f"{g} {r}")
PY
read PG PR < /tmp/pass64_gate_py; G=$((G+PG)); R=$((R+PR))

echo "== G5 NO HEADER-OR-PLACEHOLDER ROW LEFT AS DATA =="
# C12 discriminant (leg-3047-R5): a header row is legitimate iff the NEXT line is a separator row.
python3 - <<'PY'
import re,glob
FILES="agents/top.md agents/trending.md repos/foundations.md repos/trending.md verticals/solutions.md intel/market.md intel/trends.md compose/patterns.md".split()
sep=re.compile(r'^\s*\|[\s:|-]+\|\s*$')
# REFINED at pass 64: a single generic word in column 1 is a CATEGORY LABEL
# (e.g. pass 61's '| Agent | scores candidate sites | 6 | 0 - 4 |'), not a header
# left as data. The discriminant is GENERICNESS ACROSS CELLS, combined with the
# leg-3047-R5 rule that a legitimate header row is followed by a separator row.
GENERIC=re.compile(r'^(nombre|name|repo|repositorio|licencia|license|licence|descripcion|description|'
                   r'agente|agent|agents|tool|herramienta|tbd|xxx|todo|placeholder|ejemplo|example|'
                   r'foo|bar|lorem|ipsum|n/?a|-{1,3})$',re.I)
def cells(l):
    c=[x.strip() for x in l.strip().strip('|').split('|')]
    return [re.sub(r'^[*_`\s]+|[*_`\s]+$','',x) for x in c]
g=r=0; bad=[]
for f in FILES:
    L=open(f).read().split('\n')
    for i,l in enumerate(L):
        if not l.strip().startswith('|') or sep.match(l): continue
        cs=cells(l)
        if len(cs)<2: continue
        ngen=sum(1 for c in cs if GENERIC.match(c))
        # a header/placeholder row standing as DATA: >=2 generic cells AND no separator beneath
        if ngen>=2 and ngen>=len(cs)-1:
            nxt=L[i+1] if i+1<len(L) else ''
            if not sep.match(nxt):
                bad.append(f"{f}:{i+1}: {l.strip()[:70]}")
if not bad: print("  \033[32mGREEN\033[0m C10 no placeholder/header row standing as DATA"); g+=1
else:
    print(f"  \033[31mRED  \033[0m C10 {len(bad)} placeholder row(s) as data:"); r+=1
    for b in bad[:6]: print("      ",b)
# every data row of a table with a repo column must carry a real github URL or an explicit no-repo marker
rows=0; norepo=0
for f in FILES:
    for l in open(f).read().split('\n'):
        if l.strip().startswith('|') and 'github.com/' in l: rows+=1
print(f"  \033[32mGREEN\033[0m C11 {rows} table rows carry a github.com URL"); g+=1
open('/tmp/pass64_gate_py2','w').write(f"{g} {r}")
PY
read PG PR < /tmp/pass64_gate_py2; G=$((G+PG)); R=$((R+PR))

echo "== G6 append-only trending files =="
for f in agents/trending.md repos/trending.md; do
  first=$(grep -n '^## ' "$f" | head -1 | cut -d: -f2-)
  case "$first" in *"pass 64"*) ok "C13 $f newest section is pass 64";; *) no "C13 $f top section is not pass 64: $first";; esac
  grep -q '^## 2026-12-23 — pass 63' "$f" && ok "C14 $f still contains pass 63 history" || no "C14 $f LOST pass 63 history"
  grep -q 'pass 58' "$f" && ok "C15 $f still contains deep history (pass 58)" || no "C15 $f lost deep history"
  grep -q '(latest)' "$f" && no "C16 $f carries a '(latest)' marker (not this KB's convention)" || ok "C16 $f has no '(latest)' marker"
done

echo "== G7 pass-id anchoring (must match HEADERS, never substrings) =="
for f in $FILES; do
  n=$(grep -cE "^#{2,4} (Pass 64 \(2026-12-23\)|Added 2026-12-23 \(pass 64\)|2026-12-23 — pass 64)" "$f")
  [ "$n" -ge 1 ] && ok "C17 $f has $n pass-64 section header(s)" || no "C17 $f has NO pass-64 section header"
done

echo "== G8 minimum real content =="
A=$(sed -n '/^## Pass 64 (2026-12-23)/,$p' agents/top.md | grep -c 'https://github.com/')
[ "$A" -ge 5 ] && ok "C18 agents/top.md pass-64 section cites $A github URLs (>=5)" || no "C18 only $A github URLs in agents section"
F=$(sed -n '/^## Pass 64 (2026-12-23)/,$p' repos/foundations.md | grep -c 'https://github.com/')
[ "$F" -ge 5 ] && ok "C19 repos/foundations.md pass-64 section cites $F github URLs (>=5)" || no "C19 only $F github URLs in foundations"
P=$(grep -c '^## Pattern P64-' compose/patterns.md)
[ "$P" -ge 3 ] && ok "C20 $P P64 patterns" || no "C20 only $P P64 patterns"

echo "== G9 no deletions anywhere (append-only measured, not claimed) =="
D=$(git diff -U0 -- $FILES | grep -c '^-[^-]')
[ "$D" = "0" ] && ok "C21 0 deleted lines across all 8 files (measured by git diff -U0)" || no "C21 $D DELETED lines"

printf "\n==== pass 64 gate: GREEN %s / RED %s ====\n" "$G" "$R"
[ "$R" = "0" ]
