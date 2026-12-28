---
industry: retail
region: Global
updated: 2026-12-28
---

# Scorecard — Pass 87 (2026-12-28)

> Committed **after** the measurement, in its own commit. `compose/predictions_pass87.md` was **never
> annotated** — it stands as sealed and pushed before the first search of this pass
> (`4e6629c..32da7d6`, verified `git ls-remote origin main` == local HEAD before any query ran).

## 🟢 Three HIT, three REFUTED — and that is the result pass 86's scorecard asked for

Pass 86 closed **6 of 6 HIT** and refused to read it as a good result: *"a slot whose falsifier cannot
plausibly fire is not a prediction, it is a measurement wearing a prediction's clothes."*

**Pass 87: `87-P2`, `87-P3`, `87-P6` HIT. `87-P1` (all three clauses), `87-P4` and `87-P5` REFUTED.**

| Slot | Bar | Measured | Verdict |
|---|---|---|---|
| `87-P1` A | ≥ 1 of 15 build-coupled | **0** | **REFUTED** |
| `87-P1` B | ≥ 8 of 15 (53.3 %) | **0** | **REFUTED** |
| `87-P1` C | ≥ 3 of 12 spellings HTTP 200 | **0 of 12** | **REFUTED** |
| `87-P2` | ≥ 2 further TSVs with a contradicted family | **20 files, 137 disagreements** | **HIT** |
| `87-P3` | < 50 % of unselected `?`/`NONE` slugs yield a grant outside the 26-list | **0 of 10 (0 %)** | **HIT** |
| `87-P4` | ≥ 2 of 10 name a licence in README | **1 of 9** | **REFUTED** |
| `87-P5` | ≥ 1 verified zero-occurrence token from the 4 regional queries | **0** | **REFUTED** |
| `87-P6` | the git trees endpoint is refused | **refused** | **HIT** |

🔑 **The seal discipline worked, and it is worth saying exactly how.** `87-P1` clause A was the bar pass
86 handed down — `≥ 1 of 15` — and the seal **labelled it the weak clause before measuring it**, then
added clause B (a rate) and clause C (reachability) that could lose. **All three lost.** Had only clause
A been sealed, the pass would have reported a bare zero; because C was sealed, the finding is
*"the superproject has no root build surface"* instead of the stronger and unsupported
*"the submodules are not built."* **A pre-registered correlation earned its keep for the first time in
this KB.**

## `87-P1` — REFUTED on all three clauses, and the refutation is the better result

**Denominator reproduced exactly at seal time and again at measurement:
`divergent=15 joined_with_path=15`.** Unlike pass 86 — whose inherited nomination depended on `url =`
lines that were never committed — **this pass's probe input existed before the probe was written**
(`Pattern P84-6`, honoured rather than learned).

12 of 12 build-file spellings return **404**. The **existence control** passed: `README.md` 200,
`.gitmodules` 200 and **byte-identical to pass 86's committed copy**, `LICENSE` 200, `ls-remote` resolves
`7c9bc32d`. **Real absences, not a moved repository** — pass 86's own unusable token (*"26 consecutive
404s is also what 'deleted' looks like"*) honoured.

🥇 **And the pass's headline came out of the refutation, not out of any slot.** With no build file to
read, the licence question had to be answered from prose — and the prose says the superproject's
`LICENSE` (Apache-2.0, `Copyright 2012-2022`) is **four years staler than its own README**
(`Copyright 2012-2026`, announcing the Limited Use Licence of 8 January 2024). **49 passes of grant
sweeps never compared the two copyright years.** `87-G2`, `Pattern P87-5`.

## `87-P2` — HIT, and the first number was wrong by 11.4×

Bar ≥ 2; measured **20 TSV files, 137 disagreements**, four verified against committed bytes
(`VROOM-Project/vroom` MIT→**BSD**, `frappe/hrms` MIT→**GPL-3.0**, `matomo-org/matomo`
NO_GRANT_FILE→**GPL-3.0**, `woocommerce/woocommerce` LGPL→**GPL-2.0**).

🔴 **The audit first reported 1,563.** The transition breakdown, run **before** the figure was written
down, showed `LICENSE -> GPL`, `LICENSE.md -> GPL`, `license.txt -> GPL` at the top — a **filename** on
the left of every arrow, because the detector keyed on the **header name** and a column named `license`
holds a filename. **`87-D1`, caught by decomposition.** => `Pattern P87-3`.

