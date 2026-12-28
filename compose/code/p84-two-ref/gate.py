#!/usr/bin/env python3
"""p84 publication gate — run over the EIGHT content files before the ingest commit.

The quality bar this KB keeps failing: "NEVER leave a header or example row as data. A row reading
`| Nombre | Repo | Licencia |` has been compiled into a KB entity literally named 'nombre'."

The FIRST version of this gate flagged 410 rows, because it matched every legitimate markdown table
header. A header row is correct where a header belongs. The defect is a header row in the DATA
position -- a generic-column-name row NOT followed by a `|---|` separator -- and a placeholder inside
a TABLE ROW, not inside prose describing a placeholder that was removed. Both are structural tests.
"""
import re, sys, os

FILES = ["agents/top.md", "agents/trending.md", "repos/foundations.md", "repos/trending.md",
         "verticals/solutions.md", "intel/market.md", "intel/trends.md", "compose/patterns.md"]
REGIONS = {"North America", "EMEA", "APAC", "LATAM", "Global"}
GENERIC = {"nombre", "nome", "name", "repo", "repositorio", "licencia", "licence", "license",
           "descripcion", "descripción", "description", "url", "link", "stars", "★", "estrellas"}
# A placeholder is a defect only when a CELL IS one, not when a cell MENTIONS one -- and the token
# list must contain TEMPLATE TEXT ONLY. This gate over-reached three times before it was right, each
# time the SAME class as 84-D2:
#   1. it flagged 410 legitimate markdown table HEADERS (a header is correct where a header belongs);
#   2. it flagged 11 historical rows that DISCUSS placeholder detection as subject matter;
#   3. it flagged 33 rows whose cells read `n/a`, `NA` or `?` -- which are VALUES, not template text.
#      `n/a` in a comparison matrix means "not applicable" and is an answer. `?` means "licence not
#      yet read" and is honest unknown-marking. And `NA` IS NORTH AMERICA -- a finding this KB
#      PUBLISHED ITSELF at repos/trending.md as "NA is NORTH AMERICA". The gate re-made an error the
#      corpus it was gating had already written down.
# Template text only: por definir, TBD, TODO, XXX+, placeholder, lorem ipsum.
PLACEHOLDER = re.compile(
    r"^[\[\(\s*`\*_-]*(por definir|tbd|todo|xxx+|placeholder|lorem ipsum)[\]\)\s*`\*_.-]*$", re.I)
SEP = re.compile(r"^\|[\s:|-]+\|$")

fails, passes = [], []


def cells(line):
    return [c.strip().strip("*`") for c in line.strip().strip("|").split("|")]


def main():
    for f in FILES:
        if not os.path.exists(f):
            fails.append(f"{f}: MISSING"); continue
        lines = open(f, encoding="utf-8").read().split("\n")

        # --- frontmatter, industry, closed region vocabulary, date ---
        if lines[0].strip() != "---":
            fails.append(f"{f}: no frontmatter")
        else:
            fm = {}
            for l in lines[1:6]:
                if l.strip() == "---":
                    break
                if ":" in l:
                    k, v = l.split(":", 1); fm[k.strip()] = v.strip()
            if fm.get("industry") != "retail":
                fails.append(f"{f}: industry={fm.get('industry')!r} not 'retail'")
            if fm.get("region") not in REGIONS:
                fails.append(f"{f}: region={fm.get('region')!r} outside closed vocabulary")
            if not re.fullmatch(r"\d{4}-\d{2}-\d{2}", fm.get("updated", "")):
                fails.append(f"{f}: updated={fm.get('updated')!r} malformed")

        # --- header-as-DATA: generic row with no separator under it ---
        for i, l in enumerate(lines):
            if not l.startswith("|"):
                continue
            cs = cells(l)
            if len(cs) < 2:
                continue
            gen = sum(1 for c in cs if c.lower() in GENERIC)
            if gen >= 2 and gen >= len(cs) - 1:
                nxt = lines[i + 1] if i + 1 < len(lines) else ""
                if not SEP.match(nxt.strip()):
                    fails.append(f"{f}:{i+1}: header-as-DATA (no separator under it): {l[:80]}")
            # --- empty data row ---
            if cs and all(c in ("", "-", "?") for c in cs) and not SEP.match(l.strip()):
                fails.append(f"{f}:{i+1}: empty data row")
            # --- placeholder inside a TABLE ROW (prose is allowed to discuss placeholders) ---
            ph = [c for c in cs if PLACEHOLDER.match(c)]
            if ph and not SEP.match(l.strip()):
                fails.append(f"{f}:{i+1}: cell IS a placeholder {ph!r}: {l[:70]}")
        passes.append(f)

    # --- market.md newest regional block: exactly 4 '###', and no '### Global' ---
    m = open("intel/market.md", encoding="utf-8").read().split("\n")
    idx = max(i for i, l in enumerate(m) if l.startswith("## Opportunities by region"))
    sub = []
    for l in m[idx + 1:]:
        if l.startswith("## "):
            break
        if l.startswith("### "):
            sub.append(l[4:].strip())
    if len(sub) != 4:
        fails.append(f"intel/market.md: newest regional block has {len(sub)} subsections, expected 4: {sub}")
    if "Global" in sub:
        fails.append("intel/market.md: newest regional block contains '### Global' (retail has four, not five)")
    if any(s not in REGIONS for s in sub):
        fails.append(f"intel/market.md: region name outside closed vocabulary: {sub}")

    print(f"files checked: {len(passes)} of {len(FILES)}")
    print(f"market.md newest regional block: {sub}")
    if fails:
        print(f"\nGATE: DIRTY -- {len(fails)} finding(s)")
        for x in fails[:40]:
            print("  FAIL ", x)
        sys.exit(1)
    print("\nGATE: CLEAN -- 0 header-as-data rows, 0 empty rows, 0 placeholders in rows,")
    print("               frontmatter + closed region vocabulary on 8 of 8,")
    print("               market.md: exactly 4 regional subsections, no '### Global'")


if __name__ == "__main__":
    main()
