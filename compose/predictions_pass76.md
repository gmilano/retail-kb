---
industry: retail
region: Global
updated: 2026-12-27
---

# Sealed envelope — Pass 76 (2026-12-27)

> **Sealed BEFORE the first research search of this pass**, in its own commit, per standing obligation §5.1.
> This file is **never annotated**. Outcomes go to a separate `compose/predictions_pass76_scored.md`.
> Pass 75 **did** pre-declare this pass's plane, its probe set and its bar (`intel/trends.md` pass 75 §12),
> and **`76-P1` below is that nomination's bar transcribed verbatim** — it is not re-chosen here, so it
> cannot be moved. Every slot is written under `65-R8` (**the falsifier is the exact logical negation of
> the claim**), under `67-D1` (**ONE claim per slot — no conjunctions**), under `68-D7` (**the denominator
> of a prevalence claim is scoped and stated before the claim is written**), under `69-R0` (**the UNIT is
> printed beside every figure**), under `70-R0` (**a measurement whose denominator is THIS REPOSITORY is
> addressed BY REF**), under `72-D4` (**a population is NAMED, never recorded as a cardinality**) and under
> `74-D1` (**no slot whose bar is ALREADY TRUE at seal time** — three candidate slots were struck for
> exactly that reason and are recorded in §3 as measured facts, not as predictions).

## §0 Seal metadata

- **Pass:** 76. Previous closed pass: 75 (2026-12-27), scored in `compose/predictions_pass75_scored.md`.
- **Plane:** **LAND BOTH GATE PATCHES IN THE COMMITTED GATE, THEN RE-CENSUS WHAT THE TITLE REGEX HAS BEEN
  EATING.** Nominated by `intel/trends.md` pass 75 §12 as the 🥇🥇 headline debt. Pass 75 measured two
  defects in `compose/code/p65-right-to-repair/grant_fingerprint.py` and **patched neither in the committed
  gate, by design** — the seal said *"in a COPY"*, and a second unsealed edit to the measurer would have
  moved the denominator under the measurement. This pass lands both, **with their regression controls**:

  1. **`75-D2` — `_TITLE` is unbounded.** The regex is
     `^\s*(?:#+\s*)?(?:>\s*)?(?:the\s+)?[a-z0-9 .\-]*licen[cs]e\b.*$`. The run `[a-z0-9 .\-]*` has **no
     length bound**, so **any** line whose text up to the word *licence/license* uses only letters, digits,
     spaces, dots and hyphens is dropped **entirely, however long and whatever it says after that word**.
     A title regex deletes prose paragraphs, including **real one-line grants by reference**.
  2. **`74-P8` — `year:` leaks into the grant.** `_COPYRIGHT` matches `COPYRIGHT HOLDER:` and does **not**
     match `YEAR:`, so for the R-package convention the surviving "grant" is the ten characters
     `year: 2024`.

- **🔑 THE PLANE IS THIS REPOSITORY'S OWN CORPUS, SO `70-R0` BINDS EVERY PREVALENCE SLOT BELOW.**
  The denominator is pinned to **`4d31c6f00227014fd658f3315385518fcacda78f`** (pass-75 HEAD, recorded here
  before any probe, **verified on the remote by `git ls-remote origin HEAD` at seal time — exit 0 on its
  own line per `181-R1` — and equal to the local HEAD**), and it is **NAMED by its extraction rule, not by
  its size**: the rows of the **already-committed** `compose/code/p73-ellipsis-class/norm_final.tsv` — one
  row per licence body this KB could reach for its own published slugs, carrying
  `slug · branch · path · raw_len · norm_len · fingerprint12 · raw_md5`.

