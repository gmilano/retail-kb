---
industry: retail
region: Global
updated: 2026-12-27
---

# Sealed envelope — Pass 69 (2026-12-27)

> **Sealed BEFORE the first research search of this pass**, in its own commit, per standing obligation §5.1.
> This file is **never annotated**. Outcomes go to a separate `compose/predictions_pass69_scored.md`.
> Pass 68 did not pre-seal pass 69's slots, so **all ten below are written by this pass**. Every slot is
> written under `65-R8` (**the falsifier is the exact logical negation of the claim**), under `67-D1`
> (**ONE claim per slot — no conjunctions**) and under `68-D7` (**the denominator of a prevalence claim is
> scoped and stated before the claim is written, not after it is scored**).

## §0 Seal metadata

- **Pass:** 69. Previous closed pass: 68 (2026-12-27), scored in `compose/predictions_pass68_scored.md`.
- **Plane:** **THE DUTY-RECLAIM HALF OF CROSS-BORDER RETURNS** — duty drawback, import-VAT reclaim and
  returned-goods relief on a retail good that goes *back* across a border. Nominated by `intel/trends.md`
  pass 68 §9 as "the customs-and-tax reclaim plane for cross-border returns".
- **🔴🔴 THE NOMINATION'S EVIDENCE IS FALSE AND ITS GAP IS REAL, AND THIS PASS SEALS BOTH.** See §0.1. The
  **import half** of this plane — landed cost, tariff classification, HS codes — was censused **twice**, by
  **pass 15 (2026-12-02)** and **pass 42 (2026-12-13)**, each across all eight content files and all four
  regions. The nomination printed `customs` **10** and `tariff` **9** over the body; the true figures at
  pass-67 close are **106** and **141**. 🔑 **But the four tokens the nomination reported as zero are
  genuinely zero, and they are all on the RECLAIM side.** The plane is therefore taken as a **DELTA**, not a
  census: this KB has measured the money going **out** twice and the money coming **back** never.
- **Noise series:** this KB's **local** counter. Last consumed **#255** (pass 68, which took #246–#255).
  This pass takes **#256** onward. 🔴 **The stale-field trap REPRODUCED for the THIRD consecutive pass:**
  `noise_series_by_industry.retail` in `globant-kb/rotation.json` reads **225**, **30 BELOW** the local
  maximum actually published in these files. Pass 68 consumed ten ids and **again** did not correct the
  field. Published from **max(field, local maximum READ IN THE FILES) + 1 = 256**, per the fleet rule.
  ⚠️ **`#296` remains BURNED** (out-of-band, four files, pass-57 positions): a future pass incrementing into
  the 290s must not re-issue it.
- **Conventions:** measured in code from this repository at pass-69 start, **not** inherited from media
  pass 187 and **not** copied from pass 68's reading of them. Measured identical to pass 68's: language
  **English**; unit **`pass NN`**; the six non-trending content files **APPEND AT EOF**; the two
  `trending.md` **PREPEND** `## YYYY-MM-DD — pass NN: …` after the frontmatter; `compose/patterns.md`
  appends as **`## Pattern PNN-n`** (bare `## Pattern N` series closed at 241); `intel/trends.md` appends as
  **`## Added YYYY-MM-DD (pass NN) — …`** with `### n. NN-Rn` sub-findings; `intel/market.md` takes a
  **`## Market size — pass NN addendum`**, an **`## Opportunities by region — pass NN (date): …`** with
  **FOUR `###` regions and NO `### Global`**, a **`## Pass NN (date) — cross-region reading`** and a
  **`## Citability & gaps — pass NN addendum`**. Ids: `NN-Rn` findings, `NN-Dn` defects, `NN-Gn` gaps,
  `NN-Pn` predictions. Instruments in `compose/code/pNN-slug/`.

## §0.1 Pre-seal re-measurement, run and declared per `3047-R2` — and the nomination is half right

