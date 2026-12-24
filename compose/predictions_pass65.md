---
industry: retail
region: Global
updated: 2026-12-24
---

# Sealed envelope — Pass 65 (2026-12-24)

> **Sealed BEFORE the first search of this pass**, in its own commit, per standing obligation §5.1.
> This file is **never annotated**. Outcomes go to a separate `compose/predictions_pass65_scored.md`.
> Pass 64's envelope already sealed `65-P1`–`65-P6` (`compose/predictions_pass64.md:197-202`); they are
> **inherited verbatim and unchanged** here, and this pass adds `65-P7`–`65-P10`, the population floors that
> pass 64's six lacked, and the probe vocabulary — declared in advance so it cannot be tuned after the fact.

## §0 Seal metadata

- **Pass:** 65. Previous closed pass: 64 (2026-12-23).
- **Plane:** **RIGHT TO REPAIR**, retail-facing — nominated by pass 64 §4.2 as the one plane this KB has
  "flagged three times and never worked", with a measured supply baseline (**272 repos at pass 10 → 275 at
  pass ~31**) and **0 heading matches** anywhere in the KB.
- **Form:** explicit **DELTA** against that baseline, per pass 64's finding that a delta on a censused plane
  outperformed the last ten virgin censuses.
- **Noise series:** this KB's **local** counter. Last consumed **#220** (pass 64). This pass takes **#221
  onward**. The `noise_series_by_industry.retail` value in `globant-kb/rotation.json` (219) is **not** this
  counter and is left intact.
- **Conventions:** measured in code from this repository at pass-65 start, **not** inherited from the media
  or healthcare passes. Recorded in `rotation.json`'s in-flight status.

## §1 Declared probe vocabulary — fixed before the first query

`65-P4` requires "four names at pass-65 START". **The four names are hereby fixed as:**

1. `right to repair`
2. `repairability`
3. `spare parts`
4. `self repair`

Probed as quoted phrases via `search/repositories`, each with and without `in:name`. **Any name added after
the first result is returned is an EXTENSION and must be labelled as one** — it cannot be substituted into
`65-P4`'s count. Declared extensions planned (and labelled as such): `reparabilidad`, `reparabilidade`,
`Reparierbarkeit`, `indice de réparabilité`, `topic:right-to-repair`, `ecodesign`, `ESPR`.

## §2 Inherited sealed predictions (verbatim from pass 64)

| # | Prediction | Falsified by |
|---|---|---|
| **65-P1** | 🥇 **`64-L1` tested where it should hurt:** re-reading **any** 8 licence files this KB published **before pass 57** will show **≥ 6 of 8 differing from the stored count by exactly +1 B**, and the exceptions will be files **not ending in a newline** | Fewer than 6 of 8 at +1 B, or an exception that **does** end in a newline |
| **65-P2** | **`64-L4` tested out of sample:** on the right-to-repair plane the duty-bearer will be the **manufacturer, not the retailer**, in **at least 3 of 4 regions** — and the retailer-facing artefact count will stay **≤ 2** | The retailer bearing the duty in ≥ 2 regions, or > 2 retailer-facing artefacts |
| **65-P3** | 🔑 **Axis, quantifier deliberately omitted:** the plane's open supply will divide by **who the software serves** — at least one artefact serving the **repairer** (diagnostics, parts lookup) and at least one serving the **obligated manufacturer** (compliance reporting) | No such split; all supply serving one party |
| **65-P4** | **`64-L7` tested prospectively:** probing right-to-repair under four names at pass-65 START will return **≥ 1 name at 0 hits AND ≥ 1 name above 20 hits** — the synonym spread reproducing a sixth time | All four names within one order of magnitude of each other |
| **65-P5** | The plane's **star leader will again be off-plane or adversarial** — `right to repair`'s top result was a **Steam DRM/DLC unlocker at 588★**; the top 5 by stars will contain **≤ 2 genuine right-to-repair artefacts** | ≥ 3 genuine artefacts in the top 5 |
| **65-P6** | 🔴 **Declared most likely to lose:** at least one artefact on the plane will declare its licence **only** in package metadata, **reproducing pass 63's Node rate and refuting `64-L5`'s ecosystem claim** | Every licence on the plane in a conventional file, confirming `64-L5` |

### §2.0 Selection rule for `65-P1`, fixed before any file is opened