- **🔑 THE TRANSCRIBED BAR WAS WRITTEN AGAINST AN EARLIER REF, SO THE REFS ARE RECONCILED BEFORE THE BAR IS
  ACCEPTED.** Pass 75's nomination pinned the census at `71f9c4d` (pass-74 HEAD). This seal pins `4d31c6f`.
  The census file is **byte-identical at both**: blob **`45a45e7653de9482d6cd2bfafe33de48c50c0179`** at
  `71f9c4d` and at `4d31c6f`, asserted in `compose/code/p76-title-bound/seal_census.sh`, which **exits 1 if
  the blobs differ**. **The denominator did not move between the ref the bar was written against and the
  ref it is scored against.**

- **Measured at seal time, ZERO network calls, from that committed file alone**
  (`compose/code/p76-title-bound/seal_census.sh`, committed with this envelope):

  - **1,418 reachable grant bodies** [unit = bodies] — pass 74's and pass 75's figure, reproduced exactly.
  - **8 bodies** normalise to **0 B** under the committed gate [unit = bodies].
  - **20 bodies** normalise to **≤ 40 B** [unit = bodies].
  - **9 bodies** normalise to **exactly 10 B** [unit = bodies] — the R-convention slice.
  - **50 bodies** normalise to **< 400 B** [unit = bodies].
  - **254 distinct fingerprints** across the 1,418 [unit = fingerprints].

  **All five bucket counts are pass 75's seal-time figures reproduced to the digit — the sixth consecutive
  pass in which the frozen denominators reproduce exactly.**

- **THE 0 B CLASS, NAMED (`72-D4`) — this is `76-P1`'s denominator, all eight, before any probe:**

  | norm B | raw B | slug | path |
  |---|---|---|---|
  | 0 | 197 | `IABTechLab/AAMP` | `LICENSE` |
  | 0 | 115 | `NBrain-Studio/nbrain-gs1-pharma-supply-mena` | `LICENSE` |
  | 0 | 92 | `TomLent1/GHScrunch` | `LICENSE` |
  | 0 | 12 | `gpRabie/pawnshop_management` | `license.txt` |
  | 0 | 199 | `konfidas/TTC` | `LICENSE` |
  | 0 | 75 | `pudo-attic/opensanctions-kyb-graph-old` | `LICENSE` |
  | 0 | 51 | `shyampandey1104/erpnext-exim-export-import-customs` | `LICENSE` |
  | 0 | 42 | `virbahu/returns-forecaster` | `LICENSE` |

  **Five of the eight were never hand-read by any pass.** Pass 75 hand-read three referral shapes, of which
  **only two — `AAMP` and `GHScrunch` — are in this class at all** (see §3.3).

- **DIRECTION, STATED BEFORE THE PROBE SO IT CANNOT BE CLAIMED AS A FINDING:** bounding `_TITLE` can only
  **keep** lines the unbounded regex deleted. Normalised length is therefore **monotonically
  non-decreasing** under the patch, so **no body can ENTER the 0 B class** and the measurement is
  one-directional **by construction**. This is arithmetic, not a result.

## §1 The instrument, declared before it is written

`compose/code/p76-title-bound/` — committed with this pass.

- The two patches are applied **to the committed gate**, `compose/code/p65-right-to-repair/grant_fingerprint.py`,
  not to a copy. The pre-patch normaliser is preserved **by git**, at the pinned ref, which is how the
  before/after comparison stays auditable without a second file drifting out of step.
- `_TITLE` is bounded by requiring the pre-`licen[cs]e` run to be **short** — a title line is short — and the
  three failing cases of pass 75's `title_defect.py` go in as **regression controls** that must stay kept.
- `^\s*year\s*:` is added to `_COPYRIGHT`, with a new control asserting **canonical MIT is byte-for-byte
  unchanged** and the existing blast-radius control (*"a period of one year:"* inside a grant sentence
  survives) retained.
- Every control is asserted **before any corpus read**, and its output is captured and re-emitted on
  **stderr**, never stdout, per `75-D1` — in this instrument stdout **is** the data file.
- Existence is read from `git ls-remote` **exit code on its own line**, never through a pipe (`181-R1`);
  `curl -sI` is 403 on this session, so headers are read with `curl -D -` and the **last** status line.

## §2 The slots

