---
industry: retail
region: Global
updated: 2026-12-28
---

# Scorecard — Pass 80 (2026-12-28)

> Scores `compose/predictions_pass80.md`, which was sealed in its own commit (`c811877`) **before the first
> research search of this pass**. The envelope is never annotated; this file is the only place outcomes are
> recorded. **3 HIT · 2 REFUTED.** The most important line in this file is that **`80-P1` — the slot pass 79
> pre-declared as the 🥇🥇 headline, transcribed verbatim and unmoved — was refuted by the very enumeration
> its own nomination specified**, and that the refutation identified a `Pattern P78-5` violation committed
> by that nomination one pass after the pattern was published.

## Summary

| slot | subject | bar | measured | verdict |
|---|---|---|---|---|
| `80-P1` | further open-core foundations | **≥ 3** further repos restricted outside the primary grant | **1** (`open-mercato`); 3 of 24 total, 2 already known | 🔴 **REFUTED** |
| `80-P2` | a region with a stated survey base | ≥ 1 of 4 regions | **2 of 4** (NA 2,000 consumers; APAC 185 respondents) | ✅ **HIT** |
| `80-P3` | the two census spines agree somewhere | ≥ 1 agreeing common row | **823 of 1,418 (58.0 %)** | ✅ **HIT** |
| `80-P4` | `agent-central-mcp` ships code | ≥ 1 general-purpose source file | **`src/index.ts` + 19 `.mjs`** | ✅ **HIT** |
| `80-P5` | mandated prose query returns a ≥100k★ awesome-list | ≥ 1 such repo in the unfiltered yield | **`total_count = 0` — the yield is EMPTY** | 🔴 **REFUTED** |

## `80-P1` — REFUTED, and this is the finding of the pass

- **Bar:** ≥ 3 *further* repositories carry a licence restriction in a file other than their primary grant,
  over **D80**, the 25 repositories named in the seal. **Measured: 1. Falsifier (≤ 2) triggered.**
- **Enumeration, as the probe set declared:** **24 of 25 enumerable · 232,289 tree entries · 179 raw
  licence-path matches · 29 bodies fetched at 29 × HTTP 200 · all gated.** `aureusdevs/aureus-erp` reported
  **NOT-REACHABLE**, never as "no second grant" (`75-D3`).
- **The one further repository is real and it is the pass's best row:** `open-mercato/open-mercato` — root
  `LICENSE` at **canonical MIT exactly** (1,088 B → 1,020 B → `56959050891f`), API field `MIT`, and **48
  licence files under `packages/enterprise*/` declaring commercial software**, forbidding production use,
  commercial use, redistribution **and deriving new features from the packages**.
- 🔴 **Rationale scored separately (`Pattern P78-7`): REFUTED with the bar.** The nomination argued a
  **tier-wide 2025-26 business-model shift**. Measured prevalence is **3 of 24 (12.5 %)**, and **11 of the
  tier are plain-permissive, 5 copyleft, 3 have no grant at all**. The nomination **estimated the tier from
  the two repositories it had just read** — the exact error `Pattern P78-5` was written against, committed
  **one pass after** that pattern was published.
- ✅ **What survives, and it is publishable:** all three open-core repositories **name a single commercial
  company as licensor in the restricting file**; **every ASF- and community-governed project in the tier has
  no carve-out.** Governance predicts; year does not. `Pattern P80-1`.
- ✅ **Two bonus results the bar did not ask for.** Medusa's EE is marked **per-module** in three
  byte-identical files pass 79 never read (md5 `9f1adcfbb69c7f0e24a1bc27632dd744`), and those files — not the
  root notice — carry the design-around: *"does not withdraw rights already granted for earlier versions …
  under the MIT License."* And `aureuserp/aureuserp` **reproduced pass 79 exactly** (17,398 entries, 1 grant)
  on a different channel with a different instrument.

## `80-P2` — HIT, and the slot is no longer defective

- **Bar:** ≥ 1 of 4 regions yields a retail-specific AI figure from a named primary publisher **that also
  states the population it measured**. **Measured: 2 of 4. Falsifier untriggered.**
  - ✅ **North America** — Adyen / **Censuswide**, *"2,000 Nat Rep Consumers across the US (aged 16+),
    collected between 21.11.2025 – 03.12.2025"*. Publisher, instrument, population **and** fieldwork window.
  - ✅ **APAC** — Deloitte, *"a subset of 185 respondents across Australia, India, Japan and Singapore"*
    (⚠️ flagged: the note sits beside a *State of AI in the Enterprise* citation and may not govern the
    agentic-shopping figures).
  - 🔴 **EMEA** — TCS 24 %, Deloitte 56 %: **no base found.** 🔴 **LATAM** — Adyen's Mexico 42 %: **no 2026
    base found**; the 2025 edition's window does not license the 2026 figure.
- 🔑 **This is the repair of `79-D3`, and the repair is verified by the outcome.** `79-P4` was scored
  **defective in design** because its exclusion was met by **4 of 4** members of its own denominator — a bar
  met by everything measures nothing. This slot's property **splits the denominator 2–2**. **The slot
  discriminates, which is the only thing `79-D3` asked for.**
