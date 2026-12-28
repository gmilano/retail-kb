---
industry: retail
region: Global
updated: 2026-12-28
---

# Scorecard — Pass 85 (2026-12-28)

> Scores `compose/predictions_pass85.md`, which was committed in its own commit (`ef68717`) and **pushed
> to `origin/main` before the first research search of this pass** — verified: `git ls-remote origin main`
> returned `ef687174880cc4bf7ac9866866a2d77069ec95ba`, equal to local `HEAD`, before any search ran. The
> seal is never annotated; this file is the only place outcomes are recorded, and it is committed
> **separately, after** the measurements.
>
> **Every slot is scored against the falsifier as written, not against a reading chosen afterwards.**
> `85-P2` is scored REFUTED on the bar **as sealed** even though a corrected instrument produced the
> pass's most valuable licence finding; the correction is reported as a correction, not as the slot.

| Slot | Bar as sealed | Measured | Verdict |
|---|---|---|---|
| **`85-P1` A** | **≥ 1** published slug carries a `.gitmodules` | **35** of 1,146 | 🟢 **HIT** at 35× |
| **`85-P1` B** | of slugs returning a decision, **≤ 10 %** carry one | **35/1,146 = 3.054 %**; **0 excluded** | 🟢 **HIT** |
| **`85-P2`** | **≥ 2** of the 5 `?`-rows resolve to a named family at one of **15** spellings | **0 of 5** as sealed; **1 of 5** at 26 | 🔴 **REFUTED** |
| **`85-P3`** | `ls-remote` names a 40-hex sha for carbon **and** it has **0** prior occurrences | `ea277c54d578e3dcba7bb2ac71477e7f8708474f`; **0** occurrences | 🟢 **HIT** (both clauses) |
| **`85-P4`** | `rotation.json` on `origin/<branch>` reads `last_industry: retail` **and** is ≥ 1 ahead of `origin/main` | reads **`retail`**; **1 ahead, 0 behind** | 🟢 **HIT** (both clauses) |
| **`85-P5`** | **all 4 of 4** regions yield no new 2026-dated placeable finding | **1 of 4** (EMEA only) | 🔴 **REFUTED** |
| **`85-P6`** | **≥ 23 of 25** sampled MIT/Apache cells carry all 6 canonical clauses | **24 of 25** | 🟢 **HIT** |

**4 HIT · 2 REFUTED.** **Both refutations produced more than their bars would have** — the seventh and
eighth consecutive refutations in this KB to do so.

## `85-P1` — HIT on both clauses, and clause B was the one that could lose

**[unit = repositories; denominator = the 1,146 distinct slugs of `agents/top.md` ∪
`verticals/solutions.md`, frozen at seal time in `published_slugs.txt`. Raw: `gitmodules.tsv`]**

| | |
|---|---|
| Probed | **1,146** |
| HTTP 200 | **35** |
| HTTP 404 | **1,111** |
| Any other status | **0** — **every slug returned a decision; the exclusion count is zero** |
| Carrier rate | **3.054 %** |
| Bearers (≥ 1 stanza) | **29** |
| Submodules declared | **133** |

**All four declared controls passed, in the same command as the probe:** positive
(`A28-2001/larkhaven-agent-go-live-gate` → 200, 101 B, 1 stanza, path `tau2`); negative (impossible slug
→ 404); denominator assertion (1,146 lines, **1,146** well-formed); channel liveness (`HTTP/2 200`).

🔑 **The seal said clause A could barely lose over 1,146 slugs and sealed it verbatim anyway, because the
nomination's words were the contract.** The slot's value is **entirely in clause B**, which was written
this pass against **no prior figure on any corpus** — had the rate exceeded 10 %, every path count in 85
passes would have been an undercount of unknown size. **It is 3 %: the debt is real, bounded and
enumerable**, which is what makes nomination (1) for pass 86 payable rather than open-ended.

