---
industry: retail
region: Global
updated: 2026-12-13
---

# 🔒 Sealed predictions — retail pass 49

**Sealed before the first `WebSearch` and before the first `search/repositories` call of this pass.**
Byte count and hash published in `intel/trends.md`; a copy is held outside the repository and re-verified
with `cmp` after the research phase.

## 0. The plane, and why this one

Pass 48's nomination (`intel/trends.md` §13) named a **shape, not a duty**, and named it precisely:

> *a duty whose artefact is MANDATORY AND PUBLISHED TO AN OPEN REGISTER in one region, and MANDATORY BUT
> CONFIDENTIAL in another.*

so that **publication varies while the duty, the industry, the artefact and the clock are held constant**.
`R48-1` — *open code accumulates where a compliance duty produces an artefact someone other than the
regulator wants to read* — then makes a flat prediction, and the nomination also named its kill condition:
**if a confidential-filing region shows real permissive supply while its open-register counterpart is empty,
`R48-1` is dead on its first independent test.**

**Plane chosen: PRE-CONTRACTUAL FRANCHISE DISCLOSURE.** One artefact — the disclosure document a franchisor
must hand a prospective franchisee a fixed number of days before signing — mandated in every region on this
list, and **published to a public register in some and confidential in others.** Franchising is retail's
dominant multi-unit ownership structure, so this is on-industry rather than adjacent.

My pre-search understanding of the limbs, to be verified and corrected in the pass (**no identifier or date
below is to be trusted until the corpus names it** — `R47-5` and pass 48 §10):

| Limb | Region | Instrument (as I believe it, pre-search) | Artefact | Published? |
|---|---|---|---|---|
| **Open register** | APAC | Australia — Franchising Code of Conduct, remade and in force 2025 | disclosure document / register entry | 🟢 **public `.gov.au` register, annual refresh** |
| **Open filing** | North America | US — FTC Franchise Rule + ~14 state registration regimes | FDD, 23 prescribed Items | 🟡 **not federally; published by several states** |
| **Confidential** | North America | Canada — provincial franchise statutes (ON/AB/BC/MB/NB/PEI) | disclosure document, 14 days | 🔴 **no filing, no register** |
| **Confidential** | EMEA | France, Italy, Sweden, Spain — national pre-contractual duties, no EU instrument | DIP / documento informativo | 🔴 **confidential; Spain is believed to have ABOLISHED its public franchisor register** |
| **Confidential** | LATAM | Brazil, Mexico — franchise-offer circular | COF / circular de oferta | 🔴 **delivered to the candidate only** |

🥇 **Why this is the hard case rather than a convenient one.** On this plane the *confidential* limbs are
the **older, larger and better-lawyered** ones, and the open-register limb is the **newest and smallest**.
`R48-1` therefore has to predict supply in the region with the least law and the shortest history. If
publication is not the variable, the confidential limbs should win on every other dimension, and `R48-1`
dies. The nomination asked for exactly this asymmetry and I have not softened it.

**Declared overlap, so it cannot be claimed as novelty later.** This KB has measured *pre-market registers*
(pass 28) and *trader traceability* (pass 25). Neither is franchise disclosure: pass 28 registers a
**product** before sale, pass 25 identifies a **seller** to a marketplace, and this pass measures a
**pre-contractual document between two businesses**. Any finding that reduces to "a government publishes a
list of registered entities" is scored as re-measurement of pass 28, not as a result of pass 49.

## 1. The third arm, taken from a different dimension (pass 48 §13 obligation 1, `media` pass 101)

`media` pass 101 recorded the fleet's worst instrument failure: an **exclusive pair whose two arms both
presupposed the tier exists**, returning two failures and zero information. Pass 48's errand makes the third
arm compulsory **and** requires it to come from a different dimension than the first two. The first two arms
below vary **region/publication**; the third varies **what the code is for**.

- **Arm A — generation.** Code that *produces* a disclosure document or checks one for completeness.
- **Arm B — consumption.** Code that *reads* the published register or the filed documents: scrapers,
  parsers, Item-19 extractors, register clients.
- **Arm C — the tier is empty, and what occupies the token is franchise OPERATIONS software.** Multi-unit
  POS, royalty billing, field audits, franchisee portals: about *running* franchises, not *disclosing* them.

🔴 **Pre-registered: I expect Arm C.** `R48-1` is a claim about where code accumulates, not a promise that
it accumulates anywhere, and this plane has no machine-readable schema that I know of, no API, and a
register whose payload is PDF. **If Arm C wins outright, `R48-1` is UNTESTED on this plane, not confirmed** —
and I will say so rather than scoring an empty-vs-empty comparison as a survival.

