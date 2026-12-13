---
industry: retail
region: Global
updated: 2026-12-13
---

# 🗺️ Market Map — Retail & Consumer

> Key players, market structure and opportunities **placed by region**. Figures are sourced from trade
> press, consultancies and market-research firms; where sources disagree the range is given rather than a
> single invented number. Treat percentages from vendor blogs as directional.
>
> *This file previously held a placeholder player row plus "To research" in three of four regions.*

## 🔬 Source grade — added 2026-12-02 (pass 14). Read before quoting anything below.

This file mixes two kinds of claim with very different reliability. They are separated here so a reader does
not inherit a vendor blog's confidence when quoting a repository fact, or vice versa.

**Primary and reproducible — repository evidence.** Stars, forks, `pushed_at`, SPDX labels and **licence
bytes** resolve from this environment and were measured, not inferred. This pass read **50 licence files** via
`raw.githubusercontent.com`, recording **HTTP status + byte size + sha256** for each, and confirmed **one
licence genuinely absent** (`fiskaly/fiskaly-sdk-php`, 4 filenames x 3 branches = 12 x HTTP 404). Every
repository URL introduced by this pass — **62 of them** — was then resolved with `git ls-remote`, **0 dead**,
and the resolved set was cross-checked against the addresses actually present in the diff. The method rule, inherited from the fleet and applied
throughout: **the test is the HTTP code *and* the size, never the truth or falsity of the response body** —
a 200 carrying 0 bytes is not a 404, and a file that exists can still grant nothing.

**Secondary and contested — every regulatory date and every adoption percentage.** Almost all of it is vendor
blogs, ERP resellers, tax advisers and consultancies. Specifically:

- **All six primary regulator sources were unreachable (HTTP 000)** this pass: `bundesfinanzministerium.de`,
  `gesetze-im-internet.de/kassensichv`, `aade.gr/mydata`, `agenziaentrate.gov.it`, `zatca.gov.sa`, `bzst.de`.
  This is the **eighth consecutive pass** across the fleet in which no primary legal text could be read. No
  statutory date in this file has been verified against the statute.
- **Known conflicts, left as conflicts rather than averaged:** Germany's 2028 cash-register proposal
  (BT-Drucksache 21/8867) versus the in-force January 2026 amendment; Greece myDATA Phase 2 (1 October 2026
  versus a 2 November 2026 – 31 January 2027 window); Italy's PEM/PEL availability (2026 legal possibility
  versus a 2027 practical roadmap); whether ZATCA certifies individual POS products (sources directly
  contradict each other).
- **Frontline AI adoption figures still conflict by a factor of two** (BCG 74% versus UKG 33%), as recorded in
  `intel/trends.md`. North America remains the weakest-sourced region.

**Channel defects still active, recorded so the next pass does not rediscover them.** `curl -sI` on
`github.com` returns **403 for every repository, real or not** — never read that as a 404 (pass 12's method
note). `gh api repos/{owner}/{repo}` is **refused** for repositories not attached to the session, while
`search/repositories` returns the same fields for the same repositories and is allowed.

## Market size — treat as a range, not a number

| Measure | Figure | Source quality |
|---|---|---|
| Agentic commerce redirected retail spend by 2030 | **$3–5 trillion** globally | McKinsey, cited second-hand — the most-quoted figure in the sector |
| US retail spend via AI platforms, 2026 | **~$20.9B** (~1.5% of US e-commerce) | Trade press; scope differs from the next row |
| "America AI in retail" market, 2026 | **~$6.43B** | Mordor Intelligence — different scope, not comparable to the above |
| APAC AI-in-retail market | **$3.37B (2025) → ~$4.62B (2026)** | Fortune Business Insights |
| Retail execs expecting AI-driven personalisation within a year | **67%** | Deloitte 2026 outlook, cited second-hand |

⚠️ **Do not stack these.** The two US figures measure different things (spend flowing *through* agents vs.
spend *on* AI software) and earlier cycles of this KB blended such numbers into single growth claims.

### Added 2026-11-22 (pass 3) — retail media: the numbers differ by 8x, and that is a definition problem

Retail media is the fastest-growing profit pool in retail and the published
figures for it are irreconcilable until you notice that **two different things
are both called "retail media".**

| Source | 2026 figure | Trajectory | What is being counted |
|---|---|---|---|
| WARC | **$200.4B** | $223.4B in 2027 (+11.5%; **+9.8% excluding Amazon**) | **Ad spend** — money flowing through retail media |
| Grand View Research | $34.2B | $68.8B by 2033 (10.5% CAGR) | **Networks** — the platform/technology market |
| Persistence Market Research | $32.6B | $109.4B by 2033 (18.9% CAGR) | Networks (most aggressive) |
| Research and Markets | $26.23B | from $23.96B in 2025, 9.5% CAGR → ~$37.8B by 2030 | Networks |
| Mordor Intelligence | ~$25.5B | 6.35% CAGR through 2031 | Networks (most conservative) |
| Dataintelo | $2.8B (2025) | $14.6B by 2034, 20.1% CAGR; **measurement & attribution fastest at 22.6%** | **Data clean rooms** only |

**The spread between $25.5B and $200.4B is roughly 8x, and it is not a
disagreement about growth.** WARC counts advertiser spend; the others count the
networks and technology that carry it. Both are defensible; quoting one as the
other is not.

**Rule for this KB: never state a retail media number without saying which of
the two it is.** Cycle 8 was criticised in its own notes for carrying
`$215.31B LATAM` and `WhatsApp $18.2B` as settled fact with no source. The
figures above are all vendor or trade research with differing scopes and
undisclosed methods — directional, and attributed.

**The one firm, non-vendor-shaped conclusion:** even the most conservative
networks estimate ($25.5B) sits against **one** open-source repo matching
`retail media stars:>=50`, and that repo is a 2020 ML tutorial. The money and
the open-source floor are completely decoupled here.

## Global players

| Player | Type | Strength | Weakness |
|---|---|---|---|
| Google | Protocol + surface | **UCP** (announced NRF Jan 2026); Microsoft adopted it in Merchant Center | Competing with its own ads economics |
| OpenAI + Stripe | Protocol + surface | **ACP**; ChatGPT is the highest-intent agent surface | Checkout trust and merchant control still unsettled |
| Shopify | Platform | All-in on agentic shopping; ships official **MIT** UCP tooling | Merchant-side only; no demand surface of its own |
| Walmart | Retailer | Native in-ChatGPT app ("Sparky"); keeps checkout in its own environment | US-centric |
| Amazon | Retailer | Largest catalogue and logistics | **Closed** — blocked Meta's agent from its retail site; hostile to third-party agents |
| Alibaba / ByteDance / Tencent | Platform | Shipping autonomous buy/book/pay in production; **Alipay "AI Pay"** accepts agent payments | China-domestic; limited portability |
| Visa / Amex / Mastercard | Payments | All three US networks now support agentic commerce; Amex ships an **ACE** dev kit with purchase protection | Visa's protocol code is **not** open source (see `agents/top.md`) |
| NVIDIA | Infrastructure | The only Apache-2.0 reference implementation covering **both** ACP and UCP | Hardware-aligned incentives |

## Opportunities by region

### North America

- **Protocol integration is the live deal.** The surfaces exist (ChatGPT, Copilot, Google) and discovery
  partners are already named — Target, Sephora, Nordstrom, Lowe's, Best Buy, The Home Depot, Wayfair. A
  retailer not reachable via UCP/ACP is invisible to that demand.
- **Consumer adoption is ahead of retailer readiness:** a CI&T survey reports **74% of US consumers have
  already used an AI shopping agent**, against ~1.5% of e-commerce actually flowing through agents.
- **Sell the disintermediation defence.** Retail Dive identifies data ownership and loss of the customer
  relationship as the primary risk: when discovery moves into an AI conversation, attribution collapses and
  personalisation signals thin out. First-party data capture + own-agent strategy is the counter.
- **Regulatory picture is the weakest-sourced of any region.** The FTC and a proposed "AI AGENT Act" are
  cited by secondary sources, but we could not verify specific obligations or their status. **Check FTC and
  NIST primary sources before making any compliance claim to a US client.**

#### Product-data plane — added 2026-11-22

- **The gatekeeper here is Google Merchant Center, not a regulator.** GTIN rules are the practical entry
  requirement for AI shopping surfaces: a GTIN means UPC/EAN-JAN/ISBN-13/ITF-14; `mpn` is required only
  when a product has no manufacturer-assigned GTIN; private-label goods must set `identifier_exists: false`
  rather than leave the field blank; and **invented GTINs or restricted GS1 prefixes (02, 04, 2, 05, 98,
  99) reduce visibility.** Google's published benchmark is a **~20% click increase** for retailers adding
  correct GTINs (one vendor inflates it to 40%).
- **A hard migration already passed:** the Content API for Shopping sunset on **2026-08-18**. Any client
  still on it is broken now, not later — confirm against Google's Merchant API changelog before quoting
  remediation.
- **Google has published no mapping** from Merchant Center attributes to what actually surfaces in AI
  Overviews / AI Mode. Anyone selling "AI Mode optimisation" as a deterministic service is selling a guess.
- **UCP is a North American institution and the only live protocol** (pushed 2026-11-21 vs ACP's
  2026-07-18 and AP2's 2026-06-17). Google introduced it in early 2026 and took it to NRF.
- **Opportunity:** *catalogue readiness audits* — GTIN coverage, prefix validity, attribute completeness,
  feed/markup agreement — scoped as a fixed-price diagnostic. It needs no regulatory trigger, the data to
  measure it is already in the client's PIM, and it is the prerequisite for every agentic-commerce project
  this KB recommends.
- ⚠️ **Source quality:** this region's product-data evidence is almost entirely agency and vendor blogs
  interpreting Google documentation. The GTIN mechanics are consistent across sources; the traffic and
  conversion figures are not.


#### Added 2026-11-22 (pass 2) — the store plane in North America: the only region with no fiscal driver

**North America is the one region where the store plane's value is not compliance.** There is **no federal
B2B e-invoicing mandate**, and sources agree none is on the horizon: without a federal VAT or a single
national indirect-tax authority there is no mechanism to compel one. The voluntary substitute is the
**DBNAlliance** exchange network, UBL-based, formally established January 2024 out of the Federal
Reserve-supported **Business Payments Coalition**; the only hard obligation is federal procurement, where
OMB Memorandum M-15-19 effectively requires suppliers to invoice electronically. Market structure instead
of mandate: one estimate counts **250+ e-invoicing service providers, 15+ formats and 40+ subsets** — i.e.
fragmentation is the North American problem, and interoperability work is the North American sale.

**So in NA the binding constraint on the store plane is surveillance law, not tax law.**

- **Biometric privacy is the hard edge.** Illinois **BIPA** is consistently described as the strictest:
  a published retention policy and an informed written release *before* a biometric identifier is
  collected. Only **Illinois, Texas and Washington** have statutes dedicated to private-sector biometric
  data; **20+ states** have comprehensive privacy laws that class biometrics as "sensitive". There is
  **no comprehensive federal biometric statute** as of Q2 2026.
- **Dated items, correctly labelled.** Illinois **HB 5521** (introduced February 2026) would add rules
  specifically for **retail loss-prevention cameras** — it is a **bill, not law**. Erie County, New York
  passed a biometric transparency ordinance on 30 April.
- **Surveillance pricing is a parallel exposure.** California, the FTC and New York are investigating or
  legislating against individualised prices set from personal data — which constrains the personalisation
  side of the same in-store data.
- **The design rule that follows, and it is directly actionable.** Vendors are moving away from facial
  recognition because **gesture- and behaviour-based detection does not identify an individual shopper and
  therefore stays outside the scope of biometric privacy laws.** Any Globant shelf-, queue- or
  shrink-vision build in North America should be **non-identifying by construction** — no face embeddings,
  no re-identification across visits — and should say so in the proposal, because that single property is
  what removes BIPA exposure.

**Opportunity.** The two measured open-source voids — `retail loss prevention theft detection stars:>=20`
→ **0** and `footfall people counting retail stars:>=50` → **0** — sit exactly where NA retailers have
budget and legal anxiety. A privacy-by-construction store-vision product (MIT `supervision` over a
non-AGPL detector, no biometric identifiers) is defensible IP *and* a compliance story.

**Source quality, stated plainly: North America remains the weakest-sourced region in this KB, a second
cycle running.** Nearly every item above comes from vendor or consultancy blogs. One source reports an FTC
proposed order barring a retailer from using facial recognition for surveillance for five years but does
**not name the retailer** — recorded here as **unverified**. Cycle 8 flagged the same weakness about an
alleged federal "AI AGENT Act"; that claim remains unverified and should not be used with a client.
#### Added 2026-11-22 (pass 3) — retail media in North America: a duopoly on the increment

North America is the largest and most concentrated retail media market, and the
concentration is the commercial fact that should shape any engagement here.

- **US retail media ad spend: $69.33B in 2026**, up **17.9%** from $58.79B in
  2025 (EMARKETER).
- **Amazon Ads and Walmart Connect together take 89.5% of the *incremental*
  spend in 2026** (EMARKETER). Not of the market — of the growth.
- **Adoption, measured two ways:** a Coresight survey of 100 North American
  retail executives (fielded **2026-09-02 to 09-04**, ±8 points) finds AI moved
  "from the lab into the core of operations" while **governance has not kept
  pace**. Ramp card-spending data in the same report: **49% of US retailers had
  paid AI subscriptions in August 2026, against 11% two years earlier.**

**What follows for a North America engagement.** Competing with the duopoly's
network is not the opportunity; being the reason a *second-tier* retailer's
network is worth buying is. Two concrete openings:

1. **Agent-readiness of the long tail.** The duopoly will be reachable by
   AdCP-speaking buying agents early. A regional grocer or specialty chain will
   not, and `prebid/salesagent` (Apache-2.0, alive) is a working starting point
   for the sales-agent role — see `compose/patterns.md` Pattern 15.
2. **Governance as a deliverable, not a slide.** The Coresight finding is a
   *measured* gap between deployment and control, in the region with **no
   binding AI statute to anchor it.** That makes governance a consulting
   product here rather than a compliance obligation.

**⚠️ Informed gap — North America is again the weakest-sourced region.** This
pass searched for retail-media-specific regulation (FTC, state AI statutes, ad
transparency duties) and **found nothing citable**: the regional searches
returned adoption and spend data and essentially no regulation. Cycle 8
recorded the same weakness and flagged a proposed "AI AGENT Act" as traceable
only to secondary vendor sources. **That remains unverified and is not promoted
here.** Treat US retail media compliance as driven by state privacy law and
self-regulatory advertising codes until this KB can cite a primary source —
and note the contrast with EMEA, where the dates are statutory and dated.

#### Added 2026-11-23 — returns & recovery in North America: the only region where disposition is *not* legally constrained

**Adoption is already deep in exactly the function this plane needs.** A
Coresight survey of 100 North American retail executives (September 2026)
found AI in production across an average of **4.8 of seven core functions**,
with customer service at **83%** and **fraud and loss prevention at 77%** —
making loss prevention the second most-deployed AI function in North American
retail. KPMG frames shrink as now spanning organised retail crime, **returns
abuse**, payments fraud and logistics in one envelope.

**The buying trigger is a measured confidence gap, not a capability gap.** An
NRF / Happy Returns report puts roughly **9% of returns as fraudulent**, and
finds **85% of merchants already use AI or ML against returns fraud while only
45% believe those tools are effective on their own**. That 85/45 split is the
most sellable number in this plane: the budget is already spent, the incumbent
tools are already distrusted, and — per `repos/foundations.md` → Step 6 — the
open-source alternatives the market would reach for are **dead since 2022**
(`DGFraud`, `UGFraud`).

**Agentic commerce is opening a new fraud surface here first.** eMarketer,
citing Chargeback911, reports that payment providers' current tools are
inadequate for AI-enabled chargeback fraud, **particularly where autonomous
agents are involved**. This joins directly to the agentic-commerce plane this
KB opened on 2026-11-21: the same ACP/AP2 rails that let an agent buy also let
an agent dispute.

**Scale and policy context:** Shopify reports **~16% of all sales returned in
2025, ~$850B**. On "keep it" / returnless refunds, the most specific adoption
figure available is a goTRG survey of 21 major retailers at **59%** — but that
is from the **2023** holiday season, so treat it as the latest available
number, **not** a 2026 one. Forrester's 2026 outlook predicts the end of
generous e-commerce returns on the grounds that free keep-it programmes became
open to abuse.

**The structural asymmetry — and it mirrors the store plane exactly.** On
2026-11-22 (pass 2) this KB recorded that North America is the only region
with **no fiscalisation driver** for the till. The same holds for the reverse
flow: there is **no federal AI statute and no destruction/disposition mandate**,
so returns policy here is governed by contract and state consumer law rather
than by a dated obligation. The consequence for engagement design is concrete:

> In North America the disposition decision is a **pure economic optimisation**
> — is this unit worth the freight back? In EMEA the identical decision is a
> **legally evidenced judgment**. Same code, different objective function, and
> the EMEA version needs an audit trail the North American version does not.

**Opportunities — North America**

- **Returns-abuse scoring that a retailer can actually own.** The incumbent
  tools are distrusted by 55% of their own users and the open-source graph-fraud
  toolboxes are four years stale. Build on
  [SantanderAI/gen-fraud-graph](https://github.com/SantanderAI/gen-fraud-graph)
  (Apache-2.0, 296★, 2026-10-01) to generate and benchmark, because returns-fraud
  data cannot be pooled across retailers. See Pattern 20.
- **"Keep it" decisioning as an optimiser.** The decision is freight + grading
  cost vs recoverable value. This is the one market where it can be built
  without a compliance layer, which makes it the cheapest place to prove the
  model before porting it to EMEA.
- **Agent-dispute defence.** Price the new chargeback surface that agentic
  checkout creates, before the payment providers close it.

#### Added 2026-11-23 (pass 5) — the price plane in North America: **who gets the price**, and this region is now the strictest

> **This inverts a cycle-8 finding.** Cycle 8 recorded *"North America is the
> weakest-sourced region"* — FTC and a proposed federal act visible only in
> vendor secondary sources. For **price**, NA is the opposite: the only region
> with outright **bans already in force**, enacted at state level, with a private
> right of action in one state. Generalisations about a region's regulatory
> weight do not survive a change of plane.

**The legal object here is *who* gets the price.** North America regulates
**personalised / surveillance pricing** — price that varies by what you know
about the shopper. It does *not* generally restrict price that varies by market
conditions. Every date below is **search-derived, not fetch-verified** (see the
provenance gap in `repos/foundations.md`).

| Jurisdiction | Instrument | Status / date | Shape |
|---|---|---|---|
| Maryland | Protection From Predatory Pricing Act | Signed **2026-04-28** | Reported as the **first state ban**; commentators note broad industry exemptions that may limit its reach. |
| Connecticut | Surveillance-pricing ban | Signed **2026-06-04**, effective **2026-10-01** | In force now. |
| New Jersey | Grocery/retail-focused ban | Enacted 2026 | **First with a private right of action**, via the NJ Consumer Fraud Act. Raises exposure from regulator-only to plaintiff-driven. |
| New York | Algorithmic pricing **disclosure** | In force | Disclosure model: say when a price was personalised, rather than prohibit it. |
| New York | One Fair Price Act | Passed legislature **June 2026**; awaiting signature, **decision deadline 2026-12-31** | **38 days after this pass.** The nearest dated uncertainty in the region. |
| Federal (FTC) | Proposed enforcement policy on personalized pricing | **August 2026** | Narrower than the state laws; read as a framework for state regulators under existing consumer-protection law rather than a new federal duty. |

**Volume:** roughly **40 bills across 24+ states** introduced in 2026, with three
states enacting. **Contradiction flagged rather than resolved:** Colorado is
reported both as having a surveillance-pricing bill **vetoed 2026-06-03** and as
regulating via **HB 1210**. Sources disagree; treat Colorado as *unresolved*.

**What this means for a build.** The compliance artefact NA requires is the
*opposite shape* to EMEA's. EMEA asks you to **produce** a number (the 30-day
reference price). NA asks you to **prove an absence** — that price did not vary
by consumer attributes. A price-history ledger keyed by *variant × context*
answers EMEA and **cannot** answer NA, which needs the pricing *inputs* logged
per quote. Design for the harder one. Pattern 22 and Pattern 25 set this out.

**Opportunity, placed.** NA is where **segment-level pricing with a defensible
audit trail** is a product, not a slide: the lawful lever (match competitor price
drops, which trade press reports is how leading retailers actually use dynamic
pricing) separated by construction from the unlawful one (price by person). The
New Jersey private right of action is the commercial reason a retailer will pay
for the audit trail rather than the model.

#### Added 2026-11-23 (pass 6) — the fulfilment plane

**The regulatory surface here is municipal, not federal, and it has a buildable 2027 date.**

New York City's Department of Consumer and Worker Protection sets a minimum pay rate for app-based
delivery workers: **$22.13/hour as of April 2026**, inflation-adjusted annually, with tips excluded
from the minimum. Grocery delivery apps (Instacart among them) were brought in from **January 2026**
at $21.44/hour. The piece that matters for a build is the next one: **DCWP begins enforcing
deactivation protections in January 2027** — a platform may not deactivate a worker without just
cause or a bona fide economic reason.

That is an algorithmic-accountability requirement wearing labour-law clothes. A delivery platform
operating in NYC in 2027 must be able to produce, per deactivation, the reason, the evidence and the
decision path. Nothing in the open-source estate does this.

**The counter-evidence, and it is good evidence.** An NBER working paper on Seattle's equivalent
minimum-pay standard found base pay per task roughly doubled while tips fell and available tasks
fell, with **no net increase in monthly earnings**. NYC's own October 2026 report says earnings rose
by more than $2 billion *and* that apps responded by limiting worker access to platforms and cutting
unpaid waiting time. Both things are true: the rules move money and the platforms re-optimise around
them. A client proposal that quotes only the city's number is quoting half the literature.

**Adoption, from the better-sourced surveys:** a Coresight survey of 100 North American retail
executives at $500M+ companies (fielded September 2026) reports AI in core operations with governance
lagging deployment; Ramp spending data in the same report puts US retailers' paid AI subscriptions at
**49% in August 2026, up from 11% two years earlier**. EMARKETER projects AI platforms will account
for **1.5% of US retail e-commerce sales in 2026** — small, and the first time this KB has a figure
for it at all.

**Opportunity:** *auditable dispatch and deactivation*. Build the decision log that the January 2027
NYC rule will require — every assignment, pay calculation and deactivation emitted as a typed,
replayable event. It is the same ledger shape as pass 5's price-event ledger, applied to labour
rather than price, and the same rule applies: the obligation is on the *explanation*, so the
explanation has to be a first-class record, not a log line.

**Honest gap:** no federal US rule, and no state-level survey, was verified in this pass. The NYC and
Seattle findings are solid and primary-adjacent; anything claiming a nationwide US delivery-labour
regime is not supported by what was measured here.

#### Added 2026-11-26 (pass 7) — the merchandise planning, buying & trade-funds plane

**Adoption is real and governance is not.** Coresight's August 2026 survey of 100 North American retail
executives at companies above $500M revenue found **49% holding paid AI subscriptions, up from 11% two
years earlier** — and its headline finding is that governance is failing to keep pace with what has
already been deployed. BRG's retail spotlight adds the shape of that gap: generative AI implementation is
running ahead of predictive and agentic, retailers report confidence in AI policies despite coverage
gaps, and agentic AI remains early. Consumer-side pull is steep: **AI traffic to US retail sites rose
1,324% between October 2024 and May 2026**. On the operations side Prologis reported in early 2026 that
nearly all of the top 30 North American retailers are deploying automation.

**Why this plane matters most here.** North America is where vendor-funded trade spend is largest and
most contested — grocery and CPG deduction disputes are settled in real money — and there is **no open
settlement engine anywhere** (see `intel/trends.md` §2: the entire category totals zero stars). A
retailer running trade funds on spreadsheets against a commercial TPM it cannot audit is the standard
situation, not the exception.

**Regulation — informed gap.** Searched this pass; no federal AI statute shaping retail AI in 2026 was
identified. The practical consequence is that in North America the buying-office control story is
**contractual and audit-driven, not statutory**: the thing that sells is a defensible record of how a buy
or an allowance was decided, because no regulator defines it for you. That is a weaker forcing function
than EMEA's, and a weaker reason for a client to act — price the engagement on the deduction recovery,
not on compliance.

**Named players:** Amazon Ads and Walmart Connect captured **89.5% of incremental retail-media spending in
2026**, which concentrates the vendor-funds counterparty side of this plane into very few hands.
Commercial planning incumbents to displace or integrate with: Oracle Retail Merchandise Financial
Planning, Blue Yonder, RELEX, Anaplan, Aptos.


#### Added 2026-11-28 (pass 8) — fresh & perishable: the deadline moved out 2.5 years

**The regulatory clock went backwards here, and it is the single most important planning fact in this
plane for North America.** FSMA 204 — the FDA Food Traceability Rule (21 CFR Part 1, Subpart S) — required
firms handling foods on the **Food Traceability List** to record **Key Data Elements (KDEs)** at each
**Critical Tracking Event (CTE)** and produce them to the FDA within **24 hours**. Original compliance date
**2026-01-20**. It is now **2028-07-20**, and a **November 2025 Appropriations Act directed the FDA not to
enforce** the rule before that date. Routine traceability inspections will not begin before then. The
requirements themselves were not amended — only the date.

**What that means commercially, and it cuts both ways.** The compliance-driven sale is gone for two years:
nobody is buying a traceability programme in 2027 against a 2028 date they have already watched slip twice.
But the KDE/CTE data model is unchanged and now has a **two-year build window with no deadline pressure** —
which is the right condition for doing it properly rather than for an audit. Sell it as **recall speed and
shrink**, not compliance. A grocer that can answer "which lots, which stores, which pallets" in minutes
limits a recall to a lot instead of a category, and that is a margin argument available today.

**Adoption, dated:** a Coresight Research survey of **100 North American retail executives (September
2026)** found AI moved from pilot into core operations while **governance has not kept pace**; US paid AI
subscriptions reached **49% in August 2026, up from 11% two years earlier** (Ramp card-spend data). On
retail media, **Amazon Ads and Walmart Connect together take 89.5% of incremental 2026 spend**
(EMARKETER) — relevant here because fresh is the category retail media has least penetrated.

**Opportunity, specific:** the **recall-readiness build** — `gs1/gs1-syntax-engine` (Apache-2.0) to read
lot and date off the pack, `openepcis/openepcis-core` (Apache-2.0) as the CTE event store, KDEs modelled
explicitly. Fully permissive, client-owned, no vendor. See `compose/patterns.md` Pattern 34.

**Gap, stated as a gap:** **no open-source FSMA 204 implementation exists** — no repo found that models the
Food Traceability List, CTEs and KDEs as first-class concepts. `ift-gftc/opentraceability` (MIT, 8★) is the
closest and admits partial protocol coverage in its own README. The code followed the deadline out to 2028.

#### Added 2026-11-29 (pass 9) — the search, discovery & relevance plane

**Adoption, with sources marked.** Adobe Analytics reports AI-referred traffic to US retail sites up
**127% year over year for 1–22 November 2026**, after **+393% in Q1 2026** (March alone +269%), converting
**~42% better** than other traffic (March 2026) and adding to cart **+28%** (July 2026, peak +52% in
April); the panel is described as over one trillion visits to US retail sites. A Coresight survey of 100
North American retail executives (2–4 September 2026) finds AI moved into core operations while governance
lags. Ramp spending data cited alongside it puts **49% of US retailers on paid AI subscriptions in August
2026, up from 11% two years earlier**. All vendor/consultancy sourced — directional.

⚠️ **Counter-evidence, recorded deliberately:** a German university study cited second-hand in this pass
puts ChatGPT's share of retail traffic **under 0.2%**. A small base growing fast is consistent with both;
quoting +393% without the base is misleading. See `intel/trends.md` item 9.

**Regulation — this is the empty region on this plane [informed gap].** Searched specifically for US
federal and state ranking-disclosure rules. The only anchor found is a **2002 FTC closing letter**
recommending that paid rankings be clearly distinguished from unpaid results. **No 2026 federal rulemaking
and no state ranking-disclosure statute surfaced.** Affiliate-industry blogs claim revised FTC disclosure
rules landing in 2026 (including a reported 3–2 Commission vote); none could be corroborated against
FTC.gov or the Federal Register, so **they are not recorded here as fact**.

**What follows commercially.** North America is the one region where the search-ranking build **cannot** be
sold as compliance. Sell it as (a) conversion on the highest-intent surface, and (b) governance and
litigation-risk reduction — the Coresight finding that governance trails deployment is the opening, not the
AI Act. The retail-media adjacency is the sharpest hook: Amazon Ads and Walmart Connect take **89.5% of
incremental retail media spend in 2026**, so any retailer monetising its own result pages needs the
paid-placement labelling and audit trail of Pattern 38 for FTC deception exposure, not for a statute.

**Opportunity, placed:** Pattern 42 (week-one search diagnostic) as a paid discovery, then Pattern 40
Route A or B. Pattern 41 (agent-searchable catalogue) is strongest here, because this is where the AI
traffic is actually landing.


#### Pass 10 — the packaging EPR fee & material-reporting plane (measured 2026-11-29)

- ⏰ **This region's 2026 deadline has already passed, and the next one is a program date, not a statute.**
  The annual producer report fell due **31 May 2026** in Oregon, Colorado, California and Maryland, covering
  **calendar-2025** supply data; California's producer registration closed **1 June 2026**. The next
  California milestones are **full producer membership from ~1 January 2027** and a **first payment into the
  California fund around 1 March 2027**. Sources disagree on both: one calendar gives 1 March 2027 for the
  first payment, another gives January 2027 for fee start, and at least one names an **October 2026 PRO
  program-plan submission** to CalRecycle against another's **1 August 2026** source-reduction plan. **Check
  CalRecycle's SB 54 regulations and the Circular Action Alliance (CAA) schedule directly**, and note the
  distinction the secondary sources blur: *CAA program dates are a PRO's operating schedule, not statutory
  deadlines*. Seven US states now have packaging EPR laws.
- 🔴 **There is no open-source producer-side EPR reporting tool for any US state.** Searched
  `extended producer responsibility`, `EPR packaging`, `SB 54`, `eco-modulation`: the only purpose-built
  open code in the plane anywhere is European or Indian (see EMEA and APAC). This is the **same shape as
  pass 8's FSMA 204 finding** — the US requirement exists, the reporting burden is real and annual, and the
  code is entirely private.
- 🟢 **The reusable asset for a NA engagement is foreign and permissively licensed.** The UK's statutory fee
  engine (`DEFRA/epr-calculator-api`, **336,915 lines of C#**, Open Government Licence v3) is a working
  reference model for exactly the calculation a US PRO performs: tonnage by material, by producer, with
  modulation. OGL v3 permits commercial adaptation with attribution. **The law differs; the data model and
  the fee arithmetic do not.** Do not sell it as a compliance product — sell it as the schema and
  calculation skeleton that removes the blank-page phase.
- **Opportunity, placed:** Pattern 43 (fee-and-tonnage engine) sized against the **May 31** annual cycle, so
  the build lands in Q1 2027 ahead of the next reporting year, plus Pattern 45 for a client filing in more
  than one state. Sell **reporting-data assembly**, not fee optimisation: the fee is set by the PRO.

#### Added 2026-11-30 (pass 11) — the labour obligation plane: NA is the only region with ordinance-level scheduling law, and the open code is on the workers' side

**The regulatory position.** North America is the only region measured this pass where scheduling itself is
regulated at ordinance level with per-incident money attached. Oregon is the only **statewide** predictive
scheduling law; New York State has none while **New York City does**. Covered cities include NYC, Chicago,
Evanston, Philadelphia, Seattle, San Francisco, Berkeley, Emeryville, and Los Angeles city and county.
Most require **14 days' notice**; **NYC's retail rule is the outlier at 72 hours**. Coverage thresholds
vary sharply — Los Angeles covers retail employers with **300+ employees worldwide**, Emeryville retailers
with **56+ globally** — so a chain can be in scope in one city and out in the next.

**The enforcement that is independently corroborated** (quote these, not the larger figures circulating in
vendor guides and repository prose): NYC fast-food and retail employers settling Fair Workweek claims for
**nearly $2 million**, with missing written consent among the violations; NYC DCWP recovering **over
$8.5 million** in worker restitution since **2026-01-01**; and a Dunkin'/Taco Bell franchisee settlement of
**over $1.5 million covering roughly 760 workers**. The exposure shape is restitution across every affected
shift, which makes it a **records** problem rather than a fine-schedule problem.

**🔴 The opportunity, and it is defined by an inversion.** The only machine-readable encoding of these
ordinances that exists anywhere is **worker-side**: `lobojoel2003/Shiftowed` ships ten jurisdiction rule
files under **MIT** (~93 KB), and `ebeirne/worker-consent-kit` encodes NYC's extra-pay rules plus a
bilingual consent-reply reader, also MIT. **There is no employer-side compliance engine at any licence, at
any star count.** Every artefact in this plane was built to be used *against* a retailer.

For a NA engagement that means:

- **The sale is evidentiary capability, not compliance** — see Pattern 50. Per schedule change: prior
  version, new version, notice interval, premium computed, consent artefact and its classification.
- **Consent classification is the technical core.** A worker replies the way people text — "ok but only
  till 9", "sí, ya voy 👍", "who is this?" — and whoever reads that reply decides whether it counted.
  The correct metric is **wrong yes = 0**, accepting lower first-reply recall, because a wrong yes
  manufactures the evidence of a violation.
- **Bilingual EN/ES is a correctness requirement**, not a feature, in US retail and fast food.
- **Read the ordinance, not the guide.** Secondary sources already conflict (Chicago's notice window is
  given as 10 days by one vendor guide and 14 by another and by the rule files). Thresholds and premiums
  must be re-derived from the municipal code before they reach a client.

**Adjacent NA market context measured the same pass:** a Coresight survey of 100 North American retail
executives (fielded September 2026) found AI moved into core operations while governance lagged, with
roughly half of US retailers paying for AI subscriptions by August 2026; eMarketer puts AI platforms at
**1.5% of US retail e-commerce sales in 2026 ($20.9bn)**; Amazon Ads and Walmart Connect captured **89.5%
of incremental retail-media spending in 2026**. Treat consultancy and vendor percentages as directional.
#### Added 2026-12-01 (pass 12) — the storefront accessibility plane: no standard, and the largest litigation volume on earth

**The structural fact: North America has no codified web accessibility standard for private retail, and
the most accessibility litigation of any region.** ADA Title III contains no WCAG version. Enforcement is
private lawsuits, and the DOJ rule that *does* name WCAG 2.1 AA (the Title II rule) covers **state and
local government**, not retailers. So a US client cannot ask "what must we conform to"; they can only ask
"what will a plaintiff's expert measure".

**Volume, from the trackers** *(law-firm and vendor trackers, not court statistics — consistent in
direction, not in method)*:

| Measure | Value | Source |
|---|---|---|
| Federal website-accessibility suits, 2025 | **3,117** (+27% on 2,452 in 2024) | Seyfarth Shaw |
| Website share of all federal Title III filings | **28% (2024) → 36% (2025)** | Seyfarth Shaw |
| All Title III filings, H1 2026 | **5,006** (+9% YoY) | Seyfarth Shaw |
| Projected website/app suits, full-year 2026 | **~6,176** (+~20%) | UsableNet |
| Share filed against **e-commerce** | **79%** (2026 mid-year); 70% in 2025 year-end | UsableNet |
| Defendants with **under $25M** revenue | **64%** | UsableNet |
| California Title III cases, H1 2026 | **2,426** | Seyfarth Shaw |
| New York federal Title III, H1 2026 | **485** | Seyfarth Shaw |

**🔴 The finding that sells the engagement: 496 suits in H1 2026 — 24.25% of all of them — were filed
against sites that already had an accessibility overlay or widget installed** (EcomBack). Nearly a quarter
of US accessibility litigation now lands on companies that **bought the fix**. And `accessibility overlay`
returns **600 repositories**, with `accessibility remediation` (345) dominated by the same vendors.

**What this means for positioning in North America.**

- **The buyer is not a compliance officer, it is General Counsel or the CFO**, and the trigger is a demand
  letter. Deals here are reactive and fast.
- **The mid-market is the volume** — 64% of defendants are under $25M revenue. That is below Globant's
  usual engagement size, so the play is a **productised remediation offer**, not a bespoke programme:
  Pattern 55 plus the Pattern 52 pipeline, delivered repeatably.
- **An overlay in place is a qualifying signal, not a disqualifying one.** It means the client has already
  bought once, is still exposed, and is measurably *more* likely than average to be sued.
- **Never promise compliance.** With no codified standard there is no safe harbour. Promise conformance to
  **WCAG 2.2 AA** at a named date plus a maintenance programme that prevents regression.

**Adoption context, same region.** US retailers with paid AI subscriptions reached **49% in August 2026, up
from 11% two years earlier** (Coresight, survey of 100 NA retail executives), and Deloitte reports **68%**
expecting agentic AI adoption within 12–24 months. Retail media remains a duopoly on the increment —
Amazon Ads and Walmart Connect together take **89.5%** of incremental spend in 2026. **The relevance to
this plane: AI budget exists and is growing, but nothing in the accessibility plane is being bought with
it — the spend is on agents and media, while the liability sits in the markup.** That mismatch is the
opening.

**Honest statement of this region's limits.** There is no authoritative public dataset of US
accessibility litigation; every number above comes from a law firm or an accessibility vendor with a
commercial interest. Seyfarth has not published a separate website-only figure for full-year 2026. Treat
the trend as solid and any single number as approximate, and say so to the client rather than over-claiming.


#### Added 2026-12-01 (pass 13) — the age-restricted sales plane: 29 live statutes, no published format, and therefore a vendor market

**⚠️ Source grade for this entire block: SECONDARY.** Every primary source was unreachable from this
environment — `eld`-style HTTP 000 from the proxy for `eur-lex.europa.eu`, `esafety.gov.au`,
`planalto.gov.br` and the Commission's `digital-strategy` pages (which also fails DNS resolution). Dates
and counts below come from compliance vendors and legal trackers and **several of them disagree with each
other**. Where they disagree, the disagreement is printed rather than resolved. Repository facts in this
plane are first-hand (`raw.githubusercontent.com` and `search/repositories` both resolve).

**The regulatory position.** There is **no federal age-verification law**; Congress has not passed one.
Instead:

- **29 states report at least one age-verification law currently in force**, and **43 states have some
  form of measure on record** (Reclaim The Net tracker, update of **2026-09-28**).
- ⚠️ **Contradicted:** a separate count puts adult-content age-verification at **27 states** as of
  **2026-08-13** (recordinglaw.com). The two counts are not reconciled here and may be measuring
  different scopes. **Do not quote a single number to a client without re-checking.**
- **Texas App Store Accountability Act — effective 2026-01-01.** Duty lands on the **app store**.
- **Louisiana platform-level law — effective 2026-07-01.**
- **California AB 1043 (Digital Age Assurance Act).** ⚠️ Low confidence: a May-2026 amendment reducing
  the burden on distributors of open-source operating systems is reported as passed in July 2026. Source
  is an encyclopaedia entry; **verify against the legislative record before relying on it.**
- Adjacent AI statutes that touch the same consent machinery: **California SB 243** (companion chatbots,
  signed 2025-10-13, effective **2026-01-01**), **Colorado's AI Act** (effective **2026-02-01**),
  **Oregon SB 1546** (chatbot age verification).

**Retail exposure is direct and it is concentrated.** The most exposed categories are **alcohol, vape and
cannabis** retail, where the age gate is the condition of the sale rather than a content control. One
vendor analysis has age verification spreading from adult content into mainstream e-commerce checkout on
the back of the Louisiana, Texas and California statutes — plausible, directionally consistent with the
statute design, and **not independently confirmed**.

**The structural fact that decides the engagement shape.** North America publishes **statutes and
liability**, and **no technical artefact** — no file format, no reference implementation, no conformance
profile. The measured consequence is exactly what this fleet has now seen five times: **where the
regulator publishes no implementable artefact, there is no open-source supply and the market is a vendor
market.** Searched 2026-12-01: no US-specific age-assurance implementation was located at all. What the
vendors (Yoti, Veriff, Ondato, AgeWallet, k-ID, Incode, Persona) actually sell into this region is
**indemnity** — a defensible position in 29 inconsistent statutes — and open source cannot sell that.

**But this region has one cheap compliant path that EMEA's design does not give it.** The app-store
statutes deliberately put the duty where the age signal already lives: the operating system. **Google Play
Age Signals** and **Apple Declared Age Range** are now wrapped by **seven permissive repositories** across
Flutter, Capacitor, Cordova, React Native, Unity and .NET (six MIT; the Capacitor one is **MPL-2.0**). For
an app-based North American retailer this is the lowest-cost lawful route and it requires no identity
stack, no credential verification and no biometrics. **It is also the only layer in this plane with real
distribution** — `zigapovhe/age_range_signals` has 17★ and 13 forks, which in this plane is a lot.

**Honest statement of this region's limits.** The state counts conflict (29 vs 27). The AB 1043 amendment
history is single-sourced to an encyclopaedia. The claim that checkout age-gating is spreading beyond
adult content comes from a vendor with a commercial interest in that being true. Nothing was located on
**Canadian** federal or provincial age-verification duties for retail beyond Quebec Law 25's minors
provisions (for which an MIT Laravel package exists). **A US engagement needs counsel per state; this KB
is not a substitute for a 29-state survey.**

#### Added 2026-12-02 (pass 14) — the fiscal till plane: the region with no obligation, and why that is the pitch

**The structural fact.** The United States has **no fiscal-receipt regime at all.** There is no certified
cash-register device, no mandated signature, no transaction reporting to a tax authority. A till receipt is a
commercial document. Sales tax is assessed at state and local level and settled on a periodic return, not at
the moment of sale.

**Supply follows exactly, and the measurement is unambiguous.** Searched 2026-12-02:

| Artefact | Repo | Licence (bytes) | Traction | Push |
|---|---|---|---|---|
| Sales-tax calculation API, self-hostable | [ejosterberg/open-sales-tax](https://github.com/ejosterberg/open-sales-tax) | **Apache-2.0** (11342 B, `d56671af90e0`) | 16★ | 2026-11-23 |
| Nexus checker as MCP server | [Blustripes/books-tax-mcp](https://github.com/Blustripes/books-tax-mcp) | **MIT** (1082 B, `c104fd8c1dd9`) | 1★ | 2026-11-27 |
| Community rate database | [Caderial15/OpenTaxRatesUS](https://github.com/Caderial15/OpenTaxRatesUS) | GPL-3.0 | 1★ | 2025-03-28 |
| Rates + nexus thresholds + SaaS taxability dataset | [cboxdk/us-tax-dataset](https://github.com/cboxdk/us-tax-dataset) | `NOASSERTION` | 3★ | 2026-09-21 |

The largest open artefact on the entire American fiscal plane has **16 stars**. The market is held by
**Avalara, TaxJar and TaxCloud**, and the open repos are mostly connectors *into* those APIs
([solidusio-contrib/solidus_tax_cloud](https://github.com/solidusio-contrib/solidus_tax_cloud) BSD-3-Clause,
[onepica/avatax](https://github.com/onepica/avatax) 29★ dead since 2020).

**The opportunity, stated as a refusal first.** Do not sell fiscalisation into North America — there is no
obligation to discharge, and a proposal that implies one will not survive a CFO conversation. Sell the
question the region actually poses:

1. **Nexus determination.** Post-*Wayfair* economic-nexus thresholds vary by state and change; knowing *where
   you have newly become liable* is the genuine recurring problem, and the only agent addressing it openly has
   one star. An MCP-exposed nexus service over a maintained threshold dataset is a small, high-value build.
2. **Rate and taxability accuracy as an audit artefact.** The commercial APIs answer the rate question; almost
   nobody retains defensible evidence of *why* a given rate was applied to a given SKU on a given date.
   That evidence pack is the deliverable, and it is the same shape as the EU evidence files this KB has
   recommended on four other planes.
3. **Be the integrator, not the replacement.** Expect to wrap Avalara/TaxJar rather than displace them. The
   margin is in SKU-level taxability mapping and exemption-certificate handling, which no API does for you.

**Adoption context (secondary, vendor and consultancy sources).** A Coresight survey of 100 North American
retail executives at $500m+ revenue reports **49% of US retailers holding paid AI subscriptions in August
2026, up from 11% two years earlier**, with governance lagging deployment. Retail media is highly
concentrated: EMARKETER reports **Amazon Ads and Walmart Connect capturing 89.5% of incremental spend in
2026**. No North American AI rule specific to retail was located this pass.

**⚠️ Region gap, declared rather than implied.** No Canadian or Mexican fiscal-till obligation was examined
on this plane. **Mexico is in fact a credential jurisdiction (CFDI/SAT)** and belongs with the LATAM analysis
below, not with the US — the KB already covers its libraries in Pattern 10. Canada was not searched.

#### Added 2026-12-02 (pass 15) — the landed-cost plane: the region that withdrew the channel, not just the exemption

**What changed, and it is more than a rate.** The US$800 de minimis exemption is **suspended rather than
repealed**: suspended for China and Hong Kong in May 2025, extended to all countries from **29 August 2025**,
codified by a CBP interim final rule on **24 June 2026**, with **statutory repeal reported for 1 July 2027**.
A court ruling reportedly left the suspension standing in August 2026. *All of this is secondary — `cbp.gov`
returned **HTTP 000** this pass.*

**⚠️ The finding that matters for anyone with an integration: the filing channel was turned off.** CBP
reportedly instructed ACE to **reject all Entry Type 86 electronic cargo-release transactions from 29 August
2025**, and a new mail informal-entry process took effect **24 July 2026**. Entry for former Type 86 shipments
now goes through formal or appropriate informal entry, limited to **parties with the right to make entry under
19 CFR** — the owner, the purchaser, or a customs broker they appoint.

This is a different class of risk from a rate change, and this KB is recording it as a distinct gate species:
**channel withdrawal**. A compliance gap can be closed by work; a withdrawn endpoint cannot be reopened by any
amount of licensing, certification or enrolment. **Any client with a low-value US import flow built on Type 86
has a dead integration, not a non-compliant one.** Ask what the fallback entry path is before quoting a fix.

**Where the open-source supply is, and it is almost nothing.** The only US-relevant artefacts found are
[santex85/tariff-duty-mcp](https://github.com/santex85/tariff-duty-mcp) (**MIT**, 1076 B `65d5401b5fc5`, 14
files, an **API client** — no data in tree) and
[AccioWork/import-duty-calculator](https://github.com/AccioWork/import-duty-calculator) (**MIT**, 1062 B
`4aa1e82cf84a`) which contains **3 files and zero code files** — a description of a calculator, not a
calculator. The most methodologically serious artefact on the whole plane,
[Mickeyzer/tariffsense](https://github.com/Mickeyzer/tariffsense), is evaluated against **real US Customs
rulings** and publishes its results — and has **no licence at all**, so it cannot be shipped.

**What to sell in this region.**

1. **Rate-stack evidence, not rate lookup.** The US rate stack now layers MFN with Section 232, 301 and related
   actions. The commercial APIs answer "what is the rate"; almost nobody retains defensible evidence of *why a
   given rate applied to a given SKU on a given date*. That evidence pack is the deliverable — and it is the
   same artefact this KB has recommended on five other planes.
2. **The per-entry fee dominates below ~US$200.** Secondary analyses are consistent that the **fixed cost of
   customs processing exceeds the duty itself** for small parcels, so consolidation and entry strategy move more
   margin than classification accuracy does. Model per-entry cost, not just duty rate.
3. **Classification as a defensible decision record.** Since the determination stays with the importer, the
   sellable artefact is a reproducible classification *with its reasoning retained* —
   [wharfe/tariff-engine](https://github.com/wharfe/tariff-engine)'s architecture (rules compiled from HS legal
   notes at build time, deterministic at runtime) is the right shape, and its missing `LICENSE` file is the only
   thing stopping it being the starting point.
4. **Do not scope filing.** Entry is reserved to parties with the right to make entry. Partner with a licensed
   broker and put it in the SOW.

**Adoption context (vendor and consultancy sources).** Adobe reports **AI traffic to US retail sites up 1,324%**
between October 2024 and May 2026, while eMarketer projects AI platforms at **1.5% of US retail e-commerce sales
in 2026 (US$20.9bn)**. A Coresight survey of 100 North American retail executives at US$500m+ revenue
(fielded 2–4 September 2026, ±8 points) finds AI moved into core operations with governance lagging.
**No North American AI rule specific to retail was located this pass** — the fourth consecutive pass in which
this region is the weakest-sourced on regulation.

**⚠️ Region gap, declared.** **Canada was not searched on this plane** and its de minimis position is not
recorded here. Mexico belongs with the LATAM analysis below.

#### Added 2026-12-02 (pass 16) — the stored-value plane: the only region where the state is a competing creditor

**The structural fact that makes this region unique on this plane.** Everywhere else, unredeemed gift-card
value eventually becomes the retailer's revenue. In the United States it may become **the state's property**.
Unclaimed-property (escheat) law makes a state a **creditor of the balance**, which means a legislative
amendment in one state directly changes the **revenue** a retailer may recognise — because balances a state
can claim are excluded from the breakage estimate and held as a liability until remitted.

**The live 2026 development, and the sources genuinely contradict each other.** Arizona amended its Unclaimed
Property Act to **remove the statutory exclusions for gift certificates, electronic gift cards and
stored-value cards**. What that means is disputed in the secondary record:

| Question | Reading A | Reading B |
|---|---|---|
| Bill number | **SB 1336** (law-firm advisory and a compliance tracker) | **SB 1366** (a second tracker) |
| Effect | Creates **compliance uncertainty but no new escheat requirement** | Makes gift cards **subject to escheat** |
| Effective date | Signed **22 June 2026**; does **not** affect fall 2026 reporting | **12 September 2026** |
| Status | Arizona DOR ruling **UPR 26-001** (31 July 2026) calls the change a **"drafting anomaly"** | Not mentioned |

**This KB is not resolving that dispute and no client should be advised from it.** The ruling UPR 26-001
appears in **one** secondary source and was **not** read from the Arizona DOR. The directional point stands
and is what matters commercially: **the exclusion list is not stable**, so any system that encodes "gift cards
are exempt here" as a constant is already wrong somewhere. Typical dormancy periods are **three to five
years**, and state exemptions vary — some partial rather than total.

**The fraud layer, which is where this region's enforcement energy actually is.** Card draining — stealing
cards from a shelf, recording the activation data, and emptying the balance after a customer loads it — drove
a June 2026 multi-retailer investigation in Texas involving tampered cards on shelves. **Maryland's Gift Card
Scams Prevention Act of 2024** is described as the first US state law aimed at card draining; one account notes
that before it, cashiers had no legal cover for refusing a suspicious high-denomination gift-card sale. The
controls named in the trade press are velocity and throttling controls on balance checks, tamper-evident
packaging and behind-counter storage for high denominations — **i.e. ledger and process work, not a product.**

**Open-source supply for the US duty, measured.** The only artefact that implements any of it is
[RonKat2008/escheat-agent](https://github.com/RonKat2008/escheat-agent) — a real **NAUPA II fixed-width writer
and validator** with a human-approval filing agent covering **CA, DE and TX**, 1656 files, last commit
2026-11-09 — and it has **no licence file anywhere in the tree**, so it cannot be shipped. Its own README says
some spec positions were **inferred** and that PROPADD, securities and tangible records are not generated.
The alternative artefacts are free state-provided NAUPA tooling (not stated to be open source) and commercial
filers. For velocity-based draining detection,
[jube-home/aml-fraud-transaction-monitoring](https://github.com/jube-home/aml-fraud-transaction-monitoring) is
the capable engine but is **AGPL-3.0** (34522 B · `20b067f86de3`) — network copyleft.

**What to sell in this region.**

1. **The jurisdictional rule table, with dates, as the asset.** Per state: does it claim gift-card balances,
   what is the dormancy period, what is the effective date of that answer, and what is the source. Arizona is
   the proof that `as_of` is not optional. Nobody sells this; every multi-state retailer needs it.
2. **The breakage/escheat reconciliation** (Pattern 69). Finance computes breakage, legal computes escheat,
   and the two are computed from the same balance with opposite signs. Reconciling them once, with evidence,
   is a defensible deliverable.
3. **Draining detection on the ledger**, not as a bought product — balance-check velocity, cross-store
   activation patterns, and time-between-activation-and-drain. Build it beside the ledger to avoid AGPL.
4. **Do not scope the filing itself** until the licence question is answered. The only open implementation is
   unlicensed; say so in the SOW rather than at delivery.

**Adoption context (vendor and consultancy sources, directional only).** A Coresight survey of 100 North
American retail executives at US$500m+ revenue (fielded 2–4 September 2026, ±8 points) finds AI moved into
core operations with governance lagging. eMarketer projects AI platforms at **1.5% of US retail e-commerce
sales in 2026 (US$20.9bn)**; Amazon Ads and Walmart Connect are reported to capture **89.5%** of incremental
retail-media spending. **No US or Canadian federal AI rule specific to retail was located this pass — the
fifth consecutive pass in which this region is the weakest-sourced on regulation.**

**⚠️ Gaps declared, not papered over.** The **federal CARD Act** position on gift-card expiry (commonly cited
as a five-year minimum) **could not be confirmed this pass** — searches returned consumer-guide content, not
the statute, and it is therefore **not asserted here**. **Canada was not searched on this plane.** US **money
transmitter** licensing for open-loop/multi-merchant stored value was **not** researched and is a known
further gate. Mexico is treated under LATAM below.


#### Added 2026-12-02 (pass 17) — the legal-metrology plane: one country, two gates, fifty inspectorates

**The gate here is two gates, and clients routinely believe it is one.** Corroborated across independent secondary sources: **NTEP** (National Type Evaluation Program, run by NCWM) issues a **Certificate of Conformance** against **NIST Handbook 44** and **NCWM Publication 14** — and that certifies a **model's design**, not a unit. The individual instrument must then be tested in place and **sealed by a state weights-and-measures inspector** before it may lawfully determine what a customer pays. "We bought NTEP scales" is half of compliance.

**What makes the region distinctive is the second gate's fragmentation.** Type approval is national; verification, sealing and re-inspection are **state** functions, with their own schedules, fees and tolerances. This is the same structural pattern the labour-obligation plane (pass 11) found in NA ordinance-level scheduling law and the age-restricted plane (pass 13) found in 29 state statutes: **the US gives you one federal technical standard and fifty enforcement regimes.** For a chain operating across state lines, the compliance artefact is not the certificate — it is the **estate record**: which unit, at which store, sealed on which date, due when.

**The 2026 change worth tracking, and it is unverified.** The 2026 edition of Handbook 44 reportedly requires a **software-based device to permanently display its Certificate of Conformance number**. If accurate, that is the US analogue of WELMEC's software-identification rule and it binds an approval to an identified build. `nvlpubs.nist.gov`, `cdn.ncwm.com` and `nist.gov` all returned **HTTP 000** this pass, so **this is secondary and must be read in the Handbook before it reaches a client**.

**The region's genuinely open question: autonomous stores.** NA leads the world in cashierless retail, and the architecture frequently **infers** quantity from shelf load cells, smart carts and cameras. Pattern 70's line — inference beside the signal path, never inside it — is crossed by construction when a model's estimate determines the charge. Searched specifically for whether any US jurisdiction treats weight-inferred checkout as a weighing instrument requiring approval: **nothing found, either way.** Research notes that weight sensors alone cannot distinguish items of similar weight, which is why production systems fuse weight with cameras and RFID — and that fusion is precisely what makes the legal characterisation unclear. **This is the highest-value unresolved question in the plane and it is a NA question first.** Do not advise a client on it without counsel; do flag it, because almost nobody is asking.

**AI adoption context (secondary, vendor- and survey-sourced).** Adoption has crossed from pilot into production — Target, Gap, H&M and Walmart named across sources — though one survey reports **89% testing against only 33% fully implemented**. Retailer-built assistants are the visible growth: Amazon's Rufus MAU reported **+115% YoY** in Q1 2026; Walmart's Sparky WAU **more than doubled** in the quarter to 2026-05-01; Adobe-reported survey data has **39%** of consumers using AI to shop. On the rules side, **California SB 942** (AI Transparency Act) took effect **2026-01-01** requiring disclosure of generative-AI interaction, while **Colorado's AI Act was repealed and replaced** — sources conflict on the resulting timeline, so treat Colorado as unsettled.

**Opportunities, North America**

1. **The scale-estate compliance record** — a system of record for model approval, per-unit seal dates, re-inspection due dates and inspection outcomes across a 50-state footprint. No open-source tool exists (searched). The agent layer reads inspection correspondence and keeps the register current. Low technical risk, high audit value, and it maps onto a cost the client already carries.
2. **Unit-price audit at national scale** — Pattern 72, run across the catalogue. NA's heterogeneity makes the *rule table* the hard part and the engine the easy part; sell the engine, take the table from counsel.
3. **The autonomous-store characterisation review** — a short, senior advisory engagement: map where in the client's cashierless architecture a computed quantity determines a charge, and what instrument the law would attach to. Billable precisely because the answer is not published.


#### Added 2026-12-02 (pass 18) — the recall & notification plane: the data is wide open and the write channel is rationed

**The structural fact.** North America is where this plane's asymmetry is sharpest. The **output** side is open to a
degree found nowhere else in this KB: `FDA/openfda` carries a **CC0 1.0 public-domain dedication** (measured:
`COPYING.txt`, 7047 B, `6d489af62926`), and the CPSC recalls API is public and keyless. The **input** side —
declaring a recall, or filing import certificates — is gated.

**The gate, and it is a new kind.** Integrating with **CPSC eFiling** requires a *Software Developer* account
requested **by email**, with development against developer accounts rather than live importer accounts, and access
granted **first-come, first-served, limited according to the CPSC's development capacity.** Nothing to qualify for,
nothing to buy, nobody to lobby — the constraint is the regulator's own engineering resource. This KB calls it the
**fifth gate type: capacity-rationed integration** (`intel/trends.md` §2).

**What it does to a proposal, concretely:** **do not quote a fixed production integration date.** Scope sandbox work
as time-and-materials and make production cutover a separate milestone the regulator triggers. A studio that says
this in the room is demonstrably ahead of a vendor who has not read the access terms.

**Standing applies here too.** The eFiling account belongs to the **importer**; filing may be delegated to a named
trade partner, but the obligation does not transfer. A US retail client that is a distributor rather than an importer
is **not the filer** — establish that before scoping anything.

**Scope precision, because the two channels get conflated.** CPSC **eFiling** concerns electronic filing of
*certificates of compliance for imports*. The *recall and serious-incident report* under the Consumer Product Safety
Act travels a different route, through the CPSC's business portal. **This KB could not read either specification
this pass** (all primary sources outside the session's network allowlist — see `intel/trends.md` §7), so no deadline
or field list from either is quoted. Treat the distinction as real and the details as client-supplied.

**Opportunities, North America**

1. **The shelf-stop build** — Pattern 75, and the cheapest credible entry anywhere in this plane because the feeds
   are CC0 and keyless and an Apache-2.0 MCP server over CPSC already exists. Match the public corpora to the
   client's assortment, block at the register, produce effectiveness evidence. **Sell it on time-to-stop, never on
   compliance** — a name-based matcher is triage, not a control.
2. **The dossier preparer** — Pattern 73. Everything up to submit, with the approval wall as a designed feature.
3. **The eFiling queue advisory** — a genuinely small, genuinely senior piece of work: establish whether the client
   is importer or distributor, whether it already holds eFiling access, and where it sits in the developer queue.
   Billable precisely because almost nobody has checked, and the answer changes the delivery plan.
4. **FSMA 204 record validation** — `INNERLUXES/fsma-204-record-check` (MIT, 1062 B · `c11b5ae3fbe9`, 72 files) is a
   working, dependency-free validator against 21 CFR Part 1 Subpart S. A fast diagnostic to open a food-retail
   conversation.


#### Added 2026-12-02 (pass 19) — the in-store loss plane: the only region where a regulator banned the technology for a fixed term, and it was for *process*

**The decision that defines the region.** The **FTC's December 2023 order against Rite Aid** is the sharpest
artefact on this plane anywhere in the world, and it is American: a **five-year prohibition** on using facial
recognition, imposed not because the purpose was illegitimate but because the **process was absent**. The FTC found
the retailer never tested accuracy before or after deployment and never trained staff that false positives
occurred. The measured consequences it cited: **900+ alerts across 130+ stores in five days, all matching one
person**, and an **11-year-old stopped and searched**. The remedy reaches further than the ban — deletion of the
biometric data **and of the algorithms derived from it**, consumer notice, and an **annual CEO certification of
compliance**. ⚠️ The order required bankruptcy-court approval; this KB could not confirm approval was granted.

**Why this matters commercially:** an annual CEO certification converts a store-systems decision into a
board-level one. **The buyer of the necessity file (Pattern 77) in North America is not the loss-prevention
director — it is the officer who has to sign.**

**Illinois remains the private-litigation risk, and it was narrowed but not closed.** BIPA's statutory damages
remain **$1,000 per negligent and $5,000 per reckless or intentional violation**, but **SB 2979 (signed
2024-08-02)** limits a private entity that repeatedly collects the same information from one person to a **single
recovery per individual**, ending the per-scan theory that followed *Cothron v. White Castle*; it also recognises
an **electronic signature** as a written release. ⚠️ Retroactivity is **reported** to have been upheld by the
Seventh Circuit; not read here. **Per-person exposure across a large class is still the dominant financial risk in
this region**, and it attaches to enrolment, not to accuracy.

**Enforcement of the crime itself is being strengthened, but federal law has not changed.** **H.R. 2853, the
Combating Organized Retail Crime Act of 2025**, passed the House **2026-05-12 by 348–60 under suspension of the
rules** and was referred to Senate Judiciary on **2026-05-13** (companion **S. 1404**). It would let prosecutors
**aggregate thefts across a 12-month period**. ⚠️ Whether it has been adopted into the FY2027 NDAA is **disputed
between two advocacy sources** (RILA: *included*; National Police Association: *offered*), and **no source confirms
enactment**. At state level the picture is uneven: Washington treats organised retail theft as a felony at
**$5,000+**, and California runs a statewide **Organized Retail Crime Task Force**.

**Demand signal, with its contradiction attached.** NRF's 2026 reporting shows **shoplifting incidents −12.4%** and
**merchandise theft −8.1%** (2025 vs 2024) alongside respondents reporting rises in **repeat offenders (50%)**,
**ORC incidents (40%)** and **walkout/pushout thefts (37%)**, with **65%** naming ORC their top holiday concern.
Incidents are falling; concern is rising. See `intel/trends.md` §4 before using either number.

**Opportunities, in priority order.**
1. **POS exception reporting** (voids, refunds, no-sale opens, after-hours entries, scored per operator). **Zero
   open-source supply measured**, the data is the retailer's own till log, **no biometric gate applies**, and it
   addresses the fraud and refund-abuse vector the 2026 data shows rising. **This is the strongest build
   opportunity on the plane in any region.**
2. **The accuracy-test regime and necessity file.** The Rite Aid order is a specification for what was missing:
   pre- and post-deployment accuracy testing, staff training on false positives, notice, deletion schedules,
   annual certification. Sell the artefact the order demands.
3. **Non-identifying self-checkout verification** built on `intel-retail/loss-prevention` (Apache-2.0) — Pattern 76.
4. **BIPA-safe architecture reviews** for retailers operating in Illinois: the question is never "is our model
   accurate" but "whose biometric identifiers are we collecting, and did they consent in writing".
#### Added 2026-12-02 (pass 20) — the payment-acceptance plane: the region where the rulebook is being rewritten by a court, not a regulator

**The gate here is not governmental.** Card acceptance in this region is governed by a consortium of buyers (the
card networks and the standards body they founded) and by the acquirer's own permission. Nothing in US federal
retail AI regulation touches it. ⚠️ **No PCI SSC or EMVCo document was read this pass** — those hosts are outside
this session's allowlist (`intel/trends.md` §10) — so no requirement number, SAQ eligibility rule or
device-approval date below is ours to quote.

**The live variable is the interchange settlement, and its status is genuinely unresolved.** Reporting describes a
federal judge calling the deal fair and reasonable in **June 2026**; other sources describe only **preliminary**
approval; a hearing was reported for **2026-11-16** with roughly **1 000 merchants and trade associations urging
rejection**, the NRF "disappointed", and the Merchants Payments Coalition opposed. **No source confirms final
approval.** Terms as reported: credit interchange trimmed **10 basis points for five years**, a **1.25%** rate for
standard consumer cards for **eight years**, headline value **$38 B** (a competing merchant-exposure estimate
reaches **~$200 B**), and new **surcharge and discount rights** taking effect after a **90-day** network
rule-change window, capped around **3%**.

**And here is the detail that creates buildable work.** Those surcharge rights would land on top of **state law
that already caps surcharges at the merchant's actual cost of acceptance** — reported for **New York, New Jersey,
Nevada, South Dakota, Nebraska and Georgia**. Critics also note the networks could set **higher fees for
surcharging merchants**, cancelling the benefit. So a national retailer would need surcharge logic that is
correct **per state, per card type, per entity, at the lane** — and wrong logic is a consumer-protection exposure,
not a rounding error.

**Also in region:** a June 2026 trade report says **Washington HB 1739** will regulate self-service checkout
locations (**not read**), and secondary guidance indicates the SoftPOS self-assessment route **does not cover
unattended card-present** environments such as kiosks and self-checkout — meaning a self-checkout programme must
be scoped separately from a staffed-lane programme.

**Opportunities, in priority order.**
1. **The surcharge rules engine.** Per-state caps, per-card-type rates, actual-cost calculation, disclosure text,
   and an evidence trail showing the cap was respected at each lane. **Zero open-source supply measured**, the
   inputs are the retailer's own acceptance-cost data, **no certificate or listing applies**, and the trigger is
   dated by a court. **This is the strongest build opportunity on the plane in any region.**
2. **The terminal estate manager** (Pattern 81). Device inventory, approval-version horizons, firmware baselines,
   key-injection custody, tamper and inspection evidence, per-acquirer mapping. Ungated, PAN-free, and
   renewal-driven because the consortium's expiry dates move.
3. **Scope-reduction architecture reviews** (Pattern 79/80). Move capture to a listed device or hosted field so
   the till receives a token; the acceptance-boundary diagram is the deliverable. Sell the smallest reachable
   scope — never an assessment outcome, which is the acquirer's and assessor's to give.
4. **The agent-dispute dossier.** This KB already recorded that payment providers' tooling is reported inadequate
   against AI-enabled chargeback fraud **where autonomous agents act for the shopper**. That surface is now
   joined to this plane: the dossier is prepared above the token layer and needs no card data.

#### Added 2026-12-02 (pass 21) — the food-benefit redemption plane in North America: the only region where the gate is published as data

**Where the gate sits here: on the item *and* on the merchant.** SNAP eligibility is a federal *rule*; WIC
eligibility is a **state-published list of UPCs and PLU codes** — the Authorised Product List. If a UPC is not on
the APL, the item cannot be bought with WIC benefits. Separately, the merchant must be authorised by USDA's food and
nutrition agency. **>250 000 US retailers are reported authorised to accept SNAP** (USDA retailer page, not read).

**What makes this region commercially unique on the plane: the eligibility data is open, and nothing consumes it.**
California publishes its APL on the state open-data portal; Michigan reposts monthly, Nebraska quarterly; fresh
produce is identified by IFPS PLU rather than UPC. **No open-source tool located ingests any of it.** That is a
rare combination in this KB — published data, a clear commercial requirement, and an empty commons.

1. **The APL ingest and item-eligibility service — the buildable gap on this plane.** Normalise 50+ state APLs
   (differing formats, differing refresh cadences from monthly to quarterly), resolve UPC and PLU at the basket
   line, and expose eligibility per benefit type. **Client-owned data, permissive code, no AGPL contamination, no
   agency authorisation required to build it.** It is the clearest unoccupied commercial position this pass found.
2. **Mixed-tender basket arithmetic at the register.** Industry guidance for commercial POS describes four
   requirements — per-benefit item flags, eligible subtotal, split tender to a commercial remainder, and the tax
   exemption that rides on an EBT-paid item. Open platforms implement **none** of the four; Apache OFBiz
   (Apache-2.0) is the permissive spine to build it on.
3. **Benefit rules as a service, behind an AGPL boundary.** [PolicyEngine US](https://github.com/PolicyEngine/policyengine-us)
   is AGPL-3.0 with **373 SNAP-pathed and 39 WIC-pathed files** — the deepest open model of this arithmetic
   anywhere. Reachable as a service; **never linked** into a proprietary deliverable.
4. **The restricted-tender protocol contribution.** Both agentic-commerce specs are Apache-2.0 and **neither can
   express a restricted tender** (measured: zero occurrences in both trees). Proposals are open and unapproved. This
   is the region where that gap bites hardest, and contributing the extension is cheaper than waiting for it.
5. **Charitable-channel delivery on a clean MIT base.** [Human Essentials](https://github.com/rubyforgood/human-essentials)
   (MIT, 2 162 files, 2026-11-22, DPGA-recognised) is the one well-maintained permissive platform on the plane.

**What not to promise.** No retailer authorisation outcome or timeline, no WIC vendor authorisation, no claim about
what a given state's APL contains, and no statement that any open platform "supports EBT" — none does. **The
agency's own name is disputed**: material now serves from `fna.usda.gov` and one source reports a June 2026 rename
from Food and Nutrition Service to Food and Nutrition Administration; no official page was readable from this
session. Write "USDA's food and nutrition agency". Online-redemption share (**8.8%**) is **FY2023** and must carry
its year.


#### Environmental-claim substantiation plane — added 2026-12-03 (pass 22)

- **This is the weakest obligation of the four regions, and the strongest open data.** The federal benchmark
  is still the **2012** FTC Green Guides: the revision opened with a Federal Register notice on
  **20 December 2022**, comments closed **April 2023**, and **nothing has issued** as of this pass.
  Commentators attribute the delay to the 2025 change in FTC leadership, and some doubt an update will
  issue at all. Because the Guides are interpretive, enforcement runs through **FTC Act Section 5** — and
  green-claims actions reportedly fell to **zero in 2023 and 2024** (2025–26 figures not established).
- **The state layer is moving the other way, and is contested in court.** California's **SB 343** had its
  enforcement **preliminarily enjoined on 14 July 2026** pending litigation. State rules are where the
  obligation lives, which makes exposure a per-state question rather than a federal one.
- ★ **The opportunity is the open data, and the US government is the publisher.** The **US EPA** itself
  ships both the model code and the data layer: `useeior` (MIT), `flowsa` (MIT), `HIO` (MIT),
  `USEEIO_API` and `useeio-widgets` (**CC0-1.0**). This is the only openly-published environmental
  reference data located in any region — the EU's equivalent is field-of-use restricted (see EMEA).
- **But price the decay honestly:** every one of those EPA repos is **dormant 16–24 months**
  (`HIO` 2023-12-14, `useeio-widgets` 2024-03-27, `useeior` 2025-07-28, `flowsa` 2025-11-10). The data is
  open and cooling. Maintenance is a cost a client can pay; a licence they cannot obtain is not.
- **What to sell here:** not compliance. Sell **US-domiciled footprint analytics built on EPA open data**
  for retailers who need numbers for procurement, investor reporting or their **EU-facing** operations —
  where the obligation actually bites. A US retailer exporting to the EU inherits the EMEA obligation
  without inheriting the EMEA data problem, because EPA data carries no field-of-use clause.
- **Do not promise federal compliance work.** There is little enforcement to defend against, and a
  correction is cheap. **Verify against FTC primary sources before any compliance statement** — this pass
  read none.

#### Added 2026-12-03 (pass 23) — the trade-funds plane: the duty revived after 26 years, and the remedy is a formula

**Robinson-Patman enforcement returned, and the sellable part is arithmetic.** The FTC filed a proposed
stipulated consent decree against wine-and-spirits distributor **Southern Glazer's on 2026-10-02** on a 2-0
Commission vote — reported across multiple law-firm analyses as the **first Robinson-Patman relief the FTC
has secured since 2000**. Terms as reported: the order covers **26 states for six years**; a **monitor
jointly selected** by the FTC and the respondent oversees compliance; a mandated compliance programme with
executive and commercial-staff training and confidential reporting channels; and **no damages for past
conduct**. The mechanism that matters commercially is the cure:

> the respondent may cure a violation by paying the disfavoured retailer **1.5× the excess payment**, rising
> to **2× the excess** if it fails to cure and the FTC prevails in an enforcement action.

That is a formula over transaction data — the part of a regulatory regime that becomes code, which is the
same property pass 10 identified in the PPWR recycled-content calculation method.

⚠️ **Two honesty constraints, both of which a studio must carry into the room.**
1. **The case was price discrimination (§2(a)), not promotional allowances (§2(d)/(e)).** Do not sell it as
   a slotting-fee or allowance precedent. None of the sources reviewed tie the order to promotional
   allowances.
2. **Commentators openly disagree about what it signals.** One firm's analysis states it "does not signal a
   resurgence of Robinson-Patman Act enforcement"; FTC Chairman Ferguson is reported as saying the Act
   "remains good law" and that the Commission will act on evidence of unlawful price discrimination harming
   disfavoured retailers. Present this as a **disputed trajectory with an undisputed remedy formula**.

**A second data point in the same month:** on 2026-10-08 the FTC reported that **Gildan Activewear** and
wholesale distributor **S&S Holdings** had modified their partnership agreement in response to an FTC
investigation, which was then closed. Two matters in one month after 26 years of silence is a signal about
*attention*, not yet about case volume.

**The commercial read for North America.** Do not sell compliance here — the regime is contested and
complaint-driven, and there is **no open-source buyer-side tool in existence** (measured, this pass). Sell
the claimant side: a supplier that can compute the excess on a disputed transaction has a 1.5×–2× anchor,
and a buyer that can demonstrate proportionality on promotional payments has a defence. Both are data
problems over invoice and remittance history.

**Supply, measured:** every licensed artefact on this plane is US-origin and supplier-side — `deductiq`,
the two `lailarallc` repos, and `trade-promotions-for-claude-code`, all MIT, all 0★.

#### Added 2026-12-04 (pass 24) — the occupancy & percentage-rent plane: the region with a mandated disclosure line and nothing that fills it

**The artefact here is a disclosure, not a filing.** Under **ASC 842**, rent tied to a percentage of a
retailer's sales is a *variable lease payment not based on an index or rate*. It is therefore **excluded
from lease payments** (so it never enters the lease liability or the ROU asset) but **must be disclosed
separately as variable lease cost**, apart from fixed operating lease cost. Practitioner examples reached
this pass: BDO splits a year into **$100,000 operating lease cost + $2,000 variable lease cost**; Grant
Thornton splits **$124,000 total into $100,000 operating + $24,000 variable**. A lease whose *only* rent is
a percentage of gross sales produces an ROU asset and a liability of **zero** at initial recognition, with
the whole cost recognised as variable lease cost as incurred.

⚠️ **Paragraph-level citations were not read in primary form.** The treatment above is from practitioner
commentary (BDO, Grant Thornton) and from a third-party repo's own reference table. **Verify against the
FASB codification before putting a paragraph number in a client deliverable.**

- **Primary sources that *are* reachable and useful here: SEC filings.** Westfield America's 10-K states the
  arrangement in the operative words — *"the variable rent component is based upon a percentage of a
  retailer's gross sales in excess of a breakpoint"* — and Macerich (FY2008) and Taubman Centers (FY2012)
  10-Ks describe the same structure. ⚠️ **Taubman's "percentage rent ranged from 3% to 7% of total rent over
  the last five years" is from a FY2012 filing. It is a historical datapoint, NOT a 2026 benchmark.**
- **No statutory retail-lease regime.** Unlike APAC, the US has no retail-tenancy statute governing the
  turnover figure; it is contract law, state by state. **There is no accreditation, certification or
  approved-list gate on this plane in this region** — see the sixth gate in `intel/trends.md` for what the
  actual barrier is.
- **The measured state of the art is a disclaimer.** The only repo in the census whose *executable code*
  references the retail number is `aacc1on/ASC_842` (**no licence file at root**), and what the code does is
  emit `Variable lease cost: … (not tracked).` and a note that *"Variable lease payment terms (CPI, usage,
  performance) are not captured in the system; disclose narratively if applicable."* **The mandated
  disclosure line exists; the software that prints it declares the number absent.**
- **Opportunity — the variable-lease-cost reconciliation.** Tie POS gross sales per store → the governing
  lease clause → the disclosed variable-lease-cost figure, with the exclusions (returns, taxes, gift-card
  redemptions, inter-store transfers) applied per clause. It is audit-adjacent, recurs every reporting
  period, and is currently manual at essentially every multi-store retailer. See Pattern 95.
- **Declared gaps:** **no 2026 FASB update on variable lease payments was located**, and **no current
  (2026) US percentage-rent market data was located** — only the dated 10-K figures above. Searched and not
  found; unknowns, not absences.


#### Added 2026-12-04 (pass 25) — the trader-traceability plane in North America: the statute names the one confirmation open source cannot perform

⚠️ **Secondary sources only. `ftc.gov` and `judiciary.senate.gov` did not resolve from this network.**

**The duty.** The **INFORM Consumers Act** makes the marketplace, not the seller, responsible for collecting
**and verifying** high-volume third-party seller information. Thresholds reported consistently across
sources: a high-volume seller is one with **≥200 discrete sales of new or unused products AND ≥$5,000 in
revenue** in any continuous 12-month period within the prior 24 months. Consumer-facing disclosure of seller
identity and contact detail is triggered at **≥$20,000** annual gross revenue on the marketplace. A seller
who does not supply the information within **10 days** of qualifying must be **suspended**.

★ **The statute requires verification of BANK ACCOUNT information — and that is the one confirmation on this
plane that open source cannot perform at any price.** Not because it is expensive, but because confirming a
bank account belongs to a named business is a **regulated activity** reserved to licensed institutions. See
`intel/trends.md` #101: this is the *licensed act* gate. **In a North America proposal, the bank-account leg
is a partnership line item, never a development line item.** Any estimate that shows it as build work is
wrong before it is costed.

**Enforcement, and it is thin but real.** The first FTC penalty under the Act was against Temu's parent
**Whaleco — approximately $2 M, September 2025** — reportedly not for identity failures at all but for
**failing to provide consumers a mechanism to report suspicious sellers**, i.e. the §3 disclosure half, not
the §2 verification half. Civil penalties are reported at up to **$53,088 per violation**. Senate Judiciary
reported **~40,000 high-volume sellers suspended** under the Act with **~20,000 reinstated** after coming
into compliance — ⚠️ a figure from a release this network could not open, and the single most useful number
on the plane if it holds, because it sizes the remediation market rather than the compliance market.

**Live legislative movement, one day before this pass.** The **Consumer Health and Marketplace Safety Act**
was reportedly introduced by Rep. Dingell on **3 December 2026**. It would bar listing a covered seller's
goods until verification information is submitted, and require **at least one randomised inspection per
seller per year**. **Introduced only — not law, and must not be presented as a deadline.** But the direction
is unambiguous: from *collect and verify* toward *verify before listing*, which moves the check from
onboarding into the listing path and changes the latency requirement completely.

**Supply, measured.** The US is where the duty is sharpest and the open-source estate is **not** American in
origin — OpenSanctions is the plane's permissive core and is a European project. **No US-origin permissive
trader-verification tool was found.** The register that *is* open here is federal/state business registration
data, fragmented across 50 secretaries of state with no common schema — which by the media-73 law (named
schema → open supply) predicts exactly the zero that was measured.

**Opportunity in North America.** The buyer is a mid-size marketplace operator with third-party sellers
crossing the $5,000/200 threshold and no systematic verification — i.e. almost every vertical marketplace
built in the last five years. **The sellable artefact is the §3 disclosure surface plus the §2 record, with
the bank-account leg subcontracted.** Whaleco shows the FTC opened on the *disclosure* half, which is pure
engineering and carries no licensed-act problem — **so the cheapest defensible first phase is the half that
has already been enforced.** Recipe 98.

⚠️ **Do not sell an "Art. 30 equivalent" here.** INFORM is a consumer-protection and stolen-goods statute
enforced by the FTC; it is not a platform-governance regime and its disclosure duty runs to the *buyer*, not
to a regulator. **Gaps declared:** Canada and Mexico federal marketplace-seller rules were **not** searched;
no state-level marketplace statute was reached.
#### Added 2026-12-05 (pass 26) — the point-of-sale consumer-credit plane in North America: the federal rule was withdrawn, and the only duty with open code sends a file to a machine

⚠️ **Secondary sources only. `eur-lex.europa.eu` did not resolve from this network; US regulator sites were
not probed. Every regulatory figure below is a search result with a named source. All repository facts are
first-hand.**

**The duty, and it moved backwards.** The **CFPB withdrew its 2024 interpretive rule** treating certain BNPL
products as credit cards under Regulation Z. Federal BNPL-specific oversight has **receded**, not advanced.
The action moved to the states: as of mid-2026, **New York and Illinois are the only two states with enacted
BNPL-specific licensing laws.**

**New York, which is the one to plan around.** Governor Hochul signed the enabling law on **2025-05-09** in
the FY26 budget. DFS published proposed regulations on **2026-07-15** establishing a licensing framework —
no person other than an exempt organisation may act as a BNPL lender without a licence; firms already
operating must apply **within 45 days** of the effective date; loans would be subject to a **16% interest-rate
limitation** consistent with New York's general usury law, plus fee restrictions and extensive disclosures.
Comments closed **2026-09-14**. ⚠️ **The rule was NOT confirmed final by any source read, and the law
commences 180 days after finalisation. It is a precondition on a plan, not a deadline.**

★ **The one US consumer-credit duty with real permissive supply is not disclosure — it is FURNISHING.**
Reporting a consumer account in **Metro 2** to Equifax, Experian, TransUnion and Innovis puts **four machine
counterparties** on the other end of the duty, and the commons responded accordingly:

- [`moov-io/metro2`](https://github.com/moov-io/metro2) — **Apache-2.0** (11,357 B · `c71d239df917`), 131★/59f,
  pushed **2026-12-04**. **Cloned: 161 files of Go** with `pkg/file`, `pkg/lib/constants.go`, `pkg/server`,
  `cmd/metro2`, `api/openapi.yaml`, fuzz corpora and CodeQL. Reader, writer **and validator**.
- [`teamupstart/metro_2`](https://github.com/teamupstart/metro_2) — **MIT** (1,074 B · `c72b5e52af9a`), 23★/20f,
  created **2014-08-28**, committed **2026-11-11**. **Twelve years of continuous maintenance.**
- [`andrew-goad/metro2-remediation-sandbox`](https://github.com/andrew-goad/metro2-remediation-sandbox) — MIT,
  1★, 5,517 KB, created 2026-04-14, pushed **2026-12-05**. Simulates how a bank **corrects** credit reporting
  after an error. ⚠️ **1★ and not cloned this pass — verify before building on it.**

**Supply, and the direction of origin is the opposite of retail-25's.** Pass 25 found the US duty sharpest and
the estate European. **Here the US duty has the only maintained permissive estate on the plane, and it is
American in origin** (Moov is a US fintech-infrastructure project). The predictor is the same one media-73
named: **a published, named, machine-ingested schema produces open supply.**

**Opportunity in North America.** The buyer is a retailer or marketplace running its own instalment or
deferred-payment programme and furnishing — or failing to furnish — to the bureaus. **The sellable artefact is
furnishing accuracy plus dispute remediation**, which is pure engineering against a published format with a
validator already written. **Recipe 103.**

⚠️ **Do not sell a "CCD2 equivalent" here.** There is no federal pre-contractual disclosure regime for BNPL
and the interpretive rule that came closest was withdrawn. **Gaps declared:** Canada's provincial consumer-
credit regimes and **Mexico's CNBV** were not searched on this plane; no state statute other than New York and
Illinois was reached; the Illinois law's content was **not** read.


#### Added 2026-12-05 (pass 27) — the supply-chain forced-labour plane in North America: the only region with a list, a gatekeeper and a shipment to stop, and the only one with real code

**The duty.** The **UFLPA** (US) operates a **rebuttable presumption**: goods wholly or partly from listed
entities are presumed made with forced labour and denied entry, and the importer must rebut with clear and
convincing evidence. On **2026-07-31** DHS announced **43 additions** — published in the Federal Register
**2026-08-03**, taking the list to **187 entities**, a ~**30%** increase and the largest single expansion to
date. The additions fall in high-priority sectors including **apparel, cotton, aluminium, copper and
tomatoes**. CBP is reported to have denied entry to more than **24,300 shipments** worth close to **$1
billion** under the Act; apparel detentions were reported at **377 shipments in H1 2025** against **876 for
all of 2024**. **Canada's** Fighting Against Forced Labour and Child Labour in Supply Chains Act (in force
**2024-01-01**) runs a separate, *narrative* regime: annual reports across **eight mandatory categories**,
due **2026-05-31** for the third cycle, with revised guidance and an **online questionnaire**; CBSA
forced-labour detentions were reported at roughly **50 shipments in 2025**. [All regulatory figures are
named-source search results; **no primary instrument was read** — `eur-lex` and federal PDF portals have not
resolved for this fleet in sixteen passes.]

**The supply, first-hand.** `UFLPA` → **12 repositories**, and unusually for this KB **the top ones are
real**: one canonical-Apache dated rulepack, one MIT daily list rebuild with CI, and two working screeners
pushed within the last eleven days — **one of them committed today by a bot**. Against that, `CSDDD` → 31
with zero real, and `human rights due diligence` → **5** globally.

★★ **The region's commercial fact is a measured failure, not an opportunity in the abstract.** An audit of
**31 open-source name screens on 2026-11-20 found all 31 failing**, with **22 carrying none of DoD 1260H,
the FCC Covered List or the UFLPA Entity List**. ⇒ **The North American sale is remediation of an existing
screen (Pattern 105), priced as an audit, and it does not wait for anything.** The buyer is the importer of
record and the trade-compliance function, and the burden of proof is already theirs.

📋 **Gaps for this region:** the **Illinois-style state statutes and California's Transparency in Supply
Chains Act were not searched**; Canada's eight reporting categories were not read in the statute; and **no
US or Canadian AI-in-retail regulatory breakdown was found** by any query run this pass.


#### Added 2026-12-06 (pass 28) — the pre-market product register plane in North America: two mandatory registers, a hard chokepoint, no API, and zero repositories

**The duty.** Federally regulated appliance models must be certified to the **DOE Compliance Certification
Database (CCMS)**; California adds certification to the **Modernized Appliance Efficiency Database System
(MAEDbS)**, and products sold in the state must appear in it. The chokepoint is as hard as anything in retail:
**no certification record, no lawful sale.** Consumer-facing disclosure runs through the FTC's EnergyGuide
labelling rules. [All named-source search results; no primary text read — see the channel gap.]

**The measurement, first-hand this pass:** `DOE compliance certification database` **0**, `MAEDbS` **0**,
`California appliance efficiency database` **0**, `EnergyGuide label` **0**.

⇒ 🔴 **THE REGION THAT FALSIFIES "A PUBLISHED LIST RECRUITS CODE". North America has two mandatory, public,
per-model registers behind a sale-blocking chokepoint and has produced no open-source supply at all.** The
difference from EMEA is not the duty, the consequence or the publicity of the list — **it is the absence of an
API.** CCMS is reported to refresh roughly fortnightly and bulk access to it has been pursued through a
public-records request; MAEDbS is publicly searchable while stating it "may only be accessed by authorized
users". **Two published lists, neither machine-addressable, zero repositories.**

**What this makes sellable here, and it is not Pattern 109.** Without an API the product is an
acquisition-and-reconciliation pipeline (**Pattern 113**), and step one is legal rather than technical:
establish the lawful bulk channel per jurisdiction, in writing. ⚠️ **Do not point a scraper at CCMS or MAEDbS as
an opening move.**

**The one North American hook that does have an API behind it is the ad channel, not the regulator.** Google
Merchant Center retains `energy_efficiency_class` for UK/Norway/Switzerland listings and has moved EU listings
to a register-backed `certification` attribute — so a US-headquartered retailer's EU and UK storefronts need
**two different mappings in the same feed pipeline** (**Pattern 110**). ⚠️ **Google's own pages conflict on when
the transition ended (2024-09-01 versus April 2025); read the live spec, not this KB.**

📋 **Stated gaps for this region, because silence looks like coverage.** No US state-level energy-labelling
instrument beyond California was searched; **Canada was not searched at all** (NRCan's energy-efficiency
regulations and its own reporting database are unmeasured); and the FTC EnergyGuide rule text was not read.
**No US or Canadian AI-retail regulatory instrument was identified either — the second consecutive retail pass
to record that same thin result, which makes it a property of the query rather than of the world.**

#### Added 2026-12-06 (pass 29) — the repair & spare-parts obligation plane in North America: six states, a parts-pairing ban with three different start dates, and **no duty on the retailer at all**

**The structural fact.** North America is the only region on this plane where the obligation is **neither a
consumer guarantee nor a display rule, but a supply-and-interoperability mandate on the manufacturer** — and
where the open-source question therefore has nothing to do with retail software.

**The instruments, as reported by secondary sources (none of the statutes was read this pass):**

| State | Scope reported | Effective | Parts pairing |
|---|---|---|---|
| **California** (SB 244) | Manufacturers of electronics and appliances must make parts, tools and documentation available to consumers and independent shops | **2024-07-01** | ⚠️ One source states California has **no** parts-pairing ban |
| **Minnesota** | Electronics repair | **2024** (law dated 2024) | Not clearly addressed in any source found |
| **Oregon** (SB 1596) | Consumer electronics sold since 2015-07-01; phones since 2021-07-01 | **2025-01-01** for the pairing prohibition | ✅ **Bans pairing** — applies to equipment manufactured and sold **after 2025-01-01** |
| **Colorado** | Parts for gear sold since July 2021 | — | ✅ Bans pairing, but **only on gear first made and sold after 2026-01-01** |
| **Washington** | As Colorado | — | ✅ Bans pairing **and** prohibits misleading alerts about unpaired parts |
| **New York** (Digital Fair Repair Act) | Electronics | **2023** | — |

⚠️ **The sources disagree and I am recording the disagreement rather than picking a winner.** All six rows come
from vendor blogs and repair-industry trackers; **one says Colorado and Oregon ban pairing outright**, another
says **California has no ban**, and Minnesota's pairing status is not addressed by any source found. **No
statute text was read.** Before any of this reaches a client deck, the state statutes have to be read.

⛔ **THE RETAILER DUTY: NOT FOUND, AND THE SEARCH IS WORTH RECORDING.** Across every source consulted, **no
retailer-specific duty was identified in any North American right-to-repair statute.** The duties run to
manufacturers. ⇒ **For a North America retail engagement this plane is not a compliance plane at all.** It is
either a *merchandising* question (can a retailer market repairability it has no obligation to disclose?) or a
*supplier-contract* question (does the client's private-label manufacturer satisfy six state regimes?).

**Measured supply, 2026-12-06.** `right to repair` → **275** repositories, and the top result by stars is
`CyberSys/CreamInstaller` at **588★ GPL-3.0 — a Steam DLC unlocker**, followed by automotive component-protection
documentation (`jakka351/Opium-Den-OEM` 65★ unlicensed, `dspl1236/VAG-CP-Docs` 34★, `gediz/bmw-unified-db` 18★).
**0 of the top 6 are retail.** `parts pairing` → **121**. `warranty period calculator` → **0**.

⇒ 🔴 **A DATED KB PREDICTION, RE-MEASURED, AND IT MOVED THE WRONG WAY.** Pass 10 recorded this query at **272
repos, "top results are automotive"**, and pass 12 repeated it. **Today it is 275** — net **+3** over a month in
which the EU directive went live — **and the top slot is now occupied by a game-DRM tool.** The corpus did not
grow toward retail; the keyword simply got noisier. **This is the first time this KB has re-measured one of its
own flagged gaps on the same query and found the signal-to-noise ratio worse than when it was flagged.**

**AI-retail regional datum for this pass (secondary, and the figures conflict).** A Business Research Group
survey of North American retailers found generative AI the most-used type across several functions with
**agentic AI still in early adoption**, and **marketing the most common use at 70%** of respondents; the same
survey suggests retailers may overestimate the impact. Market-size readings disagree sharply: one low-authority
source puts North America at a **39.4% share worth $5.90bn in 2026**, while Mordor Intelligence puts the region
at **66.83% of 2025 market value** — **a 27-point gap on a share figure, which is a definition problem, not a
measurement one.** Amazon Ads and Walmart Connect are reported to capture **89.5% of incremental** retail-media
spending in 2026. **No North American AI-retail regulatory instrument was identified — the third consecutive
retail pass to record that same thin result, which continues to make it a property of the query.**

#### Added 2026-12-07 (pass 30) — the cancellation & auto-renewal plane in North America: the only duty in this KB that descended from the federal government to a city, and the region where the exposure is counted per consumer

**This is the region of the plane.** It holds the vacated rule, the 30-jurisdiction patchwork that replaced it,
the first municipal rule in the country, and 9 of the 9 open-source repositories on the plane.

- ⏰ **The federal rule is gone.** The FTC's **Negative Option Rule** was **vacated in full by the Eighth
  Circuit on 2025-07-08**, on procedural grounds (no preliminary regulatory analysis under FTC Act § 22 for a
  rule above $100m annual impact); the court did not reach the merits and vacated the whole rule despite its
  severability clause. Practitioner commentary is split on whether the FTC re-issues it; bipartisan bills to
  codify parts of it have been introduced and have not advanced.
- **What survives federally, measured not inferred:** **ROSCA, 15 U.S.C. § 8403(1)–(3), eff. 2010-12-29**, and
  **EFTA / Regulation E, 12 C.F.R. § 1005.10(b),(d), eff. 1980-05-10** — 7 requirements in total, none of them
  the vacated rule. **`private_right_of_action: "ag_only"`.** Penalties **up to $53,088 per violation, counted
  per consumer**, plus redress — **Amazon $2.5bn, Adobe $150m** as the worked examples.
- **California is the de facto floor.** **AB 2863** (approved 2024-09-24, in force 2025-01-01) applies to
  contracts entered into, amended or extended **on or after 2025-07-01**. Measured from the catalogue, the
  statutory stratigraphy is visible: **§ 17602(c)(1) eff. 2010-12-01 · § 17602(c) (Stats. 2017) eff. 2018-07-01
  · § 17602(d) eff. 2022-07-01 · § 17602(c)(2), (e), (f) all eff. 2025-07-01.** **California carries 22
  requirements, the most of any jurisdiction.** Duties include **express affirmative consent before enrolment**,
  **consent records kept 3 years or 1 year past termination, whichever is longer**, a **direct online
  cancellation path in the same manner as sign-up**, **annual reminders**, **advance notice of price changes**,
  and coverage of **free-to-pay conversions**.
- 🥇 **New York City, and it is first in the nation.** DCWP adopted the **Click-to-Cancel rule 2026-07-10,
  effective 2026-10-01**, at **Title 6 RCNY ch. 5 pt. 8, §§ 5-110 to 5-110.3**. Verified independently in the
  CC-BY catalogue, which carries **8 NYC requirements all effective 2026-10-01**: disclose material terms
  before consent; **cancellation as easy to use as the consent mechanism**; **an online cancellation option
  (website or e-mail) even for in-person sign-ups** — where NY *state* law permits telephone-or-online, **the
  city requires online**; no obstructing, ignoring or unreasonably delaying a cancellation; **renewal notice
  15–45 days before the cancellation deadline**; notice of material changes including price increases;
  **notice 3–21 days before a free trial longer than a month converts**; and **refund of everything charged
  after the consumer's first cancellation attempt.** Penalties **from $525, uncapped per violation up to
  $3,500**. Jurisdiction reaches any company selling to NYC consumers **regardless of where it is headquartered**.
- **Colorado broke the consumer-only assumption.** **SB 25-145**: cancellation provisions from **2025-08-06**,
  broadened coverage from **2026-02-16** redefining the protected party as **"a person" buying for any
  purpose — B2B in scope**. One-step online cancellation for online sign-ups. **A retention offer is permitted
  only if a prominent immediate-cancel button is on the same page.** Price-increase notice **5–30 days**.
  Violation = deceptive trade practice under the Colorado CPA. The 2021 statute's **25–40 day** reminder for
  terms ≥ 12 months survives. ⚠️ **Sources disagree on the phasing; enacted text not read.**
- **The patchwork, mapped:** **30 jurisdictions carry requirements** (`US-FED, AK, AR, CA, CO, CT, DC, DE, FL,
  GA, HI, ID, IL, KY, LA, MA, MD, ME, MN, NC, ND, NM, NY, NY-NYC, OR, SC, TN, UT, VA, VT`) and **23 are
  catalogued with none** — including **Texas, Pennsylvania, Ohio, New Jersey, Washington, Arizona, Michigan,
  Missouri, Nevada and Wisconsin**. ⇒ **Nearly half the states, including the second-largest, have no
  auto-renewal statute in the one catalogue that exists. "No requirement in the data" is not "no risk": ROSCA
  and FTC Act § 5 still reach every state.**
- **Supply:** all 9 on-plane repositories are US-focused and **all 9 post-date the vacatur**. 4 × MIT,
  1 × CC-BY-4.0, 1 × AGPL-3.0, 3 unlicensed. **All 0★.**

**AI-retail regional datum for this pass (secondary, and unchanged in shape from pass 29).** A Business
Research Group survey has generative AI the most-used type across North American retail functions with
**agentic AI still early**; one market-stats page puts active deployment at **58% in 2026** while Mordor puts
the region at **66.83% of 2025 market value** — **the same definition problem this file flagged at pass 3 and
pass 29, still unresolved.** Amazon Ads and Walmart Connect are reported at **89.5% of incremental** retail-media
spending in 2026. **No North American AI-retail regulatory instrument was identified — the fifth consecutive
pass with that result, which makes it a property of the query.** ⇒ **The instrument that does bind retail AI
here is consumer-protection law, and this plane is it.**


#### Added 2026-12-08 (pass 31) — the total-price & mandatory-fee plane in North America: the federal rule reaches two verticals and retail is not one of them, so the operative text is a state statute — and one state uses a different operator from all the others

- 🔴🔴 **THE SCOPE FACT THAT DECIDES EVERY US CONVERSATION ON THIS PLANE.** The FTC's **Rule on Unfair or
  Deceptive Fees, 16 CFR Part 464**, effective **2025-05-12**, defines a *covered good or service* as
  **live-event tickets or short-term lodging** — hotels, motels, inns, short-term and vacation rentals —
  and covers any business offering, displaying or advertising them, including platforms, resellers and travel
  agents. **That is the entire scope. General retail goods are outside it.** For retail the federal hook is
  only **FTC Act § 5** deception. ⇒ **Quoting "the FTC junk fees rule" to a retail client as binding on them
  is wrong**, and `compose/patterns.md` carries it as an anti-pattern.
- 🥇 **California is the broad instrument.** **SB 478**, codified at **Civil Code § 1770(a)(29)**, in force
  **2024-07-01**, described by the state Attorney General as covering **most businesses**. Only
  **government-imposed taxes and fees** and **reasonable shipping costs** may sit outside the advertised price;
  optional add-ons such as gift wrap or expedited shipping may stay separate. **Disclosure is not a defence —
  the law governs how the price is presented, not what may be charged.** Since **2025-07-01** the required
  disclosures must meet the *clear and conspicuous* definition at **Civ. Code § 1791(u)**. **SB 1524** carved
  out restaurants, bars and certain food vendors; **AB 537** handles short-term lodging. ⚠️ A plaintiff-side
  firm reports private suits with statutory damages **from $1,000 per violation plus fees** — **single-source,
  not verified against the statute.**
- 🔴 **Massachusetts is the strictest, and it is strict in a way no other jurisdiction is.** **940 CMR 38.00**
  was finalised **2025-03-03** and applies from **2025-09-02**. It defines **Total Price as the MAXIMUM price a
  consumer must pay**, bars displaying that total less prominently than other pricing information, requires
  disclosure **before personal information is requested**, and requires every optional or waivable fee to be
  labelled as such **with instructions for avoiding it**. *Government Charges* are carved out. ⇒ ★★★ **This is
  a different OPERATOR, not a different field: for any charge expressed as a range, Massachusetts requires
  `max()` where every other aggregate jurisdiction takes the configured value.** In this pass's executed
  reference cart it moves the lawful headline to **2780 — +250 over the UK and +550 over California**
  (`Pattern 125`). **Auto-dealer safe harbour** via 940 CMR 5.02/5.03/5.04, and a **June 2026 AG advisory**
  states that listing a doc fee separately from the advertised price does **not** comply even if prominently
  disclosed. ⚠️ One source dates the regulations to February 2024, conflicting with the other sources.
- **The patchwork, and it is growing through 2026.** **Colorado 2026-01-01** (any price shown must be
  accompanied by a total at least as prominent as other pricing detail; government and shipping charges
  excluded) · **Oregon 2026-01-01** · **Connecticut 2026-07-01** (cross-industry) · **Minnesota** and
  **Virginia** reported in force, **dates not established** · **New York S 363 pending**. **NCSL maintains a
  2026 consumer-pricing/junk-fees legislation tracker.** 🔵 **Taxes are excluded almost everywhere; shipping is
  the variable — most states exclude it and one commentator reads Illinois' wording as requiring it.** State
  AGs continued enforcement through 2026, and the **FTC's own 2026 priority on hidden fees went to rental
  housing**, not retail.
- ⇒ 🔴 **THE SECOND INSTANCE, ONE PASS APART, OF A MECHANISM THIS KB NAMED.** Pass 30 recorded the cancellation
  duty created federally, judicially vacated, and re-appearing at state and then city level. **This plane shows
  the same end-state by a different route: no vacatur, the federal rule was simply drafted narrow.** ⇒ **For US
  retail consumer-protection duties the default working assumption should now be that the operative text is a
  state statute, and the federal instrument is either narrower than its press coverage or absent.**
- **Supply:** of the nine on-plane repositories, the deepest US work is `imonroe/fee-clear` (`SB 478` ×72,
  `California` ×114) and it is **a paid SaaS funnel with no licence file**. The broadest is the MIT
  `dragonincjp-droid` auditor, which names `SB 478` ×12 and `940 CMR` ×4 but weights **16 CFR 465 (fake
  reviews) ×66 against 464 ×6**. **Nothing implements the Massachusetts `max()` rule. All US-focused repos are
  0★.**

**AI-retail regional datum for this pass (secondary).** BCG holds that retailers must change operating models
to keep pace; a Business Research Group survey finds adoption surging while retailers **may overestimate
meaningful impact**, with **agentic AI still in early adoption**. Sizing remains irreconcilable: **39.4%
regional share at USD 5.90 B for 2026** against **USD 6.43 B for 2026** from another firm — **the same
definition problem this file flagged at pass 3, pass 29 and pass 30, still unresolved.** eMarketer projects
**AI platforms at 1.5% of US retail e-commerce sales in 2026**. An NRF post (July 2026) flags a federal
**Great American Artificial Intelligence Act** bill plus state-level bills as items to watch. 🟢 **Per pass 30's
retirement I did not spend a search on a North American AI-retail regulatory instrument; the regional sweep
again surfaced none, and the instrument that does bind retail AI here is consumer-protection law — this plane.**

#### Added 2026-12-09 (pass 32) — the product data-carrier & DPP plane in North America: the region standardises the SYMBOLOGY while the EU standardises the IDENTIFIER, and that non-overlap is the region's whole commercial story

🔴 **NO FEDERAL DIGITAL PRODUCT PASSPORT INSTRUMENT WAS FOUND, AND NO STATE DPP LAW WAS FOUND EITHER.** What
exists is battery labelling in California, and it is narrower than the EU duty in scope while being more
specific in one respect that matters to an engineer.

- **13 CCR § 1962.6 (CARB).** Applies to **2026-and-later model-year** zero-emission, plug-in hybrid, hybrid
  and 48-volt hybrid vehicles sold in California, and requires the label's **digital identifier to follow the
  ISO 18004:2015 QR code standard**. The associated data-repository website must be **free to use, require no
  account, and be available in English** with additional languages.
- **SB 615 (Allen), vehicle traction batteries.** Reported as approved by the Governor **20 September 2026**:
  suppliers must place a permanent label on new traction batteries sold in the state **by 1 July 2028**, may
  use a QR code linking to a data repository, and **CARB must adopt implementing regulations by 1 July 2031**.
  ⚠️ **The chaptered text was NOT read; these dates are from bill-tracking summaries (`G32-7`).**
- **CalRecycle battery EPR.** A secondary summary reports a 2025 amendment requiring producers to print a
  barcode or QR code carrying their **EPR registration number** on batteries and equipment. ⚠️ **Not verified
  against the regulation (`G32-7`).**

⇒ ***!!! **THE FINDING THAT SHOULD SHAPE EVERY NORTH AMERICAN PITCH ON THIS PLANE: CALIFORNIA AND THE EU
REGULATE DIFFERENT LAYERS OF THE SAME STICKER. California names **ISO 18004:2015**, the QR SYMBOLOGY standard.
EU Art 77(3) names **ISO/IEC 15459-1 through -6**, the UNIQUE-IDENTIFIER family, and does not mention 18004.
That is not a conflict a lawyer resolves — it is a NON-OVERLAP two engineers must both satisfy, and it is
worse than a conflict, because a team that codes to 18004 has built a well-formed barcode containing an
identifier that conforms to nothing, and will pass a Californian inspection while failing an EU one.*** !!!
📌 **Sell the pair, not either one. The deliverable is "one carrier, two standards, one identifier scheme" and
nobody measured on this plane implements both.**

🔵 **The region's second asymmetry, and it is a timing arbitrage.** California's hard date for the label is
**1 July 2028** and its implementing regulations are due **1 July 2031**; the EU's is **18 February 2027**.
⇒ **A North American manufacturer exporting to the EU must solve this 17 months before its domestic regulator
asks, and 4 years before CARB writes the rules. The EU duty is therefore the forcing function for North
American product-data work, which inverts the usual direction of this KB's regional story.** 🟢 **That is a
genuinely easy sale to make and it needs no speculation about US federal policy: the buyer already has the
deadline, it is simply someone else's.**

⚠️ **RETIRE NOTHING YET, BUT RECORD THE PATTERN: this is the FIFTH consecutive fleet pass in which North
America is NOT the region leading on technical rules** (`legal` pase 31, `financial` c28, `healthcare` c28,
`media` 93, now `retail` 32). **Media pass 93 called for the prior to be retired after four. A fifth
independent industry has now confirmed it.**

#### Added 2026-12-10 (pass 33) — the front-of-pack warning-label plane in North America: the only non-LATAM jurisdiction on earth with a mandatory symbol actually in force, eleven months into it, with exactly one repository and no implementation

**Canada's front-of-package nutrition symbol became mandatory on 2026-01-01.** The transition period closed
2025-12-31; stock manufactured, imported or packaged at retail before 2026-01-01 may be sold through until it
runs out; the **CFIA** has been inspecting against the rules since the start of the year. The symbol is
triggered by **saturated fat, sugars or sodium** measured as a **% of Daily Value against a reference amount** —
reported thresholds of **15 %DV** for most prepackaged foods and **30 %DV** for main dishes, with a lower trigger
for small reference amounts. A product that carries the symbol **loses the right to make certain nutrient-content
and health claims about that nutrient**, which turns a labelling rule into a marketing-claims rule.

🔴 **The entire open-source response, measured 2026-12-10: `"nutrition symbol" Canada` returns ONE repository
on earth** — [simsaran/Canadian-Food-Regulatory-Compliance-Audit](https://github.com/simsaran/Canadian-Food-Regulatory-Compliance-Audit),
**0★, no licence, and it is a compliance *audit* of ten products, not an implementation of anything.**
`"front of package" nutrition` returns **3**, of which two are academic reproducibility bundles
([scofre01/FOPNL_and_Mortality_Risk](https://github.com/scofre01/FOPNL_and_Mortality_Risk),
[annagrummon/NutritionInfoFOPLs_JNO2025](https://github.com/annagrummon/NutritionInfoFOPLs_JNO2025)) and the
third is an Israeli meal planner. A Canadian intake analysis exists at
[labbe-lab/fopl_intakes](https://github.com/labbe-lab/fopl_intakes) (1★, no licence) — **research, not tooling.**

📌 **A mandatory, enforced, nationwide labelling duty with a hard date has produced, in eleven months, zero
adoptable open source.** That is the measurement that refutes pass 8's "deadlines coordinate volunteers" claim
(see `intel/trends.md` §3), and it is the cleanest greenfield in this plane: **the duty is unambiguous, the
regulator is active, and there is nothing to compete with.**

**The United States is still at proposal stage.** The FDA's front-of-pack "Nutrition Info box" is a **proposed
rule**, not a final one, and the agency's separate redefinition of the **"healthy"** claim is final with a
compliance date years out. ⚠️ **The asymmetry is the sales story: a North American retailer or CPG with a
Canadian footprint is ALREADY non-compliant or already paying for manual artwork review, while its US-only
competitor has nothing to do yet.** 🥇 **Sell Canada now and position the US rule as the second phase of the
same parameter service (`P137`) — the denominator differs but the architecture does not.**

##### Opportunities — the enforced-duty greenfield · North America

| Opportunity | Why it is open | What to use |
|---|---|---|
| **Canadian FOP symbol decisioning for a retailer's own-brand range** | Mandatory since 2026-01-01, CFIA inspecting, **one repository on earth and it implements nothing** | `P137` parameter service with Canada as a **Family C** jurisdiction (% Daily Value against a reference amount — not convertible to any LATAM table) |
| **Claim-conflict detection** | A symbol **extinguishes** certain nutrient-content and health claims on the same pack. **No open-source tool found checks a claim against a symbol** | `asifahmad1/fop-claim-validator` has the claim-disqualifier *shape* (unlicensed — read for prior art only); build fresh per `P139` |
| **Dual-market artwork reconciliation, Canada + US** | US rule is proposed, Canada's is in force; a single pack often serves both | `P138` family router; the US becomes a second Family C member when the rule finalises |
| **Reference-amount data supply** | Canada's trigger is **%DV against a reference amount**, so the reference amount is a required input most PIMs do not carry | Flagged as a data-supply gap in the same shape as `P141` — **unmeasured in this KB whether any open dataset carries Canadian reference amounts (`G33-17`)** |

⛔ **UNMEASURED in this region, stated so no later pass reads silence as coverage: no Health Canada or CFIA page
was read** (hosts unreachable, as in every pass); **the 15 %DV / 30 %DV figures are from compliance-vendor
blogs, not the regulation** (`G33-18`); **the FDA proposed rule's own thresholds were not retrieved**; and **no
Canadian or US procurement notice, tender or price was found for this plane.**

#### Added 2026-12-10 (pass 34) — the fiscal-interchange plane in North America: the only region on earth where this duty is VOLUNTARY, which inverts the sales motion from compliance to efficiency

🔴 **The region's defining fact on this plane: there is no federal B2B e-invoicing mandate in the United
States, and none at any level in Canada.** The US model is a **voluntary exchange network run by the
DBNAlliance**, explicitly modelled on Peppol's four-corner design. The only binding requirements are
**procurement**: OMB Memorandum **M-15-19** moved federal agencies to electronic invoicing (largely via the
Treasury **Invoice Processing Platform**), and Canadian **federal suppliers** invoice electronically through
**CanadaBuys**. Sources conflict on how much Peppol is actually used in the US — one describes pilots and
private-sector initiatives, another marks the US as "No" for Peppol — and one source states Canada has **no
Peppol Authority and no national identifier scheme**. 🔴 All secondary (`G34-1`); no OMB, Treasury, CRA or
CanadaBuys page was read.

📌 **THE COMMERCIAL CONSEQUENCE, AND IT IS THE OPPOSITE OF EVERY OTHER REGION ON THIS PLANE.** In LATAM and
EMEA the buyer of this work is a compliance owner with a statutory date. **In North America there is no date, so
there is no compliance buyer** — the work has to be sold to a finance or operations owner on **cost per invoice,
cycle time and exception rate.** ⚠️ **A studio that pitches a US retailer on "e-invoicing compliance" is
pitching a deadline that does not exist, and will lose the room.**

🔵 **Where the region leads instead: the agentic-commerce protocol layer is North-American in origin and is the
most-starred artefact on this whole plane** — `agentic-commerce-protocol` **1,615★ Apache-2.0**,
`visa/trusted-agent-protocol` **228★** (⛔ **no OSI grant**), `forter/trusted-agentic-commerce-protocol`
**180★ MIT**. **So the region that does not regulate the document is the region writing the protocol for who
may create one.**

**Adoption and players** (consultancy/trade sources, directional): most North American retailers use AI in
marketing (**70 %** in one survey), with agentic AI still early; one trade claim of **92 %** of retail marketers
adopting AI carries no methodology and should not be quoted. Amazon, Walmart and Target concentrate US AI
spending; in retail media **Amazon Ads and Walmart Connect capture 89.5 % of incremental spending in 2026**.
Regulatory watch items named but not verified: the **Great American Artificial Intelligence Act**, the
**America's AI Action Plan** executive action, and state-level AI bills.

##### Opportunities — the voluntary-adoption plane · North America

| Opportunity | Why it is open | What to use |
|---|---|---|
| **AP/AR automation sold on unit economics, not compliance** | No mandate means no deadline, but also **no standard imposed** — the client picks. DBNAlliance is Peppol-shaped, so EU tooling transfers | [phax/ph-ubl](https://github.com/phax/ph-ubl) Apache-2.0 + [easybill/e-invoicing](https://github.com/easybill/e-invoicing) MIT. Both permissive, both verified this pass |
| **Agentic checkout pilot on a clean licence footing** | The top-three-by-stars ranking **puts a proprietary Visa notice second**; most teams will not check | `Pattern 146`: ACP (Apache-2.0) + Forter TACP (MIT); read Visa TAP as a spec, never vendor it |
| **Cross-border readiness for US retailers with LATAM or EU operations** | A US parent with a Mexican or Brazilian subsidiary **does** have a hard mandate — in the subsidiary | `Pattern 144` behind a permissive platform; the US entity gets efficiency, the subsidiary gets compliance |
| **GS1/EPCIS event capture for traceability** | `EPCIS` returns **270 repositories** and `EPC GS1 barcode` returns **3** — a thin commons against real FDA/FSMA traceability pressure | [openepcis/openepcis-document-converter](https://github.com/openepcis/openepcis-document-converter) Apache-2.0, grant verified `c3716932c584`/7,717 |

⛔ **UNMEASURED in this region, stated so no later pass reads silence as coverage: no US or Canadian government
host was read** (`G34-1`); **the status of every named US AI bill is unverified**; **no DBNAlliance adoption
figure was retrieved**; and **no North American procurement notice, tender or price was found for this plane.**
#### Pass 35 (2026-12-11) — the restricted-substance retail gate

**The duty, North American shape: a refusal computed at the till in real time.** The US pseudoephedrine regime
(CMEA, 2005) caps sales at **3.6 g/day** and **9 g/30 days**, enforced through **NPLEx**, which issues a
**stop-sale alert** that the seller may not override (Tennessee Code §39-17-431 as reported). A **logbook** —
written or electronic — records product, quantity, purchaser name, address, date, time and signature (Texas
Board of Pharmacy guidance); single packages of **≤ 60 mg** are exempt from the logbook (FDA). Wisconsin and
Pennsylvania statutes both permit a **written-log fallback** when the system is unreachable, and Wisconsin
defines NPLEx as provided **at no charge to the seller or the state**.

**Canada runs two separate regimes and they were not reconciled this pass (`G35-6`).** Health Canada's
**Precursor Control Regulations** (SOR/2002-359) require a dealer with reasonable grounds to suspect diversion
to report **in writing within 72 hours**; a Canada Gazette Part II amendment (SOR/2025-260, 2025-12-17) reports
that such reporting to Health Canada had previously been **voluntary**. Separately, **NRCan**'s Explosives
Regulatory Division publishes guidance **G20-04** on recognising and reporting suspicious precursor
transactions, with reports going to the **RCMP National Security Line** — **guidance, not a binding duty**.

**Opportunity.** 🥇 **The US is the only jurisdiction on earth where this duty is already a real-time
integration, which makes it the only one with a budget line attached.** NPLEx is free to the retailer, so the
sale is **not** the tracking connection — it is everything around it: the **offline fallback** that statute
explicitly contemplates, the **audit trail** proving a stop-sale was honoured, and **multi-state threshold
divergence** for a chain operating across state lines. Measured open-source support: **zero** (`NPLEx` returns
13 repositories and **13 are false**; `meth precursor log` returns 0).

⚠️ **Canada is the weaker half of the region**: a 72-hour written report that was voluntary until recently has
no installed tooling to displace and no urgency to sell against. **Lead with the US; treat Canada as an
extension, and confirm the amendment's effective date before pricing it.**

**Regional AI context (directional, vendor-sourced):** 74 % of consumer & retail CEOs rank AI a top investment
priority (KPMG); one aggregator puts active deployment at **58 % in 2026**, up 16 points YoY. Market-size
estimates for North American retail AI **disagree materially** (≈$5.90 bn regional vs $12.66 bn-by-2031) — quote
the range or neither.

#### Pass 36 (2026-12-11) — the product-identification plane: the most machine-readable identifier estate on earth, governed by a deadline that is not a law

**The opportunity, stated precisely:** North America has near-universal GTIN coverage and the deepest POS
estate, and the date everyone is selling against — **Sunrise 2027** — 🔴 **is not a legal mandate.** It is a
retailer-driven readiness milestone: the goal is that retail POS systems can scan GS1 2D barcodes by **end of
2027**, and GS1 US itself frames it as readiness rather than a requirement to retire linear barcodes. **No US
law requires a particular barcode symbology on a grocery pack.** Vendor material using the word "mandate" is
marketing, and a studio that repeats it will be corrected by the client's own regulatory team.

**Why that makes the engagement better, not worse.** A voluntary milestone with a hard date and no enforcement
produces exactly one reliable artefact: **a claim**. One credible analysis argues the 2027 test is
**self-attested scanner capability**, not installed base of 2D codes on packs. ⇒ **Sell the reconciliation
between the attestation and the live lane** — the client's POS fleet inventory against real scan results, lane
by lane, symbology by symbology — using `gs1/gs1-syntax-engine` (Apache-2.0) as the parser and `Pattern 153`'s
validator. **That is a measurable deliverable with a defensible number at the end of it, and it does not depend
on any regulator acting.**

**The structural constraint to price in:** the identifiers themselves are **licensed, not owned**. A GS1 US
company prefix was listed at **$250 + $50/yr (up to 10 products)** and **$750 + $150/yr (up to 100)** as of
October 2026, and 🔴 **a lapsed prefix can be deactivated and eventually reassigned to another company** ⇒ **a
GTIN is not a stable primary key** (`Pattern 154`). In a region with decades of accumulated product history,
that is a data-migration line item, not a footnote.

⚠️ **Do not name retailers on current evidence (`G36-5`).** The claim that Kroger is the first major US
retailer scanning 2D at checkout is **single-source** from one trade article and could not be corroborated; a
readiness tracker lists Walmart with **no publicly documented production lane**, and Target with **no located
public commitment**. Sell the method, not a logo slide.

#### Added 2026-12-12 (pass 37) — the consumer-review integrity plane in North America: the only region that prices the duty PER VIOLATION, and the figure is one this KB already carries from another plane

**In force since 2024-10-21: 16 CFR Part 465**, the FTC's Consumer Reviews and Testimonials Rule. It reaches
**six** practices, and the two that catch ordinary retailers unawares are not fabrication:

1. fake or **AI-generated** reviews; 2. paying for sentiment-based reviews; 3. 🔴 **undisclosed insider
reviews** (employees, relatives, officers); 4. company-controlled "independent" review sites; 5. 🔴 **review
suppression**; 6. fake social-media indicators.

**Exposure: $53,088 per violation (2026 adjusted; $51,744 when the rule took effect).** 🥇 **This is the same
figure this KB already published five times for ROSCA at pass 30 — independently confirmed here as the FTC's
general civil-penalty maximum, now tied to this plane as well.** ⇒ **Counted per review, a 2,000-review campaign
is a ~$106 m notional ceiling. The arithmetic closes the business case before technology is discussed
(`Pattern 160`).**

**Enforcement trajectory:** FTC staff sent **warning letters to ~10 companies on 2025-12-22** requiring written
confirmation of corrective steps within days; one secondary source reports an **FTC + Illinois attorney general
suit on 2026-05-11** over fabricated five-star listings — ⚠️ **single-source, not for a deck** (`G37-2`).
Private enforcement is also live: **Amazon has sued US companies plus firms in Spain and Italy** to reach
fake-review brokers.

**State layer, measured and thin:** few states legislate reviews specifically; the 2026 state wave is **AI
disclosure**, mostly aimed at one-to-one chatbots. **New York's AI "synthetic performer" advertising-disclosure
duty took effect 2026-06-09.** ⇒ **For retail reviews the operative text is federal, which is unusual in this
KB — most planes here are the reverse.**

**Market context (directional, `G37-12`):** Bain's late-2026 figures put **24% of US consumers using AI for
shopping, up from 19% six months earlier**, but **only 20–25% trust AI to complete a purchase against 50–55%
for research and comparison**, with AI referral traffic **below 1% of retailer traffic**. 🥇 **Reviews are the
substrate of exactly the function consumers DO trust AI for. That is the commercial argument on this plane, and
it does not depend on any agentic-commerce projection.**

**Opportunity.** A **per-violation exposure model** plus the decision-record system of `Pattern 159`, sold to
marketplaces and multi-brand retailers. **Audit the client's own incentive schemes and moderation rules first:
insider reviews and suppression are self-inflicted and are where enforcement actually landed.** 🔴 **Supply
side: there is nothing to integrate — the plane's most-starred repository has 109★ and no licence (`T37-1`).**


#### Added 2026-12-12 (pass 38) — the net-quantity & unit-price plane in North America: the region has no duty to sell, and its pricing anxiety is about ALGORITHMS, not arithmetic

🔴 **There is no federal unit-price mandate in the United States.** The duty exists as a **state and city
patchwork**, and the federal contribution is a **guide, not a rule**: **NIST SP 1181 (2025 edition)**, a
unit-pricing best-practice guide, with package quantity checked under **NIST Handbook 133**. ⇒ **A compliance
pitch has no federal hook to hang on.**

**Meanwhile the region's live regulatory energy is on a completely different pricing question**, and this is
the commercially important fact:

| Development | State |
|---|---|
| Bills on personalized / algorithmic pricing in 2026 | **40+ bills across 24+ states** — already more than all of 2025 |
| **Maryland** | First state to restrict personalized, data-driven pricing **in groceries** |
| **Connecticut** | Restrictions commence **2027-07-01** |
| **New York** | Reported as the only personalized-pricing law **in effect** (source dated March 2026) |
| Also enacted | **California, Connecticut, Maryland, New Jersey** |
| Enforcement | **California AG** surveillance-pricing probe (retail, grocery, hotel) under the CCPA; **House Oversight** inquiry opened March 2026 |
| Industry | **NRF** actively opposing |

⇒ 📌 **THE PITCH IS PRICING EXPLAINABILITY, NOT UNIT PRICING.** The US buyer is worried about *how* the
price was set, not whether the price-per-litre is displayed correctly. Lead with algorithmic
explainability, and keep unit pricing as a **multistate consistency** footnote — a national chain must
satisfy the **strictest** state in which it trades, and that includes shelf tags.

⚠️ **The federal backdrop is unsettled:** the White House's March 2026 AI framework pushes to preempt state
AI laws seen as unduly burdensome. **Do not model a client's roadmap on preemption** — its effect is
untested.

📌 **This region is the mirror image of `media`'s North America finding.** There, the plane's duty was
*constitutionally forbidden* (`Tornillo`) and the deliverable was evidence. Here the duty simply **does not
exist federally** and the deliverable is **explainability for a different duty entirely**. In both cases the
error would be to sell the EU's compliance product into a US account.

#### Added 2026-12-13 (pass 39) — tax determination in North America: >13,000 jurisdictions, no national rate, and the one open engine exists only because a government published the data

🔴 **There is no federal sales tax and no national rate.** The determination is **sub-national by
construction**, and its cardinality is the finding:

| Measure | Figure |
|---|---|
| Sales and use tax jurisdictions | **>13,000** (Avalara, recent) / **>12,000** (most of its own documentation) |
| What counts as a jurisdiction | state, county and municipal **plus special districts** — ambulance, economic-development, school, transportation |
| Single-state examples | Oklahoma **~580** · Texas **~1,500** |
| Jurisdictions enforcing economic nexus | **45** (49 states + DC, less the 4 without sales tax) |
| Most common threshold | **$100,000** — one source puts it at **41 of 46 (89.1%)** |
| Higher thresholds | **California, Texas, New York $500,000** · **Alabama, Mississippi $250,000** |
| Transaction-count tests | **Illinois dropped its 200-transaction test 2026-01-01**; **17 states** had dropped it by 2026-05 |

⚠️ **Marketplace treatment diverges and it changes the threshold maths:** California, Louisiana and the
Alaska Remote Seller Commission **include** marketplace sales in the seller's own threshold; Alabama,
Arizona, Arkansas, Colorado and Illinois **exclude** them. **A client selling through marketplaces has a
different nexus footprint in each column.**

🥇🥇 **THE COMMERCIALLY IMPORTANT FACT: the only qualifying permissive US determination engine is
[`ejosterberg/open-sales-tax`](https://github.com/ejosterberg/open-sales-tax) at 16★ (Apache-2.0), and it
exists only because a government published the data** — free **Streamlined Sales Tax (SST)** content plus
per-state contributor modules. It is **calculation-only by design**: no filing, no remittance.

⇒ 📌 **THE PITCH IS A MANAGED DETERMINATION BOUNDARY, NOT A BUILD.** Against >13,000 jurisdictions, a
studio that proposes to build determination is proposing to become a tax-content vendor. **Sell instead:
the boundary (one pure call), the caching, the audit trail and the conformance suite** — the three or four
things Avalara, Vertex, Sovos, ONESOURCE, Fonoa, Taxually, Stripe Tax and TaxJar do **not** sell you.

🔴 **And this region is where `R101-1` is at its strongest, measured inside the vendor:** Avalara's entire
public GitHub organisation is **7 repositories, max 18★** — four platform connectors, a developer-content
repo last pushed **2022-12-08**, a managed-returns reference app, and
`Avalara/Universal-Tax-Compliance-Standard` (4★, Apache-2.0). **Zero determination logic, zero rate
content.** The vendor will open-source the integration surface *and a standard*, because both multiply the
places its paid answer can be plugged into.

📌 **Contrast with the region's own AI-retail context, which is a different sale entirely:** North American
retail AI adoption is reported as surging with generative ahead of predictive and agentic, and agentic AI
still early; retail media is concentrated, with **Amazon Ads and Walmart Connect taking 89.5% of
incremental spend in 2026**. **Do not bundle the tax-determination pitch with the agentic-commerce pitch** —
the buyer is the CFO's organisation, not the CMO's.

#### Denied-party & export-control screening plane — added 2026-12-13 (pass 40)

**The duty:** *may I sell and ship this item, to this person, at this address, today?* North America is this
plane's home jurisdiction and 🥇 **the only region whose corpus is published without a gate** — which, per
`R40-1`, is why the plane's open tier exists at all.

| Fact | Detail | Confidence |
|---|---|---|
| Corpus formats | OFAC publishes **CSV, fixed-width and three XML standards** (`SDN_ENHANCED.XML`, plus `XML.xsd` / `ADVANCED_XML.xsd` / `ENHANCED_XML.xsd`), with **per-publication delta files** | Medium — ⚠️ **secondary, `G40-1`** |
| Prescribed method | 🔴 **NONE.** Practitioner sources report *"OFAC's regulations do not explicitly require any specific screening regime"* | Medium |
| Liability standard | Civil liability can attach **without knowledge** that a transaction was prohibited; a risk-based programme is **mitigating, not exculpatory** | Medium |
| Civil maximum | ~**$377,700** per violation under IEEPA, or twice the transaction value | 🔴 **LOW — `G40-3`, NOT CITABLE** |
| Retention | **10 years**, up from five, since **March 2025** | 🔴 **LOW — `G40-3`, NOT CITABLE** |
| Also in scope | **Consolidated Screening List** (trade.gov), **DoD 1260H**, **Section 889**, **FCC covered equipment**, **UFLPA entity list** | Medium-high |

⇒ 📌 **THE PITCH IS THRESHOLD GOVERNANCE, NOT A BUILD.** The corpus is free and MIT-consolidated
(`opensanctions`, 900★); the engine is free and Apache-2.0 (`moov-io/watchman`, 532★). **There is nothing
to build and no content to license.** What a US client cannot buy anywhere is **evidence that its threshold
was reasonable on the day it shipped** — because the law names no threshold. Sell `Pattern 179`: a
conformance suite re-run on every list publication, reporting recall on fresh designations, false-positive
rate on a clean book, and latency, each pinned to a list version.

🥇 **This region is where `R40-1` is measured most cleanly, and it inverts pass 39's finding in the same
file.** Pass 39 measured Avalara here: **7 public repos, 18★ max, zero rate content, zero determination
logic** — a vendor whose moat is CONTENT. This pass measured OpenSanctions: **33 public repos, 14 at ≥10★,
every licensed one MIT, including the corpus, the data model, the name-matching primitives, the entity
resolution framework and the matching API** — a vendor whose moat is OPERATION. **Same region, same kind of
duty, opposite open-source posture, and the variable is what the vendor sells.**

⚠️ **Do not bundle this with the region's retail-AI pitch.** North America is reported at **66.83%** of the
2025 Americas AI-retail market value, with generative ahead of predictive and **agentic still early**. The
screening buyer is **trade compliance and the general counsel's organisation**, not the CMO's — and on this
plane the agentic framing is a liability argument, not a growth argument.

#### Added 2026-12-13 (pass 41) — restricted substances: the patchwork IS the product, and six states moved on one day

**The mandate, dated.** PFAS restrictions and reporting duties took effect **2026-01-01** in **Colorado,
Connecticut, Maine, Minnesota, Vermont and Washington**, alongside **Illinois**'s prohibition on specified
products with intentionally added PFAS and **New York**'s children's-product ban. Later in the clock: **New
York's carpet ban from 2026-12-31**, **Washington's annual PFAS reporting due 2027-01-31**, and
**California tightening textiles from 100 → 50 ppm** total organic fluorine. **New Mexico** has a proposed
**PFAS warning-label** rule that would be **broader than any existing state law**; **New Jersey S.1042** was
signed in January 2026 with a delayed schedule. California **Prop 65** covers **900+** chemicals. Importers
of products subject to mandatory safety standards face **electronic certificates of compliance at entry**.

🥇 **The opportunity, and it is specific to this region: nobody is paid to make the patchwork coherent.**
Illinois reaches products whose **container** has intentionally added PFAS — a rule that cannot be evaluated
from a product record at all, only from a **packaging** record. **A determination service that answers
per-state, per-product-category, per-date, over both the product AND its packaging, has no open competitor
and no single commercial product that covers all of it.** Sell the **router** (`compose/patterns.md`
`P187`), not a lookup.

🥇 **Second opportunity — the obligation type differs from EMEA's and that is the whole sale.** North
America's duty is predominantly a **warning label** (Prop 65) and a **state report**; EMEA's is a **filing
to a regulator** (SCIP). **One determination engine, two completely different output artefacts.** A client
pitched a "compliance dashboard" gets neither.

⚠️ **Supply, measured:** the **only** platform-native determination artefact in open source anywhere is
[`TrellisCommerce/magento-proposition-65-compliance`](https://github.com/TrellisCommerce/magento-proposition-65-compliance)
— **3★, MIT** (1,080 B byte-verified) — for **one state's warning rule**. The federal government publishes
substantial code (**7 of the top 10 `comptox` repositories are `USEPA/*`**) but it is **hazard science**, and
🔴 **`USEPA/CompTox-ExpoCast-httk` (32★), `USEPA/CompTox-ToxRefDB` (29★) and `USNISTGOV/NISTPFAS` have NO
licence file at 15 paths × 2 branches.**

🔴 **Citability warning (`G41-3`): Minnesota's reporting deadline is reported as BOTH 2026-07-01 and
2026-09-15 across four sources. Do not put either in a deck.** Same for Connecticut's 2026-07-01
advance-notification date, which rests on a single source.

#### Added 2026-12-13 (pass 42) — tariff classification: the stakes went up and the open supply is the WEAKEST of the four regions

**The clock.** US de minimis was **administratively suspended on 2026-06-24** by two CBP interim final
rules under 19 U.S.C. § 1321; a statutory repeal is reported for **2027-07-01**. ⚠️ **Dates conflict across
sources** (a postal carve-out expiry of **2026-02-28** also appears) — cite the regime, not the date
(`G42-4`). The practical consequence is unambiguous and it is the whole opportunity: **every low-value
parcel now needs a full 10-digit HTS classification**, where previously it needed none.

**Measured open supply: the weakest of the four regions.**

- 🔴 **No permissive repository ≥50★ carries a complete current-year 10-digit US HTS with duty rates.**
  Best found: `checkdutyrates/us-tariff-data` (**1★**), `the-ai-entrepreneur-ai-hub/us-tariff-lookup`
  (**ISC, 1★**), `cefuentes82/onemarket-commerce-intelligence` (**MIT, 2★**).
- 🔴 **`"binding ruling"` = 4 repositories on all of GitHub**, while **CBP CROSS is public domain
  (17 USC 105)** and has **no official bulk API**. The only consolidation is paid: Apify actors and
  `adminglobalcostdata/us-cbp-customs-rulings` (2,456 records, "pay per record").
- The commercial tier is **crowded and swarm-shaped**: Avalara (180+ countries, managed plans adding 260+
  human classifiers), Thomson Reuters ONESOURCE (HS Validator + audit trail), Descartes CustomsInfo
  (rulings + explanatory notes, 190+ countries), WiseTech CargoWise, MIC — plus `htsapi.dev`,
  `ustradestack.ai`, `tariffclassify.ai`, `tariffcalculator2026.com`.

**Opportunity, ranked:**

1. 🥇 **Index the CROSS corpus.** Free, public-domain, legally dispositive reasoning that nobody has
   consolidated openly. Recipe: `compose/patterns.md` **Pattern 190**.
2. 🥇 **Sell the last four digits** (Pattern 191) — the 6-digit level is a free commodity; the 10-digit
   line plus Chapter 99 (Section 301 / IEEPA) surcharges and MPF/HMF is where the value is.
   `opsloft/tariff-resolver` (**MIT, 3★**) is the only permissive artefact found that models Chapter 99 at
   all.
3. **Audit-defence tooling.** ⚠️ **Do NOT quote a penalty figure** — sources give three incompatible
   readings of 19 USC 1592 (`G42-4`).

**Adoption context (secondary, vendor/consultancy):** generative AI is the most-used type among North
American retailers and **agentic AI is still early**; Amazon, Walmart and Target anchor US retail AI, with
Amazon Ads and Walmart Connect reported at **89.5%** of incremental retail-media spend in 2026. Regulatory
drag is rated **mild** relative to talent shortages and legacy integration.

#### Added 2026-12-13 (pass 43) — deforestation-free due diligence: the region with NO mandate publishes most of the world's capability, and consumes none of it

**The duty here: there isn't one.** The US has no EUDR analogue. The **Lacey Act** (as amended 2008)
requires a declaration of species and country of harvest for plant and timber products, but it polices
*illegality at origin*, not *deforestation after a cut-off date*. The **FOREST Act** has been introduced
repeatedly and **never enacted** — searched this pass, still absent.

🥇 **And yet the exposure is real and asymmetric.** EUDR binds anyone **placing goods on the EU market**,
so a US or Canadian retailer or trader exporting to the EU is caught by a regulation its own legislature
never passed. Under the country benchmarking (**Implementing Reg (EU) 2025/1093**) the **US and Canada are
classified LOW RISK** — which means **simplified due diligence** and a **1%** check rate against 3%
standard and 9% high. ⚠️ **Low risk removes the risk-assessment and mitigation steps; it does NOT remove
the geolocation or the due-diligence statement.** That distinction is the entire North American sales
conversation.

🥇🥇 **The regional inversion, and it is the strongest in this KB:** North America has **no mandate** and
supplies **most of the plane's permissive capability** —

| artefact | ★ | licence | origin |
|---|---|---|---|
| `github.com/Climate-Vision/ClimateVision` | **381** | **MIT** | the plane's largest permissive artefact |
| `github.com/wri/gfw` | **323** | **MIT** | World Resources Institute (Washington DC) |
| `github.com/planetlabs/planet-amazon-deforestation` | **68** | **Apache-2.0** | Planet Labs (San Francisco) |

⇒ **The region that owes nothing built the sensing layer; the region that owes everything built a 44★
client.** Capability is published where the engineering is, not where the liability is — the regional form
of `R43-2`.

**Opportunity (North America):** sell **EU-market-access compliance to US exporters**, not EU compliance to
EU importers. The buyer is a US agricultural trader or roaster with no domestic obligation, a low-risk
classification it can exploit, and no idea that 1% inspection still requires plot polygons. ✅ The stack is
`whisp` (MIT) + `TerraTrac-Mobile` (MIT) + a TRACES client; ⚠️ the GEE runtime dependency is the one thing
that will not pass a US enterprise architecture review — **budget for replacing the compute layer.**

⚠️ **Retail-AI context, for sizing only, and the sources conflict:** one report puts North America at
**39.4% share, $5.90bn in 2026**; Mordor Intelligence puts it at **66.83% of 2025 market value**. **Do not
quote a single North American market figure** — the two cannot both be right (`G43-8`).


#### Pass 44 (2026-12-13) — textile fibre-composition labelling: the region that wrote the strictest arithmetic and none of the code

**The duty.** The **Textile Fiber Products Identification Act** and **16 CFR Part 303**. Generic fibre names
from the statutory list; fibres **below 5%** of total fibre weight may **not** be named and collapse to
*"other fiber(s)"*, listed **last**; names and percentages in **descending order of predominance**; a **3%**
manufacturing tolerance against total fibre weight — 🔴 **which does NOT apply where a product is
represented as wholly one fibre.** **Wool and recycled wool must be named with their percentage at any
level, even below 5%.** Care labelling runs separately under **16 CFR Part 423**.

**Supply.** 🔴 **Empty.** `"16 CFR 303"` = **0 repositories**; `textile fiber products identification` =
**0**; `fiber content label apparel` = **0** — the same score as two repository names invented as controls
in the same batch.

**The opportunity, and it is the sharpest on the plane.** 🥇🥇 **The US withholds its tolerance from exactly
the claim the EU grants an allowance on.** A garment at **1.5% stray fibre** is lawfully **"100% cotton"** in
the EU and **misbranded** in the United States. FTC guidance puts civil penalties at **up to $53,088 per
violation** and treats **each mislabelled item as a separate violation** — so a single catalogue-wide
composition string is an exposure multiplier, not a labelling choice. ⚠️ **Penalty figure conflicts:
$53,088 (FTC guidance) vs $51,744 (a secondary 2025 schedule) — cite the range (`G44-2`).** Precedent is
real but old: the FTC's 2015 complaint against Backcountry concerned rayon advertised as *"bamboo"*;
secondary sources report a **$1.3M** J.C. Penney settlement on the same theory, ⚠️ **and report $2.5M and
$3M figures without attaching them to a company or date — do not quote those.**

**Sell:** the **catalogue exposure audit** (`compose/patterns.md` **Pattern 201**) — SQL, a parser and a
lookup table over data the client already owns, reporting `flagged_rows × units × penalty`. It needs no
platform, no ML and no regulator access.

**Wider regional context, measured the same hour:** North America leads AI-in-retail spend — Mordor puts the
Americas AI retail market at **USD 6.43bn in 2026**; a less rigorous source claims a **39.4%** share of
global spend, ⚠️ **uncorroborated.** Generative AI is ahead of predictive and agentic; **agentic is early.**
Mordor rates data-privacy and AI-audit regulation a **~1.3% CAGR drag** and names **retail-specific
data-science talent shortage** the larger constraint. In retail media, **Amazon Ads and Walmart Connect
capture 89.5% of incremental spend in 2026** (EMARKETER). ⚠️ Policy items — the *Great American Artificial
Intelligence Act*, AI Action Plan executive action, state bills — **could not be status-confirmed.**


### Pass 45 — hallmarking: the region with no marking mandate at all, and why that is the easier sale

**The regime (secondary-sourced; `www.ecfr.gov` DNS FAIL, `G45-6`).** 🥇 **The United States does not
require precious-metal articles to be marked.** Marking is voluntary; what is regulated is the **truth of
the claim**:

- **16 CFR Part 23 (FTC Jewelry Guides) § 23.3** — misrepresenting the presence, quantity or karat fineness
  of gold is deceptive. Using "Gold" for an alloy requires a karat designation at least as conspicuous as
  the word; the 2018 revision **removed the minimum karat threshold**, so "9 Karat Gold" is now an
  acceptable marking provided the karat is clearly disclosed.
- **National Gold and Silver Stamping Act, 15 U.S.C. §§ 294–300** — tolerance **3 parts per thousand**
  without solder, **7 parts per thousand** with solder; and **whenever a quality mark is applied, a
  registered trademark or the applier's name must accompany it**.
- ⚠️ **`G45-5`:** several secondary sites give **0.5 karat** as the tolerance. That appears to be the
  pre-1981 figure. **Do not quote a tolerance to a US client from a secondary source.**

**AI-retail context for the region (consultancy and vendor sources, figures conflict).** North American AI
adoption in retail is described as surging while retailers likely **overestimate meaningful impact**;
generative AI is deployed more than predictive or agentic AI, and agentic AI is still early. One tracker
puts active deployment at **58% in 2026**; EMARKETER projects AI platforms at **1.5% of US retail
ecommerce sales in 2026 (≈ $20.9 bn)**. 🔴 **Market-size figures disagree materially — $5.90 bn at a 39.4%
share versus $6.43 bn with North America at 66.83% of 2025 value — and the two sources plainly define the
market differently. Quote neither without naming the definition.** Retail media remains concentrated:
Amazon Ads and Walmart Connect are reported to capture **89.5% of incremental spend in 2026**.
🔴 **No federal AI-specific retail rule located**; the live items are state bills and a federal AI bill in
motion.

**Opportunities, placed.**

1. 🥇 **Claim-substantiation tooling, not marking tooling.** Because the duty attaches to the *claim*, the
   deliverable is an evidence pipeline: listing/label claim extraction, assay-result linkage, and an
   immutable substantiation file per SKU. **This is the single most portable artefact on the plane** — it
   also satisfies the UK's enforcement ask (`compose/patterns.md` **Pattern 205**) and the Mexican posted-
   notice duty.
2. **The trademark-pairing check is a one-day build and nobody ships it.** Any SKU carrying a quality mark
   must also carry a registered trademark or name. A catalogue-wide screen for *quality mark present,
   maker identification absent* is a trivial query against a PIM and a real exposure.
3. ⚠️ **Do not sell a hallmarking compliance product here.** There is no mandate to comply with; a studio
   that pitches one is pitching against the regime. Sell truth-of-claim and cross-border readiness —
   **the same catalogue that is lawful unmarked in the US is unsellable in a covered Indian district.**

### Pass 46 — warranty terms: the region with a closed two-value vocabulary, two thresholds that are not the same number, and a measured zero

**The duty (secondary — no primary source readable, `G46-7`).** The Magnuson-Moss Warranty Act,
**15 U.S.C. §§ 2301–2312**, 1975. **§ 2303** requires a written warranty on a consumer product costing more
than **$10** to be **designated `Full` or `Limited`** — 🥇 **a closed two-value statutory vocabulary, the
cleanest field definition on this plane.** *Full* means the warranty meets the federal minimum standards of
**§ 2304**. Separately, **16 CFR 701.3** requires a warrantor on a product costing more than **$15** to
disclose enumerated terms *"clearly and conspicuously… in a single document in simple terms."*
🔴 **$10 and $15 come from different provisions and must never be merged** (`compose/patterns.md`
**Pattern 210**).

**Enforced, actively, and the disclosure rule is part of it.** FTC and DOJ enforce; private and class
actions follow. The **June 2022** actions against **Harley-Davidson** and **MWE Investments** (Westinghouse
generators), and the **July 2022** action against **Weber**, were finalised in **October 2022** and turned
on the **§ 2302(c) anti-tying** prohibition. 🥇 **Harley-Davidson also drew a Disclosure Rule violation for
scattering warranty terms across several documents rather than one** — i.e. 701.3's *single document*
requirement is independently enforced. The final orders **prescribed corrective wording**, to the effect
that *using third-party parts will not void this warranty*. On **2026-07-03** the FTC warned eight further
companies, three of them over *"warranty void if removed"* stickers.

**🔴 And the open tier is a measured zero dressed as a one.** `magnuson-moss warranty` returns **exactly
one repository in all of GitHub** — and the farm gate disqualified it (`intel/trends.md` §9). `magnuson
moss` returns **4**, of which **three are NFL roster files**, because Magnuson and Moss are surnames
(`R46-3`). **Fifty-one years of an enforced, uncontested, precisely specified disclosure duty has produced
no open implementation.**

**🥇 The opportunity, and it is a cross-sell rather than a compliance sale.** The duty has **no clock**, so
nobody is buying compliance for its own sake. What *does* have a clock is **right to repair**: the state
patchwork grew from **7 to 13 enacted statutes** by July 2026, with Washington effective **2026-01-01**,
Connecticut **2026-07-01** and Texas **2026-09-01** (devices ≥ **$50** net wholesale). Counsel advises that
denying a claim without demonstrable damage from an unauthorised part creates **Magnuson-Moss exposure**.
⇒ 🥇 **Sell the warranty-text audit as the compliance deliverable of a right-to-repair engagement.** The
clocked duty pays for the clockless one — which is `R46-1` turned into a sales motion.

#### Allergen declaration — pass 47 (region: North America)

🥇 **The live clock on this plane is American, it is five months old, and it is the only clock that recruited
any code.** **California SB 68, the Allergen Disclosure for Dining Experiences (ADDE) Act**, effective
**2026-07-01**: first-in-the-nation; binds **restaurant chains with 20 or more California locations** offering
substantially the same menu items; covers the **nine** major allergens (milk, eggs, peanuts, tree nuts, fish,
shellfish, wheat, soy, sesame); disclosure **on the menu, adjacent to each item, or digitally via QR —
digital only if a non-digital alternative (chart, grid, booklet) is also offered**; **excludes** compact mobile
food operations and non-permanent facilities; enforced by **CDPH** and local health agencies.

**The federal layer, by contrast, is two decades old and recruited nothing.** **FALCPA** (2004, compliance
**2006-01-01**) set the eight major allergens; the **FASTER Act** (signed April 2021) added **sesame as the
ninth from 2023-01-01**. ⚠️ **FDA's stock-in-commerce position is a compliance trap worth knowing:** food
already in interstate commerce before 2023, *including product on retail shelves*, **need not be removed or
relabelled** — so unlabelled-for-sesame stock was lawfully saleable indefinitely.

**The state wave is the forward-looking asset.** Allergen menu-labelling bills are reported moving in
**Maryland, New Jersey, Illinois, Ohio, Missouri, New York and Michigan**. New Jersey **S3394** (introduced
**2026-02-09**, Senate Health committee; companion **A4826**) would require written notice of major allergens
per menu item, in type **at least as prominent as the item's name or price**, via menu, chart/booklet, or QR.
🔴 **Its first reprint adds a safe harbour: signage reading "Please ask a store associate for allergen
information" may satisfy the duty.** New Jersey already requires (2019) an allergen-awareness sign and
manager training.

**Supply, measured 2026-12-13.** `"major food allergen"` — the statutory term itself — returns **0
repositories**. `FALCPA` returns **3**, one of which is an **Atari Falcon palette demo**
([PeyloW/falcpal](https://github.com/PeyloW/falcpal), MIT). The two artefacts that do exist were created
**+5 and +8 days after SB 68 took effect**: [Technika11y/allergen-validator](https://github.com/Technika11y/allergen-validator)
(Apache-2.0, FALCPA Big-9 determination, SARIF 2.1.0 output, **pre-alpha**) and
[Zrizvi28/Allergen-Information-Infrastructure](https://github.com/Zrizvi28/Allergen-Information-Infrastructure)
(MIT, *"Supporting NJ S3394"*). **Both at 0★.**

**Opportunity (North America).** 🥇 **This is the one region where the duty's shape matches Globant's client
shape.** SB 68 binds **20+ location chains** — i.e. enterprise QSR and grocery-foodservice, not single sites.
The deliverable is a **menu-item → allergen determination service with an evidence trail**, sellable on three
grounds no competitor currently combines: (1) the only open determination engine is **pre-alpha and
US-complete but EU-partial**, so hardening it is a bounded, ~weeks-scale piece of work on an Apache-2.0 base;
(2) SARIF output means allergen violations can be surfaced in **existing CI/code-scanning dashboards**, which
is a genuinely novel compliance-ops angle; (3) the **multi-state divergence** (nine allergens in California,
prominence rules in New Jersey, safe harbours that may or may not survive) makes a **per-state rule router**
the durable asset rather than any one implementation. ⚠️ **Price the safe-harbour risk explicitly:** if the
NJ-style "ask an associate" carve-out spreads, the labelling product collapses into a training product.

#### Pass 48 — cosmetic safety: the only judgement limb on earth with NO clock, and its own statutory phrase is unclaimed

**Region: North America.** The same two-limb shape as EMEA, under a different statute: a
**facility-registration and product-listing** limb (emit prescribed records) and a **safety-substantiation**
limb (form an assessment).

**Measured state of the open tier: 0 permissive on-plane repositories on the judgement limb.** The statute's
own phrase, `"safety substantiation"`, returns **exactly one repository in all of GitHub — and it is
aerospace** (Markov analysis for ARP4761A/ED-135, GPL-3.0). The short name of the statute returns **71
repositories**, of which **zero** are on-plane: the top row is a video-restoration method from an AAAI 2027
paper, the rest are Ruby training courses, a 3D device-mockup tool and a French-language politics repo. 🔴 **A
buyer searching the statute's name finds a +14.2× overcount of pure noise.**

**Why this region is the sharpest case for `R46-1` and `R48-1` together.** Registration and listing have
hard mechanics — enforcement since **2024-07-01**, biennial facility renewal on each facility's own
anniversary, annual listing updates, 60 days to register a new facility, 120 days to list a new product.
The substantiation duty has **no filing, no format and no deadline**: the expectation is simply that adequate
substantiation exists. And the manufacturing-practice rule that would have added mechanics is **overdue**.
🥇 **No artefact, no reader, no clock — and therefore no code. North America is the control that shows the
emptiness is not a European artefact.**

**Opportunity, stated as what can actually be sold here.**

1. 🥇 **Substantiation readiness as an evidence problem, not a filing problem.** Because nothing is filed,
   the client's exposure is entirely *what they can produce when asked*. Sell dossier assembly, versioning
   and citation integrity (`Pattern 216`) — the deliverable is an audit trail, and the buying trigger is an
   enforcement letter, not a deadline.
2. **Registration/listing lifecycle automation** is the clocked, unglamorous, sellable half: anniversary-based
   renewals across a portfolio of facilities and an annual listing refresh are exactly the work that falls
   through the cracks of a PIM.
3. ⚠️ **Do not sell an "automated safety assessment" into this region.** The duty names adequacy, not a
   method; a tool that outputs a conclusion creates the liability it claims to reduce.

**Wider regional context for the same engagement.** North America leads AI-retail spend (one estimate puts
the regional AI-retail market at **USD 5.9–6.4 bn in 2026**, ~39% share; another projects AI platforms at
**1.5% of US retail e-commerce, USD 20.9 bn**), and ad spend is concentrated — two retail-media platforms
captured **89.5% of incremental spend in 2026**. ⚠️ **Regulatory picture is fragmented and moving at state
level**, with federal AI legislation and executive action in flux; data-privacy and AI-audit rules are
already cited as a growth restraint. **Treat the AI-governance layer as per-state, not national.**
### EMEA

- ⏰ **Hardest deadline in any region, and it is 11 days away.** EU AI Act **Article 50** transparency
  duties have applied since **2 August 2026**, and systems already on the market before that date have a
  transitional compliance deadline of **2 December 2026**. Any retailer running AI chatbots, generative
  product imagery or synthetic marketing at EU customers must disclose and label it.
- Note the counter-reading, and carry both: some analyses argue direct obligations fall on whoever *places
  an AI system on the market*, which is rarely a pure online retailer. The Digital Omnibus on AI also
  **postponed several high-risk deadlines to Dec 2027 / Aug 2028**. Article 50 labelling is the near-term
  certainty; high-risk classification is not.
- **The adoption-to-value gap is the sales story:** Retail Economics reports **95% of European retailers
  using or testing AI in marketing/e-commerce, but only 5% achieving scalable ROI**. That 90-point gap is
  precisely a delivery-partner opportunity.
- Platform fit: Shopware (DACH), PrestaShop (France/Southern Europe) — both covered in
  `verticals/solutions.md` with verified licences. GDPR stacks **on top of** the AI Act; neither replaces
  the other.

#### Product-data plane — added 2026-11-22

EMEA is the only region where product data is a **legal** obligation rather than a commercial advantage,
and it has the densest calendar of any region in this KB:

| Date | Instrument | What it does | Confidence |
|---|---|---|---|
| **2026-08-02** (in force) | EU AI Act Art. 50 | Shoppers must be able to tell they are talking to an AI; AI-generated/altered product imagery carries labelling duties. Allegro has required sellers to label such images since Aug 2026. | High |
| **2026-12-02** (10 days after this pass) | EU AI Act Art. 50 | Transitional deadline — **providers must mark AI outputs in a machine-readable format**. | High |
| **2026-08-12** (applies) | PPWR (in force 2025-02-11) | Harmonised packaging labelling, and in some cases a **QR code or standardised digital data carrier**. **PPWR does not itself mandate a DPP** — that comes from ESPR. | High |
| **2026-12-09** | Product Liability Directive | Transposition deadline; extends liability concepts to software and digital products. | Medium |
| **2026-12-30** | EUDR | Deforestation due diligence applies to retailers importing cocoa, coffee, wood or paper **themselves**; micro and small enterprises **2027-06-30**. | Medium-high |
| **2027-02-18** | Batteries Regulation | Battery passport — **the one DPP date that is consistent across every source**. | High |
| 2027 (indicative) | ESPR delegated acts | Iron & steel indicative Q4 2026; **textiles, tyres, aluminium 2027** (one source narrows to Q3–Q4 2027). Acts generally allow ≥18 months before application, so textile compliance lands ~2028–2029. | Low on dates |
| **Already in force (2026-07-19)** | ESPR destruction ban | Destroying unsold clothing is prohibited for large companies. Delegated Regulation **(EU) 2026/296** covers derogations. | Medium |

- **As of November 2026 no ESPR product-group delegated act has been adopted.** Every DPP platform in
  `verticals/solutions.md` is therefore building against a moving target, and any vendor promising
  "DPP compliance" today is selling a bet. The honest pitch is the *prerequisite* work: identifiers,
  attribute completeness, data carriers.
- **Opportunity:** a **single data-carrier programme** that satisfies PPWR labelling, the battery passport,
  EUDR traceability and Sunrise 2027 at once, built on `gs1/GS1_DigitalLink_Resolver_CE` (Apache-2.0) plus
  an EPCIS 2.0 event store (`openepcis/epcis-repository-ce`, Apache-2.0). One identifier programme, four
  compliance budgets. This is the single most fundable retail engagement in the region.
- ⚠️ **Informed gap:** this pass found **no credible EMEA retail AI-adoption rate**. Searching EMEA
  returned compliance detail and essentially nothing on adoption. Yesterday's Retail Economics figure (95%
  of EU retailers using or testing AI vs only 5% at scalable ROI) remains the KB's only datapoint and was
  not re-confirmed today.


#### Added 2026-11-22 (pass 2) — the store plane in EMEA: the mandate is live, and it already passed

**France's e-invoicing mandate went live on 1 September 2026 — 82 days before this pass.** This is the
first EMEA deadline in this KB that is in the *past* rather than the future, and the engagement shape
changes accordingly: the question is no longer readiness, it is remediation.

- **What applies now.** From 1 September 2026 **every VAT-registered business must be able to receive**
  structured e-invoices; **large enterprises and ETIs (mid-caps) must also issue** them and meet
  e-reporting obligations. **SMEs and micro-enterprises have until 1 September 2027 to begin issuing** —
  so the near-term pipeline is SME readiness against a known date.
- **Enforcement is genuinely contested and should be presented as such.** One source states DGFiP will not
  automatically sanction businesses with documented, good-faith implementation problems, and that the
  1 September obligation itself has not been suspended. Another states flatly that **there is no grace
  period in law**. Both can be true — administrative forbearance is not a legal grace period — and a client
  should be told which one they are relying on.
- **France designated DGFiP as the national Peppol Authority in July 2025**, which is why Peppol capability
  and French compliance are now the same engineering problem.
- **Other national rollouts, single-sourced and flagged as such:** Belgium's mandate from **1 January
  2026** and Poland's KSeF large-taxpayer phase from **1 February 2026** come from one timeline source and
  were not confirmed against the Belgian or Polish tax authorities.
- **The horizon is ViDA: 1 July 2030**, when all intra-EU B2B and B2G invoices must be structured
  e-invoices in **EN 16931** format, with Peppol as one route to comply.

**The EU AI Act date that is still imminent.** Article 50 transparency obligations have been in force since
2026-08-02 with a **transitional deadline of 2026-12-02 for systems already on the market — 10 days after
this pass.** The Digital Omnibus postponed the *high-risk* duties to December 2027 / August 2028, so
**Art. 50 labelling is the near-term certainty and high-risk classification is not** — the same reading as
cycle 8, now 10 days from the date rather than 11.

**A claim this pass refuses to carry.** A vendor source states that Germany's 2027 B2B rules include
"**e-Kasa** fiscalisation for B2C retail (aggregated under €3K)". **Recorded as not verified and probably
conflated:** *e-Kasa* is the **Slovak** fiscal-receipt system; Germany's POS fiscalisation regime is
KassenSichV/TSE. Do not put this in a German retail proposal without checking the Bundesfinanzministerium
directly. (Flagged because the €3K aggregation threshold is plausible enough to be repeated.)

**Opportunity, and it is a licence-literacy opportunity.** The reference open-source Peppol Access Point,
`OxalisCommunity/oxalis`, is **EUPL-1.1 or later** — declared in a file called `COPYRIGHT`, invisible to
every SPDX field, badge and source-tree SBOM scan, and reported as `NOASSERTION` by the GitHub API (see
`repos/foundations.md`). EUPL treats *communicating the work* as distribution, so **hosting an access point
as a managed service can trigger source provision much as AGPL would.** Very few delivery partners know
this. Arriving at an EMEA e-invoicing conversation able to explain it — and to offer the Apache-2.0
alternative, `phax/phase4`, which is also the *maintained* one (pushed 2026-11-18 vs Oxalis 2026-04-16) —
is a differentiator that costs nothing to acquire. Carried from cycle 8 and still the strongest EMEA
argument: **Retail Economics reports 95% of EU retailers using or testing AI but only 5% at scalable ROI**
— a 90-point gap that argues for a delivery partner over another pilot.
#### Added 2026-11-22 (pass 3) — retail media in EMEA: AI-generated ad creative is now a labelling problem

EMEA remains the region where the deadlines are real and dated, and this pass
**corrects the scope of the date cycle 8 recorded.**

**EU AI Act Article 50 — the precise shape, because the imprecise version
misleads.** Article 50 transparency obligations have been **in force since
2026-08-02** and were not postponed by the Digital Omnibus (which moved
high-risk duties to Dec 2027 / Aug 2028). Then:

- **2026-12-02** — *ten days after this pass* — is **narrower than "systems
  already on the market must comply"**. It binds **providers of systems that
  generate synthetic content** and were placed on the market before
  2026-08-02, and it covers **Article 50(2) in full: machine-readable marking
  and detectability.**
- It does **not** bind deployers, does **not** cover systems that do not
  generate synthetic content, and does **not** extend to paragraphs 1, 3 and 4
  — **those already apply.**
- **2027-02-02** — providers must implement an interoperability solution for
  watermark detection.

**Why this lands squarely on retail media:** AI-generated **ad creative is
synthetic content**. A retailer whose media network generates creative,
product imagery or virtual models with AI is inside Article 50, and the
machine-readable-marking duty falls on the **provider** of the generation
system while the retailer **deploying** it is already bound by paragraphs 1, 3
and 4. In practice the retailer owns the problem either way, because it is the
one putting the creative in front of a consumer. `compose/patterns.md`
Pattern 17 is the gate that implements this.

**Market and readiness:**

- **95% of European retailers use or test AI** in marketing and e-commerce
  while **only ~5% report scalable ROI** (Retail Economics, via Retail Insight
  Network) — the same ~90-point delivery gap cycle 8 recorded, now confirmed a
  second time from the same lineage of source.
- **McKinsey: €240–320B** of value across European retail over five years from
  end-to-end AI transformation.
- **Deloitte: 56% of European consumers have used AI to shop at least once**
  (n=13,500 across 15 countries), reaching 50% in roughly 18 months — **faster
  than e-commerce or smartphones did.**
- Deloitte expects retail media networks to become central to retailer revenue,
  including expansion into **non-endemic advertising** (selling ad space to
  brands that do not sell in the store).

**⚠️ Informed gap, explicitly not dressed up.** This pass searched for the
**DSA obligations on designated VLOP retail marketplaces** — in particular the
public advertisement repository duty, which would bite directly on large
marketplace retail media — and **could not confirm any of it from the results
returned.** The direction is plausible and commercially important; it is
**unverified here and must not be quoted** until a primary source (the DSA text
and the Commission's VLOP designation list) is read. Recorded as the first
thing a retail media pass in EMEA should close.

#### Added 2026-11-23 — returns & recovery in EMEA: the mandate is live, it is typed, and the code is zero

This is the strongest single finding of this pass. **EMEA is the only region
where the disposition decision is a legal obligation rather than a cost
trade-off, that obligation is already in force, and there is no open-source
implementation of it anywhere on GitHub.**

**ESPR Article 25 — the destruction ban, in force since 19 July 2026.** Under
Article 25 of **Regulation (EU) 2024/1781** (ESPR), large companies are barred
from destroying unsold apparel, clothing accessories and footwear. Reported
details, consistent across several compliance and law-firm sources:

- **Applies from 19 July 2026** for large companies; **medium-sized companies
  from 2030**; **micro and small enterprises exempt** from both the destruction
  ban and the disclosure obligations.
- Implementing measures adopted **February 2026**; derogations set out in
  **Delegated Regulation (EU) 2026/296** — reported to cover dangerous
  products, products legally non-compliant and unfit for purpose, and goods
  proven to infringe IP rights.
- There is a **disclosure obligation** on unsold products alongside the ban.
- The EU's own rationale cites **4–9% of unsold textiles destroyed each year**
  in Europe before ever being worn.
- **Stricter national rules may still apply**, notably **France's AGEC law**.

**The engineering consequence, and it is the detail that makes this a build.**
Sources are explicit that **recycling an unsold garment counts as destruction,
while preparing it for reuse does not**. That single line converts disposition
from a cost ranking into a **legally typed decision tree**: `reuse` and
`repair` are lawful outcomes, `recycle` and `destroy` are the restricted ones
requiring a derogation and a record. A disposition engine for EMEA is therefore
not an optimiser with a compliance report bolted on — the legal type *is* the
primary output, and the cost ranking runs inside it.

And per `repos/foundations.md` → Step 5: `disposition engine` returns **22
repositories worldwide, zero of them relevant**, and
`extended producer responsibility` returns **24 repositories, maximum 1 star**.
A live, dated, pan-EU obligation on large companies has attracted essentially
no open-source implementation. That is the clearest obligation-without-code
result in this knowledge base.

**Right to Repair — Directive (EU) 2024/1799, applying since 31 July 2026.**
Adopted 13 June 2024; Member States had to transpose and apply from **31 July
2026** (EUR-Lex consolidated text carries that date). Further reported detail:

- Transposition is **fragmented**: repair.eu reported around 30 July 2026 that
  only *a handful* of Member States had formally notified completion. Ireland
  did transpose on time, via the European Union (Common Rules Promoting the
  Repair of Goods) (No. 2) Regulations 2026.
- The **European online repair platform** is due by **31 July 2027**; Member
  States must notify at least one repair-promotion measure (e.g. repair
  vouchers) by **31 July 2029**.
- **Commission Delegated Directive (EU) 2026/74** (12 January 2026) added
  domestic local space heaters to Annex II from 31 July 2026.
- A caution worth repeating to clients: the directive does **not** create a
  right to repair every broken product — scope is set by Annex II.

**Two further dates landing in the same window:** the **PPWR** (packaging and
packaging waste) began applying **12 August 2026**, and the **EU AI Act's**
transparency provisions for AI-generated/manipulated content from **2 August
2026** — the latter already recorded in this KB from the retail-media pass. A
revision of the Consumer Protection Cooperation Regulation is expected **Q4
2026**.

**Adoption, and the gap that funds this work.** Retail Economics data
(reported June 2026) has **95% of European retailers using or testing AI in
marketing and e-commerce while only 5% report achieving scalable return on
investment** — a 19:1 ratio between experimentation and realised value. KPMG's
regional survey has the share of organisations expecting to scale AI use cases
rising 29% (2024) → 42% (2025) → **74% (2026)**. Deloitte reports **56% of
European consumers** have used AI to shop at least once.

**The one measured outcome in this plane, and it is European.** Zalando
attributes about **a fifth of its recent revenue growth** to AI-driven
personalisation **and reports cutting its return rate by 7%**. This is the only
quantified AI-reduces-returns result found in the entire pass, in any region —
and note what it implies: the return was prevented at the *recommendation*
step, which is the one step of the reverse flow that is already well equipped.

**Opportunities — EMEA**

- **The ESPR Article 25 disposition evidence engine. This is the flagship of
  the pass.** The obligation is live, it is typed (reuse ≠ recycling), it
  carries a disclosure duty, derogations must be justified per unit, and the
  open-source floor is literally zero. Assemble it from Apache KIE + anomalib +
  a DPP record — see Pattern 18.
- **A per-Member-State policy engine, not a single compliance mode.** Because
  transposition of the repair directive is fragmented and France's AGEC is
  stricter than ESPR, the sellable asset is the **jurisdiction matrix** — the
  same conclusion this KB reached for APAC in the media pass and for
  fiscalisation in the store pass.
- **Repair-management for consumer goods.** A dated EU duty since 31 July 2026
  with **no open-source platform in existence** (`right to repair` on GitHub
  returns automotive tooling). Odoo's `Repairs` app is the only credible
  starting point; see `verticals/solutions.md`.
- **Returns prevention as the proven play.** Zalando's 7% is the number to
  lead with, and it is reachable with the recommendation/personalisation stack
  this KB already documents — not with the empty fit-prediction layer.

#### Added 2026-11-23 (pass 5) — the price plane in EMEA: **what the reference price was**, and the only region with code

**The legal object here is the *reference* price** — the number a discount is
measured against. EMEA is the only region where the price duty has an existing,
well-defined computational form, and consequently the only region where
**open-source code implementing a pricing duty exists at all**.

| Instrument | Status / date | Duty |
|---|---|---|
| Omnibus Directive prior-price rule | In force | A announced reduction must be measured against the **lowest price of the preceding 30 days**. Member-state variation matters: **Poland did not adopt art. 6a(5)**, so each step of a gradual reduction is measured on its own. |
| Price Indication Directive — unit pricing | In force | Net quantity, unit, drained weight, defined exemptions, deposit handling. |
| Personalised-pricing disclosure | In force **since 2022** | Traders must indicate when a price was personalised by automated decision-making — **without** having to explain how it was calculated. |
| **Digital Fairness Act — proposal published 2026-11-11** | **Draft, 12 days old at this pass** | Would **repeal the Unfair Commercial Practices Directive**. Restricts misleading savings claims: a crossed-out price or percentage saving may not be based on an estimated or recommended price (RRP) as though it were a real prior price. Personalised pricing **prohibited where reasonably likely to harm minors or vulnerable consumers** — explicitly *not* a general ban, and *not* a ban on demand-responsive dynamic pricing. |
| DFA **Article 26** — AI shopping agents | Draft | Covers a retailer's own shopping assistant **and** independent agents buying across merchants. Consumers may set criteria for agent purchases, **including a maximum price**. Remedies include compensation, price reduction or contract termination. |

> **Article 26 is the first regulation found in any industry in this KB that
> writes a *price constraint set by the consumer* into the agent's contract.**
> A max-price mandate is not a prompt instruction — it is a term the merchant
> must honour. Every agentic-commerce build in this KB (ACP, UCP, AP2 — pass 1)
> acquires a hard constraint-checking requirement in EMEA if the DFA passes in
> this shape. Draft status flagged: this is a proposal, and law-firm commentary
> is the only source reachable from this session.

**The code, and it is one repo.**
[zanreal-labs/medusa-consumer-compliance](https://github.com/zanreal-labs/medusa-consumer-compliance)
(MIT, 0★, pushed 2026-11-22) implements the Omnibus reference price, unit prices,
GPSR, the withdrawal function of Directive (EU) 2023/2673, and the reviews and
personalised-pricing disclosures. Its design is the part worth copying even
outside Medusa: it **records every price a customer could see** per variant and
pricing context (region, currency, price lists and their schedules), from product
events plus an hourly sweep plus on-demand backfill; it **never edits a recorded
price**; it keeps **≥400 days**; and it **warns when the history is incomplete or
when a "reduced" price is not actually below the reference**. It encodes the
Polish specifics — gradual reductions, goods on offer under 30 days, perishables,
relaunch after a break, the label UOKiK expects — and documents the legal basis
of each rule with sources and dates in `docs/legal.en.mdx`.

**Opportunity, placed.** Two, and they are different sales.
1. **The compliance ledger as a product.** One MIT plugin for one platform in two
   languages is not coverage of a 27-member-state duty. The same engine for
   Saleor, Odoo, Shopware, Spree, Bagisto — plus the member-state matrix — is a
   real, dated, unserved gap, and the DFA's RRP restriction widens it.
2. **Agent price-constraint enforcement (DFA Art. 26).** Nothing in the protocol
   layer this KB tracks enforces a consumer-set maximum price. That is a
   buildable, EMEA-specific component with a named legal driver.

**Market context, provenance flagged.** Retail Economics' figure carried in this
KB from cycle 8 — **95% of EU retailers using or testing AI vs only 5% at
scalable ROI** — is the backdrop: the constraint is delivery capability, not
interest.

#### Added 2026-11-23 (pass 6) — the fulfilment plane

**EMEA has the hardest date on this plane and it is nine days away.**

The **EU Platform Work Directive (2024/2831) transposition deadline is 2 December 2026.** The
Commission declined to move it. As of mid-November 2026 many Member States had not finalised
legislation: Sweden reportedly paused transposition while seeking renegotiation, Hungary had not
started, and France, the Netherlands and Denmark were reportedly targeting 1 January 2027. **Plan for
a patchwork, not a single regime** — the directive's own review of intermediaries and subcontracting
is not due until December 2029.

The Directive's algorithmic-management provisions land directly on last-mile delivery: transparency
about automated systems that assign work and affect pay, and human review of automated decisions.
This is the *same* obligation NYC is enforcing from January 2027 and the *same* thing Brazilian
couriers are demanding (see LATAM below) — three regions, three legal instruments, one engineering
requirement.

**The second EMEA date, and vendors routinely conflate the two instruments:**

| Instrument | What it is | Who it binds | Date |
|---|---|---|---|
| **eFTI** (Reg. (EU) 2020/1056) | Regulatory freight information shared with *authorities* (B2A) | **Authorities must accept** data from certified eFTI platforms | **9 July 2027** |
| **eCMR** | The electronic consignment note, evidence of the *contract of carriage* (B2B) | Businesses, by agreement | Voluntary; industry commentary puts de facto adoption around 2029 |

Use of eFTI is **voluntary for businesses** — 9 July 2027 is an *authority acceptance* date, not a
corporate deadline. Trade press frequently cites 2026 as "the turning point"; the Commission's own
page does not. Treat any proposal built on a 2026 eFTI mandate as mis-sourced.

**Adoption:** McKinsey estimates €240–320bn of value available across European retail over five
years; a global TCS study puts autonomous decision-making at only 24% of retailers. Both are
consultancy figures — directional, not measured.

**Opportunity:** *the compliant dispatch engine*. A permissive routing core (OR-Tools or VROOM with
OSRM/Photon, all Apache/BSD/MIT) joined to an explanation layer that records why each courier got
each job, retains the human-review path, and can produce a per-decision record under whichever
national transposition applies. The routing half is free and solved; the compliance half is the
billable, defensible part — and it is where the open-source floor stops.

**Honest gap:** no EU-level delivery-labour *case law* and no finalised national transposition text
were read in this pass. The 2 December 2026 deadline and the 9 July 2027 eFTI date are well
sourced; the shape of any specific country's implementation is not yet knowable.

#### Added 2026-11-26 (pass 7) — the merchandise planning, buying & trade-funds plane

**The only region where the buying decision carries a statutory explainability hook.** The EU AI Act is
the one real regulatory driver found in any region this pass. Sources disagree on scope and timing —
transparency obligations for AI-generated and AI-manipulated content from **August 2026**, and key
provisions enforced from **2 August 2026** — so *verify against the official text before quoting dates to
a client*. The strategic point survives the date ambiguity: in EMEA, an automated assortment or
allocation decision is the kind of thing a retailer may have to explain, which turns an auditable
open-to-buy ledger from good practice into an asset.

**Value and adoption.** McKinsey estimates end-to-end AI transformation could unlock **€240–320 billion**
across European retail over five years — its own research, and a projection rather than a measured
outcome, so quote it as a frame and not a forecast. Against that, a TCS study found only **24% currently
use AI for autonomous decision-making**. Adoption is bifurcating: larger retailers with real data
infrastructure are moving from pilots into pricing, forecasting and customer experience, while smaller
firms stall on systems integration and investment capacity — which is precisely the segment that cannot
buy Oracle MFP or RELEX and for which an open planning spine is the only route.

**Why the open-source angle lands here specifically.** `frePPLe/frepple` is a European project (frePPLe
bv) with an MIT core, and ERPNext/OFBiz cover the merchandise-master substrate. For a mid-market European
retailer the assembly in `compose/patterns.md` Pattern 30 is not a cost play — it is the *only* way to
get an auditable buy at all.

**Named players:** Manhattan Associates, TTEC Digital, Kaspi.kz (its Kasper assistant), with McKinsey,
Deloitte, KPMG, NVIDIA and TCS as the advisory layer, and NRF Europe and the World Retail Congress as the
venues where this gets discussed.


#### Added 2026-11-28 (pass 8) — fresh & perishable: EUDR is 32 days away and it held

**The date, confirmed against the Commission's own environment page rather than trade press:** the EU
Deforestation Regulation (EU) 2023/1115 applies to **large and medium operators and traders from
2026-12-30 — 32 days after this measurement** — to **small operators from 2027-06-30**, and to products
newly added by Delegated Act from **2027-12-30**. Council and Parliament adopted the revision on
**2025-12-18**. The Commission published its **simplification review on 2026-05-04**: the application date
for large and medium companies was **kept**, and the **fundamental architecture of the EUDR is unchanged**.
As of October 2026 trade coverage reads further simplification as unlikely while not ruling it out.

**This has survived two delays and a simplification review. Plan for it, not around it.** It covers cattle,
cocoa, coffee, oil palm, rubber, soya and wood and their derivatives — i.e. a large part of a European
grocer's own-brand range. The operative requirement is a **Due Diligence Statement** with **plot-level
geolocation** of production.

**The one region in this plane where open source actually answered a deadline.** Four plot-geolocation
tools, three touched within three weeks of this pass:

| Tool | Licence (file, bytes) | Use |
|---|---|---|
| [coelho85/EUDR_free_check](https://github.com/coelho85/EUDR_free_check) | **Apache-2.0**, 11356 B | Screens plots against the EU **JRC Global Forest Cover 2020** map **entirely in the browser** — plot coordinates never leave the device. The only fully-permissive option. |
| [afkzonagroup/plotline](https://github.com/afkzonagroup/plotline) | AGPL-3.0, 35126 B | Validates and repairs GeoJSON/KML/CSV against EU Information System rules: open or self-crossing polygons, holes, wrong property names, the **25 MB per statement** cap. |
| [georoots/editor](https://github.com/georoots/editor) | GPL-3.0, 35148 B | Browser geodata editor built with the **European Forest Institute**. On-device processing. |
| [Vortx-AI/eudr-plugin](https://github.com/Vortx-AI/eudr-plugin) | Apache-2.0, **953 B, scoped to the wrapper** | Plot checks, evidence gaps, statement prep — but **the eudr.dev runtime is closed**, stated in the licence file itself. ⚠️ Do not read this as an open EUDR engine. |

**The architectural point worth selling:** the two best tools both process **on the client's device**, which
dissolves the hardest commercial objection — suppliers will not hand plot coordinates to a retailer's
cloud, because those coordinates *are* the supplier's farm base. **Confidentiality by architecture, not by
contract.** And note what every one of these tools checks: `georoots` says so itself — *geometric and
structural validity only*. **A clean file is not a compliance verdict**, and anyone selling it as one is
mis-selling.

**Second EMEA instrument, same plane:** the **EU AI Act** Article 50 transparency obligations are
enforceable from **2026-08-02** and machine-readable marking of systems already on the market from
**2026-12-02 — four days after this pass**. Relevant to fresh via AI-generated product imagery and
AI-set shelf-edge prices.

**Market size, attributed:** McKinsey with **EuroCommerce** (June 2026) put end-to-end AI transformation in
European retail at **€240–320 billion over five years**. TCS's Global Retail Outlook 2026 found only
**24% currently use AI for autonomous decision-making** — so the €240–320B is a headroom figure, not a
run-rate. Publicis Sapient attributes the EMEA-specific drag to fragmented legacy estates.

#### Added 2026-11-29 (pass 9) — the search, discovery & relevance plane

**This is the region where this plane has a legal deadline, and the richest one in the KB on ranking.**

- **P2B Regulation (EU) 2019/1150, Article 5.** Online intermediation services must set out in their terms
  and conditions the **main parameters** determining ranking and the **reasons for their relative
  importance**; online search engines must publish the same as an easily and publicly available
  plain-language description. Where paid remuneration can influence ranking, the provider must also
  describe those possibilities **and their effects**. Recital 24 defines "main parameter" broadly — general
  criteria, processes, algorithmic signals, and **demotion mechanisms**. Article 5(2) expressly requires
  the description to be kept up to date. *(Consistent across a peer-reviewed Springer IIC article, the
  Czech CTU regulator's implementation guide and law-firm commentary — the most solidly sourced obligation
  in this pass.)*
- **DSA Article 27(2), tightened by a court this year.** The **OLG Bamberg** held that an online
  marketplace must disclose not only the main parameters of its recommendation system but their
  **weighting** — and where weighting is variable, the **method** by which it is determined. A help page
  that lists factors without their relative importance does not satisfy Article 27. *(Reaches this KB via
  a law-firm note, not the judgment text — verify before contracting.)*
- **DSA Article 38.** VLOPs must offer at least one recommender option **not based on profiling**. One
  secondary guide asserted this opt-out applies to all platforms under Article 27; other sources tie it to
  Article 38 and VLOPs only, and **the narrower reading is recorded**.
- **UCPD Article 7(4a)**, inserted by the Omnibus Directive (EU) 2019/2161, imposes a parallel
  ranking-disclosure duty toward consumers. The commonly cited **CRD Article 6a** marketplace duty was
  **not** verified against the Official Journal in this pass and is noted only as a parallel.
- **EU AI Act:** key provisions enforce from **2026-08-02**, including transparency duties for
  AI-generated content that reach retailers using AI advertising and customer-facing AI.
- The Commission's own DSA review acknowledges that the **DSA/AI Act overlap for recommender systems is
  unclear** — worth saying out loud in a client workshop rather than pretending the map is clean.

**Market context.** McKinsey estimates end-to-end AI transformation could unlock **€240–320bn** across
European retail over five years. TCS's Global Retail Outlook 2026 finds only **24%** currently use AI for
autonomous decision-making. European retailers are reported moving from pilots to deployment in pricing,
forecasting and customer experience, with larger retailers moving faster and smaller ones blocked on
integration and funding. *(Consultancy-sourced; directional.)*

**What follows commercially.** EMEA is where **Pattern 38 (the ranking-disclosure service) sells as
compliance**, and it is the only region where a court has already raised the bar from "list the factors" to
"state their weights". And the component does not exist: `ranking transparency disclosure platform
stars:>=5` → **0**. A litigated obligation on an empty layer is the strongest engagement shape this KB
records.

**The licence caveat that will decide EMEA margin.** Magento has deep European retail penetration, and the
only open retail search-merchandising module — `Smile-SA/elasticsuite`, from a French integrator — is
**OSL-3.0**. Pattern 39 (network-boundary isolation) is not optional here; it is the difference between
keeping and losing the client's ranking IP.

**Opportunity, placed:** Pattern 38 first (deadline-driven), Pattern 39 alongside it on any Magento estate,
Pattern 40 Route A where Querqy's query layer is wanted.


#### Pass 10 — the packaging EPR fee & material-reporting plane (measured 2026-11-29)

- ⏰ **The nearest hard date in this plane in any region is 32 days away and it is an implementing act.**
  Under **PPWR, Regulation (EU) 2025/40**, the Commission's implementing act on **how recycled content is
  calculated and verified** (Art. 7(8)) is due **31 December 2026**, and the 2030 recycled-content minimums
  legally depend on it. Also due by end-2026: the sustainability criteria for recycling technologies and the
  environmental-cost methodology (Art. 7(9)). **This is the same 32-day gap pass 8 measured for EUDR** — and
  this time the artefact due is a *calculation method*, which is the part that goes into code.
- ✅ **Already live, and under-sold:** since **12 August 2026** PPWR has prohibited labels that mislead about
  recyclability, recycled content, compostability or reusability (Art. 12(8)). That duty is in force **now**,
  it needs no implementing act, and it is enforceable against claims a retailer is already printing. What is
  *not* yet live on that date: harmonised sorting labels, QR-code obligations, recyclability grades and
  recycled-content minimums. **Do not sell those as current.**
- **Eco-modulation, stated precisely:** modulation of EPR fees by **recyclability performance grade is
  mandatory**; modulation by **recycled content is voluntary**, and any recycled-content modulation must weigh
  the Art. 7(9) sustainability criteria and environmental costs. Recycled-content minimums start **1 January
  2030** at the earliest — sources disagree, one giving 1 January 2029 or 24 months from the implementing
  act's entry into force. **Verify against the Official Journal text before quoting a year.**
- 🟢 **THE FINDING OF THIS PASS, AND IT IS IN THIS REGION: the United Kingdom has published its entire
  statutory packaging-EPR service as open source.** `org:DEFRA` carries **110 repositories** matching `epr`
  in the name, **99** named `epr*`, and **44 pushed within the last 30 days**; `DEFRA/epr-frontend` and
  `DEFRA/epr-backend` both committed **on the day of this measurement**. The fee engine
  `DEFRA/epr-calculator-api` is **840 C# files / 336,915 lines**. Licence: **Open Government Licence v3**,
  declared in a **329–339-byte `LICENCE` file** (British spelling) that *points* to the National Archives
  text. OGL v3 allows copying, adapting and **commercially exploiting** the work with attribution.
- ⚠️ **Why nobody has noticed it: every one of those repos reads `NOASSERTION` on the GitHub API**, because
  OGL v3 is not an SPDX identifier GitHub detects. A licence filter would discard the single largest body of
  reusable EPR code in existence. See `repos/foundations.md` for the generalised rule.
- **Deposit return schemes — a dated gap.** The UK DRS starts **1 October 2027** at a **20p** deposit for
  single-use PET, steel and aluminium containers of 150 ml–3 l, administered by **Exchange for Change** as
  Deposit Management Organisation; **glass is excluded in England, Scotland and Northern Ireland**, while
  **Wales runs a separate scheme, also targeting October 2027, which includes glass**. Ireland's scheme has
  run since **1 February 2024** (≈1.6 bn containers returned by a July 2025 report); Germany achieves a
  **98%** return rate. **There is no open-source DRS or reverse-vending software of any kind** — searched
  explicitly and found nothing, not even a dead repo. For a two-scheme UK retailer the glass divergence is a
  *data* problem (the same SKU is in scope in Cardiff and out of scope in Bristol), which is Pattern 45.
- **Opportunity, placed:** the strongest in any region. Pattern 43 built **on** the DEFRA estate rather than
  from scratch, plus Pattern 44 against the **already-enforceable** Art. 12(8) claims duty — that one needs
  no new regulation to be billable today.

#### Added 2026-11-30 (pass 11) — the labour obligation plane: a directive with active infringement proceedings and zero tooling

**`working time directive compliance` returns zero repositories.** That is the EMEA headline of this pass:
the regulatory instrument is a decade old, enforcement became active in 2026, and the open-source response
to it is empty.

**The instrument and its dates.** Directive (EU) 2019/1152 on transparent and predictable working
conditions had a transposition deadline of **2022-08-01**. Article 10 carries the minimum-predictability
provisions and Article 11 the measures for on-demand contracts — directly relevant to retail's variable
shifts. On **2026-07-08 the Commission opened infringement proceedings against eight member states**:
Czechia, Estonia, Ireland, Greece, Hungary, the Netherlands, Portugal and Finland, each with two months to
respond. Penalties are left to national law, so the duty is harmonised and the remedy is not — some states
apply administrative fines, others rely on labour inspectorates, compensation awards or presumptions in the
worker's favour. *(Dates from trade and law-firm commentary; the primary text was not read this pass.)*

**Spain is the live, dated engagement — and two instruments must not be conflated.**

- **Real Decreto 723/2026** (BOE **2026-09-15**, in force **2026-10-05**) transposes Directive 2019/1152
  and concerns **written information on working conditions**. Commentary notes it goes beyond the directive
  by requiring daily, weekly and annual working hours to be identified, subject to collective agreement.
- **The digital time-record decree is a different instrument and was still pending as of 2026-11-12**,
  reported as intended for approval before the 2026-11-29 elections. **Do not sell it as current law.**
- **The duty that already exists** is Article 34.9 of the Workers' Statute (since 2019): a **daily** record
  of start and end times, retained **at least four years**, accessible to the Inspectorate and workers'
  representatives. Failure is a **serious infraction under the LISOS: €751–€7,500**. Sources differ on
  whether a digital format is required; the statute does not currently mandate one. **The circulating
  €10,000-per-worker figure is unconfirmed** and appears traceable to the 37.5-hour bill rejected in 2025.

**🔴 The regional inversion worth noticing.** Spain's obligation is paid **by the employer to the state**,
and the tooling that appeared is **employer-side**: the `openjornada` trio — an API (FastAPI + MongoDB), an
admin panel (Next.js) and a worker clock-in PWA — **all three AGPL-3.0, all three pushed 2026-11-20**, ten
days before this measurement, while the decree was pending. In NYC, where the money is paid **to the
worker**, every artefact is worker-side. **The direction of the money predicts which side writes the code**
(see `intel/trends.md` trend 44), and EMEA is the employer-side half of that pair.

Because `openjornada` is AGPL, it is a **reference, not a base**. The permissive assembly for an EMEA
engagement is Pattern 48: `openclockwork` (Apache-2.0) as the clock of record, `timefold-solver`
(Apache-2.0) for rostering.

**Adjacent EMEA market context from the same pass:** McKinsey estimates end-to-end AI could unlock
**€240–320bn** across European retail over five years, while a TCS study found only **24%** currently use
AI for autonomous decision-making; the EU AI Act's key provisions begin enforcement **2026-08-02**, with
transparency rules for AI-generated content the most immediate retail concern (virtual models, AI-generated
advertising), and UK retailers serving EU customers are in scope.
#### Added 2026-12-01 (pass 12) — the storefront accessibility plane: the mandate is live, it is typed, and it is already in court

**This is the region where the plane is real law with a named standard, and the only region where a court
has ordered a major retailer to remediate.** The European Accessibility Act (Directive (EU) 2019/882) has
**applied since 28 June 2025** and covers e-commerce *services*, not just products.

**Enforcement to date — and note the shape of it:**

| Jurisdiction | What happened | Date |
|---|---|---|
| 🇫🇷 **France** | The **Caen court ordered Carrefour France** to make its website and app fully accessible **within six months, with daily penalties** for delay | **4 June 2026** |
| 🇫🇷 France | The parallel claim against **Auchan was dismissed in Lille** — reportedly turning on a **€250 m national revenue threshold** — and the associations appealed to **Douai** | 5 May 2026 |
| 🇸🇪 **Sweden** | PTS had opened **28 supervision cases** into e-commerce services | by March 2026 |
| 🇳🇱 **Netherlands** | ACM sent **information requests** to e-commerce operators, **including non-EU companies**; active enforcement expected H2 2026 | 2026 |
| 🇳🇴 Norway | Daily penalties of **NOK 50,000** imposed — but on a **health portal**, not a retailer | 2026 |

**No fine has been issued yet.** Authorities are favouring **remediation orders with deadlines** over
headline penalties. **This determines the deliverable**: under a fix-it-order regime the client's asset is a
dated, cited, reproducible conformance record and a demonstrable remediation history — not a score and not
a certificate. See Pattern 53.

**Reported national penalty caps** *(from compliance-vendor surveys; verify against each national
transposition before quoting)*: roughly **€60,000 (Ireland)** up to **~€900,000 (Sweden)**, with
**Germany's BFSG capped at €100,000** and **Poland at PLN 80,000 per infringement**, plus powers to order
product withdrawal or service suspension.

**The standard, and the one thing to get right.** **EN 301 549** is the harmonised standard, and conformity
with it confers a **presumption of conformity**. **V4.1.1 incorporates WCAG 2.2 in full.** Sources disagree
about whether the currently cited version points at WCAG 2.1 AA or 2.2 AA — and because **2.2 is backward
compatible with 2.1, building to WCAG 2.2 AA satisfies either reading.** Build to 2.2 and the ambiguity
stops mattering. Certain products and service contracts have transition periods running to **28 June 2030**.

**Why EMEA is the strongest market for this plane.**

- **A named standard means a scopeable deliverable** — unlike North America, you can quote conformance to
  EN 301 549 / WCAG 2.2 AA at a date, which is a contractable outcome.
- **The regulator asks for evidence, so the evidence file is the product** (Pattern 53). Nothing in open
  source produces one for a retailer: `accessibility conformance report` → **39** repositories,
  `european accessibility act` → **60** with a **6★** ceiling.
- **Non-EU sellers are in scope** — the Dutch ACM has already written to them. Any LATAM, APAC or US
  retailer selling into the EU inherits this obligation, which makes it a cross-region door-opener.
- **It pairs with a gate this KB already tracks.** The EU AI Act's transparency obligations bite from
  **2 August 2026** (Pattern 17, Article 50 labelling). Both are front-end obligations landing in the same
  release cycle, auditable in the same pipeline, and sold to the same buyer.

**Adoption context.** McKinsey puts end-to-end AI transformation at **€240–320 bn** of value for European
retail over five years (research conducted early 2026), while TCS finds only **24%** currently use AI for
autonomous decision-making. This KB's standing EMEA datum — **95% of retailers using or testing AI, ~5%
achieving scalable ROI** — still frames it: the execution gap, not the ambition, is the constraint.

**Honest statement of this region's limits.** The Carrefour and Auchan rulings, the Auchan appeal status and
the national fine caps all come from compliance-vendor and trade-press reporting; this pass could not reach
primary court records or the national transposition texts. The €250 m threshold in the Lille dismissal is
reported by a single source and would materially change who is in scope if true — **verify it before
relying on it in a pitch.** The ETSI publication date for EN 301 549 V4.1.1 is also reported
inconsistently (2 September 2026 in one source, with Official Journal citation expected in November).


#### Added 2026-12-01 (pass 13) — the age-restricted sales plane: the only region that published an implementable artefact, and it scopes retail out

**⚠️ Source grade: MIXED.** The **repository and specification facts in this block are first-hand** — read
from the European Commission's own GitHub organisation via `raw.githubusercontent.com`, which resolves
here. The **regulatory dates are SECONDARY**: `eur-lex.europa.eu` returns HTTP 000 and
`digital-strategy.ec.europa.eu` fails DNS resolution through this environment's proxy, for the sixth
consecutive pass across this fleet.

**EMEA is the one region in this plane with real open-source supply, and the reason is structural.** The
Commission did not publish a rule and leave implementation to the market. It published **a specification,
a reference application, and a set of libraries** — and the supply followed the artefact, exactly as the
automotive KB's pass-19 lesson predicts.

- **Age-verification blueprint v1: 2025-07-14. v2: 2025-10-10.** v2 consists of technical specifications
  aligned with the EU Digital Identity Wallets **plus an open-source mobile app member states can
  customise** — hence the "**mini-wallet**" name.
- **Recommendation 2026/1035 asks member states to make an EU age-verification solution available by
  2026-12-31** — either inside their EUDI Wallet or as a separate app. **That deadline is this month.**
- **Pilots: Denmark, France, Greece, Italy, Spain** per the Commission's launch materials. Cyprus and
  Ireland are also cited by secondary sources; treat those two as less certain.
- Legal basis is **DSA Article 28** (protection of minors) and the **Louvain-la-Neuve Declaration**.
- ⚠️ **Proposal, not law:** the **EU KIDS Act**, reported proposed **2026-09-17**, with a minimum age of
  **15** for social media accounts and certified age verification.
- ⚠️ **Could not confirm:** that specification **v1.1.0** (published 2 September) *requires* zero-knowledge
  proofs with a plain fallback on unsupported devices. Reported by one source; the spec repository
  publishes no tags via the API. **Do not quote this.**

#### Added 2026-12-02 (pass 14) — the fiscal till plane: the region that proves certification, not publication, is the gate

**This is the richest region on the plane and the one with the sharpest internal contradiction.** Full tables
in `repos/foundations.md` and `repos/trending.md`; the regional argument is here.

**Germany is a controlled experiment inside one statute.** KassenSichV imposes two duties on the same
retailer. The first requires every transaction to be signed by a **certified TSE** — a BSI-certified security
module. The second requires the records to be exportable in **DSFinV-K**, a format the tax administration
publishes in full. Open-source supply splits perfectly along that line:

| Same statute, different artefact | Is it certified? | Permissive, maintained supply |
|---|---|---|
| TSE — the signing device | **Yes** | **None.** Only vendor clients: the whole `fiskaly/*` family at 5–8★, last pushed **2021**. The one living integration, [Rocket-Quack/erpnext_tse](https://github.com/Rocket-Quack/erpnext_tse), is **GPL-3.0** (35149 B, `3972dc9744f6`). |
| DSFinV-K — the export format | No | **Three.** [pretix/python-dsfinvk](https://github.com/pretix/python-dsfinvk) Apache-2.0 (11358 B), [opencore/dsfinvk-java](https://github.com/opencore/dsfinvk-java) Apache-2.0 (11353 B), [pushery/tax-audit-export-for-laravel](https://github.com/pushery/tax-audit-export-for-laravel) **MIT** (1064 B, push **2026-11-28**). |

**Saudi Arabia is the counter-case that kills the simpler explanation.** ZATCA/Fatoora Phase 2 is *stricter*
than Germany on paper — per-device cryptographic onboarding, signed simplified invoices, reporting within 24
hours — yet it has the region's richest permissive ecosystem: [SallaApp/ZATCA](https://github.com/SallaApp/ZATCA)
MIT 170★, [wes4m/zatca-xml-js](https://github.com/wes4m/zatca-xml-js) MIT 92★,
[ERPGulf/zatca_erpgulf](https://github.com/ERPGulf/zatca_erpgulf) MIT 65★,
[Saleh7/php-zatca-xml](https://github.com/Saleh7/php-zatca-xml) MIT 63★. The difference is not strictness and
not format quality: **ZATCA issues the merchant a credential and lets the merchant compute the signature.**

**Greece is the clean low-gate case.** myDATA is a reporting API with no certified artefact, and
[firebed/aade-mydata](https://github.com/firebed/aade-mydata) (MIT, 167★) is the best-maintained national
fiscal client in EMEA. [ppapapetrou76/go-mydata-aade](https://github.com/ppapapetrou76/go-mydata-aade) is
**CC0-1.0** — a public-domain dedication. Note that Greece has **no mandatory B2C e-invoicing framework**;
consumer sales report through fiscal-register and bookkeeping duties.

**Austria and Portugal are the instructive middles.** Austria's RKSV produces vendor repos
([A-Trust/RKSV](https://github.com/A-Trust/RKSV) **MIT**, 1064 B `c72b11e254d9`, 25★ — *documents and examples
for A-Trust's own solution*) plus an **AGPL-3.0** verifier, [ztp-at/RKSV](https://github.com/ztp-at/RKSV):
again, audit-side open, signing-side vendor. Portugal certifies the **software** rather than hardware, and the
result is a thin accessory layer of small-but-living MIT tools around the published QR/**ATCUD** string
([marotoweb/cajuscan_app](https://github.com/marotoweb/cajuscan_app) 22★ push 2026-11-17,
[AndreBaltazar8/abla-saft](https://github.com/AndreBaltazar8/abla-saft) MPL-2.0 push 2026-11-28) while the
certified invoicing itself remains vendor SDKs. **Certified hardware kills open source; certified software
leaves an accessory layer; a credential or a plain API leaves a full ecosystem.**

#### ✅ Debt discharged: the "e-Kasa" claim this KB flagged as unverified is now confirmed conflated

Line ~683 of this file records a vendor claim that Germany's 2027 B2B rules include *"**e-Kasa**
fiscalisation for B2C retail (aggregated under €3K)"*, flagged as *"not verified and probably conflated"* with
the instruction not to put it in a German proposal. **That flag was correct, and the conflation is now
demonstrated rather than suspected:**

- **e-Kasa is Slovak.** The only real implementations are Slovak-language clients to a Slovak API —
  [ninedigit/ekasa-clientphp](https://github.com/ninedigit/ekasa-clientphp) (**MIT**, 1067 B, `d52479c59e64`,
  push 2026-11-25), described as *"PHP klientská knižnica pre prístup k eKasa API"*, plus
  `ninedigit/ekasa-cloud`. Germany's POS fiscalisation regime is **KassenSichV/TSE**, which has an entirely
  separate repository population with no overlap.
- **The €3K threshold does not appear anywhere.** What German sources do report is a September 2026 bill
  (**BT-Drucksache 21/8867**) proposing a cash-register obligation above **€100,000** annual turnover from
  **2028** — a different number, a different mechanism and a different year. The €3,000 aggregation figure
  has no located source. **Treat it as unsupported, not merely unverified.**
- **Search trap worth recording:** querying `e-kasa` on GitHub returns **TP-Link Kasa smart-home products**
  (`kasa_exporter`, `KasaEnergyLogger`, smart-plug Prometheus exporters), because the hyphen tokenises and
  `kasa` collides with a consumer-electronics brand. Searching `ekasa` unhyphenated finds the Slovak clients.
  This is the same class as legal pass 21's `e-codex` → `codex` collision, with a home-automation namespace in
  place of an AI-product one.

#### Added 2026-12-02 (pass 15) — the landed-cost plane: the exemption is already gone, and the UK is two years behind

**This is the only region on this plane where the change has already happened.** Secondary sources are
consistent that the EU's **€150 duty-free threshold was abolished on 1 July 2026** — five months before this
pass — and replaced with a **flat €3 duty per item** as an interim measure, pending the permanent regime
reported for around **2028**. The Council's framing (as relayed by press) is that it applies to goods where the
non-EU seller is registered for **IOSS**, said to cover **93% of e-commerce flows into the EU**.

**Two mechanics are genuinely disputed, and both change the arithmetic. Do not average them.**

| Disputed point | Reading A | Reading B | Why it matters |
|---|---|---|---|
| Basis of the €3 | **Per tariff heading** within a consignment, so a two-category parcel attracts **€6** (Council-sourced reporting, plus one adviser's worked example) | Per item, as several seller-facing summaries describe it | Changes the cost of **basket composition** — under Reading A, mixed-category baskets are penalised and bundling strategy becomes a duty decision |
| **€2 handling fee** from **November 2026** | Asserted by two consultancies | **Not mentioned** by Council or Commission sources | If real, it is **already in force** as of this pass and is a larger proportional cost than the duty on a €25 item |

**⚠️ The structural change that outranks the rate, and it lands on the platform.** Law firms and tax
consultancies report that the new Union Customs Code — cited as **Regulation (EU) 2026/2108**, deemed-importer
rule at **Article 5(14)** — names **the seller or the platform as the "importer for distance sales" from
21 September 2027**, and that the **indirect customs representative becomes jointly and severally liable for all
obligations attributable to the importer** (not merely the customs debt, as under the former Code). Where the
represented person is outside the EU, the representative is treated as the importer. From **1 July 2028**, a
non-EU seller acting as importer is reported to need an EU-established indirect representative holding **AEO or
Trust and Check** status.

**Consequence a studio can act on now:** the open commerce platform layer **models none of this**. Not one of
Saleor, Medusa, Odoo, ERPNext or Tryton has an importer-of-record entity, a customs value distinct from the sale
price, or a per-consignment duty line. A retailer choosing a platform in 2026 for a 2027 launch is choosing
where that data model will have to live, and **this is the one place on this plane where a studio can be early
rather than late.** There is also no open-source AEO or Trust-and-Check tooling and there will not be: it is a
vetting status, not a component.

**The UK is on a different clock, and the gap is exploitable.** The UK's **£135 duty relief remains in force**
(VAT charged at checkout; £39 gift relief), with removal announced **by October 2028 at the latest**. So from
July 2026 to late 2028 the UK is a structurally **cheaper destination for low-value parcels than the EU** — a
lawful routing and fulfilment-location question, available now, with a known expiry. One guide dated ~42 days
before this pass still says "no major 2026 UK changes announced"; treat it as superseded.

**Open-source supply for this region.** [hscode-info/hscode](https://github.com/hscode-info/hscode) (**MIT**,
1063 B `fab48c823eb0`) is the only EU-focused classification artefact found, and the measurement matters: its
155 files are **10 language SDKs plus `openapi.json` with no `data/` directory** — the MIT licence covers a
client, and the TARIC engine is the hosted `hscode.info` service. **There is no self-contained, permissively
licensed EU tariff classifier.** For the largest low-value import mandate in the world, open supply is one
hosted-API client.

**Adoption context (consultancy sources).** McKinsey/EuroCommerce (June 2026) put **€240–320bn** of AI value
available to European retail over five years; Retail Economics reports **95% of European retailers using or
testing AI in marketing and e-commerce but only ~5% achieving scalable returns**; Deloitte reports **56% of
European consumers have used AI to shop at least once**. On the AI Act, carry both readings: transparency
duties applying from **2 August 2026**, against a reported deferral of **high-risk** obligations to
**December 2027**.

#### Added 2026-12-02 (pass 16) — the stored-value plane: the region that published its threshold, and the tax rule nobody models

**The cleanest threshold gate in this KB's record, and it is a number the retailer must compute itself.**
Under PSD2's **limited network exclusion** — the carve-out that lets gift cards, shopping-centre cards,
transport cards and fuel cards operate *without* an e-money licence — an issuer relying on the exclusion must
**notify its national competent authority once payment transactions exceed €1,000,000 over a rolling 12-month
period**. The EBA's final Guidelines (**EBA/GL/2022/02**, 24 February 2022) set how it is computed, and two
details decide real architectures:

- **Guideline 6: the calculation is made at the level of the issuer** — not per card, per scheme or per store.
- **Banca d'Italia's reading: an issuer operating in several countries must use the total across all of them.**
  A pan-European retailer therefore crosses the threshold sooner than any single national view would suggest.
- **The Central Bank of Ireland additionally applies it to any period shorter than 12 months** in which €1m is
  exceeded, and the UK FCA applies notification on exceeding the threshold in "any period of 12 months".

⇒ **The obligation is triggered by a figure that exists only in the retailer's own transaction log, aggregated
in a way no commerce platform aggregates it by default.** This is the gate species named in `intel/trends.md`
item 35, in its purest form.

**The tax rule that makes a merchandising decision a tax event.** Council Directive (EU) **2016/1065**
(applying to vouchers **issued after 31 December 2018**) defines a **single-purpose voucher** as one where the
**place of supply and the VAT due are known at issue**, and everything else qualifying as a voucher as
**multi-purpose**. The consequences are opposite:

| | Single-purpose voucher | Multi-purpose voucher |
|---|---|---|
| VAT on issue / each transfer | **Yes — taxable** | **No** (except a separately identifiable service such as distribution or promotion) |
| VAT on redemption | Redemption is **not** a separate transaction | **Yes — on the actual supply** |
| Unredeemed card | **VAT has already fallen due** | **No VAT ever arises** |
| Taxable amount | — | Consideration paid, or failing that the face value |

**Therefore the classification is a property of the catalogue, not of the card** — and widening the set of
products a card can buy to span a second VAT rate or place of supply can flip the instrument and move the VAT
point. **No open-source classifier for this exists** (searched; nothing found at any licence). Payment
instruments, discount vouchers and transport/admission tickets fall **outside** the voucher definition.

**The other live EMEA deadline on this plane.** EU AI Act **Article 50** transparency obligations began
applying **2 August 2026**, reaching retailers' customer-facing AI — including a loyalty assistant or an
agentic shopping surface that touches stored value.

**Open-source supply for the EMEA duty.** Zero. No artefact found that computes the limited-network figure,
classifies vouchers for VAT, or tracks notification status. The usable open supply is the **instrument** layer
only: [medusajs/medusa](https://github.com/medusajs/medusa) (MIT, loyalty + gift card + store credit in the
open tree), [saleor/saleor](https://github.com/saleor/saleor) (BSD-3-Clause, 1562 B · `70e2aa445120`),
[odoo/odoo](https://github.com/odoo/odoo) (LGPL-3.0) and [sylius/sylius](https://github.com/sylius/sylius)
(MIT) — the last two European-origin projects, which matters for procurement conversations here.

**What to sell in this region.**

1. **The limited-network meter** (Pattern 67). Compute the rolling 12-month figure at **issuer level across
   all countries**, alert well below €1m, and retain the evidence — because the duty is to *notify*, and the
   defensible artefact is the dated computation, not the number.
2. **Voucher VAT classification as a catalogue guardrail** (Pattern 68). The sellable product is the block in
   the merchandising workflow that catches a catalogue change before it rewrites the tax position.
3. **European-origin permissive platforms** where procurement cares about provenance: Sylius (MIT, Poland),
   Odoo (LGPL-3.0, Belgium), Saleor (BSD-3-Clause).
4. **Do not sell a licence opinion.** Whether a given programme stays inside the exclusion is a regulated
   question. Sell the measurement and name the adviser.

**⚠️ Honest statement of this region's limits.** Every date and threshold above is from **secondary** sources:
the EBA consultation and final-report PDFs, a central-bank FAQ, an FCA policy statement and law-firm
commentary. **EUR-Lex was not read directly for 2016/1065 this pass**, and **no national implementation of the
voucher rules was checked** — implementations differ and that is exactly where a client gets hurt. **PSD3/PSR
status was not researched** and may change the €1m regime; confirm before any commitment. The scope note
excluding payment instruments and discount vouchers is from a single commentary source.

#### Opportunities, EMEA

1. **Own the DSFinV-K export in German engagements.** It is the artefact the auditor reads, permissive
   libraries exist, and it is the one component of a German till where open source is both lawful and good.
   Pair it with a bought cloud TSE driven through **ErpNet.FP (0BSD)**.
2. **Build the ZATCA wave pipeline.** Waves are threshold-driven and still descending (reported Wave 25 at
   >SAR 187.5k, deadline 1 February 2027), so a steady population of mid-size Saudi retailers is being pulled
   into Phase 2 on a known schedule. The permissive libraries are mature; the work is onboarding per device
   and reporting reliability.
3. **Greece and Malaysia as the low-cost reference build.** A reporting-API integration is days, not months.
   Use it to earn the harder certified-device work.
4. **Sell the licence literacy.** Three artefacts on this plane are mislabelled in ways that cost money:
   `opensourcepos` (MIT **plus an unmodifiable footer on every page** — see `verticals/solutions.md`),
   `konfidas/TTC` (a `LICENSE` file that explicitly refuses to be a licence and names a commercial contact),
   and `fiskaly/fiskaly-sdk-php` (MIT asserted only in `composer.json`, **no licence file in the tree**).
   Arriving able to explain these is free differentiation, exactly as the Oxalis/EUPL argument was in cycle 8.


#### Added 2026-12-02 (pass 17) — the legal-metrology plane: the only region that regulates the *software* explicitly, and it is the opening

**EMEA is the region where this plane has a written software regime.** Non-automatic weighing instruments fall under **Directive 2014/31/EU (NAWI)** and measuring instruments generally under **2014/32/EU (MID)**; above them, **WELMEC Guide 7.2 — the Software Guide** is the harmonised interpretation that notified bodies actually apply. Corroborated across independent secondary sources (the guide itself was unreachable — see the limit below), Guide 7.2 defines:

- **Six risk classes, A to F**, setting the required strength of software protection, examination and conformity;
- a distinction between **type P** (purpose-built instruments) and **type U** (universal computers, i.e. a PC or till running weighing software), with the explicit statement that type U software is **much more openly accessible** than type P and that **integrity protection must therefore be enhanced**;
- **separation** of legally-relevant from non-legally-relevant software, with the non-relevant part modifiable and the relevant part not;
- a **software identification** (version, and in practice a checksum) that the instrument must present, with software fixed at type examination requiring a **new identification** when it changes;
- **source code of the legally relevant software** as a required submission at the higher risk classes.

**★ Why this is the opening rather than the obstacle, and it is a sharper argument than it first looks.** Read naively, "the approval is bound to an identified build" sounds fatal to open source: the licence grants you the right to modify, and modifying voids the approval, so the right is unexercisable. **But type U is the escape, and it is written into the guide.** Type U explicitly contemplates general-purpose hardware running weighing software — which means the regime's authors already decided that software on a PC can be brought inside the gate, provided it is separated and its integrity protected. **The separation requirement is an architecture requirement, and Pattern 70 satisfies it by construction:** the agent layer is non-legally-relevant software by design, because it never computes the quantity.

Arriving at an EMEA grocery or weighed-goods engagement able to say *which* of your components is legally relevant, *why* the AI layer is not, and *how* the separation is enforced in the type system is **free differentiation** — the same shape of argument that the Oxalis/EUPL position gave this KB in cycle 8 and the accessibility posture gave it in pass 12.

**AI-regulation context (secondary; dates conflict and must be checked against the official text).** The **EU AI Act Article 50** transparency duties are reported enforceable from **2026-08-02**, with the **Digital Omnibus** adding a transition under which providers of generative systems already on the market before that date have until **2026-12-02** — *today, as this file is written* — to comply with the marking rule. Sources also place a political agreement on the first AI Act amendments in **May 2026**, and report agreement to **delay the high-risk rules**, with Parliament having adopted the Omnibus and Council sign-off outstanding. **These timelines disagree across sources; none is quoted here as settled.** Separately, the **Omnibus Directive** imposes pricing-transparency requirements, and Poland's **UOKiK** has made algorithmic pricing an explicit enforcement priority — directly relevant to Pattern 72.

**Adoption (secondary).** The readiness gap is the regional story: McKinsey (March 2026) puts only **15%** of European retailers' AI investment in the commercial domain; Retail Economics data cited in trade press has **95%** of European retailers using or testing AI in marketing and e-commerce but just **5%** reporting scalable ROI. Roughly **half** of European consumers are reported already using AI to research and compare products — the same merchant-readiness-behind-consumer-adoption inversion this file records at item 2.

**Opportunities, EMEA**

1. **The "which component is legally relevant" design review** — a deliverable-shaped artefact: a component map classifying every piece of the client's weighing stack as legally relevant or not, with the separation argument and the integrity controls written for a notified body's eye. Nothing open-source does this; it is senior work and it de-risks the whole programme.
2. **Type-U weighing software on open foundations** — the one region where building the weighing application (not the instrument) on a general-purpose platform is explicitly contemplated. Odoo's LGPL-3.0 driver plus the WebSerial path is a credible starting point; the approval work is the engagement.
3. **Unit-price and algorithmic-pricing audit** (Pattern 72) with the UOKiK priority as the wedge — pricing transparency and unit pricing are the same data problem, and one of them now has a named regulator actively enforcing.


#### Added 2026-12-02 (pass 18) — the recall & notification plane: the only region with a published artefact to build against

**Why EMEA is the strongest region in this plane.** The EU GPSR (Regulation (EU) **2023/988**) does something no
other regime examined does: it **fixes the consumer recall notice by Implementing Regulation (EU) 2024/1435** — a
published, structured template — and separately constrains its *wording*. Secondary sources consistently report
that **Art. 36(2)** prohibits minimising terms such as "voluntary" and "precautionary" and bars downplaying the
risk, and that **Art. 35(1)** requires identifiable affected consumers to be notified **directly and without undue
delay**, with other channels used where direct contact is not possible.

**A template plus a prohibited-lexeme rule is the one cleanly buildable thing in this plane**, and **no open-source
implementation of it exists** (searched; nothing). That is Pattern 74 — the recall-notice conformance linter.

**The filing route and the standing problem.** The **Safety Business Gateway** is the mandatory channel for
dangerous-product and accident reports, per the Commission's guidelines **C/2025/6238** as reported by multiple
compliance sources. **A distributor's duty under Art. 12 is to inform the manufacturer or importer and ensure
corrective measures are taken — not to file as the operator.** For a European retail client this is the single most
useful sentence in the pass: *most retailers are distributors, and are therefore not the filer.* Say it early; it
reframes the engagement from "build us a filing system" to "build us the preparation and evidence system", which is
both lawful for us to build and the part they actually lack.

**The dispute to leave unresolved.** One source argues explicitly that GPSR sets **no single universal 72-hour
deadline**, against others describing the duty as "immediately" for dangerous products and "without undue delay"
for accidents (Arts. 9(8), 20). **Quote no GPSR clock in a client deliverable.** The linter must not encode either
reading — the rule pack is counsel's input, not ours.

**What could not be read.** EUR-Lex is outside this session's network allowlist (`getaddrinfo ENOTFOUND`, not a
timeout), so **neither 2023/988 nor 2024/1435 was read this pass.** The *existence and shape* of both are
corroborated across independent secondary sources; **the template's field list and the prohibited-term list are not
ours to assert.** Ship the linter with an empty, counsel-authored rule pack.

**Opportunities, EMEA**

1. **The recall-notice conformance linter** (Pattern 74) — the smallest real gap in the plane and the most defensible
   EMEA differentiator. Rule pack as data; engine as our asset.
2. **Multi-language notice verification** — where real recalls actually fail. A compliant English notice beside a
   German translation that drops the cost-free remedy is a **non-conforming notice in Germany**. Checking required
   elements across *every* language version is mechanical, high-value, and offered by nobody.
3. **The operator-vs-distributor determination** — a short senior advisory that tells a multinational retailer, per
   legal entity and per product category, whether it is the filer. Cheap to run, changes the whole architecture.
4. **Safety Gate screening against the client's own assortment.** The EU publishes the alerts; no open platform
   consumes them against a merchant's catalogue. The only open option is
   [thartmannsgruber-ai/eu-product-safety-engine](https://github.com/thartmannsgruber-ai/eu-product-safety-engine)
   (MIT, 1079 B · `063f71c301fc`, 208 files) — two weeks old, single author, **read the field mapping before it
   touches a deliverable.** The alternative tooling is hosted Apify actors with unpublished source and no stated
   licence: references, not foundations.


#### Environmental-claim substantiation plane — added 2026-12-03 (pass 22)

- ★ **The strongest consumer-facing environmental obligation in the world is now live, and it is ten weeks
  old.** Directive (EU) **2024/825** ("Empowering Consumers"/EmpCo) has applied since **27 September 2026**
  (transposition deadline 27 March 2026). It bans **generic** green claims unless the trader shows
  *recognised excellent environmental performance*; blacklists product-level **offset-based** claims
  ("carbon neutral", "climate compensated"); bans **self-made sustainability labels** with no certification
  scheme or public authority behind them; and **applies to stock already on the shelf**.
- ★ **And the certification channel was cancelled.** The **Green Claims Directive** — which would have
  required independent pre-publication verification and created an accredited-verifier market — was reported
  **withdrawn on 4 November 2026**. **Status is disputed**: some sources call the withdrawal definitive via
  the 2027 work programme, others say it is only *listed for* withdrawal within six months, others that it
  remains formally pending with negotiations at a standstill since 9 June 2026. **Not in force under any
  source.** ⇒ **There is no verifier to hire. Do not scope verification or certification work in the EU.**
- ⚠️ **The commercial trap, and it is this region's defining fact.** The whole open footprint stack is
  permissive — openLCA **MPL-2.0**, Brightway2 **BSD-3**, premise **BSD-3**, lca_algebraic **BSD-2** — and a
  deliverable built from it can still be unlicensable, because the **reference inventory** is
  **field-of-use restricted**: the EU **Environmental Footprint secondary datasets** are free of charge
  **"exclusively for official PEF/OEF studies"** under approved product groups, bound additionally by each
  provider node's EULA, and **ecoinvent** is a per-named-user annual subscription. A retailer substantiating
  its own shelf claim is not necessarily running an approved PEFCR study. The **EF 3.1 reference package**
  is downloadable and was **last updated July 2022**.
- ★ **The one open door is a join, not a calculation.** EmpCo's own worked example of acceptable proof is the
  **EU Ecolabel**, and that register is **published**: the Commission's retailer guidance directs retailers
  to match their catalogue against it via **CSV on the EU Open Data Portal** or a **public API**, across a
  catalogue the Commission describes as **100,000+ products**. Commission content reuse runs under Decision
  **2011/833/EU** (CC BY 4.0 per a third-party reuser; **the Commission's own licence page was not read**).
  ⇒ Sell the **catalogue join** (`compose/patterns.md` Pattern 85), not an LCA programme.
- **Where the live code is:** this region's *compliance-logic* repos are the most active on the plane —
  `odal-node/dpp-core` (Apache-2.0) committed **2026-12-03**, `openepcis/openepcis-dpp-ready` (Apache-2.0)
  2026-12-01. Code is forming against the obligation; data is not.
- **Declared gap:** **which member states completed transposition by 27 March 2026, and how national
  enforcement is actually running, was not established.** Confirm per market before quoting exposure.
#### Added 2026-12-04 (pass 24) — the occupancy & percentage-rent plane: the region where the *definition* is in court, and that is precisely the opportunity

**The 2026 fight is not about the rate. It is about which sales belong to the store.** And the clause being
litigated was drafted before the web existed.

- ⚖️ **`Hammerson` + `Standard Life Investments` (now **abrdn**) **v John Lewis Partnership**, Brent Cross,
  High Court — **PENDING, NO JUDGMENT.** A **125-year** lease carrying a base rent of **£30,000 a year** plus
  a turnover-rent provision. The landlords rely on wording covering *"**mail, telephone or similar orders
  received or filled at or from the demised premises**"* and say click-and-collect falls inside it. John Lewis
  says online sales and collection charges fall outside, because the transaction completes when the product
  is **dispatched from its main distribution centre**. Backdated rent is sought; commentary (DWF) notes the
  tenant *"could face claims for additional rent for a number of years."*
- ⚠️ **The lease date is disputed across sources: most reporting says 1979, at least one says 1972. Do not
  quote either as settled.** The judgment had not issued as of this pass and **High Court filings were not
  read.**
- ★ **Why this is the most concrete buildable requirement on the plane:** *"received **or filled at or
  from**"* is a **two-pronged attribution test — order-receipt location OR fulfilment location** — and both
  prongs map directly onto fields a modern OMS already carries. A 1970s sentence about mail order is the
  operative specification for a 2026 data-attribution problem.
- **Market direction (vendor/practitioner sources, consistent with each other):** Birketts expects turnover
  models and *"base rent plus top-up"* to *"become increasingly the norm"* with caps and floors, and expects
  **turnover-rent disputes to intensify** as omnichannel blurs physical and digital. *Estates Gazette*
  (**21 November 2026**) describes turnover rent as **firmly established** in luxury retail, outlet centres,
  destination centres, flagship stores and brand showrooms. Price Bailey describes turnover leases as having
  moved from a stopgap for filling vacant units to an established structure, and reports **79,458 UK retail
  companies with negative net assets**.
- ⚠️ **Do not quote the "14.4% of shopping-centre leases" figure** that circulates on this topic — it came
  from a low-authority guide and was not corroborated.
- **The engineering requirement IFRS 16 creates here is a *split*, not a total.** CPI-linked base rent **is**
  included in the lease liability (it depends on an index); turnover rent **is not**. A system must separate
  every payment stream into fixed / index-linked / turnover components, remeasure the index-linked part, and
  disclose the turnover part separately.
- **Opportunity — the clause model plus the attribution ledger.** The litigation *is* the demand signal: a
  tenant or landlord that can answer *"which sales belong to this store under this clause"* and produce the
  evidence pack has the only defensible position. Sell the **configurability per lease**, not a calculation.
  See Patterns 93 and 94.
- **Declared gaps:** **no judgment in the Brent Cross case**; `eur-lex.europa.eu` **still does not resolve
  from this session's network** (unchanged since pass 23, now 11+ consecutive fleet passes without primary
  regulatory text); **no EU-level instrument on turnover rent was located** — the subject appears to be
  national and contractual rather than harmonised; and **continental European practice (France, Germany,
  Spain, Italy, the Nordics) was not measured at all.** Unknowns, not absences.

### ⚠️ The finding that should change how a studio pitches this region

Read first-hand from the Commission's own `README.md`, line 6:

> "Age verification plays a crucial role across various scenarios, including access to online services,
> **purchases of age-restricted products** and claiming age-related benefits. Given the regulatory
> priorities and societal needs, **this documentation focuses on age verification for accessing online
> services with restricted content or services.**"

**The EU's age-verification solution is scoped to content access, not to buying a bottle of wine.** It
names retail purchase and sets it aside. The README further states the solution is an **interim bridge
until EUDI Wallets arrive "by the end of 2026"**, when age verification is to be folded into them.

Three consequences, and they are the commercial substance of this pass:

1. **The machinery transfers; the conformance claim does not.** mdoc parsing, ZKP verification, trust-list
   validation and the relying-party flow are generic. The age-verification **profile** and any statement
   of conformance are scoped to DSA Art. 28 content access.
2. **A studio must not tell a retail client it is "implementing the EU age-verification solution."** That
   sentence claims a conformance the specification declines to offer for purchases. Say instead:
   *"we implement the EU age-verification profile's credential and proof mechanics, and we define the
   retail purchase profile, which the Commission has not published."*
3. **That undefined retail profile is the billable gap** — and it is defensible precisely because the
   regulator's own document says it is open.

**The licence structure is the second trap, and it is sharper than the first.** Within the single
`eu-digital-identity-wallet` organisation (14 `av-*` repositories, all byte-read 2026-12-01):

| What | Licence | ★ |
|---|---|---|
| The **specification** | **CC-BY-4.0**, shipped as a **226-byte `LICENSE` naming the licence by URL**; API label `NOASSERTION` | 99★ |
| The **reference apps** (Android, iOS) | **EUPL-1.2 — reciprocal** | **309★** / 20★ |
| The **libraries and services** (9 repos) | **Apache-2.0**, in three distinct byte forms | 0–20★ |

**The most-starred, most official-looking artefact in the plane is the copyleft one.** Fork the 309★
reference app into a proprietary client deliverable and the modifications owe EUPL-1.2. The permissive
grant is on the unglamorous libraries beneath it, and the specification carries **no patent grant at all**
because CC-BY is a document licence. **Build from the spec, link the Apache libraries, leave the app
alone.**

**Member-state consent ages are the operational detail every rollout gets wrong.** GDPR Art. 8 sets the
digital-consent age at 16 but permits member states to lower it to 13, and they have, inconsistently. The
only located artefact that models this as **data rather than a constant** is
[jeffersongoncalves/laravel-gdpr-children](https://github.com/jeffersongoncalves/laravel-gdpr-children)
(MIT, 2★, pushed 2026-12-01). A single hardcoded `16` is a defect in 27 jurisdictions.

**Honest statement of this region's limits.** Every regulatory date above is secondary. The Recommendation
2026/1035 deadline, the pilot list and the KIDS Act proposal were **not** read from EUR-Lex or the
Commission's pages because neither resolves here. The spec version claim is explicitly unconfirmed.
**Before a client commitment, re-read Recommendation 2026/1035 and the blueprint v2 release note from
primary sources on a network that can reach them.**


#### Added 2026-12-02 (pass 19) — the in-store loss plane: the AI Act deadline moved, the GDPR deadline never did, and one country runs this at scale anyway

**The decision that defines the region is five years old and still the governing one.** The **AEPD fined Mercadona
€2,520,000 on 2021-07-27** (PS/00120/2021; reduced 20% from an initial proposal above €3.1 M for voluntary
payment) for facial recognition in **48 stores** (⚠️ one Catalan outlet reports 50) intended to detect people with
criminal convictions or restraining orders. The grounds are the specification for how to fail on this plane:
the system captured **every entering customer, including children**, and **Mercadona's own employees**; the impact
assessment **did not account for the risk to employees**; and the company's justification **"confused *utilidad*
with the objective *necesidad*"** of the measure. Seven GDPR articles breached — more than any other fine of that
period. Mercadona paid without contesting and stopped the pilot.

**★ The timing trap, and it is the single most expensive misunderstanding available in this region right now.** The
**Digital Omnibus — Regulation (EU) 2026/1744**, published in the OJ **2026-07-24** and in force **2026-07-27** —
moved **Annex III high-risk obligations from 2026-08-02 to 2027-12-02**, and retail biometric identification sits
in that band. What did **not** move: **Article 50** transparency (applying since **2026-08-02**) and **Article 5**
prohibitions, including **5(1)(f) emotion inference in the workplace**, in force since **2025-02-02**. **But the
instrument that decided Mercadona was the GDPR, which has applied since 2018.** A retailer told "the AI Act was
delayed to December 2027" will hear "we have 16 months" — and that is precisely the reasoning that produced the
€2.5 M fine. **In EMEA the AI Act is the lesser constraint on this plane; special-category biometric data rules are
the operative one.** Note also that AI Act Article 5's biometric prohibitions target untargeted scraping and
real-time remote identification **by law enforcement** — private retail FRT is not banned by Article 5, which is
why the GDPR does all the work. (⚠️ Neither Regulation read in primary form — `intel/trends.md` §8.)

**The employee is the sharpest edge in a European store.** Mercadona's DPIA failure was specifically about
employees, and AI Act 5(1)(f) prohibits emotion inference in workplaces. **A shop floor is simultaneously a public
commercial space and a workplace, and the same camera is governed differently depending on whose face is in
frame** — a distinction no open-source tool on this plane models.

**The UK is the outlier: commercial live facial recognition operates at scale, under a condition rather than a
licence.** ⚠️ Sources name the **Crime and Policing Act 2026** (this KB's query assumed 2025 and was corrected by
the sources; **verify year and section against legislation.gov.uk**), which created a **standalone offence of
assaulting a retail worker (reported as s. 45)** and **repealed the provision making shop theft under £200
summary-only**. Against that backdrop **Facewatch** is expanding: real-time police alerts in an average of ~**four
seconds** from a match, with Sainsbury's expanding its rollout. It relies on the **substantial public interest**
condition under the Data Protection Act 2018, and **no UK statute specifically licenses or prohibits commercial
LFR**. ⚠️ Recorded as claims, not data: a reported **300,000 scans** figure, the suggestion that the supplier now
seeks rules that could lock out rivals, criticism that the ICO's permissive stance was influenced by the Home
Office and a private supplier, and a conceded wrongful alert at a Sainsbury's store.

**Opportunities, in priority order.**
1. **The DPIA that passes the Mercadona test** — specifically including **employee** risk, and separating
   *usefulness* from *necessity* as distinct, separately evidenced sections. This is a named, reproducible failure
   mode with a €2.5 M price tag attached; the artefact that prevents it is writable today.
2. **Dual-population camera governance**: one policy for customers, a stricter one for staff, enforced in the
   pipeline rather than in a document. No measured tool does this.
3. **Non-identifying detection** (Pattern 76) as the default EMEA architecture — it moves the deployment out of
   special-category data entirely, which is a cheaper answer than consent in a shop doorway.
4. **UK-specific**: an alternatives-comparison for retailers being sold LFR, documenting the non-biometric option
   the OAIC-style proportionality reasoning would ask for. The UK's permissiveness is a commercial opening **and**
   the region's largest reputational exposure.
#### Added 2026-12-02 (pass 20) — the payment-acceptance plane: the only region with a published runway, and it is about to start

**This region's distinguishing feature is a planning window that can actually be relied on.** Reporting is
consistent that the Council adopted its **first-reading positions on PSD3 and the PSR on 2026-10-29** (described
as unanimous), that a **Parliament plenary vote was expected 2026-12-14**, that entry into force would follow
publication around **December 2026 / January 2027**, and that **most rules would then apply roughly 21 months
later**. ⚠️ Dates are from trackers and law-firm notes; the Council texts (**ST 8535/1/26 REV 1** for PSD3 and
**ST 8543/1/26 REV 1** for the PSR) were **located and not read** — see `intel/trends.md` §10. Earlier
predictions in this series slipped, so treat the schedule as provisional.

**The substantive detail that matters for agentic retail.** A chargeback-focused source reports that under the new
rulebook **payee-initiated payments with no payer involvement fall outside strong customer authentication**,
while bank refund duties and SCA liability change, and card chargeback rules continue to come from the networks
rather than the regulation. If that holds, it is directly load-bearing for agent-initiated and recurring
commerce — and it is **exactly the kind of clause a studio must read in the primary text before designing to it.**
We could not. **Do not design to it on our word.**

**Alongside it,** the EU AI Act's transparency provisions are reported to apply from **2026-08-02**, reaching
retailers using AI-generated advertising, virtual models and customer-facing AI — including UK retailers serving
EU customers. McKinsey research conducted in early 2026 puts end-to-end AI at **€240–320 bn** of value across
European retail over five years (buying **+1–2% EBITDA**, merchandising **+2–4%**), while a TCS study finds only
**24%** using AI for autonomous decision-making. ⚠️ Consultancy figures; forecasts, not measurements.

**The supply position is the same as everywhere and the licence trap is sharper here**, because Odoo and its OCA
module ecosystem are heavily used in European mid-market retail: the **only open path from an Odoo POS to a
physical card terminal is AGPL-3.0** (`OCA/pos` → `pos_payment_terminal`, manifest read first-hand). See
`intel/trends.md` §4.

**Opportunities, in priority order.**
1. **SCA-exemption-aware orchestration, built during the runway.** If payee-initiated-without-payer-involvement
   sits outside SCA, the orchestration layer must model exemptions, not hard-code a challenge. Build it on
   [`juspay/hyperswitch`](https://github.com/juspay/hyperswitch) (Apache-2.0) now, and **read the primary text
   before committing the exemption logic.** A 21-month application window is the cleanest planning horizon in any
   region in this KB.
2. **The AGPL-3.0 remediation review** for Odoo-based estates with card terminals. A narrow, concrete, week-one
   engagement with three legitimate outcomes (arm's-length unmodified use, vendor SDK replacement, or routing the
   terminal independently of the till). Discovering this in month three is the failure mode.
3. **Terminal estate management across a multi-country footprint** (Pattern 81), where per-country acquirer
   relationships multiply the fleet problem rather than add to it.
4. **AI Act transparency plumbing at the checkout surface**, joined to this plane wherever agentic checkout meets
   AI-generated merchandising content.

#### Added 2026-12-02 (pass 21) — the food-benefit redemption plane in EMEA: an informed negative, and it is the most useful thing in this section

**Where the gate sits here: nowhere.** The UK's NHS Healthy Start benefit is a **prepaid Mastercard**. Per NHS
guidance, retailers **do not need to be registered** to the scheme — if they accept Mastercard and stock eligible
items, they can take it. There is no till-level item list, no device to certify, no authorisation to obtain. The
card is reported as **not usable online or in a phone wallet**; it is an in-store instrument.

**The measured consequence, and it is a finding rather than a gap in our search.** **Zero open-source artefacts
exist for this scheme.** Not few — none. And the reason is structural: *with no gate there is no integration
problem, so nothing recruits a developer.* This is the control case that sharpens the fleet's gate theory (see
`intel/trends.md` §2): gates suppress a commons when only an authorised party may execute, and **generate** one when
the problem is modellable. The UK's non-gate generates nothing.

**Stated explicitly so silence is not mistaken for coverage:** searches for an **EU FEAD / ESF+ food-voucher retail
scheme** returned **nothing relevant** — no retail-acceptance mechanism, no open tooling, no standard. This KB
records that as an **unknown**, not as an absence. Scotland runs a separate scheme (Best Start Foods) that was not
examined. Independent retailers, veg-box schemes and market stalls are reported to face participation barriers in
the UK scheme — a real inclusion problem, and **not** a software one.

1. **The rules-as-code play, which is where EMEA's real asset is.** [OpenFisca](https://github.com/openfisca/openfisca-core)
   (AGPL-3.0) plus [openfisca-france](https://github.com/openfisca/openfisca-france) (AGPL-3.0, **5 130 files**,
   1 064 matching the French aid/food vocabulary) is the mature European counterpart to PolicyEngine. Service
   boundary, not a library link. ⚠️ Its licence file is `LICENSE.AGPL.txt` — a filename-exact scanner will call it
   unlicensed.
2. **Do not sell a Healthy Start integration.** There is nothing to integrate. The honest EMEA engagement on this
   plane is **inclusion and merchandising** — helping a retailer stock and signpost eligible items, and the NHS
   publishes a free retailer toolkit for exactly that — plus accessibility work this KB has already mapped.
3. **Where EMEA budget actually is on this plane's adjacent ground.** European retail AI adoption is reported broad
   and shallow — **95% using or testing** in marketing/e-commerce against **5% reporting scalable ROI**, and
   adoption splits hard by segment (**~74%** pure-play e-commerce vs **~28%** among grocery and discount retailers
   on sub-2% margins). Grocers are the thin-margin segment *and* the benefit-accepting segment: sell delivery
   capability, not another pilot.
4. **AI Act transparency plumbing**, already mapped by this KB, applies to any screening or recommendation surface
   built here — and any tool that advises a shopper on entitlement is a transparency surface.

**What not to promise.** No eligibility rule, payment rate or retailer obligation from NHS guidance —
`www.healthystart.nhs.uk` is outside this session's network allowlist and was **not read**; the **£9.30/week**
under-one figure circulating is a secondary source. Do not assert that an EU-level food-voucher retail scheme does
or does not exist.


#### Added 2026-12-03 (pass 23) — the trade-funds plane: the only region whose rulebook is being rewritten within weeks of this measurement

**The EU UTP Directive is mid-revision right now.** Directive **(EU) 2019/633** on unfair trading practices
in the agri-food supply chain bans a list of buyer practices outright. Its **first evaluation was published
2025-12-01** and found two things that define the opportunity: **uneven awareness among farmers and
suppliers of their own rights**, and **significantly uneven enforcement between Member States**. The
evaluation credited the Directive with reducing some practices, most notably late payments. The Commission
announced a **revision in its 2026 work programme**; the feedback window closed **2026-02-27**; and the
revision is reported as **due by end-2026**.
⚠️ **Sources differ on the date** — one gives a proposal in H2 2026, another gives adoption in Q4 2026.
Quote it as "due by end-2026, exact date disputed", not as a fixed deadline.

**Already adopted, and separate: Regulation (EU) 2026/697** (March 2026) on **cross-border enforcement**.
It adds mutual assistance between national authorities, information exchange, joint investigations and
coordinated enforcement — and it **does not change the list of prohibited practices**, which stays in
2019/633 and national implementing law. The commercial consequence is specific: a buyer in one Member State
and a supplier in another are now inside one enforcement perimeter, so a retailer's deduction policy has to
be defensible **per supplier jurisdiction**, not per buying office.

⚠️ **Sourcing limit, declared:** `eur-lex.europa.eu` **does not resolve from this session's network**, so
the Regulation's own text was not read. Everything above is from EPRS, Council and Commission summaries and
trade press. **Confirm the article numbers and the application date against the Official Journal before
quoting them to a client.** Tenth consecutive fleet pass without primary regulatory text.

**United Kingdom — the live enforcement is about deductions specifically.** GSCOP binds designated grocery
retailers with turnover above **£1bn**; the Groceries Code Adjudicator can fine up to **1% of annual
turnover**. The Adjudicator's investigation into **Amazon** covers its handling of **deductions from
supplier payments** — the plane's exact subject. In the **April 2026** compliance rankings Amazon remained
**bottom of 14 retailers**, and the Adjudicator (Mark White) said he was "concerned" at the rise in
suppliers reporting code issues over the preceding 12 months, with Asda and Morrisons also sliding. The code
explicitly covers deductions for **unknown items, unagreed items and short deliveries**, plus certain gate
and promotional fees.
⚠️ Reported but **unconfirmed**: that GCA sponsorship transferred to Defra on 2026-07-01, with speculation
the role could expand to cover farmers — the source snippet was truncated.

**The commercial read for EMEA.** This is the strongest *advisory* sale of the four regions and the weakest
*product* sale. A designated UK retailer under GCA scrutiny for deduction handling needs an evidence trail
per deduction, and no open tool produces one. The EU revision means any buyer-side system built now should
treat the prohibited-practice list as **configuration, not schema** — the list is what the revision may
change, while 2026/697 has already fixed the enforcement architecture around it.


#### Added 2026-12-04 (pass 25) — the trader-traceability plane in EMEA: three instruments on the same trader, and the platform is the one enforcing

⚠️ **Secondary sources only. `eur-lex.europa.eu` and `digital-strategy.ec.europa.eu` did not resolve —
the fourteenth consecutive fleet pass with no primary instrument.**

**EMEA is the only region where the same trader is covered by three separate instruments at once**, and they
do not share an artefact:

- **DSA Art. 30 (traceability of traders)** — the provider must obtain the trader's information **before**
  allowing use of the service, make **best efforts to assess whether it is reliable**, and **suspend** the
  trader until it is supplied. The **12-month best-efforts window for traders already on-platform at
  17 February 2024 has closed.** Trader data is retained **six months** after the contractual relationship
  ends. ★ **Micro and small platform enterprises are exempt** — commercially decisive: **the buyer on this
  plane is always a large marketplace.**
- **GPSR (Reg. (EU) 2023/988)** — Art. 19 offer information, Art. 22 marketplace duties, Art. 16 the **EU
  Responsible Person**. A different fact about a different party: not *who is the trader* but *who in the EU
  answers for this product*.
- **The 2024 Product Liability Directive**, which reframes marketplace exposure where no EU operator can be
  identified.

★ **THE ENFORCING PARTY IS THE PLATFORM, NOT THE REGULATOR, AND THERE IS A DATE PROVING IT. `Bol.com` made
the responsible economic operator's name, postal and electronic contact details MANDATORY FROM 1 APRIL 2026
and has been removing existing listings that lack manufacturer data.** Set that against the regulator's
record: **one** formal Art. 30 proceeding reported in the entire Union, against **AliExpress**.

**One delisting policy at one Dutch retailer has removed more non-compliant listings than EU-level Art. 30
enforcement has.** This inverts the usual sales framing of this KB: **the commercial trigger in EMEA is not
regulator risk, it is marketplace delisting risk** — immediate, commercial, and already happening. A seller
locked out of Bol.com next quarter does not care what the Commission has opened.

**Institutional detail worth carrying into a pitch:** Ireland's **CCPC** is the competent authority for DSA
Arts. 30–32 for Irish-established providers — and Ireland is where the large marketplaces are established.
EMEA Art. 30 questions route to Dublin, not Brussels.

**Supply.** EMEA is where the plane's permissive commons actually lives: **OpenSanctions** (MIT, 893★, pushed
the day of this pass) and **FollowTheMoney** (MIT, the plane's named schema) are European, as is
`opencheck` (MIT, licence defect #20) and `laravel-company-lookup` (MIT, **32 official registries including
EU VIES**). **VIES is the region's structural advantage: a free, EU-wide, machine-queryable VAT validation
service — the one trade-adjacent register on this plane that is genuinely open at EU scale, and the reason
the only broad register fan-out that exists is EU-flavoured.**

**And the counter-case is in the same region.** The **Business Registers Interconnection System** gives no
bulk access, and the 27 national company registers are mostly per-document paid. **Permissive supply for
trade-register confirmation in EMEA: three repos, one at 7★, one unlicensed, one retired.** Same region, same
duty — the open register produced tooling and the metered register did not. See `intel/trends.md` #100.

**Opportunity in EMEA.** Largest and best-defined buyer set on the plane: large marketplaces, non-exempt by
definition, under three instruments, with a closed best-efforts window and platform-level delisting already
live. **Sell the Art. 30 record plus the GPSR Art. 16 Responsible-Person field as one trader record with two
outputs**, because the two duties ask about different parties and clients consistently conflate them.
VIES-first verification is the cheap, defensible, no-licence-needed core. Recipe 97.

**Gaps declared:** UK post-Brexit marketplace duties (Online Safety Act, Product Regulation and Metrology
Act 2025) **not** reached; no Middle East or Africa instrument searched — **EMEA here means EU, and that is a
stated limitation, not coverage.**
#### Added 2026-12-05 (pass 26) — the point-of-sale consumer-credit plane in EMEA: the hardest live duty on the plane, eight member states un-notified, and a supply of one zero-star repository

⚠️ **Secondary sources only; `eur-lex.europa.eu` was unreachable from this network. All repository facts are
first-hand.**

★ **This is the densest regulation and the thinnest supply this KB has measured on any plane, and the duty is
ALREADY LIVE.**

**The duty.** **Directive (EU) 2023/2225 (CCD2) applied on 2026-11-20 — 15 days before this pass.** It brings
third-party BNPL into regulated consumer credit **and reaches the supplier's own deferred payment** where the
full price is payable within **50 days** of delivery; reportedly **14 days** where the seller is not an SME and
sells online at a distance, with a third party permitted neither to offer nor to buy that credit. Credit
agreements existing on 2026-11-20 remain under the old rules until they end. The mandated artefacts are the
**SECCI** (Arts. 10–11), **adequate explanations** (Art. 14), the **APR to the Annex III formula** (Art. 4),
the **creditworthiness assessment in the consumer's interest** (Art. 18), **automated-processing rights**
(Art. 18(8)), **database-consultation notification** (Art. 19), **withdrawal** (Art. 26) and **national
measures on excessive rates** (Art. 31).

**The United Kingdom went the other way, four months earlier.** The **FCA began regulating deferred payment
credit on 2026-07-15** (PS26/1). It regulates **lenders** financing merchant purchases — **merchants offering
their own DPC directly are NOT regulated, and BROKING of DPC is exempt.** Agreements made before 2026-07-15
remain unregulated. The temporary-permissions registration window ran **2026-05-15 to 2026-07-01** and is
closed. BNPL is brought under the Consumer Duty with FOS access.

⇒ ★ **The same retailer, offering the same pay-in-3, is a regulated creditor in Dublin and an unregulated
merchant in Belfast.** See `intel/trends.md` #109. **No EMEA proposal may price this as one deliverable.**

**Transposition, and the Commission did not blink.** **23 of 27** member states missed the 2025-11-20
deadline. Letters of formal notice went to **23** in **January 2026**; **reasoned opinions to 16** in
**October 2026** — ★ **this last figure is corroborated first-hand**, because `liamles22`'s
`reports/ccd2_gap_assessment.md` cites the Commission's October 2026 infringement package for it and that file
was read in full. **Ecommerce Europe and national associations formally requested a one-year extension to
2027 and the Commission refused.** As of **2026-11-17**, EUR-Lex reportedly listed **no national measures for
eight states: Spain, the Netherlands, Poland, Bulgaria, Cyprus, Luxembourg, Portugal and Romania** — ⚠️ the
source itself warns that missing notification does not prove a missing law. **Treat as a notification gap.**
Adopted and dated: **Germany** (BGBl. 2026 I Nr. 139, 2026-05-18), **Italy** (Legislative Decree 212 of
2025-12-31), **Austria** (VKrÄG 2026), **Sweden** (SFS 2026:1011). Sweden additionally banned credit and BNPL
as a funding source for licensed gambling from **2026-04-01**.

**Supply, measured against the duty article by article, and it is the starkest table on the plane:**

| Mandated artefact | Open-source supply |
|---|---|
| SECCI / pre-contractual information | `pre-contractual information credit` → **0 repositories** |
| APR / TAEG (Annex III) | **12 repos, top 2★.** The only self-described engine, `AlaGio/apr-taeg-calculator`, is **2 files and 136 B of README with no code** (cloned) |
| Creditworthiness (Art. 18) | [`liamles22/credit-scoring-ccd2-v2`](https://github.com/liamles22/credit-scoring-ccd2-v2) — MIT (1,062 B · `5d4a87218c7d`), **0★**, created **2026-11-20**, 159 files. The **only** repo on GitHub matching `consumer credit directive` |
| Arrears / forbearance (Art. 35) | `dunning collections arrears` → **0 repositories** |
| Withdrawal (Art. 26), Art. 19 notification | Not found under any licence |
| Germany-specific | `SCHUFA` → 31 repos, all scrapers, bots or WordPress mirrors. **An honest zero** |

**The MENA datum, and it is the only region-specific BNPL artefact found anywhere.**
[`Genie-sa/better-auth-bnpl`](https://github.com/Genie-sa/better-auth-bnpl) — **MIT** (1,067 B ·
`e35a9c99ac02`), 14★/2f, created 2026-04-26, pushed 2026-11-21, 524 KB TypeScript: checkout, webhooks, orders
and admin flows for **Tabby and Tamara**. **Gulf BNPL has a permissive integration library and the EU does
not.**

**Litigation signal.** Dutch consumer group **SMC** is preparing a class action against **Klarna** over
allegedly inadequate creditworthiness checks. Klarna disputes the allegations and **no formal claim had been
filed** at the time of reporting. ⚠️ **Do not present this as a decided case.**

**Opportunity in EMEA — and it is the best-shaped opportunity on this plane.** Two artefacts, both reusable:
**(1) the APR kernel** (Recipe 101) — a small, testable, jurisdiction-parameterised component that **nine
major open platforms lack and every EU creditor needs**; and **(2) the member-state requirements register**
(Recipe 102) — billable as a retainer precisely because eight states are un-notified, infringement
proceedings are live and national Art. 31 caps are still landing. **The licence position is favourable:
Fineract is Apache-2.0 and the APR kernel is new code you own.**

⚠️ **Gaps declared:** no primary text was read. Spain, the Netherlands and Poland were not checked against
national sources. Belgium's CKP and France's FICP were **identified as the natural experiment for
`intel/trends.md` #107's prediction and NOT searched** — that is the first task of the next retail pass on
this plane.


#### Added 2026-12-05 (pass 27) — the supply-chain forced-labour plane in EMEA: wrote the hardest duty in the world, moved it to 2029, and produced 31 repositories of which none is real

**The duty, and it is now three duties on different clocks.** **CSDDD** was amended by **Omnibus I —
Directive (EU) 2026/470**, published in the Official Journal **2026-02-26** and in force **2026-03-18**:
transposition **2028-07-26**, application **2029-07-26**, first reports covering FY from **2030-01-01**, and
the **harmonised EU civil-liability regime removed** in favour of member-state law. One July-2026 source
reports **no member state had transposed** the amended text. Separately the **EU Forced Labour Regulation
(EU) 2024/3015** applies from **2027-12-14** (with Arts. 5(3), 7, 8, 9(2), 11, 33, 35 and 37(3) already
applying since **2024-12-13**); the Commission adopted **non-binding guidelines** on **2026-06-26**
(⚠️ one source gives publication as **2026-09-03** — **conflict recorded, not resolved**) and launched a
**Forced Labour Single Portal** on **30 June**. ★ **Two hard deadlines have already been missed: the
regulation's database of forced-labour risk areas and products was legally due 2026-06-14 and has not been
published, and only ELEVEN member states had designated competent authorities against a 2025-12-14
deadline.** Germany's **LkSG** remains the only broadly-applied national due-diligence statute in force.
[All secondary; no primary read.]

**The supply, first-hand and bluntly negative.** `CSDDD` → **31 repositories and I opened the list**: empty
repos, a profile config, junk, and one general EU/Polish legislation scraper with **no licence**.
`LkSG` → **43**, and the hits are **content-farm repositories literally named `lksg` whose description is
the word `content`** — noise mode #9, a new species for this fleet. `supply chain due diligence` → **29**,
top result a 2021 DeFi token. `forced labour` → **29**; `forced labor` → **46**, whose highest-starred
result is an unrelated 27★ conspiracy repo.

⇒ ★★★ **EMEA is the control arm of this pass's central experiment (`intel/trends.md` #114): the largest
in-scope population on earth, the hardest obligations ever drafted, three years of lead time — and zero
implementations, because there is no list to screen and no shipment to stop.** The region's own EUDR, by
contrast, files a statement into a government system and has **496 repositories**. **Same legislature, same
decade, same subject, one variable.**

🔴 **Commercial line for EMEA, and it is a refusal as much as a pitch:** do not sell CSDDD readiness as a
2026 engagement. **Sell the FLR screen that will be mandatory in December 2027 and reusable for CSDDD, and
tell the client the database is late — because the missing database is exactly what their competitors are
also waiting for.** The dated falsifier in #114 is also the region's project trigger.

📋 **Gaps:** **no primary legal instrument was read, sixteenth consecutive fleet pass**; France's *devoir de
vigilance* and Norway's Transparency Act were **not searched** (`devoir de vigilance` is at 0 in this KB);
and no German-language query was run, so **Germany's measured zero is weak** in exactly the way
healthcare-23 warned.


#### Added 2026-12-06 (pass 28) — the pre-market product register plane in EMEA: the only region on earth with an API on this register, and the only one with any supply at all — 47 repositories, of which one writes

**The duty.** Under **Regulation (EU) 2017/1369** the supplier must register each new model in **EPREL** before
the first unit is placed on the Union market — reported as in force since **2019-01-01**, with **more than 1.5
million models registered by spring 2023**. The **dealer** must then display the label **close to the price on
every listing where the product appears, including distance selling and list views with no add-to-cart**,
showing either the full label or the class arrow linked to the label and the product fiche. The Council records
**more than 30 ecodesign product groups, of which 15 carry an energy label**; scope is reported as expanding
continuously to 2027. EPREL's functioning rules are attributed to **Implementing Regulation (EU) 2024/994**.
⚠️ **All of the above are named-source search results. EPREL's own hosts were refused by this session's egress
proxy — see the channel gap.**

**The measurement, first-hand this pass:** `EPREL` **47**, `energy labelling` **279**, `energy label` **329**,
`energy efficiency class` **88**, `ecodesign` **137**, `product fiche` **30**.
★★★ **And the split that is the whole finding: 47 read the register, ONE writes to it** —
`Sschaefter/EPREL_Dataconverter`, unlicensed under 15 filename variants, 237 files / 76,061,699 B, automating
the filing by **driving the web form with Selenium and three copies of `geckodriver.exe`.**

⇒ 🔴 **EMEA IS THE REGION THAT PROVES THE API IS THE VARIABLE — AND THE REGION THAT PROVES AN API ONLY BUYS YOU
THE READ SIDE.** Permissive read-side supply exists and is real: `topten-dev/eprel-client` (MIT, npm, and
**written by Topten, an efficiency NGO rather than any obliged party**), `marcmarine/eprel-api-proxy` (MIT,
mandatory because the API is not browser-callable), `oisaev/eprel_collector` (MIT, and the only repo anywhere
that models the register **changing**), and `marcmarine/energy-label` (MIT, 5★, the only maintained renderer —
⚠️ **2 of the 15 labelled product groups**).

**The live legislative event, and it moves the money.** **COM(2026) 565 of 2026-06-24 / 2026/0169(COD)** amends
2017/1369 and 2020/740 and repeals 106/2008 and 174/2013: greying-out removed as unworkable, **the supplier's
label-image upload dropped because the registry generates the label itself**, fiches fully digital with wider
link/QR use. Council stage — compromise **12871/26**, document **15528/26 of 2026-11-06** (CODEC 2094).
⚠️ **Not adopted, not in the Official Journal per these results.** ⇒ **The supplier-side rendering problem is
being legislated away; the dealer-side display duty is not. Build dealer-side (Pattern 109).**

**The trap that is also the first invoice.** ⚠️ Reported since October 2024: unverified suppliers cannot
register and their models are **excluded from general searches and not exported through the API**. ⇒ 🔴 **A
dealer whose label display is API-driven renders a blank for those models — and the DEALER carries the
liability.** That is **Pattern 112**, it is a measurement rather than a build, and nobody in the client's
organisation knows the number.

**And the competitive fact.** `Facilo-es/labelfill` — a WooCommerce plugin doing exactly the dealer-side job,
**created 2026-11-14, pushed 2026-11-30, 18 files, 0★, GPLv2-or-later declared with no licence text, in
Spanish.** ⇒ **The EMEA gap is real and 22 days from being closed by someone else. Lead with that, not with the
gap.**

📋 **Stated gaps.** No primary EU text read; the UK's post-Brexit energy-labelling regime was **not** searched
separately (though `marcmarine/energy-label` ships GB support); Switzerland and Norway were touched only through
Google's feed spec; **CPNP, WEEE-producer and textile-fibre registers were measured for supply but their legal
texts were not read.**

#### Added 2026-12-06 (pass 29) — the repair & spare-parts obligation plane in EMEA: the only region whose instrument reaches a seller, the only region with a real repository, and the number the seller owes is implemented nowhere

**This is the region of the plane.** Directive (EU) 2024/1799 on common rules promoting the repair of goods
entered into force 2024-07-30, and **national measures apply from 2026-07-31** (Art. 22(1), third
subparagraph) — a date now **four months in the past**, which makes this a live duty and not a runway.

**What the directive puts on the manufacturer** — a duty to repair goods within the scope of Annex II, on
request, for a reasonable price.

**What it puts on the *retailer*, which is the part this KB cares about and the part the coverage buries:**

1. ★★★ **A private-label seller IS the manufacturer.** A seller that sells goods under its own brand is treated
   as the manufacturer for the purposes of the directive. ⇒ **Every grocery and electronics retailer with an
   own-brand range in scope has the full manufacturer repair duty, not the seller's lighter one.** For a
   European retail client this single sentence is usually the whole engagement.
2. ★★★ **The seller carries the remedy choice, and repair costs the seller 12 extra months.** Under the legal
   guarantee the seller must be able to inform the consumer about the choice between repair and replacement and
   about the effect of repair on the liability period — and **where the consumer chooses repair, the seller's
   liability period is extended by 12 months.** ⇒ **The retailer's deliverable on this plane is one number.**
3. **The European Repair Information Form (ERIF)** — Art. 4 and Annex I — is **optional for the repairer**, not
   the retailer. If used, it must be given **free of charge on a durable medium before the contract**, and
   **cannot be altered for 30 calendar days**; consumer acceptance inside that window binds the repairer to
   those terms. If not used, the repairer must still convey cost and terms before the consumer agrees.

⚠️ **Verification limit, stated plainly: `eur-lex.europa.eu` does not resolve from this environment.** The
primary text could not be read this pass. Items 1–3 come from compliance-commentary sites **plus one unusually
good secondary source: the source code of `afkzonagroup/fixform`**, whose `src/law.ts` pins
`applicationDate: '2026-07-31'` to Art. 22(1) third subparagraph and `MINIMUM_VALIDITY_DAYS = 30` to Art. 4(5),
and cites CELEX `32024L1799`, `32019L0771` and `31971R1182` (the rule for counting periods in days in EU acts).
**Code that cites its article numbers is better evidence than a blog, and it is still not the Official Journal.**
⇒ **`eur-lex.europa.eu` is now the top network-configuration item for this KB.** The 12-month extension in
particular is **a secondary claim carrying an exact number and it must be read against Art. 16 before it is
quoted to a client.**

**Transposition is visibly happening.** Ireland's implementing instrument — the **European Union (Common Rules
Promoting the Repair of Goods) (No. 2) Regulations 2026** — is published with business guidance by the CCPC. The
`(No. 2)` in the title is itself informative: there was a first set.

**France goes further than the directive, and it is the only display duty on earth on this plane.** The
*indice de durabilité* replaces the *indice de réparabilité*, scores out of 10, and adds reliability and
robustness to repairability. It must be shown **in-store on the shelf in immediate proximity to the product and
its price**, and **online on every purchase page at least as visible as the price** — the exact shape of pass
28's energy label. Scope: televisions and washing machines, with **electric bicycles, food processors, hair
dryers and audio speakers following during 2026**; **smartphones are excluded**; and **laptops and dishwashers
remain under the old *réparabilité* index** — so a French retailer displays **two indices on two scopes
simultaneously**. ⚠️ **Dates conflict across secondary sources**: one gives **2025-01-08** (TVs) and
**2025-04-08** (washing machines), another says these display the index **from January 2026**. Penalties quoted
range from **€3,000 / €15,000** (natural person / company, old index) to **up to €15,000** DGCCRF. **All
commercial blogs; Légifrance was not read.**

**Measured supply, 2026-12-06 — the only region with any, and it is one repository.**

| Query | `total_count` | What is actually there |
|---|---|---|
| `European Repair Information Form` | **1** | [afkzonagroup/fixform](https://github.com/afkzonagroup/fixform) — **Apache-2.0** (11,358 B · `cfc7749b96f6`) + NOTICE 620 B, created **2026-11-08**, pushed **2026-12-06**, 0★. Cloned: **83 files / 792,663 B**, 22 test files, 24 locales **verified by counting** `data/annex-i.json` (97,378 B, 24 entries) |
| `2024/1799` | **5** | Only one is relevant (the same repo). One other is a French-language **guide**, unlicensed |
| `reparabilite` | **4** | One real: `etalab/schema-indice-reparabilite`, **Licence Ouverte 2.0** (7,520 B · `6fa876f0d97f`) — **the API said `NOASSERTION`; the file is a genuine permissive grant.** It describes the **superseded** index and was last pushed **2024-10-11** |
| `indice de durabilite` | **2** | **Neither is the French index** — one is "durabilité professionnelle", one a QGIS *tourism* sustainability plugin |
| `Reparaturindex` | **0** | — |
| the **+12-month extension**, including inside `fixform` itself | **0** | `warranty period calculator` → **0** in any language |

⇒ ★★★ **THE REPAIRER'S FORM IS BUILT; THE SELLER'S ARITHMETIC IS NOT.** Four months into a live duty, the
*optional* artefact owed by the *repairer* has a production-shaped Apache-2.0 implementation written by a
two-person Lithuanian partnership in four weeks. The *mandatory* consequence owed by the **seller** — recomputing
a legal-guarantee period when a consumer elects repair — exists in **no repository in any language probed**, and
**France replaced a schema-backed index with one that has no schema repository at all** (the invented control
`etalab/indice-de-durabilite` is **dead**).

**AI-retail regional datum (secondary).** McKinsey estimates end-to-end AI transformation could unlock
**€240–320bn** across European retail over five years; a TCS study reports **only 24% currently use AI for
autonomous decision-making**. The **EU AI Act** remains the central instrument, with key provisions reported as
enforcing from **2026-08-02** and transparency duties for AI-generated or AI-manipulated content from August
2026 — relevant to this plane only indirectly, but note that **a generated repairability claim is an
environmental claim** and therefore lands in pass 22's plane as well as this one.

#### Added 2026-12-07 (pass 30) — the cancellation & auto-renewal plane in EMEA: the region with the strictest rule on earth for the cancellation page, and a 26-day-old proposal that may overwrite it

- ⏰ **The Digital Fairness Act was presented on 2026-11-11 — 26 days before this pass.** The Commission's
  stated aim is that consumers can **end contracts as easily as they start them**, and the proposal names
  **subscription traps, drip pricing and dark patterns** as manipulative digital-market practices. Commentary
  expects an **EU-wide cancellation button** to follow. ⚠️⚠️ **THE TWIST, AND IT IS THE OPPOSITE OF WHAT A
  STUDIO WOULD ASSUME: the DFA pursues FULL HARMONISATION (recital 11 as reported), so individual and
  *stricter* requirements of Germany's § 312k BGB could be DISPLACED rather than reinforced.** ⇒ **For once the
  EU instrument may *lower* a national ceiling. Do not promise a client that the German build is future-proof;
  promise that it is lawful today and flag the DFA as a live design risk.** ⚠️ **PRIMARY TEXT NOT READ — see
  the gap register; `commission.europa.eu` does not resolve in this environment.**
- 🥇 **Germany has the strictest cancellation-page rule measured on any plane in this KB.** **§ 312k BGB**, in
  force since **2022-07-01**, requires a cancellation button for online paid consumer contracts; the first
  button must be labelled **"Verträge hier kündigen"** or equally unambiguous wording. **A missing, hidden or
  mislabelled button, or a non-compliant confirmation page, triggers a Sonderkündigungsrecht — the consumer may
  terminate at any time without notice.** ⇒ **The remedy is not a fine, it is the loss of the contract term
  itself. That is a revenue consequence, not a compliance cost, and it is the strongest commercial argument on
  this plane.**
- **Two 2026 BGH rulings narrowed it further** (⚠️ **reported in law-firm commentary; case numbers and dates
  not confirmed against the court's own publications**): **I ZR 200/25, reported 2026-07-16** — the confirmation
  page may contain **only the cancellation form and the confirm button**; pause options, discounts and
  alternatives there **violate** § 312k and are actionable by Abmahnung. **I ZR 243/25, reported 2026-10-21** —
  the button is required **in apps**, not only on websites; and a service is "paid" only where the consumer owes
  **money**, so handing over **personal data alone does not** bring a contract in scope.
- ⇒ ★★★ **Germany and Colorado regulate the same pixel in opposite directions** (Colorado permits a retention
  offer beside an immediate-cancel button; Germany forbids anything but the form and the button). **Because
  Germany's is the strict superset, a German-compliant page is lawful in Colorado and a Colorado-compliant page
  is unlawful in Germany. Build the German page once.** See `intel/trends.md` trend 5.
- **The UK is unmeasured on this plane and that is a real gap.** The DMCC Act 2024's subscription-contract
  regime was **not** researched this pass; `AiSophical/FairCancel` *claims* UK coverage and the claim is
  unverified. **Do not take a UK engagement on this plane off this file.**
- **Supply: zero.** **`kundigungsbutton` → 0 repositories in all of GitHub**, four and a half years after
  Germany made that exact button mandatory and two BGH rulings into its interpretation. The CC-BY catalogue
  covers **30 jurisdictions and all 30 are US** — **`non-US-prefixed keys: NONE`**, measured. ⇒ ***!!! **THE
  STRICTEST RULE ON EARTH FOR THIS PLANE HAS NO OPEN-SOURCE IMPLEMENTATION AND NO OPEN DATASET. EVERY TOOL ON
  THIS PLANE IS AMERICAN. AN EMEA ENGAGEMENT STARTS FROM ZERO CODE AND ZERO DATA, AND THAT IS THE STRONGEST
  BUILD CASE IN THIS FILE.*** !!!***

**AI-retail regional datum (secondary).** The **EU AI Act Article 50** transparency obligations are reported
applying from **August 2026** (one source: enforcement of key provisions **2026-08-02**), reaching retailers
using virtual models, AI-generated advertising and customer-facing AI — **including UK retailers serving EU
customers**. **McKinsey** estimates **€240–320bn** of value from scaled end-to-end AI in European retail over
five years. Retail Insight Network reports AI as a standard tool across European retail with adoption split by
data maturity; a global TCS study finds only **24%** using AI for autonomous decision-making. **Kaspi.kz
(Kazakhstan) and its assistant Kasper** recur as the regional example.


#### Added 2026-12-08 (pass 31) — the total-price & mandatory-fee plane in EMEA: the only region where the duty is already horizontal, already enforced with turnover-based fines, and about to be re-enacted as a directly applicable Regulation

- 🥇 **The UK has the most developed version of this duty anywhere, and it has been live for twenty months.**
  The **DMCC Act 2024** consumer provisions, including the **drip pricing prohibition**, took effect
  **2025-04-06**. Under **s.230** the price shown to a consumer must include **any fee they cannot avoid**, and
  adding such a charge later in checkout is prohibited. The CMA published final price-transparency guidance
  **CMA209 on 2025-11-18**, which treats **booking, admin and service fees as standard and unavoidable** and so
  requires them **inside the headline price**, requires **mandatory order-level delivery charges in the
  headline from the outset**, and holds that **a charge remains mandatory if the only way to avoid it is to buy
  something else or pay for a membership.** Scope reaches anyone who sells, advertises, markets or promotes to
  consumers **at any point in the purchase process, including overseas traders targeting UK consumers.**
  **Penalties up to 10% of global turnover.** ⚠️ **Two reported enforcement actions could not be verified and
  are NOT citable: a £4.2 M penalty said to be the CMA's first major fine (April 2026) and a £45,000 fine
  against a gym franchise (October 2026).**
- 🔴 **Germany supplies the fact that corrected this pass's own rule table.** Under the
  **Preisangabenverordnung (PAngV)** the **Gesamtpreis** must include **VAT and all other price components**; a
  net price with a *"zzgl. MwSt."* note is insufficient; **§ 6** covers distance-selling price information
  including shipping; a price reduction must state the **lowest total price applied in the preceding 30 days**;
  and goods sold by weight, volume, length or area additionally require a **Grundpreis**. PAngV applies to
  consumer-facing offers only — **B2B is out of scope**. Enforcement runs through competitor and association
  warnings (*Abmahnung*) and injunctions. ⇒ **This is why the UK/EU figure in this pass's executed cart is 3030
  and the Californian figure is 2230: tax is inside the number here and outside it in the US** (`Pattern 124`).
  ⚠️ **Not citable:** a reported 2026 amendment raising the fine framework to **EUR 100,000** (one blog; another
  source says EUR 25,000), a claimed in-force date of **2026-06-19**, and a statistic that missing Grundpreis
  was **23%** of 2026 online-retail warnings.
- ⏰ **The EU would make the ban horizontal, and the proposal is 27 days old.** The **Digital Fairness Act** was
  tabled **2026-11-11** as **COM(2026) 1100 final**. It would **replace the Unfair Commercial Practices
  Directive with a directly applicable Regulation**, amend the **Consumer Rights Directive**, and revise the
  **CPC Regulation to give the Commission direct enforcement powers**. A standalone **dark-patterns ban at
  Article 10(1)** is backed by an **extendable blacklist in Annex I** covering fake scarcity and popularity
  claims, pre-ticked paid extras and cancellation flows harder than sign-up. **It would prohibit a first
  displayed price that omits foreseeable, unavoidable charges.** Price comparisons must use a competitor's
  current price, or for second-hand goods the new price. **Personalised pricing is not banned generally** —
  only profiling-based pricing aimed at consumers the trader knows with reasonable certainty to be **minors or
  otherwise vulnerable**. For dynamic ticket pricing, the trader must disclose **how many tickets are available
  at the advertised price and the maximum price**, and resellers must show the organiser's original total.
  ⚠️⚠️ **A PROPOSAL, NOT LAW. Parliament and Council will move the article numbers, and the numbers above come
  from law-firm commentary — the Commission's own PDF host does not resolve in this session.** Existing baseline
  remains **PID 98/6/EC** and **CRD art. 6(1)(e)**.
- ⇒ 🔵 **The structural contrast worth putting in a proposal: the EU is proposing a horizontal duty across all
  commerce while the US federal rule confined itself to two verticals.** EMEA is the one region where a
  retailer cannot treat this as a sector question.
- **Supply:** the MIT `dragonincjp-droid` auditor is the only permissive artefact naming the UK instrument in
  depth (**`DMCC` ×135, `CMA` ×46**), and `kinerette/claude-code-ecommerce-dark-patterns` (**MIT**, `DMCC` ×30)
  is the only **agent skill** on the plane. **Nothing implements PAngV, PID 98/6/EC or the DFA. 0★ across all
  of it.**

**AI-retail regional datum for this pass (secondary).** European retailers are moving from pilots to scaled
deployment across pricing, forecasting and customer experience, unevenly — larger retailers with better data
infrastructure move faster. **McKinsey puts end-to-end AI transformation at EUR 240–320 B of value across
Europe's retail sector over five years.** A TCS study finds only **24% using AI for autonomous
decision-making** (global, not EMEA-specific). The live regulatory instrument is the **EU AI Act, with key
provisions including Article 50 transparency applying from 2026-08-02**, reaching retailers who use virtual
models, AI-generated advertising or customer-facing AI. Kaspi.kz (Kazakhstan) launched an AI assistant,
**Kasper**, in July 2026.

#### Added 2026-12-09 (pass 32) — the product data-carrier & DPP plane in EMEA: the hardest dated duty in this KB's history at 71 days, and the only binding text in 32 passes that requires the open-source property by name

🔴 **THE CLOCK.** **Article 13(6) of Regulation (EU) 2023/1542: *"From 18 February 2027, all batteries shall be
marked with a QR code as described in Part C of Annex VI."*** **71 days after this pass.** No prior plane in
this KB has had an in-force, dated, horizontal obligation this close. 🔵 **Scope, settled against the text
because two vendors contradicted each other: the PASSPORT is narrow — LMT batteries, industrial batteries
>2 kWh, EV batteries (Art 77(1)) — and the CARRIER IS UNIVERSAL. Every other battery, including portable
cells on a shelf, needs a QR code resolving to the Art 13(1)–(5) label information, the declaration of
conformity (Art 18), the Art 52(3) report and waste-management information under Art 74(1)(a)–(f).**

🥇🥇🥇 **AND THE SENTENCE TO PUT IN THE PROPOSAL. Art 77(5):** *"All information included in the battery
passport shall be based on open standards and be in an interoperable format, transferable through an open
interoperable data exchange network **without vendor lock-in**, machine-readable, structured and searchable."*
⇒ ***!!! **THIRTY-ONE PASSES OF THIS KB HAVE ARGUED FOR OPEN SOURCE ON COST AND CONTROL. THIS ARTICLE ARGUES
IT ON LEGALITY. "Without vendor lock-in" is a characteristic the DATA is required to have, which makes a
closed, proprietary passport silo facially awkward under the very article that governs it.*** !!! ⚠️ **Do not
overclaim: it binds the DATA and the EXCHANGE NETWORK, not the tooling. A proprietary tool emitting
conformant, portable data is not excluded by its words.**

**The other provisions a delivery team must design to, all read from the article text:**

| Provision | What it requires | Engineering consequence |
|---|---|---|
| **Art 77(2)** | Three access tiers: public; notified bodies + market surveillance authorities + Commission; holders of a **legitimate interest** | **A per-attribute ACL by AUDIENCE.** No open commerce platform measured has one |
| **Art 77(3)** | QR code and unique identifier comply with **ISO/IEC 15459-1:2014, -2:2015, -3:2014, -4:2014, -5:2014, -6:2014** *"or their equivalent"* | Identifier scheme, not symbology. **Not 18004** |
| **Art 77(7)** | On repurposing, a **new passport "linked to the battery passport or passports of the original"**; custody transfers to the new operator, then to producer/PRO/waste operator | **A passport GRAPH with custody hand-off — the plural is in the text** |
| **Art 77(8)** | *"A battery passport shall cease to exist after the battery has been recycled."* | **A terminal state.** Nothing open models it |
| **Art 77(10)** + **ESPR Art 13(1)** | Upload the unique identifier to the Commission registry, due **19 July 2026** | Registry integration is a separate workstream from the passport itself |
| **ESPR Art 13(5)** | The registry's registration identifier *"shall not be deemed to be proof of compliance"* | 🥇 **The receipt is not a certificate. Say so before a client assumes otherwise** |

🔵 **The wider ESPR passport is NOT yet due and the honest timeline matters more than the hype.** As of
mid-September 2026 **no product-group delegated act under ESPR had been adopted**; **iron and steel** is
expected first (**Q4 2026**), with **textiles around Q3–Q4 2027**, and ESPR Art 4(4) prevents a delegated act
applying earlier than **18 months** after entry into force except in duly justified cases — **so textile
passports land around 2029, not 2026.** ⚠️ **One trade-compliance source claims mandatory textile DPP from
19 July 2026; that conflicts with the adoption status and with Art 4(4) and should not be repeated (`G32-2`).**
📌 **THE SEQUENCING SALE: batteries in 71 days is REAL and dated; textiles is a 2029 programme. A client told
otherwise has been mis-sold, and correcting them is the cheapest credibility Globant can buy on this plane.**

🟢 **And EMEA is where the usable commons lives.** [gs1/GS1_DigitalLink_Resolver_CE](https://github.com/gs1/GS1_DigitalLink_Resolver_CE)
(Apache-2.0, 66★, pushed the day of this pass) and
[eclipse-tractusx/industry-core-hub](https://github.com/eclipse-tractusx/industry-core-hub) (Apache-2.0, 26★,
37 forks) are both European-anchored, permissive and alive — **against the archived flagship
[digital-product-pass](https://github.com/eclipse-tractusx/digital-product-pass) and the unlicensed,
BMWK-funded [batterypass/BatteryPassDataModel](https://github.com/batterypass/BatteryPassDataModel). The
region that wrote the duty produced both the best and the worst-licensed artefacts on the plane.**

#### Added 2026-12-10 (pass 33) — the front-of-pack warning-label plane in EMEA: the region with the largest commons on earth, no mandatory rule anywhere in it, and its own scheme now before the Court of Justice

**EMEA is the softest region on this plane and the loudest.** There is **no mandatory front-of-pack scheme in
the EU**. Nutri-Score is **voluntary**, adopted by **seven to eleven countries depending on the source** (France,
Belgium, Germany, Luxembourg, the Netherlands, Spain and Switzerland in the narrower list; Portugal, Slovenia,
Austria and Romania in the wider one — **Switzerland is not an EU member**). The Commission **did not** propose
Nutri-Score as the harmonised EU label, and sources disagree about its position and about whether a harmonised
scheme remains in the legislative pipeline at all.

🔴 **And the scheme's legal basis is now in question. On 2026-06-26 the French *Conseil d'État* referred
questions on Nutri-Score's legal basis to the CJEU** — the answer will determine how far a Member State may
recommend or maintain a simplified label at all. A foodwatch-commissioned legal memo argues Member States **may**
make it mandatory nationally; **no country has.** Italy runs its own **NutrInform Battery**; the **UK and
Ireland** use voluntary **traffic lights**, with the **UK Nutrient Profile Model** doing the binding work in
advertising and placement restrictions rather than on the pack.

### 🥇🥇 The region's commons is the largest on earth and it exists under exactly one token

| Census token (2026-12-10) | Hits | Reading |
|---|---|---|
| `nutri-score` + `nutriscore` (English, the coined name) | **377 + 270** | The whole European commons |
| `"Nährwertkennzeichnung"` (German) | **1** — GPL-3.0, last touched 2019 | — |
| `"étiquetage nutritionnel"` (French) | **0** | **Nutri-Score's home country, exact zero** |
| `"NutrInform"` (Italian, Italy's own scheme) | **1** — 0★, no description | — |
| `"high in fat, sugar and salt"` (the UK's statutory phrase) | **0** | **exact zero** |
| `HFSS` (its acronym) | **963** | **entirely electromagnetic simulation — zero on-plane** |
| `"traffic light" labelling food` | **3** — one MIT UK calculator from 2019 | — |

📌 **The European commons is reachable ONLY under the scheme's coined English name. Census it in the local
language and the region looks empty; census the coined name and it looks abundant. It is the same corpus.** 🔵
**This INVERTS `media` pass 94's regional-vocabulary finding** — there, an English census *overstated* EMEA and
a local-language census *understated* it to zero. **Here neither language works and only the brand name does.
The general rule that survives both: prefer the coined proper noun to the legal term, and run both anyway.**

**The adoptable artefacts are thin for a region with 647 hits.** [thereforejs/foodlabel](https://github.com/thereforejs/foodlabel)
(**MIT**, 1★, 2026-10-24) is a library for **Regulation (EU) 1169/2011**, the mandatory nutrition declaration
the schemes all read from — ⚠️ `Flo0806/lmiv` carries a **byte-identical description** and no licence.
[MalteIwanicki/NutriScoreCalculator](https://github.com/MalteIwanicki/NutriScoreCalculator) (**MIT**) implements
the **2024 revised formula**, which most of the 377 predate. [Reyanda/uknpm](https://github.com/Reyanda/uknpm)
is the **UK Nutrient Profile Model in R** and is **MIT by its `DESCRIPTION` field** despite a `NOASSERTION`
badge. [food-nutrients/nutri-score](https://github.com/food-nutrients/nutri-score) is the **most-starred
dedicated calculator on GitHub (33★) and has no licence file and no commit in ~3 years** — it is what a star
sort recommends first and it is unadoptable.

🔵 **Africa, measured: [NPM-N/NPM-N-Calculator](https://github.com/NPM-N/NPM-N-Calculator) implements the
Nutrient Profile Model for Nigeria** and is the only African nutrient-profile artefact found — a single
unlicensed HTML page with no README. **Turkey has a 2026 rule on allergen and nutrition display for QR menus**,
and the only artefact targeting it, [kod16-tr/restaurant-menu-allergen-nutrition-compliance](https://github.com/kod16-tr/restaurant-menu-allergen-nutrition-compliance),
is delivered as an **Agent Skill under CC BY 4.0** — a content licence on executable instructions.

##### Opportunities — the voluntary-scheme and reputational plane · EMEA

| Opportunity | Why it is open | What to use |
|---|---|---|
| **Nutri-Score 2024-formula migration** | The algorithm was revised; **most of the 377 repos implement the superseded version**, and a retailer displaying the old grade is displaying a wrong grade | `MalteIwanicki/NutriScoreCalculator` (**MIT**) as the reference; `vogloblinsky/nutrition-web-components` (**MIT**) for the badge render — ⚠️ `default_branch` is `develop` |
| **CJEU-contingency design** | A referral is pending; a client hard-wiring Nutri-Score into a storefront is taking legal risk on a 2027 judgment | `P137` with the scheme as a **swappable Family C member** — the point of the parameter service is that a scheme can be withdrawn without a rebuild |
| **UK HFSS placement and advertising compliance** | The binding UK duty is **off-pack** (placement, advertising) and runs on the **UK NPM**; the statutory phrase returns **0** repositories and the acronym is unusable | `Reyanda/uknpm` (**MIT via `DESCRIPTION`**) is the only implementation found. **Verify the R package runs before quoting it (`G33-9`)** |
| **1169/2011 as the common substrate** | Every EMEA scheme computes from the mandatory declaration, and that declaration is the same everywhere in the EU | `thereforejs/foodlabel` (**MIT**); treat the panel as the stable layer and the scheme as the volatile one |

⛔ **UNMEASURED in this region: no EUR-Lex, gov.uk, or national ministry page was read** (hosts unreachable);
**the CJEU referral, the 7-vs-11 country count and the Commission's position all rest on trade press and one
advocacy-commissioned memo that disagree with each other** (`G33-16`); **Italy's NutrInform parameters were not
retrieved**; **the UK NPM's own scoring table was not read**; and **no EMEA procurement notice or tender was
found for this plane.**

#### Added 2026-12-10 (pass 34) — the fiscal-interchange plane in EMEA: four national mandates land inside fourteen months, and the region's chosen substrate is permissively licensed all the way down

⏰ **This is the densest cluster of hard dates on this plane anywhere in the world.** Poland's **KSeF** became
mandatory for large taxpayers **2026-02-01** and for other taxpayers **2026-04-01**, with the residual
small-business exemption (monthly turnover documented outside KSeF under **PLN 10,000**) ending **2027-01-01**;
one source adds that penalties are deferred to **2027-12-31**. France's mandate began **2026-09-01** for large
and intermediate enterprises, with **SMEs and micro-enterprises from 2027-09-01**. Germany has required
*receipt* since 2025 and requires *issuance* from **2027-01-01** above **€800,000** turnover (a universal phase
is given as 2028 by one source and left open by another — `G34-3`). Slovakia introduces domestic B2B
e-invoicing over a **Peppol-based five-corner model from 2027-01-01**. 🔴 **All of these come from vendor and
aggregator trackers (`G34-1`) and must be confirmed against the tax authority before a client plan cites them.**

🥇🥇 **THE STRUCTURAL FINDING FOR THIS REGION, AND IT IS THE ONE THAT MAKES THE WORK CHEAP: EMEA converged on
EN 16931 + Peppol, and the entire open toolchain for it is PERMISSIVE.** Measured from bytes this pass:
[phax/ph-ubl](https://github.com/phax/ph-ubl) **Apache-2.0** (the UBL/CII binding substrate under most Java
e-invoicing), [ZUGFeRD/mustangproject](https://github.com/ZUGFeRD/mustangproject) **Apache-2.0** (library *and*
validator), [stephanstapel/ZUGFeRD-csharp](https://github.com/stephanstapel/ZUGFeRD-csharp) **Apache-2.0**,
[easybill/e-invoicing](https://github.com/easybill/e-invoicing) **MIT**, [phax/peppol](https://github.com/phax/peppol)
**MIT**. **One standard, four languages, no copyleft.** 📌 **This is the strongest confirmation of pass 34's P1
prediction: a format that RIVALS and a TAX AUTHORITY must all parse forces a permissive grant.**

⚠️ **Two licence traps specific to this region, both read from bytes.**
[phax/phoss-smp](https://github.com/phax/phoss-smp) — the Peppol **SMP server**, the piece you actually deploy —
is **split**: `phoss-smp-backend` is **MPL-2.0** and *"all other projects"* are Apache-2.0. **Weak copyleft on
the component you are most likely to modify.** And [gflohr/e-invoice-eu](https://github.com/gflohr/e-invoice-eu)
(394★, the most complete EN 16931 toolchain by feature count) is **WTFPL v2** — permissive in effect, **but
rejected by name in many corporate legal reviews.** 🔴 **Flag it before an architect builds on it, not after.**
🔵 Also stale-but-top-ranked: [italia/fatturapa-php-sdk](https://github.com/italia/fatturapa-php-sdk) **last
pushed 2018-10-27**.

**Adoption and the other regulatory clock.** McKinsey estimates end-to-end AI transformation could unlock
**€240–320 bn** across European retail over five years; adoption is uneven, with larger retailers moving faster
on better data infrastructure. The **EU AI Act** begins enforcing key transparency and governance provisions
**2026-08-02**, which lands on customer-facing AI, AI-generated advertising and virtual models — **a separate
duty from e-invoicing, on a separate clock, and both hit the same retail IT budget in the same year.**

##### Opportunities — the deadline-dense plane · EMEA

| Opportunity | Why it is open | What to use |
|---|---|---|
| **Poland KSeF remediation for retailers already inside the mandate** | Live since 2026-02-01/04-01 with the exemption closing **2027-01-01**; penalties reportedly deferred to 2027-12-31, so **non-compliant retailers exist right now and know it** | `Pattern 145` to verify licences, then `ph-ubl` (Apache-2.0) for UBL binding behind the client's ERP |
| **France SME wave ahead of 2027-09-01** | Large enterprises went first, so **the SME tier is the next 12 months of work** and the integrators are already busy with large accounts | [easybill/e-invoicing](https://github.com/easybill/e-invoicing) MIT for EN 16931/Peppol BIS; permissive, so client code stays clean |
| **Germany issuance readiness above €800k by 2027-01-01** | Receipt has been required since 2025, so clients have half a stack and a false sense of readiness | [ZUGFeRD/mustangproject](https://github.com/ZUGFeRD/mustangproject) Apache-2.0 — **it validates as well as generates**, which is the half clients lack |
| **Peppol SMP hosting with the MPL boundary drawn properly** | `phoss-smp`'s backend is **MPL-2.0** while the rest is Apache-2.0; most teams will not notice until review | Deploy `phoss-smp`, keep modifications to the MPL-2.0 backend in separate files and publish them — that is all MPL-2.0 asks |
| **Deposit-return scheme tooling — a true greenfield** | `"deposit return scheme"` returns **3 repositories on all of GitHub**, against a live EMEA regulatory wave | **No incumbent to compose with.** Cheapest "we wrote the reference implementation" position on this plane |

⛔ **UNMEASURED in this region: no EU, Polish, French, German or Slovak government host was read** (`G34-1`);
**ViDA's own texts were not retrieved**; **Germany's universal phase is disputed between sources** (`G34-3`);
**no EMEA procurement notice, tender or price was found**; and **Africa and the Middle East were not reached at
all — tenth consecutive pass — which on this specific plane omits Saudi Arabia's FATOORA and Egypt's mandate,
two mature regimes that belong in this table** (`G34-6`).
#### Pass 35 (2026-12-11) — the restricted-substance retail gate

**The duty, EU shape: detect, refuse, report in 24 hours, retain 18 months.** Regulation **(EU) 2019/1148**
requires economic operators **and online marketplaces** to maintain *"appropriate, reasonable and proportionate
procedures to detect suspicious transactions, adapted to the specific environment in which the regulated
explosives precursors are made available"*. A suspicious or **attempted** transaction must be reported **within
24 hours** of the operator considering it suspicious; the operator **may refuse** the sale; records are retained
**18 months**; Member States run **24/7 national contact points**. The Commission's review was due
**2 February 2026**, and a staff working document (**SWD(2026) 241**, 17 July 2026) evaluates the regime and
notes it applies to **a limited number of substances**.

**National implementation is live and recent.** Ireland gave the Regulation full effect by **S.I. No. 66 of
2026**, designating **An Garda Síochána** as national contact point, and issued guidance **GD 4/2026** for
economic operators.

**The UK diverges, and is mid-change.** The **Poisons Act 1972** with the **Control of Poisons and Explosives
Precursors Regulations 2023** splits substances into **regulated** and **reportable**: regulated explosives
precursors may be sold only to a holder of an **EPP licence**, with the retailer checking photo ID against the
licence, confirming quantity and concentration fall within its conditions, and **recording the transaction on
the back of the licence itself**. Supplying professional users requires additional verification of the business.
A Home Office consultation ran **2026-10-01 → 2026-11-11** proposing **ricin** (castor beans) and **abrin**
(rosary peas) as regulated poisons, and moving **sodium nitrite**, **potassium nitrate** and **sodium nitrate**
to regulated above **10 % w/w**, with **calcium nitrate tetrahydrate** added as reportable. The licence fee has
been **£39.50 since 2015** and an increase was proposed. 🔴 **The outcome is unknown (`G35-5`) — do not price on
the proposals.**

**Opportunity.** 🥇🥇 **EMEA has the strongest duty on this plane and the clearest deliverable: a 24-hour
reporting obligation with a 27-way-divergent national contact point layer and an 18-month retention rule.**
The Regulation names **online marketplaces** explicitly, which pulls the duty into e-commerce — where this KB
already has agentic-commerce engagements. Measured open-source support: **one repository, the UK regulator's own
licence-application form** (`explosives precursor` = 1). `EPP licence` = 0, `poisons licence` = 0.

🥇 **The sharpest single sale in the region:** the UK's *"record the transaction on the back of the licence"*
is a **paper artefact in 2026**, performed at a counter, with an auditable statutory obligation and **no
software**. Digitising it is a small, concrete, demonstrable engagement — and the regulator's own MIT form
(`Pattern 149`) supplies the field list.

**Regional AI context:** McKinsey/EuroCommerce (June 2026) size the European retail AI opportunity at
**€240–320 bn**, finding that **scaling** rather than starting is the constraint. EU AI Act transparency
provisions apply from **2 August 2026** and reach customer-facing retail AI, including UK retailers serving EU
customers.

#### Pass 36 (2026-12-11) — the product-identification plane: the only region where the identifier duty is statutory, and the only one where public law may compel a private vocabulary

**EMEA is the one region on this plane with a real legal instrument, and it is ESPR** (Regulation (EU)
2024/1781). Measured state, all **secondary** (`G36-1` — `eur-lex.europa.eu` is blocked to this session):

- The Commission was required to stand up the **central Digital Product Passport registry by 2026-07-19** — an
  infrastructure deadline on the Commission, not on business. One secondary source reports it **opened
  2026-07-20**, with **Implementing Regulation (EU) 2026/1778 effective 2026-08-06**.
- 🟢 **The battery passport, 2027-02-18, is the first product-specific obligation with a fixed date.** It is
  the only date on this plane a studio can safely scope a deadline-driven engagement to.
- **Harmonised standards were cited in the Official Journal on 2026-07-15** (Implementing Decision (EU)
  2026/1736), reportedly covering six of eight standards, with **EN 18219 / EN 18220** named for Digital Link
  resolution.
- Other categories carry **indicative** adoption years only; as of June 2026 **no product-specific delegated
  act had been adopted**, with iron and steel reported first and textiles, aluminium, tyres, furniture and
  mattresses following 2027–2029, each typically with an 18-month transition after adoption. ⇒ **Everything
  except batteries is unpriceable today.**

🔴 **The finding that makes EMEA strategically distinct, and it is a question rather than a fact (`G36-3`):
vendor guides assert that every in-scope product must carry a *GS1* Digital Link QR code and that other formats
fail Article 10. That is interpretation; the regulation text was not reachable.** But if it is correct, then
**EU public law compels the use of a vocabulary that GS1 licenses on a royalty-free, NON-SUBLICENSABLE,
non-transferable basis to its own beneficiaries** (`T36-1`). **That is a genuinely novel regulatory shape — a
statutory duty dischargeable only through a private membership licence — and it is worth a dedicated pass.**

**The engagement:** a **DPP data-readiness audit** scoped to the battery deadline, built on
`openepcis/openepcis-dpp-ready` (Apache-2.0, already in this KB) and `odal-node/dpp-core` (Apache-2.0, pass 8),
with the Digital Link layer from `Pattern 155`. 📌 **Put the `G36-3` licensing risk in the proposal, not in the
retrospective** — a client who discovers mid-build that compliance requires a GS1 membership they do not hold
will blame the integrator.

⚠️ **Non-EU EMEA was not reached**, and **Africa and the Middle East remain unmeasured for a twelfth
consecutive pass** (`G36-7`). This section is EU intelligence labelled EMEA, and the label overstates it.

#### Added 2026-12-12 (pass 37) — the consumer-review integrity plane in EMEA: the only duty in this KB phrased as ENGINEERING rather than prohibition — and the pass that finally put the "MEA" in EMEA

🔧 **A correction to this section's own standing caveat.** The note above records that "this section is EU
intelligence labelled EMEA, and the label overstates it" (`G36-7`, twelve consecutive passes). **This pass
probed MEA and the blank broke — see the Saudi Arabia block below. The label no longer overstates it.**

**UK — the strongest engineering duty measured on any plane in this KB.** Under the **DMCC Act 2024**, banned
practices have applied **since April 2025**: fake reviews, **undisclosed incentivised reviews**, concealing
negative reviews, misleading star ratings. 🥇 **And beyond the prohibitions there is a POSITIVE duty: a
business must not publish consumer reviews without taking "reasonable and proportionate steps" to prevent fake
and misleading ones appearing.** 🔴 **The CMA is not required to prove actual consumer harm.** Penalties reach
**10% of global turnover**.

**Enforcement is live and its shape is instructive. The CMA opened its first formal fake-review cases on
2026-03-27**: one into **whether one-star reviews were withheld from publication** on a car-sales platform, one
into **whether staff were asked to write positive reviews** about a funeral operator. ⇒ 🥇 **Both measured cases
are INTERNAL PROCESS failures, not external attack. The first deliverable is an audit of the client's own
moderation rules and incentive schemes.** ⚠️ Sources disagree on whether the CMA's promised update landed in
September 2026 or is due winter 2026/27 — **unresolved**.

**EU — the oldest prohibition, and a live legislative overlay.** Fake reviews have been a **banned practice
since May 2022** under the Omnibus/UCPD Annex I regime, and traders must state whether and how they ensure
published reviews come from actual purchasers. The **Digital Fairness Act was announced in June 2026** with
fake and **incentivised** reviews among its topics ⇒ **expect the incentivised-review disclosure line to move;
do not design a client's programme as if the May 2022 baseline is the end state.**

**🌍 MEA — Saudi Arabia, and this is the newest fake-review statute on earth as of this pass.** The Kingdom's
**first comprehensive Consumer Protection Law** was approved by the **Cabinet on 2026-11-10** and published in
the **Official Gazette on 2026-11-27**; it **explicitly bans fake reviews and manipulated ratings**, takes
effect **180 days after publication (≈ 2027-05-26)**, carries fines **up to SAR 8 million (~US$2.13 m)** with
**prison terms up to two years reported**, **replaces** the Anti-Commercial Fraud, E-Commerce and Commercial
Data laws, and **reaches businesses selling into the Kingdom from abroad**. 🥇 **It is the ONLY duty on this
plane that is enacted but not yet operative — roughly a 165-day runway from this pass — which makes it the
only one sellable as preparation instead of remediation (`Pattern 161`).** 🔴 **Secondary sources only, and
they disagree on the gazette date; the UAE position (fake-review campaigns reportedly reachable under the
Cybercrimes Law) is vendor-blog sourced and NOT CITABLE; South Africa returned nothing; the rest of Africa
unprobed (`G37-1`).**

**Opportunity.** 🥇 **Sell "reasonable and proportionate steps" as a SYSTEM in the UK, because a prohibition
can be satisfied by a policy and a duty of steps cannot** — the deliverable is the **immutable per-review
decision record**, not the classifier (`Pattern 159`). Then re-sell the same system into KSA against a dated
deadline. **Substrate: `saleor` (BSD-3-Clause) for a single auditable GraphQL chokepoint, or `bagisto`/`Sylius`
(MIT).** 🔴 **Do not propose `nopCommerce` for white-label EMEA retail: its licence requires "powered by
nopCommerce" on every UI screen (`T37-5`).**


#### Added 2026-12-12 (pass 38) — the net-quantity & unit-price plane in EMEA: the spec arm is OPTIONAL, and that single word explains why it has zero repositories

**Both duties are EU-wide and long-standing:**

| Instrument | In force | What it requires |
|---|---|---|
| **Dir 98/6/EC Art. 4** — price indication | Since **1998** | Unit price (price per kg/L/m/m²/piece) indicated for products sold by quantity. **No format specified.** |
| **Dir 76/211/EEC** + **Dir 2007/45/EC** | 1976 / 2007 | The **average quantity** system for prepackages; nominal quantity ranges |
| **OIML R 87:2016** | — | The method: multistep sampling plan, T1/T2 tiers, tolerable negative error table |
| **WELMEC Guide 6.3 (2024)** | current | The working document EU market-surveillance actually uses |

🥇🥇 **THE FINDING, AND IT IS THE CLEANEST EXPLANATION OF A ZERO THE FLEET HAS: THE "℮" MARK IS OPTIONAL FOR
THE PACKER.** It is a **passport, not a mandate** — a packer who applies it may sell across the EU on the
average-quantity control system. ⇒ 📌 **An optional specification is the weakest possible case for Trend
148: no deadline AND no obligation to adopt. `"OIML R87"` = 0 repositories is exactly what that predicts.**
This is the pitch: the ℮ system is an **enabler of cross-border trade**, which is a far better conversation
than a compliance threat.

**Also live in EMEA retail in 2026** (carried elsewhere in this KB, noted here for engagement scoping):
**PPWR applies from 2026-08-12** (incl. PFAS limits in food-contact packaging, recyclability and reporting);
**AI Act transparency obligations for AI-generated content from August 2026**, with EuroCommerce lobbying to
exclude some AI-generated advertising. One June-2026 report: **95% of European retailers using or testing AI
in marketing/e-commerce, but only 5% reporting scalable ROI.**

⇒ 📌 **Sell into the 90-point gap between 95% testing and 5% returns.** On this plane the gap has a precise
shape: four platforms already model units of measure, none computes a lawful unit price, and the ℮ system
is an opt-in trade advantage nobody has automated.

#### Added 2026-12-13 (pass 39) — tax determination in EMEA: the FORMAT arm is a dated project and the DETERMINATION arm is where the commons runs out

**EMEA is the only region with a dated clock, and the clock is on the document, not on the decision.**

| Jurisdiction | Obligation | Date |
|---|---|---|
| **Belgium** | Structured domestic B2B e-invoicing via Peppol | **2026-01-01**, with a 3-month penalty tolerance through Q1 2026 |
| **Poland (KSeF)** | Mandatory issuing, 2024 sales > PLN 200m | **2026-02-01** |
| **Poland (KSeF)** | All other taxpayers | **2026-04-01**; smallest sellers **2027-01-01** |
| **France** | Large and mid-sized companies | **2026-09-01** |
| **France** | SMEs and micro-businesses | **2027-09-01** |
| **Germany** | Issuing, turnover > €800,000 | **2027-01-01** |
| **Germany** | All issuers | **2028-01-01** |
| **Spain** | Turnover > €8m / all others | **2027-10-06** / **2028-10-06** ⚠️ `G39-2` |
| **EU — ViDA** | Intra-EU B2B digital reporting; **EC Sales Lists abolished** | **2030-07-01** |
| **EU — ViDA** | Commission interim evaluation (may propose postponement) | **2033-03-31** |
| **EU — ViDA** | Member states with qualifying pre-existing domestic real-time reporting align | **2035-01-01** |

Instrument: **Council Directive (EU) 2025/516**. ⚠️ **Germany's 2027 date is reported as standing despite a
request to postpone it.** ⚠️ **A legacy-VIES phase-out at 2032-07-01 appears in ONE source and is NOT
citable** (`G39-3`).

🥇🥇 **THE STRUCTURAL FINDING, AND IT IS THE PASS HEADLINE IN REGIONAL FORM.** EMEA has, on the **format**
arm, everything `healthcare`'s `Trend 148` says is required — **a single machine-readable spec (EN 16931)
and deadlines already live** — and the format arm is correspondingly **populated: 14 badge-permissive repos,
16 counting the two `T39-7` recoveries**, led by `ZUGFeRD/mustangproject` (512★ Apache-2.0), `horstoeko/zugferd` (449★ MIT) and
`stephanstapel/ZUGFeRD-csharp` (394★ Apache-2.0). On the **determination** arm — *which rate applies* —
EMEA has **no dated mandate, no spec, and 27 member states of enumerable rules**, and the commons produced
exactly one dominant engine: **[`laravel/vat-calculator`](https://github.com/laravel/vat-calculator), 1,286★
MIT**, plus `wbond/vat_moss-python` / `vat-moss.js` (65★ / 51★ MIT) for place of supply.

⇒ 📌 **EMEA is the region where the two causes are visible side by side: a near-dated spec fills the format
tier, and low cardinality fills the determination tier WITHOUT either a spec or a date.** That is why this
KB now locates the variable in **cardinality** (`R39-1`) rather than in specification.

🥇 **THE SALES CONSEQUENCE: EMEA is the one region where "build it on open source" is an honest answer to
the determination question.** 27 states × B2B/B2C × a handful of rates is enumerable, a 1,286★ MIT engine
already exists, and the rate tables are permissive and maintained
([`vatnode/eu-vat-rates-data`](https://github.com/vatnode/eu-vat-rates-data) 12★ MIT, official-source,
daily-checked, 45 European jurisdictions; [`ibericode/vat-rates`](https://github.com/ibericode/vat-rates)
84★ MIT; [`kdeldycke/vat-rates`](https://github.com/kdeldycke/vat-rates) 102★ BSD-2-Clause for digital
services). **Lead with the format deadline, because that is what has a date — then sell determination as
the thing the deadline will expose.**

⚠️ **Licence discipline just moved in the studio's favour here** (`T39-7`): `gflohr/e-invoice-eu` (395★) is
**WTFPL v2** and `akretion/factur-x` (318★) is **BSD-3-Clause**, both badged `NOASSERTION`. **713★ of
EMEA format foundation is importable that a badge-only reading would have excluded.** Still genuinely
unlicensed: **`OpenPeppol/peppol-bis-invoice-3` (161★) — the standards body's own repository.**

**MEA, inside this region's vocabulary:** the blank did not re-form, but it is **format-only** —
[`nowa070-collab/zatca-kit`](https://github.com/nowa070-collab/zatca-kit) (MIT, Saudi ZATCA/Fatoora QR +
UBL), [`balwahidi/jofotara-kit`](https://github.com/balwahidi/jofotara-kit) (MIT, Jordan ISTD sandbox),
`DoubleH10/zatca-mcp` (NOASSERTION), `aghfatehi/laravel-zatca` (no licence). **All below the ≥10★ floor.
No MEA determination code was found in any licence** — stated as an informed gap, not offered as substrate.

📌 **Regional AI context, for the same buyer meeting:** the **EU AI Act** begins enforcing key provisions
**2026-08-02** including transparency duties for certain AI-generated content, which reaches retailers using
AI-generated advertising or virtual models; McKinsey puts €240–320bn of value across European retail over
five years. **These are different budgets from tax determination; keep the proposals separate.**

#### Denied-party & export-control screening plane — added 2026-12-13 (pass 40)

🥇🥇 **EMEA is the dated arm AND the gated one, and the gate is the commercial opening.** The EU
consolidated financial-sanctions list (FSF) is machine-readable — XML 1.1, XSD/DTD, a separate
`DELTA.xml` update structure — **but access requires an EU Login account and a generated token.**

⇒ 🥇 **That gate is precisely the gap `opensanctions` exists to fill, and it is `R40-1`'s mechanism caught
in the act:** where the state publishes canonically and freely (US), the commons consolidates and the
vendor's moat moves to operation; where the state publishes behind an account (EU), a **republisher**
becomes structurally necessary. 🔴 **`G40-2`: whether that token is obtainable programmatically decides
whether an EMEA engagement can self-host the corpus or must depend on a republisher. It is the single
highest-value unknown on this plane and it is one account signup away — I did not test it.**

| Date | Instrument | What it does | Confidence |
|---|---|---|---|
| **2026-04-23** | **20th sanctions package** adopted | Tanker-sale **due diligence** + a mandatory pass-on *"no Russia"* clause; 🥇 **the anti-circumvention tool activated for the FIRST time**; transactions prohibited with agents in Russia and third countries facilitating bypass | Medium — secondary, ⚠️ `G40-4` |
| **2026-07-23** | **21st package** (per one source) | **51 entities** added to the dual-use export-control list, incl. suppliers in **China, India, Kazakhstan, Kyrgyzstan, Türkiye, UAE** | Medium — ⚠️ `G40-4` |
| **2026-11-23** | **22nd package PROPOSED** | Presented by the Commission President; 🔴 **NOT adopted as at this pass** | Medium |
| **Dec 2023** (in force) | **12th package** no-re-export clause | Exporters of listed goods to non-EU, non-partner countries must contractually prohibit re-export to Russia. 📌 **Explicitly NOT required in intra-EU contracts** | Medium-high |
| Nov 2026 | Council listings | 12 individuals and **101 entities**, 🥇 **including individuals linked to the e-commerce companies Wildberries and Ozon** | Medium |

⇒ 📌 **The EMEA sale is a CONTRACT-CLAUSE engine plus a screening gate, and the two are different
products.** The no-re-export clause is a *document* obligation on the exporter of listed goods; the
screening gate is a *decision* obligation at checkout and fulfilment. **A studio that conflates them will
build the wrong one** — pass 34 already spent the document arm of retail's fiscal plane and the same
distinction applies here.

🔴 **Citability: every date above is SECONDARY** (law-firm summaries and newsletters that agree with each
other), **package numbering and dates DISAGREE across sources**, and **Regulation 833/2014 as amended was
NOT read** (`G40-1`, `G40-4`). **Cite the existence of the clause regime; never an article number.**

📌 **Regional AI context, for the same account but a different buyer:** McKinsey puts end-to-end retail AI
at **€240–320bn** of European value over five years, while TCS finds only **24%** of European retailers
using AI for autonomous decision-making — and the EU AI Act's **Article 50** transparency duties have
applied since **2026-08-02**. **MEA, inside EMEA in the closed vocabulary: no screening-specific
open-source tier was found at any star level. An informed gap, not a foundation.**

#### Added 2026-12-13 (pass 41) — restricted substances: the revision is DEAD, enforcement is the budget, and the duty is a FILING

**The mandate, dated.** The Commission **shelved the comprehensive REACH revision**: the Commissioner told
Parliament on **2026-04-27** that REACH would not be opened "at this point," and no legislative proposal had
been published as of **2026-10-09**. ⇒ 🥇 **The spend moved from *prepare for a new regulation* to *survive
enforcement of the existing one*** — stated priority is **customs controls and market surveillance**.
ECHA's **REF-12** project reportedly found **1 in 3** substances in imported mixtures lacked registration
and **16%** of inspected restricted substances were non-compliant. The **SVHC Candidate List** stands at
**253 entries** (34th update: n-hexane and BPAF); **SCIP notification** is owed where an article contains
**> 0.1% w/w** of a Candidate List substance, with the February additions due **2026-08-04**. Member-State
enforcement is itself inconsistent, which is a design constraint, not a footnote.

🥇 **The opportunity: this is the only region where the deliverable is a FILING, and that changes who buys.**
A SCIP notification requires the **component tree** — it cannot be produced from a storefront record. ⇒
**The buyer is whoever owns the PIM/PLM and the supplier-declaration process, not the e-commerce team**
(`verticals/solutions.md`, pass 41). 🔴 **The most common engagement failure on this plane is scoping an
EMEA SCIP duty onto a commerce platform that has no bill of materials.** If the client's PIM has no BoM,
the honest first deliverable is the BoM.

🥇 **Second opportunity — enforcement-era evidence.** With the revision dead and customs the priority, the
sellable artefact is the **dated evidence record** (`compose/patterns.md` `P184`): *what did the Candidate
List say on the day we shipped?* A product assessed against an older list goes non-compliant **with nobody
touching the product**, and supplier declarations do not refresh themselves.

⚠️ **Supply, measured:** `SCIP ECHA` returns **0 repositories**. `"candidate list" chemical` returns **0**.
`"substance of very high concern"` returns **1** (a 0★ food-contact R package). The one artefact that
queries ECHA's Candidate List by CAS number — [`lordmacu/echa-svhc`](https://github.com/lordmacu/echa-svhc)
— is **0★ and has no licence file.** 🔴 **And the token `ECHA` returns 13,971 repositories of which the top
ten are entirely Apache ECharts (67,936★).** A buyer searching their own regulator's name finds a charting
library.

⚠️ **Citability (`G41-2`, `G41-4`): the 34th update's date is contradictory (2026-01-21 vs 2026-02-04) —
cite "253 entries, 34th update, early 2026" and no day. The REF-12 percentages come from a single vendor
summary and were NOT confirmed against ECHA.**

#### Added 2026-12-13 (pass 42) — tariff classification: the deepest PERMISSIVE ESTATE on earth, published by a tax authority, at ~58 stars

🥇🥇 **The finding.** **HM Revenue & Customs publishes its production customs estate as Apache-2.0 and
maintains it daily, and the market has not noticed.** Every repository below was pushed between
**2026-11-16 and 2026-12-12**.

| Role | Repo | ★ |
|---|---|---|
| Public ruling intake | `github.com/hmrc/binding-tariff-trader-frontend` | 6 |
| 🥇 **Officer-side adjudication UI** | `github.com/hmrc/tariff-classification-frontend` | 2 |
| Case-data backend | `github.com/hmrc/binding-tariff-classification` | 1 |
| Evidence store | `github.com/hmrc/binding-tariff-filestore` | 2 |
| Published rulings | `github.com/hmrc/binding-tariff-ruling-frontend` | 1 |
| Declaration submission API | `github.com/hmrc/customs-declarations` | 9 |
| Export declarations | `github.com/hmrc/customs-declare-exports` | 4 |
| Trader data store | `github.com/hmrc/customs-data-store` | 4 |

**≈ 58★ across 20+ repositories for a complete national customs platform.** Stack: Scala/SBT, MongoDB ≥6,
Service Manager 2, Moto-faked S3 — the cost of admission; the information architecture is the prize
(**Pattern 189**).

**The clock.** **Regulation (EU) 2026/2108** — the new Union Customs Code — **entered into force
2026-09-20** (Parliament adopted 2026-09-16; Council 2026-09-03). It creates the **EU Customs Authority in
Lille**, the **Customs Data Hub** (phased, the central access point by **2034**, e-commerce consignments
reported from **2028-07-01**), and a **Trust and Check** trader status alongside AEO. Already in force:
**€3 duty on low-value parcels since 2026-07-01**; **a €2 Union handling fee and MANDATORY PRODUCT
IDENTIFIERS from 2026-11-01** for B2C consignments ≤ €150 (merchant SKU, manufacturer part/model number,
or GTIN/EAN/UPC).

🥇 **The commercially decisive detail: the €2 fee is reported to be charged PER DISTINCT HS CODE**, so a
parcel holding two t-shirts and a pair of shoes is two lines. **Classification now drives a per-line fee,
not only a duty rate** — which turns classification accuracy into a direct, measurable cost line for every
non-EU e-tailer. ⚠️ **Legal basis is contradictory across sources** (Art. 20 of Reg 2026/2108 vs Delegated
Reg (EU) 2026/2152) — **cite the duty, not the article** (`G42-3`).

**Other regional supply:** Odoo + OCA `intrastat-extrastat` (**AGPL-3.0**) is the only mainstream ERP with
a real free HS data model, carrying HS codes in **NL/EN/FR/DE** and duty rates by country-of-origin × HS
code; `AlexKorWeb/TNVED_BOT` (1★, no licence) suggests **EAEU TN VED** codes from the official reference
base; `easytull/customs-declaration-sweden` documents Swedish declaration practice.

**Opportunity:** **lift the HMRC architecture for any EU determination workflow** (it is Apache-2.0 and it
is the artefact nobody specifies correctly), and build the **per-HS-line fee optimiser** the €2 rule just
created. **Adoption context (secondary):** McKinsey puts end-to-end AI value in European retail at
**€240–320bn** over five years; a TCS study reports only **24%** using AI for autonomous decision-making;
EU AI Act transparency provisions bite from **2026-08-02**.

#### Added 2026-12-13 (pass 43) — deforestation-free due diligence: the mandate is seventeen days out, the regulator published an endorsement instead of an engine, and one of the three tools it endorsed dies the day after it applies

**The mandate, with every amendment this pass could verify:** **Reg (EU) 2023/1115** applies to **large and
medium operators and traders from 2026-12-30**; **micro and small operators outside timber from
2027-06-30**. The application date was moved back twelve months by **Reg (EU) 2025/2650** (from
2025-12-30). The Commission published a **simplification package in May 2026** and stated the date **will
not be postponed again**. **Delegated Reg (EU) 2026/2102** removed **cattle hides, skins and leather** from
scope and narrowed some rubber and seat entries, effective **2026-09-18**. Country benchmarking sits in
**Implementing Reg (EU) 2025/1093**: **4 high-risk** (Belarus, DPRK, Myanmar, Russia), **~140 low-risk**,
everything else **standard by default**, driving check rates of **1% / 3% / 9%**.

🥇🥇 **The mechanism that kills `R42-4`: the regulator substituted ENDORSEMENT for IMPLEMENTATION.** The
Commission's EUDR FAQ names three tools. Measured on GitHub this pass:

| FAQ-named tool | repositories | reality |
|---|---|---|
| **Whisp** | `forestdatapartnership/whisp` **44★ MIT** | 🥇 An **FAO-hosted coalition**, not the regulator |
| **JRC IMPACT Toolbox** | 🔴 **0** | The regulator's own science service's named tool **is not on GitHub** |
| **GFW Pro** | 🔴 **0** | 🔴🔴 **The service SHUTS DOWN 2026-12-31 — one day after the regulation it serves becomes binding** |

🔴 **And the JRC is not a reluctant publisher.** `org:ec-jrc` holds **69 repositories up to 175★**
(`lisflood-code`, `nrt` 84★, `re3gistry`, EUROMOD) — almost all **EUPL-1.2**. Its **only** forest
repository is **0★, unlicensed, last pushed 2018-08-21**. ⇒ **The regulator publishes code prolifically and
published none for its own flagship duty.** `R42-4` predicted an empty tier in that situation; the tier
exists. The law is dead.

⚠️ **The EMEA licence trap, and it is new to this KB: EUPL-1.2.** The EU's own default licence for
publicly funded code is **copyleft with a reciprocity obligation** — it is **not** in the MIT/Apache/BSD
set a studio can build proprietary work on. **First measurement: 13,826 B, `sha256₁₂ 469bc06528d4`**
(`ec-jrc/nrt`). It also appears across `agstack/OpenAgri-*`. **Any EU-funded geospatial component you
inherit is likely EUPL, and that is a legal review, not a formality.**

🥇 **The within-owner control, the cleanest comparison in this KB:** `gs1/*` publishes Digital Link
capability at **69 / 66 / 55 / 54★** and `gs1/EUDR-tool` — the compliance decision — at **1★**. **69×
inside one organisation**, with publisher, licence policy and engineering culture held constant.

**Opportunity (EMEA):** the engagement is **not** the verdict, which `whisp` gives away under MIT. It is
(a) **replacing the Google Earth Engine runtime** so the verdict can be audited and self-hosted,
(b) **the statutory country-risk table, which no repository on earth encodes** (see `repos/foundations.md`
§4), and (c) **a migration path off GFW Pro before 2026-12-31**. ✅ Entry points that exist today:
`4bdullatif/eudr-php-client` (MIT), `joakimja/Eudr.Traces.ApiClient` (MIT), `francodesystems/n8n-nodes-sourevo`
(MIT). 🔴 **Do not import `mfrntic/eudr-api-client` (24★): its badge says `NOASSERTION`, its bytes say
AGPL-3.0 plus a paid commercial licence.**


#### Pass 44 (2026-12-13) — textile fibre-composition labelling: the oldest mandate on record, and zero repositories carrying its number

**The duty.** **Regulation (EU) No 1007/2011**, applicable since **2012** — 🔴 **the first plane in 44 passes
whose governing instrument has no forthcoming date at all.** Fibre names must come from **Annex I**; a brand
name alone does not satisfy it; the regime bites at **≥80% textile fibres by weight**. `"100%"`, `"pure"` or
`"all"` may be used **only** where the product is exclusively one fibre — with **2% extraneous fibres**
tolerated (**5% for carded products**) where technically unavoidable and not added routinely. A **3%
manufacturing tolerance** applies between the stated composition and laboratory results.

**Supply.** 🔴🔴 **`"1007/2011"` returns 0 repositories in all of GitHub.** `care label textile GINETEX` =
**0**. The only EU-shaped supply on this plane belongs to a mandate that **does not exist yet**: the textile
**digital product passport** tier, **27 repositories, all 2026, ceiling 1★**, built against an **ESPR
delegated act the Commission plans to adopt in Q4 2027** for application **~2029**.

**Two live regulatory threads, both unresolved.** ⚠️ **`G44-3`: sources directly contradict each other on
whether a revision proposal for 1007/2011 has been published.** The Parliament's Legislative Train listed a
planned proposal for **Q2 2026** and the Have Your Say entry an indicative **April–June 2026** window; one
compliance guide asserts a published proposal permitting **digital-only** fibre-composition labels, while
another reports finding **no such proposal** in the Publications Office index and states the 2011 regulation
still applies. **The revision's stated scope** is physical *and* digital labelling, sustainability and
circularity parameters tied to ESPR, language-independent symbols, and possibly country of origin and care
labelling. **Do not cite an article number from the revision; it may not exist.**

**The opportunity.** The EMEA-compliant label **is** the North American liability (see the North America
block). For an EU-headquartered client selling into the US, the deliverable is a **per-jurisdiction renderer
over one canonical stored composition** (**Pattern 200**) — and the stored row doubles as the DPP's first
field, which is the only part of passport readiness that is not speculative.

**Wider regional context.** McKinsey estimates end-to-end AI transformation could unlock **€240–320bn** across
European retail over five years (research conducted early 2026). Retail Insight Network reports investment
moving from pilots to pricing, forecasting and CX, with larger retailers moving faster on stronger data
infrastructure. ⚠️ **A TCS study is far more cautious: only 24% currently use AI for autonomous
decision-making.** The **EU AI Act** enforces key transparency and governance provisions from
**2026-08-02**, reaching retailers using virtual models, AI-generated advertising and customer-facing
systems — **including UK retailers serving EU customers.** Kaspi.kz launched its **Kasper** assistant in
Kazakhstan in July 2026 (KPMG).


### Pass 45 — hallmarking: the region with the oldest mandate, the newest political fight, and no EU harmonisation whatsoever

**The structural fact (secondary-sourced; `hallmarkingconvention.org` DNS FAIL, `G45-6`).** 🔴 **There is
no harmonised EU hallmarking regime.** The **Vienna Convention on the Control and Marking of Articles of
Precious Metals** (in force **1975**) is the only multilateral instrument: **16 EU Member States** are
parties, plus **Switzerland, Norway and Israel**. A CJEU Advocate General opinion in **C-525/14** states
the Convention provides only *minimum harmonisation*, is **outside the scope of EU law**, and **cannot
ground the EU-derived principle of mutual recognition**. Several established assay states stayed out
entirely and run **bilateral** recognition treaties instead.

**The UK, and the live opportunity.** The **Hallmarking Act 1973** requires a struck mark — sponsor's mark,
fineness, assay-office mark — with **statutory exemption weights** (silver **< 7.78 g** under para 12A
inserted by the 2007 Exemption Amendment No. 2 Order; gold **1 g**; platinum **0.5 g**; palladium **1 g**)
and minimum finenesses **375 / 800 / 850 / 500**. 🥇 **In December 2025 the four assay offices (Birmingham,
Edinburgh, London, Sheffield), backed by the NAJ, wrote jointly to MPs demanding a consultation**:
technology-neutral definitions of *trader*, *digital commerce*, *online marketplace operator* and *social
commerce*; confirmation that **a digital listing is an "offer to sell"**; **extended liability for
marketplace operators**; and **powers to monitor listings, demand takedowns and compel platform compliance
data**. The Department for Business and Trade replied positively and invited officials-level meetings.
🔴 **No consultation document, no timetable, no draft — engagement without a clock (`G45-4`).**

**Other national movement.** Finland notified a **new precious-metals act** through TRIS intended to enter
into force **2026-01-01**, referencing the Vienna Convention and the Mutual Recognition Regulation. Spain's
**Ley 17/1985** recognises five gold standards (999/916/750/585/375) with **no downward tolerance** — a
stricter arithmetic than the US 3‰. Spain also brought **Royal Decree 813/2026** into effect
**2026-10-28**, requiring even small jewellers to appoint a SEPBLAC representative (AML, adjacent to this
plane but same buyer).

**AI-retail context.** European retail is past pilots: McKinsey sizes end-to-end AI transformation at
**€240–320 bn over five years**, concentrated in buying and merchandising. The **EU AI Act** is the
regulatory driver, with transparency duties for AI-generated and AI-manipulated content reported from
**August 2026** and applying to UK retailers serving EU customers. Adoption is uneven — one global study
puts autonomous decision-making at **24%**.

**Opportunities, placed.**

1. 🥇🥇 **Sell the UK ask as a marketplace-monitoring build, because that is what it is.** Listing
   ingestion, claim extraction, mark-evidence capture, an exemption-weight screen to kill false positives,
   and a takedown workflow with SLA tracking (**Pattern 205**). **Buyers: the assay offices, Trading
   Standards, the NAJ, and any marketplace that would rather build the monitor than be liable for the
   listings.** The political window is open now and there is no vendor in it.
2. **A per-territory mark router for EU sales.** With 16 Convention states, non-Convention assay states and
   bilateral treaties, *"which mark does this piece need to be sellable in this country"* is a decision
   table nobody has published. **Build it as data, version it, and it becomes the asset the engagement
   renews on.**
3. ⚠️ **Never build to "the EU hallmarking rules".** They do not exist. A single-regime design is the
   fastest way to lose this engagement — and it is the identical error to the one the Convention's own
   CJEU opinion warns against.

### Pass 46 — warranty terms: the region acquired a prescribed, unalterable notice 77 days ago, and it is the only region on this plane with an open tier

**🥇🥇🥇 The finding of the pass, and this KB had never recorded the instrument.** **Commission
Implementing Regulation (EU) 2025/1960** of **25 September 2025** sets the design and content of the
**harmonised notice on the legal guarantee of conformity** (**Annex I — mandatory**) and the **harmonised
label for the commercial guarantee of durability** (**Annex II — the GARAN label, voluntary**). Published
in the OJ on **2025-10-02**, in force **2025-10-22**, 🥇 **applicable from 27 September
2026 — 77 days before this pass.** It implements Directive **(EU) 2024/825** (*EmpCo*), whose transposition
date is the same day. All figures **secondary**.

**What is fixed, and therefore what cannot be designed around:**

- The **design is fully harmonised**; a trader may not use its own wording or variations. The title, the
  visual reminder, the **QR code** (resolving to the *Your Europe* portal) and the **calendar symbol**
  cannot be changed.
- For distance contracts via an online interface the notice must be **in colour (RGB)**.
- It applies to **existing stock**, not only newly placed goods.
- **24 official languages.**
- The underlying legal guarantee is **Art. 10 of Directive (EU) 2019/771** — a minimum of **two years**,
  which Member States may extend. **Art. 17** separately governs commercial-guarantee statements: durable
  medium at the latest at delivery, plain intelligible language, enumerated content — and 🥇 **failure to
  meet those formal requirements does NOT void the guarantee; it remains binding on the guarantor.** A
  formal-defect duty with no invalidation remedy.
- **GARAN eligibility is a three-condition conjunction**: whole product, no extra cost, **strictly more
  than 24 months** (`compose/patterns.md` **Pattern 209**).

⚠️ **`G46-1`: four secondary commentaries give three different duty-holders** — *trader*, *producer*,
*seller*. **Do not quote one to a client from this KB.**

**🥇 The open tier, which exists only here.** Eleven repositories address this duty, **eight of them platform
implementations across six platforms**, all pushed **2026-08 → 2026-12-13**, one **on the day of this
pass** — and **all of them at 0–2★** (`repos/foundations.md` §46.1). **Three are MIT and badged
`NOASSERTION`**, because each honestly appends the carve-out that the Commission's artwork is not MIT and
**"must never be recoloured, cropped or altered."** 🔴 **A `license:mit` filter shows one Magento
implementation and hides three.**

**🥇 The opportunity, stated as the constraint that decides it.** You **cannot** deliver a fully-permissive
implementation: the mandatory artefact is the Commission's own artwork, redistributable unaltered and not
relicensable. The deliverable is **MIT code plus a carried-through carve-out**. ⇒ **Start from Magento or
Shopware, never WooCommerce** (GPL inheritance, `R46-7`), and **treat the Magento trio as one upstream with
three distributions** — `magenxcommerce` carries CopeX's paragraph byte-identically and names CopeX twice in
its own licence (`R46-6`). 🥇 **The highest-value service is not the renderer: it is proving the notice was
displayed, in colour, in the right language, on existing stock, from 2026-09-27 onward.** None of the eleven
repositories does that.

#### Allergen declaration — pass 47 (region: EMEA)

🥇 **Twelve years to the day.** **Regulation (EU) No 1169/2011** (the Food Information to Consumers Regulation)
became applicable on **2014-12-13** — this pass runs on **2026-12-13**. Its mandatory nutrition declaration
followed on **2016-12-13**, ten years ago to the day. **This is the oldest fully-applicable retail labelling
clock this KB has measured, and it is the anniversary itself that makes the plane diagnostic.**

**What Article 21 actually requires, and why it is unusual.** An **Annex II** allergen (the closed list of
**14**) appearing in the ingredient list must be **emphasised by a typeset that clearly distinguishes it from
the rest of the list — "such as by means of font, style or background colour."** Where there is no ingredient
list, the allergen name must be preceded by the word **"contains"**. Where several ingredients derive from one
Annex II substance, the link must be made clear for **each**. Allergens inside a **compound ingredient** must
also be emphasised. **Article 44** extends mandatory allergen information to **non-prepacked food**, which is
what brings restaurants and delis inside the regulation.
⇒ 🥇 **The load-bearing requirement is TYPOGRAPHIC. The duty is discharged in a typeset.**

**UK, the region's second clock.** The **Food Information (Amendment) (England) Regulations 2019** —
*"Natasha's Law"*, after Natasha Ednan-Laperouse, who died in 2016 after eating a prepacked baguette
containing sesame — required **prepacked for direct sale (PPDS)** food to carry a full ingredient list with
the 14 allergens emphasised, from **2021-10-01**. Before it, allergen information for PPDS could be given
**verbally**. GOV.UK guidance for England, Wales and Northern Ireland was refreshed **2026-07-17**.

⚠️ **No reform is pending, and vendor claims that one is should be discounted.** Searches surfaced compliance
vendors asserting a Commission revision of 1169/2011 (allergen-list updates, digital labelling), but **no
formal proposal was located**, and the position as of 2026 is that **a QR code may NOT replace the physical
label** for allergens, ingredients or use-by date. **Digital menus can satisfy Art. 44 for non-prepacked
food**; packaging itself must still carry the text.

**Supply.** `"1169/2011"` = **12 repositories** — the largest exact-citation population on the plane, and all
of it tiny: [thereforejs/foodlabel](https://github.com/thereforejs/foodlabel) (MIT, 1★),
🔴 **[Flo0806/lmiv](https://github.com/Flo0806/lmiv) — which EXISTS on GitHub and contains ZERO COMMITS** (§13b), [edoargo1996/etichetta-facile](https://github.com/edoargo1996/etichetta-facile)
(Italian), [Ludo1377/etiquettepro](https://github.com/Ludo1377/etiquettepro) (French, *générateur
d'étiquettes INCO*), [daciadining/dacia-meniu](https://github.com/daciadining/dacia-meniu) (Romanian),
[dushinitspec-ux/allergen-labels](https://github.com/dushinitspec-ux/allergen-labels) (EN/RU/TR/DE),
[mnemony/Eu1169-calculator](https://github.com/mnemony/Eu1169-calculator) (2019 — **the plane's oldest
repository**), [rhcompbuilds/Allereasy](https://github.com/rhcompbuilds/Allereasy) (GPL-3.0).
**The EMEA tier is a set of national-language one-person label generators, every one at 0–1★.**

🥇 **And the typography IS implemented, which refutes this pass's own contrarian prediction.**
`thereforejs/foodlabel` exposes `highlight: "uppercase" | "bold"` and — the precise part —
`highlightScope: "name" | "allergen"`, rendering **`ROGGENMEHL`** versus **`ROGGENmehl`**: emphasis on the
whole ingredient name, or on **the allergenic component inside a compound word**. That second mode is
Article 21's compound-ingredient clause expressed as an enum. ⚠️ **It offers uppercase and bold only — not
font, not background colour** — and states *"the library is no legal advice"* and *"it calculates, it never
guesses."*

**Opportunity (EMEA).** The buyer is a **multi-country grocer or manufacturer**, and the sellable asset is
**not** the renderer — twelve people have written one. It is (1) the **language matrix**: Art. 21 emphasis must
be applied to the allergen token *inside* compound words in each national language, which is a
lexicon problem no repository here solves beyond German and a handful of EN/RU/TR/DE strings; (2) **evidence
of emphasis** — proving a typeset was applied on every SKU in every market, which is the same
evidence-of-display gap pass 46 found on guarantee notices and which **none** of the twelve repositories
addresses; (3) **Art. 44 non-prepacked**, where digital delivery *is* permitted and therefore where an AI
menu layer is lawful rather than merely convenient. ⚠️ **Do not sell "QR-replaces-label" in EMEA.**

#### Pass 48 — cosmetic safety: three limbs on one Regulation, and only the confidential one is empty

**Region: EMEA.** This is the plane's reference jurisdiction and the pass's internal control: **one
Regulation, one product, one clock, one jurisdiction, three limbs.**

| Limb | Readable by | Permissive on-plane repos |
|---|---|---|
| Ingredient declaration in INCI nomenclature, descending order of weight | **anyone holding the package** | **12** |
| Restricted / prohibited ingredient annexes | **anyone — the annexes are published** | **4** |
| Safety assessment + safety report, signed by a qualified assessor | **authorities only — confidential product file** | **0** |

🥇 **The regional finding: the empty limb is not the vaguest or the newest or the least important. It is the
one nobody outside the regulator may read** (`R48-1`). And its specification is of the **assessor** — a
diploma in pharmacy, toxicology, medicine or similar — not of the assessment. **You cannot ship a library
that is a qualified toxicologist.**

**The clock.** An annex amendment on carcinogenic/mutagenic/reprotoxic substances (**Commission Regulation
(EU) 2026/78**, OJ January 2026) **applied from 2026-05-01**, adding 18 substances and requiring affected
products off the market by that date; a further tranche was notified to the WTO in July 2026 with a reported
**2027-02-01** application. ⚠️ **A broader reform package is in progress and its adoption is NOT confirmed
(`G48-4`).** 🥇 **Note the compliance mechanic that matters commercially: an annex amendment forces BOTH
public limbs to be re-executed — relabel the pack AND re-run the annex check — and obliges the confidential
limb to be revisited. One amendment, three re-executions, and only two of them have tooling.**

**Opportunity.**

1. 🥇 **The annex limb is the live, permissive, under-starred area and the right place to enter.** Four
   deterministic rule engines and annex-extraction datasets were all **created in 2026** and all sit at
   **0–1 stars**: [antoinedelplace/regulation-check](https://github.com/antoinedelplace/regulation-check)
   (MIT), [shenjiayi692-maker/makeup-eu](https://github.com/shenjiayi692-maker/makeup-eu) (MIT),
   [yimmun/open-cosmetics-core](https://github.com/yimmun/open-cosmetics-core) (Apache-2.0),
   [2488show/p4-cosmetics-eu](https://github.com/2488show/p4-cosmetics-eu) (MIT). **A client-grade engine
   here is weeks of work on top of existing permissive parts, not a build.**
2. **Annex-amendment impact sweeps as a recurring service.** Each amendment is a dated, enumerable delta
   against a portfolio — the one genuinely clocked, genuinely repeatable revenue line on this plane.
3. ⚠️ **The EU AI Act's transparency obligations bite from August 2026** and reach retailers using virtual
   models, AI-generated advertising and customer-facing assistants — including UK retailers serving EU
   customers. **A cosmetics engagement that adds an AI advisory layer inherits that duty; scope it in.**

**Wider regional context.** A June 2026 study with the European retail trade body frames **scaling** as the
bottleneck and sizes the opportunity at **€240–320 bn**, while finding most retailers have yet to convert
adoption into measurable financial impact; one survey puts retailers using AI for autonomous decision-making
at **24%**. **Large retailers with real data infrastructure are pulling away from the rest.**

🔴 **`G48-1`: no primary regulator host resolves from this environment (`eur-lex.europa.eu` and the
Commission's health domain both fail DNS), for the NINTH consecutive pass across the fleet.** Every statutory
wording in this section is secondary. **On this plane that is the most expensive it has been, because the
finding IS the wording.**
### APAC

- **Largest stated intent of any region:** Deloitte reports **29% of APAC consumer businesses already
  adopting agentic AI, rising to an expected 76% within two years**, with over half already running live AI
  across IT, security, marketing, sales and support.
- **China is operational, not experimental** — Alibaba, ByteDance and Tencent have agents that buy, book and
  pay; **Alipay launched AI Pay** for accepting payments from autonomous agents in 2026. But it is also the
  strictest regime: mandatory registration, content labelling, penalties up to **¥50M**. Domestic stacks do
  not port.
- **India is the fastest-growing market** (highest CAGR per Fortune Business Insights), with a quoted ~33%
  consumer adoption and ~80% of businesses exploring agents — *quoted estimates, not independently
  verified*. The real constraints are **e-commerce** rules, not AI rules: foreign-ownership limits on
  inventory-led retail, marketplace neutrality requirements, and data localisation. Bagisto (MIT) is the
  natural platform fit.
- **Regulation is fragmented and worth tracking per country:** Singapore's IMDA published an **agentic AI
  governance framework in Jan 2026** (explicitly covering delegation chains and multi-agent coordination —
  the most directly useful document for agent work anywhere); **South Korea's AI Basic Act took effect Jan
  2026**; India's DPDP Act enforcement timeline needs re-checking.

#### Product-data plane — added 2026-11-22

APAC is the region where product identity is being driven by **national GS1 member organisations**, not by
regulators or platforms — a different buying centre from NA or EMEA.

- **India is the clearest opportunity.** GS1 India expanded its Chennai Development Centre specifically for
  AI-enabled supply chain and traceability work including 2D barcode migration; its stated goal is
  widespread standardised 2D adoption **by 2027**. Its 2025-26 annual report describes a pilot with
  **BigBasket's "Fresho"** tracking poultry and meat from farm to packaging to retail. And GS1 India's
  Bijoy Peter is quoted saying adoption *"is happening, but not at full potential"*, with most Indian use
  cases still limited to **inventory and point-of-sale** — i.e. the identifier is deployed and the
  downstream value is not yet built. That is a precisely-placed services gap.
- **Hong Kong / Greater Bay Area:** a November 2026 KPMG China + GS1 Hong Kong study frames retail priorities
  as building trust in AI, serving the silver economy with market-specific strategies, and strengthening
  brand confidence. GS1 HK's CEO argues **AI systems favour products backed by data they can interpret and
  trust** — the clearest regional statement of this pass's whole thesis. GS1 HK already operates `ezTRACK`
  (traceability) and `1QR` (GS1 Digital Link connecting 2D codes to certifications and sustainability data),
  so the integration target is concrete.
- **Mainland China:** Alipay's AI Pay accepts payments from autonomous agents, and Alibaba, Tencent and
  ByteDance all ship AI shopping apps. On traceability, the identified driver is **NMPA drug traceability**
  pushing EPCIS-compatible deployments — **pharma, not retail.**
- **Governance:** Singapore IMDA's *Model AI Governance Framework for Agentic AI* (Jan 2026) remains the
  most directly useful agentic-AI governance document found in any region.
- **Opportunity:** the gap between "2D barcode printed" and "2D barcode used" — GS1 HK's `1QR` and GS1
  India's 2027 target both create identifiers that nothing consumes yet. Consumer-facing resolution
  experiences and traceability analytics on top of existing GS1 member-organisation infrastructure.
- ⚠️ **Informed gaps:** no mainland-China **retail** AI adoption rate and no retail-specific product
  traceability regulation were found this pass. APAC track-and-trace market sizes (China ~$670M, Japan
  ~$400M, India ~$380M, 2026) come from one market-research vendor — directional only.


#### Added 2026-11-22 (pass 2) — the store plane in APAC: Peppol stopped being a European skill

**The single most useful cross-region finding of this pass: Singapore's GST e-invoicing mandate runs on
Peppol.** Businesses submit invoice data to IRAS through "InvoiceNow-Ready Solutions" that must connect to
the **Peppol network via an IMDA-accredited Access Point**, with a Peppol ID tied to the company's UEN.
**The same access-point capability — and the same EUPL-licensed Oxalis codebase — serves both EMEA and
APAC compliance.** One capability, two regions, and a reason to treat the EUPL finding above as global
rather than European.

- **Singapore timeline (IRAS/IMDA, phased):** mandatory adoption began with newly incorporated voluntary
  GST registrants in **November 2025**; since **1 April 2026 all new voluntary registrants** are covered
  and **IRAS can reject a GST registration application that lacks InvoiceNow adoption**. The phased
  extension to *all* GST-registered businesses was announced at the Ministry of Finance Committee of Supply
  Debate 2026 and runs **April 2028 → April 2031**. **Sources disagree on the middle waves** — IRAS's own
  page cites a mid-2026 date for pre-2026 registrants while an IRAS/IMDA-linked summary lists April 2028
  for businesses at or under S$200,000 annual sales. Use IRAS directly for a client commitment.
- **Also carried from cycle 8 and still the best governance document found in any region:** Singapore
  **IMDA's agentic-AI governance framework (January 2026)**, which covers delegation chains and
  multi-agent coordination. Worth reading for every industry, not just retail.
- **Japan — labour shortage is the driver, not customer experience.** Lawson has run AI-enabled "Lawson Go"
  stores since 2022 and worked with CloudPick on computer vision in 2025; government backing for AI and
  robotics in retail in 2026 includes **AI-enabled smart cash registers**. Deployment figures circulating
  for the region (CloudPick in 1,200+ Chinese locations; a 15,000-store FamilyMart/7-Eleven commitment)
  trace to a **single market-research page and are recorded here as unverified**.
- **China — the regional leader, and the strictest regime.** "New retail" from Alibaba and JD.com continues
  through AI-powered unmanned stores and instant-delivery networks; policy support is general
  (New Generation AI Development Plan), not retail-specific. Cycle 8's measurement stands: China has the
  strictest agent rules of any market — registration plus labelling, penalties up to ¥50M.
- **India — the open-source hook is fiscal, and it exists.** Self-checkout and digital payments adoption is
  recent and forecast to grow fastest in the region. The concrete asset is
  [resilient-tech/india-compliance](https://github.com/resilient-tech/india-compliance) (**GPL-3.0**, 286★,
  4725 refs, pushed 2026-11-20) — GST e-invoicing and e-way bills **as an ERPNext module**, the cleanest
  example in retail of compliance shipped inside the ERP rather than beside it. Cycle 8's finding holds:
  India's binding constraint is **e-commerce and FDI law** (inventory-led restrictions, marketplace
  neutrality, data localisation), **not AI law**.
- **Market size — a range, not a number.** One vendor puts APAC AI-in-retail at **US$3.37B (2025) →
  US$4.62B (2026)**; another reports APAC as **24.1% of the global market in 2025**. Cycle 8's Deloitte
  figure (29% → 76% adoption in two years) remains the adoption datapoint. All vendor-sourced.

**Opportunity.** Build the Peppol access-point capability once, sell it in both EMEA and Singapore, and
lead with the licence analysis nobody else brings. For Japan, the store plane's gap list is the pitch: the
smart-register and shelf-vision work has *no* open-source floor (see step 3 in `repos/foundations.md`), and
the driver is a labour shortage that will not reverse.
#### Added 2026-11-22 (pass 3) — retail media in APAC: the profit-engine framing, and real deployments

APAC is where retail media is being described not as an ad channel but as the
margin structure of the business.

- **Deloitte: APAC is "set to lead the agentic future of commerce"** and will
  drive roughly **two thirds of the world's new retail sales over the next five
  years.**
- **Criteo's APAC leadership frames retail media as "a profit engine, not just
  an ad channel"** — the sharpest statement of the thesis found in any region.
- **Named, concrete deployments** (useful because they are checkable, unlike
  most regional claims): **Uber Advertising partnered with Criteo in
  Australia**; **Zepto** (India, quick commerce) is extending its retail media
  **beyond its own app onto the open internet** with AI-personalised campaigns.
- **Bain, from NRF APAC 2026: "the technology is ready, but organizations are
  not."** The constraint is the operating model.
- **Lazada: three in four Southeast Asian e-commerce sellers say they still
  need additional support to adopt AI** — a measured, placed SMB enablement
  gap, and the APAC analogue of the EMEA 95%/5% delivery gap.

**What follows for an APAC engagement.** The open-internet extension Zepto is
doing is exactly the **off-site retail media** problem that the Prebid stack
(`prebid-server`, Apache-2.0, alive) plus an identity layer
(`IABTechLab/uid2-operator`, Apache-2.0, alive) solves with permissive code —
and it is a build, not a licence purchase. The SMB gap points the other way:
**seller-side** tooling that lets a marketplace's merchants buy their own
retail media without an agency, which is a product, not a consulting
engagement.

**⚠️ Informed gap.** Searched for **retail-media-specific regulation** across
APAC this pass and found **none citable** — the results returned adoption and
vendor commentary only. What this KB already holds remains the best available
anchor and applies directly to agent-mediated ad buying: **Singapore's IMDA
agentic-AI governance framework (Jan 2026), covering delegation chains and
multi-agent coordination** (recorded in cycle 8 as the most useful regulatory
document found in any region), plus China's registration-and-labelling regime
and South Korea's AI Basic Act (effective Jan 2026). None of these is
retail-media-specific; **saying so is the finding.**

#### Added 2026-11-23 — returns & recovery in APAC: the volume region, where prevention is the only lever that scales

**The region is where the growth is.** Deloitte (March 2026) projects APAC
will drive roughly **two thirds of the world's new retail sales over the next
five years**, and finds **~29% of retailers adopting agentic AI today, rising
to an expected 76% within two years**. Adyen (July 2026) reports the consumer
side lagging that enthusiasm: only **30% of consumers currently feel
comfortable letting an AI agent complete a purchase** on their behalf.

**Why returns behave differently here.** Deloitte notes APAC pioneered the
models now being exported globally, and that **social and livestream commerce
have become mass-market**. Livestream and social selling are impulse-weighted
and apparel-weighted, which is the highest-return-rate combination in retail.
That puts APAC's pressure on **Step 1 — prevention** rather than on
disposition, and Step 1 is precisely the empty step: `size recommendation
fashion` returns **73 repositories, the best of them 9★ and unlicensed**.

**⚠️ A source trap specific to this region — do not repeat it in a deck.**
A KPMG APAC figure reads *"more than half of retailers report returns
exceeding 10% from AI initiatives, with around one in five achieving returns
above 30%"*. Those are **returns on investment**, not merchandise returns.
Quoted in a returns-reduction deck it would be a flat factual error. KPMG
separately reported (April 2026) on APAC retailers deploying AI for **loss
prevention**, which *is* on-topic for this plane. The ambiguity of "returns"
is a property of this industry's vocabulary, and it corrupted the code search
in the same pass — see `intel/trends.md`.

**Regulation: an informed gap, stated rather than left silent.** Coverage of
NRF APAC 2026 and Deloitte's regional work both name **government regulation,
physical infrastructure and digital access** as the named obstacles, but
neither supplies a returns-specific or disposition-specific rule for any APAC
jurisdiction. **This pass found no APAC analogue to ESPR Article 25 and no
dated reverse-logistics mandate anywhere in the region.** That is a measured
absence, not an unexplored area: it means the APAC sale is an economics and
customer-experience sale, not a compliance sale. China's 7-day no-reason
return rule is widely described in secondary commentary but **was not verified
to a primary source in this session** (see the channel note below) and is
therefore not asserted here as a finding.

**Opportunities — APAC**

- **Returns prevention for livestream and social commerce.** The region's
  dominant channel generates the returns, and the fit-prediction layer that
  would stop them does not exist in open source. Highest-volume opportunity in
  this plane, and the only one that is a genuine build-from-scratch.
- **Reverse routing at density.** APAC's urban density is where the VRP stack
  pays off hardest; `or-tools`, `vroom` and `osrm` are all Apache-2.0/BSD-2 and
  all pushed within the last week.
- **Loss prevention, following KPMG's April 2026 signal.** Deployment is
  already under way regionally, and the open-source fraud toolboxes are dead —
  same structural opening as North America, without the chargeback overlay.
- **Agent-readiness gap as advisory.** 29% of retailers adopting agentic AI
  against 30% of consumers willing to let an agent buy: the mismatch is the
  consulting conversation, and the post-purchase flow (tracking, returns) is
  where Forrester expects agents to be accepted first.

#### Added 2026-11-23 (pass 5) — the price plane in APAC: **whether the whole price was shown**

**The legal object here is *completeness*** — not who gets the price, not what it
is measured against, but whether the number shown is the number paid. APAC
regulates **drip pricing and component pricing**.

| Jurisdiction | Instrument | Status / date | Shape |
|---|---|---|---|
| Australia | **Competition and Consumer Amendment (Unfair Trading Practices) Act 2026** | Passed, **Royal Assent received**; drip-pricing, unfair-trading and subscription provisions **commence 2027-07-01** | Transaction-based charges — charges *other than* the price of the goods, payable in connection with supply — must be displayed **at the same time as** the price. **Does not apply to offers made to businesses.** Sources disagree on the passage date (1 vs 2 July 2026); commencement is consistently reported as 2027-07-01. |
| Australia | Australian Consumer Law **s 48** (component pricing) | **Already in force** | Prohibits stating a partial price without prominently specifying the single total price. The pre-2027 obligation that already binds. |
| Australia | ACCC enforcement | **Live now** | Dendy Cinemas fined **A$19,800** for alleged drip pricing (mid-2025); **EconomyBookings** issued two infringement notices totalling **A$39,600** for misleading pricing conduct (**January 2026**). Manipulative digital-market practices — subscription traps, drip pricing, dark patterns — named an enforcement priority. |
| China | Algorithm rules by service type (recommendation, deep synthesis, generative AI, labelling) | In force; comprehensive AI Law reported in preparation, **not enacted** | Penalties run through existing cybersecurity and content law rather than a dedicated AI fine schedule. On price specifically: the state market regulator is reported to have **summoned the five largest e-commerce platforms over a "price war" in June 2026** — **vendor-blog source only, treat as unverified**. |
| India | Consumer-protection statutes, dark-pattern guidelines, algorithmic due diligence on significant data fiduciaries | In force, indirect | Price is reached **through** consumer-protection and data law, not a pricing rule. MeitY AI guidelines are non-binding; synthetic-content labelling is binding. |

**Informed gaps, written down rather than dressed up.**
- **No Australia-specific rule on *algorithmic* pricing** was located — the UTP
  regime is about disclosure of the full price, not about how the price was
  computed. That distinction matters and is easy to blur.
- **India's e-commerce pricing rules were searched and not found.** Two targeted
  queries returned Australian material only. Treat as *"not researched to a
  conclusion"*, not *"nothing exists"*. Cycle 8's finding that India's binding
  constraint is **e-commerce law (FDI limits on inventory-led retail, marketplace
  neutrality, data localisation) rather than AI law** remains this KB's best
  India answer, and it is from a prior pass.
- **Japan, South Korea and Singapore returned nothing on price.** Singapore's
  IMDA agentic-AI governance framework (Jan 2026, found in cycle 8) remains the
  region's most useful agent document, but it does not address pricing.

**What this means for a build.** The APAC artefact is a **quote-time fee
composition**: every transaction-based charge resolved and displayable at the
moment the price is shown. That is an engineering requirement on the *checkout
and quote path*, not on the pricing model — a different subsystem from EMEA's
ledger and NA's input log. And because it excludes B2B offers, a wholesale
surface and a consumer surface can lawfully differ.

**Opportunity, placed.** The commencement date is **2027-07-01**: far enough out
that remediation programmes are being scoped now, near enough that they are
funded. Australia is the clearest "assess, then remediate the quote path"
engagement on this plane, and s 48 plus live ACCC enforcement means the pre-2027
exposure is already real.

#### Added 2026-11-23 (pass 6) — the fulfilment plane

**APAC is the only region where last-mile delivery itself is an open protocol.**

India's **ONDC Open Delivery Protocol** lets a seller, brand or marketplace reach many last-mile
providers through a single integration, rather than integrating each carrier separately. Verified
events in 2026: **India Post booked and delivered its first ONDC order on 13 January 2026**, acting
as the logistics service provider across first-mile pickup to metro last-mile; **Uber launched Uber
Direct on ONDC in Bengaluru**, serving partners including Zepto; and EV fleet operator **Bounce
joined the Open Delivery Protocol**. ONDC reports passing 500 million cumulative transactions, with
200,000+ retail merchants active by July 2026 and 80,000+ merchants using ONDC Logistics
specifically. The network-scale figures are ONDC's own and should be labelled as such.

**The licence finding that decides how to engage.** The protocol specs are **not** open-source
licensed, unlike every Western agentic-commerce standard this KB tracks:

| Spec | License | Stars | Last push |
|---|---|---|---|
| https://github.com/beckn/protocol-specifications | **CC BY-NC-SA 4.0** — NonCommercial, ShareAlike | 456 | 2025-10-10 |
| https://github.com/ONDC-Official/ONDC-Protocol-Specs | **CC BY-ND 4.0** — NoDerivatives | 146 | 2025-01-31 |
| UCP / ACP / AP2 / x402 (for contrast) | Apache-2.0 | — | — |

The **implementations are permissive**: `beckn/beckn-onix` is MIT (101★, 2026-11-19) and Google
Cloud's `dpi-accelerator-beckn-onix` is Apache-2.0 (11★, 2026-11-13). So the build path is clean.
The operative rule for a studio: **build on ONIX; do not vendor, fork or re-publish the specification
text inside a client deliverable**, and do not publish a "profiled" ONDC spec — ND forbids
derivatives of the document. Writing software to a published spec is a different act from copying the
spec, and only the second is restricted here.

**Adoption:** Deloitte puts agentic AI adoption in APAC retail at 29% today rising to a projected 76%
within two years, and expects the region to drive about two-thirds of new global retail sales over
five years. Singapore remains the most useful regulatory jurisdiction for agent work — its IMDA
agentic-AI governance framework (January 2026, recorded in cycle 8) covers delegation chains and
multi-agent coordination, which no other region has published.

**Opportunity:** *be the ONIX integrator*. The single-integration-to-many-carriers model is exactly
the problem every other region solves with per-carrier plugins (see `repos/foundations.md` Step 6,
where the global result is zero carrier-neutral libraries). An MIT reference node plus a client's
carrier contracts is a deliverable; the protocol expertise is the moat.

**Honest gap:** no independent verification of ONDC logistics *order volumes* was found — only
network-level claims and partner announcements. China and Japan were not measured on this plane in
this pass; Japan's driver-hours constraint and China's instant-retail logistics are named here as
unexamined, not as covered.

#### Added 2026-11-26 (pass 7) — the merchandise planning, buying & trade-funds plane

**The largest prize and the worst substrate.** Deloitte's March 2026 report (released in Hong Kong,
30 March 2026) puts Asia-Pacific on course to drive **about two-thirds of the world's new retail sales
over the next five years**, with agentic AI adoption going from **~29% today to 76% within two years** —
survey-based, so directional. That makes APAC the region where a planning engagement has the most volume
behind it.

**But the binding constraint here is upstream of the buy.** KPMG names **fragmented omnichannel data** as
the limit on AI adoption in APAC retail, and Deloitte flags gaps in regulation, physical infrastructure
and digital access. An open-to-buy cannot be planned on a merchandise master that does not reconcile
across channels. **Sequence APAC engagements accordingly: product-data reconciliation first (see the
product-data plane above), planning second.** Selling an assortment optimiser into fragmented master data
is how this plane fails here, and the solver is never the reason.

**Regulation — informed gap.** Singapore emphasises **voluntary, accountability-based AI governance over
prescriptive regulation**, and IMDA with Enterprise Singapore have launched digital solution categories
to help retail SMEs adopt AI — which makes Singapore the easiest APAC entry point for an auditable
planning build, since accountability frameworks reward exactly the audit trail Pattern 30 produces.
**No specific current retail-AI regulation for China, Japan or Australia was found this pass.** Gap, not
absence.

**Consumer trust is a live constraint:** 53% of consumers globally are very or extremely worried about
privacy (KPMG, same source) — relevant because the buy side touches supplier and vendor data more than
consumer data, which is an argument for starting agentic work in the buying office rather than the
storefront.

**Named players:** Alibaba, Lazada and the super-apps (Grab) lead the agentic push; Fainders.AI launched a
cashier-less MicroStore in South Korea in 2024. NRF APAC 2026 ran in Singapore, 2–4 June, with agentic AI
dominating the agenda.


#### Added 2026-11-28 (pass 8) — fresh & perishable: two national labelling clocks, both 2027

**China — GB 7718-2025.** The National Food Safety Standard for the labelling of prepackaged food was
**issued 2025-03-16 and takes effect 2027-03-16**. As of mid-2026 **GB 7718-2011 remains the legally
binding standard**, so there is a defined two-standard window to build across. What matters for the
perishable plane:

- **Date marking order is fixed**: production date and expiration date declared **year, month, day**.
- An **exemption** lets some products show only shelf life and expiry date — those with a shelf life
  **over 6 months** or a maximum packaging surface **≤ 20 cm²**.
- For **imports** whose original packaging lacks a production date, the production date **shall be
  calculated and declared from the shelf life and the expiration date** — i.e. a derived field, which is
  exactly the kind of rule that belongs in code rather than in a labelling SOP.
- **Digital labels** are introduced, and **allergen labelling moves from "may contain" toward precision
  declaration**.
- The NHC published a **Q&A addressing 50 implementation questions on 2025-09-25**. Typography and font-size
  rules sit in the separate *Administrative Measures for Supervision of Food Labelling*, **not** in
  GB 7718-2025 — do not conflate the two instruments.

**India — FSSAI.** The **Labelling and Display First Amendment Regulations, 2026** were notified
**2026-03-24** and are reported to apply from **2027-07-01**. They add **traceability requirements for
non-retail containers**: bulk and B2B packs must be marked non-retail and carry food name, FSSAI logo and
licence number, **date marking, storage instructions, lot/batch number** and manufacturer details.
Separately, **food recall functionality went live on the FoSCoS portal on 2026-03-18**, and a **draft**
licensing amendment (February 2026) would require **daily raw-material, production and storage records on a
FIFO/FEFO basis** — FSSAI has clarified it would not apply to non-manufacturing food businesses.

**Why this is the strongest build case of the four regions:** both clocks land in 2027, both are
*labelling and lot* rules rather than ecosystem rules, and both are satisfied by the same artefact — a
correctly encoded GS1 element string with AI (10) BATCH/LOT, AI (15) BEST BEFORE and AI (17) EXPIRATION,
emitted per market. `gs1/gs1-syntax-engine` (Apache-2.0) does this and is maintained by the standards body.
**One implementation, two national deadlines, no copyleft.**

**Demand context, attributed:** Deloitte (March 2026) projects APAC drives about **two-thirds of the
world's new retail sales over the next five years**, with agentic AI adoption at **~29% today rising to a
reported 76% within two years** — vendor-surveyed and directional, not measured. KPMG attributes APAC
adoption pressure to dense urban stores, high labour churn and quick-commerce competition, and the brake to
fragmented omnichannel data. Singapore's IMDA favours **voluntary, accountability-based AI governance** over
prescriptive rules.

**Informed gap, explicit:** **Japan, South Korea and Australia returned nothing** on food date-marking or
traceability in this pass's searches. That is a gap in this pass's coverage, **not** evidence of low
activity in three of the region's most sophisticated grocery markets — Japan in particular runs some of the
world's tightest fresh-date practices. Next pass on retail should query them by national instrument name.

#### Added 2026-11-29 (pass 9) — the search, discovery & relevance plane

**APAC is the second region with a real ranking obligation, and the only one that reaches the merchant
relationship rather than just the consumer.**

- **China — the 2022 Algorithm Recommendation Provisions** established a filing regime covering search and
  ranking algorithms. Worth knowing precisely: the public registry exposes only **algorithm name, filing
  number and primary use** — logic and parameters are **not** published, so "filed" is not "disclosed".
- **China — 2026 additions.** Pricing Conduct Rules reported effective **2026-04-10** make it unlawful to
  use traffic restrictions, **search-ranking demotion** or algorithmic penalties to force merchants into
  predatory or exclusive pricing. Multi-agency guidelines (Mofcom, SAMR and seven other agencies) require
  platforms to provide regulators **"necessary data" on their algorithms**, bar **price as the sole core
  ranking factor**, require **"advertising" labels on bidding-ranking placements**, and require platforms
  to **inform merchants of ranking rules and recommendation mechanics**. *(Trade press — MLex, BRICS
  Competition — and commentary; not the Chinese-language originals. One commentary's 30-day filing
  deadline and ¥1m fine figures were uncorroborated and are **not** recorded.)*
- **India — Consumer Protection (E-Commerce) (Amendment) Rules 2026** reportedly require marketplaces to
  list ranking factors **from most to least important** and to label **every paid placement on all
  devices**. *(Two Indian law-firm blogs; verify against the Gazette.)*
- **Singapore** takes the opposite approach: voluntary, accountability-based AI governance rather than
  prescriptive rules, paired with **co-funding for retail SME AI adoption** and a reported **400% tax
  deduction on AI expenditure**. *(KPMG.)*

**Adoption.** Deloitte reports **29%** of Asia-Pacific consumer businesses adopting agentic AI today,
expected to reach **76% within two years** — the steepest adoption curve of the four regions. A
Visa-commissioned YouGov survey finds **74%** of consumers already use AI for product discovery, tracking
or information, with a persistent trust gap. KPMG reports APAC retailers accelerating generative AI and
automation, including for loss prevention, with execution and workforce gaps remaining.
*(Consultancy/vendor-sourced; directional.)*

**What follows commercially.** Two distinct products, not one:

1. **The merchant-facing disclosure** (China: inform merchants of ranking rules; India: factors ordered by
   importance). This is Pattern 38's *merchant view*, and it is a different artefact from EMEA's consumer
   disclosure — same ledger, different rendering. Build the ledger once.
2. **The regulator export** (China's "necessary data" on algorithms). Nothing open produces it.

**The constraint nobody budgets:** a Chinese marketplace cannot use price as the sole core ranking factor
and cannot demote in search to coerce pricing. That is a **ranking-logic** requirement, enforceable from
the ledger — and it directly contradicts the naive "sort by price ascending" default that most catalogue
search ships with. 74% consumer AI-discovery usage with the steepest agentic adoption curve also makes
Pattern 41 (agent-searchable catalogue) a stronger near-term sell here than anywhere except North America.

**Opportunity, placed:** Pattern 38 with the merchant and regulator renderings first; Pattern 41 second;
Singapore's co-funding and tax deduction make it the cheapest place to run the first pilot.


#### Pass 10 — the packaging EPR fee & material-reporting plane (measured 2026-11-29)

- ⏰ **India is the only APAC market with a live, numeric, producer-side recycled-content duty — and the
  numbers in circulation contradict each other.** The Plastic Waste Management (Amendment) Rules were
  **notified 31 March 2026** (one source cites **G.S.R. 237(E)**; confirm the gazette number before
  quoting). Registration for producers, importers, brand owners and processors runs through **CPCB's
  centralised EPR portal**; one source says registrations, targets, returns and certificates consolidated
  onto a **Common EPR Portal on 28 June 2026**, which I could not corroborate independently.
  **The recycled-content targets are reported two incompatible ways:**
  - Version A (two sources): rigid **Category I 30% → 60% by 2028-29**; flexible **Category II 10% → 20%**;
    multilayer **Category III 5% → 10%**.
  - Version B (two other sources): **40% for rigid in 2026-27**, with Cat II 10% and Cat III 5%.

  Some tables visibly **mix recycling targets with recycled-content targets**, which is most likely where
  the 40% comes from. **Treat 40% as unverified and confirm category-wise percentages against the gazette
  notification and the CPCB portal before filing.** Supporting duties that *are* consistent across sources:
  recycled plastic must conform to **IS 14534:2023**, FSSAI marking applies for food contact, packaging
  carrying recycled content must bear a **percentage label**, and CPCB was required to issue
  **recycled-content audit and verification guidelines by 30 September 2026** — whether it did is unconfirmed,
  so **check the CPCB site**. Micro and small brand owners are reported exempt from EPR obligations while
  possibly still holding the recycled-content target; the exemption's scope is genuinely unclear in the
  sources.
- **Australia is mid-transition, and the fee model just slipped.** A mandatory national packaging EPR bill
  was **referred to a Senate committee on 14 May 2026**, replacing voluntary arrangements with binding
  reuse, recycling, composting, recycled-content and eco-design duties. Primary obligations are expected in
  the **FY27** year, and one regulatory tracker still recorded **no scheme in force as at 14 October 2026**.
  Critically, **APCO will not introduce an EPR fee model in FY27** — the current structure stands until at
  least **July 2027**. **So there is no fee to compute in Australia yet**; selling a fee engine there now is
  premature.
- 🔴 **Japan and South Korea: declared COVERAGE GAP, not low activity.** Japan's **Containers and Packaging
  Recycling Act** (sources date the original to 1995, others 1997 — unresolved) and Korea's **Resource
  Circulation Act** are long-established and operating, with Korean duties reported to include packaging
  weight reduction, recyclability improvement and public disclosure of violators alongside heavy fines.
  **I found no concrete 2026 or 2027 compliance deadline for either country** in these searches. Both run
  mature producer-responsibility systems; the absence here is my measurement, **not** evidence of a quiet
  market. A future pass should read the Japanese and Korean government sources directly.
- 🔴 **The only APAC-specific open code in this plane is unlicensed.** `talk2omkarrane/eprtrack` (India EPR
  tracker and plastic EPR calculator, pushed **2026-11-26**, actively worked on) and
  `Onecombatboot/epr-plastic-audit` (unsupervised detection of hollow EPR certificates — rules, isolation
  forest, graph autoencoder, on synthetic data; pushed 2026-10-11) both have **no licence file under ten
  spellings on any branch**. `balakrishnan2703/battery-epr-fabric` (Hyperledger Fabric, Indian battery EPR,
  self-described college project) likewise. **All three are unusable as dependencies and all three are
  evidence that the demand is real** — somebody is building this by hand in India right now.
- **Opportunity, placed:** India is the live engagement — a recycled-content **evidence** chain (Pattern 44)
  against IS 14534:2023 and the percentage label, where the certificate-fraud problem that
  `epr-plastic-audit` gropes at is a genuine, fundable analytics product. Australia is a **2027** pipeline
  conversation, not a 2026 build.

#### Added 2026-11-30 (pass 11) — the labour obligation plane: the reform was shelved, and saying so is the finding

**APAC's retail scheduling reform did not happen in 2026.** Japan's first major overhaul of the Labor
Standards Act in roughly 40 years **was not submitted to the 2026 regular Diet session**. The shelved
package contained seven items directly relevant to retail staffing: a ban on **14 consecutive workdays**,
**mandatory rest intervals**, a right to disconnect, and abolition of the **44-hour weekly exception for
workplaces under 10 employees in retail, healthcare and hospitality**. Rest intervals therefore remain
**non-binding, with reported adoption of just 5.7%**. What *is* in force: a **50% overtime premium for
monthly hours above 60**, extended to all employers including SMEs since **April 2023**.

**This is an informed gap, not an absence of coverage.** There is no new Japanese obligation to build
against this year, and a proposal that assumes one will be wrong. The commercial consequence is that APAC
work in this plane is **existing-law automation**, not deadline-driven remediation.

**And APAC holds the plane's only statutory artefact.**
[kishida-devil/jp-payroll-mcp](https://github.com/kishida-devil/jp-payroll-mcp) (**MIT**, 1,063 B, 3★,
pushed 2026-09-03) computes Japanese payroll and social insurance — **47 prefectures' insurance rates**,
withholding tax, standard monthly remuneration determination and revision, overtime premiums, annual paid
leave and minimum wage — **and returns the governing statutory article or administrative circular (通達) as
the basis for each answer.** Out of ten agents tabulated this pass, it is one of only two that encode law
rather than a vendor API, and it is the only one that encodes *national* law. It is also the third
independent sighting in this fleet of the citation-returning agent: **in a regulated plane the citation is
the product, not the number.**

**South Korea.** No specific regulation limiting daily hours for **night-shift** workers, and certain
industries remain exempt from the **52-hour cap**. Rather than legislating shorter hours, the government is
backing **4.5-day week pilots** — i.e. policy is moving through pilots, not statute, so there is no dated
obligation to build against.

**Australia — the obligation lives in awards, not statute.** There is no single universal rule on hours
between shifts; the rules sit in **modern awards and enterprise agreements**, with many retail and
hospitality awards requiring a **10–12 hour break** between shifts. The **right to disconnect** extended to
small-business employees (fewer than 15) from **2025-08-26**. This makes Australia a *data* problem rather
than a *rules* problem: the binding text is per-award, which is a different retrieval shape from a single
municipal ordinance. **Flagged as a hypothesis, not a finding: award text is centrally published, so an
award-aware roster check looks tractable — but no Australian award tooling was located this pass and
Fair Work's publication interfaces were not examined.**

**Declared coverage gaps in this plane.** China, India and the rest of Southeast Asia were **not searched**
for working-time obligations this pass. Japan, Korea and Australia above come from secondary commentary and
one occupational-medicine journal; primary sources (MHLW, Korea's Ministry of Employment and Labor, the
Fair Work Ombudsman) were **not read**.

**Adjacent APAC market context from the same pass:** Deloitte reports APAC will drive about **two-thirds of
new global retail sales** over the next five years, with agentic AI adoption at **~29% now, expected to
reach 76% within two years**; Singapore emphasises **voluntary, accountability-based AI governance** rather
than prescriptive regulation; KPMG notes APAC retailers deploying AI for **loss prevention**, with
fragmented omnichannel data and an applied-retail-AI talent gap as the main constraints.
#### Added 2026-12-01 (pass 12) — the storefront accessibility plane: fragmented standards, an outdated benchmark, and the region that will carry the volume

**APAC has the most accessibility *law* of any region and the least convergence.** Each major market has
its own standard, several are pinned to superseded WCAG versions, and enforcement is mostly
complaints-based. Measured against this KB's other planes, this is the familiar APAC shape: the obligation
exists, it differs per country, and the tooling assumes Europe or the US.

| Market | Instrument | Benchmark | Enforcement shape |
|---|---|---|---|
| 🇯🇵 **Japan** | JIS X 8341-3:2016 | **WCAG 2.0-aligned** — and it **cannot be updated until ISO/IEC 40500 is updated** | Via the revised disability-discrimination framework; reasonable accommodation obligations extended to private businesses |
| 🇰🇷 **South Korea** | National Informatization Act / anti-discrimination law | **KWCAG** — sources disagree between **2.1 and 2.2** | Mandatory for public and large private sites; the most actively enforced regime in the region |
| 🇦🇺 **Australia** | Disability Discrimination Act 1992 | **WCAG 2.1 AA** expected (some sources say 2.2 AA) | **Complaints-based**, with the *Maguire* case as the governing precedent; the AHRC's position is that the DDA covers websites |
| 🇮🇳 **India** | RPwD Act 2016 | **IS 17802** | Applies to **public *and* private** service providers; **draft RPwD (Amendment) Rules 2026** dated 16 July |
| 🇸🇬 Singapore | No prescriptive AI/accessibility mandate | — | **Voluntary, accountability-based** governance (IMDA, Enterprise Singapore) |

**🔴 The finding that matters most commercially: Japan's benchmark is frozen at WCAG 2.0.** JIS X 8341-3
tracks ISO/IEC 40500, which is WCAG 2.0, and cannot move until ISO does. **So a global retailer cannot run
one conformance target across its estate** — EN 301 549 points at WCAG 2.2, Japan at 2.0, Korea at KWCAG,
India at IS 17802. This is precisely the "one record, N regulatory projections" problem this KB has now
mapped five times (packaging, price, roster, fresh labelling, and now accessibility), and the answer is the
same: **conform to the strictest (WCAG 2.2 AA), then project per market.** Building to 2.0 to satisfy Japan
would fail Europe; building to 2.2 satisfies Japan as well, since 2.2 is a superset.

**Where the opportunity actually is.**

- **Japan and Korea are the mature buyers** — long-standing law, established audit expectations, and
  in Korea an active enforcement culture.
- **India is the growth market and the most permissive about who is covered**: RPwD reaches private service
  providers, and the draft 2026 amendment rules signal movement. ⚠️ One source reports **SEBI requiring
  IAAP-certified accessibility audits of regulated entities by 31 October 2026** — **single-source and
  unverified in this pass**; if accurate it is a hard, dated procurement trigger in financial services and
  worth confirming directly with SEBI, but do not pitch on it yet.
- **Australia's complaints-based model behaves like North America's** — no proactive regulator, precedent
  risk instead — so the Pattern 55 "remediate the DOM, keep a history" approach transfers directly.
- **Volume will land here.** Deloitte expects APAC to drive **~two-thirds of new global retail sales** over
  the next five years, with agentic AI adoption going from **29% today to 76% within two years**. KPMG
  identifies **fragmented omnichannel data** as the binding constraint and flags thin Singapore retail
  margins as making AI investment risky without fast payback — which argues for the productised,
  fast-payback framing of Pattern 52 rather than a multi-quarter programme.

**Honest statement of this region's limits — and it is the largest gap in this pass.** Sources on APAC
accessibility law are compliance-vendor blogs that **openly disagree** with each other: on Korea's legal
basis (informatization act vs anti-discrimination law) and KWCAG version (2.1 vs 2.2), and on Australia's
expected benchmark (2.1 vs 2.2 AA). This pass found **no primary-source confirmation** for the Indian draft
amendment rules or the SEBI deadline, and **nothing at all** on China, Indonesia, Thailand, Vietnam or the
Philippines — which together are a large share of the APAC retail market that Deloitte says will carry
two-thirds of new global sales. **That is an informed gap, recorded deliberately: silence here would look
like coverage.** Any APAC engagement must begin with local counsel, not with this table.


#### Added 2026-12-01 (pass 13) — the age-restricted sales plane: the region whose law makes the EU's architecture illegal

**⚠️ Source grade: SECONDARY throughout.** `www.esafety.gov.au` returns HTTP 000 through this
environment's proxy; the regulator's own guidance was not read first-hand. Dates and figures come from
law-firm briefings, the parliamentary bills digest and secondary summaries, and **the penalty figures
disagree**.

**Australia runs the world's most aggressive age regime, and it has produced zero open-source code.**

- **Online Safety Amendment (Social Media Minimum Age) Act 2024 — restrictions took effect 2025-12-10.**
- **4.7 million under-16 accounts** were removed by platforms by mid-December 2025.
- The eSafety Commissioner expects **layered age checks** — a "**successive validation**" or "**waterfall**"
  approach — and **self-declaration alone is not sufficient**.
- Enforcement tightened in 2026: the **Online Safety Amendment (Strengthening Enforcement for the Social
  Media Minimum Age) Bill 2026** received **assent 2026-09-11 as Act No. 83 of 2026**, expanding
  information-gathering powers and **doubling** maximum civil penalties.
- ⚠️ **Penalty figures conflict and are printed unresolved:** one source cites a maximum of **AUD
  49.5 million** for systemic non-compliance; the eSafety FAQ (updated **2026-09-30**) refers to penalties
  of up to **AUD 109.2 million**. The difference is *probably* the doubling under Act No. 83, but **no
  source confirms that linkage.**
- eSafety is investigating **five platforms**: Facebook, Instagram, Snapchat, TikTok and YouTube.

#### Added 2026-12-02 (pass 14) — the fiscal till plane: the reporting-API region, plus the largest mandate with the smallest ecosystem

**APAC splits cleanly into two groups on this plane, and the split is the same one that explains Europe.**

**Group 1 — reporting APIs, healthy permissive supply.** No certified artefact, so ordinary API ecosystems:

| Country | System | Best permissive repo | Licence (bytes) | Traction | Push |
|---|---|---|---|---|---|
| 🇲🇾 Malaysia | MyInvois | [klsheng/myinvois-php-sdk](https://github.com/klsheng/myinvois-php-sdk) | **MIT** (1092 B, `5e3ae86d46da`) | 103★ | 2026-01-08 |
| 🇹🇼 Taiwan | 電子發票 | [paid-tw/einvoice](https://github.com/paid-tw/einvoice) | **MIT** (1066 B, `e6d60d156efd`) | 159★ | 2026-11-27 |
| 🇹🇼 Taiwan | 發票存摺 passbook | [mdata-group/invoice-mcp](https://github.com/mdata-group/invoice-mcp) | **MIT** (1087 B, `f796e90375cd`) | 13★ | 2026-08-19 |
| 🇮🇩 Indonesia | Coretax era | [artivisi/balaka](https://github.com/artivisi/balaka) | **Apache-2.0** (10774 B, `88f42951abba`) | 48★ | 2026-11-24 |

`paid-tw/einvoice` deserves specific attention: it is **one vendor-agnostic interface over Amego, ECPay,
ezPay and the Ministry of Finance platform**. That abstraction — one API over four providers plus the state —
is the best-designed artefact found anywhere on this plane and the right template for a multi-country build.
Malaysia's permissive layer also has an important wrinkle: the most permissive artefact,
[techtemplemy/mcp-myinvois](https://github.com/techtemplemy/mcp-myinvois), is **WTFPL** (454 B, verified
verbatim) — legally maximal, and the one licence enterprise procurement refuses on the name alone. Budget a
rewrite, not a licence argument.

**Group 2 — India: the largest e-invoicing mandate in the world by transaction count, and almost no open
ecosystem.** `gst einvoice india` returns **3 repositories, all with 0 stars**. The entire findable open agent
layer is [411sst/gst-einvoice-mcp](https://github.com/411sst/gst-einvoice-mcp) (**MIT**, 1076 B,
`a7a1dafb1fe2`), which converts GST invoices to government INV-01 JSON and reports what it could not map.
Vietnam is similar and worse-licensed: the `hoadondientu.gdt.gov.vn` tooling is a handful of unlicensed
VBA/PowerShell scrapers, with only [cuongtranba/vietnam-accounting-skills](https://github.com/cuongtranba/vietnam-accounting-skills)
(MIT, 3★) packaged as an agent skill.

**This is the plane's one genuine anomaly, and it should be stated as such rather than smoothed over.** India
has enormous demand, a published API and no certified-device requirement, so trend 58 predicts a rich
ecosystem — and there is none. The most likely explanation is that Indian GSP/ASP intermediation is handled
by a licensed commercial tier (GST Suvidha Providers) that absorbs the integration work, which would make
India a *transmission*-gated market after all and so a case for legal pass 21's framing rather than against
it. **This was not verified this pass. It is the single highest-value follow-up on this plane.**

#### Added 2026-12-02 (pass 15) — the landed-cost plane: the region that never had the exemption, and the only self-contained open classifier

**The regional fact that reframes the plane.** Most of APAC never offered a meaningful low-value duty
exemption, so the 2026 "de minimis shock" that reorganised US and EU retail is **not a change here — it is the
status quo the rest of the world is converging on.** Thresholds below are from secondary compilations that
disagree with each other; the underlying instruments (`PMK 199/2019`, `PMK 96/2023`, `CBIC Circular 4/2020`)
were **not read**, and `wcoomd.org` returned **HTTP 000**.

| Market | Reported position | Notes and conflicts |
|---|---|---|
| **India** | **No de minimis.** Duty and IGST from the first rupee; courier gift relief abolished 2019 | One source flags that the 2020 CBIC circular describes a **duty-amount non-collection rule, not a shipment-value threshold** — a materially different mechanism. Confirm before advising |
| **Indonesia** | **US$3** per consignment, cut from US$75 in 2020; flat 7.5% duty from US$3 to US$1,500; VAT from the first dollar | One 2026 guide **still lists US$75** — a figure superseded six years ago. A live example of stale secondary data on this plane |
| **Singapore** | **SGD 400 is a GST relief threshold, not a duty exemption** | Since 2023 overseas sellers charge GST at checkout, so GST is due either way. Customs duty de minimis for non-controlled goods remains |
| **China (outbound)** | Export-side reform: Announcement No. 3 of 2025 reportedly lets 9810-channel sellers claim export tax refunds **once goods clear Chinese customs**, rather than after overseas settlement | Cross-border e-commerce exports reported at **¥2.75 trillion (~€350bn) in 2025** — the flow on the other end of every rule in this file |
| **Japan, Korea** | **NOT FOUND** | No repo and **no usable secondary threshold source** located. Declared as a gap, not left silent |

**★ This region holds the single best open-source artefact on the entire plane, and almost nobody will expect
it.** [dcd887/hs-code-mcp-server](https://github.com/dcd887/hs-code-mcp-server) — **MIT** (1063 B,
`bf71f6d53e01`), 9 files but a **3.0 MB tree with its own `data/` directory** carrying the **2026 Chinese
import/export tariff schedule** (README claims 8,972 tariff lines and 1,228 heading descriptions), returning
code, duty rate, VAT **and the basis for each answer**. Measured against every other repo on the plane, it is
**the only one that is simultaneously self-contained, permissively licensed by a real file, and in possession of
its own authoritative dataset.** It has **0 stars**.

The lesson for sourcing, which this KB has now hit twice: the best artefact on a plane can sit in a
non-English-language repo with no traction, and **every star-ranked or English-keyword search misses it.**
Search the national vocabulary — `海关商品编码` found this one.

**Also measured here:**
[OjasKord/hs-code-classifier-mcp-server](https://github.com/OjasKord/hs-code-classifier-mcp-server) (**MIT**,
1078 B `5ad1a13596a7`) validates codes against **Singapore Customs** alongside USITC, CBSA and AU Border Force
— via the third-party HSPing API, and a Glama listing reported it unhealthy in September 2026 (secondary).
**For India — the world's largest e-commerce market by transaction count on some measures — no landed-cost or
classification repo was found at all.**

**What to sell in this region.** The duty question here is **permanent rather than new**, which changes the
pitch from remediation to optimisation: **origin rules and FTA preference**. APAC is dense with overlapping
trade agreements, and preference claims are where duty is actually reduced lawfully — the one place on this
plane where the answer is not "pay more". The only artefact found touching FTA origin auditing is
`Alpha-Park/genpark-…-hs-code-classifier-skill`, **whose licence is a mutilated 643 B MIT with the entire
warranty and liability paragraph deleted** (see `agents/top.md`) — so the capability exists commercially and
not openly.

**Adoption context (consultancy sources).** Deloitte expects APAC to drive **about two-thirds of new global
retail sales** over five years, with agentic AI adoption rising from **29% of consumer businesses to a projected
76% within two years**, while only ~**30%** get at least 40% of AI initiatives into production. A
Visa-commissioned YouGov survey reports **74% of APAC consumers using AI for product discovery**. KPMG notes
Singapore's preference for **voluntary, accountability-based AI governance** over prescriptive rules, and
Singapore's 2026 budget reportedly co-funds SME retail AI training with a **400% tax deduction** on AI spend.
**No 2026 retail-specific AI rule was located for China, Japan, Korea or Australia.**

#### Added 2026-12-02 (pass 16) — the stored-value plane: three countries, three different thresholds, and the only region that holds the money

**The finding that separates APAC from every other region on this plane.** EMEA regulates stored value by
**transaction volume**, North America by a **dormancy clock**. Two major APAC jurisdictions regulate it by
**making the issuer set the money aside** — a safeguarding duty, not a disclosure duty. That is a balance-sheet
consequence, not a compliance document, and it changes the business case for issuing cards at all.

**Japan — the instrument is named in statute and the holder outranks other creditors.** Under the Payment
Services Act, prepaid payment instruments (前払式支払手段) are split into **own-business** and **third-party
business** types, and issuing requires **notification or registration** with the Director-General of the
competent Local Finance Bureau. The safeguarding mechanism is the distinctive part: issuers must maintain
**security deposits** for holders' claims, and **holders have priority over other creditors** in claims for
return of those deposits. Two further structural details:

- **A validity period short enough takes the instrument out of scope**: instruments usable only within a period
  set by Cabinet Order from issue are exempt — that period is **six months**.
- **Article 36 restricts foreign issuers**: a person issuing prepaid instruments abroad must not solicit
  persons in Japan to buy them. A cross-border gift-card programme aimed at Japanese customers is therefore
  not merely a tax question.
- The amended Act is reported to take operational effect **13 June 2026**, and an October 2026 practitioner
  overview lists **"High-Value Electronically Transferable Prepaid Payment Instruments"** as a live topic —
  **what changed for that category could not be established this pass and is not asserted here.**

**China — the threshold is a balance, and the remedy is custody of a fifth of it.** The national framework is
the Ministry of Commerce's interim measures for **single-purpose commercial prepaid cards**
(单用途商业预付卡), effective **1 November 2012**, requiring issuers to file **within 30 days** of starting
prepaid-card business, with group and brand issuers filing at provincial level. The operative action in 2026 is
municipal: **Beijing** issued revised implementation measures (京商秩字〔2026〕16号, dated **11 May 2026**,
published **14 May 2026**) under which:

- issuers whose **prepaid balance reaches ¥200,000** must file with the **district** commerce department, and
- balances brought into custody management must hold **no less than 20% of the prior quarter's prepaid
  balance** in custody,
- with filing materials extended to include a **lease contract or proof of ownership** of the business premises.

**Shanghai is reported to have issued its own measures in June 2026; that document could not be opened and its
content is not asserted here.**

**India — the threshold is per card, and the rules are still a draft.** The RBI published a **draft** Master
Direction on Prepaid Payment Instruments on **22 April 2026**, with comments invited to **22 May 2026**. Under
the draft, instruments are regrouped into **General Purpose PPIs** (Full-KYC and Small) and **Special Purpose
PPIs** (Gift, Transit, and PPIs for foreign nationals/NRIs). For retail gift programmes the material points
are that a **Gift PPI's maximum value shall not exceed ₹10,000** and may be issued **without KYC of the
holder**, while the draft **prohibits purchasing Gift PPIs with cash** — which removes the purchaser-KYC
trigger that applied to cash purchases under the existing framework, by removing the cash channel instead.
The draft also reportedly cuts the Full-KYC monthly cash top-up limit from ₹50,000 to ₹10,000 and limits an
issuer to **one Full-KYC PPI per holder**, which would force consolidation of co-branded wallet stacks.
**⚠️ This is a draft. Whether a final 2026 version has been issued could not be confirmed. Do not quote these
limits as current law.**

**Open-source supply for the APAC duty.** Zero artefacts found that implement a deposit calculation, a custody
ratio, a filing workflow or a per-card cap in any APAC jurisdiction. The only APAC-adjacent artefacts found are
[Faiziimam/agentcart](https://github.com/Faiziimam/agentcart) (Apache-2.0, 11358 B · `cfc7749b96f6`, 45 files)
— an agent that uses a **pre-funded gift-card balance as its spending limit**, with UPI QR human approval, an
India-shaped design — and [cachet-jp/ln-agent-poc-v2](https://github.com/cachet-jp/ln-agent-poc-v2) (MIT,
1068 B · `61344538925c`, 58 files, idle since 2026-06-23), a Japan-origin proof of concept buying gift cards
over Lightning.

**What to sell in this region.**

1. **The safeguarding calculation, per jurisdiction.** Japan's deposit and Beijing's 20%-of-prior-quarter
   custody ratio are both arithmetic over the ledger with a regulatory deadline attached. That is Pattern 67
   with a different formula, and it is the clearest build in the region.
2. **Instrument design as the lever, legitimately.** Japan's six-month Cabinet-Order exemption and India's
   ₹10,000 Gift PPI cap mean **product design changes the regime**. Advising on the design — with the tax and
   licensing advisers in the room — is higher-value than building the compliance after the fact.
3. **Per-municipality rule tables for China.** The national measures are 2012; the operative thresholds are
   municipal and moved in 2026 in at least Beijing and reportedly Shanghai. A dated, sourced table per city is
   the asset, exactly as per-state tables are in North America.
4. **Do not promise a single APAC solution.** Three jurisdictions, three incompatible trigger types (registration
   status, balance, per-card value). A regional rollout is three builds sharing one ledger.

**Adoption context (consultancy sources, directional).** Deloitte's March 2026 work reports ~**29%** adopting
agentic AI today, expected to reach **76%** within two years — from a survey of only **185** consumer-sector
executives across Australia, India, Japan and Singapore, and two-thirds of retail leaders do not expect
customers to let agents purchase on their behalf before **2028**. KPMG reports **38%** of APAC consumers use AI
to help them shop, with privacy concern at **53%**. On governance, KPMG notes **Singapore** emphasises
voluntary, accountability-based AI governance rather than prescriptive regulation.

**⚠️ Gaps and disputes declared.** Every Japanese, Chinese and Indian provision above is **secondary** —
law-firm blogs, a legal-translation site, a municipal government portal and tax/legal trackers. **No primary
statute was read.** Specifically unconfirmed: the content of the Japanese high-value e-transferable PPI
changes; the Shanghai June 2026 measures; whether India's draft is final; whether other Chinese municipalities
set different thresholds; and **South Korea, Indonesia, Australia and Singapore were not searched on this
plane at all.** Japan's ¥-denominated deposit arithmetic (commonly cited as a half-of-unused-balance rule
above a floor) was **not confirmed** and is deliberately omitted.

#### Opportunities, APAC

1. **Build the multi-country abstraction, and copy Taiwan's design.** APAC is the only region where one
   reporting-API client genuinely serves several countries. `paid-tw/einvoice`'s provider-agnostic shape is
   the pattern; extend it across MyInvois and myDATA rather than writing a third bespoke client.
2. **India is an open field with a caveat.** No open competition at all for the world's largest mandate. The
   caveat is the GSP question above — settle it before scoping, because if transmission requires a licensed
   GSP the deliverable is an integration with one, not a replacement for it.
3. **Indonesia's Coretax transition is early.** `artivisi/balaka` (Apache-2.0) is a credible SME accounting
   substrate and the Coretax XML tooling is embryonic (`FSA-G/coretax-xml`, MIT, 2★) — a good moment to
   establish a position.

**Adoption context (secondary, consultancy sources).** Deloitte reports **~29% of APAC retailers adopting
agentic AI today, expected to reach 76% within two years**, and the region driving roughly two-thirds of new
global retail sales over five years. Bain's NRF APAC read is that *the technology is ready, organisations are
not*. KPMG characterises **Singapore** as favouring voluntary, accountability-based AI governance over
prescriptive rules. **⚠️ Declared gap:** no China, Japan or Australia fiscal-till obligation was examined, and
these consultancy figures are vendor-published and unaudited.


#### Added 2026-12-02 (pass 17) — the legal-metrology plane: the region that regulates the listing as well as the instrument

**India is the region's centre of gravity for this plane, and it is the one jurisdiction in this KB where legal metrology carries criminal-grade exposure.** The **Legal Metrology Act 2009** and the **Legal Metrology (Packaged Commodities) Rules** govern both instruments (model approval, verification, stamping) and **declarations on packaged goods** — net quantity, unit sale price, importer identity. The second half is what makes India distinctive: **the declaration obligation reaches the e-commerce listing itself**, not just the physical label.

What the secondary record says, with its disputes intact:

- The **Legal Metrology (Packaged Commodities) Amendment Rules, 2026** were **notified 2026-02-13** and come into force **2026-07-01**, requiring platforms to carry the mandatory declarations on listings.
- A **country-of-origin filter** — searchable and sortable for imported products — was set for **2026-07-01** and then reportedly **deferred to 2027-07-01** (one regulatory alert cites a notification dated 2026-04-27). **The deferral could not be confirmed from an official gazette source** and the two dates circulate interchangeably. Confirm before advising.
- Penalties changed shape, reportedly from **2026-05-01**, under the **Jan Vishwas** amendment approach: an improvement notice for a first offence, escalating monetary penalties thereafter, and the substituted text reportedly extends expressly to **digital modes of sale**. **The specific figures differ between sources and are not reproduced here as fact.**
- A figure for the penalty for operating an instrument **without model approval** appears in one compliance blog's table. It is single-sourced and was **not** published in this KB.

**China** regulates the algorithm rather than the scale, from this plane's point of view: layered rules on algorithms, deep synthesis and generative AI, with mandatory labelling and **CAC filing** — reported at **550+ generative AI services filed** by mid-2026 — plus a new rule on **anthropomorphic AI interaction services** issued **2026-04-10** and effective **2026-07-15**. For a weighed-goods engagement this is the familiar pass-70 **incorporation/nationality gate** stacked on top of the device gate: the instrument must be domestically approved *and* the customer-facing agent must be filed by a local entity.

**Japan** relies on soft law for AI — the **AI Promotion Act** is described as a fundamental law without penalties — while its metrology regime is statutory and long-established. **The specific Japanese instrument-approval provisions were not retrievable this pass and are not characterised here.**

**⚠️ Declared gap, not an absence of activity: no retail-specific AI adoption figure could be sourced for China, India or Japan.** The searches returned region-wide AI-governance analysis and manufacturing/robotics examples (Toyota, FANUC), with one general finding that **fewer than one third** of enterprises adopting generative AI have reached scaled deployment across multiple business units. **Treat APAC retail adoption as unmeasured in this KB rather than low.** Sources also disagree on South Korea's and Vietnam's effective dates (one places Vietnam's law in March 2026), so all APAC dates here are approximate.

**Opportunities, APAC**

1. **The listing-compliance agent for India** — the highest-confidence opportunity in this region's plane, because the obligation is on **data the platform already holds** and is enforced against the **listing**: net quantity, unit sale price, importer details, and the origin filter when it lands. This is Pattern 72's engine pointed at marketplace listings instead of shelf labels, and it is **not gated** by any device approval. Build it with the rule table as configuration, because the dates above are in dispute.
2. **Instrument-estate approval records for multi-state Indian footprints** — the same artefact as NA opportunity 1, with higher stakes given the penalty regime and the stamping/verification cadence.
3. **China: entity-and-instrument gate mapping** — a short advisory establishing which local entity files the agent and which domestic approval the instrument carries, before engineering starts. The pass-70 lesson applies unchanged: in China the gate is the entity, and no architecture routes around it.


#### Added 2026-12-02 (pass 18) — the recall & notification plane: the only region where the obligation lands on the platform

**The finding that changes who the buyer is.** Everywhere else in this plane the duty attaches to the manufacturer,
importer or authorised representative, and the marketplace is a bystander. **In China it attaches to the platform.**
SAMR's announcement of **2025-06-12** on recalls of consumer goods sold online requires e-commerce platform
operators to conduct **dynamic monitoring of defective consumer goods whose information the market regulator has
published**, and to put procedures in place to **stop their sale**. A joint **SAMR + MOFCOM** measure of
**2026-02-13** extends recall supervision to imported food sold through cross-border e-commerce retail, requiring
platforms to **supervise sellers' recall compliance and suspend non-compliant enterprises**, with penalties and
credit-record consequences. A **draft** Food Safety Law revision would go further: where a seller refuses to recall,
the **platform would conduct the recall in the first instance**, with a right of recourse against the seller.

**Commercial consequence:** in China the recall-tooling buyer is a **marketplace**, not a brand — a different sales
motion, a different integration surface, and a requirement that is *continuous monitoring of a regulator's published
feed* rather than episodic filing. That is an engineering problem the studio is well suited to, and notably it sits
on the **read** side of this plane's wall, which is the open side.

**Do not cite the clocks.** One source reports food-recall initiation deadlines moving to **24/36/48 hours** for
levels 1/2/3 from 24/48/72, dated "December 2026" — and its own date is inconsistent with the date of this pass.
The Food Safety Law and Product Quality Law revisions are **drafts** of unconfirmed status. **Existence of the
direction of travel: corroborated. Numbers: not citable.**

**India.** The **Consumer Protection Act, 2019** empowers the **CCPA** to order recalls and issue safety notices
(reported as s. 20), and it has used it — secondary reporting describes the CCPA directing e-commerce sellers to
**recall 515 toys**. A BIS linkage is reported, whereby selling without valid licensing exposes a party to recall
and penalties. Penalty figures in the sources **disagree** (₹10 lakh / ₹50 lakh cited for different violation types)
and the *Consumer Protection (E-Commerce) (Amendment) Rules, 2026* surfaced **by title only** — contents unread.
**Do not quote an Indian penalty figure.**

**Japan.** Serious product incidents must be reported to the **Consumer Affairs Agency within 10 days** of the
manufacturer or importer becoming aware, and the Agency's guidance states the count **includes weekends and national
holidays** — a detail that matters operationally and is unusually clearly stated. Sellers who learn of an incident
must notify the manufacturer or importer. **An unresolved conflict to flag:** the Agency's own English guidance
states that serious incidents **occurring abroad are not subject to report**, while a practitioner guide states an
overseas seller selling into Japan via a digital platform is **treated as the importer** and so falls under the
10-day rule. **Flagged, unresolved** — an overseas-seller client must confirm its status with the Agency.

**Australia.** Under the Australian Consumer Law, suppliers must notify the regulator of a recall **within 2 days**
of taking recall action (reported as s. 128) and must report a death, serious injury or illness linked to a supplied
product **within 2 days** regardless of whether a recall happened (reported as s. 131). A separate **10-day** notice
applies to persons supplied overseas, copied to the ACCC. **The 2-day count is described as calendar days by a
third-party tool and could not be confirmed in the ACCC's own material** — productsafety.gov.au is outside this
session's network allowlist.

**Opportunities, APAC**

1. **The platform recall-monitor for China** — continuous ingest of the regulator's published defective-goods
   information, matched against marketplace listings, with automated stop-sale. **The only region where this is the
   platform's own legal exposure**, which makes it a budgeted line rather than a nice-to-have. Built entirely on the
   open read side.
2. **The 10-day Japan incident pipeline** — intake from sellers to the importer of record, with the clock computed
   on calendar days including holidays, and the dossier prepared for the Agency. **Preparer, never filer.**
3. **The 2-day Australian clock** — the tightest confirmed-shape deadline in the plane. A clock-and-evidence service
   is a narrow, credible first build; take the day-counting rule from local counsel.
4. **India: catalogue screening against CCPA orders** — the 515-toy action shows enforcement reaching e-commerce
   sellers directly. Screening is on the open read side and needs no standing.


#### Environmental-claim substantiation plane — added 2026-12-03 (pass 22)

- ★ **Australia is the live enforcement regime, and it is enforcement-led rather than statute-led.** There is
  **no dedicated greenwashing statute**; the **Australian Consumer Law**'s misleading-conduct prohibition
  carries penalties up to **AUD 50 million per contravention**. The **ACCC** lists greenwashing among its
  **2026–27 enforcement priorities**, having filed two actions at the end of 2025 and launched further
  proceedings in 2026. Its **2023** internet sweep found **57% of 247 businesses** making "concerning"
  claims — the most useful benchmark on this plane for sizing a claim census. Recent matters include Federal
  Court penalties against **Clorox** over "ocean plastic" claims and proceedings against **Australian Gas
  Networks** over a renewable-gas campaign. **ASIC** runs the financial-services side; a Senate inquiry
  report was expected **25 June 2026** and may precede legislative reform — **release and recommendations
  not confirmed by this pass.**
- **The opportunity follows the enforcement, not a filing deadline.** With no statute and no certification
  channel, what an Australian retailer needs is **evidence and copy discipline** — the claim census
  (Pattern 88) and the dossier (Pattern 87). The ACCC's 2023 emissions-claims guidance is the practical
  benchmark to design against.
- **Regional adoption context for the agent layer:** three in four APAC consumers already use AI tools to
  shop, while two-thirds of retail leaders do not expect agent-led purchasing before 2028, and **32% of APAC
  consumers are reluctant to share personal or payment data with AI** — relevant because a claim-checking
  agent reads catalogue and copy, not shopper data, which makes it an unusually easy AI deployment to get
  approved in this region.
- ⚠️ **Declared gap, searched and not found — these are unknowns, not absences.** No current rule change,
  enforcement action or penalty figure could be established for **Japan, China or South Korea**. One
  secondary commentary asserts Japan is tightening eco-labelling and that China has strong laws unevenly
  enforced, naming **no instrument and no date**; a Korea-linked government report on greenwashing
  regulation returned fragmentary text that did not clearly address Korean rules. Closing this needs
  local-language primary sources (**Japan CAA, China SAMR, Korea FTC**). Do not infer from the EU design:
  pass 70 already recorded that this region's incorporation/nationality gates make EU-shaped assumptions
  unreliable here.
- **Do not quote a market size for this plane in this region.** None was located.
#### Added 2026-12-04 (pass 24) — the occupancy & percentage-rent plane: the only region where the turnover figure is a statutory data-protection object, and a change landed eight days ago

**This is the strongest typed requirement on the plane in any region.** Elsewhere the turnover figure is a
contractual number. In Australia it is **confidential by statute, with an enumerated exception list** — which
turns a reporting problem into an access-control and data-model problem.

- **Victoria — Retail Leases Act 2003, s 67 (confidentiality of turnover information).** A landlord must not
  pass on a tenant's turnover information. The exceptions are enumerated: the tenant's consent; **aggregate
  centre-wide figures that do not identify a tenant**; the landlord's advisers; lenders; and prospective
  purchasers. Penalty: **20 penalty units**.
- **South Australia — Retail and Commercial Leases Act 1995, s 51** covers confidentiality of turnover
  information. The same Act treats turnover rent as something other than base rent, because it is **not a
  specified amount of money and varies with the lessee's turnover**.
- **New South Wales — a live statutory change to the *definition of turnover itself*.** The **Retail Leases
  Amendment (Review) Act 2026 is Act No 73 of 2026**: passed **17 November 2026**, sent to the Governor
  **20 November 2026**, **assented 26 November 2026** (NSW Parliament bill page — primary-grade).
  **Schedule 1[12] excludes the profits or takings of a pharmacy business from the definition of
  turnover used to calculate rent for certain retail shop leases**, keyed to the **Health Practitioner
  Regulation National Law, Schedule 5F**.
- ⚠️⚠️ **IT IS NOT IN FORCE. DO NOT SAY IT IS.** The Act **does not commence on assent** — each change starts
  on a day the Government proclaims, and those days may be staggered. **No proclamation was located this
  pass.** The amendments also **do not reach leases or disclosure statements entered into or given before
  commencement**, unless renewed afterwards (by option or by agreement). This resolves a conflict between
  two commentaries reached earlier in the pass — one describing the measure as enacted, one as still before
  the Legislative Council in October 2026. **Both were correct at their own date; assent is 26 November 2026
  and commencement is still open.**
- **NSW disclosure statements** for a shop in a shopping centre are expected to carry centre-level detail,
  including annual turnover, anchor tenants, floor plan and tenancy mix.
- ⚠️ **Reported but NOT verified, and the source did not make the jurisdiction clear:** that landlords may
  not include online transactions in turnover rent unless a sufficient connection with the retail shop can
  be shown. **Do not quote this as a rule** — but note it is the same question being litigated in EMEA, which
  makes it worth closing properly.
- ★ **What a compliant Australian turnover-rent system therefore needs — three requirements, all of them
  builds rather than reports:** (a) **per-line-of-business exclusions driven by an external health statute**
  (the pharmacy carve-out); (b) **aggregate-only disclosure with identified-tenant suppression** for
  centre-level reporting; (c) **a confidentiality boundary with an enumerated exception list** governing who
  may receive the figure. See Pattern 96.
- **Supply, measured: effectively zero.** The only regional artefact located is
  `namansureshjain/Avenue-Supermarts-IFRS-16-Analysis` (**no licence**, last commit 2025-10-29) — an IFRS 16
  analysis of **Avenue Supermarts (DMart)**, a listed Indian retailer. It is analysis of one company, not
  reusable tooling. **No repository implementing any Australian turnover-rent rule was found.**
- **Declared gaps:** **Japan, China, Korea, India, Singapore and Hong Kong retail-lease regimes were not
  searched** on this plane. Within Australia, **only Victoria, South Australia and NSW were established**;
  Queensland's Retail Shop Leases Act 1994 surfaced but **was not read**, and the other states and
  territories were not reached. Unknowns, not absences.

### ⚠️ The finding that makes this region incompatible with the EU design

**Australian guidance bars platforms from requiring government ID or a government-accredited digital ID
to prove age.**

Read that against the EMEA block. The EU's entire architecture — mdoc credentials, EUDI Wallet,
ZKP-over-passport (`av-lib-android-zkp-age-icao` works over **ICAO** travel documents), trust lists of
accredited issuers — **is a government-identity architecture.** In Australia that architecture is not
merely optional; **requiring it is prohibited.**

**So the two leading regimes in the world mandate mutually exclusive technical designs for the same duty.**
There is no single age gate that satisfies both. The EU answer is *cryptographic proof rooted in state
identity*; the Australian answer must be *inference without state identity* — facial age **estimation**,
behavioural signals, or the platform-held signal. **This is the hardest architectural constraint in this
plane and the one most likely to be missed in a global programme**, because the EU work is louder,
better-engineered and far more visible on GitHub.

**Which is why the estimation layer is not optional here.** The only lawful technical paths in Australia
are (a) **age estimation** —
[paplhjak/Facial-Age-Estimation-Benchmark](https://github.com/paplhjak/Facial-Age-Estimation-Benchmark)
(MIT, 73★, CVPR 2024) is the honest starting point because it **measures** models rather than claiming
accuracy, and [lxq1000/SwinFace](https://github.com/lxq1000/SwinFace) (MIT, 143★) is the strongest
located model — or (b) **the store-held age signal**, via the seven permissive Play Age Signals / Declared
Age Range wrappers. Note that (b) is also the design the US app-store statutes assume, so **a
signal-based implementation serves North America and Australia at once** while the EU work serves neither.

**And this is why the region has no open-source supply.** Searched 2026-12-01:
**`esafety social media minimum age australia` → 0 repositories.** The mechanism is the one this fleet's
automotive KB identified and this pass now confirms in a second industry: **Australia published a
*criterion* ("highly effective", layered, not government ID) and not a *format*.** A criterion cannot be
implemented against — there is no schema, no test vector, no reference app, and conformance is judged
after the fact by a regulator. **Volunteers implement formats; nobody can volunteer against a judgement
call.** Severity is irrelevant: Australia has the heaviest penalties located in this plane (up to AUD
109.2 m) and the largest enforced population effect (4.7 m accounts) and produces **nothing**.

**Honest statement of this region's limits — this is the weakest-covered region in this pass.** Nothing
was located on age-restricted **retail** duties (alcohol, tobacco, vaping) in **Japan, South Korea,
China, India, Singapore, Indonesia or any ASEAN instrument** — the searches run were about the online
minimum-age regimes, and the physical-retail side of APAC is **unmeasured, not absent**. The Australian
regime addressed above is a **social-media** duty, not a retail-sales duty; its relevance to a retail
engagement is the **architectural prohibition on government ID**, which would carry across to any
Australian age gate, and that carry-across is **this KB's inference, not a stated rule.** A retail
engagement in Australia needs local counsel on whether the ID prohibition extends to point-of-sale.


#### Added 2026-12-02 (pass 19) — the in-store loss plane: the only region with a regulator decision on *this exact use case*, and the only one that rations by filing

**★ Australia has produced the most directly applicable decision in the world on this plane**, and it is worth more
to a retail engagement than anything in EMEA or NA because the deployed purpose matches the client's brief exactly.
The **OAIC found Kmart Australia's use of facial recognition unlawful (determination September 2025)**: **28
stores**, **June 2020 – July 2022**, deployed **specifically to tackle refund fraud**. Everyone entering the stores
and everyone presenting at a returns counter had their facial images captured and analysed. No notice, no consent;
the unlawful-activity-investigation exemption was rejected. The reasoning is the part to keep: collecting
biometrics from **everyone entering 28 stores when only a small proportion may have been involved in or suspected
of refund fraud** was **disproportionate**; the system had **limited utility**; and **less privacy-intrusive
methods were available**. Remedy: stop using FRT and publish an apology within 30 days — **no financial penalty**.
⚠️ An Administrative Review Tribunal review is reported.

This followed the **Bunnings** matter (2024 determination; **62 stores, 2018–2021**), whose **ART decision of
February 2026** is reported to have affirmed aspects of the Commissioner's findings. On **2026-07-29** the OAIC
published **updated guidance on FRT in retail spaces**, drawing on that decision. Its content, as reported:
privacy-by-design and a **privacy impact assessment before deployment**; **clear notification — "a general
reference to CCTV is not enough"**; and where consent cannot be obtained, reliance on an exception such as legal
authorisation or a *permitted general situation*. The Commissioner's framing is explicit: **"These two decisions do
not impose a ban on the use of FRT"** — it is case-by-case, per store. Public opinion is moving against it:
**45% of Australians see FRT as a significant privacy risk, up from 27% in 2023** (OAIC community attitudes, 2026).
⚠️ Industry positions recorded as claims: the Shopping Centre Council of Australia welcomed the guidance, and a
retail association cites ~80% shopper support for use against violence and offenders.

**★ China rations this plane by filing — the gate species the fleet catalogued as registration, now in retail.**
The CAC's **Security Management Measures for Facial Recognition Technology Applications took effect 2025-06-01**
(⚠️ issuance date reported as both 13 and 21 March 2025). Two provisions govern a store: **facial recognition must
not be the sole verification method where a non-facial alternative exists**, and individuals **cannot be compelled**
to verify by face. And **Article 15: once stored facial information reaches 100,000 individuals, the processor must
complete filing with the provincial-or-above cyberspace administration within 30 business days.** For a chain
retailer, 100,000 faces is a few weeks of footfall — **this is the one jurisdiction where scale itself triggers a
registration duty.** ⚠️ Whether an entrusted processor handling 100,000 faces on a retailer's behalf must also
file is reported as **unsettled in current filing practice** — a live question for any Globant build that would
host the data. Enforcement context: Beijing ran a rectification campaign on **mandatory facial recognition in
public venues and offline consumption scenarios**.

**Japan tightened the data category this year.** An **APPI amendment passed the Diet 2026-07-10 and was promulgated
2026-07-17**, creating a **special category for facial feature data**: processors must **publish details of what
they do with it**, and it **cannot be shared through the opt-out mechanism**. ⚠️ Detailed rules are still being
drafted, with a first draft covering face data **scheduled 2026-11-25** — status not confirmed by this pass.

**India has no dedicated FRT law.** The DPDP Act covers it generally; **DPDP Rules were notified 2025-11-14 with an
18-month transition running to approximately May 2027.** Commentary notes the Act sets different obligations for
businesses than for the state.

**⚠️ Declared gaps in this region.** **South Korea**: PIPA applies generally and biometric data is sensitive, but
**no retail-specific rule or enforcement action was found** — searched, not located. **No retail FRT enforcement
action was found in Japan, India or Korea at all.** No primary text was read for any APAC instrument.

**Opportunities, in priority order.**
1. **Australia is the best-specified market in the world for a compliant rebuild.** The regulator has published
   both the failure reasoning and, in its 2026 guidance, the expected process. A retailer that has stopped FRT
   still has the underlying refund-fraud problem — **and the OAIC's own reasoning names the solution: the less
   privacy-intrusive method.** That is Pattern 76 plus Pattern 77, sold as remediation.
2. **China: a filing-threshold assessment**, plus architecture that keeps stored faces under the Article 15
   threshold or eliminates them. The *alternative-method* requirement makes non-biometric detection a compliance
   feature, not a compromise.
3. **Japan: a facial-feature-data disclosure register** — the amendment requires publication of use details, and
   nothing open-source produces that artefact.
4. **Region-wide: refund-fraud detection without identity.** Refund abuse is the named driver in the Kmart matter
   and it is a *transaction* pattern — detectable in POS exception data (zero open-source supply) without a camera.
#### Added 2026-12-02 (pass 20) — the payment-acceptance plane: the only region where the architecture is the law, and the only one with a nationality gate

**This is the region that changes how the invariant is sold.** Everywhere else, *the agent must never touch the
PAN* is an architecture recommendation that reduces cost and scope. In **India it is reported to be prohibition.**
Secondary reporting on the RBI's **2026 consolidated card directions** — **25 earlier circulars merged into one
framework** — states that entities in the card payment chain **other than card issuers and card networks are
prohibited from storing actual card data** for card-not-present transactions, retaining only the **last four
digits and the issuer name** for reconciliation; that registering a card with a token requestor requires
**explicit consent authenticated with an additional factor**, with **fresh consent on card renewal or
replacement**; that **tokenisation must be free to cardholders**; that issuers must let customers **view every
merchant their card is tokenised with and deregister those tokens** via app, net-banking, IVR or branch; and that
in **October 2026** card-on-file tokenisation was extended to **cross-border** e-commerce so card details are not
stored on foreign merchants' servers. ⚠️ **The RBI text was not read** (`intel/trends.md` §10), and sources
conflict on one compliance date (**2026-04-01** per one outlet). **Confirm before advising.**

**The consequence for a studio is unusually clean:** in India the lowest-scope design is not the cheap option, it
is the only lawful one — so Pattern 79 stops being a cost argument and becomes a compliance argument. The
**token lifecycle** requirements (view, deregister, re-consent on reissue) are concrete, enumerable features that
someone must build.

**And this region supplies the fleet's nationality gate, now confirmed in retail payments.** An operator guide
states there is **no direct merchant-acceptance path for foreign entities** for China's e-CNY, that a **PBOC
licence requires a PRC entity and discretionary approval**, and that a January 2026 framework change expands
domestic utility **without** opening a foreign-merchant route — so foreign operators work through licensed
intermediaries. ⚠️ One secondary source; **no PBOC text was read.** This is the same **incorporation/nationality**
gate the fleet catalogued in media, reproduced on a different plane in a different industry: **a gate no
certificate, budget or architecture clears.**

**Elsewhere in region:** PayPay added **UnionPay QR acceptance** across participating Japanese merchants in
**September 2026** via HIVEX, letting UnionPay App users from the mainland, Hong Kong and Macau pay without
installing PayPay (⚠️ "nationwide" describes PayPay's network, not universal UnionPay capability; UnionPay's own
Japan merchant figure is on a ~10-year-old page and must not be quoted). Singapore is reported to prefer
**voluntary, accountability-based AI governance** over prescriptive rules. Deloitte puts APAC at about
**two-thirds of new global retail sales** over five years with agentic AI adoption at **~29% today → 76% within
two years**; Bain's NRF APAC read is "the technology is ready, the organisations are not". ⚠️ Consultancy
figures.

**Opportunities, in priority order.**
1. **The token lifecycle manager for India.** Consent capture with an additional factor, re-consent on reissue,
   a customer-facing register of tokenised merchants, and deregistration across channels. **Mandated, enumerable,
   PAN-free, and no open-source supply measured.** The strongest regional fit on this plane.
2. **Cross-border CoFT migration** for retailers selling into India from foreign infrastructure — the October
   2026 extension creates a dated remediation programme with a clear finish line.
3. **Agentic checkout at volume**, built on the permissive spine (Pattern 79), in the region with the steepest
   reported adoption curve.
4. **China: advise, do not build acceptance.** Scope the intermediary relationship and say plainly that the
   licence route requires a local entity and discretionary approval. **Do not promise an acceptance integration.**

#### Added 2026-12-02 (pass 21) — the food-benefit redemption plane in APAC: the hardest gate on the plane, the densest commons, and none of it carries a licence

**Where the gate sits here: on the person.** India's Public Distribution System distributes grain through Fair Price
Shops against **Aadhaar biometric authentication on a state-supplied ePoS device**; ONORC makes the entitlement
portable across shops nationally, settled through a central IMPDS portal. This is the **eighth gate type** in the
fleet catalogue and the only one where the regulated subject is **the shopper** (see `intel/trends.md` §3).

**The measurement that decides the engagement.** Seven live repositories were cloned and measured — trees from 5 to
290 tracked files, **every one committed within the last three months** — and **7/7 carry no licence file at any
location in the tree.** The most substantial are
[Gunasekaran-12/Smart-Ration-Shop](https://github.com/Gunasekaran-12/Smart-Ration-Shop) (231 files, stock ledger +
POS + JWT REST API), [PratikPDahale/smart-pds-platform](https://github.com/PratikPDahale/smart-pds-platform)
(290 files, Spring Boot + React + a Python forecasting service) and
[SanketKalambe/RationSetu](https://github.com/SanketKalambe/RationSetu) (118 files, an ePoS **simulator**:
scan → verify → dispense → pay → receipt with optical and WebAuthn biometric). **None is usable in a client
engagement: no licence means no grant.** No government ePoS or ONORC source was located.

**Why they are all simulators, and why that is informative rather than disappointing.** The gate is *modellable*
but not *executable* — anyone can model the five-step flow, nobody outside the programme can authenticate against
it. So the commons forms and then stops at the boundary. One repo states it runs in demo mode on synthetic data;
another's compliance claims are explicitly unverified.

1. **The licence conversation is the engagement opener, not a footnote.** Seven unlicensed reference
   implementations are a *design corpus* and not a dependency. Read them for the flow; write the code. Any proposal
   that lists one as a component is defective.
2. **Agentic retail is moving faster here than anywhere, which raises the stakes on the protocol gap.** Deloitte
   reports **76% of consumer businesses expected to adopt agentic AI within two years, from 29% now**; Lazada
   launched AI agents with a shopping-agent pilot reporting **+42% orders**; Grab launched a Shopping Agent
   (Apr 2026); DBS was the first APAC issuer piloting Visa Intelligent Commerce (Feb 2026). Counterweight:
   **two-thirds of retail leaders do not expect shoppers to let agents buy for them before 2028**, and Visa found
   **32% of APAC consumers reluctant** to share payment data with AI.
3. **Build the privacy argument from the architecture, because here it is free.** A gate on the customer's identity
   **cannot be satisfied by procurement** and sits permanently outside the retailer's system boundary. That is a
   genuine privacy-preserving property, not a claim — and it is the strongest version of the no-face-gallery
   argument this KB has made.
4. **Regulatory calendar for any agent touching entitlement data** (reported, not read): Korea's AI Framework Act
   in force **22 Jan 2026**; Vietnam's AI law **1 Mar 2026**; Australian disclosure of computer-assisted decisions
   about individuals from **10 Dec 2026**; Indonesia's implementing regulation **Jan 2027**; Japan guidance-led;
   Singapore's PDPC expects meaningful consent plus transparency when personal data feeds recommendations.
5. **Stated as an informed gap:** no open-source food-benefit retail tooling was located for **China, Japan, Korea,
   Indonesia or Australia**. The APAC commons on this plane is **India's alone**.

**What not to promise.** No Aadhaar or ePoS integration, no IMPDS access, no claim that any repo above is
government-sanctioned, and no entitlement quantity or portability rule — the ONORC and IMPDS portals were **not
read**. Verify every regulatory date above against the primary instrument before it reaches a client.


#### Added 2026-12-03 (pass 23) — the trade-funds plane: the most actively enforced region, and the enforcement names the fees

**Korea is the single most on-point enforcement regime on this plane anywhere, and it is current.** Under the
**Large-Scale Retail Business Act**, the KFTC has issued a run of actions that read like a specification of
what this plane's software would have to check:

| Respondent | Reported penalty | Conduct found |
|---|---|---|
| **Coupang** | ₩2.19bn | Forcing unfair reductions in supply unit prices; **passing on costs such as advertising expenses**; delaying payment (some payments **overdue by as much as 233 days**); failing to return goods without justification. Reported as the **first sanction under the payment deadline introduced April 2021** |
| **Nonghyup Hanaro Distribution** | ₩462m | Collecting **"new product placement fees" on items that had been on the market for up to 8 years 9 months**; late contract delivery; deploying promotional staff without written agreements |
| **Nonghyup retail arm** | ₩4.23bn | Charging 71 suppliers interest when they requested payment ahead of contractual deadlines; handling fees of **1–2% imposed on 245 suppliers, 2019–2026** |
| **Lotte Shopping** | ~₩569m | Contract delays, late payments, worker dispatch |

The Nonghyup Hanaro action is, in substance, **a slotting-fee enforcement case** — a "new product" fee
charged on a product that is nearly nine years old. That is a testable arithmetic condition over a product
master, and it is the clearest example this KB has found of a prohibition that software could actually
adjudicate.

**Pending, and not yet law:** the KFTC issued a legislative notice to scale penalties to the size of each
violation, raise minimum penalties and increase them for repeat offenders (comments due **2026-09-16** for
subsidiary rules and **2026-10-06** for the decree) — **finalisation unconfirmed**. Separately, the Act
currently permits only administrative fines; after Coupang refused an on-site investigation the KFTC chair
proposed adding a fine of about **1% of total revenue** for refusing an investigation — **a proposal, not
law**. Do not sell against either.

**Australia — the transition window has closed.** The remade **Food and Grocery Code of Conduct** became
**mandatory on 2025-04-01** for large grocery businesses and very large retailers, enforced by the ACCC. The
**transition period for pre-existing agreements ended 2026-04-01**, so the Code now covers **every** grocery
supply agreement regardless of when it was signed — that date has passed, which makes Australia a
remediation sale today rather than a readiness sale. A separate **prohibition on excessive pricing by very
large retailers applies from 2026-07-01**, also already live.
⚠️ Penalties are reported by third parties as the greatest of **A$10m, 3× the benefit, or 10% of turnover**,
with lower maxima for lesser breaches — **I could not confirm these figures on the ACCC's own pages**, so
attribute them rather than asserting them.

**Japan — renamed and in force since 2026-01-01.** The former Act against Delay in Payment of Subcontract
Proceeds took effect in amended, renamed form on **2026-01-01**: promissory notes banned, **transfer fees
may no longer be charged to the supplier**, price-setting without consultation prohibited, the payment due
date must be **a specific date within 60 days** of receipt, and scope extended by a **headcount test**
alongside the capital test and to **specified transport contracts**.
⚠️ **The English name is unsettled across sources** — "Fair Transaction Act", "Transaction Optimization
Act", *Toriteki-hō* — and the official translation renames "subcontractor" to "small and medium-sized
contractor" and "principal contractor" to "commissioning business operator". **Do not quote any one English
title as official.**

**The commercial read for APAC.** Korea and Australia are the two regimes that require a **written
artefact** — written contracts immediately on signing (Korea), written grocery supply agreements
(Australia). That is why this pass predicts the first buyer-side open-source tool will appear here rather
than in the US or UK: a required document gets automated, a prohibition does not. **Supply measured on this
plane in APAC: zero repositories.** Not low activity — nothing, and the Korean domestic retail EDI format
was never searched, which is a declared gap in my coverage rather than a finding about the region.


#### Added 2026-12-04 (pass 25) — the trader-traceability plane in APAC: the region with the oldest duty and the nearest deadline, 28 days out

⚠️ **Secondary sources only. `faolex.fao.org` (hosting the China E-Commerce Law text) did not resolve.**

★ **THIS IS THE REGION WITH THE PLANE'S LIVE DEADLINE, AND IT IS 28 DAYS FROM THIS PASS.**

**India — Consumer Protection (E-Commerce) (Amendment) Rules, 2026.** Reportedly notified **9 September
2026**, in force **1 January 2027**. Reported content:

- Revised **Rule 5(3)(a)**: pre-purchase seller details — business name (registered or not), geographic
  address, customer care number, **website and e-mail where available**, plus ratings/aggregated feedback.
- A **post-purchase right**: on written request after buying, a consumer may obtain the seller's **principal
  address including headquarters and branches** for dispute resolution.
- The seller's name on invoices **in the same font size as the marketplace's own name** — an unusually
  prescriptive presentation rule, and the sort of requirement that is cheap in law and awkward in a
  templating system.
- **Rule 4(6)**: disclosure of the **importer** for imported goods.
- Seller onboarding information must be kept **complete and updated throughout the relationship** — a
  continuous obligation, not a one-time check.

⚠️ Sources disagree on the rule numbering of the invoice clause (one places it at Rule 4(14)); the Gazette
reference reported is **G.S.R. 789(E)** and **was not read**. **Verify before quoting a rule number to a
client — but the 1 January 2027 date is reported consistently and is the commercial hook of this entire pass.**

**China — the oldest and strictest version of the duty.** **E-Commerce Law Art. 27** requires platform
operators to **verify and register** the identity, address, contact details and **administrative licences**
of every business operator on the platform, keep that register updated, and **submit identity and
tax-related information to the tax authorities**. Penalty reported at **RMB 500,000** alongside other
measures. ★ **Note what this is: the duty is not only to verify but to REPORT the verified record onward to
the state. That is a materially different artefact from the EU's "hold it and make best efforts" and the
US's "hold it and disclose to the buyer" — the Chinese artefact is a filing.** ⚠️ Text not read.

**Supply, and it is the region's weak point.** **No APAC-origin permissive trader-verification tool was
found.** The permissive estate on this plane is European (OpenSanctions, FollowTheMoney) and the register
clients target EU/global registers — `laravel-company-lookup`'s 32 registries are EU-weighted, and GLEIF is
global but is an *identity* register, not a trade register. **For India's Rule 5(3)(a) and China's Art. 27
there is no open adapter to the relevant national register at all.** This is a genuine, measured gap and
the most defensible build-versus-reuse argument in the region: **in EMEA you integrate; in APAC you build
the adapter, and should price it that way.**

**Opportunity in APAC.** The 1 January 2027 India date is the only hard near-term deadline on the entire
plane, and the obligations are **continuous** (keep onboarding data current) rather than one-off — which
makes it a run-rate engagement, not a project. **The presentation requirements (invoice font parity,
pre-purchase disclosure fields) are pure front-end work with no licensed-act problem and no register
dependency, so they are deliverable inside 28 days.** The register-confirmation half is not, and should be
staged after. Recipe 99.

**Gaps declared, and they are wide.** Japan, South Korea, Singapore, Indonesia, Malaysia, the Philippines,
Vietnam, Taiwan, Australia and New Zealand marketplace-seller rules were **NOT** reached this pass. Australia
in particular is a known gap: the ACCC has an active interest in marketplace accountability and it was not
searched. **An informed gap, declared: this section covers two countries of the region's dozen, and the
reader should treat the other ten as unmeasured rather than empty.**
#### Added 2026-12-05 (pass 26) — the point-of-sale consumer-credit plane in APAC: the oldest BNPL credit regime on earth, three incompatible designs, and still no permissive code

⚠️ **Secondary sources only. All repository facts are first-hand.**

★ **APAC regulated this product before anyone else and has done it three different ways — a statute, a code
of conduct, and a hard numeric cap. For a Globant engagement this is the region where the requirement is
clearest and the open-source base is identical to everywhere else: nothing.**

**Australia — the deepest regime, in force since 2025-06-10.** The **National Consumer Credit Protection Act**
now treats BNPL as a **low-cost credit contract (LCCC)**. Measured consistently across sources:

- A provider of credit under an LCCC **must hold and maintain an Australian Credit Licence.**
- **Responsible lending obligations apply** to contracts entered on or after 2025-06-10, with **modified**
  requirements for LCCCs — ★ **the assessment window for reasonable inquiries, verification and the
  unsuitability assessment is extended from 90 days to 120 days.** That number is a system requirement, not
  trivia: it sets the staleness tolerance of the affordability record.
- **Fee caps live in reg. 69G** of the NCCP Regulations, assessed across all LCCCs between the same provider
  and consumer in a 12-month fee period. **A BNPL contract that breaches the caps is still regulated — it just
  loses the LCCC modifications.** ⚠️ One secondary source gives the caps as **A$200** in the first 12 months
  and **A$125** thereafter; **this could not be confirmed against the regulation and is NOT propagated as
  fact.**
- **AFCA membership is mandatory** for all BNPL providers from 2025-06-10. ASIC published **Regulatory Guide
  281** on low-cost credit contracts.

**South Korea — regulation by arithmetic.** The revised **Electronic Financial Transactions Act** limits a
BNPL customer to about **KRW 300,000** (~USD 300), caps a provider's total credit at **15% of prior-quarter
payments**, and **prohibits BNPL from being used to repay personal financial debt.** ★ **This is the only
regime on the plane whose primary control is a computable ceiling rather than a disclosure** — which makes it
the easiest to implement correctly and the easiest to breach silently at scale.

**Singapore — a code, not a statute.** MAS oversight alongside a FinTech Association **BNPL Code of Conduct**
that caps consumer credit, standardises fees and prohibits excessive debt accumulation. **A code of conduct is
an audit against a document, not a filing against a schema** — which by `intel/trends.md` #107 predicts the
zero that was measured.

**India — identified and not reached.** BNPL providers are reported to need stronger regulated lending
partnerships or their own lending licences. ⚠️ **The RBI's Digital Lending Directions were NOT returned by the
regional query and were NOT separately searched. This is an uninvestigated gap, not a refuted one.**

**Adjacent AI regulation that lands on the same decision engine.** South Korea's **AI framework law took
effect January 2026**, with the government signalling **2026 as a pilot period with limited enforcement**.
**Vietnam's Law on Artificial Intelligence took effect 2026-03-01.** **Taiwan passed its AI Basic Act in
December 2025.** ⇒ **An automated creditworthiness decision in Seoul is simultaneously a credit-law object and
an AI-law object.** CCD2 Art. 18(8) has a structural counterpart here, and the reason-code stability problem
(`compose/patterns.md` anti-patterns, this pass) is the same problem in both.

**Supply, measured.** Nothing APAC-specific. The permissive estate an APAC build would draw on is the generic
one: `ing-bank/skorecard` (MIT, 116★), `amphibian-dev/toad` (MIT, 528★),
`jstephenj14/Monotonic-WOE-Binning-Algorithm` (MIT, 119★), plus a schedule library. **`annual percentage rate`
is zero across all nine platforms examined, Australia included.**

**Opportunity in APAC.** ★ **This is the region where the deliverable is a LICENCE EVIDENCE PACK rather than a
disclosure generator.** Australia's regime wants the assessment record, the 120-day window, the reg. 69G fee
arithmetic and the AFCA complaint trail — **all of which are the same credit-agreement entity Recipe 104
builds, reported differently.** Korea wants a ceiling monitor: per-customer exposure against KRW 300,000 and
provider exposure against 15% of prior-quarter payments, computed continuously. **Both are engineering against
numbers, with no licensed-act problem and no legal-opinion dependency** — which makes APAC the fastest region
on this plane to a defensible fixed price.

⚠️ **Gaps declared:** **no Japanese, Korean, Chinese or Arabic query was run on this plane.** This is exactly
the gap healthcare-22 found decisive in APAC and it is left open deliberately. Japan's Installment Sales Act,
Indonesia, the Philippines, Thailand, Malaysia, Vietnam, Taiwan, Hong Kong and New Zealand were **not reached**.


#### Added 2026-12-05 (pass 27) — the supply-chain forced-labour plane in APAC: the region that is converting transparency into enforcement, and nothing has been enacted yet

**The duty, and every item in it is a proposal.** **Australia** has run the Modern Slavery Act for seven
years **with no penalties for non-compliance**. On **2026-07-16** the government announced a **new criminal
offence** aimed at entities above **AUD 100 million** consolidated revenue that fail to prevent modern
slavery in their supply chains, with a **reasonable-steps defence**, plus **civil penalties** for breaching
reporting duties and for false or misleading statements. The **Anti-Slavery Commissioner's October 2026
framework** proposes **mandatory risk-based due diligence** for all reporting entities, graduated regulator
enforcement and a **civil right of action for victims**; the **McMillan Review** recommended lowering the
threshold to **AUD 50 million**. **None of this is law yet.** **South Korea** has two mandatory-HRDD bills
before the National Assembly covering companies above **500 employees or ₩200 billion (~US$144M)** in sales;
the **National Human Rights Commission urged a fast-track on 2026-08-20**, and commentary expects **no full
effect before 2027 at the earliest**. **Japan**'s 2022 METI guidelines remain **non-binding**; a 2026 METI
report puts human-rights due-diligence implementation at **42.1% among large manufacturers**, and advocacy
groups are pressing for a forced-labour **import ban** that does not exist. [All secondary.]

**The supply, first-hand.** There is no APAC-specific tier to table. The region's duties are disclosure
duties or proposals, and `modern slavery` → **121** worldwide with its highest-starred purpose-built repo
(`Project-AIMS`, MIT, 29★) **dead since 2023-04-20**; the freshest statement-analysis work,
`mila-studios/ai4h_aims-au` (**CC-BY-4.0**, 15★, 2026-08-15), **is built on the Australian regime** and is
therefore the region's real artefact — **and it reads statements rather than producing them.**

⇒ ★ **APAC is the pass's cleanest prospective test of #114.** Australia is moving from *narrative* to
*enforcement with penalties* **without creating a list**. #114 predicts that penalties alone will **not**
produce permissive supply — what would produce it is a list or a border check. **If Australia enacts the
offence and permissive Australian compliance tooling appears anyway, #114 is weakened on its chokepoint
term.** Re-measure `modern slavery` (121) and the Australian slice after enactment.

**Commercial line:** the sellable object in APAC today is the **reasonable-steps evidence file** — the
record that discharges a defence that does not exist yet, for a client that will need it on enactment.
Pattern 106's dated evidentiary record transfers directly; Pattern 108 is the near-term revenue.

📋 **Gaps:** **no CJK query was run** (healthcare-23 found exactly that gap decisive in APAC, and pass 26
declared the same gap open — **it is now open for a second consecutive retail pass**); India's position was
not searched at all; and APAC AI-retail *regulation* returned only Singapore's voluntary posture.


#### Added 2026-12-06 (pass 28) — the pre-market product register plane in APAC: the region with the oldest labelling programmes on earth, a true zero of open supply, and the pass that finally settled its CJK debt

**The duty.** Three mature, independent regimes, all register-based. **India** — the Bureau of Energy Efficiency
runs the star-label programme with a public product database at `beestarlabel.com`; the **Bureau of Energy
Efficiency (Appliance Labelling) Regulations, 2025** are reported as notified on **2025-07-10**, and BEE has
proposed **QR codes on star labels linking to the registered appliance database**. **Japan** — the Top Runner
programme and its 省エネラベル labelling. **China** — the China Energy Label with its own product database.
[Named-source search results; none of these registers was reached and the QR rollout's status is unconfirmed.]

**The measurement, first-hand this pass:** `BEE star label India` **0**, `beestarlabel` **0**,
`star rating appliance BEE` **0**, `Top Runner appliance Japan` **0**, `省エネラベル` **0**,
`China energy label CEL` **0**, `中国能效标识` **34**, and the decisive one — **`能效标识 备案` (the label plus
the act of filing) = 0, a TRUE zero.**

★★★ **PASS 27'S OPEN CJK DEBT IS PAID, AND THE ANSWER IS THE OPPOSITE OF WHAT THE DEBT ASSUMED.** Pass 27's gap
register carried "**No CJK query run — second consecutive retail pass with this gap open**" and called it the gap
healthcare-22 found decisive in APAC. **Run here, the CJK query does not open the region — it produces the
fleet's largest false-positive count to date.** `能效标识` returns **338** and the top 20 by stars contains
**zero** on-plane repositories: `fighting41love/funNLP` (**84,913★**, Chinese sensitive-word and vocabulary
lists), `Dujltqzv/Some-Many-Books` (**26,957★**, a book list), a music player, `x86-bare-metal-examples`,
several copies of `china-dictatorship`, a document parser. **The term is a dictionary entry inside very large
word-list corpora, not a homonym.** Companion counts: `能效等级` **662**, `能效标签` **210**.
⇒ 🔴 **THE FIX, REUSABLE IN EVERY INDUSTRY: ADD THE PROCESS WORD. The noun is corpus noise; the verb is the
duty. `能效标识` = 338 noise, `能效标识 备案` = 0 true zero.**

⇒ **APAC therefore reads as an INFORMED ZERO, which is a different and more valuable thing than an unmeasured
one.** India is the closest analogue to EPREL anywhere outside Europe — a public per-model database with a QR
plan to link consumers straight into it — **and it has produced no repositories, because it publishes no API.**
That is the cleanest possible confirmation of this pass's fifth term: **the register and the QR code are not
enough; the machine channel is the variable.**

**What this makes sellable here.** Pattern 113, not Pattern 109 — acquisition and reconciliation per
jurisdiction, with the lawful bulk channel established in writing first. ★ **India is the one market where
the QR proposal, if it lands, would create an addressable identifier per model; a studio that has already built
the reconciliation layer would be the only party ready for it.**

📋 **Stated gaps.** No Korean, Thai, Vietnamese or Indonesian query was run. Japan returned **0** on both its
English and Japanese terms — informative, since Top Runner is the oldest such programme in the world. India's
QR rollout status, China's register access terms and Brazil-style public searchability for any APAC register
were **not verified**. Regional AI-retail *regulation* again returned only Singapore's voluntary
accountability-based posture.

#### Added 2026-12-06 (pass 29) — the repair & spare-parts obligation plane in APAC: the oldest duty on the plane, carried by a consumer-guarantee statute rather than a repair statute, and enforced once in three and a half years

**The structural fact, and it is the opposite of what the region's reputation predicts.** APAC does not lack a
repair obligation — **Australia has had one longer than the EU**, and it is not a repair statute at all. Under
**section 58 of the Australian Consumer Law**, the manufacturer or importer must provide **spare parts and
repair facilities for a reasonable time after purchase**. It is a **consumer guarantee**, which means: no
register, no label, no form, no filing, and **nothing for a retailer's software to emit**.

**The region, country by country:**

| Country | Instrument | Status, as reported | What it asks of a retailer |
|---|---|---|---|
| **Australia** | **ACL s.58** consumer guarantee (spare parts + repair facilities, reasonable time) | **Live, and long-standing** | ⛔ Nothing — duty is on manufacturer/importer |
| **Australia** (agricultural machinery) | Extension of the motor-vehicle-style framework to farm machinery | **State and territory Treasurers agreed 2025-11-28**; government confirmed legislation to be tabled **from February 2026**. ⚠️ **Not confirmed as tabled** | ⛔ Not retail |
| **Australia** (consumer electronics) | — | ⛔ **No electronics-specific right-to-repair legislation** | — |
| **South Korea** | Draft R2R framework for digital electronics, reported to propose **mandatory repairability ratings and labelling** plus duties to supply manuals and spare parts | ⚠️ **Draft. Enactment not confirmed** | ⚠️ **If enacted, Korea becomes the second jurisdiction on earth with a repairability *labelling* duty** — the one to watch |
| **Japan** | — | ⛔ **No repair-specific law.** A Waseda University analysis notes no law squarely compels parts or repair information, and that the **Anti-monopoly Act** is the lever where a manufacturer ties sales to repair services | ⛔ Nothing |
| **China** | Reported (2024 review) to have "instigated some activities" via regulation or ministry-run portals | ⚠️ **No 2026 obligation for consumer electronics found** | ⛔ Nothing found |
| **India** | **Right to Repair portal** (ministry-run) | Reported in the same 2024 review | ⛔ Nothing found |

⚠️ **The enforcement datum is the useful one, and the sources conflict.** One source reports the **ACCC
commenced Federal Court proceedings against Subaru Australia in August 2026** over alleged failures to give
independent repairers equal access under the motor-vehicle information scheme; another reports the ACCC has
issued **exactly one infringement notice in three and a half years** under that scheme. **These do not fully
agree and both are 2026 sources of mixed quality.** A third notes the existing scheme gives independent
mechanics *information but not parts* — i.e. **the statutory review will decide whether Australia's right to
repair stops at information or reaches the parts shelf.**

⇒ **The region's architecture, stated once:** APAC is the only region where the duty is **old, broad, judged
case-by-case against "reasonable time", and therefore unprogrammable.** A consumer guarantee has no artefact. ⇒
**There is nothing for an open-source project to implement, and the measurement confirms it exactly.**

**Measured supply, 2026-12-06.** `consumer guarantee Australia ACL` → **0**. `right to repair India` → **2**,
both read and **both irrelevant**: a 2020 Samsung microwave repair-service page and a **2017 robotic
hair-transplant machine**. `repairability` → 48,626 globally and **0 of the top 8 by stars concern product
repair** (see `agents/trending.md` pass 29 for the full contamination table). **No APAC-origin repository on
this plane was found, in any of the languages probed.**

⇒ 🔴 **AND THIS IS AN INFORMED ZERO, NOT A SILENCE.** The region with the **oldest** repair obligation on the
plane has **no repositories implementing it** — because a consumer guarantee creates a *liability*, not a *data
artefact*. Pass 28 found that a register with an API recruits 47 repositories and a register without one
recruits none. **This plane adds the prior step: an obligation with no artefact at all recruits nothing, however
old it is.** ⇒ **Watch Korea.** If the Korean draft is enacted with mandatory ratings and labelling, it converts
an APAC liability into an APAC *artefact*, and on pass 28's law that is the moment supply appears.

**AI-retail regional datum (secondary).** Deloitte (March 2026) reports APAC will drive about **two-thirds of
the world's new retail sales over the next five years**, with **~29% of firms adopting agentic AI today, expected
to reach 76% within two years**. Bain's NRF APAC 2026 write-up: *the technology is ready, but organizations are
not*. KPMG reports adoption limited by fragmented omnichannel data, and that **Singapore emphasises voluntary,
accountability-based AI governance over prescriptive regulation** — **the third consecutive retail pass in which
regional AI-retail *regulation* returns only Singapore's voluntary posture.**

#### Added 2026-12-07 (pass 30) — the cancellation & auto-renewal plane in APAC: the only region where the duty is still in the future, and the one jurisdiction that regulates the *enrolment screen* instead of the cancellation screen

- ⏰ **Australia: the duty is legislated and not yet live.** The **Competition and Consumer Amendment (Unfair
  Trading Practices) Bill 2026** passed (reported **2026-07-02**) and **commences 2027-07-01**. It adds a
  general ban on unfair trading practices, **specific rules for subscription traps** — including **notification
  requirements for renewals and for the end of introductory or discounted periods** — and drip-pricing
  disclosure. **Penalties up to A$100m.** The general ban applies to conduct on or after 2027-07-01 **even where
  the supply was made earlier**. 🟢 **CONFIRMATION OF THIS KB'S OWN DATUM: an earlier pass recorded
  "subscription provisions commence 2027-07-01" inside the regional price table; re-measured independently this
  pass from three law-firm sources and the Treasury minister's release — it holds.**
- ⇒ **Australia is the only jurisdiction on this plane where a studio can build *before* the duty lands.** A
  client has **~7 months**. Every other region on this plane is already in breach or already compliant. **That
  is the single most sellable timing in this file.**
- 🥇 **Japan regulates the screen the other three regions ignore.** The **特定商取引法 (Act on Specified
  Commercial Transactions), § 12-6**, governs the **最終確認画面 — the final confirmation screen** — for 定期購入
  (subscription purchase), in force since **2022-06-01**. Six mandatory items: **分量 (quantity), 販売価格
  (price), 支払時期・方法 (timing and method of payment), 引渡し時期 (delivery timing), 申込期間 (application
  period, where one exists), 撤回・解除に関する事項 (withdrawal and cancellation terms)** — and for subscriptions,
  the **second-and-subsequent price and the total payable**. Enforcement is real and recent: reporting
  indicates **10 of 11 dispositions since 2024 paired exaggerated advertising with a final-confirmation-screen
  violation**, with **分量 and 販売価格 the most frequently breached**, and **business-suspension orders issued
  in March 2026**. The Consumer Affairs Agency is reported to have published an **interim report on 2026-09-10**
  moving toward regulating unclear presentation of total payment and contract duration. ⚠️ **All of this is
  secondary (Japanese trade press and consultancy blogs); the statute and the CAA's own publications were NOT
  read — see the gap register.**
- ⇒ ***!!! **JAPAN IS THE ONLY JURISDICTION ON THIS PLANE WHOSE PRIMARY DUTY IS A *PRE-PURCHASE DISCLOSURE
  SCREEN*, AND IT IS THEREFORE THE ONLY ONE WHOSE ARTEFACT IS A RENDERED PAGE RATHER THAN A SCHEDULED NOTICE.
  THAT MAKES IT THE ONE REGION ON THIS PLANE WHERE THE DELIVERABLE IS TESTABLE BY SCREENSHOT DIFFING IN CI,
  WITH NO CLOCK, NO SCHEDULER AND NO ANCHOR RESOLVER. IT IS THE CHEAPEST ENTRY POINT ON THE WHOLE PLANE AND
  THE ONE A STUDIO CAN DEMO IN A DAY.*** !!!*** It also aligns with trend 3: **the law is front-loaded onto
  enrolment, and Japan is the proof.**
- **Supply:** `定期購入` → **18 repositories in all of GitHub**, and the top hit by stars is a **27,027★
  personal reading list** matched on a CJK substring. The genuine supply beneath it is **four 0★ repositories**
  — a subscription-delivery service demo (`akidon1012/subnity-demo`), a shopping exercise, a commuter-pass
  ledger, and a **Welcart WordPress plugin for editing auto-delivery intervals**
  (`omoikane-works/auto-delivery-interval-editor-for-welcart`). **None is a compliance artefact; none has a
  licence file worth citing.** ⇒ **The world's most prescriptive subscription-disclosure rule has produced four
  zero-star repositories.**
- **Korea, China, India, Singapore: UNMEASURED on this plane.** No query was run for Korean 전자상거래법
  subscription provisions, China's e-commerce rules on 自动续费, or India's dark-pattern guidelines as applied to
  auto-renewal. ⚠️ **India's dark-pattern guidelines are already named in this file's price-plane table — that
  is the nearest adjacent hook and it was not followed this pass.**

**AI-retail regional datum (secondary).** Deloitte has APAC driving **~two-thirds of new global retail sales**
over the next five years, with agentic AI adoption at **~29% today, expected 76% within two years**, and names
**Alibaba, Lazada and Grab** as agentic-commerce leaders. KPMG Singapore lists fragmented omnichannel data and
**compliance cost** as headwinds and notes Singapore's preference for **voluntary, accountability-based AI
governance over prescriptive rules**. Bain's NRF APAC 2026 read: agentic commerce is exciting, the **agentic
operating model** matters more. ⇒ **Singapore's voluntary-governance stance is exactly why this plane matters
in APAC: the binding rules here are consumer-protection rules, not AI rules.**


#### Added 2026-12-08 (pass 31) — the total-price & mandatory-fee plane in APAC: the only region that has both a horizontal ban and published penalties against named retailers, and the only jurisdiction on earth where this duty leaves a generatable artefact

- 🥇🥇 **India is the most advanced enforcement regime on this plane globally, and it is the only one with
  names and numbers attached.** The CCPA's **Guidelines for Prevention and Regulation of Dark Patterns, 2023**
  were notified **2023-11-30** under **s.18 of the Consumer Protection Act, 2019**, and list **13 prohibited
  patterns** binding on platforms, advertisers and sellers. **Drip pricing is Annexure 1, Clause 2** — fees,
  handling or convenience charges revealed late — and **basket sneaking is Clause 3**. A **June 2025 advisory**
  required e-commerce platforms to **self-audit within three months** and encouraged self-declarations.
- 🥇 **The September 2026 E-Commerce Rules amendment turns it into a reporting duty.** E-commerce entities must
  comply with the 2023 Guidelines, **undertake an annual self-audit, and prominently display a certificate of
  compliance.** The amendment also sets the reference *prior price* beside a discount as **the lowest price of
  the preceding 30 days** — the same rule Germany's PAngV applies, arrived at independently. ⚠️ **Sources
  conflict: one puts the annual self-audit from 2027-01-01, another has the 2025 advisory window closing
  2026-12-31, and they cite different rule numbers (4(9) vs 4(15)). Verify against the Gazette before dating
  any certificate.**
- ⇒ ★★★ **ENFORCEMENT IS REAL, AND IT IS THE ONLY PLACE ON THIS PLANE WHERE THAT IS TRUE.** An **August 2026
  Ministry of Consumer Affairs disclosure to the Rajya Sabha** records the CCPA having **penalised nine digital
  platforms roughly ₹20 lakh in total** for drip pricing, basket sneaking and confirm shaming — **including
  ₹7 lakh on Zepto Marketplace**, with **BookMyShow** and **IndiGo** also named. **Show-cause notices reportedly
  went to eleven companies.** 🔵 **Note the amounts: ₹20 lakh across nine platforms is roughly USD 24,000 total.
  The penalties are not the risk — the displayed certificate and the named-and-shamed disclosure are.**
- 🟢🟢 **AND THIS IS THE ONLY JURISDICTION WHERE THE DUTY PRODUCES A DELIVERABLE.** Everywhere else on this
  plane the obligation is discharged by printing a number and leaves nothing behind — no filing, no portal, no
  counterparty. **India's annual self-audit and displayed compliance certificate is a generatable artefact.**
  ⇒ **That makes India the one place this plane supports a recurring engagement rather than a one-off
  remediation** (`Pattern 128`).
- 🔵 **Australia invented a third transform and it has the longest runway on any live plane in this KB.** The
  **Competition and Consumer Amendment (Unfair Trading Practices) Act 2026** — Royal Assent reported
  **2026-07-06**, **commencing 2027-07-01** — requires a business displaying a base price to disclose
  **mandatory transaction-based charges at the same time as, and close to, that price, legibly, prominently and
  unambiguously.** ⇒ **That is adjacency, not aggregation: there is no requirement to sum them into one
  figure.** Excluded: **optional charges, payment surcharges, and taxes/duties/levies imposed on the supplier**;
  **B2B offers are out of scope.** Background: Treasury supplementary consultation November 2024, exposure
  draft **2026-02-09**, **no specific dynamic-pricing ban** — such conduct falls to the general unfair-trading
  prohibition. Precursor enforcement under ACL s18: **Dendy Cinemas fined A$19,800** for alleged drip pricing
  (mid-2025) and **EconomyBookings** issued two infringement notices totalling **A$39,600** (already recorded
  in this file). ⚠️ **Firms report the passage date inconsistently (1, 2 or 6 July 2026); the Act text was not
  read.** ⇒ 🟢 **Nineteen months of runway — the one jurisdiction where a build can be finished and shipped
  before the duty bites** (`Pattern 130`).
- 🔴 **Australia's payment-surcharge carve-out is the exact inverse of Mexico's rule**, which prohibits the
  surcharge itself. **Two jurisdictions, opposite treatments of the same line item.**
- **Supply:** `Kaustav23/quick-commerce-drip-pricing-tracker` holds **the only typed, clause-cited encoding of
  the 13 patterns in existence** (`CCPA` ×120, `annexure_clause` per pattern, `GST_RATE_ON_SURCHARGES = 0.18`,
  an India-shaped fee taxonomy including `rain_surge_fee` and `small_cart_fee`) — and **has NO LICENCE FILE**.
  `twisha3/NudgeTrace` (created **2026-12-08**, the day of this pass) is the only repo naming **India (44),
  Australia (6) and Brazil (6)** together — **also unlicensed**. **Nothing implements the Australian adjacency
  rule. Nothing implements the Indian certificate. All 0★.** ⚠️ **`CCPA` in this corpus means the Central
  Consumer Protection Authority, not California's privacy act — a homonym that will mislead any keyword count.**
- ⛔ **Not searched, and declared rather than passed over: Japan, South Korea, Singapore, China and Indonesia
  were NOT searched on this plane in any language.** Japan is a specific omission worth fixing first, because
  this KB already carries a Japanese final-confirmation-screen gate at `Pattern 121` from the cancellation
  plane, and the two duties sit on the same checkout screen.

**AI-retail regional datum for this pass (secondary).** Deloitte reports **~29% adopting agentic AI today,
expected to reach 76% within two years**, and names **Alibaba, Lazada and super apps such as Grab** as agentic
commerce leaders. KPMG finds **38% of APAC consumers already use AI to shop** and **59% open to buying through
AI**, with **fragmented omnichannel data and a retail AI talent shortage** as the named barriers and privacy
concern high (**53% very or extremely worried, globally**). Loss prevention and shrinkage are a major adoption
driver. **Singapore emphasises voluntary, accountability-based AI governance over prescriptive regulation**;
**IMDA and Enterprise Singapore** added integrated digital solution categories under the **Advanced Digital
Solutions** initiative for retail SMEs. NRF APAC 2026 was held in Singapore in June.

#### Added 2026-12-09 (pass 32) — the product data-carrier & DPP plane in APAC: the region already has a binding unique-digital-identity mandate in force, and it was built for industrial supervision rather than consumer disclosure

🔴 **CHINA IS THE ONLY JURISDICTION OUTSIDE THE EU WITH A BINDING, IN-FORCE BATTERY IDENTITY MANDATE ON THIS
PLANE.** The **Interim Measures for the Management of Recycling and Comprehensive Utilization of Waste NEV
Power Batteries** are reported **in force since 1 April 2026**, mandating **full lifecycle traceability** and
**the assignment of unique digital identities to each battery**, with reporting contemplating **carbon
footprint, recycled-material percentage and ESG criteria**. ⚠️ **No official Chinese text was located; this is
secondary (`G32-5`).**

⇒ ***!!! **THE STRUCTURAL DIFFERENCE, AND IT IS THE REGION'S WHOLE SALES ARGUMENT: CHINA'S INSTRUMENT IS AN
INDUSTRIAL-SUPERVISION AND RECYCLING-CONTROL SYSTEM, NOT A CONSUMER DISCLOSURE. THE EU'S IS A MARKET-ACCESS
GATE WITH A PUBLIC TIER. SO THE TWO REGIMES COLLECT MUCH THE SAME DATA AND POINT IT AT DIFFERENT AUDIENCES —
which means a manufacturer selling in both does NOT need two data programmes, it needs ONE DATA MODEL WITH TWO
PROJECTIONS. That is a cheaper deliverable than either regulator's own framing implies, and no vendor on this
plane is selling it.*** !!!

🔵 **The rest of the region, with its disagreements stated rather than smoothed over.**

| Country | Status | Confidence |
|---|---|---|
| **China** | Binding NEV battery traceability + unique digital identity since **1 Apr 2026**; a state-administered general product-passport system reported **in development via CAICT and national platforms, target 2027**; **GB/T 24067-2024** sets product carbon-footprint quantification principles, with labelling certification pilots launched | 🔴 secondary only |
| **Japan** | **NO mandate.** But **DENSO launched a battery-passport service in August 2026** aimed at EU Battery Regulation requirements, and **Japan–EU talks on interoperability between the Ouranos Ecosystem and Catena-X began April 2026** | ⚠️ secondary |
| **South Korea** | 🔴 **SOURCES FLATLY CONTRADICT EACH OTHER.** One reports no confirmed DPP regulation and traceability "under development with no published timeline"; another describes a requirement that all EV batteries carry a unique identifier, be registered in a national tracking system and undergo government safety certification. **The second could not be confirmed from any official source** | ⛔ **unresolved — do not quote either** |
| **India** | **BIS** reported to be implementing a **mandatory 21-digit QR traceability code** for domestic and imported batteries; battery traceability also tied to Battery Waste Management Rules, with a CPCB proposal starting with **fleet 2-wheeler and 3-wheeler batteries from 2026** | ⚠️ proposals/expectations, not final rules |
| **Singapore, Indonesia, Taiwan, Australia** | ⛔ **NOT SEARCHED on this plane** | — |

🥇 **THE MOST SELLABLE APAC FACT, AND IT IS AN INTEROPERABILITY STORY RATHER THAN A COMPLIANCE ONE.** Japan has
**no mandate** and yet a tier-one supplier (DENSO) **shipped a battery-passport service in August 2026** and
the government entered **interoperability talks with Catena-X in April 2026**. ⇒ **In Japan the buyer is not
buying compliance — it is buying ACCESS TO THE EUROPEAN DATA SPACE, because its customers' passports will not
validate without supplier data. That is a commercial sale with no regulator in the room, it has no deadline to
slip, and it is the cleanest example on this plane of the duty travelling down a supply chain instead of out
from a statute.** 🟢 **It also means the Ouranos ↔ Catena-X mapping is a concrete, nameable engagement, and the
EU-side artefacts for it ([industry-core-hub](https://github.com/eclipse-tractusx/industry-core-hub),
Apache-2.0) are permissive and alive.**

⚠️ **Correcting a China-facing claim that is circulating in export-advisory content:** one trade-compliance
source states that from **19 July 2026** ESPR *"will enforce mandatory digital product passports and lifecycle
carbon footprint reporting for apparel, footwear and leather goods."* **That is inconsistent with the adoption
status — no ESPR product-group delegated act had been adopted as of mid-September 2026 — and with ESPR Art 4(4).
19 July 2026 is the REGISTRY deadline (ESPR Art 13(1)), not a textile obligation. Chinese exporters are being
told to prepare for the wrong date (`G32-2`).**

#### Added 2026-12-10 (pass 33) — the front-of-pack warning-label plane in APAC: the region with the only published effectiveness evidence on earth, the only advertising ban tied to a grade, and the largest commons of any jurisdiction whose rule is NOT YET IN FORCE

**Singapore is the only jurisdiction on this plane with published before-and-after outcome evidence.** Its
**Nutri-Grade** scheme grades beverages **A to D**; products graded **C or D must display the mark on the front
of the pack and in online listings**, and **grade D products may not be advertised at all** — the only
advertising prohibition on this plane that is triggered by a computed grade rather than by a product category.
A 2026 study reports **household sugar purchases down 18%** and **average sugar content of packaged foods down
21%**; ⚠️ **the causal attribution is not established by the sources seen.** The planned extension to **sauces,
seasonings, instant noodles and cooking oil** was first set for mid-2027 and the Ministry of Health's page now
gives **2028** (page updated **2026-10-03**).

**India is the largest open-source cluster on this plane and its rule is not in force.** FSSAI's proposal would
put a **red hexagon** on products high in fat, sugar or salt. The **Supreme Court reserved its order on
2026-09-28** after questioning FSSAI's phased timeline; a 23 September affidavit is reported to propose a
single-phase rollout, other sources describe a 365-day voluntary period, and the separate March 2026 labelling
amendment comes into force **2027-07-01**. ⚠️ **Sources disagree on the dates and on whether the Court has since
ruled.** 🥇 **Measured against that: `"FSSAI" label` returns 48 repositories — more than every mandatory
front-of-pack regime on earth combined.** They are hackathon-grade (top star count **2**), almost entirely
unlicensed, and they are the clearest evidence in this KB that **the commons tracks public salience rather than
binding force** (`intel/trends.md` §3).

**Australia and New Zealand run the voluntary Health Star Rating**, and it is the only scheme on earth whose
arithmetic is available under a **public-domain dedication**: [muhashi/health-star-rating](https://github.com/muhashi/health-star-rating)
(**CC0 1.0**, 5★, 2026-09-03) computes the ANZ rating, and
[muhashi/health-star-rating-web](https://github.com/muhashi/health-star-rating-web) (**CC0 1.0**) explains each
input's contribution. 🥇 **A client can adopt these with no licence conversation whatsoever — nothing else on
this plane is that clean.** Retail price and allergen data for the Australian grocery duopoly is scrapeable via
[2scraper/woolworths-scraper](https://github.com/2scraper/woolworths-scraper) (**MIT**, 9★, 2026-11-27), which
exports **health star ratings and allergens** alongside unit prices.

🔵 **Regional context for the commercial case, from consultancy sources: APAC is projected to drive about
two-thirds of the world's new retail sales over the next five years, with ~29% of firms adopting agentic AI now
and a projected 76% within two years** (Deloitte, March 2026) — the fastest-moving region on agentic commerce,
against the thinnest regulatory tooling for the labelling duty it is adding. ⚠️ **Japan returned nothing usable
on this plane** (`G33-19`), and no Chinese or Korean front-of-pack instrument was located.

##### Opportunities — the graded-scheme and pre-commencement plane · APAC

| Opportunity | Why it is open | What to use |
|---|---|---|
| **Nutri-Grade decisioning incl. the advertising gate** | The **grade D advertising prohibition** means the computation feeds a **media-buying** decision, not just artwork. **No open-source tool found connects a grade to an advertising eligibility flag** | `P137` with Singapore as a **Family C** jurisdiction; join the grade to the retail-media eligibility surface this KB already covers from pass 3 |
| **FSSAI readiness before commencement** | 48 repositories, zero adoptable, and a rule whose shape is known even though its date is not | [VismayHS/FSSAI_Label_Compliance_Agent](https://github.com/VismayHS/FSSAI_Label_Compliance_Agent) is the best-structured agent found — **it cites the exact clause behind each finding**, the one property a regulator asks for. **Unlicensed: read for prior art (`P139`), build fresh** |
| **Health Star Rating as the zero-friction entry product** | **CC0 1.0** — the only scheme arithmetic on earth with no licence question at all | `muhashi/health-star-rating` directly; pair with `2scraper/woolworths-scraper` (**MIT**) for a competitive-shelf baseline |
| **Label OCR as the shared input stage** | Every APAC scheme needs per-100 g nutrition off a pack image, and most catalogues do not have it | [Medinz01/nutrition-label-ocr](https://github.com/Medinz01/nutrition-label-ocr) (PaddleOCR, unlicensed, `master` branch) is the only dedicated implementation found — prior art for the input stage of `P137` |
| **The one artefact aimed at the obligated party** | Every other tool here faces the shopper; the duty falls on the manufacturer | [KYaswanthReddy/AhaarSetu](https://github.com/KYaswanthReddy/AhaarSetu) (**MIT**, offline, vernacular voice) — the reference for what a small supplier can actually return (`P141`) |

⛔ **UNMEASURED in this region: no MOH, HPB or FSSAI page was read** (hosts unreachable); **Singapore's
Nutri-Grade threshold values were not retrieved at all** — only the grade structure and the advertising ban
(`G33-20`); **India's hexagon thresholds were not retrieved**; **the 18% / 21% Singapore outcome figures are
second-hand and their causal claim is not established**; **Japan, China and Korea are unmeasured, not absent**;
and **no APAC procurement notice or tender was found for this plane.**

#### Added 2026-12-10 (pass 34) — the fiscal-interchange plane in APAC: the only region where a mandate explicitly covers B2C, which is the one scope that actually means RETAIL — and it is also the region's least certain fact

🥇 **The regional insight that matters, and it turns on a single word in the scope.** Most e-invoicing mandates
worldwide are **B2B** and therefore touch a retailer only as a *buyer*. **Malaysia's LHDN regime covers B2B,
B2C *and* B2G** — the only mandate on this plane whose scope reaches the consumer sale itself. 📌 **For a
retail studio, Malaysia is consequently the highest-value APAC jurisdiction on this plane, ahead of larger
markets, because it is the one where the duty attaches to the till rather than to procurement.**

🔴 **And it is the fact this pass is least able to stand behind. Three sources give three thresholds**
(`G34-2`): Phase 4 covering turnover up to **RM 5 m from 2026-01-01** with the smallest businesses from
**2026-07-01**; an exemption for businesses under **RM 3 m from 2026-09-01**; and a third reporting the
threshold **raised to RM 1 m in late 2025**, effectively exempting micro and small enterprises. The
**2027-12-31** date marks the end of the Phase 4 interim relaxation. ⚠️ **NOT CITABLE TO A CLIENT. The
most retail-relevant regime in the region is the one whose numbers disagree across every source consulted.**

**The rest of the region, graded.** **India** — mandatory B2B above **₹5 crore** turnover since **2023-08-01**,
registered through an Invoice Registration Portal, with a 30-day reporting limit for **₹10 crore+** since
**2025-04-01**; **no 2026/2027 change was found** (`G34-11`, an absence of evidence). **Singapore** —
**InvoiceNow** phasing: new voluntary registrants from **2025-11-01**, all new voluntary registrants from
**2026-04-01**, new compulsory registrants and existing registrants up to **S$200,000** from **2028-04-01**,
full GST-registered coverage expected by **2031**. **Japan** — **no general B2B mandate**; **JP PINT** is the
national Peppol-based standard. **Australia** — **no general B2B mandate**; Peppol is the national framework,
with non-corporate Commonwealth entities targeted to send and auto-process Peppol e-invoices by **December
2026**. 🔵 **So two of APAC's largest economies regulate this plane less than Poland does, while running Peppol
voluntarily — which makes APAC the region where the EMEA toolchain transfers most cheaply and the compliance
urgency is lowest.**

**Adoption and players.** Deloitte expects APAC to drive about **two-thirds of new global retail sales** over
five years, with agentic AI adoption at **~29 % today rising to a projected 76 % within two years** — while
**two-thirds of surveyed retail leaders do not expect customers to let agents purchase on their behalf before
2028.** KPMG reports **59 % of APAC consumers open to purchasing with AI**, against **53 % of consumers
globally very or extremely concerned about privacy**. Bain's NRF APAC 2026 summary: *the technology is ready,
but organizations are not.* Named players: Alibaba, Lazada, Grab, FairPrice Group, Fainders.AI (Korea,
cashier-less); **IMDA with Enterprise Singapore** funds retail-SME AI adoption through Advanced Digital
Solutions. On AI regulation, **Singapore is the only APAC model the searches surfaced** — voluntary,
accountability-based governance rather than prescriptive rules; **China, Japan, Korea and Australia returned no
retail-specific AI regulatory analysis** (`G34-6` for the wider gap).

##### Opportunities — the B2C-scope plane · APAC

| Opportunity | Why it is open | What to use |
|---|---|---|
| **Malaysia B2C till-level e-invoicing for retail chains** | 🥇 **The only mandate on this plane whose scope includes B2C**, so it reaches POS rather than procurement. Phase 4 interim relaxation ends **2027-12-31** | Permissive EN 16931/UBL core — [phax/ph-ubl](https://github.com/phax/ph-ubl) Apache-2.0 — behind the POS; **verify the threshold with LHDN first (`G34-2`)** |
| **India GST e-invoice inside an open ERP** | [frappe/erpnext](https://github.com/frappe/erpnext) already carries GST e-invoicing and IRP registration **in-tree** — the only platform on this plane with a first-party APAC fiscal localisation | ERPNext, accepting **GPL-3.0** (read from `license.txt`, 35,149 B). **Say the licence out loud: it is the platform AND the fiscal layer** |
| **Peppol-voluntary efficiency work in Japan and Australia** | No mandate, so no deadline — but **JP PINT and Australian Peppol are real substrates**, and the EMEA toolchain transfers unchanged | [ZUGFeRD/mustangproject](https://github.com/ZUGFeRD/mustangproject) Apache-2.0 and `ph-ubl`; sell on cost per invoice, as in North America |
| **Singapore InvoiceNow onboarding ahead of 2028-04-01** | Long runway and IMDA/Enterprise Singapore **funding** for retail SMEs — a rare case of subsidised demand | Permissive Peppol stack; pair with the IMDA Advanced Digital Solutions route |
| **Agentic-commerce readiness where consumer appetite leads the region** | 59 % of APAC consumers open to AI purchasing, 29 %→76 % projected agentic adoption, **but leaders expect no agent-initiated buying before 2028** — a build-now, launch-later window | `Pattern 146` (ACP Apache-2.0 + Forter MIT), chained to `Pattern 144` wherever a fiscal duty applies |

⛔ **UNMEASURED in this region: no LHDN, IRAS, ATO, Indian or Japanese government host was read** (`G34-1`);
**Malaysia's thresholds are mutually contradictory across three sources** (`G34-2`); **no 2026/2027 Indian
threshold change was found, which is not the same as none existing** (`G34-11`); **China and Korea were not
searched for a fiscal-interchange instrument at all**; and **no APAC procurement notice, tender or price was
found for this plane.**
#### Pass 35 (2026-12-11) — the restricted-substance retail gate

**Singapore is the region's only hard, well-documented regime.** The **Guns, Explosives and Weapons Control Act
2021** (GEWCA) regulates **15 listed explosive precursor substances**; possessing, storing or handling them
without a licence is an offence. Licensed activities cover manufacture, supply, possession/use, disposal, trade
and class-licensed transport, with tenure **up to 3 years**. Licensees must keep transaction records in which
each entry identifies the **licence number, the quantity, the counterparty and the purpose** of the transaction
(SPF licensing conditions; Arms and Explosives (Explosive Precursors) Rules 2007).

**Australia's regime is voluntary and deliberately partial (`G35-3`).** The **National Code of Practice for
Chemicals of Security Concern** (2013) aims to deter diversion and to train staff to recognise and report
warning signs; a seller **may refuse** a suspicious sale, and reports go to the **National Security Hotline
(1800 123 400)**. It covers **11 of the 96** chemicals of security concern; **Security Sensitive Ammonium
Nitrate is regulated separately by states and territories.**

🔴 **India is entirely unmeasured and that is a stated gap, not coverage (`G35-2`).** It was searched explicitly
in the same query as Singapore and returned **zero relevant results**; the Explosives Act 1884 / Explosives
Rules 2008 and the narcotics-precursor regime were not reached. **Any claim about India on this plane would be
invented.**

**Opportunity.** ⚠️ **Honest assessment: APAC is the weakest region on this plane, and the reason is that the
duty is mostly voluntary or licence-administrative rather than transactional.** Singapore's obligation is a
**record-keeping** duty on a licensee — real, but small, and discharged by a spreadsheet for most holders.
Australia's is a **code of practice**, so there is no penalty to price against and no deadline to miss.

🥇 **Where the region is genuinely attractive is scale on the adjacent duty, not this one.** Deloitte puts APAC
at **~two-thirds of new global retail sales** over five years with agentic-AI adoption moving **29 % → 76 %
within two years** — so the sellable framing here is the **gate as a component of a larger agentic-commerce
build**, not a standalone compliance engagement. Singapore's **accountability-based, voluntary** AI governance
posture (KPMG) is consistent with that: a client buys a capability, not a compliance certificate.

📌 **Do not lead with regulation in APAC on this plane.** Lead with the till and the catalogue, and attach the
restricted-substance gate as one policy bundle among several (`Pattern 147`).

#### Pass 36 (2026-12-11) — the product-identification plane: the most fragmented region, and the one place GS1's own numbers hand you the pitch

🥇 **The best number of this pass comes from GS1's own FY25/26 General Assembly report, and it is a gap
measurement rather than an adoption claim: 26 of the top 30 global retailers are engaged or implementing 2D in
at least one country — and NO global retailer yet scans all three GS1 2D barcode types.**

📌 **Read those two clauses together, because the engagement lives between them.** "Engaged in at least one
country" and "capable across all symbologies" are different measurements, and the distance separating them is a
**per-country, per-symbology capability matrix** that nobody has published. ⇒ **That matrix is the deliverable
in APAC** — it is exactly the artefact a regional retailer needs before committing to a rollout sequence, and
it is constructible from the client's own estate plus `gs1/gs1-syntax-engine` (Apache-2.0).

**Country state, all secondary and uneven:**
- **No national retail barcode mandate was found in China, India or Japan.** Adoption here is
  **industry-driven**, so sell to the brand owner or retailer and never against a regulator.
- **China:** Lawson is named as a 2D implementer. A market report cites a 2027 full-chain traceability goal and
  January-2026 GMP appendices enforcing electronic batch records for API shipments — ⚠️ **pharma-specific,
  from a market-research source, and not confirmed against regulator text.**
- **India:** GS1 India endorsed 2D as part of its sunrise strategy in **April 2025**; Mother Dairy is named as
  an implementer. Barcoding is a **commercial** requirement rather than a general legal one, with export
  pharmaceutical packaging separately mandated. ⚠️ A claimed "top-300-brand QR rule" has **no primary source**
  and should not be quoted.
- **Japan:** GS1 Japan planned a product-information platform for **March 2026** promoting 2D adoption for
  traceability and sustainability. Pharma adoption is described as voluntary.
- **Context:** e-commerce is reported at **24% of retail** across the region (China 28%, Japan 8%, India 1%),
  above the world average — ⚠️ these figures are from a market-research PDF, not official statistics.

⚠️ **The regional gap to be honest about:** APAC on this plane rests on **GS1's own programme reporting plus
market-research summaries**. There is no instrument to sell compliance against, which means **every APAC
engagement here is a commercial-efficiency case, not a regulatory one** — a weaker but more honest pitch, and
one that should be priced as discretionary spend.

#### Added 2026-12-12 (pass 37) — the consumer-review integrity plane in APAC: the only region that puts the duty on the PLATFORM's monitoring systems, and the only one whose flagship standard stayed voluntary

**China — in force 2025-10-15, and the duty is architectural.** The revised **Anti-Unfair Competition Law**
reaches fake reviews twice: **Art. 9** now lists them as a form of **false commercial promotion**, and
**Art. 13(4)** bars operators from **abusing platform rules to commit, or instruct others to commit, fraudulent
transactions, fake reviews or malicious returns**. 🥇 **And the operative part for a studio: platforms are
expected to deploy MONITORING SYSTEMS to prevent brushing orders and fake reviews.** ⇒ **This is the only
region whose text implies a running system rather than an abstention — the same engineering shape as the UK's
"reasonable steps", arrived at from the opposite direction.** The law also reaches **conduct abroad** that
disrupts China's market order. Upper fine limits for online unfair competition were raised and the **minimum**
fine for false advertising removed; precedent exists under SAMR's **Interim Provisions Art. 16** (in force
September 2024, **RMB 200,000** fine). ⚠️ **A claim that fake-review conduct now carries CRIMINAL liability
appears only in a distributor blog while law-firm analyses describe administrative and civil consequences —
NOT CITABLE.**

**India — a notified amendment and a standard that is still voluntary.** The **Consumer Protection
(E-Commerce) (Amendment) Rules, 2026 were notified on 2026-09-09**; whether they address reviews specifically
is **not established here**. BIS published **E-Commerce — Principles and Guidelines for Self-Governance** in
2026 (voluntary), and the review standard **`IS 19000:2022` remains VOLUNTARY** — a draft order to make it
mandatory went to consultation in 2024 and a July 2025 government statement still described it as voluntary.
🔴 **The widely repeated claim that Indian platforms must run AI detection from 2026-10-02 is UNSUPPORTED by
the official documents and is explicitly NOT CITABLE (`G37-3`).** ⇒ 🥇 **India is therefore the region where
the duty is a STANDARD rather than a statute, which inverts the sales motion: sell conformance-to-IS-19000 as
a trust differentiator to the platform, not compliance to a regulator.**

**Australia.** Fake and misleading testimonials fall under the general **Australian Consumer Law**
misleading-and-deceptive-conduct provisions; the ACCC has previously acted on customer-review conduct. **No
review-specific instrument located.**

**Japan and Korea — NOT ESTABLISHED (`G37-9`).** One older source names **Korea's Fair Trade Commission** on
review manipulation, and a study puts fake-review influence on **Japanese** e-commerce at **$6.4 bn** — **both
single-source; neither is citable.** **An informed blank, not coverage.**

**Opportunity.** 🥇 **China is the only place on this plane where the buyer must demonstrate a MONITORING
SYSTEM, which is a platform-engineering engagement rather than a compliance one** — and the extraterritorial
reach means a non-Chinese retailer selling in is also in scope. **India: sell IS 19000 conformance.** 🔴 **Local
supply is as thin as everywhere else: the only APAC-language artefact on the plane is
[dzakiyullah/jogjakita-fake-review-lda-svm](https://github.com/dzakiyullah/jogjakita-fake-review-lda-svm)
(Indonesian, 1★, badge `NOASSERTION`, created 2026-12-01), and the most-starred FABRICATE repo in the world is
a Chinese fake-review generator with no licence
([1YCxZ/Fake-review-generation](https://github.com/1YCxZ/Fake-review-generation), 83★).**


#### Added 2026-12-12 (pass 38) — the net-quantity & unit-price plane in APAC: the only MANDATORY unit-pricing law on earth, and the only region where the no-format duty is hard law

🥇🥇🥇 **AUSTRALIA HAS THE STRONGEST UNIT-PRICE LAW IN THE WORLD AND IT IS MANDATORY.** The **Retail Grocery
Industry (Unit Pricing) Code of Conduct** is a **mandatory industry code** under the **Competition and
Consumer Act 2010**, binding on larger grocery retailers **both bricks-and-mortar and online**, enforced by
the **ACCC**.

⇒ 📌 **This is the one region on this plane where the no-format duty carries real enforcement, so it is the
one region to pitch unit pricing FIRST.** Everywhere else the duty is either absent federally (NA),
optional in its spec arm (EMEA) or unverified (LATAM).

**And the reform explicitly names this plane's adversary:** in **October 2024** the Australian Government
committed to **consult on options to strengthen the Unit Pricing Code, including to tackle
shrinkflation**. The **ACCC has filed a submission to Treasury's consultation**.

⚠️ **NOT CITABLE AS SETTLED: the consultation outcome and any commencement date were not confirmed this
pass (`G38-4`).** Sell the **existing** Code — binding today — and treat the strengthening as a reason to
move now, **not** as law.

⚠️ **DO NOT CONFLATE TWO DIFFERENT CODES.** The **Food and Grocery Code** (amended regulations effective
**2026-07-01**, making excessive pricing by very large retailers unlawful, with a statutory review to
commence before **2027-04-01**) is a **separate instrument** from the Unit Pricing Code. A pitch that merges
them will be corrected by the client's legal team.

**Regional AI context:** Deloitte places APAC at the front of **agentic commerce**; KPMG reports APAC
retailers deploying AI for loss prevention; **Singapore** favours voluntary, accountability-based AI
governance over prescriptive rules. Australian adoption barriers are reported as **privacy, regulation,
skills and data quality rather than the technology**.

⇒ 📌 **The APAC engagement writes itself: a mandatory duty, a named regulator, an explicitly targeted
adversary (shrinkflation), zero open-source implementations, and buyers whose stated blocker is data
quality — which is exactly what a unit-price engine fixes.** This is the strongest commercial position on
the plane in any region.

#### Added 2026-12-13 (pass 39) — tax determination in APAC: the region where the decision is a CLASSIFICATION problem, and the region that supplies this plane's labour

🥇 **India is the clearest determination regime on earth and its decision is not arithmetic — it is
classification.**

| Element | State |
|---|---|
| What decides the rate | 🔴 **HSN classification, not the marketing label** |
| Rate rationalisation | Most revised rates effective **2025-09-22**, after the **56th GST Council** meeting |
| What place of supply decides | **IGST** vs **CGST + SGST** |
| Place of supply for goods | generally the **delivery state**, *not* the buyer's registered office; where a separate shipping address is on the invoice, **the shipping state controls** |
| Invoice requirement | place of supply must appear on interstate invoices |
| HSN digits on invoices | reported **6 digits** above ₹5 crore turnover, **4** for smaller B2B ⚠️ unverified |
| E-invoicing scope | widening **2027-01-01** ⚠️ sources conflict (`G39-5`) |

⚠️ **`G39-5` is live and material:** the threshold ladder is reported both as a **₹5 crore** line and as
**₹100 crore → ₹50 → ₹20 → ₹10**, and one source applies the 2027 change to reverse-charge transactions
only. **Not citable without the CBIC notification.**

🥇🥇 **THE FINDING THAT SHOULD CHANGE HOW A STUDIO STAFFS THIS PLANE: APAC supplies its labour.** Of the
**18** repositories on earth matching the statutory phrase `"place of supply"`, **roughly half are India
GST** — `sushant-ipte/gst-kit` (MIT), `SaravananRamaiah/frappe_precision_checklist` (MIT, ERPNext),
`hemalatha-0307/InvoiceFlow-GST`, `Someone-anon-coder/india-gst` (MIT), `sajwan05/hisaab`,
`anjan-talukdar/laravel-gst-invoice` (MIT), `dasarimihir583-creator/GST_Tools` and more — **nearly all
0–1★ and pushed during 2026.** The EU-facing rows on the same token are the *old* ones
(`wbond/vat-moss.js` last pushed **2022-12-06**).

⇒ 📌 **"Place of supply" is, on GitHub, an INDIAN term of art.** An engagement staffed from APAC will find
engineers who know the concept cold; one staffed from EMEA will find engineers who know the *directive*.
**Neither is interchangeable, and the India tier's star counts mean these are individuals' repos, not
foundations — hire the knowledge, do not import the code.**

🔴 **And the gap that follows: no open engine performs HSN/product classification**, which is the step that
actually decides the Indian rate. The India repos implement GSTIN checksums, state codes and the
CGST/SGST-vs-IGST split — **the arithmetic AFTER classification.** ⇒ 🥇 **On `R39-1`'s terms the Indian
decision space is a CLASSIFICATION TREE, whose cardinality is the HSN schedule — large, and correspondingly
empty of open code. The sellable deliverable in APAC is a classification assistant with an audit trail, not
a calculator.**

📌 **Regional AI context:** Deloitte puts APAC at roughly **two-thirds of new global retail sales over five
years**, with agentic AI adoption at **~29% today rising to 76% within two years**; NRF APAC 2026 in
Singapore was dominated by agentic commerce, with Bain's counter-note that *the technology is ready, the
organisations are not*. On governance, **Singapore favours voluntary, accountability-based AI governance
over prescriptive rules**, and IMDA with Enterprise Singapore has launched digital and AI categories for
retail SMEs. ⚠️ **No country-by-country APAC AI-regulation breakdown was located — an informed gap.**

#### Denied-party & export-control screening plane — added 2026-12-13 (pass 40)

🥇 **APAC supplies this plane's LABOUR, exactly as it did on pass 39's tax plane — second consecutive
confirmation.** The only APAC-keyed on-plane repository above this KB's ≥10★ floor is
[ttttccxxui/DataInftra-CrossBoardTrustedDataPace-SanctionScreening](https://github.com/ttttccxxui/DataInftra-CrossBoardTrustedDataPace-SanctionScreening)
(**19★, MIT** — read in bytes, `eaf9b7a559ea` @ 859): Chinese-language cross-border trusted-data-space
infrastructure with import/export sanctions tooling.

**The regimes are ALIGNMENT-PLUS-DOMESTIC, which changes the list set rather than the algorithm:**

| Jurisdiction | Regime | Practical effect on the list set |
|---|---|---|
| **Singapore** | MAS enforces measures aligned with **UNSC objectives**, plus domestic terrorism-financing designations under the **Terrorism (Suppression of Financing) Act (TSOFA)** | UN consolidated + a domestic list |
| **India** | **MHA/UAPA** designated individuals and banned organisations, plus a **Ministry of Defence** blacklist of firms barred from defence business | Two national lists, neither in the UN/OFAC/EU trio |
| Export-control exposure | The EU's 21st package added dual-use list entities with suppliers in **China, India, Kazakhstan, Kyrgyzstan, Türkiye** | An APAC supplier can be an EMEA client's screening hit |

⇒ 📌 **The APAC deliverable is LIST-SET CONFIGURATION, not a new engine.** `opensanctions` consolidates the
UN/OFAC/EU/UK core; the national lists above are the part a regional engagement must add, and
[opensanctions/datapatch](https://github.com/opensanctions/datapatch) (19★ MIT) is the published mechanism
for exactly that kind of per-source override.

🔴 **`G40-1` bites hardest here: no APAC primary regulator was read either.** The Singapore and India
positions above come from **screening-vendor documentation**, which has an obvious interest in long list
catalogues. **Verify against MAS, MHA and MoD publications before quoting a list set to a client.**

📌 **Adoption context — the fastest-moving region and the most cautious leadership, simultaneously:**
Deloitte reports **~29% of APAC retailers adopting agentic AI today, expected to reach 76% within two
years**, and the region driving roughly **two thirds of the world's new retail sales** over five years —
against **two-thirds of retail leaders not expecting customers to let agents purchase on their behalf
before 2028**. 🥇 **On this plane that gap is the sale: an agent that pays a counterparty is an agent that
must screen one** (see [Mattbusel/hermes-counterparty](https://github.com/Mattbusel/hermes-counterparty),
MIT, which frames the duty exactly that way).

#### Added 2026-12-13 (pass 41) — restricted substances: four inventories give four different answers for the same CAS number

**The mandate, dated, and this region moved most recently of the four.** **China** issued mandatory national
standard **GB 26396-2026** for cleaning products on **2026-04-30**, enforceable **2027-05-01**, replacing the
previously **voluntary** GB/T 26396-2011 — scope is soap/surfactant products in liquid, powder, bar, tablet
and paste form, with existing stock sellable to end of shelf life. **GB 30000.7** is under revision to align
with **UN GHS Revision 11**, and new-substance registration has moved under the **Ecological and
Environmental Code** rather than MEE Order No. 12. **Japan** designated **117 PFHxS-related substances** as
Class I Specified Chemical Substances by ministerial ordinance of **2026-04-17**, with manufacture, import
and use banned from **2026-06-17**; chlorpyrifos, MCCP and long-chain PFCA were also designated under
**CSCL**, and **G Biz ID** became required for electronic Small Amount / Low Tonnage applications from the
fourth FY2026 batch. **Korea**'s **K-REACH** has required only a **notification** (not a full registration)
for new chemicals in the **0.1–1 tonne** band since **2025-01-01**, and its Enforcement Decree was amended
to improve joint-registration dispute resolution.

🥇🥇 **The opportunity, and it is the sharpest statement of this plane's economics anywhere in the world:
`IECSC` (China), `CSCL` (Japan) and `K-REACH` (Korea) are SEPARATE INVENTORIES. A substance cleared in one
is NOT cleared in another.** The compliance question is therefore *per-jurisdiction inventory membership for
this exact CAS number* — **a pure join against three corpora that no single vendor consolidates and no open
project touches.** This is `R41-1` in its purest observable form: **an exact key, three disagreeing
authorities, zero open supply, and an answer that cannot be inferred — only looked up.**

🥇 **Second opportunity: a mandatory standard replacing a voluntary one is a dated reformulation event.**
GB 26396-2026's **2027-05-01** enforcement date, with stock relief, is a 17-month runway in which every
cleaning-product SKU sold into China must be re-assessed. **That is a scoped, dated, countable engagement**
— and the GHS Rev 11 alignment means the hazard **classification** changes too, not just the limits.

⚠️ **Supply, measured:** no APAC-specific open tier was located at any star level. The one on-plane artefact
in the region's languages is [`duding-engicool/skill-eu-reach-expert`](https://github.com/duding-engicool/skill-eu-reach-expert)
(**1★, NO licence**), a Chinese-language REACH skill which **self-describes as deliberately not accessing EU
sources** — i.e. a secondary-source oracle by design. 🔴 **An informed gap, not coverage: searches returned
the regulations but no repositories implementing them.**

⚠️ **Citability: the China and Japan dates come from regulatory-consultancy newsletters (CIRS, ChemLinked,
Eurofins, enviliance), not from SAMR/MEE/METI primary texts, which do not resolve from this session
(`G41-1`).** The GB standard numbers and the 117-substance count are consistent across three independent
secondary sources, which is the strongest corroboration available here.

#### Added 2026-12-13 (pass 42) — tariff classification: the largest single on-plane repository is here, and it is copyleft

**Measured supply — the biggest individual artefact on the plane outside the state tier:**

| Repo | ★ | Licence | What it is |
|---|---|---|---|
| `github.com/julxxy/chinaport-data-signature` | **161** | 🔴 **GPL-3.0** | China E-Port `CEBXxxMessage` + **Customs 179** data signing. Real, maintained (2026-09-12) |
| `github.com/chnjames/tradehot-skill` | **24** | 🔴 NONE | Chinese cross-border trade intelligence, nine report types incl. HS code and tariff lookup |
| `github.com/dcd887/hs-code-mcp-server` | 2 | **MIT** | Classification + duty MCP over the **2026** Chinese schedule (claims 8,972 lines, 1,228 headings) |
| `github.com/Soe-Moe/thai-customs-tariff-json` | 3 | 🔴 NONE | Thai Customs tariff → bilingual JSON with duty rates and FTA treatment |
| `github.com/geongeorge/GST-HSN-Codes-Fetch` | 6 | **MIT** | Scrapes India **GST HSN** codes from the official site |

🔴 **The region's largest artefact is GPL-3.0** — usable as a deployed service and as the reference for the
signature format, **not as a Globant base layer.** That is the regional constraint in one line.

**The clock (secondary sources; no primary regulator was reachable — `G42-2`).**

- 🥇 **China GACC issued revised guidance on classifying goods that incorporate ARTIFICIAL INTELLIGENCE
  components, requiring reclassification of affected product lines.** This is the only instance this KB has
  measured where **AI in the product changes the product's own customs classification** — a direct, dated
  intersection of AI and classification duty, and it lands on exactly the electronics catalogues APAC
  retail exports.
- GACC **strengthened its advance-ruling programme**, giving binding pre-arrival classification and
  valuation decisions; a third party reports **3-year validity**. Guangdong is **piloting advance tax
  rulings** for large enterprises.
- **Digit depth is deepest here:** GACC uses **10 digits, extensible to 13** under sectoral control or
  inspection requirements — against 10 in the US and 8 in India. **`R42-8` predicts, correctly, that no
  open tier reaches any of these depths.**
- 🔴 **India: searched and NOT FOUND.** No 2026 CBIC change to classification or advance rulings was
  located. **An informed gap, not coverage** (`G42-6`).

**Adoption context (secondary):** Deloitte expects APAC to drive about **two-thirds of new global retail
sales** over five years and names **Alibaba, Lazada and Grab** as agentic-commerce leaders; KPMG reports
loss prevention as a growing AI use case, notably in Singapore, and notes **Singapore favours voluntary,
accountability-based AI governance** over prescriptive rules. Bain's read of NRF APAC 2026: the technology
is ready, the organisations are not.

**Opportunity:** the **AI-component reclassification** wave is a dated, specific, well-scoped engagement —
re-classify an electronics catalogue against the revised GACC guidance and produce the evidence record.
Pair `dcd887/guandun-agent`'s evidence-chain discipline (**MIT**) with a per-jurisdiction suffix table
(**Pattern 191**).

#### Added 2026-12-13 (pass 43) — deforestation-free due diligence: the world's most exposed exporters have NO open legality tier at all, and both searches that would have found one returned exactly zero

🔴🔴 **The hardest informed gap this pass recorded, and it is APAC's.** Indonesia and Malaysia supply the
overwhelming majority of the world's palm oil, and Indonesia runs **SVLK**, its own mandatory timber
legality assurance system — the closest thing in the world to a state-run deforestation-legality verdict.
Measured this pass:

| query | total |
|---|---|
| `palm oil traceability deforestation` | 🔴 **0** |
| `SVLK legalitas kayu Indonesia` (searched **in Bahasa**, per pass 42 errand 2) | 🔴 **0** |

**Two zeros, in two languages, on the commodity and the country with the most at stake.** This is not thin
coverage — it is an empty plane, and it is written down here so that silence is not mistaken for absence
of interest.

**Country benchmarking consequence:** **China, India and Vietnam are classified LOW RISK** under
Implementing Reg (EU) 2025/1093 — **1%** checks and simplified due diligence. ⚠️ Indonesia and Malaysia
are **not** in the low-risk annex reported by the secondary sources available here, which places them at
**standard risk / 3%** by default. ⚠️ **Verify both against the Official Journal annex before quoting —
no primary regulator host was reachable this pass (`G43-2`).**

**What APAC does hold on this plane:** nothing EUDR-specific above 0★. The region's contribution is
indirect — `agstack/*` (Linux Foundation, Apache-2.0 / MPL-2.0 / EUPL-1.2) carries agricultural field-data
infrastructure usable upstream of a verdict, and `agstack/inatrace-backend` (**12★ MPL-2.0**) is the
nearest open traceability backend.

**Opportunity (APAC) — the largest unserved population on the plane.** Every other region's tooling is
built for the **EU importer**. The **exporter** — an Indonesian mill, a Malaysian cooperative, a Vietnamese
coffee processor — must produce plot geolocation and legality evidence for *its EU customers*, has no
domestic open tooling, and faces 3% inspection by default. ✅ The buildable stack is
`TechnoServe/TerraTrac-Mobile` (MIT, smallholder plot capture) + `forestdatapartnership/whisp` (MIT) +
`agstack/asset-registry` for plot identity — ⚠️ **`asset-registry` carries no licence (confirmed over its
full tree), so plot identity must be re-implemented or negotiated.**

⚠️ **Retail-AI context for the region (secondary, consulting sources):** Deloitte projects APAC will drive
about **two-thirds of new global retail sales over five years** and reports **~29% agentic-AI adoption
today rising to 76% within two years**; Singapore favours **voluntary, accountability-based AI governance**
over prescriptive rules (IMDA / Enterprise Singapore ADS). Named platform players: Alibaba, Lazada, Grab.
🔴 **No country-level AI-retail regulatory detail beyond Singapore was locatable — an informed gap
(`G43-7`), not coverage.**


#### Pass 44 (2026-12-13) — textile fibre-composition labelling: the most mandates, the least code, and no obtainable tolerance figure

**The duty — four jurisdictions, all labelling textiles by statute.** **China:** **GB/T 5296.4** governs the
label's elements (fibre composition and content among eight), with fibre **names** taken from **GB/T
29862-2013**, which replaced FZ/T 01053-2007 on **2014-05-01**; names are listed in **descending order of
content**, and fibre content, size and care must appear on a **permanent** label. ⚠️ **`G44-4`: three
compliance-vendor summaries disagree on whether 5296.4-2012 or 29862-2013 governs naming.** **Japan:** the
**Household Goods Quality Labelling Act**, with textile rules issued by the Consumer Affairs Agency —
current notice dated **2024-12-25**, effective **2025-01-01**; fibre composition is mandatory for all
covered textiles, with care instructions and the labeller's contact details additionally required for
garments and home textiles; care symbols follow **JIS L 0001**.

**Supply.** 🔴🔴 **Two hard zeros:** `GB/T 29862 fiber` = **0**; `NIR hyperspectral textile sorting` = **0**.
🥇 **The region with the most mandates on this plane has the least code** — ⚠️ **but the honest reading is
that all four regions are empty, so APAC is not distinctive. This is a globally empty plane, not a
regionally skewed one.**

🔴 **`G44-5`: no tolerance percentage could be obtained for either China or Japan from any accessible
source.** `caa.go.jp` does not resolve, and the vendor summaries are silent on it. **The EU/US/LATAM 3%
figure must NOT be assumed to carry into APAC** — that is precisely the error shape of carrying a licence
byte length or a fork share across contexts.

**The opportunity.** APAC is where the **manufacturing** sits, so the renderer (**Pattern 200**) is most
valuable here as an **outbound** check: a factory in the region ships to all four regimes from one spec
sheet. ⚠️ **But price the tolerance ambiguity into the engagement — you will be building the APAC renderer
against vendor summaries, not statute.**

**Wider regional context.** Deloitte (March 2026) expects the region to drive about **two thirds of the
world's new retail sales over the next five years**, with **~29% adopting agentic AI today rising to a
projected 76% within two years**; it names Alibaba, Lazada and Grab as agentic-retail leaders, and flags
gaps in regulation, physical infrastructure and digital access. KPMG Singapore cites **38% of APAC consumers
using AI to shop**, lists fragmented omnichannel data and compliance cost as adoption limits, and notes
Singapore's preference for **voluntary, accountability-based AI governance** over prescriptive regulation.
Bain's read of NRF APAC 2026: *the technology is ready, the organisations are not.* ⚠️ **Regulatory coverage
in the secondary literature is thin and Singapore-centric; no country-by-country AI rules for China, Japan,
Korea or Australia were obtainable.**


### Pass 45 — hallmarking: the only region whose artefact is a DATABASE KEY, and the only hard deadline on the plane

🥇🥇 **This is the richest region on this plane by a wide margin, and the only one where the duty is
addressable by software at all.** All figures secondary-sourced (`www.bis.gov.in` DNS FAIL, `G45-6`).

**India — the artefact is a per-item government identifier.** BIS mandatory hallmarking of gold jewellery
operates over a **named district list**, expanded in phases; the **sixth phase took effect 2026-03-02**
adding Rupnagar, Banda, Beed, Gomati, Katihar, Beawar and Neemuch. Each hallmarked piece carries a
**six-character alphanumeric HUID bound to a BIS register row**. Coverage is reported for **six caratages
— 14K, 18K, 20K, 22K, 23K, 24K**; exemptions include **articles under two grams**, export articles meeting
a foreign buyer's specification, and industrial/medical items. 🔴 **The district total is contradicted
across sources — 380 (BIS/ANI at phase six) vs 385 (amendment 2026-04-28) vs 392 (amendment effective
2026-08-03, and a BIS-linked page as of 2026-10-01). DO NOT QUOTE A DISTRICT COUNT (`G45-2`).**
**Silver:** under **IS 2112:2025**, silver *submitted for* hallmarking has required a HUID since
**2025-09-01**, but **hallmarking silver itself remains voluntary**; an October 2026 mandate was reported
and is **unconfirmed (`G45-3`)**.

**China — a dated vocabulary change.** 🔴 **GB 11887-2026 is a mandatory national standard, issued, with
implementation 2027-11-01**, replacing GB 11887-2012. It **adds 333‰ (8K), 417‰ (10K) and 958‰ silver**,
keeps **990‰** as the top grade, **replaces the manufacturer code with a "responsibility mark"**, requires
precious-metal **weight in grams**, and **aligns to ISO 9202:2026** (Edition 4, published 2026-05; the 2019
edition withdrawn 2026-05-20). Pre-existing stock gets a transition **beginning 13 months after
implementation**. **This is the only hard clock on the entire plane.**

**Japan — voluntary.** The Japan Mint performs **fineness certification** of platinum, gold and silver
articles submitted by manufacturers, importers and retailers (hallmarking work dating to 1929), but it is
**voluntary**, and much domestic jewellery carries only the maker's own quality stamp. Japan leads the
world in per-capita platinum jewellery consumption. 🔴 **No tolerance figure obtainable (`G45-7`)**, and one
trade source flatly contradicts the Mint's documented role.

**AI-retail context.** APAC is forecast to drive about **two-thirds of new global retail sales over five
years**; agentic AI adoption is reported at **29% today rising to 76% within two years**, with **38% of
APAC consumers already using AI to shop** and **59% open to buying through it**. Barriers named are gaps in
**regulation**, physical infrastructure and digital access. Singapore is the one named policy posture:
**voluntary, accountability-based AI governance rather than prescriptive rules.** 🔴 **No detailed
regulatory analysis located for China, Japan, India or Australia.**

**Opportunities, placed.**

1. 🥇🥇 **The GB 11887-2026 migration is the easiest compliance sale on this plane**: a dated,
   published, mandatory vocabulary change with a transition window (**Pattern 206**). Inventory sweep →
   vocabulary diff → mark-schema migration (manufacturer code → responsibility mark) → gram-weight
   declaration → versioned dual-run. **Sell it in 2027 Q1, not Q4.**
2. 🥇 **India is where the only real software product on this plane lives, and it is unlicensed.** The sole
   production-grade item-level HUID implementation has **28★ and no licence file** (and is one of 31
   vertical ERPs from a single owner). **Build the licensed version as an ERPNext app and you own the
   category** (**Pattern 204**). Second buyer: the **district-expansion** problem itself — a retailer with
   stores across a moving district list needs a per-store applicability engine, which is a data product.
3. **Japan is a certification-workflow opportunity, not a compliance one.** Voluntary certification means
   the pitch is premium assurance and provenance, sold to the brand rather than to compliance.
4. ⚠️ **Never port an Indian design to China or vice versa.** India's artefact is a register key; China's
   is a vocabulary with no register. The field sets overlap by one column.

### Pass 46 — warranty terms: the region with a verbatim statutory string, fourteen years of enforcement, and zero repositories

**🥇 The hardest artefact on this plane and the emptiest tier.** Australia's **Competition and Consumer
Regulations 2010 (Cth), reg 90** prescribes the **mandatory text** that must appear in any document
detailing a **warranty against defects**. For goods, reg 90(2) prescribes — **secondary, and a paraphrase
would be worthless on a duty whose whole content is a string (`G46-7`)** — wording to the effect that
*our goods come with guarantees that cannot be excluded under the Australian Consumer Law*. The goods
wording has applied **since 2012**; **reg 90(3)** (services) and **90(4)** (goods and services) were added in
**June 2019** — ⚠️ **two secondary sources give 8 June and 9 June (`G46-6`).** **Reg 90(1)** additionally
requires the document to be **transparent** and to state the **warrantor's identity and contact details
prominently**. Suppliers may add explanatory material but **may not limit or negate the mandatory text**.

**🔴🔴 `"warranty against defects"` returns 0 repositories in all of GitHub.** Not one, in any language,
under any licence, at any star level — including 0★, with no star filter applied. **A mandatory verbatim
string, enforced by the ACCC for fourteen years, with a closed and published form of words, has produced
nothing.** 🥇 **This zero is the control arm that refutes `R45-1` as an explanation** (`intel/trends.md`
§1): a star filter cannot hide what was never written, and the only difference between this arm and EMEA's
eleven-repository arm is that **EMEA had a deadline**.

**Regional context, placed.** Deloitte (March 2026) expects APAC to drive **~two thirds** of new global
retail sales over five years, with agentic-AI adoption moving **29% → 76% within two years**; KPMG puts APAC
consumers open to purchasing via AI at **59%**, against **53%** of consumers globally very or extremely
concerned about privacy. 🔴 **`G46-4`: the mandated regional search returned no 2026-specific APAC AI-retail
regulation** beyond Singapore's explicitly voluntary, accountability-based posture (IMDA / Enterprise
Singapore's Advanced Digital Solutions categories for retail SMEs). **That is an informed gap, not
coverage.**

**🥇 The opportunity, and it is unusually clean.** The artefact is **fixed, published and tiny** — a
string, a transparency requirement and a warrantor identity block. There is **no competitor, open or
commercial, visible on GitHub**. A studio building the EMEA notice engine (Pattern 208) gets the Australian
arm for **marginal cost**: the same document model, the same placement and evidence-of-display problem, a
different fixed string. ⇒ **Quote APAC as an add-on to an EMEA guarantee engagement, never as a standalone
compliance sale** — because with no clock, nothing forces the buyer's hand.

#### Allergen declaration — pass 47 (region: APAC)

🥇 **APAC is the region that produced the world's quantitative allergen framework and almost none of the
world's allergen code.** Two findings make it the most interesting region on this plane.

**1. The vocabulary MOVES — Japan.** Japan's Food Labelling Standards carry a **mandatory** allergen list and
a separate **recommended** list, and the mandatory list has changed three times in four years:
**walnut** was added by the amendment in force **2023-03-09** with its transition ending **2025-03-31**;
**cashew nut** was upgraded from recommended to mandatory, finalised **2026-04-01**; **pistachio** has been
added to the **recommended** list with a transition expected to end **2028-03-31**. The mandatory group was
**seven** (egg, milk, wheat, buckwheat, peanut, shrimp, crab), became **eight** with walnut, and is now
**nine** with cashew. ⇒ 🔴 **"Closed vocabulary" does NOT mean "constant vocabulary." Any schema that hard-codes
an allergen enum is wrong within 24 months in this region.**

**2. The thresholds — Australia/New Zealand, and they are the global reference.** **FSANZ Proposal P1044,
Plain English Allergen Labelling (PEAL)**, amended Standard **1.2.3**: three-year transition **2021-02-25 →
2024-02-25**, then a **stock-in-trade** window, now concluded. ⚠️ **Sources disagree by one day on when it
ended — the Australian Government import notice gives 2026-02-25, the Allergen Bureau and AIFS give
2026-02-26 (`G47-1`). Do not cite a date to a client without the Food Standards Code itself.** Separately, the
**Allergen Bureau of Australia and New Zealand** maintains **VITAL** (Voluntary Incidental Trace Allergen
Labelling), published 2007, at **version 4.0 since mid-2024**, which **adopted the FAO/WHO reference doses**.
VITAL expresses an **action level** as a combination of an **eliciting dose (ED05 — the dose at which 5% of
the allergic population may react, in mg of protein)** and the amount of food eaten in one sitting; below the
reference dose, precautionary labelling is generally unnecessary, above it, it is required.
⚠️ **It is contested: the Dutch regulator declines to use VITAL reference doses on the stated ground that how
they were determined is not clear.**

🥇🥇 **And here is the counterexample that constrains `R46-1` from the other side.** The precautionary limb has
a **live, international, quantitative clock** — the UK FSA needed a position on the **Codex PAL standard
including ED05 thresholds in time for CCFL in May 2026**, and the UK Committee on Toxicity has formally
queried ED05 versus ED01. **Supply for it: `"precautionary allergen"` = 0 repositories. Zero.**
⇒ **A live clock with a quantitative, machine-computable rule produced NO code, while a 12-year-dead EMEA
clock has twelve implementations.** (`intel/trends.md` §2.)

**Supply.** `"Plain English Allergen Labelling"` = **0 repositories**. The acronym is unsearchable: `PEAL` is
a substring of *repeal* and *appeal* — censused at **25** occurrences in this KB's own files, **none** of them
the acronym (credit pass 30, re-measured this pass). **The one genuine APAC artefact on the plane is**
[pipeworx-io/mcp-hk-food-alerts](https://github.com/pipeworx-io/mcp-hk-food-alerts) (**MIT**, 1,070 B,
`42501667035e`, created 2026-11-17): an **MCP server over Hong Kong CFS food alerts** — surveillance of
*failures*, not production of *labels*. Also on-plane and genuinely regional:
[rohitt1909/allergen-labeling-india](https://github.com/rohitt1909/allergen-labeling-india), an analysis of
allergen labelling in **Indian** packaged foods built on Open Food Facts data (no licence in root tree).
📌 **India's own regime (FSSAI labelling regulations) was NOT located in this pass's searches — stated as a
gap, not as absence (`G47-2`).**

**Opportunity (APAC).** 🥇 **Sell the moving vocabulary, not the label.** The durable deliverable is a
**versioned, effective-dated allergen-vocabulary service** — allergen sets as *temporal* data with per-country
commencement dates (walnut 2025-03-31, cashew 2026-04-01, pistachio 2028-03-31, PEAL stock-in-trade
2026-02-25/26) — because every client with Japanese and ANZ distribution has a schema that silently went
stale this April. Second: **VITAL/ED05 is arithmetic over a reference dose and a serving size, and there is no
open implementation of it anywhere**; a quantitative PAL calculator is a small, well-specified, genuinely
unoccupied build. ⚠️ **But price it as a risk-assessment tool with a named expert in the loop, never as a
compliance guarantee** — the regulator disagreement on ED05 is live, and the Dutch position shows a buyer can
be told their threshold is unfounded.

#### Pass 48 — cosmetic safety: the region with the strictest filed assessment on earth, and a repository named for it that is EMPTY

**Region: APAC.** The only region that requires the safety assessment to be **filed with the regulator**
rather than merely held — and it is still the region with **zero permissive on-plane judgement-limb code**.

**The clock.** China's full-version cosmetic safety assessment report has been **mandatory since
2025-05-01** (the simplified report was phased out after a transition extension), filed through the national
intelligent review system under published technical guidance. ⚠️ **`G48-3`: a 2026-03 draft reportedly
widening exemptions to special cosmetics and products with new ingredients is single-sourced to a
consultancy and could not be verified against the regulator — treat as consultation, not law.** Korea is
phasing a safety-assessment duty in across **2028–2031**.

**Measured state of the open tier.** The national regulator's acronym plus "cosmetic" returns **5
repositories in total**. On-plane permissive: **1, and it is a dataset** at 0 stars
([DarkyoHu/melasyl-skin-brightening-index](https://github.com/DarkyoHu/melasyl-skin-brightening-index), MIT,
created 2026-12-01, cross-referencing three regulators). The rest are a notice scraper, an update channel for
a viewer app, a compliance handbook and —

🔴🔴 **[CosJincongLi/china-cosmetics-regulation](https://github.com/CosJincongLi/china-cosmetics-regulation),
whose own description advertises 安全评估 (safety assessment), 标签合规 (label compliance) and
全成分多语言转换 (multilingual full-ingredient conversion) — EXISTS AND IS EMPTY.** `git ls-remote` returns
**exit 2**. A binary existence test would have silently dropped it; a credulous reader would have counted it
as supply. **Somebody registered the name of a national cosmetics regulatory knowledge base and wrote
nothing in it.** Pass 47 found the identical shape on an EU food-labelling library. 🥇 **Two consecutive
passes, two jurisdictions: on a thin plane a tier is thinner than its own count.**

🥇 **The regional paradox, and it is the strongest single argument for `R48-1`:** APAC **files** the
assessment with the state, which is the closest any region comes to making it an artefact — and it still
produces no code, because filing it with the regulator does not make it **readable by anyone else**.
**Publication, not formalisation, is the variable.**

**Opportunity.**

1. 🥇 **Filing-pipeline engineering, sold as throughput rather than judgement.** A filed report is a document
   with a schema, a submission channel and a rejection loop — the one region where dossier assembly has a
   machine-checkable acceptance criterion. **Build to the filing, not to the conclusion.**
2. **Multilingual full-ingredient conversion** is a concrete, repeatedly-advertised regional need (the empty
   repository above names it, and so does the Korean/EU API). INCI → local-language ingredient naming across
   CN/JP/KR is a bounded, buildable deliverable with no permissive incumbent.
3. ⚠️ **Korea's 2028–2031 phase-in is a pipeline item, not a 2026 engagement.** The repository already named
   for it ([yeogreenji/korea-cosmetics-regulation](https://github.com/yeogreenji/korea-cosmetics-regulation),
   0★, no licence, created 2026-11-30) is a plain-English guide, not tooling. **Do not quote a future clock
   as present demand.**

**Wider regional context.** APAC is the fastest-moving region for agentic commerce: agentic-AI adoption
reported at **~29% today rising to 76% within two years**, consumer AI-shopping use at **38%** with **59%**
open to buying through AI. Governance is **light-touch and accountability-based** rather than prescriptive in
the region's lead market, with gaps in regulation, infrastructure and digital access named as the brake.
⚠️ **Regulatory coverage beyond one or two markets was NOT found this pass — treat APAC AI governance as
unmeasured rather than absent (`G48-6` applies here too).**
### LATAM

- 🎯 **The clearest, best-evidenced opportunity in this file.** An April 2026 scan of **75 LATAM e-commerce
  sites** found that **AI agents can browse LATAM stores but cannot buy from them.** Demand-side adoption is
  the highest in the world while the merchant side is unreachable. That is a concrete, scoped engagement:
  make the checkout agent-completable (UCP/ACP + Pix).
- **Conversational commerce is the channel, not a side channel.** Brazil: an Opinion Box survey of 1,126
  users found **82% already talk to brands on WhatsApp and 60% have purchased through it**. Mexico: AIMX
  2026 puts WhatsApp at **91% active presence** among internet users, while **AMVO reports e-commerce at
  just 17.7% of retail sales** — the gap between messaging reach and e-commerce share *is* the opportunity.
- **The payment rail is already there:** Pix integrates natively into WhatsApp chats in Brazil; Mexico added
  QR payments inside WhatsApp Business in 2025. `bacen/pix-api` is the spec — but it has **no LICENSE
  file**, so generate clients from it rather than vendoring it.
- **Regulatory opening, Brazil:** competition authority **CADE** found Meta's ban on rival AI chatbots in
  WhatsApp anticompetitive, and WhatsApp reportedly opened to rival AI chatbot providers in Brazil from
  **2026-03-06**. *Not verified against CADE or Meta primary sources — confirm before building a client
  strategy on it.* Mexico's relevant regime is **LFPDPPP**; we found no Mexico-specific rules for AI agents
  on messaging channels, and no current status on a data-protection update.
- ⚠️ **Source-quality warning specific to this region:** LATAM figures come overwhelmingly from vendors with
  an interest in the outcome, and they contradict each other — Brazil's WhatsApp user base is given as both
  **165M and 197M**, Mexico's penetration as both **73% and 94.3%**, and a widely repeated "$18.2B WhatsApp
  AI commerce" figure traces only to vendor blogs. Earlier cycles of this KB quoted several of these as
  settled fact. Verify against AMVO, AIMX or Euromonitor before putting any of it in a client deck.

#### Product-data plane — added 2026-11-22

- **The regional institution is active and measurable.** GS1 LATAM created the *Premio a la Excelencia
  GS1 LATAM 2026* for projects combining GS1 standards with AI, machine learning, 2D codes, blockchain and
  automation, awarded **2026-11-10 in São Paulo** — i.e. there is now a regional shortlist of named
  reference projects to mine for partners and case studies.
- **The most useful single number found for LATAM this pass:** GS1 México reports that roughly **3,000
  companies per year request a barcode for the first time, most of them small.** That is a continuously
  replenished population of merchants who have *just* acquired an identifier and have nothing built on it —
  the cleanest entry point in the region, and consistent with yesterday's measured finding that agents can
  browse LATAM e-commerce sites but cannot buy.
- **Adoption, honestly stated:** one LATAM analysis places retail and e-commerce **second in AI adoption
  behind financial services**, while noting that most pilots have not reached production. Its spend-growth
  figure carries an unresolved `[VERIFY]` marker in the source itself and is therefore **not** reproduced
  here.
- **Sunrise 2027 reaches LATAM through the trade press,** which correctly notes that a GS1 Digital Link QR
  can carry lot, expiry date and origin — the attributes that make traceability and freshness claims
  possible in grocery, the region's largest retail segment.
- **Opportunity:** "**identifier to shelf**" — take a merchant who has a GTIN and nothing else, and deliver
  the full step 1→3 chain: resolver (`gs1/GS1_DigitalLink_Resolver_CE`, Apache-2.0), attribute completeness
  rules (`pandera`, MIT), and a UCP/ACP-ready feed. Low ticket, high volume, repeatable across the 3,000/yr
  Mexican cohort and its Brazilian equivalent, and it closes the browse-but-cannot-buy gap from the
  merchant side.
- ⚠️ **Informed gap:** no quantitative data linking LATAM AI adoption to traceability was found, and no
  retail-specific AI norms. Regional AI regulation (Brazil PL 2338 / ANPD; Mexico LFPDPPP / INAI guidance on
  automated decisions) is sourced only to a consultancy marketing blog — unverified, and it should be
  checked against the Brazilian Congress and INAI before client use. Yesterday's warning about
  contradictory LATAM vendor figures applies here unchanged.


#### Added 2026-11-22 (pass 2) — the store plane in LATAM: the region is *ahead* here, and it is measured

**For a fourth consecutive industry pass, LATAM out-evidenced its own narrative — and this time it is not
close.** Fiscalisation is the best-equipped layer in the entire retail open-source landscape, and
**Brazil and Mexico have the largest and most permissive fiscal corpora of any region measured**:

- 🇧🇷 **Brazil NF-e — the largest open-source fiscal corpus found anywhere.**
  [nfephp-org/sped-nfe](https://github.com/nfephp-org/sped-nfe) **LGPL-3.0**, 1635★, pushed 2026-11-13;
  [wmixvideo/nfe](https://github.com/wmixvideo/nfe) **Apache-2.0**, 770★ / 411 forks, 2026-11-16;
  [TadaSoftware/PyNFe](https://github.com/TadaSoftware/PyNFe) **LGPL-3.0**, 599★;
  [nfewizard-org/nfewizard-io](https://github.com/nfewizard-org/nfewizard-io) GPL-3.0, 330★, 2026-11-08.
  Four maintained implementations across Java, PHP, Python and Node.
- 🇲🇽 **Mexico CFDI — the most permissive fiscal stack in retail, full stop.**
  [phpcfdi/sat-ws-descarga-masiva](https://github.com/phpcfdi/sat-ws-descarga-masiva) **MIT** 198★;
  [SAT-CFDI/python-satcfdi](https://github.com/SAT-CFDI/python-satcfdi) **MIT** 169★;
  [eclipxe13/CfdiUtils](https://github.com/eclipxe13/CfdiUtils) **MIT** 146★;
  [phpcfdi/resources-sat-catalogs](https://github.com/phpcfdi/resources-sat-catalogs) **Unlicense** (public
  domain) 97★ / 424 refs. A Mexican fiscal integration can be built with **zero copyleft obligation**.
- 🇨🇱 **Chile is the hard case, and the gap is specific.** The only maintained DTE core,
  [LibreDTE/libredte-lib-core](https://github.com/LibreDTE/libredte-lib-core), is **AGPL-3.0** (228★ / 166
  forks). Its LGPL-3.0 API clients call LibreDTE's **hosted** service, so "permissive" there means
  depending on someone else's SaaS. And `factura electronica DTE SII stars:>=20` returns **0 results** —
  there is no alternative to find.

**⚠️ The AGPL inversion lands hardest in LATAM.** Cycle 8's most useful commercial fact — *Odoo is LGPL-3.0,
so proprietary modules are allowed* — **does not survive contact with LATAM compliance.** The OCA
localisations that make an Odoo POS lawful are each **AGPL-3.0**: `OCA/l10n-brazil` (376★),
`OCA/l10n-mexico` (20★ / **56 forks**), `OCA/l10n-chile` (10★ / **41 forks**). Full analysis and the three
mitigations are in `verticals/solutions.md`; the one-line version is **keep fiscal issuance behind a
process boundary, or build it on the permissive national libraries instead.**

**A measured gap, written down because it is exactly what a Chilean or Brazilian store engagement needs:**
there is **no permissively licensed open-source POS with a LATAM fiscal module.** The one repo that targets
precisely that shape — `dansanti/l10n_cl_dte_point_of_sale`, "Boleta / Factura Electrónica para Punto de
ventas Odoo" — has **no licence file and has been dead since 2018-06-14**. The till exists (MIT), the
fiscal libraries exist (MIT/Apache/LGPL), **the join between them does not.** That join is a small, cheap,
high-leverage piece of Globant IP.

**Regulation — dated and concrete.** Brazil's **PL 2338/2023** passed the Senate in December 2024 and was
still pending in the Chamber of Deputies as of May 2026; **ANPD runs an AI regulatory sandbox with three
companies until December 2026** — a named, dated window worth watching. **Mexico has no specific AI law**;
a Senate bill introduced April 2025 has seen no significant progress. The regional map is fragmenting
rather than converging: Brazil's bill, Chile's framework, Colombia's CONPES on AI and Mexico's sectoral
rules are all moving at different speeds.

**Adoption.** Retail is the **second-ranked LATAM sector for enterprise AI**, behind financial services,
with demand forecasting and recommendations as the main use cases; the 2026 shift reported is from
recommendation engines toward autonomous agents handling **returns, post-sale service and B2B
procurement** — note that two of those three are *post-purchase*, a plane this KB still has thin coverage
of. Carried from cycle 8 and still the best-placed LATAM datapoint: an **April 2026 scan of 75 LATAM
e-commerce sites found agents can browse but cannot buy.**

**Caveat carried forward, deliberately.** LATAM vendor figures contradict each other (Brazil WhatsApp users
165M vs 197M; Mexico penetration 73% vs 94.3%; the "$18.2B" WhatsApp-commerce figure traces only to vendor
blogs) and **cycles 3 and 7 of this KB quoted them as settled fact.** The fiscal measurements in this
section are different in kind: they are repository-level facts, re-measured on 2026-11-22 by reading
licence files and `ls-remote` ref counts, not vendor claims.
#### Added 2026-11-22 (pass 3) — retail media in LATAM: the clearest market, with a named conflict of interest

LATAM retail media is the most structurally legible of the four regions and the
most hazardous to source, because the best figures come from the company that
dominates it.

- **Mercado Libre has held more than half of Latin America's retail media ad
  spend since 2022** (EMARKETER).
- **Brazil and Mexico together will account for 82% of LATAM retail media
  investment in 2026** (Mercado Ads).
- **Growth roughly 42% in Brazil and 40% in Mexico — about twice the global
  average** (EMARKETER).
- In **Mexico**, Mercado Libre's serious rivals are **Walmart and Amazon**;
  Brazil's market is the larger of the two.

**⚠️ Name the conflict of interest, because the numbers above depend on it.**
The EMARKETER report carrying the Brazil/Mexico growth figures was **produced
in collaboration with Mercado Ads** — i.e. the headline sizing of LATAM retail
media is co-authored by the company holding **>50% share** of it. That does not
make the figures wrong; it makes them **directional and interested**, and they
must always be cited with the collaboration attached. This is the third
consecutive retail cycle in which LATAM's narrative rested on vendor-supplied
numbers: cycle 8 found `$215.31B LATAM` and `WhatsApp $18.2B` carried as
settled fact from earlier cycles with no source, and contradictory vendor
figures for Brazilian WhatsApp users (165M vs 197M) and Mexican penetration
(73% vs 94.3%).

**Flagged, not promoted:** a single secondhand blog claim of **>50% YoY Mercado
Ads revenue growth in Mexico, Brazil and Argentina.** One source, not
independently verified. Recorded here so a later cycle does not find it
elsewhere and promote it to fact — which is exactly how `$18.2B` entered this
KB.

**What follows for a LATAM engagement.** The concentration is the opportunity's
shape: with one player above 50%, **every other retailer in the region is
either outside retail media or buying into Mercado Ads' surface**, and the
second tier has no network of its own. Combined with cycle 8's measured LATAM
finding that **agents can browse but cannot buy on 75 scanned LATAM e-commerce
sites** (April 2026), the regional play is the full stack a second-tier
retailer lacks: make the catalogue agent-readable, then make the inventory
agent-sellable (`compose/patterns.md` Patterns 15–16). The permissive Prebid +
UID2 + Meridian combination is buildable today and carries no licence fee into
a price-sensitive market.

**⚠️ Informed gap.** Searched for **retail media regulation in Brazil and
Mexico** and found **nothing** — not advertising rules, not platform rules, not
retail-media-specific data rules. One source mentioned "evolving data privacy"
with no detail. Brazil's LGPD and Mexico's federal data-protection regime
obviously apply to audience matching, but **this pass cannot cite a
retail-media-specific obligation in either country, and says so rather than
implying coverage.**

#### Added 2026-11-23 — returns & recovery in LATAM: a shorter statutory clock than the EU, and a logistics cost problem

**Market.** Latin America is reported as the fastest-growing retail
e-commerce region, at roughly **$191B in 2025**, with **Brazil and Mexico
together accounting for over 55% of volume**.

**The statutory clock is shorter here than in Europe, and that is the design
constraint.** Brazil's Consumer Defence Code **Article 49 (CDC)** gives a
**7-day right of withdrawal**, counted from receipt of the product for
distance sales — against the EU's 14 days. Reported detail worth carrying into
a build:

- The right applies to contracts concluded **outside the commercial
  establishment**, and majority doctrine and case law extend it to
  **e-commerce**, on the reasoning that the consumer had no physical access to
  the product before buying.
- It does **not**, as a rule, apply to in-store purchases — those depend on
  each retailer's own exchange policy.
- **An opened package is not an express exception** in Article 49. Refusing a
  withdrawal solely because packaging was opened is not supported by the text.

**The engineering consequence:** a 7-day clock running from delivery, with no
opened-package defence, means the **authorisation step must be automated and
fast** — there is no room for a multi-day manual review. That is the opposite
emphasis from EMEA, where the pressure is on evidencing the *disposition*
weeks later. Mexico's PROFECO regime and each country's distance-selling rules
need the same treatment per jurisdiction.

**Cross-border customs shape the reverse flow more than returns law does.**
Mexico handles cross-border e-commerce under a simplified import regime with
rates by country of origin; Argentina uses a small-shipments courier regime;
Brazil layers federal and state taxes with detailed customs documentation. A
returned cross-border unit is a **re-import**, and that, not consumer law, is
what makes LATAM reverse logistics expensive.

**What the market is actually doing about cost:** sources point to automated
collection points, **locker networks**, and third-party/alliance partners as
the mechanisms for cutting last-mile and returns cost, and describe returns
policy as becoming a **trust and loyalty factor** rather than a pure cost
line. Reverse logistics' environmental footprint is named as a driver, without
a specific rule attached.

**⚠️ Informed gap — stated explicitly, because silence would look like
coverage.** This pass **found no primary-source 2026 returns or
reverse-logistics regulation** for Brazil, Mexico, Colombia or Chile, and **no
new consumer-protection or reverse-logistics mandate** in the region. The
Article 49 detail above rests on Brazilian legal commentary, trade press and
law-firm material — **not** on the Planalto statute text, which could not be
fetched in this session (see the channel note). Before any of this enters a
client deliverable, Article 49 must be read against the official Planalto text
and Mexico's requirements against PROFECO. Treat the region as **"no mandate
found", not "no mandate exists."**

**Opportunities — LATAM**

- **Fast statutory authorisation.** A 7-day clock with no opened-package
  defence is a straightforward, high-volume automation: authorise inside the
  window or lose the argument. Pairs with the Mage-OS MIT RMA module, the only
  permissively licensed RMA component in existence. See Pattern 21.
- **Locker-network consolidation routing.** The region's chosen cost remedy is
  collection points, and consolidating reverse pickups across lockers is
  exactly a pickup-and-delivery VRP — `vroom` + `osrm` (both BSD-2) or `PyVRP`
  (MIT). This is the single most direct fit between a verified repo and a
  stated regional need found in this pass.
- **Re-import cost modelling.** The expensive part of a LATAM return is
  customs, not consumer law. A duty/landed-cost model attached to the
  disposition decision is differentiated advisory work.
- **Returns policy as loyalty instrument.** Positioned as retention rather
  than compliance — the regional framing the sources actually support.

#### Added 2026-11-23 (pass 5) — the price plane in LATAM: **where the money goes**

**The legal object here is *decomposition*** — and it is genuinely different from
the other three regions. Brazil does not ask who got the price, or what it was
measured against, or whether it was complete. It asks **how the money is split**.

| Jurisdiction | Instrument | Status / date | Duty |
|---|---|---|---|
| Brazil | **Senacon Portaria nº 61/2026** | Issued **2026-03-24**, effective **2026-04-23** (30 days from publication to comply) — **in force ~7 months** | Transport and delivery platforms must show, **in each transaction**, how the amount paid is divided among the **platform, the driver/courier, and the establishment**. |
| Brazil | Senacon/DPDC technical note (Nota Técnica nº 3/2026) | Published 2026 | Legal basis: platforms use proprietary algorithms to set the final price, allocate service, evaluate performance and split the price among participants. States that **opacity about price composition may constitute an abusive practice** where it impedes consumer understanding of the price. |
| Mexico | Profeco review of dynamic tariffs | **Requested February 2026** by the President; **no enacted norm found** | Directed at Uber/Didi dynamic fares. An announced intention, not a duty. |

**The stated intent is the useful part:** *"A proposta não é acabar com o preço
dinâmico, mas torná-lo mais compreensível"* — the aim is not to end dynamic
pricing but to make it comprehensible. LATAM's duty is therefore **additive, not
restrictive**: it does not constrain the pricing model at all, it constrains the
*explanation*. That is the cheapest of the four regional duties to satisfy and
the one most easily retrofitted — provided the price was composed from
attributable parts in the first place, which is exactly what a monolithic
"final price" field prevents.

**Informed gaps, explicit.**
- **Portaria 61/2026 binds transport and delivery platforms, not retailers
  generally.** Extending it to retail is an inference, not a finding. Stated
  here as a *shape that regulators in the region have chosen*, which is useful
  for anticipating the next instrument — not as a current retail obligation.
- **PL 2338/2023 (Brazil's AI bill) was searched and not found** in relation to
  pricing. Two targeted Portuguese-language queries returned Senacon's
  transport/delivery material instead.
- **Profeco's position on personalised pricing was searched and not found.**
  Mexico has an announced review and no instrument.
- **No dynamic- or personalised-pricing instrument was found for Argentina,
  Colombia or Chile.** Not searched to exhaustion. Record as *"no instrument
  found"*, never *"no instrument exists"*.
- **A counter-caution from cycle 8 still applies and is worth repeating here,
  because this plane is full of vendor numbers:** LATAM figures in this KB have
  contradicted each other before (Brazil WhatsApp users 165M vs 197M; Mexico
  penetration 73% vs 94.3%), and earlier cycles quoted them as settled fact.
  The **"5–15% revenue uplift from dynamic pricing"** figure that recurs in
  Brazilian trade press is attributed to McKinsey through vendor blogs, with no
  reachable primary source. **Directional at best.**

**Opportunity, placed.** Two.
1. **Price decomposition as an architecture, sold as transparency.** A retailer or
   marketplace in Brazil that can attribute every component of a displayed price
   to a recipient satisfies Portaria 61 at the surface and gains the substrate
   for margin analytics underneath. The same ledger serves both; almost no
   commerce platform stores price this way by default.
2. **Marketplace price-split tooling for the delivery/quick-commerce segment**,
   which is where the obligation actually bites today and where the region's
   engineering spend already concentrates (this KB's WhatsApp-commerce findings
   from cycle 8 sit on the same surface).

#### Added 2026-11-23 (pass 6) — the fulfilment plane

**For the fourth industry pass running, LATAM out-evidenced its own narrative — and this time it is
the strongest result on the plane.**

The carrier hand-off step measures as **zero worldwide**: `shipping carrier label api stars:>=100`
→ 0, `shipping label carrier stars:>=30` → 0, `tracking number carrier stars:>=50` → 0. That step is
**filled for six LATAM countries in one MIT-licensed, actively maintained repository**,
https://github.com/codespar/mcp-dev-latam (279★, pushed 2026-11-13), already shaped as MCP tools for
agents. Verified by cloning the repo and reading the tool definitions:

| Package | Country | Tools |
|---|---|---|
| `packages/ecommerce/melhor-envio` | Brazil | `calculate_shipping`, `create_shipment`, `generate_label`, `get_tracking_history`, `list_agencies`, `cancel_shipment` |
| `packages/ecommerce/correios` | Brazil | `calculate_shipping`, `buy_label_range`, `create_prepost`, `create_reverse`, `find_cep` |
| `packages/ecommerce/superfrete` | Brazil | multi-carrier freight |
| `packages/mexico/skydropx` | Mexico | multi-carrier shipping |
| `packages/argentina/andreani` | Argentina | carrier integration |
| `packages/colombia/coordinadora` | Colombia | carrier integration |

`create_reverse` also fills part of the returns plane's empty "authorize the return" step from pass 4.

**The regulatory surface, and it changes delivery unit economics directly.** Brazil:

- A rule in force since **3 April 2026** grants motorcycle couriers a **30% hazard-pay supplement**
  (periculosidade), amending the traffic code and Law 12.009/2009. Press coverage notes it does *not*
  reach platform couriers working through iFood, Uber or 99 — so the cost lands unevenly across
  employment models rather than uniformly across the market.
- **PLP 152**, the platform-work bill, remained unresolved at last reading. Its draft pays the full
  minimum rate only for the *first* delivery in a multi-order trip (50% for the second, 25% for the
  third); courier organisations are demanding full pay per delivery **and algorithmic transparency** —
  the "caixa preta" (black box) of the apps.
- **Senacon**, the consumer authority, began monitoring payment transparency at delivery and
  ride-hailing apps in **April 2026**, giving companies 30 days to adapt, with fines or suspension for
  non-compliance.

Note the convergence: Brazil's couriers are demanding the same algorithmic transparency that the EU
Platform Work Directive mandates from 2 December 2026 and that NYC enforces as just-cause deactivation
from January 2027. **One engineering requirement, three regions, three legal vehicles.**

**Opportunity:** *the agent-reachable LATAM delivery leg*. The region's carrier layer, fiscal document
layer (NF-e) and payment rail (Pix) are all reachable through permissive, agent-shaped code today.
A storefront that can quote freight, print the label, emit the fiscal document and track the parcel —
all through MCP tools under MIT — is buildable now in Brazil and Mexico and is not buildable from
open source in the United States or Germany. Sell it as what it is: a regional capability advantage,
not a localisation task.

**Honest caution, carried forward from cycle 8:** LATAM vendor statistics in this sector contradict
each other (Brazilian WhatsApp user counts of 165M vs 197M; Mexican penetration 73% vs 94.3%) and
earlier cycles of this KB quoted some as settled fact. The findings above are deliberately of a
different kind — repository contents and dated legal instruments, both re-checkable — rather than
market-size claims. The one adoption figure quoted this pass for the region (Adyen: 42% of Mexican
consumers using AI assistants when shopping, up from 15% a year earlier) comes from a single vendor
survey and is labelled accordingly.

#### Added 2026-11-26 (pass 7) — the merchandise planning, buying & trade-funds plane

**Consumer-side adoption is sprinting; the platform layer underneath is measurably broken.** The Adyen
Retail Report 2026 found **42% of Mexican consumers now use AI assistants when shopping, against 15% a
year earlier**. Regionally, **38% of LATAM companies have implemented generative AI but only 23% generate
measurable economic value**. And Retail Garage 2026 (Google Cloud with R/GA) found that **80% of major
Latin American e-commerce platforms show critical deficiencies in technical performance and AI
adoption**.

Read those three together and the conclusion is uncomfortable but useful: in LATAM the demand signal has
arrived ahead of the systems, and the gap between 38% implementing and 23% getting value is where the
services work actually is.

**Market pull is the strongest of any region.** Euromonitor projects Mexican retail sales **+40% over
five years, 15 percentage points above the LATAM average**, with e-commerce **+58%** over the same period.
Walmart (through its OpenAI partnership) and Alibaba have launched AI-first shopping modes, pushing
Mexican merchants toward generative engine optimisation; Stripe is pushing agent-driven payments in the
region.

**Why this plane fits LATAM's actual buyer.** The regional retailer that cannot afford Oracle MFP or
RELEX — which is most of them — currently plans its buy in spreadsheets. The MIT/Apache assembly in
Pattern 30 is the only auditable open-to-buy available to that buyer at any price, and LATAM is where the
share of retailers in that position is highest. This is a *capability* sale, not a cost-reduction sale,
and it should be priced as one.

**Regulation — explicit informed gap.** Searched this pass across the region: **no national AI law
specific to retail surfaced in any LATAM market.** The single regulatory reference found was GDPR invoked
as a *benchmark* by a payments vendor discussing agentic payments and privacy — a standard someone chose
to cite, not a LATAM rule. Prior passes of this KB recorded that LATAM broadly tracks the EU model and
that Chile and Uruguay have moved first on AI legislation generally; **none of that was re-verified for
retail this pass and none of it should be quoted to a client as a retail obligation.** Treat LATAM retail
AI regulation as unresearched here rather than non-existent.


#### Added 2026-11-28 (pass 8) — fresh & perishable: the only region whose deadline has already passed

**Brazil — and this is the fourth consecutive retail pass to find LATAM ahead of its own narrative.**
ANVISA's food regularization rules under **RDC 843/2024** carried a compliance deadline of
**2026-09-01 — already past at the time of this pass**. ANVISA's own notice told companies to use the
period to review **regulatory classification, documentation, composition, labelling and lot
traceability**, and stated that non-compliance **could result in cancellation of the registration**. Not a
fine — the registration.

Enforcement is visibly live: ANVISA **prohibited 11 products between 2026-01-05 and 2026-01-22**, with
reports citing missing registration, unauthorised ingredients and **traceability failures** among the
grounds. Separately, **RDC 724/2026** is reported to update Good Practices for food services, requiring a
**digital record of the origin of food used, including lot number and expiry date**, with establishments
adapting by **June 2026**. ⚠️ That last instrument comes from a **secondary trade source only** and the
RDC number should be confirmed against ANVISA's own text before it is quoted to a client; the RDC 843/2024
deadline is corroborated by ANVISA's own gov.br notice.

**So the buyer is different here, and the pitch is different.** In North America the sale is a build
against a 2028 date. In Brazil the deadline has gone and enforcement is running: the sale is
**remediation** — prove lot traceability on an existing range, now, under threat to the registration. That
is a services engagement with an immediate trigger, and it is the nearest-term commercial opportunity in
this plane in any region.

**Mexico — NOM-051, and the sources contradict each other.** Most 2026 sources place **phase 3 at
2028-01-01**, following a **DOF accord of 2025-07-31** that extended phase 2 to **2027-12-31**; at least one
source still asserts 2026-01-01, which appears to predate that accord. The instrument under discussion,
**PROY-NOM-051-SE/SSA1-2025**, is **still a draft** subject to consultation, with a public-consultation
notice on a modification to clause 4.5.3 published in December 2025. Phase 3 is expected to tighten the
front-of-pack seal thresholds for sugars, saturated fat, trans fat, sodium and calories. **Do not quote a
phase-3 date to a client without checking the DOF** — the contradiction is live. **No Mexican food
*traceability* rule surfaced at all** in this pass; front-of-pack labelling is a different problem from lot
traceability and should not be sold as one.

**Consumer-side demand, dated and attributed:** Adyen's Retail Report 2026 puts **42% of Mexican consumers
using AI assistants while shopping, up from 15% a year earlier**. Against that, a Google Cloud / R&#47;GA
study found **80% of major LATAM e-commerce platforms have critical deficiencies in technical performance
and AI adoption**, and while **38% of LATAM companies have implemented generative AI only 23% report
measurable economic value**. **The demand is ahead of the platforms** — which is the Globant-shaped gap, and
it is the same shape pass 6 found in LATAM fulfilment.

**Regional opportunity, specific:** the ANVISA remediation build reuses the *same* permissive stack as the
North American recall-readiness build — `gs1/gs1-syntax-engine` + `openepcis/openepcis-core`, both
Apache-2.0 — with a Brazilian lot/expiry record and an ANVISA-shaped evidence export. **One engineering
artefact, four regulatory theories** (FDA KDE/CTE, EUDR DDS, GB 7718 / FSSAI date marking, ANVISA lot
traceability): a typed, replayable record of which lot was where, when, and at what date code. That
convergence is Pattern 34 in `compose/patterns.md`.

#### Added 2026-11-29 (pass 9) — the search, discovery & relevance plane

**Regulation — searched in Spanish and Portuguese, and the consumer-search answer is genuinely empty
[informed gap].** No Brazilian or Mexican rule requiring disclosure of search-ranking parameters to
consumers was found. The regional debate is at the institutional stage: a 2026 Regulación Convergente
report analyses the *conditions* for regulating large digital platforms in Brazil, Colombia, Chile and
Uruguay, and describes no enacted law. Mexico's IFT platform study treats search advertising descriptively
and records a Brazilian complaint by Microsoft against Google over sponsored search — context, not a
current ranking rule.

**The one on-plane obligation found, and its scope stated honestly.** Brazil's **Decreto 13.106 of August
2026, in force 2026-09-08**, regulates e-commerce platforms for **public procurement** of standardised
goods and services, creating the *Sistema de Compras Expressas* (Sicx). Sicx **ranks proposals according to
criteria defined in advance** and carries **publicity and auditability requirements for the models that
classify the offers**. This is a ranking-auditability duty with a date — but its scope is **public
tendering, not consumer search**, and the source is ICEX (secondary). Do not present it as a LATAM
equivalent of P2B.

For Globant this is still the region's most concrete hook on this plane, because it is a **ranked,
auditable classification model required by decree** in a market where Globant already does public-sector
delivery. Pattern 38's ledger is the same artefact; the renderings change.

**Adoption, vendor-sourced and directional.** Adyen's Retail Report 2026 puts Mexican AI-assistant shopping
use at **42%, up from 15%** a year earlier. Regionally, **38%** of Latin American companies have
implemented GenAI but only **23%** report measurable economic value. Google Cloud and R/GA's Retail Garage
2026 study finds **80% of major LATAM e-commerce platforms have serious gaps in technical performance and
AI adoption** — on this plane that gap *is* the search experience. Programmatic advertising spend: Brazil
**$9.26bn** vs Mexico **$5.63bn** (Merca2.0, third-party). Stripe is pushing agent-driven payments as a new
channel; Mercado Libre leads Brazilian traffic and Amazon leads Mexico.

**What follows commercially.** The 80%-with-technical-gaps finding and the 42%-AI-assistant-usage finding
point at the same build from two directions: shoppers are arriving via AI assistants at storefronts whose
search is weak. The cheapest credible entry is **Pattern 42** — measure zero-result and null-to-exit rates
on the client's own logs — because no LATAM regulation forces the larger build and the business case has to
carry it alone.

**The licence note for LATAM specifically.** This region's mid-market runs heavily on Magento/Mage-OS and
VTEX. Where it is Magento, `Smile-SA/elasticsuite` (**OSL-3.0**) is the default search module and
Pattern 39's isolation applies exactly as in EMEA. Where budgets are tight, Pattern 40 **Route B**
(`timescale/pg_textsearch`, PostgreSQL licence) removes a datastore and its operating cost — at the price
of building query understanding, which must be a visible line item.


#### Pass 10 — the packaging EPR fee & material-reporting plane (measured 2026-11-29)

- ⏰ **Brazil's obligation is ALREADY LIVE and it is numeric — fifth consecutive retail pass to find LATAM
  ahead of its own narrative.** **Decreto 12.688/2025**, the *Decreto do Plástico*, instituted the Sistema
  de Logística Reversa de Embalagens de Plástico. Recovery target **32% in 2026**, rising to **50% by 2040**.
  Minimum **recycled content 22% in 2026**, rising to **40% by 2040**. Obligations began **January 2026 for
  large companies and July 2026 for small and medium ones** — *both dates are in the past*. Targets are set
  **regionally and unequally**, with the North substantially below the Southeast, so a national average is
  the wrong unit of compliance. **Verify the figures in the Diário Oficial text of Decreto 12.688/2025
  before using them in a contract** — these came through a ministry notice and press coverage.
- **The general-packaging layer is older and weaker than the plastic decree.** **Decreto 11.044/2022**
  regulates reverse logistics for packaging generally under Art. 33 of Law 12.305/2010 (PNRS) and created
  the **Certificado de Crédito de Reciclagem — Recicla+**, the instrument used to evidence targets. A
  consultancy source cites return targets of 22% (2024), 30% (2027) and 50% (2030) for general packaging,
  **unconfirmed in official text**. Materially: a **2022 CNMP technical note observes that Decreto 11.044
  nowhere obliges the Entidades Gestoras to follow its targets table** — so the general decree is weaker
  than it looks, while **12.688 for plastic is the one with teeth and live dates**. Do not conflate them.
- **Chile is in its fourth compliance year with enforcement scoped to two product families.** Ley
  **20.920** plus **DS 12/2020** for envases y embalajes has been **fully in force since 16 September 2023**.
  For **2026** (fourth compliance year), one guide gives non-household valorisation targets of **metal 51%,
  plastic 32%, paper/card 65%**, while another gives different per-material collection *and* valorisation
  splits (e.g. cardboard 57%, plastic 22%/17%) — **the two disagree; read DS 12/2020 directly.** Targets are
  computed as a percentage of what each producer or collective management system puts on the market.
  Producers placing **under 300 kg of packaging per year are exempt** from collection and valorisation
  targets. **Textiles were declared a priority product in July 2025 but still have no targets decree**, and
  the **2026 enforcement programme covers only the priority products that have targets in force — tyres and
  packaging.** So: textile EPR in Chile is announced, not yet operative.
- 🔴 **No open-source tooling of any kind for Brazilian or Chilean EPR**, and no open implementation of
  **Recicla+** credit accounting — searched in Portuguese and Spanish. Given that Recicla+ is a
  *tradeable certificate*, its absence is the most surprising gap in this plane: certificate issuance,
  transfer and retirement is a well-understood software problem with an exact analogue in the Indian EPR
  certificate fraud that `Onecombatboot/epr-plastic-audit` is chasing.
- **Opportunity, placed, and it is the nearest-term build in any region.** Brazil's **22% recycled content
  for 2026** is not a reporting problem, it is a **product-data** problem that is already overdue: the
  obligation began in January 2026 and a retailer cannot evidence a percentage it never recorded per SKU.
  Pattern 44 (defensible recycled-content claim) scoped to Brazilian private-label, then Pattern 45 to carry
  the same artefact into Chile's DS 12/2020 declarations. **Sell remediation with an immediate trigger**,
  exactly as pass 8 found for ANVISA — this region keeps rewarding that framing.

#### Added 2026-11-30 (pass 11) — the labour obligation plane: the largest statutory change of any region, and almost no tooling

**LATAM is running the biggest simultaneous change to lawful working hours anywhere, and it lands squarely
on retail**, where shift variability is highest. Dates and figures **conflict between secondary sources**;
they are recorded as conflicts rather than resolved, and none was read in the primary gazette this pass.

- **Brazil — the most time-sensitive item in this KB.** **Emenda Constitucional nº 141** ends the **6x1**
  scale and reduces the maximum week from **44 to 40 hours** without pay cuts, with two paid weekly rest
  days as the general rule. One source reports that **from 2026-12-15** the maximum drops **44 → 42 hours**
  with **5x2** as the general pattern. ⚠️ Sources differ on the step sequence and the final date. If a
  Brazilian retail client is in scope, this is **fifteen days after this measurement**.
- **Colombia.** General limit of **42 hours/week since July 2026**, no pay reduction, completing the
  gradual schedule set by a 2021 law. ⚠️ One source notes the maximum **still permits a six-day spread**.
- **Chile.** ⚠️ Starting figure and end date both disputed: one source gives **45 → 42 hours in 2026**
  under a 2023 law; another gives **48 → 40 hours** with a transition begun in 2024 and concluding
  **April 2028**.
- **Mexico.** Constitutional reform reducing **48 → 40 hours**. ⚠️ One source gives effect from
  **2027-01-01**; another says it was approved in February 2026 with 40 hours reached around 2030. It
  **does not end the 6x1 scale**.

**🔴 The trap that will break a naive programme:** *reducing weekly hours is not the same as ending the
six-day week.* Chile and Colombia still allow the week to be spread across six days. A model that encodes
"40 hours" and nothing else produces rosters that are lawful on hours and unlawful on rest-day pattern.

**The supply side is thin, unlicensed and stale — the inverse of the packaging-EPR plane.** Pass 10 found
LATAM ahead of its narrative on both statute *and* tooling. Here it leads on statute and trails badly on
tooling [measured 2026-11-30]:

| Query | Total | Ceiling | Condition of the ceiling |
|---|---|---|---|
| `ponto eletronico` | 1,172 | 173★ `thiago-sydow/controle-de-ponto` | **No licence**, dead since 2022-02-09 |
| `folha de pagamento` | 1,604 | 20★ `thiagosantos/bradesco-cnab240` (MIT) | A CNAB240 bank-file library, not payroll |
| `registro jornada laboral` | 48 | 5★ `aloji/ControlHorario` | **No licence**, dead since 2020-02-11 |
| `fichaje empleados` | 79 | 2★ | Nothing maintained and licensed |

`odoo-brazil-hr` exists but is **AGPL-3.0 and dead since 2019-05-10**. The best-licensed LATAM-facing
artefacts in the plane are the Spanish-language `openjornada` trio (AGPL-3.0, 2026-11-20) written for
Spain's regime, not for any LATAM jurisdiction.

**The opportunity, stated precisely.** There is **no open-source starting point for LATAM working-time
compliance**, so this is product development, not integration (Pattern 49). The deliverable clients buy is
the **labour cost delta**: how much more staffing the same trading hours require under 42 hours and a 5x2
rest pattern, store by store. Build it as one roster model with four statutory projections —
`timefold-solver` (Apache-2.0) for the roster, country rules as declarative data per Pattern 13 step 3.

**Standing verification rule, now reached in three consecutive retail compliance planes:** quote no
percentage, threshold or effective date in this plane without reading the **Diário Oficial da União**,
**Diario Oficial** or **DOF**. Pass 8 reached this verdict on ANVISA and NOM-051, pass 10 on EPR
percentages across three of four regions, and pass 11 reaches it again on working hours. Treat it as a
property of LATAM retail compliance intel, not a caveat.

**Adjacent LATAM market context from the same pass:** the Adyen Retail Report 2026 puts Mexican consumers
using AI assistants while shopping at **42%, up from 15%** a year earlier; a Google Cloud/R-GA "Retail
Garage 2026" study found **80% of major LATAM e-commerce platforms show critical deficiencies** in
technical performance and AI adoption. No concrete LATAM AI regulation for retail surfaced in the regional
leg — **declared gap**: national AI and data-protection rules for Mexico, Brazil and Chile were not
searched this pass.
#### Added 2026-12-01 (pass 12) — the storefront accessibility plane: the weakest mandate, and the best commercial angle anyway

**LATAM has the thinnest accessibility obligation of the four regions — and, because of a measurement
coincidence, the most sellable version of this plane.**

| Market | Instrument | Scope | Enforcement shape |
|---|---|---|---|
| 🇧🇷 **Brazil** | **LBI — Lei 13.146/2015, Art. 63** | Government bodies **and companies with headquarters or a commercial presence in Brazil** | **Civil public actions** (*ação civil pública*), fines via the **Ministério Público**, and private **moral-damages** suits |
| 🇧🇷 Brazil (gov) | **eMAG** | Government sites | Administrative |
| 🇲🇽 **Mexico** | **No comprehensive web accessibility law.** General Law for Inclusion of Persons with Disabilities (CONADIS) | Telecom sector law requires **WCAG AA** *in that sector only* | Weak for retail e-commerce |
| 🇨🇱 Chile | **Law 20.422** | **Government bodies only** | Nothing located for private e-commerce |

**Brazil is the only real exposure, and it reaches foreign sellers.** LBI Art. 63 attaches to companies with
a Brazilian commercial presence, so a US or EMEA retailer selling into Brazil inherits it. The benchmark is
not named in the statute — it refers to internationally adopted best practice — with **WCAG 2.0 AA**
commonly cited and counsel reportedly trending to **2.1 AA**. One vendor source claims **under 1% of
Brazil's ~20 million websites comply**; treat the figure as indicative of direction only.

**🟢 The commercial angle, and it is the strongest in this pass.** Two independent measurements of LATAM
e-commerce front-ends:

- This KB's **pass-1 scan of 75 LATAM e-commerce sites**: agents **can browse but cannot buy**.
- A **Google Cloud / R/GA** study: **80% of major LATAM e-commerce platforms show critical deficiencies in
  technical performance and AI adoption.**

**These are the same defect measured twice.** Unlabelled controls, state conveyed only by colour or
position, flows that cannot be driven from a keyboard, forms whose errors are announced nowhere — that is
simultaneously what blocks a screen reader and what blocks a purchasing agent. Semantic, labelled,
keyboard-operable markup is the shared prerequisite.

**So in LATAM, do not lead with compliance — lead with agent-readiness and deliver accessibility as the
same engineering work** (Pattern 54). The demand signal is there: Adyen reports **42% of Mexican consumers
now use AI assistants when shopping, up from 15% a year earlier**, and **38%** of LATAM companies have
implemented GenAI while only **23%** report measurable economic value. The gap between adoption and value
is a front-end execution gap, and this plane is how you close it.

**Where the region is genuinely ahead.** This KB already records LATAM as **ahead** on the store/fiscal
plane (pass 2) — mandatory electronic invoicing produced real national tooling. **Accessibility is the
inverse**: no fiscal driver, no deadline, no regulator with a fine schedule, and correspondingly no
tooling. `european accessibility act` returns 60 repositories; the equivalent LATAM query space is empty.
**The lever here is commercial (conversion, agent-readiness, reaching ~15% of the population), not
regulatory**, and a pitch built on legal risk will not land outside Brazil.

**Honest statement of this region's limits.** This is the weakest-sourced region in this pass. **ABNT NBR
17060** — Brazil's accessibility standard, which would be the natural conformance target — **could not be
confirmed at all**: the searches run returned nothing on its status, content or legal weight, and it is
therefore recorded here as an open question rather than as a requirement. Nothing was located on
**Argentina, Colombia or Peru**, and Chile's position beyond government bodies is unknown. Mexico's lack of
a comprehensive web accessibility law comes from a single vendor source. **Any Brazilian engagement needs
local counsel on LBI Art. 63 scope and on whether NBR 17060 is referenced in practice** — do not quote a
standard this KB has not verified.


#### Added 2026-12-01 (pass 13) — the age-restricted sales plane: the duty is in force, the standard is not yet written, and the best duty-layer code in the world is Brazilian

**⚠️ Source grade: SECONDARY.** `www.planalto.gov.br` returns HTTP 000 through this environment's proxy;
neither Lei 15.211/2025 nor Decree 12.880/2026 was read first-hand. Dates, thresholds and penalties come
from law-firm and compliance-vendor briefings.

**Brazil's ECA Digital is the most consequential age-assurance instrument outside the EU, and it is
already enforceable.**

- **Lei 15.211/2025 ("ECA Digital") — grace period ended 2026-03-17**, from which date it is fully in
  force. **Decree 12.880/2026** carries the implementation rules.
- **Self-declaration of age is expressly prohibited.** "Reliable age-verification mechanisms" are
  required. This is a stronger statement than the EU's and than any US statute: it rules out the control
  most retailers currently ship.
- **Scope is by likelihood, not by intent.** Services that minors are merely *likely to use* are covered,
  assessed on probability of use, attractiveness to children, ease of access and associated risk. The law
  applies **by market**, so a foreign retailer with Brazilian minor users is in scope.
- **Penalties: up to 10% of the group's revenue in Brazil, capped at BRL 50 million per violation.**
- ⚠️ **The standard does not exist yet: ANPD's technical standards are pending.** The duty is live and
  the conformance artefact is unwritten.
- **The decree also bars using age-verification data for any other purpose** — and for a retailer that is
  the operative constraint, because the commercially tempting move (reuse the verified age or identity
  signal for segmentation, personalisation or marketing) **is specifically prohibited.** Design the age
  check as a **sealed decision**, not as an attribute that flows into the customer profile.
- The decree additionally brings **transparency obligations for generative-AI providers** and
  **algorithmic risk assessments** — which is why this instrument reaches retail AI programmes that have
  nothing to do with age gates.
- **Colombia: Ley 2489** is a parallel age-verification law. Not examined in detail this pass.
- Brazil's general AI bill (**PL 2.338/2023**) remains **pending**.

#### Added 2026-12-02 (pass 14) — the fiscal till plane: the region that holds the cleanest control in the fleet's record, and a correction to this KB

**LATAM is the best-supplied region on this plane, and it also contains the single most decisive piece of
evidence the fleet has produced on the licence/supply question.**

**Argentina is a within-country control, and it is cleaner than any cross-border comparison.** An Argentine
retailer may discharge the *same* obligation to document a retail sale by either of two legally recognised
routes: a **certified `controlador fiscal`** device, or **electronic invoicing through the ARCA/AFIP web
service**. Same country, same tax authority, same duty, same buyers, same developer population — demand is
held constant by construction, and only the gate differs.

| Route, same obligation, same country | Gate | Open-source supply, measured 2026-12-02 |
|---|---|---|
| `controlador fiscal` | **Certified hardware device** | `controlador fiscal` → **3 repos, all 0★, none relevant** (they are Brazilian *controladoria* accounting documents — a Spanish/Portuguese false friend). Effectively **zero**. |
| ARCA / AFIP web service | Web-service **credential**; merchant signs | [Lanuti-Franco/facturador-ARCA](https://github.com/Lanuti-Franco/facturador-ARCA) **MIT** (1070 B, `227e6b474e72`) 172★ · [LcsGrz/arcli](https://github.com/LcsGrz/arcli) **MIT** (1063 B, `cccec0453a76`) 128★ push **2026-12-02** · [LaPyme/facturas](https://github.com/LaPyme/facturas) **Apache-2.0** (11357 B, `c71d239df917`) 114★ push 2026-11-30 · [alandaitch/afip-facturacion](https://github.com/alandaitch/afip-facturacion) **MIT** (1068 B) 52★ |

Three of those four were pushed within three days of this pass. **Legacy hardware-gated route: zero.
Credential-gated route: 466 stars and active development.** One jurisdiction, one duty, two gates, opposite
outcomes.

**Brazil repeats the experiment on its own territory.** **NFC-e** — the consumer electronic receipt, issued
under the merchant's own certificate — supports a large permissive ecosystem:
[Samuel-Oliveira/Java_NFe](https://github.com/Samuel-Oliveira/Java_NFe) **MIT** (1072 B, `3bf9a7d536f9`)
**774★**, pushed 2026-12-01, plus [lealhugui/node-dfe](https://github.com/lealhugui/node-dfe) MIT 259★ and
the LGPL-2.1 .NET family ([ZeusAutomacao/DFe.NET](https://github.com/ZeusAutomacao/DFe.NET) 916★,
[Hercules-NET/ZeusFiscal](https://github.com/Hercules-NET/ZeusFiscal) 202★). **SAT CF-e** — São Paulo's
*certified hardware module* — supports almost nothing: `sat cfe` returns an unlicensed 5★ printer helper and a
2★ empty repo. Same country, same state tax authority, hardware versus certificate.

**Peru and Chile fill in the credential pattern.** Peru's SUNAT route yields
[thegreenter/xml](https://github.com/thegreenter/xml) (**MIT**, 1073 B, `99f0745222da`) and a Rust SDK,
[alvarez25leo/cpeforge](https://github.com/alvarez25leo/cpeforge) (MIT, 8★).

#### ✅ Correction to Pattern 10 — Chile's "there is no third option" was wrong

Pattern 10 states that Chile offers only AGPL (`LibreDTE`) or a hosted third-party dependency, citing
`factura electronica DTE SII stars:>=20` → 0, and concludes *"There is no third option as of 2026-11-22."*

**The query was run honestly — reproduced this pass, it still returns 0.** The conclusion is still wrong, and
two compounding instrument errors caused it:

1. **The star floor cut the answer.** [Winexnix/certificacion-core](https://github.com/Winexnix/certificacion-core)
   has **18★**; the filter demanded 20. Off by two.
2. **The wrong word was searched.** In Chile a *factura* is the **B2B** invoice; a **boleta** is the **B2C
   retail receipt**. On a retail plane, the KB searched the business-to-business term. `boleta electronica SII`
   returns **23 repos**.

`Winexnix/certificacion-core` is **Apache-2.0** (11358 B, `cfc7749b96f6`, read as bytes) and does exactly the
job Pattern 10 said was unavailable permissively: electronic signature, **TED/CAF stamping**, folio requests,
the SII certification set and compliance declaration, with SOAP for certification and REST for production, for
boleta types 39/41. Pushed 2026-09-30. Two caveats for the SOW: the Apache-2.0 **`NOTICE` must be retained**
(the author asks for credit explicitly), and the README declares *"mantenimiento cerrado"* — only the author
merges to `main`, making this a **bus-factor-1 dependency**. Vendor it; plan to maintain the fork.
[dbenaventep/sii-chile-cert](https://github.com/dbenaventep/sii-chile-cert) (MIT, 10★) documents the
certification path alongside it.

**Lesson for the fleet, and it is an instrument lesson, not a Chile lesson.** A star floor is a noise filter
that silently becomes a correctness filter: on a plane where the whole national ecosystem is one 18★ library,
`stars:>=20` does not reduce noise, it deletes the finding. And **vocabulary must match the plane** — the
retail word was `boleta`, and the KB searched the wholesale word. Both errors are reproducible and both are
cheap to avoid.

#### Added 2026-12-02 (pass 15) — the landed-cost plane: the only region that moved the other way, and the cleanest commercial case in this KB

**★★★ The finding of this pass, and it is a controlled contrast.** In 2026 the EU abolished its low-value duty
exemption and the US suspended its own. **Brazil went the opposite way.** Secondary sources — including the
Senate's own news service, the most authoritative of those returned — report that the 20% federal import tax on
cross-border purchases **under US$50 was zeroed** by Ministry of Finance ordinance on **12 May 2026** and made
permanent by **Lei 15.502**, reportedly sanctioned **10 September 2026**. ICMS of **17–20%** still applies.
*`senado.leg.br` and `planalto.gov.br` both returned **HTTP 000**; the statute was not read.*

Same instrument, same year, three large consumer markets, **opposite directions**. The variable is not the
technology and not the tax theory — it is domestic retail politics. That makes "de minimis is ending
everywhere" a **false generalisation**, and a studio that repeats it to a Brazilian client is wrong on the
central fact.

**★★★ And the gate did not disappear — it changed from a prohibition into a price.** The 0% rate is reported to
apply **only to sellers certified under Remessa Conforme**, and only to individuals buying for personal use.
Outside the programme the 60% rate applies without the US$30 deduction.

**This is a gate species this KB has not recorded before, and it is the most commercially tractable one in the
catalogue.** Every gate found on the fiscal-till plane (pass 14) decided whether an open-source component could
*legally exist*: certified device, state credential, reporting API. This gate forbids nothing. It sets a **rate**:

| Same parcel, same country, same week | Duty rate |
|---|---|
| Seller **certified** under Remessa Conforme | **0%** federal import tax (ICMS 17–20% still due) |
| Seller **not** certified | **60%**, with no US$30 deduction |

A **60-point spread on an identical transaction, decided entirely by the seller's enrolment status.** Nothing
needs to be built, certified or licensed — enrolment is an application, data-quality work and a sustained
reporting obligation. **That is a project a studio can deliver end to end**, and the business case writes
itself in one line. Contrast with pass 14's certified-device jurisdictions, where the honest advice was "do not
budget to build it."

**⚠️ Unresolved, and it is the number a client will ask for first.** The **US$50–3,000 band is disputed between
sources**: Forbes and Serasa describe **60% with a US$30 deduction still in force**, while a tax consultancy
reports the approved text **cut the band to "up to 30%"** with the Ministry of Finance setting the effective
rate. **Do not quote a figure for this band without confirming it.** The under-US$50 band is the better-sourced
of the two.

**The open-source artefact for this region, and it is the only one of its kind.**
[e-ibarra/landed-cost](https://github.com/e-ibarra/landed-cost) — **MIT** (1080 B, `27daac862323`), 18 files,
pushed 2026-10-29 — models the **Argentine** import chain: customs value, duty, **and the VAT / income-tax /
gross-income *percepciones*** that make LATAM landed cost structurally different from EU or US landed cost,
plus an Incoterms 2020 explorer, in Spanish and English. **It is the only landed-cost repo found anywhere that
models prepayment regimes rather than just duty**, and that is precisely the thing a generic calculator gets
wrong in this region: the *percepciones* are often a larger cash-flow item than the duty, and they are
recoverable, so treating them as cost overstates landed cost while ignoring them understates the cash required.

**⚠️ Correction to this KB's own framing, carried forward from the returns plane.** `intel/market.md:2295–2332`
and Pattern 10 state that in LATAM "the customs line, not consumer law, is what makes a return expensive", and
nominated a duty/landed-cost model as future work. That nomination is now **discharged**, and one part of the
earlier framing needs qualifying: it described Mexico, Argentina and Brazil's regimes as a cost problem. On the
**outbound** side the Brazilian regime is now, for certified sellers under US$50, a **0% federal** cost — so the
cost asymmetry between the forward and reverse flows has widened, and the reverse flow is now the expensive
direction by a larger margin than this KB previously recorded.

**What to sell in this region.**

1. **Remessa Conforme enrolment and the data quality it requires.** The 60-point spread is the entire business
   case. The work is product data, consistent valuation, and the sustained reporting the programme expects.
2. **The *percepciones*-aware landed-cost model.** Start from `e-ibarra/landed-cost`'s model (MIT, so usable),
   extend per country. Distinguish **recoverable prepayments from true cost** — the distinction most tools miss
   and the one that changes the pricing decision.
3. **Do not sell fiscalisation and classification as one engagement.** Pass 14's plane (the till) and this one
   (the border) have different gates, different suppliers and different buyers inside the client.

**Adoption context (vendor sources).** Adyen's Retail Report 2026 finds **42% of Mexican consumers use AI
assistants when shopping, up from 15%** a year earlier. A Google Cloud / R/GA study finds **80% of major LATAM
e-commerce platforms have critical deficiencies** in technical performance and AI adoption, and **38% of LATAM
companies have implemented generative AI while only 23% generate measurable economic value** — the
adoption/readiness gap this KB has tracked since pass 2, now quantified on both sides. Euromonitor projects
Mexican retail sales **+40% over five years**, about 15 points above the LATAM average.
**No LATAM retail-specific AI regulation was located this pass.**

#### Added 2026-12-02 (pass 16) — the stored-value plane: the approved-list gate returns, and this time it punishes the buyer

**The finding that makes this region structurally different.** On the other three regions' stored-value plane,
the obligation lands on the **issuer**: notify a regulator, hold a deposit, remit to a state. In Mexico the
decisive gate is an **authorised-issuer list**, and the sanction for using an unlisted issuer lands on the
**purchasing employer's tax deduction**. The card is not unlawful. It is merely **non-deductible** — which is
a worse outcome for the client than for the vendor, and it inverts who in the deal cares about compliance.

**Mexico — the SAT runs the list, publishes the failures, and can revoke.** Mexican grocery-voucher cards
(`monederos electrónicos de vales de despensa`) are only effective for their tax purpose when issued by an
issuer the **SAT** has authorised. Measured features of that regime:

- The SAT maintains a public **padrón de emisores de monederos electrónicos de vales de despensa autorizados**,
  with each entry carrying the issuer's RFC, fiscal address and website. Named entries seen include
  **Edenred México**, **Operadora Futurama (Pluxee)** and **Ocsi Soluciones (Soriana)**.
- It maintains a **second, separate list of issuers that did not renew** their authorisation — publication of
  non-renewals is required by RMF rule **3.3.1.22**. Named entries seen include *Súper San Francisco de Asís*
  and *Intec Medios de Pago*.
- Issuer requirements, including a risk-management process and a sample card showing the trade and issuer
  names, are set in **Anexo 10 of the RMF 2026** (published 9 January 2026).
- The SAT may **revoke** an authorisation for breaching its terms or Anexo 10 — including for changes to the
  **contract template, trade name or product modalities** — and issuers must permit SAT verification on site
  or remotely, and publish their affiliated-merchant list on their website. Cards already delivered to
  beneficiaries during the authorised period remain usable until the balance is exhausted.

⇒ **This is the certification/approved-list gate species the fleet first recorded in media pass 71 (the DPP
device list), reproduced in retail — with two differences that matter.** First, the list is maintained by a
**tax authority**, not a buyer consortium, so it *can* be entered by meeting published requirements. Second,
**the penalty is fiscal and falls on the buyer.** A studio's integration work is therefore sellable to the
*employer* as deduction protection, not only to the issuer as compliance.

**Brazil — the regime is being rebuilt around activity, not institutional label.** A Q2 2026 market databook
reports **Resolution BCB 494** tightening prepaid issuance and requiring **legacy e-money issuers not yet
authorised to apply in May 2026**, as part of a shift in the Central Bank's approach toward **the activities
and risks involved rather than an institution's legal label** — which is precisely the kind of change that
pulls a retailer's own gift-card programme inside a perimeter it was previously outside. **Resolution 521**
(November 2025, in force February 2026) places certain virtual-asset transfers under the foreign-exchange
framework. Separately, Brazil's **PAT** meal/food voucher programme (`vale-refeição`/`vale-alimentação`) faces
a **full interoperability deadline around November 2026** — adjacent to gift cards, and the single largest
stored-value interoperability event in the region.

**Open-source supply for the LATAM duty.** Zero. No artefact found that integrates a SAT-authorised
`monedero electrónico`, checks an issuer against the padrón, or implements BCB 494 authorisation status.
**This region has the clearest, most machine-readable gate on the entire plane — two published lists — and
nothing open reads them.** That asymmetry is the opportunity.

**What to sell in this region.**

1. **A padrón checker, and sell it to the employer.** The authorised list and the non-renewed list are both
   published. A dated check of "is our voucher issuer currently authorised, and has it appeared on the
   non-renewal list" is small to build, directly protects a tax deduction, and nothing open does it. Note the
   revocation triggers are **contract-template and trade-name changes** — i.e. events a client would not
   otherwise treat as compliance-relevant.
2. **Issuer-switch readiness.** Because non-renewal is published and revocation is possible mid-year, the
   valuable artefact is the ability to **switch issuer without breaking the benefit** — cards already
   delivered stay usable, so the migration is tractable if it was designed for.
3. **PAT interoperability work in Brazil**, on a deadline that is weeks away at the time of writing.
4. **The ledger underneath, once.** Mexico's list gate, Brazil's authorisation perimeter and both countries'
   reporting all read the same balances. Build Pattern 67's ledger once per client, not once per country.

**Adoption context (vendor sources, directional).** The Adyen Retail Report 2026 puts Mexican consumer use of
AI assistants during purchasing at **42%**, up from **15%** a year earlier — the sharpest regional adoption
jump in this KB's record. A Google Cloud and R/GA study found **80% of major Latin American e-commerce
platforms show critical deficiencies** in technical performance and AI adoption. Both figures are
industry-reported and unaudited.

**⚠️ Gaps and disputes declared.** The SAT material is the **best-sourced** item in this section — the padrón
and non-renewal pages and the Anexo 10 PDF are official SAT/`gob.mx` URLs — but **the live lists were not
retrieved and no issuer is asserted here as currently authorised**; one SAT page encountered was a cached
older version. Treat every named issuer as "seen in a snippet", not as verified current. Brazil is **weakly
sourced**: Resolution BCB 494 and the May 2026 application requirement come from a **paywalled market-report
description**, not from a BCB normative text, and the PAT November 2026 deadline is from a vendor blog —
**confirm all three before citing.** Claims found and deliberately **not** published: a 12-month minimum
validity and an R$5,000 per-card cap for Brazilian gift cards (single unverifiable source), and that Brazil
has no standardised national expiry rule (vendor source). **Argentina, Chile, Colombia and Peru were not
searched on this plane.** No loyalty-points or `milhas` regulation was located, and **CVM treatment was not
established.**

#### Opportunities, LATAM

1. **Start multi-country LATAM programmes in the credential jurisdictions, and say why.** Argentina, Brazil
   (NFC-e), Chile (boleta), Peru and Mexico (CFDI) are all credential-gated, so a fully permissive lawful till
   is achievable — this is the only region group where that is true. Avoid scoping São Paulo SAT CF-e or
   Argentine `controlador fiscal` work as though open components existed.
2. **Pattern 10 and Pattern 11 both need the revisions above before reuse.** The Chile guidance now has a
   permissive answer, and the `opensourcepos` till carries an **unmodifiable every-page footer** that is
   incompatible with white-label delivery (see `verticals/solutions.md`). Both are week-one conversations.
3. **The agent layer here is already the strongest in the world.** [DeHor-Labs/mcp-fiscal-brasil](https://github.com/DeHor-Labs/mcp-fiscal-brasil)
   (MIT, 450★) and [codespar/mcp-dev-latam](https://github.com/codespar/mcp-dev-latam) (MIT, 278★) mean a
   LATAM fiscal agent engagement starts from working multi-country tooling rather than from scratch —
   a genuine regional advantage worth stating in a pitch.

**Adoption context (secondary sources).** The Adyen Retail Report 2026 is cited for **42% of Mexican
consumers using AI assistants when shopping, up from 15% a year earlier**; a separate figure holds that **38%
of Latin American companies have implemented generative AI but only 23% generate measurable economic value**.
A Google Cloud / R/GA study reports **80% of major LATAM e-commerce platforms showing critical technical and
AI-adoption deficiencies**. All vendor-published. **⚠️ No LATAM AI regulation specific to retail was located
this pass**; Brazil's general AI bill **PL 2.338/2023** remains pending, as recorded elsewhere in this file.


#### Added 2026-12-02 (pass 17) — the legal-metrology plane: the region with the clearest regulator signal, and the one this KB can read least

**Brazil has the best-documented regime in the region, and INMETRO is unusually explicit about the two-step gate.** From INMETRO's own published material (reached via search summaries only — see the access limit below):

- **Portaria Inmetro nº 157/2022** is the technical and metrological regulation (**RTM**) for **non-automatic weighing instruments**, applying to all such instruments according to intended use.
- Model approval is granted as a **Portaria de Aprovação de Modelo (PAM)**, and INMETRO states plainly that a PAM approves **the model, not each unit manufactured** — the same two-gate structure as NTEP, stated more clearly by the regulator than by most.
- **Imported** non-automatic weighing instruments must have the model approved by **INMETRO (Dimel)**, with an INMETRO clearance document required for entry.
- The **2026–2027 legal metrology regulatory agenda** was approved by **Portaria nº 246 de 2026-04-22**; a search snippet indicates it includes a project concerning scale integration, **which could not be confirmed** and is not relied on here.

**★ The regulator signal that defines the regional opportunity.** INMETRO published a 2026 notice warning that **scales sold over the internet may be irregular for commercial use** — its regional office reporting that instruments without a PAM are frequently found in commercial service, *especially when bought online*. Pair that with India's listing-declaration regime above and a cross-regional pattern appears that NA and EMEA do not share: **Brazil and India police the online sale and listing of the instrument, not merely its use in the shop.** For a marketplace client, that is a catalogue-integrity problem with a regulator already naming it — and it is **not device-gated**, so it is open work.

**Mexico: declared gap.** A targeted search for **NOM-010-SCFI** and **PROFECO**'s enforcement role for básculas **returned nothing usable** — zero relevant results in the same query that returned substantial Brazilian material. Mexico operates a NOM-based metrology regime with PROFECO consumer enforcement, but **this KB cannot currently state its instrument-approval requirements** and no engagement should be scoped on the assumption that it mirrors Brazil's. **This is the single most valuable LATAM research target for the next pass of this plane.**

**AI-regulation context (secondary, and the sources conflict).** **Peru** has the region's **first enacted** AI law. **Brazil's PL 2338/2023** cleared the Senate in December 2024 and still awaits Chamber approval — one source suggests it may slip to 2027, while another describes a Brazilian "AI Legal Framework (2024)" as already in place; **that conflict is unresolved and the bill should be treated as pending**, consistent with what this file records elsewhere. **Mexico's** proposed federal AI law remains under Senate discussion with passage expected in 2026, though another source states Mexico still lacks AI-specific legislation. **Chile** and **Colombia** (CONPES on AI) have sectoral frameworks moving at different speeds.

**Adoption (secondary).** One regional survey ranks **retail and e-commerce second by sector adoption**, driven by personalisation, dynamic pricing, demand forecasting and service automation. The same report's claim that retailers with integrated AI see a **15–25% rise in average ticket** carries **no source in the report itself** and is therefore **not published here as a figure**. One regional AI market projection of **$18.4 Bn for 2026** comes from a low-quality source; note that an identically-valued figure appears in a North America-scoped report in the same search round, which is a strong indication of a copied number rather than two measurements. Two further sources were discounted outright: one contained an unfilled `[VERIFY]` placeholder where its growth figure should be, and one was roughly 1,000 days old.

**Opportunities, LATAM**

1. **Marketplace instrument-listing integrity (Brazil first)** — detect and flag listings offering weighing instruments for commercial use without a PAM reference, using the regulator's own published concern as the business case. Catalogue work, no device gate, and INMETRO has already said the problem exists.
2. **PAM-aware estate records for Brazilian chains** — model approval plus per-unit verification, including the import-clearance trail that NA and EMEA engagements do not need.
3. **Mexico scoping study before anything else** — a deliberately small, honestly-framed engagement: establish what NOM-010-SCFI and PROFECO actually require. This KB's inability to answer it is itself the sales argument, and the work is cheap relative to the risk of assuming.


#### Added 2026-12-02 (pass 18) — the recall & notification plane: a cross-border trigger that creates the obligation automatically

**The finding that distinguishes LATAM in this plane.** Brazil's regime does something none of the other regions
examined does: reporting indicates that a **voluntary recall conducted in another jurisdiction creates a
communication duty to Senacon** where the product was placed on the Brazilian market — **and that a recall must then
also be conducted in Brazil.**

**Why that matters more than a deadline.** A multinational retail client's **EU or US recall can create a Brazilian
obligation automatically**, with no separate decision, no local trigger event, and nothing on an org chart to
surface it. It is the kind of coupling that is discovered late and expensively. **A multi-jurisdiction recall
register that fires a Brazilian obligation check whenever any affiliate recalls anywhere is a small, concrete,
high-value build** — and it sits entirely on the preparation side of the wall.

**Who the regulator is depends on the product class.** The recall basis sits in the Consumer Defence Code (CDC),
with procedure set by **Senacon** or another competent authority; **Anvisa** handles medicines and sanitary products
— and did so in practice in **May 2026**, ordering a recall of batches of Ypê cleaning products. A client's recall
playbook that names only one regulator is wrong for part of its own catalogue.

**The clocks: sources disagree, and this KB will not resolve them.** Located this pass: **24 hours** to inform
Senacon that an investigation into a potentially hazardous product has begun; a general investigation window of
about **ten days**, extendable; and **two business days** from the decision to conduct a voluntary recall. The
documents range from 2019 to 2024 and describe different trigger events, which may be why they appear
inconsistent — **but the reconciliation is not ours to publish. Confirm the current ordinance text before citing
any figure.**

**A precision note, recorded because it is already being cited loosely.** On **2026-11-30** Senacon ordered
**AliExpress and Alibaba** to take down advertisements for injector pens lacking proof of health-regulator
clearance. **That is an advertising takedown order, not a recall.** It is evidence that Senacon is active against
marketplaces right now — which is genuinely useful for timing a conversation — and it is not a recall precedent.

**The honest regional gap, stated because silence would look like coverage.** Searches for LATAM-specific
open-source recall tooling returned **nothing** — no repos, no regional forks, no Portuguese- or Spanish-language
projects in this plane. Beyond Brazil, **no material on Mexico's regime surfaced at all**: PROFECO did not appear in
any result this pass. **Mexico is not scoped**, and should not be quoted until someone reads the applicable NOM and
the Federal Consumer Protection Law provisions. Argentina, Chile and Colombia likewise returned nothing. **LATAM in
this plane is Brazil plus an unmeasured remainder**, and that is a finding, not an omission.

**Opportunities, LATAM**

1. **The cross-border recall trigger register** — the strongest LATAM-specific product in this pass. Watch every
   affiliate's recall actions worldwide; fire a Brazilian obligation check on each; track the Brazilian recall to
   completion. Nothing open does this, and the obligation is automatic.
2. **The regulator-routing layer** — resolve each SKU to Senacon or Anvisa by product class, since a single playbook
   is wrong for a mixed catalogue. Mechanical, and the kind of detail that earns trust in a first engagement.
3. **The marketplace screening build** — Senacon's November 2026 action against AliExpress and Alibaba establishes
   that marketplaces operating in Brazil are under active scrutiny. Screening listings against published
   enforcement is on the open read side and needs no standing.
4. **Clock-and-evidence tracking with the rule table left empty** — build the engine, take the deadlines from
   Brazilian counsel. Given four mutually inconsistent figures in the secondary literature, **shipping an empty
   configurable clock is the only defensible design.**


#### Environmental-claim substantiation plane — added 2026-12-03 (pass 22)

- **No country in the region was found to have a dedicated greenwashing statute in force.** All three
  markets examined enforce through **general consumer law** — which changes what a studio sells: there is no
  filing, no certification and no deadline, so the product is **evidence**, not compliance.
- **Brazil — the most developed framework, and it is self-regulatory.** **CONAR** updated **Article 36 and
  Annex "U"** of the Brazilian advertising self-regulation code on **3 August 2026**, adding a definition of
  greenwashing and **six principles** for environmental claims: *veracity, qualification, accuracy,
  pertinence, relevance, concreteness*. Claims must be backed by **verifiable data**, and superiority claims
  need adequate verifiable proof. The legal backstop is the **CDC** (consumer protection code), enforced by
  **Procon** and the **Ministério Público**. Retail cases have already been classified as greenwashing,
  including napkins sold under a **Carrefour** brand and own-brand tissue products. ⇒ A Brazilian engagement
  is a **CONAR-principles claim census** (Pattern 88) plus a dossier (Pattern 87); the six principles map
  almost one-to-one onto the dossier schema.
- **Chile — general law plus an active regulator and a pending bill.** No specific statute; **SERNAC** acts
  under **Ley 19.496** and requires brands to make available the **technical and scientific basis** for
  environmental claims — which is, in substance, a substantiation duty without a verification channel, the
  same shape as EMEA. SERNAC's sustainable-consumption circular addresses misleading environmental
  advertising and durability, calling for specific claims such as "zero carbon footprint" or "100% recycled"
  to be evidence-backed. Reported penalties reach **9,000 UTM**. SERNAC signed a collaboration agreement with
  **Fundación Basura** in **March 2026**. A greenwashing bill is reported **advancing in the Senate** —
  **status unverified against the Senate record.**
- **Mexico — no specific law, and two live reform initiatives.** **Profeco** enforces misleading
  environmental advertising under the **LFPC**. Initiatives from **October 2025** and **February 2026** would
  give Profeco and **Semarnat** explicit powers to verify and sanction unsupported environmental claims;
  **their status is unconfirmed against SIL/Gaceta** and must be checked before being quoted. Profeco audits
  have reportedly sanctioned products for misleading claims (secondary source only).
- **Regional AI context that favours this plane:** retail and e-commerce rank **second** among LATAM sectors
  for AI adoption behind financial services, with **Mercado Libre** cited for AI in dynamic pricing, search
  and customer service, and **WhatsApp commerce** a primary channel. A claim checker operating on catalogue
  and copy avoids the two barriers most often cited for the region — **USD-priced tooling against devalued
  currencies** and **regulatory uncertainty** — because it needs no licensed dataset and no filing.
- **Also relevant to the evidence product:** Brazil's **CADE** opened an investigation in late 2024 into
  algorithmic pricing software in fuel retail. An algorithm that sets a *price* and an algorithm that asserts
  a *claim* attract the same institutional reflex here; keep the human signature on both.
- **Declared gap:** **no greenwashing framework, enforcement action or tooling was located for Argentina,
  Colombia or Peru.** Searched and not found — unknowns, not absences.
#### Added 2026-12-04 (pass 24) — the occupancy & percentage-rent plane: ahead of its narrative for the SEVENTH consecutive retail pass, and holder of the only engine on the plane that wires a live central-bank rate

**Brazil is the best-equipped market on this plane in any region**, on four independent counts: a statute
written specifically for shopping centres, a measured occupancy ratio to size against, a permissive
local-GAAP engine to extend, and a court posture that makes an evidence trail worth paying for.

- **Statutory basis specific to the channel: Lei 8.245/1991 (Lei do Inquilinato), art. 54.** Shopping-centre
  leases are governed by the conditions freely agreed between the parties — the statute explicitly privileges
  the contract. ⚠️ **The text of art. 54 was NOT read on Planalto this pass.**
- **Structure:** **aluguel mínimo** (a guaranteed floor) plus **aluguel percentual** levied on the store's
  monthly **faturamento**. Reported rates: one source gives **7%** as the rule of thumb, another **5%–10%**
  depending on segment and the tenant's bargaining power. **Publish as a range with the scope named — not as
  a number.** Audit clauses verifying the veracity of reported sales are described as standard practice.
- ⚖️ **The STJ takes a restrictive position on aluguel percentual**, and in an **ação revisional** the
  provisional rent may not be set below **80% of the rent in force**. ⚠️ **No STJ decision was read directly;
  this is from practitioner commentary.** It matters commercially: a restrictive court raises the value of a
  defensible, reproducible sales trail on both sides of the table.
- 📊 **The only measured occupancy-cost ratio located in ANY region this pass is Brazilian.** A **Group
  Software 2026** study reports that **rent + condomínio + fundo de promoção together consume 13.3% of
  faturamento** on average for shopping-centre operations. This is the one number on the plane that can size
  an engagement, and it is LATAM-origin.
- ★ **CPC 06 is Brazil's IFRS 16 convergence, and it carries the most interesting engine on the plane.**
  `SimplesficaErp/demonstracoes-cpc06-skill` (**MIT**, 599-line Python, last commit 2026-07-17) **fetches the
  discount rate live from BACEN SGS — series 4390 (Selic accumulated 12 months) and series 432 (Selic
  target) — with a 15.00% offline fallback that it labels `PADRÃO (offline)`.** The incremental borrowing
  rate is the hardest single input in lease accounting, and **this is the only repository in the entire census
  that sources it automatically from a central bank.** Verified in the source, not from the README.
  Teaching material also exists: `professormoreiracontabilidade-rgb/cpc06_arrendamento_q1` and `_q2`
  (**no licence**).
- ⚠️ **It does not handle aluguel percentual — measured, not assumed.** A grep across the clone for
  `aluguel variável` / `faturamento` / `percentual` returns **nothing**. The Brazilian engine splits exactly
  where every other engine on the plane splits: it computes the fixed liability and omits the retail number.
- **Opportunity:** Brazil is the one market where all four pieces are present at once — extend the permissive
  CPC 06 engine with a clause model and a turnover ledger, size the engagement against the 13.3% ratio, and
  sell the evidence trail into a restrictive-court environment. See Patterns 93 and 94.
- **Declared gaps, and they are wide:** **Mexico, Argentina, Chile, Colombia and Peru shopping-centre lease
  regimes were NOT located.** This pass searched Brazil-first and did not reach them — that is a coverage
  limit of the search, **not** a finding of low activity, and the previous six retail passes have each shown
  this region to be further along than its narrative. `filipegoncmartins/Retail-Occupancy-Cost` (**no
  licence**, last commit 2025-01-21) is the only other LATAM-adjacent slug found and it carries **no
  description and no licence**. Lei 8.245 art. 54 and the STJ decisions remain unread.

### The finding that inverts this plane's regional hierarchy

**The only multi-regime age-assurance *duty* layer that exists anywhere is Brazilian-authored, MIT, and
was pushed on the day of measurement.** [jeffersongoncalves](https://github.com/jeffersongoncalves) has
published nine repositories — five Laravel packages plus four Filament admin plugins — modelling **ECA
Digital (BR)**, **GDPR Art. 8 (EU)**, **CCPA/CPRA minors (US-CA)**, **US state privacy law** and
**Quebec Law 25**. All MIT, all byte-identical licence files (1,083 B `8921b0d6704e`), all pushed
2026-12-01:

| Repo | Regime | ★ |
|---|---|---|
| [laravel-lgpd-minors](https://github.com/jeffersongoncalves/laravel-lgpd-minors) + [filament-lgpd-minors](https://github.com/jeffersongoncalves/filament-lgpd-minors) | **ECA Digital** — age-assurance *results*, guardian links to 16, suspension handling | 1★ |
| [laravel-gdpr-children](https://github.com/jeffersongoncalves/laravel-gdpr-children) | GDPR Art. 8, **member-state consent ages as data** | 2★ |
| [laravel-us-privacy-minors](https://github.com/jeffersongoncalves/laravel-us-privacy-minors) | US state privacy law | 1★ |
| [laravel-ccpa-minors](https://github.com/jeffersongoncalves/laravel-ccpa-minors) | CCPA/CPRA: no sale/share under 16 without opt-in | 1★ |
| [laravel-quebec-minors](https://github.com/jeffersongoncalves/laravel-quebec-minors) | Quebec Law 25, ss. 4.1 and 14 | 1★ |

**Note the design choice in the descriptions: "age assurance *results*", "age checks as results only".**
That is precisely the ECA Digital data-minimisation constraint expressed in a schema — store the
**decision**, never the underlying identity. One independent author has encoded the Brazilian decree's
hardest requirement correctly while every commerce platform on earth has encoded none of it.

**Why this matters for LATAM positioning.** This is the **inverse** of the shape this KB and the wider
fleet keep recording, where LATAM is the under-served region reading EMEA's artefacts second-hand. Here
**LATAM has the strongest permissive duty layer and EMEA has the strongest cryptographic substrate.** A
Brazilian engagement can start from Brazilian code. The composition that follows — Apache-2.0 EU
verification mechanics under an MIT Brazilian duty model — is written up as **Pattern 59**.

**Honest statement of this region's limits.** Lei 15.211/2025 and Decree 12.880/2026 were **not** read
primary. The 10%/BRL 50 m penalty structure is single-sourced. **ANPD's pending technical standard is the
single largest open question in this block** — until it publishes, no one can state what "reliable" means,
and any fixed-architecture commitment to a Brazilian client before then is a risk the client should be
told about explicitly. Nothing was located for **Mexico, Chile, Argentina or Peru**; **Colombia's Ley
2489 is named but unexamined.** The nine Laravel/Filament packages are **1–2★ and single-author** — real,
permissive and correct-looking, but carrying no adoption and no third-party review. **Read the code before
depending on it.**


#### Added 2026-12-02 (pass 19) — the in-store loss plane: the region whose rulebook changed the day before this measurement, and the one with the least tooling

**★ Chile's commencement date is *now*, and it is contested as of this measurement.** **Ley 21.719** was published
**2024-12-13** and, under its *artículo primero transitorio*, enters into force **2026-12-01** — **the day before
this pass ran.** It creates the **Agencia de Protección de Datos Personales** as an autonomous public-law body and
treats **biometric data as sensitive** (arts. 16 bis / 16 ter), naming the fingerprint as its explicit example.
⚠️ **A postponement bill (boletín 18.623-07) before the Senate would move the date to 2027-12-01** and expand the
Agency's Council from three to five members; until it is approved and published, **the legally operative date
remains 2026-12-01**. Reported sanctions reach **20,000 UTM** for the gravest infringements, and **60,000 UTM** for
recidivism **per a single source only**. ⚠️ **Every Chilean figure here comes from commercial compliance blogs, not
from the official text; verify in Ley Chile/BCN and the Senate bulletin before quoting any of it to a client.**
Practical consequence: **a Chilean retailer running in-store cameras may have crossed into a new regime 24 hours
ago, while a bill that would undo that is live.** That is an advisory engagement available this week and not next
year.

**Brazil has graded this exact processing as high-risk, and the binding rules are still unwritten.** The ANPD
became an **agency** under **Law 15.352 of 2026-02-25** (acronym retained, linked to the Ministry of Justice and
Public Security). In **Technical Note 5/2025** it stated that **biometric enrolment and facial-recognition
identification are high-risk processing requiring a RIPD** (impact report) — the Brazilian equivalent of the
artefact Mercadona was fined for getting wrong. Its biometrics consultation drew **1,594 contributions from 88
participants**, with reported consensus on some points and deep division on **consent, AI training, and facial
recognition in public spaces**; notably, **many submissions favoured biometrics for fraud prevention** — the retail
argument. **The ANPD aims to finish the biometrics rules in 2026 and they are not published.** Biometric data sits
among its **2026–2027 priority enforcement themes**. Enforcement precedent exists and it is adjacent rather than
retail: in **February 2025 the ANPD opened proceedings against 23 football clubs** using facial recognition for
ticketing and stadium access, citing transparency failures and the handling of children's data — **the same two
failures the AEPD found at Mercadona.** ⚠️ **PL 2338/2023** (which would make the ANPD the primary AI regulator and
classifies facial recognition as high-risk) is **stalled**: one source reports it never reached a floor vote before
the October 2026 election, pushing it to 2027; another describes it as Senate-approved with the Chamber pending.
Unresolved.

**The rest of the region, measured honestly.** **Mexico, Colombia, Argentina, Peru: no retail FRT enforcement
action and no retail-specific biometric rule was located this pass.** Regional commentary characterises Colombia,
Uruguay, Chile and Brazil as having weaker frameworks than the EU AI Act — a *characterisation*, not a measurement,
and not something to repeat to a client. **No primary source was read for any LATAM instrument** (`intel/trends.md`
§8).

**★ The supply side is the thinnest of any region on this plane — and it inverts pass 10's finding.** On the
packaging-EPR plane, LATAM led in both regulation and tooling. Here the region is **moving fastest on the rulebook
and has essentially no local artefacts**: no Spanish- or Portuguese-language loss-prevention repo was found; the
one applied detector in the cluster written outside the English-speaking world is **Arabic-first**
(`youssoufahmad655-wq/Guardian-Eye`, MIT). **Every tool a LATAM retailer would deploy here is foreign, and the
rulebook it must satisfy is local and changing.** That gap is the engagement.

**Opportunities, in priority order.**
1. **Chile, this month: a commencement-readiness review** for in-store biometric processing under Ley 21.719, written
   to hold whether or not boletín 18.623-07 passes. The uncertainty is the reason to buy it, not a reason to wait.
2. **Brazil: the RIPD for camera analytics**, built to Technical Note 5/2025's high-risk classification, and
   designed so that the conclusion survives the ANPD's pending biometrics rules — i.e. **a non-identifying
   architecture (Pattern 76) whose RIPD does not depend on which way the consent question is resolved.**
3. **The football-club precedent is the sales artefact.** Twenty-three organisations in one sector were put under
   proceedings for transparency and children's-data failures in facial recognition. A retailer with cameras at the
   door has the same two exposures; the proceedings are public and the parallel is exact.
4. **Regional POS exception reporting**, for the same reason as every other region: no open supply, no biometric
   gate, and it works on data the retailer already owns in a market where camera analytics is about to get harder.
#### Added 2026-12-02 (pass 20) — the payment-acceptance plane: the region with a deadline twelve days out, and the clearest measured failure in this KB

**The dated, un-gated work is here, and it is immediate.** Banco de México's **Circular 9/2026**, published in the
**DOF on 2026-06-17**, requires SPEI participants — banks and indirect participants — to **standardise how mobile
transfers, DiMo, CoDi and QR payments are presented to customers**, with compliance by **2026-12-14**. That is
**twelve days after this measurement.** ⚠️ Secondary reporting; Banxico's own publication was not read
(`intel/trends.md` §10). A separate **bill** would let Banxico **require QR acceptance at POS terminals** and let
the finance ministry name sectors accepting only digital payments — **not enacted. Do not scope against it.**

**And the measured failure that should shape every pitch in this region.** Mexico's CoDi reported **21.8 million
validated accounts** at end-September 2025 — which had produced **17.8 million transactions in six years of
operation**. A later figure gives **23.2 million validated accounts, about 37% below a 37 million target**.
**There are more enrolled accounts than lifetime transactions.** Commentary attributes it to incentives: because
banks cannot charge fees, no institution other than Banxico has had reason to promote it.

⇒ **This is the cleanest enrolment-versus-use gap in this KB**, and it is the opposite of the error pass 19 warned
about: it is not a vendor's sample descriptor dressed as a market, it is two official-series counts that can be
divided by each other. **The lesson generalises past Mexico: a rail being mandated is not a rail being used, and
a retailer asked to accept one should be shown both numbers.** Adyen's 2026 figure that **42% of Mexican
consumers now use AI assistants when shopping (up from 15% a year earlier)** sits beside it — consumer-side
appetite running far ahead of rail-side habit.

**Brazil continues to move fastest and its rulebook is contradictory in sources.** Pix Automático (recurring
debit, launched June 2025) is reported at **R$1.2 bn monthly volume by June 2026** after a slow start;
**Resolução BCB 505/2025** made it the required mechanism for authorising and cancelling cross-bank automatic
debits; **IN BCB 746/2026** (published 2026-06-17, effective **2026-10-01**) lets customers raise or lower daily
limits and configure recurring charges; **Resolução BCB 587** tightens fraud-marking responsibility, exempts
institutions with **more than 500 000 active accounts** from mandatory Pix participation, and regulates hybrid
billing from **February 2027**. ⚠️ **Sources conflict on the salary-account start (October 2026 vs 2027-07-01)
and on whether Res. 587 took effect 2026-09-18.** Also: the central bank **dropped its plan to regulate "Pix
Parcelado" in December 2025 and barred the name** for financial institutions — permitted forms are reported as
*"Pix no crédito"* or *"Parcele no Pix"*. **That is a naming constraint a storefront can violate in a checkout
string**, which makes it unusually cheap to get wrong.

**Regional supply caveat.** A Google Cloud / R/GA 2026 study reports **80% of major LATAM e-commerce platforms
show critical deficiencies in technical performance and AI adoption** — stated as a weakness, but for a studio it
is the addressable population.

**Opportunities, in priority order.**
1. **The Circular 9/2026 presentation-conformance pass for Mexico.** A dated obligation, a defined surface
   (how DiMo/CoDi/QR appear to the customer), **no certificate, no listing, no card data** — and a deadline
   already inside the quarter. The smallest credible first engagement on this plane in any region.
2. **The checkout-string linter for Brazil.** Validates instalment and Pix naming against the barred-terminology
   rule, plus Pix Automático consent and limit semantics. Tiny build, real exposure, and it pairs with the
   price-plane work already in this KB.
3. **The rail-adoption instrument.** Publish enrolment *and* transaction counts per rail per market, so a
   retailer's acceptance roadmap is built on usage rather than on mandates. The CoDi numbers are the worked
   example.
4. **Agentic checkout on the permissive spine** (Pattern 79), aimed at the 80% of platforms reported deficient —
   and run through the acceptance-boundary diagram (Pattern 80) first, because card-present supply here is as
   gated as everywhere else.

#### Added 2026-12-02 (pass 21) — the food-benefit redemption plane in LATAM: the only region where regulation is prying the rails open

**Where the gate sits here: on the merchant's category.** Brazil's PAT splits the instrument by establishment type —
*vale-alimentação* (VA) for food retail, *vale-refeição* (VR) for restaurants — and the card must not cross. The
final stage of **Decreto nº 12.712/2025** took effect in **November 2026** and compels **interoperability**: a card
from any operator must work on **any enabled terminal**, with a reported **MDR cap of 3.6%**, an **interchange cap
of 2%**, and merchant settlement reported at **no more than 15 calendar days**.

**Why this is the most commercially actionable region on the plane.** Read against pass 20's payment-acceptance
findings, Brazil is the **only** jurisdiction here where a benefit instrument is being forced *toward*
interoperability by law rather than away from it. A mandated-interoperability event is a dated, compulsory,
country-specific integration with a published fee ceiling — which is precisely the engagement shape this KB has
repeatedly found clients cannot defer. **Globant's LATAM footprint is the natural advantage, and the deadline has
already passed, which makes the conversation remediation rather than planning.**

1. **The VA/VR acceptance and routing layer.** Terminal enablement, operator-agnostic routing, MDR and interchange
   reconciliation against the caps, and settlement-window monitoring against the reported 15-day rule. The
   regulation creates the work; the shops did not ask for it and mostly are not ready.
2. **The category-boundary engine — this region's analogue of the US APL problem.** The eligibility gate is on
   **merchant category**, not item, so the compliance question is "may this card be used *here*" rather than "may
   it buy *this*". That is a different and simpler data problem than the US one, and equally unoccupied.
3. **Acceptance-gap analytics.** Trade bodies report acceptance concentrated in greengrocers, bakeries, butchers
   and restaurants, and that part of the market still runs food-allowance cards **outside** the programme. Mapping
   where a client's cardholders cannot spend is a measurable, fundable deliverable.
4. **Algorithmic-pricing exposure, joined to this plane.** Brazil's CADE has investigated algorithmic pricing
   software in fuel retail. Any benefit-adjacent pricing or promotion engine should be scoped with that precedent
   named — and this KB's existing fiscalisation work is the natural companion sale.
5. **Where the regional AI budget is.** Retail/e-commerce is reported the second-largest AI adopter in the region,
   with dynamic pricing, demand forecasting, personalisation and AI-assisted merchandising standard at
   MercadoLibre, Falabella and Magazine Luiza; one source puts regional enterprise AI deployment at **47%** in
   2026. Brazil, Chile and Uruguay lead the ILIA index (CENIA/CEPAL). Barriers are real: USD-priced tooling against
   devalued currencies, fragmented rules (**716** AI-related instruments and proposals counted across 23
   countries/territories), and talent scarcity. **Peru has enacted the region's first AI law; Mexico's 2026
   reforms are reported as the first binding obligations.**

**What not to promise, and this list is load-bearing.** The **PAT effective date is disputed** (1 vs 7 November
2026) — confirm against the decree or the MTE. **Merchants are not obliged to accept** VR/VA; interoperability
compels operators, not shops, so do not scope a client as legally required to accept. **Portability between
operators was deferred**, not delivered. No government text was read for any of this. And **stated as an informed
gap**: no food-benefit retail tooling, open or otherwise, was located for **Mexico, Argentina, Colombia or Chile** —
the LATAM finding on this plane is **Brazil's alone**, and the others are unknowns rather than absences.


#### Added 2026-12-03 (pass 23) — the trade-funds plane: the enforcement already landed on the buyer, and it is the nearest-term remediation sale

**Sixth consecutive retail pass to find LATAM ahead of its narrative.** Mexico's competition authority
**COFECE** fined **Walmart de México** (communiqué **Cofece-50-2024**, dated **2024-12-16**) for illegal
conduct in the supply and distribution of food, beverages and household hygiene and cleaning goods. The
conduct found is squarely on this plane and is the most explicit buyer-side finding in any region:

> **retaliating against its suppliers — sanctioning them or terminating their contracts — because of their
> commercial relationships with other self-service chains.**

The resolution ordered Walmart to implement a **competition compliance programme** and appoint a
**senior-level compliance officer**. Press reporting puts the fine at **~MXN 100 million** with **10 years
of supervision**; Walmart de México publicly called the resolution "unbalanced and asymmetric". An earlier
2023 COFECE action had summoned a company over probable vertical price-fixing and other relative monopolistic
practices in the supply and distribution of consumer goods through self-service chains.

**Why this is the nearest-term commercial opportunity on the plane in any region:** the order is already
final, it names a compliance programme and a named officer as *remedies*, and a compliance programme for
supplier dealings is a build — policy, evidence trail, exception reporting over purchase and remittance
data. That is remediation with an existing trigger, not readiness for a future date.

⚠️ **Declared unresolved, and it must be checked before any client conversation.** Mexico has undergone
institutional reform of its competition authorities, and **I could not confirm from these results whether
COFECE remains the competent authority in late 2026 or whether its functions have transferred to another
body.** Confirm the authority before quoting the case. Relatedly, press reports from **April 2026** say the
Supreme Court upheld **art. 126(II) of the Ley Federal de Competencia Económica**, permitting daily fines on
companies that fail to produce information in monopolistic-practice investigations (reported as *Amparo en
Revisión 38/2026*) — **a journalistic source; the judgment was not read.**

**Chile — payment terms, and a scope caveat that matters.** **Ley 21.131** sets a general maximum payment
term of **30 calendar days** from receipt of the invoice, with longer terms only by exceptional written
agreement. **ChileCompra Directiva N° 23/2026** (February 2026) restates the 30-day obligation for public
buyers under art. 133 of the Reglamento and gives suppliers a complaints route (*Gestor de Reclamos por
Pago*) with a **5-business-day** response window.
⚠️ **That Directiva governs public procurement, not the retailer-supplier channel** — do not present it as a
grocery-supply rule. Ley 21.131 itself is general. A reported 2026 veto that removed a ban on agreed terms
beyond 30 days comes from a **low-authority blog and is unconfirmed**.

**Brazil, Argentina, Colombia — declared coverage gap, not low activity.** This pass found **no dated
2026–27 obligation and no tooling** for the retailer-supplier money relationship in Brazil (CADE),
Argentina or Colombia. Argentina surfaced only a **2019** legislative proposal for supermarket controls and
sanctions — historical, not current. A future retail pass must read CADE and the Colombian
*pago en plazos justos* regime directly rather than inferring from search summaries.

**Supply, measured: zero repositories of LATAM origin on this plane**, under any licence, alive or dead.


#### Added 2026-12-04 (pass 25) — the trader-traceability plane in LATAM: the tax register is the de facto identity gate, and it already works

⚠️ **Secondary sources only; no primary legal instrument read for any LATAM jurisdiction.**

**No LATAM analogue of DSA Art. 30 or the INFORM Consumers Act was located.** Searched in Spanish,
Portuguese and English for a marketplace seller-identity-verification duty in Brazil and Mexico; **the
instrument does not appear to exist.** Per the media-73 discipline, that is recorded as **a measured
negative, not as a research failure** — and it changes what should be sold here.

★ **BUT THE REGION HAS SOMETHING NO OTHER REGION ON THIS PLANE HAS: A UNIVERSAL, MANDATORY, STATE-ISSUED
BUSINESS TAX IDENTIFIER THAT MARKETPLACES ALREADY COLLECT AS A CONDITION OF TRADING.**

- **Brazil — CNPJ.** Reported as required by Amazon Brazil before a brand can register as a local seller.
  Seller notices describe identity documents being required under Brazilian rules, **though the notices do
  not name the legal instrument** — so the duty's *source* is unverified while its *practice* is evidenced.
- **Mexico — RFC.** Required for local fulfilment and for inventory held in Mexico. ⚠️ **Explicitly NOT
  universal**: Amazon's own portal states sellers using Remote Fulfillment or cross-border self-fulfilment
  from outside Mexico **do not** need one. **Do not tell a client the RFC is a blanket requirement — the
  exemption is exactly the cross-border long-tail that carries the most risk.**

**Why this inverts the usual LATAM framing in this KB.** The recurring LATAM finding across these planes is
*the obligation does not exist, so the absence of tooling is the correct market answer*. Here the obligation
indeed does not exist — **and yet the identity data is already being collected anyway, by commercial
necessity, in a strongly-typed, state-issued, checkable format.** CNPJ and RFC have check digits and
public lookup surfaces. **LATAM is the only region where the verification problem is structurally easier than
the EU's**, because one mandatory national identifier replaces 27 heterogeneous trade registers.

★ **COMMERCIAL CONSEQUENCE, AND IT IS THE OPPOSITE OF WHAT A COMPLIANCE-LED PITCH WOULD SAY: in LATAM, sell
trader verification as FRAUD AND TAX-INTEGRITY TOOLING, NOT AS REGULATORY COMPLIANCE.** There is no
regulator to be afraid of and no deadline to point at, so a compliance framing has no buyer. A
marketplace-fraud framing has one today, and it runs on data the marketplace is already holding. **The same
engineering, sold against a different loss.**

**Supply.** **No LATAM-origin trader-verification repo was found** on this plane. `laravel-company-lookup`'s
32 registries were not enumerated and are EU-weighted; **whether any LATAM registry is among them was NOT
verified and must not be assumed.** A CNPJ/RFC validator-plus-lookup adapter published permissively would be
the region's missing primitive — and following the pattern retail-24 recorded (`demonstracoes-cpc06-skill`,
a LATAM-origin engine that pulled live BACEN rates), **a LATAM team building against a single national
register has historically produced the sharpest artefact in these planes.**

**Opportunity in LATAM.** Buyer: the regional marketplaces and the cross-border long tail selling into
Brazil and Mexico — **precisely the segment Mexico's RFC exemption leaves unverified.** Deliverable: a CNPJ/RFC
trader record with check-digit validation and public-register confirmation, wired into the platform's
existing onboarding gate, sold on chargeback, counterfeit and tax-exposure reduction. **It should be
published permissively by design** — the plane's reader-built tier is elsewhere unlicensed or retired
(`opensanctions/gleif` unlicensed, `kyb-graph-old` retired), and a LATAM project can simply decline to
repeat that defect. Recipe 100.

**Gaps declared:** Argentina, Chile, Colombia, Peru, Uruguay and Central America **not** reached. No primary
Brazilian or Mexican instrument read. **Brazil's Digital ECA (Lei 15.211/2025) and Decree 12.880 were
encountered and concern AGE verification of buyers, not seller identity — adjacent to pass 13, NOT this
plane, and deliberately not reopened here.** A claimed "Ley 2573 of 2026" surfaced in a vendor guide as
Brazilian; it appears to be **Colombian** and is **not relied on**.
#### Added 2026-12-05 (pass 26) — the point-of-sale consumer-credit plane in LATAM: the world's largest instalment-retail base, the least BNPL regulation, and the only region whose own code fits its own duty

⚠️ **Secondary sources only, and thinner here than in any other region on this plane. All repository facts are
first-hand.**

★ **The inversion that defines this region on this plane: LATAM has the deepest instalment culture on earth
and almost no BNPL-specific law. Everywhere else on this plane the duty leads and the code is missing. Here
there is no duty — and LATAM-origin permissive code exists anyway.**

**The commercial reality, which is not a regulation.** `meses sin intereses`, `crediário`, `cuotas` and
`parcelado` are **contractual and card-scheme practice**, deeply embedded in retail pricing and merchandising
rather than imposed by a credit statute. Instalment retail is not a product a LATAM merchant adds; it is how
the price is quoted.

**Brazil.** **Pix Parcelado** formalises BNPL-like behaviour **without a card** — the most consequential
structural change on this plane in the region, because it moves instalment credit onto the instant-payment
rail the central bank operates. ⚠️ **A claim that the Banco Central requires BNPL providers to register as
payment institutions under Resolution 80/2021 appeared in ONE vendor blog and could NOT be confirmed against
a BCB source. It is NOT propagated as fact and must not be quoted in a proposal.** Brazil's AI bill (PL 2338)
was Senate-approved **2024-12-10** with the Chamber still pending as of May 2026 — **so an automated credit
decision in Brazil is not yet an AI-law object, unlike in Seoul.**

**Mexico.** ⚠️ **The Ley Fintech (2018) contains NO BNPL-specific regime.** Oversight of AI-driven financial
models runs through the **CNBV**, which authorised **FIDUZ** as an Independent Investment Advisor with an
AI-based business model in **May 2026** — a precedent that an AI-driven financial model can be authorised, not
a BNPL rule. **Mexico has no specific artificial-intelligence law.** Market movement is real: **Kueski Pay**
expanded QR-based in-store BNPL into pharmacies, electronics and convenience formats, and banks in Mexico and
Brazil have begun shipping **card-linked instalment** features.

★ **The code datum, and it is the best LATAM finding on this plane.**
[`yanomateus/loan-calculator`](https://github.com/yanomateus/loan-calculator) — **MIT** (1,070 B ·
`1c7c2c76f26e`), 23★/6f, 127 KB Python — ships **PMT, amortization schedules and a grossup solver**, and is
**Brazilian-authored**. **Grossup is the `crediário` arithmetic specifically**: it is the computation by which
a retailer embeds financing cost into a displayed instalment price. **This is the plane's clearest instance of
LATAM-origin permissive code fitting a LATAM commercial practice, and it is the second consecutive retail pass
in which this region holds a permissive MIT engine that the duty-heavy regions lack** (pass 24 found the MIT
CPC 06 engine pulling its discount rate from BACEN).

**Opportunity in LATAM — and the framing must invert.** There is no compliance duty to sell. **Sell the
instalment record as margin control and receivables intelligence:** which plans are profitable, what the
implied financing cost of each `meses sin intereses` tier actually is, what the receivable is worth, and what
the default experience by tier and channel has been. **Recipe 104**, and it is the same build as the APAC
licence-evidence pack with different reports.

★ **And there is a dated, defensible second sale: CCD2 reaches LATAM retailers selling into the EU.** A
Brazilian or Mexican retailer selling cross-border into the Union on its own deferred-payment terms is inside
CCD2's supplier-credit scope from 2026-11-20. **That is an EMEA duty with a LATAM buyer, and it is the only
hard deadline this region has on this plane.**

⚠️ **Gaps declared, and they are wide.** **Argentina, Chile, Colombia, Peru, Uruguay, Paraguay, Ecuador,
Bolivia, Venezuela, Central America and the Caribbean were not reached on this plane.** Argentina's
`Ahora 12`-style programmes and Chile's `CMF` consumer-credit rules were **not searched**. Brazil's own
consumer-credit disclosure rules under the **CDC** were **not examined** — which is a notable omission, because
they are the closest LATAM analogue to CCD2's disclosure duty and would test `intel/trends.md` #107 in this
region. Query languages run were EN/ES/PT.


#### Added 2026-12-05 (pass 27) — the supply-chain forced-labour plane in LATAM: the region holds the best register on the plane and the weakest consequence, and this pass closed its language gap

**The duty.** Brazil runs the **Cadastro de Empregadores** — the *Lista Suja* — under **Portaria
Interministerial MTE/MDHC/MIR nº 18 of 2024-09-13**. Names are published for **two years**. The April 2026
update added **169** entries to reach **613**; the **2026-10-06** update added **54 individuals and 28 legal
entities covering 553 workers** and **removed 151** names whose two-year period had expired. ★ **The
ordinance itself imposes no penalty** — its effects come from decisions by banks, buyers, consumers and
other agents acting on public information. Elsewhere in the region there is **no binding human-rights
due-diligence statute**: Chile has a bill before the Cámara (and an INDH finding that no specific
legislation exists), Mexico has a 2020 draft General Law on Corporate Responsibility and Due Diligence that
has not passed, and Colombia appears only on lists of countries "developing" such initiatives. **The real
LATAM exposure is indirect and commercial: CSDDD and UFLPA reach Latin American suppliers through their
buyers, not through local law.** [All secondary.]

★★ **The language gap media-75 named as the first task of the next LATAM pass is now closed, and it changed
the result.** Queries run in Portuguese and Spanish, first-hand: `trabalho escravo` → **32**,
`lista suja` → **1**, `trabajo forzoso` → **1**, `diligencia debida derechos humanos` → **0**,
`debida diligencia` → **28 and noisy**. ⇒ **The zeros are now informed zeros rather than unsearched ones.**

**The supply, and its shape is the finding.** The single `lista suja` repository on GitHub is
[`juditecypreste/Politicos-na-Ficha-Suja-do-Trabalho-Escravo`](https://github.com/juditecypreste/Politicos-na-Ficha-Suja-do-Trabalho-Escravo)
(**5★, NO LICENCE** proved with 11 filename variants on verified `main`, last commit 2025-03-30) — the code
behind an investigation **cross-matching politicians elected in 2024 against the register**. ⇒ **The richest
forced-labour register in the region is read by a newsroom and screened by nobody.** This is the exact
mechanism of #114's empty cell: **a list with no gatekeeper is a dataset, and datasets attract readers, not
screens.**

**Commercial line, and it inverts the usual LATAM framing.** The buyer is **not a regulator** — there is
nothing to file. It is the **exporter and its buyer's procurement function**: a Brazilian, Mexican or
Chilean supplier whose European or US customer is inside UFLPA, FLR or CSDDD scope needs to evidence its own
chain, and Brazil's register plus CNPJ identity (pass 25's established LATAM identity gate) makes that
cheaply possible. **Pattern 107 is the build.** ★ **And build it permissive: every reader-built tool on this
plane worldwide is unlicensed or copyleft, so a LATAM project that simply does not repeat the defect would
hold the only permissive artefact on its half of the plane.**

📋 **Gaps:** Argentina, Peru, Uruguay and Central America were **not reached**; the Chilean bill's
tramitación status was **not confirmed**; and I did **not** verify whether the MTE publishes the register in
a machine-readable form or only as a web table — **that single unverified fact decides whether Pattern 107's
step 1 is an afternoon or a fortnight.**


#### Added 2026-12-06 (pass 28) — the pre-market product register plane in LATAM: the region holds the plane's only dealer-side implementation on earth, it is 22 days old, and three of its four artefacts cannot be licensed

**The duty.** Brazil's **PBE** (Programa Brasileiro de Etiquetagem) is run by **INMETRO** and issues the **ENCE**
comparative label, with a product database behind it; the **Selo Procel** sits alongside it. Mexico's NOM energy
labelling and Argentina's efficiency labelling run on the same register-and-label pattern. [Named-source search
results; no register reached, and present-day public searchability of the PBE database was **not** confirmed.]

**The measurement, first-hand this pass — and the English terms are not where the region lives:**
`INMETRO PBE energia` **0**, `selo procel` **0**, `ENCE etiquetagem` **0**, `etiquetado energetico` **0** —
against `etiqueta energetica` **3**, `PBE INMETRO` **2**, `etiqueta eficiencia energetica` **1**.

★★★ **AND THE SINGLE MOST IMPORTANT REPOSITORY OF THIS ENTIRE PASS IS HERE, IT IS SPANISH, AND NO ENGLISH QUERY
WOULD EVER HAVE SHOWN IT.** `Facilo-es/labelfill` — a WooCommerce plugin that **fills the EU energy label and
the product fiche from the register by registration number**, renders the class arrow, refreshes stored values
and ships an onboarding wizard. **18 files / 124,889 B of PHP, `created_at` 2026-11-14, pushed 2026-11-30 — 22
days old. 0★/0 forks. No licence file under 15 filename variants on `main`; the plugin header and `readme.txt`
declare `License: GPLv2 or later`.** ⇒ 🔴 **This pass had already measured the dealer-side gap precisely in
English and was about to write "unbuilt". The region's own language falsified its conclusion on the first query.
An English-only statement about supply is not a cautious statement — it is a wrong one, and the error runs in
the expensive direction.**

**The rest of the region's artefacts, and the licensing reads badly:**

| Repo | Licence | Pushed | What it is |
|---|---|---|---|
| [`Facilo-es/labelfill`](https://github.com/Facilo-es/labelfill) | ⛔ **none; header declares GPLv2+** | **2026-11-30** | The plane's only dealer-side implementation |
| [`julirossi150-dotcom/elegi-eficiente`](https://github.com/julirossi150-dotcom/elegi-eficiente) | ⛔ **NONE** | **2026-12-05** — one day before this pass | Argentine appliance comparator on the efficiency label |
| [`Leocarletto/INMETRO_PBEV2026_eda`](https://github.com/Leocarletto/INMETRO_PBEV2026_eda) | ⛔ **NONE** | 2026-06-23 | Exploratory analysis of Brazil's PBEV 2026 vehicle data |
| [`jeppa1/analise-pbev-2025-veiculos-eletricos`](https://github.com/jeppa1/analise-pbev-2025-veiculos-eletricos) | ✅ **MIT** | 2025-11-14 | EV efficiency and range analysis on PBEV 2025 data — **the only licensed Brazilian artefact found** |

⇒ **THREE OF FOUR LATAM ARTEFACTS ARE UNUSABLE AND THE FOURTH IS AN ANALYSIS NOTEBOOK. Name that in any
estimate.** ★ **And the shape differs from pass 27's LATAM finding: there the region was the richest in
regulation and had a commercial market; here it is the richest in FRESH, ON-PLANE, UNLICENSED code — two of four
repositories pushed within a week of this pass.** ⇒ 🔴 **LATAM's constraint on this plane is not capability and
not regulation. It is that nobody adds a licence file. That makes "ask the author for a grant" the highest-value
unperformed action in the region — and in 28 retail passes nobody has ever attempted it.**

**What this makes sellable here.** Pattern 113 for the Brazilian and Mexican registers (no API found, so
acquisition-and-reconciliation), and Pattern 109 for the EU-facing storefronts of LATAM exporters — **where
`labelfill` is the reference implementation to read, not to vendor.**

📋 **Stated gaps.** Chile, Peru, Colombia and Uruguay were **not searched**. Mexico's NOM register was not
located. Whether INMETRO's PBE database is publicly downloadable today was **not confirmed** — ★ **and that is
the cheapest high-value check available in this region, because it decides whether Pattern 113 step 1 in Brazil
is an afternoon or a quarter.**

#### Added 2026-12-06 (pass 29) — the repair & spare-parts obligation plane in LATAM: the only region on earth that writes the retailer **out** of the duty in so many words, and that is the pitch

**The structural fact, and it is unique in this KB across 29 planes.** Every other plane this KB has measured
either imposes a duty on the retailer or is silent about the retailer. **LATAM is the first plane-region pair
where the retailer is expressly excluded.**

**Brazil — CDC art. 32.** Manufacturers and importers must keep spare parts available **while the product is in
production or being imported**, and the sole paragraph extends the offer **for a reasonable period after
production or importation ceases** (*período razoável de tempo*). Legal commentary on the article states the
exclusion directly: **_o comerciante não tem responsabilidade pela ausência dessas peças_** — the retailer is
not liable for the absence of those parts.

- The duty is characterised in the compiled case law as an **obligation of result, continuous, and independent
  of any formal request or use of an authorised network**.
- ★ **Art. 32 fixes no period**, and commentary is explicit that **art. 18 §1 (the 30-day cure period for a
  defect) does not apply to it**, because art. 32 sets no fixed term. In one vehicle case a court treated **30
  days** as reasonable for a repair involving parts replacement, **absent exceptional circumstances**.
- A bill would guarantee the offer for a period **never shorter than the product's useful life**. ⚠️ **Status
  not confirmed; treat as a proposal, not law.**

**Chile — Ley 21.398 ("Pro Consumidor").** Extended the legal guarantee **from three to six months**; the
consumer — **not the seller** — chooses between repair, replacement and refund; and **where repair is chosen it
is free, covering both parts and labour**. ⚠️ **Sources conflict on commencement**: one gives **2021-12-24**,
another **March 2022**. For a workshop's own repair warranty, one source notes Chilean law sets **no statutory
term but obliges the trader to state its own on the receipt** — a different duty from the six-month rule on new
goods, and worth separating in any client note.

**Mexico.** ⚠️ **Not established this pass.** A secondary mention states a repair's warranty **cannot be less
than 90 days**; PROFECO and the Ley Federal de Protección al Consumidor **were not read**, and a Spanish-language
search returned no Mexican material. **Recorded as an open item, not as a finding.**

**Measured supply, 2026-12-06 — Portuguese and Spanish run per the standing order, and both produce informed negatives.**

| Query | `total_count` | Read result |
|---|---|---|
| `peças de reposição` | **22** | **All 22 are industrial or automotive spare-part stock control.** Top six: **1★, 0★, 0★, 0★, 0★, 0★ — and six of six have no licence.** Examples: `rcampos2000/estoque-manutencao` (industrial maintenance parts stock), `OblivionGrimes/projeto-repo` (glass parts for industry) |
| `reparabilidade` | **0** | — |
| `reparabilidad` | **1** | An "Índice de Simbiosis Ecológica" used **before building an object**, not a retail artefact |
| `garantia legal consumidor` | **0** | — |
| `garantia legal Chile SERNAC` | **0** | — |

⇒ ★★★ **THE EXCLUSION IS THE OPPORTUNITY, AND IT INVERTS THIS PLANE'S REGIONAL HIERARCHY.** In EMEA a retail
client must build the guarantee arithmetic because the directive makes it owe the number. **In LATAM a retail
client owes nothing on this plane** — which means every repair capability a LATAM retailer ships is
**discretionary, commercial and differentiating** rather than compliance spend. Chile is the sharper case: the
**consumer** elects the remedy and **repair is free including parts**, so the retailer's exposure is a *cost*
to be forecast, not a *duty* to be evidenced. ⇒ **The LATAM deliverable on this plane is a remedy-cost model,
not a compliance engine** — and it is the only region where that sentence is true.

**AI-retail regional datum (secondary).** Adyen's Retail Report 2026, via Mexico Business News, puts Mexican
shopper use of AI assistants at **42%, up from 15% a year earlier**. Enterprise adoption lags consumer use:
**38% of LATAM companies have implemented generative AI, and only 23% generate measurable economic value.** A
Google Cloud / R/GA study (Retail Garage 2026) found **80% of major LATAM e-commerce platforms show critical
deficiencies in technical performance and AI adoption** — which, placed against this plane, means **the
platforms that would host a discretionary repair capability are the same ones failing a basic technical
baseline.** Euromonitor projects Mexican retail sales **+40% over five years, 15 points above the LATAM
average**. ⚠️ **No LATAM-specific AI-retail regulation was identified** — only a vendor comment referencing GDPR
as a standard, which is not a LATAM instrument. **Fourth consecutive pass with that result.**

#### Added 2026-12-07 (pass 30) — the cancellation & auto-renewal plane in LATAM: the strongest cancellation right on earth, and it does not reach retail

- 🥇 **Brazil's rule is the most consumer-favourable on this plane, by some distance.** **Decreto
  11.034/2022, art. 14** (which revoked the 2008 SAC decree, in force 180 days after its April 2022
  publication): a cancellation request made through the SAC takes **immediate effect, regardless of contractual
  compliance**, the provider **may not condition termination on signing any document**, and **cancellation must
  be available through every channel used for contracting**. The consumer may demand the **protocol and the
  call recording** (retained, per one source, at least 90 days).
- ⚠️⚠️ **AND HERE IS THE FINDING THAT INVERTS THE REGION, AND IT IS A SCOPE FINDING, NOT A STRENGTH FINDING:
  the decree applies to services *regulated by the federal government* — telecommunications, banking, health
  plans. Streaming, apps, subscription clubs and gyms are generally OUTSIDE it.** ⇒ ***!!! **THE STRONGEST
  CANCELLATION RIGHT MEASURED IN THIS ENTIRE KB DOES NOT APPLY TO THE SUBSCRIPTION COMMERCE A RETAIL CLIENT
  ACTUALLY RUNS. A RETAILER'S ASSINATURA CLUB IN BRAZIL FALLS BACK TO THE *GENERAL* CDC PROVISIONS, WHICH NAME
  NO BUTTON, NO CHANNEL-PARITY RULE AND NO NOTICE WINDOW. EVERY PREVIOUS PASS OF THIS KB THAT MEASURED A LATAM
  DUTY FOUND IT WEAK IN SUBSTANCE; THIS ONE IS FEROCIOUS IN SUBSTANCE AND NARROW IN SCOPE, WHICH IS A DIFFERENT
  FAILURE MODE AND A MORE DANGEROUS ONE — BECAUSE THE HEADLINE READS AS COVERAGE.*** !!!*** **Check the client's
  sector before quoting art. 14 at them.**
- ⚠️ **A possible successor decree, UNCONFIRMED: `Decreto 13.135/2026`**, reported by one Brazilian radio
  outlet as effective **2 November** and changing deadlines for sending and retaining records. **Single
  low-authority source, not checked against Planalto. Do not cite it to a client.** 📌 **Next pass touching
  Brazil: resolve this first — it is cheap and it is load-bearing.**
- **Congress has pending bills on precisely the gap.** Brazilian legal commentary describes the
  "assinatura que não cancela" problem as **partly guaranteed today and partly still a promise in Congress** —
  i.e. the scope hole above is recognised domestically and a legislative fix is in progress, unpassed. ⇒ **A
  client building to the *stricter* standard now is building to where Brazil is going, and the German design
  (trend 5) already satisfies it.**
- **Mexico: UNMEASURED, and it is this region's largest gap.** No PROFECO instrument on subscription
  cancellation or automatic renewal was identified; the search returned nothing on point. **This is not a
  finding of absence — it is an unperformed measurement**, and it matters because Mexico is the LATAM market
  with the strongest AI-retail adoption numbers in this file. **Argentina, Chile, Colombia and Peru: likewise
  unmeasured.**
- **Supply: zero, and no dataset.** The CC-BY catalogue is **100% US** (`non-US-prefixed keys: NONE`,
  measured). No Portuguese- or Spanish-language cancellation-compliance repository was found. ⇒ **A LATAM
  engagement on this plane has no code and no data, exactly as in EMEA — but unlike EMEA it also has no settled
  duty to build against for the retail sector.**

**AI-retail regional datum (secondary), unchanged from pass 29 and repeated here because the sources are the
same.** Adyen's Retail Report 2026 via Mexico Business News: **42%** of Mexican shoppers using AI assistants,
up from **15%** a year earlier. Enterprise adoption lags consumer use: **38%** of LATAM companies have
implemented generative AI and only **23%** generate measurable economic value. A Google Cloud / R/GA study
(Retail Garage 2026) found **80%** of major LATAM e-commerce platforms showing **critical deficiencies in
technical performance and AI adoption** — ⇒ **placed against this plane, the platforms that would host a
compliant cancellation flow are the same ones failing a basic technical baseline.** Euromonitor projects
Mexican retail sales **+40% over five years, 15 points above the LATAM average**. Stripe is pushing agentic
payments regionally. ⚠️ **No LATAM-specific AI-retail regulation was identified — fifth consecutive pass with
that result.**


#### Added 2026-12-08 (pass 31) — the total-price & mandatory-fee plane in LATAM: two countries in the same region demand opposite renderings of the identical cart, which makes this the only plane in this KB whose central contradiction is intra-regional

- 🔴🔴 **THE FINDING OF THIS PASS, AND IT IS A LATAM FINDING.** Every jurisdiction on this plane mandates
  **AGGREGATION** — one number, nothing hidden. **Brazil mandates DECOMPOSITION — show how the number splits.**
  And **Mexico mandates aggregation.** ⇒ **An aggregate-only display is lawful in Mexico and non-compliant in
  Brazil; a decomposed display is required in Brazil and insufficient as a headline everywhere else. The union
  is not a stricter version of one rule — it is two different renderings of the same cart, and a LATAM
  programme spanning both countries needs both** (`Pattern 129` with `Pattern 124`).
- 🥇 **Mexico: aggregation, and it is not new — it is being enforced right now.** **Article 7 Bis of the Ley
  Federal de Protección al Consumidor** requires the displayed price to be the **monto total a pagar**,
  including **taxes, commissions, interest, insurance and any additional expense related to the purchase.**
  PROFECO's published criterion is that a business **may not charge an additional commission for paying by
  card**, and a sign reading *"card payments plus 3%"* does not displace the obligation to honour the total
  price offered. ⇒ **Mexico is the one jurisdiction measured that bans the surcharge rather than merely
  requiring it be disclosed — the exact inverse of Australia's carve-out.**
  - **Live enforcement:** in **September 2026 PROFECO opened a verification of Ticketmaster and other ticket
    sellers** over unannounced fee increases, holding that **service charges are not unlawful in themselves but
    must be disclosed before payment and form part of the total price shown during purchase.** **No fine has
    been announced** for the reported MXN 50–60 extra charges.
  - **Penalties:** Article 127 fines for 2026 run **MXN 760.89 to 2,434,847.42**, per the DOF update.
  - **Pending:** a reform proposal would require physical stores and digital platforms to show the **total price
    from the start**, including taxes, commissions and any other mandatory charge — **largely restating what
    art. 7 Bis already requires.**
- 🥇 **Brazil: decomposition, dated, in force, and scoped.** **Senacon Portaria nº 61**, published
  **2026-03-24**, requires digital intermediation platforms to show, **per transaction**, a *quadro-resumo*
  splitting the amount paid into: **total price paid by the consumer**, **the platform's retained share**, **the
  driver's or courier's share** (including tips and extras), and **the establishment's share** in delivery
  cases. The **30-day adequação period closed 2026-04-23** and **Senacon began enforcement 2026-04-24**;
  consumers without the breakdown may complain via **Consumidor.gov.br** or a local **Procon**. General basis is
  **art. 52 of the Código de Defesa do Consumidor**, which requires prior disclosure of the costs of the
  operation — interest and surcharges — and **the total sum payable**; **Nota Técnica nº 3/2026 (GAB/DPDC/
  SENACON/MJ)** discusses it and expressly compares the US junk-fees rule in force since May 2025, reasoning
  that **a global price alone is insufficient and the relevant components must be itemised.**
  ⇒ 🔵 **SCOPE MATTERS AND LIMITS THE CLAIM: Portaria 61 reaches transport and delivery apps, not general
  e-commerce.** **So the collision with Mexico bites quick-commerce and delivery marketplaces first — which is
  exactly where LATAM retail growth is concentrated.** 🔴 **I found nothing extending a decomposition duty to
  general Brazilian e-commerce, and searched for it in Portuguese.**
- ⛔ **Declared gaps rather than silence: Argentina, Chile, Colombia and Peru were NOT searched on this plane.**
  Mexico and Brazil were searched **in Spanish and Portuguese respectively** — the regional reading was not
  done in English only — but four of the region's significant markets were not reached at all. ⚠️ **And the
  nomenclature trap media pass 80 recorded applies directly here: `CONAR` names the Brazilian, Chilean and
  Mexican self-regulatory bodies while Argentina's is `CONARP`** — a single search for it conflates four
  countries.
- **Supply:** ⛔ **No repository implements the Brazilian payee split. No repository implements Mexican
  art. 7 Bis.** The only artefact that names Brazil at all is `twisha3/NudgeTrace` (**6 hits, created the day of
  this pass, no licence file**). ⇒ **Supply on this plane in LATAM is zero, and the duty is already being
  enforced in both countries.** **That is the widest demand-to-supply gap this pass measured in any region.**

**AI-retail regional datum for this pass (secondary).** Adyen's Retail Report 2026 has **42% of Mexican
consumers using AI assistants when shopping, up from 15% a year earlier**. Adoption is moving from GenAI pilots
to deployment among mid-sized retailers, concentrated on autonomous payment agents, but **38% of Latin American
companies have implemented GenAI and only 23% generate measurable economic value**. A **Google Cloud / R/GA
"Retail Garage 2026"** study finds **80% of major LATAM e-commerce platforms show critical deficiencies in
technical performance and AI adoption.** Named players: **Stripe** (agent payment credentials), **VTEX**,
**Mercado Libre's** ecosystem, and **Walmart with OpenAI** plus **Alibaba** launching AI-first shopping modes.
🟢 **Per pass 30's retirement I did not spend a search on a LATAM AI-retail regulatory instrument; the regional
sweep again returned none — the only AI-adjacent reference was a vendor remark about GDPR-style privacy
standards. Third consecutive null, and the retirement holds.**

#### Added 2026-12-09 (pass 32) — the product data-carrier & DPP plane in LATAM: the region has NO domestic duty and the greatest exposure on earth, because the obligation arrives through the customer's market access rather than its own regulator

⛔ **NO DOMESTIC DIGITAL PRODUCT PASSPORT INSTRUMENT WAS FOUND IN BRAZIL, MEXICO OR CHILE.** Searched in
Spanish and Portuguese as well as English. **This is an informed negative, not silence:** what the searches
returned instead was EU-driven advisory content aimed at LATAM exporters, GS1 Brasil promoting the DPP as
sustainability data reachable through a **standard GS1 QR code / GS1 Digital Link**, and Mexican consultancy
material describing the **EU** framework with no Mexican rule attached.

⇒ ***!!! **AND THIS INVERTS THIS KB'S OWN LATAM PATTERN, WHICH HAS NOW BEEN INVERTED IN A SECOND DIRECTION.
ON MOST RETAIL PLANES LATAM CARRIES THE DUTY AND LACKS THE SOFTWARE; `financial` c28, `healthcare` c28 AND
`media` 93 EACH FOUND THE REGION HOLDING THE PLANE'S ONLY LIVE CODE. HERE LATAM HAS **NO DUTY AT ALL** AND IS
THE **MOST EXPOSED REGION ON THE PLANE**, BECAUSE IT SUPPLIES THE LITHIUM THAT THE EU BATTERY PASSPORT
DESCRIBES. THE OBLIGATION REACHES A CHILEAN OR ARGENTINE SUPPLIER THROUGH ITS CUSTOMER'S MARKET ACCESS, SO
THERE IS NO DOMESTIC DEADLINE TO ORGANISE A PROGRAMME AROUND AND THE DEADLINE STILL BINDS ITS REVENUE.*** !!!

🥇 **The named, citable instance — and it is academic rather than vendor material, which is rare on this
plane.** A **2026 study in the Latin American Journal of Trade Policy (Universidad de Chile)** examines digital
product passport implementation by **small and medium Chilean exporters to the European market**, finding that
in **critical-raw-material sectors such as lithium** the passport poses distinctive problems for SMEs in
resource-exporting countries, principally because they **lack digital tools and standardised data systems**. It
also cites **Chile's Ley 21.719** on environmental traceability and transparency. ⚠️ **The paper was located
but not read in full; the Ley 21.719 linkage to passports is not characterised here (`G32-5`).**

📌 **THE OPPORTUNITY, AND IT IS A DIFFERENT SALE FROM EVERY OTHER REGION ON THIS PLANE.**

1. **The buyer is a SUPPLIER, not a retailer or a brand.** A Chilean lithium producer, a Brazilian cathode or
   cell operation, a Mexican harness or pack assembler. Its problem is not "how do I publish a passport" but
   **"how do I answer my customer's passport questionnaire without rebuilding my systems."**
2. **The deliverable is a DATA-SUPPLY capability, not a compliance platform** — an attribute schema, a mapping
   from existing ERP fields, a credential the customer can verify, and evidence retention. 🟢 **Exactly the
   shape [uncefact/project-vckit](https://github.com/uncefact/project-vckit) and
   [uncefact/tests-untp](https://github.com/uncefact/tests-untp) address — and UNTP is the standards track
   designed for cross-border supply-chain claims rather than for the EU's internal data space, which makes it
   the better fit here than Catena-X.** ⚠️ **Both GPL-3.0; `tests-untp` is a harness you RUN rather than ship,
   which is what makes that licence tolerable.**
3. **There is no regulator to blame for the timing**, which makes this the hardest sale on the plane and **the
   least contested** — no incumbent is selling supplier-side readiness to LATAM mid-market industrials.
4. **GS1 Brasil is already the channel**, and it is promoting the GS1 Digital Link carrier that
   [gs1/GS1_DigitalLink_Resolver_CE](https://github.com/gs1/GS1_DigitalLink_Resolver_CE) implements under
   Apache-2.0. 🔵 **Partner with the standards body rather than competing with it: on this plane GS1 is the one
   owner whose permissive implementation is still alive.**

⛔ **UNMEASURED IN THIS REGION, stated so no later pass reads silence as coverage: Argentina, Colombia, Peru
and Uruguay were NOT searched on this plane; Chile's Ley 21.719 was not read; no LATAM procurement notice,
tender or price was found; and no Brazilian instrument extending any product-data-carrier duty to general
retail was located.** 🔴 **Inherit pass 80's nomenclature trap, which is live in this region: `CONAR` names the
Brazilian, Chilean AND Mexican bodies while Argentina's is `CONARP`.**

#### Added 2026-12-10 (pass 33) — the front-of-pack warning-label plane in LATAM: for the first time in this KB the region is not ahead of its narrative but ahead of the entire world, and the two only implementations of its own law are both wrong

🥇🥇🥇 **This is the first plane in 33 passes where LATAM wrote the binding technical rule FIRST and the rest of
the world is still arguing about whether to have one.** Chile legislated in **2012** and had final thresholds in
force in **2019**. The United States is at proposal stage. The EU abandoned harmonisation and has its own
voluntary scheme **before the CJEU**. India's is in litigation. **Canada — the only non-LATAM jurisdiction with a
mandatory symbol actually in force — arrived in 2026, seven years after Chile's final stage.**

### The region's instruments, and the two families they split into

| Country | Instrument | Family | Thresholds | Source grade |
|---|---|---|---|---|
| **Chile** | Ley 20.606 (2012) + **Decreto 13/2015**, stage 3 in force | **A — absolute** | Solids **275 kcal / 10 g sugars / 4 g sat fat / 400 mg sodium** per 100 g; liquids **70 / 5 / 3 / 100** per 100 ml | 🟡 two agreeing secondary sources; the government's own notice states sodium went **from 800 to 400 mg/100 g** |
| **Peru** | Ley 30021 + DS 017-2017-SA + **DS 012-2018-SA** | **A — absolute** | Phase 1: **22.5 g / 6 g / 800 mg**; Phase 2: **10 g / 4 g / 400 mg** per 100 g. Beverages **6→5 g / 3 g / 100 mg** per 100 ml. No energy seal | 🟢 **PRIMARY — CUADRO 1 read first-hand** |
| **Brazil** | **RDC 429/2020 + IN 75/2020 Anexo XV**, in force **2022-10-09** | **A — absolute**, different constants | **ADDED** sugars **15 g**/100 g, sat fat **6 g**/100 g, sodium **600 mg**/100 g; liquids **7.5 g / 3 g / 300 mg** per 100 ml. Black **"ALTO EM"** magnifying glass; **other FOP models forbidden** | 🟡 secondary, consistent |
| **Mexico** | **NOM-051-SCFI/SSA1-2010** | **B — share of energy** | Sugars **≥10 %E** (beverages reported lower), sat fat **≥10 %E**, trans **≥1 %E**, sodium **≥1 mg/kcal and/or ≥300 mg/100 g**, liquids **45 mg/100 ml**; energy **275 kcal/100 g**, **70 kcal/100 ml** | 🟡 denominator agreed; 🔴 **sodium figure and Phase 3 date CONFLICT across sources by up to three years** |
| **Colombia** | Res. 810/2021 as amended by **Res. 2492/2022** | **B — share of energy** | Free sugars **≥10 %E**, sat fat **≥10 %E**, trans **≥1 %E**, sodium **≥1 mg/kcal and/or ≥300 mg/100 g**; energy-free beverages **40 mg/100 ml** | 🟡 secondary + an advocacy fact sheet |
| **Argentina** | **Ley 27.642 + Decreto 151/2022** | **B — share of energy** | Sodium as Colombia; **sugar and fat percentages NOT verified** | 🔴 `G33-15` |
| **Ecuador / Bolivia** | **semáforo nutricional** (traffic light) | **a THIRD family** | **Not retrieved** | 🔴 **UNMEASURED (`G33-21`)** |

🔴 **Mexico, Colombia and Argentina look like Chile, Peru and Brazil and compute from a different denominator.
Chile and Peru share one parameter vector EXACTLY at both tiers but phase in on different clocks, so the same
pack is lawfully labelled differently in Santiago and Lima depending on the date.** 🔵 **And Ecuador runs a
traffic light, not an octagon — LATAM is three families, not one.**

### 🔴🔴 The region's own code, and the measured state of it

Run at **repository** level the region looks dead: `"sellos nutricionales"` **0**, `"advertencia nutricional"` **0**,
`"etiquetado frontal"` **18 at zero stars**, `"NOM-051"` **8 of which 4 are prefix noise**,
`"rotulagem nutricional"` **3 at zero stars**, `"Ley 27.642"` **1 empty repo**.

Run at **code** level, the arithmetic is there — **and both complete implementations encode the wrong law:**

- [TumoDev/nutrickeck_llm_bot](https://github.com/TumoDev/nutrickeck_llm_bot) — **unlicensed** (absence confirmed
  by witness), an **MCP server** computing Chilean seals. 🔴 **Encodes 350 kcal / 22.5 g / 6 g / 800 mg per 100 g
  — the FIRST-TIER vector. Chile's sodium limit in force is 400. Exactly double ⇒ it omits required seals.**
- [Alonsojc/jacaranda](https://github.com/Alonsojc/jacaranda) — **unlicensed**, a complete Mexican seal
  calculator with trans fats, precautionary legends and a **COFEPRIS service**. 🔴 **Encodes absolute per-100 g
  thresholds of 10 g sugars and 4 g sat fat — Chile's stage-3 constants — under Mexico's regulation name, where
  the law uses share of energy. Liquid sodium 350 mg/100 ml against a reported 45.**
- [Glawther/NutriScan](https://github.com/Glawther/NutriScan) — **unlicensed**, Brazil, **RDC 429/2020**
  evaluation plus NOVA and Nutri-Score. The only Brazil-facing evaluator found at any level.
- [leonardomit/rotulo-facil-publico](https://github.com/leonardomit/rotulo-facil-publico) — **MIT** (1 072 B,
  `eaf9b7a559ea`). 🥇 **The only MIT-licensed artefact on earth found that targets a LATAM mandatory labelling
  instrument by name** (ANVISA IN 28/2018 + RDC 429/2020). 0★, unvetted — and adoptable, which nothing else on
  the mandatory side is.
- [brolesi/taco](https://github.com/brolesi/taco) and [marcelosanto/tabela_taco](https://github.com/marcelosanto/tabela_taco)
  — **MIT both**, Brazil's **national food-composition table**, one of them pushed **2026-12-02**. The input side
  for own-brand and fresh-prepared lines where there is no barcode to look up.
- [crafter-research/legalize-pe](https://github.com/crafter-research/legalize-pe) — **MIT**, 20★. **Peru's
  supreme decrees as Markdown, and the only mirror on this plane holding a threshold table.** The template for
  `P142`.

🔵 **Regional adoption context, from trade and consultancy sources: 42% of Mexican consumers now use AI
assistants when shopping, up from 15% a year earlier** (Adyen Retail Report 2026); **38% of LATAM companies have
implemented generative AI and only 23% report measurable economic value**; **80% of major LATAM e-commerce
platforms show critical deficiencies in technical performance and AI readiness** (Google Cloud / R-GA Retail
Garage 2026); **Euromonitor projects Mexican retail sales +40% and e-commerce +58% over five years.** ⚠️ All
vendor or consultancy figures — directional only.

##### Opportunities — the strictest regime on earth, and its own code is wrong · LATAM

| Opportunity | Why it is open | What to use |
|---|---|---|
| **🥇 The parameter service, sold as remediation** | **Both implementations of this region's law are wrong, and I can show the client the exact lines.** That is a demonstration, not a pitch | `P137` + `P138`; parameter table above with its source grades; `P139` to harvest the two wrong repos for shape without vendoring them |
| **🥇 Over-labelling recovery** | A seal the law does not require suppresses demand for free, and **no tool computes the over-labelled direction**. Chile's two tiers and Peru's two make stale-vector over-labelling likely at scale | `P140` step 4 — report **under-labelled** (exposure) and **over-labelled** (lost sales) as two numbers the client has never seen |
| **🥇 Chile + Peru as one engagement** | **Identical parameter vectors at both tiers, different clocks.** One table, two markets, and the date logic is the entire difference | `P137` with `as_of_date` mandatory; Peru's primary text is first-hand in `crafter-research/legalize-pe` |
| **Brazil own-brand added-sugars programme** | RDC 429 triggers on **ADDED** sugars, which **cannot be derived** from a nutrition panel. For own-brand the recipe is in-house, so it is solvable — and own-brand is where the retailer carries the manufacturer's liability | `P141`; `brolesi/taco` or `marcelosanto/tabela_taco` (**MIT**) for composition; `leonardomit/rotulo-facil-publico` (**MIT**) for the label artefact |
| **Mirror the subordinate-instrument tier for CL, MX and BR** | Measured: the statutory tier is mirrored and **holds none of the numbers**; Peru's decree tier is mirrored and holds all of them | `P142`, forking the shape of `crafter-research/legalize-pe` and the **split-notice** licence of `legalize-cl` / `legalize-mx` |
| **Export-facing seal service for LATAM manufacturers** | A Mexican or Chilean exporter selling into the other's market needs the **other family's** arithmetic and does not have the inputs for it | `P138` router; the gap is the **total energy** and **free-vs-total sugars** fields Family B needs and Family A never collects |

⛔ **UNMEASURED IN THIS REGION, stated so no later pass reads silence as coverage: no government host was
reachable** — `camara.cl`, `bcn.cl`, `minsal.cl`, `gov.br/anvisa`, `minsalud.gov.co`, `dof.gob.mx` and
`argentina.gob.ar` were **not** fetched, so **every number above except Peru's and Chile's statute is
SECONDARY**. **Argentina's sugar and fat percentages are unverified (`G33-15`); Mexico's Phase 3 date is
disputed across sources by three years (`G33-14`); Ecuador's and Bolivia's semáforo parameters were not
retrieved at all (`G33-21`); Uruguay and Paraguay were not searched; no enforcement action, fine or penalty
figure was found for ANY LATAM jurisdiction on this plane (`G33-22`)** — which is a notable absence given that
`media` pass 94 found Spain's CNMC had collected EUR 209,250 on its own plane. **And no LATAM procurement
notice, tender or price was found.**

#### Added 2026-12-10 (pass 34) — the fiscal-interchange plane in LATAM: the region wrote this rule first, a decade before anyone else, and it therefore owns the richest open-source fiscal commons on earth — whose two most important repositories have licence defects

🥇🥇🥇 **LATAM is not catching up on this plane. It is a decade ahead, and the commons proves it.** Mexico has
required **CFDI** clearance through SAT **since 2014**; **Chile since 2018**. Brazil and Colombia are mandatory
and mid-reform. 📌 **The consequence that no other region shows: because the duty is old, LATAM has the only
MATURE open-source fiscal commons in the world** — measured this pass at
[nfephp-org/sped-nfe](https://github.com/nfephp-org/sped-nfe) **1,662★**,
[akretion/nfelib](https://github.com/akretion/nfelib) **229★**,
[eclipxe13/CfdiUtils](https://github.com/eclipxe13/CfdiUtils) **148★**,
[phpcfdi/sat-ws-descarga-masiva](https://github.com/phpcfdi/sat-ws-descarga-masiva) **201★**,
[phpcfdi/cfdi-sat-scraper](https://github.com/phpcfdi/cfdi-sat-scraper) **99★**,
[OCA/l10n-brazil](https://github.com/OCA/l10n-brazil) **384★**,
[Engenere/BrazilFiscalReport](https://github.com/Engenere/BrazilFiscalReport) **156★**. 🔵 **This also explains
why LATAM's AGENT layer is nearly empty (3★ / 1★ / 0★): the obligation is already discharged by libraries that
have had ten years to consolidate. Thin agent coverage here is maturity, not neglect.**

🔴🔴 **AND THE TWO REPOSITORIES A LATAM ENGAGEMENT REACHES FOR FIRST BOTH CARRY LICENCE DEFECTS, READ FROM
BYTES THIS PASS.** `sped-nfe` — **the reference NF-e/NFC-e implementation** — ships a `LICENSE.md` of 8,851 B
that **opens with the complete LGPL-3.0 text, then a `====` separator, then the complete MIT text, with no
sentence stating which governs** (`T34-4`). The MIT invariant returns the canonical `eaf9b7a559ea`/859 from it,
**so an automated check reports a clean MIT project.** And `OCA/l10n-brazil` — the only first-party fiscal
localisation for any open commerce platform — is **AGPL-3.0 (34,523 B, `a3693c3e84ec`/28,156), stricter than
Odoo's own LGPL-3.0**, on a deployment reached over a network. ⚠️ **These are the two most consequential
licence facts in this KB's LATAM coverage, and neither is visible from a badge.**

**The live regulatory clock.** **Brazil** — the dual VAT reform took effect **2026-01-01**; from
**2026-08-03** general-regime taxpayers must report IBS/CBS groups in **NF-e and NFC-e** or face document
rejection in production, with further waves on **2026-10-01**, **2026-11-01** (national-standard NFS-e for
Simples Nacional micro and small firms) and **2026-12-01**. One source additionally states **NFC-e is no longer
for B2B** — single-sourced, consequential, and flagged by the search itself (`G34-4`, **NOT CITABLE**).
**Chile** — SII **Resolution 52** defers Exempt Resolution 154 obligations to **2026-11-01**. **Colombia** —
mandatory via DIAN since 2019 or 2020 depending on source (`G34-5`), now consolidated in **DIAN Resolution
000227 of 2025**, which compiles roughly seventy scattered resolutions into one text. 🔴 All secondary; no SAT,
SII, DIAN or gov.br page was read (`G34-1`).

**Adoption and players.** Adyen's Retail Report 2026 puts **Mexican AI-assistant shopping at 42 %, up from
15 % a year earlier**. Mid-sized LATAM retailers are moving from GenAI pilots to deployment, including
autonomous payment agents. But returns lag: **38 % of LATAM companies have implemented GenAI while only 23 %
generate measurable economic value**, and a Google Cloud / R/GA study found **80 % of major LATAM e-commerce
platforms show critical deficiencies in technical performance and AI adoption.** Named: VTEX, Stripe, Adyen,
NielsenIQ, Google Cloud, R/GA; Walmart (with OpenAI) and Alibaba have launched AI-first shopping modes. 🔴 **No
LATAM AI regulation was located in any search this pass** — the closest references were generic GDPR-style
privacy commentary. **UNMEASURED, NOT ABSENT.**

##### Opportunities — the mature-commons plane · LATAM

| Opportunity | Why it is open | What to use |
|---|---|---|
| **Brazil IBS/CBS reporting remediation inside the 2026 waves** | 🥇 **A hard production chokepoint: from 2026-08-03 a malformed NF-e/NFC-e is REJECTED, not warned.** Further waves through 2026-12-01. Every Brazilian retailer is inside this now | `Pattern 144`: [akretion/nfelib](https://github.com/akretion/nfelib) **MIT** (verified at `MIT-LICENSE`) behind a permissive platform. **Keep reform groups in config, never constants** |
| **Licence remediation as a billable first deliverable** | The reference library's licence is **genuinely ambiguous** (LGPL-3.0 + MIT concatenated) and the Odoo fiscal module is **AGPL-3.0**. **Most incumbents have never read either file** | `Pattern 145` — four numbers per licence. **A two-day audit that changes a client's architecture decision is the cheapest credibility this plane offers** |
| **Escape the AGPL on an Odoo-shaped problem** | Clients are told Odoo + `l10n-brazil` is the only compliant option. **It is not** | `Pattern 144` steps 1–5: permissive platform + `nfelib`. **The AGPL arrives through Odoo's module system, not through the fiscal task** |
| **Mexico CFDI retrieval and reconciliation at scale** | Two mature MIT libraries, one for the web service and one for the portal the WS will not serve — **and 42 % of Mexican consumers now shop with an AI assistant**, so the transaction volume is moving | [phpcfdi/sat-ws-descarga-masiva](https://github.com/phpcfdi/sat-ws-descarga-masiva) + [phpcfdi/cfdi-sat-scraper](https://github.com/phpcfdi/cfdi-sat-scraper) + [eclipxe13/CfdiUtils](https://github.com/eclipxe13/CfdiUtils), all **MIT**, all verified `eaf9b7a559ea`/859 |
| **Agent-callable fiscal rules — the region's genuine gap** | The whole LATAM agent layer is **3★ / 1★ / 0★**. [marlon-agents/reforma-tributaria-mcp](https://github.com/marlon-agents/reforma-tributaria-mcp) (MIT, 3★) is the only MCP server over Brazil's reform rules | Build on it, or build beside it. ⚠️ **[BrasilNFe/brasilnfe-mcp](https://github.com/BrasilNFe/brasilnfe-mcp)'s MIT covers the REPO only — its hosted endpoint is a commercial service** |
| **Platform-quality remediation** | **80 % of major LATAM e-commerce platforms show critical technical deficiencies**, and only 23 % of GenAI adopters see measurable value | Any permissive platform from `Pattern 144` step 4; the fiscal service stays decoupled |

⛔ **UNMEASURED in this region: no SAT, SII, DIAN, gov.br or Argentine host was read** (`G34-1`); **Brazil's
NFC-e B2B withdrawal is single-sourced** (`G34-4`); **Colombia's start year is disputed and Resolution 000227
of 2025 was never read** (`G34-5`); **no LATAM AI regulation was located at all**; **Argentina, Peru, Ecuador
and Bolivia were not searched for a fiscal-interchange instrument**; and **no LATAM procurement notice, tender
or price was found for this plane.**
#### Pass 35 (2026-12-11) — the restricted-substance retail gate

**Brazil administers this duty through a named electronic system, and it is the only place on earth with
operator-side open-source code for it.** Under **Portaria MJSP nº 240/2019**, the **Polícia Federal** controls
**141 chemical products** via **SIPROQUIM2**, through which obligated parties file **monthly** *Mapas de
Controle de Produtos Químicos* recording every input, output and manipulation of the previous month. Control
reportedly begins at **1 g or 1 mL in any concentration**. Retail carve-outs exist and are specific — ether
solutions for medical-hospital use at **≤ 60 % concentration in packages of ≤ 500 mL** are exempt.

🥇🥇 **And the code exists: `siproquim` returns 4 repositories, all genuine, all Brazilian** —
`andersonls/siproquim2-mapas` (**GPL-3.0**, PHP, 2025-11-26), `gmedeirosnet/SIPROQUIM` (no licence, PHP,
2026-06-18), `valentelucass/siproquim-v2-releases` (no licence, **pushed 2026-12-10**, the day before this
pass), `aquinocom/pf.manuais.siproquim2` (1★, no licence, 2018). **Eighth consecutive pass in which LATAM is
not last.**

**Mexico is activity-based and periodic (`G35-4`).** COFEPRIS regulates **`enajenación`** — sale to a
determinate party — under the **Ley Federal para el Control de Precursores Químicos**, with an **Informe Anual**
(COFEPRIS-03-010) due within **60 natural days** of year end, plus avisos for import (03-008), export (03-011)
and irregular activity (03-009). **No real-time retail reporting duty was found**, and the 60-day figure comes
from a **2024 circular** that may be stale.

**Opportunity.** 🥇🥇 **The region's advantage is the one thing a studio can actually finish: a monthly
reconciliation.** Brazil's *Mapa de Controle* is a reconciliation between stock movements and a filed return —
structurally identical to the occupancy certification of pass 24 and the fiscal reconciliation of pass 34, both
of which this KB already has machinery for. **The novelty is only the 141-product taxonomy and the 1 g/1 mL
floor** (`Pattern 150`).

🔵 **And the measured reason LATAM leads here is worth putting in the pitch, because it inverts the usual
story.** Brazil's duty is **monthly**; the EU's is **24 hours** and the US's is a **real-time refusal**. A
monthly file is something one developer finishes in a weekend — which is exactly why four of them exist — while
a real-time refusal is a system nobody builds speculatively. **The region with the least urgent duty has all the
code.**

🔴 **But none of it is reusable: three of four carry no licence at all and the fourth is GPL-3.0.** Read them
for the taxonomy and the form layout — facts about the regulation, not protected expression — and then write
the code. **Sell to the pharmacy chain or the distributor; the Polícia Federal receives maps, it does not buy
tools.**

**Regional AI context:** Adyen reports **42 % of Mexican consumers** now use AI assistants when shopping, up
from **15 %** a year earlier; a Google Cloud / R/GA study finds **80 %** of major LATAM e-commerce platforms
show critical technical and AI-adoption deficiencies, and one report has **38 %** of LATAM companies using GenAI
with only **23 %** seeing measurable value. **The consumer-vs-platform gap is the widest of any region** — the
same asymmetry as `intel/trends.md` #2, at its regional extreme.

#### Pass 36 (2026-12-11) — the product-identification plane: LATAM is AUTHORING this standard, and it has the highest measured penetration anywhere

🥇 **Lead with the inversion, because it is measured and it is the opposite of the region's usual framing in
this KB's competitors: 98% of products sold in stores across Mexico carry a GS1 barcode** — the highest
identifier penetration recorded anywhere in this pass — **and the global Retail POS 2D Implementation Guideline
(Release 1.1, December 2025) was CO-AUTHORED by GS1 Brasil and GS1 México staff.**

📌 **LATAM is writing this standard, not receiving it.** That is the same shape pass 33 found on the
front-of-pack warning-label plane, where LATAM legislated first and the rest of the world was still arguing.
**Two independent planes, same finding: on retail product rules, LATAM is upstream.** A studio that opens a
LATAM engagement by explaining international best practice has the direction of travel backwards.

**The commercial consequence of 98% penetration is counter-intuitive and it is the actual engagement:** a
saturated linear-barcode base is simultaneously the asset and the obstacle. Every pack already carries an
identifier, so there is no identification problem to solve — the problem is **migration** to 2D at scale across
a base that works today and has no legal reason to change. ⇒ **Sell 2D migration execution**, sequenced by
category and lane, to grocery and pharmacy chains. **Sell it as shelf-life, batch control and recall
precision**, which are the benefits LATAM operators have already demonstrated:
- **Parla Deli (Brazil)** reported a **50% reduction in food waste** after implementing QR codes with GS1
  Digital Link.
- **Jaú Serve (Brazil)** uses 2D codes to control bakery batches and expiry dates.
- Named FY26/27 programme implementers include **Courmayeur Domaine (Nestlé, Brazil)** and **Cerveza Charro
  (Mexico)**.

These are operator-side outcomes with named firms, which is a stronger reference story than any region above.

⚠️ **The gap most worth closing next pass (`G36-4`): Brazil's NF-e and Mexico's CFDI product-identification
rules were not reached.** Given that LATAM leads on penetration and that this KB's pass 34 already mapped the
fiscal-interchange plane, **the intersection — whether the fiscal document constrains the product identifier —
is the obvious next question and may be where the statutory duty in LATAM actually lives.** Scope it in
discovery; do not price it. ⚠️ **No LATAM identifier *mandate* was found**, so as in APAC the case here is
commercial, not regulatory — but unlike APAC it comes with named operators and a number.

#### Added 2026-12-12 (pass 37) — the consumer-review integrity plane in LATAM: no review-specific duty anywhere, and this is the FIFTH time the fleet has caught itself about to sell one

🔴 **Stated first because it is the whole finding: there is NO dedicated fake-review law in Brazil or Mexico,
and selling a Part-465-style compliance programme here would be selling a compliance the law does not
require.** The fleet has now made this exact error four times before — `financial` p33 (Brazil reserves),
`legal` p37 (Annex III at a private firm), `healthcare` p33 (SIUD pipeline), `media` p99 (general AI labelling)
— **and this is the fifth catch.** `37-P8` predicted all four regions had an in-force prohibition; **this is
the leg that made it a PARTIAL.**

**What IS in force, and it is not nothing.**

- **Brazil.** No federal statute written for reviews. The framework is the **Código de Defesa do Consumidor
  Art. 37**, which bans **misleading advertising including by omission**, plus the **E-Commerce Decree
  7,962/2013**. ⚠️ A secondary summary claims the decree bars platforms from influencing consumer reviews or
  misrepresenting product popularity — **unverified against the decree text; do not quote it as the rule.**
  Marketplace liability is live policy: a public call issued **2026-09-04** with a hearing on **2026-09-14**
  covered platform liability and product-regularity verification — **counterfeits, not reviews, but the same
  liability question.**
- **Mexico.** **LFPC Art. 32** — commercial information must be **truthful, clear and VERIFIABLE
  (`comprobable`)** and free of messages that mislead — plus **Art. 76 Bis** for electronic transactions.
  🥇 **PROFECO publicly warned during 2026 about fake reviews, comments and ratings on Amazon, Mercado Libre
  and Google Maps**, listing the detection signals it cares about: **abnormally concentrated perfect ratings,
  repeated comments, and incentives offered in exchange for opinions.** It runs a **"Monitoreo de Tiendas
  Virtuales"** during **Hot Sale** (May) and **Buen Fin** (November) and can fine deceptive promotions **up to
  ~MXN 6 million**. Consumers are pointed at the **Buró Comercial** to check a provider's complaint history.

⇒ 🥇 **So the LATAM product is a CALENDAR product, not a platform: a seasonal verifiability pack proving every
rating and promotional claim on the storefront is `comprobable` under Art. 32, produced before the monitoring
window opens and retained for the complaint that follows (`Pattern 162`). The sellable noun is
VERIFIABILITY — a documentation duty the client already fails — not review authenticity, which no LATAM statute
yet names.** ⚠️ **PROFECO's own published detection signals are the de-facto specification, and they are
closer to an engineering brief than anything in the Brazilian framework.**

⚠️ **Sourcing and limits.** Everything above is **secondary** (trade press, practitioner notes, Mexican news
coverage of PROFECO statements); **no DOF text, no CDC primary text, no PROFECO primary page was reachable
(`G37-1` family, thirteenth consecutive pass without a primary source).** 🔴 **This pass makes NO claim about
LATAM-origin repositories on this plane: repo origin by region was not measured (`G37-11`). That is a declared
blank — `media` p99 measured zero on its plane, and reading this section as if the same were established here
would be inventing data.**


#### Added 2026-12-12 (pass 38) — the net-quantity & unit-price plane in LATAM: the zero-code finding is confirmed, the instruments are NOT, and I am declaring that rather than asserting them

🔴 **I am splitting this region into what was measured and what was only predicted, because the sealed
envelope predicted the instruments and the searches did not confirm them.**

**✅ CONFIRMED — the zero.** There is **no open-source unit-price or net-quantity implementation serving
this region**. `"OIML R87"` = 0 globally; the Spanish and Portuguese plane vocabulary returns nothing
on-plane. The six genuine projects on the unit-price arm are EU/Balkan, North American and Australian in
origin; **not one targets a LATAM market**.

**⚠️ NOT CONFIRMED — the instruments (`G38-3`).** My sealed `38-P6` predicted LATAM holds the strongest
numeric net-content metrology — **Brazil INMETRO's net-content RTM** and **Mexico's NOM-002-SCFI** — with
zero code. The searches run this pass returned regional **AI-regulation** material and **did not confirm
either instrument's current text, number or status**. 🔴 **DO NOT CITE EITHER TO A CLIENT UNTIL THE TEXTS
ARE READ DIRECTLY.**

📌 **Why this is written as a gap and not quietly dropped:** `media` pass 100's most valuable regional line
was a caveat — it published a Spanish rectification bill while flagging it was a *proyecto, not law*. **An
informed gap is information; silence looks exactly like coverage.** The next pass can close `G38-3` in two
reads.

**✅ CONFIRMED — the regional AI and retail context:**

| Fact | Detail |
|---|---|
| **No harmonized AI regime** | No LATAM country has a fully mature, harmonized AI regime across sectors; requirements differ by country |
| **Brazil** | Main AI bill **No. 2,338/2023** passed the Senate, awaiting a rapporteur's opinion in the Chamber as of July 2026; government bill **No. 6,237/2025** proposes a national AI governance system |
| **Mexico** | **"Chapultepec Principles"** (SECIHTI/ATDT, January 2026) — **non-binding** ethics declaration |
| **Adoption** | **42% of Mexican consumers** use AI assistants when shopping, **up from 15%** a year earlier (Adyen Retail Report 2026) |
| **Pricing scrutiny** | Brazil's **CADE** algorithmic-pricing probe and consultations |

⇒ 📌 **The LATAM pitch is DISCOVERY, not compliance.** The zero-code finding is solid and sellable; the
consumer-adoption curve (15% → 42% in a year) is the strongest demand signal in any region on this plane.
**Lead with "nobody has built this for your market, and here is what your shelf prices look like to an
outside observer today" — not with a statute number this pass could not verify.**

#### Added 2026-12-13 (pass 39) — tax determination in LATAM: the fleet's sharpest `R101-1` datum, because the rate did not exist when this pass ran

🥇🥇🥇 **Brazil's 2027 CBS rate was due from the Senate by 2026-12-15 — TWO DAYS AFTER THIS MEASUREMENT.**

| Element | State as measured 2026-12-13 |
|---|---|
| 2026 test rates | **CBS 0.9% + IBS 0.1% = 1.0% combined** |
| Treatment of the test amounts | offsettable against **PIS/COFINS** ⚠️ sources disagree on whether payment is waived for compliant filers or merely offsettable |
| Invoice fields | from **2026-08-01**, **NF-e / NFC-e / NFS-e must carry CBS and IBS fields** |
| Split payment | the payment provider separates CBS and IBS **at settlement** and remits directly; **integration tests from 2026-10-15**; still being regulated by the **IBS Steering Committee (CGIBS)** |
| 2027 CBS rate | 🔴 **set by the Senate by 2026-12-15 — UNSET at the time of this pass** |
| Combined rate estimates | **~26–28%** — **estimates only** |
| Transition | phased **2026–2033** |

⚠️ **`G39-4`: Decree 12,955/2026 and CGIBS Resolution 6/2026 were NOT read directly.** Everything above is
secondary. **Not citable to a client without the primary texts.**

🥇🥇 **WHY THIS IS THE BEST `R101-1` EVIDENCE IN THE FLEET: you cannot open-source a rate table whose rate
is set by a Senate vote two days from now, and no vendor can sell you that number either.** They can only
sell the **promise to update it**. ⇒ **This is `R39-1` at its limit — a decision space whose cardinality is
not merely large but NOT YET DEFINED.** The open tier here is not empty because developers are lazy or
because there is no spec; it is empty because **the answer does not exist yet**.

⇒ 📌 **AND THAT MAKES THE REFUSAL THE SALES POINT** (`Pattern 174`). Build the plumbing — the CBS/IBS
invoice fields (schema work, where open format code exists) and the **split-payment settlement and
reconciliation**, which is the largest engineering item and is a *payments* problem rather than a tax one.
**Refuse to hardcode any 2027 rate, and say why:** *"we are building the rate as a parameter with an audit
trail, because the number is set by a Senate vote and then by the CGIBS; anyone quoting you a 2027 rate
today is quoting an estimate."*

**The LATAM code that exists is FORMAT, and it is real:**
[`TIPS-SA/facturacionelectronicapy-xmlgen`](https://github.com/TIPS-SA/facturacionelectronicapy-xmlgen)
(**115★ MIT**, NodeJS XML generator for Paraguay's SET — **the largest permissively licensed LATAM
e-invoicing repo on this plane**) and
[`CSalcedoDataBI/ubl-star`](https://github.com/CSalcedoDataBI/ubl-star) (2★ MIT, UBL 2.1 for **DIAN
Colombia** and Peppol, into a star schema). 🔴 **No open engine determines Brazilian CBS/IBS. Searched; the
reason is in the row above, not in the commons.**

📌 **Regional AI context, and it is unusually strong this cycle:** the **Adyen Retail Report 2026** puts
**42% of Mexican consumers using AI assistants when shopping, up from 15% a year earlier**; medium-sized
LATAM retailers are moving from GenAI pilots to full deployment, yet **38% of LATAM companies have
implemented GenAI and only 23% generate measurable economic value**; a Google Cloud / R/GA *Retail Garage
2026* study found **80% of major LATAM e-commerce platforms have critical deficiencies in technical
performance and AI adoption**. **Walmart with OpenAI and Alibaba launched AI-first shopping modes that
pushed Mexican merchants toward generative engine optimisation.**

🔴 **`G39-11`: no LATAM-specific AI retail REGULATION was located** — the only regulatory reference the
regional sweep returned was a vendor's mention of **GDPR**, which is European. **The gap is stated rather
than filled: LATAM's live regulatory energy on this plane is FISCAL, not AI.** ⇒ **That is itself the
positioning: in LATAM, sell tax-reform readiness; in EMEA, sell AI-Act transparency. Swapping those two
pitches across the Atlantic is the most expensive mistake available on this plane.**

#### Denied-party & export-control screening plane — added 2026-12-13 (pass 40)

🥇🥇 **LATAM is the emptiest arm on this plane, and the cause is structural rather than a shortage of
developers: the binding list is authored in Washington.**

**On-plane open-source repositories keyed to a LATAM list, at ≥10★: ZERO.** The only LATAM-keyed artefact
at any star level is [jdcarvalho/brazilmcp-mcp-server](https://github.com/jdcarvalho/brazilmcp-mcp-server)
(**3★, MIT**, read in bytes — Brazilian KYB company data for AI agents). **Below the floor: an informed gap,
not a foundation.** This is a **measured** zero — `"denied party"`, `sanctions screening`, `ofac`,
`restricted party` and `"consolidated screening list"` were all censused, and no Brazilian, Mexican,
Colombian or Argentine screening engine appeared in any of them.

**What actually binds a LATAM retailer in 2026 is US action:**

| Date | Action | Who |
|---|---|---|
| **2026-05-28** (effective **2026-06-05**) | Designated **SDGT and FTO** | **PCC** (Primeiro Comando da Capital) and **Comando Vermelho** — Brazil-based |
| **2026-07-15** | Designated **SDGT and FTO** | **Juárez Cartel** and **Los Viagras** — Mexico-based |
| Standing | National financial-sanctions list | **Mexico — CNBV**; Mexico ranks high on listing volume at **1,252 entries**, mostly driven by US action |

⚠️ **One source notes FTO sanctions are "not strictly list-based"**, which matters operationally: a
name-match engine does not discharge an FTO exposure on its own.

⇒ 🥇 **`R40-1`'s regional corollary, new this pass: when the canonical corpus is published by a FOREIGN
regulator, the local open tier does not form even though the duty binds locally.** The incentive to
consolidate sits with whoever is liable *and* can read the publication; in LATAM the first is local and the
second is not. **That is the clearest regional prediction `R40-1` makes, and it is the one to test next.**

📌 **So the LATAM engagement is the US regime, operated locally** — and that is a *stronger* sale than it
looks, because the client's exposure is to a regulator it cannot call. Deliver: the MIT corpus self-hosted
in-region, `moov-io/watchman` behind the checkout, and `Pattern 179`'s conformance suite in Portuguese and
Spanish. 🔴 **`G40-1`: no Brazilian, Mexican or Colombian primary regulator was read; the CNBV list and the
designation dates above are secondary.**

📌 **Adoption context:** Adyen reports **42% of Mexican consumers** using AI assistants when shopping, up
from **15%** a year earlier; **38%** of LATAM companies have implemented generative AI but only **23%**
generate measurable economic value; and a Google Cloud / R/GA study found **80% of major LATAM e-commerce
platforms show critical deficiencies** in technical performance and AI adoption. **That 80% is the
integration opportunity this plane plugs into.**

#### Added 2026-12-13 (pass 41) — restricted substances: the region is PRE-PLATFORM, and that is precisely the opportunity

**The mandate, dated.** **Brazil's Law 15.022/2024** created a **National Inventory of Chemical
Substances**: substances manufactured or imported at **≥ 1 tonne/year**, alone or in mixtures, must be
registered. **As of January 2026 the implementing regulations remain in DRAFT**, the registration platform
is under development and expected operational **~late 2027**, with a registration window of roughly **three
years** after. Obligations fall on Brazilian manufacturers and importers but reach the whole supply chain,
including foreign companies whose substances enter the market. For consumer products specifically, **CONAMA
Resolution 516 of 2026-07-08** sets national restrictions on hazardous substances in **electrical and
electronic equipment** — 🥇 **a RoHS analogue, and the most directly retail-relevant substance rule in the
region.** **PL 3169/2026** is pending and would require **endocrine-disruptor labelling** for products
aimed at babies, children and pregnant women. **Mexico** reclassified pseudoephedrine, norpseudoephedrine,
GBL and GHB as controlled substances (General Health Law amendment, January 2026, effective **2026-07-14**)
and is **eliminating Erythrosine (Red No. 3 FD&C, SIN 127)** from permitted food colorants with a
**24-month** reformulation and sell-through window. An April 2026 change granted a **10-year** data
protection period for new agricultural chemicals.

🥇🥇 **The opportunity is a timing asymmetry no other region offers: the obligation is law and the platform
does not exist yet.** A client with a Brazilian catalogue has **roughly 18 months before the registry
opens** and then a three-year window. **The deliverable now is a substance inventory the client does not yet
have — ≥1 t/y screening across their own BoM — which is useful immediately for EMEA and APAC and becomes the
Brazilian filing when the platform opens.** 🥇 **One piece of work, three regions, and the Brazilian clock
is the forcing function that justifies the budget.** Nothing else on this plane sells that way.

🥇 **Second opportunity: CONAMA 516/2026 is a RoHS analogue, so the EMEA work ports.** A client already
answering EU RoHS for EEE has most of the determination logic; what changes is the **list version and the
jurisdiction row**, not the engine — exactly what `R41-1` predicts. **Price it as a corpus extension, not a
project.**

⚠️ **Supply, measured — and this region is the thinnest of the four, as predicted (`41-P9`).** No
LATAM-specific open-source substance-compliance project was found at any star level. The single artefact
with a Spanish-language on-plane description is
[`lordmacu/echa-svhc`](https://github.com/lordmacu/echa-svhc) (*"Consulta la Candidate List (SVHC) de ECHA
por número CAS"*) — **0★, NO licence file**, and it targets the **EU** list, not a LATAM one. 🔴 **An
informed gap: searches in both English and Spanish returned regulation and consultancy coverage, and zero
repositories.**

🔴 **Citability (`G41-5`): no Mexican general chemical inventory or consumer-product substance-restriction
regime was located at all** — only the three sector-specific changes above. Brazil's "late 2027" platform
date and three-year window come from **one** consultancy source and should be treated as directional.
Sources also disagree on bill numbering for the pending labelling bill; **cite the existence of the regime,
never an article number.**

#### Added 2026-12-13 (pass 42) — tariff classification: LATAM is the STRONGEST region on this plane, and it inverts eleven passes of this KB's own precedent

🥇🥇🥇 **The finding that reverses the fleet's regional hierarchy.** Every prior pass in this KB placed
LATAM last for open supply. **On this plane it holds the largest permissive compliance artefact the KB has
ever measured.**

| Repo | ★ | Licence (byte-verified) | What it is |
|---|---|---|---|
| `github.com/ReceitaFederal/calculadora-rtc-regime-regular` | **1,407** | **MIT**, 1,081 B, `90d1c63b0150` | 🥇 **Brazil's federal tax authority's OWN engine** for CBS / IBS / Imposto Seletivo under **LC 214/2025** — REST + Swagger, official tables, per-item error observability, unified NF-e/NFC-e/NFS-e tax base, XML generation, **XSD validation**, CST and `cClassTrib` |
| `github.com/ReceitaFederal/calculadora-rtc-simples-nacional` | **940** | **MIT**, same hash | The same engine for **Simples Nacional** |
| `github.com/ReceitaFederal/calculadora-rtc-gerador-danfse` | **758** | **MIT**, same hash | Official **DANFSe** generator |

**3,105★ of MIT state code.** For comparison, pass 41's entire restricted-substance **decision** tier
topped out at **3★** — a ratio of ≈ **469×**. Publication was authorised by **Portaria Cotec nº 342/2026**
⚠️ (dated **12/11/2026** by one source, announced **16/11/2026** by another — `G42-8`; **the repositories
are first-hand and byte-verified, the Portaria is not**).

**The community tail that the mandate produced — eight repositories, and only one is permissive:**
`DaccioZilla/Tributa-es-por-NCM` (7★, none) · `Titus-System/Nexa` (2★, none) ·
`marcusolive/agente-classificacao-fiscal-produtos` (1★, none — NCM from invoices) ·
`clepta2/ncmfiscal-pro` (1★ — 🔴 **bytes say "todos os direitos reservados": PROPRIETARY**, `R42-5`) ·
`Arlan-O/ncm-classifier-automation` · `leoheusi1803-ai/canton-scout` · `pedrodenadai29/ncm-auditor`
(pushed **2026-12-13**) · `UiWill/calculadora-reforma-tributaria` (**MIT**, 1,080 B — a thin proxy over the
RFB engine for multi-NCM queries). Also Colombia: `JuanJoseVelez26/Clasificode` (1★, none) and the
Dominican Republic: `MarielyRoa/ImportCostPro` (2★, none).

**The clock.** **NCM remains mandatory on every product NF-e** — and its role changed: it now **drives the
IBS and CBS rates**, not merely classification. **`cClassTrib` is required per NF-e item** (**Nota Técnica
2025.002**); **Ato Conjunto RFB/CGIBS nº 4/2026** made the fields mandatory for CRT-3 filers from
**2026-08-03**, with **rejection deferred — the obligation was not**. **TIPI** was updated by **ADE RFB
nº 1 of 2026-01-30**, and **extinct NCMs trigger Rejeição 778**. ⚠️ Start dates conflict (Jan 2026 test
rates 0.9%/0.1% vs 2026-08-03 fields; Simples Nacional cited as 2027-03-01) — `G42-5`.

🥇 **Why this region and not the others — `R42-7`.** Brazil has **both** factors: a state that published,
**and** a hard-dated mandate over the entire Brazilian developer population. The UK published too and got
**6★**, because its ruling service serves a few hundred people. **State publication creates the artefact;
the deadline and the developer population create the attention.**

**Opportunity — the sharpest on the plane, and the publisher has explicitly left it open:** the RFB states
its calculator **does not replace enterprise systems** and is a **single reference** to reconcile against.
⇒ 🥇 **Sell ERP-vs-official-engine reconciliation**: run a client's catalogue through
`calculadora-rtc-regime-regular`, diff against their ERP, and deliver the dated evidence record.
**Do not reimplement CBS/IBS** (**Pattern 188**). **Adoption context (secondary):** Adyen reports **42%** of
Mexican consumers using AI assistants when shopping, up from 15% a year earlier; **38%** of LATAM companies
have implemented generative AI but only **23%** report measurable value; a Google Cloud / R/GA study found
**80%** of major LATAM e-commerce platforms show critical technical or AI-adoption deficiencies.

#### Added 2026-12-13 (pass 43) — deforestation-free due diligence: the most exposed region on earth, the best-organised exporter sector in the world, and its largest open artefact grants nothing

**The exposure:** Brazil is the most EUDR-exposed exporter on the plane, and the EU's share of Brazilian
coffee shipments **rose to 47.1% (Jan–Apr 2026) from 42.4% in the same period of 2025** — exposure
increasing as the deadline arrives. 🔴 **EU deforestation rules start 2026-12-30 for Brazilian exports.**

🥇 **And the sector is further ahead than any open-source census would suggest.** Cecafé (the Brazilian
Coffee Exporters Council) is reported as the **best-organised country sector** for EUDR readiness, running
a traceability platform built with **Serasa Experian** that monitors **265,000 coffee growers**. ⚠️ The
federal government was expected to designate **Agro Brasil + Sustentável (AB+S)** via **Camex** as the
official national mechanism — **this pass could not confirm the designation was finalised (`G43-5`)**.

⚠️ **The CAR trap, and every source agrees on it:** the **Cadastro Ambiental Rural** is *environmental
registration, self-declared*. It is **not** a land title and it **does not prove the absence of clearing
after 2020-12-31**. Use CAR as a **starting layer, never as proof** — a studio that equates CAR with
compliance has mis-sold the engagement.

**What LATAM actually publishes, measured:**

| ★ | repo | licence | reading |
|---|---|---|---|
| **116** | `github.com/mapbiomas-brazil/user-toolkit` | 🔴 **NONE** (confirmed over full tree) | 🔴 **The region's largest artefact is archived and grants nothing** |
| **66** | `github.com/datazoompuc/datazoom.amazonia` | ⚠️ NOASSERTION | R package for Amazon deforestation/land-use data |
| **13** | `github.com/farmanalytica/meucadastrorural` | ✅ **MIT** | 🥇 **The region's best permissive artefact: public CAR/SICAR consultation, property boundaries, KML** |
| **1** | `github.com/Treevu-ai/RWA_EUDR_PERU` | ⚠️ NOASSERTION | Peru — the only non-Brazilian national artefact |
| **0** | `github.com/3erMundo/monitoreo-eudr-cacao` | 🔴 NONE | The only Spanish-language artefact on the whole plane |

**The PRODES tier, found only by searching in Portuguese** (`PRODES desmatamento` = **26 repos, ceiling
2★**, all academic or GIS analysis): `Almeidadp/desmatamento-amapa-prodes` (MIT),
`sdesena/geodatabase-for-deforestation-analysis` (GPL-3.0), `perymonteiro/comparador_prodes` (MIT).
🥇 **The English census returned none of these.** Errand 2 paid for the second consecutive pass.

🥇🥇 **The regional lesson, and it corrects an over-read from last pass.** Pass 42 found LATAM holding
**3,105★ of MIT state code** on tariff classification and declared LATAM the strongest region, inverting
eleven passes of precedent. **On this plane, one pass later, LATAM's ceiling is 116★ and unlicensed.**
⇒ **The variable was never the region.** Pass 42's strength came from a Brazilian mandate binding *every
business in the country* (NF-e/NCM); EUDR binds a few thousand exporters. **Same region, same state, 27×
less supply — because the duty-bearing population is smaller.** That is `R43-2` at regional scale, and it
is why "LATAM is strong/weak" is not a finding anyone should carry between planes.

**Opportunity (LATAM):** the **exporter-side plot dossier**. ✅ `farmanalytica/meucadastrorural` (MIT) for
CAR/SICAR boundaries + `forestdatapartnership/whisp` (MIT) for the post-2020 verdict + PRODES/DETER as the
Brazilian corroborating layer. The sellable product is **the evidence pack a Brazilian cooperative hands
its EU buyer** — not another dashboard. ⚠️ Price in that CAR is self-declared and must be cross-checked
against PRODES, which is exactly the step the 2★ academic repos perform and no commercial product packages.

⚠️ **Date and classification conflicts to respect:** one secondary source lists **Brazil as high risk** —
it predates Implementing Reg (EU) 2025/1093 and is **wrong**; Brazil is not among the four high-risk
countries. **Cite the regime, not a scraped tier (`G43-4`).**


#### Pass 44 (2026-12-13) — textile fibre-composition labelling: a harmonised regional regulation, a 30% carve-out, and an unverifiable ordinance

**The duty.** The regional instrument is **Mercosur GMC Resolution 62/2018**, which **revoked GMC Res.
33/07**. Nationally: **Brazil — Portaria Inmetro 118/2021** (*Regulamento Técnico de Etiquetagem de Produtos
Têxteis*, 11 March 2021); **Argentina — Resolución 549/2021**. The label must carry the manufacturer's or
importer's name/brand and **CNPJ**, country of origin, **fibre composition**, care instructions and size,
with fibres and percentages **in descending order**. Tolerance is **3 percentage points per fibre**.
🥇 **And a carve-out with no counterpart in any other region: up to 30% of the product's mass needs no
composition declaration — except for linings.** ⚠️ **The 3 pp and 30% figures come from labelling-industry
blogs, not the official text** (`gov.br` and `normas.mercosur.int` both fail to resolve).

🔴 **`G44-1`: one commercial source cites a "Portaria Inmetro nº 26/2026" approving a new textile labelling
technical regulation. No official source confirms it, and Portuguese- and Spanish-language searching did not
corroborate it.** **Treat 118/2021 as in force and do NOT cite article numbers from 26/2026 — it may not
exist.** This is the same shape as `media`'s Brazilian VOD bill-number conflict one pass earlier.

**Supply.** 🔴 **Empty.** No Portuguese- or Spanish-language on-plane repository surfaced at any star level.
Pass 42 found LATAM holding **3,105★ of MIT state code** on the NF-e/NCM plane; pass 43 found its ceiling at
**116★ and unlicensed**; **this pass finds zero.** ⇒ 🥇 **Three consecutive passes, three different regional
verdicts, on three different duties. Pass 43's rule holds and is now confirmed from the empty end: never
carry a regional verdict between planes.** What drove pass 42 was a mandate binding *every business in
Brazil*; textile labelling binds a few thousand importers and manufacturers.

**The opportunity.** The **30% carve-out plus the 3 pp tolerance** means a LATAM renderer is **genuinely
different code**, not a translation of the EU one — the only region where part of the garment can lawfully go
undeclared. For a Globant engagement this is the clearest argument for **Pattern 200's four-renderer
architecture** over a single parameterised template: a client who models LATAM as "EU with different words"
will over-declare, and a client who models it as "EU with a 30% discount" will mis-handle linings.

**Wider regional context.** Adyen's Retail Report 2026 puts **42% of Mexican consumers using AI assistants
when shopping, up from 15% a year earlier**. Enterprise maturity lags: **38% of Latin American companies have
implemented generative AI but only 23% report measurable economic value**, and a Google Cloud/R/GA study
found **80% of major LATAM e-commerce platforms show critical deficiencies in technical performance and AI
adoption**. Euromonitor expects Mexican retail sales **+40% over five years**, about **15 points above the
regional average**. Walmart (with OpenAI) and Alibaba launched AI-first shopping modes, pushing Mexican
merchants toward generative engine optimisation. 🔴 **No LATAM-specific AI regulation surfaced at all — the
only regulatory reference in the whole regional search was a vendor's mention of GDPR, an EU instrument.
That is a gap, not an absence of rules.**


### Pass 45 — hallmarking: the region where the duty is a POSTED NOTICE, and the region where it could not be found at all

🔴 **Searched in Spanish and Portuguese. One mandate located, one blank, and the blank is written down
rather than smoothed over.**

**Mexico — a minimum and a notice, not a mark.** **NOM-033-SCFI-1994** sets a **minimum of 10 karats** for
gold articles and requires jewellers to **display a visible karat↔milésimas equivalence notice** in the
shop. 🥇 **That is the only duty measured anywhere on this plane whose compliance artefact is a SIGN ON A
WALL** — a field definition rendered as point-of-sale disclosure. ⚠️ **`G45-8`:** one secondary source
states NOM-033-SCFI-1994 was replaced by **NOM-033/1-SE-2020**, published December 2021; **no official DOF
confirmation was obtainable.** Adjacent and dated: the **LFPIORPI** AML regime for jewellers saw a
regulatory reform published in the **DOF on 2026-03-27**, with thresholds expressed in UMA (reported as
**805 UMA** for identification and **1,605 UMA** for SAT reporting, vendor-summarised).

**Brazil — 🔴 nothing located.** A full Portuguese query across Inmetro, ABNT, *teor*, *quilate* and
*marcação* returned **consumer blogs and a testing laboratory's marketing page only**. ABNT alloy
standardisation and Inmetro enforcement of karat marking are **asserted by commercial sources and by no
official one**. **`G45-1`: no Brazilian hallmarking or karat-marking mandate was found. This is an
informed gap, not coverage** — and on the largest retail market in the region it is the most expensive gap
in this pass.

**AI-retail context.** Adoption is uneven and measurable returns are concentrated in product discovery and
customer service: **38% of LATAM companies have implemented generative AI, only 23% generate measurable
economic value**. In Mexico, consumers using AI assistants while shopping reached **42%, up from 15% a year
earlier**; a Google Cloud/R⁄GA study found **80% of major LATAM e-commerce platforms show critical
technical-performance and AI-adoption deficiencies**. 🔴 **No national AI law located for Mexico or Brazil
in this pass's searches**; the only governance reference found was companies aligning to GDPR as a de facto
standard, plus Visa's Trusted Agent Protocol on the payments side.

**Opportunities, placed.**

1. 🥇 **Mexico: the posted-notice duty is a digital-signage and PIM problem, and it is trivially
   automatable.** A karat↔milésimas conversion display, generated from the catalogue and versioned for
   audit, satisfies a real obligation in an afternoon. Bundle it with the **claim-substantiation**
   pipeline sold in North America — same artefact, different renderer.
2. 🥇 **Brazil: sell the DETERMINATION of the obligation before selling compliance with it.** When a
   regulator's own position cannot be established from outside the country, the first deliverable is a
   **sourced legal baseline with citations** — and the studio that produces it holds the only such
   document in the market. **Price the research, not the build.**
3. **The AML adjacency is the warmer door in both countries.** Jewellers are a designated vulnerable
   activity under LFPIORPI with a **2026-dated** reform; the buyer who must now identify and report is the
   same buyer who owns the product master. Enter through AML, extend into marking.
4. ⚠️ **Do not assume the EMEA or India designs transfer.** Neither Mexican nor (as far as can be
   established) Brazilian law requires a struck mark or a per-item identifier. **A product built around a
   HUID field has nothing to sell here.**

### Pass 46 — warranty terms: the region with the most completely specified data structure on the plane, and one repository to show for thirty years of it

**🥇 LATAM is not a gap on this plane — it holds the second-oldest mandate on it, and the most enumerated
one.** Mexico's **LFPC art. 78** requires the *póliza de garantía* to be issued **in writing, clearly and
precisely**, stating **at least six things**: *alcance, duración, condiciones, mecanismos para hacerlas
efectivas, domicilio para reclamaciones, establecimientos o talleres de servicio* — and to be **delivered at
the moment the good or service is received**. **Art. 77** sets a floor of **60 days**. **Art. 79** makes the
guarantee enforceable against the *proveedor*, the *productor* **or** the *importador* alike, and puts the
cost of any displacement on the supplier. Brazil's **CDC (Lei 8.078/1990)** **art. 50** names the document —
the ***termo de garantia*** — and requires it in writing with its terms, period, place and form of use;
**art. 26** sets the legal guarantee at **30 days** (non-durable) and **90 days** (durable). All
**secondary**.

🥇 **Six enumerated statutory fields is a more completely specified data structure than anything North
America requires** — and it has existed for three decades.

**🔴 The supply.** `"termo de garantia"` returns **3 repositories**, all on-plane, **two at 0★**, and all
three are *companies publishing their own warranty document* rather than implementations
(`casacontente/termo-garantia`, `calmeidaclimatizacao-ctrl/garantia`, plus
`gabrifgaraujo/app-controle-garantia` ★4, a React consumer app for filing one's own receipts).
`"poliza de garantia"` returns **1**: `kartegen/autowarranty`, ★0, no licence, last pushed **2022**.
**Thirty years, six statutory fields, one abandoned repository.**

**⚠️ Two instabilities a studio must not hard-code.** **`G46-2`** — Brazil's combination rule has **three
readings in circulation**: that art. 26's 30/90 days begins only *after* the contractual term expires (an
MPCE reading citing STJ reasoning), that the two are *added together* (a Jusbrasil reading), or a flat 90
days for everything (a Procon-ES page that contradicts every other source). **`G46-3`** — a Mexican Senate
initiative would amend **LFPC arts. 77, 78, 79 and 81**, e.g. to require the póliza to state a repair
deadline; **it is an initiative, not law.** ⇒ 🥇 **`R46-2`: build the schema, configure the arithmetic.**

**Regional context, placed.** Adyen's Retail Report 2026 finds **42%** of Mexican consumers now use AI
assistants when shopping, up from **15%** a year earlier; a Google Cloud / R/GA study finds **80%** of major
LatAm e-commerce platforms deficient in technical performance and AI adoption. 🔴 **`G46-5`: the mandated
regional search returned NO national AI regulation at all** for Brazil, Mexico, Chile or Colombia — only a
passing reference to GDPR-style privacy norms. **Written down rather than implied.**

**🥇 The opportunity.** The enumerated-field model is **already specified by statute** — the rarest
precondition in this KB, because the client's lawyers cannot argue about the schema. And the **80% technical
deficiency finding is the lever**: the same engagement that fixes a LatAm storefront's performance can carry
the *termo de garantia* / *póliza* generator as a low-cost, legally grounded module. ⚠️ **But price it as a
module, never as a compliance-driven sale: no clock exists in either country**, and this pass's central
result is that **without a clock nobody buys** (`R46-1`).

#### Allergen declaration — pass 47 (region: LATAM)

**LATAM has real, old, specific allergen law and zero repositories implementing it — and unusually, it also
has published evidence of its own non-compliance.**

**Brazil.** **ANVISA Resolução RDC nº 26/2015**, published in the **DOU nº 125 of 2015-07-03**, applies
**complementarily to RDC nº 259/2002** (general prepacked labelling) rather than replacing it — so the
allergen duty and the labelling duty are **two instruments that must be read together**, which is itself a
modelling constraint. Covered: **wheat, rye, barley, oats and their hybridised strains; crustaceans; eggs;
fish; peanuts; soy; milks of all mammals; almonds, hazelnuts, cashews, walnuts, pistachios** and other tree
nuts — and, distinctively, **natural latex**. 🥇 **A precautionary ("pode conter") statement must be based on
an Allergen Control Program (*Programa de Controle de Alergênicos*)** — i.e. Brazil requires a *process*
behind the hedge, not merely the words. ⚠️ **No later amending resolution was checked (`G47-3`).**

🔴 **The compliance evidence, and it is the hardest number on this plane.** A peer-reviewed analysis of **303
products consumed by young children** found **only 33.1% carried the mandatory statement for all allergenic
ingredients actually present**. **Two thirds non-compliant, on a duty in force since 2016.**

**Mexico.** **NOM-051-SCFI/SSA1-2010**, as modified in 2020 with phases running to a third phase from
**2025-10-01**, requires allergens to be declared **at the end of the ingredient list**, in visible type,
introduced by **"CONTIENE:"** or **"PUEDE CONTENER"**, **bolded** — GS1 Mexico's worked example reads
**`CONTIENE: SOYA (ACEITE)`**. The older *"elaborado en equipo que procesa…"* formulations were replaced by
this fixed pair of openers.

🥇🥇 **The cross-region incompatibility, stated precisely, because it is the finding a studio can sell.**
**The EU emphasises the allergen INSIDE the ingredient list (Art. 21, by font/style/background colour).
Mexico appends a SEPARATE prescribed statement AFTER the list, in bold, opening with one of two fixed words.
The US permits either a parenthetical after the ingredient name — "natural flavor (sesame)" — or a "Contains"
statement adjacent to the list.** ⇒ 🔴 **These are not three renderings of one artefact; they are three
different artefacts over the same fact.** A single `allergens[]` array on a product record satisfies none of
them without a per-jurisdiction renderer, and **the EU's is the only one that cannot be satisfied by appending
text at all** — it requires mutating the typeset of an existing string.

**Supply.** `"RDC 26/2015"` = **0 repositories**. Searches in Portuguese and Spanish surfaced regulatory
summaries, ANVISA's own guidance booklet (*Rotulagem de alimentos alergênicos*, 5th ed. 2017) and academic
compliance studies — **but no code**. The only Spanish-language on-plane artefact is
[ivangm123/Don-Kebab-Implementacion](https://github.com/ivangm123/Don-Kebab-Implementacion), a single-venue
regulatory-compliance audit (no licence in root tree), and it is **EU-facing, not LATAM-facing**.
⇒ **LATAM is the emptiest region on this plane, and it is empty by measurement, not by omission.**

**Opportunity (LATAM).** 🥇 **The 33.1% figure IS the sales motion, and it is unusually strong because it is
peer-reviewed rather than vendor-sourced.** A Brazilian grocer or manufacturer can be shown a published
finding that two thirds of a product category misses a duty that has been in force for a decade, with ANVISA
guidance and PROCON exposure behind it — this is the rare engagement where the **audit** sells before the
**build**. Concretely: (1) an **allergen-declaration auditor** over existing product catalogues, which is a
read-only, low-risk first engagement; (2) the **`CONTIENE:` / `PUEDE CONTENER` renderer for Mexico**, which is
genuinely trivial code and therefore should be bundled, never quoted; (3) the **Programa de Controle de
Alergênicos**, which is where the actual money is — Brazil requires a documented control process behind every
"pode conter", and that is a workflow-and-evidence system, not a label. ⚠️ **Quote LATAM as an audit-led
engagement; the renderer alone is a week of work and no buyer will pay for it.**

#### Pass 48 — cosmetic safety: the region has a real permissive regulator ecosystem, it is 100% medicines, and that is the cleanest proof `R48-1` has

**Region: LATAM.** LATAM looked empty on this plane and **is not** — and the reason it looks empty is the
pass's most tightly controlled finding.

**Measured, and measured fairly before being written down.** Three cosmetic-specific queries, two of them in
Portuguese, returned **zero**: `ANVISA cosmeticos` = **0**, `cosmeticos rotulagem ingredientes` = **0**,
`cosmetic regulatory compliance brazil` = **0**.

**Then the control.** The bare regulator token `ANVISA` returns **364 repositories**, with a genuinely healthy
permissive top tier:

| Repo | Stars | Licence | Subject |
|---|---|---|---|
| [iuryLandin/bulario-api](https://github.com/iuryLandin/bulario-api) | 101 | MIT | API over the regulator's **medicine package-insert** database |
| [hevertonfreitas/bulario](https://github.com/hevertonfreitas/bulario) | 21 | MIT | Library for searching package inserts |
| [andfranca/ciencia-de-dados-anvisa](https://github.com/andfranca/ciencia-de-dados-anvisa) | 17 | MIT | Regulator-data science corpus |

🥇🥇🥇 **One agency. Two product classes. Opposite outcomes. Brazilian developers are willing and able to
build permissive, well-starred tooling on this regulator's data — and have built NONE for cosmetics.** The
difference is not capability, language, market size or regulatory interest. It is that the agency
**publishes the medicine package-insert database openly** and does **not** publish cosmetic safety dossiers.
**Every confound except publication is held constant, which makes this the cleanest confirmation of `R48-1`
in the pass** — better than the three-limb comparison, because here even the regulator is the same.

**The clock, and it is the most recent in the fleet.** Artisanal-production rules for cosmetics, perfumes
and personal-hygiene products — dispensing with registration/notification but **mandating a label carrying
the ingredient list and an explicit artisanal marking** — are reported in force from **2026-12-04, nine days
before this pass**. The 2026 restricted- and prohibited-substance lists were internalised from the regional
bloc's resolutions during 2026, with an **18-month adequacy window** for already-regularised products, and a
further public consultation open on the second part of the restricted list. **INCI remains mandatory on the
label**, and the agency publishes an **INCI translation panel** — 🥇 **a published, official artefact, and
therefore exactly the kind of thing `R48-1` predicts code will appear around. None exists yet.**

⚠️ **`G48-2`: sources conflict on the publication dates of the 2026 substance-list resolutions (11 June vs
3 July 2026), and the in-force date above is reported by a secondary source. DO NOT CITE RESOLUTION OR
ARTICLE NUMBERS FOR THIS REGION FROM THIS PASS** — confirm against the official gazette first.

**Opportunity.**

1. 🥇🥇 **The highest-confidence build on this plane in any region: an open, permissive client over the
   agency's published INCI translation panel.** The precedent is proven at **101 stars with an MIT licence**
   in the same agency's medicines domain, the artefact is official and public, and the cosmetics equivalent
   is **empty**. This is a template that has already worked, pointed at a gap that has already been
   measured.
2. **Artisanal-producer compliance tooling**, newly in force and aimed at exactly the long-tail SMB segment
   that has no compliance vendor: label generation with mandatory ingredient list and artisanal marking.
3. **Bloc-harmonisation delta tracking** — the substance lists arrive as regional resolutions internalised
   nationally with an adequacy window, so portfolio impact sweeps have a defined deadline to sell against.

**Wider regional context.** Mexico shows the sharpest consumer shift: **42% of consumers now use AI
assistants when shopping, up from 15% a year earlier**. Regionally, **38% of companies have implemented
generative AI but only 23% report measurable economic value**, and one study found **80% of major regional
e-commerce platforms show critical deficiencies** in technical performance and AI adoption. 🔴 **Regulation
is the measured gap: this pass found essentially nothing on AI-specific rules for retail in the region
beyond general data-protection alignment. That is an informed gap, not coverage — a national-AI-law sweep
across Brazil, Mexico, Chile and Colombia is the single highest-value missing input for a LATAM engagement.**
## Globant positioning

1. **Lead with protocol reachability, not models.** The scarce skill is making a retailer's catalogue and
   checkout completable by an agent across UCP *and* ACP. The permissive reference implementation exists;
   almost nobody has deployed it.
2. **Sell the EMEA deadline now** — Article 50's 2 Dec 2026 transitional date is immediate, concrete and
   requires disclosure/labelling work that is fast to scope.
3. **Own the LATAM merchant gap.** "Agents can browse but cannot buy" is a measured, regional,
   buildable finding, and Globant's LATAM footprint is the natural advantage.
4. **Build the price/markdown engine as proprietary IP.** It is the one high-value retail capability with no
   open-source floor — permissive platform underneath, Globant IP on top.
5. **Bring the ROI gap honestly.** 95% adoption / 5% scalable ROI in EMEA is the argument for a delivery
   partner over another pilot.

### Added 2026-11-22 (pass 2) — positioning that follows from the store plane

6. **Lead with fiscalisation, not with agents, in LATAM and EMEA.** It is the only retail capability that is
   legally compulsory, dated, country-specific and already well supplied with open source — which means the
   engagement is integration and licence judgement, not R&D, and it cannot be deferred by a client.
7. **Own the AGPL inversion as a differentiator.** "Odoo is LGPL so your modules stay closed" is the
   industry's standard line and it is wrong for any deployment that needs a LATAM fiscal localisation
   (`OCA/l10n-*` are all AGPL-3.0). Being the partner who catches that before the contract is signed is
   worth more than any model benchmark.
8. **Build the till-to-fiscal join.** A permissive POS exists (`opensourcepos`, MIT) and permissive fiscal
   libraries exist (Mexico MIT, Brazil Apache-2.0). The connector between them does not exist in usable
   form in any LATAM country. Small, concrete, reusable across clients.
9. **Make store vision non-identifying by construction, and say so.** It removes BIPA/state biometric
   exposure in North America, it sidesteps the EU AI Act's biometric-categorisation questions, and it is
   the only way to enter a category where open source offers nothing (`loss prevention` → 0 repos,
   `footfall counting` → 0 repos).
10. **Treat shelf, queue and roster as product, not integration.** The only maintained components are
    generic (Timefold Apache-2.0; `supervision` MIT); the retail-specific layer is student projects on
    AGPL-licensed YOLO weights. Price and describe it as IP development — this is now the second confirmed
    proprietary-IP zone in retail alongside markdown/assortment optimisation.

### Added 2026-11-22 (pass 3) — positioning that follows from the retail media plane

Retail media is the first plane this KB has mapped where **the money is
enormous and the open-source floor is absent.** The product-data plane had a
floor (GS1, EPCIS). The store plane had one (POS, fiscalisation). Retail media
has **one repo matching `retail media stars:>=50`, and it is a 2020 ML
tutorial.**

1. **Sell assembly, not integration.** There is no retail media platform to
   configure. The capability is composed from `prebid-server` + `uid2-operator`
   + `meridian`/`pymc-marketing` + `pinot`/`superset`, all Apache-2.0, all
   committing within four days of this pass. The assembly *is* the deliverable,
   which is a better commercial position than layering on a vendor platform.
2. **Own the clean room, because nobody maintains one.** Every open-source data
   clean room found is dormant 752–1258 days, in the segment vendors call the
   fastest-growing part of retail media (measurement & attribution, 22.6%
   CAGR). The primitives are alive and permissive. **This is the single
   strongest build-proprietary-IP position in the retail KB**, alongside
   markdown/assortment optimisation (cycle 8) and shelf vision (pass 2).
3. **Be protocol-neutral, but notice the asymmetry.** Cycle 8's conclusion that
   neutrality beats betting on a winner still holds for commerce. In
   advertising, AdCP has 8,610 refs and commits today while `IABTechLab/AAMP`
   has **two files**. Hedging is cheap; pretending the two are equivalent is
   not. Build on AdCP, keep the adapter boundary, revisit if AAMP ships code.
4. **Licence audit per deployed component, not per project.** Snowplow is the
   case to cite in any engagement review: Apache-2.0 on the umbrella repo,
   **Snowplow Limited Use License on the collector and enrich services that
   actually run**, BSD-3 on the browser tracker, and a 0-byte `LICENSE.md`
   beside the real one.
5. **Governance sells in North America; labelling sells in EMEA.** NA has a
   measured deployment-versus-control gap and no binding statute, so governance
   is a consulting product. EMEA has Article 50 in force since 2026-08-02, a
   provider marking duty catching up on **2026-12-02**, and watermark-detection
   interoperability on **2027-02-02** — so creative labelling is a compliance
   build with a date on it.

### Added 2026-11-23 — positioning that follows from the returns & recovery plane

**The one-line pitch.** Retail loses roughly a sixth of its sales to returns
(Shopify: ~16% of 2025 sales, ~$850B), the EU now legally constrains what a
retailer may do with the goods that come back, and the decision step that
obligation targets has **zero open-source implementations**. Globant can build
the thing that does not exist, on a stack that is entirely Apache-2.0, BSD-2
and MIT.

**Why this plane suits a studio rather than a product vendor.** Every other
step of the reverse flow is either already solved by permissive, actively
maintained software (reverse routing: eight solvers, `or-tools` at 14430★) or
is a commercial SaaS category with no open floor (returns platforms). The
missing piece is the **integration judgment** — grading feeding a typed
disposition rule feeding a route — which is bespoke per client, per
jurisdiction and per product category. That is studio work, not licence work.

**The regional objective function changes, the code does not.** This is the
most reusable framing to come out of the pass:

| Region | What drives the disposition decision | What to sell first |
|---|---|---|
| **North America** | Pure economics — no federal mandate. Freight vs recoverable value. | Returns-abuse scoring (85% deployed / 45% trusted) and "keep it" optimisation |
| **EMEA** | **Legal obligation, live since 19 July 2026**, and typed: reuse ≠ recycling | The ESPR Article 25 disposition evidence engine; per-Member-State policy matrix |
| **APAC** | Volume from livestream/social commerce; no mandate found | Returns *prevention*; dense-city reverse routing |
| **LATAM** | Statutory speed — Brazil CDC Art. 49, 7 days from receipt | Fast automated authorisation; locker consolidation routing |

**Sequencing recommendation.** Prove the model in **North America**, where the
decision is unconstrained economics and therefore cheap to validate, then port
it to **EMEA**, where the identical engine carries a legal obligation and
commands a compliance budget. The EMEA version needs an audit trail the North
American one does not — build the evidence layer from the start even where it
is not required, because it is the entire value in the larger market.

**The honest caveat to put in front of a client.** Unlike the store plane,
where this KB can point to maintained fiscal libraries per country, **this
plane has no domain-specific open-source floor**: the only retail-specific
reverse-logistics optimiser in existence (Argonne's RELOG) carries **no
licence at all**. Promise an assembly of general-purpose permissive
components, verified and named, and do **not** promise an open-source returns
platform. There isn't one.

### Added 2026-11-23 (pass 5) — positioning that follows from the price plane

1. **Lead with the correction, not the plane.** This KB told itself for four
   cycles that retail pricing had no open-source floor, and the claim shaped a
   recommendation ("build product matching as proprietary IP") that was based on
   a **search false negative**. The floor exists: `splink` (MIT), `dedupe` (MIT),
   `pymc-marketing`'s `BayesianBLP` (Apache-2.0, documented for retailer-scanner
   data), `pyblp` (MIT). A studio that assembles and verifies these starts an
   engagement weeks ahead of one that quotes a build.

2. **Sell the assembly, and keep exactly one thing proprietary.** The honest
   split on this plane is now measurable: OBSERVE, MATCH, MODEL, SET and EXECUTE
   are all permissive and alive. **OPTIMISE is the only genuinely empty step**,
   and every repo that attempted it specifically for retail — three of three —
   **has no licence grant**. The markdown/promotion optimiser is where Globant IP
   belongs, and it is a *smaller* build than "a pricing platform" because the
   elasticity estimates arrive from Apache-2.0 code.

3. **The compliance ledger is the actual product, and it is four products.**
   Each region attaches a different legal object to the same number — NA *who*,
   EMEA *against what*, APAC *whether complete*, LATAM *to whom split*. They are
   four projections of one immutable price-event log, and a ledger designed for
   one will not answer the others (Pattern 22). Exactly **one** open-source
   implementation of **one** projection exists, at 0 stars, one day old, for one
   platform, in one member state's specifics.

4. **Two dated near-term hooks, both verifiable against a calendar.** New York's
   One Fair Price Act must be signed or not by **2026-12-31**; the EU's Digital
   Fairness Act proposal of **2026-11-11** puts a consumer-set **maximum price**
   into the agent contract (Art. 26) and would repeal the UCPD. Australia's
   **2027-07-01** commencement is the scoping window. These are the conversations
   a retailer is already having.

5. **Do not sell dynamic pricing. Sell defensible pricing.** Trade press reports
   leading retailers use dynamic pricing mainly to *match competitors' price
   drops* rather than to raise prices, while three US states have banned
   personalised pricing outright and one attached a private right of action. The
   margin story is contested and the exposure story is not. Position the audit
   trail as the deliverable and the optimiser as what it protects.

6. **A regional generalisation died this pass — keep it dead.** Cycle 8's
   "North America is the weakest-sourced region" was true of returns and
   agentic-commerce regulation and is false of price, where NA is the strictest
   region with the only in-force bans. **Regulatory weight is per-plane, not
   per-region.** Re-measure it every time the plane changes.

### Added 2026-11-23 (pass 6) — positioning that follows from the fulfilment plane

**1. Sell the promise, not the route.** The routing problem is solved by Apache/BSD/MIT code that a
client can download: OR-Tools (14,430★), VROOM (1,924★), jsprit, PyVRP, Timefold, plus OSRM, Valhalla,
GraphHopper and Photon under permissive licences. Proposing "AI route optimisation" as the
differentiator is proposing to re-sell free mathematics. The **delivery promise** — which node, which
date, with what confidence — has 7 repositories worldwide and none above 1 star. That is the build.

**2. "Assemble, do not adopt" is the licence strategy on this plane.** The finished-looking platforms
are AGPL-3.0 (Fleetbase 4,799★, Openship 1,680★) or Elastic License (OpenOMS). The components are
permissive. A client-owned, closed fulfilment system is entirely reachable from OFBiz or InvenTree +
OR-Tools/VROOM + Photon/Pelias; it is not reachable by starting from the platform that demos best.

**3. The cross-region thesis, and it is new to this KB: algorithmic accountability toward the
courier is now a delivery requirement in every region at once.** EU Platform Work Directive
transposition 2 December 2026; NYC just-cause deactivation enforcement January 2027; Brazil's PLP 152
and the Senacon transparency monitoring; and APAC approaching the same territory through open
protocol interoperability rather than labour law. One artefact satisfies all of them: a typed,
replayable decision record for every assignment, pay calculation and deactivation. Globant can build
it once and place it four times.

**4. LATAM is, on this plane, the best-equipped region in the world — say so.** The carrier label and
tracking step that is empty everywhere else is MIT-licensed and agent-shaped for Brazil, Mexico,
Argentina and Colombia. For once the regional story is not "catching up"; it is a capability a North
American or European client cannot buy from open source at all.

**5. Protocol neutrality extends to the fulfilment fields, and it now has a concrete defect to
justify it.** UCP and ACP both type a delivery timestamp pair, and the pairs mean different events
(hand-off vs. arrival — see `intel/trends.md`). Any merchant selling through both an OpenAI surface
and a Google surface needs an adapter that knows the difference. That is a small, specific,
demonstrable piece of expertise, and it is exactly the kind of thing a client discovers after launch.

### Added 2026-11-26 (pass 7) — positioning that follows from the merchandise planning & trade-funds plane

The plane has an unusual property for this KB: **the gap is global.** No region has an open merchandise
planning or trade-funds implementation, so unlike the fiscal-receipt or returns planes there is no
"pick the right market" move available. That cuts both ways — the opportunity does not need
localisation to be real, and it cannot be won by arriving in a region first.

**What Globant can honestly claim.** The solver and forecasting layer is permissive, mature and pushed
daily (~21,500 stars across OR-Tools, PuLP, Pyomo and HiGHS). The merchandise-master substrate exists
(ERPNext, OFBiz, Odoo, frePPLe). **The missing piece is domain definitions encoded as auditable
software** — the open-to-buy ledger, the size-curve roll-up, the vendor-funds accrual-to-settlement
chain. That is consulting-shaped work with a software artifact at the end, which is exactly the shape
Globant sells. It is also defensible: a competitor cannot download it either.

**What Globant must not claim.** Do not promise an "all open source merchandise planning stack". The
semantics layer does not exist, five of the ten candidate artifacts have no license file, and the only
open planning spine (frePPLe) is dual-licensed with functionality behind a commercial tier. Any proposal
that implies assembly-only delivery will be wrong about the hardest 70% of the work.

**Ranked by where the money and the emptiness overlap:**

1. **Vendor-funds settlement (North America first).** The category total is literally zero stars, trade
   spend is a top line item in consumer-goods retail, and the disputes are cash. Highest defensibility.
2. **Auditable open-to-buy (EMEA first).** The EU AI Act gives the audit trail a statutory hook no other
   region provides, and European mid-market retailers are the segment priced out of Oracle MFP/RELEX.
3. **Assortment & space optimisation (LATAM first).** Strongest market growth (Mexico +40% retail,
   +58% e-commerce over five years) against the weakest incumbent platform layer (80% of major LATAM
   e-commerce platforms show critical technical deficiencies).
4. **Planning on reconciled data (APAC last, deliberately).** Biggest volume — two-thirds of the world's
   new retail sales — but fragmented omnichannel data is upstream of the buy. Sell product-data
   reconciliation here first; an assortment optimiser on unreconciled master data will fail and the
   solver will not be the reason.

### Added 2026-11-28 (pass 8) — positioning that follows from the fresh & perishable plane

**The asset to sell is one artefact that four regulators want.** A typed, replayable record of *which lot
was where, when, and at what date code* satisfies FDA KDE/CTE (NA, 2028-07-20), EUDR due-diligence
geolocation (EMEA, **2026-12-30**), GB 7718-2025 and FSSAI date marking (APAC, 2027), and ANVISA lot
traceability (LATAM, **deadline already passed**). Build once, project four ways. This is the same
convergence pass 6 found in fulfilment, and it is stronger here because the date is *already on the pack*.

**Lead with the region whose clock has run out, not the biggest market.** Brazil's ANVISA deadline passed
on 2026-09-01 with enforcement visibly active and **cancellation of registration** as the stated
consequence. That is a remediation engagement available today. EMEA is next at 32 days. North America is a
2028 story and should be sold on **recall speed and shrink**, never on compliance — the deadline has slipped
twice and no buyer will fund a third.

**Where the studio's margin actually is: the two steps with no open source.** The permissive base for
describing food, encoding dates and tracing lots is complete and free (`gs1-syntax-engine`,
`openepcis-core`, `openfoodfacts-dart`, all Apache-2.0 — do not bill for rebuilding these). **The
cold-chain proof and the markdown decision have no adoptable open source at all**: hobby firmware on one
side, five unlicensed repos and a nine-year-dead MIT project on the other. Price the engagement there.

**The markdown engine is the single clearest product opportunity in this KB.** The step where food waste and
gross margin are traded daily, per lot, has **zero usable open source** — and unlike the delivery-promise
gap of pass 6, the inputs now exist permissively (lot + date from the syntax engine, movement from EPCIS,
elasticity from the licensed forecasting stack already in `repos/foundations.md`). Pattern 35 is the
assembly.

**Qualify on licence before scoping, and say the number.** This plane's platforms are 3× AGPL-3.0, 1×
GPL-3.0, and the one MIT system is a household app with 9,714 stars that will be proposed by somebody as a
grocery platform. **Assemble, do not adopt.** And `NOASSERTION` was wrong in 4 of 5 cases this pass — a
licence audit that reads API flags instead of files will both block usable repos and clear unusable ones.

### Added 2026-11-29 (pass 9) — positioning that follows from the search, discovery & relevance plane

**The one-sentence position.** Retail's highest-intent surface is the search box; the open-source floor
under it is strong for five of six steps and **empty for the sixth — the one that EMEA and APAC law now
require** — and the engine layer is a licence minefield where popularity anti-correlates with
permissiveness. Globant can sell the diagnostic, the build and the disclosure, and the differentiator is
that it reads licences by bytes.

**Four things to say that a vendor cannot.**

1. **"Your 'open source' search engine is copyleft."** Typesense and Manticore are GPL-3.0; ParadeDB is
   AGPL-3.0; Elasticsearch is triple AGPL/SSPL/ELv2 with an ELv2-only `x-pack`; ElasticSuite is OSL-3.0;
   Meilisearch's EE parts are BUSL-1.1 (recorded in pass 1). The permissive options — OpenSearch, Vespa,
   Solr, `pg_textsearch` — are all *smaller*. Every licence in this pass was read by bytes, and two were
   wrong or unresolvable in the GitHub API.
2. **"Nobody can explain your ranking, and in the EU you must."** P2B Article 5, DSA Article 27(2) as
   tightened by OLG Bamberg, China's merchant-disclosure and regulator-data duties, India's
   most-to-least-important ordering — against `ranking transparency disclosure platform stars:>=5` → **0**.
3. **"The permissive database route costs you query understanding."** Querqy (201★, Apache-2.0) is the
   entire open query-understanding layer for commerce and it does not bind to `pg_textsearch`. Naming that
   trade before the architecture review is a credibility moment; discovering it in UAT is a margin event.
4. **"Agents are already shopping your site and cannot search it."** Adobe: AI-referred retail traffic
   +127% YoY for 1–22 November 2026, converting ~42% better. Open MCP catalogue search: **0**. Quote the
   base alongside the growth (a second source puts ChatGPT's retail traffic share under 0.2%).

**Where Globant's regional footprint actually pays on this plane.** The *ledger* in Pattern 38 is one
build with four renderings: a consumer disclosure page (EMEA), a merchant-facing ranking-rules view
(China, India), a regulator algorithm-data export (China), and an auditable classification record for
public procurement (Brazil's Decreto 13.106). A single-region vendor builds one of those. A firm delivering
in all four builds the ledger once and renders it four ways — and that, not the model, is the defensible
asset.

**What not to pitch.** Do not pitch compliance in North America: the anchor there is a 2002 FTC closing
letter and nothing newer was found. Do not pitch a "$300bn lost to bad search" business case — it is
vendor-produced with no method. Pitch Pattern 42 and measure the client's own logs in week one.

**Honest statement of this plane's limits.** There is no independent baseline for query-understanding
failure rates, no public retail query/click dataset to bootstrap LTR judgments, and no retail-specific
search agent of any kind. The first two are why every engagement here starts with the client's own logs;
the third is why the margin is in the build rather than the integration.

### Added 2026-12-01 (pass 12) — positioning that follows from the storefront accessibility plane

**The one-line thesis.** Accessibility is the only retail obligation that lands on the markup Globant
writes, the open-source supply is mature in *testing* and empty in *remediation*, and the market's answer
(the overlay) is a measured liability. **That is a services-shaped gap, not a product-shaped one.**

**What makes this defensible rather than commodity.**

1. **The AI deliverable does not exist in open source.** `alt text generation stars:>=50` → **3
   repositories worldwide**, two of them collisions (one is a browser game), and the one real artefact does
   PDFs. For a 400,000-SKU catalogue there is **no** starting point. Globant's advantage is that compliant
   alt text is a **product-data** problem — PIM attributes as ground truth, vision for the residue — and
   this KB already mapped the product-data plane in pass 1. **Pattern 51 is the join, and it is the highest-
   margin build in this pass.**
2. **The licence boundary is a real architectural decision few vendors understand.** Every mainstream audit
   runs on `axe-core` (**MPL-2.0**, file-level copyleft). Modify a rule and that file must be published.
   There is exactly **one** permissive full engine — **`IBMa/equal-access`, Apache-2.0, 789★**. Knowing
   that, and knowing when it matters, is the difference between a shippable proprietary module and a
   licence problem discovered at delivery.
3. **The plane rewards evidence, and nothing produces it for retail.** EAA enforcement is **fix-it orders
   with deadlines and daily penalties**, not fines. The client's asset is a dated, cited, reproducible
   conformance record regenerated by CI. `accessibility conformance report` → **39** repositories; the one
   serious artefact (`GSA/openacr`) has a **mixed, non-SPDX licence** and no retail fit. **Pattern 53.**
4. **No accessibility agent anywhere returns its authority.** Passes 10 and 11 found citation-returning
   agents in two other regulated planes; the legal KB found a third. **This plane has none**, in the one
   regime where the citation and the date *are* the deliverable. Clearest unoccupied position in the KB.

**How the four regions differ, and therefore how to sell.**

| Region | Driver | Buyer | Deliverable |
|---|---|---|---|
| **North America** | **Litigation** — ~6,176 projected 2026 suits, **79% e-commerce** | General Counsel / CFO, triggered by a demand letter | Productised remediation + regression gate. **Remove the overlay first** (24.25% of H1-2026 suits hit sites that had one). Pattern 55 |
| **EMEA** | **Live law with a named standard** — EAA since 2025-06-28, Carrefour ordered to remediate June 2026 | Compliance + Digital, on a release cycle | Conformance to **EN 301 549 / WCAG 2.2 AA** at a date, plus the evidence file. Pattern 53 |
| **APAC** | **Fragmented mandates**, Japan frozen at WCAG 2.0 | Country-level, mature in JP/KR, growth in IN | Conform to the strictest, project per market — the "one record, N projections" shape this KB has now seen five times |
| **LATAM** | **Commercial, not regulatory** (Brazil LBI the only real exposure) | Head of Digital / e-commerce, on conversion | **Sell agent-readiness, deliver accessibility as the same work.** Pattern 54 |

**The cheapest gap to close, and it is embarrassing.**
[PublicisSapient/accessible-ecommerce-demo](https://github.com/PublicisSapient/accessible-ecommerce-demo) —
**MIT, 30★, 14 forks** — is a named competitor's public, permissively licensed accessible-storefront
reference implementation. It is the artefact a client asks to see, it carries the competitor's name, and
**Globant has no equivalent in any of the twelve industry KBs.** Publishing one, built on
`vuestorefront/storefront-ui` (MIT, 2,823★) with the Pattern 52 pipeline wired in, is a small build with
disproportionate credibility value.

**Honest statement of this plane's limits.** Every litigation number in the North America section comes
from a law firm or an accessibility vendor, not from court records. The EMEA court rulings and national
fine caps come from trade press and compliance-vendor blogs; the €250 m threshold reported in the Auchan
dismissal is single-sourced and would materially change scope if true. APAC's standards table rests on
sources that openly disagree with each other, and **nothing was found on China, Indonesia, Thailand,
Vietnam or the Philippines.** Brazil's **ABNT NBR 17060 could not be confirmed to exist in any usable form**
by this pass. **No engagement should start from this file alone; it should start from local counsel plus
the client's own audit.** What this KB does supply with confidence is the measured open-source supply, the
licence boundaries, and the traps.


### Added 2026-12-01 (pass 13) — positioning that follows from the age-restricted sales plane

**The one-sentence position.** *Four regions, one duty — "do not sell this to a minor" — and four mutually
incompatible mandated architectures; the open-source supply sits almost entirely in one of them, and that
one explicitly excludes retail purchase, so the integration and the retail profile are the billable work
and nobody can buy them off a shelf.*

**Why this is an unusually strong engagement shape:**

1. **The duty is live in all four regions right now**, not scheduled. 29 US states in force; all EU member
   states asked to deliver by **2026-12-31**; Australia enforcing since **2025-12-10** with penalties
   doubled in September 2026; Brazil fully in force since **2026-03-17**.
2. **No platform carries it.** Odoo, Medusa, Saleor and every other permissive commerce platform this KB
   tracks have **zero** age-assurance capability. The only platform artefact located is a 0★ repository.
3. **The architectures genuinely conflict**, so a global retailer cannot standardise. EU wants
   state-rooted cryptographic proof; **Australia prohibits requiring state ID**; Brazil forbids
   self-declaration *and* forbids reusing the data; the US pushes the duty to the app store. **This is
   integration work by construction, and integration work is what a studio sells.**
4. **The permissive substrate is genuinely good** — Apache-2.0 from the Commission and Google, MIT at the
   duty layer — so delivery is composition rather than invention.
5. **Adoption is zero.** The compliance agent layer tops out at 4★. There is no incumbent open-source
   answer to displace and no community expectation to meet.

**What to sell, in order:**

- **The retail purchase profile the Commission did not write.** Its own README sets purchases aside. Write
  it: credential formats accepted, assurance level required per product category, evidence retained,
  failure and fallback paths. This is the highest-value deliverable in the plane and it is *documentably*
  unoccupied.
- **A verification service beside the platform, never a module inside it.** Pattern 56.
- **The sealed age decision.** Brazil forbids repurposing age data; the EU minimises by design. Both are
  satisfied by one architecture: store the decision and its evidence, never the identity. Pattern 58.
- **A trust-list / issuer-revocation monitor.** Nothing open source watches whether an accepted issuer is
  still accredited. This is the same gap the automotive KB found in the US ELD device registry, and the
  same opportunity. Pattern 57.
- **Region-correct architecture selection as a paid decision.** A one-week assessment that tells a global
  retailer which of the four designs applies per market, with the ID prohibition and the data-reuse ban
  named, is worth more than any implementation and de-risks everything after it.

**What not to sell, and say so plainly:**

- **Do not sell "EU age verification compliance" to a retailer.** The specification scopes purchases out.
  Sell the mechanics plus your own profile, and say which is which.
- **Do not sell one global age gate.** It cannot exist while Australia prohibits what the EU requires.
- **Do not fork the 309★ EUPL-1.2 reference app** into a proprietary deliverable.
- **Do not sell age estimation as compliance** without an independently measured error band by
  demographic. It is a discrimination exposure as well as a compliance one.
- **Do not promise indemnity.** That is what the proprietary vendors actually sell in North America, and a
  systems integrator is not an insurer.

**Where Globant's regional footprint is a direct advantage.** This KB's own evidence places the strongest
permissive **duty-layer** code in **Brazil** (MIT, ECA Digital, data-minimised by design) and the
strongest **cryptographic substrate** in **EMEA** (Apache-2.0, Commission and Google). A LATAM-anchored
delivery organisation composing the second under the first is working with, not against, where the code
actually is — the first time in this KB that the LATAM artefact is the senior one.

### Added 2026-12-02 (pass 16) — positioning that follows from the stored-value, loyalty & gift-card plane

**The one-line version.** On this plane every regional gate is a **threshold computed from data the client
already owns** — so, uniquely among the planes in this KB, the compliance artefact *is* a software deliverable
rather than a licensed partner, a certified device or a reopened channel.

**Why that is a stronger position than it sounds.** The fleet's gate catalogue now has five species:
accreditation (DSA Art. 40), incorporation/nationality (CAC), certification/approved-device list (DPP device
list; and Mexico's SAT padrón, recorded above), channel withdrawal (US Entry Type 86), and **threshold /
self-measured volume** (this plane). On the first four, the honest advice to a client usually ends with
"partner with someone who holds the credential". A threshold gate has no credential to hold: it is crossed by
**commercial success**, it is computed from the client's own ledger, and no vendor can ship it because the
formula differs by jurisdiction while the data model does not. That is the definition of integration work.

**The four concrete offers, in the order they should be pitched.**

1. **The threshold instrument** (Pattern 67). One ledger — [formancehq/ledger](https://github.com/formancehq/ledger)
   (MIT) or [blnkfinance/blnk](https://github.com/blnkfinance/blnk) (Apache-2.0, has balance holds) — plus one
   meter per jurisdiction: the PSD2 €1m rolling-12-month figure **at issuer level across all countries**,
   Beijing's ¥200,000 balance and 20% custody ratio, India's ₹10,000 per-card cap, and the US per-state
   dormancy clock. Sells in every region, built once.
2. **The breakage/escheat reconciliation** (Pattern 69). Finance and legal compute opposite things from the
   same unredeemed balance. Reconciling them with retained evidence is defensible, repeatable audit-facing
   work — and Arizona's 2026 amendment is the live proof that the rule table needs an `as_of` on every row.
3. **The voucher-VAT catalogue guardrail** (Pattern 68), for EMEA. The deliverable is the block in the
   merchandising workflow that catches a catalogue change before it flips a card from single- to multi-purpose
   and moves the VAT point. No open-source classifier exists.
4. **The padrón checker**, for Mexico — and pitch it to the **employer**, not the issuer, because the penalty
   for an unlisted issuer is a lost tax deduction. Two published lists, nothing open reading them, small build.

**The platform recommendation, now evidence-backed rather than preference.** Start from
[medusajs/medusa](https://github.com/medusajs/medusa): its `packages/plugins/loyalty` — gift cards, store
credit, RBAC, with integration tests — is **in the open tree under MIT**, verified in the tree on 2026-12-02,
not inferred from documentation. Treat [vendure-ecommerce/vendure](https://github.com/vendure-ecommerce/vendure)
as a platform where **this specific capability is the paid plugin**, made lawful by its GPL §7 plugin
exception. For a retail ERP, [odoo/odoo](https://github.com/odoo/odoo) (LGPL-3.0) has the friendliest copyleft
terms of the large platforms; [frappe/erpnext](https://github.com/frappe/erpnext) is GPL-3.0, so host it
rather than embed it.

**Three things to refuse, and refusing them is part of the positioning.**

- **Do not propose Open Loyalty.** No official repository slug resolved this pass (five probed, five dead), and
  the only resolvable artefact carrying the name is a 2019 fork whose licence is titled "BASED ON MIT LICENSE"
  but gates on **200 Customers**, requires negotiated fees above that, is governed by Polish law, and
  **forbids extending the rights to a parent, subsidiary or affiliate** — which is precisely what a
  consultancy delivering into a client group would need to do.
- **Do not ship the escheat filing code.** [RonKat2008/escheat-agent](https://github.com/RonKat2008/escheat-agent)
  is the best NAUPA II implementation found anywhere and has **no licence file**. Read it as a specification;
  write your own or route filing through state tooling or a commercial filer. Put it in the SOW.
- **Do not host Jube as the client's service without a licence decision.**
  [jube-home/aml-fraud-transaction-monitoring](https://github.com/jube-home/aml-fraud-transaction-monitoring)
  is **AGPL-3.0** (34522 B · `20b067f86de3`) — ~620 bytes away from GPL-3 in size, and a world away in effect.

**The sizing question, answered honestly.** This KB is **not** publishing a market size for stored-value
compliance tooling. No credible figure for that segment was located; the available reports (Brazil gift-card
and prepaid market databooks) are **paywalled descriptions**, and the general retail-AI figures encountered
this pass have incompatible scopes. Quoting a retail-AI total as if it sized this plane would be the error
this KB's source-grade section exists to prevent.

### Added 2026-12-02 (pass 17) — positioning that follows from the legal-metrology plane

**The one-line pitch.** *Globant can put AI on the weighed-goods counter without touching the regulated instrument — and we can show you, component by component, which part of your stack the law attaches to.*

**Why this plane is worth a studio's attention despite looking like a compliance backwater.** It is the **first gate in this KB's catalogue that architecture can satisfy rather than merely survive** (see `intel/trends.md`, pass 17). Accreditation, incorporation and buyers' device lists all end an engagement that lacks them. Type approval does not: the client buys the approved instrument, and everything we build sits lawfully beside it. That makes this a **heavily regulated plane with an unusually low barrier to entry for open-source work** — a combination this KB has not previously recorded.

**The four things to say in the room, in order:**

1. **"Buying certified scales is half of compliance."** Model approval and per-unit verification are separate gates in every region measured — NTEP + state seal (US), MID/NAWI + notified body (EU), PAM + Dimel (Brazil), model approval + stamping (India). Most clients hold the first and cannot evidence the second. The **estate record** is a concrete, buildable first deliverable.
2. **"Your AI must never compute the number that multiplies the price."** Stated as an architectural invariant, not a caveat — and enforceable in the type system (Pattern 70). This is the sentence that makes a compliance-minded buyer relax, and it is the sentence that distinguishes us from a vendor who has not thought about it.
3. **"In the EU we can tell you which of your components is legally relevant."** WELMEC Guide 7.2's separation requirement and type U/type P distinction turn an architecture opinion into a notified-body-facing artefact. Free differentiation in EMEA.
4. **"Your cashierless programme has an unanswered legal question, and almost nobody is asking it."** Where a model infers quantity, the Pattern 70 line is crossed by construction. We do not claim to know the answer — we know the question, which is worth more than a vendor's confidence.

**What we can build, with the open parts named.** Odoo Community's LGPL-3.0 `serial_scale_driver.py` (Toledo 8217) and its WebSerial path; `serial-scale-bench` (BSD-3) or `janelia-python/mettler_toledo_device_python` (BSD) for MT-SICS; `syncpulse-scale-bridge` (GPL-3.0) **over the socket, never linked**. On top: the retail weight MCP server that **does not exist anywhere** (Pattern 71 — eight of ten existing weight-to-agent servers are bathroom scales), the unit-price/net-content auditor that **does not exist anywhere** (Pattern 72), and the scale-estate record.

**The gap that is a product, not a pitch.** There is **no open-source scale-fleet management platform** — pushing PLUs, prices, tares and label layouts to a fleet of counter scales and reconciling what each sold. Four vendors sell exactly this; none is open; and **it is not device-gated**, because managing a fleet is not being an instrument. This is the strongest platform-shaped gap pass 17 found in any region.

**What not to promise.** No clause, threshold or penalty figure from WELMEC 7.2, NIST Handbook 44, OIML R 76/D 31, the EU directives or INMETRO's portarias was readable this pass — **11 of 11 primary sources returned HTTP 000 or failed DNS**, the fleet's tenth consecutive pass without primary regulatory text. The regimes' *existence and shape* are well corroborated; their *numbers* are not ours to quote. Scope the rule table as client-supplied legal input and the engine as our asset. And do not scope Mexico at all until someone reads NOM-010-SCFI.
### Added 2026-12-02 (pass 18) — positioning that follows from the recall & notification plane

**The one-line pitch.** *Globant can build everything a recall needs up to the moment of filing — the lot
resolution, the shelf-stop, the conforming notice, the evidence — and we will show you exactly where the law stops
us and starts you.*

**Why this plane deserves a studio's attention.** It pairs with pass 17 to give the studio a **two-invariant story**
that very few vendors can tell: *the AI may read the weight but never set the price* (pass 17), and *the AI may
prepare the notification but never make it* (pass 18). Both are enforceable in the design, both are stated as assets
rather than caveats, and a deli counter under recall engages **both at once** — which makes a single diagram the
most convincing artefact the studio can bring to a regulated-retail conversation.

**The four things to say in the room, in order:**

1. **"Most retailers are not the filer, and that changes what you should be buying."** Under GPSR Art. 12 a
   distributor informs the manufacturer or importer and ensures corrective measures; it does not file as the
   operator. In the US the eFiling account belongs to the importer. **Determine the client's status per legal entity
   and per category first** — it reframes the engagement from a filing system they cannot lawfully delegate to the
   preparation and evidence system they actually lack.
2. **"The recall data you need is already public and free."** `FDA/openfda` is **CC0 1.0** — public domain — and the
   CPSC API is keyless. The cheapest credible first build in this plane is the shelf-stop (Pattern 75), and it needs
   no permission from anyone.
3. **"Do not let anyone promise you a US filing-integration date."** CPSC eFiling developer access is
   **first-come, first-served, limited by the CPSC's own development capacity**. This is the fifth gate type in our
   catalogue and the only one where the bottleneck is the regulator's engineering resource rather than the
   applicant's qualifications. **No budget shortens it.** A vendor quoting a fixed date has not read the terms.
4. **"Your EU recall may already have created a Brazilian obligation."** The cross-border trigger is the detail
   that makes a multinational's compliance lead sit up, and the register that catches it is a small build.

**What we can build, with the open parts named.** `gs1/gs1-syntax-engine` (Apache-2.0, 10173 B · `a6cba85bc92e`,
491 files) and `openepcis/openepcis-core` (Apache-2.0, 11357 B · `c71d239df917`, 433 files) for lot resolution;
`FDA/openfda` (**CC0 1.0**) and `cyanheads/cpsc-recalls-mcp-server` (Apache-2.0, 11317 B · `7915fc5b0477`) for the
public corpora; `INNERLUXES/fsma-204-record-check` (MIT) as a food-retail diagnostic. Over the socket and never
linked: Odoo Community (**LGPL-3.0**) or ERPNext (**GPL-3.0**) as the system of record. On top, the three things
that **exist nowhere**: the recall dossier preparer (Pattern 73), the **recall-notice conformance linter**
(Pattern 74 — a published EU template with no open implementation, the smallest real gap in this plane), and the
shelf-stop (Pattern 75).

**The gap that is a product, not a pitch.** There is **no open-source recall-management system** — case intake,
regulator correspondence, notice version history, consumer-contact tracking, effectiveness reporting. Commercial
products exist in quantity. Unlike pass 17's scale-fleet gap, this one is **partly gated**: buildable and sellable
right up to the filing step, and it must stop there. That boundary is a selling point with a compliance buyer.

**What not to promise.** **No clause number, deadline or penalty figure from any instrument named in this pass is
ours to quote.** Eleven consecutive fleet passes have now run without primary regulatory text, and this pass
established the cause rather than the symptom: the primary hosts are **outside this session's network allowlist**
(`getaddrinfo ENOTFOUND`, not a timeout or a block by the site). GPSR 2023/988, Implementing Regulation 2024/1435,
Commission guidelines C/2025/6238, the CPSC eFiling specifications, Brazil's ordinances, China's SAMR announcements,
Japan's CAA guidance and the ACL sections were all **located and none were read.** Specifically: **do not assert a
GPSR 72-hour deadline** (a live dispute), **do not cite China's 24/36/48-hour food clocks** (source date
inconsistent), **do not quote an Indian penalty figure** (sources disagree), and **do not scope Mexico at all** —
nothing on PROFECO surfaced this pass.

**And the sizing, answered honestly.** This KB publishes **no figure** for recall compliance tooling for retailers.
The adjacent "product recall management software" segment is quoted by three vendors at figures differing by roughly
**8×** under the same label (~$0.71 B, $2.5 B and ~$5.5 B, the last internally inconsistent), so it is published as
a **range with the scope named** and the narrowest figure flagged as the best-documented. Recall *insurance*
platforms (~$4.8 B) and "AI recall prediction" (~$2.1 B) are **different categories** and must not be used to size
this one.

### Added 2026-12-02 (pass 20) — positioning that follows from the payment-acceptance plane

**The one-line pitch.** *Globant can build everything around the card — the basket, the routing, the retries, the
disputes, the device fleet, the surcharge logic — and we will show you in one diagram exactly where the card
networks' certification wall starts, so you never pay us to walk into it.*

**Why this plane deserves a studio's attention.** It completes a **three-invariant story** that very few vendors
can tell, and all three are enforceable in the design rather than promised in a deck:

- *The AI may read the weight but never set the price* (pass 17)
- *The AI may prepare the notification but never make it* (pass 18)
- *The AI may assemble the basket but never touch the PAN* (pass 20)

**A self-checkout lane that weighs loose produce, sells a recalled item and takes a card engages all three at
once.** That single lane, drawn on one page, is the most persuasive artefact this studio can bring to a
regulated-retail conversation — and every retailer in the world operates one.

**The five things to say in the room, in order:**

1. **"The wall in payments is not a regulator's — it belongs to the buyers."** Device listing, kernel
   certification on specific hardware, and the acquirer's permission are three separate approvals set by a
   consortium of card networks. **No deregulation removes them, and no budget shortens them.** This is the
   seventh gate type in our catalogue and the hardest one commercially.
2. **"Don't take our word for it — the open-source projects say it themselves."** `greenboxal/emv-kernel`'s
   README: *"Without certification … no acquirer will permit a transaction to be processed in its network."*
   `vicente-da-silva/dcemv` asks for a certified-hardware partner. **This is the only gate in our catalogue the
   commons documents itself**, which means the evidence is not a consultant's caveat.
3. **"The cheapest big win is to stop touching the card at all."** Put capture on a listed device or a hosted
   field; the till receives a token. Hyperswitch (Apache-2.0) plus its card vault (181 files — small enough to
   review before your security board) does this with permissive code that shipped this week. **In India this is
   not an optimisation, it is reported to be the law.**
4. **"Your Odoo POS has an AGPL problem you have not been told about."** The only open module reaching a physical
   terminal is **AGPL-3.0**, read first-hand from its manifest. The suite being LGPL-3.0 does not settle it. Three
   legitimate remediations exist; finding out in month three is not one of them.
5. **"Ask any vendor quoting you a PCI or device date where they read it."** We will tell you plainly that we did
   not: those hosts are outside our research network, so we publish **no clause number, no SAQ eligibility rule
   and no approval date**. Everything we *did* publish, we measured — 17 repositories, licence bytes with
   sha256, commit dates, tree sizes, URLs re-resolved at publish time.

**What we can build, with the open parts named.** [`juspay/hyperswitch`](https://github.com/juspay/hyperswitch)
(Apache-2.0, 11 358 B · `cfc7749b96f6`, 4 925 files) and
[`juspay/hyperswitch-card-vault`](https://github.com/juspay/hyperswitch-card-vault) (Apache-2.0, 11 357 B ·
`c71d239df917`, 181 files) for orchestration and vaulting;
[`killbill/killbill`](https://github.com/killbill/killbill) (Apache-2.0, 11 357 B · `58d1e17ffe51`, 2 099 files)
for the billing ledger, with its *Aviate* commercial boundary scoped explicitly;
[`opensourcepos/opensourcepos`](https://github.com/opensourcepos/opensourcepos) (MIT, 2 537 B · `d0feb2cbd116`)
as the most permissive real till. Over a socket and never linked: Odoo Community (**LGPL-3.0**) or ERPNext
(**GPL-3.0**). On top, the four things that **exist nowhere**: the surcharge rules engine (North America), the
token lifecycle manager (India), the Circular 9/2026 presentation linter (Mexico) and the **terminal estate
manager** (Pattern 81 — global, ungated, renewal-driven).

**The gap that is a product, not a pitch.** There is **no open-source terminal estate manager** — device
inventory against approval horizons, firmware baselines, key custody, tamper and inspection evidence, per-country
acquirer mapping. Unlike pass 17's scale-fleet gap and pass 18's partly-gated recall system, this one is **not
gated at all**: it touches no card data, needs no listing, and is built from the client's own asset and incident
data. It is the single cleanest build on this plane, and the expiry dates it tracks are set by a consortium that
has moved them before — which makes it a renewal product rather than a project.

**What not to promise.** No PCI DSS or EMVCo requirement, no SAQ determination, no merchant level, no device
approval or listing status, and no certification timeline. **Twelve consecutive fleet passes have now run without
primary regulatory or standards text**, and the cause is named and stable: the standards hosts — and even a US
state-treasurer mirror of the SAQ — are outside this session's network allowlist. Also **do not state that the US
interchange settlement is final** (preliminary vs final is disputed and ~1 000 merchants objected), **do not
quote a surcharge right without the state cap beside it**, **do not cite a Brazilian Pix effective date without
checking the BCB** (sources conflict), and **do not scope against Mexico's QR mandate** — it is a bill.

**And the sizing, answered honestly.** This KB publishes **no figure** for retail card-acceptance tooling or
merchant compliance spend. The adjacent *payment security, global, all verticals* segment is the
best-supported number on this plane — four houses independently cluster at **~$39–42 bn for 2026** — and it must
be quoted with that scope attached, because it is neither retail-specific nor addressable. The only PCI-labelled
series located **contradicts itself on its own page by roughly 19×** ($47.8 bn for 2025 alongside $2.5 bn for
2024) and is unusable; two "PCI compliance software" figures differ by ~1.7× under one label.

### Added 2026-12-02 (pass 21) — positioning that follows from the food-benefit redemption plane

25. **Lead with the one layer that is open data and has no tool: the APL ingest.** North America publishes WIC
    item-eligibility as state open data and **no open-source project consumes it**. Normalising 50+ state lists into
    one item-eligibility service is client-owned data on permissive code, needs **no agency authorisation to
    build**, and sits exactly where a grocer's compliance pain is. It is the cleanest unoccupied commercial
    position this KB has found in several passes.
26. **Sell the Brazilian interoperability mandate as remediation, not planning.** Decreto 12.712/2025's final stage
    landed in November 2026 with capped MDR and interchange and a reported 15-day settlement rule. It is dated,
    compulsory, country-specific and already late — the engagement shape clients cannot defer, and the LATAM
    footprint is the advantage. **Confirm the effective date first; sources disagree by six days.**
27. **Say out loud that agentic checkout cannot serve a benefit-paying shopper today — and then offer to fix the
    standard.** Both Apache-2.0 specs lack any representation of a restricted tender (measured: zero occurrences in
    both trees). Naming that limit is more credible than any demo, and because both specs are permissive, a studio
    can **contribute the extension** and own the reference implementation. No competitor is positioned to claim
    this.
28. **Price the AGPL boundary into the architecture on day one.** The only maintained models of benefit arithmetic —
    PolicyEngine US and OpenFisca — are AGPL-3.0 **without exception**. They are reachable as a service and must
    never be linked. Clients who discover this late rebuild; stating it in week one is a differentiator and costs
    nothing.
29. **Use India's gate as the privacy argument, not as a build.** A gate on the **customer's** identity cannot be
    satisfied by procurement and therefore sits permanently outside the retailer's system boundary. That is a
    structural privacy property rather than a promise. **Do not propose the seven PDS repositories as components:
    7/7 carry no licence file.** They are a design corpus.
30. **Make "no gate, no commons" part of the qualification conversation.** The UK's un-gated scheme produced
    literally zero open artefacts, because nothing recruited a developer. Before promising a commons exists on any
    new plane, ask where the gate sits: a gate that is *modellable* generates open source, a gate only an
    authorised party may *execute* suppresses it, and no gate at all produces nothing. That question has now
    predicted four regions correctly on one plane.

### Added 2026-12-03 (pass 22) — positioning that follows from the environmental-claim substantiation plane

**The one-line pitch.** *"Your green claims are now illegal unless you can prove them, there is no longer
anyone to certify them, and the dataset that would prove them is licensed for a different purpose. We will
tell you which claims you can keep, retire the ones you cannot, and build the register that defends the
rest."*

**Why Globant is well placed on this plane specifically.** It is not an AI-modelling problem, which is where
this market is crowded. It is a **catalogue, identity and evidence-plumbing** problem: resolve SKUs against
an official register, model claim-to-entitlement, version the evidence, gate the copy. That is the work this
KB has already accumulated — the GTIN/product-data plane, the fiscal-evidence pattern, the recall plane's
"prepare the filing, never sign it" rule. Pattern 85 reuses the GTIN plumbing directly.

**Sequence the engagement in this order, because the cheap step sizes the expensive one.**
1. **Claim census** (Pattern 88) — no licensed data, no filing, days not months. Produces bucket counts per
   surface and the penalty exposure per market.
2. **Ecolabel join** (Pattern 85) — converts the defensible subset into register-backed entitlements.
3. **Claim register / dossier** (Pattern 87) — the durable product, and the measured gap in the market.
4. **Computed footprint** (Pattern 86) — **only** where a bespoke comparative claim demands it, and only
   after the client's own data licence has been named in the SOW.

**The three things not to promise, and they are load-bearing.**
- **No EU verification or certification service.** The Green Claims Directive is not in force (reported
  withdrawn 4 Nov 2026, status disputed). There is no accredited verifier to engage.
- **No "open-source LCA compliance pipeline" for the EU.** Every code component is permissive and the
  deliverable can still be unlicensable: the EF secondary datasets are free **only for official PEF/OEF
  studies**, ecoinvent is a per-named-user subscription. **The data licence, not the code licence, decides
  whether the engagement can ship.** Name the client's dataset licence before build.
- **No market size.** No sizing specific to environmental-claim substantiation was located, and the
  retail-AI figures in circulation do not scope to it. Quote the **penalty exposure** instead (AUD 50m per
  contravention in Australia; 9,000 UTM reported in Chile; national transposition in EMEA) — it is better
  sourced and it is what a buyer actually budgets against.

**The regional play, which inverts this KB's usual hierarchy.** Obligation and open data sit in *different*
regions: EMEA has the duty and restricted data; North America has free EPA data (MIT/CC0-1.0) and almost no
live federal obligation. ⇒ **The best-served client is a North American retailer with EU-facing operations**
— it inherits the EMEA obligation while being able to use EPA data that carries no field-of-use clause. Say
this out loud in a pitch; it is the kind of fact a buyer cannot get from a vendor deck.

**Qualification question for any lead on this plane, and it takes one sentence:** *"Which dataset licence
authorises the number you intend to publish?"* If the answer is the EF free tier and the client is not
running an approved PEFCR study, the engagement is Pattern 85 or 87, never 86. Asking it at proposal stage
costs nothing; discovering it at delivery costs the project.

### Added 2026-12-03 (pass 23) — positioning that follows from the trade-funds plane

**Market size, as a range with the scope named.** Three research firms size "trade promotion management
software" for 2026 at approximately **US$0.88bn**, **US$1.05bn** and **US$1.71bn** — a near-2× spread that
is a *definition* problem, not a measurement one: the lowest figure is a narrower "trade promotion
management and optimization solution" scope. **Never quote a single number on this plane.** This is the
third plane in this KB (after retail media, 8×, and packaging EPR) where the spread is driven by scope, and
the fleet's media pass found the identical pattern. It is now a standing property of this KB's market intel.

**Deduction magnitudes — all from vendor and consultancy blogs, none audited. Attribute, do not assert.**

| Claim | Figure | Caveat |
|---|---|---|
| Deductions as share of gross sales (CPG) | **5–15%** | Industry studies cited by a vendor |
| "Gross-to-net" deductions | **30–40%** | **A different definition** — do not conflate with the row above |
| Revenue permanently lost to unrecovered deductions | **2–5%** | Vendor estimate |
| Invalid deductions as share of trade claims | **5–10%** | Vendor estimate |
| **Deductions that are ever disputed** | **only 20–30%** | Industry reports cited by one source — **the commercially decisive figure and the least verifiable** |

That last row is the whole business case and it rests on the thinnest evidence in the table. It is also
precisely why every open artefact on this plane is supplier-side: if 70–80% of deductions go undisputed, the
recoverable pool is large and the claimant can compute it. Use it to frame a discovery exercise — *measure
the client's own dispute rate* — never as a quoted benchmark.

**The positioning, in one line.** On this plane Globant should sell to the party that is **owed money**, in
every region, because that is the only side with both an incentive and a computable claim — and should sell
the *buyer* side as defensibility and evidence, not as compliance software, because the regimes are
complaint-driven and no reference implementation exists to anchor a compliance claim.

**What differentiates the four regions, stated as a sales sequence:**

1. **LATAM (Mexico)** — remediation, trigger already fired: a final COFECE order naming a compliance
   programme and a compliance officer. Nearest-term.
2. **APAC (Australia)** — remediation, window closed 2026-04-01; and **Korea**, where enforcement names the
   fees and requires written agreements. Build the written artefact.
3. **EMEA (UK)** — advisory into live GCA scrutiny of deduction handling; and an EU prohibited-practice list
   that should be treated as configuration because the revision is due by end-2026.
4. **North America** — a revived but **contested** regime whose one certain asset is the 1.5×/2× cure
   formula. Sell the arithmetic, not the trajectory.

**And the gate to name in the room.** The incumbents on this plane are not software vendors with a moat;
they are **contingent-fee recovery firms**, who take a percentage of what they recover. That is the
**fourth gate type** in this network's catalogue (after accreditation, incorporation/nationality, and
certification/approved-device lists) and the only one that software alone can dislodge — but it means the
competing offer is "free until we recover", so a build has to be priced against a contingency, not against a
licence fee. Say that before a client's procurement team says it.

### Added 2026-12-04 (pass 24) — positioning that follows from the occupancy & percentage-rent plane

**The plane in one sentence.** Occupancy is retail's second-largest controllable cost after labour, and the
retail-specific part of it — percentage / turnover rent — is a number the **tenant** must compute from its
**own POS** and certify to its **landlord**. Two mandatory accounting regimes require it to be **disclosed
separately** and both **exclude it from the lease liability**. The result is measurable and stark: the
computable part (fixed liability, ROU asset) has a swarm of implementations; **the retail part has none.**

**⚠️ NO MARKET FIGURE EXISTS FOR THIS PLANE, AND THIS KB DECLARES THAT RATHER THAN FILLING IT.** No
plane-specific sizing of percentage-rent or turnover-rent software was located. Lease-accounting and
lease-administration software appear only inside broader real-estate or compliance-software categories in the
sources reached, none of which isolate this capability. The two usable *ratios* found, both to be quoted with
their scope:

| Figure | Scope, stated | Source | Status |
|---|---|---|---|
| **13.3% of faturamento** | rent + condomínio + fundo de promoção, shopping-centre operations, **Brazil** | Group Software 2026 study | Only measured occupancy ratio found in any region |
| **3%–7% of total rent** | percentage rent share, US mall REIT, **five-year range** | Taubman Centers 10-K, **FY2012** | ⚠️ **DATED 2012 — historical, not a 2026 benchmark** |
| **5%–10% / 7%** | aluguel percentual rate on faturamento, Brazil, by segment & bargaining power | two practitioner sources, disagreeing | Publish as a range, never as a point |

**Fifth consecutive confirmation of the rule from retail passes 8/10/23 and enterprise pass 36: publish a
RANGE WITH THE SCOPE NAMED, or declare the absence.** If a client asks for sizing, measure *their* universe:
stores × leases carrying a turnover clause × distinct clause variants × jurisdictions.

**How Globant should pitch it, by what the region actually gives you:**

- **EMEA — lead with the litigation.** `Hammerson`/abrdn v John Lewis is pending and the question is whether
  click-and-collect counts. Any UK retailer or landlord with a turnover lease has unquantified exposure right
  now. The deliverable is not a calculator; it is a **clause model plus a store-attribution ledger** that can
  answer "which sales belong to this store under *this* wording" and produce an evidence pack. The 1972-or-1979
  clause — *"mail, telephone or similar orders received or filled at or from the demised premises"* — is a
  two-pronged test over OMS fields, which means it is implementable today.
- **APAC — lead with the statute, and with the eight-day-old change.** Australia is the only jurisdiction
  where the turnover figure is **confidential by law** with an enumerated exception list, and NSW has just
  (assent **26 November 2026**, Act No 73 of 2026) **carved pharmacy takings out of the definition of
  turnover**. That is three typed requirements — per-line-of-business exclusion, aggregate-only disclosure
  with tenant suppression, and an exception-list access boundary. **Sell the readiness project before
  commencement is proclaimed, and never claim the Act is in force.**
- **North America — lead with the audit-adjacent reconciliation.** The ASC 842 **variable lease cost**
  disclosure line is mandatory and the only open-source code that touches it prints *"(not tracked)"*. Tie
  POS → clause → disclosed figure, with per-clause exclusions. It recurs every reporting period.
- **LATAM — lead with the fact that Brazil is the best-equipped market on the plane, because it is.** A
  channel-specific statute (Lei 8.245/1991 art. 54), a measured 13.3% occupancy ratio, a **permissive
  MIT CPC 06 engine that already pulls the discount rate from BACEN**, and a restrictive STJ posture that
  makes a defensible sales trail valuable. **Seventh consecutive retail pass in which this region is further
  along than its narrative.**

**What not to sell.** Not a percentage-rent *product*. The sixth gate (see `intel/trends.md` #96) is that the
specification on this plane is a **private bilateral contract interpreted by courts**, so there is nothing to
implement once and resell unchanged. The sellable asset is **configurability per lease** plus the
**attribution evidence**, delivered as an engagement — and the licence position is favourable, because the
only artefacts with real content on the plane are MIT.

### Added 2026-12-05 (pass 26) — positioning that follows from the point-of-sale consumer-credit plane

**The one-line position.** *"Your checkout now extends regulated credit in the EU, your platform has never
once computed the rate the law requires, and the only open-source engine that claims to is an empty
repository. We build the kernel, and we keep the per-country rulebook current for you."*

**What makes this defensible rather than a claim.** Nine codebases were measured first-hand this pass —
`apache/fineract`, `odoo/odoo`, `frappe/erpnext`, `frappe/lending`, `spree/spree`, `saleor/saleor`,
`medusajs/medusa`, `Sylius/Sylius`, `bagisto/bagisto`, plus `woocommerce/woocommerce` and `magento/magento2`
— and **`annual percentage rate` returns zero in every one.** That sentence can be said in a client meeting
and defended line by line.

- **EMEA — lead with the APR kernel and sell the register as the annuity.** The duty is live (2026-11-20),
  **eight member states are un-notified**, the Commission **refused** a one-year delay, and national Art. 31
  caps are still landing. Two deliverables: Recipe 101 (the kernel — small, testable, reusable across every
  EMEA engagement) and Recipe 102 (the member-state requirements register — a retainer, not a project).
  **Never price the EU and the UK as one thing**: CCD2 can make the retailer the creditor; the FCA exempts the
  merchant and the broker outright.
- **North America — sell furnishing and remediation, not disclosure.** The CFPB rule was withdrawn; the duty
  with real open code is Metro 2, where **four bureaus must parse what you send**. `moov-io/metro2` is
  Apache-2.0, 131★ and committed the day before this pass, **and it ships a validator** — so phase one is
  cheap, verifiable and carries no licensed-act problem. State the New York and Illinois licences as
  **preconditions on the plan**, never as work packages.
- **APAC — sell the licence evidence pack.** Australia has the deepest regime anywhere (since 2025-06-10):
  Australian Credit Licence, reg. 69G fee caps, AFCA membership, and the **90→120-day** assessment window that
  sets the staleness tolerance of the affordability record. Korea's controls are **computable ceilings**
  (~KRW 300,000 per customer; 15% of prior-quarter payments). **Numbers, not legal opinions — the fastest
  region on this plane to a defensible fixed price.**
- **LATAM — lead with margin, not compliance, and then sell the EU deadline.** The largest instalment base on
  earth and almost no BNPL-specific law. The sale is receivables and margin intelligence over the instalment
  record (Recipe 104), and the one hard deadline is **CCD2 reaching LATAM retailers selling cross-border into
  the Union**. ★ **And this region again holds permissive MIT code the duty-heavy regions lack** —
  `yanomateus/loan-calculator`'s **grossup solver** is the `crediário` arithmetic, Brazilian-authored.
  **Second consecutive retail pass where LATAM is further along than its narrative.**

**What not to sell.** Not "BNPL compliance" as a product. The obliged party changes across the Irish Sea, the
artefact changes between the EU and the US, and the control changes between Australia and Korea. **The
reusable asset is the APR kernel plus the requirements register; everything else is an engagement.** And do
not promise Fineract computes the APR — it mentions the phrase twice, once in prose and once in a code
comment on a picklist of interest-rate frequencies.


### Added 2026-12-05 (pass 27) — positioning that follows from the supply-chain forced-labour plane

**What a studio can say with evidence, and what it must not.**

1. ★★ **Lead with an audit, not a build.** The measured base rate is that **31 of 31 open-source name
   screens failed a list-coverage check**, and **22 of them carried none of DoD 1260H, the FCC Covered List
   or the UFLPA Entity List**. Any retail client that believes it already screens is, on the evidence,
   probably not screening for the forced-labour import ban. **Pattern 105 is a one- to two-week, no-model
   engagement that produces an auditor-readable finding.** It is the strongest cold-open this KB has
   produced on any plane, because the client's own stack supplies the proof.
2. **Correct the record on `yente` internally before a client does it for us.** Pass 25 of this KB tabled
   `opensanctions/yente` as the confirm engine of the trader plane. It remains excellent for identity, and
   **its default topic configuration omits this plane's lists**. The engine is not the gap; **the list
   inventory is.**
3. **Price the jurisdiction, as pass 26 taught.** The same retailer is **inside a live duty in the US**
   (UFLPA, rebuttable presumption, shipments already denied), **inside a duty that starts in December 2027
   in the EU** (FLR, with its risk database already overdue), **inside a narrative duty in Canada and
   Australia** (reports, no penalties — yet), and **inside no local duty at all in most of LATAM**.
   **Four regions, four different products, and selling the EU one in 2026 is selling 2029.**
4. **Sell the defensible evidentiary record.** Third plane running (media-73, media-75, enterprise-36) and
   the first where the buyer *carries the burden of proof by statute*: under a rebuttable presumption the
   importer must rebut. **The record is the defence, not a by-product of it.**
5. ⛔ **Budget to write the ingest and storage layer, and say so in the SOW.** media-75's scoping rule holds
   here exactly: **the live datasets on this plane are unlicensed** (two working UFLPA screeners, the
   Brazilian register script, the satellite fisheries dataset), the registry is **GPL-3.0**, the statement
   baseline is **CC-BY-4.0**, and the one clean MIT asset's **data is CC BY 4.0 with attribution**.
   **You will reuse the list files and the matcher; you will build the join, the audit trail and the
   evidence store.**
6. **Do not promise a market number.** None exists for this plane (see the pass-27 addendum below).
   Measure the client's own universe instead: **suppliers × tiers × jurisdictions in scope × list-refresh
   cycles per year**, which is also the billing unit.

### Added 2026-12-06 (pass 29) — positioning that follows from the repair & spare-parts obligation plane

**The pitch is different in every region on this plane, and for once that is not a complication — it is the
product.** This is the first plane in 29 where the duty's *addressee* changes by region, so the same capability
has to be sold four different ways.

| Region | Who owes what | How the studio sells it | Size of the build |
|---|---|---|---|
| **EMEA** | The client owes a **number** (legal-guarantee period **+12 months** on a repair election) and, if it has an own-brand range, **the full manufacturer repair duty** | **Compliance, and the deadline has already passed (2026-07-31).** Open with the private-label question — *"which of your own-brand lines are in Annex II scope?"* — because that one answer decides whether the engagement is a field on an order line or a repair operation | **Small-to-medium, and it is a join, not a green field:** Odoo's `repair` module (LGPL-3, verified) + an existing warranty date + a remedy-election event |
| **EMEA, France only** | A **durability index displayed next to the price**, on two indices and two scopes at once | **Merchandising + data, not legal.** The index has **no schema repository** for its current form; the superseded one is Licence Ouverte 2.0 and stale | **Medium**, and it is mostly data sourcing, exactly like pass 28's label |
| **North America** | **Nothing.** The duties run to manufacturers across six states | **Supplier assurance, not compliance.** Sell *"can you prove your private-label manufacturers satisfy six divergent state regimes, three of which ban parts pairing from three different dates?"* | **Medium** — a supplier attestation register, no customer-facing surface |
| **APAC** | **Nothing** (a consumer guarantee creates liability, not an artefact) | **Watch-and-wait, and say so.** The honest pitch is *"there is nothing to build until Korea enacts"* | **Zero today** |
| **LATAM** | **Nothing, by express exclusion** (Brazil CDC art. 32) | **Pure commercial differentiation.** In Chile the consumer elects the remedy and repair is free including parts — so the deliverable is a **remedy-cost forecast**, not an evidence trail | **Small, and it is analytics** |

★★★ **The one-sentence positioning.** *"On repair, Europe owes you a number, North America owes you a supplier
audit, Asia-Pacific owes you nothing yet, and Latin America has written you out of the statute — so we build
the number once and sell the same model as compliance in the EU, as assurance in the US, and as margin in
Brazil and Chile."*

⚠️ **And the honest caveat to carry into the room**, because this KB's credibility is the asset: **the exact
12-month figure is a secondary claim.** `eur-lex.europa.eu` does not resolve from this environment, so Art. 16
of Directive (EU) 2024/1799 was **not read**. The number is corroborated by compliance commentary and by the
article-citing source of the only implementation on the plane — **and it still must be read against the
Official Journal before it is quoted as a deliverable's specification.**

### Added 2026-12-07 (pass 30) — positioning that follows from the cancellation & auto-renewal plane

1. **Lead with the anchor resolver, not with "compliance".** The plane's whole technical difficulty is that
   `renewal`, `cancellation_deadline`, `trial_end`, `price_change` and `charge` are five different dates, a
   billing system stores one, and **23 distinct statutory windows** hang off them. **A function from
   (subscription, jurisdiction) to five dates, plus a scheduler, plus a consent ledger with a retention
   clock — that is the engagement, it is weeks not quarters, and nothing in open source does it.**
2. **Sell the German page as the global design.** Germany's § 312k, as narrowed by the BGH in 2026, is the
   strict superset: **a page built to it is lawful in Colorado, and the reverse is unlawful in Germany.** One
   design, every market, and a defensible reason for the choice. This is the rare plane where "build to the
   strictest" is provable rather than cautious.
3. **Price the risk per consumer, not per incident.** ROSCA penalties run **up to $53,088 per violation,
   counted per consumer**, with **Amazon at $2.5bn** and **Adobe at $150m** as the public examples, and
   **no private right of action** — meaning the counterparty is an attorney general, not a class. **One defective
   checkout template multiplies by the subscriber base.** That is the number that funds this work, and it is the
   largest exposure figure in this file.
4. **Take Australia now.** It is the **only** jurisdiction on the plane where the duty is legislated and **not
   yet in force** (**2027-07-01**, penalties to **A$100m**). A client there can be built correctly instead of
   remediated. **~7 months of runway is the best timing available on any plane in this KB.**
5. **Demo Japan first.** § 12-6's six-item 最終確認画面 is a **rendered page**, not a scheduled notice — so it is
   testable by screenshot diffing in CI with no clock, no scheduler and no anchor resolver. **It is the cheapest
   credible demo on the plane and it can be built in a day.**
6. **In Brazil, check the sector before quoting the law.** Decreto 11.034 art. 14 is ferocious — immediate
   effect, every channel, no forms — and **generally does not reach streaming, apps, subscription clubs or
   gyms**. Quoting it at a retail client whose club falls outside it is the kind of error that loses the room.
   **Sell the stricter build as where Brazil is heading**, since bills on exactly this gap are live in Congress.
7. **Rename the workstream.** Not "click to cancel". **Sign-up is the largest stage of this law (74 of 215
   requirements) and cancellation is third (57).** A proposal scoped to the cancel button under-scopes the duty
   by two thirds and will be re-scoped in front of the client.
8. **Use the CC-BY catalogue, and fail the build on its own flag.** `checkbox-site/auto-renewal-laws` is
   **CC-BY-4.0, 215 requirements, citation and effective date per row** — attribution is the only cost, and it
   removes the entire legal-research line item for the US. **But every row self-declares
   `legal_review_status: "draft"`.** ⇒ **Put the field in the pipeline and gate on it: ship the engine, and let
   counsel clear rows. That turns an unreviewed dataset from a liability into a workflow — and it is a
   differentiator no competitor reading the same README will have noticed.**

## Market size — pass 26 addendum

★ **Unlike retail passes 71–74 of the media KB, this plane HAS numbers — but they measure the thing being
regulated, not the cost of regulating it.** Both must be quoted, and separately.

**What is actually sized (the regulated activity).** Global BNPL **GMV** estimates for 2026 span
**~US$526B to ~US$680B**, with ~**US$560B** the most frequently converged figure for 2025 and
**5–6% of global e-commerce payments**. ⚠️ **The spread is not noise — it is definitional**: sources mix core
BNPL GMV, card-linked instalments and broader "pay-later" definitions. Provider **revenue** is a different
measure again: one estimate puts it at **~US$28.4B for 2026**, up from ~US$23.4B in 2025, with a ~US$90B
projection for 2035. Company-level anchors: **Affirm** reported FY GMV of **US$50.2B** (+37%); **Klarna**
guided 2026 GMV to **US$149–151B**. **Always state the measure or state the range.**

**What is NOT sized, and this is the fourth consecutive fleet plane to refuse a headline compliance number.**
There is no figure, globally or in any region, for **consumer-credit disclosure compliance tooling** — not for
APR computation, not for SECCI generation, not for CCD2 readiness. The sized categories above measure the
**credit extended**, which is the thing disclosed, **not the cost of disclosing it**.

**Countable units to use instead, per region:**
- **EMEA:** obliged creditors × member states in scope × (products × national Art. 31 variants); SECCI
  renders per application; **member-state rulebook revisions per year** — the register's billing unit.
- **North America:** accounts furnished per month × bureaus (4) × dispute/correction cycles; state licences
  held.
- **APAC:** LCCC assessments per period × the 120-day staleness window; for Korea, continuous exposure checks
  against two ceilings.
- **LATAM:** instalment plans × tiers × channels, priced against implied financing cost and realised default.

### Gap register — pass 26

| Gap | Status | What would close it |
|---|---|---|
| **No primary regulatory text read.** `eur-lex.europa.eu` unreachable; 15th consecutive fleet pass without a primary instrument | **Open, cause known** (legal-25) | A working channel. Every date/article in pass 26 is a named-source search result; **all repo facts are first-hand** |
| **Belgium CKP / France FICP not searched** — the natural experiment for `intel/trends.md` #107 | **Open, highest value** | ★ **First task of the next retail pass on this plane.** A mandatory credit register converts CCD2's human recipient into a machine one; permissive supply should appear there first, or the machine-recipient term should be dropped |
| **Australia reg. 69G fee caps (A$200 / A$125)** from one secondary source | **Unverified, not propagated** | Read the NCCP Regulations |
| **BCB Resolution 80/2021 BNPL registration** from one vendor blog | **Unverified, not propagated** | A Banco Central source |
| **NY DFS rule finalisation status** after 2026-09-14 comment close | **Unknown** | A DFS filing check |
| **India RBI Digital Lending Directions** | **Uninvestigated, not refuted** | A dedicated India search |
| **No CJK or Arabic query run on this plane** | **Open, deliberate** | Exactly the gap healthcare-22 found decisive in APAC |
| **Brazil's CDC consumer-credit disclosure rules not examined** | **Open** | The closest LATAM analogue to CCD2 disclosure; would test #107 in-region |
| **Argentina, Chile, Colombia, Peru, Uruguay + Central America & Caribbean** | **Not reached** | Per-country search; `Ahora 12`, CMF rules |
| **Canada, Mexico CNBV, Illinois statute text** | **Not reached** | Per-jurisdiction search |
| **`upsidelab/enthusiast`** (named by a roundup as MIT retail AI) | **Unverified** | `git ls-remote` + licence byte read |
| **`andrew-goad/metro2-remediation-sandbox`** — MIT, 1★, pushed 2026-12-05 | **Resolved, not cloned** | Clone before building on it (Recipe 103) |
| **`woocommerce`, `magento2`, `Sylius`, `bagisto` star counts** | From search metadata, **not re-read** | Their **code-search counts and paths are first-hand** |
| **`boredbird/woe` licensor says "The Python Packaging Authority"** — licence defect #22 | **Open item** | ★ Ask the author to correct the copyright holder. Clean MIT grant, wrong licensor, **cannot carry a provenance warranty as-is** |
| **No repo was EXECUTED this pass** — all cloned or listed only | **Declared** | The first billable hour on Recipe 101 is a feasibility test, not a build |

## Market size — pass 27 addendum

**There is no market figure for this plane, and that is the eighth consecutive confirmation of the
retail 8/10/23 rule.** No sizing exists — globally or in any region — for **forced-labour or human-rights
supply-chain due-diligence tooling**: not for restricted-party screening of forced-labour lists, not for
modern-slavery statement production or analysis, not for CSDDD readiness. What is reachable measures either
the **regulated activity** or an **adjacent software category**, and neither may be presented as this
plane's market.

**What is actually countable, and it is enforcement volume rather than spend** [secondary sources]:
**>24,300 shipments** denied entry under the UFLPA, worth close to **$1 billion**; **187 entities** on the
Entity List after the **2026-08-03** expansion (⚠️ **the maintained dataset publishes 190 records — entities
versus rows, conflict unresolved**); **~50** CBSA forced-labour detentions in 2025; **613** entries on
Brazil's register in April 2026, **553 workers** covered by the October 2026 update; **42.1%** HRDD
implementation among large Japanese manufacturers; **11** of 27 member states having designated an FLR
competent authority.

**Adjacent AI-in-retail figures, quoted only with their spread** [secondary]: global AI-in-retail at
**$18.4B for 2026** with North America at **39.4% / $5.90B** from one aggregator, against **$6.43B** for the
Americas from Mordor — ⚠️ **two houses, two definitions; use the direction, never the point.** McKinsey's
**€240–320B** five-year value estimate for European retail is a value-at-stake estimate, **not a software
market**, and must never be quoted as one.

**Countable units to use instead, per region:**
- **North America:** suppliers × tiers screened × **list-refresh cycles per year** (the Entity List moved
  twice in 2026); plus shipments at risk × detention exposure. **This is the billing unit.**
- **EMEA:** obliged entities × member states × **list/database publication events** once the FLR risk
  database exists; CSDDD work is priced for **2028–29**, not now.
- **APAC:** reporting entities × **reasonable-steps evidence files** per cycle, priced against the proposed
  AUD 100M (or 50M) threshold.
- **LATAM:** suppliers × **register publication cycles** (two-year listing, republished not streamed) ×
  buyer-driven attestation requests.

★ **The honest read, and it is the same conclusion media-75 reached by another route: a segment with no
vendors and no figure is not unmeasured, it is unformed — and here the proof is in the supply.** The most
on-plane artefacts are a 0★ bot repo with no licence, a 3★ MIT dataset maintained by one person, and a
29★ project dead since 2023. **The billable objects are the audit, the join, the evidence store and the
negotiated grant.**

### Gap register — pass 27

| Gap | Status | What would close it |
|---|---|---|
| **No primary regulatory text read — sixteenth consecutive fleet pass.** `eur-lex.europa.eu` unreachable (cause settled in legal-25); I spent **zero** calls re-testing it | **Open, cause known** | A working channel. **Every regulatory date and figure in pass 27 is a named-source search result; every repo fact is first-hand** |
| **EU FLR risk database** — legally due **2026-06-14**, not published | ★ **Open, and it is #114's dated falsifier** | Re-measure `CSDDD` (31) and EU `forced labour` (29) when it publishes. **This is a deliverable, not an observation** |
| **UFLPA Entity List count: 187 entities vs 190 records** | **Conflict, unresolved** | Re-derive from the Federal Register notice of 2026-08-03 |
| **No CJK query run** — second consecutive retail pass with this gap open | **Open, deliberate** | Exactly the gap healthcare-22 found decisive in APAC. India not searched at all |
| **No German-language query** — so Germany's LkSG zero is **weak** | **Open** | Real German supply-chain terminology, as healthcare-23 required for its own German zero |
| **France *devoir de vigilance*, Norway Transparency Act** | **Not searched** | Both are in-force statutes; `devoir de vigilance` is at 0 in this KB |
| **US state statutes** — California Transparency in Supply Chains Act, Illinois-style laws | **Not reached** | Per-state search; pass 26 left the same US state layer unmeasured |
| **Is Brazil's Cadastro de Empregadores machine-readable?** | **Unverified, and it is the cheapest high-value check** | One fetch of the MTE publication. **It decides whether Pattern 107 step 1 is an afternoon or a fortnight** |
| **Argentina, Peru, Uruguay, Central America; Chilean bill status** | **Not reached** | Per-country search |
| **The 31-screen coverage audit** | **Read, not reproduced** | Re-run the author's `coverage` check independently; open `koala73/worldmonitor#10998` and `moov-io/watchman#1019` |
| **`opensanctions/yente` default topic filter** — the claim that it drops export-control parties | **Second-hand (author's README)** | Read `yente`'s own default config. ★ **It would confirm or kill the strongest sales line in this pass** |
| **No repo was EXECUTED this pass** — cloned, `ls-tree`d, licence-read and ZIP-opened only | **Declared** | The first billable hour on Pattern 105 is a feasibility test, not a build |
| **`Shubham-Safaya/threadpass`** (DPP + UFLPA textile one-pager, 0★, no licence) | **Resolved as live, not tabled** | Low value; recorded so it is not re-discovered |
| **The FINOS/Linux Foundation 2026 report on AI and open source** | **Open, SIXTH consecutive pass deferred** | ★ **Somebody should simply read it** |


## Market size — pass 28 addendum

**No figure exists for this plane, and that is now the tenth consecutive confirmation of retail 8/10/23.**
A direct search for energy-label or product-compliance software sizing returned **no market figure, no analyst
estimate and no spend number** — only the registry's own documentation and one vendor's marketing pages.
⇒ **Do not manufacture a number. The honest framing is a volume, not a market.**

**The solid figures, all PHYSICAL or REGULATORY rather than financial** (named-source search results, no primary
documents read):

| Quantity | Figure | Source quality |
|---|---|---|
| Models registered in EPREL | **more than 1,500,000 by spring 2023** | Commission page via search. ★ **The strongest number on the plane — and it is a count of compliance artefacts, not of money** |
| EU ecodesign product groups | **more than 30**, of which **15 carry an energy label** | Council document, 2026 |
| EPREL in force since | **2019-01-01** | Commission / consultancy, consistent across sources |
| Scope expansion | reported as continuous **to 2027** | Austrian FFG presentation ⚠️ single source |
| Open-source coverage of labelled groups | **2 of 15** (`marcmarine/energy-label`) | ★ **First-hand: read from the repo's own docs and `PRODUCT_GROUPS`** |
| On-plane repositories, read side vs write side | **47 : 1** | ★ **First-hand this pass** |
| Open Google feed generators carrying the label attribute | **0 of 4** (958 files cloned and grepped) | ★ **First-hand this pass** |

⛔ **The commercial market exists and is proprietary on both sides, which is the pass's sizing answer.** Google
Merchant Center intermediates the read/display side through a register-backed `certification` attribute;
`gepard.io` sells automation of register data preparation, validation and submission on the write side.
**Neither publishes a figure, and neither can be forked.** ⇒ **A plane whose integration has already been
absorbed by proprietary intermediaries will never show up in a software-market table, because the spend is
booked as advertising operations and as PIM licensing.**

★ **The only honest sizing sentence for a client deck:** *"More than 1.5 million product models were registered
in the EU's energy-label registry by 2023, across 15 labelled product groups; the open-source tooling for it
covers two of those groups, and no open product feed generator can carry the attribute the label travels in."*
**Every clause of that is sourced above and two of the three are first-hand.**

### Gap register — pass 28

| Gap | Status | What would close it |
|---|---|---|
| **No primary regulatory text read — seventeenth consecutive fleet pass.** `eprel.ec.europa.eu` and `energy-efficient-products.ec.europa.eu` both returned **HTTP 000 / `connect_rejected` 403** at the egress proxy. **I spent one attempt and did not retry** | **Open, cause known** | Those two hosts allowed in the session's network settings. **Every regulatory, registry and label-display fact in pass 28 is a named-source search result; every repo fact is first-hand** |
| **`Facilo-es/labelfill` is GPLv2-or-later with no licence text, and nobody has asked the author for a grant** | ★★★ **Open, and it is the highest-value unperformed action in 28 retail passes** | One email. **It is the only dealer-side implementation on earth and it is 22 days old.** The same applies to `julirossi150-dotcom/elegi-eficiente` and `Leocarletto/INMETRO_PBEV2026_eda`, both live and unlicensed |
| **COM(2026) 565 / 2026/0169(COD) not read** — contents are Parliament/Council summaries via search | ★ **Open, and it is this pass's dated falsifier** | Read the proposal. **If the supplier label-image upload really is dropped, `marcmarine/energy-label` changes from a supplier tool to a dealer tool, and Pattern 109's premise is confirmed in law** |
| **The unverified-supplier API exclusion is consultancy-sourced, not official** | **Open, and it is the strongest sales line in this pass** | ★ **Confirm with the registry directly. It decides whether Pattern 112 is a real risk register entry or a vendor myth** |
| **Google's transition date conflicts with itself** — 2024-09-01 on one help page, April 2025 on another | **Conflict, unresolved, NOT averaged** | Read the live Merchant Center spec. **Do not cite either date from this KB** |
| **Implementing Regulation (EU) 2024/994 attributed by a consultancy blog** | **Unverified attribution** | One EUR-Lex read, when the channel allows |
| **CPNP premise corrected mid-pass** — I assumed authorities-and-poison-centres only; the Commission also lists responsible persons **and distributors** | ✅ **Closed, and the correction strengthened the finding**: CPNP grants the retailer access and still has zero code ⇒ access is not the variable, bulk machine access is | — |
| **Is INMETRO's PBE database publicly downloadable today?** | **Unverified, and the cheapest high-value check in LATAM** | One fetch. **It decides whether Pattern 113 step 1 in Brazil is an afternoon or a quarter** |
| **Canada not searched at all** (NRCan energy-efficiency regulations and reporting database) | **Open** | One region-specific search. North America was measured as US-plus-California only |
| **UK post-Brexit energy-labelling regime not searched separately** | **Open** | `marcmarine/energy-label` ships GB support, so the divergence is already real in code |
| **Chile, Peru, Colombia, Uruguay; Mexico's NOM register** | **Not reached** | Per-country search in Spanish |
| **Korea, Thailand, Vietnam, Indonesia not queried** | **Open** | Per-country, in-language, **with the process word** (see pass 28's method notes) |
| **No repo was EXECUTED this pass** — cloned, tree-read, licence-read and grepped only | **Declared** | The first billable hour on Pattern 109 is a feasibility test, not a build |
| **`\bink\b`-style unresolved census residue**: `registration number` **14** and `recall` **129** were not attributed line by line | **Open, low value** | Both are generic and sit in other planes; recorded so a later pass does not read them as coverage |
| **The FINOS/Linux Foundation 2026 report on AI and open source** | **Open, SEVENTH consecutive pass deferred** | ★★ **Somebody should simply read it. Carrying it an eighth time is worse than retiring it** |
| **Apache OFBiz and Dolibarr module-by-module** | **Open — inherited from the fleet, never opened in retail** | Pay it or formally retire it. **This pass did neither and says so** |

## Market size — pass 29 addendum

**This plane has no market-size figure, and that is a finding rather than a gap.** Repair obligations are not
bought as a category: in EMEA the spend lands inside legal-guarantee operations and own-brand compliance, in
North America inside supplier assurance, and in LATAM inside returns-cost forecasting. **No source consulted
this pass sized "repair compliance software", and no vendor category exists for it.** ⇒ Size it the way pass 27
sized its plane: on the client's own universe. The billing unit on this plane is
**own-brand SKUs in Annex II scope × jurisdictions × remedy elections per year** — the third of which the client
already measures, because it is the return rate.

**Secondary figures carried into the regional sections this pass**, recorded here so no one quotes them as
measurements: McKinsey's **€240–320bn** five-year European retail AI value; TCS's **24%** of European retailers
using AI for autonomous decision-making; Deloitte's APAC **~29% → 76% in two years** agentic adoption and
**two-thirds of new global retail sales**; Adyen's Mexican **42% (from 15%)** consumer AI-assistant use; the
LATAM **38% implemented / 23% producing value** split; Google Cloud / R/GA's **80%** of LATAM e-commerce
platforms with critical technical deficiencies; Euromonitor's Mexican **+40% / +15 points**; and North America's
irreconcilable share readings — **39.4% ($5.90bn, 2026)** versus Mordor's **66.83% (2025 value)**. ⚠️ **The last
pair is a 27-point gap on the same quantity and it is a definition problem, exactly like the 8× retail-media
gap recorded in the pass-3 addendum. Do not average them.**

### Gap register — pass 29

| Gap | Status | What to do |
|---|---|---|
| **`eur-lex.europa.eu` does not resolve from this environment** | 🔴 **NEW, and it blocked the central number of this pass** | **Top network-configuration item for this KB.** Art. 16 of Dir (EU) 2024/1799 (the **+12-month** extension) and Art. 4/Annex I could not be read against the Official Journal |
| **The +12-month liability extension is a secondary claim carrying an exact number** | 🔴 **Open — flagged, quotable only with the caveat** | Read Art. 16 the moment EUR-Lex is reachable. **It is the specification of the deliverable** |
| **France's *indice de durabilité*: commencement dates conflict (2025-01-08 / 2025-04-08 vs "January 2026")** | 🔴 **Open** | Read Légifrance. **A display duty whose start date is unknown cannot be put in a statement of work** |
| **France's current index has no schema repository** (`etalab/indice-de-durabilite` dead; only the superseded index is published, LO 2.0, stale since 2024-10-11) | 🟡 **Measured, informative** | Ask Etalab. **A schema-less display duty is the pass-28 pattern repeating** |
| **The Open Repair Alliance grants nothing: 4 repos, 112 licence probes, 112 × 404; CC BY-SA 4.0 declared in a README line only** | 🔴 **Open — procurement item** | **Ask the Alliance directly before any model touches the 305,649 records.** Two weeks, not an afternoon |
| **North America: no retailer duty identified in any of six state statutes — and no statute text was read** | 🟡 **Informed negative, with its own caveat** | Read the six statutes before the negative is sold as assurance |
| **US state parts-pairing status: sources contradict each other (CO/OR "outright" vs CA "no ban"); Minnesota unaddressed** | 🔴 **Open** | Read the statutes. **This KB is currently carrying a contradiction, and says so** |
| **Korea's R2R draft: enactment unconfirmed** | 🟡 **Watch item, and the highest-value one on the plane** | If enacted with mandatory ratings + labelling, APAC acquires an artefact and pass 28's law predicts supply follows |
| **Australia farm-machinery legislation: "to be tabled from February 2026" — not confirmed tabled** | 🟡 **Open** | Check the parliamentary record |
| **ACCC enforcement: "proceedings against Subaru Australia, Aug 2026" vs "one infringement notice in 3.5 years"** | 🟡 **Open, sources disagree** | Check the ACCC's own announcements |
| **Mexico: PROFECO / LFPC not read; only a secondary "90 days" mention** | 🟡 **Open** | A Spanish-language primary-source pass |
| **Brazil: the bill extending art. 32 to "never shorter than useful life" — status unknown** | 🟡 **Open** | Check the Congress record |
| **`## Opportunities by region` duplicate heading in this file** | 🔴 **STILL UNFIXED — inherited from passes 14, 77-media and 28** | Measured again this pass: **one tree, four `###` regions, no duplicate region headers.** The reported duplicate `## Opportunities by region` was **not reproduced**; the structure read cleanly. **Someone should close this item as stale rather than carrying it a fourth time** |
| **`###` vs `####` region-block depth inconsistency** | 🟢 **Measured and consistent in retail** | **This KB uses `###` for the four regions and `####` for per-pass additions, consistently.** The inconsistency noted in the fleet note belongs to **media**, not retail. **Closed for retail** |
| **Apache OFBiz and Dolibarr module-by-module review** | **Open — inherited from the fleet, EIGHTH consecutive pass deferred** | **This pass touched OFBiz's returns/warranty model from the outside only and says so.** Pay it or formally retire it |
| **The FINOS/Linux Foundation 2026 report on AI and open source** | **Open, EIGHTH consecutive pass deferred** | ★★ **Located 2026-08-31 and never read. Carrying it a ninth time is worse than retiring it** |
| **The CKP (Belgium) / FICP (France) item from `retail` pass 26** | **Open, fourteenth pass untouched** | Not this plane; not adopted |

## Market size — pass 30 addendum

**No new retail market-size figure was measured this pass, and the plane does not have one.** There is no
published market size for subscription-compliance tooling; the mandated market queries returned the same
consultancy forecasts this file already carries. Recorded instead, as the closest quantifications of this
plane's commercial weight — **all of them exposure figures rather than market figures**:

| Figure | Value | Source grade |
|---|---|---|
| ROSCA civil penalty ceiling | **$53,088 per violation, counted per consumer** | From the `exposure` object of the CC-BY catalogue; **self-declared `draft`** |
| FTC redress, Amazon | **$2.5bn** | Named in the same catalogue as a worked example; widely reported |
| FTC redress, Adobe | **$150m** | Same |
| NYC DCWP penalties | **from $525, uncapped per violation, up to $3,500** + restitution of all charges after the first cancellation attempt | Law-firm alerts + city announcements; **two independent sources** |
| Australia UTP penalties | **up to A$100m** | Law-firm commentary + Treasury minister's release |
| Germany § 312k remedy | **not a fine — a Sonderkündigungsrecht: the consumer may terminate at any time without notice** | German law-firm commentary; **statute not read** |

⇒ ★★★ **This plane's economics are not a market, they are a loss function — and that is why it sells.** Every
other plane in this KB has been pitched against a market-size estimate of debatable definition (see the
**27-point share gap** this file has carried since pass 3). **This one is priced off a per-consumer penalty and
a contract-term forfeiture, both of which a CFO can compute from their own subscriber count.**

**New secondary AI-retail figures this pass**, recorded for continuity and not independently verified:
McKinsey **€240–320bn** of value from scaled AI in European retail over five years; Deloitte, APAC driving
**~two-thirds** of new global retail sales with agentic adoption **~29% → 76%** in two years; TCS, only **24%**
using AI for autonomous decision-making; Gartner, **40%** of enterprise applications carrying task-specific
agents by end-2026; Retail Insider, AI platforms driving **$20.9bn** of retail spending in 2026 (~4× 2025).

### 📋 Gap register — pass 30

**Instruments and measurements, ranked by what the next pass should do first.**

1. 🔴 **`curl -sI` IS BLIND IN THIS ENVIRONMENT — SECOND INDEPENDENT CONFIRMATION, DIFFERENT KB, DIFFERENT
   PLANE.** A live repository and an **invented** one both return **403**. The run instruction still mandates it.
   **The instrument that discriminates: `git ls-remote --exit-code <url> HEAD` (9/9 live, 3/3 invented controls
   dead).** 📌 **Fleet action: amend the instruction. Two passes have now raised this independently.**
2. 🔴 **`gh api repos/{owner}/{repo}` returns HTTP 403 for unattached repositories — NEW THIS PASS.** It is a
   session-scope refusal, not a rate limit. **Substitute: `gh api -X GET search/repositories -f q='repo:<slug>'`**,
   which carries licence, stars, forks, size, language, default branch and both timestamps. ⚠️ **It returned
   HTTP 422 for `vendure-ecommerce/vendure` — a 422 is UNMEASURED, not absent.**
3. 🔴 **THE FLEET'S `.gitignore` CHANNEL-CONTROL RULE IS FALSIFIED.** `.gitignore` returned **404** for two
   repositories whose `README.md` returned **200**. **Corrected rule: probe a LIST of candidate control paths
   and require at least one 200 before affirming an absence. No single control path is reliable — in either
   direction.** Generalising from one specimen is what installed the wrong rule.
4. 🟢 **RAW LICENCE HASHES TRAVEL BETWEEN PASSES; NORMALISED ONES DO NOT.** `AiSophical/FairCancel` measured
   **34,523 B · `0d96a4ff68ad`** — byte-identical to this KB's own Open Food Facts AGPL-3.0 figure from an
   earlier pass on an unrelated repo. **First cross-pass licence-hash confirmation in this KB.** 📌 **Fleet
   action: publish RAW byte counts and RAW sha256. Publish a normalised hash only beside its normaliser.**
5. 🔴 **AND AN ADDITION TO THAT, BECAUSE MY OWN HYPOTHESIS DIED.** My four MIT specimens share one normalised
   body (`47f1215a73ab`, normaliser published in the method notes) while the **`rust-lang/rust` positive control
   gives `c2b6a779db10`**. I hypothesised the cause was a missing copyright line and **tested it: rust's file has
   three copyright-matching lines, same as the others. THE HYPOTHESIS WAS FALSE.** The real cause is that
   **rust ships a genuinely different MIT *wording*** (no `MIT License` title line, different line structure).
   ⇒ **The fleet's "MIT constant" is several numbers for TWO reasons, not one: different normalisers AND
   different upstream MIT templates. State which template you compared against, not just which normaliser.**
6. ⛔ **NO PRIMARY NORMATIVE TEXT WAS READ — FIFTH CONSECUTIVE PASS IN THIS FLEET, BUT THE CAUSE IS NOW NAMED
   AND IT IS NOT NEGLIGENCE.** `commission.europa.eu` **does not resolve in this environment** (network policy),
   which killed the one primary read attempted this pass (the Digital Fairness Act page). 📌 **This is a
   CONFIGURATION item, not a discipline item: allow `commission.europa.eu`, `eur-lex.europa.eu`,
   `leginfo.legislature.ca.gov`, `www.nyc.gov`, `leg.colorado.gov`, `www.planalto.gov.br`, `laws.e-gov.go.jp`.**
   Unread this pass: the Eighth Circuit opinion, AB 2863, 6 RCNY 5-110, SB 25-145, § 312k BGB, BGH I ZR 200/25
   and I ZR 243/25, the DFA proposal, 特定商取引法 § 12-6, Decreto 11.034 and 13.135, the Australian UTP Act.
7. ⚠️ **UNMEASURED JURISDICTIONS, worst first: the UK** (DMCC Act 2024 subscription regime — **not researched,
   and `FairCancel` claims UK coverage unverified; do not take a UK engagement off this file**); **Mexico**
   (no PROFECO instrument identified — an unperformed measurement, not an absence); **Korea, China, India,
   Singapore**; **Argentina, Chile, Colombia, Peru**; **Canada**. **Africa and the Gulf unreached for the sixth
   consecutive pass.**
8. ⚠️ **THE PLATFORM-LAYER TEST THAT MATTERS WAS NOT RUN.** The zeros in `verticals/solutions.md` are counted
   in **READMEs**, which are positioning, not feature inventories. **The real question — does any open billing
   platform model a notice window against a statutory anchor — needs the source trees.** This session's GitHub
   code search does not reach out-of-scope repositories and **no third-party repository was cloned or executed
   this pass.** 📌 **Cheap next step: clone Kill Bill and Lago and grep their schemas for a notice/anchor concept.**
9. ⚠️ **`medusajs/medusa` reports `NOASSERTION`** while earlier passes of this KB record it as MIT. **Not
   resolved this pass. Read its licence file by bytes before relying on either answer.**
10. ⚠️ **`apache/ofbiz` (804★) was last pushed 2020-04-27** and its own description says development moved to
    `ofbiz-framework`. **Earlier passes cite the stale mirror. Fix the citations.**
11. ⚠️ **`Decreto 13.135/2026` (Brazil) — single low-authority source, effective date reported as 2 November,
    unverified.** Load-bearing for any Brazilian SAC claim. **Resolve first, it is cheap.**
12. ⚠️ **Colorado SB 25-145's phasing** (2025-08-06 vs 2026-02-16) **is reported inconsistently across sources;
    enacted text not read.** The B2B extension is the part a client will challenge.
13. ⚠️ **`AiSophical/FairCancel`'s claim of "EU, UK, Visa, Mastercard" coverage is UNVERIFIED** — AGPL-3.0,
    created and last pushed the same day, never maintained. **The card-network rules (Visa/Mastercard
    subscription-merchant requirements) are a whole unmeasured layer of this plane and they are contractual,
    not statutory.**
14. ⚠️ **The CC-BY catalogue's own limits, to pass to any client who receives it:** `legal_review_status`
    **`draft` on 215/215 rows**; **23 of 53 jurisdictions carry zero requirements** (including TX, PA, OH, NJ,
    WA); and the **NYC key/id mismatch** (`US-NY-NYC` vs `US-NY.NYC.`) will break a naive join.
15. ⚠️ **NOTHING WAS EXECUTED AND NO ACCEPTANCE TEST WAS RUN — eighth-plus consecutive pass in this fleet.**
    ⇒ **But this plane has the cheapest possible test and the next pass should just run it: the CC-BY catalogue
    is 215 rows of public data with citations, so an anchor resolver (Pattern 118) can be evaluated against it
    with no client, no personal data, no credential and no paid dependency.** 📌 **A pass that implements
    Pattern 118 against this dataset and reports pass/fail per requirement is the highest-value, lowest-cost
    work left on this plane.**
16. 🟢 **RETIRED: the "no regional AI-retail regulatory instrument" query.** Five consecutive passes, same null
    result in NA and LATAM. **It is a property of the query. Stop spending a search on it** — the rules that
    bind retail AI in those regions arrive through consumer-protection and payments law, which is what this
    plane measures.

## Market size — pass 31 addendum

⛔ **NOT SIZED, and the honest answer is a named proxy with its spread shown.** **No market figure exists for
all-in-pricing or junk-fee compliance software.** A targeted search returned nothing for the niche; what came
back instead were adjacent categories, and they are quoted here only as bounds.

| Proxy | Figure | Firm | Use it for |
|---|---|---|---|
| Healthcare price-transparency software | **USD 2.46 B (2025) → 9.42 B (2034), 16.1% CAGR**; ~**2.70 B for 2026** | Trend X Insights | the closest structural analogue — a *display* duty creating a software category |
| Healthcare price-transparency systems | **USD 2.0 B (2025) → 2.35 B (2026), 17.4% CAGR** | The Business Research Company | cross-check: **two firms differ by ~15% on the same year** |
| Healthcare price transparency | **USD 1.12 B (2025)** | Research and Markets | third reading of the same year — **a 2.2× spread against Trend X** |
| Compliance software (broad) | **USD 39.3 B** · **40.82 B** · **68.93 B**, all for **2026** | Grand View · Mordor · Business Research Insights | ⚠️ **a 75% spread on one year across three firms** |
| Dynamic pricing software | **USD 6.9 B by 2030** | (as cited) | 🔴 **do NOT use — this is price *optimisation*, the opposite side of this plane** |

⇒ 🟢 **USE THE HEALTHCARE PRICE-TRANSPARENCY PROXY, NOT THE COMPLIANCE-SOFTWARE ONE, AND SAY WHY.** Healthcare
price transparency is the one category in the market-research corpus created by **exactly this kind of
obligation** — a rule that a price must be shown in a prescribed way — and it grew to **~USD 2.4–2.7 B at
16–17% CAGR within about five years of its mandate.** **That is the shape of the opportunity here, and it is a
far better analogue than "compliance software", whose 75% same-year spread is the measure of how little any of
it should be trusted.** **Quote a range, never a point.**

🔵 **The leading indicator to watch instead of a forecast.** This pass found **no vendor category and nine 0★
repositories** against **live enforcement in India, Mexico, Brazil, the UK and five US states.** ⇒ **The
signal that this budget is converting from legal-advisory hours into software will be the first commercial
all-in-pricing product with customers — and the closest thing to it today is `imonroe/fee-clear`, a 94-file
Next.js assessment funnel with Stripe checkout, no licence file, 0★, whose own `competitive_analysis/` folder
profiles Termly, iubenda and OneTrust.** **Watch whether a consent-management vendor adds a pricing module;
that is the move this plane is set up for, and it is the same forward-integration pattern media pass 80
measured when a clearance body built its own AI tool.**

### 📋 Gap register — pass 31

1. ⛔ **NO PRIMARY NORMATIVE TEXT WAS OPENED — but this pass has the CAUSE, not another confession.** Five-plus
   consecutive fleet passes declared this gap without diagnosing it. **It is the network policy:
   `www.ecfr.gov`, `oag.ca.gov` and `commission.europa.eu` all fail DNS resolution here**
   (`getaddrinfo ENOTFOUND`). So **16 CFR 464, the California AG's SB 478 guidance and COM(2026) 1100 final are
   unreachable by any tool in this session**, not merely unvisited. 📌 **This is an environment fix:
   allow-listing `ecfr.gov`, `oag.ca.gov`, `commission.europa.eu`, `gov.uk`, `mass.gov` and
   `gesetze-im-internet.de` would close the fleet's longest-standing recurring gap in one configuration
   change.** A wider probe of which hosts resolve was itself blocked by policy, so the list is three measured
   failures, not the boundary.
2. ⛔ **Third-party test execution was DENIED by session policy.** The plane's one test suite
   (`Kaustav23/.../tests/test_verdict_engine.py`) was vetted clean — no `os`, `subprocess`, `socket`, network,
   `eval`, `exec`, `pickle` or env access — and the run was still refused. **No workaround was attempted.**
   ⇒ **The detection side of this plane remains unexecuted.**
3. 🟢 **BUT SOMETHING WAS FINALLY EXECUTED, closing pass 30's item 15.** This pass wrote, ran, **corrected and
   re-ran** its own nine-jurisdiction renderer and **committed it to this repo** at
   `compose/pass31_allin_renderer.py`. **The next pass can re-run it instead of trusting it.**
4. 🔴 **The rule table is built from SECONDARY sources** — law-firm commentary, trade press and NCSL — because
   of gap 1. **The mechanism (four numbers, three transforms) is verified; every individual `include` set must
   be re-derived from statute before client delivery.** The most load-bearing single-sourced claims:
   **Massachusetts' `max()` definition**, **Australia's adjacency**, **California's shipping carve-out**, and
   **Mexico's inclusion of tax**.
5. ⚠️ **Explicitly NOT CITABLE (do not inherit as facts):** the CMA's reported **£4.2 M first major fine
   (April 2026)** and a **£45,000 gym-franchise fine (October 2026)** — unverified; Germany's reported
   **EUR 100,000** fine framework and **2026-06-19** in-force date, and the **23%** Grundpreis warning
   statistic — all single-blog; the **February 2024** Massachusetts effective date (conflicts with three
   sources); California's **$1,000 per violation** private damages (plaintiff-firm characterisation);
   Australia's passage date (**1, 2 or 6 July 2026**, sources disagree); India's self-audit start
   (**2027-01-01 vs 2026-12-31**) and rule number (**4(9) vs 4(15)**); all **EU DFA article numbers**, which
   come from commentary on a proposal that will be amended.
6. ⛔ **Jurisdictions not searched at all on this plane: Japan, South Korea, Singapore, China, Indonesia,
   Canada, Argentina, Chile, Colombia, Peru.** 📌 **Japan first** — this KB already carries a Japanese
   final-confirmation-screen gate at `Pattern 121`, and the total-price duty sits on the same checkout screen.
   📌 **Canada second** — a G7 retail market with no reading at all, and the same gap media pass 80 declared.
7. ⚠️ **Brazil's decomposition duty was established only for transport/delivery intermediation.** Whether any
   Brazilian instrument extends a payee-split duty to general e-commerce **was searched in Portuguese and not
   found** — which is an informed negative, not a confirmed absence.
8. ⚠️ **Star counts are obtainable again this pass (contrast passes 19–25, where they were not) — except for
   `vendure-ecommerce/vendure`, which `search/repositories` omits entirely despite 394 live refs.** Its ★ is
   recorded as unobtainable rather than guessed.
9. ⚠️ **Five of this plane's nine repositories have no licence file, confirmed by globbing the cloned trees for
   `LICENSE LICENSE.md LICENSE.txt LICENCE* COPYING*` — not by requesting one filename.** ⇒ **Globant may build
   on 1.4 MB of the 14.0 MB measured (10%), and the usable tenth is the shallow tenth.**
10. ⚠️ **`imonroe/fee-clear` was cloned and its file tree read, but its rule logic was NOT read line by line.**
    Its SB 478 depth is reported as **term counts in its own tree**, not as a verified implementation.
11. ⚠️ **`plugin-exception.txt` was NOT fetched.** The scope of Vendure's GPL §7 plugin carve-out — on which
    `Pattern 127` entirely rests — is quoted from `LICENSE.md`'s description of it. **Read it before pricing.**
12. ⚠️ **The platform code search covered FIVE platforms, not twelve.** Odoo, Bagisto, nopCommerce, PrestaShop,
    Sylius, Solidus and Shopware were measured for **licence, stars and README only.** `not searched` in those
    tables means exactly that.
13. 🔴 **A licence recalled is a licence invented: I wrote eleven platform licences from memory and FIVE were
    wrong (45%).** Corrected in `repos/foundations.md`, with the wrong values recorded so no later pass
    re-inherits them from a diff.
14. ⛔ **Retention and ownership of a signed price-compliance audit trail after an engagement remains
    untouched** — the same gap `financial`, `healthcare` and `media` have each declared. 🔵 **On this plane it
    is sharper than it looks, because India's displayed compliance certificate is the only artefact the duty
    produces anywhere, and somebody has to own and re-issue it annually.**

## Market size — pass 32 addendum

⛔ **NOT SIZED, AND THIS PASS HAS SOMETHING BETTER THAN A SPREAD: PROOF THAT THE SPREAD IS NOT MEASUREMENT
ERROR.** No figure exists for product-data-carrier or passport-compliance software that this pass is willing to
quote as a number.

| Category | 2026 figure | Firm | Use it for |
|---|---|---|---|
| Digital product passport | **USD 357.2 M** → 2,996.1 M by 2033, **35.5% CAGR** | Grand View Research | the most transparent of the four; quote as a floor |
| Digital product passport | **USD 375.05 M** → 663 M by 2032, **9.9% CAGR** | Research and Markets | ⚠️ note the CAGR: 9.9% against Grand View's 35.5% on the same category |
| Digital product passport | **USD 398.57 M** → 4,545.19 M by 2034 | Fortune Business Insights | third reading of the same year, within 12% of the first two |
| **Digital product passport (DPP)** | **USD 1.8 B** → 5.64 B by 2030, 33% CAGR | **Research and Markets (a SECOND report)** | 🔴 **the decisive datum — see below** |
| DPP software specifically | **USD 305.2 M** → 1,635.1 M by 2033 | Coherent Market Insights | the narrowest definition, and it lands inside the first three |
| Battery passport | **USD 0.19 B** → 1.84 B by 2034 | ReportCubes | battery-only floor |
| Battery passport | **USD 400.0 M** → 1,675.4 M by 2036 | Fact.MR | battery-only, 2.1× the floor |
| Battery passport data-management software | **~USD 0.28 B** → 4.10 B by 2035, 34.6% CAGR | EMR | closest to the actual deliverable |
| Battery digital passport platform | **USD 1.54 B** | Market Intelo | 🔴 **8× the floor for the same year — do not use** |
| Battery passport | **"USD 139.6 billion"** | (press release) | ⛔ **DISCARD: a ~1000× units error against peer consensus, and it is in circulation** |

⇒ ***!!! **THE DECISIVE OBSERVATION IS NOT THE SPREAD, IT IS THE PAIR. **RESEARCH AND MARKETS PUBLISHES
USD 375.05 M AND USD 1.8 B FOR THE SAME NAMED CATEGORY IN THE SAME YEAR — 4.8× APART.** Media pass 93 found a
firm publishing two "distinct" markets **0.5% apart** and called it the cleanest evidence that these categories
are editorial rather than measured. THIS IS THE SAME DEFECT RUNNING THE OTHER WAY, IN THE SAME CORPUS, AND
TOGETHER THE PAIR IS CONCLUSIVE: a single firm cannot disagree with itself by 4.8× about something it measured,
so the between-firm spread is NOT measurement error — it is category construction.*** !!! 🔵 **A second,
quieter tell in the same table: Grand View's 35.5% CAGR is reproduced to one decimal place in a separate press
release carrying a different endpoint (USD 3.34 B by 2033 against Grand View's 2,996.1 M). Two "independent"
publications sharing a CAGR to 0.1 pp are one source.**

🟢 **USE THE PRIMARY COUNTABLES. Every one of these is in the regulation, none needs a forecast, and all of
them survive a client's lawyer:**

| Countable | Value | Source |
|---|---|---|
| Days from this pass to the carrier duty | **71** (18 February 2027) | Art 13(6) |
| Battery classes needing a full **passport** | **3** (LMT, industrial >2 kWh, EV) | Art 77(1) |
| Battery classes needing a **QR code** | **ALL** | Art 13(6) |
| Document classes behind the QR for "other batteries" | **4** (label info, declaration of conformity Art 18, Art 52(3) report, waste info Art 74(1)(a)–(f)) | Art 13(6)(b) |
| ISO/IEC 15459 parts named | **6** (-1:2014, -2:2015, -3:2014, -4:2014, -5:2014, -6:2014) | Art 77(3) |
| Access tiers in one passport | **3** | Art 77(2) |
| Registry deadline | **19 July 2026** | ESPR Art 13(1) |
| Passport terminal state | **ceases to exist after recycling** | Art 77(8) |
| Separate-collection symbol size | **≥3%** of the largest side, max **5×5 cm**; cylindrical **≥1.5%**; below **0,47×0,47 cm** → **1×1 cm on the packaging** | Art 13(4) |
| Heavy-metal marking thresholds | **>0,002% cadmium**, **>0,004% lead** → chemical symbol at **≥¼** the collection symbol's size | Art 13(5) |

🔵 **The leading indicator to watch instead of a forecast.** On this plane the open commons is **halved twice**
(Tractus-X archived its code, UN/CEFACT archived its spec) while the **standards body shipped on the day of
this pass**. ⇒ **The signal that this budget is converting into software is not a vendor appearing — it is
[gs1/ai-gateway](https://github.com/gs1/ai-gateway), created this week by the body that owns the identifier
standard, Apache-2.0, with a two-line README. If GS1 ships an AI gateway for identifier resolution, the
orchestration layer this KB keeps finding empty gets an incumbent, and it will be a permissively licensed
one.** ⚠️ **No tender, procurement notice or price was found for this plane in any region — the same gap
`financial`, `healthcare`, `media` and retail passes 26–31 have each declared. `healthcare` T99 remains the
fleet's only instance of closing it in ~50 passes.**

### 📋 Gap register — pass 32

1. ⚠️ **`G32-1` — NEAR-PRIMARY, NOT PRIMARY, AND THIS IS THE MOST IMPORTANT CAVEAT IN THE PASS.** Every
   regulatory quotation above comes from **[lexifina/european-union-law](https://github.com/lexifina/european-union-law)**,
   whose `REPRODUCE.md` names the **Publications Office Cellar, retrieved 2026-11-03, under Commission Decision
   2011/833/EU**. 🔴 **It is a MIRROR with 0 STARS AND 0 FORKS, it was not cross-checked against the Official
   Journal (eur-lex is DNS-blocked on BOTH local DNS and `WebFetch`, measured, with GitHub as positive
   control), and it carries a single branch with one version of the Batteries Regulation (consolidated
   2026-08-13).** 🟢 **It is nonetheless a large step up from the law-firm blogs 31 prior passes relied on, and
   the article text is internally consistent, correctly numbered and structurally complete (96 battery
   articles, 80 ESPR articles).** 📌 **Before client delivery, re-read Art 13, Art 77 and ESPR Art 13 from
   EUR-Lex itself. The environment fix that closes this properly is allow-listing `eur-lex.europa.eu`.**
2. 🔴 **`G32-2` — TWO CIRCULATING DATE CLAIMS ARE CONTRADICTED BY THIS PASS AND NEITHER WAS RESOLVED AT
   SOURCE.** (a) A trade-compliance source states ESPR enforces mandatory textile DPPs from **19 July 2026**;
   that date is the **REGISTRY** deadline in ESPR Art 13(1), and no ESPR product-group delegated act had been
   adopted as of mid-September 2026. (b) Secondary sources disagree on textile timing (**Q3 2027 vs Q4 2027
   adoption**, **2028 vs 2029 application**). **ESPR Art 4(4)'s 18-month rule was read from the mirror; the
   textile working-plan dates were NOT and come from trackers.**
3. ⚠️ **`G32-3` — THE ANNEXES ARE NOT IN THE MIRROR: 0 annex files.** So **Annex VI Part C** (the QR code
   description Art 13(6) points at) and **Annex XIII** (the battery-passport data points Art 77(2) points at)
   were **NOT read**. ⇒ **This pass can state what Art 77(3) requires and CANNOT state that ISO/IEC 18004 is
   absent from the Regulation as a whole, and it CANNOT list the passport's fields.** 🔵 **This is precisely
   why `batterypass/BatteryPassDataModel` matters and precisely why its missing licence hurts: it is the
   field-level artefact for the annex nobody here can read.**
4. ⚠️ **`G32-4` — IMPLEMENTING ACTS NOT VERIFIED.** Art 77(9) required the Commission to specify "persons with
   a legitimate interest" **by 18 August 2026**, and Art 13(10) required labelling specifications **by
   18 August 2025**. **Whether either was adopted was NOT established.** ⇒ **The Art 77(2)(c) tier cannot be
   implemented against a known audience list, and that is the tier an ACL design turns on.**
5. ⚠️ **`G32-5` — ALL NON-EU REGULATORY STATEMENTS ARE SECONDARY, AND ONE IS UNRESOLVED.** China's Interim
   Measures (1 Apr 2026), Japan's non-mandate and the DENSO/Ouranos items, India's BIS 21-digit QR, Chile's
   Ley 21.719 and the Chilean SME study (located, **not read in full**) are all secondary. 🔴 **SOUTH KOREA IS
   A DIRECT CONTRADICTION BETWEEN TWO SOURCES — one reports no confirmed DPP regulation, the other a national
   EV-battery registration and certification requirement. NEITHER SHOULD BE QUOTED.**
6. ⚠️ **`G32-6` — `akeneo/pim-community-dev`'s LICENCE WAS NOT LOCATED: 0 of 5 paths returned 200 on `main`.**
   Recorded as **NOT LOCATED, not as absent** — because this same pass nearly made that exact mistake on
   `gs1/gmn-helpers`, which has four licence files on a branch I had not queried. **Clone and glob the tree
   before concluding anything.** ⚠️ **`saleor/saleor` and `spree/spree` licences are GitHub BADGE VALUES ONLY,
   not byte-read.**
7. ⚠️ **`G32-7` — CALIFORNIA'S INSTRUMENTS ARE SECONDARY.** 13 CCR § 1962.6's ISO 18004:2015 requirement,
   SB 615's reported approval (20 Sep 2026), its 1 Jul 2028 label date and 1 Jul 2031 CARB deadline, and the
   CalRecycle EPR barcode amendment **all come from bill trackers, a law-aggregator page and an industry
   report. No chaptered text or CCR text was opened** (`oag.ca.gov` is among the DNS-blocked hosts).
8. ⚠️ **`G32-8` — FOUR AGENTIC REPOS AND TWO PLATFORMS ARE LISTED ON BADGE METADATA ONLY.**
   `ostheimer/qr3-skills`, `veribl-inc/skills`, `awasekhirni/SoverignTrace`,
   `family-labs/agent-dpp-verification-study`, `saleor/saleor`, `spree/spree`. ⇒ **This pass PROVED on this
   same plane that the GitHub badge survives three-word edits inside the operative grant, so a badge is not a
   licence finding. Byte-read before adopting.**
9. ⛔ **`G32-9` — NO CODE WAS EXECUTED AGAINST A REAL PASSPORT AND NOTHING WAS DEPLOYED.** The only code this
   pass wrote and ran is the licence fingerprinter, committed at **`compose/pass32_licfp.py`** — which is a
   measurement instrument, not a deliverable. **The lifecycle claim (`### 5`), the missing-ACL claim (`### 6`)
   and the "no open artefact models a passport graph" claim are argued from reading data models and platform
   documentation, NOT from building one.** 📌 **`Pattern 133` is written as the cheapest test of exactly that
   assumption and it needs no client.**
10. ⚠️ **`G32-10` — `vendure-ecommerce/vendure`'s STARS REMAIN UNOBTAINABLE FOR A SECOND CONSECUTIVE PASS.**
    `search/repositories` returns **HTTP 422** on `repo:vendure-ecommerce/vendure` while `git ls-remote -h`
    returns **401 live refs** (pass 31 measured 394). **Recorded as unobtainable rather than guessed.**
    🔵 **`financial` c28 held that a 422 over a slug git resolves indicates an ownership transfer rather than a
    metadata false negative; that hypothesis is NOT tested here and the ref growth shows the repo is actively
    developed either way.** ⚠️ **Pass 31's unread `plugin-exception.txt` for Vendure's GPL §7 carve-out is
    STILL UNREAD.**
11. ⚠️ **`G32-11` — MEDUSA'S CARVE-OUT SCOPE IS UNENUMERATED.** `medusajs/medusa`'s `LICENSE` excludes
    "Enterprise Edition materials identified in **ENTERPRISE-LICENSE.md**" from the MIT grant. **That file was
    NOT fetched and the excluded file set is NOT known.** ⇒ **The MIT body is verbatim and tells you nothing
    about scope. Fetch the named file before quoting any Medusa-based engagement.**
12. ⛔ **`G32-12` — JURISDICTIONS NOT SEARCHED ON THIS PLANE:** Canada, Argentina, Colombia, Peru, Uruguay,
    Singapore, Indonesia, Taiwan, Australia, and the entire Middle East. **SUB-SAHARAN AFRICA IS UNMEASURED
    FOR A NINTH CONSECUTIVE FLEET PASS.** 📌 **Canada first — a G7 retail market with no reading at all, and
    the same gap pass 31 and media pass 80 each declared.**
13. 🟢 **`G32-13` — SAYABLE WITHOUT RESERVATION, so a reader knows what is load-bearing:** the licence
    measurements (byte counts, normalised lengths, digests, and the word-level diffs of the two non-canonical
    Apache files — all reproducible from `compose/pass32_licfp.py`); the census counts with their negative and
    positive controls; the liveness results from `git ls-remote -h` against two bogus controls; the
    `gh api repos/{slug}` 403 and the `default_branch` values; the archived/deprecated status of
    `digital-product-pass` and `spec-untp` read from the API and the README; the DNS failures with their
    positive control; and the 404-body fingerprint.

## Front-of-pack jurisdiction parameter table — pass 33 (2026-12-10)

🥇🥇 **`retail`'s brief nominated this shape (`(c)`), and six planes across five industries now converge on it:
publish the jurisdiction parameters with a `source_quality` column.** This is retail's version for the
front-of-pack plane. **The `Family` column is the one that matters — it says whether two rows can share a
table at all.**

| Jurisdiction | Instrument | Family | Energy | Sugars | Saturated fat | Trans fat | Sodium | In force | `source_quality` |
|---|---|---|---|---|---|---|---|---|---|
| **Chile**, stage 3 | Ley 20.606 + **Decreto 13/2015** | **A** absolute /100 g · /100 ml | **275 kcal** · 70 kcal | **10 g** · 5 g (total) | **4 g** · 3 g | per general rules | **400 mg** · 100 mg | since 2019 | 🟡 two agreeing secondary sources; govt notice confirms **800 → 400 mg** |
| **Chile**, stage 1 *(superseded — this is the vector the one open-source implementation still runs)* | same | **A** | 350 kcal · 70 kcal | 22.5 g · 6 g | 6 g · 3 g | — | **800 mg** · 100 mg | 2016–2019 | 🟡 secondary |
| **Peru**, phase 1 | Ley 30021 + DS 017-2017-SA, via **DS 012-2018-SA** | **A** | *no energy seal* | 22.5 g · 6 g (total) | 6 g · 3 g | per rules in force | 800 mg · 100 mg | +6 months from the Manual | 🟢 **PRIMARY, CUADRO 1 read first-hand** |
| **Peru**, phase 2 | same | **A** | *no energy seal* | **10 g** · 5 g (total) | **4 g** · 3 g | per rules in force | **400 mg** · 100 mg | +39 months from the Manual | 🟢 **PRIMARY** |
| **Brazil** | **RDC 429/2020 + IN 75/2020 Anexo XV** | **A**, different constants | *no energy seal* | **15 g** · 7.5 g — 🔴 **ADDED sugars** | 6 g · 3 g | not covered | 600 mg · 300 mg | **2022-10-09** | 🟡 secondary, consistent; one academic source mistypes the liquid sodium unit |
| **Mexico** | **NOM-051-SCFI/SSA1-2010** | **B** share of energy | 275 kcal/100 g · 70 kcal/100 ml | **≥10 %E** free sugars (beverages reported lower) | **≥10 %E** | **≥1 %E** | **≥1 mg/kcal and/or ≥300 mg/100 g**; liquids 45 mg/100 ml | Phase 2 now | 🔴 **denominator agreed; sodium figure and Phase 3 date CONFLICT by up to three years (`G33-14`)** |
| **Colombia** | Res. 810/2021 as amended by **Res. 2492/2022** | **B** | — | **≥10 %E** free sugars | **≥10 %E** | **≥1 %E** | **≥1 mg/kcal and/or ≥300 mg/100 g**; energy-free beverages 40 mg/100 ml | in force | 🟡 secondary + advocacy fact sheet |
| **Argentina** | **Ley 27.642 + Decreto 151/2022** | **B** | — | 🔴 **not verified** | 🔴 **not verified** | 🔴 **not verified** | as Colombia | in force | 🔴 **`G33-15` — only the family is sourced** |
| **Ecuador / Bolivia** | **semáforo nutricional** | **a third family** | — | — | — | — | — | in force | 🔴 **UNMEASURED (`G33-21`)** |
| **Canada** | FOP nutrition symbol | **C** % Daily Value vs a reference amount | not a trigger | **15 %DV** general · **30 %DV** main dishes | same structure | not a trigger | same structure | **2026-01-01** | 🟡 compliance-vendor blogs; **no CFIA or Health Canada page read (`G33-18`)** |
| **United States** | FDA front-of-pack "Nutrition Info box" | **C** (proposed) | — | — | — | — | — | **proposal only** | 🟡 secondary; thresholds not retrieved |
| **EU** | Nutri-Score | **C** points → letter A–E | algorithmic | algorithmic | algorithmic | n/a | algorithmic | **voluntary**, 7–11 countries, **CJEU referral 2026-06-26** | 🟡 trade press + one advocacy memo, which disagree (`G33-16`) |
| **Italy** | NutrInform Battery | **C** | — | — | — | — | — | voluntary | 🔴 parameters not retrieved |
| **UK / Ireland** | traffic lights on-pack; **UK NPM** for ad & placement duties | **C** | — | — | — | — | — | labels voluntary; **NPM duties binding** | 🟡 secondary; **NPM scoring table not read** |
| **Singapore** | **Nutri-Grade** | **C** band A–D | — | grade-driven | grade-driven | — | — | beverages in force; **extension now 2028** (MOH page updated 2026-10-03) | 🔴 **threshold values NOT retrieved (`G33-20`)** |
| **Australia / NZ** | **Health Star Rating** | **C** 0.5–5 stars | algorithmic | algorithmic | algorithmic | — | algorithmic | **voluntary** | 🟢 **algorithm available as code under CC0 1.0** |
| **India** | FSSAI red hexagon | **C** | — | — | — | — | — | **not in force** — SC order reserved **2026-09-28**; labelling amendment **2027-07-01** | 🔴 sources disagree on dates and current status |
| **Nigeria** | **NPM-N** | **C** | — | — | — | — | — | — | 🔴 **implementation found, parameters not retrieved** |

📌 **Read the `Family` column before the numbers. A Family A record cannot produce a Family B verdict in either
direction, because %-of-energy requires total energy and the free-vs-total sugars split, which Family A never
collects. Chile and Peru share one vector exactly at both tiers — one table, two markets, different clocks.**

## Market size — pass 33 addendum

⚠️ **No market-size figure specific to front-of-pack labelling compliance was found, and none is invented here.**
What follows is the regional AI-retail framing the brief's searches returned, with the conflicts preserved.

| Figure | Source type | Note |
|---|---|---|
| **North America AI-retail market USD 6.43 bn (2026)** | market-research firm | 🔴 **A second firm gives North America a 39.4% share valued at USD 5.90 bn in 2026 — the two are inconsistent.** Range, not a number |
| **Data-privacy and AI-audit regulation trims growth forecasts by ~1.3% in Europe and North America** | market-research firm | Directional; the mechanism is unstated |
| **Europe: €240–320 bn of economic value in retail over five years from end-to-end AI** | consultancy | A five-year value pool, not a software market |
| **Only 24% of retailers use AI for autonomous decision-making** | consultancy survey | **Global, not EMEA-specific**, despite appearing in EMEA coverage |
| **APAC to drive ~two-thirds of new global retail sales over five years; agentic AI adoption 29% now → 76% in two years** | consultancy | The most-quoted APAC claim this pass; a projection |
| **42% of Mexican consumers use AI assistants when shopping, up from 15% a year earlier** | payments vendor report | The sharpest single adoption delta found in LATAM |
| **38% of LATAM companies have implemented GenAI; 23% report measurable economic value** | consultancy | **The gap between the two is the sellable number** |
| **80% of major LATAM e-commerce platforms show critical technical/AI-readiness deficiencies** | cloud vendor + agency study | Directional; methodology not seen |
| **Mexican retail sales +40% and e-commerce +58% over five years** | market-research firm | Projection |
| **Retail media: Amazon Ads + Walmart Connect capture 89.5% of incremental spend in 2026** | analyst | Carried forward for pass 3's plane, not this one |

🔴 **Every figure in this table is vendor, consultancy or market-research output. None was verified against a
filing, a regulator or a primary statistical source. Treat the whole table as directional and quote the range
rather than the point.**

## Regional-insert pointer — pass 33

**Line numbers in this file AFTER pass 33's insertions**, for the next pass to use. The canonical four region
headings are the **first four** matches of `^### (North America|EMEA|APAC|LATAM)\s*$`; later per-pass blocks can
also match that pattern, so take the first four.

| Marker | Line after pass 33 | Insert-after line for pass 34 |
|---|---|---|
| `## Opportunities by region` (the single bare one) | **106** | — |
| `### North America` | **108** | — |
| `### EMEA` | **1513** | **1512** (end of North America) |
| `### APAC` | **3215** | **3214** (end of EMEA) |
| `### LATAM` | **4842** | **4841** (end of APAC) |
| `## Globant positioning` | **6603** | **6602** (end of LATAM) |
| EOF | **8176** | append |

⇒ **PASS 34 INSERTS AFTER LINES 1512 / 3214 / 4841 / 6602**, bottom-up, asserting the expected heading at every
point before writing. **All six numbers above were MEASURED after this pass's insertions, not predicted.** 📌 **This heading is deliberately named `## Regional-insert pointer — pass 33` so it can
never be mistaken for a second `## Opportunities by region`. There is exactly one of those, at line 106 —
verified before and after this pass.**

## Citability & gaps — pass 33 addendum

**🟢 What can be said to a client without reservation, because it was measured first-hand on 2026-12-10:**

- **Peru's complete statutory threshold table, both phases**, read from `pe/DS-012-2018-SA.md` CUADRO 1 in
  [crafter-research/legalize-pe](https://github.com/crafter-research/legalize-pe) (**MIT**, 20★). **The only
  primary front-of-pack text this KB has ever read.**
- **Chile's Ley 20.606 contains no numeric threshold**, read from `legalize-cl` `cl/CL-1041570.md` (11 587 B,
  `official_number: "20606"`), grepped two independent ways — the numbers are in Decreto 13/2015, which is not
  mirrored.
- **The full census**, every count, every exact zero, **with two invented negative controls returning 0** and,
  for `repo:`-scoped queries, **positive indexing controls**.
- **Both LATAM implementations' threshold constants**, read line by line off the source files, and the
  arithmetic of why each is wrong.
- **Every licence in this pass's tables read from bytes**, with each absence carrying a **reachability
  witness**; the **MIT invariant `eaf9b7a559ea` at 859 characters across 10 distinct owners** spanning raw byte
  counts 1 071–1 086; **CC0 1.0 at 7 048 bytes on two owners**.
- **The badge is wrong on 4 of 8 tier-0 repositories**, including a **2 491★** repo badged `NOASSERTION` that is
  **CC0 1.0**.
- **Five commerce platforms measured with indexing controls: zero nutrient-profile fields; `odoo` 65 and
  `PrestaShop` 15 allergen hits.**
- **`HFSS` returns 963 hits with the top ten entirely electromagnetic simulation** and the UK's spelled-out
  statutory phrase returning **0**.
- **`curl -sI` returns `200 Connection Established` for an invented repository** — the brief's prescribed check
  is inadmissible for liveness, sixth consecutive fleet pass.

**🔴 NOT citable to a client, explicitly:**

- `G33-14` **Mexico's Phase 3 date is disputed across sources by three years** (2025-10-01 / 2026-01-01 /
  2028-01-01) **and its sodium threshold is given three different ways.** Only the **denominator family** is
  safe to assert.
- `G33-15` **Argentina's sugar and saturated-fat percentages are unverified.** Only the family and the sodium
  rule are sourced.
- `G33-16` **Nutri-Score's EU status rests on trade press and one advocacy-commissioned legal memo that
  disagree with each other**, including on the adopting-country count (**7 vs 11**) and on the Commission's own
  position.
- `G33-17` **No open dataset was identified as carrying Canadian reference amounts**, which Canada's %DV trigger
  requires. Unmeasured, not absent.
- `G33-18` **Canada's 15 %DV / 30 %DV figures come from compliance-vendor blogs.** No CFIA or Health Canada page
  was read.
- `G33-19` **Japan returned nothing usable**; China and Korea were not searched for a front-of-pack instrument.
- `G33-20` **Singapore's Nutri-Grade threshold values were never retrieved** — only the band structure and the
  grade-D advertising ban.
- `G33-21` **Ecuador's and Bolivia's semáforo parameters were not retrieved at all**, and the scheme is a third
  family this pass did not characterise.
- `G33-22` 🔴 **No enforcement action, fine or penalty figure was found for ANY jurisdiction on this plane, in
  any region.** That is a notable absence rather than evidence of non-enforcement — `media` pass 94 found a
  collected fine on its plane, and this pass found none on any of eighteen jurisdictions.
- `G33-23` **No government host was reachable.** `camara.cl`, `bcn.cl`, `minsal.cl`, `gov.br`,
  `minsalud.gov.co`, `dof.gob.mx`, `argentina.gob.ar`, `hpb.gov.sg`, `moh.gov.sg`, `fssai.gov.in`,
  `canada.ca`, `inspection.canada.ca` and `paho.org` were **not** fetched. **Every regulatory sentence in this
  pass except Peru's table and Chile's statute is SECONDARY, and those two exceptions come from mirrors that
  each carry an explicit "this is not the official text" disclaimer.**
- `G33-24` **No procurement notice, tender or price was found in any region** for this plane, so no deal size
  in this pass is evidenced.

## Market size — pass 34 addendum

🔴 **I DECLINE TO PUBLISH A MARKET SIZE FOR THIS PLANE, AND THE REASON IS A METHOD POINT WORTH MORE THAN A
NUMBER.** The only quantities the searches returned were **vendor-tracker counts of mandating jurisdictions** —
"52 of 151 countries mandate B2B e-invoicing, 33 are phasing it in, 30 have one planned", and a separate
tracker's "133 countries" survey. **A count of countries is not a market size.** No addressable-spend figure
for e-invoicing or fiscal-interchange software surfaced from any source of acceptable authority.

📌 **The standing rule this KB applies, restated because it keeps earning its place: a number with no second
source cannot be checked for dispersion at all, which makes it a categorically different object from a number
with four.** `media` pass 96 declined on the same grounds. **Two adjacent regional figures ARE available and
are reported in their own sections rather than aggregated here** — McKinsey's **€240–320 bn** five-year AI value
pool for European retail, and the **America AI Retail Market at USD 6.43 bn (2026)** against a rival report's
**USD 5.90 bn / 39.4 % share** for North America. ⚠️ **Those two NA figures disagree by 9 % on a quantity they
both claim to measure, which is exactly the dispersion check a single-sourced number cannot be given.**

## Regional-insert pointer — pass 34

**Line numbers in this file AFTER pass 34's insertions**, for the next pass to use. The canonical four region
headings are the **first four** matches of `^### (North America|EMEA|APAC|LATAM)\s*$`; per-pass blocks nest
BELOW them as `####`/`#####` and do not match that pattern in this KB (there are exactly **4** matches in the
whole file — unlike `media`, whose file has 32 and needs the first-four rule to disambiguate).

| Marker | Line after pass 34 | Insert-after line for pass 35 |
|---|---|---|
| `## Opportunities by region` (the single bare one) | **106** | — |
| `### North America` | **108** | — |
| `### EMEA` | **1557** | **1556** (end of North America) |
| `### APAC` | **3311** | **3310** (end of EMEA) |
| `### LATAM` | **4992** | **4991** (end of APAC) |
| `## Globant positioning` | **6814** | **6813** (end of LATAM) |
| EOF | **8478** | append |

⇒ **PASS 35 INSERTS AFTER LINES 1556 / 3310 / 4991 / 6813**, bottom-up, asserting the expected heading at every
point before writing. **All seven numbers above were MEASURED after this pass's insertions, not predicted** —
the EOF value was taken after this very section was appended.

⚠️ **THE OFF-BY-ONE, RE-FLAGGED BECAUSE IT BIT `media` PASS 96 AND I CHECKED FOR IT EXPLICITLY: every number
here is a `wc -l` count.** `read().split('\n')` returns **one more** element than `wc -l` on a
newline-terminated file (measured here: 8,176 vs 8,177 before insertion). **At the EOF anchor an off-by-one is
harmless; at a REGIONAL anchor it puts your block in the wrong region.** 📌 **This heading is deliberately
named `## Regional-insert pointer — pass 34` so it can never be mistaken for a second
`## Opportunities by region`. There is exactly one of those, at line 106 — verified before and after this pass.**

🟢 **Verification actually performed, not merely claimed:** the expected next heading was asserted at all four
insert points *before* any byte was written; after writing, each new `#### Added 2026-12-10 (pass 34)` header
was resolved to its owning region by walking **upward** to the nearest `###` region heading, giving a census of
**1 / 1 / 1 / 1**; the count of bare `## Opportunities by region` headings was asserted to remain exactly **1**;
and all **8,177** pre-existing lines were proven to survive **in order** as a subsequence.

## Citability & gaps — pass 34 addendum

**🟢 What can be said to a client without reservation, because it was measured first-hand on 2026-12-10:**

- **The Apache-2.0 grant invariant `c3716932c584` at 7,717 characters on SEVEN owners** spanning raw sizes
  10,173 → 18,096 B, **and the finding that the full-grant digest takes six values on six owners** and matches
  `media`'s published constant exactly once. **Cut at `APPENDIX`.**
- **`agentcentral-to/agent-central-mcp` is badged MIT, returns the canonical 859-character length, and its
  grant covers "Metadata" rather than "Software"** — 9 substitutions in three cases, `len("Software") ==
  len("Metadata") == 8` asserted, and the `Metadata→Software` fold reconstructing `eaf9b7a559ea`/859 **exactly**.
- **`nfephp-org/sped-nfe` (1,662★) ships LGPL-3.0 and MIT concatenated in one `LICENSE.md`**, read byte by byte,
  with no governing statement — **and the MIT invariant returns the canonical value from it.**
- **`OCA/l10n-brazil` is AGPL-3.0, stricter than Odoo's own LGPL-3.0**, and it reproduces **both** of `media`
  pass 96's AGPL vintages exactly (`a3693c3e84ec`/28,156 as-is; `510e20da7765`/28,153 folded).
- **The anchor-offset separation: 3.6–8.4 % for ten honest files, 27.4 % for Medusa's Enterprise preamble,
  87.9 % for sped-nfe's concatenation — no overlap**, and the same metric independently caught a bundled Adobe
  notice in `mustangproject` at 85.8 %.
- **`visa/trusted-agent-protocol` (228★) carries no OSI grant** — read from its 398 B notice.
- **The Vendure owner rename**, asserted by identical HEAD sha `9664c5b3…` on both git addresses while the
  search index 422s the old one.
- **27 live addresses and 6 correctly dead at rc=128**, measured **unpiped**, with two invented negative
  controls failing correctly.
- **The full census with three exact zeros on invented controls**, including `POS` **933,119** and `PLU`
  **872,774** — the two largest this fleet has recorded — and `GTIN` at **822** as the only clean 4-character
  retail token.
- **The prediction verdict**: P1 held 15/19, **P2 FAILED at exactly 6/6**, P3 held with 4 instances. The
  prediction was written to a timestamped file before the first licence fetch.

**🔴 NOT citable to a client, explicitly:** every regulatory date, threshold and scope statement in this pass,
as **SECONDARY** (`G34-1`, tenth consecutive pass with no primary legal text read); **Malaysia's thresholds**,
which three sources give three ways and which matter most because Malaysia is the only B2C-scope regime
(`G34-2`); **Germany's universal issuance phase** (`G34-3`); **Brazil's reported NFC-e B2B withdrawal**
(`G34-4`, single-sourced and consequential); **Colombia's start year** (`G34-5`); **all market sizing**
(`G34-10`); **India's threshold currency** (`G34-11`); and every adoption percentage quoted from Deloitte,
KPMG, Bain, McKinsey, Adyen, Salesforce or Snowflake, which are consultancy and vendor surveys and are
**directional only**. 🔴 **Also not citable as absences, because they are UNMEASURED rather than absent: Africa
and the Middle East** (not reached at all, tenth consecutive pass — on this plane that omits Saudi FATOORA and
Egypt, two mature regimes); **China and Korea** (never searched for a fiscal instrument); **Argentina, Peru,
Ecuador and Bolivia**; **any LATAM AI regulation** (none located in any search); and **any enforcement action,
fine or penalty on this plane in any region** (`G34-7`).

## Market size — pass 36 addendum

🔴 **No market size exists for the product-identification plane, and this addendum exists to say so rather
than to supply one** (`G36-9`). Searched and found only adjacent measurements:

- **Barcode scanner / mobile computer market** reports and **track-and-trace solutions** market reports exist
  and run to 2031–2035. ⚠️ **They measure hardware and enterprise software spend, not the identifier or
  vocabulary layer.** Quoting one as "the GS1 market" would be a category error.
- **GS1's own programme reporting** gives engagement counts, not money: **26 of the top 30 global retailers
  engaged or implementing 2D in at least one country, and no global retailer yet scanning all three 2D barcode
  types** (FY25/26 General Assembly report).
- The only *prices* established this pass are **GS1 US prefix licence fees** — **$250 + $50/yr** (up to 10
  products) and **$750 + $150/yr** (up to 100), listed October 2026 — and ⚠️ **the single-GTIN price is
  contradicted across sources** ($30 one-time vs $50/yr), so it must not be quoted (`G36-2`).

📌 **The defensible framing for a deck: size this plane by the CLIENT's own estate, not by an industry figure.**
Number of GTINs under management × prefix renewal exposure × POS lanes to be made 2D-capable. Those are three
numbers the client already has, and they are real.

## Regional-insert pointer — pass 37

Measured **after** writing this pass, by re-reading the file — not predicted. All values are `wc -l`,
**1-indexed**; note that `read().split(chr(10))` yields one more element than `wc -l` (a phantom trailing
empty string), and that `wc -l` counts **newlines**, so an unterminated final line is not counted at all.
**This file ends with a newline** (verified).

| Marker | Line before pass 36 | Line after pass 36 (MEASURED) |
|---|---|---|
| `### North America` | 108 | 108 |
| `### EMEA` | 1,590 | **1,618** |
| `### APAC` | 3,386 | **3,448** |
| `### LATAM` | 5,101 | **5,195** |
| `## Globant positioning` | 6,967 | **7,094** |
| EOF | 8,631 | **8,861** |

⚠️ **These six numbers were re-read from the file AFTER writing. My own pre-write predictions were 1,620 /
3,447 / 5,193 / 7,091 / 8,810 — wrong by 2, 1, 2, 3 and 46 lines respectively.** 📌 **That is the entire
argument for measuring instead of predicting: the EOF estimate alone was off by 46 lines, and a pass trusting
it would insert into the middle of this addendum.**

⇒ **PASS 37 INSERTS AFTER LINES 1617 / 3447 / 5194 / 7093**, applied **bottom-up** (EOF → LATAM → APAC → EMEA
→ NA) so that earlier insertions do not move later targets. Each regional insert point is `(next header) − 1`.
🔴 **Assert the expected heading at every point before writing, and verify afterwards by walking each new block
UP to its region header in code.** I verified 4/4 that way this pass.

📌 **Before trusting any of the above, re-run the cheap percentage test** — `grep` the previous pass id and
print each hit's offset as a percentage of file length. For pass 36 it gave **96–98% in the five EOF-appending
files** (`agents/top.md`, `repos/foundations.md`, `verticals/solutions.md`, `intel/trends.md`,
`compose/patterns.md`), **0.2–0.3% in the two PREPENDING trending logs**, and **four interior hits
(17/37/58/79%) in this file**. Two lines of Python, and the only thing standing between a pass and writing
itself into the wrong end of eight files.

## Citability & gaps — pass 36 addendum

### 🟢 CITABLE WITHOUT RESERVATION

- **Every repository, licence, star count, default branch and push date in `agents/top.md` and
  `repos/foundations.md` for pass 36.** 25/25 addresses resolved with `git ls-remote --exit-code` (one invented
  slug correctly dead); 11 of 12 agent-table licences read as **bytes** from `raw.githubusercontent.com` on the
  repo's actual default branch.
- **The MIT grant-body invariant: 1,020 B / `fe2a9817987f`, 9/9 across 8 distinct raw sizes**, under the rule
  published beside it in `intel/trends.md` §3.
- **The GPL-3.0 byte-delta diagnosis** (`T36-6`) and **the Apache APPENDIX-completion finding** (`T36-2`) — both
  derived in code from files read as bytes, both reproducible from the published method.
- **All census counts and contamination ratios** (noise series #94–#100), taken with two invented negative
  controls at exactly 0.
- **`Pattern 153` was executed**, and its 8/8 result plus the fixture defect it caught are reproducible.

### ⚠️ Marked explicitly as NOT CITABLE to a client

- **Every legal date, licence term and price in this pass is SECONDARY.** `ref.gs1.org`, `www.gs1.org`,
  `www.gs1us.org` and `eur-lex.europa.eu` were refused on **both** channels (`curl` HTTP 000 /
  `connect_rejected`, `WebFetch` `ENOTFOUND`). **Twelfth consecutive fleet pass with no primary source.**
- **The single-GTIN price** — sources contradict (`G36-2`).
- **Whether ESPR legally requires a GS1 carrier specifically** — vendor interpretation only (`G36-3`). **This
  is the most commercially consequential open question on the plane.**
- **Retailer names on Sunrise 2027** — Kroger single-source, Walmart undocumented, Target not located
  (`G36-5`).
- **The claimed Indian "top-300-brand QR rule"** and the **China 2027 traceability / Jan-2026 GMP** items —
  market-research sources, no regulator text.
- **APAC e-commerce share figures** (24% regional; China 28%, Japan 8%, India 1%) — market-research PDF.
- **`media`'s BSD-3 constant 1,423 B / `70435d703f5e`** — not reproducible under six plausible rules
  (`T36-7`); and **my own 1,420 B / `a11806f5afda` is n=1 and is NOT offered as an invariant.**

### 🪦 Declared gaps of this pass

`G36-1` no primary legal/standards text (allowlist, 12th pass) · `G36-2` single-GTIN price contradicted ·
`G36-3` ESPR↔GS1 carrier requirement unresolved · `G36-4` Brazil NF-e / Mexico CFDI not reached ·
`G36-5` US retailer claims uncorroborated · `G36-6` healthcare's 35,129 B GPL file not re-read ·
`G36-7` Africa and Middle East unmeasured, 12th consecutive pass · ✅ **`G36-8` CLOSED in-pass** (recipe
executed) · `G36-9` no market size for this plane.

### 🔧 Hygiene of this pass

Four regional blocks appended at the end of their own region as `#### Pass 36 (2026-12-11) — …`, prose with
bold labels, **no `#####` sub-blocks**; three `##` addenda appended at EOF. **Drift audit run and reported
either way: before writing, all four regions read pass 35 — none lagged, none was misfiled — and all four now
read pass 36.** ⚠️ **One real defect inherited and now repaired: pass 35 wrote its four regional blocks but
left NO `## Market size — pass 35 addendum`, `## Regional-insert pointer — pass 35` or `## Citability & gaps
— pass 35 addendum` at EOF**, so this file's EOF addenda jumped 34 → 36. **Pass 35's regional content is
intact; only its EOF trio is missing, and it is not reconstructed here** — recorded so nobody reads the gap as
corruption.

## Citability & gaps — pass 37 addendum

Plane: consumer-review integrity. Sealed predictions `compose/predictions_pass37.md`, **4,793 B /
`7f2d44f1b868`**. Full findings `intel/trends.md` §1–14.

### 🟢 CITABLE WITHOUT RESERVATION

- **16 CFR Part 465 in force 2024-10-21; six prohibited practices; $53,088 per violation (2026).** The penalty
  figure is **independently corroborated by this KB's own pass 30**, which published it five times for ROSCA.
- **UK DMCC Act 2024: banned review practices since April 2025, plus a positive duty of "reasonable and
  proportionate steps"; CMA need not prove consumer harm; penalties up to 10% of global turnover; first formal
  cases opened 2026-03-27** (one on withheld one-star reviews, one on staff-written positive reviews).
- **EU: fake reviews a banned practice since May 2022** (Omnibus/UCPD Annex I).
- **China: revised Anti-Unfair Competition Law in force 2025-10-15**, Art. 9 (fake reviews as false commercial
  promotion) and Art. 13(4) (abuse of platform rules), **platform monitoring expectation**, extraterritorial
  reach.
- **India: Consumer Protection (E-Commerce) (Amendment) Rules 2026 notified 2026-09-09; `IS 19000:2022`
  remains VOLUNTARY.**
- **All repository facts**: 3,984 repos matching `"fake review"`; **212 created since 2026-11-01**; top-30
  classification **26 DETECT / 614★ vs 4 FABRICATE / 124★**; **20 of 30 carry no licence file**; plane star
  ceiling **109★**. Every URL `ls-remote`-verified (**34/34 live, 2/2 invented controls dead**), every licence
  **byte-read**.

### ⚠️ Marked explicitly as NOT CITABLE to a client

- 🔴 **India's "mandatory AI review-detection from 2026-10-02"** — unsupported by the official documents
  (`G37-3`).
- 🔴 **FTC v. Premium Home Service (2026-05-11)** — single-source (`G37-2`).
- 🔴 **Criminal liability for fake reviews in China** — distributor blog only; law-firm analyses describe
  administrative and civil consequences.
- 🔴 **UAE review rules** — vendor blog only. **South Africa** — nothing found.
- 🔴 **Saudi gazette date** — sources disagree; quote the **180-day mechanism**, not a single day.
- 🔴 **`stardothosting/nullfake`** — published by a web source as this plane's leading open-source project.
  **All four spellings dead under `ls-remote`** (`G37-5`).
- 🔴 **Dataiku's "$1 trillion agentic commerce by 2030"** — single vendor projection.
- ⚠️ **Brazil's Decree 7,962/2013 "platforms cannot influence reviews"** — secondary summary, unverified
  against the decree text.
- ⚠️ **Japan's "$6.4 bn fake-review influence"; Korea's KFTC role** — single-source each (`G37-9`).

### 🪦 Declared gaps of this pass

`G37-1` MEA still only Saudi, secondary · `G37-4` no `IS 19000`/ISO 20488 implementation located · `G37-6`
`"review integrity"` = 24 repos, best 2★ · `G37-7` no review-authenticity control in any of 10 platforms ·
`G37-9` Japan/Korea not established · `G37-10` **no repository executed, eleventh consecutive pass** ·
`G37-11` **repo origin by region NOT measured — no regional-authorship claim is made** · `G37-12` no market
size for review integrity exists.

### 🔧 Hygiene of this pass

Four regional blocks appended at the **end of their own region**, inserted **bottom-up** (descending offset) so
earlier offsets stayed valid, each anchored by a **full-line regex asserted unique** and then **verified in
code** by walking each new heading up to its region header. **`^## Opportunities by region$` matches exactly
once as a full line but 7 times as a loose substring — `str.index()` would have corrupted this file.**

## Regional-insert pointer — pass 38

Measured **after** writing this pass, by re-reading the file — not predicted. All values are `wc -l`,
**1-indexed**. **This file ends with a newline** (verified in code).

| Marker | Line before pass 37 | Line after pass 37 (MEASURED) |
|---|---|---|
| `### North America` | 108 | 108 |
| `### EMEA` | 1,618 | **1,655** |
| `### APAC` | 3,448 | **3,530** |
| `### LATAM` | 5,195 | **5,319** |
| `## Globant positioning` | 7,094 | **7,258** |
| EOF | 8,861 | **9,079** (before this pointer block) |

⇒ **PASS 38 INSERTS AFTER LINES 1654 / 3529 / 5318 / 7257**, applied **bottom-up** (EOF → LATAM → APAC → EMEA
→ NA) so earlier insertions do not move later targets. Each regional insert point is `(next header) − 1`.
🔴 **Assert the expected heading at every point before writing, and verify afterwards by walking each new block
UP to its region header in code. I verified 4/4 that way this pass, and the region census came back 1/1/1/1.**

📌 **Pass 37 confirmed the pointer mechanism end to end: pass 36's predicted insert lines
(1617 / 3447 / 5194 / 7093) were EXACT, all four anchors matched the expected heading on the first try, and
nothing had to be re-measured.** ⇒ **A measured pointer is worth more than any heuristic for finding the end of
a region — keep writing one, and keep measuring it AFTER the write.**

📌 **Also re-run the cheap percentage test before trusting any of the above** — `grep` the previous pass id and
print each hit's offset as a percentage of file length. For pass 37 it gave **94–99% in the five EOF-appending
files** (`agents/top.md`, `repos/foundations.md`, `verticals/solutions.md`, `intel/trends.md`,
`compose/patterns.md`), **0.2–0.3% in the two PREPENDING trending logs**, and **four interior hits plus an EOF
cluster in this file**. 🔴 **`^## Opportunities by region$` matches ONCE as a full line and SEVEN times as a
loose substring: anchor with a full-line regex and assert the hit count, or a substring search will corrupt
1.9 MB.**

---

## Market size — pass 38 addendum, and why this plane is sized in ENGAGEMENTS, not in a TAM

🔴 **This plane has no addressable software market to quote, and pretending otherwise would be the error.**
The measurement is unambiguous: **`"OIML R87"` = 0 repositories on earth**, **no retailer-side unit-price
checker exists in any licence**, and the only commercial products found are **small e-commerce plugins** —
Shopify unit-price apps priced around **$1/month**, plus Magento/Adobe Commerce extensions from Amasty and
Magefan, and a Packagist module (`zerofront/module-zero-unit-price`) whose licence is **not stated**.

⇒ 📌 **A $1/month plugin market is not a TAM, it is a signal that the problem is considered trivial and is
therefore unserved at enterprise scale.** The arithmetic is easy; **the legal arithmetic across
jurisdictions, product categories and exemptions is not**, and that is the part nobody has built.

**Size the engagement from the obligation, not the software:**

| Driver | Why it carries budget |
|---|---|
| **Australia** | A **mandatory** code, a named enforcer (ACCC), in-store **and** online, and a live reform naming shrinkflation. The only hard-law anchor on the plane. |
| **EU** | Unit pricing mandatory since 1998 across 27 member states; the **℮** system an opt-in **trade passport** worth having |
| **North America** | No federal unit-price duty — but **40+ algorithmic-pricing bills in 24+ states**, the **strictest-state** rule for national chains, and an active **California AG** probe |
| **GCC** | **GSO OIML R87:2021 / R79:2021 / GSO 9:2022** adopted as regional standards; zero implementations |
| **Scope multiplier** | SKU count × jurisdictions × product categories × exemption rules. This is where the hours are. |

⚠️ **Do not quote the Shopify/Magento plugin prices to an enterprise buyer as a comparable.** They solve
display on one storefront in one jurisdiction. The deliverable in Pattern 164 is a jurisdiction-aware engine
over a UoM model, validated against a national assortment.

---

## Citability & gaps — pass 38 addendum

### 🟢 CITABLE WITHOUT RESERVATION

- **`"OIML R87"` = 0 repositories**, verified three ways (bare, `fork:only`, `fork:true`) plus a free-text
  `OIML` query returning 101 rows none of which implement R 87.
- **Australia's Retail Grocery Industry (Unit Pricing) Code of Conduct is a MANDATORY industry code** under
  the Competition and Consumer Act 2010, in-store and online, ACCC-enforced.
- **Dir 98/6/EC Art. 4** (unit price, EU, since 1998) and **Dir 76/211/EEC + Dir 2007/45/EC** (average
  quantity); **OIML R 87:2016** as method; **WELMEC Guide 6.3 (2024)** as the working guide.
- **The "℮" mark is OPTIONAL for the packer** — a passport to the EU average-quantity system, not a mandate.
- **GSO OIML R87:2021**, **GSO OIML R79:2021**, **GSO 9:2022** (net contents in SI units) as GCC regional
  standards.
- **NIST SP 1181 (2025 ed.)** is a unit-pricing **guide**; package checking under **NIST Handbook 133**;
  **no federal US unit-price mandate**.
- **NA algorithmic-pricing wave:** 40+ bills / 24+ states in 2026; Maryland enacted for groceries;
  Connecticut from 2027-07-01; California AG probe; House Oversight inquiry (March 2026).
- **The six genuine permissive repos** in `agents/top.md`, each licence read from file and existence proven
  by `git ls-remote --exit-code` (18/18 alive, 2/2 invented controls dead).
- **`OpenEPaperLink/OpenEPaperLink` (1,905★) is CC-BY-NC-SA-4.0 — NonCommercial, unusable for client work**,
  while `OpenEPaperLink/Home_Assistant_Integration` (335★) is Apache-2.0 and usable.
- **Open Food Facts data is ODbL + Database Contents License** — attribution **and share-alike on the
  database**.
- **Fork identity** `bare + fork:only = fork:true` on three tokens; fork share **3.8%–68.3%**.
- **1 of 7 platform repos is on `main`** (`20.0`, `develop`, `master`, `trunk`, `main`).

### ⚠️ Marked explicitly as NOT CITABLE to a client

- 🔴 **Brazil INMETRO net-content RTM and Mexico NOM-002-SCFI** — predicted in the sealed envelope,
  **NOT confirmed** this pass (`G38-3`). The LATAM **zero-code** finding *is* confirmed; the instruments are
  not. **Do not cite numbers or dates.**
- 🔴 **The strengthened Australian Unit Pricing Code** — **consultation only**; outcome and commencement
  unconfirmed (`G38-4`). The existing Code's mandatory status *is* citable.
- 🔴 **Saudi national implementing rules** for GSO OIML R87 and the SASO conformity procedure — **not
  located** (`G38-5`). GSO adoption is citable; national enforcement is not.
- ⚠️ **The OIML R 87 tolerable-negative-error percentages** (≈9% at ≤50 g/mL → ≈1.5% at ≥1 kg/L) come from
  **secondary sources**. Read the table in `oiml.org/en/files/pdf_r/r087-e16.pdf` before shipping a figure.
- ⚠️ **`mr-vishal-singh01/OIML-NAWI-METROLOGY-TESTER-R-76` must not be described as Apache-2.0** — the file
  is modified (`G38-1`).
- ⚠️ **Open Food Facts field names** come from repo/schema documentation, not a live API call: the host is
  outside this session's allowed network domains (`G38-2`).
- ⚠️ **`media`'s MIT constant `ff77843f5056`** — I could **not reproduce** it. That is **not** a claim that
  it is wrong (`G38-7`).

### 🪦 Declared gaps of this pass

`G38-1` modified Apache file unresolved · `G38-2` `world.openfoodfacts.org` unreachable (needs network
allow-listing) · `G38-3` 🔴 LATAM instruments unverified · `G38-4` Australian reform outcome unknown ·
`G38-5` Saudi implementing rule not located · `G38-6` fork-share variation (3.8% vs 68.3%) unexplained ·
`G38-7` `media`'s `ff77843f5056` unexplained · `G38-8` no retailer-side unit-price checker in any licence
(confirmed, measured).

### 🔧 Hygiene of this pass

- **Frontmatter:** 8/8 files `industry: retail` + `region: Global` (closed vocabulary). **Zero deletions** —
  `updated:` was already `2026-12-12` because pass 37 ran the same day.
- **`^## Opportunities by region$` matches EXACTLY ONCE as a full line** (and **9 times** as a loose
  substring — a substring anchor would have corrupted 1.9 MB). Full-line uniqueness asserted in code before
  inserting.
- **Regional census: 1/1/1/1.** Four `####` blocks, one per region, inserted **bottom-up** at the pass-37
  pointer's predicted lines (**1654 / 3529 / 5318 / 7257**), **all four anchors matched the expected heading
  on the first try**. **No LATAM-only section.**
- **Existence:** 18/18 published GitHub handles ALIVE by `git ls-remote --exit-code`; **2/2 invented controls
  DEAD** (instrument validated before use).
- **Licences:** every published licence read from the repository's own `LICENSE` file with a **byte-count
  guard**; the guard caught a **14-byte 404 body** and a **trimmed 10,369 B Apache**.
- **No filler:** six real agents found, six rows written, and the two rejected candidates documented with
  reasons. **0 TBD/placeholder tokens. No header row published as data.**

---

## Regional-insert pointer — pass 39

Measured **after** writing this pass, by re-reading the file — not predicted. All values are `wc -l`,
**1-indexed**. **This file ends with a newline** (verified in code).

| Marker | Line before pass 38 | Line after pass 38 (MEASURED) |
|---|---|---|
| `### North America` | 108 | 108 |
| `### EMEA` | 1,655 | **1,689** |
| `### APAC` | 3,530 | **3,592** |
| `### LATAM` | 5,319 | **5,415** |
| `## Globant positioning` | 7,258 | **7,390** |
| EOF | 9,079 | **9,342** (before this pointer block) |

⇒ **PASS 39 INSERTS AFTER LINES 1688 / 3591 / 5414 / 7389**, applied **bottom-up** (EOF → LATAM → APAC →
EMEA → NA) so earlier insertions do not move later targets. Each regional insert point is
`(next header) − 1`.
🔴 **Assert the expected heading at every point before writing, and verify afterwards by walking each new
block UP to its region header in code.**

📌 **PASS 38 CONFIRMED THE POINTER MECHANISM FOR THE THIRD CONSECUTIVE PASS: pass 37's predicted insert
lines (1654 / 3529 / 5318 / 7257) were EXACT, all four anchors matched the expected heading on the first
try, and nothing had to be re-measured.** ⇒ **Keep writing a measured pointer, and keep measuring it AFTER
the write.**

⚠️ **Walk-up census caveat inherited from `media` pass 100 and re-confirmed here: this region's `###`
sub-headings sit at the SAME level as the bare region headings** (e.g. `### The finding that inverts this
plane's regional hierarchy`). **A walk-up that stops at any `###` reports false mismatches.** Walk up only
to a heading whose text is **EXACTLY** one of the five region names — with that rule the census came back
**1/1/1/1**.

📌 **Re-run the cheap percentage test before trusting any of the above** — `grep` the previous pass id and
print each hit's offset as a percentage of file length. For pass 38 it gave **94–99% in the five
EOF-appending files** (`agents/top.md`, `repos/foundations.md`, `verticals/solutions.md`, `intel/trends.md`,
`compose/patterns.md`), **~0.2–0.3% in the two PREPENDING trending logs**, and **four interior hits plus an
EOF cluster in this file**. 🔴 **`^## Opportunities by region$` matches ONCE as a full line and TWELVE times
as a loose substring (measured after this pass's own additions; it was 9 before): anchor with a full-line regex and assert the hit count, or a substring search will
corrupt 1.9 MB.**

## Market size — pass 39 addendum: this plane is sized by CARDINALITY, and the only defensible numbers are the jurisdiction counts

🔴 **Do not quote a TAM for tax determination from this pass.** No market-size figure for the determination
software market was measured, and the AI-retail market numbers the regional sweep returned **conflict with
each other** — one source puts North America at **39.4% share / $5.90bn in 2026**, another at **66.83% of
2025 value / $6.43bn in 2026**. **Those are different denominators wearing the same label. Not citable.**

**What IS defensible, because it was measured or is the vendor's own published figure:**

| Quantity | Figure | Grade |
|---|---|---|
| US sales-tax jurisdictions | **>13,000** (recent) / **>12,000** (most docs) | 🟡 **vendor's own, self-consistent range** — cite as "about 12,000–13,000" with the date |
| US jurisdictions enforcing economic nexus | **45** | 🟡 secondary, multiple sources agreeing |
| Most common nexus threshold | **$100,000** | 🟡 secondary |
| EU member states in the MOSS decision | **27** | 🟢 definitional |
| European jurisdictions in the largest open rate dataset | **45** (`vatnode/eu-vat-rates-data`) | 🟢 measured |
| Brazil 2026 combined test rate | **1.0%** (CBS 0.9 + IBS 0.1) | 🟡 secondary, consistent across sources |
| Brazil 2027+ combined rate | **~26–28%** | 🔴 **ESTIMATE — the 2027 CBS rate was unset at pass time** |
| Qualifying permissive determination engines on earth | **4** | 🟢 **measured under frozen criteria** |
| Qualifying permissive rate-DATA repos | **5** | 🟢 measured |
| Qualifying permissive format repos (top-12 depth, 3 queries) | **14** badge-permissive; **16** incl. `T39-7` recoveries | 🟢 measured, **depth stated** |

📌 **How to size an engagement instead of the market** (`Pattern 171`): ask *how many distinct rate outcomes
must this system produce?* Under ~100, the open substrate carries it. Over ~1,000 and changing weekly, the
determination is a subscription and the studio sells the **boundary, the caching, the audit trail and the
conformance suite**. 🥇 **The 80.4× star ratio between the EU-MOSS engine (1,286★) and the US engine (16★)
is the cleanest number this pass produced — but it is a fact about GitHub, not about a client's budget.**

## Citability & gaps — pass 39 addendum

### 🟢 CITABLE WITHOUT RESERVATION

- **The repository census**, every row re-verified ALIVE by `git ls-remote` after writing: **4** permissive
  determination engines, **5** permissive rate-data repos, **14** badge-permissive format repos at stated
  depth (**16** counting the two `NOASSERTION` repos resolved by byte-probe).
- **Licences read from the file by bytes**, not from the API badge — including the `NOASSERTION`
  resolutions (`medusajs/medusa` MIT · `gflohr/e-invoice-eu` **WTFPL v2** · `akretion/factur-x`
  **BSD-3-Clause** · `ejosterberg/opensalestax-medusa` **Apache-2.0 OR GPL-2.0+** · `odoo/odoo` LGPL-3.0
  composite).
- **Avalara's public GitHub organisation**: 7 repositories, max 18★, connectors and a standard, **no
  determination logic and no rate content** — measured directly.
- **Token populations**: `"place of supply"` 18 (**10/10 on-plane**) · `nexus` 144,654 (**0/10**) ·
  `"2006/112"` **2** · `vida` 65,445 · `"vat rate"` 199 · `"reverse charge"` 68 · `"economic nexus"` 26 ·
  `"tax determination"` 13 · `"saf-t"` 9,112.
- **Fork-mode identity**, exact on 3/3 tokens, shares **39.9% / 60.0% / 34.4%**.
- **ViDA 2030-07-01** for intra-EU digital reporting with EC Sales Lists abolished — consistent across every
  source consulted, **but secondary** (see `G39-1`).

### ⚠️ Marked explicitly as NOT CITABLE to a client

- **Spain's e-invoicing status** — sources directly contradict each other on whether the implementing order
  has taken effect (`G39-2`).
- **The ViDA 2032 legacy-VIES phase-out** — single source (`G39-3`).
- **Brazil's 2027+ rates and the 2026 payment mechanics** — the rate was unset at pass time and sources
  disagree on whether payment is waived or offsettable (`G39-4`).
- **India's e-invoicing thresholds and HSN digit requirements** — ladders conflict (`G39-5`).
- **Any AI-retail market size or share figure** — the two sources located disagree on both the share and
  the absolute value.
- **"No permissive open core" for Vertex, Sovos, ONESOURCE, Fonoa, Taxually, Stripe Tax and TaxJar** —
  **strong for Avalara (measured), inferred for the other seven** (`G39-6`).

### 🪦 Declared gaps of this pass

`G39-1` no primary regulator reachable — **ninth consecutive pass**; `G39-2` Spain contradictory;
`G39-3` ViDA 2032 single-sourced; `G39-4` Brazil primary texts unread; `G39-5` India thresholds conflict;
`G39-6` no vendor ToS read; **`G39-7` CLOSED by measurement** (713★ recovered); `G39-8`
`OxalisCommunity/oxalis` and `phax/phoss-smp` unprobed; `G39-9` fork-share predictor still missing;
`G39-10` `gitterHQ/vat-calculator` unresolved and nine years stale; `G39-11` no LATAM AI-retail regulation
located.

### 🔧 Hygiene of this pass

Frontmatter present and in the closed vocabulary on **13/13** files (`industry: retail`, `region: Global`);
final newline **13/13**; `^## Opportunities by region$` matches **exactly once** as a full line
(**11× as a loose substring — a substring anchor would corrupt 1.9 MB**); regional census **4/4**, each
block's claimed region verified by walking **up** to a heading whose text is exactly one of the five region
names, **0** outside the anchor. Placeholder gate: **0 real / 974 inert**, **11 controls exercised**, the
gate's own self-test having **killed three earlier versions** (`T39-10`). Existence: **25/25 ALIVE**,
**2/2 invented controls DEAD**, re-verified after writing. **Zero third-party code executed — 24th
consecutive pass, it is policy. Zero outward actions: 0 issues, 0 PRs, 0 comments.**

## Regional-insert pointer — pass 40

Measured **after** writing this pass, by re-reading the file — not predicted. All values are `wc -l`,
**1-indexed**. **This file ends with a newline** (verified in code).

| Marker | Line before pass 39 | Line after pass 39 (MEASURED) |
|---|---|---|
| `### North America` | 108 | 108 |
| `### EMEA` | 1,689 | **1,732** |
| `### APAC` | 3,592 | **3,695** |
| `### LATAM` | 5,415 | **5,564** |
| `## Globant positioning` | 7,390 | **7,591** |
| EOF | 9,383 | **9,664** (before this pointer block) |

⇒ **PASS 40 INSERTS AFTER LINES 1731 / 3694 / 5563 / 7590**, applied **bottom-up** (EOF → LATAM → APAC →
EMEA → NA) so earlier insertions do not move later targets. Each regional insert point is
`(next header) − 1`.
🔴 **Assert the expected heading at every point before writing, and verify afterwards by walking each new
block UP to its region header in code.**

📌 **THE POINTER MECHANISM IS NOW CONFIRMED FOR THE FOURTH CONSECUTIVE PASS: pass 38's predicted insert
lines (1688 / 3591 / 5414 / 7389) were EXACT, all four anchors matched the expected heading on the first
try, and nothing had to be re-measured.** ⇒ **Keep writing a measured pointer, and keep measuring it AFTER
the write.**

⚠️ **Walk-up census caveat, re-confirmed a third time: this region's `###` sub-headings sit at the SAME
level as the bare region headings** (e.g. `### The finding that inverts this plane's regional hierarchy`).
**A walk-up that stops at any `###` reports false mismatches.** Walk up only to a heading whose text is
**EXACTLY** one of the five region names — with that rule the census came back **4/4**.

📌 **Re-run the cheap percentage test before trusting any of the above** — `grep` the previous pass id and
print each hit's offset as a percentage of file length. 🔴 **`^## Opportunities by region$` matches ONCE as
a full line and ELEVEN times as a loose substring (it was 12 after pass 38 and is 11 now, because the count
moves with each pass's own prose): anchor with a full-line regex and assert the hit count — NEVER with a
substring, and never carry the substring count forward as a constant.**

## Market size — pass 40 addendum

**Plane:** denied-party / export-control screening. 🔴 **No market-size figure for sanctions-screening
software was found that this pass is willing to publish.** Searches returned vendor-blog estimates from a
cluster of near-identical domains (`G40-5`) and no analyst figure that could be attributed to a named
report with a date. **An unattributed TAM is worse than no TAM, so this addendum carries none.**

**What is measured instead, and is worth more to a studio than a TAM:**

| Measurement | Value | Why it prices an engagement |
|---|---|---|
| Consolidated corpus, permissively licensed | **900★ MIT** (`opensanctions/opensanctions`) | **The content is free.** No data-licence line in the quote |
| Best permissive engine | **532★ Apache-2.0** (`moov-io/watchman`) | **The engine is free.** No build line in the quote |
| Independent implementations of the matching interface | **2** (`yente`, `motiva`) | **The boundary is a standard** ⇒ vendor swap is a config change |
| Statutory match algorithm | 🔴 **NONE** | ⇒ **the threshold is the deliverable, and it is a retainer** |
| Incumbent screening vendors' public open-source | ComplyAdvantage **1 repo / 0★**; LSEG **1 unrelated**; `sanctionscanner` **6★ max, no licences** | The incumbents compete on **operation**, not code |
| Agent-layer ceiling | **4★** across ten artefacts | **Nothing to buy; the agent is the billable build** |

⇒ 📌 **The revenue on this plane is not software, it is EVIDENCE.** Pass 39's tax plane priced by
cardinality; `Pattern 178` replaces that with the vendor's **moat type**, and this plane is the
operation-moat exemplar: every component is free and permissive, so the only scarce good is a defensible
record that the threshold was tuned and re-tuned against fresh designations (`Pattern 179`).

## Regional-insert pointer — pass 41

Measured **after** writing this pass, by re-reading the file — not predicted. All values are `wc -l`,
**1-indexed**. **This file ends with a newline** (verified in code).

| Marker | Line before pass 40 | Line after pass 40 (MEASURED) |
|---|---|---|
| `### North America` | 108 | 108 |
| `### EMEA` | 1,732 | **1,766** |
| `### APAC` | 3,695 | **3,766** |
| `### LATAM` | 5,564 | **5,668** |
| `## Globant positioning` | 7,591 | **7,735** |
| EOF | 9,701 | **9,845** (before this pointer block) |

⇒ **PASS 41 INSERTS AFTER LINES 1765 / 3765 / 5667 / 7734**, applied **bottom-up** (EOF → LATAM → APAC →
EMEA → NA) so earlier insertions do not move later targets. Each regional insert point is
`(next header) − 1`.
🔴 **Assert the expected heading at every point before writing, and verify afterwards by walking each new
block UP to its region header in code.** Both halves fired correctly this pass: **4/4 anchors matched on
the first try, and the post-write walk-up census returned 4/4 with 0 blocks outside the anchor.**

📌 **THE POINTER MECHANISM IS NOW CONFIRMED FOR THE FIFTH CONSECUTIVE PASS: pass 39's predicted insert
lines (1731 / 3694 / 5563 / 7590) were EXACT, all four matched the expected heading first try, and nothing
had to be re-measured.** ⇒ **Keep writing a measured pointer, and keep measuring it AFTER the write.**

⚠️ **Walk-up census caveat, re-confirmed a fourth time: this region's `###` sub-headings sit at the SAME
level as the bare region headings.** Walk up only to a heading whose text is **EXACTLY** one of the five
region names; with that rule the census came back **4/4**. 🥇 **This pass also used `####` for its own
regional blocks**, which is what makes the walk-up unambiguous — **keep that depth.**

🔴 **And the cheap percentage test, re-run: `^## Opportunities by region$` matches ONCE as a full line and
FOURTEEN times as a loose substring.** Pass 39 predicted the substring count would be 11 and wrote that it
*"moves with each pass's own prose"* — **it was 13 before this pass and is 14 now.** ⇒ **Pass 39's warning
was right and its number was already stale when it was written. Anchor with a full-line regex, assert the
hit count is 1, and NEVER carry the substring count forward as a constant.**

## Citability & gaps — pass 40 addendum

🔴🔴 **`G40-1`: TENTH consecutive pass with no primary regulator.** Both
`sanctionslist.ofac.treas.gov` and `ofac.treasury.gov` **fail to resolve from this session**. On this plane
that is unusually expensive, because **the primary source is a FILE LISTING** — the cheapest primary any
pass in this KB has ever needed. **Every format name, schema name, file name and date in the North America
block is SECONDARY.** One allow-listed host converts the most verifiable section of this pass to primary.

| Claim | Status | Use with a client? |
|---|---|---|
| OFAC publishes CSV / fixed-width / 3 XML standards + XSDs + deltas | Secondary, internally consistent across sources | ✅ as *"published machine-readable with a schema"*, **not** as exact file names |
| *"No specific screening regime required"* | Secondary, practitioner consensus | ✅ as a **structural** statement — it is the basis of `Pattern 179` |
| IEEPA civil max ~**$377,700** | 🔴 vendor blogs only | ❌ **NOT CITABLE — `G40-3`** |
| **10-year** retention since March 2025 | 🔴 vendor blogs only | ❌ **NOT CITABLE — `G40-3`** |
| EU package numbers/dates (20th 2026-04-23, 21st 2026-07-23, 22nd proposed 2026-11-23) | 🔴 **sources DISAGREE on numbering** | ⚠️ cite the **clause regime's existence**, never an article number — `G40-4` |
| EU FSF needs an account + token | Secondary, from two independent directions | ⚠️ **TEST IT before quoting self-hosting in EMEA — `G40-2`** |
| Wildberries / Ozon individuals listed Nov 2026 | Secondary | ✅ as an illustration that the regime reaches e-commerce |
| APAC list sets (MAS/TSOFA, MHA/UAPA, MoD) | 🔴 **screening-vendor documentation** — a source with an interest in long catalogues | ⚠️ verify against the regulators |
| LATAM designations (PCC/CV 2026-05-28→06-05; Juárez/Los Viagras 2026-07-15; CNBV 1,252) | Secondary | ⚠️ dates are quotable, the **1,252** figure is not |

⚠️ **`G40-5`, a source-side failure mode new to this KB:** the demand side of this plane is covered by a
cluster of near-identical *"2026 guide"* domains (`sanctionsai.dev`, `screenshield.dev`, `sanctscan.app`,
`sanctionslookup.com`, `screenveritai.com`) whose claims about OFAC API endpoints **could not be confirmed
against OFAC**. 🥇 **`media` taught the fleet to check for generated REPOSITORIES; the same economics
produce generated SOURCES, and neither is detectable from the citation itself.** ⇒ 📌 **On any plane with a
paid compliance product, assume the top search results are vendor-manufactured and require a second,
structurally different source for every number.**

**Auditable hygiene, measured after writing.** Frontmatter **9/9** (`industry: retail` + `region` in the
closed vocabulary, `updated: 2026-12-13`); final newline **9/9**; `^## Opportunities by region$` **EXACTLY
ONCE** (loose substring **14×** — a substring anchor would have corrupted the file); regional census
**4/4**, each block verified by walking UP to its region heading in code, **0** outside the anchor; both
append-only files **PREPENDED** with their full history intact below. **Existence: 41/41 real slugs ALIVE
by `git ls-remote`, re-verified AFTER writing; 2/2 invented controls DEAD.** Licences: **32 MIT files / 21
owners → `eaf9b7a559ea` @ 859**; **3 Apache files / 3 owners → `a7c8f46f9b2f` @ 8,164** across raw 11,317 /
11,357 / 11,358; **2 `NOASSERTION` probed, 0 recovered, 2 correctly refused.** Dead, unlicensed,
source-available and truncated-licence repos appear **only** in code spans or in explicitly labelled
"do not import" rows. **Zero third-party code EXECUTED — 25th consecutive pass, it is policy. Zero outward
actions: 0 issues, 0 PRs, 0 comments.**

## Market size — pass 41 addendum

**The definition problem again, and this time it is 2.2× inside one category.** No EHS-or-chemical-specific
sizing was obtainable; the nearest categories, 2026 figures:

| scope | 2026 estimate | forecast | source |
|---|---|---|---|
| **Product compliance software** | **$1.42B** | $3.62B by 2035 | MarketResearchIntellect |
| **Product compliance software** | **$2.1B** | $5.55B by 2035 | MarkWide Research |
| **Product compliance management software** | **$3.06B** | $6.1B by 2034 | MarketIntelo |
| Compliance software (all categories) | **$15.9B** | $42.8B by 2033 | HTF Market Report |
| Compliance software (all categories) | **$40.8B** | $74.1B by 2031 | Mordor Intelligence |
| Compliance software (all categories) | **$40.8B** | $119B by 2034 | Research and Markets |

⚠️ **The narrow category spans 2.2× ($1.42B → $3.06B) and the broad one 2.6× ($15.9B → $40.8B) for the SAME
year.** All are paid-report press figures with differing scopes and base years, none verified against
filings. 🥇 **Use the SPREAD as the finding, exactly as pass 3 did for retail media (8×): quote a range and
name the definition, or quote nothing.** For a client conversation the useful number is not the TAM — it is
that **product compliance is ~5–8% of the compliance-software market**, i.e. a specialist budget, not an
IT-wide one.

**The structural fact that matters more than the sizing.** The **Verdantix Green Quadrant (2025)** named six
leaders — **3E, Assent, Benchmark Gensuite, SAP, Sphera and UL Solutions** — and described the market as
🥇 **"heavily commoditized."** Consolidation continued through 2026: ⚠️ **Assent reportedly completed its
acquisition of iPoint on 2026-07-09 and 3E reportedly acquired Yordas Group in July 2026 — both from
competitor-marketing pages, uncorroborated by the companies (`G41-8`).** 3E markets **500+ regulatory lists
and 350,000+ substances**; Sphera pairs BOMcheck with a **November 2026 PPWR declaration tool**.

🥇🥇 **The commercial read, and it is the sellable one.** A commoditised content market plus `R41-1`'s
finding that **the engine is a join** means the incumbent's moat is **100% content**. ⇒ **Switching cost is
a data migration, not a reimplementation — the cheapest competitive displacement on any compliance plane
this KB has measured.** And the adoption data says the buyer is already stuck: Inspectorio's *State of
Supply Chain 2026* reports **40%** of retail supply-chain leaders actively using AI (**up from 24%** two
years earlier), **more than half** rating compliance strain at **4 of 5**, and names **data quality** — not
model capability — as the primary obstacle. ⚠️ *Vendor-published survey; directional only (`G41-9`).*

## Regional-insert pointer — pass 42

The pass-41 regional opportunity blocks live **inside** `## Opportunities by region`, one `####` block at
the **end** of each of the four `###` region sections:

| region | block |
|---|---|
| North America | `#### Added 2026-12-13 (pass 41) — restricted substances: the patchwork IS the product…` |
| EMEA | `#### Added 2026-12-13 (pass 41) — restricted substances: the revision is DEAD…` |
| APAC | `#### Added 2026-12-13 (pass 41) — restricted substances: four inventories…` |
| LATAM | `#### Added 2026-12-13 (pass 41) — restricted substances: the region is PRE-PLATFORM…` |

🔧 **For pass 42:** `^## Opportunities by region$` must be anchored with `grep -nE` and the **`$`**. It
occurs **exactly once**; the loose substring occurs **many** times, and a substring anchor would corrupt the
file. Insert **bottom-up** (LATAM first) so earlier line numbers stay valid, then **verify each block by
walking UP to its `### ` region heading** rather than trusting the line number you inserted at. That check
is four lines of Python and it is the only thing standing between this file and a mis-filed region.

## Citability & gaps — pass 41 addendum

🔴🔴 **ELEVENTH consecutive pass with no primary regulator reachable.** `echa.europa.eu`, `oehha.ca.gov`,
`comptox.epa.gov`, `eur-lex.europa.eu` and `pfas-1.itrcweb.org` **all fail DNS from this session**. **Every
statutory figure in the four regional blocks above is SECONDARY** — regulatory-consultancy newsletters, law
firm alerts and vendor briefings. On this plane that is unusually costly, because the entire finding is
*which substance is on which list on which date*. 🥇 **One allow-listed host — ECHA's Candidate List page —
would convert the majority of this pass's regional content from secondary to primary, and it is the single
cheapest environmental improvement available to this KB.**

**Do not put these in a deck:**

| item | why |
|---|---|
| The SVHC 34th-update **date** | contradictory: **2026-01-21** vs **2026-02-04** (`G41-2`). Cite "253 entries, 34th update, early 2026" |
| **Minnesota's** PFAS reporting deadline | contradictory: **2026-07-01** (2 sources) vs **2026-09-15** (2 sources) (`G41-3`) |
| **Connecticut's** 2026-07-01 advance-notification date | single source |
| ECHA **REF-12** figures (1-in-3 unregistered, **16%** non-compliant) | single vendor summary, not confirmed against ECHA (`G41-4`) |
| **Mexico's** general chemical inventory | 🔴 **does not appear to exist / was not located** (`G41-5`) — an informed gap, not coverage |
| Brazil's platform date (**~late 2027**) and 3-year window | one consultancy source; directional |
| The pending Brazilian labelling bill's **article numbers** | source numbering disagrees; cite the regime's existence only |
| `msds-chain-mcp`'s **"23 watch lists / 10 regions"** | unverified, and its own tool count disagrees across directories (21/22/23/25) (`G41-6`). Its **MIT licence IS** byte-verified |
| **Assent/iPoint**, **3E/Yordas** acquisitions | competitor-marketing pages only (`G41-8`) |
| The **Verdantix** six-leader list | **2025** edition, a year stale, via a gated vendor landing page (`G41-9`) |

✅ **What IS primary and citable from this pass:** every repository URL (**46/46 verified ALIVE by
`git ls-remote` after writing, 2/2 invented controls DEAD**), every licence byte length and `sha256₁₂`
(read directly from `raw.githubusercontent.com`), every `total_count` in the token census, and the two
repository farms — including `SynomosAI`'s **self-declared** placeholder status, quoted from its own README.
**The code measurements are first-hand; the law is not.**

## Market size — pass 42 addendum

**All figures below are SECONDARY** (vendor, consultancy and trade-press), because **no primary regulator
or statistical authority was reachable this pass — 7/7 DNS failures** (`G42-2`). Treat as directional.

| Figure | Value | Source type | Confidence |
|---|---|---|---|
| America AI-retail market, 2026 | **USD 6.43bn** | market-research aggregator | ⚠️ Low — a second aggregator says **$5.90bn at 39.4% share**, and the two are incompatible |
| European retail AI value, 5 yr | **€240–320bn** | McKinsey | 🟡 Medium, but a value-at-stake estimate, not a market size |
| APAC share of new global retail sales, 5 yr | **≈ two-thirds** | Deloitte | 🟡 Medium |
| LATAM GenAI implementation | **38%** implemented / **23%** with measurable value | consultancy | 🟡 Medium |
| Mexican consumers using AI shopping assistants | **42%** (from **15%** a year earlier) | Adyen Retail Report 2026 | 🟡 Medium — a vendor's own survey |
| US retail-media concentration | **89.5%** of incremental 2026 spend to Amazon Ads + Walmart Connect | eMarketer | 🟡 Medium |

🔴 **No market-size figure was found for HS-classification software specifically.** Named vendors exist
(Avalara, Thomson Reuters ONESOURCE, Descartes CustomsInfo, WiseTech CargoWise, MIC) but **no analyst
report with shares was located** — the "2026 market reports" that surfaced are generic or unverified
(`G42-11`). **Do not put an HS-classification market size in a deck.**

🥇 **The number that IS first-hand and worth more than any of the above: 3,105 stars of MIT-licensed
state-published determination code in one jurisdiction, against a 22-star community ceiling for the same
decision.** That is measured, reproducible and citable.

## Regional-insert pointer — pass 43

The pass-42 regional opportunity blocks live **inside** `## Opportunities by region`, one `####` block at
the **end** of each of the four `###` region sections:

| region | block |
|---|---|
| North America | `#### Added 2026-12-13 (pass 42) — tariff classification: the stakes went up and the open supply is the WEAKEST…` |
| EMEA | `#### Added 2026-12-13 (pass 42) — tariff classification: the deepest PERMISSIVE ESTATE on earth…` |
| APAC | `#### Added 2026-12-13 (pass 42) — tariff classification: the largest single on-plane repository is here…` |
| LATAM | `#### Added 2026-12-13 (pass 42) — tariff classification: LATAM is the STRONGEST region on this plane…` |

🔧 **For pass 43:** `^## Opportunities by region$` must be anchored with `grep -nE` **and the `$`**. It
occurs **exactly once**; the loose substring occurred **17 times** this pass, so a substring anchor would
have corrupted the file. Insert **bottom-up** (LATAM first) so earlier line numbers stay valid, then
**verify each block by walking UP to its `### ` region heading** rather than trusting the line you inserted
at. That check is four lines of Python and it is the only thing between this file and a mis-filed region.
**It was run this pass: 4/4 blocks confirmed under their claimed region, 0 outside the anchor.**

## Citability & gaps — pass 42 addendum

🔴🔴 **TWELFTH consecutive pass with no primary regulator reachable.** `hts.usitc.gov`, `rulings.cbp.gov`,
`wcoomd.org`, `eur-lex.europa.eu`, `taxation-customs.ec.europa.eu`, `www.cbp.gov` and
`portal.unico.siscomex.gov.br` **all fail DNS from this session** — confirmed twice, by `getent hosts` and
again by `WebFetch`. **Every statutory date, fee, digit depth and penalty in this pass is SECONDARY.** On
this plane that is unusually costly, because the finding *is* which code applies under which instrument on
which date. 🥇 **One allow-listed host — EUR-Lex — would convert the entire EMEA block and the HS 2028
section from secondary to primary, and it remains the single cheapest environmental improvement available
to this KB.**

**Do not put these in a deck:**

| item | why |
|---|---|
| US de minimis **dates** | contradictory: administrative suspension **2026-06-24**, postal carve-out expiry **2026-02-28**, statutory repeal **2027-07-01** (`G42-4`). Cite the regime |
| Any **19 USC 1592 penalty figure** | three incompatible readings across sources: 20–40% for negligence / 2–4× lost duties / lesser of \$10,000 or 20% of entered value (`G42-4`) |
| The **€2 fee's legal basis** | Art. 20 of **Reg (EU) 2026/2108** vs **Delegated Reg (EU) 2026/2152** (`G42-3`). Cite the duty's existence and the 2026-11-01 date |
| EU **Customs Data Hub** timeline | sources disagree (e-commerce from **2028-07-01**; full central access **2034**); EUCA start given as both "on entry into force" and **2027** |
| Brazil **IBS/CBS start dates** | Jan 2026 test rates (0.9%/0.1%) vs fields required **2026-08-03** vs Simples Nacional **2027-03-01** (`G42-5`) |
| **Portaria Cotec nº 342/2026** date | **12/11/2026** vs announced **16/11/2026** (`G42-8`). 🥇 **The three RFB repos ARE byte-verified; the Portaria is not** |
| **China GACC** 3-year advance-ruling validity, 13-digit extension | third-party compliance sites only; GACC not reachable |
| **India** CBIC 2026 classification change | 🔴 **searched, not located** (`G42-6`) — an informed gap, not coverage |
| **CROSS total ruling count** | **2,456** is one vendor's 2026-07-27 snapshot, not CBP's total (`G42-9`) |
| `dcd887`'s **8,972 lines / 1,228 headings / 146 tests** | the repo's own claims (`G42-10`). Its **MIT licence IS** byte-verified |
| **`org:uktrade`** | returned nothing for tariff and trade queries; **no claim is made** (`G42-7`) |
| Any **HS-classification market size** | none found (`G42-11`) |

✅ **What IS primary and citable from this pass:** every repository URL (**41/41 verified ALIVE by
`git ls-remote` AFTER writing; 2/2 invented controls DEAD**); every licence byte length and `sha256₁₂`,
read directly from `raw.githubusercontent.com`; every `total_count` in the token census; the keystone
dataset's **6,941 rows** and `level ≤ 6` and `version: 2022.0`, read from the file itself; the
`ODC-PDDL-1.0` declaration in its `datapackage.json`; the three `ReceitaFederal` licence files
(**1,081 B, `90d1c63b0150`, byte-identical**) and the regime-regular README's endpoint list; the HMRC
READMEs naming the ATaR services. **The code measurements are first-hand; the law is not.**

## Market size — pass 43 addendum

**Plane:** deforestation-free due-diligence determination (**Reg (EU) 2023/1115**, applies **2026-12-30**).

⚠️ **No market size is quoted for this plane, and the refusal is the finding.** The duty-bearing population
is the single number that would size it — *how many operators and traders place the seven commodities on
the EU market* — and **no authoritative figure was reachable this pass** (`G43-2`: zero primary regulator
hosts resolved). Every vendor estimate located was a blog selling compliance software.

**What CAN be stated, because it was measured:**

| quantity | value | source class |
|---|---|---|
| Commodities in scope | **7** (cattle, cocoa, coffee, oil palm, rubber, soy, wood) + derived products | regulation, via secondary |
| Cut-off date | **2020-12-31** | regulation, via secondary |
| Application — large/medium | **2026-12-30** | Reg (EU) 2025/2650, via secondary |
| Application — micro/small, non-timber | **2027-06-30** | via secondary |
| Country risk tiers | **4 high / ~140 low / remainder standard** | Implementing Reg (EU) 2025/1093, via secondary |
| Statutory check rates | **1% low / 3% standard / 9% high** | via secondary |
| Scope narrowing | cattle **hides, skins, leather** removed, eff. **2026-09-18** | Delegated Reg (EU) 2026/2102, via secondary |
| Whisp web-app capacity | **≤10,000 plots per job** | tool documentation |
| Brazilian coffee → EU share | **47.1%** (Jan–Apr 2026) vs **42.4%** (2025) | trade press |
| Growers on the Cecafé/Serasa platform | **265,000** | trade press |
| **Open-tier ceiling, decision layer** | 🥇 **44★** | **first-hand, this pass** |
| **Open-tier ceiling, capability layer** | 🥇 **381★** | **first-hand, this pass** |
| **Repositories encoding the country-risk table** | 🥇 **0 of 3 queries** | **first-hand, this pass** |

🥇 **The commercially useful ratio is not a market size, it is 8.7×** — the gap between what the commons
gives away for sensing (381★) and what it gives away for deciding (44★). A studio's billable surface is
that gap.

## Regional-insert pointer — pass 44

The pass-43 regional opportunity blocks live **inside** `## Opportunities by region`, one `####` block at
the **end** of each of the four `###` region sections:

| region | line (at write time) | block |
|---|---|---|
| North America | **1838** | `#### Added 2026-12-13 (pass 43) — …the region with NO mandate publishes most of the world's capability…` |
| EMEA | **3958** | `#### Added 2026-12-13 (pass 43) — …the regulator published an endorsement instead of an engine…` |
| APAC | **5985** | `#### Added 2026-12-13 (pass 43) — …the world's most exposed exporters have NO open legality tier at all…` |
| LATAM | **8185** | `#### Added 2026-12-13 (pass 43) — …its largest open artefact grants nothing…` |

🔧 **For pass 44:** `^## Opportunities by region$` must be anchored with `grep -nE` **and the `$`**. It
occurs **exactly once**; the loose substring now occurs **19 times** (17 last pass — this pointer adds to
it every pass), so a substring anchor would corrupt the file. Insert **bottom-up** (LATAM first), then
**verify by walking UP from each inserted block to its `### ` region heading** instead of trusting the
insert index. **Run this pass: 4/4 blocks confirmed under their claimed region, 0 outside the anchor, 4/4
distinct regions covered.**

## Citability & gaps — pass 43 addendum

✅ **First-hand and citable:** every repository URL (**46/46 ALIVE by `git ls-remote` after writing; 2/2
invented controls DEAD**); every star count and `pushed_at`, from `search/repositories`; every licence byte
length and `sha256₁₂`, read from `raw.githubusercontent.com`; every `total_count` in the token census;
the full licence text of `mfrntic/eudr-api-client` (**AGPL-3.0 + commercial**, read in full); the
`openforis/sepal` licence located by `git ls-tree` after the path probe failed; every farm's repo count,
creation date and description, from `owner:` listings.

🔴 **Secondary and NOT primary — every statutory figure above.** `eur-lex.europa.eu`,
`environment.ec.europa.eu`, `green-business.ec.europa.eu`, `webgate.ec.europa.eu` and
`forest-observatory.ec.europa.eu` — **5/5 DNS FAIL** (`G43-2`, thirteenth consecutive pass). Dates,
article numbers, country tiers and check percentages come from law firms, trade press and vendor guides.

| id | gap |
|---|---|
| `G43-1` | ⚠️ **Simplification package date conflicts**: 4 May vs 26 May 2026 across sources. **Cite the package, not the date** |
| `G43-2` | 🔴🔴 **Thirteenth consecutive pass with no primary regulator reachable.** 5/5 hosts DNS FAIL |
| `G43-3` | ⚠️ **Geolocation threshold (point ≤4 ha, polygon above)** appears in two independent secondary sources but **was not verified against Art. 9** — do not quote the article number |
| `G43-4` | 🔴 **One source lists Brazil as HIGH risk.** It predates Implementing Reg (EU) 2025/1093 and is wrong. **Country tiers conflict across vendor sites (Argentina: standard vs low)** — verify against the OJ annex |
| `G43-5` | ⚠️ **Brazil's AB+S designation by Camex could not be confirmed as finalised** |
| `G43-6` | ⚠️ **Whisp's open-source status is itself disputed**: FAO/Open Foris call it free and open source; one source calls it "free but proprietary" because it **relies entirely on Google Earth Engine**. 🥇 **Both are right — the CODE is MIT, the RUNTIME is not.** Resolved here, recorded because the sources conflict |
| `G43-7` | 🔴 **No country-level APAC AI-retail regulation found beyond Singapore.** Searched; absent |
| `G43-8` | ⚠️ **North American retail-AI market size conflicts**: 39.4% share / $5.90bn (2026) vs 66.83% of 2025 value. **Do not quote one figure** |
| `G43-9` | 🔴 **`org:eu-commission OR org:european-commission` returned a query ERROR, not a zero.** An `org:` qualifier cannot be OR-ed. ⚠️ **ERR is not evidence of absence — this is recorded as an instrument failure, and the EU-institutional claim rests on `org:ec-jrc` alone** |
| `G43-10` | ⚠️ **`Climate-Vision/ClimateVision` (381★, the plane's largest artefact) has a single-repo owner** — not a farm by volume, but no track record. Its MIT licence is byte-verified; its capability claims are its own |

## Market size — pass 44 addendum

🔴 **This plane has no market size, and that is a finding rather than a gap.** Textile fibre-composition
labelling is a **label-only duty with no register, no filing and no certification body** — pass 28's
register census already recorded it as *"no register at all"*. There is therefore **no compliance-software
market to size**: no vendor sells a fibre-composition determination, because the determination is arithmetic
over a published list that every brand already does in a spreadsheet.

**What CAN be sized is the exposure, and it is per-item rather than per-company:**

| figure | value | source grade |
|---|---|---|
| US civil penalty per violation | **up to $53,088** | FTC business guidance — ⚠️ a secondary 2025 schedule says **$51,744** (`G44-2`) |
| violations per mislabelled SKU | **one per item**, not one per SKU | FTC guidance — **this is what makes the figure large** |
| reported bamboo/rayon settlement | **$1.3M** (J.C. Penney, per secondary reporting) | ⚠️ secondary; other sources cite **$2.5M** and **$3M** **without naming a company or date — do not quote those** |
| EU/US/LATAM manufacturing tolerance | **3%** / **3%** / **3 pp** | the only number that agrees across three regions |
| LATAM undeclared-mass carve-out | **≤30% of product mass, except linings** | ⚠️ labelling-industry blogs only — official text unreachable |

⚠️ **Do not build a TAM slide from this plane.** The engagement is sized by **catalogue size × markets
sold into**, not by a software market. **Pattern 201** is the billable unit: an exposure audit whose output
is a dollar figure derived from the client's own SKU and shipment counts.

**For the retail-wide figures that DO size an engagement**, use the regional blocks above: Americas AI
retail **USD 6.43bn (2026, Mordor)**; European retail AI value pool **€240–320bn over five years
(McKinsey)**; APAC driving **~two thirds of new global retail sales over five years (Deloitte)**; Mexican
retail sales **+40% over five years (Euromonitor)**. ⚠️ **These are four different methodologies and are not
additive.**

## Regional-insert pointer — pass 44

Pass 44's regional opportunity blocks are **inside the single `## Opportunities by region` anchor**, one per
region, at the end of each region's subsection:

| region | heading | insert line at time of writing |
|---|---|---|
| **North America** | `#### Pass 44 (2026-12-13) — textile fibre-composition labelling: the region that wrote the strictest arithmetic and none of the code` | 1877 |
| **EMEA** | `#### Pass 44 (2026-12-13) — … the oldest mandate on record, and zero repositories carrying its number` | 4039 |
| **APAC** | `#### Pass 44 (2026-12-13) — … the most mandates, the least code, and no obtainable tolerance figure` | 6102 |
| **LATAM** | `#### Pass 44 (2026-12-13) — … a harmonised regional regulation, a 30% carve-out, and an unverifiable ordinance` | 8348 |

**Anchor integrity verified after writing:** `^## Opportunities by region$` occurs **exactly once**; all four
blocks fall between it and the next top-level heading; each block's claimed region was confirmed by walking
**up** to its `### ` region heading; **0 regional blocks outside the anchor.** ⚠️ **The loose substring
`Opportunities by region` matches far more often than the anchored form — a substring anchor would corrupt
this file.**

## Citability & gaps — pass 44 addendum

🔴🔴 **Fourteenth consecutive pass with no primary regulator text, and on this plane it is the most expensive
it has ever been, because the finding IS the statute's arithmetic.** Every tolerance, threshold and
vocabulary rule in the four regional blocks above is **secondary-sourced**. **7 of 7 hosts attempted failed
to resolve:** `eur-lex.europa.eu`, `single-market-economy.ec.europa.eu`, `ecfr.gov`, `ftc.gov`, `caa.go.jp`,
`gov.br`, `normas.mercosur.int`. 🥇 **One allow-listed host would convert the whole of §3 of
`intel/trends.md` from secondary to primary.**

| id | gap | status |
|---|---|---|
| `G44-1` | Brazil **"Portaria Inmetro 26/2026"** cited by one commercial source; unconfirmed | 🔴 **do not cite its articles** |
| `G44-2` | US penalty **$53,088** vs **$51,744** per violation | ⚠️ **cite as a range** |
| `G44-3` | EU: whether a 1007/2011 **revision proposal exists** — sources directly contradict | 🔴 **do not cite revision articles** |
| `G44-4` | China: **GB/T 5296.4-2012** vs **GB/T 29862-2013** for fibre naming | ⚠️ three vendor summaries, inconsistent |
| `G44-5` | **No tolerance figure** obtainable for China or Japan | 🔴 **do not assume the 3% carries into APAC** |
| `G44-6` | No primary regulator text, 14th consecutive pass | 🔴 structural |
| `G44-7` | `vendure-ecommerce/vendure` absent from a 10-repo batched `repo:` call returning 9 | ⚠️ **logged as a batch shortfall, NOT as absence** (pass 43 errand 5) |

**Citable first-hand from this pass:** every star count, `pushed_at`, `total_count`, owner-repo count and
licence byte length — these were measured directly against `search/repositories` and
`raw.githubusercontent.com`, with licences captured by **`curl -o` + `stat -c%s`** (see `intel/trends.md`
§2 for why the capture method is load-bearing) and every URL re-verified with `git ls-remote` after writing.
**Everything legal is secondary.**

## Market map — pass 45 addendum: the hallmarking plane, sized honestly

**The plane is small, and saying so is the finding.** Pass 45 measured both ratios separately for the first
time (`intel/trends.md` §2):

| quantity | value | what it means |
|---|---|---|
| On-plane permissive tier, total stars | **≈ 12 ★** across ~6 repositories | The entire open supply for a mandatory per-item government identifier |
| Best functional artefact | **28 ★**, 🔴 **no licence file** | `webotapp-academy/jewellery-software` — and it is farm output (1 of 31) |
| Adjacent market (bullion/price trackers) | top ten ≈ **112 ★**, largest **39 ★** | 🔴 **9 : 1 against compliance — the neighbouring market is TINY too** |
| False-friend collision | `Nutlope/hallmark` **69,946 ★** | **5,829 : 1 — and it is a Claude Code design skill, not a competitor** |
| Dirtiest token measured | `fineness` **98,306** repos, **0/10 on-plane** | Owned by the LLM fine-tuning corpus |
| Clean key | `hallmark HUID` **6** repos, **3 on-plane** | The only retrievable door into the plane |

🥇 **The commercial reading: do not size this plane by its repository mass — size it by the duty-bearing
population.** Mandatory gold hallmarking covers a **named, expanding district list in India** (count
disputed, `G45-2`); the UK regime covers every trader selling above the exemption weights; **GB 11887-2026
binds every supplier into China from 2027-11-01.** Those populations are large and the software serving
them is six unstarred repositories.

## Regional-insert pointer — pass 45

The four regional findings for this plane are placed **inside** `## Opportunities by region`, one per
region, each as a `### Pass 45 — hallmarking` block at the end of its region:

- **North America** — no marking mandate; the duty attaches to the **claim** (16 CFR Part 23, National
  Stamping Act 3‰/7‰). Opportunity: claim substantiation, trademark-pairing screen.
- **EMEA** — **no EU harmonisation** (Vienna Convention, 16 Member States, outside EU law per C-525/14);
  UK assay offices demanding a digital-economy reform of the Hallmarking Act 1973. Opportunity:
  marketplace monitoring, per-territory mark router.
- **APAC** — the only **database-key** artefact (India HUID) and the only **hard clock** (GB 11887-2026,
  2027-11-01). Opportunity: the migration, and the licensed ERPNext app.
- **LATAM** — Mexico's duty is a **posted conversion notice** (NOM-033-SCFI-1994, 10-karat floor);
  🔴 **Brazil: no mandate located (`G45-1`)**. Opportunity: sell the legal baseline, enter via AML.

## Citability & gaps — pass 45 addendum

**Citable first-hand from this pass:** every star count, `pushed_at`, `total_count`, owner-repo count,
licence byte length and `sha256₁₂` — measured directly against `search/repositories`,
`raw.githubusercontent.com` and root-tree listings, with licence bytes captured by **`curl -o` +
`stat -c%s`**; **41 of 41 published URLs re-verified ALIVE with `git ls-remote` after writing, and 2 of 2
invented controls DEAD**.

🔴 **Everything legal in this pass is SECONDARY.** Three primary hosts were attempted and **all three
failed DNS** — `www.ecfr.gov`, `www.bis.gov.in`, `hallmarkingconvention.org` — making this the **fifteenth
consecutive pass with no primary regulator text** (`G45-6`). On this plane that is unusually expensive,
because the finding *is* the statute's vocabulary: fineness lists, exemption weights, tolerances and
district counts are all quoted from trade press, law-firm notes and compliance vendors. **Eight gaps are
named in `intel/trends.md` §13 with what was searched for each.** 🔴 **Three figures must not be quoted to
a client without primary confirmation: India's district count (380/385/392), the US tolerance (3‰/7‰ vs
0.5 karat), and whether Indian silver hallmarking became mandatory in October 2026.**

## Market size — pass 46 addendum

**Figures gathered under the four mandated regional searches, each attributed, none cross-checked against a
second methodology. Treat consultancy forecasts as predictions, not measurements.**

| Region | Figure | Source as given |
|---|---|---|
| North America | AI platforms reach **1.5% of US retail e-commerce sales in 2026 — $20.9bn** | EMARKETER |
| North America | **74%** of consumer & retail CEOs rank AI a top investment priority | KPMG |
| North America | Amazon Ads + Walmart Connect take **89.5%** of incremental retail-media spend, 2026 | cited in regional search |
| North America | America AI-retail market **$6.43bn** (2026) — ⚠️ a second aggregator says **$5.90bn at 39.4% share**; **the two conflict** | Mordor / second aggregator |
| EMEA | AI past experimentation; **scaling** is the binding constraint | McKinsey & EuroCommerce, June 2026 |
| Global | Only **24%** of retailers use AI for autonomous decision-making | TCS |
| APAC | Region to drive **~two thirds** of new global retail sales over five years | Deloitte, March 2026 |
| APAC | Agentic-AI adoption **29% → 76% within two years**; **59%** of consumers open to AI purchasing | Deloitte / KPMG |
| LATAM | **42%** of Mexican consumers use AI assistants when shopping, up from **15%** | Adyen Retail Report 2026 |
| LATAM | **80%** of major LatAm e-commerce platforms deficient in performance and AI adoption | Google Cloud / R/GA |
| Global | **38%** of retailers use AI/GenAI for demand planning and forecasting | Deloitte, via Shopify |
| Global | By end-2026, **40%** of enterprise applications will include task-specific AI agents | Gartner, via NRF |

⚠️ **The two North American market-size figures are irreconcilable as published** and are recorded here as
a conflict rather than averaged. Averaging two aggregators with undisclosed methodologies produces a third
number with no provenance at all.

## Regional-insert pointer — pass 46

Four regional blocks were inserted **inside the single `## Opportunities by region` anchor**, one at the end
of each region, bottom-up. **The anchor matches exactly once as a whole line; the loose substring
"Opportunities by region" matches 25 times, so a substring anchor would have corrupted this file.**

| Region | Pass 46 block | Core claim |
|---|---|---|
| North America | MMWA designation, two thresholds, measured zero | Sell the warranty audit inside a **right-to-repair** engagement — the clocked duty pays for the clockless one |
| EMEA | Reg. (EU) 2025/1960, applicable 77 days | The **only** region with an open tier; **eleven repos, 0–2★, three MIT hidden by `NOASSERTION`** |
| APAC | ACL reg 90 verbatim string, 14 years | **Zero repositories.** The control arm that refutes `R45-1` as an explanation |
| LATAM | Six enumerated statutory fields since 1990/1992 | Most specified schema on the plane; **one abandoned repository** |

## Citability & gaps — pass 46 addendum

**🔴 No primary regulator text was readable, for the 16th consecutive pass.** `classic.austlii.edu.au`,
`www.legislation.gov.uk` and `www.ecfr.gov` all fail DNS (`ENOTFOUND`); `www.compliancegate.com` and
`www.noerr.com` likewise. 🔴 **In this session `WebFetch` reached no host at all — only `WebSearch`
resolved** — so **every statutory number, threshold, date and article reference in the pass 46 blocks is
SECONDARY.**

🥇 **On this plane that is more expensive than on any previous one, and the envelope said so before the
fact (`46-P10`).** The pass's central findings are **two prescribed verbatim strings** — Australia's
reg 90 text and the Commission's Annex I notice. **This KB can tell a studio that an unalterable string
exists, that it may not be reworded, recoloured or cropped, and where the implementations are. It cannot
tell the studio what the string is.** One allow-listed host — `eur-lex.europa.eu` or
`legislation.gov.au` — would convert the entire EMEA and APAC analysis from secondary to primary.

**Citable without reservation** (measured directly this pass, not read from a source): every repository
slug, star count, push date and licence byte-length/hash in `repos/foundations.md` §46.1 and
`agents/top.md` §46.1; the token counts in `intel/trends.md` §1, §5 and §6; the root-tree contents and
licence-blob fingerprints in §7; the farm census in §9.

| id | gap |
|---|---|
| `G46-1` | Duty-holder under Reg. 2025/1960: trader, producer or seller — three answers across four commentaries |
| `G46-2` | Brazil: whether art. 26's 30/90 days follows or is added to the contractual term — three readings |
| `G46-3` | Mexico: status of the initiative amending LFPC arts. 77–81 |
| `G46-4` | APAC AI-retail regulation, 2026-specific — regional search returned adoption only |
| `G46-5` | LATAM AI regulation — regional search returned no instrument at all |
| `G46-6` | Australia reg 90: services wording effective 8 or 9 June 2019 |
| `G46-7` | The verbatim Annex I and reg 90 strings — **primary text, unreachable** |
| `G46-8` | Whether the `awesome-agentic-commerce` clone cluster is a farm — probe returned 0, not resolved, not claimed |

## Market size — pass 47 addendum: this plane is sized by RECALLS, because it is the one retail duty whose failures are counted in public

Every prior pass has had to warn that a TAM for a compliance plane is not measurable. **This plane is the
exception, and the reason is that undeclared allergens are the leading cause of food recalls, so the failure
rate is published by regulators rather than estimated by vendors.**

| Figure | Value | Source grade |
|---|---|---|
| Australia: food recalls due to undeclared allergens, 2021–2025 | **197** | 🥇 FSANZ, the regulator's own recall statistics |
| Australia: most common undeclared allergens | **milk, wheat/gluten, tree nuts** | 🥇 FSANZ |
| New Zealand, 2025: most frequent undeclared allergen | **milk — 9 recall events** | 🟡 trade press citing NZ data |
| USA, 2026-08-12 → 2026-11-04: FDA enforcement-report events naming a major allergen | **33**, of which **8** name a label/pack failure, 4 an ingredient carrier, 2 a positive test, **19 unstated** | 🔴 third-party tracker over FDA data, not FDA itself |
| Brazil: products carrying the mandatory statement for **all** allergens present (303 products for young children) | 🔴 **33.1%** | 🥇 peer-reviewed study |
| Share of all food recalls attributable to allergens | "approximately 26.2%–34%" | 🔴 uncited industry blog — **do not quote to a client** |
| UK FSA retail surveillance 2025–26 | PAL "only identified on receipt" in **14 instances** | 🟡 FSA programme report |

⚠️ **The honest framing for a proposal: this plane is not sized in licence revenue, it is sized in AVOIDED
RECALLS.** A single undeclared-allergen recall carries destruction, logistics, retailer penalties and
reputational cost; 197 of them in one mid-sized market over four years is the number that justifies a build.
🔴 **Do not aggregate the rows above into a global total — three of the seven are secondary or uncited, and
the US and Australian counts are over different windows and different denominators.**

**Retail-wide context gathered this pass, for the general KB rather than this plane** (all consultancy or
vendor forecasts, directional only): Deloitte reports **38%** of retailers using AI/genAI for demand planning
and forecasting; NRF cites Gartner that **40%** of enterprise applications will include task-specific AI
agents by end-2026; TCS puts autonomous decision-making at **24%**; Deloitte APAC estimates **~29%** of
organisations adopting agentic AI today rising to **~76%** within two years, and KPMG reports **38%** of APAC
consumers already using AI to shop; Adyen (via MBN) reports **42%** of Mexican consumers using AI assistants
when shopping, up from **15%** a year earlier; a Google Cloud / R/GA study finds **80%** of major LATAM
e-commerce platforms show critical deficiencies in technical performance and AI adoption; McKinsey and
EuroCommerce (survey of 36 retail executives, early 2026) conclude scaling — not experimentation — is now
European retail's binding constraint. **The EU AI Act's transparency provisions for AI-generated content
begin applying 2026-08-02**, which is the live horizontal clock over every agent in this KB.

## Regional-insert pointer — pass 47

The four pass-47 regional blocks sit **inside** the single `## Opportunities by region` anchor, at the end of
each region's own section:

| Region | Block | Line (at time of writing) | One-line finding |
|---|---|---|---|
| North America | `#### Allergen declaration — pass 47 (region: North America)` | 1988 | California SB 68 (2026-07-01) is the only clock on the plane that recruited code — and it recruited it within 8 days |
| EMEA | `#### Allergen declaration — pass 47 (region: EMEA)` | 4289 | Reg. 1169/2011 applicable 2014-12-13, twelve years to the day; the duty is discharged in a TYPESET |
| APAC | `#### Allergen declaration — pass 47 (region: APAC)` | 6494 | The mandatory vocabulary MOVES (Japan 7→8→9); VITAL/ED05 is the global threshold framework and has zero open implementations |
| LATAM | `#### Allergen declaration — pass 47 (region: LATAM)` | 8886 | Real law since 2016, zero repositories, and a peer-reviewed 33.1% compliance rate |

`region:` in every pass-47 file's frontmatter remains **Global**, matching the eight-file convention; the
per-region claims are located by the headings above, each verified by walking **up** to its `###` region
heading. **4/4 regions searched. 0 regional blocks outside the anchor.**

## Citability & gaps — pass 47 addendum

🔴 **`eur-lex.europa.eu` DOES NOT RESOLVE from this environment — ninth consecutive pass with no primary
regulator text (`G47-5`).** New this pass: 🔴 **`www.legislation.gov.uk` also does not resolve**, and it is the
host that actually served the Article 21 wording via search snippets. **On a plane whose central finding is
the exact statutory phrase "font, style or background colour", every quotation of it is therefore SECONDARY.**
One allow-listed host would convert this entire pass's EMEA section from secondary to primary.

**Named but NOT verified against a primary source — do not cite to a client without checking:**

| Item | Why it is uncertain |
|---|---|
| FSANZ PEAL stock-in-trade end date | 🔴 **Sources disagree: 2026-02-25 (Australian Government import notice) vs 2026-02-26 (Allergen Bureau, AIFS)** (`G47-1`) |
| India's allergen regime (FSSAI) | Not located in this pass's searches — **a gap, not an absence** (`G47-2`) |
| Later amendments to ANVISA RDC 26/2015 | Not checked (`G47-3`) |
| Commercial vendors (Trustwell, ESHA, FoodChain ID, Decernis, Ideagen, Access, Kafoodle, Nutritics, AllerCheck, Kitchen CUT) | Named from search summaries only; **no product page read** (`G47-4`) |
| Codex CCFL May 2026 outcome on ED05 | **No decision located** — the FSA needed a position *for* that meeting; whether the standard was adopted is unknown |
| Japan cashew-nut mandatory date (2026-04-01) | From a FARRP regulatory update, not the Consumer Affairs Agency text |
| Odoo's 65 `allergen` hits | 🔧 **Still unread, open since pass 33** (`G47-6`) |
| Brazilian VOD/streaming and EU audiovisual items | Not in scope this pass; see `media` pass 101 |

⚠️ **A self-caught error, recorded because the fleet's rule is to publish them.** I searched California's
statute from memory as **"AB 1799"**. 🔴 **It is SB 68.** The search returned the correct instrument and no
source mentioned AB 1799 — but had the wrong number returned a plausible-looking result, it would have been
published. **Never search a statute by a number recalled from memory; search the duty and let the corpus name
the instrument** (`R47-5`).

## Market size — pass 48 addendum

Figures gathered this pass, with provenance and reliability marked. ⚠️ **None is a primary statistic; all are
consultancy, trade-press or aggregator numbers, and several disagree with each other.**

| Figure | Value | Region | Reliability |
|---|---|---|---|
| AI-retail market | **USD 6.43 bn (2026)** | North America | market-research vendor |
| AI-retail market, alternative | **USD 5.90 bn (2026), 39.4% share** | North America | 🔴 lower-quality aggregator — treat cautiously |
| AI platforms as share of retail e-commerce | **1.5% / USD 20.9 bn (2026)** | North America (US) | research firm |
| Retail-media concentration | **89.5% of incremental 2026 spend** on two platforms | North America | research firm |
| AI opportunity for European retailers | **€240–320 bn** | EMEA | consultancy + trade body, June 2026 |
| Retailers using AI for autonomous decision-making | **24%** | Global/EMEA | single survey |
| Agentic-AI adoption now → within two years | **~29% → 76%** | APAC | consultancy, March 2026 |
| Consumers using AI to shop / open to buying via AI | **38% / 59%** | APAC | consultancy slide |
| Consumers using AI assistants when shopping | **42% (from 15% a year earlier)** | LATAM (Mexico) | payments-vendor retail report |
| Companies implementing GenAI → reporting measurable value | **38% → 23%** | LATAM | regional press citing vendor study |
| Major e-commerce platforms with critical technical/AI deficiencies | **80%** | LATAM | cloud-vendor + agency study |
| Retailers using AI/GenAI for demand planning | **38%** | Global | consultancy outlook |
| Enterprise applications including task-specific AI agents by end-2026 | **40%** | Global | analyst projection |

🔴 **Reliability note carried forward from the general-market searches: sources disagree on basic figures by
wide margins** (one agent framework was reported at both 155.3k and 110k stars in the same search).
**Never quote a star count or a market size from a listicle in a client deck without resolving it against
the primary source.**

## Regional-insert pointer — pass 48

The pass-48 regional analysis of the **cosmetic-safety plane** lives inside
`^## Opportunities by region$`, one block per region, appended at the end of each:

- **North America** — the only judgement limb on earth with no clock; its statutory phrase returns one
  aerospace repository; the statute's short name is a +14.2× noise overcount.
- **EMEA** — three limbs on one Regulation; the empty one is the confidential one; annex amendment applied
  2026-05-01 forces all three to be re-executed.
- **APAC** — the only region that **files** the assessment, still zero permissive code; and a repository
  named for the national regulatory KB that **exists and is empty**.
- **LATAM** — 🥇 the cleanest `R48-1` confirmation in the pass: one agency, 364 repositories, 101★ MIT, and
  **100% medicines / 0% cosmetics**, because one database is published and the other is not.

**Cross-regional result (`48-P8`, HIT): the judgement limb is empty in all four regions simultaneously** —
including the region with the most recent binding deadline and the region that requires the report to be
filed with the state.

## Citability & gaps — pass 48 addendum

**Citable without reservation** (verified in this pass by exit code and/or by reading licence bytes):

- The 16 permissive on-plane repositories, their stars, licences and dates — all existence-verified
  (31 × exit 0), licences read by bytes over a 13–17 path list, **0 false absences**.
- **Apache-2.0 canonical blob: 11,356 B raw / 8,641 B normalised / `sha256₁₂ ddacef491153`**, exact on
  **3/3 independent owners**.
- **MIT is NOT citable as a hash**: 13 specimens, 13 distinct hashes (`R48-2`). Cite SPDX id + specimen
  length + source repository only.
- The token censuses and their contamination rates: `INCI` 50,287 at **0/10 on-plane**; `INCI parser` 111 at
  **0/10**; `INCI cosmetic` 56 at **10/10**; `NOAEL` 19 with 4/10 given-name collisions.
- `ANVISA` = 364 repositories, permissive top tier, **zero cosmetics**.
- `"safety substantiation"` = 1 repository, aerospace. Three invented controls = 0.

**NOT citable — gaps, with what was searched:**

- 🔴 **`G48-1`** No primary regulator text. `eur-lex.europa.eu` and the Commission's health domain **do not
  resolve** from this environment — ninth consecutive pass. **All statutory wording in pass 48 is
  secondary.**
- ⚠️ **`G48-2`** LATAM resolution dates conflict (11 June vs 3 July 2026); one in-force date is
  secondary-sourced. **Do not cite resolution or article numbers for this region.**
- ⚠️ **`G48-3`** The APAC 2026-03 exemption draft is single-sourced and unverified against the regulator.
- ⚠️ **`G48-4`** The broader EU cosmetics reform package's adoption status is unconfirmed.
- 🔴 **`G48-5`** **The margin-of-safety acceptance threshold of 100 is a practitioner convention and does NOT
  appear in the Regulation's text.** Do not present it as a legal requirement.
- 🔴 **`G48-6`** Regional regulation coverage is uneven by measurement, not by assumption: **LATAM
  AI-specific retail rules — essentially nothing found** beyond general data-protection alignment; **APAC
  AI governance — found for one or two markets only**; **North America — fragmented and state-level, with
  federal action in flux**. A national-AI-law sweep for LATAM (Brazil, Mexico, Chile, Colombia) is the
  single highest-value missing input.