**`84-G2` closes. `85-G1` opens in its place:** `.gitmodules` records a **URL, not a licence**, and **not
one of the 133 submodule grants has been read.**

## `85-P2` — REFUTED as sealed, and the refutation is worth more than the bar

**[unit = repositories; denominator = the 5 slugs published with a bare `?` licence cell, frozen at seal
time in `qmark_rows.txt`. Raw: `qmark_reread.tsv` (sealed list), `qmark_reread_corrected.tsv` (26 spellings)]**

At the **15 spellings as sealed**: **0 of 5** — `NONE_AT_15_SPELLINGS` for all five. The bar was ≥ 2.
🔴 **REFUTED.** At a corrected 26 spellings: **1 of 5**, still under the bar. **The slot fails on both
readings and is scored on the sealed one.**

🥇 **What the correction found:** `woocommerce/woocommerce` ships **`license.txt`** — lowercase —
**19,288 B, `GNU GENERAL PUBLIC LICENSE, Version 2, June 1991`**. **One of the largest retail commerce
platforms in the world sat in this KB's tables with `?`, and the answer is copyleft at the storefront
layer.** The other four carry **no grant at any of 26 spellings**.

🔑 **The honest second reading, which costs this KB something:** `?` understated one row and was **too
generous for four**. *"Unknown"* reads as *"probably fine"*; **no grant at 26 spellings is unlicensed**,
and those four cannot be built on at all. `85-G2` is opened for that.

🔴 **The slot was saved by its own pre-registration.** The seal said, in writing: *"This slot can embarrass
this pass … whether the 15-spelling sweep catches it is not decided by knowing the answer from memory."*
**When the sweep returned nil on WooCommerce, that sentence is what made the result legible as "the
instrument is broken" within one command** — instead of being published as *"WooCommerce is unlicensed"*,
which is what a pass without the pre-registration would have written, on the most recognisable row in the
file. => `Pattern P85-8`.

## `85-P3` — HIT on both clauses, and the fallback chain was measured rather than assumed

**[unit = one ref of one repository]**

| Channel, in the order the seal declared | Result |
|---|---|
| `gh api repos/crbnos/carbon` | **HTTP 403** — *"sessions are bound to their configured repositories"*. **Expected, and tried first on purpose so the expectation was measured.** Now confirmed on a **fourth** industry |
| `git ls-remote https://github.com/crbnos/carbon HEAD` | **`ea277c54d578e3dcba7bb2ac71477e7f8708474f`** |
| Control: `git ls-remote … medusajs/medusa HEAD` | `1405d3df4ba82d04732b9192aeda8a1492996e1b` — channel answers |

Clause 2: **0 prior occurrences** of that sha across all eight content files (`grep -c` printed `0` on
each of the eight, individually).

🔑 **This is the first identifier of any kind this KB has ever attached to carbon.** It has published
**672, 88, 760, 738, 26 and 13,874** about that platform's Enterprise surface across three passes, and
pass 84 proved the platform issues **zero tags** against a control of 14,949 / 748 / 364 / 299. **Every one
of those figures described a branch that moves without any version number changing.** A client legal
review can now name the tree it approved.

## `85-P4` — HIT on both clauses, and a stale ref nearly scored it wrong

**[unit = one field of one file, BY REF, from re-read bytes]**

`git show origin/claude/ecstatic-mccarthy-zt0t61:rotation.json` → **`last_industry: retail`**, `next: 6`.
`git rev-list --left-right --count origin/main...origin/<branch>` → **0 behind, 1 ahead.**

🔴 **`85-D3`: the first measurement reported `ahead=5`.** The fetch that preceded it was malformed
(`git fetch origin <branch> origin main` — `origin` parsed as a second refspec, `fatal: couldn't find
remote ref origin`), so `origin/main` was **stale** and the comparison ran against an old base. **The
re-measurement after a clean fetch of each ref separately gives 1.** Both readings satisfy the clause
`≥ 1`, so the verdict does not change — **but the published number would have been wrong by 5×, and the
seal's own words are what caught it**: *"measured with `git fetch` after the push, from re-read bytes."*
**A `fatal:` on a fetch does not stop the next command from printing a confident number off a stale ref.**

