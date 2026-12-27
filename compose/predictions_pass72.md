---
industry: retail
region: Global
updated: 2026-12-27
---

# Sealed envelope — Pass 72 (2026-12-27)

> **Sealed BEFORE the first research search of this pass**, in its own commit, per standing obligation §5.1.
> This file is **never annotated**. Outcomes go to a separate `compose/predictions_pass72_scored.md`.
> Pass 71 did not pre-seal pass 72's slots, so **all ten below are written by this pass**. Every slot is
> written under `65-R8` (**the falsifier is the exact logical negation of the claim**), under `67-D1`
> (**ONE claim per slot — no conjunctions**), under `68-D7` (**the denominator of a prevalence claim is
> scoped and stated before the claim is written**), under `69-R0` (**the UNIT is printed beside every
> figure**) and under `70-R0` (**a measurement whose denominator is THIS REPOSITORY is addressed BY REF**).

## §0 Seal metadata

- **Pass:** 72. Previous closed pass: 71 (2026-12-27), scored in `compose/predictions_pass71_scored.md`.
- **Plane:** **THE 122 UNREAD GRANTS — `Alpha-Park`'s `genpark-agentic-commerce` SERIES AT SERIES SCALE,
  WITH A NAMED BOUNDARY.** Nominated by `intel/trends.md` pass 71 §9 as the pass's single headline debt:
  pass 71 measured **11 of 14** sampled commerce-series repositories carrying an **incomplete** grant
  (7 at 643 B, 4 at 827 B, 3 complete) and left **122 of 136 unread**, while the wider `genpark-*` estate
  of **2,026** behaved differently at the same sample size (8 no-licence, 6 complete). The nomination's own
  probe set is carried verbatim into §1: fetch `LICENSE` at **6 spellings** for **all 136**, md5 the raw
  bytes, and report the template distribution with a **named boundary** — *does the 643-byte body appear
  OUTSIDE `agentic-commerce`, and does "no licence at all" appear INSIDE it?*
- **🔑 THE PLANE IS SOMEONE ELSE'S CORPUS, NOT THIS ONE.** Unlike pass 71, whose denominator was this
  repository, every prevalence slot below is scoped to `Alpha-Park`'s estate and is therefore **not**
  subject to `70-R0`'s drift. The two slots that *do* read this KB (`72-P9`, and the control in `72-P3`)
  are pinned to **`09ce785`** (pass-71 HEAD, recorded here).
- **Noise series:** this KB's **local** counter. Pass 71 consumed **#276–#284**. This pass takes **#285**
  onward. ⚠️ **`#296` remains BURNED** — issued out-of-band by pass 57 across four files and verified still
  present in code at pass-72 start; **this pass takes at most eleven ids and therefore does not reach it**,
  but a pass incrementing past #295 must skip it. 🔴 **The stale-field trap REPRODUCED a fourth
  consecutive time:** `noise_series_by_industry.retail` in `globant-kb/rotation.json` reads **225**,
  **71 BELOW** the local sequential maximum actually published in these files (**#284**, verified in code
  across all eight content files at pass-72 start). **Published from max(field, local maximum READ IN THE
  FILES) + 1 = 285**, per the fleet rule, and the field is corrected to this pass's close.
- **Conventions:** measured in code from this repository at pass-72 start, **not** inherited from the fleet
  status line (which describes **media**'s conventions and explicitly warns that retail's differ) and
  **not** copied from pass 71's reading of them. Measured identical to pass 71's: language **English**;
  unit **`pass NN`**; the six non-trending content files **APPEND AT EOF**; the two `trending.md`
  **PREPEND** a dated section after the frontmatter; `compose/patterns.md` appends as **`## Pattern PNN-n`**
  (closed at **P71-8**, verified in code; **330 patterns total**); `intel/trends.md` appends as
  **`## Added YYYY-MM-DD (pass NN) — …`** with `### n.` sub-findings; `intel/market.md` takes a
  **`## Market size — pass NN addendum`**, an **`## Opportunities by region — pass NN (date): …`** with
  **FOUR `###` regions and NO `### Global`**, a **`## Pass NN (date) — cross-region reading`** and a
  **`## Citability & gaps — pass NN addendum`**. Ids: `NN-Rn` findings, `NN-Dn` defects, `NN-Gn` gaps,
  `NN-Pn` predictions. Instruments in `compose/code/pNN-slug/`. 🔴 **There is NO `Makefile` in this
  repository and therefore no `make gate` / `make accuse` / `make coverage180`** — those are another
  industry's gates, and a pass that reports them here would be reporting a command it never ran.
