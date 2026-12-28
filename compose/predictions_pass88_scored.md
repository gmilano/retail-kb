---
industry: retail
region: Global
updated: 2026-12-28
---

# Scorecard — Pass 88 (2026-12-28)

> Committed **after** the measurement, in its own commit. `compose/predictions_pass88.md` was **never
> annotated** — it stands as sealed and pushed before the first search of this pass
> (`fd6dd17`'s parent `f06546c`, verified `git ls-remote origin main` == local HEAD before any query ran).

## 🔴 One HIT, five REFUTED — and five of the six refutations produced a better result than their bar

**`88-P5` HIT. `88-P1`, `88-P2`, `88-P3`, `88-P4` and `88-P6` REFUTED.**

| Slot | Bar | Measured | Verdict |
|---|---|---|---|
| `88-P1` | ≥ 12 of 377 bodies declare ≥ 2 families | **7 (1.86 %)**, all verified, 0 false positives | **REFUTED** |
| `88-P2` | ≥ 4 bodies move `UNKNOWN` → named/`MULTI` | **0** (44 before, 44 after) | **REFUTED** |
| `88-P3` | ≥ 60 of 137 are third-party assertions | **56 (40.9 %)** | **REFUTED** |
| `88-P4` | ≥ 2 of 12 have `LICENSE` year older than `README` | **0** — and **0 of 30 computable** | **REFUTED** |
| `88-P5` | **0** regional tokens survive verification | **0 of 16; saturation 100.0 %** | **HIT** |
| `88-P6` | ≥ 2 rows recommend a non-commercial dependency | **0** (7 flagged inline, 1 by header, 2 not repo rows) | **REFUTED** |

🔑 **Pass 86 closed 6 of 6 HIT and called that a bad result: *"a slot whose falsifier cannot plausibly
fire is not a prediction."* Pass 87 scored 3 HIT / 3 REFUTED. Pass 88 is 1 / 5 — and the right reading is
neither pride nor alarm.** Four of the five refuted bars were **inherited from pass 87's nominations and
sealed verbatim because those nominations said they were "ready to seal verbatim."** **A bar inherited
verbatim inherits its errors verbatim.** The value of the pass is in what the losses exposed, and in
every case the losing slot named the thing that was actually wrong.

## `88-P1` — REFUTED, and the bar's own arithmetic was withdrawn by the nomination that wrote it

Bar ≥ 12, derived as *"4× the 3 this pass found by reading."* But `87-G1`'s very next sentence called one
of those three (`LimeSurvey/LimeSurvey`) *"one plain error among two schema limits"* — **the multi
population it had observed was 2.** `4 × 2 = 8`; **measured 7.** The incidental detector (two
single-valued classifiers disagreeing) saw 2; a direct search found 7 — **3.5×**, the direction the
nomination predicted, against a multiplier it invented. `LimeSurvey` is confirmed single-valued `GPL` by
the regression control.

🔴 **Denominator corrected at seal time, and the correction is the sharper finding.** The nomination's
**376** was true at pass 87's *parent* commit (`4e6629c`) and **false at `HEAD` (377)**, because pass 87's
own ingest commit added the 377th body. **A nomination that demanded `Pattern P84-6` was invalidated, in
the same commit, by its own pass's write.**

## `88-P2` — REFUTED at 0, and it closes the question rather than leaving it open

Bar ≥ 4; **measured 0.** `UNKNOWN` is **44 before and 44 after**. The nomination's own hedge — *"if the
multi-licensed population hides mostly in there, a title-and-grant scan will not reach it"* — is answered:
**it does not hide there, and the composition channel reaches none of the 44.**

🥇 **And the change made ZERO regressions: exactly 7 bodies changed, all additive.** `86-D8` and `87-D2`
were both fixes that made the corpus measurably worse (62 → 89 `UNKNOWN`). **This is the first classifier
change in this KB with no regression, and it is only known because the recount ran before the claim was
written.**

## `88-P3` — REFUTED at 56 of 137, and the refutation retires the nomination it was testing

Bar ≥ 60; measured **56 (40.9 %)**, generated not typed (`87-D5`), discriminator controlled
(`NOASSERTION` appears in **0 of 6** classifiers this KB has written). The slot was sealed to say, before
measuring, that **nomination 2 might be the wrong operation** — and the split proves it is the wrong
operation for **67 of 137**:

- **81** rows are this KB's own output → **written back** (66 directly, 3 more on the role key, **102
  cells across 12 files, row counts unchanged in all 12**);
- **56** record GitHub's answer → **additive sidecar**, because `NOASSERTION` is a *true record*;
- **11 of those 56 are not errors at all** — the API is **more precise** (`BSD-2-Clause`→`BSD`,
  `CC-BY-SA-4.0`→`CC`) or equivalent (`Unlicense`→`PUBLIC_DOMAIN`).

🔑 **22 of 137 (16.1 %) were never errors.** The bar lost by four and the finding is worth far more than
the four.

## `88-P4` — REFUTED at 0, and the instrument is retired rather than the bar