To stop the eight being cherry-picked after the answer is known, the sample is defined mechanically:

> Take every `(repo, licence file, byte count)` triple published in `repos/foundations.md` and `agents/top.md`
> under a heading whose **pass number is < 57**, in **file order** (`repos/foundations.md` first, then
> `agents/top.md`), deduplicated by repo slug, and use the **first 8**.

If fewer than 8 such triples exist, `65-P1` is **NOT MEASURABLE HERE** and scores as neither hit nor
refutation — per `128-R3`, an honest floor failure is not a refutation. The floor is therefore **n ≥ 8
pre-pass-57 byte-count triples**.

### §2.1 Population floors the inherited six omitted — sealed now, per `128-R3`

Pass 128 of the fleet established that a licence-constant or distribution prediction is **unevaluable below a
population floor nobody wrote down**. The inherited six carry no floors. They are hereby given them:

- **`65-P2` floor:** ≥ 1 identifiable statutory instrument in each of ≥ 3 regions. Below that, score
  **NOT MEASURABLE**, not refuted.
- **`65-P3` floor:** **n ≥ 6 on-plane artefacts** after sense-reading. Below 6, a "split by who it serves" is
  a claim about a handful and scores NOT MEASURABLE.
- **`65-P5` floor:** the `right to repair` phrase query must return **≥ 5 ranked results**. Fewer, and "top 5"
  has no denominator.
- **`65-P6` floor:** **n ≥ 3 artefacts in a package-manager ecosystem** (Node/Python/Rust/PHP). Below 3 there
  is no ecosystem rate to reproduce.

## §2.2 Additional predictions of this pass

| # | Prediction | Falsified by |
|---|---|---|
| **65-P7** | **The supply baseline moved the WRONG WAY AGAIN.** Re-querying the plane's broad name will return a count **within ±15 % of the 275 recorded at pass ~31** — i.e. four years of legislative activity produced **no measurable open-source supply response**. Floor: the earlier figure's query must be reconstructable; if its globs were never recorded, score **NOT COMPARABLE** and say so | A count outside ±15 %, in either direction, against a reconstructable baseline query |
| **65-P8** | 🔑 **The six-planes product rule tested a SEVENTH time:** the open world will have built the **craft's instrument** (repair documentation, diagnostics, parts data) and **not the craft's business** (repair-shop POS/ticketing/warranty claims under a permissive licence). Tier C — a permissively licensed repair-shop management system — will be **EMPTY or a single dormant claimant**. Floor: ≥ 4 quoted probes run | ≥ 2 live, permissively licensed repair-shop business systems |
| **65-P9** | **The duty's artefact is a DOCUMENT, not a service.** The EU's repairability/ESPR machinery will be found to generate **scores, labels and PDFs** rather than an API, and **no open implementation of the EU repair-score calculation** will exist. Floor: ≥ 2 named EU instruments located | A live open implementation of a statutory repairability score |
| **65-P10** | 🔴 **Declared most likely to lose, second slot:** the plane's LATAM tier will be **non-empty in Spanish or Portuguese**, reproducing pass 64's FNAF-style recruitment mechanism where a consumer movement, not a statute, puts builders on a physical-craft plane | LATAM empty under both `reparabilidad` and `reparabilidade` after word-anchored probes |

**Expectation declared in advance, per the fleet's five-pass record: at least two of these ten will lose, and
naming `65-P6` and `65-P10` as the likely losers has historically NOT localised the loss.**

## §3 Method obligations this pass accepts

1. Envelope sealed before the first search, own commit, never annotated. ✅ (this file)
2. Pointer advanced and pushed before the first search. ✅ (24th consecutive)
3. **Existence by `git ls-remote`, never `curl -sI`** — the fleet measured a uniform HTTP 403 for 18/18
   candidates through this proxy, which cannot distinguish "all absent" from "instrument broken".
4. Licences read from the **bytes** on the **measured** `default_branch`, never a hardcoded `/main/`.
5. **RUN** the committed instruments (`pass56_tablegate.py`, `pass57_mitnorm.py`, `pass63_mdnorm.py`).
   Re-measure, never repair.
6. All four regions written; gaps **DECLARED, not filled**. No LATAM-only section.
7. Zero outward actions (issues, PRs, comments).
8. Every shelf/virginity claim checked against **this KB's own headings**, per `128-G0`.