## `87-P3` — HIT, and it retires a 51,570-fetch nomination with 450 fetches

Sealed as a **selection-effect test** rather than a repeat of pass 86's census. Pass 86's **68.75 %**
came from a sample **selected for looking wrong**; on an **unselected** sample the rate is **0 %** outside
the 26-spelling list and **10 %** at all. 🔑 **The slot was sealed to lose in the direction that costs
this KB most — "the published tier is majority-wrong" — and it did not lose.** => `Pattern P87-4`.

## `87-P4` — REFUTED, with a sealed denominator that assumed its own input

Bar ≥ 2 of 10; **only 9 such slugs existed** (the 10th had a grant file), so the real denominator is 9 —
**`87-D5`**, the same shape as `86-P1`'s inherited-denominator problem, committed by this pass in its own
seal. **1 of 9 named a licence**, and that one is `AneeshYadav2419/multivendor-ecom`, whose README reads
*"available under the [MIT License](LICENSE)"* while `LICENSE` and three spellings of it return **404**.
**An MIT claim hyperlinked to nothing.** Pass 86's prior of **1/1** was a sample of one.

## `87-P5` — REFUTED, a fifth consecutive saturated regional sweep

The three zero-occurrence tokens (**RetailDetail**, **Rene Salazar**, **transition-pathways.europa.eu**)
are a trade publication, an individual and a policy portal. **The bar required verification as a GitHub
repo with a read licence or a named market player with a dated source; none survives.** 🔑 **Five
saturations in a row makes this query a currency control, not research** — and the regional intelligence
that *did* land came from **one README fetch** that produced six region-placeable consumer brands new to
this KB.

## `87-P6` — HIT, with a mechanism correction that is worth more than the HIT

The trees endpoint is refused, so blind spelling sweeps remain necessary. 🔴 **But the mechanism is not
HTTP 403.** It is *"GitHub access to this repository is not enabled for this session"* — **repository
scoping**. That is why `gh api search/repositories` works and every per-repo endpoint does not.
**Forty-nine passes recorded the wrong cause for a limit they correctly observed.**

## Defects, and which were printed by a control

| id | Defect | Caught by |
|---|---|---|
| `87-D1` | Family columns detected by **header name**; a column named `license` holds a filename. **1,563 → 137** | 🟢 the transition breakdown, run before the figure was written |
| `87-D2` | The first line-anchored classifier was a **net regression, 62 → 89 `UNKNOWN`** — a NOTICE body has no title line | 🟢 the corpus recount, run **before** "improved" was claimed |
| `87-D3` | An **end-of-line anchor** on the title rule rejected 12 titles sharing a line with a version or copyright | 🔴 read from the 16-row transition audit |
| `87-D4` | The fixture named `foodsoft__LICENSE`; the file is `…LICENSE.md`. Also: the filename→slug parser manufactured five repositories that do not exist | 🟢 the fixture **failed loudly** rather than passing silently |
| `87-D5` | `87-P4`'s sealed denominator said "the first 10 such slugs"; **only 9 existed** | 🔴 read at measurement |
| `87-D6` | `column` is not installed in this session; a formatting command failed | 🔴 read from stderr |

🔴 **Three of six printed by a control. `168-R1` does not hold, for the fourth consecutive pass.**

🔑 **`87-D2` is this pass's `86-D8`** — a fix for a named defect that made the corpus measurably worse.
**The only reason it is a defect and not a published claim is that the recount ran before the sentence
was written.** That ordering is the single most load-bearing habit in this KB.

## What this pass did not do

- **Did not repair the 137 disagreements in the committed TSVs.** The diff is published and
  `family_diff2.tsv` is committed; **not one TSV was rewritten.** 🔴 **This is `Pattern P86-5` — correct
  the data, not only the narrative — committed by the very pass that re-proved it.** Nomination 2.
- **Did not re-probe the full 1,146-slug tier at 45 spellings.** `87-P3` established by sampling that it
  is not needed; that is an argument, not the census, and it is labelled as such.
- **Did not fetch a single primary market source** — 50th consecutive pass. Every market figure is marked
  `[snippet]` individually.
- **Did not edit `repos/foundations.md`'s recommendation of `snowplow/dbt-snowplow-utils`**, which is
  non-commercial. Measured twice now, edited never. Nomination 5.
- **Did not add a licence file to `gmilano/retail-kb`** — 24th pass, owner's decision.