Run **before** this seal and **before** any research query, with
`compose/code/p68-returns/body_probe.sh` (unmodified) over this repository, and with `git show` against
**`567a313`** — pass 67's close, which is the corpus as it stood **when pass 68 wrote the nomination**.
Negative control **generated fresh per `68-D8` and deliberately NOT printed**; asserted at **0 headings /
0 body** before any verdict below.

**Denominators, constructed in code:** **3,217** ATX heading lines, **67,975** Markdown lines (live tree);
**106** / **141** body hits at `567a313` over the eight content files, case-insensitive.

| Token | Nomination said (body) | Measured at `567a313` (body) | Error |
|---|---|---|---|
| `customs` | **10** | **106** | **10.6× undercount** |
| `tariff` | **9** | **141** | **15.7× undercount** |
| `HS code` | **0** | **16** | **false zero** |
| `duty drawback` | 0 | **0** | ✅ correct |
| `VAT reclaim` | 0 | **0** | ✅ correct |
| `bonded` | 0 | **0** | ✅ correct |
| `customs district` | 0 | **0** | ✅ correct |

🔴 **Three of seven figures are wrong and the three wrong ones are the three that decide the question.**
The plane's import half is the most-censused subject area in this KB after returns itself:

- **`## 2026-12-02 (pass 15) — the landed-cost & tariff-classification plane`** — `agents/top.md:1024`,
  `agents/trending.md:2603`, `repos/foundations.md:2025`, `repos/trending.md:3143`,
  `verticals/solutions.md:930`, `intel/trends.md:1970`, and **four regional sections** at
  `intel/market.md:683, 3459, 6493, 9587`.
- **`## Pass 42 (2026-12-13) — the tariff-classification plane`** — `agents/top.md:3237`,
  `repos/foundations.md:4758`, `verticals/solutions.md:2320`, `intel/trends.md:7271`, and **four regional
  sections** at `intel/market.md:1801, 4811, 7832, 10999`.
- Already-published artefacts on the nomination's own vocabulary: **`santex85/tariff-duty-mcp`** (MIT, 1,076 B,
  `65d5401b5fc5`), **`OjasKord/hs-code-classifier-mcp-server`**, **`github.com/hmrc/customs-declarations`**
  (Apache-2.0), **`samx-zh/CarbonLot`** (no licence file). **`Pattern 64` — "The landed-cost split: configure
  the arithmetic, build only the judgement" — is `compose/patterns.md:2696`.**

⚠️ **THE MECHANISM IS NOT DETERMINED AND THIS SEAL REFUSES TO INVENT ONE.** The closest reproduction found
is the **FILE count**, not the hit count: `git grep -l` over `*.md` at `567a313` returns **`customs` = 10**,
exactly the nomination's figure. **It fails on the other two** (`tariff` = 10 against the nomination's 9,
`HS code` = 7 against its 0), so `-l`-instead-of-`-h` is recorded as a **candidate, explicitly unconfirmed**.
No scope, case or file-subset combination tried reproduces all seven cells.

🥇🥇 **What survives, and it is why this pass proceeds rather than re-rotating:** `duty drawback`,
`VAT reclaim`, `bonded` and `customs district` are **true zeros over 67,975 lines**, and all four are on the
**reclaim** side. **Passes 15 and 42 both censused the duty a retailer PAYS. Neither touched the duty a
government PAYS BACK.** That delta is this pass's plane, and the four zeros are its denominator.

## §1 Declared probe vocabulary — fixed before the first research query

Per `67-R4` (**probe hyphenated sibling topics, never assume one topic is THE topic**) and `68-R6` (**check
owner concentration in the top 20 BEFORE reading a star ceiling**):

- **Topics:** `topic:customs`, `topic:customs-clearance`, `topic:duty-drawback`, `topic:tariff`,
  `topic:trade-compliance`, `topic:customs-broker`, `topic:import-export`.
- **Quoted phrases:** `"duty drawback"`, `"customs declaration"`, `"returned goods relief"`,
  `"import VAT"`, `"inward processing"`, `"re-export"`.
