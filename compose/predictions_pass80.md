---
industry: retail
region: Global
updated: 2026-12-28
---

# Sealed envelope — Pass 80 (2026-12-28)

> **Sealed BEFORE the first research search of this pass**, in its own commit, per standing obligation §5.1.
> This file is **never annotated**. Outcomes go to a separate `compose/predictions_pass80_scored.md`.
> Pass 79 **did** pre-declare this pass's plane, its probe set and its bar (`intel/trends.md` pass 79 §11),
> and **`80-P1` below is that nomination's bar transcribed verbatim** — it is not re-chosen here, so it
> cannot be moved. Every slot is written under `65-R8` (**the falsifier is the exact logical negation of
> the claim**), under `67-D1` (**ONE claim per slot — no conjunctions**), under `68-D7` (**the denominator
> of a prevalence claim is scoped and stated before the claim is written**), under `69-R0` (**the UNIT is
> printed beside every figure**), under `70-R0` (**a measurement whose denominator is THIS REPOSITORY is
> addressed BY REF**), under `72-D4` (**a population is NAMED, never recorded as a cardinality**), under
> `74-D1` (**no slot whose bar is ALREADY TRUE at seal time**) and under `77-D1` / `Pattern P77-5`
> (**every slot below states explicitly whether the bytes that decide it already exist**).

## §0 Seal metadata

- **Pass:** 80. Previous closed pass: 79 (2026-12-28), scored in `compose/predictions_pass79_scored.md`.
- **Plane:** **RE-READ EVERY FOUNDATION THIS KB RECOMMENDS FOR A SECOND LICENCE FILE, AND COUNT HOW MANY
  ARE OPEN-CORE.** Nominated by `intel/trends.md` pass 79 §11 as the 🥇🥇 headline debt. Pass 79 read two
  recommended foundations at the bytes and **both** carried a restriction in a *second* file that the
  primary grant does not contain. This KB publishes many more.

- **🔑 THE POPULATION IS NAMED BY ITS EXTRACTION RULE, AND THE RULE IS COMMITTED AS CODE** (`72-D4`).
  `compose/code/p80-second-grant/extract_pop.sh`, committed in this same seal commit, emits **D80** as the
  union of (i) every GitHub slug in `verticals/solutions.md` from the pass-74 platform-tier anchor to EOF
  and (ii) every GitHub slug in the last `| Layer | Repo |` table of `repos/foundations.md` (the pass-79
  layer summary). Its output is committed beside it as `population.txt` and holds **25 repositories**
  [unit = repositories]. **They are named, here, in full, so the denominator cannot be re-cut after the
  fact:**
  `Blair2004/NexoPOS` · `FJ-OMS/oms-erp` · `Weaverse/shopify-hydrogen-skills` · `apache/ofbiz` ·
  `apache/ofbiz-framework` · `apache/ofbiz-plugins` · `aureusdevs/aureus-erp` · `aureuserp/aureuserp` ·
  `bagisto/bagisto` · `bagisto/nextjs-commerce` · `beikeshop/beikeshop` · `frappe/erpnext` ·
  `lakasir/lakasir` · `medusajs/medusa` · `medusajs/medusa-agent-skills` · `meilisearch/meilisearch` ·
  `mercurjs/mercur` · `odoo/odoo` · `open-mercato/open-mercato` · `opensourcepos/opensourcepos` ·
  `popcorn8912/oict` · `saleor/saleor` · `smartstore/smartstore` · `spurtcommerce/spurtcommerce` ·
  `vuestorefront/vue-storefront`.
- ⚠️ **Two members are known-degraded and are retained in the denominator rather than silently dropped:**
  `apache/ofbiz` is **archived** (pass 79 §4) and `aureusdevs/aureus-erp` was **not reachable at that owner**
  (pass 76, and `75-D3` is why that is not recorded as "does not exist"). If either cannot be enumerated
  this pass it will be reported as **NOT-REACHABLE**, never as "no second grant file".