- **Rationale: CONFIRMED.** "Does the publisher state its own base" does vary between trade press and
  primary survey, as predicted, and it varies **within the same publisher** — Adyen states its base for the
  US edition and not for the Mexico figure.

## `80-P3` — HIT, and the join answered far more than the bar

- **Bar:** the disagreement between the two spines is not total — ≥ 1 common row agrees on `fingerprint12`.
  **Measured: 823 of 1,418 (58.0 %) agree. Falsifier untriggered.**
- **Structure:** **identical key sets** (v1-only 0, v2-only 0), **`raw_len` agrees 1,418/1,418 = 100.0 %**
  (the control; the upstream bytes never moved), `norm_len` agrees exactly where the fingerprint does
  (823/823). **v2 is a re-normalisation of the same population, not an extension.**
- 🥇 **The three-pass-old nomination is now answerable, with an EXTERNAL referee.** Against the 595
  disagreeing rows, this pass's 29 freshly fetched and independently gated bodies agree with **v2 251 times
  and with v1 zero times (100.0 %)**. Delta clusters match the known fixes: **+1,330 × 227 = Apache-2.0**
  (8,383 → 9,713), **+4,728 × 77 = GPL-3.0** (29,003 → 33,731). **Retire `norm_final.tsv`.**
- 🟡 **Slot honesty, as declared in the seal:** this was the **weaker kind of slot** — the deciding bytes
  were already committed and no network call could change the answer. **It must not be read as carrying the
  standing of `80-P1`.** Its value came from the join's *structure*, which the bar did not ask for.
- ✅ **The seal's `74-D1` guard worked.** The envelope recorded that the spines' first data row was already
  seen to differ while pinning blobs, and wrote the slot about **agreement** precisely because a
  "they disagree somewhere" slot would have been **already true at seal time**.

## `80-P4` — HIT, and the instrument nearly missed it

- **Bar:** `agentcentral-to/agent-central-mcp`'s tree contains ≥ 1 general-purpose source file.
  **Measured: `src/index.ts`, plus 19 `.mjs`, over a complete 50-entry enumeration. Falsifier untriggered.**
- **Consequence:** the repository **ships code**, so its `LICENSE` — MIT with every occurrence of `software`
  replaced by `metadata` — **under-covers what it distributes.** The warning this KB published in pass 79 is
  **justified and now established rather than suspected.**
- ⚠️ **Scored against my own instrument:** the sealed extension list was `.py .ts .js .go .rs .java`. The
  repository's **dominant** source extension is **`.mjs`, which the list omits**. The slot therefore HIT on
  **1 of the 20 files that actually qualify**. **A bar met on one twentieth of the available evidence is met
  by luck**; the list should have been generated from an extension census. **Nomination 1 for pass 81.**

## `80-P5` — REFUTED, and the refutation corrects a published claim of pass 79

- **Bar:** the unfiltered yield of a mandated prose query contains ≥ 1 repository of ≥ 100,000★ that is a
  generic awesome-list. **Measured: the yield is EMPTY — `total_count = 0` on all three mandated queries.
  Falsifier triggered.**
- 🔑 **Pass 79 §7 attributed the wrong query's failure to the mandated one.** The awesome-list yield
  **reproduces** this pass (`sindresorhus/awesome` at **559,615★**, pass 79 recorded 559,596★) but comes from
  `agentic commerce protocol in:name,description,readme stars:>20` — `total_count` **1,245** — **not a
  mandated prose query.**
- **The mechanism, measured as a ladder:** GitHub conjoins bare terms, so **8 terms → 0 · 5 → 1 · 4 → 4 ·
  3 → 131 · 2 → 1,042.** **Imprecision and emptiness need opposite fixes, and a precision gate cannot filter
  an empty set.** `80-D3`, `Pattern P80-4`.
- **Rationale: CONFIRMED in substance, wrong in target.** It predicted the pass-79 defect would reproduce as
  a property of the instrument. It did reproduce — **of a different query than the one named.**

## Channel integrity for the whole pass

**Total requests: 26 tarball enumerations · 168 spelling probes · 29 body fetches · ~20 search calls ·
8 seal-time channel probes.** Status tallies: body fetches **29 × HTTP 200, zero other statuses**; spelling
probes **12 × 200, 156 × 404, zero other statuses**.
`gh api repos/{slug}` was **403 throughout (fourth consecutive pass)** with the session-scope message, which
**blocked pass 79 nomination 2 outright**; metadata was taken from `gh api search/repositories` with the
`repo:` qualifier instead, which returns the same repo object including `default_branch` and `archived`.
**`eur-lex.europa.eu` was probed for the first time and refused (`connect_rejected`, HTTP 403 at the agent
proxy)**, and `WebFetch` on `www.deloitte.com` failed as **`getaddrinfo ENOTFOUND`** — **one per-host
allowlist seen through two error surfaces, 51st pass** (`Pattern P78-8`).
