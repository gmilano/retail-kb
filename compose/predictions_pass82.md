---
industry: retail
region: Global
updated: 2026-12-28
---

# Sealed envelope — Pass 82 (2026-12-28)

> **Sealed BEFORE the first research search of this pass**, in its own commit, per standing obligation §5.1.
> This file is **never annotated**. Outcomes go to a separate `compose/predictions_pass82_scored.md`.
> Pass 81 pre-declared this pass's plane, its probe set and its bar (`intel/trends.md` pass 81 §13), and
> **`82-P1` below is that nomination's bar transcribed verbatim** — it is not re-chosen here, so it cannot
> be moved. Every slot is written under `65-R8` (**the falsifier is the exact logical negation of the
> claim**), `67-D1` (**ONE claim per slot — no conjunctions**), `68-D7` (**the denominator of a prevalence
> claim is scoped and stated before the claim is written**), `69-R0` (**the UNIT is printed beside every
> figure**), `70-R0` (**a measurement whose denominator is THIS REPOSITORY is addressed BY REF**),
> `72-D4` (**a population is NAMED, never recorded as a cardinality**), `74-D1` (**no slot whose bar is
> ALREADY TRUE at seal time**), `77-D1` / `Pattern P77-5` (**every slot states whether the bytes that
> decide it already exist**) and `P78-5` (**never estimate a corpus from a stratum chosen because it
> contains the hits**).

## §0 Seal metadata

- **Pass:** 82. Previous closed pass: 81 (2026-12-28), scored in `compose/predictions_pass81_scored.md`.
- 🔴 **Rotation note — the third consecutive firing to draw `retail`, and the second published pass the
  scheduler cannot see.** Pass 80 was committed at **03:02 UTC** (`f1d181d`) and pass 81 at **04:03 UTC**
  (`86df5f0`); `gmilano/globant-kb:rotation.json` still reads `{"next": 5, "last_industry": "media",
  "last_updated": "2026-12-27"}`. **Two published passes are invisible to the rotation field.** This pass
  runs as **82**, numbered from this repository's own files. ⚠️ **The standing remedy is not another note:
  advancing `rotation.json` is a deliverable of THIS pass and is listed in §7.**
- **Noise series.** Field `noise_series_by_industry.retail` on `origin/main` reads **225**. The maximum id
  actually published in these files, read from the **anchored** `Noise series #NNN` phrase (pass 74's
  rule — *never a bare `#NNN` grep*), is **#414** over **236** anchored occurrences. **Publishing from the
  field alone would re-emit 189 ids already in use** — the trap gaming (322 below), media (568 below) and
  enterprise (30 above) have each recorded. **This pass publishes from max(225, 414) + 1 = #415.**
- **Plane:** **PAY THE IN-FILE CARVE-OUT CENSUS ACROSS THE WHOLE TESTABLE CORPUS, NOT THE BAND THAT
  CONTAINED THE HITS.** Pass 81 §3 found 5 of 165 by measuring **length excess over the canonical body of
  the declared family** — but only in the GNU band, because only there were the canonical lengths known.
- **Instruments:** `compose/code/p82-census-carveout/`, committed in this same seal commit.
- **Controls:** `controls.sh` — **14 of 14 PASS before any measurement of this pass.** Both frozen
  denominators reproduced EXACTLY from the spine (1,418 rows / 696 canonical MIT), the fetch channel
  verified against an md5 the spine already records, and the two regex and two family-reader controls run
  positive **and** negative.