- **Denominator pinned to `af021a0ea05dd996c32eeecc5acf0bb4455a10da`** (pass-79 HEAD), recorded here before
  any probe and **verified on the remote by `git ls-remote origin HEAD` at seal time — exit `0` printed on
  its own line per `181-R1` — and equal to the local HEAD.** Pinned blobs:
  `6eafc604dd8ac5c231825187d917aa86409242a8` (`verticals/solutions.md`),
  `56a05e7bdad321c7e87e5a42d91a38b91d014950` (`repos/foundations.md`),
  `45a45e7653de9482d6cd2bfafe33de48c50c0179` (`compose/code/p73-ellipsis-class/norm_final.tsv`),
  `ab8f66ca6138a1c5fd668d9107212c05218ce50d` (`compose/code/p77-fingerprint-republish/norm_final_v2.tsv`).
  `70-R0` therefore binds every slot below whose denominator is this repository, and those slots are
  addressed **BY REF**.

- **Channels measured in THIS session at seal time, before any research search:**
  - `codeload.github.com` **200** ✅ — probed on a **neutral** repository (`spruceid/isomdl`, 730,557 B of
    tarball over a ranged request), deliberately **not** on any member of D80. **This is the channel the
    pass-79 nomination declared the probe set would use, and it is available.**
  - `raw.githubusercontent.com` **404** on `spruceid/isomdl/main/LICENSE` — 14 B of `404: Not Found`.
    🔑 **A 404 is the origin answering, so the channel is UP and the PATH is what is wrong.** Pass 79
    recorded **200** on what it described as this same neutral path; one of the two reads is mis-recorded,
    or the branch moved. **Noted at seal time so it cannot be back-fitted** (`Pattern P78-8`: a source limit
    must name the axis it was measured on).
  - `gh api search/repositories` ✅ — returned a `total_count`.
  - `gh api repos/{slug}` **403** 🔴 — *"GitHub access to this repository is not enabled for this session"*,
    the session-scope message and **not** a rate-limit message. **Fourth consecutive pass** (retail 78, 79,
    media `187-D3`, and this one).
  - `curl -D -` host allowlist, read per `181-R1` (last status line): `www.apache.org` **200** ✅ ·
    **`eur-lex.europa.eu` 403** 🔴 · `opensource.org` **403** 🔴 · `www.odoo.com` **403** 🔴. The three
    failures are `connect_rejected` **at the agent proxy**, which names the host it refused. **The limit is
    a per-host allowlist and the axis is the HOST, not the method.**
- 🔑 **NOMINATION 7 OF PASS 79 IS ANSWERED AT SEAL TIME AND THE ANSWER IS "CANNOT".** That nomination asked
  for the EU AI Act 2026-12-02 date to be verified against the Official Journal and noted that
  `eur-lex.europa.eu` **had never been probed**. **It is probed above and it is refused by the proxy.** The
  date therefore stays contested for a second pass, and **this pass records the reason as a measured channel
  refusal rather than as an unexplained gap.** It is recorded here, in the seal, precisely so that it is not
  presentable later as a finding of the pass.

- **Noise series.** `rotation.json` carries `noise_series_by_industry.retail = 225`. The maximum
  `Noise series #NNN` **actually published in this repository's files** is **#389** (215 occurrences,
  counted by `grep -rhoiE 'noise (series )?#[0-9]+'` over `*.md`). The field is **164 ids BELOW the local
  maximum** — and pass 79 §10c established the **root cause**: every hourly run pushes `rotation.json` to
  its own session branch, so no run's value ever reaches `main` and the field is **frozen at the last merged
  value**, not stale. **This pass publishes from `max(225, 389) + 1 = #390`.**
- 🔑 **PASS 79 §10c ALSO PREDICTED THIS PASS'S IDENTITY AND WAS RIGHT.** It stated *"`next` stays 5, so the
  next scheduled run will read `retail` again rather than `travel`. **Pass 80 will most likely be retail,
  not travel**"*. **This pass is retail 80.** Recorded here rather than in the scorecard because it was not
  sealed as a slot — it is a correct unsealed call, which is worth less than a sealed one and is labelled as
  such.

