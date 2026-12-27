---
industry: retail
region: Global
updated: 2026-12-27
---

# Sealed envelope — Pass 68 (2026-12-27)

> **Sealed BEFORE the first research search of this pass**, in its own commit, per standing obligation §5.1.
> This file is **never annotated**. Outcomes go to a separate `compose/predictions_pass68_scored.md`.
> Pass 67 did not pre-seal pass 68's slots, so **all ten below are written by this pass**. Every slot is
> written under `65-R8` (**the falsifier is the exact logical negation of the claim**) **and under `67-D1`**
> (**ONE claim per slot — no conjunctions**), which is the defect pass 67 found in its own discipline: an
> exact negation of a conjunction is not the negation of its first conjunct. Where a slot needs two
> measurements, the second is written as a **floor**, not as a second claim.

## §0 Seal metadata

- **Pass:** 68. Previous closed pass: 67 (2026-12-27), scored in `compose/predictions_pass67_scored.md`.
- **Plane:** **THE RETURNS / REVERSE-LOGISTICS PLANE** — nominated by `intel/trends.md` pass 67 §9 as
  "the physical half of after-sales that this pass kept touching and never censused."
- **🔴🔴 THE NOMINATION'S PREMISE IS ALREADY FALSE AT SEAL TIME, AND THIS PASS SEALS THAT AS ITS OWN FINDING.**
  See §0.1. The plane was censused **34 days ago**, on 2026-11-23, in **all eight content files and all four
  regions**, in a **six-step structure**. Pass 67 nominated it as virgin ground *while obeying `67-R1`*.
- **Noise series:** this KB's **local** counter. Last consumed **#245** (pass 67, which took #236–#245).
  This pass takes **#246** onward. 🔴 **The stale-field trap REPRODUCED for the second consecutive pass:**
  `noise_series_by_industry.retail` in `globant-kb/rotation.json` reads **225**, **20 BELOW** the local
  maximum actually published in these files. Pass 67 consumed ten ids and **again** did not correct the
  field. Published from **max(field, local maximum READ IN THE FILES) + 1 = 246**, per the fleet rule.
  ⚠️ **`#296` remains BURNED** (out-of-band, four files, pass-57 positions): a future pass incrementing into
  the 290s must not re-issue it.
- **Conventions:** measured in code from this repository at pass-68 start, **not** inherited from media
  pass 187. Measured identical to pass 67's reading: language **English**; unit **`pass NN`**; the six
  non-trending content files **APPEND AT EOF**; the two `trending.md` **PREPEND**
  `## YYYY-MM-DD — pass NN: …` after the frontmatter; `compose/patterns.md` appends as **`## Pattern PNN-n`**
  (bare `## Pattern N` series closed at 241; prefixed series is live); `intel/trends.md` appends as
  **`## Added YYYY-MM-DD (pass NN) — …`** with `### n. NN-Rn` sub-findings; `intel/market.md` takes a
  **`## Market size — pass NN addendum`**, an **`## Opportunities by region — pass NN (date): …`** with
  **FOUR `###` regions and NO `### Global`**, a **`## Pass NN (date) — cross-region reading`** and a
  **`## Citability & gaps — pass NN addendum`**. Ids: `NN-Rn` findings, `NN-Dn` defects, `NN-Gn` gaps,
  `NN-Pn` predictions. Instruments in `compose/code/pNN-slug/`.

## §0.1 Pre-seal re-measurement, run and declared per `3047-R2` — and it refutes the nomination

Run **before** this seal and **before** any research query, per the nomination's own instruction to
"re-measure before sealing". `compose/code/p67-extended-warranty/concept_probe.sh`, unmodified, over this
repository. Denominator **constructed in code: 3,164 ATX heading lines, 66,902 Markdown lines total.**

**The nomination said: "This KB's headings: `reverse logistics` 0, `returns` to be probed with STEMS."**
Both halves measured:

- `reverse logistic` over **headings**: **0 of 3,164.** The nomination's figure reproduces exactly.
- `return` over **headings**: **57 of 3,164** — and reading them (per `127-R4`) returns
  **`## Added 2026-11-23 — the returns & recovery plane (agents for the reverse flow)`** (`agents/top.md`),
  **`## Added 2026-11-23 — the returns & recovery plane (the reverse flow), in six steps`**
  (`repos/foundations.md`), **`## Added 2026-11-23 — returns, repair and disposition platforms`**
  (`verticals/solutions.md`), **`## Added 2026-11-23 — the returns & recovery plane`** (`intel/trends.md`),
  **four `#### Added 2026-11-23 — returns & recovery in {North America,EMEA,APAC,LATAM}`**
  (`intel/market.md`) and **`### Added 2026-11-23 — positioning that follows from the returns & recovery
  plane`**. Plus the six step headings, `### Step 1 — PREVENT…` through
  `### Step 6 — DETECT abuse (returns fraud) and RECOVER value (resale)`.
- 🔴 **The plane is not merely touched. It is the most completely censused plane in this KB: eight files,
  four regions, six steps, a declared-gaps block, and a published warning that the word "returns" is
  ambiguous in this industry.**
- 🔴 **And the nomination's own commercial question — "where does the unit go, what is it worth, and who pays
  the freight?" — is the exact text of `### Step 5 — DECIDE its disposition (restock / reuse / repair /
  recycle / destroy). Zero. And this is now the legally binding step.`**
- 🔴 **`virbahu/reverse-logistics-optimizer` (MIT, 1★) was called "the entire open-source answer". The KB
  already holds `ANL-CEEESA/RELOG` — Argonne National Laboratory, described in `repos/foundations.md` as
  "the *only* domain-specific reverse-logistics optimiser that exists", NO licence file at 8 spellings.**

**Why `67-R1` did not prevent this, measured as a table before the seal** (negative control
`zzznosuchtermzzz` asserted at 0/0 pre-verdict):

| Plane term | Heading hits | Body hits | Verdict |
|---|---|---|---|
| `reverse logistic` | **0** | **21** | 🔴 INVISIBLE to a heading probe |
| `refund` | **0** | **36** | 🔴 INVISIBLE |
| `or-tools` | **0** | **29** | 🔴 INVISIBLE |
| `PyVRP` | **0** | **13** | 🔴 INVISIBLE |
| `extended producer responsibility` | **0** | **11** | 🔴 INVISIBLE |
| `RELOG` | **0** | **9** | 🔴 INVISIBLE |
| `recommerce` | **0** | **6** | 🔴 INVISIBLE |
| `trade-in` | **0** | **6** | 🔴 INVISIBLE |
| `liquidation` | **0** | **4** | 🔴 INVISIBLE |
| `deadstock` | **0** | **4** | 🔴 INVISIBLE |
| `disposition` | 5 | 49 | undercounts body **9.8×** |
| `returns fraud` | 2 | 12 | undercounts **6.0×** |
| `resale` | 1 | 6 | undercounts **6.0×** |
| `right of withdrawal` | 1 | 5 | undercounts **5.0×** |
| `restock` | 1 | 4 | undercounts **4.0×** |
| `zzznosuchtermzzz` *(negative control)* | 0 | 0 | ✅ true zero, control silent |

🥇🥇🥇 **`67-R1` fixed the probe's VOCABULARY and never touched its SCOPE.** Pass 67's rule was "probe stems
and synonyms, not a phrase list" — and `concept_probe.sh`, the instrument written to enforce it, greps
`^#{1,6} .*stem`. **A knowledge base writes its headings as narrative and its findings as body.** Ten of
fifteen plane terms are **structurally unreachable** by any heading probe at any vocabulary. **The rule was
right and the instrument implementing it inherited the exact defect the rule was written to kill.**

## §1 Declared probe vocabulary — fixed before the first research query

Per the published warning in `repos/foundations.md` that **the bare word "returns" is unusable in this
industry** (ROI/function-return/library-lending collisions), and per `67-R4` (**probe hyphenated sibling
topics, never assume one topic is THE topic**):

- **Topics:** `topic:returns-management`, `topic:reverse-logistics`, `topic:rma`, `topic:returns`,
  `topic:refund`, `topic:circular-economy`, `topic:recommerce`.
- **Quoted phrases:** `"reverse logistics"`, `"return merchandise authorization"`, `"returns management"`,
  `"disposition engine"`, `"takeback"`, `"right of withdrawal"`.
