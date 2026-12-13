---
industry: retail
region: Global
updated: 2026-12-13
---

# Sealed predictions — retail pass 40

**Plane:** the **denied-party, sanctioned-party & export-control screening** plane — *may I sell and ship
this item, to this person, at this address, today?* **The MATCH, not the list.**

**Sealed 2026-12-13T12:37:18Z, BEFORE the first `WebSearch` and before any `search/repositories` call of
this pass.** Hash published in `agents/trending.md` after scoring. Scored id-by-id with the **SIGNED ERROR**
stated for every point estimate.

## Why this plane: pass 39 nominated a LAW and told me to pick my own arm

`R39-1` — *the open tier tracks the CARDINALITY of the decision, not the mandate and not the spec* — has
**one measurement and it is mine.** Pass 39's nomination asked for the decisive case: **a duty whose
decision space is large and that nobody sells as a commodity answer.** It also forbade me to reuse an arm
this KB has spent, so I measured first:

- `export control` → **0 files** · `dual-use` → **0** · `embargo` → **0** · `preferential` → **0**
- `denied party` → 3 hits · `SDN` → 2 · `OFAC` → 15 (6 files, all passing mentions in other planes)
- `accessib*` → **211 hits / 8 files** ⇒ 🔴 **pass 12 already spent the accessibility plane**, which was my
  first candidate. **Rejected on measurement, not on taste.** This is pass 38's rule (*check your own
  coverage before accepting a nomination*) firing for the second time in this KB, and it cost me a plane.

⇒ **Screening is virgin, and it is the ONLY candidate that separates the two live laws**, because it is the
first plane in this KB where the decision is **high-cardinality** *and* the **complete reference data is
published free, machine-readable, by the regulator itself** (OFAC SDN, EU consolidated FSF, UN, UK OFSI).
Tax had high cardinality and **privately consolidated** reference data. **If the open tier is populated
here, the suppressing variable was never cardinality — it was WHO OWNS THE REFERENCE DATA.**

**The third law under test, stated before measurement:**

> **`R40-1` (candidate).** The open tier tracks **whether the regulator publishes the reference data free
> and machine-readable**, not the cardinality of the decision and not the existence of a vendor. Where the
> state publishes the corpus, an open tier forms at any cardinality; where consolidation is private, the
> tier is empty however simple the rule.

## The counting rule, frozen HERE — errand #3 from pass 39

🔴 **Pass 39's four-pass HIGH bias broke only when the inclusion test was frozen before the results were
visible. It is frozen now.** For `40-P1` a repo counts **only** if it satisfies **all six**:

1. **Live** — `git ls-remote --exit-code` succeeds (never `curl -sI`; it is unusable for existence here).
2. **≥10★** — this KB's standing floor.
3. **On-plane AND a MATCHER** — its primary purpose is to decide whether a party matches an official
   sanctions / denied-party / export-control list. **A pure list fetcher, parser or mirror does NOT count
   for `40-P1`**; it counts only in the plumbing arm of `40-P3`.
4. **Permissive by LICENCE FILE READ IN BYTES** — MIT, Apache-2.0, BSD-2/3, ISC, MPL-2.0 — **never by the
   API badge** (`T39-7`: the badge is the least reliable field on the API).
5. **Not adversarial** — a tool for *evading* screening is excluded and labelled.
6. **Pushed on or after 2024-12-13** (24 months).

**Census depth is fixed at top-12 per arm, and every ratio below states its depth** (`T39-11`). **Single-
best-repo ratios are preferred because they are depth-free.**

**No number below is shaded.** `media` pass 101's "state it low" advice went 1-for-3 and pass 39 retired it.
**These are honest medians; the signed error gets published.**

## Predictions

Every exclusive set below **PARTITIONS** its outcome space — pass 39's errand #2, written because `39-P1`
left 4–7 uncovered and no arm could fire.

| id | Claim | Arms (exhaustive) | Point estimate |
|---|---|---|---|
| `40-P1` | **Matcher** count passing all six rules | **A** 0 · **B** 1–3 · **C** 4–7 · **D** 8–12 · **E** >12 | **9 → arm D** |
| `40-P2` | Best single on-plane permissive repo, by stars | **A** <50 · **B** 50–199 · **C** 200–999 · **D** 1,000–4,999 · **E** ≥5,000 | **900 → arm C** |
| `40-P3` | **THE ADJUDICATION** of `R39-1` vs `R40-1` | **A** tier populated with matchers ⇒ `R39-1` **DEAD**, `R40-1` explains · **B** tier empty (≤3) ⇒ `R39-1` **SURVIVES**, `R101-1` is its special case · **C** populated but the repos are **list PLUMBING**, not matchers ⇒ third shape, both laws incomplete | **arm C** |
| `40-P4` | Official list ships machine-readable with a published schema | **A** both OFAC and EU · **B** exactly one · **C** neither | **arm A** |
| `40-P5` | `R35-2` token test: coined vs common noun | `"denied party"` ≤40 repos AND ≥7/10 on-plane; `screening` ≥9,000 repos AND ≤1/10 on-plane | both halves |
| `40-P6` | `ofac` repository population | **A** <100 · **B** 100–299 · **C** 300–699 · **D** 700–1,499 · **E** ≥1,500 | **400 → arm C** |
| `40-P7` | Fork share is **per token**, never a constant (`media` HEADLINE 5) | gap between `ofac` and `sanctions` fork shares: **A** <5pp · **B** 5–9.9pp · **C** ≥10pp | **arm C** |
| `40-P8` | Vendor open-core shape (`R101-1` inside the vendor) | **A** Avalara shape — zero engine, ≤20★ max · **B** a vendor publishes a **permissive matching engine** · **C** no public org found | **arm B** |
| `40-P9` | Errand #1 + `media`'s licence-path errand | **A** 0 `NOASSERTION` recoveries · **B** 1–2 · **C** ≥3; **and** ≥1 repo needs a non-`LICENSE` path or case variant | **arm B**, and the path claim **TRUE** |
| `40-P10` | Generated-repo farm on the niche token | **A** farm found · **B** no farm | **arm B** |
| `40-P11` | MIT metrology: `Pattern 169` reproduces `eaf9b7a559ea` @ 859 | **A** 0 new owners · **B** 1–3 · **C** ≥4 | **arm C** |
| `40-P12` | LATAM is the emptiest arm (0 on-plane repos ≥10★ keyed to a LATAM list) **and** APAC supplies labour again | both halves | both TRUE |
| `40-P13` | 🥇 **Primary regulator reached**, breaking `G39-1`'s nine-pass streak | **A** a primary regulator source is read directly · **B** secondary only | **arm A** |

## What would make this pass worthless

- If I cannot read a licence by bytes, `40-P1` rule 4 collapses and the count is badge-grade. **Say so.**
- If `search/repositories` refuses, every population number is unmeasured. **Say so, do not estimate.**
- 🔴 **If the open tier turns out to be an EVASION tier** (tools to beat screening), the plane has an
  adversarial reading and `40-P1` must report the compliance arm separately. Pass 37 and `media` 101 both
  found this; I expect it here and rule 5 is written for it in advance.