## §1 Slots

### `80-P1` — the transcribed bar (pass 79 §11), genuinely open

**Claim:** **at least 3 further repositories this KB publishes as a retail foundation or wires into a
pattern carry a licence restriction in a file other than their primary grant** [unit = repositories;
denominator = **D80**, the 25 repositories named in §0, **BY REF** to `population.txt`; *further* = other
than the three already established by pass 79 — `meilisearch/meilisearch`, `medusajs/medusa` and
`lukabudik/alza-mcp-community`].
**Falsifier (exact negation, `65-R8`):** **2 or fewer** such repositories.
**Rationale, stated with the bar so it can be scored separately (`Pattern P78-7`):** the open-core turn is a
**2025-26 business-model shift across the commerce-infrastructure tier**, not a property of these two
vendors — so it should reproduce on the rest of the tier.
**Probe set, declared before any fetch (`67-R4`, and `79-D5`/`78-D1` forbid a spelling guess list):** for
each member of D80, pull the **branch tarball from `codeload.github.com`** and enumerate **every** entry
matching `LICENSE*`, `COPYING*`, `NOTICE*`, `*-LICENSE*`, `*LICENCE*` and `ENTERPRISE*` **from the tar
listing**, then read every body found and record `raw_len`, `norm_len` and `fingerprint12` under the
**committed gate** (`compose/code/p65-right-to-repair/grant_fingerprint.py`, exercised by its own
`_controls()` before use).
✅ **THE BYTES THAT DECIDE IT DO NOT YET EXIST IN THIS KB** (`77-D1`, `Pattern P77-5`): no pass has
enumerated the licence files of these repositories from a tree. **This is a prediction.**

### `80-P2` — the regional slot, RE-SPECIFIED so that it can discriminate

**Claim:** **at least one** of the four mandated regions (North America, EMEA, APAC, LATAM) yields a
retail-specific AI figure **attributable to a named primary publisher that also states the population it
measured** (a sample size, a respondent count or a census base) [unit = regions; denominator = exactly 4].
**Falsifier:** **none** of the four does.
**Rationale:** `79-P4` asked the mirror-image question with an exclusion so broad that **4 of 4 regions
failed it**, and was scored `79-D3` — **defective in design rather than wrong in outcome**. A bar met by
every member of its own denominator is not a measurement. This slot moves the test from *"is the source
disqualified"* to *"does the source state its own base"*, which is a property that **actually varies
between trade press and primary survey** and so can come out either way.
✅ **Deciding bytes do not yet exist in this KB.** **This is a prediction.**

### `80-P3` — the two census spines, nomination 2 of passes 77/78/79, and it is THE WEAKER KIND OF SLOT

**Claim:** the disagreement between the two committed census spines is **not total** — there exists **at
least one** `(slug, branch, path)` row present in both spines where the two agree on `fingerprint12` [unit =
rows; denominator = the rows common to both spines, **BY REF**, `70-R0`].
**Falsifier:** the two spines disagree on **every** common row.
**Rationale:** this decides *how* the debt is paid and is the reason the nomination has stayed open for
three passes. **Total disagreement** means `norm_final_v2.tsv` is a wholesale re-normalisation and v1 can be
retired outright; **partial disagreement** means v2 is a patch over a subset and the two must be reconciled
row-by-row before either is retired. **A corpus with two spines is a corpus with none**, and this is the
measurement that says which retirement is safe.
🟡 **THE DECIDING BYTES ALREADY EXIST, LOCALLY AND COMMITTED** (`77-D1`, `Pattern P77-5`): this is **a read
framed as a forecast**, which is the weaker kind of slot, and it is sealed **only** because pass 77
nomination 1 / pass 78 nomination 2 / pass 79 nomination 1 have left it open for **three passes** while
costing exactly one join. **It must not be scored as if it had the standing of `80-P1`.** Its answer is
fully determined by `af021a0` and no network call can change it.
⚠️ **Declared at seal time so it cannot be claimed as a finding:** the **first data row** of the two spines
was read while pinning their blobs and **already differs** (`norm_len` 3996 vs 4480, `fingerprint12`
`8d5547dd066f` vs `559b9f4f8373`, same slug `0PN-lab/specs`). **That is why the slot above is written about
AGREEMENT and not about disagreement** — a slot claiming "they disagree somewhere" would have been **already
true at seal time** and is forbidden by `74-D1`.