🔑 The corrected form of this bar, inherited from `predictions_pass83_scored.md` via pass 84, **has now
HIT twice running.** `Pattern P83-6` holds: *never seal a bar whose success condition lies outside your
write scope*, and **a correction written into a scorecard does reach the next pass** — twice.

## `85-P5` — REFUTED, and the metric behind four passes of false confidence does not survive it

**[unit = regions; denominator = the 4 mandated regions over **42** tokens, each tested for prior
occurrence across all eight content files. Raw: `novelty85.tsv`, `novelty85b.tsv`]**

The bar, raised for a fourth consecutive pass, was **4 of 4 nil**. Measured: **1 of 4.**
🔴 **REFUTED** — and not narrowly.

| Region | Verdict | New, placed, 2026-dated |
|---|---|---|
| North America | 🆕 **productive** | `$12.85 bn` of `$13.94 bn` incremental retail media (eMarketer) — both numerals 0 prior occurrences |
| EMEA | 🔴 **NIL** | every token already held: `2 August 2026` (33×), `only 24 %` (4×), `56 % of European consumers` (1×) |
| APAC | 🆕 **productive** | `59 %` open to buying through AI (KPMG) against `38 %` already using (held 5×) |
| LATAM | 🆕 **productive** | `38 %` implemented GenAI / `only 23 %` measurable value; Mexico `42 %` up from `15 %` |

🥇 **The finding that outlives the slot: 93.8 % and 71.4 % were never comparable, and four passes treated
them as if they were.**

| Pass | Bar | Nil | Tokens | Saturation |
|---|---|---|---|---|
| 84 | 3 | 3 of 4 | **32** | 93.8 % |
| **85** | **4** | **1 of 4** | **42** | **71.4 %** |

**Saturation is measured over a token set the measuring pass chooses for itself.** Probe tokens you expect
to hold and it rises; probe more widely and it falls. **"The regional channel is saturated" was an
artefact of the sampling.** => `Pattern P85-6`, and nomination (4) for pass 86 is to draw the token set by
a rule fixed before the search.

🔑 **Raising the bar every pass is what exposed this, by finally making a slot that could lose.** Three
passes of `3 of 4` against bars of 1, 2 and 3 all scored HIT and all concealed the same error. **A bar
that cannot lose is not a bar.**

⚪ **One token was deliberately not counted.** `APEC` returned **0 occurrences** and would have been a
fourth "new" finding. It names a **forum**, it was lifted from a **document URL slug** rather than from a
figure, and **an acronym names an entity and places nothing.** Counting it would have turned APAC's real
finding into a padded one. **Recorded as excluded, with the reason** — as pass 84 did with a named
individual in LATAM.

## `85-P6` — HIT, and the instrument choice is the reason

**[unit = repositories; denominator = the first 25 of the 96 published MIT/Apache-2.0 cells, in `sort -u`
order, answering HTTP 200 on a grant file. Raw: `clauses85.tsv`]**

**24 of 25** carry all six canonical clauses, against a bar of **≥ 23**. Twelve MIT bodies
(1,056–2,018 B) and twelve Apache-2.0 (11,309–11,376 B) read clean, including `Shopify/ucp-cli`,
`NVIDIA-AI-Blueprints/Retail-Agentic-Commerce`, `Sylius/Sylius` and `GreaterWMS/GreaterWMS`.

🟢 **This KB's own licence cells are sound** — a result worth having, since 85 passes of recommendations
rest on them.