### `76-P1` — the transcribed bar (cannot be moved)

**Transcribed verbatim from pass 75 `intel/trends.md` §12:** *"bounding `_TITLE` moves at least 3 bodies OUT
of the 0 B class in the 1,418-row census."*

- **Denominator, BY REF (`70-R0`):** the **8** bodies named in §0 above, at blob `45a45e76`, ref `4d31c6f`.
- **Unit:** bodies.
- **Claim:** **≥ 3** of those 8 leave the 0 B class once `_TITLE` is bounded.
- **Falsifier (`65-R8`):** **≤ 2** of the 8 leave the 0 B class.
- ⚠️ **Scored against the committed gate's 0 B class (8), not the `year:`-patched one (17).** The
  nomination's own sentence *"the `year:` patch moves CONVEYS-NOTHING from 8 to 17"* names **8** as the
  baseline, so **8** is the denominator transcribed with the bar. Both readings will be reported.

### `76-P2` — the `year:` patch, landed in the committed gate rather than a copy

- **Claim:** with `^\s*year\s*:` in the **committed** gate's `_COPYRIGHT`, the number of bodies normalising
  to 0 B across the 1,418 is **exactly 17** [unit = bodies] — pass 75's copy-measured figure, reproduced by
  the landed patch.
- **Falsifier:** the landed patch yields **any number other than 17**.
- **Why this is not already true:** pass 75 measured 17 with `year_patch.py`, a **copy**. Whether the same
  edit in the real gate, alongside a **simultaneously bounded `_TITLE`**, yields the same count is open —
  the two patches act on the same line stream and could interact.

### `76-P3` — the blast radius on bodies that are NOT grant-less

- **Denominator, BY REF:** the **1,410** bodies of the census whose committed-gate `norm_len` is **> 0**.
- **Claim:** bounding `_TITLE` changes the fingerprint of **fewer than 25** of those 1,410 [unit = bodies].
- **Falsifier:** **25 or more** of the 1,410 change fingerprint.
- **Why it matters:** a bound that rescues 3 grant-less bodies but re-fingerprints a tenth of the corpus is
  not a fix, it is a relicence alarm storm. The bound must be **narrow**.

### `76-P4` — the `LICENSES/` directory convention (nomination 1 of pass 75)

- **Origin:** `75-G3`, found **by accident** on `openfoodfacts/openfoodfacts-python`, **1 of 1 probed**, and
  reachable by **no** flat-filename spelling set this KB has ever run.
- **Denominator, stated before the probe (`68-D7`):** the slugs probed this pass, **named in the scorecard**,
  drawn from the census — **not** the whole 1,418, because the probe budget is per-slug network calls.
- **Claim:** the REUSE-style `LICENSES/` directory convention is carried by **more than 1** repository in
  the probed set [unit = repositories] — i.e. `openfoodfacts` is **not** a singleton.
- **Falsifier:** **exactly 1** (only `openfoodfacts`) or **0** across the probed set.

### `76-P5` — the manifest as the grant declaration (nomination 2 of pass 75)

- **Origin:** this KB has **never** probed a package manifest at scale; the R `DESCRIPTION` result was
  **9 of 9**.
- **Denominator:** the slugs probed this pass, named in the scorecard.
- **Claim:** across the probed set, **at least one repository** declares a licence in a manifest
  (`package.json`, `pyproject.toml`, `Cargo.toml`, `composer.json`, `DESCRIPTION`) **while carrying no
  grant file** that this KB's flat spelling set can reach [unit = repositories].
- **Falsifier:** **zero** such repositories across the probed set.

### `76-P6` — the regional axis, keyed on a DATED TRANSITION (`Pattern P74-5`)

- **Claim:** for the retail-relevant regulatory transition this pass selects, **at least one** of the four
  regions has a **binding obligation with a date already in force on 2026-12-27**, and that date is
  recorded from a source naming it [unit = regions].
- **Falsifier:** **no** region's obligation is in force on 2026-12-27 — all four are future-dated or
  undated.