### `80-P4` — nomination 3 of pass 79: is the substituted-noun grant deliberate or an accident?

**Claim:** `agentcentral-to/agent-central-mcp`'s tree contains **at least one source file in a
general-purpose programming language** — an entry matching `*.py`, `*.ts`, `*.js`, `*.go`, `*.rs` or
`*.java` that is not under a dependency or lockfile directory — i.e. **its content is code, not only
metadata** [unit = tree entries; denominator = the complete branch-tarball listing of that repository].
**Falsifier:** the tree contains **no** such file.
**Rationale:** pass 79 found that every occurrence of MIT's operative noun `software` in this repository's
`LICENSE` has been replaced by `metadata` — 9 substitutions, 0 remaining. **If the repository ships code,
the grant under-covers what it distributes and the substitution is a defect.** If it genuinely ships only
metadata, the grant may be exactly what was meant. **This KB has published a warning against the repository
without establishing which of the two it is.**
✅ **Deciding bytes do not yet exist in this KB.** **This is a prediction.**

### `80-P5` — the mandated prose query, sealed as a reproducibility claim

**Claim:** the **unfiltered** yield of this pass's mandated prose query contains **at least one repository
of 100,000★ or more** that is a general-purpose "awesome-list" rather than a retail repository [unit =
repositories; denominator = the unfiltered yield of the mandated prose query as run this pass, recorded
before filtering].
**Falsifier:** the unfiltered yield contains **no** such repository.
**Rationale:** pass 79 built the query-precision control (`compose/code/p79-query-control/control.sh`) and
**the mandated prose query failed it on first use**, returning 26 generic awesome-lists topped by
`sindresorhus/awesome` at 559,596★. **A defect that reproduces is a property of the instrument; a defect
that does not is a property of one run.** This slot is what turns last pass's incident into a measurement.
✅ **Deciding bytes do not yet exist in this KB** — the query has not been run this pass. **This is a
prediction.**

## §2 What this envelope deliberately does NOT seal, and why

- **Nomination 2 of pass 79 (run `NOASSERTION` as a real rate over the pinned corpus)** is **blocked at the
  channel, measured at seal time**: it requires the API `license` field for every slug, and
  `gh api repos/{slug}` is **403** for this session for the **fourth consecutive pass**. Sealing a slot whose
  input cannot be fetched would be sealing a non-measurement. **Reported as blocked, with the probe above as
  the evidence.**
- **Nomination 7 (verify the EU AI Act date against the Official Journal)** is **answered at seal time and
  the answer is a refusal** — `eur-lex.europa.eu` is **403 `connect_rejected` at the agent proxy**. See §0.
  **It is recorded in the seal, not in the findings, so that a channel refusal cannot be presented later as
  research.**
- **Retiring a census spine is a repository action, not a claim about the world.** `80-P3` seals the
  **measurement that decides which retirement is safe**; it does not seal the retirement itself.
  `Pattern P77-5` was written against dressing a work item as a prediction.
- **No slot below forecasts a count of rows this pass will publish.** A row count is a measure of my own
  effort, not of the world (`72-D4`).
- **No slot forecasts which industry the next scheduled run will read.** Pass 79 §10c made that call
  unsealed and was right; repeating it as a sealed slot would be sealing a property of a scheduler I can
  read directly.
