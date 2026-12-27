---
industry: retail
region: Global
updated: 2026-12-27
---

# Scorecard — Pass 75 (2026-12-27)

> Scores `compose/predictions_pass75.md`, which was **sealed in its own commit (`0897e21`) before the first
> search of this pass** and **has not been edited since**. Each slot is scored against **its own falsifier
> as written**, not against a re-reading of its intent. **7 HIT · 1 REFUTED.**

| Slot | Verdict | Measured |
|---|---|---|
| `75-P1` — ≥ 12 of the 20 at ≤ 40 B carry a full canonical grant in an unfetched file | 🔴 **REFUTED** | **8 of 20** by the declared 24-spelling set (**9** counting the REUSE directory path). Falsifier *"11 or fewer"* **fired**. |
| `75-P2` — the patch changes the fingerprint of **exactly 9** of 1,418 bodies | ✅ **HIT** | **exactly 9** |
| `75-P3` — every changed body collapses to 0 B; CONVEYS-NOTHING 8 → 17 | ✅ **HIT** | **9 of 9** collapse; **0** changed-but-non-zero; **8 → 17** |
| `75-P4` — a majority of newly-CONVEYS-NOTHING repos carry a canonical grant elsewhere | ✅ **HIT** | **7 of 9 (77.8 %)** at `LICENSE.md`, all at **1,020 B · `56959050891f`**; **9 of 9** counting `DESCRIPTION` |
| `75-P5` — **zero** published licence claims change because of the patch | ✅ **HIT** | **0**, with the boundary stated below |
| `75-P6` — `ENTERPRISE-LICENSE.md` reachable on the recorded branch **and** names ≥ 1 path | ✅ **HIT** | **200 at `develop`** (3,520 B, sha256 `f7f84d2626d7`), **404 at `main`**; names **3** paths |
| `75-P7` — ≥ 6 sweep rows are genuinely commerce | ✅ **HIT, exactly at the bar** | **6 of 16** new; 10 excluded with reasons |
| `75-P8` — ≥ 1 of the four regional instruments has a transition DATE that moved | ✅ **HIT** | EU AI Act **Annex III high-risk: 2 Aug 2026 → 2 Dec 2027**; Annex I → 2 Aug 2028; Art. 50 **not** delayed |

## `75-P1` — the refutation, and why it is the better result

The bar was **transcribed verbatim** from pass 74 §12 and could not be moved. It was **not already true at
seal time** (7 of 20 were known) and **not reachable by default** (11 unprobed against 5 needed). The probe
ran clean: **24 spellings × 50 repositories**, retries on failures, 404 treated as an answer and a dropped
request as neither.

🔑 **Why it failed:** pass 74 generalised from the length-10 slice, where the rate is **7 of 9 (77.8 %)**.
**The ≤ 40 B population is not one population.** The eleven previously-unprobed bodies, read by hand, are
**seven distinct legal shapes** — a prose referral, two referrals to Creative Commons licences, a badge in a
file, two truncated grants, an explicit permission-by-negotiation notice, two party-line-only files, a
pointer to a `LICENSES/` directory, and **one file whose entire content is the word `foobar`.**
**A normalised length cannot tell them apart, and only one of the eleven had its grant "one spelling away."**

⚠️ **The honest reading is not that the probe failed.** It is that **a rate measured on one named slice is
not a rate for the band that slice sits in**, and pass 74 wrote a bar for 20 repositories from a
measurement on 9. **Same error shape as `74-P1`, which wrote a 941-repository floor around a sample of one
— two consecutive passes.** ⇒ this is now a **three-time** pattern in this KB and deserves a standing rule:
**a prevalence bar must be sealed on the population it will be scored on, never on a sub-slice of it.**

## `75-P5` — HIT, and the boundary that makes the hit meaningful

**Zero published licence claims change.** The licence **cells** this KB prints for the nine affected slugs
(`MIT`, `NOASSERTION`, or both) remain correct: 7 of 9 are canonical MIT at `LICENSE.md`, and **9 of 9**
declare `License: MIT + file LICENSE` in `DESCRIPTION`.

🔴 **But two published CHARACTERISATIONS do change, and they are corrected in this pass's own rows rather
than edited out of pass 74's:**

1. **`74-G1`** published `Reyanda/uknpm` and `jherbykyle/textileCrystR` as granting *"NOTHING, anywhere this
   pass could reach."* **Refuted** — both declare MIT in `DESCRIPTION`.
2. **`75-D5`** — pass 74's `textileCrystR` row calls the R `LICENSE` *"an unfilled field."* **It is a filled
   field, filled exactly as CRAN requires.**

