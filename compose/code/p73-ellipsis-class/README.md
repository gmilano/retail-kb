# p73 — the ellipsis class, turned on this KB's own published corpus

Instruments for retail pass 73. The plane was nominated verbatim by `intel/trends.md` pass 72 §9.
**Denominator pinned BY REF to `f7ad4c4`** (pass-72 HEAD) per `70-R0`, and named by its extraction rule
rather than its size: the distinct `github.com/<owner>/<repo>` slugs in the eight content files, as
extracted by the already-committed `../p71-sharded-farm/slugs_at_ref.sh`. **1,857 slugs.**

## Run order

```sh
S=.                                   # or any scratch dir
../p71-sharded-farm/slugs_at_ref.sh f7ad4c4 \
    agents/top.md agents/trending.md repos/foundations.md repos/trending.md \
    verticals/solutions.md intel/market.md intel/trends.md compose/patterns.md > $S/slugs73.txt

./branch_census.sh      $S/slugs73.txt  $S/branches.tsv $S/notreturned.txt 40
./symref_fallback.sh    $S/notreturned.txt $S/symref.tsv          # resolves the 422 disjunction
./grant_census12.sh     $S/probe_all.tsv $S/grants12.tsv $S/bodies
./sixspell_compare.sh   $S/probe_all.tsv $S/grants6.tsv           # the SEALED set, unpatched
./reprobe_absences.sh   $S/absences.tsv  $S/reprobed.tsv $S/bodies
python3 -I norm_distribution.py $S/grants_final.tsv $S/bodies $S/norm_final.tsv
./species_axis2.sh      $S/norm_final.tsv.candidates.json $S/bodies
python3 -I false_split.py $S/norm_final.tsv
./kb_claim.sh f7ad4c4 <slug>...
```

## What each one is for, and the defect it exists because of

| Instrument | Exists because |
|---|---|
| `branch_census.sh` | `gh api repos/{slug}` is **403** on this session (22nd pass). Batched `repo:` queries return `default_branch`, so one query replaces 40 refused calls. A hardcoded `/main/` is wrong for `odoo/odoo` (`20.0`), `woocommerce` (`trunk`) and the whole `frappe` family (`develop`). |
| `symref_fallback.sh` | `repo:<slug>` 422s with *"do not exist **or** you do not have permission"* — **a disjunction is not a measurement**. `ls-remote` resolves which arm holds. `repo:facebook/Ax` is 422 and `ls-remote facebook/Ax` is exit 0. |
| `grant_census12.sh` | **`72-D1` repaired**: twelve spellings, both cases, **set printed in the output**. Pass 72's six uppercase spellings published WooCommerce and ERPNext as grant-less. |
| `sixspell_compare.sh` | Runs pass 72's **sealed** six-spelling set **unpatched** over the same population so both counts stay legible. **This is also what caught `73-D4`.** |
| `reprobe_absences.sh` | **`73-D4`**: a parallel census records a **dropped request** as a **licence absence**. 446 vs the subset's 432 — impossible. An absence is published only after a retrying re-probe. |
| `norm_distribution.py` | The plane itself. Asserts `grant_fingerprint.py`'s 7/7 controls **plus a bar control** — canonical MIT must normalise **above** 400 B, so the bar is not a restatement of *"MIT is short"*. |
| `species_axis.sh` (**v1, kept unpatched**) | The first partition. **Wrong on 11 of its 19 VACUOUS verdicts (57.9 %)** — `73-D3`. Kept so the first reading and the corrected one are both legible. |
| `species_axis2.sh` | The corrected four-species partition: **REFERRAL · VACUOUS · RESERVED · COMPLETE-SHORT**. A grant under 400 B says only *"the grant is not in this file"*, and that splits four ways with opposite consequences. |
| `false_split.py` | Groups grants by **normalised length** and prints every length carrying several fingerprints. Yields the Apache `"[]"`→`"{}"` false split **and** the MIT→"Metadata" false identity in one pass. |
| `kb_claim.sh` | The exposure is not that a file is short; it is that **this KB said it was permissive**. Prints what our own rows claim, at a pinned ref. |

## Controls, all asserted before the measurements they guard (`69-D2`)

- `grant_fingerprint.py --self-test` **7/7** · `pass57_mitnorm.py --self-test` **7/7**
- **Bar control:** `control_canonical_mit.txt` must normalise to **1,020 B, above the 400 B bar**
- **Positive control, before any zero was believed:** `woocommerce/woocommerce@trunk/license.txt` → **200,
  19,288 B** at the twelfth-set spelling — the very file pass 72 published as grant-less
- **`branch_census.sh` smoke test:** 3 real slugs returned with correct non-`main` branches; **1 fabricated
  slug correctly named in the shortfall**
- **Search-refusal negative control:** `gmilano/pass30-negative-control-abc` is **422 on search AND exit 128
  on `ls-remote`** — the pair discriminates
- **Batch-poisoning asserted by experiment before it was relied on:** a 4-qualifier query containing a
  422-causing slug still returns the other three

## Specimens committed here

- `bodies/*.txt` — **52 candidate licence bodies**, one per distinct md5 under the 400 B bar
- `_SPECIMEN_metadata_mit.txt` — the MIT licence whose every "Software" is "Metadata", normalising to
  **exactly 1,020 B** (`agentcentral-to/agent-central-mcp`)
- `_SPECIMEN_apache_anthropic.txt` / `_SPECIMEN_apache_nvidia.txt` — two Apache-2.0 files, **both exactly
  8,383 B normalised, different fingerprints**; the whole difference is `"[]"` → `"{}"` in the appendix

## What is NOT here

🔴 No `Makefile`, no `make gate`, no `make accuse`, no `make coverage180` — **this repository has none**, and
those are another industry's gates. 🔴 `curl -sI` is not used anywhere: on this session it returns the
proxy's `200 Connection Established` then `403 Forbidden` for github.com, and **403 is not non-existence**
(`181-R1`). Existence comes from `ls-remote --symref` **exit codes**.