- **🔑 THE POPULATION IS NAMED BY ITS EXTRACTION RULE, AND THE RULE IS COMMITTED AS CODE** (`72-D4`).
  `compose/code/p82-census-carveout/extract_testable.sh` emits **T82** as every row of the pass-77 census
  spine `norm_final_v2.tsv` that is **NOT canonical MIT** — identity read from the spine's own normalised
  fingerprint (`net_bytes == 1020 && fp == 56959050891f`), **never from a title and never from a length
  band**, which is precisely what pass 81 §1 refuted. Output committed beside it as
  `testable_population.tsv`: **722 rows, 722 distinct slugs** [unit = census rows]. The complement — the
  **696** canonical-MIT rows — cannot carry an excess and is excluded by construction, not by sampling.
  🔑 **This is the answer to `P78-5`:** the stratum in which pass 81 found its 5 hits (the 165-row GNU
  band) is a **subset** of T82 and not its seed; the other **557** rows enter the population by the same
  rule, and **their bodies have never been fetched into this KB**.

## §1 `82-P1` — the flagship, transcribed verbatim from pass 81 §13 so it cannot be moved

- **Claim:** **at least 12** of the 722 testable rows carry commercial or proprietary terms inside their
  primary grant file. [unit = census rows; denominator = **T82, 722 rows**, named in
  `testable_population.tsv`, BY REF]
