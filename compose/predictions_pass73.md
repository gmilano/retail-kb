---
industry: retail
region: Global
updated: 2026-12-27
---

# Sealed envelope — Pass 73 (2026-12-27)

> **Sealed BEFORE the first research search of this pass**, in its own commit, per standing obligation §5.1.
> This file is **never annotated**. Outcomes go to a separate `compose/predictions_pass73_scored.md`.
> Pass 72 did not pre-seal pass 73's slots, so **all ten below are written by this pass**. Every slot is
> written under `65-R8` (**the falsifier is the exact logical negation of the claim**), under `67-D1`
> (**ONE claim per slot — no conjunctions**), under `68-D7` (**the denominator of a prevalence claim is
> scoped and stated before the claim is written**), under `69-R0` (**the UNIT is printed beside every
> figure**), under `70-R0` (**a measurement whose denominator is THIS REPOSITORY is addressed BY REF**)
> and under `72-D4` (**a population is NAMED, never recorded as a cardinality**).

## §0 Seal metadata

- **Pass:** 73. Previous closed pass: 72 (2026-12-27), scored in `compose/predictions_pass72_scored.md`.
- **Plane:** **THE ELLIPSIS CLASS — `grant_fingerprint.py` TURNED ON THIS KB'S OWN PUBLISHED CORPUS.**
  Nominated by `intel/trends.md` pass 72 §9 as the single headline debt. Pass 72 found a `LICENSE` whose
  grant sentence ends in a literal `...` (123 B raw, **79 B normalised**) on **4 of 100** repositories drawn
  outside the commerce slice, and observed that *every* licence check this KB owned before that pass —
  badge, filename, existence, even raw byte size against a lower bound — **passes that file**. The
  nomination's probe set is carried into §1 verbatim: run `grant_fingerprint.py` over every licence body
  this KB can reach for its own published rows at a pinned ref, report the distribution of **normalised
  grant length**, and flag every body whose normalised grant is **< 400 B** as
  `CONVEYS-NOTHING-CANDIDATE`, then read each candidate by hand.
- **🔑 THE PLANE IS THIS REPOSITORY'S OWN CORPUS, SO `70-R0` BINDS EVERY PREVALENCE SLOT BELOW.** The
  denominator is pinned to **`f7ad4c4`** (pass-72 HEAD, recorded here before any probe) and is **NAMED by
  its extraction rule, not by its size**: the distinct `github.com/<owner>/<repo>` slugs appearing in the
  eight content files — `agents/top.md`, `agents/trending.md`, `repos/foundations.md`, `repos/trending.md`,
  `verticals/solutions.md`, `intel/market.md`, `intel/trends.md`, `compose/patterns.md` — as extracted by
  the **already-committed** `compose/code/p71-sharded-farm/slugs_at_ref.sh` (trailing punctuation and
  `.git` stripped, owner-only links excluded). **Measured at seal time: 1,857 distinct slugs**
  (per file: 866 · 417 · 1,037 · 474 · 268 · 308 · 142 · 453, which sum to more than 1,857 because the
  files overlap). The extraction command is printed in the scorecard so the population can be re-derived
  byte-for-byte by any later pass.
- **Noise series:** this KB's **local** counter. Pass 72 consumed **#285–#295**. ⚠️ **`#296` IS BURNED** —
  issued out-of-band by pass 58 as a block-level stamp across four files, verified still present in code at
  pass-73 start, and pass 72 explicitly warned that *"a pass incrementing past #295 must skip it."*
  **This pass therefore takes #297 onward and does NOT re-issue #296.** 🔴 **The stale-field trap
  REPRODUCED a FIFTH consecutive time:** `noise_series_by_industry.retail` in `globant-kb/rotation.json`
  reads **225**, **70 below** the sequential local maximum actually published in these files (**#295**,
  verified in code across all eight content files at pass-73 start) and **71 below** the burned **#296**.
  **Published from max(field, local maximum READ IN THE FILES) + 1, skipping a burned id = 297**, per the
  fleet rule, and the field is corrected to this pass's close.