- **Keyed on a date, never on a new NAME**, per `Pattern P74-5`.

### `76-P7` — the supply sweep

- **Claim:** the agent-supply sweep returns **at least 5** repositories that are **new to this KB's
  published slug set** AND carry a **read** MIT/Apache-2.0/BSD grant [unit = repositories].
- **Falsifier:** **fewer than 5**.
- **`75-D4` binds:** the sweep must **not** use `in:name,description,readme` — 40 of 47 hits were
  awesome-lists and `public-apis` returned at 506,644★ for *"shopping agent"*. Output is **read before it
  is published**.

## §3 Slots STRUCK before sealing, and why

Three candidate slots were written and then struck under `74-D1` (**a bar already true at seal time**).
They are recorded here as **measured facts**, not predictions, so no later pass can present them as a
scored result:

1. **The stale-field trap, 8th reproduction.** `noise_series_by_industry.retail` reads **225** against a
   local maximum of **#324** — **99 ids below it**. Already true at seal time; the correction is
   bookkeeping, not a finding. **Not a slot.**
2. 🥇 **THE FIX FOR THE STALE-FIELD TRAP CAUSED A COLLISION, AND IT IS ALREADY IN THE FILES.** Pass 74 ruled
   that noise ids must be read from the **anchored** `Noise series #NNN` phrase, *"never a bare `#NNN`
   grep"* — a correct rule against the false positive that grep found (`ACP #334`, an upstream issue
   number). **In the same pass, pass 74 switched its own id notation to a bare trailing `` (`#NNN`) ``.**
   Pass 75 obeyed the anchoring rule, read the maximum as **#311**, and published from **#312** — which
   pass 74 had **already used**. **`#312`, `#313`, `#314`, `#315` and `#316` each appear twice in
   `intel/trends.md`, once in the pass 74 section and once in the pass 75 section.** Measured at seal time
   with zero network calls. **Already true; not a slot.**
3. **The transcribed bar's justification is wrong, and the bar is harder than advertised.** Pass 75's
   nomination says the bar of 3 *"is the number of prose-referral shapes hand-read in §4 (`AAMP`,
   `GHScrunch`, `dppa-digital-product-passport`), so the bar is set AT the observed floor"*.
   **`dppa-as/dppa-digital-product-passport` normalises to 9 B, not 0 B, under both normalisers** — its
   CC BY 4.0 referral is **a URL**, and a URL contains characters outside `[a-z0-9 .\-]`, so `_TITLE` never
   matched that line. It is **not in the 0 B class and cannot leave it.** Only **2** of the three named
   shapes are in the class, so the bar of 3 sits **one above** the observed floor, not at it: it cannot be
   met by the hand-read bodies alone and **requires a body no pass has read**. The bar is **accepted
   unchanged** — it is a better bar than its justification claimed. **Already true; not a slot.**

## §4 Standing obligations carried into this pass

- **`152-R0`:** zero outward actions. Nothing is filed, mailed, opened as an issue or reported to any third
  party, **including** for the repositories this pass finds to be grant-less or mis-badged. **44th pass.**
- **`181-R1`:** `curl -sI` is **403** for every GitHub URL on this session; existence is read from
  `git ls-remote` **exit code on its own line**, never through a pipe.
- **`75-D1`:** a control must never print to stdout when stdout is the data file.
- **`75-D6`:** a `while read` loop's exit code is **not** a verdict.
- **`72-G4`** (NVIDIA sample-data licence, 5th pass), **`73-G8`** (conformance-suite coverage, 4th pass),
  **`75-G5`** (the CC0 variant space): carried.
- **Region is a CLOSED vocabulary** — `North America | EMEA | APAC | LATAM | Global`, exactly. Country goes
  in the prose, region in the field.
- 🔴 **`gmilano/retail-kb` ships NO licence file for its own table rows** — **thirty-one passes old** at this
  seal. Reported, not fixed: publishing one is an operator decision, not this session's to take.