Bar ≥ 2 of 12; measured **0**. The precondition is the finding: **`LICENSE` carries a copyright year in
19 of 30 (63 %), `README.md` in 1 of 30 (3 %), and BOTH in 0 of 30 (0.0 %).** 🥇 **The false-positive rate
is not unmeasured, as `87-G2` claimed — on this population it is unmeasurABLE.** `snowplow/snowplow`
satisfies the precondition, and **that, not staleness, is why it was findable** — the same selection
effect `87-P3` already retired once. **The declared NOT RUN condition did not fire: 30 of 30 were
reached**, so the zero is a real zero over a real denominator, and the inapplicability is separate from
it.

## `88-P5` — HIT, and it is the slot that was built so its falsifier would be good news

**16 of 16 tokens already held; NEW = 0; saturation 100.0 %; sixth consecutive.** Both positive controls
printed `HELD`, both negative controls printed `NEW`.

🔴 **`88-D4` fired in the direction that flatters this slot.** `grep -ril -- "$2" --include='*.md' .` —
**`--` before `--include` makes the option a FILENAME**, so the probe searched the whole tree and reported
one token in **49** files where the real figure is **11**. **The error inflates `HELD`, i.e. it
manufactures the saturation the slot exists to measure.** Caught only because 49 looked too high for a
repository name. **A HIT obtained through that bug would have been indistinguishable from this one.**

## `88-P6` — REFUTED at 0, after its first two "hits" turned out to be artefacts

Bar ≥ 2; the first classifier returned **2 RECOMMENDED** and **both were wrong** (`88-D5`): line 7543 is
the `| Mechanism |` **row label** of a comparison matrix, and line 7374's `BUSL-1.1` sits in a column
headed **"Restricted part"** — flagged by its header, with no marker in the cell. 🥇 **`Pattern P87-3`
(type a column by its values, never its header) and `Pattern P88-5` (judge a row's stance by its header)
are both true and point opposite ways; both false positives came from applying the first to the second
question.** **Had the rows not been read, the bar would have HIT on artefacts.**

## Defects, and which were printed by a control

| id | Defect | Caught by |
|---|---|---|
| `88-D1` | The AGPL hierarchy **control** selected its fixture by whole-body `AFFERO` grep and picked a **GPL-3.0** body (§13 cross-ref). The classifier was right. **91 of 165 `gnu_bodies` name Affero only deeper** | 🟢 the fixture **failed loudly**, asserting an expected answer |
| `88-D2` | `dirname "$0"` resolved **after** the script's own `cd`, writing the log to `compose/code/compose/code/…` | 🔴 read when the log could not be found |
| `88-D3` | The repair instrument wrote a **bearer's** reclassification into a **submodule's** family column, **corrupting 5 cells** (`frappe/frappe-ui`'s MIT → GPL) | 🟢 a post-write audit, run **before the commit**; tree reset to `HEAD`, guard added, repair re-run from clean |
| `88-D4` | `--` before `--include` in `grep`: the option became a filename, `HELD` inflated 11 → 49 | 🔴 read from a count that looked too high |
| `88-D5` | `88-P6`'s classifier counted a comparison-matrix **row label** and a **header-disclosed** row as recommendations | 🟢 reading the two rows it returned, before the figure was written |
| `88-D6` | **A 404 repository slug live in published content** — `NVIDIA/` for `NVIDIA-AI-Blueprints/`, 3 occurrences at `HEAD`, a 4th nearly added | 🟢 the publication gate: one `git ls-remote` per added URL |

🟢 **Four of six printed by a control, and `88-D3` is the one that matters most** — it is the only defect
this pass that would have **corrupted other repositories' correct data** in a published commit. **The
audit ran after the write and before the commit, which is the ordering `87-D2` identified as this KB's
single most load-bearing habit.** `168-R1` (every defect printed by a control) **still does not hold**,
for the fifth consecutive pass — but the two unprinted ones (`88-D2`, `88-D4`) were both found by looking
at a number that was the wrong size, which is a habit and not a control.

## What this pass did not do

- **Did not regenerate `family_diff2.tsv`.** The 11 mis-attributed rows are **logged as `ROLE_MISMATCH`
  and refused**, but the inherited diff **still asserts them**. 🔴 **Pass 88 corrected the TSVs and left
  the DIFF wrong — `Pattern P86-5` one level up.** Nomination 2 for pass 89.
- **Did not characterise the 44 `UNKNOWN` bodies.** `88-P2` proved the new channel reaches none of them;
  that is a negative result, not a characterisation. Nomination 1 for pass 89, with its bar specified.
- **Did not fetch a single primary market source — 51st consecutive pass.** Every market figure is marked
  `[snippet]` individually. `WebFetch` unavailable for every non-GitHub host (48th pass); `curl -sI` 403
  (16th pass).
- **Did not add one new agent, repo, platform, market figure, player or regulation to this KB's
  catalogue**, because the saturated channel returned none and **no row was padded to pretend otherwise.**
  The only repository-layer facts added are **re-readings of bodies already committed**.
- **Did not add a licence file to `gmilano/retail-kb`** — 25th pass, owner's decision.