- **LATAM (Spanish/Portuguese), word-anchored:** `"logistica inversa"`, `"logística inversa"`,
  `"logistica reversa"`, `"devoluciones"`, `"devolucoes"`, `"devoluções"`, plus the negative control
  **`"zzzlogisticainversazzz"`**, which must be asserted at **0 before any verdict**.
- **Explicitly BANNED from this pass, declared now:** the unquoted bare tokens `returns`, `returns agent`
  and `returns management`. Pass 4 measured them at **3,134** and **2,464** repositories with **zero**
  retail-relevant results in the top 8. Any count published from them is a defect, not a finding.

## §2 Sealed predictions

| # | Prediction | Falsified by (exact negation) |
|---|---|---|
| **68-P1** | 🥇🥇 **THE SCOPE DEFECT IS NOT ABOUT RETURNS — IT IS A PROPERTY OF THE INSTRUMENT.** Taking **plane vocabulary from a DIFFERENT, independently censused plane of this KB** (not returns), **strictly more than half** of the terms will return **0 heading hits and ≥ 1 body hit** — i.e. be structurally invisible to `concept_probe.sh` | **Half or fewer** of the off-plane terms are heading-invisible with non-zero body |
| **68-P2** | 🔑 **STEP 5 IS STILL ZERO, 34 DAYS AND A BINDING LEGAL DEADLINE LATER.** Re-probed now, the number of **live, permissively licensed, retail-specific disposition-decisioning artefacts** (restock/reuse/repair/recycle/destroy) will be **ZERO** | **≥ 1** live, permissively licensed, retail-specific disposition-decisioning artefact exists |
| **68-P3** | **THE PLANE'S DOMAIN-SPECIFIC HEAD CARRIES NO USABLE GRANT.** Among artefacts whose **stated purpose** is merchandise returns or reverse logistics (excluding generic optimisation and generic fraud libraries), the **#1 by stars** will carry **no grant file, or a non-open proprietary grant** | The **#1 by stars** among domain-specific artefacts carries an **OSI-approved open-source grant** |
| **68-P4** | **THE SIBLING-TOPIC RULE HOLDS A FOURTH TIME** (`65-R1`, `66-R5`, `67-R4`). Among the declared topic probes, **the smallest non-zero topic by result count** will return a **higher** star ceiling than `topic:rma` | The smallest non-zero declared topic returns a star ceiling **≤** `topic:rma`'s |
| **68-P5** | 🔴 **Declared most likely to lose, slot 1:** the LATAM tier will be **non-empty** — **≥ 1** on-plane artefact under the declared Spanish/Portuguese probes, sense-read and named | **Zero** on-plane artefacts under **all** declared Spanish and Portuguese probes |
| **68-P6** | **MIT IS THE MODAL GRANT BY COUNT ON THIS PLANE.** Among on-plane artefacts with a grant **read from the bytes**, `MIT` will be the **single most frequent** grant. (`67-P1` predicted a majority and was refuted at 43.8 % — a plurality. This slot claims only the mode.) | `MIT` is **not** the single most frequent bytes-read grant, **a tie included** |
| **68-P7** | **ADJACENT PLANES DO SHARE A CORPUS WHEN THE SPINE IS SHARED.** **Excluding `mage-os/module-rma` and `OCA/rma`**, **≥ 2 further artefacts** will appear in both pass 67's committed extended-warranty sections and this pass's returns tables | **≤ 1 further** artefact appears in both, the two named exclusions aside |
| **68-P8** | **THE EU's ESPR ARTICLE 25 DESTRUCTION BAN HAS NO OPEN-SOURCE IMPLEMENTATION.** Across all declared probes, the number of artefacts implementing or evidencing the **unsold-goods destruction disclosure/ban** will be **ZERO** | **≥ 1** artefact implements or evidences the ESPR unsold-goods duty |
| **68-P9** | **THIS PLANE IS SIZEABLE WHERE THE LAST ONE WAS NOT.** Unlike `67-G1` (no market figure met source grade for extended warranties), **≥ 2 independent sources** will give a figure for **merchandise-returns value or rate**, allowing a range to be published | **Fewer than 2** independent sources give a returns value or rate figure |
| **68-P10** | 🔴 **Declared most likely to lose, slot 2 — the self-audit, scoped to the BODY this time.** Re-running pass 4's own published counts, its claim that the 47 "returns" hits and 75 "RMA" hits were **all false positives** will **no longer hold**: the `rma` heading probe will now return **≥ 1 genuine on-plane heading** | The `rma` heading probe returns **zero** genuine on-plane headings |

