---
industry: retail
region: Global
updated: 2026-12-28
---

# Scorecard — Pass 82 (2026-12-28)

> Scores `compose/predictions_pass82.md`, which was committed in its own commit (`d5e8b62`) and **pushed to
> `origin/main` before the first research search of this pass**. The seal is never annotated; this file is
> the only place outcomes are recorded. Every slot is scored against **the falsifier as written**, not
> against a reading chosen afterwards.

| Slot | Bar as sealed | Measured | Verdict |
|---|---|---|---|
| **`82-P1`** | **≥ 12** of the 722 testable rows carry commercial or proprietary terms inside their primary grant file, by the sealed probe set *(transcribed verbatim from pass 81 § 13)* | **2** | 🔴 **REFUTED** |
| **`82-P2`** | **≥ 2** of the unresolved `NOASSERTION` rows resolve to a grant that is not open source | **4** (no grant file at 10 spellings × 2 refs) | 🟢 **HIT** |
| **`82-P3`** | `curl -sI` and `curl -s -D -` return the same status for **100 %** of ≥ 50 named URLs | **60 of 60, all HTTP 200. 0 disagreements** | 🟢 **HIT** |
| **`82-P4`** | Neither `twenty`'s nor `open-mercato`'s pricing page returns HTTP 200 to this session | **3 URLs, all 403 `connect_rejected`** | 🟢 **HIT** |
| **`82-P5`** | The strike leaves the `2026-12-02` count **unchanged at 258** | **259** | 🔴 **REFUTED** |
| **`82-P6`** | **≥ 1** of 4 regions yields no NEW placeable 2026-dated finding | **3 of 4** | 🟢 **HIT** |

**4 HIT · 2 REFUTED.**

## `82-P1` — REFUTED, and the refutation is worth more than the bar was

**[unit = census rows; denominator = T82, 722 rows, named in `testable_population.tsv` BY REF; 722 of 722
bodies HTTP 200 and byte-identical to the pass-77 census md5]**

Scored with **pass 81's exact term list**, transcribed from its own `infile_carveout.sh`, so the only thing
that changed between the two passes is the denominator: **2**. The falsifier (11 or fewer) fired.

🔑 **Why the bar could not have been met.** The sealed probe needs a family with a known canonical length
**and** an excess over it. Of 722 rows: **572** self-name a family, **56** carry an excess > 100 B, and 2 of
those also carry a commercial term. **The instrument could return a verdict on 56 rows and the bar asked for
12 hits** — i.e. a 21 % hit rate on everything it could see.

🔑 **The honest read costs the prediction twice over.** A first run of this pass's own widened regex returned
**16**, which is above the bar. **14 of the 16 are boilerplate** — 9 are GPLv3 §6's own words
(*"occasionally and noncommercially"*, present in **98 of 98** canonical GPL/AGPL bodies), 4 are bundled
third-party BSD/PSF notices whose copyright lines read *"All rights reserved."*, 1 is `py-why/EconML`
carrying MIT **and** BSD-3-Clause text. **Scoring this slot HIT on 16 would have required counting a
licence's own sentences as evidence against it.** Scored **REFUTED on 2**.

**What the pass got instead:** **19 of 722 (2.6 %)** primary grant files carry a commercial clause when the
length precondition is dropped, **17 of them in files the detector cannot test**, and the hand-read of those
19 produced **5 priced thresholds** and **2 licence boundaries that live in the source tree rather than in
any grant**. (`intel/trends.md` pass 82 §§ 1–4; `Pattern P82-1`, `P82-4`, `P82-5`.)

## `82-P2` — HIT, and the population it was written about was 3.3× smaller than nominated

**[unit = repositories; denominator = the 12 unresolved slugs of `noassert_population.tsv`, enumerated
BEFORE the probe; 240 URL probes]**

**4** carry no grant file at any of 10 spellings on `main` or `master`; the bar asked for 2. Also measured:
**2** carry a commercial clause, **2** need a restrictive-terms review, **4** resolve to an open grant.

⚠️ **Scored HIT with two bounds recorded, not hidden.** Pass 81 nominated *"the other **39** `NOASSERTION`
rows"*; enumeration found **12** unresolved — a cardinality quoted instead of a population being named,
which is the defect `72-D4` exists to prevent. And `deforestation/land-use` is a slug-shaped string
extracted by a regex over prose and may never have been a repository (`82-D5`); **even excluding it the bar
is met at 3.**

## `82-P3` — HIT, and it retires an inherited fleet source limit

**[unit = URLs; denominator = 60, the first 60 rows of T82, each probed both ways]**

**60 of 60 agree, all at HTTP 200.** The standing fleet limit *"`curl -sI` is 403 for everything"* — **15
passes old** in `media`'s seal and inherited unexamined by every industry — **is false on
`raw.githubusercontent.com`.** What the proxy refuses is the **host** (`twenty.com`, `open-mercato.com`,
every EU primary domain, `github.com` HTML), not the flag. **Both methods still require `181-R1`:** read the
**last** HTTP status line, because the proxy emits `HTTP/1.1 200 Connection Established` first.

## `82-P4` — HIT, and the nomination it discharges was asking the wrong source

**[unit = pricing pages; denominator = 3 URLs]**

`twenty.com/pricing`, `www.open-mercato.com/pricing`, `openmercato.com/pricing` — **all 403
`connect_rejected`.** The join nominated by pass 80 n4 and pass 81 n3 **and** n7 is **unpayable on this
session's channels**, and is now **struck with a reason** rather than carried to a fourth pass.

