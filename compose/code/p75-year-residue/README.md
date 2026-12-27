# p75 — the `YEAR:` residue

Instruments for retail pass 75. Plane nominated **verbatim** by `intel/trends.md` pass 74 §12: strip the
copyright **year** that `p65-right-to-repair/grant_fingerprint.py` leaks into what it calls the GRANT, and
re-census what the gate has been hiding.

## Result

**`75-P2` and `75-P3` HIT exactly** — the patch changes **9** of **1,418** bodies and **all 9 collapse to
0 B** (CONVEYS-NOTHING **8 → 17**). **`75-P1` REFUTED** — **8 of 20** against a transcribed bar of 12.

🔑 **And the result the nomination did not ask for:** all nine of those repositories declare
`License: MIT + file LICENSE` in **`DESCRIPTION`**, because CRAN requires the `LICENSE` file to carry only
`YEAR:` and `COPYRIGHT HOLDER:`. **The patch is correct about the FILE and, read as a repository verdict,
would convert 9 correct MIT rows into 9 false "no grant" rows.** ⇒ `Pattern P75-1`.

## Order of operations

```bash
# 0. CONTROLS FIRST (69-D2) -- before any corpus body is read.
python3 -I ../p65-right-to-repair/grant_fingerprint.py --self-test      # 7/7
python3 -I ../../pass57_mitnorm.py --self-test                          # 7/7
python3 -I year_patch.py --self-test                                    # 5/5

# 1. The seal-time denominator: ZERO network calls, committed census only.
./seal_census.sh ../p73-ellipsis-class/norm_final.tsv

# 2. Re-fetch all 1,418 bodies at the exact slug/branch/path the census recorded.
#    Bodies land OUTSIDE the repository by design (see below).
./fetch_corpus.sh ../p73-ellipsis-class/norm_final.tsv "$BODYDIR" > fetched.tsv

# 3. Re-normalise under BOTH normalisers. Exits 1 if the verbatim copy of the
#    committed gate fails to reproduce pass 73's stored figures.
python3 -I renorm.py fetched.tsv "$BODYDIR" > renorm.tsv 2> renorm.log

# 4. 75-P1: probe every other spelling for every body below 400 B normalised.
./spelling_probe.sh ../p73-ellipsis-class/norm_final.tsv 400 "$SCRATCH" > probe.tsv

# 5. The file a licence-filename sweep can never see.
awk -F'\t' '$5==10{print $1"\t"$2}' ../p73-ellipsis-class/norm_final.tsv | sort > r_slugs.tsv
./manifest_probe.sh < r_slugs.tsv > manifest.tsv

# 6. 75-D2: does the COMMITTED gate's title regex delete paragraphs?
python3 -I title_defect.py

# 7. Nominations 2 and 4 of pass 74, and the 74-D5 re-probe.
./nomination_probes.sh

# 8. Supply sweep and publication gate.
./supply_sweep.sh > sweep_raw.tsv
../p71-sharded-farm/slugs_at_ref.sh 71f9c4d <the eight content files> > published_slugs.txt
awk -F'\t' 'NR==FNR{pub[tolower($0)]=1;next} !pub[tolower($2)]' published_slugs.txt sweep_raw.tsv > sweep_new.tsv
./verify_new.sh < sweep_new.tsv > new_verified.tsv    # NB 75-D6: exit code is NOT the verdict
```

## What each one is for, and the defect it exists because of

| Instrument | Exists because |
|---|---|
| `seal_census.sh` | `70-R0`: a denominator that is THIS repository is addressed **by ref** and measured with **zero network calls**, before any probe. |
| `year_patch.py` | `67-R4`: the patch is written **in a copy**, never in the committed gate. Carries 5 controls, including the **blast-radius** control that *"a period of one year:"* inside a grant sentence is **not** a party line. |
| `fetch_corpus.sh` | `73-D4`: a dropped request is **not** a licence absence — three attempts with backoff, and 404 distinguished from failure. Reports **md5 agreement against the stored column** rather than assuming it. |
| `renorm.py` | The plane itself. **Refuses to report** unless the verbatim copy reproduces pass 73's `norm_len` **and** `fingerprint12` for every row, so any difference downstream is attributable to the one-line edit. Carries the `75-D1` fix in its source. |
| `spelling_probe.sh` | `Pattern P74-3`: a 200 is the **FIRST** answer, not THE answer — **every** spelling is probed and **every** 200 reported, so the ORDER is visible. 24 spellings, set **printed** (`72-D1`). |
| `manifest_probe.sh` | 🥇 The instrument this KB did not own: the grant declaration lives in a **package manifest** for an entire ecosystem, and a licence-filename sweep **structurally cannot reach it**. |
| `title_defect.py` | `75-D2`: measures the reach of the **committed** gate's unbounded `_TITLE` regex. **Measures, does not patch** — the fix is declared for pass 76 with its regression controls. |
| `nomination_probes.sh` | Pays `74-G3` (Medusa's carve-out → 3 paths) and re-probes `72-G4`; re-probes `74-D5` with existence read from `ls-remote` **exit code on its own line**, never through a pipe. |
| `supply_sweep.sh` | `75-D4`: `in:readme` matches every awesome-list that **mentions** the term. A README is not a subject. Query set **printed**. |
| `verify_new.sh` | Nothing is published from a badge. Licence **body fetched and normalised** on the measured default branch for every new row. ⚠️ `75-D6`: its **exit code is not a verdict**; the TSV is. |

## Why the 1,418 bodies are not committed here

They are **other people's licence text** — 1,418 copyrighted files, including one that explicitly grants
nothing and asks readers to seek permission. This KB does not need to redistribute them to be reproducible:
`fetched.tsv` carries the **md5 of every body** against the value pass 73 stored, so any later pass can
re-fetch and verify byte-for-byte. **The measurements are committed; the corpus is addressed.**

## Committed outputs

| File | Rows | What it holds |
|---|---|---|
| `fetched.tsv` | 1,418 + header | HTTP status, bytes, md5 got vs md5 stored, agreement, for every body |
| `renorm.tsv` | 1,418 + header | both fingerprints and both lengths per body, with the verdict |
| `renorm.log` | — | the controls, the reproduction figure and the three population counts |
| `probe.tsv` | 11 + header | every 200 found at another spelling for the sub-400 B population |
| `manifest.tsv` | 9 + header | the `License:` field of all nine R manifests |
| `r_slugs.tsv` | 9 | the length-10 population, NAMED |
| `sweep_raw.tsv` / `sweep_new.tsv` | 41 / 16 | the sweep, and the part of it not already published |
| `new_verified.tsv` | 16 + header | existence, licence path, raw bytes, normalised bytes and fingerprint per new row |
| `published_slugs.txt` | 1,869 | the publication gate's population at `71f9c4d` |