- **Conventions:** measured in code from this repository at pass-73 start, **not** inherited from the fleet
  status line (which describes **media**'s conventions and explicitly warns that retail's differ) and
  **not** copied from pass 72's reading of them. Measured identical to pass 72's: language **English**;
  unit **`pass NN`**; the six non-trending content files **APPEND AT EOF**; the two `trending.md`
  **PREPEND** a dated section after the frontmatter; `compose/patterns.md` appends as **`## Pattern PNN-n`**
  (closed at **P72-6**, verified in code); `intel/trends.md` appends as
  **`## Added YYYY-MM-DD (pass NN) — …`** with `### n.` sub-findings; `intel/market.md` takes a
  **`## Market size — pass NN addendum`**, an **`## Opportunities by region — pass NN (date): …`** with
  **FOUR `###` regions and NO `### Global`**, a **`## Pass NN (date) — cross-region reading`** and a
  **`## Citability & gaps — pass NN addendum`**. Ids: `NN-Rn` findings, `NN-Dn` defects, `NN-Gn` gaps,
  `NN-Pn` predictions. Instruments in `compose/code/pNN-slug/`. 🔴 **There is NO `Makefile` in this
  repository and therefore no `make gate` / `make accuse` / `make coverage180`** — those are another
  industry's gates, and a pass that reports them here would be reporting a command it never ran.
- **Channels, probed in code before sealing (method, not research):**
  ✅ `raw.githubusercontent.com` — `woocommerce/woocommerce@trunk/license.txt` **200, 19,288 B**, a
  byte-exact channel control identical to passes 71 and 72.
  ✅ `git ls-remote --symref` — `woocommerce` → `refs/heads/trunk`, exit 0.
  ✅ `gh api search/repositories` — `topic:ai-agent retail` → **316**, identical to passes 71 and 72.
  ✅ `gh api search/users` — `type:org retail` → **2,249**, identical to passes 71 and 72.
  ✅ **Batched `repo:` on `search/repositories` returns `default_branch`** — asserted on a 3-slug probe
  that returned `odoo/odoo` → **`20.0`**, `woocommerce/woocommerce` → **`trunk`**, `saleor/saleor` →
  `main`. **This is the branch channel for this pass: a hardcoded `/main/` would be wrong for 2 of those 3.**
  🔴 **REFUSED: `gh api repos/{slug}`** — HTTP 403, *"GitHub access to this repository is not enabled for
  this session"* — **22nd consecutive pass without a per-repository metadata call.**