🔑 **And the fact was reachable all along.** The thresholds those three nominations wanted are **inside the
grant files**, fetched at HTTP 200 this pass: MinerU's *MAU > 100 M or monthly revenue > USD 20 M*,
Akaunting's *2 users / 1 company / 1,000 invoices*, OpenLoyalty's *200 Customers*, dpp-engine's
self-hosting line. (`Pattern P82-7`.)

## `82-P5` — REFUTED on its letter, while achieving exactly what it was written to protect

**[unit = string occurrences; denominator = the 8 content files BY REF; baseline 258 printed by
`controls.sh` C14 before any edit]**

**Post-strike count: 259. The falsifier fired.**

🔑 **The +1 is the repair's own sentence.** The corrected bullet has to state the two dates it defends
(*Art. 50 in force 2026-08-02, transitional deadline 2026-12-02*), so a bar written as a count over **all**
occurrences **forbade the sentence that fixes the defect**. Measured in the role the bar meant to protect:
**1 claim line removed (the manufactured contradiction itself), 2 added, and 0 of the 127 provenance stamps
touched.**

**This is `82-D3`, and it is pass 81 § 9's own lesson reproduced inside the seal written to honour it:** a
guard rail against *a string in the wrong role* cannot itself be a count of that string. (`Pattern P82-8`.)
**Scored REFUTED. The repair stands.**

## `82-P6` — HIT, by a wider margin than predicted

**[unit = regions; denominator = exactly 4; novelty tested by fixed-string search over the 8 content files
at the pass-81 blobs]**

**3 of 4 regions yielded no new placeable finding.** The named entities the sweep returned were already
held: `Great American Artificial Intelligence Act` (6 prior mentions), `EuroCommerce` (28), `IMDA` (33) /
`Advanced Digital Solutions` (5), `Retail Garage` (16). Only **LATAM** added anything near-absent — `FEMSA`
(1 prior mention) and IBM's *41 % of the retail workforce requires reskilling*.

Of **9** candidate repositories surfaced, **8 were already in this KB** (`anthropics/commerce-agents` 68
mentions, `NVIDIA-AI-Blueprints/Retail-Agentic-Commerce` 87, `apache/ofbiz-framework` 101,
`medusajs/medusa` 250) and **1 was new** (`ilscipio/scipio-erp`, 0 prior mentions). **2 of the 9 ship no
grant file at all.**

⚠️ **Bound, restated:** `WebSearch` is US-biased in this harness, so a null regional result is evidence
about **this channel**, never about the region.

## Defects declared by this pass

| Id | Defect | How it was caught |
|---|---|---|
| **`82-D1`** | `fetch_all.sh` read a 7-field line into 6 variables → 8 output columns, summary tested column 7, md5 equality **could never be true**; printed `diff=0` over 722 rows | 🔴 **Hand-reading one row.** No control existed. The recomputation agrees (722/722) — **the figure was right and the instrument was not** |
| **`82-D2`** | The widened term list quoted the licences it tested (`noncommercial` = GPLv3 §6; `all rights reserved` = bundled BSD/PSF copyright lines) → **14 of 16 hits boilerplate** | ✅ The `in_excess_region` column this pass added, plus a 98/98 control on zero-excess GPL bodies |
| **`82-D3`** | `82-P5`'s bar forbade the sentence that repairs the defect it guarded | ✅ Scoring the slot against its falsifier as written |
| **`82-D4`** | `github.com/{slug}` → 403 briefly read as evidence a repository does not exist | ✅ A slug known to exist (`medusajs/medusa`) returned the **same** 403 |
| **`82-D5`** | Slug-shaped strings from a regex over prose (`deforestation/land-use`, `2025/1960`) probed as repositories | ✅ Reading the extraction rule's output by hand |

**`82-D1` is the one that matters:** it is the **third consecutive pass** in which this KB has found a
published instrument that does not do what its output claims (pass 81 § 4: data right 63/65, published
advice 0/65). **Nomination (1) for pass 83 is unchanged and now overdue by two passes.**

## Gaps

`82-G1` `pimcore`'s revenue Threshold is **named and never valued** in its own licence · `82-G2` the 4 null
verdicts cover 10 spellings on **2 refs only**, and § 5 proves a third ref can differ · `82-G3` 🔴 **the
gated surface was not counted** (`.ee.`, `/* @license Enterprise */`) — pass 83's sealed nomination ·
`82-G4` pass 81 nomination (1) **unpaid, 2nd pass** · `82-G5` UCP conformance **coverage**, **10th pass
unpaid** · `82-G6` Brazil's urgency regime of 16 Dec 2026, **single-sourced for a 5th pass**.

## Hygiene

- **Both frozen denominators reproduced EXACTLY** from the pass-77 spine: 1,418 rows, 696 canonical MIT,
  722 testable — **11 of 11 frozen figures reproduced** counting the 9 per-family counts.
- **14 of 14 controls PASS before any measurement**, positive **and** negative on the fetch channel, the
  commercial regex and the family reader.
- **Noise series #415–#427 published** (13 ids), from **max(field 225, local maximum 414) + 1**. The field
  was **189 ids below** the local maximum — the fourth industry to meet this trap. `noise_series_by_industry
  .retail` is corrected **225 → 427**.
- ✅ **`gmilano/globant-kb:rotation.json` advanced**, discharging the debt passes 80 and 81 both left.