### §2.1 Population floors, sealed now per `128-R3`

- **`68-P1` floor:** **n ≥ 10** terms drawn from a single named off-plane censused plane, with the plane and
  the pass that censused it **named before measuring**, and a negative control asserted at 0/0.
- **`68-P2` floor:** **≥ 5** ranked results read and sense-read. Below 5, **NOT MEASURABLE**.
- **`68-P3` floor:** **n ≥ 6** domain-specific artefacts ranked by stars, each sense-read and named.
- **`68-P4` floor:** **≥ 3** of the declared topics must return non-zero, with counts stated.
- **`68-P5` floor:** **≥ 6** Spanish/Portuguese probes run, word-anchored, negative control at **0**.
- **`68-P6` floor:** **n ≥ 8** on-plane artefacts with a grant read from the bytes. Below 8, **NOT MEASURABLE**.
- **`68-P7` floor:** pass 67's committed sections must be grepped **in code**, not from memory (`67-D5`).
- **`68-P8` floor:** **≥ 4** distinct probes, including at least one in a non-English language.
- **`68-P9` floor:** **2** sources that are **not** republishing one another; a single figure echoed twice
  counts as **one**.
- **`68-P10` floor:** the heading denominator **stated and constructed in code** (`66-D1`).

**Expectation declared in advance, per this KB's eight-pass record: at least two of these ten will lose, and
naming `68-P5` and `68-P10` as the likely losers has historically NOT localised the loss (eight for eight).**

## §3 Method obligations this pass accepts

1. Envelope sealed before the first research search, own commit, never annotated. ✅ (this file)
2. Pointer advanced and pushed before the first search — **27th consecutive**. ✅ (`globant-kb` commit
   `rotation: retail (5) in flight as pass 68, next is travel`)
3. **Existence by `git ls-remote --symref`, never `curl -sI`** (403 for everything through this proxy, 17th
   consecutive pass), with the `66-D3` caveat applied to every absence: an absent repo, a private one and a
   mistyped slug are indistinguishable on this channel.
4. Licences read from the **bytes** on the **measured** `default_branch`, never a hardcoded `/main/`.
   Pass 67 measured 5 of 21 defaults as something other than `main`; this plane's spine includes `OCA/rma`
   on **`19.0`**, so the trap is live again.
5. **RUN** the committed instruments (`pass56_tablegate.py`, `pass63_mdnorm.py`,
   `compose/code/p65-right-to-repair/grant_fingerprint.py`). **Re-measure, never repair.**
   🔴 **`pass57_mitnorm.py` is UNDER EMBARGO by `67-R2`: its negative verdicts may not be published until the
   `\d{4}` requirement at line 76 is made optional.** This pass accepts nomination 1 — **fix the year** — and
   accepts that doing so is a **repair of a DEFECT RECORDED BY A PRIOR PASS**, which §5 permits, as distinct
   from repairing an instrument to make this pass's own corpus pass.
6. All four regions written; gaps **DECLARED, not filled**. No LATAM-only section.
7. Zero outward actions (issues, PRs, comments) — 36th consecutive pass.
8. Every shelf/virginity claim checked against **this KB's own BODY as well as its headings**, denominator
   constructed in code and stated. **This is `68-R1` and it is sealed as `68-P1` rather than left as a
   courtesy.**
9. **`64-G1` is RETIRED, not paid** (pass 67, after nine passes, cause: DNS). This pass does **not** re-promise
   a primary normative text. It will attempt **one** and record the outcome in **one line**, per `66-R9`.
10. **Inherited debts accepted:** fix `pass57_mitnorm.py`'s year (nomination 1); **reconstruct or formally
    retire `eaf9b7a559ea` @ 859** (carried unpaid for a **third** pass); **probe the four MIT title spellings
    as a set** (nomination 4); and **`gmilano/retail-kb` still ships no licence file for its own 23,000+
    table rows — twenty-two passes old.**
