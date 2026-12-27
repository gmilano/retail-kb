# p74 — the covering-noun class

Instruments for retail pass 74. Plane nominated by `intel/trends.md` pass 73 §12: build the
**diff-and-classify** step this KB did not own, for bodies that share a normalised grant **length** but not
a **fingerprint**.

## Result

**`74-P1` REFUTED.** Against a sealed bar of **3**, exactly **1** of the **941** repositories on a
multi-fingerprint length carries a covering-noun substitution. **`74-P8` REFUTED**: a **fourth class** was
required — `PARTY RESIDUE`, where the difference is a copyright **year** the normaliser failed to strip.
Seven of the nine affected repositories turned out to carry **canonical MIT** in a file the census had
never fetched.

## Order of operations

```bash
# 0. CONTROLS FIRST (69-D2) -- before any corpus body is read.
python3 -I ../p65-right-to-repair/grant_fingerprint.py --self-test    # 7/7
python3 -I ../../pass57_mitnorm.py --self-test                        # 7/7
python3 -I -c "import importlib.util as u; s=u.spec_from_file_location('c','classify.py'); \
m=u.module_from_spec(s); s.loader.exec_module(m); m._controls()"       # 4/4

# 1. Enumerate the work set from the COMMITTED census -- zero network calls.
python3 -I split_enum.py ../p73-ellipsis-class/norm_final.tsv workset.tsv

# 2. Fetch one representative per DISTINCT FINGERPRINT (73-D1: foreground only).
./fetch_bodies.sh workset.tsv bodies fetched.tsv

# 3. 74-P7: do the bodies still match pass 73's stored md5?
python3 -I verify_md5.py ../p73-ellipsis-class/norm_final.tsv fetched.tsv bodies

# 4. Diff and classify.
python3 -I classify.py fetched.tsv bodies > report.txt

# 5. The fourth class: probe .md spellings for the party-residue group.
awk -F'\t' '$5==10{print $1"\t"$2}' ../p73-ellipsis-class/norm_final.tsv | sort > residue_slugs.tsv
./residue_census.sh < residue_slugs.tsv > residue.tsv

# 6. Supply sweep and publication gates.
./supply_sweep.sh
./verify_new.sh < new_slugs.tsv > new_verified.tsv
./url_gate.sh < new_urls.txt          # every published URL, by EXIT CODE
```

## Files

| File | What it does |
|---|---|
| `split_enum.py` | Groups the census by normalised length; emits one row per distinct fingerprint as `MAJORITY`/`MINORITY`. **941 repositories collapse to 22 distinct normalised bodies.** |
| `fetch_bodies.sh` | Fetches the 22 representatives. Foreground, prints its own final summary (`73-D1`). |
| `verify_md5.py` | `74-P7`. **Keyed by `(slug, branch, path)`** — see `74-D2`: v1 keyed by fingerprint and reported 6 false drifts. |
| `classify.py` | The classifier. **Token** diff for noun swaps, **character** diff for typographic (`74-D3`). Four synthetic controls asserted pre-scan. |
| `residue_census.sh` | Probes four `.md` spellings for every repository recorded at normalised length 10. |
| `norm_one.py` | Normalise one file; prints `norm_len fingerprint`. |
| `party_residue.sh` | First, narrower version of the residue probe, kept for the record. |
| `supply_sweep.sh` | `74-P10`: retail-agent repos ≥100★ pushed within 30 days. |
| `verify_new.sh` | Existence by `ls-remote` **exit code**; licence **fetched and normalised**, never badged. |
| `url_gate.sh` | Pre-commit gate: every published `github.com` URL, by exit code, with a negative control. |
| `workset.tsv` · `fetched.tsv` · `classification.tsv` · `residue.tsv` · `report.txt` | Outputs, committed so every figure can be re-derived. |
| `bodies/` | The 22 representative licence bodies, named by fingerprint. |

## Notes for the next pass

- 🔴 **`grant_fingerprint.py` leaks `YEAR:` into the grant.** `_COPYRIGHT` strips `COPYRIGHT HOLDER:` and
  not `YEAR:`, so the R convention (`usethis::use_mit_license()`) normalises to `year: 2026` — **10 B of
  pure party metadata that also evades the gate's own emptiness control.** ✅ **The gate was NOT patched**:
  the bug and its evidence ship together. Pass 75's nomination is to strip it **in a copy** and re-census.
- 🔴 **An exact-anchor probe misses its own targets.** `8,379` (−4 B) and `28,996` (−7 B) are
  multi-fingerprint lengths adjacent to canonical anchors. **Probe a window, not an equality.**
- 🔴 **5 of the 9 lengths are 1-vs-1 TIES** — no majority, no anchor, and the diff direction is a free
  choice. `classify.py` prints `TIE` for these; **do not render a tie as a deviation** (`Pattern P74-4`).
- ⚠️ **Coverage claim, stated precisely:** diffing one body per fingerprint covers all 941 **because bodies
  sharing a fingerprint are byte-identical after normalisation**. That is a property of the hash, not a
  sample. **It is not 941 hand-reads and must never be reported as such.**
