---
industry: retail
region: Global
updated: 2026-12-27
---

# Sealed envelope — Pass 77 (2026-12-27)

> **Sealed BEFORE the first research search of this pass**, in its own commit, per standing obligation §5.1.
> This file is **never annotated**. Outcomes go to a separate `compose/predictions_pass77_scored.md`.
> Pass 76 **did** pre-declare this pass's plane, its probe set and its bar (`intel/trends.md` pass 76 §12),
> and **`77-P1` below is that nomination's bar transcribed verbatim** — it is not re-chosen here, so it
> cannot be moved. Every slot is written under `65-R8` (**the falsifier is the exact logical negation of
> the claim**), under `67-D1` (**ONE claim per slot — no conjunctions**), under `68-D7` (**the denominator
> of a prevalence claim is scoped and stated before the claim is written**), under `69-R0` (**the UNIT is
> printed beside every figure**), under `70-R0` (**a measurement whose denominator is THIS REPOSITORY is
> addressed BY REF**), under `72-D4` (**a population is NAMED, never recorded as a cardinality**) and under
> `74-D1` (**no slot whose bar is ALREADY TRUE at seal time** — four candidate slots were struck for
> exactly that reason and are recorded in §3 as measured facts, not as predictions).

## §0 Seal metadata

- **Pass:** 77. Previous closed pass: 76 (2026-12-27), scored in `compose/predictions_pass76_scored.md`.
- **Plane:** **RE-CENSUS THE WHOLE CORPUS UNDER THE PATCHED GATE, REPUBLISH THE FINGERPRINT COLUMN, AND
  COUNT HOW MANY DISTINCT GRANTS THIS KB ACTUALLY HOLDS.** Nominated by `intel/trends.md` pass 76 §12 as
  the 🥇🥇 headline debt. Pass 76 **retired** 169 of 254 published fingerprints and **did not republish**
  the column, by design: `75-D5` forbids retyping rows from memory and that pass's budget went to
  establishing *that* they were wrong.

- **🔑 THE PLANE IS THIS REPOSITORY'S OWN CORPUS, SO `70-R0` BINDS EVERY PREVALENCE SLOT BELOW.**
  The denominator is pinned to **`006eab485b3d454aae746cfe7ef96698a5607473`** (pass-76 HEAD, recorded here
  before any probe, **verified on the remote by `git ls-remote origin HEAD` at seal time — exit 0 on its
  own line per `181-R1` — and equal to the local HEAD**), and it is **NAMED by its extraction rule, not by
  its size**: the rows of the **already-committed** `compose/code/p73-ellipsis-class/norm_final.tsv` — one
  row per licence body this KB could reach for its own published slugs, carrying
  `slug · branch · path · raw_len · norm_len · fingerprint12 · raw_md5` — joined on
  `slug·branch·path` to the rows of the **already-committed**
  `compose/code/p76-title-bound/recensus.tsv`, which carries the pre-patch and post-patch columns.

- **🔑 BOTH INPUTS ARE PINNED BY BLOB, NOT BY PATH.** `norm_final.tsv` is blob
  **`45a45e7653de9482d6cd2bfafe33de48c50c0179`** and `recensus.tsv` is blob
  **`bb6cbee3cf347bf7b83bbf33e0441b337e2b93dd`** at `006eab4`, asserted in
  `compose/code/p77-fingerprint-republish/seal_inputs.sh`, **which exits 1 if either blob differs**.
  A path can be rewritten by this pass's own code; a blob id cannot.

- **Measured at seal time, ZERO network calls, from those two committed files alone**
  (`compose/code/p77-fingerprint-republish/seal_inputs.sh`, committed with this envelope):

  - **1,418 reachable grant bodies** in `norm_final.tsv` [unit = bodies] — pass 74's, 75's and 76's
    figure, reproduced exactly, **the seventh consecutive pass**.
  - **1,418 data rows** in `recensus.tsv` [unit = bodies], over 15 columns.
  - **Join-key integrity: 1,418 keys in both, 0 only in `norm_final`, 0 only in `recensus`**
    [unit = bodies]. The republish is a **total** join, not a partial one, and that is established
    before the first row is written.
  - **1,418 of 1,418 rows carry `control = OK`** [unit = bodies] — pass 76's arm-A control, which is
    what makes the pre/post comparison admissible at all.
  - **Pre-patch (`orig_fp`) distinct fingerprints: 254** [unit = fingerprints] — pass 76's figure,
    reproduced to the digit.
  - **Pre-patch largest single grant class: 695 bodies at `56959050891f`** [unit = bodies], i.e.
    **49.0 % of 1,418**. The next five classes hold **196** (`633e88218309`), **54** (`96565667858d`),
    **23** (`a36ebfd50559`), **21** (`22331a444a84`) and **19** (`e065c33824ef`) bodies.