🥇 **The single failure is the pass's headline.** `Canner/WrenAI`'s 2,214 B `LICENSE` returned
`UNKNOWN_TITLE:WrenAI License Overview` — **the only sampled slug whose title block names no licence at
all** — because it is a **path → licence map**, not a grant: `docs/**` is **CC BY 4.0**, an **AGPL-3.0
text (34,583 B) ships in the tree today**, the **package manifest is declared authoritative over the
licence file itself**, and the **trademarks are carved out**. All three sibling texts were fetched and
verified genuine.

🔑 **A length test could not have found it.** Pass 84 retired byte length for the fourth time and said so;
**this pass ran no length test and spent the probe on the title block**, and that design choice is the
whole reason the anomaly surfaced. **The retirement of a method paid for the finding that replaced it.**

---

## Defects, and which were printed by a control

| id | Defect | Printed by |
|---|---|---|
| **`85-D1`** | the sealed **15-spelling** grant-file list **omits `license.txt`** (lowercase) on a **case-sensitive** channel — 8 spellings 404 where it returns 200 and 19,288 B. **This KB's own prose names that string 126 times** | 🔴 **the data** — via `85-P2`'s nil on WooCommerce, which the seal had pre-registered as the embarrassment |
| **`85-D2`** | a **GPL-2.0 body classified LGPL**, because GPL-2.0's own text names the Lesser GPL twice (preamble + "How to Apply These Terms") | 🔴 **the data** — the family cell read `LGPL` for a file whose first line says `GNU GENERAL PUBLIC LICENSE` |
| **`85-D3`** | `85-P4` first measured **`ahead=5`** against a **stale `origin/main`** after a malformed `git fetch` printed `fatal:` and was not read | 🟢 **a control** — the seal's own "from re-read bytes" clause forced a clean re-fetch; corrected to **1** |

🔴 **`168-R1` does not hold, for the second consecutive pass.** Two of three defects were found by the
data rather than by the controls — and **both are the shape `83-D1` taught**: a result that only context
can tell apart from a real measurement. **Fixture controls prove the matcher; only a run against the real
corpus proves the corpus was read** (`Pattern P84-6`), and `85-D1` is that lesson applied to a *term list*
rather than to a *denominator*.

🟢 **But the pass's single cheapest control was a sentence.** The seal named `85-P2` as the slot that could
embarrass the pass and said what result would indict the instrument rather than the world. **Both `85-D1`
and `85-D2` were found inside that one slot, within one command of each other.** => `Pattern P85-8`.

⚠️ **`84-D5`'s publication-gate over-reach reproduced exactly.** The gate flagged **3 header-shaped rows**
in this pass's additions; **all 3 are legitimate markdown table headers** with `|---|` separators and real
data rows beneath. **Checked rather than assumed, and recorded as a non-defect.**

## What this pass did not do

- 🔴 **Did not read a single submodule grant.** 133 are enumerated and committed; **nomination (1) for
  pass 86**, with bar, falsifier, probe set and controls already written in `intel/trends.md` §12.
- 🔴 **Did not fetch one primary source.** `WebFetch` → `ENOTFOUND` on the first host, **48th consecutive
  pass**; no further hosts attempted, per that channel's guidance. **Every market figure published this
  pass is a search snippet, attributed and not adopted** — stated in `intel/market.md`'s own cross-region
  reading, because the repository layer of this KB is read at the bytes and the market layer is not, and
  **the two must not be quoted as equivalent.**
- 🔴 **Did not place the two new repositories.** `gh api users/{login}` is 403; `search/users` returns
  `type: Organization` and nothing else. **Published UNPLACED rather than guessed** (`Pattern P85-5`).
- 🔴 **Did not add a licence to `gmilano/retail-kb`** — **22nd pass**. The blocker is named in
  `intel/trends.md` §13, with one new argument on the record: by this pass's own method, **this KB is
  itself an unlicensed repository making licence claims about unlicensed repositories.**

**Final: 4 HIT · 2 REFUTED.**
