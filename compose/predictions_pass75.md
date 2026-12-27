---
industry: retail
region: Global
updated: 2026-12-27
---

# Sealed envelope — Pass 75 (2026-12-27)

> **Sealed BEFORE the first research search of this pass**, in its own commit, per standing obligation §5.1.
> This file is **never annotated**. Outcomes go to a separate `compose/predictions_pass75_scored.md`.
> Pass 74 **did** pre-declare this pass's plane, its probe set and its bar (`intel/trends.md` pass 74 §12),
> and **`75-P1` below is that nomination's bar transcribed verbatim** — it is not re-chosen here, so it
> cannot be moved. Every slot is written under `65-R8` (**the falsifier is the exact logical negation of
> the claim**), under `67-D1` (**ONE claim per slot — no conjunctions**), under `68-D7` (**the denominator
> of a prevalence claim is scoped and stated before the claim is written**), under `69-R0` (**the UNIT is
> printed beside every figure**), under `70-R0` (**a measurement whose denominator is THIS REPOSITORY is
> addressed BY REF**), under `72-D4` (**a population is NAMED, never recorded as a cardinality**) and under
> `74-D1` (**no slot whose bar is ALREADY TRUE at seal time** — two candidate slots were struck for exactly
> that reason and are recorded in §3 as measured facts, not as predictions).

## §0 Seal metadata

- **Pass:** 75. Previous closed pass: 74 (2026-12-27), scored in `compose/predictions_pass74_scored.md`.
- **Plane:** **THE `YEAR:` RESIDUE — STRIP IT AND RE-CENSUS WHAT THE GATE HAS BEEN HIDING.** Nominated by
  `intel/trends.md` pass 74 §12 as the 🥇🥇 headline debt. Pass 74 found that
  `compose/code/p65-right-to-repair/grant_fingerprint.py` leaks a copyright **year** into the "grant" for
  the R-package convention, whose `LICENSE` file is exactly two lines:

  ```
  YEAR: 2024
  COPYRIGHT HOLDER: Some Person
  ```

  `_COPYRIGHT` matches `COPYRIGHT HOLDER:` and **does not match `YEAR:`**, so the surviving "grant" is the
  ten characters `year: 2024`. **The gate's own documented promise — *"what survives is the GRANT and the
  warranty disclaimer"* — is false for a named, reproducible file shape.**

- **🔑 THE PLANE IS THIS REPOSITORY'S OWN CORPUS, SO `70-R0` BINDS EVERY PREVALENCE SLOT BELOW.**
  The denominator is pinned to **`71f9c4df3508f176b68b8d833d19b484969fcf7f`** (pass-74 HEAD, recorded here
  before any probe, **verified on the remote by `git ls-remote origin HEAD` at seal time and equal to the
  local HEAD**), and it is **NAMED by its extraction rule, not by its size**: the rows of the
  **already-committed** `compose/code/p73-ellipsis-class/norm_final.tsv` — one row per licence body this KB
  could reach for its own published slugs, carrying
  `slug · branch · path · raw_len · norm_len · fingerprint12 · raw_md5`.

- **Measured at seal time, ZERO network calls, from that committed file alone** (one `awk`, reproduced in
  `compose/code/p75-year-residue/seal_census.sh` committed with this envelope):

  - **1,418 reachable grant bodies** [unit = bodies] — pass 74's figure, reproduced exactly.
  - **8 bodies** already normalise to **0 B** [unit = bodies].
  - **20 bodies** normalise to **≤ 40 B** [unit = bodies] — the floor of this pass's probe.
  - **9 bodies** normalise to **exactly 10 B** [unit = bodies] — the R-convention slice.
  - **50 bodies** normalise to **< 400 B** [unit = bodies] — the wider probe this pass will also run.