- 🔴 **`181-R1` RE-PROBED AT SEAL TIME AND THE TASK BRIEF'S VERIFICATION INSTRUCTION IS AGAIN WRONG HERE.**
  `curl -sI https://github.com/woocommerce/woocommerce` prints `HTTP/1.1 200 Connection Established`
  (the proxy's CONNECT) **followed by `HTTP/1.1 403 Forbidden`** — and `curl -s -o /dev/null -D -` prints
  the same pair. **403 is not non-existence**, so `-sI` cannot verify a URL on this session and **the task
  brief's instruction to verify every URL with `curl -sI` is deliberately not followed.** Existence comes
  from **`git ls-remote --symref` exit codes**; licence bodies from **`raw.githubusercontent.com` HTTP 200**;
  stars, push dates and default branches from **batched `repo:` queries**.
- **Instrument controls, asserted BEFORE any corpus read (`69-D2`):**
  ✅ `grant_fingerprint.py --self-test` → **7/7** (party-only SILENT, curly quotes SILENT, REFLOW+CRLF
  SILENT, altered grant DETECTED, empty grant FLAGGED).
  ✅ `pass57_mitnorm.py --self-test` → **7/7** (canonical MIT, yearless holder, year range, `(C)` upper,
  no title line all fold to `fe2a9817987f` @ 1,020; disclaimer-deleted differs at **559**).
  🔑 **The 559-byte figure is recorded at seal time because it matters to §1: the 643-byte body that is
  52 of pass 72's 136 normalises ABOVE the 400 B bar and is therefore NOT a candidate.** The bar is not a
  restatement of last pass's finding.

## §1 `73-P1` — THE NOMINATED BAR, CARRIED VERBATIM

- **Claim:** **fewer than 1.0 %** of this KB's published slugs **with a reachable grant** carry a
  **normalised grant under 400 B**.
- **Unit:** repositories. **Denominator (`70-R0`, `68-D7`):** the subset of the **1,857** slugs at
  **`f7ad4c4`** that return **HTTP 200** for a licence file at **≥ 1 of 12 spellings** on their
  **measured** default branch. The denominator is the *reachable-grant* subset, **not** 1,857 — stated
  here, before the probe, exactly as the nomination required.
- **Floor (`128-R3`):** refuse to score unless **≥ 600** reachable grants are retrieved and normalised.
- **Falsifier (`65-R8`):** **1.0 % or more** of the reachable-grant subset carries a normalised grant
  under 400 B.
- **Method:** `grant_fingerprint.normalise()` on the **raw bytes** of each retrieved body; the 400 B bar is
  applied to the **normalised** length, never the raw one.

## §2 `73-P2` — A PERMISSIVE NAME OVER A GRANT THAT CONVEYS NOTHING

- **Claim:** **at least one** slug whose row in this KB names a permissive licence (`MIT`, `Apache-2.0`,
  `BSD`, `ISC` or `CC0`) has a reachable licence body whose **normalised grant is under 400 B**.
- **Unit:** repositories. **Denominator:** the reachable-grant subset of the 1,857 at `f7ad4c4`,
  intersected with the rows that name one of those five licence strings within the same table row.
- **Floor:** refuse to score unless **≥ 200** rows naming one of the five are matched to a reachable body.
- **Falsifier:** **zero** such repositories.
- **Why it is sealed:** this is the slot that turns `73-P1` from a statistic into an exposure. A short
  grant that nobody published as permissive costs a studio nothing.

## §3 `73-P3` — THE MODAL GRANT OF THIS KB'S OWN CORPUS

- **Claim:** the single most frequent normalised grant fingerprint across all reachable bodies is
  **canonical MIT** — `grant_fingerprint`'s anchor **`56959050891f` @ 1,020**.
- **Unit:** licence bodies. **Denominator:** as `73-P1`.
- **Floor:** **≥ 600** bodies normalised; the top five fingerprints printed with their counts and a named
  representative slug each (`72-D4`: named, not counted).
- **Falsifier:** some other fingerprint is strictly more frequent.
- **Note sealed in advance:** `66-R7` was **REFUTED** by `72-P7` on the protocol tier (Apache-2.0 11 vs
  MIT 6 among 22 institution-written artefacts). **This slot is a different denominator** — the whole
  corpus, not one tier — and is sealed to find out whether the refutation generalises or was tier-local.

## §4 `73-P4` — HOW MUCH OF WHAT THIS KB PUBLISHES CAN EVEN BE CHECKED

- **Claim:** **≥ 55 %** of the 1,857 slugs at `f7ad4c4` return **HTTP 200** for a licence file at
  **≥ 1 of 12 spellings** on their measured default branch.
- **Unit:** repositories. **Denominator:** all **1,857** at `f7ad4c4`.
- **Floor:** all 1,857 probed, or the shortfall named and the probed count printed.
- **Falsifier:** **under 55 %**.

## §5 `73-P5` — `72-D1` REPAIRED, AND THE REPAIR MEASURED

- **Claim:** the **12-spelling, both-case** set finds a grant for **≥ 5** repositories that pass 72's sealed
  **6-spelling, case-sensitive** set reports as grant-less, when **both** sets are run over the **same**
  population.
- **Unit:** repositories. **Denominator:** the 1,857 at `f7ad4c4`.
- **Floor:** both counts printed, the **full spelling set printed in the output** of the instrument
  (`72-D1`'s own prescription), and the sealed 6-spelling set left **unpatched** so the two populations
  stay legible.
- **Falsifier:** **4 or fewer**.

## §6 `73-P6` — THIS KB'S DECAY EXPOSURE, ON THE EXISTENCE CHANNEL

- **Claim:** **under 10 %** of the 1,857 slugs at `f7ad4c4` are **UNREACHABLE** — `git ls-remote` fails
  after no licence spelling returns 200.
- **Unit:** repositories. **Denominator:** all **1,857** at `f7ad4c4`.
- **Floor:** every UNREACHABLE slug **named** in the published output (`72-D4`), not counted.
- **Falsifier:** **10 % or more**.

## §7 `73-P7` — APAC BEYOND SINGAPORE (`72-G8`)

- **Claim:** **≥ 2 independent** sources give a **2026 or 2027** retail-AI or agentic-commerce figure or
  dated regulatory instrument **specific to an APAC country other than Singapore**.
- **Unit:** sources. **Denominator:** the sources returned by this pass's mandated regional searches for
  APAC.
- **Floor:** each source quoted with **year, unit and observation-or-model status**, and the two sources
  must not be republishing one another.
- **Falsifier:** **1 or fewer**.
- **Standing gap addressed:** `72-G8` — *"no regulatory mapping for China, Japan or Australia; Singapore
  stands in for APAC"* — fourth consecutive pass.

## §8 `73-P8` — THE DEBT `72-P8` COULD NOT SCORE

- **Claim:** **ZERO** of the twelve search-invisible-but-live repositories **named** by pass 72 in
  `intel/trends.md` §6 have become visible to `gh api search/repositories`.
- **Unit:** repositories. **Denominator:** the twelve, named here so this slot is scorable on its own
  wording: `Gulshan614/jewellery-shop-management-system` · `ManojRam7/SRM_TPO_Portfolio_Project` ·
  `Mickeyzer/tariffsense` · `ScottLogic/InferESG` · `Setupad/salesagent` · `SteveKravchenko/tariff-engine` ·
  `bogdanovich/renpho-mcp-server` · `dwahdany/eufylife-scale-mcp` · `kinti/a11y-toolkit` ·
  `navapbc/ai-chatbot` · `opening-hours/opening_hours.js` · `ratsam93/jewelry-ERP-platform`.
- **Floor:** all twelve probed by name; any not probed is named as not probed.
- **Falsifier:** **one or more** of the twelve is returned by a `repo:`-qualified search.

## §9 `73-P9` — THE CONFORMANCE SUITE'S CONTENT (`72-G1`)

- **Claim:** the UCP conformance suite repository identified in `repos/foundations.md` contains **at least
  one** file whose **bytes**, read from `raw.githubusercontent.com`, reference a **normative keyword**
  (`MUST`, `SHALL`, `REQUIRED`) **or** a schema-validation call.
- **Unit:** files. **Denominator:** the files of that one repository reachable on this session's channels.
- **Floor:** the repository's listing obtained, and the file read by **bytes** — a star count is not a
  reading (`72-G1`'s own wording).
- **Falsifier:** **no such file** is found, or the repository's contents cannot be reached at all, in
  which case the slot is **REFUTED, not UNSCORABLE** — an unreachable channel is a real answer to *"is the
  suite sufficient?"*.

## §10 `73-P10` — DECLARED MOST LIKELY TO LOSE

- **Claim:** **at least one** `CONVEYS-NOTHING-CANDIDATE` from `73-P1` sits on a repository with
  **≥ 1,000 stars**.
- **Unit:** repositories. **Denominator:** the candidate set produced by `73-P1`, with stars read from a
  batched `repo:` query (`72-G3`: a dash, never a number from memory, where the channel refuses).
- **Floor:** stars read for every candidate, or the unread ones named.
- **Falsifier:** **zero** candidates at ≥ 1,000 stars — including the case where `73-P1` produces no
  candidates at all.
- 📌 **This slot is declared, at seal time, the one most likely to be refuted.** Pass 72's four ellipsis
  carriers were all low-star repositories inside a factory's estate; this KB's corpus is curated, so the
  prior is that short grants cluster in its low-star tail. **If it hits, the finding is far larger than
  the slot.**

## §11 What this pass is NOT sealing

- **No slot is sealed on `gmilano/retail-kb`'s own missing `LICENSE` file.** It is absent at pass-73 start
  (verified in code: no `LICENSE`, `LICENCE`, `COPYING` or `LICENSE.md` at the repository root), so a
  prediction that it is absent would be **already true at seal time** — the exact defect `media` recorded as
  `187-D1` and `186-D2`. It is carried as a standing debt in `intel/trends.md`, not as a slot.
- **No slot is sealed on `make gate`, `make accuse` or `make coverage180`.** There is no `Makefile` here.
- **No slot predicts an outward action.** `152-R0` stands: nothing is filed, mailed, published as an issue
  or reported to any third party by this pass.