- **LATAM (Spanish/Portuguese), word-anchored:** `"regime de drawback"`, `"drawback suspensao"`,
  `"devolucao de impostos"`, `"reintegro de derechos"`, `"devolución de aranceles"`, `"draubaque"`, plus a
  **negative control generated fresh at run time and NOT printed** (`68-D8`), asserted at **0** before any
  verdict.
- **🔴 Explicitly BANNED from this pass, declared now — and the first is a trap specific to this plane:**
  the bare token **`drawback`**, because in English it is an ordinary noun meaning *disadvantage* and every
  README that weighs a trade-off contains it. Also banned bare: **`customs`** (software customisation,
  `customs.py`), **`bonded`** (chemical bonding, bonded labour) and **`duty`** (this KB's own most overloaded
  word — 148 heading hits). Any count published from a bare form of these four is a defect, not a finding.

## §2 Sealed predictions

| # | Prediction | Falsified by (exact negation) |
|---|---|---|
| **69-P1** | **A DOUBLE-CENSUSED IMPORT HALF MEANS THE RECLAIM HALF INHERITS ITS CORPUS.** Of the on-plane artefacts this pass publishes, **≥ 3** will already appear in this KB's committed corpus, found by the spine check **in code** | **≤ 2** already appear in the committed corpus |
| **69-P2** | 🔑 **NOTHING OPEN SOURCE COMPUTES THE MONEY BACK.** Across all declared probes, the number of live artefacts that **compute or file a duty drawback, an import-VAT reclaim or returned-goods relief** will be **ZERO** | **≥ 1** live artefact computes or files a drawback, import-VAT reclaim or returned-goods relief |
| **69-P3** | **THE CEILING ON THIS PLANE IS NOT A GOVERNMENT.** After owner-concentration screening, the **#1 by stars** across the declared topic set will be held by a **non-government** owner. (Pass 42 measured a government out-ranking the field 64× on the import half; `68-P4` taught that a prior pass's rule need not generalise.) | The **#1 by stars** is held by a government or public-authority account |
| **69-P4** | **`68-R6` GENERALISES OFF THE RETURNS PLANE.** **At least one** declared topic will show **top-2-owner concentration ≥ 30 %** in its top 20 by stars | **Every** declared topic shows top-2-owner concentration **< 30 %** |
| **69-P5** | 🔴 **Declared most likely to lose, slot 1:** the LATAM tier will be **non-empty** — **≥ 1** on-plane artefact under the declared Spanish/Portuguese probes, sense-read and named. (Brazil's statutory term *is* `drawback`, so the region names the plane in English.) | **Zero** on-plane artefacts under **all** declared Spanish and Portuguese probes |
| **69-P6** | **MIT IS THE MODAL GRANT BY COUNT ON THIS PLANE**, tested on a fourth plane after `66-R7`. Among on-plane artefacts with a grant **read from the bytes**, `MIT` will be the **single most frequent** grant | `MIT` is **not** the single most frequent bytes-read grant, **a tie included** |
| **69-P7** | **THIS PLANE IS SIZEABLE.** **≥ 2 independent sources** — not republishing one another — will give a figure for **duty drawback or import-VAT reclaim value**, allowing a range to be published | **Fewer than 2** independent sources give a drawback or reclaim figure |
| **69-P8** | **FOUR REGIONS, FOUR DIFFERENT NAMED INSTRUMENTS.** No two of the four regions will recover the duty on a returned retail good through the **same named legal instrument** | **At least two** regions recover it through the same named instrument |
| **69-P9** | **`68-D3` WAS A REAL DEFECT, NOT A THEORETICAL ONE.** Adding whitespace normalisation to `grant_fingerprint.py` will **reconcile ≥ 1 pair** of licence bodies this KB has already published as carrying *different* fingerprints | The whitespace fix reconciles **zero** already-published pairs |
| **69-P10** | 🔴 **Declared most likely to lose, slot 2 — the decay audit, new to this KB.** Re-checking the artefacts published by passes 15 and 42 with `git ls-remote --symref`, **≥ 1** will no longer exist | **Every** re-checked slug from passes 15 and 42 still exists |

### §2.1 Population floors, sealed now per `128-R3`

- **`69-P1` floor:** **n ≥ 8** candidates run through the spine check in code (`68-R1` §2), never from memory.
- **`69-P2` floor:** **≥ 5** declared probes, **at least one non-English**, and **every non-zero result read**
  (`127-R4`). Below 5 probes, **NOT MEASURABLE**.
- **`69-P3` floor:** **≥ 3** of the declared topics must return non-zero, with counts stated, and the ceiling
  owner's government/non-government status evidenced from the account, not assumed from the name.
- **`69-P4` floor:** **≥ 4** declared topics screened with `owner_concentration.sh`, each top-20 stated.
- **`69-P5` floor:** **≥ 6** Spanish/Portuguese probes run, word-anchored, fresh unprinted control at **0**.
- **`69-P6` floor:** **n ≥ 8** on-plane artefacts with a grant read from the **bytes** on the **measured**
  `default_branch`. Below 8, **NOT MEASURABLE**.
- **`69-P7` floor:** **2** sources that are **not** republishing one another; one figure echoed twice is **one**.
- **`69-P8` floor:** all **four** regions named with their instrument, or the region **declared a gap** —
  a blank region scores the slot **NOT MEASURABLE**, it does not score it hit.
- **`69-P9` floor:** the pairs must come from **fingerprints already committed in this repository**, quoted
  with their file and byte count, not from bodies fetched fresh this pass.
- **`69-P10` floor:** **≥ 8** slugs re-checked, each named, `--symref` output read, and the `66-D3` caveat
  applied to every absence (an absent repo, a private one and a typo are indistinguishable on this channel).

**Expectation declared in advance, per this KB's nine-pass record: at least two of these ten will lose, and
naming `69-P5` and `69-P10` as the likely losers has historically NOT localised the loss (nine for nine, and
pass 68 split one-for-one).**

## §3 Method obligations this pass accepts

1. Envelope sealed before the first research search, own commit, never annotated. ✅ (this file)
2. Pointer advanced and pushed before the first search — **28th consecutive**.
3. **Existence by `git ls-remote --symref`, never `curl -sI`** (403 for everything through this proxy, 18th
   consecutive pass), with the `66-D3` caveat applied to every absence.
4. Licences read from the **bytes** on the **measured** `default_branch`, never a hardcoded `/main/`.
5. **RUN** the committed instruments (`pass56_tablegate.py`, `pass63_mdnorm.py`, `grant_fingerprint.py`,
   `body_probe.sh`, `owner_concentration.sh`). **Re-measure, never repair** — except the three defects
   **recorded by pass 68**, which §5 permits this pass to fix: `68-D3` (whitespace before hashing),
   `68-D4` (`pass57_mitnorm.py`'s `\d{4}` and its missing `--self-test`) and `68-D1`
   (`pass56_tablegate.py`'s argument contract). **`69-P9` is sealed so that the `68-D3` fix is scored, not
   merely applied.**
6. All four regions written; gaps **DECLARED, not filled**. No LATAM-only section.
7. Zero outward actions (issues, PRs, comments) — **37th consecutive pass**.
8. `68-R1` adopted as standing: every shelf, virginity or novelty claim probed over the **body**, denominator
   constructed in code and stated, and the **spine check run on every candidate before a row is written**.
9. **`64-G1` stays RETIRED.** One primary-text attempt will be made and recorded in one line (`66-R9`).
10. **Inherited debts accepted:** reconstruct or formally retire **`eaf9b7a559ea` @ 859** (carried unpaid for
    a **FIFTH** pass); **`gmilano/retail-kb` still ships no licence file for its own 23,000+ table rows —
    twenty-three passes old**; and **`152-R0` is DECLINED for a 40th pass** (nothing filed, mailed or reported).