- **The ≤ 40 B population, NAMED (`72-D4`), at the pinned ref — this is `75-P1`'s denominator:**

  | norm B | slug | path | branch | known at seal time |
  |---|---|---|---|---|
  | 0 | `IABTechLab/AAMP` | `LICENSE` | `main` | unprobed |
  | 0 | `NBrain-Studio/nbrain-gs1-pharma-supply-mena` | `LICENSE` | `main` | unprobed |
  | 0 | `TomLent1/GHScrunch` | `LICENSE` | `master` | unprobed |
  | 0 | `gpRabie/pawnshop_management` | `license.txt` | `master` | unprobed |
  | 0 | `konfidas/TTC` | `LICENSE` | `main` | unprobed |
  | 0 | `pudo-attic/opensanctions-kyb-graph-old` | `LICENSE` | `main` | unprobed |
  | 0 | `shyampandey1104/erpnext-exim-export-import-customs` | `LICENSE` | `master` | unprobed |
  | 0 | `virbahu/returns-forecaster` | `LICENSE` | `main` | unprobed |
  | 6 | `maraneta/GHS` | `LICENSE` | `master` | unprobed |
  | 9 | `dppa-as/dppa-digital-product-passport` | `LICENSE` | `main` | unprobed |
  | 10 | `QizhiSu/fcmsafety` | `LICENSE` | `main` | **YES** (pass 74) |
  | 10 | `Reyanda/uknpm` | `LICENSE` | `main` | **NO** (404×4, pass 74) |
  | 10 | `USEPA/CompTox-ToxCast-tcpl` | `LICENSE` | `dev` | **YES** (pass 74) |
  | 10 | `WangLabCSU/faers` | `LICENSE` | `devel` | **YES** (pass 74) |
  | 10 | `datazoompuc/datazoom.amazonia` | `LICENSE` | `master` | **YES** (pass 74) |
  | 10 | `epinotes/injurymatrix` | `LICENSE` | `master` | **YES** (pass 74) |
  | 10 | `jherbykyle/textileCrystR` | `LICENSE` | `master` | **NO** (404×4, pass 74) |
  | 10 | `nemirsky/fieldRel` | `LICENSE` | `main` | **YES** (pass 74) |
  | 10 | `terminological/arear` | `LICENSE` | `main` | **YES** (pass 74) |
  | 16 | `openfoodfacts/openfoodfacts-python` | `LICENSE` | `develop` | unprobed |

  🔑 **The bar's arithmetic is stated here so it cannot be re-read later:** pass 74 already resolved **7 YES
  and 2 NO** inside this population. `75-P1` therefore needs **at least 5 of the 11 unprobed rows** to
  resolve YES. **The bar is NOT already true at seal time** (7 < 12) and **is not reachable by default**
  (11 unprobed against 5 needed), which is why it survives the `74-D1` strike applied in §3.

- **Noise series:** this KB's **local** counter. Read per the fleet rule from **`max(field, local maximum
  READ IN THE FILES) + 1`**. `noise_series_by_industry.retail` in `globant-kb/rotation.json` reads **225**;
  the anchored local maximum (ids attached to a `Noise series` phrase, per pass 74's own correction —
  **never a bare `#NNN` grep**) is **#311**, published by pass 74. **This pass publishes from #312.**
  `#296` remains burned out-of-band by pass 58 and is not re-used.