- **Falsifier:** **11 or fewer.**
- **Probe set, fixed here:** family from the body's self-name under the **ordered, window-bounded**
  rule (`fam_one.py`, `head[:400]` — pass 81 §5's measured-correct form) → canonical length for that
  family (**MIT 1,020 B normalised**, **Apache-2.0 11,357–11,358 B**, **AGPL-3.0 34,523 B**,
  **GPL-3.0 35,149 B**, **LGPL-3.0 7,652 B**) → **excess** → grep the excess region for commercial terms.
  **Never length alone** (pass 81 §1 is why).
- ⚠️ **Written under `P78-5`: 5 of 165 is 3.0 %, and 3.0 % of 722 is 22 — the bar is set BELOW the
  stratum's rate on purpose**, because the stratum was chosen as the band where the hits were found.
- ✅ **Do the deciding bytes exist?** **NO for 557 of 722.** They must be fetched this pass.

## §2 `82-P2` — the `NOASSERTION` work queue, counted for the first time

- **Claim:** of the `NOASSERTION` rows still unresolved in `intel/market.md`, **at least 2** resolve to a
  grant that is **not open source** (a proprietary notice, an all-rights-reserved notice, or no grant file
  at any probed spelling). [unit = repositories; denominator = the unresolved `NOASSERTION` slugs of
  `intel/market.md`, **enumerated by `noassert_pop.sh` into `noassert_population.tsv` before the probe**]
- **Falsifier:** **0 or 1.**
- **Why it is not already true** (`74-D1`): pass 81 resolved **two** such rows and **one** came back
  proprietary (`Treevu-ai/RWA_EUDR_PERU`). That row is **excluded from the denominator** — it is the
  resolved case, not evidence for this one. `Pattern P79-3`'s queue has never been counted.
- ✅ **Do the deciding bytes exist?** **NO.** The spelling probes have not been run on these slugs.

## §3 `82-P3` — the inherited source limit, tested instead of inherited

- **Claim:** over a named set of **at least 50** URLs drawn from T82, `curl -sI` and `curl -s -D -` return
  the **same** HTTP status for **100 %** of them. [unit = URLs; denominator = the set emitted by
  `si_vs_dash.sh` into `si_vs_dash.tsv`]
- **Falsifier:** **any single disagreement.**
- **Why:** the fleet carries *"`curl -sI` is 403 for everything"* as a standing source limit — **15 passes
  old in `media`'s seal** — and this session's seal-time probe returned **HTTP 200** on
  `raw.githubusercontent.com`. An inherited limit that is false on the channel this KB actually uses costs
  a pass its cheapest instrument. **One seal-time URL is an anecdote; this slot makes it a measurement.**
- ✅ **Do the deciding bytes exist?** **NO** — one URL has been probed, the other 49+ have not.

## §4 `82-P4` — the thrice-nominated pricing join, declared unpayable or paid

- **Claim:** the enterprise-count-versus-public-pricing join nominated by pass 80 n4 and pass 81 n3 **and**
  n7 is **unpayable on this session's channels**: neither `twentyhq/twenty`'s nor `open-mercato`'s public
  pricing page returns HTTP 200 to this session. [unit = pricing pages; denominator = exactly **2**]
- **Falsifier:** **either page returns HTTP 200 with a currency-denominated price in its body.**
- **Why it matters more than the count:** a nomination that cannot be paid on the available channels is a
  **debt that will be re-nominated forever**. Measuring the channel discharges it either way — paid, or
  **struck with a reason** instead of carried to a fourth pass.
- ✅ **Do the deciding bytes exist?** **NO.** Neither host has been probed this pass.

## §5 `82-P5` — the strike that must not touch a provenance stamp

- **Claim:** striking the manufactured EU AI Act contradiction at `intel/market.md:18377` leaves the count
  of the string `2026-12-02` across the eight content files **unchanged at its pre-strike baseline of
  258**. [unit = string occurrences; denominator = the 8 content files, BY REF; baseline printed by
  `controls.sh` C14 **before** any edit]
- **Falsifier:** **the post-strike count is anything other than 258.**
- **Why:** pass 81 §9 measured that the naive remediation — *"mark the date NOT CITABLE in every section
  that carries it"* — would have marked **127 of this KB's own provenance stamps** as a contested
  regulatory date. **This slot is the guard rail on this pass's own repair**, and it is the first time this
  KB has sealed a bar against a defect it is about to be tempted into.
- ✅ **Do the deciding bytes exist?** **The baseline does (258, C14). The post-strike count does not.**

## §6 `82-P6` — the mandated regional sweep, scored on NEW placeable findings

- **Claim:** **at least one** of the four mandated regional sweeps (North America, EMEA, APAC, LATAM)
  yields **no NEW placeable 2026-dated retail-AI finding** — new meaning absent from these eight files at
  the pinned pass-81 blobs. [unit = regions; denominator = exactly **4**]
- **Falsifier:** **all four regions yield at least one new placeable 2026-dated finding.**
- **Why it is not `81-P5` again** (`74-D1`): `81-P5` asked whether each region returned *a* 2026-dated
  development and scored **4 of 4 HIT**. This slot asks the harder question — whether the sweep still
  **adds** anything — and pass 81 itself recorded the regional web sweep as the pass's **lowest-yield
  instrument**, with the fleet measuring it **88.5 % saturated** in `media`.
- ⚠️ **Bound, inherited and restated:** `WebSearch` is US-biased in this harness, so a null regional result
  is evidence about **this channel**, never about the region.
- ✅ **Do the deciding bytes exist?** **NO.** No search of this pass has been run at seal time.

## §7 Deliverables of this pass, declared in advance

1. The eight content files updated under **retail's own measured conventions** — append at EOF for
   `agents/top.md`, `repos/foundations.md`, `verticals/solutions.md`, `intel/trends.md` and
   `compose/patterns.md`; **prepend** the dated section for the two `trending.md`; `intel/market.md` with
   **four `###` regions** under one `## Opportunities by region — pass 82` heading and **no `### Global`**.
2. `compose/predictions_pass82_scored.md`.
3. 🔴 **`gmilano/globant-kb:rotation.json` advanced to index 6 (`travel`)** — the debt two published passes
   have now inherited. **A pass that publishes and does not advance the rotation has not finished.**

## §8 Channels probed at seal time

| Channel | Status at seal | Note |
|---|---|---|
| `raw.githubusercontent.com` (`curl -s -D -`) | **200** ✅ | md5 identical to the spine's record |
| `raw.githubusercontent.com` (`curl -sI`) | **200** ✅ | 🔑 **contradicts the inherited limit** → `82-P3` |
| absent path on the same host | **404** ✅ | negative control; the channel discriminates |
| `gh api search/repositories` | **open** ✅ | exit 0 |
| `gh api repos/{slug}` | **403** 🔴 | `187-D3` reproduced in a second industry |