## 2. Numbered predictions

| Id | Prediction | Kill / scoring condition |
|---|---|---|
| `49-P1` | **Arm A (generation) = 0** permissive on-plane repositories, tolerance 0–2 | ≥ 3 ⇒ FAIL |
| `49-P2` | **Arm B (consumption) ≥ 1** permissive on-plane repository, and **every** Arm-B repository found targets a **published** source (AU register or a US registration state), **none** targets a confidential-limb country | one Arm-B repo targeting Canada, France, Italy, Brazil or Mexico ⇒ **`R48-1` DEAD**, as the nomination specified |
| `49-P3` | **Arm C wins the token**: ≥ 6 of the top 10 `franchise` repositories by stars are operations/management software with no disclosure function | ≤ 5 ⇒ FAIL |
| `49-P4` | `"franchise disclosure"` as a quoted phrase returns **≤ 12** repositories in all of GitHub | outside 0–12 ⇒ FAIL; signed error printed |
| `49-P5` | `"franchise disclosure register"` (the AU register's own name) returns **0** repositories | ≥ 1 ⇒ FAIL |
| `49-P6` | `"Item 19"` / `"financial performance representation"` — the one part of the US FDD a third party demonstrably wants to read — returns **0** permissive on-plane repositories | ≥ 1 ⇒ FAIL, and that would be the single most interesting result available here |
| `49-P7` | **Three invented controls** (tokens I will coin that cannot exist) return **0/0/0** | any ≥ 1 ⇒ the search channel is not a measuring instrument and the pass's counts are void |
| `49-P8` | The confidential-limb regions are **0 in all four**: Canada, EMEA, LATAM arms each 0 permissive on-plane | any ≥ 1 ⇒ `49-P2`'s kill fires |
| `49-P9` | **Top-10 on-plane share for the bare token `franchise` ≤ 2/10** — i.e. the token is contaminated by the operations tier and by the English common noun | ≥ 3/10 ⇒ FAIL |
| `49-P10` | Per `R48-2`, **no MIT/BSD/ISC hash is published this pass.** Apache-2.0 reproduces at **11,356 raw B / 8,641 normalised B / `sha256₁₂ ddacef491153`** on ≥ 1 file found this pass | a genuine Apache-2.0 file disagreeing ⇒ FAIL, and `R48-2` extends to Apache |
| `49-P11` | **≥ 1 licence file is found only at a case-variant path** (`LICENSE.TXT`, `LICENCE`, `License.md`), vindicating `media` pass 101's errand 1 | 0 ⇒ FAIL (pass 48 also scored this FAIL at 0/17, so a second 0 retires the errand as a *frequent* defect) |
| `49-P12` | **No generated-repository farm** on this plane's niche tokens (pass 48 found a coursework cluster instead; `media` 101 found a real farm) | a farm ⇒ FAIL, and the niche population is void |
| `49-P13` | 🔴 **`eur-lex.europa.eu` still does not resolve** ⇒ tenth consecutive fleet pass with no primary regulator. Additionally: **no franchise duty on this plane has an EU instrument at all**, so EMEA's primary sources are four national codes in three languages | eur-lex resolving ⇒ HIT for the environment and FAIL for the prediction, gladly |
| `49-P14` | `gh api repos/{slug}` is **refused** by repository scope; `curl -sI` remains **unusable for existence**; `git ls-remote --exit-code` works | any change ⇒ FAIL, and the environment note is rewritten |

## 3. What would make this pass worthless

- Scoring an **empty-vs-empty** comparison as `R48-1` surviving. Stated in §1 and binding.
- Choosing the denominator for `49-P2` **after** seeing the repositories. The denominator is *every Arm-B
  repository found*, fixed here, exactly as pass 48 refused to re-cut `48-P3`.
- Quoting a day-count (14 days, 20 days, 10 days, 30 days) or a statute number **from the table in §0**.
  Those are my recollection and are sealed here as recollection, **not as findings**. Any that survives into
  the published files must be re-sourced in the pass or dropped.
- Reporting a regional **silence** as coverage. Every region that returns nothing gets a written gap.

## 4. Signed-error discipline

Pass 48 was the third consecutive pass in the fleet whose point estimates failed **high**, and it confirmed
`media` pass 101's retirement of the "state it low" advice. **This envelope states honest medians.**
`49-P4` is the only count with a stated interval, and `49-P5`/`49-P6`/`49-P7`/`49-P8` are stated as hard
zeros so that a single repository refutes them. Per `R101-2`, **any numeric miss gets `R35-2`'s top-ten
on-plane probe before the count is believed**, so that a dirty token loses its count and keeps its claim.

**Noise series #203.**