**Scored as HIT on the slot's literal wording** — a *licence claim* is the licence cell, and no cell had to
change. **The boundary is printed here so no later pass can quote this HIT as "pass 75 found nothing to
correct."** It found two things to correct; neither was a licence cell.

## `75-P7` — the bar met exactly, and the near-miss that would have broken it

**6 of 16.** Had `stencil-hq/ovnfs` (399★, *"Checkouts for agents"*) been published on its description
alone, the count would read **7** and the bar would have been cleared with room to spare. **It mounts a
filesystem.** 🔑 **The slot was met exactly at its bar because the exclusions were made on evidence
(READMEs read, 700 bytes each) rather than on the description field** — which is the only reason the figure
is worth anything.

## `75-P8` — HIT, and the methodological point behind it

`74-P9` failed by keying a regional prediction on a **new NAME** while the instrument axis was saturated.
`75-P8` was keyed on a **DATED TRANSITION** instead, per `Pattern P74-5`, and **hit on the first region
checked**: the EU AI Act's Annex III high-risk deadline moved from **2 August 2026** to **2 December 2027**
(Annex I to 2 August 2028), while **Article 50 transparency did NOT move** and the content-marking grace
period expired **2 December 2026**.

⚠️ **Sourcing bound, stated so the HIT is not over-read:** this is **law-firm and trade commentary**. The
Official Journal text was **not read**; the regulation number and OJ date are **single-sourced**. **The
direction is multi-sourced; the specific numbers are not.** The slot is scored on the **movement of a date**,
which is multi-sourced, not on the citation.

🔑 **The pattern generalises and should be reused:** a name-keyed regional slot cannot see an instrument the
file already holds changing state. A **date-keyed** slot can, and it hit on a region this KB had already
called *"the only one with a date in force."*

## Controls and instruments, asserted before the corpus read (`69-D2`)

- `grant_fingerprint.py --self-test` **7/7** · `pass57_mitnorm.py --self-test` **7/7** ·
  `year_patch.py --self-test` **5/5**.
- **The reproduction control that makes the comparison attributable:** `normalise_orig`, a verbatim copy of
  the committed gate, reproduces pass 73's stored `norm_len` **and** `fingerprint12` for **1,418 of 1,418**
  rows. Any mismatch would have voided the whole comparison; `renorm.py` exits 1 on one.
- **1,418 of 1,418** bodies re-fetched; **1,418 of 1,418** md5 sums match pass 73's stored value.
- 🔑 **No committed instrument was patched to make this pass's corpus pass.** `grant_fingerprint.py` and
  `pass57_mitnorm.py` were **not touched**; both of this pass's findings about them (`75-D2`, and the
  `year:` leak) are published as **named defects of the gate**, with the fixes **declared for pass 76**
  rather than applied unsealed.

## Defects of this pass

| id | Defect | How it was caught |
|---|---|---|
| `75-D1` | `year_patch._controls()` prints to stdout; in `renorm.py` stdout **is** the TSV, so 7 lines of control text were written into `renorm.tsv` as corpus rows | **reading this pass's own output file**, not a gate |
| `75-D2` | the **committed** gate's `_TITLE` regex deletes whole prose paragraphs — 3 of 6 control cases, including a real one-line grant | reading a 197 B body whose verdict was right for the wrong reason |
| `75-D3` | `74-D5` is wrong: `FJ-OMS/oms-erp` exists at 1,937★ Apache-2.0; pass 74 probed five invented owners | the mandated sweep naming the repository a second time |
| `75-D4` | the first supply sweep used `in:name,description,readme`; **40 of 47** hits were awesome-lists, `public-apis` at 506,644★ returned for *"shopping agent"* | reading the sweep output before publishing it |
| `75-D5` | pass 74 called the R `LICENSE` *"an unfilled field"*; it is filled exactly as CRAN requires | the `DESCRIPTION` probe |
| `75-D6` | `verify_new.sh` exits **1** at the `while read` loop's EOF even when every row verified; **its exit code must not be read as a verdict** | checking the exit code of a script that had clearly succeeded |

## Noise series

Published **#312–#324** from **max(field, local maximum READ IN THE FILES) + 1**. The
`noise_series_by_industry.retail` field read **225**; the **anchored** local maximum — ids attached to a
`Noise series` phrase, **never a bare `#NNN` grep**, per pass 74's own correction — was **#311**. **Reading
the field alone would have re-emitted 86 ids already in use**, the trap's **seventh** consecutive
reproduction across this fleet. This was **struck from the seal as a slot** under `74-D1` because it was
already true at seal time, and is recorded as a measured fact instead.