- **Conventions:** measured in code from THIS repository at pass-75 start, **not** inherited from the fleet
  status line (which describes **media**'s conventions, closed at *pass 187*, and explicitly warns that
  retail's differ). Measured: language **English**; unit **`pass NN`** (closed at 74); instruments in
  `compose/code/pNN-slug/`; `agents/top.md`, `repos/foundations.md`, `verticals/solutions.md`,
  `intel/trends.md` and `compose/patterns.md` **APPEND at EOF**; the two `trending.md` **PREPEND** a dated
  `## YYYY-MM-DD — pass NN: …` section after the frontmatter and intro; `compose/patterns.md` appends as
  **`## Pattern P75-n`** (the `PNN-n` form has been in use since pass 72; the flat `## Pattern N` series
  ended earlier and is **not** continued); `intel/trends.md` appends as
  **`## Added YYYY-MM-DD (pass NN) — …`** with numbered `###` sub-sections and a final
  `### N. 📌 Nomination for pass NN+1`; `intel/market.md` appends **`## Market size — pass NN addendum`**,
  **`## Opportunities by region — pass NN (date)`** with **FOUR `###` regions and NO `### Global`**,
  **`## Pass NN (date) — cross-region reading`** and **`## Citability & gaps — pass NN addendum`**.
  🔴 **There is NO `Makefile` in this repository**: `make gate`, `make accuse` and `make coverage180` are
  another industry's gates and will not be reported here.

## §1 The instrument, declared before it is written

Per `67-R4`, the probe set is declared in advance and **the committed gate is not touched**:

1. `grant_fingerprint.py --self-test` (**7/7**) and `pass57_mitnorm.py --self-test` (**7/7**) asserted
   **before any corpus body is read** (`69-D2`).
2. `year_patch.py` — a **COPY** of `normalise()` with `^\s*year\s*:` added to `_COPYRIGHT`, carrying its own
   controls, including the control that a body whose only residue is `year: 2024` must collapse to **0 B**
   and that canonical MIT must be **unchanged at 1,020 B**. **The committed gate stays unpatched.**
3. `fetch_corpus.sh` — fetch all **1,418** bodies at the exact `slug/branch/path` the committed census
   recorded, store by `raw_md5`, and **report md5 agreement against the stored column** as a reproduction
   figure, not as an assumption.
4. `renorm.py` — re-normalise all **1,418** bodies under both normalisers and report (a) bodies whose
   fingerprint changes, (b) bodies that collapse to **0 B**, (c) **this KB's published licence CLAIMS that
   change** as a result, via the committed `p73-ellipsis-class/kb_claim.sh` at the pinned ref.
5. `spelling_probe.sh` — for every body normalising **< 400 B**, probe the `.md` and further spellings and
   report how many carry a full grant **one spelling away**. **Floor: all 20 rows at ≤ 40 B.**

## §2 The slots

### `75-P1` — the transcribed bar (cannot be moved)

> **"At least 12 of the 20 repositories at ≤ 40 B carry a full, canonical grant in a file this KB has never
> fetched."**

- **Denominator, BY REF (`70-R0`):** the 20 rows NAMED in §0 above, from
  `compose/code/p73-ellipsis-class/norm_final.tsv` at `71f9c4d`. [unit = repositories]
- **"Full, canonical grant"** is operationalised, before the probe, as: an HTTP **200** at some spelling of
  the licence path on the **recorded branch**, whose body normalises **≥ 400 B** under the **unpatched**
  committed gate. "Canonical MIT" additionally means normalised length **exactly 1,020 B** and fingerprint
  **`56959050891f`**.
- **FALSIFIER (`65-R8`, exact negation):** **11 or fewer** of the 20 resolve YES.

### `75-P2` — the patch's blast radius

> **"Adding `^\s*year\s*:` to `_COPYRIGHT` changes the fingerprint of exactly 9 of the 1,418 bodies."**

- [unit = bodies; denominator = the 1,418 rows of `norm_final.tsv` at `71f9c4d`, BY REF]
- **FALSIFIER:** any number other than **9** changes fingerprint.

### `75-P3` — where the changed bodies land

> **"Every body whose fingerprint the patch changes collapses to 0 B, taking the CONVEYS-NOTHING population
> from 8 to 17."**

- [unit = bodies; same denominator, BY REF]
- **FALSIFIER:** at least one body changes fingerprint **without** collapsing to 0 B.

### `75-P4` — the patch is right about the FILE and wrong about the REPOSITORY

> **"A majority (≥ 50 %) of the repositories the patch newly marks CONVEYS-NOTHING nevertheless carry a
> canonical grant at another spelling — so the patch's new verdicts are, at the repository level, mostly
> WRONG."**

- [unit = repositories; denominator = the repositories `75-P2` finds, NAMED at scoring time]
- **FALSIFIER:** fewer than half of them carry a canonical grant at another spelling.

### `75-P5` — this KB's published claims

> **"Zero of this KB's published licence claims change as a result of the patch."**

- [unit = published licence claims, i.e. the licence cell this KB prints for an affected slug in any of the
  eight content files at `71f9c4d`; read by the committed `p73-ellipsis-class/kb_claim.sh`]
- **FALSIFIER:** at least one published licence claim has to change.

### `75-P6` — nomination 2 of pass 74, paid

> **"`medusajs/medusa`'s `ENTERPRISE-LICENSE.md` is reachable on its recorded default branch and names at
> least one repository PATH that scopes the carve-out."**

- [unit = the file; branch = `develop`, as pass 74's own measured-default-branch census recorded]
- **FALSIFIER:** the file 404s on every spelling probed, **or** it is reachable and names no path.

### `75-P7` — the supply sweep

> **"At least 6 repositories clear this pass's sweep bar (≥ 100★, pushed within 30 days, not already a
> published slug at `71f9c4d`) and are genuinely commerce rather than general agent catalogues."**

- [unit = repositories; pass 74 measured **8** genuine commerce of 11 clearing the bar, so the bar is set
  **below** the observed rate]
- **FALSIFIER:** 5 or fewer are genuinely commerce.

### `75-P8` — the regional axis, keyed on a DATED TRANSITION (`Pattern P74-5`)

> **"At least one of the four regional instruments this KB already carries has a transition DATE that has
> moved — delayed, advanced, amended or entered into force — since pass 74 recorded it."**

- [unit = instruments; denominator = the four named regional instruments in `intel/market.md`'s pass-74
  `## Opportunities by region` block, NAMED at scoring time before the first regional search]
- **FALSIFIER:** all four instruments' transition dates stand exactly as pass 74 recorded them.
- 🔑 **Keyed on a date, not a name**, because `74-P9` failed by keying on a new NAME while the instrument
  axis was already saturated.

## §3 Slots STRUCK before sealing, and why

Two candidate slots were written and then struck under `74-D1` (**a bar already true at seal time**). They
are recorded here as **measured facts**, not predictions, so no later pass can present them as a scored
result:

1. **The stale-field trap.** `noise_series_by_industry.retail` reads **225** against an anchored local
   maximum of **#311** — **86 ids below it**. This is **already true at seal time**, measured above, and the
   correction is bookkeeping, not a finding. **Not a slot.**
2. **The gate's own promise.** That `grant_fingerprint.py` leaks `year:` into the grant was **established by
   pass 74** and is the premise of this pass, not a finding of it. **Not a slot.**

## §4 Standing obligations carried into this pass

- **`152-R0`:** zero outward actions. Nothing is filed, mailed, opened as an issue or reported to any third
  party, **including** for the repositories this pass finds to be grant-less or mis-badged. **43rd pass.**
- **`181-R1`:** `curl -sI` is **403** for every GitHub URL on this session; existence is read from
  `git ls-remote` **exit code on its own line**, never through a pipe (`$?` after a pipe is this KB's
  third-pass defect).
- **`72-G4`, `73-G8`, `74-G2`, `74-G3`:** carried; `74-G3` is paid by `75-P6`.
- 🔴 **`gmilano/retail-kb` ships NO licence file for its own table rows** — thirty passes old at this seal.