- **Channels, probed in code before sealing (method, not research):** ✅ `gh api search/repositories`
  (`topic:ai-agent retail` → **316**, identical to pass 71), ✅ `gh api search/users` (`type:org retail` →
  **2,249**, identical to pass 71), ✅ `git ls-remote --symref` (`woocommerce` → `refs/heads/trunk`),
  ✅ `raw.githubusercontent.com` (**200, 19,288 B**, identical to pass 71 — a byte-exact channel control).
  🔴 **REFUSED: `gh api repos/{slug}`** ("GitHub access to this repository is not enabled for this
  session") — **21st consecutive pass without a per-repository metadata call.**
- 🆕 **`181-R1`'s FAILURE MODE CHANGED THIS PASS AND IS RECORDED BEFORE IT CAN BE MISREAD.** For twenty
  passes `curl -sI https://github.com/...` returned **`HTTP/1.1 200 Connection Established`** — the proxy's
  CONNECT reply — while `curl -s -D -` returned the origin's **403**. Measured at pass-72 start: **both
  forms now return `HTTP/1.1 403 Forbidden`.** The rule's *conclusion* is unchanged — **`curl -sI` is still
  not a verification channel, because 403 is not non-existence** — but its *stated mechanism* no longer
  reproduces, and a future pass quoting "`-sI` returns the proxy's 200" would be quoting a measurement
  that is now false. ⚠️ **The task brief's instruction to verify every URL with `curl -sI` is therefore
  still WRONG ON THIS SESSION and is deliberately not followed:** existence is taken from
  `git ls-remote --symref` **exit codes** and licence bytes from `raw.githubusercontent.com`.

## §0.1 Pre-seal re-measurement, run and declared — the nomination's denominators REPRODUCE, and a 137th repository appears at the boundary

Pass 71 §9 nominates this plane over three figures. Re-run at pass-72 start, **unsorted** (`71-D3`), unit =
repositories reported by `search/repositories.total_count`:

| Probe | Pass 71 | Pass 72 | Note |
|---|---|---|---|
| `user:Alpha-Park` | 2,116 | **2,116** | ✅ reproduced exactly |
| `user:Alpha-Park genpark in:name` | 2,026 | **2,026** | ✅ reproduced exactly |
| `user:Alpha-Park "genpark-agentic-commerce" in:name` | 136 | **136** | ✅ reproduced exactly — **the nominated denominator is NOT stale** |
| `user:Alpha-Park agentic-commerce in:name` | *not run* | **137** | 🆕 **+1 at the hyphen-split boundary** |

🔑 **The estate has not moved in a pass, and the 137th repository is a boundary object the nomination could
not have named** — it matches `agentic-commerce` **without** carrying the `genpark-` prefix, so every figure
pass 71 published about "the commerce series" has an off-by-one sibling sitting just outside it.
📌 **Declared before sealing:** the census population is the **136** matched by the quoted form, and the
**137th is identified and reported separately**, never silently folded into the 136 (`68-D7`).

## §1 Declared probe vocabulary — fixed before the first research query

Carried verbatim from pass 71 §9's declaration, extended under `67-R4` (**probe hyphenated sibling forms**):

- **The grant axis at series scale (unit = repositories):** `LICENSE` at **6 spellings** (`LICENSE`,
  `LICENSE.md`, `LICENSE.txt`, `LICENCE`, `COPYING`, `LICENSE-MIT`) on the **measured** `default_branch`,
  never a hardcoded `/main/`, md5 of the **raw bytes**, for **all 136**.
- **The named boundary, as nominated:** the 643-byte md5 probed **outside** `agentic-commerce` in the wider
  `genpark-*` estate; and "no grant at any of 6 spellings" probed **inside** the commerce series.
- **`71-R1` applies before any farm claim is made:** report **both** axes — cross-account synchrony (modal
  `pushed_at` share) **and** intra-account volume — because **each is blind to the species the other
  catches**.
- **`71-D2` applies to every `gh api` call:** test the **parsed field or the exit code, never the string** —
  an HTTP 422 body is non-empty.
- **`71-D3` applies to every instrument:** **no `sort=`** unless the sort is the measurement itself.
- **LATAM (Spanish/Portuguese), word-anchored:** `"comercio agéntico"`, `"agente de compras" minorista`,
  `"pagos con agentes"`, `"varejo" "agente de IA"`, with **positive controls asserted before any zero is
  believed** (`69-D2`).
- **🔴 Explicitly BANNED from this pass, declared now:** bare **`agent`**, bare **`skill`**, bare
  **`retail`**, bare **`store`**, bare **`farm`**, bare **`series`**, and newly bare **`park`** (national
  parks, car parks, `Alpha-Park` is an account name not a topic). **Any count published from a bare form of
  these seven is a defect, not a finding.**

## §2 Sealed predictions

| # | Prediction | Falsified by (exact negation) |
|---|---|---|
| **72-P1** | 🥇 **THE 643-BYTE BODY IS CONFINED TO THE COMMERCE SLICE.** Over a sample of **≥ 40** `genpark-*` repositories drawn **outside** the `agentic-commerce` sub-series, **ZERO** will carry a `LICENSE` whose raw bytes md5 to the 643-byte commerce template | **≥ 1** of the sampled non-commerce `genpark-*` repositories carries the 643-byte template |
| **72-P2** | 🥇 **"NO LICENCE AT ALL" DOES NOT APPEAR INSIDE THE COMMERCE SERIES.** Of **all 136**, **ZERO** will carry no grant file at **any** of the 6 spellings on the measured `default_branch` | **≥ 1** of the 136 carries no grant file at any of the 6 spellings |
| **72-P3** | **THE SERIES IS TEMPLATED, NOT AUTHORED.** Over all 136 `LICENSE` bodies md5'd at the raw bytes, the number of **DISTINCT** md5s will be **≤ 10** | **≥ 11** distinct md5s across the 136 |
| **72-P4** | **THE TRUNCATED GRANT IS THE MODAL GRANT OF THE SERIES.** The 643-byte body will be the **single most frequent** `LICENSE` body among the 136 | The 643-byte body is **not** the single most frequent body, **a tie included** |
| **72-P5** | **THE INCOMPLETE-GRANT RATE FALLS AT SERIES SCALE.** Measured over all 136, the share carrying an **incomplete** grant (truncated MIT or Apache-appendix-only) will be **< 78.6 %**, pass 71's 11-of-14 sample rate | The series-scale incomplete share is **≥ 78.6 %** |
| **72-P6** | **THE COMMERCE SERIES IS A FACTORY, NOT A FLEET** (`71-R1`, species test). The single modal `pushed_at` **calendar date** across the 136 will hold **< 90 %** of them | The modal `pushed_at` calendar date holds **≥ 90 %** of the 136 |
| **72-P7** | **MIT IS THE MODAL GRANT BY COUNT ON THIS PLANE**, tested on a **SEVENTH** consecutive plane after `66-R7`. Among **on-plane retail artefacts outside `Alpha-Park`** with a grant **read from the bytes** on the measured `default_branch`, `MIT` will be the single most frequent | `MIT` is **not** the single most frequent bytes-read grant among those artefacts, **a tie included** |
| **72-P8** | 🔴 **Declared most likely to lose, slot 1 — the 12 SEARCH-INVISIBLE REPOSITORIES STAY INVISIBLE** (`71-G4`). Re-probed this pass by `repo:` qualifier, **ZERO** of the 12 will be returned by `search/repositories` | **≥ 1** of the 12 search-invisible repositories is returned by `search/repositories` this pass |
| **72-P9** | **THIS KB STILL CANNOT TELL A RECOMMENDATION FROM A WARNING** (`71-D1`, the polarity debt). Run at `09ce785`, the count of published rows whose licence cell carries a 🔴/⛔ **field value** will exceed the count of genuinely **condemned** artefacts by **≥ 10×** | The ratio of marker-matched rows to genuinely condemned artefacts is **< 10×** |
| **72-P10** | 🔴 **Declared most likely to lose, slot 2 — the web layer, where this KB keeps failing.** **≥ 2 independent sources** — not republishing one another — will give a **2026 or 2027** agentic-commerce or retail-AI figure **specific to LATAM**, not to "emerging markets" or "global" | **Fewer than 2** independent sources give a 2026/2027 LATAM-specific figure |

### §2.1 Population floors, sealed now per `128-R3`

- **`72-P1` floor:** **≥ 40** non-commerce `genpark-*` repositories drawn **in code** (deterministic stride
  over the retrieved set, `67-D5`), all 6 spellings probed on the **measured** `default_branch`, and **≥ 1
  positive control** — a known 643-byte commerce member — asserted to MATCH the target md5 before any zero
  is believed (`69-D2`). Without the positive control the slot is **NOT MEASURABLE**.
- **`72-P2` floor:** **all 136**, not a sample; every absence confirmed at all 6 spellings AND the
  repository confirmed to exist by `ls-remote` exit code before "no licence" is written (`66-D3`), so that
  an unreachable repository is never counted as an unlicensed one.
- **`72-P3` / `72-P4` floor:** **≥ 120 of 136** bodies successfully retrieved; the md5 of each printed; the
  distinct-md5 table published in full with its byte sizes. Below 120 retrieved, both slots are **PARTIAL**.
- **`72-P5` floor:** "incomplete" defined **before** the run as a body whose md5 is neither canonical MIT
  (`fe2a9817987f` @ 1,020 normalised) nor a complete Apache-2.0, and whose deficit is attributable to a
  **named deleted clause**; the definition is not revised after seeing the distribution.
- **`72-P6` floor:** every one of the 136 `pushed_at` dates read from `search/repositories` **unsorted**
  (`71-D3`), the query printed, and the modal date's share computed over the retrieved count.
- **`72-P7` floor:** **n ≥ 8** artefacts outside `Alpha-Park` with bytes-read grants.
- **`72-P8` floor:** all **12** slugs re-probed, each by `repo:` qualifier **and** by `ls-remote`, with the
  two results reported side by side; a 422 is **not** read as an absence (`71-D2`).
- **`72-P9` floor:** both counts produced by **committed code** at `09ce785`, the marker set printed, and
  the condemned count defined by a **polarity axis** (endorsed / warned / described) rather than by marker
  presence.
- **`72-P10` floor:** sources not republishing one another; each figure quoted with its **year**, its
  **unit** and whether it is an **observation or a model** (`71-P10` scored this way).

## §3 Standing obligations carried into this pass

- **`152-R0`** — no outward action (no issue, PR, email or report) is taken on any finding, including on an
  estate shipping 136 truncated grants. **DECLINED a 40th time**, recorded as a refusal, not an oversight.
- **`69-R4`** — every defect names the **two artefacts** it was observed on.
- **`70-R5`** — cross-read two instruments over one sample; it is the cheapest control this KB owns.
- **`66-D3`** — an absence is confirmed on a second channel before it is published as an absence.
- 🔴 **`gmilano/retail-kb` still ships NO licence file for its own table rows — twenty-six passes old.**
