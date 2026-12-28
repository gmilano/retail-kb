# p82 — the in-file carve-out census over the whole testable corpus

Instruments of retail pass 82. Seal: `compose/predictions_pass82.md` (`d5e8b62`, own commit, pushed before
the first research search). Scorecard: `compose/predictions_pass82_scored.md`.

| Script | What it does |
|---|---|
| `extract_testable.sh` | Names **T82** — every row of the pass-77 spine that is not canonical MIT → `testable_population.tsv` (722 rows, 722 distinct slugs) |
| `controls.sh` | **14 controls, all run before any measurement.** Reproduces both frozen denominators, verifies the fetch channel against an md5 the spine records, and runs the regex and family reader positive **and** negative |
| `fam_one.py` | Licence family from the body's self-name — ordered and **window-bounded** (`head[:400]`), pass 81 §5's measured-correct form, extended with the GNU families |
| `fetch_all.sh` | Fetches all 722 bodies. 🔴 **Carries `82-D1`: it reads a 7-field line into 6 variables, emits 8 columns and tests column 7, so its `diff=0` is a false zero.** Kept as published for audit; **use `identity_check.py` instead** |
| `identity_check.py` | The correct byte-identity check — hashes the files. **722 of 722 identical to the census, 0 changed** |
| `carveout.py` | The sealed probe: family → canonical length → excess → commercial terms, **recording the match offset and whether it falls beyond the canonical body** (the column that caught `82-D2`) |
| `p81_terms_census.py` | Pass 81's **exact** term list extended from its 165-row GNU band to all 722 rows — the apples-to-apples figure `82-P1` is scored on (**2**) |
| `noassert_pop.sh` / `noassert_probe.sh` | Names and probes the `NOASSERTION` queue (12 unresolved, 10 spellings × 2 refs) |
| `si_vs_dash.sh` | Tests the inherited *"`curl -sI` is 403 for everything"* limit — **60/60 agree at HTTP 200** |
| `verify_new.sh` | Verifies every candidate repository at the bytes before it may enter a table |

**`bodies/` is deliberately not committed** (≈6 MB, 722 files): every body is byte-identical to the md5
already recorded in `compose/code/p77-fingerprint-republish/norm_final_v2.tsv`, so the corpus is
reproducible by `fetch_all.sh` and verifiable by `identity_check.py` without storing it twice.

## Reproduce

```
./extract_testable.sh && ./controls.sh     # 14/14 must PASS first
./fetch_all.sh                             # 722 bodies, HTTP 200
python3 identity_check.py                  # 722/722 identical to the census
python3 p81_terms_census.py                # the figure 82-P1 is scored on
```