- **🔑 THE POST-PATCH AGGREGATE IS DELIBERATELY NOT READ AT SEAL TIME.** `seal_inputs.sh` reads column 5
  (`orig_fp`) and **never** column 11 (`both_fp`). The pre-patch baseline that `77-P1` is scored against
  is therefore fixed in this file, in its own commit, before the post-patch side is looked at even once.

## §1 Slots

### `77-P1` — the transcribed bar [SEALED READ, not a forecast — see `77-D1` in §4]

**Claim, transcribed verbatim from pass 76 §12:** *"under the patched gate the largest single grant class
holds MORE bodies than it did under the pre-patch gate."*

- **Denominator, BY REF, stated before the first probe:** the 1,418 rows of
  `compose/code/p73-ellipsis-class/norm_final.tsv` at `006eab4`, blob `45a45e76...`, joined to
  `recensus.tsv` blob `bb6cbee3...` on `slug·branch·path` [unit = bodies].
- **Baseline, sealed above and unmovable: 695 bodies at `56959050891f`** [unit = bodies].
- **Bar:** the largest `both_fp` class holds **≥ 696 bodies** [unit = bodies].
- **Falsifier (exact negation):** the largest `both_fp` class holds **695 or fewer** bodies [unit = bodies].
- **Rationale transcribed with it:** *the patch adds text that is IDENTICAL across all canonical Apache-2.0
  bodies, so it should MERGE near-duplicates rather than split them — distinct classes already fell
  254 → 248.*
- 🔴 **DECLARED AT SEAL TIME, BEFORE SCORING:** this slot is **not falsifiable as a forecast**, because the
  `both_fp` column that decides it was **committed by pass 76 itself** at `006eab4`. The answer is a
  deterministic function of bytes that were already in this repository when the nomination was written.
  It is sealed **verbatim anyway** because the nomination forbids re-choosing it, and it is **scored as a
  READ, not as a prediction**. See `77-D1`.

### `77-P2` — the suffixed dual-licence family (pass 76 nomination 2), genuinely open

**Claim:** in the named sample below, **at least 5 bodies** carry a sibling suffixed grant file that this
KB has never published, so the published row is **half of a dual grant** [unit = bodies].

- **Population, NAMED by extraction rule (`72-D4`), not by cardinality:** the **first 120 distinct `slug`
  values in byte order** from `compose/code/p73-ellipsis-class/norm_final.tsv` at blob `45a45e76...`,
  taken by `cut -f1 | sort -u | head -120`. Generated, never typed.
- **Probe set, declared now (`67-R4`):** `LICENSE-APACHE`, `LICENSE-MIT`, `LICENSE-BSD`, `LICENSE-APACHE-2.0`
  and `LICENSE-MIT.md` at the row's own `branch`, over `raw.githubusercontent.com`.
- **Bar:** ≥ 5 of the 120 slugs return HTTP 200 on a suffixed path this KB has not published [unit = bodies].
- **Falsifier (exact negation):** 4 or fewer of the 120 do.
- **Channel caveat recorded before the probe:** `raw.githubusercontent.com` is **unverified in this session
  at seal time**. If the channel is refused, this slot is scored **NOT RUN**, not FAIL.

### `77-P3` — the agent tier, genuinely open

**Claim:** **at least 8 retail/commerce AI-agent repositories never before published in this KB's tables**
are found this pass with a licence read at the bytes [unit = repositories].

- **Denominator:** the union of slugs already appearing in `agents/top.md`, `agents/trending.md`,
  `repos/foundations.md`, `repos/trending.md` and `verticals/solutions.md` at `006eab4` — the "already
  published" set, extracted by `grep -o 'github.com/[^)]*'`, generated, never typed.
- **Bar:** ≥ 8 new slugs [unit = repositories].
- **Falsifier (exact negation):** 7 or fewer new slugs.

### `77-P4` — Mexico's AI-regulation status (pass 76 nomination 7), genuinely open

**Claim:** Mexico's AI-regulation status, **searched by pass 76 and not found**, resolves this pass to a
**named instrument with a date** [unit = instruments].

