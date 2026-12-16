---
industry: retail
region: Global
updated: 2026-12-16
---

# 📡 Trends — Retail & Consumer

> What actually changed, with the evidence attached. Measurements marked **[measured]** come from GitHub
> search this pass and are reproducible; the rest are sourced claims with their source quality noted.

## 1. The protocol war is the story of the year, and all three standards are Apache-2.0

A year ago there was no standard way for an agent to complete a purchase. Now there are three, and they
are **all permissively licensed**: Google's **UCP** (3,515★, pushed today), OpenAI+Stripe's **ACP**
(1,607★), and Google's **AP2** for payment consent (3,281★), plus **x402** (6,820★) for HTTP-native
per-request payment. **[measured]**

The practical consequence: the integration work is unblocked by licensing but **blocked by fragmentation**.
The two biggest demand surfaces speak different protocols. Protocol-neutrality via
`NVIDIA-AI-Blueprints/Retail-Agentic-Commerce` (the only Apache-2.0 implementation of both) is a cheaper
bet than picking a winner.

## 2. Consumer adoption has decisively outrun merchant readiness

This is the sector's defining asymmetry, and it holds in every region:

- US: **74% of consumers have used an AI shopping agent** (CI&T), but only **~1.5% of US e-commerce** flows
  through agent platforms.
- EMEA: **95% of retailers using or testing AI, 5% achieving scalable ROI** (Retail Economics) — a 90-point
  execution gap.
- LATAM: a scan of **75 e-commerce sites** found agents **can browse but cannot buy**.

Demand is not the constraint. Merchant-side plumbing is.

## 3. The scarcity is typed access to commerce data, not agents — fourth industry running

**[measured]** This pass reproduces the finding that has now held across legal, financial, healthcare and
retail:

| Query | Results |
|---|---|
| `retail agent created:>2026-06-01 stars:>=50` | **2** worldwide |
| `retail AI agent stars:>=100` | **2** |
| `agentic commerce stars:>=50` | **46** |
| `ecommerce mcp stars:>=30` | **34** |
| `commerce mcp stars:>=30` | **30** |
| `product catalog mcp stars:>=5` | **9** |

There is no boom in new retail-vertical agents. There *is* a well-populated access layer. Build at the
typed-access layer — wrap catalogue, inventory, orders and pricing as MCP tools — and the agent becomes the
easy part.

**Retail differs from healthcare in one important way, though:** `agentic commerce` at 46 is a genuinely
larger permissive cohort than healthcare's equivalent, because retail has real *protocol* momentum behind
it rather than only individual connectors.

## 4. Permissive at the platform layer — the opposite of media

Retail's commerce platforms are genuinely permissive: Medusa (⚠️ **MIT core + proprietary Enterprise
Edition — corrected 2026-12-01, see §12**), Saleor (BSD-3), Spree (BSD-3), Bagisto
(MIT), Shopware (MIT), Sylius (MIT). You rarely need to accept copyleft to ship a storefront.

The copyleft concentrates in **ERP/CRM** instead — and the single most commercially relevant fact in the
whole KB is that **Odoo is LGPLv3, not GPL**, so proprietary modules are permitted. That is widely
misreported.

## 5. "Open source" claims in this sector are failing license audit at a high rate

**[measured]** Of the platform/engine licences read this pass, these were materially misreported by public
sources or by earlier cycles of this KB:

- **Meilisearch** — carried as "MIT" by three cycles; actually `MIT AND OpenLDAP AND BUSL-1.1`.
- **nopCommerce** — AGPL **plus a mandatory "powered by nopCommerce" link on every UI screen**.
- **Vendure** — GPLv3 by default, routinely listed as MIT.
- **Twenty** — AGPL + per-file commercial EE + MIT SDKs; public sources said BSL-1.1 *or* GPLv3, both wrong.
- **PrestaShop** — two licences in one repo (OSL-3.0 core, AFL-3.0 modules).
- **visa/trusted-agent-protocol** — sits under Visa's GitHub org with a `LICENSE.md` that is a **pointer to
  Visa's proprietary developer terms**. Not open source at all.
- **Apache OFBiz** — the slug everyone links (`apache/ofbiz`) is **archived since 2020**.

Reading the licence file costs one HTTP request. Not reading it has twice put network-copyleft and
non-commercial terms into this KB as recommendations.

## 6. Agent-initiated payments became real infrastructure, not a demo

All three major US card networks now support agentic commerce; **Amex** shipped an ACE developer kit with
**purchase protection for registered agent purchases**; **Alipay launched AI Pay** in China to accept
payments from autonomous agents. AP2 exists specifically to carry the human's *mandate* for a purchase.

Implication for delivery: the consent/authorisation record is now the auditable artefact. An agent that
logs a per-decision mandate trail produces compliance evidence by construction — the same pattern that
made healthcare's Brazilian AI-governance requirement a sales filter rather than a blocker.

## 7. Regulation has become a regional design constraint with real dates

| Region | Instrument | Status |
|---|---|---|
| EMEA | EU AI Act **Art. 50** transparency | **In force since 2026-08-02**; transitional deadline **2026-12-02** |
| EMEA | Digital Omnibus on AI | High-risk deadlines **postponed to Dec 2027 / Aug 2028** |
| APAC | Singapore IMDA agentic AI governance framework | Published **Jan 2026**; covers delegation chains + multi-agent coordination |
| APAC | South Korea AI Basic Act | Effective **Jan 2026** |
| APAC | China | Registration + labelling mandatory; penalties to **¥50M** |
| LATAM | Brazil CADE / WhatsApp | Rival AI chatbots reportedly permitted from **2026-03-06** — *unverified* |
| North America | FTC / proposed "AI AGENT Act" | **Unverified** — secondary sources only; check primary sources |

## 8. Where the open-source floor is missing (and therefore where the margin is)

**[measured]** `price optimization stars:>=100` returns **zero retail** repos — the hits are energy market
optimisers and crypto MEV tooling. `retail demand forecasting stars:>=50` returns **2**, both student
projects. `product matching entity resolution stars:>=200` returns **0**. Shrink/loss-prevention surfaced
nothing in either channel.

Assortment, markdown and promotion optimisation is simultaneously the highest-value retail ML problem and
the one with no open-source starting point. That is the natural home for proprietary IP on top of a
permissive platform.

## 9. The product-data plane is where the open-source floor stops — a three-step gradient

Added 2026-11-22. Retail's catalogue problem splits into three steps, and their open-source health is
nothing alike. The gradient tracks exactly one variable: **is the step a format problem or a judgement
problem?**

1. **DECLARE what the product is** — a format problem. **Well equipped and permissively licensed, by the
   standards body itself:** `gs1/GS1_DigitalLink_Resolver_CE` (Apache-2.0, 65★, pushed 2026-11-02),
   `gs1/GS1DigitalLinkToolkit.js`, a conformance test suite, and `zxing/zxing` (Apache-2.0, 34217★, pushed
   2026-11-21) underneath it all.
2. **MOVE it** — also a format problem. **Also well equipped:** EPCIS 2.0 has four live implementations
   across Java, .NET and JavaScript, all Apache-2.0 or MIT; EDI has `EDI.Net` (MIT, 491★), `stupidedi`
   (BSD-3, 293★), `pydifact` (MIT, 191★, pushed 2026-11-16).
3. **JUDGE whether the catalogue is right** — pure judgement. **`product taxonomy classification
   stars:>=50` → 0. `product description generation ai stars:>=30` → 0. `visual search product embedding
   stars:>=100` → 0.** `product feed stars:>=100` returns 7 repos of which **zero are retail product-feed
   tools**. Attribute extraction is three unmaintained 2019–2022 research repos, two of them unlicensed.

**[measured]** This is the sixth industry in this KB where the same law holds: *the open-source floor
reaches exactly as far as the problem is a format, and stops where it becomes a judgement.* Retail's
version is unusually sharp because step 3 is the step the 2026 trade press calls the primary ranking layer
of agentic commerce — the commercially decisive step is the one with nothing under it.

## 10. ACP's product-feed surface is newer, thinner and less binding than the vendor coverage says

Added 2026-11-22, **measured against the spec repo itself, not commentary.** Vendor write-ups describe
"ACP publishing a versioned 67-field spec" for product feeds. Read from
`agentic-commerce-protocol/agentic-commerce-protocol` at spec version `2026-04-17`:

- The feed schema is **20 named objects carrying 62 properties in total** — close to the quoted figure, but
  not it. Anyone citing "67 fields" has not opened the file.
- **The feed surface did not exist before April 2026.** Versions `2025-09-29`, `2025-12-12` and
  `2026-01-16` contain only `agentic_checkout` and `delegate_payment`; `2026-01-30` adds discount and
  extension; `schema.feed.json` first appears in `2026-04-17`. And `rfcs/rfc.product_feeds.md` is still
  marked **`Status: Proposal`, `Version: unreleased`**.
- **A GTIN is not required.** `Variant.required` is `["id", "title"]` — nothing else. The `Barcode` object
  requires `type` and `value` *if you supply one*, but the `barcodes` array itself is optional.
- **Taxonomy is punted entirely.** `Category` is `{value, taxonomy}` where `taxonomy` is an unconstrained
  string. The protocol does not say which taxonomy, and (see trend #9) nothing open source will classify
  into one for you.

**The distinction to sell:** protocol conformance and agent *visibility* are different problems. ACP's
floor is `id` + `title`. Google Merchant Center's trust layers reportedly exclude products with missing
GTINs, and Google's own published benchmark is a **~20% click increase** for retailers who add correct
GTINs (one vendor inflates this to 40% — use 20%). **Being ACP-compliant does not make a catalogue
sellable.** The surfaces, not the protocols, set the real bar.

## 11. Two of the three agentic-commerce "standards" are dormant

**[measured 2026-11-22]** Last-push on the default branch: **UCP 2026-11-21** (alive), **ACP 2026-07-18
(127 days)**, **AP2 2026-06-17 (158 days)**. Star counts over the same period kept climbing — ACP 1607 →
1610, AP2 3281 → 3283 — which is precisely why stars are the wrong instrument. Protocol-neutrality through
`NVIDIA-AI-Blueprints/Retail-Agentic-Commerce` (Apache-2.0, 89★, pushed 2026-11-20) remains the right
engineering call, because the surfaces still speak different protocols. But the narrative of "three
fast-moving competing standards" is not supported by the repositories.

## 12. Identity is the one piece of work that every 2027 retail deadline requires

Added 2026-11-22. Sunrise 2027 (POS able to read 2D codes), the EU Digital Product Passport, EUDR
due-diligence, and agent-readable catalogues are four unrelated programmes with **one shared
prerequisite**: a resolvable product identifier with trustworthy attributes behind it. GS1 Hong Kong's CEO
put the commercial version of this plainly in a November 2026 KPMG China / GS1 HK study — AI systems favour
products backed by data the system can interpret and trust.

That makes identity work unusually easy to fund: it is the only line item that a compliance budget, a
logistics budget and a growth budget can all legitimately pay for. It is also the step where permissive
open source is strongest (trend #9, step 1), so the build is cheap and the margin sits in step 3.

## Low-confidence items — flagged, not promoted

- The **$3–5T by 2030** agentic-commerce figure is McKinsey via second-hand citation; we did not reach the
  primary report.
- **India's ~33% consumer adoption / ~80% business exploration** is a single quoted expert estimate.
- All **LATAM WhatsApp figures** conflict between vendor sources (see `intel/market.md` warning).
- US regulatory claims could not be verified at all.
- The widely repeated "**95% of GenAI pilots deliver no profit impact**" (MIT, 2025) is cited here only
  because two independent retail sources lean on it; we did not verify the study's scope.
- **GS1 Sunrise 2027's date is not firm and the initiative is not law.** Sources split between
  31 Dec 2027 and Jan 2027, almost all of them vendor QR-code blogs. GS1's own "2D in Retail" guidance
  reportedly sets **no sunset date for linear barcodes** and ends dual marking only once ~90% of POS
  systems can read 2D — a capability threshold, not a deadline. Claims that Walmart, Target, Tesco and
  Carrefour have committed trace only to vendor blogs and were **not** verified.
- **The EU DPP Registry "went live with a test environment on 2026-07-20"** appears only in secondary
  commentary; not confirmed against a Commission source this pass.
- **APAC track-and-trace market sizes** (China ~$670M, Japan ~$400M, India ~$380M for 2026) come from a
  single market-research vendor. Directional only.
- **LATAM AI regulation status** (Brazil PL 2338 with ANPD as enforcement authority; Mexico LFPDPPP plus
  INAI guidance on automated decisions) is sourced to a consultancy marketing blog and was not verified
  against the Brazilian Congress or INAI.

---

## Added 2026-11-22 (pass 2) — the store plane

### 13. Retail's majority channel had no vocabulary in this knowledge base

Measured by grep across all eight files **before** any search was run: zero occurrences of `planogram`,
`self-checkout`, `rfid`, `computer vision`, `workforce`, `scheduling`, `store operations`, `point of sale`,
`reverse logistics`, `fraud`, `loyalty`, `customer service`, `e-invoic`, `cfdi`, `nf-e` or `peppol`. Eight
cycles of this KB described retail entirely as e-commerce and agentic commerce. **Most retail revenue is
rung up in a store**, and this is the trend note that records the omission as well as closing it.

### 14. The open-source gradient in the store inverts the usual shape: the *middle* is best equipped

Every plane this KB has measured — healthcare's identifiers, media's rights reservation, retail's product
data — degrades monotonically: declaring is easy, moving is harder, judging is empty. **The store plane does
not.** Ringing the sale is adequately served but copyleft (NexoPOS GPL-3.0, ERPNext GPL-3.0, Odoo LGPL-3.0,
with `opensourcepos` MIT as the one permissive maintained till). **Making the sale lawful is the
best-equipped layer in retail open source.** Seeing what is actually happening on the shelf, in the queue
and on the roster is empty. The compulsory middle is where the code is, because **a tax authority is a
specification that cannot be ignored, deferred or A/B tested** — which is precisely what a standards body
is not.

### 15. Compliance is the one retail capability whose licence is a function of geography

Mexico CFDI is MIT and Unlicense. Brazil NF-e is Apache-2.0 and LGPL-3.0. Chile DTE is AGPL-3.0 with no
alternative. The EU is Apache/MIT libraries over an **EUPL-1.1** access point. India is GPL-3.0 inside
ERPNext. The United States has no mandate at all. **A single multi-country retail rollout therefore crosses
four licence families, and because the obligation is not optional, the licence chooses the architecture.**
No other layer in this KB behaves this way: a recommender or a search index has the same licence everywhere.

### 16. The entire visible shelf-vision corpus is AGPL-derived, and nobody says so

`ultralytics/ultralytics` — 63669★, 12024 forks, pushed the day of this pass — is **AGPL-3.0**, and it is
what every shelf-monitoring repo surfaced by search is built on. `planogram` returns 502 repos whose top
result has **17 stars**; `shelf monitoring retail stars:>=30` returns **one** repo, unlicensed, describing
itself as a simulation. So the picture is not "open source is behind on shelf vision" but something sharper:
**the demos are abundant, uniformly tiny, and uniformly copyleft at the weights layer.** The permissive
route exists (`roboflow/supervision`, MIT, 51699★) but requires deliberately not using the default detector.

### 17. Workforce management is the starkest single-repo result this KB has recorded

`workforce scheduling stars:>=150` → **one repo worldwide**: `Staffjoy/v2`, MIT, 1686★, **last pushed
2022-12-06.** Four years dead, and still the best-starred workforce-management project in open
source. Retail's single largest controllable cost line has one abandoned repo above 150 stars. Compare
media's "music royalty accounting" (14 results, top six summing to 0 stars): the shape is the same — the
work that costs the most money attracts the least open code.

### 18. Peppol is no longer a European competence

Singapore's GST InvoiceNow mandate requires connection to the **Peppol** network through an
IMDA-accredited Access Point. The same architecture, and the same EUPL-licensed reference implementation,
serves EU and APAC compliance. A capability built for a French mandate is sellable in Singapore — the only
cross-region capability transfer this KB has been able to demonstrate from primary mechanics rather than
analogy.

### Source-quality notes for this section

- France's 1 September 2026 go-live is well sourced but **enforcement is contested**: one source says DGFiP
  will not automatically sanction good-faith efforts, another says no grace period exists in law.
- **Belgium (1 January 2026) and Poland KSeF (1 February 2026) are single-sourced** from a vendor timeline.
- The claim that **Germany's 2027 rules include "e-Kasa" fiscalisation for B2C retail is recorded as not
  verified and probably conflated** — *e-Kasa* is Slovakia's system; Germany uses KassenSichV/TSE.
- **Frontline AI adoption figures conflict by a factor of two**: a BCG 2026 survey cited by a vendor reports
  74% of frontline workers using AI daily or several times weekly; a UKG survey reports 33% for retail,
  hospitality and food service. Different measures, not a settled number.
- Vendor-reported store outcomes (e.g. Hugo Boss: 25% of administrative time saved, 3% incremental revenue)
  come from the vendor that sold the system. Directional only.
- APAC deployment counts (CloudPick 1,200+ locations; a 15,000-store FamilyMart/7-Eleven commitment) trace
  to a single market-research page. **Unverified.**
- North America remains the weakest-sourced region, a second cycle running; the reported FTC order barring a
  retailer from facial recognition for five years **does not name the retailer** in the source.

## Added 2026-11-22 (pass 3) — the retail media plane

### 19. Retail's largest profit pool had no vocabulary in this knowledge base

Before this pass, **"retail media", "advertising" and "clean room" returned
zero hits across all eight files.** Nine cycles described retail as storefront,
catalogue and store — the cost side — and omitted the part that increasingly
pays for them. Vendor estimates for 2026 range from **~$25.5B to $200.4B**
depending on definition (see `intel/market.md`); either way it was missing
entirely.

This is the third consecutive pass to find a whole plane absent (pass 1: product
data; pass 2: the physical store). **The lesson is now a method, not an
accident: grep ~25-50 candidate domain terms against all eight files *before*
searching the web.** It cost one call and located this gap immediately. Terms
still returning zero after this pass, as candidates for the next one:
`last mile`, `route optim`, `cold chain`, `perishable`, `food waste`,
`recommerce`, `resale`, `circular`, `BNPL`, `accessib`/`WCAG`/`EAA`,
`virtual try-on`, `CLV`/`lifetime value`, `contact cent`, `warranty`,
`feature store`.

### 20. The money and the open-source floor are completely decoupled here

`retail media stars:>=50` returns **one** repo — a 2020 generic ML regression
tutorial. `retail media network stars:>=10` returns **three**, all Windows
DxDiag dumps. `clean room advertising stars:>=50` returns **zero**. Meanwhile
`ad server stars:>=200` returns **51**.

The generic adtech substrate is populated; **the retail-shaped layer does not
exist.** There is no Odoo of retail media. A retail media capability must be
*assembled* from permissive adtech and privacy primitives — which is both the
risk and the opportunity, and puts retail media on this KB's short list of
capabilities with no open-source floor, next to markdown/assortment
optimisation and shelf vision.

### 21. Agentic *advertising* arrived, and its standards contest is wildly asymmetric

Cycle 8 mapped agentic *commerce* (UCP, ACP, AP2, x402 — all Apache-2.0) and
concluded protocol neutrality beats picking a winner. Advertising now has the
same layer:

- **AdCP** (`adcontextprotocol/adcp`): Apache-2.0, **8610 refs**, commits on the
  day of this pass, governance documents (`CHARTER.md`, `IPR_POLICY.md`),
  transported over **MCP and A2A**, docs at v3.2.x after an Oct-2025 launch at
  v2.0.0. Working implementations exist (`prebid/salesagent`, Apache-2.0, alpha).
- **AAMP** (`IABTechLab/AAMP`): Apache-2.0, **5 refs**, **two files — `LICENSE`
  and `README.md` — one commit**, last touched 61 days before this pass.

Trade press frames these as rival standards dividing the industry. Stated
precisely: this measures **GitHub presence, not the existence of a
specification** — IAB Tech Lab publishes specs off-GitHub, so AAMP may exist as
a document. The decision-relevant version: **AdCP is buildable today and AAMP
is not**, and the AdCP FAQ states the two are **not wire-compatible**, so this
is a fork in the road rather than a layering choice. Prediction to score:
AAMP gains implementation code before **2027-05-22**, or it is not a
competitor.

### 22. The clean room is the one layer every retailer buys and nobody maintains

The four-step gradient in this plane (`repos/foundations.md`) ends in a hole:

| Step | State |
|---|---|
| SERVE IT (auction) | ✅ Prebid stack, Apache-2.0, commits within 0–4 days |
| SELL IT TO AN AGENT | ✅ AdCP + salesagent, Apache-2.0, alive, alpha |
| IDENTIFY IT (identity/consent) | ✅ UID2 operator + TCF, Apache-2.0, alive |
| PROVE IT (measurement) | ⚠️ **2 of 5** famous libraries alive |
| MATCH IT PRIVATELY (clean room) | ❌ **Zero maintained options** |

Every open-source data clean room found is dormant **752–1258 days**
(`PrivacyGo-DataCleanRoom` 752d, Snowflake quickstart 986d — and a demo, not a
product — `qascade/dcr` 1258d and AGPL-3.0). The **primitives** are alive and
permissive: `google/differential-privacy` (2d), `OpenMined/PSI` (63d),
`google/private-join-and-compute` (258d).

So the layer with the strongest vendor growth story — clean rooms at
$2.8B→$14.6B, measurement & attribution fastest at 22.6% CAGR (Dataintelo,
vendor) — has **no maintained open-source alternative at all.** Assemble from
primitives, don't fork a corpse: `compose/patterns.md` Pattern 14.

### 23. Two of five famous measurement libraries are alive; the listicles say five

Measured 2026-11-22: **`google/meridian` (2d) and `pymc-labs/pymc-marketing`
(0d) are alive.** `facebookincubator/GeoLift` is slowing (235d).
**`google/lightweight_mmm` (523d) is superseded by Google's own Meridian.**
**`facebookexperimental/Robyn` is dormant ~513 days** while 2026 commentary
still presents it as one of two "open-source giants" beside Meridian.

Start new measurement work on Meridian (Bayesian, geo priors) or
PyMC-Marketing (MMM + CLV + Bass diffusion in one library). Calibrate with
GeoLift while it lasts. Do not start on Robyn or lightweight_mmm.

### 24. Default branch ≠ `main`, and it corrupts both builds and liveness data

Two of this pass's repos have a default branch that is neither `main` nor
`master`:

- **`facebookexperimental/Robyn` → `accuracy/allocator_v2_fixes`** (a feature
  branch, last touched 2024-11-21). Default-branch tooling reports **731 days**
  dormant; `main` is **513 days**. A plain `git clone` yields non-release code.
- **`matomo-org/matomo` → `6.x-dev`** (development branch, alive 0d).

Both consequences matter: a client build gets the wrong code, and this KB's own
dormancy numbers get the wrong branch. **Resolve the default branch, then
measure `main`/`master` by name as well.** This pass made the Robyn error
first and caught it only by re-measuring.

### 25. The licence of a product is not the licence of its repository

Cycle 8 established that a short licence file is a pointer, not a licence
(Meilisearch: 468 bytes declaring `MIT AND OpenLDAP AND BUSL-1.1`). This pass
extends it twice:

- **Snowplow is three licences in one product.** `snowplow/snowplow` declares
  **Apache-2.0** (11359B), but **`stream-collector` and `enrich` — the two
  services you actually deploy — are under the proprietary Snowplow Limited Use
  License Agreement v1.1 (6637B)**, and the browser tracker is BSD-3. A team
  reading "Snowplow is Apache-2.0" mislicenses the core of a first-party data
  pipeline.
- **An empty licence file is not a licence.** `snowplow/snowplow` ships a
  **0-byte `LICENSE.md`** beside its real `LICENSE`. Tooling preferring the
  `.md` variant, or merely testing for a filename, reads an empty grant.

**Audit per deployed artefact, not per project.**

### 26. Two public licence claims were wrong, in opposite directions

- **UID2 is Apache-2.0.** The Trade Desk's own press release says the donated
  code would be **BSD-2**; `unifiedid.com` says Apache-2.0. Measured,
  `IABTechLab/uid2-operator/LICENSE` is the full **Apache-2.0** text, 11348
  bytes. **A press release is not a licence** — the fourth industry in which a
  vendor announcement misstated the licence of its own donated code.
- **OpenRTB has no licence at all.**
  `InteractiveAdvertisingBureau/openrtb` (222d) ships only spec markdown — root
  tree verified, no licence under eight candidate names on either branch. The
  substrate of all programmatic advertising is unlicensed. Implement from the
  spec; do not vendor the repo (the `bacen/pix-api` treatment from cycle 8).

### 27. The EMEA date cycle 8 recorded was real but its scope was too broad

Cycle 8 recorded a "transitional deadline of 2026-12-02 for systems already on
market". Refined from this pass's sources, **2026-12-02 binds providers of
systems that generate synthetic content and were placed on the market before
2026-08-02, and covers Article 50(2) in full — machine-readable marking and
detectability.** It does **not** bind deployers, systems that do not generate
synthetic content, or paragraphs 1, 3 and 4, which have applied since
**2026-08-02**. A further date, **2027-02-02**, requires providers to implement
a watermark-detection interoperability solution.

This matters for retail media because **AI-generated ad creative is synthetic
content.** It also matters as a method note: **this KB's own prior entries need
re-scoping, not just extending** — a date carried forward at the wrong scope is
a wrong fact with a correct number in it.

### 28. The keyword collision is a structural property of this sector, not bad luck

Cycle 8's flagship defect was a **Minecraft mod** (`2No2Name/hopperOptimizations`,
about in-game hoppers) shipped in `agents/top.md` as retail *inventory*
intelligence. This pass queried `retail media network stars:>=10` and got
`dovnel/Win-7`, `denman2328/Help` and `Camus777/Minecraft` — **DxDiag
system-information dumps from 2013–2015**, in which "Retail", "Media" and
"Network" all occur as ordinary Windows vocabulary. **Three of three hits,
every one plausible-looking in a results list.**

Retail's vocabulary is made of common English words, so keyword retrieval in
this industry has a structurally high false-positive rate. **The only defence
is opening every row before writing it.** Also recorded: `data clean room
stars:>=20` returns 18 hits of which **3 are real** (the rest are Android
"Clean Architecture"/Room-database apps, a news reader, a coin tracker), and
`incrementality stars:>=20` returns 952 and was **discarded as contaminated**.

### Source-quality notes for this section

- **Every repo claim** here was measured on 2026-11-22: `ls-remote` for
  existence and refs, bare `--depth 1 --filter=blob:none` clone for last commit
  date, `raw.githubusercontent.com` read for licence text with byte size
  recorded, `ls-tree` to prove absence. **Star counts are deliberately omitted**
  — `gh api repos/<slug>` is 403 for non-attached repos, so stars are not
  measurable through the available channel, and this KB has twice shipped
  fabricated star curves. An unmeasurable field is better left blank.
- **Every market figure** is vendor or trade research (WARC, EMARKETER, Grand
  View, Persistence, Mordor, Research and Markets, Dataintelo, Deloitte,
  McKinsey, Coresight, Bain, Criteo, Retail Economics) with differing scopes
  and undisclosed methods. Attributed inline, treated as directional.
- **LATAM's headline figures are co-produced with the market leader** (EMARKETER
  with Mercado Ads, which holds >50% share). Cited with the conflict named.
- **Regulation was searched per region and mostly not found.** EMEA has dated,
  statutory obligations. North America, APAC and LATAM returned **no citable
  retail-media-specific regulation**, and that is recorded as a gap in each
  regional section rather than smoothed over.

---

## Added 2026-11-23 — the returns & recovery plane

### 29. Retail's largest margin leak had no vocabulary in this knowledge base

Fifth plane, fifth time this has happened, and this was the biggest hole yet.
Before this pass `RMA`, `returns fraud`, `routing`, `BOPIS`, `takeback`,
`UFLPA`, `CSDDD`, `ESG` and `scope 3` were all at **zero mentions** across all
eight files, while `reverse logistics` had 2, `recommerce` 1, `resale` 1 and
`warranty` 1. Retail returns run at roughly **16% of sales (~$850B in 2025,
per Shopify)**.

The method that found it is now proven five times and costs about one tool
call: when the target KB already has same-day passes, **do not rewrite and do
not re-verify — grep ~25–60 candidate terms against the existing files before
touching the web.** The gap announces itself.

### 30. ⚠️ "Returns" is genuinely ambiguous *in this industry*, and it corrupted both channels in one pass

This is the most operationally important trend entry of the pass, because it
is a trap that produces confident, plausible, wholly wrong deliverables.

**It broke code search.** `returns management` → **3134 repos, zero
retail-relevant in the top 8** (portfolio analytics, library book lending).
`returns agent` → **2464 repos, zero relevant**, its 162★ top hit a Brainfuck
web app that *"returns your user-agent to you"*. And inside the KB's own
prose, a naive grep for "returns" scored **47 hits that were all false
positives** — phrases like *"the query returns 2 repos"* — while `RMA` scored
75 hits that were all the substring in *fo**rma**t*.

**It broke the industry sources too.** A KPMG APAC figure reads *"more than
half of retailers report returns exceeding 10% from AI initiatives"*. That is
**return on investment**. In a returns-reduction deck it is a factual error.

Cycle 8's trend #28 recorded that keyword collision is a structural property
of this sector. This extends it: **in the reverse-flow plane the collision is
semantic, not merely lexical, and it contaminates prose and prose-derived
statistics as readily as it contaminates repo search.** Search and quote
`RMA`, `reverse logistics`, `disposition`, `restocking`, `right of
withdrawal` — never the bare word.

### 31. The structural law, sixth confirmation — and the sharpest form it has taken: the mandated step is the empty one

Every plane in this KB has shown the same gradient: *format and geometry
problems are well equipped, judgment problems are not.* The reverse flow shows
it across six steps, and then adds a twist no previous plane had.

| Step | Nature of the problem | Open-source state |
|---|---|---|
| 1. PREVENT (fit prediction) | Judgment about one body | **Empty** — 73 repos, best 9★ unlicensed |
| 2. AUTHORISE (RMA) | Policy formatting | **One repo** — `mage-os/module-rma`, MIT, alive |
| 3. MOVE (reverse routing) | **Pure geometry** | **Abundant** — 8 permissive solvers, `or-tools` 14430★, all pushed this week |
| 4. GRADE (condition) | Perception, generic | Generic: **excellent** (`anomalib` 6416★ Apache-2.0). Retail-specific: **zero** |
| 5. DECIDE (disposition) | **Judgment + legal liability** | **Zero** — 22 repos, 0 relevant |
| 6. RECOVER / DETECT | Judgment + money | **~Zero** — `takeback trade-in` returns **0 repos** |

Step 3 is a solved problem with a 14430★ Apache-2.0 dependency pushed three
days before this pass. Step 5 — the adjacent step, in the same warehouse, on
the same unit — has **22 repositories worldwide and none of them are about
retail**.

**The twist: the empty step is the one the law now targets.** Since **19 July
2026**, ESPR Article 25 requires EU large companies to decide and evidence the
disposition of unsold apparel and footwear. The media pass found a three-step
gradient from *declare* (equipped) to *liquidate* (zero). This pass finds the
same shape with the legal obligation landing **precisely on the zero**. The
generalisable claim, now testable in the remaining industries:

> Open source equips the step that can be specified, and abandons the step that
> must be *judged and defended*. Regulation attaches to exactly the latter.
> Therefore: **the arrival of a mandate is a reliable predictor of an
> open-source vacuum, not of an open-source response.**

Corroborating counts from this pass alone: `extended producer responsibility`
→ **24 repos worldwide, max 1★**, for a regime in force across the EU; and
`right to repair` → 272 repos whose top results are *automotive*, 16 months
after a consumer-goods repair directive began applying.

### 32. The obligation is *typed*, and that is what makes it a build rather than a report

ESPR Article 25 does not merely forbid destruction. Sources are explicit that
**recycling an unsold garment counts as destruction while preparing it for
reuse does not**, and that derogations under **Delegated Regulation (EU)
2026/296** must be justified. So the disposition decision has a legal type
system: `reuse`/`repair` lawful, `recycle`/`destroy` restricted and
evidenced.

A cost optimiser cannot express that; a rules engine can. This is why the
right substrate is **Apache KIE / Drools** (Apache-2.0, 6344★, alive) rather
than a scoring model — and why the EMEA engagement is a compliance build while
the identical North American one is an optimisation build.

### 33. The one quantified "AI reduced returns" result in the world is European, and it came from the *equipped* step

Across every search in this pass, exactly one retailer-reported figure
connected AI to a measured fall in returns: **Zalando, attributing ~a fifth of
recent revenue growth to AI-driven personalisation and reporting a 7%
reduction in its return rate.** Note where that win was earned — at
**recommendation**, a step this KB already documented as well equipped — not
at the empty fit-prediction layer. Prevention pays, but it pays through the
tools that already exist.

Against it, the gap that funds the work: Retail Economics reports **95% of
European retailers using or testing AI in marketing and e-commerce and only
5% achieving scalable ROI**.

### 34. Returns fraud is the clearest "money without code" result in this KB

Demand: ~**9% of returns are fraudulent**, **85% of merchants already deploy
AI/ML against it**, and only **45% believe those tools work on their own**
(NRF / Happy Returns). Supply: `returns fraud` → **155 repos whose top six are
2, 6, 0, 0, 0 and 4 stars**, with the 6★ entry being credit-card fraud. The
graph-fraud toolboxes that listicles still recommend — `DGFraud` (766★),
`UGFraud` (134★) — have been **dead since April 2022**.

Only one live permissive piece exists and it is a **benchmark generator**,
not a detector: `SantanderAI/gen-fraud-graph` (Apache-2.0, 296★, 2026-10-01).
That is the correct shape, because returns-fraud data cannot legally or
commercially be pooled across retailers — so you generate, then benchmark.

An adjacent and newer surface: eMarketer, citing Chargeback911, reports
payment providers' tools are inadequate against AI-enabled chargeback fraud
**where autonomous agents are involved** — joining this plane directly to the
agentic-commerce plane of 2026-11-21.

### 35. ⚠️ Three new licence-verification failures, all of which would have produced wrong rows

Cycle 8 established that a raw-channel 404 is never by itself proof that a
licence is missing. This pass found three further failure modes:

1. **`LICENSE.TXT` — an uppercase *extension*.** Cycle 8's fix added lowercase
   `license.txt`. That still missed **`Project-OSRM/osrm-backend` (8237★)**,
   whose licence is in `LICENSE.TXT`. The probe must vary the case of the
   extension as well as the stem.
2. **The pointer licence file — a new category.** `valhalla/valhalla` (6481★)
   has a **44-byte** `LICENSE.md` whose entire content is
   `For license information see [here](COPYING)`. GitHub's API therefore
   reports **`NOASSERTION` / "Other"**, while `COPYING` is **plain MIT**. This
   is a false negative in the *permissive* direction — a licence gate or SBOM
   scan would reject a 6481★ MIT routing engine as unknown-licence. Cycle 8
   found the inverse with Chromaprint. **Rule: `NOASSERTION` means "read the
   file", never "no licence", and never "bad licence".**
3. **Rename vs deletion is distinguishable.** `git ls-remote` succeeding while
   `search/repositories q=repo:<slug>` returns **HTTP 422** is the signature of
   a **renamed** repository. `openvinotoolkit/anomalib` is now
   `open-edge-platform/anomalib` (6416★, Apache-2.0). Previous cycles treated
   `refs=0` as non-existence; this adds the complementary test.

And one liveness trap: **`apache/incubator-kie-optaplanner` (3512★) says in
its own description that the project "has moved."** The live repo is
`apache/incubator-kie` (6344★). Stars accumulate against history, not against
maintenance.

### 36. The licence shape inverts again — platforms copyleft, components permissive

In the store plane the platforms were permissive and the fiscal libraries
copyleft. Here it is reversed: the platforms carrying returns functionality are
**copyleft** (Odoo LGPL-3.0 with its verified `Repairs` app, ERPNext GPL-3.0
with its `Warranty Claim` doctype) while every component needed to build the
missing disposition layer is **Apache-2.0, BSD-2 or MIT** (`incubator-kie`,
`anomalib`, `or-tools`, `vroom`, `osrm`, `PyVRP`).

The practical reading: **configure the copyleft platform, own the permissive
decision layer.** The one standalone RMA component that can be re-licensed
into a client's closed product is `mage-os/module-rma`, MIT, 23★.

### Source-quality notes for this section

Every GitHub claim above is verified on 2026-11-23 — existence by
`git ls-remote`, metrics and SPDX by `search/repositories`, licence by
fetching the file and checking its byte count.

**Every non-GitHub figure in this section is search-result-derived and could
not be fetch-verified**, because both verification channels are blocked by
this session's network policy: `curl` returns `403 connect_rejected` from the
egress proxy and WebFetch returns `ENOTFOUND` for `eur-lex.europa.eu`,
`espratlas.com`, `modernretail.co`, `nrf.com`, `deloitte.com`, `emarketer.com`
and `planalto.gov.br`. This affects the Shopify return-rate figures, the
NRF/Happy Returns 9%/85%/45% figures, the Coresight, KPMG, Retail Economics
and Deloitte adoption numbers, the Zalando result, and **all statutory dates
including ESPR Article 25 and Directive (EU) 2024/1799**. They are attributed
in prose to their named sources and must be checked against the Official
Journal and the companies' own filings before entering a client deliverable.
**To make them citable, those hosts need to be added to the session's allowed
network domains.**

One dated figure is flagged in place rather than dropped: the **59%** "keep
it" adoption number is a goTRG survey of 21 retailers from the **2023**
holiday season — the most specific available, but three years old.

---

## Added 2026-11-23 (pass 5) — the price plane

### 1. This KB was wrong about retail pricing for four cycles, and the error had a shape

**[measured 2026-11-23]** Since cycle 8 this KB has repeated that *"retail price
optimisation: no credible open-source project exists"* and that
*"`product matching entity resolution stars:>=200` returns 0 results"*. Each
rested on **one** GitHub query. Re-measured across seven query families plus
direct `repo:` lookups:

- **Product matching is well equipped.** `splink` (MIT, 2594★, 2026-11-11),
  `dedupe` (MIT, 4531★, dormant since 2025-07-29), `zingg` (AGPL-3.0, 1275★,
  2026-11-03). And `entity resolution record linkage stars:>=500` **still returns
  zero** — a reproducible search false negative, the fifth measured in this KB.
- **Elasticity is well equipped.** `pymc-labs/pymc-marketing` (Apache-2.0, 1314★,
  pushed 2026-11-22) ships `customer_choice/bayesian_blp.py`, a Bayesian
  random-coefficients BLP model documented for **"the common Nielsen / IRI /
  retailer-scanner data shape"** returning full posterior cross-price
  elasticities, plus `MixedLogit` for individual-level choice. `pyblp` (MIT,
  297★, 2026-11-13) is the mature classical implementation.
- **The decision step is genuinely empty**, and that is the claim worth keeping.

**The transferable lesson is about *how* the error happened.** A single query
returning zero was written down as "nothing exists", then quoted by four later
sections of this KB as an established fact, then used to justify a build
recommendation. A measured zero is only ever a statement about a query. The fix
is cheap: before writing a gap, re-ask it two other ways and look up the three
libraries you would expect to exist by name.

### 2. The sharpest form yet of the structural law: not "no code" but "no grant"

**[measured]** Every repository that is *specifically* a retail price optimiser
**lacks a licence grant** — three of three:

| Repo | Stars | Last push | Licence file at root |
|---|---|---|---|
| [cvxgrp/elasticity-estimation](https://github.com/cvxgrp/elasticity-estimation) | 0★ | 2026-04-15 | **none** (9 filename variants checked on `main`) |
| [Azure/cortana-intelligence-price-optimization](https://github.com/Azure/cortana-intelligence-price-optimization) | 90★ | 2017-09-05 | **none** (checked on `master`) |
| [topprismdata/fashion-lifecycle-pricing](https://github.com/topprismdata/fashion-lifecycle-pricing) | 2★ | 2026-08-28 | **none** (checked on `main`) |

Meanwhile every *generic* layer such an optimiser would be assembled from —
`or-tools`, `cvxpy`, `Pyomo`, `scrapy`, `crawlee`, `changedetection.io`, `splink`,
`dowhy`, `EconML`, `causalml`, `pymc-marketing` — is permissive **and** alive.
The first is the Stanford/Boyd-group code for the April 2026 paper *Estimating
Price Elasticity Matrices*, algorithmically the best open answer to retail's
hardest pricing problem. It cannot be used. This is the same signature as pass 4's
RELOG finding (Argonne's reverse-logistics optimiser, no licence on any branch):
**research code solves the mandated-and-empty step, and research code is not
licensed.** Two industries, two planes, one pattern.

### 3. Four regions, four different legal objects attached to the same number

The clearest regional differentiation found on any plane in this KB. All dates
**search-derived, not fetch-verified** — non-GitHub hosts are unreachable from
this session (re-tested 2026-11-23).

| Region | The legal object | Hardest dated item |
|---|---|---|
| **North America** | **Who** gets the price — personalised/surveillance pricing | NY One Fair Price Act: sign-or-not by **2026-12-31** |
| **EMEA** | **What** the price is measured against — the reference price | **Digital Fairness Act proposal, 2026-11-11** |
| **APAC** | **Whether** the whole price was shown — drip/component pricing | Australia UTP Act commences **2027-07-01** |
| **LATAM** | **To whom** the money is split — decomposition | Senacon Portaria 61/2026, in force **2026-04-23** |

Three US states (Maryland 2026-04-28, Connecticut 2026-06-04 eff. 2026-10-01,
New Jersey with a **private right of action**) have banned personalised pricing;
New York requires disclosure; ~40 bills in 24+ states. **This inverts cycle 8's
"North America is the weakest-sourced region"** — regulatory weight turns out to
be a property of the *plane*, not the region. Re-measure it whenever the plane
changes, and do not carry a regional generalisation across planes.

**Engineering consequence:** these are four *projections of one immutable
price-event log*, and the projections do not substitute for each other. EMEA
needs `min(price)` over a trailing 30 days per variant × pricing context. NA
needs proof of the **absence** of per-consumer variation — a counterfactual the
EMEA ledger cannot answer, because it stores outcomes and not inputs. APAC needs
the total including every transaction-based fee **at display time**. LATAM needs
the money split **by recipient per transaction**. Pattern 22.

### 4. The only pricing duty with working open-source code is EMEA's, and it is one day old

[zanreal-labs/medusa-consumer-compliance](https://github.com/zanreal-labs/medusa-consumer-compliance)
(MIT, **0★**, pushed **2026-11-22**) implements the Omnibus 30-day lowest price,
unit prices, GPSR, the withdrawal function and the personalised-pricing
disclosure, for Medusa v2, with Polish member-state specifics and a documented
legal basis per rule. Its ledger design is the reusable part: every price a
customer could see, per variant and pricing context, from events plus an hourly
sweep plus backfill; **never edits a recorded price**; keeps ≥400 days; warns when
history is incomplete or a "reduced" price is not below the reference.

**Falsifiable prediction, recorded for 2027-05-23.** If the price-compliance
layer is a real market rather than one developer's weekend, then by that date
either this repo exceeds 150★, or an equivalent plugin exists for at least one
other permissive platform (Saleor, Odoo, Shopware, Spree, Bagisto). If neither
holds, price compliance is a consultancy deliverable, not a product, and this KB
should stop describing it as a platform gap.

### 5. The physical execution surface of dynamic pricing has no open source at all

Trade press reports tier-one and big-box retailers moving to **electronic shelf
labels**, and ESL momentum is named as a 2026 shift. **[measured]**
`electronic shelf label stars:>=5` returns **16 repos, every one a hobbyist
ESP32/e-paper project**: `rbaron/elink` (116★, **no licence**, dead 2022-08-04),
`tuanpmt/esp_epaper` (MIT, 21★, 2026-11-21 — a display driver, not an ESL system),
`Northstrix/Electronic-Shelf-Label-Management-System` (MIT, 9★, dead 2024-06-07).
A retailer that adopts dynamic pricing in-store buys the label network from a
vendor, full stop. This is the price plane's point of contact with the store plane
(pass 2), and it is empty on both sides.

### 6. "Pricing" is now a contaminated search term in three distinct ways

**[measured]** Cycle 8 warned that `ecommerce mcp` had been overrun by Claude
marketing/SEO skill packs. The pricing vocabulary has three separate collisions:

1. **Energy.** `dynamic pricing stars:>=100` returns **7 repos**, of which the
   live ones are electricity-tariff optimisers (`martinarva/dynamic_energy_cost`
   207★, `corneel27/day-ahead` 188★, `Akkudoktor-EOS/EOS` 1732★) plus crypto
   trading. Cycle 8 saw this under `price optimization`; it is the dominant
   meaning of "dynamic pricing" in open source.
2. **Agent skill packs.** `pricing engine stars:>=200` returns a Unity text engine
   (720★) and two marketing skill packs (580★, 243★).
3. **SaaS billing.** `revenue management stars:>=50` returns `getlago/lago`
   (AGPL-3.0, 10,910★) and `meteroid-oss/meteroid` (AGPL-3.0, 1,369★) — excellent
   metering and subscription-billing platforms that do not price merchandise, and
   both AGPL, so a careless pick is a licence problem as well as a fit problem.

**And a fourth, new in kind: collision *inside* a correct repo.**
`pymc-marketing`'s `mmm/price_response.py` matches a grep for *elasticity* and
prices a **delivered media unit** (auction bid-up, rate-card tiers) in the budget
optimiser — not a retail product. The retail module is
`customer_choice/bayesian_blp.py`. Cycle 8 shipped a Minecraft hopper mod as
inventory intelligence by matching a *repository* name; this is the same error
matching a *file* name inside a genuinely excellent dependency. **Read the
docstring, not the path.**

### 7. Market numbers on this plane are weak, and the strongest claim cuts against the hype

Provenance flagged in place rather than cleaned up:

- **"5–15% revenue uplift from dynamic pricing"**, attributed to McKinsey,
  traceable only to Brazilian vendor blogs. **Directional at best.**
- **89% of retailers using or assessing AI / 97% increasing investment** — NVIDIA
  survey, carried in this KB since cycle 2 and **dated 2025**.
- **95% of EU retailers using or testing AI vs 5% at scalable ROI** — Retail
  Economics via cycle 8. The 90-point delivery gap remains this KB's best
  single argument for a delivery partner.
- **The most useful claim found, and it is deflationary:** trade press (May 2026)
  reports that leading retailers use dynamic pricing mainly to **match
  competitors' price drops**, not to raise prices — and distinguishes that from
  surveillance pricing. Adjacent cautionary case: an airline publicly expanding
  generative-AI pricing from 3% to 20% of domestic flights drew sustained
  criticism. **The margin story is contested; the exposure story is not.**

---

## Added 2026-11-23 (pass 6) — the fulfilment plane

### 37. The open-source floor covers the mathematics and stops at the commerce

This is the sharpest form the structural law has taken in six passes. On the fulfilment plane the
*hardest computational problem* — routing a fleet of vehicles under time windows and capacity
constraints, an NP-hard problem with decades of literature — has at least six maintained solvers,
nearly all permissive (OR-Tools 14,430★ Apache-2.0; VROOM 1,924★ BSD-2; Timefold 1,879★ Apache-2.0;
jsprit 1,842★ Apache-2.0; PyVRP 734★ MIT; reinterpretcat/vrp 512★ Apache-2.0).

The *easiest-sounding* problem — "when will it arrive?" — has **7 repositories worldwide and none
above 1 star**. Printing a carrier label has **zero** repositories above 30 stars. Proving delivery
has zero.

The reason is not difficulty. It is that routing is a *problem* while promising is a *commitment*:
it binds an inventory position, a carrier contract, a cut-off time and a liability. Open source
produces solvers, not commitments. **Where the business carries the risk, the open-source floor ends
— and that is precisely where the margin is.**

### 38. ⚠️ UCP and ACP both type a delivery window, and the two windows are different events

Read directly from the specifications on 2026-11-23 (UCP at commit `c20aa35`, ACP at `7fdd78d`):

| Protocol | File | Fields | What the timestamp means |
|---|---|---|---|
| ACP | `spec/unreleased/openapi/openapi.agentic_checkout.yaml` → `FulfillmentOptionShipping` | `earliest_delivery_time`, `latest_delivery_time` | "RFC 3339 timestamp for earliest/latest expected **delivery**" — when the shopper receives it |
| UCP | `source/schemas/shopping/types/fulfillment_option.json` | `earliest_fulfillment_time`, `latest_fulfillment_time` | "Earliest/latest **fulfillment** date" — when the merchant fulfils it |

Both are `format: date-time`. Both sit on the shipping option a shopper chooses at checkout. A field
mapper written by name-similarity will map one to the other, and **the entire transit time silently
disappears from the promise** — an "arrives Tuesday" that is really "ships Tuesday".

UCP's catalog-level base type (`fulfillment_option_base.json`) carries no typed timing at all; its
arrival information lives in a free-text `description` whose own example is
`'Arrives Dec 12-15 via FedEx'`. So within UCP the *typed* field is a hand-off and the *rendered*
string is an arrival — the mismatch exists inside one protocol before any cross-protocol mapping.

ACP is richer here than its star count suggests: `FulfillmentOptionLocalDelivery` types a
`delivery_window` start/end plus a `service_area` radius, and `FulfillmentOptionPickup` types
`ready_by` and `pickup_by`. UCP types post-purchase tracking well — `fulfillment_event.json` requires
`occurred_at`, `type`, `line_items` and requires `tracking_number`/`tracking_url` once status is past
`processing`.

**Net:** an agent can follow a parcel after dispatch, and can read a promise before purchase — but
the promise does not mean the same thing on the two surfaces a merchant is most likely to sell
through. This is a correction to an assumption this pass started with (that the promise was untyped
prose); it is typed, and the problem is semantics, not absence.

*Falsifiable prediction, recorded for the next retail pass:* one of the two specs will add an
explicit arrival-vs-handoff distinction (a renamed field, a second timestamp pair, or clarifying
prose) within two cycles. If it has not, the mapping defect is load-bearing and worth a public note.

### 39. "Fulfillment" is a Dialogflow word — the third industry-term collision in this KB

`fulfillment agent stars:>=30` returns 5 repositories; **4 are Dialogflow webhook libraries**, where
"fulfillment" means the handler that satisfies a chatbot intent. After cycle 8's Minecraft hoppers
(inventory) and pass 4's `return` statements (refunds), the pattern is established: **retail's
operational vocabulary collides with software engineering's own vocabulary, and the search channel
cannot disambiguate.** Query with the physical noun (`vehicle routing`, `shipping label`,
`parcel tracking`, `eCMR`), never the business abstraction.

A second contamination confirmed: `supply chain agent stars:>=100` now returns an AI-security scanner
(`NVIDIA/SkillSpector`, 27,310★) and marketing skill packs above anything in logistics.

### 40. ⚠️ A README badge is not a licence — and `NOASSERTION` is not a verdict

Two failures in opposite directions, both caught by reading raw files:

- **`cargofy/ATLAS`** (20★) renders an Apache-2.0 badge linking to `LICENSE`. `LICENSE`, `LICENSE.md`,
  `LICENSE.txt`, `COPYING` and `NOTICE` **all 404 on the default branch**, and the API reports no
  licence. It is the only logistics-specific MCP server found, and it is unusable.
- **`valhalla/valhalla`** (6,481★) reports `NOASSERTION`. Its `LICENSE.md` is a 43-byte pointer —
  `For license information see [here](COPYING)` — and `COPYING` is 1,135 bytes of plain **MIT**.

Cycle 8's law was "a short LICENSE file is a pointer, not a licence." The complete rule is now:
**the licence is the file, and only the file.** A badge can promise one that does not exist; an API
flag can hide one that does. Both errors cost the same if written into a client proposal.

A third, from a public listing rather than a repo: **`openoms-org/openoms` is Elastic License 2.0**,
not MIT as libraries.io reports — source-available, and it forbids offering the software to third
parties as a managed service.

### 41. The APAC commerce protocols are Creative Commons, not open source

Every Western agentic-commerce standard this KB tracks is Apache-2.0 (UCP, ACP, AP2, x402). The two
APAC open-commerce specs are not open-source licensed at all:
**`beckn/protocol-specifications` is CC BY-NC-SA 4.0 (NonCommercial)** and
**`ONDC-Official/ONDC-Protocol-Specs` is CC BY-ND 4.0 (NoDerivatives)** — both confirmed by reading
the licence text ("The License Elements of this Public License are Attribution, NonCommercial, and
ShareAlike").

The reference implementations are permissive (`beckn/beckn-onix` MIT; Google's
`dpi-accelerator-beckn-onix` Apache-2.0), so the build path is clean. The rule: **build on ONIX; do
not vendor, fork or re-publish the spec text in a client deliverable, and do not publish a profiled
derivative of the ONDC spec.** Writing software to a spec is not copying the spec — but a slide deck
that reproduces it, or a repo that forks it, is.

Generalisable beyond retail: **a specification's licence is usually a documentation licence, and
documentation licences carry restrictions code licences do not.** Check the spec repo separately from
the implementation repo in every industry.

### 42. Algorithmic accountability toward the worker became a delivery requirement in all four regions

| Region | Instrument | Date | Obligation |
|---|---|---|---|
| EMEA | EU Platform Work Directive 2024/2831 | **transposition 2 December 2026** | Transparency on automated systems affecting work and pay; human review of automated decisions |
| North America | NYC DCWP delivery-worker rules | **enforcement January 2027** | No deactivation without just cause or bona fide economic reason |
| LATAM | Brazil PLP 152 (pending) + Senacon monitoring from April 2026 | in motion | Payment transparency; couriers demand an end to the apps' "caixa preta" |
| APAC | ONDC Open Delivery Protocol | in force commercially | Interoperability rather than labour law — the accountability is to the *network*, not the worker |

Three different legal theories — labour law, consumer protection, platform interoperability — produce
one engineering artefact: a typed, replayable record of why an automated system made a decision about
a delivery. This KB has recorded a region-specific compliance build five times; this is the first
obligation that is simultaneously live on three continents.

### 43. Europe has more freight regulation and less code than Brazil

The EU requires authorities to accept certified eFTI platform data from **9 July 2027**, and eCMR
adoption is advancing B2B. The open-source response: **one repository, zero stars, no licence file**
(`cargoffer/ecmr-mcp-skybridge`). Meanwhile Brazil's fiscal document for goods in transit (NF-e), its
carrier labels and its tracking are all covered under MIT in `codespar/mcp-dev-latam`.

Note the instrument distinction, which trade press routinely blurs: **eFTI is B2A** (information to
authorities) and voluntary for businesses; **eCMR is B2B** (evidence of the carriage contract).
9 July 2027 is an authority-acceptance date, not a corporate deadline. Several trade articles cite
2026 as the turning point; the Commission's own page does not.

### Source-quality notes for this section

- **Strongest sources this pass:** the specification files themselves (cloned and read at pinned
  commits), raw licence files, and `git ls-remote` for existence. Every repository claim above is
  re-checkable in under a minute.
- **Good secondary:** NBER working paper on Seattle's minimum pay standard (found reduced tips and
  task availability, no net earnings gain) — rare counter-evidence in a literature dominated by
  advocacy; NYC DCWP's own figures and rates; European Commission eFTI page.
- **Directional only:** McKinsey's €240–320bn European value estimate, TCS's 24% autonomous
  decision-making figure, Deloitte's 29%→76% APAC agentic adoption, Coresight's governance findings,
  Adyen's 42% Mexican AI-assistant figure. All consultancy or vendor surveys; cite as claims.
- **Unverified and labelled as such:** ONDC's own network-scale numbers (500M transactions, 200,000
  merchants); the status of Brazil's PLP 152 at time of writing; any claim of a nationwide US
  delivery-labour regime.
- **Not examined this pass:** China and Japan on this plane; US state-level delivery rules outside
  NYC and Seattle; air and ocean freight. Named here as gaps, not covered.

## Added 2026-11-26 (pass 7) — the merchandise planning, buying & trade-funds plane

### 1. The arithmetic is open; the retail chart of accounts is not [measured]

This is the structural finding of the pass, and it is measurable rather than argued. The *mathematics* of
merchandise planning is small and completely served by permissive open source: assortment choice,
shelf-space allocation and open-to-buy are all mixed-integer programs, and `google/or-tools`
(Apache-2.0, 14,462★), `coin-or/pulp` (MIT, 2,499★), `Pyomo/pyomo` (BSD, 2,566★) and `ERGO-Code/HiGHS`
(MIT, 1,954★) — **~21,500 stars, all pushed within the last four days** — implement it.

The *semantics* have no open implementation at all. Twelve named retail-planning artifacts exist and hold
**18 stars between them**; five have no license file; four have been dead five years or more; the
healthiest is a curated link list. What is scarce is not the solver. It is the definition layer: what an
open-to-buy is at retail versus at cost, how a size curve rolls up into a buy, how a vendor allowance is
accrued, claimed, deducted and settled.

This is the same law the media and healthcare passes recorded — the format layer is equipped, the
judgment layer is empty — and this plane is its cleanest instance yet, because here the two layers are
*adjacent*: the open solver is one function call beneath the missing definitions.

### 2. Trade promotion is the hardest zero in this knowledge base [measured]

Every trade-promotion repo that exists, with its star count:
`Enterprise-DNA-OS/trade-promotions-for-claude-code` **0**, `RSM-D365-Sales/trade-pro` **0**,
`dipayan/trade-promotion-management-blockchain` **0** (dead since 2018),
`subhasundardass/TradePlus` **0** (and it is a marketplace app, not TPM at all).

**Literal zero across the whole category.** Trade spend is among the largest line items in consumer-goods
retail, routinely in the high single-digit percentages of gross sales, and the open-source world has
produced nothing anyone has starred once. Only one of the four even carries a usable license (MIT).

### 3. Half the plane is legally unusable, not merely immature [measured]

Five of the ten tools and agents in this plane have **no license file** — confirmed by control request,
not inferred from a 404: `astrodataus/open-to-buy`, `RSM-D365-Sales/trade-pro`, `hesamuel/planogram`,
`mraisback/supply-chain-agent`, `shiva-shivanibokka/Supply-Chain-Demand-Agent`. No grant means all rights
reserved. The usual move of "borrow the demo for the prototype" is not available here, which raises the
real cost of entering this plane above what the star counts suggest.

### 4. The GitHub API license field cannot be trusted at this layer [measured]

Four of the repos worth writing into this KB returned `NOASSERTION` from the API and **all four resolved
to a usable license on reading the file**: PuLP → MIT (`LICENSE`), Pyomo → BSD (`LICENSE.md`), frePPLe →
MIT core (`COPYING`), Odoo → LGPL-3.0 (`LICENSE`). A `NOASSERTION` here means "the scanner could not
parse it", not "there is no license" — and the inverse error is equally live, since five repos with no
grant at all also surface as a blank field. **Both directions require reading the file.**

### 5. frePPLe's dual license is the most useful nuance in the plane

`frePPLe/frepple` (787★, pushed 2026-11-26) states in `COPYING`: dual licensing, free of charge under the
MIT License, with a commercial license from frePPLe bv for *additional functionality and professional
support*. The MIT grant over the public repository is genuine and Globant can build on it — but a client
promise must be scoped to what the open repo actually contains, because the paid tier is where some
planning functionality lives. This is the only open planning spine in the plane, so getting this boundary
right matters more than it would elsewhere.

### 6. Curated lists are appearing faster than code — read it as demand, not noise [measured]

Four curated resources for this plane were created or refreshed in the six weeks to 2026-11-16
(`Awesome-Retail-Assortment-Planning` MIT 6★, `Awesome-Retail-Merchandising-Cloud` MIT 0★,
`Awesome-Consumer-Goods-CRM` MIT 0★, `kishorkukreja/awesome-supply-chain` MIT 102★). People are actively
trying to map this space; nothing is being built in it. The healthiest of the four ships **agent skills**
rather than links, including a planogram-optimization skill — the first sign of the plane being packaged
for agents at all.

### 7. Attention is at the checkout, not the buying office [measured]

`google-agentic-commerce/AP2` alone holds 3,286★ under Apache-2.0, and the agentic-commerce protocol
layer (ACP, AP2, UCP) is well-funded, well-starred and permissive. The buy side of the same industry
totals 42 stars. The sell side got three standards in a year; the buy side has not had a maintained
implementation since 2024. For a services business this asymmetry is the opportunity, not the problem.

### 8. Where the regional reporting is thin, and saying so [informed gap]

Searched per region this pass. **The desert is global, not regional:** no region has an open merchandise
planning or trade-funds implementation, which means this gap is not a localization problem and cannot be
closed by picking a different market. Regulatory coverage specifically:

- **North America** — searched; little on AI regulation in retail surfaced beyond the finding that
  governance lags deployment. **No federal AI statute shaping retail AI in 2026 was identified.** Gap.
- **EMEA** — the EU AI Act is the one real statutory driver, but sources disagree on scope and timing
  (transparency duties for AI-generated content from August 2026; key provisions enforced 2 August 2026).
  **Verify against the official text before quoting dates to a client.**
- **APAC** — Singapore's voluntary, accountability-based approach is documented. **No specific current
  retail-AI regulation for China, Japan or Australia was found.** Gap.
- **LATAM** — **no national AI law specific to retail surfaced in any searched market.** The one
  regulatory reference found was GDPR invoked as a *benchmark* by a payments vendor, which is not a LATAM
  rule. Treat LATAM retail AI regulation as unresearched by this pass, not as absent.

## Added 2026-11-28 (pass 8) — the fresh & perishable food plane

### 1. A near legal deadline produces open-source tooling faster than a profit opportunity does [measured]

This is the pass's main claim and it is testable. Hold the industry, the data and the difficulty roughly
constant and vary only *whether a date is attached*:

| Step in the fresh plane | Incentive | Open source found (2026-11-28) |
|---|---|---|
| EUDR plot geolocation | **Legal, 30 Dec 2026 — 32 days away** | **4 real tools**, 1 fully permissive (Apache-2.0), 3 touched in the last 3 weeks, 1 co-built with the European Forest Institute |
| Encoding the date on the pack | Standards (GS1) | 2 Apache-2.0 libraries from the standards body, maintained |
| Cold-chain temperature proof | Food safety, **US deadline moved to 2028** | Hobby firmware only; best licence dormant since **2023-08-27** |
| The markdown decision | **Pure profit, no deadline** | **0 usable.** 5 of 6 repos have no licence file; the licensed one died **2017-12-07** |

The markdown decision is the step where money is unambiguously on the table — waste against gross margin,
every day, per lot — and it has **nothing adoptable**. EUDR has no revenue attached at all and has four
tools, one of them pushed two days before this measurement. **Deadlines coordinate volunteers; margin does
not.** Margin opportunities get built privately and stay private, because the build *is* the advantage.

**Falsifiable prediction, for the next pass on retail to check:** if this holds, the FSMA 204 slip to
**2028-07-20** should keep US food-traceability tooling thin through 2027, while **EUDR** tooling keeps
accumulating into Q1 2027 and then flattens once the date passes. If instead FSMA 204 tooling appears during
2027 with no date pressure, this claim is wrong and should be struck.

### 2. The content law is non-monotonic, for the third time, and the drop is a licence drop [measured]

DESCRIBE (~11,800★) → ENCODE (75★, Apache-2.0, alive) → TRACE (Apache-2.0 generic layer alive, **food
layer unlicensed and six years dead**) → MONITOR (hobby) → DECIDE (**0 usable**). Step 2 is healthier than
step 3. Pass 5 of this KB read a three-step version as a smooth decline and that reading was wrong; media-kb
pass 9 found the same non-monotonicity in recorded music. **Three industries, same shape: do not estimate a
plane by assuming it thins downstream, and expect the collapse to be about licences rather than difficulty.**

### 3. The seafood traceability standard's own repo is unlicensed and abandoned [measured]

`loamCode/GDST` — behind GDST 1.2, which defines seafood KDEs/CTEs in EPCIS XML — has **no licence file
under ten spellings**, no SPDX id, 6★ / 5f, last commit **2020-11-11**, and sits under a *personal account*
rather than an organisation. Meanwhile the generic layer it builds on (`openepcis/openepcis-core`,
Apache-2.0) was pushed on the day of this pass. **A standard can be live as a document and dead as code**,
and this KB's pass-6 rule — check the spec repo separately from the implementation repo, in every industry —
now has its clearest instance: here the "implementation" of the spec *is* the spec's repo, and it is neither
licensed nor maintained.

### 4. `NOASSERTION` was wrong in 4 of 5 cases, and 80% is the number to quote [measured]

Pass 6 established "NOASSERTION is not a verdict". Quantified this pass: of five repos GitHub reported as
`NOASSERTION`, the file showed a real licence in **four** — `foodcoops/foodsoft` AGPL-3.0 (34976 B),
`borgels/mcp-server-fooddata-dk` **ISC** (3768 B — it hid a *permissive* licence, i.e. the error loses
usable repos as well as adding unusable ones), `afkzonagroup/plotline` AGPL-3.0 (35126 B),
`Vortx-AI/eudr-plugin` Apache-2.0 (953 B). Only one was genuinely unlicensed. **The licence is the file and
only the file**, and the API flag is wrong four times out of five at this layer.

### 5. A permissive licence can be scoped to a wrapper around a closed engine [new shape]

`Vortx-AI/eudr-plugin` carries a genuine Apache-2.0 file whose closing paragraph restricts it to "the plugin
manifest, the skills, and the MCP server declaration" and states that the eudr.dev runtime behind them **is
closed**. Not a badge pointing at nothing (pass 6), not a flag hiding a licence (above) — an honest,
accurate, permissive licence that conveys nothing of value. **MCP servers are the shape where this is
hardest to see**, because the manifest and tool declarations are exactly the part that gets open-sourced.
Ask what runs behind the tool declaration before adopting any permissive MCP server, in any industry.

### 6. The public dataset is what produces an agent tier [measured]

Fresh food has **eight** third-party Open Food Facts MCP servers, five permissively licensed, two committed
to within five days of this pass. Pass 7's buying/planning plane had seven agent repos, 42 stars total,
three unusable. The difference is not maturity or money — **it is that Open Food Facts exists and the buying
office has no public dataset**. Where a client plane has an open reference dataset, expect a usable agent
tier and wrap it; where it has none, expect to build the data layer first and budget for it.

### 7. Regulatory direction split by region this pass, and the split is the opposite of the usual story

**North America retreated while EMEA held.** FSMA 204 moved from 2026-01-20 to **2028-07-20**, with a
November 2025 Appropriations Act directing FDA not to enforce before that date — a **2.5-year** slip.
EUDR's application date for large and medium operators survived two delays and a simplification review
(published 2026-05-04, architecture unchanged) and stands at **2026-12-30**. APAC moved *forward* on a
longer clock: China's **GB 7718-2025** takes effect **2027-03-16**, India's FSSAI labelling amendment was
notified 2026-03-24 and applies **2027-07-01**. LATAM is the nearest-term of all: Brazil's ANVISA
regularization deadline under RDC 843/2024 fell on **2026-09-01**, already past. **The common assumption
that LATAM lags on regulation is wrong again** — this is the fourth consecutive retail pass to find that,
and here LATAM's binding date arrived *before* every other region's.

### 8. Where this pass's reporting is thin, and saying so [informed gap]

- **APAC** — found China and India with dated primary-ish detail. **Japan, South Korea and Australia
  returned nothing on food date-marking or traceability** in this pass's searches. Treat as unresearched,
  not as absent.
- **Mexico** — NOM-051 phase 3 is reported as **2028-01-01** by most 2026 sources (a DOF accord of
  2025-07-31 having extended phase 2 to 2027-12-31), but at least one source still asserts 2026-01-01.
  **Sources directly contradict each other**; the underlying `PROY-NOM-051-SE/SSA1-2025` is still a draft.
  Confirm in the DOF before quoting a date to a client. No Mexican *traceability* rule surfaced at all.
- **Source quality, stated once:** FSMA 204's 2028 date, ANVISA's RDC 724/2026 food-service record-keeping,
  and the FSSAI effective dates all come from **trade and consultancy secondary sources**, not the Federal
  Register, ANVISA's own text or the FSSAI gazette. The EUDR dates are corroborated by the Commission's own
  environment page. Weight them accordingly.
- **Not examined:** halal/kosher certification chains, wet-market and informal retail, wine and spirits
  excise traceability, and the whole of Africa outside EUDR's producer-country scope.

---

## Added 2026-11-29 (pass 9) — the search, discovery & relevance plane

### 1. Retail's highest-intent surface had no vocabulary in this knowledge base [measured]

Before today, across 7,642 lines: `typesense` 0, `solr` 0, `lucene` 0, `vespa` 0, `elasticsearch` 0,
`rerank` 0, `learning to rank` 0, `autocomplete` 0, `synonym` 0, `zero results` 0, `search relevance` 0,
`query understanding` 0, `search merchandising` 0, `facet` 0. The only search terms present were `qdrant`
and `meilisearch`, filed as RAG plumbing for a recommender.

This is the ninth plane in a row where the census found a hole, and the pattern in *which* holes appear is
now itself a finding: this KB reliably covered what retail **sells** (catalogue, price, parcel, plan) and
reliably missed what the shopper **does**. Pass 2 found the same thing about the store, pass 3 about
advertising. **Write the census before the search, every time** — nine for nine.

### 2. Popularity anti-correlates with permissiveness, and this is the first plane where it is monotone [measured]

Ten search engines, licences read by bytes, ordered by stars:

| Stars | Engine | Licence |
|---|---|---|
| 78,809 | elastic/elasticsearch | AGPL-3.0 **or** SSPL-1 **or** ELv2 (x-pack: ELv2 only) |
| 27,187 | typesense/typesense | GPL-3.0 |
| 22,678 | xerj-org/xerj | Apache-2.0 — **but proprietary model crates in the release binaries** |
| 14,085 | opensearch-project/OpenSearch | Apache-2.0 |
| 12,107 | manticoresoftware/manticoresearch | GPL-3.0 |
| 9,572 | paradedb/paradedb | AGPL-3.0 |
| 7,203 | vespa-engine/vespa | Apache-2.0 |
| 4,778 | infiniflow/infinity | Apache-2.0 |
| 4,080 | timescale/pg_textsearch | PostgreSQL License |
| 1,710 | apache/solr | Apache-2.0 |

The four most popular are non-permissive; three of the four least popular are permissive. Every previous
pass of this KB reported retail's platform layer as *unusually permissive* (trend #4, pass 1). **That
finding does not generalise to infrastructure, and this plane is where it breaks.** A consultancy that
learned "retail open source is permissive" from the platform layer will mis-advise on the engine layer.

### 3. The most-recommended "open source Algolia alternative" is GPL-3.0, and nobody says so [measured]

`typesense/typesense` describes itself as "Open Source alternative to Algolia + Pinecone". Its LICENSE.txt
is **35,148 bytes of the full GNU GPL v3 text**, read this pass. Every comparison article found in this
pass's web searches called it simply "open source". For a retailer self-hosting it that is fine; for anyone
embedding or redistributing it, it is the difference between a build and a legal review. The same trap
exists one layer along at `manticoresoftware/manticoresearch` (GPL-3.0, 12,107★).

### 4. Elasticsearch is triple-licensed and the GitHub API cannot tell you [measured]

`license.spdx_id` → `NOASSERTION`. The 669-byte LICENSE.txt says the default throughout the repo is a
triple licence — **AGPL-3.0-only, SSPL-1, or Elastic License 2.0** — overridable per file header, and that
ELv2-only code "is found only in the x-pack folder". x-pack is where much of the ML and semantic-search
functionality lives, and ELv2 forbids offering the product as a managed service.

Pass 8 established that `NOASSERTION` was wrong in 4 of 5 cases. Here it is not *wrong* so much as
**incapable**: no single SPDX identifier can express "triple-licensed with per-file overrides and a
differently-licensed subdirectory". **Treat `NOASSERTION` on a large vendor-backed repo as a signal that
the licence is structurally complex, not merely unrecorded.**

### 5. A permissive licence can be scoped to a wrapper around a closed engine — second consecutive pass [new shape, confirmed]

Pass 8 recorded this shape (permissive wrapper, closed engine) on the food-data plane. It reproduced here
within one pass: `xerj-org/xerj` (22,678★) carries a byte-verified 11,357 B Apache-2.0 LICENSE, and its own
README states the **XERJ Query-1 model crates shipped in the release binaries are proprietary and not in
the public source**. Build from source: Apache-2.0. Ship the release binary: something else.

Two passes, two industries, two independent instances. **This is now a shape to probe for by default:
when a repo's licence is permissive but its value is a model, check whether the model ships in the
repository or only in the binary.**

### 6. The one step the law names is the one step with zero implementations — seventh confirmation, sharpest form [measured]

The six-step gradient (`repos/foundations.md`): UNDERSTAND → RETRIEVE → RANK → JUDGE → MERCHANDISE →
**DISCLOSE**. Steps 1–5 are all buildable today with permissive or copyleft-but-real code. Step 6:

- `ranking transparency disclosure platform stars:>=5` → **0**
- shortened to `ranking transparency` → 57 results, **zero implementations** — the only on-topic artefacts
  are an MIT academic replication package (4★, dormant since 2024-01-23) and Brave's unlicensed web-search
  Goggles (786★)

And step 6 is required, in writing, in two regions:

- **EMEA — P2B Regulation (EU) 2019/1150 Article 5.** Intermediation services must set out in their terms
  the *main parameters* determining ranking and the *reasons for their relative importance*; search engines
  must publish the same in a plain-language, publicly available description; and where paid remuneration
  can influence ranking, that and its effects must be described. Recital 24 defines "main parameter"
  broadly — general criteria, processes, algorithmic signals, **and demotion mechanisms**. Article 5(2)
  expressly requires the description to be kept up to date.
- **EMEA — DSA Article 27(2), tightened by a court this year.** The **OLG Bamberg** held that a marketplace
  must disclose not merely the main recommendation parameters but their **weighting**, and where the
  weighting is variable, the *method* by which it is determined. A help page listing factors without their
  relative importance does not satisfy Article 27. Article 38 separately requires VLOPs to offer at least
  one recommender option not based on profiling.
- **APAC — China.** The 2022 Algorithm Recommendation Provisions established a filing regime covering
  search and ranking algorithms (the public registry shows only name, filing number and primary use —
  logic and parameters are not published). On top of that, 2026 brought Pricing Conduct Rules reported
  effective **2026-04-10** that make it unlawful to use traffic restrictions, **search-ranking demotion**
  or algorithmic penalties to force merchants into predatory or exclusive pricing; and multi-agency
  guidelines (Mofcom, SAMR and seven others) under which platforms must give regulators "necessary data"
  on their algorithms, must not use price as the sole core ranking factor, must label bidding-ranking
  placements as advertising, and must inform merchants of ranking rules.
- **APAC — India.** The Consumer Protection (E-Commerce) (Amendment) Rules 2026 reportedly require
  marketplaces to list ranking factors **from most to least important** and to label every paid placement
  on all devices.

**The asymmetry to take to a client:** an EMEA or APAC marketplace has a legal duty to explain its ranking,
and there is no open-source component anywhere that produces the explanation or the audit record behind it.
That is Pattern 38.

### 7. Choosing the permissive engine means giving up the only open query-understanding layer [measured]

`querqy/querqy` (Apache-2.0, 201★, pushed 2026-11-23) is the **entire** open query-understanding layer for
commerce — synonyms, rewriting, boost/bury rules. `query understanding ecommerce stars:>=20` → **0**
otherwise. Querqy is Java and binds to Solr and Elasticsearch/OpenSearch.

So the two attractive permissive options pull in opposite directions: **OpenSearch/Solr keeps Querqy;
`timescale/pg_textsearch` (PostgreSQL licence, 4,080★, pushed 2026-11-29) drops the second datastore but
also drops Querqy**, leaving query rewriting to be built. No vendor comparison states this trade-off,
because no vendor sells both halves. It is the first architectural question to ask on this plane.

### 8. The evaluation step improved this year, which is rare in this KB [measured]

Normally this KB records layers decaying. Here the opposite: `opensearch-project/search-relevance` (16★,
Apache-2.0, pushed 2026-11-24) and `opensearch-project/dashboards-search-relevance` (31★, 2026-11-18) are a
**first-party relevance workbench inside the engine project itself** — judgment sets and A/B experiments as
a platform feature rather than a consultancy's side tool. Meanwhile the previous standard,
`SeaseLtd/rated-ranking-evaluator` (197★), has been dormant **12 months**, and `o19s/quepid` (349★) was
pushed 2026-11-28.

**Method consequence:** on this plane a 16★ repo is newer and healthier than a 197★ one. Read push dates,
not badges — the ranking by stars would invert the truth.

### 9. Agents are arriving at retail sites and cannot search them [measured + sourced]

Adobe Analytics reports AI-referred traffic to US retail sites up **127% year over year for 1–22 November
2026**, after +393% in Q1 2026 (March alone +269%), with AI-referred traffic converting ~42% better than
other traffic (March 2026) and adding to cart at +28% (July 2026, having peaked at +52% in April). Adobe's
panel is described as over one trillion visits to US retail sites.

Against that: `MCP server product catalog search stars:>=50` → **0** and
`shopping agent product discovery stars:>=100` → **0**. The agentic-commerce protocols this KB covered in
pass 1 let an agent *check out*; nothing open lets it *browse or search* a catalogue. Adobe's own reporting
flags that a share of US retail content is not fully readable by the models generating this traffic.

**Confidence note, because the direction matters more than the number:** a German university study cited
second-hand in this pass's searches puts ChatGPT's share of retail traffic at **under 0.2%**, which is in
direct tension with the Adobe growth narrative. Both can be true — a small base growing fast — and a
client deck that quotes +393% without the base is misleading. Quote the direction; quote the base alongside
it or not at all.

### 10. Regulatory direction split by region again, and North America is the empty one [informed gap]

Pass 8 noted a regional regulatory split. On this plane the split is sharper and the *shape* is new: EMEA
and APAC both impose ranking-disclosure duties, and **North America imposes essentially none**. The
anchor found for the US is a **2002 FTC closing letter** recommending that paid rankings be clearly
distinguished from unpaid results. No 2026 federal rulemaking and no state ranking-disclosure statute
surfaced in this pass's searches.

This matters commercially in the opposite direction from the usual story: the compliance-driven search
build is an **EMEA and APAC** product, and selling it into North America means selling it as governance and
litigation-risk reduction, not as compliance.

### 11. Every "bad search costs you money" figure in circulation is vendor-produced [informed gap]

Searched specifically for a defensible baseline. What exists:

- Optimizely: a controlled retail test redirecting zero-result queries to recommendations, **+2.11% CTR,
  +2.74% revenue**. A real experiment, single vendor, single retailer.
- Lucidworks: a top-five retailer, zero-result queries **−91%**, search-influenced orders **+30%**. Vendor
  write-up, no method published.
- Google (2023): **80%** of global customers say they leave a site after an unsuccessful search. Survey.
- An uncited "**$300 billion** lost annually in the US to bad online search" figure, vendor-produced, no
  method.

**No peer-reviewed or independent measurement of a baseline query-understanding failure rate across
retailers was found.** The honest move in a proposal is to measure it on the client's own search logs in
week one — the zero-result rate and the null-to-exit rate are both cheap to compute and neither needs a
vendor's number. Do not put the $300B figure in a deck.

### Source-quality notes for this section

- **Byte-read, reproducible:** every licence in this pass (669 B Elasticsearch, 35,148 B Typesense,
  35,149 B Manticore, 34,523 B ParadeDB, 910 B pg_textsearch, 10,364 B elasticsuite `LICENCE.md`,
  11,357 B XERJ, and the Apache/MIT files for the rest), every star count and push date (one
  `search/repositories` call each, so the two cross-check), and every measured zero.
- **Primary-ish legal:** P2B Article 5's text and Recital 24 are quoted consistently across a peer-reviewed
  article (Springer *IIC*, 2025), a national regulator's implementation guide (Czech CTU) and a law-firm
  commentary. Solid.
- **Secondary, flagged:** the **OLG Bamberg** DSA ruling reaches this KB through a law-firm note, not the
  judgment text. The **China** Pricing Conduct Rules date (2026-04-10) and the multi-agency guidelines come
  from trade press (MLex, BRICS Competition) and commentary, not the Chinese-language originals. The
  **India** 2026 amendment rules come from two Indian law-firm blogs. The **CRD Article 6a** wording was
  *not* verified against the Official Journal and is cited here only as a parallel duty. One source claimed
  a DSA Article 27 profiling opt-out for all platforms; other sources tie that to Article 38 and VLOPs
  only — **the narrower reading is recorded.** Verify any of these against primary texts before putting a
  date in a contract.
- **Vendor/consultancy, directional only:** Adobe's traffic percentages; Coresight's survey of 100 North
  American retail executives (2–4 September 2026); Ramp's 49%-of-US-retailers-with-paid-AI-subscriptions
  (August 2026, up from 11% two years earlier); McKinsey's €240–320bn; TCS's 24%; Deloitte's 29%→76%;
  Adyen's 42% Mexico figure; Google Cloud/R/GA's 80%.

---

## Added 2026-11-29 (pass 10) — the packaging EPR, fee & material-reporting plane

Plane chosen by a bounded vocabulary probe of this KB **before any web search**: `EPR` 1, `deposit return`
0, `DRS` 0, `eco-modulation` 0, `recycled content` 0, `circularity` 0, `recyclability` 0, `LCA` 0,
`openLCA` 0, `Brightway` 0, `PCF` 0, `CSRD` 0, `landfill` 0, `Triman` 0, `SB 54` 0 — measured against
`ESPR` **22**, `DPP` **20**, `repair` **25**, `reverse logistics` **14**. The KB held the product's
*identity* and its *afterlife* and had never looked at **who pays for the packaging**.

### 1. A deadline produces code from whoever must OPERATE the scheme, not from whoever must COMPLY with it [main finding, falsifiable]

This is a **correction to pass 8's thesis**, not a confirmation of it. Pass 8 claimed "a near legal deadline
produces open-source tooling faster than a profit opportunity does," evidenced by EUDR. Packaging EPR is the
cleanest possible test: hard dates in **all four regions**, a mandatory annual filing, and arithmetic that
is pure software. The thesis predicts healthy producer-side tooling. **It is not there.** What is there
instead:

| Who faces the duty | Open-source output, measured 2026-11-29 |
|---|---|
| **The state operating the scheme** (UK/DEFRA) | **110 repos**, 44 pushed in 30 days, fee engine **336,915 lines of C#**, OGL v3, committing *the day of this pass* |
| **The producers who must comply** (EU PPWR, 7 US states, India, Brazil, Chile) | **one** Apache-2.0 platform at **0★** whose compliance core is **19 lines**, plus one 3★ AGPL Frappe app and two unlicensed Indian scripts |
| **Nobody's duty — the science** (LCA, ~20 years old, no deadline) | openLCA **273★** MPL-2.0, Activity Browser **211★** LGPL, Brightway components BSD-3 — **three of them pushed the day of this pass** |

**Ratio: the regulator's fee engine is ~17× the line count of the entire community compliance platform, and
~10× its `.mjs` source.** The deadline-free scientific substrate is healthier than the deadline-driven
compliance layer. So the mechanism is not "deadlines coordinate volunteers" — it is that **a party who must
*run* a scheme ships code, because the scheme IS software; a party who must *file* into a scheme keeps its
filing private, because the filing is commercially sensitive and the advantage is in not sharing it.** EUDR
fitted pass 8's story only because EUDR pushes data collection onto *suppliers*, who gain from a shared
tool; EPR pushes fee calculation onto *the state*, which publishes.

**How to falsify this:** find a jurisdiction where the *producer* side of a dated packaging duty has
produced a maintained, licensed, multi-contributor tool while the regulator published nothing. If that
exists, this is wrong. **Prediction recorded for the next retail pass:** the first usable EPR automation to
appear will wrap **DEFRA's public APIs** rather than any producer's filing pipeline.

### 2. The UK government is the largest open-source EPR vendor in the world and no licence filter can see it [measured]

`org:DEFRA`: **110 repos** matching `epr`, **99** named `epr*`, **44 pushed in the last 30 days**,
`epr-frontend` and `epr-backend` both committed **2026-11-29**. Licence: **Open Government Licence v3**,
declared in a **329–339-byte `LICENCE` file** — British spelling, and a *pointer* to the National Archives
rather than the licence text. **Every single one reports `NOASSERTION` on the GitHub API**, because OGL v3
is not an SPDX identifier GitHub detects. OGL v3 permits copying, adaptation and **commercial
exploitation** with attribution.

**Three defects this KB already recorded all fire on the same file**: pass 8's British-spelling name list,
pass 8's "a short LICENCE is a pointer", and the `NOASSERTION`-is-80%-wrong rule. A
`MIT OR Apache-2.0 OR BSD` filter discards the largest body of working EPR code in existence.
**Generalise to all twelve industries: government estates are systematically invisible, and the legal KB's
`org:hmcts` finding (1,827 MIT repos) was the same phenomenon wearing a licence GitHub *can* read.**

### 3. The repo carrying the stars is frequently not the repo carrying the code — twice in one pass [measured]

- `brightway-lca/brightway2`: **147★, 19 months stale** (2025-04-10), on `master` — while `brightway2-calc`
  (28★), `-data` (22★) and `-io` (44★) are on `main` and pushed within 11 days. **The metapackage holds 5×
  the stars of its live components.**
- `apache/ofbiz`: **804★, `pushed_at` 2020-04-27** — a mirror. The project is `apache/ofbiz-framework`,
  **1150★/773f, pushed 2026-11-28**.

Both would be scored dead by a star-ranked, date-filtered sweep. **Rule: before declaring a project dead,
look for a `-framework`, `-core`, `-calc` or `-main` sibling, and check which branch is default.** Pass 8
warned that stars track consumer attention; this is the sharper version — **stars accumulate on the name,
maintenance happens on the component.**

### 4. A non-open licence on a standards document does not block a commercial implementation [new licence shape]

`wbcsd/data-exchange-protocol` (the PACT Network spec, 29★) carries a **bespoke, non-OSI, 15,868-byte**
licence. Reading it rather than its badge: §2.1 permits reproducing and sharing **the spec itself only
`Non-Commercially`**, but §2.1(d) separately permits sharing a **"Separate Derivative"** — §1.8 defines
this as *"a software program … that uses or implements the information included in the Licensed Material
without including, displaying, or performing the Licensed Material"* — **commercially.** So you may not
resell the document; you may build and sell a conformant implementation, with an attribution notice (§3.2).
**Two teeth: §3.3 lets the Licensor demand that attribution be removed or changed on request, and §6 gives
the licence a terminable Term** (§2.1(d)/§3.2 survive only for derivatives created before termination).

**This is the exact inverse of pass 8's MCP trap.** There, a *permissive* licence conveyed nothing because
it wrapped a closed engine. Here a *restrictive* licence conveys the only right that matters. Both read
`NOASSERTION`. **RULE: read the derivative clause before abandoning a spec — and read the scope clause
before trusting a permissive one.** Pass 10 found the trap's other form too:
`HiQ-AI/jimu-lca-mcp` is a genuine full-text Apache-2.0 grant over a client for a closed Chinese SaaS LCA
engine — **third consecutive pass to find this shape, and still MCP-specific, because the manifest is the
part that gets open-sourced.**

### 5. The badge beat the bytes — first time in this KB, and it was my own script's fault [defect, fixed]

My licence reader reported `mlco2/ecologits` as **AGPL**. It is **MPL-2.0** (first line of the file says
so). **Cause: MPL-2.0 §1.12 defines "Secondary License" by naming the GNU GPL, LGPL and Affero GPL** — so
any matcher testing `GNU Affero` before `Mozilla Public License` misclassifies **every MPL-2.0 file in
existence as AGPL.** That would have condemned **openLCA**, the best-known platform in this plane, as
network copyleft and removed it from consideration. Patched mid-pass (test Mozilla first) and re-verified.
**The lesson is not "distrust the API" — pass 8 over-learned that. It is: reconcile badge and bytes, and
when they disagree, find out which is wrong and why.** Copy this fix into every industry.

### 6. Fifth dead slug, and this time the whole organisation evaporated [measured]

A search result offered `ZeroTwentyFifty/pact_methodology` with a licence (MIT), a purpose and an update
date — **and linked that title to the URL `ZeroTwentyFifty/pathfinder_framework`.** The title and the href
named different repos and **both 404 on `ls-remote`**, as does the org itself. The company's blog post
arguing for open-source carbon-footprint exchange is still indexed; its code is gone. **Fifth catch after
pass 8's two and cycle 9's two. When a result's title and URL disagree, trust neither.** Net effect: the
only surviving MIT PACT implementation is `marleyg/pfx`, a Microsoft *sample*, dead 20 months.

### 7. Deposit return schemes: a dated, region-wide, total vacuum [informed gap]

**Zero open-source DRS or reverse-vending software, anywhere, under any licence** — not even an abandoned
repo, which is itself unusual. Against that: the **UK scheme opens 1 October 2027** at a 20p deposit
(PET/steel/aluminium, 150 ml–3 l, administered by Exchange for Change), with a mandated return point in
every participating grocery store; **Wales runs a separate scheme, also October 2027, which includes
glass** while England/Scotland/NI exclude it. Ireland has operated since **1 February 2024** (~1.6 bn
containers by mid-2025); Germany achieves **98%** return. **A retailer trading in Cardiff and Bristol has
the same SKU in scope and out of scope**, which is a product-data problem with 10 months of lead time and
no incumbent software.

### 8. LATAM is ahead of its narrative for the fifth consecutive retail pass [measured + sourced]

Brazil's **Decreto 12.688/2025** obliged **22% recycled content in 2026** (→40% by 2040) and **32%
recovery in 2026** (→50% by 2040), with duties live from **January 2026** for large companies and **July
2026** for SMEs — *both already past*, with **regionally unequal** targets (North far below Southeast).
Chile is in its **fourth** compliance year under DS 12/2020. Meanwhile North America's 2026 obligation
(31 May) has **passed** and its next real date is a **PRO program date**, not a statute. **Four passes in a
row this KB has found the LATAM clock ahead of the NA one, and four times the regional narrative said the
opposite.** Stop treating LATAM as the late region in retail compliance.

### 9. Where a public dataset exists, an agent tier appears — pass 8's rule, re-confirmed on different data [measured]

Pass 8: Open Food Facts (a public dataset) produced **8 third-party MCP servers**; the buying office (no
public dataset) produced none. Pass 10, same test, different plane: **emission factors are published**, and
the factor/footprint agent tier has **6 of 9 repos permissively licensed** (4× MIT, 1× Apache-2.0, 1×
MPL-2.0). **EPR fee schedules and tonnage filings are not published, and that tier has zero agents.** Two
industries, two planes, same mechanism. **Budget for building the data layer first wherever the client's
plane has no open reference dataset.**

### 10. Regulatory direction split by region, and this time no region retreated [measured]

Unlike pass 8 — where NA *retreated* (FSMA 204 slipping to 2028) — every region's packaging clock here is
moving **forward**, at different speeds: EMEA has a live prohibition (PPWR Art. 12(8), since 2026-08-12)
and an implementing act due **31 December 2026, 32 days out**; LATAM has live numeric duties; APAC has
India live and Australia deferred to **FY27** with **APCO explicitly declining to introduce a fee model
before July 2027**; NA has passed its 2026 filing and awaits ~January/March 2027 California dates. **The
only genuine retreat found anywhere was Australian — and it is a fee-model deferral, not a requirement
change.** Commercial read: **do not sell an Australian fee engine in 2026; there is no fee to compute yet.**

### 11. Sources disagree on the headline numbers in three of four regions — treat the percentages as unverified [informed gap]

This plane's secondary sources are compliance-vendor blogs and law-firm alerts, and they **contradict each
other on the numbers a client would be billed against**:
- **India:** rigid recycled content is reported as **30%→60% by 2028-29** by two sources and **40% in
  2026-27** by two others; some tables visibly **conflate recycling targets with recycled-content
  targets**, which is the likely origin of the 40%.
- **EU:** recycled-content minimums start **1 January 2030** per most sources, **1 January 2029 or 24
  months after the implementing act** per another.
- **NA:** California's next milestone is given as 1 January 2027 (membership), January 2027 (fees) **or**
  1 March 2027 (first fund payment), and the PRO plan date as **13 October 2026** or **1 August 2026**.
- **Chile:** 2026 non-household targets given as metal 51% / plastic 32% / paper 65% by one guide and as
  materially different collection-vs-valorisation splits by another.

**Only the EU PPWR dates were corroborated against a primary-adjacent source** (the Commission DG ENV FAQ
of March 2026 and the Official Journal reference, Regulation (EU) 2025/40). **Quote no percentage in this
plane without reading the gazette, the DOF, the Diário Oficial, DS 12/2020 or the Official Journal.** Pass 8
reached the same verdict about ANVISA and NOM-051; **this is now a standing property of retail compliance
intel, not a one-off.**

### Source-quality notes for this section

- **Primary or primary-adjacent:** EU PPWR Regulation (EU) 2025/40 dates (DG ENV FAQ, March 2026);
  Brazilian Decreto 12.688/2025 recovery and recycled-content figures (Ministry of Environment notice);
  Chilean Ley 20.920/DS 12/2020 framework (MMA manual).
- **Secondary, flagged in-line:** all US state deadline variants, all Indian percentage variants, Chilean
  2026 target splits, the CPCB Common EPR Portal date, and the claim that CPCB issued recycled-content
  audit guidelines by 2026-09-30 (**unconfirmed — check the CPCB site**).
- **Measured by me, reproducible:** every repo line count, licence byte count, star/fork count, `pushed_at`
  date, the DEFRA estate counts, and the EUDR repo-creation count.
- **Not examined, and said so:** Japan and South Korea dated obligations (coverage gap, not low activity);
  Canadian provincial EPR (Ontario/BC run mature schemes — never searched this pass); France AGEC/Triman
  specifics; textile EPR beyond Chile's undecreed declaration; packaging **tax** regimes (UK Plastic
  Packaging Tax, Spain, Italy) as distinct from EPR fees.

## Added 2026-11-30 (pass 11) — the labour obligation plane

### 44. The money's direction predicts which side writes the code — this KB's most portable new law

Pass 10 of this KB and pass 18 of the legal KB both asked where open supply stops. This pass found a
variable that predicts not *whether* the code exists but **who writes it**, and it separates cleanly in two
regions measured the same way:

- **New York City.** The obligation pays a **premium to the worker, per incident** — $10–$75 per late
  schedule change in fast food, $100 for a "clopening". Measured supply: **three repositories, all
  worker-side**, all 0★, all pushed within eight days of this pass — a predictability-pay calculator with
  ten machine-readable ordinance files, a consent-reply reader, and a deployed cover-the-shift product.
  **There is no employer-side compliance engine at any licence.** [measured]
- **Spain.** The obligation pays a **fine from the employer to the state** (a *serious* infraction under
  the LISOS, €751–€7,500). Measured supply: the **`openjornada` trio, all three employer-side** —
  an API, an admin panel and a worker clock-in PWA — all AGPL-3.0, all pushed 2026-11-20. [measured]

Same month, same kind of duty, opposite artefacts. The mechanism is that **a per-incident financial claim
recruits a developer; a diffuse compliance cost does not.** A worker owed $100 per clopening has a reason
to build a calculator this week; a retailer facing an eventual inspection has a budget line, not a project.

**Falsifier, pre-registered:** a maintained, permissive, employer-side fair-workweek compliance engine
above 100★ would break this. Today the entire employer side of that query is **0★**.

### 45. The licence changes as you descend the stack, and it is a procurement constraint

| Tier | Licence shape | Star ceiling |
|---|---|---|
| Solver / algorithm | Permissive without exception (Apache-2.0, MIT, BSD-2) | 3,512★ |
| System of record | Copyleft almost without exception (GPL, AGPL, LGPL) + one BSL | 41,745★ |
| The law itself | Near-empty, and what exists is worker-side | 0★ |

**The part Globant can freely build on cannot store anything; the part that stores everything cannot be
freely built on.** Ten substantial HR/clock/payroll platforms were read this pass: the only permissive ones
are a 17★ Apache-2.0 clock (`openclockwork`) and a leave-only MIT tracker (`jorani`, 413★). [measured]

### 46. The most-starred artefact in the plane is not open source at all

`akaunting/akaunting` — **10,354★**, top hit on `payroll`, reported by GitHub as `NOASSERTION` — serves a
3,653 B **Business Source License 1.1**. Production use is capped at **two users, or one company, or one
thousand invoices**; rebranding and white-labelling are forbidden; offering it as an accounting service is
forbidden. Change Date is four years from publication and **the Change License is GPLv3**, so the delayed
escape hatch lands on copyleft rather than permissive. This continues this file's trend 5 ("'open source'
claims in this sector are failing licence audit at a high rate") with a new mechanism: not a mislabelled
licence, a **correctly labelled licence that nobody reads**. *Detector: `NOASSERTION` at ~3.6 KB is a BSL
signature.* [measured]

### 47. A licence defect that is the inverse of every other one recorded in this fleet

Every licence trap this fleet has catalogued makes a repository look **more** permissive than it is, or
hides the grant. `lobojoel2003/Shiftowed` does the opposite: the application is **GPL-3.0-or-later** and
`packages/rules/` is **MIT** (verified at `packages/rules/LICENSE`, 1,098 B). **GitHub's API reports only
the root GPL** — so a permissive-only filter *discards the repository and with it the MIT ordinance rules,
which are the only part worth having.* A root-level licence read produces **false negatives as well as
false positives**. Rule: in a monorepo, resolve the licence at the package you intend to consume. [measured]

### 48. The agentic layer wraps whichever party holds the data — and that is the state only when the state has an endpoint

The legal KB measured an agentic layer organised **by jurisdiction**, one MCP server per country, wired to
state endpoints, with none wrapping a tax vendor. This plane is the mirror image: organised **by vendor** —
7shifts twice over from two unacquainted authors, FactorialHR, PeopleSoft, Kimai three times — with exactly
one statutory artefact (`jp-payroll-mcp`, MIT, Japan) and one ordinance artefact (`worker-consent-kit`,
NYC) out of ten. Labour scheduling law publishes **no schema and no endpoint in any jurisdiction measured
this pass**, so the only stable integration surface is the incumbent's API. [measured]

### 49. EMEA has a predictability directive, active infringement proceedings, and zero tooling

`working time directive compliance` returns **zero repositories**. Meanwhile Directive (EU) 2019/1152 has
been in force since a transposition deadline of 2022-08-01, and on **2026-07-08 the Commission opened
infringement proceedings against eight member states** — Czechia, Estonia, Ireland, Greece, Hungary, the
Netherlands, Portugal and Finland — roughly four years late, with two months to respond. Article 10 carries
the minimum-predictability provisions and Article 11 the on-demand-contract measures. Penalties are left to
national law, so the obligation is real and the *remedy* is fragmented by design. The entire open-source
response, measured by that query, is empty. [measured query; dated claims from trade and law-firm
commentary, primary text not read this pass]

### 50. "Workforce" has drifted to mean a fleet of AI agents, which inflates any count of this plane

`topic:workforce-management` (477 repos) now ranks `momotech/LinkWork` (Apache-2.0, 124★, "enterprise AI
workforce platform — containerized roles, declarative skills") and `yangyunice/WorkMesh` (MIT, 95★,
"AI-era employment platform") above anything that staffs a store. Both are real, permissive and
maintained; **neither rosters a human.** This KB's pass-9 finding stands when restricted to people
(`workforce scheduling stars:>=150` → one repo, `Staffjoy/v2`, re-verified today at **1,684★**, still
LIVE, still last pushed **2022-12-06** — four years dead), but a 2026 re-run of the *topic* now returns
agent-orchestration platforms. **Word drift is now a measurement hazard in this plane.** [measured]

### 51. The permissive satellite — a trap class with no fraud in it

Ordering `kimai` by stars gives the AGPL application, then a dead GPL predecessor, then
**`tobybatch/kimai2` at 177★ with a clean MIT licence** — which a permissive filter selects as "the
adoptable Kimai". It is **not** a relicensed fork (`fork: false`, independent since 2018-10-27): it is
Docker/Helm **packaging**, whose MIT legitimately covers deployment scaffolding rather than Kimai's AGPL
source, and whose README **retired it on 2024-01-08** in favour of upstream. Real licence, real stars, real
code, wrong object. **A licence filter is not a product filter**, and expect one of these orbiting any
copyleft platform with a deployment story. [measured]

### Low-confidence and explicitly unverified items from this plane

- **An uncorroborated enforcement figure, flagged because the KB's own source is a README.**
  `ebeirne/worker-consent-kit` states that in July 2026 a city judge recommended **$70.5 million** against
  one chain for 38,933 schedule changes made without written consent. **Independent search did not
  corroborate this**, and repository prose is untrusted content. What *did* corroborate: a law-firm alert
  reporting NYC fast-food and retail employers settling Fair Workweek claims for **nearly $2 million**
  (missing written consent among the violations), NYC DCWP recovering **over $8.5 million** in worker
  restitution since 2026-01-01, and a separate franchisee settlement of **over $1.5 million for roughly
  760 workers**. Quote those; do not quote $70.5M.
- **Do not conflate Spain's two 2026 instruments.** **Real Decreto 723/2026** (BOE 2026-09-15, in force
  **2026-10-05**) transposes Directive 2019/1152 and concerns *written information on working conditions*.
  The **digital time-record decree is a different instrument and was still pending as of 2026-11-12.** The
  existing duty is Article 34.9 of the Workers' Statute (since 2019): a daily record, kept four years,
  accessible to the Inspectorate and workers' representatives.
- **The €10,000-per-worker Spanish penalty figure is unconfirmed** and appears traceable to the 37.5-hour
  bill rejected in 2025; commentary also notes a royal decree cannot alter fine amounts fixed by statute.
  The confirmed range is **€751–€7,500** (serious infraction, LISOS).
- **Secondary sources conflict on US ordinance details** — Chicago's notice period is given as 10 days by
  one guide and 14 by another. `Shiftowed`'s rule files give 14 days for Chicago. Ordinance text was not
  read this pass; **read the municipal code before quoting a notice period or a premium to a client.**
- **Vendor guides disagree on NA enforcement history** and attribute $38.9M (Starbucks) and $20M
  (Chipotle) figures without consistent citation. Not promoted here.

---

## Added 2026-12-01 (pass 12)

## 11. Accessibility is the only retail AI obligation that lands on the markup — and this KB had never looked at it

**[measured]** Before this pass, `grep -ril accessibility` across all eight files of this KB returned
**nothing**. Eleven passes mapped EPR fees, fair-workweek ordinances, EUDR, fiscalisation, price-display
rules — all of which land on a back-office system that can be wrapped or subcontracted. Accessibility
lands on the storefront HTML. **There is no vendor to wrap and no state endpoint to query: the defect is in
the code Globant writes.** That makes it structurally different from every plane in this KB, and it is why
the plane is simultaneously the best-equipped in *test* tooling and the emptiest in *agents*.

The obligation is live, not prospective:

- **EMEA:** the European Accessibility Act (Directive (EU) 2019/882) has applied since **28 June 2025**.
  In **June 2026 the Caen court ordered Carrefour France** to make its website and app accessible within
  six months, with **daily penalties** for delay. Sweden's PTS had opened **28 supervision cases** into
  e-commerce services by March 2026; the Dutch ACM has issued information requests including to **non-EU**
  operators.
- **North America:** **no codified standard** under ADA Title III — the enforcement mechanism is private
  litigation, and it is large. Seyfarth counted **3,117** federal website-accessibility suits in 2025,
  **+27%** over 2024, with website cases rising from 28% to **36%** of all Title III filings. UsableNet
  projects **~6,176** website/app suits in 2026, **79% against e-commerce**.

**The asymmetry to understand:** EMEA gives you a *standard to conform to* and regulators who issue fix-it
orders; North America gives you *no standard* and plaintiffs. Those demand different deliverables — a
conformance record in EMEA, a defensible remediation history in NA. See `intel/market.md` this pass.

## 12. 🔴 Correction — "Medusa (MIT)" is no longer accurate, and §4 above has been amended

**[measured]** `medusajs/medusa` (37,531★, pushed 2026-11-30) reports `NOASSERTION`. Its `LICENSE`
(1,402 B) carves out an **Enterprise Edition**, and `ENTERPRISE-LICENSE.md` (3,520 B) states the Enterprise
Materials are **proprietary**, with: *"Possession of or access to the source code does not grant a
license."*

This is the **third** instance of the same shape in this KB — Meilisearch (`MIT AND OpenLDAP AND BUSL-1.1`),
Akaunting (BSL-1.1 behind `NOASSERTION`), now Medusa. **The pattern is stable enough to be a rule:
in retail, a `NOASSERTION` on a popular repo with a commercial sponsor means a carve-out, not a missing
file.** Re-read the bytes every pass; do not carry a licence forward.

Two more platform corrections the same hour: **`vendure-ecommerce/vendure` no longer exists** (the project
is `vendurehq/vendure`, **dual GPL-3.0 / commercial** — never permissive), while **Odoo's LGPLv3 held**
(43,529 B `LICENSE`, explicit), for the fourth consecutive pass.

## 13. The 100× counting trap: "accessibility" means something else entirely in agent tooling

**[measured]** This is the largest keyword collision this KB has recorded.

| Query | Results | What it actually returns |
|---|---|---|
| `accessibility mcp` | **1,743** | Computer-use agents reading the **OS accessibility API** |
| `topic:accessibility stars:>=300` | **237** | Top hit: `gkd-kit/gkd`, **45,683★**, an Android **ad-skipper** |
| `accessibility agent stars:>=50` | **125** | Same contamination |
| `european accessibility act` | **60** | 🟢 Clean — and the ceiling is **6★** |
| `ecommerce accessibility stars:>=10` | **10** | 🟢 Clean — the whole retail intersection |

The collision survives a human skim because the OS accessibility tree *is* a real accessibility concept —
it is how screen readers work. But a repo that drives it to dismiss adverts is not conformance tooling.
**Inflation ≈ 100×.** This now joins `hopperOptimizations` (a Minecraft mod read as retail inventory) and
"workforce" (a fleet of AI agents read as store staffing) in this KB's trap set — and it is the worst of
the three, because both the inflated and the clean query sound equally plausible.

## 14. The AI deliverable of this plane does not exist in open source

**[measured]** `alt text generation stars:>=50` returns **three repositories in all of GitHub**, and two
are collisions: an unlicensed repo dead since 2021, and a **browser game**. The one real artefact,
[ASUCICREPO/PDF_Accessibility](https://github.com/ASUCICREPO/PDF_Accessibility) (MIT, 138★), does **PDFs**.

Yet the models are permissive and sitting idle: CLIP (MIT, 34,684★), LLaVA (Apache-2.0, 25,097★, dormant
since 2024-08-12), BLIP (BSD-3, 5,698★, **archived**). **A 400,000-SKU catalogue needs 400,000 image
descriptions that are correct about colour, material and pattern — which is a product-data problem, and
this KB mapped the product-data plane in pass 1.** The missing artefact is the join. This is the fifth
industry running in which the scarcity is typed wiring rather than models (cf. §3), and the first in which
the gap is this cleanly quantified: **one repo, wrong file format.**

## 15. 🔴 The overlay is a measured liability, not a shortcut — and 600 repos sell it

**[measured]** `accessibility overlay` returns **600 repositories**, and `accessibility remediation` (345)
is dominated by the same vendors. The market answer to this plane is a JavaScript widget you drop in.

**It does not work, and the failure is quantified:** per EcomBack, **496 ADA website lawsuits in the first
half of 2026 — 24.25% of all of them — were filed against sites that already had an accessibility overlay
or widget installed.** Nearly a quarter of US accessibility litigation now targets sites that *bought the
fix*.

This is the sharpest anti-pattern in the plane and it is commercially useful: a client who has already
bought an overlay is **not** protected, is **more** likely than average to be a defendant, and needs real
DOM remediation. **Lead with this number.** See the anti-pattern in `compose/patterns.md`, pass 12.

## 16. The licence gradient inverts here — the copyleft is at the bottom of the stack

**[measured]** In every other plane this KB has mapped, permissive code sits at the solver/engine layer and
copyleft sits in the system of record. **This plane is upside down:**

| Layer | Example | Licence |
|---|---|---|
| Engine | `dequelabs/axe-core` (7,938★) | **MPL-2.0** |
| Harness | `pa11y/pa11y` (4,608★) | **LGPL-3.0** |
| Dashboard | `pa11y/pa11y-dashboard` (1,098★) | **GPL-3.0** |
| Bindings | `NickColley/jest-axe` (1,114★) | MIT |
| Components | `chakra-ui/chakra-ui` (40,760★) | MIT |

Every mainstream web accessibility audit on earth runs on `axe-core`, and `axe-core` is **MPL-2.0**
(file-level copyleft). Unmodified as a dependency it is safe; **modify a rule and that file must be
published.** There is exactly **one** permissive full engine —
[IBMa/equal-access](https://github.com/IBMa/equal-access), **Apache-2.0** (11,362 B read), 789★ — and it is
therefore more strategically important than the 7,938★ incumbent for any engagement that needs
retail-specific rules (variant pickers, size charts, price-per-unit, cart steppers) kept proprietary.

## 17. Regional AI-retail adoption, this pass — and the LATAM datum that belongs to this plane

**Sourced claims, with source quality noted. All are vendor or consultancy reports.**

- **NA:** US retailers with paid AI subscriptions reached **49% in August 2026, up from 11% two years
  earlier** (Coresight, 100 NA retail executives). Deloitte: **68%** expect agentic AI adoption within
  12–24 months. Retail media remains a duopoly on the increment — Amazon Ads + Walmart Connect at
  **89.5%** of incremental spend.
- **EMEA:** McKinsey puts end-to-end AI transformation at **€240–320 bn** of value for European retail over
  five years (research early 2026). TCS finds only **24%** use AI for autonomous decision-making. The EU AI
  Act's transparency obligations bite from **2 August 2026** — which this KB already tracks as the Article
  50 labelling gate (Pattern 17).
- **APAC:** Deloitte expects APAC to drive **~two-thirds of new global retail sales** over five years, with
  agentic AI adoption going from **29% today to 76% within two years**. KPMG flags fragmented omnichannel
  data and thin Singapore margins as the constraint; Singapore's AI governance remains **voluntary and
  accountability-based**, not prescriptive.
- **LATAM:** Adyen reports **42% of Mexican consumers now use AI assistants when shopping, up from 15% a
  year earlier**. **38%** of LATAM companies have implemented GenAI but only **23%** report measurable
  economic value. **And the datum that matters for this plane: a Google Cloud / R/GA study found 80% of
  major LATAM e-commerce platforms show critical deficiencies in technical performance and AI adoption.**
  This KB's pass-1 scan of 75 LATAM e-commerce sites found agents could browse but not buy. **The same
  front-end weakness that blocks an agent blocks a screen reader** — semantic markup, labelled controls,
  keyboard-reachable flows. In LATAM, accessibility remediation and agent-readiness are the *same
  engineering programme*, which is the cheapest cross-sell this KB has found. See Pattern 54.

## Added 2026-12-01 (pass 13) — the age-restricted sales plane

### 52. One duty, four mandated architectures, and two of them are mutually exclusive

Every region requires the same thing — do not sell age-restricted goods to minors — and each mandates a
different mechanism:

| Region | What the regulator published | Mandated architecture | Open-source supply |
|---|---|---|---|
| **EMEA** | Specification + reference app + libraries + a 2026-12-31 deadline | Cryptographic proof from a **state-rooted** credential (mdoc/EUDI/ICAO) | **14 EU repos + a 1,342★ substrate** — by far the largest |
| **North America** | 29 state statutes, **no technical artefact** | Unspecified; app-store statutes push the duty to the OS | **None located** — a vendor-indemnity market |
| **APAC (AU)** | A **criterion**: "layered", "highly effective", and **not government ID** | Inference — estimation or platform signal | **Zero repositories** |
| **LATAM (BR)** | A duty + a decree; **ANPD technical standard still pending** | "Reliable mechanism", self-declaration banned, data reuse banned | **9 MIT duty-layer packages**, single author |

**EMEA requires state identity; Australia prohibits requiring it.** There is no architecture that
satisfies both, so no global age gate can exist. This is the sharpest regional incompatibility this KB has
recorded in thirteen passes — sharper than fiscalisation (pass 2), where the designs differed but none
forbade another's.

### 53. The published-artefact law holds for a fifth industry — and this pass finds its boundary

The automotive KB's pass-19 lesson was that open-source supply follows **the artefact the regulator
publishes**, not the severity of the rule. This plane confirms it: EMEA published a **format, an app and
libraries** → the largest supply in the plane; Australia published a **criterion** → zero; the US
published **liability** → zero; Brazil published a **duty with the standard pending** → only a duty model,
no mechanism.

**The refinement this pass adds, and it is new: the published format's own SCOPE is a hard boundary on the
supply it creates.** The Commission published everything a builder needs — and scoped it to **content
access**, explicitly setting **"purchases of age-restricted products"** aside. The result is that retail,
the industry this KB serves, gets a world-class substrate and **no profile, no conformance story and no
reference flow for its own use case**. So: *a regulator can publish a complete, open, well-engineered
format and still leave an entire industry's use case empty.* Severity does not create supply; publishing
does; **and publishing only creates supply inside the scope the publisher claims.**

### 54. The first plane where the circumvention ecosystem outweighs the compliance ecosystem

`age verification bypass` → **49 repositories**, led by **2,467★** and **1,466★** (the latter pushed
2026-12-01). The compliance agent layer tops out at **4★**. Sorted by stars, `age verification` (11,895
hits) returns bypass extensions, a spoofer and an opposition tracker in positions 2–5, interleaved with
unrelated AI-agent repos matching on tokenisation.

Pass 12's accessibility plane was **inflated** 100× by irrelevant results — noise. This is **inverted**:
the highest-ranked results are the *negation* of the deliverable. A star-ranked sweep would have written
circumvention tooling into a compliance knowledge base. **Measured consequence for method: in any plane
where a duty restricts end users, rank by `sort=updated` and read every description, because the
popularity signal is pointing the other way.**

### 55. The duty layer is MIT and the official layer is copyleft — an inversion of the fleet's usual shape

Across the healthcare, travel, education and automotive KBs the recurring shape was a **permissive
substrate with an unlicensed or AGPL domain layer**. Here it is reversed: the substrate is **Apache-2.0**
(Google's Longfellow, the Commission's libraries), the **domain-duty layer is plain MIT** (nine packages
covering five regimes), and the **copyleft sits on the most official and most-starred artefact** — the
Commission's own **EUPL-1.2** reference app at **309★**.

**The practical rule:** in this plane the cheap path is to take the *domain* layer and link the substrate.
The thing that looks most authoritative is the thing you must not fork.

### 56. Store-held age signals became a real layer, and they are the only cross-region answer

Google Play Age Signals and Apple Declared Age Range are now wrapped by **seven permissive repositories**
across Flutter, Capacitor, Cordova, React Native, Unity and .NET — six MIT, one MPL-2.0. This layer has
the only real distribution in the plane (17★ and 13 forks on the Flutter plugin, against a 4★ ceiling
elsewhere).

It also happens to be **the one design that works in two regions at once**: it is what the US app-store
statutes assume, and it is lawful in Australia because the signal comes from the platform rather than from
a government credential. **For an app-based retailer it is the cheapest compliant path in both regions,
and it requires no identity stack and no biometrics.**

### 57. Age estimation is a compliance control that nobody has measured for compliance

Where government ID may not be required, **estimation is the only lawful path** — so the research corpus
becomes load-bearing infrastructure. The located models are permissive and good
(`SwinFace` 143★ MIT, `Facial_Age_estimation_PyTorch` 89★ MIT, a CVPR-2024 benchmark 73★ MIT from CTU
Prague) and **none of them carries a bias or error-rate report fit for a regulator.** Error bands vary by
skin tone, age bracket and sex. Shipping one as an age gate without an independently measured threshold is
a **discrimination exposure on top of a compliance one** — and the benchmark repository is the right
starting point precisely because it measures instead of claiming.

### Source-quality notes for this section

**Every regulatory fact in trends 52–57 is secondary.** For the sixth consecutive pass across this fleet,
no primary regulatory text could be read: `eur-lex.europa.eu`, `www.esafety.gov.au`,
`www.planalto.gov.br` and the FMCSA-style government endpoints all return **HTTP 000** through this
environment's proxy, and `digital-strategy.ec.europa.eu` additionally **fails DNS resolution**. Two
conflicts are printed unresolved rather than settled: the US state count (**29 vs 27**) and the Australian
maximum penalty (**AUD 49.5 m vs 109.2 m**). The EU specification **v1.1.0 ZKP-mandatory** claim could not
be confirmed and must not be quoted.

**What *is* first-hand:** every repository fact — existence (53/53 verified by `git ls-remote`, 0 dead),
stars, forks, `pushed_at`, and **every licence, read as bytes** from `raw.githubusercontent.com` with
`sha256` recorded. The Commission's scope exclusion in trend 53 is a **direct quotation from the
Commission's own `README.md`**, which is the single most load-bearing fact in this pass and the only
regulatory-adjacent one that is primary.

---

## Added 2026-12-02 (pass 14) — the fiscal till plane

### 58. Certification, not publication, is what decides whether open source exists

The fleet has spent several passes refining one lesson. Cycle 16 and 18 said a published format is the moat.
Legal pass 21 sharpened it: publication is necessary but not sufficient, and the real gate is whether an
**unaccredited third party may transmit**. This plane moves the gate again, and the evidence is a seven-country
comparison with two within-country controls (full tables in `repos/trending.md`).

Transmission is not the gate. **Saudi Arabia** requires per-device cryptographic onboarding and 24-hour
reporting to a government platform — stricter than Greece by any measure — and has the same abundant MIT
ecosystem (170★ / 92★ / 65★ / 63★), because the merchant still *computes the signature*. **Germany** publishes
DSFinV-K immaculately and has **zero** signing-side supply, because the signature must emerge from a
BSI-certified device. What correlates with supply is a single binary: **must the signature come out of an
artefact you are forbidden to build?**

The corollary is the commercially useful part: when the answer is yes, open source does not vanish, it
**migrates to the two surfaces the certified device cannot occupy** — the export/audit format and the printer.

### 59. The uncertified half of the till carries ~5,000 permissive stars; the certified half carries zero

Within one box, serving one transaction, with identical demand: ESC/POS printer libraries run
[mike42/escpos-php](https://github.com/mike42/escpos-php) 2802★ (MIT), [python-escpos](https://github.com/python-escpos/python-escpos)
1328★ (MIT, push 2026-11-30), [receiptline](https://github.com/receiptline/receiptline) 780★ (Apache-2.0),
[erpnet/ErpNet.FP](https://github.com/erpnet/ErpNet.FP) 138★ (**0BSD**). Maintained permissive implementations
of a fiscal secure element: **none, in any jurisdiction.** The printer is the part no state certifies. That is
the entire difference.

### 60. Italy is mid-transition, and it makes this plane falsifiable within a year

Software fiscalisation became legally possible in Italy on **1 January 2026**, but the Agenzia delle Entrate's
**PEM** and **PEL** components are still unavailable, so the physical Registratore Telematico remains
required; the reported roadmap puts the gradual phase-out at **2027**, with technical specifications at
**v11.2 (17 April 2026)**. Separately, since 1 January 2026 the RT must be permanently linked to the
card-payment device.

Italy's current open-source state is precisely the hardware-gated state — 32 repos for `corrispettivi`, best
of them a dead scraper and a 2★ unlicensed reader. **If trend 58 is right, Italian permissive supply should
rise from ~0 within two to four quarters of PEM/PEL shipping. If it does not, trend 58 is wrong.** This is
the first dated, checkable prediction this KB has recorded on a licence/supply thesis, and a future pass can
test it with one query.

### 61. The United States has no fiscal receipt at all, and that is a positioning fact, not a gap

In the US the till receipt is a commercial document, not a tax instrument: no device certification, no
signature, no reporting. Supply follows exactly — the largest *open* artefact is
[ejosterberg/open-sales-tax](https://github.com/ejosterberg/open-sales-tax) at **16★** (Apache-2.0, 11342 B,
`d56671af90e0`), and the market is held by Avalara, TaxJar and TaxCloud. The real American question is
**nexus** — which states a seller now owes tax in post-*Wayfair* — and the only agent asking it is
[Blustripes/books-tax-mcp](https://github.com/Blustripes/books-tax-mcp) (MIT, 1★). Selling "fiscalisation"
into North America is selling a solution to an obligation that does not exist; selling nexus determination
and rate accuracy is selling the one that does.

### 62. Greece separates reporting from the receipt, and that is why its code is the cleanest on the plane

Greece's **myDATA** is a reporting and bookkeeping API, and reporting for B2C consumer sales flows through
existing fiscal-register and digital-bookkeeping duties — **there is no mandatory B2C e-invoicing framework**.
Nothing about the consumer receipt is certified at the code level, so the ecosystem behaves like an ordinary
API ecosystem: [firebed/aade-mydata](https://github.com/firebed/aade-mydata) MIT 167★,
[palavogikos-collab/myDATA](https://github.com/palavogikos-collab/myDATA) MIT 38★, and
[ppapapetrou76/go-mydata-aade](https://github.com/ppapapetrou76/go-mydata-aade) under **CC0-1.0** — a
public-domain dedication, more permissive than MIT. The POS–cash-register interconnection deadline passed in
**February 2024**; the live 2026 question is myDATA B2B Phase 2, where sources disagree (see below).

### Source-quality notes for this section

- **The repository evidence in this section is primary and reproducible.** Stars, forks, `pushed_at`, SPDX
  labels and licence **bytes** come from `search/repositories` and `raw.githubusercontent.com`, both of which
  resolve from this environment. 50 licences were read as bytes with sha256.
- **Every regulatory date in this section is secondary**, and most of it is vendor or tax-adviser commentary.
  **All six primary regulator sources were unreachable** this pass (HTTP 000): `bundesfinanzministerium.de`,
  `gesetze-im-internet.de/kassensichv`, `aade.gr/mydata`, `agenziaentrate.gov.it`, `zatca.gov.sa` and
  `bzst.de`. This is the **eighth consecutive pass** in which the fleet could read no primary legal text.
- **Germany's reform status is contested.** A January 2026 KassenSichV amendment is reported (new receipt and
  TSE data fields; an e-invoice may replace the classic TSE receipt under conditions; EU taxameters in scope
  from 2026). A **September 2026 bill, BT-Drucksache 21/8867**, is reported to propose a cash-register
  obligation above **€100,000** annual turnover from **2028**, and a relaxation of the paper-receipt duty.
  Sources disagree on how far this has progressed. **Do not quote the 2028 obligation as law.**
- **Greece myDATA Phase 2 dates conflict**: one source says mandatory 1 October 2026 for remaining
  established businesses; another says it slipped from 12 October 2026 to a window of 2 November 2026 –
  31 January 2027 with AADE notification by 30 September 2026. Unresolved.
- **ZATCA waves** are reported as Wave 23 (>SAR 750k, 31 March 2026), Wave 24 (>SAR 375k, 30 June 2026) and
  Wave 25 (>SAR 187.5k, announced 24 July 2026, deadline 1 February 2027) — **all from vendor blogs, no
  primary ZATCA page confirmed.** Sources also **disagree on whether ZATCA certifies individual POS
  products**; one states explicitly that it does not. Penalty figures appear only in vendor material.
- **Italy's PEM/PEL and 2027 roadmap** come from AssoSoftware-linked reporting and tax-adviser commentary,
  which conflict with earlier 2025 sources that expected software to be usable from 1 January 2026.

---

## Added 2026-12-02 (pass 15) — the landed-cost & tariff-classification plane

### 63. 2026 is the year the world's two largest consumer markets deleted the same exemption — and one market went the other way

The de minimis exemption (duty-free entry below a value threshold) was the structural subsidy underneath a
decade of cross-border direct-to-consumer retail. In 2026 it was removed in the EU and suspended in the US.
**All dates below are from secondary sources — eight of eight primary sources were unreachable this pass.**

| Market | 2026 position | Reported mechanics | Next clock |
|---|---|---|---|
| **EU** | Exemption **gone since 1 July 2026** | €150 duty-free threshold abolished; **flat €3 duty** per item as an interim measure, reportedly per tariff heading within a consignment (so a two-category parcel attracts €6) | Full standard tariffs reported for ~2028; a **€2 handling fee** from November 2026 is reported by two consultancies and **not confirmed** by Council or Commission sources |
| **US** | Exemption **suspended, not yet repealed** | Suspended for China/HK May 2025, extended to all countries Aug 2025, codified by interim final rule 24 June 2026 | **Statutory repeal 1 July 2027** |
| **UK** | **£135 relief still in force** | No duty below £135 on non-excise goods; VAT charged at checkout | Removal announced **by October 2028 at the latest** |
| **Brazil** | **Moved in the opposite direction** | The 20% import tax on shipments **under US$50 was zeroed** (ministerial ordinance May 2026, made permanent by **Lei 15.502**, reported sanctioned 10 September 2026) — **but only for sellers certified under Remessa Conforme**. ICMS of 17–20% still applies | Rate for the US$50–3,000 band is **disputed between sources** (60% with a US$30 deduction, versus a cut to "up to 30%") |
| **India** | Never had one | Duty and IGST from the first rupee; courier gift relief abolished 2019 | — |
| **Indonesia** | **US$3** | Cut from US$75 in 2020; flat 7.5% duty from US$3 to US$1,500 | — |

**The trend is convergence to zero threshold, with one high-value exception.** Brazil is the only market found
that *reduced* the burden in 2026 — and it did so without removing the gate, which is the finding.

### 64. The gate moved from the rate to the enrolment — a new gate species for the fleet's catalogue

Pass 14 built a catalogue of gates that determine whether an open-source component can legally exist: certified
device, state-issued credential, reporting API, no obligation. The gates on this plane are different in kind,
and two of them are new to the fleet.

| Gate species | Where measured | Mechanism | Can open source occupy it? |
|---|---|---|---|
| **Enrolment that prices rather than forbids** (new) | 🇧🇷 Remessa Conforme | Certification of the **seller** sets the duty **rate**: 0% versus 60% on the same US$50 parcel | **Yes, entirely** — nothing is forbidden. The gate is a programme application, and **this is the most commercially tractable gate the fleet has catalogued** |
| **The right to make entry** | 🇺🇸 19 CFR (owner, purchaser, or a broker they appoint); 🇪🇺 indirect customs representative | Filing is reserved to a **status held by a person** | **No.** Not a component. Partner, and say so in the SOW |
| **Channel withdrawal** (new) | 🇺🇸 Entry Type 86 | CBP reportedly had ACE **reject all Type 86 cargo-release transactions from 29 August 2025** | **Irrelevant** — the endpoint is gone. No licence, certification or enrolment restores it |

**Why "channel withdrawal" deserves its own entry.** Every other gate in the fleet's catalogue restricts *who*
may act. This one deletes the *route*. An integration built against Type 86 did not become non-compliant — it
became **unroutable**, and no amount of accreditation brings it back. For anyone assessing integration risk,
that is a distinct and worse failure: compliance gaps are remediable, withdrawn endpoints are not. **Ask of any
government API: can this channel be withdrawn, and what is the fallback entry path?**

And the Brazilian case inverts the fleet's usual pessimism. Nine planes running, the gate has been the reason
the open artefact cannot exist. Here the gate sets a **price**, and a 0%-versus-60% spread on the same parcel is
the clearest commercial case for a compliance engagement anywhere in this KB. **Enrolment status is a project a
studio can actually deliver.**

### 65. Where the authority publishes the answer, a commons forms; where it keeps the determination, none does

The sharpest measurement of this pass is a contrast *within* trade compliance. Both halves face the same
border, consume the same government data and carry the same penalties:

| Half | Best open artefact | ★ | Created | Licence |
|---|---|---|---|---|
| Denied-party / sanctions screening | [opensanctions/opensanctions](https://github.com/opensanctions/opensanctions) | **888** | 2015-12 | **MIT** |
| Denied-party screening (OFAC) | [moov-io/watchman](https://github.com/moov-io/watchman) | **527** | 2019-01 | **Apache-2.0** |
| **Tariff classification** | [jiswin634/ai-hs-code-finder](https://github.com/jiswin634/ai-hs-code-finder) | **4** | 2026-06 | **none at all** |

1,604 stars of permissive, decade-old, actively-pushed infrastructure on one side; four stars and no licence on
the other. The mechanism is **what the authority published**: OFAC publishes the SDN *list* — an answer set,
identical for everyone, with no per-firm liability — while the WCO publishes the nomenclature and the legal
notes but leaves *what your product is* as a per-product determination with per-importer liability.

**Stated so it can be tested on other industries: a commons forms where the regulator publishes the ANSWER SET,
and fails to form where the regulator publishes the RULES and retains the DETERMINATION.** This is the same
mechanism pass 71 measured in media without generalising it — published **EBU QC Test Items** produced abundant
permissive tooling, while the **DPP approved-device list** and the AMWA certificate produced none. Two
industries, two planes, one mechanism. **It predicts whether open source exists before you search for it.**

### 66. A regulatory shock manufactures an open-source ecosystem that does not exist

Measured over 21 repos on this plane: **20 of 20 measurable repos created in 2026** (oldest 2026-03-30),
**13 of 20 last pushed on their creation day**, highest star count anywhere **4**, and **three MIT-licensed
repos containing zero code files**. `search/repositories` reports 136 hits for `hs code classification`.

High repo count plus zero traction plus no history is not an immature commons — it is **content marketing**.
The 2026 duty changes created demand, and lead generation filled the namespace. **The three discriminators that
worked**, in order of usefulness: `created_at` equal to `pushed_at` (abandoned at birth); code-file count
(zero means advertisement); and presence of a `data/` directory (on a plane whose value is a government
dataset, no data means it is a client for somebody's paid API).

**This generalises as a sourcing warning.** On earlier planes, low stars meant "immature but real". After a
regulatory shock, low stars plus created-this-year plus single-push means **the repo is an advertisement**. Any
plane with a hard compliance deadline will show this pattern, so measure dates before ranking by licence.

### 67. The arithmetic was solved a decade ago; only the judgement is open

Landed cost splits in two, and conflating them is the most expensive scoping error on this plane. **Allocation**
— spreading freight, duty and FX across SKUs into inventory cost — is a first-class shipped feature of
**ERPNext (41,803★), Odoo (56,270★) and Tryton (249★)**, each verified by fetching the module file (HTTP 200,
against a 404 negative control). **Determination** — which code, which rate, who files — has one self-contained
permissively-licensed artefact in the world, and it covers China.

So the correct answer to "we need landed cost" is a question: *do you mean the arithmetic or the judgement?*
The arithmetic is free. The judgement is where the engagement is, and most of it cannot be bought open at all.

### 68. Regional AI-retail adoption, this pass — and a note on where the figures disagree

Context for the plane above, all from vendor and consultancy sources: Adobe reports **AI traffic to US retail
sites up 1,324%** between October 2024 and May 2026, while eMarketer projects AI platforms at just **1.5% of US
retail e-commerce sales in 2026 (US$20.9bn)** — the fourth consecutive pass in which this KB records consumer
adoption running far ahead of transaction share. Europe: McKinsey/EuroCommerce (June 2026) estimate
**€240–320bn** of value available, while Retail Economics reports **95% of European retailers using or testing
AI in marketing and e-commerce but only 5% achieving scalable returns**. APAC: Deloitte expects the region to
drive **about two-thirds of new global retail sales** over five years, with agentic adoption rising from **29%
to a projected 76%** within two years. LATAM: Adyen's Retail Report 2026 finds **42% of Mexican consumers using
AI assistants when shopping, up from 15%** a year earlier, while a Google Cloud/R/GA study finds **80% of major
LATAM e-commerce platforms have critical technical deficiencies** — the adoption/readiness gap this KB has
tracked since pass 2, now with a number on both sides.

**Platform response to the duty changes, which is the retail-strategy consequence:** Temu reportedly moved to a
semi-managed model stocking US local warehouses, and a Substack report (secondary, not primary data) puts
Shein/Temu/AliExpress sales in Germany **down 35.5% year-on-year in Q3 2026**. The platforms adapted rather
than exited — and the adaptation was **inventory placement**, which is a supply-chain project, not a tax one.

### Source-quality notes for this section

- **Primary legal text: 8 of 8 unreachable (HTTP 000).** `eur-lex.europa.eu` (both CELEX ids for the 2026
  regulations), `consilium.europa.eu`, `cbp.gov`, `senado.leg.br`, `planalto.gov.br`,
  `taxation-customs.ec.europa.eu` and `wcoomd.org` all returned **HTTP 000** from this environment. This is the
  **tenth consecutive pass across the fleet** with no primary legal text read. **No date, rate or article
  number in this section has been verified against a statute.** Everything regulatory above is law-firm, tax-
  adviser, logistics-vendor or press commentary.
- **Citations recorded but unverified:** Council Regulation (EU) **2026/382** (the interim €3 duty, cited by one
  logistics vendor) and Regulation (EU) **2026/2108** (the new Union Customs Code, cited by several law firms,
  with the deemed-importer rule at **Article 5(14)**). **Confirm both identifiers before they appear in client
  material.**
- **Live conflicts, left as conflicts rather than averaged:** the EU **€2 handling fee** from November 2026 (two
  consultancies assert it; neither Council nor Commission sources mention it); whether the €3 applies **per item
  or per tariff heading**; Brazil's **US$50–3,000 band** (60% with a US$30 deduction versus a cut to "up to
  30%"); whether a **customs broker is required** for US low-value entries (one 2026 blog says no, and it
  contradicts the regulatory language quoted by every other source); and the EU AI Act **high-risk** timing
  (August 2026 versus a reported push to December 2027).
- **Dates that should be re-checked next pass, because they are the ones that move:** US statutory repeal
  **1 July 2027**; UCC deemed importer **21 September 2027**; EU indirect-representative **AEO / Trust-and-Check**
  requirement **1 July 2028**; UK £135 removal **by October 2028**; EU full tariffs **~2028**.
- **No market-size figure is published for this plane.** Searches returned sizing only for "AI in retail"
  generally (around US$18.6bn for 2026, from secondary aggregators with incompatible scopes). **This KB refuses
  to give a market size for customs-classification software**, because no credible scoped figure was found.
- **Indonesia, India, Singapore:** thresholds come from secondary compilations of differing vintage that
  **disagree with each other** (one guide still lists Indonesia at US$75, a figure superseded in 2020).
  `PMK 199/2019`, `PMK 96/2023` and `CBIC Circular 4/2020` are cited by sources but were not read.
- **Nothing found for Japan or Korea** — neither repos nor a usable secondary threshold source. Declared as a
  gap rather than left silent.


## Added 2026-12-02 (pass 16) — the stored-value, loyalty & gift-card liability plane

### 69. Every gate on this plane is a threshold computed from the retailer's own data — a gate species the fleet had not yet recorded

The fleet's catalogue so far: **accreditation** (DSA Art. 40, media pass 70), **incorporation / nationality**
(CAC, China, media pass 70), **certification / approved-device list** (DPP, media pass 71), and **channel
withdrawal** (US Entry Type 86, retail pass 15). Stored value adds a fifth:

| Region | The number that triggers the obligation | Where the number lives |
|---|---|---|
| EMEA | **€1,000,000** of payment transactions over any rolling 12 months → notify the national regulator (PSD2 limited network exclusion) | The issuer's own transaction log |
| EMEA | The count of distinct **places of supply / VAT rates** the instrument can buy → single- vs multi-purpose voucher | The product catalogue |
| APAC (Beijing) | **¥200,000** prepaid balance → filing with the district commerce department, plus fund custody of **≥20% of the prior quarter's balance** | The balance sheet |
| APAC (India, draft) | **₹10,000** per Gift PPI | The card product definition |
| NA | The **dormancy clock** per state, and whether that state claims the balance | The per-card last-activity timestamp |
| — | **200 Customers** (the Open Loyalty licence, §2.1) | The customer table |

**Why this species is different, and it is the commercially important part.** An accreditation gate is opened
by an authority, a certification gate by a consortium, a nationality gate by nobody. A threshold gate is
crossed **by commercial success**, cannot be avoided by choosing a different supplier, and — uniquely — is
computed from data the client **already owns**. ⇒ **It is the only gate species where the compliance artefact
is itself a software deliverable.** Everywhere else in this KB the honest advice is "partner with a licensed
party"; here the honest advice is "instrument the ledger", and that is billable work.

### 70. The gift card's tax treatment is set by the catalogue, not by the card

Council Directive (EU) **2016/1065** (applying to vouchers issued after **31 December 2018**) splits vouchers
in two. A **single-purpose voucher** — one where the place of supply *and* the VAT due are known at issue — is
taxed **on each transfer, including issuance**, so VAT falls due on a card that is never redeemed. A
**multi-purpose voucher** is not taxed on transfer at all; VAT arises only on the **actual supply** at
redemption. Therefore: **adding one product at a different VAT rate to the set a card can buy can flip every
card you have ever issued from single- to multi-purpose and move the VAT point from issue to redemption.**
A merchandising decision silently rewrites a tax position. No open-source classifier for this was found.

### 71. Breakage is where accounting and escheat collide, and the standards are measurably not identical

Under both frameworks the cash sits as a contract liability and expected breakage is recognised **in
proportion to the pattern of redemptions**, or — if no reasonable estimate is possible — only when further
redemption becomes remote (ASC 606-10-55-48; IFRS 15 B44–B47). Crucially, **balances a state can claim are
excluded from the breakage estimate** and stay a liability until remitted, so a change in one US state's
unclaimed-property law changes the **revenue** a retailer may recognise. The wording of the constraint differs:
IFRS 15 uses "highly probable", ASC 606 uses "probable". **Source grade: the paragraph numbers come from
practitioner commentary, not from the standards themselves — primary text was not reachable this pass. Verify
before any client commitment.**

### 72. The capability this plane needs is the capability vendors reserve — and two leading platforms chose opposite sides

Measured in the trees: **Medusa ships loyalty, gift cards and store credit under MIT in the main repository**
(`packages/plugins/loyalty`, with gift-card, store-credit and RBAC integration tests). **Vendure sells its
gift-card plugin commercially**, made lawful by an **additional permission under GPL v3 §7**
(`license/plugin-exception.txt`) that lets plugins using only public APIs be distributed under another licence.
Same capability, opposite strategies, both written down in the repository — and both invisible to any tool that
reads only an SPDX identifier. This is the most consequential platform choice on the plane.

### 73. Open supply on this plane is ledger-rich and compliance-poor, and the split is clean

Four permissive, actively-maintained double-entry ledgers (Formance MIT, TigerBeetle Apache-2.0, Blnk
Apache-2.0, open-giftcard Apache-2.0 — three committed within six days of this pass) against **zero** licensed
compliance artefacts. The only NAUPA II writer/validator found anywhere carries **no licence file**. Second
consecutive pass on this KB where the most on-plane artefact is the unlicensed one (pass 15:
`Mickeyzer/tariffsense`). **The generalisable rule: open source forms around invariants and fails around
jurisdictions.** Debits equal credits in every country, so a ledger commons forms; an escheat rule differs in
every state and changes by amendment, so none can.

### 74. LATAM reproduces the approved-list gate, and it bites the buyer rather than the issuer

Mexico's SAT maintains a **padrón of authorised issuers** of `monederos electrónicos de vales de despensa`,
publishes a **second list of issuers that failed to renew** (RMF rule 3.3.1.22), can **revoke** an
authorisation for changing the contract template, trade name or product modality, and sets issuer requirements
in **Anexo 10 of the RMF 2026**. This is the certification/approved-list species the fleet first recorded in
media — but **inverted**: the sanction lands on the **employer's tax deduction**, not on the issuer's right to
trade. An unauthorised card is not illegal; it is merely **non-deductible**, which is worse for the client than
for the vendor, and it changes who in the deal is buying compliance.

### Source-quality notes for this section

- **Strongest sourced:** the PSD2 limited network exclusion threshold and its computation rules (EBA
  consultation + final-report PDFs, a central-bank FAQ, an FCA policy statement) and the Mexican SAT
  authorised-issuer regime (official SAT / `gob.mx` URLs for both padrón pages and the Anexo 10 RMF 2026 PDF).
  **The live SAT lists were not retrieved**; no issuer is asserted here as currently authorised.
- **Directive (EU) 2016/1065** voucher definitions and VAT timing: read from a EUR-Lex reference plus
  consistent commentary from several firms. **No national implementation was checked.**
- **Weakest sourced, flagged in place:** Japan's and China's prepaid regimes (law-firm blogs, a
  legal-translation site, one municipal portal); India's PPI rules are an explicit **draft** whose final
  status is unconfirmed; Brazil's Resolution BCB 494 comes from a **paywalled market-report description**, not
  a BCB normative text. The Arizona 2026 amendment is **disputed between sources** on bill number, effect and
  effective date — see `intel/market.md`.
- **Accounting paragraph numbers** (ASC 606-10-55-48, IFRS 15 B44–B47) are from practitioner commentary; the
  standards themselves were not reachable. Primary-text gap, tenth consecutive pass across the fleet.
- **Not measurable this pass:** stars, forks and open issues (proxy returns 403 for `api.github.com`,
  `github.com` and `codeload.github.com`). No such figure appears in this section.
- **Declared regional gaps:** Canada (NA); PSD3/PSR status (EMEA); South Korea, Indonesia, Australia,
  Singapore (APAC); Argentina, Chile, Colombia, Peru (LATAM); US money-transmitter licensing; the federal
  CARD Act expiry position, which is deliberately **not** asserted.

### ⚠️ Pre-existing defect in this file, recorded and deliberately NOT fixed

Trend-item headings **1 through 17 each occur more than once** (e.g. `### 1.` at three separate places), because
early passes numbered items **locally within their own section** while passes 14, 15 and 16 number them
**globally** (58–68, now 69–74). Renumbering across passes would break cross-references from
`compose/patterns.md` and `intel/market.md`, so it belongs in a **dedicated pass**, not this one. Measurement
note for whoever does it: `grep -c '^## Pattern'` and similar **prefix** counts over-report — in
`compose/patterns.md` that prefix count returns 69 against a true maximum of 66, inflated by three
`## Patterns added …` group headers. **Anchor the heading probe at both ends**, exactly as the content census
is anchored.

## Added 2026-12-02 (pass 17) — the legal-metrology plane: the fourth gate type, and the first one architecture can route around

### ★★★ The gate taxonomy gains a fourth entry, and it behaves unlike the first three

The fleet's catalogue of what keeps open source out of a regulated market stood at three, all discovered in the last two days:

| # | Gate | Attaches to | Found in | Can architecture route around it? |
|---|---|---|---|---|
| 1 | **Accreditation** (DSA Art. 40 vetted researchers) | the **actor** | media, pass 70 | **No** — you are accredited or you are not. |
| 2 | **Incorporation / nationality** (CAC filing, China) | the **legal entity** | media, pass 70 | **No** — you incorporate locally or you do not ship. |
| 3 | **Certification / approved-device list** (DPP PSE device list, AMWA certificate) | a **named product on a buyers' list** | media, pass 71 | **No** — a buyers' consortium imposes it, so no deregulation removes it. |
| 4 | **Type approval of an instrument** (NTEP CC + state seal; EU MID/NAWI; INMETRO PAM; India model approval) | the **physical device model** | **retail, pass 17** | **YES — and this is the finding.** |

**Why the fourth is different.** Gates 1–3 attach to a party or a product that the party must *be* or *own*. Gate 4 attaches to a **device in the signal path**. So the obligation can be *satisfied by someone else* and still be satisfied: buy the approved instrument, let it determine the weight, and your unlicensed, unapproved, open-source software is **lawful** — because it is a peripheral, not the instrument.

This is the first gate in the fleet's catalogue that **rewards architecture instead of punishing it**, and it inverts the media KB's conclusion from the same week. In media, the entry tier was *closed*: PEAT's analysis engine belonged to the incumbent and its terms forbade commercial evaluation. Here the entry tier is *bypassed*: the incumbent sells you the regulated part as hardware, at a catalogue price, and has no interest in your software. **A plane can be heavily regulated and still be commercially open, if the regulation lands on an object you can buy.**

**The measurement that proves it,** and it is one file: Odoo Community's `serial_scale_driver.py` (LGPL-3.0, 153 lines) implements the Mettler-Toledo 8217 protocol and, on an anchored grep, contains **zero** occurrences of `legal|approv|certif|trade|seal|tamper|calibrat|metrolog|NTEP|OIML|verif`. The best open retail weighing code on earth says nothing about compliance, and is compliant. See `repos/foundations.md` (pass 17).

**The boundary, stated precisely, because the whole engagement sits on it:** the open layer is lawful while it *transports and reasons about* a weight an approved instrument produced. It becomes an unapproved instrument the moment its own computation determines the quantity that multiplies the price. An AI model that *infers* weight — from a camera, from shelf load cells, from a smart cart — is on the wrong side of that line by construction. See the regional note on autonomous stores in `intel/market.md`.

### The commons is complete, in the wrong vertical

Measured this pass: **8 of the 10** agent-layer projects that expose a weight to an LLM are **consumer bathroom scales** (Eufy ×3, Renpho ×3, VeSync, FeelFit). For retail weighing there is **exactly one** network-shaped project, and it is GPL-3.0.

This is the fifth industry running in which the scarcity is **typed access to the domain's data**, not agents or models — and the sharpest instance yet, because here the protocol is *identical*. `MT-SICS` and `Toledo Continuous`/`8217` are what both the bathroom-scale projects and the deli counter speak. The missing layer is a few hundred lines and a PLU table. Nobody wrote it because the people writing MCP servers weigh themselves, not their produce.

### The instrument is approved by model; the unit is approved by inspection — and retailers conflate them

Corroborated across independent secondary sources in all four regions, and worth stating because it is the single most common client misconception in this plane: **buying a certified scale is step one of two.** NTEP (US) certifies a *model's design* against Handbook 44 and NCWM Publication 14; the individual unit must then be tested in place and **sealed by a state weights-and-measures inspector** before it is legal for trade. Brazil's INMETRO draws the same line explicitly — a *Portaria de Aprovação de Modelo* approves the model, **not each unit manufactured**.

The 2026 Handbook 44 text reportedly requires a software-based device to **permanently display its Certificate of Conformance number**. If that holds, it is the US analogue of WELMEC's software-identification requirement — the approval is bound to an identified build. **Neither document was readable this pass** (`nvlpubs.nist.gov`, `welmec.org`: HTTP 000 / no DNS), so this is recorded as a strongly-corroborated secondary claim and explicitly **not** as quoted text.

### The dormancy trap, and why dates beat popularity

Without star counts this pass, the clone date did the filtering — and it did it better. `taka-wang/py-scale`, still recommended by current roundups as a Mettler-Toledo reader, last changed **2015-02-02**: dormant **11 years 10 months**. Meanwhile the liveliest project in the plane, `sparkfun/OpenScale` (2026-11-30), is the one that **cannot be cleared for a deliverable** — no licence file, and four mutually contradictory prose claims. **Popularity and recency each point at a repo you should not ship.** Only bytes resolved it.

### "Open source" licence metadata keeps failing audit — now at 18% of a measured sample

Across 22 repos measured in this plane: **3 have no root licence at all** and **1 has three contradictory root licences** including an unfilled `Copyright [year] [fullname]` MIT template. That is **4 of 22 (18%)** that legal cannot clear, in a plane where every project is small and every author plainly intended to be generous. The sector-wide trend recorded in item 5 of this file is holding, and the failure is almost never malice — it is a missing file.

Three new failure shapes are documented in `repos/foundations.md` (pass 17): the **contradictory multi-licence at root**, the **prose licence with four claims and no file**, and the **untitled MIT** — the last one on `sylius/sylius`, a major platform, where a title-matching classifier returns *unknown* for a plainly MIT work.

### ★ The byte rule reaches its strongest instance in the fleet: MIT at 1070 bytes, five different files

The fleet's rule is "same size, different sha — hash or nothing". Media found MIT colliding **2-way** at 1067 bytes. This pass found MIT colliding **FIVE-WAY at exactly 1070 bytes**:

| sha256-12 | Repos carrying it |
|---|---|
| `3344398f7d4d` | `bogde/HX711`, `rnixx/HX711`, `banoz/HX711` |
| `33d5eb69a484` | `olkal/HX711_ADC`, `medlor/HX711_ADC` |
| `efa7982c9674` | `osjayaprakash/eufylife-scale-mcp`, `dwahdany/eufylife-scale-mcp` |
| `f37c1275d051` | `bogdanovich/renpho-mcp-server` |
| `9566fcf9d682` | `bbector/vesync-mcp` |

MIT additionally appeared at **1063, 1069, 1072 (two distinct shas), 1093, 1101, 1107, 1112, 1157, 1068 (untitled) and 2536 bytes** — **eleven distinct sizes in one plane**. A size-based dedupe would have merged five unrelated files and split one licence into eleven.

**Cross-industry calibration continues.** GPL-3.0 here is **35,149 bytes / `3972dc9744f6`**; media recorded 35,147 / `8ceb4b9ee5ad` and healthcare 35,147–35,149. Same family, **different bytes, different shas** — so even the canonical FSF texts are not byte-stable across repos. Apache-2.0 now has a **fifth** measured size: 10,733 / 10,741 / 11,343 / 11,357 / **11,434**.

### Regional AI-retail adoption, this pass — and the gap that is a gap

Secondary, vendor- and consultancy-sourced; figures with incompatible scopes are given as ranges in `intel/market.md`, never as a single number.

- **North America:** adoption has moved from pilot to production (Target, Gap, H&M, Walmart named), with one survey putting **89% testing but only 33% fully implemented**. Retailer-built assistants are the growth story: Amazon's Rufus MAU reported **+115% YoY** in Q1 2026, Walmart's Sparky WAU **more than doubled** in the quarter to 2026-05-01. Adobe-reported data has **39%** of surveyed consumers using AI to shop.
- **EMEA:** the readiness gap is the story. McKinsey (March 2026) puts just **15%** of European retailers' AI investment in the commercial domain; Retail Economics data cited in trade press has **95%** using or testing AI in marketing/e-commerce but only **5%** reporting scalable ROI.
- **APAC:** no retail-specific adoption figure could be sourced for China, India or Japan — **this is recorded as a gap, not as low adoption.** Regulation is the differentiator (see market.md).
- **LATAM:** retail/e-commerce ranks **second by sector adoption** in one regional survey. A widely repeated "15–25% rise in average ticket" claim **carries no source in the report that states it** and was not published as a figure.

### A measurement-instrument note for the fleet: my own probe failed the way the inherited warning predicted

Checking which repos *claimed* a licence in prose, an unanchored `grep -ioE '(MIT|Apache|GPL|...)'` returned matches inside `li**mit**ations`, `com**mit**ted` and `**mit**ee` — the same class of error as media's `NGA`-inside-`engagement` result, reproduced in a different direction (content, not headers). **Anchor every probe on both ends, in both halves — and when a hit count looks implausibly high for an acronym, suspect the probe before the finding.** The corrected anchored probe is what produced the SparkFun four-claim result.
## Added 2026-12-02 (pass 18) — the product-safety recall & notification plane: the fifth gate type, and the first one the regulator imposes on itself

### 1. The finding: the regulator publishes the outcome and rations the input

This plane's structure is set by an asymmetry in how regulators publish, and it runs **opposite to every other
plane in this KB**. Elsewhere the pattern is a closed data source with an open tooling ecosystem around it. Here:

- **Downstream — what has already been recalled — is unusually open.** `FDA/openfda` is **CC0 1.0** (measured:
  `COPYING.txt`, 7047 B, `6d489af62926`) — a public-domain dedication, the most permissive artefact anywhere in
  this KB. The CPSC recalls API is public and keyless. The EU Safety Gate publishes its alert history. A commons
  formed on top immediately.
- **Upstream — declaring a new recall — is closed by identity and by queue.** No open-source tool files into any
  regulator's channel.

**Measured, not inferred: 6 repos consume public recall feeds; 0 file into a regulator.** That ratio is the whole
plane in one number, and it tells a studio exactly where the buildable work is.

### 2. ★ The fifth gate type: CAPACITY-RATIONED INTEGRATION

This KB's running catalogue of what ends an engagement that lacks it:

| # | Gate type | Instance | Who imposes it | Can architecture route around it? |
| --- | --- | --- | --- | --- |
| 1 | **Accreditation** | DSA Art. 40 vetted-researcher status | Regulator | No |
| 2 | **Incorporation / nationality** | CAC filings, China | State | No |
| 3 | **Certification / approved-device list** | AS-11 conformance certificate; DPP's PSE device list | **A consortium of buyers** | No — no liberalisation removes it |
| 4 | **Type approval** | NTEP / MID / PAM / BIS model approval (pass 17) | Regulator | **Yes** — buy the approved instrument, build beside it |
| 5 | **Capacity-rationed integration** *(new, pass 18)* | CPSC eFiling Software Developer accounts | **The regulator's own engineering capacity** | **Partly** — sandbox now, client holds production identity |

**Why type 5 is genuinely different and not a variant of the others.** Integrating with CPSC eFiling requires a
*Software Developer* account, requested **by email**, with development done against developer accounts rather than
live importer accounts — and access granted **first-come, first-served, limited according to the CPSC's development
capacity.**

There is **nothing to qualify for** (unlike accreditation), **nothing to buy** (unlike type approval), **nobody to
lobby** (unlike a buyers' consortium), and **no nationality to acquire**. The constraint is the *regulator's own
engineering resource*. It is the first gate in this catalogue where the limit is the gatekeeper's capacity rather
than the applicant's qualification — and therefore the first one that **no amount of client budget, credential or
diligence can shorten.**

**The commercial consequence, which is sharper than the compliance one:** you cannot promise a client a **production
integration date**, because the queue is not yours and nothing moves you up it. Scope the integration as
*time-and-materials against a sandbox, with production cutover as a separate milestone triggered by the regulator*.
A fixed-price delivery date on this component is a commitment made on someone else's roadmap.

### 3. The second gate in the same plane: standing. The filer cannot be us.

Distinct from type 5 and binding even where no queue exists. The notification must be made by the **economic
operator of record** — manufacturer, importer or authorised representative:

- **EU:** the Safety Business Gateway is the mandatory route for dangerous-product and accident reports (per the
  Commission's guidelines **C/2025/6238**, as reported by multiple compliance sources). A **distributor's duty under
  GPSR Art. 12** is to inform the manufacturer or importer and ensure corrective measures are taken — *not* to file
  as the operator. **A retailer that is only a distributor is not the filer**, which is a point worth making early
  to a retail client who assumes otherwise.
- **US:** the eFiling account belongs to the **importer**; filing may be delegated to a named trade partner, but the
  obligation does not transfer.

**Therefore the plane's architectural invariant: build the preparer, never the filer.** It is the exact structural
sibling of pass 17's "the AI may read the weight but never set the price" — an invariant enforceable in the design,
stated as an asset rather than a caveat, and the sentence that makes a compliance buyer relax.

### 4. Regional divergence is structural here, not just numerical

The full regional detail is in `intel/market.md` (pass 18). The shape that matters for strategy:

- **EMEA has the richest obligation set and the only published artefact to build against** — a notice **template**
  fixed by Implementing Regulation (EU) 2024/1435, plus a wording prohibition in Art. 36(2). A template plus a
  prohibited-lexeme rule is the one thing in this plane that is cleanly, immediately buildable (Pattern 74).
- **APAC is the only region where the obligation lands on the platform rather than the brand.** China's SAMR
  announcement of **2025-06-12** on online consumer-product recalls requires e-commerce platform operators to
  conduct dynamic monitoring of defective goods published by the market regulator and to stop their sale; a joint
  **SAMR + MOFCOM** measure of **2026-02-13** extends recall supervision to imported food sold through cross-border
  e-commerce, requiring platforms to supervise sellers and suspend non-compliant ones. A **draft** Food Safety Law
  revision would go further and require the platform to **conduct the recall in the first instance** where a seller
  refuses, with a right of recourse. **This makes a marketplace, not a brand, the buyer of recall tooling in
  China** — a different sales motion from every other region.
- **LATAM's distinctive feature is a cross-border trigger.** Reporting indicates that a voluntary recall conducted
  in another jurisdiction creates a **communication duty to Senacon** where the product was placed on the Brazilian
  market, and that a recall must then also be conducted in Brazil. A multinational client's EU or US recall can
  therefore **create a Brazilian obligation automatically** — the kind of coupling that is invisible on an org chart
  and expensive to discover late.
- **North America is where the data is open and the write channel is rationed** (§2 above).

### 5. "Open source" in this plane is thinner than the search results suggest, and tree size is what exposes it

Of the repos surfaced by search as peers, measurement separated them decisively. Two entries presented alongside
real projects turned out to be **5 files and 9 files, both with no licence file in root**, one of them last
committed **2022-12-10**. The real foundations measured 306–491 files. **File count plus last-commit date did the
work that a star count is usually asked to do** — and it did it better, because neither stub's problem was
popularity.

**This reproduces, in a second industry, pass 71's media finding**: a tree-size probe separates a landing page from
an engine. It is now a fleet technique, not a one-off.

### 6. Licence metadata: Apache-2.0 at five sizes, AGPL one byte apart, and a method correction that matters

Full tables in `repos/foundations.md`. The headline numbers: **Apache-2.0 now measured at five distinct byte sizes
in this KB** (10173 / 10733 / 11317 / 11343 / 11357 B), with 11357 B / `c71d239df917` appearing **byte-identical in
four unrelated repos**; **MIT at five sizes inside a 17-byte band**, all with distinct hashes; and **AGPL-3.0 at
34523 B** against pass 16's **34522 B** — *one byte apart, different hashes, different industries*.

**★ The correction, and it is a correction to the fleet's method, not to a datum.** This pass observed that
`drakep/recall-relay`'s root `LICENSE` is byte-identical to its own vendored `vendor/agentify-website/LICENSE` and
came within a paragraph of publishing the inference "recall-relay is a fork of agentify-website". **That inference
is false.** The same bytes are in GS1's and openepcis's repos, which are unrelated to each other and to agentify:
11357 B / `c71d239df917` is just the commonest stock Apache-2.0 file on GitHub. **Hash identity of a stock licence
text is evidence of the licence and of nothing else — never of provenance.** Pass 71's `dvrescue` fork proof holds
because it compared two slugs of *the same named project* and leaned on an **identical file count** as well.
**Tree identity is the discriminator; a licence hash cannot carry provenance weight.** Any pass reusing the
byte-comparison technique must keep those two claims apart.

**Two new metadata failure modes** (seventh and eighth in the taxonomy), both producing a false *"unlicensed"* verdict
on copyleft work — the costlier direction, because it invites the code into a proprietary deliverable:
`frappe/erpnext`'s artefact is **`license.txt`, lowercase** (GPL-3.0 — a case-sensitive `-name 'LICENSE*'` probe
misses it entirely), and `odoo/odoo`'s root `LICENSE` **opens with a pointer sentence**, not licence text, so any
first-line classifier returns "unknown" on one of retail's most deployed LGPL-3.0 codebases.

### 7. ★ The source limit, upgraded from a symptom to a diagnosis — act on this, fleet

**This is the eleventh consecutive fleet pass without primary regulatory text.** All 9 primary sources probed
returned **HTTP 000** via `curl`: saferproducts.gov, api.fda.gov (food and device enforcement), the EU Safety Gate
portal, EUR-Lex, cpsc.gov, Health Canada recalls, productsafety.gov.au and gov.br.

**What is new is the cause.** Retrying two of them through `WebFetch` returned **`getaddrinfo ENOTFOUND`** for both
`eur-lex.europa.eu` and `www.saferproducts.gov`, with the explicit explanation that **a host fails to resolve this
way when it is outside the session's allowed network domains.** So:

- These sites are **not down, and not blocking us** — they are **outside this session's network allowlist**.
- `curl`'s HTTP 000 and `WebFetch`'s DNS failure are **the same condition** reported two ways. Ten passes have been
  recording the symptom.
- **The remedy is a configuration change, not a retry**: the environment's network policy must allow these hosts.
  Until then, **stop spending pass budget probing primary sources** — the result is known in advance.

**What this costs, stated plainly.** The instruments named in this pass are corroborated as to *existence and shape*
across independent secondary sources (law firms, standards bodies, trade press, regulator-hosted PDFs located but
unreadable). **Not one clause number, deadline or penalty figure from them is ours to quote.** Scope every rule
table as client-supplied legal input and the engine as our asset.

### 8. Live disputes — do not resolve these in a client deliverable

- **GPSR reporting clock: DISPUTED.** One source argues explicitly that GPSR sets **no single universal 72-hour
  deadline**, against others describing the duty as "immediately" for dangerous products and "without undue delay"
  for accidents (Arts. 9(8), 20). **Quote no GPSR clock.**
- **Brazil's clocks: SOURCES DISAGREE.** 24 hours to notify Senacon that an investigation has begun; ~10 days for
  the investigation itself, extendable; **two business days** from the decision to recall. The documents range from
  2019 to 2024. **Confirm the current ordinance before citing any of them.**
- **China's food-recall clocks: DO NOT CITE.** One source reports levels 1/2/3 moving to 24/36/48 hours from
  24/48/72, dated "December 2026" — and its own date is inconsistent with the date of this pass. The draft Food
  Safety Law revision and the Product Quality Law revision are **drafts**; status unconfirmed.
- **Japan: a direct conflict between an agency and a practitioner guide.** The Consumer Affairs Agency's own English
  guidance states that serious product incidents **occurring abroad are not subject to report**, while a third-party
  guide states that an overseas seller selling into Japan through a digital platform is **treated as the importer**
  and so falls under the 10-day rule. **Flagged, unresolved.** An overseas-seller client must confirm its status
  with the Agency.
- **Senacon's 2026-11-30 action against AliExpress and Alibaba was an advertising takedown order, not a recall.**
  Recorded precisely because it is the kind of item that gets cited loosely as recall enforcement.

### 9. Market sizing: three incompatible scopes, published as a range, and one refusal

Figures located, with their scopes named:

| Figure | Scope as the source states it | Source grade |
| --- | --- | --- |
| **$663.84 M (2025) → $710.84 M (2026)**, CAGR 7.06% to ~$1.07 B by 2032 | "product recall management software" | Market-research vendor; **the narrowest and most defensible scope** |
| $2.5 B (2025), ~15% CAGR to 2033 | "product recall management software" — same label, **~3.5× the figure** | Market-research vendor |
| ~$5.5 B (2025), ~12% CAGR | same label again; **internally inconsistent** — the same page gives $5.5 B for 2022 | Low; do not use |
| $4.8 B (2025), of which software $3.0 B (62.5%) | product recall **insurance** platforms | Adjacent category, not this one |
| $1.71 B (2025) → $2.14 B (2026) | "AI-driven product recall prediction" | Adjacent category |

**Three vendors attach figures differing by ~8× to the same label.** Published here as a **range with the scope
named**, never as a single number: *recall-management software is somewhere between ~$0.7 B and ~$2.5 B in 2026
depending on whose scope you accept, and the lowest figure is the one whose methodology is most clearly stated.*

**And the refusal:** this KB publishes **no figure** for *recall compliance tooling for retailers specifically* —
the segment this plane describes. No credible sizing exists for it. Quoting a retail-AI total, or a recall-insurance
figure, as if it sized this plane is the error the source-grade section at the top of `intel/market.md` exists to
prevent.

## Added 2026-12-02 (pass 19) — the in-store loss & organised-retail-crime plane: the sixth gate type, and the only one with nothing to apply for

### 1. ★★★ The finding: three regulators, three continents, five years apart — and every decision turned on the same test

This plane has something no other plane in this KB has had: **a set of published, reasoned decisions about the exact
system a client would ask us to build.** Not guidance about a category — decisions about retail cameras used to
catch theft. There are three, and they converge on one test.

| Decision | Date | What was deployed | Why it failed |
|---|---|---|---|
| **AEPD v. Mercadona** (PS/00120/2021, Spain) | 2021-07-27 | Facial recognition in **48 stores** to detect people with convictions or restraining orders | The system captured **every** entering customer, including children **and Mercadona's own employees**; the impact assessment never assessed the risk to employees; and the company **"confused *utilidad* with the objective *necesidad*"** of the measure. €2,520,000 (reduced 20% from >€3.1 M for voluntary payment), seven GDPR articles breached. Paid without contesting; pilot stopped. |
| **FTC v. Rite Aid** (US) | 2023-12 | Facial recognition across stores, 2012–2020, to flag suspected shoplifters | **Process, not purpose.** The FTC found Rite Aid never tested accuracy before or after deployment and never trained staff that the system produced false positives. In one five-day stretch it generated **900+ alerts across 130+ stores all matching one person**; an **11-year-old** was stopped and searched. Remedy: **five-year prohibition**, deletion of the biometric data **and of the algorithms built from it**, consumer notice, annual CEO certification. |
| **OAIC v. Kmart Australia** | 2025-09 | Facial recognition in **28 stores**, June 2020 – July 2022, **specifically to tackle refund fraud** | No notice, no consent; the unlawful-activity-investigation exemption rejected; collecting biometrics from **everyone entering 28 stores when only a small proportion may have been involved** was **disproportionate**; the system had **limited utility**; and **less privacy-intrusive methods were available**. Ordered to stop and to publish an apology within 30 days. **No financial penalty.** |

**The test is necessity, not usefulness, and no decision turned on the technology.** Not one of the three says the
model was inaccurate as such, or that cameras are forbidden. Mercadona lost for conflating *useful* with
*necessary*. Rite Aid lost for never measuring. Kmart lost on proportionality and on the existence of a gentler
alternative. **A client who asks for a better detector is asking for the thing that was not the problem.**

### 2. ★★★ The sixth gate type: PROPORTIONALITY — assessed after the fact, and there is nothing to apply for

The fleet's gate catalogue holds five types: accreditation (DSA Art. 40), incorporation/nationality (CAC, China),
certification / approved device list (AMWA, DPP), the metrology gate pass 17 found *architecture can route around*,
and the capacity-rationed integration pass 18 found *the regulator imposes on itself*. This plane adds a sixth, and
it behaves unlike all of them:

- **There is no application, no list, no certificate, no registry, no queue.** You cannot become compliant by
  obtaining permission, because nobody issues any. The OAIC guidance (29 July 2026) is explicit that it is
  **neither a blanket ban nor an approval**, and that each store deployment requires its own assessment.
- **The gate's height is set by the size of the population you scan, not by the capability you deploy.** The same
  camera, model and vendor are lawful or unlawful depending on how many non-suspects are enrolled. Kmart's 28
  stores failed on exactly this ratio.
- **It is assessed retrospectively, by someone who already knows the outcome.** The three decisions above were all
  made after years of operation — 8 years (Rite Aid), 2 years (Kmart), months (Mercadona).
- **Therefore it is the only gate in the catalogue that architecture alone can close**, and it closes it completely:
  narrow what you infer and whom you enrol, and the gate stops existing. Pass 17's metrology gate could be routed
  around by moving inference *beside* the signal path; this one is routed around by **not identifying anyone**.
  That is a stronger result, because it costs nothing to ask permission for.

**Consequence for a studio engagement, and it inverts the obvious pitch:** on this plane the defensible deliverable
is not a detector. It is the **necessity file** — the baseline measurement, the impact assessment, the
less-intrusive-alternatives comparison, the retention schedule and the accuracy test regime — plus a detector
deliberately built so that it has nothing to identify. Pattern 77 and Pattern 76 respectively.

### 3. ★★★ And the evidence this gate demands was retracted and discontinued by the industry's own trade body

The gate requires evidence of necessity. Here is what happened to the evidence base, and it is the sharpest finding
of this pass:

- The **NRF discontinued the National Retail Security Survey in 2024, after 32 years** — the series that produced
  the industry's shrink dollar figures.
- Before that, the NRF **retracted** its claim that organised retail crime accounted for tens of billions in 2023
  losses, after the figure was found to rest on a faulty statistic.
- The **last shrink dollar total is fiscal 2022: $112.1 B** — and this KB could only obtain it from a secondary
  blog, not from the NRF.
- The replacement publication, *Impact of Retail Theft & Violence 2026* (66 companies, 143 brands, ~$1.7 T annual
  sales), reports **trends and percentages, not shrink dollars or shrink as a share of sales.**

**So: the regulator asks "was this necessary?", and the number most often used to answer that question has been
withdrawn by the body that published it, and the survey that generated it no longer runs.** That is not a
rhetorical flourish — it is the reason a necessity file has to be built from the *client's own* loss data, store by
store, before any camera is specified. There is no industry figure left to borrow.

### 4. ⚠️ Two numbers in the same 2026 report point in opposite directions — publish both or neither

From the NRF's 2026 report: shoplifting incidents **−12.4%** and merchandise theft **−8.1%** in 2025 versus 2024.
From the same body of 2026 reporting: retailers reporting increases in **repeat offenders (50%)**, **ORC incidents
(40%)**, **walkout/pushout thefts (37%)**, and phone scams up per **69%** of respondents. A separate NRF pulse
survey has **65%** naming ORC their top holiday theft concern.

These are not contradictory, and the distinction is the whole point: **the falling numbers count incidents; the
rising numbers count respondents' perceptions.** A deck that shows only the rising series is selling. A deck that
shows only the falling series is dismissing a real operational problem. **Quote them as a pair, labelled with what
each one counts.** Non-NRF sources put ORC at roughly **10% of shrink**; this KB could not verify that against the
publisher's own report and does not rely on it.

### 5. Regional divergence is a timing story, and the timing just moved in one region only

**The EU AI Act deadline moved. The GDPR deadline never did.** The Digital Omnibus — **Regulation (EU) 2026/1744**,
published in the OJ **2026-07-24**, in force **2026-07-27** — pushed Annex III high-risk obligations from
**2026-08-02** to **2027-12-02**. Retail biometric identification sits in that Annex III band, so its AI Act
obligations are now ~16 months away. What did **not** move: **Article 50** transparency duties (applying since
2026-08-02) and **Article 5** prohibitions, including **5(1)(f)** emotion inference in the **workplace**, in force
since **2025-02-02**.

**The trap this sets, and it is the one a client will walk into:** "the AI Act was delayed" is true and nearly
irrelevant here, because **the instrument that actually decided every European case on this plane is the GDPR**,
and it has applied since 2018. Mercadona was fined under GDPR, not under the AI Act. **Advising a retailer that
they have until December 2027 would be advising them into the Mercadona fine.** Private-sector retail facial
recognition is *not* prohibited by AI Act Article 5 — the Article 5 biometric prohibitions address untargeted
scraping and real-time remote identification **by law enforcement** — so the AI Act is the lesser constraint, and
the special-category rules on biometric data are the operative one. (This KB has not read Regulation (EU) 2024/1689
Article 5 in primary form this pass; see §8.)

### 6. The commons is in the right vertical this time, and the copyleft has moved to the detector

Pass 17 found a commons that existed but sat in the wrong vertical. This plane is the opposite: **a retail-specific,
permissive, actively maintained reference implementation exists** — `intel-retail/loss-prevention`, Apache-2.0,
pushed 2026-12-01, shipping named **fake-scan and sweethearting** scenarios. The constraint has moved one layer
down: the **detector and tracker** layer is where AGPL-3.0 sits (`ultralytics` 34 523 B, `boxmot` 34 715 B), and
**six repositories declare a permissive root licence while pinning it**. Crucially, **every AGPL component in that
layer has a permissive substitute** (`supervision` MIT, `sahi` MIT, `mmaction2` Apache-2.0), which is why this is a
build task (Pattern 78) rather than a blocker. The honest comparison with pass 11's labour plane: there, what we
could build could not store anything and what stored everything could not be built on. **Here, the whole stack is
buildable; only one pip line has to change.**

### 7. ★★★ Licence metadata failed audit in four new ways, and one of them crosses licence families

Full detail in `repos/foundations.md`. Summarised because the fleet keeps a register: (a) a licence file whose
first line is the **project name** (`boxmot` → a first-line detector reads "unknown" over an AGPL work);
(b) an Apache file whose first line is a **copyright notice** (`mmaction2` → permissive work reads as unknown and
gets discarded); (c) an MIT file carrying a **UTF-8 BOM** (`Guardian-Eye`, 3 of 1074 bytes — defeats a digest
allowlist *and* a `head -1` match with three invisible bytes); (d) **the first cross-family size collision the
fleet has recorded** — GPL-2.0 at **18 092 B** against a previously recorded Apache-2.0 at **18 096 B**, four bytes
apart. (a) and (b) are symmetrical and both fail toward "unknown"; (c) and (d) fail toward *wrong*, and (d) fails
in the expensive direction — reading copyleft as permissive.

**Instrument rule reached from two directions this pass: hash, not size — and strip the BOM before you compare the
first line.** Also measured: `logicPOS`'s GPL-3.0 licence is **sha-identical** (`589ed823e9a8`) to one this KB
recorded in pass 16 for an unrelated owner on an unrelated plane, which is the control that proves the digest
identifies a real upstream text rather than a per-project edit. **I checked the corpus before claiming that length
was new, and it was not.** A novelty claim is a measurement, not a presumption.

### 8. ⚠️ The source limit, stated as a limit — the fleet's eleventh consecutive pass without primary regulatory text

**`www.oaic.gov.au` does not resolve from this session** (outside the allowed network domains), and no primary text
was read this pass. Everything regulatory above comes from secondary reporting — law-firm notes, trade press,
regulator press coverage — and is attributed as such. Specifically **not** read in primary form: the OAIC Kmart and
Bunnings determinations, the ART's February 2026 Bunnings decision, the AEPD resolution PS/00120/2021, the FTC
order against Rite Aid, Regulation (EU) 2024/1689, Regulation (EU) 2026/1744, the CAC Measures, Japan's amended
APPI, Chile's Ley 21.719 and Brazil's ANPD Technical Note 5/2025. **The rule this KB reached three compliance
planes ago stands: do not quote a threshold, percentage or commencement date to a client without reading the
official gazette.** Figures below carry that warning inline.

Two instrument notes worth keeping: my repo-measurement harness was **validated with a deliberate negative
control** before use (a nonexistent slug, which it correctly reported as a failure rather than filling a blank),
because the media KB's harness once hashed the string `null` and produced the same digest for nine repos. And the
corpus census that selected this plane was run with **both halves anchored** — body text and headings — after the
media pass found an unanchored heading probe reporting 23 hits for `NGA` that were all substrings of
"e**nga**gement". Here, the same anchoring showed `shoplift` 0, `shrinkage` 0, `CCTV` 0, `video analytics` 0,
`exception reporting` 0 and `DPIA` 0 across 1.4 M characters of corpus — which is why this plane was opened.

### 9. Live disputes — do not resolve these in a client deliverable

- **CORCA's legislative status.** H.R. 2853 passed the House **2026-05-12, 348–60, under suspension**; received in
  the Senate and referred to Judiciary **2026-05-13**; companion **S. 1404**. RILA reported in July that the Senate
  **included** CORCA as an amendment to the FY2027 NDAA; the National Police Association's October statement says
  it was **offered** as an amendment and the companion remains in committee. **"Offered" and "adopted" are not the
  same, and no source confirms enactment.** State the bill number and the House vote; do not state that it is law.
- **Mercadona's store count:** 48 per most reporting, 50 per a Catalan outlet. Unresolved.
- **The UK statute's year.** Sources name the **Crime and Policing Act 2026** (s. 45 standalone offence of
  assaulting a retail worker; repeal of the provision making shop theft under £200 summary-only). This KB's own
  query assumed 2025 and the sources corrected it. **Verify the year and the section against legislation.gov.uk
  before citing.**
- **Rite Aid order approval:** the order required bankruptcy-court approval; this KB could not confirm it was
  granted.
- **BIPA retroactivity:** SB 2979 (signed 2024-08-02) is reported to have been held retroactive by the Seventh
  Circuit. Reported, not read.
- **Kmart and Bunnings on review:** an Administrative Review Tribunal review of the Kmart determination is
  reported; the ART's Bunnings decision (February 2026) is reported to have affirmed aspects of the 2024
  determination. Neither decision text was read.
- **Chile's commencement date is contested *right now*** — see `intel/market.md`, LATAM.
- **Facewatch's `300,000 scans` figure and the claim that it seeks rules that would lock out rivals** come from a
  single outlet and are recorded as **claims, not data**. The same applies to the Australian Retail Association's
  cited **~80% shopper support** figure.

### 10. Market sizing: a range with the scope named, and a refusal

| Figure | What it actually scopes | Grade |
|---|---|---|
| **$112.1 B** shrink, **fiscal 2022** | Total US retail shrink, all causes — **the last dollar figure the NRF series produced before it was discontinued in 2024**, and obtained here only via a secondary blog | Historic; **4 years stale**; do not present as current |
| **1.4% → 1.6% of sales** (2022) | Shrink rate, same discontinued series | Historic, secondary |
| **~$1.7 T** | *Annual sales represented by the 66 companies / 143 brands in NRF's 2026 report* — **a sample descriptor, not a loss figure** | Frequently misquoted as a market size; it is not one |
| **~10% of shrink** attributable to ORC | Vendor estimate | Unverified against the publisher's own report |
| **−12.4% / −8.1%** (2025 vs 2024) | Shoplifting incidents / merchandise theft, incident counts | Usable **as an incident trend**, with the counterpart in §4 |

**The refusal, and it is the whole point of §3:** this KB publishes **no current dollar figure for retail shrink,
for organised retail crime losses, or for the loss-prevention technology market**, because the industry's own
series was retracted in part and then discontinued, and no replacement publishes dollars. **Quoting a 2022 figure
as today's, or a sample descriptor as a market size, is the error this section exists to prevent** — and on this
plane it is not merely sloppy, it is the precise error that cost Mercadona €2.5 M: presenting usefulness as
necessity on evidence that does not support it.

## Added 2026-12-02 (pass 20) — the payment-acceptance & card-present plane: the seventh gate type, and the only one the commons documents itself

### 1. The gate catalogue gains its seventh type, and this one is imposed by the buyers

Retail's catalogue so far: **type approval** (pass 17, legal metrology), **standing to file** (pass 18, recall),
**nothing to apply for** (pass 19, in-store loss). This pass adds:

> **CERTIFICATION AND APPROVED-DEVICE LISTING, STACKED THREE DEEP, IMPOSED BY A CONSORTIUM OF BUYERS.**

Three independent approvals sit between working code and a processed transaction, and clearing one does nothing
for the others:

1. **The device** must be on the approved-device list maintained by the standards body the card networks founded.
2. **The kernel** must be certified against a specification, **on specific hardware** — not in the abstract.
3. **The acquirer** must permit it on its network. This is the one no certificate alone resolves.

**Why this type is harder than a regulator's.** It is the same structural conclusion the fleet reached in media:
a buyers' consortium sets these rules, so **no liberalisation removes them** — there is no legislature to lobby
and no deregulatory cycle to wait for. Unlike pass 18's gate, the bottleneck is not a regulator's engineering
capacity; unlike pass 17's, it cannot be routed around architecturally. It can only be **bought from someone who
already holds it**, or **avoided by not touching the card**.

### 2. What makes this gate unique in the whole fleet: the commons announces its own ceiling

Across six prior retail gates and three media gates, the gate had to be *discovered* — in licence small print
(media's PEAT), in a regulation, in a device list. **Here the open-source projects document it themselves, in
their own READMEs**, which makes it the most honest commons this KB has measured and the easiest to explain to a
client:

> *"Without certification (even with TBH), no acquirer will permit a transaction to be processed in its network.
> Also, typical EMV kernels are implemented by Point of Sale manufacturers and always run on secure hardware
> (as per the EMV Book and PCI PTS)."* — `greenboxal/emv-kernel`, README

> *"In order to use these kernels in a production environment where association cards are going to be accepted,
> the kernel needs to be certified on specific hardware. If there are any vendors making EMV level 1 certified
> hardware and who are interested in integrating this kernel onto their devices, please contact me."*
> — `vicente-da-silva/dcemv`, README

> *"Some features are not fully implemented, like RRP, Magstripe, IDS, nor is the code certified."*
> — `MohamedHassanNasr/emv`, README

**Compare this with media's PEAT finding.** There, a tool advertised as "open source except for a proprietary
analysis engine" turned out to have an engine copyrighted by the incumbent hardware vendor, with terms
forbidding commercial evaluation — a *concealed* closure. Here the closure is **stated on the front page**.
⇒ A standing rule for the fleet: **when a commons documents its own ceiling, quote the commons.** It is the
cheapest and most credible evidence a studio can bring, because it cannot be read as the consultant's excuse.

### 3. The controlled test ran inside a single transaction — and in one region the invariant is law

Same retailer, same shopper, same basket, same store, same week. **The only variable is whether the card is
physically present.**

| | Card **not** present | Card present |
|---|---|---|
| Repos measured | 3 | 9 |
| Permissive licence | **3 of 3** (Apache-2.0) | **0 of 9** |
| No licence grant at all | 0 | **4** |
| Last commit within 7 days | **3 of 3** | 1 of 9 |
| Dormant (2014–2023) | 0 | **8 of 9** |
| Certificate required to deploy | none | device + kernel + acquirer |

This is the third consecutive fleet pass to find its central result in a **controlled comparison where only one
variable moves** (media pass 71: one delivery spec permitting any tool for automated QC but a listed device for
photosensitivity; pass 70: accreditation and nationality). The method is now established: **look for the place
where the same buyer, in the same document or the same transaction, treats two near-identical things
differently. The difference names the gate.**

**And the invariant is not merely good architecture — in India it is the rule.** Secondary reporting on the RBI's
2026 consolidated card directions (25 earlier circulars merged into one framework) states that entities in the
card payment chain **other than issuers and networks are prohibited from storing actual card data** for
card-not-present transactions, with only the last four digits and issuer name retained for reconciliation, and
that card-on-file tokenisation was extended to **cross-border** e-commerce in October 2026 so card details are
not stored on foreign merchants' servers. ⚠️ **The RBI circular text was not read** — see §10. But the direction
of travel is unambiguous and it points the same way as the architecture: **the lowest-scope design is becoming
the only lawful one.**

### 4. The licence gradient runs backwards on this plane, and it is a commercial fact

Everywhere else in this KB, permissive components sit at the edges and copyleft in the core, so the
socket-and-link pattern resolves it. Here the gradient inverts: **the permissive components sit where the card is
absent, and the single open component that reaches a physical card terminal is AGPL-3.0** — OCA's
`pos_payment_terminal`, whose manifest declares `"license": "AGPL-3"` (read first-hand, branch `18.0`, 969 B).

So "Odoo Community is LGPL-3.0, so our POS work is fine" is **wrong at exactly the module that touches the
terminal**. Network copyleft is the one licence family that actually reaches a hosted deliverable, and on this
plane it guards the one door that matters. There is **no permissive, maintained, open-source path from a POS to a
physical card reader.**

### 5. Where the gate is moving, and why that is the product rather than the risk

The gate is not static, and the client controls none of it. Secondary sources report that the approved-device
horizon for one widely-deployed device generation was **extended from 2026-04-30 to 2027-04-30**, that the
extension **does not permit new approvals** under that generation, that new submissions under the older SoftPOS
routes **closed during 2026** in favour of the consolidated mobile standard, and that the mobile standard carries
a fixed-term listing with annual assessment. ⚠️ **Not one of these dates was verified** (see §10).

**Read the structure, not the dates.** A buyers' consortium sets expiry schedules, has moved them before, and
will move them again. The retailer must plan capital against dates it cannot negotiate. **That is precisely why
an estate-tracking tool is valuable** (Pattern 81) — not despite the dates moving, but because they move.

### 6. Two licence-metadata failure modes reproduced in new families, and a new one found

Reproduced from media, in families media did not cover:

- **The grant under a non-standard filename.** `lumag/emv-tools` carries its GPL-2.0 in **`COPYING`**, with **no
  `LICENSE` anywhere**. A detector keyed on the filename `LICENSE` reports it **unlicensed** — the same
  two-signed error media found on `bavc/qctools`: either a good tool is discarded, or a copyleft work is waved
  into a proprietary deliverable.
- **The byte-identical grant across unrelated owners.** That same `COPYING` is **byte-identical** to
  `strexp/card42`'s `LICENSE` — **26 530 B, `dc626520dcd5`, both** — different owners, different filenames,
  identical bytes. ⚠️ And note the trap: a dedupe-by-hash would conclude "one licence, applied consistently",
  which is true of the *text* and says nothing about the *works*.
- **Vendored grants below root.** `vicente-da-silva/dcemv` has **1 root licence file and 6 below it**. A
  recursive `find -iname 'licen*'` scores it as licensed seven times over. **Count by location: only the root
  (or the path the manifest names) grants on *this* work.**

**New — the seventh failure mode in the fleet catalogue: THE LICENCE THAT EXISTS ONLY AS A README ASSERTION.**
`greenboxal/emv-kernel` has **zero licence files across 184 tracked files**, and its README §License is the bare
word **`MIT.`** — no copyright holder, no year, no grant text. This is not "sources disagree". MIT **requires the
copyright notice to be reproduced**, and there is no notice to reproduce, so the licence is **unexecutable as
written**. A file-based scanner says "unlicensed"; a metadata/README scanner says "MIT"; **both are defensible and
the repo is unusable either way.** Its fork `Toysoft/emv-kernel` inherits the identical README, so the defect
propagates. ⇒ **Record the licence's artefact, not just its name. A licence with no holder is not a licence.**

### 7. ⚠️ CORRECTION TO OUR OWN INSTRUMENT — a keyword licence classifier mislabels the entire GPL family as AGPL

This pass's first licence classifier matched content keywords in order and tested `"gnu affero"` before
`"gnu lesser"`. **GPL-3.0 section 13 is titled *"Use with the GNU Affero General Public License"*.** Therefore
**every GPL-3.0 and LGPL-3.0 file was reported as AGPL-3.0.** Measured consequences, before correction:

| Repo | Classifier said | True licence (by document title) | Bytes · sha256 |
|---|---|---|---|
| `odoo/odoo` | ~~AGPL-3.0~~ | **LGPL-3.0** | 43 529 B · `abc09dad5f84` |
| `frappe/erpnext` | ~~AGPL-3.0~~ | **GPL-3.0** | 34 916 B · `f333043685c8` |
| `OCA/pos` | AGPL-3.0 | **AGPL-3.0** ✅ | 34 523 B · `0d96a4ff68ad` |

**Why this one matters more than a tidy-up.** AGPL-3.0 versus LGPL-3.0 is the difference between *"cannot be used
in a hosted deliverable without releasing it"* and *"link it over a socket and ship"*. A classifier with this bug
**condemns Odoo and ERPNext wrongly** while **correctly flagging OCA** — so its output looks plausible and
uniformly conservative, which is exactly why it would survive review.

**The discriminator that works**, and the fleet should adopt it: **classify by the document title on line one**,
then confirm with the §13 cross-reference count. A true AGPL-3.0 file carries the AGPL name **as its title** and
contains **zero** instances of *"Use with the GNU Affero"*; GPL-3.0 and LGPL-3.0 each contain **exactly one**, and
mention the AGPL name three times without ever titling themselves with it. Counting mentions ranks all three as
"AGPL-ish". **Position beats frequency.**

**And the detection story is the lesson.** The bug surfaced only because the harness printed **size beside label**
and 34 916 B wearing an AGPL label contradicted the GPL-3 family length this KB had already recorded
(~34.5–35.1 kB, cross-calibrated against healthcare and media). ⇒ **Print the raw measurement next to the
derived label, always.** Media's pass-71 harness bug (a `null` hashed into one identical sha across nine repos)
was caught the same way. **A harness that fails must shout, not fill.**

### 8. ⚠️ The census trap on this plane: anchoring was necessary and not sufficient

Pass 19 established anchoring both halves of the census after media found an unanchored probe reporting 23 hits
for `NGA` inside "e**nga**gement". On this plane, **anchoring alone still produced a false positive.** Anchored
counts read `interchange` **7**, `tokeni` **5**, `PTS` **3** — **15 apparent hits** suggesting the payment plane
was already partly covered. Every one was a collision with a different plane:

- `interchange` → the English word **"interchange*able*"** (protocols, MIT files, legal claims). **Zero**
  instances of interchange fees.
- `tokeni` → **search tokenisation** (query understanding, repo-name collisions). **Zero** payment tokenisation.
- `PTS` → **Sweden's *Post- och telestyrelsen***, the telecoms regulator, from the accessibility plane —
  **not** PCI PTS.

⇒ **A homonym from another plane survives anchoring.** Anchoring fixes substring collisions; it does nothing for
whole-word collisions across domains. **Read the hits before declaring a plane covered.** Note also that an
earlier pass had already recorded `PCI` **0** in its own census and did not open the plane — the measurement was
right and sat unused for four passes.

### 9. Live disputes — do not resolve these in a client deliverable

- **The US interchange settlement's status.** Reporting describes a judge calling the deal fair and reasonable in
  June 2026, other sources describe only **preliminary** approval, and a hearing on **2026-11-16** was reported
  with roughly **1 000 merchants objecting** (NRF "disappointed"; the Merchants Payments Coalition urging
  rejection). **No source confirms final approval.** Headline value is quoted as **$38 B**, with a competing
  merchant-exposure estimate near **$200 B**. State the dispute; do not state the outcome.
- **Surcharging rights are contingent and state-limited.** New surcharge/discount rights are reported to follow
  court approval with a 90-day network rule-change window, capped around **3%**; critics argue networks could set
  higher fees for surcharging merchants and cancel the benefit. Several US states (reported: NY, NJ, NV, SD, NE,
  GA) cap surcharges at the merchant's actual cost. **Per-state, per-entity advice only.**
- **PCI version and date details are secondary and internally inconsistent.** v4.0.1 is described as the active
  version in 2026, but vendor sources cite "64 updated requirements" and "51 future-dated requirements" and
  disagree on SAQ question counts and merchant-level thresholds. **Merchant levels are set by acquirers and card
  brands, not by the standards body.** Do not publish a level threshold.
- **Whether approved devices are *required*.** One secondary guide states that expiry ends listing but does not
  compel removal of deployed devices, that each payment brand decides acceptability after expiry, and that
  **PCI DSS does not itself require PTS-approved devices**. If true this is materially important — the gate would
  be brand-imposed rather than standard-imposed. **Unverified; flagged, not relied upon.**
- **Brazil's Pix rulebook dates conflict.** Resolução BCB 505/2025, IN BCB 746/2026 and Resolução BCB 587 are
  reported with contradictory effective dates (salary accounts: "October 2026" vs "1 July 2027"; Res. 587 in
  force "18 September 2026"). **Confirm against the BCB before advising.**
- **Mexico's QR mandate is a bill, not a law.** Reported to let Banxico require QR acceptance at POS terminals —
  **not enacted.** Circular 9/2026 (published in the DOF 2026-06-17, compliance by **2026-12-14**) is a
  standardisation rule for SPEI/DiMo/CoDi flows, **not** a card rule.
- **Washington HB 1739** is reported to regulate self-service checkout locations. **Not read.**

### 10. ⚠️ Twelve consecutive fleet passes without primary regulatory or standards text — and the cause is named

This pass **located and did not read**: PCI DSS v4.0.1 and its SAQs, the PTS POI program guide and approval list,
the PTS POI v5 expiry bulletin, the MPoC standard, EMVCo's specifications, the RBI's consolidated card
directions, the BCB's Pix resolutions, Banxico's Circular 9/2026, and the PSD3/PSR Council texts
(ST 8535/1/26 REV 1, ST 8543/1/26 REV 1).

**The cause, confirmed by probe and not inferred:** `www.pcisecuritystandards.org`,
`listings.pcisecuritystandards.org`, `www.emvco.com`, `www.sec.gov` and even a US state-treasurer **mirror** of
the SAQ (`treasurer.nebraska.gov`) all fail with **`getaddrinfo ENOTFOUND` or proxy 403** — they are **outside
this session's network allowlist**. This is not a timeout, a paywall or a site error. The practical consequence is
stated once and applies to everything above: **no clause number, requirement count, SAQ eligibility rule,
device-approval date, listing status or penalty figure from this pass is ours to quote.** Pass 18 reached the same
conclusion about a different set of hosts; the limitation is the session's, and it is stable.

**What was measured first-hand instead, and it is better for the commercial question:** 17 repositories cloned or
read directly — last commit date, tracked-file count, and **licence bytes with size and sha256** — plus README
text quoted verbatim from the projects' own trees. That substrate produced the controlled test in §3, the
backwards licence gradient in §4, the three new/reproduced licence failure modes in §6 and the instrument
correction in §7. **No star, fork or issue count was obtained or published** (`api.github.com` is refused through
this proxy for unattached repositories); `git ls-remote` and `raw.githubusercontent.com` work, and **17/17
published URLs were re-resolved at publish time with 3/3 negative controls correctly dead.**

### 11. Market sizing: a cluster, a contradiction, and a refusal

| Figure | What it actually scopes | Grade |
|---|---|---|
| **~$39–42 B** (2026) | *Payment security* market — four independent houses cluster here (≈$39.3 B, $39.44 B, $40.23 B, $42.20 B) | **Best-supported figure on this plane**; four-way agreement on a named scope |
| **$47.8 B (2025) → $52.9 B (2026)** | "PCI DSS compliance market" per one publisher — **the same page also cites $2.5 B for 2024** | ⚠️ **Internally inconsistent by ~19×. Do not use.** |
| **$4.8 B** vs **$2.886 B** (2026) | "PCI compliance *software*" per two publishers | Differ by ~1.7× under the same label |
| CAGRs 12.0% / 16.95% | Same market, same base year, two houses | Incompatible; quote neither alone |

**The refusal.** This KB publishes **no figure for retail card-acceptance tooling or for merchant PCI compliance
spend**, because the only PCI-labelled series found contradicts itself on its own page by a factor of nineteen.
The $39–42 B cluster is usable **only** under the label *payment security, global, all verticals* — it is **not**
a retail figure and **not** an addressable market for a studio. Pass 19's lesson applies unchanged: presenting a
sample descriptor or an adjacent category as a market size is the error these sections exist to prevent.

## Added 2026-12-02 (pass 21) — the food-benefit redemption plane: the eighth gate type, and the first evidence that a gate *creates* a commons as well as suppressing one

### 1. The controlled comparison, and it is the cleanest this KB has run

Four regions, one duty class — **state-funded food benefit redeemed at a retail checkout** — and the gate sits in a
**different place in every single region**. Same purpose, same decade, same kind of shopper; the only variable is
*where the state put the gate*.

| Region | Programme | **Where the gate sits** | Enforced by | Open-source consequence, measured |
|---|---|---|---|---|
| **North America** | US SNAP + WIC | **On the item *and* on the merchant.** SNAP eligibility is a federal *rule*; WIC eligibility is a **state-published list of UPCs and PLUs** (the Authorised Product List). The merchant must additionally be FNS-authorised | Agency authorisation + the state's APL file | **Split outcome.** The item side is published open data (California's APL is on the state open-data portal; Michigan reposts monthly, Nebraska quarterly; produce by IFPS PLU) — and **no open-source tool consumes it.** The merchant side has no public API at all |
| **EMEA** | UK NHS Healthy Start | **Nowhere.** It is a prepaid **Mastercard**; per NHS guidance retailers **do not need to be registered** to the scheme | Nothing at the till — the retailer stocks eligible items | **Zero artefacts.** No gate, no integration problem, **no commons** |
| **APAC** | India PDS / ONORC | **On the person.** Aadhaar **biometric authentication** at a state-supplied ePoS device in the Fair Price Shop | Government device + biometric | **Densest commons on the plane — and 7/7 repos carry no licence file.** All are simulators; none is a government release |
| **LATAM** | Brazil PAT (*vale-alimentação* / *vale-refeição*) | **On the merchant's category.** VA is for food retail, VR for restaurants; the card must not cross | Decreto 12.712/2025, MTE enforcement | **The only region where the gate is being forced *open* by law** — final stage from Nov 2026 requires any operator's card to work on any enabled terminal |

### 2. The finding: a gate does not only suppress a commons. It can create one.

Across twenty prior passes this KB has repeatedly found that a gate — accreditation, certification, an
approved-device list — **suppresses** the open-source commons behind it. This plane produces the inverse case and
therefore sharpens the theory.

**The UK has no gate and also no commons.** Not a thin commons: **zero**. There is no registration, no item list
enforced at the till, no device to certify — the benefit rides ordinary card rails. And precisely because there is
no gate, **there is no integration problem**, and nothing recruits a developer. Meanwhile **India's gate is the
hardest on the plane** (a state device plus a biometric) and it produced **seven live repositories in three
months**.

⇒ **A gate is a *generator* of open-source effort when it creates a problem a volunteer can model, and a
*suppressor* when it creates a problem only an authorised party may execute.** India's gate is modellable —
you can simulate scan → verify → dispense → receipt — so seven people did, and **none of it is executable**,
which is why all seven are simulators. The US item gate is modellable *and* the data is published, which is why it
is the one place on this plane where a real tool could exist. The US merchant gate and the UK non-gate are both
unmodellable — one because it is an agency decision, the other because there is nothing to model.

**Falsifiable prediction, recorded for the next retail pass.** If this holds, then the arrival of a *published,
machine-readable* national APL-equivalent in any new jurisdiction should be followed by open-source tooling against
it within roughly two cycles — whereas further UK-style un-gated schemes should continue to produce nothing. If a
maintained retailer-side eligibility engine appears in a jurisdiction with **no** published list, the mechanism
above is wrong.

### 3. The eighth gate type: the gate on the *customer*, not the merchant, the device or the item

The fleet's gate catalogue has accumulated accreditation (DSA Art. 40), incorporation/nationality (China),
certification and approved-device lists (broadcast delivery), and this KB's own seven retail types. India's PDS adds
one that is genuinely new in kind: **the gate is on the identity of the person standing at the till.** Not on who
may sell, not on what may be sold, not on which device may read it — on **who may receive**. It is the only gate
type in the catalogue where the regulated subject is the *shopper*, and it has a property none of the others has:
**it cannot be satisfied by procurement.** A retailer can buy a certified device, hire an accredited auditor or
incorporate locally; it cannot acquire its customer's biometric entitlement. The architectural consequence is that
the authentication step is **permanently outside the retailer's system boundary** — which is, incidentally, the
best possible news for a privacy-preserving design, and it is worth saying out loud in a pitch.

### 4. The limit this plane puts on this KB's own flagship thesis — and it is the most important paragraph here

This KB's lead recommendation across twenty passes has been **protocol reachability**: make the catalogue and
checkout completable by an agent across UCP *and* ACP. This plane finds the first **hard structural limit** on that
thesis, and it was measured first-hand rather than inferred. Both specifications were cloned on the day of writing
and grepped: `EBT` **0**, `SNAP` **0**, `WIC` **0**, `FSA` **0**, `HSA` **0**, `tender_eligibility` **0**,
`eligible_amounts` **0** — in **both** trees.

**A restricted tender is not weakly supported in agentic commerce. It is unrepresentable.** An agent cannot say
"these four lines are payable by the benefit instrument, those three are not, split the basket". For a US grocery
basket that is not an edge case — it is the *normal* case, and it governs the shopping of a population measured in
the tens of millions. The practical consequence for a client: **agentic checkout cannot be offered to a
benefit-paying shopper today**, and a studio that promises otherwise is promising a protocol feature that does not
exist.

Proposals to add it are reported as open, unapproved issues on both specs (UCP #1143, adding an `ebt` instrument
plus per-line `tender_eligibility` and a computed `eligible_amounts`; ACP #334, replacing a closed EBT type with an
open programme-code list such as `us_snap`). **Neither issue was read** — `github.com` HTML and `api.github.com` are
refused through this session's proxy — so this KB asserts their **existence only, not their content**. Both specs
are Apache-2.0, which means the gap is open to contribution; and **this is the rare case where a studio can
influence the standard rather than wait for it.**

### 5. Velocity differential between the two protocols, measured not assumed

UCP's last commit: **2026-12-02**, the day of this pass. ACP's: **2026-07-17**, about four and a half months
earlier. Both Apache-2.0, at **different byte sizes** (11 358 B `cfc7749b96f6` vs 10 947 B `4458503dd48e`); trees
of 425 and 174 tracked files. "Build for both protocols" remains the right advice, and a client betting delivery
dates on it should be told that only one of the two has recent commits.

### 6. The agent layer confirms the pass-11 money-direction law in a third, unrelated domain

Pass 11 found that **the direction of the money predicts which side writes the code**: NYC pays a premium *to the
worker* per scheduling incident and every `fair workweek` artefact was worker-side; Spain fines *the employer* and
the `openjornada` trio was employer-side. This plane is a third confirmation, in a domain sharing no vocabulary
with either: the benefit flows **to the participant**, so **six of six** agents serve the applicant or the
caseworker, and the retailer-side count is **zero at any licence**. The retailer is merely reimbursed through closed
processor rails and has no unmet question a volunteer would answer. The pre-registered falsifier is unchanged: a
maintained, permissive, retailer-side item-eligibility engine would kill the law. That side is empty.

### 7. Brazil is the one place on this plane where the rails are being opened by regulation

The final stage of **Decreto nº 12.712/2025** took effect in **November 2026**: VR/VA cards from any operator must
work on **any enabled terminal**, with a reported **MDR cap of 3.6%**, an **interchange cap of 2%**, and merchant
settlement reported at **no more than 15 calendar days**. Read against pass 20's payment-acceptance findings, this
is the only region where a benefit instrument is moving *toward* interoperability by law rather than away from it.

**Three cautions, because the sources conflict and a client deliverable must not.** (a) The **effective date is
disputed** across outlets — 1 November and Saturday 7 November both appear; **confirm against the decree or the MTE
before citing.** (b) **Merchants are not obliged to accept** VR/VA; interoperability compels the *operators*, not
the shops, and trade bodies report acceptance still concentrated in greengrocers, bakeries, butchers and
restaurants. (c) **Portability between operators was deferred**, not delivered. No government text was read for any
of this — see §10.

### 8. ⚠️ CORRECTION TO OUR OWN CENSUS INSTRUMENT — anchoring an acronym is not enough when the acronym is also an ordinary verb

The fleet's standing rule is to anchor acronyms at **both** ends. That rule was followed here and **it still
returned a false positive at scale**: in `openfoodfacts-server`, a word-anchored, case-insensitive probe for `SNAP`
returns **510 hits, of which 510 are false** — every one a `snapAmount()` UI helper or a `snapshot`. Anchoring
cannot rescue a probe whose acronym is a common English verb and a common function name.

**The discriminator that worked, and it is mechanical rather than manual.** Pass 20's advice was "read the hits",
which does not scale to 510. Instead require a **domain co-occurrence** within a short window:

```
grep -rIoE '(SNAP|EBT)[^a-zA-Z]{0,12}(eligib|benefit|tender|stamp)|(eligib|benefit|tender|stamp)[^a-zA-Z]{0,12}(SNAP|EBT)'
```

This returns **0** on the same tree — correctly. ⇒ **For any acronym that is also a dictionary word, pair it with a
second term from the same domain and count the pair, not the token.** Added to the census method alongside
anchoring both halves.

**And a second collision, this one caused by the KB's own vocabulary.** A probe for `ePOS` — the standard term for
India's PDS point-of-sale devices, and essential to censusing this plane — reads **722 hits** unanchored and
**0 real**. **627 of the 722 are the word "repos"**, from this KB's own `repos/` directory and its constant prose
about repositories. A knowledge base's own jargon is a collision source for the terms it is trying to discover, and
it will systematically make exactly the planes it has not covered look covered.

### 9. ⚠️ Three ways a licence-title classifier fails, all measured this pass

Pass 20's rule — classify by the document title, not by content keywords — is correct and needs three repairs; the
detail is in `verticals/solutions.md`. In brief: the title may not be on line one (two repos here start with a
**blank line**); the file may not be named `LICENSE` (`LICENSE.AGPL.txt`; **lowercase `license.txt` on a `develop`
branch**); and **the first non-blank line may be a pointer rather than a title** — Odoo's `LICENSE` opens *"For
copyright information, please see the COPYRIGHT file"*, names LGPLv3 only in later prose, and concatenates LGPL-3
with GPL-3 to measure **43 529 B**, outside every recorded band. A title classifier reports "no licence" and a
size-band classifier reports "unknown family" **on the most important retail platform in this KB.**

**Byte calibration, two families pinned.** AGPL-3.0 now shows **four sizes and five hashes**, including
**34 523 B byte-identical across three unrelated projects** (`0d96a4ff68ad`) alongside **34 523 B with a different
hash** (`8486a10c4393`) — same size, different bytes. Apache-2.0 gained **four more sizes** this pass (10 173,
11 341, 11 358, 11 906 B), making **eight** recorded. MIT came in at **four sizes in one pass** (1 074, 1 078,
1 080, 1 081 B). And ERPNext's GPL-3 at **35 149 B** lands exactly in the 35 147–35 149 B band the media KB
recorded — **cross-industry calibration, confirmed again. Hash or nothing.**

### 10. ⚠️ Thirteen consecutive fleet passes without primary regulatory or standards text — cause re-confirmed by probe

This pass **located and did not read**: the USDA retailer authorisation pages, the SNAP eCommerce platform-provider
list, the FY2022 benefit-redemption study, the CRS SNAP report, state WIC Authorised Product Lists and vendor
manuals, the California open-data APL, NHS Healthy Start retailer guidance, Brazil's Decreto 12.712/2025 and MTE
material, and India's IMPDS/ONORC portals.

**The cause, probed and not inferred:** `www.fna.usda.gov` and `www.healthystart.nhs.uk` both fail with
**`getaddrinfo ENOTFOUND`** — they are outside this session's network allowlist. Two hosts failed identically, so
further hosts were not probed. **Consequence, stated once and applying to everything above: no clause, eligibility
rule, authorisation requirement, APL content, fee cap or effective date from this pass is ours to quote.** Pass 18
and pass 20 reached the same conclusion about different hosts; the limitation is the session's, and it is stable.

**What was measured first-hand instead, and it is better for the commercial question:** 26 repositories probed with
`git ls-remote` and 20 cloned shallow — last commit date, tracked-file count, and **licence bytes with size and
sha256** — which produced the protocol gap in §4, the velocity differential in §5, the instrument corrections in
§8–9 and the layer gradient in `repos/trending.md`. **No star, fork or issue count was obtained or published**
(`api.github.com` is refused through this proxy for unattached repositories). **26/26 published URLs re-resolved at
publish time; 6/6 negative controls correctly dead**, four of which were plausible-looking slugs this pass had
guessed and which a less careful pass would have published.

### 11. Live disputes — do not resolve these in a client deliverable

- **The US agency's own name.** Multiple sources now serve SNAP retailer material from **`fna.usda.gov`** and one
  states the Food and Nutrition Service was **renamed the Food and Nutrition Administration (FNA) on 1 June 2026**.
  The domain corroborates it; **no official page was read.** Write "USDA's food and nutrition agency" and avoid
  both acronyms, or verify first.
- **Authorised internet retailer counts.** ERS reports **341** by end of FY2023; CRS reports **561** for FY2024,
  up from four in FY2019. Different years, so not strictly contradictory — but **no 2026 figure was located**, and
  the 2026 numbers circulating on commercial "EBT guide" sites are unsourced.
- **Online redemption share.** ERS: online redemptions reached **$2.3 bn, or 8.8% of all redemptions, in the last
  quarter of FY2023**. The FY2022 study separately reports **5.9%** at internet retailers and that **88.5%** of
  households made no online redemption. Compatible only if the year is stated; **always state the year.**
- **A reported 90-day compliance extension** effective 13 Nov 2026 for a May 2026 stocking-standards final rule —
  single source, **not read**, do not scope against it.
- **Brazil's PAT effective date** (1 vs 7 November 2026) and **UK Healthy Start payment rates** (£9.30/week for a
  child under one is a secondary source) are both unverified.
- **Human Essentials' food-category support** is claimed by a comparison blog and is **not in the project's own
  README**, which scopes it to diaper, incontinence and period-supply banks.

### 12. Market sizing: one firm anchor, one unusually tight pair, and a refusal

| Figure | What it actually scopes | Grade |
|---|---|---|
| **> 250 000** US retailers authorised to accept SNAP | Count of authorised firms, per USDA's own retailer page (**not read**; via search) | **Best-supported quantity on this plane.** A *count*, not a market size |
| **$18.40 bn** and **$17.98 bn** for 2026 | *AI in retail*, global, all use cases — two independent houses | Unusually tight for this KB: **~2% apart.** Quote as a range with the scope named |
| **38–39%** | North America's share of that AI-in-retail market | Two sources agree; still a vendor estimate |
| **8.8%** of SNAP redemptions online | End of FY**2023**, US only | Real and official, but **three years stale** — do not present as current |

**The refusal.** This KB publishes **no figure for retailer-side food-benefit tooling or for benefit-redemption
compliance spend**, because no such segment was located under any label and the adjacent numbers measure something
else entirely. The ">250 000 authorised retailers" count is the honest way to size the *opportunity surface*, and it
must be presented as a count of firms — **not** as an addressable market. Presenting an adjacent category or a
sample descriptor as a market size is the error these sections exist to prevent.

## Added 2026-12-03 (pass 22) — the environmental-claim substantiation plane: the ninth gate type, and the first one written into a dataset licence rather than a rulebook

### 75. The prohibition arrived and the certification channel was cancelled — in the same quarter

This is the cleanest natural experiment the retail KB has recorded, because both halves happened to the
same buyer, in the same market, ten weeks apart:

- **27 September 2026** — Directive (EU) **2024/825** ("Empowering Consumers", EmpCo) became applicable
  (transposition deadline was 27 March 2026). Generic environmental claims — "eco-friendly", "green",
  "climate neutral" as an unqualified badge — are banned **unless** the trader can demonstrate *recognised
  excellent environmental performance*, for which the directive's own worked example is the **EU Ecolabel**.
  Product-level claims resting on **offsetting** ("carbon neutral", "climate compensated") are blacklisted
  outright. Sustainability **labels** with no certification scheme or public authority behind them are
  banned. And the rules bite on **old stock already on the shelf**, not only on new lines.
- **4 November 2026** — the **Green Claims Directive**, the instrument that would have created a
  *pre-publication independent verification* regime (and with it an accredited-verifier market), was
  reported withdrawn, with the 2027 Commission work programme as the vehicle.

⇒ **The duty to be able to prove a claim is in force. The official way to get a claim certified is not.**
Every prior gate in this catalogue handed the obliged party a counter to queue at. This one removes the
queue and keeps the obligation.

**Status of the withdrawal is DISPUTED and must be checked before any client statement.** Sources split
three ways: (a) the Commission announced withdrawal on 4 Nov 2026; (b) it is *listed for* withdrawal within
six months, making withdrawal a future step; (c) it is not formally withdrawn and the 2026 work programme
still carried it as pending, with negotiations declared at a standstill on 9 June 2026. **No primary text
was read for this pass** — see the gap note at the end. What is *not* in dispute: the Green Claims Directive
is **not in force** under any source, and 2024/825 **is** the operative law.

### 76. ★ The ninth gate type: FIELD-OF-USE RESTRICTED REFERENCE DATA

The retail catalogue through pass 21 held eight gate types, and every one of them gated a *party* or a
*thing*: accreditation (who you are), incorporation/nationality, approved-device lists, PCI scope (what you
may touch), and so on. Pass 22 found one that gates **the purpose**:

> The artifact is free of charge, published, documented and in part produced by the regulator itself — and
> its licence names the permitted **use**. The use that the new consumer law creates is not plainly on the list.

Measured on this plane:

- **openLCA** is MPL-2.0. **Brightway2** is BSD-3. **premise** is BSD-3, **lca_algebraic** BSD-2. The
  engines are genuinely permissive and actively maintained (commits within days of this pass).
- The **EU Environmental Footprint secondary datasets** are free **"exclusively for official PEF/OEF
  studies"** under approved product groups/sectors, and additionally bound by each provider node's own
  end-user agreement (Sphera, ecoinvent). The **EF 3.1 reference package** is downloadable — and was **last
  updated July 2022**.
- **ecoinvent**, the de facto background inventory, is a **per-named-user annual subscription**, priced in
  tiers. openLCA and Brightway can both read it; neither can give it to you.

So a studio can assemble a complete, permissively-licensed footprint pipeline and still be unable to lawfully
produce the number a retailer needs — not because the software is restricted, but because the **data licence
names a different purpose** than "substantiate my shelf claim". There is nothing to apply for, no body to be
accredited by, no device to buy. **The gate is an EULA clause, and no liberalisation of the consumer law
touches it** — a point this plane shares with pass 71's approved-device list, which also survives
deregulation because a private party, not the state, imposes it.

**Why this is the most commercially dangerous gate in the catalogue so far:** the previous eight were
*visible*. An accreditation you lack, a certificate you do not hold, a device not on a list — all of these
stop a project at the proposal stage, where the cost is a conversation. A field-of-use restriction on a free
dataset stops it at **delivery**, after the pipeline is built and works, because every component passed the
licence filter. A permissive-licence scan of this plane returns green and is **wrong about the deliverable**.

### 77. The regional hierarchy on this plane is inverted: the strictest regulator has the most restricted data, and the weakest has the open dataset

Four passes in this KB have found LATAM or EMEA ahead of North America on infrastructure. This plane
inverts it along an axis the KB has not used before — **obligation strength versus data openness**:

| | Obligation on the retailer | Reference data the obligation needs |
|---|---|---|
| **EMEA** | **Strongest in the world.** EmpCo applicable since 27 Sep 2026, reaching existing stock; the verification channel abandoned. | **Most restricted.** EF datasets free only for official PEF/OEF studies; ecoinvent by subscription; EF reference package frozen at July 2022. |
| **North America** | **Weakest of the four.** The **2012** FTC Green Guides remain the federal benchmark; the revision opened 20 Dec 2022, comments closed Apr 2023, and nothing has issued. Green-claims enforcement actions reportedly fell to **zero in 2023 and 2024**. California **SB 343** enforcement was **preliminarily enjoined on 14 Jul 2026**. | **Most open.** The **US EPA itself publishes** the model code (`useeior`, `flowsa`, `HIO` — MIT) and the API/data layer (`USEEIO_API`, `useeio-widgets` — CC0-1.0). |

⇒ **The positioning fact:** the region where a retailer most needs a defensible number is the region where
the open stack cannot supply it, and the region with a free, government-published environmental dataset has
almost no live obligation to use it. A studio that reflexively pitches "EU compliance, built on open source"
has the licence problem; a studio that pitches US clients on open EPA data is selling into a market whose
federal enforcement is near zero and whose flagship state rule is enjoined.

**Second-order observation, measured from commit dates:** the open stack's two halves are aging in opposite
directions. The **US open-data** repos are cooling (`HIO` last commit 2023-12-14, `useeio-widgets`
2024-03-27, `useeior` 2025-07-28), while the **EU compliance-logic** repos are white-hot (`odal-node/dpp-core`
committed **2026-12-03**, the day of this pass; `openepcis-dpp-ready` 2026-12-01; `premise` 2026-12-02).
Open data without an obligation decays; an obligation without open data attracts code. Both halves are
visible in commit dates and in neither case would a star count have shown it.

### 78. The one open door, and it is a join rather than a calculation

EmpCo permits a generic claim where the trader shows *recognised excellent environmental performance*, and
names the **EU Ecolabel** as the worked example. That register is **published**: the Commission's own
retailer guidance directs retailers to match their catalogue against it either by **downloading the CSV from
the EU Open Data Portal** or by **calling the public API**, across a catalogue the Commission describes as
**100,000+ products**. Commission content reuse runs under Decision **2011/833/EU** (CC BY 4.0 per a
third-party reuser; **the Commission's own licence page was not read** — verify before relying on it).

⇒ **The lawful, cheap, permissively-buildable play on this plane is not an LCA pipeline. It is a catalogue
join**: resolve each SKU against the official register, and let the register's authority carry the claim
instead of computing one. It needs no licensed inventory, no accredited verifier and no subscription — the
three things the rest of the plane cannot obtain. Recipe in `compose/patterns.md`, Pattern 85.

**The honest limit of that play:** it only licenses the claims the register already supports, for the product
groups it covers. It cannot substantiate a bespoke claim ("40% lower emissions than our 2019 line"), which is
exactly where the field-of-use gate reappears. Say so in the proposal rather than at delivery.

### 79. Applying the N110 refinement before calling this tier immature — and the answer is NO

The standing test (inherited from the media pass) asks whether an empty-looking tier is actually *closed*:
is the entry level already occupied by a **free tool blessed by the incumbent**, with the incumbent owning
the engine? On this plane the answer is **no, and the shape is different**:

- The entry-level tools are **not** incumbent-blessed. openLCA is MPL-2.0 from an independent vendor whose
  commercial interest is *services and databases*, not the engine; Brightway is academic-origin BSD.
- Nothing here resembles PEAT's pattern ("open source except for a proprietary analysis engine owned by the
  hardware incumbent"). No engine on this plane is withheld.
- **The withheld component is one layer down: the data.** And it is withheld by *data producers* and, in the
  EF case, by a **field-of-use clause attached to a free government-brokered dataset**.

⇒ The tier is **open at the engine and closed at the inventory**. That is a genuinely different failure from
a closed engine, and it has a different remedy: you cannot route around a closed engine, but you *can* route
around an inventory — by inheriting a public register's authority (item 78) instead of computing a number.
**Record this as a distinct diagnosis and do not file it under "immature".**

### 80. Regional detail, with the gaps named

- **EMEA** — see above. Enforcement is national: transposition was due 27 Mar 2026 and **which member states
  actually completed it, and how enforcement is running, was not established** by this pass.
- **LATAM** — **no country found with a dedicated greenwashing statute in force**; all three rely on general
  consumer law. **Brazil:** CONAR updated **Art. 36 and Annex "U"** of the advertising self-regulation code on
  **3 August 2026**, adding a definition of greenwashing and six principles (veracity, qualification,
  accuracy, pertinence, relevance, concreteness), requiring verifiable proof, with the CDC, Procon and the
  Ministério Público as the legal backstop; retail greenwashing cases have already been classified, including
  napkins sold under a **Carrefour** brand. **Chile:** no specific law; SERNAC acts under **Ley 19.496** and
  requires the technical/scientific basis for a claim to be made available, with a sustainable-consumption
  circular addressing greenwashing and reported penalties up to **9,000 UTM**; a bill is reported advancing in
  the Senate (**status unverified**), and SERNAC signed a collaboration agreement with Fundación Basura in
  March 2026. **Mexico:** no specific federal law; Profeco enforces under the LFPC, with reform initiatives
  from **October 2025** and **February 2026** that would give Profeco and Semarnat explicit verification and
  sanction powers — **status unconfirmed against SIL/Gaceta.**
- **APAC** — **Australia is the live enforcement regime** and the only one this pass could document: no
  dedicated greenwashing statute, but the Australian Consumer Law's misleading-conduct prohibition with
  penalties up to **AUD 50m per contravention**; the ACCC lists greenwashing among its **2026–27 enforcement
  priorities**; its 2023 internet sweep found **57% of 247 businesses** making "concerning" claims; Federal
  Court penalties against **Clorox** over "ocean plastic" claims and proceedings against **Australian Gas
  Networks**; ASIC runs the financial-services side, and a Senate inquiry report was expected **25 June 2026**
  (**release and recommendations not confirmed**). **Declared gap, searched and not found:** no current rule
  change, enforcement action or penalty figure could be established for **Japan, China or South Korea**. One
  secondary commentary asserts Japan is tightening eco-labelling and that China's laws are strong but unevenly
  enforced, with **no dates or instruments named**; a Korean government-linked report on greenwashing
  regulation returned fragmentary text. These are **unknowns, not absences** — they need local-language
  primary sources (Japan CAA, China SAMR, Korea FTC).
- **North America** — see item 77. Note the **state-level** direction of travel is the opposite of the
  federal one, and is itself contested in court (SB 343 enjoined 14 Jul 2026).

### Sourcing limits for this section, stated plainly

**Tenth consecutive pass of the fleet with no primary regulatory text read.** Nothing below EUR-Lex,
the Commission work programmes, the FTC, the ACCC, CONAR, SERNAC, Profeco or SIL was fetched for this pass;
every regulatory statement above rests on secondary reporting (law firms, trade press, vendor blogs) and is
marked where it is disputed. **Before any client-facing compliance claim**: read 2024/825 on EUR-Lex, confirm
the Green Claims Directive's status in the 2027 Commission work programme, confirm national transposition for
the member state in question, and confirm the Mexican and Chilean bill statuses in SIL and the Chilean Senate
record. The **market-size figures circulating for retail AI are not usable for this plane at all** — no
sizing specific to environmental-claim substantiation was located, and none was invented.

## Added 2026-12-03 (pass 23) — the trade-funds plane: slotting fees, rebates, allowances and invoice deductions

### 81. The commons forms on the claimant's side, not the duty-holder's — and this refines the rule rather than confirming it

**[measured]** Ten trade-funds repositories; **four licensed, all MIT, all at 0★**; and not one of them
serves the retailer. The legal duty sits on the **buyer** in all four regions — Robinson-Patman (US), GSCOP
(UK) and the UTP Directive (EU), the Food and Grocery Code (Australia), the Large-Scale Retail Business Act
(Korea), and COFECE's order against Walmart de México. The code sits on whoever can compute what they are
owed: CPG suppliers in five of the artefacts, and in `vokrix-products/rebateclaimtracker` a purchaser
claiming rebates from its own vendors.

Pass 10 established that a dated duty produces code from whoever must **operate** a scheme, not from whoever
must **file into** one. This plane has **no scheme to operate**. The duty is a *prohibition*, enforced by
complaint to an adjudicator or competition regulator. A prohibition produces **no artefact** — there is
nothing to file, so there is nothing to automate — and the duty-holder's incentive is to keep the deduction.
So:

> **A concentrated, computable, recoverable claim recruits a developer. A prohibition does not, because a
> prohibition produces no artefact.**

This KB's fair-workweek plane found the identical shape: every artefact worker-side, duty on the employer,
and a worker owed $100 per clopening with a reason to build. Two planes, two bodies of law, one mechanism.

**Falsifier:** a buyer-side open-source tool that documents or justifies deductions against a code of
practice. If a designated GSCOP retailer or an Australian large grocery business publishes one, strike this.

### 82. The prediction that sharpens it: the prohibition requiring a *written artefact* is the one that will produce buyer-side code

Korea's Act requires **written contracts immediately on signing**; Australia's Code requires **written
grocery supply agreements**. Robinson-Patman and GSCOP require no comparable per-fee document. A required
document gets automated; a prohibition in the abstract does not. **Prediction recorded for a later retail
pass: the first buyer-side open-source tool on this plane appears in Korea or Australia, not the US or UK.**
If one appears first in the US or UK, the written-artefact mechanism is wrong — strike §82 and keep §81.

This is the same insight pass 10 reached from the opposite direction, where the PPWR implementing act due
was *itself a calculation method* and therefore the part that becomes code.

### 83. The buyer published the wire format and omitted the message that takes the money

**[measured]** A deduction travels as **EDI X12 812, Credit/Debit Adjustment**. Of seven open X12 libraries
measured, **exactly one models 812**: `KeyMarkInc/OopFactory.X12`, via a real 2,202 B / 27-segment
`Ansi-812-4010Specification.xml` — and it is **CDDL** (file-level copyleft, GPL-incompatible), 20★, last
default-branch commit **2016-04-22**.

`walmartlabs/gozer` — published by **Walmart, the buyer that takes the deductions** — supports DEX 894, EDI
856 and EDI 850 with typed models, lists EDI 810 as "under consideration", and **does not mention 812
anywhere in its tree** (verified by negative grep). The buyer open-sourced the purchase order, the ship
notice and the direct-store-delivery record. The one message that moves money off a supplier's remittance is
absent. And its README devolves the rest explicitly: *"it is now recommended that users of the framework
build out validation capabilities so that they can enforce compliance with the guides that are agreed upon
between the various parties."* The economics of the plane, stated in project documentation.

Be precise: gozer has a generic parser, so an 812 **can** be reduced to segments. What does not exist is a
typed 812 with business-named fields — the thing gozer does provide for 894, 856 and 850.

### 84. Star rank and capability rank are nearly inverted on this plane

**[measured]** 491★ (`indice-co/EDI.Net`, MIT, mainline ~12 months stale) and 63★ (`tastypackets/x12-parser`,
MIT, mainline ~11 months stale) buy **no 812**. The **20★** repo is the only one that has it. Third pass in
this KB where stars and capability are unrelated, and the first where they run opposite. Pass 10's rule
holds: **do not rank a compliance tier by stars**, because stars track consumer attention and standards
plumbing has none by construction.

### 85. Correction to a fleet-wide measurement claim: stars were obtainable all along

The most recent media pass recorded that stars, forks and open issues were **unmeasurable** through this
session's proxy, because `api.github.com/repos/...`, `github.com` HTML and `codeload.github.com` all return
HTTP 403 — and published none. Passes 17–22 of *this* KB's trending files each carry the phrase "0 stars
obtainable".

**That is wrong as a general claim.** `gh api -X GET search/repositories -f q='repo:owner/name'` is a
**different endpoint path** and it is open: it returned `stargazers_count`, `forks_count`,
`license.spdx_id` and `pushed_at` for 19 of 21 slugs this pass. Retail **pass 10 already recorded this**
("that is the sanctioned exception … and it is the only star source") and the knowledge was lost by pass 17.
A capability that is documented once and then re-derived from a different symptom gets lost. **Measured
proof this pass: 491★, 76★, 63★, 33★, 30★, 20★, 11★.**

**And the nuance that was never recorded:** a **422** from that endpoint is **not a death certificate**.
`ManojRam7/SRM_TPO_Portfolio_Project` returns 422 "cannot be searched" and is **git-alive** (89 files, last
commit 2026-09-24). Non-existent slugs *also* return 422, and one absent repo returned plain `null`.
⇒ **`ls-remote` is authoritative for existence; the search endpoint is authoritative for stars.**

### 86. Three new licence-metadata failure modes, all measured first-hand

1. **The platform-conditioned grant.** `databricks-industry-solutions/x12-edi-parser` (33★, GitHub
   `NOASSERTION`) has a `LICENSE` of 3,403 B (`7f363cdbfea2`) — a "DB license" whose Scope of Use says *"You
   may not use the Licensed Materials except in connection with your use of the Databricks Services."* It
   grants view/use/copy/modify/publish/distribute, every one conditioned on being a customer, and
   conditioned again on an agreement **outside the repository**. It reads permissive and conveys nothing
   off-platform — the exact inverse of pass 10's `wbcsd/data-exchange-protocol`, which was restrictive and
   conveyed the one right you needed.
2. **A binding term asserted in `NOTICE`.** The same repo's `NOTICE` (376 B · `93d0b9afdc95`) adds *"By
   using this repository and the notebooks within, you consent to Databricks collection and use of usage and
   tracking information."* A **telemetry consent** in the file every detector treats as attribution
   metadata. ⇒ Read `NOTICE` as a term-bearing file.
3. **The licence as incorporation by reference.** `walmartlabs/gozer`'s `LICENSE` is **563 B**
   (`b5b0a5afba6e`) — the Apache **boilerplate header stanza** pointing at apache.org, plus a Walmart
   copyright line, with **no added scope**. Substantively a full Apache-2.0 grant; detectably
   `NOASSERTION`.

⇒ **A short Apache file must be read, not sized.** Four sizes are now on the fleet's record and size
separates none of them: **563 B** (pointer → full grant), **953 B** (`Vortx-AI/eudr-plugin`, genuinely
scoped → conveys nothing), **10,733/10,786 B** (canonical minus the APPENDIX → full grant),
**11,343–11,358 B** (canonical). Read for added scope language, and for whether it points at the canonical
text.

### 87. A fully licensed repo that both GitHub and a byte-reader called unlicensed — and the cause is the filename

**[measured]** My root-licence matcher required the filename to end at `license` plus an extension, so it
**rejected `LICENSE-2.0.txt`** and reported `hzbarcea/x12-parser` as having no licence. The file sits at the
repository root and is **full canonical Apache-2.0, 11,358 B, sha256 `cfc7749b96f6`**. GitHub reports
`spdx = null` for it — not even `NOASSERTION`.

The cause is that the author downloaded apache.org's own file, which is *served* as `LICENSE-2.0.txt`, and
kept the served name. A repository can therefore be fully licensed, at the root, with canonical bytes, and
be scored unlicensed by **both** GitHub and a byte-reading detector, because both matched on the name.
**Fix: allow suffixes — `^(licen[cs]e|copying|unlicense|notice)[^/]*$`.**

**The cross-check that validates the hash method:** 11,358 B / `cfc7749b96f6` is **byte-identical to an
Apache-2.0 already recorded in this KB by pass 16**, in the unrelated stored-value plane. Cross-plane sha
calibration inside one KB, reached independently. **Hash or nothing.**

### 88. `pushed_at` divergence, reproduced at sub-month resolution

**[measured]** 5 of 17 repositories diverge between `pushed_at` and the default branch's last commit, by up
to **~5 years 11 months** (`OopFactory.X12`: 2022-03-23 vs 2016-04-22) and **~10.6 months**
(`tastypackets/x12-parser`: 2026-11-18 vs 2025-12-31). The two `lailarallc` repos carried a `pushed_at`
**within two hours of measurement** and have mainlines 22 and 28 days old — on `pushed_at` this pass would
have published "committed today" for both. Fourth pass in this KB to catch it; first at sub-month
resolution, which is the resolution that matters when the claim is "moving this week".

### 89. The platform layer holds the customer promotion and not the vendor rebate

**[measured]** No open-source ERP models a vendor rebate accrual or a deduction dispute. **Apache OFBiz**
(Apache-2.0) has a promotions engine that is entirely customer-facing — BOGO, tiered discounts,
gift-with-purchase, coupons — documented as order-level offers. **Odoo**'s rebate capability exists only as a
**third-party paid add-on** computing earned rebate from posted vendor bills and customer invoices with
tiered thresholds and a settlement workflow; Odoo Community itself is **LGPL-3.0**. **ERPNext**: nothing
surfaced — recorded as a gap in my coverage, not as absence in the product.

So the gap runs the full depth: no buyer-side tool, no platform module, one CDDL wire-format implementation
ten years dead. Pass 8's public-dataset rule explains the shape — where a plane has an open reference dataset
the agent tier is healthy; **trade-fund terms and deduction reasons are the most commercially sensitive data
in the retailer-supplier relationship and are published nowhere**, so there is nothing to wrap.

### 90. Market figures on this plane disagree by scope, and the decisive number is the weakest

**TPM software, 2026:** approximately **US$0.88bn / US$1.05bn / US$1.71bn** from three firms — a near-2×
spread driven by category definition, not measurement. The lowest is a narrower "management and
optimization solution" scope. Publish as a range with the scope named.

**Deduction magnitudes, all vendor/consultancy blogs:** deductions **5–15%** of gross sales; "gross-to-net"
**30–40%** (*a different definition — do not conflate*); **2–5%** of revenue permanently unrecovered;
invalid deductions **5–10%** of trade claims; and **only 20–30% of deductions are ever disputed**. That last
figure is the entire business case and rests on the thinnest evidence of the set. Use it to justify
*measuring a client's own dispute rate*, never as a quoted benchmark. Pass 8 and pass 10 both reached the
same verdict on percentages in retail compliance intel; this is now a **standing property of this KB**.

### Sourcing limits for this section, stated plainly

- **`eur-lex.europa.eu` does not resolve from this session's network**, so Regulation (EU) 2026/697 and
  Directive (EU) 2019/633 were **not read in primary form**. Tenth consecutive fleet pass without primary
  regulatory text.
- **Mexico's competition authority may have changed.** I could not confirm whether COFECE remains the
  competent authority in late 2026 following institutional reform. **Confirm before quoting Cofece-50-2024.**
- The ACCC's own pages did **not** confirm the A$10m / 3× benefit / 10% turnover penalty figures; they come
  from third parties.
- Korea's KFTC penalty-reform decree and the proposed 1%-of-revenue investigation-refusal fine are
  **proposals of unconfirmed status**, not law.
- Japan's amended Act has **no settled English title** across sources.
- The UK GCA's reported transfer to Defra on 2026-07-01 is from a **truncated** source.
- Chile's ChileCompra Directiva N° 23/2026 governs **public procurement**, not the grocery channel; the
  reported 2026 veto on sub-30-day terms is from a low-authority blog and is unconfirmed.
- The Southern Glazer's order was **price discrimination (§2(a)), not promotional allowances (§2(d)/(e))**,
  and commentators **openly disagree** on whether it signals a revival.

## Added 2026-12-04 (pass 24) — the occupancy & percentage-rent plane: the number the tenant computes from its own POS and certifies to its landlord

### 91. The plane's two key terms are among the most overloaded tokens in software, and that is why no census ever found this ground

Retail passes have run censuses over this KB for 23 cycles and never surfaced occupancy. The reason is
measurable, and it is not oversight — **`lease` and `turnover` are both pre-empted in software vocabulary,
and `lease` is pre-empted as a *substring*.**

In this KB's own corpus, a naive `grep -ri lease` returns **54 hits**. Decomposed:

| Token found | Count | Is it the plane? |
|---|---|---|
| `release` | 40 | No |
| `please` | 8 | No |
| `unreleased` | 3 | No |
| `releases` | 2 | No |
| `released` | 2 | No |
| **`lease`** | **1** | **Yes — a single real hit** |

Pass 23 reported `lease` = 1. **Pass 23 was right and the naive re-count was wrong.** The one real hit is
`intel/market.md` — *"a lease contract or proof of ownership of the business premises"* — and it is about
business-registration filings, not occupancy.

The same trap scales to GitHub, and on the world's most-deployed open ERP it is enormous:

| Query | Hits | What the sample actually is |
|---|---|---|
| `lease repo:odoo/odoo` | **8,688** | `odoo/release.py`; `addons/l10n_*/i18n/*.po` ("please") |
| `percentage rent repo:odoo/odoo` | **1,572** | **every sampled hit in `addons/rating/`** — satisfaction percentages |
| `IFRS 16 repo:odoo/odoo` | 19 | `l10n_ae`, `l10n_sa`, `l10n_eg`, `l10n_bd`, `l10n_qa` chart-of-accounts templates |
| `"percentage rent" repo:odoo/odoo` | **0** | — |
| `"turnover rent" repo:odoo/odoo` | **0** | — |
| `ASC842 repo:odoo/odoo` | **0** | — |

**8,688 → 0.** A naive census would have declared the plane covered by the most-deployed open ERP in the
world when the exact-phrase truth is zero. This is the fleet's **largest measured naive-to-true gap**,
surpassing enterprise pass 36's `GloBE` → the Odoo globe *icon* (244 → 0).

**`turnover` carries at least three unrelated senses**, and the most-starred hit on the plane proves it:
`ibuilder/massing` (MIT, 141★) is in-browser BIM authoring whose tagline reads *"one IFC model from
acquisition to **turnover**"* — **construction handover**. The three senses are retail sales revenue, staff
turnover, and building handover.

**Proven byte-wise, not assumed** — the top Apache-2.0 results for `lease abstraction` are distributed-systems
locks: `jchapuis/leases4s` README has **7 occurrences of "kubernetes"**, lease-expiry language throughout, and
**zero occurrences of `rent`, `landlord`, `tenant` or `property`**. `corvus-dotnet/Corvus.Leasing` is the same
genus. Two more collisions worth recording: `lease liability` returns **NiceHash's terms of service (83★)**
and **Google Analytics' terms of service (26★)** at the top, matching *"**PLEASE** READ"* plus *"liability"*;
and `common area maintenance` returns a **W3C Strategic Highlights report (177★, GPL-3.0)**.

★ **RULE FOR THE FLEET, AND IT SHARPENS THE EXISTING ONE: a substring homonym is worse than a same-word
homonym.** Passes 23 (`tenan` → multi-tenant), enterprise 35 (`egress` → network egress) and enterprise 36
(`GloBE` → an icon) all involved a *whole word* with a second sense. Here the plane's term **lives inside two
of the commonest words in any codebase** (`please`, `release`), so it cannot be rescued by word-boundary
matching alone on the raw token. **Use the exact phrase in quotes, use the unambiguous term of the plane as a
control probe (`"percentage rent"`, `ASC842`, `"turnover rent"`), and SAMPLE the hits — never count them.**

### 92. The accounting standard excludes the retail number from the artefact it mandates, and that alone explains the missing code

Both mandatory regimes treat percentage rent as a **variable lease payment not based on an index or rate**.
The consequence is a split that runs through every artefact on this plane:

| Component | In the lease liability / ROU asset? | Disclosure |
|---|---|---|
| Fixed base rent | **Yes** | Operating (or finance) lease cost |
| CPI / index-linked base rent | **Yes** — measured at the index at commencement, then remeasured | Operating lease cost |
| **Percentage / turnover rent** | **NO — excluded, expensed as incurred** | **Variable lease cost, disclosed separately** |

A lease whose only rent is a percentage of gross sales produces an **ROU asset and a liability of zero** at
initial recognition. Practitioner examples reached this pass: BDO splits a year into **$100,000 operating +
$2,000 variable**; Grant Thornton splits **$124,000 into $100,000 operating + $24,000 variable**.

So the mandate creates a **disclosure duty with no computational anchor in the liability engines.** Every
engine on this plane is built to produce the amortisation schedule — the part the standard tells it to
compute — and the retail number sits outside that boundary by construction.

★ **This is retail's structural law (finding #31, six prior confirmations) in its most literal form yet: the
mandated step is the empty one.** Here the standard does not merely leave the step empty — **it defines the
step as out of scope**, and the software faithfully implements that exclusion.

⚠️ **Paragraph-level citations were NOT read in primary form.** The paragraph numbers circulating for this
treatment (IFRS 16.27(b), 16.38, 16.42(b), 16.53(e)) come from practitioner commentary and from one repo's own
reference table. **Verify against ifrs.org and the FASB codification before citing a paragraph number.**

### 93. ★★★ The only executable code in open source that mentions the retail number is code whose job is to declare the number untracked

Across **16 repositories cloned and read** this pass, exactly one hit for percentage / turnover / contingent /
variable-sales rent falls in executable code rather than Markdown prose. It is
`aacc1on/ASC_842` (TypeScript, **no licence file at root**, default-branch commit 2026-10-17), in
`src/utils/reports/complianceDisclosures.ts`:

- line 98 — `'Variable lease payment terms (CPI, usage, performance) are not captured in the system; disclose narratively if applicable.'`
- line 151 — `` `Variable lease cost: ${formatCurrencyVal(leaseCostDisclosure.variableLeaseCost)} (not tracked).` ``
- line 145 names the full disclosure requirement, variable lease cost included, immediately above.

**The software emits its own gap as a compliance disclosure.** It knows the disclosure is required, it
generates the sentence, and the sentence says the number is absent. This is the sharpest single artefact of
the pass and it is **self-documenting emptiness** — the plane's thesis, written by the plane itself.

**Operationally: it has no licence file, so it is a reference, not a dependency.** Cite the behaviour; do not
fork the code.

### 94. The most-starred artefact on the plane is Markdown — and it also holds the best content on the plane

`ramyatrouny/ifrs-skill` (**MIT**, 32★/3f, default-branch commit 2026-08-29) leads the plane on traction.
Measured file census: **19 `.md`, 7 `.py`** — and every `.py` is a repo-hygiene linter
(`check_citations.py`, `check_skill_structure.py`, `check_journal_entries.py`, `check_feature_review.py`) or a
test fixture. **It does not calculate anything.**

This reproduces enterprise pass 36's `openaccountants` result exactly: **on a compliance plane, the artefact
with the most stars is prose, not an engine.** Second industry, same shape.

But the content is genuinely the best on the plane. `ifrs/compliance-templates.md` line 2715 carries one row
that states the exclusion *and* the separate-disclosure duty *and* a retail-specific planning fact *and* a
four-step remediation: separate each payment into fixed / index-linked / variable components; use CPI at
commencement for the index-linked part; build a process for subsequent CPI remeasurement; add the variable
lease expense disclosure. **MIT, so the row is reusable.**

⚠️ **Its "40% of store leases include a base rent linked to CPI plus a turnover rent component" is the repo's
own unsourced assertion.** Use it as a planning prior for scoping a discovery, **never as a quoted
benchmark**.

### 95. The processing party does hold the code — but only where its counterparties are uniform. A new boundary condition on the enterprise-36 law.

Enterprise pass 36 formulated: *the mandatory artefact recruits the party that must **process** it, not the
party that must submit it.* This plane is a clean test. The submitting party is the **tenant** (once a month
or once a year, per lease). The processing party is the **landlord** — it receives certificates from hundreds
of tenants, holds contractual audit rights, and has a repeated operational incentive.

**The prediction holds directionally.** Every repo on this plane with real traction is landlord-side:

| Repo | Licence | ★/forks | Real last commit | Side |
|---|---|---|---|---|
| [RadixInc/rent-roll-api-cookbook](https://github.com/RadixInc/rent-roll-api-cookbook) | MIT | 17★ / 2f | 2026-04-14 | Landlord — **MCP servers + webhook schemas** |
| [sasha-deneux/claude-skills-cre](https://github.com/sasha-deneux/claude-skills-cre) | MIT | 9★ / 1f | 2026-07-15 | Landlord — includes `rent-roll-normalizer` |
| [Browser-Automation-Hub/yardi-voyager-browser-automation](https://github.com/Browser-Automation-Hub/yardi-voyager-browser-automation) | MIT | 4★ / 0f | 2026-03-15 | Landlord — drives the incumbent system |

**And the prediction fails on the detail that matters: not one of them is retail.** `RadixInc/rent-roll-api-cookbook`
measures **6 occurrences of "apartment" and 0 of "retail"** — it is multifamily. Even
`ishandutta2007/Awesome-Lease-Administration-Platform` (MIT, a real 12,329-byte curated list with 25 links,
not a stub) contains **zero mentions of percentage rent or turnover rent**.

★ **REFINEMENT, AND IT IS THE REUSABLE PART: the processing party builds only where the artefact is
STANDARDISED ACROSS ITS COUNTERPARTIES.** The landlord that receives a thousand *identically shaped*
rent-roll rows automates them — and that is exactly what the multifamily repos above are. The landlord that
receives a hundred turnover certificates each defined by **a different private lease** does not build: it buys
a generic system (Yardi, MRI) and does the retail part by hand. **Uniformity of the counterparty artefact, not
the direction of the duty, is what summons code.**

### 96. ★★★ SIXTH GATE FOR THE FLEET CATALOGUE: THE PER-INSTANCE PRIVATE SPECIFICATION

The fleet's gate catalogue stood at five: **accreditation** (DSA art. 40); **incorporation / nationality**
(CAC); **certification / approved-device list** (DPP, AMWA); **the contingent-fee incumbent** (retail 23); and
**the third-party-controlled schema** (enterprise 36). None of them applies here. There is no accreditation,
no certification, no approved list, no licensing body, and no incumbent lock on the calculation. **Anyone may
build a percentage-rent engine tomorrow.** And nobody has.

**The barrier is that the specification *is* a private bilateral contract, and its meaning is settled by
courts rather than published.** DWF, on the Brent Cross dispute: *"there is no single standard form of
turnover rent clause and each case would depend on its own lease wording."*

This is a complete explanation of the measured zero. **Open source requires a shared specification to
coordinate on.** A public schema gives contributors a common target; a private per-instance contract gives
them nothing to converge towards. Set the two cases side by side:

| | Specification | Who fixes it | Result in open source |
|---|---|---|---|
| **Pillar Two** (enterprise 36) | Public XSD, published errata | OECD — a third party | **Code appeared**, on the ingesting side, 10 Apache-2.0 repos from one tax authority |
| **Percentage rent** (this pass) | **Private lease clause, court-interpreted** | **The two counterparties, separately each time** | **No code appeared, on either side** |

**How it is dislodged:** not with a better licence and not with a standard — with a **clause model**, i.e. a
configurable representation of the lease terms, so that the per-instance variation becomes *data* rather than
*code*. **Sell the configurability and the attribution evidence, not the calculation.** See Patterns 93–96.

**FALSIFIER, REGISTERED:** a permissive, maintained repository with **>20 stars** that computes percentage
rent from POS data against a **configurable lease-clause model**, and that does **not** come from a
property-management incumbent. If it appears, the per-instance-private-specification gate is weaker than
claimed here and this finding should be revised.

### 97. The live 2026 fight is over which sales belong to the store, and the operative specification is a 1970s sentence about mail order

**`Hammerson` and `Standard Life Investments` (now **abrdn**) **v John Lewis Partnership**, Brent Cross, High
Court — **pending, no judgment.** A **125-year** lease, base rent **£30,000 a year** plus turnover rent. The
landlords rely on clause wording covering:

> *"mail, telephone or similar orders **received or filled at or from** the demised premises"*

and say click-and-collect falls inside it. John Lewis says online sales and collection charges fall outside,
because the transaction completes when the product is **dispatched from its main distribution centre**.
Backdated rent is sought.

★ **Why this is the most concrete buildable requirement on the plane:** *"received **or filled at or from**"*
is a **two-pronged attribution test — order-receipt location OR fulfilment location** — and both prongs map
directly onto fields a modern OMS already carries. **A clause drafted before the web is the operative
specification for a 2026 data-attribution problem**, and it is more precise than most modern analytics
definitions.

⚠️ **The lease date is disputed across sources: most reporting says 1979, at least one says 1972. Do not
quote either as settled.** High Court filings were not read and the judgment had not issued at this pass.

Direction of travel, from practitioner sources that agree with one another: Birketts expects turnover models
and *"base rent plus top-up"* to **become increasingly the norm** with caps and floors, and expects
**disputes to intensify** as omnichannel blurs physical and digital. *Estates Gazette* (**21 November 2026**)
describes turnover rent as firmly established in luxury retail, outlet centres, destination centres and
flagships. Price Bailey reports **79,458 UK retail companies with negative net assets**.

⚠️ **Do not quote the "14.4% of shopping-centre leases" figure** circulating on this topic — low-authority
guide, uncorroborated.

### 98. Licence metadata: the MIT size rule gets its clean monotonic proof, and five of eleven engine-side repos are unlicensed

Enterprise pass 36 **proved** that the only variable part of an MIT licence file is the copyright line, so
**file size is a function of the holder's name length and discriminates nothing**. That pass saw it as
same-size twins. This pass produces the **positive, monotonic demonstration** — six independent MIT files,
six distinct sizes, six distinct hashes, ordered exactly by holder-string length:

| Bytes | sha256 (12) | Copyright holder as written |
|---|---|---|
| 1,069 | `3b9a390fc426` | Rami Atrouni |
| 1,070 | `7695d59ece17` | Scott Hosking |
| 1,071 | `542347eae566` | NextAutomation |
| 1,077 | `9fc3ee95133d` | Radix Underwriting |
| 1,090 | `bfb562722af4` | Misael Holanda Neto — Newle… |
| 1,099 | `8e7e1fc7a5af` | Essa Shakeel (https://www.ess… |

**The rule is now confirmed from both directions. For MIT: hash, or nothing.**

**Licence availability is the figure that decides what Globant may ship: five of the eleven engine-side repos
have NO licence file at root** — `aacc1on/ASC_842`, `leaseaccounting/leaseaccounting`,
`Sorabh-Gupta-Finance/leaseflow-asc842`, `SaanviPathak-git/dual-gaap-engine`, `jlvcpa/cam-reconciliation`.
The matcher used was pass 23's corrected one (`^(licen[cs]e|copying|unlicense|notice)[^/]*$`, suffixes and
`NOTICE` included).

Two standing rules reproduced:

- **`pushed_at` divergence (pass 8's rule, now its sixth fleet reproduction), and it lands on the most-starred
  repo in the census:** `ibuilder/massing` shows `pushed_at` **2026-12-02** but a real default-branch commit of
  **2026-09-24 — a 69-day gap**. At 141★ it is the single most-starred result anywhere in this plane's census.
  **Selling it as "active this week" would be false** — and it is not even on this plane (see #91).
- **Default branch ≠ `main` (pass 24 of this file's finding #24):** `jchapuis/leases4s` is on **`master`**.

**The only CAM artefact in open source is one unlicensed HTML file.** `jlvcpa/cam-reconciliation` is a single
`index.html` (28 occurrences of "reconciliation", 7 of "prorata", 6 of "pro-rata"), no licence. Common-area
maintenance reconciliation — a universal retail occupancy cost — has **one page of unlicensed JavaScript** to
its name.

### Sourcing limits for this section, stated plainly

- **No primary accounting text was read.** IFRS 16 and ASC 842 paragraph text was not retrieved; all
  paragraph numbers in this section come from practitioner commentary or a third-party repo's reference table.
- **No court judgment was read.** The Brent Cross dispute is pending; filings were not accessed.
- **`eur-lex.europa.eu` still does not resolve from this session's network** (unchanged since retail pass 23
  and enterprise pass 35). **11+ consecutive fleet passes without primary regulatory text.**
- **The one primary-grade legislative source this pass did reach is the NSW Parliament bill page**, which is
  where the Act number and the assent date of 26 November 2026 come from. **No proclamation of commencement
  was located, so the Act is NOT in force.**
- **Brazil:** Lei 8.245/1991 art. 54 was not read on Planalto and no STJ decision was read directly.
- **No 2026 FASB update** on variable lease payments was located.
- **No market figure specific to this plane exists in the sources reached** — see `intel/market.md`.
- **Regional coverage is uneven by construction:** continental Europe, most of APAC, and LATAM outside Brazil
  were not established on this plane. Those are declared gaps in `intel/market.md`, not findings of absence.

## Added 2026-12-04 (pass 25) — the marketplace trader-traceability plane: who the seller is, collected by the platform and confirmed by nobody

### 99. The duty has two verbs, and open source implemented exactly one of them

Every instrument on this plane uses the same pair of verbs. The marketplace must **collect** trader
information and must **verify** it. INFORM §2 requires collection *and* verification of bank account, tax ID
and contact details. DSA Art. 30 requires the information be obtained and that the provider make **best
efforts to assess whether it is reliable**. GPSR Art. 22 requires the marketplace to check a Responsible
Person exists. China's E-Commerce Law Art. 27 requires platforms to **verify and register** seller identity
and licences.

**Measured against the commons, the split is total:**

| Verb | Where it lives in open source | Quality |
|---|---|---|
| **Collect** | The commerce platforms. Spree's `Seller Requirements` gate: 7 built-ins, 6 extensible types, document upload, custom fields persisted to the seller record | **Complete and configurable.** BSD-3, 15,872★, pushed today |
| **Verify** | The entity-data estate. OpenSanctions/yente/FtM/rigour, GLEIF clients, `opencheck` | **Complete for the registers that are open, absent for the rest** |
| **Join the two** | **Nothing.** Not one repo measured wires a platform's seller record to a register lookup | **Zero** |

Spree's documentation does not merely leave the gap, it **names** it: *"A requirement records what a seller
told you. It does not verify any of it, so a license number collected as a custom field is a number in a box
until somebody checks it against the register."* The platform's recommended answer is `Manual check` — a
human.

**This is not a maturity gap. It is a boundary gap.** `collect` happens entirely inside the marketplace's own
process: a form, a validation, a column. `verify` requires an authenticated call out to a register somebody
else owns. **Open source completed the verb that stays inside its own process boundary and stopped at the
verb that has to leave it.**

### 100. ★★★ The controlled comparison, inside a single duty — tighter than anything the fleet has run

Media-73's comparison was strong but cross-continental (one OECD XSD → 10 Apache repos; 27 EU media mandates
→ 0). The objection to it is always that continents differ. **This plane removes that objection: one duty,
one deadline, one set of jurisdictions, four required confirmations, four registers of differing openness.**

| Confirmation the duty requires | Register | Access terms | Permissive supply measured |
|---|---|---|---|
| Sanctions / PEP status | OpenSanctions + upstream lists | Open, redistributable | **6 MIT repos; 893★ flagship; 3 pushed on the day of this pass** |
| Legal entity identity | GLEIF LEI — ≈3.16 M records, daily files, XML/CSV/JSON | Free of charge, bulk download | **4 permissive repos** (`pygleif`, `gleif-mcp-server`, `vLEI`, `laravel-company-lookup`) |
| Trade-register entry | 27+ national company registers | Mostly per-document fees | **3 repos: one 7★, one unlicensed, one retired by its author** |
| Bank account | The banking system | **Reserved to licensed entities** | **0. And not for want of effort** |

**The duty is the constant. The supply is the variable. The only thing that co-varies is register access.**

★ **FORMULATION: PERMISSIVE SUPPLY TRACKS THE ACCESSIBILITY OF THE REGISTER BEING CONFIRMED AGAINST, ONE
CONFIRMATION AT A TIME — NOT THE EXISTENCE, SEVERITY OR DEADLINE OF THE DUTY. THEREFORE THE UNIT OF MARKET
ANALYSIS FOR A COMPLIANCE PLANE IS NOT THE DUTY BUT EACH INDIVIDUAL CONFIRMATION IT REQUIRES.**

A proposal scoped to "DSA Art. 30 compliance" prices four unlike problems as one: a solved problem, a nearly
solved problem, an expensive problem, and an impossible one. **Price the confirmations, never the article.**

### 101. ★★★ A new gate for the fleet catalogue: THE LICENSED ACT

Half of #100 is already explained by an existing gate. Trade registers charging per document is
**cost-per-unit** (media 72) — a known type, correctly reused here rather than renamed.

**The bank-account confirmation is not.** It is not expensive; it is *not for sale at any price* to an
unlicensed party. Verifying that a bank account belongs to a named business requires being a regulated
payment institution, holding open-banking permissions, or operating under one that does. No licence choice,
no budget and no amount of code gets an open-source project there.

**Every gate in the catalogue so far restricts a party, a thing, a purpose, a price, or a specification.
This one restricts THE ACT ITSELF. The confirmation is a regulated activity.**

| Existing gate | What it restricts | Dislodged by |
|---|---|---|
| Accreditation (DSA art. 40) | who you are | applying |
| Incorporation / nationality (CAC) | where you are | incorporating |
| Certification / approved list (DPP, AMWA) | your product | certifying |
| Contingent-fee incumbent (retail 23) | the commercial model | out-executing |
| Third-party-controlled schema (enterprise 36) | the format | the schema being published |
| Per-instance private specification (retail 24) | the spec | a clause model |
| Cost per unit (media 72) | the price | budget |
| Undocumented interface over reserved data (media 73) | the rights | a negotiated licence |
| ★ **The licensed act (this pass)** | **the verb** | **partnering with a licensee. Never by building** |

**Commercial consequence, and it is the most actionable line in this pass: the bank-account leg of INFORM §2
is a PARTNERSHIP line item, not an engineering one.** Any proposal that shows it as development work is
wrong before it is costed.

⚠️ **KB HYGIENE DEFECT FOUND WHILE WRITING THIS.** The fleet's gate catalogue is being numbered
**independently in two KBs and they have diverged.** retail-24 called the per-instance private specification
the **sixth**, counting five before it. media-73 called the undocumented interface the **seventh**, counting
six — a different six, because media-72 had added cost-per-unit, which retail never saw, and media never saw
retail-24's addition. **Both numbers were right locally and the union is nine, as tabulated above.**
**RULE: cite gate types by NAME, never by ordinal. An ordinal assigned inside one KB is not a fleet fact.**

### 102. The platform field that exists and points the wrong way

`search/code` gives `spree/spree` **145** hits for `company registration number`. Sampling resolves the
central one to `spree/core/app/models/spree/business_entity.rb`, whose header reads: *"**A company the store
sells as**: the legal name, registration number, address and tax registrations printed on its invoices."*

**`registration_number` is the marketplace operator's own invoicing identity, not the trader's.** The field
whose name matches the duty belongs to the opposite party. A keyword census scores this plane as covered by
the very artefact that proves it is not — the same shape as pass 24's 8,688 hits of nothing, now for the
**third consecutive pass**. **Read the model comment, not the hit count.**

Dokan is the cleaner measurement: `includes/Registration.php` collects `fname`, `lname`, `phone`,
`shopname`. **Four fields, and the WordPress multi-vendor leader registers a trader on none of the duty's.**
Its 63 `seller verification` hits resolve to `Admin/Promotion.php`, `Pages/Modules.php` and a Black Friday
comparison table — **a paid module advertised from inside the free plugin.**

### 103. Licence metadata: defect #20, the code/data split

`StephenAbbott/opencheck` reports `NOASSERTION`; the root file is **1,262 B**, sha `8aa4a7d8acec`, and it is
canonical MIT **plus** an appended note: *"this MIT licence applies to OpenCheck's OWN source code only. Data
retrieved from third-party open data sources is licensed under each source's own terms."*

**Caught by size delta (+192 B over the ~1,070 B MIT family), confirmed by reading — third consecutive
vindication of the media-72 rule.** A new form: #17 flattened a disjunction, #18 partitioned by component,
#19 was a header stub with a cut-out, **#20 splits code from data.** It understates the restriction in the
only way that matters, since **a verification tool without reference data is an empty shell** — the same
rights-not-code conclusion media-73 reached about the German KEK graph, here stated voluntarily by the
developer in his own licence file.

**Instrument confirmations:** the MIT byte-size family tracks the copyright-holder line for a **4th** time
(1,063 → 1,208 across ten repos, monotone, no outlier). Canonical Apache-2.0 confirmed at **11,357 B**
(`vLEI`, `c71d239df917`); `openregistry` at 11,358 B is a trailing newline, **not** a defect.

### 104. Two noise types, one promoted to an instrument

**Confirmed across KBs:** `Rastaman4e/-1`, the NICEHASH terms-of-service document, was the **top-starred hit
for `legal entity identifier`** — the same repo media-73 caught topping three unrelated regulatory queries in
a different industry. Two more in the same top eight (`mdxedia/Awsome-Cash`, website ToS;
`NestieGuilas/Marketing-Platform-`, Google Analytics ToS). **A repo whose body is a long legal document is a
universal false positive of regulatory vocabulary. Now holds in two industries.**

★ **NEW, AND IT COMES WITH A MEASURED THRESHOLD — THE STAR-INFLATED KEYWORD REPO.**
`DevnorsAI/devnors-data-python` (954★/3f) and `devnors-data-mcp` (882★/3f) topped `company registry`.
Star-to-fork ratio against every genuine repo on the plane:

- **Genuine: 2.4 – 5.7** (`yente` 2.4, `vLEI` 2.6, `opensanctions` 4.3, `followthemoney` 4.5,
  `nomenklatura` 5.2, `pygleif` 5.7)
- **Suspects: 294 and 318**

**A ~50× gap with an empty band between them.** Stars can be purchased; forks cannot, because a fork needs
somebody to actually want the code. **RULE: compute ★:fork before trusting any three-figure star count.
Above ~50, treat the stars as unevidenced and keep the repo out of the tables.** Both were excluded despite
being the most-starred hits of the plane's broadest query.

### 105. What the regulators did, and the one date that makes this sellable in December

⚠️ **All secondary.** `ftc.gov`, `judiciary.senate.gov`, `eur-lex.europa.eu`,
`digital-strategy.ec.europa.eu` and `faolex.fao.org` **all failed to resolve from this network** — the
**fourteenth consecutive fleet pass with no primary instrument.**

- **India is the live deadline. The Consumer Protection (E-Commerce) (Amendment) Rules, 2026** were
  reportedly notified **9 September 2026** and take effect **1 January 2027 — 28 days after this pass.**
  Reported changes: revised Rule 5(3)(a) seller details (business name, geographic address, customer care
  number, website, e-mail, ratings); a post-purchase right to the seller's principal address for dispute
  resolution; the seller's name on invoices **in the same font size** as the platform's; and Rule 4(6)
  disclosure of the **importer**. ⚠️ Sources disagree on rule numbering for the invoice clause; the Gazette
  reference reported is **G.S.R. 789(E)** and was **not** read.
- **US:** INFORM Consumers Act thresholds reported consistently as **200 discrete sales + $5,000 revenue** in
  a continuous 12-month period within the prior 24 months, disclosure at **$20,000** annual gross revenue,
  and **10 days** to supply information before suspension. The **first FTC penalty** was against Temu's
  parent **Whaleco, ~$2 M, September 2025**, reportedly for failing to provide a seller-reporting mechanism.
  Senate Judiciary reported **~40,000 high-volume sellers suspended, ~20,000 reinstated** — ⚠️ the release
  itself did not resolve. A **new bill**, the Consumer Health and Marketplace Safety Act, was reportedly
  introduced **3 December 2026 — the day before this pass** — adding pre-listing verification and
  **randomised annual seller inspections**. Introduced only; **not law**.
- **EU:** DSA Art. 30 obliges collection before service and **suspension** until supplied; the 12-month
  best-efforts window for traders already on-platform at **17 February 2024** has closed. Trader data kept
  **six months** after the contract ends. **Micro and small platforms are exempt** — which matters
  commercially: the buyer is a large marketplace, always. **One** formal Art. 30 proceeding reported, against
  **AliExpress**. Ireland's **CCPC** is the competent authority for Arts. 30–32 for Irish-established
  providers — and that is where the large marketplaces are established.
- **GPSR:** Art. 19 offer information, Art. 22 marketplace duties, Art. 16 EU Responsible Person. **Bol.com
  made the responsible economic operator's name and contact details mandatory from 1 April 2026** and has
  been removing listings without manufacturer data — the clearest evidence that platforms, not regulators,
  are the enforcing party.
- **China:** E-Commerce Law **Art. 27** requires platforms to verify and register seller identity, address,
  contact and administrative licences, and to submit identity **and tax** information to the tax authority.
  Penalty reported at **RMB 500,000** with other measures. ⚠️ Text not read — `faolex.fao.org` did not resolve.

⚠️ **GLEIF licensing is DISPUTED and is recorded as disputed, not resolved.** The AWS Open Data registry
lists the LEI dataset as **CC0**; GLEIF's own pages point to its **LEI Data Terms of Use**. **Do not tell a
client the LEI data is CC0 on the strength of the mirror.** The free-of-charge daily bulk download is not in
doubt; the redistribution right is.

## Added 2026-12-05 (pass 26) — the point-of-sale consumer-credit plane: credit extended at the checkout, regulated 15 days ago, and the mandated number exists nowhere in open source

### 106. The tenth gate type, and the first where the gate is a DOCUMENT HANDED TO A PERSON

Pass 25 closed with a method note worth obeying: **cite gate types by name, never by ordinal**, because an
ordinal assigned inside one KB is not a fleet fact. So: this is the **pre-contractual disclosure gate**.

Every previous retail gate was a permission, a registration, a certificate, a licensed act or an approval
granted by an institution. This one is discharged by **giving the consumer a document before they sign** —
the Standard European Consumer Credit Information form, plus the APR computed to the Annex III formula, plus
adequate explanations under Art. 14. **Nobody collects it. No regulator parses it. No counterparty validates
it.** A compliant PDF, generated once per application and never read by a machine, fully discharges the duty.

**The dates are hard and they have already passed:**

| Instrument | Status | Date |
|---|---|---|
| **Directive (EU) 2023/2225 (CCD2)** | **In application** | **2026-11-20** (transposition was due 2025-11-20) |
| **UK: FCA regulation of Deferred Payment Credit**, PS26/1 | **In force** | **2026-07-15** |
| **Australia: BNPL as low-cost credit contracts**, NCCP Act | **In force** | **2025-06-10** |
| **Sweden: SFS 2026:1011** + credit/BNPL gambling-funding ban | In force | 2026-11-20 / 2026-04-01 |
| **New York: BNPL lender licensing** (signed 2025-05-09) | **Proposed rules, not final** | effective 180 days after finalisation |
| **US federal: CFPB BNPL interpretive rule** | **WITHDRAWN** | — |

### 107. ★ THE FINDING: a duty discharged toward a MACHINE produces permissive code; a duty discharged toward a PERSON does not — and the counter-example that nearly killed this and sharpened it instead

financial-22's T133 and healthcare-22's Trend 42 hold that a dated obligation produces permissive code only
with (a) a machine-readable artefact, (b) a counterparty obliged to ingest, (c) a publicly failable test, and
(d) an obliged party that is itself a software producer. media-74 proposed a fifth: (e) the channel must
actually be open.

**This plane isolates (b) better than anything the fleet has measured, because it holds (a), (c), (d) and (e)
roughly constant across two regions in the same industry in the same calendar year.**

| | North America: **Metro 2** furnishing | EMEA: **CCD2** pre-contractual disclosure |
|---|---|---|
| Machine-readable artefact (a) | Fixed-width record spec | APR defined by **formula** in Annex III; SECCI a prescribed form — **(a) holds on both** |
| Counterparty obliged to ingest (b) | **Equifax, Experian, TransUnion, Innovis — four institutions, all machines** | **The consumer. A human being.** |
| Publicly failable test (c) | A malformed file is rejected | A wrong APR is actionable — **(c) holds on both** |
| Obliged party a software producer (d) | Any creditor, incl. fintechs | Any creditor, incl. fintechs — **(d) holds on both** |
| Channel open (e) | Yes | **Yes — the duty applied 15 days before this measurement** |
| **Permissive supply, measured** | **`moov-io/metro2` Apache-2.0 131★ pushed 2026-12-04; `teamupstart/metro_2` MIT, maintained since 2014** | **`pre-contractual information credit` → 0 repos. `consumer credit directive` → 1 repo, 0★, created the day the directive applied. The one self-described APR engine contains 136 B of README and no code** |

⇒ **Proposed sharpening of (b): the obliged ingester must be a MACHINE.** A duty satisfied by handing a human
a document terminates in a PDF; no parser ever has to agree with another parser, so no shared implementation
is worth writing. A duty satisfied by transmitting a file to an institution requires two independent parsers
to agree, and that is what a permissive library is *for*.

⚠️ **AND HERE IS THE COUNTER-EXAMPLE, WHICH WAS TESTED ON PURPOSE AND IS REPORTED BECAUSE IT NEARLY REFUTES
THE ABOVE. `AnaCredit` → 6 repositories, ALL ZERO STARS, ALL UNLICENSED.** AnaCredit is the ECB's granular
credit reporting: a machine-readable artefact, a defined format, national central banks obliged to ingest,
hard dates, in force for years. On the rule as just stated it should have permissive supply. **It has none.**

**What separates Metro 2 from AnaCredit is not the counterparty — both are machines. It is the OBLIGED
POPULATION:**

- **Metro 2 furnishers:** every creditor, debt buyer, utility, fintech, credit-repair shop and consumer
  advocate in the United States. Tens of thousands of parties, **mostly small, mostly unregulated, many
  unable to buy a vendor stack** — and the consumer-dispute side needs to *validate* the same file, which is
  why `moov-io/metro2` ships a **validator** and fuzz corpora rather than just a writer.
- **AnaCredit reporters:** a few thousand supervised credit institutions, **uniformly regulated, every one of
  them already running a purchased regulatory-reporting platform.**

⇒ **THIS RECONCILES healthcare-22 WITH THIS PASS ON A SINGLE VARIABLE. healthcare-22 found an obligation
producing VENDOR REVENUE instead of a commons. This pass found one producing a commons. The difference is
whether the obliged population CAN AFFORD TO BUY.** A duty laid on a small, heterogeneous, partly unregulated
population generates permissive code. A duty laid on a small, uniform, well-capitalised and supervised
population generates invoices. **The artefact's machine-readability determines whether code is POSSIBLE; the
obliged population's purchasing power determines whether it is OPEN.**

**Falsifiable prediction for the next retail pass.** If a member state requires SECCI-equivalent data to be
**transmitted to a mandatory credit register** in a defined format — Belgium's CKP at the National Bank, or
France's FICP — permissive supply should appear in **that** member state before any other, because that
converts the human recipient into a machine one. If it does not appear there either, the population-purchasing-
power term above is doing all the work and the machine-recipient term should be dropped rather than kept.

### 108. The arithmetic the market wants is solved 64 times over; the arithmetic the law requires is solved zero times

| Query | Repositories | Best star count | Content |
|---|---|---|---|
| `amortization schedule` | **772** | 29★ MIT, maintained 2026-11-30 | Six independent MIT libraries in Python, Java, PHP, JS and TS |
| `annual percentage rate loan` | **12** | **2★** | **One repo with any code at all** (`brenobaptista/apr-service`, 0★, dormant since 2023, not written to Annex III) |

Both are closed-form arithmetic of comparable difficulty. The instalment schedule is **what the lender wants
to show the customer**; the APR is **what the regulator makes the lender show.** Open source built the first
exhaustively and the second not once.

★ **This inverts retail-15 (the landed-cost plane), which found "the arithmetic is solved, the judgement is
unlicensed."** Here the *judgement* layer is the rich one — `amphibian-dev/toad` 528★ MIT,
`ing-bank/skorecard` 116★ MIT published by a supervised bank, `itlubber/scorecardpipeline` 267★ MIT — and the
**mandated arithmetic is the hole.** ⇒ **Do not generalise "arithmetic is cheap, judgement is dear." The
predictor is not difficulty and not judgement: it is whether anyone is OBLIGED TO CHECK THE ANSWER.**

### 109. The same product, and the retailer is inside the duty in the EU and outside it in the UK

This is the sharpest regional inversion this KB has recorded, because it is **one product, two regimes, four
months apart, and the obliged party swaps.**

- **EU (CCD2, from 2026-11-20):** third-party BNPL is regulated credit, **and so is the supplier's own
  deferred payment** where the price is payable within 50 days — reportedly tightened to **14 days** for a
  seller that is not an SME and sells online at a distance, with a third party permitted neither to offer nor
  to buy the credit. **The retailer itself can be the regulated creditor.**
- **UK (FCA, from 2026-07-15):** the FCA regulates **lenders** offering DPC to finance merchant purchases.
  **Merchants offering their own DPC directly are NOT regulated, and BROKING of DPC is exempt.** Pre-15-July
  agreements stay unregulated.

⇒ **The same retailer, offering the same pay-in-3, is a regulated creditor in Dublin and an unregulated
merchant in Belfast.** Any proposal that prices "BNPL compliance" as one deliverable across EMEA is wrong on
both sides of the Irish Sea. **Price the jurisdiction, never the product.**

### 110. Twenty-three of twenty-seven member states missed the transposition deadline, and the application date did not move

⚠️ **Secondary sources only; `eur-lex.europa.eu` was not reachable from this network (see the channel gap
below).**

- **23 of 27** member states missed the 2025-11-20 transposition deadline.
- The Commission sent **letters of formal notice to 23** states in **January 2026** and **reasoned opinions to
  16** in **October 2026**. ★ **This figure is corroborated first-hand**: `liamles22/credit-scoring-ccd2-v2`'s
  gap assessment cites the Commission's October 2026 infringement package for "incomplete notification of
  transposition by 16 member states at that date," and that file was read in full.
- **Ecommerce Europe and national associations formally asked for a one-year extension to 2027. The
  Commission refused; the application date held at 2026-11-20.**
- As of **2026-11-17**, EUR-Lex reportedly listed **no national measures for eight states**: **Spain, the
  Netherlands, Poland, Bulgaria, Cyprus, Luxembourg, Portugal and Romania.** ⚠️ The reporting source itself
  cautions that missing notification does not prove a missing law. **Treat as a notification gap, not a
  compliance gap.**
- Adopted and dated: **Germany** (BGBl. 2026 I Nr. 139, published 2026-05-18), **Italy** (Legislative Decree
  212 of 2025-12-31), **Austria** (VKrÄG 2026), **Sweden** (SFS 2026:1011).

⇒ **The commercial consequence runs the opposite way to intuition.** An in-force directive with eight
un-notified member states means a pan-European retailer **cannot build one rulebook** and must hold a
per-member-state requirements register that changes as laws land. **That is a recurring engagement, not a
project** — and it is the most durable revenue shape on this plane.

### 111. Where this plane sits against agentic commerce, which is moving the opposite way

Checkout is migrating **off** the retailer: Google's Universal Commerce Protocol with a "Buy for me" button
for selected US retailers, Meta's Facebook checkout on the Agentic Commerce Protocol, and OpenAI phasing out
in-chat Instant Checkout in favour of third-party apps. Bain's late-2026 read is the one to quote in a
pitch: consumers **trust retailer-owned agents about three times more** to complete a transaction, and Bain
advises retailers to keep control of checkout, data and fulfilment or be commoditised.

⇒ **The tension is exact and it is a selling point.** Agentic commerce pulls the checkout toward a platform
intermediary at the same moment CCD2 pulls **credit liability** back onto the retailer that offers its own
deferred payment. **A retailer can outsource the checkout surface and still be the regulated creditor.** Say
this plainly in a CCD2 engagement: the button can move; the duty does not follow it.

### 112. Regional AI-retail adoption, this pass — and the gap that must be stated rather than implied

⚠️ **The mandated query `top open source AI agents retail 2026 github MIT` returned NOTHING retail-specific.**
It surfaced general agent frameworks only (OpenHands, browser-use, LangChain, Agno, DeerFlow). Recorded so no
later pass re-runs it expecting a retail answer: **the roundup corpus has no retail vertical.** Likewise
`github trending retail AI 2026` surfaced SourceForge directory pages and Shopify marketing, and the only
MIT retail-AI project it named (`upsidelab/enthusiast`) was **not verified this pass**.

- **North America:** federal BNPL oversight **receded** (CFPB interpretive rule withdrawn); the action moved
  to the states, with **New York and Illinois the only two with enacted BNPL licensing laws** as of mid-2026.
- **EMEA:** the densest regulation and the thinnest supply. Also the only live consumer-litigation signal:
  Dutch consumer group **SMC** is preparing a class action against **Klarna** over inadequate
  creditworthiness checks (Klarna disputes it; **no formal claim filed** at the time of reporting).
- **APAC:** the most mature BNPL credit regime anywhere — Australia since **2025-06-10**. Singapore runs an
  industry **Code of Conduct** under MAS oversight rather than a statute. **South Korea caps BNPL at about
  KRW 300,000 per customer** and caps a provider's credit at **15% of prior-quarter payments**. South Korea's
  AI framework law took effect **January 2026** (a pilot year with limited enforcement); Vietnam's AI law
  **2026-03-01**; Taiwan's AI Basic Act passed **December 2025**.
- **LATAM:** the largest installed base of instalment retail on earth and the least BNPL-specific regulation.
  **Mexico's Ley Fintech (2018) contains no BNPL-specific regime**; `meses sin intereses` is contractual and
  card-scheme practice, not statute. Brazil's **Pix Parcelado** formalises the behaviour without a card.
  ⚠️ A claim that Brazil's Central Bank requires BNPL providers to register as payment institutions under
  **Resolution 80/2021** appeared in one vendor blog and **could not be confirmed against a BCB source — it is
  NOT propagated as fact.**

### ⚠️ Channel gap — one cheap probe, stated and not re-litigated

legal-25 settled the cause and media-74 spent one curl loop; this pass did the same. **`eur-lex.europa.eu`
was not reachable; `raw.githubusercontent.com` returned 200 in the same session.** **Fifteenth consecutive
fleet pass without a primary regulatory instrument.**

**Honest consequence:** every regulatory date, article number and figure in pass 26 is a **search result with
a named source**, not a byte-read — CCD2's application date and its 50-day/14-day supplier-credit scope; the
FCA's 2026-07-15 start, merchant and broking exemptions and temporary-permissions window (15 May–1 July
2026); Australia's 2025-06-10 commencement, Australian Credit Licence requirement, reg. 69G fee caps and the
90→120-day assessment window; ASIC RG 281; the NY law of 2025-05-09 and its proposed 16% rate cap and 45-day
transition; the CFPB withdrawal; Korea's KRW 300,000 and 15% caps; Sweden's SFS 2026:1011; the German,
Italian and Austrian transposing instruments; the 23/27, 23-notice and 16-reasoned-opinion counts.

★ **By contrast, EVERY repository fact in pass 26 is first-hand:** 27 of 27 slugs re-resolved with
`git ls-remote` (0 dead), 21 licence files read by bytes with sha256, three repos **cloned and listed**
(`moov-io/metro2` 161 files, `liamles22/credit-scoring-ccd2-v2` 159 files, `AlaGio/apr-taeg-calculator`
**2 files**), the Fineract APR site read line by line, and every code-search count that mattered resolved to
paths.

## Added 2026-12-05 (pass 27) — the supply-chain forced-labour plane: who made the good, and the one variable that decides whether anybody writes the code

### 113. The eleventh gate type, and the first one that is a LIST OF OTHER PARTIES rather than anything about you

Pass 17 found the gate is a certification, pass 21 an approved list you join, pass 26 a document handed to a
person. **This plane's gate is different in kind: it is a published list of *third parties* you must not
trade with, and your compliance is a function of names you do not control.** The UFLPA Entity List is the
pure case — DHS adds a company, and from the effective date every importer's bill of materials is either
clean or presumptively banned, with no application, no certificate and no filing. **You cannot apply for
this gate, you can only screen against it**, and the screen must be re-run every time the list moves.

⇒ **Commercially this inverts the usual sale.** On the ten earlier gate types the deliverable was *your*
artefact — a filing, a form, a certificate. Here the deliverable is **a continuously current copy of
somebody else's list, joined to your own supplier master**, and the engagement is a data-freshness problem
before it is a compliance problem. That is why the only maintained asset on the plane is a **daily rebuild
of list files** and not an application at all.

### 114. ★★★ THE FINDING: a duty recruits open-source code only where a SCREENABLE LIST and a CONSEQUENCE AT A CHOKEPOINT meet — and the two-by-two is complete, inside one subject and one year

Pass 26 established that a duty discharged toward a **machine** produces permissive code and one discharged
toward a **person** does not. That result holds, and it is **incomplete**: it cannot explain why Brazil's
Lista Suja, a machine-readable public register, produces one repository. This pass fills the cell by
measuring four duties that all target forced labour in a retailer's supply chain, **all live in 2026**:

| | **Consequence at a chokepoint** | **No chokepoint consequence** |
|---|---|---|
| **Published screenable list** | **UFLPA** (US) — shipment denied at the border; `UFLPA` → **12 repos, the top ones real, two pushed today** | **Brazil Lista Suja** — Portaria Interministerial nº 18/2024 **imposes no penalty of its own**; `lista suja` → **1 repo, and it is a newsroom's** |
| **No list** | **EUDR** (EU) — files a DDS to a government system, goods blocked; `EUDR` → **496 repos** | **CSDDD** (EU) — narrative statement, liability from 2029; `CSDDD` → **31 repos, ZERO real** |

**All four counts are first-hand `gh api search/repositories` totals taken in one session.** The diagonal is
the result: **496 and 12 where a consequence bites, 1 and 0 where it does not.**

⇒ **FORMULATION: open-source supply follows an ARTEFACT THAT A GATEKEEPER CHECKS ON A DATED TRANSACTION.
A list without a gatekeeper is a dataset — it gets read, not screened. A duty without a list is a narrative
— it gets analysed, not implemented.** EUDR shows the artefact can be a *filing* instead of a *list*; what
is non-negotiable is the gatekeeper and the date.

**Falsifier, registered with its own trigger date.** The **EU Forced Labour Regulation (EU) 2024/3015**
applies from **2027-12-14** and creates *both* conditions: a chokepoint (goods withdrawn from the market)
**and** a list — its **database of forced-labour risk areas and products**, which was **legally due on
2026-06-14 and has still not been published** [named-source search result, not a primary read]. **Prediction:
permissive screening code appears on the EU side when the DATABASE publishes, not when the regulation
applies.** If the regulation applies in December 2027 with the database still missing and permissive EU
supply appears anyway, #114 is wrong. If the database publishes first and supply follows it within weeks —
as it followed the 2026-08-03 Entity List expansion — #114 is confirmed on a second legislature.
**Re-measure `CSDDD` (31, zero real) and the EU half of `forced labour` (29) at that point.**

### 115. CSDDD is the cleanest natural experiment this KB has run, because the deadline moved and the supply did not appear

Omnibus I — **Directive (EU) 2026/470**, published in the Official Journal **2026-02-26**, in force
**2026-03-18** — moved CSDDD transposition to **2028-07-26** and application to **2029-07-26**, with first
reports covering financial years from **2030-01-01**, and **removed the harmonised EU civil-liability
regime**, leaving liability to member-state law. One July-2026 source reports **no member state had
transposed the amended directive** [all secondary; `eur-lex.europa.eu` has not resolved for this fleet in
sixteen consecutive passes].

**Measured consequence: `CSDDD` → 31 repositories, and I opened the list.** `Haris-21/CSDDD` and
`polkaumaal/csddd` are empty; `csddddd/csddddd` is a profile config; `sigmalutyjmencik-debug/Csddd` and
`morenochristopher62/csdddy` are junk. The one substantive hit, `GSkuza/eu-pl-law-tracker` (**no licence**,
1★), is a general EU/Polish legislation scraper — **not an implementation of the duty.**

⇒ ★ **Three years of lead time and the largest in-scope population in the world produced nothing, while a
list expansion six weeks old produced a dated rulepack.** The variable is not time, budget or company size;
it is whether there is something to check on a shipment. 🔴 **Pitch consequence: do not sell CSDDD readiness
as a 2026 engagement. Sell the UFLPA/FLR screen that is live now and will be reusable when CSDDD arrives,
and say plainly that the 2029 date is the reason.**

### 116. The capacity does not vanish, it redirects — and this is the third industry in which the ratio has been measured

| Estate | Repos |
|---|---|
| `OFAC` | **838** |
| `sanctions screening` | **681** |
| `restricted party screening` | **8** |
| `denied party screening` | **4** |
| `human rights due diligence` | **5** |

**838 against 8.** healthcare-23 measured 1,211 sepsis-prediction repos against ~0 on the mandated measure;
media-75 measured a 16,296★ forensics estate against zero legal-defence tooling. **The mechanism is now
established across three industries: engineers with the skill and the data build the adjacent problem that
has a corpus, not the regulated one that has a duty.**

★★ **And the redirection is measurable in a second, sharper way this pass: the code that DID appear on the
narrative half of the plane READS the compliance artefact instead of producing it.** Every maintained
non-screening repo on this plane analyses statements or registers rather than generating them —
`mila-studios/ai4h_aims-au` (statement analysis, CC-BY-4.0, 2026-08-15),
`bhrrc/modernslaveryregistry.org` (the statement registry, GPL-3.0),
`bri-ne/ConflictMinerals_SECsearch` (reads SEC disclosures, GPL-3.0),
`juditecypreste/Politicos-na-Ficha-Suja-do-Trabalho-Escravo` (reads Brazil's register, unlicensed).
⇒ **A narrative duty creates a READER market, not a PRODUCER market, and the readers are researchers, NGOs
and newsrooms — none of whom is the obliged party.** The obliged retailer writes nothing because a narrative
needs no software; the people who want to hold it to account write everything, because reading 10,000
statements does.

### 117. ★★ The most-starred screen on the plane is wrong about the plane, and it was a third party who measured it

`Mattbusel/us-restricted-parties`'s README reports a coverage audit run on **2026-11-20** against **31
open-source name screens and sanctions datasets**: **all 31 failed**; **22 carried none of DoD 1260H, the
FCC Covered List or the UFLPA Entity List**; **20 never screen the BIS Entity List**; a **29.7K★** KYC
template's topic filter **drops 3,691 export-control parties**; a **90.9K★** dashboard **matched none of 153
of 190 UFLPA entities** until a merged fix; **207 DoD 1260H entities loaded with empty names** through one
standard loader until another merged fix. [Author's published measurement, read first-hand in the README;
**I did not re-run it.**]

⇒ 🔴 **This corrects pass 25 of this KB on a point of fact.** Pass 25 tabled `opensanctions/yente` as the
plane's confirm engine; it is, for identity — **and its default configuration omits the forced-labour list
entirely.** The gap is not in the engine, it is in what gets loaded into it. ⇒ **FIRST BILLABLE HOUR ON ANY
CLIENT ALREADY RUNNING A SCREEN: audit list coverage, not match quality.** The measured base rate says the
screen is probably missing the list that carries the import ban, and that is a finding the client can act on
before anything is built.

### 118. Regional AI-retail adoption, this pass — and the gaps stated rather than implied

Context for this plane, all **named-source search results, no primary reports opened**: Deloitte reports
**38%** of retailers using AI/GenAI for demand planning and forecasting; Gartner is cited for **40%** of
enterprise applications carrying task-specific agents by end-2026. **EMEA** — McKinsey puts end-to-end AI
transformation at **€240–320 billion** of value for European retail over five years, while a TCS study finds
only **24%** currently use AI for autonomous decision-making; the **EU AI Act's** next tranche of
obligations is cited at **2026-08-02**. **APAC** — Deloitte (March 2026) expects the region to drive about
**two-thirds** of new global retail sales over five years and reports agentic-AI adoption at **29% moving to
76% within two years** (⚠️ **185 respondents across four markets — a small base for a two-year forecast**).
**North America** — one aggregator puts AI-in-retail at **$18.4B globally for 2026 with North America at
39.4% / $5.90B**, while Mordor values the Americas segment at **$6.43B for 2026**; ⚠️ **two houses, two
definitions — use the direction, never the point.** **LATAM** — Adyen's 2026 retail report is cited for
**42%** of Mexican consumers using AI assistants when shopping, up from **15%** a year earlier; a Google
Cloud/R-GA study finds **80%** of major LATAM e-commerce platforms have critical technical or AI-adoption
deficiencies, and **38%** of LATAM companies have implemented GenAI with only **23%** generating measurable
value.

📋 **The honest gaps, written down because silence looks like coverage.** Regional *regulation* coverage for
AI in retail came back thin in every region: **no detailed US or Canadian breakdown was found**, APAC
returned only Singapore's voluntary accountability-based posture, and LATAM returned nothing beyond a
passing GDPR-style privacy reference. **That is an informed gap, not an absence of regulation**, and
whoever next searches it should query national instruments by name rather than the phrase
"AI retail regulation".

## Added 2026-12-06 (pass 28) — the pre-market product register plane: what must be in a public database before a retailer may list a product, and why publishing that database recruited 47 readers and one writer

### 119. The fifth term of the fleet's law, and it is MACHINE-READABILITY OF THE REGISTER — not the register

Pass 27 established that a duty recruits open-source code where **a screenable list** meets **a consequence at a
chokepoint**. This plane satisfies both terms **four times over** and produces supply only once.

Four regions mandate a pre-market, per-model energy-label register. Each has the hardest chokepoint in retail —
**no record, no legal sale.** All counts first-hand, `gh api -X GET search/repositories`, 2026-12-06:

| Region | Register | Machine access | Supply |
|---|---|---|---|
| EMEA | EPREL (Reg (EU) 2017/1369) | **public API, key-gated** | `EPREL` **47** |
| North America | DOE CCMS; California MAEDbS | none found | **0** across 4 queries |
| APAC | India BEE; Japan Top Runner; China Energy Label | none found | **0** across 6 queries, incl. CJK |
| LATAM | Brazil PBE/INMETRO | none found | **0** on 4 official-name queries |

⇒ 🔴 **A PUBLISHED REGISTER IS NOT A SCREENABLE LIST. "Screenable" has to mean API-screenable.** California's
MAEDbS is public and states it "may only be accessed by authorized users"; DOE's CCMS is public and refreshes
roughly fortnightly, and bulk access to it has been pursued through a public-records request. **Both are lists.
Both sit behind a chokepoint. Neither has produced a single repository.** [Register characteristics: named-source
search results; the registries themselves were not reached — see §127 and the channel gap.]

### 120. ★★★ THE FINDING: one regime, two markets, opposite supplies — and the dividing line is the CHANNEL, not the duty

**47 repositories read the register. One writes to it.**

The read side: a typed npm client (`topten-dev/eprel-client`, MIT), a CORS proxy (`marcmarine/eprel-api-proxy`,
MIT), a bulk async collector (`oisaev/eprel_collector`, MIT), an SVG label renderer (`marcmarine/energy-label`,
MIT, 5★), a consumer comparator, tyre explorers, several hosted Apify scrapers.

The write side: **`Sschaefter/EPREL_Dataconverter` — no licence under 15 filename variants on `master`, 237
files, 76,061,699 B, containing a vendored `EprelExchangeModel-2.7.10-SNAPSHOT.jar`, 37 DLLs, committed Visual
Studio IDE state, and Selenium.WebDriver with three copies of `geckodriver.exe`.** Read first-hand.

⇒ 🔴 **SELENIUM IS THE PROOF. The register publishes a read API and no write API, so the only person on earth who
automated filing did it by driving the web form in a browser.** And this completes media-77's fourth term rather
than contradicting it: **filing is one record per model, done once, by hand, in a portal — hand-feasible, so no
code. Reading is continuous and bulk — so code.** ⇒ **PUBLISHING A REGULATORY REGISTER CREATES SUPPLY ON THE
READ SIDE AND NONE ON THE WRITE SIDE. To recruit writers you need a machine FILING channel with a cadence, not a
published database. COUNT THE DIRECTION OF TRAVEL BEFORE COUNTING THE REPOSITORIES.**

### 121. ★★★ The sixth term, and the one that actually explains the anomaly: BOTH SIDES WERE ALREADY ABSORBED

A duty with a machine-readable register, a chokepoint and a real consequence should, on §119's own logic, have
produced dealer-side open source. It has almost none. **The missing variable is a proprietary intermediary that
already did the integration.**

- **Read/display side — Google.** Merchant Center has moved EU energy labelling onto a **`certification`**
  attribute that draws on the register, and reports `energy_efficiency_class` as retained only for the UK,
  Norway and Switzerland. **Google reads the register so the retailer does not have to.**
- **Write side — vendors.** `gepard.io` sells automation of exactly the step the open write side lacks: data
  preparation, validation and submission to the register. [Vendor marketing, named as such; no figures.]

⇒ 🔴 **THE LAW'S SIXTH TERM: a duty recruits open-source code only if NO DOMINANT PRIVATE INTERMEDIARY HAS
ALREADY ABSORBED THE INTEGRATION. Where one has, the duty is real, the register is open, the chokepoint bites —
and supply is still zero, because the work is done and cannot be forked.**

★★ **This gives the KB's supply taxonomy a fourth shape.** media-75 recorded a graveyard; media-76 a healthy
ecosystem; media-77 a pile of first drafts. **retail-28 records an ABSORBED market: real duty, open register,
and the integration already performed by proprietary parties on both sides of it.** It is distinct from
media-77's substrate saturation, where the absorber was a *permissive* general-purpose substrate anyone could
fork. **Here the absorber is a commercial channel nobody can.**

### 122. The open feed tier cannot carry the label — four of four, measured by cloning

The dealer must display the label on every online listing. In practice that data travels in a product feed.
**Four open-source Google feed generators cloned and grepped — 958 files between them:**

| Repo | Licence | Files | `certification` | `energy_efficiency_class` | `eprel` |
|---|---|---|---|---|---|
| `run-as-root/Magento-2-Google-Shopping-Feed` | MIT (1,073 B · `956aff64f023`) | 167 | 0 | 0 | 0 |
| `mage-os/module-shopping-feed` | OSL-3.0 (10,363 B · `a1725c9d04b7`) | 751 | **0 on-plane** | 0 | 0 |
| `lukesnowden/google-shopping-feed` | MIT (1,069 B · `4b1108741b68`) | 10 | 0 | 0 | 0 |
| `nopSolutions/GoogleShopping-plugin-for-nopcommerce` | GPL-3.0 (per API) | 30 | 0 | 0 | 0 |

⚠️ **The one apparent non-zero was opened and is not one**: `mage-os` matched `certification` in its own
`LICENSE.txt` and in a note about "platform security certification". ⇒ **An EU retailer using any open-source
Google feed generator ships a feed that cannot carry its legally required energy label.** That is the pass's
clearest product statement and it is a two-file change, not a programme.

### 123. The 2026 legislative event, and it moves the work from the supplier to the dealer

**COM(2026) 565 of 2026-06-24, procedure 2026/0169(COD)** amends Reg (EU) 2017/1369 and Reg (EU) 2020/740 and
repeals Reg (EC) 106/2008 and Reg (EU) 174/2013. Reported contents: the **greying-out** rule is removed as
unworkable; **the supplier's duty to upload a label image to the registry is dropped, because the registry
generates the label itself**; product information sheets become fully digital with wider use of registry links
and QR codes; third-country representatives' responsibilities are clarified. Council stage — presidency
compromise **12871/26**, and **15528/26 of 2026-11-06** carrying CODEC 2094. ⚠️ **Not adopted and not in the
Official Journal as far as these results show; contents are named-source summaries, not a primary reading.**

⇒ 🔴 **THE CONSEQUENCE THAT DECIDES WHERE TO BUILD: the supplier-side rendering problem is being legislated out
of existence — the registry will make the label — while the dealer-side display duty is untouched and is being
pushed further into links and QR codes. The one maintained permissive renderer on the plane
(`marcmarine/energy-label`) is therefore a dealer-side asset from here on, not a supplier-side one. Build on the
dealer side. The supplier side is being absorbed by the regulator.**

### 124. ★★★ The pass's own conclusion was falsified by its own method, and that is the finding worth copying

Working in English I had the gap measured precisely — register with an API, dealer duty, four feed generators at
zero — and was ready to write *the dealer side is unbuilt*. **Pass 27's standing order to query the region's own
language produced the counterexample on the first Spanish query:**

**`Facilo-es/labelfill`** — a WooCommerce plugin that fills the EU energy label and the product fiche from the
register by registration number. **18 files / 124,889 B of PHP, `created_at` 2026-11-14, pushed 2026-11-30 — 22
days old at this measurement. 0★. No licence file in 15 variants; header declares GPLv2-or-later.** Absent from
`EPREL` sorted by stars (it is 0★), absent from every English phrasing, present immediately in Spanish.

⇒ 🔴 **AN ENGLISH-ONLY STATEMENT ABOUT SUPPLY IS NOT A CAUTIOUS STATEMENT, IT IS A WRONG ONE — and the error
runs in the expensive direction: it would have had us quote a greenfield build for something a third party had
shipped three weeks earlier.** ★ **The gap is real and it is now dated: 22 days from being closed by someone
else.** That is a competitive fact, which is worth more in a first meeting than the gap ever was.

### 125. Two new noise mechanisms in one pass, and a fix that transfers to every industry

**(a) The acronym crosses word boundaries inside a common identifier.** `eprel` matched in Odoo (3),
WooCommerce (4) and Bagisto (2). **I fetched the files: `resolvePreload`, `ensurePreloaded`.** ⇒ 🔴 **The KB's
census instrument (`\b`-anchored grep) and the discovery instrument (GitHub code search) do not share matching
semantics. A GitHub non-zero can be substring noise your own census could never produce — so a zero in one does
not transfer to the other, in either direction.**

**(b) Noise by corpus inclusion — the term is a dictionary entry.** `能效标识` returns **338** and the top 20 by
stars contains **zero** on-plane repos: `fighting41love/funNLP` (84,913★, Chinese word lists),
`Dujltqzv/Some-Many-Books` (26,957★), a music player, `x86-bare-metal-examples`, several `china-dictatorship`
copies. **Not a homonym — an entry inside very large word-list corpora.**
⇒ 🔴 **THE FIX: ADD THE PROCESS WORD. `能效标识` (the label) = 338 noise. `能效等级` = 662. `能效标签` = 210.
`中国能效标识` = 34. `能效标识 备案` (the label + the ACT OF FILING) = 0, a TRUE zero. In any language whose
corpora are word-list-heavy, query the VERB, not the NOUN.**

★ **And this is how pass 27's open CJK debt got paid: with a measurement, not a promise. The answer is the
opposite of what pass 27 expected — the CJK query does not open APAC, it produces the fleet's largest
false-positive count to date, and the region's true supply is zero.**

### 126. Licence metrology: MIT raw byte size is noise, Apache's is a weak label, and there is a mechanism

**Seven MIT grants read by bytes in one loop with the control:** 1,067 · **1,068 (control)** · 1,069 · 1,069 ·
1,072 · 1,073 · 1,075. **Spread 9 bytes.**

★★ **The decisive pair: `marcmarine/energy-label` and `lukesnowden/google-shopping-feed` are both exactly
1,069 B with different sha256 (`a3d3f8233615` vs `4b1108741b68`).** Two unrelated MIT grants, identical size,
different content.

⇒ 🔴 **`repos/foundations.md` records raw byte counts "so the next pass can detect a relicence by size change
alone." For MIT that is impossible, and the mechanism is structural: Apache-2.0's variable text sits in an
appendix most adopters never touch, so Apache files cluster within a few bytes; MIT's variable text is line 1,
the copyright holder, so MIT files scatter by the length of a name. APACHE RAW SIZE IS A USABLE WEAK LABEL.
MIT RAW SIZE IS NOISE. Compare hashes; keep the byte count as a label only.**

✅ **Controls reproduced:** `apache/.github` **11,357 B / `c71d239df917`** — this KB's own Apache constant,
confirmed from a fourth industry, and reproduced a second time by `guilhermenunesfhp/teste_eprel`'s
template-generated grant. ⚠️ **Declared normaliser: all my figures are RAW bytes and RAW sha256. I did not
reproduce this KB's filtered MIT constant (1,020 B / `fe2a9817987f`) — stripping the control's copyright line
gives 1,023 B. The two constants measure different things; say which you used at every number.**

### 127. An instrument correction to a method note pass 27 told us to run verbatim

Pass 27 closed by recommending platform-tier code search as **"repeatable by the next pass verbatim"**, on the
strength of 28 queries returning 28 zeros. **Run verbatim here it produced nine non-zeros across four platforms
and every one was false.** 🔴 **KEEP THE METHOD, ADD THE STEP: a zero from `search/code` is evidence; a non-zero
is a hypothesis. Fetch the file and grep it.** ★ **And doing so paid: the same discipline that exposed three
false positives also found the pass's best structural finding — Spree's `energy_efficiency_class`, real, and
sitting in a Google feed presenter (§121).**

**Channel gap — seventeenth consecutive retail pass with no primary regulatory text, and I spent one attempt.**
`eprel.ec.europa.eu` and `energy-efficient-products.ec.europa.eu` both returned **HTTP 000 / `connect_rejected`
403 at the egress proxy** — not allowed for this session. ⇒ **CONSEQUENCE, STATED HERE AND NOT BURIED: every
regulatory, registry and label-display fact in pass 28 is a named-source search result, not a primary reading —
the dealer display duty, the registration duty and its 2019-01-01 start, the ">1.5 million models by spring
2023" and "15 of 30+ product groups carry a label" figures, the API's key-gating and its exclusion of unverified
suppliers, Implementing Reg (EU) 2024/994, all of COM(2026) 565, the CPNP access list, and every US, Indian,
Japanese, Chinese and Brazilian register characteristic. Every REPO fact is first-hand.**

### 128. Regional AI-retail adoption, this pass — and the gaps written down rather than implied

All **named-source search results, no primary reports opened**. **North America** — one analysis reports AI
traffic to US retail sites up **1,324%** between October 2024 and May 2026, with adoption strongest in
consumer-facing uses and slower in supply chain and in-store; market sizing conflicts badly, one aggregator
putting North America at **39.4% / USD 5.90B for 2026** against Mordor's **USD 6.43B** for its Americas
segment, and ZipDo citing a **26.83%** North American share of 2025 revenue. ⚠️ **Three houses, three
definitions — use the direction, never the point.** **EMEA** — McKinsey puts end-to-end AI transformation at
**EUR 240–320 billion** of European retail value over five years while a TCS study finds only **24%** using AI
for autonomous decision-making; the **EU AI Act's** transparency obligations for certain AI-generated content are
cited as enforcing from **2026-08-02**. **APAC** — Deloitte (March 2026) expects the region to drive about
**two-thirds** of new global retail sales over five years and reports agentic-AI adoption at **29% moving to
76% within two years** (⚠️ **small survey base, as pass 27 already flagged**); KPMG names fragmented omnichannel
data and an applied-retail-AI skills shortage as the limits, and Singapore's voluntary accountability-based
posture remains the only concrete regional instrument found. **LATAM** — Adyen's 2026 report is cited for **42%**
of Mexican consumers using AI assistants when shopping, up from **15%**; a Google Cloud/R-GA study finds **80%**
of major LATAM e-commerce platforms carrying critical technical or AI-adoption deficiencies, and **38%** of LATAM
companies have implemented GenAI with only **23%** generating measurable value.

📋 **The honest gaps.** Regional *regulation* coverage for AI in retail came back thin again in every region —
**no US federal or state instrument was identified**, APAC returned only Singapore, LATAM only passing
privacy references. **This is the second consecutive retail pass to record that same thin result, which makes it
a property of the query rather than of the world.** ⇒ **Pass 27's advice was to query national instruments by
name; I did not do that either, and repeating the generic phrase a third time will produce a third thin
answer. The next pass should name the instruments or drop the question.**

## Added 2026-12-06 (pass 29) — the repair & spare-parts obligation plane: the first plane in this KB where the retailer is the least obligated party, and the first where the adjacent engine was already built

Plane chosen by a bounded vocabulary probe of this KB **before any web search**: `right to repair` **8**
(flagged three times, never worked), `repairability` **1**, `repair index` **0**, `legal guarantee` **0**,
`spare part` **1**, `warranty` **19** (all claims-agent and licence-text matches, none a guarantee-period
engine). Against `GS1` **88**, `EPCIS` **64** and `escheat` **28** — i.e. **this KB had mentioned the plane and
never measured it.** Four candidate planes were tried and three died in the census: deposit return schemes
(`deposit return` **6** / `DRS` **6** — already worked as a dated gap inside pass 10), `digital product
passport` **6** and `textile` **14** (pass 8 and pass 22 territory), and GS1 2D-barcode migration
(`Sunrise 2027` **9**, `Digital Link` **14** — covered since pass 1). **The plane that survived was the fourth
one tried**, which is the same ratio pass 28 reported.

### 1. The duty's addressee, not the duty's existence, predicts whether anyone writes the code

Pass 28 established that a mandatory register recruits repositories only if it publishes an API (47 against
0/0/0). **This plane establishes the step before it.** Four regions impose a repair/spare-parts obligation.
**Three of them impose it on the manufacturer or importer, and those three have zero repositories between
them.** The one region whose instrument reaches a *seller* is the one with a real repository. **[measured]**

| Region | Addressee | Repositories implementing the plane |
|---|---|---|
| EMEA (Dir (EU) 2024/1799) | Manufacturer, **plus the seller** (remedy choice, +12 months) and **private-label sellers treated as manufacturers** | **1** (`afkzonagroup/fixform`, Apache-2.0) |
| North America (6 states) | Manufacturer only | **0** |
| APAC (ACL s.58, KR draft, JP none) | Manufacturer / importer | **0** |
| LATAM (CDC art. 32, Ley 21.398) | **Fabricante e importador — retailer expressly excluded** | **0** |

⇒ **Generalised: an obligation recruits code in proportion to how close its addressee is to someone who ships
software.** A register with an API recruits readers (pass 28). A duty on a seller recruits one implementation.
A duty on a manufacturer recruits none. **A consumer guarantee, which creates a liability but no artefact,
recruits none however old it is — and Australia's is older than the EU's.**

### 2. The repairer's artefact is built and the seller's arithmetic is not, four months after the deadline

National measures under Directive (EU) 2024/1799 have applied **since 2026-07-31**. Four months on:

- **The ERIF** — Art. 4 + Annex I, **optional for the repairer** — has **exactly one** implementation on earth
  (`European Repair Information Form` → `total_count` **1**). It is **Apache-2.0** (11,358 B · `cfc7749b96f6`),
  **created 2026-11-08**, **pushed 2026-12-06**, **0★**, and it is better engineered than almost anything this
  KB has tabled: 83 files / 792,663 B, 22 test files, SPDX headers throughout, and a `src/law.ts` that pins every
  rule to a CELEX identifier — including **Regulation (EEC, Euratom) 1182/71 Art. 3** for counting periods in
  days. **24 locales verified by counting `data/annex-i.json`** (97,378 B, 24 entries), not by trusting a README.
- **The seller's +12-month extension of the legal-guarantee liability period** has **zero** implementations —
  including **inside that repository**, where `grep` over `src/` returns only a `BodyTooLarge extends Error`
  and a month-range check. `warranty period calculator` → **0**, in every language probed. **[measured]**

⇒ ★★★ **This is the eighth consecutive plane where the engine the client owes is the missing one — and the
first where the adjacent engine is already built and permissive.** Every prior plane's answer was "nothing
exists, build it". Here the answer is **"the hard part exists under Apache-2.0 and the missing part is a date
calculation"**, which changes the shape of the engagement from a project to a join.

### 3. Three new counting traps, and one of them explains three earlier passes' mis-filing

**[measured, all 2026-12-06]**

- `repairability` → **48,626**. Top 8 by stars: PaddleGAN (image repair), `json_repair`, `go-fastdfs`,
  `jsonrepair`, `DBRepair`, `UVtools`, `mtkclient`. **0 of 8 concern product repair. Contamination ≈ 48,000 : 1.**
- `repairability score` → **297**. Top results are **LLM agent self-repair skills** (`adlc-team-skills` 147★
  with a `team-repair` skill; `singularity-claude` 29★, "skills that score, repair and harden themselves").
  **The plane's own phrase has been captured by agent tooling** — the same species of trap as pass 12's
  "accessibility means something else entirely in agent tooling", and the second time this KB has caught it.
- `right to repair` → **275**, top result **`CyberSys/CreamInstaller` 588★ GPL-3.0, a Steam DLC unlocker.**

🔴 **And the dated re-measurement.** Pass 10 recorded **272** on that last query with "top results are
automotive"; pass 12 repeated it. **Today: 275, with a game-DRM tool on top.** Over a month that included the
directive going live, the corpus gained **three repositories and lost signal.** ⇒ **The first time this KB has
re-measured one of its own flagged gaps on the identical query and found the noise worse than at flagging.**
**A flagged gap is not a bookmark; it decays.**

### 4. The repair commons grants nothing, and asserts share-alike in prose

Four Open Repair Alliance / Restart Project repositories — `openrepair/datastandard`,
`TheRestartProject/OpenRepairDataStandard`, `openrepair/data`, `openrepair/tools` — were probed at **14
filenames × 2 branches each**. **112 probes, 112 × HTTP 404, zero licence files. [measured]** The dataset's
only grant is **`README.md` line 21 declaring CC BY-SA 4.0** over what the Alliance reports as **305,649
powered items**.

⇒ **A share-alike *claim* with no share-alike *instrument* is worse than clean copyleft.** With GPL you know
the price; here there is **nothing to comply with and nothing to rely on**, and a derived dataset or model
inherits an assertion nobody filed. This is a new form of the licence defect: not a missing file, not a
manifest declaration contradicting a file, but **a copyleft claim made only in prose by the party that could
have granted it.** Treat the corpus as unlicensed and **ask the Alliance** — a procurement step, not a download.

### 5. One country on earth makes the retailer display a repairability number, and it has no schema

France's *indice de durabilité* must appear **on the shelf in immediate proximity to the product and its
price**, and **online at least as visible as the price** — structurally identical to pass 28's energy label. But:
it **replaced** the *indice de réparabilité* and **the replacement has no published schema** (`indice de
durabilite` → **2**, neither relevant; invented control `etalab/indice-de-durabilite` → **dead**), while the
**superseded** index's schema still exists and is usable (`etalab/schema-indice-reparabilite`, **Licence Ouverte
2.0**, 7,520 B · `6fa876f0d97f`, **API reported `NOASSERTION`**, stale since 2024-10-11). Scope splits the
retailer's problem in two: TVs and washing machines on the new index, **laptops and dishwashers still on the
old**, **smartphones excluded**, four more families during 2026. ⚠️ **Commencement dates conflict across
secondary sources (2025-01-08 / 2025-04-08 vs "January 2026") and Légifrance was not read.**

### 6. 🔴 Correction to pass 28 — in the EU, `energy_efficiency_class` is the *legacy* channel

Found while checking whether any ad feed asks for a repairability attribute. Google's **2025 Merchant Center
specification update** states that **`energy_efficiency_class` is being replaced in EU countries by the general
`certification` attribute**, and that the energy-efficiency-class attributes **remain available only for
products targeting Norway, Switzerland and the United Kingdom**. Pass 28 correctly identified the ad feed as
the reason a retail platform has an energy-label field at all; **what it did not record is that in the EU that
field is now superseded.** ⇒ The live EU channel is **generic**, which means **the pipe that could carry a
durability index already exists and is empty** — a sharper finding than an absent field.

### 7. The open platform layer is not at zero on this plane, and that is unusual

`addons/repair/__manifest__.py` was read from the Odoo repository on three branches: **17.0 (1,507 B), 18.0
(1,648 B), master (1,639 B)**, each `'name': 'Repairs'` and each **`'license': 'LGPL-3'`** — i.e. **Community
edition. [measured]** For five consecutive planes this KB has recorded the open platform layer at an exact zero.
**Here it is not.** But Odoo models the repair *job*, and the directive regulates the guarantee *period*: ⇒
**the deliverable is the join between an existing repair order and an existing warranty date, driven by a
remedy-election event that neither end emits.** The LGPL-3.0 isolation rules from Pattern 11 apply unchanged.

Meanwhile the *workshop* commons is student-shaped: `repair shop management` → **733**, and the top 8 by stars
are **85★ NONE, 38★ NONE, 35★ MIT, 21★ NONE, 20★ Apache-2.0 (pushed 2021), 19★ NONE, 15★ GPL-2.0 (pushed 2016),
15★ NONE** — **5 of 8 unlicensed, the top result unlicensed, all 8 workshop CRUD and mostly automotive. [measured]**

### 8. The commons sits on the repairer's side of the counter — and this is the second time

Pass 11 found that on the labour-obligation plane "the open code is on the workers' side". **This plane repeats
it with a different counter:** the artefacts that exist serve **the repairer** (the ERIF form) and **the
community** (the ORDS data), and the retailer's side is empty. ⇒ **Two independent planes now support the same
generalisation: open source accumulates where the obligation's *beneficiary* writes code, not where its
*subject* does.** A retailer is almost always the subject. **That is precisely why a studio has something to
sell here** — and it is a better explanation of this KB's recurring "the engine the client owes is missing"
result than "vendors got there first".

### 9. Regional AI-retail adoption, this pass

NA: generative AI most-used, **agentic still early**, **marketing 70%** of respondents (Business Research
Group); market share irreconcilable at **39.4% / $5.90bn (2026)** vs Mordor's **66.83% (2025)**; Amazon Ads +
Walmart Connect **89.5% of incremental** retail-media spend. EMEA: McKinsey **€240–320bn** over five years;
**24%** using AI for autonomous decisions (TCS); EU AI Act provisions reported enforcing **2026-08-02**. APAC:
**two-thirds of new global retail sales** over five years and **~29% → 76%** agentic adoption in two years
(Deloitte); *"the technology is ready, but organizations are not"* (Bain). LATAM: **42%** of Mexican shoppers
using AI assistants, up from **15%** (Adyen); **38% implemented / 23% producing value**; **80% of major LATAM
e-commerce platforms with critical technical deficiencies** (Google Cloud / R/GA). ⚠️ **All secondary, mostly
vendor and consultancy, and the NA share pair is a definition problem — do not average it.**

## Added 2026-12-07 (pass 30) — the recurring-commerce cancellation & auto-renewal plane: the only duty in this KB that descended two levels of government, and the first whose open-source commons is entirely adversarial

### 1. A federal duty was created, judicially destroyed, and then re-appeared one level down — twice

Every regulatory plane in this KB so far has had a duty that was *created* by a legislature or regulator and
then either applied or didn't. **This one is the first that went backwards and then sideways.**

- The FTC's **Negative Option Rule** (the "click-to-cancel" rule) was **vacated in its entirety by the Eighth
  Circuit on 2025-07-08** — on procedural grounds, for skipping the preliminary regulatory analysis that
  § 22 of the FTC Act requires above a $100m annual economic impact. **The court did not reach the merits, and
  it vacated the whole rule despite its severability clause.**
- What the federal floor reverted to, **measured from the one typed catalogue of this law rather than inferred**:
  the catalogue's `US-FED` jurisdiction holds **7 requirements, and not one of them is the vacated rule.** They
  are **ROSCA, 15 U.S.C. § 8403(1)–(3), effective 2010-12-29**, and **EFTA / Regulation E,
  12 C.F.R. § 1005.10(b),(d), effective 1980-05-10**.
- ⇒ ***!!! **THE FEDERAL FLOOR OF THIS PLANE DID NOT MOVE BY A YEAR. IT REVERTED BY FIFTEEN YEARS AND BY
  FORTY-FIVE. AND THE 1980 INSTRUMENT IS A *PAYMENTS* RULE — REGULATION E'S PREAUTHORISED-TRANSFER NOTICE
  DOING DUTY AS A SUBSCRIPTION NOTICE. THIS PLANE IS WELDED TO THE PAYMENT-ACCEPTANCE PLANE OF PASS 20, AND
  NOBODY DESIGNED IT THAT WAY.*** !!!***
- Then the duty descended again — **to a city**. New York City's DCWP adopted a **Click-to-Cancel rule on
  2026-07-10, effective 2026-10-01**, described by the city as the **first municipal rule of its kind in the
  United States** (announced by Mayor Mamdani and Commissioner Levine). **Penalties start at $525, are uncapped
  per violation up to $3,500**, and DCWP may order **restitution of everything charged after the consumer's
  first cancellation attempt**.

⇒ **Two levels of descent — federal → 30 state-level jurisdictions → municipal — inside 16 months.** No other
plane in this KB has that shape. The practical consequence for a studio: **there is no national answer to give
a client, and from 2026-10-01 there is not even a state-level one.**

### 2. ROSCA has no private right of action, and the penalties are the largest on any plane in this KB

Read from the catalogue's `exposure` object for the federal jurisdiction: **`private_right_of_action:
"ag_only"`** — enforcement is the FTC and state attorneys general only. Remedies: **civil penalties up to
**$53,088 per violation, counted per consumer**, plus consumer redress — with the catalogue naming
**Amazon at $2.5bn** and **Adobe at $150m** as the worked examples. ⇒ **Per-consumer counting is what makes
this plane's exposure unbounded: a defect in one checkout template multiplies by the subscriber base.** That is
a different risk shape from every per-incident plane in this KB, and it is the argument that funds the work.

### 3. The plane's name is wrong, and the count says so

215 requirements by stage: **signup 74 · reminder 66 · cancellation 57 · confirmation 17 · config 1.**
**Sign-up disclosure and consent is the largest single stage of this law, and cancellation is third.** ⇒ **A
team that scopes "click to cancel" has scoped 57 of 215 requirements and will be surprised by 74 more at the
point of enrolment.** Name the workstream *auto-renewal lifecycle*, not *click to cancel*.

### 4. The engineering core is an anchor resolver, and nothing in open source implements one

**60 of the 66 reminder requirements carry an explicit day window, and they resolve to 23 distinct
(min, max, anchor) triples across 5 anchor events.** The distribution, measured:

| min–max days | anchor | rows |
|---|---|---|
| 30–60 before | `cancellation_deadline` | 11 |
| 15–45 before | `renewal` | 5 |
| 7–30 before | `price_change` | 4 |
| 3–21 before | `trial_end` | 3 |
| 0 (immediate) | `price_change` | 13 |
| 15–45 / 3–21 / 5–30 before | `cancellation_deadline` | 2 each |
| 30–60 before | `renewal` | 2 |

⇒ ***!!! **THE HARD PART IS NOT SENDING AN E-MAIL. IT IS THAT `cancellation_deadline`, `renewal`, `trial_end`,
`price_change` AND `charge` ARE FIVE DIFFERENT DATES, AND A BILLING SYSTEM STORES ONE OF THEM. THE DELIVERABLE
ON THIS PLANE IS AN ANCHOR RESOLVER — A FUNCTION FROM (subscription, jurisdiction) TO FIVE DATES — AND THEN A
SCHEDULER OVER 23 WINDOWS. THAT IS A WEEK OF WORK AND IT DOES NOT EXIST ANYWHERE IN THE COMMONS.*** !!!***

### 5. Two jurisdictions impose opposite rules on the same screen element, and that settles the design

- **Colorado** (SB 25-145): a retention offer on the cancellation page is **permitted — but only if a prominent
  button that cancels immediately sits on the same page.**
- **Germany** (§ 312k BGB, as read by the Bundesgerichtshof in **I ZR 200/25, reported 2026-07-16**): the
  confirmation page may contain **only the cancellation form and the confirm button**. Pause offers, discounts
  and alternatives on that page **violate** § 312k.

⇒ ★★★ **The constraint is asymmetric, and that makes the decision trivial: a page built to the German rule is
lawful in Colorado, and a page built to the Colorado rule is unlawful in Germany. Build the German page once
and ship it everywhere.** This is the first time this KB has been able to reduce a four-region design question
to a single dominant jurisdiction, and it is worth more than any amount of per-market tailoring.

### 6. The commons is tooled for the wrong side of this plane

`"retention offer"` on GitHub returns churn-prediction and **uplift-modelling** pipelines — the machine-learning
sense. **There are open-source tools to decide which cancelling customer to make an offer to, and none to
determine whether making that offer on that page is legal.** ⇒ Combined with trend 5: **the open-source
retention toolchain, applied on the confirmation page, is a § 312k violation generator.**

### 7. All nine on-plane repositories post-date the rule's death, and the newest names a city

Creation dates: **2025-09-24, 2026-05-13, 2026-05-19, 2026-06-27, 2026-09-13, 2026-11-01 ×3, 2026-11-25** —
**9 of 9 after the 2025-07-08 vacatur, and 4 in the last five weeks.** The newest repository's description names
**NYC's October 2026 rule** and **Colorado's B2B extension**. ⇒ **Open-source supply on this plane tracks
sub-national rulemaking with a lag of weeks. That is a sharper signal than any market forecast in this file,
and it is free to re-measure: watch `checkbox-site/*` and the creation dates of new ARL scanners.**

### 8. Colorado extended the duty to businesses, which breaks the "consumer-only" assumption

SB 25-145's February 2026 change redefines the protected party from a consumer to **"a person" purchasing
subscription services for any purpose — bringing B2B subscriptions in scope** (cancellation provisions from
**2025-08-06**, broadened coverage from **2026-02-16**; one-step online cancellation for online sign-ups;
price-increase notice 5–30 days; violation = deceptive trade practice under the Colorado CPA; the 2021 statute's
reminder window of 25–40 days before renewal for terms of 12 months or more survives). ⚠️ **Sources differ on
which provisions landed on which of those two dates — phased rollout is the best-supported reading, and the
enacted text was not read this pass.** ⇒ **Every B2B SaaS and wholesale-subscription engagement in this KB's
scope just acquired a consumer-protection surface. The catalogue's `applies_when.consumer_only` flag is the
field that encodes it.**

### 9. Regional AI-retail adoption, this pass

New figures, all secondary and all vendor or consultancy sourced: **McKinsey** puts scaled end-to-end AI in
European retail at **€240–320bn** of value over five years; **Deloitte** has APAC driving **~two-thirds of new
global retail sales** over five years with agentic AI adoption at **~29% today → 76% within two years**; a
**TCS** study finds only **24%** using AI for autonomous decision-making; **Gartner** projects **40% of
enterprise applications** carrying task-specific agents by end-2026; **Retail Insider** projects AI platforms
driving **$20.9bn** of retail spending in 2026, ~4× 2025. LATAM figures are unchanged from pass 29 (Adyen:
**42%** of Mexican shoppers using AI assistants, up from 15%; **38%** of LATAM companies with GenAI implemented
and **23%** generating measurable value; Google Cloud / R/GA: **80%** of major LATAM e-commerce platforms with
critical technical deficiencies).

🔴 **AND THE FIFTH CONSECUTIVE NULL RESULT ON THE SAME QUESTION.** The mandated regional queries returned **no
North American and no LATAM AI-retail regulatory instrument** again. **Five passes, same query family, same
null.** ⇒ **This is now a property of the query, not of the world, and this KB should stop spending a search on
it.** The regulation that actually binds retail AI in those regions is reached through consumer-protection and
payments law — **which is precisely what this plane is** — not through anything named "AI".

## Added 2026-12-08 (pass 31) — the total-price & mandatory-fee disclosure plane: the first plane in this KB where the duty is discharged by printing a number, and the first where one cart is lawfully four different numbers

### 1. One cart, nine jurisdictions, four lawful totals, three incompatible transforms — and this was executed, not reasoned

This pass wrote a renderer, ran it, and reports the output rather than an argument (`Pattern 124`;
code at the path named in `compose/patterns.md`). A single eight-line cart — items 2000, service fee 150,
handling 80, mandatory delivery 300, a **variable** surge fee 100–250, tax 400, an avoidable card fee 60, an
optional gift wrap 120 — renders as:

| Jurisdiction | Instrument | Transform | Lawful headline | Why it differs |
|---|---|---|---|---|
| **US federal** | 16 CFR 464 | AGGREGATE | **2230** | tax and shipping out — **and the rule reaches only live-event tickets and short-term lodging** |
| **California** | Civ. Code 1770(a)(29) (SB 478) | AGGREGATE | **2230** | tax out, reasonable shipping may be out |
| **Australia** | Unfair Trading Practices Act 2026 | **ADJACENT** | **2400** | GST-inclusive base price, mandatory charges shown *beside* it rather than summed into it |
| **Massachusetts** | 940 CMR 38.00 | AGGREGATE + **`max()`** | **2780** | Total Price = the **maximum** the consumer must pay ⇒ the surge fee enters at **250, not 100** |
| **UK · Germany/EU · India · Mexico · Brazil** | DMCC s.230 + CMA209 · PAngV + PID 98/6/EC · CCPA 2023 Annex 1 cl.2 · LFPC art. 7 Bis · Portaria 61/2026 | AGGREGATE (Brazil: **DECOMPOSE**) | **3030** | tax is **inside** the displayed total |

⇒ ★★★ **The widest gap is US-CA/US-FED 2230 against UK/DE/IN/MX/BR 3030 — a delta of 800 on a 2000 basket,
40%.** Not a formatting difference. **A different number.**

### 2. The world splits five-to-three on tax, and the United States is on the minority side

The single largest driver of the spread is not fees at all. **The UK, Germany/EU, India, Mexico and Brazil
require the consumer-facing total to include VAT/GST/IVA. Every US instrument measured — federal, California,
Massachusetts, Colorado, Oregon, Connecticut — carves government charges out.** 🔴 **I had this wrong in my
first draft of the rule table and a German-language source corrected it** (PAngV: the *Gesamtpreis* must
include VAT **and all other price components**; a net price with a *"zzgl. MwSt."* note is insufficient).
⇒ **The lesson is the one media pass 80 recorded in a different industry: a reading built only from
English-language sources got the base case wrong.** My first run produced five distinct numbers; the corrected
run produces four, and the correction moved the UK by 400.

### 3. Massachusetts uses a different operator, not a different field — and it is the only one that does

940 CMR 38.00 defines Total Price as **the maximum price a consumer must pay**. Every other aggregate
jurisdiction is satisfied by summing the charges as configured. ⇒ **For any charge expressed as a range —
surge, fuel, seasonal delivery, weight-banded handling — Massachusetts requires `max()` where the others take
the value.** In the executed cart this single operator moves the number **+250 over the UK and +550 over
California.** 🟢 **This is unit-testable in one line and no repository on the plane implements it.**

### 4. Two LATAM countries demand opposite renderings of the same cart, which makes the contradiction intra-regional

- **Mexico, LFPC art. 7 Bis: AGGREGATE.** The displayed price must be the *monto total a pagar*, including
  taxes, commissions, interest and insurance. PROFECO's position is that a card surcharge is not permitted at
  all, and in **September 2026 it opened a verification of Ticketmaster and other ticket sellers** over
  unannounced charges. Art. 127 fines for 2026 run **MXN 760.89 to 2,434,847.42** (DOF update).
- **Brazil, Senacon Portaria 61/2026: DECOMPOSE.** Published **2026-03-24**, 30-day adequação ended
  **2026-04-23**, enforcement from **2026-04-24**. Intermediation platforms must publish, per transaction, the
  **total paid, the platform's share, the courier's share and the establishment's share.**

⇒ 🔴 **An aggregate-only display is compliant in Mexico and non-compliant in Brazil. A decomposed display is
required in Brazil and insufficient as a headline everywhere else.** The union is **not** a stricter version
of one rule — **it is two renderings of the same cart, and a LATAM engagement spanning both countries needs
both.** 🔵 **Brazil is scope-limited to transport/delivery intermediation, so the collision bites quick-commerce
and delivery marketplaces first — which is exactly where LATAM retail growth is.**

### 5. Australia invented a third transform and nobody noticed

The Unfair Trading Practices Act 2026 requires mandatory transaction-based charges to be disclosed **at the
same time as, and close to, the base price, legibly, prominently and unambiguously** — which is **not** a
requirement to sum them into one figure. Payment surcharges and supplier-borne taxes are out of scope.
⇒ **Adjacency is a distinct obligation from aggregation, and it is the only one of the three that is a layout
constraint rather than an arithmetic one.** 🟢 **Royal Assent reported 2026-07-06, commencement 2027-07-01 —
roughly nineteen months of runway, the longest pre-commencement window on any live plane in this KB.** 🔴 **And
Australia's carve-out for payment surcharges is the exact inverse of Mexico's rule, which prohibits the
surcharge itself.**

### 6. The US federal rule excludes retail, and a state rule covers "most businesses" — the second instance of a mechanism this KB named one pass ago

**16 CFR Part 464 defines a "covered good or service" as live-event tickets or short-term lodging. That is the
whole scope.** General retail is outside it; only FTC Act § 5 deception reaches retail goods federally.
Meanwhile the California AG describes SB 478 as covering **most businesses**, in force since **2024-07-01**.

⇒ 🔴 **Pass 30 recorded the cancellation duty descending from a vacated federal rule to states and then to a
city. This plane shows the same shape without the vacatur: the federal rule was simply written narrow, and the
binding instrument for a US national retailer is state law.** **Two independent instances one pass apart ⇒
for US retail consumer-protection duties, the default assumption should be that the operative text is a state
statute and the federal instrument is either narrower than its press coverage or absent.**

### 7. The US state patchwork on this plane is live, growing, and disagrees internally on shipping

Effective dates measured this pass: **California 2024-07-01** · **Massachusetts** finalised 2025-03-03,
applying **2025-09-02** · **Colorado 2026-01-01** · **Oregon 2026-01-01** · **Connecticut 2026-07-01** ·
**Minnesota and Virginia** reported in force (dates not established). **New York S 363 pending.** NCSL
maintains a 2026 junk-fees legislation tracker. **Government taxes are excluded almost everywhere; shipping is
the variable — most states exclude it, and Illinois' wording is read by one commentator as requiring it.**
⚠️ **Dates above are from law-firm and NCSL secondary summaries; see gap 14.**

### 8. India is the only jurisdiction that has both a horizontal ban and published penalties against named retailers

The CCPA's **Guidelines for Prevention and Regulation of Dark Patterns, 2023** (notified **2023-11-30** under
**s.18 of the Consumer Protection Act, 2019**) list **13 prohibited patterns**, with **drip pricing at
Annexure 1, Clause 2** and basket sneaking at Clause 3. A **June 2025 advisory** gave platforms three months to
self-audit and self-declare. The **E-Commerce Rules amendment of September 2026** adds an **annual self-audit
and a prominently displayed certificate of compliance**, and sets the reference "prior price" for a discount as
**the lowest price of the preceding 30 days**.

⇒ 🥇 **Enforcement is real and named. An August 2026 Ministry of Consumer Affairs disclosure to the Rajya Sabha
records the CCPA penalising nine platforms roughly ₹20 lakh in total for drip pricing, basket sneaking and
confirm shaming — including a ₹7 lakh penalty on Zepto Marketplace, plus BookMyShow and IndiGo.** 🟢 **And the
annual certificate is the only *generatable artefact* on this entire plane** — everywhere else the duty is
satisfied by a number on a page and leaves nothing behind. **That makes India the one jurisdiction where this
plane has a deliverable, not just a rendering** (`Pattern 128`). ⚠️ Sources disagree on whether the self-audit
runs from **2027-01-01** or the 2025 advisory period closes **2026-12-31**, and cite different rule numbers
(4(9) vs 4(15)).

### 9. The EU would make the ban horizontal, and the proposal is 27 days old

The **Digital Fairness Act** was tabled by the Commission on **2026-11-11** as **COM(2026) 1100 final**. It
would **replace the Unfair Commercial Practices Directive with a directly applicable Regulation**, amend the
Consumer Rights Directive, give the Commission direct enforcement powers under the CPC Regulation, put a
standalone dark-patterns ban in **Article 10(1)** with an extendable blacklist in **Annex I**, and **prohibit a
first displayed price that omits foreseeable, unavoidable charges**. Personalised pricing is **not** banned
generally — only profiling-based pricing aimed at consumers the trader knows with reasonable certainty to be
minors or otherwise vulnerable.

⇒ **It is a proposal, not law, and Parliament and Council will move the article numbers.** 🔵 **But its
direction is the opposite of the US federal choice: horizontal across all commerce rather than confined to two
verticals.** ⚠️ **Not citable as enacted, and the article numbers above come from law-firm commentary, not the
text — the Commission's own PDF host does not resolve in this session (gap 14).**

### 10. The commons is adversarial again — second consecutive plane, disjoint authors

**Nine repositories carry real work. Eight detect violations from outside the merchant; the ninth is a paid
SaaS assessment funnel. Zero render a lawful price.** Four of the nine were created in the **13 days** before
this pass (2026-11-25, 11-27, 12-01 and **2026-12-08, the day of the pass itself**). **All nine are 0★.**
**Five of the nine have no licence file**, including the three largest (6.5 MB, 3.2 MB, 1.5 MB). ⇒ **Globant
may build on 1.4 MB of the 14.0 MB measured — 10%** — and the usable tenth is the shallow tenth. **Fifth
consecutive confirmation in this KB that the deep work is unlicensed and the glue is MIT.**

### 11. The plane's own English keyword belongs to other industries — second consecutive pass with that result

`"all-in pricing"` as a **phrase** returns **24 repositories**; the same words as an **AND query** return
**1020** — a **42× inflation**, so the unquoted search is almost pure noise. And the 24 real ones are not
retail: **"all-in price" is a bond-market term** (clean price plus accrued interest —
`sihlangu-mthembu/rsa-bond-calculator`) **and an energy-tariff term** (spot + grid tariff + taxes + VAT —
`x2q/evcc-elpriser`, `mateokadiu/wattslot`, `Sikerdebaard/energyzero-all-in-gasprice`,
`x2q/node-red-contrib-elpriser`). **Not one of the 24 is a merchant-side retail compliance tool**, and the
tail of the result set is travel/ticket shopping aids and one spam repository. ⇒ **Pass 30 found the
cancellation plane's keyword (`auto-renewal`) owned by domain and TLS renewal. Pass 31 finds this plane's
keyword owned by fixed income and electricity. The naming collision is not bad luck — statutory terms of art
are short, generic noun phrases, and short generic noun phrases are already taken.**

### 12. `junk fees` finds landlord-tenant law, not retail

`"junk fees"` returns **11 repositories** and the on-plane fraction is low: the set is dominated by **lease and
rental analysers** (`LeaseBuddy_TidalHack`, `ShaunJee/ClauseClear`, `my788525/us-tenant-statutes-2026`),
**bill auditors** (`BillSense-`, a telecom retention negotiator) and **car-dealer** pages. ⇒ **The term's
centre of gravity in open source is housing and utilities, which matches where US enforcement actually went —
the FTC prioritised hidden fees in rental housing in 2026.** 🔵 **For retail specifically, the productive query
is `drip pricing` (11 repos, high on-plane fraction), not `junk fees`.**

### 13. `CCPA` is a homonym that will cost the next pass a day

**In this plane's corpus `CCPA` means India's Central Consumer Protection Authority**, not the California
Consumer Privacy Act. `Kaustav23/quick-commerce-drip-pricing-tracker` carries **120 occurrences** of it and
every one checked refers to the Indian authority and its 2023 Guidelines. ⇒ **A search or grep for `CCPA` on a
retail-compliance corpus returns two unrelated bodies of law in two jurisdictions.** Same class of trap as the
`CONAR` collision media pass 80 recorded across Brazil, Chile and Mexico. **Disambiguate before counting.**

### 14. Regional AI-retail adoption, this pass

**North America:** BCG holds that retailers must change operating models to keep pace; a Business Research
Group survey finds adoption surging while retailers may overestimate impact, with **agentic AI still early**.
Market size estimates remain irreconcilable — **39.4% regional share at USD 5.90 B for 2026** against
**USD 6.43 B for 2026** from another firm; eMarketer projects **AI platforms at 1.5% of US retail e-commerce
sales in 2026**. **EMEA:** McKinsey puts end-to-end AI transformation at **EUR 240–320 B** of value across
European retail over five years; a TCS study finds only **24%** using AI for autonomous decision-making
(global, not EMEA-specific); the **EU AI Act's Article 50 transparency provisions** are the live instrument.
**APAC:** Deloitte reports **~29% adopting agentic AI today, expected to reach 76% within two years**; KPMG
finds **38% of APAC consumers already use AI to shop** and **59% open to buying through AI**; Singapore
emphasises **voluntary, accountability-based AI governance** over prescriptive rules. **LATAM:** Adyen's Retail
Report 2026 has **42% of Mexican consumers using AI assistants when shopping, up from 15%** a year earlier;
**38% of Latin American companies have implemented GenAI and only 23% generate measurable economic value**;
a Google Cloud / R/GA study finds **80% of major LATAM e-commerce platforms with critical technical and AI
deficiencies**.

🟢 **Honouring pass 30's retirement: I did not spend a search on "regional AI-retail regulatory instrument" for
NA or LATAM.** The regional sweep for both regions returned, once again, **no AI-specific retail instrument** —
and the rules that actually bind retail AI in those regions arrived through **consumer-protection law**, which
is precisely what this plane measures. **The retirement was correct and this pass is a third data point for
it.**

## Added 2026-12-09 (pass 32) — the product data-carrier & digital product passport plane: the first plane in this KB whose binding text names the open-source property as a requirement, and the first where this fleet read the law instead of a blog about the law

### 1. The fleet's longest-standing gap was never "the law is unreachable" — it was "the law is unreachable AT ITS OWN DOMAIN"

**Seven-plus consecutive fleet passes across four industries have opened with the same confession: no primary
normative text was opened.** Pass 31 diagnosed the cause as a network policy and declared the texts
*"unreachable by any tool in this session."* **This pass tested that claim on a second, independent egress and
then falsified the conclusion.**

| Probe | Result |
|---|---|
| `eur-lex.europa.eu`, `commission.europa.eu`, `ec.europa.eu`, `environment.ec.europa.eu`, `gov.uk` via local DNS | **5 of 5 `getaddrinfo` failure** |
| `eur-lex.europa.eu` via `WebFetch` (a different egress) | **`getaddrinfo ENOTFOUND`**, with the tool itself naming the cause: the host is *"outside the session's allowed network domains"* |
| `raw.githubusercontent.com` (positive control) | **resolves, HTTP 301** |
| **`github.com/lexifina/european-union-law`** | 🟢 **235 EU acts, ONE FILE PER ARTICLE, 96 articles of the Batteries Regulation and 80 of ESPR** |

⇒ ***!!! **THE BLOCK IS A DOMAIN ALLOW-LIST, NOT A CAPABILITY LIMIT, AND LAW IS REDISTRIBUTABLE. A MIRROR ON AN
ALLOW-LISTED DOMAIN CLOSES A GAP FOUR INDUSTRIES HAVE BEEN DECLARING FOR TEN DAYS. Its `REPRODUCE.md` names the
source as the Publications Office's CELLAR repository, retrieved 2026-11-03, under Commission Decision
2011/833/EU on the reuse of Commission documents — the EU's own reuse instrument.*** !!! ⚠️ **AND THE HONEST
CAVEAT, WHICH MUST TRAVEL WITH EVERY QUOTE: it is a MIRROR, it has 0 STARS AND 0 FORKS, and because eur-lex is
blocked NOTHING WAS CROSS-CHECKED AGAINST THE OFFICIAL JOURNAL. This is near-primary, not primary.** 📌 **For
the next eleven passes: the move is not "try another route to the regulator", which pass 31 proved cannot work.
It is "find the act mirrored on a domain you can reach", and GitHub is reachable in every session of this
fleet.**

### 2. The duty is 71 days out and every vendor source understates its scope

**Article 13(6), read from the text:** *"From 18 February 2027, **all batteries** shall be marked with a QR
code as described in Part C of Annex VI."* The QR must reach: **(a)** for LMT, industrial >2 kWh and EV
batteries, **the battery passport** under Art 77; **(b) for OTHER batteries**, the Art 13(1)–(5) label
information, **the declaration of conformity (Art 18)**, **the Art 52(3) report**, and **waste-management
information (Art 74(1)(a)–(f))**; **(c)** for SLI batteries, recovered cobalt / lead / lithium / nickel
amounts.

⇒ ★★★ **TWO COMPLIANCE VENDORS PUBLISHED CONTRADICTORY SCOPES AND THE TEXT SETTLES IT: THE PASSPORT IS NARROW
AND THE CARRIER IS UNIVERSAL.** The vendor reading that batteries ≤2 kWh "do not need a passport" is **true and
misleading** — they need a QR code and four document classes behind it. 🔵 **That is exactly what makes this a
RETAIL plane and not an automotive one: the AA cells on a supermarket shelf are in scope, and a grocer selling
own-brand batteries is the economic operator placing them on the market.** 🔴 **Art 13(7) removes the obvious
escape: where the battery is too small to print on, the QR *"shall be affixed to the packaging and to the
documents accompanying the battery"* — the duty moves onto private-label artwork rather than disappearing.**

### 3. The binding text mandates the open-source property by name — a first in 32 passes

**Article 77(5):** information *"shall be based on open standards and be in an interoperable format,
transferable through an open interoperable data exchange network **without vendor lock-in**, machine-readable,
structured and searchable."* ⇒ ***!!! **THIS KB HAS SPENT THIRTY-ONE PASSES ARGUING THE OPEN-SOURCE CASE ON
COST, CONTROL AND SPEED. HERE THE REGULATION ARGUES IT ON LEGALITY. "No vendor lock-in" is not a procurement
preference in this instrument; it is a characteristic the data is REQUIRED to have.*** !!! 🟢 **It is the single
most quotable sentence this KB has found for an open-source proposal in any industry.** ⚠️ **It constrains the
DATA and the EXCHANGE NETWORK, not the tooling — a proprietary tool emitting conformant, portable data is not
excluded by its words. Do not overclaim it as "the EU requires open-source software".**

### 4. A vendor claim corrected against the text, and the correction changes the build

A widely-republished vendor page states the carrier must be *"a QR code compliant with ISO/IEC 18004"*.
**Article 77(3) says:** *"The QR code and the unique identifier shall comply with the ISO/IEC standards
15459-1:2014, 15459-2:2015, 15459-3:2014, 15459-4:2014, 15459-5:2014 and 15459-6:2014 or their equivalent."*
**Six parts of the UNIQUE-IDENTIFIER family; 18004 appears nowhere in Art 77.** 🔵 **Where 18004 IS binding is
California — 13 CCR § 1962.6 requires the digital identifier to follow ISO 18004:2015.** ⇒ 📌 **THE TWO
JURISDICTIONS STANDARDISE DIFFERENT LAYERS OF THE SAME STICKER: CALIFORNIA THE SYMBOLOGY, THE EU THE
IDENTIFIER. Not a conflict — a NON-OVERLAP, which is worse for a delivery team, because an implementer who
codes to 18004 has built the barcode and not the identifier, and passes in Sacramento while failing in
Brussels.** ⚠️ **Annex VI Part C is NOT in the mirror, so this pass can say what Art 77(3) requires and CANNOT
say 18004 is absent from the Regulation as a whole (`G32-3`).**

### 5. The passport has a LIFECYCLE with a terminal state, and no open artefact models one

Four provisions, read together, describe a state machine rather than a record:

- **Art 77(1)** — the passport exists from the moment the battery is *placed on the market or put into service*.
- **Art 77(7)** — on re-use, repurposing or remanufacturing, responsibility **TRANSFERS** to the operator who
  places it on the market, and *"such battery shall have a new battery passport **linked to** the battery
  passport or passports of the original battery or batteries"* ⇒ **a passport GRAPH, and the plural is in the
  text: several originals can feed one successor.**
- **Art 77(7) second subparagraph** — when it becomes waste, responsibility transfers to the producer, the
  producer-responsibility organisation, or the selected waste operator.
- **Art 77(8)** — *"A battery passport **shall cease to exist** after the battery has been recycled."*

⇒ ★★★ **A CREATE → TRANSFER → LINK → EXTINGUISH lifecycle, with custody moving between legal persons at each
hop. Media pass 93 found that no open catalogue models a rating lifecycle AT ALL and called it a gap; here the
LAW MANDATES the lifecycle, which turns the same gap into a specification.** 🔴 **Nothing measured on this plane
models it: the archived Tractus-X flagship, the unlicensed BatteryPass data model and the AGPL `open-dpp`
platform are all record-shaped. `Pattern 133` is written as the cheapest test of that claim.**

### 6. Three access tiers in one artefact — and no platform on the plane has the ACL

**Art 77(2)** splits the passport three ways: **(a)** public; **(b)** notified bodies, market surveillance
authorities and the Commission; **(c)** anyone with a *legitimate interest*, whose identity the Commission was
to specify by implementing act **by 18 August 2026**. The Art 77(2)(c) purposes are enumerated: dismantling and
detailed composition for repairers, remanufacturers, second-life operators and recyclers; and, for individual
batteries, making the battery available to **independent energy aggregators or energy market participants**.
⇒ 🔴 **A per-attribute, three-audience ACL over product data. Odoo, Bagisto, Saleor, Spree, Medusa and Pimcore
have role models over USERS AND OBJECTS, none has one over PRODUCT ATTRIBUTES BY AUDIENCE. That is the single
missing platform field on this plane** — the same shape as the repairability index pass 29 could not find.
⚠️ **Whether the 18 Aug 2026 implementing act was adopted was NOT established (`G32-4`).**

### 7. The registry exists, it is dated in the text, and its receipt is explicitly not proof of compliance

**ESPR Art 13(1):** *"By 19 July 2026, the Commission shall set up a digital registry … which stores in a
secure manner at least the unique identifiers"*, and it *"shall store the unique identifiers for batteries as
referred to in Article 77(3) of Regulation (EU) 2023/1542."* **Art 77(10)** closes the loop from the other
side: the operator *"shall upload the unique identifier in the registry referred to in Article 13(1) of
Regulation (EU) 2024/1781."* 🟢 **This settles a secondary-source disagreement over 19 vs 20 July 2026: the
TEXT says 19 July 2026.** 🥇 **And ESPR Art 13(5) contains the sentence every integrator should read twice: on
upload the registry returns a unique registration identifier, and *"that communication by the registry shall
not be deemed to be proof of compliance with this Regulation or other Union law."*** ⇒ 📌 **THE RECEIPT IS NOT
A CERTIFICATE. A client who believes "we are registered" means "we are compliant" has bought the wrong thing,
and saying so is a differentiator rather than a caveat.**

### 8. The regional hierarchy is EMEA > APAC > North America > LATAM — and LATAM's zero is the most exposed position on the plane

| Region | Hardest instrument found | Status |
|---|---|---|
| **EMEA** | Reg. (EU) 2023/1542 Art 13(6) + Art 77 | 🔴 **BINDING, DATED, 71 DAYS OUT.** ESPR registry due 19 Jul 2026 |
| **APAC** | China's Interim Measures on recycling and comprehensive utilisation of waste NEV power batteries | 🔴 **In force 1 April 2026**, mandating full lifecycle traceability and **unique digital identities** per battery |
| **North America** | California 13 CCR § 1962.6; SB 615 | ⚠️ **One state, model-year scoped.** SB 615 reportedly approved 20 Sep 2026 with labels due **1 Jul 2028** and CARB rules by **1 Jul 2031** |
| **LATAM** | ⛔ **NONE FOUND** | **No domestic DPP instrument located in Brazil, Mexico or Chile** |

⇒ ★★★ **AND THE INVERSION, WHICH IS THE OPPOSITE OF THIS KB'S USUAL ONE. On most retail planes LATAM has the
duty and lacks the software. HERE LATAM HAS NO DUTY AT ALL AND IS THE MOST EXPOSED REGION ON EARTH, BECAUSE IT
SUPPLIES THE LITHIUM. The obligation reaches a Chilean or Argentine supplier through ITS CUSTOMER'S MARKET
ACCESS, not through its own regulator — so there is no domestic deadline to organise a programme around, and
the deadline still applies.*** 🔵 **A 2026 academic study of Chilean critical-raw-material SMEs finds exactly
this: firms expected to supply EU passport data while lacking digital tools and standardised data systems. It
also cites Chile's Ley 21.719 on environmental traceability and transparency.** 📌 **This is a SUPPLIER-SIDE
readiness sale, and it is the only region where the buyer has no regulator to blame for the timing, which makes
it the hardest sale and the least contested.** ⚠️ **Sources CONFLICT sharply on South Korea and none is
official; Japan has no mandate but DENSO launched a battery-passport service in Aug 2026 and Japan–EU talks on
Ouranos ↔ Catena-X interoperability began Apr 2026; India's BIS is reported to be implementing a 21-digit QR
traceability code for batteries (`G32-5`).**

### 9. The commons is neither absent nor adversarial — it is HALVED, twice, at opposite ends

Pass 30 found a commons with *"nine ways to catch a violation and zero ways to comply"*; pass 31 found the same
shape on a different duty. **This plane breaks that run and the new shape is sharper.** Both flagship
programmes archived **exactly half of themselves**:
[eclipse-tractusx/digital-product-pass](https://github.com/eclipse-tractusx/digital-product-pass) is archived
with its README stating the deprecation *"is only valid for the code"* and the EcoPass KIT standard remaining
valid; [uncefact/spec-untp](https://github.com/uncefact/spec-untp) is archived while
[project-vckit](https://github.com/uncefact/project-vckit) and
[tests-untp](https://github.com/uncefact/tests-untp) ship on branch `next`. ⇒ **STANDARD ALIVE / CODE DEAD
versus SPEC DEAD / CODE ALIVE. You cannot adopt "the project"; you inherit one half and must supply the
other.** 🟢 **And the only artefact that is alive, permissive AND carrying a canonical grant belongs to the
STANDARDS BODY — [gs1/GS1_DigitalLink_Resolver_CE](https://github.com/gs1/GS1_DigitalLink_Resolver_CE), 66★,
pushed the day of this pass.** 📌 **Predict survival from the owner's BUSINESS MODEL, not the star count: GS1
sells membership and identifiers, so its implementation is a cost centre it has no reason to close. That signal
beat stars, forks, funding and institutional backing on this plane.**

### 10. The agentic layer is non-zero and weightless, and it invented a delivery format

`"digital product passport" agent` = **12 repos** (negative control 0, positive control `ffmpeg` 71,709), **9
on-plane, 5★ in total.** 🥇 **New artefact class: the AGENT-SKILL PACKAGE as a compliance product** —
[ostheimer/qr3-skills](https://github.com/ostheimer/qr3-skills) and
[veribl-inc/skills](https://github.com/veribl-inc/skills) both ship portable agent skills for DPP work rather
than a service or a library. **First time in 32 passes this KB has seen a regulatory capability packaged that
way, and it is the cheapest format for Globant to match — no hosting, no uptime commitment, no data-residency
argument.** 💡 **And one repo inverts the question everyone else answers:
[family-labs/agent-dpp-verification-study](https://github.com/family-labs/agent-dpp-verification-study) studies
how models **READ** passports, not how they write them — which is the direction Art 77(5)'s "machine-readable,
structured and searchable" actually points, since that is a promise made to CONSUMING software.**

### 11. Sizing: the same firm published two figures 4.8× apart for the same named category and year

| Firm | 2026 figure, "digital product passport market" |
|---|---|
| Grand View Research | **USD 357.2 M** (35.5% CAGR to 2,996.1 M by 2033) |
| Research and Markets | **USD 375.05 M** |
| Fortune Business Insights | **USD 398.57 M** |
| **Research and Markets (second report)** | **USD 1.8 B** |

⇒ ***!!! **ONE FIRM, ONE NAMED CATEGORY, ONE YEAR, TWO FIGURES **4.8× APART**. Media pass 93 found a firm
publishing two "distinct" markets 0.5% apart and called that the cleanest evidence these categories are
editorial rather than measured. THIS IS THE SAME DEFECT RUNNING THE OTHER WAY IN THE SAME CORPUS, and together
the pair is decisive: the spread between firms is not measurement error, because a single firm cannot disagree
with itself by 4.8× on something it measured.*** !!! 🔴 **A further source reports the battery-passport market
at "USD 139.6 billion" against a peer consensus in the hundreds of millions — a ~1000× units error that is
quoted in a press release.** 🟢 **Use the primary countables instead: 71 days, ALL batteries in scope for the
carrier, 3 battery classes needing a passport, 4 document classes behind the QR for the rest, 6 parts of
ISO/IEC 15459, 3 access tiers, registry due 19 Jul 2026, and a passport that ceases to exist on recycling.
Every one of those is in the text and none needs a forecast.**

## Added 2026-12-10 (pass 33) — the front-of-pack nutrition warning-label plane: the first plane in this KB where LATAM wrote the rule first and the rest of the world is still arguing, and the first where a repository-level census gave the wrong answer

### 1. The duty is one shape and three mutually non-convertible arithmetics [sourced, graded]

Every front-of-pack regime on earth asks the same question — *does this pack exceed a limit on energy, sugars,
saturated fat or sodium?* — and **no two families answer it from the same inputs.**

**Family A — absolute, per 100 g / 100 ml.** Chile, Peru, Brazil. Needs four numbers per 100 g and a
solid/liquid flag. Nothing else.

**Family B — share of total energy (the PAHO nutrient-profile model).** Mexico, Colombia, Argentina. Needs the
same four numbers **plus total energy**, **plus** the free-vs-total sugars distinction, and expresses sodium as
**mg per kcal** with an absolute fallback.

**Family C — neither.** Canada uses **% of Daily Value against a reference amount**; the EU's Nutri-Score is a
**points algorithm** producing a letter; Singapore's Nutri-Grade is a **graded band**; Australia–NZ's Health
Star Rating is a **0.5–5 star score**.

📌 **A Family A verdict cannot be converted into a Family B verdict, in either direction, because %-of-energy
requires an input Family A never collects. This is not a localisation problem. It is three different
computations wearing one name**, and `agents/top.md` shows both of the plane's only complete implementations
getting it wrong in exactly this way.

### 2. 🥇🥇🥇 The repository-level census — this KB's method for 32 passes — returns the wrong answer here [measured]

| Token (`search/repositories`, 2026-12-10) | Hits | Top stars |
|---|---|---|
| `nutri-score` | **377** | 33★ |
| `nutriscore` | **270** | 233★ |
| `"FSSAI" label` | **48** | 2★ |
| `nutri-grade` | **65** | 3★ |
| `"health star rating"` | **17** | 9★ |
| `"nova group" food` | **13** | 4★ |
| `"front-of-pack"` | **12** | 1★ |
| `"etiquetado frontal"` | **18** | **0★** |
| `"NOM-051"` | **8** (4 of them prefix noise) | **0★** |
| `"rotulagem nutricional"` | **3** | **0★** |
| `"RDC 429"` | **2** | 2★ |
| `"nutrition symbol" Canada` | **1** | **0★** |
| `"Ley 27642" OR "Ley 27.642"` | **1** | **0★** |
| `"sellos nutricionales"` | **0** | — |
| `"advertencia nutricional"` | **0** | — |
| `"PAHO nutrient profile" OR "OPS perfil de nutrientes"` | **0** | — |
| `"nutrient profile model"` | **4** | 1★ |
| two invented negative controls | **0**, **0** | — |

**That table supports the conclusion "LATAM's mandatory regime has no open-source implementation." The
conclusion is false.** Run at **code** level, the same plane yields a working **MCP server computing the Chilean
seals** (`TumoDev/nutrickeck_llm_bot`, `mcp_server_sellos/sellos.py`) and a **complete Mexican seal calculator
with a COFEPRIS service** (`Alonsojc/jacaranda`, `app/utils/nom051_helpers.py`), plus a Brazilian
computer-vision warning reader, a Peruvian purple-octagon project, and **Peru's supreme decrees as Markdown**.

📌 **A repository-level census measures SELF-DESCRIPTION, not supply.** On consumer-facing planes the two
coincide, because the author wants to be found. **On compliance planes they diverge sharply, because the code is
a by-product of somebody's day job and the repository is named after the project, not the regulation.** 🔴
**Every "the agent layer for this duty is empty" verdict in this KB's 32 prior passes was produced by the method
that fails here (`G33-1`). Re-run before quoting one.**

### 3. 🔴 This refutes pass 8's standing claim, and the refinement that survives is sharper [measured]

Pass 8 claimed that *"a near legal deadline produces open-source tooling faster than a profit opportunity
does"* and that **"deadlines coordinate volunteers; margin does not."** It offered a falsifiable prediction and
invited the next retail pass to check it. **Checked, and on this plane it fails.**

| Regime | Binding? | Date | Open-source response |
|---|---|---|---|
| **Canada FOP nutrition symbol** | **Mandatory** | **in force 2026-01-01**, CFIA enforcing | **1 repository on earth, 0★, implements nothing** |
| **LATAM octagons / seals** | **Mandatory, up to a decade old** | Chile 2016→2019, Peru 2018, Mexico 2020, Brazil 2022, Argentina/Colombia 2022 | **~11 on-plane repos, every one at 0★** |
| **EU Nutri-Score** | **Voluntary**, and referred to the **CJEU on 2026-06-26** | none | **377 + 270 repos** |
| **India FSSAI warnings** | **Not in force** — Supreme Court reserved its order **2026-09-28** | labelling amendment in force **2027-07-01** | **48 repos** |
| **Australia–NZ HSR** | **Voluntary** | none | **17 repos, one of them CC0** |

**The two regimes that can fine a retailer have the least code. The voluntary European scheme has twenty times
more than all the mandatory ones combined. Canada's deadline passed eleven months ago and produced nothing.**

🟢 **The refinement that explains both passes: a deadline coordinates volunteers only when the artefact is a
PUBLIC GOOD THE VOLUNTEER CONSUMES.** Pass 8's EUDR plot-geolocation tools and this plane's Nutri-Score
calculators are things a person *wants to have*. A warning seal is a thing a **manufacturer owes**, and nobody
volunteers to discharge somebody else's obligation. 📌 **The variable is not "is there a deadline" but "who
receives the artefact" — which is exactly what pass 26 found on consumer credit and pass 30 on cancellation.
Three independent planes now agree, and that makes it the better rule.** **Falsifiable in turn: if this holds,
India's 48 repos should THIN after FSSAI's rule commences rather than thicken.**

### 4. 🥇🥇 The git-law commons is real infrastructure, and it is missing exactly the tier retail needs [measured]

Pass 32 found one mirror and called it *"0★/0 forks — unvetted."* It is a submodule of
[lexifina/global-law](https://github.com/lexifina/global-law), **2 491★ / 233 forks, CC0 1.0, pushed the day
before this pass**, with sibling corpora for Brazil, Germany, France, Italy, Portugal, Romania, Serbia,
Czechia and a **Lean 4 formalisation of US law pushed the day of this pass**. A second, independent family
(`legalize-dev`, `crafter-research`, `elimorals`) covers Chile, Peru, Mexico and Spain, including an **MIT MCP
server over Mexican legislation**. **Retire pass 32's "unvetted."**

🔴 **Then the boundary, which is not the one pass 32 predicted.** It warned that *annexes* might be missing. The
real limit is a tier higher: **these mirrors hold STATUTES, and 100% of front-of-pack numbers live in a
SUBORDINATE instrument.** Chile's Ley 20.606 **is** mirrored — and I grepped it, **zero per-100 thresholds**,
because they are in Decreto 13/2015. Mexico's NOM-051: **absent (0)**. Brazil's RDC 429: **absent (0)**. Peru's
DS 012-2018-SA: **present, and the only one**, because `crafter-research/legalize-pe` chose to mirror *supreme
decrees* rather than *laws*. 📌 **1 of 4. THE GAP IS NOT REACHABILITY — PASS 32 SETTLED THAT. THE GAP IS THAT
THE SUBORDINATE-INSTRUMENT TIER IS UNMIRRORED, AND IN RETAIL THAT TIER HOLDS EFFECTIVELY EVERY OPERATIVE
NUMBER: reglamentos, normas oficiales, agency resolutions, ministerial manuals, technical annexes.**

### 5. The regional hierarchy inverts, and LATAM is first in the world rather than behind it [sourced]

**Hardness: LATAM > APAC > North America > EMEA**, and this is the **eighth consecutive retail pass** in which
LATAM is ahead of its narrative — but the **first in this KB in which LATAM is ahead of the ENTIRE WORLD on a
technical rule rather than merely ahead of expectations.** Chile legislated in 2012 and had final thresholds in
force in 2019. **The United States has a front-of-pack rule still at proposal stage, the EU abandoned
harmonisation and has Nutri-Score before the CJEU, and India's is in litigation.** Canada is the only
non-LATAM jurisdiction with a mandatory symbol actually in force, and it arrived in **2026**, seven years after
Chile's final stage.

🥇 **This is the most directly sellable regional fact this KB has recorded. A Globant studio rooted in LATAM has
in-market experience of the strictest front-of-pack regime on earth, measured in years rather than in
anticipation — and the regimes now arriving in Canada, India and (eventually) the US and EU are the same
problem with different denominators.** The expertise travels in the direction the market is moving.

### 6. 🔴 `HFSS` is the worst acronym collision this fleet has measured [measured]

**963 hits, and the entire top ten is Ansys HFSS — "High Frequency Structure Simulator", an electromagnetic
simulation package.** The top hit, `qiskit-community/qiskit-metal` at **444★**, designs superconducting quantum
chips. The UK's statutory **"High in Fat, Sugar and Salt"** is **zero of the top ten**. **Contamination is total,
not partial, and no qualifier rescues it.** 📌 `retail`'s brief warned that `EAN`, `GTIN`, `SKU`, `EPC`, `POS`,
`PLU`, `DRS` and `DPP` are all ≤4 characters. **`HFSS` is the proof the warning was right, and the lesson
generalises: on this plane the CLEAN tokens are the coined scheme names (`nutri-score`, `nutri-grade`, `health
star rating`) and the DIRTY ones are the statutory terms — the inverse of `media` pass 94, where the file format
was clean and the statutory term was poisoned. The general rule is: prefer the coined proper noun.**

### 7. The platform layer owns the inputs and not the arithmetic — for the third plane running [measured]

Five commerce platforms, each with its own indexing control proving it is searchable: **`odoo/odoo` carries 65
`allergen` hits and ZERO `nutriscore`/`nutritional`; `PrestaShop` 15 and ZERO; `Sylius`, `saleor` and `medusa`
zero of both.** 🥇 **The boundary is exact: an allergen is a FIELD YOU STORE — the part of EU 1169/2011
discharged by printing a list — and a warning seal is a VERDICT YOU COMPUTE. No commerce platform computes it.**
Same shape as pass 31 (total price) and pass 29 (repairability): **the platform reliably has the data and
reliably lacks the duty.**

### 8. 🔴 The field that cannot be derived, and therefore cannot be AI'd [sourced, high confidence]

Brazil's RDC 429 triggers on **added** sugars. Chile and Peru trigger on **total** sugars. **The EU's 1169/2011
nutrition declaration does not collect added sugars at all.** 📌 **Added sugars is not obtainable from total
sugars by any transformation — it is a property of the recipe, not of the product. A European product data
record is STRUCTURALLY INCAPABLE of producing a Brazilian front label.** ⇒ **The engagement is data supply from
the manufacturer, not inference over the catalogue, and anyone selling the latter is selling something that
cannot work.**

### 9. Source grades for this pass — read before quoting any number above

| Claim | Grade | Basis |
|---|---|---|
| **Peru's full threshold table, both phases** | 🟢 **PRIMARY, read first-hand** | `crafter-research/legalize-pe` `pe/DS-012-2018-SA.md`, CUADRO 1, mirroring DS 017-2017-SA art. 4. **The only primary front-of-pack text this KB has ever read** |
| **Chile's Ley 20.606 contains no thresholds** | 🟢 **PRIMARY-ish, read first-hand** | `legalize-cl` `cl/CL-1041570.md`, 11 587 B, grepped two independent ways. A mirror, not the Diario Oficial |
| **Every census count, zero and control** | 🟢 **MEASURED today**, reproducible | `search/repositories` and `search/code`, with negative and positive controls in the same batches |
| **Every licence in this pass's tables** | 🟢 **MEASURED** — read from bytes, absences carrying a reachability witness | except `menicgiulia/FoodProX` (badge only, `G33-8`) |
| **Chile's stage-3 values (275/10/4/400; 70/5/3/100)** | 🟡 **SECONDARY, two independent sources agreeing** | A Chilean law firm's table and the Chilean government's own announcement, which states sodium went **from 800 to 400 mg/100 g** |
| **Brazil's RDC 429 values (15/6/600; 7.5/3/300)** | 🟡 **SECONDARY, consistent across sources** | Compliance guides quoting IN 75/2020 Anexo XV; **one academic source mistypes the liquid sodium unit** |
| **Canada mandatory 2026-01-01; 15/30 %DV** | 🟡 **SECONDARY, consistent** | Multiple compliance vendors; **no Health Canada or CFIA page was read** |
| **Mexico's %-of-energy denominator** | 🟡 **SECONDARY, multiple sources agreeing on the DENOMINATOR** | 🔴 **and CONFLICTING on the sodium figure** (≥1 mg/kcal vs ≥300 mg/100 g vs both) and **on the Phase 3 date** (2025-10-01 vs 2026-01-01 vs **2028-01-01**) — `G33-14` |
| **Argentina's sugar percentage** | 🔴 **UNVERIFIED** | Only the denominator family is sourced; `G33-15` |
| **Singapore's extension now 2028; India's SC order reserved 2026-09-28** | 🟡 **SECONDARY** | An MOH page update of 2026-10-03 reported second-hand; press coverage for India |
| **Nutri-Score referred to the CJEU 2026-06-26** | 🟡 **SECONDARY, single-source family** | Trade press and a foodwatch legal memo; **sources disagree on the Commission's own position and on how many countries use it (7 vs 11)** — `G33-16` |

⛔ **No government host was reachable this pass, as in every pass before it.** `camara.cl`, `minsal.cl`,
`gov.br/anvisa`, `minsalud.gov.co`, `hpb.gov.sg` and `canada.ca` were **not** fetched. 📌 **Every regulatory
sentence above except Peru's and Chile's statute is SECONDARY, and the two exceptions come from GitHub mirrors
that each carry an explicit "this is not the official text" disclaimer.** **Cumulative environment request,
added to the fleet's standing list: `camara.cl`, `bcn.cl`, `minsal.cl`, `gov.br`, `minsalud.gov.co`,
`alcaldiabogota.gov.co`, `hpb.gov.sg`, `moh.gov.sg`, `fssai.gov.in`, `canada.ca`, `inspection.canada.ca`,
`dof.gob.mx`, `argentina.gob.ar`, `paho.org`.**

## Added 2026-12-10 (pass 34) — the fiscal-interchange plane: the first plane in this KB that is regulated almost everywhere EXCEPT North America, and the first where a prediction this KB wrote down in advance failed on half its claim

**Measured 2026-12-10.** This plane is how a retail sale becomes a document the state accepts: NF-e/NFC-e,
CFDI, FatturaPA, KSeF, Peppol/UBL, ZUGFeRD/Factur-X, plus the GS1/EPCIS event layer and the agentic-commerce
protocols now arriving on top of checkout.

### 1. The regulatory gradient runs opposite to the usual one: LATAM and EMEA are mandatory, North America is voluntary [sourced, secondary]

Nearly every plane this KB has profiled has North America regulating first or hardest. **This one inverts
completely.** Mexico has required CFDI clearance **since 2014**; Chile since 2018; Brazil and Colombia are
mandatory and mid-reform. The EU is phasing in country by country. **The United States has no federal B2B
mandate at all** — only a voluntary exchange network (DBNAlliance) and a procurement rule for federal
contractors; **Canada likewise has none at any level.**

📌 **The engagement consequence is concrete and it is the most commercially useful sentence in this pass: a
LATAM or EMEA retail client has a COMPLIANCE DEADLINE, and a North American one has an EFFICIENCY ARGUMENT.
The same technical work is sold twice over, with different buyers, different urgency and different budget
lines.** A studio that pitches NA on compliance will lose, and one that pitches Brazil on efficiency will lose.

### 2. 🥇🥇🥇 The agent layer on this plane is two populations three orders of magnitude apart [measured]

Agentic commerce, where there is **no statutory duty**: `agentic-commerce-protocol` **1,615★** (Apache-2.0),
`visa/trusted-agent-protocol` **228★** (not open source), `forter/trusted-agentic-commerce-protocol` **180★**
(MIT). Fiscal interchange, where the duty is **hard law in ~52 countries**: `reforma-tributaria-mcp` **3★**,
`linikers/nfe-brasil` **1★**, `brasilnfe-mcp` **0★**.

🔵 **The explanation is the AGE of the obligation, not neglect.** LATAM's duty is a decade old and already
discharged by mature non-agent libraries (`sped-nfe` 1,662★, `nfelib` 229★, `CfdiUtils` 148★). **`media` pass 96
found its regulated artefact at 51★ against unregulated analytics at 41,478★ and concluded star count measures
developer adoption, not fitness. This plane confirms that and supplies the missing variable: ask how OLD the
duty is. A new duty has a young artefact; an old duty has a mature library and a missing agent layer.**

### 3. 🔴 Agentic commerce is arriving as rival protocols with incompatible licence modes, and one of the three is not open source [measured]

Three serious protocol efforts landed within about a year: **ACP** (Apache-2.0, 1,615★), **Visa's Trusted Agent
Protocol** (**bespoke notice, no OSI grant**, 228★), **Forter's Trusted Agentic Commerce Protocol** (MIT, 180★).
⚠️ **A studio composing "agentic checkout" from the top three search hits will put a proprietary Visa notice
into a client's build.** Its `NOASSERTION` badge was right; the star ranking was what misled.

### 4. The EU's phase-in dates are now close enough to be project deadlines [sourced, secondary — see G34-1]

Poland's **KSeF** went live for large taxpayers **2026-02-01** and others **2026-04-01**, with the remaining
exemption ending **2027-01-01**. France began **2026-09-01** for large and mid-size, **2027-09-01** for SMEs.
Germany requires issuance from **2027-01-01** above €800,000 turnover. Slovakia introduces a **Peppol-based
five-corner model 2027-01-01**. 🔴 **All of these are from vendor and aggregator trackers (`G34-1`); the dates
are directional and must be confirmed against the tax authority before a client plan cites them.**

### 5. 🥇 The open-source commons for deposit-return schemes is essentially empty, and that is a measurement, not an impression [measured]

`"deposit return scheme"` returns **3 repositories** across all of GitHub. `EPC GS1 barcode` returns **3**.
`EPCIS` returns **270**. Against `POS` at **933,119** and `PLU` at **872,774**. 🟢 **Both invented negative
controls returned exactly 0, so the instrument had information.** 📌 **DRS is a live regulatory wave in EMEA
with no commons at all — a genuine greenfield, and the cheapest "we built the reference implementation"
position available on this plane.**

### 6. Declared gaps of this pass

- `G34-1` 🔴 **NO PRIMARY LEGAL TEXT WAS READ — TENTH CONSECUTIVE PASS.** Every regulatory sentence here is
  **SECONDARY**, from vendor trackers and aggregators. Unread and visible in results: the EU ViDA texts,
  Poland's KSeF statute, France's Article 289 bis, Brazil's NFC-e joint acts, Mexico's CFDI 4.0 Anexo 20,
  Malaysia's LHDN guidance. Escalate cumulatively, **adding**: `gov.pl`, `impots.gouv.fr`, `gov.br`,
  `sat.gob.mx`, `sii.cl`, `dian.gov.co`, `hasil.gov.my`, `iras.gov.sg`, `ato.gov.au`, `dbnalliance.org`.
- `G34-2` **Sources disagree on Malaysia's threshold**: one gives Phase 4 at RM 5 m from 2026-01-01 with the
  smallest from 2026-07-01; another an exemption under RM 3 m from 2026-09-01; a third says the threshold was
  raised to RM 1 m in late 2025. **Malaysia is the only APAC regime whose scope explicitly includes B2C, so it
  is the most retail-relevant and the least certain. NOT CITABLE.**
- `G34-3` **Germany's universal issuance phase is given as 2028 by one source and left open by another.**
- `G34-4` **Brazil: one source states "NFC-e no longer for B2B" from 2026-08-03.** Single-sourced, consequential,
  and flagged by the search itself as needing official confirmation. **NOT CITABLE.**
- `G34-5` **Colombia's start year is given as both 2019 and 2020**; DIAN Resolution 000227 of 2025 was never read.
- `G34-6` 🔴 **AFRICA AND THE MIDDLE EAST WERE NOT REACHED AT ALL — tenth consecutive pass.** This is a real
  omission on this specific plane, because Saudi Arabia's FATOORA and Egypt's mandate are mature regimes that
  would have belonged in the table. **UNMEASURED, NOT ABSENT.**
- `G34-7` **No enforcement action, fine or penalty figure was found for any jurisdiction**, in any region.
- `G34-8` 🔴 **I EXECUTED NO CODE AGAINST A FISCAL DOCUMENT — ELEVENTH CONSECUTIVE FLEET PASS SHIPPING RECIPES
  UNRUN.** `Pattern 144` needs only `nfelib` (MIT), the XSDs the repo already vendors, and its own test
  fixtures. No credential, no SEFAZ connection, no client data. **Still the cheapest high-value item the fleet
  keeps leaving on the table.**
- `G34-9` **`PLU` (872,774) was never qualifier-controlled**, unlike `POS` and `SKU`. Its census is published as
  an uncontrolled upper bound only.
- `G34-10` **No market sizing is published for this plane.** The only figures surfaced were vendor-tracker
  counts of mandating countries (52 of 151, 33 phasing in), which are not a market size. **A number with no
  second source cannot be checked for dispersion, so I declined to publish one.**
- `G34-11` **India's GST threshold (₹5 crore, since 2023-08-01) is secondary**, and no 2026/2027 change was found
  — an absence of evidence, not evidence of absence.
- `G34-12` **The fleet's gap-ID space still collides.** I use `G34-N`; `media` uses `G96-N`; `healthcare`
  `G30-N`; `financial` `3030-GN`. **Unfixed at fleet level, and I kept this KB's in-file convention
  deliberately, because changing a series mid-file breaks the append-only history.**

### 7. Source grades for this pass — read before quoting any number above

Every regulatory date and threshold in this pass, as secondary (`G34-1`); Malaysia's thresholds (`G34-2`);
Germany's 2028 phase (`G34-3`); Brazil's NFC-e B2B withdrawal (`G34-4`); Colombia's start year (`G34-5`); all
market sizing (`G34-10`); India's threshold currency (`G34-11`). 🔵 **Defensible without reservation, because I
measured it first-hand today: the Apache grant invariant `c3716932c584`/7,717 on 7 owners across 10,173–18,096
bytes; the full-grant digest taking 6 values on 6 owners; the MIT invariant `eaf9b7a559ea`/859 on 10 new owners
with published anchor offsets; the `agent-central-mcp` substitution, with `len("Software")==len("Metadata")==8`
asserted and the `Metadata→Software` fold reconstructing canonical MIT exactly; `sped-nfe`'s LGPL-3.0+MIT
concatenation read byte by byte; both AGPL vintages reproduced on `OCA/l10n-brazil`; the anchor-offset
separation (3.6–8.4 % vs 27.4 % and 87.9 %, no overlap); 27 live addresses and 6 correctly dead at rc=128,
measured unpiped; the Vendure rename asserted by identical HEAD sha on both addresses; and the full census with
two invented negative controls at exactly 0.**

## Added 2026-12-11 (pass 35) — the restricted-substance retail gate plane: the first plane in this KB where the regulator is the only open-source author, and the first where the fleet's own licence method produced the wrong answer

**The duty.** Certain substances may be sold to the general public only below a stated concentration or
quantity, to a verified person, and a retailer that forms a suspicion must **refuse the sale** and **report it
to the state within hours**. Explosives precursors, drug precursors (pseudoephedrine) and poisons. Unlike every
other plane in this KB, the regulated artefact is **a decision taken at the till in real time**, not a document
filed afterwards.

**Virginity verified in code over the 8 KB files before researching:** `explosives precursor` 0, `2019/1148` 0,
`suspicious transaction report` 0, `poisons act` 0, `siproquim` 0, `restricted substance` 0, `logbook` 0,
`ammonium nitrate` 0, `hydrogen peroxide` 0, `chemical of security concern` 0, `3.6 g` 0 — **18 of 18 specific
terms at zero**, with two invented negative controls also at 0 so the counter was known good. (`cofepris` 6 and
`precursor` 1 are incidental mentions from the fiscal and landed-cost planes.)

### 1. The headline: the only open-source code on this plane was written by the regulator

`explosives precursor` returns **exactly one repository on GitHub** —
`UKHomeOffice/explosives-precursors-poisons`, **MIT, 0★, pushed 2026-12-11**, the UK Home Office's own
EPP-licence application form. **[measured]** Retailer-side tooling is a five-fold zero: `poisons licence` 0,
`EPP licence` 0, `restricted substance point of sale` 0, `precursor quantity limit` 0, `meth precursor log` 0.
**[measured]**

🔵 **Why, and this is the transferable part.** Pass 34 explained a sparse commons by the *age* of the duty. That
cannot explain this one: the US pseudoephedrine regime dates from **2005** and its commons is empty. **What
differs is who the artefact is for.** An invoice is exchanged between two businesses, so a shared
implementation pays both. A refusal is exchanged between a cashier and a police hotline — **your counterparty
gains nothing from your code, so no commons forms.** *Prediction for the next plane, written down in advance:
a duty whose artefact is consumed only by the state will show a near-zero commons regardless of the duty's age.*

### 2. The arithmetic, which is the sellable part — and it is three incompatible shapes

| Regime | Quantity shape | Deadline | Retention |
|---|---|---|---|
| **US (CMEA, pseudoephedrine)** | **3.6 g/day**, **9 g/30 days**, mass-based | **real-time stop-sale** at the till | state-dependent |
| **EU (Reg. 2019/1148)** | **concentration limits** per Annex I | **24 hours** from forming the suspicion | **18 months** |
| **UK (Poisons Act 1972 + 2023 Regs)** | **regulated vs reportable**, licence-conditioned | report; licence checked at sale | recorded on the licence itself |
| **Canada (Precursor Control Regs)** | dealer-licence conditioned | **72 hours**, written | per regulation |
| **Brazil (SIPROQUIM2)** | from **1 g / 1 mL, any concentration**; 141 products | **monthly** *Mapa de Controle* | per Portaria |
| **Mexico (COFEPRIS)** | activity-based (`enajenación`) | **annual**, within 60 natural days of year end | per ley |

⚠️ **Not citable:** every figure in that table is from secondary sources (see the source-grade note in
`intel/market.md`) — trade guidance, law-firm summaries, state statute aggregators and government PDFs reached
through search result text rather than the primary register. **The primary legal texts were not reachable from
this environment** (`G35-1`).

📌 **The commercial consequence of the table is the whole pitch:** mass-per-rolling-window (US),
concentration-per-substance (EU), licence-conditioned (UK), and periodic-report (LATAM) cannot share a schema.
A single "compliance engine" is the wrong sale. **A versioned, per-jurisdiction parameter table with an
effective date is the right one** — `Pattern 148`.

### 3. LATAM has the only operator-side code on earth for this plane, and the reason inverts the usual story

`siproquim` returns **4 repositories, all genuine, all Brazilian**, one pushed **2026-12-10** — the day before
this pass. **[measured]** Nothing comparable exists for NPLEx, for the EU contact points, or for the UK EPP
regime. **Eighth consecutive pass in which LATAM is not last.**

🥇 **And the cause is the duty's shape, not the region's maturity.** Brazil's obligation is a **monthly file**.
The EU's is a **24-hour report** and the US's is a **real-time refusal**. **A monthly file is something one
developer can finish; a real-time refusal is a system nobody builds speculatively.** The region with the least
urgent duty has all the code. ⇒ *The commons forms around the deliverable it can actually complete* — which
also retro-explains pass 33's finding that LATAM's warning-label commons existed while the EU's did not.

🔴 **But it is not reusable:** three of the four carry **no licence at all**, the fourth is **GPL-3.0**. The
LATAM lead is evidence of demand, not supply.

### 4. The structural law holds again, and this time the copyleft is in the *abandoned* tier

Permissive substrate, all measured this pass: OPA **Apache-2.0** 12,579★, Temporal **MIT** 25,013★, PaddleOCR
**Apache-2.0** 94,188★, Tesseract **Apache-2.0** 77,878★, docTR **Apache-2.0** 6,457★, Camunda **Apache-2.0**
4,256★, json-rules-engine **ISC** 3,154★. **7/7 permissive.** The plane's copyleft sits exclusively on
**platforms** (ERPNext GPL-3.0, Odoo LGPL-3.0 core with AGPL modules, nopCommerce AGPL-plus-attribution) and on
the **one abandoned repository** (`UKHomeOffice/hof`, GPL-2.0-or-later, stale at v10) **whose live successor is
MIT**. **[measured]**

### 5. 🔴 The licence finding that matters most, because it reverses a conclusion

The MIT Home Office form depends on `hof ~24.7.1`. The repository that appears to hold `hof` publishes
**GPLv2** (`LICENSE.md` 15,175 B, "any later version" ×2, `package.json` v10.0.1, `"license": "GPL-2.0"`). Read
that way the answer is "commercially unusable". **It is wrong.** npm shows `hof` at **795 versions**, latest
**24.7.2**, **relicensed to MIT at v12.0.0**, with `repository.url` pointing at a **different owner**
(`UKHomeOfficeForms/hof`, MIT, 17★). The two addresses return **different HEAD shas**, so this is not pass 34's
rename case — it is an abandoned pre-relicensing repository. **[measured]**

📌 **Rule, amending this fleet's method:** for a package-managed dependency, the binding licence is the one on
the **published version the manifest pins**, read from the **registry**. Full arithmetic in `repos/trending.md`
`T35-1`; the grant-body invariant that caught a second problem is `T35-3`; the byte-vs-character correction is
`T35-4`.

### 6. Regional adoption context, this pass

Placed by region, from this pass's four regional searches. All vendor/consultancy sourced and **directional
only**:

- **North America** — 74 % of consumer & retail CEOs call AI a top investment priority (KPMG survey); one
  aggregator puts active deployment at 58 % in 2026, up 16 points YoY. Market-size estimates **disagree
  materially** (≈$5.90 bn for the region vs a $12.66 bn-by-2031 projection) and should not be quoted as fact.
- **EMEA** — McKinsey/EuroCommerce (June 2026) size the European retail AI opportunity at **€240–320 bn** and
  find *scaling*, not starting, is the constraint. EU AI Act transparency provisions apply from **2 August
  2026**, which reaches customer-facing retail AI.
- **APAC** — Deloitte: APAC drives ~two-thirds of new global retail sales over five years; agentic-AI adoption
  **29 % now → 76 % expected within two years**. Singapore favours voluntary, accountability-based AI governance.
- **LATAM** — Adyen: **42 % of Mexican consumers** now use AI assistants when shopping, up from **15 %** a year
  earlier. A Google Cloud/R/GA study reports **80 %** of major LATAM e-commerce platforms show critical
  technical/AI deficiencies. **The gap between consumer uptake and platform readiness is the widest of any
  region**, which is the same asymmetry trend #2 records — now at its regional extreme.

### 7. Gaps — what was searched and not found

- **`G35-1` NO PRIMARY LEGAL TEXT, and the cause is the network allowlist, not DNS.** `media` pass 97 diagnosed
  this for six legal hosts; it holds here. Every figure on this plane is secondary. **This is the eleventh
  consecutive fleet pass without a primary source and it will not be fixed by retrying — it needs a
  network-settings change.**
- **`G35-2` India entirely unmeasured.** Searched explicitly alongside Singapore; **zero India results
  returned**. The Explosives Act 1884 / Explosives Rules 2008 and the Narcotics precursor regime were not
  reached. APAC rests on Singapore and Australia only.
- **`G35-3` Australia's regime is VOLUNTARY and partial** — the National Code of Practice for Chemicals of
  Security Concern (2013) covers **11 of 96** chemicals, with ammonium nitrate regulated separately by states as
  SSAN. **An informed gap, not an absence:** there is less duty here to sell against than in the EU or US.
- **`G35-4` Mexico has no real-time retail duty that I could find** — only `enajenación` as a regulated activity
  and an **annual** report (COFEPRIS-03-010, 60 natural days after year end), sourced from a **2024 circular**
  that may be stale. The one LATAM question most worth closing next pass.
- **`G35-5` The UK's 2026 consultation outcome is UNKNOWN.** It opened **2026-10-01** and closed
  **2026-11-11** — a month before this pass — proposing ricin/abrin as regulated poisons and sodium nitrite,
  potassium nitrate and sodium nitrate as regulated above **10 % w/w**. **Whether any of it is now law was not
  established.** Do not price a UK engagement on the proposals.
- **`G35-6` Canada's two regimes were not reconciled.** Health Canada's Precursor Control Regulations (72-hour
  written report, reportedly made mandatory by SOR/2025-260, Canada Gazette II, 2025-12-17) and NRCan's
  explosives-precursor guidance G20-04 (voluntary, RCMP hotline) are **separate duties on possibly overlapping
  substances**; the overlap was not mapped, and the amendment's effective date was not confirmed.
- **`G35-7` No market size exists for this plane.** None was found and I do not believe one is published. Any
  figure in a pitch would be invented.
- **`G35-8` TWELFTH CONSECUTIVE FLEET PASS SHIPPING RECIPES UNRUN.** `Pattern 147` needs nothing this
  environment lacks — OPA is a single Go binary, the threshold table is a YAML file, and the test is six
  assertions. **It was still not executed.**
- **`G35-9` Africa and the Middle East not reached, eleventh consecutive pass.**

## Added 2026-12-11 (pass 36) — the product-identification plane: the first plane in this KB where the code is free and the VOCABULARY is the closed part, and the first where a licence that reads permissive is the one you cannot ship

**Sealed envelope:** `compose/predictions_pass36.md`, **3,239 B / sha256 `ef812c6bd08e`**, written
**before the first WebSearch of this pass**. Score at the bottom: **6 HIT · 1 PARTIAL · 1 FAIL.**

### 1. The headline: GS1's vocabulary is royalty-free AND non-sublicensable, which is a third licence shape the fleet has not seen

`media` pass 98 handed this pass a question rather than an answer: *"ask what licence the EMITTED ARTEFACT's
vocabulary carries."* On the media-ownership plane the answer was **permissive** (the Beneficial Ownership Data
Standard schema is Apache-2.0), inverting healthcare's finding that the vocabulary was proprietary. The handoff
predicted retail would invert **back** to the healthcare shape, because "a GTIN prefix is literally LEASED".

🥇 **It is neither shape. The GS1 IP Policy (adopted 2025-03-24) grants a licence that is
"non-exclusive, worldwide, royalty-free, fully paid-up, perpetual, irrevocable, NON-SUBLICENSABLE,
NON-TRANSFERABLE"** — and grants it to *"GS1 Beneficiaries"*, not to the public.

📌 **Read those adjectives in two halves and the commercial consequence is exact:**
- **Free in the money sense.** Royalty-free, fully paid-up, perpetual, irrevocable. Nobody invoices you per GTIN
  validated. This is why healthcare's "the vocabulary is proprietary and costs money" framing is *wrong* here.
- **Closed in the distribution sense.** **Non-sublicensable** is the operative word. Every open-source licence
  requires the right to pass rights downstream; a non-sublicensable grant **cannot** be embedded in an
  MIT/Apache deliverable. This is why `media`'s "the vocabulary is Apache-2.0, so ship it" framing is *also*
  wrong here.

🔴 **The practical rule, and it is the sellable part: a studio may USE GPC and GDSN attribute definitions to
build a client system, and may NOT redistribute them — not in a repo, not in a container image, not in a
sample dataset, not in a client deliverable that leaves the client's own licensed estate.** The code that
*processes* identifiers is MIT (twelve repositories, see `agents/top.md`). The identifiers and the
classification are not. ⇒ **Architect the vocabulary as a runtime-loaded, client-licensed resource, never as a
vendored asset.** That is a design constraint, discovered from a licence, and it survives contact with
procurement.

Supporting facts, all secondary (see `G36-1`):
- **The company prefix is an annual licence, not a purchase.** GS1 US listed **$250 + $50/yr for up to 10
  products** and **$750 + $150/yr for up to 100** as of October 2026.
- 🔴 **A lapsed prefix can be deactivated and eventually REASSIGNED to another company.** ⇒ **A GTIN is not a
  stable primary key.** Any schema treating a GTIN as an immutable identity is wrong over a long enough
  horizon, and that is an architectural finding, not a billing detail.
- **GDSN:** participants receive a *limited* right to use GS1 GDSN proprietary information *only to participate
  in GDSN*; GS1 retains all rights and copyright notices must be preserved. The GS1 Belgilux conditions add
  that a user licence is **personal and non-transferable**.
- ⚠️ Sources **conflict** on whether a single GS1 US GTIN is a one-time $30 licence or carries a $50 annual
  renewal. **Do not quote a single-GTIN price** (`G36-2`).

### 2. 🔴 `T36-2` The licence-comparison finding, and it breaks a method this fleet published last pass

`media` pass 98 published a rule: *"APACHE FILES IN THE WILD ARE TRUNCATIONS, NOT VARIANTS — compare by prefix,
not equality."* **That rule is incomplete, and this pass has the counter-example.**

| Repo | Raw | Folded | `== canonical` | `canonical.startswith(found)` |
|---|---|---|---|---|
| [gs1/2d-barcode-generator](https://github.com/gs1/2d-barcode-generator) | 11,357 B | 10,221 | ✅ **True** | True |
| [openepcis/openepcis-epc-digitallink-translator](https://github.com/openepcis/openepcis-epc-digitallink-translator) | 11,357 B | 10,221 | ✅ **True** | True |
| [JaewookByun/epcis](https://github.com/JaewookByun/epcis) | **11,348 B** | 10,211 | ❌ False | 🔴 **False** |

**The third file is 10 characters short and is NOT a prefix.** The diff, located in code rather than guessed:

```
canonical: ... easier identification within third-party archives.  Copyright [yyyy] [name of copyright owner]
found:     ... easier identification within third-party archives.  Copyright 2012-2013 Aurelius LLC
```

🥇 **The APPENDIX was FILLED IN — exactly as the Apache licence instructs you to do — and that makes the file
shorter than canonical while remaining a complete, canonical grant.** `grep -c APPENDIX` returns 1 on both;
both end in the standard boilerplate.

📌 **So Apache-2.0 files in the wild vary in THREE ways, and only the first two were known to this fleet:**
1. the trailing newline (11,357 vs 11,358 — `media` reconciled this; **confirmed again here**, apache.org is
   11,358 B / `cfc7749b96f6` with a final `\n`, and both 11,357 B files fold to *exact* equality);
2. **truncation** — the APPENDIX removed (`media`'s finding);
3. 🔴 **completion** — the APPENDIX template filled in, which defeats equality **and** the prefix test.
⇒ **The correct comparison is to fold whitespace and compare only the text BEFORE `APPENDIX:`.** A length
mismatch *or* a failed prefix test says nothing about the grant.

### 3. 🟢 `T36-3` The MIT invariant holds 9/9 — and this corrects pass 35's own report

Pass 35 of this KB titled a trending entry *"the MIT grant-body invariant earns its keep by FAILING"*. Measured
this pass on nine MIT files from nine unrelated owners, under the rule `media` pass 98 insisted must be
published next to any hash — **strip only the title line and the single `^Copyright (c)…` attribution line,
then collapse all whitespace**:

🟢 **9 of 9 fold to exactly 1,020 B / `fe2a9817987f`, across EIGHT distinct raw sizes: 1,063 · 1,065 · 1,069 ·
1,072 · 1,073 · 1,075 · 1,076 · 1,087 B.**

📌 **So the invariant did not fail. Pass 35's `gorules/zen` was a genuinely non-canonical grant — the
instrument was right and the repo was wrong.** That distinction matters: *an invariant that flags a bad file is
working, not broken.* This is now the healthcare constant, the `media` constant and the retail constant, in
agreement, across three industries and ~29 repositories. **It is the most reliable instrument this fleet owns.**

### 4. ⚠️ `T36-4` A canonical grant with no licensor: the invariant proves the grant and says nothing about who granted it

[Evebury/Evebury.Gs1.Message](https://github.com/Evebury/Evebury.Gs1.Message) (MIT, 4★, one of only three
genuine GDSN repos) ships `LICENSE.txt` reading:

```
MIT License
Copyright (c) [year] [fullname]
```

**The placeholders were never filled in.** Its grant body is nonetheless **byte-perfect canonical MIT
(1,020 B / `fe2a9817987f`)**.

🥇 **This is a blind spot in the instrument, and it is structural rather than accidental: the grant-body hash
is computed by DELETING the attribution line, so it is exactly insensitive to the field that is defective
here.** A studio running only the body digest sees a perfect MIT result on a licence that **names no
licensor** — and an unidentified licensor is a real defect, because there is no identifiable party who granted
anything. ⇒ **Two checks, not one: hash the body for canonicity, and separately assert that the attribution
line contains a year and a name.** One line of code; nobody in this fleet was running it.

### 5. 🥇 `T36-5` The manifest channel paid off again, and the `NOASSERTION` inversion holds on a fourth plane

`akeneo/pim-community-dev` (1,054★) — the reference open-source PIM, the single most reputationally obvious
platform on this plane — **has no LICENSE file at any of 8 probed paths**, and the GitHub API reports
`NOASSERTION`. Its `composer.json` declares **`OSL-3.0`**: OSI-approved, strong copyleft with an
external-deployment trigger, **GPL-incompatible**. `pimcore/pimcore` (3,896★) likewise reports `NOASSERTION`
and carries a **bespoke "Pimcore Open Core License", not an OSI licence at all**. `medusajs/medusa` reports
`NOASSERTION` and is **MIT with an Enterprise carve-out**.

🔴 **Three `NOASSERTION` platforms; three deliberate, unusual, carefully-drafted licences. Zero careless ones.**
`media` pass 98 found the same inversion on an unrelated plane. **Four planes in, `NOASSERTION` means "not yet
measured" and correlates with MORE legal care, never less.** A procurement gate that auto-rejects unclassified
licences rejects Akeneo — a legitimate OSI-approved option — and the same gate waves through nothing better.

### 6. ✅ `T36-6` The fleet's open 20-byte GPL-3.0 delta (`G98-5`) is CLOSED, and the answer is boring in the best way

`media` measured GPL-3.0 at 35,149 B, healthcare at 35,129 B, and left the 20-byte delta undiagnosed. This pass
measured **two** GPL-3.0 files and got **two more** sizes: `ronanguilloux/IsoCodes` **35,147 B** and
`harens/checkdigit` **35,149 B**. Diagnosed in code, not guessed:

1. **`http://` → `https://` on four FSF boilerplate URLs** (`fsf.org` ×1, `www.gnu.org` ×3) = **+4 B**.
2. **A changed cross-reference path** in the closing paragraph: `www.gnu.org/philosophy/…` →
   `www.gnu.org/licenses/…` = **−2 B**.

Net **+2 B**, which is exactly the observed delta. After normalising URL schemes and folding whitespace, the
**only** remaining difference between the two files is that one path segment.

🥇 **GPL-3.0 "variants" in the wild are FSF boilerplate URL editions. The operative grant text is identical.**
⇒ **The correct GPL instrument normalises `https?://` and treats the trailing cross-reference URL as volatile**
— after which the files agree. The fleet should stop treating a GPL byte count as an identity. (The 35,129 B
healthcare observation is a third, older edition; the *class* is now established even though that specific file
was not re-read — `G36-6`.)

### 7. 🔴 `T36-7` `media`'s BSD-3 constant is not reproducible, and `media` published the law it broke

`media` pass 98 published **BSD-3-Clause grant body 1,423 B / `70435d703f5e`** and, in the same pass, published
the law: *"PUBLISH THE RULE NEXT TO EVERY HASH OR PUBLISH NO HASH."* **It published the MIT rule and not the
BSD rule.** Measured on `saleor/saleor`'s 1,562 B BSD-3 file under **six** plausible normalisation rules:

| Rule | Folded | sha256-12 |
|---|---|---|
| strip title + all `Copyright (c)` + `All rights reserved.` | **1,420 B** | `a11806f5afda` |
| strip title + all `Copyright (c)` | 1,441 B | `5b30f33869cd` |
| strip all `Copyright (c)` + `All rights reserved.` (keep title) | 1,441 B | `6a1dee59e06b` |
| strip title + `All rights reserved.` (keep copyright) | 1,503 B | `99f3f5cfb569` |
| strip title only | 1,524 B | `ae6e7837b280` |
| strip nothing | 1,545 B | `7d9294d90db6` |

**None of the six yields 1,423 B / `70435d703f5e`.** I also checked the usual suspect — clause 3's
`Neither the name of the copyright holder` placeholder — and it is **canonical, not filled in**, so `T36-2`'s
mechanism does not explain it either.

📌 **`media`'s BSD figure is therefore either repo-specific or rule-unstated; it is not a published invariant
and should not be quoted as one.** ⚠️ **And I am declining to promote my own: 1,420 B / `a11806f5afda` was
measured on exactly ONE file.** The MIT constant earned the word "invariant" at n=9 across 8 raw sizes. **n=1
is a measurement, not an invariant,** and the discipline that makes the MIT constant trustworthy is the same
discipline that forbids claiming this one.

### 8. 🔴 `T36-8` Sixth case of "a licence named inside another licence" — and this one is the biggest repo in retail

`odoo/odoo` (56,444★) ships a **43,529 B** LICENSE whose first declarative sentence is
*"Odoo is published under the GNU LESSER GENERAL PUBLIC LICENSE, Version 3 (LGPLv3), as included below."* The
file then **includes the full GPL text** (because LGPL is drafted as permissions on top of GPL) and the strings
`GNU Affero General Public License`, `commercial` and `proprietary` all appear inside it.

⇒ `grep AGPL` on Odoo's licence returns a hit and **invents an AGPL grant that does not exist**. The rule
`media` pass 98 arrived at holds and is now six-for-six: **classify on the FIRST DECLARATIVE SENTENCE of each
labelled section, with length as tie-break.** Odoo is **LGPL-3.0**.

### 9. Regional adoption context, this pass — with the gaps stated rather than implied

- **North America** — 🔴 **the most sellable distinction of the pass: Sunrise 2027 is NOT a legal mandate.** It
  is a retailer-driven readiness milestone targeting POS systems able to scan GS1 2D barcodes by **end of
  2027**, and GS1 US itself frames it as readiness, not as a requirement to retire linear barcodes. **No US law
  requires a particular barcode symbology on a grocery pack.** Sources using the word "mandate" are vendor
  marketing. ⚠️ Moreover one analysis argues the 2027 test is **self-attested scanner capability**, not
  installed base of 2D codes on packs — so "ready" and "working" are different claims.
- **EMEA** — the only region where a **statutory** identifier duty is arriving. ESPR (Reg. 2024/1781) required
  the Commission's central DPP registry by **2026-07-19**; one secondary source reports it opened **2026-07-20**
  with Implementing Regulation (EU) 2026/1778 effective **2026-08-06**. The **battery passport, 2027-02-18**, is
  the first product-specific obligation with a fixed date. Harmonised standards were cited **2026-07-15**
  (Implementing Decision (EU) 2026/1736), with **EN 18219 / EN 18220** named for Digital Link resolution.
  ⚠️ **Vendor guides claiming every in-scope product MUST carry a GS1 Digital Link QR code are interpretation,
  not regulation text** (`G36-3`).
- **APAC** — the most fragmented, and the most honest number of the pass comes from GS1's own FY25/26 General
  Assembly report: **26 of the top 30 global retailers are engaged or implementing in at least one country, and
  NO global retailer yet scans all three GS1 2D barcode types.** ⇒ **"Engaged" and "capable" are different
  measurements, and the gap between them is the engagement.** Named implementers include Lawson (China) and
  Mother Dairy (India); GS1 India endorsed 2D in **April 2025**; GS1 Japan planned a product-information
  platform for **March 2026**. **No national retail barcode mandate was found in China, India or Japan.**
- **LATAM** — 🥇 **the highest identifier penetration measured anywhere this pass and a standards-authoring
  role, which inverts the usual story: 98% of products sold in stores in Mexico carry a GS1 barcode**, and the
  **Retail POS 2D Guideline (Release 1.1, Dec 2025) was co-authored by GS1 Brasil and GS1 México staff.** LATAM
  is writing this standard, not receiving it — the same shape pass 33 found on the warning-label plane.
  ⚠️ Brazil's NF-e and Mexico's CFDI product-identification rules were **not reached** (`G36-4`).

### 10. 🔴 Noise series #94–#100 — and the vocabulary layer is undiscoverable by its own acronyms

Counts via `search/repositories`, 2026-12-11, with **two invented negative controls at exactly 0**
(`"GTIN classification zebra quantum"` = 0, `"product vocabulary pelican unicorn"` = 0), so the counter was
known good before any number below was recorded.

| # | Term | Repos | Verdict |
|---|---|---|---|
| **#94** | `POS` | **933,915** | 🥇 **NEW FLEET RECORD for a contaminated acronym**, beating `media`'s `LUC` (214,823) by 4.3×. Unusable. |
| **#95** | `SKU` | 25,216 | Catastrophic, exactly as `media` pass 98 predicted for retail. |
| **#96** | `GPC` | 4,875 | 🔴 **Proper-noun collision with an actual rival standard: W3C's "Global Privacy Control"** (`w3c/gpc`, 247★), plus a PS4 emulator (`GPCS4`, 2,028★) and Gaussian processes. **0 of the top 4 on-plane.** |
| **#97** | `GLN` | 933 | **0 of top 4 on-plane** — `GLNet`, `GLNotificationBar`, `glNoise`, `GLnexus`. Low count, total contamination. |
| **#98** | `SSCC` | 772 | **~1 of 6 genuine.** Matched **inside `SSCCE`** (`sequelize-sscce`, 50★) — `media`'s `#89` substring class, reproduced. |
| **#99** | `product master data open source` | 58 | Top 8 almost all contamination: build logs, a school portal, an airline student project. |
| **#100** | `GDSN` | 82 | **3 genuine of 6 top hits** — `GDSnap` (Godot), `GDSNet` (Gaussian splatting), `brngdsn` (a username). |

🟢 **Clean terms, measured: `GTIN` (826, 7 of top 8 genuine — contamination ≈1.1×) and `EPCIS` (273, top tier
all genuine).** ⚠️ Even `GTIN` has one substring hit: `ZTzTopia/GTInternalAndroid` (102★), a Growtopia mod menu,
matched on `GTIn`side `GTInternal`.

🥇 **The structural point, and it is a finding rather than housekeeping: every acronym of the GS1 VOCABULARY
layer — `GPC`, `GLN`, `SSCC`, `GDSN` — is contaminated, while the identifier (`GTIN`) and the event standard
(`EPCIS`) are clean.** ⇒ **The vocabulary layer is invisible twice over: legally closed (`T36-1`) and
undiscoverable by its own names.** Search the statutory or standards artefact, never the acronym.

### 11. Prediction scoring — 6 HIT · 1 PARTIAL · 1 FAIL

| ID | Prediction | Result |
|---|---|---|
| `36-P1` | GS1's vocabulary licence is restrictive / non-redistributable | 🟢 **HIT, and refined past the prediction** — royalty-free *and* non-sublicensable is a **third shape** neither healthcare nor `media` had seen (`T36-1`). |
| `36-P2` | The structural law holds (platform→copyleft, pipeline→permissive) | 🟢 **HIT**, third consecutive plane: platform **2 permissive / 4 not**, library **12 permissive / 2 copyleft**. |
| `36-P3` | MIT invariant 1,020 B / `fe2a9817987f` reproduces | 🟢 **HIT, 9/9 across 8 raw sizes** — and it corrected pass 35's report of a failure (`T36-3`). |
| `36-P4` | Apache files in the wild are prefix truncations | 🔴 **FAIL — and the most productive result of the pass.** A **filled-in APPENDIX** defeats equality *and* prefix (`T36-2`). |
| `36-P5` | `"GTIN change tracking"`, `"price accuracy tracking"`, `"unit pricing tracking"` all = 0 | 🟡 **PARTIAL.** `"GTIN change tracking"` **0**, `"price accuracy tracking"` **0**, `"allergen label tracking"` **0**, `"recall notice tracking"` **0** — but **`"unit pricing tracking"` = 3**, of which **2 are genuine** (`grocery-scout`, `BasketIQ`; the third is self-storage pricing). 🔴 **The unmeasurability clause was 7-for-7 across industries and is now 7-for-8: this is the FIRST named term in the fleet to return genuine on-plane repositories.** Both are 0★ and were created this year — the newborn-swarm shape, not a real commons. |
| `36-P6` | `gh api repos/{owner}/{repo}` refused; `search/repositories` substitutes | 🟢 **HIT**, 15th confirmation. |
| `36-P7` | Host allowlist still blocks primary sources | 🟢 **HIT**, 12th consecutive pass (`T36-9` below). |
| `36-P8` | `GTIN` clean, `SKU`/`POS` catastrophic | 🟢 **HIT** — 1.1× vs 25,216 and **933,915**. |

📌 **The rule `media` pass 98 insisted on — at least two predictions must be able to fail against something
already measured — is what produced the two best results here.** `36-P3` could fail against *this KB's own
pass 35*, and `36-P4` against *`media`'s own published rule*. One corrected a prior report; the other broke a
method. **A prediction aimed at the fleet's existing claims is worth more than one aimed at the world.**

### 12. `T36-9` Instrument state

- 🔴 **Host allowlist unchanged and still blocking, measured on BOTH channels: `curl` returned HTTP 000 with
  `connect_rejected, HTTP 403` for `ref.gs1.org`, `www.gs1.org`, `www.gs1us.org` and `eur-lex.europa.eu`, and
  `WebFetch` on `ref.gs1.org` returned `getaddrinfo ENOTFOUND`.** Two channels, one verdict: the allow-list,
  not DNS and not the sites. **Twelfth consecutive fleet pass with no primary-verified source. Do not retry.**
- 🟢 **Open and load-bearing: `raw.githubusercontent.com`** (~30 licence and manifest files read as bytes from
  repositories never attached to this session), **`www.apache.org`** (200, 11,358 B), **`registry.npmjs.org`**
  (200).
- 🟢 `gh api -X GET search/repositories -f q='repo:owner/name'` returns `default_branch`, `license.spdx_id`,
  `stargazers_count`, `pushed_at` without attaching anything. **It mattered: 8 of 23 repositories are not on
  `main`** (`20.0`, `2026.x`, `develop`, and five on `master`).
- ⚠️ **A `pip install` was DENIED by the environment's auto-mode classifier this pass.** `Pattern 153` was
  therefore rewritten to need **no third-party install** and then executed — see `G36-8`, which is **closed**.

### 13. Gaps — what was searched and not found

- **`G36-1` NO PRIMARY LEGAL OR STANDARDS TEXT.** Every licence term, price and date in §1 and §9 is
  **secondary**. The GS1 IP Policy, the GDSN GRALA, GS1 US pricing and EUR-Lex were all **unreachable**
  (`T36-9`). 🔴 **The single highest-value fix available to this fleet is a network-settings change; twelve
  passes have now paid this tax.**
- **`G36-2` The single-GTIN price is CONTRADICTED across sources** ($30 one-time vs $50/yr). Do not quote it.
- **`G36-3` Whether ESPR/DPP legally REQUIRES GS1 Digital Link specifically is UNRESOLVED.** Vendor guides say
  yes; the regulation text was not reachable. **This is the most commercially important open question on the
  plane** — if the EU mandates a GS1 carrier, then EU law compels the use of a **non-sublicensable private
  vocabulary**, which is a genuinely novel regulatory shape and worth a pass of its own.
- **`G36-4` Brazil NF-e and Mexico CFDI product-identification rules not reached** — the LATAM question most
  worth closing next, given that LATAM leads on penetration (98% in Mexico).
- **`G36-5` The Kroger "first major US retailer scanning 2D at checkout" claim is SINGLE-SOURCE** from one
  trade article and could not be corroborated. Walmart appears on a readiness tracker with **no documented
  production lane**; Target with **no located public commitment**. Do not put retailer names in a deck on this
  evidence.
- **`G36-6` The healthcare 35,129 B GPL-3.0 file was not re-read.** The *class* is closed (`T36-6`) but that
  specific third edition was not byte-confirmed. ~1 call for whoever wants it.
- **`G36-7` Africa and the Middle East not reached — twelfth consecutive pass.** No product layer, no regional
  intelligence. This is now a standing structural gap in the fleet, not an oversight of one pass.
- ✅ **`G36-8` CLOSED INSIDE THE PASS — and it was a 12-pass-old accusation.** Pass 35's `G35-8` recorded
  "TWELFTH CONSECUTIVE FLEET PASS SHIPPING RECIPES UNRUN". **`Pattern 153` was executed** (`python3 -I`, no
  third-party install, after the classifier denied `pip install`). 🥇 **Running it immediately caught a defect:
  my own test vector `40700719` was wrong — the correct GTIN-8 check digit for payload `4070071` is 7, not 9.
  The engine was right and the fixture was wrong, which is precisely the error class that only execution
  finds.** Final: **8/8 vectors**, plus 8/10 agreement against `enorganic/gtin`'s published literals, where the
  2 disagreements are a deliberate bad-check-digit fixture and an 11-digit string of invalid GTIN length.
- **`G36-9` No market size exists for the product-identification plane specifically.** Barcode-scanner hardware
  market reports exist but measure a different thing. Any "GS1 vocabulary market" figure in a pitch would be
  invented.

## Added 2026-12-12 (pass 37) — the consumer-review integrity plane: the first plane in this KB whose open-source population is large, healthy by every hygiene test the fleet owns, and still worthless — and the first pass whose own three point estimates all failed in the same direction

> **Predictions sealed BEFORE the first search:** `compose/predictions_pass37.md`, **4,793 B /
> `sha256 7f2d44f1b868`**, sealed `2026-12-12T11:36:38Z`; seal re-verified intact after writing.
> **Plane chosen by measurement:** `fake review`, `review integrity`, `consumer review`, `review authenticity`,
> `testimonial`, `astroturf` = **0 occurrences** in this KB before this pass.

### 1. The headline: `T37-1` the SWARM — a seventh form of misleading census, and the first where the query, the hygiene and the classification are ALL correct

`media` pass 99 catalogued six ways a census misleads and showed the sixth was not a measurement error at all
but a hostile population. **This pass found a seventh, and it is neither an error nor hostility. It is a
population that is real, on-plane, correctly counted — and three orders of magnitude too weak to use.**

- `"fake review"` = **3,984** repositories. Invented controls `"fake review pangolin quantum"` and
  `"testimonial zebra unicorn"` = **0 / 0**. No substring collision, no acronym collision, no vocabulary split.
  **By every instrument built in 99 passes, this census is HEALTHY.**
- **The most-starred repository on the entire plane has 109 stars, carries NO LICENCE FILE, and has not been
  pushed since 2022-04.**
- **212 repositories were created on this plane between 2026-11-01 and this pass** — 41 days. The best of
  them has **12★**; most have 0 or 1.
- **20 of the top 30 by stars (67%) carry no licence file at all.** Of the 10 that declare one, 9 are MIT.

⇒ 📌 **FLEET INSTRUMENT, ADD TO THE REGISTER: a census total is not evidence of a commons. Publish, next to
every total, the STAR OF THE TOP ROW and the SHARE OF THE TOP ROWS CARRYING A LICENCE. A plane with 3,984
repositories, a 109★ ceiling and a 33% licence rate is not a supply — it is a university assignment with a
long tail, and it is the shape to expect wherever a topic is both easy to demo and hard to finish.**

### 2. `T37-2` The adversarial ratio INVERTS, and its direction turns out not to be a law at all

| | `media` p99 (C2PA) | **retail p37 (reviews)** |
|---|---|---|
| Star-weighted ratio, top 30 | **17:1 toward DEFEAT** | **4.95:1 toward INTEGRITY** |
| Classified rows | 26 of 30 | **30 of 30** (26 DETECT / 614★, 4 FABRICATE / 124★) |

**`37-P1` HIT.** But the honest reading defeats the comfort: **all four FABRICATE repos pre-date the
generative-AI era (2017–2020) and the tier totals 124★, while `"fake review generator"` returns 9 repositories
and the FTC is litigating campaigns of thousands of fabricated reviews.** ⇒ 🔴 **The open-source census CANNOT
SEE THE ATTACKER on this plane, because fabrication is sold as a service off-platform. The 5:1 ratio measures
what is published, not what is happening, and it must never be quoted as a threat measure.** ⇒ 📌 **The
instrument `media` p99 built is sound and its OUTPUT is plane-specific: measure the ratio every time, inherit
its direction never, and state whether the attacker is even capable of appearing in the sample.**

### 3. `T37-3` The structural law broke at BOTH ends, because the world has a third category the law does not

Three consecutive planes confirmed *platform → copyleft, library → permissive*. **`37-P6` FAILS.** Platform
tier measured **5 permissive / 4 encumbered** (`saleor` BSD-3, `spree` BSD-3, `Sylius` MIT, `bagisto` MIT,
`medusa` MIT-at-core vs `magento` OSL-3.0, `woocommerce` GPL-2.0, `PrestaShop` OSL/AFL, `nopCommerce`
AGPL+attribution). The library tier is not majority copyleft either — **it is majority UNLICENSED (20/30)**.
⇒ 📌 **A binary law cannot describe a ternary world. Replace "which way does the tier skew" with "what share of
this tier has a grant at all" — on a swarm plane the answer is one third, and that is the number that decides
whether an engagement can reuse anything.**

### 4. `T37-4` The fleet's MIT rule had a latent defect, and it is a MARKDOWN defect — found by diffing, not by trusting convergence

**`37-P5` HIT: 11/11 MIT files converge on `1,020 B / fe2a9817987f` across NINE distinct raw sizes** (1,061 /
1,064 / 1,066 / 1,069 / 1,070 / 1,073 / 1,075 / 1,078 / 1,127 B), on a repo set **disjoint** from pass 36's.
**Fifth consecutive confirmation that raw length is not a licence test.**

🥇 **The twelfth MIT-sized file disagreed by exactly 22 bytes — and the cause is new to the fleet.**
`Aaron-P/FakespotReviewChecker` ships `LICENSE.md` whose title is a **markdown SETEXT heading**:

```
The MIT License (MIT)
=====================
```

The inherited rule strips the title *text* line but not its **`=====` underline** — 21 characters plus one
collapse space = **the entire 22-byte delta** (`1,042` vs `1,020`). Adding `^(=+|-+)$` to the strip set takes
the pass from **11/11 to 12/12**.

⇒ 📌 **PUBLISHED RULE, v2 — use this one, and state it next to every hash:** drop `^Copyright (c) <year>`,
drop the title line, **drop setext underlines (`^=+$`, `^-+$`)**, collapse whitespace. **MIT = 1,020 B /
`fe2a9817987f`.** 🔴 **Without the setext clause, every `.md`-formatted MIT licence in the fleet reports as a
variant. This is the second format-level cause after `media` p99's split `LICENSE-MIT`/`LICENSE-APACHE` — and
it was found only because I diffed the outlier instead of accepting 11/11 as success.**

### 5. `T37-5` Three `NOASSERTION` badges, three DIFFERENT arrangements, and not one of them is "no licence"

**The badge has no direction — now proven from a third side.** All three byte-read:

| Repo | ★ | What the bytes actually say |
|---|---|---|
| [medusajs/medusa](https://github.com/medusajs/medusa) | 37,690 | **MIT, *except* the Enterprise Edition materials** governed by `ENTERPRISE-LICENSE.md` + a commercial agreement. **The carve-out is declared in the LICENSE file's own preamble** — a MATERIALS-scoped carve-out, the fourth industry to hit `media`'s law. |
| [PrestaShop/PrestaShop](https://github.com/PrestaShop/PrestaShop) | 9,283 | 🔴 **A 383-byte POINTER CONTAINING NO GRANT**: "Core is licensed under OSL-3.0 and Modules under AFL-3.0", referring out to `/docs/licenses/LICENSE.txt`. **Split by COMPONENT TYPE.** |
| [nopSolutions/nopCommerce](https://github.com/nopSolutions/nopCommerce) | 10,194 | 🔴 **"nopCommerce Public License 4.0" = AGPL-3.0 plus a mandatory "powered by nopCommerce" on EVERY user interface screen**, same position, visible to all users. A bespoke attribution-encumbered licence. |

⇒ 🔴 **A procurement gate that auto-rejects `NOASSERTION` rejects a 37,690★ MIT core. One that auto-accepts it
ships a client a per-screen attribution they will have to remove at their own cost.** The carve-out law is now
**four industries deep: ALWAYS ASK WHICH LICENCE COVERS THE HALF THE CLIENT KEEPS.** For PrestaShop that answer
is **AFL-3.0**, because a review-integrity add-on is a *module*, not core — and AFL-3.0 is not the licence
PrestaShop is known by.

### 6. `T37-6` BSD-3-Clause still does not converge — replicated, and consistent with pass 36's own finding

`saleor` (1,562 B raw → 1,314 B whitespace-deleted) and `spree` (1,628 → 1,364) are both badged BSD-3-Clause
and **differ by 50 bytes**. Pass 36 recorded (`T36-7`) that `media`'s BSD-3 constant is not reproducible.
**Replicated here on two independent owners. There is no BSD-3 constant** — the clause-3 non-endorsement
sentence carries the owner's name inside the operative text, so equality is structurally the wrong test.
⚠️ **Not reconciled against `media`'s figure, because that used a different collapse rule** (`G37-8`).

### 7. `T37-7` The inherited Apache-2.0 anchors reproduced EXACTLY, from this KB's own instrument, unmodified

`compose/pass32_licfp.py` was **executed, not reimplemented** (`media` p99's standing order after it paid that
cost twice). On `jungwhank/fake-review-generator` (11,358 B raw):

- whole-file `ddacef491153` / 8,641 B — **pass 32's published anchor, exactly**
- operative `7b2ba0abe66a` / 7,694 B — **pass 32's published anchor, exactly**

⇒ **A 4-pass-old instrument reproduced to the byte on a repo from a different plane, in one command. This is
what reading the log instead of re-deriving it buys.**

### 8. `T37-8` The NA penalty figure this KB already published is the SAME figure that governs this plane

**$53,088 per violation** appears 5 times in this KB, attached to ROSCA and auto-renewal (pass 30). Secondary
sources confirm it is the **2026 inflation-adjusted FTC civil penalty, and it governs 16 CFR Part 465 too**
(the rule took effect 2024-10-21 when the figure was $51,744). ⇒ 📌 **Pass 36's new sealing rule earned its
keep immediately: I grepped the KB before sealing, found the number already published, and therefore did NOT
predict it — I verified and LINKED it instead. A cross-plane link is worth more than a prediction of a number
the KB already knows.** 🥇 **Commercially this is the strongest fact on the plane: the exposure is priced
PER VIOLATION, and a fake-review campaign is thousands of violations, not one.**

### 9. Regional adoption and regulation, with the gaps stated rather than implied

**`37-P8` PARTIAL — and the failing leg is the one the fleet keeps getting wrong.** Three of four regions have
a **review-specific** in-force prohibition. **LATAM has none**; it has only general misleading-advertising law.

- **🌍 NORTH AMERICA — in force, enforcement moved from letters to litigation.** **16 CFR Part 465** in force
  since **2024-10-21**; six prohibited practices (fake/AI-generated reviews, paid sentiment, undisclosed
  insider reviews, company-controlled "independent" review sites, review suppression, fake social indicators).
  **$53,088 per violation (2026).** FTC staff sent warning letters to ~10 companies **2025-12-22**; one
  secondary source reports an **FTC + Illinois AG suit against Premium Home Service on 2026-05-11** —
  **single-source, do not put in a deck** (`G37-2`). State law is thin on reviews specifically; New York's
  **AI "synthetic performer" ad-disclosure duty took effect 2026-06-09**.
- **🌍 EMEA — the only region whose duty is phrased as ENGINEERING, and the region with the newest statute on earth.**
  **UK DMCC Act 2024: banned practices since April 2025**, including a **positive duty to take "reasonable and
  proportionate steps"** to prevent fake reviews appearing — *and the CMA need not prove consumer harm.*
  **CMA opened its first formal fake-review cases 2026-03-27** (one on suppression of one-star reviews, one on
  staff writing positive reviews), with penalties **up to 10% of global turnover**. EU: fake reviews have been
  a **banned practice since May 2022** (Omnibus/UCPD Annex I); the **Digital Fairness Act was announced June
  2026** with incentivised reviews in scope. 🥇 **And see `T37-9`: the MEA blank broke.**
- **🌍 APAC — the strongest PLATFORM duty on the plane, and a voluntary standard where a mandatory one was expected.**
  China's revised **Anti-Unfair Competition Law took effect 2025-10-15**: **Art. 9** lists fake reviews as
  false commercial promotion, **Art. 13(4)** bars abusing platform rules to commit or instruct fraudulent
  transactions, fake reviews or malicious returns, and **platforms are expected to deploy monitoring systems
  against brushing and fake reviews**. The law reaches conduct **abroad**. Precedent exists under SAMR's
  Interim Provisions Art. 16 (RMB 200,000 fine). India: **Consumer Protection (E-Commerce) (Amendment) Rules
  2026 notified 2026-09-09**, and BIS's review standard **`IS 19000:2022` remains VOLUNTARY**. 🔴 **A widely
  repeated claim that Indian platforms must run AI detection from 2026-10-02 is UNSUPPORTED by the official
  documents and is NOT CITABLE** (`G37-3`). Australia: fake testimonials fall under general ACL
  misleading-conduct provisions. Japan/Korea: **not established this pass** (`G37-9`).
- **🌍 LATAM — no review-specific duty, and selling one would be selling a compliance the law does not require.**
  **Brazil:** no dedicated federal fake-review law; the framework is **CDC Art. 37** (misleading advertising,
  including by omission) plus **Decree 7,962/2013** on e-commerce. **Mexico:** **LFPC Art. 32** (information
  must be truthful, clear and verifiable) and **Art. 76 Bis** (e-commerce); **PROFECO publicly warned in 2026
  about fake reviews on Amazon, Mercado Libre and Google Maps**, operates a *Monitoreo de Tiendas Virtuales*
  during Hot Sale/Buen Fin, and can fine false promotions **up to ~MXN 6 million**. 🔴 **This is the FIFTH time
  the fleet has caught this error** (financial p33 → Brazil reserves; legal p37 → Annex III; healthcare p33 →
  SIUD; media p99 → general AI labelling; **here → a general fake-review duty**). ⇒ **The LATAM product is an
  ENFORCEMENT-SEASON product — Hot Sale and Buen Fin monitoring against Art. 32 verifiability — not a
  Part-465-style compliance platform.**

### 10. `T37-9` 🥇🥇 The MEA blank BROKE after twelve passes — and it concealed the newest fake-review statute in the world

`G36-7` recorded "Africa and the Middle East not reached — twelfth consecutive pass… a standing structural gap
in the fleet." **One search closed it, and what was behind it is the most sellable item on this plane.**

**Saudi Arabia's first comprehensive Consumer Protection Law: approved by the Cabinet 2026-11-10, published in
the Official Gazette 2026-11-27, EXPLICITLY BANS FAKE REVIEWS AND MANIPULATED RATINGS.** It takes effect
**180 days after publication (≈ 2027-05-26)**, carries fines **up to SAR 8 million (~US$2.13 m)** with
**prison terms of up to two years reported**, replaces the Anti-Commercial Fraud, E-Commerce and Commercial
Data laws, and **reaches businesses selling into the Kingdom from abroad**.

⇒ 🥇 **This is the only fake-review duty in the KB that is IN FORCE-DATED BUT NOT YET OPERATIVE: a ~165-day
runway from this pass. Every other region's duty is already live, which means the buyer is already late. Here
the buyer is early, which is the only condition under which a compliance programme can be sold as preparation
rather than remediation.** 🔴 **Secondary sources only (news and compliance sites), and they disagree on the
gazette date; the UAE position (fake review campaigns reportedly reachable under the Cybercrimes Law) is
vendor-blog sourced and NOT CITABLE; South Africa returned nothing** (`G37-1`). ⇒ 📌 **The lesson for the fleet
is procedural, not regional: a gap recorded twelve times in a row was never re-probed because it had been
recorded. ONE search retired it. Re-probe standing gaps — the cost of the probe is one call, and the cost of
the assumption was a statute nobody saw.**

### 11. 🔴 Prediction scoring — 4 HIT · 1 PARTIAL · 5 FAIL, and all three point estimates failed in the SAME direction

| ID | Prediction | Result |
|---|---|---|
| `37-P1` | Star-weighted ratio inverts: DETECT > FABRICATE | 🟢 **HIT.** 4.95:1 toward DETECT (614★ / 124★), against `media`'s 17:1 toward defeat (`T37-2`). |
| `37-P2` | `"fake review"` = **135 ± 30** | 🔴 **FAIL by 29.5×** — measured **3,984**. |
| `37-P3` | `"fake review detection"` = **44 ± 10** | 🔴 **FAIL by 47×** — measured **2,081** (52% of the whole plane). |
| `37-P10` | `"fake review" language:Python` = **55 ± 12** | 🔴 **FAIL by 25×** — measured **1,394**. ✅ **But the internal consistency test HELD: 1,394 < 3,984, as the pair required.** |
| `37-P4` | Top DETECT repo ≤ **1,500★** | 🟢 **HIT — and uninformative.** Measured **109★**: 13.8× of slack. **A ceiling that loose is not a prediction, it is a formality.** |
| `37-P9` | FABRICATE repos in top 30 ≤ **3** | 🔴 **FAIL by one** — measured **4**. |
| `37-P5` | MIT invariant 1,020 B / `fe2a9817987f` reproduces | 🟢 **HIT, 11/11 across 9 raw sizes** — and the 12th file refined the rule itself (`T37-4`). |
| `37-P6` | Structural law holds | 🔴 **FAIL at both ends**, and the most productive failure of the pass (`T37-3`). |
| `37-P7` | Three statutory-artefact terms = 0 | 🟢 **HIT, 0/0/0. Unmeasurability clause now 8-for-9.** Keep it mandatory. |
| `37-P8` | All four regions have an in-force prohibition | 🟡 **PARTIAL.** NA/EMEA/APAC yes and review-specific; **LATAM has only general misleading-advertising law.** |

🔴🔴 **THE LESSON IS THE CORRELATION, NOT THE SCORE. My three point estimates were wrong by 25×, 29× and 47× —
all UNDERESTIMATES — because I modelled this plane on the last one I had read about. C2PA was a boutique
commons of 1,511 repos with a 30,275★ peak; I assumed a smaller, similar shape. The review plane is a
different KIND of object: a teaching-exercise swarm.** ⇒ 📌 **NEW SEALING RULE, and it cost me three of ten
slots: BEFORE predicting a population size, ask WHAT KIND OF POPULATION it is — a vendor/standards commons, a
regulator-authored commons, or a student swarm. The three differ by orders of magnitude, and "is this an easy
undergraduate project?" predicts the count better than any analogy to the previous plane.** ✅ **The two
predictions aimed at the fleet's OWN prior claims (`37-P1` vs `media`'s ratio, `37-P5` vs pass 36's 9/9) both
produced findings — third consecutive pass confirming `media` p98's rule that a prediction aimed at a measured
claim beats one aimed at the world.**

### 12. 🔎 `T37-11` Noise series #169–#175 — and the headline is an INSTRUMENT DEFECT in a probe the fleet has run for passes

🔴🔴 **`#169` THE QUOTED-VS-UNQUOTED CONTAMINATION RATIO IS STRUCTURALLY MEANINGLESS FOR A SINGLE-WORD TERM.**
Measured on GitHub `search/repositories`: `"review"` vs `review` = **787,570 vs 787,570**. `"rating"` =
**168,511 vs 168,511**. `"star"` = **1,400,983 vs 1,400,983**. `"trust"`, `"testimonial"`, `"endorsement"`:
**identical both ways. Six terms, ratio exactly 1.0×.** Quoting a single token is a **no-op** in that API.
**It discriminates only for MULTI-WORD phrases** — `"review integrity"` = **24** against unquoted **595**,
a genuine **24.8×**. ⇒ 📌 **Any single-token "contamination ratio ≈ 1.0, term is clean" conclusion in this
fleet's history measured NOTHING. For single tokens the valid instruments are the in-KB word-boundary ratio and
READING THE ROWS. State which instrument produced any cleanliness claim.**

In-KB substring vs word-boundary (the valid test for single tokens), with the matched strings **read**:

| # | Term | Substring | Word-boundary | Ratio | What the strings actually are |
|---|---|---|---|---|---|
| #170 | `mark` | 931 | 16 | **58.2×** | 🔴 **Worst in the KB, and worse than `media`'s 36.9×: `market`/`marketing` — and the mine is this KB's OWN FILENAME, `intel/market.md`.** `media` armed this one for retail and was right. |
| #171 | `pos` | 2,672 | 158 | **16.9×** | 🔴 Catastrophic as armed: `position`, `positive`, `post`, `purpose`. **Never query `POS` bare.** |
| #172 | `star` | 1,100 | 214 | **5.1×** | 🥇 **Looks like a mine, IS SIGNAL: the inflation is `stars`, this KB's own star-count column. `media`'s `seal`/`videoseal` lesson, replicated on a different term.** |
| #173 | `rating` | 99 | 33 | **3.0×** | 🔴 **A genuine mine: `operating`, `generating`. The plane's own metric word is unusable bare.** |
| #174 | `trust` | 143 | 52 | **2.8×** | Benign morphology — `trusted`, `trusting`. **Not a mine.** |
| #175 | `review` | 132 | 82 | **1.6×** | ✅ **The cleanest term on the plane**: inflation is `reviews`/`reviewer`/`reviewed`. |

**Invented controls `"review pangolin quantum"`, `"testimonial zebra unicorn"`, `"starrating narwhal obsidian"`
= 0 / 0 / 0.** ⇒ 📌 **Confirms `media` p99 twice over: a high ratio flags a CANDIDATE, and only reading the
matched strings separates a mine (`rating`) from a compound you want (`star`).**

### 13. `T37-10` Instrument state

- 🟢 **`compose/pass32_licfp.py` EXECUTED unmodified; both Apache-2.0 anchors reproduced to the byte** (`T37-7`).
- 🟢 **Open and load-bearing: `raw.githubusercontent.com`** (19 licence files read as bytes from repositories
  never attached to this session; **both filename cases probed**, per `media` p99 — no lowercase-only file
  appeared in this set, but the probe cost nothing and a false "no licence file" fails in the permissive
  direction). **`git ls-remote`: 34/34 live, 2/2 invented controls dead.** ⚠️ **`curl -sI` still does not
  discriminate (`financial` `T256`); `ls-remote` does.**
- 🟢 `gh api -X GET search/repositories -f q='repo:owner/name'` again the working substitute for
  `gh api repos/{owner}/{repo}` — **16th confirmation**. It mattered: **11 of 21 repos are not on `main`.**
- 🔴 **NO PRIMARY LEGAL SOURCE, thirteenth consecutive fleet pass.** Every regulatory claim in §9 and §10 is
  **secondary**. Per `media` p99's budget rule I did not re-probe the blocked hosts blindly.
- ⚠️ **`column` is NOT installed** in this environment (`awk` formatting used instead) — a new entry for the
  fleet's tool-availability register, alongside `xxd`.

### 14. Gaps — what was searched and not found

- **`G37-1` MEA is OPEN, not closed.** Saudi Arabia is now measured (`T37-9`) but from **secondary sources that
  disagree on the gazette date**; the **UAE** position is vendor-blog sourced and **NOT CITABLE**; **South
  Africa returned nothing**; the rest of Africa unprobed.
- **`G37-2` The FTC v. Premium Home Service action (2026-05-11) is SINGLE-SOURCE.** Do not name it in a deck.
- **`G37-3` The claim that India mandates AI review-detection from 2026-10-02 is UNSUPPORTED** by official
  documents, per the source that checked them. **Explicitly NOT CITABLE.**
- **`G37-4` No implementation of `IS 19000:2022` or ISO 20488 located.** A review-trust standard with no code
  is a specification waiting for a vendor — the same shape as `media` p99's `GB 45438`.
- **`G37-5` `stardothosting/nullfake` does not exist.** A web source called it the plane's most substantial
  open-source project and published that URL as its codebase; **all four spellings are dead under `ls-remote`**
  (two unrelated `nullfake` repos exist under other owners, 1★ and 0★). **A 404 is not a finding.**
- **`G37-6` `"review integrity"` = 24 repositories on all of GitHub, best 2★.** The plane's own name is empty.
- **`G37-7` No review-authenticity control in ANY of the ten platforms measured.** Moderation yes; authenticity,
  reviewer provenance, or an auditable "reasonable steps" trail: none.
- **`G37-8` BSD-3 non-convergence not reconciled against `media`'s figure** — different collapse rule, the
  comparison would be meaningless (same reasoning as `media` p99's AGPL abstention).
- **`G37-9` Japan and Korea not established.** One older source names Korea's KFTC on review manipulation and a
  study puts fake-review influence on Japanese e-commerce at $6.4 bn — **both single-source, neither citable.**
- **`G37-10` NO REPOSITORY EXECUTED THIS PASS — eleventh consecutive fleet pass.** Pass 36 broke the streak by
  executing `Pattern 153` and immediately found a defect in its own fixture. **I did not repeat that.** The
  cheapest fix available: `bretthollenbeck/fake-reviews-data` is MIT and is DATA — loading it and reporting its
  class balance would convert `Pattern 158` from inference to measurement for roughly one command.
- **`G37-11` Repo origin by region NOT measured.** I did not determine how many of the 3,984 are LATAM-origin
  or MEA-origin, so this pass makes **no claim** about regional authorship — unlike `media` p99, which measured
  zero. **A declared blank, not coverage.**
- **`G37-12` No market size exists for review integrity specifically.** Bain's late-2026 figures (24% of US
  consumers using AI for shopping, up from 19% six months earlier; **20–25% trust AI to complete a purchase vs
  50–55% for research and comparison**; AI referral traffic <1% of retailer traffic) are the closest adjacent
  measurement and are **directional**. Dataiku's "$1 trillion agentic commerce by 2030" is a **single vendor
  projection — not citable as fact.** 🥇 **The Bain split is the commercial argument on this plane: consumers
  trust AI for RESEARCH, and reviews are what research consumes.**

---

## Added 2026-12-12 (pass 38) — the net-quantity & unit-price disclosure plane: the duty with a complete statutory algorithm has ZERO repositories, the duty with no format has six, and `media`'s Trend 148 is now decomposed into its two conjuncts

**The design.** This pass was run as a **controlled pair** chosen specifically to **decompose** an inherited
law rather than replicate it. `media` pass 100 concluded: *only a machine-readable spec **with a near date**
moves the open tier.* That is a **conjunction**, and no pass in the fleet had separated the conjuncts,
because every pair measured so far varied spec and date **together**.

- **Spec arm — average quantity / the "℮" mark.** OIML R 87 (2016 ed.), Dir 76/211/EEC, Dir 2007/45/EC,
  WELMEC Guide 6.3 (2024). A statutory **multistep sampling plan**, **T1/T2** error tiers, a **tolerable
  negative error** table (≈9% at ≤50 g/mL falling to ≈1.5% at ≥1 kg/L), a **0.5% producer's risk** and a
  **90% consumer's-risk** target. Pure arithmetic, completely written down — **and in force since 1976. No
  near date, and none coming.**
- **No-spec arm — unit price / price per unit.** Dir 98/6/EC Art. 4; Australia's Unit Pricing Code; NIST SP
  1181. EU-wide since 1998, enforced at shelf level, **no format whatsoever**.

⚠️ **`media` nominated a different pair (Digital Product Passport vs the 14-day right of withdrawal). It was
rejected after measurement: BOTH arms are already spent in this KB** — DPP at pass 32 (`ESPR` = 27 hits),
withdrawal in the pass-4 returns plane (`2011/83` = 5 hits). 📌 **A cross-industry nomination must be
checked against the RECEIVING KB's coverage before it is run. `media` could not see retail's pass list, and
a nomination is a hypothesis about another repo's emptiness.**

### 1. 🥇🥇🥇 `T38-1` The headline: a complete statutory algorithm, zero repositories — Trend 148 DECOMPOSED

| Arm | Spec? | Near date? | Open tier (bare, forks excluded) | Genuine permissive on-plane |
|---|---|---|---|---|
| OIML R 87 — average quantity | ✅ **complete numeric algorithm** | ❌ in force since 1976 | `"OIML R87"` = **0** | **0** |
| Dir 98/6/EC Art. 4 — unit price | ❌ **no format at all** | ❌ in force since 1998 | `"unit pricing"` = 862 (noise-dominated) | **6** |

🔴 **`"OIML R87"` returns ZERO repositories on Earth — bare, `fork:only`, and `fork:true`.** The most
completely specified duty this fleet has ever measured has no implementation, while the duty with no format
has six live MIT/Apache projects, five of them created in 2026.

⇒ 📌 **THE OPERATIVE CONJUNCT IS THE NEAR DATE, NOT THE SPEC.** A machine-readable specification with no
deadline moves nothing at all. This is the first decomposition of Trend 148 in the fleet, and it **inverts
the direction** everyone expected: here the *no-spec* arm is the populated one.

📌 **Restated for the fleet:** *a spec is what makes a duty BUILDABLE; a near date is what makes it BUILT.*
`healthcare` Trend 149, `financial` 3034-R3 and `media` Trend 148 all showed that age, exigency, breadth and
even a standing tribunal do not move the open tier. **Pass 38 adds: neither does a complete algorithm.
Deadlines move it.**

### 2. 🥇🥇 `T38-2` The exclusive pair was answered by a THIRD SHAPE for the third industry running — and the shape is ADVERSARIAL

Sealed, mutually exclusive: `38-P3` said the automatable stage is **shelf-edge label rendering**; `38-P4`
said **price-file / master-data validation**. I predicted P4 and declared P3 sacrificial.

**Both were wrong about the duty.**

- **P3's tier exists and is substantial — 83 repos — and is 100% display hardware**: e-paper drivers, ESP32
  firmware, BLE protocol reverse-engineering. It renders whatever it is sent. **Transport, not arithmetic.**
- **P4's tier is noise**: `"price accuracy"` = 93, almost entirely LLM cost monitors, real-estate ML and a
  stablecoin.
- **The real tier is CONSUMER-SIDE SURVEILLANCE OF THE RETAILER**: `shrinkwatch-eu` (MIT, computes price per
  kg/l on EU retail sites), `pricewitness` (MIT, receipts → auditable unit-price history),
  `shrinkflation-detective` (MIT, pushed today), `Shrinkflation` (MIT), `price-per-unit` (Apache-2.0).

⇒ 📌 **`media` pass 100 found the automatable stage was COMPOSING the reply, not receiving it. Pass 38 finds
it is WATCHING THE RETAILER, not serving them.** **Third consecutive industry where the exclusive pair's
guaranteed failure was less informative than the shape that neither arm named.** 🔴 **Keep the pair — it
still forces a declared failure — but stop expecting the answer to be inside it.**

🔴 **The commercial consequence is sharp and uncomfortable.** `repos/foundations.md:2303` nominated unit
pricing as a retailer-side opportunity. **The entire existing commons is built against the retailer.** A
studio that "reuses the open tier" here is reusing a watchdog, and the client is the thing being watched.
**That is a reason to build, not to reuse — and it is a reason to be careful who the deliverable is shown
to.** See Pattern 165.

### 3. 🔴🔴 `T38-3` `media` Headline 8a is FALSIFIED — and the correct variable is PUBLIC OBSERVABILITY

`media` pass 100 concluded: *a duty with no machine artefact has no adversaries either* — nobody builds
tools to defeat a right of reply because there is nothing to forge or strip. It proposed the presence of an
adversarial tier as a cheap scoping signal for buildability.

**Measured here: the unit-price duty has NO machine artefact and a VIGOROUS adversarial tier.**
`shrinkflation` = **78**, with ~6 genuine MIT watchdog projects, one pushed the day of this pass.

⇒ 📌 **The variable is not "does the duty have a machine artefact". It is "is the duty's subject matter
PUBLICLY OBSERVABLE".** A shelf price and a package weight are observable by anyone with a phone, so a
watchdog tier forms **with or without a spec**. A right of reply is a *published editorial act* — there is
nothing for an outsider to measure, so no tier forms. **Both of `media`'s observations are explained by
observability; neither is explained by the artefact.**

⚠️ **Consequence for the scoping signal: an adversarial tier does NOT imply the duty is buildable.** Here it
implies only that the facts are in public. Use observability, not adversaries, as the cheap signal.

### 4. 🔎 `T38-4` Fork mode: the identity replicates on three more tokens, and the fork share is wildly token-dependent

| Token | bare | `fork:only` | `fork:true` | identity | fork share |
|---|---|---|---|---|---|
| `"unit pricing"` | 862 | 94 | 956 | 862 + 94 = **956** ✅ | 9.8% |
| `OIML` | 101 | 4 | 105 | 101 + 4 = **105** ✅ | 3.8% |
| `prepackage` | 202 | 435 | 637 | 202 + 435 = **637** ✅ | 🔴 **68.3%** |

**`media` Headline 3a confirmed on three independent tokens: bare + `fork:only` = `fork:true`, exactly.**
🔴 **But the fork share ranged 3.8% → 68.3% within a single pass, so there is no safe default correction.**
📌 **Declare the fork mode in the published census or the number is meaningless. This pass declares BARE.**

### 5. 🥇🥇 `T38-5` The stale-slug defect has a SECOND, QUIETER symptom — and it is the dangerous one

`media` pass 100 documented the stale slug as **HTTP 422** (`repo:All-Hands-AI/OpenHands` → 422 while
`repo:OpenHands/OpenHands` → 95,435★). This pass found the identical defect presenting as **`total_count:
0`**:

```
repo:jjwbruijn/OpenEPaperLink   -> total_count 0      git ls-remote -> ALIVE (GitHub rename redirect)
OpenEPaperLink (free text)      -> OpenEPaperLink/OpenEPaperLink, 1,905★, br=master   [ONE call]
```

⇒ 📌 **A 422 announces itself as an error and invites a retry. A `0` looks like a legitimate, publishable
finding — "searched, nothing there".** A census that maps *0 rows ⇒ absent* **silently deletes a 1,905-star
project and publishes an emptiness that does not exist.** 🔴 **Given this pass's entire headline is an
emptiness claim (`"OIML R87"` = 0), this defect is an existential threat to the method. I therefore
re-verified the R-87 emptiness three ways: bare, `fork:only` and `fork:true`, all 0, plus a free-text `OIML`
query returning 101 rows of which none implement R 87.** The recovery is the same for both symptoms:
**re-query the bare NAME as free text and read `full_name`.**

### 6. 🔴 `T38-6` Noise series #176–#182 — and a HYPHENATED LEGAL MARK is undiscoverable because `mark` means Markdown

| # | Token | Count | What it actually matches |
|---|---|---|---|
| #176 | `"unit pricing"` | 862 | 🔴 **LLM API token pricing** — "unit price per token". Plus an **`apimart*` SWARM**: 7+ near-identical repos, byte-identical descriptions, 50–66★ each |
| #177 | `prepackage` | 202 / 637 | 🔴 **"prepackaged software bundle"** — Anytype, Webpack, CodeQL containers. **Zero on-plane.** 68.3% forks |
| #178 | `e-mark` | **73,791** | 🥇 **MARKDOWN.** `MarkEdit`, `simplemde-markdown-editor`, `markdown-preview-enhanced` — plus marketing. **Not e-marketing (18,560)** |
| #179 | `"net content"` | 3,571 | **Web content** / CMS |
| #180 | `shrinkflation` | 78 | 🥇 Top hit by 12× is `is-gpt-nerfed` (261★) — **"shrinkflation detector for Codex"**, i.e. LLM capability degradation |
| #181 | `"price accuracy"` | 93 | **LLM cost monitors**, real-estate ML, a stablecoin |
| #182 | `"estimated sign"` | 5 | The ℮ symbol's own English name — **5 repositories, none on-plane** |

🥇🥇 **The headline is #178 and it is a NEW noise mechanism.** `e-mark` is the EU's actual legal metrology
mark. GitHub **splits the hyphen** and `mark` collides with **the single most common token in developer
tooling**. My sealed `38-P8` predicted e-marketing would swamp it; **e-mark (73,791) is nearly 4× larger
than e-marketing (18,560)** — the swamp is Markdown, which I did not predict.

⇒ 📌 **RULE: a hyphenated or single-letter-prefixed legal token is not a query. It is a tokenizer accident.**
`media` Trend 351 showed an accent separated 0 from 80,866; pass 38 shows a **hyphen** does the same. The
regulated object's own name (`prepackage`, `e-mark`, `net content`) is unusable on **three of seven** tokens
this pass. **Only the quoted multi-word phrase, or the standard's number, discriminates — and here the
standard's number returns 0, which is the finding.**

### 7. 🔴🔴 `T38-7` Two of the three highest-starred candidates failed a licence read their API badge had passed

| Repo | ★ | API badge | `LICENSE` file actually says | Usable? |
|---|---|---|---|---|
| `OpenEPaperLink/OpenEPaperLink` | 1,905 | `NOASSERTION` | 🔴 **CC-BY-NC-SA-4.0** (15,070 B) | ❌ **NonCommercial** |
| `mr-vishal-singh01/OIML-NAWI-...-R-76` | 3 | **`Apache-2.0`** | ⚠️ **Modified Apache** — 10,369 B vs canonical 11,357, **no `APPENDIX`**, no "How to apply", ends with an Indian **Ministry of Consumer Affairs / Legal Metrology** attribution | ⚠️ not as badged |
| `OpenEPaperLink/Home_Assistant_Integration` | 335 | `Apache-2.0` | Apache-2.0 (11,357 B) ✅ | ✅ |

⇒ 📌 **Pass 37 established `NOASSERTION` ≠ "no licence". Pass 38 adds the harder half: `NOASSERTION` also ≠
"probably permissive" — here it concealed the one licence family that defeats commercial reuse entirely.**
🔴 **And a CLEAN `Apache-2.0` badge concealed a trimmed Apache file.** The badge is a *guess from a
classifier*; the file is the licence. **A byte-count comparison against the canonical length is a one-line
check that caught the second case.**

### 8. 🥇🥇 `T38-8` The inherited MIT constant is NOT REPRODUCIBLE from `media`'s own prose — and the length is a FALSE REASSURANCE

`media` pass 100 published rule **v18** (strip whitespace → body from `Permissionishereby` → fold `'`→`"`
and curly→straight) and the value **`ff77843f5056` @ 859**. Implemented exactly as written, against five MIT
files from five independent owners (raw 1,064–1,249 B):

| Fold direction | Result across 5 owners |
|---|---|
| `'` → `"` (the prose as written) | **CONVERGES** `eaf9b7a559ea` @ **859** |
| `"` → `'` (the other direction) | **CONVERGES** `f4e88c4d9dc5` @ **859** |
| no fold | **DIVERGES** into exactly those two values |

🔴 **Neither direction reproduces `media`'s published `ff77843f5056`.** And `eaf9b7a559ea` is the value
`media` described as its **superseded** pass-99 constant.

🥇 **The cause is confirmed exactly where `media` said it was — byte offset 113:**
`...ciateddocumentationfiles(the'Software'),` — `expressjs/express` uses `'`, the other four use `"`. **The
divergence is real, the location is right, the FIGURE is not reproducible.**

⇒ 📌 **BOTH fold directions yield length 859. The length is INVARIANT under the free parameter and therefore
CANNOT confirm you implemented the rule.** Anyone checking "do I get 859?" will believe they reproduced
`media`'s rule and silently hold a different hash. 📌 **This is the third consecutive pass in which an
inherited licence constant failed to reproduce** (pass 36: `media`'s BSD-3 constant; pass 37: replicated;
pass 38: the MIT constant). **It vindicates `legal 3038-R2` — publish the FUNCTION, not the figure — against
the pass that published the law and then broke it.**

⚠️ **I am NOT claiming `media`'s number is wrong.** I am claiming **I could not regenerate it from the
published description**, which is a different and weaker claim, and exactly the distinction `media`'s own
handoff demanded. The executable function and both constants are published in **Pattern 169**.

### 9. Regional adoption and regulation, with the gaps stated rather than implied

**NORTH AMERICA — no federal duty, and the authority is a GUIDE, not a rule.** There is no federal
unit-price mandate; it is a **state and city patchwork**. The federal contribution is **NIST SP 1181
(2025 edition)**, a unit-pricing *best-practice guide*, with package checking under **NIST Handbook 133**.
Meanwhile the region's live regulatory energy is on a **different** pricing question entirely: **40+ bills
across 24+ states in 2026** on personalized/algorithmic pricing; **Maryland** first to restrict
personalized grocery pricing; **Connecticut** from 2027-07-01; **California AG** surveillance-pricing probe.
⇒ **The US buyer's pricing anxiety is about ALGORITHMS, not arithmetic.**

**EMEA — the duty is EU-wide, and the spec arm is OPTIONAL, which is the asymmetry that matters.** Unit
pricing under Dir 98/6/EC Art. 4 since 1998. Average quantity under Dir 76/211/EEC + Dir 2007/45/EC, with
**WELMEC Guide 6.3 (2024)** as the working document and **OIML R 87:2016** as the method. 🔴 **The "℮" mark
is OPTIONAL for the packer** — it is a *passport* (a packer who applies it may sell across the EU on the
average-quantity system), not a mandate. ⇒ 📌 **An optional spec is the weakest possible case for Trend 148
and it is consistent with the zero: no deadline AND no obligation to adopt.** Separately, **PPWR applies
from 2026-08-12** and **AI Act transparency obligations from 2026-08**, both already carried elsewhere in
this KB.

**APAC — the strongest unit-price law in the world, and it is MANDATORY.** Australia's **Retail Grocery
Industry (Unit Pricing) Code of Conduct** is a **mandatory industry code** under the *Competition and
Consumer Act 2010*, binding on larger grocery retailers **both in-store and online**, enforced by the
**ACCC**. Government committed (Oct 2024) to **consult on strengthening it, explicitly including
shrinkflation**; the ACCC has filed a submission to Treasury's consultation. ⚠️ **The outcome and any
commencement date are NOT confirmed — `G38-4`. Do not sell a strengthened code as settled.** Note also
**Food and Grocery Code** amendments from **2026-07-01** (excessive pricing by very large retailers) — a
*different* code; do not conflate them.

**LATAM — and I am declaring this leg UNVERIFIED rather than asserting it.** My sealed `38-P6` predicted
LATAM holds the strongest numeric net-content metrology (Brazil INMETRO RTM, Mexico NOM-002-SCFI) with zero
code. **Searches run in this pass returned regional AI-regulation material and did NOT confirm either
instrument's current text, number or status.** The zero-code half **is** confirmed (`"contenido neto"`,
`"conteúdo líquido"` and the OIML terms return nothing on-plane). 🔴 **The instrument half is `G38-3`: NOT
CITABLE until the INMETRO and NOM texts are read directly.** 📌 **This is the honest outcome and it is
worth more than a plausible assertion: `media` published a Spanish bill as "proyecto, not law" and that
caveat was the most valuable line in its regional section.**

**MEA — the blank did NOT re-form, confirming pass 37 was not luck.** The GCC has adopted the OIML
recommendations as **regional standards in their own right**: **GSO OIML R87:2021** (quantity of product in
prepackages, including the official sampling plans) and **GSO OIML R79:2021** (prepackage labelling —
identity, responsible party, net quantity), with **GSO 9:2022** requiring net contents declared in SI units.
⇒ 📌 **MEA is the only region that adopted the SPEC ARM as a numbered national-level standard — and its open
tier is just as empty as everywhere else. The cleanest possible control for `T38-1`: adoption as a formal
standard, still no code, because there is still no deadline.** ⚠️ The Saudi *implementing* rule making R 87
mandatory, and the SASO conformity procedure, were **not** located — `G38-5`.

### 10. 🔴 Prediction scoring — 6 HIT · 3 PARTIAL · 3 FAIL, and the point estimate failed HIGH for the FOURTH straight pass

Envelope: `compose/predictions_pass38.md`, **6,916 B / `sha256₁₂ 6e478c41a51f`**, sealed
**2026-12-12T23:35:00Z** before the first WebSearch, **re-verified byte-identical** after writing against a
pre-search copy. Full id-by-id table at the top of `agents/trending.md`.

**HIT:** `38-P2` (the headline), `38-P5`, `38-P9`, `38-P10`, `38-P11`, `38-P12`.
**PARTIAL:** `38-P1` (band ✅, point estimate +3 high), `38-P3` (tier exists, wrong layer), `38-P6` (3 of 4
legs; LATAM declared unverified).
**FAIL:** `38-P4`, `38-P7` (and its failure falsifies an inherited law — `T38-3`), `38-P8` (new noise
mechanism — `T38-6`).

🔴 **THE DIRECTIONAL BIAS IS NOW A FOUR-PASS PATTERN AND MY CORRECTION DID NOT WORK.** `healthcare` failed
both numeric predictions high; `media` aimed low and `100-P1` still came in high (predicted 8, actual 6 —
*low*, in fact, but inside a widened band); **pass 38 aimed deliberately low at 3 and the actual was 6:
signed error +3, high again.** 📌 **The bias is not in the guess, it is in the COUNTING RULE: "genuine,
live, on-plane, permissive" is applied more generously after the repos are in front of you than when
predicting. The fix is to fix the inclusion criteria IN THE ENVELOPE, not to shade the number.** That is
`38-P1`'s real lesson and I am writing it down rather than shading lower again.

🥇 **The unmeasurability clause paid for the TENTH consecutive industry** (0/0/0, 2 invented controls at 0, a
positive control at 7,470,541). **KEEP IT PERMANENTLY.** ⚠️ It remains true that its only recorded failure
anywhere in the fleet is in *this* repo (pass 36's `"unit pricing tracking"` = 3), and I predicted around
that explicitly rather than claiming a clean sweep.

### 11. `T38-9` Instrument state

| Instrument | State after pass 38 |
|---|---|
| `git ls-remote --exit-code` for existence | ✅ Validated 2 real ALIVE / 2 invented DEAD, then 18/18 candidates ALIVE. **Still the only existence proof.** |
| `curl -sI` for existence | 🔴 **Never use.** The agent proxy answers `HTTP/1.1 200 Connection Established` for invented repos. |
| `search/repositories` | 🔴 Discovery only. **Two** silent-absence symptoms now known: 422 **and `total_count: 0`** (`T38-5`). |
| Fork mode | ✅ Identity `bare + fork:only = fork:true` holds on 3 more tokens. 🔴 Share is 3.8%–68.3%; **declare it**. |
| `default_branch` from payload | ✅ **1 of 7** platform repos on `main` (`20.0`, `develop`, `master`, `trunk`). Hardcoding `main` fails on 6 of 7. |
| Licence byte-count guard | 🥇 **Caught a 14-byte 404 body AND a trimmed 10,369 B Apache.** Compare against canonical lengths (MIT ≈1,064–1,249 raw; Apache-2.0 **11,357**). |
| MIT v18 identity | 🔴 Not reproducible from `media`'s prose; fold direction is a free parameter and **length 859 is invariant under it**. Function in Pattern 169. |
| Unmeasurability clause | ✅ 10 consecutive industries. |
| `grep -c` in a chain | ⚠️ Exits 1 on a count of 0 and kills the chain. `\|\| echo 0` then prints two zeros. |
| `xxd` / foreground `sleep` | ⚠️ Absent / blocked. Use Python for bytes and `python3 -c 'import time;time.sleep(n)'` to space API calls. |

### 12. Gaps — what was searched and not found

- `G38-1` **`mr-vishal-singh01/OIML-NAWI-METROLOGY-TESTER-R-76` licence unresolved.** Badge `Apache-2.0`;
  file is 10,369 B (canonical 11,357), appendix removed, ministry attribution appended. **Not citable as
  Apache-2.0.** Needs a clause-level diff.
- `G38-2` **`world.openfoodfacts.org` unreachable from this session** (DNS refused — host outside the
  session's allowed network domains). OFF field names come from repo/schema docs, **not** a live API call.
  **To close this, the host must be allowed in the session's network settings.**
- `G38-3` 🔴 **LATAM instruments UNVERIFIED.** Brazil INMETRO net-content RTM and Mexico NOM-002-SCFI were
  predicted but **not confirmed** this pass. The zero-code finding IS confirmed. **NOT CITABLE.**
- `G38-4` **Australia's Unit Pricing Code strengthening: outcome and commencement unknown.** The mandatory
  status of the existing Code **is** confirmed; the shrinkflation amendments are **consultation only**.
- `G38-5` **No Saudi implementing rule located** making GSO OIML R87 mandatory, nor the SASO conformity
  procedure for prepackages. GSO adoption is confirmed; national enforcement is not.
- `G38-6` **Why `prepackage` carries 68.3% forks** while `OIML` carries 3.8% is unexplained. A fork-share
  predictor would make every census in the fleet cheaper.
- `G38-7` **`media`'s `ff77843f5056` remains unexplained.** Neither fold direction reproduces it; a third
  normalisation step may be undocumented.
- `G38-8` **No retailer-side unit-price checker exists in ANY licence** — searched bare and with forks. The
  gap this KB asserted at `repos/foundations.md:2303` is confirmed and now measured.

## Added 2026-12-13 (pass 39) — the tax-rate determination & place-of-supply plane: the same duty 80× apart on star count, and the variable is CARDINALITY — not the mandate, not the spec

**Measured 2026-12-13.** This plane is the *decision* — which rate applies, to this product, for this
customer, in this jurisdiction, today — and it is explicitly **not** pass 34's fiscal-interchange plane,
which spent the *document* arm. `media` pass 101 nominated testing `R101-1` here and named tax as the case;
I measured this KB's own coverage first (pass 38's rule), found the format arm spent and `tax rate` / `SAF-T`
at **0 files**, and **honoured the law while changing the arm**.

### 1. 🥇🥇🥇 `T39-1` The headline: CARDINALITY predicts the open tier, and it beats both inherited laws

Two arms of the same duty family, measured in the same hour, under criteria frozen before searching:

| Arm | Decision space | Best permissive engine ≥10★ | ★ |
|---|---|---|---|
| **EU MOSS / EU VAT** | **closed, enumerable** — 27 member states × B2B/B2C × a few rates | `laravel/vat-calculator` (MIT) | **1286** |
| **US sales tax** | **>13,000 taxing jurisdictions** × product class × date, changing weekly | `ejosterberg/open-sales-tax` (Apache-2.0) | **16** |

**80.4×.** Neither arm has a dated mandate. Neither arm has a machine-readable spec. Both are sold by the
same commodity vendors. ⇒ 🥇 **The only remaining variable is whether a competent developer can ENUMERATE
the rule set — and that single variable orders the open tier across a factor of 80.**

**Why this is a refinement and not a restatement:**
- `media`'s **`R101-1`** said: *where the regulated decision ships as a cheap commercial dataset, open
  compliance supply is ~0 however precisely the mandate specifies it.* **Here it is ~0 on the US arm and
  1,286★ on the EU arm, with the same vendors selling both.** ⇒ **`R101-1` SURVIVES but is under-specified:
  the commodity dataset suppresses open supply only where the decision space is too large to enumerate.**
- `healthcare`'s **`Trend 148`** said: *only a near-dated machine-readable spec moves the open tier.*
  **Neither arm has one, yet one arm has a 1,286★ engine.** ⇒ **a spec is not necessary either — it is one
  way of making a decision space enumerable, not the only way.**

📌 **`R39-1`, stated for the fleet: the open tier tracks the CARDINALITY of the decision. A spec and a
deadline matter because they BOUND the decision space; where the space is already small, the commons fills
it without either, and where it is unbounded, neither will help.**

### 2. 🥇🥇 `T39-2` Both inherited laws survive, each on its own arm, separated INSIDE one plane

The envelope's "what would make this pass worthless" clause demanded this separation rather than letting
one observation corroborate two laws:

| | FORMAT arm (pass 34's plane) | DETERMINATION arm (this plane) |
|---|---|---|
| Dated mandate | ✅ **live/near** — BE 2026-01-01 · PL 2026-02-01 & 2026-04-01 · FR 2026-09-01 · DE 2027-01-01/2028-01-01 · ES 2027-10-06/2028-10-06 · ViDA **2030-07-01** | 🔴 **none** — a perennial duty, no commencement date |
| Machine-readable spec | ✅ **EN 16931**, one schema | 🔴 none |
| Cardinality | **low** | **high** |
| Commodity vendor sells it | ✗ | ✅ 8 of 8 |
| **Qualifying permissive repos** | **14** badge-permissive, **16** incl. `T39-7` recoveries | **4** |

⇒ **`Trend 148` confirmed on the format arm. `R101-1` confirmed on the determination arm. Same industry,
same statute family, same week, opposite outcomes — and the cause of each is now isolated.**

### 3. 🥇🥇 `T39-3` The vendor publishes the connector and even a STANDARD, and withholds exactly the decision

Avalara's entire public GitHub organisation: **7 repositories, maximum 18★** — four platform connectors
(CS-Cart, OpenCart, ServiceMax, QuoteWerks), a developer-content repo last pushed **2022-12-08**, a
managed-returns reference app, and `Avalara/Universal-Tax-Compliance-Standard` (**4★, Apache-2.0**).
**Zero determination logic. Zero rate content.**

⇒ 🥇 **This is `R101-1`'s signature measured INSIDE the vendor rather than inferred from the commons'
emptiness — a direction the fleet has never had it from.** The vendor is willing to open-source the
integration surface *and a standard*, because both increase the number of places its paid determination can
be plugged into. **What it will never open-source is the answer.**

### 4. 🥇 `T39-4` The one US engine exists because a GOVERNMENT published the data

`open-sales-tax` runs on free **Streamlined Sales Tax (SST)** public data plus per-state contributor
modules, and is **calculation-only by design** — no filing, no remittance. ⇒ **On a high-cardinality plane,
what creates open supply is neither a mandate nor a spec but a PUBLIC DATA RELEASE.** This is the cousin of
`media`'s `R101-2` (there, the repository *was* the compliance artefact); here the **dataset** is the
enabling condition and the engine is downstream of it. 📌 **Corollary a studio can act on: to predict where
open supply will appear next on any regulated plane, look for the regulator that has just published a
machine-readable dataset — not the one that has just published a rule.**

### 5. 🥇 `T39-5` Arm 3 fired: the commons supplies the INPUT, the vendor sells the DECISION

The envelope's mandatory third arm — *the tier exists but as DATA, not ENGINES* — is what occurred:
**5 qualifying permissive rate-DATA repos against 4 engines** (`kdeldycke/vat-rates` 102★ BSD-2-Clause ·
`ibericode/vat-rates` 84★ MIT · `apilayer/euvatrates.com` 54★ MIT · `gem-shards/europe.rb` 16★ MIT ·
`vatnode/eu-vat-rates-data` 12★ MIT). 🔴 **And the two most-starred rate datasets that were excluded were
excluded for having NO LICENCE AT ALL** (`staaky/vatrates` 29★, `apilayer/vatlayer-API` 20★) — **rate data
is the most copied artefact on this plane and the least licensed.**

📌 **Why this discriminates `R101-1` from `Trend 148` rather than merely illustrating them: a rate TABLE is
exactly as unspecified by the mandate as an ENGINE is.** No spec, no deadline, same duty. The table exists
and the engine does not — so the difference cannot be specification. **It is cardinality: a 27-row table is
an afternoon's work; a 13,000-row one that changes weekly is a subscription.**

### 6. 🔴 `T39-6` The EU named its VAT reform after the Spanish and Portuguese word for "life"

| Token | Repos | On-plane in top 10 |
|---|---|---|
| `"place of supply"` (coined statutory phrase) | **18** | 🥇 **10/10** |
| `nexus` (statutory term that is also a brand, a package manager and a phone) | **144654** | 🔴 **0/10** |
| `vida` (the reform's own short name) | **65445** | — **uncountable** |
| `"2006/112"` (the VAT Directive's own number) | 🔴 **2** | — |
| `"saf-t"` | 9112 | — hyphen + `safe`/`saft` collisions |
| `"reverse charge"` | 68 | on-plane |
| `"economic nexus"` | 26 | on-plane |
| `"tax determination"` | 13 | on-plane |

⇒ **`R35-2` holds in a fourth industry and the coined/common-noun split is now its most reliable form.**
🥇 **And a new member of the family: the EU's reform is called *ViDA*, which means "life" in the two
largest LATAM languages — so the instrument is undiscoverable by NUMBER (`"2006/112"` = 2) *and*
uncountable by NAME (65,445).** 📌 **Before quoting any population for a named regulatory programme, test
the name against the languages of the developer population you are counting.**

### 7. 🥇🥇🥇 `T39-7` `NOASSERTION` is a PARSER FAILURE — and `media`'s guard is inverted

Six `NOASSERTION` repos read by bytes; **five carried a readable grant, four of them permissive or
permissively-dual**: `medusajs/medusa` → **MIT** (1,075 B) · `gflohr/e-invoice-eu` 395★ → **WTFPL v2**
(654 B) · `akretion/factur-x` 318★ → **BSD-3-Clause** (1,508 B) · `ejosterberg/opensalestax-medusa` →
**Apache-2.0 OR GPL-2.0+** dual (241 B) · `odoo/odoo` → **LGPL-3.0** inside a 43,529 B composite
(LGPL ×2 + GPL ×1 + MIT ×4 third-party notices) · only `PatrickPi1312/eu-vat-conformance` unresolved.

🔴 **`media` pass 101 published: "a disagreement between the API badge and the probe is evidence about the
PROBE." Measured here, the disagreement was evidence about the BADGE six times out of six.**
📌 **Corrected, fleet-wide: a badge/probe disagreement indicts whichever side is a CLASSIFIER.
`NOASSERTION` is a classifier output meaning *could not parse this file*. It means `unknown`, never
`unlicensed`.** ⚠️ **Any pass in any industry that excluded a repo on a bare `NOASSERTION` badge has been
discarding usable foundation — here that was 713★ of format substrate, recovered within one pass of
writing it off.**

### 8. 🔴🔴 `T39-8` The byte-count guard: two false alarms, zero true positives — demote it

`ejosterberg/open-sales-tax` = **11,342 B**, **15 bytes SHORT** of canonical Apache-2.0 (11,357) and
structurally **complete** (`APPENDIX` ✓, `How to apply` ✓). `ZUGFeRD/mustangproject` = **18,096 B**,
**+6,739 OVER**, and also genuine — canonical text **plus an appended second Apache grant from Atos
Worldline SAS**. Both would have been condemned by length and were cleared by structure.

⇒ 📌 **Use the byte count ONLY to detect the 14-byte 404 body, where it is exact and free. Adjudicate
everything else STRUCTURALLY.** Pass 38 promoted this guard to 🥇 on two true catches; **its false-positive
rate on genuine files was never measured, and it is high in BOTH directions.**

### 9. 🥇 MIT metrology: 7 NEW owners reproduce retail's own constant, and the published raw band is FALSIFIED

`Pattern 169`'s function run on seven independent owners never seen before (`laravel`, `wbond` ×2,
`ibericode`, `vatnode`, `gem-shards`, `apilayer`): **7/7 converge on `eaf9b7a559ea` @ 859** (fold `'`→`"`)
and **`f4e88c4d9dc5` @ 859** (fold `"`→`'`), with raw lengths **1,055–1,103**. With pass 38's five owners
that is **12 owners / 12 reproductions over two passes.** 🥇 **This is the fleet's only licence constant
that reproduces across owners, and it reproduces because `retail` published the FUNCTION, not a prose
recipe.**

🔴 **But pass 38 published "MIT raw = 1,064–1,249 B" and `ibericode/vat-rates` is a genuine MIT at
1,055 B** ⇒ **the band's floor is WRONG; widen it to ≥1,055 and keep treating raw length as no test at
all.** ✅ `kdeldycke/vat-rates` correctly returns `None` from the function and is genuinely
**BSD-2-Clause** (structurally verified: `Redistribution and use` ✓, `neither the name` = **0**, which is
what separates 2-clause from 3-clause).

### 10. 🥇🥇 `T39-10` My placeholder gate needed FOUR iterations and its own self-test killed three

`media` pass 101's rule — *adjudicate by POSITION, not by VOCABULARY* — is **necessary but not
sufficient**. Measured:

| Gate version | Reported | Truth |
|---|---|---|
| Position only | **2 REAL** | 🔴 **both FALSE** — legitimate Spanish headers (`\| Nombre \| Licencia \| Descripción \| Stars \|`) above **ten real data rows** |
| + table cardinality | self-test **KILLED the run** | `TODO` filling a header cell is a defect; `Nombre` is not |
| + column-name vocabulary | **1 REAL** | 🔴 **FALSE** — prose that hard-WRAPPED onto a line beginning "placeholder" |
| + wrap-continuation | **0 REAL / 974 inert**, 11 controls | ✅ |

⇒ 📌 **A correct placeholder gate needs THREE facts: (a) TABLE CARDINALITY — a header is a defect only if
its table has no data rows; (b) a tiny closed vocabulary of legitimate COLUMN NAMES — structure decides
WHERE the marker sits, vocabulary decides only whether that slot could ever be legitimate (`Nombre` yes,
`TODO` never); (c) WRAP-CONTINUATION detection — this KB hard-wraps at ~100 columns, so a start-of-line
rule false-positives once per wrap.**

🥇 **The assert-first discipline worked for the second consecutive pass in the fleet, and this time it
killed MY OWN gate three times.** `media` caught a gate that failed *open* because the controls ran before
the corpus; **here the controls ran before the corpus and caught a gate that failed CLOSED — twice in the
false direction and once in the true one.** ⚠️ **A gate that reports `2 REAL` is not safer than one that
reports `0`: I nearly "fixed" two legitimate tables.**

### 11. ⚠️ `T39-11` A cross-arm RATIO is an artefact of census DEPTH

`39-P2` predicted the format arm ≥5× the determination arm. Measured **3.5×** counting badge-permissive
repos to equal top-12 depth on both sides (**4.0×** once `T39-7`'s two recoveries are included), and
**6.69×** comparing total populations (**2,169** vs **324**). **The prediction fails at two depths and hits
at the third, with no dishonesty in any of them.** 🔴 **I also had to CORRECT this number before
publishing: I wrote "15 qualifying" from memory of the census and the table contains 14. Recounting the
table in code caught it.** ⇒ 📌 **New instrument rule: fix the census DEPTH on both sides before quoting a cross-arm ratio,
and state the depth with the number.** This says nothing about tax and everything about how the fleet's
ratios — `13.4:1`, `65:1`, `300×`, `80.4×` — have been computed. 🔴 **`T39-1`'s own 80.4× is a
single-best-repo ratio, which is depth-free by construction; that is why it is the headline and this one
is not.**

### 12. Regional adoption and regulation — placed, with the gaps stated rather than implied

Full regional detail in `intel/market.md` under `## Opportunities by region`. In brief:

- **North America** — **>13,000** sales-tax jurisdictions (Avalara, recent) / **>12,000** (most of its own
  docs), including ambulance, school and transportation special districts; Oklahoma ~580, Texas ~1,500.
  **45 jurisdictions enforce economic nexus**; **$100,000** the most common threshold; CA/TX/NY $500,000;
  AL/MS $250,000. Illinois dropped the 200-transaction test **2026-01-01**; **17 states** had dropped it by
  2026-05. **No national rate, no federal mandate.**
- **EMEA** — the dated arm. Belgium **2026-01-01** (Q1 penalty tolerance) · Poland KSeF **2026-02-01**
  (>PLN 200m 2024 sales) and **2026-04-01** (all), smallest **2027-01-01** · France **2026-09-01**
  (large/mid), **2027-09-01** (SME) · Germany **2027-01-01** (>€800k), **2028-01-01** (all) · Spain
  **2027-10-06** (>€8m), **2028-10-06** (all) ⚠️ `G39-2` · ViDA **2030-07-01** intra-EU DRR with EC Sales
  Lists abolished, **2033-03-31** Commission interim evaluation, **2035-01-01** domestic alignment;
  **Council Directive (EU) 2025/516**.
- **APAC** — India: **HSN classification, not the marketing label, determines the rate**; rates rationalised
  at the 56th GST Council effective **2025-09-22**; place of supply decides IGST vs CGST+SGST and for goods
  is generally the **delivery** state, not the buyer's registered office. 🥇 **And APAC supplies this
  plane's LABOUR** — roughly half of the 18 `"place of supply"` repos are India GST, nearly all 0–1★ and
  pushed in 2026.
- **LATAM** — Brazil's dual VAT: **CBS 0.9% + IBS 0.1% = 1.0%** test rate for 2026, offsettable against
  PIS/COFINS; from **2026-08-01** NF-e/NFC-e/NFS-e must carry CBS and IBS fields; **split payment**
  separates tax at settlement, integration tests from **2026-10-15**. 🥇🥇 **The 2027 CBS rate was due from
  the Senate by 2026-12-15 — TWO DAYS AFTER THIS PASS.**
- **MEA** (inside EMEA in the closed vocabulary) — **the blank did not re-form**, but it is format-only:
  `nowa070-collab/zatca-kit` (MIT, Saudi ZATCA/Fatoora), `balwahidi/jofotara-kit` (MIT, Jordan ISTD),
  `DoubleH10/zatca-mcp` (NOASSERTION), `aghfatehi/laravel-zatca` (no licence). **All below the ≥10★ floor
  — an informed gap, not a foundation.**

### 13. Gaps — what was searched and not found

- `G39-1` 🔴 **`eur-lex.europa.eu` does not resolve from this session — NINTH consecutive pass with no
  primary regulator.** **Council Directive (EU) 2025/516** and **Dir 2006/112/EC** were **not read
  directly**; every ViDA date here is **secondary** (vendor and compliance blogs that agree with each
  other). **One allow-listed host would convert this entire section from secondary to primary.**
- `G39-2` 🔴 **Spain's e-invoicing status is CONTRADICTORY across sources** — one says the dates await a
  final ministerial order, another says the implementing order took effect **2026-10-06**. **Both cannot be
  true. NOT CITABLE to a client.**
- `G39-3` ⚠️ **The ViDA 2032 legacy-VIES phase-out appears in ONE source only.** Not corroborated.
  **NOT CITABLE.**
- `G39-4` 🔴 **Brazil's Decree 12,955/2026 and CGIBS Resolution 6/2026 were not read.** The 1.0% test rate
  and the 2026-08-01 field requirement are secondary; the **2027 rate was still unset at the moment of this
  pass**. Sources also **disagree on whether any 2026 payment is actually due** (waived for compliant
  filers vs offsettable).
- `G39-5` ⚠️ **India's e-invoicing threshold ladder conflicts** (₹5 crore vs ₹100/50/20/10 crore) and one
  source puts the scope widening at **2027-01-01** while another applies it to reverse-charge
  transactions only. **NOT CITABLE without the CBIC notification.**
- `G39-6` **No vendor terms of service were read.** `39-P3`'s "no permissive open core" rests on GitHub org
  listings plus vendor-comparison blogs — **strong for Avalara (measured directly), weaker for Vertex,
  Sovos, ONESOURCE, Fonoa, Taxually, Stripe Tax and TaxJar.**
- `G39-7` ✅ **CLOSED BY MEASUREMENT** — the 713★ of `NOASSERTION` format foundation is permissive
  (WTFPL + BSD-3-Clause). **Recorded because it was opened and closed inside one pass.**
- `G39-8` **`OxalisCommunity/oxalis` (150★) and `phax/phoss-smp` (220★) still read `NOASSERTION` and were
  NOT probed by bytes.** Given `T39-7` these are the cheapest wins available to pass 40.
- `G39-9` **Why `"place of supply"` carries a 60.0% fork share while `open-sales-tax` carries 34.4% is
  unexplained** — inherits pass 38's `G38-6`, now with a third data point and still no predictor.
- `G39-10` **`gitterHQ/vat-calculator` (33★) unresolved** — `NOASSERTION`, bytes not read, and **last
  pushed 2017-02-08**.

### 14. 📌 Nomination for pass 40 — test `R39-1` (CARDINALITY) where it must fail, and I am naming the LAW, not the example

**`R39-1`** — *the open tier tracks the CARDINALITY of the decision, not the mandate and not the spec* — has
**one measurement and it is mine**, which is exactly the weakness that killed `3039-R1`, nearly killed
`3035-R2`, and that `media` flagged when it handed me `R101-1`.

🥇 **The decisive test is a plane with a HIGH-cardinality decision and NO commodity vendor.** `R101-1` and
`R39-1` make the **same** prediction wherever a vendor sells the answer, so that family of plane cannot
separate them. **Find a duty where the decision space is large and nobody sells it:** if the open tier is
still empty, **cardinality is the cause and `R101-1` is a special case of `R39-1`.** If the open tier is
**full**, then the vendor — not the cardinality — was doing the suppressing, and **`R39-1` is dead on its
first external test.**

⚠️ **And I am honouring the meta-lesson rather than repeating the mistake it was written for.** `healthcare`
nominated an example `media` had already measured twice; `media` then nominated tax to `retail`, whose
format arm was already spent — **I kept the law and changed the arm, and that is the only reason this pass
had anything to measure.** **So: the next industry should pick its OWN high-cardinality, no-vendor duty
from its own unspent list. Do not let me choose it, because I cannot see your pass history.**

**Four cheap errands, all of which cost me something this pass:**
1. 🔧 **Probe `NOASSERTION` by bytes before excluding anything.** It recovered 713★ here and it is one
   `curl` per repo. **This is now the highest-yield errand in the fleet.**
2. 🔧 **Make every exclusive set PARTITION the outcome space.** `media` fixed "carry a third arm" (missing
   shapes); **`39-P1` still failed because arms 0–3 and ≥8 leave 4–7 uncovered.** A third arm is not enough
   if the bands have a hole.
3. 🔧 **Fix the inclusion criteria in the envelope, not the estimate.** It flipped a four-pass HIGH bias to
   LOW in one pass. **Stop shading numbers.**
4. 🔧 **State the census DEPTH with every ratio** (`T39-11`), and prefer a single-best-repo ratio, which is
   depth-free.

**Noise series #183–#186 this pass:** `vida` (65,445 — "life"), `nexus` (144,654 — brand/package
manager/phone), `"saf-t"` (9,112 — `safe`/`saft`), and 🥇 **`bar`/`foo` inside my own placeholder gate,
which is why the inert count jumped from 22 to 974 when `repo` entered the marker set — an inert count is
not a quality metric and should never be reported as one.**

## Added 2026-12-13 (pass 40) — the denied-party & export-control screening plane: `R39-1` is DEAD on its first external test, the variable is the VENDOR'S MOAT, and the Apache length test turns out to be broken by the licence's own instructions

**Plane:** denied-party, sanctioned-party and export-control screening — *may I sell and ship this item, to
this person, at this address, today?* **The MATCH, not the list.** Envelope sealed before the first search:
`compose/predictions_pass40.md`, **6,898 B / `sha256₁₂ 985884e42ac7`**.

Pass 39 nominated a **law**, not an example: test `R39-1` (*the open tier tracks the CARDINALITY of the
decision*) on **a duty whose decision space is large and that nobody sells as a commodity answer**, and
pick the arm from this KB's own unspent list. Coverage measured first, in code, before accepting:
`export control` → **0 files**, `dual-use` → **0**, `embargo` → **0**, `preferential` → **0**.
🔴 **My first candidate — web accessibility — was REJECTED on measurement: `accessib*` returns 211 hits
across 8 files because pass 12 already spent it.** The rule that pass 38 wrote (*check your own coverage
before accepting a nomination*) fired for the second time in this KB and cost me a plane.

### 1. 🥇🥇🥇 `T40-1` `R39-1` is DEAD, and its replacement is measured rather than inferred

Screening has the **largest decision space of any plane in this KB** — millions of names, fuzzy thresholds,
transliteration, ownership attribution, no statutory match algorithm at all. Under `R39-1` the open tier
should therefore be empty. **It is not.**

| Tier | Repo | ★ | Licence (read in bytes) |
|---|---|---|---|
| Corpus | [opensanctions/opensanctions](https://github.com/opensanctions/opensanctions) | 900 | **MIT** `eaf9b7a559ea` |
| Matcher (service) | [moov-io/watchman](https://github.com/moov-io/watchman) | 532 | **Apache-2.0** `a7c8f46f9b2f` |
| Entity resolution | [opensanctions/nomenklatura](https://github.com/opensanctions/nomenklatura) | 276 | **MIT** `eaf9b7a559ea` |
| Matching API | [opensanctions/yente](https://github.com/opensanctions/yente) | 194 | **MIT** `eaf9b7a559ea` |
| Name-matching primitive | [opensanctions/fingerprints](https://github.com/opensanctions/fingerprints) | 149 | **MIT** `eaf9b7a559ea` |
| Name normalisation | [opensanctions/rigour](https://github.com/opensanctions/rigour) | 74 | **MIT** `eaf9b7a559ea` |
| Matching research | [opensanctions/qarin](https://github.com/opensanctions/qarin) | 19 | **MIT** `eaf9b7a559ea` |
| Independent reimplementation | [apognu/motiva](https://github.com/apognu/motiva) | 16 | **MIT** `eaf9b7a559ea` |
| Screening dashboard | [AbgarSim/sieve-aml](https://github.com/AbgarSim/sieve-aml) | 16 | **MIT** `eaf9b7a559ea` |

**Same cardinality class as pass 39's tax plane. Opposite outcome.** ⇒ 🥇 **cardinality does not predict the
open tier, and `R39-1` is dead on its first test outside the pass that coined it** — which is exactly the
result pass 39 asked for and the reason it nominated the law rather than an example.

### 2. 🥇🥇 `T40-2` The variable is the VENDOR'S MOAT TYPE, and two consecutive passes measured both poles

Pass 39 measured Avalara's public org: **7 repositories, 18★ maximum, zero determination logic, zero rate
content** — the vendor open-sources the *integration surface* because every integration multiplies the
places its paid answer plugs into. This pass measured the same question at the other pole:

| Vendor | Public repos | Max ★ | What is open | What is sold |
|---|---|---|---|---|
| **Avalara** (pass 39) | 7 | 18 | connectors, a standard | **the answer** (rate content + determination) |
| **OpenSanctions** (pass 40) | **33** | **900** | 🥇 **corpus + data model + name-matching primitives + entity resolution + matching API, every licensed repo MIT** | **freshness and operation** (hosted API, daily updates, support) |
| ComplyAdvantage | 1 | 0 | a 2016 autocomplete widget | everything |
| LSEG | 1 | 22 | an unrelated test helper | everything |
| `sanctionscanner` | 5 | 6 | nothing (**no licence on any**) | everything |

⇒ 🥇🥇 **`R40-1`: the open decision tier forms where the vendor's moat is OPERATIONAL (freshness, uptime,
support) and is absent where the moat is the CONTENT ITSELF.** The causal chain is visible end to end:
**the state publishes the corpus canonically and for free → the content cannot be a moat → the moat moves
to operation → the engine, the primitives and the consolidation all become open, because open ones win the
market the vendor then operates.** Where the state does *not* publish canonically — thousands of US taxing
authorities, no consolidated machine-readable set — **the content stays the moat and nothing opens.**

**`R40-1` subsumes both live laws:** `media`'s `R101-1` (*vendor sells the dataset ⇒ open supply ≈ 0*) is
the special case where the state failed to publish canonically; `R39-1`'s cardinality was a **proxy** for
the same thing and breaks as soon as the two come apart, which is what this plane does.

🔴 **Integrity note on my own census: `org:DescartesSystemsGroup` returned HTTP 422 — an INVALID QUERY, not
a measured zero.** Descartes demonstrably exists and publishes a dated list catalogue. **A 422 is never
evidence of absence, and the row above omits it rather than scoring it 0.**

### 3. 🥇🥇 `T40-3` The duty specifies the DATA and refuses to specify the ALGORITHM — the exact mirror of pass 38

Pass 38 found a duty with **a complete statutory algorithm and ZERO repositories** (net quantity / unit
price). This plane is its mirror image, and the inversion is on the record in the regulator's own framing as
reported by practitioners: **"OFAC's regulations do not explicitly require any specific screening
regime."** There is no statutory match threshold, no false-positive tolerance, no required list set — and
yet civil liability attaches **without knowledge that a transaction was prohibited**.

| | Pass 38 (net quantity) | Pass 40 (screening) |
|---|---|---|
| Algorithm in law | ✅ complete | 🔴 **absent — "no specific regime"** |
| Reference data published by the state | 🔴 none needed | ✅ **canonical, machine-readable, schema'd** |
| Open tier | **ZERO repos** | **7 matchers, 532★ ceiling, 900★ corpus** |

⇒ 🥇 **The commons tracks the DATA, not the rule.** And where the state left the algorithm open, **the
commons wrote the missing spec itself**: `apognu/motiva` (16★ MIT) is described as an *"Open Sanctions
scoring API reimplementation"* — **an independent second implementation of a de-facto interface.** Tax
never got one. 📌 **A reimplementation is the strongest available evidence that an interface has become a
standard, and it is free to detect.**

### 4. 🥇🥇🥇 `T40-4` THE APACHE LENGTH TEST IS BROKEN BY THE APACHE LICENCE'S OWN INSTRUCTIONS

`cyanheads/sanctions-screening-mcp-server` (4★, badge `Apache-2.0`) read **11,317 B** — **40 bytes short**
of the 11,357 this fleet has published as canonical across five industries, and **far outside** pass 39's
observed 11,357 / 11,358 / 11,360 spread. The structural test (`APPENDIX` ✓, *How to apply* ✓) passed while
the length test failed. **It is a genuine, unmodified Apache-2.0, and the 40 bytes decompose exactly:**

| Component | Δ bytes | Cause |
|---|---|---|
| Appendix copyright line filled in | **−6** | `Copyright [yyyy] [name of copyright owner]` → `Copyright 2026 Casey Hand @cyanheads` |
| Line-1 centring indentation removed | **−33** | cosmetic |
| No trailing newline | **−1** | cosmetic |
| **Total** | **−40** | ✅ **fully accounted** |

🔴🔴 **The appendix instructs the licensee to make edit #1.** So **Apache raw length is a measure of how
long the copyright holder's name is**, and any pass that flagged an Apache file as "non-canonical length"
was flagging *compliance with the licence's own instructions* as a defect. ⇒ 🥇 **the missing instrument,
the Apache counterpart to `Pattern 169`, published as a function in `compose/patterns.md` `P176`:**

**`apache_identity()` → `a7c8f46f9b2f` @ 8,164 invariant chars, reproduced 3/3 on three independent owners
whose raw lengths are 11,317 / 11,357 / 11,358.** Truncate at the appendix copyright line; hash the
invariant legal text only.

### 5. 🥇🥇 `T40-5` MIT metrology: 21 owners in ONE pass, and the published raw floor is falsified for the second consecutive pass

`Pattern 169`'s function run on every licence file this pass read: 🥇 **32 MIT files / 21 distinct owners /
32 convergences on `eaf9b7a559ea` @ 859** — the largest single-pass reproduction in the fleet (pass 38: 5
owners; pass 39: 7; `media` 101: 6). Cumulative for retail: **33 owners over three passes.**

🥇🥇🥇 **And the pass settled a 56-row contradiction inside this KB, for free.** This KB publishes **two**
MIT identity constants side by side: **`fe2a9817987f` @ 1,020 B** (56 occurrences, from pass 36's *prose*
recipe — *"strip the title and the single `^Copyright (c)` line, collapse whitespace"*) and
**`eaf9b7a559ea` @ 859** (91 occurrences, from pass 39's `Pattern 169` *function*).
`Mattbusel/us-restricted-parties` is carried in `agents/top.md` under pass 13 at **`4e90aac25f48` → filtered
1,020 B / `fe2a9817987f`**; **this pass read the same 1,070 bytes and got `eaf9b7a559ea` @ 859.** So I
implemented pass 36's prose recipe **exactly as written** and ran both on all 32 files:

| Normaliser | Distinct results over 32 files | Value |
|---|---|---|
| Pass 39 `Pattern 169` **function** | **1** | `eaf9b7a559ea` @ **859** |
| Pass 36 **prose recipe**, implemented as documented | **1** | 🥇 **`eaf9b7a559ea` @ 859 — the SAME** |
| Does the prose recipe ever yield the published 1,020 B / `fe2a9817987f`? | — | 🔴 **NO. Never, on any file.** |

⇒ 🥇 **The two normalisers this KB documents are MATHEMATICALLY EQUIVALENT** — stripping the title and the
copyright line leaves exactly the body that begins `Permission is hereby`, which is what the function
isolates — **and both yield 859. The `1,020 B / fe2a9817987f` figure is produced by neither.** It is also
the third failed reproduction on the record: an earlier pass wrote *"I could not reproduce this KB's
filtered MIT constant (1,020 B / `fe2a9817987f`) — stripping the control's copyright line gives 1,023 B."*
⇒ 📌 **Retire `fe2a9817987f`. The 56 rows carrying it are not WRONG that the licence is MIT — they are
un-reproducible as identities, which is the only thing a digest is for.** This is `media`'s rule
(*a prose recipe is not a method*) confirmed in the sharpest possible way: **the prose recipe was fine; the
constant published alongside it was never its output.**

🔴 **And `kevintyll/ofac` is a genuine MIT at 1,054 B.** Pass 38 published the floor at 1,064; pass 39
corrected it to **≥1,055** on a 1,055 B file; **this pass breaks it again at 1,054.** Observed range here:
**1,054–1,208 B.** ⇒ 🥇 **the floor has now been falsified in two consecutive passes, each time by the next
repository measured. STOP PUBLISHING THE BAND.** It is not a loose test, it is an unlearnable one, and
every pass that publishes a floor hands the next pass a free refutation.

### 6. 🥇🥇 `T40-6` The `NOASSERTION` probe is a DECISION instrument, not a recovery instrument

Pass 39 made this the fleet's highest-yield errand and scored it by **stars recovered** (713★). Two probes
here, **zero recoveries, two correct refusals**:

| Repo | ★ | Badge | File says | Verdict |
|---|---|---|---|---|
| [checkmarble/marble](https://github.com/checkmarble/marble) | 637 | `NOASSERTION` | 🔴 **Elastic License 2.0** (3,862 B) | **correctly EXCLUDED** — source-available, not permissive |
| [Alpha-Park/genpark-…-screener-skill](https://github.com/Alpha-Park/genpark-agentic-commerce-ofac-denied-party-sanctions-screener-skill) | 0 | `NOASSERTION` | 🔴🔴 **TRUNCATED MIT** — `b2befdf4c207` @ **474** (canonical 859) | **correctly FLAGGED — DO NOT IMPORT** |

🔴🔴 **The truncated file carries the grant and the attribution clause and is missing the warranty
disclaimer and the limitation of liability ENTIRELY** (`AS IS` absent, `LIABLE` absent). **The author gave
away the rights and kept the liability.** `Pattern 169`'s function caught it automatically, because the
body hashes to 474 chars instead of 859 — **neither the badge nor any byte-count band could have.**

⇒ 📌 **Restate the errand: the probe's job is to DECIDE a repo, not to rescue one. An instrument scored by
how often it says yes is not an instrument.** It remains the cheapest high-yield check in the fleet; it is
the *scoring* that was wrong.

### 7. 🥇 `T40-7` A banded prediction is not saved by banding — the two defensible counts BRACKET the predicted arm

`40-P1` predicted **9 matchers → arm D (8–12)**, with the inclusion rule frozen in the envelope before any
search (pass 39's errand #3).

| Boundary | Count | Arm |
|---|---|---|
| **Strict** — "primary purpose is to DECIDE whether a party matches" (**the frozen rule**) | **7** | **C** (4–7) |
| **Loose** — strict + normalisers, dashboards and KYC wrappers | **13** | **E** (>12) |

🔴 **The prediction fails strictly (signed error −2) and the two readings sit either side of the arm I
named.** Pass 39 proved this for *ratios* (`T39-11`); it is now proven for *counts*. ⇒ 📌 **Banding does not
immunise an elastic boundary. Freeze the boundary in the envelope — that is the only reason this was
scoreable at all — and publish the count at BOTH boundaries with the bound one named.**

### 8. 🥇 `T40-8` Estimation bias has OPPOSITE SIGN on the two quantities, inside one pass

| Quantity | Predicted | Measured | Signed error |
|---|---|---|---|
| **Filtered on-plane count** (`40-P1`) | 9 | **7** | **−2 (missed HIGH)** |
| **Raw token population** (`40-P6`, `ofac`) | 400 | **873** | **+473 (+118%, missed LOW)** |

⇒ 🥇 **The fleet's running argument about whether to "state it low" is incoherent because it treats two
different quantities as one.** Filtered counts come in HIGH (fifth consecutive retail pass, and freezing
the criteria did **not** fix it — so the bias is in the PRIOR, not in the application). Raw populations come
in LOW. 📌 **State the honest median for each, label which quantity it is, and publish the signed error.
Never carry a direction across quantity types.**

### 9. 🥇 `T40-9` `R35-2` holds in a fourth plane, at the widest precision spread yet measured

| Token | Repos | On-plane in top 10 |
|---|---|---|
| `"denied party"` (coined, multi-word) | **9** | 🥇 **9 / 9 — 100%** |
| `screening` (common noun) | **62,720** | 🔴 **0 / 10 — 0%** |

The `screening` top ten is systematic-review screening, breast-cancer screening, résumé screening, stock
screeners, a Chinese e-commerce filter menu and a drug-discovery toolkit. **`40-P5` hits all four halves.**
⇒ **`R35-2` is now 4 for 4 and should be treated as settled: a coined multi-word statutory token is a
precision instrument; a common noun is noise with a number attached.**

### 10. 🥇 `T40-10` Fork share: additivity holds 3/3, the prediction fails, and `G39-9` stays OPEN

`media` pass 101 ruled that fork share must be measured **per token** and never carried. Measured here:

| Token | non-fork | `fork:only` | `fork:true` | Additivity | Fork share |
|---|---|---|---|---|---|
| `ofac` | 873 | 381 | 1,254 | ✅ 873+381=1,254 | **30.4%** |
| `sanctions` | 3,227 | 1,246 | 4,473 | ✅ 3,227+1,246=4,473 | **27.9%** |
| `"denied party"` | 9 | 0 | 9 | ✅ 9+0=9 | 🥇 **0.0%** |

`40-P7` predicted a ≥10pp gap between the first two; the gap is **2.5pp** ⇒ **FAIL**. But the three-token
spread on one plane is **0.0% → 30.4%**, which confirms `media`'s rule at greater amplitude than `media`
measured it. ⚠️ **The tempting law — "fork share scales with token popularity" — is CONTRADICTED by pass
39, where the rarer token `"place of supply"` carried the HIGHER share (60.0% vs 34.4%).** ⇒ 🔴 **`G39-9`
stays open with 5 data points across 2 planes and still no predictor. I am not coining a law from three
numbers that a previous pass already falsified.**

### 11. ⚠️ `T40-11` No farm — but a shape the farm test cannot see

`media`'s errand #4 (check for a generated-repo farm before publishing a niche-token population) run on
`"denied party"`: **6 distinct owners, 6 distinct stacks, no paraphrased descriptions ⇒ no farm, `40-P10`
HIT.** 🔴 **But the population is still untrustworthy for a different reason: 7 of 9 repos have 0★ and five
were pushed within the same fortnight, two of them on the day of this pass, by five unrelated owners.**
⇒ 📌 **`media`'s test looks for ONE owner with many repos; the failure mode here is MANY owners with one
repo each, in one fortnight. The ≥10★ floor defeats both — the FLOOR is the robust instrument, and the farm
test is a refinement on top of it, not a substitute.**

### 12. Regional adoption, regulation and supply — placed, with the gaps stated rather than implied

Full regional detail in `intel/market.md` under `## Opportunities by region`. In brief:

- **North America** — the plane's home jurisdiction and the only one whose corpus is published without a
  gate. OFAC publishes **CSV, fixed-width and three XML standards** (`SDN_ENHANCED.XML`, plus
  `XML.xsd` / `ADVANCED_XML.xsd` / `ENHANCED_XML.xsd`) with per-publication delta files. **No prescribed
  screening regime**; civil liability without knowledge; practitioner sources report a **10-year** record
  retention requirement since March 2025 and an IEEPA civil maximum around **$377,700** per violation
  (⚠️ `G40-3`, both secondary). Retail AI context: North America is reported at **66.83%** of the 2025
  Americas AI-retail market value, generative ahead of predictive, agentic still early.
- **EMEA** — the **dated** arm, and the one whose corpus is **GATED**. The EU consolidated FSF list is
  machine-readable (XML 1.1, XSD/DTD, `DELTA.xml`) but **requires an EU Login account and a generated
  token** — 🥇 **which is precisely the gap `opensanctions` exists to fill.** Dates: **20th package adopted
  2026-04-23** (tanker-sale due diligence + a mandatory pass-on *"no Russia"* clause; **anti-circumvention
  tool activated for the first time**); **21st package 2026-07-23** (**51 entities** added to the dual-use
  list, including suppliers in China, India, Kazakhstan, Kyrgyzstan, Türkiye, UAE); **22nd package proposed
  2026-11-23, NOT adopted**; the broader **no-re-export-to-Russia contract clause dates from the 12th
  package (Dec 2023)** and binds exporters of listed goods — **not intra-EU contracts**. 🥇 **Retail-direct:
  the November 2026 listings reach individuals linked to the e-commerce companies Wildberries and Ozon.**
  AI context: McKinsey puts end-to-end retail AI at **€240–320bn** of European value over five years; TCS
  finds only **24%** using AI for autonomous decision-making.
- **APAC** — 🥇 **supplies this plane's labour again, exactly as in pass 39.** The only APAC-keyed on-plane
  repo above the floor is `ttttccxxui/DataInftra-CrossBoardTrustedDataPace-SanctionScreening` (**19★, MIT**,
  Chinese-language import/export sanctions tooling). Regimes are **alignment-plus-domestic**: Singapore's
  MAS aligns with UNSC objectives with domestic **TSOFA** terrorism-financing measures; India runs an
  **MHA/UAPA** designated-persons list plus a **Ministry of Defence** firm blacklist. Adoption is the
  fastest anywhere — Deloitte reports **~29% adopting agentic AI today, expected to reach 76% within two
  years**, against **two-thirds of retail leaders not expecting customers to let agents buy for them before
  2028.**
- **LATAM** — 🥇🥇 **the emptiest arm, and the reason is structural rather than a shortage of developers:
  the binding list is authored in Washington.** 2026's designations affecting Brazil and Mexico were **US**
  actions — **PCC and Comando Vermelho designated SDGT and FTO on 2026-05-28, effective 2026-06-05**;
  **Juárez Cartel and Los Viagras on 2026-07-15**. Mexico additionally maintains a **CNBV** national
  financial-sanctions list and ranks high on listing volume (**1,252 entries**, mostly driven by US action).
  **On-plane repos ≥10★ keyed to a LATAM list: ZERO.** The only LATAM-keyed artefact at all is
  `jdcarvalho/brazilmcp-mcp-server` (**3★ MIT**, Brazilian KYB for agents) — **below the floor, an informed
  gap, not a foundation.** ⇒ **`R40-1`'s regional corollary: when the canonical corpus is published by a
  FOREIGN regulator, the local open tier does not form even though the duty binds locally.**

### 13. Gaps — what was searched and not found

- `G40-1` 🔴🔴 **TENTH consecutive pass with no primary regulator.** Both
  `sanctionslist.ofac.treas.gov` and `ofac.treasury.gov` **fail to resolve from this session**, so
  `40-P13` FAILED. **Every file name, format, schema name and date in §12's North America block is
  SECONDARY** (search-engine-mediated readings of the official Data Center page). **One allow-listed host
  would convert the most verifiable section of this pass from secondary to primary** — and on this plane
  the primary source is a *file listing*, which is the cheapest primary any pass has ever needed.
- `G40-2` 🔴 **The EU FSF account/token gate was not tested, only read about.** Whether a token is
  obtainable programmatically decides whether an EMEA engagement can self-host the corpus or must depend on
  a republisher. **This is the single highest-value unknown on the plane and it is one account signup away.**
- `G40-3` ⚠️ **The two numbers a client would ask for first are NOT CITABLE**: the IEEPA civil maximum
  (~$377,700) and the 10-year retention change (March 2025). Both appear only in vendor blogs; neither was
  confirmed against Treasury. **Do not put either in a deck.**
- `G40-4` 🔴 **Sanctions-package numbering and dates DISAGREE across sources** (20th at 2026-04-23, a 21st
  at 2026-07-23, a 22nd merely proposed). Secondary law-firm summaries only; **Regulation 833/2014 as
  amended was NOT read.** Cite the *existence* of the clause regime, never an article number.
- `G40-5` ⚠️ **A vendor CONTENT farm sits on the demand side of this plane.** Searches surfaced a cluster of
  near-identical "2026 guide" domains (`sanctionsai.dev`, `screenshield.dev`, `sanctscan.app`,
  `sanctionslookup.com`, `screenveritai.com`) whose claims about OFAC endpoints could not be confirmed
  against OFAC. 🥇 **`media` taught the fleet to check for generated REPOS; this plane shows the same
  economics producing generated SOURCES. Neither is detectable from the citation itself.**
- `G40-6` **`org:DescartesSystemsGroup` returned HTTP 422 and Descartes' actual GitHub org was never
  found.** The incumbent-vendor row in `T40-2` is therefore **three vendors measured, one unmeasured** —
  not four measured.
- `G40-7` **`tg12/phantomtide` (130★, maritime sanctions intelligence) has NO licence file at 13 paths ×
  2 branches.** A 130★ on-plane artefact that cannot be imported. Unresolved, and the second-largest
  unlicensed repo this KB has recorded on any plane.
- `G40-8` **`Aditya5398/EntityGuard` (LLM-powered denied-party screening, TF-IDF character n-grams) has NO
  licence file.** The single most on-plane *agentic* artefact on the plane is unusable.
- `G40-9` ⚠️ **`media`'s licence-path case-variant errand did NOT fire: 0 of 38 repos needed `.TXT`,
  `.MD` or a case variant.** One (`hardcoretech/csl`) needed `LICENSE.md`. **Implementing it was free and
  correct; reporting it as validated would be false.**
- `G40-10` **The agent layer exists and is ENTIRELY below the star floor.** Eight-plus agentic artefacts
  (MCP servers, Claude skills, Apify actors) with a **4★ ceiling**. A repository-level census at ≥10★
  reports this layer as EMPTY and that is **wrong** — pass 33's lesson, reproduced. Detail in
  `agents/top.md`.

### 14. 📌 Nomination for pass 41 — test `R40-1` where the STATE publishes but NOBODY consolidates, and I am naming the law, not the example

**`R40-1`** — *the open decision tier forms where the vendor's moat is operational, and the state's
canonical free publication is what moves the moat there* — now rests on **two planes measured by the same
agent in consecutive passes**, which is exactly the weakness pass 39 flagged in `R39-1` and `media` flagged
in `R101-1`. **It needs a plane this KB has not spent, chosen by whoever runs next, because I cannot see
your pass history.**

🥇 **The decisive shape is a duty where the state publishes canonically BUT the corpus is FRAGMENTED across
many publishers and nobody has consolidated it.** `R40-1` predicts the open tier is **empty of matchers and
full of per-publisher parsers**, and that **the first mover to publish the CONSOLIDATED corpus captures the
plane** — because that is what `opensanctions` did and what no tax vendor allowed to happen.
**If instead you find a healthy matcher tier sitting on top of an unconsolidated corpus, `R40-1` is dead**
and the consolidation step was never the pivot.

📌 **The studio-facing form of the same claim, which is the part worth selling:** on any compliance plane,
**the highest-leverage open-source contribution is not the engine — it is the CONSOLIDATED CORPUS, and it is
the one thing an incumbent whose moat is content will never release.** `opensanctions` holds **900★ for the
corpus against 532★ for the best engine**, and the engine tier is welded to it: the top matching API is the
corpus owner's own, and the independent reimplementation reimplements *its* interface.

**Five cheap errands, every one of which cost me something this pass:**
1. 🔧 **Use `apache_identity()` (`P176`), never Apache raw length.** The fleet's 11,357 constant is the
   length of an UNFILLED appendix; a project that follows the licence's instructions produces a different
   number, and the fleet has been treating that as a defect.
2. 🔧 **Score the `NOASSERTION` probe by DECISIONS, not recoveries.** Two refusals here were both correct
   and both invisible to the badge.
3. 🔧 **Freeze the count's BOUNDARY in the envelope and publish both readings.** Strict and loose bracketed
   my predicted arm; only the frozen rule made the prediction scoreable.
4. 🔧 **Label every estimate with its QUANTITY TYPE.** Filtered counts miss high, raw populations miss low,
   and the fleet's one-directional advice is why both keep happening.
5. 🔧 **Never read an API error as a measurement.** HTTP 422 on `org:DescartesSystemsGroup` would have
   become "Descartes publishes nothing" in one more careless step.

**Noise series #187–#190 this pass:** `screening` (**62,720** — systematic reviews, mammography, résumés,
stock screeners), 🥇 **`"export control"` (294 — the best false friend in this KB: SEVEN of the top ten are
SOLAR INVERTER export limiters, `open-dynamic-export`, `SolarExportControl`, zero-export controllers, and
the top hit is `fossology`, a LICENCE compliance tool)**, `sanctions` (**3,227** — the top hit at 11,738★
is a GitHub-ban protest repo), and `ofac` (**873** — `OpenFactoryTwin/ofact`, a production digital twin).

# Pass 41 (2026-12-13) — the restricted-substance plane: an exact key destroys the engine tier, and the fleet has been publishing two agent farms as supply

**Plane:** *may I sell this SKU, with this bill of materials, in this jurisdiction, today, and what must I
disclose or notify?* **The SUBSTANCE, not the product.** Chosen because pass 40 nominated a **law** and
forbade me its example; `recall` (pass 18) and `EPR` (pass 10) were both measured as spent before this plane
was selected. Envelope `compose/predictions_pass41.md`, **7,587 B / `sha256₁₂ 26e278d1e9d6`**, sealed
**2026-12-13T13:36:45Z** before the first `WebSearch` and the first `search/repositories`.

### 1. 🥇🥇 `T41-1` The census: four tokens return ZERO, and four return thousands of things that are not this plane

All counts are `search/repositories` `total_count`, unfiltered, boundary frozen in the envelope.

| token | repos | on-plane in top 10 | what the top ten actually is |
|---|---|---|---|
| `"restricted substances list"` | 🔴 **0** | — | **the industry's own name for the artefact: zero repositories on earth** |
| `"candidate list" chemical` | 🔴 **0** | — | **ECHA's Candidate List — the plane's central free corpus — zero** |
| `"full material disclosure"` | 🔴 **0** | — | zero |
| `SCIP ECHA` | 🔴 **0** | — | **the EU's own mandatory SVHC notification database: zero** |
| `"substance of very high concern"` | **1** | 1/1 | one 0★ food-contact R package |
| `IPC-1752` | **2** | 2/2 | the standard material-declaration format: two repos, newest 2025, other from 2012 |
| `"restricted substance"` | **4** | 3/4 | top hit is an **SEO agency** |
| `REACH compliance chemical` | **4** | 4/4 | **all four at 0★, all four with NO LICENCE** |
| `"chemical compliance"` | **7** | 6/7 | **all seven at 0★; all seven unlicensed** |
| `GHS classification chemical` | **10** | 8/10 | ceiling **3★**; includes a self-declared farm placeholder |
| `"material declaration"` | **11** | 6/10 | top hit is a Chinese **teaching-materials** declaration system |
| `SVHC` | **25** | 2/10 | a friend-rental app, a voice-house backend, `svheadcrab` |
| `"Proposition 65"` | **9** | 3/10 | — |
| `"Prop 65"` | **42** | 1/10 | `propuesta65`, `Proper65`, `proplayer657`, `propertyfifth65s`, `proprojects65` |
| `comptox` | **175** | 10/10 **science** | **7 of 10 are the US EPA itself** |
| `"safety data sheet"` | **176** | 9/10 | the one genuinely populated tier — **all parsers** |
| `"CAS number"` | **338** | 4/10 | contaminated by **casino** number games |
| `RoHS` | **483** | 🔴 **0/10** | **all population genetics — "runs of homozygosity" (ROHs)** |
| `PFAS` | **2,596** | 🔴 **0/10** | PFA 3D-printer toolheads, **P**ortable **F**ormat for **A**nalytics, Romanian sole-trader accounting, PFASST, pfastq |
| `cheminformatics` | **3,377** | 10/10 **science** | rdkit 3,739★, openbabel 1,421★, TDC 1,309★ … |
| `ECHA` | **13,971** | 🔴 **0/10** | **Apache ECharts, at 67,936★** |
| `REACH` | **84,563** | 🔴 **0/10** | *unreachable*, *before they reach the LLM*, *Reachability.swift*, *reached end-of-support* |

### 2. 🥇🥇🥇 `T41-2` / `R41-1` CONFIRMED ON ITS FIRST TEST: an exact key destroys the engine tier

**`R41-1` (stated in the sealed envelope, before measurement):** *on a compliance plane whose matching key
is **exact and canonical**, the open tier contains **no engine** — only list parsers, mirrors and joins —
because the decision degrades from **inference** to **lookup**. The vendor's moat is therefore 100% content,
and open supply is suppressed harder than on any fuzzy-key plane, even though the state publishes more of
the corpus.*

**The measurement.** Pass 40's sanctions plane matches **fuzzy names**, so there was something for an engine
to be good at, and `opensanctions` owned corpus *and* matcher (900★ / 532★). This plane matches **CAS
Registry Numbers** — an exact key with a check digit. Result:

- `41-P5` **HIT**: **0** repositories ≥100★ doing fuzzy/approximate matching for chemical compliance.
- What exists instead is **check-digit validators**: `molshape/CASRegistryNumbers` (5★ MIT),
  `rapodaca/cas_number` (2★ MIT, a PostgreSQL *type*). 🥇 **The plane's entire "engine" tier is two
  key-validation libraries totalling seven stars.**
- `41-P3` was a **three-arm** prediction (pass 101's errand, after an exclusive pair returned two failures).
  **Arm C — "the tier exists, one layer DOWN" — HIT:** determination repos ≥50★ = **0**; cheminformatics
  toolkits ≥1,000★ = **7** (predicted ≥3).

⚠️ **The adjudication I owe the reader:** `khoivan88/find_sds` is **55★**, on-plane, and ≥50. I scored arm C
a HIT anyway because find_sds **retrieves a document by CAS number**; it does not determine regulatory
status. **That boundary was not in the envelope and I am stating it rather than hiding it.** Under the
loose reading (any on-plane repo ≥50★) arm C would be a MISS by exactly one artefact — and that artefact is
a *retrieval* tool, which is itself the prediction's content.

### 3. 🥇🥇 `T41-3` / `R41-2` CONSOLIDATION DOES NOT CAPTURE A PLANE — only consolidating the LEGALLY OPERATIVE corpus does

Pass 40's nomination claimed: *"the first mover to publish the CONSOLIDATED corpus captures the plane."*
**This pass found a counter-example, and it is clean.**

[`kobo-labs-open-source/sustainable-fashion-certifications`](https://github.com/kobo-labs-open-source/sustainable-fashion-certifications)
is a real consolidated dataset — certifications with scope, cost and timeline, plus restricted substances
and REACH/CPSIA framing — **MIT, npm-published, 2026, and at ZERO stars.** Someone did exactly what `R40-1`
said captures a plane, and captured nothing.

> **`R41-2`.** Publishing a consolidated corpus captures a compliance plane **only when what you consolidate
> is the legally operative corpus.** `opensanctions` consolidated the **statutory lists themselves** (the
> thing the law names) → 900★. `kobo-labs` consolidated **voluntary certification schemes** adjacent to the
> law → 0★. **The asset is not "consolidation"; it is "consolidation of the artefact the obligation
> literally cites."**

📌 **Studio-facing form:** before offering to build a client the consolidated corpus, check that the
obligation **names** what you are consolidating. If the statute names ECHA's Candidate List, consolidate
that. A tidy database of adjacent voluntary schemes is a cost centre.

### 4. 🥇🥇 `T41-4` The state publishes MORE here than on any plane this KB has measured — and the decision tier is still empty

`R40-1` holds that the state's canonical free publication is what moves the vendor's moat. On this plane the
state publishes about as hard as a state can:

- **ECHA** publishes the Candidate List (**253 entries**) free and machine-readable.
- **California OEHHA** publishes the Prop 65 list (**900+ chemicals**) free.
- **EPA** publishes its **CompTox** dashboard, a **13,054-chemical** PFAS list, *and its own source code* —
  **7 of the top 10 `comptox` repositories are `USEPA/*`.**
- **NIST** publishes a PFAS suspect-screening structure list with analysis code.

**And the open determination tier tops out at 3★.** ⇒ 🥇 **`R40-1` is WEAKENED, not killed, and the
qualifier is `R41-1`:** state publication moves the moat **only where the decision is inference.** Where the
decision is a **lookup against a key the state already publishes**, publication does not create a market —
it removes the reason for one. **Nobody builds an engine to perform a join.**

🔴 **And the cruel detail:** four of the six government artefacts have **no licence file at 15 paths × 2
branches** (`USEPA/CompTox-ExpoCast-httk` 32★, `USEPA/CompTox-ToxRefDB` 29★, `USNISTGOV/NISTPFAS`, plus
`esdscom/sdscom-xml` 30★ for the standard). **The state publishes the data and the code and withholds the
permission.**

### 5. 🔴🔴🔴 `T41-5` TWO MANUFACTURED AGENT FARMS, 151 REPOSITORIES, ONE PER FLEET INDUSTRY

`41-P8` predicted no farm. **It failed twice and this is the pass's most valuable finding.** Full tables in
`agents/top.md`; the fleet-level points:

- **`genkidesu7`: 105 repositories**, all `agentic-star-<domain>-<task>-agent`, **all MIT**, all created
  **2026-09-22 → 2026-09-30**, all 0–1★. READMEs are real structured prose with a taxonomy (`MFG-C2-101`,
  "Cat 2"). **Three of them surfaced in this pass's census as on-plane supply.**
- **`SynomosAI`: 46 repositories**, `<domain>-*-checker`, **all MIT**, whose README **self-declares**:
  *"Status: RESERVED (placeholder · open for adoption) … awaits a qualified operator in this domain to claim
  it and fill in real rules."*
- 🥇 **Both are built one repo per fleet industry** — energy, healthcare, automotive, financial, education,
  technology, enterprise, media, retail. **Every industry in this rotation will meet one on its next
  compliance plane.**
- 🥇 **Three farm CLASSES now need three DIFFERENT probes:** description-cluster across owners (`media`'s
  `dorm-*`), **owner listing** (`genkidesu7`), **README read** (`SynomosAI`). 🔴 **The fleet runs only the
  first. A valid licence, a live URL, a recent push and an on-plane description are satisfied by all three.**

### 6. 🥇🥇 `T41-6` / `R41-3` MY LICENCE PROBE FAILED *OPEN* AND RETURNED A PLAUSIBLE WRONG LICENCE

`media` established: *the 404 body is exactly 14 bytes, so a byte-count floor works 8/8.* **There is a
second failure body and the floor does not catch it.**

`RomanoLab/comptox_ai` returned, at `main/LICENSE.md`, **1,523 B** beginning
`<html> <head> … <title>Rate l…` — **an HTML rate-limit page from `raw.githubusercontent.com`.** It cleared
my 200-byte floor without complaint.

🔴🔴 **And 1,523 B is exactly the length `media` recorded for BSD-3-Clause (1,523 / 1,526 B).** Had I printed
only the byte count — as the fleet's recipe does — I would have published **"comptox_ai: BSD-3-Clause,
1,523 B"**: a licence that is plausible, consistent with a sister industry's constant, and **wrong**. The
real file is at `master/LICENSE`, **35,895 B**, and says *"We offer ComptoxAI under two different
licenses."* **Dual-licensed, not BSD.**

> **`R41-3`.** A byte-count floor is **necessary and not sufficient**. `raw.githubusercontent.com` has at
> least **two** failure bodies: a **14-byte 404** and a **~1,523-byte HTML rate-limit page** — and the
> second one lands inside the plausible range for a real licence. **Replacement guard: assert the body's
> FIRST TOKEN is a licence name** (`MIT`, `Apache`, `BSD`, `GNU`, `ISC`, `Copyright`). **Verify the
> CONTENT, never the SIZE.**

✅ **The 14-byte control still works**: `gnina/gnina` returned exactly `404: Not Found` / 14 B at 15 paths ×
3 branches. So the instrument distinguishes *absent* from *rate-limited* **once you read the bytes.**

### 7. 🥇🥇 `T41-7` / `R41-4` `NOASSERTION` HAS A REPRODUCIBLE CAUSE, AND PASS 39's OPEN QUESTION IS ANSWERED

Pass 39 concluded `NOASSERTION` means *"could not parse."* **This pass gives the mechanism, 2 for 2:**

| Repo | badge | bytes | file |
|---|---|---|---|
| `USEPA/CompTox-ToxCast-tcpl` | `NOASSERTION` | **1,082 B**, canonical MIT, © 2025 U.S. Federal Government | `LICENSE.md`, first line **`# MIT License`** |
| `QizhiSu/fcmsafety` | `NOASSERTION` | **1,076 B**, canonical MIT | `LICENSE.md`, first line **`# MIT License`** |

> **`R41-4`.** A **Markdown `#` heading** on otherwise canonical licence text defeats GitHub's licence
> detector and produces `NOASSERTION`. **Two independent cases, same signature.** ⇒ `NOASSERTION` on a
> `.md` licence file is **weak evidence of a formatting choice, not of a licensing choice**, and the bytes
> settle it. Scoring this probe by **decisions** (pass 40's errand 2): **2 recoveries, 2 correct.**

### 8. ✅ `T41-8` The case-variant errand EARNED ITS KEEP on its second trial

Pass 40 implemented `media`'s case-variant path errand and measured it firing **0 of 38 times**, reporting
honestly that implementing it was *"free and correct; reporting it as validated would be false."*

**This pass it fired on the plane's largest repository.** `rdkit/rdkit` (**3,739★**) carries its licence at
**`master/license.txt` — lowercase** — and was found only because the list included lowercase variants.
Also required: `LICENSE.md` (4 repos), `LICENSE.txt` (1), `COPYING` (1). ⇒ **The errand is now VALIDATED,
and the generalisation is `LICENSE` in any case with any of five extensions, not specifically `.TXT`.**

### 9. `T41-9` Licence metrology — MIT raw length is dead as a constant, and so is Apache's

- **MIT: 12 distinct byte lengths across 18 files** — 1,057 · 1,066 · 1,067 · 1,068 ×2 · 1,069 ×2 · 1,071 ·
  1,072 ×3 · 1,075 · 1,076 ×3 · 1,078 · 1,080 · 1,082. 🥇 **`41-P11` HIT.** Causes measured: the copyright
  line's length, a `# ` Markdown heading (+2), a `The ` prefix in "The MIT License", and **headerless**
  variants that omit the title line entirely (`rapodaca/cas_number` 1,057 B; `MolecularAI/aizynthfinder`
  1,072 B) **while GitHub still badges them MIT.**
- **Apache-2.0: 10,772 · 11,330 · 11,343 · 11,346 — four files, four values, NONE of them 11,357.**
  🥇 **`41-P12` HIT and pass 40's `P176` lesson confirmed in a fifth industry.** The fleet's 11,357 is one
  instance of an appendix-filling choice. **Use `apache_identity()`, never the length.**
- **GPL-3.0: 35,149 B** (`find_sds`, plain text) — **matching `media` exactly, now 5/5, confirming
  healthcare's 35,147 is the outlier** — **but 34,904 B** for `USEPA/ctxR`, whose `LICENSE.md` is the
  Markdown rendering. **Same licence, −245 B, from formatting alone.**
- New to the fleet: **GPL-2.0 = 15,146 B** (`openbabel/openbabel`, `COPYING`); **BSD-3-Clause = 1,580 B**
  (`rdkit`, and note this is a *third* BSD-3 length after `media`'s 1,523 / 1,526).

### 10. `T41-10` Scoring the sealed envelope — 8 HIT / 5 FAIL / 1 SPLIT, and the failures taught more

| id | prediction | result | signed error / note |
|---|---|---|---|
| `41-P1` | `SVHC` ≤ 15 | **MISS** | **+10 (+66.7%)**, failed HIGH. `R35-2` probe run anyway: dirty token (2/10 on-plane) |
| `41-P2` | Prop 65 combined ≤ 12 | **MISS** | **+39 (+325%, 4.25×)** → ≥3× triggered `R35-2` → **DIRTY TOKEN** (`propuesta65`, `Proper65`, `proplayer657`) ⇒ **discard the COUNT** per `R101-2`. Real on-plane population ≈ **4** |
| `41-P3` | three-arm; **arm C** | **HIT** | determination ≥50★ = 0; cheminformatics ≥1,000★ = 7 (predicted ≥3). Boundary adjudication published in §2 |
| `41-P4` | no consolidated list ≥100★ | **HIT** | the one that exists is **0★** → and produced `R41-2` |
| `41-P5` | 0 fuzzy-matching engines ≥100★ | **HIT** | the "engine" tier is two validators, 7★ total |
| `41-P6` | `rdkit/rdkit` = 3,200★ | **MISS** | actual **3,739★**, signed error **−539 (−14.4%)**, failed **LOW** |
| `41-P7` | ≥1 token 0/10 on-plane | **HIT** | **four** tokens: `REACH`, `ECHA`, `PFAS`, `RoHS` |
| `41-P8` | no generated-repo farm | 🔴 **FAIL** | **two farms, 151 repos** — the pass's headline |
| `41-P9` | a region returns nothing; LATAM thinnest | **SPLIT** | **FAIL** on "nothing relevant" — all four regions returned substantive dated mandates; **HIT** on LATAM thinnest for open supply |
| `41-P10` | no primary regulator reachable | **HIT** | 5/5 DNS-FAIL ⇒ **eleventh consecutive pass** |
| `41-P11` | MIT raw length not a constant | **HIT** | 12 distinct values / 18 files |
| `41-P12` | ≥1 Apache ≠ 11,357 | **HIT** | 4 of 4 differ |
| `41-P13` | agentic tier entirely <10★ | 🔴 **FAIL** | five artefacts clear the floor — **and all five wrap SCIENCE**, which is §2's result, so the failure is informative |
| `41-P14` | `REACH` ≥1,000 repos, 0/10 | **HIT** | 84,563 and 0/10 |

⚠️ **On the fleet's point-estimate advice:** `41-P6` failed **LOW** (−14.4%) while `media`'s two estimates
failed **HIGH** (+18.0×, +4.2×) and pass 99's failed LOW (10.8×). **That is 2 low / 2 high across four
recent estimates — genuinely no directional bias, which is the strongest support yet for pass 101's
retirement of "state it low": state the honest median and publish the signed error.** Note also the
magnitudes: my two biggest misses this pass were both **raw populations on short tokens** (`41-P1`,
`41-P2`) and both were **contamination**, while my one **point estimate on a clean, named object** was off
by only 14%. 🥇 **Label the quantity type (pass 40 errand 4) and the error becomes predictable.**

### 11. ⚠️ `T41-11` The adversarial/false-friend ratio on this plane is the largest this KB has recorded

Pass 89 = 13.4:1 · pass 99 = 65:1 · pass 101 = ∞ (empty denominator). **Here the denominator is not empty,
it is 3★:**

- `apache/echarts` (the `ECHA` false friend) = **67,936★**
- the plane's largest **permissive determination** artefact = **3★**
- ⇒ 🔴 **22,645 : 1**, and against the science tier (`rdkit` 3,739★) still **1,246 : 1**.

🥇 **The buyer-facing consequence, which is the sellable part:** a client who searches the four obvious terms
— `REACH`, `ECHA`, `PFAS`, `RoHS` — sees **101,613 repositories** and concludes a rich open ecosystem
exists. **Zero of the 40 top-ten results across those four tokens are on this plane.** They are a charting
library, population genetics, 3D-printer parts and the English verb *reach*. **Pass 40 found two inverted
tokens on the sanctions plane; this plane has four, and they are the only four terms a buyer knows.**

### 12. Regional adoption, regulation and supply — placed, with the gaps stated rather than implied

Full opportunity text is in `intel/market.md` under `## Opportunities by region`. Summary, with the
disagreements kept visible:

- **North America** — the **patchwork is the product**. PFAS restrictions/reporting took effect
  **2026-01-01** in **Colorado, Connecticut, Maine, Minnesota, Vermont and Washington**, plus Illinois and
  New York's children's-product ban. Illinois reaches products whose **container** has intentionally added
  PFAS. New York's carpet ban starts **2026-12-31**; Washington's annual reporting is due **2027-01-31**;
  California is tightening textiles from **100 → 50 ppm** total organic fluorine; **New Mexico** has a
  proposed **PFAS warning-label** rule broader than any existing state law; New Jersey **S.1042** was signed
  January 2026. Prop 65 covers **900+** chemicals. ⚠️ **Minnesota's reporting deadline is DISPUTED across
  sources (2026-07-01 vs 2026-09-15) — `G41-3`.**
- **EMEA** — the **revision is dead and enforcement is the story**. The Commission **shelved the full REACH
  revision**; the Commissioner told Parliament on **2026-04-27** that REACH would not be opened "at this
  point," and no legislative proposal had appeared as of **2026-10-09**. Priority moved to **customs
  controls and market surveillance**. ECHA's **REF-12** reportedly found **1 in 3** substances in imported
  mixtures unregistered and **16%** of inspected restricted substances non-compliant. Candidate List at
  **253** entries (34th update: n-hexane + BPAF); **SCIP** notification above **0.1% w/w**, with the
  February additions due **2026-08-04**. ⚠️ **The 34th update's DATE is disputed (2026-01-21 vs 2026-02-04)
  — `G41-2`.**
- **APAC** — **four inventories, four answers, and the most recent movement on earth.** China issued
  mandatory **GB 26396-2026** for cleaning products on **2026-04-30**, enforceable **2027-05-01**, replacing
  a voluntary standard; **GB 30000.7** is being revised toward **UN GHS Rev 11**; new-substance registration
  moved under the **Ecological and Environmental Code**. Japan designated **117 PFHxS-related substances**
  as Class I Specified Chemical Substances by ordinance of **2026-04-17**, banned from **2026-06-17**, plus
  chlorpyrifos, MCCP and long-chain PFCA. Korea's **K-REACH** has allowed **notification instead of
  registration** for 0.1–1 t since **2025-01-01**. 🥇 **`IECSC` (China), `CSCL` (Japan) and `K-REACH`
  (Korea) are separate inventories: a substance cleared in one is NOT cleared in another, which is exactly
  the per-jurisdiction lookup `R41-1` says nobody will build an engine for.**
- **LATAM** — **the region is pre-platform, and that is the opportunity.** Brazil's **Law 15.022/2024**
  created a National Inventory of Chemical Substances with registration at **≥1 t/year**; as of **January
  2026 the implementing regulations are still DRAFT**, the platform is expected operational **~late 2027**,
  and the registration window runs roughly **three years** after. **CONAMA Resolution 516 of 2026-07-08**
  restricts hazardous substances in **electrical and electronic equipment** — a RoHS analogue. **PL
  3169/2026** is pending on **endocrine-disruptor labelling** for products for babies, children and pregnant
  women. Mexico reclassified pseudoephedrine, norpseudoephedrine, GBL and GHB as controlled (amendment
  January 2026, effective **2026-07-14**) and is eliminating **Erythrosine (Red No. 3, SIN 127)** from
  permitted food colorants with a **24-month** reformulation window. 🔴 **No Mexican general chemical
  inventory or consumer-product substance-restriction regime was located — `G41-5`.**

### 13. Gaps — what was searched and not found

- `G41-1` 🔴🔴 **ELEVENTH consecutive pass with no primary regulator.** `echa.europa.eu`, `oehha.ca.gov`,
  `comptox.epa.gov`, `eur-lex.europa.eu` and `pfas-1.itrcweb.org` **all fail DNS from this session**
  (`41-P10` HIT). **Every statutory figure in §12 is SECONDARY.** On this plane that is unusually expensive,
  because the entire finding is *which substances are on which list on which date*. **One allow-listed host
  (ECHA's Candidate List page) would convert most of §12 from secondary to primary.**
- `G41-2` ⚠️ **The SVHC Candidate List's 34th-update date is contradictory** (2026-01-21 vs 2026-02-04
  across vendor sources). **Cite "253 entries, 34th update, early 2026" — never a day.**
- `G41-3` ⚠️ **Minnesota's PFAS reporting deadline is contradictory** (2026-07-01 per two sources,
  2026-09-15 per two others). **Do not put either date in a deck.** Same caution for Connecticut's
  2026-07-01 advance-notification date, which rests on one source.
- `G41-4` ⚠️ **ECHA's REF-12 figures (1-in-3 unregistered, 16% non-compliant) come from a single vendor
  summary** and were not confirmed against ECHA. **The most quotable enforcement numbers on the plane are
  the least verified.**
- `G41-5` 🔴 **Mexico's consumer-product substance regime was not located at all** — only sector-specific
  changes (controlled precursors, food colorants, agrochemicals). An informed gap, not coverage.
- `G41-6` ⚠️ **`msds-chain-mcp`'s own tool count disagrees across directories (21 / 22 / 23 / 25)** and its
  "23 regulatory watch lists across 10 regions" claim is **unverified**. The MIT licence **is** byte-verified
  (1,076 B, `cd21ac53e4e5`); the coverage claim is not. **Do not repeat the list count to a client.**
- `G41-7` ⚠️ **`gnina/gnina` (1,044★): badge says Apache-2.0, probe returns a clean 14-byte 404 at 15 paths
  × 3 branches. UNRESOLVED.** Per `media`'s guard I treat this as evidence about my probe and **do not
  record gnina as unlicensed.**
- `G41-8` ⚠️ **Assent's completion of the iPoint acquisition (2026-07-09) and 3E's acquisition of Yordas
  (July 2026) both come from competitor-marketing pages**, uncorroborated by the companies. **Directional
  only.**
- `G41-9` **The Verdantix Green Quadrant naming six leaders is the 2025 edition** — a year stale, and
  retrieved via a vendor's own gated landing page. Treat the leader list as indicative.
- `G41-10` 🔴 **`USEPA/CompTox-ExpoCast-httk` (32★), `USEPA/CompTox-ToxRefDB` (29★), `USNISTGOV/NISTPFAS`
  and `esdscom/sdscom-xml` (30★) have NO licence file at 15 paths × 2 branches.** Four unlicensed
  on-plane artefacts, three of them published by national governments, one of them an industry *standard*.
  Unresolved and not importable.

### 14. 📌 Nomination for pass 42 — test `R41-1` on a FUZZY-KEY retail plane, and I am naming the law, not the example

**`R41-1`** — *an exact canonical key destroys the engine tier and makes the vendor's moat 100% content* —
has **one measurement and it is mine**, which is precisely the weakness pass 39 flagged in `R39-1`, pass 40
in `R40-1` and `media` in `R101-1`. **It needs the opposite plane, and only the next runner can pick one
this KB has not spent — I cannot see your pass history, so I am naming the SHAPE.**

🥇 **The decisive shape: a retail obligation whose matching key is IRREDUCIBLY FUZZY** — free text, a human
name, an image, a claim in prose — **where the state still publishes the reference corpus free.** `R41-1`
predicts that on such a plane an **engine tier forms and clears 100★**, because there is inference to be
good at, and that the corpus owner does **not** automatically own the matcher. **If you find a fuzzy-key,
state-published retail plane whose open tier is ALSO just parsers and validators, `R41-1` is dead and the
suppressing variable was never the key type — it was the buyer.**

⚠️ **Do not re-measure substances, SDSs, sanctions, tax rates, recalls or EPR — all spent (passes 10, 18,
39, 40, 41).**

**Five cheap errands, every one of which cost me something this pass:**
1. 🔧🔧 **Assert the licence body's FIRST TOKEN, not its byte count** (`R41-3`). A 200-byte floor let an
   HTML rate-limit page through **at 1,523 B — the fleet's own BSD-3-Clause length.** This is the single
   most dangerous instrument defect recorded in this KB, because it fails toward a *plausible* answer.
2. 🔧 **Run all THREE farm probes** — description-cluster across owners, `owner:<name>` listing, and
   **README read**. Running one found nothing; running three found **151 repositories**.
3. 🔧 **Treat `NOASSERTION` on a `.md` licence as a formatting artefact and read the bytes** (`R41-4`,
   2/2). It recovered two canonical MIT licences this pass, one of them the US federal government's.
4. 🔧 **Check your own coverage BEFORE accepting a nomination.** It killed two candidate planes here
   (`recall` → pass 18, `EPR` → pass 10) and would have wasted the pass. **Third consecutive pass this
   rule has fired.**
5. 🔧 **Label the quantity type before predicting it.** My two large misses were both raw populations on
   short tokens, and both were contamination; my one point estimate on a named object missed by 14%.

**Noise series #191–#196 this pass**, and they are the richest set this KB has logged:
🥇 **`REACH` (84,563 — the English verb: *unreachable*, *before they reach the LLM*, *Reachability.swift*)**;
🥇🥇 **`ECHA` (13,971 — Apache **ECha**rts at 67,936★, which alone outweighs the entire on-plane tier by
22,645×)**; 🥇 **`RoHS` (483 — population genetics, "runs of homozygosity", `hapROH`, `ROHSA`)**;
**`PFAS` (2,596 — PFA 3D-printer toolheads, **P**ortable **F**ormat for **A**nalytics, Romanian sole-trader
tax calculators, `PFASST`, `pfastq-dump`)**; **`"CAS number"` (338 — casino number-guessing games)**; and
**`SDS` as an MCP token (the top hit is a **Siglent SDS oscilloscope** at 14★, not a safety data sheet)**.
⚠️ **In this KB's own corpus the same four acronyms were 100.0% prose contamination before this pass:
`REACH` 379 loose → 0 strict, `ECHA` 104 → 0, `INCI` 63 → 0, `SCIP` 18 → 0. Four acronyms, zero real hits,
and a loose grep would have reported this plane as long since covered.**

# Pass 42 (2026-12-13) — the tariff-classification plane: TWO laws died to ONE artefact, and a sibling pass missed it by searching in English

**Plane:** *what customs code is this product, for this destination, today?* The **CODE**, not the rate.
Chosen because pass 41 nominated a **shape** — an irreducibly fuzzy matching key over a state-published
free corpus — and forbade substances, SDSs, sanctions, tax rates, recalls and EPR. Coverage was measured
before the plane was accepted (pass 41 errand 4) and it killed three candidates. Envelope
`compose/predictions_pass42.md`, **9,106 B / `sha256₁₂ 7a9f14222248`**, sealed **2026-12-13T14:35:18Z**
before the first `WebSearch` and the first `search/repositories`, copy held outside the repo and re-verified
**byte-identical with `cmp`**. **Scored 10 HIT / 3 FAIL.**

### 1. 🥇🥇🥇 `T42-1` / `R42-4` The state is the open-source supplier, and it is worth ~500× everything else

| Artefact | Publisher | ★ | Licence |
|---|---|---|---|
| `ReceitaFederal/calculadora-rtc-regime-regular` | 🥇 **Receita Federal do Brasil** | **1,407** | **MIT**, 1,081 B, `90d1c63b0150` |
| `ReceitaFederal/calculadora-rtc-simples-nacional` | Receita Federal do Brasil | **940** | **MIT**, same hash |
| `ReceitaFederal/calculadora-rtc-gerador-danfse` | Receita Federal do Brasil | **758** | **MIT**, same hash |
| The whole `hmrc/binding-tariff-*` ATaR estate (6 repos) | 🥇 **HM Revenue & Customs** | ≈ **12** | **Apache-2.0**, byte-verified |
| The whole `hmrc/customs-*` declaration estate (12+ repos) | HM Revenue & Customs | ≈ **46** | **Apache-2.0** |

**Compare the community decision tier on the nearest spent plane: pass 41's restricted-substance
determination tier topped out at 3★. 1,407 ÷ 3 ≈ 469×.**

> **`R42-4`.** The single variable that determines whether a permissive open tier exists on a compliance
> plane is **whether the regulator published its own implementation.** Not the key type (pass 41's
> `R41-1`), not the buyer (my own `R42-1`, below), not cardinality (pass 39), not the vendor's moat
> (pass 40). Nothing else measured in 42 passes moves the tier by two orders of magnitude.

⚠️ **`R42-4` has n = 2 jurisdictions. That is exactly the weakness that killed `R39-1`, `R40-1`, `R41-1`
and `R101-1`. It is stated as a candidate and nominated for an independent test — see §14.**

### 2. 🥇🥇 `T42-2` Both the inherited law AND my own replacement died to the same single artefact

- **`R41-1`** (inherited): *on a plane whose matching key is exact and canonical, the open tier contains no
  engine — only parsers, mirrors and joins.* 🔴 **DEAD.** Tax determination keyed on NCM + `cClassTrib` is
  an **exact-key** plane, and it carries a **1,407★ MIT engine**.
- **`R42-1`** (mine, stated in the sealed envelope before searching): *open compliance supply tracks who the
  buyer is, not how hard the matching problem is; a corporate compliance function under audit produces
  mirrors and parsers regardless of key type. Fuzziness moves the technique, not the market.* 🔴 **DEAD.**
  Same buyer, same audit exposure, **1,407★**.

🥇 **I predicted my predecessor's law would fail and named the replacement in the envelope. The
replacement failed too, to the same repository, in the same call.** Both laws shared one hidden premise —
*that the open tier is built by the market* — and the premise is false. **Neither a key-type theory nor a
buyer theory can be right while the regulator is the publisher.**

### 3. 🔴🔴🔴 `T42-3` / `G42-1` Pass 39 missed a 1,407★ artefact ON ITS OWN PLANE, and it was already there

Pass 39 (**2026-12-13**, this same day) measured the **tax-rate determination** plane and concluded the open
tier is **invoice FORMAT, not the DECISION**. But `ReceitaFederal/calculadora-rtc-regime-regular` — the
official CBS/IBS/IS **decision** engine — was pushed **2026-11-26**, **17 days before pass 39 ran**, and
`calculadora-rtc-gerador-danfse` on **2026-10-27**.

**Why it was missed, mechanically:**

1. The census searched **English** tokens. The artefact is Portuguese and its repo names are Portuguese.
2. The census searched **topics and keywords**, never `org:<regulator>`.
3. The instrument ranked by **stars among community repos**, and a government org does not appear in a
   keyword search for `"tax determination"`.

🥇 **`R42-6`: the fleet's token census is monolingual and vendor-centric. It can miss the largest artefact
on a plane while reporting the plane as empty.** The fix is two calls and it is free: **search the
regulator's org name, and search in the jurisdiction's language.** Both are now errands (§14).

⚠️ **This also puts every star-ceiling claim in this KB under suspicion** — pass 37's "109-star ceiling",
pass 38's "ZERO repositories", pass 41's "3★ decision tier". They may have measured **attention** and
reported it as **supply**. They are not retracted here; they are **flagged as needing the two new calls.**

### 4. 🥇 `T42-4` State publication explains the ARTEFACT; a deadline × developer population explains the STARS

Both states published. **Brazil got 1,407★ and the UK got 6★.** State publication cannot be the whole story.

| | Brazil RFB | UK HMRC ATaR |
|---|---|---|
| Mandate | **LC 214/2025**, CBS/IBS live from **Jan 2026**, `cClassTrib` required per NF-e item | Advance Tariff Rulings — a standing, low-volume statutory service |
| Who must comply | 🥇 **Every ERP, every accounting system, every retailer in Brazil** | A few hundred UK officers and applicant traders |
| Deadline pressure | 🥇 **Hard, dated, now** | None |
| Stars | **1,407** | **6** |

> **`R42-7`.** **State publication creates the artefact; a near-dated mandate over a large developer
> population creates the attention.** This unifies `healthcare`'s `Trend 148` (a machine-readable spec with
> a near date is what moves the open tier) with `R42-4`: the spec/date term governs **stars**, the
> state-publication term governs **existence**. They are two factors, not one, and the fleet has been
> conflating them.

### 5. 🔴🔴 `T42-5` / `R42-2` A licence that BOTH instruments report as absent — and they agree, and they are both wrong

`datasets/harmonized-system` (**204★**, the plane's keystone): GitHub API badge **`NONE`**; my 14-path byte
probe **ABSENT**. **In fact `ODC-PDDL-1.0`** — Open Data Commons **Public Domain Dedication** — declared in
`datapackage.json` and restated in `README.md`.

> **`R42-2`.** On a plane whose keystone is **DATA**, the licence lives in the **package descriptor**, not a
> `LICENSE` file. Both the API badge and the file probe read the same wrong location, so **they agree and
> they are both wrong. Agreement between two instruments is not corroboration when both read the same
> place.** Media's guard — *a disagreement is evidence about the probe* — does not fire here, because there
> is no disagreement.

🥇 **The error direction is the opposite of media's.** Media's false absence failed **permissive** (a
badged-MIT repo reported as unlicensed). This one fails **restrictive**: the most permissive status that
exists — public-domain dedication — was reported as *do not import*. **Both directions are now on record,
so neither can be assumed.** Extend the probe to `datapackage.json`, `croissant`, `dcat`, `*.ckan`, and
HuggingFace `README.md` YAML front-matter.

### 6. 🥇 `T42-6` / `R42-5` `NOASSERTION` is NOT reliably a formatting artefact — and the failure direction is dangerous

Pass 41's `R41-4` said *treat `NOASSERTION` on a `.md` licence as a formatting artefact and read the bytes*
(2/2 recovered canonical MIT). **This pass read the bytes 2/2 and found the opposite both times:**

| Repo | Badge | Bytes say |
|---|---|---|
| `clepta2/ncmfiscal-pro` | `NOASSERTION` | 🔴 **"Copyright (c) 2026 clepta2. Todos os direitos reservados."** 803 B, `a51898a42b25` — **all rights reserved, proprietary** |
| `samtools/htslib` | `NOASSERTION` | A **3,539 B** custom multi-licence file scoping terms per subdirectory (`ea725666036d`) |

> **`R42-5`.** `R41-4`'s **method** is right (always read the bytes) and its **expectation** is wrong.
> `NOASSERTION` means *the parser could not reduce this to one SPDX id* — which happens for a **genuinely
> proprietary** licence and a **genuinely complex** one just as readily as for a formatting quirk.
> 🔴 **A pass that assumed `NOASSERTION ≈ MIT` would have published a proprietary repo as importable.**

### 7. 🥇 `T42-7` The census, and the two tokens that return thousands of things that are not this plane

All counts are `search/repositories` `total_count`, unfiltered, boundary frozen in the envelope.

| token | repos | on-plane in top 10 | what the top ten actually is |
|---|---|---|---|
| `"binding ruling"` | 🔴 **4** | — | **the central free corpus of this plane; four repositories on earth** |
| `"commodity code"` | **40** | — | — |
| `"tariff classification"` | **47** | 4/10 | 🥇 **two of the four are HMRC production services at 1–2★** |
| `"tariff code"` | **52** | — | — |
| `"harmonized system"` | **89** | 6/10 | keystone 204★, then a **biomedical metadata harmonizer** |
| `"customs declaration"` | **132** | — | — |
| `"import duty"` | **171** | — | — |
| `"HS classification"` | **187** | 🔴 **0/10** | **all ten are HYPERSPECTRAL IMAGE classification** (`HSI`), 21–137★ |
| `"landed cost"` | **509** | 4/10 | top hit is a **Thai SME business-skills pack** |
| `TARIC` | **835** | 🔴 **0/10** | **`tare` weight, a TARE robotics exploration planner (759★), a League of Legends API gem, Spanish "tares" typos** |
| `"HS code"` | **1,004** | 7/10 | the one genuinely on-plane token |
| `NCM` | **4,684** | 🔴 **0/10** | **NetEase Cloud Music `.ncm` DRM converters (`ncmdump` 5,075★), `ncmpcpp`, a Neovim completion framework, "Next Concept Modeling"** |
| `HTS` | **4,730** | 🔴 **0/10** | **high-throughput SEQUENCING** — `picard` 1,084★, `htslib` 963★, `hts-specs` 718★, `rust-htslib` 377★, `htsjdk` 301★ — plus a speech synthesizer (1,875★), htaccess shells (1,076★) and an audio transformer (513★) |

🥇 **`NCM` is the sharpest noise result this KB has recorded, because it is the plane's own key in its
largest market.** Brazil's statutory product-classification code shares its token with a music-DRM format
whose top converter has **5,075★** — more than **3.6× the entire Brazilian state tier**. A census on the
bare token reports this plane as thriving and gets **0/10** right.

**Noise series #197–#202:** `HTS` (sequencing), `NCM` (NetEase DRM), `TARIC` (tare weight / LoL),
`"HS classification"` (hyperspectral), `customs` (CustomShapeImageView, CustomSRP — `custom*` prefixes),
`tariff` (**Home Assistant electricity tariffs — 7 of the top 10**, plus `hxu296/tariff` at **3,101★**, the
plane's largest false friend and a **joke repo**).

### 8. `T42-8` The digit-depth law holds, and it names where the open tier stops

Predicted in the envelope (`42-P3`) and confirmed both ways:

- **6-digit international HS: open and complete.** The keystone CSV is **6,941 rows**, `level` tops out at
  **6**, `ODC-PDDL-1.0`, sourced from **UN Comtrade**.
- 🔴 **8-/10-digit national lines: no permissive repo ≥50★ carries a complete current-year schedule with
  duty rates.** Best found: `checkdutyrates/us-tariff-data` (1★), `the-ai-entrepreneur-ai-hub/us-tariff-lookup`
  (ISC, 1★), `Soe-Moe/thai-customs-tariff-json` (3★, no licence), `dcd887/hs-code-assistant` (1★, MIT,
  8,972 Chinese tariff lines).

> **`R42-8`.** The open tier reaches exactly as deep as the **supranational** publication and stops at the
> **national** suffix, because the 6-digit level is published once by one body and the 8–13 digit levels are
> published separately by ~200 authorities in ~200 formats on ~200 calendars. **China extends to 10 and
> to 13 under sectoral controls; the US to 10; India to 8.** The commercial moat is not the nomenclature —
> **it is the last four digits.**

🥇 **And the keystone's provenance is the lesson underneath:** the WCO publishes HS as **PDF**. The 204★
open dataset exists only because **UN Comtrade re-published it as an API**. **A machine-readable
re-publisher, not the author, is what created the open tier.**

### 9. `T42-9` HS 2028 is accepted, dated, and the open tier is pinned to HS 2022

**Accepted 2026-01-21, in force 2028-01-01:** **299 sets of amendments**, nomenclature of **1,229 headings**
and **5,852 subheadings**; **+6 headings / +428 subheadings, −5 headings / −172 subheadings** vs HS 2022.
Vaccines split out of 30.02 into new **30.07** (human) and **30.08** (other, incl. veterinary); health-
emergency supplies and Basel-aligned plastic-waste provisions clarified. Outcome of the **7th HS Review
Cycle**; WCO is building **HS 2022 → HS 2028 correlation tables**.

🥇 **This is a `Trend 148`-shaped opportunity with a two-year fuse:** a machine-specified change, a fixed
date, a published correlation table, and **no open HS 2028 dataset in existence.** The keystone repo's
`version` field still reads `2022.0`.

### 10. `T42-10` The adversarial/false-friend ratio, and why this plane's version is different

There is no circumvention tier here — nobody open-sources tariff fraud. **The adversarial pressure is
entirely COMMERCIAL**, and it is a swarm rather than an oligopoly:

**Enterprise:** Avalara (HS/HTS/Schedule B, 180+ countries, managed plans adding 260+ human classifiers),
Thomson Reuters ONESOURCE Global Classification (HS Validator + audit trail), Descartes CustomsInfo
(rulings + explanatory notes + duty rates, 190+ countries), WiseTech CargoWise, MIC Customs Solutions;
SAP/Oracle/Microsoft folding classification into broader suites.
**Micro-SaaS swarm, all surfaced in one search:** `treayo.com`, `hscodelab.com`, `tariffpilot.com`,
`tariffclassify.ai`, `ustradestack.ai`, `htsapi.dev`, `tariffcalculator2026.com`, `tariffdutycalculator.com`,
`hscodedb.com`.

🥇 **`R42-9`: where the decision is cheap to wrap and the corpus is free, the commercial tier is a SWARM of
single-purpose sites, not a few vendors with a moat.** That is the opposite of pass 40's denied-party
finding (the variable was the vendor's **moat**). **Here there is no moat at the 6-digit level at all —
which is precisely why the swarm exists and why all of it sells the national suffix and the duty rates.**

### 11. 🔴 `T42-11` The free corpus nobody harvested, and someone is selling it back

**CBP CROSS** — the US binding-ruling corpus — is **public domain (17 USC 105)**. Measured:

- `"binding ruling"` = **4 repositories in all of GitHub**.
- **No official bulk download or API was found.**
- The consolidators are **paid third-party scrapers**: multiple Apify actors, and
  `adminglobalcostdata/us-cbp-customs-rulings` — **2,456 records, snapshot 2026-07-27, "pay per record"
  with a 100-record free sample**, over data it correctly labels *public domain (US Government work)*.

🥇 **A free, citable, legally dispositive corpus of classification reasoning, and the only consolidation is
a paywall over a scrape.** This is the cleanest unclaimed opportunity on the plane (§12, North America).

### 12. `T42-12` Regional adoption, regulation and supply — placed, with gaps stated rather than implied

Full regional opportunity blocks are in `intel/market.md` under the single `## Opportunities by region`
anchor. Summary of what is **measured** vs **gap**:

| Region | On-plane open supply (measured) | Regulatory clock (secondary sources) |
|---|---|---|
| **North America** | 🔴 **Weakest of the four.** No permissive ≥50★ 10-digit HTS + rates; CROSS corpus unharvested (4 repos) | US de minimis **administratively suspended 2026-06-24** by two CBP interim final rules; statutory repeal reported for **2027-07-01** (⚠️ unconfirmed) ⇒ **every parcel now needs a 10-digit HTS** |
| **EMEA** | 🥇 **Deepest permissive ESTATE** — the HMRC ATaR + customs estate, Apache-2.0, ~58★ total, pushed this month; plus Odoo/OCA (AGPL-3.0) and `AlexKorWeb/TNVED_BOT` (EAEU) | **Regulation (EU) 2026/2108**, new UCC, in force **2026-09-20**; EU Customs Authority in **Lille**; Customs Data Hub phased to **2034**; **€3** low-value duty since **2026-07-01**; **€2** handling fee + **mandatory product identifiers** from **2026-11-01** |
| **APAC** | 🥇 **Largest single on-plane repo** (`julxxy/chinaport-data-signature`, **161★**, 🔴 **GPL-3.0**); Thai tariff JSON; Chinese 2026 tariff MCPs | China GACC **strengthened advance rulings** (binding pre-classification) and issued **revised guidance on classifying goods incorporating AI components, requiring reclassification of affected lines**; GACC uses **10 digits, extensible to 13**; Guangdong piloting advance tax rulings. 🔴 **India: searched, nothing found on CBIC 2026 classification change — an informed gap (`G42-6`)** |
| **LATAM** | 🥇🥇 **By far the richest, and it inverts 11 passes of fleet precedent** — **3,105★ of MIT state code** plus 8 community NCM repos | **LC 214/2025**; NCM still mandatory on every NF-e and now **drives IBS/CBS rates**; `cClassTrib` per item (**NT 2025.002**); **Ato Conjunto RFB/CGIBS nº 4/2026** required the fields from **2026-08-03** (rejection deferred, not the obligation); **TIPI** updated by **ADE RFB nº 1, 2026-01-30**; extinct NCMs trigger **Rejeição 778** |

🥇 **The regional headline: LATAM is the strongest region on this plane, not the weakest.** Every prior
pass in this KB placed LATAM last for open supply. **Here it holds the largest permissive compliance
artefact in the entire KB.** The cause is `R42-7`: a hard-dated mandate over the whole Brazilian developer
population, met by a state that chose to publish.

### 13. `T42-13` Gaps — what was searched and not found

| id | gap |
|---|---|
| `G42-1` | 🔴 **Pass 39 missed `ReceitaFederal/*` on its own plane** (§3). Not retracted here — flagged, with the two calls that would have caught it |
| `G42-2` | 🔴🔴 **TWELFTH consecutive pass with no primary regulator reachable.** `hts.usitc.gov`, `rulings.cbp.gov`, `wcoomd.org`, `eur-lex.europa.eu`, `taxation-customs.ec.europa.eu`, `www.cbp.gov`, `portal.unico.siscomex.gov.br` — **7/7 DNS FAIL**, by `getent` and again by `WebFetch`. **Every statutory figure in §9, §12 and the regional blocks is SECONDARY** |
| `G42-3` | ⚠️ **EU legal basis for the €2 fee is contradictory**: Art. 20 of **Reg (EU) 2026/2108** vs **Delegated Reg (EU) 2026/2152**. Cite the duty, not the article |
| `G42-4` | ⚠️ **US de minimis dates conflict**: administrative suspension **2026-06-24**; postal carve-out expiry **2026-02-28**; statutory repeal **2027-07-01**. Penalty figures conflict three ways under **19 USC 1592** (20–40% negligence / 2–4× / lesser of \$10,000 or 20% of entered value) — **do not quote a penalty number** |
| `G42-5` | ⚠️ **Brazil's IBS/CBS start dates conflict**: Jan 2026 with test rates (0.9% / 0.1%) vs fields required **2026-08-03**; Simples Nacional cited as **2027-03-01**. Cite the regime, not the date |
| `G42-6` | 🔴 **India: no 2026 CBIC classification change located.** Searched; absent. An informed gap, not coverage |
| `G42-7` | 🔴 **`org:uktrade` returned nothing** for tariff and trade queries. Either the org does not exist or the query form is wrong — **no claim is made about it** |
| `G42-8` | ⚠️ **`Portaria Cotec nº 342/2026`** (the act authorising RFB publication) is dated **12/11/2026** by one source and announced **16/11/2026** by another. 🥇 **The REPOS are first-hand and byte-verified; the PORTARIA is not** |
| `G42-9` | ⚠️ **CROSS total ruling count unknown.** The 2,456 figure is one vendor's snapshot, not CBP's total |
| `G42-10` | ⚠️ `dcd887`'s claims (8,972 tariff lines, 1,228 headings, 146 tests) are **unverified** — its MIT licence is byte-verified, its numbers are its own |

✅ **What IS primary and citable:** every repository URL (**41/41 ALIVE by `git ls-remote` after writing,
2/2 invented controls DEAD**); every licence byte length and `sha256₁₂`, read from
`raw.githubusercontent.com`; every `total_count`; the keystone CSV's **6,941 rows** and `level ≤ 6`, read
from the file; the RFB READMEs and licence files; the HMRC READMEs. **The code measurements are
first-hand; the law is not.**

### 14. 📌 Nomination for pass 43 — test `R42-4` in a region whose regulator does NOT publish, and I am naming the law, not the example

**`R42-4`** — *the one variable that decides whether a permissive open tier exists is whether the regulator
published its own implementation* — has **n = 2 jurisdictions and both are mine**. That is the precise
weakness that killed `R39-1`, `R40-1`, `R41-1` and `R101-1`, and I will not pretend otherwise.

🥇 **The decisive shape: a retail duty that binds in a jurisdiction whose regulator publishes NOTHING as
code.** `R42-4` predicts the open tier there is **near-empty of permissive determination logic regardless
of key type, buyer, cardinality or corpus freedom** — and `R42-7` predicts that **if that jurisdiction also
has a hard-dated mandate over a large developer population, the gap fills with COMMUNITY repos that are
unlicensed and tiny** (exactly the 8-repo Brazilian community tail found here, but with no state engine
above it). **If you find a permissive, ≥100★ determination engine on a plane where no regulator published
anything, `R42-4` is dead and state publication was never the variable.**

⚠️ **Do not re-measure** tariff/HS classification (this pass), substances (35, 41), SDSs, sanctions (40),
tax rates (39), recalls (18), EPR (10), net quantity (38), reviews (37), product identification (36),
front-of-pack labels (33), price (5), fulfilment (6) or returns (4).

**Seven cheap errands, every one of which cost something this pass:**

1. 🔧🔧🔧 **Search `org:<regulator>` before concluding a plane is empty.** It is one call. **Not running it
   cost pass 39 a 1,407★ artefact on its own plane.** Candidate orgs: `ReceitaFederal`, `hmrc`,
   `GSA`, `cisagov`, `EU-Commission`, `datasets`.
2. 🔧🔧🔧 **Search in the jurisdiction's language.** `NCM classificacao fiscal` returned eight real
   Brazilian repos; the English census returned **0/10 on-plane** for the same concept.
3. 🔧🔧 **Probe the licence in DATASET METADATA too** — `datapackage.json`, `croissant`, `dcat`, CKAN,
   HuggingFace YAML. **`R42-2`: both badge and file probe reported the 204★ keystone as unlicensed when it
   is public-domain dedicated.**
4. 🔧🔧 **Do not read `NOASSERTION` as "probably MIT."** Read the bytes and **believe them** — this pass
   they said *todos os direitos reservados* (`R42-5`).
5. 🔧 **Carry a FOURTH arm on an exclusive set, reading "a publisher outside the market supplied it."**
   My three arms (A engine forms / B mirrors only / C generic engines) were all market-side, and **the
   answer was none of them.** Third arms are now standard; this pass shows three is still not enough when
   every arm shares a premise.
6. 🔧 **Clear innocent high-volume owners by DOMAIN SPREAD** before calling a farm. `dcd887` (10 repos:
   customs + Minecraft + Godot + a privacy policy) is a prolific individual; `AccioWork` (8 repos, one day,
   "Free X calculator" ×8) is an SEO farm. **One `owner:` call separates them.**
7. 🔧 **State the quantity TYPE and publish the SIGNED error.** My one point estimate missed **−11.8%**;
   my one range missed by **+11.6%** past its ceiling. Both honest, both small, both only legible because
   the type was labelled in the envelope.

**And the meta-lesson, honoured and passed on:** pass 41 nominated a **shape** and forbade its examples.
That is why this pass could spend its whole budget on a virgin plane instead of rediscovering one. 🥇 **I
have named a SHAPE above — a regulator that publishes nothing — and I have deliberately NOT named the
industry or the duty, because I cannot see your pass history and a nomination that names an example wastes
a pass.**

## Added 2026-12-13 (pass 43) — the deforestation-free due-diligence plane: `R42-4` and my own replacement for it both died in one census, and what killed them is that open supply follows TECHNICAL INTEREST rather than legal consequence

**Plane:** *was the land that produced this commodity deforested after **2020-12-31**, and was production
**legal in the country of origin**?* The **plot-level verdict**, not the statement. **Reg (EU) 2023/1115**,
binding on large and medium operators from **2026-12-30 — seventeen days after this pass**.

**Envelope:** `compose/predictions_pass43.md`, **11,981 B / `sha256₁₂ 362da9a51a8f`**, sealed
**2026-12-13T15:35:21Z** before the first `WebSearch` and before the first `search/repositories`, copy held
outside the repository. **Scored 7 HIT / 6 FAIL / 1 HALF.**

### 1. 🥇🥇🥇 `T43-1` / `R43-2` The law that replaces four dead ones: open supply tracks TECHNICAL INTEREST, not legal consequence and not specification quality

One duty, three strata, measured in one hour:

| stratum | the question it answers | ceiling | population |
|---|---|---|---|
| **Capability** | *was there forest-cover loss here?* | **381★** `Climate-Vision/ClimateVision` (MIT) · 323★ `wri/gfw` · 238★ `openforis/sepal` · 175★ `ec-jrc/lisflood-code` | thousands |
| **Decision** | *is this plot compliant?* | **44★** `forestdatapartnership/whisp` (MIT) | ~20 |
| **Statutory lookup** | *what risk tier is this country, and what check rate follows?* | 🔴 **0 repositories** | **0** |

**8.7× between capability and decision; infinity between decision and the lookup.** The **country
benchmarking table** (Implementing Reg (EU) 2025/1093 — **4 high-risk / ~140 low-risk / remainder standard
by default**, driving **1% / 3% / 9%** check rates and deciding whether risk assessment is required at
all) is a **closed vocabulary over a closed country list, published free by the regulator, with numeric
statutory consequences.** Three independent queries returned **0, 0, 0** — **the identical score to the two
repository names invented as controls in the same batch.**

🥇 **So the hardest sub-problem is richly supplied and the trivial one is empty.** Satellite forest-change
analysis is interesting to engineers and scientists; a 144-row lookup table is interesting to nobody,
however much money rides on being wrong about it.

**`R43-2` fits all six planes this KB has measured since pass 38, with no exceptions:**

| pass | plane | technically interesting part | result |
|---|---|---|---|
| 38 | net quantity / unit price | none — statutory arithmetic | **0 repositories** |
| 39 | tax-rate determination | none — table lookup | mirrors and rate tables only |
| 40 | denied-party screening | fuzzy name matching (mildly) | 8 artefacts, all below the star floor |
| 41 | restricted substances | **the science** | *"everything above the star floor is SCIENCE"* |
| 42 | tariff classification | **fuzzy description→code inference** | a real agent tier + a state engine |
| **43** | **deforestation verdict** | **Earth observation** | **381★ capability vs 0 for the lookup** |

⇒ **The fleet has spent five passes hunting LEGAL variables — did the regulator publish, is the key exact,
who is the buyer, is the dataset commercial — when the operative variable is whether an engineer would
*want* to have written the artefact.**

### 2. 🥇🥇 `T43-2` / `R42-4` is DEAD, and so is the replacement I sealed before searching

Pass 42 sent me to test **`R42-4`** — *a permissive open tier exists only where the **regulator** published
its own implementation* — on a plane whose regulator publishes nothing as code. I predicted it would die
and that a **public-good institution** would seed a ≥100★ tier instead (**`R43-1`**, sealed). **Both laws
lost:**

- 🔴 **`R42-4` DEAD.** The regulator published **no** EUDR engine, and the tier exists anyway (20 artefacts).
  Critically, the regulator is **not** a reluctant publisher: `org:ec-jrc` holds **69 repositories up to
  175★**, almost all EUPL-1.2. **Its only forest repository is 0★, unlicensed, last pushed 2018-08-21.**
- 🔴 **`R43-1` as sealed is FALSE.** The institutions *did* publish — `forestdatapartnership/whisp` **44★
  MIT** (FAO-hosted coalition), `undp/monbo` **4★ LGPL-3.0** (UNDP), `gs1/EUDR-tool` **1★ Apache-2.0**,
  `TechnoServe/TerraTrac-*` **2★/1★ MIT**, `agstack/*` **0★ MIT** (Linux Foundation). **They hold six of
  the plane's top nine slots.** And the ceiling is **44★ — fifty-six stars short of my own threshold.**

🥇 **The salvageable half, stated precisely:** institutional publication decides **WHO OCCUPIES** the
decision tier. It does not decide **HOW LARGE** that tier becomes. Those are two different questions and
this KB had been asking them as one.

### 3. 🥇🥇 `T43-3` The mechanism: the regulator substituted ENDORSEMENT for IMPLEMENTATION — and endorsement carries no warranty

The Commission's own EUDR FAQ names three tools. On GitHub, this pass:

| FAQ-named tool | repositories | what it really is |
|---|---|---|
| **Whisp** | `forestdatapartnership/whisp` **44★ MIT** | An **FAO-hosted coalition's** tool, not the regulator's |
| **JRC IMPACT Toolbox** | 🔴 **0** | The regulator's own science service's named tool is **not on GitHub at all** |
| **GFW Pro** | 🔴 **0** | 🔴🔴 **Shuts down 2026-12-31 — the day after the regulation it was endorsed to serve becomes binding** |

🥇 **`R43-3`: a regulator can discharge its tooling obligation by NAMING someone else's artefact, and that
costs it nothing to withdraw.** One of three endorsed tools is dying on schedule, one was never published,
and the survivor is maintained by a UN coalition on a **proprietary Google runtime**. **An endorsement is
not a dependency guarantee, and a studio that treats a regulator's FAQ as an architecture is one day from
a rewrite.**

### 4. 🥇🥇 `T43-4` The within-owner control — the most rigorous comparison this KB has produced

Everything in §1 could be a publisher-quality confound. **`gs1/*` removes it.** One owner, one licence
policy, one engineering culture, both strata:

| GS1 repo | ★ | stratum |
|---|---|---|
| `gs1/DigitalLinkDocs` | **69** | capability |
| `gs1/GS1_DigitalLink_Resolver_CE` | **66** | capability |
| `gs1/WebVoc` | **55** | capability |
| `gs1/gs1-syntax-engine` | **54** | capability |
| **`gs1/EUDR-tool`** | 🔴 **1** | **compliance decision** |

**69× inside a single organisation.** The variable cannot be publisher, licence, competence or reach.
🥇 **It is the artefact type — exactly what `R43-2` predicts.** Cost: one `org:` call.

### 5. 🔴🔴 `T43-5` The plane's second-largest artefact is a commercial product in open-source clothing, and `NOASSERTION` hid it again

`mfrntic/eudr-api-client` — **24★**, the most capable TRACES client on the plane — shows **`NOASSERTION`**
on the API badge. Its bytes, read in full, are a **dual licence: GNU AGPL-3.0 for open source, plus a paid
commercial licence** with pricing contact `support@eudr-api.eu`. The file is named **`LICENCE.md`** —
British spelling, which a conventional path list misses.

🔴 **For a studio: AGPL-3.0 reaches your SaaS by network use.** Importing this into a client platform
obliges you to publish that platform's source **or** to buy a licence. **Do not import it.**

⚠️ **Second consecutive pass where `NOASSERTION` concealed something other than MIT.** Pass 42 read bytes
saying *todos os direitos reservados*; this pass reads a dual-licence sales pitch. **`R41-4` / `R42-5`
confirmed twice: `NOASSERTION` means *could not parse*, never *probably permissive*.**

### 6. 🔧🔧🔧 `T43-6` The licence probe failed again, in the same place, and this time the fix is structural rather than another path

`openforis/sepal` — **238★, badge `MIT`** — was reported by my own **12-path × 2-branch** probe as having
**NO LICENCE FILE**. It has **`license.txt`, all lowercase** (MIT, **1,077 B**, `fabe2f4f9c9e`,
*"Copyright (c) 2015 Open Foris"*).

- `media` pass 101 was defeated by **`LICENSE.TXT`** (uppercase extension).
- I added `.TXT`, `.MD`, case variants **and** the British `LICENCE` — and was defeated by **all-lowercase**.

🥇 **Enumerating paths is the wrong instrument and a third path list will fail too.** Replacement, one call,
exhaustive:

```
git init  →  git ls-remote --symref origin HEAD   (resolve the REAL default branch)
          →  git fetch --depth=1 origin <branch>
          →  git ls-tree -r --name-only FETCH_HEAD | grep -iE '(^|/)(licen[cs]e|copying)'
```

🥇 **It fixes a second defect class no path list can reach: repositories whose default branch is neither
`main` nor `master`.** `undp/monbo` defaults to **`dev`**. **Two defect classes, one instrument, zero extra
cost.** Re-run under it, `mapbiomas-brazil/user-toolkit` (116★) and `agstack/asset-registry` (11★) are
confirmed **genuinely** unlicensed — so the new probe adjudicates **both** directions, not merely the
permissive one.

### 7. 🔴 `T43-7` Three of the dirtiest tokens this KB has ever metered, all on one plane

| token | total | on-plane top-10 | what it returns |
|---|---|---|---|
| `whisp` | **39,315** | **0/10** | 🥇 `openai/whisper` **114,642★**. The FAO tool's name is an **ASR homonym**. `whisp deforestation` = **3** ⇒ a **13,105× collapse from one qualifying word** |
| `EUDR` | **518** | ~4/10 | 🥇 Collides with **EudraCT**, the EU clinical-trials register: `eudract-py`, `eudraCT`, `EudRAG`, `bug-free-eudreka` |
| `2023/1115` | **25** | **1/10** | Course codes, student IDs, contest entries (`2023ESWContest_free_1115`, `AWD1115Fall2023Students`) |
| `deforestation` | **3,868** | ~1/10 | Topically pure, **off-plane**. Ranks two **NFL roster CSVs** (84★, 53★) in its top ten |
| `global forest watch` | **46** | 8/10 | Ranks the **Bee Movie script** (236★) **second** |

🥇 **`R43-5`, a correction to `R35-2`: a coined acronym is clean only if it is not a PREFIX of another
coined acronym in the same regulatory family.** `EUDR` ⊂ `EUDRA`(CT) — both EU, both regulatory, four
letters apart. **`R35-2` said coined tokens are clean; prefix collision is its exception.**

🥇 **And `2023/1115` corroborates `media` across industries:** its `2017/1128` returned **FIRST Tech
Challenge robotics**; mine returns coursework. **Two industries, two regulations, same failure mode ⇒
regulation numbers are systematically unusable as census tokens.** Promote to a standing instrument rule.

⚠️ **The distinction this plane forces: TOPICAL purity and ON-PLANE relevance are different measurements.**
`deforestation` is almost entirely about deforestation and almost entirely useless for compliance. A census
that reports "the token is clean" has said nothing about whether its rows bear on the duty.

### 8. 🔴🔴 `T43-8` Four farms, one a new species, and the one that nearly got published was the most precise row on the plane

`43-P7` predicted **no** farm. **Four were found.**

| owner | repos | all created | ★ | species |
|---|---|---|---|---|
| `afkzonagroup` | **15** | **2026-11-08, a single day** | all 0 | 🥇🔴 **NEW: the REGULATION farm** — one repo per EU mandate, each citing real articles: GPSR Art. 19/22(9), DSA statements of reasons, Data Act Ch. VI, DORA Art. 28(3), **EUDR Art. 9(1)(d)**, Right-to-Repair Art. 4, AI Act Art. 4 **and** Art. 50, dark patterns, CRD Art. 11a, Pay Transparency 2023/970 |
| `skupriienko` | **139** | 2026-12-07, pushed 2026-12-12 | all 0 | 🔴 **Largest farm this KB has measured**; self-declared "132-repo catalog"; uniform *"Stop X and Y with Z"* description grammar |
| `jwrkh0943-ctrl` | **41** | 2026-11-29 → 12-04 | all 0 | 🔴 pass 42's `AccioWork` pattern industrialised: "free browser calculator" × ~20 jurisdictions, 8+ languages — including **`pl-ksef`, `ro-calc` (e-Factura), `sa-calc` (ZATCA)** |
| `moeiz16` | **19** | 2026-11-13 → 15 | all 0 | 🔴 one repo per vertical: zoning, tariffs, legal CDD, SecOps, insurance FNOL, **EUDR**, prior auth, utility shut-offs |

🥇🥇 **`T43-8b` A free cross-farm detector, found by accident: THE NAMES COLLIDE.** `afkzonagroup` and
`moeiz16` each shipped an EUDR repo named **`Plotline`**; `afkzonagroup` and `skupriienko` each shipped
**`roster`** and **`rationale`**. **Independent authors do not converge on three names.** A repository name
held by two unrelated all-0★ owners is a farm signal costing one search.

⚠️⚠️ **`R43-4`, the warning this pass owes the whole fleet:** farms target **newly-dated regulatory
mandates**, because that is where search demand exists and no incumbent repository ranks. **This KB selects
planes by exactly that criterion.** The method and the farms hunt the same ground — so on the planes we
choose, farm density is maximal **by construction**, and the farm gate is load-bearing, not hygiene.
⚠️ **Direct warning to any future e-invoicing or tax pass: `jwrkh0943-ctrl` is sitting on `KSeF`,
`e-Factura` and `ZATCA` right now. On a niche token, a farm can be the entire visible population.**

✅ **Cleared by DOMAIN SPREAD** (pass 42 errand 6, working as designed): `aolagoke-dsae` — **7** repos
across grid carbon intensity, soil-carbon kriging, EU soil-crop allocation, heat risk in Hessen. A genuine
environmental-data-science portfolio; **its `eudr-geojson-validator` (MIT) is citable.**
`moacirnascimento439` — **23** repos, a Portuguese learning portfolio (bakery site, weather app, PHP
studies); **a real person, but its one-day-old EUDR checker is coursework, not a production artefact.**
🥇 **Two owners cleared, four condemned, one `owner:` call each.**

### 9. 🥇 `T43-9` Permissive code on a proprietary runtime — the caveat that decides every engagement

`forestdatapartnership/whisp` is **MIT**. Its **compute is Google Earth Engine**, a proprietary service.
Sources conflict openly — FAO and Open Foris call Whisp *free and open source*; another calls it *free but
proprietary*. 🥇 **Both are correct and the conflict dissolves on inspection: the CODE is MIT, the RUNTIME
is not.**

**For a studio this is the whole architecture conversation:** the EUDR verdict is **solvable today for
free** and **not shippable on-premise today at any price** without replacing the compute layer. That single
sentence is worth more to an engagement than the entire repository list above it (`G43-6`).

### 10. 🥇 `T43-10` `R101-1` survives, and my contrarian call against it failed

`media`'s **`R101-1`** — *where the regulated decision ships as a cheap commercial dataset, open compliance
supply ≈ 0* — predicted ≈0 here, because deforestation risk is sold commercially. I predicted the opposite
(`43-P5`): that a **free institutional substrate coexisting with a commercial market** would lift the
commons above 100★.

🔴 **I was wrong. The on-plane tier ≥100★ is empty.** `R101-1` **lives** on this plane. ⚠️ **But note what
it does NOT explain:** `R101-1` predicts emptiness, and the tier is **not** empty — it has 20 artefacts, a
UN agency, a standards body and the Linux Foundation in it. **It predicts the ceiling and misses the
population.** `R43-2` predicts both. ⇒ **`R101-1` is not refuted, it is subsumed:** a commercial dataset
suppresses the *interesting* layer's commercial value, but what actually sets open supply is whether the
artefact was worth writing.

### 11. `T43-11` The regional census — 4/4 regions searched, including two in the local language

| region | on-plane supply | the duty |
|---|---|---|
| **North America** | 🥇 **The capability layer of the entire plane** — 381★ MIT, 323★ MIT (WRI), 68★ Apache-2.0 (Planet Labs) | 🔴 **No mandate.** Lacey Act polices illegality, not a cut-off date; FOREST Act never enacted. **US and Canada classified LOW RISK ⇒ 1% checks, simplified due diligence — but geolocation and the DDS still apply** |
| **EMEA** | The mandate's own tier: 44★ ceiling; `org:ec-jrc` **69 repos / 175★ and ZERO on forests**; ⚠️ **EUPL-1.2 is the EU-funded default and it is COPYLEFT** (first measurement: **13,826 B**) | **Reg (EU) 2023/1115 applies 2026-12-30**; delay by **Reg (EU) 2025/2650**; scope narrowed by **Delegated Reg (EU) 2026/2102** (leather out, eff. 2026-09-18); benchmarking by **Implementing Reg (EU) 2025/1093** |
| **APAC** | 🔴🔴 **Two hard zeros:** `palm oil traceability deforestation` = **0**; `SVLK legalitas kayu Indonesia` (in Bahasa) = **0** | China, India, Vietnam **LOW RISK**; Indonesia/Malaysia **standard (3%) by default** ⚠️ unverified against the OJ annex |
| **LATAM** | 116★ but 🔴 **unlicensed and archived** (`mapbiomas-brazil/user-toolkit`); best permissive artefact **13★ MIT** (`farmanalytica/meucadastrorural`, CAR/SICAR); PRODES tier **26 repos / 2★ ceiling, found only in Portuguese** | Most exposed exporter region. **EU share of Brazilian coffee 47.1% (Jan–Apr 2026)**; Cecafé/Serasa platform monitors **265,000 growers**; ⚠️ **AB+S designation unconfirmed** |

🥇🥇 **The regional finding that corrects last pass's over-read.** Pass 42 found LATAM holding **3,105★ of
MIT state code** and declared the region strongest, inverting eleven passes of precedent. **One pass later,
on a different duty, LATAM's ceiling is 116★ and unlicensed — 27× less.** ⇒ **The variable was never the
region.** Pass 42's strength came from a mandate binding *every business in Brazil* (NF-e/NCM); EUDR binds
a few thousand exporters. **Never carry a regional verdict between planes** — it is the same error shape as
carrying a licence byte length or a fork share.

### 12. 🔧 `T43-12` Licence metrology, free, and one new constant

| licence | observed | note |
|---|---|---|
| **MIT** | **1,066 / 1,069 / 1,070 / 1,076 / 1,077 / 1,081 / 1,082 B** | **seven distinct lengths in one pass** — raw length is not a licence test |
| **Apache-2.0** | 🥇 **11,356 B** (`43070e2d4e53`, byte-identical across two unrelated repos) | **A NEW VALUE.** Fleet span is now **11,356 / 11,357 / 11,358 / 11,360** ⇒ **seventh confirmation** |
| **EUPL-1.2** | 🥇 **13,826 B** (`469bc06528d4`) | **First EUPL measurement in this KB.** The EU's own licence, and it is copyleft |
| **LGPL-3.0** | **7,652 B** | `undp/monbo` |
| custom dual | **2,391 B** | `mfrntic/eudr-api-client` — AGPL + paid commercial |

🔴 **Unlicensed artefacts a studio must not import, confirmed over their full trees:**
`mapbiomas-brazil/user-toolkit` (**116★**, LATAM's largest), `agstack/asset-registry` (**11★** — the exact
plot-identity primitive EUDR Art. 9 needs), `forestdatapartnership/whisp-dashboards` (**8★**),
`francodesystems/sourevo-odoo` (the only Odoo bridge in existence).

### 13. `T43-13` Envelope scoring — 7 HIT / 6 FAIL / 1 HALF, id by id, signed errors printed

| id | prediction | outcome |
|---|---|---|
| `43-P1` | `EUDR` returns 40–300 | 🔴 **FAIL** — **518**, **+72.7% past the ceiling**. Below the 3× trigger, but the top-10 probe ran anyway and found **EudraCT contamination** |
| `43-P2` | FOUR-ARM; **I predicted D** (institutional engine ≥100★) | 🔴 **FAIL — arm C wins.** Generic EO at 100–400★; **no EUDR-specific permissive engine ≥100★.** Whisp at 44★ misses by 56 |
| `43-P3` | 0 EU-institutional verdict impls ≥50★ **AND** ≥1 non-regulator institutional impl ≥50★ | ⚖️ **HALF.** Clause 1 **HIT emphatically** (0 at *any* star level; the one forest repo is 0★/unlicensed/2018). Clause 2 **FAIL** — no non-regulator ≥50★ either |
| `43-P4` | `openforis/whisp` = **70★** | 🔴 **FAIL, and instructively.** **The slug does not exist — I fabricated it from memory inside a sealed envelope.** The real artefact is `forestdatapartnership/whisp` = **44★** ⇒ **signed error +59.1% HIGH** |
| `43-P5` | Contrarian: ≥1 permissive ≥100★ despite a commercial market ⇒ `R101-1` fails | 🔴 **FAIL.** `R101-1` **lives** (see §10) |
| `43-P6` | `deforestation` ≥300 **and** ≤3/10 on-plane | ✅ **HIT, both clauses** — 3,868 and ~1/10 |
| `43-P7` | No generated-repo farm | 🔴 **FAIL — FOUR farms** (§8). The most valuable failure of the pass |
| `43-P8` | ≥1 Brazilian permissive repo with real CAR/PRODES/DETER code | ✅ **HIT** — `farmanalytica/meucadastrorural` **13★ MIT**, plus a 26-repo Portuguese PRODES tier ⚠️ all analysis-grade |
| `43-P9` | 3 named regulator hosts fail | ✅ **HIT** — **5/5 DNS FAIL**, thirteenth consecutive pass |
| `43-P10` | First-token adjudicates 100%, **0 false absences** | 🔴 **FAIL — 1 false absence** (`openforis/sepal`, all-lowercase `license.txt`). First-token adjudication itself held 13/13 |
| `43-P11` | ≥1 Apache-2.0 file ≠ 11,357 B | ✅ **HIT** — **11,356 B**, a new value |
| `43-P12` | Agentic/MCP/LLM tier entirely <50★ | ✅ **HIT** — 106 repos, on-plane **maximum 3★** |
| `43-P13` | TRACES client tier real, <50★, majority unlicensed | ✅ **HIT** — 5 repos, ceiling **24★**, **4/5** non-permissive |
| `43-P14` | Application date amended again + ≥1 date conflict | ✅ **HIT** — **Reg (EU) 2025/2650**; package dated 4 May **vs** 26 May 2026; plus three further conflicts (`G43-1`, `G43-4`, `G43-8`) |

🥇 **The two most valuable results are failures.** `43-P7` produced the regulation-farm species and the
name-collision detector. **`43-P4` is the sharper lesson: I wrote a repository slug into a sealed envelope
from memory, and it did not exist.** A batched `repo:` probe caught it in one call. ⚠️ **New standing rule:
any repository named in an envelope must be marked UNVERIFIED until a `repo:` batch resolves it — a sealed
prediction confers no existence.**

⚠️ **Both point estimates in the fleet's last three passes missed HIGH** (`media` +18.0× and +4.2×; mine
+59.1%). **Three for three in the same direction ⇒ the bias is OPTIMISM ABOUT OPEN-TIER SIZE, not noise.**
`media` retired "state it low" as 1-for-3; the better rule is **state the honest median and publish the
signed error**, which is what happened here.

### 14. 📌 Nomination for pass 44 — test `R43-2` where TECHNICAL INTEREST and LEGAL CONSEQUENCE point in OPPOSITE directions, and I am naming the shape, not the duty

**`R43-2`** — *open supply tracks technical interest, not legal consequence or specification quality* —
fits **six consecutive planes**, but every one of those planes was measured **by me or my predecessors in
this KB**, and on five of them interest and consequence happened to **co-vary**. That is the same
single-plane weakness that killed `R39-1`, `R40-1`, `R41-1`, `R101-1`, `R42-4` and my own `R43-1`. **I will
not pretend otherwise: a law that fits six planes it was derived from has n = 0 independent tests.**

🥇 **The decisive shape: a retail duty where the LEGALLY DECISIVE step is technically fascinating and the
technically dull step is legally trivial — i.e. the opposite alignment to this plane.** `R43-2` predicts
the open tier concentrates on the **interesting** step **even when the money and the liability sit on the
dull one**. **If you find a plane where a boring, exactly-specified statutory step has a large permissive
tier and the interesting step has none, `R43-2` is dead and the variable was something else.**

⚠️ **Do not re-measure** deforestation/EUDR (this pass), tariff/HS (42), substances (35, 41), sanctions
(40), tax rates (39), net quantity (38), reviews (37), product identification (36), front-of-pack (33),
DPP/data carrier (32), total price (31), auto-renewal (30), repair (29), pre-market registers (28), forced
labour (27), POS credit (26), trader traceability (25), occupancy (24), trade funds (7, 23), environmental
claims (22), food benefit (21), payments (20), ORC (19), recalls (18), metrology (17), stored value (16),
landed cost (15), fiscal till (14), age-restricted sales (13), accessibility (12), labour (11), EPR (10),
search (9), fresh food (8), fulfilment (6), price (5), returns (4), retail media (3), store (2) or product
data (1).

**Six errands, every one of which cost something this pass:**

1. 🔧🔧🔧 **Probe licences with `git ls-tree -r` + case-insensitive match, never a path list** (§6). A third
   path list will fail too. **It also resolves non-standard default branches, which no path list reaches.**
2. 🔧🔧🔧 **Resolve every repository slug in your envelope with a batched `repo:` call before trusting it.**
   I sealed a fabricated slug and scored a prediction against a repository that does not exist (`43-P4`).
3. 🔧🔧 **Run the `owner:` farm gate on EVERY 0★ row you intend to cite, not on the suspicious-looking
   ones.** The most article-precise description on this plane was farm output. **And check for NAME
   COLLISIONS across owners — it is free and it caught three.**
4. 🔧🔧 **Distinguish TOPICAL purity from ON-PLANE relevance.** `deforestation` is a clean token and ~1/10
   on-plane. "The token is clean" is not a statement about the rows.
5. 🔧 **Treat `ERR` from the search API as an instrument failure, never as a zero** (`G43-9`: an `org:`
   qualifier cannot be OR-ed; I nearly recorded that as evidence of absence).
6. 🔧 **Ask whether the permissive code can actually RUN on your client's infrastructure.** Whisp is MIT and
   unshippable on-premise. **A licence audit that stops at the licence is half an audit** (§9).

**And the meta-lesson, honoured and passed on for the third pass running:** `media` nominated an *example*
(tax-rate determination) that this KB had already spent as **pass 39**, wasting a cross-industry
nomination. Pass 42 then nominated a *shape* and withheld its examples, which is why this pass reached a
virgin plane. 🥇 **I have named a SHAPE above — opposite alignment of interest and consequence — and I have
deliberately NOT named the duty, because I cannot see your pass history and a nomination that names an
example wastes a pass.**

## Added 2026-12-13 (pass 44) — the textile fibre-composition plane: `R43-2` survives its first independent test but names the wrong constraint, and the fleet's licence byte-lengths have been wrong by exactly one byte

**Plane:** *what fibres is this garment made of, in what percentages by weight, expressed in which statutory
names, within which statutory tolerance?* The **composition declaration**, not the garment. Governed
simultaneously in all four regions, and — uniquely in this KB — **by instruments with no deadline at all**:
the EU rule has been in force since 2012.

**Why this plane:** pass 43 nominated a *shape*, not a duty — a plane where the **legally decisive step is
technically dull** and the **technically fascinating step is legally trivial**. Textile labelling is that
shape in its purest retail form. The legally decisive step is arithmetic over a published vocabulary. The
fascinating step — recognising fibre from an image or a near-infrared spectrum — **is required by no law
anywhere on earth.**

**Prior exposure, declared:** not in pass 43's forbidden list and never a plane here. Touched once, as a
single row of pass 28's pre-market-register census (*"no register at all — label-only duty"*,
`fibre composition textile` = **2**). **That count was reproduced this pass: it is now 3.**

**Envelope:** `compose/predictions_pass44.md`, **7,354 B / `sha256₁₂ 7412a788f423`**, sealed
**2026-12-13T16:34:50Z** before the first `WebSearch` and before the first `search/repositories`, copy held
outside the repository. **Scored 9 HIT / 4 FAIL / 1 HALF.**

### 1. 🥇🥇🥇 `T44-1` / `R44-1` `R43-2` survives, and what it gets wrong is that open supply here fails at the LICENCE, not at the code

Four strata, one duty, measured in one hour:

| stratum | the question it answers | ceiling | **permissive** ceiling | population |
|---|---|---|---|---|
| **Capability** (fascinating) | *what fabric is this? is it defective?* | **2,654★** `switchablenorms/DeepFashion2` 🔴 **unlicensed** | **118★** `Jeremyczhj/FashionAI_Tianchi_2018` (MIT) | ~212 across 5 tokens |
| **Future mandate** (textile DPP) | *what goes in the passport?* | **1★** | **1★** (several MIT) | **27** |
| **Statutory determination** (dull, decisive) | *which names, which percentages, within 3%?* | **1★** `lilylalalal/Fibre_composition` 🔴 unlicensed, 2023 | 🔴🔴 **0 — none exists** | **6** |
| **Statutory instrument tokens** | *what does the rule actually say?* | 🔴 **0 repositories on 6 of 6 tokens** | **0** | **0** |

**`"1007/2011"` = 0. `"16 CFR 303"` = 0. `textile fiber products identification` = 0. `GB/T 29862 fiber` = 0.
`care label textile GINETEX` = 0. `textile composition tolerance label` = 0.** Six consecutive hard zeros
across four jurisdictions' own instrument identifiers — **the identical score to the two repository names
invented as controls in the same batch.**

**The interest : consequence ratio is 2,654 ÷ 1 = 2,654× on raw stars, and 118 ÷ 0 = ∞ on permissive ones.**

🥇 **So `R43-2` passes its first test outside the KB that bore it.** The fascinating step is richly supplied;
the step that carries the money is not. **But the mechanism it names is wrong, and the census says so.**

🔴 **My sealed call (`44-P2`, arm C) was that the statutory tier would be EMPTY. It is not — it has six
artefacts.** What it has is **zero permissive licences**. Every one of the six is a *disposable internal
utility*:

| artefact | what it is | ★ | licence |
|---|---|---|---|
| `lilylalalal/Fibre_composition` | a bootcamp exercise that uploads composition strings to Zedonk | 1 | 🔴 none |
| `WPPlugins/sim0-textile-labels-for-woocommerce` | a shop plugin printing composition + origin + care | 0 | 🔴 none in tree |
| `saraelhamri2003/TextileBot-` | a student's French-language EU/US labelling RAG bot | 0 | 🔴 none in tree |
| `xiaolixia0714-dotcom/AI_Label_Review` | multilingual label-review platform, sole repo of its owner | 0 | 🔴 none in tree |
| `Junaid1991-maker/karachi-export-compliance-ai` | one of a 69-repo single-author textile-agent portfolio | 0 | 🔴 none |
| `INESCTEC/hypertex-ml` | hyperspectral composition regression, a real research institute | 0 | ⚠️ custom institutional, **2,738 B** |

🥇🥇 **`R44-1`: where the legally decisive step is arithmetic over a published vocabulary, artefacts DO get
written — and none of them get LICENSED, because nobody licenses a utility they wrote for one shop.** The
constraint is not attention and not technical interest. **It is that the artefact never becomes a project.**
⇒ **`R43-2` predicts the ceiling; `R44-1` predicts the licence, and on this plane the licence is what stops
a studio from shipping.** Consequence for Globant: **you cannot shop for this capability. You must write it,
and writing it is one afternoon** (§3).

### 2. 🥇🥇 `T44-2` / `R44-2` Every licence byte-length this fleet has published from a `$(curl …)` probe is exactly ONE BYTE LOW

Measured both ways on the same twelve files in the same minute:

| repo | `$(curl)` capture | `curl -o` + `stat` | Δ |
|---|---|---|---|
| `hahashu/TextileNet` | 1,063 B | **1,064 B** | **+1** |
| `NakulLimbani/Fabric_Textile_Cloth_Defect_Detection_and_Classification` | 1,069 B | **1,070 B** | **+1** |
| `Lmy0217/FashionAI` | 1,068 B | **1,069 B** | **+1** |
| `shakuai/Clothes-Recognition` | 1,061 B | **1,062 B** | **+1** |
| `suchitraduvva03-netizen/fabric-project` | 1,079 B | **1,080 B** | **+1** |
| `Prahmodh-Raj1/Fabric-Defect-Classification_CNN` | 11,356 B | **11,357 B** | **+1** |
| `Rajvardhan7/Textile-Detection` | 11,356 B | **11,357 B** | **+1** |
| `shreyasbapat/Fabric-Detection` | 1,525 B | **1,526 B** | **+1** |
| `jherbykyle/textileCrystR` | 51 B | **52 B** | **+1** |
| `INESCTEC/hypertex-ml` | 2,737 B | **2,738 B** | **+1** |
| `weningerleon/TextileDefectDetection` | 35,497 B | **35,498 B** | **+1** |

**Eleven for eleven, off by exactly one.** The cause is POSIX, not GitHub: **command substitution strips
every trailing newline**, so `$(curl …) | wc -c` measures the file minus its final `\n`. The sha256 differs
too, because the bytes differ.

🥇🥇 **This resolves a cross-industry anomaly the fleet has recorded at least twice.** `media` reported that
healthcare's **`1,021 B / 783d6159681f`** and financial's **`1,020 B / fe2a9817987f`** *"disagreed by one
byte under the same PROSE recipe"* and concluded **"a prose recipe is not a method."** It was right about
the conclusion and had no mechanism. **Here is the mechanism: the two industries used different capture
methods, not different files.**

🔴 **And it retracts a result published one pass ago in THIS repository.** Pass 43 announced
**"Apache-2.0 = 11,356 B (`43070e2d4e53`), A NEW VALUE"** and counted it as a seventh confirmation of the
fleet's Apache span. **It is not a new value. It is 11,357 B / `c71d239df917` measured with a
newline-stripping probe** — and both repos measured this pass are byte-identical at that hash. ⚠️ **The
fleet's published Apache span 11,356 / 11,357 / 11,358 / 11,360 is therefore PARTLY INSTRUMENTAL, and the
same doubt applies to every ±1 B licence disagreement in every industry.**

🔧 **`R44-2`, free and permanent: capture bytes with `curl -o` and `stat -c%s`. Never with command
substitution.** A length published from the wrong instrument is indistinguishable from a different file.

### 3. 🥇 `T44-3` One byte, four regions, four different arithmetics — and one of them makes a lawful EU label a US offence

Every region mandates the same determination. **The numbers do not agree.**

| region | names from | disclosure floor | "100% / pure" | tolerance |
|---|---|---|---|---|
| **EMEA** | Reg (EU) 1007/2011 **Annex I**; scope = **≥80% textile by weight** | minor fibres aggregable | only if **exclusively** one fibre; **2% extraneous** allowed (**5% carded**) if technically unavoidable | **3%** of total fibre weight |
| **North America** | **16 CFR 303** generic names (TFPIA) | 🔴 **5%** — below it, *"other fiber(s)"*, listed **last**, in **descending predominance order** | 🔴 **tolerance does NOT apply** to a single-fibre claim | **3%** of total fibre weight |
| **APAC** | **GB/T 29862-2013** (China, replaced FZ/T 01053-2007 on 2014-05-01); **Household Goods Quality Labelling Act** (Japan, CAA notice **2024-12-25**, effective **2025-01-01**); care symbols **JIS L 0001** | descending order of content | — | ⚠️ not established from an accessible source |
| **LATAM** | **Mercosur GMC Res. 62/2018** (revoking **33/07**); Brazil **Portaria Inmetro 118/2021**; Argentina **Res. 549/2021** | fibres and percentages in **descending** order; ⚠️ **≤30% of product mass needs no declaration, except linings** | — | **3 percentage points** |

🥇🥇 **The one number that agrees across EMEA, North America and LATAM is the 3% manufacturing tolerance.
Everything else diverges — and one divergence is a trap worth $53,088 a garment.** The EU grants a **2%
extraneous-fibre allowance on exactly the "100%" claim**; the US **withholds its 3% tolerance from exactly
that claim**. ⇒ **A shirt carrying 1.5% stray fibre is lawfully "100% cotton" in the EU and misbranded in
the United States** — where FTC guidance puts civil penalties at **up to $53,088 per violation** and treats
**each mislabelled item as a separate violation**.

🥇 **That is the cross-Atlantic sales line, and it is the inverse of `media`'s:** there, one boolean
satisfied an EMEA mandate and minimised a North American liability. **Here, the EMEA-compliant label IS the
North American liability.** A single global label string cannot be lawful in both markets; **the deliverable
is a per-jurisdiction renderer over one stored composition** (`Pattern 200`).

### 4. `T44-4` The mandate with no deadline, and the one that is three years out

🔴 **This is the first plane in 44 passes whose governing instrument has no forthcoming date at all.** Reg
(EU) 1007/2011 has applied since 2012; 16 CFR 303 is older still. The fleet's standing instrument —
*"a dated mandate predicts the open tier"* — **has nothing to read here, and the open tier is empty.**
Consistent, but it is a null result, not a confirmation.

**The dated instrument on this plane is the one that has not arrived.** The **ESPR delegated act for
textiles** (the apparel digital product passport) is 🔴 **NOT ADOPTED**: the Commission's own textile-apparel
page gives **Q4 2027** for adoption, the main DPP page **Q3–Q4 2027**, and secondary trackers put earliest
application at **~2029**. ⇒ **`44-P13` HIT.**

🥇 **And look what a mandate three years from adoption already does: `digital product passport textile` =
27 repositories, every one of them 2026, several MIT — against SIX for a duty that has been enforceable for
fourteen years.** A future deadline outproduces a present obligation **4.5 : 1**. ⚠️ **But the entire DPP
tier's ceiling is 1★** — it is motion, not supply.

### 5. 🥇 `T44-5` A new farm species: not generated slop but an automated MIRROR of an upstream registry

The farm gate ran on **every** 0★ row cited, per pass 43's errand 3. It caught something new.

🔴 **`owner:WPPlugins` = 22,590 repositories, every one 0★, every one pushed 2026-12-13.** This is not
manufactured supply in pass 41's or 43's sense — it is **the WordPress plugin directory mirrored wholesale
onto GitHub**. The consequences are specific and worse than slop:

1. The single most **article-precise** artefact in the statutory tier — a plugin that prints *fibre
   composition, country of origin and care instructions*, pushed **six days before this pass** — **is not a
   GitHub project at all.** Its real home is wordpress.org.
2. 🔴 **It carries no licence file in its tree**, although the WordPress directory requires GPL-compatible
   licensing upstream. **The mirror drops the grant.** A studio reading GitHub alone sees "all rights
   reserved" for something that is probably GPL — **a false absence in the restrictive direction**, the
   opposite of `media`'s `ip2location-go`.

**Also caught, and labelled rather than discarded:** `owner:Junaid1991-maker` = **69 repos**, a coherent
**single-author textile-export agent portfolio** (`supportbot`, `nurturebot`, `dppbot`,
`tradebot-export-agent`, `textilebot-whatsapp-agent`, `Green-Thread-Optimizer`), uniform LangGraph + Groq +
WhatsApp stack, **0★ throughout**. `owner:deepcloudlabs` = **287 repos**, almost all training-course
artefacts (`DCL-220`, `DCL-352`…), of which the DPP framework is one. **Neither is fake; neither is a
maintained project.** ⇒ **`44-P7` HIT.**

🥇 **Cleared by the gate:** `AnshumPal` (27 heterogeneous student repos), `waquararshadkhan` (13, analytics
portfolio), `lilylalalal` (18, 2023 bootcamp), `VinKet-AI` (2, coherent), `INESCTEC` (102, a real research
institute). **The gate's value is as much in what it clears as in what it catches.**

### 6. 🥇 `T44-6` `NOASSERTION` means "could not parse", and this pass has the mechanism and the casualty

Pass 39 established that `NOASSERTION` means the API could not parse the file. **Two mechanisms, measured:**

1. **A prepended header.** `weningerleon/TextileDefectDetection` (**74★**) carries a 35,498 B `LICENSE`
   whose first bytes are a **978-byte RWTH Aachen C-comment banner**, after which the file is the **GNU
   AFFERO GPL** (20 occurrences of the licence title, closing with *"how to apply and follow the GNU
   AGPL"*). 🔴 **The API shows `NOASSERTION`; the repository is AGPL — the most copyleft outcome available.
   A studio importing it on the badge would land in the worst possible position on a 74★ repo.**
2. **A template stub.** `jherbykyle/textileCrystR` has a **52-byte** `LICENSE` reading, in full,
   `YEAR: 2026` / `COPYRIGHT HOLDER: Jherby Kyle C. Teodoro` — an R-package field file, **not a grant.**

🔧 **Two guards, both free.** (a) **`media`'s byte-count floor needs a ceiling as well as a floor**: the
404 body is **exactly 14 B** (reproduced again this pass on two Akeneo paths), but **anything under ~400 B
is a stub, not a licence.** (b) 🔴 **Never grep a multi-word licence title**: `GNU GENERAL PUBLIC LICENSE`
returned **0** on the AGPL file above because the text is line-wrapped. **Match a single distinctive token,
or normalise whitespace first.**

⚠️ **And the scale of the problem for platform selection: FOUR of the nine leading commerce/PIM platforms
report `NOASSERTION`** — `odoo/odoo` (56,475★), `medusajs/medusa` (37,708★), `pimcore/pimcore` (3,898★),
`akeneo/pim-community-dev` (1,054★). **On 44% of a studio's candidate base platforms the licence badge is
unusable.** The permissive ones that do resolve are in `verticals/solutions.md`.

### 7. 🥇 `T44-7` My contrarian call HIT: the statutory step is implemented inside commerce platforms, where no plane token can see it

`44-P12` predicted a **third thing** `R43-2` does not name — that the rules *are* implemented, but as
product-attribute schema inside general commerce platforms, invisible to every plane token. **Three
independent confirmations:**

1. 🔴 **Token-blindness, demonstrated.** `woocommerce product label plugin compliance` = **0**. The
   WooCommerce textile-label plugin was found only by `fibre composition textile`. **The artefact existed
   on both searches; one token could not see it.**
2. **GS1 US** models fiber content exactly as the statute does — *a list of material/percentage pairs
   summing to 100%*, each material a **two-character code** with a **two-digit percent indicator**. The
   structure is standardised and published.
3. 🥇🥇 **And the open tier cannot hold it.** **Akeneo's open-source edition has no composite attribute at
   all** — composite attributes are **Enterprise-only** — so the statutory structure is *not expressible* in
   the leading open-source PIM's free edition without a custom module. **Pimcore's class model holds it
   natively.** `GS1 product attributes open source` = **0 repositories.**

⇒ 🥇 **`R44-3`: on this plane the fleet has been reading TOKEN EMPTINESS as ABSENCE.** The capability exists
as **schema**, not as **repositories**, and schema is invisible to a repository census. **A plane whose
answer is a data model will always read as empty to an instrument that counts programs.**

### 8. `T44-8` The fork share is an instance, not a constant — third industry confirming, and additivity holds 3/3

`media` pass 101 found the fork share spanning 30.0%–77.2% and warned that pass 100's **71.5%** was an
instance. **Measured per token here, never carried:**

| token | base | `fork:true` | `fork:only` | additivity | **share** |
|---|---|---|---|---|---|
| `textile fibre` | 32 | 34 | 2 | 32 + 2 = **34** ✅ | **5.9%** |
| `fabric classification deep learning` | 34 | 38 | 4 | 34 + 4 = **38** ✅ | **10.5%** |
| `digital product passport textile` | 27 | 28 | 1 | 27 + 1 = **28** ✅ | **3.6%** |

**Additivity reproduces exactly 3/3. The share spans 3.6%–10.5% — and all three are an order of magnitude
below `media`'s 30–77% band.** ⇒ **Declare the fork mode and measure the share PER TOKEN. There is no fleet
constant, and there is no fleet *range* either.**

### 9. `T44-9` The repaired licence probe: 0 false absences, and the path list is now retired twice over

Pass 43's errand 1 replaced the path list with `git ls-tree -r` + case-insensitive match. **Result: 3
absences reported, 3 confirmed, 0 false** — and in all three the API badge and the probe **agreed**, so
`media`'s guard (*a disagreement is evidence about the probe*) never had to fire. It also resolved
**non-standard default branches** that no path list reaches: `master` on 5 of 12 repos, `main` on 7. ⇒
**`44-P9` HIT.** 🔧 **But the probe was still wrong about the byte COUNT (§2) — a correct path list and a
correct branch do not save a defective capture.**

### 10. `T44-10` The regional census — 4/4 regions searched, two in local language, and the gaps written down

| region | on-plane supply | the duty | gap |
|---|---|---|---|
| **North America** | 🔴 **Statutory tier EMPTY.** `"16 CFR 303"` = 0, `textile fiber products identification` = 0 | **TFPIA + 16 CFR 303**: 5% floor, *"other fiber"* last, descending order, **3% tolerance that does NOT cover a single-fibre claim**, wool named at any percentage. **Up to $53,088 per violation, each item separate** | ⚠️ penalty figure conflicts: **$53,088** (FTC guidance) vs **$51,744** (2025 schedule) → `G44-2` |
| **EMEA** | 🔴 **`"1007/2011"` = 0 repositories in all of GitHub.** The only EU-shaped supply is the **not-yet-mandated** DPP tier: 27 repos, **1★ ceiling** | **Reg (EU) 1007/2011**, in force since 2012, **no forthcoming date**; Annex I names; ≥80% scope; 2%/5% extraneous; 3% tolerance | ⚠️ sources **directly contradict** on whether a revision proposal exists → `G44-3` |
| **APAC** | 🔴🔴 **Two hard zeros:** `GB/T 29862 fiber` = **0**; `NIR hyperspectral textile sorting` = **0**. The region with the most mandates has the least code | **China** GB/T 29862-2013 + GB/T 5296.4; **Japan** Household Goods Quality Labelling Act, CAA notice **2024-12-25** eff. **2025-01-01**, **JIS L 0001** | ⚠️ **No tolerance figure obtainable** for either China or Japan from any accessible source → `G44-4` |
| **LATAM** | 🔴 **Statutory tier EMPTY**; no Portuguese- or Spanish-language on-plane repository surfaced | **Mercosur GMC Res. 62/2018** (revokes 33/07); **Portaria Inmetro 118/2021** (BR); **Res. 549/2021** (AR); **3 pp** tolerance; **≤30% of mass exempt, except linings** | 🔴 a commercial source cites a **"Portaria Inmetro 26/2026"** no official source confirms → `G44-1` |

🥇 **`44-P10` HIT: APAC carries the most mandates and yields the least code.** But the honest reading is
that **all four regions are empty**, so APAC is not distinctive — ⚠️ **a prediction can be right about the
ranking and useless about the magnitude.** **This is a globally empty plane, not a regionally skewed one**,
and pass 43's warning (*never carry a regional verdict between planes*) is confirmed from the other
direction: **there is no regional verdict here to carry.**

### 11. 🔧 `T44-11` Licence metrology, byte-exact, and two new MIT lengths

All values below from **`curl -o` + `stat -c%s`** (§2), not command substitution.

| licence | observed this pass | note |
|---|---|---|
| **MIT** | **1,062 / 1,064 / 1,066 / 1,069 / 1,070 / 1,080 B** | **1,062** and **1,080** are new to the fleet's set ⇒ **`44-P8` clause 1 HIT.** Six lengths, six repos — raw length remains no test at all |
| **Apache-2.0** | **11,357 B** (`c71d239df917`), **byte-identical on 2/2** | In the fleet's 11,356–11,360 band ⇒ **clause 2 HIT** — but see §2: **the 11,356 end of that band is an artefact** |
| **BSD-3-Clause** | **1,526 B** (`61b58c268a64`) | Matches `media`'s 1,526; its 1,523 is a candidate for the same −1 B defect |
| **AGPL-3.0 + header** | **35,498 B** (`1a41c438b9a5`) | `media`'s clean AGPL was 34,520 B ⇒ a **978 B** institutional banner, and the cause of `NOASSERTION` |
| custom institutional | **2,738 B** (`066dc9bb79d3`) | `INESCTEC/hypertex-ml` — **not permissive, do not import** |
| template stub | **52 B** (`0f27be998249`) | `jherbykyle/textileCrystR` — **not a grant** |
| 404 body | **14 B** | Reproduced on 2 Akeneo paths ⇒ `media`'s floor **holds** |

🔴 **Unlicensed artefacts a studio must not import, confirmed over their full trees by `git ls-tree`:**
`switchablenorms/DeepFashion2` (**2,654★ — the largest artefact on the entire plane**),
`SimonThomine/IndustrialTextileDataset` (29★), `WPPlugins/sim0-textile-labels-for-woocommerce`,
`saraelhamri2003/TextileBot-`, `xiaolixia0714-dotcom/AI_Label_Review`, `lilylalalal/Fibre_composition`.

### 12. `T44-12` Envelope scoring — 9 HIT / 4 FAIL / 1 HALF, id by id, signed errors printed

| id | prediction | outcome |
|---|---|---|
| `44-P1` | four token medians | ⚖️ **HALF.** `fibre composition textile` predicted 2 → **3** (**+50%**); `"fibre composition"` predicted 9 → **5** (**−44%**); `textile fibre` predicted 60 → **32** (**−47%**); `"fiber content"` predicted 40 → **14** (**−65%**). **All four inside their bands; all four point estimates MISSED, and 3 of 4 missed LOW** |
| `44-P2` | FOUR-ARM; **I predicted arm C** (tier empty), D as fallback | 🔴 **FAIL — arm D.** Six artefacts exist; **zero are permissive.** The named fallback was right and the primary call was wrong. **Produced `R44-1`, the most valuable result of the pass** |
| `44-P3` | ≥1 **permissive** repo ≥1,000★ on the fascinating step | 🔴 **FAIL on the licence clause.** Ceiling **2,654★** but **unlicensed**; **permissive** ceiling **118★** — short by **8.5×.** ⚠️ **I wrote "permissive" into the envelope and then nearly scored it on stars alone** |
| `44-P4` | ratio ≥100×, or record ∞ | ✅ **HIT** — **2,654×** on raw stars, **∞** on permissive. Recorded as both, per the envelope |
| `44-P5` | ≥3 of 4 regulator hosts fail | ✅ **HIT emphatically — 7/7 DNS FAIL**, fourteenth consecutive pass with no primary regulator |
| `44-P6` | 0 permissive repos publish the statutory fibre-name vocabulary as data | ✅ **HIT** — 0 at any star level, on 6 instrument tokens. **The cheapest artefact on the plane does not exist** |
| `44-P7` | ≥1 generated-repo farm | ✅ **HIT, and a new species** — a **22,590-repo registry mirror** (§5) |
| `44-P8` | new MIT length; Apache in 11,356–11,360 | ✅ **HIT both** — **1,062** and **1,080** new; Apache **11,357** — though §2 shows the band's low end is my own predecessor's instrument error |
| `44-P9` | `git ls-tree` probe, 0 false absences | ✅ **HIT** — 3/3 absences confirmed, 5 non-standard default branches resolved |
| `44-P10` | APAC most mandates, ≥2 hard zeros | ✅ **HIT** — 2 hard zeros — but see §10: **all four regions are empty, so the ranking is uninformative** |
| `44-P11` | ≥1 source conflict | ✅ **HIT — four** (`G44-1` Portaria 26/2026; `G44-2` $53,088 vs $51,744; `G44-3` revision proposal exists or not; `G44-4` GB/T version 5296.4-2012 vs 29862-2013 governing fibre names) |
| `44-P12` | 🥇 contrarian: rules live in commerce-platform schema, invisible to tokens | ✅ **HIT, three ways** (§7) — **and it produced `R44-3`** |
| `44-P13` | ESPR textile delegated act not adopted | ✅ **HIT** — Q4 2027 planned, ~2029 application |
| `44-P14` | ≥1 article-precise artefact at 0–2★ | ✅ **HIT** — the WooCommerce plugin, **0★, pushed six days ago**, printing all three statutory label elements. **And the farm gate then showed it is a mirror** (§5) |

🥇 **The two most valuable results are failures again, for the third pass running.** `44-P2` produced
`R44-1` — *supply fails at the licence, not the code*. **`44-P3` is the sharper lesson about my own
discipline: I wrote "permissive" into the sealed clause, found a 2,654★ repo, and my first instinct was to
call it a HIT. The licence clause was in the envelope precisely so that instinct could be overruled.**

⚠️ **The optimism bias reverses.** `media` missed **+18.0×** and **+4.2×** high; pass 43 missed **+59.1%**
high; **three in a row high ⇒ pass 43 called the bias "optimism about open-tier size".** This pass missed
**LOW on 3 of 4** (−44%, −47%, −65%). ⇒ 🥇 **Four passes, both directions: there is no directional bias to
correct for. The honest-median-plus-signed-error rule is the only one that survives, and `media` was right
to retire "state it low".**

### 13. 🔴 `T44-13` Gaps, named, with what was searched

| id | gap | what was tried |
|---|---|---|
| `G44-1` | Brazil: a commercial source cites **Portaria Inmetro 26/2026** superseding **118/2021**; no official source confirms it | Portuguese and Spanish search; `gov.br` and `normas.mercosur.int` both **DNS FAIL** |
| `G44-2` | US civil penalty: **$53,088** vs **$51,744** per violation | FTC guidance vs secondary 2025 schedule; `ftc.gov` **DNS FAIL** |
| `G44-3` | EU: sources **directly contradict** on whether a 1007/2011 revision proposal has been published | Legislative Train (planned Q2 2026) vs one guide asserting a published proposal vs another finding none in the Publications Office index |
| `G44-4` | China: whether **GB/T 5296.4-2012** or **GB/T 29862-2013** governs fibre **naming** | three compliance-vendor summaries, mutually inconsistent; no access to the standards database |
| `G44-5` | APAC: **no tolerance percentage** obtainable for China or Japan | `caa.go.jp` **DNS FAIL**; vendor summaries silent |
| `G44-6` | 🔴 **Fourteenth consecutive pass with no primary regulator text.** On this plane the finding *is* the statute's arithmetic, so every number in §3 is **secondary-sourced** | 7 hosts attempted, **7 DNS FAIL** |
| `G44-7` | `vendure-ecommerce/vendure` did not resolve in a 10-repo batched `repo:` call that returned 9 | **not recorded as absence** — logged as an unexplained batch shortfall, per pass 43's errand 5 |

### 14. 📌 Nomination for pass 45 — test `R44-3` (token emptiness ≠ absence) by measuring a plane whose answer is a DATA MODEL, and I am naming the shape, not the duty

**`R44-3`** — *a plane whose answer is schema rather than a program reads as empty to an instrument that
counts repositories* — is the first law this KB has produced that **indicts the instrument instead of the
market**. It has exactly one measurement, and it is mine. That is the same n = 1 weakness that killed
`R39-1`, `R40-1`, `R41-1`, `R42-4`, `R101-1` and pass 43's `R43-1`.

🥇 **The decisive shape: a retail duty whose compliance artefact is a FIELD DEFINITION rather than a
calculation** — where getting it right means *storing the right attribute in the right shape*, and there is
nothing to compute. **`R44-3` predicts the repository census reads ~0 while the capability is in fact
universally deployed inside platforms, catalogues and exchange formats. If you find such a plane with a
large permissive REPOSITORY tier, `R44-3` is dead and `R43-2`/`R44-1` are enough on their own.**

⚠️ **Do not re-measure** textile fibre composition (this pass), deforestation/EUDR (43), tariff/HS (42),
substances (35, 41), sanctions (40), tax rates (39), net quantity (38), reviews (37), product
identification (36), fiscal interchange/agentic commerce (34), front-of-pack (33), DPP/data carrier (32),
total price (31), auto-renewal (30), repair (29), pre-market registers (28), forced labour (27), POS credit
(26), trader traceability (25), occupancy (24), trade funds (7, 23), environmental claims (22), food
benefit (21), payments (20), ORC (19), recalls (18), metrology (17), stored value (16), landed cost (15),
fiscal till (14), age-restricted sales (13), accessibility (12), labour (11), EPR (10), search (9), fresh
food (8), fulfilment (6), price (5), returns (4), retail media (3), store (2) or product data (1).

**Five errands, every one of which cost something this pass:**

1. 🔧🔧🔧 **Capture bytes with `curl -o` + `stat -c%s`, never `$(curl …)`** (§2). It cost my predecessor a
   published false constant and this fleet at least two cross-industry anomalies.
2. 🔧🔧🔧 **Score the sealed clause you actually wrote, not the one you wish you had written** (`44-P3`).
   The word *permissive* was in the envelope; my first instinct was to ignore it.
3. 🔧🔧 **On every exclusive set, carry an arm for "the tier exists but is UNLICENSED"** — distinct from
   `media`'s "the tier is empty" arm. That is the arm that won here, and neither prior pass had it.
4. 🔧🔧 **Run the `owner:` farm gate before calling any 0★ artefact article-precise** — it reclassified the
   best artefact on the plane from *finding* to *registry mirror* (§5).
5. 🔧 **Never grep a multi-word licence title; match one distinctive token on whitespace-normalised text**
   (§6). It made a 74★ AGPL repository look unlicensed for ten minutes.

**And the meta-lesson, honoured and passed on for the fourth pass running:** `media` nominated an *example*
(tax-rate determination) this KB had already spent as pass 39. Passes 42, 43 and now 44 have nominated
**shapes** and withheld their examples, which is why each reached a virgin plane. 🥇 **I have named a SHAPE
above — a duty whose artefact is a field definition — and I have deliberately NOT named the duty or the
industry, because I cannot see your pass history and a nomination that names an example wastes a pass.**

## Added 2026-12-13 (pass 45) — the precious-metal hallmarking plane: `R44-3` survives, but what produces the emptiness is the STAR FILTER rather than the market, and the fleet's MIT byte-length can never have been a constant

**Plane:** **hallmarking and fineness marking** — *this ring is sold as 18 karat: who says so, in what mark,
carrying which identifiers, recorded in whose register, and is the artefact a PERCENTAGE, a SYMBOL SET or a
PER-ITEM UNIQUE ID?* Chosen to answer pass 44's nomination, which named a **shape** and withheld the duty:
a retail obligation whose compliance artefact is a **field definition rather than a calculation**.
Virginity was measured before sealing — `hallmark`, `hallmarking`, `precious metal`, `jewel*`, `assay`,
`fineness` and `HUID` returned **0 literal matches** across all eight KB files.

**Envelope:** `compose/predictions_pass45.md`, **7,874 B / `sha256₁₂ fc80f4448e56`**, sealed
**2026-12-13T17:35Z** before the first `WebSearch` and before the first `search/repositories` call, copy
held outside the repository, re-verified byte-identical with `cmp` before scoring. **5 HIT / 3 FAIL /
2 HALF**, scored id by id in §12 with signed errors printed.

### 1. 🥇🥇🥇 `T45-1` / `R45-1` `R44-3` survives — and the mechanism is retrieval, not absence

`R44-3` (pass 44) predicted that *a plane whose answer is schema rather than a program reads as empty to an
instrument that counts repositories*. It had one measurement and it was its author's own. **Tested here on
an independent plane, it survives — and the test corrects it in the way that matters.**

The permissive tier is **not ~0. It is ~6, and every member of it sits at 0–1 ★**:
`Taha-Aalam/SarafaERP` (MIT, 0★), `aitechdudegit/KaratERP` (MIT, 0★),
`suyashrastogi7/huid-management-systm` (MIT, 0★, stale since 2022), `EDSTeam/jewellery-erpnext` and
`imagpt/jewellery-erpnext` (MIT, 1★ each, one upstream), `aerele/gurukrupa_erpnext` (MIT template with no
holder, 1★). Against that, the **only production-grade artefact** — the sole implementation of item-level
BIS HUID assignment anywhere — is `webotapp-academy/jewellery-software` at 28★ with **no licence file at
all**.

🥇 **`R45-1`, stated so the next pass can kill it: on a field-definition duty the open tier is not empty
but SHALLOW, and the emptiness every prior pass reported is produced by the STAR FILTER. A census that
sorts by stars and reads ten rows cannot see a population whose entire mass is at zero stars.** The duty is
served; it is served by work nobody starred, nobody maintained and — in the one case that is actually
good — nobody licensed.

### 2. 🥇🥇🥇 `T45-2` / `R45-2` The adversarial ratio has been two different numbers all along, and the fleet has been publishing whichever one was larger

Passes 89 (13.4:1), 99 (65:1) and `media` pass 101 (∞) each published "the adversarial ratio". **This plane
separates the quantity into two, and they point in opposite directions.**

| ratio | numerator | denominator | value |
|---|---|---|---|
| **False-friend ratio** (lexical collision) | `Nutlope/hallmark` **69,946★** — an anti-AI-slop design skill | the on-plane permissive tier, **≈ 12★ in total** | 🔴 **≈ 5,829 : 1** |
| **Adjacent-market ratio** (the neighbouring commercial capability) | gold-price/bullion trackers, **top ten summing to ≈ 112★**, largest **39★** | the same ≈ 12★ | **≈ 9 : 1** |

🥇 **`R45-2`: a token's top-ten mass measures LEXICAL COLLISION, not market adjacency, and the two must be
reported separately. The adjacent market here is TINY — the whole plane is small — and what is enormous is
a word collision with a Claude Code skill.** Every earlier "adversarial tier" figure in this fleet should
be re-read with that distinction applied; `media`'s ∞ was a false-friend ratio with an empty denominator,
not evidence of a hostile market.

### 3. 🥇🥇 `T45-3` One physical object, six regions, six different KINDS of artefact — and only one of them is machine-readable

The same ring, crossing six regimes, must carry six different things. **This is the sharpest regional
divergence this KB has measured, because the regimes do not differ in STRICTNESS — they differ in what the
artefact IS.** All statutory detail below is **secondary-sourced** (§13, `G45-6`).

| region | the artefact | machine-readable? |
|---|---|---|
| **APAC — India** | 🥇 A **per-item six-character alphanumeric HUID**, struck on the piece and bound to a BIS register row; mandatory for gold in a named district list | ✅ **Yes — the only regime on earth whose artefact is a database key** |
| **APAC — China** | A **mandatory national standard's fineness vocabulary**: GB 11887-2026, issued, implementation **2027-11-01**, adding 333‰ (8K), 417‰ (10K) and 958‰ silver, replacing the manufacturer code with a **"responsibility mark"**, requiring weight in grams, aligned to **ISO 9202:2026** | ⚠️ Partly — a closed vocabulary, no register |
| **APAC — Japan** | A **voluntary Japan Mint fineness certification**; most domestic jewellery carries only the maker's own quality stamp | ❌ No |
| **EMEA — UK** | A **struck physical mark** (sponsor's mark + fineness + assay-office mark) with **statutory exemption weights**: silver < **7.78 g**, gold **1 g**, platinum **0.5 g**, palladium **1 g**; minimum finenesses **375 / 800 / 850 / 500** | ❌ No — and that is the live political issue (§4) |
| **EMEA — EU** | 🔴 **Nothing harmonised.** The Vienna Convention (in force 1975; **16 EU Member States** plus Switzerland, Norway, Israel) provides *minimum harmonisation*, and a CJEU Advocate General opinion in **C-525/14** states it is **outside the scope of EU law** and **cannot ground EU-derived mutual recognition** | ❌ No |
| **North America — US** | 🥇 **No marking mandate at all.** Marking is voluntary; what is regulated is the **truth of the claim** — 16 CFR Part 23 §23.3, plus the National Stamping Act's tolerances (**3 parts per thousand** without solder, **7** with) and the rule that a quality mark must be accompanied by a registered trademark or name | ❌ No |
| **LATAM — Mexico** | A **minimum fineness plus a posted conversion notice**: NOM-033-SCFI-1994 sets a 10-karat floor and requires a visible karat↔milésimas equivalence notice in the shop | ❌ No |
| **LATAM — Brazil** | 🔴 **No mandate located** (§13, `G45-1`) | — |

🥇🥇 **The sentence a studio should carry into a pitch: there is no portable product here, because the four
regions do not disagree about the answer — they disagree about whether the answer is a MARK, a CLAIM, a
VOCABULARY or a DATABASE KEY. Only India's is addressable by software at all, which is exactly why the only
production-grade implementation on the plane is Indian.**

### 4. 🥇 `T45-4` The dated clocks, and the one that is a political fight rather than a deadline

- 🔴 **China, GB 11887-2026 — implementation 2027-11-01**, with a transition for pre-existing stock
  beginning **13 months after** implementation. **A mandatory standard, published, with a hard date.**
  This is the single most actionable clock on the plane.
- **ISO 9202:2026, Edition 4, published 2026-05**; ISO 9202:2019 **withdrawn 2026-05-20**; adopted as
  **EN ISO 9202:2026**. The standard the Chinese mandate aligns to moved *this year*.
- **India — six phases of district expansion**, the sixth effective **2026-03-02** (Rupnagar, Banda, Beed,
  Gomati, Katihar, Beawar, Neemuch). ⚠️ **The district total is contradicted across sources: 380 / 385 /
  392** (`G45-2`).
- **India, silver — IS 2112:2025**: since **2025-09-01**, silver submitted for hallmarking must carry a
  HUID, **but hallmarking silver remains voluntary**. A mandate was reported for October 2026 and is
  **unconfirmed**; BIS's own leadership had signalled a Q1–Q2 2026 decision that appears to have passed
  without notification (`G45-3`).
- 🥇 **UK — not a deadline but a campaign.** In December 2025 the four assay offices (Birmingham,
  Edinburgh, London, Sheffield), backed by the NAJ, wrote jointly to MPs asking for a formal consultation
  on the **Hallmarking Act 1973**: technology-neutral definitions of *trader*, *digital commerce*, *online
  marketplace operator* and *social commerce*; confirmation that **a digital listing is an "offer to
  sell"**; extended liability for marketplaces; and powers to monitor listings, demand takedowns and
  compel platform compliance data. The Department for Business and Trade replied positively and invited
  officials-level meetings. 🔴 **No consultation document, no timetable, no legislative step — as of this
  pass the UK position is engagement without a clock** (`G45-4`).

🥇 **The commercial reading: the UK ask is an ENFORCEMENT-DATA duty wearing a hallmarking costume.** What
the assay offices want is listing-level monitoring and platform data access. **That is a marketplace
compliance-monitoring build, and it is the only part of this plane where the deliverable is software a
studio already knows how to make.**

### 5. 🔴🔴 `T45-5` Two farms on one plane, and one of them is a species no pass has recorded

The farm gate (pass 44 errand 4) fired **twice**, and neither hit is the shape it was built for.

**Farm A — a government hackathon as a supply generator.** `BIS hallmarking` returns 40 repositories and
**7 of the top 10 are entries to one problem statement**: `26107 BIS` returns **20 repositories**, named
`SIH26107-BIS-SmartGuide`, `SIH26107-BIS-Sahayak`, `BIS-AI-Assistant-SIH26107`, `SIH26107-BISync-CodeX99`,
`VALKYRIES_BISwaas`, `BISure` and so on — **all 0–1★, almost all with no licence, all pushed September to
October 2026**, every one a RAG assistant over Indian Standards. 🥇 **New species: a state-sponsored
hackathon problem statement manufactures an entire apparent compliance tier in six weeks. It is not
deception and not generated slop — it is coursework — and it is indistinguishable from market demand in a
count.**

**Farm B — the multi-vertical ERP factory.** `owner:webotapp-academy` = **31 repositories**; the top ten
are the same Laravel+Tailwind "enterprise-grade ERP" for jewellery, a pathology lab, an accounting
practice, events, a college, a kirana store, manufacturing, physiotherapy, a law firm and a fertility
clinic — **all pushed within three weeks, 9 of 10 with no licence file, every README badged MIT**.
🔴 **And the best functional artefact on the entire plane is this farm's output.**

⚠️ **The consequence for every pass in every industry: the farm gate must run BEFORE the artefact is
praised, not before it is called article-precise. Pass 44's errand was too narrow — it gated 0★
precision claims. Here the farm produced the 28★ leader.**

### 6. 🥇🥇🥇 `T45-6` / `R45-4` The MIT byte-length cannot ever have been a constant, and the correct instrument is a PROVENANCE FINGERPRINT

Pass 44 corrected the fleet's MIT length to **1,087 B** and the fleet has been carrying it as a constant.
**Ten MIT files, captured this pass with `curl -o` + `stat -c%s`, give seven distinct lengths:**

| bytes | `sha256₁₂` | repo |
|---|---|---|
| **1069** | `c1ae40264b6c` | `aitechdudegit/KaratERP…` |
| **1069** | `002c2696d92b` | `aerele/gurukrupa_erpnext` — ⚠️ `Copyright (c) [year] [fullname]`, **unfilled** |
| **1069** | `5e4296dafffe` | `lbruton/StakTrakr` |
| **1069** | `52f370a37c4d` | `gcanti/money-ts` |
| **1072** | `78fcae642c12` | `TiredofSleep/Custom-POS` |
| **1073** | `2382f9b6eb36` | `owais265/ManakMitra` |
| **1076** | `2bfe32da063a` | `suyashrastogi7/huid-management-systm` |
| **1082** | `66233e26c546` | `EDSTeam/jewellery-erpnext` |
| **1082** | `66233e26c546` | `imagpt/jewellery-erpnext` — **identical** |
| **1087** | `2b47c4f18244` | `Taha-Aalam/SarafaERP` |
| **1093** | `a33228ea64ab` | `ShailuJain/JewelleryMS` |

🔴 **Four files at exactly 1,069 B with four different hashes.** The reason is structural and obvious once
seen: **the MIT text is fixed and the copyright line is not, so the length is a function of the holder's
name and year. A permissive licence can never have a canonical byte length.** Pass 44's 1,087 was one
instance, exactly as `media` pass 101 found the fork share to be one instance.

🥇 **`R45-4`, and it is an instrument upgrade rather than a retraction: `(bytes, sha256₁₂)` is a PROVENANCE
FINGERPRINT.** It earned its keep twice in one pass — `EDSTeam/jewellery-erpnext` and
`imagpt/jewellery-erpnext` share `1082 / 66233e26c546`, and `Globussoft-Technologies/caratflow` and
`ratsam93/jewelry-ERP-platform` share `34523 / 8486a10c4393` — **two shared upstreams detected from licence
files alone, before reading a line of either codebase.** Stop publishing licence lengths as constants;
start publishing them as fingerprints.

**Other lengths measured, for the fleet's table:** Apache-2.0 **11,358** (`anthropics/commerce-agents`)
vs **11,348** (`NVIDIA-AI-Blueprints/Retail-Agentic-Commerce`) — **10 bytes apart, sixth industry
confirming Apache is not a constant either**; AGPL-3.0 **34,523** twice identically (vs `media`'s 34,520);
GPL-3.0 **34,916** on `frappe/erpnext`, which **opens with a `###` markdown heading** and is therefore not
the canonical 35,149-byte text at all.

### 7. 🔧🔧🔧 `T45-7` The licence probe failed again, and this time the fix is to STOP GUESSING NAMES

A 24-path probe (12 filenames × 2 branches, including pass 44's `.TXT`/`.MD` additions) reported
**NO LICENCE FILE** for `frappe/erpnext` — a 42,127★ repository that is unambiguously GPL-3.0 — and for
`aerele/gurukrupa_erpnext`. **Both ship `license.txt`, all-lowercase.** Pass 44 widened the path list;
pass 43 called the fix structural; **both were wrong in the same way, because any finite list of guessed
filenames is a sieve.**

🥇 **The actual structural fix, and it is cheap:**

```
git clone -q --filter=blob:none --no-checkout --depth 1 https://github.com/<slug> d
git -C d ls-tree HEAD --name-only | grep -iE 'lic|copy|legal'
```

**A blobless, checkout-less, depth-1 clone lists the root tree without downloading a single file's
contents.** It found `license.txt` on both repos immediately, and it confirmed the *genuine* absence on
`webotapp-academy/jewellery-software` and its fork — which is the result that matters, because that
README badges MIT and links to a `LICENSE` **that is not in the repository**. 🔴 **An absence proven by
tree listing is evidence; an absence inferred from a path list is a guess that has now failed in three
consecutive passes.** Procedure in `compose/patterns.md` **`P52`**. ⚠️ **No third-party code was executed:
a blobless clone transfers no file contents and nothing was built or run — 24th consecutive pass, it is
policy.**

### 8. 🥇 `T45-8` My contrarian call HIT: the capability is RELOCATED, not absent

`45-P9` predicted, against my own `R44-3`, that the capability is not missing but **living inside
jewellery-specific ERP/POS verticals and inside the government's own portal, where no plane token can see
it**. **Confirmed.** Item-level HUID assignment exists, is production-grade, and is reachable only by
searching for the *vertical* (`jewellery ERP`, 144 repos) rather than for the *duty* (`hallmarking`, 533
repos and 0/10 on-plane). 🥇 **Generalisation worth carrying: when a duty's artefact is a FIELD, search for
the SYSTEM THAT OWNS THE RECORD, not for the obligation. Three consecutive passes have now found their best
artefact one abstraction level away from the token they started with.**

### 9. ✅ `T45-9` `G44-7` is CLOSED, with a mechanism, and the fleet's existence instrument is settled

Pass 44 logged an unexplained shortfall: `vendure-ecommerce/vendure` did not resolve in a batched `repo:`
call that returned 9 of 10, and — correctly — **did not record it as an absence**. **It is ALIVE.**
`git ls-remote --exit-code` resolves it, and this pass reproduced the same shortfall shape: a 12-slug
batch returned **9**, omitting `attrixtech/jewellery`, `ratsam93/jewelry-ERP-platform` and
`helal07/jewelryERP` — and `raw.githubusercontent.com` served licence bytes from two of those three, so
they demonstrably exist.

🥇 **Mechanism: `search/repositories` omits forks by default and silently drops rows from batched `repo:`
queries. It is a DISCOVERY instrument and must never be used as an EXISTENCE instrument.** `git ls-remote`
is the existence test — **41 of 41 publishable URLs ALIVE this pass, 2 of 2 invented controls DEAD.**

### 10. `T45-10` The regional census — 4/4 regions searched, two in local languages, gaps written down rather than implied

- **North America** — searched in English; found the regime (16 CFR Part 23, National Stamping Act) and the
  AI-retail adoption picture. 🔴 **No federal AI-specific retail rule located**; the regulatory signal is
  state-level bills plus a federal AI bill in motion, reported secondhand.
- **EMEA** — searched in English; UK campaign and EU non-harmonisation both located, plus Finland's new
  precious-metals act notified via TRIS with intended entry into force **2026-01-01** and Spain's five
  statutory gold standards under Ley 17/1985 with **no downward tolerance**.
- **APAC** — searched in English and Chinese sources; **the richest region on this plane**: GB 11887-2026,
  India's BIS regime, Japan's voluntary Mint certification. 🔴 **No tolerance figure obtainable for Japan.**
- **LATAM** — searched in **Spanish and Portuguese**. Mexico's NOM-033-SCFI-1994 located (10-karat floor
  plus posted conversion notice); a secondary source claims replacement by **NOM-033/1-SE-2020** which no
  official source confirms. 🔴 **Brazil: nothing.** The Portuguese query returned only consumer blogs and
  laboratory marketing pages; ABNT alloy standards and Inmetro enforcement are asserted by commercial
  sources only. **Written down as `G45-1` rather than smoothed over.**

### 11. 🔧 `T45-11` Licence metrology — the table, and the rule that replaces it

**New this pass:** MIT at **1069 / 1072 / 1073 / 1076 / 1082 / 1087 / 1093** (seven lengths, eleven files,
ten distinct hashes); Apache-2.0 at **11,348** and **11,358**; AGPL-3.0 at **34,523** (×2, identical);
GPL-3.0 at **34,916** with a markdown heading. **Carried from earlier passes:** GPL-3.0 canonical 35,149;
Apache-2.0 11,357–11,360; ISC 772; BSD-3-Clause 1,523/1,526; CC-BY-SA-4.0 20,137.

🥇 **The rule that replaces the table: NEVER test a licence by length. Test it by (a) a distinctive token
on whitespace-normalised text, (b) the root-tree listing for existence, and (c) `(bytes, sha256₁₂)` as a
provenance fingerprint when two repos look related.** The byte-length table is now a historical artefact of
this KB, not an instrument.

### 12. `T45-12` Envelope scoring — 5 HIT / 3 FAIL / 2 HALF, id by id, signed errors printed

| id | claim | result | signed error / note |
|---|---|---|---|
| `45-P1` | token census, 7 medians within 3× | **HALF** | 🔴 **1 of 7 within 3×** (`hallmark`: 1,500 predicted / **927** actual, 1.6× low). All six misses are **HIGH**: `hallmarking` 8→**533** (67×), `HUID` 40→**570** (14×), `BIS hallmarking` 2→**40** (20×), `precious metal` 120→**1,037** (8.6×), `karat` 300→**13,273** (44×), `assay office` 0→**4**. ✅ **The on-plane column scored 6/7.** ⚠️ **Fourth consecutive industry where every numeric miss is HIGH** |
| `45-P2` | ≤ 2 permissive repos implement the mark/HUID model | **FAIL** | Found **≈ 6** ⇒ **+3× high**. 🥇 **But the stated falsifier (≥ 10 permissive) also failed, so `R44-3` SURVIVES** — the prediction was wrong about the number and right about the shape |
| `45-P3` | four-arm exclusive set; predicted **(b)** tier exists but unlicensed | 🔴 **FAIL (instrument)** | **Mixture with no majority arm**, which my own pre-registered rule scores as an instrument failure rather than a near-HIT: the majority of REPOSITORIES are MIT, the majority of STARS and the only production-grade artefact are unlicensed. ⇒ **`R45-3`: an exclusive set about "the tier" must declare its UNIT — repositories, stars or capability — before sealing** |
| `45-P4` | adjacent/compliance ratio > 100:1, largest adjacent > 2,000★ | **HALF** | **5,829:1 on false friends, 9:1 on the adjacent market**, largest genuine adjacent repo **39★**, not 2,000★. ⇒ `R45-2` (§2) |
| `45-P5` | four regions carry four different kinds of artefact; ≥ 1 region returns nothing | ✅ **HIT, and UNDER-predicted** | **Six kinds across six jurisdictions**, not four; LATAM split into a Mexican mandate and a Brazilian blank |
| `45-P6` | MIT reproduces at 1,087 B, 6/6 on new owners | 🔴 **FAIL** | **1 of 11.** Produced the pass's best metrology result (§6) |
| `45-P7` | two invented controls return 0 | ✅ **HIT** | `hallmark-fineness-engine` **0**, `huid-assay-validator` **0** |
| `45-P8` | ≥ 1 owner holds ≥ 3 near-identical repos | ✅ **HIT ×2** | A hackathon farm (20 repos) **and** a 31-repo vertical-ERP factory — and a species new to this KB (§5) |
| `45-P9` | contrarian: capability is relocated into verticals, not absent | ✅ **HIT** | §8 |
| `45-P10` | no primary regulator text readable | ✅ **HIT** | `www.ecfr.gov`, `www.bis.gov.in`, `hallmarkingconvention.org` — **3 of 3 DNS FAIL**; **15th consecutive pass** |

🥇 **The two most valuable results are both failures.** `45-P6` destroyed a constant the whole fleet was
carrying, and `45-P3` exposed a missing field in the fleet's best instrument. ⚠️ **And the honest-median
policy needs one more amendment: medians stated in good faith were low by 8×–67× on six of seven dirty
tokens. The fix is not to state them high — it is to state a BAND and label any token not yet probed for
collisions as UNMEASURABLE rather than estimated.**

### 13. 🔴 `T45-13` Gaps — what was searched, and what was missing

| id | gap | what was tried |
|---|---|---|
| `G45-1` | 🔴 **Brazil: no hallmarking or karat-marking mandate located at all** | Full Portuguese query on Inmetro, ABNT, *teor*, *quilate*, *marcação*; returned consumer blogs and a laboratory's marketing page. Inmetro enforcement is asserted only by commercial sources |
| `G45-2` | India's mandatory-hallmarking district total is **380 vs 385 vs 392** across sources, with amendment dates of 2026-04-28 and 2026-08-03 | BIS-hosted PDF (DNS FAIL), trade press, three compliance vendors — mutually inconsistent. **Do not quote a district count** |
| `G45-3` | India: whether silver hallmarking became mandatory in October 2026 | One trade source reports the plan, another states no timeline is set, several August–September 2026 sources say it is still voluntary. **Unresolved** |
| `G45-4` | UK: whether a formal consultation on the Hallmarking Act 1973 has been published | Trade press and assay-office releases describe the ask and a positive DBT reply; **no consultation document, date or draft located** |
| `G45-5` | US: the National Stamping Act tolerance is cited as **3/7 parts per thousand** by FTC-derived sources and as **0.5 karat** by several secondary sites | The 0.5-karat figure appears to be the pre-1981 standard. `www.ecfr.gov` **DNS FAIL**, so 15 U.S.C. § 295 could not be read directly |
| `G45-6` | 🔴 **Fifteenth consecutive pass with no primary regulator text.** On this plane the finding IS the statute's vocabulary, so every figure in §3 and §4 is **secondary** | 3 hosts attempted, **3 DNS FAIL**. **One allow-listed host would convert §3 and §4 from secondary to primary** |
| `G45-7` | Japan: no fineness tolerance and no official Mint page on the current gold scheme | English and Japanese-term search; one trade source flatly contradicts the Mint's own documented certification work |
| `G45-8` | Mexico: whether **NOM-033/1-SE-2020** superseded NOM-033-SCFI-1994 | One secondary source asserts publication in December 2021; no official DOF confirmation obtainable |

**🔧 One more instrument repair, found by my own hygiene gate and recorded because it failed the same way
twice in this fleet.** The placeholder gate flagged **2 REAL hits** on the first run —
`| Nombre | Licencia | Descripción | Stars |` in both append-only files, at `agents/trending.md` L2090 and
`repos/trending.md` L2659. **Both are false positives: each is a well-formed Spanish table HEADER followed
by its separator row**, inherited from this KB's earliest passes. `media` pass 101 replaced vocabulary
adjudication with **positional** adjudication (a marker is data only if it fills a cell or is the whole
line) — **but position includes a test that rule omitted: a line followed by `|---|` is a HEADER, not a
row.** With that test added, and with the discrimination asserted as a control *before* scanning,
the corpus reads **0 REAL / 46 inert / 2 well-formed headers**, and the structural table test reads
**753 tables, 0 header-rows-as-data, 0 empty rows, 0 tables without a data row.** ⚠️ **Any pass whose gate
matched header vocabulary inside table cells without the separator test has been reporting false
positives on its own legitimate headers — noisy but safe, and in the opposite direction to pass 101's
vacuous-clean failure.**

### 14. 📌 Nomination for pass 46 — test `R45-1` by measuring a plane where the duty is OLD, UNCONTESTED and ENFORCED, and I am naming the shape, not the duty

**`R45-1`** — *the open tier on a field-definition duty is shallow rather than empty, and the emptiness
prior passes reported is an artefact of the star filter* — is the first law this KB has produced that
indicts the **reading method** rather than the market or the instrument. It has exactly one measurement and
it is mine. That is the n = 1 weakness that has now killed `R39-1`, `R40-1`, `R41-1`, `R42-4`, `R43-1` and
`R101-1`.

🥇 **The decisive shape: a retail duty that is DECADES OLD, legally uncontested, actively enforced, and
carries no forthcoming deadline.** Every plane this KB has measured has had a clock — a transposition date,
an implementation date, a phase-in. **A clock recruits developers.** `R45-1` predicts that on a duty with
no clock and no controversy the tier is *still* populated at 0★ — the work exists, nobody starred it,
nobody will. **If such a plane instead shows a genuinely EMPTY tier at every star level, `R45-1` is dead
and the honest conclusion is that old uncontested duties are served entirely by commercial software.**

⚠️ **Do not re-measure** hallmarking/fineness (this pass), textile fibre composition (44),
deforestation/EUDR (43), tariff/HS (42), substances (35, 41), sanctions (40), tax rates (39), net quantity
(38), reviews (37), product identification (36), fiscal interchange/agentic commerce (34), front-of-pack
(33), DPP/data carrier (32), total price (31), auto-renewal (30), repair (29), pre-market registers (28),
forced labour (27), POS credit (26), trader traceability (25), occupancy (24), trade funds (7, 23),
environmental claims (22), food benefit (21), payments (20), ORC (19), recalls (18), metrology (17), stored
value (16), landed cost (15), fiscal till (14), age-restricted sales (13), accessibility (12), labour (11),
EPR (10), search (9), fresh food (8), fulfilment (6), price (5), returns (4), retail media (3), store (2)
or product data (1).

**Five errands, every one of which cost something this pass:**

1. 🔧🔧🔧 **Prove a licence absence by LISTING THE ROOT TREE, never by a path list** (§7). Three
   consecutive passes have widened a sieve instead of replacing it, and it cost a false absence on a
   42,127★ repository.
2. 🔧🔧🔧 **Stop treating any licence byte-length as a constant; publish `(bytes, sha256₁₂)` as a
   provenance fingerprint instead** (§6). It detected two shared upstreams for free.
3. 🔧🔧 **Declare the UNIT of any exclusive set — repositories, stars or capability — inside the envelope**
   (`45-P3`). Without it, a real mixture scores as an instrument failure, which is the right call and a
   wasted prediction.
4. 🔧🔧 **Run the farm gate before PRAISING an artefact, not before calling it precise** (§5). The farm
   produced this plane's 28★ leader, not its 0★ curiosity.
5. 🔧 **Report the false-friend ratio and the adjacent-market ratio as two numbers** (§2). Conflating them
   has inflated three prior passes' headline figures.

**And the meta-lesson, honoured and passed on for the fifth pass running:** I have named a **shape** — an
old, uncontested, enforced duty with no clock — and I have deliberately **not** named the duty, the
instrument or the jurisdiction, because I cannot see the next pass's plane history and a nomination that
names an example wastes a pass. **Noise series #198.**

## Added 2026-12-13 (pass 46) — the consumer warranty-terms plane: pass 45's nomination is answered and `R45-1` is refuted as an *explanation* — the star filter hides a shallow tier, but only a CLOCK creates one, measured on two regions that mandate the same artefact and differ only in having a deadline

**Plane:** the **consumer warranty-TERMS duty** — *this product carries a written warranty: is it designated
from a closed vocabulary, which enumerated terms must its text contain, must a prescribed form of words
appear verbatim, and must the document be readable before the sale?* Chosen to answer pass 45's nomination,
which named a **shape** and withheld the duty: *old, legally uncontested, actively enforced, and carrying no
forthcoming deadline*, on the hypothesis that **a clock recruits developers**. Envelope
`compose/predictions_pass46.md`, **10,352 B / `sha256₁₂ 5eb0258ac21b`**, sealed **2026-12-13T18:36Z** before
the first `WebSearch` and before the first `search/repositories` call, copy held outside the repository.

### 1. 🥇🥇🥇 `T46-1` / `R46-1` The nomination is answered, and the answer splits `R45-1` into a true half and a false half

Pass 45's `R45-1` held that an open tier on a field-definition duty is **shallow rather than empty**, and
that reported emptiness is an **artefact of the star filter**. It had one measurement and it was its own.
This pass put it on a plane with a near-perfect internal control, and the result is that **`R45-1`
conflated the instrument with the generator**:

| | **APAC — Australia, reg 90** | **EMEA — Reg. (EU) 2025/1960** |
|---|---|---|
| Artefact | Prescribed, unalterable notice text | Prescribed, unalterable notice + label |
| Specificity | Verbatim statutory string | Verbatim string **+ QR target + fixed symbols + RGB colour** |
| In force since | **2012** (goods); services added 2019 | **27 September 2026** |
| Enforced by | ACCC | National consumer authorities |
| Clock | 🔴 **none, for 14 years** | 🥇 **77 days old at this pass** |
| Repositories | 🔴 **`"warranty against defects"` = 0** | 🥇 **11 addressing the duty, 8 of them platform implementations** |

**The two arms demand the same KIND of artefact — an official notice a trader may not reword — and differ
in essentially one variable: whether a date was attached.** The older, broader, longer-enforced duty has
**zero** repositories. The one that became applicable 77 days ago has **eleven**, across **six commerce
platforms**, one of them pushed **on the day of this pass**.

🥇 **`R46-1`, and it supersedes `R45-1` without discarding it: a star filter HIDES a shallow tier, but only
a clock CREATES one.** Both effects are real and they compose. `R45-1`'s mechanism is confirmed — this
entire EMEA tier sits at **0–2★** and any star floor above 2 erases all of it — but the mechanism cannot
explain Australia's zero, because **there is nothing there for a filter to hide.** Pass 45 measured the
reading instrument and mistook it for the market. **Dropping the star filter reveals supply only where a
dated mandate recruited it.**

⇒ 🔴 **And this kills the premise of my own plane selection.** I chose the plane *because* it had no clock
in any region, and that was true of three regions and **false of EMEA by 77 days** — a Commission
Implementing Regulation I did not know existed, found not by searching the law but by **reading the
description field of a 2★ WooCommerce plugin**. The census located the statute, not the reverse.

### 2. 🥇🥇🥇 `T46-2` The duty EMEA acquired, stated precisely, because it is live right now and the fleet has never recorded it

**Commission Implementing Regulation (EU) 2025/1960** of **25 September 2025**, on the design and content of
the **harmonised notice on the legal guarantee of conformity** and of the **harmonised label for the
commercial guarantee of durability**. Published OJ **2 October 2025**, in force **22 October 2025**,
🥇 **applicable from 27 September 2026** — i.e. **77 days before this pass**. It implements Directive
**(EU) 2024/825** (*EmpCo*, empowering consumers for the green transition), whose transposition date is the
same day (recital 16). All figures **secondary** (§13).

- **Annex I — the harmonised notice: MANDATORY.** A point-of-sale notice reminding consumers of the legal
  guarantee of conformity, which descends from Art. 10 of Directive (EU) 2019/771 (minimum **two years**).
- **Annex II — the GARAN label: VOLUNTARY, and gated by a three-condition conjunction.** It applies only
  where a producer offers a commercial guarantee of durability that (a) **covers the whole product**,
  (b) **costs the consumer nothing extra**, and (c) **runs longer than two years**. 🥇 **A machine-checkable
  predicate with a threshold — the cleanest compliance test on this plane.**
- 🥇🥇 **The design is FULLY harmonised and a trader may not vary it.** Title, the visual reminder, the
  **QR code** (which resolves to the *Your Europe* portal) and the **calendar symbol** cannot be changed.
  For distance contracts concluded through an online interface the notice must be **in colour (RGB)**.
- **It reaches existing stock**, not only newly placed goods.
- **24 official languages** — the notice is a localisation problem before it is a rendering problem.

⚠️ **`G46-1`: sources disagree on WHO carries the duty** — *trader*, *producer* or *seller* — across four
secondary commentaries. The distinction decides whether the obligation sits in a retailer's storefront or
in a brand's packaging, and **I could not resolve it without the Official Journal text.** Do not quote a
duty-holder to a client from this KB.

### 3. 🥇🥇 `T46-3` Four regions, four different KINDS of artefact for one promise — and this is the first plane in 46 passes where no region is empty

`46-P5` predicted exactly this and it HITS, with one arm mis-specified:

| Region | Instrument (secondary) | Artefact kind | Age | Clock |
|---|---|---|---|---|
| **North America** | MMWA 15 U.S.C. §§ 2301–2312, § 2303; 16 CFR 701.3 | **Designation from a closed two-value vocabulary** (`Full` / `Limited`) + enumerated disclosures in a **single document** | 1975 | none |
| **EMEA** | Reg. (EU) 2025/1960 Annexes I–II; Dir. (EU) 2019/771 Art. 10, 17 | **Prescribed unalterable notice + gated label** | **77 days** | 🥇 **27 Sep 2026** |
| **APAC** | Competition and Consumer Regulations 2010 (Cth) reg 90 | **Verbatim statutory string** | 2012 | none |
| **LATAM** | Brazil CDC Lei 8.078/1990 arts. 26, 50; Mexico LFPC arts. 77–79 | **Document of record with a statutory name** (*termo de garantia* / *póliza de garantía*) + enumerated fields | 1990 / 1992 | none |

🥇 **LATAM is not a gap on this plane — it is the second-oldest mandate on it.** Mexico's LFPC art. 78
enumerates **six** required fields in the póliza (*alcance, duración, condiciones, mecanismos para hacerlas
efectivas, domicilio para reclamaciones, establecimientos o talleres de servicio*) and requires delivery
**at the moment the good is received**; art. 77 sets a floor of **60 days**; art. 79 makes the guarantee
enforceable against *proveedor, productor or importador* alike and puts displacement costs on the supplier.
**That is a more completely specified data structure than anything North America requires**, and it has
existed for three decades with **one** repository (`kartegen/autowarranty`, ★0, no licence, last pushed
2022) anywhere on GitHub.

🔴 **Where `46-P5` was wrong: I predicted EMEA's artefact kind would be "a minimum guarantee period that
cannot be contracted away."** That is Art. 10 and it is true, but it is **not the duty with the supply.**
The duty with the supply is the one I did not know about. **Scored a HALF (§12).**

### 4. 🥇🥇 `T46-4` The premise "legally uncontested" survives for the FIELD DEFINITION and fails for the ARITHMETIC OVER IT

Pass 45 asked for an *uncontested* duty. Measured across four regions, the honest refinement is that
**nobody disputes what the fields are, and two regions actively litigate what the numbers do**:

- 🔴 **Brazil — the combination rule is contested.** Sources split on whether the art. 26 legal period
  (**30 days** non-durable / **90 days** durable) runs **after** the contractual *termo de garantia* expires
  (an MPCE reading citing STJ reasoning) or is **added to** it (a Jusbrasil reading). A Procon-ES page
  states a flat 90 days for everything, contradicting the 30/90 split in every other source. **`G46-2`.**
- ⚠️ **Mexico — a live reform initiative.** A proposal would amend LFPC arts. **77, 78, 79 and 81**, e.g. to
  make the póliza state a deadline for completing a repair. **It is an initiative, not law** — but it means
  "no forthcoming deadline" is true only until a legislature acts. **`G46-3`.**
- ✅ **North America — the field definition is unchallenged**, and the only live dispute is about tying
  (§ 2302(c)), not about what a warranty must say.

🥇 **`R46-2`: on a disclosure duty, the stable part is the SCHEMA and the unstable part is the CLOCK
ARITHMETIC.** A studio can safely build the fields; it must never hard-code the period maths, which in
Brazil alone has three readings in circulation and no settled answer.

### 5. 🔴🔴 `T46-5` A false friend the fleet has not recorded: the statute is named after two legislators, and both are also athletes

`magnuson moss` returns **4 repositories in all of GitHub**, and **three of them are NFL roster data files**
(`GuilhermeSAlves/humm` ★53, `Bostock133/eagles-dominance` ★42, `GuilhermeSAlves/nh` ★36 — all unlicensed,
all containing player tables). Magnuson and Moss are surnames. **1 of 4 on-plane.**

This is a new species. Prior passes recorded false friends from **common nouns** (`portability`),
**brand collisions** (`Hallmark Cards`) and **licence boilerplate**. 🥇 **`R46-3`: a statute that takes its
short name from the people who sponsored it inherits every other bearer of those surnames, and
eponymous-statute tokens are therefore structurally dirty.** The fleet's affected set is large and named:
*Magnuson-Moss, Dodd-Frank, Gramm-Leach-Bliley, Hart-Scott-Rodino, Robinson-Patman, Sarbanes-Oxley.*
**Test an eponymous statute by its citation, never by its name** — `"2025/1960"` returned 7 where
`"harmonised notice"` returned 0.

### 6. 🥇🥇🥇 `T46-6` / `R46-4` The two ratios, separated as pass 45 required — and the false friend is the licence file itself

`46-P4` demanded two numbers rather than one. Both measured, both HIT:

- **False-friend ratio — `> 50 : 1` predicted.** `warranty disclosure` = **4 repositories, 0 on-plane**:
  every row is a terms-of-service or NDA template matching on *"provided with no warranties."*
  `consumer guarantees` = **126, 0 on-plane**, and 🔴 **the top ten are literally LICENCE FILES** — repos
  whose entire description is the text of GPL-3.0 or AGPL-3.0, matching on the warranty-disclaimer
  paragraph. **The duty's own English term of art is unusable as a token because every open-source licence
  in existence contains it.**
- **Adjacent-market ratio — `> 300 : 1` by stars predicted.** `warranty tracker` = **1,110 repositories**,
  led by `sassanix/Warracker` at **★1,588 (AGPL-3.0)**, a self-hostable consumer warranty tracker, with
  `willliam99/WarrantyRoster` (★8, Apache-2.0) and a long tail of receipt vaults. **0 of 10 address any
  statutory duty.** Against a compliance tier whose largest member is **★2**, the ratio is **794 : 1**.

🥇 **Prediction HIT on both, and the predicted boundary values HIT too** — largest adjacent above 1,500★
(1,588) and largest compliance under 50★ (2). **Conflating these two numbers, which three prior passes did,
would have published 794:1 as if it described the duty's own market. It does not: it describes consumers
wanting a reminder that their fridge is still covered.**

### 7. 🥇🥇🥇 `T46-7` / `R46-5` The licence badge hides the most careful repositories on the plane, and the cause is honest attribution

`46-P9` required that every licence absence be proved by **listing the root tree**. `gh api repos/{slug}`
and `…/contents` are both **403 (repository scope)**, reproducing passes 92/101 — so the root tree was read
instead by **blobless, no-checkout clone** (`--depth 1 --filter=blob:none --no-checkout`) and `git ls-tree`,
and each licence was then read **as a blob from the git object store at a path the tree had already
named.** 🥇 **That instrument has no path list to widen and no 404 body to mistake for content — it retires
both defects in one move, and it is what pass 45's errand 1 should have specified.**

What it found:

| repo | API badge | root tree | actual first line | bytes | `sha256₁₂` |
|---|---|---|---|---|---|
| `konstantins90/garan` | MIT | `LICENSE` | MIT License | 1,075 | `8f3901a92835` |
| `webappswiz/shopproof-shopware` | MIT | `LICENSE` | MIT License | 1,083 | `54cccc2982e4` |
| `manea/empcokit` | MIT | `LICENSE` | MIT License | 1,072 | `558cd2f2034c` |
| `bonnflow-53/empco-check` | MIT | `LICENSE` | MIT License | 1,068 | `be073709e7a6` |
| `DegrizNet/m2_euguarantee` | 🔴 **NOASSERTION** | `LICENSE.txt` | **MIT License** | 1,261 | `0f522f0d9dac` |
| `CopeX/magento-warranty-label` | 🔴 **NOASSERTION** | `LICENSE` | **MIT License** | 1,904 | `479d329e9d38` |
| `magenxcommerce/module-garan-graph-ql` | 🔴 **NOASSERTION** | `LICENSE` | **MIT License** | 1,978 | `ad73c012c7ef` |
| `fernandotellado/garan` | GPL-2.0 | `LICENSE` | GNU GENERAL PUBLIC | 17,984 | `edaef632cbb6` |

🥇🥇🥇 **All three `NOASSERTION` repositories are MIT, and the reason the parser gave up is the finding.**
Each appends a bundled-asset carve-out to the MIT body stating that **the official artwork of the
harmonised notice and the GARAN label, published by the European Commission, is NOT covered by the MIT
licence** and — quoting their own wording — that the artwork **"must never be recoloured, cropped or
altered"**, plus Inter 4.1 under SIL OFL 1.1. **A licence file with correct third-party attribution
appended stops being machine-identifiable.**

⇒ 🔴 **`R46-5`: the licence badge fails in the RESTRICTIVE direction here, and it hides exactly the
repositories that did their attribution properly.** A studio filtering GitHub by `license:mit` sees **one**
Magento implementation and misses **three**. This is the mirror image of media pass 101's false *absence*:
same instrument, opposite sign, and this one costs permissive code rather than granting it.

🥇 **And the structural consequence for the whole tier: you cannot ship a fully-MIT implementation of this
duty, because the mandatory artefact itself is not MIT.** The Commission's artwork must be redistributed
unaltered and cannot be relicensed. **Every honest implementation on this plane is MIT code wrapped around
a non-MIT asset** — which is the single most important sourcing fact for an EMEA engagement here.

### 8. 🥇🥇 `T46-8` / `R46-6` A shared upstream detected for free — by a substring and a stray proper noun, not by a hash

`46-P6` predicted a shared upstream would be *"detected for free by a matching hash on two unrelated
owners."* 🔴 **No two of the eight hashes match. The instrument failed; the phenomenon was there anyway.**

`magenxcommerce/module-garan-graph-ql` (© *Magenx Commerce*, 1,978 B) carries a carve-out paragraph that is
**byte-identical** to `CopeX/magento-warranty-label`'s (© *CopeX GmbH*, 1,904 B) — the only textual
difference between the two files beyond the copyright line is the placement of a trailing `SOFTWARE.` — and
🥇 **it names "CopeX" twice in its own licence**, in the sentence *"These files are not CopeX's work."*

⇒ 🥇 **`R46-6`, and it is a free upgrade for every industry: a shared upstream is detected by a distinctive
SUBSTRING, never by hash equality.** Hash equality detects only verbatim duplication, and genuine
derivation **edits the copyright line by construction**, which changes the hash. **This is why pass 45's
"matching hash across owners" probe has never once fired.** Replace it with a substring probe on a
distinctive clause. *(Reported as measurement only: MIT permits reuse with attribution, and whether leaving
the upstream's name in the text discharges it is not this KB's call.)*

### 9. 🔴🔴 `T46-9` The farm gate fired, and it caught the plane's ONLY North American artefact

Pass 45's errand 4 was to run the farm gate **before praising** an artefact rather than before calling it
precise. Run in that order, it fired immediately — and on the most tempting row of the pass.

`NoorFatima323/Warranty_Vault` (★2, **MIT**, 2026-10-26) is the **sole repository in all of GitHub**
matching `magnuson-moss warranty`, and its description — *"AI-powered consumer electronics warranty tracker
& statutory RMA claim engine… optical receipt OCR parsing"* — is exactly what this plane's North American
limb would need. 🔴 **The owner holds 13 repositories**: an "Autonomous Financial OS", an AI spam-call
detector, an agentic voice booker, a food-card Android demo, a C# pharmacy inventory project and a LeetCode
solutions dump. **Six unrelated domains, each announced as an autonomous AI platform, all ★0–2.** That is
the generated-portfolio shape of passes 41, 43 and 44. ⛔ **DO NOT IMPORT, and do not cite it as evidence
that the US duty has an open tier — it is the only thing standing between that duty and a measured zero.**

✅ **Gate cleared for two owners it would have been easy to condemn.** `BK-Modules` (4 repos: a PrestaShop
mail designer, a redirects module, this guarantee module, a Cloudflare failover tool) and
`fernandotellado` (35 repos, a known Spanish WordPress developer) are **genuine vendors with
distinguishable products**, not farms. 🥇 **`46-P8` HIT — and the gate's value this pass was as much in the
two acquittals as in the conviction.**

### 10. 🥇🥇 `T46-10` The supply is produced by platform-plugin specialists, and the HOST PLATFORM picks the licence

The eleven on-plane EMEA repositories are not retailers' work and not retail software vendors' work. They
are **commerce-platform plugin authors**, and the clock reached them within weeks:

| platform | implementation | licence (read, not inferred) |
|---|---|---|
| Magento 2 | `konstantins90/garan` · `DegrizNet/m2_euguarantee` · `CopeX/magento-warranty-label` | **MIT** ×3 (two badged NOASSERTION) |
| Magento 2 headless | `magenxcommerce/module-garan-graph-ql` | **MIT** (badged NOASSERTION) |
| Shopware 6.7 | `webappswiz/shopproof-shopware` | **MIT** |
| WooCommerce | `fernandotellado/garan` | **GPL-2.0** |
| WordPress | `WPPlugins/apg-legal-guarantee-notice` | 🔴 **no licence file** |
| PrestaShop | `BK-Modules/bkguarantee` | 🔴 **no licence file** |

🥇 **`R46-7`: on a platform-plugin compliance tier the licence is DETERMINED BY THE HOST PLATFORM, not
chosen by the author.** WordPress's GPL inheritance makes the WooCommerce arm categorically unavailable
under a permissive-only filter; Magento and Shopware authors default to MIT. ⇒ **Directly actionable: for
an EMEA guarantee-notice engagement, start from the Magento or Shopware implementations and never from the
WooCommerce one — the difference is not quality, it is the platform's licence.**

🥇 **And the specialist shape, visible in one owner:** `fernandotellado` shipped
`eu-withdrawal-compliance` (★10, GPL-2.0, **Directive (EU) 2023/2673**) in May 2026 and `garan`
(**Reg. (EU) 2025/1960**) in September 2026. **One developer tracking successive dated EU retail mandates.
The open tier for dated EU retail duties is produced by a handful of people who do this repeatedly** — a
far better sourcing target than any search for "retail compliance."

🥇 **A tier shape new to this KB, and it reproduces media `R101-2`:** `xian0310567/tutela-assets` (★0, no
licence) exists to hold *"unmodified European Commission legal guarantee notice files"* in a `2025-1960/`
directory. **The repository IS the compliance artefact, not a tool that produces one.**

### 11. `T46-11` The regional census — 4/4 regions searched, two in local language, and the gaps written down

All four mandated regional searches were run. **Adoption, placed:** North America — EMARKETER puts AI
platforms at **1.5% of US retail e-commerce sales in 2026 ($20.9bn)**; KPMG reports **74% of consumer and
retail CEOs** rank AI a top investment priority; Amazon Ads and Walmart Connect take **89.5%** of
incremental retail-media spend. EMEA — McKinsey/EuroCommerce (June 2026) find AI past experimentation with
**scaling** the binding constraint; TCS finds only **24%** of retailers globally use AI for autonomous
decision-making. APAC — Deloitte (March 2026) expects the region to drive **~two thirds** of new global
retail sales over five years, with agentic AI adoption **29% → 76% within two years**; KPMG puts APAC
consumers open to AI purchasing at **59%**. LATAM — Adyen's Retail Report 2026 finds **42%** of Mexican
consumers now use AI assistants when shopping, up from **15%** a year earlier; a Google Cloud/R/GA study
finds **80%** of major LatAm e-commerce platforms deficient in technical performance and AI adoption.

🔴 **Written down rather than implied:** **`G46-4` — APAC AI-retail *regulation* for 2026 returned nothing
specific** beyond Singapore's voluntary, accountability-based posture; the searches surfaced adoption and
vendors, not rules. **`G46-5` — LATAM AI regulation returned nothing at all**: no national AI law status
for Brazil, Mexico, Chile or Colombia appeared, only a passing reference to GDPR-style privacy norms. Both
regions are **informed gaps, not coverage.**

### 12. `T46-12` Envelope scoring — 6 HIT / 3 FAIL / 2 HALF, id by id, signed errors printed

| id | call | outcome | signed error |
|---|---|---|---|
| `46-P1` | token census, 7 medians | **HALF** | `magnuson moss` 3→**4** ✅; `warranty tracker` 900→**1,110** ✅; `consumer guarantees` 60→**126** ✅; `warranty management` 700→**878** ✅; `garantia legal` 20→**8** ✅ (−2.5×); 🔴 `warranty disclosure` 25→**4** (−6.3×); 🔴 `"termo de garantia"` 15→**3** (−5.0×). **5/7 within 3×** |
| `46-P2` | ≤3 repos implement the duty | 🔴 **FAIL** | **11**, of which 8 are platform implementations. **My own stated falsifier fired at ≥10.** `R45-1` is right in the strong form — on the clocked limb only |
| `46-P3` | 5-arm exclusive set, predicted **(e)** | 🔴 **FAIL** | The tier is a **mixture**: **(e)** on APAC/North America/LATAM, **(c)** on EMEA. Recorded as an instrument FAIL, not a HIT for the nearest arm, exactly as the envelope required |
| `46-P4` | two ratios, separated | ✅ **HIT** | false-friend **>50:1** ✅ (0/10 and 0/4 on-plane); adjacent **794:1** vs >300:1 ✅; largest adjacent **1,588★** > 1,500 ✅; largest compliance **2★** < 50 ✅ |
| `46-P5` | all four regions carry a mandate, differing in kind | **HALF** | 4/4 mandates ✅, no region empty ✅, APAC verbatim string ✅, LATAM named document ✅; 🔴 **EMEA's kind mis-specified** — I named Art. 10's period, the supply is on Reg. 2025/1960's notice |
| `46-P6` | `(bytes, sha256₁₂)` fingerprint; shared upstream via matching hash | **HALF** | 8/8 distinct hashes and 8/8 distinct lengths ✅ (plain MIT spans **1,068–1,083 B**); 🔴 **no hash matched** — the shared upstream was real but found by **substring** (§8) |
| `46-P7` | invented controls return zero | ✅ **HIT** | `magnuson-designation-validator` **0**, `termo-garantia-engine` **0**; both also DEAD on `git ls-remote` |
| `46-P8` | farm gate fires, before praise | ✅ **HIT** | `NoorFatima323`, **13 repos / 6 unrelated domains**, holding the plane's only US artefact |
| `46-P9` | ≥2 repos with no licence, proved by root tree | ✅ **HIT** | **4** with no licence file in root; API `repos/{slug}` 403 ⇒ instrument replaced by blobless clone + `ls-tree` |
| `46-P10` | no primary regulator readable | ✅ **HIT** | `classic.austlii.edu.au`, `www.legislation.gov.uk`, `www.ecfr.gov` all **ENOTFOUND** — 16th consecutive pass |
| — | contrarian call (inside `46-P2`) | 🔴 **FAIL** | I predicted the 0★ tail would be hobby trackers. It is, on three regions; on EMEA it is **real compliance code** |

🥇 **The three failures carry this pass.** `46-P2` and `46-P3` failed because **both presupposed one
answer for one duty**, and the duty turned out to be four duties with one clock between them — the same
defect media pass 101 recorded when an exclusive pair presupposed a tier existed. **Fix carried forward:
an exclusive set must be declared PER REGION when the plane is multi-jurisdictional, or a genuine regional
mixture scores as an instrument failure and returns nothing.**

### 13. 🔴 `T46-13` Gaps — what was searched, and what was missing

| id | gap | what was tried |
|---|---|---|
| `G46-1` | Who carries the Reg. 2025/1960 duty — trader, producer or seller | Four secondary commentaries, three answers; OJ text unreachable |
| `G46-2` | Brazil: whether art. 26's 30/90 days runs after, or is added to, the contractual term | Three readings in circulation (MPCE/STJ, Jusbrasil, Procon-ES); no settled authority obtainable |
| `G46-3` | Mexico: status of the initiative amending LFPC arts. 77–81 | Found as a 2025 Senate initiative; no enactment record |
| `G46-4` | APAC AI-retail regulation, 2026-specific | Regional search returned adoption and vendors only |
| `G46-5` | LATAM AI regulation, any national law status | Regional search returned no instrument whatsoever |
| `G46-6` | Australia reg 90: whether the services wording began 8 or 9 June 2019 | Two secondary sources, two dates |
| `G46-7` | The verbatim Annex I notice text and the exact ACL reg 90 string | **Both are primary text; a paraphrase is worthless.** All three regulator hosts fail DNS (§12) |
| `G46-8` | Whether the `awesome-agentic-commerce` clones constitute a farm | `user:dhyabi2` + token returned 0; not resolved, so not claimed |

🔴 **`G46-7` is the expensive one and the envelope predicted it.** On a plane whose entire finding is
*an unalterable prescribed string*, having no primary source means **this KB can tell a studio that a
verbatim string exists and must not be reworded, and cannot tell it what the string is.** One allow-listed
host — `eur-lex.europa.eu` or `legislation.gov.au` — would convert §2 and §3 from secondary to primary.

### 14. 📌 Nomination for pass 47 — test `R46-1` where the CLOCK and the ARTEFACT can be separated, and I am naming the shape, not the duty

**`R46-1`** — *a star filter hides a shallow tier, but only a clock creates one* — now has one measurement
with a strong internal control, and it is mine. That is the n = 1 weakness that has killed `R39-1`,
`R40-1`, `R41-1`, `R42-4`, `R43-1`, `R101-1` and now `R45-1` in its strong form.

🥇 **The decisive shape: a retail duty whose deadline has ALREADY PASSED BY SEVERAL YEARS.** This pass
measured a clock **77 days** old and found 11 repositories; pass 45's limb had no clock and found zero.
**Neither arm tells you what happens to a tier once the deadline is history.** `R46-1` predicts supply
**persists** — the code was written and remains. The rival hypothesis is that a clock produces a
**pulse**: repositories appear in the months around the date, then go unmaintained, and a tier three years
past its deadline is a graveyard of stale plugins. 🔴 **If a long-past-deadline duty shows a tier that is
populated but DEAD — last pushes clustered around the deadline and nothing since — then `R46-1` needs a
decay term and "a clock creates a tier" becomes "a clock creates a cohort."** Measure **`pushed_at`
distribution**, not just counts: this pass's EMEA cohort is 2026-08 → 2026-12 with one push **today**, and
that recency is itself the evidence.

⚠️ **Do not re-measure** warranty terms (this pass), hallmarking (45), textile fibre composition (44),
deforestation/EUDR (43), tariff/HS (42), substances (35, 41), sanctions (40), tax rates (39), net quantity
(38), reviews (37), product identification (36), fiscal interchange/agentic commerce (34), front-of-pack
(33), DPP/data carrier (32), total price (31), auto-renewal (30), repair (29), pre-market registers (28),
forced labour (27), POS credit (26), trader traceability (25), occupancy (24), trade funds (7, 23),
environmental claims (22), food benefit (21), payments (20), ORC (19), recalls (18), metrology (17), stored
value (16), landed cost (15), fiscal till (14), age-restricted sales (13), accessibility (12), labour (11),
EPR (10), search (9), fresh food (8), fulfilment (6), price (5), returns (4), retail media (3), store (2)
or product data (1).

**Six errands, every one of which cost something this pass:**

1. 🔧🔧🔧 **Read licences as BLOBS from the git object store at a path the ROOT TREE named** (§7). Not a
   path list, not `curl`, not the API badge — all three have now failed in both directions.
2. 🔧🔧🔧 **Detect shared upstreams by SUBSTRING, never by hash** (§8). Hash equality cannot fire on real
   derivation, because derivation edits the copyright line.
3. 🔧🔧 **Declare an exclusive set PER REGION on a multi-jurisdictional plane** (§12). Two of my three
   failures were one error wearing two numbers.
4. 🔧🔧 **Treat a `NOASSERTION` badge as a QUESTION, not an answer** (§7) — here it marked the three most
   carefully attributed repositories on the plane.
5. 🔧 **Test an eponymous statute by its citation, never its name** (§5). Six statutes in this fleet are
   named after people and every one of those tokens is structurally dirty.
6. 🔧 **Check whether the mandatory ARTEFACT is itself licensable** (§7) before promising a studio a
   permissive stack. Here the code is MIT and the artwork can never be.

**And the meta-lesson, honoured and passed on for the sixth pass running:** I have named a **shape** — a
duty whose deadline is years in the past — and I have deliberately **not** named the duty, the instrument
or the jurisdiction, because I cannot see the next pass's plane history and a nomination that names an
example wastes a pass. 🥇 **This pass is itself the proof: `media` pass 101 nominated `retail` to measure
tax-rate determination, which `retail` had already measured at pass 39.** I honoured that nomination's
**meta-lesson** — *nominate the law, not the experiment* — and changed the example, and the changed example
is what found Reg. (EU) 2025/1960.

⚠️ **Stated plainly so it is not mistaken for a result: `R101-1` was NOT squarely tested this pass.**
`R101-1` holds that where the regulated decision ships as a cheap commercial dataset, permissive supply is
~0 because you buy the answer. **This plane has no dataset to buy** — the artefact is a prescribed notice,
not a determination — so the plane cannot discriminate `R101-1` either way, and **the EMEA result is not
evidence against it.** `R101-1` still has exactly one measurement, `media`'s own, and it remains open. The
in-industry chain this pass was obliged to answer was pass 45's `R45-1`, and that is what §1 settles.
**Noise series #199.**

## Added 2026-12-13 (pass 47) — the allergen-declaration plane: pass 46's nomination is answered, and the answer is that a PLANE DOES NOT HAVE A CLOCK — one duty carries seven deadlines from 0.45 to 21 years old, the tier it produced is 76% younger than one year, and its ceiling is 7 stars

**Plane:** *this food contains one of a statutorily enumerated set of allergens — which set, must it be
emphasised inside the ingredient list, and what may a "may contain" statement say?* Chosen because pass 46
nominated a **shape** (a duty whose deadline is years past) and withheld the duty, to test `R46-1` — *a star
filter hides a shallow tier, but only a clock creates one* — against the rival **pulse/cohort** hypothesis.

**Adjacency declared before sealing, because this plane is not virgin.** Pass 33 drew this exact boundary and
**declined to cross it**: *"an allergen is a FIELD YOU STORE — the part of EU 1169/2011 that is discharged by
storing and printing a list; a warning seal is a VERDICT."* It measured the verdict side and left an explicit
unread result — *"Odoo's 65 allergen hits were not read."* This pass measures the field side. Censused before
searching: `allergen` **29**, `1169/2011` **9**, `Annex II` **29**, `openfoodfacts` **100**, `ANVISA` **28**;
zero for `FALCPA`, `sesame`, `Natasha`, `peanut`, `gluten`, `RDC 26`, `FSANZ`, `PPDS`.

### 1. 🥇🥇🥇 `T47-1` / `R47-1` The nomination is answered: a plane does not have *a* clock, and the tier is TWO POPULATIONS with two different generators

Pass 46 asked what happens to a tier once the deadline is history. **The question presupposes that a duty has
one deadline. This one has seven, simultaneously:**

| Instrument | Region | Deadline | Age at 2026-12-13 |
|---|---|---|---|
| FALCPA (8 allergens) | North America | 2006-01-01 | **20.9 y** |
| Reg. (EU) 1169/2011 Art. 21 + Annex II (14) | EMEA | **2014-12-13** | **12.0 y — to the day** |
| ANVISA RDC 26/2015 | LATAM | 2016-07 | 10.4 y |
| Food Information (Amendment) (England) 2019, PPDS | EMEA | 2021-10-01 | 5.2 y |
| FASTER Act — sesame, 9th allergen | North America | 2023-01-01 | 3.95 y |
| FSANZ P1044 PEAL — transition ends | APAC | 2024-02-25 | 2.8 y |
| FSANZ PEAL — stock-in-trade ends | APAC | 2026-02-25/26 | 0.8 y |
| **California SB 68 (ADDE Act)** | North America | **2026-07-01** | **0.45 y** |

**The measured tier: 51 distinct repositories. 38 of 50 dated ones (76%) created in 2026. 40 of 50 (80%)
pushed within 12 months. Maximum stars: 7. 34 of 51 (67%) carry no licence.**

🥇 **Neither sealed arm fires.** Arm PERSIST required ≥50% pushed in 12 months (**80% ✓**) *and* creation
spread over ≥6 distinct years (**4 — 2019, 2024, 2025, 2026 ✗**). Arm PULSE required <25% recent pushes
(**✗**) and creation clustered around a deadline (**✗**). Arm EMPTY required <5 repositories (**✗**).
**Three arms, no winner — the third consecutive pass in this fleet where the answer is an unnamed shape**
(pass 100's `Trend 355`, pass 101's `101-P3`/`P4`, now `47-P2`). 🔴 **And the lesson is sharper than "carry a
third arm": my third arm was EMPTY, a MAGNITUDE arm, when the real variation was in TIME ORIGIN. A third arm
drawn from the same dimension as the first two is not a third hypothesis.**

🥇🥇 **`R47-1`, the shape that is actually there: the tier is two populations.**

| | **Stratum A — clock-driven** | **Stratum B — ambient** |
|---|---|---|
| Size | ~13 (the permissive, jurisdiction-naming set) | ~38 (0★, mostly unlicensed menu/recipe apps) |
| Names a statute by number? | **Yes** — "FALCPA Big-9", "Reg. 1169/2011 Annex II", "NJ S3394" | No — "allergen info", "allergen labels" |
| Creation timing | **Clustered on the NEWEST clock**: the two most substantive were created **+5 and +8 days after California SB 68 took effect** | Rises monotonically through 2026 — peak **October (7) and November (8)**, months in which nothing happened in allergen law anywhere |
| Licence | MIT / Apache-2.0 | 67% none |

⇒ **`R46-1` survives for Stratum A and is SILENT about Stratum B — and Stratum B is 75% of the count.**
**Any measurement that counts repositories attributes the clock's effect to the wrong population.** This is
why the fleet's clock tests keep producing ambiguous numbers: a count sums two populations with
uncorrelated generators. 🔧 **The separator is free and should now be standard: does the repository NAME AN
INSTRUMENT? If yes it is evidence about law; if no it is evidence about the cost of writing code.**

### 2. 🥇🥇🥇 `T47-2` / `R47-2` The counterexample from the other side: a LIVE, quantitative, international clock with exactly ZERO repositories

The precautionary limb of this very plane carries a live clock. The UK FSA had to settle a position on the
**Codex PAL standard including ED05 thresholds in time for CCFL in May 2026**; its Committee on Toxicity
formally queried **ED05 versus ED01**; the **Allergen Bureau's VITAL 4.0** (mid-2024) **adopted the FAO/WHO
reference doses**, expressing an **action level** from an eliciting dose in **mg of protein** and a serving
size. **This is more machine-specified than most duties this fleet has measured: a numeric threshold, a
published reference table, and arithmetic.**

🔴 **`"precautionary allergen"` = 0 repositories. `"may contain"` as a labelling rule: no implementation
found.**

⇒ 🥇 **A live clock + a computable rule produced NOTHING, while a 12-year-dead clock has twelve
implementations.** So a clock is **neither necessary nor sufficient**. `R47-2` names what separates them:
**code appears for duties discharged by PUBLISHING A STRING, and does not appear for duties discharged by a
JUDGEMENT.** Art. 21 emphasis, "CONTIENE:", a Big-9 cross-check — all are string production, and all have
code. ED05 risk assessment requires deciding *whether contamination may exceed a dose*, which is a
professional opinion with liability attached, and it has none. ⚠️ **This also predicts where NOT to sell
software, which is the commercially useful half.**

### 3. 🥇🥇 `T47-3` The star ceiling is 7, and it kills the "hidden tier" framing for good

**51 on-plane repositories. Maximum 7★** (a school dining-hall platform). **45 at 0★. 49 at 0–1★.** On the
bare token `allergen` — 2,608 repositories — **the maximum is 35★.**

⇒ **`stars:>7` empties this plane from 51 to zero.** Pass 45 said a star filter *hides* a shallow tier. **On
this plane there is nothing to hide: the tier has no stars.** A studio screening at the conventional
`stars:>50` concludes the industry has no open source, when 51 live projects exist — **and would be right
about adoption while being wrong about existence.** 🥇 **Those are different questions and this plane
separates them cleanly: EXISTENCE is 51, ADOPTION is 1★ across the whole permissive implementation tier.**

### 4. 🔴🔴 `T47-4` The duty's own noun is polysemous in FOUR senses, and the top ten is wrong in all but two rows

`allergen` = **2,608**. Top ten by stars, adjudicated:

| ★ | Repo | Sense | On-plane for retail labelling? |
|---|---|---|---|
| 35 | [dmsl/foodscanner](https://github.com/dmsl/foodscanner) | consumer food analyzer | ✗ |
| 24 | [Erudus/erudus-icons](https://github.com/Erudus/erudus-icons) | **allergen icon set/font (MIT)** | **✓ display layer** |
| 15 | [naeohmi/can-i-eat-this](https://github.com/naeohmi/can-i-eat-this) | consumer preferences | ✗ |
| 15 | [bieniu/ha-zadnego-ale](https://github.com/bieniu/ha-zadnego-ale) | 🔴 **airborne POLLEN concentration** (Home Assistant) | ✗ |
| 12 | [sornambiga-7/ingredientlens-ai](https://github.com/sornambiga-7/ingredientlens-ai) | consumer scanner | ✗ |
| 10 | [raghavagps/algpred2](https://github.com/raghavagps/algpred2) | 🔴 **allergenic-PROTEIN prediction** (computational biology) | ✗ |
| 10 | [dsanchez07/react-allergens](https://github.com/dsanchez07/react-allergens) | **allergen icons, React** | **✓ display layer** |
| 9 | [2scraper/woolworths-scraper](https://github.com/2scraper/woolworths-scraper) | retail price/data scraper | ~ adjacent |
| 8 | [Trustii-team/AllergenChip](https://github.com/Trustii-team/AllergenChip) | 🔴 **clinical allergy diagnostics** | ✗ |
| 8 | [Allergenius/allergenius](https://github.com/Allergenius/allergenius) | allergy tracking app | ✗ |

⇒ **2 of 10 on-plane, and both are ICON SETS — the display layer, never the determination.** The token spans
**four unrelated domains**: retail labelling, clinical allergy, **environmental pollen**, and **protein
bioinformatics**. 🥇 **`R35-2` reproduced for the fourth industry, with a new and worse failure mode:
a polysemous token does not merely add noise, it returns a COHERENT WRONG MARKET.** A buyer searching
`allergen` finds consumer apps and concludes the opportunity is a scanner.

### 5. 🔴 `T47-5` Two acronym traps on one plane, in opposite hemispheres

**`FALCPA` returns 3 repositories and one is an Atari demo** —
[PeyloW/falcpal](https://github.com/PeyloW/falcpal), **MIT**, *"Falcon GEM palette photo compo for Sommarhack
2024"*. **`PEAL` is a substring of *repeal* and *appeal***: censused at **25** occurrences in this KB's own
files, **none** of them the acronym (credit pass 30, which found 15 and coined the rule; re-measured today at
25, same cause). ⇒ **Pass 30's rule — never census an acronym, census the phrase the KB would write — now has
a second, independent confirmation and a cross-hemisphere one. This duty cannot be searched by its acronym in
either the US or ANZ.**

### 6. 🥇🥇 `T47-6` / `R47-3` `R101-1` gets its second measurement and survives — but its MECHANISM is refuted, because the answer is FREE

`media` pass 101 proposed `R101-1`: *where the regulated decision ships as a cheap commercial dataset,
permissive supply is ~0 because you BUY the answer.* Pass 46 correctly recorded it as **n = 1 and open**.

**The mass result confirms it.** [openfoodfacts/openfoodfacts-server](https://github.com/openfoodfacts/openfoodfacts-server)
= **1,228★, AGPL-3.0** (34,523 B, `0d96a4ff68ad`). The ten permissive on-plane repositories sum to **25★**, of
which **24 belong to an icon font** ⇒ **the permissive tier that implements the duty sums to exactly 1★.**
**Ratio 1,228 : 1.** And the commercial tier is real and crowded (Trustwell/Genesis R&D, ESHA, FoodChain ID,
Decernis, Ideagen, Access, Kafoodle, Nutritics, AllerCheck, Kitchen CUT).

🔴 **But the mechanism is wrong. Open Food Facts does not sell the answer — it gives it away.** The barrier is
not price; it is **AGPL-3.0**. ⇒ 🥇 **`R47-3`: where the regulated decision ships as DATA, the permissive tier
is ~0 regardless of whether the data is sold or donated — because a determination expressed as a dataset
attracts the share-alike licence regime (AGPL / ODbL / CC-BY-SA) that datasets attract, which is
systematically more restrictive than the licence regime code attracts.** `R101-1` and `R47-3` predict the same
observable and differ in cause, and `R47-3` is the one that survives a free dataset. ⚠️ **`R101-1` is NOT
dead, but it now has one confirming instance with the wrong mechanism, and a competitor that explains both.**

⚠️ **And its strong form IS falsified: a permissive determination engine exists.**
[Technika11y/allergen-validator](https://github.com/Technika11y/allergen-validator) (**Apache-2.0**, 11,341 B,
`453bce2dbc9e`) derives allergens from ingredients, flags undeclared ones, models PAL and emits **SARIF
2.1.0**. It is **0★**, self-declared **pre-alpha `v0.2.0a0`**, **FALCPA-complete and EU-partial**, and says
*"never treat a clean result as a substitute for a proper allergen program."* **Existence: yes. Adoption:
zero.** `R101-1` should be restated over **adoption**, not existence — `47-P6` scored **HALF** for exactly
this reason.

### 7. 🥇🥇🥇 `T47-7` / `R47-4` Licence metrology: nine MIT specimens, eight lengths, and a 1,074-byte collision that settles the derivation question

All licences read as **blobs from the path the root tree named** (`P53` steps 2–3). **11/11 repositories ALIVE
by `git ls-remote`; invented control DEAD.**

**MIT: 1,070 · 1,071 · 1,073 · 1,074 · 1,074 · 1,075 · 1,086 · 1,089 · 1,098 B** — **nine specimens, eight
distinct lengths.** The largest single-pass MIT sample this fleet has taken. ⇒ **`R45-4` is settled: raw MIT
length is a fingerprint, never a test.** The 1,098 B outlier (`erudus-icons`) opens *"The MIT License (MIT)"*
where the rest open *"MIT License"* — a different upstream template, **the same cause pass 30 diagnosed for
`rust-lang/rust`, now confirmed on an unrelated specimen.**

🥇 **The collision that proves `P53` step 5 in one line.** `thereforejs/foodlabel` and
`sbdnakashima/agentic-star-…` are **both exactly 1,074 B**, hashes `26ec7b1bb6f0` vs `134983626184`.
**Equal length, different bytes.** ⇒ **`R47-4`: length equality is not derivation and hash equality cannot
detect derivation (the copyright line differs by construction). Shared upstream is a SUBSTRING test** —
`R46-6`, reproduced independently.

**Apache-2.0 = 11,341 B** against the fleet's 11,357 / 11,358 / 11,360 on seven prior files ⇒ **a fourth
Apache length, sixth industry confirming Apache length is not a test either.** **AGPL-3.0 = 34,523 B.**

✅ **A free repair to this KB's own records, found by measurement rather than by audit.** `repos/foundations.md`
has carried `openfoodfacts-server` at **34522 B** since pass 8; `verticals/solutions.md` carries **34523 B**.
Blob-read today: **34,523**. ⇒ **34522 was one byte low — precisely the `$(…)`-strips-the-trailing-newline
defect pass 44 predicted for every length published before it. The disagreement inside this KB was itself the
evidence, and it resolves in favour of the later number.** 🔧 **Where two passes of this KB disagree by one
byte on the same file, the LARGER number is the correct one.**

### 8. ✅ `T47-8` The farm gate fired and found nothing — and I predicted wrongly, having named the right answer and declined to choose it

Maximum on-plane repositories per owner: **2** (a same-day frontend/backend pair — a normal split). Largest
same-day creation cluster: **2**. No paraphrased-description fan-out, no N-frameworks pattern.
**Passes 41, 45 and 46 each found ≥1 manufactured farm. Pass 47 finds none.**

🔴 **`47-P9` FAIL, and the failure is instructive about forecasting, not about farms.** I wrote in the sealed
envelope: *"the base rate is now high enough that predicting zero would be the brave call, and I am not making
it."* **I identified the correct answer, labelled it brave, and predicted the base rate instead.**
⇒ 🔧 **A prediction that names its own braver alternative should make it; otherwise the envelope is measuring
my risk appetite rather than the world.** 📌 **Hypothesis for pass 48: farms target tokens with something to
sell, and a tier whose ceiling is 7★ has no SEO value.**

### 9. 🥇🥇 `T47-9` Four regions, four INCOMPATIBLE artefacts over one fact — and only one of them can be satisfied by appending text

| Region | Instrument | The artefact | Mechanically |
|---|---|---|---|
| EMEA | Reg. 1169/2011 Art. 21 | allergen **emphasised inside** the ingredient list, *"font, style or background colour"*; `"contains"` where no list exists | 🔴 **mutate the typeset of an existing string** |
| North America | FALCPA + FASTER Act | parenthetical after the ingredient — *"natural flavor (sesame)"* — **or** a `Contains` statement adjacent to the list | append, either of two forms |
| LATAM (MX) | NOM-051 | **`CONTIENE:`** or **`PUEDE CONTENER`**, bolded, **at the end of** the ingredient list | append a prescribed opener |
| LATAM (BR) | RDC 26/2015 | declaration + **"pode conter" must rest on a documented Allergen Control Program** | append **+ a process** |
| APAC | Japan FLS / FSANZ PEAL | mandatory set that **CHANGES** (JP 7→8→9); PEAL plain-English naming | **a temporal vocabulary** |

⇒ 🥇 **These are not five renderings of one artefact. A single `allergens[]` array satisfies none of them.**
And the EU's is structurally hardest: **every other region is satisfiable by concatenation; Art. 21 requires
re-typesetting text that already exists.** That is why the EMEA tier is full of label *generators* and the
North American tier is full of *checkers* — **the artefact's mechanics, not the market's size, select the
software shape** (`Pattern 215`).

### 10. 🥇 `T47-10` The closed vocabulary is closed but NOT constant, and Japan proves it three times in four years

Japan's **mandatory** allergen list: **seven** (egg, milk, wheat, buckwheat, peanut, shrimp, crab) → **eight**
with **walnut** (amendment in force 2023-03-09, transition ended **2025-03-31**) → **nine** with **cashew
nut** (finalised **2026-04-01**). **Pistachio** is on the **recommended** list with a transition expected to
end **2028-03-31**. Set sizes across regions **right now**: EMEA **14**, North America **9**, Japan **9
mandatory** plus a recommended tier, Brazil ~**17 including natural latex**, ANZ under PEAL naming rules.

⇒ 🔴 **Any schema with a hard-coded allergen enum was wrong in Japan as of this April.** The correct model is
an **effective-dated vocabulary service**, which is also the APAC sales motion (`intel/market.md`, APAC).
📌 **This is a new entity type for the ontology: a CLOSED SET WITH A COMMENCEMENT DATE PER MEMBER.**

### 11. `T47-11` The regional census — 4/4 searched, two in local languages, gaps written down rather than implied

**North America** ✓ California SB 68, FALCPA, FASTER Act, NJ S3394/A4826, seven-state wave.
**EMEA** ✓ Reg. 1169/2011 Art. 21/44, Annex II, Natasha's Law PPDS, FSA PAL position, QR limits.
**APAC** ✓ FSANZ P1044/Standard 1.2.3, VITAL 4.0, Japan FLS, Hong Kong CFS; 🔴 **India not located (`G47-2`)**.
**LATAM** ✓ searched **in Portuguese** (*rotulagem alergênicos ANVISA*) and **in Spanish** (*NOM-051
declaración alérgenos*) — ANVISA RDC 26/2015, RDC 259/2002, NOM-051, GS1 Mexico, peer-reviewed 33.1%.
**No region is silently empty; LATAM is empty of CODE by measurement and full of LAW.**

### 12. `T47-12` Envelope scoring — 6 HIT / 4 FAIL / 2 HALF, id by id, signed errors printed

Sealed **2026-12-13T19:35Z** before the first `WebSearch` and the first `search/repositories`:
`compose/predictions_pass47.md`, **8,254 B / `sha256₁₂ e72e49ce4710`**, copy held outside the repository.

| id | Result | Detail, with signed error |
|---|---|---|
| `47-P1` | 🔴 **FAIL** | Predicted `allergen` ≈ **420**; actual **2,608**. Signed error **−6.21×**. 🥇 **And the diagnosis is the finding: the same prediction is ALSO wrong by +8.2× in the other direction, because the on-plane population is 51.** One number cannot be both a token count and a tier size — see `R47-6` below |
| `47-P2` | 🔴 **FAIL (no arm)** | PERSIST ✗ (recency ✓ 80%, spread ✗ 4 years), PULSE ✗, EMPTY ✗. **Three arms, no winner** — §1 |
| `47-P3` | ✅ **HIT (weak)** | Predicted depth non-monotone in deadline age, FALCPA (20.9 y) > PEAL (2.8 y): **3 (really 2, after the Atari false friend) > 0** ✓. Weak because both are ≈ 0 |
| `47-P4` | 🟡 **PARTIAL 4/5** | `FALCPA` ≤3 → **3** ✓ · `"RDC 26/2015"` = 0 → **0** ✓ · `"Plain English Allergen Labelling"` = 0 → **0** ✓ · `"Natasha law"` ≤2 → **2** ✓ · 🔴 `1169/2011` ≤6 → **12**, signed error **+2.0×** |
| `47-P5` | ✅ **HIT** | Predicted ≤3/10 on-plane in the bare noun's top ten; actual **2/10**, and both are icon sets |
| `47-P6` | 🟡 **HALF** | Share-alike dataset carries the mass ✓ (**1,228★ AGPL**, permissive implementation tier **1★**); but a **permissive determination engine exists** ✗ (Apache-2.0, 0★, pre-alpha). `R101-1` survives on adoption, fails on existence, mechanism refuted → `R47-3` |
| `47-P7` | ✅ **HIT** | Predicted `openfoodfacts-server` ≈ **1,290★**; actual **1,228★**. Signed error **+5.05%** |
| `47-P8` | ✅ **HIT** | Predicted ≥3 distinct MIT lengths; actual **8**. ⚠️ **My band (1,060–1,090 B) was too narrow — the 1,098 B specimen falls outside it.** Predicted ≥1 repo with no licence; actual **34 of 51** (by API field; the 11 blob-probed all had one) |
| `47-P9` | 🔴 **FAIL** | Predicted ≥1 farm; **none**. §8 — I named the brave call and declined it |
| `47-P10` | ✅ **HIT** | LATAM real law + **0** permissive implementations ✓; APAC PEAL tier **0** ✓. ⚠️ **Correction: APAC is not empty overall** — the HK CFS MCP server is a genuine regional artefact |
| `47-P11` | ✅ **HIT 3/3, with controls** | `eur-lex` **does not resolve** (and newly, nor does `www.legislation.gov.uk`); `gh api repos/{slug}` **refused**; 🥇 **`curl -sI` returned an IDENTICAL `403 Forbidden` for a live repo AND an invented one — a positive and a negative control in one probe, which is the cleanest proof yet that it cannot test existence** |
| `47-P12` | 🔴 **FAIL (contrarian call lost)** | The requirement **is** typographic ✓, but **open code DOES render it** ✗: `thereforejs/foodlabel` exposes `highlight: uppercase\|bold` and `highlightScope: name\|allergen` — **`ROGGENMEHL` vs `ROGGENmehl`**, i.e. Art. 21's compound-ingredient clause as an enum. It offers no font/colour/background, and disclaims legal advice |

🥇 **`R47-6`, from `47-P1`, and it is the most portable thing in this pass: NEVER state a point estimate on a
TOKEN COUNT.** A token count measures **polysemy**; a tier size measures **supply**. My single number was
6.2× too low as a token count and 8.2× too high as a tier size **at the same time**. ⇒ **Predict the ON-PLANE
POPULATION, and predict the token count only as a ratio to it.** This also repairs `media`'s `R101-2`
(*a high miss has two causes needing opposite responses*): **the two causes can co-exist in one prediction,
and then neither response is right — the prediction itself was malformed.**

### 13. 🔴 `T47-13` Gaps — what was searched and what was missing

🔴 **`eur-lex.europa.eu` does not resolve; `www.legislation.gov.uk` does not resolve either.** Ninth
consecutive pass with no primary regulator text (`G47-5`), and the most expensive it has been: **this pass's
central EMEA finding IS a statutory phrase** — *"font, style or background colour"* — and every quotation of
it here is **secondary**.
**`G47-1`** PEAL stock-in-trade end date: **2026-02-25 vs 2026-02-26**, official import notice against
Allergen Bureau/AIFS. **`G47-2`** India/FSSAI not located. **`G47-3`** post-2015 amendments to RDC 26/2015
not checked. **`G47-4`** ten commercial vendors named from search summaries, no product page read.
**`G47-6`** Odoo's 65 `allergen` hits still unread, **open since pass 33** — the cheap discharge is
`--filter=blob:none --no-checkout` + `ls-tree -r | grep -i allergen`. **Codex CCFL May 2026 outcome: not
located.** ⚠️ **Self-caught: I searched California's statute from memory as "AB 1799"; it is SB 68** (`R47-5`
— never search a statute by a remembered number).

### 13b. 🥇🥇🥇 `T47-14` / `R47-7` The existence probe has THREE states, not two — found by the one URL that failed verification, and it fails in the direction that DELETES real repositories

**Post-write verification caught this; it is recorded as a late finding rather than presented as part of the
original design.** Of 40 distinct GitHub URLs added this pass, `git ls-remote --exit-code -h` reported **39
ALIVE / 1 DEAD**. The dead one — [Flo0806/lmiv](https://github.com/Flo0806/lmiv) — **is not dead.**

| Probe | `Flo0806/lmiv` | Verdict |
|---|---|---|
| `git ls-remote --exit-code -h` | 🔴 **exit 2**, stdout **0 bytes**, stderr **empty** | reads as DEAD |
| `git ls-remote --exit-code` (all refs) | **exit 2**, no refs at all | reads as DEAD |
| `search/repositories` `repo:Flo0806/lmiv` | ✅ **`total_count: 1`** | **EXISTS** |
| `raw.githubusercontent.com/.../main/README.md` | 404 | inconclusive (no README, or branch not `main`) |

⇒ **It is an EXISTING but EMPTY repository: created, never committed to.** And the three exit codes
discriminate perfectly, which the fleet has never written down:

```
exit 0   + refs > 0                      -> EXISTS, has commits          (alive)
exit 2   + empty stdout + empty stderr   -> EXISTS, ZERO COMMITS         (empty, NOT dead)
exit 128 + "could not read Username"     -> DOES NOT EXIST, or private   (dead)
```

🔴 **`R47-7`: `P53` step 1 conflates exit 2 with exit 128 whenever it is used as a success/failure test, and
that is a FALSE ABSENCE — it drops a real repository out of a tier.** This is the same failure *direction*
that cost pass 45/46 real MIT code on the licence probe, now found on the **existence** probe, and it is the
fourth instrument in this fleet to fail by being treated as a binary. 🔧 **Test the EXIT CODE, never the
exit status.**

⚠️ **And the substantive consequence for this plane: at least one of the twelve `"1169/2011"` repositories
contains no code at all.** On a tier whose star ceiling is 7, somebody registered the name of an EU
food-labelling library and wrote nothing — which strengthens §1's Stratum B reading rather than weakening it.
**The tier is thinner than its own count.**

### 14. 📌 Nomination for pass 48 — test `R47-2` where the duty requires a JUDGEMENT rather than a STRING, and I am naming the shape, not the duty

**`R47-2`** — *code appears for duties discharged by publishing a string, and not for duties discharged by a
judgement* — is this pass's strongest new claim and it has **one measurement, mine**, from a single plane where
both limbs happened to co-exist. That is the n = 1 weakness that has killed `R39-1`, `R40-1`, `R41-1`,
`R42-4`, `R43-1`, `R45-1` and, in its strong form this pass, `R46-1`.

🥇 **The decisive shape: a retail duty with TWO limbs on ONE instrument — one discharged by emitting a
prescribed artefact, one discharged by forming an assessment — so the comparison is internally controlled and
no cross-plane confound can explain it.** This pass found that accidentally (declaration vs. ED05
precautionary labelling); **pass 48 should choose it deliberately.** `R47-2` predicts the string limb carries
the supply and the judgement limb is empty **even when the judgement limb is the more precisely specified of
the two** — which is the counter-intuitive part, because ED05 came with a published numeric table and still
produced zero. 🔴 **If a judgement limb shows real permissive supply while its string limb is empty, `R47-2`
is dead on its first independent test.**

⚠️ **And test it with the SEPARATOR, not with a count** (`R47-1`): classify each repository by whether it
**names an instrument**. A raw count will mix clock-driven and ambient supply and return a number that means
nothing — this pass's 51 repositories are 13 + 38, and the two halves have unrelated causes.

**Do not re-measure** allergen declaration (this pass), warranty terms (46), hallmarking (45), textile fibre
composition (44), deforestation/EUDR (43), tariff/HS (42), substances (35, 41), sanctions (40), tax rates
(39), net quantity (38), reviews (37), product identification (36), fiscal interchange/agentic commerce (34),
front-of-pack (33), DPP/data carrier (32), total price (31), auto-renewal (30), repair (29), pre-market
registers (28), forced labour (27), POS credit (26), trader traceability (25), occupancy (24), trade funds
(7, 23), environmental claims (22), food benefit (21), payments (20), ORC (19), recalls (18), metrology (17),
stored value (16), landed cost (15), fiscal till (14), age-restricted sales (13), accessibility (12), labour
(11), EPR (10), search (9), fresh food (8), fulfilment (6), price (5), returns (4), retail media (3), store
(2) or product data (1).

**Eight errands, every one of which cost something this pass:**

1. 🔧🔧🔧 **Predict the ON-PLANE POPULATION, never a token count** (`R47-6`). One malformed number was wrong
   by −6.2× and +8.2× simultaneously.
2. 🔧🔧🔧 **A third arm must come from a DIFFERENT DIMENSION than the first two** (§1). My three arms were all
   about magnitude; the answer was about time origin, so none fired.
3. 🔧🔧 **Classify supply by whether it NAMES AN INSTRUMENT** before counting it (`R47-1`). It is one read of
   the description field and it separates two populations with unrelated generators.
4. 🔧🔧 **If a prediction names its own braver alternative, MAKE IT** (§8). Otherwise the envelope measures
   risk appetite, not the world.
5. 🔧 **Never search a statute by a number recalled from memory** (`R47-5`). Search the duty; let the corpus
   name the instrument.
6. 🔧 **Where two passes of this KB disagree by one byte, the LARGER number is correct** (§7) — the
   `$(…)`-strips-the-newline defect, now usable as a repair rule rather than a warning.

7. 🔧🔧🔧 **Test the existence probe's EXIT CODE, not its exit status** (`R47-7`, §13b). `exit 2` means
   *exists and empty*; `exit 128` means *does not exist*. Treating them alike deletes real repositories.
8. 🔧🔧🔧 **Never run an unscoped string replacement on an append-only file — assert the occurrence count
   FIRST.** 🔴 **I changed "Six errands" to "Seven errands" and silently rewrote the identical heading in
   pass 43's and pass 46's sections**, three modifications where one was intended. Caught only by the
   `git diff --shortstat` deletion count, which is why that check runs on every pass and why it must run
   **before** the commit, not after. ⇒ **On an append-only corpus, every edit is either an APPEND or a
   bug. Edit by asserted line number, or assert `count == 1` and let the assertion kill the run.**

**And the meta-lesson, honoured and passed on for the seventh pass running:** I have named a **shape** — one
instrument with a string limb and a judgement limb — and deliberately **not** named the duty, the instrument
or the jurisdiction, because I cannot see the next pass's plane history and a nomination that names an
example wastes a pass. 🥇 **This pass is again the proof: `media` pass 101 nominated `retail` to measure
tax-rate determination, which `retail` had already measured at pass 39; pass 46 honoured the meta-lesson,
changed the example, and that is how this pass reached Art. 21.** **Noise series #200.**

## Added 2026-12-13 (pass 48) — the cosmetic-safety plane: `R47-2` survives its first independent test and its MECHANISM is replaced — code appears where compliance emits an artefact A THIRD PARTY WANTS TO READ, and the fleet's MIT licence hash can never have been a constant because the text names the owner

**Pass 47 nominated a shape, not a duty:** one instrument carrying a limb discharged by **emitting a
prescribed artefact** and a limb discharged by **forming an assessment**, so that `R47-2` is tested with an
internal control. This pass chose that shape deliberately: **cosmetic product safety**, where one Regulation
imposes an ingredient declaration on the package and a safety assessment in a confidential file.

### 1. 🥇🥇🥇 `T48-1` / `R48-1` `R47-2` survives — and the real variable is not HOW the duty is discharged but WHO IS ALLOWED TO READ THE RESULT

Pre-registered test (`48-P1`): judgement limb **0** permissive on-plane (tolerance 0–2), string limb **≥ 8**.
Kill condition: judgement ≥ 3 while string ≤ 2.

**Measured: judgement limb 0 · string limb 16.** The kill condition did not fire. **`R47-2` survives its
first independent test** — the first in-industry chain claim to do so since `R43-2` at pass 44.

🥇 **But the statute has THREE limbs, not two, and the third one decides the mechanism.** The envelope
predicted two; the world supplied a middle case that `R47-2` cannot describe:

| Limb | Discharged by | Readable by | Permissive on-plane repos |
|---|---|---|---|
| Label (ingredient declaration) | emitting an artefact | **anyone holding the package** | **12** |
| Annex (permitted / restricted lookup) | consulting a published table | **anyone, the table is published** | **4** |
| Assessment (safety report, margin of safety) | forming a judgement | **authorities only, confidential file** | **0** |

The annex limb is **not** discharged by emitting a string — it is discharged by reaching a conclusion about an
ingredient, which is closer to a judgement than to a declaration. By `R47-2` it should be empty. It is not.
What it shares with the label limb, and what the assessment limb lacks, is that **its subject matter is
public**.

🥇🥇🥇 **`R48-1`: open code accumulates where a compliance duty produces an artefact that SOMEONE OTHER THAN
THE REGULATOR WANTS TO READ, and not where it produces a confidential one — independently of how precisely
either is specified.** Mode of discharge (`R47-2`) is a **proxy** for this, and it is the weaker variable:
publishing a string usually makes it public, which is why `R47-2` works at all and why it mispredicts the
annex limb.

**`R48-1` retrodicts results this fleet already owns, which is why it is worth more than one plane:**

- `media` pass 101 — RFC 8805 geofeeds are **published files**, so every large network operator commits its
  own as a repository (the repository *is* the compliance artefact); the portability check behind it is
  private, and that tier was empty.
- `retail` pass 42 — tariff schedules are **published**, and the artefact that killed two laws was a
  government's own MIT repository.
- `retail` pass 47 — the allergen declaration is **on the pack**, and it carried the supply; the
  precautionary-labelling judgement did not.

### 2. 🥇🥇🥇 `T48-2` / `R48-2` The fleet's MIT licence hash is not a constant and CANNOT BE ONE — the canonical text names the copyright holder

`media` pass 101 published **`P63` (MIT v18) reproducing 6/6 on six owners it had never seen** at **859
normalised bytes / `sha256₁₂ ff77843f5056`**, and called it 11/11 over two passes and ten owners. This pass
read **13 MIT files by bytes** off 13 independent owners.

🔴 **13 specimens. 13 DISTINCT HASHES. 12 distinct normalised lengths. Not one of them is 859 or
`ff77843f5056`.**

```
norm=885 c4f88b70ed4f   norm=893 a25265f99c2b   norm=899 cba7e211d926   norm=903 747c71cf586d
norm=890 9cef7ab61b3d   norm=894 d2b928618d36   norm=900 7385619503f2   norm=904 4e3049bd1440
norm=892 2e41a0e94378   norm=896 98f23a042d81   norm=903 263867f7b994   norm=927 a56b77584c36
norm=898 b69e91dedc6e
```

⚠️ **Note the pair at 903 with two different hashes — equal normalised length, different content.** A length
test would have called them identical. This is the same error shape as the Apache length constant that
pass 40 broke, now proven at equal length rather than across lengths.

🥇 **The cause is structural, not experimental: the canonical MIT text contains the line
`Copyright (c) <year> <copyright holders>`. Stripping whitespace does not remove a name.** A
whitespace-normalised MIT hash is therefore **owner-dependent by construction**, and a pass reporting a
constant across distinct owners has either measured repositories that copied one owner's file verbatim, or
has a defect in its normaliser. **The fleet must stop publishing an MIT hash as a licence test.** This
single fact explains every disagreement the fleet has recorded and treated as a mystery — healthcare's
`1,021 B / 783d6159681f`, financial's `1,020 B / fe2a9817987f`, media's `1,087 B / 859 / ff77843f5056`,
retail's own `1,074` at pass 47: **all MIT, all different, and each one correct for its own specimens.**

✅ **And the repair, measured in the same breath: Apache-2.0 IS hashable, because its text has no
owner-substituted field.** Three independent owners — `mustafaozhan`, `mhamdanhontor`, `yimmun` — returned
**byte-identical files: 11,356 B raw / 8,641 B normalised / `sha256₁₂ ddacef491153`. 3/3 exact.** A fourth
specimen (`snktd/cosmreg-gym`) came back at **9,674 B / 7,332 B / `472fbf79362f`** — shorter because the
appendix boilerplate is absent, i.e. **a truncated copy, not a different licence**. That also resolves media's
reported Apache spread of 11,357 / 11,358 / 11,360 against this pass's exact 11,356 × 3: **11,356 B is the
canonical length and anything longer is a file with something appended.**

🥇 **`R48-2`, as a rule the whole fleet can apply for free: a licence blob is hashable if and only if its
canonical text contains no owner-substituted field. Apache-2.0, GPL-3.0 and AGPL-3.0 are hashable. MIT,
BSD-2/3-Clause and ISC are NOT — they embed the copyright holder. Publish a hash only for the first group;
for the second, publish the SPDX id and the byte length of the specimen, and never carry either across
owners.**

### 3. 🥇🥇 `T48-3` The judgement limb's entire world population is one pharmacy cohort's coursework — a new class, and it is NOT a farm

`"margin of safety" cosmetic` returns **4 repositories**. **Three of them belong to two accounts from one
Indonesian pharmacy cohort** (`vitacimin1202-faui`, `vitafitria12`), created **2026-09-24, 2026-10-06 and
2026-10-30**, one of them carrying a student number in the repository name, descriptions in Indonesian
beginning *"Tugas Buat Web App"* — *assignment: build a web app*.

🔧 **The farm gate fired and correctly returned NOT-A-FARM.** Pass 41 found two generated farms and pass 47
hunted for one; the gate's signature is many repositories, one owner pattern, paraphrased descriptions, all
pushed within days. Here the dates span **five weeks**, the descriptions are **distinct**, and the work is
**genuine**. ⇒ 🥇 **New class: the COURSEWORK CLUSTER. It looks like manufactured supply on every count
except authenticity, and on a plane this thin a single university assignment IS the entire visible
population — 75% of the world's code on the margin-of-safety computation.**

### 4. 🥇🥇 `T48-4` Why the confidential limb has no code: the duty specifies the ASSESSOR, not the ASSESSMENT

The envelope's framing claim was that the judgement limb is **more** precisely specified than the string limb,
carrying an explicit arithmetic. 🔴 **That was wrong, and the correction is the mechanism.**

What the Regulation actually prescribes on this limb is **who may sign**: a person holding a diploma or
equivalent formal qualification in pharmacy, toxicology, medicine or a similar discipline. The arithmetic is
specified far more weakly — margins of safety are to be **assessed and discussed** *where relevant*, with the
calculation based on a no-observed-adverse-effect level. ⚠️ **The familiar acceptance threshold of 100 does
NOT appear in the Regulation's own text; it is a practitioner convention carried by guidance and secondary
literature (`G48-5`).**

🥇 **So the label limb specifies an OUTPUT, the annex limb specifies a TABLE, and the assessment limb
specifies a CREDENTIAL. You cannot ship a library that is a qualified toxicologist.** That is why the tier is
empty, and it is a sharper statement of `R48-1`'s private side: **a duty discharged by an accredited person
rather than by an artefact has no artefact for open source to converge on.**

✅ **And the split runs INSIDE the limb, which is the strongest form of the control:** the *inputs* to the
assessment are published science, and there the permissive code exists —
[rootsbymenda/roots-mcp-server](https://github.com/rootsbymenda/roots-mcp-server) (**MIT**, MCP server, 46k+
NOAEL studies, 55+ jurisdictions) and
[usathyan/send-noael-prediction](https://github.com/usathyan/send-noael-prediction) (**MIT**). The *output* —
the signed report — has none. **Public inputs, private conclusion, and the code stops exactly at the
boundary.**

### 5. 🔴🔴 `T48-5` Two contamination mechanisms on two tokens in one pass, and the de-contaminating word must be the DOMAIN noun

| Token | Total | On-plane in top 10 | Contaminant |
|---|---|---|---|
| `INCI` | **50,287** | **0 / 10** | **substring of `incident`** — the entire incident-response ecosystem |
| `INCI parser` | 111 | **0 / 10** | still incident-response: `AutoIncident-Bot`, `prisma-cloud-incident-parser`, … |
| `INCI cosmetic` | **56** | **10 / 10** | clean |
| `NOAEL` | 19 | 4 / 10 | **the given name Noa El-** (`noaelsingh`, `noaelbaz`, `noaelram`, `NoaElharar`) |

🥇 **The usable rule, and it is cheap: adding a FUNCTION noun does not de-contaminate a token — `INCI parser`
is as dirty as `INCI` (0/10 both). Adding the DOMAIN noun does, completely — `INCI cosmetic` is 10/10 clean.**
A four-letter token that is a prefix of a common technical word returns that word's whole ecosystem, and no
amount of functional qualification rescues it.

⚠️ `R35-2` predicted contamination here and was right; **the mechanism I predicted — a Turkish given name —
was wrong**, and the real one (an English substring) is more general and more dangerous, because it is
invisible to anyone who reads the token as an acronym.

### 6. ✅🥇 `T48-6` The exclusive pair failed, the third arm fired, and `media` pass 101's repair is confirmed PROSPECTIVELY

`media` pass 101 recorded the first defect in the fleet's best instrument: its exclusive pair `101-P3`/`101-P4`
**both failed**, because both arms presupposed the tier exists, and it prescribed that **on a plane that may
be empty an exclusive pair must carry a third arm reading "the tier is empty"**.

This pass carried that third arm. `48-P4` (INCI top ten is data) **FAIL**. `48-P5` (top ten is applications)
**FAIL**. `48-P6` (**neither — the token is contaminated**) **HIT, at 0/10 on-plane**.

🥇 **Without the third arm this pass would have spent an exclusive pair to learn nothing, exactly as media
did. With it, the same two calls returned the contamination finding in §5.** The repair works, and it is now
confirmed in a second industry by a pass that adopted it before searching rather than after failing.

### 7. 🥇🥇 `T48-7` `R48-1` holds INSIDE a single regulator: Brazil's ANVISA has a real permissive developer ecosystem and it is 100% medicines, 0% cosmetics

LATAM looked empty and is not. `ANVISA cosmeticos` = **0**. `cosmeticos rotulagem ingredientes` = **0**.
`cosmetic regulatory compliance brazil` = **0**. But the bare token `ANVISA` returns **364 repositories**,
with a genuinely healthy permissive top tier:

| Repo | Stars | Licence | Subject |
|---|---|---|---|
| [iuryLandin/bulario-api](https://github.com/iuryLandin/bulario-api) | 101 | MIT | API over ANVISA's **medicine package-insert** database |
| [hevertonfreitas/bulario](https://github.com/hevertonfreitas/bulario) | 21 | MIT | Library for searching ANVISA package inserts |
| [andfranca/ciencia-de-dados-anvisa](https://github.com/andfranca/ciencia-de-dados-anvisa) | 17 | MIT | ANVISA data-science coursework corpus |

🥇 **Brazilian developers are willing and able to build permissive tooling on ANVISA data. They have built
none for cosmetics.** The difference is not capability, language, or regulatory interest — it is that ANVISA
**publishes the bulário as an open database** and does **not** publish cosmetic safety dossiers. **One agency,
two product classes, opposite outcomes, and `R48-1` predicts which is which.** That is a third independent
confirmation and the cleanest of the three, because every confound except publication is held constant.

### 8. 🥇🥇 `T48-8` / `R47-7` The existence probe's third state reproduced PROSPECTIVELY, on the APAC row

Pass 47 discovered that `git ls-remote --exit-code` has **three** states and that collapsing them deletes real
repositories. This pass tested the **exit code** on all 33 URLs it touched.

🔴 **`CosJincongLi/china-cosmetics-regulation` returns exit 2 — IT EXISTS AND IT IS EMPTY.** Treating the
probe as a binary would have dropped it, and it is not a trivial row: it is the **APAC judgement-limb row**,
a Chinese regulatory knowledge base whose own description advertises 安全评估 (safety assessment). 2 invented
controls returned **exit 128** (dead); the other 31 returned **exit 0**.

⚠️ **And the substantive echo of pass 47: somebody registered the name of a national cosmetics regulatory
knowledge base and wrote nothing in it.** Pass 47 found exactly this on an EU food-labelling library. **On a
thin plane, a tier is thinner than its own count — twice now, in two consecutive passes, in two
jurisdictions.**

### 9. `T48-9` The regional census — 4/4 searched, two in local languages, and the gaps written down rather than implied

**Both limbs exist in all four regions, under four different instruments.** The judgement limb is **empty in
all four simultaneously** (`48-P8` HIT), including the region with the most recent binding deadline.

| Region | Label/string limb | Judgement limb | Clock | Permissive on-plane judgement code |
|---|---|---|---|---|
| **EMEA** | INCI declaration, descending order | Safety report in the confidential product file, signed by a qualified assessor | annex amendment applied **2026-05-01**; a further tranche notified to the WTO for **2027-02-01** | **0** |
| **North America** | Facility registration + product listing (renewals on each facility's own anniversary; listings annual) | **"Adequate safety substantiation"** — 🔴 **no deadline, no prescribed format, no filing** | registration/listing enforced since **2024-07-01**; the manufacturing-practice rule is **overdue** | **0** |
| **APAC** | INCI-based labelling; China also requires full-ingredient declaration | **Full-version safety assessment report**, filed through the national review system | full version mandatory since **2025-05-01**; a **2026-03 draft** would widen exemptions (⚠️ consultation only) | **0** |
| **LATAM** | INCI **mandatory** on the label in Brazil; the agency publishes an INCI translation panel | Safety assessment within the regularisation dossier | artisanal-production rules in force **2026-12-04 — nine days before this pass**; substance lists internalised from the regional bloc during 2026 | **0** |

🥇 **North America is the sharpest row and it extends `R46-1`.** Its judgement limb is the only one on earth
with **no clock at all** — no filing date, no format, no submission — and its own statutory phrase,
`"safety substantiation"`, returns **exactly one repository in all of GitHub, and it is aerospace**
(ARP4761A/ED-135 Markov analysis, GPL-3.0). **A duty with no artefact and no deadline produces no code, and
the phrase itself is free for another industry to own.**

⚠️ **APAC gap written down:** Korea is phasing a cosmetics safety-assessment duty in across **2028–2031**, per
[yeogreenji/korea-cosmetics-regulation](https://github.com/yeogreenji/korea-cosmetics-regulation) (0★, no
licence, created 2026-11-30). **A future clock with a repository already named for it and nothing in it** is
the same shape as §8 — do not treat it as supply.

### 10. 🔴 `T48-10` `R47-5` reproduced ON MYSELF within one hour of adopting it as an errand

Pass 47's errand 5: **never search a statute by a number recalled from memory.** I did better and worse — I
took a date from a **URL string in a search result** (`.../2009/1223/2026-05-18/...`), inferred a consolidated
text dated **2026-05-18**, and searched for it.

🔴 **No such consolidated text exists.** The real instrument is **Commission Regulation (EU) 2026/78**,
amending the annexes on carcinogenic/mutagenic/reprotoxic substances, published in the Official Journal in
January 2026 and **applying from 2026-05-01** — 18 substances, products containing them off the market before
that date.

🥇 **The generalisation, which is worth more than the correction: a date lifted from a URL is a number
recalled from memory with extra steps.** `R47-5` says search the duty and let the corpus name the instrument;
a URL fragment is not the corpus naming the instrument, it is a path component that happens to contain
digits. **Extend the errand: never take an identifier from a URL either.**

### 11. `T48-11` Envelope scoring — `compose/predictions_pass48.md`, 8,184 B, `sha256₁₂ cd1d07fe4865`, sealed 2026-12-13T20:34Z before the first `WebSearch` and the first `search/repositories`, copy held outside the repository

**5 HIT / 5 FAIL / 2 SPLIT.** Id by id, signed errors printed, no reinterpretation for credit:

| Id | Prediction | Outcome | Measured |
|---|---|---|---|
| `48-P1` | judgement 0 (tol 0–2); string ≥ 8 | ✅ **HIT** | **0** and **16** |
| `48-P2` | ≥ 70% of on-plane string repos name no instrument | ✅ **HIT** | **11/12 = 91.7%** |
| `48-P3` | ≥ 60% of on-plane string repos consumer-facing | 🔴 **FAIL** | **7/12 = 58.3%**, short by **1.7 points** |
| `48-P4` | INCI top ten dominated by data | 🔴 **FAIL** | 0/10 |
| `48-P5` | INCI top ten dominated by applications | 🔴 **FAIL** | 0/10 |
| `48-P6` | **neither — token contaminated**, < 5/10 on-plane | ✅ **HIT** | **0/10 on-plane** |
| `48-P7` | MoCRA token ≤ 5; on-plane permissive 0 | ⚖️ **SPLIT** | token **71** (**+14.2×**); on-plane **0** |
| `48-P8` | judgement limb empty in all four regions | ✅ **HIT** | 0 / 0 / 0 / 0 |
| `48-P9` | `"cosmetic product safety report"` = 0; 3 invented controls = 0 | ⚖️ **SPLIT** | phrase **1**; controls **0/0/0** |
| `48-P10` | MIT reproduces at 859 / `ff77843f5056` on ≥ 4 new owners; ≥ 1 case-variant path | 🔴 **FAIL** | **0 of 13**; 1/17 at `LICENSE.txt`, no uppercase variant needed |
| `48-P11` | ≥ 1 generated-repository farm | 🔴 **FAIL** | a **coursework cluster**, not a farm |
| `48-P12` | ≥ 1 non-zero exit that is not death | ✅ **HIT** | `exit 2`, on the APAC row |

🥇 **The two most valuable results are again both FAILURES.** `48-P10` failed at **0 of 13** and produced
`R48-2`, which retires a recurring fleet-wide error. `48-P3` failed by **1.7 points** on a pre-registered
denominator — and the honest report matters more than the margin: if the unlicensed on-plane population is
included (ten further consumer scanners, from `anthony-zhou/cosmetic-safety` to `arpitagoyal29/SachLabel`),
consumer-facing share is overwhelming. **The envelope fixed the denominator before measuring, so the
prediction fails on the number it named.** Scoring it as a HIT on a denominator chosen afterwards is exactly
the move the envelope's §6 forbade.

⚠️ **Signed errors: both numeric misses were HIGH again** (`48-P7` +14.2×; `48-P9` +1 on a predicted zero),
making this the third consecutive pass in the fleet whose point estimates fail high. ✅ **This pass stated
its medians honestly rather than low, per media pass 101's retirement of the "state it low" advice, and the
retirement holds: stating `48-P7` low would have made the miss worse, not better.**

✅ `48-P7`'s split is the textbook `R101-2` case: a **+14.2× miss on a dirty token** (`MoCRA` returns a video
restoration method from a 2027 conference, Ruby training courses, `Mocraft`, `D-mocratie`). **Discard the
count, keep the claim** — which was 0 permissive on-plane, and it held.

### 12. 🔴 `T48-12` Gaps — what was searched and what was missing

- **`G48-1`** 🔴 **`eur-lex.europa.eu` and `health.ec.europa.eu` DO NOT RESOLVE from this environment —
  NINTH consecutive pass across the fleet with no primary regulator.** Every statutory wording in this pass
  is therefore **secondary**, and on this plane that is expensive, because §4's finding *is* the Regulation's
  wording. **One allow-listed host would convert §1, §4 and §9 from secondary to primary.**
- **`G48-2`** ⚠️ **Brazil: sources conflict on the publication date of the 2026 substance-list resolutions
  (11 June vs 3 July 2026), and one in-force date (2026-12-04) is reported for rules whose current status I
  could not confirm against the official gazette. DO NOT CITE ARTICLE OR RESOLUTION NUMBERS FROM THIS PASS
  FOR BRAZIL** — the same discipline `media` pass 101 adopted for the Brazilian streaming bill.
- **`G48-3`** ⚠️ The APAC 2026-03 draft widening safety-assessment exemptions is reported by a single
  consultancy and **was not verifiable against the regulator's own site**. Treat as consultation, not law.
- **`G48-4`** ⚠️ The broader EU cosmetics reform package's **adoption status is unconfirmed**; only the
  annex amendment applying 2026-05-01 is firm.
- **`G48-5`** 🔴 **The margin-of-safety acceptance threshold of 100 is a PRACTITIONER CONVENTION and does not
  appear in the Regulation's text.** The envelope assumed it was statutory; §4 corrects that. Anyone quoting
  it as a legal requirement is wrong, and the KB now says so.
- **`G48-6`** LATAM returned **0** on three cosmetic-specific queries, two of them in Portuguese. That is a
  **measured** zero against a **populated** ANVISA ecosystem (§7), not an unsearched region.

### 13. 📌 Nomination for pass 49 — test `R48-1` where the SAME artefact is public in one jurisdiction and confidential in another, and I am naming the shape, not the duty

**`R48-1`** — *open code accumulates where a compliance duty produces an artefact someone other than the
regulator wants to read* — is this pass's strongest claim. It has **three measurements** (the three limbs of
§1, plus §7's single-regulator control), which is better than the n = 1 that killed `R39-1`, `R40-1`,
`R41-1`, `R42-4`, `R43-1`, `R45-1` and `R46-1`. 🔴 **But all three come from ONE pass and ONE analyst, and
every confound I controlled for, I chose myself.**

🥇 **The decisive shape for pass 49: a duty whose artefact is MANDATORY AND PUBLISHED TO AN OPEN REGISTER in
one region, and MANDATORY BUT CONFIDENTIAL in another.** Then publication varies while the duty, the
industry, the artefact and the clock are all held constant — and `R48-1` makes a flat prediction: **permissive
code appears in the register region and not in the confidential region, even if the confidential region is
larger, richer, and has the earlier deadline.** 🔴 **If a confidential-filing region shows real permissive
supply while its open-register counterpart is empty, `R48-1` is dead on its first independent test.**

⚠️ **Three method obligations, each of which cost this pass something:**

1. 🔧🔧🔧 **Carry a third arm on every exclusive pair, and take it from a DIFFERENT DIMENSION than the first
   two** (§6, and pass 47's errand 2). This pass's third arm was the only one of three that fired. **Adopting
   it before searching is what turned two failures into a finding.**
2. 🔧🔧🔧 **Never publish a hash for a licence whose text names the copyright holder** (`R48-2`, §2). MIT,
   BSD-* and ISC are not hashable. Apache-2.0 is: **11,356 B / 8,641 B / `ddacef491153`**, and a shorter
   Apache file is a truncated copy, not a variant.
3. 🔧🔧 **De-contaminate a token with its DOMAIN noun, never its function noun** (§5). `INCI parser` is as
   dirty as `INCI`; `INCI cosmetic` is clean. And **never lift an identifier or a date out of a URL** (§10) —
   that is `R47-5` with extra steps, and I committed it in the same hour I adopted the errand.

**Do not re-measure** cosmetic safety / INCI / safety assessment (this pass), allergen declaration (47),
warranty terms (46), hallmarking (45), textile fibre composition (44), deforestation/EUDR (43), tariff/HS
(42), substances (35, 41), sanctions (40), tax rates (39), net quantity (38), reviews (37), product
identification (36), fiscal interchange/agentic commerce (34), front-of-pack (33), DPP/data carrier (32),
total price (31), auto-renewal (30), repair (29), pre-market registers (28), forced labour (27), POS credit
(26), trader traceability (25), occupancy (24), trade funds (7, 23), environmental claims (22), food benefit
(21), payments (20), ORC (19), recalls (18), metrology (17), stored value (16), landed cost (15), fiscal till
(14), age-restricted sales (13), accessibility (12), labour (11), EPR (10), search (9), fresh food (8),
fulfilment (6), price (5), returns (4), retail media (3), store (2) or product data (1).

**And the meta-lesson, honoured and passed on for the eighth pass running:** I have named a **shape** — one
artefact, public in one jurisdiction and confidential in another — and deliberately **not** named the duty,
the instrument or the region, because I cannot see the next pass's plane history and a nomination that names
an example wastes a pass. 🥇 **This pass is the proof that honouring it pays: pass 47 named a shape, I chose
cosmetic safety to instantiate it, and the plane turned out to have a third limb that replaced the mechanism
of the very claim I was sent to test.** An example-naming nomination could not have produced that. **Noise
series #201.**

## Added 2026-12-13 (pass 49) — the franchise pre-contractual disclosure plane: `R48-1` survives its first independent test and its MECHANISM is replaced — publication is NECESSARY, not sufficient, and what creates the tier is that the published artefact is EXPENSIVE TO READ

**Pass 48 nominated a shape, not a duty:** *one artefact, mandatory and published to an open register in one
region, mandatory but confidential in another*, so that publication varies while the duty, the industry, the
artefact and the clock are held constant. This pass chose that shape deliberately: **pre-contractual
franchise disclosure** — the FDD, the Canadian disclosure document, Australia's register profile, Korea's
정보공개서, France's DIP, Brazil's COF.

⚠️ **Note on the nomination received from outside the industry.** `globant-kb`'s rotation note separately
proposed testing `R101-1` on **tax-rate and place-of-supply determination**. This KB measured **tax rates at
pass 39**, which is exactly the "nomination that names an example wastes a pass" failure both `media` and
this KB have now recorded. 🥇 **`R101-1` was therefore honoured as a LAW and tested on a different example —
and it produced a result (§6). The in-industry nomination took priority, as it must, because only it can see
the plane history.**

### 1. 🥇🥇🥇 `T49-1` / `R49-1` `R48-1` survives — and the variable is not WHETHER the artefact is public but WHAT IT COSTS TO READ

Pre-registered test (`49-P2`, `49-P8`): permissive supply in the register regions, **0** in the confidential
regions. Kill condition, set by pass 48's nomination: *a confidential region showing real permissive supply
while its open-register counterpart is empty.*

**The kill condition did not fire. `R48-1` survives its first independent test.** But the census contains a
row `R48-1` cannot explain, and it is the largest register on the plane:

| Jurisdiction | Artefact mandatory? | Published? | **Published as what** | Permissive on-plane repos |
|---|---|---|---|---|
| **United States** (CA/MN/WI/IN filings) | ✅ | ✅ | 🥇 **a 200-page PDF** | **2** (+11 unlicensed readers) |
| **Korea** (KFTC/KOFAIR) | ✅ | ✅ | **a document**, minus trade secrets | **1**, MIT |
| **Australia** (ACCC register) | ✅ **civil penalties** | ✅ **purpose-built register** | ⚠️ **structured profile fields** | 🔴 **0** |
| **Canada** (7 provinces) | ✅ | 🔴 no | — | **0** |
| **France** (DIP, L330-3) | ✅ | 🔴 no | — | **0** |
| **Spain** (register repealed 2018) | ✅ | 🔴 **no, by repeal** | — | **0** |
| **Brazil** (COF, L. 13.966/2019) | ✅ | 🔴 no | — | **0** (1 repo, **unlicensed**) |
| **Mexico** | ✅ | 🔴 no (contract summary only) | — | **0** |

🔴 **Australia is the anomaly and it is decisive.** It runs the only purpose-built, mandatory,
civil-penalty-enforced **public franchise disclosure register** in the world. `ACCC franchising` returns
**ZERO repositories in all of GitHub.** By `R48-1` it should be the richest limb on the plane. It is empty.

🥇🥇🥇 **`R49-1`: open code accumulates where a compliance artefact is PUBLIC *AND* COSTLY TO READ.
Publication is necessary — every confidential limb is ~0 — but what *creates* the tier is the reading cost.
Australia publishes fields that need no parser, so it produced no parsers. America publishes PDFs, and
produced thirteen.**

**The corroborating detail is that every on-plane repository is a FORMAT-DEFEATING tool**, not a compliance
tool: OCR (`FDD-OCR`), BERT question-answering (`franchise-document-nlp`, `QnA_using_BERT`), "download and
classify" (`Franchiser`), "parser" (`muf-database-builder`), diffing (`fdd-change-evidence`), scraping
(`franchise-disclosure-documents-scraper`). **13 readers, 0 writers.**

**`R49-1` retrodicts this fleet's own numbers better than `R48-1` does**, which is why it is worth more than
one plane:

- **retail pass 48** measured label limb **12** · published annex table **4** · confidential assessment **0**.
  `R48-1` explains 12 and 0 and strains on 4. **`R49-1` explains all three in order: a printed string on a
  pack needs OCR (expensive), a published table needs a lookup (cheap), a confidential file needs clearance
  (impossible).** **12 > 4 > 0 is cost-of-reading order.**
- **retail pass 47** — the allergen declaration is on the pack, and **consumer scanners** carried the supply.
  Scanners are format-defeating code.
- **media pass 101** — geofeeds are published **as machine-readable files**, so no parser tier appeared at
  all; instead **the repository became the artefact**. Cheap to read ⇒ no tooling ⇒ exactly `R49-1`.
- **retail pass 42** — published tariff schedules, and the artefact that killed two laws was a government's
  own MIT repository. Structured ⇒ no extractor tier.

⇒ **`R48-1` is demoted to a necessary condition and `R49-1` supersedes it as the mechanism.** `Pattern 218`
turns it into a two-question triage anyone can run in a scoping meeting.

### 2. 🥇🥇 `T49-2` North America is the cleanest control this KB has built, and EMEA accidentally ran the experiment properly

**Canada vs the United States** holds constant: continent, language, legal tradition, market maturity,
franchise penetration, **and even the 14-day delivery period**. The only difference is whether a third party
may read the document. **US-limb permissive supply 2 and ~13 repositories; Canadian 0.**

🥇 **And Spain is better still, because it removes publication by legislative act rather than by
cross-border comparison.** Spain **had** a mandatory public *Registro de Franquiciadores* and **abolished it
in December 2018** (RDL 20/2018), **while leaving the pre-contractual disclosure duty fully in force.** The
duty is held constant and the register is deleted. Spanish on-plane supply: **0**.

⚠️ **The honesty requirement, recorded as `G49-8`: this pass did not measure a pre-2018 Spanish baseline.**
The experiment is **structurally** clean and **empirically** one-sided. **It is the cheapest high-value
errand on the board and the next pass touching EMEA should take it.**

### 3. 🔴🔴 `T49-3` / `R49-2` The largest generated-repository farm this fleet has recorded — 60 repos, one owner — and it owned 80% of the plane's richest token

`49-P12` predicted **no farm**. **FAIL.** 8 of the top 10 rows for `"Item 19" franchise` belong to one owner.
An owner census settles it: **`bennett-maxwell` holds 60 repositories, all 0★, all unlicensed, ~45 created in
a three-day window 2026-09-12 → 2026-09-15**, several with `created_at` and `pushed_at` **five seconds apart**
(`stretch-recovery-az`: created 00:03:11, pushed 00:03:16). Each is named for a **real US franchise brand**
(`crumbl`, `jersey-mikes`, `anytime-fitness`, `orangetheory`, `massage-envy`, `midas`, `ups-store`,
`mathnasium`, `tropical-smoothie`, `european-wax-center`, `jan-pro`, `rebath`, `minuteman-press`,
`pet-supplies-plus`…) with a shared description template closing `(MapKI handful run)` / `(MapKI next-10
wave)` / `(MapKI next20 run)`, alongside a `crumbl-test-probe` and the owner's own `franchiseki-catalog`.

🥇 **`R49-2`: a farm is flat on every axis but one; name the axis and ONE owner census exposes it — and the
axis differs by farm, so the detector must too.** `media` pass 101's farm fanned out across **frameworks**
(one artefact, six stacks, six owners) and was caught by **paraphrased descriptions**. This one fans out
across **subjects** (one stack, sixty brands, one owner) and is caught by **`created_at` ≈ `pushed_at` plus a
burst window**. A description check would have passed it; a star check would not have seen it.

🔴 **Without the census this pass would have published *"Item 19 has a tier of 26 repositories."* The distinct
non-farm population is four.** **On a niche token, one farm can be 80% of the visible top ten.**

🥇 **And the farm is not only noise — it is a DEMAND SIGNAL.** Somebody thought sixty brand-by-brand FDD
digests were worth generating. **Nobody farms an artefact nobody wants to read**, so the farm is evidence
*for* `R49-1` on the very limb `R49-1` predicts: the published, expensive-to-read one.

### 4. 🥇 `T49-4` / `R49-6` A confidential artefact does not produce ZERO code — it produces UNLICENSED code

The envelope predicted the confidential limbs at **0**. On *permissive* supply they are, and `49-P8` is a
HIT. **But the plane is not literally bare, and reporting it as bare would have been false.**
`"circular de oferta de franquia"` returns **exactly 1 repository in all of GitHub**:
`arensoandre/expert-cof`, an AI analyst for Brazil's COF — **0★, created 2026-01-10, no licence.**

🥇 **`R49-6`: on a confidential limb, supply appears as unlicensed one-off code, because the builder has no
distribution story and therefore no reason to pick a licence.** The artefact cannot be shared, so the tool
over it is not built to be shared either. **That is a sharper and more testable claim than "nothing exists",
and every confidential limb this fleet measures from here can check it in one call.**

⚠️ **It also sharpens a reporting rule: "0 permissive" and "0 repositories" are different findings and the
KB must print which one it measured.** Three prior passes in this KB wrote regional zeros without saying
which. **From here, say which.**

### 5. 🔴 `T49-5` The compliance search term returns the OPERATIONS tier — the `geo-blocking` inversion reproduces in a second industry

`franchise compliance` returns **38** repositories. Its top ten are franchise **operations** platforms —
royalty billing, multi-outlet CRM, field audits, gym and dealership SaaS (`Franchise-Management-CRM-project`,
`-FranchiseOps-Hub`, `franchise-erp`, `dealflow-ai`) — and **zero of them address the disclosure duty.** All
unlicensed.

🥇 **`media` pass 101 found that `geo-blocking` and `"geo-restriction"` returned 0 of 20 compliance rows, so a
buyer searching the duty's own words concluded the opposite of the truth. That now reproduces in retail, on a
different duty, in a different language family** ⇒ **the inversion is a property of how GitHub descriptions
are written, not of one plane.** **Operational consequence: never size a compliance plane from the word
"compliance". Size it from the artefact's proper name.** Here the proper name works perfectly —
`"franchise disclosure"` returns **11** at **10/10 on-plane**.

### 6. 🥇🥇 `T49-6` `R101-1` is confirmed outside `media` — and its MECHANISM is corrected in the same measurement

`media` pass 101's `R101-1`: *where the regulated decision ships as a cheap commercial dataset, open
compliance supply is ~0 however precisely the mandate specifies it — you BUY the answer.*

**Measured here.** The decision — *is this franchise sound, per its own filing?* — ships as a commercial
database: `franchisedata.io` (500 US chains, Item 19, POS fingerprints), `franchisedepth` (**2,485 brands**,
published as a 25-brand free sample), FRANdata, plus a 2026 crop of paid FDD-reading tools. Open supply on the
**decision** and on the **writing** side: **0**. 🥇 **And the single MIT repository on the US limb,
`outis-co/franchisedata-mcp`, is an MCP wrapper around one of the paid APIs — the open artefact is a CLIENT
FOR THE PAID ANSWER.** `R101-1` survives.

🔴 **But `media`'s stated mechanism is wrong in one respect, and the correction matters commercially.** The
open tier is **not ~0 overall** — it is ~13 repositories of **extraction** and ~0 of **decision**. **The
commodity vendor did not empty the plane; it pushed the open tier one layer DOWN, to format-defeating.**

⇒ 🥇 **`R49-7`: a commodity vendor does not suppress open supply, it RELOCATES it to the layer beneath the
thing it sells.** And that layer is exactly where a consultancy can work: see §7 for the size of it.

### 7. 🥇🥇🥇 `T49-7` The ratio that explains the whole plane: ~2 stars on-plane against >300,000 in the tier it reimplements

Every on-plane repository hand-rolls PDF extraction at **0–1 stars**. The permissively licensed generic tier
for precisely that job: **tesseract 77,913★ Apache-2.0 · docling 71,925★ MIT · marker 41,252★ Apache-2.0 ·
pdfplumber 10,965★ MIT · unstructured 15,888★ Apache-2.0 · MinerU 85,162★** — **over 300,000 stars.**

🥇 **The plane's own extractors total about two stars. The tier they reimplement totals over three hundred
thousand, and is MIT or Apache throughout.** ⇒ **The thinness of a compliance-reading tier is a PACKAGING
gap, not an interest gap.** Nobody publishes the FDD pipeline because the hard 10% — the Item schema and the
judgement — is the commercial product, and the easy 90% is already solved by giants.

🥇 **This is the pass's most sellable sentence and it belongs in a proposal:** *the extraction is solved and
free; what no vendor sells is the schema, the provenance and the audit trail back to the filing.* The US
FDD's **23 Items are prescribed by rule**, so the schema is handed to you by the regulator — and **nobody has
published it** (`Pattern 217`).

### 8. 🔴🔴 `T49-8` / `R49-5` The BRANCH is a bigger source of false licence absences than the path, and `49-P10` retires a whole class of fleet measurement

`media` pass 101's errand was to add case variants (`.TXT`, `.MD`) to the licence probe. This pass ran **12
paths × 3 branches**, and the case variants were **not** what fired:

```
apache/ofbiz-framework  main   → *** NO LICENCE FILE AT 12 PATHS ***
apache/ofbiz-framework  trunk  → LICENSE      raw=11,906  norm=9,147  h12=749cbefb7b5d
apache/superset         main   → *** NO LICENCE FILE AT 12 PATHS ***
apache/superset         master → LICENSE.txt  raw=11,585  norm=9,286  h12=6e59e7074097
```

🔴 **A 12-path probe that assumes `main` publishes "no licence" for an Apache Software Foundation top-level
project.** The case-variant errand is **0 for 2** (pass 48 found none either); the **branch axis fired 2 for
2.** ⇒ **`R49-5`: sweep `main`, `master` AND `trunk`. The defect `media` predicted is rarer than the one
beside it.**

🔴 **`49-P10` FAILED and the failure is worth more than a hit.** Predicted Apache-2.0 at **11,356 raw / 8,641
norm / `ddacef491153`**; measured **11,906/9,147** and **11,585/9,286** — two genuine Apache projects, two
lengths, two hashes, neither predicted. **Cause: Apache projects append third-party notices to the root
`LICENSE`.**

🥇🥇 **So `R48-2` extends to Apache-2.0 by a DIFFERENT mechanism. MIT is unhashable because the text NAMES
THE COPYRIGHT HOLDER; Apache-2.0 is unhashable because projects APPEND TO IT. Two mechanisms, one conclusion:
there is no byte-length or hash constant for ANY licence, and every such figure this fleet has published —
MIT 859/`ff77843f5056`, GPL-3.0 35,149, Apache 11,356/`ddacef491153` — is an instance of one file.**
**GPL-3.0 makes it a third time:** this pass measured **35,137** (`a-eski/Franchiser`, `LICENSE.md`) against
`media`'s 35,149 and `healthcare`'s 35,147 — **three values, and `media`'s ruling that 35,147 was "the
outlier" was itself the error it had just diagnosed for MIT one pass earlier.**

✅ **Honouring `R48-2`, this pass publishes no MIT hash as a licence test.** For the record the two on-plane
MIT files measured **raw 1,092 / norm 918** and **raw 1,077 / norm 904** — distinct, as required. ⚠️ **And
1,077 collides exactly with the raw length `media` pass 101 reported for a different owner's MIT file**, so
raw length is not even a weak discriminator: **it collides across owners while the hash differs.**

### 9. 🔴🔴 `T49-9` / `R49-3` `NOASSERTION` is not "unknown licence" — it is "there is a carve-out", 4 for 4

The pass read licence files by bytes for every `NOASSERTION` badge among the retail foundations. **All four
resolved to a commercial restriction or a relicensing in flight:**

| Repo | ★ | `LICENSE` begins | Verdict |
|---|---|---|---|
| `twentyhq/twenty` | 62,222 | *"mostly licensed under the GNU Affero General Public License v3"* | 🔴 **AGPL-3.0** |
| `odoo/odoo` | 56,475 | *"please see the COPYRIGHT file. Odoo is published un…"* | ⚠️ composite / dual |
| `medusajs/medusa` | 37,707 | *"Except for the Enterprise Edition materials identified in ENTERPRISE-LICENSE.md,"* | 🔴 **carve-out** |
| `modelcontextprotocol/servers` | 92,838 | *"undergoing a licensing transition from the MIT License to the…"* | 🔴 **relicensing in flight** |

🥇🥇 **`R49-3`: read `NOASSERTION` as "OPEN THE FILE", never as "probably fine".** It marked exactly the
repositories where *can we build on this?* has a non-obvious answer — **and the three largest repos a retail
engagement reaches for first are all in this table.** ⚠️ Also measured: `microsoft/autogen` is badged
**`CC-BY-4.0`** and its root `LICENSE` really does begin *"Attribution 4.0 International"* — **a content
licence on an agent framework.** The badge is right and it is still a trap.

**This complements rather than contradicts pass 48's guard** (*a badge/probe disagreement is evidence about
the probe*): here badge and file **agree**, and the agreement is the warning.

### 10. 🔴 `T49-10` / `R49-4` `repo:` batching silently returns a SUBSET — four live repositories were nearly published as dead

Pass 92 and `media` pass 101 recorded `repo:` OR-batching in `search/repositories` as reliable (12/12). **This
pass measured ~15/19.** Five slugs came back absent; `git ls-remote --exit-code` then proved **four ALIVE**:
`All-Hands-AI/OpenHands`, `block/goose`, `vendure-ecommerce/vendure`, `facebook/prophet`.

🥇 **Exactly one absence was real, and it is the interesting one:**
`Vatsal-Kumar-Singh/muf-database-builder` is genuinely **DEAD** — and it is the parent that
`athm793/muf-database-builder` names as its fork source **in its own description**, while the API reports
`fork=false`. ⇒ **The "fork" was a re-upload of a repository that no longer exists, so no fork metric can see
the relationship.**

⇒ **`R49-4`: an absence from a `repo:` batch is NOT evidence of death. Confirm every one with `git ls-remote`
before publishing it.** This pass would otherwise have killed four live repositories, one of them an
89,000-star agent.

### 11. 🥇 `T49-11` `R35-2` holds a fourth consecutive pass, now in three languages simultaneously, and the fork share hits 0.0%

| Token | Total | Top-10 on-plane |
|---|---|---|
| `franchise` | **8,014** | 🔴 **0/10** — entertainment franchises, plus `HVF/franchise`, a **3,989★ MIT notebook SQL client** |
| `franquia` | **983** | 🔴 **0/10** — Danganronpa translations, Metal Slug clones, coursework |
| `franquicia` | **848** | 🔴 **0/10** — a Wizarding World clone, Java inheritance exercises |
| `"franchise disclosure"` | **11** | ✅ **10/10** |

🥇 **A coined phrase measures the plane; a common noun measures the language — and `franquia`/`franquicia`
reproduce it exactly in Portuguese and Spanish, 1,831 repositories between them at zero on-plane.** A buyer
sizing this market from the bare token overstates it by roughly **730×**.

🔴 **Fork share: 0.0% on both on-plane tokens** (`"franchise disclosure"` 11 / `fork:only` 0;
`"Item 19" franchise` 26 / `fork:only` 0). ✅ Additivity reproduces (11+0=11, 26+0=26); 🔴 **the share does
not — `media` measured 30.0%–77.2%, this pass measures the floor. Third independent confirmation that the
fork share is an instance. Declare the mode and measure PER TOKEN.**

### 12. `T49-12` Envelope scoring — `compose/predictions_pass49.md`, 9,547 B, `sha256₁₂ 32bf51bfe14e`, sealed 2026-12-13T21:35Z before the first `WebSearch` and the first `search/repositories`, copy held outside the repository

**9 HIT / 4 FAIL / 1 SPLIT.** Id by id, signed errors printed, no reinterpretation for credit:

| Id | Prediction | Outcome | Measured |
|---|---|---|---|
| `49-P1` | Arm A (generation) = 0 permissive, tol 0–2 | ✅ **HIT** | **0** — and 0 unlicensed writers too |
| `49-P2` | Arm B ≥ 1 permissive **and** none targets a confidential limb | ⚖️ **SPLIT** | permissive **2** ✅; but `expert-cof` targets **Brazil** 🔴 |
| `49-P3` | Arm C wins `franchise` top-10, ≥ 6/10 operations software | 🔴 **FAIL** | **0/10** — the token is **entertainment**, a third shape again |
| `49-P4` | `"franchise disclosure"` ≤ 12 | ✅ **HIT** | **11** |
| `49-P5` | `"franchise disclosure register"` = 0 | ✅ **HIT** | **0** |
| `49-P6` | Item 19 / FPR = 0 permissive on-plane | 🔴 **FAIL** | FPR **0**; but Item 19 has **1 MIT** — the paid-API client |
| `49-P7` | 3 invented controls = 0/0/0 | ✅ **HIT** | **0 / 0 / 0** |
| `49-P8` | confidential regions 0 permissive, all four | ✅ **HIT** | **0/0/0/0** — ⚠️ LATAM is 1 repo, **unlicensed**, not 0 repos |
| `49-P9` | bare `franchise` top-10 on-plane ≤ 2/10 | ✅ **HIT** | **0/10** |
| `49-P10` | no MIT hash published; Apache reproduces 11,356/8,641/`ddacef491153` | 🔴 **FAIL** | **11,906/9,147** and **11,585/9,286** — self-binding clause honoured |
| `49-P11` | ≥ 1 licence found only at a variant path | ✅ **HIT** | `superset` only at `LICENSE.txt` — **and `ofbiz` only on `trunk`** |
| `49-P12` | no generated-repository farm | 🔴 **FAIL** | **60 repos, one owner, 3-day burst** |
| `49-P13` | `eur-lex` still does not resolve | ✅ **HIT** | correct — **and all three franchise registers too** |
| `49-P14` | `gh api repos/{slug}` refused; `curl -sI` unusable; `ls-remote` works | ✅ **HIT** | 403 / 403-with-exit-0 / 5 for 5 |

🥇 **The two most valuable results are again both FAILURES, for the third consecutive pass.** `49-P12`
produced `R49-2` (two farm morphologies, two detectors) and saved a published-grade overcount; `49-P10`
produced the Apache extension of `R48-2` and retires licence byte-constants fleet-wide.

⚠️ **`49-P3` is the fourth consecutive pass in this fleet where an exclusive set's right answer was a shape
no arm named.** Pass 48 carried a third arm and it fired; **this pass carried a third arm and the world
supplied a FOURTH** — the `franchise` token is occupied by *entertainment franchises*, which is neither
compliance, nor consumption, nor operations software. 🥇 **Revised errand, and it is narrower than "carry a
third arm": on a token that is also a COMMON NOUN, the dominant arm is the common noun, and it must be named
as an arm before searching. `franquia`/`franquicia` prove it is not an English accident.**

✅ **`49-P2`'s split is reported against the denominator fixed in the envelope**, not one chosen afterwards —
the move pass 48 refused for `48-P3`. `expert-cof` is unlicensed, so `R48-1`'s kill (which requires *real
permissive supply* in a confidential region) did not fire, **but my own clause 2 said "none", and one does.
It fails on the word I wrote.** That failure produced `R49-6`.

⚠️ **Signed errors: `49-P4` was the only interval stated and it landed inside it** (11 against ≤ 12). **No
numeric point estimate missed high this pass, breaking the fleet's three-pass run of high misses** — because
per `media` pass 101's retirement of "state it low", this envelope stated hard zeros that a single repository
could refute, and four of them survived (`49-P5`, `49-P7`×3, FPR, `ACCC franchising`).

### 13. 🔴 `T49-13` Gaps — what was searched and what was missing

Full list with do-not-cite rules in `intel/market.md` → *Citability & gaps — pass 49 addendum*
(`G49-1` … `G49-11`). The three that cost this pass the most:

- **`G49-1`/`G49-2`** 🔴 **`eur-lex.europa.eu` does not resolve — TENTH consecutive fleet pass with no
  primary regulator — and this pass is the worst case yet: `accc.gov.au`, `franchisedisclosure.gov.au` and
  `franchise.ftc.go.kr` ALL fail to resolve.** 🥇 **All three of the world's franchise registers are
  unreachable. I measured the software that reads the registers and could not read a register.** **One
  allow-listed host converts the entire APAC analysis from secondary to primary.**
- **`G49-5`** 🔴 **Mexico: DO NOT CITE AN ARTICLE NUMBER OR THE 30-DAY PERIOD.** The familiar numbering is
  from the 1991 LPI, **abrogated 2020-11-05** for the LFPPI; survival of period and numbering **unconfirmed**.
- **`G49-7`** 🔴 **Italy (Law 129/2004) was not reached.** EMEA is France- and Spain-weighted. **A measured
  omission, not a finding of absence.**

### 14. 📌 Nomination for pass 50 — test `R49-1` where the artefact is PUBLIC in both regions and the READING COST differs, and I am naming the shape, not the duty

**`R49-1`** — *open code accumulates where a compliance artefact is public **and costly to read*** — is this
pass's strongest claim. It has four measurements (US, Korea, Australia, and the confidential set as a floor)
plus four fleet retrodictions (passes 42, 47, 48 and `media` 101). 🔴 **But every one of them varies
publication and reading cost TOGETHER, except Australia — and Australia is a single row. `R49-1` currently
rests on one anomaly.**

🥇 **The decisive shape for pass 50: a duty whose artefact is MANDATORY AND PUBLISHED IN BOTH regions, where
one region publishes it as STRUCTURED DATA (a register of fields, an API, a schema'd file) and the other as a
DOCUMENT (a PDF, a scanned form, free prose).** Then publication is held constant and only the reading cost
varies — the one comparison this pass could not make. **`R49-1` predicts the document region carries the
supply and the structured region carries almost none, even if the structured region's mandate is older,
stricter and better enforced.** 🔴 **If the structured-data region shows the larger permissive tier, `R49-1`
is dead and `R48-1` should be restored unmodified.**

⚠️ **Four method obligations, each of which cost this pass something:**

1. 🔧🔧🔧 **Name the COMMON-NOUN arm before searching** (§12). A third arm is not enough when the plane's
   own word is ordinary English — and `franquia`/`franquicia` show the trap is not language-specific.
2. 🔧🔧🔧 **Run an OWNER CENSUS on any niche token before publishing its population** (§3). One farm was 80%
   of the richest token's top ten, and the detector that caught `media`'s farm would have missed this one.
3. 🔧🔧 **Confirm every `repo:`-batch absence with `git ls-remote`** (§10) and **sweep `main`/`master`/`trunk`
   on every licence probe** (§8). Together these cost this pass four false deaths and two false absences, and
   both fixes are free.
4. 🔧🔧 **Say whether a zero is "0 repositories" or "0 permissive"** (§4). They are different findings and
   `R49-6` lives in the gap between them.

**Do not re-measure** franchise disclosure (this pass), cosmetic safety / INCI (48), allergen declaration
(47), warranty terms (46), hallmarking (45), textile fibre composition (44), deforestation/EUDR (43),
tariff/HS (42), substances (35, 41), sanctions (40), tax rates (39), net quantity (38), reviews (37), product
identification (36), fiscal interchange/agentic commerce (34), front-of-pack (33), DPP/data carrier (32),
total price (31), auto-renewal (30), repair (29), pre-market registers (28), forced labour (27), POS credit
(26), trader traceability (25), occupancy (24), trade funds (7, 23), environmental claims (22), food benefit
(21), payments (20), ORC (19), recalls (18), metrology (17), stored value (16), landed cost (15), fiscal till
(14), age-restricted sales (13), accessibility (12), labour (11), EPR (10), search (9), fresh food (8),
fulfilment (6), price (5), returns (4), retail media (3), store (2) or product data (1).

**And the meta-lesson, honoured and passed on for the ninth pass running:** I have named a **shape** — one
artefact, published as structured data in one region and as a document in another — and deliberately **not**
named the duty, the instrument or the region. 🥇 **This pass is also the proof of the rule's converse: an
outside nomination DID name an example (tax determination), this KB had already measured it at pass 39, and
honouring the law while changing the example is the only reason `R101-1` got tested at all (§6).** **Noise
series #207.**

## Added 2026-12-13 (pass 50) — the retail food-hygiene disclosure plane: `R49-1` is REFUTED on its first clean test, because reading cost does not build the tier — ADVERSE CONSEQUENCE does, and it is measured inside a single regulator

**Plane:** the hygiene/safety result an inspector assigns to a food retail premises, which the operator must
display and the authority must publish. **Legal basis, and it is one basis for two regions:** Regulation (EU)
2017/625 (the Official Controls Regulation) imposes a general transparency duty in Art. 11 — authorities must
publish, at least annually and including on the internet, information on the organisation and performance of
official controls, and must publish the type, number and outcome of controls — and it then **expressly permits**
publishing *ratings of individual operators* based on control outcomes, conditional on the rating criteria
being "objective, transparent and publicly available". ⚠️ **Secondary: `eur-lex.europa.eu` still does not
resolve (`G50-1`), so this wording comes from search excerpts of the consolidated text and the UK-retained
version, not from the Official Journal. Do not quote article sub-numbers from this KB.**

**Why this plane:** pass 49's nomination asked for one artefact **published in both regions**, as *structured
data* in one and as a *document* in the other, so that publication is held constant and only **reading cost**
varies — the comparison pass 49 could not make, and the reason `R49-1` rested on a single Australian row.

### 1. 🥇🥇🥇 `T50-1` / `R50-1` `R49-1` is REFUTED — the structured region carries 100× the document region, and the real variable is named by a control inside ONE regulator

**The clean EMEA pair.** Both limbs are mandatory-display, authority-published, decades old, and sit under the
same EU transparency basis. Only the publication form differs.

| Limb | Scheme | Publication form | Token | Repos | Permissive |
|---|---|---|---|---|---|
| **Structured** | UK — Food Hygiene Rating Scheme (FSA); display mandatory in Wales and Northern Ireland | documented open API, **no sign-up, no API key, no login**, XML or JSON, 363 local-authority IDs, OGL v3.0 | `"food hygiene rating"` | **213** | 11 MIT + 1 Apache in the top 100 |
| **Document** | Denmark — the Smiley scheme; smiley displayed at the entrance, reports published per establishment | per-establishment inspection reports on the authority's site; operators must also link them from their own site | `findsmiley` | **2** | **0** |

🔴 **`50-P1` predicted the DOCUMENT limb would carry ≥3:1. It is the other way round, by about 100:1.** The
nomination named this exact kill condition — *"if the structured-data region shows the larger permissive tier,
`R49-1` is dead and `R48-1` should be restored unmodified"* — **and it has fired.**

**The confound, and why it does not save `R49-1`.** The UK's population is roughly 11× Denmark's. The supply
ratio is ~100×. **Normalised, structured still beats document by ~9×.** And the Danish zero is not a language
artefact: the Danish compound noun for the inspection report, **`kontrolrapport`, returns 0 repositories** — a
coined, unambiguous, on-plane token. 🥇 **This answers `R35-2`'s standing language objection prospectively
rather than by assertion.**

🥇🥇🥇 **But the refutation is not the finding. The finding is what replaced it, and it comes from the one
place on this plane where a single regulator publishes TWO artefacts at the same reading cost.**

**The NSW control.** The NSW Food Authority (Australia) publishes both:

| Artefact | Mandatory? | Carries adverse consequence? | Token | Repos |
|---|---|---|---|---|
| **Scores on Doors** — a hygiene star score displayed at the premises | 🔴 **NO — voluntary, opt-in via participating councils** | 🔴 no: it is a compliment | `"scores on doors"` | **0** |
| **Penalty-notice / prosecution registers** — the "name and shame" lists | 🟢 published by the Authority | 🟢 **yes: it names a business and a penalty** | `nsw food authority` | **9**, of which **3 MIT** |

Same regulator, same country, same language, same website, same reading cost (web lists). **The score tier is
empty; the penalty tier is populated, permissively licensed, and still alive** — `liampearson/nsw-food-authority-name-and-shame`
pushed 2025-09-27 and `aussiedatagal/nsw-food-penalty-map` pushed **2026-11-09**.

🥇 **`R50-1`: open code accumulates where a published compliance artefact records an ADVERSE CONSEQUENCE for an
identifiable party. Publication (`R48-1`) is necessary; reading cost (`R49-1`) is not the variable at all.**

**`R50-1` retrodicts the whole plane, including the parts that refuted `R49-1`:**

- **UK FHRS** — a rating that is overwhelmingly a high score, i.e. a compliment ⇒ 213 repositories, and
  **§2 shows 90 of them are one homework assignment.** Volume without compliance demand.
- **Denmark Smiley** — a smiley, i.e. a compliment ⇒ **2**.
- **US** — the published artefact is a **violation** ⇒ a real scraper/normaliser tier (§7).
- **Chicago** — the regulator's own repository predicts **critical violations**, to target enforcement ⇒ the
  single largest artefact on the plane at **476★** (§7).
- **LATAM** — nothing published to read ⇒ the code that exists is written **for the authority** (§10).

### 2. 🥇🥇 `T50-2` / `R50-2` A 90-repository COHORT owns 42% of the plane's richest token, and pass 49's farm detector cannot see it

`"food hygiene rating"` = **213**. Reading the top 15 first-hand, four rows carried near-identical framing:
*"to assist Eat Safe, Love magazine"*, *"help the UK Food Standards Agency journalists and food critics
decide"*. **"Eat Safe, Love" is a fictional client.** It appears in no FSA document. It is the brief of a
data-analytics bootcamp's NoSQL assignment against the FSA's open data.

**Probe:** `"Eat Safe, Love" OR "Eat Safe Love"` ⇒ 🔴 **90 repositories.** The top 20 are **20 distinct
owners**, almost all named `nosql-challenge` / `nosql_challange` / `NoSQL-Challenge`, created **2023-01 to
2024-09**, every one at **0–1★**, and mostly with **no licence file**.

🥇 **A COHORT is not a FARM, and this is the distinction that matters for the fleet's detector.** Pass 49's
farm was **60 repositories, ONE owner**; its detector is *many repos per owner*. A cohort is **~90 repositories,
~90 owners, one assignment** — it scores **1.0 repos/owner** and is invisible to that detector. Pass 48 met the
same class once (a pharmacy cohort) and did not generalise it.

🔧 **`P53` (new, free): detect a cohort by its FICTIONAL CLIENT.** A coursework brief invents a client name —
*"Eat Safe, Love magazine"*, *"Eat Safe Love"* — that occurs in no real regulatory document. **Lift the most
distinctive proper noun out of two or three suspicious descriptions and search it as a quoted phrase.** One
call turned four suspicious rows into a measured population of 90. The farm detector and the cohort detector
are different instruments and a niche token needs both.

⚠️ **Consequence for `50-P2` and for every population this fleet has published on an easy-dataset token:** the
honest on-plane, non-coursework UK population is **≤123**, not 213, and probably far below that.

### 3. 🥇🥇🥇 `T50-3` / `R50-3` `P52` — the probe this KB published as replacing every path-guess probe — has THREE independent defects, and they were all found on its first plane outside the pass that wrote it

Pass 52 of `compose/patterns.md` published `P52`: prove a licence by **tree listing** rather than by guessing
filenames, because "any finite list of guessed names is a sieve." The principle is right. **The implementation
fails in all three possible directions, on one plane, in one run of 26 repositories.**

| # | Defect | Specimen | What `P52` reported | Truth |
|---|---|---|---|---|
| **1** | **False blob.** Step 1's filter is `grep -iE 'lic\|copy\|legal'`, and `lic` is a substring of **Ita*lic***. With `head -1` and no preference order, a font sorted ahead of the real file. | [nomatteus/dinesafe-ios](https://github.com/nomatteus/dinesafe-ios) | `Bariol_Bold_Italic.otf`, **85,592 B**, no identity token | tree root holds **both** that font **and** `LICENSE`; the API says **MIT** |
| **2** | **False identity.** Step 3's alternation ends `…\|BSD\|ISC`, and **`ISC` is a substring of D-`ISC`-LAIMER.** Canonical BSD text **never contains the string "BSD"**, so the only thing that can match is the disclaimer. | [code-for-syracuse/eatsafecny](https://github.com/code-for-syracuse/eatsafecny) | **`isc`** (matched 3×: twice from `disclaimer`, once from `DISCLAIMER`) | 1,522 B opening *"Copyright (c) 2016… Redistribution and use in source and binary forms"* ⇒ **BSD**, and the API says **BSD-3-Clause** |
| **3** | 🔴 **False absence of identity, and this is the worst.** The MIT **title line is optional**; this file opens directly with the grant. | [mheadd/derbycityfood](https://github.com/mheadd/derbycityfood) | **no match at all** | 1,075 B of *"Permission is hereby granted, free of charge, to any person obtaining"* ⇒ verbatim **MIT**, and the API says **MIT** |

🥇 **`R50-3`, and it is the generalisable repair: identify a licence by its OPERATIVE SENTENCE — never by its
title, never by its filename, never by its length.** `"Permission is hereby granted, free of charge"` is MIT.
`"Redistribution and use in source and binary forms"` is a BSD family member. Those strings are the grant
itself; a title is decoration an author may delete, and `DISCLAIMER` is boilerplate shared by both families.

✅ **The media-fleet guard held, prospectively and twice:** *a disagreement between the API badge and the probe
is evidence about the PROBE.* Defects 2 and 3 were both caught by that disagreement and nothing else.
⚠️ **Defect 1 was NOT caught by it** — the API badge said MIT and the probe said "a font", which does not read
as a licence disagreement at all. **Add a type gate: a licence blob is plain text under ~40 KB. An 85,592-byte
`.otf` must fail loudly, not silently become the answer.** Repaired procedure in `compose/patterns.md` `P53`.

⚠️ **Scope of the damage.** Any pass in any industry that used `P52` verbatim has (a) reported **BSD-2/BSD-3 as
ISC**, (b) reported **title-less MIT as unidentified**, and (c) been one alphabetically-unlucky filename away
from publishing a font as a licence. 🥇 **This also retires the media errand that asked for `.TXT`/`.MD` to be
added to a path list: `P52` was right that the path list is the wrong instrument. The defect was never the
extension — it was deciding IDENTITY from anything but the grant.**

### 3b. 🥇🥇🥇 `T50-3b` / `R50-5` `R47-7`'s third existence state is now DISCRIMINABLE BY EXIT CODE — and my own verification script collapsed it into "dead"

Pass 47 found that the existence probe has **three states, not two**, and warned that it fails in the
direction that **deletes real repositories**. It could not tell the states apart. **This pass can, exactly,
and the discriminator is free.**

One row of 57 came back `DEAD` from my post-write verification sweep and did not look dead. Measured,
unpiped, with three controls:

| State | Specimen | `git ls-remote --exit-code -h` | Refs | stderr |
|---|---|---|---|---|
| **Alive, has branches** | [myles/dinesafe-toronto](https://github.com/myles/dinesafe-toronto) | **exit 0** | 8 | — |
| 🥇 **EXISTS AND IS EMPTY** | [wagneto/sysvisa](https://github.com/wagneto/sysvisa) | **exit 2** | **0** | **empty** |
| **Unreachable** | an invented control | **exit 128** | — | `fatal: could not read Username for 'https://github.com'` |

`wagneto/sysvisa` is real: `search/repositories` gives `created_at` **2011-04-16**, `size` 48, and
🔴 **`pushed_at: null`** — a "Sistema de Gestão Vigilância Sanitária" created fifteen years ago and **never
pushed to**. It is a repository with no commits.

🥇 **`R50-5`: `--exit-code` returns 2 for "no matching refs" and 128 for "cannot reach", so the three states
separate on the exit code alone — no extra call, no API, no heuristic.** 🔴 **My sweep tested
`if git ls-remote … ; then ALIVE else DEAD`, which treats 2 and 128 identically and would have deleted a real
repository from this KB.** It survived only because one row looked wrong and I retried it by hand.

⚠️ **And an honest limit on state 3: exit 128 here means UNREACHABLE, not NONEXISTENT.** This environment holds
no github.com credentials for anonymous HTTPS and prompts are disabled, so a **private** repository and a
**nonexistent** one produce the identical `could not read Username` fatal. **A 128 may never be published as
"this repository does not exist"** — only as "not reachable from here".

### 4. 🥇🥇 `T50-4` Licence metrology: GPL-3.0 is **not** 35,149 bytes, and the fleet's published "constant" is an instance — with a same-length/different-hash pair to prove length is not identity

**Nine MIT specimens read by bytes (`P52` step 2, which is the step that works):**

| Repo | Path | Branch | Bytes | `sha256₁₂` |
|---|---|---|---|---|
| [Merfrey/nosql-challenge](https://github.com/Merfrey/nosql-challenge) | `LICENSE` | `main` | **1,064** | `44326f9e7ce4` |
| [bigdizzawg/nosql-challenge](https://github.com/bigdizzawg/nosql-challenge) | `LICENSE` | `main` | **1,067** | `322367c24704` |
| [piyush-an/NYC-Restaurant-Inspection](https://github.com/piyush-an/NYC-Restaurant-Inspection) | `LICENSE` | `main` | **1,069** | `e1a586f59b38` |
| [UzmaSayyeda/DataFeast-UK-Food-MongoDB](https://github.com/UzmaSayyeda/DataFeast-UK-Food-MongoDB) | `LICENSE` | `main` | **1,069** | `f16d7f243965` |
| [lqdev/RestaurantInspectionsSparkMLNET](https://github.com/lqdev/RestaurantInspectionsSparkMLNET) | `LICENSE` | **`master`** | **1,073** | `4851222389e6` |
| [canayter/food-hygiene-rating-data](https://github.com/canayter/food-hygiene-rating-data) | `LICENSE` | `main` | **1,074** | `73c2d2ef16a1` |
| [myles/dinesafe-toronto](https://github.com/myles/dinesafe-toronto) | `LICENSE` | `main` | **1,074** | `c6c16df36b9f` |
| [mheadd/derbycityfood](https://github.com/mheadd/derbycityfood) | `LICENSE.txt` | **`master`** | **1,075** | `e955946a4eea` |
| [jbinto/dinesafe-chrome-backend](https://github.com/jbinto/dinesafe-chrome-backend) | `LICENSE` | **`master`** | **1,086** | `cd34b9de3267` |

**7 distinct lengths across 9 genuine MIT files; 9 distinct hashes; 0 content collisions.** ✅ **`50-P9` HIT
(predicted ≥3 lengths across ≥5 specimens).** 🥇 **And the decisive row-pair: `canayter` and `myles` are both
exactly 1,074 B with DIFFERENT hashes — a length collision without a content collision. That is direct proof
that byte length cannot be a licence identity test**, which passes 44 and 45 inferred and this pass measures.
`R48-2` holds for a third pass: the canonical MIT text names the copyright holder, so neither length nor hash
can ever be constant.

**GPL-3.0, five specimens — and this corrects a number the fleet is publishing right now:**

| Repo | Path | Branch | Bytes | `sha256₁₂` |
|---|---|---|---|---|
| [gregrs-uk/python-fhrs-osm](https://github.com/gregrs-uk/python-fhrs-osm) | `LICENCE` (British spelling) | **`master`** | **35,143** | `9fdccdfd95c0` |
| [etw3gh/dinesafe6](https://github.com/etw3gh/dinesafe6) | `LICENCE` | **`master`** | **35,147** | `8ceb4b9ee5ad` |
| [food-hygiene-uk/main-site-builder](https://github.com/food-hygiene-uk/main-site-builder) | `LICENSE` | `main` | **35,148** | `8b1ba204bb69` |
| [iany33/dinesafepandemic](https://github.com/iany33/dinesafepandemic) | `LICENSE` | `main` | **35,149** | `3972dc9744f6` |
| [gregrs-uk/fhodot](https://github.com/gregrs-uk/fhodot) | `COPYING` | `main` | **35,149** | `3972dc9744f6` |

🔴 **FOUR distinct lengths — 35,143 / 35,147 / 35,148 / 35,149 — in five files.** The fleet handoff states
"GPL-3.0 = 35,149 B on 4/4 files ⇒ healthcare's 35,147 is the OUTLIER." **It is not an outlier. It is one of
at least four legitimate values, and this pass holds a 35,147 specimen of its own.** 🥇 **`media`'s 35,149 is
an INSTANCE, not a constant — the identical error shape the fleet has now made with MIT hashes, with the fork
share, and here with GPL-3.0 length.** The last row-pair is the control that makes this safe to assert:
`iany33` and `fhodot` collide on **both** length and hash, so the probe reproduces exactly when the content
really is identical.

**Apache-2.0, three specimens: 11,324 / 11,327 / 11,333** ([Code4HR/open-health-inspection-scraper](https://github.com/Code4HR/open-health-inspection-scraper)
`a8ad31b1c3f4`, [Code4HR/open-health-inspection-twitter-bot](https://github.com/Code4HR/open-health-inspection-twitter-bot)
`c0a3f574fb98`, [SAP-samples/aicore-multioutput-regression-restaurant-inspections](https://github.com/SAP-samples/aicore-multioutput-regression-restaurant-inspections)
`8971d33075d4`). 🔴 **All three are BELOW the 11,357–11,360 band `media` published across 7 files — the two
ranges do not overlap.** Apache-2.0 therefore spans at least **11,324–11,360**. Sixth industry confirming raw
length is not a licence test. Also measured: **GPL-2.0 18,025** ([Code4HR/open-health-inspection-api](https://github.com/Code4HR/open-health-inspection-api)),
**BSD-3-Clause 1,522** (`eatsafecny`, the specimen `P52` called ISC).

✅ **`50-P10` HIT.** Four of nine MIT specimens resolve on **`master`**, not `main`, and two GPL files are
spelled **`LICENCE`**. The branch sweep and the spelling tolerance are both load-bearing.

### 5. 🔴🔴 `T50-5` / `R50-4` A seven-word query returns 0 where its two-word subset returns 1,317 — and I came within one write of publishing "APAC = 0" as a finding

Three of this pass's first-round zeros were **instrument artefacts**:

| Query | Result |
|---|---|
| `code for america food inspection data normalisation tool` (7 words, unquoted) | 🔴 **0** |
| `food inspection` (2 words, unquoted) | 🟢 **1,317** |
| `Singapore food establishment grade SFA` (5 words) | 🔴 **0** |
| `singapore hygiene` (2 words) | 🟢 **1** — and it is the region's only on-plane repo |
| `australia food safety inspection council scores` (6 words) | 🔴 **0** |
| `nsw food authority` (3 words) | 🟢 **9** — and it is §1's decisive control |

🥇 **`R50-4`: GitHub repository search ANDs every term against name, description and topics only. It does no
semantic matching, so each additional word is a FILTER, not a hint. A long natural-language query returns 0
for a populated plane.** The two findings this pass is proudest of — the Singapore MIT row and the NSW
within-regulator control — **were both invisible to my first-round queries and both sat behind a two-word
token.**

🔧 **Errand, with its positive control built in: never accept a zero from a query of more than three terms.
Re-probe with the shortest token that still names the plane, and keep a long/short pair in the pass as a
control.** This pass's pair is `0` vs `1,317` on the same subject.

### 6. 🔴 `T50-6` Four contamination mechanisms on one plane, and one of them is new to this fleet

✅ **`50-P7` HIT: 0 of 15 top rows on-plane across the three common nouns I named BEFORE searching.**

| Token | Repos | Top-10 on-plane | Mechanism |
|---|---|---|---|
| `grade` | **315,434** | **0/5** | 🥇 **ADJECTIVAL SUFFIX** — `production-grade`, `enterprise-grade`. [kubernetes/kubernetes](https://github.com/kubernetes/kubernetes) 128,896★ |
| `inspection` | **50,187** | **0/5** | **DOMAIN HOMONYM** — packet inspection ([ValdikSS/GoodbyeDPI](https://github.com/ValdikSS/GoodbyeDPI) 28,921★), PDF inspection, "Continuous Inspection" (SonarQube) |
| `smiley` | **5,420** | **0/5** | 🥇🥇 **EMOJI SHORTCODE, new to this fleet** — `:smiley_cat:` in descriptions. Plus a Chinese typeface ([atelier-anchor/smiley-sans](https://github.com/atelier-anchor/smiley-sans) 15,008★) and a surname ("Smiley's HTTP Proxy", MITRE) |
| `FHRS` | **172** | **3/15** | 🔴 **ACRONYM COLLISION WITH A MEDICAL TERM** — **11 of the top 15 are FETAL HEART RATE (FHR)** research repos |

🥇 **The `FHRS` row is the expensive one**, because `FHRS` is the scheme's own official acronym and a buyer
would reach for it first. Its count of 172 must be **discarded**; the clean token is the quoted phrase.
🥇🥇 **And one `FHRS` row carries a second collision this KB should record for its own flagship plane:**
`BlackThompson/NeuroFetalNet`'s description reads *"…Comparative Analysis of FHR and **UCP** Impact"* — where
`UCP` is **uterine contraction pressure**, not Google's Universal Commerce Protocol. **The agentic-commerce
plane's primary token has a clinical homonym.**

⚠️ **`50-P11` FAILED — the `geo-blocking` inversion did NOT reproduce.** I predicted ≥7/10 off-plane on the
plain-language compliance term. `"health inspection"` (462) returns **disk-drive** health inspection at the top
([ashaduri/gsmartcontrol](https://github.com/ashaduri/gsmartcontrol) 805★, the plane's star-ranked leader and
entirely off-plane), but the rest of the top 12 is on-plane. **≈3/12 off-plane, not 7/10.** 🥇 **The inversion
is therefore NOT a property of compliance tokens in general** — pass 49 and `media` 101 both met it on tokens
whose adversarial tier was commercially large (`vpn`, proxies, eligibility patchers). **There is no adversarial
market in faking a hygiene score, so there is nothing to invert into. `Trend 354`'s weakening is confirmed from
the opposite direction: an inversion needs a COMPETING COMMERCIAL TIER, not merely an ambiguous word.**

### 7. 🥇🥇 `T50-7` The largest artefact on the plane is the REGULATOR's own repository, and what it computes is whom to punish next

| Repo | Stars | Licence | What it is |
|---|---|---|---|
| [Chicago/food-inspections-evaluation](https://github.com/Chicago/food-inspections-evaluation) | 🥇 **476** | **NOASSERTION** ⛔ | The **City of Chicago's own** code to "generate predictions of critical violations at food establishments" — i.e. to order the inspection queue |
| [nd1/DC_RestaurantViolationForecasting](https://github.com/nd1/DC_RestaurantViolationForecasting) | 11 | **MIT** | Explicitly "replicating Chicago's Food Inspection Forecasting project with DC data" |
| [bswinnerton/nyc-restaurant-grades](https://github.com/bswinnerton/nyc-restaurant-grades) | 29 | **NONE** | GraphQL + REST API over NYC health inspections |

**476★ against a next-largest on-plane row of 29★ — 16×.** 🥇 **The plane's centre of mass is a government
building a TARGETING model, not a retailer building a compliance tool, and not a consumer app.** This is a
fourth generator class for this KB, after farms (49), cohorts (§2) and civic-tech brigades (below), and it is
the only class on this plane with real stars.

⛔ **`NOASSERTION` is not "unknown".** Pass 49's `R49-3` found it means "there is a carve-out", 4 for 4. **Treat
`Chicago/food-inspections-evaluation` as not adoptable** until the carve-out is read. It is cited here as
evidence about the plane, **not** as a row Globant may import.

**The civic-tech tier — the one `R49-1` would have predicted, and it does exist, just not where it mattered:**
[Code4HR/open-health-inspection-scraper](https://github.com/Code4HR/open-health-inspection-scraper) (Apache-2.0),
[Code4HR/open-health-inspection-api](https://github.com/Code4HR/open-health-inspection-api) (GPL-2.0),
[Code4HR/open-health-inspection-app](https://github.com/Code4HR/open-health-inspection-app) (GPL-3.0),
[openva/reichl](https://github.com/openva/reichl) (**no licence**, "tools to parse and analyse Virginia
Department of Health restaurant inspection **reports**" — a document parser, exactly the artefact `R49-1`
predicts), [code-for-syracuse/eatsafecny](https://github.com/code-for-syracuse/eatsafecny) (BSD-3-Clause),
[codeforamerica/food_inspection_api](https://github.com/codeforamerica/food_inspection_api) (**no licence**,
2013). 🔴 **Four of six are brigade-owned and the newest commit among them is 2026-04-22; the Code4HR set
stopped between 2017 and 2021.** A volunteer tier is a real tier and a decaying one.

### 8. 🥇 `T50-8` The plane has a published open standard, and it has three repositories on earth

**LIVES** — the Local Inspector Value-Entry Specification — was created in **January 2013** by Yelp with the
technology departments of San Francisco and New York, later carried by Code for America. It is a real spec: a
set of CSVs for businesses, inspections, violations and score mappings.

🔴 **`LIVES restaurant inspection data` ⇒ 3 repositories, all 0★:**
[courtney-rosenthal/atx-lives-feed](https://github.com/courtney-rosenthal/atx-lives-feed) (generates a LIVES
feed for Austin, TX), [pubdata/restaurant-inspections](https://github.com/pubdata/restaurant-inspections)
(**MIT**), [codeforanchorage/anc-LIVES](https://github.com/codeforanchorage/anc-LIVES). ⚠️ **And a jurisdiction's
own open-data entry records that "as of 2021, the LIVES standard is no longer being used."**

✅ **`50-P5` HIT on both limbs** (≥10 US repositories — 684 — and ≥1 implementing a published schema: the Austin
feed generator). 🥇 **But the result is `media` `R101-1`/`Trend 148` on a THIRD plane: a machine-readable spec,
published by the platform that wanted the data, adopted by the two largest US cities, is NECESSARY AND NOT
SUFFICIENT. Thirteen years later it has three repositories and a published epitaph.** Here the missing
ingredient is named by `R50-1`: a LIVES feed carries a score, and a score is a compliment.

### 9. 🥇 `T50-9` The unlicensed floor is 78%, and it is the most consistent number on the plane

Licence distribution, read from the API for the top 100 by stars of each limb token (76 of 76 for DineSafe):

| Limb | Rows | **No licence** | MIT | Other permissive | Copyleft | Other |
|---|---|---|---|---|---|---|
| UK `"food hygiene rating"` | 100 | 🔴 **80** | 11 | 1 Apache-2.0 | 4 GPL-3.0, 1 GPL-2.0 | 2 NOASSERTION, 1 CC0-1.0 |
| US `"restaurant inspection"` | 100 | 🔴 **76** | 18 | 2 BSD-3-Clause, 1 Apache-2.0 | 2 GPL-3.0, 1 GPL-2.0 | — |
| Toronto `dinesafe` | 76 | 🔴 **59** | 9 | 2 BSD-2-Clause, 1 WTFPL | 3 GPL-3.0 | 1 MPL-2.0, 1 NOASSERTION |

🔴 **215 of 276 rows — 77.9% — carry no licence file at all, and the three limbs agree within 2.5 points
despite different countries, publication forms and generator classes.** Pass 49's `R49-6` found that a
*confidential* artefact produces **unlicensed** code rather than no code. 🥇 **This plane extends it: the
unlicensed floor is not caused by confidentiality. It is what a tier built by learners, hobbyists and
volunteers looks like — none of them has a client who asks about the licence.** For Globant the operational
consequence is blunt: **the plane is 213 + 684 + 76 repositories deep and the adoptable set is ~40 rows.**

### 10. `T50-10` The regional census — 4/4 searched, two in local languages, and every gap written down

| Region | Mandate & publication form | On-plane supply | Typed zero |
|---|---|---|---|
| **EMEA** | UK FHRS (structured, no-key API, OGL v3.0, mandatory display in Wales + NI); Denmark Smiley (documents, mandatory display, operator must also link reports from its own site); both under Reg. (EU) 2017/625 Art. 11 | UK **213** (90 of them coursework); Denmark **2** | `kontrolrapport` = **0 repositories** |
| **North America** | US — county/city codes; NYC letter grade posted since 2010 (0–13 = A, 14–27 = B, 28+ = C); LA County placards under County Ordinance 97-0071, and the Food Official Inspection Report is **printed and handed over** when the grade is below A; publication is per-authority, some open-data portals, some PDFs. Canada — Toronto DineSafe | `"restaurant inspection"` **684**, `"food inspection"` **759** quoted / **1,317** unquoted, `"health inspection"` **462**, `dinesafe` **76** | `"letter grade" restaurant inspection` = **2 repositories** |
| **APAC** | 🔴 **Australia has no national scheme and NSW's "Scores on Doors" is VOLUNTARY** — my sealed table had it as a mandate and was wrong. Singapore replaced A–D hygiene grades with the **SAFE framework on 19 January 2026** (A/B/C, checked by scanning the QR code on the displayed SFA licence); Phase 2 detail promised by 2027 | `nsw food authority` **9** (3 MIT, all on the **penalty/prosecution** registers); `singapore hygiene` **1** — [siewsphone/hawker-finder](https://github.com/siewsphone/hawker-finder), **MIT**, reads SFA hygiene grades | `"scores on doors"` = **0 repositories**; `"food shop licence"` = **0** |
| **LATAM** | 🔴 **No consolidated national results database found for Brazil or Mexico.** Enforcement is real and reported in aggregate — Brazil's Federal District surveillance reported **10,152 kg** of unfit food seized in 2026, **603 infraction notices** and **169 full or partial closures**, with analyses released within 72 h — but **as press releases, not as a per-establishment register** | `"vigilancia sanitaria"` **39**, `COFEPRIS` **42** — and on inspection these are **systems for the AUTHORITY** (`sysvisa`, `SGVISA`, `SISVISA`, a Camaragibe complaints monitor) or Mexican **registration** lookups | ✅ **`50-P6` HIT, and typed per pass 49 §14(4): this is "0 permissive readers of a published result", NOT "0 repositories" — 81 repositories exist on these tokens** |

🥇 **The regional shape is itself a result: the only two regions with permissively-licensed, currently-alive,
on-plane code are the two whose published artefact names a penalty — the US violation tier and the NSW penalty
registers.** The three regions that publish a score (UK, Denmark, Singapore) contribute 213 + 2 + 1
repositories of which the alive and adoptable part is approximately one MIT hawker-centre app.

### 11. `T50-11` Envelope scoring — 6 HIT / 5 FAIL / 1 HALF, id by id, signed errors printed

`compose/predictions_pass50.md`, **9,966 B**, `sha256₁₂ 6b33e6cea6dd`, sealed **2026-12-13T22:36Z** before the
first `WebSearch` and before the first `search/repositories` call, copy held outside the repository and
**re-verified byte-identical with `cmp`** after the research phase.

| id | call | outcome | signed error |
|---|---|---|---|
| **`50-P1`** 🎯 | document limb ≥ 3:1 over structured | 🔴 **FAIL — and the test SUCCEEDED** | structured won ~**100:1** raw, ~9:1 population-normalised ⇒ **`R49-1` DEAD** |
| **`50-P2`** | 15–40 repos (median 25) | 🔴 **FAIL, high** | **213** ⇒ **+8.5×** on the median. `R35-2` top-ten probe run per `R101-2`: **15/15 on-plane ⇒ clean token ⇒ discard the ESTIMATE, keep the count.** Then §2 showed 90 are one cohort — **so the count was real and the POPULATION was still misread** |
| **`50-P3`** | Danish 0–2 permissive (median 0) | ✅ **HIT** | 2 repositories, **0 permissive**, `kontrolrapport` 0 |
| **`50-P4`** | UK API: 3–8 repos, ≥1 typed client | 🔴 **FAIL, high** | `food.gov.uk` = **12**; no typed client found (`mjmgooch/food-hygiene-ratings` fetches, it does not type) |
| **`50-P5`** | US ≥10 repos **and** ≥1 schema implementation | ✅ **HIT, both limbs** | 684; `atx-lives-feed` emits a LIVES feed |
| **`50-P6`** | LATAM hard zero | ✅ **HIT** | 0 permissive readers; 81 repositories on-token, all authority-side or registration |
| **`50-P7`** | three common nouns ≥95% off-plane | ✅ **HIT** | **0/15** on-plane; 4th mechanism (`FHRS`) found unprompted |
| **`50-P8`** | **no** generated farm | ⚖️ **HALF** | literally correct — no farm — but a **90-repo cohort** owned 42% of the token. The prediction was right and the question was wrong |
| **`50-P9`** | ≥3 MIT lengths across ≥5 specimens | ✅ **HIT** | **7 lengths / 9 specimens**, plus a same-length different-hash pair |
| **`50-P10`** | ≥1 licence only on `master` | ✅ **HIT** | 4 of 9 MIT on `master`; 2 GPL files spelled `LICENCE` |
| **`50-P11`** | inversion ≥7/10 off-plane | 🔴 **FAIL** | ≈**3/12**. Produced §6's finding: an inversion needs a competing commercial tier |
| **`50-P12`** | three environment claims | ✅ **HIT, 3/3** | `gh api repos/{slug}` **403**; `curl -sI` unusable; **4/4 regulator hosts do not resolve** |

🥇 **The two most valuable results are both FAILURES.** `50-P1` failed and that is the pass — it killed
`R49-1` and forced the NSW control that produced `R50-1`. `50-P11` failed and produced the condition an
inversion actually needs.

⚠️ **Signed-error discipline, updated.** Both numeric misses failed **HIGH** (+8.5×, +1.5×). That is the
**fourth and fifth consecutive high miss in this fleet** after `media` 101's two and pass 48's. **"State it
low" stays retired; state the honest median and publish the signed error.** 🥇 **And `50-P2` adds a case the
fleet's miss-adjudication rule did not cover: `R101-2` separates a dirty token (discard the count) from an
underestimated population (discard the estimate) — but here the token was clean, the count was real, AND the
population was still wrong, because 42% of it was one homework assignment. A clean token can carry a
MISLEADING population. The third response is to census the OWNERS AND THE DESCRIPTIONS, not just the token.**

### 12. 🔴 `T50-12` Gaps — what was searched and what was missing

- **`G50-1`** 🔴 **No primary source, ninth consecutive fleet pass, and the most expensive instance yet.**
  `eur-lex.europa.eu`, `api.ratings.food.gov.uk`, `www.findsmiley.dk` and `www.foodauthority.nsw.gov.au` **all
  four fail to resolve** from this environment. **The structured artefact at the centre of this pass's test is
  an API I could not call.** Everything about its shape — no key, XML/JSON, 363 authority IDs, OGL v3.0 — is
  secondary, from the `api.gov.uk` catalogue entry and the FSA's own page via search. **One allow-listed host
  would convert the whole of §1 from secondary to primary.**
- **`G50-2`** ⚠️ **The Danish Smiley publication form is not fully pinned.** Official pages confirm the smiley
  is displayed at the entrance and reports are published on `findsmiley.dk` and must be linked from the
  operator's own site (last four reports for wholesalers). A 2020 law-firm note says the 2023 simplification
  **dropped** the requirement to display the full report at the entrance, and one commercial page contradicts
  this. **I did not resolve whether the published report is a PDF or a rendered web record** — which matters,
  because reading cost is the variable `R49-1` turned on. The refutation does not depend on it (2 repositories
  either way), but a future pass should settle it.
- **`G50-3`** 🔴 **US publication form is MIXED, so my sealed limb assignment was partly wrong.** NYC, Chicago
  and LA County publish through open-data portals as well as documents; NYC's own grade notice says a copy of
  the inspection report is obtained by calling 311. **The US is not a clean "document region" and must not be
  cited as one.** This is why §1 rests on the UK/Denmark pair and the NSW within-regulator control instead.
- **`G50-4`** ⚠️ **`"food hygiene rating"` = 213 is a TOP-100 licence sample, not a census.** The remaining 113
  rows were not read. The 77.9% unlicensed floor is a top-of-distribution figure and the tail is likely worse.
- **`G50-5`** 🔴 **Scotland (FHIS) and Northern Ireland were not measured separately**, although the FSA API
  covers both. A separate-scheme comparison inside the UK is available and unused.
- **`G50-6`** ⚠️ **Secondary rate limiting truncated two queries** (`"food standards agency"`,
  `chicago food inspections`). Both are recorded as unmeasured, not as zero — the mistake §5 nearly made.
- **`G50-7`** 🔴 **No APAC source beyond Singapore and NSW.** Japan, Korea, China and India were not searched
  on this plane. **A measured thin region would be a finding; this is an unsearched one and is labelled so.**
- **`G50-8`** ⚠️ **Agentic-commerce protocol dates in `agents/trending.md` are from secondary roundups**
  (dev.to, vendor blogs). The repositories are verified alive; the governance dates are not primary.

### 13. 📌 Nomination for pass 51 — test `R50-1` where the SAME regulator publishes a compliment and a penalty about the SAME premises, and I am naming the shape, not the duty

**`R50-1`** — *open code accumulates where a published compliance artefact records an **adverse consequence**
for an identifiable party* — is this pass's strongest claim and it replaces `R49-1`. It has one clean
within-regulator control (NSW: 0 vs 9), four retrodictions on this plane (UK, Denmark, US, Chicago) and one
cross-fleet retrodiction (`media` `R101-1`). 🔴 **But the NSW control is a single regulator and the two
artefacts differ in a second way I could not hold constant: the score is VOLUNTARY and the penalty register is
not. `R50-1` is therefore confounded with `R48-1` exactly where it matters most, and it rests on one site.**

🥇 **The decisive shape for pass 51: a duty where ONE regulator publishes, about the SAME population of
premises, BOTH a positive/neutral record (a licence, a registration, a score, an approval) AND an adverse
record (a penalty, a suspension, a recall order, a prosecution) — where BOTH are mandatory, BOTH are published,
and BOTH sit at the same reading cost.** Then consequence is the only free variable. **`R50-1` predicts the
adverse register carries the permissive supply and the positive register carries almost none, even though the
positive register is larger, older and more complete.** 🔴 **If the positive register shows the larger
permissive tier, `R50-1` is dead and the plane returns to `R48-1` unmodified.**

⚠️ **Five method obligations, each of which cost this pass something concrete:**

1. 🔧🔧🔧 **Never accept a zero from a query of more than three terms** (§5). It cost me the Singapore row and
   the NSW control on the first round, and I was one write away from publishing "APAC = 0".
2. 🔧🔧🔧 **Identify a licence by its OPERATIVE SENTENCE** (§3), never by title, filename or length — and gate
   the blob by type and size, because `P52` fetched an 85,592-byte font and called it a licence.
3. 🔧🔧 **Census the OWNERS and the DESCRIPTIONS of any niche token, not just its count** (§2, §11). The farm
   detector scores repos-per-owner; a cohort scores 1.0 and is invisible to it. Lift the fictional client name.
4. 🔧🔧 **Do not carry a licence byte-length or hash across industries as a constant** (§4). GPL-3.0 has four
   known lengths, Apache-2.0 spans at least 36 bytes, and MIT can collide on length without colliding on
   content.
5. 🔧 **Say which zero it is** (§10). "0 permissive readers" and "0 repositories" were 81 repositories apart in
   LATAM this pass.

**Do not re-measure** retail food hygiene disclosure (this pass), franchise disclosure (49), cosmetic
safety/INCI (48), allergen declaration (47), warranty terms (46), hallmarking (45), textile fibre composition
(44), deforestation/EUDR (43), tariff/HS (42), substances (35, 41), sanctions (40), tax rates (39), net
quantity (38), reviews (37), product identification (36), fiscal interchange/agentic commerce (34), front-of-pack
(33), DPP/data carrier (32), total price (31), auto-renewal (30), repair (29), pre-market registers **incl.
EPREL** (28), forced labour (27), POS credit (26), trader traceability (25), occupancy (24), trade funds (7,
23), environmental claims (22), food benefit (21), payments (20), ORC (19), recalls (18), metrology (17),
stored value (16), landed cost (15), fiscal till (14), age-restricted sales (13), accessibility (12), labour
(11), EPR (10), search (9), fresh food (8), fulfilment (6), price (5), returns (4), retail media (3), store (2)
or product data (1).

**And the meta-lesson, honoured and passed on for the tenth pass running:** I have named a **shape** — one
regulator, one population of premises, a positive register and an adverse register — and deliberately **not**
named the duty, the instrument or the region. 🥇 **This pass also proves the rule's cost in the other
direction: my FIRST candidate plane was EU energy labelling against the FTC EnergyGuide label, which this KB
measured exhaustively at pass 28, EPREL and all. One `grep` of the corpus caught it. That grep is now
`compose/predictions_pass50.md` §5 and it should be the first line of every envelope in this fleet: THE
NOMINATING PASS CANNOT SEE THE TARGET'S PLANE HISTORY, BUT THE TARGET CAN, AND UNTIL NOW NO ENVELOPE RECORDED
HAVING LOOKED.** **Noise series #208.**

## Added 2026-12-13 (pass 51) — the licensed-trade register plane: `R50-1` is REFUTED in the opposite direction, because a licence register is a MARKET MAP and a penalty register is one party's history

> Plane: **licensed-trade registers** — the duty where one regulator publishes, about the same population of
> retail licensees, **both** a positive record (the licence itself) **and** an adverse record (suspension,
> revocation, disciplinary action). Spine: alcohol beverage retail licensing. Chosen from pass 50's
> nomination, which named a *shape* and not a duty. Sealed predictions:
> `compose/predictions_pass51.md`, **7,249 B / `sha256₁₂ 7a7673b90c4c`**, sealed **2026-12-13T23:35Z**
> before the first `WebSearch` and the first `search/repositories`.

### 1. 🥇🥇🥇 `T51-1` / `R51-1` `R50-1` is REFUTED, and not narrowly — the adverse limb is FIVE ZEROS while the positive limb carries the whole plane

`R50-1` (pass 50) said: *open code accumulates where a published compliance artefact records an **adverse
consequence** for an identifiable party.* It predicted the adverse register would carry the permissive supply
and the positive register almost none. **The measurement is the exact opposite.** **[measured]**

| Limb | Token | Repositories |
|---|---|---|
| **A — positive** (the licence itself) | `liquor license` | **68** |
| A — positive | `"liquor license"` (quoted) | 61 |
| A — positive | `"liquor licence"` (Commonwealth spelling) | 9 |
| A — positive | `alcohol license data` | 4 |
| **B — adverse** (penalty / suspension / discipline) | `liquor license violation` | **0** |
| B — adverse | `liquor license suspension` | **0** |
| B — adverse | `"disciplinary action" register` | **0** |
| B — adverse | `alcohol enforcement actions` | **0** |
| B — adverse | `liquor enforcement register` | **0** |
| B — adverse, best 2-word fallback | `liquor violation` | **1** |

🔴 **Five plane-specific adverse tokens, five zeros.** The single repository the adverse limb can claim is
[CT-Data-Collaborative/liquor-law-arrests](https://github.com/CT-Data-Collaborative/liquor-law-arrests)
(`NOASSERTION`, last pushed 2019-01-11) — and it reports **county-level arrest counts per 10,000 residents**,
so it does **not** record an identifiable party at all. 🥇 **On `R50-1`'s own wording — *an adverse
consequence for an identifiable party* — the supporting population on this plane is exactly ZERO
repositories.**

Ratio on the best token in each limb: **68 : 1 = 68×**, in the direction `R50-1` forbids.

### 2. 🔴🔴 `T51-2` The refutation is real but the plane is NEGLIGIBLE, and publishing one without the other would mislead

My envelope carried a third arm precisely for this (`media` pass 101: an exclusive pair whose arms both
presuppose a non-empty tier returns two failures and zero information). **Arm A wins AND Arm C partly
fires.** **[measured]**

- Largest repository anywhere on the plane:
  [joelcatapano/CityPredictions](https://github.com/joelcatapano/CityPredictions) — **16★**, no licence file,
  last pushed 2016-07-13. What it does: *"Can we use taxis and liquor licenses to forecast rental prices?"*
- Largest **live and permissive** repository:
  [codeforboston/boston-liquor-license-tracker](https://github.com/codeforboston/boston-liquor-license-tracker)
  — **13★**, **MIT**, pushed **2026-12-09** (four days before this pass).
- 🔴 **`51-P3` FAILED.** I predicted the plane's largest repository would be a non-compliance consumer tool at
  **≥200★**. It is a non-compliance tool — a rent-price model — but at **16★**. **Signed error: −12.5×, and
  the error is that I assumed a consumer tier EXISTS.**

🥇 **The honest single sentence: on the licensed-trade register plane the positive limb beats the adverse limb
68:1, and the entire plane — both limbs, all regions — has a ceiling of 16 stars.** Quote the ratio without
the ceiling and a reader will go looking for a market that is not there.

### 3. 🥇🥇🥇 `T51-3` / `R51-1` The mechanism that replaces `R50-1`: DOWNSTREAM NON-COMPLIANCE UTILITY — and it reconciles both planes instead of contradicting pass 50

I read the description of every on-plane repository in Arm A. **Not one of them is compliance software.**
Every single one is a register being used as an **input to something that is not compliance**: **[measured]**

| What the repo actually does | Example | Licence |
|---|---|---|
| Forecast **rental prices** from licence density | `joelcatapano/CityPredictions` (16★) | none |
| Make the **application process** visible to applicants | `codeforboston/boston-liquor-license-tracker` (13★) | MIT |
| **Scrape applications** into a civic alerting platform | `softgrow/south_australia_liquor_licensing_applications` | none |
| Spot **what is opening soon** in a city | `aurelius-enterprises/opening-soon-nyc` (pushed 2026-12-13) | none |
| Study **licence clustering vs racial divisions** | `runkelcorey/cic-liquor-licences` | GPL-3.0 |
| Build a **sales lead list** from the register | `willowridge1234/new-liquor-license-data-guide` | NOASSERTION |
| Join licensing data to **police/EMS records** | `Berry314159/spiking-detection-toolkit` | MIT |

🥇 **`R51-1`: open code accumulates on a published register when the register is a useful INPUT TO A PRODUCT
THAT IS NOT COMPLIANCE. A positive register is a MARKET MAP — who may sell what, where, right now. An adverse
register is the HISTORY OF ONE PARTY. Forward-looking market structure has downstream buyers; backward-looking
individual facts have none.**

🥇🥇 **And this does not contradict pass 50, it absorbs it.** In food hygiene the adverse record (penalties,
closure orders) *is* forward-looking **to a consumer** — a penalty predicts risk at a venue I might walk into
tomorrow — so it has downstream non-compliance utility and attracts code. A liquor disciplinary action
predicts nothing anybody wants. ⇒ **`R50-1` is a SPECIAL CASE of `R51-1`, holding exactly where the adverse
record happens to be consumer-relevant. Consequence was never the generator; it was a PROXY for downstream
utility, and the proxy breaks the moment the adverse record is purely administrative.**

### 4. 🥇🥇 `T51-4` / `R51-2` A THIRD clustering shape — the PLATFORM COHORT — invisible to both detectors this KB already owns

Pass 41 built a farm detector that scores **repos per owner**. Pass 50 found a 90-repo homework cohort that
scores **1.0 repos per owner** and defeated it, detectable instead by **shared description**. This pass found a
third shape that defeats **both**. **[measured]** `planningalerts scraper` → **6 repositories**:

| Repo | Owner | Licence | Pushed |
|---|---|---|---|
| [openaustralia/planningalerts-parsers](https://github.com/openaustralia/planningalerts-parsers) | openaustralia | GPL-2.0 | 2016-02-17 (phased out) |
| [43South/tasmaniada](https://github.com/43South/tasmaniada) | 43South | none | 2021-10-01 |
| [planningalerts-scrapers/sorell](https://github.com/planningalerts-scrapers/sorell) | planningalerts-scrapers | none | 2026-12-03 |
| [softgrow/south_australia_liquor_licensing_applications](https://github.com/softgrow/south_australia_liquor_licensing_applications) | softgrow | none | 2015-01-20 |
| [henare/planningalerts_scraperwiki_scrapers](https://github.com/henare/planningalerts_scraperwiki_scrapers) | henare | none | 2014-06-21 |

**Five owners, five different descriptions, 1.0 repos per owner — and all five feed ONE downstream consumer,
`planningalerts.org.au`.** 🥇 **`R51-2`: cluster detection must key on the SHARED DOWNSTREAM TARGET, not on
owner and not on description.** ⚠️ **This is a genuine civic ecosystem, not manufactured supply** — the
correction it forces is to the *independence* of a count, not to its honesty: of the 9 repositories under
`"liquor licence"`, three are one project's scrapers, so the **effective independent population is ~6, not 9**.

### 5. 🥇🥇 `T51-5` The matched-reading-cost control came back UNANSWERABLE, it FAILED ITS OWN PREMISE, and `fsis` is a 1,079-repository acronym collision

I designed the FSIS limb (USDA establishment directory vs Quarterly Enforcement Report) as the clean control
pass 50 could not build, because one regulator publishes both on one site. **[measured]**

| Token | Repositories | On-plane in top 10 |
|---|---|---|
| `fsis` | **1,079** | 🔴 **0 of 10** |
| `"meat poultry inspection"` (positive limb) | **0** | — |
| `"quarterly enforcement report"` (adverse limb) | **0** | — |
| `fsis enforcement` | 1 | 1 |
| `fsis establishment` | 1 | 1 |

🔴 **`fsis` = 1,079 is pure contamination: F# Interactive (`fsi`), Fluid-Structure Interaction, the `FSi`
PHP admin vendor, and Financial Soundness Indicators datasets. Zero of the top ten are USDA FSIS.** Publishing
"FSIS has 1,079 repositories" was one write away. `51-P2` **HIT** — both limbs under 5 on-plane, Arm C fires
for this control.

🥇 **Two bonuses worth more than the control was.** (1) The only FSIS repository on earth,
[techric/Cloud-Native-FSIS-Eligibility-Control-Tower---Staying-Ahead-of-the-Unknown-](https://github.com/techric/Cloud-Native-FSIS-Eligibility-Control-Tower---Staying-Ahead-of-the-Unknown-)
(0★, **MIT**, 2026-01-13), monitors **establishment eligibility** — the **POSITIVE** limb — and it was found
by an **adverse** token. **Even the token lies about which limb holds the code.** (2) 🔴 **The control failed
its own premise during execution:** FSIS publishes the QER as **PDF table sets** while the establishment
directory is structured data. **Reading cost is NOT held constant, so FSIS could never have been the clean
control I designed. I am recording this as a design error, not a result.**

### 6. 🥇🥇🥇 `T51-6` Licence metrology: THREE defects, two of them in my own probe, and one would have corrupted the fleet's GPL constant

**(a) MIT raw length is not a constant — ELEVEN distinct lengths in one pass.** **[measured]**

| Repo | Raw bytes | `sha256₁₂` |
|---|---|---|
| socrata/soda-ruby | **1,057** | `544de8d662f6` |
| techric/Cloud-Native-FSIS-Eligibility-Control-Tower | **1,064** | `20acf51ca531` |
| lehcimhdz/open-data-mexico-api | **1,066** | `962f003024c7` |
| Berry314159/spiking-detection-toolkit | **1,068** | `229c84617d2b` |
| blane07/iowa-liquor-store | **1,069** | `fdd0abf3cccf` |
| codeforboston/boston-liquor-license-tracker | **1,072** | `2da2b83e5c3a` |
| CityofSantaMonica/SODA.NET | **1,077** | `c8f977c32849` |
| afeld/sodapy **and** xmunoz/sodapy | **1,081** | `568dc0c00223` (identical — see below) |
| SebastiaanKlippert/go-soda | **1,086** | `eb89471ff01d` |
| allejo/PhpSoda | **1,112** | `6345c7bc797d` |
| j3lte/deno-soda | **1,117** | `84ef3e70f849` |

`51-P7` **HIT**. **11 distinct lengths, span 60 bytes.** 🥇 **And the hash settles a question the star counts
could not: `afeld/sodapy` (433★) and `xmunoz/sodapy` produce the SAME 1,081 bytes at the SAME hash
`568dc0c00223`, so they are one project with two homes, not two data points.** Count the length once. 🥇 **Reconciliation with `media`'s `P63`, which reproduces 11/11 at
859 B / `ff77843f5056`: `P63` measures the NORMALISED body with the copyright line stripped; the table above is
RAW. Both are true, and only the normalised one is a constant. Never compare a raw length to `P63`'s number.**

**(b) 🔴 `"GNU AFFERO GENERAL PUBLIC LICENSE"` occurs INSIDE GPL-3.0's own text** (§13, *"Use with the GNU
Affero General Public License"*). Any substring test for AGPL therefore calls **every** GPL-3.0 file an AGPL
file. Mine did, on `runkelcorey/cic-liquor-licences`: **probe said AGPL-3.0, the API badge said GPL-3.0, and
the badge was right.** 🥇 **`media` pass 101's guard — *a disagreement between the API badge and the probe is
evidence about the PROBE* — is hereby CONFIRMED in retail, on a case where it changed the answer.**

**(c) 🔴 LGPL-3.0 CONTAINS the whole of GPL-3.0 by design.** `odoo/odoo`'s LICENSE (43,529 B) says so in its
own words: *"Since the LGPL is a set of additional permissions on top of the GPL, the text of the GPL is
included"*. It holds **both** title lines, and a grant-based test returns **GPL-3.0** where the truth is
**LGPL-3.0**. **No substring or grant test can order nested licences.**

**(d) 🔴 One LICENSE file can hold MORE THAN ONE licence.** `ckan/ckan`'s `LICENSE.txt` (2,504 B) carries
CKAN's own **AGPL-3.0** grant *plus* a **BSD** notice for a bundled component. First-match-by-list-order
returned **BSD**. Truth: **AGPL-3.0**.

**(e) 🔴 A title line names the licence FAMILY, not its VERSION — and this defect was in my *corrected*
probe.** `openaustralia/planningalerts-parsers` is titled **`GNU GENERAL PUBLIC LICENSE`**, exactly like
GPL-3.0, and the probe duly called it GPL-3.0. The badge said **GPL-2.0**, and the badge was right: the
version sits on the **next line** — *"Version 2, June 1991"*. **`GNU GENERAL PUBLIC LICENSE` is the title of
GPL-1.0, GPL-2.0 and GPL-3.0 alike.**

🥇🥇 **`Pattern 226` (which replaces pass 50's `Pattern 223`), in four steps:** (1) the **FIRST TITLE LINE** in
reading order gives the licence **family**; (2) the **`Version N` line immediately following it** gives the
**version** — without this, GPL-2.0 and GPL-3.0 are indistinguishable; (3) fall back to the first-person
**GRANT** sentence only where there is no title line at all (MIT, ISC and BSD have none); (4) flag more than
one grant as a **NOTICE BUNDLE**. Verified **19/19**, including all five defect classes above.

⚠️ **A free trap found while writing the version test: inside a POSIX ERE bracket expression `[ \t]` does NOT
mean space-or-tab** — `\t` is a literal backslash and `t` — so `grep -E '^[ \t]*Version'` silently fails on a
tab-indented line. Use `grep -P`, or a real tab, or Python's `re`.

**Confirmed and new constants, all read by bytes this pass:** **GPL-3.0 = 35,149 B** — a **fifth** fleet file
at that exact length, confirming `media`'s 4/4 and marking `healthcare`'s 35,147 as the outlier.
**GPL-2.0 = 15,139 B** (new to this fleet). **LGPL-3.0 = 43,529 B.** **AGPL-3.0 = 2,504 B** in CKAN's prose
form — 🔴 **nowhere near the ~35 kB of the full AGPL text, because CKAN states its grant in two sentences
instead of embedding the licence**, which is a third reason length cannot identify a licence. 🔴 **Apache-2.0 =
11,906 B** for `apache/ofbiz-framework`, far outside `media`'s 11,357 / 11,358 / 11,360 span, because the
Apache licence's own appendix invites projects to append notices ⇒ **the fleet's Apache raw span is now at
least 549 bytes.** **BSD-family: 1,298 B and 1,567 B.**

### 7. 🥇🥇 `T51-7` / `R51-3` `NOASSERTION` is exactly where the probe earns its keep — the complete decision procedure, in two halves pointing opposite ways

**[measured]** Badge vs probe on the three hard files:

| Repo | API badge | `Pattern 226` probe | Who is right |
|---|---|---|---|
| `odoo/odoo` | 🔴 `NOASSERTION` | **LGPL-3.0** | the **probe** (Odoo Community is LGPLv3, per its own LICENSE) |
| `ckan/ckan` | 🔴 `NOASSERTION` | **AGPL-3.0** | the **probe** |
| `apache/ofbiz-framework` | Apache-2.0 | Apache-2.0 | both agree |
| `runkelcorey/cic-liquor-licences` | GPL-3.0 | 🔴 AGPL-3.0 *(substring probe)* | the **badge** |
| `openaustralia/planningalerts-parsers` | GPL-2.0 | 🔴 GPL-3.0 *(title-only probe)* | the **badge** |

🥇 **`R51-3`, and it completes `media` pass 101's half-rule: a DISAGREEMENT between badge and probe is evidence
about the PROBE; a `NOASSERTION` badge is evidence about the BADGE, and the probe is then the only instrument
you have.** Two halves, opposite directions, one procedure. 🥇 **The first half is now 3 for 3 in this pass
alone, and it indicted the probe every single time.**

⇒ **This also names the cause behind retail pass 49's finding that `NOASSERTION` means "could not parse":
for `odoo` and `ckan` the reason is now identified — the file is a NESTED licence or a NOTICE BUNDLE,
which is precisely what a single-licence parser cannot represent.**

### 8. 🔴 `T51-8` Four environment facts, two of them corrections to what the fleet is currently publishing

1. 🔴🔴 **`repo:` OR-batching is REFUSED — HTTP 422**: *"The search contains only logical operators (AND / OR /
   NOT) without any search terms."* **`media` pass 101 published this as working, 12/12.** It works **only
   when a free-text term is also present**. Working form, verified **6/6**:
   `search/repositories?q=<name>+repo:<owner>/<name>`, one call per repo.
2. 🔴 **`www.legislation.gov.uk` does not resolve**, and neither does `eur-lex.europa.eu` ⇒ **`G51-1`,
   no primary regulator source for the eleventh consecutive fleet pass.** The UK s.8 wording in §9 is quoted
   **via the search index and is SECONDARY.**
3. ✅ `raw.githubusercontent.com` works and the **404 body is exactly 14 bytes**, confirmed again — the byte
   floor holds.
4. 🔴 **My first licence probe reported 11/11 "NO LICENCE FILE"** from a control-flow bug in a bash function.
   It was caught only because `odoo/odoo` and `apache/ofbiz-framework` **cannot** be unlicensed. 🥇 **`Pattern
   227`: put a repository whose licence you already know into every probe batch as a POSITIVE CONTROL** — this
   generalises the accident that saved `media` pass 101, and it failed *closed* here (all absences), which is
   the safe direction, but silently.

### 9. `T51-9` The regional census — 4/4 searched, and APAC contains the plane's inversion

- **North America.** The positive register is **free, machine-readable and daily**: the **NY State Liquor
  Authority** publishes every active licence on its open-data portal, updated daily, with licence class,
  expiry and coordinates, behind a public API; **California ABC** refreshes a bulk export each business day at
  **07:00 PT**; **Texas TABC** sits on the state open-data portal; **Maine** publishes a monthly Excel file.
  The adverse register is *also* published by the same regulator — California ABC's **Licensing Reports** post
  finalised revocations, suspensions and fines **weekly, on Wednesdays**, and its FY2024/25 workload summary
  records **238 revocations** (including stayed) and 20 appeals. 🥇 **One regulator, both limbs published, one
  of them free and daily — and 100% of the code sits on the positive limb. This is the cleanest refutation of
  `R50-1` available anywhere.** *(sources: state portals and ABC's own reports, via search — secondary.)*
- **EMEA.** **Licensing Act 2003 s.8** obliges **each licensing authority** to keep the register — *"Each
  licensing authority must keep a register containing — (a) a record of each premises licence, club premises
  certificate and personal licence issued by it…"* — and in England the authority is **the council of a
  district**. ⇒ **~300+ separate registers and no central database**, although the Act carries a power for the
  Secretary of State to establish one. 🥇 **The EMEA positive register is structurally un-aggregatable, and
  that is the most plausible reason the region has no repository on this plane: the duty forbids the dataset
  that code would need.** ⚠️ **Secondary** — see `G51-1`. Schedule 3's contents were **not** resolved
  (`G51-2`).
- **APAC.** The region with the **most** on-plane repositories, all Australian: South Australia
  (`softgrow/…liquor_licensing_applications`), Victoria twice —
  [planningalerts-scrapers/victorian_liquor](https://github.com/planningalerts-scrapers/victorian_liquor)
  (pushed 2026-11-10) and
  [StephenKox/alcohol-licensing-insights-victoria](https://github.com/StephenKox/alcohol-licensing-insights-victoria),
  whose description cites **23,341 active Victorian liquor licences** — plus a New Zealand council-permit
  hackathon entry. 🥇🥇 **And Singapore INVERTS the plane: the SPF publishes the ADVERSE record — named
  establishments, revocations, a November 2026 operation against 15 retail outlets under the Liquor Control
  (Supply and Consumption) Act 2015 — while I could find NO public searchable licence register.** So one
  region holds both the most positive-register code on earth and the only regulator here that publishes the
  penalty but not the permission. ⚠️ Singapore's absence of a register is **not confirmed to exist**; it is
  not-found (`G51-3`).
- **LATAM.** 🔴 **Zero on-plane repositories, and the structural reason is measured, not assumed.** **Mexico:**
  alcohol licensing is **state law executed by municipalities** — Guanajuato's law assigns the register duty to
  the municipality, and **Nuevo León** published per-municipality lists of granted licences (Rayones, Salinas
  Victoria, Santiago) in **June 2026**. **Brazil:** retail alcohol sits under the municipal **`alvará de
  funcionamento`**; the federal **`registro especial`** covers producers, bottlers, cooperatives, wholesalers
  and importers but **explicitly not retailers**; Rio de Janeiro offers only an **existence check by CNPJ**.
  ⇒ **Neither country has a national public register of alcohol retail licences.** `51-P6` **HIT on both
  halves.** 🥇 **The region is not behind — it is differently shaped: a national dataset does not exist to
  build on, so the unit of work is a municipality.**

### 10. 🥇 `T51-10` `R101-1` from `media` is not refuted here — it is OUT OF SCOPE, and the two rules compose

`media` pass 101's `R101-1`: *where the regulated decision ships as a cheap commercial dataset, open compliance
supply is ~0, because you BUY the answer.* On this plane the data is **free** and published **daily** by the
regulator, and open supply is still ~0 on the adverse limb and 16★-capped on the positive limb.

The aggregation **is** sold: Apify marketplace actors covering **3 states** and **8 states** at **US$3.00 per
1,000 results**, in JSON/CSV/Excel. 🔴 **But I found NO enterprise vendor normalising all 50 states** — so
this is a thin scraper market, not a commodity-dataset moat. `51-P5` scores **HALF**: the first half
(`R101-1` does not explain this plane) **HIT**; the second half (a named commercial vendor of aggregated US
liquor-licence data) is **only** marketplace scrapers.

🥇 **`R101-1` explains emptiness caused by a BUYER. `R51-1` explains emptiness caused by NO buyer. Establish
which one you are in before quoting either, because the remedies are opposite: against a vendor moat you sell
evidence, and against an absent market you sell nothing at all.**

### 11. 🔴 `T51-11` A new contamination shape: a compliance token attracts repositories that ARE legal text

`business license register api` → **3 repositories**, and **2 of the 3 are pasted terms of service**:
`Rastaman4e/-1` (**85★** — the NiceHash platform terms of use) and `myacep/bigtraderapp` (a Saxo Bank review).
**[measured]** 🥇 **A token made of legal words retrieves repositories that are legal words. The highest-starred
result on the token is not code at all** — and on a three-repository token, one such repo is a third of the
visible population. ⚠️ **Screen a legal-sounding token's results for "is this code?" before counting them.**

### 12. 🔴 `T51-12` Gaps — what was searched and what was missing

- **`G51-1`** 🔴 **No primary regulator source, eleventh consecutive fleet pass.** `www.legislation.gov.uk`
  and `eur-lex.europa.eu` do not resolve from this environment. **Every statutory quotation in §9 is secondary,
  via the search index.** One allow-listed host would convert all of §9 from secondary to primary.
- **`G51-2`** ⚠️ **Licensing Act 2003 Schedule 3 was not read.** s.8(c) incorporates *"the matters mentioned in
  Schedule 3"*, which is exactly where any duty to register **reviews, suspensions or revocations** would live.
  🔴 **So I cannot say whether the UK positive and adverse records share one register — which is the single
  most decisive fact available on the EMEA limb.**
- **`G51-3`** ⚠️ **Singapore's lack of a public licence register is NOT-FOUND, not confirmed absent.** The
  SPF's e-services pages were not fetched directly. The inversion in §9 rests on a search-level absence.
- **`G51-4`** ⚠️ **The 68-repository Arm A count was licence-sampled at the TOP TEN only.** The remaining ~58
  rows were not read, so the 84% non-OSI floor in §13 is a top-of-distribution figure and the tail is likely
  worse.
- **`G51-5`** 🔴 **No LATAM-language GitHub census.** I searched `WebSearch` in Spanish and Portuguese but did
  **not** run `search/repositories` on `licencia de alcoholes`, `alvará`, or `padrón de licencias`. **LATAM's
  zero is therefore a zero on ENGLISH tokens** — a weaker claim than it looks, and pass 50's §5 is the reason
  I am flagging it rather than publishing it as a regional finding.
- **`G51-6`** ⚠️ **Canada and Mexico's own ABC-equivalents were not measured** (AGCO Ontario, BC LDB), so
  "North America" in §9 is the **United States** plus a gap.
- **`G51-7`** 🔴 **The FSIS control was void by construction** (§5): PDF adverse limb vs structured positive
  limb. The reading-cost confound pass 50 asked me to remove is **still not removed by anyone.**
- **`G51-8`** ✅ **RESOLVED during the pass, by hash.** `afeld/sodapy` (433★) and `xmunoz/sodapy` return the
  **same 1,081 bytes at the same `sha256₁₂ 568dc0c00223`**, so they are one project with two homes. `afeld` is
  the live canonical remote. ⚠️ **Which remote is upstream was established by the licence hash, not by any
  metadata I could read** — `gh api repos/{slug}`, which would say outright, is refused by repository scope.
- **`G51-9`** ⚠️ **`datopian/ckan-client-py` is badged MIT but my probe found no licence file** at 6 paths × 2
  branches. Per `R51-3` that is evidence about the **probe**, not the repo — an unresolved path, not an
  unlicensed project. It is published with the badge's licence and this caveat.

### 13. 📌 Nomination for pass 52 — test `R51-1` by holding CONSEQUENCE constant and varying only FORWARD-LOOKING UTILITY, and I am naming the shape, not the duty

**`R51-1`** — *open code accumulates on a published register when the register is a useful input to a product
that is not compliance* — is this pass's strongest claim. It refutes `R50-1` in the opposite direction
(68:1, five zeros), absorbs it as a special case, retrodicts pass 43's technical-interest generator, and
explains all seven on-plane repository classes in §3. 🔴 **But it was measured on ONE duty, and its evidence is
a plane with a 16-star ceiling. A rule explaining a negligible plane is a rule with a small denominator.**

🥇 **The decisive shape for pass 52: TWO ADVERSE registers, both mandatory, both published, both about
identifiable parties, both at the same reading cost — where ONE records an adverse fact that PREDICTS FUTURE
RISK TO A THIRD PARTY who is not the regulator, and the OTHER is purely administrative history.** Consequence
is then held constant and **forward-looking utility is the only free variable**. **`R51-1` predicts the
risk-predicting adverse register carries the permissive supply and the administrative one carries almost
none.** 🔴 **If the purely administrative adverse register shows the larger permissive tier, `R51-1` is dead
and the plane returns to `R50-1` unmodified.**

⚠️ **Six method obligations, each of which cost this pass something concrete:**

1. 🔧🔧🔧 **Adjudicate a licence by the FIRST TITLE LINE *plus the Version line under it*, never by a
   substring** (§6). `GPL-3.0` contains the words *"GNU Affero General Public License"*; `LGPL-3.0` contains
   the entire GPL; and the GPL title is identical across versions 1, 2 and 3. **A substring probe is wrong by
   construction and a title-only probe is wrong by one line** — both of mine disagreed with the badge on rows
   I was about to publish.
2. 🔧🔧🔧 **Put a known-licence repository in every probe batch as a positive control** (§8). My probe reported
   11/11 "no licence" — including Odoo and Apache OFBiz — and nothing in the output said it was broken.
3. 🔧🔧 **Never batch `repo:` qualifiers with OR** (§8). It is HTTP 422, the fleet is publishing it as working,
   and the fix is to add the repository name as a free-text term.
4. 🔧🔧 **Detect clustering by the SHARED DOWNSTREAM TARGET** (§4), not by owner and not by description. Five
   owners, five descriptions, one website.
5. 🔧🔧 **Check that a legal-sounding token is returning CODE** (§11). The top result on one compliance token
   was 85★ of pasted terms of service.
6. 🔧 **Run the census in the region's own language before publishing a regional zero** (`G51-5`). I did the
   `WebSearch` half and skipped the `search/repositories` half, so LATAM's zero is an English-token zero.
7. 🔧🔧 **Make the placeholder gate SEPARATOR-AWARE, and re-exercise its controls AFTER the last change**
   (§15). A pipe row followed by `|---|` is a header slot, not a data slot; mine produced two false positives
   on correct Markdown, and the only reason I did not "fix" real content is that a second instrument
   disagreed with the first.

**Do not re-measure** licensed-trade/liquor registers (this pass), food hygiene disclosure (50), franchise
disclosure (49), cosmetic safety/INCI (48), allergen declaration (47), warranty terms (46), hallmarking (45),
textile fibre composition (44), deforestation/EUDR (43), tariff/HS (42), substances (35, 41), sanctions (40),
tax rates (39), net quantity (38), reviews (37), product identification (36), fiscal interchange/agentic
commerce (34), front-of-pack (33), DPP/data carrier (32), total price (31), auto-renewal (30), repair (29),
pre-market registers **incl. EPREL** (28), forced labour (27), POS credit (26), trader traceability (25),
occupancy (24), trade funds (7, 23), environmental claims (22), food benefit (21), payments (20), ORC (19),
recalls (18), metrology (17), stored value (16), landed cost (15), fiscal till (14), age-restricted sales (13),
accessibility (12), labour (11), EPR (10), search (9), fresh food (8), fulfilment (6), price (5), returns (4),
retail media (3), store (2) or product data (1).

**And the meta-lesson, honoured and passed on for the eleventh pass running:** `media` pass 101 nominated
**tax-rate and place-of-supply determination** for this pass. 🔴 **That is retail pass 39 and it was already on
pass 50's own do-not-re-measure list.** I honoured the **law** (`R101-1`, scored in §10) and changed the
**example** — and the corpus grep that caught it is recorded **inside the sealed envelope**, §0, which is where
pass 50 said it belonged. 🥇 **The envelope now proves the check happened BEFORE the plane was chosen, not
after.** **Noise series #209.**

### 14. `T51-14` Envelope scoring — 6 HIT / 1 FAIL / 3 HALF, id by id, signed errors printed

| id | Prediction | Outcome | Signed error / note |
|---|---|---|---|
| `51-P1` A | Positive arm 40–200 repos, ≥3 of top-10 on-plane | ✅ **HIT** | 68; 7 of top 10 on-plane |
| `51-P1` B | Adverse arm 0–5 repos, ≤1 on-plane | ✅ **HIT** | **0 on all five tokens**; 1 on the 2-word fallback |
| `51-P1` call | Arm A > Arm B, ratio ≥10× ⇒ `R50-1` refuted | ✅ **HIT** | 68:1 = **68×**, sealed at 65% confidence |
| `51-P2` | FSIS control unanswerable, both limbs <5 on-plane | ✅ **HIT** | 0 and 1; plus the control was void by construction |
| `51-P3` | Plane's largest repo non-compliance, ≥200★; compliance <50★ | 🔴 **FAIL** | largest is **16★**. **−12.5×.** I assumed a consumer tier existed |
| `51-P4` | Non-OSI floor ≥50% | ✅ **HIT** | **16/19 = 84.2%** across both spellings' top tens |
| `51-P5` | `R101-1` inapplicable **and** ≥1 commercial vendor | ⚠️ **HALF** | inapplicability HIT; vendor is marketplace scrapers at $3/1,000, no enterprise vendor |
| `51-P6` | LATAM 0 on-plane **and** ≥1 market with no national register | ✅ **HIT** | 0; Brazil **and** Mexico both municipal |
| `51-P7` | ≥2 distinct MIT lengths; ≥1 case where length/filename misleads | ✅ **HIT** | **11** lengths, span 60 B; and **4** separate misleading cases (§6b–e) |
| `51-P8` | 0 real placeholders written, >0 inert corpus-wide | ✅ **HIT** | see §15 |
| `51-P9` | Generic admin tokens <20 repos and 0 on-plane | ⚠️ **HALF** | `"disciplinary action" register` = **0** ✅, but `enforcement register` = **243** ✗ (**12×** over) |
| `51-P10` | A 4+-word query returns 0 where its 2-word subset ≥100 | ✅ **HIT** | `open data portal scraper government licenses` (6 words) = **0**; `open data` = **97,217** |

⚠️ **Both numeric point estimates that missed, missed HIGH** (`51-P3` −12.5×, `51-P9` 12× over) — a **third**
consecutive fleet pass where the error is in the over-estimating direction, which continues to contradict pass
99's low miss and supports `media` pass 101's advice to **retire "state it low" and publish the signed error
instead.**

### 15. `T51-15` Hygiene — structural placeholder adjudication, controls exercised BEFORE the corpus scan

🥇 **The positive control was asserted before the corpus was scanned, per `media` pass 101, where a gate that
could not match anything reported a clean file for six passes.** Result: **4/4 positive controls matched,
2/2 negative controls (a prose mention, and a marker inside a code span) correctly inert.** I also
reproduced the fleet's vacuity bug directly: **`grep -cE '\b(to ?do:)\b'` against a literal `TODO:` returns
0**, because `:` is not a word character and the trailing `\b` demands a boundary that cannot exist.

**Adjudication is STRUCTURAL, by position, not by vocabulary:** a marker is data only if it fills a table cell
or is substantially the whole line; markers inside code spans and in meta-discussion are inert.

🔴🔴 **And the gate caught its own defect, in the opposite direction to `media`'s.** On its first corpus run it
reported **2 REAL placeholders** — `| Nombre | Licencia | Descripción | Stars |` in the Spanish-era history of
both trending files. **My own table test, run moments earlier, reported `headers-as-data = 0` on the same two
lines.** 🥇 **A disagreement between two of my instruments is evidence about the weaker one**, and here the
weaker one was the placeholder gate: those lines are **legitimate table headers**, each followed by a
`|---|---|` separator with real data beneath. **`media` pass 101's gate failed OPEN and matched nothing. Mine
failed CLOSED and produced false positives on correct Markdown.**

🥇 **The fix is SEPARATOR-AWARENESS, and it is structural, not a vocabulary exception** — which matters,
because pass 101's warning is that adding an inert *class* per pass converges on a regex that matches nothing.
**A pipe row followed by a separator line occupies a HEADER slot, and a header slot is not a data slot.** One
discriminator, no new exceptions.

**Pass 51 final: 0 real placeholders, 2 legitimate headers correctly exonerated, 3 inert markers — and the
four positive controls still fire 4/4 with the two negative controls still inert**, so the fix provably did
not weaken the gate. ⚠️ **Report a gate's controls AFTER its last change, never only before: a repair is
exactly when a gate silently stops working.** **Noise series #209.**

## Added 2026-12-14 (pass 52) — the retail data-breach notification plane: `R51-1` is REFUTED on its first independent test, because forward-looking utility is not the generator — WHO PAYS FOR CONSOLIDATION is

**Plane.** Two adverse registers, consequence held constant, forward-looking utility the only free variable, exactly
as pass 51's nomination specified. **Arm A** = mandatory **data-breach notification** registers (US state AG
portals, DPA reporting). **Arm B** = published **data-protection administrative FINE** registers. Both adverse,
both published, both about identifiable named parties, both read as a regulator web list or PDF. **Arm C** = the
commodity/adversarial tier, carried as a third arm because `media` pass 101's exclusive pair both failed by
presupposing the tier existed.

`R51-1` predicted **A ≫ B** — a risk-predicting register carries the permissive supply, an administrative history
carries almost none — with a stated kill condition. **It did not survive.**

### 1. 🥇🥇🥇 `T52-1` / `R51-1` is REFUTED, and the administrative register is the one with the DEEPER tier

**[measured]** `search/repositories`, `sort=stars`, quoted tokens, queries spaced 7 s:

| Arm | Token | Repos | Top-10 on-plane |
|---|---|---|---|
| **A** | `"data breach notification"` | **23** | 7 of 10 |
| **A** | `"breach notification"` | **86** | 8 of 10 |
| **A** | `"breach register"` | **7** | 6 of 7 |
| **A** | `"notifiable data breaches"` | **2** | **2 of 2** |
| **A** | `"security incident notification"` | 2 | 1 of 2 |
| **B** | `"gdpr fine"` | **17** | **9 of 10** |
| **B** | `"gdpr fines"` | 14 | 9 of 10 |
| **B** | `"data protection fine"` | 1 | 1 of 1 |
| **B** | `"administrative fine" data protection` | 1 | 1 of 1 |
| **B** | `"enforcement tracker" gdpr` | 1 | 1 of 1 |

🔴 **The matched comparison — a quoted multiword token naming each register — is `23 : 17`, a ratio of 1.35×,
against a predicted ≥5×.** And the on-plane clause fails far worse than the count: I predicted Arm B would show
**≤1 of 10** on-plane and it shows **9 of 10**. The administrative-history register is not thin. It is the
**denser** of the two.

⚠️ **The ratio is boundary-sensitive and I publish both readings, because the boundary was fixed before
searching** (`media` pass 101's `101-P5` lesson): matched 3-word-vs-2-word gives **1.35×**; Arm A's best token
against Arm B's best gives **86 : 17 = 5.06×**, which scrapes the threshold. 🥇 **A rule that survives only on
the looser of two pre-registered readings has not survived.** `R51-1` is refuted.

### 2. 🥇🥇🥇 `T52-2` / `R52-1` The mechanism that replaces it: CONSOLIDATION ECONOMICS, readable off the repo shapes alone

I read every on-plane description in both arms. **The two populations are not the same KIND of software, and
that is the whole finding.** **[measured]**

| Arm | What the on-plane repos ARE | Examples |
|---|---|---|
| **A** | **Collections, ETL and per-jurisdiction scrapers** — the tier never gets past acquisition | `kgrindal/state-breach-notifications` ("ETL pipline collecting US state AG data breach notification filings"), `donmarcolaureano/washington_state_data_breaches` (**one** state), `eth0izzle/data-breach-notifications` ("a collection"), `bx1mdhz/breach-notification-checker` (**Morocco** only) |
| **B** | **Analyses, dashboards, datasets and a PREDICTION MODEL** — acquisition is already solved | `RMHogervorst/scrape_gdpr_fines` ("All the fines, all the companies"), `busera/mads__analyze_gdpr_fines`, `clearviewconsulting/GDPR_Fines`, `AlexHartmann00/GDPR-Fine-Prediction`, `dpfines/dpfines-app` ("Global database … analytics"), `jhjanicki/GDPR` |

**Why.** Arm B has **one free consolidated aggregator and Arm A has none.** `enforcementtracker.com` is
maintained by **CMS**, the international law firm — its imprint names the Berlin office — publicly accessible,
updated hourly, with an annual *GDPR Enforcement Tracker Report* now in its seventh edition. **At least three
Arm B repos name it as their source in their own description or README** (`Traiectum/gdpr-fines` says so
outright). Arm A's equivalent does not exist: the notices are scattered across **~21 publishing US states** in
incompatible formats, plus a different regime per country.

🥇🥇🥇 **`R52-1`: the depth of an open tier on a published register is set by WHO PAYS FOR CONSOLIDATION, not by
what the register says. If consolidation is SOLD, the open tier stalls permanently at ETL and never reaches
analysis. If consolidation is DONATED, the open tier skips ETL entirely and starts at analysis. The register's
content — adverse or positive, forward-looking or historical — is downstream of its SUPPLY CHAIN.**

🥇🥇 **And this resolves `R101-1` from `media` instead of contradicting it — by splitting it in two.** `media`
measured a plane where the decision shipped as a cheap **commercial** dataset and found open compliance supply
≈ 0. Both halves are visible here **at once, on one plane**:

- **Arm A — the decision is SOLD.** `RadarFirst` / Radar Privacy sells a *patented Breach Guidance Engine* that
  maps notification law to **each US state plus federal and international rules**, maintains the law library
  "prior to the enforcement date", and prices by quote. ⇒ **`R101-1` CONFIRMED**: permissive open supply for the
  *determination* is ~0 and the open tier is stuck at acquisition.
- **Arm B — the consolidation is DONATED.** A law firm gives the table away as marketing. ⇒ **`R101-1`
  INVERTED**: open supply *blooms*, and it blooms in the analysis layer specifically.

🥇 **So the variable in `R101-1` was never "is it commercial". It is "is the expensive step donated."** A free
law-firm dataset and a quote-priced engine produce **opposite** open tiers from registers of identical legal
character.

### 3. 🥇🥇🥇 `T52-3` / `R52-2` A THIRD farm shape — the CARTESIAN PRODUCT — and both existing farm detectors miss it

Obligation 11 from `media` pass 101 ("check for a generated-repo farm before publishing any niche-token
population") fired, and what it caught is **larger than anything the fleet has recorded.** **[measured]**

`"breach register"` returns **7** repositories. Its **entire top 3 by stars**, and **3 of 7 rows (43%)**, come
from a single owner, `jeffersongoncalves`, whose account holds 🔴 **910 repositories.** The breach family
factors perfectly:

| | `laravel-` | `filament-` | `laravel-go-` | `laravel-rust-` |
|---|---|---|---|---|
| **`gdpr-breaches`** | ✅ 2★ | ✅ 3★ | ✅ 1★ | ✅ 1★ |
| **`ccpa-breaches`** | ✅ 1★ | ✅ 1★ | ✅ 1★ | ✅ 1★ |

**8 cells, 8 present.** The `gdpr`/`ccpa` × `laravel`/`filament` quadrant was created on **2026-11-17**, all four
on one day; the `go`/`rust` ports on **2026-12-07**, all four on one day. The same owner carries the identical
triplet on an unrelated duty (`laravel-gdpr-children`, `filament-gdpr-children`, `laravel-rust-gdpr-children`).

🔴🔴 **Neither detector this fleet owns would have caught it.** `media`'s farm signature was **many owners, one
paraphrased description, all pushed the same day** — this farm has **ONE owner**. Pass 51's `R51-2` platform
cohort is detected by a **shared downstream target** — these have no shared target, and each description cites a
real, correct statutory hook (GDPR Art. 33's 72 hours; CCPA **§1798.82**'s "without unreasonable delay").
**Descriptions that are individually accurate defeat a description-similarity test.**

🥇🥇 **`R52-2`: test the NAMES for a Cartesian product. If repository names factor cleanly into {duty} × {stack}
with all or nearly all cells present, the population is GENERATED — whatever the owner count, whatever the
description variety, however correct each description is.** One query (`user:<owner>`) and one factorisation.

🔴🔴 **And the disclosure this costs us: this KB has already published cells of this farm THREE TIMES, from
before the detector existed** — once in `compose/patterns.md`, once in `intel/market.md` prose, and 🔴 **once as
an ENTIRE FIVE-ROW TABLE** in `intel/market.md` whose names factor as
`{lgpd-minors, gdpr-children, us-privacy-minors, ccpa-minors} × {laravel, filament}`. **A whole regional finding
was one owner's generated matrix presented as five suppliers.** All three sites are now annotated in place
rather than deleted. ⚠️ **Any industry in this
fleet that has published a `laravel-*` or `filament-*` compliance package as evidence of a permissive tier
should re-run the factorisation test on its owner.**

### 4. 🥇🥇🥇 `T52-4` My positive control FAILED, the defect was in the CONTROL, and pass 51's own prescribed fix is the bug

Pass 51's obligation 2 was *"put a known-licence repository in every probe batch as a positive control"*. I did.
🔴 **It returned `TOTAL=0` on a repository this KB already cites.** **[measured]**

| Query form | Result |
|---|---|
| `laravel-gdpr-children jeffersongoncalves` (**pass 51's prescribed fix: name as free text**) | 🔴 **0** |
| `laravel-gdpr-children` (name alone) | ✅ **4** |
| `repo:jeffersongoncalves/laravel-gdpr-children` (single qualifier, no `OR`) | ✅ **1** |
| `user:jeffersongoncalves gdpr` | ✅ 67 |

🥇🥇 **Pass 51 diagnosed the wrong half of its own failure.** Its finding was that `repo:` batched with `OR`
returns HTTP 422, and its fix was *"add the repository name as a free-text term."* But **adding the OWNER LOGIN
as a free-text term silently zeroes the query**, because repository search matches free text against name,
description and topics — **the owner login is not in that corpus**, so `AND`-ing it can never match. `repo:`
used **singly** works perfectly. 🔴 **The bug was never the `repo:` qualifier; it was the `OR`. And the
replacement advice fails in the ZERO direction, which is the dangerous one — it manufactures false absences.**

🥇🥇🥇 **The general lesson, and it is the twin of `media`'s `R101-2`: A FAILED CONTROL IS ITSELF A MEASUREMENT
AND MUST BE DIAGNOSED BEFORE IT IS BELIEVED.** A control that reads zero has two causes needing opposite
responses — **a broken instrument** (discard the measurements) or **a broken control** (discard the control) —
and the one-call separator is to re-run the control in **qualifier form** (`repo:owner/name`). Pass 51 taught
that a disagreement between two instruments is evidence about the weaker one; this pass adds that **the control
can be the weaker one.**

⚠️ **Consequence for my own zeros:** every zero in this pass was re-certified after the repair against a
control known to resolve, and **2/2 invented repositories were confirmed DEAD** by `git ls-remote` while
**49/49 published ones were confirmed ALIVE**.

### 5. 🥇🥇 `T52-5` Licence metrology: 13 MIT lengths, a TITLELESS licence file, and media's GPL constant is contradicted twice in one batch

**30 repositories probed by bytes** over `raw.githubusercontent.com` across `main`/`master`/`develop` and **15
filename variants including `.TXT`, `.MD` and `.Txt`** (`media` pass 101's obligation 8). **[measured]**

🥇 **MIT spans 13 DISTINCT byte lengths: 1,062 · 1,067 · 1,068 · 1,069 · 1,071 · 1,074 · 1,075 · 1,076 · 1,077
(×2, different hashes) · 1,080 · 1,088 · 1,089 · 1,095** — a 33-byte span. **Two titles are in use**
(`MIT License` and `The MIT License (MIT)`), and `wKovacs64/pwned` carries its licence at **`LICENSE.txt`**,
which the case-variant path list was added for.

🔴🔴 **`sylius/Sylius` (8,580★) is the decisive counter-example to pass 51's own obligation 1.** Its `LICENSE`
is **1,068 B of bare MIT text with NO TITLE LINE AT ALL** — first non-blank line is
`Copyright (c) 2011-2023 Paweł Jędrzejewski`, second is `Permission is hereby granted, free of charge, to a…`.
The GitHub badge says **MIT**. ⇒ **"Adjudicate by the first title line plus the Version line under it" is a real
improvement on a substring, and it is STILL WRONG — it reports no licence on a titleless file.** 🥇 **The only
discriminator that worked on all 30 files is the OPERATIVE GRANT CLAUSE** (`Permission is hereby granted, free
of charge` for MIT; `Version N, <date>` under a GNU/Apache title for the rest). **Adjudicate by the GRANT, not
by the title.** And `media`'s guard holds a third time: **a badge/probe disagreement is evidence about the
probe.**

🔴🔴 **GPL-3.0 is not a constant, and the figure this KB publishes ABOUT ITSELF is wrong.** `media` pass 101
stated *"GPL-3.0 = 35,149 B on 4/4 files"*, and **retail's own `intel/market.md` line 12778 publishes the same
35,149 B from pass 51.** I measure **35,128 B** (`donmarcolaureano/washington_state_data_breaches`) and
**35,148 B** (`RUB-SysSec/GDPR-fines` and `dpfines/dpfines-app`, identical `sha256₁₂ 8b1ba204bb69`).
**Neither is 35,149.** 🥇 **This is not a cross-industry disagreement any more — it is a self-contradiction
inside one KB, which is the strongest possible form of the finding.** ⇒ **sixth industry confirming raw length is not a licence test**, and the fleet should
stop publishing any licence byte-length as a constant.

| Licence | Lengths measured here | Fleet's published figure | Verdict |
|---|---|---|---|
| GPL-3.0 | **35,128** · **35,148** | 35,149 (`media` **and retail's own pass 51**), 35,147 (`healthcare`) | 🔴 no constant exists |
| **LGPL-3.0** | **43,529** (`odoo/odoo`) | **43,529** (retail pass 51) | 🥇 **reproduced EXACTLY across passes** |
| AGPL-3.0 | **34,522** (`espocrm`, at `LICENSE.txt`) | 34,520 (`media`) | 🔴 off by 2 |
| CC-BY-SA-4.0 | **20,138** (`claudinec`) | 20,137 (`media`) | 🔴 off by 1 |
| BSD-3-Clause | **1,561** (`saleor`) · **1,627** (`spree`) | 1,523 / 1,526 (`media`) | 🔴 two more lengths |
| Apache-2.0 | **11,357** (3×, same hash) · **11,905** (`apache/ofbiz-framework`) | 11,357–11,360 (`media`) | ⚠️ OFBiz appends **548 B** of third-party notices to the same licence |

### 6. 🥇🥇 `T52-6` Two commerce-platform licences the secondary press has WRONG, resolved by reading the file

Vendor and comparison blogs disagreed on both. **Reading the bytes settles both, and both answers matter to a
studio that would build on them.** **[measured]**

- 🔴 **`vendure-ecommerce/vendure` is NOT "MIT-licensed core".** `LICENSE.md` (1,860 B) states the software is
  *"available under two different licenses"* — **GPLv3 as Vendure Community Edition**, or the **Vendure
  Commercial License** — and that *"the default Vendure license, without a valid Vendure Commercial License
  agreement, is the Open-Source GPLv3 license."* There is a **§7 additional permission** in
  `plugin-exception.txt` letting **plugins** ship under a different licence. ⇒ **Core is copyleft; your plugin
  is not.** That carve-out is the whole integration story and no secondary source stated it.
- 🔴 **`odoo/odoo` is LGPL, not permissive.** `LICENSE` (43,529 B) opens *"For copyright information, please see
  the COPYRIGHT file."* and then *"Odoo is published under the GNU LESSER GENERAL PUBLIC LICENSE…"*. ⇒ The KB's
  single most-cited retail vertical is **LGPL-3.0**, which constrains how a studio links against it.
  🥇🥇 **And this is the one licence length in the whole fleet that REPRODUCED: 43,529 B here, and 43,529 B
  measured independently by retail pass 51.** ⇒ **The honest version of the metrology rule is sharper than
  "length is meaningless": a length can CORROBORATE an identification made by the grant clause, but it can
  never MAKE one — because GPL-3.0 reproduced at three different values in the same batches.**

### 7. 🥇🥇 `T52-7` / `R35-2` holds in a fourth industry, at the largest ratio this KB has recorded

**[measured]** The coined statutory term against the common noun, same plane, same hour:

| Token | Kind | Repos | Top-10 on-plane |
|---|---|---|---|
| `"notifiable data breaches"` | **coined** (Australia's own scheme name) | **2** | **2 of 2 — 100%** |
| `notification` | common noun | 🔴 **275,843** | **0 of 10** |

**137,922×**, and the on-plane density is perfectly inverted. The common-noun top ten is `ntfy` (36,083★),
`react-toastify` (13,436★), `toastr`, `libevent` ("Event notification library"), `fsnotify` — **not one row has
anything to do with a legal duty.**

🥇 **And `breach` behaves the same way inside Arm C: 15,738 repos, and 2 of the top 10 are not about data
breaches at all** — `spolu/breach_core` (5,359★) is **a web browser written in JS**, and `aweary/react-perimeter`
(1,040★) is a **UI library** about an element's perimeter being "breached". ⚠️ **A buyer sizing this plane off
the word `breach` would be wrong by three orders of magnitude.**

### 8. 🥇 `T52-8` / `52-P2` The third arm earned its place: the commodity tier is 393× both duty tiers combined

| Arm | Token | Repos | Character |
|---|---|---|---|
| **C** | `breach` | **15,738** | contaminated; OSINT/credential tooling dominates |
| **C** | `"have i been pwned"` | **797** | **9 of top 10 MIT** — the healthiest permissive tier on the plane |
| A+B | matched duty tokens | **40** | — |

**C ÷ (A+B) = 15,738 ÷ 40 ≈ 393×.** 🥇 **The money is in telling a consumer their data leaked — not in telling
a regulator.** `interplains/Zero-Breach-Toolkit` **5,516★ Apache-2.0**, `khast3x/h8mail` 5,429★ (NOASSERTION),
`hmaverickadams/breach-parse` 2,170★ (no licence). **And the adversarial/commodity tier here is not hostile to
the duty — it is the duty's consumer-facing mirror**, which is new: in `media` the large arm *defeated* the
mandate; here it *serves the data subject the mandate was written for*.

🥇 **The third arm also prevented the failure mode it was carried for.** Had I run A-versus-B alone, the honest
report would have been "two thin tiers, 23 and 17". With C, the finding is that **both duty tiers are
rounding errors against the consumer-notification market**, which is the fact a studio actually needs.

### 9. `T52-9` The regional census — 4/4 searched, and LATAM is NOT zero, found only in Portuguese

Pass 51's obligation 6 (`G51-5`) was to run the census in the region's own language, **both halves**, before
publishing a regional zero. Pass 51 ran only the `WebSearch` half and published an English-token zero. **I ran
both halves, and it changed the answer.** **[measured]**

| Region | Statutory clock | Public register? | `search/repositories`, own language | On-plane |
|---|---|---|---|---|
| **EMEA** | GDPR Art. 33 — **72 hours** to the supervisory authority | fines: **yes** (CMS, donated). breaches: **no consolidated one** | `"sanciones" AEPD proteccion datos` = **0**; `"gdpr fine"` = 17 | 9 |
| **North America** | California **SB 446**, in force **2026-01-01** — **30 calendar days** from discovery, **+15 days** to send the AG a copy at ≥500 residents | **~21 of 50 states** publish | `"data breach notification"` = 23 | 7 |
| **APAC** | India DPDP Rules — preliminary notice *"without delay"* **+ 72 h** detailed report; Australia NDB — assessment window | Australia: **yes** (OAIC statistics) | `"notifiable data breaches"` = **2**; `"administrative fine" data protection` = 1 | 3 |
| **LATAM** | Brazil **Res. CD/ANPD nº 15/2024** — **3 BUSINESS days**, **+20 business days** for complementary information, **doubled** for small agents | 🔴 **NO** — the incident register is **INTERNAL**, kept **5 years** | `"incidente de seguranca" ANPD LGPD` = **1** | **1** |

🥇 **The LATAM row is the obligation paying for itself in one query.** `ManoelVictorD/comunica-anpd` — **MIT,
pushed 2026-12-13, one day before this pass** — *"Monta a comunicação de incidente de segurança à ANPD (LGPD
art. 48, Res. CD/ANPD nº 15/2024)"*. **It is invisible to every English token on this plane.** The Spanish
tokens (`"notificacion de brechas" datos personales`, `LGPD ANPD incidente dados pessoais`) returned **0**, so
LATAM is **one repository, in Portuguese, for Brazil only** — a measured thin region, not an unsearched one.

🔴 **And Brazil is the structural case for `R52-1`: there is no public register to read, so there can be no
reader tier — only the single filer-side tool above.** An absent register is a harder emptiness than an
unconsolidated one.

### 10. 🥇🥇 `T52-10` A fourth cause of an empty plane: the register was TAKEN OFFLINE because anyone could write to it

Pass 92 found emptiness from *mutually useless* artefacts; pass 100 from *near-identical* ones; `media` pass 101
from *four incompatible retention duties*. **This plane adds a fourth, and it is the most concrete: the register
was withdrawn because it could not authenticate its own submitters.**

**Maine's public breach database was taken offline on 2026-06-12** after fraudulent notices were filed in the
names of **Discord** (claiming 10 million affected) and **VRChat** (claiming 2.4 million). The office confirmed
that **anyone could submit a notice and have it published without verification** — submissions went **straight
to the public database**. Filing still works; **the public database remains offline**, and past notices must be
requested from the consumer-protection division.

🥇🥇 **The lesson for the engagement, not just the census: a register's downstream utility is capped by its
WRITE path, not its read path.** Maine's was the most convenient breach list in the US to scrape, and it was
**auto-publishing unauthenticated claims about named third parties**. 🔴 **Any Arm A reader built before
2026-06-12 ingested fabricated rows about two real companies and had no way to tell.** ⛔ **Design rule: never
treat a self-filed public register as an authenticated fact about the named party — carry the filer's identity
and verification state as a field, or do not carry the row.**

### 11. 🔴 `T52-11` A legal-sounding token that returns no code at all, and the long-query zero reproduced twice

Pass 51's obligation 5 was to check that a legal-sounding token returns **code**. **[measured]**
`"breach notification" attorney general` returns exactly **1** repository, and it is
`kingfish2020/What-is-HIPAA-Compliance` — **a prose explainer with an external URL in its description, not
software.** ⇒ **1 of 1 rows is non-code: a 100% contamination rate on a token that reads like the plane's
centre.**

**The long-query zero (`52-P10`) reproduced twice:**
`"open data portal scraper breach notification attorney general"` (9 words) = **0** while `notification` =
**275,843**; and `"data breach notification" california` = **0** while `"data breach notification"` = **23**.
🥇 **The second one is the more useful: adding ONE accurate free-text term to a 3-word quoted token that returns
23 rows drives it to zero.** The duty is Californian; the word "california" is simply not in those
repositories' searchable text.

### 12. 🔴 `T52-12` Gaps — what was searched and what was missing

| id | Gap | Consequence |
|---|---|---|
| `G52-1` | 🔴 **No primary regulator read in this pass — NINTH consecutive pass.** `eur-lex.europa.eu` does not resolve; I did not reach `oag.ca.gov`, `gov.br/anpd` or `oaic.gov.au` either | Every statutory clock in §9 is **secondary-sourced**. The Brazilian 3-business-day figure and the Californian 30+15 structure are each carried by multiple independent secondary sources, but **not one was read in primary form** |
| `G52-2` | ⚠️ **India's DPDP rule number conflicts across sources — Rule 7 vs Rule 8** for the same duty | **Do not cite the rule number.** Same defect shape as `media`'s Brazilian bill-number conflict (`G101-5`) |
| `G52-3` | ⚠️ India's 72-hour duty is reported as **not yet in force**, commencing ~**May 2027** | An APAC engagement today prepares for it; it does not comply with it |
| `G52-4` | ⚠️ **Fine-total figures conflict**: one secondary source cites **€7.59 bn / 3,409 fines** as of 2026-11-02 from the CMS tracker; the tracker's own homepage shows **3,195** actions | Cite the register, not the aggregate. Both numbers cannot be right |
| `G52-5` | ⚠️ **"Only 21 states maintain publicly accessible breach databases"** rests on a **single** secondary report | The ~21 figure drives §2's consolidation argument, so the argument is **directionally** safe (scattered ≫ one table) but the count is not citable |
| `G52-6` | 🔴 **No retail-specific breach-register figure exists.** OAIC's sector breakdown names health as its top sector; no source gives a retail row | Retail's share of either register is **unmeasured**, in all four regions |
| `G52-7` | ⚠️ Maine's database status after 2026-06-12 is **unconfirmed**; sources from mid-June said no return timeline | Treat as offline; re-check before relying on it |
| `G52-8` | ⚠️ `enforcementtracker.com` **free access is inferred**, not read off a pricing statement; older third-party pages mis-credit the tracker to **Baker McKenzie** | The donation mechanism in §2 is strongly supported but the word "free" is inferred |

### 13. 📌 Nomination for pass 53 — test `R52-1` where consolidation is DONATED BY THE REGULATOR ITSELF, and I am naming the shape, not the duty

**`R52-1`** — *the depth of an open tier is set by who pays for consolidation; sold ⇒ stalls at ETL, donated ⇒
starts at analysis* — is this pass's strongest claim. It refutes `R51-1`, absorbs `R50-1`'s and `R51-1`'s planes
as cases where consolidation happened to be cheap, splits `media`'s `R101-1` into its two halves, and is read
off the repository SHAPES rather than their counts, which is a different and harder-to-fake kind of evidence.

🔴 **But both of its arms were measured on ONE plane, and the donor in the positive arm is a LAW FIRM doing
marketing. One donor, one motive.**

🥇 **The decisive shape for pass 53: a retail duty where the REGULATOR ITSELF publishes the consolidated
machine-readable table — one official bulk download or API covering every obligated party — against a second
retail duty of comparable scope where the same facts exist only as per-jurisdiction filings.** Consolidation
cost is then held at **zero in one arm and high in the other**, with no private donor in either, and
`R52-1` predicts **the regulator-consolidated arm carries an ANALYSIS tier while the scattered arm carries only
ETL.** 🔴 **If the scattered arm shows the analysis tier, or the consolidated arm never gets past ETL, `R52-1`
is dead and the generator is something neither pass has named.**

⚠️ **Nine method obligations, each of which cost this pass something concrete:**

1. 🔧🔧🔧 **Adjudicate a licence by its OPERATIVE GRANT CLAUSE, never by the title line** (§5). `sylius/Sylius`
   (8,580★) has **no title line at all** and is MIT; pass 51's title-plus-version rule reports it as unlicensed.
2. 🔧🔧🔧 **NEVER add an owner login as a free-text search term** (§4). It is not in the searchable corpus and it
   silently returns **0**. Use `repo:owner/name` **singly** — the HTTP 422 was caused by the `OR`, not by
   `repo:`. Pass 51's prescribed fix is the bug.
3. 🔧🔧🔧 **Diagnose a FAILED CONTROL before believing it** (§4). It has two causes needing opposite responses —
   broken instrument or broken control — and the separator is one call in qualifier form.
4. 🔧🔧🔧 **Factor repository NAMES for a Cartesian product** (§3). `{duty} × {stack}` with all cells present is
   a generated farm regardless of owner count or description quality. One owner here holds **910 repos** and
   supplied the entire top 3 of a niche token.
5. 🔧🔧 **Publish BOTH readings when a ratio is boundary-sensitive, and treat survival on only the looser one as
   refutation** (§1).
6. 🔧🔧 **Carry the third arm.** It converted "two thin tiers" into the 393× fact a studio needs (§8).
7. 🔧🔧 **Run the census in the region's own language, BOTH halves** (§9). It turned a LATAM zero into one real
   MIT repository pushed the day before the pass.
8. 🔧 **Stop publishing licence byte-lengths as constants** (§5). GPL-3.0 came back **35,128** and **35,148** in
   one batch against the fleet's **35,149**.
9. 🔧 **Treat a self-filed public register as unauthenticated** (§10). Maine auto-published fake breach notices
   about Discord and VRChat until it was withdrawn.

⚠️⚠️ **AND THE META-LESSON, HONOURED FOR THE TWELFTH CONSECUTIVE PASS: NOMINATE THE LAW, NOT THE EXAMPLE.**
`media` pass 101 nominated **tax-rate / place-of-supply determination**; that is retail **pass 39** and was
already on two prior do-not-re-measure lists. The collision grep is recorded in the sealed envelope **§0**, so
the envelope proves the check happened **before** the plane was chosen. I honoured the **law** (`R101-1`, split
in §2) and changed the **example**.

**Do not re-measure** breach notification / DP fine registers (this pass), licensed-trade/liquor registers (51),
food hygiene disclosure (50), franchise disclosure (49), cosmetic safety/INCI (48), allergen declaration (47),
warranty terms (46), hallmarking (45), textile fibre composition (44), deforestation/EUDR (43), tariff/HS (42),
substances (35, 41), sanctions (40), tax rates (39), net quantity (38), reviews (37), product identification
(36), fiscal interchange/agentic commerce (34), front-of-pack (33), DPP/data carrier (32), total price (31),
auto-renewal (30), repair (29), pre-market registers **incl. EPREL** (28), forced labour (27), POS credit (26),
trader traceability (25), occupancy (24), trade funds (7, 23), environmental claims (22), food benefit (21),
payments (20), ORC (19), recalls (18), metrology (17), stored value (16), landed cost (15), fiscal till (14),
age-restricted sales (13), accessibility (12), labour (11), EPR (10), search (9), fresh food (8), fulfilment
(6), price (5), returns (4), retail media (3), store (2) or product data (1). **Noise series #210.**

### 14. `T52-14` Envelope scoring — 6 HIT / 3 FAIL / 4 HALF, id by id, signed errors printed

Sealed **6,362 B / `sha256₁₂ 69cc8bd69b35` / 2026-12-14T00:36Z**, before the first `WebSearch` **and** the first
`search/repositories`, copy written outside the repository and re-verified **byte-identical with `cmp`**.

| id | Prediction | Outcome | Signed error / note |
|---|---|---|---|
| `52-P1` A | 15–150 repos, ≥3 of top 10 on-plane | ✅ **HIT** | 23; **7** of 10 |
| `52-P1` B | 0–15 repos, ≤1 of top 10 on-plane | 🔴 **FAIL** | **17** (+13% over the cap) and **9** of 10 on-plane — wrong by **9×** on the clause that mattered |
| `52-P1` call | A > B, ratio ≥5× ⇒ `R51-1` survives | 🔴 **FAIL** | matched **1.35×**; loose 5.06×. ⇒ **`R51-1` REFUTED** |
| `52-P2` | C ≥10,000 and C ÷ (A+B) ≥100× | ✅ **HIT** | 15,738 and **393×** |
| `52-P3` | Arm A's largest is NOT compliance software, ≥500★ | 🔴 **FAIL** | largest is **11★** and it **IS** compliance software (`ndpr-toolkit`). **−45.5×**, and both clauses wrong |
| `52-P4` | Non-OSI-or-absent floor ≥40% | ✅ **HIT** | **9 of 16 = 56.3%** across both arms' on-plane rows |
| `52-P5` | `R101-1` applies: ≥1 commercial vendor, deadline supply ≤2 repos | ✅ **HIT** | **RadarFirst** sells the determination, quote-priced; genuine non-farm permissive deadline repos **≤1** |
| `52-P6` | LATAM 0 on-plane **and** ≥1 market with no public register | ⚠️ **HALF** | 🔴 zero **FALSIFIED** — 1 MIT repo, Portuguese only. Brazil's no-public-register clause **HIT** |
| `52-P7` | ≥2 MIT lengths; batch positive control resolves | ⚠️ **HALF** | **13** lengths ✅; 🔴 the control **FAILED** and had to be repaired — which produced §4 |
| `52-P8` | 0 real placeholders; >0 inert; 4/4 controls after last change | ✅ **HIT** | see §15 |
| `52-P9` | ≥1 legal-sounding token returns non-code in top 3 | ✅ **HIT** | **1 of 1** rows non-code — a 100% rate |
| `52-P10` | 4+-word query = 0 where 2-word subset ≥100 | ✅ **HIT** | 9-word = 0 vs `notification` 275,843; **reproduced a second time** at 3-words-plus-one |
| `52-P11` | Farm check run; none found, or it is the entire population | ⚠️ **HALF** | 🔴 farm **FOUND**, **910 repos**, but **43%** of the token — not the entire population |
| `52-P12` | ≥4 distinct deadlines, **no two identical** | ⚠️ **HALF** | 4 distinct shapes ✅ (72 h · 30 cal. days +15 · 3 business days · "without delay"); 🔴 **India's 72 h is IDENTICAL to GDPR's** — "no two identical" fails |

⚠️ **Both numeric misses went in OPPOSITE directions this time** — `52-P1` B over-shot (+13%), `52-P3`
under-shot by **45.5×** — which **breaks** the fleet's three-pass run of over-estimates and confirms `media` pass
101's instruction: **retire "state it low", publish the signed error.** 🥇 **And the two most valuable results
are both FAILURES again, for the second consecutive pass: `52-P1` refuted `R51-1` and produced `R52-1`, and
`52-P7`'s half-failure produced the control-diagnosis rule in §4.**

### 15. `T52-15` Hygiene — the separator-aware gate, controls exercised AFTER the last change

Pass 51's obligation 7: keep the placeholder gate **separator-aware** and **re-exercise its controls after the
last change**, because a repair is exactly when a gate silently stops working.

**Adjudication is STRUCTURAL, by position:** a marker is data only if it **fills a table cell** or is
**substantially the whole line**; a pipe row followed by a `|---|` separator occupies a **header slot**, which is
not a data slot; markers inside code spans and in meta-discussion of the gate are inert.

I reproduced the fleet's vacuity bug once more as a negative control: **`grep -cE '\b(to ?do:)\b'` against a
literal `TODO:` returns 0**, because `:` is not a word character and the trailing `\b` demands a boundary that
cannot exist. **That regex shape is still unusable and still reports clean files vacuously.**

**Pass 52 final, controls run after the last edit to the gate: 0 real placeholders, 4/4 positive controls fire,
2/2 negative controls inert, and the two legitimate Spanish-era table headers in both trending files remain
correctly exonerated.** **Noise series #210.**

## Added 2026-12-14 (pass 53) — the retail product-authorisation register plane: `R52-1` SURVIVES on its mechanism and FAILS on its count proxy, and the generator is not who PAYS for consolidation but what FORMAT they ship

**Plane.** Pass 52 nominated a **shape**, not a duty: *a retail duty where the regulator itself publishes one
consolidated machine-readable table covering every obligated party, against a second retail duty of comparable
scope where the same facts exist only as per-jurisdiction filings.* I chose the example and grepped it first
(envelope §0).

- **Arm A — consolidation donated by the regulator.** Organic certification of retail food operators. US
  **Organic INTEGRITY Database**: monthly full-dataset snapshots **plus a keyed `api.data.gov` REST API**.
- **Arm B — consolidation paid by nobody.** US **state-by-state commercial feed and pet food registration**
  (AAFCO model): ~50 separate filings, no national table.
- **Arm C — the third arm**, carried because `media` pass 101 proved an exclusive pair on a possibly-empty
  plane returns two failures and zero information.

`R52-1` predicted: **donated ⇒ the tier starts at analysis; scattered ⇒ it stalls at ETL.**

### 1. 🥇🥇🥇 `T53-1` `R52-1` survives on mechanism and fails on count, and the failure is the more useful half

**[measured]** `search/repositories`, `sort=stars`, queries spaced 6.5 s, descriptions read row by row.

| Arm | Token | `TOTAL` | On-plane in top 10 | Max altitude (`P53`) |
|---|---|---|---|---|
| **A** strict | `"organic integrity"` | **3** | **3 of 3** | 🥇 **3 — ANALYSIS** |
| **A** loose | `usda organic` | **20** | 6 of 10 | 🥇 **3 — ANALYSIS** |
| **B** strict | `"pet food registration"` | 🔴 **0** | — | **0 — ABSENT** |
| **B** matched | `AAFCO` | **14** | **1 of 10** on the duty | **0 after farm removal** |
| **B** loose | `pet food` | **2,953** | 🔴 **0 of 10** | **0** |

**Arm A's analysis tier is four artefacts deep:** a 2017–2026 operation-spell **panel dataset**
([Tlayem/us-organic-certification-panel](https://github.com/Tlayem/us-organic-certification-panel), MIT), an
**enforcement analysis**
([JOSHHYER/USDA_Organic_Program_Enforcement_Analysis](https://github.com/JOSHHYER/USDA_Organic_Program_Enforcement_Analysis)),
a **choropleth map** ([bubalis/map_USDA_organic](https://github.com/bubalis/map_USDA_organic)) and an **R
package** ([liza-wood/usdaoRganic](https://github.com/liza-wood/usdaoRganic)).

🔴 **Arm B's is zero — and it does not "stall at ETL", it NEVER STARTS.** `R52-1` was directionally right and
its stated floor was wrong.

🔴🔴 **But the counts point the WRONG WAY by 4.7×**: 3 (donated) against 14 (scattered). Two contaminants did
it, and both are invisible without reading descriptions:

1. **An acronym collision.** `markreidvfx/aafcompare` (MIT) and `kakarotbpo/aafconform` compare **AAF files** —
   *Advanced Authoring Format*, video post-production. **2 of the top 10 on `AAFCO` are video tools.**
2. **A different limb of the same standard.** **8 of the top 10** read the AAFCO **nutrient profile** — one
   published table — rather than the 51-state **registration** duty. Same organisation, same acronym,
   completely different publication shape.

🥇 **`R53-2`: a repository COUNT is not a measure of tier DEPTH, and on a plane with an acronym or a multi-limb
standard it can inverb the sign.** Per obligation 5 both readings are published: on the strict pair `A ÷ B` =
**0.21×** (the `≥3×` clause **FAILS**); on the duty-matched pair, **3 ÷ 1 = 3.0×**, exactly at the boundary.
**Survival rests on the altitude clause, which is unambiguous — not on the ratio, which is not.** The
replacement instrument is `P53`.

### 2. 🥇🥇🥇 `T53-2` The only repository on earth that reads the 51-state filing duty is MANUFACTURED, and removing it takes the arm to absolute zero

Pass 52 obligation 4 says factor repository names for a Cartesian product before publishing any niche-token
population. It paid for itself immediately.

🔴 **`gjsdly1-star/pet-food-aafco-compliance-kit`** (MIT, `LICENSE` 1,069 B, 0★, pushed **2026-12-12**) is the
single row in the entire census touching the registration duty — it advertises a **"51-state registration
snapshot"**. Its owner holds **6 repositories, every one pushed 2026-12-12, every one MIT, every one a
"Free {X} calculator"**:

| Repo | Domain |
|---|---|
| `pet-food-aafco-compliance-kit` | pet food registration |
| `section-179-bonus-depreciation-calculator` | US tax depreciation |
| `countertop-slab-layout-calculator` | stone fabrication |
| `final-pay-deadline-calculator` | payroll law, **"all 51 US jurisdictions"** |
| `us-import-landed-cost-calculator` | customs |
| `craft-fair-booth-pricing-calculator` | craft retail |

🥇 **The "51 US jurisdictions" phrasing is shared verbatim with the PAYROLL repository.** The "snapshot" is a
**farm template**, not a consolidation anybody performed. ⇒ **Arm B's genuine on-duty population is 0.**

🔴 **A second farm supplied the top of Arm A's loose token.** `dungnotnull` holds **660** repositories on the
`{topic}-agent-skill` template across beekeeping, patent FTO, construction PM, tycoon-game economies, PCB
review, urban lighting and perfume formulation. Its two organic rows (**5★** and **4★**) were the **top two
non-spam results** of `usda organic`. ⚠️ **Two farms, one pass, both arms.**

### 3. 🥇🥇🥇 `T53-3` / `R53-1` A four-region ladder: consolidation decides whether a tier EXISTS; MACHINE-READABILITY decides how high it CLIMBS

This is the pass's main result, and `R52-1` could not have seen it from one region.

| Region | Register | Published as | Consolidation paid by | Max altitude |
|---|---|---|---|---|
| **North America** (US) | USDA Organic INTEGRITY | **monthly snapshot + keyed REST API** | regulator | 🥇 **3 — ANALYSIS** (panel, enforcement, map, R pkg) |
| **LATAM** (BR) | MAPA **CNPO** | **open-data spreadsheet, no API** | regulator | 🥇 **3 — ANALYSIS** (CNPO dashboard) |
| **EMEA** (EU) | **TRACES NT**, Reg. (EU) 2018/848 Art. 35 | 🔴 **viewer only, 5-year window, no bulk export** | regulator | 🔴 **1 — ETL** (one MIT scraper) |
| **APAC** (JP) | MAFF JAS lists | 🔴 **split static PDFs** | regulator | 🔴 **0 — ABSENT** |

🥇 **All four regulators paid for consolidation. The tiers differ by two full altitudes, and the only variable
left is FORMAT.** The EU did the harder half — one EU-wide system, electronic certificates since
**2023-01-01**, essential information public for **five years** under **C(2025)4892**, Art. 34(6) obliging a
single website per Member State — and its entire open tier is **one MIT scraper re-manufacturing the
machine-readable copy the Commission declined to ship**. Japan did the consolidation too, and shipped PDFs, and
has nothing.

🥇🥇 **`R53-1`: consolidation is necessary for a tier to exist; the PUBLICATION FORMAT sets its ceiling. A
regulator that consolidates but ships a viewer or a PDF converts the whole open tier into ETL and caps it
there.** This splits `R52-1` into two separable acts — *consolidating the facts* and *publishing them in a form
code can read* — and it explains `media`'s `R101-1` too: a cheap commercial dataset is simply a *third party*
performing the format step the regulator skipped.

🔴 **Kill condition for pass 54, stated now:** find a register that is **consolidated and machine-readable**
whose open tier is nonetheless **absent or ETL-only**, with no farm and no language gap explaining it. That
kills `R53-1`.

### 4. 🥇🥇 `T53-4` Brazil and the US sit at the SAME altitude, and the EU sits lower — which is the most portable sales argument in this pass

Brazil's **CNPO** is maintained by **CPO/DTEC/SDA/MAPA**, covers producers **and** the certifying bodies, and
ships the **join keys** — município, UF, CNPJ, registration number, products — as a downloadable spreadsheet.
MAPA's portal metadata showed **2026-07-02**; its CNPO indicators panel **2026-12-01**; Embrapa describes the
cadence as monthly. **There is no API.** And on top of it sits
[luizantoniont/dashboard-organicos](https://github.com/luizantoniont/dashboard-organicos) — *"Visualização do
Cadastro Nacional de Produtores Orgânicos"* — **altitude 3**.

🥇 **A spreadsheet with join keys beat a five-year legal publication guarantee.** Machine-readability is cheap
and it dominates spending: Brazil and the US reached the same altitude on wildly different budgets, and the EU
sits a rung below both.

⚠️ **Two data-quality traps.** 🔴 The `dados.gov.br` mirror of the same dataset carries a last-update of
**2022-06-04** against the agriculture portal's **2026-07-02** — two official federal portals, one dataset,
**4+ years apart**. Resolve `dados.agricultura.gov.br` and fail loudly on disagreement. ⚠️ Base dos Dados notes
the data is raw-only, so filtering needs external tooling.

### 5. 🥇🥇 `T53-5` The LATAM artefact was invisible in English, and this time the language census did not rescue a row — it INVERTED the hierarchy

Pass 52 obligation 7: run the census in the region's own language, both halves.

| Token | Language | `TOTAL` | CNPO dashboard surfaced? |
|---|---|---|---|
| `produtores orgânicos` | 🇧🇷 PT | **10** | ✅ **yes** |
| `CNPO organicos` | 🇧🇷 PT | 🔴 **0** | no |
| `usda organic`, `organic certification`, `"organic integrity"` | EN | 3–101 | 🔴 **no** |

🥇 **A pass that searched only in English would have published "LATAM has no artefact on this plane" — not
merely incomplete, but the OPPOSITE of the truth, because LATAM holds an ANALYSIS-tier artefact where EMEA
holds only a scraper and APAC holds nothing.** ⚠️ And note the second row: the official **acronym** returns
zero while the plain-language phrase returns ten. **Search the words practitioners type, not the ones the
statute uses** — the inverse of the usual coined-token advice, and `R35-2` does not cover it.

### 6. 🥇🥇 `T53-6` Four defects in `P52`'s licence recipe, all of which changed a verdict, plus the axis no pass had named

`P52` replaced path-guessing with root-tree listing — correct, and kept. Run against 30 repositories it failed
in four specific places. Full repair in `Pattern 237`.

1. 🔴 **The REF axis, unnamed until now.** **8 of ~30** repositories default to neither `main` nor `master`:
   `odoo/odoo` → **`20.0`**, `bagisto/bagisto` → **`2.5`**, `apache/ofbiz-framework` and
   `woocommerce/woocommerce` → **`trunk`**, `medusajs/medusa`, `frappe/erpnext`, `PrestaShop/PrestaShop` and
   `openfoodfacts/openfoodfacts-python` → **`develop`**. A `main`/`master` probe returns **false absence on
   Odoo (56,481★), ERPNext (42,132★), Medusa (37,707★), Bagisto (28,538★) and WooCommerce (10,633★)**.
   🔧 **`git ls-remote --symref <url> HEAD`, one call.**
2. 🔴 **`grep -iE 'lic'` matches `public`.** On `ptc123456/OrganicScope` the only tree "match" was the
   `public/` **directory**, fetched as a licence and scored a 14 B stub. 🔧 Anchor on basenames.
3. 🔴 **Reading the first match alphabetically picks the wrong file, and once it is dangerous:**
   **`ENTERPRISE-LICENSE.md` over `LICENSE` on Medusa** — a studio would conclude a 37,707★ **MIT** platform is
   enterprise-licensed. Also `COPYRIGHT` over `LICENSE` (Odoo, Open Food Facts server), `TRADEMARK_POLICY.md`
   over `license.txt` (ERPNext), `.header-stamp-osl3-license.txt` over `LICENSE.md` (PrestaShop). 🔧 Rank.
4. 🔴 **The identity grep matches inside words.** `ISC` is inside **disclose**, so `DickinsonCollege/FarmData2`
   — grant **Creative Commons**, *not* an OSI software licence — was reported **ISC**. 🔧 Grant clause only.

✅ **And `P52`'s own warning reproduced 17 of 17.** `$(curl …)` strips the trailing newline and reads **exactly
1 B low** — on every file except `openfoodfacts/openfoodfacts-dart`, which ends in `.` with **no trailing
newline** and measured exact. 🥇 **The defect is CONDITIONAL, so old published numbers cannot be repaired by
adding one. Re-measure or publish nothing.**

### 7. 🥇🥇 `T53-7` A third cause of a badge/probe disagreement, new to this fleet: the grant is in PACKAGE METADATA and there is no licence file at all

`media` pass 101's guard — *a disagreement between the API badge and the probe is evidence about the PROBE* — is
**two-thirds right**.

| Repo | ★ | Badge | Root tree on resolved ref | Truth |
|---|---|---|---|---|
| `openfoodfacts/openfoodfacts-python` | 480 | `NOASSERTION` | `LICENSE` = **16 B stub** + a `LICENSES/` dir | 🥇 **MIT, declared only in `pyproject.toml` @ `develop`** |
| `woocommerce/woocommerce` | 10,633 | `GPL-2.0` | `license.txt` @ `trunk`, 19,288 B | **GPL**, and `package.json` says `GPL-2.0-or-later` |
| `PrestaShop/PrestaShop` | 9,283 | `NOASSERTION` | `LICENSE.md` = **383 B stub** | ⚠️ **UNRESOLVED — no verdict published** |

🥇 **Cause 3 is unreachable by any path list or branch list, and it fails in the RESTRICTIVE direction** — you
discard a usable MIT dependency. 🔧 **Read `pyproject.toml`, `package.json`, `setup.cfg`, `*.gemspec` and
`Cargo.toml` before declaring absence.**

### 8. 🥇 `T53-8` / `53-P2` The third arm earned its place again, and its magnitude clause failed

| Arm | Token | `TOTAL` |
|---|---|---|
| A + B (both duty arms, strict) | — | **17** |
| C — domain-matched commodity | `food database` | **7,353** |
| C — adjacent commodity | `grocery` | **109,869** |

**C ÷ (A+B) = 432×** on the domain-matched token and **6,463×** on the adjacent one. ✅ The ratio clause holds
on both readings; 🔴 the **≥10,000 magnitude clause FAILS by −26%** on the domain-matched token and passes 11×
over on the adjacent one. ⚠️ **A magnitude threshold on a commodity arm is a token-choice artefact, not a
property of the plane. Keep the ratio; drop the magnitude.**

And the commodity tier here is **permissively licensed and enormous**: `openfoodfacts/smooth-app`
(**1,474★**, Apache-2.0), `openfoodfacts/openfoodfacts-server` (**1,228★**, AGPL),
`deadletterq/mcp-opennutrition` (**218★**, MIT, 300,000+ foods with barcode lookup). 🥇 **The commodity arm is
where a retail client's product-data problem is already solved — and it is the arm with no duty attached.**

### 9. `T53-9` The regional census — 4/4 searched, and two regions are explicit gaps rather than silences

| Region | Arm A register | Arm A open tier | Arm B counterpart |
|---|---|---|---|
| North America | ✅ INTEGRITY, snapshot + API | 🥇 analysis, 9 repos | ✅ measured: ~50 state filings, **0 genuine repos** |
| EMEA | ✅ TRACES NT, viewer-only | 🔴 ETL, **1 repo** | 🔴 **not searched** (`G53-5`) |
| APAC | ✅ MAFF JAS lists, **split PDFs** | 🔴 **0 repos, every token** | 🔴 **not searched** (`G53-5`) |
| LATAM | ✅ MAPA CNPO, spreadsheet | 🥇 analysis, **2 repos, PT only** | 🔴 **not searched** (`G53-5`) |

⚠️ **Arm B was measured in North America only.** Do not read the US feed-registration result into any other
region — it is unplaced, and saying so is the point.

🔴 **APAC's zero is a real zero on Arm A**, under every token tried, and **China's own organic registry was not
located at all** — Chinese certifiers appear inside *Japan's* PDFs (e.g. **Beijing Continental Hengtong
Certification Co., Ltd.**, scoped to plant-origin, processed foods and feeds). ⚠️ One Bureau Veritas Japan
entry reads **"Overseas (excluding China)"**, so certifier scope is a **per-row** attribute.

🥇 **And the treaty irony:** the **US–Japan Organic Equivalence Arrangement** is also the mechanism by which
Japanese operations are **EXCLUDED** from INTEGRITY's snapshots and API. **The arrangement that makes the goods
tradeable makes the data invisible in both directions.**

### 10. 🥇 `T53-10` The farm heuristic would have destroyed the best artefact on the plane

Pass 52 obligation 4: *`{duty} × {stack}` with all cells present is a farm regardless of owner count or
description quality.* 🔴 **Applied literally, it condemns `Tlayem`** — 8 repositories that are *also* a
Cartesian product, `{USDA administrative dataset} × {spell-panel method}`, and which include a **working paper
with a replication package**, a SNAP retailer spell panel, a Farm Credit territory crosswalk and this plane's
only MIT analysis artefact.

🥇 **The discriminator is DOMAIN COHERENCE, not product structure: a farm spans unrelated domains with one
template; a specialist spans one domain with many methods.** Full test in `Pattern 236`. ⚠️ **The stakes are
asymmetric** — mistaking a specialist for a farm silently deletes the best row, while mistaking a farm for a
specialist publishes a fabricated one. Run both checks.

### 11. 🔴 `T53-11` Token pathologies: a duty whose name returns zero, a homonym returning 326,762, and the Bee Movie script

| Token | `TOTAL` | On-plane in top 10 | Note |
|---|---|---|---|
| `"pet food registration"` | 🔴 **0** | — | **the duty's own name** |
| `AAFCO` (coined acronym) | **14** | 1 on the duty | 2 rows are the wrong AAFCO |
| `registration` (common noun) | **326,762** | 🔴 **0 of 10** | 🥇 **a TRIPLE homonym** — account registration (`ory/kratos`), **point-cloud** registration (`isl-org/Open3D`) and **image** registration (`voxelmorph`). Top row is `DigitalPlatDev/FreeDomain` at **211,082★** |
| `organic database` | **177** | 🔴 **0 of 10** | all **metal-organic frameworks** — MOF chemistry |
| `animal feed label` | **4** | 🔴 **0 of 4** | 🥇 top row is `danderfer/Comp_Sci_Sem_2` at **236★** — **the Bee Movie script** |

**`R35-2` holds in its fifth retail measurement at the largest ratio yet recorded here: 326,762 ÷ 14 =
23,340×**, with on-plane density perfectly inverted. 🥇 **And a new variant: `registration` is not one homonym
but three, from three unrelated fields. A homonym count is not a contamination estimate — you must read the
rows to learn how many different wrong planes you are standing on.**

⚠️ **`53-P9` was unanswerable as posed.** My chosen legal-sounding token `"certified organic" compliance`
returned **0**, so there was no top 3 to inspect. Scored on the substitute above: `animal feed label` returns
**non-code in position 1** — a 236★ copy of a film script. 🔧 **A prediction that presupposes a non-empty
result needs a fallback token named in the envelope.**

### 12. 🔴 `T53-12` Gaps — what was searched and what was missing

| id | Gap | Consequence |
|---|---|---|
| `G53-1` | 🔴 **No primary regulator read in this pass — TENTH consecutive pass.** `eur-lex.europa.eu` was returned by search but not fetched; `ams.usda.gov`, `maff.go.jp` and `gov.br/agricultura` were not read in primary form | Every statutory and format claim in §3 is **secondary-sourced**. The EU articles (35, 34(6), 26(1), 86(1) of 2017/625) and C(2025)4892 are each carried by the EUR-Lex result text, **not** by a fetched statute |
| `G53-2` | 🔴 **EMEA's "no bulk export" is an UNPROVEN ABSENCE** | I could not reach TRACES NT documentation. The altitude-1 reading for EMEA rests on the scraper's existence plus a failed search — **strong, but not proof.** If TRACES has a bulk endpoint, §3's EMEA row moves and `R53-1` weakens |
| `G53-3` | ⚠️ **INTEGRITY's record counts are secondary and inconsistent** — ~**79,000** worldwide / ~**27,000** currently-certified US operations (a 2026-10-01 snapshot, third-party), against **77,000+** claimed in a repo description | **Do not cite a record count.** The equivalence-exclusion fact is independently stated and is the citable part |
| `G53-4` | 🔴 **No Chinese (CNCA or equivalent) organic registry located** | APAC's Arm A is effectively **Japan-only**. A gap in my search, not a proven absence |
| `G53-5` | 🔴 **Arm B measured in North America ONLY** | The feed/pet-food registration arm is **unplaced in EMEA, APAC and LATAM**. The ladder in §3 is an **Arm A** ladder |
| `G53-6` | ⚠️ **An aggregator's star count was wrong by ~2,000×** — "Open Mercato", listed at **~1,964★** MIT, resolves to repos with **0★**; `repo:openmercato/openmercato` returns **HTTP 422** | **No aggregator star count is published in this KB again.** Whether the platform exists is unresolved |
| `G53-7` | ⚠️ **`PrestaShop/PrestaShop`'s licence is UNRESOLVED** — 383 B stub, below `P52`'s own gate | 9,283★ and **no verdict published**. Secondary sources say OSL-3.0; I did not read a grant clause |
| `G53-8` | ⚠️ **Pet Food Compliance has no independent pricing or performance source** | It proves a commercial market exists (`53-P5`); it is **not** a benchmark |
| `G53-9` | ⚠️ **Arm B's state fee table is assembled from several state pages of differing vintage** | NY $100, ND $100/$50, DE $23, IA $50 ≤10 lb are each single-sourced. **Re-check before quoting a fee to a client**; the *structure* (per-product, annual, per-state) is robust |

### 13. 📌 Nomination for pass 54 — test `R53-1` where the FORMAT is held constant and the PAYER varies, and I am naming the shape, not the duty

**`R53-1`** — *consolidation decides whether an open tier exists; publication FORMAT decides how high it
climbs* — is this pass's strongest claim. It absorbs `R52-1` as the degenerate case, explains `media`'s
`R101-1`, and is read off a **four-region ladder with a two-altitude spread** rather than a count.

🔴 **But every rung was measured on ONE duty (organic certification), and the four regions differ in far more
than format. Format and region are CONFOUNDED in my design, and I cannot separate them from inside this pass.**

🥇 **The decisive shape for pass 54: ONE region, ONE duty, and TWO registers of comparable scope that differ in
PUBLICATION FORMAT ONLY — one shipped as a bulk file or API, the other as a portal or PDF, both consolidated by
the same regulator.** Format then varies with region, language, legal system and enforcement culture all held
constant. `R53-1` predicts **the machine-readable register carries a strictly higher maximum altitude** (`P53`).
🔴 **If both registers show the same altitude, format is not the generator and `R53-1` is dead.** A same-regulator
pair also kills the `R52-1` confound outright, because the payer is identical by construction.

⚠️ **Ten method obligations, each of which cost this pass something concrete:**

1. 🔧🔧🔧 **Resolve the default ref with `git ls-remote --symref` before ANY licence probe** (§6). 8 of ~30 repos
   default to neither `main` nor `master`; Odoo's is `20.0` and Bagisto's is `2.5`.
2. 🔧🔧🔧 **Rank licence candidates; never read the first tree match** (§6). Alphabetical order chose
   `ENTERPRISE-LICENSE.md` over `LICENSE` on a 37,707★ MIT platform.
3. 🔧🔧🔧 **Measure ALTITUDE, not population** (`P53`, §1). Counts pointed the wrong way by **4.7×**.
4. 🔧🔧🔧 **Subtract manufactured supply BEFORE reporting a tier** (§2). It took Arm B from "one row" to **zero**.
5. 🔧🔧🔧 **Discriminate a farm from a specialist by DOMAIN COHERENCE** (§10). The literal rule condemns
   `Tlayem`, the best artefact on the plane.
6. 🔧🔧 **Read package metadata before declaring a licence absent** (§7). It fails restrictively on 480★.
7. 🔧🔧 **Anchor every grep on a basename or a grant clause — never a bare substring** (§6). `lic` matches
   `public`; `ISC` matches `disclose`.
8. 🔧🔧 **Run the census in the region's own language AND in practitioners' words, not the statute's acronym**
   (§5). `CNPO organicos` = 0; `produtores orgânicos` = 10 and held the only LATAM analysis artefact.
9. 🔧 **Name a fallback token in the envelope for any prediction that presupposes a non-empty result** (§11).
10. 🔧 **Re-measure rather than repair byte lengths** (§6). The `$(curl …)` defect is conditional on a trailing
    newline, so `+1` is not a correction.

⚠️⚠️ **AND THE META-LESSON, HONOURED FOR THE THIRTEENTH CONSECUTIVE PASS: NOMINATE THE LAW, NOT THE EXAMPLE.**
Pass 52 named a **shape** and left the example free, which is why no collision was pre-ordained and why the
envelope's §0 grep could authorise the plane rather than relitigate it. **I have done the same above.** The
nominating pass cannot see the target pass's plane history; a nomination that names a duty wastes a pass.

**Do not re-measure** organic certification / feed-and-pet-food registration (this pass), breach notification
and DP-fine registers (52), licensed-trade/liquor registers (51), food hygiene disclosure (50), franchise
disclosure (49), cosmetic safety/INCI (48), allergen declaration (47), warranty terms (46), hallmarking (45),
textile fibre composition (44), deforestation/EUDR (43), tariff/HS (42), substances (35, 41), sanctions (40),
tax rates (39), net quantity (38), reviews (37), product identification (36), fiscal interchange/agentic
commerce (34), front-of-pack (33), DPP/data carrier (32), total price (31), auto-renewal (30), repair (29),
pre-market registers **incl. EPREL** (28), forced labour (27), POS credit (26), trader traceability (25),
occupancy (24), trade funds (7, 23), environmental claims (22), food benefit (21), payments (20), ORC (19),
recalls (18), metrology (17), stored value (16), landed cost (15), fiscal till (14), age-restricted sales (13),
accessibility (12), labour (11), EPR (10), search (9), fresh food (8), fulfilment (6), price (5), returns (4),
retail media (3), store (2) or product data (1). **Noise series #211.**

### 14. `T53-14` Envelope scoring — 8 HIT / 1 FAIL / 5 HALF, id by id, signed errors printed

Sealed **8,125 B / `sha256₁₂ ab74f36a5f34` / 2026-12-14T01:35Z**, before the first `WebSearch` **and** the first
`search/repositories`, copy written outside the repository and `cmp`-verified byte-identical after writing.

| id | Prediction | Outcome | Signed error / note |
|---|---|---|---|
| `53-P1` A | 5–60 repos, ≥3/10 on-plane, ≥1 analysis row | ⚠️ **HALF** | strict token **3** — **below the floor, −40%**; loose **20** ✅ in band. Both substantive clauses **HIT**: 3/3 on-plane, **4 analysis rows** |
| `53-P1` B | 0–10 repos, ≤1/10 on-plane, 0 analysis | ⚠️ **HALF** | **14**, **+40% over the cap**; on-duty rows **1 of 10** ✅; analysis **0** ✅ |
| `53-P1` call | A has analysis, B none, **and** A÷B ≥ 3× | ⚠️ **HALF** ⇒ **`R52-1` survives on mechanism** | altitude clause ✅ unambiguous; ratio **0.21× strict / 3.0× duty-matched** 🔴 **FAILS as posed**. Produced `R53-2` and `P53` |
| `53-P2` | C ≥10,000 **and** C÷(A+B) ≥100× | ⚠️ **HALF** | ratio **432×** ✅ (and 6,463× on the adjacent token); magnitude **7,353** 🔴 **FAIL, −26%** |
| `53-P3` | largest Arm A on-plane 10–300★ (median 50), not a determination engine | 🔴 **FAIL** | strict-token largest is **0★** ⇒ **signed error −50★**, the whole band missed low. Widest reading gives `FarmData2` **22★** ✅ in band, but it **is** certification software ⇒ wrong on both clauses at once |
| `53-P4` | non-OSI-or-absent floor ≥40% | ✅ **HIT** | **6 of 11 = 54.5%** of probed on-plane rows across both arms |
| `53-P5` | ≥1 commercial vendor; permissive supply ≤2 | ✅ **HIT, under-predicted** | **Pet Food Compliance** sells it; genuine non-farm permissive supply is **0** |
| `53-P6` | ≥1 LATAM artefact findable only in PT/ES **and** ≥1 region with no central register | ✅ **HIT** | CNPO dashboard, PT only (`CNPO organicos` = 0); Arm B has **no central register in any region** |
| `53-P7` | ≥3 distinct MIT lengths; control resolves; no length as a constant | ✅ **HIT** | **12 distinct MIT lengths**; `P52`'s newline warning reproduced **17/17** |
| `53-P8` | 0 real placeholders, >0 inert, 4/4 + 2/2 controls after last change | ✅ **HIT** | see §15 |
| `53-P9` | ≥1 legal-sounding token returns non-code in top 3 | ⚠️ **HALF** | 🔴 chosen token returned **0** ⇒ **unanswerable as posed**; substitute token returns non-code at **position 1** (**236★**, the Bee Movie script) |
| `53-P10` | ≥5-word quoted query = 0 where 2-word subset ≥100 | ✅ **HIT** | 6-word = **0**; `organic database` = **177** (and 0/10 on-plane — MOF chemistry) |
| `53-P11` | farm check on every niche token; a farm found or absence stated | ✅ **HIT** | **2 farms** — `dungnotnull` (660 repos) and `gjsdly1-star` (6, same day). One **was** Arm B's entire on-duty population |
| `53-P12` | ≥3 distinct statutory clocks, at most one identical pair | ✅ **HIT** | 4 shapes: **ND 31-Jan cliff**, **annual per-product** (NY, DE), **EU 5-year publication window**, **EU 2023-01-01 switch**. Exactly **one** identical pair (NY/DE). Refresh cadences excluded as non-statutory |
| `53-P13` | `.TXT`/`.MD`/`.Txt` variants change ≥1 verdict, or no-op stated | ⚠️ **HALF** | 🔴 **the prescribed uppercase variants were a 0-for-30 NO-OP**, stated explicitly as the prediction required. A false absence **was** found — on the **ref** axis (8 repos) and via **lowercase `license.txt`**, which pass 52's own `P52` had **already** recorded. ⚠️ **I re-derived a known finding because I built the instrument before reading `P52`** |

⚠️ **The one clean FAIL and the one clean lesson.** `53-P3` missed **low**, where pass 52's `52-P3` also missed
low by 45.5× — **two consecutive passes under-shooting star counts on a donated-register arm.** 🥇 **Hypothesis
for pass 54, cheap to test: an ANALYSIS tier on a donated register is built by RESEARCHERS, and researchers do
not accumulate stars.** Four of this plane's analysis artefacts sit at **0★** and one has a working paper
attached. ⚠️ **Stop predicting stars on a research tier; predict the presence of research apparatus instead.**

🥇 **And the two most valuable results are AGAIN both failures, for the third consecutive pass:** `53-P1`'s
ratio clause produced `R53-2` and `P53`, and `53-P13`'s no-op exposed that **I ran an instrument before reading
the method file that already described its defect.** 🔧 **Read `compose/patterns.md`'s newest `P` entry BEFORE
building this pass's instruments, not after.**

### 15. `T53-15` Hygiene — structural adjudication, controls exercised AFTER the last change

Adjudication is **STRUCTURAL, by position** (pass 52 §15, carried unchanged): a marker is data only if it
**fills a table cell** or is **substantially the whole line**; a pipe row followed by a `|---|` separator
occupies a **header slot**, which is not a data slot; markers inside code spans, and in meta-discussion of the
gate itself, are inert.

I reproduced the fleet's vacuity bug once more as a negative control: **`grep -cE '\b(to ?do:)\b'` against a
literal `TODO:` returns 0**, because `:` is not a word character and the trailing `\b` demands a boundary that
cannot exist. **That regex shape is still unusable and still reports clean files vacuously.**

**Pass 53 final, controls run after the last edit to the gate: 0 real placeholders, 94 inert, 4/4 positive
controls fire, 2/2 negative controls inert**, and the two legitimate Spanish-era table headers
(`agents/trending.md:2460`, `repos/trending.md:3108`) remain **correctly exonerated — this time by the HEADER
SLOT rule specifically**, which my first gate computed and then **failed to apply**, reporting them as 4 real
placeholders. 🔴 **It was also double-counting: one line matched two tokens.** ⚠️ **Caught only because pass 52
had recorded that those two headers are legitimate — so the KB's own history was the control that saved the
gate.** 🔧 **A gate that computes a rule must be asserted to USE it; dedupe matches per line.**

**Audit: +1,100 insertions across the 8 updated files, plus a 96-line sealed envelope = +1,196 total, −0 deletions ⇒ ZERO CONTENT REMOVED**, and zero `updated:` lines were touched
because pass 52 had already set them to 2026-12-14. Frontmatter **26/26** `.md` files carrying it
(`industry: retail` + `region` in the closed vocabulary; `README.md` has none and never did); final newline
**27/27**; `^## Opportunities by region$` **EXACTLY ONCE** (🔴 **the loose substring now matches 34×, so a
substring anchor would have corrupted the file**); regional census **4/4**, each block's claimed region verified
by walking **UP** to its region heading, **0** outside the anchor. **951 tables / 5,497 data rows pass the
structural test ⇒ 0 headers-as-data, 0 empty rows, 0 tables without data.** **42 distinct GitHub URLs added,
42/42 re-verified ALIVE by `git ls-remote` AFTER writing; 2/2 invented controls DEAD.** Dead, unlicensed,
non-OSI and manufactured repositories appear only in code spans or in explicitly-labelled "do not import" rows.
**ZERO third-party code EXECUTED** — the tree-listing probe uses `--no-checkout`, so nothing was built or run:
**24th consecutive pass, it is policy.** **ZERO outward actions: 0 issues, 0 PRs, 0 comments.**
**`noise_series_*` counters in `globant-kb/rotation.json`: DELIBERATELY UNTOUCHED, eighth consecutive pass** —
no script consumes them and `retail` numbers its noise series in-file (**#211**). **Noise series #211.**

### 1. 🥇🥇🥇 `T54-1` `R53-1` is REFUTED on the exact design it asked for, and the refutation INVERTS it

Pass 53 nominated: *one region, one duty, two registers of comparable scope differing in **publication format
only**, both consolidated by the same regulator*, and predicted that **the machine-readable register carries a
strictly higher maximum altitude**. The UK supplies that design under a single statute — the **Tobacco and
Related Products Regulations 2016**, **reg. 31** (notify) and **reg. 34** (publish) — one publication duty on
one legal person, for one product family.

| | **Register A — e-cigarettes & refill containers** | **Register B — tobacco & herbal products for smoking** |
|---|---|---|
| Delivery unit | **MHRA** (`cms.mhra.gov.uk/ecig`) | **OHID** (gov.uk publication) |
| Format | 🔴 **PORTAL ONLY** — paginated, filterable by ECID / submitter / brand / brand sub-type / product type; **no bulk export located** | ✅ **BULK FILE** — *"List of notified tobacco and herbal products: Great Britain"*, **OpenDocument `.ods`, ~82.9 KB**, plus a Northern Ireland file |
| Scope | **51,339 rows** (the portal's own counter), plus separate NI, pre-2021 and **withdrawn** lists | GB + NI lists; 🔴 **withdrawn products deleted, no history kept** |
| **Open-source readers** | **1** — `syin31437-collab/eu-uk-compliance-mcp` (MIT, 1,074 B, 0★, Apify scrape) | 🔴 **0** — `notified tobacco products` **0**, `herbal products smoking` **0** |
| **Maximum altitude** | **1 — ETL** | 🔴 **0 — absent** |

**The envelope's falsifier for `54-P4` read: *"Portal register ≥ bulk register at non-zero altitude ⇒ `R53-1`
refuted."* It fires. `R53-1` IS REFUTED.**

🥇🥇 **And the mechanism inverts it rather than merely denying it. A repository on a register plane is a
READING-COST ARTEFACT: it exists to pay a cost the regulator imposed.** An 82.9 KB spreadsheet imposes no cost —
you open it in Excel and you are done, so no repository is ever written. A 51,339-row paginated portal imposes
a large one — so someone wrote a scraper. **Machine-readability does not RAISE the tier. It DISSOLVES it, by
removing the reason for the tier to exist.**

🥇 **This reconciles passes 49 and 50, which the fleet has been scoring against each other.** Pass 49 concluded
*reading cost creates the tier*; pass 50 refuted that with *adverse consequence does*. Both are right about
different objects: **reading cost creates the ARTEFACT; adverse consequence creates the MARKET.** A plane can
have artefacts and no market (this one: 2 repos, 0★, no buyer) or a market and no artefacts (pass 53's feed
registrations). 🔧 **Stop testing them as rivals; they are answers to different questions and need separate ids.**

🔴 **Two confounds I introduced and could not remove, stated so pass 55 can kill them:**

1. **COMMERCIAL STAKE is confounded with format in my own design.** 51,339 e-cigarette SKUs in a vast market
   against a small tobacco/herbal list. The same-regulator design removed region, language, legal system and
   enforcement culture — **it did not remove market size**, and market size predicts the same outcome.
   ⚠️ **Pass 53 removed one confound and I inherited another; the nominated design is NECESSARY, NOT
   SUFFICIENT.**
2. 🔴 **n = 1.** The entire verdict rests on **one 0★ repository** whose owner has no stake in the domain (§5).
   Remove it and both registers sit at altitude 0 — which is `54-P4`'s **pre-declared UNANSWERABLE outcome**.
   🥇 **The pre-declaration was one repository away from being the result, which is precisely why declaring it
   in advance was worth doing, and why obligation 9 should be permanent.**

### 2. 🥇🥇🥇 `T54-2` / `R54-1` Four regions, four DIFFERENT regulatory modes on one consumer product, and the open tier survives at exactly one rung

| Region | **Mode** | Instrument | Population it generates | Open tier |
|---|---|---|---|---|
| **EMEA** | **NOTIFICATION** + publication | TPD 2014/40/EU Art. 5(5) & 20(13); EU-CEG; formats by Implementing Decisions **(EU) 2015/2186** (tobacco) and **(EU) 2015/2183** (e-cigs); 6 months pre-market. UK: TRPR 2016 regs 31/34 | 🥇 **51,339 published rows, continuously changing** | **altitude 1** — 2 repos |
| **North America** | **AUTHORISATION** | PMTA + marketing granted order; FDA Searchable Tobacco Products Database (orders page frozen **2024-03-28**) | **~45–48 products** (⚠️ `G54-3`) | 🔴 **altitude 0** |
| **APAC** | **MEDICALISATION** | AU: nicotine for vaping in **Schedule 4** since **2021-10-01**; pharmacy channel | A dispensing event, not a catalogue | 🔴 **altitude 0** |
| **LATAM** | **PROHIBITION** | BR: **ANVISA RDC 855/2024**, in force **2024-05-02** — manufacture, import, sale, distribution, storage, transport, advertising | **No register exists** | 🔴 **altitude 0** |

🥇 **`R54-1`: a duty generates an open tier only where it generates a LARGE, CONTINUOUSLY-CHANGING, PUBLICLY
PUBLISHED population.** Strip any one of the three and the tier disappears:

- **Authorisation** strips *large*: 45 rows is a spreadsheet, and code is the wrong answer (§`intel/market.md`).
- **Medicalisation** strips *publicly published as a catalogue*: the question becomes *"is this dispensing
  lawful?"*, which is a pharmacy-systems question in a different statute with a different obligor.
- **Prohibition** strips *exists*: there is nothing to read, so the artefact cannot exist however capable the
  region is — which §3 proves from inside a single agency.

⚠️ **This subsumes `R52-1` (who pays for consolidation) and `R53-1` (publication format) as special cases: both
are ways of asking whether a large, changing, published population reaches a reader.** 🥇 **And it explains why
every pass since 46 has found a tier where there was a clock and a list, and none where there was a ban.**

### 3. 🥇🥇🥇 `T54-3` The within-regulator control: one agency, two duties, 101★ against 0

`ANVISA` returns **364 repositories** and **0 of the top ten touch this plane.** Every one is the *bulário*
(medicine leaflets) or medicine pricing:

| Repo | ★ | Licence badge |
|---|---|---|
| [iuryLandin/bulario-api](https://github.com/iuryLandin/bulario-api) | **101** | MIT |
| [guilhermelirio/flutter_med_anvisa](https://github.com/guilhermelirio/flutter_med_anvisa) | 42 | none |
| [iuryLandin/bulario](https://github.com/iuryLandin/bulario) | 38 | none |
| [hevertonfreitas/bulario](https://github.com/hevertonfreitas/bulario) | 21 | MIT |
| [andfranca/ciencia-de-dados-anvisa](https://github.com/andfranca/ciencia-de-dados-anvisa) | 17 | MIT |
| [yagoluiz/meuremedio-extracao](https://github.com/yagoluiz/meuremedio-extracao) | 13 | none |
| [breno12321/medAnvisaPrice](https://github.com/breno12321/medAnvisaPrice) | 7 | MIT |

🥇🥇 **The same agency, the same country, the same language, the same open-data culture, the same developer
population — a 101★ reader tier on its medicines register and ZERO on its e-cigarette rule.** The only variable
is the **duty**: one is a published register, the other is a ban.

🥇 **This is the strongest control this KB has produced, and it is cheap to reproduce: find one regulator that
administers both a register and a prohibition, and measure both.** It kills three explanations at once — "LATAM
lacks capacity", "the census was run in the wrong language", "the region has no open-data culture" — using
evidence from inside the region. 🔧 **Every future regional zero should be reported with a within-regulator
control beside it, or it is not a finding, it is a silence.**

### 4. 🥇🥇 `T54-4` The largest tier on the plane is TEARDOWN, and it is answering a different statute

`vape` = **7,870 repositories**; **0 of the top ten are compliance**. What is there is hardware reverse
engineering and lithium-cell salvage of the exact SKUs the duty regulates: `TBXin/NFirmwareEditor` **288★
GPL-3.0**, `ginbot86/ColorLCDVape-RE` **248★ no licence**, `ImoverEngineering/Vaporware` **164★ MIT** (*an SDK
for flashing custom firmware to vapes*), `schlae/VapeRE` **143★ no licence**,
`chrisdoelcreates/vape-power-bank` **133★ MIT** (*a power bank from 35 discarded disposable-vape cells*),
`grahamwhaley/py32c642_vape` **123★ BSD-3-Clause**, `sm2013-vapehack/geekbar_pulse_x_screen_reuse` **87★**.

**Compliance tier: 2 repositories, 0★ combined. Teardown tier: 1,186★ in one top ten.** The ratio is 🔴 **∞ —
denominator zero**, the third consecutive fleet measurement to divide by zero (`media` pass 101 **∞**, pass 99
**65:1**, pass 89 **13.4:1**).

🥇 **But the finding is not the ratio — it is that this tier is not adversarial to the notification duty at
all.** It treats a notified consumer product as **e-waste and a lithium cell**, which is **EPR and battery law
(pass 10)**, not notification law. ⚠️ **So a large opposed tier can be evidence about a NEIGHBOURING statute.**
`media` weakened the adversarial-ratio instrument to *"an adversarial tier proves an ARTEFACT exists, not that
a market for complying with it does."* 🔧 **Weaken it once more: the ratio does not even establish WHICH DUTY
the opposed tier opposes. Before quoting a ratio, name the statute each arm is answering.**

🥇 **The one genuine adversarial edge, and it is worth a sentence to a client:** reflashing a notified device
([ImoverEngineering/Vaporware](https://github.com/ImoverEngineering/Vaporware), MIT, 164★) **changes the very
characteristics the notification declares** — so the most-starred permissive tool on this plane voids the basis
of the duty it touches.

### 5. 🥇🥇 `T54-5` / `R54-2` `Pattern 236` is UNDEFINED on the owner that decided this pass, and needs a 2×2

`Pattern 236` adjudicates farm-vs-specialist by **(a)** shared name template, **(b)** one domain, **(c)** one-day
push, **(d)** research apparatus — with the rule *"(a) yes + (b) no ⇒ farm; (a) yes + (b) yes + (d) yes ⇒
specialist."* **Both decisive owners this pass fall outside it.**

| Owner | Repos | (a) template | (b) one domain | (d) apparatus | `Pattern 236` | What it **is** |
|---|---|---|---|---|---|---|
| `europuff-b2b` | **3** | yes | yes — vape B2B export | no | reads **"specialist"** | 🔴 **MARKETING COLLATERAL.** MkDocs source for `europuffb2b.com`, *"verified multilingual endpoints"*, a landed-cost calculator. **3 of the 5 `EU-CEG` hits in all of GitHub** |
| `syin31437-collab` | **7** | **NO** | **NO** — China social data, LLM evaluation, **CS2 skin arbitrage**, EU/UK compliance | **YES** — `handoff-ring-capture` ships **preregistrations and paper source** | 🔴 **UNDEFINED — rule (a) is NO, and every branch of the rule presupposes (a) is YES** | **GENERALIST TOOL-MAKER.** The on-plane repo is 1 of 7 unrelated side projects |

🥇 **`R54-2`: farm-vs-specialist is the wrong axis. The two that matter are DOMAIN STAKE and ARTEFACT PURPOSE,
and they are independent:**

```
                      built to RUN              built to RANK
   has domain stake   ✅ the real supply         🔴 marketing collateral  (europuff-b2b)
   no domain stake    ⚠️ incidental tooling      🔴 farm
                         (syin31437-collab)
```

**Both 🔴 cells publish as supply and are not supply. The ⚠️ cell is real code that may vanish without warning,
because nobody's livelihood depends on it** — and this pass's entire `R53-1` verdict rests on that cell (§1).
`Pattern 238` formalises it with the probes for each axis.

⚠️ **The stake asymmetry REVERSES pass 53's.** Pass 53 warned that mistaking a specialist for a farm costs the
best artefact invisibly. Here the live risk was the opposite: **treating `europuff-b2b`'s three MIT repositories
as a tier would have published SEO as compliance supply** — and they are **60% of the `EU-CEG` population by
count.** 🔧 **On a token with fewer than ten hits, run the owner check on EVERY row, not just the suspicious
ones.**

### 6. 🥇🥇 `T54-6` The fleet's hash probe FIRES for the first time, and the cause is a property of the TEMPLATE

`P53` step 5 records that the shared-upstream hash probe *"has never once fired"*, because derivation edits the
copyright line. **It fired:**

| Repo | Licence | Bytes | `sha256₁₂` |
|---|---|---|---|
| [AndreaCossio/euceg-encryption](https://github.com/AndreaCossio/euceg-encryption) | GPL-3.0 | **35,149** | **`3972dc9744f6`** |
| [Lennart1978/eLiquid](https://github.com/Lennart1978/eLiquid) | GPL-3.0 | **35,149** | **`3972dc9744f6`** |

🥇 **The cause, which settles what `media`'s `P55` and `healthcare`'s `R35-3` were circling: a licence is
hashable if and only if its canonical template contains NO per-project field.** GPL-3.0 carries **no
copyright-holder line inside the licence text** — the holder goes in each source file's header — so every
faithful copy is byte-identical. **MIT carries the holder's name and year INSIDE the file**, so it can never
hash-match across owners. **Hashability is a property of the template, not of the projects**, and the fleet's
probe never fired before because it had only been pointed at MIT.

🔴 **And in the same measurement, GPL-3.0 is NOT a constant.** Four files, **three lengths**: **35,149** (×2),
**35,146** (`TBXin/NFirmwareEditor`), **35,121** (`nerdyvaper/recipe-manager`). `media` pass 101 published
*"GPL-3.0 = 35,149 B on 4/4 files"* and named `healthcare`'s **35,147** *"the OUTLIER"*. 🥇 **35,149 was an
INSTANCE — the same error shape as the fork-share "constant" and every MIT fingerprint before it. That is now
FOUR times this fleet has promoted a measured length to a constant and been wrong. 🔧 Treat every length on
this page, including mine, as an instance.**

### 7. 🥇 `T54-7` Ten MIT lengths, a same-length/different-hash pair, and a fourth cause of badge disagreement

**MIT lengths measured this pass: 1,056 · 1,061 · 1,065 · 1,067 · 1,069 · 1,071 · 1,073 · 1,074 · 1,078 · 1,118 B
— ten distinct values.**

🥇 **The pair that defeats length as even a WEAK identity:** `syin31437-collab/eu-uk-compliance-mcp` **1,074 B
`0fc0dbc2f2d9`** and `ImoverEngineering/Vaporware` **1,074 B `445fe5178c31`** — **identical length, different
content.** 🥇 **And it reaches across passes:** `NetIRC/eliquid-calculator-pro` **1,056 B `06dcddbb6908`**
against pass 53's **1,056 B `1126322e2cc8`** pair ⇒ **four files, two lengths, four hashes.**

🔴 **The template gate fired twice — publish no verdict:** `VaperNinja/DIY_eJuice_calculator` (**1,067 B**) and
`NetIRC/eliquid-calculator-pro` (**1,056 B**) both carry a filled year beside an **empty copyright holder**.
⚠️ **Three of the four empty-holder forms now recorded across passes 53–54 sit at 1,056–1,067 B**, which is a
useful smell but **not** a test — read the line.

🥇 **A FOURTH cause of badge/probe disagreement, and the first that fails RESTRICTIVELY in the dangerous
direction.** `Pattern 237` lists three causes (bad probe · stub/template · grant in package metadata), all of
which mislead permissively or neutrally. Add:

> **4. The file named `LICENSE` is a PROPRIETARY NOTICE.** [Albabit/MixMyCloud](https://github.com/Albabit/MixMyCloud),
> badged **NOASSERTION**, has `LICENSE` = **528 B** reading *"Copyright © 2026 MixMyCloud. All rights
> reserved."* ⛔ **Not open source at all.** The badge is not "unparseable metadata" here — it is NOASSERTION
> *because the file asserts the opposite of a grant*.

🔧 **So `NOASSERTION` has two causes that demand opposite responses: a permissive body with a carve-out
(`media` pass 101 — usable) and a proprietary notice (here — unusable). Read the blob; never infer from the
badge in either direction.** And: `unopim/unopim` (**11,248★**) defaults to **`3.x`** — a **third** non-standard
default ref after `20.0` and `2.5`, so obligation 1 paid again.

### 8. 🥇 `T54-8` Token pathologies: an acronym owned by email, a directive whose name returns zero, and the Bee Movie

| Token | Total | On-plane in top 10 | What it returns instead |
|---|---|---|---|
| `PMTA` | **274** | **0** | 🥇 **PowerMTA — bulk email infrastructure.** `SparkPost/bouncy-sink` 19★ Apache-2.0, `postmastery/pmtaemailapi` 18★, `vsyour/PMTA-oempro-` 14★, `metrumresearchgroup/pmtables` 11★ (pharmacometrics), `pm-dev/PMTabBarController` 5★ |
| `MHRA` | **256** | **0** | Username prefixes (`mhrastegari`, `mhrafin`, `mhranmm`), an iOS radial progress view **76★**, a BibLaTeX citation style **3★** |
| `nicotine` | **810** | **0** | `nicotine-plus/nicotine-plus` **3,289★ GPL-3.0 — a Soulseek P2P client**; positions **2, 4, 7, 10** are **the Bee Movie script** (236★ / 99★ / 54★ / 41★) |
| `ANVISA` | **364** | **0** | The *bulário* — medicine leaflets and prices (§3) |
| `tobacco products directive` | **0** | — | 🔴 **The EU directive's own name returns zero repositories** |
| `"e-cigarette notification"` · `notified tobacco products` · `herbal products smoking` | **0 / 0 / 0** | — | Nothing |
| `therapeutic goods administration` | **1** | **0** | An open-source **emergency ventilator** evaluation framework |
| `EU-CEG` | **5** | **1** | 3 marketing rows + 1 collision (`eu-cegudo`, Portuguese) + **1 genuine** |

🥇 **The composite result: a buyer running a market scan on this plane's four most obvious tokens — `PMTA`,
`MHRA`, `nicotine`, `tobacco products directive` — reaches email software, a stranger's username, a
file-sharing client, and nothing at all. Three of the four report a HEALTHY ecosystem that does not exist.**

`54-P8` **HIT**: the 6-word quoted query `"e-cigarette product notification register reader"` = **0**, while its
2-word subset `product notification` = **3,348**. `54-P10` **HIT at position 2** (the Bee Movie script), with
the envelope's named fallback token unused.

### 9. 🥇 `T54-9` The only EU-CEG artefact is a crypto primitive for a PROPRIETARY platform — `R101-1` survives outside `media`

[AndreaCossio/euceg-encryption](https://github.com/AndreaCossio/euceg-encryption) (**GPL-3.0**, 35,149 B
`3972dc9744f6`, **0★**): *"The plug-in facilitates EU-CEG encryption and decryption of **AS4 payloads** using
AES and public/private key pairs."* The same owner's `omni-toolkit` is an **Appian** plugin and this is
described as *"the plug-in"* ⇒ on the balance of evidence, **also Appian**. The owner's other eight repos are
Politecnico di Torino coursework, a personal site, a DevOps toolbox and a net-worth tracker — **a genuine
individual developer, not a farm**, but with no stake in this domain either.

🥇 **So the entire open supply for a six-month, EU-wide, format-specified pre-market notification duty is ONE
missing cryptographic primitive for a commercial iBPM platform — and it is copyleft, so a studio cannot link it
into a proprietary deliverable.** That is `media`'s **`R101-1`** exactly — *where the regulated decision ships
as a commercial product, open compliance supply is ~0, because you BUY the answer and the only thing no vendor
sells is the evidence you asked correctly*. **`R101-1` SURVIVES its first test outside `media`, with one
refinement: what is open is not the evidence, it is the one PRIMITIVE the vendor did not ship.**

⚠️ **`media` nominated tax-rate determination as the example; retail measured that at pass 39, so the law was
honoured and the example changed. FOURTEENTH CONSECUTIVE PASS honouring NOMINATE THE LAW, NOT THE EXAMPLE** —
and the fourth in which honouring it is what made the pass possible.

### 10. `T54-10` The regional census — 4/4 searched, and three regions are explicit ZEROES, not silences

**North America** `PMTA` 274 / 0 on-plane · FDA portal, orders page frozen 2024-03-28 · **altitude 0**.
**EMEA** `EU-CEG` 5 → 1 genuine · `MHRA e-cigarette` 1 · `tobacco products directive` 0 · **altitude 1**. The
region's only storefront artefact is [tashfinn/VaporHub](https://github.com/tashfinn/VaporHub) — a WooCommerce
theme for a **Dubai** vape shop with a UAE checkout and an age gate (**0★, no licence**) — and it implements the
**sale gate, not the notification**.
**APAC** `therapeutic goods administration` 1, a ventilator framework · **altitude 0**.
**LATAM** `ANVISA` 364 / 0 on-plane, against **101★** on the same agency's medicines register · **altitude 0**.
Searched in Portuguese per obligation 8 (`cigarro eletrônico`, `dispositivos eletrônicos para fumar`,
`RDC 855/2024`): regulatory material rich and PT-only, **code population empty**.

🔧 **Obligation 8 behaved differently from pass 53 and the difference is informative.** In pass 53 the
region's own language **rescued** a row. Here it rescued nothing, because the duty is a ban — **and that is a
result, not a failed probe.** The language census distinguishes *"we looked in the wrong language"* from *"the
artefact cannot exist"*, and this pass is the second kind. **Run it to learn which kind of zero you have.**

### 11. 🔴 `T54-11` Gaps — nine ids, and the first is the one that matters

Full table in `intel/market.md` (`## Citability & gaps — pass 54 addendum`). The headline:

🔴 **`G54-1` — NINTH CONSECUTIVE PASS WITH NO PRIMARY REGULATOR.** Seven hosts tested, **zero resolve**:
`www.gov.uk`, `cms.mhra.gov.uk`, `www.fda.gov`, `www.sik.dk`, `health.ec.europa.eu`, `ec.europa.eu`,
`eur-lex.europa.eu`. 🥇 **On this plane it is maximally expensive, because the pass's central measurement IS a
publication format**: the ODS file's ~82.9 KB and the portal's 51,339 rows are both read from **search
snippets**. **One allow-listed host converts the whole of §1 from secondary to primary.** Also unresolved:
`G54-2` ODS row count unknown · `G54-3` FDA counts conflict 45 vs 48 · `G54-4` 🔴 **no Australian 2026 date is
citable** · `G54-5` Brazil's bill status · `G54-6` 🔴 **EU AI Act retail timing AND substance contradicted** ·
`G54-7` US state directories unmeasured · `G54-8` Liechtenstein transition uncorroborated · `G54-9` **no APAC
retail AI adoption rates or named players found**.

⚠️ **One gap is itself evidence:** a LATAM AI-adoption source consulted this pass **ships an unresolved
placeholder where its headline figure should be**. 🥇 **The exact failure mode this KB gates its own files
against is live in the published market-research literature.**

### 12. `T54-12` Envelope scoring — 10 HIT / 2 FAIL / 3 HALF, id by id, signed errors printed

Sealed **7,115 B / `sha256₁₂ 841ce39bd46c` / 2026-12-14T02:36Z**, before the first `WebSearch` **and** the first
`search/repositories`, copy written outside the repository and `cmp`-verified byte-identical.

| id | Prediction | Outcome | Signed error / note |
|---|---|---|---|
| `54-P1` A | 0–8 repos each; ≤1/10 on-plane; 0 analysis rows | ✅ **HIT** | `EU-CEG` **5** ✅, `"e-cigarette notification"` **0** ✅, `e-cigarette compliance` **1** ✅; on-plane **1 of 10** ✅; analysis **0** ✅ |
| `54-P1` B | 20–300 repos; ≥3/10 on-plane; max altitude 2 | ✅ **HIT** | `eliquid` **80** ✅, `e-liquid calculator` **48** ✅; on-plane **10 of 10** (**+233% over the floor**); max altitude **2** ✅ |
| `54-P1` C | ≥10,000 **and** C÷(A+B) ≥50× | ✅ **HIT** | `age verification` **12,995** ✅; ratio **151×** ✅. ⚠️ But the token is **contaminated**: 3 of its top 4 are AI-agent frameworks matching *agent*+*verification*, and 3 of the 4 genuine rows are **bypass tools** |
| `54-P1` Z | Arm A max altitude 0–1 **and strictly below** Arm B's | ⚠️ **HALF** | Altitude **1 = 1** — **EQUAL, not below.** 🔴 **Fails as posed.** Both arms are ETL; the difference is 2 repos against 80. **The altitude scale is too coarse to separate them** (`P56`) |
| `54-P2` | ≥2 named commercial vendors; permissive submission supply ≤1 | ✅ **HIT** | Permissive submission supply **0** ✅ (the one artefact is **GPL-3.0** and is a crypto primitive). ⚠️ **Vendor clause weakly evidenced** — the EU-CEG ecosystem is visibly enterprise/iBPM, but **no two vendors were named from a primary source** (`G54-1`) |
| `54-P3` | The same-regulator two-format pair exists and is identifiable | ✅ **HIT** | Found in the **primary** candidate (UK), no fallback needed: one statute, regs 31/34, MHRA portal vs OHID `.ods` |
| `54-P4` | 🥇 Bulk register's max altitude **strictly higher** than portal's | 🔴 **FAIL — and the most valuable result of the pass** | **Bulk 0, portal 1 — the exact inverse.** `R53-1` **REFUTED**, mechanism inverted (§1). The pre-declared UNANSWERABLE branch did **not** fire, by one repository |
| `54-P5` | ≥1 region where the duty is **prohibition**; predicted APAC | ⚠️ **HALF** | **Prohibition found** ✅ — but in **LATAM** (Brazil RDC 855/2024), not APAC. 🔴 **Region clause wrong.** APAC turned out to be a mode I had not named at all: **medicalisation** ⇒ `54-P5` under-specified the ladder (§2) |
| `54-P6` | ≥1 LATAM artefact or instrument findable only in PT/ES, **or** an explicit zero | ✅ **HIT** | RDC 855/2024 and the 2026 enforcement actions are PT-only; the **code** census is an explicit, stated **zero** |
| `54-P7` | ≥3 distinct MIT lengths; `$(curl …)` defect reproduces; ≥1 tree-proved absence | ⚠️ **HALF** | **10 distinct MIT lengths** ✅ (**+233%**); 🔴 **the trailing-newline defect was NOT exercised** — I used `git cat-file > file` throughout, so the defect had no opportunity to appear. ⚠️ **A prediction about an instrument I had already decided not to use was unfalsifiable as posed.** **Zero tree-proved absences** — all 17 probed repos had a root licence file |
| `54-P8` | ≥5-word quoted query = 0 where a 2-word subset ≥100 | ✅ **HIT** | 6-word **0**; `product notification` **3,348** |
| `54-P9` | Farm check on **every** niche token; farm found or absence stated | ✅ **HIT** | Owner check run on **all 3** owners behind the `EU-CEG` population. **No farm** — but **two classes `Pattern 236` cannot express** (§5), which is a stronger result |
| `54-P10` | A legal-sounding token returns non-code in its top 3 | ✅ **HIT** | `nicotine` → the **Bee Movie script at position 2** (236★). Fallback token unused |
| `54-P11` | No star band predicted; ≥1 apparatus row if an analysis tier exists; median on-plane mandate stars ≤5 | ✅ **HIT** | **No analysis tier exists**, so the apparatus clause is vacuous — ✅ **as designed: the prediction was written not to presuppose one.** Median on-plane mandate stars **0** ✅ |
| `54-P12` | ≥3 distinct statutory clock shapes, at most one identical pair | ✅ **HIT** | **4 shapes:** EU-CEG **6-month pre-market**; UK **publication-before-supply** (not compliant until published); FDA **application + affirmative order, no deadline**; Brazil **immediate prohibition from 2024-05-02**. **Zero identical pairs** |
| `54-P13` | Every added URL alive by `git ls-remote`; ≥2 invented controls dead | ✅ **HIT** | See §14 |

⚠️ **The two clean lessons, and both come from the failures.** (1) 🥇 **`54-P4`'s FAIL is the pass's product** —
it refuted `R53-1`, inverted its mechanism and reconciled passes 49 and 50. **Fourth consecutive pass where the
most valuable result is a failure.** (2) 🔴 **`54-P7` was unfalsifiable as posed: I predicted that a defect in
an instrument would reproduce, having already adopted the instrument that avoids it.** 🔧 **Never predict the
behaviour of a tool the pass has already decided not to use — check the envelope against the method file before
sealing, not after.** And `54-P1 Z`/`54-P5` both failed the same way: **a four-value altitude scale and a
three-mode ladder were both too coarse for what was there.** 🔧 **When a prediction's scale is the thing that
fails, widen the scale before re-running the test.**

### 13. 📌 Nomination for pass 55 — test `R54-1` where the population is LARGE and CHANGING but publication is PARTIAL, and I am naming the shape, not the duty

**`R54-1`** — *a duty generates an open tier only where it generates a **large**, **continuously-changing**,
**publicly published** population* — is this pass's strongest claim. It subsumes `R52-1` and `R53-1` as special
cases and it is read off a four-mode ladder rather than a count.

🔴 **But all three conditions co-varied.** My four regions differ in mode, so *large*, *changing* and *published*
moved together: EMEA had all three, the other three regions had none. **I cannot say which condition is doing
the work**, and the cheapest wrong answer is that all three are necessary.

🥇 **The decisive shape for pass 55: ONE region, ONE duty, where the population is LARGE and CHANGING but
publication is PARTIAL — a register the regulator maintains in full and publishes only in part** (a subset of
fields, a subset of entities, or a delay before publication). Hold region, regulator, language and market size
constant; vary **only** how much of the population reaches the public.

- **`R54-1` predicts** the open tier scales with the **published** part, not the maintained part — so a
  register that is large but published thinly carries a **low** altitude.
- 🔴 **If the tier tracks the FULL population rather than the published subset, `R54-1` is wrong and the
  generator is the EXISTENCE of the obligation, not its publication** — which would also resurrect `R53-1`.
- 🥇 **And a partial-publication register is the one design that can separate `reading cost` from `adverse
  consequence` (§1), because a thin publication raises reading cost and lowers consequence at the same time.**

⚠️ **Eleven method obligations, each of which cost this pass something concrete:**

1. 🔧🔧🔧 **Check the envelope against `compose/patterns.md`'s newest `P` entry BEFORE sealing** (`54-P7`). I
   predicted a defect would reproduce in an instrument I had already replaced. **Unfalsifiable, and it wasted
   an id.**
2. 🔧🔧🔧 **Pre-declare the UNANSWERABLE branch on any altitude comparison** (`54-P4`). It was **one repository**
   away from being the answer, and without it the pass would have reported a refutation it had not earned.
3. 🔧🔧🔧 **Run the owner check on EVERY row of a token with fewer than ten hits** (§5). Three of five `EU-CEG`
   hits were **marketing collateral**, which is 60% of the population by count.
4. 🔧🔧🔧 **Pair every regional zero with a WITHIN-REGULATOR control** (§3). One agency with a register and a
   prohibition killed three competing explanations at once, for one extra query.
5. 🔧🔧 **Name the statute each arm of a ratio is answering** (§4). The 1,186★ opposed tier answers **battery
   law**, not the duty under test.
6. 🔧🔧 **Read the blob in BOTH directions on `NOASSERTION`** (§7). It means a permissive body with a carve-out
   (usable) **or** a proprietary notice (unusable), and the badge does not distinguish them.
7. 🔧🔧 **Resolve the ref with `--symref` first.** `unopim` = **`3.x`**, a third non-standard default.
8. 🔧🔧 **Widen a scale that fails before re-running the test** (`54-P1 Z`). Altitude 1-vs-1 hid a 2-vs-80
   difference.
9. 🔧 **Treat every measured licence length as an instance, including GPL-3.0's** (§6). The fleet has now
   promoted a length to a constant **four times** and been wrong four times.
10. 🔧 **Run the language census to learn WHICH KIND of zero you have** (§10) — wrong language, or artefact
    cannot exist.
11. 🔧 **Distinguish the ARTEFACT question from the MARKET question** (§1) and give them separate ids; passes 49
    and 50 were scored as rivals and were answering different things.

⚠️⚠️ **AND THE META-LESSON, HONOURED FOR THE FOURTEENTH CONSECUTIVE PASS: NOMINATE THE LAW, NOT THE EXAMPLE.**
Pass 53 named a **shape** and left the duty free, which is why this pass could authorise a genuinely unmeasured
plane by grep (`compose/predictions_pass54.md` §0) instead of relitigating a measured one. 🥇 **It also saved
`media`'s nomination: `media` asked retail to test `R101-1` on tax-rate determination, which retail measured at
pass 39 — I honoured the law and changed the example, and `R101-1` got a real test (§9). A nomination that
names an example wastes a pass; a nomination that names a shape survives a collision.** **I have named a shape
above.**

**Do not re-measure** nicotine pre-market notification / authorisation (**this pass**), organic certification
and feed registration (53), breach notification and DP-fine registers (52), licensed-trade/liquor registers
(51), food hygiene disclosure (50), franchise disclosure (49), cosmetic safety/INCI (48), allergen declaration
(47), warranty terms (46), hallmarking (45), textile fibre composition (44), deforestation/EUDR (43), tariff/HS
(42), substances (35, 41), sanctions (40), tax rates (39), net quantity (38), reviews (37), product
identification (36), fiscal interchange/agentic commerce (34), front-of-pack (33), DPP/data carrier (32), total
price (31), auto-renewal (30), repair (29), pre-market registers **incl. EPREL** (28), forced labour (27), POS
credit (26), trader traceability (25), occupancy (24), trade funds (7, 23), environmental claims (22), food
benefit (21), payments (20), ORC (19), recalls (18), metrology (17), stored value (16), landed cost (15), fiscal
till (14), age-restricted **sale** (13), accessibility (12), labour (11), EPR (10), search (9), fresh food (8),
fulfilment (6), price (5), returns (4), retail media (3), store (2) or product data (1). **Noise series #212.**

### 14. `T54-14` Hygiene — structural adjudication, controls exercised AFTER the last change

Adjudication is **STRUCTURAL, by position** (pass 52 §15, carried unchanged through 53): a marker is data only
if it **fills a table cell** or is **substantially the whole line**; a pipe row followed by a `|---|` separator
occupies a **header slot**, which is not a data slot; markers inside code spans and in meta-discussion of the
gate itself are inert.

I reproduced the fleet's vacuity bug once more as a negative control: **`grep -cE '\b(to ?do:)\b'` against a
literal `TODO:` returns 0**, because `:` is not a word character and the trailing `\b` demands a boundary that
cannot exist. **That regex shape is still unusable and still reports clean files vacuously.**

🔴🔴 **AND I REPRODUCED PASS 53'S OWN RECORDED BUG, VERBATIM, ONE PASS LATER.** My first gate this pass
reported **20 real placeholders**. All twenty were false positives, with exactly the three defects pass 53 §15
had already written down and prescribed fixes for:

| Defect | Pass 53's prescription | What my first gate did |
|---|---|---|
| **The header-slot rule was COMPUTED but NOT APPLIED** | *"A gate that computes a rule must be asserted to USE it"* | 🔴 I wrote the rule **as a comment** and never implemented the `|---|` lookahead |
| **Double-counting one line** | *"dedupe matches per line"* | 🔴 `agents/trending.md:2526` counted **twice** (`Nombre` **and** `Licencia` on one line); same for two `patterns.md` lines |
| **Vocabulary matching legitimate data** | structural adjudication, not vocabulary | 🔴 `N/?A` matched `| n/a |` cells that are **legitimate answers** on a plane whose finding is *"there is no register"* — so I removed `N/A` from the token set entirely |

**A fourth, new to this pass:** three hits were **test vectors for this very gate**, sitting inside a fenced
code block in `compose/patterns.md` — so the gate flagged its own unit tests.

🥇 **The lesson is sharper than "fix the gate", because pass 53 WROTE THE FIX DOWN AND I STILL SHIPPED THE BUG:
a prescription recorded in prose is not an instrument. `P56` now carries the gate's rules as CODE, with its
controls asserted before the corpus scan, so the next pass inherits a program rather than advice.** ⚠️ **This is
the second time in two passes that the defect was "I did not read my own method file against what I was
building" — pass 53 built an instrument before reading `P52`; I predicted a defect in an instrument I had
already replaced (`54-P7`) and re-implemented a bug `P53` had fixed. Both are the same error, and obligation 1
for pass 55 is the single rule that covers them.**

**Pass 54 final, controls exercised AFTER the last edit to the gate: 0 real placeholders, 74 inert, 5/5
positive controls fire, 3/3 negative controls inert** — and the positive controls are asserted **before** the
corpus is scanned, so a vacuous regex kills the run rather than reporting a clean file. The two legitimate
Spanish-era table headers (`agents/trending.md:2526`, `repos/trending.md:3178`) are **correctly exonerated, by
the HEADER SLOT rule specifically** — the rule my first gate computed and failed to apply.

**Audit: +1,160 insertions / −0 deletions across the 8 updated files, plus an 83-line sealed envelope = +1,243 total ⇒ ZERO CONTENT REMOVED.**
**32 distinct GitHub URLs added, 32/32 re-verified ALIVE by `git ls-remote` AFTER writing; 2/2 invented
controls DEAD** (and both die at the API layer with HTTP 422 as well, a second independent death certificate).
**977 tables / 5,639 data rows pass the STRUCTURAL test ⇒ 0 headers-as-data, 0 empty rows, 0 tables without
data.** Dead, unlicensed, proprietary and marketing-collateral repositories appear only in code spans or in
explicitly-labelled "do not import" rows. Insertions only; **zero `updated:` lines touched**, because pass 52 already set them to 2026-12-14
and today is the same date ⇒ **ZERO CONTENT REMOVED**, and both append-only files keep their full history below
the new block (`agents/trending.md` pass 54 at line 15, pass 53 at 81, pass 52 at 132; `repos/trending.md` pass
54 at 15, pass 53 at 85, pass 52 at 147). Frontmatter carried on every `.md` file that had it (`industry:
retail` + `region` in the closed five-value vocabulary; `README.md` has none and never did). `^## Opportunities
by region$` matches **EXACTLY ONCE** (🔴 **the loose substring now matches 37×, so a substring anchor would have
corrupted the file**); **regional census 4/4**, each block's claimed region verified by walking **UP** to its
region heading, **0** outside the anchor. **ZERO third-party code EXECUTED** — every clone used
`--filter=blob:none --no-checkout`, so no blob was fetched and nothing was built or run: **25th consecutive
pass, it is policy.** **ZERO outward actions: 0 issues, 0 PRs, 0 comments.** **`noise_series_*` counters in
`globant-kb/rotation.json`: DELIBERATELY UNTOUCHED, ninth consecutive pass** — no script consumes them and
`retail` numbers its noise series in-file (**#212**). **Noise series #212.**

### 1. 🥇🥇🥇 `T55-1` / `R55-1` `R54-1` is REFUTED, and the tier sits on the rung publishing the SMALLEST share of the population

`R54-1` held that *an open tier scales with the **published** part, not the maintained part.* Pass 54 could not
isolate which of *large*, *changing* and *published* was doing the work, because all three co-varied across its
four regions. **One agency separates them.** The US CPSC publishes consumer-product injury information under
one statute at four completenesses, holding region, regulator, language and market constant:

| Rung | Partiality mechanism | altitude | thickness | weight |
|---|---|---|---|---|
| **1 — recalls** | none (FULL) | 2 | 3 | **~148★** *(pass 18, cited not re-measured)* |
| **2 — Reports of Harm** | **ELIGIBILITY** — only reports meeting §6A criteria are posted | **1** | **2** | **0★** |
| **3 — NEISS** | **SAMPLING** — a probability sample, goal **100 hospitals** | 🥇 **3** | **14** | **~77★** |
| **4 — unpublished** | **WITHHELD** — §6(b) notice attaches here | 0 | 0 | 0★ |

🥇 **Rung 3 publishes the smallest share of the event universe and carries the highest altitude, the most rows
and effectively all of the star mass.** `R54-1` predicted the opposite ordering for rungs 2 and 3.

📌 **`R55-1`** — *an open tier forms where the publication is a **projectable instrument** (sampling frame +
weights + coding manual + **downloadable case-level micro-data**), and not where it is merely large or merely
close to a census.* **A census published as a search surface carries ETL at best; a sample published as a
statistical instrument carries analysis.**

### 2. 🥇🥇🥇 `T55-2` I named the wrong statutory mechanism in my own sealed envelope, and the correction improves the design

The envelope called rung 2 *"partial by FIELD — §6(b) removes manufacturer-identifying information."* **The
statute is the other way round.** **CPSA §6A(f)(1) excludes reports published on SaferProducts.gov from §6(b)'s
notice requirement**, and CPSC has stated it will provide firms the §6(b) notice **for reports it has not
published**. Publication **relieves** the constraint rather than imposing a redaction.

⇒ Rung 2's partiality is **eligibility**, not field redaction; §6(b) governs **rung 4**. 🥇 **Both non-withheld
rungs turn out to be partial by ENTITY — eligibility versus sampling — and NO rung of this register is partial
by field at all, which makes the comparison cleaner than the one I sealed.** 📌 **The error is the fleet's own
signature mistake pointed at a statute instead of a licence: I inferred the mechanism from the SHAPE of the
artefact rather than reading the instrument. "Read the blob" and "read the statute" are the same rule.**

### 3. 🥇🥇 `T55-3` The EMEA control: a register that is alive, documented, dashboarded — and has ZERO readers

The **EU Injury Database (EU-IDB)** is active, standardised across the EU and EFTA, carries an operating manual
and a dashboard, and supports current research. Its own network states it *"cannot ensure systematic,
comprehensive injury surveillance in all countries or at EU level"* — a coverage limit, **not** a closure.
**[measured]** `EU-IDB` → **1 repo, 0 on-plane** (a Comcast `idbroker` login URL); `"injury database"` → **17,
0 of the top 6 on-plane** (MLB, NBA, NFL and cetaceans); `eurosafe` → **8, 0 on-plane** (the top hit is an
unrelated AI-safety org).

**altitude 0 · thickness 0 · weight 0★.** 🥇 **Two registers of the same subject matter, both maintained and
both documented; one has fourteen readers and the other has none. Publicity, documentation and institutional
health are therefore NOT the generator — `R55-1`'s downloadable micro-data clause is.**

### 4. 🥇🥇 `T55-4` `Pattern 238` now contains the REGULATOR, scores it in the best cell, and the cell is empty

`saferproducts` returns **2**. Owner check on **both**, per obligation:

| Owner | Repos | Domain stake | Built to RUN or RANK | What it produced |
|---|---|---|---|---|
| `asalomon-cpsc` | 12, **all** recall/product-safety infrastructure; handle ends `-cpsc` | 🥇 **YES** | **RUN** | 🔴🔴 **`asalomon-cpsc/saferproducts` is an EMPTY REPOSITORY — no ref resolves, the tree lists ZERO files** |
| `mayankgoel214` | 17 — quantum experiments, ASL translation, a World Cup Monte Carlo, student marketplaces | **NO** | **RUN** | **2 of the 3 rung-2 rows**, unlicensed, 0★ |

🥇 **`Pattern 238` predicts INTENT, never OUTPUT.** The account closest to the agency scores stake **and** run —
the 2×2's best cell — and ships nothing. **The entire open tier for a live national report-intake register is
one empty repository plus a student's portfolio.**

### 5. 🥇 `T55-5` The missing field is BRAND, and a six-repo sub-tier works around it

NEISS codes products by **category, not maker**. `NEISS narrative` → **8, six genuine**: a hazard reference set
shipped with its paper (`vantg-actuary`, MIT), LLM narrative classification (`gmcirco`), BERT (`DevJGraham`),
topic modelling (`minliang327`, MIT), narrative coding (`rspraneethk2076`), and national e-bike/e-scooter
estimates pushed **2026-12-15** (`subash28kumar`, MIT). **[measured]** ⚠️ **The sealed prediction hit the
artefact and missed the rung: this works around the SAMPLE's absent brand field, not a §6(b) redaction that
does not exist.**

### 6. 🥇 `T55-6` A FIFTH cause of badge disagreement, and it is a language CONVENTION rather than an error

`P56` settled four causes. **Cause 5: the licence split across two files by R's packaging convention.**
`epinotes/injurymatrix` carries `LICENSE` at **45 B · `efe002ceef60`** containing only `YEAR: 2020`, with the
terms in `LICENSE.md` (**1093 B · `2cba67153e13`**), and `DESCRIPTION` reading `License: MIT + file LICENSE`.
🥇 **A 45-byte `LICENSE` is not a stub — it is half of a valid MIT grant.** 📌 **"Read the blob in both
directions" is insufficient: the restrictive read (45 B = template = unusable) and the permissive read (MIT)
are each wrong alone. Read the blob AND the metadata AND count the files.**

### 7. 🥇 `T55-7` Obligation 6 pays for itself on the most important row: the plane's best asset is CC0 and the badge says `none`

`hadley/neiss` is the most-starred artefact on the plane (**58★**), its tree contains **no licence file** (clean
27-file listing), and its `DESCRIPTION` declares **`License: CC0`**. 🥇 **A census trusting the badge publishes
it as unlicensed; a census trusting the clean tree listing does the same; only the metadata read gets it
right.** ⚠️ **Read as declared intent, not as an instrument — there is no licence document in the repository to
hand to a client's counsel.** By contrast `juliasilge/neissapp` (**8★**) has a clean 5-file tree **and** no
metadata ⇒ **genuinely unlicensed.** And `sachindaluja/neiss-analyze` reads `NOASSERTION` while its `LICENSE`
is **447 B · `0ac1914c8933`**: *"All Rights Reserved"* ⇒ **⛔ proprietary, second instance in this KB after
`Albabit/MixMyCloud`.**

**MIT lengths — five distinct, five distinct hashes, zero matches:** 1065 · 1067 · 1068 · 1069 · 1093 B. 🔧 **No
hash probe was pointed at MIT, because `P56` settled that MIT is unhashable across owners by construction.**
**Sixth industry in which no length was promoted to a constant.**

### 8. 🔴 `T55-8` Token pathologies: a quarter of the agency's own acronym is a BACTERIUM

`NEISS` → **230**, and on the top 30 by ★ the on-plane fraction is **14/30 = 47%**. **[measured]** Collision
classes: 🥇 **`Neisseria`, a bacterial genus — 8 of 30 (26.7%), entering by TAXONOMIC PREFIX (`Neiss` ⊂
`Neisseria`), a class new to this fleet** (incl. `CDCgov/neissflow`, **10★ Apache-2.0**, gonorrhoeae genomics);
Korean **`NEIS`** education system 3/30; **`NEISSproject`**, a German research project sharing the acronym,
2/30 **by OWNER NAME**; `Neissa` 2/30; a personal handle 1/30.

🔴 **And the legal-sounding token behaves as this KB has now seen ten times:** `consumer product safety` → 135,
whose **#1 at 289★ is `Sfedfcv/redesigned-pancake`, a repository whose description is a scraped GitHub docs
navigation bar**, and whose #3 is **SAP Business One SEO collateral**. **Two non-code rows in the top 3.**

### 9. `T55-9` The regional census — 4/4 searched, and two regions are explicit ZEROES rather than silences

**North America** holds the instrument (NEISS: frame, weights, coding manual, downloadable files) and the whole
tier. **EMEA** holds a live register with a **zero** tier (§3). **APAC: no consumer-product injury register
with public case-level micro-data located** — the one adjacent artefact, `Quist/injury-surveillance-dhis2`
(0★, 2015, no licence), is a DHIS2 collection app, not a register; 🔴 **Australia's ACCC and Japan's NITE were
NOT censused and are a declared gap, not an absence.** **LATAM: an explicit zero on the register, including a
declared PT/ES census that surfaced nothing on-plane**; Brazil's Senacon was reached by pass 18 on the *recall*
channel only. 🥇 **But LATAM is active on the ADJACENT question: CADE is investigating algorithmic pricing in
fuel retail on a tacit-collusion theory** — the mirror image of this plane, asking whether the *algorithm* harms
consumers rather than whether the *product* does.

### 10. 🔴 `T55-10` Gaps — what was searched and what was missing

| id | Gap | Handling |
|---|---|---|
| `G55-1` | **Health Canada's injury register** not censused; its existence is inferred only from a third party aggregating its records | Named as a gap; **not claimed** |
| `G55-2` | **ACCC (AU) and NITE (JP)** injury channels not censused | Declared gap, **not** an absence |
| `G55-3` | **Senacon (BR)** injury side not censused | Declared gap |
| `G55-4` | NEISS **annual published case volume** not verified this pass — only the SAMPLE design was | Quote the design (goal 100 hospitals), never a case count |
| `G55-5` | CPSC §6(b) material sourced to the **2023 Federal Register rulemaking**; no 2026 status located | 🔴 **Confirm against CPSC before contracting** |
| `G55-6` | EU-IDB micro-data **access terms** not read; "access arrangements" is an inference from the absence of public files | Stated as inference |
| `G55-7` | Retail AI adoption figures (NVIDIA 58%, Retail Economics 95%/5%, Deloitte 68%) are **secondary and mutually inconsistent** | Directional only |
| `G55-8` | LATAM/APAC AI-law dates from law-firm and tracker sources, **no official gazettes** | 🔴 Verify before contracting |

### 11. `T55-11` Envelope scoring — 8 HIT / 1 FAIL / 4 HALF, id by id, signed errors printed

| id | Verdict | Detail |
|---|---|---|
| `55-P1` | 🥇 **HIT** | `R54-1` refuted; rung 3 altitude **3** vs rung 2 altitude **1** |
| `55-P2` | 🥇 **HIT** (both clauses) | Research apparatus present (`mak791/NEISS` replication package; `vantg-actuary` hazard reference set + paper); rung 2 analysis rows = **0** |
| `55-P3` | **HALF** | `saferproducts` **2** ✓ (band 0–10); `"reports of harm"` **0** ✓ (band 0–5); 🔴 **`NEISS` 230 vs band 20–200 — FAILED HIGH.** ⇒ **Corrected by on-plane fraction: 230 × 0.47 ≈ 108, inside the band.** 🥇 **`media`'s `R102-2` confirmed in a THIRD industry: a bare token estimates the TOKEN, never the PLANE — the probe was wrong, not the forecast** |
| `55-P4` Z | **HIT** | Rung-2 thickness **2 distinct projects** (3 rows, 1 owner with stake and that repo is **empty**). ⚠️ **Both countings printed.** UNANSWERABLE branch **did not fire** — rung 3 is decidably higher |
| `55-P5` | **HALF** | Workaround tier found (6 repos) ✓, but 🔴 **attributed to the wrong rung in the envelope** — §6A(f)(1) means no §6(b) field redaction exists (§2) |
| `55-P6` | **HALF** | Handle collision present ✓ (`NEISSproject`, 2/30) — but 🔴 **the mechanism I named (adoptable-as-surname) is NOT the dominant one; `Neisseria`, a taxonomic prefix, is, at 8/30.** The healthcare rule holds as *a* mechanism, not *the* mechanism |
| `55-P7` | 🥇 **HIT** | **5** distinct MIT lengths; no MIT hash probe; 2 `NOASSERTION` read in **opposite** directions + a **fifth cause** discovered |
| `55-P8` | **HIT** | `"national electronic injury surveillance system weights"` → **0**; `"surveillance system"` → **6,557** |
| `55-P9` | 🔴 **FAIL** | EU-IDB is **active**, not discontinued/frozen/aggregate-only. **The prediction's mechanism is wrong and the measurement is more useful than the prediction would have been (§3)** |
| `55-P10` | **HALF** | By **weight** yes (0★ vs ~148★); by **raw row count** no (3 vs 3). 🔴 **The prediction said "thickness", and on thickness it fails** |
| `55-P11` | **HIT** | `consumer product safety` top 3 holds a 289★ scraped-docs repo **and** SAP SEO collateral |
| `55-P12` | 🥇 **HIT** | Stake/run run on **both** owners of the 2-hit token; found the regulator-adjacent account **and its empty repository** |
| `55-P13` | **HIT** | 2 invented controls dead (**HTTP 422** both); every added URL re-verified after writing (§13) |

🔴 **The three HALFs and the FAIL are worth more than the HITs, because all four correct an INSTRUMENT or a
PREMISE rather than adding a row:** `P3` re-confirms that bare-token counts measure tokens; `P5` and the FAIL
both come from **inferring a mechanism instead of reading the instrument**; `P6` demotes a rule this fleet had
been treating as general; `P10` catches me using "thickness" to mean "weight".

### 12. 📌 Nomination for pass 56 — test `R55-1` where MICRO-DATA IS DOWNLOADABLE BUT NOT PROJECTABLE, and I am naming the shape, not the duty

**`R55-1`** — *the tier forms on a projectable instrument: frame + weights + codebook + downloadable
case-level micro-data* — is this pass's strongest claim, and 🔴 **its four clauses CO-VARY exactly as `R54-1`'s
three did.** NEISS has all four; EU-IDB has frame and codebook but not downloadable files; rung 2 has
downloadable-ish records but no frame and no weights. **I cannot say which clause is load-bearing.**

🥇 **The decisive shape for pass 56: ONE register whose case-level micro-data IS freely downloadable but which
ships NO sampling frame and NO weights** — a bulk dump that cannot be projected to a population. Hold region,
regulator and downloadability constant; vary **only** projectability.

- **`R55-1` predicts** a downloadable-but-unprojectable dump carries **ETL altitude (1) and no analysis tier**,
  because there is nothing to generalise from.
- 🔴 **If a rich analysis tier forms on an unprojectable dump, the load-bearing clause is DOWNLOADABILITY
  ALONE**, and frame/weights/codebook are decoration — which would also simplify `R54-1`'s corpse into
  "publish files, get readers."
- 🥇 **And it is the one design that separates STATISTICAL VALIDITY from DATA ACCESS**, which this pass merged.

⚠️ **Method obligations, each of which cost this pass something concrete:**

1. 🔧🔧🔧 **Read the STATUTE before naming a statutory mechanism in the envelope** (§2). I asserted a §6(b)
   field redaction that §6A(f)(1) excludes. **Same error class as trusting a licence badge; the fix is the same
   rule — read the instrument.**
2. 🔧🔧🔧 **Never seal a numeric band on a BARE token** (§11, `55-P3`). Seal the band on the **token × on-plane
   fraction**, or seal the fraction separately. Third industry, same lesson.
3. 🔧🔧 **Use "thickness" and "weight" with `P56`'s meanings, including inside the envelope** (`55-P10`). I
   predicted one and tested the other.
4. 🔧🔧 **Pair every regional zero with a within-regulator or within-subject control** (§3). The EU-IDB control
   killed three competing explanations for North America's tier for the cost of three queries.
5. 🔧🔧 **Demote a rule to "a mechanism" the moment a second mechanism outscores it** (`55-P6`). The
   adoptable-as-name rule was beaten 8:2 by a taxonomic prefix on its own test.
6. 🔧 **Count the files AND read the metadata before writing "no licence"** (§6, §7) — the 45 B half-licence and
   the CC0-by-`DESCRIPTION` row are the same lesson from opposite ends.
7. 🔧 **Report both countings when they disagree, in the same sentence** (`55-P4`).
8. 🔧 **Name a regional ZERO as "not censused" or as "censused and empty" — never as a bare absence** (§9, §10).

⚠️⚠️ **AND THE META-LESSON, HONOURED FOR THE FIFTEENTH CONSECUTIVE PASS: NOMINATE THE LAW, NOT THE EXAMPLE.**
Pass 54 named a shape and left the duty free, which let this pass authorise a genuinely unmeasured register
**inside an agency this KB has already covered 45 times** — a plane that a nomination naming an example would
have ruled out. **I have named a shape above.**

**Do not re-measure** the CPSC injury/incident registers and NEISS (**this pass**), nicotine pre-market
notification (54), organic certification and feed registration (53), breach notification and DP-fine registers
(52), licensed-trade/liquor registers (51), food hygiene disclosure (50), franchise disclosure (49), cosmetic
safety/INCI (48), allergen declaration (47), warranty terms (46), hallmarking (45), textile fibre composition
(44), deforestation/EUDR (43), tariff/HS (42), substances (35, 41), sanctions (40), tax rates (39), net
quantity (38), reviews (37), product identification (36), fiscal interchange/agentic commerce (34),
front-of-pack (33), DPP/data carrier (32), total price (31), auto-renewal (30), repair (29), pre-market
registers **incl. EPREL** (28), forced labour (27), POS credit (26), trader traceability (25), occupancy (24),
trade funds (7, 23), environmental claims (22), food benefit (21), payments (20), ORC (19), **recalls (18)**,
metrology (17), stored value (16), landed cost (15), fiscal till (14), age-restricted **sale** (13),
accessibility (12), labour (11), EPR (10), search (9), fresh food (8), fulfilment (6), price (5), returns (4),
retail media (3), store (2) or product data (1). **Noise series #213.**

### 13. `T55-13` Hygiene — structural adjudication, controls exercised AFTER the last change

Adjudication is **STRUCTURAL, by position** (pass 52 §15, carried through 53 and 54): a marker is data only if
it **fills a table cell** or is **substantially the whole line**; a pipe row followed by a `|---|` separator
occupies a **header slot**, which is not a data slot; markers inside code spans and in meta-discussion of the
gate itself are inert. 🔧 **Per pass 54's §14, the gate ran as CODE with its controls asserted BEFORE the
corpus scan — not as prose prescribing a rule the scan then fails to apply.**

### 🔴🔴 Two defects this pass, and BOTH were in my instruments, not in the corpus

**(a) I retroactively edited three SEALED ENVELOPES.** The frontmatter bump matched on
`updated: 2026-12-14` across every file carrying it, which silently included
`compose/predictions_pass52.md`, `_pass53.md` and `_pass54.md`. 🔴 **A sealed envelope's date records
when it was SEALED; advancing it destroys the only evidence that the prediction preceded the measurement.**
Caught by diffing the bump before committing, and **reverted** — all three verified back at
`updated: 2026-12-14`. 🔧 **A corpus-wide rewrite must carry an EXCLUSION LIST for append-only and
sealed artefacts, asserted before the write, not a pattern match over every file that happens to share a
date.**

**(b) My placeholder gate reported 3 empty data rows. All three were FALSE POSITIVES OF THE GATE.** The
marker test correctly treats text inside code spans as inert, and I reused that same stripped text for the
*emptiness* test — so a cell containing only `` `f37c1275d051` `` or `` `laravel-` `` read as blank when it is
in fact **full**. Two hits were rows of a licence-hash table (`intel/trends.md:2270-2271`), one was a
**transposed** table whose first column holds row labels (`intel/trends.md:10946`) — ⚠️ **the exact
transposed-table false positive pass 54 §14 already recorded.** 🔧 **Stripping is correct for
MARKER adjudication and wrong for EMPTINESS. The corrected test carries its own controls (a code-span-only
cell must stay silent; an em-dash row must fire) and reports 0.** 📌 **Third consecutive pass in which
the defect was in the MEASURER — and the second in which a prescription pass 54 wrote down in prose was
re-broken anyway. The corpus was clean both times.**

**Insertions only; zero deletions.** `updated:` advanced **2026-12-14 → 2026-12-16** on the **eight** pass
files plus this pass's envelope, and 🔴 **explicitly NOT on the three sealed envelopes** (see (a)). Frontmatter present **28/29** (`README.md` is the one without, and never had one);
`region:` drawn from the closed five-value vocabulary with **0 violations** across all 28.
**Tables over the KB entire, with the auditor CORRECTED: 6,738 data rows, 995 separators, 0 empty data rows,
0 placeholders-as-data, 0 headers-as-data** — the gate's **3 positive controls FIRE and 3 negative controls
stay SILENT**, asserted **before** the corpus scan. `^## Opportunities by region$` matches **EXACTLY ONCE**, with **4/4** regional
blocks spliced **inside** it, each verified by walking **UP** to its region heading. Both append-only logs keep
their full history below the new block. **ZERO third-party code EXECUTED** — every clone used
`--filter=blob:none --no-checkout`, so no blob was fetched and nothing was built or run: **26th consecutive
pass, it is policy.** **ZERO outward actions: 0 issues, 0 PRs, 0 comments** — the ten unlicensed owners and the
one proprietary-licence owner all have someone to notify, which is a real action requiring a person's approval,
and **nobody is watching live, so it is declared and NOT taken.** **Noise series #213.**