- **Bar:** ≥ 1 named instrument with a date [unit = instruments].
- **Falsifier (exact negation):** 0 named instruments with a date.
- **Recorded with the claim:** "named" means the instrument's own title, not a press description of it;
  "a date" means a date carried by the instrument or its official register, not a journalist's forecast.

### `77-P5` — APAC's agentic-commerce layer, genuinely open

**Claim:** APAC yields **at least one regulatory or standards instrument bearing a 2027 compliance or
effective date** relevant to retail/commerce [unit = instruments].

- **Bar:** ≥ 1 such instrument [unit = instruments].
- **Falsifier (exact negation):** 0 such instruments found in this pass's APAC sweep.
- **This is the region this KB has placed most thinly on the legal axis**; the slot exists to force the
  sweep rather than to be easy.

### `77-P6` — the REUSE spellings at sample scale (pass 76 nomination 3), genuinely open

**Claim:** in the **same NAMED 120-slug sample as `77-P2`**, **at least 2 slugs** carry a `LICENSES/`
directory declared by `.reuse/dep5` **or** `REUSE.toml` [unit = repositories].

- **Prior, stated with the claim:** pass 76 sampled **158 of 1,418** and found **1** carrier.
- **Bar:** ≥ 2 carriers in the 120 [unit = repositories].
- **Falsifier (exact negation):** 1 or 0 carriers in the 120.
- **Same channel caveat as `77-P2`:** refused channel ⇒ **NOT RUN**, not FAIL.

## §2 Controls asserted before any corpus read

1. `seal_inputs.sh` **exits 1** if either input blob differs from the id recorded in §0.
2. The join is asserted **total** (0 orphans on each side) before any republished row is written.
3. The republished `norm_len` / `fingerprint12` columns are **generated from `recensus.tsv`'s `both_len` /
   `both_fp`**, never typed — `75-D5`, and `187-D5` in the fleet, where 4 of 9 hand-typed rows were wrong.
4. A **positive control** is required on every string probe before its zero is believed (`187-D4`): a token
   known to match must print a match, or the probe is declared broken rather than empty.
5. `curl -sI` is **403 in this environment** (16th pass). Status is read from `curl -D -` and the **LAST**
   status line (`181-R1`).

## §3 Struck from §1 because the bar was ALREADY TRUE at seal time (`74-D1`)

These are **measured facts carried into this pass**, not predictions, and they are recorded here so that no
later section can present them as forecasts that came true.

- **`orig` 254 distinct fingerprints → `both` 248.** Pass 76 published both numbers. A slot asserting
  "distinct classes fall" would have been true at seal time by pass 76's own arithmetic.
- **595 of 1,418 bodies (42.0 %) move under the patch.** Published by pass 76.
- **169 of 254 published fingerprints (66.5 %) no longer match any body.** Published by pass 76. This pass
  **pays** that debt by republishing the column; paying a debt is work, not a prediction.
- 🔴 **PASS 76'S OWN NOMINATION MISSTATES THE CLASS IT ASKS ABOUT BY 173.75×.** §12 clause (c) reads *"under
  the pre-patch gate, **four repositories** shared `56959050891f`"*. The committed `recensus.tsv` at
  `006eab4` shows that class holds **695 bodies**, and **this KB published 695 itself** — `intel/trends.md`
  line 15583 (*"Modal grant: canonical MIT `56959050891f` @ 1,020 | **695** = **49.0 %**"*, pass 73 `73-P3`
  HIT) and line 15900 (*"**695 of 1,418 rows share `56959050891f`**"*, pass 75). The nominator appears to
  have transcribed line 15836 — *"**Four of the eight** normalise to canonical MIT at `56959050891f`"* — a
  count from a **sub-sample of 8**, as the size of the **class**. Measured at seal time, zero network.
  **A cardinality lifted out of its denominator.** ⇒ `77-D2`.

## §4 Defects declared at seal time

- **`77-D1` — THE FLAGSHIP NOMINATION FOR THIS PASS IS NOT A PREDICTION.** Pass 76 nominated a bar whose
  deciding evidence it had **already committed** in the same commit as the nomination. `74-D1` exists in
  this KB precisely to forbid a slot that is already true at seal time; a slot that is already *decided* at
  seal time is the same defect wearing a different hat. This is the **third consecutive occurrence of this
  family in the fleet** — `74-D1` here, and `186-D2` reproduced by `187-D1` in `media` — and it is the
  second time the defect appears **inside the nomination a pass wrote for its successor**.
  **The rule this pass proposes: a nomination must state, at the time it is written, which bytes do not yet
  exist that will decide it. If the answer is "none", it is a work item, not a prediction.**

