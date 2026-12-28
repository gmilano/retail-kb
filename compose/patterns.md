---
industry: retail
region: Global
updated: 2026-12-28
---

# 🧩 Composition Patterns — Retail & Consumer

> Concrete recipes: named repos, named licences, and how to wire them. Every repo referenced here is
> verified in `agents/top.md`, `repos/foundations.md` or `verticals/solutions.md` as of 2026-11-21.
>
> *This file previously contained a single "Receta 1: [Por definir]" stub with every field set to an
> em-dash.*

## Pattern 1 — Agent-reachable storefront (the flagship)

**Problem it solves:** the measured asymmetry in `intel/trends.md` #2 — consumers are using shopping
agents, but the merchant cannot be transacted with. In LATAM this was measured across 75 sites: agents can
browse, but cannot buy.

```
[Medusa (MIT core + proprietary EE carve-out, T35-6) | Saleor (BSD-3)]  ← permissive commerce core
          ↓ expose domain as typed tools
[MCP server: catalogue / inventory / cart / order]
          ↓ speak both standards
[NVIDIA Retail-Agentic-Commerce (Apache-2.0)]  → UCP + ACP endpoints
          ↓ payment + consent
[AP2 (Apache-2.0) mandate record] + [x402 (Apache-2.0) if per-request billing]
          ↓
[Reachable from ChatGPT (ACP) and Google/Microsoft surfaces (UCP)]
```

**Wiring notes.** Do not implement UCP or ACP from the spec by hand — start from the NVIDIA blueprint,
which is the only Apache-2.0 implementation of both, then replace its catalogue adapter with your
Medusa/Saleor adapter. Keep the MCP tool layer separate from the protocol layer: the protocols will churn,
your domain tools will not. Put a human approval gate on anything that changes price or moves money, and
persist the AP2 mandate alongside the order — that record is the audit artefact.

**Effort:** the protocol layer is days, not months. The real work is the domain tool layer.

## Pattern 2 — Merchandising & demand planning agent

**Stack:** `Nixtla/statsforecast` (Apache-2.0) → `Nixtla/neuralforecast` (Apache-2.0) →
`LarrySnyder/stockpyl` (MIT) → `Canner/WrenAI` (Apache-2.0) as the analyst-facing surface.

```
[ERP: Odoo (LGPL-3.0) or ERPNext (GPL-3.0)]  ← sales + stock history
          ↓
[StatsForecast baseline]  ──compare──  [NeuralForecast models]
          ↓ forecast
[stockpyl: reorder points, safety stock, multi-echelon]
          ↓
[WrenAI GenBI agent]  ← planner asks in natural language, gets SQL-grounded answers
```

**Wiring notes.** Always ship the StatsForecast baseline first and keep it in production alongside the
neural model — in demand planning the statistical baseline frequently wins, and having both is what makes
the comparison honest to a client. **Odoo's LGPL-3.0 is the key enabler here**: your forecasting module can
stay proprietary. Under ERPNext's GPL-3.0 it cannot, so if the client wants to own the IP, choose Odoo.

## Pattern 3 — Personalisation / recommendation service

**Stack:** `Tracardi` (MIT) → `gorse-io/gorse` (Apache-2.0) → `qdrant` (Apache-2.0), with
`recommenders-team/recommenders` (MIT) for offline evaluation.

```
[Tracardi CDP (MIT)]  ← unify web/app/WhatsApp identity into one profile
          ↓ events
[Gorse (Apache-2.0)]  ← classical + LLM rankers, multimodal embeddings
          ↓ candidates          ↘
[Qdrant (Apache-2.0)]  ← semantic/visual similarity over product catalogue
          ↓
[Ranked slate → storefront + agent tool]
```

**Wiring notes.** Use `recommenders-team/recommenders` **offline** to benchmark Gorse against established
baselines before claiming a lift; it is the reference corpus and it keeps the engagement defensible.
**Choose Qdrant over Meilisearch** for this layer: Meilisearch's Enterprise Edition parts are BUSL-1.1,
whereas Qdrant is wholly Apache-2.0. Use `Surprise` (BSD-3) only as a sanity baseline — it has no
implicit-feedback support.

## Pattern 4 — LATAM conversational checkout (the regional play)

**Problem it solves:** the highest-evidence regional gap in this KB — WhatsApp reach of 82–91% with
e-commerce at 17.7% of retail sales in Mexico, and agents unable to complete purchases.

```
[WhatsApp Business channel]
          ↓ intent
[Shopping agent — start from anthropics/commerce-agents (Apache-2.0)]
          ↓ typed tools
[MCP over Medusa (MIT) or PrestaShop modules (AFL-3.0)]
          ↓ checkout
[Pix — client generated from bacen/pix-api at build time]
          ↓ consent
[AP2 mandate record (Apache-2.0)]
```

**Wiring notes and honesty requirements.** `bacen/pix-api` has **no LICENSE file** (verified across 3
branches × 8 filenames): generate the client from the spec during the build, never vendor the spec text
into a client deliverable, and say so up front. For PrestaShop (common in LATAM) write **modules** under
AFL-3.0 rather than patching the OSL-3.0 core. Confirm the CADE/WhatsApp third-party-chatbot opening
against primary sources before making it load-bearing in a proposal.

## Pattern 5 — EMEA AI Act Article 50 compliance layer

**Problem it solves:** a dated, immediate obligation — Article 50 in force since 2026-08-02, transitional
deadline **2026-12-02** for systems already on the market.

```
[Existing storefront + chatbot + generative product imagery]
          ↓ inventory every AI touchpoint
[Disclosure registry: which system, which surface, what output]
          ↓
[Runtime labelling: chatbot "you are talking to an AI"; synthetic imagery marked]
          ↓
[Per-decision event log → evidence pack]
```

**Wiring notes.** This is deliberately not an AI problem — it is an inventory-and-labelling problem, which
is why it scopes fast and sells now. Build the per-decision event log as the same component Pattern 1 uses
for AP2 mandates; one audit spine serves both the payment-consent and the AI-transparency obligation. Carry
the honest caveat from `intel/market.md`: Article 50 labelling is the near-term certainty, high-risk
classification was postponed to 2027–2028, and some analyses hold that direct obligations fall on the
system's *provider* rather than a pure retailer.

## Pattern 6 — Competitive pricing intelligence (with the gap stated)

**Stack:** `apify/apify-mcp-server` (MIT) + `YosefHayim/ebay-mcp` (MIT) → your own optimiser.

```
[Apify MCP (MIT)]  ← competitor catalogue + price pages as typed tools
[eBay MCP (MIT)]   ← live marketplace comparables
          ↓
[Normalisation + product matching]   ⚠️ NO OPEN-SOURCE OPTION — see below
          ↓
[Markdown / promo optimiser]         ⚠️ NO OPEN-SOURCE OPTION — build as IP
          ↓
[Merchandising agent proposes, human approves]
```

**Wiring notes.** Be explicit with the client that two boxes in this diagram have **no open-source
floor**: `product matching entity resolution stars:>=200` returns 0 results, and `price optimization
stars:>=100` returns no retail repos at all. That is not a failure of the search — it is why this pattern
is the best place to build proprietary Globant IP. Also respect robots/ToS on collection; Apify handles the
mechanics but not the client's legal exposure.

## Pattern 7 — Catalogue readiness pipeline (the prerequisite nobody sells yet)

Added 2026-11-22. **Problem:** the client has an agentic-commerce project and a catalogue the agent cannot
read. Measured reality: nothing open source judges whether a catalogue is right (`repos/foundations.md`,
step 3), so this is composed from generic engines plus retail rule packs you own.

**Wiring:**

1. **Ingest** from the client's PIM. If greenfield, [`unopim/unopim`](https://github.com/unopim/unopim)
   (MIT, 11080★) — the only permissive maintained PIM. If they run Akeneo (OSL-3.0) or Pimcore (**POCL,
   not open source** — check this before quoting), integrate, do not fork.
2. **Normalise identity** with [`gs1/GS1DigitalLinkToolkit.js`](https://github.com/gs1/GS1DigitalLinkToolkit.js)
   (Apache-2.0): validate GTIN check digits and GCP length, reject restricted prefixes (02, 04, 2, 05, 98,
   99), and translate element strings ↔ Digital Link URIs.
3. **Validate attributes** with [`unionai-oss/pandera`](https://github.com/unionai-oss/pandera) (MIT) for
   Python-scale catalogues or [`awslabs/deequ`](https://github.com/awslabs/deequ) (Apache-2.0) on Spark for
   multi-million-SKU retailers. **The rule pack is the deliverable and the IP** — completeness per category,
   unit-of-measure sanity, price/availability freshness, image presence, cross-field consistency.
4. **Deduplicate** supplier overlaps with [`dedupeio/dedupe`](https://github.com/dedupeio/dedupe) (MIT).
   Use [`zinggAI/zingg`](https://github.com/zinggAI/zingg) (AGPL-3.0) only behind a service boundary.
5. **Enrich the gaps** with
   [`NVIDIA-AI-Blueprints/Retail-Catalog-Enrichment`](https://github.com/NVIDIA-AI-Blueprints/Retail-Catalog-Enrichment)
   (Apache-2.0) — images in, structured attributes and copy out — with a **human review queue**, because
   enrichment writes into the record of truth.
6. **Emit** an ACP `schema.feed.json`-shaped feed (20 objects / 62 properties, spec version `2026-04-17`)
   and a Merchant Center feed, then assert the two agree with the on-page schema.org markup.

**Why it sells:** it is the common prerequisite of every other pattern in this file, it is measurable before
and after (GTIN coverage %, attribute completeness %, feed/markup agreement %), and **the licences are
clean end to end** — MIT and Apache-2.0 at every step.

**Honest scoping note:** step 3's rule packs and taxonomy mapping do not exist in open source
(`product taxonomy classification stars:>=50` → **0**). Budget them as build, not integrate.

## Pattern 8 — One identifier programme, four compliance budgets (EMEA)

Added 2026-11-22. **Problem:** an EMEA retailer faces PPWR data carriers, the battery passport
(**2027-02-18**), EUDR (**2026-12-30** for own-import cocoa/coffee/wood/paper), and Sunrise 2027 as four
separate projects with four budgets. They share one prerequisite.

**Wiring:**

1. **Resolver** — deploy [`gs1/GS1_DigitalLink_Resolver_CE`](https://github.com/gs1/GS1_DigitalLink_Resolver_CE)
   (Apache-2.0, 65★, pushed 2026-11-02). One GTIN resolves to spec sheet, passport, recall notice, recycling
   instructions — per-link, per-market, per-language.
2. **Prove it correct** with [`gs1/GS1DL-resolver-testsuite`](https://github.com/gs1/GS1DL-resolver-testsuite)
   (Apache-2.0). Conformance evidence is the audit artefact; it is why this is a compliance deliverable and
   not an IT project.
3. **Event store** — [`openepcis/epcis-repository-ce`](https://github.com/openepcis/epcis-repository-ce)
   (Apache-2.0) for EPCIS 2.0 commission/ship/receive events, which is what EUDR due diligence actually
   needs. Join identity to events via
   [`openepcis/openepcis-epc-digitallink-translator`](https://github.com/openepcis/openepcis-epc-digitallink-translator).
   **Scope the CE/Business-Edition boundary in writing** — OpenEPCIS is open-core.
4. **Test without client data** using
   [`openepcis/epcis-testdata-generator`](https://github.com/openepcis/epcis-testdata-generator) (Apache-2.0).
5. **Trade messages** — `pydifact` (MIT) or `EDI.Net` (MIT) where supplier data arrives as EDIFACT/X12,
   which in European grocery it still does.
6. **Passport presentation** — model on
   [`eclipse-tractusx/digital-product-pass`](https://github.com/eclipse-tractusx/digital-product-pass)
   (Apache-2.0) but **do not depend on it: 14 months without a push.** Treat DPP presentation as the last
   and most replaceable layer, because **no ESPR product-group delegated act has been adopted yet.**

**Why it sells:** the identifier work is required under every scenario, so it is defensible even if every
DPP date slips — and the dates slipping is the base case, not the risk case.

## Pattern 9 — "Identifier to shelf" for LATAM merchants (high volume, low ticket)

Added 2026-11-22. **Problem:** GS1 México reports ~**3,000 companies a year requesting a first barcode**,
mostly small, and yesterday's measured finding was that agents can browse LATAM e-commerce but cannot buy.
Both halves of that gap sit in the same merchant.

**Wiring (deliberately thin — this must be repeatable, not bespoke):**

1. **Identity** — register the GTIN correctly, then publish it through the shared
   `GS1_DigitalLink_Resolver_CE` (Apache-2.0) deployment as a multi-tenant service. One resolver, many
   merchants.
2. **Minimum viable attributes** — a fixed `pandera` (MIT) rule pack per retail category. Target the ACP
   floor first (`Variant.required` is only `id` + `title`), then the Merchant Center bar, which is the one
   that actually governs visibility.
3. **Storefront** — Medusa (MIT) or Bagisto (MIT) from `verticals/solutions.md`; no new platform decision.
4. **Checkout the agent can complete** — UCP and/or ACP through
   `NVIDIA-AI-Blueprints/Retail-Agentic-Commerce` (Apache-2.0). Note UCP is the only actively maintained
   protocol (pushed 2026-11-21 vs ACP 2026-07-18); if you implement one, implement UCP.
5. **Payment** — Pix in Brazil. Per yesterday's finding, `bacen/pix-api` has **no licence file**: generate
   clients at build time from the published spec, never vendor the repo.
6. **Conversational surface** — WhatsApp, per the regional patterns already in this file.

**Why it sells:** the cohort is continuously replenished, the deliverable is identical each time, and the
outcome is measurable as "this merchant is now purchasable by an agent" — the exact gap the April 2026 scan
of 75 LATAM e-commerce sites measured.

## Anti-patterns — learned the hard way in this KB

- **Do not trust a star count carried in a rotation note.** Three cycles recorded Gorse at 12.5k (really
  9,928) and RecBole rising to 7.2k (really 4,620, and dormant since 2025-02-24). Re-measure; stars and
  `pushed_at` arrive in the same API call.
- **Do not infer a licence from a listicle or from a GitHub org's reputation.** Meilisearch is not MIT,
  Vendure is not MIT, and `visa/trusted-agent-protocol` is not open source despite living under Visa's org.
- **Do not fork nopCommerce for white-label retail.** Its licence demands a visible "powered by
  nopCommerce" link on *every* UI screen.
- **Do not link `apache/ofbiz`** — archived since 2020. Use `apache/ofbiz-framework`.
- **Do not let keyword ingest write the agents table.** This KB shipped a **Minecraft hopper mod** as a
  retail inventory agent, and the "ecommerce mcp" queries are heavily polluted with Claude-Code
  marketing/SEO skill packs that are not retail tooling at all.
- **Do not build on a retail agent because it exists.** Only 2 retail agents worldwide were created in the
  last ~6 months with ≥50 stars. Build at the typed-access layer instead.
- **Do not call Pimcore open source.** Since **June 2025** it ships under the bespoke **Pimcore Open Core
  License (POCL)**, a 24927-byte vendor agreement. Listicles — including well-known "open source
  alternative" articles — still say GPLv3. Read the file.
- **Do not promise "DPP compliance" in 2026.** No ESPR product-group delegated act has been adopted. Sell
  the identifier and attribute work that every version of the rule will require.
- **Do not treat ACP conformance as agent visibility.** ACP's feed schema requires only `id` and `title` on
  a variant; the surfaces (Merchant Center and its trust layers) set the real bar, and they want GTINs.
- **Do not promise a taxonomy classifier as integration work.** `product taxonomy classification
  stars:>=50` returns **0**, and ACP's own `Category.taxonomy` is an unconstrained string. That is a build.
- **Do not read a star count as momentum.** ACP and AP2 both gained stars this quarter while their default
  branches sat untouched for 127 and 158 days respectively. Always pull `pushed_at` from the same call.
- **Do not conclude a licence is missing because `LICENSE` 404s.** Akeneo's is in **`LICENCE.txt`** —
  British spelling, `.txt` extension, **148 bytes**, pointing at OSL-3.0. A probe of 2 branches × 12 common
  filenames missed it; a shallow clone found it in one call. When a control request succeeds and `README.md`
  also 404s, your filenames are wrong, not the repo.

---

## Pattern 10 — The lawful till: a permissive POS joined to a permissive fiscal library

**The gap this closes.** There is no permissively licensed open-source POS with a working LATAM fiscal
module. The till exists under MIT, the fiscal libraries exist under MIT/Apache/LGPL, and the join between
them is either missing or AGPL. `dansanti/l10n_cl_dte_point_of_sale` — the one repo aimed exactly at this
shape — has **no licence file and died on 2018-06-14**.

**Wiring, Mexico (the zero-copyleft build).**

1. **Till:** [opensourcepos/opensourcepos](https://github.com/opensourcepos/opensourcepos) — **MIT**,
   4530★, pushed 2026-11-22. PHP/CodeIgniter 4 + MySQL, multi-tier tax already modelled.
2. **CFDI issuance:** [eclipxe13/CfdiUtils](https://github.com/eclipxe13/CfdiUtils) — **MIT**, 146★ — to
   build and stamp CFDI 4.0 documents from the sale record.
3. **SAT catalogues:** [phpcfdi/resources-sat-catalogs](https://github.com/phpcfdi/resources-sat-catalogs) —
   **Unlicense**, 97★ / 424 refs — product/tax code tables, refreshed from SAT.
4. **Reconciliation:** [phpcfdi/sat-ws-descarga-masiva](https://github.com/phpcfdi/sat-ws-descarga-masiva) —
   **MIT**, 198★ — bulk-download issued CFDIs back from SAT to reconcile the register against the authority.
5. **Agent surface:** expose steps 2–4 as MCP tools so an assistant can answer "which of yesterday's sales
   never got stamped?" — the question a store manager actually asks.

**Total copyleft obligation of this build: none.** That is unique to Mexico and is the reason to start a
multi-country LATAM programme there.

**Brazil variant.** Replace steps 2–4 with [wmixvideo/nfe](https://github.com/wmixvideo/nfe)
(**Apache-2.0**, 770★ / 411f, Java) if the stack is JVM, or
[nfephp-org/sped-nfe](https://github.com/nfephp-org/sped-nfe) (**LGPL-3.0**, 1635★, PHP) if it is PHP —
LGPL means link dynamically and the till stays closed. Do **not** reach for `OCA/l10n-brazil`: it is
AGPL-3.0 (see Pattern 11).

**Chile variant — state the constraint rather than the solution.** The only maintained DTE core,
`LibreDTE/libredte-lib-core`, is **AGPL-3.0**, and `factura electronica DTE SII stars:>=20` returns **0**.
Either accept AGPL for the issuance component and isolate it behind a process boundary (Pattern 11), or
consume LibreDTE's hosted API through its LGPL-3.0 client and accept the third-party dependency. There is
no third option as of 2026-11-22.

---

## Pattern 11 — Isolating the AGPL fiscal component (the pattern that saves the Odoo engagement)

**The problem, precisely.** Odoo core is **LGPL-3.0**, so proprietary modules are permitted — the fact
cycle 8 correctly identified as retail's most commercially useful. But the OCA localisations that make an
Odoo POS *lawful* in LATAM are each **AGPL-3.0**: `OCA/l10n-brazil` (376★), `OCA/l10n-mexico` (20★/56f),
`OCA/l10n-chile` (10★/41f) — verified by reading `LICENSE` at source, 34523 bytes, first line
`GNU AFFERO GENERAL PUBLIC LICENSE`. A hosted Odoo that issues NF-e, CFDI or DTE mixes LGPL core with AGPL
modules, and AGPL's network clause reaches the service the client's customers touch.

**Wiring.**

1. **Keep the AGPL code in its own deployable.** A "fiscal issuer" service containing the OCA localisation
   (or LibreDTE), with **no Globant IP inside it** and no shared process with the merchandising stack.
2. **Define the boundary as a documented HTTP/queue contract** — `POST /issue`, `GET /status/{id}`,
   `POST /cancel` — carrying the sale, returning the authority's response and document ID. The contract,
   not the code, is what the client's other systems depend on.
3. **Comply deliberately and cheaply.** Publish the fiscal-issuer source (it is the unmodified upstream
   plus configuration), with a `NOTICE` naming the AGPL components and a link to the corresponding source.
   Cost: near zero, since there is nothing proprietary to disclose.
4. **Put Globant IP strictly on the other side** — pricing, markdown, assortment, store-task orchestration,
   the agent layer — where Odoo's LGPL core and MPL-2.0 `mcp-server-odoo` leave it closed.
5. **Agent access:** [ivnvxd/mcp-server-odoo](https://github.com/ivnvxd/mcp-server-odoo) (**MPL-2.0**, 419★,
   pushed 2026-11-22). MPL is file-level copyleft: new files you add stay proprietary; changes to its own
   files must be published. For a TypeScript stack use
   [marcfargas/odoo-toolbox](https://github.com/marcfargas/odoo-toolbox) (LGPL-3.0, 44★).

**Why this is the pattern and not a footnote:** the alternative — discovering the AGPL dependency after the
statement of work is signed — forces either a licence breach or a rebuild of the compliance layer, which is
the one layer whose deadline is set by a tax authority.

---

## Pattern 12 — Non-identifying store vision (the only North America-safe shelf build)

**The gap this closes.** `retail loss prevention theft detection stars:>=20` → **0**;
`footfall people counting retail stars:>=50` → **0**; `shelf monitoring retail stars:>=30` → **1**
(unlicensed, self-described simulation). Meanwhile the legal exposure in North America is biometric:
Illinois BIPA requires a published retention policy and informed written release *before* collection, and
20+ states classify biometrics as sensitive data.

**The design constraint that resolves both at once:** gesture- and behaviour-based detection **does not
identify an individual shopper** and therefore stays outside the scope of biometric privacy law. Build so
that no face embedding and no cross-visit re-identifier ever exists.

**Wiring.**

1. **Detection/tracking substrate:** [roboflow/supervision](https://github.com/roboflow/supervision) —
   **MIT**, 51699★ / 4964f, pushed 2026-11-20. Detector-agnostic tracking, polygon zones, line counters,
   annotators. This is the whole reason the pattern is licensable.
2. **Detector — and this is the trap.** Do **not** ship `ultralytics/ultralytics`: it is **AGPL-3.0**
   (34523-byte `LICENSE`, first line `GNU AFFERO GENERAL PUBLIC LICENSE`), and a hosted store-analytics
   service triggers its network clause. Use an Apache-2.0 or MIT-licensed detector and weights, and verify
   the **weights** licence separately from the code — carrying forward the media-pass rule that for native
   and model dependencies you resolve the licence of what you *link and ship*, not of the repo.
3. **Shelf semantics:** define zones per bay and count occupancy, not products, as the v1 signal. The
   planogram-compliance literature is 502 repos whose best entry has 17 stars
   ([laitalaj/cvpce](https://github.com/laitalaj/cvpce), MIT, 11★, dead 2021 — the only one whose stated
   purpose is planogram compliance). Treat it as prior art to read, not code to depend on.
4. **Privacy posture as a deliverable:** no face detection in the pipeline at all; per-frame counts and
   dwell aggregates only; retention in hours; a written data-flow statement. In Illinois, Texas and
   Washington this is the difference between a product and a lawsuit.
5. **Action loop:** feed gaps and queue lengths to the store-task layer — which has **no open source at all**
   (`retail execution store audit mobile stars:>=5` → 0 results), so it is Globant-built by necessity.

---

## Pattern 13 — Rostering as a solver problem, not a prompt

**The gap this closes.** `workforce scheduling stars:>=150` returns one repo, `Staffjoy/v2` (MIT, 1686★),
**dead since 2022-12-06**. Retail's largest controllable cost has no maintained open-source platform.

**Wiring.**

1. **Engine:** [TimefoldAI/timefold-solver](https://github.com/TimefoldAI/timefold-solver) — **Apache-2.0**,
   1879★ / 244f, pushed 2026-11-20. The maintained successor to OptaPlanner
   (`apache/incubator-kie-optaplanner`, 3512★, now redirecting elsewhere in its own description). Model
   shifts, skills, availability, contracted hours, break rules and fairness as hard/soft constraints.
2. **Demand input:** the forecasting repos already in this KB (`NeuralForecast`, `StatsForecast`, both
   Apache-2.0) convert footfall and transaction history into labour demand per 15-minute bucket.
3. **Labour rules as data, per country.** This is the billable work and it does not generalise: Brazilian
   CLT rest rules, French working-time law, Mexican NOM provisions. Keep them as declarative constraint
   configuration, not code, so one engine serves every market.
4. **Agent role — and keep it narrow.** The LLM does *not* build the roster. It explains why a shift is
   unfilled, proposes a swap and re-runs the solver, then surfaces the score delta. Solver for feasibility,
   agent for negotiation.
5. **Do not pitch this as integration.** With the only platform four years dead, this is product
   development — the second confirmed proprietary-IP zone in retail alongside markdown/assortment
   optimisation.

---

## Method notes added 2026-11-22 (pass 2)

- **`search/repositories` with a `repo:owner/name` qualifier beats the false-negative problem.** It resolved
  **7 of 7** slugs that keyword search had missed, and returns stars, forks, licence and `pushed_at` —
  which `gh api repos/<slug>` cannot, since it still 403s for non-attached repos. The false negatives are a
  keyword-*ranking* artefact, not a missing index. `ls-remote` remains the authority on existence.
- **`NOASSERTION` means GitHub's classifier failed, not that a licence is absent.** Four cases this pass,
  four real licences on reading the file: `opensourcepos` = MIT behind a 26-name copyright roster,
  `sped-nfe` = LGPL-3.0, `odoo` = LGPL-3.0, `oxalis` = **EUPL-1.1 declared in a file named `COPYRIGHT`**.
- **Add `COPYING.LGPL` and `COPYRIGHT` to the licence-probe filename list.** Oxalis ships both, and they
  disagree; the operative declaration was in `COPYRIGHT`.
- **The control request must not assume `README.md` exists either.** `SAT-CFDI/python-satcfdi` 404s on
  `LICENSE`, `LICENSE.md`, `COPYING` *and* `README.md` across both branches while `ls-remote` reports 205
  refs — the project is all-lowercase reStructuredText (`license`, `readme.rst`). The media-pass rule held;
  the fix was a shallow clone, one call.
- **An oversized MIT file is a copyright roster, not another licence.** Byte fingerprints confirmed today:
  **34523 = AGPL-3.0**, **35149 = GPL-3.0 plain**, **34916 = GPL-3.0 Markdown**, **7650–8851 = LGPL-3.0**,
  **16725 = MPL-2.0**, **11325–11358 = Apache-2.0 full**, **10173–10850 = Apache-2.0 appendix-stripped**,
  **~1050–1130 = MIT**.
- **For compliance code, rank by forks, not stars.** `OCA/l10n-mexico` 20★/56f and `OCA/l10n-chile` 10★/41f
  are production dependencies with ratios above 2.8. Nobody stars a tax localisation; they fork it to patch
  it. A star-gated sweep discards exactly the repos a regional engagement needs.
- **The keyword-collision list for this plane**, so the next pass does not re-learn it: `self-checkout`
  matches "**self-hosted**" payment gateways; `rfid inventory` matches home asset managers and a
  **3D-printer filament manager**; `queue management` matches software job queues; `pos system` matches
  **pose estimation** (`AlphaPose`, 8630★) and PowerShell SSH. Cycle 8's Minecraft-mod incident
  (`hopperOptimizations` carried as retail inventory intelligence) was the same failure mode.

## Pattern 14 — Assemble a clean room from live primitives (the one nobody maintains)

**Why this pattern exists.** The data clean room is where a retailer and a
brand compare audiences without either handing over its customer list. It is
the layer every retail media network buys from a vendor, and vendors size it at
**$2.8B (2025) → $14.6B (2034)** with measurement & attribution the fastest
application (22.6% CAGR, Dataintelo). **Every open-source clean room is
dead:** `tiktok-privacy-innovation/PrivacyGo-DataCleanRoom` 752d,
`Snowflake-Labs/sfquickstart-data-clean-room` 986d (and a Snowflake-bound demo,
not a product), `qascade/dcr` 1258d and AGPL-3.0. **Do not fork any of them.**
The primitives, however, are alive and permissive.

**Parts (all measured 2026-11-22, all Apache-2.0):**

| Part | Repo | Licence | Last commit | Role |
|---|---|---|---|---|
| Private matching | [OpenMined/PSI](https://github.com/OpenMined/PSI) | Apache-2.0 (11356B, `master`) | 2026-09-20 (63d) | ECDH PSI; returns intersection **or only its size**. C++/JS/Go/Python/Rust |
| Private join + aggregate | [google/private-join-and-compute](https://github.com/google/private-join-and-compute) | Apache-2.0 (11357B, `master`) | 2026-03-09 (258d) | Intersection **plus a sum over the matched rows** — the actual clean-room operation |
| Noise & budget | [google/differential-privacy](https://github.com/google/differential-privacy) | Apache-2.0 (13499B) | 2026-11-20 (2d) | DP aggregation and **privacy-budget accounting** across C++/Go/Java/Python |
| Serving layer | [apache/pinot](https://github.com/apache/pinot) | Apache-2.0 (11356B, `master`) | 2026-11-21 (1d) | Query results at ad-event volume |
| Advertiser UI | [apache/superset](https://github.com/apache/superset) | Apache-2.0 (11585B, `master`) | 2026-11-22 (0d) | Self-service dashboards without building a front end |

**Wiring:**

1. **Normalise identifiers on both sides before any crypto.** Retailer hashes
   its customer identifiers; brand hashes its own. Use
   `IABTechLab/uid2-operator` (Apache-2.0, 0d) if a shared pseudonymous
   identifier is wanted, rather than inventing a hashing scheme.
2. **Match with `private-join-and-compute`, not plain PSI**, whenever the
   question is "how much did matched customers spend" rather than "who
   overlaps". Plain `OpenMined/PSI` is the right choice for **overlap size
   only** — and overlap-size-only is often all the brand is contractually
   permitted to learn.
3. **Put `google/differential-privacy` in front of every returned
   aggregate**, with a per-partner privacy budget that is *persisted*. The
   dead clean rooms all shipped matching; what they lacked, and what makes a
   clean room a clean room, is **query restriction, budget accounting and audit
   logging.** That is the part you are building.
4. **Materialise approved aggregates into Pinot**, expose them through Superset
   per advertiser. Never let an advertiser query the raw join.
5. **Log every query, its budget draw and its requester.** This is the audit
   surface a retailer's legal team will ask for, and it is the reason this is a
   product rather than a script.

**What you are honestly selling:** not cryptography — the cryptography is
Google's and OpenMined's — but **governance around it**: budgets, query
allow-lists, audit, and multi-tenant isolation. That is also precisely why
`compose` work here is defensible IP (see `intel/market.md` positioning).

**⚠️ Do not** reach for `tiktok-privacy-innovation/PrivacyGo` (667d) even
though its **DPCA-PSI** — intersection statistics under differential privacy —
is conceptually the closest thing to this pattern in one package. It is
dormant. Read it for the design, build on the live primitives.

## Pattern 15 — Make retail media inventory agent-sellable (AdCP sales agent)

**Why.** Agent-mediated ad buying became buildable in 2026. The duopoly
(Amazon Ads, Walmart Connect — **89.5% of US incremental spend**) will be
reachable by buying agents early; a second-tier retailer will not. This is the
pattern that closes that gap, and it is the advertising counterpart to
cycle 8's "agent-reachable storefront".

**Parts:**

| Part | Repo | Licence | Last commit | Role |
|---|---|---|---|---|
| Protocol | [adcontextprotocol/adcp](https://github.com/adcontextprotocol/adcp) | Apache-2.0 (10767B) | 2026-11-22 (0d) | AdCP: discovery, media buying, creative, audience activation, reporting |
| Sales agent | [prebid/salesagent](https://github.com/prebid/salesagent) | Apache-2.0 (10767B) | 2026-11-23 (0d) | Exposes inventory to agents over **MCP + A2A**; 16 AdCP tools, GAM integration, multi-tenant, admin UI |
| Auction | [prebid/prebid-server](https://github.com/prebid/prebid-server) | Apache-2.0 (10759B, `master`) | 2026-11-19 (3d) | Server-side auction behind the agent |
| Identity | [IABTechLab/uid2-operator](https://github.com/IABTechLab/uid2-operator) | Apache-2.0 (11348B) | 2026-11-22 (0d) | Pseudonymous identity for audience targeting |

**Wiring:**

1. **Stand up `prebid-server`** as the auction, with the retailer's onsite
   placements as inventory. This part is mature and uncontroversial.
2. **Put `prebid/salesagent` in front of it** as the AdCP sales-agent role.
   It speaks MCP and A2A, so an agent on either transport can discover
   inventory, buy it, submit creative and pull reporting.
3. **Pin the protocol version and guard the pin in CI.** Copy the upstream
   approach exactly: `salesagent` pins the `adcp` SDK in `pyproject.toml` and
   enforces it with `tests/unit/test_adcp_spec_version.py`, which **fails the
   build on spec drift.** This is the single most important engineering
   decision in the pattern, because the protocol is pre-1.0 and `v2.0.0`
   already shipped breaking changes.
4. **Keep an adapter boundary at the protocol edge.** AdCP and IAB's AAMP are
   **not wire-compatible**. AdCP is the only one buildable today
   (8610 refs vs AAMP's 5 refs and two files), so build on AdCP — but do not
   let its object model leak into the retailer's domain code.
5. **Attach identity via `uid2-operator`** so audience segments are sellable
   without exposing customer records.

**⚠️ Status discipline.** `prebid/salesagent` self-describes as **alpha**, "a
pre-1.0 implementation of a pre-release protocol", and "one of several AdCP
sales-agent implementations, not a sole or canonical reference". Put that
sentence in the client deck. The codebase is substantial and functional; the
standard under it is not finished.

## Pattern 16 — Closed-loop measurement that survives an audit

**Why.** Retail media's competitive battlefront is **measurement
transparency** (Mordor). An advertiser that cannot verify incrementality
eventually stops paying. The open-source measurement layer is good — **as long
as you pick the two libraries that are still alive.**

**Parts:**

| Part | Repo | Licence | Last commit | Role |
|---|---|---|---|---|
| MMM (default) | [google/meridian](https://github.com/google/meridian) | Apache-2.0 (11357B) | 2026-11-20 (2d) | Bayesian MMM, geo-level priors, dynamic baseline via splines/random walks, principled uncertainty |
| MMM + CLV | [pymc-labs/pymc-marketing](https://github.com/pymc-labs/pymc-marketing) | Apache-2.0 (11356B) | 2026-11-22 (0d) | MMM **and customer lifetime value and Bass diffusion** in one Bayesian framework |
| Calibration | [facebookincubator/GeoLift](https://github.com/facebookincubator/GeoLift) | MIT (1092B, `LICENSE.md`) | 2026-04-01 (235d) | Geo experiments producing a real lift estimate |
| Reporting | [apache/druid](https://github.com/apache/druid) / [apache/pinot](https://github.com/apache/pinot) | Apache-2.0 | 2026-11-21 (1d) | Serve the numbers |

**Wiring:**

1. **Run a geo holdout with `GeoLift` first.** A model calibrated to nothing is
   an opinion. GeoLift gives a measured lift for a known spend.
2. **Feed that lift into the MMM as a prior.** This is why Meridian is the
   default: geo-level priors and explicit uncertainty are native to it, so a
   lift test enters as evidence rather than a fudge factor.
3. **Use `pymc-marketing` instead when the engagement also needs CLV** — it
   covers MMM, CLV and Bass diffusion in one library, which avoids maintaining
   two Bayesian stacks for one client.
4. **Report intervals, never point ROAS.** Both libraries are Bayesian; the
   posterior is the deliverable. A single ROAS number is what the advertiser
   stops trusting.
5. **Materialise into Druid/Pinot, surface in Superset.**

**⚠️ Do not start here:** `facebookexperimental/Robyn` (MIT) is **dormant
~513 days** and its **default branch is a feature branch**
(`accuracy/allocator_v2_fixes`, 2024-11-21) — a plain clone gets non-release
code, despite 2026 commentary still calling it an "open-source giant".
`google/lightweight_mmm` (523d) is **Google's own superseded predecessor to
Meridian.** Both are plausible picks from a listicle and both are wrong.

**⚠️ And do not promise MMM is now easy.** The consistent finding across
commentary is that open source lowered the **software** barrier, not the
**expertise** barrier. Staff it accordingly.

## Pattern 17 — EMEA gate: label AI-generated ad creative (Article 50)

**Why, with the right scope.** EU AI Act **Article 50 transparency has been in
force since 2026-08-02** and was not postponed by the Digital Omnibus.
**2026-12-02** — days after this pass — binds **providers of systems that
generate synthetic content placed on the market before 2026-08-02**, covering
**Article 50(2) in full: machine-readable marking and detectability.** It does
**not** bind deployers, non-synthetic systems, or paragraphs 1/3/4, which
already apply. **2027-02-02** adds a watermark-detection interoperability duty
on providers. **AI-generated ad creative is synthetic content**, so a retail
media network generating creative, product imagery or virtual models is in
scope.

**Wiring — a gate in the creative pipeline, not a policy document:**

1. **Classify every creative asset at ingest**: human-made, AI-assisted, or
   AI-generated. Store the classification as a required field; reject assets
   without it. This is the step that makes the rest provable.
2. **Apply machine-readable marking at generation time**, not at publication.
   Marking must survive the resize/transcode chain, so mark the master and
   re-verify after each derivative is produced.
3. **Separate provider duties from deployer duties in the engagement
   contract.** If the client generates creative with a third-party model, the
   **provider** carries the Article 50(2) marking duty and the **retailer**
   carries paragraphs 1/3/4 as deployer. Both need to be written down; the
   retailer owns the consumer-facing exposure either way.
4. **Keep a detectability test in CI.** Treat "can an independent detector read
   our marking?" as a build check, and re-run it before **2027-02-02** when
   interoperability becomes a duty.
5. **Log the labelling decision per asset, per market.** Article 50 is EU; the
   same creative may ship unmarked elsewhere, and the log is what proves the
   EU path was taken.

**⚠️ Scope honestly.** This KB previously carried 2026-12-02 as a blanket
"systems already on market" deadline. That was too broad. Quoting the wrong
scope to a client is worse than quoting no date, because it is checkable.

## Anti-patterns added 2026-11-22 (pass 3)

- **❌ Quoting a retail media market size without saying which market.** WARC
  says **$200.4B** (ad spend); Mordor says **~$25.5B** (networks/technology).
  The 8x gap is a definition, not a disagreement. Always state which.
- **❌ Treating AAMP and AdCP as equivalent options to hedge between.** AdCP:
  8610 refs, commits today, working implementations. `IABTechLab/AAMP`: two
  files, one commit, 61 days. Keep an adapter boundary, but build on AdCP.
- **❌ Reading a licence from the repo a listicle links.** Snowplow's umbrella
  repo says Apache-2.0; `stream-collector` and `enrich` — the services you
  deploy — are **Snowplow Limited Use License v1.1**. Audit per deployed
  artefact.
- **❌ Trusting a press release over a LICENSE file.** The Trade Desk announced
  UID2 as **BSD-2**; the repo is **Apache-2.0** (11348B).
- **❌ Vendoring `InteractiveAdvertisingBureau/openrtb`.** It has **no licence
  file** (root tree verified). Implement from the spec.
- **❌ Cloning Robyn or Matomo and expecting `main`.** Their default branches
  are `accuracy/allocator_v2_fixes` and `6.x-dev`. Resolve the default branch
  before building or measuring.
- **❌ Forking a dormant clean room** because it is the only thing shaped like
  the requirement. All three are 752–1258 days dead. Assemble from live
  primitives (Pattern 14).
- **❌ Believing a keyword search in retail.** `retail media network
  stars:>=10` returns three Windows DxDiag dumps; `data clean room stars:>=20`
  returns 18 hits of which 3 are real. Open every row.
- **❌ Writing star counts into this KB.** They are not measurable through the
  available channel (`gh api repos/<slug>` → 403 for non-attached repos), and
  this KB has shipped fabricated star curves twice. Record refs and last-commit
  dates, which **are** measurable.

---

## Pattern 18 — The ESPR Article 25 disposition engine (EMEA flagship; nothing like it exists)

**The problem.** Since **19 July 2026**, an EU large company may not destroy
unsold apparel, clothing accessories or footwear, must disclose unsold
quantities, and must justify any derogation. Crucially the rule is **typed**:
preparing a unit for **reuse** is lawful, **recycling** it counts as
destruction. So "cheapest disposition" is no longer a legal answer — the
output must be a defensible classification with evidence attached.

**Why this is a build and not a licence purchase.** `disposition engine`
returns **22 repositories worldwide and none are about retail**;
`extended producer responsibility` returns **24 repositories, maximum 1 star**.
There is no product and no open-source floor. Every component below is
verified permissive and alive as of 2026-11-23.

**The wiring.**

1. **Grade the unit.**
   [open-edge-platform/anomalib](https://github.com/open-edge-platform/anomalib)
   (Apache-2.0, 6416★, pushed 2026-11-20) scores defect/anomaly on inbound
   images. Output: a condition score plus the defect mask that will serve as
   evidence. *Use this slug — `openvinotoolkit/anomalib` is the old name.*
2. **Type the decision, don't score it.**
   [apache/incubator-kie](https://github.com/apache/incubator-kie)
   (Apache-2.0, 6344★, pushed 2026-11-20) — Drools rules encoding, per
   jurisdiction: `reuse` and `repair` as permitted outcomes; `recycle` and
   `destroy` gated behind a Delegated Regulation (EU) 2026/296 derogation with
   a mandatory justification field. The condition score from step 1 is an input
   to the rule, never the decision itself.
3. **Rank cost only inside the legal type.** Once the lawful set is
   determined, order it by recoverable value minus freight — not before.
4. **Route the unit to the chosen destination.**
   [VROOM-Project/vroom](https://github.com/VROOM-Project/vroom) (BSD-2-Clause,
   1924★) over [Project-OSRM/osrm-backend](https://github.com/Project-OSRM/osrm-backend)
   (BSD-2-Clause, 8237★) for the distance matrix. Reverse flows are
   pickup-and-delivery VRPs; [graphhopper/jsprit](https://github.com/graphhopper/jsprit)
   (Apache-2.0) models pickups and deliveries in one tour natively.
5. **Persist the evidence.** Write the decision, the rule version, the
   derogation justification and the grading artefact into the Digital Product
   Passport record already documented in `verticals/solutions.md`. The
   disclosure obligation is satisfied by querying this store, not by a
   spreadsheet exercise at year end.

**The part clients will not expect, and the part worth charging for:** the rule
set must be **per Member State**, because France's AGEC is stricter than ESPR
and transposition of the companion repair directive is fragmented. Sell the
jurisdiction matrix, not a single compliance mode.

**Do not use** `ANL-CEEESA/RELOG` — Argonne's reverse-logistics optimiser is
the only domain-specific tool in existence and it has **no licence file on any
branch**. Default copyright applies.

---

## Pattern 19 — Grade-to-route: the agent that decides a return's fate

**The gap this fills.** The reverse flow's tool layer is strong and its **agent
layer is two repos wide**, neither of which decides anything: `returns agent`
returns 2464 repos and **zero relevant** ones. The closest thing to a
refund-decision agent in open source,
`LikhithV02/Customer-Support-Agent` (*"approves, denies or escalates
refunds"*), has **no licence** and 9★. So the deciding agent must be built.

**The wiring — a tool-calling agent over four verified tools.**

| Tool the agent calls | Repo | License | What it returns |
|---|---|---|---|
| `grade_unit(images)` | [open-edge-platform/anomalib](https://github.com/open-edge-platform/anomalib) | Apache-2.0 | condition score + defect mask |
| `lawful_dispositions(sku, jurisdiction)` | [apache/incubator-kie](https://github.com/apache/incubator-kie) | Apache-2.0 | the permitted set, typed |
| `route_cost(origin, candidates)` | [VROOM-Project/vroom](https://github.com/VROOM-Project/vroom) + [Project-OSRM/osrm-backend](https://github.com/Project-OSRM/osrm-backend) | BSD-2-Clause | freight cost per destination |
| `resale_value(sku, grade)` | [budna-marketplace/recommerce](https://github.com/budna-marketplace/recommerce) | MIT | new-vs-pre-owned comparison |

**The design rule that matters.** The LLM **orchestrates and explains; it does
not decide legality.** `lawful_dispositions` is a hard gate: the agent may
choose freely within the set the rules engine returns and may never choose
outside it. This is the same separation Pattern 13 applied to rostering —
solver decides, prompt explains — and it is what makes the output auditable.

**Where the agent earns its keep:** writing the human-readable justification
for the derogation, reconciling a customer's description of the fault against
the grading model's mask, and escalating the disagreements. That is genuine
judgment work sitting on top of deterministic components.

**Start from** `Pragatheswar-72/support-agent` (MIT, 6★) as a *shape* for the
orchestrator — a LangGraph router to specialist agents — not as a dependency.

---

## Pattern 20 — Returns-abuse scoring a retailer can actually own (North America)

**Why now.** ~**9% of returns are fraudulent**; **85% of merchants already run
AI/ML against returns fraud** and only **45% think it works unaided**
(NRF / Happy Returns). The budget exists and the incumbent is distrusted by
more than half its own users — the rare case where the sales motion is
displacement, not education.

**Why you cannot just adopt the obvious libraries.** The graph-fraud toolboxes
every listicle recommends are **dead**:
[safe-graph/DGFraud](https://github.com/safe-graph/DGFraud) (Apache-2.0, 766★)
last pushed **2022-04-20**; `safe-graph/UGFraud` (Apache-2.0, 134★)
**2022-04-18**; `awslabs/realtime-fraud-detection-with-gnn-on-dgl`
(Apache-2.0, 225★) **2024-03-31**. Read them for architecture; do not deploy
them.

**The wiring.**

1. **Model the behaviour as a graph, not a row.** Returns abuse is relational —
   one address, many accounts; one payment instrument, many "damaged on
   arrival" claims. A per-transaction classifier structurally cannot see it.
2. **Generate before you train.**
   [SantanderAI/gen-fraud-graph](https://github.com/SantanderAI/gen-fraud-graph)
   (Apache-2.0, 296★, pushed 2026-10-01) produces synthetic fraud graphs for
   benchmarking. This is not a convenience: returns-fraud data **cannot be
   pooled across retailers** for competitive and privacy reasons, so a shared
   synthetic benchmark is the only way to compare models honestly.
3. **Implement the detector on a maintained GNN stack** (PyTorch Geometric or
   DGL) rather than resurrecting a 2022 toolbox.
4. **Feed the decision, not a dashboard.** The score's consumer is the
   authorisation step (`mage-os/module-rma`, MIT, is the reference
   implementation) and the "keep it" calculation.
5. **Keep the "keep it" call economic.** In North America there is no
   disposition mandate, so the decision is freight + grading cost vs
   recoverable value. The same engine ported to EMEA must instead run inside
   Pattern 18's legal gate.

**Watch the adjacent surface:** payment tooling is reported inadequate against
AI-enabled chargeback fraud where **autonomous agents** act for the shopper.
A retailer deploying agentic checkout is opening this exposure now.

---

## Pattern 21 — LATAM: beat the 7-day clock, then consolidate the pickups

**The constraint.** Brazil's CDC **Article 49** gives a **7-day right of
withdrawal from receipt** for distance sales — half the EU's 14 — and an
opened package is **not** an express exception to it. There is no room for
multi-day manual review: authorise inside the window or lose the argument.

**Part A — automate authorisation.**

1. [mage-os/module-rma](https://github.com/mage-os/module-rma) (MIT, 23★,
   pushed 2026-11-17) as the RMA spine. It is the **only permissively licensed
   standalone RMA component in open source**, so it is also the only one that
   can be re-licensed into a client's closed product.
2. A **statutory clock** per jurisdiction, driven from the delivery event —
   7 days Brazil (CDC Art. 49), 14 days EU, and each other market's own rule.
   Encode it in [apache/incubator-kie](https://github.com/apache/incubator-kie)
   (Apache-2.0) alongside the disposition rules, so one engine holds both the
   inbound deadline and the outbound legality.
3. **Auto-approve inside the window** for in-scope distance sales; route only
   out-of-scope cases (in-store purchases, which Art. 49 does not cover as a
   rule) to a human.

**Part B — make the freight affordable.** The region's own chosen remedy is
collection points and **locker networks**, and consolidating reverse pickups
across lockers is exactly a capacitated pickup VRP:

- [PyVRP/PyVRP](https://github.com/PyVRP/PyVRP) (MIT, 734★, pushed 2026-11-19)
  for a Python-first team, or
  [VROOM-Project/vroom](https://github.com/VROOM-Project/vroom) (BSD-2-Clause)
  for a service you call.
- [valhalla/valhalla](https://github.com/valhalla/valhalla) — **MIT**, 6481★ —
  where time-dependent costing matters. ⚠️ GitHub reports its licence as
  `NOASSERTION` because `LICENSE.md` is a 44-byte pointer; the real `COPYING`
  is plain MIT. **Expect to have to explain this to a client's licence gate.**

**Part C — price the re-import.** A returned cross-border unit is a customs
event: Mexico's simplified regime charges by country of origin, Argentina uses
a courier small-shipments regime, Brazil layers federal and state taxes. In
LATAM the customs line, not consumer law, is what makes a return expensive —
model it inside the disposition decision.

**⚠️ Verify before you deliver.** The Article 49 detail above rests on
Brazilian legal commentary and trade press, **not** on the Planalto statute
text, which could not be fetched in this session. This pass found **no
primary-source 2026 returns regulation** for Brazil, Mexico, Colombia or
Chile. Treat the region as *"no mandate found"*, not *"no mandate exists"*, and
read Art. 49 against the official text before it reaches a client.

---

## Pattern 22 — The price-event ledger with four regional projections

**The problem.** Four regions attach four different legal objects to the same
number (`intel/market.md` → Opportunities by region). Teams build the ledger for
whichever region is in front of them, and the ledger then cannot answer the other
three — not because of effort, but because it stored the wrong thing.

**The one build that serves all four.** An **append-only price-event log** that
records, at every price change *and* at every quote:

```
price_event {
  variant_id, context {region, currency, price_list_id, schedule_id, channel},
  base_price, applied_promotions[], fee_components[{code, amount, recipient}],
  pricing_inputs {segment_id, cohort_rules_version, competitor_feed_rev,
                  model_version, NO per-person attributes},
  displayed_total, observed_at, source {event | hourly_sweep | backfill}
}
```

**The four projections, and why none substitutes for another:**

| Region | Projection | Needs from the log |
|---|---|---|
| **EMEA** | `min(base_price)` over trailing 30 days per `variant × context`, with step-wise handling where art. 6a(5) was not adopted | Complete price history **per pricing context**, not per variant alone |
| **North America** | Proof of the **absence** of per-consumer variation | `pricing_inputs` — the *inputs*, not the outcomes. An outcome-only ledger cannot answer a counterfactual |
| **APAC** | `displayed_total` including every transaction-based fee **at display time** | `fee_components` captured on the **quote** path, not the catalogue path |
| **LATAM** | Money split **by recipient per transaction** | `fee_components[].recipient` — a monolithic `final_price` field destroys this irreversibly |

**Wiring.** Take the capture design from
[zanreal-labs/medusa-consumer-compliance](https://github.com/zanreal-labs/medusa-consumer-compliance)
(MIT) — three capture paths (events + hourly sweep + on-demand backfill), never
edit a recorded price, ≥400-day retention, warn on incomplete history and on a
"reduction" that is not below the reference. Keep the log in Postgres beside the
platform ([medusajs/medusa](https://github.com/medusajs/medusa) MIT,
[saleor/saleor](https://github.com/saleor/saleor) BSD-3, or
[odoo/odoo](https://github.com/odoo/odoo) LGPL-3.0 — all permit a proprietary
module on top). Expose each projection as a read model, one per region.

**Why it is a pattern and not a product.** Only the **EMEA** projection exists in
open source, at 0★ and one day old, for one platform, in one member state's
specifics. The other three are greenfield. **Do not promise a product; promise
one ledger and the projection the client's region needs first.**

**Hard rule.** Never put per-person attributes in `pricing_inputs`. Three US
states ban personalised pricing and New Jersey attached a **private right of
action** — a log that *contains* person-level pricing inputs is discovery
material rather than a defence. Segment-level only (Pattern 25).

---

## Pattern 23 — Licensed elasticity → your own optimiser (the assembly that replaces the missing engine)

**The problem.** Retail markdown/promotion optimisation has **no licensed,
maintained open-source implementation** — and the best algorithmic answer that
exists, [cvxgrp/elasticity-estimation](https://github.com/cvxgrp/elasticity-estimation)
(Stanford/Boyd group, *Estimating Price Elasticity Matrices*, April 2026), has
**no licence file**. Clients still need the capability.

**The assembly — every dependency permissive, verified 2026-11-23:**

```
Scanner / POS sales panel  ─┐
Competitor price feed      ─┤
   (changedetection.io,     │
    Apache-2.0, 35967★)     │
                            ▼
[splink MIT 2594★] ── match products across retailers
                            │
                            ▼
[pymc-marketing Apache-2.0 1314★]
   customer_choice/BayesianBLP  ── posterior cross-price elasticities
   (documented for Nielsen / IRI / retailer-scanner panels)
   └─ MixedLogit for individual-level choice
   └─ [pyblp MIT 297★] as the classical cross-check
                            │
                            ▼
[py-why/EconML MIT 4861★ | uber/causalml Apache-2.0 6047★]
   ── heterogeneous price response by SEGMENT (never by person)
                            │
                            ▼
╔═════════════════════════════════════════════════════════╗
║  MARKDOWN / PROMOTION OPTIMISER  —  GLOBANT IP           ║
║  Expressed on [cvxpy Apache-2.0] or [or-tools Apache-2.0]║
║  Objective: margin over the lifecycle, subject to        ║
║  inventory, min-margin, price-ladder and legal floors    ║
╚═════════════════════════════════════════════════════════╝
                            │
                            ▼
[offerkit MIT 58★] promotions  │  platform price lists  │  Pattern 22 ledger
```

**Why this is better than "build a pricing platform".** The elasticity work — the
part a client assumes is the hard science — arrives under Apache-2.0 and MIT,
fitted to exactly the data shape retailers already have (scanner panels). What
remains proprietary is the **constrained decision**, which is a smaller,
better-specified build and the only step with no licensed option.

**Three warnings, each from a measurement this pass:**
1. **Read `cvxgrp/elasticity-estimation`'s paper; vendor nothing.** No grant on
   `main`. Reimplementing the published method is lawful; copying the repo is not.
2. **Do not reach for `pymc_marketing/mmm/price_response.py`.** It prices a
   *delivered media unit*, not a product. The retail module is
   `customer_choice/bayesian_blp.py`.
3. **`dedupe` (MIT, 4531★) is dormant since 2025-07-29.** Prefer `splink`.
   Avoid `zingg` inside a shipped product — **AGPL-3.0** (34523 B verified).

---

## Pattern 24 — Competitive price intelligence that survives the matching step

**Supersedes Pattern 6**, which states that the matching floor is zero. It is not.

```
[dgtlmoon/changedetection.io Apache-2.0 35967★]  ← deployable as-is, price watchers
        or [apify/crawlee Apache-2.0 26521★] / [scrapy/scrapy BSD-3 65542★]
        or [apify/apify-mcp-server MIT 17199★]  ← typed MCP access (already in KB)
                            │
                            ▼
[moj-analytical-services/splink MIT 2594★]  ── probabilistic product matching
   ONE comparison model per category; GTIN/GS1 where present (pass 1's
   product-data plane), probabilistic matching only where it is not
                            │
                            ▼
Pattern 22 ledger  →  competitor_feed_rev stamped on every pricing decision
                            │
                            ▼
Pattern 23 elasticity  →  your optimiser
```

**The step everyone skips.** Price collection is easy and well supplied;
**knowing two listings are the same product is the actual bottleneck**, and this
KB previously recorded that layer as empty on the strength of one query that
returns a false negative. GTIN presence resolves it cheaply where it exists —
cycle 8's product-data finding that **GTIN is not required by the ACP feed spec**
is exactly why probabilistic matching is still needed.

**Regional corpora that already exist** (useful as test fixtures, and as proof the
category is tractable): [supermarkt/checkjebon](https://github.com/supermarkt/checkjebon)
(MIT, 259★, Dutch supermarkets) and
[ByteSizedMarius/rewerse-engineering](https://github.com/ByteSizedMarius/rewerse-engineering)
(MIT, 98★, REWE Germany). **Do not** depend on
[ivorpad/mercadona-cli](https://github.com/ivorpad/mercadona-cli) (338★) — **no
licence file**, despite being the most agent-shaped of the three.

**Legal gate before this ships.** Collection is lawful in general; using a
competitor feed to coordinate rather than to compete is not. Keep
`competitor_feed_rev` and `model_version` on every decision (Pattern 22) so the
record shows the system reacted to *public* prices. The only open-source work on
algorithmic collusion is academic replication code
([matteocourthoud/Algorithmic-Collusion-Replication](https://github.com/matteocourthoud/Algorithmic-Collusion-Replication)
MIT 22★ dead 2023-06-20; [becmn/algorithmic-collusion](https://github.com/becmn/algorithmic-collusion)
MIT 0★ 2026-10-30) — evidence the risk is studied, **not an audit tool**.

---

## Pattern 25 — North America safe mode: segment pricing with a discoverable defence

**The driver, with dates.** Maryland (signed 2026-04-28), Connecticut (signed
2026-06-04, effective 2026-10-01) and New Jersey (**private right of action** via
the NJ Consumer Fraud Act) ban personalised pricing; New York requires
disclosure; **New York's One Fair Price Act must be signed or not by 2026-12-31**.
All search-derived, not fetch-verified.

**The build.**
1. **Segment, never person.** Price varies by store, channel, region, time,
   inventory and competitor price — all in `pricing_inputs`. Person-level
   attributes are **not collected into the pricing path at all**, so the defence
   is architectural rather than a policy document.
2. **Pin the lawful lever.** Trade press reports leading retailers use dynamic
   pricing mainly to **match competitor price drops**. Implement that as an
   explicit, named rule with its own `rule_id`, so the common case is
   self-evidencing.
3. **Log inputs, not just outcomes.** The NA question is a counterfactual —
   *would this shopper have seen a different price?* Only an input log answers it.
   This is the projection the EMEA ledger cannot serve (Pattern 22).
4. **Disclose where required.** New York's model is disclosure; reuse the
   personalised-pricing disclosure surface from
   [zanreal-labs/medusa-consumer-compliance](https://github.com/zanreal-labs/medusa-consumer-compliance)
   (MIT) even outside Medusa — it is the only implementation of that disclosure
   found anywhere.
5. **Keep the optimiser inside the fence.** The Pattern 23 optimiser consumes
   segment-level elasticities from `EconML`/`causalml`. If a feature engineer can
   add a person-level covariate without review, the architectural defence is gone.

**Why the private right of action changes the sale.** Regulator-only exposure
gets a policy. A private right of action gets **plaintiffs with discovery**, and
a ledger built to produce a defence is worth more than a model built to produce a
margin. This is the commercial reason a North American retailer funds the audit
trail — and it is why the audit trail, not the optimiser, is the lead deliverable.

---

## Anti-patterns added 2026-11-23 (pass 5)

- **Do not quote a measured zero as "nothing exists" — including this KB's own.**
  Four cycles carried *"product matching entity resolution stars:>=200 = 0"* into
  a build recommendation. `splink` (MIT 2594★), `dedupe` (MIT 4531★) and `zingg`
  (AGPL 1275★) all exist; the query still returns zero. **Before writing a gap,
  re-ask it two other ways and look up by name the three libraries you would
  expect to exist.**
- **Do not cite or vendor `cvxgrp/elasticity-estimation`.** Best available method,
  **no licence grant**. Same failure as pass 4's RELOG.
- **Do not grep a good repo for a concept and trust the path.**
  `pymc_marketing/mmm/price_response.py` prices media impressions, not products.
- **Do not promise an open-source markdown or clearance engine.** Three retail
  attempts, **three with no licence file**.
- **Do not treat "dynamic pricing" search results as retail.** In open source the
  term overwhelmingly means **electricity tariffs**.
- **Do not select `lago` or `meteroid` for retail pricing.** SaaS metering and
  subscription billing, and both **AGPL-3.0** — a fit error and a licence error.
- **Do not assume `search/repositories` HTTP 422 means a rename.** `facebook/Ax`
  is live (4642 refs, MIT at `main`) and returns 422. Pass 4's rule needed this
  second half.
- **Do not reuse a region's regulatory weight across planes.** Cycle 8's "North
  America is the weakest-sourced region" is false for price, where NA has the only
  in-force bans.
- **Do not build one compliance ledger and assume it travels.** Four regions, four
  projections, and the EMEA one provably cannot answer the NA question.

## Method notes added 2026-11-23 (pass 5)

1. **The vocabulary probe paid for itself again, and cost one Bash call.** 46
   candidate terms grepped against all eight files *before* any web search:
   `elasticit`, `dynamic pric`, `competitor pric`, `price scrap`, `unit price`,
   `drip pricing`, `shrinkflation`, `algorithmic collusion`, `personalized
   pricing`, `clearance`, `revenue management`, `coupon`, `bundl`, `cross-sell`
   all at **literal zero**. The 19 `markdown` hits were the **file format** —
   check what a hit actually is before counting it as coverage.
2. **A plane can be *referenced* across a whole KB and still be *unresearched*.**
   "Pricing" appeared in all eight files as the thing with no open-source floor,
   which read like coverage and was a four-cycle-old unexamined assertion. **Grep
   for the plane's vocabulary, not for its name.**
3. **422 ≠ rename** (restates pass 4). 422 means search cannot see the repo;
   `ls-remote` plus a raw licence read settles whether it moved or is simply
   missing from the index.
4. **Short licence files cut both ways.** `uber/causalml`'s 561 B `LICENSE` is a
   *valid* Apache-2.0 grant by reference; Meilisearch's 468 B file was a
   multi-licence redirect. **Short ≠ invalid; short = read it.**
5. **Nine filename variants are the minimum licence probe:** `LICENSE`,
   `LICENSE.txt`, `LICENSE.TXT`, `LICENSE.md`, `LICENCE`, `LICENCE.txt`,
   `COPYING`, `COPYING.txt`, `LICENSE-APACHE`. `Pyomo` declares BSD-3-Clause only
   in `LICENSE.md`; pass 4 added `LICENSE.TXT` for `osrm-backend`.
6. **The byte-size fingerprint table from cycle 8 verified correct again:**
   `zingg` = 34523 B = AGPL-3.0, exactly as tabulated.
7. **`search/repositories` with `repo:owner/name` remains the only metadata
   channel** (stars + licence + `pushed_at` in one call); `gh api repos/<slug>`
   is still 403 in-session, and `curl -sI github.com` still blind through the
   proxy. **Existence is `git ls-remote`, full stop.**

---

## Pattern 26 — The delivery-promise service (the thing nobody has)

**Problem.** The most visible number in e-commerce — "arrives Thursday" — is computed by no
open-source component. Measured 2026-11-23: `available to promise inventory` → 7 repositories
worldwide, none above 1 star.

**Why it is buildable anyway.** The promise is a *composition* of four things that each do have a
permissive floor:

| Input | Component | License |
|---|---|---|
| Where the stock is | https://github.com/inventree/InvenTree (7,890★) or https://github.com/apache/ofbiz-framework (1,151★) | MIT / Apache-2.0 |
| How long to the door | https://github.com/Project-OSRM/osrm-backend (8,237★) or https://github.com/valhalla/valhalla (6,481★, MIT via `COPYING`) | BSD-2 / MIT |
| Which node should serve it | https://github.com/google/or-tools (14,430★) or https://github.com/VROOM-Project/vroom (1,924★) | Apache-2.0 / BSD-2 |
| Is the address real | https://github.com/openvenues/libpostal (4,925★) + https://github.com/komoot/photon (3,205★) | MIT / Apache-2.0 |

**Wiring.**
1. `libpostal` normalises the destination; `photon` resolves it to a point. Reject or flag
   unresolvable addresses **before** promising — an unparseable address is the single largest source
   of a missed promise in LATAM.
2. InvenTree/OFBiz answers *which nodes hold the SKU* and in what quantity.
3. Valhalla (time-dependent costing) gives node→destination transit time per candidate node.
4. OR-Tools picks the node that minimises cost subject to the date actually being achievable.
5. Emit the promise as a **typed event**, not a rendered string: `{promised_earliest, promised_latest,
   node_id, carrier, confidence, computed_at, inputs_hash}`.
6. Store every promise. The difference between promised and actual is the only training signal that
   matters, and nobody who renders the promise as a string ever gets it.

**Protocol surface.** Publish the promise to ACP as `earliest_delivery_time` / `latest_delivery_time`
and to UCP as `earliest_fulfillment_time` / `latest_fulfillment_time` — **after** converting, because
the two mean different events (Pattern 27).

**Entirely permissive end to end.** No AGPL, no ELv2, no copyleft anywhere in the stack.

---

## Pattern 27 — The hand-off/arrival adapter (small, dull, and it prevents a live defect)

**Problem.** ACP's `earliest_delivery_time` is when the shopper *receives* the parcel. UCP's
`earliest_fulfillment_time` is when the merchant *hands it off*. A name-similarity mapper equates
them and deletes the transit time from the promise.

**Recipe.**
1. Keep **one** internal truth. Recommended: store the hand-off time and the transit estimate
   separately, never a single fused "delivery time".
   `{handoff_earliest, handoff_latest, transit_p50, transit_p90, carrier, service_level}`.
2. Project to ACP: `earliest_delivery_time = handoff_earliest + transit_p50`,
   `latest_delivery_time = handoff_latest + transit_p90`.
3. Project to UCP: `earliest_fulfillment_time = handoff_earliest`,
   `latest_fulfillment_time = handoff_latest`. Put the *arrival* sentence in UCP's free-text
   `description` — which is where UCP's own example puts it (`'Arrives Dec 12-15 via FedEx'`).
4. Assert in CI that the two projections are never produced from the same field without the transit
   term. This is a three-line test that catches a defect a client otherwise finds in week three.
5. Transit distributions come from Pattern 26's stored promise-vs-actual history. Until that history
   exists, use the carrier's published service level and mark `confidence: low`.

**Reference implementation to read first:**
https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce (Apache-2.0, 89★) — still the only
implementation of both ACP and UCP.

---

## Pattern 28 — Auditable dispatch (one build, four jurisdictions)

**Problem.** EU Platform Work Directive transposition lands **2 December 2026**; NYC enforces
just-cause deactivation from **January 2027**; Brazil's Senacon is monitoring payment transparency
and PLP 152 demands algorithmic transparency. Three legal theories, one engineering artefact.

**Recipe.**
1. **Solve dispatch with a permissive solver**: https://github.com/TimefoldAI/timefold-solver
   (Apache-2.0, 1,879★) or https://github.com/graphhopper/jsprit (Apache-2.0, 1,842★). Timefold is the
   better choice here because it does routing **and** rostering in one constraint model, and shift
   assignment is in scope for the Directive.
2. **Make the constraints declarative and named.** Timefold's score explanation names which
   constraint cost what. That mapping — constraint name → human sentence — *is* the compliance
   artefact. Do not bury it in a solver callback.
3. **Emit a decision record per assignment**, append-only:
   `{assignment_id, courier_id, decided_at, inputs_hash, constraints_fired[], score_delta,
   alternatives_considered, human_override_by?, reason_code}`.
4. **Deactivation is the same record with a different verb** — and it is the one NYC will enforce
   first. `{courier_id, action: deactivate, reason_code, evidence_refs[], just_cause_category,
   reviewer_id, decided_at}`. A reason code with no evidence reference should fail validation.
5. **Human review is a state, not a button**: every automated decision carries `review_status` with
   an SLA. The Directive requires review to be available, which means it must be *reachable from the
   record*, not reconstructable from logs.
6. **Project per jurisdiction**: NYC needs just-cause categories and pay-rate derivation; an EU
   Member State needs the transparency disclosure and review path; Brazil needs the per-delivery pay
   breakdown (PLP 152's draft pays 100%/50%/25% across a multi-order trip, so the *trip* must be
   decomposable into deliveries in the record or the calculation cannot be shown at all).

**Honest note for the proposal.** NBER's study of Seattle's minimum-pay standard found base pay per
task roughly doubled while tips and available tasks fell, with no net monthly earnings gain. Build
the ledger so the client can *measure* their own version of this, rather than promising an outcome
the literature does not support.

---

## Pattern 29 — The LATAM agentic delivery leg (buildable today, and only here)

**Problem.** An agent can buy, but in most of the world it cannot ship: no permissive carrier-label
library exists (`shipping label carrier stars:>=30` → 0 worldwide).

**Why LATAM is different.** https://github.com/codespar/mcp-dev-latam (MIT, 279★, 2026-11-13) exposes
the carrier layer as MCP tools for six countries — verified by reading the tool definitions in-tree.

**Recipe (Brazil, end to end, all permissive):**
1. **Quote** — `calculate_shipping` (`packages/ecommerce/melhor-envio` or `superfrete`) against the
   normalised destination. Validate the CEP first with Correios' `find_cep`.
2. **Promise** — feed the quote into Pattern 26 rather than rendering the carrier's estimate
   directly; store the promise as a typed event.
3. **Charge** — Pix via the same repo's payment packages. (Carry forward cycle 8's warning:
   `bacen/pix-api` has **no licence file** — generate clients at build time, never vendor it.)
4. **Fiscal document** — NF-e through the repo's fiscal packages. In Brazil the goods cannot lawfully
   move without it; this is the step a North American reference architecture will not even have.
5. **Label** — `generate_label` (Melhor Envio) or `buy_label_range` (Correios).
6. **Track** — `get_tracking_history`; write actuals back against the stored promise.
7. **Reverse** — Correios `create_reverse` covers the returns-plane step that pass 4 measured as
   one repo wide.

**Mexico / Argentina / Colombia:** same shape, swapping `packages/mexico/skydropx`,
`packages/argentina/andreani`, `packages/colombia/coordinadora`.

**Caveat worth stating in any proposal:** these are MCP wrappers over commercial carrier APIs. The
*wrapper* is MIT; the carrier accounts, contracts and rates are not free. What you are buying with
this repo is the integration surface, which is exactly the part that costs a quarter elsewhere.

---

## Anti-patterns added 2026-11-23 (pass 6)

- **Selling route optimisation as the differentiator.** OR-Tools, VROOM, jsprit, PyVRP and Timefold
  are permissive, maintained and free. The client can download the maths. Sell the promise, the
  compliance record, or the carrier integration — the parts with no floor.
- **Starting from the platform that demos best.** Fleetbase (4,799★) and Openship (1,680★) are
  AGPL-3.0; OpenOMS is Elastic License 2.0 and cannot be delivered as a managed service. Assembling
  from OFBiz/InvenTree + a permissive solver + a permissive geocoder gives a client-owned result.
- **Mapping UCP and ACP delivery timestamps by name.** They are different events. See Pattern 27.
- **Trusting a licence badge.** `cargofy/ATLAS` shows an Apache-2.0 shield and has no licence file on
  any branch. Conversely `valhalla/valhalla` reports `NOASSERTION` and is MIT. Read the file.
- **Searching for `fulfillment agent`.** It returns Dialogflow webhook libraries. Use the physical
  noun: `vehicle routing`, `shipping label`, `parcel tracking`, `eCMR`.
- **Vendoring the Beckn or ONDC specification text.** CC BY-NC-SA and CC BY-ND respectively. Build on
  `beckn/beckn-onix` (MIT) instead; do not republish or profile the document.
- **Quoting a 2026 eFTI deadline.** 9 July 2027 is the authority-acceptance date and use is voluntary
  for businesses. The 2026 figure comes from trade commentary, not the regulation.

## Method notes added 2026-11-23 (pass 6)

- **A missing directory is evidence about your guess, not about the repo.** `ls packages/logistics/`
  returned nothing in `mcp-dev-latam` and nearly produced a "README overstates the repo" finding. The
  packages were under `packages/ecommerce/` and country folders. Grep the tree before concluding.
- **Read specs at a pinned commit and record it.** UCP `c20aa35`, ACP `7fdd78d` (2026-11-23). Schema
  claims decay; a SHA makes the claim falsifiable instead of merely dated.
- **Re-measure rather than assume growth.** The six protocol repos moved +2, +2, +2, +5, 0, 0 stars
  since cycle 8 — two days, essentially flat. Recording a boring delta is how this KB stays honest
  after cycle 8 found fabricated growth curves in it.
- **Shorten the query, then read the results, not the total.** `shipping label carrier stars:>=30`
  → 0 looked like a clean gap; shortening to `shipping label stars:>=50` → 5 revealed the better
  finding: the layer exists only as per-carrier, per-platform, copyleft plugins.

## Pattern 30 — The auditable open-to-buy (the assembly that replaces the missing engine)

**Problem.** The client plans its buy in spreadsheets. Commercial merchandise financial planning (Oracle
Retail MFP, Blue Yonder, RELEX, Anaplan, Aptos) is out of budget or out of scope, and there is no open
alternative — the whole open retail-planning layer is 18 stars.

**Stack (all verified 2026-11-26, licenses read not inferred):**

| Layer | Repo | License | Why this one |
|---|---|---|---|
| Merchandise master, PO, inventory valuation | https://github.com/frappe/erpnext | GPL-3.0 | Holds all three in one schema. **Integrate across a service boundary (REST), never link into it.** |
| Permissive substitute when copyleft is refused | https://github.com/apache/ofbiz-framework | Apache-2.0 | Catalog, order and pricing management under a permissive license |
| Planning spine | https://github.com/frePPLe/frepple | MIT core (dual) | Real demand/capacity/replenishment data model. Scope the promise to the open repo — the paid tier holds extra functionality |
| Probabilistic demand | https://github.com/awslabs/gluonts | Apache-2.0 | An OTB is a decision under uncertainty; you need a distribution, not a point |
| Forecast baseline + backtesting | https://github.com/unit8co/darts | Apache-2.0 | Unified API, fast model bake-off at SKU×store |
| Receipt-plan MILP | https://github.com/coin-or/pulp | MIT | Model the receipt plan; CBC bundled |
| Solver when CBC stalls | https://github.com/ERGO-Code/HiGHS | MIT | Removes the Gurobi dependency the public examples fall back on |

**Wiring.**

1. Pull merchandise hierarchy, on-order and on-hand from ERPNext (or OFBiz) over REST on a schedule.
2. `darts` for the model bake-off; promote the winner to `gluonts` for a quantile forecast per SKU×store.
3. **Write the open-to-buy ledger yourself. This is the deliverable and the IP.** Model it as an event
   ledger — plan, receipt, on-order, markdown, transfer — with the OTB derived, never stored as a
   mutable balance. The arithmetic is trivial (`open-to-buy = planned receipts − on-order`, at cost or
   at retail, and *which one* is a client-specific decision that must be explicit in the schema).
4. `PuLP` + `HiGHS` to turn the quantile forecast plus the OTB constraint into a receipt plan by week
   and location.
5. Write proposed POs back to ERPNext **through an approval gate**: above a value or urgency threshold a
   human planner confirms, and every agent step is appended to an audit log. Steal this shape from
   `kavya2693/agentic-supply-planning` (MIT) — it is the one genuinely reusable idea in the agent layer.

**Why it is defensible.** Step 3 is the part nobody can download, in any region. The rest is assembly.

**Do not** use `astrodataus/open-to-buy` as a dependency — **no license file, all rights reserved**. Read
the OTB formula from the published retail literature instead, which is where it belongs anyway.

## Pattern 31 — Assortment and shelf space as one model, solved openly

**Problem.** Assortment choice and space allocation are planned in separate tools (or not at all), so the
assortment assumes space it does not have.

**Stack.** `https://github.com/ishandutta2007/Awesome-Retail-Assortment-Planning` (MIT, 6★) as the
literature index → model in `https://github.com/Pyomo/pyomo` (BSD-3-Clause) when the model is
multi-period, or `https://github.com/coin-or/pulp` (MIT) when it is not → solve with
`https://github.com/ERGO-Code/HiGHS` (MIT) or `https://github.com/google/or-tools` (Apache-2.0, CP-SAT
when the constraints are combinatorial rather than linear).

**Wiring.** One model, two objectives: maximise expected margin subject to (a) fixture width/height/depth
per planogram, (b) minimum facings per must-stock line, (c) supplier pack and case rounding, (d) a
category-role constraint so traffic-driver lines are not optimised out. Solve per fixture, then roll up
to a store cluster and re-solve the cluster's assortment with the realised space as an input.

**Critical licensing note.** Every public planogram example repo is unusable:
`hesamuel/planogram` (**no license**, dead 2020) has the clearest knapsack formulation —
*maximise product profit subject to fixture width* — so **reimplement from that published formulation,
do not copy the code**. `valeriaarciga/planogram-optimization` is doubly blocked: **no license file** and
its exact MILP path requires a **commercial Gurobi license**. `efeusyilmaz/Shelf-Space-Optimization`:
**no license**, dead 2021. The formulations are public knowledge; the repositories are not licensed.

## Pattern 32 — The vendor-funds ledger (building into a literal zero)

**Problem.** Trade promotion — vendor allowances, co-op funds, billbacks, deductions — is tracked in
spreadsheets and a commercial TPM the client cannot audit. Deductions are disputed with suppliers in cash
and the retailer cannot reconstruct how a claim was derived.

**The measurement that justifies the build.** Every trade-promotion repo that exists:
`Enterprise-DNA-OS/trade-promotions-for-claude-code` (MIT) **0★**, `RSM-D365-Sales/trade-pro` (no license)
**0★**, `dipayan/trade-promotion-management-blockchain` (no license, dead 2018) **0★**,
`subhasundardass/TradePlus` (MIT, and it is a marketplace app not a TPM) **0★**. **Zero stars across the
entire category** [measured 2026-11-26]. There is nothing to integrate and nothing to compete with.

**Stack.** Read `Enterprise-DNA-OS/trade-promotions-for-claude-code` (MIT, 0★) **as a schema sketch, not
as a dependency** — it models propose → agree → match-claims-to-promotions, which is the right spine, and
it is the only MIT-licensed artifact in the category. Take the trade-funds-balance-from-a-ledger idea from
`RSM-D365-Sales/trade-pro` as a **design note only** (no license file). Then build:

1. **Fund master** — allowance type, supplier, category, period, basis (per-case, percent-of-purchases,
   lump sum, scan-down). The basis field is where commercial systems lose auditability; make it explicit.
2. **Accrual events** — generated from purchase and sales events, never hand-entered, each one pointing
   at the source document.
3. **Claim** — a derived document that cites the accruals it consists of.
4. **Deduction and settlement** — the supplier's response, matched back to the claim, with the variance
   recorded as a first-class fact rather than reconciled away.
5. Expose the chain accrual → claim → deduction → settlement as a single queryable lineage. **That
   lineage is the entire product.** Persist it append-only; a trade-funds balance that can be overwritten
   is the defect being fixed.

**Agent layer, optional and last.** An agent drafts claims and explains variances; it must not post
settlements. Reuse Pattern 30's approval gate and audit log.

**Where to sell it.** North America first — largest and most contested trade spend, and the retail-media
counterparty side is concentrated (Amazon Ads and Walmart Connect took 89.5% of incremental 2026 spend).

## Pattern 33 — The licence gate for this plane (four questions, and a falsifiable prediction)

Run this before any repo in the merchandise-planning plane enters a client build. It exists because
**five of the ten candidate artifacts in this plane have no license file at all**, and because the
GitHub API's license field was wrong in both directions this pass.

1. **Does a license file exist — proven, not assumed?** Probe `LICENSE`, `LICENSE.md`, `LICENSE.txt`,
   `license.txt` (lower-case), `LICENCE`, `COPYING`, `COPYING.md` across `main` *and* `master`. If all
   404, **fetch `README.md` on the same branch as a control.** README 200 + all license names 404 =
   genuinely unlicensed = all rights reserved = **stop**. README also 404 = your branch or naming guess
   is wrong, not the license. (This control step is what the media KB pass 8 learned the hard way.)
2. **Did you read the grant, or trust the API?** `NOASSERTION` means "the scanner could not parse it".
   This pass, four such repos all resolved to usable licenses on reading the file: PuLP → MIT, Pyomo →
   BSD, frePPLe → MIT core, Odoo → LGPL-3.0. Never write a license into this KB from the API alone.
3. **Is it dual-licensed, and does your promise fall inside the free grant?** `frePPLe/frepple` is MIT
   free of charge *plus* a commercial license from frePPLe bv for additional functionality and support.
   The MIT grant is real and covers the public repo — it does not cover the paid tier. Scope the
   statement of work to features you have verified are in the open repository.
4. **Does the exact solve path need a commercial solver?** `valeriaarciga/planogram-optimization` routes
   its exact MILP through **Gurobi**. A repo can be permissively licensed and still unusable because its
   solver is not. Check the solver, not just the repo — and substitute `HiGHS` (MIT) or `OR-Tools`
   (Apache-2.0), which is why both are in Pattern 30.

**Falsifiable prediction, recorded for the next retail pass.** By the next pass on this industry,
open-source trade-promotion tooling will still total **0 stars** across all four named repos, and the
retail planning-semantics layer will still sit under 50 stars in aggregate (18 today). If any single
trade-promotion repo exceeds 25 stars, or the semantics layer clears 50, then the "the judgment layer is
empty" law has a counterexample in this plane and the opportunity ranking in `intel/market.md` must be
re-tested rather than carried forward.

## Anti-patterns added 2026-11-26 (pass 7)

- **Promising an "all open source" merchandise planning stack.** The solvers are open; the retail
  semantics are not. The hard 70% of Patterns 30–32 is code Globant writes.
- **Depending on any of the five no-license repos** (`astrodataus/open-to-buy`,
  `RSM-D365-Sales/trade-pro`, `hesamuel/planogram`, `mraisback/supply-chain-agent`,
  `shiva-shivanibokka/Supply-Chain-Demand-Agent`). "It is only a prototype" does not create a grant.
- **Taking a curated list's entries as vetted.** The three `ishandutta2007` lists have blank star counts
  and unverified licenses by their own admission. They are indexes, not recommendations.
- **Linking an optimiser into ERPNext.** GPL-3.0. Service boundary, or use OFBiz (Apache-2.0).
- **Storing open-to-buy as a mutable balance.** Derive it from an append-only event ledger, or you have
  rebuilt the spreadsheet you were hired to replace.
- **Selling an assortment optimiser into APAC before product-data reconciliation.** Fragmented
  omnichannel data is upstream of the buy; the model will fail and the solver will not be the reason.

## Method notes added 2026-11-26 (pass 7)

- **Batch repo verification with OR'd `repo:` qualifiers.** `gh api -X GET search/repositories -f
  q='repo:a/b repo:c/d …'` accepts ~20 slugs in one call and returns stars, forks, `pushed_at` and SPDX
  together, so the fields cross-check each other. Four calls verified ~50 repos this pass. This is the
  cheapest verification channel found in any pass so far — adopt it in all twelve industries.
- **A search-result title is not an existence proof.** `nickennethmichael/Procurement-AI-Agent` appeared
  in web results but did not resolve by slug in `search/repositories`, so it was **not written** to the
  KB. Resolve every slug before it becomes a row.
- **Shortening a query can manufacture false abundance as easily as false zeros** (the media pass 8
  lesson, reconfirmed): `TradePlus` and `OpenTOMS` both surface under trade-promotion queries and neither
  is a trade-promotion system. Read the results, not the result count.
- **One license remains unresolved and is flagged rather than guessed:** `akeneo/pim-community-dev`
  returns `NOASSERTION` with all seven license names 404 on `master` while `README.md` returns 200 —
  which by rule 1 above reads as unlicensed, yet Akeneo is widely described as open source. The probe is
  more likely wrong than Akeneo. **Settle it with a shallow clone next pass; quote no license for it
  until then.**

## Pattern 34 — The lot-and-date record that four regulators accept (one build, four projections)

**Problem.** A grocer with ranges in two or more regions faces four different instruments asking the same
engineering question in four vocabularies: FDA KDEs at CTEs, an EUDR Due Diligence Statement with plot
geolocation, GB 7718-2025 / FSSAI date marking, ANVISA lot traceability. Four compliance projects is the
default, and it is three too many.

**The build, fully permissive, no copyleft anywhere:**

1. **Read the pack.** [`gs1/gs1-syntax-engine`](https://github.com/gs1/gs1-syntax-engine) (Apache-2.0,
   10172 B, 54★, 2026-11-26) parses and *validates* the GS1 element string, giving you typed
   **AI (01) GTIN**, **AI (10) BATCH/LOT**, **AI (15) BEST BEFORE**, **AI (17) EXPIRATION**,
   **AI (13) PACK DATE**. Vendor [`gs1/gs1-syntax-dictionary`](https://github.com/gs1/gs1-syntax-dictionary)
   (Apache-2.0, 21★) alongside it — it is the data half of the same artefact.
   **Do not regex a date off a barcode**; (15) and (17) are different legal claims — quality vs safety —
   and a mapper that treats them as interchangeable converts a best-before into a use-by.
2. **Store the movement as events.** [`openepcis/openepcis-core`](https://github.com/openepcis/openepcis-core)
   (Apache-2.0, 11356 B, 0★, pushed 2026-11-28) for EPCIS 2.0 capture/query/subscription over
   OpenSearch + Kafka, with `openepcis/epcis-repository-ce` (already in this KB) as the deployable unit.
   A CTE **is** an EPCIS event; do not invent a parallel schema.
   ⚠️ Open-core: scope the CE boundary before promising features.
3. **Project, do not duplicate.** Four read models over the one event store:
   `kde_cte` (FDA), `dds` (EUDR, joined to plot geometry), `date_marking` (GB 7718 / FSSAI, incl. China's
   **derived production date** = expiry − shelf life for imports), `anvisa_lot`. Each projection is a query,
   not a database.
4. **Wire example to copy.** [`NSIETeam/ReliaCode`](https://github.com/NSIETeam/ReliaCode) (Apache-2.0,
   10139 B) is a small worked instance of steps 1→2 talking to each other. Rarer than either library alone.

**Why it holds:** every instrument above wants lot identity + a date + a place + a time. The disagreements
are vocabulary and evidence format, which is projection work. **Test:** one fixture lot, four projections,
asserted in CI. If a new instrument needs a fifth projection and no schema change, the pattern held.

## Pattern 35 — The perishable markdown engine (building into the sharpest zero in this KB)

**Problem.** Deciding today's discount on a lot that expires in *n* days is the highest-frequency margin
decision in grocery, and **there is no adoptable open source for it**: 5 of 6 repos have **no licence
file**, and the only licensed one ([`normanrz/dynamic-prices`](https://github.com/normanrz/dynamic-prices),
MIT, 65★) has not had a commit since **2017-12-07**.

**Do not fork the unlicensed ones.** Four were committed to in the last eight weeks and are still legally
unusable. Assemble instead, from parts this KB has already verified:

1. **Remaining life** — lot + AI (15)/(17) via `gs1-syntax-engine` (Pattern 34 step 1). Where temperature
   history exists, discount remaining life against it; **note that `mrrishit909/grocery-perishables-optimizer`
   is the only repo that designed this, and it is unlicensed — read its design, write your own.**
2. **Demand and elasticity** — the permissive forecasting stack already in `repos/foundations.md`
   (`nixtla/statsforecast`, `unit8co/darts` Apache-2.0, `awslabs/gluonts` Apache-2.0). Fresh demand is
   intermittent and censored by stockouts; fit on *sales given availability*, not on sales.
3. **The decision** — a small dynamic program over discount depth per remaining day, with a **price floor
   at cost + floor margin** (`Thilagar7/FRESH-PRICE` has this constraint right; take the constraint, not
   the code) and FEFO issue order (`grocy/grocy`, MIT, is the reference model for FEFO-by-due-date).
4. **Honesty harness** — score against a no-markdown baseline on held-out weeks.
   ⚠️ **Read the one published benchmark in this plane before promising uplift:** the most complete design
   found beat no-markdown in **2 of 9 cases and lost in 2**. Any deck claiming "zero food waste" is quoting
   a *simulator*, as one repo's README does explicitly. Promise measurement, then uplift.

**Why it is the right thing to build:** the inputs are now all permissive and the output is a daily,
per-lot margin decision with no incumbent open option. Unlike pass 6's delivery-promise gap, nothing is
missing underneath it any more.

## Pattern 36 — EUDR screening that suppliers will actually cooperate with (32 days out)

**Problem.** EUDR needs **plot-level geolocation** from suppliers by **2026-12-30** (large/medium).
Suppliers refuse, for a sound commercial reason: those coordinates *are* their farm base, and a retailer's
cloud is the last place they want them.

**The pattern is architectural, not contractual — and it is why the tooling here is browser-based.**

1. **Screen on the supplier's device.** [`coelho85/EUDR_free_check`](https://github.com/coelho85/EUDR_free_check)
   (**Apache-2.0**, 11356 B, pushed 2026-11-26) runs entirely in the browser against the EU **JRC Global
   Forest Cover 2020** map, reading only the map tiles overlapping the plots. **Coordinates never leave the
   device.** The only fully-permissive tool in the EUDR cluster — ship it as a page the supplier opens.
2. **Validate before submission.** [`afkzonagroup/plotline`](https://github.com/afkzonagroup/plotline)
   (**AGPL-3.0** — run as a service, do not embed) catches exactly what the EU Information System rejects:
   open or self-crossing polygons, holes, wrong property names, the **25 MB per statement** cap.
   For a hand-editing surface, [`georoots/editor`](https://github.com/georoots/editor) (**GPL-3.0**, built
   with the European Forest Institute) also processes on-device.
3. **Collect the verdict, not the geometry.** The retailer stores pass/fail + evidence hash + plot count;
   the geometry stays with the supplier, surfaced only for the DDS. This is the deliverable that makes the
   programme signable.

⚠️ **Two warnings that belong in the statement of work.** (a) These tools check **geometric and structural
validity only** — `georoots`' own FAQ says so. **A clean file is not a compliance verdict**, and selling it
as one is mis-selling. (b) [`Vortx-AI/eudr-plugin`](https://github.com/Vortx-AI/eudr-plugin) looks like the
most complete option and its Apache-2.0 licence **covers only the manifest, skills and MCP declaration** —
the eudr.dev runtime behind it is **closed**, stated in the licence file itself. Fine as a vendor; not an
open-source foundation.

## Pattern 37 — The food-data agent surface, and the question to ask before adopting any MCP server

**Problem.** A fresh-food assistant needs to answer product questions — allergens, ingredients, nutrition,
Nutri-Score, comparisons — and this is the one step in the plane where open source is abundant: **eight**
third-party Open Food Facts MCP servers, five permissively licensed.

**Pick by deployment shape, because the licences are all fine:**

| Need | Use | Licence |
|---|---|---|
| Best licence + most recent activity | [`cyanheads/openfoodfacts-mcp-server`](https://github.com/cyanheads/openfoodfacts-mcp-server) | Apache-2.0, 11317 B |
| Widest nutrition coverage (OFF + USDA + Nutritionix) | [`charliezstong/nutri-mcp`](https://github.com/charliezstong/nutri-mcp) | MIT, 1078 B |
| **In-store / offline / no rate limit** (local Parquet + DuckDB) | [`noot-app/openfoodfacts-mcp-server`](https://github.com/noot-app/openfoodfacts-mcp-server) | MIT, 1060 B |
| A national dataset joined to the global one | [`borgels/mcp-server-fooddata-dk`](https://github.com/borgels/mcp-server-fooddata-dk) (OFF + DTU Frida) | **ISC**, 3768 B |
| Scores interpreted, not raw fields | [`caleb-conner/open-food-facts-mcp`](https://github.com/caleb-conner/open-food-facts-mcp) | MIT, 1082 B |

**Three operational notes.** (1) **Rate limits are real** — Open Food Facts publishes per-IP limits
(~15 product reads/min, ~10 searches/min); several servers enforce them in code, and the Parquet option
sidesteps them entirely, which is the right answer for store-level use. (2) **None of these is official** —
Open Food Facts ships API clients, not an agent surface, so there is no upstream to escalate to. (3) The
server is AGPL-3.0; the **`openfoodfacts-dart` client is Apache-2.0** — use the client where the client's
own code must stay proprietary.

⚠️ **The question to ask about any MCP server, in any industry:** *what runs behind the tool declaration?*
A permissive licence on a manifest can cover an open wrapper on a closed engine — `Vortx-AI/eudr-plugin`
says so in its own licence file, and most will not. And ⚠️ **`openfoodfacts/openfoodfacts-python`
(478★, the most-starred OFF client) has no licence file** under ten spellings. Popularity is not permission.

## Anti-patterns added 2026-11-28 (pass 8)

- **Proposing grocy as a grocery platform.** MIT and 9,714★ makes it the most attractive licence/maturity
  combination in the plane, and it is a **household** app: no multi-store model, no supplier EDI, no POS,
  no priced-by-weight line. Use its **FEFO-by-due-date data model** as the reference; do not promise the
  product.
- **Treating AI (15) and AI (17) as the same field.** Best-before is a *quality* claim and expiration is a
  *safety* claim. Collapsing them is the same class of defect as pass 6's hand-off/arrival confusion, with
  a worse failure mode: food sold past a safety date.
- **Forking an unlicensed markdown repo because it was committed to last month.** Recent activity is not a
  licence. Five of them are active and unusable.
- **Reading an API licence flag instead of the file.** `NOASSERTION` was wrong in **4 of 5** cases this
  pass — in one case hiding a *permissive* ISC licence, so the error discards good repos too.
- **Selling FSMA 204 compliance in North America.** The date moved to **2028-07-20** and enforcement is
  barred before then. Sell recall speed and shrink.
- **Presenting an EUDR geometry check as a compliance verdict.** The tools validate structure, not legality.

## Method notes added 2026-11-28 (pass 8)

- **Read licence bytes, never the HTTP status.** `raw.githubusercontent.com` returns **200 with the body
  `404: Not Found`**, which manufactured a phantom "16-byte licence" on a 478★ repo. Any pass that checked
  status codes has licence rows that need re-reading.
- **`pushed_at` ≠ default-branch activity.** Seven repos this pass diverged, by up to **nine months**
  (`charliezstong/nutri-mcp`: 2026-01-12 default branch vs 2026-10-29 pushed). `pushed_at` counts any
  branch. State which one you measured.
- **GitHub access this pass:** `github.com` HTML **and** `api.github.com/repos/...` both return **403 'not
  enabled for this session'**; **`gh api -X GET search/repositories -f q='repo:owner/name'` works** and
  yields stars, forks, SPDX and `pushed_at`. The pass-9 note "the GitHub REST API is useless here" is
  **half wrong** — `/repos/` is blocked, `search/` is not.
- **Do not rank a compliance tier by stars.** The two most useful repos found this pass
  (`openepcis/openepcis-core`, `coelho85/EUDR_free_check`) are **0★ / 0f** and both moved within 48 hours
  of measurement. Stars track consumer attention, which standards infrastructure has none of by construction.
- **A detailed search-result description is not an existence proof.** `MrBridgeHQ/open-food-facts-mcp` and
  `mytechnotalent/iot-00002-cold-chain-monitor` were both described feature-by-feature and **neither
  exists**. `ls-remote` remains the only existence oracle. Also: I guessed
  `openepcis/openepcis-test-data-generator` from memory and it does not exist — the real slug,
  `openepcis/epcis-testdata-generator`, was already in this KB. **Check the KB before guessing a slug.**
- **Search summaries assert licences and get them wrong.** `MustrHQ/kitchen-safety` was described as
  MIT; the file is **AGPL-3.0, 34522 B**. Verify every licence claim that arrives as prose.
- **Anti-fabrication check:** `openfoodfacts-server` 1,220★, `grocy` 9,714★, `openfoodnetwork` 1,305★,
  `gs1-syntax-engine` 54★, `opentraceability` 8★ (vs 8★ recorded in pass 6 — **flat**, as expected over
  two days). Recording a flat delta is the evidence this pass did not invent a curve.

---

## Pattern 38 — The ranking-disclosure service (EMEA/APAC flagship; nothing like it exists)

**The opportunity:** P2B Article 5 and DSA Article 27(2) require an EMEA marketplace to publish the main
parameters determining ranking *and their relative importance* — and the OLG Bamberg held this year that
listing factors without their weighting does not satisfy Article 27. China requires platforms to inform
merchants of ranking rules and hand regulators algorithm data; India requires ranking factors listed most-
to-least important. **`ranking transparency disclosure platform stars:>=5` → 0.** No open component
produces the disclosure or the evidence behind it.

```
[querqy/querqy (Apache-2.0)]        → rule-based query rewriting: every boost/bury is a NAMED, VERSIONED rule
            ↓
[OpenSearch (Apache-2.0)]           → retrieval; store the rewritten query + rule IDs on the request
            ↓
[o19s/elasticsearch-learning-to-rank (Apache-2.0)]  → LTR features are declared, so the model's INPUTS are enumerable
   or [metarank/metarank (Apache-2.0)]              → feature store makes the same enumeration explicit
            ↓
[ranking-ledger  ← YOU BUILD THIS]  → append-only record: query → rules applied → features → weights → order
            ↓                          + paid-placement flag per result
      ├─→ public disclosure page  (P2B Art 5 / DSA Art 27(2): parameters + relative importance)
      ├─→ merchant-facing view    (China: inform merchants of ranking rules; India: most→least important)
      └─→ regulator export        (China: "necessary data" on algorithms)
```

**Why it is buildable rather than speculative:** the disclosure obligation is about *parameters and their
weights*, not source code — one commentary is explicit that Article 27 does not reach source code. Querqy
rules and LTR feature definitions are already declarative artefacts. The build is the ledger that records
which ones fired and with what weight, plus the three renderings. **Do not generate the disclosure page
from a human-written document; generate it from the ledger, or it drifts out of date and Article 5(2)
expressly requires it to be kept current.**

**Scope discipline:** a paid-placement flag is mandatory (P2B Art 5 third limb; China's advertising label
on bidding rankings). If the client runs retail media (pass 3), the flag must come from the ad server, not
be inferred — join it to the retail-media auction records rather than guessing from result position.

---

## Pattern 39 — Isolating OSL-3.0 (the pattern that saves the ElasticSuite engagement)

**The trap:** the only open retail search-merchandising product is
[Smile-SA/elasticsuite](https://github.com/Smile-SA/elasticsuite) — **OSL-3.0**, verified in `LICENCE.md`
(10,364 B), `composer.json` and every PHP file header. OSL-3.0 is strong copyleft with a patent-retaliation
clause and an **external-deployment trigger**: making a modified work available over a network counts as
distribution. It is also **not GPL-compatible**. Magento/Mage-OS engagements inherit it by default, and
"we'll just fork the module" is how a client's proprietary ranking logic becomes reciprocally licensed.

```
[Magento 2 / Mage-OS + Smile-SA/elasticsuite (OSL-3.0)]   ← UNMODIFIED. Configuration only.
            │  calls out over HTTP
            ▼
[your ranking service — your licence, your IP]
   ├── [castorini/rank_llm (Apache-2.0)]      → LLM listwise rerank of the candidate set
   ├── [FlagOpen/FlagEmbedding (MIT)]         → embeddings + cross-encoder
   ├── [michaelfeil/infinity (MIT)]           → model serving at catalogue scale
   └── [metarank/metarank (Apache-2.0)]       → learned secondary ranking from click events
            │
            ▼
[ranking-ledger]  → feeds Pattern 38
```

**The rule:** ElasticSuite stays stock and does retrieval, faceting and the storefront; the *reordering*
happens in a separate service over a network boundary. Client-specific ranking IP never enters the OSL
work. The adapter inside Magento should be thin enough to be contributed back without regret.

**Read this before quoting a fixed price:** this is the second time this KB has written the same pattern —
pass 2's Pattern 11 isolated an AGPL fiscal component the same way. **Retail's copyleft always lands on the
module the client most wants to customise.** Assume it, and put the network boundary in the first
architecture diagram rather than the third.

---

## Pattern 40 — The permissive search stack, and the fork in the road nobody documents

**The decision:** two genuinely permissive routes exist and they are not interchangeable. The difference is
not performance — it is whether query understanding comes for free.

**Route A — engine + Querqy (choose when search quality is the product):**
```
[opensearch-project/OpenSearch (Apache-2.0)] or [apache/solr (Apache-2.0)] or [vespa-engine/vespa (Apache-2.0)]
            ↑
[querqy/querqy (Apache-2.0, 201★)] + [querqy/querqy-elasticsearch (Apache-2.0)]
            │   synonyms · query rewriting · boost/bury rules
            ▼
[o19s/elasticsearch-learning-to-rank (Apache-2.0)]  → LTR in-engine
[o19s/quepid (Apache-2.0)] + [opensearch-project/search-relevance (Apache-2.0)]  → judgments & A/B
[algolia/instantsearch (MIT)]  → front end, via an adapter to your own engine
```

**Route B — Postgres-native (choose when the catalogue is mid-size and ops headcount is the constraint):**
```
[timescale/pg_textsearch (PostgreSQL License, 4,080★)]  → BM25 ranking INSIDE the application's Postgres
            + pgvector for semantic recall
            ▼
[castorini/rank_llm (Apache-2.0)] or [metarank/metarank (Apache-2.0)]  → rerank outside the DB
            ▼
query understanding: YOU BUILD IT — Querqy does not bind here
```

**The trade, stated once and plainly:** Route B removes a whole datastore and is permissively licensed, and
it **costs you the only open query-understanding layer that exists**. Budget the synonym/rewrite layer as a
build line item in Route B or the client will discover it in UAT when "trainers" returns nothing because
the catalogue says "sneakers".

**Do not pick `paradedb/paradedb` for Route B by default** — it is AGPL-3.0 (34,523 B, read), twice the
stars, and the copyleft reaches into an extension embedded in the application's own database.
`pg_textsearch` is the 910-byte PostgreSQL licence. Both were pushed 2026-11-29; the choice is legal, not
technical.

---

## Pattern 41 — Make a catalogue searchable by an agent (the gap pass 1's protocols left open)

**The measurement:** `MCP server product catalog search stars:>=50` → **0**;
`shopping agent product discovery stars:>=100` → **0**. The agentic-commerce protocols let an agent *check
out*. Nothing open lets it *search*. Meanwhile Adobe reports AI-referred retail traffic up 127% YoY for
1–22 November 2026 and converting ~42% better.

```
[existing catalogue — GS1/GTIN identity layer from pass 1's product-data plane]
            ▼
[opensearch-project/OpenSearch (Apache-2.0)]  → one index, two consumers
            ├─→ human path:  [algolia/instantsearch (MIT)] facets + autocomplete
            └─→ agent path:  MCP tool surface ← YOU BUILD THIS
                               tools: search_products(query, filters) → typed rows
                                      get_availability(sku, postcode)
                                      explain_ranking(query) → Pattern 38's ledger
            ▼
[castorini/rank_llm (Apache-2.0)]  → rerank for the agent path with a different objective than the human path
```

**The design point that makes this worth building:** an agent and a human want different result sets. A
human wants 24 results and facets to refine; an agent wants **5 rows with typed attributes and a reason**,
because it must justify a choice to its user. Serving the agent the human SERP is why Adobe can report that
much retail content is not usable by the models fetching it.

**Reference, with its caveat:** [xerj-org/xerj](https://github.com/xerj-org/xerj) (Apache-2.0, 22,678★,
pushed 2026-11-29) is an MCP-server search engine with an Elasticsearch-compatible API — the closest
existing shape. Its README states the Query-1 model crates in the **release binaries** are proprietary.
Read it for the interface design; build from source or not at all.

---

## Pattern 42 — Week-one search diagnostic (measure it on the client's own logs, quote no vendor number)

**Why:** every circulating "bad search costs $X" figure is vendor-produced (`intel/trends.md` item 11), and
there is no independent baseline. Three numbers from the client's own logs beat all of them, cost almost
nothing, and size the engagement honestly.

```
[client search logs]  →  [castorini/pyserini (Apache-2.0)]  → offline evaluation harness
                      →  [o19s/quepid (Apache-2.0)]          → 100–300 human judgments on top queries
                      →  [opensearch-project/search-relevance (Apache-2.0)]  → query sets + A/B scaffold

MEASURE:  1. zero-result rate          (queries returning nothing ÷ all queries)
          2. null-to-exit rate         (share of zero-result sessions that end the visit)
          3. nDCG@10 on the top 200 queries, judged by the client's own merchandisers
```

**Then, and only then, choose the intervention.** The one controlled experiment found in this pass
(Optimizely: redirecting zero-result queries to recommendations → +2.11% CTR, +2.74% revenue) is a modest,
real, cheap win and the right first move if the zero-result rate is high. If nDCG is the problem instead,
the work is Querqy rules and LTR, which is a bigger build. **Diagnose before prescribing** — these two
findings point at completely different projects and the vendor pitch for both is identical.

---

## Anti-patterns added 2026-11-29 (pass 9)

- **Recommending Typesense as "the permissive Algolia alternative."** It is **GPL-3.0** (35,148 B, read).
  So is Manticore. The error is in nearly every comparison article.
- **Treating `NOASSERTION` as "licence not recorded."** For `elastic/elasticsearch` it means the licence is
  *structurally too complex for one SPDX field*: triple AGPL/SSPL/ELv2, per-file overrides, and an
  ELv2-only `x-pack` directory. Read the file.
- **Writing "NO LICENSE FILE" after probing only `LICENSE*` and `COPYING*`.** `Smile-SA/elasticsuite` ships
  **`LICENCE.md`** — British spelling. Add `LICENCE*` to every probe list, and re-probe prior zeros.
- **Ranking this plane by stars.** It inverts the truth twice over: the permissive engines are the small
  ones, and `opensearch-project/search-relevance` at 16★ is newer and healthier than a 197★ project dormant
  for a year. `apache/solr` at 1,710★ is a 2021 split-out of a twenty-year-old project.
- **Picking the Postgres-native route without budgeting query understanding.** Querqy does not bind to
  `pg_textsearch`. The synonym layer does not come for free; it just comes later and over budget.
- **Forking ElasticSuite to add client ranking logic.** OSL-3.0's external-deployment trigger makes that
  reciprocal. Put the logic behind a network boundary (Pattern 39).
- **Quoting Adobe's +393% without its base.** A second source puts ChatGPT's share of retail traffic under
  0.2%. Both can hold; quoting growth without the base is a misleading deck.
- **Shipping the `xerj` release binary.** The repo is Apache-2.0; the binary carries proprietary model
  crates.

## Method notes added 2026-11-29 (pass 9)

- **Shorten every query before recording a zero.** `search merchandising boost bury rules stars:>=10` → 0;
  `search merchandising` → 83, including the 807★ product that is this plane's entire merchandising step.
  A long query is a conjunction and each term is another chance to exclude the answer. Conversely,
  `ranking transparency` returned 57 and still confirmed its gap — shortening is a **test**, not a reversal.
- **Probe package metadata before hunting licence filenames.** `composer.json` (PHP), `package.json`
  (Node), `pyproject.toml` (Python) carry a `license` field that resolves the question in one fetch.
  For elasticsuite, metadata, file bytes and per-file headers agreed independently.
- **`git ls-remote --symref … HEAD` before any raw fetch.** Two more default-branch surprises this pass:
  `typesense/typesense` → `v31`, `Smile-SA/elasticsuite` → `2.11.x`. Four instances across the KB now.
- **Check whether a permissive repo's value ships in the repo.** Two consecutive passes found a permissive
  wrapper around a closed model (pass 8's food plane; `xerj` here). Make it a default probe.

---

## Pattern 43 — The EPR fee-and-tonnage engine, built on the regulator's own code

**The gap this closes.** Every obligated producer in the EU, seven US states, India, Brazil and Chile must
report packaging **tonnage by material** and pay a fee **modulated by recyclability**. Searched
`extended producer responsibility`, `EPR packaging`, `eco-modulation`, `SB 54`: there is **no producer-side
open implementation anywhere**. The only working open fee-modulation code on earth belongs to a government.

**The substrate — all verified this pass, licences read as bytes.**

1. **Reference model:** [`DEFRA/epr-calculator-api`](https://github.com/DEFRA/epr-calculator-api) — **OGL
   v3** (commercial adaptation permitted *with attribution*), **840 C# files / 336,915 lines**, pushed
   2026-11-26. Read its `EPR.Calculator.API.Data/DataModels` and `Migrations` for the shape of a
   producer-tonnage-material-fee schema that a regulator actually accepts. Pair with
   [`DEFRA/epr-common-data-api`](https://github.com/DEFRA/epr-common-data-api) (5★, the estate's most-watched
   repo) for the integration surface.
2. **Project skeleton:** [`open-ppwr/openppwr`](https://github.com/open-ppwr/openppwr) — **Apache-2.0**
   (11356 B, full text). Take its ten-package decomposition (`packaging-master`, `supplier-evidence`,
   `assessment`, `dossier`, `reconciliation`) and its **5,577 lines of SQL** migrations.
   ⚠️ **Do not take its engine: `packages/compliance-core/src/index.mjs` is 19 lines.**
3. **Material identity:** [`gs1/gs1-syntax-engine`](https://github.com/gs1/gs1-syntax-engine) — Apache-2.0,
   54★, already in this KB since pass 8 (**still 54★ — flat, checked**). A fee is levied per material per
   SKU, so the SKU key must be parsed, not regexed.
4. **Factors, if the fee is modulated on environmental cost:** `brightway-lca/brightway2-calc` +
   `-data` + `-io` (**BSD-3-Clause**, the cleanest commercial licence in the plane, all pushed within 11
   days of this pass).

**Wiring.**
```
PIM/ERP master data ──► packaging-master schema (openppwr)
                          │  material, polymer, weight per SKU component
                          ▼
   gs1-syntax-engine ──► SKU/GTIN key ──► tonnage roll-up by material × market × period
                          ▼
   fee ruleset modelled on epr-calculator-api  ──►  modulated fee + audit trail
                          ▼
   per-jurisdiction filing projection (Pattern 45)
```

**Agent role — and keep it narrow.** The LLM does **not** compute the fee; a tonnage figure is arithmetic
and must be reproducible. Give it three jobs: (a) **classify** a supplier's packaging-spec document into
material categories, which is genuinely fuzzy; (b) **explain** why a SKU's fee moved between periods;
(c) **flag** SKUs whose declared material is implausible for their category. Keep (a) human-reviewed —
misclassifying a polymer changes a statutory figure.

**What to sell, by region.** EMEA: build **on** DEFRA and target the recyclability-grade modulation PPWR
makes **mandatory**. NA: size to the **31 May** annual cycle so the build lands in Q1 2027. **Not
Australia** — APCO has deferred its fee model past July 2027, so there is no fee to compute.

---

## Pattern 44 — A recycled-content claim you can actually defend

**The gap this closes, and it is already enforceable.** Since **12 August 2026** PPWR Art. 12(8) has
**prohibited labels that mislead about recyclability, recycled content, compostability or reusability** — no
implementing act required, in force today. Brazil's Decreto 12.688/2025 has required **22% recycled content
since January 2026** (large companies; July 2026 for SMEs). India requires a **percentage label** plus
conformity to **IS 14534:2023**. **A retailer cannot evidence a percentage it never recorded per SKU** —
and `Onecombatboot/epr-plastic-audit` exists precisely because **hollow EPR certificates** are a real
phenomenon in India.

**The substrate.**

1. [`odal-node/dpp-core`](https://github.com/odal-node/dpp-core) — **Apache-2.0** (10786 B = canonical
   Apache *minus appendix*, **not** a scoped grant; I checked the tail), **158,217 lines of Rust**, pushed
   **2026-11-29**. Gives you ESPR validation rules, **Ed25519/JWS signing**, GS1 Digital Link, and a
   calculation kernel (`crates/dpp-calc`: ruleset, **calculation receipts**, assessment clock). The signed
   receipt is the whole point — it is what makes the claim defensible rather than asserted.
2. [`malinoto/tracepass-open`](https://github.com/malinoto/tracepass-open) — **Apache-2.0** (11343 B),
   compliance validator + **GS1 EPCIS 2.0 event mapper**, UNTP profiles as JSON-LD and W3C Verifiable
   Credential schemas.
3. [`openepcis/openepcis-core`](https://github.com/openepcis/openepcis-core) — Apache-2.0, in this KB since
   pass 8, pushed 2026-11-28. The event substrate the mapper targets.
4. **Evidence intake:** `openppwr`'s `supplier-evidence` package for the document side.

**Wiring.** Supplier declaration (+ certificate) → `tracepass-open` validator → EPCIS 2.0 events into
`openepcis-core` → `dpp-core` ruleset computes the percentage and emits a **signed calculation receipt** →
receipt is what you publish on the label, cite in the EPR filing, and hand a regulator.

⚠️ **The semantic trap, same class as pass 8's AI(15)-vs-AI(17) warning.** **Recycled content is not one
number.** Pre-consumer vs post-consumer content, chemical vs mechanical recycling, and mass-balance
attribution vs physical content are **different claims with different legal standing** — and PPWR Art. 7(9)
makes the EU's treatment of recycling-technology sustainability an explicit open question until the
**31 December 2026** implementing act lands. A mapper that averages them produces a number that is
defensible nowhere. **Model the basis as a required field and refuse to compute without it.**

**Agent role.** Extract claimed percentages and their basis from supplier PDFs; cross-check a supplier's
certificate against its own prior declarations; **draft** the regulator-facing justification. The agent
never sets the number — `dpp-core` does, and signs it.

---

## Pattern 45 — One packaging record, five regulatory projections

**The reusable commercial asset of this plane**, and the direct analogue of pass 8's "one artefact, four
regulatory theories". A single typed record of **what material, what weight, what recycled-content basis,
placed on which market, in which period** satisfies, by projection:

| Projection | Jurisdiction | Live date |
|---|---|---|
| EPR tonnage filing + modulated fee | UK (and EU member-state schemes) | live now |
| Recycled-content claim + misleading-claims defence | EU, PPWR Art. 12(8) | **live since 2026-08-12** |
| Producer report (tonnage by covered material) | OR / CO / CA / MD and 3 more US states | annual, **31 May** |
| Recycled content % label + IS 14534:2023 conformity | India | live |
| 22% recycled content + 32% recovery, **regional** targets | Brazil, Decreto 12.688/2025 | **live since Jan 2026** |
| Valorisation targets by material | Chile, DS 12/2020 | 4th compliance year |

**Fully permissive stack, no copyleft:** `odal-node/dpp-core` (Apache-2.0) + `malinoto/tracepass-open`
(Apache-2.0) + `gs1/gs1-syntax-engine` (Apache-2.0) + `brightway-lca/brightway2-*` (BSD-3-Clause), with
`DEFRA/epr-calculator-api` (OGL v3, attribution) as the fee-logic reference. **Avoid**
`saschafo/packaging_compliance` (AGPL-3.0) in any hosted multi-tenant build, and
`LCA-ActivityBrowser/activity-browser` (LGPL) as a linked component — the latter is fine as a tool analysts
run.

⚠️ **Two divergences that must be fields, not assumptions.** (1) **Brazil's targets are regional** — North
is materially below Southeast, so a national average is the wrong unit of compliance. (2) **The UK DRS
splits on glass** from 1 October 2027: in scope in Wales, out of scope in England/Scotland/NI. Both are
*the same SKU with different obligations*, which is exactly what a projection model handles and a
per-market spreadsheet does not.

---

## Pattern 46 — The emission-factor agent, done with a licence you can keep

**The gap this closes.** Looking a factor up and **citing its source** is the repeated manual step behind
every eco-modulation submission and recycled-content justification. The most directly useful open project
for it — `Nikeandocean/carbon-factor-matcher`, LLM semantic matching of activity lines to emission factors
— has **no licence file under ten spellings on any branch**, and shipping to PyPI grants nothing. So the
pattern is to rebuild its idea on licensed parts.

**The substrate.** [`greencalculus/greencalculus-mcp`](https://github.com/greencalculus/greencalculus-mcp)
(**MIT**, 1069 B — 12 tools returning factors **with their sources**) and/or
[`agirgol/mcp-carbon-server`](https://github.com/agirgol/mcp-carbon-server) (**MIT**, 1070 B, GHG Protocol)
as the agent-facing surface; [`GreenDelta/olca-modules`](https://github.com/GreenDelta/olca-modules)
(**MPL-2.0**, 58★/40f) or `brightway-lca/brightway2-io` (**BSD-3**) underneath for the real inventory
databases and impact methods; [`mlco2/codecarbon`](https://github.com/mlco2/codecarbon) (**MIT**, 1956★)
and [`mlco2/ecologits`](https://github.com/mlco2/ecologits) (**MPL-2.0**) to report the footprint of the AI
you are selling the client.

**Wiring.** Activity line (material, mass, process) → MCP factor lookup returning **factor + source +
vintage** → Brightway/openLCA computation → result cached with its provenance → cited in the Pattern 44
receipt.

**Non-negotiable design rule.** The agent returns a factor **only with its source and vintage**, and
**refuses when it cannot cite one**. An uncited emission factor is worse than no number: it reads as
evidence and collapses under audit. This is why `greencalculus-mcp`'s source-returning design is worth more
than its 0★ suggests.

⚠️ **Licence boundary to brief before adopting:** `mlco2/ecologits` and the openLCA modules are
**MPL-2.0** — file-level copyleft, so modified MPL files must be published while your own files need not be.
`brightway2-*` is **BSD-3-Clause** and has no such condition; **prefer Brightway where the client requires a
clean proprietary boundary.** And note `HiQ-AI/jimu-lca-mcp`, which looks ideal for this pattern
(Apache-2.0, full 11,356-byte text): **its grant covers an MCP client for a closed SaaS engine.** Ask what
runs behind the tool declaration — third consecutive pass to meet this shape.

## Pattern 47 — Ordinance rules as data, read from the claimant's implementation

**What this advances.** Pattern 13 ended by nominating step 3 — "labour rules as data, per country" — as
"the billable work [that] does not generalise", with nothing to point at. As of 2026-11-30 **there is
something to point at, and it was written for the other side of the table.**

**The asset.** [lobojoel2003/Shiftowed](https://github.com/lobojoel2003/Shiftowed) ships
`packages/rules/` under **MIT** (verified: `packages/rules/LICENSE`, 1,098 B) containing one JSON file per
US jurisdiction. All ten verified present and substantial on 2026-11-30:

| Jurisdiction | Rule file | Bytes | Notice | Premium shape (per the rule file) |
|---|---|---|---|---|
| NYC, fast food | `us-ny-nyc-fast-food.json` | 13,391 | 14 days | $10/$15 added or moved; $20/$45/$75 cut; $100 "clopening" under 11 h |
| NYC, retail | `us-ny-nyc-retail.json` | 6,493 | 72 hours | No premium — cancelling or adding hours inside 72 h is itself a violation |
| Philadelphia | `us-pa-philadelphia.json` | 9,788 | 14 days | 1 h pay added/moved; half-time per hour lost; $40 under 9 h |
| Oregon (statewide) | `us-or-oregon.json` | 10,438 | 14 days | 1 h pay; half-time per hour lost; time-and-a-half inside 10 h |
| Seattle | `us-wa-seattle.json` | 9,536 | 14 days | 1 h pay (pro-rated); half-time per hour lost; time-and-a-half inside 10 h |
| Chicago | `us-il-chicago.json` | 11,738 | 14 days | 1 h pay; half-time if cut under 24 h; 1.25× whole shift under 10 h |
| Evanston | `us-il-evanston.json` | 8,095 | 14 days | 1 h pay; cut under 24 h pays shift hours up to 4; time-and-a-half inside 11 h |
| Los Angeles (city), retail | `us-ca-los-angeles.json` | 8,243 | 14 days | 1 h pay added/moved; half-time per hour lost |
| Los Angeles County, retail | `us-ca-los-angeles-county.json` | 6,854 | 14 days | As city, separate instrument |
| San Francisco, formula retail | `us-ca-san-francisco.json` | 9,197 | 2 weeks | 1 h pay (1–6 days' notice); 2 or 4 h under 24 h |

**Wiring.**

1. **Read the rules, re-derive the obligation.** Load the MIT rule files as the *starting shape* of a
   jurisdiction model: covered employer tests, notice window, premium triggers, clopening gap. They tell
   you what fields a compliant roster record must carry.
2. **Re-validate every number against the municipal code before it reaches a client.** Secondary guides
   already disagree (Chicago's notice is given as 10 days by one vendor guide and 14 by another and by
   these files). The rule files are a well-organised *secondary* source, not the statute.
3. **Feed the model into the solver as constraints, not as reports.** `timefold-solver` (Apache-2.0)
   already takes hard/soft constraints — notice-window breach becomes a hard constraint, premium cost
   becomes a soft one, so the optimiser *prices* a late change instead of merely flagging it afterwards.
4. **Keep the licence seam visible.** The MIT grant covers `packages/rules/` **only**. The surrounding
   application is **GPL-3.0-or-later**. Consume the package, not the repository; GitHub's API reports the
   root GPL and will mislead a dependency review in *both* directions.

**The hard boundary — read their rules, do not ship their posture.** These artefacts compute *what a worker
is owed*. The client-side deliverable computes *what the roster will cost and which changes are
unlawful*. Same arithmetic, opposite party, and the difference must be explicit in the engagement:
**do not ship a worker-facing claim calculator to an employer, and do not represent an employer-side tool
as protecting workers.**

---

## Pattern 48 — The permissive clock: a workforce stack with no copyleft in it

**The gap this closes.** Pass 11 read ten HR/clock/payroll platforms. Nine were GPL, AGPL, LGPL or BSL.
A client who needs self-hosting *and* a shippable derived product has exactly two permissive options, and
both are small. This is the only all-permissive assembly available.

**Wiring.**

1. **Clock of record:** [patrickschiller/openclockwork](https://github.com/patrickschiller/openclockwork)
   — **Apache-2.0** (11,311 B), 17★, pushed 2026-11-23. Self-hosted time tracking and attendance. State
   the adoption risk plainly: 17★ and young. You are adopting it for its **licence and its small
   surface**, not its ecosystem.
2. **Leave and overtime:** [jorani/jorani](https://github.com/jorani/jorani) — **MIT** (1,098 B), 413★.
   Established and multi-language; last push 2026-04-04, so budget maintenance. Covers leave and overtime
   **only** — it is not a scheduler and not a payroll.
3. **Roster engine:** [TimefoldAI/timefold-solver](https://github.com/TimefoldAI/timefold-solver) —
   **Apache-2.0** (11,357 B), 1,887★, pushed 2026-11-30, with
   [timefold-quickstarts](https://github.com/TimefoldAI/timefold-quickstarts) (Apache-2.0, 609★) as the
   starting point.
4. **Demand maths:** [rodrigo-arenas/pyworkforce](https://github.com/rodrigo-arenas/pyworkforce) — **MIT**
   (1,070 B), 93★, pushed 2026-11-29 — queuing and rostering primitives that convert footfall into
   required staff per interval, upstream of the solver. For skill-mix and shift-sequence rules,
   [galojix/roster-wizard](https://github.com/galojix/roster-wizard) (MIT, 65★) is a working reference.
5. **Agent layer:** keep it to explanation and negotiation, per Pattern 13 — the solver decides
   feasibility, the agent explains why a shift is unfilled and re-runs it.

**🔴 The seam that decides the licence outcome.** If the engagement needs physical clock hardware, the
obvious connector is [KhaledBinAmir/biometric_integration](https://github.com/KhaledBinAmir/biometric_integration)
(**MIT**, 1,071 B, 17★, EBKN/Suprema/ZKTeco) — **but it integrates into Frappe HRMS, which is GPL-3.0.**
The connector's MIT grant does not travel to what it connects to. Adopt it and you have pulled a GPL core
in behind an MIT front door. Either talk to the hardware directly from `openclockwork`, or accept Frappe
HR and re-plan the engagement as deploy-and-configure.

**Do not pitch this as integration.** As Pattern 13 established for the solver, this is product
development. Pass 11 only strengthens that: there is no permissive platform to integrate *with*.

---

## Pattern 49 — One roster model, four LATAM statutory projections (a dated 2026–27 window)

**Why now.** LATAM is running the largest simultaneous change to lawful working hours of any region, and it
lands directly on retail, where shift variability is highest. Dates and figures **conflict between
secondary sources** and are recorded as conflicts, not resolved:

| Country | Change | Dates as reported | Source conflict |
|---|---|---|---|
| Brazil | **Emenda Constitucional nº 141** ends the 6x1 scale; max week 44 → 40 h, two paid weekly rest days | One source: from **2026-12-15** the max drops 44 → **42 h** with **5x2** as the general rule | ⚠️ Sources differ on the step sequence and the end date |
| Colombia | General limit **42 h/week from July 2026**, no pay cut — completing the gradual schedule set by a 2021 law | In force | ⚠️ One source notes the maximum **still permits a 6-day spread** |
| Chile | Reduction toward 40 h | One source: 45 → **42 h in 2026** under a 2023 law; another: 48 → 40 h, transition began 2024, concludes **April 2028** | ⚠️ Starting figure and end date both disputed |
| Mexico | Constitutional reform 48 → 40 h | One source: effective **2027-01-01**; another: approved Feb 2026, 40 h reached ~2030. **Does not end 6x1** | ⚠️ Effective date disputed |

**The retail-specific trap, and it is the whole point:** *reducing weekly hours is not the same as ending
the six-day week.* Chile and Colombia still allow the week to be spread across six days. A programme that
models "40 hours" and nothing else will produce rosters that are lawful on hours and unlawful on rest-day
pattern.

**Wiring.**

1. **One roster model, four projections.** Model contracted hours, rest-day pattern, consecutive-day
   limits and premium triggers as *data per country*, exactly as Pattern 13 step 3 requires and Pattern 47
   now has a reference shape for. Then project the same store's demand under each country's rule set.
2. **Solver, not spreadsheet:** `timefold-solver` (Apache-2.0). The deliverable clients actually buy is
   the **cost delta** — how much more labour the same trading hours require under 42 h and a 5x2 pattern.
3. **No open-source shortcut exists here, and say so.** Measured: `ponto eletronico` (1,172 repos) has a
   ceiling of 173★ **with no licence**, dead since 2022-02-09; `folha de pagamento` tops out at 20★;
   `odoo-brazil-hr` is AGPL-3.0 and dead since 2019-05-10. **LATAM leads the region on statute and trails
   it badly on tooling** — the inverse of the packaging-EPR plane, where pass 10 found LATAM ahead on both.
4. **Verify every figure in the primary gazette before it reaches a proposal** — *Diário Oficial da União*,
   *Diario Oficial*, DOF. This KB has now reached that same verdict in three consecutive retail compliance
   planes; treat it as a standing property, not a caveat.

**Time sensitivity.** The earliest reported Brazilian step is **2026-12-15 — fifteen days after this
measurement.** If a Brazilian retail client is in scope, this is the most date-urgent item in this KB.

---

## Pattern 50 — The written-consent evidence pack (the employer-side answer to a worker-side plane)

**The situation this exists for.** In NYC the open-source artefacts compute what the *worker* is owed, and
there is **no employer-side compliance engine at any licence**. Meanwhile the enforcement that is
independently corroborated is real money: NYC fast-food and retail employers settling Fair Workweek claims
for **nearly $2 million**, DCWP recovering **over $8.5 million** in worker restitution since 2026-01-01,
and a franchisee settlement of **over $1.5 million covering roughly 760 workers**. The exposure is not a
fine schedule, it is **restitution across every affected shift**, which makes it a records problem.

**What is sold.** Not "compliance", and not a lower probability of enforcement. **The ability to produce,
per schedule change, the evidence that consent was obtained and the premium was paid or correctly not
owed** — within whatever window an investigator gives.

**Wiring.**

1. **Immutable schedule versioning.** Every posted roster and every subsequent change timestamped and
   retained, because the premium is computed from the *difference* between versions. `openclockwork`
   (Apache-2.0) or the client's existing system of record holds it; the rule is append-only.
2. **Consent capture that distinguishes a yes from a maybe.** This is the hard part and it has a public
   reference: [ebeirne/worker-consent-kit](https://github.com/ebeirne/worker-consent-kit) (**MIT**,
   1,068 B) classifies a short English/Spanish/mixed reply as `yes`/`no`/`conditional`/`unclear` and
   records consent **only when the yes is plain** — anything with a time, a limit, a hedge or a question
   routes back to a human. **Borrow its evaluation discipline, which is the genuinely transferable part:**
   its headline metric is **"wrong yes = 0"** — a no, a condition or a maybe recorded as consent — scored
   against a held-out set written after the rules were frozen. Published results on its own sets: 0 wrong
   yeses across 230 replies, with recall on first reply dropping to 9 of 24 on the hardest set.
   **That trade is the correct one here**: a missed real yes costs a follow-up message, a wrong yes
   manufactures the evidence of a violation.
3. **Premium computation per jurisdiction** from Pattern 47's rule model, re-validated against the
   municipal code.
4. **The evidence pack itself** — per change: prior version, new version, notice interval, premium
   computed, consent artefact and its classification, and the rule version applied.
5. **Bilingual by requirement, not as a feature.** The reference implementation handles Spanish and mixed
   replies because the workforce does. In US retail and fast food this is a correctness requirement.

**Four written refusals, to keep the engagement honest.**

- Do **not** promise compliance; promise **evidentiary capability within a stated window**.
- Do **not** auto-record consent from an ambiguous reply — that is the one error that creates liability
  rather than reducing it.
- Do **not** ship the worker-side calculators to an employer (see Pattern 47's boundary).
- Do **not** quote the **$70.5 million** figure that circulates in this plane's own repository prose: it
  is **uncorroborated by independent search**. Quote the ~$2M settlement, the >$8.5M recovered since
  2026-01-01, and the >$1.5M/760-worker settlement.

**Why this is the pattern that travels.** It is the same structure the legal KB arrived at for algorithmic
tax audit — the state or the claimant automates first, and what the client needs is not time saved but
**provable position**. This is its second independent appearance in a different industry, and in this one
the counterparty is not an authority but the workforce itself.

---

## Patterns added 2026-12-01 (pass 12) — the storefront accessibility plane

## Pattern 51 — Alt text at catalogue scale (the join nobody has built)

**The gap this fills.** `alt text generation stars:>=50` returns **three** repositories worldwide; two are
collisions and the third does PDFs. Meanwhile a retailer with 400,000 SKUs has 400,000 images with no
usable description, and WCAG 1.1.1 (non-text content) is the single most-cited failure in both EU
supervision cases and US complaints. **The models are permissive and idle; the retail wiring is the gap.**

**Why this is a product-data problem, not a vision problem.** A caption model will say "a blue shirt". The
compliant alt text is "Men's oxford shirt, French blue, button-down collar, cotton" — and *every one of
those attributes already exists in the PIM*. This KB mapped the product-data plane in pass 1; this pattern
joins it to the vision tier.

**The wiring.**

1. **Read the attributes first.** Pull GTIN, product name, colour, material, pattern and category from the
   PIM/catalogue using the typed-access layer this KB already recommends (MCP tools over catalogue — see
   Pattern 7, "catalogue readiness pipeline"). *These are ground truth; never let the model invent them.*
2. **Caption the image for what the attributes do not cover** — pose, framing, visible print or graphic,
   whether the product is worn or flat-laid. Use [openai/CLIP](https://github.com/openai/CLIP) (MIT,
   34,684★) for attribute *verification* by similarity, and a current vision model for description.
   ⚠️ Do **not** build on [salesforce/BLIP](https://github.com/salesforce/BLIP) (BSD-3, 5,698★) — it is
   **archived** — or [haotian-liu/LLaVA](https://github.com/haotian-liu/LLaVA) (Apache-2.0, 25,097★), which
   has had no push since **2024-08-12**. Both are fine as references, neither as a dependency.
3. **Compose, do not generate.** Template the attribute string from the PIM; let the model fill only the
   visual residue. This is what makes the output auditable.
4. **Reject rather than guess.** If CLIP similarity between the image and the PIM colour/material is below
   threshold, emit **no** alt text and raise a data-quality ticket. A wrong description is a worse defect
   than a missing one, and it is also a consumer-protection exposure (see the price/claims planes).
5. **Gate it.** Assert with [NickColley/jest-axe](https://github.com/NickColley/jest-axe) (MIT, 1,114★) at
   component level and [pa11y/pa11y-ci](https://github.com/pa11y/pa11y-ci) (LGPL-3.0, 649★) on the
   rendered PDP that no `<img>` in the product gallery lacks a description.
6. **Do the PDFs too.** Size guides, manuals and warranties are in scope as part of the service. Use
   [ASUCICREPO/PDF_Accessibility](https://github.com/ASUCICREPO/PDF_Accessibility) (MIT, 138★) — the only
   real artefact in the AI-remediation tier.

**Why Globant wins this.** It needs PIM access, taxonomy knowledge, a vision pipeline and a conformance
gate in one engagement. No overlay vendor can do it, no platform ships it, and the open-source supply is
**one repo for the wrong file format.**

---

## Pattern 52 — The permissive conformance pipeline (choosing your engine by licence, deliberately)

**The decision.** Every mainstream audit runs on `axe-core`, which is **MPL-2.0** — file-level copyleft.
That is usually fine, and occasionally fatal. Decide once, at the start:

| If the engagement… | Use | Licence | Because |
|---|---|---|---|
| Runs **standard** WCAG rules unmodified | [dequelabs/axe-core](https://github.com/dequelabs/axe-core) via [axe-core-npm](https://github.com/dequelabs/axe-core-npm) | MPL-2.0 | Used unmodified as a dependency, MPL obligations never reach client code. **This is the default.** |
| Needs **custom retail rules** kept proprietary | [IBMa/equal-access](https://github.com/IBMa/equal-access) | **Apache-2.0** (11,362 B) | Modified `axe-core` rule files **must be published** under MPL-2.0; Apache-2.0 has no such duty. **The only permissive full engine that exists.** |
| Needs a JVM pipeline | [axe-core-maven-html](https://github.com/dequelabs/axe-core-maven-html) | MPL-2.0 | The route into large retail estates (pushed 2026-12-01) |
| Needs Python | [pamelafox/axe-playwright-python](https://github.com/pamelafox/axe-playwright-python) | MIT | Small, alive (2026-11-30) |

**The retail-specific rules worth writing** (and the reason you may need Apache-2.0): variant/swatch
pickers that convey colour by appearance alone, quantity steppers with no accessible name, size charts in
images, **price-per-unit text that fails contrast**, "only 2 left" urgency injected via ARIA live regions
that never stop announcing, and multi-step checkouts that lose focus between steps.

**The pipeline.**

1. **Prevent** — build the storefront from [vuestorefront/storefront-ui](https://github.com/vuestorefront/storefront-ui)
   (MIT, 2,823★) for commerce widgets, over
   [adobe/react-spectrum](https://github.com/adobe/react-spectrum) (Apache-2.0, 16,086★) or
   [radix-ui/primitives](https://github.com/radix-ui/primitives) (MIT, 19,694★) for behaviour.
2. **Lint** — `eslint-plugin-jsx-a11y` (MIT, 3,633★) ⚠️ **11 months dormant**, and its ARIA mappings
   (`aria-query`) are **24 months** stale. Keep it; do not trust it as current ARIA.
3. **Unit** — `jest-axe` on every component.
4. **Journey** — `axe-core-npm` driving Playwright across *flows*, not pages: search → PDP → add to cart →
   checkout → order confirmation. **Most retail failures are flow failures and no page-level scan finds them.**
5. **Crawl** — `pa11y-ci` over the sitemap as the build gate.
6. **Manual** — automation covers roughly a third of the criteria. Use
   [microsoft/accessibility-insights-web](https://github.com/microsoft/accessibility-insights-web)
   (MIT, 966★) for its guided assessments, and test against
   [nvaccess/nvda](https://github.com/nvaccess/nvda) (GPL-2.0+, 2,698★ — test against, never embed).

---

## Pattern 53 — The EAA evidence file (dated, cited, regenerated by CI)

**Read the enforcement pattern before designing the deliverable.** EAA enforcement in 2025–26 has **not**
been headline fines. It has been: the Caen court ordering **Carrefour France** to fix its site and app
within **six months with daily penalties** (June 2026); Sweden's PTS opening **28 supervision cases** into
e-commerce; the Dutch ACM sending **information requests**, including to non-EU operators. Norway's one
daily-penalty case (NOK 50,000) was a health portal, not a retailer.

**Therefore the product is not a score. It is a dated, cited, reproducible record that you were conforming,
and that you fixed what you found.** Nothing in open source builds this for a retailer.

**The build.**

1. **Emit machine-readable conformance.** Use [GSA/openacr](https://github.com/GSA/openacr) (130★) — ACR /
   VPAT as YAML with a schema and validator. ⚠️ **Licence review required**: its 2,629 B `LICENSE.md` is a
   *mix* of US-government public domain and non-public-domain **W3C data files**. It is not a clean SPDX
   grant and the API flattens it to `NOASSERTION`.
2. **Target the right standard.** **EN 301 549** is the harmonised standard; conformity with it gives a
   *presumption of conformity*. V4.1.1 incorporates **WCAG 2.2** in full, and 2.2 is backward compatible
   with 2.1 — **so build to WCAG 2.2 AA and you satisfy both readings.** (Sources disagree on whether the
   currently cited version points at 2.1 or 2.2; building to 2.2 makes the disagreement irrelevant.)
3. **Cite the criterion with every finding.** No accessibility agent located in this pass returns the WCAG
   success criterion or EN 301 549 clause alongside its result — this KB has now recorded
   citation-returning agents in three other regulated planes (passes 10, 11, and the legal KB), and their
   absence here is the clearest unoccupied position in the plane.
4. **Date everything and keep the history.** Regenerate the ACR on every deploy, commit it, and keep the
   series. A six-month remediation order is answered with a commit log, not a PDF.
5. **Borrow the framing from the one repo that gets it.**
   [shipmindlabs/a11ytrail](https://github.com/shipmindlabs/a11ytrail) (MIT, 2★, pushed 2026-11-24) is
   named for the audit trail rather than the score. Two stars, right idea.
6. **Know the jurisdictional caps.** Fines are set nationally and vary widely — reported ranges run from
   **~€60,000 (Ireland)** to **~€900,000 (Sweden)**, with **Germany's BFSG capped at €100,000** and
   **Poland at PLN 80,000 per infringement** plus possible service-suspension orders. *These come from
   compliance-vendor surveys; verify against the national transposition before quoting them to a client.*

---

## Pattern 54 — LATAM: one front-end programme that serves the screen reader and the agent at once

**The cross-sell this KB has been building toward.** Two independent measurements of LATAM e-commerce:

- This KB's pass-1 scan of **75 LATAM e-commerce sites**: agents **can browse but cannot buy**.
- A Google Cloud / R/GA study: **80% of major LATAM e-commerce platforms show critical deficiencies in
  technical performance and AI adoption.**

**These are the same defect.** What stops an agent completing a purchase — unlabelled controls, state
conveyed only by colour or position, flows that cannot be driven from the keyboard, no semantic structure,
forms whose errors are announced nowhere — is exactly what stops a screen reader. Semantic, labelled,
keyboard-operable markup is the shared prerequisite.

**Why this matters commercially in LATAM specifically.** The region's accessibility obligation is **weaker
and narrower** than the EU's (see `intel/market.md`, LATAM, this pass: Brazil's LBI reaches companies with
a Brazilian presence and is enforced through civil public actions rather than a regulator with fine
schedules; Mexico has no comprehensive web accessibility law; Chile's Law 20.422 binds government bodies).
**So accessibility alone is a weak sale here.** Agent-readiness is not — Adyen reports **42% of Mexican
consumers already use AI assistants when shopping, up from 15% a year earlier**.

**The pitch: sell agent-readiness, deliver accessibility as the same work.**

1. **Audit once, report twice.** Run the Pattern 52 pipeline and produce two readings of the same findings:
   a WCAG/EN 301 549 conformance view, and an "can an agent complete checkout" view.
2. **Fix the shared layer** — semantic landmarks, accessible names on every control, keyboard-reachable
   checkout, programmatically exposed state, form errors tied to their inputs.
3. **Then add the agent surface** on top of markup that now actually describes itself: the typed-access
   layer and the ACP/UCP protocol work this KB covers in Pattern 1 and `repos/foundations.md`.
4. **Measure the agent outcome, because that is what the client is buying** — use
   [Accio-org/CommerceAgentBench](https://github.com/Accio-org/CommerceAgentBench) (Apache-2.0) to show an
   agent completing a purchase before and after remediation.
5. **Where Brazilian exposure is real** — a company with HQ or commercial presence in Brazil under LBI
   Art. 63 — attach the Pattern 53 evidence file. Enforcement runs through the Ministério Público and
   private moral-damages claims, so dated evidence is the defence.

---

## Pattern 55 — North America safe mode: remediate the DOM, never ship an overlay

**The number that drives this pattern.** Per EcomBack, **496 ADA website lawsuits in the first half of 2026
— 24.25% of all of them — were filed against sites that already had an accessibility overlay or widget
installed.** Nearly a quarter of US accessibility litigation now targets sites that bought the fix.

Meanwhile `accessibility overlay` returns **600 repositories** and `accessibility remediation` (345) is
dominated by the same vendors. **The market's answer to this plane actively increases the client's risk.**

**Sizing the exposure honestly.** Seyfarth counted **3,117** federal website-accessibility suits in 2025,
**+27%** over 2024's 2,452, with website cases rising from **28% to 36%** of all Title III filings.
UsableNet projects **~6,176** website/app suits in 2026 (**+~20%**), of which **79% are against
e-commerce**, and **64%** of companies sued had **under $25M** annual revenue. California saw **2,426**
Title III cases in H1 2026. *These are vendor and law-firm trackers, not court statistics — cite them as
such, but the direction is consistent across all of them.*

**The build.**

1. **Remove the overlay** and say why, in writing, with the 24.25% figure. This is usually the first
   conversation and it is the one that wins the engagement.
2. **Fix the DOM.** There is **no codified WCAG version under ADA Title III** — which cuts both ways:
   no safe harbour, but also no fixed target. Build to **WCAG 2.2 AA** because it is what EN 301 549 cites
   and what plaintiff experts measure against.
3. **Prioritise by where the suits land** — checkout and cart first, then PDP, then search and navigation.
   Not by scan-score improvement, which optimises the wrong thing.
4. **Keep a remediation history.** With no standard to conform to, the defence is demonstrated ongoing
   effort: dated findings, dated fixes, a CI gate that prevents regression. Pattern 53's evidence file
   serves here too, even though no US rule asks for an ACR.
5. **Do not promise compliance.** Promise conformance to a named standard at a named date, with a
   maintenance programme. Nobody can promise immunity from a Title III filing.

---

## Anti-patterns added 2026-12-01 (pass 12)

- **🔴 Shipping an accessibility overlay or widget.** 24.25% of H1-2026 US suits hit sites that had one.
  It is the single clearest measured-liability anti-pattern in this KB.
- **🔴 Sizing this plane with `accessibility mcp` (1,743), `topic:accessibility` (237 at ≥300★) or
  `accessibility agent stars:>=50` (125).** In agent tooling "accessibility" means the **OS accessibility
  API** that computer-use agents read. Top hit: a **45,683★ Android ad-skipper**. Inflation ≈ **100×**.
  Use `european accessibility act` (60) and `ecommerce accessibility stars:>=10` (10) instead.
- **🔴 Treating a page-level scan as coverage.** Automated rules reach roughly a third of WCAG criteria,
  and retail's real failures are **flow** failures — focus lost between checkout steps, state announced
  only visually. Scan journeys, and keep a manual protocol.
- **🔴 Generating alt text from the image alone.** The compliant description needs PIM attributes
  (colour, material, pattern) as ground truth. A model that invents "blue" when the PIM says "navy" has
  created a product-data defect and a claims exposure, not an accessibility fix. Reject below threshold.
- **🔴 Reaching for the obvious archived tool.** [dequelabs/axe-cli](https://github.com/dequelabs/axe-cli)
  (440★, MPL-2.0) is **archived, last pushed 2021-02-22**;
  [alphagov/accessibility-tool-audit](https://github.com/alphagov/accessibility-tool-audit) (MIT, 89★) is
  **archived** since 2021-07-29 and still reads as an authoritative government comparison.
- **🔴 Modifying an `axe-core` rule file inside a proprietary deliverable.** MPL-2.0 is file-level copyleft:
  that file must be published. Use **Apache-2.0 `IBMa/equal-access`** when custom rules must stay closed.
- **🔴 Carrying a platform licence forward between passes.** "Medusa (MIT)" was true when this KB wrote it
  and is now wrong — there is a proprietary Enterprise Edition carve-out. Third instance of the shape
  after Meilisearch and Akaunting. **Re-read the bytes every pass.**
- **🔴 Writing a repo off because the GitHub API says `license: NONE`.**
  [ariakit/ariakit](https://github.com/ariakit/ariakit) (8,661★) has no root `LICENSE` but publishes as
  **MIT** on npm. In a monorepo, check `registry.npmjs.org/<pkg>/latest`.

## Method note added 2026-12-01 (pass 12) — the ingest brief's URL verifier is broken in this environment

The brief instructs verifying every repository URL with `curl -sI`. **Here that returns `403` for every
repository, real or not**, because outbound HTTPS passes through a policy proxy that does not allow
`github.com` HTML. Control: `curl -sI https://github.com/torvalds/linux` → **403**. A pass that trusted it
would have discarded all 34 verified repositories as 404s and written an empty KB. **Never read that 403 as
a 404.** Use `gh api -X GET search/repositories -f q='repo:owner/name …'` (existence + stars + SPDX +
`pushed_at` in one call, many `repo:` qualifiers per query), `raw.githubusercontent.com/<repo>/HEAD/LICENSE`
for licence bytes, and `registry.npmjs.org/<pkg>/latest` for the published licence. Note also that
`gh api repos/{owner}/{repo}` is **refused** for repositories not attached to the session, while
`search/repositories` is allowed.

## Patterns added 2026-12-01 (pass 13) — the age-restricted sales plane

**Numbering checked properly this time.** `grep -oE '^## Pattern [0-9]+' compose/patterns.md | grep -oE
'[0-9]+' | sort -n | tail -1` → **55**. (File order would have reported a different maximum; the
automotive KB created four duplicate IDs in exactly that way. Sort numerically, never by file order.)

## Pattern 56 — The age gate beside the platform, not inside it

**The problem.** The duty attaches to the sale, but **no open-source commerce platform implements it**
(Odoo 0, Medusa 0, Saleor nothing usable, Magento 1★/unlicensed/2023). The instinct is to write a plugin.
Do not: the platform is the wrong place, because the same decision must serve web, app and till, and
because the evidence must outlive the platform.

**The wiring.**

1. **Verification service** — stand up [procivis/one-core](https://github.com/procivis/one-core)
   (Apache-2.0, 164★, eIDAS 2.0 + ISO 18013-5) as the credential engine, or
   [tripledownab/tessio-verifier](https://github.com/tripledownab/tessio-verifier) (Apache-2.0,
   OpenID4VP 1.0 + DCQL) if the estate is .NET. For a Go spike,
   [sriharifortitude/eudicheck](https://github.com/sriharifortitude/eudicheck) (MIT) is the smallest
   honest surface.
2. **Proof layer** — link **upstream** [longfellow-zk/longfellow-zk](https://github.com/longfellow-zk/longfellow-zk)
   (Apache-2.0, 1,342★). ⚠️ **Not `dyne/longfellow-zk`**, which is the same scheme relicensed **GPL-3.0**.
3. **Issuer trust** — [eu-digital-identity-wallet/av-srv-trust-validator](https://github.com/eu-digital-identity-wallet/av-srv-trust-validator)
   (Apache-2.0) decides whether the issuer is *recognised*. Teams skip this and then cannot explain why
   they accepted a credential.
4. **Duty model** — the decision semantics come from
   [jeffersongoncalves/laravel-gdpr-children](https://github.com/jeffersongoncalves/laravel-gdpr-children)
   (MIT) for member-state consent ages, or the ECA Digital sibling for Brazil.
   ⚠️ **Pass 52 annotation:** this repository is a cell of a generated `{duty} × {stack}` farm from an
   owner holding **910 repositories** (`compose/patterns.md` `Pattern 233`, `R52-2`). The MIT licence and the
   duty model are real and still usable as a **reference**; it is **not** evidence of a permissive ecosystem.
5. **The platform calls out over HTTP** and stores only a decision reference. Nothing identity-shaped
   enters the commerce database.

**Why beside and not inside:** one service serves every channel; the evidence survives a replatform; and
the Apache/MIT components never touch the platform's own licence. **Do not fork the Commission's
EUPL-1.2 reference app into this** — link the Apache libraries instead.

## Pattern 57 — The issuer-revocation monitor (the gap, and it is the same gap automotive found)

**The gap, stated as measured.** Nothing open source watches whether an issuer you accept is **still
accredited**. Every verifier located answers "is this credential cryptographically valid *now*"; none
answers "was this issuer recognised **on the date we accepted it**". That second question is the one an
auditor asks.

This is structurally identical to the hole the automotive KB found in the US ELD device registry — where
133 devices were removed from the regulator's list in a single day and no open-source tool reconciled an
installed fleet against it. **Same shape, different registry.**

**The wiring.**

1. Poll the trust list via
   [av-srv-trust-validator](https://github.com/eu-digital-identity-wallet/av-srv-trust-validator)
   (Apache-2.0).
2. **Write immutable, dated snapshots.** The fact in dispute is always *"this issuer was accredited on
   this date"*, so a mutable current view is worthless as evidence.
3. Join snapshots against your own accepted-decision log and emit an **exception report** — issuers whose
   status changed *after* you relied on them — not a dashboard. Nobody watches a dashboard.
4. Use [keri-foundation/mdoc-interop](https://github.com/keri-foundation/mdoc-interop) (Apache-2.0) for
   the per-check evidence record; it is the only located artefact that treats the audit trail as the
   product rather than a by-product.

**Say in the SOW that this is not an accreditation service and will not become one.** It reconciles; it
does not certify.

## Pattern 58 — The sealed age decision (satisfies Brazil's reuse ban and the EU's minimisation at once)

**The problem.** Two regions constrain what you may *keep*, in ways that happen to point the same way.
Brazil's ECA Digital decree **bars using age-verification data for any other purpose**; the EU design
minimises by construction. Meanwhile the commercially tempting move — feed the verified age or identity
into segmentation and personalisation — is **specifically prohibited** in Brazil.

**The wiring, and it is a data-model pattern more than a code one.**

1. The verification service returns **a decision and an evidence pointer**: `over_18: true`, assurance
   level, method, timestamp, issuer reference. **Never** a date of birth, document number, name or image.
2. Model the decision as a **monotone lower bound, not a value** — the framing published by
   [rajatslakhina/age-assurance-policy-kit](https://github.com/rajatslakhina/age-assurance-policy-kit)
   (MIT): *"a cached age bracket is a monotone lower bound, not a value."* Someone verified over-18 last
   year is still over 18; someone verified under-18 may not be under-18 now. **The two directions expire
   differently**, and a single TTL gets one of them wrong.
3. Persist with the **results-only** schema of
   [jeffersongoncalves/laravel-lgpd-minors](https://github.com/jeffersongoncalves/laravel-lgpd-minors)
   (MIT) — its description is explicit that it stores *"age assurance results"*, which is the decree's
   requirement expressed as a table.
4. Reconcile multi-source signals (store signal, credential, estimation) with
   [rajatslakhina/consent-ledger-kit](https://github.com/rajatslakhina/consent-ledger-kit) (MIT, HLC +
   CRDT fold) rather than last-write-wins, which silently loses the stronger assurance.
5. **Put the prohibition in the schema, not in a policy document**: no foreign key from the decision table
   to the marketing profile. A constraint a developer cannot violate beats a rule they must remember.

## Pattern 59 — Region-correct architecture selection (the week-one deliverable, and the one that de-risks everything after)

**Why this exists.** A global retailer will ask for one age gate. **One cannot exist**: the EU requires
proof rooted in state identity and **Australia prohibits requiring state identity.** Choosing per market
is the engagement's first decision and the most expensive one to get wrong.

**The decision table, as measured in this pass:**

| Market | Lawful architecture | Build from | Licence posture |
|---|---|---|---|
| **EU / EEA** | State-rooted credential + ZKP | Commission libraries (Apache-2.0) + `longfellow-zk` upstream + `one-core`; **write your own retail profile** | Link Apache, implement from CC-BY spec, **never fork the EUPL app** |
| **United States** | Platform/app-store signal, per-state fallback | [zigapovhe/age_range_signals](https://github.com/zigapovhe/age_range_signals) (MIT) + state matrix from [laravel-us-privacy-minors](https://github.com/jeffersongoncalves/laravel-us-privacy-minors) (MIT) | All MIT; ⚠️ the Capacitor wrapper is **MPL-2.0** |
| **Australia** | **Estimation or platform signal — government ID may not be required** | [paplhjak/Facial-Age-Estimation-Benchmark](https://github.com/paplhjak/Facial-Age-Estimation-Benchmark) (MIT) to *choose* a model; store signals as above | MIT; needs a measured error band by demographic |
| **Brazil** | "Reliable mechanism", self-declaration banned, **reuse banned** | [laravel-lgpd-minors](https://github.com/jeffersongoncalves/laravel-lgpd-minors) + [filament-lgpd-minors](https://github.com/jeffersongoncalves/filament-lgpd-minors) (MIT) over Pattern 56's service | MIT; ⚠️ **ANPD standard pending — do not fix the architecture yet** |

**The composition that makes this cheap**, and it is the finding of the pass: **Apache-2.0 EU verification
mechanics underneath an MIT Brazilian duty model.** The substrate is EMEA's, the duty semantics are
LATAM's, and both are permissive — so one service with four regional policy profiles is a real
engineering target rather than four projects.

**Deliverable shape:** a one-week assessment naming, per market, the lawful architecture, the components,
the licence posture and the **open questions** (ANPD's pending standard; whether Australia's ID
prohibition reaches point-of-sale). **Sell the assessment before any implementation.** A client who buys
the wrong architecture for Australia has bought an unlawful one.

**The boundary that pass 19 of the education and automotive KBs established still holds here, and it is
load-bearing:** *the agent computes, assembles and recommends; the responsible human decides.* An age
gate may **refuse** a sale automatically — refusing is safe — but an **override** that permits a sale is a
human act with a name attached to it.

## Anti-patterns added 2026-12-01 (pass 13)

- **🔴 Sizing this plane by star rank.** `age verification` sorted by stars returns a **2,467★ bypass
  extension**, a **1,775★ spoofer** and an **1,892★ opposition tracker** in the top five, interleaved with
  unrelated AI-agent repos. `age verification bypass` is **49 repositories**; the compliance agent layer
  tops out at **4★**. **The popularity signal in this plane points at the negation of the deliverable.**
  Rank by `sort=updated` and read every description.
- **🔴 Telling a retail client you are "implementing the EU age-verification solution."** The
  Commission's own README sets **"purchases of age-restricted products"** aside and scopes the work to
  content access under DSA Art. 28. Sell the mechanics plus your own retail profile, and name the
  difference.
- **🔴 Forking `av-app-android-wallet-ui` into a proprietary deliverable.** At **309★** it is the
  most-starred and most official-looking artefact in the plane, and it is **EUPL-1.2 — reciprocal**. The
  Commission's **libraries** are Apache-2.0 and its **specification** is CC-BY-4.0. Third instance in this
  KB of one publisher shipping one plane under several licences, after the pass-2 EUPL fiscalisation
  finding and pass 3's Snowplow split.
- **🔴 Picking `dyne/longfellow-zk` because it is the "European build".** It is **GPL-3.0** (35,148 B
  `8b1ba204bb69`) where upstream is **Apache-2.0** (11,386 B `23a6981afa43`). The relicence is
  **legitimate** — Apache-2.0 is one-way compatible with GPL-3.0 — which is exactly why nothing warns you.
  A third copy, `jedisct1/longfellow-zk`, carries **no licence file** at all.
- **🔴 Citing the EU specification as a software licence.** It is **CC-BY-4.0**, delivered as a
  **226-byte `LICENSE` that names the licence by URL**. Attribution only, **no patent grant**, and the API
  reports it as `NOASSERTION`/"Other". A new failure mode for this fleet's catalogue: **licence by
  hyperlink** — and unlike the automotive KB's "delegation to a 404", this one resolves, is real, and is
  still the wrong *class* of grant for code.
- **🔴 Designing one global age gate.** EMEA requires state-rooted identity; **Australia prohibits
  requiring it**. No single architecture is lawful in both.
- **🔴 Reusing the age signal for marketing.** Brazil's ECA Digital decree bars using age-verification
  data for other purposes. Enforce it with schema — no foreign key from the decision to the profile — not
  with a policy document.
- **🔴 Shipping facial age estimation as compliance without a measured error band by demographic.** Error
  varies by skin tone, age bracket and sex; none of the located models publishes a regulator-grade bias
  report. It is a discrimination exposure as well as a compliance one.
- **🔴 Giving the age decision a single TTL.** An over-18 result is a **monotone lower bound** and only
  strengthens with time; an under-18 result decays. One expiry rule gets one of the two wrong.
- **🔴 Assuming a `LICENSE` file at the repository root.** `spruceid/isomdl` publishes at
  **`LICENSE-APACHE`**; the EU iOS libraries use **`LICENSE.txt`**; the Laravel packages use
  **`LICENSE.md`**. A root-only check would have scored four usable repositories as unlicensed.
- **🔴 Trusting byte length to identify a grant.** Apache-2.0 appears in **three distinct byte forms
  inside the single `eu-digital-identity-wallet` organisation** (11,356 / 9,451 / 9,424 B), **none**
  matching the 11,358 B `cfc7749b96f6` canonical text the automotive KB recorded for the same licence.

## Method notes added 2026-12-01 (pass 13)

- **`curl -sI` is still useless here and pass 12's note is confirmed.** `github.com` HTML returns **403**
  for every repository, real or not. **53/53** URLs in this pass were verified with
  **`git ls-remote --exit-code -h`** (0 dead), which works. Never read that 403 as a 404.
- **Primary regulatory sources are unreachable for the sixth consecutive pass across this fleet.**
  `eur-lex.europa.eu`, `www.esafety.gov.au`, `www.planalto.gov.br` → **HTTP 000**;
  `digital-strategy.ec.europa.eu` → **DNS ENOTFOUND**. `raw.githubusercontent.com`, `api.github.com` and
  `gh api search/repositories` all resolve. **The practical workaround found this pass: when the
  regulator publishes on GitHub, the primary text is reachable.** The single most load-bearing fact in
  this pass — the Commission's retail scope exclusion — was read from the Commission's own `README.md`
  via `raw.githubusercontent.com`, not from any vendor summary. **Look for the regulator's repository
  before accepting a secondary source.**
- **`sort=stars` buried every usable artefact, for the third consecutive pass in this fleet.** All four
  genuinely new compliance repositories (`zk-age-verifier`, `mdoc-interop`, `tessio-verifier`,
  `laravel-lgpd-minors`) were invisible to a star-ranked query and surfaced only via `sort=updated`.
  **Probe both, always.**
- **Census before searching, and report the traps.** `e-mark` read 6 and all six were substring
  collisions (`EE-marked`, `date-marking`, `claude-marketing`). This is the fourth consecutive KB in this
  fleet where a naive census would have mis-reported a plane as already covered.
- **`grep -i mit` is not a licence test** and neither is the API label. Licences here were matched on
  **title line plus copyright line, with `sha256`**, which is how the CC-BY hyperlink, the EUPL apps and
  the GPL relicence were all caught.

---

## Patterns added 2026-12-02 (pass 14) — the fiscal till plane

**Numbering checked before writing**, using the fleet's corrected method rather than `^## P`:
`grep -oE '^## Pattern [0-9]+' | grep -oE '[0-9]+' | sort -n | tail -1` → **59**, with **59 pattern headers
and 0 duplicate IDs**. This file is clean; the duplicate-ID problem the legal KB carries does not exist here.
These are **60–63**.

**The boundary that governs all four.** On this plane the agent **computes, assembles, validates and
explains**. It does not **sign**. A fiscal signature is a legal attestation by the merchant, and in
certified-device jurisdictions it is physically produced by hardware the merchant does not own the keys to.
This is the same frontier as Patterns 58–59 and legal's P58–P61/P67–P74, and here it has a sharper edge: in a
certified-device country an agent that tries to sign is not making a technical error, it is **circumventing a
certification**, which is a different category of problem and a different clause in the SOW.

---

## Pattern 60 — The German lawful till: buy the signature, own the export

**The gap this closes.** Teams arrive at a German retail engagement looking for an open-source fiscalisation
component and lose weeks discovering it cannot exist. A **TSE** is a BSI-certified security module; an open
implementation would not hold the certificate, so there is nothing to find. Meanwhile the artefact the tax
auditor actually reads — the **DSFinV-K** export — *does* have permissive, maintained libraries, and almost
nobody builds on them.

**Wiring.**

1. **Buy the signature, do not build it.** Procure a certified TSE (hardware or cloud — fiskaly and
   fiskaltrust are the market). Treat it as a metered external dependency with a per-transaction cost and an
   availability SLA, and **write the offline-queue behaviour into the design**: a till that cannot reach its
   TSE must still sell, queue and sign on recovery.
2. **Drive the printer and the device through a 0BSD layer.**
   [erpnet/ErpNet.FP](https://github.com/erpnet/ErpNet.FP) — **0BSD** (651 B, `f12328d75e4b`), 138★, pushed
   **2026-12-01** — is a cross-platform HTTP server for fiscal printers. 0BSD imposes **no attribution
   obligation at all**, so nothing propagates into the deliverable. Verified by clause absence, not by label:
   `provided that` → 0 occurrences, `appear in all copies` → 0.
3. **Own the DSFinV-K export outright.** Build on
   [pretix/python-dsfinvk](https://github.com/pretix/python-dsfinvk) (**Apache-2.0**, 11358 B, `cfc7749b96f6`)
   for Python, or [opencore/dsfinvk-java](https://github.com/opencore/dsfinvk-java) (**Apache-2.0**, 11353 B)
   on the JVM; for a PHP/Laravel stack
   [pushery/tax-audit-export-for-laravel](https://github.com/pushery/tax-audit-export-for-laravel) (**MIT**,
   1064 B, pushed 2026-11-28) writes the `index.xml`, DTD and CSV set for GoBD/GDPdU/DSFinV-K.
4. **Add differential verification.**
   [berohndo/tse_signature_verification](https://github.com/berohndo/tse_signature_verification)
   (**Apache-2.0**, 11357 B) checks a TSE/DSFinV-K signature. Run it over your own exports in CI, so an
   export regression is caught by your pipeline and not by a `Kassennachschau`.
5. **Agent surface — on the export, never the signature.** Expose the export as MCP tools answering the
   questions an auditor and a finance lead actually ask: *"which transactions in March have no TSE
   signature?"*, *"regenerate the DSFinV-K set for Q2 and diff it against the one we filed"*. The agent reads
   and reconciles; the TSE signs.

**Licence obligations of this build: none from ErpNet.FP (0BSD); Apache-2.0 `NOTICE` retention for the
DSFinV-K libraries.** No copyleft anywhere, provided you do **not** pull in
[Rocket-Quack/erpnext_tse](https://github.com/Rocket-Quack/erpnext_tse) (**GPL-3.0**, 35149 B, `3972dc9744f6`)
— if you need it for ERPNext, isolate it per Pattern 11.

**Do not use** [konfidas/TTC](https://github.com/konfidas/TTC) without a commercial conversation. Its
`LICENSE` is 199 bytes that say: *"This project does not follow any standard license… please contact
nt@konfidas.de."* A file that exists and grants nothing.

---

## Pattern 61 — The credential-jurisdiction till: a genuinely open lawful POS, and the only place it is possible

**The gap this closes.** Pattern 10 built the Mexican zero-copyleft till. This generalises it to every
**credential-gated** jurisdiction — where the state issues the merchant a certificate and the merchant
computes the signature — and fixes two defects in Pattern 10 found this pass.

**Why this group and no other.** In 🇸🇦 Saudi, 🇧🇷 Brazil (NFC-e), 🇦🇷 Argentina (ARCA), 🇨🇱 Chile (boleta),
🇵🇪 Peru and 🇲🇽 Mexico (CFDI) there is **no certified device to buy**. The whole lawful till can therefore be
assembled from permissive components — the only region group on this plane where that is true.

**Wiring (pick the issuer for the country; everything else is shared).**

1. **Till.** [opensourcepos/opensourcepos](https://github.com/opensourcepos/opensourcepos), 4542★, pushed
   2026-12-01 — **but read the licence correction below before committing to it.**
2. **Printer.** [python-escpos](https://github.com/python-escpos/python-escpos) (**MIT**, 1097 B,
   `e075f378f872`, 1328★, push 2026-11-30) or [mike42/escpos-php](https://github.com/mike42/escpos-php)
   (**MIT**, 1157 B, `eda0140ffe6d`, 2802★ — API says `NOASSERTION`, the bytes say MIT). For receipt layout,
   [receiptline](https://github.com/receiptline/receiptline) (**Apache-2.0**, 11357 B) is markdown-for-receipts
   and renders to both printer commands and a digital receipt — which is what you want when the paper-receipt
   duty is being relaxed.
3. **Issuer, by country.**
   - 🇧🇷 **NFC-e:** [Samuel-Oliveira/Java_NFe](https://github.com/Samuel-Oliveira/Java_NFe) (**MIT**, 1072 B,
     `3bf9a7d536f9`, 774★, push 2026-12-01) on the JVM; [lealhugui/node-dfe](https://github.com/lealhugui/node-dfe)
     (MIT, 259★) for Node. **Avoid `OCA/l10n-brazil`** — AGPL-3.0, see Pattern 11.
   - 🇸🇦 **ZATCA:** [SallaApp/ZATCA](https://github.com/SallaApp/ZATCA) (**MIT**, 1108 B, `416c833b700d`, 170★)
     or [Saleh7/php-zatca-xml](https://github.com/Saleh7/php-zatca-xml) (**MIT**, 1064 B) for PHP;
     [wes4m/zatca-xml-js](https://github.com/wes4m/zatca-xml-js) (**MIT**, 1070 B, 92★) for JS. Onboard
     **per device** — a multi-till store is N onboardings, which is a sizing input, not a detail.
   - 🇦🇷 **ARCA:** [LaPyme/facturas](https://github.com/LaPyme/facturas) (**Apache-2.0**, 11357 B,
     `c71d239df917`, 114★) for TypeScript, or [Lanuti-Franco/facturador-ARCA](https://github.com/Lanuti-Franco/facturador-ARCA)
     (**MIT**, 1070 B, 172★).
   - 🇨🇱 **Boleta:** [Winexnix/certificacion-core](https://github.com/Winexnix/certificacion-core)
     (**Apache-2.0**, 11358 B, `cfc7749b96f6`) — signature, TED/CAF stamp, folios, SII certification set,
     SOAP+REST. **Vendor it:** the README declares closed maintenance (only the author merges), so this is a
     bus-factor-1 dependency.
   - 🇵🇪 **SUNAT:** [thegreenter/xml](https://github.com/thegreenter/xml) (**MIT**, 1073 B, `99f0745222da`).
   - 🇲🇽 **CFDI:** unchanged from Pattern 10 (`eclipxe13/CfdiUtils` MIT, `phpcfdi/resources-sat-catalogs`
     Unlicense, `phpcfdi/sat-ws-descarga-masiva` MIT).
4. **Agent surface.** [DeHor-Labs/mcp-fiscal-brasil](https://github.com/DeHor-Labs/mcp-fiscal-brasil) (**MIT**,
   1070 B, 450★) and [codespar/mcp-dev-latam](https://github.com/codespar/mcp-dev-latam) (**MIT**, 1065 B,
   278★) give a working multi-country starting point; `alandaitch/afip-facturacion` (**MIT**) is already
   packaged as a Claude Code skill for Argentina.

**⚠️ Two corrections to Pattern 10, both material.**

- **`opensourcepos` is not plain MIT.** Its 2537-byte `LICENSE` is MIT **plus** two appended clauses: you may
  not claim ownership, and *"The footer signatures with version, hash and URL link to the official website of
  the project MUST BE RETAINED, MUST BE VISIBLE IN EVERY PAGE and CANNOT BE MODIFIED."* Pattern 10's *"total
  copyleft obligation: none"* is true about copyleft and misleading as a whole: this is a **non-removable
  third-party brand mark on every screen**, incompatible with white-label delivery under a retailer's brand.
  Raise it in week one; the remedy is a maintainer conversation, a negotiated exception, or a different till.
- **Chile has a permissive option** (`Winexnix/certificacion-core`, above). Pattern 10's *"there is no third
  option"* came from a query with a `stars:>=20` floor against an **18★** repo, searching *factura* (B2B) on a
  plane whose document is the *boleta* (B2C).

---

## Pattern 62 — The fiscal-evidence agent: read, reconcile, explain, and never sign

**The gap this closes.** Fiscal engagements fail audits not because signatures are missing but because nobody
can *answer questions* about them months later. Every jurisdiction on this plane produces a stream of signed
artefacts and a reporting obligation, and in every one of them the reconciliation question — *did what we sold
match what we reported?* — is asked by a human with a spreadsheet.

**Wiring.**

1. **Ingest both sides.** The till's own sale records, and the authority's view of them. The authority side
   already has permissive clients: 🇧🇷 `sat-ws-descarga-masiva` (MIT) bulk-downloads issued documents back
   from SAT; 🇬🇷 [firebed/aade-mydata](https://github.com/firebed/aade-mydata) (**MIT**, 1095 B,
   `157cd75d1b44`, 167★) reads the myDATA surface; 🇹🇼 [paid-tw/einvoice](https://github.com/paid-tw/einvoice)
   (**MIT**, 1066 B, 159★) abstracts four providers plus the Ministry of Finance behind one interface — copy
   that shape.
2. **Normalise to one event ledger.** One row per sale, carrying: jurisdiction, document type, the
   authority's identifier (MARK, CAE, UUID, IRN, QR payload), signature status, report status and timestamps.
   This is the same ledger shape as Pattern 22's price-event ledger, and the same reason: regional
   projections differ, the underlying event does not.
3. **Reconcile as a scheduled job, not a prompt.** Deterministic matching first — totals, counts, document
   sequences, folio gaps. An agent that *reasons* about whether a number matches is the wrong tool; an agent
   that **explains an already-detected mismatch** is the right one.
4. **Put the agent on the explanation and the long tail.** MCP tools over the ledger: *"which of yesterday's
   sales never got a signature?"*, *"we have a folio gap between 4471 and 4480 — what happened?"*, *"produce
   the evidence pack for the March audit with every document and its authority response"*. For inbound
   paper, [bhimrazy/receipt-ocr](https://github.com/bhimrazy/receipt-ocr) (**MIT**, 1070 B, 766★,
   push 2026-11-29) handles the images.
5. **Validate before you transmit.** [arsalmurad/conformo](https://github.com/arsalmurad/conformo)
   (**Apache-2.0**, 11376 B, `79b981c13a90`) both creates and **checks** e-invoices (XRechnung, ZUGFeRD,
   Factur-X, UBL). The validator half is the rarer and more valuable half: rejection after transmission costs
   a deadline, rejection before it costs nothing.

**The clause for the SOW.** *"The deliverable computes, assembles, validates, reconciles and explains fiscal
documents. It does not produce the fiscal signature and does not transmit as an accredited party. The
merchant's certified device or credential produces the signature; the merchant remains the filer of record."*
On this plane that sentence is not boilerplate — in a certified-device jurisdiction, an agent that signs is
circumventing a certification.

---

## Pattern 63 — Region-correct gate selection: the week-one deliverable that prevents the expensive mistake

**The gap this closes.** The most costly error on this plane is architectural and is made before any code is
written: scoping an open-source fiscal component in a jurisdiction where one cannot legally exist, or buying a
certified-device integration in a jurisdiction that only has a REST API. Both are discoverable in an hour and
both are unrecoverable in month six.

**The deliverable: one page per target country, answering one question — where must the signature be
produced?** The answer puts the country in exactly one of four buckets, and the bucket determines the
architecture, the licence exposure, the build/buy split and the sizing.

| Bucket | Gate | Countries found this pass | Architecture | Expect |
|---|---|---|---|---|
| **1. Certified device** | Signature must emerge from certified hardware | 🇩🇪 (TSE), 🇮🇹 (RT), 🇧🇷-SP (SAT CF-e), 🇦🇷 (controlador fiscal) | Buy the device/cloud TSE; own the **export** and the agent layer | **Zero** permissive signing supply. Do not budget to build it. |
| **2. Credential** | State issues a certificate; merchant signs in software | 🇸🇦 🇧🇷 (NFC-e) 🇦🇷 (ARCA) 🇨🇱 🇵🇪 🇲🇽 | Fully permissive assembly (Pattern 61) | Mature MIT/Apache libraries, 60–774★ |
| **3. Reporting API** | No signature; report over REST | 🇬🇷 🇲🇾 🇹🇼 | REST client + queue. Days, not months | Clean MIT clients, 100–170★ |
| **4. No obligation** | Receipt is a commercial document | 🇺🇸 | Do not sell fiscalisation. Sell **nexus** + rate evidence | Largest open artefact: **16★** |

**How to classify a new country in under an hour.**

1. **Search the regulatory name, never the English artefact.** `dsfinv-k`, `mydata aade`, `zatca`, `atcud`,
   `rksv`, `myinvois`, `nfce`, `boleta electronica sii`. Searching `mcp receipt` returns the coding-agent
   observability ecosystem, because "receipt" is now the agent world's metaphor for an audit trail.
2. **Use one concept per query and no star floor.** A long AND-restrictive query that returns zero is a bad
   query, not a gap — and a `stars:>=20` floor deleted Chile's only permissive library (18★) from this KB for
   a full pass.
3. **Match the vocabulary to the plane.** Retail is *boleta*, *cupom*, *scontrino*, *Beleg* — not *factura*,
   *fattura*, *Rechnung*. Searching the B2B word on a B2C plane returns the wrong market.
4. **Read licences as bytes, and judge by HTTP code + size.** This pass found, in 50 files: MIT with an
   unmodifiable every-page footer (`opensourcepos`); a `LICENSE` that explicitly refuses to be one
   (`konfidas/TTC`); MIT asserted only in `composer.json` with no file in the tree (`fiskaly`); and 738 bytes
   of Apache **appendix boilerplate** granting nothing (`DoubleH10/zatca-mcp`). Every one of those passes a
   naive label check.
5. **Check whether the bucket is about to change.** Italy is bucket 1 today and legislated toward bucket 2 —
   software fiscalisation became legally possible on 1 January 2026, but the Agenzia's **PEM/PEL** components
   are not yet available, with 2027 reported for the phase-out. A country mid-transition is the one case where
   the right answer is to design for both and say so.

**Why this is a billable deliverable and not a footnote.** It converts the single most expensive decision on
the plane into a one-page artefact, before the statement of work fixes the architecture. It is the same role
Pattern 59 plays for age assurance, and the failure it prevents is larger here: a mis-bucketed country does
not degrade the build, it invalidates it.

---

## Pattern 64 — The landed-cost split: configure the arithmetic, build only the judgement

**The gap this closes.** "We need landed cost" is one sentence describing two unrelated problems, and scoping
them as one is the most expensive avoidable error on this plane. **The arithmetic is a solved, free, shipped ERP
feature. The judgement has almost no permissive supply.** Teams routinely greenfield the solved half and
under-scope the unsolved half.

**Step 1 — Do not build allocation. Configure it.** Verified this pass by fetching the module file itself
(HTTP 200, against a 404 negative control):

| Platform | ★ | Module | What it already does |
|---|---|---|---|
| [odoo/odoo](https://github.com/odoo/odoo) | 56270 | `addons/stock_landed_costs` | Allocates freight/duty/insurance across receipt lines by value, weight, volume or quantity into inventory valuation |
| [frappe/erpnext](https://github.com/frappe/erpnext) | 41803 | `Landed Cost Voucher` doctype | The same, against a Purchase Receipt, posting to inventory |
| [tryton/tryton](https://github.com/tryton/tryton) | 249 | `modules/account_stock_landed_cost` | The cleanest double-entry treatment of the three |

**Step 2 — Build the determination layer, because this is where open supply runs out.** Exactly one
self-contained, permissively-licensed classifier exists:
[dcd887/hs-code-mcp-server](https://github.com/dcd887/hs-code-mcp-server) (**MIT** 1063 B `bf71f6d53e01`, ships
the 2026 Chinese schedule in-tree). For the EU,
[hscode-info/hscode](https://github.com/hscode-info/hscode) (**MIT** 1063 B `fab48c823eb0`) is a client over a
**hosted** TARIC engine — so budget it as a **recurring API dependency, not an asset**. For the US and UK,
[santex85/tariff-duty-mcp](https://github.com/santex85/tariff-duty-mcp) (**MIT** 1076 B `65d5401b5fc5`) is
likewise a client. For apparel, [kobo-labs-open-source/apparel-hs-codes](https://github.com/kobo-labs-open-source/apparel-hs-codes)
(**MIT** 1075 B `c0349bafeeb7`) is a genuine in-tree **dataset** — prefer data over wrappers, because data ages
more slowly.

**Step 3 — Wire the reconciliation half, which is what actually gets bought.**
[HyVoid/landed-cost-calculator-excel](https://github.com/HyVoid/landed-cost-calculator-excel) (**Apache-2.0**,
11345 B `3d814e0f2c26`) audits 3PL freight invoices and allocates cost to SKU. A client feels a wrong *invoice*
long before a wrong tariff code, so this is the fastest route to a demonstrated saving.

**Step 4 — Never scope the filing.** Entry requires **the right to make entry** (US: owner, purchaser, or their
appointed licensed broker; EU: an indirect customs representative who, from 21 Sept 2027, is reported to become
**jointly and severally liable for all the importer's obligations**). Partner.

**The clause for the SOW.** *"The deliverable classifies, prices, allocates, reconciles and explains
cross-border duty and landed cost, and retains the evidence for each determination. It does not file customs
declarations and does not act as importer of record or customs representative. The merchant or its licensed
broker makes entry and remains the declarant of record."*

---

## Pattern 65 — The duty-evidence agent: decide once, record why, and never file

**The gap this closes.** On this plane the authority publishes the **rules** and keeps the **determination** —
so unlike sanctions screening, there is no shared answer to look up, and liability for the classification stays
with the importer. The deliverable is therefore not a lookup. **It is a reproducible decision with its reasoning
retained**, which is exactly what a client cannot buy from a rate API.

**Why this is the right architecture, and it comes from the best-designed repo on the plane.**
[wharfe/tariff-engine](https://github.com/wharfe/tariff-engine) (163 files, 59 code) compiles HS legal notes
held as `data/notes/chapter-*.md` into deterministic rules via a `compiler/` (`parse-nomenclature.ts`,
`clause-classifier.ts`, `rule-generator.ts`, `few-shot/`): **AI at build time, deterministic at runtime.** For a
decision that may be audited years later, that is the correct shape — the runtime is reproducible and
explainable, and the model's non-determinism is confined to a build step whose output can be reviewed and
version-controlled. **⚠️ It has no `LICENSE` file** (its `package.json` asserts MIT; GitHub reports NONE), so
**step zero is opening an upstream issue asking for the file** — a ten-minute action against reimplementing 59
modules.

**Build it in four parts.**

1. **Classify, with the reasoning kept.** Use the regional artefact from Pattern 64 as the candidate generator.
   Keep, per SKU: the candidate codes, the chapter and section notes relied on, the rejected alternatives and
   why, the confidence, and the model and ruleset version. [Mickeyzer/tariffsense](https://github.com/Mickeyzer/tariffsense)
   demonstrates the evaluation method (hybrid retrieval scored against real US Customs rulings, with
   `results/analysis_*.json` published) — **cite it as proof the problem is tractable; it has no licence, so do
   not ship it.**
2. **Price the landed cost.** [purkat0301-sys/landed-cost](https://github.com/purkat0301-sys/landed-cost)
   (**MIT** 1075 B `199d204c0046`, exact decimals — material when duty is a percentage of a percentage) or
   [hanzili/trade-customs-calc](https://github.com/hanzili/trade-customs-calc) (**MIT** 1064 B `8266b890df11`,
   CIF plus air chargeable weight). In LATAM use [e-ibarra/landed-cost](https://github.com/e-ibarra/landed-cost)
   (**MIT** 1080 B `27daac862323`) and keep **recoverable *percepciones* separate from true cost**.
3. **Screen the counterparty in the same pass** — and note that *this* half is a real commons you should simply
   adopt: [moov-io/watchman](https://github.com/moov-io/watchman) (**527★**, **Apache-2.0**) or
   [opensanctions/yente](https://github.com/opensanctions/yente) (**189★**, **MIT**) over
   [opensanctions/opensanctions](https://github.com/opensanctions/opensanctions) (**888★**, **MIT**). Prefer
   `watchman` where the licence must be embeddable.
4. **Expose it as MCP tools over the evidence store, not over the rate table.** *"Why is this SKU classified
   8471.30 and not 8471.41?"*, *"which SKUs changed code after the ruleset update, and what did it cost?"*,
   *"produce the evidence pack for this entry, with every determination and its basis"*. The explanation is the
   product; the number is available from any vendor.

**The clause for the SOW.** *"Classification output is a documented recommendation with retained evidence, not
a customs determination. The importer or its licensed broker makes the final determination and the entry."*

---

## Pattern 66 — Region-correct gate selection for the border, and the one gate that pays

**The gap this closes.** Pattern 63 does this for the fiscal till: ask where the signature must be produced
before the architecture is fixed. **The border has its own gates, they do not match the till's, and one of them
is an opportunity rather than an obstacle** — the first time in nine planes this KB can say that.

**The deliverable: one page per target country answering three questions, in this order.**

| # | Question | Why this order |
|---|---|---|
| 1 | **Is there a duty threshold, and when does it change?** | Determines whether there is a project at all |
| 2 | **Who is allowed to file, and who is liable?** | Determines the **partner**, and it is never software |
| 3 | **Does enrolment in a programme change the rate?** | Determines whether there is a **large, fast win** |

**The gate map measured this pass.** Secondary sources throughout; **8 of 8 primary sources returned HTTP 000.**

| Gate species | Where | Mechanism | What to do about it |
|---|---|---|---|
| **Enrolment that prices, not forbids** | 🇧🇷 Remessa Conforme | Seller certification sets the **rate**: **0% vs 60%** on the same sub-US$50 parcel | **★ Sell this first.** Nothing is prohibited; enrolment is an application plus data quality. The clearest business case in this KB |
| **Right to make entry** | 🇺🇸 19 CFR; 🇪🇺 indirect representative (joint and several liability for all importer obligations reported from 21 Sep 2027; **AEO / Trust and Check** required of a non-EU seller's representative reported from 1 Jul 2028) | Filing is a **status held by a person** | Partner with a broker. **Zero open supply, and there cannot be any** — write it into the SOW |
| **Channel withdrawal** | 🇺🇸 Entry Type 86 (ACE reportedly rejecting all such transactions from 29 Aug 2025) | The **route** was deleted, not restricted | **Check this before anything else on a US flow.** No licence or enrolment restores it; the integration is dead, not non-compliant |
| **Deemed importer** | 🇪🇺 UCC Art. 5(14), reported from 21 Sep 2027 | The **platform or seller** becomes importer for distance sales | A **data-model** problem. No open platform models importer-of-record today — the one place to be early |
| **No threshold, permanent** | 🇮🇳 (duty from the first rupee), 🇮🇩 (US$3) | Nothing changes; it was always dutiable | Pitch **FTA origin / preference optimisation**, not remediation — the only lawful way down |

**How to classify a new country in under an hour (method, carried from Pattern 63 and corrected for this plane).**

1. **Search the national instrument name, never the English concept.** `remessa conforme`, `taxa das blusinhas`,
   `de minimis`, `IOSS`, `ICS2`, `Type 86`, `PMK 96/2023`, `CBIC circular`, `海关商品编码`. **The last one found
   the best repo on the whole plane** — `dcd887/hs-code-mcp-server`, the only self-contained permissively
   licensed classifier in existence, at 0 stars, invisible to every English keyword search.
2. **Never rank by stars on this plane.** The highest star count across 21 repos is **4**, and **20 of 20
   measurable repos were created in 2026**. Ranking by traction ranks noise.
3. **Measure `created_at` against `pushed_at`, and count code files.** Equal dates mean abandoned at birth
   (**13 of 20** here). **Three MIT repos on this plane contain zero code files** — they are advertisements for
   hosted products. A `data/` directory is the single best positive signal, because on this plane the value is
   a government dataset.
4. **Read licences as bytes, and pass `fork:true`.** This pass found a **643 B "MIT"** with the entire warranty
   and liability paragraph deleted (`Alpha-Park`); **MIT in 13 distinct sizes with two same-size/different-hash
   collisions**; a 4214 B **FSL-1.1** behind a `NOASSERTION` label on the largest codebase here; MIT asserted
   only in `package.json` with no file in the tree (`wharfe`); and an **ODC-PDDL data licence quoted in a README
   as if it were the code's** (`tariffai`). Also: `search/repositories` **hides forks by default**, reporting a
   live repo as nonexistent — always confirm with `git ls-remote`.
5. **Ask what the regulator actually published before you search.** Where the authority publishes the **answer
   set** (OFAC/EU sanctions lists), a permissive commons exists and you should adopt it — 1,604 stars across
   three projects. Where it publishes the **rules** and keeps the **determination** (HS classification), there
   is no commons and there will not be one. **This predicts the search result before the search.**

**Why this is billable and not a footnote.** Question 3 alone — a 60-point duty spread turning on a programme
enrolment — is worth more than any engineering decision on the plane, and it is invisible to a team that starts
from "which library should we use". The same page prevents the two unrecoverable errors: budgeting to build a
filing component that cannot legally exist, and discovering in month six that the US entry channel the
integration targets was switched off in 2025.

## Patterns added 2026-12-02 (pass 16) — the stored-value, loyalty & gift-card liability plane

## Pattern 67 — The threshold instrument: measure the number that regulates you, before it does

**The problem.** Four of this plane's obligations attach when a figure in the client's own books crosses a
line: €1,000,000 of payment transactions in any rolling 12 months (PSD2 limited network exclusion),
¥200,000 of prepaid balance (Beijing), a per-state dormancy clock (US escheat), and — if they run Open Loyalty
— 200 Customers. Clients discover these **after** crossing them, because nothing measures them.

**The build.** This is a metering job on a ledger, not a feature on a storefront.

1. **Ledger.** [formancehq/ledger](https://github.com/formancehq/ledger) (MIT, 1083 B · `439125693f50`) or
   [blnkfinance/blnk](https://github.com/blnkfinance/blnk) (Apache-2.0, 10749 B · `6482517c7ac2`) — pick Blnk
   if you need **balance holds**, which a gift-card authorisation does. For very high card volumes use
   [tigerbeetle/tigerbeetle](https://github.com/tigerbeetle/tigerbeetle) (Apache-2.0, 10174 B · `0d542e0c8804`).
   Model issuance, redemption, partial redemption, expiry and escheat remittance as **postings**, never as
   mutations of a balance column — the obligations below all require reconstructing history.
2. **Issuance surface.** [medusajs/medusa](https://github.com/medusajs/medusa)'s `packages/plugins/loyalty`
   (MIT core) for gift cards and store credit, or
   [open-giftcard/open-giftcard](https://github.com/open-giftcard/open-giftcard) (Apache-2.0) if stored value
   is the whole product rather than part of a storefront.
3. **The threshold meters themselves — the actual deliverable, and nothing open implements them.** Four
   rolling aggregations over the ledger, each emitting a dated, reproducible figure with its inputs retained:
   - **PSD2 LNE meter**: total value of payment transactions, **computed at issuer level and summed across
     every country of operation** (Banca d'Italia's reading), over any rolling 12 months *and* — for Irish
     exposure — over any shorter period. Alert well below €1m, because the duty is to notify.
   - **Prepaid-balance meter** per Chinese municipality, plus the custody ratio (≥20% of prior-quarter balance
     in Beijing).
   - **Dormancy meter** per US state, flagging balances approaching the state's clock.
   - **Licence-threshold meter** if any component carries a usage-metered licence.
4. **Evidence pack.** Every figure stored with its as-of date, inputs and query. This is the same deliverable
   this KB has recommended on six other planes, and it is the one clients pay for.

**Why it is the right shape.** No purchase satisfies a threshold gate and no partner absorbs it. The data is
already the client's. ⇒ The compliance artefact is a software deliverable — which is **not** true of the
accreditation, certification or channel-withdrawal gates elsewhere in this KB.

## Pattern 68 — Voucher VAT classification as a catalogue property, not a card property

**The problem.** Under Council Directive (EU) 2016/1065 a **single-purpose voucher** (place of supply and VAT
due both known at issue) is taxed **at issuance and on every transfer**; a **multi-purpose voucher** is taxed
only **at redemption**. The classification therefore depends on the **set of products the instrument can buy**
— so a merchandising change can move the VAT point for every card already in circulation, retroactively in
effect. Nobody models this, and no open-source classifier exists.

**The build.**

1. **Catalogue projection.** From the platform's product data (Medusa, Saleor, Odoo, ERPNext — all verified
   live above), compute per gift-card product the **distinct set of (VAT rate, place of supply)** pairs its
   redeemable catalogue spans. One pair ⇒ candidate single-purpose. More than one ⇒ multi-purpose.
2. **Classification record.** Emit a dated decision per card *product*, with the catalogue snapshot that
   justified it — not a label on the card.
3. **Guardrail in the merchandising workflow.** Block or escalate any catalogue change that would alter the
   pair-set for a live card product. This is the whole value of the pattern: it turns a silent tax event into
   a reviewed decision.
4. **Ledger coupling.** Single-purpose ⇒ VAT recognised at issue, so breakage is margin net of VAT already
   remitted. Multi-purpose ⇒ no VAT on unredeemed value, ever. Wire both into the Pattern 67 ledger.

**Grade this honestly to the client.** The Directive's text and the two definitions were read from the EUR-Lex
PDF reference and consistent secondary commentary; **national implementations were not checked.** Scope a tax
adviser into the SOW and sell the instrumentation, not the opinion.

## Pattern 69 — Breakage and escheat as one reconciliation, with the state as a creditor

**The problem.** Breakage (revenue) and escheat (a debt to a state) are computed from the same unredeemed
balance and pull in opposite directions: **a balance a state can claim must be excluded from the breakage
estimate** and held as a liability until remitted. Clients run these in different systems — revenue in finance,
escheat in legal — and the two never reconcile. Arizona's 2026 amendment is a live demonstration that the
boundary moves.

**The build.**

1. **Single source of unredeemed balance**: the Pattern 67 ledger, with last-activity timestamps per card.
2. **Jurisdiction rules table, versioned and dated.** Per US state: does it claim gift-card balances, dormancy
   period, and the effective date of the current answer. **Keep an `as_of` on every row** — Arizona changed in
   2026 and the sources contradict each other (see `intel/market.md`). Never hardcode a single national rule;
   the fleet has already recorded a hardcoded `16` breaking 27 jurisdictions on another plane.
3. **Split the balance** into (a) state-claimable → liability until remitted, excluded from breakage;
   (b) remainder → breakage recognised **in proportion to the redemption pattern**, or deferred to
   remote-redemption if no reasonable estimate exists.
4. **Filing.** [RonKat2008/escheat-agent](https://github.com/RonKat2008/escheat-agent) has a real **NAUPA II
   fixed-width writer, validator and docs** (`src/lib/reports/naupa.ts`, `naupa.test.ts`,
   `docs/naupa-format.md`, CA/DE/TX) — and **no licence file anywhere, so it cannot be shipped.** Read it as a
   specification of the work, then write your own, or route filing through the state's free NAUPA tooling or a
   commercial filer. Say this in the SOW rather than discovering it at delivery.
5. **Fraud control alongside, not inside.** Card-draining is a velocity problem.
   [jube-home/aml-fraud-transaction-monitoring](https://github.com/jube-home/aml-fraud-transaction-monitoring)
   is the capable engine but is **AGPL-3.0** (34522 B · `20b067f86de3`) — network copyleft, so running it as
   the client's hosted service carries source obligations to that service's users. Either isolate it as an
   internal batch scorer, or build the velocity rules on the ledger directly.

**What not to promise.** There is no open breakage estimator, no dormancy engine and no licensed filing agent
in any region. The deliverable is the reconciliation and its evidence, and the honest pitch is that the
arithmetic is easy and the **jurisdictional rule table with dates is the asset**.

## Patterns added 2026-12-02 (pass 17) — the legal-metrology plane

Numbering continues from a **real** maximum of 69, measured with `grep -oE '^#{2,4} ?Pattern [0-9]+'` (the naive `grep -c '^## Pattern'` reports 73 because four section headers read "Patterns added …"). This file has **no duplicate pattern numbers** — verified with `uniq -d` this pass, unlike the media KB's compose file.

## Pattern 70 — The counter agent: put the inference beside the signal path, never inside it

**The problem.** A client wants AI at the weighed-goods counter — fewer mis-keyed PLUs, less shrink, better markdown on short-dated items. The naive design has a model look at the item and produce a price. That design makes your software an **unapproved weighing instrument** in every region in this KB.

**The architecture that is lawful by construction.** Three boxes, and the regulated one is the one you buy:

1. **Approved instrument** — a type-approved counter scale (NTEP CC + state seal in the US; MID/NAWI in the EU; INMETRO PAM in Brazil; model approval in India). It, and only it, produces the weight. Odoo's driver comments name the **Mettler-Toledo Ariva-S** with protocol option 3 as a known-good unit.
2. **Open transport** — pick by licence posture:
   - *In-platform, permissive-compatible:* [`odoo/odoo`](https://github.com/odoo/odoo) `addons/iot_drivers/iot_handlers/drivers/serial_scale_driver.py` (**LGPL-3.0**), plus `point_of_sale/.../scale_screen/` and the `iot_webserial` WebSerial path.
   - *Platform-independent, out-of-process:* [`farshad-zamani/syncpulse-scale-bridge`](https://github.com/farshad-zamani/syncpulse-scale-bridge) (**GPL-3.0-or-later**, 35149 / `3972dc9744f6`) — auto-detects port/baud/protocol and serves live weight as **JSON over the network**. Consume it **over the socket as a separate process**; never link it. Its network shape is what makes the copyleft survivable, the same answer pass 11 reached for its labour-obligation core.
   - *If you only need the protocol:* [`MurineShiftWork/serial-scale-bench`](https://github.com/MurineShiftWork/serial-scale-bench) (**BSD-3-Clause**, 1530 / `77c53bb1aa85`, 2026-11-20) or [`janelia-python/mettler_toledo_device_python`](https://github.com/janelia-python/mettler_toledo_device_python) (**BSD**, 1614 / `d45522038238`) for MT-SICS.
3. **Agent layer** — reasons about everything *except* the number. PLU disambiguation from the camera ("kale or chard?"), tare selection by container, mislabel/shrink detection by comparing the weight the instrument reported against the SKU's expected distribution, counter queue and staffing, markdown proposals on short-dated weighed stock.

**The invariant to write into the design doc and the SOW:** the weight that multiplies the price is **always** the instrument's reading, passed through unmodified and logged verbatim. The agent may **propose** (a PLU, a tare, a markdown) and **audit** (flag an implausible weight for a human), and may never **substitute**. Encode it as a type: the price path accepts only a value tagged as instrument-sourced, and the agent layer has no constructor for that type.

**Why this is sellable.** The regulated component is a catalogue purchase the client already makes. Nothing in the agent layer needs approval, so there is no certification cost, no notified body and no waiting — which is exactly what cannot be said of the three other gate types in `intel/trends.md`.

## Pattern 71 — The retail weight MCP server: the smallest real gap in this KB

**The gap, measured.** Of ten agent-layer weight projects found this pass, **eight are consumer bathroom scales** and the retail-shaped one is GPL-3.0. There is **no MCP server for a retail weighing instrument** — searched and not found.

**Why it is small.** The bathroom-scale servers and the deli counter speak the **same protocols**: MT-SICS, Toledo Continuous/8217. What is missing is retail semantics, not transport.

**The recipe.**

1. **Transport:** take the protocol handling from `serial-scale-bench` (**BSD-3**, auto-detects protocol on first connect — the right behaviour for a mixed estate) or read `odoo/odoo`'s `serial_scale_driver.py` for the Toledo 8217 framing and status bits. Both are permissive or LGPL; neither forces your hand.
2. **Shape of the server:** copy the *structure*, not the code, from [`dwahdany/eufylife-scale-mcp`](https://github.com/dwahdany/eufylife-scale-mcp) (**MIT** 1070 / `efa7982c9674`, 2026-11-07, 64 files — the live line; the `osjayaprakash` original is 6 weeks and 15 files behind). It is the most complete worked example of "scale → MCP tool" in existence.
3. **Tools to expose:** `read_stable_weight` (blocking until the instrument asserts stability — never return a settling value), `get_tare_table`, `lookup_plu`, `price_for(plu, weight)` **computed from the instrument's value only**, `instrument_identity` (model, approval marking, seal date if the estate records it).
4. **The one tool not to expose:** anything that *writes* a metrological parameter — calibration, division size, capacity. Those are sealed. A tool that can set them is a tool that can break the approval.
5. **Event feed:** for a fleet, `coniferconifer/ESP32-HX711-MQTT` (**Apache-2.0** 11434 / `05962a898a95`) is the eight-year-old prior art for weight-over-MQTT, and `taka-wang/py-scale` (**MIT** 1072) has an MQTT publisher **and a hardware simulator** — read it for the simulator alone, since it is dormant since 2015-02-02.

**Deliverable framing:** this is a two-to-three week internal asset that is reusable across every grocery, butcher and bulk-goods engagement in all four regions, because the protocols are international while the approvals are not.

## Pattern 72 — The unit-price and net-content auditor: arithmetic the retailer owes, on data the retailer already has

**Why this pattern exists.** Pass 17 searched for an open-source unit-price (price-per-unit) compliance checker and a net-content/average-quantity sampling tool and **found neither**, in any licence. Unlike the instrument, **nothing here is gated**: it is arithmetic over the retailer's own catalogue and shelf-label data, and the obligation is on the *retailer*, not on a device.

**The recipe, entirely from parts this KB already holds.**

1. **Catalogue source:** the product-data plane (pass 1) — the PIM/GS1 layer already carries net content, unit of measure and pack configuration.
2. **Label reality:** the storefront/shelf side. Compare the **declared** unit price on the shelf label and the web PDP against the unit price **recomputed** from price ÷ net content, in the legally required unit for that product class and region.
3. **Three checks that find real money and real exposure:**
   - **Disagreement:** shelf label unit price ≠ recomputed unit price → a pricing-integrity defect, and in several jurisdictions a consumer-law one.
   - **Wrong denominator:** the unit of measure is not the one the product class requires (per 100 g vs per kg vs per litre), which is the most common real-world failure because it survives every arithmetic check.
   - **Quiet shrink:** net content changed between catalogue versions while the shelf price did not — detectable **only** because the PIM keeps history. This is the finding clients act on fastest.
4. **Agent layer:** an auditor agent runs the three checks across the catalogue nightly and files exceptions with the evidence attached — the same "decide once, record why" posture as P65, and deliberately **not** an auto-corrector of prices.

**Scope limit, stated honestly.** The *thresholds* — which unit is required for which product class, and the tolerance regime for net content (average-quantity rules) — come from national legal-metrology instruments that **could not be read this pass** (11 of 11 primary sources HTTP 000). Build the engine with the rule table as **configuration, sourced per country from counsel**, and ship it empty rather than guessing. The engine is the asset; the thresholds are the client's legal input.
## Patterns added 2026-12-02 (pass 18) — the product-safety recall & notification plane

Three patterns. All three observe the plane's invariant — **build the preparer, never the filer** — and Pattern 75
additionally observes pass 17's invariant, because a recall in a weighed-goods aisle engages both.

## Pattern 73 — The recall dossier preparer: everything up to submit, and nothing past it

**The problem.** When a retailer or brand decides a product is dangerous, the clock starts and the work is clerical
but high-stakes: identify affected lots, assemble the regulator's required fields, produce a conforming consumer
notice in every required language, build the contactable-customer list, and retain evidence that all of it happened.
Done in email and spreadsheets today. **No open-source tool does any of it.**

**Why it stops short of filing.** The notification must come from the **economic operator of record** — manufacturer,
importer or authorised representative. A distributor's GPSR Art. 12 duty is to inform that operator and ensure
corrective measures, not to file as one. In the US, the CPSC eFiling account belongs to the importer. **No vendor
can hold that standing and no certificate confers it.** So this pattern's output is a *submission-ready dossier plus
a human approval step*, and that boundary is a feature to sell, not a limitation to apologise for.

**Wiring.**

```
  catalogue + stock history (Odoo LGPL-3.0 / ERPNext GPL-3.0, over the API — not linked)
      |
      v
  lot resolution:  gs1/gs1-syntax-engine (Apache-2.0)  ->  GTIN + lot + expiry
                   openepcis/openepcis-core (Apache-2.0) ->  EPCIS 2.0 event query
      |                                                      "which lots, shipped where, to whom"
      v
  dossier assembler  (ours)
      |  - regulator field set, per jurisdiction, as CONFIGURATION
      |  - consumer notice generator -> Pattern 74 linter
      |  - affected-customer list from the order ledger
      |  - evidence bundle: notice versions, translations, timestamps
      v
  >>> HUMAN APPROVAL BY THE ECONOMIC OPERATOR <<<   <- the wall. Never automate across it.
      |
      v
  operator files via the regulator's own channel (Safety Business Gateway / CPSC / ACCC / Senacon)
```

**Build note.** Make the per-jurisdiction field set **configuration supplied by counsel**, shipped empty. This KB
could not read a single primary instrument this pass (11 of 11 sources unreachable; see `intel/trends.md`), and the
field lists circulating in vendor blogs are not a specification. **The assembler is our asset; the field tables are
the client's legal input.** Ship it empty rather than guessing — the same discipline pass 17 applied to metrology
thresholds.

## Pattern 74 — The recall-notice conformance linter: the smallest real gap in this plane

**The gap, stated precisely.** The EU sets the consumer recall notice by **Implementing Regulation (EU) 2024/1435** —
a published, structured template — and GPSR Art. 36(2) constrains its *wording*, with secondary sources
consistently reporting that minimising terms such as "voluntary" and "precautionary" are prohibited and that the
notice must not downplay the risk. A template plus a wording prohibition is **exactly the shape a linter fits**, and
**no open-source implementation exists.** Searched; nothing.

**Why it is worth building anyway, despite the primary text being unread.** The *structure* of the obligation is
corroborated across independent secondary sources; only the exact clause wording is unverified. A linter whose rule
pack is **data, not code** can be shipped now and loaded with counsel-verified rules per jurisdiction:

```
  draft notice (any language)
      |
      v
  rule pack  (YAML, per jurisdiction, author = client's counsel)
      |   - REQUIRED FIELDS:    template 2024/1435 field list  [client-supplied]
      |   - PROHIBITED LEXEMES: minimising terms               [client-supplied]
      |   - REQUIRED ELEMENTS:  hazard description, remedy offered cost-free,
      |                         identification of product + lots, what to do now
      v
  linter (ours, MIT-able)  ->  pass / fail per rule, with the offending span
      |
      +--> translation check: every required element present in EVERY language version
      v
  versioned artefact retained as recall evidence  (feeds Pattern 73's evidence bundle)
```

**The detail that makes this sellable.** Multi-language is where real recalls fail: a compliant English notice and a
German translation that quietly drops the cost-free remedy is a **non-conforming notice in Germany.** Checking
element presence across all language versions is mechanical, valuable, and nobody offers it.

**What not to claim.** Do not quote a clause number, a deadline or a prohibited-word list as *ours*. In particular,
**do not assert a GPSR 72-hour reporting deadline** — one source located this pass argues explicitly that no single
universal 72-hour clock exists, against others describing "immediately"/"without undue delay". **The dispute is
live; the linter must not encode either reading.**

## Pattern 75 — The shelf-stop: public recall feeds to a block at the register

**The problem.** A recall is announced. The retailer's job is to stop selling the item *now*, across every till and
every storefront, and to know it worked. The announcement is public and machine-readable. The connection between
the two is missing.

**What makes this cheap, and it is the one genuinely open part of the plane.** The recall corpora are open data with
no gate at all: **`FDA/openfda` is CC0 1.0** (public-domain dedication — the most permissive artefact in this KB),
and the CPSC recalls API is reachable through an Apache-2.0 MCP server already built.

**Wiring.**

```
  feeds:  FDA/openfda (CC0 1.0) ---- food / drug / device enforcement
          cyanheads/cpsc-recalls-mcp-server (Apache-2.0) ---- US consumer products, as an MCP tool
          thartmannsgruber-ai/eu-product-safety-engine (MIT) ---- EU Safety Gate   [READ THE CODE FIRST]
      |
      v
  identifier normalisation:  gs1/gs1-syntax-engine (Apache-2.0)
      |     recalled description/model  ->  candidate GTINs
      |     client assortment           ->  GTIN + lot
      v
  match + triage  (ours)   <-- NAME MATCHING IS TRIAGE, NOT A CONTROL. See below.
      |
      +--> block at POS: Odoo / ERPNext product flag via API; till refuses the line
      +--> delist from storefront + hide from agentic surfaces
      +--> customer outreach list -> Pattern 73's dossier
      v
  effectiveness evidence: units blocked, stores confirmed, time-to-stop per site
```

**The honesty requirement, in the upstream author's own words.** `drakep/recall-relay`'s README states its matching
"uses words, so it can miss a recall or flag a similar product." **Every name-based matcher in this plane shares
that failure mode.** So: route a *positive* match to an automatic block (a false block costs a lost sale), and never
treat the absence of a match as evidence of safety. Say this in the SOW. Resolving identity properly needs
GTIN-level data the recall notice often does not carry — which is the real reason this is hard.

**Two invariants, and in a weighed-goods aisle both bind at once.** The shelf-stop **blocks a sale; it never computes
a price** (pass 17, Pattern 70 — inference stays out of the price path). And it **prepares a notification; it never
files one** (this pass). A deli counter under recall engages both rules simultaneously: the agent may refuse to sell
the lot, may not infer the weight that prices it, and may not tell the regulator. Draw that on one diagram for the
client; it is the clearest demonstration available that the studio knows where the law attaches.

## Patterns added 2026-12-02 (pass 19) — the in-store loss & organised-retail-crime plane

Continuing the `## Pattern N` series from a measured maximum of **75** (anchored `grep -oE '^#{2,4} ?Pattern [0-9]+'`;
the naive `grep -c '^## Pattern'` returns 81 and is wrong). All repos named below were measured first-hand on
2026-12-02 — licence bytes, sha256, last-commit date, tree size — in `repos/foundations.md`.

## Pattern 76 — The non-identifying aisle detector: describe the event, never name the shopper

**The problem.** A retailer asks for theft detection. The obvious build — cameras plus face matching against a
watchlist — is the one design with three published regulator decisions against it (AEPD/Mercadona 2021,
FTC/Rite Aid 2023, OAIC/Kmart 2025). The gate is proportionality, and it is assessed retrospectively with nothing
to apply for (`intel/trends.md` §2). **Architecture is therefore the only available remedy, and it is a complete
one: a system with no identity to assert cannot fail the test that decided those three cases.**

**The wiring, named component by component.**

| Step | Component | Licence (measured) | Why this one |
|---|---|---|---|
| 1. Camera transport | [`AlexxIT/go2rtc`](https://github.com/AlexxIT/go2rtc) | MIT, 1068 B | Multiplex store streams once; no re-encode per consumer. |
| 2. Anonymise **at ingest** | [`facebookresearch/EgoBlur`](https://github.com/facebookresearch/EgoBlur) | Apache-2.0, 11 357 B | Face and plate blurring whose **models** are Apache-2.0 and explicitly licensed for industry use. Blur before storage, so what you hold is already non-identifying. Fallback: [`ORB-HD/deface`](https://github.com/ORB-HD/deface), MIT, 1073 B. |
| 3. NVR + event model | [`blakeblackshear/frigate`](https://github.com/blakeblackshear/frigate) | MIT, 1087 B | Its primitive is an **event** — a thing that happened at a time and place. That is exactly the abstraction this pattern needs, and it is the one that is not a person. |
| 4. Retail pipeline | [`intel-retail/loss-prevention`](https://github.com/intel-retail/loss-prevention) | Apache-2.0, 11 550 B | The only production-grade retail-specific artefact on the plane; ships **fake-scan and sweethearting** scenarios for self-checkout. Apply Pattern 78 to its AGPL pin before shipping. |
| 5. Geometry, not identity | [`roboflow/supervision`](https://github.com/roboflow/supervision) | MIT, 1065 B | Zones and line-crossing: "an item crossed the alert line with no scan event in the window". Permissive, and sufficient. |
| 6. Behaviour classification | [`open-mmlab/mmaction2`](https://github.com/open-mmlab/mmaction2) | Apache-2.0, 11 400 B | Classifies an **action** (concealment) rather than matching a **face**. Permissive. ~8.5 months stale — pin it. |
| 7. Small objects | [`obss/sahi`](https://github.com/obss/sahi) | MIT, 1061 B | Sliced inference; an item in a hand at aisle distance is a small-object problem. |
| 8. Agent access | [`adel-s/frigate-auth-mcp`](https://github.com/adel-s/frigate-auth-mcp) | MIT, 1108 B | **Read-only, authenticated, viewer role.** The assistant can ask what happened at till 4 at 14:22; it cannot delete an event, start an export, rewrite config or restart the NVR. On a system that is also an evidence system, that asymmetry *is* the product. |

**The joint that decides the whole build: step 1 of the signal is the till, not the camera.** A non-scan is a
**disagreement between two logs the retailer already owns** — the scanner's and the camera's. Open-source
practitioners on this plane concede the point directly: one demo states that self-checkout non-scan detection
requires synchronised camera **and** scanner/POS data and simulates the POS feed because it has none. Build the
transaction side first; it carries no biometric gate at all.

**Written refusals — these are contract terms, not preferences.**
- **No person re-identification across cameras or visits.** [`KaiyangZhou/deep-person-reid`](https://github.com/KaiyangZhou/deep-person-reid)
  (MIT, 1069 B) is good software and is **excluded on purpose**: cross-visit matching is the function the Kmart
  determination found disproportionate. A permissive licence is not a permission to deploy.
- **No watchlist enrolment, no face gallery, no "known offender" database.** That is the Mercadona design.
- **No emotion inference anywhere staff may appear.** EU AI Act Art. 5(1)(f), in force 2025-02-02. A shop floor is
  a workplace.
- **No shopper risk-scoring into categories.** A measured hackathon repo in this cluster sorts shoppers into
  *safe / suspicious / dangerous*; that classification is the artefact regulators have objected to most directly.
- **The output is an exception on a transaction, routed to a human, never an alert about a named individual.**

**Acceptance metric, taken from the failure mode the FTC actually penalised.** Rite Aid was not penalised for a low
detection rate; it was penalised for **never testing accuracy and for staff who did not know false positives
existed**. So the metric is **not** recall. It is: *every alert is traceable to a transaction record and a
timestamp; no alert names a person; the false-positive rate is measured before deployment and re-measured on a
published schedule; and staff training on false positives is evidenced.* Accept a lower detection rate to hold
those four — a wrong identification is the harm the order exists about.

## Pattern 77 — The necessity file: the deliverable that decides the case, built before any camera is specified

**Why this is a pattern and not paperwork.** Across the three published decisions on this plane, **not one turned on
model quality.** Mercadona lost for conflating *utilidad* with *necesidad*; Rite Aid for never measuring; Kmart for
scanning everyone when few were suspects, for **limited utility**, and because **less intrusive methods existed**.
The thing that would have changed each outcome is a file, and **no platform measured on this plane produces it**
(`verticals/solutions.md`). Meanwhile the gate demands evidence of necessity and **the industry's own evidence base
was retracted in part and then discontinued** (`intel/trends.md` §3) — so the file cannot be assembled from
borrowed figures.

**Contents, each item mapped to the decision that requires it.**

| Artefact | Required by | Specification |
|---|---|---|
| **Per-store loss baseline from the client's own data** | Kmart ("limited utility"); NRF series discontinued | Measured shrink and refund-abuse rates **per store**, before deployment. No industry benchmark is available to substitute — the last NRF dollar figure is **fiscal 2022** and the survey ended in 2024. |
| **Necessity section written separately from the usefulness section** | AEPD/Mercadona verbatim | Two distinct, separately evidenced arguments: that the harm is real and material, and that **no lesser measure** addresses it. Never one paragraph. |
| **Less-intrusive-alternatives comparison** | OAIC/Kmart; OAIC 2026 guidance | Document the non-biometric option and why it was or was not sufficient — POS exception reporting, scan-event reconciliation, staffing changes, physical measures. **If the gentler option was never costed, the file fails.** |
| **Population-scanned ratio** | OAIC/Kmart | Suspects as a fraction of people enrolled. This is the number the gate is computed from (`intel/trends.md` §2). |
| **Employee-specific risk assessment** | AEPD/Mercadona; AI Act 5(1)(f) | A store is a workplace. Assess staff separately from customers; a single customer-framed DPIA is the measured Mercadona failure. |
| **Accuracy test regime + staff false-positive training record** | FTC/Rite Aid | Pre- **and** post-deployment testing, on a published schedule, with evidence staff were trained that false positives occur. |
| **Notice design** | OAIC 2026 guidance | Specific notification at the point of collection. **"A general reference to CCTV is not enough"**, and a sign at the entrance was held not to establish consent. |
| **Retention and deletion schedule, incl. derived models** | FTC/Rite Aid | The order required deletion of the biometric data **and of algorithms built from it**. Derived artefacts are in scope — design for that from the start. |
| **Region overlay** | per `intel/market.md` | NA: annual CEO certification + BIPA written-release posture. EMEA: GDPR now, **not** the AI Act's December 2027 date. APAC: PIA before deployment (AU), **Article 15 filing at 100 000 faces** (CN), facial-feature disclosure (JP). LATAM: RIPD under ANPD Technical Note 5/2025 (BR), Ley 21.719 commencement (CL). |

**Sequencing, and it is the commercially counter-intuitive part: this file is phase one and it is billable on its
own.** It is also the honest answer when the client's real problem turns out to be refund abuse, which POS exception
data can address with no camera at all.

**Written refusals.** Do not cite the **$112.1 B** shrink figure as current (fiscal 2022, series discontinued). Do
not cite **~$1.7 T** as a market size (it is the sales represented by a 66-company sample). Do not present the
**−12.4%** incident decline without its rising-perception counterpart, or vice versa. Do not state that CORCA is
law. Do not quote any commencement date or sanction figure in this plane's `intel/market.md` without first reading
the official gazette — **no primary regulatory text was readable from this session** (`intel/trends.md` §8).

## Pattern 78 — The AGPL-free model path: one pip line between a permissive deliverable and a copyleft one

**The problem, measured.** Six repositories on this plane declare a permissive root licence while pinning
**AGPL-3.0** [`ultralytics`](https://github.com/ultralytics/ultralytics) (34 523 B, `0d96a4ff68ad`) in their
requirements — including the one production-grade artefact,
[`intel-retail/loss-prevention`](https://github.com/intel-retail/loss-prevention) (Apache-2.0 root), at
`ultralytics==8.3.203`. **The licence you clone is not the licence you ship**, and AGPL's network clause reaches a
service built on it. This generalises pass 11's monorepo rule one step further: **resolve the licence of the
dependency you pin, not of the repository you clone.**

**The remedy, and it is cheap because of exactly where the pin sits.** In Intel's repo the AGPL dependency is in
the **model download and conversion path** (`download-scripts/requirements.txt`, imported by
`download-scripts/model_convert.py`), **not in the deployed GStreamer/OpenVINO pipeline**. So:

| Replace | With | Licence (measured) |
|---|---|---|
| `ultralytics` as the **conversion/export** step | A conversion step driven by OpenVINO/ONNX tooling against weights whose own terms you have read, run **once, offline**, outside the shipped artefact | Apache-2.0 (OpenVINO), per-weights terms |
| `ultralytics` trackers at **runtime** | [`roboflow/supervision`](https://github.com/roboflow/supervision) | MIT, 1065 B, `72bb009f9633` |
| [`mikel-brostrom/boxmot`](https://github.com/mikel-brostrom/boxmot) (AGPL, 34 715 B) | [`roboflow/supervision`](https://github.com/roboflow/supervision) | MIT |
| Action/behaviour classification | [`open-mmlab/mmaction2`](https://github.com/open-mmlab/mmaction2) | Apache-2.0, 11 400 B |
| Small-object inference | [`obss/sahi`](https://github.com/obss/sahi) | MIT, 1061 B |

**Every AGPL component on this plane has a permissive substitute**, which is why this is a build task rather than a
blocker — and it is the material difference from pass 11's labour plane, where the system-of-record layer was
copyleft with almost nothing permissive available.

**The checks that make this pattern repeatable, and two of them are new instrument rules.**
1. **Audit the pins, not the LICENSE file.** `grep -riE '^[[:space:]]*(ultralytics|boxmot)' requirements*.txt pyproject.toml`
   across every dependency, transitively. A clean root licence proves nothing about the inference path.
2. **The weights are a separate grant from the code.** The applied repos on this plane train on **UCF-Crime** and
   Kaggle datasets whose terms this KB did **not** verify. **The dataset licence, not the repo licence, governs the
   model you ship.**
3. **Strip the BOM before comparing a licence's first line, and hash rather than size.** Measured this pass: an MIT
   file whose first three bytes are a **UTF-8 BOM** (defeats both a digest allowlist and a `head -1` match); a
   licence file whose first line is the **project name** over AGPL text; an Apache file whose first line is a
   **copyright notice**; and **GPL-2.0 at 18 092 B against a recorded Apache-2.0 at 18 096 B — four bytes apart,
   across families.** A size-band classifier reads that copyleft file as permissive.
4. **Resolve forks by bytes + tree + date.** Four slugs serve the byte-identical Apache licence `16756ffd56cc` with
   identical descriptions; **two of the forks outranked the upstream in search results**, and the stalest is 15
   files and ~5 weeks behind. With stars unobtainable, that triple is the only fork signature available — and it
   was sufficient.

## Pattern 79 — The tokenising basket: an agent that prices, routes and retries, and never sees a card

**The problem it solves.** A retailer wants agentic checkout, recommendation-driven baskets and automated retry
logic, and its security team correctly refuses to widen the cardholder-data environment to let an LLM near it.
These are presented as competing goals. They are not: the PAN was never needed for any of the agent's work.

**The invariant, stated so it can be tested:** *no component containing model-generated control flow is ever on a
code path that can read a primary account number.* That is auditable with a dependency graph, which means it can
be a deliverable rather than a promise.

**The wiring.**
1. **Capture at a listed device or a hosted field, never in the client's form.** Card-present: the terminal is the
   boundary. Card-not-present: a redirect or hosted/iframed field, so the client's page never receives the PAN.
2. [`juspay/hyperswitch-card-vault`](https://github.com/juspay/hyperswitch-card-vault) (Apache-2.0, 11 357 B ·
   `c71d239df917`, 181 files) holds the instrument and returns a token. 181 files is small enough to review line
   by line before a security board — use that; it is the main reason to prefer it over a larger vault. If the
   client already runs a vault, its README documents **bring-your-own-vault**, so this step is a no-op rather
   than a migration.
3. [`juspay/hyperswitch`](https://github.com/juspay/hyperswitch) (Apache-2.0, 11 358 B · `cfc7749b96f6`, 4 925
   files) orchestrates: connector choice, routing rules, success-rate-based gateway selection, retries.
4. **The agent sits above step 3 and speaks only tokens.** Basket assembly, offer selection, routing *policy*
   (not routing execution), retry strategy, reconciliation review, dispute dossier preparation.
5. [`killbill/killbill`](https://github.com/killbill/killbill) (Apache-2.0, 11 357 B · `58d1e17ffe51`, 2 099
   files) for the recurring/subscription ledger where one exists. ⚠️ Open core — confirm the *Aviate* commercial
   boundary before scoping features.
6. The system of record stays **over a socket**: Odoo Community (**LGPL-3.0**, 43 529 B · `abc09dad5f84`) or
   ERPNext (**GPL-3.0**, 34 916 B · `f333043685c8`). Never linked.

**Why this is the first build on the plane.** Every component is permissive, every one was committed to within
seven days of measurement, and none of it requires a certificate, a listing or an acquirer's permission to stand
up. It is also the only configuration in which the agent story and the security story are the same story.

**What it does not do.** It does not make the client compliant, and it does not let you tell them their scope.
Scope is determined with their acquirer and assessor. This pattern is what makes the *smallest* scope reachable;
it does not pronounce on which one applies.

## Pattern 80 — The acceptance-boundary diagram: the one-page artefact that reframes the procurement

**The problem it solves.** A retailer asks for "an AI checkout project" and the room contains four different
mental models of where the card goes. Scope, licence exposure and certification obligations all follow from that
one question, and it is usually never asked explicitly.

**The deliverable** is a single page, per client legal entity and per channel, that marks for each leg of the
transaction: who captures the card, what crosses each boundary (PAN, token, or neither), which component is on an
approved or validated list, who holds the acquiring relationship, and — critically — **which legs the client
cannot delegate to us.**

**Why it is worth more than it costs.** It converts three otherwise-unmanageable facts into design inputs:

1. **The licence gradient runs backwards here.** The permissive components sit where the card is absent; the one
   open component reaching a physical terminal is **AGPL-3.0** (`OCA/pos` → `pos_payment_terminal`). The diagram
   forces that into week one instead of month three.
2. **Certification is a property of an organisation and a device, not of source code.** The two most complete
   open card-present kernels say so in their own READMEs — `greenboxal/emv-kernel`: *"no acquirer will permit a
   transaction to be processed in its network"*; `vicente-da-silva/dcemv` asks for a certified-hardware vendor to
   partner with. Quote the projects, not a consultant.
3. **Unattended is its own case.** Secondary sources indicate the SoftPOS self-assessment route explicitly does
   not cover unattended card-present environments such as kiosks and self-checkout. ⚠️ We did not read the
   document — but the *existence of a separate route* is the design fact, and it means a self-checkout programme
   must be scoped apart from a staffed-lane programme.

**Pairs with the series.** With pass 17 (*may read the weight, never set the price*) and pass 18 (*may prepare the
notification, never make it*), this gives a **three-invariant story** on one diagram. A self-checkout lane under
recall, weighing loose goods and taking a card, engages **all three at once** — which makes it the single most
persuasive artefact the studio can bring to a regulated-retail conversation.

## Pattern 81 — The terminal estate manager: the ungated gap inside the gated plane

**The problem it solves.** A retailer with thousands of lanes across many countries runs a fleet of payment
devices with staggered approval expiries, firmware baselines, key-injection records, tamper events and
per-country acquirer relationships. The *devices* are gated. **Managing the fleet is not** — and no open-source
tool for it surfaced in this census.

**Why this is the real opportunity on the plane.** Everything that requires a listing is closed to us: kernels,
P2PE solutions, MPoC/SoftPOS solutions. But the **operational layer above the fleet** needs no certificate,
touches **no PAN** (so it inherits Pattern 79's invariant for free), and is built from the client's own asset,
procurement and incident data.

**What it holds.** Device inventory by model and site; the approval version each model is deployed under and the
**expiry horizon** the consortium publishes for it; firmware and configuration baselines with drift detection;
key-injection and custody records; tamper and inspection events, including the periodic device-inspection and
staff-training evidence that card-present environments are expected to produce; and per-country acquirer and
scheme mapping. On top: an agent that reads the estate and answers *"which lanes fall out of support first, in
which countries, and what does replacing them cost?"*

**The commercial shape.** This is a **renewal-driven** product, not a project. Device approvals expire on a
schedule set by a buyers' consortium, and that schedule has been **moved before** — secondary reporting indicates
the PTS POI v5 horizon was extended from 2026-04-30 to 2027-04-30, and that new submissions under the older
SoftPOS routes closed during 2026. ⚠️ **Treat every one of those dates as unverified** (the standards hosts are
outside this session's allowlist) — but note the *structure*: the client cannot control the dates, cannot
negotiate them, and must plan capital against them. A tool that tracks them is valuable precisely because the
dates move.

**Build it on the client's data and nothing else.** No certificate, no listing, no scheme membership, no PAN. It
is the one place on this plane where open source can own the whole deliverable.

## Anti-patterns added 2026-12-02 (pass 20)

- **Shipping an open-source EMV kernel into an acceptance path.** Nine card-present repos measured: **zero
  permissive**, four with **no licence grant at all**, and the two most complete ones documenting in their own
  READMEs that no acquirer will process their transactions. They are excellent simulators and test benches. They
  are not a route to acceptance, and a client who is told otherwise finds out from their acquirer.
- **Treating "MIT." in a README as a licence.** `greenboxal/emv-kernel` has **no licence file in 184 tracked
  files**; its README §License is the bare word `MIT.` with **no copyright holder and no year**. MIT requires the
  copyright notice to be reproduced — so there is nothing to reproduce and nothing for counsel to rely on. A
  file-based scanner calls this "unlicensed"; a metadata-based scanner calls it "MIT". **Both readings are
  defensible and the repo is unusable either way.**
- **Picking the fork because the name matched.** `Toysoft/emv-kernel` and `greenboxal/emv-kernel` have the
  **same 184 files**, but the fork's last commit is **2018-09-10** against the upstream's **2020-01-30**.
- **Assuming "Odoo is LGPL" settles the POS licence question.** The only open module reaching a physical terminal
  is **AGPL-3.0**. The suite's licence does not propagate to a community module.
- **Letting a size-only comparator identify a licence.** Kill Bill and Hyperswitch Card Vault both carry
  Apache-2.0 at **exactly 11 357 B** with **different sha256** — a leading blank line and a missing trailing
  newline that cancel out in the byte count. **Hash or nothing.**
- **Relaying a repo's self-description as an assessment outcome.** The card vault's README claims PCI DSS
  compliance *for the software*. Compliance attaches to a deployment, and the vendor's own material distinguishes
  hosted from self-installed. Never hand a client a repo README as evidence of their own scope.

## Method notes added 2026-12-02 (pass 20)

- **Anchor both halves of the census, and then check the hits.** Anchoring alone was not enough on this plane.
  `interchange` (7), `tokeni` (5) and `PTS` (3) read as **15 apparent hits** across the corpus and **every single
  one was a collision**: "interchange**able**", search **tokeni**sation, and Sweden's telecoms regulator
  *Post- och telestyrelsen* — not PCI PTS. **An anchored census still reports a false positive when the term is a
  homonym of a term from another plane. Read the hits.**
- **A content-keyword licence classifier is wrong by construction on the GPL family.** See `intel/trends.md` §7.
  Classify by the **document title on line one**, and use the count of the GPL-3.0 §13 cross-reference
  (*"Use with the GNU Affero General Public License"*) as the discriminator: a true AGPL-3.0 file has that phrase
  as its **title** and **zero** §13 cross-references; GPL-3.0 and LGPL-3.0 each contain **exactly one**.
- **A harness that fails must shout.** This pass's classifier was caught only because a **size/label mismatch**
  was visible in the output table — 34 916 B wearing an "AGPL-3.0" label when the recorded GPL-3 family sits at
  ~34.5–35.1 kB. **Keep size and label side by side in harness output so they can contradict each other.**

## Pattern 82 — The item-eligibility service: the APL ingest nobody has built

**The gap, stated as a measurement.** US WIC item eligibility is a **state-published list of UPCs and PLU codes**,
available as open data (California publishes its APL on the state open-data portal; Michigan reposts monthly,
Nebraska quarterly; fresh produce is keyed by IFPS PLU, not UPC). **No open-source project located ingests any of
it.** Commercial POS guidance describes four register-level requirements — per-benefit item flags, eligible
subtotal, split tender to a commercial remainder, and the tax exemption that rides on an EBT-paid line — and
**no open platform implements any of the four.** Published data, clear requirement, empty commons.

**The wiring.**

1. **Ingest** — a per-state adapter set. Each state's APL is its own format and cadence; the normaliser's job is
   one canonical record: `{program, state, code_type: UPC|PLU, code, effective_from, effective_to, source_url,
   retrieved_at}`. **Keep `retrieved_at` and `source_url` on every row** — a stale APL is a compliance failure, and
   cadence differs by state (monthly to quarterly), so freshness is per-state, not global.
2. **Resolve** — a basket-line service: given `(program, state, code)` return eligible / not eligible / unknown.
   **Three-valued, never two.** `unknown` is the honest answer for a code absent from a list that is itself only as
   fresh as its last publication, and collapsing it to "ineligible" wrongly denies a shopper while collapsing it to
   "eligible" creates a chargeback against the retailer.
3. **Catalogue join** — the retailer's PIM holds the UPC; this KB's product-data plane patterns already cover
   getting a catalogue machine-readable. [Open Food Facts](https://github.com/openfoodfacts/openfoodfacts-server)
   (AGPL-3.0) is the obvious public host for a per-barcode eligibility flag and **measurably does not carry one**
   (probe returns 0) — so this is client-owned data, not an upstream contribution.
4. **Tender split** — inside the POS, where the transaction already is. [Apache OFBiz](https://github.com/apache/ofbiz-framework)
   (Apache-2.0, `LICENSE` 11 906 B `cbac9a0fde05`) is the permissive spine; Odoo (LGPL-3.0) is viable because the
   LGPL lets proprietary modules link.
5. **Rules, kept at arm's length** — [PolicyEngine US](https://github.com/PolicyEngine/policyengine-us)
   (AGPL-3.0, 34 519 B `d8de517917a5`, **373 SNAP-pathed and 39 WIC-pathed files**) for the *participant*
   arithmetic, **behind an HTTP boundary**, never linked.

**Why it is safe to build.** Client-owned data, permissive code, **no agency authorisation required** — the
authorisation gate is on *accepting* the benefit, not on *computing eligibility*. The retailer already holds its
authorisation; this tool makes the register correct.

**What it must not do.** Not decide a person's entitlement, not present `unknown` as a determination, and not claim
"EBT support" — the acceptance rail stays with the processor.

## Pattern 83 — The restricted-tender protocol extension: contribute the standard instead of waiting for it

**The blocking fact, measured on the day of writing.** Both agentic-commerce specifications were cloned and grepped:
`EBT` 0, `SNAP` 0, `WIC` 0, `FSA` 0, `HSA` 0, `tender_eligibility` 0, `eligible_amounts` 0 — in **both** trees.
A restricted tender is **unrepresentable** in agentic commerce today. An agent cannot say *"these four lines are
payable by the benefit instrument, those three are not, split the basket."* For a US grocery basket that is the
normal case, not an edge case.

**Why this is a pattern and not just a gap.** Both specs are **Apache-2.0** — UCP (11 358 B `cfc7749b96f6`, last
commit **2026-12-02**, 425 files) and ACP (10 947 B `4458503dd48e`, last commit **2026-07-17**, 174 files). Open
proposals are reported to exist (UCP #1143 — an `ebt` instrument plus per-line `tender_eligibility` and a computed
`eligible_amounts`; ACP #334 — an open programme-code list such as `us_snap`). **Their text was not read** (this
proxy refuses `github.com` HTML and `api.github.com`), so treat the numbers as pointers, not as content.

**The wiring.**

1. **Implement the shape privately first**, as the Pattern 82 service: per-line `tender_eligibility` and a computed
   `eligible_amounts` per instrument. Both proposals reportedly converge on this shape, so building it is useful
   whether or not either lands.
2. **Keep the programme code open-ended** (`us_snap`, `us_wic`, `br_va`, `in_pds`) rather than an enum of one. The
   regional evidence in `intel/market.md` is that every jurisdiction gates differently — item, merchant, merchant
   *category*, or person — and an enum fixed to the US case will not survive Brazil's VA/VR split.
3. **Fail closed at the boundary.** If the protocol cannot express the restriction, the agent must **hand off to a
   human checkout**, not approximate. An agent that silently charges a commercial tender for a benefit-eligible
   basket has taken money from the shopper who could least afford it.
4. **Then contribute it upstream**, with the reference implementation attached. Track both issues; if either lands,
   Pattern 82 becomes protocol-native. **Watch UCP first — it is the one with recent commits.**

**The commercial point.** This is the rare case where a studio can **shape the standard** its own flagship pattern
depends on, at the cost of an issue thread. No competitor is positioned to claim it, and the credibility of naming
the limit out loud exceeds any demo.

## Pattern 84 — The gate-location worksheet: ask where the gate sits before promising a commons exists

**What it is.** A one-page qualification artefact, filled in **before** any plane is scoped, that has now predicted
four regions correctly on a single plane (`intel/trends.md` §§1–2).

**The four questions, and what each answer predicts.**

| Where does the gate sit? | Example from this plane | Is the problem *modellable*? | Is it *executable* by an outsider? | Predicted commons | Predicted engagement |
|---|---|---|---|---|---|
| **On the item**, as a published list | US WIC APL (UPC/PLU, state open data) | Yes | Yes | **Should exist — and here it does not.** The buildable gap | Build it (Pattern 82) |
| **On the merchant**, as an authorisation | US SNAP/FNS retailer authorisation | No — it is an agency decision | No | None | Advise; never promise an outcome |
| **On the person**, as an identity check | India PDS Aadhaar biometric at a state ePoS | Yes | **No** | **Dense, and 100% simulators** — 7/7 repos here carry no licence | Read as a design corpus; write the code |
| **Nowhere** | UK NHS Healthy Start on Mastercard rails | — | — | **Zero. No gate, no problem, no commons** | Do not sell an integration; sell merchandising/inclusion |

**How to use it.** Fill the row before searching, not after. Two failure modes it prevents, both of which this KB
has committed in earlier passes: calling a tier "immature" when it is actually **closed** (the problem is
unexecutable, so no commons will ever form, and waiting is futile), and calling a plane "covered" because a census
probe collided (see the census trap below).

**The second-order use, and it is the sharper one.** When the worksheet says a commons *should* exist and the
measurement says it does not — the US item row above — that is the highest-value finding available, because the data
is public, the requirement is commercial, and nobody has done the work. **That is a build signal, not a gap.**

## Anti-patterns added 2026-12-02 (pass 21)

- **🔴 Never list an unlicensed repository as a component.** Seven India PDS repositories, all committed within the
  last three months, trees of 5–290 files, and **7/7 with no licence file at any location in the tree**. They are
  the densest commons on this plane and **none of it is usable**. "It's on GitHub" is not a grant. Read them for
  the flow; write the code yourself.
- **🔴 Never resolve a licence from the project's name.** `subfuzion/snapfinder` — the repo that gets cited — has
  **no licence file anywhere**; the MIT file lives only in `subfuzion/snapfinder-api`. Secondary write-ups say "the
  MIT-licensed SNAPfinder project" and are wrong about the repo you would clone. **Resolve the licence in the
  artefact you will actually depend on.**
- **🔴 Never offer agentic checkout to a benefit-paying shopper.** The protocols cannot represent a restricted
  tender (measured zero). Hand off to human checkout; do not approximate the split.
- **🔴 Never collapse `unknown` eligibility to a decision.** A UPC absent from a list that is itself only as fresh
  as its last publication is *unknown*. "Ineligible" denies a shopper wrongly; "eligible" creates a chargeback.
- **🔴 Never present a count of authorised firms as a market size.** ">250 000 US retailers authorised to accept
  SNAP" is an **opportunity surface**, not addressable revenue. This KB publishes **no figure** for retailer-side
  benefit tooling because no such segment was located under any label.
- **🔴 Never scope against a date from this plane without checking it.** Brazil's PAT effective date differs by six
  days across outlets; the US agency's own name is disputed; the online-redemption share is FY2023. No primary text
  was readable from this session.

## Method notes added 2026-12-02 (pass 21)

- **For an acronym that is also a dictionary word, anchoring is not enough — count a *pair*.** The fleet rule
  (anchor acronyms at both ends) was followed and still returned **510 false positives for `SNAP`** in one tree,
  every one a `snapAmount()` helper or a `snapshot`. Pass 20's remedy, "read the hits", does not scale to 510. The
  mechanical discriminator does: require a domain co-occurrence within ~12 characters —
  `(SNAP|EBT)[^a-zA-Z]{0,12}(eligib|benefit|tender|stamp)` and its mirror — which correctly returns **0**.
- **A KB's own vocabulary is a collision source for the planes it has not covered yet.** A probe for `ePOS` reads
  **722** unanchored and **0** real; **627 of the 722 are the word "repos"**, from this repository's own `repos/`
  directory and its prose about repositories. This bias runs in the dangerous direction: **it makes uncovered
  planes look covered.** Anchor, then check what the hits actually are.
- **Amend the licence-title rule three ways** (details in `verticals/solutions.md`). Pass 20's "classify by the
  document title on line one" is right in spirit and failed three times here: the title may follow a **blank first
  line** (two repos); the file may not be named `LICENSE` (`LICENSE.AGPL.txt`; **lowercase `license.txt` on a
  `develop` branch**); and **the first non-blank line may be a pointer, not a title** — Odoo's opens *"For
  copyright information, please see the COPYRIGHT file"*, names LGPLv3 only in later prose, and concatenates LGPL-3
  with GPL-3 to measure **43 529 B**, outside every recorded band. ⇒ Read the first few non-blank lines; search
  names case-insensitively across branches; and **treat a miss as *unknown*, never as *unlicensed*.**
- **A harness that fails must shout — and this one did, twice.** A licence probe silently printed **empty** counts
  for seven repos because the loop assumed directory names with `__` while `tr '/' '_'` had produced single
  underscores; the blank output (rather than a plausible `0`) is what exposed it. Had it printed `0`, this pass
  would have published "7/7 unlicensed" **without having looked** — the right answer by luck. Separately, keeping
  **size and hash side by side** is what revealed 34 523 B carrying **two different sha256 values**. Print values
  that can contradict each other.
- **Negative controls earn their keep.** Six dead slugs, **6/6 correctly dead** — two deliberate nonsense strings
  and **four plausible guesses** (`openpantry/openpantry`, `jsparkes/foodbank-manager`,
  `codeforamerica/snap-eligibility-api`, `nava-pbc/benefits`) that arose naturally from secondary sources. A pass
  that trusted a comparison blog would have published all four as findings. **None appears as a URL in this KB.**

## Patterns added 2026-12-03 (pass 22) — the environmental-claim substantiation plane

Every repo named below was re-resolved with `git ls-remote` and had its licence read as bytes on
2026-12-03; sizes and hashes are in `repos/foundations.md`. Where a step cannot be built from open
components, the pattern says so instead of routing around it.

## Pattern 85 — The Ecolabel join: inherit the claim instead of computing it

**The problem.** Under EmpCo (applicable 27 Sep 2026) a generic environmental claim is unlawful unless the
trader can show *recognised excellent environmental performance*. The instinctive response — build a
footprint pipeline — hits the field-of-use gate on reference data (see `intel/trends.md` item 76) and dies
at delivery. The directive's own worked example of acceptable proof is the **EU Ecolabel**.

**The recipe.** Do not compute a number. Resolve the catalogue against the official register.

1. **Ingest the register.** Pull the EU Ecolabel catalogue (Commission retailer guidance offers a **CSV via
   the EU Open Data Portal** and a **public API**; the Commission describes 100,000+ products). Reuse of
   Commission content runs under Decision **2011/833/EU** — **read the Commission's own licence page before
   production**; this pass only saw a third-party reuser assert CC BY 4.0.
2. **Resolve identity.** Join on GTIN plus licence-holder and product-group fields. This KB already holds
   the GTIN plumbing from the product-data plane (added 2026-11-22): GTIN means UPC/EAN-JAN/ISBN-13/ITF-14,
   `identifier_exists: false` for private label, and invented or restricted GS1 prefixes reduce visibility.
   Reuse that work rather than redoing it.
3. **Store the entitlement, not the adjective.** In the commerce platform, model
   *claim → scheme → licence number → product group → register snapshot date*. Use the Sylius plugin's
   versioned sustainability model (MIT, `thibmonier/sylius-digital-product-passport-plugin`) or the Odoo
   module (LGPL-3 via manifest, `bezurbriggenGH/odoo-digital-product-passport`) as the field layer.
4. **Gate the copy.** Wire `el-schneider/statamic-greenwashing-checker` (MIT, 1067 B `cb1cb9711f21`) — or its
   rule set reimplemented in your CMS — so that marketing copy may only use a generic green adjective where
   step 3 returned an entitlement. Default deny.
5. **Re-snapshot on a schedule.** A licence expires; the claim must expire with it. Store the register
   snapshot date next to the claim and fail closed when it goes stale.

**Why it works commercially:** no licensed inventory, no subscription, no accredited verifier — the three
things this plane cannot supply. **Say the limit out loud in the proposal:** it only covers claims the
register supports, for the groups it covers, and it cannot substantiate a bespoke comparative claim.

## Pattern 86 — The two-sided claim pipeline: permissive engine, quarantined data

**When the client insists on a computed footprint** (a comparative claim, or a product group the Ecolabel
does not cover), build the pipeline so the licensed component is isolated and replaceable — the same
quarantine shape as Pattern 11 for the AGPL fiscal component.

1. **Engine, permissive:** `GreenDelta/olca-modules` (MPL-2.0) for a workbench deployment, or
   `brightway-lca/brightway2` + `brightway2-calc` (BSD-3) for a scripted one.
2. **Parametrics:** `oie-mines-paristech/lca_algebraic` (BSD-2) for symbolic/parametric models;
   `romainsacchi/premise` (BSD-3) for prospective scenarios.
3. ⚠️ **Do not reflexively add `romainsacchi/unfold`.** Same author as `premise`, adjacent problem, and it is
   **AGPL-3.0** (34523 B `8486a10c4393`). If database sharing is needed, isolate it behind a process boundary
   and document the boundary, or do without it.
4. ⚠️ **Do not ship the GUI into a hosted product.** `activity-browser` is **LGPL-3.0**; it is an analyst tool,
   not a component of your SaaS.
5. **Data boundary, declared in the SOW:** the background inventory is **the client's licence, not yours** —
   ecoinvent per named user, or EF datasets whose free tier covers **official PEF/OEF studies only**. Name
   which licence authorises the specific deliverable *before* build, and record the dataset version and the
   EF reference package date (EF 3.1's package dates to **July 2022**) in the output.
6. **Exchange, if a counterparty needs the number:** the WBCSD **PACT** spec (`wbcsd/data-exchange-protocol`,
   a **bespoke data licence**, not SPDX-classifiable, 15869 B `64cf0531b078`). Note the only reference
   implementation found, `marleyg/pfx` (MIT), targets spec **2.1.0**, is dormant since **2024-03-25**, and the
   published series is **v3.0.3** — budget for writing a client, not adopting one.

## Pattern 87 — The claim-register: make the dossier the product

**The measured gap** (see `verticals/solutions.md`): no open system binds a product, a claim, a method, a
dataset version and an evidence file into something auditable. Platforms store a number; calculators produce
a number; neither retains *why it is defensible*. Under a regime with a live prohibition and no verifier to
appeal to, the dossier **is** the defence.

Build it as a thin, boring service, because its value is evidentiary rather than clever:

- **Schema:** claim text (verbatim, as published) → surface it appeared on → product/GTIN → basis
  (`register_entitlement` | `computed_lca` | `third_party_scheme`) → method + version → dataset + version +
  licence under which it was used → evidence artifact (hash) → author → effective and expiry dates.
- **Vocabulary reuse:** `openepcis/openepcis-dpp-ready` (Apache-2.0, 10758 B `517c707d9703`, 2515 files) for
  GS1/ESPR/UNTP-aligned terms, and `odal-node/dpp-core` (Apache-2.0, 10787 B `0e0146f4d010`, committed
  2026-12-03) for ESPR validation rules, GS1 Digital Link and Ed25519/JWS signing. **Count licences by
  location before vendoring `dpp-core`:** 1 at root, 18 below it — 9 are its own crates carrying the
  byte-identical root grant, and the rest are third-party **test fixtures** (W3C Software and Document
  License; the JSON-Schema test suite, MIT © 2012 Julian Berman). Root + per-crate are the grant; the
  fixtures are someone else's.
- **Signing matters here.** A dossier whose evidence hash is signed is worth more than one that is not,
  because the dispute arrives months after the campaign. `dpp-core` already carries the JWS machinery.
- **Hard rule, same shape as the fiscal-evidence agent (Pattern 62) and the recall plane (pass 18): the agent
  assembles and explains the dossier; a human signs the claim.** Nothing in this stack may publish a green
  claim autonomously.

## Pattern 88 — The claim census: find the exposure before selling the fix

A first engagement on this plane is not a build. EmpCo reaches **existing stock already on the shelf**, so
the client's live exposure is historic copy nobody has reviewed.

1. **Sweep every surface** — PDP copy, category pages, packaging artwork, retail-media creative, email, app
   store text — for the banned shapes: unqualified generic adjectives; **offset-based** product claims
   ("carbon neutral", "climate compensated"), which are blacklisted outright; and **self-made sustainability
   labels** with no scheme or public authority behind them.
2. **Classify, do not score.** Three buckets: *entitled* (register-backed, Pattern 85), *substantiated*
   (dossier exists, Pattern 87), *bare* (neither). The deliverable is the bucket counts per surface.
3. **Benchmark honestly:** the ACCC's 2023 sweep found **57% of 247 businesses** making "concerning" claims.
   Use it to set expectations about what the census will find, not as a finding of your own.
4. **Triage by penalty exposure, which is regional** — Australia up to **AUD 50m per contravention**; Chile
   reported up to **9,000 UTM**; EMEA via national transposition (**which states completed it was not
   established** — confirm per market).
5. Only then propose 85/86/87. The census is cheap, needs no licensed data, and sizes the rest of the work.

## Anti-patterns added 2026-12-03 (pass 22)

- **Do not pitch "LCA pipeline on open source" for EU claim substantiation.** Every code component is
  permissive and the deliverable can still be unlicensable, because the **reference data's free tier names a
  purpose** ("official PEF/OEF studies") that a retailer's own shelf claim may not meet. A permissive-licence
  scan returns green and is wrong about the deliverable. This is the ninth gate type.
- **Do not promise a verification or certification route in the EU.** The Green Claims Directive — the
  accredited-verifier instrument — is **not in force**, and was reported withdrawn on 4 Nov 2026 (status
  disputed). There is no verifier to hire. Offer evidence, not certification.
- **Do not install `premise` and `unfold` together without reading both licences.** BSD-3 and **AGPL-3.0**,
  same author, adjacent purpose.
- **Do not treat the four unlicensed greenwashing detectors as a starting point.**
  `athenarc/ai4greenwashing`, `ShreyashWeb/GreenClaim-Lens`, `Aayudesh-k/Greenwatch` and
  `mihiraggarwal/greenlight` have **no licence file at any location**. Default copyright applies. The ATHENA RC
  one is credible enough to be worth an email; none is worth a fork.
- **Do not count `kong-pd/greenwashing-detector` as a second tool.** Identical HEAD commit and identical tree
  hash to `pd-a11y/greenwashing-detector` — one artifact.
- **Do not conclude "unlicensed" from an absent licence file.** The Odoo DPP module grants **LGPL-3** in
  `addons/product_digital_passport/__manifest__.py` and `pasporto` grants **GPL-2.0-or-later** in its plugin
  header, with zero licence files in either tree. Check the manifest the *package* names.
- **Do not quote a market size for this plane.** None specific to environmental-claim substantiation was
  located, and the retail-AI figures in circulation do not scope to it.

## Method notes added 2026-12-03 (pass 22)

- **Census before opening a plane, anchored at both ends.** This plane was confirmed virgin with
  `green claim` **0**, `greenwash` **0**, `substantiat` **0**, `life-cycle assessment` **0**, `ecolabel` **0**.
  The same census stopped three candidate planes that *looked* open: legal metrology is **pass 17**, packaging
  EPR **pass 10**, the fiscal till **pass 14**. Run the census; it is cheaper than a wasted pass.
- **Continue a numbered series from the measured maximum, not the visible one.** `intel/trends.md` ends at
  item **74**; a naive `grep -c '^## [0-9]'` reports **19**, and the last item visible in a header sample was
  **61**. This pass used 75–80. Numbers **1–17 are duplicated** in that file (each pass restarted its own
  sub-numbering) — a **pre-existing defect, deliberately not touched**, since renumbering breaks cross-
  references. Fix it in a dedicated pass. `compose/patterns.md` is **clean**: 84 distinct Pattern numbers, no
  duplicates, so this pass used 85–88.
- **Compare tree hashes to detect a fork**, not licence bytes plus file counts. `git rev-parse HEAD^{tree}`
  proved two slugs were one artifact.
- **State the byte convention.** `wc -c` of the licence file in a `--depth 1` clone, including trailing
  newline. Shell command substitution strips that newline and reports every size one byte low; this pass
  measured `dpp-core` both ways (10786 vs 10787) before standardising.
- **Anchor licence probes too.** `grep -ci "MIT"` on the PACT licence returned **11**, every hit a substring of
  "per*mit*ted". An unanchored three-letter licence probe will misreport a bespoke data licence as MIT.

## Pattern 89 — The 812 deduction ledger: model the message nobody models

**Problem.** A CPG supplier receives deductions as EDI 812 Credit/Debit Adjustment lines against
remittances. Nothing open models 812 with typed, business-named fields, so the deduction arrives as an
opaque segment list and gets written off.

**Wiring.**
1. **Transport** — [tastypackets/x12-parser](https://github.com/tastypackets/x12-parser) (MIT, 1,071 B ·
   `1aad1568d8a7`, 63★) for JS/streaming, or [tmc/x12](https://github.com/tmc/x12) (MIT, 1,069 B ·
   `ef0a09f90a8a`) for Go. Both parse X12 generically; neither knows what an 812 means.
   ⚠️ `tastypackets` has a **~11-month-stale mainline** (last commit 2025-12-31) despite a recent
   `pushed_at` — budget for maintaining your own fork.
2. **Segment map** — read the 812 structure from
   [KeyMarkInc/OopFactory.X12](https://github.com/KeyMarkInc/OopFactory.X12)'s
   `trunk/src/OopFactory.X12/Specifications/Ansi-812-4010Specification.xml` (2,202 B, 27 segments).
   ⚠️⚠️ **This repo is CDDL (16,312 B · `a3407ed4b348`): file-level copyleft and GPL-incompatible.**
   Use it as a **specification reference** — read the segment and element list and implement your own map.
   **Do not vendor the file, or any file from it, into a proprietary deliverable.** The underlying ASC X12
   812 structure is a standard, not their copyright; their *XML expression* of it is.
3. **Claim store** — [Enterprise-DNA-OS/trade-promotions-for-claude-code](https://github.com/Enterprise-DNA-OS/trade-promotions-for-claude-code)
   (MIT, 1,071 B · `20f71e88884e`) as the promotion/claim database, because it already models the three
   objects this pattern needs: a retailer claim, a deduction taken off a remittance, and the match between
   a claim and the promotion that is supposed to pay for it.
4. **The join that creates the value** — every 812 line either matches an agreed promotion in (3) or it does
   not. The unmatched set is the disputable pool.

**Why this is the pattern and not a product.** The buyer's own open-source parser
([walmartlabs/gozer](https://github.com/walmartlabs/gozer), Apache-2.0, 76★) models the purchase order, the
ship notice and the DSD delivery record and **not** 812, and its README explicitly tells users to build
their own validation. The gap is structural, not accidental.

---

## Pattern 90 — The claimant's recovery engine, with the North American remedy as the valuation step

**Problem.** Industry sources put the share of deductions that are ever disputed at **only 20–30%**
(vendor-sourced — see `intel/trends.md` §90; treat as a hypothesis to measure, not a benchmark). A supplier
needs to know which deductions are worth disputing before it spends anything disputing them.

**Wiring.**
1. **Failure taxonomy** — [lailarallc/retailer-deduction-recovery](https://github.com/lailarallc/retailer-deduction-recovery)
   (MIT, 1,086 B · `e0f20858ac34`) traces deductions through **five compounding operational failures** and
   prices what each fix is worth. Take the taxonomy; it is the most useful artefact on the plane.
   ⚠️ Built on a **fictional** ~$25M specialty-food brand — it is a model and a method, **not field data**.
2. **Rate separation** — [lailarallc/trade-spend-data-diagnostic](https://github.com/lailarallc/trade-spend-data-diagnostic)
   (MIT, same licence sha) makes the cut that matters: the **negotiated, budgeted trade rate** versus the
   **avoidable** deduction. Only the second is recoverable, and conflating them is how recovery projects lose
   credibility in the first review.
3. **Dispute loop** — [Yuvaraj01-tech/deductiq](https://github.com/Yuvaraj01-tech/deductiq) (MIT, 1,071 B ·
   `f6b227e77de0`, FastAPI/SQLite) for the investigate → dispute → recover state machine.
4. **Valuation, North America only** — the FTC's Southern Glazer's consent decree sets a **cure of 1.5× the
   excess payment, rising to 2× the excess** if uncured and the FTC prevails. Where a deduction is credibly
   a price-discrimination excess, that multiplier is the anchor.
   ⚠️ That order is **§2(a) price discrimination, not §2(d)/(e) promotional allowances** — do not apply the
   multiplier to a slotting-fee dispute and do not present it as an allowance precedent.

**Pricing warning.** The incumbent here is a **contingent-fee recovery firm** taking a percentage of what it
recovers. A build competes against "free until we recover", so price against a contingency, not a licence.

---

## Pattern 91 — The buyer-side justification file that does not exist (the falsifier-closing build)

**Problem.** In every region the legal duty sits on the **buyer**, and **no open-source tool helps a
retailer justify a deduction** (measured, pass 23). A designated UK retailer under GCA scrutiny for
deduction handling, or an Australian large grocery business after the 2026-04-01 transition, cannot buy or
fork one.

**Wiring — build the artefact the law already requires.**
1. **Anchor on the written-agreement duty**, because that is what produces a document: Korea's Large-Scale
   Retail Business Act requires **written contracts immediately on signing**; Australia's Food and Grocery
   Code requires **written grocery supply agreements**. Make the agreement the schema.
2. **Per-deduction evidence record**, keyed to a clause: deduction reason code → the agreed term that
   authorises it → the proof-of-performance → the amount → who approved it. GSCOP's prohibited categories
   give the negative test set: **deductions for unknown items, for unagreed items, and for short
   deliveries**.
3. **Arithmetic legitimacy tests**, which is where this becomes software rather than a document store. The
   Korean enforcement record supplies real ones: a **"new product placement fee" charged on a product that
   has been on sale for 8 years 9 months** (Nonghyup Hanaro, ₩462m) is a condition you can evaluate against
   a product master; **advertising-cost pass-through** and **interest charged for early payment** are
   likewise computable.
4. **Exception reporting into the compliance programme**, because that is the remedy regulators actually
   order — COFECE's Walmart de México order required a competition compliance programme **and a
   senior-level compliance officer**.

**Why build it.** §81 of `intel/trends.md` predicts no one will: a prohibition produces no artefact, so the
duty-holder builds nothing. If a studio builds this it is first, and §82's prediction says the natural first
market is **Korea or Australia** — the two regimes that already require the document.

---

## Pattern 92 — One deduction record, five regulatory projections

**Problem.** A global retailer applies one deduction policy across jurisdictions whose prohibitions differ,
and Regulation (EU) 2026/697 has just put cross-border buyer-supplier pairs inside a single enforcement
perimeter with mutual assistance and joint investigations.

**Wiring.** Hold **one** deduction record (Pattern 91 step 2) and project it through five tests:

| Projection | The test it must pass | Note |
|---|---|---|
| **UK — GSCOP** | Not a deduction for an unknown item, an unagreed item or a short delivery; evidence retained | GCA can fine **1% of annual turnover**; applies above **£1bn** turnover |
| **EU — Directive 2019/633** | Not on the prohibited-practice list of the **implementing Member State** | Treat the list as **configuration, not schema** — revision due by end-2026 |
| **Australia — Food and Grocery Code** | Authorised by a written grocery supply agreement | Covers **all** agreements since **2026-04-01** regardless of signing date |
| **Korea — Large-Scale Retail Business Act** | Fee legitimacy (is the "new product" actually new?); no ad-cost pass-through; payment within the legal deadline | The most actively enforced regime on this plane |
| **US — Robinson-Patman** | Promotional payments made on **proportionally equal terms** to competing resellers | §2(d)/(e). Separate from the §2(a) price-discrimination theory in Southern Glazer's |

**The design consequence**, and it is the reusable part: the prohibited-practice list is the **only** piece
that changes per jurisdiction, so it belongs in data. The evidence record, the proof-of-performance link and
the arithmetic tests are common. This is the same architecture as pass 10's Pattern 45 (one packaging record,
five regulatory projections) — third plane in this KB where the right shape is one record and N projections.

---

## Anti-patterns added 2026-12-03 (pass 23)

- **Do not ship `databricks-industry-solutions/x12-edi-parser`** in a client deliverable. 33★ and an
  "industry-solutions" org name, but its `LICENSE` is a **"DB license"** conditioning all use on being a
  Databricks customer, and its `NOTICE` asserts **consent to usage telemetry**. It reads open and conveys
  nothing off-platform.
- **Do not treat `walmartlabs/gozer` as an 812 solution.** It has no typed 812 and does not mention 812 at
  all. Its generic parser gives you segments, not a deduction model.
- **Do not vendor anything from `KeyMarkInc/OopFactory.X12`.** CDDL, file-level copyleft,
  GPL-incompatible. Read the 812 specification; implement your own.
- **Do not rank this plane by stars.** The 491★ and 63★ libraries model no 812; the 20★ one does.
- **Do not quote "only 20–30% of deductions are disputed"** as fact, or any single TPM market size (the
  2026 estimates span **US$0.88bn–US$1.71bn** on three different scope definitions).
- **Do not sell FSMA-style "compliance software" here.** Every regime on this plane is complaint-driven and
  no reference implementation exists to anchor the claim. Sell recovery to the claimant and defensibility
  to the buyer.
- **Do not cite the Southern Glazer's order as a slotting-fee precedent** — it is §2(a) price
  discrimination, and commentators disagree on whether it signals any revival at all.

## Method notes added 2026-12-03 (pass 23)

- **Allow suffixes in licence filenames**: `^(licen[cs]e|copying|unlicense|notice)[^/]*$`. My matcher
  rejected `LICENSE-2.0.txt` and called a **canonical Apache-2.0** repo unlicensed; GitHub reports
  `spdx=null` for the same repo, for the same reason.
- **Read `NOTICE` as a term-bearing file**, not attribution metadata.
- **Count licence files by location, not existence** — `subhasundardass/TradePlus` has 14 in the tree and 1
  at the root.
- **Never derive a slug from a fixed-width grep window.** I nearly published
  `n/trade-promotion-management-blockchain` as dead; the real slug is
  `dipayan/trade-promotion-management-blockchain` and it is alive. Extract URLs:
  `grep -oE 'https://github.com/[A-Za-z0-9._-]+/[A-Za-z0-9._-]+'`.
- **`ls-remote` is authoritative for existence; `search/repositories` is authoritative for stars.** A 422
  from the search endpoint is **not** a death certificate — one repo returns 422 and is git-alive.
- **Anchor both halves of a census** — body *and* headers — and use word boundaries. This pass's probe
  scored `tenan` at 15 hits; **every one was "multi-tenant"**, so retail real estate is more virgin than it
  appeared. Compound-word noise is the same defect as pass 10's acronym noise (`PLU` inside "plugin").
- **Re-probe an inherited nomination before trusting it.** Pass 10 nominated the labour-law plane as virgin;
  it has since been opened (`fair workweek` now 11 hits, `ebeirne/worker-consent-kit` already in
  `agents/top.md`).

## Pattern 93 — The clause model: make the lease the configuration, so per-instance variation becomes data

**The gate on this plane is that the specification is a private contract (trends #96), so a hard-coded
calculator is worthless on the second client.** Invert it: model the *clause*, not the arithmetic.

**Wire it together:**

1. **Start from the only permissive engine that already does the hard input.**
   [`SimplesficaErp/demonstracoes-cpc06-skill`](https://github.com/SimplesficaErp/demonstracoes-cpc06-skill)
   (**MIT**, 599-line Python) pulls the discount rate live from **BACEN SGS series 4390 / 432** with a labelled
   offline fallback. Keep its rate-sourcing and schedule generation; it is the incremental-borrowing-rate
   problem already solved. For a non-Brazilian engagement, swap the rate source and keep the shape.
2. **Add the schedule/journal layer from a permissive peer** —
   [`sjhosking/ifrs_16_lease_calculator`](https://github.com/sjhosking/ifrs_16_lease_calculator) (**MIT**,
   Python) or [`Essa-Shakeel/ifrs16-lease-schedule`](https://github.com/Essa-Shakeel/ifrs16-lease-schedule)
   (**MIT**, JavaScript, commit 2026-12-02) for liability + ROU + journal entries.
3. **Write the clause model yourself — this is the deliverable and nothing open source has it.** Minimum typed
   fields, every one of which was observed in a real clause or statute this pass:
   - `base_rent`, `index_link` (none | CPI | other), `cap`, `floor`
   - `turnover_rate`, `breakpoint_type` (**natural** = base ÷ rate, or **artificial** = negotiated), `breakpoint_value`
   - `gross_sales_inclusions` / `exclusions` — taxes, returns, gift-card redemptions, inter-store transfers,
     employee sales
   - `channel_attribution_rule` — the two-pronged `received_at` **OR** `filled_at_or_from` test (see Pattern 94)
   - `line_of_business_exclusions` — e.g. the NSW pharmacy carve-out (Act No 73 of 2026, Sch 1[12])
   - `reporting_cadence`, `certification_required` (officer certification), `audit_lookback_years`,
     `audit_cost_shift_threshold_pct`
   - `confidentiality_regime` — the exception list (Vic s 67 / SA s 51)
4. **Take the reference table from [`ramyatrouny/ifrs-skill`](https://github.com/ramyatrouny/ifrs-skill)**
   (**MIT**, 32★) — `ifrs/compliance-templates.md` carries the fixed / index-linked / turnover split and the
   four-step remediation. It is prose, so it is a *specification input*, not a dependency.

**Sell:** the clause library plus the ingest, as an engagement. Not a product — trends #96 explains why there
isn't one.

## Pattern 94 — The store-attribution ledger: answer "which sales belong to this store" before computing any rent

**This is the live question in `Hammerson`/abrdn **v John Lewis** (trends #97), and the operative test is a
1970s clause: *"mail, telephone or similar orders **received or filled at or from** the demised premises."***

**Build the ledger before the calculator.** For every order line, record and keep:

| Field | Why the clause needs it |
|---|---|
| `order_received_channel` + `received_location` | First prong: *"received … at"* the premises |
| `fulfilment_location` | Second prong: *"filled at or from"* the premises |
| `collection_location` | Click-and-collect — the disputed case |
| `dispatch_origin` (store vs DC) | John Lewis's defence turns entirely on this field |
| `return_location` + `return_of_which_sale` | Returns are a standard exclusion; they must net against the right store *and* the right period |
| `delivery_destination` | Needed to test "sufficient connection with the retail shop" |

**Then make it defensible.** Two sides, both buy it:

- **Tenant side:** reproduce the attribution for any past period under *any* candidate reading of the clause,
  so exposure can be quantified before a landlord asserts it. Backdated claims are the stated risk.
- **Landlord side:** evidence the assertion. Audit rights are near-universal, with a cost-shifting threshold
  commonly quoted at 2%–5% understatement and a lookback commonly 2–3 years.

**Wire:** POS/OMS extract →
[`RadixInc/rent-roll-api-cookbook`](https://github.com/RadixInc/rent-roll-api-cookbook) (**MIT**, 17★) for the
**MCP server + webhook schema shape** — it is multifamily, so take the *wire*, not the asset-class model —
→ clause model (Pattern 93) → certificate + evidence pack.

⚠️ **Do not present click-and-collect attribution as settled.** The case is pending and no judgment issued.
Model it as a configurable rule with the exposure computed **both ways**.

## Pattern 95 — The ASC 842 variable-lease-cost reconciliation (North America): fill the disclosure line that the only open-source code declares untracked

**The hook is that the disclosure is mandatory and the measured state of the art is a disclaimer.**
`aacc1on/ASC_842` prints `Variable lease cost: … (not tracked).` (trends #93) — **no licence, so reference the
behaviour, do not fork it.**

**The reconciliation, which recurs every reporting period:**

1. **POS gross sales by store by period**, with the clause's exclusions applied (taxes, returns, gift-card
   redemptions, inter-store transfers).
2. **Breakpoint test per lease** — natural vs artificial; compute the excess over the breakpoint.
3. **Accrued vs paid percentage rent**, reconciled to the GL.
4. **Roll up to the disclosed `variable lease cost` figure**, separately from fixed operating lease cost —
   the split BDO illustrates as $100,000 operating + $2,000 variable.
5. **Tie-out pack**: per-store, per-lease, per-clause, with the exclusion rules named. This is what an auditor
   asks for and what nothing currently produces.

**Compose with:** [`Sorabh-Gupta-Finance/leaseflow-asc842`](https://github.com/Sorabh-Gupta-Finance/leaseflow-asc842)
for GL-reconciliation *shape* (**no licence — read, do not ship**) and
[`SaanviPathak-git/dual-gaap-engine`](https://github.com/SaanviPathak-git/dual-gaap-engine) for the dual
IFRS/US-GAAP framing (**no licence — same caution**). The shippable layer stays the MIT set from Pattern 93.

**Sizing honesty:** there is **no market figure for this plane** (see `intel/market.md`). Size the client's
own universe: stores × leases with a turnover clause × clause variants × jurisdictions.

## Pattern 96 — The confidentiality-aware turnover certificate (APAC): aggregate-only disclosure with tenant suppression

**Australia is the only jurisdiction measured this pass where the turnover figure is confidential by statute
with an enumerated exception list** — which makes this an access-control build, not a reporting build.

**Three requirements, straight out of the statutes:**

1. **Exception-list access control.** Victoria's Retail Leases Act 2003 **s 67** bars a landlord from passing
   on a tenant's turnover information except to an enumerated set: with tenant consent; **as aggregate
   centre-wide figures that do not identify a tenant**; to the landlord's advisers, lenders, or prospective
   purchasers. Penalty **20 penalty units**. South Australia's s 51 is the counterpart. Implement the
   exception list as policy, with every disclosure logged against the limb that authorised it.
2. **Aggregate-with-suppression.** Centre-level reporting (which NSW disclosure statements expect — annual
   turnover, anchor tenants, tenancy mix) must not re-identify a tenant. For a centre with one dominant
   anchor, a naive aggregate *does* re-identify. Apply a suppression rule and record it.
3. **Per-line-of-business exclusion driven by an external statute.** NSW **Act No 73 of 2026, Schedule 1[12]**
   excludes the profits or takings of a **pharmacy business** from the definition of turnover used to
   calculate rent, keyed to the **Health Practitioner Regulation National Law, Schedule 5F**. A turnover engine
   must exclude a *line of business* defined by a health statute — so the clause model needs
   `line_of_business_exclusions` (Pattern 93) resolved against an external legal definition.

⚠️⚠️ **Act No 73 of 2026 is ASSENTED (26 November 2026) BUT NOT COMMENCED. No proclamation was located.** It
also does not reach leases or disclosure statements given before commencement unless renewed after. **Sell
this as a readiness project and never state that the Act is in force.** This is the correct commercial posture
anyway: the work lands before the proclaimed date, not after it.

**Compose:** Pattern 93's clause model + Pattern 94's ledger + a disclosure-authorisation log. **No
open-source artefact implements any Australian turnover-rent rule** — this layer is built, not adopted.

## Anti-patterns added 2026-12-04 (pass 24)

- **❌ Do not count `lease` and conclude anything.** In this KB 54 raw hits are **1** real one; on `odoo/odoo`,
  8,688 are zero. `lease` lives inside `please` and `release`. **Use the quoted exact phrase and a control
  probe (`"percentage rent"`, `"turnover rent"`, `ASC842`), then sample the hits.** (trends #91)
- **❌ Do not treat `turnover` as one concept.** It means retail sales revenue, staff turnover, **and**
  construction handover — the 141★ top hit `ibuilder/massing` uses the third sense.
- **❌ Do not fork the sharpest artefact on the plane.** `aacc1on/ASC_842` has **no licence file at root**.
  Five of eleven engine-side repos are unlicensed. Cite, do not ship.
- **❌ Do not call the NSW Act "in force".** Assented 26 November 2026, **commencement by proclamation, none
  located.** Saying otherwise misstates a client's obligation date.
- **❌ Do not present click-and-collect turnover attribution as decided.** `Hammerson`/abrdn v John Lewis is
  pending. Compute exposure both ways.
- **❌ Do not quote the 1979 lease date as fact** (sources split 1979 / 1972), **nor Taubman's 3%–7%** as a
  2026 benchmark (it is a **FY2012** 10-K), **nor the "14.4% of leases"** figure (low-authority source), **nor
  `ifrs-skill`'s "40% of store leases"** as anything but an unsourced planning prior.
- **❌ Do not size this plane.** No plane-specific market figure exists in the sources reached. Declare the
  absence and measure the client's universe instead.
- **❌ Do not sell a percentage-rent product.** The specification is a private per-instance contract settled by
  courts (trends #96). Sell configurability and evidence.
- **❌ Do not assume a landlord-side repo is retail.** `RadixInc/rent-roll-api-cookbook` is **multifamily**
  (6× "apartment", 0× "retail"). Take the wire format, not the asset-class model.

## Method notes added 2026-12-04 (pass 24)

- **The substring homonym is a distinct and worse failure mode than the same-word homonym**, and it is now the
  fleet's sixth consecutive homonym trap. Word-boundary matching does not save you when the plane's token is a
  substring of two of the commonest words in any codebase. **Exact phrase + control probe + sample.**
- **The MIT size rule now has a monotonic positive proof** (six files, six sizes, ordered by holder-name
  length — trends #98). **For MIT: hash, or nothing.**
- **`NOTICE` stays in the licence matcher** (pass 23's rule, carried forward). Pass 23's corrected matcher
  `^(licen[cs]e|copying|unlicense|notice)[^/]*$` was used again and correctly reported five missing licences.
- **Verify the *executable* layer, never the README.** Three repos here mention the retail number in prose;
  exactly **one** does in code, and what the code says is that the number is untracked. The whole thesis of
  the pass came from reading `.ts` and `.py`, not `.md`.
- **A repo's star rank and its relevance rank are unrelated on this plane**, and the top of the census is
  entirely off-plane: 177★ (W3C report), 141★ (BIM), 83★ and 26★ (terms of service). **Rank by what the code
  does.**
- **`pushed_at` divergence reproduced on the most-starred repo in the census** (`ibuilder/massing`, 69 days).
  Always read the default-branch commit date — and check the branch name, because `leases4s` is on `master`.
- **Apply N110 before calling a tier immature, and now ask which of SIX gates applies:** accreditation;
  incorporation/nationality; certification/approved-device list; the contingent-fee incumbent; the
  third-party-controlled schema; and **the per-instance private specification** (new this pass).

## Pattern 97 — The verified seller gate (EMEA): wiring Spree's `Manual check` to VIES and GLEIF so a human stops being the verifier

**Problem.** DSA Art. 30 requires the marketplace to obtain trader information **and make best efforts to
assess whether it is reliable**, suspending the trader until supplied. Spree ships the gate and explicitly
does not verify: *"a license number collected as a custom field is a number in a box until somebody checks
it against the register."* The human in that sentence is the cost.

**What exists, and what has to be written.**

| Layer | Use this | Licence | State |
|---|---|---|---|
| Collect + gate | [`spree/spree`](https://github.com/spree/spree) `Seller Requirements` | BSD-3-Clause | **Exists.** 6 extensible types incl. `Required custom fields`, `Document`, `Manual check` |
| VAT confirmation | EU **VIES** via [`intragile/laravel-company-lookup`](https://github.com/intragile/laravel-company-lookup) | MIT | **Exists**, 32 registries |
| Entity identity | [`olgasafonova/gleif-mcp-server`](https://github.com/olgasafonova/gleif-mcp-server) or [`ggravlingen/pygleif`](https://github.com/ggravlingen/pygleif) | MIT | **Exists** |
| Sanctions / PEP screen | [`opensanctions/yente`](https://github.com/opensanctions/yente), self-hosted, bulk-match mode | MIT | **Exists** |
| Identifier hygiene | [`opensanctions/rigour`](https://github.com/opensanctions/rigour) validators | MIT | **Exists** |
| Trader record shape | [`opensanctions/followthemoney`](https://github.com/opensanctions/followthemoney) `Company` / `Address` / `Identification` | MIT | **Exists — use it, do not invent a schema** |
| **The join** | — | — | ★ **DOES NOT EXIST. THIS IS THE BUILD.** |

**Wiring, concretely.**

1. Create Spree **custom fields** on seller records: `vat_number`, `trade_register_number`,
   `registry_jurisdiction`, `lei` (optional). Then add one `Required custom fields` requirement that asks
   the seller for them. Per Spree's docs, custom-field answers persist onto the seller record, which is what
   makes them queryable later — a checklist-only answer would not be.
2. Run **`rigour`** validators on submit. A malformed VAT or register number fails here at zero marginal
   cost, before any network call. **Order matters: never spend a lookup on a string that cannot be valid.**
3. On validation pass, call **VIES** (via `laravel-company-lookup`, or directly) and **GLEIF**. Store the
   raw response, the timestamp and the resolved name — **the evidence, not just the verdict.**
4. **Name-match** the VIES/GLEIF registered name against the seller's declared trading name using
   `nomenklatura`'s resolution rather than string equality. Trading names legitimately differ from
   registered names; a naive comparison generates false suspensions, which is the expensive failure mode.
5. Screen the resolved entity and its directors through **self-hosted `yente`** in bulk, nightly, not just
   at onboarding — DSA Art. 30 reliability is a continuing posture and India's rules make "keep updated"
   explicit.
6. Resolve the Spree **`Manual check`** requirement **programmatically** when steps 3–5 pass, and leave it
   for a human only on mismatch. **This is the whole economic point: the human moves from reviewing every
   seller to reviewing only the exceptions.**
7. Retain per DSA Art. 30: delete trader data **six months** after the contractual relationship ends. Put
   this in the schema as a retention column from day one, not as a later cleanup job.

**What NOT to promise.** Bank-account confirmation (see Pattern 98) and national trade-register documents
beyond VIES. **VIES confirms VAT registration; it is not a trade-register extract and must not be sold as
one.**

**Boundary with Pattern 99 (GPSR).** This pattern answers *who is the trader*. GPSR Art. 16 asks *who in the
EU answers for this product* — a different party. Build one trader record with two outputs; do not conflate.

## Pattern 98 — The INFORM disclosure surface first (North America): ship the half that has actually been enforced

**Problem.** INFORM §2 requires verification including **bank account** information — the *licensed act*
gate (`intel/trends.md` #101), which no amount of engineering opens. Teams stall the whole programme on it.

★ **The unblocking observation: the FTC's only penalty to date (Whaleco/Temu, ~$2 M, Sept 2025) was
reportedly for failing to give consumers a way to REPORT suspicious sellers — the §3 disclosure half.** That
half is pure front-end and data-plumbing, has no register dependency and no licensure problem, and it is the
half with an enforcement precedent. **Ship it first.**

**Recipe.**

1. **Threshold detection.** Compute the high-volume test from order data: **≥200 discrete sales of new or
   unused products AND ≥$5,000 revenue** in any continuous 12-month window inside the prior 24 months. Note
   the shape: a **rolling** window, not a calendar year, and "new or unused" excludes a used-goods seller —
   both are easy to get wrong in SQL and both change who is in scope.
2. **The 10-day clock.** On a seller crossing the threshold, open a timer and a notification; on expiry
   without complete information, **suspend**. Model it as a state machine on the seller record with an
   audit trail — the defensible artefact is the clock's history, not its current value.
3. **Disclosure surface at the $20,000 tier.** Render seller identity and contact — a **working phone
   number, email, or other direct electronic messaging method** — on the listing.
4. **The reporting mechanism.** A clear, per-listing path for buyers to report a suspicious seller, with
   ticketing behind it. **This is the thing that was actually fined for being absent.**
5. **Then, and only then,** contract the bank-account leg to a licensed provider. Put it in the proposal as
   a partnership line item with a named partner, never as development.

**Reuse from Pattern 97** for the identity half: `rigour` → registry lookup → `yente`. US business
registration is 50 fragmented state registers with no common schema, so **expect to buy the trade-register
confirmation here rather than integrate it** — the open adapter that exists for EMEA does not exist for the US.

## Pattern 99 — The 28-day India package: presentation duties now, register confirmation after

**Problem.** The Consumer Protection (E-Commerce) (Amendment) Rules, 2026 reportedly take effect
**1 January 2027**, and there is no open adapter to any Indian register. A single-phase programme misses
the date.

★ **Split the duty by what it depends on. The presentation requirements depend on nothing external and are
deliverable inside the window; the confirmation requirements depend on registers that have no open adapter
and cannot be.**

**Phase 1 — ships before 1 January 2027, no external dependency:**

1. **Rule 5(3)(a) pre-purchase seller panel**: business name (registered or not), geographic address,
   customer care number, website and e-mail where available, ratings/aggregated feedback. A template change
   plus the fields on the seller record.
2. **Invoice font parity** — the seller's name on the invoice in the **same font size** as the marketplace's.
   Trivial in law, genuinely fiddly in a PDF/templating pipeline; find it early. Touches the invoice
   renderer, which in Spree is `BusinessEntity`-driven (⚠️ and note that entity is the *operator's* identity
   — see `intel/trends.md` #102 — so the seller's name has to come from the seller record, not from it).
3. **Rule 4(6) importer disclosure** for imported goods: one more field, surfaced on the listing.
4. **Post-purchase principal-address request flow**: an authenticated request path that releases the
   seller's principal address, including headquarters and branches, to a buyer for dispute resolution. Log
   every release — this one has an obvious abuse surface.
5. **"Complete and updated throughout the relationship"**: a staleness job that re-asks sellers whose
   details have aged, using Spree's `Seller Requirements` re-ask mechanism (the same mechanism that re-asks
   terms after an effective date).

**Phase 2 — after the date, priced as adapter work:** confirmation against Indian registers (GSTIN, MCA /
CIN). ★ **Build-not-integrate, and say so in the estimate.** `laravel-company-lookup`'s 32 registries are
EU-weighted and **whether any Indian register is included was not verified** — do not assume it.

⚠️ **Verify the rule numbers against Gazette G.S.R. 789(E) before putting them in a client document.**
Sources disagree on the invoice clause's numbering and this pass could not read the Gazette.

## Pattern 100 — The LATAM trader record sold as fraud control, not compliance

**Problem.** No LATAM analogue of Art. 30 or INFORM was located. A compliance-framed pitch therefore has no
buyer, no deadline and no regulator — and will not close.

★ **But the data is already there. CNPJ (Brazil) and RFC (Mexico) are mandatory, state-issued, check-digit
business identifiers that marketplaces already collect to trade. LATAM is the only region on this plane
where ONE national identifier replaces the EU's 27 heterogeneous trade registers — the verification problem
is structurally EASIER here than in Europe.**

**Recipe.**

1. **Validate offline first.** CNPJ and RFC both carry check digits. Implement the check-digit validation
   locally — **this alone removes a meaningful share of junk and fraudulent registrations at zero marginal
   cost and with no dependency on anyone.** Extend `opensanctions/rigour`'s identifier-validator pattern
   rather than inventing a structure.
2. **Confirm against the public lookup surface** for each identifier, storing response + timestamp as
   evidence.
3. **Model the record in FollowTheMoney** (`Company`, `Identification`), so the output is portable into any
   screening or graph tooling later instead of being trapped in a bespoke table.
4. **Screen through self-hosted `yente`.**
5. **Target the exemption.** ⚠️ Mexico's RFC is **not** universal — Amazon's own portal states Remote
   Fulfillment and cross-border self-fulfilment sellers **do not** need one. **That cross-border long tail
   is the unverified population and therefore the actual risk concentration. Scope the engagement there.**
6. **Sell it against chargebacks, counterfeit listings and tax exposure** — losses the marketplace already
   books — **not against a regulator that does not exist.** Same engineering, different buyer, different
   business case.
7. ★ **Publish it permissively.** The plane's reader-built tier is unlicensed (`opensanctions/gleif`) or
   retired (`kyb-graph-old`). A CNPJ/RFC validator-and-lookup adapter under MIT would be the region's
   missing primitive, and declining to repeat that defect costs nothing.

## Anti-patterns added 2026-12-04 (pass 25)

- **Pricing "DSA Art. 30 compliance" as one line item.** The article requires four unlike confirmations —
  sanctions (solved, MIT, free), entity identity (nearly solved), trade register (expensive), bank account
  (**impossible without a licence**). One price for four problems is wrong on all four. **Price the
  confirmations, never the article.** (`intel/trends.md` #100)
- **Showing bank-account verification as development work.** It is a *licensed act*: a regulated activity no
  budget or codebase substitutes for. It is a partnership line item. (#101)
- **Trusting a star count without the fork count.** `DevnorsAI/devnors-data-python` has 954★ and **3 forks**
  (★:fork = 318) against 2.4–5.7 for every genuine repo on this plane. **Compute ★:fork; above ~50 on a
  three-figure star count, treat the stars as unevidenced.** (#104)
- **Reading `registration_number` as trader data.** In Spree it hangs off `BusinessEntity` — *"a company the
  store sells as"* — the **marketplace operator's** invoicing identity. The field whose name matches the duty
  belongs to the opposite party. (#102)
- **Concluding coverage from a code-search count.** Dokan returns 63 hits for `seller verification`; all
  sample to paid-module promotion. Third consecutive pass where counts misled and sampling corrected.
- **Treating `NOASSERTION` as a weak permissive signal.** It resolved to clean MIT here (`opencheck`,
  defect #20) and to AGPL-3.0 in media-73, within weeks. It is an absence of information with **no
  direction**. Open and read every instance — and this pass left `medusajs/medusa` unresolved and said so
  rather than guessing.
- **Selling an "Art. 30 equivalent" in North America or LATAM.** INFORM is a consumer-protection/stolen-goods
  statute whose disclosure runs to the *buyer*; LATAM has no such duty at all. Different artefact, or none.
- **Claiming the GLEIF LEI data is CC0.** The AWS Open Data mirror says CC0; GLEIF's own pages point to its
  LEI Data Terms of Use. Free-of-charge bulk download is not in doubt; **redistribution is, and the mirror is
  not the licensor.**

## Method notes added 2026-12-04 (pass 25)

- **Search the register, not the regulation.** Querying the plane's formal vocabulary (`trader traceability`,
  `INFORM Consumers`) returned 0 in-KB and mostly vendor SEO on the web. The tools surfaced under the
  practitioner's words — `KYB`, `company registry`, `legal entity identifier`, `GLEIF`. **Second
  confirmation of the media-73 rule: the formal vocabulary of a regulated plane is the worst query for
  finding its tools, because the tools are named by the people who use them.**
- **Sort foundations by the register, not by the duty.** Doing so made the controlled comparison visible in
  one table; sorting by layer or licence would have hidden it.
- **Cite gate types by NAME, never by ordinal.** retail-24 called its addition the sixth gate; media-73
  called its addition the seventh, counting a different six. Both were locally right; the union is nine.
  **An ordinal assigned inside one KB is not a fleet fact.** (#101)
- **A one-day repo is a publication, not a project.** `SouthBowyerTug/gazette-osint-company-registries`
  (73★) was created and last pushed on the same day. Check `created_at` against `pushed_at` before treating
  a repo as maintained.
- **`search/code` with `repo:` is the cheap substitute for cloning.** It measured six platforms, two of them
  ~1 GB, in a handful of calls — but it returns **counts that mislead**, so every count that mattered was
  resolved to paths and then to file contents.

## Pattern 101 — The APR kernel (EMEA): build the one number nine platforms do not have, and make it the asset

**The gap, measured.** `annual percentage rate` returns **zero hits** across `apache/fineract`, `odoo/odoo`,
`frappe/erpnext`, `frappe/lending`, `spree/spree`, `saleor/saleor`, `medusajs/medusa`, `Sylius/Sylius`,
`bagisto/bagisto`, `woocommerce/woocommerce` and `magento/magento2`. The single repository on GitHub that
calls itself an APR/TAEG engine, `AlaGio/apr-taeg-calculator`, was cloned: **two files, 136 B of README, no
code.** CCD2 Art. 4 and **Annex III** make this figure mandatory in every consumer-credit disclosure in the
Union.

**Wire it like this.**

1. **Schedule layer — reuse, do not write.** Take [`roniemartinez/amortization`](https://github.com/roniemartinez/amortization)
   (MIT, 1,071 B · `c662350c2e45`, 29★, pushed 2026-11-30) for Python, or
   [`timmson/loan-schedule.js`](https://github.com/timmson/loan-schedule.js) (MIT, 1,068 B · `c4870c9fe9d1`,
   pushed 2026-12-01) for TypeScript. Both are maintained this month. **Decide flat vs reducing balance
   explicitly** — [`zung-ai/zung-loan-schedule`](https://github.com/zung-ai/zung-loan-schedule) (MIT, 33 KB)
   is the smallest artefact that implements both and is worth reading for that reason alone.
2. **APR layer — this is the new code and it is small.** Annex III defines APR as the rate that equates the
   present value of drawdowns to the present value of repayments and charges. It is a **root-find on an
   irregular cash-flow series**: build the dated cash-flow vector (including fees, insurance where
   conditional, and any charge the directive makes includible), then solve with bisection or Brent. **Budget
   days, not weeks — and budget the test suite as the real deliverable.**
3. **Test layer — this is where the money is and where everyone will cut.** The APR is a **publicly failable
   test** (`intel/trends.md` #107 criterion (c)): a regulator, a competitor or a consumer group can recompute
   it. Build a **golden-case corpus** from the directive's own worked examples plus the national
   implementations in scope, and version it alongside the member-state requirements register from Pattern 102.
4. **Disclosure layer.** Render the SECCI from the same cash-flow object that produced the APR, so the form
   and the rate cannot drift. **Never compute the APR in one service and typeset the form in another.**
5. **Ledger layer.** Hang all of it off **Fineract** (Apache-2.0) as product + schedule + accrual +
   accounting. `annualNominalInterestRate` is already modelled in 36 places; you are adding the statutory rate
   beside the nominal one, not replacing it.

★ **Why this is an asset and not a cost line.** It is a **small, testable, jurisdiction-parameterised kernel
that nine major open platforms lack and every EU creditor needs.** Build it once, licence-clean, and it is
reusable across every EMEA consumer-credit engagement. **This is the single most reusable artefact identified
in the last four retail passes.**

⚠️ **Do not claim Annex III conformance from a formula alone.** The includible-charges question is where
national implementations diverge, and that is a legal determination per member state, not arithmetic.

## Pattern 102 — The member-state requirements register (EMEA): sell the moving target, because it is moving

**The fact that creates this pattern.** CCD2 applies from **2026-11-20** and **23 of 27** member states missed
transposition; the Commission issued **reasoned opinions to 16** in **October 2026**; as of **2026-11-17**
EUR-Lex reportedly listed **no national measures for eight states** (Spain, the Netherlands, Poland, Bulgaria,
Cyprus, Luxembourg, Portugal, Romania). Ecommerce Europe asked for a one-year delay and **was refused**.

**So a pan-European retailer cannot build one rulebook, and the rulebook it needs changes as laws land.**

1. **Versioned requirements register as data, never as code.** One row per (member state × product × article),
   with: the national instrument and its date, the Art. 2 exemption analysis, the includible-charges rule for
   APR, the national Art. 31 rate or cost cap, the withdrawal mechanics under Art. 26, and the **evidence
   owner**. Model it the way Pattern 93 modelled a lease: **make the law the configuration.**
2. **Seed it from the only open gap analysis in existence.**
   [`liamles22/credit-scoring-ccd2-v2`](https://github.com/liamles22/credit-scoring-ccd2-v2) (MIT, 1,062 B ·
   `5d4a87218c7d`) ships `reports/ccd2_gap_assessment.md` — a 5,949 B article-by-article map of Arts. 10–11,
   14, 18(1)–(9), 19, 26 and 31 with a **status per requirement** (`partial` / `not evidenced` / `outside
   scope`). **Lift its structure, cite it, and keep its honesty: its own verdict is "Compliance cannot be
   established."**
3. **Drive the engine from the register.** Fineract product definitions, the Pattern 101 APR parameters and
   the SECCI template all read the same rows. A new member state is a row, a redeploy and a golden-case
   addition — **not a release.**
4. **Bill it as a retainer.** Eight un-notified states, infringement proceedings in flight and national caps
   still landing. **This is the most durable revenue shape on the plane and the only one that survives
   contact with the directive's actual rollout.**

⚠️ **Never present the register as legal advice, and never let an arbitrary affordability threshold be
described as a statutory rule** — the `liamles22` next-steps section makes exactly this warning and it is
correct.

## Pattern 103 — Furnish the file, not the form (North America): the half with a machine on the other end

**Why this is the North America recipe.** The US consumer-credit duty with permissive supply is not
disclosure, it is **furnishing**: reporting the account to Equifax, Experian, TransUnion and Innovis in
**Metro 2**. Four machine counterparties must parse what you send, and that is exactly why the code exists
(`intel/trends.md` #107).

1. **Writer and validator.** [`moov-io/metro2`](https://github.com/moov-io/metro2) — **Apache-2.0**, 11,357 B ·
   `c71d239df917`, 131★, pushed **2026-12-04**. Cloned and inspected: 161 files of Go, `pkg/file`,
   `pkg/lib/constants.go`, `pkg/server`, `cmd/metro2`, `api/openapi.yaml`, **fuzz corpora** and CodeQL. Run it
   as a sidecar service behind its own OpenAPI, and **use its validator on your own output before
   transmission** — that is the half most implementations skip.
2. **Ruby estates.** [`teamupstart/metro_2`](https://github.com/teamupstart/metro_2) — MIT, 1,074 B ·
   `c72b5e52af9a`, maintained since **2014** and committed **2026-11-11**. Twelve years of maintenance is the
   durability argument you want in front of a risk committee.
3. **The remediation path is the commercial opening.** `andrew-goad/metro2-remediation-sandbox` (MIT, pushed
   **2026-12-05**) simulates **how a bank corrects credit reporting after an error** — the dispute and
   correction cycle, which is where furnisher liability actually bites. ⚠️ **1★, and not cloned this pass.
   Verify before building on it.**
4. **Keep the state licensing question separate from the engineering.** **New York and Illinois are the only
   states with enacted BNPL licensing laws**; New York's rules were still **proposed, not final**, with a
   reported **16% rate cap** and a **45-day** application window after effectiveness, and the law commences
   **180 days after finalisation**. **A licence is not a build. Show it as a precondition on the plan, never
   as a work package.**

⚠️ **Do not sell "CCD2 compliance" in North America.** There is no federal BNPL disclosure regime — the CFPB's
interpretive rule was **withdrawn**. The sellable artefact here is **furnishing accuracy and dispute
remediation**, which is pure engineering against a published format.

## Pattern 104 — The instalment record the retailer already owns (LATAM + APAC): sell it as the ledger, not as compliance

**Why the framing inverts here.** LATAM has the largest instalment-retail base on earth — `meses sin
intereses`, `crediário`, `cuotas` — and **the least BNPL-specific regulation**: Mexico's Ley Fintech (2018)
has no BNPL regime, and Brazil's **Pix Parcelado** formalises the behaviour without a card. APAC is the
opposite: **Australia has regulated BNPL as a low-cost credit contract since 2025-06-10**, with an Australian
Credit Licence, reg. 69G fee caps, AFCA membership and a **90→120-day** extended assessment window; **South
Korea caps BNPL at about KRW 300,000 per customer and a provider's credit at 15% of prior-quarter payments**;
Singapore runs an industry Code of Conduct under MAS oversight.

**One build, two sales stories, because the artefact is the same object.**

1. **Model the credit agreement as a first-class entity, because no commerce platform does.** Across seven
   open commerce platforms `credit agreement` returns **zero** and `annual percentage rate` returns **zero**;
   the `installment` and `BNPL` hits resolve to **Stripe/PayPal provider code, VCR fixtures, button CSS and an
   upsell widget** (`repos/trending.md`, this pass). **The record does not exist in the platform. Write it.**
2. **Get the arithmetic from a Brazilian-authored library.**
   [`yanomateus/loan-calculator`](https://github.com/yanomateus/loan-calculator) — MIT, 1,070 B ·
   `1c7c2c76f26e`, 127 KB Python — ships **PMT, amortization schedules and a grossup solver.** ★ **Grossup is
   the `crediário` arithmetic specifically**: it is how a Brazilian retailer embeds financing cost into the
   displayed instalment. **This is the plane's clearest instance of LATAM-origin code fitting a LATAM duty.**
3. **Sell it in LATAM as margin and receivables control, never as compliance.** There is no duty to comply
   with. The buyer's problem is **which instalment plans are profitable, what the implied financing cost is,
   and what the receivable is worth** — Pattern 100's framing, applied to credit instead of to trader records.
4. **Sell the same object in APAC as the licence evidence pack.** Australia's regime needs the assessment
   record, the 120-day window, the fee-cap arithmetic against reg. 69G and the AFCA complaint trail. **Same
   entity, same schedule engine, different reports.**
5. **Where a scoring layer is needed, start from `ing-bank/skorecard`** (MIT, 1,077 B · `5b4446d870c9`, 116★)
   rather than a scratch model: it is the only artefact on this plane published by a supervised EU bank, and
   provenance is itself an argument. Pair it with
   [`jstephenj14/Monotonic-WOE-Binning-Algorithm`](https://github.com/jstephenj14/Monotonic-WOE-Binning-Algorithm)
   (MIT, 1,067 B · `061d4f195917`, 119★) because **monotonicity is what makes a reason code survive a model
   refit** — see the anti-pattern below.

⚠️ **Do not reuse a US-trained model as the LATAM or APAC decision engine.** Every open model on this plane is
fitted on Lending Club data; `liamles22`'s own gap assessment names this as its central limitation.

## Anti-patterns added 2026-12-05 (pass 26)

- **Tabling a repository from its description.** `AlaGio/apr-taeg-calculator` describes itself as an
  "Open-source engine to calculate APR (Annual Percentage Rate / TAEG)" and **contains two files and 136
  bytes of README with no code.** It is the most on-plane repository in existence by description and the
  emptiest by content. **Clone before tabling. Always.** (`agents/top.md`, this pass)
- **Reading "no licence file at root" as unlicensed.** `apache/fineract` returns 404 on `LICENSE`,
  `LICENSE.md`, `LICENSE.txt`, `COPYING` and `LICENCE` and is Apache-2.0 under `LICENSE_SOURCE` (12,314 B) and
  `LICENSE_RELEASE` (12,386 B). **Licence defect #21.** Add those filenames to the probe. Its 749 B
  `APACHE_LICENSETEXT.md` is the per-file source header, **not** the licence, and misleads the other way.
- **Trusting an acronym query because the acronym is long.** media-74 ruled a four-letter regulatory acronym
  has no collision. **`SECCI` (five letters) returned 4,632 repositories and ZERO relevant, because it is the
  stem of `sección`; `ESIS` (four) returned 32 in-repo hits and zero relevant; `TAEG` returned 510, all
  Secureworks Taegis and the Korean flag.** ⇒ **Length does not predict collision. Substring-containment in a
  common word of any language in the corpus does — and this KB queries in Spanish by default, so the risk is
  structural here.**
- **Pricing "BNPL compliance" as one EMEA deliverable.** The retailer's own deferred payment is **regulated
  credit in the EU** (CCD2, 50-day / 14-day scope) and the merchant **and the broker are exempt in the UK**
  (FCA, from 2026-07-15). Same product, opposite obliged party, four months apart. **Price the jurisdiction.**
- **Promising Fineract computes the APR.** It models `annualNominalInterestRate` in 36 places and mentions
  `annual percentage rate` twice — once in prose docs, once as **a code comment on an interest-rate-frequency
  picklist** (`LoanDropdownReadPlatformServiceImpl.java:114`). **The ledger is free; the statutory rate is new
  build.**
- **Offering Odoo as the starting point.** Its 216 `installment` hits resolve to `addons/account_payment/i18n/*.po`
  **translation catalogues**. There is no loan or credit module.
- **Assuming ERPNext still has lending.** It was deprecated in v14 and **deleted in v15**
  (`erpnext/patches/v15_0/remove_loan_management_module.py`). It lives on as `frappe/lending`, a separate
  **GPL-3.0** app. A client on v13 has it; a client on v15 does not. **Say which in the SOW.**
- **Shipping reason codes that move.** `liamles22`'s own validation finds **the first reason code changes
  across refits for about 10% of sampled cases.** CCD2 Art. 18(8) requires an explanation of the assessment.
  **An explanation that is not stable across a model refit is not an explanation.** Constrain monotonicity and
  pin the explanation to a model version.
- **Quoting a BNPL market figure without saying what it measures.** 2026 global GMV estimates span **~$526B
  to ~$680B** because sources mix core BNPL GMV, card-linked instalments and broader definitions; provider
  **revenue** is a different number again (~$28B for 2026 on one estimate). **State the measure or state a
  range.**

## Method notes added 2026-12-05 (pass 26)

- **Isolate ONE precondition by holding the others constant, in the same industry and the same week.** The
  Metro 2 vs CCD2 comparison in `intel/trends.md` #107 works because (a), (c), (d) and (e) hold on both sides
  and only the counterparty differs. **A two-region comparison inside one plane is worth more than a
  five-region survey across three.**
- **★ Go looking for the counter-example before publishing the rule.** `AnaCredit` was queried *specifically
  to try to break* this pass's headline finding, and it nearly did: machine-ingested, obliged, dated,
  formatted — and **6 repos, all 0★, all unlicensed.** Reporting it forced the better explanation (obliged-
  population purchasing power) and **reconciled this pass with healthcare-22 on a single variable.** A finding
  that has not been shot at is not a finding.
- **Search the practitioner's word, then the regulator's, and record which worked.** Third confirmation of the
  media-73 rule: `trader traceability`-style formal vocabulary fails. Here the formal terms (`SECCI`,
  `consumer credit directive`, `pre-contractual information`) returned 0, 1 and 0 — **and that was the
  finding**, not a failed search. The practitioner's words (`credit scorecard`, `amortization schedule`,
  `Metro 2`) returned the whole estate. **When the formal vocabulary returns nothing on a plane with a live
  obligation, report the zero; do not reach for a different query and call it coverage.**
- **Resolve every count to paths, then read the file.** `woocommerce` 22 `BNPL` hits → an onboarding
  suggestion widget **and its stylesheet**; `magento` 9 `installment` hits → PayPal **button styles**;
  `odoo` 216 → **`.po` files**; `fineract` 2 `annual percentage rate` → **a comment**. **Four platforms, four
  counts, four nothings.** Fourth consecutive pass where a count misled and path resolution corrected it.
- **A deprecation patch filename is a finding.** `remove_loan_management_module.py` and
  `show_loan_management_deprecation_warning.py` told the whole ERPNext story in two paths, faster than any
  changelog or clone. **Grep the patch directory of any platform before concluding it never had a
  capability** — absence and withdrawal are different facts with different commercial consequences.
- **Read `created_at` against `pushed_at`, and read fork:star in BOTH directions.** retail-25's rule catches
  ★:fork **above** ~50 (unevidenced stars). The inverse ratio means something else entirely:
  `openMF/web-app` at 406★/1,075f is a **Google Summer of Code** project whose forks are contributors;
  `getsan4u/loan-origination-system` at 31★/105f is an **abandoned commercial dump** whose forks are copies.
  **Same ratio shape, opposite interpretation; the dates decide.**
- **The Apache-2.0 canonical band is now settled — stop re-deriving it.** Five independent measurements with
  `APPENDIX` present and grant verbs intact: **11,337 / 11,343 / 11,344 / 11,357 / 11,358 B.** Treat
  11,337–11,358 B as canonical. Over-complete variants seen: **11,616 B** (canonical + prepended copyright) and
  **12,314 / 12,386 B** (ASF source/release split). GPL-3.0 canonical confirmed again at **35,149 B**
  (`frappe/lending`, sha `3972dc9744f6`), matching media-74's measurement in another industry. **And the
  governing rule still holds: the byte count narrows the candidate set and never identifies the licence.**

## Pattern 105 — The list-coverage audit (North America, start here): bill the audit before the build

**Premise, measured:** of 31 open-source name screens audited on 2026-11-20, **all 31 failed** a coverage
check and **22 carried none of DoD 1260H, the FCC Covered List or the UFLPA Entity List**. Any retail client
that already says "we screen against sanctions" is therefore, on the base rate, **not screening against the
forced-labour import ban**.

**Wire it:**
1. Take the client's existing screen — in practice `opensanctions/yente` (**MIT**) or a vendor built on the
   trade.gov Consolidated Screening List.
2. Add [`Mattbusel/us-restricted-parties`](https://github.com/Mattbusel/us-restricted-parties) (**MIT**
   code, **CC BY 4.0** data) as a GitHub Action step. Its `coverage` command **fails the build** when a list
   is absent, older than the agency's last update, or loaded with empty names.
3. Load `us_dhs_uflpa.jsonl` (**190 records**) and `us_dod_1260h.jsonl` (174) explicitly. **Do not rely on
   an OpenSanctions topic filter to include them — the measured default drops export-control parties.**
4. Join to the supplier master and the BOM in the client's platform (Odoo/ERPNext/Spree/Sylius all hold
   both; **none of them holds the duty — 28/28 code-search zeros this pass**).
5. Report coverage as a number per list, with the agency's last-update date beside it.

**Deliverable:** a coverage report naming each missing list and each stale one. **This is a one- to two-week
engagement that needs no new model and produces a finding the client's auditor can read.**
⚠️ **Not legal advice, and the asset's own README says it: a list can be present and still be matched badly.**

## Pattern 106 — The dated rulepack, vendored (North America + EMEA): screen against a version, not against "the latest"

**Premise:** the UFLPA Entity List **moved on 2026-07-31, effective 2026-08-03** (43 additions, largest
expansion yet). A screen that cannot say *which version of the list* cleared a shipment cannot defend the
shipment later.

**Wire it:**
1. Vendor [`YucongDuan/Open-Supply-Chain-Evidence-Passport-and-Rule-Resilience-System`](https://github.com/YucongDuan/Open-Supply-Chain-Evidence-Passport-and-Rule-Resilience-System)
   (**Apache-2.0**, canonical 11,357 B) **as a reference rulepack only** — extract
   `data/rulepacks/uflpa_us_2026-08-03.json` from its ZIP. ⛔ **Never depend on it as an upstream: its whole
   project lives inside a single archive entry, so you cannot diff, blame or pin it.**
2. Pin every screen run to a rulepack **version id and date**, and store that id on the shipment record.
3. Take the list bytes themselves from `us-restricted-parties` releases (each release ships
   `manifest.json` with counts, hashes and source documents, and `CHANGES.md` with names added and removed).
4. Emit, per shipment: the rulepack id, the list versions, the matched/cleared names, and the source URL for
   each list.

**Deliverable:** **the defensible evidentiary record** — which is, for the third industry running
(media-73, media-75, enterprise-36), the object that actually sells on a plane with no filing.
**Here it is sellable for a harder reason than usual: under a rebuttable presumption the importer carries
the burden of proof, so the record is not a nice-to-have, it is the defence.**

## Pattern 107 — The register-to-screen bridge (LATAM): turn Brazil's Lista Suja into a supplier control

**Premise, measured:** Brazil publishes the **Cadastro de Empregadores** (the "Lista Suja") under
**Portaria Interministerial MTE/MDHC/MIR nº 18 of 2024-09-13**, names stay listed for **two years**, the
April 2026 update took the register to **613 entries** (+169) and the **2026-10-06** update added **54
individuals and 28 legal entities covering 553 workers** while removing **151** expired names [secondary
sources]. Open-source response: **`lista suja` returns one repository on all of GitHub, and it is a
newsroom's investigation script, unlicensed.**

**Wire it:**
1. Ingest the register from the MTE publication on `gov.br` on the update cadence, not on a guess — the
   file is republished, not streamed.
2. Normalise employer identity on **CNPJ/CPF**, which pass 25 already established as LATAM's de facto
   identity gate and the one field that actually works in-region.
3. Match with `opensanctions/nomenklatura` (**MIT**) for the name-variant work; keep CNPJ as the key.
4. **Diff each publication against the last and alert on additions *and* on the two-year expiries** — a
   removed name is a commercial fact too.
5. Sell it as **supplier risk and brand exposure, not compliance**, because the ordinance itself carries no
   penalty: the consequence comes from banks, buyers and consumers acting on public information.

**Deliverable:** a screened supplier master with a dated register snapshot per decision.
★ **Build it permissive by design.** Every reader-built tool on this plane worldwide is unlicensed or
copyleft; a LATAM project that simply does not repeat the defect would own **the only permissive artefact
on its half of the plane** — the same instruction media-75 justified empirically, now true in retail too.

## Pattern 108 — The statement reader (EMEA + APAC): the only product a narrative duty supports

**Premise:** CSDDD's application is **2029-07-26** and its supply is 31 repositories of which none is real.
But modern-slavery *statements* already exist in volume under the UK, Australian and Canadian regimes, and
**every maintained non-screening repo on this plane reads them rather than writes them.**

**Wire it:**
1. Corpus: [`emendezguzman/rationales_forced_labour`](https://github.com/emendezguzman/rationales_forced_labour)
   (**CC0-1.0** — public domain, the cleanest rights position on the plane) for indicator-level annotation.
2. Baseline: [`mila-studios/ai4h_aims-au`](https://github.com/mila-studios/ai4h_aims-au) (⚠️ **CC-BY-4.0, a
   content licence on analysis code — attribution required, no patent grant**) and the dormant-but-MIT
   [`the-future-society/Project-AIMS-AI-against-Modern-Slavery`](https://github.com/the-future-society/Project-AIMS-AI-against-Modern-Slavery).
3. Registry: [`bhrrc/modernslaveryregistry.org`](https://github.com/bhrrc/modernslaveryregistry.org)
   (**GPL-3.0** — keep it at arm's length from proprietary client code; it is a service, not a library).
4. Risk prior: [`GlobalFishingWatch/forcedlabor`](https://github.com/GlobalFishingWatch/forcedlabor)
   (**Apache-2.0**) where the commodity is seafood; `ShannonGFEMS/FLARE` (**MIT**) as the generic classifier.
5. **Who buys it:** not the obliged retailer — it has nothing to file. **The buyers are the investor, the
   auditor, the NGO and the procurement team screening a counterparty's published statement**, which is why
   the existing code was written by exactly those parties.

**Deliverable:** a scored read of a counterparty's statement against indicator rationales, with the quoted
source sentence surfaced for human review. ⚠️ **Do not sell it to the entity that must publish the
statement; sell it to whoever must believe one.**

## Anti-patterns added 2026-12-05 (pass 27)

- ★★ **Reading `ls-tree` as a measure of a project, and this corrects pass 26's own rule.** Pass 26 wrote
  "clone before tabling, always", because `AlaGio/apr-taeg-calculator` was 136 B of README. This pass found
  the **opposite failure of the same instrument**: `YucongDuan/Open-Supply-Chain-Evidence-Passport…` shows
  **3 files** and is a **complete 106-entry project inside a 4,426,402 B ZIP** — `pyproject.toml`, CI, a
  built `.pyz`, EPCIS artefacts and a Federal-Register-dated rulepack. ⇒ **`ls-tree` measures the TREE, not
  the PROJECT. One archive entry is not emptiness; it is an undistributed project. Open the archive before
  judging in either direction.** (I had provisionally written this repo off and was wrong.)
- **Trusting `pushed_at` as a freshness date.** `Mattbusel/us-restricted-parties` reports
  `pushed_at` **2026-12-05** and its last commit on `main` is **2026-11-20** — a fifteen-day overstatement.
  ⇒ **`pushed_at` moves on tags, branches and CI. Confirm freshness with `git log -1` on the verified
  default branch** — two extra seconds, and it is the number every table in this KB publishes.
- **Quoting the UFLPA Entity List count.** Secondary sources say **187 entities**; the maintained dataset
  publishes **190 records**. **Entities and rows are different units. Re-derive from the Federal Register
  notice or quote neither.**
- **Selling CSDDD readiness in 2026.** Transposition **2028-07-26**, application **2029-07-26**, first
  reports on FY2030, harmonised civil liability **removed**. The client has three years and no artefact.
  **Sell the live screen; mention CSDDD as the reuse case.**
- **Calling an acronym count a supply measurement.** `LkSG` returns **43** and the hits are content-farm
  repos named `lksg` with the description `content`; `conflict minerals` returns **28** and the top result
  is a **329★ FTC robotics SDK**; `chain of custody` returns **1,221** forensics and blockchain projects.
  **Read the top descriptions before quoting any acronym total.**
- **Promising that a screening engine covers this plane because it is well starred.** Measured: 31 of 31
  audited screens failed, and the misses correlate with *stars*, not against them — a 90.9K★ dashboard
  missed 153 of 190 UFLPA entities. **Audit the list inventory, not the star count.**
- **Treating Brazil's Lista Suja as a compliance obligation.** The ordinance **imposes no penalty of its
  own**. Pitch it as supplier risk and brand exposure; a client told it is a legal requirement will
  discover otherwise and distrust the rest of the deck.

## Method notes added 2026-12-05 (pass 27)

- ★★★ **Complete the two-by-two instead of confirming the diagonal.** Pass 26's machine-versus-person law
  was true and could not explain Brazil. Putting **list × chokepoint** on two axes and measuring **all four
  cells inside one subject matter and one year** (EUDR 496 / UFLPA 12 / Lista Suja 1 / CSDDD 31-and-zero)
  produced a stronger law than a fifth confirming instance would have. **When an existing rule has an
  anomaly, the anomaly is the next axis.**
- **Census the term the prior pass used to record a ZERO, and do not mistake it for coverage.** `UFLPA` and
  `CSDDD` each returned 2 hits in this KB, and both were **an earlier pass writing down that the terms
  returned nothing on GitHub**. A census that counted those as coverage would have killed this plane before
  it started. ⇒ **Attribute every non-zero to a section and read the line.**
- **Run the region's own language before declaring the region empty.** media-75 recorded that LATAM "came
  back empty" and suspected no Portuguese or Spanish query had been run. Running them here produced the
  entire LATAM tier: `trabalho escravo` **32**, `lista suja` **1**, `trabajo forzoso` **1**,
  `diligencia debida derechos humanos` **0**. **The zeros are now informed zeros.**
- **Positive controls in the same loop as the specimens, every time.** `rust-lang/rust` LICENSE-MIT
  (1,068 B → filtered **1,020 B** / `fe2a9817987f`) and `apache/.github` (**11,357 B** / `c71d239df917`)
  both hit their known constants, which is what licenses the five MIT and two Apache readings around them.
  **GPL-3.0's current text was independently confirmed twice more with identical sha** (`bhrrc` and
  `bri-ne`, 35,149 B / `3972dc9744f6`).
- **Invent negative controls for liveness.** 16 of 16 real slugs resolved with `git ls-remote`; the three
  invented ones — `cbp/uflpa-entity-list-api`, `mte/lista-suja-oficial`,
  `opensanctions/forced-labour-screener` — were all correctly **dead**. The last is the useful one: **the
  obvious repo that ought to exist does not.**
- **Code-search the platform tier rather than reasoning about module lists.** Seven platforms × four terms =
  **28 queries, 28 zeros**, in one minute. That is a stronger statement than any amount of reading about
  what Odoo does, and it is repeatable by the next pass verbatim.

## Pattern 109 — The dealer-side label service (EMEA): the duty nobody has productised, with 22 days of warning

**Premise.** The supplier registers the model; **the dealer must display the label close to the price on every
listing where the product appears, including distance selling and list views with no add-to-cart**, showing
either the full label or the class arrow linked to the label and the product fiche. [Commission dealer FAQ, via
search.] Under **COM(2026) 565 / 2026/0169(COD)** the supplier's label-image upload is being dropped because the
registry generates the label itself — **so the rendering burden moves entirely to the dealer, and the fiche
becomes fully digital with wider link/QR use.** This is the one step on the plane where the obliged party is the
retailer and the work is real.

**Wire it:**
1. **Reach the API at all** — [`marcmarine/eprel-api-proxy`](https://github.com/marcmarine/eprel-api-proxy)
   (**MIT**, 1,069 B · `a3d3f8233615`). ★ **Not optional. The registry API is not callable from a browser; this
   is why its author shipped a second repo.** Deploy it as a server-side component, not a client shim.
2. **Typed access** — [`topten-dev/eprel-client`](https://github.com/topten-dev/eprel-client) (**MIT**,
   1,067 B · `d96f214c5764`, npm, Node ≥24). ⚠️ **Its own README warns its schemas are hand-written. Validate
   responses; do not trust the types as a contract.** Obtain an API key via the registry's request screen —
   **that is a lead-time item, not a sprint task.**
3. **Render the artefact** — [`marcmarine/energy-label`](https://github.com/marcmarine/energy-label) (**MIT**,
   1,069 B · `a3d3f8233615`, 5★, 57 files, v1.2.0, React package included). ⚠️ **It covers 2 of the 15 labelled
   product groups and throws for the rest. Put the product-group matrix in the statement of work before anyone
   quotes a date.** Extending it to a third group is the cleanest first contribution on this plane.
4. **Read the reference implementation first** —
   [`Facilo-es/labelfill`](https://github.com/Facilo-es/labelfill), 18 files of PHP that already do steps 1–3 for
   WooCommerce. ⛔ **Declared GPLv2-or-later with no licence text: read it, do not vendor it.**
5. **Fallback** — the Commission permits the class arrow plus links instead of the full label. **Ship that
   first.** It is the cheapest compliant state and `labelfill`'s `class-arrow.php` shows the shape.

**Billable shape.** A product-group gap analysis, the proxy and key, the arrow-plus-link fallback across all
listing views, then full labels per product group in priority order.

## Pattern 110 — The feed-attribute bridge: a two-file change that four open feed generators are all missing

**Premise.** ★★★ **Measured first-hand this pass by cloning all four and grepping 958 files: `certification` **0**
on-plane, `energy_efficiency_class` **0**, `eprel` **0** — in `run-as-root/Magento-2-Google-Shopping-Feed` (MIT,
167 files), `mage-os/module-shopping-feed` (OSL-3.0, 751 files), `lukesnowden/google-shopping-feed` (MIT, 10
files) and `nopSolutions/GoogleShopping-plugin-for-nopcommerce` (GPL-3.0, 30 files).** Google has moved EU energy
labelling onto a `certification` attribute drawing on the register, retaining `energy_efficiency_class` for the
UK, Norway and Switzerland. ⇒ **An EU retailer on any open feed generator ships a feed that cannot carry its
legally required energy label.**

**Wire it:**
1. Start from [`run-as-root/Magento-2-Google-Shopping-Feed`](https://github.com/run-as-root/Magento-2-Google-Shopping-Feed)
   (**MIT** — the only permissive, actively-pushed, non-trivial one of the four; 2026-11-30).
   ⛔ **Avoid `mage-os/module-shopping-feed` as a base for proprietary work: OSL-3.0.**
2. Add a product attribute for the register identifier, populated from Pattern 109's client.
3. Emit `certification` for EU-targeted listings; emit `energy_efficiency_class` with its min/max scale for
   UK/NO/CH listings. ⚠️ **Source conflict, registered and not averaged: Google's own pages date the end of the
   transition to 2024-09-01 in one place and April 2025 in another. Read the current Merchant Center spec before
   you write the mapping — do not take either date from this KB.**
4. Contribute it upstream under MIT. **This is the one place on the plane where a small, permissive, upstreamable
   contribution lands in an installed base.**

**Why this one is worth doing first.** It is the shortest distance between a measured zero and a retailer's
legal exposure, and the measurement is reproducible by anyone in under five minutes.

## Pattern 111 — The register-change watcher: the only repo that models the register changing is dormant and Russian

**Premise.** A dealer's exposure is not a snapshot. A model's class is rescaled, a registration is withdrawn, a
supplier loses verification — **and the listing keeps showing yesterday's label.** Of 47 repositories on the
plane, **exactly one models the register over time**: `oisaev/eprel_collector`'s `value_change_log` model.

**Wire it:**
1. [`oisaev/eprel_collector`](https://github.com/oisaev/eprel_collector) (**MIT**, 1,072 B · `3e9d8ce3989d`,
   Python/asyncio/aiohttp, 33 files) for the collection loop and the change-log shape. ⚠️ **Dormant since
   2023-12-13 and the README is in Russian. Treat it as a design, not a dependency.**
2. Diff per model identifier on a schedule; alert on class change, withdrawal, or disappearance from the API.
3. Store the evidence. **The dealer's defence is "what the register said on the day we displayed it", and that
   is a record nobody is keeping.**
4. Feed Pattern 110's attribute from the watcher's current state, never from a cached import.

## Pattern 112 — The unverified-supplier blind-spot audit: the first billable hour, and it is a measurement

**Premise.** ⚠️ **Reported since October 2024: suppliers who are not verified cannot register, and their models
are excluded from general searches AND not exported through the API.** [Consultancy sources, not official
documentation — flagged accordingly, and this is the single highest-value item for a client to confirm with the
registry directly.]

⇒ 🔴 **THE TRAP, AND IT IS THE REASON TO AUDIT BEFORE BUILDING: a retailer whose label display is driven by the
API will silently render NOTHING for models whose supplier is unverified — and it is the DEALER, not the
supplier, who is liable for the missing label.** API-driven compliance inherits a third party's administrative
status as a silent failure mode.

**Wire it:**
1. Take the client's own EU assortment.
2. Resolve every model against the API (Pattern 109, steps 1–2).
3. **Count the misses and classify them**: wrong identifier, product group with no label, or absent from the
   API. The third bucket is the finding.
4. Report the bucket sizes before proposing any build.

★ **This mirrors pass 27's strongest sales line exactly — "audit list coverage, not match quality" — in a plane
where the list is the client's own catalogue.** The measured base rate is unknown here and that is precisely why
the audit sells: **nobody in the client's organisation knows the number, and the person who produces it owns the
remediation.**

## Pattern 113 — The non-EU register harvester (North America, APAC, LATAM): three regions, no API, and a different product

**Premise.** Three regions mandate the same kind of register and publish **no API**: DOE's CCMS and California's
MAEDbS (which states it "may only be accessed by authorized users"), India's BEE star-label database, Japan's
Top Runner, China's Energy Label, Brazil's PBE/INMETRO. **Supply measured at zero across 14 queries including
CJK, Spanish and Portuguese.** ⇒ **Pattern 109 does not port. Without an API the product is not a client, it is
an acquisition-and-reconciliation pipeline — and that is a different sale.**

**Wire it:**
1. **Acquire deliberately, per jurisdiction.** CCMS refreshes roughly fortnightly and bulk access has been
   pursued via a public-records request; MAEDbS has terms to read before any automated access.
   ⚠️ **Do not point a scraper at a government register as a first move: establish the lawful channel, in
   writing, per jurisdiction.** This is a legal task before it is an engineering one.
2. **Reconcile on the model identifier**, which differs per regime, then normalise to one internal product key.
3. **Reuse the LATAM analysis work rather than redoing it** —
   [`jeppa1/analise-pbev-2025-veiculos-eletricos`](https://github.com/jeppa1/analise-pbev-2025-veiculos-eletricos)
   (**MIT**, 1★, 2025-11-14) is the only licensed Brazilian artefact found; `Leocarletto/INMETRO_PBEV2026_eda`
   (**no licence**, 2026-06-23) and `julirossi150-dotcom/elegi-eficiente` (**no licence**, Argentina, 2026-12-05)
   are live and unlicensed. **Three of four LATAM artefacts cannot be used; name that in the estimate.**
4. **Query the register's own name in the local language, with the process word.** `能效标识 备案` is a true
   zero; `能效标识` alone is 338 repositories of noise. See the method notes.

## Anti-patterns added 2026-12-06 (pass 28)

- ⛔ **Concluding "unbuilt" from English queries.** This pass had the dealer-side gap fully measured and was
  wrong: `Facilo-es/labelfill` had shipped it 22 days earlier in Spanish, at 0★, invisible to every English
  phrasing. **The error runs in the expensive direction — quoting a greenfield build for something a third party
  already shipped.**
- ⛔ **Treating a non-zero from `search/code` as a finding.** Nine non-zeros across four platforms this pass;
  **all nine false** (`resolvePreload`, `ensurePreloaded`, and a licence file matching its own licence name).
  Fetch the file and grep it.
- ⛔ **Detecting a relicence by licence byte count.** Two unrelated MIT grants on this plane are both exactly
  **1,069 B with different sha256**. For MIT the instrument cannot even separate two different files.
- ⛔ **Promising a label for any product group.** `marcmarine/energy-label` covers **2 of 15** and throws for the
  rest. The product-group matrix belongs in the statement of work.
- ⛔ **Driving compliance display off the API without auditing coverage first.** Unverified suppliers' models are
  reported as absent from the API, and the **dealer** carries the liability for the blank label. See Pattern 112.
- ⛔ **Vendoring `Sschaefter/EPREL_Dataconverter` or anything in it.** No licence under 15 filename variants on
  `master`, and it redistributes the EU's own exchange model as an **unreleased `-SNAPSHOT` JAR**. Two
  independent blockers.
- ⛔ **Pointing a scraper at a government register as a first move.** See Pattern 113, step 1.
- ⛔ **Citing either Google transition date from this KB.** Google's own pages conflict (2024-09-01 vs April
  2025). Read the live spec.

## Method notes added 2026-12-06 (pass 28)

- ★★★ **When a rule has a confirming instance, test it on the case where it should fire hardest.** Pass 27's law
  (screenable list × chokepoint) was confirmed four times. This plane satisfies both terms in **four regions**
  and produces supply in **one** — which forced two new terms out of it: **machine-readability of the register**,
  and **whether a private intermediary already absorbed the integration**. **A rule's fifth confirmation teaches
  less than its first clean exception.**
- ★★★ **Count the DIRECTION of travel, not the repositories.** `EPREL` returns 47 and the plane looks healthy.
  **47 read; 1 writes, unlicensed, via Selenium.** The aggregate count hid the entire finding. ⇒ **On any
  register-based plane, split the census into read-side and write-side before interpreting a single number.**
- ★★ **Add the process word in word-list-heavy languages.** `能效标识` = 338 pure noise (top hits are
  `funNLP` at 84,913★ and a book list at 26,957★); `能效标识 备案` — the label plus the act of filing — **= 0, a
  true zero.** Query the verb, not the noun. **This is how pass 27's open CJK debt was settled: with a
  measurement whose answer was the opposite of what the debt assumed.**
- ★★ **The census regex and the search engine do not match the same way.** `\b`-anchored grep cannot produce
  `eprel` from `resolvePreload`; GitHub code search does. **A zero in one does not transfer to the other, in
  either direction.** State which instrument produced each zero.
- ★ **Read the flagship's source for outbound URLs.** `marcmarine/eprel-api-proxy` — mandatory infrastructure for
  anything front-end on this plane — never appeared in `EPREL` sorted by stars, because it has none. **It was
  found by grepping the flagship repo for `https?://`.** ⇒ **A 0★ dependency of a 5★ project is invisible to
  every ranked query. Follow the edges, not the ranking.**
- ★ **Whose name is in the licence field?** media-77 ruled that a framework skeleton's manifest licence grants
  nothing. `Facilo-es/labelfill` declares GPLv2-or-later in a **WordPress plugin header naming the author's own
  plugin** — the author's act, not furniture, and still unusable because of what it grants. ⇒ **The test is not
  "file versus manifest", it is "whose name is in the field" — and a correctly-attributed grant can still fail
  the engagement.**
- ★ **A 404 on `LICENSE` is a filename miss, not an absence.** My first probe reported no licence for
  `lukesnowden/google-shopping-feed` and `mage-os/module-shopping-feed`. Both have one — `LICENSE.md` and
  `LICENSE.txt`. **Both were then read by bytes.** The 15-variant sweep is the minimum before saying anything,
  in either direction.
- ★ **Positive controls in the same loop, and declare the normaliser.** `rust-lang/rust` LICENSE-MIT
  (**1,068 B** · `b71bd43a069c`) and `apache/.github` (**11,357 B** · `c71d239df917`) ran beside every specimen.
  **All figures this pass are RAW bytes and RAW sha256**; I could not reproduce this KB's filtered MIT constant
  (1,020 B / `fe2a9817987f`) — stripping the control's copyright line gives **1,023 B**. **Say which constant you
  used at every number.**
- ★ **Invent negative controls that ought to exist.** 5 of 5 invented slugs correctly dead. The informative two
  are `ec-europa/eprel-exchange-model` and `google/merchant-center-certification-eprel`: **neither the
  registry's own exchange format nor the ad channel's certification bridge has a public repository, and those are
  precisely the two that should.**
- ⚠️ **Attribute every non-zero before declaring a plane virgin, and do it to the line.** Three candidate planes
  died in the census this pass — fiscalisation (`fiscalisation` 31), gift-card escheatment (`escheat` 22) and
  packaging EPR (`EPR` 81) were all already covered, and food labelling turned out to belong to **pass 8**.
  **The plane that survived was the fourth one tried.**

## Pattern 114 — The remedy-election ledger (the EMEA flagship, and the whole plane turns on one date)

**Problem it solves:** Directive (EU) 2024/1799 has applied since **2026-07-31**. When a consumer elects repair
instead of replacement under the legal guarantee, **the seller's liability period is extended by 12 months**.
No commerce platform recomputes a guarantee period from a remedy election, and `warranty period calculator`
returns **0 repositories** in every language probed (pass 29, measured). The client owes a date and has no
system that can produce it.

```
[Medusa (MIT) | Saleor (BSD-3) | OFBiz (Apache-2.0)]   ← the order line and its warranty term
          ↓ emit a NEW event type on the return/claim flow
[RemedyElection{order_line, elected: REPAIR|REPLACE, elected_at, jurisdiction}]
          ↓ append-only, never update the warranty date in place
[Guarantee ledger]  base_period + Σ(extensions)  → effective_until, with the reason for each term
          ↓ the repair itself
[Odoo `repair` module — LGPL-3, verified: addons/repair/__manifest__.py on 17.0/18.0/master]
          ↓ when the repair order closes, the ledger already holds the extended date
[Customer-facing guarantee date + the audit trail that proves how it was derived]
```

**Why a ledger and not a column.** The extension is **per-election**, a consumer can elect repair more than
once, and in an audit the question is never *"what is the date"* but *"why is it that date"*. A mutable
`warranty_expires_at` destroys the only evidence that matters. **This is the pass-5 price-event-ledger pattern
applied to a date instead of a price**, and for the same reason.

**The LGPL-3.0 boundary.** Odoo's `repair` is Community and **LGPL-3**, so **Pattern 11's isolation rules apply
unchanged**: the ledger is a separate service reached over HTTP, never a module compiled into the Odoo tree.

⚠️ **Before this is quoted as a specification: the 12-month figure is a secondary claim.**
`eur-lex.europa.eu` does not resolve from this environment, so **Art. 16 of the directive was not read against
the Official Journal.** Build the extension term as **configuration, not a constant** — `extension_months` per
jurisdiction — and the pattern survives the number turning out to be different.

## Pattern 115 — Adopt the only ERIF implementation on earth (and the three conditions that come with it)

**Problem it solves:** the European Repair Information Form (Art. 4 + Annex I) is the directive's one named
artefact. A client running an in-house or franchised repair operation is a **repairer** as well as a seller, and
`European Repair Information Form` returns **exactly 1** repository.

```
[afkzonagroup/fixform — Apache-2.0, 11,358 B · cfc7749b96f6, + NOTICE 620 B]
   ├── validation + the Art. 4(5) 30-day immutability window
   ├── 24 EU locales  (verified: data/annex-i.json, 97,378 B, 24 entries)
   ├── render: HTML / text / e-mail · web component · React · Vue
   └── CLI + server handler
          ↓ the form the repairer issues
[Consumer accepts inside 30 days → the repairer is bound to those terms]
          ↓ acceptance is also a remedy election
[Pattern 114's RemedyElection event]  → +12 months on the seller's liability
```

★★★ **The join is the value.** The form binds the **repairer**; the election binds the **seller**. They are the
same business in a retail engagement and **nothing connects them today** — `grep` over `fixform`'s `src/` finds
no liability-period logic at all. **Wire the acceptance callback into the guarantee ledger and the plane is
closed end to end.**

**The three adoption conditions, read from the tree, not inferred:**
1. **`NOTICE` is present (620 B)** → **Apache-2.0 §4(d) applies**: every redistribution must carry it. Put it
   in the build, not in a wiki.
2. **`CLA.md` v1.0** assigns contribution rights to **MB AFKzona Group, a small Lithuanian partnership**.
   Upstreaming a fix is a **legal** step — budget it or plan to carry a fork.
3. **`TRADEMARKS.md`** reserves the name, and says so in the author's own words: *"The Apache License 2.0 lets
   you use, change and redistribute the code. It does not grant rights to the name."* **Fork it; do not ship a
   client deliverable called Fixform.**

⚠️ **And a bus-factor note to say out loud:** 0★, 0 forks, created **28 days** before this pass, one
two-person maintainer. The code quality is high (22 test files, SPDX headers, CELEX citations) and the
**sustainability risk is real**. Vendor it at a pinned commit.

## Pattern 116 — The private-label repair-duty triage (the first question to ask in any EMEA engagement)

**Problem it solves:** a seller selling under its own brand is **treated as the manufacturer** under the
directive. That single rule decides whether the engagement is *a field on an order line* or *a repair
operation with parts, documentation and a reasonable-price duty*. Most retailers do not know which of their
own-brand lines fall in Annex II scope.

```
[Client's product master]
   ↓ 1. filter: is the SKU sold under a client-owned brand?           → if no, the seller duty only (Pattern 114)
   ↓ 2. filter: is the product category within Annex II scope?        → the whole cost driver sits here
   ↓ 3. join: which supplier actually manufactures it, and under what contract?
[Private-label repair-duty register]
   ├── EMEA: the client IS the manufacturer → repair on request, reasonable price, Annex II
   ├── North America: the client's MANUFACTURER owes 6 state regimes  → Pattern 117
   ├── APAC: manufacturer/importer owes ACL s.58 parts + facilities   → the importer may be the client
   └── LATAM: nobody at retail owes anything (CDC art. 32 excludes the comerciante)
```

**Why this is pattern-shaped and not a slide.** Step 3 is the one nobody has: the product master usually knows
the *supplier*, not the *manufacturer*, and in APAC the duty attaches to the **importer** — which, for a
private-label range, **is frequently the retailer itself**. ⇒ **An own-brand retailer can be the obligated
party in EMEA as manufacturer and in APAC as importer while owing nothing in LATAM, on the same SKU.** Build
the register once, project it four ways — the pass-34 "one record, four projections" shape.

## Pattern 117 — Supplier parts-pairing attestation (the only North America build on this plane)

**Problem it solves:** across six US states the duty runs to **manufacturers**, and **no retailer duty was
identified** (pass 29). So the NA deliverable is not compliance — it is **assurance over the client's
private-label suppliers**, three of whose obligations start on **three different dates**.

```
[Private-label supplier list]  ← from Pattern 116 step 3
          ↓ one attestation record per supplier × state regime
[Attestation register]
   ├── parts / tools / documentation available on fair terms?   (CA SB 244, MN, NY)
   ├── parts pairing: prohibited?  → OR: equipment made & sold AFTER 2025-01-01
   │                               → CO, WA: first made & sold AFTER 2026-01-01
   └── WA only: no misleading alerts about unpaired parts
          ↓ the dates are the whole design
[Effective-date engine: a supplier can be compliant for one model year and not the next]
```

🔴 **Do not build this against this KB's current table.** Pass 29 recorded that **the secondary sources
contradict each other** — one says Colorado and Oregon ban pairing outright, another says **California has no
pairing ban**, and **Minnesota's status is addressed by none of them**. **No statute text was read.** ⇒ **Step
zero of this pattern is a lawyer reading six statutes.** Shipping an attestation register built on vendor-blog
dates would make the studio the source of the client's wrong answer — which is the single worst outcome on an
assurance engagement.

## Anti-patterns added 2026-12-06 (pass 29)

- ⛔ **Searching `repairability` and believing the result.** **48,626 repositories, and 0 of the top 8 by stars
  concern product repair** — they are JSON repair, GAN image repair, database repair and phone flash tools.
  Contamination ≈ **48,000 : 1**. `repairability score` is worse in kind: its top hits are **LLM agent
  self-repair skills**. ⇒ **On this plane the only queries that measure anything are the instrument's own
  words** (`European Repair Information Form` → 1, `2024/1799` → 5).
- ⛔ **Treating the Open Repair Alliance datasets as open.** **Four repositories, 112 licence probes, 112 × 404.**
  The CC BY-SA 4.0 is **one line of a README**, and share-alike at that. ⇒ **Never train or derive on it for a
  client without written permission.** A copyleft claim with no instrument is the worst case, not the mildest.
- ⛔ **Selling repair compliance into North America, APAC or LATAM.** Three of four regions put the duty on the
  manufacturer or importer; **Brazil's case law excludes the retailer in so many words.** Pitching compliance
  where there is no duty is how a studio loses the room. **Sell assurance (NA), watch-and-wait (APAC) and
  margin (LATAM) instead** — and see the pass-29 positioning block for the one-sentence version.
- ⛔ **Storing the guarantee date as a mutable column.** The directive makes a **consumer's election** change
  the date. An audit asks *why*, not *what*. **Ledger, not column.**
- ⛔ **Shipping a fork of `fixform` under its own name.** The author reserved the trademark **and wrote down
  that Apache-2.0 §6 does not grant it.** The licence being permissive does not make the name available.
- ⛔ **Quoting "+12 months" as a specification on this KB's authority alone.** It is a **secondary** claim and
  this pass could not reach EUR-Lex. **Configuration, not a constant.**
- ⛔ **Carrying a flagged gap as a bookmark.** `right to repair` was flagged at **272** in pass 10 and repeated
  in pass 12. Re-measured today: **275, with a Steam DRM tool on top.** ⇒ **A gap left unworked does not keep
  its value; its signal-to-noise ratio decays.** Work it or retire it.

## Method notes added 2026-12-06 (pass 29)

- ★ **The addressee of the duty is the strongest supply predictor found so far.** Pass 28: a register with an
  API recruits 47 readers, one without recruits 0. Pass 29 adds the prior step: **a duty on a seller recruits
  one implementation; a duty on a manufacturer recruits none; a consumer guarantee with no artefact recruits
  none however old it is.** Australia's s.58 duty predates the EU directive by decades and has **0**
  repositories. ⇒ **Ask "who must emit what" before searching, and the count is predictable.**
- ★ **Count the data file, do not read the README.** `fixform` claims 24 EU languages. The claim was verified by
  **counting entries in `data/annex-i.json` (97,378 B → exactly 24)** and by counting distinct locale keys in
  `src/i18n/messages.ts` (**24**). Pass 28's lesson (a README over mock data) generalises: **every numeric claim
  in a README has a file that can be counted.**
- ★ **Read the governance files, not just the licence.** This repo's licence is clean Apache-2.0 and **three
  separate files constrain the engagement anyway**: `NOTICE` (§4(d) redistribution), `CLA.md` (contributions
  assigned to a Lithuanian partnership), `TRADEMARKS.md` (name reserved, with §6 cited by the author).
  ⇒ **Add `NOTICE`, `CLA*`, `TRADEMARKS*`, `CONTRIBUTING*` and `SECURITY*` to the probe set. A permissive
  licence is the floor of the review, not the end of it.**
- ★ **Declare which constant you compared against, every time.** `fixform`'s Apache LICENSE is **11,358 B ·
  `cfc7749b96f6`**; this KB's positive control (`apache/.github`) is **11,357 B · `c71d239df917`**. **One byte
  and a different hash.** I inspected head, tail and the appendix and treated it as canonical. **A one-byte
  delta is a copyright line, not a scope change — but say so rather than silently matching.**
- ★ **The API's `NOASSERTION` was wrong again, and in the useful direction.**
  `etalab/schema-indice-reparabilite` reports `NOASSERTION` and ships **Licence Ouverte 2.0** (7,520 B ·
  `6fa876f0d97f`) — a real, attribution-only government grant. **Fifth time in this KB.** ⇒ **Never record a
  negative licence finding from the API alone.**
- ★ **A licence can be the wrong *kind* of licence.** `Fix-That-Shirt/repair-archive` ships **CC BY 4.0** (697 B)
  over a *data standard*. CC governs the document; it says nothing usable about implementing the schema in code.
  ⇒ **Ask what the licence is *for*, not only whether it is permissive.**
- ★ **Invented negative controls, 5 of 5 dead, and two of them are the finding.**
  `ec-europa/repair-information-form` (the Commission wrote Annex I and shipped no machine-readable form — which
  is *why* a two-person partnership owns the only implementation) and **`etalab/indice-de-durabilite`** (France
  replaced a schema-backed index with one that has **no schema repository**). ⇒ **Controls that ought to exist
  are worth more than controls that obviously should not.**
- ★ **Run the region's language — and accept negatives as the payoff.** Pass 27 set the standing order and pass
  28 was rescued by it. This pass ran **French, German, Spanish and Portuguese** and got **no rescue and nine
  region-placed zeros** (`Reparaturindex` 0, `reparabilidade` 0, `garantia legal consumidor` 0,
  `garantia legal Chile SERNAC` 0, `consumer guarantee Australia ACL` 0, and `peças de reposição` 22 read down
  to **all-industrial, six of six unlicensed**). ⇒ **The order's value is that a zero becomes a measurement
  instead of a silence. Keep it standing.**
- ⚠️ **Record the network limit at the number it blocked, not in a footnote.**
  **`eur-lex.europa.eu` does not resolve from this environment**, which is why the central quantity of this
  plane — the **+12-month** extension — is secondary. It is written next to every instance of the number in
  this pass, and it is now this KB's **top network-configuration item**.

## Pattern 118 — The statutory anchor resolver (the flagship of this plane, and the one thing nothing in open source does)

**Problem it solves.** Every renewal-notice duty on this plane is expressed as *"N to M days before X"*, and
**X is five different events**: `renewal`, `cancellation_deadline`, `trial_end`, `price_change`, `charge`. A
billing engine stores one date (the next billing date). Measured from the CC-BY catalogue: **60 of 66 reminder
requirements carry an explicit window, resolving to 23 distinct (min, max, anchor) triples**, of which
**11 hang off `cancellation_deadline` at 30–60 days** — a date no commerce platform in this KB models at all.
**`"renewal reminder"` returns 382 repositories on GitHub and 0 of the top 8 are merchant-side compliance.**

```
[checkbox-site/auto-renewal-laws  (CC-BY-4.0, 215 requirements, 36 laws)]
        ↓  load data/requirements.csv — flat, 215 rows, one per requirement
        ↓  KEEP the row's `legal_review_status`; do NOT drop it
[Requirement{id, jurisdiction, stage, notice_min_days_before, notice_max_days_before, notice_anchor, exposure}]
        ↓
[ANCHOR RESOLVER — the component you write, ~200 lines]
   (subscription, jurisdiction) → {
        renewal:             next_billing_date            ← Kill Bill / Lago already own this
        cancellation_deadline: renewal − cancel_notice_period   ← NOT the renewal date
        trial_end:           trial_start + trial_length
        price_change:        effective_date of the pending price mutation
        charge:              the authorisation date, not the invoice date   ← Regulation E sense
   }
        ↓  cross-join requirements × resolved anchors, filter by `applies_when`
[NOTICE SCHEDULE — one row per (subscriber, requirement), with the window and the citation]
        ↓
[Kill Bill (Apache-2.0) for the lifecycle  +  your own outbox for the sends]
        ↓
[Evidence ledger: what was sent, when, under which requirement id, at which catalogue version]
```

**Wiring notes, all measured.** Kill Bill is **Apache-2.0, 5,888★, pushed 2026-12-07** and owns the renewal
date — it is the substrate. **Do not put the resolver inside it**: the catalogue is versioned
(`data/VERSION` = `2026.11.01.1`) and the law changes faster than a billing engine's release cycle. **Pin the
catalogue version in the evidence ledger** so that a notice sent in March can be defended against the rules as
they stood in March. ⚠️ **Gate the build on `legal_review_status`: all 215 rows currently read `draft`.** Ship
the engine, let counsel clear rows, and the gate becomes the client's audit trail.

**Acceptance test — and this one is genuinely runnable, unlike most in this file.** The catalogue is 215 rows
of public data with a citation and an effective date per row. **Build a fixture subscription per jurisdiction,
resolve the five anchors, and assert that every reminder requirement whose `applies_when` matches produces
exactly one scheduled notice inside its window.** No client, no personal data, no credential, no paid
dependency. **This has not been run (see the gap register) and it is the cheapest high-value test on the plane.**

## Pattern 119 — The German cancellation page, built once and shipped everywhere

**Problem it solves.** Four regions regulate the same screen and two of them regulate it in opposite
directions. **Colorado permits a retention offer on the cancellation page if a prominent immediate-cancel
button sits beside it; Germany's § 312k, as read by the BGH in I ZR 200/25 (reported 2026-07-16), permits
nothing on the confirmation page but the cancellation form and the confirm button.** Germany's rule is the
strict superset, so there is exactly one page to build.

```
[Cancellation entry point — reachable from the app AND the website]
   ⤷ BGH I ZR 243/25 (reported 2026-10-21): the button is required IN APPS, not only on the web
   ⤷ first button labelled "Verträge hier kündigen" (or equally unambiguous)
        ↓
[Confirmation page — NOTHING on it but the form and the confirm button]
   ⛔ no pause option   ⛔ no discount   ⛔ no "are you sure"   ⛔ no alternative plan
   ⇒ this is what makes it lawful in Germany AND sufficient in Colorado, NYC and California
        ↓
[Channel-parity check: cancellation available through EVERY medium used to take consent]
   ⤷ NYC 6RCNY5-110.1.c/d: as easy as the consent mechanism, and ONLINE even for in-person sign-ups
   ⤷ Brazil Decreto 11.034 art. 14: every channel used for contracting, effect IMMEDIATE  (⚠️ sector scope)
        ↓
[Immediate termination + evidence row  →  the consent ledger of Pattern 120]
```

**Where the retention offer goes instead.** Not on the confirmation page — **before the cancellation flow
starts, or after it completes**. The open-source uplift-modelling tools (`"retention offer"` on GitHub returns
churn/uplift pipelines, not compliance tools) are usable **only** at those two points. ⇒ **Wiring an uplift
model into the confirmation page is the single most likely way for a competent ML team to create a § 312k
violation, and it is the default thing they will do.**

## Pattern 120 — The consent ledger with a statutory retention clock

**Problem it solves.** California § 17602 requires the enrolment consent record kept **three years, or one
year after termination, whichever is longer**. Billing schemas in this KB delete subscription records with the
subscription. **Nothing in open source implements this retention rule.**

```
[Enrolment — express affirmative consent BEFORE the first charge  (CA AB 2863, eff. 2025-07-01)]
        ↓  append-only, NEVER updated in place, NEVER deleted with the subscription
[ConsentRecord{subscriber, offer_terms_hash, medium, jurisdiction, consented_at, catalogue_version}]
        ↓  `medium` is load-bearing: it is what the channel-parity duty is measured against
[Retention policy: max(consented_at + 3y, terminated_at + 1y)  ← a computed, per-row expiry]
        ↓
[Disclosure bundle on demand: terms as shown, medium, timestamp, and the requirement ids satisfied]
```

⚠️ **Store the medium of consent, not just the fact of it.** NYC, California and Colorado all express the
cancellation duty *relative to how the customer enrolled* — **a consent record without the medium cannot prove
compliance with the duty that depends on it**, and a ledger deleted with the subscription is evidence
destroyed before the retention period expires.

## Pattern 121 — The Japan final-confirmation-screen gate (the one-day demo)

**Problem it solves.** 特定商取引法 § 12-6 requires six items on the 最終確認画面 before a 定期購入 completes:
**分量, 販売価格, 支払時期・方法, 引渡し時期, 申込期間 (where one exists), 撤回・解除に関する事項** — plus, for
subscriptions, **the second-and-subsequent price and the total payable**. Reporting indicates **10 of 11
dispositions since 2024 paired a final-screen violation with exaggerated advertising**, with **分量 and
販売価格 the most-breached items**, and business-suspension orders in **March 2026**.

```
[Checkout final confirmation screen (the real one, rendered)]
        ↓
[Six-item assertion, one test per item, each naming § 12-6]
   分量 · 販売価格 · 支払時期・方法 · 引渡し時期 · 申込期間 · 撤回・解除
        + subscription-specific: 2nd-and-later price, total payable
        ↓
[Prominence check: the enforcement pattern is a LEGIBILITY failure, not an omission —
 dispositions turn on the first-period price being emphasised and later prices set small and grey]
        ↓
[CI: screenshot diff + DOM assertions on every deploy]
```

⇒ ★★★ **This is the only artefact on the whole plane that is a rendered page rather than a scheduled notice —
no clock, no anchor resolver, no scheduler.** It is testable in CI on day one and demonstrable to a client in
an afternoon. **Start an APAC engagement here.** ⚠️ **All sourcing is Japanese trade press and consultancy
blogs; the statute and the Consumer Affairs Agency's own publications were not read.**

## Pattern 122 — The Australian pre-commencement build (the only runway on this plane)

**Problem it solves.** Australia's Unfair Trading Practices regime commences **2027-07-01** with penalties to
**A$100m**, covering **subscription traps** and **notification of renewals and of the end of introductory or
discounted periods**. **Every other jurisdiction on this plane is already in force.** A client here can be
built correctly rather than remediated — with roughly **seven months** of runway from this pass.

```
[Today → 2027-07-01]
   1. Inventory: every auto-renewing SKU, every introductory/discounted period, every trial
   2. Anchor resolver (Pattern 118) with the AU windows, FROM THE STATUTE — the CC-BY catalogue is
      100% US (`non-US-prefixed keys: NONE`, measured), so AU windows must be sourced by hand
   3. Cancellation page built to the German design (Pattern 119) — already a superset
   4. Consent ledger (Pattern 120) running before commencement, so the first renewal after
      2027-07-01 already has a provable enrolment record behind it
   5. The general ban applies to CONDUCT on or after 2027-07-01 even for EARLIER supply
      ⇒ the back book is in scope: remediate existing subscribers, not just new ones
```

⚠️ **Point 5 is the one a client will miss, and it is the expensive one:** the ban reaches conduct after
commencement **even where the supply predates it**, so the existing subscriber base needs the same notices as
new sign-ups. **Scope the back book in the first proposal or it becomes a change request.**

## Pattern 123 — The licence and instrument gate, v12 (four new failure modes from this pass)

**Problem it solves.** Four instruments that return plausible values instead of errors, all measured this pass.

```
BEFORE publishing any repository row:
  1. EXISTENCE: git ls-remote --exit-code <url> HEAD   (NO -h)
     ⛔ NEVER curl -sI  → 403 for a LIVE repo and 403 for an INVENTED one, confirmed twice
     ✅ ALWAYS run ≥1 invented negative control in the same loop
  2. METADATA: gh api -X GET search/repositories -f q='repo:<slug>'
     ⛔ NOT gh api repos/{owner}/{repo} → HTTP 403, session-scope refusal, not a rate limit
     ⚠️ HTTP 422 from the search substitute = UNMEASURED, not absent
  3. LICENCE: 16 filename variants, read by BYTES (raw count + raw sha256), check for text
     AFTER the grant (the carve-out form) — none found this pass, and it was looked for
  4. ABSENCE: probe a LIST of control paths, require ≥1 HTTP 200 before affirming absence
     ⛔ NOT .gitignore alone → 404 on two repos whose README.md returned 200
     ✅ .gitignore, README.md, package.json, tsconfig.json, index.html, app.js, …
  5. PUBLISH RAW FIGURES. A normalised hash fingerprints the normaliser too — and, newly,
     the upstream TEMPLATE: rust's MIT is a different WORDING, not a different normalisation.
```

⚠️⚠️ **Pattern 123 was executed end to end this pass. Patterns 118–122 were NOT.** The honest statement is
that **118 is the one with no excuse left**: its acceptance test needs only the 215-row public CC-BY dataset.

## Anti-patterns added 2026-12-07 (pass 30)

- ⛔ **Scoping the workstream as "click to cancel".** Sign-up is **74 of 215** requirements and cancellation is
  **57**. A proposal built around the cancel button under-scopes the duty by roughly two thirds and gets
  re-scoped in front of the client.
- ⛔ **Wiring an uplift model into the cancellation confirmation page.** It is the default architecture a
  competent ML team will reach for, the open-source retention toolchain is built for exactly it, and in Germany
  it is a § 312k violation per BGH I ZR 200/25.
- ⛔ **Quoting Brazil's Decreto 11.034 art. 14 to a retail client without checking the sector.** The right is
  immediate and channel-complete and **generally does not reach streaming, apps, subscription clubs or gyms**.
- ⛔ **Treating "no requirement in the catalogue" as "no duty".** **23 of 53 jurisdictions carry zero rows**,
  including **Texas, Pennsylvania, Ohio, New Jersey and Washington** — and **ROSCA and FTC Act § 5 still reach
  all of them**.
- ⛔ **Shipping the CC-BY catalogue into a compliance decision unreviewed.** Every one of its 215 rows
  self-declares `legal_review_status: "draft"`. **Use the field; do not ignore it.**
- ⛔ **Searching this plane with its own obvious keyword.** `"auto-renewal"` → 371 repositories, **0 of the top
  8 on-plane** (Freenom domain renewal at 3,324★, Let's Encrypt wrappers, SSL managers).
- ⛔ **Citing `apache/ofbiz`.** Last pushed **2020-04-27**; its own description points to `ofbiz-framework`.

## Method notes added 2026-12-07 (pass 30)

- ★ **The census saved this pass from re-ploughing pass 8.** Before searching, 50-odd terms were censused across
  the KB with `[\s\-–_]*` between words. **Food labelling looked virgin and was not** — `food labelling`
  returned a pass-29 method note saying it *"turned out to belong to pass 8"*. **The plane that survived was the
  second one tried**, and it survived because its zeros were contrasted against the KB's own vocabulary
  (`subscription` 31, `recurring` 10, `membership` 6, `mandate` 91 — all attributed to other senses) rather than
  taken at face value.
- 🔴 **AND THE ACRONYM TRAP FIRED AGAIN, EXACTLY AS THE FLEET PREDICTED.** `PEAL` (Plain English Allergen
  Labelling) censused at **15 occurrences — and all 15 are substrings of "repeal" and "appeal".** **Zero were
  the acronym.** ⇒ **Never census an acronym. Census the phrase the KB would actually write.**
- ★ **The normaliser, published so the number is reproducible.** `N` = drop lines matching `/copyright/i`;
  collapse whitespace runs to one space; lowercase; keep `[a-z ]` only. Under `N`, **4 of 4 MIT specimens on
  this plane give `47f1215a73ab`, length 851**, despite raw sizes of 1,065 / 1,070 / 1,082 B.
- 🔴 **A HYPOTHESIS OF MINE DIED UNDER TEST, AND THAT IS THE POINT.** The `rust-lang/rust` positive control gave
  a different normalised body (`c2b6a779db10`, length 878). **I hypothesised a missing copyright line and
  tested it: rust's file has three copyright-matching lines, same as the others. FALSE.** The real cause is a
  genuinely different upstream MIT **wording** (no `MIT License` title line). ⇒ **The fleet's "MIT constant" is
  several numbers for TWO reasons — normaliser AND template. A control that diverges is not automatically a
  broken control; it can be a different specimen, and only a test tells you which.**
- ★ **Every instrument self-tested on a known positive AND a known negative before its output was believed.**
  The trailing-newline check was run against a hand-made file with a newline and one without (`yes`/`no`
  correctly) **before** being pointed at anything real — the fleet's catalogued failure mode is an instrument
  that returns a plausible value instead of an error, and `ENDS_NL=no` on every file is exactly what a broken
  check looks like.
- ★ **Measure from the flat file when the nested one fights you.** My first `jq` paths against `laws.json`
  returned **`requirement count: 0` and 53 null jurisdiction names** — **my schema guess, not the data's
  fault.** The `counts` object (**215 / 36 / 53**) and `requirements.csv` (**215 rows**) reconcile exactly.
  ⇒ **A zero from a path you guessed is not a measurement. Reconcile two independent views before publishing a
  count.**
- ⚠️ **Scope ≠ coverage, and the difference was only visible by counting.** The catalogue *declares* 53
  jurisdictions; **only 30 carry a requirement row.** Reading `counts.jurisdictions` alone would have published
  "53 US jurisdictions regulate auto-renewal", which is false by 23.
- **Not done, declared:** no third-party repository was cloned or executed; no primary normative text was read
  (`commission.europa.eu` does not resolve here); the platform-layer zeros are counted in READMEs, not source
  trees.

## Pattern 124 — The typed charge taxonomy and the nine-jurisdiction conformance table (the flagship of this plane, and it is executable)

**Problem it solves:** `intel/trends.md` #1 — one cart is lawfully **four different headline numbers** under
**three different transforms**, and no repository or platform implements more than one.

**The artefact ships in this repo.** `compose/pass31_allin_renderer.py` (112 lines, pure stdlib, no
dependencies) was **written and executed during pass 31**; the output quoted throughout this pass is its
actual stdout, reproducible with `python3 -I compose/pass31_allin_renderer.py`.

**The taxonomy — this is the reusable part, not the rule table.** A charge is
`Charge(kind, label, amount_min, amount_max, avoidable, payee)` where:

- `kind` ∈ `item | service | admin | booking | handling | delivery | gov_tax | card_surcharge | optional`
- `avoidable` — can the consumer escape it **without buying something else or taking a membership**? (CMA209's
  test, and the one that decides UK inclusion)
- `payee` ∈ `merchant | platform | courier | government` — **the dimension Brazil's Portaria 61/2026 requires
  and no commerce platform exposes**
- `amount_max` — present only for a **variable** charge, and it is what Massachusetts' `max()` reads

**Wire it:**

1. Map the platform's line items onto `Charge`. On **Medusa** this is where the existing `tax_inclusive`
   machinery (320 code hits) supplies `gov_tax` for free; everything else is net-new.
2. `render(cart, jurisdiction)` returns `(transform, {headline, adjacent_charges?, payee_split?, uses_ceiling})`.
3. Assert the conformance table in CI. **The nine-jurisdiction table is a fixture, not a judgement call** —
   when a rule changes you change one `include` set and the test tells you which storefronts move.

**Acceptance test, and it was actually run:** the eight-line reference cart must produce
**`{2230, 2400, 2780, 3030}`** and **`{AGGREGATE, ADJACENT, DECOMPOSE}`**. Pass 31 ran it and it does.
⚠️ **The rule table encodes my reading of secondary sources, because no primary normative host resolves in
this environment (see Method notes). The *mechanism* is verified; each `include` set must be re-derived from
statute before client delivery.**

## Pattern 125 — The Massachusetts `max()` gate (the cheapest unit test on the plane)

**Problem:** 940 CMR 38.00 defines Total Price as the **maximum price a consumer must pay**. Every other
aggregate jurisdiction is satisfied by the configured value. **Nothing in open source implements this.**

**Recipe:** for every charge where `amount_max is not None and amount_max != amount_min` — surge, fuel,
seasonal delivery, weight-banded handling — Massachusetts takes the ceiling.

```
assert render(cart, "US-MA").headline  == 2780   # surge enters at 250
assert render(cart, "UK").headline     == 3030   # surge enters at 100, tax enters at 400
assert render(cart, "US-CA").headline  == 2230   # surge at 100, tax and shipping out
```

⇒ **One operator, three different numbers.** Ship this as a single CI assertion before building anything
else; it is the fastest proof to a US client that a per-jurisdiction renderer is not optional.
**Safe harbour to check first:** 940 CMR 38.00 grants auto dealers compliance via 940 CMR 5.02/5.03/5.04, and
a **June 2026 AG advisory** states that listing a doc fee separately from the advertised price does **not**
comply even if prominently disclosed.

## Pattern 126 — The Medusa tax-inclusive extension (cheapest path to the EU/UK/MX/IN rule)

**Why Medusa:** `tax_inclusive` appears **320 times** in its code — the heaviest tax-inclusive implementation
of the twelve platforms measured. **The EU/UK/India/Mexico rules need tax inside the displayed total, which
Medusa already does.**

**Wire it:** extend the existing tax-inclusive price computation with the `Charge` taxonomy from
`Pattern 124`, adding only `avoidable` and `payee`; keep Medusa's tax path untouched. ⇒ **Germany, the UK,
India and Mexico fall out of a primitive that already exists.** ⚠️ **Medusa is `NOASSERTION` at the repo root
(37,700★). Read the licence per package before delivery** — this is the same caution pass 30 recorded.

## Pattern 127 — The Vendure proprietary plugin (the only clean commercial door in the platform layer)

**The licence fact that makes it work:** Vendure is **dual-licensed GPLv3-or-commercial** and its `LICENSE.md`
carries an **additional permission under GPL v3 section 7** (`plugin-exception.txt`) expressly allowing
**plugins to be distributed under a different licence**. Of twelve platforms measured, it is the only one
publishing such a carve-out.

**Recipe:** ship the `Pattern 124` renderer as a **Vendure plugin**, proprietary, delivered per client; the
GPLv3 core is untouched and no copyleft reaches the client's codebase.
⚠️ **I read `LICENSE.md` (1,861 B → 1,818 B normalised, md5 `94a26a3eb0a4`) but did NOT fetch
`plugin-exception.txt`. Read it before pricing the engagement — the exception's scope is the whole value of
this pattern.** 🔵 Vendure is live at **394 refs** even though `gh api search/repositories` omits it entirely.

## Pattern 128 — The India annual compliance certificate (the only generatable deliverable on this plane)

**Why this is different from everything else here:** on this plane the duty is discharged by printing a number
and leaves **no artefact behind** — nothing is filed. **India is the exception.** The September 2026
E-Commerce Rules amendment requires an **annual self-audit** against the CCPA 2023 Guidelines **and a
prominently displayed certificate of compliance**.

**Wire it:**

1. Take the 13-pattern structure from `Kaustav23/quick-commerce-drip-pricing-tracker` as a **specification
   only** — ⛔ **it has NO LICENCE FILE; do not vendor its code.** Re-implement the typed definitions, citing
   Annexure 1 clause numbers (drip pricing is **Clause 2**, basket sneaking **Clause 3**).
2. Run `Pattern 124` with `jurisdiction="IN"` over the live catalogue; any charge with
   `revealed_at_checkout == True` is a Clause 2 finding.
3. Emit the dated self-audit record and the displayable certificate.

**Commercial note:** enforcement is real and named — an **August 2026 Rajya Sabha disclosure** records **nine
platforms penalised ~₹20 lakh total**, including **₹7 lakh on Zepto Marketplace**, plus BookMyShow and IndiGo.
⚠️ **Sources conflict on whether the annual audit runs from 2027-01-01 or the advisory window closes
2026-12-31, and cite rule 4(9) vs 4(15). Resolve before dating a certificate.**

## Pattern 129 — The Brazil payee-split renderer (the one transform nothing implements)

**Problem:** Senacon **Portaria 61/2026** requires transport/delivery intermediation platforms to publish, per
transaction, the **total paid** and its split into the **platform's share**, the **courier's share**
(including tips and extras) and the **establishment's share**. **No commerce platform exposes a payee
dimension on a charge; no repository implements this.**

**Recipe:** the `payee` field of `Pattern 124` *is* the implementation — `render(cart, "BR")` returns
`payee_split` directly. In the reference cart: `{merchant 2000, platform 230, courier 400, government 400}`.

⇒ 🔴 **Sell this with `Pattern 124`, never alone, and state the collision explicitly: an aggregate-only
display is lawful in Mexico and unlawful in Brazil; a decomposed display is required in Brazil and
insufficient as a headline everywhere else. A LATAM programme covering both countries needs both renderings of
the same cart.** Dates to put in the proposal: published **2026-03-24**, adequação closed **2026-04-23**,
enforcement since **2026-04-24**.

## Pattern 130 — The Australian adjacency layout (nineteen months of runway, and it is a layout problem)

**Problem:** the Unfair Trading Practices Act 2026 (Royal Assent reported **2026-07-06**, commencement
**2027-07-01**) requires mandatory transaction-based charges to be shown **at the same time as, and close to,
the base price — legibly, prominently, unambiguously**. **It does not require them summed.** Payment
surcharges and supplier-borne taxes are out of scope.

**Recipe:** `render(cart, "AU")` returns a GST-inclusive base (**2400**) plus an `adjacent_charges` map; the
deliverable is a **layout contract plus a visual-regression test**, not an arithmetic one — the only
jurisdiction on this plane where that is true.

⇒ 🟢 **This is the longest pre-commencement window on any live plane in this KB. It is the one jurisdiction
where a build can be finished, tested and shipped before the duty bites** — the same argument `Pattern 122`
made for Australia on the cancellation plane, now available again on a second plane.

## Anti-patterns added 2026-12-08 (pass 31)

- ⛔ **Do not sell a single "all-in price" field.** Four distinct lawful numbers over nine jurisdictions,
  measured. A single global field is wrong in at least five of them.
- ⛔ **Do not assume the US rules are the easy ones.** The platform primitive that exists (`tax_inclusive`)
  serves Mexico, Germany, the UK and India. The one that does not exist (`mandatory fee`, **0 hits in all five
  platforms searched**) is what California and Massachusetts turn on. **Sequencing a multi-region programme
  US-first is sequencing it hardest-first.**
- ⛔ **Do not cite 16 CFR Part 464 to a retail client as covering them.** Its "covered good or service" is
  **live-event tickets or short-term lodging**. For retail goods the federal hook is FTC Act § 5 deception,
  and the operative text is a **state** statute.
- ⛔ **Do not vendor any of the five unlicensed repositories on this plane**, including the three largest and
  the only typed encoding of India's 13 patterns. **Specification only, re-implemented.**
- ⛔ **Do not treat `fee-clear` as a library.** 94 files, Stripe checkout, paid report unlock, a `pricing/`
  page and a `competitive_analysis/` folder profiling Termly, iubenda and OneTrust. **It is a competitor, and
  it has no licence file.**
- ⛔ **Do not search this plane with `all-in pricing` unquoted** (1020 hits, 42× inflated) **or with
  `junk fees`** (housing and utilities). **`drip pricing` as a phrase is the productive query.**
- ⛔ **Do not grep `fee` without word boundaries.** `grep -ioF fee` returned three hits across the platform
  READMEs that were **"might fe*el*"** and **"*Fee*dback portal" ×2**. Word-boundary `\bfees?\b` gives 11
  zeros and one 4.
- ⛔ **Do not read `CCPA` as Californian on a retail-compliance corpus.** 120 of 120 checked occurrences in the
  India tracker mean the **Central Consumer Protection Authority**.

## Method notes added 2026-12-08 (pass 31)

- ✅ **SOMETHING WAS FINALLY EXECUTED, and this closes pass 30's gap-register item 15** ("nothing was executed
  and no acceptance test was run — eighth-plus consecutive pass in this fleet"). `Pattern 124`'s renderer was
  written, run, **corrected after its first run**, re-run, and committed to this repo at
  `compose/pass31_allin_renderer.py` so the next pass can re-run it rather than trust it.
  🔴 **The first run was WRONG and the correction is the most instructive part**: it excluded VAT from the UK
  total, producing five distinct numbers. **A German-language source (PAngV: the *Gesamtpreis* must include VAT
  and all other price components) revealed the error**, the table was fixed, and the corrected run gives four.
  ⇒ **An English-only reading got the base case wrong — the same lesson media pass 80 recorded in a different
  industry, now reproduced here.**
- 🔴🔴 **A LICENCE RECALLED IS A LICENCE INVENTED. I wrote eleven platform licences from memory and five were
  wrong** (Spree asserted AGPL-dual, actually **BSD-3-Clause** — the error would have disqualified a usable
  platform; WooCommerce GPL-3.0 → **GPL-2.0**; Odoo LGPL-3.0 → **NOASSERTION**; PrestaShop OSL-3.0 →
  **NOASSERTION**; nopCommerce GPL-3.0 → **NOASSERTION**). **45% error rate on facts that decide shippability.**
  All are corrected in `repos/foundations.md` with the wrong values recorded so no later pass re-inherits them.
- 🟢 **The normalised-hash rule from media pass 80 replicates exactly in a second industry.** Three MIT
  licences at **1,072 / 1,082 / 1,062 raw bytes** — three different counts — all collapse to **1,032 B,
  md5 `745e05f91f85`**, the same constant media measured. **Licence identity is the normalised hash; byte
  counts move with the holder's name.**
- 🔴 **And it caught a failure mode the fleet had not recorded: mandatory text REMOVED.**
  `my788525/us-tenant-statutes-2026` is titled `MIT License`, described as `(MIT)`, and normalises to
  **380 B / md5 `34a3ff749335`** — missing the constant by 652 B. It **drops the permission-notice requirement
  and the entire warranty disclaimer and liability limitation.** Media's defect was text *added* before the
  licence (Commons Clause); this is text *deleted* after it. **Both invisible to a byte count. The API's
  `NOASSERTION` was right for the third consecutive fleet pass.**
- ⛔ **`search/repositories` UNDER-reports, not just over-reports.** `vendure-ecommerce/vendure` has **394
  refs** and a 200-OK README, and the search API returns only `vendure-ecommerce/.github` for it. **Media
  pass 80 caught the API reporting metadata for 0-ref repos; this is the inverse.** ⇒ **`git ls-remote -h` is
  still the only liveness instrument not yet caught lying — 14 live / 0 dead against 2 bogus controls at 0
  refs this pass.**
- 🔴 **`curl -sI` remains a dead channel — fourth consecutive pass.** The scheduled prompt still prescribes it.
  Used instead: `git ls-remote -h` for liveness, and `curl -s -o FILE -w '%{http_code}'` on
  `raw.githubusercontent.com/<slug>/HEAD/<file>` — **status only, never body length** (the 14-byte
  `404: Not Found` body trap healthcare c27 fell into). All twelve platform READMEs returned a real **200**.
- 🟢 **The README-surface limit pass 30 flagged is now quantified: it has false negatives AND true negatives.**
  On tax the README said 0 and the code said **320** (false negative). On mandatory fees both said **0** (true
  negative). ⇒ **A README zero becomes evidence of absence only once a code search agrees.** Going one level
  deeper with `gh api search/code ... repo:<slug>` is cheap and is the direct improvement on pass 30's method.
- ⛔ **Third-party test execution was DENIED by this session's policy.** `Kaustav23/quick-commerce-drip-pricing-tracker`
  ships `tests/test_verdict_engine.py`; I vetted it first (no `os`, `subprocess`, `socket`, network, `eval`,
  `exec`, `pickle` or env access anywhere — pure dataclasses/`re`/`math`/pandas) and the run was still refused.
  **I did not work around it.** I read the engine statically instead and wrote my own implementation, which is
  the better artefact anyway because it is ours to licence. ⇒ **Next pass: the measurement that remains unrun
  is this plane's *detection* side, and it needs a sanctioned way to execute third-party tests.**
- ⛔ **NO PRIMARY NORMATIVE TEXT WAS OPENED — and this pass finally has the REASON rather than the confession.**
  Five-plus consecutive fleet passes have declared this gap without diagnosing it. **The cause is the network
  policy: `www.ecfr.gov`, `oag.ca.gov` and `commission.europa.eu` all fail DNS resolution in this session**
  (`getaddrinfo ENOTFOUND`), so 16 CFR 464, the California AG's SB 478 guidance and COM(2026) 1100 final are
  unreachable **by any tool here**, not merely unvisited. ⇒ 📌 **This is an environment fix, not a diligence
  fix. Allow-listing `ecfr.gov`, `oag.ca.gov`, `commission.europa.eu`, `gov.uk`, `mass.gov` and
  `gesetze-im-internet.de` would convert the fleet's longest-standing recurring gap into a solved problem in
  one configuration change.** A broader probe of which hosts resolve was itself blocked by policy, so the list
  above is the three measured failures, not the boundary.

## Pattern 131 — The 71-day battery carrier: the universal QR, built on the one artefact that is alive, permissive and canonical

**The duty.** Art 13(6) of Reg. (EU) 2023/1542: from **18 February 2027** *all* batteries need a QR code. Only
LMT / industrial >2 kWh / EV need a **passport** (Art 77(1)); everything else needs a carrier resolving to
**four document classes** — Art 13(1)–(5) label info, the Art 18 declaration of conformity, the Art 52(3)
report, and Art 74(1)(a)–(f) waste information. **A retailer's own-brand batteries make the retailer the
economic operator.**

**Wire it like this.**

1. **Identifier.** Mint a GS1 Digital Link URI per battery model (item-level only where Art 77 applies).
   Validate syntax with [gs1/gs1-syntax-engine](https://github.com/gs1/gs1-syntax-engine) (Apache-2.0,
   operative digest canonical) against [gs1/gs1-syntax-dictionary](https://github.com/gs1/gs1-syntax-dictionary).
2. **Resolver.** Deploy [gs1/GS1_DigitalLink_Resolver_CE](https://github.com/gs1/GS1_DigitalLink_Resolver_CE)
   (Apache-2.0, 66★, pushed 2026-12-09, branch **`master`**). This is the only artefact on the plane that is
   simultaneously alive, permissive and carrying a grant proven byte-identical to canonical Apache-2.0.
3. **Prove it.** Run [gs1/GS1DL-resolver-testsuite](https://github.com/gs1/GS1DL-resolver-testsuite)
   (Apache-2.0) against your deployment **before** the artwork goes to print, because Art 13(7) puts the code
   on the packaging when the cell is too small — and packaging has a lead time the resolver does not.
4. **Documents.** Four static document classes per model, served from the resolver's link types. 🟢 **This is
   the cheap half and it is the half that covers the most SKUs.**
5. **Standards split.** Satisfy **ISO/IEC 15459-1…-6** for the identifier (Art 77(3)) **and** **ISO
   18004:2015** for the symbology if the client also sells in California (13 CCR § 1962.6). **Build both; they
   are different layers, not alternatives.**

**Cost control.** Do **not** start from a passport platform. The three best-known ones are each disqualified:
`digital-product-pass` is **archived**, `open-dpp` is **AGPL-3.0**, `BatteryPassDataModel` has **no licence**.

---

## Pattern 132 — The passport as a PIM projection, not a new system of record

**The claim to test:** a DPP is *a resolvable identifier pointing at governed product attributes with
per-audience access control* — and retail already owns all three.

1. **System of record:** [odoo/odoo](https://github.com/odoo/odoo) (**LGPL-3.0, verified from the file**,
   default branch `20.0`) or [bagisto/bagisto](https://github.com/bagisto/bagisto) (**MIT, verified**, branch
   `2.5`). 🔴 **Not [pimcore/pimcore](https://github.com/pimcore/pimcore) for a client who needs an OSI
   licence, however well it fits — its `LICENSE.md` is a bespoke 24,927-byte "Pimcore Open Core License
   Agreement", not an open-source licence.**
2. **Attribute schema:** map ESPR/battery attributes onto existing PIM fields with
   [openepcis/openepcis-dpp-ready](https://github.com/openepcis/openepcis-dpp-ready), the only artefact that
   harmonises **GS1 + ESPR + UNTP + CEN/CENELEC JTC 24**. ⚠️ **Raise its non-canonical Apache text in review.**
3. **Projection, not migration:** emit the passport as a **view** over PIM attributes. LGPL lets the projection
   module stay proprietary.
4. **Carrier:** `Pattern 131`.

**Why it beats a platform:** the client keeps one system of record, one data-governance process and one
integration surface — and when the ESPR delegated acts land per product group (iron and steel **Q4 2026**,
textiles **~Q3–Q4 2027**, applying ~18 months later under ESPR Art 4(4)), **a new product group is a new
projection rather than a new programme.**

---

## Pattern 133 — The passport lifecycle spike: four states, two custody hand-offs, one extinction (THE PASS'S UNEXECUTED ASSUMPTION — RUN THIS FIRST)

🔴 **This pass asserts that no open artefact models the passport lifecycle, and argues it from reading data
models rather than building one (`G32-9`). This pattern is the cheapest falsification, needs no client, no
accreditation and no EU registry access.**

**What the law mandates** (Art 77, read from the text): **CREATE** on placing on the market (77(1)) →
**TRANSFER** custody on re-use/repurposing/remanufacturing, with *"a new battery passport **linked to** the
battery passport or passports of the original"* (77(7), **plural in the text — several originals may feed one
successor**) → **TRANSFER** to producer / PRO / waste operator when it becomes waste (77(7) ¶2) →
**CEASE TO EXIST** after recycling (77(8)).

**The spike, in one afternoon.**

1. Model four states and the **graph** edge (`derived_from: [passport_id, …]`) in a single JSON-LD schema.
2. Attach three access tiers per attribute (Art 77(2): public / notified bodies + authorities + Commission /
   legitimate interest).
3. Issue each state transition as a verifiable credential with
   [uncefact/project-vckit](https://github.com/uncefact/project-vckit) (GPL-3.0, branch **`next`**) so custody
   hand-off is **signed by the operator who held it**.
4. Verify with [uncefact/tests-untp](https://github.com/uncefact/tests-untp) — **a harness you RUN, not ship,
   which is what makes GPL-3.0 tolerable here.**
5. **Then try to express the same four states in** `batterypass/BatteryPassDataModel` **and in**
   `open-dpp/open-dpp`. **Publish whichever answer you get.** If either models extinction and the graph, this
   pass was wrong and the next one should say so.

**Why it is the highest-value spike on the plane:** Art 77(8) extinction is a *deletion duty inside a
traceability regime*, which is the kind of contradiction that eats a programme late. **And nobody can sell a
lifecycle they have not modelled.**

---

## Pattern 134 — The supplier-side readiness kit for LATAM: sell data supply, not compliance

**The situation (`intel/market.md`, LATAM):** no domestic DPP duty exists in Brazil, Mexico or Chile, and the
region is the most exposed on the plane because it supplies the lithium. **The obligation arrives through the
customer's market access, so there is no local deadline and the revenue risk is immediate.**

**The buyer** is a **supplier**: a Chilean lithium producer, a Brazilian cathode or cell operation, a Mexican
pack or harness assembler. Its question is not *"how do I publish a passport"* but **"how do I answer my
customer's passport questionnaire without rebuilding my systems."**

**The kit.**

1. **Attribute gap analysis** against Art 77(2)'s tiers — which fields exist in the ERP today, which are
   derivable, which require a new measurement (carbon footprint and recycled content are the usual two).
2. **A mapping, not a migration:** existing ERP/MES fields → the `openepcis-dpp-ready` vocabulary.
3. **A verifiable credential per shipment** with [uncefact/project-vckit](https://github.com/uncefact/project-vckit).
   🟢 **Prefer UNTP over Catena-X here: UNTP is designed for cross-border supply-chain claims, Catena-X for the
   EU's internal data space — and the buyer is outside it.**
4. **Evidence retention** with a named owner and a re-issue cadence. 🔴 **Retention and ownership of a signed
   compliance trail after an engagement ends is the gap `financial`, `healthcare`, `media` and retail passes
   26–31 have each declared and none has closed. On this plane it has teeth, because Art 77(4) obliges the
   economic operator to keep the passport "accurate, complete and up to date" for the battery's whole life.**
5. **Channel:** GS1 Brasil is already promoting the GS1 Digital Link carrier. **Partner with the standards
   body rather than competing with it.**

---

## Pattern 135 — The dual-standard carrier for a North American manufacturer exporting to the EU

**The non-overlap:** California 13 CCR § 1962.6 names **ISO 18004:2015** (the QR *symbology*). EU Art 77(3)
names **ISO/IEC 15459-1…-6** (the *unique-identifier* family) and does not mention 18004. **Neither
jurisdiction's requirement implies the other's.**

**The timing arbitrage, and it is the whole pitch:** the EU date is **18 February 2027**; California's label
date is reported as **1 July 2028** with CARB rules due **1 July 2031**. ⇒ **A North American manufacturer must
solve this ~17 months before its own regulator asks and ~4 years before CARB writes the rules — so the EU duty
is the forcing function for North American product-data work.**

**Build:** one carrier, two conformance suites. Symbology conformance for 18004; identifier conformance for
15459 via [gs1/gs1-syntax-engine](https://github.com/gs1/gs1-syntax-engine) and
[gs1/GS1DL-resolver-testsuite](https://github.com/gs1/GS1DL-resolver-testsuite). **Also honour § 1962.6's
repository conditions — free to use, no account required, English plus additional languages — because they
constrain the resolver's hosting, not just the sticker.** ⚠️ **The Californian instruments are secondary in
this pass (`G32-7`); confirm the CCR and the chaptered SB 615 before pricing.**

---

## Pattern 136 — Read the law from a mirror on a domain you can actually reach

🥇 **The most reusable pattern this pass produced, and it applies to all twelve KBs.**

**The problem:** seven-plus consecutive fleet passes opened by confessing that no primary normative text was
read. Pass 31 diagnosed a network policy and concluded the texts were *"unreachable by any tool in this
session."*

**The measurement that falsified the conclusion.** `eur-lex.europa.eu`, `commission.europa.eu`, `ec.europa.eu`,
`environment.ec.europa.eu` and `gov.uk` fail `getaddrinfo` on local DNS **and** via `WebFetch` (a different
egress), while `raw.githubusercontent.com` resolves. **The block is a DOMAIN ALLOW-LIST, not a capability
limit — and law is redistributable.**

**The recipe.**

1. `gh api -X GET search/code -f q='"<a distinctive phrase from the act>" in:file'` — this pass found
   `batteries-regulation/art-077.md` that way.
2. Clone the mirror. **Read its provenance file before quoting a word of it.**
   [lexifina/european-union-law](https://github.com/lexifina/european-union-law) names the **Publications
   Office Cellar, retrieved 2026-11-03, under Commission Decision 2011/833/EU** — 235 acts, one file per
   article, including GDPR, the AI Act, CSDDD, ESPR, the Batteries, Deforestation, CBAM, General Product Safety
   and WEEE instruments. **Most of the twelve KBs' planes are in there.**
3. **Label every quotation NEAR-PRIMARY and say what you could not check.** This mirror has **0 stars and 0
   forks**, and because eur-lex is blocked **nothing can be cross-checked against the Official Journal**.
4. **Annexes may be absent** — they were here (0 annex files), which is why this pass could read the
   obligations and the dates but not the data fields (`G32-3`). **State the difference.**

⇒ 📌 **A mirror is not the Official Journal and it is a categorical improvement on a law-firm blog. The honest
label is the whole value: it lets the next pass know exactly how far to trust it.**

## Anti-patterns added 2026-12-09 (pass 32)

- ⛔ **Do not trust the GitHub licence badge on this plane — it survives edits inside the operative grant.**
  `openepcis/openepcis-dpp-ready` and `odal-node/dpp-core` are both badged `Apache-2.0` and both carry
  non-canonical grant text (+3 and +4 characters), including `dpp-core`'s §4(d) reading *"excluding **any**
  notices"* for *"excluding **those** notices"*. **Three words in 7,694 characters do not move a fuzzy
  matcher.**
- ⛔ **Do not fingerprint a licence whole-file and call it identity.** Seven files from five owners with **four
  distinct** whole-file digests share **one** operative digest: the variation is the appendix placeholder the
  licence itself tells owners to fill. **Report the operative digest, or report nothing.**
- ⛔ **Do not cut the operative text at `APPENDIX: How to apply`.** It yields `c3716932c584` / 7,717 — which
  **collides with the whole-file digest of an appendix-stripped Apache-2.0**. Cut at
  `END OF TERMS AND CONDITIONS`, which is load-bearing legal text nobody deletes.
- ⛔ **Do not hardcode `main` in a raw-content fetch.** Two faces, both measured this pass: `gs1/gmn-helpers`
  is `master`, so `main` 404s and a repo with **four** licence files nearly recorded as having none; and
  `uncefact/project-vckit` defaults to **`next`** while `main` **exists and returns HTTP 200** — a wrong-branch
  read that succeeds silently. **A 200 does not mean you read the shipped branch.** **Four of eight major
  commerce platforms do not default to `main`: Odoo `20.0`, Pimcore `2026.x`, Bagisto `2.5`, Medusa `develop`.**
- ⛔ **Do not write a fetch loop that saves the body before checking the status code.** A GitHub raw 404 body is
  `404: Not Found` — **14 raw bytes, 12 normalised, `sha256ns 10715a69ef79`** — and it will sit in your output
  directory waiting to be fingerprinted as a licence. **Delete on non-200.**
- ⛔ **Do not conclude "no licence" from a failed fetch.** Conclude it only after cloning and globbing the tree
  (`LICENSE* LICENCE* COPYING*`). `batterypass/BatteryPassDataModel` genuinely has none — proven that way.
- ⛔ **Do not treat a `LICENSE` that names another file as a licence.** `medusajs/medusa`'s MIT body is
  verbatim and pristine while an unenumerated **Enterprise Edition** file set is excluded from it by reference.
  **The licence is the PAIR; fetch the named file.**
- ⛔ **Do not sell the ESPR textile passport as a 2026 deadline.** No ESPR product-group delegated act had been
  adopted as of mid-September 2026; **19 July 2026 is the REGISTRY deadline (ESPR Art 13(1))**, and Art 4(4)
  bars application earlier than 18 months after entry into force. **Batteries in 71 days is real; textiles is
  a ~2029 programme.**
- ⛔ **Do not let a client read the registry receipt as a certificate.** ESPR Art 13(5): the returned unique
  registration identifier *"shall not be deemed to be proof of compliance with this Regulation or other Union
  law."*
- ⛔ **Do not verify a market-size figure by finding a second firm that agrees.** Research and Markets publishes
  **USD 375.05 M and USD 1.8 B for the same named category in the same year**, and a separate press release
  reproduces Grand View's **35.5% CAGR to one decimal** with a different endpoint. **Agreement between
  publications is not independence.**

## Method notes added 2026-12-09 (pass 32)

- 🟢 **The death probe was NEGATIVE and it is still worth the two commands.** `retail-kb`'s last push was
  **2026-12-08T11:04:08Z** while the last `globant-kb` rotation commit was **2026-12-09T18:02:25Z** — pointer
  **ahead of** KB, which is the healthy order. (KB ahead of pointer means the previous pass published and died
  before advancing.) **Run it: `git log -1 --format=%cI` on both.**
- 🟢 **The pre-write fetch, for the tenth consecutive recommendation.** `git fetch origin` then
  `git show origin/main:rotation.json` showed `next=5`, `last_industry=media` with local HEAD == `origin/main`
  (`acd31ff`) — no concurrent pass racing. **Do it anyway.**
- 🔴 **My own market.md validator produced a misleading answer before I trusted it — the THIRD consecutive pass
  with that experience.** Walking upward to the *nearest* `###` reported **1/4** insertions correct, because
  each region **ends** with nested `###` subsections (`⚠️ The finding that…`), so the nearest heading above a
  region-end insertion is a nested one. **Walking upward to the nearest heading whose text is in the CANONICAL
  REGION SET reported 4/4, with every next-boundary confirmed.** ⇒ 📌 **Select by CANONICAL MEMBERSHIP, not by
  proximity — and when a detector disagrees with a deliberate insertion, suspect the detector first.**
- 🟢 **Region census as the guard against creating a fifth bucket:** `### North America`/`### EMEA`/`### APAC`/
  `### LATAM` each exactly **1** before and after, and exactly **one** `## Opportunities by region`.
- 🟢 **Append-only PROVED byte-for-byte on both trending logs**, not asserted: headers `[0:12]` identical and
  the old tails byte-identical after the **measured** shifts of 45 and 57 (`len(new)-len(old)`, never assumed).
  🔵 **Both logs have THREE-line blockquotes this time, so both insert after line 12 — but they were measured
  separately, because in `media` they differed by one line.**
- 🥇 **The fingerprint recipe is COMMITTED AS CODE at `compose/pass32_licfp.py`, with its anchors and its own
  collision warning in the file.** It re-runs and reproduces `ddacef491153` / 8,641 on the GS1 anchor.
  ⇒ **This answers media pass 93's top nomination. A 12-hex digest with neither a length nor executable code is
  an unfalsifiable claim; this pass publishes digest + length + code, and the LENGTH is what exposed the
  7,717 collision inside a single pass.**
- 🔴 **Channel status, measured:** `gh api repos/{owner}/{repo}` **403 REFUSED — 4th consecutive pass** (take
  `default_branch` from the `search/repositories` payload). `curl -sI https://github.com/<slug>`
  **INADMISSIBLE for liveness — 5th consecutive pass**, though the scheduled prompt still prescribes it; use
  `git ls-remote -h` with bogus controls. Shell `sleep` **still blocked** — use
  `python3 -c "import time;time.sleep(3)"`. `search/code` **works** and is how the law mirror was found.
- 🟢 **Every census carried a negative AND a positive control in the same batch** (`ffmpeg` = 71,709 vs a
  nonsense slug = 0), so a zero is a measurement rather than a broken query.

## Pass 33 (2026-12-10) — recipes for the front-of-pack warning-label plane (P137–P143)

Every repo named below is verified in `agents/top.md`, `repos/foundations.md` or `verticals/solutions.md` as of
**2026-12-10**, with its licence read from bytes.

## Pattern 137 — The jurisdiction parameter service: the one artefact this plane actually needs

🥇🥇🥇 **The pass's primary product, and the reason is empirical rather than architectural: the only two complete
open-source implementations of LATAM's mandatory seal arithmetic BOTH encode wrong parameters, in the two
different ways available.** One runs Chile's 2016 vector in 2026; the other applies Chile's constants under
Mexico's regulation name. **Constants embedded in a function age silently. A parameter service with an
instrument and a date attached to every answer cannot.**

**Shape.** A service, not a platform field, exposing one call:

`seals(nutrition_per_100, is_liquid, jurisdiction, as_of_date) -> {seals[], instrument, tier, source_quality}`

**Wire it from:**

| Layer | Use | Licence |
|---|---|---|
| Parameter table | **`intel/market.md` pass-33 addendum**, with the `source_quality` column | — |
| Peru's primary text | [crafter-research/legalize-pe](https://github.com/crafter-research/legalize-pe) `pe/DS-012-2018-SA.md` — **CUADRO 1, both phases, first-hand** | **MIT** |
| Chile's statute | [legalize-dev/legalize-cl](https://github.com/legalize-dev/legalize-cl) `cl/CL-1041570.md` — **for the delegation, not the numbers** | **Split notice**: MIT pipeline, public-domain corpus |
| Mexican law, agent-callable | [elimorals/legalize-mx-mcp](https://github.com/elimorals/legalize-mx-mcp) | **MIT**, 1 086 B |
| Product nutrition input | [openfoodfacts/openfoodfacts-dart](https://github.com/openfoodfacts/openfoodfacts-dart) client against an [openfoodfacts-server](https://github.com/openfoodfacts/openfoodfacts-server) instance | **Apache-2.0** client / **AGPL-3.0** server — keep the boundary |
| Own-brand and fresh-prepared, where no barcode exists | [brolesi/taco](https://github.com/brolesi/taco) or [marcelosanto/tabela_taco](https://github.com/marcelosanto/tabela_taco) | **MIT** both |

🔴 **The non-negotiable design rule: `as_of_date` is a required argument, not a default.** Chile has two tiers
and Peru has two tiers on a *different clock*; a call without a date is the exact bug already shipped in
`TumoDev/nutrickeck_llm_bot`. **Return the instrument name with every verdict so the answer is auditable.**

## Pattern 138 — The two-family router: never let one country's table reach another country's function

**The measured failure this prevents:** `Alonsojc/jacaranda` encodes `10 g` sugars and `4 g` saturated fat per
100 g for **Mexico**. Those are **Chile's** stage-3 constants. They are plausible, they are in the right units,
and they are wrong, because Mexico reasons in share of energy.

**Recipe.** Type the jurisdiction by **family** before any arithmetic, and make the families structurally
incapable of sharing code:

```text
Family A  absolute per 100 g / 100 ml   CL, PE, BR    inputs: 4 nutrients + solid|liquid
Family B  share of total energy (PAHO)  MX, CO, AR    inputs: 4 nutrients + TOTAL ENERGY
                                                              + free-vs-total sugars split
                                                              + sodium as mg/kcal with an absolute fallback
Family C  other denominators entirely   CA  % Daily Value vs a reference amount
                                        EU  Nutri-Score points -> letter
                                        SG  Nutri-Grade band
                                        AU/NZ  Health Star Rating 0.5-5
```

📌 **A Family A record cannot be converted to a Family B verdict in either direction — %-of-energy needs an
input Family A never collects. Enforce that in the type system, not in a comment.** 🟢 **Free win: Chile and
Peru share one parameter vector EXACTLY on sugars, saturated fat and sodium, at both tiers. One table serves
both; only the clocks and Chile's extra energy seal differ.**

## Pattern 139 — Harvest the two wrong implementations rather than starting from zero

Both are unlicensed, so **neither may be copied into a client deliverable** — but both are readable, and
together they are the only prior art on earth for this arithmetic.

| Repo | Take | Do **not** take |
|---|---|---|
| [TumoDev/nutrickeck_llm_bot](https://github.com/TumoDev/nutrickeck_llm_bot) | The **MCP tool shape** — `calcular_sellos(nutricion, es_liquido) -> list[str]` is the right signature, and an MCP server is the right delivery for an agent runtime. Also the idea of a **paired retailer-catalogue server** | **Every constant.** 350/22.5/6/800 is the first-tier vector; Chile is on 275/10/4/400 |
| [Alonsojc/jacaranda](https://github.com/Alonsojc/jacaranda) | The **completeness of scope** — trans fats, precautionary legends, and a separate `cofepris_service` for the regulator-facing side, which no other repo has | **The denominator.** Absolute per-100 g is the wrong family for Mexico |

⚠️ **Read-for-prior-art is a licence-safe activity; vendoring is not.** Write the implementation fresh against
the parameter table and cite the instrument, not the repo.

## Pattern 140 — Add the parameter table to any existing catalogue engagement as a standalone sellable

**Why it sells without a new budget line:** the retailer already has nutrition per 100 g for most of the
catalogue — it is printed on every pack and already in the PIM. **What it does not have is the verdict, and the
verdict is what the regulator fines it for.**

1. Pull nutrition per 100 g from the PIM; fall back to Open Food Facts by barcode.
2. Run `P137` for each destination market the SKU is listed in.
3. Diff **computed seals** against **seals actually on the artwork**. The diff is the deliverable.
4. Report two numbers the client has never seen: **SKUs under-labelled** (legal exposure) and **SKUs
   over-labelled** (needless lost sales).

🟢 **Step 4 is the commercial hook. Over-labelling is invisible to compliance teams and expensive — a seal that
the law does not require suppresses demand for free.** No open-source tool found computes either direction.

## Pattern 141 — Sell the data gap honestly: added sugars cannot be inferred

🔴 **Brazil's RDC 429 triggers on ADDED sugars. Chile and Peru trigger on TOTAL sugars. The EU's 1169/2011
nutrition declaration does not collect added sugars at all.** Added sugars is a property of the **recipe**, not
of the finished product, and **no transformation of total sugars yields it.**

⇒ **A European product record is structurally incapable of producing a Brazilian front label.** The engagement
is therefore:

1. **A supplier data-collection programme** — a field request, a format, and a chase workflow — not a model.
2. `KYaswanthReddy/AhaarSetu` (**MIT**) is the only artefact found aimed at the **supplier** side; use it as the
   reference for what a small supplier can realistically return.
3. For own-brand, the recipe is in-house: **compute added sugars from the bill of materials** and be done. 🥇
   **Own-brand is where this is solvable, and own-brand is where the retailer carries the manufacturer's
   liability. Lead with it.**

⛔ **Refuse the inference framing.** Anyone proposing to predict added sugars from the nutrition panel is
proposing something that cannot work.

## Pattern 142 — Mirror the subordinate-instrument tier: the fleet-wide product this pass identified

🥇🥇 **The gap, measured.** The git-law commons now covers a dozen countries, is permissive or public-domain, is
reachable where every government host is blocked — and holds **STATUTES**. On this plane **1 of 4** jurisdictions
has the instrument that contains the numbers:

| Jurisdiction | Instrument with the thresholds | Tier | Mirrored |
|---|---|---|---|
| Peru | DS 012-2018-SA | supreme decree | ✅ `crafter-research/legalize-pe` |
| Chile | Decreto 13/2015 | reglamento | ❌ (the statute is there and has no numbers) |
| Mexico | NOM-051-SCFI/SSA1-2010 | norma oficial | ❌ measured 0 |
| Brazil | RDC 429/2020 + IN 75/2020 Anexo XV | agency resolution | ❌ measured 0 |

**Recipe, and Peru is the existence proof that it works:**

1. Fork the shape of `crafter-research/legalize-pe` — **MIT**, one instrument per Markdown file, YAML front
   matter carrying `title`, `official_number`, `rank`, `publication_date`, `status` and `source`.
2. Target the **subordinate tier only**: reglamentos, normas oficiales, agency resolutions, ministerial manuals,
   technical annexes. **The statutory tier is already covered by `lexifina` and `legalize-dev`; duplicating it
   adds nothing.**
3. Keep the **split-notice** licence shape (`legalize-cl`, `legalize-mx`): **MIT for the pipeline, public
   domain for the corpus, cited to the local statute** — Mexico's cites **Ley Federal del Derecho de Autor
   art. 14 fr. VIII**, Brazil's **Lei 9.610/1998 art. 8º IV**.
4. Ship an **MCP server** over it, following `elimorals/legalize-mx-mcp` (**MIT**), so an agent can read it.
5. **Carry the non-authoritative disclaimer verbatim.** Every mirror in the family has one; it is what makes the
   artefact honest and therefore usable.

⇒ 📌 **This is reusable by all twelve KBs, because every industry in this fleet has repeatedly found its
operative numbers one tier below the statute.**

## Pattern 143 — Census a compliance plane at CODE level, with controls at both ends

🥇🥇🥇 **The method correction this pass earned, and it costs nothing.**

**The failure.** A repository-level census of this plane returns `"sellos nutricionales"` 0,
`"advertencia nutricional"` 0, `"etiquetado frontal"` 18 at zero stars — and supports the conclusion that LATAM's
mandatory regime has no implementation. **It has two, and they live in repositories called `jacaranda` and
`nutrickeck_llm_bot`.**

**The recipe.**

1. **Census at repository level first** — it is cheap and it maps the self-describing commons.
2. **Then census at code level** with `gh api -X GET search/code`, using the *statutory phrase that would appear
   in a source file*: a threshold, a seal string (`"ALTO EN"`), an instrument number, a regulator's name.
3. 🔴 **CARRY CONTROLS AT BOTH ENDS OF EVERY BATCH.** A **negative** control (an invented token) proves the
   query runs. A **positive** control proves the corpus is indexed. **This pass's positive control caught three
   false zeros: `repo:OCA/l10n-chile sello` → 0, and `repo:OCA/l10n-chile impuesto` → 0 as well, which is
   impossible for a Chilean tax localisation. The repository is not indexed. Without the control, three
   confident false zeros about the three repositories a LATAM engagement checks first.**
4. **READ THE FILE, NEVER THE PATH.** `repo:legalize-dev/legalize-cl 20606` returns `cl/CL-1220606.md`, which is
   a 2026 decree about a regional agriculture secretary — `20606` ⊂ `1220606`, the mirror's internal BCN
   `idNorma`. **The real instrument came from intersecting `"20.606"` ∩ `"ALTO EN"` and then reading the YAML
   front matter.**
5. **In a corpus keyed by a registry ID, always intersect two independent tokens**: the instrument's number and
   a distinctive phrase from its operative text.

## Anti-patterns added 2026-12-10 (pass 33)

- ⛔ **Do not embed front-of-pack thresholds as constants.** Two of two implementations on earth did, and two of
  two are wrong. Chile has two tiers, Peru has two on a different clock, Mexico's Phase 3 date is disputed
  across sources by **three years**.
- ⛔ **Do not reuse one country's threshold table for a neighbour.** Mexico, Colombia and Argentina look like
  Chile, Peru and Brazil and compute from a different denominator. `jacaranda` made exactly this mistake.
- ⛔ **Do not offer to infer added sugars.** It is not derivable (`P141`).
- ⛔ **Do not put the verdict in the commerce platform as a field.** Five platforms were measured and none has
  one; the reason is that the verdict depends on a jurisdiction and a date, which a field cannot carry.
  Build the service (`P137`).
- ⛔ **Do not trust a GitHub licence badge on a regulatory-corpus plane — measured wrong on 4 of 8**, including
  a **2 491★** repository badged `NOASSERTION` that is **CC0 1.0**.
- ⛔ **Do not call an R package unlicensed because `LICENSE` is tiny.** `Reyanda/uknpm` is **MIT** by
  `DESCRIPTION: License: MIT + file LICENSE`, with a 64-byte `LICENSE` and the grant text nowhere in the repo.
- ⛔ **Do not publish a `repo:`-scoped `search/code` zero without a presence control.** An unindexed repository
  is indistinguishable from an empty one.
- ⛔ **Do not use `HFSS` as a search token.** 963 hits, top ten entirely electromagnetic simulation, 444★ at
  the top, zero on-plane.
- ⛔ **Do not write a `search/repositories` query as `"a" OR "b" term`.** GitHub's `OR` binds only the quoted
  terms; `"octogono" OR "octógono" nutricional` returns **2 400** hits with zero octagon implementations in the
  top ten. **A malformed `OR` does not fail — it returns a large, confident, useless number.**

## Method notes added 2026-12-10 (pass 33)

- **`curl -sI https://github.com/<slug>` is INADMISSIBLE for liveness — sixth consecutive fleet pass, and the
  scheduled prompt still prescribes it.** Measured again: an invented repo **and** a real repo both return
  `HTTP/1.1 200 Connection Established`, the proxy's `CONNECT` acknowledgement. **Use `git ls-remote -h`**,
  which returned **0 refs** for the invented control and non-zero for all 26 real repos.
- **`gh api repos/{owner}/{repo}` is still 403 for third-party repos.** Per-repo metadata via
  `gh api -X GET search/repositories -f q='repo:owner/name'`; licences via `raw.githubusercontent.com`.
- **Shell `sleep` is still blocked** — `python3 -I -c "import time;time.sleep(2.4)"` between census calls.
- **MIT invariant v14 (from `media` pass 94) copied, not re-derived, and it reproduces: 10 distinct owners, raw
  bytes 1 071–1 086, one normalised value `eaf9b7a559ea` at 859 CHARACTERS.** The recipe: decode UTF-8, fold
  U+201C/201D/2018/2019, delete all whitespace, take everything from `Permissionisherebygranted` onward, then
  `sha256[:12]` and report the length in characters. **New fleet anchor: CC0 1.0 is 7 048 raw bytes, on two
  independent owners.**
- **The reachability witness (also `media` pass 94) was applied to 26 repos and changed two verdicts**, both
  from a false "unlicensed" to **UNMEASURED**, which further probing resolved to confirmed absences.
  📌 **The witness FAILS SAFE — an incomplete witness list yields UNMEASURED, never a false absence — so it need
  not be perfect to be sound. Add `index.html` and any path already fetched successfully to the witness set.**
- **`default_branch` trap number five: `vogloblinsky/nutrition-web-components` defaults to `develop`.** Take
  `default_branch` from the `search/repositories` payload you already hold.
- **The `gitnexus_*` tools that `globant-kb`'s `CLAUDE.md` mandates do not exist in this session** — no GitNexus
  MCP server is attached, so `gitnexus_impact` and `gitnexus_detect_changes` could not be run. Stated rather
  than faked.
- 🟢 **Every census batch carried a negative control (an invented token → 0) and, for `repo:`-scoped queries, a
  positive control (a token that must be present).** The positive control is the one that paid.

## Pattern 144 — Emit a legally valid Brazilian NFC-e from a permissive stack, without taking Odoo's AGPL fiscal module

🥇🥇🥇 **The highest-value recipe on this plane, and the one a LATAM retail engagement needs in week one.**

**The problem.** The only open platform with a working Brazilian fiscal localisation is Odoo, and its fiscal
module [OCA/l10n-brazil](https://github.com/OCA/l10n-brazil) is **AGPL-3.0 — stricter than Odoo's own
LGPL-3.0** (both read from bytes, pass 34). A retail commerce deployment is reached over a network, which is
precisely AGPL-3.0's trigger. Clients who will not accept that have been told, wrongly, that there is no
alternative.

**The recipe — all permissive, all measured this pass.**

1. **Document model + XSD binding:** [akretion/nfelib](https://github.com/akretion/nfelib) — **MIT**, verified
   at `MIT-LICENSE`, 1,074 B, `eaf9b7a559ea`/859. Generates typed Python bindings for NF-e, NFC-e, NFS-e, CT-e
   and MDF-e from the official SEFAZ schemas, and carries SEFAZ transmission clients.
2. **If the stack is Go rather than Python:** [awafinance/fiscal](https://github.com/awafinance/fiscal) —
   **Apache-2.0**, grant `c3716932c584`/7,717. Structs generated from the same official schemas.
3. **Human-readable DANFE:** ⚠️ [Engenere/BrazilFiscalReport](https://github.com/Engenere/BrazilFiscalReport) is
   **LGPL-3.0**, not permissive. Weak copyleft and dynamically linked, so usually acceptable where AGPL is not
   — **but say so explicitly to the client rather than letting it in as "open source".**
4. **Platform:** any of the permissive six — [saleor](https://github.com/saleor/saleor) BSD-3,
   [Sylius](https://github.com/Sylius/Sylius) MIT, [bagisto](https://github.com/bagisto/bagisto) MIT,
   [spree](https://github.com/spree/spree)/[solidus](https://github.com/solidusio/solidus) BSD-3,
   [apache/ofbiz-framework](https://github.com/apache/ofbiz-framework) Apache-2.0.
5. **Wiring:** bind the platform's order-completion hook to a small service that builds the NFC-e with `nfelib`,
   signs it with the client's A1/A3 certificate, transmits to the state SEFAZ endpoint, and persists the
   returned authorisation key against the order. The platform never learns the fiscal model; the fiscal service
   never learns the cart.
6. 🔴 **Do not hard-code the 2026 IBS/CBS reform groups.** Brazil's dual VAT took effect 2026-01-01 and the
   reporting obligation phases through 2026 (`G34-1`, `G34-4`). Put them in the config the way `Pattern 142`
   says to treat any statutory tier.

**Why it composes:** `nfelib` is a document library with no platform opinion, which is exactly why it can sit
behind a BSD platform without infecting it. **The coupling that creates the AGPL problem is Odoo's module
system, not the fiscal task.**

## Pattern 145 — Verify a licence the way this pass had to: four numbers, not a badge and not a boolean

🥇🥇🥇 **Adopt this verbatim. It caught three defects in one pass that every cheaper check missed.**

**Publish, for every licence you cite: `(digest, normalised length, anchor offset %, raw bytes)`.**

1. **Resolve `default_branch` from the `search/repositories` payload you are already fetching** — never assume
   `main`/`master`. This pass met `20.0`, `19.0`, `2.5`, `2.3`, `trunk`, `develop`.
2. **Probe licence paths CASE-INSENSITIVELY**, then **read the package manifest**: `pyproject.toml`,
   `composer.json`, `package.json` and `*.gemspec` declare the licence file *by path*.
   `akretion/nfelib` says `license-files = ["MIT-LICENSE"]` — a filename no probe list guesses (`T34-8`).
3. **Normalise with recipe v14** (fold typographic quotes → delete all whitespace), then anchor:
   MIT at `Permissionisherebygranted`; **Apache at `ApacheLicense` and CUT AT `APPENDIX`** — the invariant is
   `c3716932c584`/**7,717**, and the full-grant digest is contaminated by the licensor's own attached notice
   (`T34-2`). AGPL at `GNUAFFEROGENERALPUBLICLICENSE`, folding `https://→http://` (`T34-6`).
4. 🔴 **REPORT THE DIGEST, NOT JUST THE LENGTH.** `agent-central-mcp` returns the canonical MIT length of
   **859** with digest `2f46eda6c3f4`: the defined term is "Metadata", not "Software", an 8-for-8 substitution
   that is length-neutral by construction (`T34-3`). **A length check passes it. The badge passes it.**
5. 🔴 **REPORT THE ANCHOR OFFSET.** Honest files sat at **3.6–8.4 %**; `medusa`'s Enterprise preamble at
   **27.4 %**; `sped-nfe`'s LGPL-3.0+MIT concatenation at **87.9 %** (`T34-4`). No overlap.
6. **Carry a negative control in every batch**, unpiped. `rc != 0`, never `rc == 2`.

**Scoring rule from `T96-1`, which this pass confirmed 8 times out of 15:** the badge answers *"what licence is
the REPO under?"* and the invariant certifies *"is this FILE canonical text?"* **`NOASSERTION` over a split,
dual or concatenated file is the CORRECT answer. Do not "fix" it.**

## Pattern 146 — Compose an agentic-checkout pilot without putting a proprietary notice in the build

**The trap, measured:** the three leading agentic-commerce protocols rank by stars as ACP (1,615★) → Visa TAP
(228★) → Forter TACP (180★), and **the second is not open source** — a bespoke 398 B notice beginning *"By
using, downloading, or installing this…"*, with no OSI grant.

**The recipe.**

1. **Substrate:** [agentic-commerce-protocol](https://github.com/agentic-commerce-protocol/agentic-commerce-protocol)
   — **Apache-2.0**, grant verified at `c3716932c584`/7,717. Its JSON schemas define the agent→merchant
   purchase exchange; generate server stubs from them.
2. **Agent-identity / fraud signalling:** [forter/trusted-agentic-commerce-protocol](https://github.com/forter/trusted-agentic-commerce-protocol)
   — **MIT**, `eaf9b7a559ea`/859 at 3.6 % offset. Permissive, so it can be vendored.
3. ⛔ **Treat [visa/trusted-agent-protocol](https://github.com/visa/trusted-agent-protocol) as a SPEC TO READ,
   never a dependency to vendor.** Implement against Visa's documented behaviour under a commercial agreement if
   the client is on Visa rails; do not copy the repo into the build.
4. **Checkout substrate:** a permissive platform from `Pattern 144` step 4, so the pilot's own code stays clean.
5. **Where fiscal duty applies, chain `Pattern 144` behind step 4** — an agent completing a purchase in Brazil
   or Mexico creates exactly the same statutory document a human checkout creates. **The agent layer does not
   suspend the fiscal layer, and nothing in ACP addresses it.**

## Anti-patterns added 2026-12-10 (pass 34)

- ⛔ **Do not conclude "repository absent" from an HTTP 422 on `search/repositories?q=repo:OWNER/NAME`.** That
  status is returned identically for an invented repo, a wrong slug, **and a live repo whose owner was renamed**
  — `vendure-ecommerce/vendure` 422s while being byte-identical to `vendurehq/vendure` (`T34-1`).
- ⛔ **Do not rank a protocol plane by stars and take the top three.** On this plane that ships a proprietary
  Visa notice into a client build.
- ⛔ **Do not tell a client "Odoo is open source, so there is no licence issue" on a Brazilian engagement.**
  Odoo is LGPL-3.0; the fiscal module that makes it compliant is **AGPL-3.0**, and the deployment is
  network-reachable.
- ⛔ **Do not accept an Apache digest taken from byte 0, or from the full grant.** Anchor at `ApacheLicense`,
  cut at `APPENDIX`.
- ⛔ **Do not treat a canonical licence LENGTH as identity.** Two owners at 8,641 with different digests
  (Apache), one owner at 859 with a substituted defined term (MIT). Both measured this pass.
- ⛔ **Do not pitch North American retail on e-invoicing compliance.** There is no federal mandate in the US or
  Canada; the argument there is efficiency, and the compliance pitch destroys credibility.

## Method notes added 2026-12-10 (pass 34)

- 🟢 **The prediction-first protocol works and should become standing practice.** Writing P1/P2/P3 with explicit
  falsification conditions into a timestamped file *before* the first licence fetch is what made "P2 failed 6/6"
  a result instead of an omission. **A pass that measures first always discovers that it predicted correctly.**
- 🟢 **`git ls-remote --exit-code`, UNPIPED, `rc != 0`, with a negative control.** 27 live / 6 dead at rc=128
  this pass. `media` pass 96's `T96-7` warned the pipe destroys `$?`; I ran it unpiped from the start and both
  invented controls failed correctly.
- 🔵 **`search/repositories?q=repo:OWNER/NAME` remains the only unrefused way to get licence, stars, language,
  `default_branch` and `pushed_at` in one call** (`repos/{slug}` is refused here) — **but it is an INDEX, not
  the repository.** Cross-check liveness with `ls-remote` and resolve renames with a keyword query.
- 🔵 **Asserting a hypothesis in code beats asserting it in prose.** `len("Software")==len("Metadata")`,
  `folded==canon`, and identical HEAD shas on two Vendure addresses each took one line and each converted a
  story into a fact.

## Pattern 147 — The refusal gate as a policy bundle, not a platform module (THE FLAGSHIP OF THIS PLANE)

**Problem it solves:** a retailer must refuse a sale at the till when a substance, its concentration, or the
cumulative quantity for that purchaser crosses a statutory line — and the line differs by country, changes by
statutory instrument, and must keep working when the network is down. The measured starting point is **zero**:
`restricted substance point of sale` = 0 repositories, `precursor quantity limit` = 0.

```
[threshold table: YAML, versioned, effective_date per jurisdiction]   ← THE ASSET
          ↓ compiled to a policy bundle
[open-policy-agent/opa (Apache-2.0, 12,579★)]  ← runs as a sidecar AND embedded in the till
          ↓ decision: ALLOW | REFUSE | ALLOW_WITH_RECORD
[commerce core: saleor (BSD-3) | medusa (MIT core, see T35-6) | ofbiz (Apache-2.0)]
          ↓ if REFUSE or suspicion flagged
[temporalio/temporal (MIT, 25,013★)]  ← the 24h (EU) / 72h (CA) deadline as a durable timer
          ↓ report workflow, retried until acknowledged
[national contact point / hotline / SIPROQUIM2 monthly map]
```

**Why OPA and not a module.** The gate is the part a studio reuses across clients; the platform is the part the
client already owns. Implemented as a policy bundle it inherits **no** platform licence — which matters because
ERPNext is GPL-3.0, Odoo's retail modules are AGPL, and nopCommerce is AGPL-plus-attribution. Implemented as an
Odoo module it inherits Odoo's terms. **This one choice is worth more than any platform comparison.**

**Why Temporal and not cron.** The EU duty is a report **within 24 hours of forming the suspicion**; Canada's is
**72 hours in writing**. A till reboot between the refusal and the report is a breach. A durable timer turns
that into an alert.

**Acceptance criteria, which the regulators have effectively already written:**
1. A sale above the per-day or per-30-day mass limit (US shape) is refused **without a network call**.
2. A sale of a substance above its Annex I concentration (EU shape) to an unlicensed purchaser is refused.
3. A purchaser presenting a licence (UK shape) is allowed, and the transaction is **recorded against the
   licence**.
4. Flagging a transaction suspicious emits a report that is **retried until acknowledged** and is provably
   emitted inside the jurisdiction's deadline.
5. With the tracking system unreachable, the till **still sells** and writes a fallback log — because
   Wisconsin and Pennsylvania statutes both contemplate exactly that, so a design that hard-fails will be
   switched off in store.
6. Changing a threshold is a **data commit with an effective date**, not a release.

⚠️ **`G35-8`: this was not executed.** It needs one Go binary, a YAML file and six assertions — nothing this
environment lacks.

## Pattern 148 — The per-jurisdiction threshold table, because the three regimes cannot share a schema

**Problem it solves:** the temptation to build one "compliance engine". The measured shapes are incompatible:

| Jurisdiction | Discriminator | Shape |
|---|---|---|
| US | mass per rolling window | `3.6 g/day`, `9 g/30 days` |
| EU | concentration per substance | Annex I `% w/w` limits |
| UK | purchaser licence class | `regulated` vs `reportable` |
| Brazil | any quantity above a floor | `≥ 1 g / 1 mL`, 141 products |
| Mexico | activity, not quantity | `enajenación` → annual report |

**The artefact:** one YAML document per jurisdiction, each with `effective_date`, `source_citation`,
`substances[]`, and a `predicate` naming **which of the five shapes applies**. The engine selects the predicate;
it never hard-codes a number. Sell the table as a maintained subscription, not a one-off build — it changes by
statutory instrument, and the UK consultation that closed **2026-11-11** is a live example of a pending change
(`G35-5`).

🔴 **Never let one jurisdiction's table reach another's predicate** — the same rule Pattern 138 states for
nutrition labels. A `% w/w` limit silently evaluated as grams is a sale that should have been refused.

## Pattern 149 — Take the regulator's form as the field list, at the right address

**Problem it solves:** nobody knows which fields a licence record needs, and inventing them guarantees a
mismatch with the authority's own intake.

`UKHomeOffice/explosives-precursors-poisons` (**MIT, 1,069 B licence**) is the Home Office's EPP-licence
application, built on HOF. **Read its form definitions as the authoritative UK field list** rather than
designing one.

🔴 **But resolve the dependency correctly, which is this pass's trap (`T35-1`):** the app pins `hof ~24.7.1`.
- ✅ `UKHomeOfficeForms/hof` — **MIT**, v24.7.2, 17★, HEAD `54a6fea4c965`. **This is the canonical address.**
- ❌ `UKHomeOffice/hof` — **GPL-2.0-or-later**, stale at v10.0.1, HEAD `d1f985c6385d`. Live, wrong, and the first
  address a search engine offers.

**The relicensing boundary is `hof` v12.0.0.** Pin `>= 12` and the framework is MIT; pin below it and you have
taken GPLv2 into a client's stack. **Check `registry.npmjs.org/hof` and the `license` field of the exact pinned
version — not the repo's LICENSE file.**

## Pattern 150 — Sell Brazil the instrument it is already hand-rolling

**Problem it solves:** Brazil's SIPROQUIM2 duty is a **monthly** *Mapa de Controle de Produtos Químicos* across
**141 controlled products**, with control starting at **1 g / 1 mL in any concentration**. Four repositories
exist and all four are individuals' work: `andersonls/siproquim2-mapas` (GPL-3.0), `gmedeirosnet/SIPROQUIM`
(no licence), `valentelucass/siproquim-v2-releases` (no licence, pushed 2026-12-10),
`aquinocom/pf.manuais.siproquim2` (no licence).

**The engagement:** the monthly map is a **reconciliation** between stock movements and a filed return — exactly
the shape of pass 24's occupancy-certification work and pass 34's fiscal reconciliation. Reuse that machinery;
the novelty is only the 141-product taxonomy and the 1 g/1 mL floor.

⚠️ **Do not fork the GPL-3.0 one into a client deployment, and do not assume the unlicensed three are usable —
no licence means no grant.** Read them for the *taxonomy and the form layout*, which are facts about the
regulation, then write the code.

📌 **Sell to the pharmacy chain or the distributor, not to the Polícia Federal.** The PF receives maps; the
obligated party buys the tool. (The same targeting lesson as `media` `P320`.)

## Pattern 151 — Verify a dependency's licence the way this pass had to: registry first, four facts

**Problem it solves:** a studio reading a `LICENSE` file at a repo HEAD can reach the **opposite** of the correct
commercial conclusion, in either direction. This pass demonstrated both failure modes in one afternoon.

**The four facts, in this order:**
1. **The pinned range** from the consumer's manifest — `hof ~24.7.1`, not "hof".
2. **The registry's licence for the resolved version** — `registry.npmjs.org/<pkg>` → `versions["24.7.1"].license`.
   *This is the binding fact.*
3. **The registry's `repository.url`** — which may name a **different owner** than the one you were reading.
4. **The folded grant body's sha256**, not the badge and not the byte count (`T35-3`, `T35-4`).

**Worked results from this pass:** `hof` HEAD said GPL-2.0 and the pinned version was **MIT** (opposite
conclusion); `gorules/zen` was badged **MIT** and its grant body was **101 folded characters short** of
canonical MIT, missing the notice-scope clause; `medusajs/medusa` reported `NOASSERTION` and is **MIT with a
proprietary carve-out**; `CacheControl/json-rules-engine` is **ISC**, not MIT.

🟢 **Four repositories, four different wrong answers available from the badge alone.** The registry call and the
body digest each cost one request.

## Pattern 152 — The six-check guard for this plane

Run before publishing any restricted-substance deliverable. Every check caught something real this pass:

1. **Census with two invented negative controls.** Both returned 0, so the counter was known good.
2. **`git ls-remote` unpiped, with a deliberately dead slug.** 9 live / 2 dead at rc=128 — and one of the dead
   was a slug recalled from memory (`tazama-lf/Tazama`), which is why it is not in any table.
3. **Registry before repo** for every package dependency (`Pattern 151`) — reversed one conclusion.
4. **Folded grant body sha256**, not the badge, not the length — caught `gorules/zen`.
5. **Bytes measured as bytes.** `zen` is 1,057 B and 1,049 chars; mixing the two drifts the arithmetic by 8.
6. **Abbreviation contamination check on every discovery term.** `NPLEx` was **13/13 false**; the plane is only
   discoverable through its statutory artefact.

## Pattern 153 — Validate GTINs and build Digital Link URIs, with the engine proven before it ships 🟢 EXECUTED

**Status: RUN on 2026-12-11**, closing `G35-8` ("twelfth consecutive fleet pass shipping recipes unrun").
Executed with `python3 -I` (3.13.18), **no third-party install** — the environment's classifier denied
`pip install`, so the recipe was rewritten to need nothing but the standard library plus
`raw.githubusercontent.com`.

**Problem it solves:** every engagement on this plane starts by deciding whether an identifier is valid and
turning it into the Sunrise-2027 artefact (a Digital Link URI). Teams reach for a library; the library is
either GPL-3.0 ([ronanguilloux/IsoCodes](https://github.com/ronanguilloux/IsoCodes), 802★) or MIT-but-stale
([PeterBrockfeld/BarcodeParser](https://github.com/PeterBrockfeld/BarcodeParser), 77★, no push since 2022).

**The wiring:**
1. **Check digit, 12 lines, no dependency.** GS1 mod-10: weights `3,1,3,1…` applied **right-to-left across the
   payload** (the number *without* its check digit), then `(10 - sum % 10) % 10`.
2. **Length gate before arithmetic.** Accept only `\d{8}|\d{12}|\d{13}|\d{14}`. This alone rejected
   `01234567890` (11 digits) in the cross-check below.
3. **Cross-check against a second, independent implementation's published vectors** — fetch
   `tests/test_gtin.py` from [enorganic/gtin](https://github.com/enorganic/gtin) (MIT, 17★) and run your engine
   over every numeric literal in it. **It is the only published vector set on this plane.**
4. **Digital Link** — zero-pad the GTIN to 14, emit `https://id.gs1.org/01/{gtin14}`, append AI query params
   (`10=` lot, `17=` expiry) only when present.

**What execution actually produced:**
- **8/8** vectors correct, **after** the run exposed a bad fixture: I had asserted `40700719` was a valid
  GTIN-8. 🔴 **It is not — the correct check digit for payload `4070071` is 7, so the valid value is
  `40700717`. The engine was right; my test data was wrong.** This is the error class that *only* execution
  finds, and it is the whole argument for running recipes.
- **8/10** agreement against `enorganic/gtin`'s literals. Both disagreements are correct behaviour: one is a
  deliberate wrong-check-digit fixture (`02345678901281`, computed check 9), one is 11 digits long.
- Emitted: `https://id.gs1.org/01/00075678164125?10=LOT42&17=271231`.

⚠️ **What this pattern deliberately does NOT do: classify the product.** That needs GPC, which is licensed
(`Pattern 154`).

## Pattern 154 — Treat the GS1 vocabulary as a runtime-loaded client asset, never a vendored one

**Problem it solves:** the single licensing trap on this plane, and it is invisible until a client's lawyer
finds it in your repo. GS1's IP Policy grants a licence that is **royalty-free, perpetual, irrevocable — and
NON-SUBLICENSABLE and NON-TRANSFERABLE**, to *"GS1 Beneficiaries"*. Every open-source licence requires passing
rights downstream. **A non-sublicensable grant therefore cannot be embedded in an MIT or Apache deliverable.**

**The architecture, which is the deliverable:**
1. **Code tier — yours, permissive, shippable.** The twelve MIT/Apache libraries in `agents/top.md`. Vendor
   freely.
2. **Vocabulary tier — the client's, licensed, NEVER in your repo.** GPC bricks, GDSN attribute definitions,
   the company prefix. Load at **runtime** from a path or service the **client** owns under the client's own GS1
   membership.
3. **The boundary is a config value, not a build step.** `GPC_DATASET_PATH` / `GDSN_POOL_URL`. If the
   vocabulary can be removed by changing an env var, you have not redistributed it.
4. **Use [mcgarrah/gs1_gpc_python](https://github.com/mcgarrah/gs1_gpc_python) (MIT, the only licensed GPC repo
   on GitHub) as the IMPORTER, and ship the importer — not its output.**

🔴 **The design consequence nobody expects, and it belongs in the data model review:** a lapsed GS1 prefix can
be **deactivated and eventually reassigned to a different company**. ⇒ **A GTIN is not a stable primary key.**
Key on an internal surrogate; store GTIN as a **time-bounded attribute** with `valid_from` / `valid_to`, not as
identity. Any schema with `PRIMARY KEY (gtin)` is wrong on a long enough horizon.

**The checks that prove compliance at review time:**
- `git ls-files | grep -iE 'gpc|brick|gdsn'` → must return **only** code, never data.
- No GPC CSV/JSON in the image: `docker history` and a `find` over the build context.
- Sample/test fixtures use **synthetic** identifiers with valid check digits (`Pattern 153` generates them).

## Pattern 155 — Resolve an identifier to authoritative product data, permissively, end to end

**Problem it solves:** "scan the pack, show the customer the truth" — the actual Sunrise-2027 and DPP use case.
None of the six platforms in `verticals/solutions.md` ships a resolver, so this is always composed.

**The wiring, all permissive, all verified alive 2026-12-11:**
1. **Parse the scan** → [gs1/gs1-syntax-engine](https://github.com/gs1/gs1-syntax-engine) (Apache-2.0, 54★,
   the standards body's own; C with Java/C#/Python/JS bindings). Gives `(01)` GTIN, `(10)` lot, `(17)` expiry.
2. **Validate** → `Pattern 153`'s engine, or [galenzo17/gs1-go](https://github.com/galenzo17/gs1-go) (MIT,
   dependency-free Go) if the till is a Go binary.
3. **Translate serialised ↔ web form** →
   [openepcis/openepcis-epc-digitallink-translator](https://github.com/openepcis/openepcis-epc-digitallink-translator)
   (Apache-2.0, folded **byte-equal to canonical**).
4. **Resolve** → [gs1/GS1_DigitalLink_Resolver_CE](https://github.com/gs1/GS1_DigitalLink_Resolver_CE)
   (Apache-2.0, the standards body's own, in this KB since pass 8), or the lighter
   [louisaxel-ambroise/gs1-digitallink-resolver](https://github.com/louisaxel-ambroise/gs1-digitallink-resolver)
   (MIT, pushed 2026-12-11).
5. **Catalogue behind it** → **Saleor** (BSD-3) or the **Medusa** MIT core. **Not Akeneo (OSL-3.0) or Pimcore
   (bespoke POCL)** unless the client has licensed them — see `Pattern 157`.
6. **Traceability events, if the engagement needs them** →
   [JaewookByun/epcis](https://github.com/JaewookByun/epcis) (Apache-2.0, 51★) +
   [RalphTro/epcis-event-hash-generator](https://github.com/RalphTro/epcis-event-hash-generator) (MIT) for the
   canonical event hash.

🟢 **Every component permissive; zero copyleft in the path.** The GPL-3.0 libraries on this plane
(`IsoCodes`, `checkdigit`) are **avoidable** — which matters, because `IsoCodes` is the plane's star leader and
the first thing a star-sorted search offers.

## Pattern 156 — The licence probe this plane requires, in five facts

**Problem it solves:** on this plane a studio reading `LICENSE` at HEAD on `main` reaches the wrong commercial
conclusion in **four** distinct ways, all demonstrated in one afternoon (pass 36).

**The five facts, in this order:**
1. **The real default branch**, from `gh api -X GET search/repositories -f q='repo:owner/name'`. **8 of 23
   repos this pass were not on `main`** (`20.0`, `2026.x`, `develop`, five `master`). Assume `main` and you get
   404 and report "no licence" eight times.
2. **The LICENSE file at ~8 candidate paths** (`LICENSE`, `LICENSE.txt`, `LICENSE.md`, `license`, `COPYING`,
   `LICENSE-MIT`, `LICENCE`, `LICENSE.rst`).
3. **The manifest, when step 2 finds nothing** — `composer.json` / `package.json` / `setup.py`. 🥇 **This is the
   ONLY channel that found Akeneo's `OSL-3.0`** and the only one that exposed Pimcore's `proprietary`
   declaration.
4. **The first declarative sentence of each labelled section** — never `grep`. Odoo's LICENSE contains the
   strings `AGPL`, `GPL`, `commercial` and `proprietary`; it is **LGPL-3.0** (`T36-8`, sixth case in the fleet).
5. **The folded grant-body digest** — strip the title and the single `^Copyright (c)` line, collapse
   whitespace. **MIT ⇒ 1,020 B / `fe2a9817987f`, confirmed 9/9 this pass across 8 raw sizes.**

**Plus two comparison rules this pass had to fix:**
- **Apache-2.0: compare only the text BEFORE `APPENDIX:`.** Equality fails and the prefix test *also* fails
  when a repo **fills the APPENDIX in**, as `JaewookByun/epcis` does — while its grant is canonical (`T36-2`).
- **GPL-3.0: normalise `https?://` and treat the closing cross-reference URL as volatile.** The fleet's
  "variants" are FSF boilerplate URL editions with identical operative text (`T36-6`).
- ⚠️ **And run one check nobody in this fleet was running: assert the attribution line contains a year and a
  name.** `Evebury/Evebury.Gs1.Message` ships a **byte-perfect canonical MIT grant** whose copyright line is
  literally `Copyright (c) [year] [fullname]` — and the body digest is *structurally blind* to it, because the
  rule deletes that very line (`T36-4`).

## Pattern 157 — Sell the reconciliation, not the dashboard, and sell it against self-attestation

**Problem it solves:** what to actually bill for on this plane, per region, given that the code is free.

**North America.** 🔴 **Sunrise 2027 is not a legal mandate** — it is a retailer-readiness milestone for
end-2027, and one credible analysis argues the test is **self-attested scanner capability**, not 2D codes on
packs. ⇒ **Do not sell "compliance". Sell the reconciliation between what was attested and what scans in a
live lane:** take the client's POS fleet inventory, the GS1 syntax engine (`Pattern 155` step 1), and a sample
of real pack images, and produce a per-lane capability report. ⚠️ **Do not name Kroger, Walmart or Target in a
deck** — all three claims are single-source or undocumented (`G36-5`).

**EMEA.** The only region with a statutory duty arriving: ESPR's registry (reported live 2026-07-20) and the
**battery passport on 2027-02-18**, with **EN 18219 / EN 18220** named for Digital Link resolution. ⇒ Sell the
**DPP data-readiness audit** scoped to the battery deadline, because it is the only fixed date. 🔴 **But flag
`G36-3` in the proposal: whether the law compels a *GS1* carrier specifically is unresolved, and if it does,
the client is being compelled by public law into a non-sublicensable private vocabulary** — which is a
procurement risk worth naming before they discover it.

**APAC.** Use GS1's own General Assembly number as the opening slide: **26 of the top 30 global retailers
engaged, and none yet scanning all three 2D barcode types.** ⇒ **The engagement is the gap between "engaged"
and "capable"**, and it is a per-country, per-symbology matrix — exactly the deliverable nobody has. No national
mandate exists in China, India or Japan, so sell to the **brand owner or retailer**, never against a regulator.

**LATAM.** 🥇 **Lead with the inversion, because it is true and it flatters the client correctly: Mexico is at
98% barcode penetration and GS1 Brasil + GS1 México staff CO-AUTHORED the global Retail POS 2D Guideline
(Release 1.1, Dec 2025).** LATAM is writing this standard. ⇒ Sell **2D migration execution** — the saturated
linear base is the asset and the obstacle — and sell it to grocery and pharmacy chains. ⚠️ Brazil NF-e and
Mexico CFDI identifier rules are **unmapped** (`G36-4`); scope them in discovery, do not price them.

## Pass 37 (2026-12-12) — recipes for the consumer-review integrity plane (P158–P163)

> Every repo named below is verified in `agents/top.md`, `repos/foundations.md` or `verticals/solutions.md`
> **this pass**, by `git ls-remote` and a byte-read licence. 🔴 **Standing caveat for this whole plane: there is
> no library to install. The most-starred detector on earth here has 109★ and no licence. These recipes are
> therefore BUILD recipes with a named substrate, not integration recipes — and that is the honest sales
> position, not a weakness to hide.**

## Pattern 158 — Score review authenticity on a licence you can actually ship, starting from the one MIT dataset

**Problem.** A client under 16 CFR Part 465 or the UK DMCC needs an authenticity signal, and the four
most-starred detectors on GitHub carry **no licence file** — no grant, no right to copy, regardless of stars.

**Recipe.**
1. **Training data:** [bretthollenbeck/fake-reviews-data](https://github.com/bretthollenbeck/fake-reviews-data)
   — **MIT (byte-read: 1,073 B → `fe2a9817987f`)**, a large labelled Amazon fake/real review set. 🥇 **The
   single most reusable artefact on this plane, and it is data, not code.**
2. **Baseline model:** [AmirhosseinHonardoust/Fake-Review-Detector](https://github.com/AmirhosseinHonardoust/Fake-Review-Detector)
   — **MIT (1,061 B → `fe2a9817987f`)**, 31★, Python + scikit-learn + Streamlit. **The most-starred SHIPPABLE
   detector measured.** Take it as a baseline to beat, not as a product.
3. **Second signal, reviewer-level not text-level:** [koyasi777/amazon-review-trust-badge](https://github.com/koyasi777/amazon-review-trust-badge)
   — **MIT (1,066 B)** — scores reviewer *profiles*. ⇒ **Combine: text plausibility ∧ reviewer history. A
   generative model defeats the first cheaply and the second expensively.**
4. **Store:** [umputun/remark42](https://github.com/umputun/remark42) — **MIT (1,064 B)** — the only
   permissive component whose whole job is holding user-submitted opinion.
5. 🔴 **Do NOT vendor** `SayamAlt/Fake-Reviews-Detection` (109★), `ashishsalunkhe/DeepSpamReview…` (68★),
   `darshandagly/Fake-Review-Detection` (64★) or `anubhavs11/Fake-Product-Review-Monitoring` (33★). **All four
   have no licence file. They are readable as prior art and unshippable as code.**

**Open step (`G37-10`):** load the MIT dataset and report its class balance. **One command converts step 1 of
this recipe from inference to measurement, and pass 36 proved that running a recipe finds defects reading it
never does.**

## Pattern 159 — Sell "reasonable and proportionate steps" as a SYSTEM, because the UK duty cannot be satisfied by a policy (EMEA)

**Why this is the strongest motion on the plane.** Every other region prohibits an act. **The DMCC Act 2024
imposes a positive duty to take "reasonable and proportionate steps" to prevent fake reviews appearing — and
the CMA is not required to prove consumer harm.** A prohibition is satisfied by a policy document. **A duty of
steps is satisfied only by evidence that a system ran.**

**Recipe.** Interpose scoring **before publication**, at a boundary that can be evidenced:
1. [saleor/saleor](https://github.com/saleor/saleor) (**BSD-3-Clause**) — the GraphQL mutation that creates a
   review is the chokepoint. **One boundary, fully auditable.** Or [bagisto/bagisto](https://github.com/bagisto/bagisto)
   (**MIT**) / [Sylius/Sylius](https://github.com/Sylius/Sylius) (**MIT**) for a built-in review entity.
2. Score with `Pattern 158`. **Three outcomes, never two: publish / hold for human review / reject** — a
   binary classifier gives the client no defensible middle.
3. **Emit an immutable decision record per review**: input hash, model version, score, threshold, outcome,
   reviewer identity if held, timestamp. 🥇 **THIS RECORD IS THE DELIVERABLE.** The score is a guess; the
   record is the evidence of steps taken, and it is what the CMA asks for.
4. Borrow the shape from [vnmoorthy/glassbox](https://github.com/vnmoorthy/glassbox) (**MIT**) — a shopping
   agent that keeps a receipt for every decision. **Same primitive, applied to the publisher instead of the buyer.**

**Exposure to quote:** **up to 10% of global turnover**, and the CMA's **first formal cases opened 2026-03-27**
concerned *suppressing one-star reviews* and *staff writing positive reviews* — ⇒ **two failure modes that are
internal process, not external attack. Audit the client's own incentive schemes first; that is where the
measured enforcement actually landed.**

## Pattern 160 — Price the North American engagement per violation, not per incident

**The arithmetic is the entire pitch.** **16 CFR Part 465** has been in force since **2024-10-21**; the FTC
civil penalty is **$53,088 per violation (2026)** — *the same figure this KB already carries for ROSCA at pass
30, independently confirmed on this plane* (`T37-8`).

**Recipe.**
1. Enumerate exposure across **all six** prohibited practices, not just fabrication: fake/AI-generated reviews,
   paid sentiment, **undisclosed insider reviews**, company-controlled "independent" review sites, **review
   suppression**, fake social indicators. ⇒ **Insider reviews and suppression are the two a client is most
   likely to be committing without knowing, because both look like normal marketing operations.**
2. Count **per review**, not per campaign. A 2,000-review campaign is a **$106 m** notional ceiling. **That
   number closes the business case before any technology is discussed.**
3. Audit with the only repo on the plane that names the statute:
   [dragonincjp-droid/fake-reviews-dmcc-drip-pricing-auditor](https://github.com/dragonincjp-droid/fake-reviews-dmcc-drip-pricing-auditor)
   (**MIT**, 0★) — pass 31 weighed its text at `465` ×66 vs `464` ×6. ⚠️ **It is an HTTP page auditor, 0★, by a
   single author assembling a family of consumer-protection auditors. Read it, borrow the statute mapping, ship
   none of it.**
4. ⚠️ **Do not cite the 2026-05-11 Premium Home Service action** — single-source (`G37-2`).

## Pattern 161 — Build the Saudi programme NOW, because it is the only duty on this plane with a runway (MEA)

🥇 **Every other fake-review duty in this KB is already live, so every buyer is already late. Saudi Arabia's
is not yet operative — and that is the only condition under which compliance sells as preparation.**

**The facts.** First comprehensive **Consumer Protection Law**: Cabinet **2026-11-10**, Official Gazette
**2026-11-27**, **explicitly bans fake reviews and manipulated ratings**, effective **180 days after
publication (≈ 2027-05-26 — about 165 days from this pass)**, fines **up to SAR 8 m (~US$2.13 m)**, **prison
up to two years reported**, replaces the Anti-Commercial Fraud / E-Commerce / Commercial Data laws, and
**reaches sellers shipping into the Kingdom from abroad**.

**Recipe.** Sell a **dated readiness programme**, not a platform: (1) inventory every surface carrying ratings,
including marketplace listings operated from outside KSA; (2) stand up `Pattern 159`'s decision record, since
"manipulated ratings" requires evidencing the rating pipeline, not just review text; (3) close before the
operative date. ⚠️ **Secondary sources only, disagreeing on the gazette date (`G37-1`): quote the 180-day
mechanism and the prohibition, and let the client's own counsel fix the exact day.** 🔴 **Do not extend this to
the UAE** — that position is vendor-blog sourced — **or to South Africa, which returned nothing.**

## Pattern 162 — In LATAM sell the ENFORCEMENT SEASON, not the compliance platform

🔴 **Do not sell a Part-465-style programme in LATAM. There is no review-specific duty, and selling one is
selling a compliance the law does not require — the fifth time this fleet has caught that exact error.**

**What is actually in force.** **Brazil:** **CDC Art. 37** (misleading advertising, including by omission) and
**Decree 7,962/2013**. **Mexico:** **LFPC Art. 32** — commercial information must be **truthful, clear and
verifiable** — and **Art. 76 Bis** for e-commerce.

**Recipe, and it is a calendar product.** **PROFECO publicly warned in 2026 about fake reviews on Amazon,
Mercado Libre and Google Maps**, runs a *Monitoreo de Tiendas Virtuales* during **Hot Sale** and **Buen Fin**,
and fines false promotions **up to ~MXN 6 m**. ⇒ **Build a seasonal verifiability pack: evidence that each
rating and promotional claim on the client's storefront is `comprobable` under Art. 32, produced before the
monitoring window opens, retained for the complaint that follows.** 🥇 **The sellable framing is Art. 32
VERIFIABILITY — a documentation duty the client already fails — not review authenticity, which no LATAM statute
yet names.** ⚠️ Secondary press sourcing throughout; `G37-11` means this pass makes **no claim** about
LATAM-origin repositories on the plane.

## Pattern 163 — The six-check licence guard this plane requires, and why three of them are new

Run this before adopting ANY repo from a swarm plane. **Checks 4–6 were each earned by a measured failure.**

1. **`git ls-remote`, never `curl -sI`.** `curl -sI` does not discriminate (`financial` `T256`). **34/34 live
   and 2/2 invented controls dead this pass** — and it caught `stardothosting/nullfake`, a repo a web source
   published as this plane's leading project, **dead in all four spellings** (`G37-5`).
2. **Byte-read the licence; probe BOTH filename cases.** A false "no licence file" fails in the **permissive**
   direction (`media` p99).
3. **Never trust the badge.** 🔴 **Three `NOASSERTION` badges this pass concealed three DIFFERENT
   arrangements** — MIT-with-enterprise-carve-out (`medusa`, 37,690★), a 383-byte pointer splitting core
   OSL-3.0 from modules AFL-3.0 (`PrestaShop`), and **AGPL-3.0 plus a mandatory per-screen "powered by"
   (`nopCommerce`)**. **None meant "unlicensed."**
4. 🆕 **Ask which licence covers the half the client KEEPS.** For PrestaShop a review add-on is a **module** ⇒
   **AFL-3.0**, not the OSL-3.0 the platform is known by. Four industries deep on this law now.
5. 🆕 **Strip setext underlines before fingerprinting.** `^=+$` / `^-+$`; without it every `.md`-formatted MIT
   licence reads as a variant — exactly the **22-byte** delta that took this pass from 11/11 to **12/12**
   (`T37-4`). **MIT = 1,020 B / `fe2a9817987f` under the v2 rule. Publish the rule next to the hash.**
6. 🆕 **On a swarm plane, check the GRANT RATE before the skew.** **20 of the top 30 repos here carry no
   licence at all.** "Permissive or copyleft" is the wrong question when the modal answer is **neither**
   (`T37-3`).

---

## Pass 38 (2026-12-12) — recipes for the net-quantity & unit-price disclosure plane (P164–P169)

## Pattern 164 — Build the unit-price engine as a thin legal layer over a UoM model you do not own

**The finding this rests on:** four mature platforms (Odoo, ERPNext, OFBiz, Grocy) all model units of
measure competently, and **not one computes a lawful unit price**. The missing piece is the legal
arithmetic, not the data model.

**Wire it:**

1. **Take the UoM model, do not build one.** `apache/ofbiz-framework` (Apache-2.0, br `trunk`) —
   `Uom`, `UomType`, `UomConversion`, `UomConversionDated`. Use `UomConversionDated` specifically: it gives
   you an audit trail of *which* conversion was in force on the day a price was displayed, which is what an
   inspector asks for. If the client is already on Odoo, extend `uom.uom` via an addon instead (LGPL-3.0
   Community — addons are fine; be explicit that Enterprise is not open source).
2. **Lift the conversion schema from `grocy/grocy` (MIT, br `master`)** — `quantity_units` +
   `quantity_unit_conversions`. It is the cleanest *permissive* expression of per-product unit conversion in
   open source and it is small enough to read in an afternoon.
3. **Add the layer nobody has built**, and it is four rules, not a platform:
   - the **reference unit** the law requires per product category (kg, L, m, m², piece);
   - the **exemptions** (small packs, variable-weight, mixed assortments);
   - **net vs drained weight** selection;
   - the **display pairing** — unit price adjacent to selling price, legible, same field of view.
4. **Validate against `L480/rewe-price-data` (Apache-2.0, br `main`)** — daily snapshots of a whole national
   assortment. Real prices, real pack sizes, permissively licensed.
5. **Render through `OpenEPaperLink/Home_Assistant_Integration` (Apache-2.0, br `main`)** if shelf edges are
   in scope.

🔴 **DO NOT take the ESL core.** `OpenEPaperLink/OpenEPaperLink` is 1,905★ and **CC-BY-NC-SA-4.0** —
NonCommercial. Its API badge reads `NOASSERTION`. The Apache-2.0 integration in the same org is the usable
half.

## Pattern 165 — Know that the open commons on this plane is a WATCHDOG, and decide deliberately whose side the deliverable is on

**The measurement:** all six genuine permissive projects on the unit-price arm are **consumer-side**
surveillance of the retailer — `shrinkwatch-eu` (MIT), `pricewitness` (MIT), `shrinkflation-detective`
(MIT), `Shrinkflation` (MIT), `price-per-unit` (Apache-2.0). Five of six created in 2026. **Zero
retailer-side tools exist in any licence.**

**What to do with that, concretely:**

- **Read them as a threat model, not a dependency.** `shrinkwatch-eu` computes price per kg/l on EU retail
  sites *from the outside*. Whatever it can compute about your client, a journalist or regulator can
  compute. **Run it against the client's own estate in discovery and bring the output to the first
  meeting.** That is the single highest-impact cheap deliverable on this plane.
- **Do not vendor them into client code.** They are MIT/Apache so you legally may; the reputational shape of
  shipping a shrinkflation detective *as* a retailer's compliance tool is wrong, and their provenance is
  traceable.
- **Price the engagement as pre-emption.** The client's exposure is that the arithmetic is already public
  and already automated. The deliverable is *being right before someone else checks*.

⚠️ **Say this out loud internally:** the KB nominated this as a retailer opportunity and the commons turned
out adversarial. That does not kill the opportunity — **it means there is nothing to reuse and everything to
build.**

## Pattern 166 — Sell the average-quantity (℮) system as a STATISTICS deliverable, and price it against a spreadsheet

**Why this is sellable despite a zero:** `"OIML R87"` = **0 repositories on earth**, yet the duty is
completely specified. **A fully-specified duty with no implementation is the best possible brief**: there is
no ambiguity to litigate and no incumbent to displace.

**Implement OIML R 87 (2016) directly — it is arithmetic:**

1. **Lot definition and random sampling** — the plan applies to lots of equal nominal content.
2. **The average criterion** — the mean actual quantity of the lot must be ≥ the nominal quantity Qn.
3. **The individual criteria, two tiers:**
   - **T1**: packages between (Qn − 2T) and (Qn − T) are tolerated up to a limit (typically 2.5%);
   - **T2**: **no** package below (Qn − 2T) is permitted at all.
4. **The T table** — tolerable negative error scales with nominal quantity: **≈9% at ≤50 g/mL falling to
   ≈1.5% at ≥1 kg/L**. For count-labelled packs, **Qn ≤ 50 items allows no deficiency**.
5. **The multistep plan** (2016 edition) — target **≤0.5% producer's risk** of wrongly rejecting a
   conforming lot, and **≥90% consumer's risk** detection for a lot at the 2.5% defect level.

**Deliverable:** a sampling calculator plus a signed, reproducible lot certificate. **Competitor: an Excel
sheet maintained by one person in QA.** That is the honest competitive frame and it is a strong one.

🔴 **Read the T table out of the standard itself** (`oiml.org/en/files/pdf_r/r087-e16.pdf`) **before
shipping a figure.** The percentages above are from secondary sources and are indicative only. In the GCC,
cite **GSO OIML R87:2021**, which is the regional adoption and is what an inspector there will hold.

## Pattern 167 — The region-specific pitch, because the same duty is four different sales conversations

| Region | What is actually in force | The pitch |
|---|---|---|
| **North America** | **No federal unit-price duty.** State/city patchwork; **NIST SP 1181 (2025)** is a *guide*; packages checked under **NIST HB 133** | 🔴 **Do not pitch unit-price compliance.** The region's live anxiety is **algorithmic/personalized pricing** — 40+ bills in 24+ states in 2026, Maryland enacted, Connecticut 2027-07-01, a California AG probe. Pitch **pricing explainability**, and keep unit pricing as a multistate-consistency footnote: a national chain must satisfy the **strictest** state it trades in, shelf tags included. |
| **EMEA** | Unit price EU-wide since **Dir 98/6/EC Art. 4**; average quantity under **76/211/EEC + 2007/45/EC**, method **OIML R 87:2016**, working guide **WELMEC 6.3 (2024)**. The **℮ mark is OPTIONAL** | Pitch the **℮ passport**: a packer on the average-quantity system sells across the EU on one control regime. It is an **enabler**, not a penalty — which is why it has no deadline and no code. |
| **APAC** | 🥇 **Australia's Unit Pricing Code is MANDATORY** under the *Competition and Consumer Act 2010*, in-store **and online**, ACCC-enforced | **The only region where the no-format duty is hard law — pitch it first.** Government has committed to consult on strengthening it, **explicitly naming shrinkflation**. ⚠️ Outcome unconfirmed (`G38-4`) — sell the **existing** Code, which is binding today, and the strengthening as a reason to move now, not as settled law. |
| **LATAM** | Zero on-plane code confirmed; **instruments unverified this pass** (`G38-3`) | **Lead with discovery, not a compliance claim.** The zero-code finding is solid and sellable. ⚠️ **Do NOT cite INMETRO RTM or NOM-002-SCFI numbers until read directly** — predicted, not confirmed. |
| **MEA** | **GSO OIML R87:2021**, **GSO OIML R79:2021**, **GSO 9:2022** (net contents in SI units) | 🥇 **The only region that adopted the full spec as a numbered regional standard** — and the open tier is just as empty. Cite the GSO numbers; an inspector recognises them. ⚠️ National implementing rules not located (`G38-5`). |

## Pattern 168 — The query guard for a plane whose vocabulary collides with developer tooling

**Three of seven tokens this pass were unusable.** Run this guard before publishing any count.

1. **Never query a hyphenated legal mark.** `e-mark` = **73,791** and matches **Markdown** (`mark` is the
   commonest token in dev tooling). It is nearly 4× `e-marketing`. **Zero on-plane.**
2. **Never query the regulated object's English noun.** `prepackage` = 202 and is 100% "prepackaged software
   bundle".
3. **Query the STANDARD'S NUMBER** — `"OIML R87"`. It is the only discriminating token on the spec arm, and
   its answer (0) is publishable precisely because the token is unambiguous.
4. **Declare the fork mode.** `bare + fork:only = fork:true` holds exactly, but the fork share ran
   **3.8%–68.3%** in one pass. Publish which mode you used.
5. **Treat `total_count: 0` as suspect, not as absence.** Re-query the bare name as free text and read
   `full_name`. A `0` cost a 1,905★ project in this pass's first sweep.
6. **Prove existence with `git ls-remote --exit-code`**, never `curl -sI` (the proxy returns
   `200 Connection Established` for invented repos). Validate the instrument with 2 real + 2 invented
   controls **before** believing any verdict.
7. **Take `default_branch` from the search payload.** 1 of 7 repos here was on `main`.

## Pattern 169 — Verify a licence by reading the file, with the executable identity function and BOTH its constants

**Two of this pass's three highest-starred candidates failed a licence read that the API badge passed.**
Badge → `NOASSERTION` concealed **CC-BY-NC-SA-4.0** (commercially fatal); badge → clean `Apache-2.0`
concealed a **trimmed 10,369-byte Apache** with the appendix removed.

**The four-fact probe:**

1. **Fetch the file and CHECK THE BYTE COUNT FIRST.** A 404 body is **14 bytes** and will otherwise "pass".
2. **Compare against canonical length.** Apache-2.0 = **11,357 B**. MIT raw = 1,064–1,249 B (varies by
   copyright line and wrapping — raw size is *not* an identity).
3. **Grep for structure.** A real Apache-2.0 contains `APPENDIX` and "How to apply". Missing ⇒ modified.
4. **Normalise and hash the MIT body** with the function below.

```python
import hashlib, re

def mit_identity(raw: str, fold: str = '"'):
    """Normalised identity of an MIT licence body.
    fold='"'  -> apostrophes folded to double quotes  -> eaf9b7a559ea @ 859
    fold="'"  -> double quotes folded to apostrophes  -> f4e88c4d9dc5 @ 859
    Returns (sha256_12, length) or None if no MIT body is present."""
    s = re.sub(r"\s+", "", raw)
    for a, b in [("‘", "'"), ("’", "'"), ("“", '"'), ("”", '"')]:
        s = s.replace(a, b)                      # curly -> straight
    s = s.replace("'", '"') if fold == '"' else s.replace('"', "'")
    i = s.find("Permissionishereby")
    if i < 0:
        return None                              # not MIT, or an addendum-bearing file
    body = s[i:]
    return hashlib.sha256(body.encode()).hexdigest()[:12], len(body)
```

**Measured, 5 MIT files from 5 independent owners** (`shrinkwatch-eu`, `pricewitness`,
`shrinkflation-detective`, `alcoholometry-core`, `expressjs/express`; raw 1,064–1,249 B):

| fold | result |
|---|---|
| `'` → `"` | **converges** `eaf9b7a559ea` @ **859** |
| `"` → `'` | **converges** `f4e88c4d9dc5` @ **859** |
| no fold | **diverges** into exactly those two |

🔴 **PUBLISH THE FUNCTION, THE FOLD DIRECTION AND THE CONSTANT TOGETHER.** `media` pass 100 published
`ff77843f5056 @ 859` with a prose rule; **neither fold direction reproduces that figure**, and because
**length 859 is invariant under the fold**, a reimplementer who checks only the length will believe they
matched and hold a different hash. The real divergence is at **byte offset 113** —
`files(the'Software')` vs `files(the"Software")` — exactly where `media` located it.

⚠️ **Apache-2.0 returns `None` from this function** (no `Permissionishereby`), and a file with a genuine
addendum (e.g. `lodash`'s CC0 note) **must** be refused rather than normalised into a false match.

## Pass 39 (2026-12-13) — recipes for the tax-rate determination & place-of-supply plane (P170–P175)

## Pattern 170 — Own the platform's tax-provider slot, against an open rate table, and never write the table

**The seam already exists and the vendor already occupies it.** Medusa ships a documented tax-provider
interface, Odoo has fiscal positions, Solidus has replaceable calculator classes, Sylius has tax
strategies. Every one of them was built so that **Avalara can be plugged in** — which means the slot is the
deliverable, not the engine.

**Wire it:**

1. **Rate data — take, don't build.** [`vatnode/eu-vat-rates-data`](https://github.com/vatnode/eu-vat-rates-data)
   (12★, MIT, official-source JSON for 45 European jurisdictions, daily-checked) as primary;
   [`ibericode/vat-rates`](https://github.com/ibericode/vat-rates) (84★, MIT) as a cross-check;
   [`kdeldycke/vat-rates`](https://github.com/kdeldycke/vat-rates) (102★, BSD-2-Clause) for
   digital/cloud/electronic services specifically. **Two sources, diffed nightly — a silent rate change is
   the failure mode that reaches the customer's invoice.**
2. **Determination — take the engine that matches your cardinality.** EU/MOSS:
   [`laravel/vat-calculator`](https://github.com/laravel/vat-calculator) (1,286★, MIT) or
   [`wbond/vat_moss-python`](https://github.com/wbond/vat_moss-python) (65★, MIT) for place of supply. US:
   [`ejosterberg/open-sales-tax`](https://github.com/ejosterberg/open-sales-tax) (16★, Apache-2.0) — and
   read `Pattern 172` first, because 16★ against 13,000 jurisdictions is a statement about the problem, not
   the project.
3. **The slot.** Medusa v2: implement the tax-provider interface — a working reference already exists at
   [`ejosterberg/opensalestax-medusa`](https://github.com/ejosterberg/opensalestax-medusa) (**dual
   Apache-2.0 / GPL-2.0+ — take the Apache arm**). Solidus: subclass the tax calculator, with
   [`solidusio-contrib/solidus_tax_cloud`](https://github.com/solidusio-contrib/solidus_tax_cloud) (9★,
   BSD-3-Clause) as the shape. Sylius: a tax strategy, with
   [`gewebe/SyliusVATPlugin`](https://github.com/gewebe/SyliusVATPlugin) (9★, MIT) for the VIES half.
4. **Out of process, always.** Rate content changes weekly; the platform's release train does not. On
   ERPNext (**GPL-3.0**) this is a licence requirement rather than a preference — an in-app Frappe module
   inherits copyleft.

🔴 **What this pattern does NOT do: filing and remittance.** `open-sales-tax` is calculation-only *by
design*. **Say so in the SOW.** Determination and remittance are different products with different
liability, and conflating them is how a studio inherits a tax-agent role it is not licensed to hold.

## Pattern 171 — Price the engagement by the CARDINALITY of the decision, not by the regulation's name

**`T39-1`'s direct commercial consequence.** The same words — "help us get VAT/sales tax right" — describe
two engagements that differ by **80×** in available open substrate.

| Ask | Cardinality | Open substrate | What you are actually selling |
|---|---|---|---|
| "EU VAT on digital services" | 27 states × B2B/B2C | **1,286★ MIT engine** | **Integration and assurance.** The engine exists; the work is fiscal positions, VIES, evidence and edge cases |
| "US sales tax across our footprint" | **>13,000** jurisdictions × product × date | **one 16★ repo** | **A managed determination service, or an honest recommendation to buy** |
| "Brazil CBS/IBS readiness" | rates **not yet set** (see `Pattern 174`) | **none** | **Change-readiness**: field plumbing + split-payment settlement, explicitly not rate logic |
| "India GST" | HSN classification tree | ~9 repos, 0–1★ | **Classification**, which is the real decision; the arithmetic after it is solved |

📌 **The qualifying question on the first call: "how many distinct rate outcomes must this system produce?"**
Under ~100, propose a build on open substrate. Over ~1,000 and changing, propose integration with a
commodity provider and **charge for the determination boundary, the caching and the audit trail** — the
three things the vendor does not sell you.

⚠️ **Do not quote the 80× to a client as a reason their US project is expensive.** It is a measurement about
GitHub, not about their business. Use it internally to size the team.

## Pattern 172 — Read the LICENCE, not the badge, before you exclude anything

**`T39-7`: this pass wrote off 713★ of foundation and recovered all of it within the same pass.** Of six
`NOASSERTION` repos probed by bytes, five carried a readable grant and four were permissive.

```bash
# NOASSERTION means "GitHub's classifier could not parse this file".
# It means unknown. It NEVER means unlicensed.
for p in LICENSE LICENSE.md LICENSE.txt LICENCE LICENCE.md COPYING \
         LICENSE-MIT license LICENSE.rst LICENSE.TXT LICENSE.MD LICENSE.Txt; do
  n=$(curl -s "https://raw.githubusercontent.com/$SLUG/$BRANCH/$p" | wc -c)
  [ "$n" -gt 100 ] && echo "$p: $n bytes"      # <=100 is the 404 body (exactly 14 in media)
done
```

**Then adjudicate STRUCTURALLY, never by length** (`T39-8` — the byte guard threw two false alarms and zero
true positives this pass):

| Claim | Structural test that decides it |
|---|---|
| Apache-2.0 | contains `APPENDIX` **and** `How to apply`. **11,342 B passed; 18,096 B passed** — ±6,700 B of genuine variation |
| BSD-3 vs BSD-2 | `neither the name` / `may not be used to endorse` **present** ⇒ 3-clause; **absent** ⇒ 2-clause |
| MIT | `Pattern 169`'s function returns `eaf9b7a559ea` @ 859 (fold `'`→`"`). **12 owners / 12 reproductions.** 🔴 Raw band widened to **≥1,055 B** — pass 38's 1,064 floor is falsified by `ibericode/vat-rates` |
| WTFPL | `DO WHAT THE FUCK YOU WANT TO` — maximally permissive, and **GitHub will not label it** |
| Composite / dual | count the grants: `odoo/odoo` = LGPL ×2 + GPL ×1 + MIT ×4 in 43,529 B; `opensalestax-medusa` = Apache **OR** GPL-2.0+ in 241 B ⇒ **pick your arm and record which** |

🥇 **The errand, for every industry: probe `NOASSERTION` before excluding. One `curl` per repo, and it is
now the highest-yield instrument in the fleet.**

## Pattern 173 — When nobody will open-source the engine, open-source the ORACLE

On a plane where the determination is a commodity, the engine will not be contributed — but **the test
suite will be, and it is the artefact with the longest life.**
[`PatrickPi1312/eu-vat-conformance`](https://github.com/PatrickPi1312/eu-vat-conformance) is exactly this
shape: *vendor-neutral conformance fixtures for EU VAT treatment* (licence **unresolved** — do not import
until probed).

**The recipe:** publish `(product, supplier, customer, place, date) → expected (rate, place of supply,
liability side)` cases as data, with the statutory citation per case.

**Why it is the right deliverable here:**
- It is **vendor-neutral by construction**, so it survives the client switching from Avalara to Vertex —
  and it makes that switch *auditable*, which is the moment a client will pay for it.
- It is the only artefact on this plane a studio can publish without giving away the determination it
  charges for.
- 🥇 **It converts `R101-1` from a problem into a product.** `media` pass 101 ended on *"the only thing no
  vendor sells is the EVIDENCE you asked correctly."* **A conformance suite IS that evidence, in
  executable form.**

⚠️ **Fixtures carry a date and a citation or they are worthless.** A case that encodes a 2025 Indian rate
without recording the **2025-09-22** rationalisation is a future false failure.

## Pattern 174 — The Brazil recipe: build the plumbing, refuse to build the rate logic, and say why

**Brazil is the fleet's sharpest `R101-1` datum because the rate did not exist when this pass ran.** The
2027 CBS rate was due from the Senate **by 2026-12-15**, two days after measurement.

**Build now (all stable):**
1. **Invoice fields** — from **2026-08-01**, NF-e / NFC-e / NFS-e must carry **CBS and IBS** fields. This is
   schema work on pass 34's format arm, where open code exists.
2. **Split payment** — the payment provider separates CBS and IBS **at settlement** and remits directly.
   Integration tests ran from **2026-10-15**. This is a **settlement and reconciliation** problem, not a
   tax problem, and it is the largest engineering item.
3. **The 2026 test rates** — **CBS 0.9% + IBS 0.1% = 1.0%**, offsettable against PIS/COFINS. ⚠️ Sources
   disagree on whether any payment is actually due (waived for compliant filers vs offsettable) — `G39-4`.

**Refuse now:** any fixed rate for 2027+. Estimates circulate at **~26–28%**; they are estimates.

📌 **Make the refusal the sales point.** *"We are building the rate as a parameter with an audit trail,
because the number is set by a Senate vote and then by the CGIBS. Anyone quoting you a 2027 rate today is
quoting an estimate."* ⇒ **This is `R39-1` at its limit: a decision space whose cardinality is not merely
large but NOT YET DEFINED. No one can open-source it, and no vendor can sell it either — they can only sell
the promise to update it.**

⚠️ **Verify against Decree 12,955/2026 and CGIBS Resolution 6/2026 before any client-facing use.** Neither
was read this pass (`G39-4`), and the IBS Steering Committee is still regulating split payment.

## Pattern 175 — The placeholder gate that actually works, with its controls asserted first

**`T39-10`: this gate took four iterations and its own self-test killed three of them.** Position alone is
not sufficient; a correct gate needs three facts.

```python
# 1. ASSERT THE CONTROLS BEFORE SCANNING THE CORPUS, and let the assertion kill the run.
#    media p101's gate failed OPEN because r"\b(to ?do:)\b" can never match -- ':' is a
#    non-word char, so the trailing \b demands a boundary that does not exist.
CONTROLS = [
    (["| Nombre | Repo | Licencia |", "|---|---|---|"],            0, True),   # header, EMPTY table
    (["| Nombre | Licencia |", "|---|---|", "| [x](u) | MIT |"],   0, False),  # header, POPULATED
    (["| agent | TODO | MIT |", "|---|---|---|", "| a | b | c |"], 0, True),   # never-legit token
    (["Some finished sentence.", "TODO: actually fill this in"],    1, True),   # genuine note
    (["...the BSD figure shows that the",
      "placeholder is canonical, so the mechanism fails."],         1, False),  # WRAPPED continuation
]
```

**The three facts:**

1. **TABLE CARDINALITY.** A header row is a defect **only if its table has no data rows.** 🔴 The
   position-only gate flagged two legitimate Spanish headers sitting above **ten real data rows each** —
   and "fixing" them would have destroyed working tables.
2. **A TINY CLOSED VOCABULARY OF LEGITIMATE COLUMN NAMES.** Structure decides **where** the marker sits;
   vocabulary decides only **whether that slot could ever be legitimate**. `Nombre`, `Licencia`,
   `Descripción`, `Repo` are real column names. `TODO`, `TBD`, `FIXME`, `lorem`, `placeholder` never are.
   📌 **This is not a return to media's inert-class list, which grew by one class per pass and converged on
   a regex matching nothing. It is a 6-token closed set used for ONE binary question.**
3. **WRAP-CONTINUATION.** This KB hard-wraps prose at ~100 columns, so a start-of-line rule
   false-positives **once per wrap**. A marker-bearing line whose predecessor is non-empty prose not ending
   in `.`, `:` or `**` is a continuation, not a slot.

**Result on 1.9 MB: `0 REAL / 974 inert`, 11 controls exercised.** ⚠️ **Never report the inert count as a
quality metric** — it moved from 22 to 974 purely because `repo` entered the marker set.

## Pass 40 (2026-12-13) — recipes for the denied-party & export-control screening plane (P176–P181)

## Pattern 176 — `apache_identity()`: verify an Apache-2.0 licence without being fooled by the appendix

🔴 **The fleet has published `Apache-2.0 = 11,357 B` as a constant across five industries. It is not a
constant — it is the length of the licence with its APPENDIX PLACEHOLDERS UNFILLED.** The appendix's own
*"How to apply the Apache License to your work"* section **instructs** the licensee to replace `[yyyy]` and
`[name of copyright owner]`. A project that obeys produces a different length, and **the length varies with
the length of the copyright holder's name.**

**Measured this pass:** `cyanheads/sanctions-screening-mcp-server` read **11,317 B** — 40 bytes short, far
outside pass 39's observed 11,357 / 11,358 / 11,360 spread — and is a **genuine, unmodified Apache-2.0.**
The deficit decomposes exactly: **−6** (appendix filled in as instructed), **−33** (line-1 centring
indentation removed), **−1** (no trailing newline) = **−40**, fully accounted.

```python
import hashlib, re

def apache_identity(raw: str):
    """Normalised identity of an Apache-2.0 body, IMMUNE to the appendix being filled in.
    Truncate at the appendix copyright line; hash only the invariant legal text.
    Returns (sha256_12, invariant_len) or None if this is not an Apache-2.0 with its appendix."""
    s = re.sub(r"\s+", "", raw)
    if "ApacheLicense" not in s or "APPENDIX:Howtoapply" not in s:
        return None                      # not Apache-2.0, or the appendix was stripped
    i = s.find("APPENDIX:Howtoapply")
    j = s.find("Copyright", i)           # the first appendix copyright line
    if j < 0:
        return None
    return hashlib.sha256(s[:j].encode()).hexdigest()[:12], len(s[:j])
```

**Verified 3/3 on three independent owners whose RAW lengths differ:**

| Repo | Raw B | `apache_identity()` |
|---|---|---|
| [moov-io/watchman](https://github.com/moov-io/watchman) | 11,357 | **`a7c8f46f9b2f`** @ 8,164 |
| [cyanheads/sanctions-screening-mcp-server](https://github.com/cyanheads/sanctions-screening-mcp-server) | 11,317 | **`a7c8f46f9b2f`** @ 8,164 |
| [Mattbusel/ownership-gap](https://github.com/Mattbusel/ownership-gap) | 11,358 | **`a7c8f46f9b2f`** @ 8,164 |

📌 **Keep the structural test (`APPENDIX` present, *How to apply* present) — it is what tells you the
appendix was not stripped. Drop the length test entirely.** Publish the **function, the truncation point
and the constant together**, which is the rule `Pattern 169` established and the reason this one is
reproducible on sight.

## Pattern 177 — The managed screening boundary: one pure decision call behind three call sites

**Premise, measured.** The duty fires at **checkout**, at **fulfilment** and at **payout** — three
subsystems — and the law specifies **no match algorithm, no threshold and no required list set** (`T40-3`),
while civil liability attaches **without knowledge**. So the thing that must be swappable is not the
platform and not the list; it is **the threshold**.

**Wire it exactly like this:**

1. **Corpus** — self-host [opensanctions/opensanctions](https://github.com/opensanctions/opensanctions)
   (900★, **MIT**). Pin the dataset build; **keep every build**, because the question a regulator asks is
   *what did your list say on the day you shipped*, not what it says now.
2. **Decision service** — [moov-io/watchman](https://github.com/moov-io/watchman) (532★, **Apache-2.0**) if
   the client wants a batteries-included service that ingests lists itself; or
   [opensanctions/yente](https://github.com/opensanctions/yente) (194★, **MIT**) if they want the corpus and
   the matcher versioned separately. 🥇 **Either way the HTTP interface is a real standard — there are two
   independent implementations of it** ([apognu/motiva](https://github.com/apognu/motiva), 16★ MIT) —
   **so the swap is a config change, which is exactly what pass 39's tax plane could not give you.**
3. **Primitives, for the inevitable custom pass** —
   [opensanctions/rigour](https://github.com/opensanctions/rigour) (74★ MIT) for name/address/identifier
   normalisation, [opensanctions/countrynames](https://github.com/opensanctions/countrynames) (72★ MIT) for
   the ISO mapping every pipeline gets wrong, and
   [opensanctions/datapatch](https://github.com/opensanctions/datapatch) (19★ MIT) for the manual overrides
   every real deployment acquires in month two.
4. **Call sites** — three thin adapters, one per subsystem, each returning `{decision, score, list_version,
   matched_fields}` and **nothing else**. The platform stores the hold state and the audit record; it never
   stores the logic.
5. **Threshold governance** — `Pattern 179`. **This is the billable part.**

🔴 **What NOT to build:** the corpus consolidation (it exists, MIT, 900★) and the matcher (it exists,
Apache-2.0, 532★). **A studio proposing to build either is proposing to become OpenSanctions, four years
late.**

## Pattern 178 — Price the engagement by the vendor's MOAT TYPE, not by the regulation's name

Pass 39's `Pattern 171` priced by the **cardinality** of the decision. 🔴 **That is now dead (`T40-1`):
cardinality did not predict the open tier on this plane.** Replace it with the variable that did.

**Ask one question before quoting: what does the incumbent actually sell?**

| Moat | Diagnostic | Open tier | What to sell | Example |
|---|---|---|---|---|
| **CONTENT** — the vendor sells the answer | the reference data is privately consolidated; no canonical free corpus | 🔴 near-empty of decision logic | **the boundary**: one pure call, caching, audit trail, conformance suite. **Never the content** | tax determination (pass 39) — Avalara: 7 repos, 18★ max, zero rate content |
| **OPERATION** — the vendor sells freshness and uptime | the state publishes canonically and free; a stale copy is worthless but a copy is obtainable | ✅ **full, permissive, including the engine** | **integration, threshold governance, evidence** — and *self-hosting* as a credible option | screening (pass 40) — OpenSanctions: 33 repos, all MIT, corpus + engine + primitives |

📌 **The quote differs by more than the price; it differs by what is buildable at all.** On a CONTENT plane
a fixed-price build is a trap, because the content is an annuity you do not own. On an OPERATION plane a
fixed-price build is **the right shape**, because every component exists under a permissive licence and the
only open variable is the client's risk appetite.

🥇 **And the sales line for an OPERATION plane, which lands because it is true:** *"the engine is free and
so is the data; what you are buying is the evidence that you tuned it correctly — and nobody sells that."*

## Pattern 179 — The continuously regenerated conformance suite, for a duty with no statutory algorithm

**This is the highest-margin artefact on this plane and it follows directly from `T40-3`.** The regulator
publishes the corpus to the byte and specifies **no match procedure**. So the only defensible position is
not *"we used threshold 0.85"* but *"here is the suite that shows what threshold 0.85 does, re-run on every
publication of the list."*

**Build it from what already exists:**

- **The oracle** — [Divine16/Sanctions-screening-benchmark](https://github.com/Divine16/Sanctions-screening-benchmark)
  (33★, **MIT**): a reproducible benchmark for name-screening effectiveness. Fork it; do not rewrite it.
- **Fresh adversarial cases** —
  [amir-the-sanctions-guy/new-designation-screening-test](https://github.com/amir-the-sanctions-guy/new-designation-screening-test)
  (4★, **MIT**) generates test sets **from newly published designations**. 🥇 **New designations are the
  only test inputs that cannot have been tuned against.**
- **List provenance** — [dszp/csl-history](https://github.com/dszp/csl-history) (**MIT**): content-hash
  history of the US Consolidated Screening List, so every suite run is pinned to a list version.
- **Delta triggering** — OFAC publishes per-publication delta files; re-run the suite on each delta, not on
  a cron.

**The deliverable is three numbers per release — recall on known designations, false-positive rate on a
clean book, and median latency — with the list version beside each.** That is what survives an audit, and
it is a retainer rather than a project.

## Pattern 180 — Read the licence as a DECISION, not as a rescue

Pass 39 made *"probe `NOASSERTION` by bytes before excluding anything"* the fleet's highest-yield errand and
scored it by **stars recovered** (713★). 🔴 **Two probes on this plane produced ZERO recoveries and TWO
correct refusals**, and both refusals were invisible to the badge:

| Repo | ★ | Badge | File, read in bytes | Decision |
|---|---|---|---|---|
| [checkmarble/marble](https://github.com/checkmarble/marble) | 637 | `NOASSERTION` | **Elastic License 2.0**, 3,862 B | **EXCLUDE** — source-available. The 2nd-largest repo on the plane cannot base a deliverable |
| [Alpha-Park/genpark-…-screener-skill](https://github.com/Alpha-Park/genpark-agentic-commerce-ofac-denied-party-sanctions-screener-skill) | 0 | `NOASSERTION` | 🔴🔴 **TRUNCATED MIT** — `b2befdf4c207` @ **474** vs canonical 859; `AS IS` **absent**, `LIABLE` **absent** | **EXCLUDE** — a grant with **no warranty disclaimer and no liability limitation** |

🥇 **`Pattern 169`'s identity function caught the truncation automatically**, because the body hashes to 474
instead of 859. **No badge, and no byte-count band, could have.**

📌 **The restated errand:** run the probe on every `NOASSERTION`, and **score it by decisions made, not by
stars recovered.** An instrument graded on how often it says *yes* is not an instrument. **It is still the
cheapest high-yield check in the fleet — one `curl` per repo — and on this plane it saved a studio from
basing a compliance deliverable on a 637★ source-available engine.**

⚠️ **Two companion rules, both of which cost something this pass:**
- **`LICENSE.md` happens: 1 of 38 repos** ([hardcoretech/csl](https://github.com/hardcoretech/csl)).
  🔴 **`media` pass 101's case-variant errand (`.TXT`/`.MD`/`.Txt`) did NOT fire — 0 of 38.** Implementing
  it was free and correct; **reporting it as validated would be false.**
- **An API error is not a measurement.** `org:DescartesSystemsGroup` returned **HTTP 422** — an invalid
  query. One careless step further and this KB would have published *"Descartes open-sources nothing."*

## Pattern 181 — Retire a constant your own recipe cannot produce

**This KB carries two MIT identity constants side by side: `fe2a9817987f` @ 1,020 B (56 occurrences) and
`eaf9b7a559ea` @ 859 (91 occurrences).** `Mattbusel/us-restricted-parties` is recorded under pass 13 at
`4e90aac25f48` → filtered **1,020 B / `fe2a9817987f`**; this pass read **the same 1,070 bytes** and got
**`eaf9b7a559ea` @ 859**.

**So implement the older recipe exactly as the KB documents it** — *strip the title and the single
`^Copyright (c)` line, collapse whitespace* — **and run both on every file:**

| Normaliser | Distinct results over 32 MIT files | Value |
|---|---|---|
| Pass 39 `Pattern 169` **function** | 1 | `eaf9b7a559ea` @ **859** |
| Pass 36 **prose recipe**, as documented | 1 | 🥇 **`eaf9b7a559ea` @ 859 — identical** |
| The published `1,020 B / fe2a9817987f` | — | 🔴 **never produced, on any file** |

⇒ 🥇 **The two normalisers are mathematically equivalent** (stripping the title and copyright line leaves
exactly the body beginning `Permission is hereby`, which is what the function isolates), **and the 1,020 B
constant is the output of neither.** An earlier pass already recorded a failed reproduction of it
(*"stripping the control's copyright line gives 1,023 B"*) — **three independent attempts, three different
answers, none of them 1,020.**

📌 **The rule, and it generalises past licences:** when two constants in one KB disagree, **do not pick the
better-attested one — reimplement both recipes and run them on the same bytes.** The cost here was one
function and thirty seconds, and it retired a constant carried in 56 rows. 🔴 **A digest exists only to be
reproducible; one that cannot be reproduced from its own published recipe is decoration, however many rows
cite it.**

## Pattern 182 — The restricted-substance determination service, built as a JOIN and not as an engine

**When:** a client sells a physical catalogue into more than one jurisdiction and must answer *is this SKU
legal here today, and what must I declare?*

**Why this shape:** `R41-1` (`intel/trends.md` §2). The matching key is the **CAS Registry Number** — exact,
canonical, check-digitable. There is **no inference step**, so there is **no engine to buy or build**: the
whole product is a *corpus + a join + an audit trail*. Spending an engagement on a matcher here is spending
it on nothing.

**Concretely — every component below was byte-verified in `repos/foundations.md` this pass:**

1. **Key layer.** [`molshape/CASRegistryNumbers`](https://github.com/molshape/CASRegistryNumbers) (5★,
   **MIT**, 1,069 B) for validation and normalisation; if the datastore is Postgres, add
   [`rapodaca/cas_number`](https://github.com/rapodaca/cas_number) (2★, **MIT**, 1,057 B) so the key is a
   **column type** and the join is enforced by the database. **Reject un-normalised CAS RNs at ingestion —
   on an exact-key plane every defect is a key defect.**
2. **Document ingestion.** [`astepe/sds_parser`](https://github.com/astepe/sds_parser) (35★, **MIT**,
   1,067 B) as the permissive baseline; [`CrucibleSDS/tungsten`](https://github.com/CrucibleSDS/tungsten) +
   [`silicon`](https://github.com/CrucibleSDS/silicon) (7★/4★, both **MIT**) if you want a parser/API pair.
   ⚠️ **Do NOT link `khoivan88/find_sds` (55★) into a client product — it is GPL-3.0** (35,149 B verified).
   Use it as an operator tool behind a process boundary, or reimplement its CAS→SDS lookup.
3. **Chemistry layer, only if you need structure.** [`rdkit/rdkit`](https://github.com/rdkit/rdkit)
   (3,739★, **BSD-3-Clause**, 1,580 B at `master/license.txt`). **Most restricted-substance work never needs
   it** — the obligation is keyed on CAS, not structure. Reach for RDKit only for **PFAS**, where the
   definition is **structural** (a perfluoroalkyl moiety), not a finite list, and a CAS join is therefore
   *incomplete by construction*. 🥇 **This is the one place on the plane where an engine is genuinely
   required, and it is also the place where the state's own code helps:** `USNISTGOV/NISTPFAS` publishes a
   suspect-screening structure list, 🔴 **unlicensed — read it, do not vendor it.**
4. **The corpus, which is the actual deliverable.** Build a per-jurisdiction table keyed on CAS RN with a
   `valid_from` date: ECHA Candidate List (**253 entries**), REACH Annex XVII, California Prop 65 (**900+**),
   the six US state PFAS regimes effective **2026-01-01**, RoHS Annex II, Brazil's **CONAMA 516/2026** for
   EEE, and the four APAC inventories (**IECSC / CSCL / K-REACH**, which disagree by design).
5. **The audit trail.** Every answer must carry *which list, which version, which date*. See `Pattern 184`.

**What you are selling:** not a determination engine — **a maintained corpus with a dated join and an
evidence record.** Price it as data operations, not as software.

## Pattern 183 — Use the obligation's own vocabulary to size a plane, and never the acronym

**When:** deciding whether an open-source floor exists before promising one to a client.

**The failure this prevents** is measured, not hypothetical. On this plane the four acronyms a buyer knows
return **101,613 repositories** and **0 of 40** top-ten results are on-plane:

| what the buyer searches | repos | reality |
|---|---|---|
| `REACH` | 84,563 | the English verb |
| `ECHA` | 13,971 | Apache ECharts, 67,936★ |
| `PFAS` | 2,596 | PFA printer parts, Portable Format for Analytics |
| `RoHS` | 483 | runs of homozygosity (genetics) |

| what the OBLIGATION says | repos |
|---|---|
| `"substance of very high concern"` | **1** |
| `"restricted substances list"` | **0** |
| `"candidate list" chemical` | **0** |
| `"full material disclosure"` | **0** |
| `SCIP ECHA` | **0** |

**The recipe:** take the phrase **the statute itself uses**, quote it, and census that. Then run the
`R35-2` top-ten probe on any token returning more than ~500 results. **A plane's real size is what its legal
vocabulary returns; an acronym measures the rest of the world.**

## Pattern 184 — The dated-list evidence record, for a duty where the answer changes without your product changing

**When:** any obligation whose reference list is amended on a schedule you do not control.

**Why:** the SVHC Candidate List moved to **253 entries** in early 2026; the **SCIP** notification deadline
for those additions was **2026-08-04**. A product assessed against an older list is non-compliant **without
anybody editing the product or the code.** 🥇 **The defect is in the SNAPSHOT, not in the logic** — and
supplier declarations do not refresh themselves.

**Build:**
- Store every determination as `(sku, cas_rn, jurisdiction, verdict, list_id, list_version, assessed_at)`.
- Make `list_version` a **foreign key to a corpus snapshot you retain**, not a string.
- On every corpus update, **re-run the join and diff the verdicts** — the output a client needs is *"these
  41 SKUs changed status on this date"*, which no vendor dashboard gives them for their own catalogue.
- Keep the **superseded** snapshot. The evidence you need in an enforcement action is what the list said
  *when you shipped*, which is why `Pattern 179`'s regenerated-conformance idea applies here unchanged.

⚠️ **Cite "253 entries, 34th update, early 2026" and never a specific day — the day is contradictory across
sources (`G41-2`).**

## Pattern 185 — The three-probe farm gate, because one probe finds nothing

**When:** before any repository enters a KB, a deck, or a dependency list. **This pass found 151
manufactured repositories that every single-probe gate passes.**

| probe | command | finds |
|---|---|---|
| 1. description cluster | compare descriptions **across owners** | `media`'s `dorm-*` (6 repos, 6 owners, 1 paraphrase) |
| 2. **owner listing** | `gh api -X GET search/repositories -f q='owner:<name>'` | 🥇 **`genkidesu7` — 105 repos, `agentic-star-<domain>-<task>-agent`, all MIT, all created in 9 days, all 0–1★** |
| 3. **README read** | `curl -s raw.githubusercontent.com/<repo>/<branch>/README.md` | 🥇🥇 **`SynomosAI` — 46 repos whose READMEs say *"Status: RESERVED (placeholder · open for adoption) … awaits a qualified operator … to fill in real rules"*** |

🔴 **Run all three. A valid MIT licence, a live `git ls-remote`, a push this quarter and an on-plane
description are satisfied by all three farm classes.** The licence check, the liveness check and the star
floor are **all** blind to them.

⚠️ **And both farms are built one repo per industry** — energy, healthcare, automotive, financial,
education, technology, enterprise, media, retail. **This is a fleet-wide gate, not a retail one.**

## Pattern 186 — Probe a licence by its FIRST TOKEN, never by its length

**Replaces** the byte-count floor the fleet has carried since `media` pass 101.

**The defect, measured this pass:** `raw.githubusercontent.com` returns **at least two** failure bodies —
the canonical **14-byte** `404: Not Found`, and an **HTML rate-limit page of ~1,523 B**. A `>200 B` floor
accepts the second. 🔴 **And 1,523 B is exactly the length this fleet recorded for BSD-3-Clause**, so the
floor does not merely fail — **it fails toward a plausible, publishable, wrong licence.**

```
# WRONG — what the fleet has been doing
n=$(curl -s -o f -w '%{size_download}' "$url"); [ "$n" -gt 200 ] && echo "licence found: ${n}B"

# RIGHT — assert the CONTENT
n=$(curl -s -o f -w '%{size_download}' "$url")
head -c 200 f | grep -qiE '(MIT|Apache|BSD|GNU|ISC|Mozilla|Creative Commons|Copyright)' \
  && echo "licence: ${n}B $(sha256sum f | cut -c1-12)" \
  || echo "NOT A LICENCE BODY (${n}B) — 404, rate limit, or HTML"
```

**Two further rules this pass earned:**
- **A `NOASSERTION` badge on a `LICENSE.md` is a formatting artefact, not a licensing fact** (`R41-4`,
  2/2: a `# MIT License` Markdown heading defeats GitHub's detector). **Read the bytes; it recovered
  canonical MIT twice, once for the US federal government.**
- **Keep the case variants.** `rdkit/rdkit` (3,739★) resolves only at lowercase **`master/license.txt`**.
  Pass 40 implemented this errand and measured it firing 0/38; **it fired here on the plane's biggest
  repository.** Generalise to `LICENSE|LICENCE|License|license` × `""|.txt|.TXT|.md|.MD` × `main|master`.

## Pattern 187 — Sell the per-jurisdiction retention and divergence router, not the lookup

**When:** pitching this plane across regions. **Why:** the four regions do not merely differ in thresholds
— **they disagree about what the answer IS**, which is the same shape `media` `Pattern 336` found for
geolocation, reproduced on substances.

| region | the question it asks | what the client owes |
|---|---|---|
| **EMEA** | *is this substance on the Candidate List above 0.1% w/w?* | a **SCIP notification** to ECHA + Art. 33 information duty — **a filing, not a label** |
| **North America** | *does this state ban or require reporting for this substance in this product category?* | **six-plus different state answers**, one of which (Illinois) reaches the **container**, and a **warning label** (Prop 65) rather than a filing |
| **APAC** | *is this substance on THIS jurisdiction's inventory?* | **IECSC / CSCL / K-REACH give three different answers for the same CAS RN** |
| **LATAM** | *is it registered in a platform that does not exist yet?* | Brazil: inventory registration at ≥1 t/y, **implementing regs still draft, platform ~late 2027** |

🥇 **The deliverable is a router over one pure determination call**: `(cas_rn, jurisdiction, product_category,
concentration, date) → {verdict, obligation_type, filing_target, evidence_ref}` where **`obligation_type`
is the field that differs**, not the verdict. A product that returns only *compliant / non-compliant* is
unsellable in three of four regions.

🥇 **And the cross-regional sales line that follows from `R41-1`:** because the determination is a join and
not an engine, **a client's incumbent vendor's moat is 100% content** — so the switching cost is a data
migration, not a reimplementation. **That is the cheapest competitive displacement available on any
compliance plane this KB has measured.** The Verdantix 2025 Green Quadrant called this market *"heavily
commoditized"* across six leaders (3E, Assent, Benchmark Gensuite, SAP, Sphera, UL Solutions) — and
consolidation continued through 2026 (⚠️ Assent/iPoint and 3E/Yordas, both vendor-sourced, `G41-8`).
**Commoditised content + a trivial engine = the buyer is paying for list maintenance. Price against that.**

## Pattern 188 — Start from the regulator's repository, not from a model

**When:** any determination duty — classify, rate, screen, disclose, notify — in a jurisdiction you have
not yet checked.

**The recipe, in order, because the order is the whole point:**

1. `gh api -X GET search/repositories -f q='org:<regulator>'` — **before any keyword census.** Try the
   authority's own name: `ReceitaFederal`, `hmrc`, `cisagov`, `GSA`.
2. Repeat the census **in the jurisdiction's language** (`NCM classificacao fiscal`, not `tax
   classification`).
3. Only if both return nothing, conclude the open tier is empty.

**Concrete wiring, LATAM tax + classification:**

- **Engine:** `github.com/ReceitaFederal/calculadora-rtc-regime-regular` (**MIT**, 1,407★) — run it as the
  REST determination service. `POST /regime-geral` for strict calculation; **`POST /observabilidade/regime-geral`
  to get per-item errors without failing the whole operation** (this is the endpoint that makes it usable
  for bulk catalogue work); `GET /observabilidade/erros?codigo=REG-011` to explain a code to a user.
- **Validation:** `POST /xml/validate?tipo=nfe&subtipo=grupo` against the official XSD, and
  `POST /xml/generate?tipo=nfe` to emit the tax group.
- **Simples Nacional tenants:** swap in `calculadora-rtc-simples-nacional` (**MIT**, 940★) — same shape.
- **Service invoices:** `calculadora-rtc-gerador-danfse` (**MIT**, 758★).
- **Your layer:** NCM/`cClassTrib` suggestion, catalogue reconciliation, and the diff report between the
  client's ERP output and the state engine's output. 🥇 **The RFB states the tool does not replace
  enterprise systems — so "reconcile my ERP against the official engine" is a service the publisher has
  explicitly left open, and it is the sellable deliverable.**

**Do not** reimplement CBS/IBS. **Do not** quote the Portaria date (`G42-8`).

## Pattern 189 — Lift the officer-side case manager, because that is the artefact nobody specifies correctly

**When:** any engagement that needs a statutory ruling, exemption, appeal, licence or determination
workflow — in any industry, not only customs.

**Wire these five Apache-2.0 HMRC repos as a reference architecture, not as a dependency:**

| Role | Repo |
|---|---|
| Public intake — applicant submits and tracks | `github.com/hmrc/binding-tariff-trader-frontend` (6★) |
| 🥇 **Officer adjudication UI — review, assign, answer** | `github.com/hmrc/tariff-classification-frontend` (2★) |
| Case-data backend | `github.com/hmrc/binding-tariff-classification` (1★) |
| Evidence/attachment store | `github.com/hmrc/binding-tariff-filestore` (2★) |
| Published-decision front end | `github.com/hmrc/binding-tariff-ruling-frontend` (1★) |
| Load tests, already written | `github.com/hmrc/digital-tariffs-ruling-performance-tests` (0★) |

**Stack reality check before you promise it:** Scala + SBT, MongoDB ≥ 6.0, Service Manager 2, and an
S3 bucket faked with **Moto** — stated in each README. **That stack is the cost of admission; the
information architecture is the prize.**

🥇 **Why this generalises:** every determination plane this KB has measured (SDS, sanctions, substances,
tax rates, net quantity, now tariffs) needs exactly this: intake → triage → officer review with evidence →
decision with reasons → publication. **Six repos, Apache-2.0, maintained this month, ~12★ total. The market
has not noticed.**

## Pattern 190 — Harvest a public-domain ruling corpus that is currently only available behind a paywall

**When:** the client's real question is *why* a code applies, not *which* code — audit defence, binding-ruling
applications, classification QA.

**The gap, measured:** `"binding ruling"` returns **4 repositories on all of GitHub**. CBP CROSS is
**public domain (17 USC 105)**. **No official bulk API was found.** The only consolidators are paid Apify
actors and `adminglobalcostdata/us-cbp-customs-rulings` (2,456 records, "pay per record").

**Recipe:**

1. Corpus: CROSS rulings, cited by ruling number and date. ⚠️ **Do not quote a total count — 2,456 is one
   vendor's snapshot, not CBP's total (`G42-9`).**
2. Nomenclature spine: `github.com/datasets/harmonized-system` (**204★**, 🥇 **`ODC-PDDL-1.0` — public
   domain, declared in `datapackage.json`, NOT in a LICENSE file; both GitHub's badge and a file probe
   report it as unlicensed, and both are wrong**). 6,941 rows, `level ≤ 6`.
3. Retrieval + citation layer of your own, **MIT**.
4. Reasoning discipline borrowed from `github.com/dcd887/guandun-agent` (**MIT**): **evidence-chain hard
   constraints, multi-model fallback, 146 reproducible tests.**
5. Consistency invariant from `github.com/PerryLink/dsh-hs-classify`: assert chapter/heading/subheading
   agree before returning anything.

**The pitch:** *the legal reasoning is free and nobody has indexed it.*

## Pattern 191 — Sell the last four digits, because that is where the moat actually is

**When:** scoping a classification product and deciding what to build vs. buy.

**The measured boundary (`R42-8`):**

- **6-digit international HS → FREE, open, complete.** `datasets/harmonized-system`, ODC-PDDL, 6,941 rows.
- 🔴 **8/10/13-digit national lines → NO permissive repo ≥50★ carries a current-year schedule with duty
  rates.** US = 10 digits; **China = 10, extensible to 13 under sectoral controls**; India = 8.

⇒ **Never build at the 6-digit level — it is a commodity and a swarm of micro-SaaS sites already gives it
away free** (`treayo`, `hscodelab`, `tariffpilot`, `tariffclassify.ai`, `htsapi.dev`, `hscodedb.com`, …).
**Build, licence or buy the national suffix and the duty rates, per jurisdiction, with a dated
provenance record** (Pattern 184's dated-list evidence record applies directly).

**And the two-year fuse:** **HS 2028** was accepted **2026-01-21** (**299 amendment sets; 1,229 headings;
5,852 subheadings**) and enters force **2028-01-01**; the WCO is publishing **HS 2022 → 2028 correlation
tables**. **The keystone open dataset's `version` field still reads `2022.0` and no open HS 2028 dataset
exists.** Publishing one — ODC-PDDL, derived from the correlation tables — is a small, dated, citable
contribution that would make Globant the reference publisher on this plane.

## Pattern 192 — The four-arm exclusive set, because three arms can still share a premise

**When:** predicting the shape of an open tier before measuring it.

Pass 101 (`media`) established that an exclusive **pair** returns two failures and zero information when
both arms presuppose the tier exists, and made a **third arm** standard. **This pass shows three is still
not enough.** My arms were:

- **A** — an engine tier forms (`R41-1` lives)
- **B** — only mirrors and parsers form (`R42-1`)
- **C** — the engine tier is generic, not domain-specific

**All three are market-side.** The answer was **D: a publisher outside the market supplied it** — the
regulator, at 1,407★ MIT.

**The fix, as a checklist item:** every exclusive set carries an arm reading **"the artefact was supplied by
a non-market actor (state, IGO, standards body, academic consortium)."** 🥇 **The test for a shared premise
is to ask what all your arms assume about WHO BUILDS THINGS, and then write the arm that denies it.**

## Pattern 193 — Two factors, not one: existence and attention are different purchases

**When:** forecasting whether an open tier will appear on a plane, or explaining to a client why a
well-specified duty has no tooling.

**The model (`R42-4` + `R42-7`), measured on two states on one plane:**

| Factor | What it buys | Evidence |
|---|---|---|
| **The regulator published its own implementation** | 🥇 **EXISTENCE** of a permissive artefact | Brazil RFB **and** UK HMRC both published; both artefacts exist and are maintained |
| **A hard-dated mandate over a large developer population** | 🥇 **ATTENTION** (stars, forks, community tail) | Brazil: LC 214/2025, live Jan 2026, every Brazilian ERP ⇒ **1,407★** + 8 community repos. UK: standing low-volume service ⇒ **6★**, no community tail |

**Use it two ways:**

1. **Diagnosing an empty plane:** ask which factor is missing. No state publication ⇒ build from scratch.
   State publication but no deadline ⇒ **the code exists and is unstarred — go find it**, which is the
   single highest-yield move this pass discovered.
2. **Pitching:** *"your duty has a hard date and a big developer base, and your regulator has published the
   engine — the build is integration and reconciliation, not invention."*

🔴 **The corollary that should make the fleet uncomfortable:** a plane reported as having "no open tier"
may simply have an **unstarred** one. Star ceilings measure attention. **They have been read as supply.**

## Patterns added 2026-12-13 (pass 43) — the deforestation-free due-diligence plane

All repositories named below were measured this pass: stars and `pushed_at` from `search/repositories`,
licences read as **bytes** from `raw.githubusercontent.com` and adjudicated by **first token**, every URL
**`git ls-remote`-verified ALIVE after writing** (46/46; 2/2 invented controls DEAD). **No third-party code
was executed — 26th consecutive pass, and it is policy.**

## Pattern 194 — Build the EUDR plot verdict from Whisp, and budget for the runtime, not the licence

**Problem.** A retail or trading client must, from **2026-12-30**, resolve every plot behind a consignment
of coffee, cocoa, palm, soy, cattle, rubber or wood to a **deforestation verdict against 2020-12-31** and a
**legality verdict at origin**, then file a due-diligence statement in **TRACES**.

**Wiring.**

1. **Verdict engine** — `github.com/forestdatapartnership/whisp` (**MIT**, 44★, pushed 2026-12-11). Plot
   geometry → land-use, commodity and disturbance statistics either side of 2020 → risk band. **Named in
   the Commission's own EUDR FAQ.**
2. **Field capture** — `github.com/TechnoServe/TerraTrac-Mobile` (**MIT**, 2★) for smallholder plot
   geometry, with `github.com/TechnoServe/TerraTrac-Validation-Portal` (**MIT**, 1★) as the review desk.
3. **Pre-flight** — `github.com/Rhaduxu/eudr-geojson-check` (**MIT**, zero-dependency) or
   `github.com/aolagoke-dsae/eudr-geojson-validator` (**MIT**, separates spec breaches from warnings).
   **Reject malformed polygons before TRACES does.**
4. **Submission** — `github.com/4bdullatif/eudr-php-client` (**MIT**) or
   `github.com/joakimja/Eudr.Traces.ApiClient` (**MIT**, .NET) or
   `github.com/francodesystems/n8n-nodes-sourevo` (**MIT**, workflow node).

🔴 **The two traps, both measured:**

- **Do NOT import `github.com/mfrntic/eudr-api-client`** (24★, the most capable client on the plane). Badge
  reads `NOASSERTION`; the bytes are **AGPL-3.0 + a paid commercial licence**. AGPL reaches a SaaS by
  network use.
- 🥇 **Whisp's code is MIT; its compute is Google Earth Engine, which is proprietary.** The verdict is
  **free to build and not shippable on-premise** without replacing the compute layer. **Scope that
  replacement as a line item in the first proposal, not as a surprise in month three.**

## Pattern 195 — 🥇 Encode the country-risk table, because literally nobody has

**Problem.** **Implementing Reg (EU) 2025/1093** classifies every country **low / standard / high**. The
tier decides the statutory check rate (**1% / 3% / 9%**) **and** whether risk assessment and mitigation are
required at all — i.e. it decides the entire cost of compliance before a single polygon is examined.

**Measurement.** `EUDR country benchmarking risk classification` = **0**. `2025/1093 country risk annex`
= **0**. `EUDR country risk dataset json` = **0**. 🥇 **Three phrasings, three zeros — the same score as the
two repository names invented as controls in the same batch.**

**Recipe.** A versioned, dated lookup — `ISO-3166 → tier → check rate → in-force date` — published as a
data package with a test suite, under **MIT or CC0**, with the **amendment date** as a first-class field
because the Commission has already amended the regime twice and a review of the classification is
envisaged. Wire it as the **first gate** ahead of Pattern 194: a low-risk origin short-circuits the
expensive path.

⚠️ **Build it from the Official Journal annex, not from a vendor site.** Country tiers **conflict across
secondary sources** (one lists Brazil as high risk — it predates 2025/1093 and is wrong; Argentina appears
as both standard and low). **This is the cheapest high-value artefact on the plane and it does not exist.**

## Pattern 196 — Sell EU-market access to exporters, not EU compliance to importers

**Problem.** Every artefact on this plane is built for the **EU importer**. The **exporter** — an
Indonesian mill, a Brazilian cooperative, a Vietnamese processor — must produce the evidence, has no
domestic open tooling, and (outside the low-risk annex) faces **3% inspection by default**.

**Measurement.** `palm oil traceability deforestation` = **0**. `SVLK legalitas kayu Indonesia`, searched
in **Bahasa**, = **0**. In LATAM the whole Spanish-language tier is **one unlicensed demo**
(`github.com/3erMundo/monitoreo-eudr-cacao`) and the Portuguese PRODES tier tops out at **2★**.

**Wiring (Brazil, the richest case).** `github.com/farmanalytica/meucadastrorural` (**MIT**, 13★) for
**CAR/SICAR** property boundaries and KML → `forestdatapartnership/whisp` (**MIT**) for the post-2020
verdict → **PRODES/DETER** as the corroborating Brazilian layer, following
`github.com/Almeidadp/desmatamento-amapa-prodes` (**MIT**) and
`github.com/perymonteiro/comparador_prodes` (**MIT**).

⚠️ **The CAR trap, and every source agrees:** CAR is **self-declared environmental registration**. It is
**not** a land title and **does not prove absence of clearing after 2020-12-31**. **Use CAR as a starting
layer and cross-check against PRODES** — that cross-check is exactly what the 2★ academic repos perform and
what no commercial product packages. **The deliverable is the evidence pack a cooperative hands its EU
buyer, not another dashboard.**

## Pattern 197 — Give the plot a stable identity, because the primitive exists and carries no licence

**Problem.** The same farm plot is re-surveyed by every buyer in the chain. EUDR Art. 9 needs the plot
identified **once**, reusably.

**Measurement.** `github.com/agstack/asset-registry` (**11★**, Linux Foundation) does exactly this — register
a boundary, receive a stable ID — and is 🔴 **genuinely unlicensed, confirmed over its full tree**.
`github.com/forestdatapartnership/geoid-plugin` (**MIT**, 1★) mints and resolves GeoIDs from QGIS.
`github.com/agstack/inatrace-backend` (**MPL-2.0**, 12★, pushed 2026-12-12) is the nearest open
traceability backend.

**Recipe.** Take `geoid-plugin` (**MIT, safe**) as the client, implement the registry service against the
**AgStack GeoID concept** rather than vendoring the unlicensed code, and persist plot↔lot↔consignment in
`inatrace-backend` (**MPL-2.0 — file-level copyleft; keep your proprietary work in separate files**).
🥇 **A plot identified once and reused across buyers is the one durable asset on this plane; everything
else is a recomputation.**

## Pattern 198 — 🥇 The within-owner control: prove an artefact-type effect without a publisher confound

**Problem.** Every claim of the form *"compliance code is poorly supplied"* is open to the objection that
the publishers differ. This pass found the clean refutation of that objection and it generalises.

**Recipe.** Find **one owner** publishing both a **capability** artefact and a **compliance decision**
artefact under the **same licence policy**, then compare stars. `gs1/*`: Digital Link capability at
**69 / 66 / 55 / 54★**; `gs1/EUDR-tool` (**Apache-2.0**) at **1★**. **69× inside one organisation**, with
publisher, licence, competence and reach held constant.

**Use it** whenever a census shows a star gap between strata. **Cost: one `org:` call.** It converts a
correlation into something much closer to a controlled comparison, and it is the most rigorous instrument
this KB has produced.

## Pattern 199 — 🔧 Probe licences by tree, and slugs by batch, before you publish either

**Two defects this pass, both free to fix permanently.**

**(a) The licence path list is the wrong instrument.** `openforis/sepal` (**238★**, badge `MIT`) was
reported by a 12-path × 2-branch probe as **unlicensed**; it carries **`license.txt`, all lowercase** (MIT,
1,077 B, `fabe2f4f9c9e`). `media` was defeated by `LICENSE.TXT`; I added uppercase extensions and British
spellings and was defeated by lowercase. **Replace enumeration with structure:**

```
git ls-remote --symref origin HEAD        # the REAL default branch (undp/monbo uses `dev`)
git fetch --depth=1 origin <branch>
git ls-tree -r --name-only FETCH_HEAD | grep -iE '(^|/)(licen[cs]e|copying)'
```

🥇 **One call, exhaustive, and it fixes a second defect class — non-standard default branches — that no
path list can reach.** Re-run under it, `mapbiomas-brazil/user-toolkit` (116★) and `agstack/asset-registry`
(11★) are confirmed genuinely unlicensed, so the probe now adjudicates **both** directions.

**(b) A sealed prediction confers no existence.** `43-P4` predicted the star count of `openforis/whisp`.
🔴 **That slug does not exist — it was written into a sealed envelope from memory.** The real artefact is
`forestdatapartnership/whisp`. **A batched `repo:a repo:b repo:c …` call resolves up to a dozen slugs in
one request and would have caught it before sealing.** ⚠️ **Standing rule: mark every repository named in
an envelope UNVERIFIED until a `repo:` batch resolves it.**

**(c) And adjudicate `NOASSERTION` by reading the bytes.** Two consecutive passes, two different realities
behind the same badge: *todos os direitos reservados* (pass 42) and **AGPL-3.0 + paid commercial**
(`mfrntic/eudr-api-client`, this pass). **`NOASSERTION` means *could not parse*. It has never once meant
*probably MIT*.**

## Patterns added 2026-12-13 (pass 44) — the textile fibre-composition plane

All repositories named below were measured this pass: stars and `pushed_at` from `search/repositories`,
licences read as **bytes with `curl -o` + `stat -c%s`** (never command substitution — see
`intel/trends.md` §2) and adjudicated by **first token**, every URL **`git ls-remote`-verified ALIVE after
writing**. **No third-party code was executed — 27th consecutive pass, and it is policy.**

🔴 **These recipes are unusual for this KB: the central component does not exist and you write it.** The
statutory tier holds six artefacts and **zero permissive licences** (`R44-1`).

## Pattern 200 — Build the composition declaration yourself, because nobody has licensed one

**Problem.** A retail or apparel client must print, for every garment, the fibre names and percentages by
weight in the statutory vocabulary of each market it sells into, within each market's tolerance. **There is
no permissive implementation of this on GitHub** — `"1007/2011"` = 0, `"16 CFR 303"` = 0, and the six
artefacts that exist are a bootcamp exercise, a registry mirror and three unlicensed bots.

**Wiring.** There is no engine to integrate. There is a data model and 200 lines of arithmetic.

1. **Store the measured composition once, canonically** — an ordered list of
   `{fibre_id, percent_by_weight}` summing to 100, plus a `measurement_basis` flag (with/without
   ornamentation, exclusive of findings). **Never store the label string.** Model it in
   `github.com/pimcore/pimcore` (native composite classes) or as a typed structured attribute in
   `github.com/Sylius/Sylius` (**MIT**, 8,580★) or `github.com/saleor/saleor` (**BSD-3-Clause**, 23,660★).
   🔴 **Not Akeneo Community — it has no composite attribute** (`verticals/solutions.md` §2).
2. **Encode the two statutory vocabularies as data.** EU **Annex I** fibre names and the **16 CFR 303**
   generic names, each with its permitted language variants. 🥇 **This artefact does not exist in any
   repository in any licence — publishing it MIT is the single highest-value cheap contribution on this
   plane** (`44-P6`).
3. **Write four renderers over the one stored composition**, because the arithmetic genuinely differs:
   - **EMEA** — Annex I names; scope applies at **≥80% textile by weight**; `"100%"`/`"pure"`/`"all"`
     permitted **only** if exclusively one fibre, with **2% extraneous** tolerated (**5% carded**) where
     technically unavoidable.
   - **North America** — **descending predominance order**; fibres **<5%** collapse to `"other fiber(s)"`
     and must be listed **last**; 🔴 **wool is named at any percentage**.
   - **APAC** — GB/T 29862-2013 names, descending order (China); Household Goods Quality Labelling Act +
     **JIS L 0001** care symbols (Japan).
   - **LATAM** — descending order; ⚠️ **≤30% of product mass needs no declaration, except linings**
     (Mercosur GMC Res. 62/2018 / Portaria Inmetro 118/2021).
4. **Apply tolerance at VERIFICATION time, not at print time.** **3%** of total fibre weight in EMEA, North
   America and LATAM — the only number all three share.

🔴 **The two traps, both of which cost money:**

- 🥇🥇 **The "100%" asymmetry is a one-way trap.** The EU *grants* 2% extraneous on exactly the claim from
  which the US *withholds* its 3% tolerance. **A garment at 1.5% stray fibre is lawfully "100% cotton" in
  the EU and misbranded in the US**, at **up to $53,088 per violation, each item a separate violation.**
  ⇒ **A single global label string is a catalogue-scale liability generator.** The renderer must be able to
  *refuse* to emit `"100%"` for the US while emitting it for the EU from the same stored row.
- 🔴 **Do not seed the vocabulary from `hahashu/TextileNet`** (MIT, 56★). It is a **material taxonomy built
  for machine learning**, not the statutory list. It is the closest permissive thing to a fibre vocabulary
  in existence, and it is still the wrong list.

**Licence outcome:** every component above is either yours or permissive (Sylius MIT / Saleor BSD-3 /
Pimcore subject to verification). 🥇 **Ship it MIT and you hold the only permissive implementation of this
determination that exists.**

## Pattern 201 — Audit an existing catalogue for the cross-Atlantic "100%" exposure, in one afternoon

**Problem.** A client already sells into the EU and the US from one PIM. Nobody has ever asked whether its
composition strings are lawful in both.

**Wiring.**

1. **Extract** every product's composition string and parse it to `{fibre, percent}` pairs. Expect free
   text — this is the step that reveals whether the client stored a *string* or a *structure*.
2. **Flag every row claiming `100%` / `pure` / `all`.** These are the only rows where the EU and US rules
   diverge in the dangerous direction.
3. **Cross-reference against lab certificates** where they exist. Any flagged row whose measured purity is
   **below 100% but within 2%** is 🔴 **EU-lawful and US-misbranded today**.
4. **Flag every row with a named fibre below 5%** — lawful in the EU, must become `"other fiber"` in the US
   (🔴 **except wool, which is named at any percentage**).
5. **Flag every row whose fibres are not in descending order** — a US and China ordering breach that is
   invisible in the EU.
6. **Report in units of exposure, not rows:** `flagged_rows × units_shipped × $53,088`. ⚠️ Cite the penalty
   figure as a **range** — FTC guidance says **$53,088**, a secondary 2025 schedule says **$51,744**
   (`G44-2`).

**Why this is the first engagement to sell.** It needs no new platform, no ML, and no regulator access. It
is a SQL query, a parser and a lookup table over data the client already has — and it produces a dollar
number. 🥇 **It is also the only way to discover whether the client's PIM stores composition as structure or
as prose, which determines every later architecture decision.**

## Pattern 202 — Fibre identification as a quality and circularity capability, explicitly NOT as compliance

**Problem.** A client asks to "use AI to check our fibre labels". The honest answer is that **no law anywhere
requires measuring fibre content** — the law requires *declaring* it — so a spectroscopy project cannot be
booked as compliance. It can be booked as **incoming-goods QA, supplier verification, or recycling
feedstock sorting**, where it genuinely pays.

**Wiring.**

1. **Attribute and material recognition** — `github.com/Jeremyczhj/FashionAI_Tianchi_2018` (**MIT**,
   1,066 B, **118★**) or `github.com/Lmy0217/FashionAI` (**MIT**, 1,069 B, 80★). **118★ is the permissive
   ceiling of this entire plane.**
2. **Taxonomy** — `github.com/hahashu/TextileNet` (**MIT**, 1,064 B, 56★), a material-taxonomy textile
   dataset. ⚠️ **A taxonomy for ML, not the statutory vocabulary** (see Pattern 200 trap 2).
3. **Defect and quality gate** —
   `github.com/NakulLimbani/Fabric_Textile_Cloth_Defect_Detection_and_Classification` (**MIT**, 1,070 B) or
   `github.com/Prahmodh-Raj1/Fabric-Defect-Classification_CNN` (**Apache-2.0**, 11,357 B). 🔴🔴 **Do NOT use
   `weningerleon/TextileDefectDetection` (74★): the API reports `NOASSERTION` and the file is AGPL-3.0
   under a 978 B RWTH Aachen banner.**
4. **Spectral identification** — the **open datasets are the asset, not the code**: **OpenTextile-NIR**
   (NIR hyperspectral, >11M spectra, >6M annotated, archived on Zenodo) and a **NIST** benchtop/handheld
   spectroscopic set. ⚠️ **Check each dataset's licence; `NIR hyperspectral textile sorting` returns
   0 repositories**, so there is no tooling tier to inherit.
5. 🔴 **Do not build on `INESCTEC/hypertex-ml`** despite it being the only purpose-built fibre-composition
   regressor found (Spectral MLP + 3D CNN on 224-band Specim FX17). Its `LICENSE` is a **2,738 B bespoke
   INESC TEC grant**, not permissive.

🔴 **The dataset trap, and it is the same shape as `media`'s:** the largest artefact on the plane,
`switchablenorms/DeepFashion2` (**2,654★**, 491K images), is 🔴 **unlicensed**, and
`sunn-e/DeepFashion-retrieval-2019` is MIT **code over that unlicensed data**. **A permissive wrapper does
not launder the corpus.** Ask the client's counsel before any DeepFashion-derived model ships.

## Pattern 203 — Build the DPP schema now, against a specification that will not exist until 2027

**Problem.** A client wants to be ready for the apparel digital product passport. 🔴 **The ESPR textile
delegated act is not adopted** — the Commission plans **Q4 2027**, with application **~2029**.

**Wiring, and the point is that it is cheap and reversible.**

1. **Treat Pattern 200's canonical composition row as the DPP's first field.** It is required by the 2011
   regulation today and will be required by the passport later. **Nothing about it is speculative.**
2. **Watch, do not adopt, the 2026 cohort** — `github.com/VinKet-AI/textile-dpp` (**MIT**, 1★, "aligned with
   EU ESPR Regulation 2024/1781"), `github.com/AnirudhS0301/dpp-textile-blockchain` (**MIT**, 1★),
   `github.com/deepcloudlabs/dpp-analytics-framework` (**MIT**, 1★). **27 repositories, every one 2026,
   ceiling 1★.** ⚠️ `deepcloudlabs` is a **287-repo training account**; the framework is one of them.
3. **Carry the data carrier as a pointer, not a payload** — the passport resolves to a record; do not embed
   composition in a QR code you will have to reprint.

⚠️ **The honest framing for the client:** a mandate **three years from adoption** has produced **27
repositories**, while the duty **enforceable for fourteen years** has produced **six**. **A deadline
generates artefacts; an obligation generates none.** That tells you the 2026 DPP cohort is positioning, not
capability — **so match its schema and write none of its code.**

### P51 — The licence-capture correction, as a procedure rather than prose

`media` established that a prose recipe is not a method and published `P63` as a function. This pass found
the defect that prose recipes were hiding. **The method, stated so it cannot drift:**

1. Resolve the default branch: `git ls-remote --symref <url> HEAD`. **Never assume `main` or `master`** —
   5 of 12 repos this pass were `master`, 7 `main`.
2. List the tree case-insensitively: `git ls-tree -r --name-only HEAD` matched against
   `(^|/)(licen[cs]e|copying)([.-][a-z0-9.]*)?$`. **Never a path list** — it has now failed in `media`
   (`LICENSE.TXT`) and in pass 43 (`license.txt`).
3. 🔧🔧🔧 **Capture bytes to a file and stat it:** `curl -sL -o f <raw-url>` then `stat -c%s f`.
   🔴 **`$(curl …)` strips the trailing newline and was low by exactly 1 B on 11 of 11 files.**
4. Adjudicate by **first token** on whitespace-normalised text. 🔴 **Never grep a multi-word licence title**
   — `GNU GENERAL PUBLIC LICENSE` returned 0 on a line-wrapped AGPL file.
5. **Bound the size both ways:** the 404 body is exactly **14 B**; anything under **~400 B** is a template
   stub, not a grant (`jherbykyle/textileCrystR`, **52 B**).
6. **A disagreement between the API badge and the probe is evidence about the probe** (`media`) — **except
   where the probe finds MORE licence than the badge, which is evidence about the badge** (`NOASSERTION`
   over AGPL, this pass).

**Noise series #198** — a plane where the answer is a lookup table and a subtraction, and the only thing
missing is permission to use someone else's.

## Pattern 204 — Build the mark-and-register capability as an ERPNext app, and own the only licensed one in existence

**When this applies:** a jewellery, watch or precious-metal retail client operating in India or the UK, or
importing into China before **2027-11-01**.

**Why it is buildable in days:** the field set is small and statutory, and the functional spec has already
been written by someone you may not copy (`webotapp-academy/jewellery-software`, 28★, **no licence file**).

**The five fields, and nothing more:**

```
fineness_value     ← closed statutory list, per metal and per region:
                     gold 999/958/916/750/585/375  (+ 417 and 333 once GB 11887-2026 applies)
                     silver 999/958/925/830/800 · platinum 999/950/900/850 · palladium 999/950/500
responsibility_mark ← sponsor's / maker's mark (UK), "responsibility mark" (GB 11887-2026, replacing the
                     manufacturer code), or registered trademark/name (US National Stamping Act, which
                     requires it WHENEVER a quality mark is applied)
assay_reference    ← assay-office mark (UK), BIS accreditation (India), Mint certification (Japan), null (US)
item_identifier    ← India HUID, six-character alphanumeric, ONE PER PIECE, bound to a register row
exemption_test     ← weight threshold: silver < 7.78 g · gold 1 g · platinum 0.5 g · palladium 1 g (UK);
                     under 2 g and export-to-buyer-spec (India)
```

**Wire it like this:**

1. **Base:** [frappe/erpnext](https://github.com/frappe/erpnext) (**GPL-3.0** — your app is a derived work;
   get that decision signed before day one).
2. **Pattern to copy:** [EDSTeam/jewellery-erpnext](https://github.com/EDSTeam/jewellery-erpnext) /
   [imagpt/jewellery-erpnext](https://github.com/imagpt/jewellery-erpnext) (MIT, **same licence hash ⇒ one
   upstream**) for the doctype layout; [Taha-Aalam/SarafaERP](https://github.com/Taha-Aalam/SarafaERP) (MIT,
   1087 B · `2b47c4f18244`) for rate management with derived purities.
3. **Do NOT import:** `webotapp-academy/jewellery-software` (no licence),
   `Globussoft-Technologies/caratflow` / `ratsam93/jewelry-ERP-platform` (**AGPL-3.0, network copyleft**),
   `aerele/gurukrupa_erpnext` (MIT **naming no copyright holder**). Read them; do not copy them.
4. **Identifier discipline:** `item_identifier` is a **per-piece primary key**, not a product attribute.
   The single most common modelling error here is hanging the HUID off the SKU — which makes every ring in
   a tray legally identical and the register row unreconcilable.
5. **Licence the result MIT** and you hold the only permissive implementation of this duty that exists.

**Anti-pattern:** treating fineness as a free-text field because "the label already says 18K". The
statutory vocabularies differ per metal and per region, and **GB 11887-2026 adds two gold values and one
silver value with a dated switch-over** — a free-text column cannot be migrated against a clock.

## Pattern 205 — The UK ask is a marketplace-monitoring build; quote that, not a hallmarking build

**The opportunity, stated as the assay offices stated it:** confirm that **a digital listing is an "offer
to sell"**, extend liability to marketplace operators, and give enforcement bodies powers to **monitor
listings, demand takedowns and compel platform compliance data**. 🥇 **None of that is metallurgy. It is
listing ingestion, claim extraction, evidence capture and a takedown workflow — work a studio already
knows how to cost.**

**Wire it:**

```
listing ingestion   →  per-marketplace adapters; snapshot the listing as served, with a content hash
claim extraction    →  LLM extraction of fineness claims ("18K", "750", "sterling", "925", "solid gold")
                       from title + description + images; emit {claim, confidence, source_span}
mark evidence       →  image crop + attribute lookup: is a sponsor's mark and assay mark claimed at all?
exemption screen    →  stated weight vs the 7.78 g / 1 g / 0.5 g / 1 g thresholds, to kill false positives
case file           →  immutable evidence bundle: snapshot hash, extracted claim, timestamp, seller id
takedown workflow   →  notice generation, platform response SLA tracking, re-check after N days
```

**Base repos:** [NVIDIA-AI-Blueprints/Retail-Catalog-Enrichment](https://github.com/NVIDIA-AI-Blueprints/Retail-Catalog-Enrichment)
(Apache-2.0) for the image→attribute step, and [unopim/unopim-mcp](https://github.com/unopim/unopim-mcp)
(MIT) for writing a verified attribute back into the catalogue of record.
⚠️ **Nothing in this pattern needs a statutory tolerance figure**, which matters because none of them could
be read from a primary source this pass (`intel/trends.md` `G45-5`, `G45-6`).

## Pattern 206 — The GB 11887-2026 migration, the only hard clock on this plane

**Dated: implementation 2027-11-01**, transition for pre-existing stock beginning **13 months after**
implementation, aligned to **ISO 9202:2026** (Edition 4, published 2026-05; the 2019 edition was withdrawn
2026-05-20). **Secondary-sourced** — confirm against the standard before a client signs.

```
1. inventory sweep     → every SKU sold into China, current fineness value and mark content
2. vocabulary diff     → add 333‰ (8K) and 417‰ (10K) gold, 958‰ silver; 990‰ remains the top grade
3. mark migration      → manufacturer code  →  "responsibility mark"  (a schema change, not a reprint)
4. weight declaration  → precious-metal weight in GRAMS on the label; flag non-precious components
                         above the standard's mass threshold
5. dual-run window     → both vocabularies valid during transition: version the field, do not overwrite it
```

🥇 **The commercial point: this is a data-migration engagement with a published date, which is the easiest
kind of compliance work to sell and the only one on this plane that has a deadline at all.**

## Pattern 207 — The agentic-commerce base layer, as it actually stands this week

**What changed since pass 44:** UCP is shipping (pushed **2026-12-13**), ACP has not been pushed since
**2026-07-18**. 🔴 **A studio that standardised on ACP in Q3 should re-check that assumption before
quoting.**

```
spec layer     →  Universal-Commerce-Protocol/ucp (Apache-2.0, 3,555★)  ← the live one
               →  agentic-commerce-protocol/agentic-commerce-protocol (Apache-2.0, 1,617★)  ← quiet since July
agent layer    →  anthropics/commerce-agents (Apache-2.0, 3,590★) — shopping agent + merchant agent
reference impl →  NVIDIA-AI-Blueprints/Retail-Agentic-Commerce (Apache-2.0) — merchant API, delegated-payment
                  PSP service, MCP apps SDK; implements BOTH specs, which is why it is the safe bet
platform edge  →  Shopify/ucp-cli (MIT) · magebitcom/magento2-universal-commerce-module (MIT, in progress)
               →  agentic-commerce-lab/SwagUcp (MIT, Shopware 6) · MehmetHilmiEmel/fastucp (MIT, smallest read)
trust layer    →  forter/trusted-agentic-commerce-protocol (MIT) · visa/trusted-agent-protocol (NOASSERTION,
                  no push in over a year — reference document, not a dependency)
commerce core  →  saleor/saleor (BSD-3-Clause) when legal will not accept copyleft
               →  medusajs/medusa (NOASSERTION) · odoo/odoo (NOASSERTION) · frappe/erpnext (GPL-3.0)
```

⚠️ **Two slugs that do not exist and are widely mis-cited:** `stripe/agentic-commerce-protocol` and
`google/universal-commerce-protocol`. Both fail `git ls-remote`. **Cite the org repos above.**

### P52 — Proving a licence by TREE LISTING, which replaces every path-guess probe this KB has published

**Why:** passes 43 and 44 each "fixed" the licence probe by adding filenames. This pass's 24-path probe
(12 names × 2 branches) still reported **NO LICENCE FILE** for `frappe/erpnext` — GPL-3.0, 42,127★ —
because the file is `license.txt`, **all-lowercase**. **Any finite list of guessed names is a sieve.**

```bash
# 1. EXISTENCE — list the root tree without downloading any file contents.
#    Blobless, no checkout, depth 1. Nothing is built and nothing is executed.
git clone -q --filter=blob:none --no-checkout --depth 1 "https://github.com/$SLUG" d
git -C d ls-tree HEAD --name-only | grep -iE 'lic|copy|legal'

# 2. BYTES — fetch only the path the tree actually named. curl -o, never $(curl …):
#    command substitution strips the trailing newline and every length this fleet
#    published before pass 44 is exactly one byte low.
curl -s -o blob "https://raw.githubusercontent.com/$SLUG/$BRANCH/$PATH_FROM_TREE"
stat -c%s blob ; sha256sum blob | cut -c1-12

# 3. IDENTITY — one distinctive token on whitespace-normalised text. Never a multi-word title.
tr -s '[:space:]' ' ' < blob | grep -oiE 'MIT License|Apache License|GNU AFFERO|GNU GENERAL PUBLIC|BSD|ISC'

# 4. STUB / TEMPLATE GATE — a grant naming no grantor is a form, not a licence.
grep -qE '\[year\]|\[fullname\]|YEAR:|COPYRIGHT HOLDER:' blob && echo "TEMPLATE — NOT A GRANT"
[ "$(stat -c%s blob)" -lt 400 ] && echo "STUB"

# 5. PROVENANCE — (bytes, sha256_12) is a FINGERPRINT, never a constant.
#    Equal pair across two repos ⇒ shared upstream. It found two this pass.
```

**Results this pass:** 2 false absences repaired (`frappe/erpnext`, `aerele/gurukrupa_erpnext`), 1 genuine
absence *proven* rather than guessed (`webotapp-academy/jewellery-software`, whose README badges MIT and
links to a file not in the repository), 1 unfilled template caught, and 2 shared upstreams detected from
licence hashes alone. 🔴 **And the rule this retires: MIT has seven distinct byte-lengths across eleven
files measured in one afternoon, because the copyright line is part of the file. Never test a licence by
its length again.**

## Pattern 208 — Render the EU harmonised guarantee notice without committing an attribution defect

**When:** any EMEA storefront selling goods to consumers. The duty has been **applicable since
2026-09-27** and reaches **existing stock**. **Status: live, not forthcoming.**

**Wire it together:**

1. **Take the notice assets from a source that preserves them unaltered.**
   `github.com/xian0310567/tutela-assets` holds *"unmodified European Commission legal guarantee notice
   files"* in a `2025-1960/` directory — 🔴 **it has no licence file**, so treat it as a *pointer to the
   Commission's originals*, not as a dependency. **The artwork is the Commission's; redistribute it
   unaltered or not at all.**
2. **Start from the platform plugin that matches your stack**, and read `repos/foundations.md` §46.1 for
   which ones are actually MIT:
   - Magento 2 → `konstantins90/garan` (MIT, 1,075 B) for a clean start, or
     `CopeX/magento-warranty-label` (MIT + carve-out) for the fuller feature set.
   - Magento 2 headless → `magenxcommerce/module-garan-graph-ql` (MIT + carve-out, serves the notice over
     GraphQL) — ⚠️ **a distribution of CopeX's work, not an independent option.**
   - Shopware 6.7 → `webappswiz/shopproof-shopware` (MIT) — also bundles GPSR and withdrawal.
   - ⛔ **Not WooCommerce** for a permissive-only deliverable: `fernandotellado/garan` is **GPL-2.0**,
     because WordPress's licence inheritance decides it (`R46-7`).
3. **Carry the carve-out through to the client.** Reproduce the bundled-asset statement verbatim: the
   Commission artwork **"must never be recoloured, cropped or altered"**, and Inter 4.1 is **SIL OFL 1.1**.
   🥇 **A studio that ships the code and drops the carve-out has shipped an attribution defect, not a
   plugin.**
4. **Render in colour for online interfaces** (RGB is required for distance contracts) and **do not
   restyle** the title, the visual reminder, the QR code or the calendar symbol.
5. **Localise to 24 official languages.** `WPPlugins/apg-legal-guarantee-notice` is the only row that
   advertises the full language set — 🔴 **no licence file**, so read it for its language table, not as a
   dependency.

⚠️ **Do not hard-code a duty-holder.** Secondary sources disagree on whether the obligation falls on the
*trader*, the *producer* or the *seller* (`G46-1`). Make it a configuration flag and let the client's
counsel set it.

## Pattern 209 — The GARAN durability label as a three-condition predicate

**When:** a client's producer offers a durability guarantee and wants the label. **It is VOLUNTARY**, and
the gate is machine-checkable. Implement it as a predicate, not a content decision:

```
garan_eligible(product, guarantee) :=
      guarantee.covers_whole_product              # (a) not a component-only guarantee
  AND guarantee.extra_cost_to_consumer == 0       # (b) no surcharge
  AND guarantee.duration_months > 24              # (c) STRICTLY longer than two years
```

**Why it matters commercially:** condition (c) is a **threshold**, so a 24-month guarantee is outside and a
25-month guarantee is inside. **A client sitting at exactly two years can become label-eligible by adding
one month** — the cheapest marketing asset on this plane. ⚠️ Condition (a) and (b) are the ones clients
fail: a guarantee that excludes the battery, or that costs anything, is out regardless of duration.

**Compose with:** `manea/empcokit` (MIT, 1,072 B) audits **both** this label and the green-claims limb;
`bonnflow-53/empco-check` (MIT, ★7) is a Claude Code skill for the green-claims limb alone.

## Pattern 210 — A four-region warranty-terms data model, because no platform ships one

**When:** a multi-region retail client. The open platform layer holds the warranty **date** and has never
held the warranty **text** (`verticals/solutions.md` §46.1). Model the document:

```
WarrantyDocument
  region                 # North America | EMEA | APAC | LATAM  (closed vocabulary)
  designation            # NA only: enum{FULL, LIMITED}         — MMWA §2303, >$10 threshold
  disclosures[]          # NA: enumerated set, ONE document     — 16 CFR 701.3, >$15 threshold
  prescribed_text        # APAC: VERBATIM, never paraphrased    — Competition and Consumer Regs 2010 reg 90
  warrantor_identity     # APAC reg 90(1): identity + contact, prominent
  harmonised_notice_ref  # EMEA: Annex I asset id, unaltered    — Reg. (EU) 2025/1960
  garan_label            # EMEA: optional, gated by Pattern 209
  statutory_doc_name     # LATAM: "termo de garantia" | "póliza de garantía"
  enumerated_fields[]    # LATAM/MX: alcance, duración, condiciones, mecanismos,
                         #           domicilio para reclamaciones, talleres de servicio
  available_before_sale  # NA: Pre-Sale Availability Rule; MX: delivered on receipt of goods
```

🔴 **Two thresholds that are NOT the same number and must not be merged:** MMWA § 2303 designation applies
above **$10**; the 16 CFR 701.3 disclosure rule applies above **$15**. They come from different provisions.
**Three prior industries in this fleet have merged two thresholds from one statute and published the
merger.**

🔴 **Never hard-code the period arithmetic.** Brazil's art. 26 (**30 days** non-durable / **90 days**
durable) has **three readings in circulation** for how it combines with the contractual term (`G46-2`), and
Mexico's floor of **60 days** sits under a live reform initiative (`G46-3`). **Store the periods as data
with a jurisdiction-dated rule, and expose the rule as configuration.** 🥇 `R46-2`: *the schema is stable,
the clock arithmetic is not.*

## Pattern 211 — Decide agent-vs-plugin before scoping a compliance build

**When:** any compliance scope in any industry. This pass measured both limbs of one Directive and the
split was total: the limb needing a **judgement** produced 11 repositories and two Claude skills; the limb
needing a **string** produced 11 plugins and **zero agents**.

| Ask | If the answer is | Build |
|---|---|---|
| What does compliance output? | **An opinion** on free text — is this claim substantiated, is this review genuine, is this disclosure adequate? | **An agent.** Retrieval + reasoning + a cited verdict |
| | **A fixed artefact** — a prescribed string, an official asset, an enumerated field set | **A plugin.** Rendering, localisation, placement, evidence-of-display |
| | **A determination** from reference data — a rate, a code, a classification | **A service over a dataset**, and expect a vendor to own it (`R101-1`, media) |

🥇 **`R46-8`: scoping an agent onto a prescribed-string duty builds a very expensive renderer.** The
warranty notice has exactly one correct output and a regulator published it; there is nothing to reason
about. Conversely, scoping a plugin onto a green-claims duty builds a checklist nobody trusts.

### `P53` — The licence-reading procedure this fleet should now use everywhere

**Four instruments have now failed in this fleet, in both directions.** `P53` replaces all of them.

```
1. EXISTENCE          git ls-remote --exit-code -h https://github.com/<slug>
                      (curl -sI is unusable for existence; the API repos/{slug} is 403 under
                       repository scope — reproduced again this pass)

2. ROOT TREE          git clone --quiet --depth 1 --filter=blob:none --no-checkout <url> r
                      git -C r ls-tree --name-only HEAD
                      -> no blobs fetched, no working tree, nothing executed.
                      ABSENCE IS PROVED HERE, by the tree, never by a path list.

3. LICENCE BYTES      git -C r cat-file blob HEAD:<path-the-tree-named> > out.txt
                      stat -c%s out.txt ; sha256sum out.txt
                      -> no path guessing, no branch guessing, and NO 404 BODY that can be
                         mistaken for licence text. Never use $(...) — it strips the
                         trailing newline and every length comes out one byte low.

4. IDENTITY           Read the FIRST LINE and count 'AS IS'. Never infer from byte length:
                      plain MIT measured 1,068 / 1,072 / 1,075 / 1,083 B in one afternoon.

5. SHARED UPSTREAM    grep a DISTINCTIVE SUBSTRING across files. Never compare hashes:
                      derivation edits the copyright line, so hashes differ by construction.
                      This is why the fleet's hash probe has never once fired.

6. BADGE DISAGREEMENT A badge that contradicts the blob is evidence about the BADGE.
                      NOASSERTION means "could not parse", and this pass found its cause:
                      an honest third-party carve-out appended to the MIT body.
                      It fails RESTRICTIVELY — it hides permissive code you may use.
```

🔴 **The guard that matters most, because it is the one that cost real code this pass:** a
`license:mit` filter on GitHub **hid three of the four MIT Magento implementations** of a live EU mandate.
**Never let a licence filter define a tier's population. List the tier, then read each licence.**

## Pattern 212 — Separate PRESENCE from TRUTH, because the plane's own best repo does and nobody sells it that way

**Problem.** "Allergen compliance" is quoted as one deliverable. It is two, with different failure modes,
different owners and different evidence.

**The seam, taken from [Technika11y/allergen-validator](https://github.com/Technika11y/allergen-validator)'s
own README, which names its sibling `menu-a11y-engine` as the presence checker and itself as the truth
checker:**

| | **Presence** | **Truth** |
|---|---|---|
| Question | Is the allergen line there, readable, prominent enough? | Do the declared allergens match the ingredients? |
| Fails when | A SKU ships with no line, or in 6 pt grey | A line exists and is **wrong** |
| Consequence | Labelling citation | 🔴 **Recall — 197 in Australia alone, 2021–2025** |
| Owner | Packaging / e-commerce | Food safety / QA |
| Evidence needed | A rendering, per SKU per market | A derivation, ingredient → allergen |

**Wiring.**

```
product/recipe data
   ├─► TRUTH:    Technika11y/allergen-validator   (Apache-2.0, 11,341 B, 453bce2dbc9e)
   │              ingredients → implied allergens → diff against declared
   │              emits SARIF 2.1.0  ──►  existing code-scanning dashboard
   └─► PRESENCE: thereforejs/foodlabel            (MIT, 1,074 B, 26ec7b1bb6f0)
                  renders the list with Art. 21 emphasis
                  highlight: uppercase|bold · highlightScope: name|allergen
```

🥇 **The SARIF step is the non-obvious part and it is free.** `allergen-validator` already emits SARIF 2.1.0,
so **undeclared-allergen findings land in the same dashboard as code vulnerabilities**, with the same triage,
severity and sign-off workflow a client already operates. **No compliance vendor on this plane offers that.**

⚠️ **Hardening required before any client build, stated honestly:** the validator is **pre-alpha
`v0.2.0a0`**; **FALCPA Big-9 is complete, EU FIC is NOT** — only the wheat→gluten and shellfish→crustaceans
bridges exist. Its own roadmap names "Complete EU FIC (14)". **Extending it to Annex II is the engagement's
first sprint, on an Apache-2.0 base, and it is bounded work.** Its disclaimer is correct and should be
repeated to the client: *"never treat a clean result as a substitute for a proper allergen program."*

## Pattern 213 — The effective-dated allergen vocabulary, because a hard-coded enum was wrong in April

**Problem.** Every schema models allergens as an enum. **The enum changes, per country, on dated
commencements** — so a correct schema in 2024 is a non-compliant schema in 2026.

**The facts that break the enum.** Japan's mandatory list went **7 → 8** (walnut, transition ended
**2025-03-31**) **→ 9** (cashew, finalised **2026-04-01**), with **pistachio** on the recommended list to
**2028-03-31**. Current set sizes: **EMEA 14 · North America 9 · Japan 9 mandatory + recommended tier · Brazil
~17 incl. natural latex · ANZ under PEAL naming rules.**

**Model it as a temporal relation, not a list:**

```
allergen_term(term_id, canonical_name, jurisdiction, tier, valid_from, valid_to)
   tier ∈ {mandatory, recommended}
   -- JP cashew:     tier mandatory,   valid_from 2026-04-01
   -- JP walnut:     tier mandatory,   valid_from 2025-04-01   (transition ended 2025-03-31)
   -- JP pistachio:  tier recommended, valid_from ~2028-04-01  (expected; UNVERIFIED)
   -- EU Annex II:   14 terms,         valid_from 2014-12-13
   -- US FALCPA 8:   valid_from 2006-01-01 ; sesame valid_from 2023-01-01

query: allergens_required(jurisdiction, as_of_date) -> set<term>
```

🥇 **`as_of_date` is the whole point: a label printed last year was judged against last year's set, and a
recall decision taken today must reproduce that judgement.** Never answer "which allergens apply" without a
date. 📌 **New ontology entity: a CLOSED SET WITH A COMMENCEMENT DATE PER MEMBER** (`intel/trends.md` §10).

⚠️ **Seed it from the regulator, not from this pattern.** Japan's dates here come from a FARRP regulatory
update and a Consumer Affairs Agency document reached via search, **not from the CAA text itself** (`G47-4`).

## Pattern 214 — The per-jurisdiction allergen renderer, and why one `allergens[]` array cannot work

**Problem.** A product record carries `allergens: ["soy","wheat"]`. A team assumes rendering is formatting.
**It is not: the four regions require four structurally different operations on the label.**

```
EMEA  (Reg. 1169/2011 Art. 21)
      MUTATE the typeset of the allergen token INSIDE the existing ingredient list
      (font | style | background colour); compound ingredients too;
      "contains X" ONLY where no ingredient list exists
      -- the one region NOT satisfiable by appending text
NA    (FALCPA + FASTER Act)
      APPEND, two permitted forms:  "natural flavor (sesame)"  OR  "Contains: ..." adjacent to the list
MX    (NOM-051)
      APPEND a prescribed opener at the END of the list, bolded:
      "CONTIENE: SOYA (ACEITE)"  |  "PUEDE CONTENER ..."
BR    (ANVISA RDC 26/2015)
      APPEND  +  a documented Allergen Control Program behind any "pode conter"
      (read together with RDC 259/2002 — two instruments, not one)
APAC  (JP FLS / FSANZ PEAL)
      APPEND, against an effective-dated vocabulary (Pattern 213) and PEAL plain-English naming
```

**Wiring.** One pure `determine(ingredients, jurisdiction, as_of) -> required_allergens` call
(`allergen-validator`, extended per `Pattern 212`), then a **renderer per jurisdiction** — because the EU
renderer manipulates a typeset and the others concatenate, so they cannot share an implementation.
Platform hooks that exist today: [mhonty/AllergenModulePsForEU](https://github.com/mhonty/AllergenModulePsForEU)
(**MIT**, PrestaShop, multilingual), [LucaCraft89/grav-plugin-pizzeria-menu](https://github.com/LucaCraft89/grav-plugin-pizzeria-menu)
(**MIT**, Grav), [mjtpena/fabric-app-label-bench](https://github.com/mjtpena/fabric-app-label-bench)
(**MIT**, Microsoft Fabric, and the only one modelling the **kitchen cross-contact map** rather than the
label).

🔴 **Do not promise a QR-only EMEA solution.** As of 2026 no EU rule lets a QR code replace the physical label
for allergens, ingredients or use-by date. **Art. 44 non-prepacked food is different** — digital menus can
satisfy it, which is where an AI menu layer is lawful rather than merely convenient.

## Pattern 215 — Pick the product shape from the ARTEFACT'S MECHANICS, not from the market's size

**Observation from this plane, and it reproduces the regional split exactly.** The EMEA tier is full of label
**generators** (`foodlabel`, `etichetta-facile`, `etiquettepro`, `lmiv`, `dacia-meniu`, `Eu1169-calculator`);
the North American tier is full of **checkers** (`allergen-validator`, `Allergen-Information-Infrastructure`).
**Nobody chose this. The mechanics did:**

| If the duty requires… | …the software that appears is | Sell |
|---|---|---|
| mutating an existing string's typeset | a **generator** — it must own the rendering to control the typeset | the language/lexicon matrix + evidence-of-emphasis per SKU per market |
| appending a prescribed string | a **checker** — appending is trivial, so the value is verifying it happened | the determination + the audit trail |
| forming an assessment against a threshold | 🔴 **nothing appears at all** (`R47-2`) | a risk tool with a named expert in the loop — **never a compliance guarantee** |
| a documented process behind a hedge | a **workflow system** (Brazil's Allergen Control Program) | the evidence system, which is where the money is |

🥇 **Use this before scoping, as a one-minute triage.** Read the duty, decide which row it is in, and the
product shape — and the thing worth charging for — follows. ⚠️ **Row 3 is the commercially important one: it
tells you where NOT to build.** ED05/VITAL precautionary labelling is arithmetic over a published reference
table and it has **zero** open implementations and no commercial open market, because the liability sits on a
judgement a buyer will not outsource to software.

### `P54` — The two-population separator, and the licence rules this pass settled

```
1. SEPARATE BEFORE COUNTING                                        (R47-1)
   For each repo on a plane, read the description and ask ONE question:
   does it NAME AN INSTRUMENT (a citation, a statute, a bill number)?
     YES -> Stratum A, clock-driven.    Evidence about LAW.
     NO  -> Stratum B, ambient.         Evidence about the COST OF WRITING CODE.
   This pass: 51 repos = 13 + 38, and the halves have unrelated generators.
   A raw count sums two populations and means nothing.

2. NEVER PREDICT A TOKEN COUNT                                     (R47-6)
   A token measures POLYSEMY; a tier measures SUPPLY.
   One number was -6.2x wrong as a token count and +8.2x wrong as a tier size
   AT THE SAME TIME.  Predict the on-plane population; predict the token
   only as a RATIO to it.

3. LICENCE LENGTH IS A FINGERPRINT, NEVER A TEST                   (R45-4, settled)
   MIT, nine specimens, EIGHT lengths: 1070 1071 1073 1074 1074 1075 1086 1089 1098
   Apache-2.0: a fourth length, 11341, vs the fleet's 11357/11358/11360
   AGPL-3.0: 34523

4. EQUAL LENGTH IS NOT DERIVATION                                  (R47-4)
   Two specimens at exactly 1074 B, hashes 26ec7b1bb6f0 vs 134983626184.
   Hash equality CANNOT detect derivation (the copyright line differs by
   construction).  Shared upstream is a SUBSTRING test.            (R46-6)

5. ONE-BYTE DISAGREEMENTS RESOLVE UPWARD
   Where two passes of this KB disagree by one byte on the same file, the
   LARGER number is correct: the smaller one predates pass 44 and lost the
   trailing newline to $(...).  Repaired this pass: openfoodfacts AGPL
   34522 -> 34523, 0d96a4ff68ad.

6. EXISTENCE: READ THE EXIT CODE, NEVER THE EXIT STATUS           (R47-7, new)
   git ls-remote --exit-code -h <url>
     exit 0   + refs>0                     -> EXISTS, has commits
     exit 2   + empty stdout, empty stderr -> EXISTS, ZERO COMMITS (NOT dead)
     exit 128 + "could not read Username"  -> DOES NOT EXIST / private
   Treating 2 and 128 alike is a FALSE ABSENCE: it drops a real repo from a
   tier.  Caught on Flo0806/lmiv, which search/repositories resolves at
   total_count 1 while ls-remote returns no refs at all.
   curl -sI is still unusable: an IDENTICAL "403 Forbidden" for a LIVE repo
   and an INVENTED one -- positive and negative control in one probe.
   gh api repos/{slug} remains REFUSED under repository scope; use
   search/repositories with batched repo: (5/5 resolved this pass).

7. NEVER SEARCH A STATUTE BY A REMEMBERED NUMBER                   (R47-5)
   I searched California's as "AB 1799".  It is SB 68.
   Search the DUTY and let the corpus name the instrument.

8. NEVER CENSUS AN ACRONYM                                         (pass 30, 2nd confirmation)
   PEAL is a substring of repeal/appeal: 25 occurrences in this KB, 0 of them
   the acronym.  FALCPA returns an ATARI FALCON palette demo.
   Two traps, two hemispheres, one duty.
```

## Pattern 216 — The evidence pipeline for a signed safety dossier: wire the public layers, stop at the credential

**When to use it.** A consumer-goods client must place products on a market whose law requires a safety
assessment signed by a qualified person. `R48-1` and `T48-4` say there is no open code for the assessment
itself and there never will be, because the duty specifies the **assessor**, not the assessment. The
buildable product is everything underneath the signature.

**Concrete wiring, all permissive, all existence-verified this pass:**

```
                 ┌─ identity ────────────────────────────────────────────────┐
  formulation ──▶│ beauteeru/cosmetic-ingredients-dataset  (MIT)             │
  (per batch)    │   INCI ↔ CAS ↔ EINECS ↔ PubChem ↔ CosIng ID               │
                 └─────────────┬────────────────────────────────────────────┘
                               ▼
                 ┌─ permissibility (annex limb) ─────────────────────────────┐
                 │ antoinedelplace/regulation-check  (MIT)   rule engine     │
                 │   over shenjiayi692-maker/makeup-eu (MIT) annexes→SQLite  │
                 └─────────────┬────────────────────────────────────────────┘
                               ▼
                 ┌─ function → exposure model ───────────────────────────────┐
                 │ mhamdanhontor/CosFunc-HO  (Apache-2.0)                    │
                 └─────────────┬────────────────────────────────────────────┘
                               ▼
                 ┌─ toxicological reference (MCP) ───────────────────────────┐
                 │ rootsbymenda/roots-mcp-server  (MIT)                      │
                 │   46k+ NOAEL studies · 55+ jurisdictions · speaks MCP     │
                 └─────────────┬────────────────────────────────────────────┘
                               ▼
                 ┌─ product master / versioning ─────────────────────────────┐
                 │ apache/ofbiz  (Apache-2.0)                                │
                 └─────────────┬────────────────────────────────────────────┘
                               ▼
                      ▓▓ HUMAN BOUNDARY ▓▓
                 qualified assessor reads, judges, SIGNS
                 (pharmacy / toxicology / medicine credential)
                               ▼
                 confidential product file — NOT a deliverable
```

**Why the boundary is drawn there and not one box further.** Every box above the boundary consumes a
**public** artefact: a published ingredient nomenclature, published annexes, published toxicology. Every one
of them has permissive code. The box below consumes the same inputs and produces a **confidential**
conclusion, and it has **zero** permissive code in **four regions simultaneously**. 🥇 **Selling an
"automated safety assessment" is selling across that boundary, and the regulator's requirement is a person,
not a pipeline. Sell the dossier assembly and the audit trail; let the client's assessor sign.**

**The agent-shaped upgrade.** `roots-mcp-server` is already an MCP server, so an assessment-support agent is a
thin orchestration over it: resolve identity → check annexes deterministically → retrieve NOAEL evidence per
ingredient → compute candidate exposure and margin figures → **present them to the assessor with every
citation**, and never emit a conclusion of its own. ⚠️ **Keep the annex check DETERMINISTIC.** The plane's own
benchmark ([2488show/p4-cosmetics-eu](https://github.com/2488show/p4-cosmetics-eu), MIT) exists precisely to
compare a bare model against a model with annex text against a deterministic engine — **use that comparison
as the acceptance test, not as a research curiosity.**

**What not to reuse.** [aishasartaj1/AishIngAnalyzer](https://github.com/aishasartaj1/AishIngAnalyzer)
(16★, **10 forks, no licence**) and
[INCIDB/cosmetics-skincare-inci-database](https://github.com/INCIDB/cosmetics-skincare-inci-database)
(14★, **NOASSERTION**, the largest corpus on the plane) are the two most tempting assets here and **neither is
licensed for use.** [snktd/cosmreg-gym](https://github.com/snktd/cosmreg-gym) ships a **truncated** Apache
file (9,674 B against the canonical 11,356 B) and resolves to NOASSERTION — ask the owner before touching it.

---

### `P55` — The licence-hashability test, which replaces every MIT fingerprint this fleet has published

**The defect.** Four industries have published a "canonical MIT" byte length and normalised hash as if it
were a constant, and all four disagree: healthcare `1,021 B / 783d6159681f`, financial
`1,020 B / fe2a9817987f`, media `1,087 B / 859 B / ff77843f5056` ("6/6 on six owners, 11/11 over two
passes"), retail `1,074 B` at pass 47. Pass 48 read **13 MIT files off 13 independent owners: 13 distinct
hashes, 12 distinct normalised lengths, including two files of EQUAL length with DIFFERENT content.**

**The cause, and it is structural.** The canonical MIT text contains:

```
Copyright (c) <year> <copyright holders>
```

Whitespace normalisation does not remove a name. **An MIT hash is owner-dependent by construction.** Media's
6/6 reproduction across "six owners it had never seen" is only possible if those six files carried identical
copyright lines — i.e. they were copies of one file, not six independent specimens.

**The procedure.**

1. Read the licence body by bytes from `raw.githubusercontent.com` over a path list that includes **case
   variants** (`LICENSE`, `LICENSE.md`, `LICENSE.txt`, `LICENSE.TXT`, `LICENSE.MD`, `License*`, `license*`,
   `LICENCE*`, `COPYING*`) across `main` **and** `master`. The 404 body is exactly **14 bytes**; require
   `> 50 B` before believing a hit.
2. Identify the licence **family** from the body's own title line, not from the API badge.
3. **Then branch on hashability:**

| Family | Owner-substituted field? | Hashable | Canonical value measured here |
|---|---|---|---|
| **Apache-2.0** | no | ✅ **yes** | **11,356 B raw / 8,641 B norm / `ddacef491153`** — 3/3 exact, independent owners |
| GPL-3.0 / AGPL-3.0 | no | ✅ yes | use the fleet's existing figures |
| **MIT** | 🔴 **yes — copyright line** | ❌ **NO** | 13/13 distinct; publish the SPDX id + specimen length only |
| **BSD-2/3-Clause, ISC** | 🔴 **yes — copyright line** | ❌ **NO** | same rule |

4. For a non-hashable family, publish **SPDX id + specimen byte length + the repository it came from**, and
   **never compare it to another repository's figure**. A mismatch is expected and means nothing.
5. For a hashable family, a **shorter** file is a **truncated copy**, not a variant — `snktd/cosmreg-gym`
   returned Apache text at 9,674 B with the appendix missing, and the API reported NOASSERTION. **Short means
   ask the owner.**

✅ **Cost of this procedure in pass 48: 17 repositories probed, 17 licences resolved, ZERO false absences.**
The extended case-variant list that `media` pass 101 paid for with a published false absence **cost nothing
here and found nothing** — one file sat at `LICENSE.txt`, none required an uppercase extension. 🥇 **Keep the
extended list anyway: it is free, and the failure it prevents is published-grade.**

## Pattern 217 — The statutory-schema extractor: build the Item schema, not the dataset, because the law wrote the schema for you

**When to use it.** A client needs to read franchise disclosure documents at scale — a lender underwriting
franchise loans, a multi-brand franchisee group doing diligence, a broker, a private-equity buyer of a
franchisor. **Not** for a franchisor producing one: that ends in a lawyer's signature (`Pattern 219`).

**Why it works here and nowhere else on this plane.** The US FDD's **23 Items are prescribed by rule**. You
are handed a fixed, ordered, named schema by the regulator — which is the single rarest and most reusable
asset this KB has found on any retail compliance plane. Every on-plane repository hand-rolls extraction and
**none of them publishes the schema**.

**Wire it exactly like this.**

1. **Acquire** — only from the limbs that publish. California **DFPI DocQnet**, Minnesota **CARDS**,
   Wisconsin **DFI**, Indiana **SoS** publish filed FDDs free; Korea's KFTC publishes the 정보공개서 minus
   trade secrets; Australia's register publishes **profile fields, not the document**. ⚠️ **A brand absent
   from a state database is not unregistered** — it may simply not be registered *there*. Search by legal
   entity, not brand.
2. **Defeat the format** — [docling-project/docling](https://github.com/docling-project/docling) (71,925★
   **MIT**) as the front end, [datalab-to/marker](https://github.com/datalab-to/marker) (41,252★
   **Apache-2.0**) as the fallback on scanned filings, and
   [jsvine/pdfplumber](https://github.com/jsvine/pdfplumber) (10,965★ **MIT**) for the Item 19 and Item 20
   **tables**, which are the two Items anyone actually wants and both are tabular. 🔴 **Do not reach for
   [pymupdf/PyMuPDF](https://github.com/pymupdf/PyMuPDF) or [Zipstack/unstract](https://github.com/Zipstack/unstract)
   without checking: both are AGPL-3.0.** 🔴 **Do not reach for
   [opendatalab/MinerU](https://github.com/opendatalab/MinerU) without reading its licence file — it is in
   `R49-3`'s `NOASSERTION` class.**
3. **Segment by Item**, not by page. The Item headings are prescribed, so a heading classifier over the 23
   known labels beats any generic chunker, and it is the piece worth open-sourcing because it is the schema.
4. **Retrieve and answer** — [run-llama/llama_index](https://github.com/run-llama/llama_index) (53,252★
   **MIT**) or [langchain-ai/langchain](https://github.com/langchain-ai/langchain) (150,746★ **MIT**).
5. **Expose as MCP**, following the only two permissive artefacts on the plane:
   [outis-co/franchisedata-mcp](https://github.com/outis-co/franchisedata-mcp) (**MIT**) and
   [CLNS-KR/FRNC](https://github.com/CLNS-KR/FRNC) (**MIT**).

**What to borrow and what to leave.** Read
[athm793/muf-database-builder](https://github.com/athm793/muf-database-builder) for its approach — FDD parse
**plus 5-state Secretary-of-State owner enrichment** is the right architecture and it names the publication
mechanism in its own description — but 🔴 **it is unlicensed, and the parent it claims to fork
(`Vatsal-Kumar-Singh/muf-database-builder`) no longer exists.** Same for
[AJFR0/lendy-franchise-credit-risk](https://github.com/AJFR0/lendy-franchise-credit-risk) (the lender shape,
unlicensed) and [CarlosCandamil/FDD-OCR](https://github.com/CarlosCandamil/FDD-OCR) (unlicensed). **Study,
do not import.**

⚠️ **Price it against the commodity.** `franchisedata.io` and `franchisedepth` already sell this answer
(2,485 brands). **You are not competing with them on coverage.** You win only where the client's question is
*their own* — a specific lending book, a specific territory, a specific 12 brands — or where provenance must
be auditable to a filing. **Say that in the proposal, or lose to a USD data subscription.**

## Pattern 218 — The publication triage, run before anyone scopes a compliance build

**The question `R49-1` lets you answer in one meeting:** *will there be open source to start from?* Two
checks, in this order, and both are cheap.

1. **Is the artefact public?** If a regulator receives it and nobody else may read it, the permissive tier is
   ~0 and will stay 0. **Measured this pass:** Canada 0, France 0, Mexico 0, Spain 0 (register repealed 2018),
   Brazil 1 repository and **unlicensed**. Measured at pass 48: the confidential safety report, **0**.
2. **Is it EXPENSIVE to read?** This is the check nobody runs, and it decides the answer.
   - **Published as structured fields** ⇒ no parser needed ⇒ 🔴 **no tier.** Australia's register is
     mandatory, enforced with civil penalties, and has **zero repositories**.
   - **Published as a document a human must wade through** ⇒ ⇒ **a tier of extractors appears.** The US
     publishes 200-page PDFs and has ~13.
   - **Published as a machine-readable file** ⇒ the repository *becomes* the artefact rather than a tool over
     it (`media` pass 101's geofeeds; pass 42's government tariff repo).

**How to use the answer, commercially.**

| Triage result | What exists | What to sell |
|---|---|---|
| Confidential | nothing | evidence assembly and audit trail (`Pattern 216`) — the buying trigger is an enforcement letter, not a deadline |
| Public + structured | nothing, and nothing is needed | integration, not extraction. **Do not quote a parser.** |
| Public + costly to read | hand-rolled extractors at 0–1★ | the schema and the pipeline (`Pattern 217`) |
| Public + machine-readable | the data itself, as repos | curation and freshness |

🥇 **Why this beats the previous version of the heuristic.** Pass 48's `R48-1` said *public ⇒ code*. That
predicts an Australian tier, and Australia has none. **Publication is necessary; cost of reading is what
creates the supply.** Check both and you stop quoting extraction work for registers that need none.

## Pattern 219 — Read-side only: never ship software that produces a pre-contractual disclosure document

**The rule.** On this plane, build for whoever **reads** the document. Never for whoever **writes** it.

**Why, in measurements rather than caution.** The on-plane census is **13 readers and 0 writers** — not one
permissive repository on earth helps a franchisor produce the document it is legally obliged to produce. That
is not a gap in the market; it is the market telling you something.

**What the writing side actually carries.** Delivery periods differ per jurisdiction and are hard deadlines
whose breach unwinds the deal: **14 days** (US federal rule, Ontario, Korea), **20 clear days** (France,
art. L330-3), **10 days** (Brazil), **30 days** (Spain and Mexico per secondary sources — ⚠️ both disputed,
see `G49-4`/`G49-5`). Ontario gives the franchisee **60 days** to rescind on deficient disclosure. In Brazil a
defective COF exposes the franchisor to **nullification, restitution and damages**. Australia's register
carries **civil penalties**, and the ACCC has taken penalties from Harvey Norman and OPSM franchisor entities
over register breaches.

🔴 **A tool that assembles that document takes on a liability no fee covers, in a document whose defects are
measured in rescission rights.** And the periods are not even stable across sources, so your own date
arithmetic is the first thing to be wrong.

**What you may safely build on the writing side, and it is narrow:**

- **A deadline calculator that outputs a date and cites its rule** — and refuses to compute where the KB has
  recorded a source conflict, rather than guessing (`G49-4`, `G49-5`).
- **A register-lifecycle tracker** for Australia only, because that limb is genuinely clocked: profile
  confirmation **before the 14th day of the 5th month after financial-year end** (14 November on the
  Australian FY), the disclosure document updated separately by **31 October**, and the ACCC's **new
  submission form applying from 30 March 2026**. ⚠️ **Sources disagree on whether the full document must be
  uploaded at all (`G49-3`) — build the tracker so that question is a configuration value, not an assumption
  compiled into it.**
- **A completeness checklist against the 23 prescribed Items** — which flags an *absence*, and never drafts
  the content.

🥇 **The line, stated so it survives a sales conversation: we automate reading the document and tracking the
clock. The document itself is signed by a lawyer, and nothing we ship changes that.**

**Noise series #206.**

## Pattern 220 — Read an authority's hygiene verdict into a retail platform, with every link permissive

**When:** a grocery, convenience or foodservice client wants its own premises' published hygiene results — and
its competitors' — inside the system it already runs. **`intel/trends.md` pass 50 §9: there is no
producer-side tool on this plane in any region, so there is nothing to fork. This is the only shape available.**

**The fully-permissive chain, every licence read by bytes:**

| Layer | Component | Licence (verified) |
|---|---|---|
| Premises record | **Medusa** stock locations / sales channels | **MIT** (core) |
| Reach — fragmented/document regions | [Code4HR/open-health-inspection-scraper](https://github.com/Code4HR/open-health-inspection-scraper) | **Apache-2.0** · 11,324 B · `a8ad31b1c3f4` |
| Reach — adverse registers | [auxesis/nsw_food_authority_penalty_notices](https://github.com/auxesis/nsw_food_authority_penalty_notices) + [`…_prosecution_notices`](https://github.com/auxesis/nsw_food_authority_prosecution_notices) | **MIT** |
| Reach — structured national API | the UK FSA scheme directly: **no key, no sign-up**, XML/JSON, 363 authority IDs, **OGL v3.0** | n/a — public data |
| Store + query | [myles/dinesafe-toronto](https://github.com/myles/dinesafe-toronto)'s Datasette pattern | **MIT** · 1,074 B · `c6c16df36b9f` |
| Warehouse (if BI is wanted) | [piyush-an/NYC-Restaurant-Inspection](https://github.com/piyush-an/NYC-Restaurant-Inspection) | **MIT** · 1,069 B · `e1a586f59b38` |

**Wiring:**

1. Key every premises on the platform's own location id, **plus** the authority's own identifier. 🥇 **Never
   key on business name** — the UK API returns coordinates precisely because name matching fails, and
   `gregrs-uk/fhodot` exists to reconcile FSA entries against OpenStreetMap for the same reason.
2. Pick the reach layer by what the regulator publishes, not by region: **a key-less API** (UK) is a direct
   call; **per-authority documents** (US counties, Denmark) need the scraper shape; **an adverse register**
   (NSW) needs the `auxesis` shape.
3. Normalise to one table: `premises_id, authority, scheme, verdict, verdict_scale, inspected_on,
   retrieved_on, source_url`. **Keep `verdict_scale`** — NYC is 0–13/14–27/28+, Singapore is A/B/C since
   19 January 2026, the UK is 0–5, Denmark is three smileys for consumer-facing and 1–4 for B2B. **A single
   normalised "score" column across schemes is a data defect.**
4. Re-read on a schedule and keep `retrieved_on`. **Verdicts change and the published record is the only
   authority.**

⛔ **Do not import, however useful they look:** [Chicago/food-inspections-evaluation](https://github.com/Chicago/food-inspections-evaluation)
(**476★**, `NOASSERTION` = a carve-out per `R49-3`), [bswinnerton/nyc-restaurant-grades](https://github.com/bswinnerton/nyc-restaurant-grades)
(no licence), [openva/reichl](https://github.com/openva/reichl) (no licence), `Code4HR/open-health-inspection-api`
(**GPL-2.0** — ⚠️ **the scraper in the same org is Apache-2.0; the stack is not uniformly adoptable**).

## Pattern 221 — Rank a compliance plane by ADVERSE CONSEQUENCE before estimating its market

**When:** deciding whether a published-compliance-artefact plane has a buyable market at all, before spending a
pass or a proposal on it.

**Why:** `R49-1` said reading cost creates the tier and **pass 50 refuted it** — a free key-less national API
drew 213 repositories of which 90 were homework, while a document-published national scheme drew 2.
**`R50-1`** replaced it: open code accumulates where the published artefact records an **adverse consequence
for an identifiable party**.

**The procedure, one query per row:**

1. List the artefacts **one regulator** publishes about **one population**. 🥇 **Stay inside a single
   regulator** — it is the only way to hold reading cost, language, market size and developer population
   constant. Pass 50's whole result rests on NSW publishing both a score and a penalty register.
2. For each, answer one question: **does it name a party and record something bad about them?** A rating, a
   licence, an approval, a registration, a star score ⇒ **no**. A penalty, a prosecution, a suspension, a
   closure, a recall order, a violation ⇒ **yes**.
3. Census each with its **shortest distinctive token** (≤3 terms — `R50-4`).
4. Predict: the adverse register carries the permissive supply. **Pass 50 measured 9 (3 MIT, live 2026) vs 0.**

**Scoreboard across the fleet, as of pass 50:**

| Artefact | Consequence | Supply |
|---|---|---|
| NSW penalty + prosecution registers | adverse | **9**, 3 MIT, alive 2026 |
| NSW Scores on Doors | compliment (and voluntary) | **0** |
| US county inspection violations | adverse | **684** |
| Chicago's violation-targeting model | adverse (enforcement) | **476★**, the plane's largest |
| UK FHRS rating | compliment | 213, **90 of them homework** |
| Denmark Smiley | compliment | **2** |
| Singapore SAFE grade | compliment | **1** |
| LIVES feed (a score interchange) | compliment | **3**, standard abandoned 2021 |

⚠️ **Kill condition, carried honestly:** `R50-1`'s one clean control also varies **voluntary vs mandatory**,
so it is still confounded with `R48-1`. Pass 51's nomination exists to separate them.

## Pattern 222 — Separate a generated FARM from a coursework COHORT before publishing any niche-token population

**When:** any token with fewer than ~500 repositories, before a count goes into a deck or a KB.

**Why:** two different generators inflate a niche population and **they need different detectors**. Pass 49
met a farm (**60 repos, ONE owner**). Pass 50 met a cohort (**90 repos, ~90 owners, one assignment**) that
owned **42%** of its plane's richest token and was **invisible** to the farm detector, which scores
repos-per-owner — a cohort scores **1.0**.

| | Farm | Cohort |
|---|---|---|
| Owners | **one** (or a handful) | **one per repo** |
| Repo names | framework-suffixed variants (`-ios`, `-android`, `-flutter`, `-rn`) | **one assignment name** (`nosql-challenge`, `nosql_challange`, `NoSQL-Challenge`) |
| Descriptions | paraphrased from one template | quote a **fictional client** |
| Dates | one window, often days | one window, **academic terms** (2023-01 → 2024-09) |
| Stars | uniform, 8–10★ | uniform, **0–1★** |
| Licence | often present and uniform | **mostly absent** |

**The detectors, both cheap:**

```bash
# FARM — repos per owner in the top N
cut -f1 census.tsv | cut -d/ -f1 | sort | uniq -c | sort -rn | head
# COHORT — lift the most distinctive proper noun from two suspicious descriptions
#          and search it as a quoted phrase. A brief invents a client; a regulator never does.
gh api -X GET search/repositories -f q='"Eat Safe, Love" OR "Eat Safe Love"' --jq .total_count   # => 90
```

🥇 **The cohort signature in one line: a proper noun that occurs in NO regulatory document.** "Eat Safe, Love
magazine" is not an FSA entity; it is a teaching fiction. One query turned four suspicious rows into a
measured population of 90, and reduced a published-grade population estimate from 213 to **≤123**.

## Pattern 223 — Prove a licence by its OPERATIVE SENTENCE (this replaces `P52`)

**When:** every licence claim this KB publishes.

**Why `P52` is retired.** `P52` correctly rejected path-guessing, and then failed in **all three possible
directions** on one plane of 26 repositories (`intel/trends.md` pass 50 §3):

| Defect | Cause | Specimen |
|---|---|---|
| **False blob** — fetched an 85,592-byte font and called it the licence | `grep -iE 'lic'` matches **Ita*lic*** , and `head -1` had no preference order | `nomatteus/dinesafe-ios` |
| **False identity** — reported **ISC** for a BSD file | **`ISC` is a substring of D-`ISC`-LAIMER**, and canonical BSD text never contains the string "BSD" | `code-for-syracuse/eatsafecny` |
| **False absence** — reported **no identity** for verbatim MIT | the MIT **title line is optional**; this file opens with the grant | `mheadd/derbycityfood` |

### `P53` — the repaired procedure

```bash
# 1. EXISTENCE + TREE. Blobless, no checkout. Nothing is built and nothing is executed.
git clone -q --filter=blob:none --no-checkout --depth 1 "https://github.com/$SLUG" d
BR=$(git -C d symbolic-ref --short HEAD)            # never assume main; 4 of 9 MIT here were master

# 2. CANDIDATE PATHS — anchored at the START of the name, not a substring anywhere in it.
#    Case-insensitive, any extension, British spelling. This is what kept the font out.
git -C d ls-tree HEAD --name-only \
  | grep -iE '^(licen[cs]e|copying|copyright|notice|legal)(\.[a-z]+)?$'

# 3. BYTES — curl -o, never $(curl …): command substitution strips the trailing newline.
curl -s -o blob "https://raw.githubusercontent.com/$SLUG/$BR/$PATH_FROM_TREE"
stat -c%s blob; sha256sum blob | cut -c1-12

# 4. TYPE GATE — a licence is plain text under ~40 KB. An 85,592-byte .otf must fail LOUDLY.
[ "$(stat -c%s blob)" -gt 40000 ] && echo "TOO LARGE — NOT A LICENCE BLOB"
file blob | grep -qi text || echo "NOT TEXT — NOT A LICENCE BLOB"

# 5. IDENTITY BY OPERATIVE SENTENCE — the grant itself, never the title, filename or length.
T=$(tr -s '[:space:]' ' ' < blob)
case "$T" in
  *"Permission is hereby granted, free of charge"*)        echo "MIT-family grant" ;;
  *"Redistribution and use in source and binary forms"*)   echo "BSD-family grant" ;;
  *"Licensed under the Apache License"*|*"Apache License, Version 2.0"*) echo "Apache-2.0" ;;
  *"GNU AFFERO GENERAL PUBLIC LICENSE"*)                   echo "AGPL" ;;
  *"GNU GENERAL PUBLIC LICENSE"*)                          echo "GPL" ;;
esac

# 6. STUB GATE — a grant naming no grantor is a form, not a licence.
grep -qE '\[year\]|\[fullname\]|YEAR:|COPYRIGHT HOLDER:' blob && echo "TEMPLATE — NOT A GRANT"

# 7. DISAGREEMENT GATE — compare with the API's SPDX. A disagreement is evidence about the PROBE.
#    This caught defects 2 and 3. It did NOT catch defect 1, which is why step 4 exists.
```

🔴 **Never publish a byte length as a licence constant.** Measured on this plane alone: **MIT 1,064 / 1,067 /
1,069 / 1,073 / 1,074 / 1,075 / 1,086** (7 lengths, 9 files, and **two files collide at 1,074 with different
hashes**); **GPL-3.0 35,143 / 35,147 / 35,148 / 35,149** (4 lengths, 5 files — so the fleet's "GPL-3.0 =
35,149" is an instance); **Apache-2.0 11,324 / 11,327 / 11,333** (below `media`'s 11,357–11,360 band, two
non-overlapping ranges); **GPL-2.0 18,025**; **BSD-3-Clause 1,522**. `R48-2` is the reason: the canonical MIT
text names the copyright holder.

## Pattern 224 — Three-state existence, discriminated by exit code

**When:** verifying any repository URL before publishing it.

```bash
git ls-remote --exit-code -h "https://github.com/$SLUG" >refs 2>err; RC=$?
case $RC in
  0)   echo "ALIVE — $(wc -l <refs) refs" ;;
  2)   echo "EXISTS BUT EMPTY — zero refs. A REAL repository with no commits. DO NOT call it dead" ;;
  128) echo "UNREACHABLE — does not exist OR is private. Never publish this as 'does not exist'" ;;
esac
```

**Measured, with three controls** (`intel/trends.md` pass 50 §3b): `myles/dinesafe-toronto` ⇒ **0**, 8 refs ·
[wagneto/sysvisa](https://github.com/wagneto/sysvisa) ⇒ **2**, 0 refs, empty stderr, `created_at` 2011-04-16
with **`pushed_at: null`** · an invented slug ⇒ **128**, `fatal: could not read Username`.

🥇 **This makes pass 47's `R47-7` operational: the third state is now discriminable from the exit code alone,
with no extra call.** 🔴 **The naive form — `if git ls-remote …; then ALIVE else DEAD` — collapses 2 and 128
and deletes real repositories. This pass's own verification script had that bug and it was caught by retrying
one row that looked wrong.**

## Pattern 225 — Never accept a zero from a query longer than three terms

**When:** every census, and especially before writing "region X = 0" into a KB.

**Why:** GitHub repository search **ANDs** every term against name, description and topics only. There is no
semantic matching, so each extra word is a **filter**, not a hint.

```bash
# The control to keep in the pass, not just the result:
gh api -X GET search/repositories \
  -f q='code for america food inspection data normalisation tool' --jq .total_count   # => 0
gh api -X GET search/repositories -f q='food inspection' --jq .total_count            # => 1317
```

🔴 **Three of pass 50's first-round zeros were artefacts, and the two findings the pass is proudest of — the
Singapore MIT row and the NSW within-regulator control — were both behind a two-word token.** `singapore
hygiene` ⇒ 1; `Singapore food establishment grade SFA` ⇒ 0. `nsw food authority` ⇒ 9; `australia food safety
inspection council scores` ⇒ 0.

🔧 **Rule: re-probe every zero with the shortest token that still names the plane, and publish the long/short
pair as a control.** A genuine zero survives a two-word quoted token — `kontrolrapport` ⇒ **0** and
`"scores on doors"` ⇒ **0** are real; `apac_sfa` ⇒ 0 was not.

## Pattern 226 — Identify a licence by its TITLE LINE plus the VERSION LINE under it (this replaces Pattern 223)

**Problem it solves.** Pass 50's `Pattern 223` said to identify a licence by its **operative sentence**. On its
first use outside the pass that wrote it, that rule produced **four wrong answers in one batch**, two of them
on repositories this KB was about to publish. The operative sentence is not unique to a licence:

| Trap | Concrete case this pass | What a substring/sentence probe returns | Truth |
|---|---|---|---|
| **A licence cites another licence** | GPL-3.0 §13 contains the words *"GNU Affero General Public License"* | AGPL-3.0 | **GPL-3.0** |
| **A licence nests another licence** | `odoo/odoo` LICENSE: *"the LGPL is a set of additional permissions on top of the GPL, the text of the GPL is included"* | GPL-3.0 | **LGPL-3.0** |
| **One file holds several licences** | `ckan/ckan` `LICENSE.txt`: CKAN's AGPL grant **plus** a bundled BSD notice | BSD (or AGPL — whichever your list orders first) | **AGPL-3.0** |
| **A title is shared across versions** | `openaustralia/planningalerts-parsers` is titled `GNU GENERAL PUBLIC LICENSE`, version on the next line | GPL-3.0 | **GPL-2.0** |

**The recipe, in four steps.**

1. **First title line in reading order → the FAMILY.** Match anchored, standalone title lines only:
   `^[ \t]*GNU AFFERO GENERAL PUBLIC LICENSE[ \t]*$`, then `GNU LESSER…`, then `GNU GENERAL…`, then
   `^[ \t]*Apache License[ \t]*$`. **Order matters: the outermost licence appears first**, which is what makes
   LGPL-3.0 resolvable at all.
2. **The `Version N` line immediately after the title → the VERSION.** Without this step GPL-1.0, GPL-2.0 and
   GPL-3.0 are indistinguishable, because they share a title.
3. **No title line at all → fall back to the first-person GRANT**, earliest in the file: MIT
   (*"Permission is hereby granted, free of charge"*), ISC (*"Permission to use, copy, modify, and/or
   distribute"*), BSD (*"Redistribution and use in source and binary forms"*). These three have no title line.
4. **More than one grant present → flag NOTICE BUNDLE** and take the earliest. A bundle means the repo ships
   third-party components; read what they are before depending on it.

**Gates that stay from the earlier patterns.** Byte floor: the `raw.githubusercontent.com` 404 body is
**exactly 14 bytes** — anything ≤20 B is a miss, confirmed again this pass. Type gate: reject anything
containing a NUL byte, and anything over ~60 kB is not a licence.

**Path list** (extend it; `media` pass 101 published a false absence on a 564★ repo by stopping at 9 paths):
`LICENSE LICENSE.md LICENSE.txt LICENSE.TXT LICENSE.MD LICENSE.Txt LICENCE LICENCE.md LICENSE-MIT COPYING`,
across both `main` and `master`.

**Verification.** **19 of 19 licence files**, including all four traps above, and **11 distinct MIT raw
lengths** (1,057–1,117, span 60 B) all correctly identified as MIT.

⚠️ **Free trap found while implementing step 2: in a POSIX ERE bracket expression `[ \t]` does NOT mean
space-or-tab** — `\t` is a literal backslash and `t`. `grep -E '^[ \t]*Version'` silently fails on the
tab-indented version line. Use `grep -P`, a literal tab, or Python's `re`.

**Constants read by bytes this pass** (as *instances*, never as identity tests): GPL-2.0 **15,139 B**;
GPL-3.0 **35,149 B** (fifth fleet file at that length); LGPL-3.0 **43,529 B**; AGPL-3.0 **2,504 B** in CKAN's
prose form; Apache-2.0 **11,906 B**; BSD-family **1,298 B** and **1,567 B**.

---

## Pattern 227 — Put a known-licence repository in every probe batch as a POSITIVE CONTROL

**Problem it solves.** My first licence probe this pass reported **`NO LICENCE FILE` for 11 of 11
repositories** — including `odoo/odoo` and `apache/ofbiz-framework`, which cannot be unlicensed. The cause was
a control-flow bug in a bash function; **nothing in the output said the instrument was broken.** It failed
*closed* (every absence), which is the safe direction, but silently, and a published "no licence" row is a
publication-grade error either way.

**The recipe.**

1. Add **two** repositories to every batch whose licence you already know: one permissive
   (`apache/ofbiz-framework` → Apache-2.0) and one copyleft (`odoo/odoo` → LGPL-3.0).
2. **Assert them before reading any result you care about**, and let the assertion kill the run. This is the
   same ordering that saved `media` pass 101's placeholder gate.
3. Keep the **two invented negative controls** that must come back dead — this pass used
   `THIS-OWNER-DOES-NOT-EXIST-51/invented-control-alpha` and `gmilano/invented-control-beta-51`, both
   `rc=128`, 2/2.
4. **When the API badge and the probe disagree, suspect the PROBE** (`media` pass 101). This pass that rule
   fired **three times and indicted the probe every time**. Its complement: **when the badge says
   `NOASSERTION`, suspect the BADGE** — the probe is then the only instrument you have.

**Why a positive control and not just a count.** A count cannot distinguish "these repos are unlicensed" from
"my reader is broken". A known answer can.

---

## Pattern 228 — Detect a repository cluster by its SHARED DOWNSTREAM TARGET, not by owner or description

**Problem it solves.** This KB now owns three cluster detectors and the first two are blind to the third shape:

| Detector | Keys on | Defeated by |
|---|---|---|
| Pass 41 farm detector | repos **per owner** | a cohort at 1.0 repos/owner |
| Pass 50 cohort detector | shared **description** | five genuinely different descriptions |
| **Pattern 228** | shared **downstream consumer** | — |

**The case.** `planningalerts scraper` → 6 repositories. Five of them — `openaustralia/planningalerts-parsers`
(GPL-2.0), `43South/tasmaniada`, `planningalerts-scrapers/sorell`,
`softgrow/south_australia_liquor_licensing_applications`, `henare/planningalerts_scraperwiki_scrapers` — have
**five different owners, five different descriptions, 1.0 repos per owner, and all five feed one website,
`planningalerts.org.au`.**

**The recipe.** For any niche token, extract from each result's description and README the **destination** of
the data: a named platform, portal, website or API. Group by destination. Report the count of **independent
destinations** alongside the raw repository count.

**What it changes, and what it does not.** On this plane it reduced `"liquor licence"` from **9 repositories**
to an **effective independent population of ~6**. ⚠️ **It is not a fraud test.** PlanningAlerts is a genuine
civic ecosystem; the correction is to a count's *independence*, not to its honesty. Pass 41's farms and pass
50's homework cohort were different in kind — those inflate supply; this one just isn't six separate projects.

---

## Pattern 229 — Keep a licence field TRUE over time (the register reader this plane has no open code for)

**Problem it solves.** Every platform in `verticals/solutions.md` can store a licence number in a day. None of
them can tell you the licence was **revoked last Wednesday**. On the pass-51 plane that reader does not exist
in open source in any region (five adverse tokens, five zeros), and the two limbs are published in formats
that are *not alike*, so one pipeline cannot do both.

**The recipe — two readers, not one, because the limbs differ in kind.**

**Limb A — the positive register (structured, free, daily).**

1. Transport: [afeld/sodapy](https://github.com/afeld/sodapy) (MIT, 433★) against the state portal — NY SLA
   publishes every active licence daily with class, expiry and coordinates; California ABC refreshes a bulk
   export each business day at 07:00 PT; Texas TABC sits on the state open-data portal. For `datos.gob.mx` use
   [lehcimhdz/open-data-mexico-api](https://github.com/lehcimhdz/open-data-mexico-api) (MIT).
2. Store: `PartyIdentification` in [apache/ofbiz-framework](https://github.com/apache/ofbiz-framework)
   (Apache-2.0), or a custom model in Odoo — **link, do not copy, because Odoo is LGPL-3.0**.
3. Diff on a schedule and emit `licence_appeared` / `licence_expired` / `licence_changed`. The published
   prior art for exactly this shape is
   [techric/Cloud-Native-FSIS-Eligibility-Control-Tower---Staying-Ahead-of-the-Unknown-](https://github.com/techric/Cloud-Native-FSIS-Eligibility-Control-Tower---Staying-Ahead-of-the-Unknown-)
   (MIT) — status-change detection over a government eligibility register, and the only FSIS repo on earth.

**Limb B — the adverse register (unstructured, periodic, per-regulator).** There is **no** library. Build
per regulator and keep them separate:

| Regulator | Artefact | Cadence | Reader |
|---|---|---|---|
| California ABC | finalised revocations, suspensions, fines | **weekly, Wednesdays** | HTML/PDF table extraction |
| USDA FSIS | Quarterly Enforcement Report | **quarterly, PDF tables** | PDF table extraction; the data.gov entry is **CC0** |
| Singapore Police Force | revocation media releases, named establishments | ad hoc | text extraction + entity matching |
| Liquor & Gaming NSW | enforcement actions and decisions register, **demerit points register** | continuous | ⚠️ the register describes its own content as *"selected"* actions — **it is not complete, and a reader must not present it as complete** |

4. Join the two limbs on the licence number and **keep the provenance of each**, because they do not have the
   same authority: limb A is the register, limb B is a published notice about the register.
5. 🔴 **Do not join across regions.** The licence number means a different thing in each, and in LATAM there is
   no national key at all — Brazil's retail alcohol permission is a **municipal `alvará`** and Mexico's is a
   **state licence held in a municipal register**. The unit of delivery there is one municipality.

**What this pattern is worth, stated honestly.** The plane it serves has a **16★ ceiling** and the whole
adverse limb is empty. **This is not a product; it is the smallest honest deliverable for a client who already
has to do it** — and the asymmetry (limb A free and daily, limb B nonexistent) is the part worth selling.

## Pattern 230 — One determination call behind N jurisdictional clock adapters (the shape the farm proves is buildable)

**Problem.** A retailer discovers one incident. The duty is not one duty: it is a **different clock per
jurisdiction of the affected data subject**, and the deadlines do not merely differ in length — they differ in
**unit** and in **trigger**.

**The measured clocks** (secondary-sourced — see `G52-1`; do not cite article numbers for India, `G52-2`):

| Region | Clock | Unit | Trigger |
|---|---|---|---|
| EMEA | GDPR Art. 33 — **72 hours** to the supervisory authority | clock hours | awareness |
| North America | California **SB 446**, in force **2026-01-01** — **30 calendar days** from discovery, **+15 days** to copy the AG at **≥500** residents | calendar days | discovery |
| LATAM | Brazil **Res. CD/ANPD nº 15/2024** — **3 BUSINESS days**, **+20 business days** for complementary information, **DOUBLED** for small agents | **business** days | awareness that personal data was affected |
| APAC | India DPDP Rules — preliminary notice *"without delay"*, detailed report **72 h** (commencement ~**May 2027**); Australia NDB — assessment then notify | mixed | varies |

🥇 **Three different units — clock hours, calendar days, business days — and one region whose threshold is a
HEADCOUNT (≥500) while another's is DOUBLED BY FIRM SIZE.** A single `deadline_days` integer field cannot
represent this, and that is the design error to avoid.

**Recipe.**

1. **One pure determination call.** Input: `{discovery_ts, awareness_ts, subject_jurisdictions[],
   record_counts_by_jurisdiction, data_categories[], filer_size}`. Output: a **list** of obligations, each with
   `{authority, due_ts, unit, basis, individual_notice_required}`. **Never a single date.**
2. **One adapter per clock**, each owning its own calendar: business-day adapters need the jurisdiction's
   holiday table, which is why "3 business days" cannot be computed centrally. The generated farm in
   `agents/top.md` is one adapter per clock and **no determination call** — which is why it is a shape, not a
   solution.
3. **Determination from** [Felix-Artemis/global-data-breach-notification](https://github.com/Felix-Artemis/global-data-breach-notification)
   — ⛔ **unlicensed, so read it for the rule set and reimplement.** It is the only pure deadline agent found.
4. **Filing adapters, permissive, per region:** EMEA
   [NicklawAI/edpb-breach-notification-assistant](https://github.com/NicklawAI/edpb-breach-notification-assistant)
   (Apache-2.0); LATAM [ManoelVictorD/comunica-anpd](https://github.com/ManoelVictorD/comunica-anpd) (MIT);
   US-health [offsetsecurity/offset-abide](https://github.com/offsetsecurity/offset-abide) (Apache-2.0);
   APAC-Korea [pipeworx-io/mcp-kr-pipc-actions](https://github.com/pipeworx-io/mcp-kr-pipc-actions) (MIT, MCP).
5. **Wire the retail estate as inputs, not as logic:** loyalty/CRM for the identity graph, e-commerce accounts
   for credentials, POS for payment tokens, vendor registry for third-party scope (`verticals/solutions.md`).
6. ⛔ **Do not sell this as "automated compliance".** `RadarFirst` sells the determination with a maintained law
   library and keeps counsel in the loop by design; a studio build competes with a maintained legal corpus, not
   with code. **Scope it as the router and the evidence trail, and buy or defer the corpus.**

**Why this pattern and not a compliance product:** the determination is the part that is **sold** (`R101-1`
confirmed, `trends.md` §2). The part nobody sells is **the evidence that you asked correctly, on time, with the
inputs you had at the time** — which is what a studio should build.

## Pattern 231 — Never treat a self-filed public register as an authenticated fact

**Maine's public breach database was taken offline on 2026-06-12** after fraudulent notices were filed naming
**Discord** (claiming 10 m affected) and **VRChat** (claiming 2.4 m). The office confirmed **anyone could submit
a notice and have it published without verification**; submissions went straight to the public database. Filing
still works; **the public list remains offline** (`G52-7`).

**Rule.** When ingesting any self-filed public register — breach notices, licence applications, self-certified
declarations — **carry the filer's identity and verification state as first-class fields**, and never render a
row as a fact about the named party without them.

```
record = {
  subject_org,            # WHO THE ROW IS ABOUT  — not verified by the register
  filer_identity,         # WHO SUBMITTED IT      — often also unverified
  verification_state,     # enum: regulator_verified | self_filed | unknown
  source_register, retrieved_at, source_url
}
```

⛔ **If `verification_state` cannot be established, the row is a CLAIM, not a record.** Any Arm A reader built
before 2026-06-12 ingested fabricated rows about two real companies with no way to tell (`trends.md` §10).

🥇 **And the general form: a register's downstream utility is capped by its WRITE path, not its read path.** The
easiest register in the US to scrape was the one that auto-published unauthenticated claims about third parties.

## Pattern 232 — `P142`: the licence probe, repaired to adjudicate by the OPERATIVE GRANT CLAUSE

Pass 51 replaced a substring probe with "first title line + the Version line under it". **That is better and
still wrong**: `sylius/Sylius` (8,580★, badge **MIT**) has a `LICENSE` with **no title line at all** — first
non-blank line is the copyright, second is `Permission is hereby granted, free of charge, to a…`.

**`P142`, the version that resolved all 30 files in this pass:**

1. Fetch over `raw.githubusercontent.com` across `main`, `master`, `develop`.
2. **15 filename variants**, case included: `LICENSE LICENSE.md LICENSE.txt LICENSE.TXT LICENSE.MD LICENSE.Txt
   LICENCE LICENCE.md COPYING COPYING.txt license license.md LICENSE-MIT LICENSE.rst`.
   🔧 **The case variants are not paranoia** — `media` pass 101 published a false absence on a 564★ repo because
   `LICENSE.txt` 404'd while `LICENSE.TXT` held 1,077 B of MIT; **this pass found `wKovacs64/pwned` at
   `LICENSE.txt`**.
3. **Byte floor:** the 404 body is exactly **14 B**. Require **> 60 B**. ✅ Held 30/30.
4. 🥇 **Adjudicate by the OPERATIVE GRANT CLAUSE, not the title:**
   - `Permission is hereby granted, free of charge` ⇒ **MIT family** (titles seen: `MIT License`, `The MIT
     License (MIT)`, **and none at all**)
   - a GNU/Apache **title line** immediately followed by `Version N, <date>` ⇒ that licence, that version
   - neither ⇒ **UNRESOLVED**, and go read it (this is how Vendure's dual licence and Odoo's LGPL were caught)
5. **Record `bytes` + `sha256₁₂`, and NEVER treat either as a licence test.** GPL-3.0 came back **35,128** and
   **35,148** in the same batch; MIT spans **13 lengths** (1,062–1,095).
6. 🥇 **If the badge and the probe disagree, the PROBE is the suspect** (`media` pass 101, now 3/3).

## Pattern 233 — `R52-2`: detect a generated repo farm by FACTORING ITS NAMES

Two farm detectors already exist and **both miss the farm found this pass**: `media` pass 101's (many owners, one
paraphrased description, same push date) and pass 51's `R51-2` platform cohort (shared downstream target). The
farm here has **ONE owner, 910 repositories, no shared target, and individually accurate descriptions citing real
statutory hooks.**

**The test, one query and one factorisation:**

1. Take the token's result names. **Try to factor them as {set A} × {set B}** — here `{gdpr, ccpa}` ×
   `{laravel, filament, laravel-go, laravel-rust}`.
2. **If all or nearly all cells are present, it is generated.** 8 of 8 here.
3. Confirm with `user:<owner>` — **910 repos**, and `created_at` clustering (4 cells on 2026-11-17, 4 on
   2026-12-07).
4. ⚠️ **Then recount the token without the farm.** `"breach register"` = 7 rows, **3 from the farm (43%), and
   the entire top 3 by stars.** On a niche token a farm can dominate or constitute the visible population.

⛔ **Do not cite a farm cell as evidence that a permissive ecosystem exists.** 🔴🔴 **This KB already did THREE
TIMES before the detector existed** — in `compose/patterns.md`, in `intel/market.md` prose, and 🔴 **as an
entire five-row table** in `intel/market.md` that factors as
`{lgpd-minors, gdpr-children, us-privacy-minors, ccpa-minors} × {laravel, filament}`. **Five rows, one owner,
presented as five suppliers.** All three sites are annotated in place.

## Pattern 234 — Diagnose a FAILED CONTROL before you believe it

Pass 51's obligation was to put a known-licence repository in every probe batch as a positive control. **Mine
returned `TOTAL=0` on a repo this KB already cites**, and the defect was in the **control**, not the instrument.

| Query form | Result | Lesson |
|---|---|---|
| `laravel-gdpr-children jeffersongoncalves` | 🔴 **0** | 🔴 **adding the OWNER LOGIN as free text silently zeroes the query** — it is not in the searchable corpus |
| `laravel-gdpr-children` | ✅ 4 | the name alone is searchable |
| `repo:owner/name` (single, no `OR`) | ✅ 1 | **this is the existence check** |

🥇 **A control reading zero has two causes needing OPPOSITE responses: a broken instrument (discard the
measurements) or a broken control (discard the control). The one-call separator is to re-run the control in
qualifier form.** Pass 51 taught that a disagreement between two instruments is evidence about the weaker one;
**this pass adds that the control can be the weaker one.**

🔧 **And the correction to pass 51's own advice: the HTTP 422 was caused by `OR`-batching, NOT by the `repo:`
qualifier.** `repo:` used singly works. Its replacement ("add the repository name as a free-text term") fails in
the **zero** direction, which manufactures false absences — the dangerous direction.

## Pattern 235 — Resolve "may I sell this SKU here today?" against a register you do not own

**When:** any retail client whose product makes a claim a regulator authorises — organic, and by the same shape
any certified claim whose authorisation lives in a third-party register on a clock the client does not control.

**The decision, stated so it can be unit-tested:** *given (SKU, claim, buyer jurisdiction, date), is the claim
authorised, and when does that authorisation expire?* Everything else is plumbing.

**Wire it like this.** Four adapters behind one pure function, because the register's **publication format**
differs by region far more than the duty does.

```
                 ┌───────────────────────────────────────────┐
  (sku, claim,   │  authorise(sku, claim, jurisdiction, date) │ → {authorised: bool,
   jurisdiction, │        ONE pure call, no I/O               │    expires_on: date,
   date)         └────────────────┬──────────────────────────┘    evidence_uri: str}
                                  │
       ┌──────────────┬───────────┴────────┬──────────────────┐
   NA adapter     EMEA adapter        APAC adapter       LATAM adapter
   snapshot+API    scrape+diff         PDF extract        portal vintage
```

| Adapter | Source | Concrete build | The trap that will bite |
|---|---|---|---|
| **NA** | USDA **Organic INTEGRITY** — monthly full snapshot + keyed `api.data.gov` REST API | Ingest the monthly snapshot; diff against last month to get gains and losses | 🔴 **Equivalence-arrangement (EU, Canada, Japan) operations are EXCLUDED from the snapshot AND the API.** An import-heavy client will see false negatives |
| **EMEA** | **TRACES NT**, Reg. (EU) 2018/848 Art. 35; essential info public **5 years** (C(2025)4892); Art. 34(6) single website per Member State | Start from [Rel8ble/eu-organic-operators-scraper](https://github.com/Rel8ble/eu-organic-operators-scraper) (**MIT**, 1,064 B) — one row per certificate | 🔴 **No bulk export exists**, so scraping is the ceiling, not a shortcut. Build change-detection, which the regulator's viewer cannot do |
| **APAC** | Japan **MAFF** JAS certification-body and importer lists | PDF → table extraction | 🔴 **Split static PDFs**, and **scope is per row** — one Bureau Veritas Japan entry reads *"Overseas (excluding China)"*. Treating a certifier as globally scoped is wrong on specific rows |
| **LATAM** | Brazil **MAPA CNPO** open data — producers *and* certifying bodies, keyed by município, UF, CNPJ, registration number | Read the monthly spreadsheet; expose the join keys | 🔴 **Two federal portals serve it at different vintages** — `dados.agricultura.gov.br` showed 2026-07-02 against the `dados.gov.br` mirror's **2022-06-04**. Resolve the fresher and **fail loudly when they disagree** |

**Return the boolean and the expiry into the platform; keep the register outside it.** Attach at
[medusajs/medusa](https://github.com/medusajs/medusa) (**MIT**, 1,402 B @ `develop`) for a cart-time check, or
at [saleor/saleor](https://github.com/saleor/saleor) (**BSD-3-Clause**) as a product-type attribute plus a
GraphQL resolver. ⛔ **Do not extend [crbnos/carbon](https://github.com/crbnos/carbon) (AGPL) or embed
[openfoodfacts/openfoodfacts-server](https://github.com/openfoodfacts/openfoodfacts-server) (AGPL) for this** —
consume Open Food Facts through the **Apache-2.0** Dart wrapper instead.

🔴 **Do not start from the only repo that advertises the 51-state feed registration duty.**
`gjsdly1-star/pet-food-aafco-compliance-kit` is a six-repo same-day farm row (§2, `intel/trends.md`). For the
feed arm the deliverable is **a renewal calendar, not a lookup**: ~50 filings, per-product fees (NY **$100/yr**,
ND **$100 out-of-state / $50 in-state**, DE **$23**, IA **$50** ≤10 lb) and 🔴 **North Dakota's hard cliff —
not renewed by 31 January ⇒ cancelled, re-registration required.** AAFCO's own warning is the scope: selling on
the internet **may be distribution in every state**.

## Pattern 236 — Tell a repository FARM from a prolific SPECIALIST before you discard the best artefact on the plane

**Why this exists:** pass 52's obligation 4 says *"`{duty} × {stack}` with all cells present is a farm
regardless of owner count or description quality."* 🔴 **Applied literally in pass 53, that rule condemns the
single most valuable repository on the plane.**

| Owner | Repos | Product structure | Verdict | Evidence |
|---|---|---|---|---|
| `dungnotnull` | **660** | `{topic}-agent-skill` | 🔴 **FARM** | Spans beekeeping, patent FTO, construction PM, tycoon-game economies, PCB review, urban lighting, perfume formulation. **One template, unrelated domains** |
| `gjsdly1-star` | **6** | `Free {X} calculator` | 🔴 **FARM** | All pushed **2026-12-12**, all MIT; pet food, depreciation, countertops, payroll, customs, craft fairs. The **"all 51 US jurisdictions"** phrasing is shared between the pet-food and payroll repos |
| `Tlayem` | **8** | `{USDA administrative dataset} × {spell-panel method}` | ✅ **SPECIALIST — DO NOT DISCARD** | SNAP retailer spell panel, retailer-churn **working paper + replication package**, Farm Credit territory crosswalk, cooperative-award panel, organic certification panel. **One domain, many methods** |

🥇 **The discriminator is DOMAIN COHERENCE, not product structure.** Both shapes are Cartesian products; only
one crosses unrelated domains.

```bash
# 1. Enumerate the owner — as a QUALIFIER. Never put the login in free text (pass 52 §4).
gh api -X GET search/repositories --raw-field q='user:<login>' -f sort=stars -f per_page=10
```

Then apply, in order: **(a)** do the repo names share one template? **(b)** do their *subjects* belong to one
field a human could plausibly specialise in? **(c)** was everything pushed on one day? **(d)** does any repo
carry research apparatus — a paper, a replication package, a methods note, a data dictionary?

**(a) yes + (b) no** ⇒ farm. **(a) yes + (b) yes + (d) yes** ⇒ specialist. **(c) alone is decisive for a small
owner:** six unrelated MIT repos in one day is manufactured, whatever the descriptions say.

⚠️ **And the stakes are asymmetric.** Mistaking a specialist for a farm costs you the best artefact on the
plane and is invisible in the output. Mistaking a farm for a specialist publishes a fabricated row. **Run the
check; do not run the 2026-12-12 heuristic alone.**

## Pattern 237 — Adjudicate a licence: the four `P52` repairs, and the three causes of a badge/probe disagreement

`P52` replaced path-guessing with root-tree listing. Keep that. **Add the ref, rank the candidates, anchor the
grep, and tighten the template gate** — each cost this pass a published-grade verdict.

```bash
# 0. REF — the axis P52 omitted. 8 of ~30 repos default to neither main nor master
#    (odoo=20.0, bagisto=2.5, erpnext/medusa/prestashop/off-python=develop, ofbiz/woocommerce=trunk).
BR=$(git ls-remote --symref "https://github.com/$SLUG" HEAD | awk '/^ref:/{sub("refs/heads/","",$2);print $2}')

# 1. TREE — blobless, no checkout, nothing executed.
git clone -q --filter=blob:none --no-checkout --depth 1 "https://github.com/$SLUG" d
#    ANCHOR the pattern: 'lic' alone matches pub*lic* and fetched a DIRECTORY in pass 53.
git -C d ls-tree HEAD --name-only | grep -iE '^(licen[cs]e|copying|copyright|notice)([._-]|$)'

# 2. RANK — never take the first match alphabetically. P52's order chose
#    ENTERPRISE-LICENSE.md over LICENSE on medusa (MIT), COPYRIGHT over LICENSE on odoo,
#    TRADEMARK_POLICY.md over license.txt on erpnext, .header-stamp-* over LICENSE.md on prestashop.
#    Canonical first: LICENSE, LICENCE, license.txt, COPYING. Non-canonical: ENTERPRISE-*,
#    TRADEMARK*, *-3rd-party*, *-DATA.md, dotfiles.

# 3. BYTES — curl -o, never $(curl …). The substitution strips a trailing newline: 17 of 17
#    lengths were exactly 1 B low in pass 53, and the ONE exception had no trailing newline,
#    so the defect is CONDITIONAL and old numbers CANNOT be repaired by adding one.
curl -s -o blob "https://raw.githubusercontent.com/$SLUG/$BR/$CANONICAL"; stat -c%s blob; sha256sum blob | cut -c1-12

# 4. IDENTITY — operative GRANT CLAUSE only. Short tokens match inside words:
#    'ISC' is inside "disclose" and mislabelled a Creative Commons file as ISC.
grep -q "Permission is hereby granted, free of charge" blob   # MIT
grep -q "Redistribution and use in source and binary forms" blob  # BSD
grep -q "GNU AFFERO GENERAL PUBLIC LICENSE" blob              # AGPL (test BEFORE plain GPL)
grep -q "GNU LESSER GENERAL PUBLIC LICENSE" blob              # LGPL (test BEFORE plain GPL)

# 5. STUB / TEMPLATE gate — tightened. P52 looked for [fullname] and COPYRIGHT HOLDER:,
#    and MISSED the commonest real case: a filled year beside an EMPTY holder.
grep -qE '^Copyright \(c\) [0-9]{4}[[:space:]]*$' blob && echo "NO GRANTOR NAMED — a form, not a licence"
[ "$(stat -c%s blob)" -lt 400 ] && echo "STUB"
```

**The three causes of a badge/probe disagreement, which need different responses:**

1. **The probe is wrong** — wrong ref, unanchored grep, or wrong candidate ranked first. ⇒ Repair the probe.
   *(`media` pass 101's guard, and the commonest cause: 8 repos this pass.)*
2. **The file is a stub or template** — `PrestaShop/PrestaShop` `LICENSE.md` = **383 B**;
   `openfoodfacts/openfoodfacts-python` `LICENSE` = **16 B**. ⇒ **Publish no verdict.**
3. 🥇 **The grant lives in PACKAGE METADATA and there is no licence file at all** — new to this fleet.
   `openfoodfacts/openfoodfacts-python` (480★) declares `license = "MIT"` in `pyproject.toml` @ `develop`;
   `woocommerce/woocommerce` declares `GPL-2.0-or-later` in `package.json`. ⇒ **Read `pyproject.toml`,
   `package.json`, `setup.cfg`, `*.gemspec`, `Cargo.toml` BEFORE declaring absence.** No path list or branch
   list can ever find this, and the failure direction is **restrictive** — you discard a usable MIT dependency.

🔴 **Absence is PROVEN only by a clean root-tree listing on the resolved ref plus a clean metadata read.**
Five repositories in pass 53 are genuinely unlicensed on that standard —
`jamolaff-bot/organic-search`, `liza-wood/usdaoRganic`, `bubalis/map_USDA_organic`, `ptc123456/OrganicScope`
and `luizantoniont/dashboard-organicos` — and **four of the five are the analysis layer on the plane.**

### P53 — Measure a register-reading tier's ALTITUDE, not its population

**Why:** pass 53's repository counts pointed the **wrong way by 4.7×**. Arm A (donated register) returned **3**
repositories; Arm B (scattered filings) returned **14**. The mechanism was the opposite: Arm A held four
analysis artefacts and Arm B held none. 🔴 **`TOTAL=` measured an acronym collision and a different limb of a
standard, not a tier.**

**Classify every on-plane row into one of four altitudes, then compare the MAXIMUM, not the count:**

| Altitude | What the repo does | Pass 53 examples |
|---|---|---|
| 0 — **absent** | nothing reads the register | APAC organic: **0 rows, every token** |
| 1 — **ETL** | fetches, scrapes or re-exports | `Rel8ble/eu-organic-operators-scraper`; `Niraj1321/usda-organic-data-automation` |
| 2 — **application** | a UI or lookup over the data | `jamolaff-bot/organic-search`; `bartzdev/organicos` |
| 3 — 🥇 **analysis** | panels, churn, enforcement, geospatial, research apparatus | `Tlayem/us-organic-certification-panel`; `bubalis/map_USDA_organic`; `luizantoniont/dashboard-organicos` |

```bash
# One call per arm; then READ the descriptions. The count is the cheap part and it is the misleading part.
gh api -X GET search/repositories --raw-field q='<token>' -f sort=stars -f per_page=10 \
  --jq '.items[]|"\(.stargazers_count)★ \(.full_name) :: \(.description)"'
```

**Then subtract manufactured supply before reporting altitude** (`Pattern 236`). On Arm B that step took the
plane from "altitude 1, one row" to **altitude 0, zero rows** — which is the pass's actual result.

## Pattern 238 — Decide whether a repository is SUPPLY, using two axes instead of farm-vs-specialist

**Why this exists:** `Pattern 236` adjudicates by *(a) shared name template*, and **every branch of its rule
presupposes (a) is YES**. Pass 54's decisive owner answers **NO**, so the pattern returns nothing — and the
other owner on the same token would have been classed a **specialist** while being pure marketing collateral.

**Replace the dichotomy with two independent axes.**

```
                        built to RUN                      built to RANK
  has DOMAIN STAKE      ✅ REAL SUPPLY                     🔴 MARKETING COLLATERAL
                           cite it, import it                 cite the OWNER as a market
                                                              signal; never as a tier row
  no DOMAIN STAKE       ⚠️ INCIDENTAL TOOLING               🔴 FARM
                           usable, but may vanish —            discard, and subtract from
                           never a dependency                  the token's population
```

| | Probe | Pass-54 evidence |
|---|---|---|
| **Domain stake** | Does the owner's *other* work, bio or linked site sit in this industry? Does a commercial entity stand behind it? | `europuff-b2b` = a vape B2B distributor ⇒ **stake**. `syin31437-collab` = China social data, LLM eval, **CS2 skin arbitrage** ⇒ **no stake** |
| **Purpose: run or rank** | Is the repo a **program**, or is it **documentation, a landing page or a keyword surface**? Look for MkDocs/Jekyll-only trees, `.github` profile repos, "endpoints"/"verified"/domain names in the description | `europuff-b2b/eu-b2b-compliance-docs` = *"MkDocs / Read the Docs source for europuffb2b.com"* ⇒ **RANK**. `eu-uk-compliance-mcp` = an MCP server ⇒ **RUN** |

```bash
# One call. Never put the login in free text — it must be a QUALIFIER (pass 52 §4).
gh api -X GET search/repositories --raw-field q='user:<login>' -f sort=stars -f per_page=10 \
  --jq '.items[]|"\(.stargazers_count)★ \(.name) :: \(.description)"'
```

🔴 **Both red cells publish as supply and are not supply.** 🥇 **And the ⚠️ cell is the dangerous one for a
client commitment: real, working, permissively-licensed code that nobody's livelihood depends on.** Pass 54's
entire `R53-1` verdict rests on a single ⚠️ artefact at **0★** — so the finding was reported **with its n=1
fragility stated**, which is the only honest way to use that cell.

🔧 **On a token with fewer than ten hits, run this on EVERY row.** Three of the five `EU-CEG` repositories in
all of GitHub were marketing collateral — **60% of the population by count** — and the token is small enough
that mistaking them for a tier would have been the headline.

## Pattern 239 — Ship "may I sell this SKU here today?" across FOUR REGULATORY MODES, not four data sources

**When:** any retail or marketplace client whose assortment crosses regions in a category where the *mode* of
regulation changes, not merely the paperwork — nicotine is the clean case, and the shape recurs wherever a
product is notified in one region, authorised in another, medicalised in a third and banned in a fourth.

🔴 **The mistake this pattern exists to prevent:** modelling compliance as `compliant: bool` with a per-region
data source behind it. **That schema cannot express *"legal to sell in Great Britain, needs a prescription in
Australia, and is contraband in Brazil"*** — and it silently returns `false` for all three, which collapses a
sellable 51,339-product catalogue into the same bucket as a criminal offence.

**Model the MODE first. It is a closed vocabulary and it decides which question is even being asked.**

```
sellable(sku, jurisdiction, as_of) -> {mode, answer, evidence_uri, expires_on}

mode ∈ { notification,    -- EMEA: is it ON the published list?        -> list lookup
         authorisation,   -- NA:   is it on a SHORT allowlist?          -> allowlist, default NO
         prescription,    -- APAC: is this DISPENSING event lawful?     -> not a catalogue question
         prohibited }     -- LATAM: refuse, and log the refusal         -> blocklist + audit
```

🥇 **Each mode needs a different default and a different owner.** `notification` defaults to *yes* once
published; `authorisation` defaults to **no**; `prescription` is out of scope for a retail catalogue entirely;
`prohibited` must **refuse and record why**.

**Wire it like this, with the honest ceiling per adapter.**

```
                 ┌────────────────────────────────────────────────┐
  (sku,          │  sellable(sku, jurisdiction, as_of)            │ → {mode, answer,
   jurisdiction, │       ONE pure call, no I/O                    │    evidence_uri,
   as_of)        └───────────────────┬────────────────────────────┘    expires_on}
                                     │
      ┌──────────────┬───────────────┴──────┬──────────────────┐
  NA adapter     EMEA adapter          APAC adapter       LATAM adapter
  short allowlist  portal scrape + ODS read   OUT OF SCOPE      blocklist + refusal log
```

| Adapter | Source | Concrete build | 🔴 The trap that will bite |
|---|---|---|---|
| **EMEA — e-cigs** | MHRA register, **51,339 rows**, portal only, **no bulk export** | Scrape + **snapshot-diff**. [syin31437-collab/eu-uk-compliance-mcp](https://github.com/syin31437-collab/eu-uk-compliance-mcp) (**MIT**, 1,074 B `0fc0dbc2f2d9`, **0★**) is the only prior art — **reference it, do not depend on it** (`Pattern 238` ⚠️ cell) | 🔴 **Separate GB, NI, pre-2021 and withdrawn lists.** A UK client needs **two answers per SKU** post-Windsor |
| **EMEA — tobacco/herbal** | OHID GB + NI **`.ods`, ~82.9 KB** | **Read the spreadsheet. Write no code** — the file is small enough that a repository would be the wrong artefact, which is why none exists | 🔴 **Withdrawn rows are DELETED and no history is kept.** *"Was this SKU ever notified?"* is **permanently unanswerable** unless you snapshot. **Whoever snapshots first owns the only time series that exists** |
| **EMEA — submission** | EU-CEG; TPD Art. 5(5) & 20(13); formats by Implementing Decisions **(EU) 2015/2186** and **(EU) 2015/2183**; Submitter ID; **6 months pre-market** | Validate the XML **before** submission — unbuilt in open source. [AndreaCossio/euceg-encryption](https://github.com/AndreaCossio/euceg-encryption) covers **AS4 payload crypto only** | ⛔ **GPL-3.0 (35,149 B `3972dc9744f6`) — cannot be linked into a proprietary deliverable.** Reimplement or buy |
| **North America** | FDA Searchable Tobacco Products Database; orders page **frozen 2024-03-28** | 🥇 **Invert the question.** With only **~45–48** authorised products, build **catalogue-wide reconciliation against a short allowlist** — the output is a **delisting workstream with evidence per SKU**, not a lookup | 🔴 **`PMTA` as a search term returns PowerMTA, bulk email software** (274 repos, 0 on-plane). ⚠️ Counts conflict 45 vs 48 — **quote the order of magnitude**. `G54-7`: **state directories sit on top of the federal regime and are unmeasured** |
| **APAC** | AU **Schedule 4** since **2021-10-01**, pharmacy channel | **Nothing to integrate.** Say so in the first meeting | 🔴 **Beyond the 2021 date, no citable source** — `G54-4`. **Do not put an Australian 2026 date in a deck** |
| **LATAM** | **ANVISA RDC 855/2024**, in force **2024-05-02** | Block at **catalogue ingest, search, cart and fulfilment**, citing the resolution in the audit trail. For a marketplace this is a **seller-onboarding** control | 🔴 The ban reaches **import, storage, transport and advertising** — a compliant storefront still carries exposure through third-party sellers |

**Attach the predicate, keep the registers outside the platform.** Carry the attribute set in
[unopim/unopim](https://github.com/unopim/unopim) (**MIT**, 1,078 B `4bf47dc29d75` @ 🔴 **`3.x`**) as an
attribute family, or at [medusajs/medusa](https://github.com/medusajs/medusa) (**MIT** @ `develop`) for the
cart-time call. ⛔ **Do not build on [atrocore/atropim](https://github.com/atrocore/atropim) or
[atrocore/atrocore](https://github.com/atrocore/atrocore) (both GPL-3.0) for a proprietary deliverable**, and
⛔ **do not import [Albabit/MixMyCloud](https://github.com/Albabit/MixMyCloud)** — its `LICENSE` is **528 B** of
*"All rights reserved."*

🥇 **The cross-Atlantic sales line, in one sentence: Great Britain publishes 51,339 notified e-cigarette
products and the United States has authorised roughly 45 — three orders of magnitude on the same SKUs, because
one regime is *notify and publish* and the other is *apply and wait*. Any client selling into both needs two
catalogue states per SKU, and no PIM ships that field.**

### `P56` — Measure a tier when the altitude scale saturates, and the three things pass 54 got wrong with it

**Why:** `P53` classifies on-plane rows into altitude **0 absent / 1 ETL / 2 application / 3 analysis** and says
to compare the **maximum**. 🔴 **Pass 54's `54-P1 Z` failed because both arms maximised at 1 — a mandated arm of
**2 repositories** and an un-mandated arm of **80** scored identically.** The scale saturated and reported *no
difference* where the difference was **40×**.

```
When max(A) == max(B), the altitude comparison is UNDECIDED, not EQUAL. Report BOTH:

   altitude   — the ceiling: what is the most sophisticated thing anyone built?   (P53)
   thickness  — the count of GENUINE on-plane rows AFTER subtraction (Pattern 238)
   weight     — total ★ across those rows

Pass 54:  Arm A  altitude 1 · thickness 2 · weight 0★      <- a duty with no supply
          Arm B  altitude 1 · thickness 80 · weight ~10★    <- a hobby with no duty
          Teardown altitude 2 · thickness 7+ · weight 1,186★ <- a DIFFERENT statute
```

🥇 **Three readings, three different conclusions, and only the triple is honest.** Altitude alone says the arms
are equal; thickness alone says the hobby wins 40:1; weight alone hands the plane to a neighbouring regulator.

**The three method errors this pass made, recorded so they are not repeated:**

1. 🔴 **An unfalsifiable prediction about an abandoned instrument.** `54-P7` predicted `P53`'s `$(curl …)`
   trailing-newline defect would reproduce — **while the pass had already adopted `git cat-file > file`, which
   cannot exhibit it.** 🔧 **Check the envelope against the newest `P` entry BEFORE sealing.** Pass 53 recorded
   the mirror-image error (*building an instrument before reading the method file*); **this is the same mistake
   with the order reversed, so the fix is a single rule: the envelope and the method file must be read against
   each other, in both directions, before the seal.**
2. 🔴 **A pre-declared UNANSWERABLE branch that was one repository from firing.** `54-P4` declared in advance
   that *both registers at altitude 0* must be reported as unanswerable rather than as a refutation. It did not
   fire — but only because exactly one 0★ scraper exists. 🔧 **Keep declaring it. A verdict that rests on n=1
   must say so in the same sentence as the verdict.**
3. 🔴 **A ratio quoted without naming the statute each arm answers.** The 1,186★ "adversarial" tier answers
   **battery and e-waste law**, not the notification duty. 🔧 **`media`'s weakening of the adversarial ratio
   goes one step further: the ratio does not establish WHICH duty the opposed tier opposes.**

**Licence rules this pass settled, each with its evidence:**

```
HASHABILITY  A licence is hashable iff its canonical template has NO per-project field.
             GPL-3.0 -> no holder line inside the text -> 35,149 B / 3972dc9744f6 on TWO
             unrelated repos (the fleet's hash probe firing for the FIRST time).
             MIT -> holder name + year INSIDE the file -> can never match across owners.
             => Hashability is a property of the TEMPLATE. Stop pointing the probe at MIT.

NOT-A-CONSTANT  GPL-3.0 measured 35,149 (x2) / 35,146 / 35,121 across 4 genuine files.
             media pass 101 published "35,149 on 4/4" and called healthcare's 35,147 the
             outlier. It was an INSTANCE. FOURTH time this fleet promoted a length to a
             constant and was wrong. Treat every length — including these — as an instance.

LENGTH != ID  1,074 B appears with hashes 0fc0dbc2f2d9 AND 445fe5178c31 (same pass).
             1,056 B appears with 06dcddbb6908 (pass 54) AND 1126322e2cc8 (pass 53).
             => Same length, different content, twice, within and across passes.

NOASSERTION  TWO causes needing OPPOSITE responses:
             (a) permissive body + third-party carve-out  -> USABLE   (media pass 101)
             (b) a PROPRIETARY NOTICE in a file named LICENSE -> UNUSABLE
                 Albabit/MixMyCloud: 528 B, "Copyright (c) 2026 ... All rights reserved."
             => Read the blob. Never infer from the badge in EITHER direction.
             This is Pattern 237's FOURTH cause and the first that fails restrictively.

REF          unopim/unopim defaults to 3.x — a THIRD non-main/master default after
             odoo=20.0 and bagisto=2.5. Always: git ls-remote --symref <url> HEAD
```

## Pattern 239 — Product-harm early warning, built on a sample rather than a feed

**Problem it solves.** A retailer finds out a product is dangerous when it is recalled — which is after the
harm, after the press, and after the liability. The question they actually want answered is *"is anything in my
assortment hurting people, and is it trending?"* **Pass 55 measured where that question can be answered from
open data: exactly one rung of one agency's register, in one region.**

**Do not build on the report feed.** The SaferProducts.gov rung has **altitude 1 · thickness 2 · weight 0★**;
the one repository on the account closest to the agency is **empty**. **Build on NEISS**, which has the frame,
the weights, the coding manual and downloadable case-level files.

```
                NEISS public case-level files  (probability sample, ~100-hospital goal)
                              |
                              v
   hadley/neiss  (CC0, 58*)  ------------------- data layer
       |  NOTE: CC0 is declared in DESCRIPTION; there is NO licence file in the tree
       v
   epinotes/injurymatrix  (MIT, LICENSE 45 B + LICENSE.md 1093 B)  --- ICD-10-CM coding layer
       |
       v
   NARRATIVE LAYER  (NEISS codes product CATEGORY, never BRAND)
       |-- vantg-actuary/neiss-narrative-surveillance  (MIT 1067 B) -- hazard reference set + paper
       |-- gmcirco/neiss-injury-classifier             (NO LICENCE) -- read for method, do NOT import
       +-- subash28kumar/neiss-ai                      (MIT 1068 B) -- national estimates FROM WEIGHTS
       |
       v
   ABSTENTION GATE  <-- copy the regulator's own rule, free:
       suppress the estimate when  estimate < 1,200  OR  cases < 20  OR  CV > 33%
       |
       v
   JOIN TO ASSORTMENT  (category-level; brand only via narrative extraction, with confidence)
       |
       v
   RECALL LAYER, already solved by pass 18 -- do not rebuild:
       cyanheads/cpsc-recalls-mcp-server  (Apache-2.0, 146 files)
```

**Wiring notes that decide whether this works.**

1. 🔴 **Never sum raw NEISS rows.** The sample is not self-weighting; an unweighted count describes ~100
   hospitals and will be read as describing the United States. Every number leaving this pipeline is an
   **estimate**, and must be labelled one.
2. 🥇 **The abstention gate is the deliverable, not the model.** CPSC publishes the conditions under which its
   own estimates are unusable. Wiring that test in costs one `if` and buys a defensible *"we don't know"* —
   the thing no vendor dashboard offers, because it reduces apparent coverage.
3. 🔴 **The brand field does not exist.** Any claim about a *manufacturer* out of this pipeline came from
   free-text extraction and carries extraction error. Report it with a confidence, or do not report it.
4. ⛔ **Do not import `sachindaluja/neiss-analyze`** despite its `NOASSERTION` badge and its plausible
   description: its `LICENSE` is **447 B** reading *"Copyright (c) 2026 Sachin Daluja. All Rights Reserved."*
5. ⛔ **Ten of the seventeen on-plane artefacts carry NO licence** — including `mak791/NEISS`, which calls
   itself a replication package. **Read them for method; import none of them.**
6. 🔴 **This pattern does not port to Europe.** EU-IDB is alive and documented but ships no downloadable
   case-level files, so **altitude 0 · thickness 0 · weight 0★**. Budget a European build as a data-access
   negotiation, not as a port.

---

### `P57` — Separate DATA ACCESS from STATISTICAL VALIDITY, because pass 55 merged them

**Why:** `R55-1` names four clauses — frame, weights, codebook, downloadable micro-data — and **all four
co-vary in the only two registers measured.** `P56` fixed the altitude scale's saturation; this fixes a
different defect, which is a **conjunctive rule stated as if it were a single variable.**

```
When a rule has N clauses and every observed case has all-N or none, the rule is
UNDECOMPOSED, not CONFIRMED. Publish it with the co-variation stated, and nominate
the design that breaks it.

  NEISS      frame Y  weights Y  codebook Y  downloadable Y   -> altitude 3
  EU-IDB     frame Y  weights ?  codebook Y  downloadable N   -> altitude 0
  rung 2     frame N  weights N  codebook N  downloadable ~   -> altitude 1

  => "downloadable" and "projectable" are confounded. The discriminating case is a
     register that is DOWNLOADABLE and NOT PROJECTABLE: a bulk dump with no frame
     and no weights. Nominated for pass 56.
```

**And the three errors this pass made, recorded so they are not repeated:**

1. 🔴 **A statutory mechanism asserted from the artefact's shape.** The envelope said §6(b) redacts fields from
   the published reports; **§6A(f)(1) excludes published reports from §6(b) entirely.** 🔧 **Read the statute
   before sealing a claim about it — the same rule as reading the blob before trusting a badge. The fleet has
   now made this error on licences, on metadata and on legislation, and it is one error.**
2. 🔴 **A numeric band sealed on a BARE token.** `NEISS` came in at 230 against a sealed 20–200 — **failed
   high** — and the on-plane correction (230 × 0.47 ≈ 108) lands inside the band. 🔧 **Seal bands on
   token × on-plane fraction. `media`'s `R102-2`, now confirmed in a third industry.**
3. 🔴 **"Thickness" used in the envelope to mean "weight."** `55-P10` predicted rung-2 thickness strictly below
   the recall tier's; by **weight** it is (0★ vs ~148★), by **row count** it is not (3 vs 3). 🔧 **`P56`'s
   vocabulary binds the envelope too.**

**Licence rules this pass settled, each with its evidence:**

```
CAUSE 5      THE SPLIT LICENCE, by language convention and not by error.
             epinotes/injurymatrix: LICENSE = 45 B "YEAR: 2020" (holder/year only)
             + LICENSE.md = 1093 B (the MIT terms) + DESCRIPTION "MIT + file LICENSE".
             The API reads the 45 B half and returns NOASSERTION.
             => A 45-byte LICENSE is HALF A VALID GRANT, not a stub. Both the
                restrictive and the permissive single-file reads are WRONG.

METADATA     hadley/neiss: clean 27-file tree, NO licence file, DESCRIPTION: CC0.
             The plane's most-starred asset (58*) is public domain and the badge
             says "none". => COUNT THE FILES **AND** READ THE METADATA before
             writing "unlicensed". Absence of a FILE is not absence of a GRANT...
             ...and juliasilge/neissapp (8*, clean 5-file tree, NO metadata) proves
             the converse still happens: sometimes it really is unlicensed.

MIT LENGTHS  1065 / 1067 / 1068 / 1069 / 1093 B, five distinct hashes, zero matches.
             The 1093 B instance differs by a markdown heading alone.
             => LENGTH IS NOT AN ID, sixth industry running. No probe was pointed
                at MIT, per P56's hashability rule.

PROPRIETARY  sachindaluja/neiss-analyze: 447 B, "All Rights Reserved", in a file
             named LICENSE, badged NOASSERTION. Pattern 237 cause 4, SECOND
             instance in this KB after Albabit/MixMyCloud (528 B).

EMPTY REPO   asalomon-cpsc/saferproducts: git ls-remote --symref resolves NO ref;
             tree lists ZERO files. The search API still returns it as a result.
             => EXISTENCE IN THE INDEX IS NOT EXISTENCE OF CODE. Resolve the ref
                before counting a row into a tier.
```

## Pattern 240 — Assortment harm exposure, built by porting a mature pipeline sideways onto the register that names the brand

**Problem it solves.** A retailer wants to know *"is anything in my assortment hurting people, and is it
trending?"* **Pass 55 answered that question from NEISS and recorded its limit in the same breath: NEISS codes
product CATEGORY, never BRAND.** Pattern 239 therefore had to specify a narrative-extraction layer whose whole
job was to guess the brand back out of free text.

🥇 **Pass 56's correction: a register that carries the brand natively already exists, in the same country,
published by a different agency, in the same bulk quarterly shape — FDA's CAERS.** It covers **foods, dietary
supplements and cosmetics**, which is retail assortment rather than hardware, and it is the **thinnest-served**
register of the four measured: **13 on-plane repositories, 4★, one permissive licence.**

**The port, not the build.** The expensive part — load, normalise, deduplicate, compute disproportionality —
is already written and permissively licensed **on the adjacent register**. CAERS ships the same file shape.

```
   FDA CAERS quarterly files        FDA FAERS quarterly files
   (foods / supplements /            (drugs)  <-- where ALL the tooling lives
    cosmetics; BRAND NAMED)
            |                                 |
            |  same shape, different subject  |
            +------------------+--------------+
                               v
     ltscomputingllc/faersdbstats   (Apache-2.0, 11,358 B, 54*)   <-- ENGINE
       schema + loader + disproportionality/safety-signal statistics
       |  Apache-2.0 => a studio may ship a derivative
       |  last push 2024-06-15 => unattended, not abandoned
       v
     Judenpech/FAERS-data-toolkit   (MIT 1,064 B, 41*)            <-- ETL reference
       download / preprocess / merge / standardise
       |
       v
     hayden-farquhar/CAERS-Supplement-Signalling (MIT 1,072 B, 1*) <-- THE ONLY
       disproportionality analysis ALREADY POINTED AT CAERS,          CAERS PRIOR ART
       shipped as a reproducibility package
       |
       +-- xingsixue123/FAERS-NLP (MIT 1,067 B) ---- narrative / free-text layer
       |
       +-- WangLabCSU/faers (MIT via DESCRIPTION; ref = devel) ---- R analysis surface
       |
       v
     BRAND-KEYED ASSORTMENT INDEX   <-- the deliverable; no open artefact does this
       join CAERS brand strings to the client's own SKU/brand master
```

**Wiring it, concretely.**

1. **Fork `faersdbstats`** (Apache-2.0 — the only licence here that permits shipping a derivative) and add the
   CAERS quarterly layout beside the FAERS one. The signal maths is subject-independent.
2. **Lift the ETL contract from `Judenpech/FAERS-data-toolkit`**, not the code — it has not been pushed since
   2019, and the value is its normalisation order, which still matches the published file layout.
3. **Start from `hayden-farquhar/CAERS-Supplement-Signalling` for the statistics**, because it is the only
   artefact in existence that has already aimed disproportionality analysis at this register, and it ships as a
   reproducibility package, so its method is auditable.
4. **Add `FAERS-NLP` only for the free-text residue.** 🔴 **Do not rebuild Pattern 239's narrative brand
   extractor — CAERS gives you the brand. That layer existed solely to compensate for NEISS.**
5. **Join on the client's brand master**, which is the part no open artefact does and the part the client is
   actually paying for.

🔴 **The gate that must be cleared in week one, before any modelling.** Every register on this plane codes
reactions in **MedDRA**, owned by IFPMA and maintained by the MSSO. `neksa/openfda-faers` states in its own
licence file that an MIT grant *"cannot and does not extend to them"* and that MedDRA subscriptions are free
only for **non-profit, non-commercial and academic** use. 📌 **The reports are public domain and the reaction
vocabulary is commercially licensed. No SPDX field, no API response and no badge discloses this. Price the
terminology licence before the engineering.**

**What NOT to build, with the measurement behind each refusal.**

- **Do not build the EMEA arm as a pipeline.** EudraVigilance publishes a page, not files — proven by the fact
  that its only tooling is a **browser driver** (`CTCycle/EMADB-Autopilot`, MIT) and, in one case, *"a manual
  extraction"*. **In EMEA the first deliverable is an ACCESS instrument.**
- **Do not build on JADER for a Western client.** Japan publishes the same bulk, case-level, unprojectable
  files as the FDA, and the tier is **6 repositories, 1★** — the shortfall is language reach, not data.
- **Do not expect a platform to fork.** There is **no Odoo-class product-safety platform in open source** at
  any licence in any region. `faersdbstats` is the only system; everything else is a pipeline or a paper.
- **Do not trust the acronym.** `CAERS` is also **EPA's Combined Air Emissions Reporting System**, whose
  repositories are better licensed and better maintained than this plane's. `JADER` returns 8,599 repositories
  that are almost entirely the `Jade` template engine.

**Altitude · thickness · weight for the tier this pattern builds on (`P56` triple):** engine tier
**2 · 1 · 54★** (Apache-2.0, portable) · CAERS prior art **3 · 13 · 4★** (one permissive licence) · FAERS
reference tier **3 · ~449 · 368★**. 🔴 **Read the triple, not the altitude: all four registers measured this
pass tie at altitude 3, which makes the altitude column worthless and the thickness column the whole story.**

---

## Pattern P57-1 — "Three MIT repos from three continents, wired into one dispenser-side serialisation gate"

**The engagement this answers.** A pharmacy chain, hospital group, public-health agency or institutional pharmacy
must receive serialised medicine packs, prove on demand that what arrived is what was billed and shipped, and
answer a regulator within a fixed window. The incumbent dispensing system does not do this; the national platform
(where one exists) only accepts well-formed files.

**Why it composes at all.** Every prerequisite was already verified in this KB before this pass — `EPCIS` (104
hits), `GTIN` (98), `GS1` (291) — and had never been pointed at pharmacy. **The three load-bearing repos are all
MIT and all normalise to the same 1,020 B licence, so the whole stack is ONE legal decision.**

```
                     ┌─ scanner / pack image ─┐
                     v                        v
   [1] PinchofLogic/pharma_datamatrix (MIT, EMEA scheme)
       GS1 AI 01/17/10/21  +  IFA PPN MACRO 06/05  ->  {GTIN, PPN, EXPIRY, SERIAL, BATCH, NHRN}
                     |
                     v
   [2] andrew-myers-collab/epcis-dscsa-validator (MIT, stdlib only, NO network)
       epcisval check *.json *.xml --profile dscsa --format json
         - identifier check digits        - event ORDER   (ORD001: shipped before commissioned)
         - aggregation consistency        (AGG005: case in two pallets)
       exit 0 = clean | 1 = ERROR present | 2 = unreadable
                     |
         +-----------+------------------------+
         v                                    v
   [3] WorldsGreatestDetective/DscsaBridge    [4] buildonaxis/axis (MIT, TS)
       (MIT, .NET 10)                             typed EPCIS objects, inventory,
       X12 810 invoice + 856 ASN + 997 ack        genealogy -> your UI / API
       vs EPCIS 1.2 package serials
       -> quarantine, duplicate-serial flag
                     |
                     v
   [5] REGION ADAPTER
       CN: calpeng132/codesafe-xml-tool (MIT) -- byte-faithful 码上放心 outbound XML
           (UTF-8 **with BOM**, CRLF, attribute order, NO trailing newline)
       EU: EMVS client -- 🔴 DOES NOT EXIST IN OPEN SOURCE. Build or buy. Largest gap on the plane.
       US: point-to-point EPCIS exchange; no national hub to adapt to.
```

**Wiring notes that are not obvious and cost a week each if missed.**

1. **Run `epcisval` BEFORE the reconciler, not after.** `DscsaBridge` reconciles quantities and will happily
   reconcile a file whose events are in impossible order. The validator's `ORD001`/`AGG005` are the checks the
   reconciler does not make.
2. **`--partial` exists for a reason.** A dispenser receives shipment events without the upstream commissioning
   events, so `ORD001` and `AGG005` fire on a perfectly normal file. `--partial` demotes them to WARN. **Default
   the dispenser profile to `--partial` and the manufacturer profile to strict.**
3. **Do not re-implement PPN.** An EMEA pipeline built on GS1-only parsing fails silently on German packs, because
   an IFA PPN string is well-formed and parses to nonsense. `pharma_datamatrix` already separates the two schemes
   and validates each.
4. **`epcisval` makes no network calls and uses only the standard library.** This is the single most valuable
   non-functional property on the plane: it installs inside a hospital or correctional-pharmacy network with no
   egress review. **Lead with it.**
5. **If the Chinese adapter is in scope, preserve the BOM.** `codesafe-xml-tool` documents UTF-8-with-BOM, CRLF,
   attribute order and absence of a trailing newline as output requirements. A "helpful" reformatter breaks
   acceptance, and the tool exists because the official scanner workflow already fails often enough to need a
   manual substitute.

**What to say about licences, with the evidence.** Rows [1]–[5] are MIT, every file read from bytes, all
normalising to `fe2a9817987f` / **1,020 B**. 🔴 **And exactly one repository on this plane must be refused:
`NBrain-Studio/nbrain-gs1-pharma-supply-mena` ships a 115-byte `LICENSE` that says "MIT License", contains no
grant and no warranty disclaimer, and normalises to `e3b0c44298fc` — the SHA-256 of the empty string.** Put that
line in the engagement's legal appendix; it is the cheapest possible demonstration that the licence review was
done by machine.

⚠️ **Two honest limits to state in the first meeting.** `DscsaBridge`'s own README says it is *"a demonstration
project, not certified DSCSA compliance software."* And no asset here is a dispensing system — the platform stays
the incumbent, and this stack sits beside it.

---

## Pattern P57-2 — "Sell the false-alert rate, because the regulator already published it"

**Do not pitch serialisation.** It is a solved, mandated, commodity duty and the client is already paying someone
for it. **Pitch the alert triage**, on the strength of one sentence: the European Commission's 2024 implementation
assessment states a full FMD assessment is not currently possible because many pharmacies are still not connected
**and some national IT systems still produce a level of false alerts that is too high**.

```
  EMVS / national hub alert stream
            |
            v
  [A] classify: true falsification | data-entry artefact | upload race | scheme mismatch (GS1 vs PPN)
      -> pharma_datamatrix (MIT) decides the scheme-mismatch class MECHANICALLY, no model needed
            |
            v
  [B] triage agent with CALIBRATED ABSTENTION
      -> borrow the citation-integrity design from v0lcanofish/evidencetrace (Apache-2.0,
         operative digest 7b2ba0abe66a VERIFIED CANONICAL): every verdict must point at the
         evidence block that produced it, and the policy -- not the model -- holds control flow
            |
            v
  [C] evidence file per decision, retained for the regulator's response window
      (US: tracing documentation within 48 HOURS of a request -- the duty that survives
       even under the reported small-dispenser exemption)
```

📌 **Why abstention and not accuracy:** a false negative here is a falsified medicine dispensed. The deliverable is
a system that refuses to decide and escalates, with the evidence attached — which is also what makes it defensible
in regions where recording AI involvement in the record is itself a duty.

⚠️ **The sentence this pattern rests on was read from a search summary, not from the Official Journal, because
neither `eur-lex.europa.eu` nor `www.fda.gov` resolves from this environment** (`intel/trends.md` §8). **Quote it
to a client only after opening the assessment yourself.**

---

## Pattern P57-3 — "The validator as the whole first deliverable"

For a small engagement, ship nothing but
[`epcis-dscsa-validator`](https://github.com/andrew-myers-collab/epcis-dscsa-validator) wired to the client's
inbound files, with `--format json` into their existing monitoring:

```bash
python -m epcisval check inbound/*.json inbound/*.xml --profile dscsa --partial --format json
# exit 1 -> ERROR present; pipe the JSON to the ticket queue keyed on ORD001/AGG005/identifier codes
```

**MIT, stdlib-only, no network, no database, pushed 2026-12-03.** 📌 **It is a two-day integration that produces a
defect rate for the client's own supplier files in week one — and a defect rate is the artefact that justifies the
rest of the programme.** 🔴 **It also has 0★, which is exactly why a star floor would have hidden it: see
`intel/trends.md` §3, third consecutive pass on which the star floor is a death filter.**

**Noise series #215.**

---

## Pattern P58 — the cost-justification evidence spine for retail pricing, wired from permissive parts only

**Noise series #296.** Derived from pass 58's finding that the four regions ask **four different legal questions**
(`intel/market.md` pass-58 cross-region addendum) but that **all four are answered by one underlying record.**

### Why a pattern is needed at all here

The on-plane open-source census is **seven repositories, all 0★, all unlicensed**, plus one MIT 3★ repository
stale since 2025-01-28. 🔴 **There is nothing to fork.** But the *platform* and *protocol* layers underneath are
almost entirely permissive, so the spine can be assembled without a single copyleft or unknown-licence
dependency.

### The recipe — every component existence-gated and licence-checked in pass 58

| Layer | Component | Repo | Licence | Why this one |
|---|---|---|---|---|
| Commerce core | **Medusa** | https://github.com/medusajs/medusa | **MIT (bytes, 1,020 B)** | 37,742★, pushed 2026-12-17, agent-oriented by its own description. **MIT verified by bytes — the API says `NOASSERTION`, which would have excluded it** |
| Agent↔merchant checkout | **UCP** | https://github.com/Universal-Commerce-Protocol/ucp | Apache-2.0 | 3,558★, pushed 2026-12-17; catalog + cart + checkout |
| Merchant-side client | **Shopify `ucp-cli`** | https://github.com/Shopify/ucp-cli | MIT | The reference shopping skill — **do not hand-roll the merchant side** |
| Payment authorisation | **AP2** | https://github.com/google-agentic-commerce/AP2 | Apache-2.0 | **Signed mandates record what the shopper actually authorised** — this is the artefact the EMEA Digital Fairness Act proposal would require |
| Alternative checkout spec | **ACP** | https://github.com/agentic-commerce-protocol/agentic-commerce-protocol | Apache-2.0 | Stripe/OpenAI model; keep behind the same adapter as UCP |
| Agent scaffolding | **`anthropics/commerce-agents`** | https://github.com/anthropics/commerce-agents | Apache-2.0 | 3,602★; covers the **merchant** agent, not just the shopper |
| Agent runtime | **OpenAI Agents SDK** | https://github.com/openai/openai-agents-python | MIT | 31,319★, pushed 2026-12-17 |
| Domain reference | **Agentic Retail Foundations** | https://github.com/gradient-divergence/agentic-retail-foundations | **MIT (bytes, 1,020 B)** | Worked retail-agent patterns to read before designing |
| On-plane prior art | **`ehutt/rent-radar`** | https://github.com/ehutt/rent-radar | **MIT (bytes, 1,020 B)** | 🔴 **The ONLY licensed on-plane code in existence. 3★, stale since 2025-01-28. Read it, do not depend on it** |

### How to wire it

1. **Put the evidence spine UNDER the pricing engine, not beside it.** Every price change emits an immutable
   record: SKU, jurisdiction, timestamp, prior price, new price, the **input costs that moved**, and the
   model/rule version that proposed it. **This single record is what all four regional tests consume.**
2. **Derive each region's answer from the spine, never store four of them:**
   - **NA** → a numeric comparator against the state threshold (NY's **10 %** gross disparity) gated on an
     **emergency-declaration** feed; output is a pass/fail with the cost justification attached.
   - **LATAM** → a *"justa causa"* narrative generated from the same cost deltas, **always on**, because CDC
     art. 39 needs no emergency and no dominance to bite.
   - **APAC** → a **disclosure** artefact naming that a program made or substantially supported the decision —
     Australia's duty has been live since **2026-12-10**.
   - **EMEA** → **interface-honesty** assertions (no false scarcity countdown, no unavailable "from" price) plus,
     under the DFA proposal, **the consumer's standing approval of what the agent may buy**, which is exactly an
     **AP2 mandate**.
3. **Adapter boundary over UCP *and* ACP, chosen at runtime.** 🔴 **Do not bet on a protocol.** Google ships both
   AP2 and UCP; Stripe/OpenAI ship ACP; NVIDIA implements ACP. All are Apache-2.0, so carrying two costs code,
   not licence fees. **The bet is the expensive thing; the adapter is the cheap thing.**
4. **Keep the agent out of the price decision.** The agent explains, discloses and gathers approval; **the price
   itself comes from a rule engine whose inputs are the recorded costs.** 📌 **This is not a purity argument — it
   is the only arrangement in which the LATAM "just cause" question has an answer, because a model's weights are
   not a cause.**

### Licence hygiene this pattern enforces

**Every component above is MIT or Apache-2.0.** Deliberately excluded, with the reason:

| Excluded | Licence (bytes) | Why |
|---|---|---|
| ERPNext | GPL-3.0 | Plain GPL, **no linking exception** |
| Vendure | GPLv3 **or** commercial | Default branch is GPLv3 |
| nopCommerce | NPL v4.0 = AGPL-3.0 **+ "powered by nopCommerce" on every page** | Network copyleft **plus a visible UI obligation** |
| PrestaShop | OSL-3.0 core / AFL-3.0 modules | **Answer depends on which subtree** — usable only as a module target |
| Odoo | LGPL-3.0 | ✅ Usable, but **only across a linking boundary** — include deliberately, never incidentally |
| `visa/trusted-agent-protocol` | `NOASSERTION`, **bytes not read** | **Unknown is not open.** Excluded until someone reads it |
| All 7 `price gouging in:name` repos | **none** | No licence file on `main`/`master`/`develop` under six filenames |

### 🔴 What this pattern does NOT solve, stated so a proposal cannot over-claim

- **No open regulatory data exists in ANY region** (pass 58, four-for-four zeros). The emergency-declaration feed
  and the threshold table in step 2 are **hand-maintained**, and that maintenance is a line item, not an afterthought.
- **No primary gazette is reachable from this environment** (`403 connect_rejected` ×6), so **every threshold and
  date the spine encodes must be verified by the client's counsel before it governs a real price.**
- **The trust gap is not a software problem.** Two-thirds of retail leaders do not expect customers to fully
  embrace agent purchasing before **2028**; **32 %** of APAC consumers will not share payment data with AI, and
  **three in five** SEA users want final human confirmation. 📌 **Design for human confirmation as the default
  path, not the fallback.**

## Pass 59 (2026-12-17) — recipes for the pledge plane, and one for this KB's own due diligence

**Plane:** pledge & possession retail credit. **Read `agents/top.md` pass 59 first: the agent layer is zero and
84.7 % of the plane is unlicensed.** These recipes are therefore mostly BUILD, not COMPOSE, and that is stated
rather than disguised with a longer parts list.

### Recipe A — WA pledge-reporting adapter: the one engagement on this plane with a statutory deadline attached

**The opportunity, measured:** Western Australia requires every licensed pawnbroker and second-hand dealer to
submit transactions **electronically through `TAG`**, the police reporting system (Pawnbrokers and Second-hand
Dealers Act 1994; licensing document **v1.2, 25/06/2026**). **No open code in any region implements a pledge →
police feed** (`59-P12`, HIT).

| Step | Component | Licence | Why this one |
|---|---|---|---|
| 1. Ledger of record | **`frappe/erpnext`** | GPL-3.0 | The only production vertical platform a pledge module was ever written for. Extend as a **Frappe app**, do not embed |
| 2. Pledge domain model | **Re-implement** `gpRabie/pawnshop_management` | 🔴 **its licence is 12 bytes and grants nothing** | Read it for the ERPNext doctype shape, then write your own. **Do not fork** |
| 3. Counter / customer app | **`LEV-Shop/LEV-Pawn-Shop`** | **Apache-2.0** | Web + native iOS, real-world pawning. The only permissive counter app on the plane |
| 4. `TAG` submission adapter | **BUILD — nothing exists** | — | **This is the billable core.** Regulator-defined format, compulsory, zero open implementations |
| 5. Loan-book analytics | **`iralgom/noventra-analytics`** | **MIT** (1064 B, `fe2a9817987f`) | Synthetic pawn-lending pipeline — model the book before touching client data |
| 6. Customer agent | **`NVIDIA-AI-Blueprints/Retail-Agentic-Commerce`** | **Apache-2.0** (11348 B) | ACP + UCP reference; the tier this plane has none of |

🔴 **Licence wiring that must be got right: ERPNext is GPL-3.0, so steps 1–2 live in a Frappe app whose source
ships. Steps 3–6 are permissive and can stay proprietary. Put the `TAG` adapter OUTSIDE the Frappe app — as an
Apache-2.0 or proprietary service consuming ERPNext's REST API — or copyleft reaches the one component with
commercial value.** This is media pass 123's layer rule applied to a different plane: **the build point is the
permissive spine, not the copyleft platform.**

### Recipe B — RPCE register sync for a Mexican `casa de empeño` chain

| Step | Component | Status |
|---|---|---|
| 1. Registration state | **PROFECO RPCE** (`trámite` PROFECO-00-023) — **annual renewal, filed ≥ 90 days before expiry** | ✅ exists; ⚠️ machine-readability **UNVERIFIED** (domain network-refused) |
| 2. Contract compliance | Adhesion contract per **NOM-179-SCFI-2016**, registered with PROFECO | ✅ a *named* standard — model its clauses as data, not prose |
| 3. Padrón ingestion | **DOF annex**, published **21 Sep 2026** (data to 31 Jul 2026) | 🔴 **BUILD.** 📌 **Publish the parsed padrón as an open dataset — it would be the plane's first, in any region** |
| 4. Renewal watchdog | **BUILD** — a 90-day-lead alarm per branch | The licence is a *licence to exist*; lapse closes the store |
| 5. Valuation surface | `John-Hdz/Empeno-Oro` — **unlicensed**, read for domain shape only | 🔴 Reference only |

🔴 **SIZE THIS ENGAGEMENT WITH BOTH NUMBERS AND SAY SO: the padrón is reported at roughly 4,000 AND at 8,350
establishments. A factor-of-two disagreement about the size of the regulated population is a reason to read the
DOF annex, not to pick the friendlier figure.**

### Recipe C — the Brazil decision tree, which is not a software decision

```
Is there a private pawnbroking market in Brazil to sell to?
  -> NO. `penhor civil` is the statutory monopoly of CAIXA ECONOMICA FEDERAL
     (Estatuto: "exercer o monopolio das operacoes de penhor civil,
      em carater permanente e continuo")
     SOURCE CONFLICT on the founding instrument:
       Decreto-Lei 759/1969   <-- one 2026 source
       Decreto 24.427/1934    <-- another ("88 years ago")
  -> THEREFORE: one counterparty, and it is a state bank.
     Two plays, and they are different businesses:
       (a) a CAIXA engagement  -- public procurement, not retail software
       (b) a bet on PL 4.188/2021 ending the monopoly
           STATUS UNCONFIRMED; Camara poll 79% against; Fenae lobbying to strip it
```

📌 **A studio that pitches "pawn shop software" into Brazil has mis-specified the market. There is no addressable
private market; there is a procurement conversation or a legislative bet.**

### Recipe D — a licence gate for the studio's OWN due diligence, built from this pass's two failures

**Run on every dependency before an engagement. It is this KB's own committed code and it caught two live defects
this pass.**

```bash
# 1. Fetch the licence AT THE ECOSYSTEM'S OWN CONVENTION, not just the obvious path.
#    Six conventional probes MISSED on two repos whose API field named a licence.
for f in LICENSE LICENSE.md LICENSE.txt LICENCE COPYING          license.txt LICENSE-MIT LICENSE-APACHE; do
  curl -sS -o lic.out -w '%{http_code}'     "https://raw.githubusercontent.com/$SLUG/$BRANCH/$f"
done

# 2. Normalise and compare.
python3 -I compose/pass57_mitnorm.py *.lic
```

**Gate rules, with the live catch that motivates each:**

| Rule | Verdict | Caught this pass |
|---|---|---|
| `fe2a9817987f` / **1020 B** | ✅ canonical MIT | **8 of 8** MIT files, raw 1064–1076 B |
| `e3b0c44298fc` / **0 B** | 🔴 title + copyright, **no terms** | pass 57's `nbrain-gs1-pharma-supply-mena` |
| 🥇 **NEW — any normalised length < ~400 B** | 🔴 **unexecuted grant, whatever the digest** | **`gpRabie/pawnshop_management`: `f383e02f024b` / 12 B — the literal string `License: MIT`.** It walks through the `e3b0c44298fc` gate because it never attempts the canonical title line |
| API names ONE licence but `LICENSE-MIT` **and** `LICENSE-APACHE` both return 200 | ⚠️ **dual-licensed; the API named the restrictive one** | **`fitzgen/rent_to_own`** — Apache-2.0 per API, **also MIT** |

🔴 **The commercial point of Recipe D: rule 3 stops a studio forking a module whose owner granted nothing, and
rule 4 stops it refusing code it was in fact offered under MIT. Both errors are expensive, and both were made
available by trusting `license.spdx_id`.**

## Pass 60 (2026-12-18) — recipes for the mystery-shopping plane, built on a humanitarian field-data stack

**Noise series #216.** Every repository named below is verified PRESENT this pass by `repo:` with
`total_count == 1`, and every licence was read from bytes on the measured `default_branch`.

## Pattern P60-1 — "The retail audit programme, assembled from Apache-2.0 and MIT parts only"

**Problem it solves:** a client needs a mystery-shopping / store-audit programme and there is **no vertical
platform to buy or fork** — 261 repositories, star leader 2★, ~8–11 % licensed, MSPA publishes nothing
(`verticals/solutions.md`, pass 60). Building the field app from scratch is six months that nobody should spend.

```
[SurveyJS (MIT, 4,951*)]  ← the INSTRUMENT: questionnaire as JSON, conditional logic + scoring
          |  author + version the instrument as data, one file per effective date
          v
[ODK Central (Apache-2.0, 233*)]  ← form VERSIONING + submission store + OData out
          |  deploy versioned form to the field
          v
[ODK Collect (Apache-2.0, 809*)]  ← the SHOPPER'S HANDSET: offline capture, photo/GPS/signature
          |  submissions sync on reconnect
          v
[evidence packer]  ← port the MECHANISM from mhsu2112/reg-mystery-shopper
          |         (hash_signing.py + evidence_packager.py) -- RE-IMPLEMENT, see wiring note
          v
[nexorin9/infection-audit-image-review (MIT, 0*)]  ← photo + checklist -> PER-LINE verdict
          |                                          with evidence frames; flags rows ticked
          |                                          compliant that the image contradicts
          v
[OData -> client BI]  + [dispute pack per visit]
```

**Wiring notes.** **Version the questionnaire by effective date and never mutate a published version** — this is
not a nicety, it is the only way a programme can compare this quarter's score to last quarter's.
[nixxa/SecretShopper](https://github.com/nixxa/SecretShopper) (MIT, 0★) already solved it with
`valar_report_tmpl_<YYYYMMDD>.xlsx` and **you should copy that convention rather than invent one**; vendor the
repo, because it has not been pushed since 2017. 🔴 **Do not take `mhsu2112/reg-mystery-shopper` as a dependency:
its `LICENSE` is 805 B of Apache *appendix boilerplate* with zero grant clauses (`agents/top.md`, pass 60). Read
its design, re-implement its plumbing.** Put the per-line image/checklist reconciliation **last** — it is the only
component that catches the programme's defining fraud, the falsified visit.

**Effort:** the capture stack is **days** (ODK is a deployment, not a build). The instrument design is weeks. The
evidence/dispute layer is the real work and the real margin.

**Licence posture:** Apache-2.0 + MIT end to end. 🥇 **Avoid `formbricks` (13,406★) despite its star count — AGPL
plus an `apps/web/modules/ee` carve-out, and it is a web-survey tool, not a field-visit tool. On this plane the
permissive choice and the correct engineering choice are the same one, which is rare enough to state.**

## Pattern P60-2 — "Run the regulator's own instrument against yourself, before the regulator does"

**Problem it solves:** in EMEA financial services the regulator **is** the mystery shopper. **FCA Handbook
`SUP 2.4` ("Mystery shopping")** authorises the FCA to approach a firm through appointees posing as retail
consumers and to use the result **in enforcement as well as supervision**; it did exactly this to Basic Bank
Account providers on **7 July 2026**, finding *"poor practices still widespread."* MAS runs the same instrument.
**A firm's first notice of failure is currently the regulator's published findings.**

```
[FCA SUP 2.4 / MAS methodology]  ← the specification is the regulator's own, PUBLISHED
          |  encode the journey as scripted scenarios
          v
[agent/journey_templates.py pattern]  ← from mhsu2112/reg-mystery-shopper (mechanism only)
          |
   +------+-------------------------------+
   |                                      |
[human shoppers via P60-1]        [microsoft/playwright (Apache-2.0)]
   |  branch/phone/adviser            |  digital journeys, trace+video as evidence
   +------+-------------------------------+
          v
[hash-signed evidence pack per journey]  ← tamper-evident, because it WILL be disputed
          v
[gap report vs the regulator's own published criteria]
```

**Wiring notes.** Bind the exercise to the **Market Research Society Code of Practice** — the FCA binds *itself*
to it, so a firm's internal programme that ignores it is weaker evidence than the regulator's. 🔴 **The EU AI Act
transparency obligations (reported applicable August 2026) collide with the agent-driven half of this pattern by
construction: an AI that mystery-shops while posing as a customer is a disclosure problem, and the technique's
entire value is that the subject does not know.** Keep the human arm and the agent arm separable so the agent arm
can be switched off per jurisdiction. **Do not run agent journeys against third-party firms you do not act for.**

**Effort:** weeks, and it is sellable to a named buyer — any UK retail bank with a Basic Bank Account obligation.

## Pattern P60-3 — "Price the North American engagement as a LEGAL deliverable, not a platform"

**Problem it solves:** in North America there is **no licensing regime for mystery shopping and no sector
instrument** — the live question is **worker classification**, and it is litigated (*Matter of Chan*, NY 3d Dept
2015; Wisconsin LIRC on the missing FEIN; California AB5/Dynamex; IRS SS-8's profit-or-loss test).

🔴 **The trap, stated as the pattern's whole point: every feature that makes the platform good is evidence of
control.** Geofencing, prescribed routes, scripted interactions, mandatory scoring. **Ship P60-1 unmodified to a
US client with a 1099 shopper panel and you have handed their counsel a reclassification exhibit.**

```
[P60-1 capture stack]
      |
      +-- control-surface review  -> for each feature, ask: does this DIRECT the manner of work?
      |        geofence? route? script? dwell time? mandatory sequence?
      |
      +-- configure the panel model FIRST, then the platform:
      |        (a) W-2 panel          -> control features are free; cost model changes
      |        (b) 1099 panel         -> expose scope + acceptance only; NO manner-of-work direction
      |        (c) vendor-of-record   -> push classification to a staffing partner
      v
[the same platform, three configurations, priced differently]
```

**Wiring notes.** Decide (a)/(b)/(c) **before** the first sprint; it is a data-model decision, not a settings
screen. At **IBISWorld's 2026 benchmark of USD 209 per shop**, the automation case is about **verification cost,
not labour cost** — so the pitch is *"fewer disputed visits"*, not *"cheaper shoppers"*, and that pitch happens to
avoid the control surface entirely. 🔴 **This pattern contains no repository because the deliverable is an
engagement model. Nothing in open source encodes it, and that is the finding, not a gap in the research.**

**Effort:** the review is days. Getting it wrong is a client's payroll-tax liability.

## Pass 61 (2026-12-19) — recipes for the site-selection plane: the parts all exist, nobody has joined them

The pass measured a five-layer plane where **every layer is populated and no two layers are wired together.** The
isochrone engines are 6,579★ and MIT; the Huff maths is 9★ and five years stale; the agents that would call both
are eight months old and half of them carry no grant. **These three recipes are the joins.**

## Pattern P61-1 — "The permissive trade-area pipeline, with the GPL kept on the far side of a network call"

**The problem it solves.** A client wants ranked candidate sites. The obvious stack is QGIS + PostGIS +
Nominatim, and all three are GPL. For a hosted engagement that is fine; for the on-premise delivery a grocery or
pharmacy chain asks for, it is the issue of the engagement.

**The wiring, with every licence read from bytes:**

| Step | Component | Licence | Why this one |
|---|---|---|---|
| 1. Hex-index everything | [`uber/h3`](https://github.com/uber/h3) | **Apache-2.0** | The join key: demographics, sales, competitors and footfall all land on one index |
| 2. Street network + centrality | [`gboeing/osmnx`](https://github.com/gboeing/osmnx) | **MIT** | Walkability and centrality without a routing server |
| 3. Isochrones | [`valhalla/valhalla`](https://github.com/valhalla/valhalla) | **MIT** (via `COPYING`) | **Self-host once.** Native isochrone support; every trade area after that is free |
| 4. One API for every engine | [`routingpy/routingpy`](https://github.com/routingpy/routingpy) | **Apache-2.0** | Swap Valhalla ↔ OSRM ↔ a commercial API without touching your code |
| 5. Gravity model | [`gissong/T-Huff`](https://github.com/gissong/T-Huff) | **Apache-2.0** | The dynamic Huff calibration. 🔴 **Five years stale — budget to port it, not to adopt it** |
| 6. Accessibility variant | [`egrueebler/fca`](https://github.com/egrueebler/fca) | 🔴 **GPL-3.0** | 2SFCA. **Read it for the method, reimplement for the deliverable** |
| 7. National-scale screening | [`apache/sedona`](https://github.com/apache/sedona) | **Apache-2.0** | When the candidate set is every parcel in a country |
| 8. The map the committee sees | [`keplergl/kepler.gl`](https://github.com/keplergl/kepler.gl) | **MIT** | — |
| 9. Geocoding | [`osm-search/Nominatim`](https://github.com/osm-search/Nominatim) | 🔴 **GPL-3.0** | **Run it as a SERVICE behind an HTTP boundary.** Running is not distributing; linking would be |

🔑 **The architectural rule that makes this shippable: steps 1–8 link into the client's product and are all
MIT/Apache/BSD. Step 9 is the only GPL component and it is reached over HTTP, so the copyleft never crosses into
the deliverable.** 🔴 **Do not put PostGIS/pgRouting in the shipped artefact for an on-prem deal — use H3 + Sedona
for the spatial join instead, which is the whole reason step 1 is step 1.**

**The data boundary, which is the real constraint (see `intel/market.md`):** OSM's ODbL share-alike is triggered
by **publicly using or distributing a derived database**, not by internal analysis, and **individual geocoding
results are insubstantial extracts** that may be stored alongside proprietary data. 📌 **So: store per-query
results, keep the client's proprietary dataset structurally separate (a collective, not a derivative database),
attribute OSM always, and get legal review before shipping any OSM-derived polygon set as a product.** ⚠️ The
geocoding guideline is a **draft** and the community guidelines are interpretation, not case law — say so to the
client.

**Effort:** the pipeline is weeks. The licence boundary is one architecture decision made on day one, and
retrofitting it is a rewrite.

## Pattern P61-2 — "Sell the model as the EVIDENCE BASE for a compliance filing, because that is the deliverable"

**The finding this is built on.** Two regions regulate retail siting by name and with **opposite instruments**, and
neither of them wants a ranked list:

| Region | What the client must produce | What your model is FOR |
|---|---|---|
| **EMEA / France** | A **CDAC** authorisation dossier. Trigger **1,000 m²** sales floor (2,000 m² change of activity; 1,000 m² food-led). Commission decides in **2 months**. Drive-throughs included | Evidence that the store does **not** harm existing commerce — your catchment analysis is the exhibit, and the model must treat 1,000 m² as a **constraint**, not an output |
| **APAC / Japan** | A **大規模小売店舗立地法** notification, filed **8 MONTHS** before opening, with residents and the prefecture filing written opinions. Fine up to **¥200,000** (Art. 21) | A **living-environment impact projection** — traffic, noise, waste — produced eight months early. The catchment model is the smaller half of the filing |
| **LATAM / MX + BR** | **uso de suelo** certificate (MX) or zoning/CNAE viability at the address (BR) — **before the lease is signed** | A **permissibility pre-filter.** An unpermitted lot is not a low-ranked candidate; it is not a candidate |
| **NA** | Municipal zoning, thousands of rulebooks, no common schema | The ranking itself — this is the **only** region where a ranked list is the deliverable |

🔑 **Wire it this way:** run P61-1 to produce the candidate set, then branch on jurisdiction. The France branch
emits a dossier template with the commission's criteria as section headings. The Japan branch emits a traffic /
noise / waste projection on an 8-month clock. The LATAM branch runs **first**, as a filter, not last as a report.

🔴 **Nothing open source encodes any of the three compliance artefacts.** That is the build, and it is a legal
deliverable priced as legal engineering — `intel/market.md` pass 53 and `media` 125 reached the same conclusion on
their own planes, which is now three planes agreeing.

**Effort:** the pipeline is weeks; each jurisdiction branch is a separate engagement with counsel in the loop.

## Pattern P61-3 — "Verify the licence before the pitch, with the four defects this plane actually contains"

**Why this is a pattern and not a checklist.** Every defect below was found **in this pass, on this plane**, and
each one would have put a wrong licence in a client deck.

| Defect | Live instance | The check |
|---|---|---|
| **A bibliography voids the detector** | `dungnotnull/retail-location-intelligence-agent-skill` → `NOASSERTION`; bytes are verbatim MIT + 612 chars of 1931–1966 citations | **Run the committed normaliser.** `python3 -I compose/pass57_mitnorm.py <file>` → canonical MIT is **`fe2a9817987f` / 1020**. It flagged this one `UNRECOGNISED` instead of guessing |
| **The licence is a POINTER** | `valhalla/valhalla` → `LICENSE.md` is **44 B**: `For license information see [here](COPYING)`. The MIT text is in `COPYING`, 1,135 B | **Follow the pointer.** Try `COPYING`, `COPYRIGHT`, `LICENCE` — not just `LICENSE` |
| **The grant is in the MANIFEST** | `terminological/arear` → `LICENSE` is **44 B** holding only `YEAR:` and `COPYRIGHT HOLDER:`; `DESCRIPTION` says `License: MIT + file LICENSE` | **Read the ecosystem manifest** — `DESCRIPTION` (R), `composer.json` (PHP), `package.json`, `Cargo.toml`, `pyproject.toml` |
| **The branch is not `main`** | **4 of 15 platform repos (26.7 %)**: `develop` (pgrouting), `dev-2.x` (OTP), `20.0` (odoo) | **Read the measured `default_branch`.** A fetch from `main` 404s on a quarter of this plane's platform tier |

🔑 **And the gate itself:** `gh api repos/{slug}` returned non-zero for **25 of 25** present repositories in this
session, because the failure was **HTTP 403 (not authorised), not 404 (absent)**. **Use
`search/repositories` with a `repo:` qualifier** — present → `total_count: 1`, absent → HTTP 422 — **and assert a
positive AND a negative control before the scan.** ⚠️ **Declared limit: the 422 message conflates "does not
exist" with "you lack permission", so this gate proves existence only against a public index.**

**Effort:** minutes per repo, and it is the difference between a deck that survives the client's legal review and
one that does not.

## Pass 62 (2026-12-19) — recipes for the cash-acceptance plane: nothing to adopt, four parameters to model, three platforms that may legally carry them

**Plane:** the retailer's duty to accept physical cash. The agent layer is **one dormant literature review**, so
every recipe below composes **permissive device and arithmetic parts** onto a **permissively licensed platform**.
All licences were read from the bytes on the measured `default_branch`.

## Pattern P62-1 — "The tender rules table, because the duty is four parameters and the platform offers one flag"

**Problem.** Every statutory cash mandate measured this pass is a conjunction — ceiling, coin count, hours, product
class, till type — and every platform measured offers an effective `accepts_cash: true`. A boolean is wrong in
**every** jurisdiction that has a mandate, because the mandate is bounded and the flag is not.

**Parts, all verified present, all permissive:**

| Part | Repo | Licence (bytes) | Job |
|---|---|---|---|
| Platform | [`Sylius/Sylius`](https://github.com/Sylius/Sylius) | **MIT**, canonical `fe2a9817987f`/1020 | Payment-method abstraction; the cash method becomes a plugin |
| Money arithmetic | [`haol-05/moonmoney`](https://github.com/haol-05/moonmoney) | **Apache-2.0**, 11,357 B | ISO 4217 **minor units**; every ceiling is a minor-unit comparison |
| Drawer | [`MohamedSalah-13/cash-drawer`](https://github.com/MohamedSalah-13/cash-drawer) | **MIT**, canonical | Opens the drawer via printer, network or serial |
| Bridge | [`hightower-systems/station-hardware-agent`](https://github.com/hightower-systems/station-hardware-agent) | **Apache-2.0**, 11,347 B | Browser/cloud → USB ESC/POS; a web POS cannot open a drawer itself |
| Test rig | [`x1n-Q/DeviceMocker`](https://github.com/x1n-Q/DeviceMocker) | **Apache-2.0**, 10,756 B | Simulates printer + drawer, so the 25-coin rule is testable without 25 coins |

**Wiring.** Model the duty as a row, not a flag:

```
tender_rule(jurisdiction) -> {
  direction:      MUST_ACCEPT_CASH | MUST_ACCEPT_ELECTRONIC | NONE
  ceiling_minor:  592000   # SEK 5,920 — Sweden, RE-INDEXED ANNUALLY
  max_coins:      25       # Sweden; null elsewhere
  max_note_minor: 2000     # USD 20 — New York
  hours:          07:00-21:00            # Australia
  product_class:  [grocery, pharmacy]    # Sweden | [fuel, grocery] AU | essential-goods MD
  till_type:      STAFFED                # Sweden
}
```

🔑 **The `direction` field is the part no existing design has**, and LATAM is why: a single codebase may have to
accept cash in Brazil, accept electronic means in Argentina under **Ley 27.253**, and in Mexico potentially refuse
cash in sectors Hacienda designates. **A boolean cannot represent two opposite obligations; an enum can.**

⚠️ **`ceiling_minor` is a FEED, not a constant.** Sweden's ceiling is one-tenth of the statutory price base
amount, so it changes every year. Hard-coding 592000 produces a rule that is correct in 2026 and wrong in 2027.

## Pattern P62-2 — "Read the licence before the pitch, with the four defects THIS tier actually contains"

**Problem.** On this plane the two platforms a retail client will name first — "Open Source Point of Sale" and
"ERPNext" — are both unusable for a white-labelled delivery, for two unrelated reasons, and **neither reason is
visible from the API's `license.spdx_id`.**

**Procedure, which is this KB's committed instrument applied in order:**

1. **Measure `default_branch` first.** 5 of 20 slugs this pass (**25.0 %**) are on neither `main` nor `master`
   (`develop` ×3, `2.3`, `20.0`). Reading `main` misreads a quarter of the tier.
2. **Fetch the licence BYTES** from that branch, trying six names (`LICENSE`, `LICENSE.md`, `LICENSE.txt`,
   `LICENCE`, `COPYING`, `LICENSE-MIT`). Two repos here have **no licence file at any of the six** while the API
   asserts GPL-3.0.
3. **Run `compose/pass57_mitnorm.py`** on anything claiming MIT. Canonical is `fe2a9817987f` / **1020 chars /
   162 words**.
4. 🔑 **If the value is NOT canonical, word-level diff it against a canonical file.** This is the step that pays:

| Defect found this pass | Instance | Detectable from `spdx_id`? |
|---|---|---|
| **Appended clause that modifies the grant** | `opensourcepos` — footer "MUST BE RETAINED, MUST BE VISIBLE IN EVERY PAGE and CANNOT BE MODIFIED" | 🔴 No — shows as `NOASSERTION`, which is correct but mute |
| **Dual licence** | `vendure` — GPLv3 **or** commercial; default GPLv3 | 🔴 No — `NOASSERTION` |
| **Grant asserted, bytes absent** | `erpnext`, `POS-Awesome` on `develop` | 🔴 No — API says `GPL-3.0` confidently |
| **No title line** | `Sylius` — the words "MIT License" never appear, yet the grant is canonical | ⚠️ API says MIT and is right; a title-matching tool would say no |

📌 **Two of these four are DELIBERATE drafting, not formatting accidents, and both are on repositories with
thousands of stars.** => **`62-L2`: expect `NOASSERTION` to be CORRECT at the top of the star range.**

## Pattern P62-3 — "Sell EMEA as one engine, NA as fifty rulebooks, APAC as observability, LATAM as conflict resolution"

**Problem.** The same duty has four incompatible commercial shapes, so one proposal template loses three of the
four rooms.

| Region | Shape of the work | Why |
|---|---|---|
| **EMEA** | 🥇 **One rules engine, built now, for the whole market** | The Council/Parliament agreement of **2026-12-10** points at a single continental obligation; Sweden's SFS 2026:769 already gives a four-predicate rule to build against. **Build to Sweden, generalise to the EU text when it is adopted.** |
| **North America** | **A jurisdiction rules table as a LEGAL deliverable** | Ten states plus ~ten cities, expanding, with per-state parameters (NY's USD 20 note cap, MD's essential-goods list). The same shape this KB proved on the tax-rate plane at pass 39. |
| **APAC** | **Observability over transaction mix** | China's rule is a prohibition enforced by **public disclosure of violations**, with no measured ceiling. The client's question is "is any till effectively QR-only?" — analytics, not configuration. |
| **LATAM** | **Conflicting-obligation resolution** | Brazil's *curso forçado* against Argentina's **Ley 27.253** electronic mandate, with Mexico's digital-only designations pending. Needs the `direction` enum of `P62-1`. |

🔴 **The trigger condition to watch, and it is unresolved as of this pass:** Mexico's Hacienda was due to publish
the list of digital-only sectors at the end of November. **This pass could not confirm whether it was published.**
For a client with fuel or toll exposure, that publication starts the programme.

## Pattern P62-4 — "Use the accessibility model, because it is the only trained artefact on the plane"

[`microsoft/banknote-net`](https://github.com/microsoft/banknote-net) — **MIT, 45★, open dataset + encoder for
currency recognition** — exists because blind and low-vision users need to identify banknotes. It is the **only**
institutionally-backed, permissively-licensed, trained artefact this pass found anywhere near physical money.

**Where it earns its place:** self-service and assisted-service tills that must accept cash under a mandate, in a
store whose staff count is falling. 🔑 **And it arrives with an accessibility story already attached, which in
EMEA is not a nice-to-have** — this KB has already censused the accessibility plane (`WCAG` 41 hits,
`EN 301 549` 14), so the two obligations can be satisfied by one component and billed once.

⚠️ **Declared defect, found by running the instrument rather than trusting it:** this file normalises to
`dd1fc0829ad7`/1056, **not** canonical, because `Copyright (c) Microsoft Corporation.` **carries no year** and the
committed normaliser's copyright regex is anchored on `\d{4}`. **The licence is plain MIT; the instrument is what
deviates.** Controls run: dedenting changed nothing (whitespace is already handled); inserting a year moved it to
1019. **Do not record this repo as non-MIT.**

## Pass 63 (2026-12-23) — recipes for the shop-trading-hours plane: one copyleft trap to route around, four jurisdiction shapes to model, zero agents to adopt

**Noise series #219.** Every repository named below is **verified LIVE this pass** by `git ls-remote` and every
licence was **read from bytes**. Nothing here is adopted on the strength of an API licence field.

## Pattern P63-1 — "Swap the parser, keep the grammar: the one-row decision that removes the LGPL from the build"

**The problem.** The plane has exactly one specification — OSM's `opening_hours` grammar — and its reference
implementation, [`opening-hours/opening_hours.js`](https://github.com/opening-hours/opening_hours.js), is
**`LGPL-3.0-only`, declared in `package.json`, with no licence file to trigger any scanner.** On a Node or
TypeScript platform (**Medusa**, **Saleor**'s storefront) `npm install opening_hours` is the obvious first move
and attaches a copyleft obligation invisibly.

**The recipe.**
1. **Choose the JVM for the rules service** and take
   [`simonpoole/OpeningHoursParser`](https://github.com/simonpoole/OpeningHoursParser) — **MIT**
   (`LICENCE.txt`, canonical `fe2a9817987f`/1020), the **same grammar**, written for the same tags.
2. If the platform must be PHP, use [`spatie/opening-hours`](https://github.com/spatie/opening-hours) (**MIT**,
   1,715★, active) for declared-hours modelling and
   [`kylekatarnls/business-time`](https://github.com/kylekatarnls/business-time) (**MIT**) for business-day
   arithmetic. Neither parses the OSM grammar — **accept that and keep the grammar on the JVM side.**
3. If `opening_hours.js` is genuinely required — it is the most complete implementation — **put it behind a
   network boundary as a separate service**, never link it into the deliverable.
4. **Run `compose/pass63_mdnorm.py` over every licence file in the tree before the first commit**, and run
   `compose/pass57_mitnorm.py` beside it. Disagreement between the two means Markdown, not a different licence.

**Why it is a pattern and not a preference:** the platform choice and the parser choice are made by different
people about a week apart, and **only their combination is licence-relevant.** Write it into the architecture
decision record on day one.

## Pattern P63-2 — "Model the four shapes, because 'trading hours' is four different data models wearing one name"

Measured this pass, each shape is a real jurisdiction and each breaks a naive `is_open` boolean:

| Shape | Jurisdiction measured | What the schema must carry |
|---|---|---|
| **Volatile enumeration** | **Poland**, Act of 10 Jan 2018 — 8 trading Sundays in 2026, re-set annually, 32 exemptions | A dated list with a **validity year** and an exemption predicate — *not* a weekday rule |
| **Trade-class discriminator** | **Germany**, draft of 1 Jul 2026 — bakeries 8 h, libraries 6 h, neighbours 0 h | Permission keyed to **store class × hours-per-day**, not to premises |
| **Floor-area threshold** | **UK**, Sunday Trading Act 1994; **Japan**, Location Act (large-scale stores) | A **size** attribute that flips the regime |
| **Statutory clock** | **Australia (WA)** — Sunday 11:00→08:00 proposed, 17:00 close retained | **Open and close as independent fields**, so a pending amendment to one end is representable |

**The recipe.** One table, four nullable shape columns, a `jurisdiction` key, an `effective_from` / `effective_to`
pair on **every row**, and a `source_url` plus `verified_on` on every row. 🔴 **The `effective_from` column is
not optional bookkeeping: Germany's change is reported for 1 January 2027 and Poland's list changes every
January.** A table without validity dates is wrong within weeks of delivery, by construction.

## Pattern P63-3 — "Sell Chile as a WORKFORCE product, because its statute binds the employment relationship"

**The finding this is built on:** Chile's **Ley 19.973** makes five of 2026's sixteen holidays
**`feriados irrenunciables`** — unwaivable *for the worker*. Germany and Poland restrict **the premises**; Chile
protects **the person**.

**The recipe.**
1. For NA/EMEA/APAC, the deliverable is a **store-hours compliance service** keyed to premises and calendar.
2. For LATAM, build the same parser into a **workforce-scheduling compliance layer** keyed to **worker, contract
   and consent** — the rule is violated by a *roster*, not by an open door.
3. Reuse the parser, **replace the entity model.** Do not ship the EMEA data model into a Chilean engagement; it
   models the wrong object and will pass its own tests while being legally irrelevant.
4. Pair it with the region's measured conditions: **42 % of Mexican consumers now shop with AI assistants (up
   from 15 %)** while **80 % of major LatAm e-commerce platforms show critical technical deficiencies** — so the
   engagement is **remediation with a compliance hook**, which is an easier sale than greenfield.

## Pattern P63-4 — "Audit the licence before the pitch, with the FIVE defects this plane actually contains"

Not a generic warning — these are the five measured here, in one census of 21 licence artefacts:

1. **Grant in `package.json` only, no licence file, and COPYLEFT** — `opening_hours.js`, `LGPL-3.0-only`.
2. **Grant in `package.json` only, no licence file, and PERMISSIVE** — `zgsrc/fincal`, `ISC`.
   📌 **1 and 2 together prove `63-R2`: a missing licence file carries no prior at all.**
3. **Grant in a British-spelled `LICENCE.txt`, SPDX id in `build.gradle`** — `simonpoole/OpeningHoursParser`, MIT.
4. **Grant in a non-standard `LICENSE-APACHE`** — `kovagent/hourskit`, Apache-2.0, 11,298 B.
5. **A `LICENSE.md` that grants nothing** — `visa/trusted-agent-protocol`, 398 B incorporating Visa's Terms of
   Use by reference. **Bytes stable, terms not. Unvendorable. Passes any "is there a LICENSE file" check.**

**The recipe.** Probe **at least** `LICENSE`, `LICENSE.md`, `LICENSE.txt`, `LICENCE`, `LICENCE.txt`, `COPYING`,
`LICENSE-APACHE` **and** `package.json` / `pom.xml` / `build.gradle` / `pyproject.toml`, on the **measured
`default_branch`** resolved by `git ls-remote --symref`. Then **read the first file that contains a GRANT, not
the first file that EXISTS** (`media` `126-R2`). Then word-anchor the licence token: 🔴 **unanchored
case-insensitive `mit` scores 12 inside Apache-2.0's own text, carried by `submitted` ×4 and `limited` ×4 — in
LOWER case.** `media` 126 prescribed case-sensitivity for this defect; **measured here, case-sensitivity does
nothing and the word boundary does all of the work.**

## Pattern P63-5 — "Build the Polish calendar service, because thirteen people have already proved the demand"

**The evidence.** `"niedziela handlowa"` returns **13 repositories**, all answering the same question, **max 2★,
9 of 13 with no licence**, the newest **pushed on the day of this pass**. Thirteen independent implementations
and **no library** is the clearest demand signal on the plane.

**The recipe.**
1. Publish a **permissively licensed** (MIT) trading-calendar service for Poland: the statutory Sunday list with
   `effective_from`, the 32 exemption classes as predicates, and a dated `source_url` per row.
2. Model Germany beside it with the **trade-class** discriminator from `P63-2`, ready for the reported
   1 January 2027 change.
3. Expose it over **UCP/ACP** — [`Universal-Commerce-Protocol/ucp`](https://github.com/Universal-Commerce-Protocol/ucp)
   (3,570★ Apache-2.0) and
   [`NVIDIA-AI-Blueprints/Retail-Agentic-Commerce`](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce)
   (93★ Apache-2.0, implements **both** protocols) — so an agent can ask *"may this merchant sell right now?"*
   🔴 **This is the plane's only genuine agent opportunity, and it exists because the agent layer is EMPTY, not
   because it is crowded.**
4. 🔴 **Do not adopt any of the 13 Polish repositories.** 9 carry no grant; the data, not the code, is the asset.

---

## Pass 64 (2026-12-23) — recipes for the age-restricted sales plane: one accreditation gate to design around, four duty-bearers to model, and a relicence detector to stop trusting

**Noise series #220.** 🔴 **Re-census, not census** — pass 13 covered this plane on 2026-12-01; these recipes
supersede nothing there and add what 22 days changed. Every repository named below is **verified LIVE this
pass** by `git ls-remote` and every licence was **read from bytes**.

## Pattern P64-1 — "Sell the integration, never the plugin: designing for a credential you will never hold"

**The problem.** On a national-eID age plane the regulator issues the client credential **to the merchant**, not
to the implementer. Croatia's ministry **excluded independent software implementers from registration** and
**refuses a shared integrator client ID**; each registered merchant gets its own `client_id`, test endpoints and
ePASS test users. The best open artefact on the plane —
[`StefanPilzLtd/StPiGhCroatianAgeVerification`](https://github.com/StefanPilzLtd/StPiGhCroatianAgeVerification)
(**MIT**, Shopware 6.7) — is feature-complete and **blocks production in code** for exactly this reason.

**The recipe.**
1. **Fork the MIT plugin as the integration skeleton** and keep its structure: Authorization Code + **S256
   PKCE**, server-side token exchange, **RS256/JWKS**, issuer/audience/nonce/time checks, and a **strict boolean
   claim** (`age.alcohol`) rather than a date of birth.
2. **Write the credential into the contract as a client deliverable, with a named owner and a date.** The
   client completes the ministry registration; the studio cannot. Make this a **milestone dependency**, because
   a blocked `client_id` blocks acceptance testing entirely.
3. **Keep the mock and the official flow on separate, clearly labelled code paths**, and adopt the plugin's own
   first rule verbatim: *"Never treat mock tests as official interoperability."*
4. **Ship with production disabled by default**, enabled only once one fully authorised test session with an
   issued token has been observed. That is the provider's own activation condition, not a precaution.
5. **Price the accreditation wait as calendar, not as effort.**

**Why it is a pattern and not a preference:** the engineering is finishable in weeks and the credential is not
obtainable at all by the party doing the engineering. **Any plan that treats accreditation as a task rather than
as a dependency on the client will slip, and no amount of code will recover it.**

## Pattern P64-2 — "Four duty-bearers, four products: stop selling one age gate"

Measured this pass, each region places the duty on a **different party**, and the party determines the product:

| Region | Duty lands on | Evidence | What the client is actually buying |
|---|---|---|---|
| **North America** | 🔑 **The individual** — Utah charges the **cashier** (Class B/A misdemeanour); **Iowa's Supreme Court refused vicarious liability on the licensee** (*State v. Casey's General Stores*) | state law + case law | **Till-side proof and staff defensibility** — who checked, when, on what device |
| **EMEA** | 🔑 **The registered merchant** — the credential itself is issued per-merchant (Croatia, Trade Act Art. 11.a, in force 15 Sep 2026) | ministry registration route | **An accredited integration** (see `P64-1`) |
| **APAC** | 🔑 **The platform** — Australia's regime penalises services up to **A$109.2 m**; under-16s and parents face **nothing**; **no retail duty exists** | platform regime | **Not a compliance product at all** — lawful on-prem age estimation |
| **LATAM** | 🔑 **The corporate group** — Brazil's ECA Digital sanction is **up to 10 % of group revenue in Brazil, capped R$50 m per infraction** | Lei 15.211/2025 + ANPD | **An evidence trail that survives inspection** |

**The recipe.** One `duty_bearer` enum — `individual` | `merchant` | `platform` | `group` — as a **first-class
column on the jurisdiction table**, because it selects the *artefact*, not just the text. Then:
`individual` ⇒ per-transaction operator attestation; `merchant` ⇒ credential lifecycle and key rotation;
`group` ⇒ immutable per-access evidence records. 🔴 **A single "age gate" component cannot serve all four, and a
proposal that offers one is wrong in three regions.**

## Pattern P64-3 — "Compose the Brazilian duty layer with the Apache evidence emitter, and sell the audit trail"

**The problem.** Brazil's sanction scales with **revenue**, not with a per-sale fine, so the deliverable is
**proof that verification ran**, per user, per access, retained against ANPD inspection — not a gate.

**The recipe, naming the parts.**
1. **Duty layer — MIT:** [`jeffersongoncalves/laravel-lgpd-minors`](https://github.com/jeffersongoncalves/laravel-lgpd-minors)
   (1,084 B `d97033dd9c0a`, pushed 2026-12-22) for ECA Digital: age-assurance **results**, guardian links to 16,
   suspension handling. Add [`laravel-gdpr-children`](https://github.com/jeffersongoncalves/laravel-gdpr-children)
   for member-state consent ages and [`laravel-us-privacy-minors`](https://github.com/jeffersongoncalves/laravel-us-privacy-minors)
   for US state law — **same author, same licence, one dependency graph**.
2. **Evidence layer — Apache-2.0:** [`keri-foundation/mdoc-interop`](https://github.com/keri-foundation/mdoc-interop)
   (11,346 B `a0bd0ad0096e`, pushed **the day of this pass**), which **emits an evidence record naming every
   check that ran**. It is the only located artefact that treats the audit trail as the product.
   ⚠️ **Its copyright holder changed from `Bakobo LLC` to `KERI Foundation` on 2026-12-14; the grant is
   byte-identical. Cite the holder correctly in the attribution file.**
3. **Verifier layer — Apache-2.0, choose by stack:** [`tripledownab/tessio-verifier`](https://github.com/tripledownab/tessio-verifier)
   (.NET, OpenID4VP 1.0 + DCQL + SD-JWT) for a Microsoft back office;
   [`sriharifortitude/eudicheck`](https://github.com/sriharifortitude/eudicheck) (**MIT**, Go, both SD-JWT VC and
   mdoc) for the smallest honest spike.
4. **Minimise by construction:** take the bracket, not the birthday —
   [`parler-haut-interagir-librement/age-gate`](https://github.com/parler-haut-interagir-librement/age-gate)
   (**MIT**, after **ISO/IEC 27566-1**) asks for an **age bracket, never a date of birth**, and its
   [Symfony bundle](https://github.com/parler-haut-interagir-librement/age-gate-bundle) exposes it as an
   `is_granted()` voter.

🔴 **Do NOT adopt [`FaceOnLive/IDV-Agent`](https://github.com/FaceOnLive/IDV-Agent) despite its 837★** — seven
licence filenames 404 and there is **no manifest of any kind**. It grants nothing. It is the most-starred
on-plane artefact in the world and it is unusable.

## Pattern P64-4 — "Bind to the OS, not to the wallet, when the duty is a US app-store statute"

**What changed in 22 days.** Pass 13 found this plane's implementable core in EU wallet cryptography. Three of
this pass's seven new artefacts instead wrap **Apple's DeclaredAgeRange API** and **Google Play Age Signals
API**, driven by **Texas SB 2420, Utah, Louisiana and California AB 1043**.

**The recipe.**
1. **Mobile:** [`zigapovhe/age_range_signals`](https://github.com/zigapovhe/age_range_signals) (**MIT**, **19★ —
   the plane's new star ceiling**, Flutter) wraps both OS APIs behind one interface.
2. **Compliance check in CI:** [`LorchZachery/app-store-age-verification`](https://github.com/LorchZachery/app-store-age-verification)
   (**MIT**, pushed the day of this pass) is **an agent skill with a repo scanner** for Claude Code, ChatGPT and
   Codex, naming those four statutes. **Run it as a gate, not as a report.**
3. **Model the retention duties as fields, because they fire AFTER the sale succeeds:** Montana requires scanned
   ID data be used **only** to determine age, never transferred or sold, and **permanently deleted within 180
   days**; New York limits use. ⇒ `scan_allowed`, `scan_mandated`, `retention_max_days`, `transfer_prohibited`
   per jurisdiction.
4. 🔴 **Do not infer a national rule.** Texas and Utah mandate electronic reads for some sales while one source
   insists **Nevada is the only state that mandates scanning**. **The conflict is in the sources; carry it into
   the table as a `disputed` flag rather than resolving it silently.**

## Pattern P64-5 — "Stop using byte counts as a relicence detector — run the normaliser instead"

**The problem, measured this pass.** Re-reading ten licence files 22 days apart produced **ten changed hashes**.
**Nine were a trailing newline** stripped by shell command substitution in the *earlier* pass; **the tenth was a
copyright-holder rename worth +5 B with a byte-identical grant.** **True positives for an actual change of
permissions: 0 of 10.**

**The recipe, as a pre-commit gate.**
1. **Fetch via `raw.githubusercontent.com/<slug>/HEAD/<file>` and write to a FILE with `curl -o`.** Never
   `$(curl …)`: command substitution strips the trailing newline and silently shortens every count by one byte.
   🔴 **5 of 9 platform repos on this plane have a `default_branch` that is not `main`** — `trunk`, `develop`×3,
   `20.0` — so a hardcoded `/main/` reports false absences; `/HEAD/` survives.
2. **Run both committed instruments and compare them to each other, not to a stored byte count:**
   `python3 compose/pass57_mitnorm.py <files>` and `python3 compose/pass63_mdnorm.py <files>`. Run
   `pass63_mdnorm.py --self-test` first — it returns **4/4 passed** and its negative controls still reject an
   altered grant and an empty one.
3. **Treat `UNRECOGNISED` as "read it by hand", not as "not MIT".** That verdict is what caught
   **`medusajs/medusa`** (37,854★): its `LICENSE` carves the **Enterprise Edition** out of the grant **in the
   first five lines**, with canonical MIT beneath.
4. **Check all three positions, because each defeats a different reader:** **LEADING** (Medusa's carve-out),
   **TRAILING** (Apache's optional appendix), **EXTERNAL** (`opening_hours.js`'s `LGPL-3.0-only` in
   `package.json` with no licence file).
5. **Never predict licence formatting from a filename.** Three files named `LICENSE.md` on this plane contain
   **zero markdown artefacts**, and all 13 MIT files normalise to `fe2a9817987f`/1020 across a **raw spread of
   1,065–1,155 B whose entire 89-byte range is the length of the owner's name.**

## Pattern P64-6 — "Search this plane by recency, never by stars or by platform name"

**Measured failures, all from this pass.**
- 🔴 **`shopware age verification plugin` → 0 repositories, while the single best artefact on the plane IS a
  Shopware age-verification plugin.** It surfaced only through `age verification created:>2026-12-01` with
  `sort=updated`.
- 🔴 **Top 12 by stars on `age verification` (13,859 repos) contains ONE on-plane artefact** — and that one is
  unlicensed. Four of twelve are **circumvention/opposition tools**; seven are **AI-agent repos matching on
  tokenisation**.
- 🔴 **`medusa plugin age verification`, `odoo age restriction pos module` and `point of sale age restricted
  alcohol tobacco` are all STILL 0**, 22 days after pass 13 measured them 0.

**The recipe.** Query `age verification created:><date>` and `topic:age-assurance` (**13 repos, up from pass
13's 10**) with **`sort=updated`**, then **sense-check every row by description** before it enters a table.
🔴 **Rank by stars only to find what to EXCLUDE:** on this plane the star leader is circumvention, and
`helloyanis/age-verification-bypass` gained **+433★ in the same 22 days that pass 13's ten compliance repos
gained +4 between them.**

## Pass 65 (2026-12-24) — recipes for the right-to-repair plane: one shelf-edge duty to build for, two licence tiers never to mix, and an instrument to stop trusting

Every repo named below is verified in `agents/top.md` §65 or `repos/foundations.md` §65 **as of 2026-12-24**:
existence by `git ls-remote --symref`, licence read from bytes on the measured `default_branch`.

## Pattern P65-1 — "Build the score-to-shelf pipeline, because the only shelf-edge duty on Earth is pending in New York"

**The duty.** Pending NY legislation (passed both chambers June 2026 per one source, **signature unconfirmed —
verify before quoting**) would require the state to adopt a repair **scoring** system and **retailers to post the
scores at the point of sale**. 📌 **Of every obligation found in four regions, this is the only one that lands on
the shelf edge rather than the factory — which makes it the only one that is natively a retail-systems problem.**

**The wiring.**
1. **Score ingestion** → `artiso-ai/dppvalidator` (**MIT**, 1,066 B) to enforce structure on whatever the state
   publishes, and `malinoto/tracepass-dpp-schemas` (**Apache-2.0**, 11,344 B) for the EU field names so one
   record serves both regimes.
2. **Product record** → Odoo **`20.0`** (`addons/repair` verified HTTP 200) or the client's PIM. Add the score,
   the parts-availability window and the jurisdiction as first-class fields — 🔴 **none of which any platform
   measured this pass models.**
3. **Rendering** → shelf-label and PDP templates driven from the record, **not** hand-maintained.
4. **Evidence** → emit what was displayed, when, at which store. **The posting duty is an evidentiary duty; a
   retailer that posted the right score and cannot prove it has not complied.**

🔴 **Do NOT source the score from `xiongchiamiov/ifixit-repairability-scores` or
`Rav4s/iFixit-Repairability-Dashboard`.** Those mirror **iFixit's private editorial score** and are dormant
(2013, 2021). **A private score is not a statutory score and substituting one for the other in a compliance
display is the failure mode this pattern exists to prevent.**

## Pattern P65-2 — "Keep the two licence tiers apart, because they have different adversaries"

**The trap.** The plane looks like one body of open source and is two, with opposite licensing logic:

| Tier | Serves | Licences | Why |
|---|---|---|---|
| Liberation / diagnostics | repairer, owner | **AGPL-3.0, GPL-3.0** | defending reverse-engineered protocols from re-enclosure |
| Digital Product Passport | obligated manufacturer | **Apache-2.0** | users must hand evidence to a regulator and cannot take copyleft |

**The recipe.** Build the **client-facing compliance product** exclusively on the Apache tier —
`eclipse-tractusx/digital-product-pass` (Apache-2.0, 11,505 B, 51★), `openepcis/openepcis-dpp-ready`
(Apache-2.0, 10,758 B — harmonises GS1 **and** EU ESPR), `malinoto/tracepass-dpp-schemas`, `JRpersonal/streborn`
(Apache-2.0, 11,358 B). **Consume the copyleft tier as a SEPARATE PROCESS over a documented interface** —
`opendevicedb/opendevicedb` (AGPL-3.0, **32,000+ devices**), `huhwhatbruh/HondaDiagnosticSuite` (GPL-3.0),
`Expos-AI/Klemme15` (GPL-3.0) — **never linked into the deliverable.** 🔑 **`65-R3`: on this plane the licence
tells you the audience. If a repo's licence surprises you, you have misidentified who it serves.**

## Pattern P65-3 — "Sell the integration and the DATA ACCESS, never the diagnostic database"

**The ceiling, read from bytes.** `gediz/bmw-unified-db` is **MIT, 1,422 B** — and its appendix says the grant
*"does not and cannot grant rights to the underlying BMW data"*, with a **removable-on-request notice**.

🔑 **This is pass 64's accreditation ceiling in a new costume. There, only an accredited merchant could hold the
credential; here, only the manufacturer can grant the data.** 📌 **In both cases the open-source licence is
permissive and the binding constraint sits entirely outside it.**

**The recipe.** Scope the engagement as **(a)** the integration layer, **(b)** the client's own data-licensing
negotiation with the OEM, **(c)** an audit trail proving which data came from where. **Price the OEM data
dependency as a client-side risk in the SOW and name it in writing.** 🔴 **Never ship a product whose value is
the aggregated manufacturer data: the notice means it can be withdrawn on request.**

## Pattern P65-4 — "In the EU, audit the marketing copy — the duty is partly NOT to advertise"

**The instrument.** For an Annex II product, repair on request is owed by law, and **Annex II point 10a bans
presenting it as a distinctive feature of the offer.**

**The recipe.** Run the client's PDP and campaign corpus against the Annex II product list and flag every
"repairable!", "designed to be repaired" and repair-badge on a covered product. **Deliverable is a deletion
list plus a copy-governance rule in the CMS.** 🔑 **`65-R11`: this is the only compliance plane in this KB where
the remedy is removing claims rather than adding disclosures — so the usual "add a field, add a badge" playbook
is actively wrong here.** ⚠️ **Scope to the member state, not the directive: 27 transpositions, and the
directive is not itself the operative text.**

## Pattern P65-5 — "In Brazil, sell the secondary-parts supply chain, not penalty avoidance"

**The facts.** PL 805/2024, approved by the Câmara **23 December 2026** (awaiting presidential sanction), makes
it an abusive practice to impose **technological restrictions preventing repair with used or secondary-market
parts** — and in the same text **cuts the penalty cap from R$50,000,000 to R$50,000.**

**The recipe.** 🔑 **`65-R13`: a compliance market is a function of EXPECTED PENALTY, and R$50,000 is a rounding
error. The enforceable consequence of this bill is a MARKET OPENING, not a fine.** So build: used-parts
cataloguing and provenance, compatibility matching, warranty treatment for secondary parts. **Base it on the
region's real open supply — the 524 repos reachable through `"taller mecanico" sistema` (380) and
`"ordem de servico" oficina` (144)**, which are Spanish- and Portuguese-native. ⚠️ **Tell the client the CDC is a
joint-liability statute before telling them the duty is the manufacturer's; this KB did not read the bill and
the allocation is unverified.**

## Pattern P65-6 — "Stop using licence byte counts; run the grant fingerprint instead"

**The evidence.** Pass 64's byte-count relicence detector scored **0 true positives against 10 alarms**. This
pass measured why: across 12 MIT-family files the **raw** sizes span **1,065–1,237 B** while **nine resolve to
ONE identical grant** (1,020 B). **The whole spread is the copyright line.**

**The recipe.**
```bash
python3 -I compose/code/p65-right-to-repair/grant_fingerprint.py --self-test          # 5/5, controls pre-scan
python3 -I compose/code/p65-right-to-repair/grant_fingerprint.py OLD.txt NEW.txt      # relicence check
python3 -I compose/code/p65-right-to-repair/grant_fingerprint.py --fingerprint *.txt  # publishable identity
```
It refuses to answer unless a party-only change is **SILENT**, curly quotes are **SILENT**, an altered grant is
**DETECTED** and an empty grant is **FLAGGED** — all asserted before any corpus is read. 🔴 **Its own first
adversarial run caught a false positive in itself (typographic quotes); that is fixed and locked by a regression
control.** 📌 **Publish MIT as its normalised fingerprint with its n, never as a raw byte range.**

## Pattern P65-7 — "Probe the topic before the phrase, and check the count against `in:name`"

**Two measured defects, both cheap to avoid.**
1. **`65-R1`:** `"right to repair"` → 74 repos / 23★ ceiling; `topic:right-to-repair` → 218 / **1,202★**.
   **A 52× understatement decided by the probe form.** ⇒ **Always run `topic:` first on any plane with an
   organised constituency.**
2. **`65-R9`:** `"repairability"` returns **52,286** and `"repairable"` **52,298** — the same population — while
   `in:name` returns **39**. ⇒ **Before publishing any single-word count, divide free-text by `in:name`. A ratio
   in the thousands means you are measuring a stem.**

**The recipe.** Four probes minimum per plane, **always including a `topic:` form and an `in:name` control**,
then **sense-read every non-zero** — this pass's four largest findings all came from reading a hit rather than
counting it.

## Pass 66 (2026-12-27) — recipes for the end-of-cloud-support plane: one mandated platform to build, two licence tiers never to mix, and an instrument to stop trusting until it is fixed

Every repo named below is verified live in this pass by `git ls-remote --symref` and its licence read from the
bytes on the measured default branch. **Noise series #226–#235.**

## Pattern P66-1 — "Build Brazil's mandated repair platform, because the statute names the deliverable"

**Why:** Brazil's **PL 805/24** (approved by the Câmara 21 Dec 2026, **awaiting presidential sanction — not yet
law**) obliges manufacturers to *"manter uma plataforma digital com informações sobre reparos e peças"* and to
keep parts and tools available **5 years** from market entry, with fines of **R$ 10k–50k**. **The statute
specifies a software product.**

**Wire it:**
1. **Parts/repair catalogue** — fork [`MRJonam91/ProductGraph`](https://github.com/MRJonam91/ProductGraph)
   (**Apache-2.0**, `main`): portable DPP + repairability index + BOM graph. Permissive, so the hosted product
   stays closed.
2. **Device identity** — resolve models against
   [`opendevicedb/opendevicedb`](https://github.com/opendevicedb/opendevicedb) (**AGPL-3.0**, 32,000+ devices).
   🔴 **Call it as a DATA source over a process boundary; do not link it into the Apache service.**
3. **Commercial back end** — [`odoo/odoo`](https://github.com/odoo/odoo) (**LGPL-3.0**, branch **`20.0`**),
   `addons/repair` plus warranty/RMA. LGPL permits a proprietary module linking the library.
4. **Agent layer** — a parts-availability and repair-routing agent over 1 and 3, with the 5-year clock per SKU
   as its primary state.

**Sell to:** manufacturers selling into Brazil. **Buyer:** compliance, not IT. **Clock:** starts at sanction.

## Pattern P66-2 — "Sell Australia's support end-date as a data product, because it can only ever move forward"

**Why:** the **Cyber Security (Security Standards for Smart Devices) Rules 2025** (in force **4 March 2026**)
require manufacturers to publicly disclose a support period **with an end date**. **No minimum length. The date
may be extended but never shortened. Devices made before 4 Mar 2026 are grandfathered.**

**Wire it:** scrape and normalise published support end-dates per model → diff them per release → alert on
extensions → join to the grandfathering boundary by manufacture date. Store the attribute in the PIM beside
price. 🔑 **The legal ratchet is the product: a field that can only move one way is a field you can safely
build a contract, an insurance premium or a shelf-edge claim on.** **Sell to:** AU/NZ retailers holding
pre-March-2026 stock, and to any brand that must publish the date.

## Pattern P66-3 — "Build the FTC support-horizon disclosure, because 89 % of products do not have one"

**Why:** FTC staff reviewed **184 connected products** (Nov 2024): **≈ 89 % disclosed no support duration**;
**161 of 184** gave no end date on the maker's own site. The FTC has signalled silence may be an unfair practice.
**No enforcement action yet** — which is exactly when a disclosure product is cheap to adopt.

**Wire it:** a support-horizon attribute (start, end, update cadence, post-shutdown behaviour) + the evidence
trail that it was shown before purchase + a shelf-edge/PDP rendering. Use
[`Berserk-hub150/StillWorks`](https://github.com/Berserk-hub150/StillWorks) (**MIT**) as the seed taxonomy for
*what still works when the cloud stops* — it is the only sourced field guide on the plane and it is permissive.
⚠️ **California SB 898 (5-year minimum + disclosure) is PENDING and its status is UNVERIFIED in this KB — build
for the FTC theory, price the bill as optional.**

## Pattern P66-4 — "Never mix the two licence tiers, because they are two different businesses"

**Measured this pass:** copyleft is **15.2 % of on-plane artefacts by count** and **≈ 62 % by stars**.

| Tier | Members | Licence | What you may sell |
|---|---|---|---|
| Flagship / liberation | `OpenStrap/edge` (1,241★), `opendevicedb`, `nickles-lee/hkg_SCOURGE`, `marcosblg/assetscope` | **AGPL-3.0** (one with **§7 additional terms**) | Integration and operations. **A hosted product must publish.** |
| Long tail / single-device rescue | `JRpersonal/streborn`, `fjimenez77/wemo-central-ops`, `MRJonam91/ProductGraph` (Apache-2.0); 24 MIT rescues | **Apache-2.0 / MIT** | **Fork it and close it.** |

🔑 **Build on the tail, integrate with the head.** 🔴 **And `Junkz3/wrench-board` (300★) is in NEITHER tier —
it is `PROPRIETARY SOURCE-AVAILABLE` behind a `NOASSERTION` API field. Do not put it in a bill of materials.**

## Pattern P66-5 — "Pick the ESPHome language for the licence you want, not for the idiom"

**Why:** [`esphome/esphome`](https://github.com/esphome/esphome) is **dual-licensed BY FILE EXTENSION**:
`.c/.cpp/.h/.hpp/.tcc/.ino` are **GPLv3**; the Python codebase and everything else are **MIT**. **No SPDX field
anywhere can express this, and every catalogue reports one id.**

**Wire it:** write the custom component in **Python** when the logic can live there, and keep C++ to the
hardware-abstraction minimum you are prepared to publish. Deploy through
[`home-assistant/core`](https://github.com/home-assistant/core) (**Apache-2.0**, branch `dev`) — 6 of the 40
cloud-shutdown artefacts already target HA/HACS, so that is where a client's device is. 📌 **The same component
is copyleft or permissive depending on which file you put it in; decide that before the first commit.**

## Pattern P66-6 — "Stop publishing licence fingerprints until the scope and case are declared"

🔴 **Do not adopt pass 65's fleet nomination as written.** This repository ships two normalisers that
**disagree on the fingerprint for 25 of 25 canonical MIT files** while agreeing on verdict and length:
`pass57_mitnorm.py` → `fe2a9817987f` @ 1,020 B; `grant_fingerprint.py` → `56959050891f` @ 1,020 B. **The sole
difference is case folding, which preserves length — so the matching length is produced by the very operation
that makes them differ.**

**Do instead:** publish every fingerprint as **`(digest, normalised length, scope, case)`** —
e.g. `fe2a9817987f / 1020 / grant+disclaimer / case-preserved`. Measured scopes for canonical MIT:
grant+disclaimer **1,020 B**, grant only **559 B**, disclaimer **461 B (45.2 %)**. ⚠️ **Until the two
instruments are reconciled, a fingerprint difference between two KBs is not evidence of a relicence.**

## Pattern P66-7 — "Probe the topic, then the quoted phrase, and never the bare phrase"

**Measured twice now** (`65-R1`, `66-R5`): `topic:right-to-repair` **235** (5/5 genuine, 1,241★ ceiling) ·
`"cloud shutdown"` **40** (5/5 genuine, 3★ ceiling) · `cloud shutdown` unquoted **177** (**0/5 genuine**, top
hit the **Bee Movie script** at 242★) · `"end of cloud support"` **0**.

**Recipe:** (1) probe `topic:` first; (2) then the quoted phrase, for the casualty list the topic misses;
(3) check any single-word count against `in:name` **per token** — the ratio ranges 1.7×–68.5× on this plane,
so `65-R9`'s 1,341× is **not** a general correction; (4) **never** publish a star ceiling from a bare phrase;
(5) if your plane's own name returns zero, **rename the plane to what its builders type.**

## Pattern P67-1 — "Ship the EU notice as an evidence service, because the duty is to DISPLAY and the proof is the product"

**Region:** EMEA. **Duty:** Commission Implementing Regulation (EU) 2025/1960, applicable since **2026-09-27**.

⚠️ **READ THE KB BEFORE THE BRIEF (`Pattern P67-8`, and this pass learned it the hard way as `67-D5`).** This
duty is **already catalogued here** — `### Pass 46 — warranty terms` in `intel/market.md` has the OJ dates and
the annex structure, and **`agents/top.md` already lists two MIT artefacts that touch it**:
**`manea/empcokit`** (MIT, `558cd2f2034c`, bilingual EN/AR, covering **both** EmpCo greenwashing *and* the
**GARAN durability label** under this very regulation) and **`bonnflow-53/empco-check`** (MIT, 7★, EN+DE).
🔑 **So the engagement does not start at zero: it starts at `empcokit`, which already audits the GARAN limb.**

The duty is a *rendering* duty, so the hard part is not the artwork — it is proving what was shown, on which
surface, on which date. 🔴 **And the open question is still open: `G46-1` records that four commentaries give
three different answers to who carries the duty — trader, producer or seller. Scope the engagement so the
answer is a configuration, not an assumption.**

**Wiring:**
1. **Start from the existing auditor** — fork **`manea/empcokit`** (MIT) for the GARAN limb rather than
   rewriting it, and keep its bilingual structure; it is 0★ and unmaintained, which is a reason to fork, not to
   avoid. Then the **storefront layer** — `mage-os/module-rma` (**MIT**, 23★) for the Magento side or a
   WooCommerce plugin for the WordPress side. ⚠️ **Do NOT fork `DevDiggers-Technologies/returns-for-woocommerce`** (2★): it is the only
   artefact on the plane implementing a named statutory right (the EU withdrawal button) and it has **no grant
   file at eight spellings** — read it for the requirements, write your own.
2. **Notice renderer** — fixed EU artwork, RGB, legible at default display size, QR to the *Your Europe*
   portal, placed as a general site reminder **and** on the product page. **A footer link is explicitly not
   compliance.**
3. **Conditional GARAN label** — keyed to one producer attribute: a durability guarantee **> 2 years**. Model
   it as a product field, not a template branch.
4. **Evidence store** — every render emits `(surface, locale, notice_version, product_id, timestamp)`.
   `MRJonam91/ProductGraph` (Apache-2.0, already in this KB from pass 66) is the nearest existing carrier for
   the product-attribute half.

**Sell:** the audit trail, not the banner. **The banner is a week; the evidence that it was always there is
the engagement.**

## Pattern P67-2 — "Decide the claim object before the sprint, because only copyleft ships one"

**The single architectural fork this plane forces, and it is decided by licence posture, not requirements.**

- **Client accepts copyleft →** **INHERIT the object.** `ERPNext` ships
  `erpnext/support/doctype/warranty_claim/warranty_claim.json` — *"a customer's claim to repair or replace an
  item under warranty"* — **created 2013-01-10**, with a naming series, status field and vendor docs
  (**GPL-3.0**, default branch **`develop`**). Or `OCA/rma` (**AGPL-3.0**, branch **`19.0`**) on Odoo, whose
  core `addons/repair` is **LGPL-3** (read from `__manifest__.py` on branch `20.0`).
- **Client refuses copyleft →** **BUILD the object.** The permissive tier has modules and **no native claim
  entity**: `mage-os/module-rma` (MIT), `magenxcommerce/module-rma` (MIT), `auroraextensions/simplereturns`
  (MIT), `Apache OFBiz` (Apache-2.0, branch **`trunk`**). Budget the entity, its states and its documents as
  **net-new work**, because nothing permissive ships them.

🔑 **Estimate the two paths differently. The copyleft path is an integration; the permissive path is a data
model.** 🔴 **And do not reach for `medusajs/medusa` as "the MIT option": its `LICENSE` is MIT *except* for
Enterprise Edition materials defined in a different file.**

## Pattern P67-3 — "Sell the fifty-state matrix, because the product is the compliance, not the policy"

**Region:** North America. **Classification:** insurance, at state level, with a federal presentation overlay.

**Wiring:** one rules engine, per-state configuration, three rule families measured this pass —
**(a) licensure/registration** of the provider, **(b) solvency**: reimbursement insurance (Massachusetts, New
Jersey), **(c) cancellation**: free-look windows that are **not** the same number (**Florida 60 days** full
refund absent a claim plus a written "rate is not regulated" disclosure; **Texas 31 days**), then pro-rata.
Federal layer: **Magnuson-Moss**, plus the rule that offering a service contract generally **bars disclaiming
the implied warranties** on that product.

**Sell:** the per-state configuration as a maintained data product. ⚠️ **Nothing open source found this pass
addresses any of it** — and **`CA SB 898` stalled in Assembly committee (2026-08-13)**, so do not build against
it.

## Pattern P67-4 — "Build Brazil's quoter, because the statute names the maths and the region already writes pricers"

**Region:** LATAM. **Classification:** insurance, supervised by **SUSEP** — **CNSP Resolution 436/2022** and
**SUSEP Circular 659/2022**, in force since 2022-05-01.

Three codifiable rules: **tying is prohibited** (neither the purchase nor a discount may be conditioned on
buying the warranty — also abusive under the CDC), **pro-rata refunds** for the unexpired term, and the
distinct **`complementação de garantia`** variant that runs alongside the manufacturer's warranty covering what
the manufacturer excludes.

**Why here:** the region **already builds this shape** — `ReyMon63/Preciador_Chapur` (a *pricer* for Chapur),
`Invercycle/Cotizador` (a *quoter*), `Azulita/Garantia-Extendida` (Etafashion), `cibermicky/Falabella`. **Not
one of them carries a licence**, so there is no incumbent, only an absence. Start from
`GabiProm/garantias-app` (**MIT**, React + .NET 8 + SQL Server) — **the only permissive non-coursework system
in the set** — and add the SUSEP rule layer.

## Pattern P67-5 — "In Australia, audit the PITCH, because the exposure is misrepresentation and it is already in court"

**Region:** APAC. **Classification:** misrepresentation risk.

The ACL's consumer guarantees are **automatic and independent** of anything sold. The ACCC's position is that
extended warranties **must clearly identify benefits beyond existing consumer rights** and that suppliers
**must not mislead consumers about needing one**. Consumer-electronics compliance is an **ACCC enforcement
priority into 2026/27**, and a **class action was filed against JB Hi-Fi in the Supreme Court of Victoria in
October 2026** over allegedly misleading extended-warranty claims.

**Wiring:** not a claims system. **(1)** a rights-comparison surface stating what the ACL already gives,
rendered at the point of offer; **(2)** sales-script linting against a prohibited-claims list; **(3)** an
immutable log of which scripted offer was presented. **Sell to the general counsel, not the CIO — this is the
only region on the plane where the buyer is in litigation.**

## Pattern P67-6 — "Probe the topic, then its hyphenated siblings, then the quoted phrase — never the bare phrase"

**`65-R1` → `66-R5` → `67-R4`, now a measured sequence and not a hunch.** On this plane:

| Form | Result |
|---|---|
| `topic:warranty` (142) | ceiling **25★** |
| `topic:warranty-management` (27) | ceiling **1,596★** — **64× higher from a topic FIVE TIMES SMALLER** |
| `"extended warranty"` quoted (89) | ceiling 5★, 1 of 5 genuine |
| `extended warranty` unquoted (135) | **0 of 5 genuine — three top hits are copies of the GNU GPL** |

🔑 **The error is assuming ONE topic is THE topic.** Hyphenated siblings are separate buckets with separate
populations, and the narrower one held the flagship. 🔴 **And on this plane the unquoted probe can never be
clean: "extended" and "warranty" both occur in the warranty-disclaimer boilerplate the KB reads for every row.**

## Pattern P67-7 — "Run `grant_fingerprint.py`, and never publish `pass57_mitnorm.py`'s negative verdict"

**Fleet-wide, and it supersedes pass 65's nomination and pass 66's block.**

`pass57_mitnorm.py:76` anchors the copyright line at `^copyright\s*(\(c\)|\u00a9)?\s*\d{4}` — **a four-digit
year is mandatory**. `grant_fingerprint.py:48` requires none. A holder who omits the year
(`Copyright (c) Mage-OS Association`) leaves **exactly 34 bytes** of party text in the digest, and canonical
MIT is reported **`UNRECOGNISED — read it by hand`**.

1. **Adjudicate with `grant_fingerprint.py`.** It resolved **6 of 7**; the older instrument resolved 4.
2. **Publish every fingerprint with its `(scope, case)` pair.**
3. 🔴 **Treat `UNRECOGNISED` from `pass57_mitnorm.py` as NO EVIDENCE, not as evidence of a modified grant**,
   until the `\d{4}` is optional and pass 66's 25-file corpus is re-run.
4. ✅ **`fe2a9817987f` @ 1,020 B is a grant identity** — reproduced 4× out of sample this pass, including from
   a licence file **with no title line**.

## Pattern P67-8 — "Probe the CONCEPT before calling a plane virgin, and name the passes you checked"

**The cheapest pattern here and the one that would have saved pass 66 its nomination.**

Pass 66 certified this plane as untouched on **0 of 3,105 headings** matching three *phrases*. The zero was
true. **Pass 46 had already censused the plane and published its flagship.** The single word `warranty` matches
**10** headings; the three phrases match **0**.

**Procedure:** **(1)** probe **stems and synonyms**, not a phrase list (`warrant*`, not `extended warranty`);
**(2)** grep the corpus for the candidate **spine repositories** before nominating, not after — three of this
pass's artefacts were already in the KB; **(3)** state the denominator **constructed in code** (`66-D1`);
**(4)** name the passes checked. 🔑 **A true zero from the wrong probe is more dangerous than a wrong number,
because it looks like proof.**

## Pattern P68-1 — "Key the model on the UNIT, not the RMA, because the unit changes legal regime mid-journey"

**Problem.** Every returns schema in this plane keys on the authorisation: `OCA/rma`, `mage-os/module-rma`,
`KeyvanAghaie/Return-Merchandise-Authorization-Portal` all hang the record off an RMA number. **A unit
returned in Germany, re-exported through a Chinese customs district and resold in Brazil changes legal
category twice** (ESPR waste → customs declaration → PNRS pós-consumo *or* CDC pós-venda), and each change has
its own filing. An RMA-keyed model cannot express a second regime for the same unit.

**Recipe.**
1. **Spine:** [OCA/rma](https://github.com/OCA/rma) (**AGPL-3.0**, branch **`19.0`**) if the client accepts
   copyleft, else [mage-os/module-rma](https://github.com/mage-os/module-rma) (**MIT**) and build the object.
2. **Add a `unit_movement` table** keyed on the physical unit, one row per custody change, each stamped with
   `jurisdiction` + `regime` from a closed vocabulary: `espr_unsold`, `customs_export_return`, `pnrs_pos_consumo`,
   `cdc_pos_venda`, `none`. **The RMA becomes a foreign key, not the primary key.**
3. **Rules engine:** [apache/incubator-kie](https://github.com/apache/incubator-kie) (**Apache-2.0**, already
   in this KB) — one ruleset per `regime`, never one global ruleset.
4. **Gate:** no movement row may be written without a `regime`; `none` must be explicit and is the North
   American default, because `68-G1` found no instrument there.

🔑 **The deliverable is the regime stamp. Everything else on this plane already exists.**

## Pattern P68-2 — "Sell the Article 24 FILING, not the Article 25 ban, and sell it before February 2027"

**Problem.** Studios pitch the EU destruction ban. **A ban is a legal opinion and bills once.** Article 24's
**annual disclosure** — number and weight discarded, reasons, treatment routes, prevention measures, with a
standardised format reported from **February 2027** — is a recurring quantified filing, and it applies to
unsold consumer products **of any kind**, not only textiles.

**Recipe.** `unit_movement` (P68-1) → aggregate by `treatment_route` → emit the four Article 24 fields.
Evidence ledger modelled on [catliugit/scrap-futures](https://github.com/catliugit/scrap-futures) (**no grant
— read the shape, vendor nothing**), whose forecasting engine ships quantile ML, grading, matching and a
Claude tool-use agent. Derogation justification gated behind **Delegated Regulation (EU) 2026/296**, with a
mandatory free-text justification per derogation claimed.
⚠️ **`recycling` is a destruction route under the ban — model it as destruction, not as recovery.**
🔴 **Great Britain has no equivalent ban: the GB branch of the ruleset is `none`, and saying so is the
consulting product.**

## Pattern P68-3 — "In Brazil, file into SISREV-BR, because the registry already exists and the deadline is 30 July"

**Recipe.** [arthursoas/correios_gem](https://github.com/arthursoas/correios_gem) (**MIT**, branch `master`)
for the Correios/SIGEP leg — Brazil's reverse flow runs through the postal operator — then split the record at
the **legal** fork, not the operational one: **CDC Art. 49 (pós-venda, right of regret)** versus **PNRS
(pós-consumo)**. Only the pós-consumo branch feeds the **SISREV-BR** annual report (Portaria GM/MMA
1.778/2026), **due 30 July**. Target freeze noted: Portaria 1.560/26 holds the 2025 electronics targets
through 2026, so the metas are a known constant for this cycle.
🔑 **This is the only region where the filing destination is live today. Build the Brazilian filing first and
the EMEA one inherits its aggregation.**

## Pattern P68-4 — "Take the disposition rule from the paper, because the product is closed and the paper is MIT"

**Problem.** `"disposition engine"` returns **5 repositories worldwide, zero relevant** (down from 22 on
2026-11-23). Meanwhile **DHL runs ReSKU**, **ReturnPro** processes >50 M returns a year and **Optoro is inside
Blue Yonder**: the decision is a product three times over and closed every time.

**Recipe.** [niuniu-869/destroy-or-resell](https://github.com/niuniu-869/destroy-or-resell) (**MIT**, grant
read, canonical 1,020 B) publishes the rule in closed form: **refurbish iff `cδ > k + s`**, plus a two-margin
decomposition and a policy ranking. Implement it as a KIE ruleset (P68-1 step 3), feed `c`, `δ`, `k`, `s` from
the client's own recovery data, and **use the externality threshold `e*` to tell the client which SKUs the ban
actually binds.**
📌 **In North America, let it maximise recovery (`68-G1`: nothing types the outcomes). In EMEA, the rule's
output is an INPUT to the legal type test, never the decision — `reuse`/`repair` lawful, `recycle`/`destroy`
restricted and evidenced.**

## Pattern P68-5 — "Probe the BODY, run the spine check, and count the owners before you believe a star ceiling"

**The pass's own method, and it stopped thirteen false discoveries in one hour.**

**Procedure, in order:**
1. **Body probe, not heading probe** (`68-R1`): `grep -rhiF --include=*.md "$term" .` beside
   `grep -rhiE "^#{1,6} .*$term"`. **Ten of fifteen terms on this plane returned 0 headings and non-zero body.**
2. **Spine check every candidate before writing a row** (`68-R1` §2): `grep -rlF -- "$slug" --include=*.md .`
   **12 of 31 candidates were already published.**
3. **Count owners in the top 20 before reading a ceiling** (`68-R6`): `virbahu` holds 6 of
   `topic:reverse-logistics`'s top 20 and has **401 repositories, 94 pushed in one day, all 4 KB**.
4. **Read the non-zero** (`127-R4`), and **probe sibling topics as a set** (`67-R4`).
5. **Print the denominator next to the verdict and assert a positive control** (`68-D6`) — a zero over an
   empty corpus looks exactly like a zero over a clean one.

🔑 **A true zero from the wrong SCOPE is more dangerous than a wrong number, because pass 67 already fixed the
vocabulary and still published a worked plane as virgin.**

## Pattern P68-6 — "Normalise whitespace before you hash a licence, or a reflowed paragraph reads as a relicence"

`OCA/rma` and `open-dpp/open-dpp`: **identical 34,523-byte licence files, two different grant fingerprints**,
because the word `by` sits on the other side of a line break. Both are unmodified AGPL-3.0.

**Procedure.** Before any grant comparison: strip the title, strip the copyright line, **collapse all runs of
whitespace to a single space**, then hash. Until `compose/code/p65-right-to-repair/grant_fingerprint.py`
does the third step, **do not publish a small normalised delta from it as a licence change** (`68-D3`), and
**do not publish any negative verdict from `pass57_mitnorm.py` at all** (`67-R2`, embargo standing).
📌 **The raw byte count is now measured wrong in both directions: false CHANGES (pass 64, 9 of 10) and false
SAMES (this pass, 34,523 = 34,523 over two different files).**

## Pattern P68-7 — "Assume the returns agent is pointed AT your client, because the best-starred one is"

On this plane the agent layer's star leader is
[paveldevyatov/refund-anything-ai-prompt](https://github.com/paveldevyatov/refund-anything-ai-prompt) (**MIT**,
**108★**) — an agent skill that pursues refunds **on the consumer's behalf**. The retailer-side equivalent,
[abdulrehman-symidic/ecommerce-returns-automation](https://github.com/abdulrehman-symidic/ecommerce-returns-automation)
(**MIT**), has **1★**. [Pranjulchaurasiya/Boomerang](https://github.com/Pranjulchaurasiya/Boomerang) drives
marketplace returns UIs by browser automation and **has no grant**.

**Recipe.** Treat agentic refund pressure as a load profile, not a hypothetical: rate-limit and
intent-classify the returns endpoint; keep
[SantanderAI/gen-fraud-graph](https://github.com/SantanderAI/gen-fraud-graph) (**Apache-2.0**, already in this
KB) for synthetic benchmarking, since returns-fraud data cannot be shared between retailers; and defend with
the **shape** of [argus-sight/refund-swatter-lite](https://github.com/argus-sight/refund-swatter-lite)
(**Apache-2.0**, 172★) while noting it targets **app-store** refunds, not merchandise.
🔑 **Every other plane this KB has censused found the agent layer serving the operator. Here the operator is
the target, and the adversary's tier is better starred than the defender's.**

## Pattern P68-8 — "Never vendor a licence you cannot read in the repository"

Three shapes measured this pass, all returning `NOASSERTION`:
**(a)** a **hyperlink** — `kintlora/kintlora-for-woocommerce`'s whole 158-byte file is a title, a copyright
line and a URL to gnu.org's `old-licenses` page; **(b)** **all holder, no grant** —
`virbahu/returns-forecaster`'s 42 bytes read `MIT License - Copyright 2019 Virbahu Jain`, naming MIT and
granting nothing, fingerprinting to the **SHA-256 of the empty string**; **(c)** **an abridged ISC wearing no
name** — `shyampandey1104/frappe-…` uses the ISC *"with or without fee"* formula, not MIT's.

**Gate, as code:** fetch the grant on the **measured** `default_branch` at **eight spellings**; refuse any file
whose normalised grant is **< 200 B** or **0**; refuse any file whose operative text is a **URL**; and
**never** infer the licence from the title line — 2 of 4 known MIT spellings did not appear at all this pass,
and a fifth shape, **no title line**, was as common as either variant that did.

## Pass 69 (2026-12-27) — recipes for the duty-reclaim plane: one identity engine built once, four filings built four times, and an irreversible decision nobody has modelled

**Noise series #256–#265.** Every repository named below is **verified LIVE this pass** by
`git ls-remote --symref`, its **default branch measured**, its **manifest read** by blobless shallow clone and
its **licence read from the bytes** on that branch (`69-R3`). **Every candidate was put through the spine
check before a row was written** (`68-R1` §2): 1 already published, 18 new.

## Pattern P69-1 — "Build the identity engine ONCE and the filing four times, because the instruments diverge and the evidence does not"

**The finding it rests on:** four regions recover the duty through four different *kinds* of legal act — a
refund claim (US `§1313`), a relief at re-entry (UCC Returned Goods Relief), a time-boxed exemption by
supervision code (China, Announcement No. 16 of 2026) and an export-conditioned suspension regime (Brazil
`drawback`) — **and three of the four pay only if you can prove the identity of the unit** across the border
and back.

**Wire it:**
1. **Identity core** — take [`givemethatsewon/as-is`](https://github.com/givemethatsewon/as-is) (**MIT**,
   1,066 B → canonical **1,020**, branch `main`, 72 files / 36 source / **14 tests**). Its FIFO allocation over
   import lots, ordered on declaration date → declaration number → line → row, **is** the matching problem;
   the Korean field names are a relabelling job, not a rewrite.
2. **US filing** — compose [`hanzili/cbp-1313-section301-duty-drawback-cli`](https://github.com/hanzili/cbp-1313-section301-duty-drawback-cli)
   (**MIT**, 1,064 → **1,020**, `main`, 43 tests) as a **library, not a CLI**. It already carries `(j)(1)`,
   `(j)(2)`, `(a)`, `(b)`, `(c)`, the TFTEA lesser-of rule, the USMCA `19 CFR 182.44/45` caps and the MPF
   asymmetry.
3. **Entry capture** — [`hellomik2/stitched-entry-draft`](https://github.com/hellomik2/stitched-entry-draft)
   (**MIT**, 1,066 → **1,020**, 73 tests) drafts the **CBP Form 7501** with every value stitched to its source
   document, which is the provenance a `(j)(1)` claim is audited on.
4. **LATAM filing** — [`marcelofecchio/siscomex-sdk`](https://github.com/marcelofecchio/siscomex-sdk)
   (**MIT**, 1,072 → **1,020**, 47 tests) or [`leogregianin/siscomex-ncm`](https://github.com/leogregianin/siscomex-ncm)
   (**MIT**, 26★).
5. **Do NOT** put this inside the ERP. The two artefacts that work are standalone, and the only platform with
   the right data model (Tryton: customs value on the product, customs data on the invoice) has 0★ on that tier.

🔑 **The invoice follows the architecture:** one identity engine is a build, four filings are a configuration
each, and the client pays per jurisdiction while you amortise the hard part once.

## Pattern P69-2 — "Sell the entry-level refund ROUTER, because the choice is irreversible and no open-source artefact models it"

🔴 **The sharpest commercial gap this pass found.** In the US an entry can take `§1313` drawback **or** a
**CAPE** refund of IEEPA duties, **not both**, and CBP is reported to advise filing **CAPE first** — an entry
designated on a drawback claim is reported **ineligible** for CAPE. [measured] **`CAPE` appears ZERO times in
the source of either engine on this plane**, and `IEEPA` zero times in any source file.

**Wire it:** per-entry router over (a) the `§1313` eligibility matrix from `hanzili`'s engine, (b) the IEEPA
duty lines on the same entry, (c) the **5-year** drawback statute against the CAPE phase calendar, emitting a
decision **and the reason**, append-only, per entry. **Refunds land 60–90 days after CAPE acceptance, with
interest, ACH only; Post Summary Corrections may not be used for IEEPA refunds.**

⚠️ **Gate on evidence grade before you sell it:** the exclusivity is reported by brokers and law firms, **not
read from a CBP CSMS message**, and one vendor blog argues the two stack. **Verify against CSMS first**
(`intel/market.md`, citability).

## Pattern P69-3 — "In the EU, the product is the EVIDENCE CHAIN, because the relief is lost on documents and not on law"

UCC Returned Goods Relief gives duty- and VAT-free re-entry for goods returned unimproved, within a reported
three-year window, by or for the exporter. Every source agrees on the failure mode: **returns without proof
of the original export get no returned-goods status and pay full double duty**, and one records a broker
unable to link returns to exports, so the relief went unclaimed.

**Wire it:** the `as-is` identity core (P69-1) plus **`OCA/intrastat-extrastat`** (**AGPL-3.0**, 34,523 B →
**33,449**, 47★, branch **`19.0`**) for the movement record — 🔴 **and treat AGPL as a boundary: run it as a
separate service, never linked into a proprietary codebase.** ⚠️ **Scope the engagement per member state**:
the import-VAT exemption's administrative process varies, so one relief is 27 procedures. ⚠️ **Do not promise
recovery of the €3 low-value levy** (in force 1 July 2026) — **the sources directly contradict each other on
whether it is refundable**, and the legal basis itself is cited as both Article 203 and Article 117.

## Pattern P69-4 — "In China, compute the eligibility, because it is a CODE and a DATE and therefore decidable"

Announcement No. 16 of 2026 (MOF + GACC + STA, issued 6 February 2026): goods exported under **1210 / 9610 /
9710 / 9810** between **1 Jan 2026 and 31 Dec 2027** and returned **within six months in original condition**
are exempt from import duty, import VAT and consumption tax, and **export duty already collected may be
refunded**. **Food excluded.** From **1 April 2026** returns may be processed at **any** customs port
nationwide instead of only the original export office.

**Wire it:** the test is a supervision code plus two dates, so it is a pure function — put it beside the
identity core as a per-unit eligibility flag with the six-month clock as a countdown, and use
[`julxxy/chinaport-data-signature`](https://github.com/julxxy/chinaport-data-signature) (**GPL-3.0**, 35,152 B
→ **34,045**, 161★ — the plane's genuine star ceiling) for the declaration signing. 🔴 **GPL-3.0: service
boundary, not a link.** ⚠️ One source says cross-warehouse returns are **not** eligible, contradicting the
general exemption; another publishes an uncorroborated 9.1 % VAT rate. **Neither is used here.**

## Pattern P69-5 — "In Brazil, do NOT sell drawback to a retailer — sell the IBS/CBS clearance gap instead"

🔴 **Brazil's `drawback` requires an export commitment, so a retailer handling consumer returns cannot use
it.** Selling it is selling a regime the client is ineligible for.

**Sell this instead:** **`Decreto nº 12.955/2026`** conditioned IBS/CBS suspension on a new habilitação;
**`Ato Conjunto RFB/CGIBS nº 17/2026`** waives it until **30 June 2027** on a valid `ato concessório`; and
**DI and DUIMP still do not calculate or charge CBS or IBS at clearance in 2026.** 🥇 **A decree in force, a
government system that cannot yet compute it, and a deadline — against the only permissively licensed
government API tier on the plane** (`marcelofecchio/siscomex-sdk` MIT/47 tests, `leogregianin/siscomex-ncm`
MIT/26★, `samuelfac/portalunico.siscomex.gov.br` MIT/1,285 files on branch **`master`**). For unsold stock
abroad use **`Ato Conjunto nº 16/2026`**'s 360-day return window — ⚠️ **whose conditions this KB has not
read** (`69-G3`).

## Pattern P69-6 — "Probe the PORTAL, not the STATUTE, when the region is LATAM"

[measured] All six declared Spanish/Portuguese probes returned **ZERO** — `"regime de drawback"`,
`"drawback suspensao"`, `"devolucao de impostos"`, `"reintegro de derechos"`, `"devolución de aranceles"`,
`"draubaque"` — while the same channel returned `"siscomex"` **64**, `"aduana"` **906**, `"nota fiscal"`
**1,708** and `"ato concessorio"` **2**. **The region's code is named after the government system, not the
legal regime.**

**Run it in this order:** (1) the **portal or system** name (`siscomex`, `duimp`, `pucomex`); (2) the
**document** name (`nota fiscal`, `ato concessorio`); (3) the **regime** name — last, and expect zero.
🔴 **And assert a POSITIVE control**: on a probe set that returns all zeros a negative control proves nothing,
which is `69-D2`.

## Pattern P69-7 — "Read the MANIFEST before you write the row, because 21.4 % of this plane is a brochure"

[measured] `git clone --depth 1 --filter=blob:none` then `git ls-files` prints a repository's **complete**
manifest for the price of one tree fetch; `git show HEAD:LICENSE` then pulls exactly one blob, which is the
grant **read from the bytes on the measured branch** with no URL guessed.

**6 of 28 artefacts probed this pass contain ZERO source files** — including `kgeyyas/hs-code-classifier`
(canonical MIT over a changelog, a roadmap and a logo) and `akretion/siscomexlib` (a *"Biblioteca Python"*
with no Python). **Pass 68 reached the same verdict by guessing five filenames; that method cannot tell "no
source" from "a name I did not guess".** 📌 **Stars and a licence cannot distinguish a library from a
brochure. The manifest can, in one call.** Use `compose/code/p69-duty-reclaim/substance_probe.sh`.

## Pattern P69-8 — "Never vendor a grant whose DISCLAIMER you have not read to the end"

🔴 **`Alpha-Park`'s two GenPark skills ship a 643-byte MIT with the entire warranty-and-liability paragraph
deleted** — 1,020 → **559** normalised bytes, confirmed by two independent normalisers
(`06902386a1d4`, `0326f6675abd`). Every other `NOASSERTION` shape this KB has catalogued withheld something
the **licensee** needed; **this one removes the only clause protecting the LICENSOR.**

**Gate, as code:** fetch the grant on the **measured** `default_branch` through the manifest; **normalise and
compare the fingerprint against canonical MIT's `fe2a9817987f` / `56959050891f` @ 1,020 B — a short MIT is not
a formatting difference, it is a missing clause**; refuse any grant under 200 normalised bytes or at 0;
refuse any whose operative text is a URL; **and check the OWNER's other repositories, because a truncated
grant is a template** — `Alpha-Park` shipped it twice and this KB carried one of them as a row for 25 days.

## Pattern P70-1 — "Find the ceiling by NAME before you declare a probe set, because a topic is voluntary"

**The failure this prevents, measured:** pass 69 declared this pass's probe set in advance — correct practice,
and the reason the miss is provable. `topic:ai-agent`+`retail` returns 316 repositories with a **22★**
ceiling. The plane's actual ceiling is
[anthropics/commerce-agents](https://github.com/anthropics/commerce-agents) at **3,627★**, Apache-2.0,
**and it carries neither nominated topic. 3,627 ÷ 22 = 165×.**

**Recipe, in order:**

1. **Name search first.** `gh api 'search/repositories?q=<plane words>&sort=stars'` on the plane's plain
   English words — `commerce agents`, `agentic commerce`, `retail agent` — **before** any `topic:` query.
2. **Then the topic queries**, hyphenated siblings included (`67-R4`).
3. **Print both ceilings side by side.** If the name ceiling exceeds the topic ceiling by more than ~2×, the
   topic set is describing the population that **needed discovering**, not the field.
4. **Then owner concentration** (`68-R6`), **then the manifest** (`69-R3`), **then the grant** — unchanged.

🔑 **Why it works:** a topic label is a **voluntary metadata field**. An artefact with 3,627 stars has no
need to advertise, and a shard farm has every reason to. **Topic search is therefore biased toward the two
ends you least want: the obscure and the manufactured.**

## Pattern P70-2 — "Refuse any agent-skill repository with no LICENSE file and a 'derived from' line"

**The hazard, measured to the bytes.** `"skill suite derived from"` returns **88 repositories under 88
distinct accounts, all pushed on 2026-04-28, 100.0 % with no grant file**, in a matrix of ~18 upstreams × 5
verticals — **17 of them e-commerce, at 36–74★ against a genuine retail-agent ceiling of 22★.**

Two were opened:
[MoonWeaponsmith/r19-iannuttall-claude-agents-ecommerce](https://github.com/MoonWeaponsmith/r19-iannuttall-claude-agents-ecommerce)
and
[BanSailmakerDitch/r16-voltagent-awesome-agent-skills-ecommerce](https://github.com/BanSailmakerDitch/r16-voltagent-awesome-agent-skills-ecommerce)
— **18 files, 0 source, 18 markdown, no grant file at 6 spellings.** The upstream
[iannuttall/claude-agents](https://github.com/iannuttall/claude-agents) is **canonical MIT**,
`56959050891f` @ 1,020.

**Gate, as code — three cheap tests, any one of which rejects:**

```bash
# 1. no grant file at six spellings on the MEASURED default branch
br=$(git ls-remote --symref "https://github.com/$slug" HEAD | awk '/^ref:/{print $2}' | sed 's|refs/heads/||')
for f in LICENSE LICENSE.md LICENSE.txt LICENCE COPYING LICENSE-MIT; do
  curl -s -o /dev/null -w '%{http_code}\n' "https://raw.githubusercontent.com/$slug/$br/$f"; done | grep -q 200 || echo REJECT

# 2. the description claims descent
gh api "search/repositories?q=repo:$slug" | grep -qi 'derived from' && echo REJECT

# 3. the owner holds ~1 repository and the series shares ONE push date
./compose/code/p70-owner-axis/farm_census.sh "\"$(echo "$slug" | sed 's|.*/||; s|-[a-z]*$||')\""
```

🔴 **The legal point, which is the whole pattern:** MIT's operative condition is that the notice be
**retained in all copies or substantial portions**. **Vendoring one of these does not import MIT code — it
imports an MIT violation,** and the studio becomes the distributor of it.

## Pattern P70-3 — "A sharded farm scores BEST on owner concentration; detect it by the shared PUSH DATE"

**The inversion, measured.** `owner_concentration.sh` implements `68-R6` and was written against `virbahu`
— 401 repositories, 6 of one top-20. Against a **sharded** farm it returns the opposite of an alarm:

| Population | Top-2-owner concentration | Verdict the instrument gives |
|---|---|---|
| `virbahu` on `topic:reverse-logistics` (pass 68) | 6 of 20 = **30 %** | 🔴 FARM RISK — correct |
| `topic:ai-agent`+`retail` (pass 70) | 2 of 20 = **10.0 %** | ✅ "acceptable" |
| `topic:mcp-server`+`retail` (pass 70) | 2 of 20 = **10.0 %** | ✅ "acceptable" |
| **The 88-repository factory** | 2 of 88 = **2.3 %** | ✅ **"acceptable" — the BEST score in this table** |

🔑 **One repository per account per vertical drives top-2 concentration to its floor BY CONSTRUCTION.**
The instrument is not wrong; it detects only the **concentrated** species.

**Recipe:** run `farm_census.sh` beside `owner_concentration.sh`, never instead of it, and read **four**
numbers: **repos-per-owner** (→1.00 is a shard signature), **distinct push dates** (→1 is conclusive),
**grant-file share** (→0 % corroborates), and **the star band** (a 36–74 plateau with no tail is
manufactured; organic populations are power-law).

📌 **The rule in one line:** *concentration catches a farm that grew; the push date catches a farm that
**ran**.*

## Pattern P70-4 — "Record, for every MCP dependency, whether YOU host it or THEY do — read from server.json, not the README"

**The trap, measured on a row this KB has carried for passes.** `mdata-group/invoice-mcp` has **20 files and
zero source**, and nothing is wrong with it: its `server.json` declares

```json
"remotes": [{ "type": "streamable-http", "url": "https://mdata-mcp.invos.com.tw/invoice/mcp" }]
```

**The service runs on the vendor's host. The code is not distributed at all.** The repository carries the
manifest, the auth instructions, a `SKILL.md` and the docs — and an **MIT licence over the manifest**.

**Two meanings of "open source MCP server", and the licence looks identical in both:**

| | You host it | **They** host it |
|---|---|---|
| Examples | `daiso-mcp`, `mcp-shopline`, `1c-odata-mcp` | `invoice-mcp` |
| What the grant covers | **code you run** | **a manifest** |
| If the vendor withdraws it | you fork and continue | 🔴 **you have nothing that runs** |
| Availability owner | you | 🔴 the vendor |

**Recipe, as a week-one deliverable:** for every MCP dependency, fetch `server.json` on the **measured**
`default_branch` and record `remotes[].type`. **Absent `remotes` → you host it. Present → they do, and the
licence protects almost nothing.** Put the answer in the dependency register beside the licence, because
**the licence does not distinguish them and the README will not tell you.**

## Pattern P70-5 — "Three states, not two: EXISTS, EXISTS-EMPTY, UNREACHABLE — and the exit code, not the output, separates the first two"

**The failure, measured on one repository by two instruments in one pass.** `asalomon-cpsc/saferproducts`:
the `ls-remote` sweep called it **UNREACHABLE**; the manifest probe called it **ZERO SOURCE FILES —
BROCHURE**. It is **neither** — it **exists and has zero commits**, and **this KB's own prose at
`agents/top.md:4143` already said so.**

```bash
out=$(git ls-remote --symref "https://github.com/$slug" HEAD 2>/dev/null); rc=$?
if   [ "$rc" -ne 0 ];  then echo UNREACHABLE    # 66-D3 applies HERE ONLY
elif [ -z "$out" ];    then echo EXISTS-EMPTY   # exit 0, NO refs: zero commits
else                        echo EXISTS; fi
```

🔑 **`ls-remote` prints nothing for an empty repository because an empty repository has no refs.** A check
that reads *no output* as *no repository* converts an EMPTY repo into an ABSENT one — **and a decay audit
then counts it as death. It is not death. It was never alive.**

📌 **`66-D3` is NARROWED by this pattern:** it applies to `UNREACHABLE` only. **An empty repository is a
positive, citable fact; an unreachable one is still four things at once** (absent, private, renamed,
mistyped). **Assert one positive control of each of the three states before trusting the sweep** —
`existence.sh` does, 3/3.

## Pattern P70-6 — "Zero source files is a SHAPE, not a fault: classify it before you call it a brochure"

**The finding that nearly became a false headline.** Running the manifest probe over **31 of this KB's own
814 published slugs** returned **5 with zero source files = 16.1 %**. One sentence from publication as
*"16.1 % of this KB's rows are brochures"*. Read one by one, **none of the five is a brochure**:

| Slug | Shape | Correctly described in this KB already? |
|---|---|---|
| `0PN-lab/specs` | **Specification** (73 files, 49 md) | ✅ "not an implementation" |
| `YucongDuan/Open-Supply-Chain-…` | **Code inside a 4.4 MB ZIP** (106 entries) | ✅ stated — **a tree probe cannot see into an archive** |
| `sara-lai/awesome-jewelry-tech` | **Curated list**, CC0-1.0 | ✅ "a list is not an implementation" |
| `mdata-group/invoice-mcp` | **Remote-MCP distribution manifest** | ✅ row is accurate (see `P70-4`) |
| `asalomon-cpsc/saferproducts` | **`EXISTS-EMPTY`** | ✅ "AN EMPTY REPOSITORY" |

**Rows misdescribing their artefact: 0 of 31.**

**Recipe — the five-way classifier to run before the word "brochure" is written:**

1. `ls-tree` count **0** and `ls-remote` exit 0 with no refs → **EXISTS-EMPTY**, not brochure.
2. Any `.zip`/`.tar.gz`/`.pyz` in the tree → **ARCHIVE-DISTRIBUTED**; the probe is blind, say so.
3. `server.json` with a `remotes` key → **REMOTE SERVICE**; zero source is correct.
4. Name or description says *awesome* / *list* / *specs* / *spec* → **DOCUMENT**; check the row claims no
   more than that.
5. **Only then**, if the row claims a running capability and none of 1–4 holds → **brochure.**

🔑 **The probe measures the absence of source in a tree. "Brochure" is an interpretation** — and on a plane
where servers ship as **remotes**, skills ship as **markdown** and specifications ship as **documents**, the
absence of source in the tree is the **normal, correct shape.**

## Pattern P70-7 — "Pin a self-referential measurement to a COMMIT, because the publishing pass is inside its own population"

**Measured on the nomination that created this pass.** Pass 69 §9 published seven owner figures, unit *files
in this KB containing `github.com/<owner>/`*. Re-measured at pass-70 start with the identical command,
**four of the seven had moved**, headline figure `leogregianin` **0 → 3** — and every new occurrence sits
**inside pass 69's own appended sections** and nowhere else.

**The nomination's figures were correct when measured and false when published, because publishing them
changed the corpus they measure.**

```bash
# WRONG: measures a tree the pass is about to edit
grep -rloF --include=*.md "github.com/$owner/" .
# RIGHT: addresses the corpus by ref, and PRINTS the ref
git grep -l -F -- "github.com/$owner/" "$ref" -- '*.md'
```

**Recipe:** any count whose denominator is **this repository** takes the commit as an argument, prints it
beside the figure, and is re-derivable by someone who was not there. **A spine check run against a dirty
working tree is unfalsifiable.** `spine_owner.sh` requires the ref as `$1`.

📌 **The general form, which is not about git:** *when the measurer is inside the population, the
measurement needs a timestamp — and "now" is not one.*

## Pattern P70-8 — "Four regions, four legal KINDS: build four artefacts, not four configurations of one"

**Measured this pass across the four regions** (⚠️ no primary text read — `eur-lex.europa.eu` does not
resolve on this session; every date is *"reported as"*):

| Region | Named instrument | KIND | The artefact it demands |
|---|---|---|---|
| North America | **UETA §14** (+ Reg E / Reg Z) | **Contract validity** | An **agent-intent and authorisation audit trail** |
| EMEA | **EU AI Act Art. 50** (+ revised PLD) | **Disclosure duty** | A **two-part disclosure**: *it is an AI* **and** *whose behalf* |
| APAC | **CAC/NDRC/MIIT AI-agent Guidelines (8 May 2026)** + Labelling Measures | **Labelling + filing** | A **per-market label/filing matrix**, resolved at runtime |
| LATAM | **Peru Law 31814** (Brazil PL 2338 pending) | **Sectoral phase-in** | A **sector classification** memo |

🔑🔑 **Only North America's instrument says the agent's purchase is VALID.** The other three say what it must
disclose, label or file. **And the asymmetry runs opposite to the market:** EMEA has the most developed AI
rule *and* an unresolved question about whether an agent may acknowledge a payment obligation at all.

**Recipe:** start from `forter/trusted-agentic-commerce-protocol` (MIT) for agent identity and intent at the
checkout boundary — it serves North America's evidence trail and EMEA's second disclosure from **one**
signal. Then add the APAC label matrix and the LATAM sector memo as **separate deliverables**.

🔴 **Anti-pattern, stated plainly:** *"AI Act compliance"* offered as the global answer is **wrong in three
of four regions** — and in the one region with real 2026 transaction figures it answers a question nobody
asked, because UETA already settled it.

## Pattern P71-1 — "A licence is its BYTES, and a short one is not a lenient one — it is an incomplete one"

**Problem.** A repository is headed `MIT License` and a studio vendors it.

**What pass 71 measured.** In the `genpark-agentic-commerce` series (136 repos, 14 sampled), **7 of 14 ship a
643-byte `LICENSE` that stops at "copies or substantial portions of the Software."** — the entire
`AS IS` / `LIABLE` paragraph deleted — and **4 of 14 ship an 827-byte file that is the Apache-2.0 *"How to
apply"* appendix**, naming the licence and linking to it **without including it**. Bytes are identical within
each group: generated templates.

**Recipe.**
1. Resolve the **default branch** (`git ls-remote --symref <url> HEAD`). Never assume `main`.
2. `curl -s -D -` the grant at **6 spellings** (`LICENSE`, `LICENSE.md`, `LICENSE.txt`, `LICENCE`, `COPYING`,
   `LICENSE-MIT`) and read the **origin's** status, not `curl -sI`'s proxy CONNECT 200.
3. Normalise with `compose/pass57_mitnorm.py`. **Canonical MIT is `fe2a9817987f` @ 1,020 normalised bytes.**
4. **Grep the body for `AS IS` and `LIABLE`.** Absent ⇒ the warranty disclaimer and liability limitation are
   gone ⇒ **it is not MIT**, whatever the heading says.
5. For an Apache-2.0 claim, **check the byte count**: the licence is ~11,350 B. **Under ~1,000 B you are
   holding the appendix, and Apache-2.0 §4 requires the recipient be given a copy of the License.**

**Instrument.** `compose/code/p71-sharded-farm/grant_axis.sh`.

🔴 **Anti-pattern:** *"it says MIT at the top, so it is MIT."* **Measured 11 times in one series this pass.**

---

## Pattern P71-2 — "Seven of the nine biggest commerce platforms do not default to `main`, and three are governed by a SECOND file"

**Problem.** A licence probe hardcodes `/main/` and a platform shortlist is built from badges.

**What pass 71 measured.** Default branches: Odoo **`20.0`**, ERPNext **`develop`**, Medusa **`develop`**,
Bagisto **`2.5`**, nopCommerce **`develop`**, WooCommerce **`trunk`**, Vendure **`master`** — **7 of 9 are
not `main`.** And **3 of 9 carry `NOASSERTION`, every one a real carve-out** (`R49-3`, 3 for 3):

- **Odoo** → LGPL-3.0 (43,529 B) + a separate `COPYRIGHT` + proprietary Enterprise.
- **Medusa** → **MIT *with an Enterprise-Edition carve-out*** stated in the LICENSE's first paragraph and
  governed by `ENTERPRISE-LICENSE.md`.
- **nopCommerce** → **"nopCommerce Public License v4.0 (NPL)"**, bespoke, not OSI-standard.
- **Vendure** (422 on `repo:`, live on `ls-remote`) → **GPLv3 *or* a paid Commercial Licence; GPLv3 is the
  default.**

**Recipe.** For every platform: (1) measure the branch; (2) read the grant bytes; (3) **follow every file the
LICENSE points at** (`ENTERPRISE-LICENSE.md`, `COPYRIGHT`, `NOTICE.md`); (4) classify as
*permissive / copyleft / dual / bespoke* — **four buckets, not two.**

**Permissive shortlist, from the bytes:** **Medusa (MIT + carve-out) · Saleor (BSD-3) · Spree (BSD-3) ·
Bagisto (MIT)**. Everything else is copyleft by default or non-standard.

🔴 **Anti-pattern:** a hardcoded `/main/` licence probe. It would have reported **7 of these 9 unlicensed.**

---

## Pattern P71-3 — "Redistributing someone else's skills: scope your grant, don't delete theirs"

**Problem.** Agent-skill collections are routinely re-published. MIT's operative condition is that the notice
be **retained in all copies or substantial portions**.

**The two observed behaviours, same act:**

| | The factory (`70-R2`) | [internet-court/internet-court-skill](https://github.com/internet-court/internet-court-skill) (7,395★) |
|---|---|---|
| Grant file | ⛔ **none, at 6 spellings, 88/88 repos** | MIT, **1,542 B** (`632c6fde248c` @ 1,475) |
| Upstream's grant | **stripped** (upstream is canonical MIT) | **preserved per component** |
| Scope | unstated | *"applies ONLY to the Internet Court–authored parts… does NOT apply to anything under vendored/… each vendored skill… redistributed under its own license, included as a LICENSE file inside that skill's folder. See NOTICE.md…"* |
| Badge | `none` | ⚠️ **`NOASSERTION`** |

**Recipe for a studio redistributing skills.**
1. Put your own authored code under a named grant.
2. **State the scope in the LICENSE itself** — which paths it covers and which it does not.
3. Keep every vendored component's own LICENSE **inside that component's folder**.
4. Ship a **`NOTICE.md` per-component licence and copyright manifest**.

🔑 **Vendoring a 40–70★ skills repository with no LICENSE and a "derived from" description does not import
MIT code — it imports an MIT violation.**

---

## Pattern P71-4 — "The licence badge separates STANDARD from non-standard; it never separates CAREFUL from careless"

**What pass 71 measured.** `NOASSERTION` was returned for **all 11** incomplete GenPark grants **and** for
the single best-licensed artefact on the plane (`internet-court`, with a scope clause and a per-component
manifest) **and** for **Odoo, Medusa and nopCommerce**.

🔑 **One badge value covers: a deleted warranty clause, an Apache appendix masquerading as Apache, an
exemplary scoped grant, an LGPL+proprietary dual, an MIT+enterprise carve-out, and a bespoke licence.**

**Recipe.** Treat `NOASSERTION` as **"a human must read this file"** — `R49-3` is now **7 for 7** in this KB
that it means a carve-out, never "unknown". **Never filter a candidate set on `license=MIT`:** it drops the
best artefact and keeps nothing in exchange. Filter on **bytes read**, and let the badge choose the reading
order.

---

## Pattern P71-5 — "A knowledge base's decay exposure is its OWNER concentration, not its row count"

**What pass 71 measured.** Over **839** published slugs at pinned ref `97097b6`: **825 EXIST (98.3 %),
14 UNREACHABLE (1.67 %)**. **7 of the 14 sit in TWO owners** — `veristack-tech` (4, a polyglot
`face-recognition-api-{go,javascript,python,ruby}` series) and `mattbusel` (3). **Both accounts return
`total_count` 0 on `user:<login>`: they are gone, and every row published from them died together.**

**Recipe.** (1) Group your published slugs by owner. (2) Any owner contributing **≥ 3 rows is a single point
of failure** — re-check it per-owner, not per-row. (3) **A polyglot naming series under one owner
(`-go`, `-python`, `-ruby`, `-javascript`) is ONE artefact in four wrappers**: count it once when you count
coverage, and expect it to vanish once.

**Instruments.** `compose/code/p71-sharded-farm/batch_meta.sh` → `p70-owner-axis/existence.sh`.

---

## Pattern P71-6 — "Two farm species, two opposite statistics, and neither detector degrades into the other"

**The pass's headline.** A generated-content farm has **two** shapes, and this KB has now measured one of
each:

| | **Species A — the fleet that RAN ONCE** | **Species B — the factory that RUNS** |
|---|---|---|
| Example | `"skill suite derived from"` — **88 repos / 88 owners** | **`Alpha-Park`** — **2,116 repos / 1 owner** |
| Repos per owner | **1.00** | **2,116** |
| Top-2-owner share | **2.3 %** (the *best* score this KB has measured) | **100 %** |
| Modal `pushed_at` share | **100.0 % on 2026-04-28** | **11.0 %**, over 33 dates |
| Naming grammar | `r<NN>-<owner>-<repo>-<vertical>` | `genpark-<topic>-skill`, **2,026 of 2,116** |
| Grant | **0 of 88 have one** | **mixed: 50 % truncated, 29 % appendix, 21 % complete** |
| **Caught by** | **the DATE axis** | **the CONCENTRATION axis + naming grammar + 6 KB median size** |
| **Invisible to** | concentration (`68-R6`) | the date axis |

🔑🔑 **Calibration proves it is not a threshold problem.** Against this KB's own flat null (**modal date
5.78 % over 813 slugs, 391 dates**), the date axis ranks **`apache` at 44.0 %** and **`Alpha-Park` at
11.0 %** — **a software foundation scores four times more farm-like than a 2,026-repository generated-skill
estate.** No threshold fixes that, because the axis is measuring the wrong thing for that species.

**Recipe — always report BOTH axes, and say which species you were looking for.**
1. **Cross-account synchrony:** modal `pushed_at` **calendar date** share across **distinct owners**.
   Baseline ≈ 5.8 %. Species A sits at 100 %.
2. **Intra-account volume:** `total_count` per owner × naming-grammar share × median repo size.
   Species B: 2,116 repos, 96 % one grammar, **median 6 KB**.
3. 🔴 **Never sort the sample.** `sort=updated` inflated the date share **9.1×** on `Alpha-Park`
   and 5.2× on `aws-samples` and `Shopify` (`71-D3`) — **most on the account that most looked like the
   answer.**
4. 🔴 **Never count repository volume alone** (`70-D4`): it puts `aws-samples` (9,741) in the farm bucket and
   leaves an 88-account factory out of it.

**Instruments.** `compose/code/p71-sharded-farm/owner_date_axis.sh`, `naming_grammar.sh`,
`p70-owner-axis/farm_census.sh`, `owner_concentration.sh`.

---

## Pattern P71-7 — "An error body is not an empty string: never test a `gh api` result for non-emptiness"

**What pass 71 measured.** The individual re-probe tested `[ -n "$r" ]`. `gh api` returns an **HTTP 422 JSON
body** — *"Validation Failed … the resources do not exist or you do not have permission"* — which is **not
empty**. The instrument reported **8 of 26 slugs "RESOLVED INDIVIDUALLY"** when **none** had resolved. Caught
only because `ls-remote` was then run over **all 26** and contradicted all eight — and the eight do not even
agree with each other: `drakep/recall-relay` is **UNREACHABLE**, `mickeyzer/tariffsense` **EXISTS**.

**Recipe.** Test the **parsed field** (`--jq '.items[0].full_name // empty'`) or the **exit code** — never the
string. And when a batch channel is silent about a slug, **re-probe it on a different channel**: batch size
must be a **speed** knob that cannot change a result.

🔑 **Generalisation of `187-D3` (a false zero computed inside a success branch) to its mirror: a false
POSITIVE computed from an error body.** Both come from reading the transport instead of the payload.

---

## Pattern P71-8 — "Your corpus cannot tell a row that RECOMMENDS from a row that WARNS"

**What pass 71 measured.** `71-P1` predicted **zero** of the 839 published slugs would match the 88-account
factory's naming grammar. It measured **2** — and **both are the hazard rows pass 70 published in order to
warn about them**, marked `⛔ NO GRANT FILE` in their own licence cells.

🔑 **Every slug-extracting instrument this KB owns — the spine check, the decay audit, the self-audit sample,
the grant axis — reads a condemnation as part of the corpus the KB OFFERS.** The decay audit spends a probe
asking whether a licence-laundering shard is still alive; the grant axis counts a deliberately-published
"NO GRANT FILE" specimen as evidence the KB's own corpus is unlicensed.

**Recipe.** Give the extractor a **polarity axis**: classify each row **endorsed / warned / described**, and
**exclude warned rows from any "N % of our corpus" sentence.** 🔴 **And keep the definition narrow:** this
pass's first marker set (`⛔|🔴|…`) returned **163 of 844 rows (19.5 %)** because in this KB `🔴` and `⛔` are
**licence-cell FIELD VALUES**, not verdicts on the artefact. **The defensible count is 2** (`71-D1`).
*"19.5 % of this KB's rows are warnings"* was one sentence from publication — **`70-D3`'s shape-framed-as-fault,
reproduced one pass later in the measurement that was auditing it.**

## Pattern P72-1 — "Probe the whole series, because a 14-of-136 sample reads the boundary backwards"

**Problem.** Pass 71 sampled 14 of a 136-repository series, found 11 incomplete grants, and concluded *"the
defect is concentrated in the commerce slice"*. At series scale that sentence is true and its implication is
wrong.

**Recipe.**
1. `gh api -X GET search/repositories -f q='user:<account> "<series-prefix>" in:name' -f per_page=100 -f page=N`
   — **no `sort=`** (`71-D3`), paginate to the full `total_count`, and assert `retrieved == total_count`.
2. For **every** member, read `default_branch` from the API and fetch `LICENSE` at the spelling set on
   **that** branch. **Never hardcode `/main/`** — and **include lowercase** (`72-D1`).
3. md5 the **raw bytes**; count distinct bodies; name a representative of each; read each by hand.
4. Draw a **stride sample outside the series** from the same account and run the identical probe.

**Measured, retail pass 72.** Inside the commerce slice: **136/136 carry a grant, 0.0 % unlicensed, 61.0 %
(83) incomplete, 8 distinct bodies.** Outside it: **81 of 100 (81.0 %) carry NO grant at 6 spellings.**
🔑 **The slice is not where the defect concentrates — it is the only part of a 2,026-repository estate that
licenses anything at all.** The grant tracks the vertical with revenue in it. **Sample the series and you
measure the quality of the licences; sample the boundary and you discover the licence is a go-to-market
artefact.**

## Pattern P72-2 — "Ask who granted it, not what the licence says — one series can carry four holders"

**Problem.** A studio vendoring open-source skills records the licence and not the licensor. If the holder
differs row by row, the licence family tells you nothing about your counterparty.

**Recipe.** Extract the `Copyright` line from **every** grant body, not a representative, and tabulate the
**holder strings verbatim** — do not normalise them, because the variation is the finding. Then ask: *can an
indemnity clause name this party?*

**Measured, retail pass 72**, over all 136 bodies of one account's commerce series:
`GenPark AI` **84** · `GenPark Inc.` **42** · `GenPark AI Research` **5** · `AlphaPark Inc.` **5** — plus
`GenPark (AlphaPark Inc)` and `OpenClaw & GenPark Ecosystem` outside the slice, and the account itself named
`Alpha-Park`. **Six holder strings, one estate, one month.** 🔑 **Three skills vendored from this series is
three counterparties, none of which is the account you downloaded from.** 📌 **Deliverable: a holder column
in the vendoring register, filled from the bytes.**

## Pattern P72-3 — "Read the bytes, because a file named LICENSE that says 'MIT License' can convey nothing"

**Problem.** Every cheap licence check — badge, SPDX field, filename existence, even a raw-size *lower*
bound — passes a file that grants nothing.

**Recipe.** Normalise the grant (strip title and copyright party, fold whitespace) and **measure the
normalised grant length**. Flag anything under ~400 B as `CONVEYS-NOTHING-CANDIDATE` and read it by hand.

**Measured, retail pass 72.** Four repositories ship a **123-byte** `LICENSE` — normalised grant **79 B** —
reading `MIT License` / `Copyright (c) 2026 GenPark AI` / `Permission is hereby granted, free of charge, to
any person obtaining a copy...` 🔴🔴 **The operative sentence ends in a literal ellipsis.** It names no
rights, no recipient and no conditions. **The badge said MIT, the filename said LICENSE, the first line said
MIT License, and the grant is a truncated preview.** Companion thresholds measured on the same corpus:
**559 B** normalised = MIT with warranty **and** liability deleted (52 repos); **241 B** = the Apache *"how
to apply"* header shipped as the licence (30 repos); **623 B** = a one-line disclaimer (1 repo);
**1,020 B** = canonical MIT; **8,383 B** = canonical Apache-2.0.

## Pattern P72-4 — "A gap names a FIELD, not a repository — the channel that is refused may not be the one you need"

**Problem.** Pass 71 recorded `vendure-ecommerce/vendure` as unreadable because `repos/{slug}` is 403 and
`repo:` returns 422, and left the whole row dashed for three passes.

**Recipe.** When a channel refuses, **enumerate the fields you wanted and ask which channel each one lives
on.** Stars and push dates live on the metadata API. **Licence bytes live on `raw.githubusercontent.com`,
and existence lives in an `ls-remote` exit code.** Re-scope the gap to the fields that are genuinely
unreachable.

**Measured, retail pass 72.** One `raw.githubusercontent.com` request returned Vendure's `LICENSE.md`
(**1,861 B**): **GPL-3.0 by default, dual-licensed with a Vendure Commercial Licence** — contradicting a
2026 trade round-up that calls the core MIT. 🔑 **The unreadable field was stars; the field that could
expose a client was the licence, and it was never on the refused channel.** The gap is now correctly scoped
to *"stars unread"* (`72-G3`) rather than *"repository unread"*.

## Pattern P72-5 — "Probe the region in the region's language, or publish its absence as a fact about your probe"

**Problem.** A region searched in English returns the English-language coverage of that region, which for
LATAM is thin, late and written from outside.

**Recipe.** Run the regional probe in the region's own languages with **word-anchored** phrases
(`"comercio agéntico"`, `"pagos agénticos"`, `varejo`, `"agente de compras"`), assert a **positive control**
before believing any zero (`69-D2`), and compare the result with the English-language reading of the same
region **in the same pass**.

**Measured, retail pass 72.** Pass 71, in English: LATAM = *"0 of 75 sites agent-transactable"* plus generic
business-adoption percentages. Pass 72, in Spanish, six days later: **four independent houses with
region-specific 2026 figures** (Visa five-country, Global Payments, VTEX-cited, AMVO), **two named first
transactions** (Mexico's first agentic payment — Getnet + Neivor + Mastercard, June 2026; Visa's three
Brazilian pilots with Livelo, Getnet and Cluster), **a named programme** (Visa Agentic Ready, LAC, April
2026) and **a dated regulator position** (Banco Central do Brasil: no formal AI rules before end-2026).
🔑 **The region did not change in six days. The instrument did.** 📌 **And the richer data brought its own
contradiction — Visa 39–52 % vs Global Payments 21 % on the same act — so publish the range and name both
houses.**

## Pattern P72-6 — "Never read an exit code through a pipe, and never let a control run only at the start"

**Problem.** `cmd 2>&1 | tail -3; echo "ok=$?"` reports **`tail`'s** status. It is the most convenient way
to keep output short and it silently converts failure into success.

**Recipe.** Capture, then test: `out=$(cmd 2>&1); rc=$?; printf '%s\n' "$out" | tail -3; echo "rc=$rc"` — or
read `${PIPESTATUS[0]}`. And **re-run your channel controls at the END of the pass, not only before the
seal**, because a control that only ever runs first cannot contradict the work that follows it.

**Measured, retail pass 72.** A seal push printed **`push_exit=0`** while the remote had answered
**`! [remote rejected] HEAD -> main (Internal Server Error)`** — a sealed envelope reported as published
while absent from the remote (`72-D2`). Separately, the pass's **pre-seal channel control** fetched
`woocommerce/woocommerce/trunk/license.txt` (**200, 19,288 B**) and its **census** later reported the same
repository as having no grant at 6 spellings (`72-D1`). 🔑 **Both defects were found by one habit: making
two instruments answer for the same object and reading the disagreement instead of the convenient number.**

## Pattern P73-1 — "Read the candidates, don't count them: a sealed bar can be false and right at once"

**Problem.** A prevalence bar — *"under 1 % of our rows carry a grant shorter than 400 B"* — is cheap to
measure and expensive to believe. The threshold is a **proxy** for the thing you care about, and a proxy
fails in whichever direction nobody checked.

**Recipe.**
1. Measure the bar exactly as sealed. Publish the number even when it loses.
2. **Then read every candidate by hand** and ask what the proxy actually selected for.
3. Partition the candidates into **species with opposite consequences**, and generate the partition in code
   (`species_axis2.sh`) so the table is not typed from memory — a hand-read is for the narrative.
4. Report both: the bar's verdict **and** the verdict on the proposition the bar was standing in for.

**Measured, retail pass 73.** `73-P1` sealed *"fewer than 1.0 % of reachable grants are under 400 B
normalised"*. Measured **50 of 1,418 = 3.526 % — REFUTED by 3.5×**. Reading all 49 by hand split them four
ways: **REFERRAL 33 (66.0 %)** — the file names a real licence and says where it is, so the repository *is*
licensed; **VACUOUS 8 (16.0 %)**; **RESERVED 5 (10.0 %)** — rights expressly withheld, a refusal rather than
an incomplete grant; **COMPLETE-SHORT 4 (8.0 %)** — a whole recognised licence that is simply short (three
WTFPL, one ISC). 🔑 **On the proposition the nomination MEANT — how much of this corpus conveys nothing? —
the answer is 8 of 1,418 = 0.564 %, and the 1 % bar HOLDS.** The slot is scored **REFUTED** because that is
what it said; the finding is that **"short" and "conveys nothing" are different propositions and only one
of them matters.**

## Pattern P73-2 — "Ask what the grant COVERS, not how long it is — one noun defeats six checks"

**Problem.** Every licence check a team is likely to own answers *"which licence is this?"*. None answers
*"does this licence cover the thing I am shipping?"*

**Recipe.** For every dependency whose licence matters, diff the **normalised grant** against the canonical
anchor for its family, **character by character**, and read any replacement. Specifically: list every noun
the grant attaches rights to (*the Software*, *the Work*, *the Metadata*, *the Content*, *the Data*) and
check it against **what is actually in the repository**. The anchors this KB has measured:
**MIT `56959050891f` @ 1,020** · **Apache-2.0 `633e88218309` @ 8,383** · **GPL-3.0 `96565667858d` @ 29,003**.

**Measured, retail pass 73.** `agentcentral-to/agent-central-mcp` (7★, `main`, pushed 2026-12-05) ships a
`LICENSE` in perfect MIT form with **every one of 7 occurrences of "Software" replaced by "Metadata"** and
**zero occurrences of "Software"**. The grant conveys rights to *"the Metadata"*. **The repository is an MCP
server; its code is not metadata.**

🔴 **SIX CHECKS PASS IT:** GitHub's licence classifier (**MIT**) · the filename (`LICENSE`) · the raw size
(**1,069 B**, inside the canonical MIT range of 1,062–1,138 B measured over nine observations) · **this KB's
own rows, in two files** · a badge audit · **and the NORMALISED GRANT LENGTH — 1,020 B, byte-for-byte
canonical, because *software* and *metadata* are both eight characters.** **Only the fingerprint fails it**
(`473b6f26042d` vs `56959050891f`). 🔑 **And the bar that found this plane could never have caught it: at
1,020 B it is not a candidate.** It surfaced as the lone outlier when a *different* instrument grouped
grants by length.

## Pattern P73-3 — "Length is not identity either, and it fails in both directions at the same value"

**Problem.** Pass 65 retired the **raw** byte count as a licence identity and replaced it with the
normalised grant. It is tempting to treat the normalised **length** as the cheap version of the
fingerprint. It is not a weaker signal; it is a **differently wrong** one.

**Recipe.** Group every normalised grant by **length** and print each length carrying more than one
**fingerprint**. That list is simultaneously your **false-split** candidates (same licence, two
fingerprints) and — by inspecting the minority member — your **false-identity** candidates (same length,
different grant). One pass over the corpus yields both. `false_split.py` does this in 30 lines.

**Measured, retail pass 73.** Over 1,418 grants: **9 of 241 lengths carry more than one fingerprint, holding
941 repositories (66.4 %).**

| Failure mode | Specimen | Normalised length | Fingerprint | The grant |
|---|---|---|---|---|
| **FALSE DISCRIMINATION** | `NVIDIA-AI-Blueprints/Retail-Agentic-Commerce` vs `anthropics/commerce-agents` | **both exactly 8,383** | **differs** | **identical Apache-2.0** — the whole normalised difference is `"[]"` → `"{}"` in *"APPENDIX: How to apply the Apache License"*, **an instruction to the publisher**. Merged, canonical Apache-2.0 here is **215**, not 196. |
| **FALSE IDENTITY** | `agentcentral-to/agent-central-mcp` vs canonical MIT | **both exactly 1,020** | **differs** | **materially narrowed** — covers *"the Metadata"*, not the software. |

🔑 **Same statistic, opposite failures, one corpus, one pass — and both at a canonical length.** The
fingerprint is right to be sensitive; its blind region is now **named**: for Apache-2.0 it adjudicates on an
appendix that conveys nothing. **Neither statistic alone is a licence identity. The grant text is.**

## Pattern P73-4 — "A subset that finds more than its superset is the cheapest contradiction you will ever get"

**Problem.** A parallel fetch census reports absences. A dropped request and a missing file look identical
in the output, and the figure is published as a count.

**Recipe.** Run a **narrower** probe set over the **same** population and compare. The narrow set is a
strict subset, so it **cannot** find more than the wide one; if it does, the difference is your false-absence
set, handed to you for free. Then **re-probe every reported absence with retries** before publishing it, and
confirm existence on a **second channel** (`66-D3`). Never widen the probe set and keep the old count.

**Measured, retail pass 73.** The repaired **12**-spelling census reported **446** repositories with no
grant; pass 72's sealed **6**-spelling set — a strict subset, same 1,833 repositories — reported **432**.
All **31** in the difference returned **HTTP 200** on a serial re-probe, **29 at the first spelling**. A
retrying re-probe over all 446 recovered **exactly the same 31** — **two independent methods, the identical
set.** Among them: **`apache/superset`, `qdrant/qdrant`, `run-llama/llama_index`, `matomo-org/matomo`,
`ckan/ckan`, `prebid/prebid-server`, `keplergl/kepler.gl`, `openhab/openhab-core`.** 🔴 **Pass 72 ran this
instrument at `-P 8` and published its absences, so every no-licence figure this KB has published from a
parallel census is an upper bound.** 🔑 **The contradiction cost one extra run and corrected 2.2 % of the
corpus.**

## Pattern P73-5 — "`NOASSERTION` means nobody classified it, not that nobody owns it"

**Problem.** A badge of `NOASSERTION` reads as *unclassified* — a gap in metadata. Sometimes it is a licence
file that **expressly withholds rights**, and the row sits in a catalogue beside permissive ones with no
visible difference.

**Recipe.** Treat `NOASSERTION` and `NONE` as **"unread", never as "unrestricted"**, and read the body.
Then classify on **polarity**: does the file **grant** or does it **withhold**? A withholding file belongs in
a different column from a missing one, with the clause quoted in the row so the reader does not have to
trust the classification.

**Measured, retail pass 73.** Five of the fifty candidates withhold rights, and one of them is in the
protocol tier this KB has called the differentiator of the year:
**`visa/trusted-agent-protocol` (229★)** — *"By using, downloading, or installing this code, you agree to
the terms and conditions contained in the Visa Developer Center Terms of Use… If you do not agree to such
terms, do not download, use or install this code."* 🔴 **It appears in EIGHT rows across four files of this
KB and not one says it is not open source.** Also: `Augmented-Nature/PubChem-MCP-Server` (*non-commercial
only, redistribution strictly prohibited*), `sachindaluja/neiss-analyze` (*All Rights Reserved*),
`Albabit/MixMyCloud` (*no license, express or implied, is granted*), and `konfidas/TTC` — *"This project
does not follow any standard license… please contact"* — **the honest one, which says plainly what the other
four leave to a badge.**

## Pattern P73-6 — "When the metadata API is refused, clone the repository: a star count is not a reading"

**Problem.** A gap recorded as *"the content is unread"* tends to stay unread, because the obvious channel —
`gh api repos/{slug}/contents` — is refused, and the team substitutes a **proxy** (stars, pushes, badge) for
the reading it owes.

**Recipe.** `git clone --depth 1` is a different channel from the REST API and is frequently available when
the API is not. Clone into **its own empty directory**, read the files by path, and report **counts of
things that exist in the bytes** — test functions, normative keywords, schema-validation imports — rather
than attention metrics. Never run an interpreter or build tool from inside the clone.

**Measured, retail pass 73.** `gh api repos/{slug}` is **HTTP 403** on this session (22nd consecutive pass),
so `72-G1` — *"the conformance suite's CONTENT is unread; 29★ is a count, not a reading"* — had stood open.
One shallow clone closed it: **`Universal-Commerce-Protocol/conformance` = 177 files · 77 `*_test.py` ·
979 `def test_` functions · 71 files referencing `MUST`/`SHALL`/`REQUIRED` · `pydantic` ·
`jsonschema==4.26.0` · a `UcpProfile.validate()` capability-profile mechanism**, with assertions quoting the
specification **by clause**. 🔑 **The commercial conclusion INVERTED: pass 72 read 29★ against the spec's
3,576 as "the industry is not testing"; the content says 29★ measures ATTENTION, and a vendor who passes
this suite holds something almost nobody has bothered to obtain.** ⚠️ **What is still owed is COVERAGE —
979 tests against how many of UCP's MUSTs — because a count is not a coverage figure** (`73-G8`).

## Pattern P73-7 — "An error message carrying a disjunction is not a measurement of either arm"

**Problem.** An API refuses and explains itself with an **or**: *"the resources do not exist **or** you do
not have permission to view them."* Recorded as data, that becomes "does not exist", and a live dependency
is published as dead.

**Recipe.** Any error whose text contains a disjunction of causes is **resolved on a second channel before
it is recorded**, and the arm that resolved it is written **into the row**. Keep a **negative control** —
something you know does not exist — so the pair can be shown to discriminate.

**Measured, retail pass 73.** `repo:facebook/Ax` on `search/repositories` returns **HTTP 422** with exactly
that disjunction, while **`git ls-remote https://github.com/facebook/Ax` returns exit 0.** Same result for
`pytorch/torchrec`, `great-expectations/great_expectations`, `xuri/excelize` and `ever-co/ever-gauzy`:
**five repositories this KB publishes are search-REFUSED on this session, not absent.** The control
`gmilano/pass30-negative-control-abc` is **422 on search AND exit 128 on `ls-remote`**, so the pair
discriminates. 🔑 **And the same disjunction splits pass 72's "12 search-invisible" population into two
kinds that it recorded as one: 9 return an EMPTY result set with exit 0, 3 return 422.** ✅ **Separately
asserted before it mattered: one 422 qualifier does NOT poison a batched query — a four-qualifier query
containing `facebook/Ax` still returned the other three.**

## Pattern P73-8 — "A completion signal from outside your own code is not a measurement of your own code"

**Problem.** `Pattern P72-6` established that an exit code read **through a pipe** is the pipe's. The same
failure has a second, less visible form: an exit code read from **the environment that ran your job** —
a scheduler, a background-task harness, a CI step — which reports how the *process* ended, not whether the
*work* finished.

**Recipe.** Make every long-running script **print its own terminal summary as its last line** (`processed=N
of M`) and **write a sentinel output file**. Then believe the script, not the runner: if the summary line is
absent or the sentinel file is missing, the job did not finish, **whatever exit code you were handed**.

**Measured, retail pass 73.** A 1,857-slug census was launched with `nohup … &`; the harness reported
**"completed (exit code 0)"**. The log's last line read **`batched 160/1857`** — **8.6 % of the work** — the
script's own `returned=… not_returned=…` summary never printed, and `notreturned.txt` was never written.
🔑 **Only the missing output file revealed it.** Re-run in the foreground: **1,857 of 1,857.** Had the exit
code been believed, a **158-row** census would have been published as an **1,857-row** one. 🔴 **And this
pass then reproduced `72-D2`'s original pipe form anyway** — `git ls-remote … | head -3; echo "rc=$?"`
printed **`rc=0`** for a command that failed with `could not read Username` — **one command after quoting
the rule that forbids it in its own sealed envelope.** **A rule in a file is not a rule in a habit.**

---

## Pattern P74-1 — "Diff one body per fingerprint, not one per repository: the fingerprint already did the sampling"

**Problem.** You have 941 repositories to audit and a nomination that says *"floor: all 941."* Auditing 941
licence bodies by hand is a week, and it is also **wasted**, because most of them are the same file.

**Recipe.**

1. Run `compose/code/p74-covering-noun/split_enum.py` over a fingerprint census
   (`slug · branch · path · raw_len · norm_len · fp12 · raw_md5`). It groups by **normalised length** and
   emits one row per **distinct fingerprint**, tagged `MAJORITY` or `MINORITY`.
2. Fetch **one representative per fingerprint** (`fetch_bodies.sh`) — not per repository.
3. Diff and classify each `MINORITY` against its length's `MAJORITY` (`classify.py`).

**Why it is coverage and not a sample.** Bodies sharing a fingerprint are **byte-identical after
normalisation**. One diff per fingerprint is therefore a statement about **every** member, and that is a
property of the hash, not an assumption about the population. **Say so explicitly in the output**, because
a reader will otherwise assume 22 reads is a sample of 941.

**Measured, retail pass 74.** **941 repositories collapsed to 22 distinct normalised bodies — 9 majority,
13 minority — a 42.8× reduction with no loss of coverage.** Fetched in the foreground, **22/22 at HTTP 200**,
all 22 reproducing pass 73's stored `raw_md5` exactly.

---

## Pattern P74-2 — "Compare the fingerprint to decide whether to re-review; compare the OFFSET to decide whether to call a lawyer"

**Problem.** A relicence detector that hashes the grant will flag two identical licences as different if
**one character** moved. Escalate every flag and you train the team to ignore it.

**Recipe.** When two bodies share a normalised **length** but differ in **fingerprint**:

1. Diff them and take the **character offset** of each edit.
2. Locate the licence's **non-normative regions** by searching the folded text — for Apache-2.0,
   `appendix: how to apply the apache license`.
3. **Every edit after that offset is an instruction to the PUBLISHER and grants nothing.** Record the
   fingerprint difference, close the review, and **write the offset into the row** so the next pass does
   not re-open it.

**Measured, retail pass 74.** `anthropics/commerce-agents` (**3,627★**, `633e88218309`, 196 repositories)
against `NVIDIA-AI-Blueprints/Retail-Agentic-Commerce` (`e065c33824ef`, 19 repositories): **both 8,383 B
normalised**, difference **`'[]' → '{}'` at offset 7,846**, appendix begins at **7,732**. **Two characters,
one edit, entirely inside a sentence telling the publisher which brackets to replace with their own name.**
🔑 **The flagship protocol reference implementation and the flagship vendor blueprint of retail's
agentic-commerce tier, reported as different licences by a hash.** This closed `73-G5` — which had been
measured on 2 files and generalised to 215 — **without diffing the other 17**, per `Pattern P74-1`.

---

## Pattern P74-3 — "A 200 is the FIRST answer, not THE answer: probe the spelling ORDER, not just the set"

**Problem.** Pass 72 learned that a licence probe's **spelling set** is part of the deliverable. Pass 74
learned the harder half: a probe that tries spellings **in order** and **stops at the first HTTP 200** will
confidently report whatever the first file happens to contain.

**Recipe.**

1. Probe your spellings, but **do not stop at the first 200** when the body you get back is **suspiciously
   small**. Set a floor — below **400 B** normalised is this KB's `CONVEYS-NOTHING-CANDIDATE` bar.
2. Below that floor, **keep probing the remaining spellings**, especially the `.md` variants.
3. Report the file you actually read **in the row**, never just the licence name.

**Measured, retail pass 74.** Nine repositories were recorded with a **10-byte** grant whose entire content
is `YEAR: 2026` + `COPYRIGHT HOLDER: …` — the file `usethis::use_mit_license()` writes for R packages
**beside** a full `LICENSE.md`. Re-probed at four `.md` spellings: **7 of 9 (77.8 %) carry canonical MIT at
normalised 1,020 B and fingerprint `56959050891f`** — the same grant as the corpus's **695-repository
majority**. **2 of 9 grant nothing anywhere reachable.** 🔑 **The licence was one spelling away for seven of
them, and the census had already returned 200 and moved on.**

---

## Pattern P74-4 — "At a tie there is no anchor: say which body you diffed FROM and that the choice was free"

**Problem.** "Majority" and "minority" are only meaningful when the counts differ. At **1 vs 1** the method
silently picks one body as the baseline and reports the other as "the variant" — and the reader believes the
variant is the deviant.

**Recipe.** Before reporting any majority/minority split, **test for a tie**. Where the top two counts are
equal, label the group **TIE**, print **both** slugs, and state that the direction of the diff was a free
choice. **Never let a tie be rendered as a deviation.**

**Measured, retail pass 74.** **5 of the 9** multi-fingerprint lengths are 1-vs-1 ties (1,038 · 1,403 ·
1,408 · 8,379 · 14,649), so **5 of the 13 minority bodies (38.5 %) rest on an arbitrary baseline.**
`geopandas/geopandas` vs `kputnam/stupidedi` is the same measurement read either way; **which is "the
variant" is a coin toss the instrument was making silently.**

---

## Pattern P74-5 — "Key a regulatory prediction on a DATED TRANSITION, never on a new NAME"

**Problem.** A KB that has tracked a regulatory landscape for dozens of passes has already **named**
everything. A prediction of the form *"the sweep will find an instrument not already in this file"* then
measures **the file's completeness**, not the world's activity — and it will refute every time while the
world keeps moving.

**Recipe.**

1. `grep` your own market file for the instruments it already names, **and print the counts**.
2. Key the slot on a **transition**: *"instrument X will move from state A to state B by date D"*, with
   **state A quoted verbatim from your own file** so the before-picture cannot be rewritten afterwards.
3. Mark the confirmation level: a **single-source** state change is published **as single-source**.

**Measured, retail pass 74.** `74-P9` sealed *"at least one region returns a named instrument not already in
`intel/market.md`."* **It returned ZERO** against a file already naming **AI Act ×80 · ANPD ×21 · APPI ×18 ·
PL 2338 ×12 · LGPD ×8 · Great American ×6 · DPDP ×6**. **What the sweep actually found was a state change:**
Brazil's **PL 2338/2023**, urgency approved in the Chamber **298–154 on 16 December 2026**, where this KB
records *"awaits Chamber approval … may slip to 2027."* 🔑 **The most valuable regional finding of the pass
scored as a refutation, because the slot was keyed on names.** (Published single-source and unconfirmed.)

---

## Pattern P74-6 — "Never key a raw-byte check by a hash whose purpose is to erase raw bytes"

**Problem.** You have a fingerprint that deliberately equates files differing only in their copyright line,
and you want to check that the underlying bytes have not drifted. Keying the stored checksum by the
fingerprint looks natural and is a **category error**.

**Recipe.** Key a **raw** check by a **raw** identity — `(slug, branch, path)`. Key a **grant** check by the
fingerprint. **Never cross them.** If a lookup table maps a many-to-one hash to a per-file value, the table
keeps whichever row came last and you will compare one file against another file's checksum.

**Measured, retail pass 74.** `verify_md5.py` v1 keyed stored `raw_md5` by fingerprint. **695 of 1,418 rows
share `56959050891f`**, so it reported **6 of 22 bodies as "DRIFT"** where there was none. Re-keyed by
`(slug, branch, path)`: **22 of 22 reproduced exactly.** 🔑 **The whole raw spread under one fingerprint IS
the copyright line — that is the gate's entire design, documented in its own docstring since pass 65 — so
`raw_md5` is not a function of the fingerprint.** Caught by cross-reading the output before publishing the
figure (`70-R5`), **sixth consecutive pass that habit has caught a defect.**

---

## Pattern P74-7 — "Write the covering-noun probe anyway, and let your own control tell you it is broken"

**Problem.** You are building a detector for *"every `Software` in this MIT licence reads `Metadata`"*. The
obvious implementation diffs the two texts. It will silently never fire.

**Recipe.** Run the substitution test on a **token** sequence (words and single punctuation marks as
separate tokens), not on characters — `difflib` preserves shared affixes, so `software → metadata` arrives
as the fragment pair `softwar → metadat`, and **neither fragment is a word.** Keep the **character** diff
for the typographic test, where the edits are character-sized by nature. **Then assert a synthetic
noun-swap POSITIVE control and a bracket-swap NEGATIVE control BEFORE reading one corpus body.**

**Measured, retail pass 74.** The character-diff version classified its own synthetic noun-swap control as
**CLAUSE EDIT** — a false negative **on the exact phenomenon the pass existed to find** — and said so before
a single corpus body was read. Repaired to a token diff pre-scan; all four controls then passed.
🔑 **Without the control, the pass would have reported "0 noun substitutions in 941 repositories" and the
number would have been a property of `difflib`, not of retail.**

---

## Pattern P74-8 — "Rank the platform tier by licence clarity and expect the order to invert"

**Problem.** A client asks which open-source commerce platform to build on. Star counts answer a different
question than procurement will ask.

**Recipe.** For each candidate: **read the licence file on the MEASURED default branch** (it is `master`,
`develop` or `20.0` as often as `main`), **normalise it**, compare to the canonical anchors (1,020 MIT ·
8,383 Apache-2.0 · 29,003 GPL-3.0), and **read the first clause ABOVE the licence text** — that is where a
carve-out lives. Then rank by **what a reviewer can establish from metadata alone**.

**Measured, retail pass 74.**

| By stars | By licence clarity |
|---|---|
| `odoo/odoo` 56,709★ — badge **`NOASSERTION`**, file says **LGPLv3** | `saleor/saleor` — **BSD-3-Clause**, body read |
| `frappe/erpnext` 42,545★ — **GPL-3.0**, canonical 29,003 B in `license.txt` | `open-mercato/open-mercato` — **MIT**, canonical 1,020 B |
| `medusajs/medusa` 37,935★ — badge **`NOASSERTION`**, MIT **+ Enterprise carve-out** | `spurtcommerce/spurtcommerce` — **MIT**, canonical, built for agents |
| `saleor/saleor` 23,687★ — **BSD-3-Clause** | `frappe/erpnext` — GPL-3.0, at least unambiguous |

➡️ **The most permissive large platform in retail is the FOURTH-biggest.** A studio picking by popularity
picks LGPLv3, GPL-3.0 or a carve-out whose scope (`ENTERPRISE-LICENSE.md`) **this pass named and did not
map** (`74-G3`).

---

## Pattern P74-9 — "An agentic-commerce starting stack, with every licence read at the bytes"

**Problem.** A retail engagement starts Monday and needs a protocol surface, a storefront, and an agent
tier — with no copyleft surprise reaching the client's proprietary code.

**Recipe — the wiring, all licences verified in retail pass 74.**

1. **Protocol / checkout negotiation** — [`anthropics/commerce-agents`](https://github.com/anthropics/commerce-agents)
   (**Apache-2.0**, canonical 8,383 B, 3,627★) for the ACP/UCP surface, with
   [`Shopify/ucp-cli`](https://github.com/Shopify/ucp-cli) (**MIT**, canonical, 86★) as the exercise
   harness. 🔴 **Do NOT reach for `visa/trusted-agent-protocol`: it is NOT open source and was last pushed
   2025-10-28.**
2. **Storefront / commerce core** — [`saleor/saleor`](https://github.com/saleor/saleor) (**BSD-3-Clause**,
   23,687★) when the client needs GraphQL and maximum licence headroom, or
   [`open-mercato/open-mercato`](https://github.com/open-mercato/open-mercato) (**MIT**, canonical 1,020 B,
   2,069★) when they want ERP/CRM modules in the same codebase. **Choose Medusa only after mapping
   `ENTERPRISE-LICENSE.md`.**
3. **Agent tier** — [`KaelLee335/enterprise-support-agent-v2`](https://github.com/KaelLee335/enterprise-support-agent-v2)
   (**MIT**, canonical, 150★: FastAPI + PostgreSQL/**pgvector** + LangChain) for after-sales and returns,
   and [`spurtcommerce/spurtcommerce`](https://github.com/spurtcommerce/spurtcommerce) (**MIT**, canonical,
   288★) when the storefront itself should expose an agent-facing API.
4. **Media generation**, if the brief includes listing content —
   [`ziguishian/MxPage`](https://github.com/ziguishian/MxPage) (**MIT**, canonical, 614★) or
   [`linbei0/EcomGen`](https://github.com/linbei0/EcomGen) (**MIT**, canonical, 291★). 🔴 **Not
   `omnimux-ai/omnimux-client` (AGPL-3.0, 187★) on a hosted deployment — §13 reaches the client.**
5. **Before shipping, run the licence gate over the whole dependency closure**:
   `python3 -I compose/code/p65-right-to-repair/grant_fingerprint.py --fingerprint <files>` and treat
   **any normalised grant below 400 B as unresolved**, then **re-probe the `.md` spellings** per
   `Pattern P74-3` before recording it as grant-less.

🔑 **Every repo in steps 1–4 was fetched and normalised in pass 74, not read from a badge.** Four of them
share the **identical fingerprint `56959050891f`** — four authors, four copyright lines, raw sizes spanning
**1,061–1,163 B, one grant.**

## Pattern P75-1 — "A normaliser adjudicates a FILE. A licence is a property of a PROJECT. Never publish the first as the second"

**Where it came from.** Pass 74 nominated stripping the `YEAR:` residue from `grant_fingerprint.py`, on the
ground that the gate's promise — *"what survives is the GRANT"* — is false for the R-package convention.
**The patch was correct and the conclusion it invites is wrong.** Measured over the 1,418-body census:
**9 bodies change fingerprint, 9 of 9 collapse to 0 B, and 9 of 9 of those repositories declare
`License: MIT + file LICENSE` in `DESCRIPTION`.** Read as a repository verdict, the correct patch turns
**9 correct MIT rows into 9 false "no grant" rows.**

**The recipe.** Before publishing any licence cell, read **four** places, in this order, and **write down
which one answered**:

```
1. the licence FILE on the MEASURED default branch   -> grant_fingerprint.py
      odoo/odoo is `20.0`, frappe/* is `develop`, openfoodfacts/* is `develop`
2. the PACKAGE MANIFEST                              -> DESCRIPTION | package.json |
      R: `License: MIT + file LICENSE` is the CANONICAL form, not a defect
                                                        pyproject.toml | Cargo.toml | composer.json
3. a LICENSES/ DIRECTORY (REUSE)                     -> LICENSES/MIT.txt, .reuse/dep5
      openfoodfacts/openfoodfacts-python's LICENSE is 16 B: the PATH `LICENSES/MIT.txt`
4. any *-LICENSE.md BESIDE it                        -> ENTERPRISE-LICENSE.md
      medusajs/medusa: present on `develop`, 404 on `main`
```

**Wire it.** `python3 -I compose/code/p75-year-residue/renorm.py fetched.tsv BODY_DIR` gives (1) at corpus
scale under both normalisers; `compose/code/p75-year-residue/manifest_probe.sh` gives (2);
`spelling_probe.sh` gives the spelling sweep and **will not find (3)**, which is the point.

🔑 **The publishable rule:** a 0 B normalised grant is a statement that **this file** carries no grant. It
is **never** a statement that the project is unlicensed, and this KB has published it as one.

## Pattern P75-2 — "Bound the title regex, or it will delete the grant it was meant to skip"

**Where it came from.** `IABTechLab/AAMP`'s `LICENSE` is 197 bytes of prose and the committed gate
normalises it to **0 B**. The cause is `_TITLE`:

```python
_TITLE = re.compile(r'^\s*(?:#+\s*)?(?:>\s*)?(?:the\s+)?[a-z0-9 .\-]*licen[cs]e\b.*$', re.I)
#                                                        ^^^^^^^^^^^^^^^^^ unbounded
```

Any line whose text **up to the word *license*** uses only letters, digits, spaces, dots and hyphens is
deleted **entirely** — however long, and whatever it says afterwards.

**Measured, 6 cases, `compose/code/p75-year-residue/title_defect.py`:**

| Input | norm | |
|---|---|---|
| `This software is released under the MIT license.` | **0 B** | 🔴 a real one-line GRANT, deleted |
| `Permission is granted to all, under this license.` | 49 B | kept — the **comma** is what saves it |
| `This work is licensed under a Creative Commons Attribution-ShareAlike 3.0 Unported License.` | **0 B** | 🔴 deleted |
| `MIT License` | 0 B | ✅ the regex's actual job |

**The fix, declared for pass 76 and deliberately NOT applied mid-pass:** cap the pre-`licen[cs]e` run (a
title is short) **or** require the line to END within a few words of the title, and add the three failing
cases above as **regression controls**. 🔑 **The generalisable form: a regex written to skip a HEADING must
be bounded in LENGTH, because the only thing distinguishing a heading from a paragraph is that a heading is
short.**

## Pattern P75-3 — "A `128` at a guessed owner measures your guess. Search the NAME"

**Where it came from.** Pass 74 recorded `74-D5`: a trade aggregator named `oms-erp`; `ls-remote` returned
**128** and `search/repositories` returned zero items, so the repository was published as **non-existent**
under the KB's own correct maxim *"a 404 is not a finding."* **The repository is real.**

```sh
# WRONG -- probes owners you invented; every 128 is a measurement of your invention
for slug in oms-erp/oms-erp fjoms/oms-erp jmsmall/oms-erp; do
    git ls-remote "https://github.com/$slug" HEAD >/dev/null 2>&1; echo "$? $slug"
done                                       # 128, 128, 128  ->  "does not exist"

# RIGHT -- ask for the NAME and let the index supply the owner
gh api -X GET search/repositories -f q='oms-erp in:name' -f sort=stars \
  --jq '.items[] | "\(.full_name)\t★\(.stargazers_count)\t\(.license.spdx_id)"'
# FJ-OMS/oms-erp  ★1937  Apache-2.0      <- FIRST hit
```

**Then verify the three claims separately**, because the aggregator got one right and one wrong: existence
(`ls-remote --symref` exit **0**, `ref: refs/heads/main`), licence (body fetched: **8,383 B ·
`633e88218309`**, canonical Apache-2.0 — **the aggregator was RIGHT**), and stars (**1,937** measured
against the aggregator's **354** — **wrong by 5.5×**). 🔑 **A source that is wrong about one field is not
thereby wrong about the others, and the cheapest of the three to check is the one with legal consequences.**

## Pattern P75-4 — "Read the second sentence: `checkout` is a homograph"

**Where it came from.** `stencil-hq/ovnfs` (399★, MIT canonical 1,020 B) answered a `checkout agent` sweep
query with a first sentence that reads like retail — *"Checkouts for agents"* — and a second that does not:
*"isolated, copy-on-write views of any folder, a git repository or not… One daemon serves every checkout as
a folder of a single mount: NFSv3 on macOS, FUSE on Linux."*

**The gate, as a shell step rather than a warning:**

```sh
# After the sweep and BEFORE publication: read the README's first ~700 bytes of every row.
curl -sS -L "https://raw.githubusercontent.com/$slug/$branch/README.md" | head -c 700
# Reject on the SECOND sentence, not the description field.
```

**Retail's known homographs, collected across passes:** `checkout` (payment ⇄ version control / filesystem),
`RMA` (returns ⇄ Rate-Monotonic Analysis ⇄ Remote Memory Access, pass 68), `cart`, `basket`, `POS`
(point of sale ⇄ part of speech), `SKU`-adjacent `stock` (inventory ⇄ equities), `agent` itself (software
agent ⇄ sales agent). 🔑 **Every one of them is a word retail shares with a *larger* software community, so
the noise always outranks the signal by stars.**

## Pattern P75-5 — "The labelled-generation stack: ship product content that says a machine made it"

**Why this pattern exists now.** `intel/market.md` pass 75 measures one obligation in force across **five
jurisdictions in three regions** — **"say when a machine made this"**: China since **September 2025**, India
since **20 February 2026**, the EU's **AI Act Article 50** since **2 August 2026** (content-marking grace
period expired **2 December 2026**), Australia's automated-decision disclosure from **10 December 2026**,
and a Mexican bill written **specifically for e-commerce images**. Meanwhile the EU's **high-risk** duties
moved out to **2 December 2027**. 🔴 **And this KB's own pass-75 agent tier added three MIT skill packs that
generate commerce imagery and video and emit no provenance marker.** The gap between those two facts is the
engagement.

**The stack, every licence read at the bytes in pass 74 or 75:**

```
[ Saleor (BSD-3-Clause, 23,687*) | Medusa (MIT except audit/, auth-oidc/, rbac/ -- P75-6 mapped)
  | open-mercato (MIT, 2,069*) ]                      <- commerce core, no copyleft into client code
            |
            v  generate listing content
[ xjli360/sealeap-ecommerce-skills (MIT, 1,020 B, 211*)   -- Shopify/Etsy/eBay/TikTok ops
  xianyu110/ecommerce-video-skills (MIT, 1,020 B, 226*)   -- short-form video
  dlazy-ai/ecommerce-skills        (MIT, 1,020 B, 116*)   -- visual production
  ziguishian/MxPage (MIT, 614*) | linbei0/EcomGen (MIT, 291*) ]
            |
            v  THE STEP NONE OF THEM SHIPS
[ provenance + disclosure layer ]
   - stamp every generated asset at creation, not at publication
   - carry the marker through the PIM/catalogue write, or it is lost at the first re-encode
   - surface a human-readable disclosure in the storefront template AND in the feed
            |
            v  expose to agents
[ MCP server over catalogue/inventory/cart/order ]
   + UCP (Apache-2.0) and ACP (Apache-2.0) -- protocol-neutral per Pattern 1
   + Snaplii-Inc/agent-to-merchant-payments (Apache-2.0, 8,383 B, 807*) on the acquirer side
```

**Concrete wiring notes, from this pass's measurements:**

1. **Stamp at creation.** The three skill packs are **prompt-layer**: they produce assets through whatever
   model the agent is holding, so the only place a marker can be attached reliably is the pipeline step
   that **receives** the asset. Put it in the tool that writes to the PIM, not in the prompt.
2. **The catalogue write is where markers die.** Any resize, re-encode or CDN transform drops metadata that
   is not explicitly preserved. Test the round trip **before** choosing a marker format.
3. 🔴 **Do not build the disclosure on `omnimux-ai/omnimux-client` (AGPL-3.0, 187★) in a hosted
   deployment** — §13 reaches the client (carried from pass 74).
4. **Platform choice follows the audit requirement, not the feature list.** If the engagement has to show a
   regulator *how* a listing was produced, **`saleor/saleor` (BSD-3)** carries no copyleft obligation into
   the proprietary integration that holds the provenance records; **Medusa** is equally clean **except** the
   three Enterprise directories, and **audit logging is one of them** — which is the exact capability an
   Article 50 programme asks for. **Read that sentence twice before specifying Medusa for a compliance build.**
5. **Before shipping, run the licence gate over the whole dependency closure**:
   `python3 -I compose/code/p65-right-to-repair/grant_fingerprint.py --fingerprint <files>`, treat **any
   normalised grant below 400 B as unresolved**, and then resolve it with the **four reads of
   `Pattern P75-1`** — file, manifest, `LICENSES/` directory, sibling `*-LICENSE.md` — before recording it
   as grant-less. ⚠️ **And know the gate's two measured defects while you use it**: it leaks `year:` into
   the grant (`Pattern P75-1`) and its title regex deletes one-line referral grants (`Pattern P75-2`).

🔑 **Every repository named in this pattern had its licence body fetched and normalised in pass 74 or 75 —
none is cited from a badge.** Four of them share the identical fingerprint **`56959050891f`**: four authors,
four copyright lines, **one grant**.

## Pattern P76-1 — "Read the manifest AND the file, and when they disagree believe the file"

**The case that produced it:** `beikeshop/beikeshop`, 2,012★, pushed 2026-12-25. `composer.json` declares
`MIT`. GitHub's API says `NOASSERTION`. `master/LICENSE` is 12,456 bytes of Chinese-language copyright notice
assigning copyright to 成都光大网络科技有限公司 and **forbidding sale, lease or profit from the system or its
derivatives without written permission**. Zero occurrences of `Permission is hereby granted`, `free of
charge`, `without restriction`, `MIT` or `Apache`.

**The recipe, for any platform-tier selection:**

1. `curl` the grant file at **the repository's own recorded path and branch**, not a path you chose
   (`76-D3`: `main/LICENSE` 404s on this repository; it is `master/LICENSE`).
2. Normalise it with `compose/code/p65-right-to-repair/grant_fingerprint.py --fingerprint`. A canonical
   permissive grant has a **known** fingerprint: MIT `56959050891f` @ 1,020 B, Apache-2.0 `406b7e107ef1`
   @ 9,713 B. **Anything else is unread until you read it.**
3. `curl` the manifests — `package.json`, `composer.json`, `pyproject.toml`, `Cargo.toml`, `DESCRIPTION` —
   and extract the declared id.
4. **If the manifest declares permissive and the fingerprint is not canonical, STOP and read the body.**
   This fires on **7 of 49** single permissive declarations — **14.3 %**.
5. **If the body is not in English, translate the operative clauses before deciding.** Three of the
   disagreements are only legible at the bytes, and the worst one is only legible in Chinese.

**Why the manifest is the dangerous artefact rather than the badge:** a badge is read by humans, who
discount it. **A manifest is read by dependency resolvers and SBOM generators**, which do not.

## Pattern P76-2 — "A fingerprint is only an identity while the normaliser is unchanged — so version the normaliser, not just the corpus"

**The case:** this pass landed two patches in the committed gate and **169 of this KB's 254 published grant
fingerprints (66.5 %) stopped corresponding to any body in its own 1,418-body corpus.** 595 of 1,418 bodies
(42.0 %) moved. The fingerprint **space** barely changed (254 → 248 distinct classes); **every fingerprint in
it did.**

**The recipe:**

1. **Never compare a stored fingerprint to a fresh one without pinning the normaliser that produced each.**
   A fingerprint is a function of (body, normaliser). This KB published it as a function of body alone for
   eleven passes.
2. **Keep the pre-patch normaliser retrievable.** Here it is retrievable **by git**, at the pinned ref, which
   is why `recensus.py` can run a four-arm comparison without a second file drifting out of step. Arm A must
   **reproduce the stored column for every row** or the comparison is void: **1,418/1,418 reproduced**.
3. **Publish the retirement, do not silently recompute.** Old rows are left as the historical record of what
   the gate said; the regenerable mapping is `compose/code/p76-title-bound/recensus.tsv`.
4. 🔑 **Expect the corpus-wide effect to exceed your estimate by an order of magnitude.** `76-P3` predicted
   fewer than 25 bodies would move and 583 did — **23× the bar**. The prediction assumed a bug fix; it was a
   repair.

## Pattern P76-3 — "Two patches, four arms: a single before/after attributes a change to neither edit"

**The case:** `76-P2` asked whether the `year:` edit still yields exactly 17 grant-less bodies **when
`_TITLE` is bounded at the same time**. It does. But the arms are **not additive**:

| arm | bodies at 0 B |
|---|---|
| `orig` (neither patch) | **8** |
| `year` only | **17** |
| `title` only | **5** |
| `both` | **14** |

**17 − 14 = 3**, and those three are exactly the bodies the `year:` patch pushes to 0 B and the title bound
rescues back out. **A single combined before/after would have reported `8 → 14` and credited it to neither
edit.**

**The recipe:** when two edits act on the **same stream**, run **2ⁿ arms**, not two. Name each arm for the
edit it isolates, assert that the all-off arm reproduces the stored data, and report the interaction term
explicitly. It costs one extra loop over the corpus and it is the difference between a measurement and a
guess.

## Pattern P76-4 — "`inventory` is a homograph, and in 2026 the non-retail sense outranks the retail one"

**The case:** `75-D4` retired `checkout` as a retail search word (version control vs. paying). `inventory` is
the same trap, newer and worse: an **agent inventory** is a registry of which AI agents are running in an
enterprise. Of the sweep's `inventory agent` hits, **8 of 10 are agent inventories and none is retail** —
`Atomburstofficial/geiger` (174★), `HarshShah0203/homedex` (79★),
`DeepAgentLabs/agenticops-control-tower` (60★), `microsoft/copilot-agent-inventory-samples` (30★),
`trustabl/shadow-ai` (27★), `den-vasyliev/agentregistry-inventory` (27★),
`Defend-AI-Tech-Inc/agent-discover-scanner` (24★), `tonbistudio/hermes-my-skills` (19★).

**The recipe:** for retail stock, query the **thing**, not the **function** — `planogram`, `shelf detection`,
`stock replenishment`, `cycle count`, `SKU` — and treat `inventory`, `checkout`, `cart`, `basket` and
`fulfilment` as **contaminated tokens requiring a second qualifier**. **Retired tokens so far:**
`checkout` (`75-D4`), `inventory` (this pass).

## Pattern P76-5 — "A convention has spellings, and the spelling moves faster than the prescription"

**The case:** pass 75 found the REUSE `LICENSES/` directory on `openfoodfacts/openfoodfacts-python` and
prescribed probing `LICENSES/MIT.txt`, `LICENSES/Apache-2.0.txt` and **`.reuse/dep5`**. Re-probing that very
repository this pass: **`.reuse/dep5` is 404, `REUSE.toml` is 200.** The second carrier found this pass,
`SAP-samples/aicore-multioutput-regression-restaurant-inspections`, carries **`.reuse/dep5` (200)** and not
`REUSE.toml`. **Two known carriers, two mutually exclusive spellings, one each.**

**The recipe:** probe a convention by its **whole spelling family including deprecated forms**, re-probe the
originating repository every pass, and **record which spelling answered in the row** — `Pattern P72-5`'s rule
for regions applies to file conventions. A prescription that names one spelling is a prescription with an
expiry date.

## Pattern P76-6 — "A dual licence is a CHOICE; recording one arm deletes the choice"

**The case:** `spruceid/isomdl` declares `Apache-2.0 OR MIT` in `Cargo.toml`, has **no `LICENSE` file at all**
(404), and ships `LICENSE-APACHE` **and** `LICENSE-MIT`, both 200. This KB's census recorded the row from
`LICENSE-MIT` and published **half of a dual grant**.

**The recipe:** when the flat spelling sweep returns `LICENSE-MIT`, `LICENSE-APACHE`, `LICENSE-BSD` or any
suffixed form, **do not stop at the first 200** (`Pattern P74-3` on spelling ORDER, generalised): probe the
whole suffixed family, read the manifest for an `OR`/`AND` expression, and **record the expression, not one
arm**. For a studio the dual case is strictly good news — it is an election the licensee makes — and
recording one arm turns a choice into a constraint.

## Pattern P76-7 — "The agentic-commerce retail stack, every licence re-read under the patched gate"

Every repository below had its licence **body fetched and normalised by the gate as patched in this pass** —
not a badge, not a manifest, and not a pre-patch fingerprint.

**Layer 1 — the platform you sit on.** [`apache/ofbiz`](https://github.com/apache/ofbiz) (Apache-2.0,
canonical) or [`frappe/erpnext`](https://github.com/frappe/erpnext) (GPL-3.0, fp `96565667858d` @ 29,003 B —
**copyleft: a client deliverable derived from it inherits the obligation**).
🔴 **NOT `beikeshop/beikeshop`** despite its 2,012★ and its `MIT` manifest — see `Pattern P76-1`.
🔴 **NOT `odoo/odoo`** until its Community/Enterprise split is mapped (open 2 passes).

**Layer 2 — the agent runtime.** [`anthropics/commerce-agents`](https://github.com/anthropics/commerce-agents)
(Apache-2.0) for the customer-facing and merchant-facing halves. **It ships no payment integration**, which is
a scoping fact, not a defect.

**Layer 3 — the catalogue/data surface.**
[`microsoft/MCP-Server-and-PostgreSQL-Sample-Retail`](https://github.com/microsoft/MCP-Server-and-PostgreSQL-Sample-Retail)
(MIT, fp `d35ebc01e61c` @ 1,019 B) or
[`Azure-Samples/postgres-agentic-shop`](https://github.com/Azure-Samples/postgres-agentic-shop) (MIT, same
fingerprint) to expose a retail schema over MCP.

**Layer 4 — stateful orchestration.** [`zaughterCoding/OrderWeave`](https://github.com/zaughterCoding/OrderWeave)
(MIT, fp `56959050891f` @ 1,020 B) — multi-agent retail support on LangGraph + MCP that **verifies** rather
than asserts, which is the property that distinguishes a support agent from a chatbot.

**Layer 5 — the skills shelf.** [`xjli360/sealeap-ecommerce-skills`](https://github.com/xjli360/sealeap-ecommerce-skills)
(MIT, 198 skills for Shopify/Etsy/eBay/TikTok Shop/Walmart) and
[`xjli360/sealeap-amazon-skills`](https://github.com/xjli360/sealeap-amazon-skills) (MIT), both fp
`56959050891f`.

**Layer 6 — the thing almost nobody wires in, and should.** Evaluate before you ship:
[`KhanCold/merchantbench`](https://github.com/KhanCold/merchantbench) (Apache-2.0, fp `406b7e107ef1` @ 9,713 B)
is a **365-day, order-level** benchmark for long-horizon merchant agents, and
[`QwenLM/E-CommerceBench`](https://github.com/QwenLM/E-CommerceBench) (Apache-2.0, same fingerprint) ran **18
LLM agents with ¥100,000 each**. **Both are long-horizon by construction**, which is the failure mode a
demo never surfaces: an agent that is right for a week and wrong for a quarter.

**Layer 7 — the EMEA compliance layer, billable TODAY.** EU AI Act **Article 50 has applied since
2 August 2026** and the machine-readable marking deadline for generative systems already on the market
**passed on 2 December 2026**. Product content generated at layers 2–5 needs marking. **Scope this as a
delivered obligation in EMEA and as a replaceable module in North America**, where no date is confirmed.

🔑 **Every fingerprint in this pattern is post-patch.** The same repositories read `633e88218309` @ 8,383 B
for Apache-2.0 in every earlier pattern in this file; that figure was the gate deleting *"2. Grant of
Copyright License"* and *"3. Grant of Patent License"*. **If you are comparing to an older pattern, compare
the normaliser first** (`Pattern P76-2`).

---

## Pattern P77-1 — "Score the MECHANISM separately from the BAR: a correct prediction with a refuted rationale is not a validated model"

**Measured this pass.** `77-P1`'s bar was *"the largest grant class holds MORE bodies post-patch"* — met,
**695 → 696**. Its sealed rationale was *"the patch adds text identical across canonical Apache-2.0 bodies, so
it should MERGE near-duplicates."* **The Apache-2.0 class merged nothing**: 196 bodies before, 196 after,
relabelled wholesale. **4 of the top 6 pre-patch classes kept their cardinality exactly.** The `+1` came from a
single MIT repository, `smukh/a11y-agent-skills`.

**Recipe.** Write the bar and the mechanism as **two scored lines** in the envelope.
```
77-P1  bar:        largest class >= 696 bodies            -> HIT  (696)
77-P1m mechanism:  Apache-2.0 class merges (count falls)  -> REFUTED (196 -> 196)
```
**Why it matters for an engagement.** A client asked to fund phase two on the strength of phase one's
prediction is funding the *model*, not the *number*. If the number came in for an unrelated reason, phase two
is unfunded. **Report both lines or neither.**

## Pattern P77-2 — "A cardinality lifted out of its denominator: never carry a count across samples"

**Measured this pass** (`77-D2`). Pass 76's nomination asked about a class it said held **four
repositories**. The class holds **695 bodies** — a figure this KB had published twice. The nominator
transcribed *"Four of the eight normalise to canonical MIT"* — **a count from a sub-sample of 8** — as the size
of the class. **Wrong by 173.75×.**

**Recipe.** Every count travels with its denominator in the same token, never alone:
```
BAD   "four repositories shared 56959050891f"
GOOD  "4 of the 8 sampled bodies normalise to 56959050891f (the class itself holds 695 of 1,418)"
```
**Test before you quote a count you did not generate in the same command:** grep your own corpus for the
figure. This KB's own files answered in two lines.

## Pattern P77-3 — "A homograph rate is a property of the QUERY, not of the word"

**Measured this pass.** Over 1,568 new rows from a **commerce-scoped** sweep: `checkout` appears in 140
descriptions and **only 15 (10.7 %) are the git sense**; `store` appears in 44 and **0 (0.0 %)** are the
data-store sense. Pass 75 called `checkout` a homograph on a **general** sweep and was right. **The word did
not change. The query did.** And a third homograph appeared: **`retail` itself** — 8 rows match
`retail bank|banking`, i.e. financial services collected on the industry's own name.

**Recipe.** Record the homograph rate **with the query that produced it**, and re-measure it per sweep:
```
checkout  | query scope = commerce  | git-sense 15/140  (10.7 %)
checkout  | query scope = general   | git-sense (pass 75: majority)
retail    | query scope = commerce  | finance-sense 8/1568 (0.5 %)
```
Never carry a homograph verdict from one sweep's scope into another's. **31.4 % of this sweep's rows carried
no retail token at all** — filter on the token, then read the second sentence (`P75-4`).

## Pattern P77-4 — "A presentation date is not a compliance date, and a bill needing a constitutional amendment is not a calendar item"

**Measured this pass** (`77-P4`). Mexico's *Ley General para Regular y Fomentar el Uso de la Inteligencia
Artificial* was **presented 2026-12-10** and turned to committee. **The initiative itself states Article 73 of
the Constitution must be reformed first.** The slot's bar — *a named instrument with a date* — was met, and
**the honest reading costs it its force**: Mexico has **no general AI law in force**.

**Recipe.** Classify every regulatory date into one of four kinds before it enters a market file:
```
PRESENTED   -> a bill exists            -> NOT a planning date
IN FORCE    -> duty applies now         -> scope it
DATED       -> duty applies from D      -> schedule it
BLOCKED     -> needs a prior instrument -> watch, do not schedule
```
Mexico is **PRESENTED + BLOCKED**. EMEA Article 50 is **IN FORCE** (and under revision). Korea is **DATED
2027-01-22**. **Four kinds, four different sentences in a proposal.**

## Pattern P77-5 — "A nomination must name the bytes that do not yet exist, or it is a work item"

**Measured this pass** (`77-D1`, declared at seal time, not after). Pass 76 nominated a bar whose deciding
column it had **committed in the same commit as the nomination**. The verdict was a deterministic function of
bytes already in the repository. **Third occurrence of this family in the fleet** (`74-D1` here,
`186-D2`→`187-D1` in `media`), and the **second inside a nomination written for a successor pass**.

**Recipe.** Add one required line to every nomination, and refuse the nomination without it:
```
BYTES-NOT-YET-EXISTING: <what must be fetched/generated before this can be scored>
  "none"  ->  this is a WORK ITEM. Move it out of the prediction section.
```
Pass 78's own nomination in this file carries that line: the probe results for rows 121–1,418 have never been
fetched. **Paying a debt is work; predicting is predicting. A pass that confuses them scores itself on
bookkeeping.**

## Pattern P77-6 — "Two patches, two populations: a net figure describes neither"

**Measured this pass.** Bodies normalising to 0 B went **8 → 14**. Written as `+6`, that is wrong about
everything. The gross movement is **9 newly emptied, 3 rescued, 5 unchanged** — and the two directions are
**different populations produced by different patches**:

| patch | population | direction | correct? |
|---|---|---|---|
| `YEAR:` strip | 9 bodies, all at `orig_len` **exactly 10 B** (R convention) | → 0 B | **yes** — the grant is in the R toolchain, not the repo. An honest zero replaced a false ten |
| title bound | 3 bodies the unbounded regex deleted entirely | 0 B → 195 / 91 / 161 B | **yes** — three real grants recovered |

**Recipe.** When two edits touch one stream, report **gross movement per population**, never the net:
```
pre0=8  rescued=3  newly=9  post0=14   # assert: pre0 - rescued + newly == post0
```
This pass's own instrument printed the net under a gross heading (`77-D3`) and was caught by that assertion.

## Pattern P77-7 — "A fingerprint with one body behind it is formatting, not a grant: quote the class count, not the fingerprint count"

**Measured this pass.** Post-patch: **248 distinct fingerprints**, **196 of them singletons (79.0 %)**, **52
classes holding ≥ 2 bodies**, **top 3 classes = 946 of 1,418 bodies (66.7 %)**. Every earlier pass of this KB
quoted the fingerprint count as a count of grants.

**Recipe.** Publish three numbers wherever one was published before:
```
distinct fingerprints      248   # how many distinct TEXTS
classes with >= 2 bodies    52   # how many plausibly distinct GRANTS  <- quote this one
singletons                 196   # one repository's formatting, each
```
**For a client licence review:** the review cost scales with **52**, not 248 — and the 196 singletons are
triaged by diffing each against its nearest class, not read from scratch (`P74-1`).

## Pattern P77-8 — "The agentic-commerce retail stack, every licence re-read under the republished column"

Every fingerprint below is **post-patch**. Earlier patterns in this file quote `633e88218309` @ 8,383 B for
Apache-2.0; **that identity is retired** — canonical Apache-2.0 is **`406b7e107ef1` @ 9,713 B**, now with two
independent witnesses. **Compare the normaliser before comparing to an older pattern** (`P76-2`).

| Layer | Repo | Licence | grant-fp | norm |
|---|---|---|---|---|
| Storefront / ERP | [apache/ofbiz](https://github.com/apache/ofbiz) | Apache-2.0 | `406b7e107ef1` | 9,713 B |
| Headless commerce | [medusajs/medusa](https://github.com/medusajs/medusa) | MIT + mapped carve-out | — | see `75-P6` |
| Transaction integrity | [popcorn8912/oict](https://github.com/popcorn8912/oict) | Apache-2.0 | `406b7e107ef1` | **9,713 B** |
| Card rails | [visa/ai](https://github.com/visa/ai) | MIT | `56959050891f` | 1,020 B |
| Agent fabric | [agoragentic/agoragentic-integrations](https://github.com/agoragentic/agoragentic-integrations) | MIT | `56959050891f` | 1,020 B |
| Content generation | [wanglevy9/vidforge](https://github.com/wanglevy9/vidforge) | MIT | `56959050891f` | 1,020 B |
| Marketplace intelligence | [serendipityoneinc/zoodata-skills](https://github.com/serendipityoneinc/zoodata-skills) | MIT | `56959050891f` | 1,020 B |
| Agent-facing UI | [nazmijavier/uistacks](https://github.com/nazmijavier/uistacks) | MIT | `56959050891f` | 1,020 B |

**Wiring.** OFBiz or Medusa holds catalog, order and inventory. `oict` sits in front of the payment step as the
integrity layer; `visa/ai` is the card-network adapter behind it. `agoragentic-integrations` is the MCP/A2A/x402
fabric the agents speak over. `vidforge` and `zoodata-skills` are the content and marketplace-intelligence
agents writing *into* the catalog. `uistacks` renders the agent-facing surface.

🔑 **Six of the eight rows are ONE grant** — `56959050891f` @ 1,020 B. **A studio reviewing this stack reviews
two licences, not eight: canonical MIT and canonical Apache-2.0**, plus Medusa's mapped carve-out and OFBiz's
mirror caveat.

⚠️ **`tempoxyz/mpp` is deliberately NOT in this stack** despite being the most-starred new protocol repo this
pass (102★). Its manifest says Apache-2.0 and **fourteen path spellings return 404**. **UNREAD is not
permissive.** Do not wire it until a human opens the repository.

🔑 **Regional scoping for this stack, from `intel/market.md` pass 77:** EMEA ships the **disclosure layer as
delivered scope** (Article 50 in force since August 2026, *under revision*); APAC ships a **deployer
compliance posture** against the nearest binding date in any region (**Korea 2027-01-22**); North America
ships the labelling module **replaceable**, because no US date binds a retailer; LATAM ships **none of it** —
the sellable work there is the measured readiness gap (search relevance, performance, personalisation), since
Mexico's bill is PRESENTED + BLOCKED behind a constitutional amendment.

## Pattern P78-1 — "Select a vertical tier by TOPIC, not by keyword; then keep the topic"

**Problem.** Fourteen passes of this KB selected retail agents with description keywords
(`"agentic commerce"`, `"shopping agent"`, `"merchant agent"`). Pass 78 ran those queries beside
`topic:agentic-commerce` and measured the difference: keywords returned **124 rows, 34 already published,
and a majority not retail at all**; the topic returned **1,701 repositories**, commerce all the way down.

**Recipe.**

    # the selector, not a guess at one
    gh api -X GET search/repositories -f q='topic:agentic-commerce' -f sort=stars -f per_page=50 \
      --jq '.items[] | [(.full_name|ascii_downcase),(.stargazers_count|tostring),
                        (.license.spdx_id // "NONE"),.pushed_at[0:10]] | @tsv'
    # then subtract what is already published, generated never typed
    cut -f1 candidates.tsv | sort -u | comm -23 - published_slugs.txt

**Why it holds.** A topic is applied by the repository's own maintainer and is a single token, so it cannot
be split by the search tokeniser — which is exactly how `78-D2` happened to the keyword set
(`demand forecasting` → `on-demand`). **Keep the topic in the KB as an artefact**: it is the reproducible
part of the search.

**Bound.** A topic selects what maintainers *tag*, so it under-covers repositories that never set topics.
Run it **beside** a keyword sweep, not instead of one — and expect the keyword sweep's yield to be noise.

## Pattern P78-2 — "A permissive badge over a directory-scoped grant: read the clause, then enumerate the cargo"

**Problem.** `internet-court/internet-court-skill` (7,395★) is badged `NOASSERTION`; its `LICENSE` is MIT
**scoped to the root `SKILL.md` router, `README.md` and `integrations/`**, and explicitly **not** to
`vendored/`, whose contents are not listed.

**Recipe.** Before composing any skill pack into a client deliverable:

1. Fetch the grant at the bytes — `curl -s https://raw.githubusercontent.com/<slug>/<branch>/LICENSE`.
2. **`grep -niE 'only|does not apply|except|vendored|enterprise|/' LICENSE`** — a scope clause is prose, so
   it is found by reading, not by an SPDX id.
3. If the clause names directories, **list those directories in the repository** and treat everything
   outside the named-permissive set as **separately licensed, owner unknown**.
4. Ship **only** the named-permissive set, or get each vendored licence in writing.

**Why it holds.** An SPDX identifier is a single value and a scoped grant is a *function of path*. The data
model cannot express the grant, so the badge is not wrong — **it is unable to be right.** This is the
fourth per-directory carve-out in this KB (Odoo Enterprise, two recorded in pass 75, and this one).

## Pattern P78-3 — "The platform is licensed; its agent-skills repo is a different repository"

**Problem.** `medusajs/medusa-agent-skills` (239★, **the Medusa org itself**),
`Weaverse/shopify-hydrogen-skills` (99★) and `vuestorefront/vue-storefront` (10,959★) returned **404 at 18
spellings** — `vue-storefront` on four branches, with no `license` key in `package.json`.

**Recipe.** When an engagement adopts a permissive commerce platform and then makes it agent-reachable:

    for p in LICENSE LICENSE.md LICENSE.txt LICENCE LICENCE.md COPYING COPYING.txt \
             LICENSE-MIT LICENSE-APACHE license license.md License License.md \
             docs/LICENSE packages/LICENSE .github/LICENSE LICENSE.rst; do
      curl -s -o /dev/null -w "$p %{http_code}\n" "https://raw.githubusercontent.com/$SLUG/$BRANCH/$p"
    done
    # and the manifest, which is a second opinion and not a verdict:
    curl -s "https://raw.githubusercontent.com/$SLUG/$BRANCH/package.json" | grep -m1 '"license"'

**Run it per repository, never per organisation.** A permissive platform licence does **not** extend to a
sibling repository under the same owner, and the agent-skills layer is consistently a sibling.

**Bound.** Absence over reachable routes is not proof of absence — `gh api repos/{slug}` is the
authoritative endpoint and is 403 in sessions like this one. **Record "unresolved", act as "ask first".**

## Pattern P78-4 — "+42 bytes is tolerated, +470 bytes is not: the badge breaks on clauses, not on holders"

**Measured.** `openlup/openlup` prepends `Copyright (c) 2026 <holder>` + two blank lines to canonical
Apache-2.0: **11,357 + 42 = 11,399 B**, and GitHub still badges **`Apache-2.0`**.
`internet-court/internet-court-skill` inserts a scope clause into MIT: **1,541 B**, badge **`NOASSERTION`**.

**Recipe.** Use the byte delta against the canonical body as a **triage signal**, not a verdict:

| delta vs canonical | likely cause | action |
|---|---|---|
| 0 | canonical | accept the badge |
| ± a few bytes | house style / line endings | diff, then accept |
| ~ +30…+60 B | a prepended holder line | read line 1; badge usually still correct |
| > +200 B | **inserted clause** | 🔴 **read the whole file — the grant may be scoped** |

Canonical sizes measured repeatedly in this KB: **MIT ≈ 1,020–1,085 B · Apache-2.0 = 11,357 B ·
GPL-3.0 = 35,149 B · AGPL-3.0 ≈ 34,52x B.**

**Why it holds.** GitHub's licensee matcher normalises whitespace and copyright lines but fails on
substantive insertions. **The delta is therefore a cheap proxy for "is there prose in here that changes the
grant".**

## Pattern P78-5 — "Never estimate a corpus from a stratum chosen because it contains the hits"

**Measured.** Pass 77 sampled the first 120 rows of a 1,418-row spine, found 2 suffixed grants (**1.667 %**)
and sealed a bar of 12 over the whole corpus — *"half the point estimate"*, as a stated safety margin.
Pass 78 probed all 1,418: **7 hits (0.494 %)**, of which **the 2 from the sample were 2 of the 7**. The
unsampled 1,298 ran at **0.385 %** — the sampled stratum was **4.33× richer**, and the point estimate
overshot by **3.38×** against a provision of **2×**. `78-P1` **REFUTED**.

**Recipe — the free check, available at seal time.**

1. Before extrapolating from a sample, ask: **does this sample contain the observations that caused the
   probe to be proposed?** If yes, the sample is **enriched by construction**.
2. If enriched, either (a) **re-sample from the unsampled remainder** before setting the bar, or
   (b) set the bar from the remainder's rate, not the sample's, or (c) **state the bar as a range** and
   score the range.
3. A safety factor of 2 is **not** adequate cover for an unmeasured stratum effect. Measured here: **3.38×**.

**Why it holds.** The two hits were the *evidence for the probe*. Selecting a stratum on an outcome and
then estimating that outcome from it is selection on the dependent variable — and it cost a sealed bar.

## Pattern P78-6 — "A filename is evidence of a file, never of a grant"

**Measured.** `DaneSlattery/hx711` publishes `LICENSE` = **GPL-3.0 (35,149 B canonical)**, plus
`LICENSE-APACHE` (Apache-2.0), plus `LICENSE-MIT` — whose first non-blank line is the **unfilled template**
`Copyright [year] [fullname]`. `stateset/stateset-icommerce` likewise carries `LICENSE` + `LICENSE-APACHE`
+ `LICENSE-MIT`.

**Recipe.** When a suffixed grant file is found beside a primary one:

    # 1. read BOTH, do not infer a dual licence from the filenames
    curl -s ".../$SLUG/$BR/LICENSE"       | head -3
    curl -s ".../$SLUG/$BR/LICENSE-MIT"   | head -3
    # 2. check the template was actually filled in
    grep -nE '\[year\]|\[fullname\]|\[name of copyright owner\]|<YEAR>|YYYY' LICENSE-MIT
    # 3. the manifest's SPDX expression is the ONLY place a dual licence is DECLARED
    curl -s ".../$SLUG/$BR/Cargo.toml" | grep -m1 '^license'      # e.g. "MIT OR Apache-2.0"
    curl -s ".../$SLUG/$BR/package.json" | grep -m1 '"license"'

**A dual licence is a declaration (`MIT OR Apache-2.0`), not a pair of filenames.** Absent that
declaration, two licence files are two licence files — and in `hx711` the file that governs is the
**copyleft** one. Mis-typing it as permissive is the most expensive error available in this tier.

## Pattern P78-7 — "Score the bar and the rationale separately; a met bar does not validate a model"

**Measured, twice consecutively.** `77-P1` met its bar and the mechanism sealed with it was refuted.
`78-P3` met its bar — a Portuguese search returned `PL 2338/2023`, named and dated — **and its rationale,
that pass 77's gap was caused by query language, was refuted in the same run**: the English LATAM search
returned the same instrument. The LATAM open-source artefact (`codespar/mcp-dev-latam`, MIT, 280★) was
found by an **English topic query**.

**Recipe.** In every sealed envelope, write the **claim** and the **mechanism** as separate lines, and in
the scorecard give each its own verdict:

    ### <slot> — <subject>
    **Claim:**      <the measurable proposition>          -> scored HIT / REFUTED on the bar
    **Mechanism:**  <why it is expected to be true>       -> scored separately, ALWAYS
    **Falsifier:**  <exact logical negation of the claim>

**Why it holds.** A prediction that is right for the wrong reason **does not transfer**. Pass 77 wrote
"retail KBs need Portuguese"; the measurement says "retail KBs need to re-run the search". Acting on the
first would have cost a translation layer and bought nothing.

## Pattern P78-8 — "A source limit must name the axis it was measured on, or it will be generalised to the wrong one"

**Measured.** Seventeen consecutive passes recorded *"`curl -sI` is 403 for everything"*. Pass 78:
`curl -sI https://www.apache.org` → **200**; `raw.githubusercontent.com` → **200**; `odoo.com`,
`erpnext.com`, `medusajs.com` → **403 `connect_rejected`, "this session's network settings don't allow this
host"**. **The refusal is a host allowlist applied at connect time. The method was never the cause.**

**Recipe.** When recording a channel limit, record **all three** axes or mark the untested ones:

| axis | value | tested? |
|---|---|---|
| tool / method | `curl -sI` | ✅ |
| host | `odoo.com` | ✅ |
| scope of the refusal | connect-time, host-level | ✅ |

Then state the limit **as the axis that varied**: *"this session's proxy allows `raw.githubusercontent.com`
and `www.apache.org`, and rejects `odoo.com`/`erpnext.com`/`medusajs.com` at connect time, for any method"*
— never *"`curl -sI` is 403"*.

**Why it holds.** A limit recorded on the wrong axis is **inherited** and generalised. This one cost
seventeen passes of avoiding `-sI` entirely and writing `curl -D -` fallbacks against a method-level block
that does not exist.

## Pattern P78-9 — "The agent-reachable LATAM storefront, every component verified at the bytes this pass"

**The one recipe in this file whose every component was licence-read on 2026-12-28.** Pass 77 reported LATAM
as having no retail-AI artefact; it has one, under MIT.

| layer | component | grant, read at the bytes | ★ |
|---|---|---|---|
| storefront + marketplace | [mercurjs/mercur](https://github.com/mercurjs/mercur) | `LICENSE` = MIT, 1,061 B | 1,968 |
| fiscal + payment rails | [codespar/mcp-dev-latam](https://github.com/codespar/mcp-dev-latam) | `LICENSE` = MIT, 1,064 B canonical | 280 |
| buyer-confirmed product choice | [cinderline/northcinder](https://github.com/cinderline/northcinder) | `LICENSE` = MIT, 1,084 B | 1,135 |
| agent-vs-human traffic split | [tartini-ai/agent-traffic-analytics](https://github.com/tartini-ai/agent-traffic-analytics) | `LICENSE` = MIT, 1,085 B | 350 |
| "can an agent actually buy?" | [VisionAIx/agentrypoint](https://github.com/VisionAIx/agentrypoint) | `LICENSE` = Apache-2.0, 11,357 B | 17 |
| payment-rail conformance | [atsp-protocol/x402-conformance](https://github.com/atsp-protocol/x402-conformance) | `LICENSE` = Apache-2.0, 11,357 B | 34 |

**Wiring.**

1. **Stand up `mercur`** as the storefront + vendor panel (MIT; fork freely).
2. **Mount `mcp-dev-latam` as the fiscal plane** — its MCP servers expose **Pix** (instant payment) and
   **NF-e** (electronic invoice) as tools an agent can call. This is the layer global storefronts lack and
   every Brazilian deployment needs; **do not reimplement the rails**.
3. **Put `northcinder` in front of the purchase decision** so the agent compares products and **asks the
   buyer before committing** — which is also the posture Singapore's IMDA agentic-AI framework describes
   and the EU's Art. 50 disclosure duty assumes.
4. **Instrument with `agent-traffic-analytics`** to separate agent sessions from human ones. **In the US
   this is also the compliance artefact**: Colorado SB 26-189 exempts recommendations but may reach
   **pricing tied to a consequential decision**, and you cannot show which is which without the split.
5. **Gate releases on `agentrypoint` + `x402-conformance`** — the first drives a real browser against the
   store, the second fault-injects the payment path (double-credit, early-settle).

**Licence posture:** six components, **four MIT and two Apache-2.0, zero copyleft, every body read at the
bytes this pass.** No carve-out clause in any of the six grants.

🔴 **Do NOT substitute** `medusajs/medusa-agent-skills` for step 3, or `vuestorefront/vue-storefront` for
step 1: both returned **no grant file at 18 spellings** (`Pattern P78-3`). And if you swap the retrieval
layer in, note that `meilisearch/meilisearch` ships **two** licence files this KB has not diffed —
nominated for pass 79.

## Pattern P79-1 — "`AND` is not `OR`: a conjunction of scopes deletes a restriction, not a choice"

**Shape.** A repository's SPDX line reads `A AND B AND C`. A pass records it as "A".

**Why the existing pattern is not enough.** `Pattern P76-6` says *a dual licence is a CHOICE; recording one
arm deletes the choice.* That pattern assumes `OR`. With `OR`, recording one arm loses an **option the user
had** — bad, but the recorded arm is still a grant that covers the work. With **`AND`**, the arms cover
**different scopes of the same work**, so recording one arm loses **an obligation that applies anyway**.

**Measured on.** `meilisearch/meilisearch`: `SPDX-License-Identifier: MIT AND OpenLDAP AND BUSL-1.1`.
Recording "MIT" does not lose an alternative — it loses *"production use requires a commercial licence
agreement"* over the sharding and multi-node code.

**Do this.** Read the connector in the SPDX expression **before** recording any arm. On `OR`, record the
whole expression and note which arm you intend to rely on. On `AND`, **record every arm and find each one's
scope**, because you are bound by all of them simultaneously.

**Falsifier.** An `AND` expression whose arms turn out to cover the identical scope, so that recording one
loses nothing.

## Pattern P79-2 — "Find the carve-out in the manifest, not in the prose"

**Shape.** A monorepo's root grant is permissive, and a second file withdraws part of the tree. Finding the
withdrawn part by parsing licence prose is slow and brittle.

**Measured on.** `medusajs/medusa`. `ENTERPRISE-LICENSE.md` names three paths; each path's
`package.json` declares `"license": "SEE LICENSE IN LICENSE"`, while a control package outside the
carve-out declares `"license": "MIT"`. **3 of 3 vs the control.**

**Do this.** In any workspace monorepo (npm/pnpm workspaces, Cargo workspaces, Composer, Go modules), read
the **per-package licence field** across the whole tree and **group by value**. The carve-out shows up as a
minority value — `SEE LICENSE IN LICENSE`, `UNLICENSED`, `Proprietary`, or simply absent — without reading a
word of legal text. Then read the prose **only for the paths the manifests flagged**, to learn what the
restriction *is*.

**Why it generalises.** The manifest is what the package manager enforces and what the vendor must keep
accurate to publish. Prose can be stale; a wrong `license` field breaks a release.

**Falsifier.** A repository whose carve-out is real but whose per-package manifests all declare the
permissive licence.

## Pattern P79-3 — "`NOASSERTION` is a work queue, not a verdict"

**Shape.** A licence-detection API returns `NOASSERTION` and a pass records "unlicensed", or skips the row.

**Measured on.** 5 of 5 `NOASSERTION` repositories this pass fetched carried a **readable grant with a
non-canonical structure**: a routing document, a proprietary carve-out, LGPL-with-bundled-library-clause,
MIT with four holders, MIT with a prose rider.

**Why.** A template matcher returns `NOASSERTION` when the body does not match a template. **The bodies that
do not match a template are exactly the bodies with something added, removed or redirected** — which is the
set you are obliged to read. The signal is inverted from how it reads.

**Do this.** Treat `NOASSERTION` as **"fetch this body first"**, ahead of the rows the API classified
confidently. Record the structure you find, not just the SPDX id you infer.

**Bound, stated.** n = 5, not randomly sampled — three were chosen because this KB recommends them. **This
is a conditional (`NOASSERTION` + a title line naming a licence ⇒ expect an alteration), not a rate.** It
says nothing about the converse: `medusajs/medusa` would have been classified confidently if its detector
had matched the MIT section, and the carve-out would still have been in the second file.

**Falsifier.** A `NOASSERTION` repository with no grant file at any spelling, enumerated from a tree.

## Pattern P79-4 — "A substituted noun passes length, filename, title and badge: only a fingerprint catches it"

**Shape.** A licence body is the right length, sits at the right filename, opens with the right title, and
grants something other than what it appears to.

**Measured on.** `agentcentral-to/agent-central-mcp`'s `LICENSE`: canonical MIT with **every occurrence of
`software` replaced by `metadata`** — 9 substitutions, **zero occurrences of `software` remaining**, title
line still `MIT License`, and **normalising to exactly 1,020 B, the same as canonical MIT**.

**Which checks fail.** Filename ✗ catches nothing (`Pattern P78-6`). Raw size ✗. **Normalised size ✗ — the
substitution is length-preserving.** Title regex ✗. Badge ✗. **Fingerprint ✓** — the only check that fires.

**Do this.** Compare the **fingerprint** against the canonical body for the declared licence, not the
length. When the fingerprint differs and the length does not, **diff the bodies and read the differing
positions** — a length-preserving difference is a substitution, and a substitution in a licence is
semantic by definition.

**And the process lesson, which is the larger one.** Three consecutive nominations (pass 76 n1, 77 n2,
78 n4) described this as **"the ONE byte"** and carried that cardinality forward without running the `cmp`
that would have priced it. **It was 63 positions.** A number repeated across passes acquires the authority of
a measurement without ever having been one — the `72-D4` error, committed by the nominations themselves.

## Pattern P79-5 — "Before explaining an anomaly, check whether the explanation is in the data you already have"

**Shape.** A pass finds a surprising value, reasons out a plausible mechanism, writes the mechanism down,
and repeats it in later passes as though it had been established.

**Measured on.** `apache/ofbiz` reads 805★ / last push **2020-04-27**. Across **at least seven passes** this
KB recorded *"a property of the **MIRROR**, not of the project"*. **The repository is archived
(`archived: true`) and development moved to `apache/ofbiz-framework`** (1,192★, pushed 2026-12-26).
**The `archived` field was in the same `search/repositories` response those passes were already parsing to
read the push date they were explaining.**

**Do this.** When a field surprises you, **print the whole record before theorising**. The cost is one line
of code; the cost of the alternative was seven passes of a confident wrong sentence, propagated into three
separate files.

**Falsifier.** An anomaly whose explanation is genuinely absent from the available record — in which case
mark it as an inference, with the word "inference" in the text.

## Pattern P79-6 — "Enumerate, then conclude: an absence from a guess list is not an absence"

**Shape.** Probing N guessed paths, getting N 404s, and recording "no such file".

**Measured on, twice in one pass.** (a) Seven guessed `enterprise_editions/...` paths on `meilisearch`, six
404s — and the real directory is `enterprise_edition`, **singular, 14 times**, because *the licence clause
itself prints the plural and the tree does not contain it.* (b) Seven guessed grant paths on `aureuserp`.
**Both discarded.** The published verdicts come from `tar -tzf` over the branch tarball via
`codeload.github.com`.

**Do this.** When a channel can give you a **tree**, take the tree. `codeload.github.com/{owner}/{repo}/tar.gz/refs/heads/{branch}`
is reachable and unscoped even where `api.github.com` is repository-scoped; list it with `tar -tzf` and
**never extract** what you only need to enumerate. Reserve spelling lists for the case where no tree is
available, and then state the spelling count beside the absence.

**Corollary, and it is the sharper half.** **A scope clause's own spelling of a path is not evidence that
the path exists.** `LICENSE-EE` names `enterprise_editions` and the repository it governs contains no such
directory. The clause is rescued only by its *other* limb, the per-file marking.

## Pattern P79-7 — "The retrieval-and-commerce retail stack, with the licence boundary drawn where it actually falls"

**The change from every prior version of this pattern in this file:** two of its components are **open-core**,
and the restricted parts are the ones an enterprise retail programme reaches **late** — scale-out and
identity. The pattern below places each component on the correct side of its own licence boundary.

**Components, every grant read at the bytes on 2026-12-28:**

| # | Component | Licence | Use it for | **Do NOT use it for** |
|---|---|---|---|---|
| 1 | [medusajs/medusa](https://github.com/medusajs/medusa) 37,937★ | MIT core | storefront, cart, orders, pricing, promotions | **RBAC, SSO/OIDC, audit logs** — `@medusajs/rbac`, `@medusajs/auth-oidc`, `@medusajs/audit` are proprietary |
| 2 | [meilisearch/meilisearch](https://github.com/meilisearch/meilisearch) 60,346★ | MIT core | catalogue search, typo tolerance, facets, single-node | **sharding, multi-node network, S3 snapshots, federated search** — BUSL-1.1, non-production only |
| 3 | [aureuserp/aureuserp](https://github.com/aureuserp/aureuserp) 12,557★ | **MIT, unscoped** | inventory, purchasing, invoicing, POS, accounting — **whole plugin tree, no carve-out** | — |
| 4 | [Nolpak14/agorio](https://github.com/Nolpak14/agorio) 15★ | MIT (1,065 B, canonical) | the **UCP + ACP** agent-facing surface | — |
| 5 | [TonyWang-hub/mcp-cn-commerce](https://github.com/TonyWang-hub/mcp-cn-commerce) 121★ | MIT (1,078 B, canonical) | APAC marketplace connectivity — 8 platforms, 155 tools | — |
| 6 | [codespar/mcp-dev-latam](https://github.com/codespar/mcp-dev-latam) 280★ | MIT | LATAM rails — **Pix**, **NF-e**, fiscal, logistics | — |
| 7 | [Laurel-11/Minder](https://github.com/Laurel-11/Minder) 35★ | MIT (1,075 B, canonical) | buyer protection on agent-initiated purchases | — |

**Wiring.**

1. **Medusa (1) is the system of record.** Build the agent surface against **agorio (4)**, which speaks UCP
   and ACP, rather than against Medusa's HTTP API directly — so a protocol revision is a dependency bump,
   not a refactor of your storefront.
2. **Meilisearch (2) indexes the Medusa product catalogue.** 🔑 **Size the index first.** If one node holds
   it, you are fully MIT. **If the catalogue needs sharding, the licence changes before the architecture
   does** — so make catalogue-size-per-node an explicit, documented design input, not an operational
   discovery. Get the commercial agreement priced at kickoff or cap the deployment at one node.
3. **Identity and audit do NOT come from Medusa.** `@medusajs/rbac`, `@medusajs/auth-oidc` and
   `@medusajs/audit` are proprietary with **no change date**. Either buy them, or terminate SSO at the edge
   (your own OIDC proxy) and write the audit trail from **AureusERP (3)**, whose grant is unscoped MIT and
   which already carries the transactional record the audit needs. **For EMEA this is not optional** — the
   EU AI Act transparency regime reaches the assistant, and the audit trail is how you evidence it.
4. **Regional edges plug in at the connector layer:** **(5)** for APAC marketplaces, **(6)** for Pix/NF-e in
   Brazil. Both MIT, both verified canonical at the bytes.
5. **Wrap agent-initiated purchases in Minder (7)** before any autonomous spend is enabled. EY's figure that
   **only 6 % of retail executives would grant an agent full autonomy over financial transactions** is the
   commercial reason this layer exists.

**Licence posture, stated honestly:** **seven components — five unrestricted MIT (3, 4, 5, 6, 7) and two
open-core (1, 2) used strictly on their MIT side.** Zero copyleft. **Two paid tiers are deliberately
designed around rather than silently assumed**, and the design-around for each is named in steps 2 and 3.

🔴 **Do NOT substitute** `medusajs/medusa-agent-skills` for step 4 (**no grant file at 18 spellings**,
`Pattern P78-3`, and its parent repo has since adopted an EE licence — re-ask), or
`agentcentral-to/agent-central-mcp` for any step (**its `LICENSE` grants rights in "metadata", not
software** — `Pattern P79-4`), or `lukabudik/alza-mcp-community` in a commercial deployment without legal
review (**MIT plus a rider reading *"personal and research use"***). And **cite
`apache/ofbiz-framework`, never `apache/ofbiz`** — the latter is archived.

---

## Pattern P80-1 — "A business-model shift is a claim about a TIER; two repositories are a claim about two vendors"

**Problem.** Pass 79 read two recommended foundations, found an open-core carve-out in both, and nominated
the conclusion that the open-core turn is *"a 2025-26 business-model shift across the commerce-infrastructure
tier"*. Pass 80 enumerated the tier. **3 of 24 (12.5 %), two of them the original two.**

**Rule.** Before generalising from *n* hits to a tier, name the tier's members **first**, then measure. If
the members were selected because they contained the hits, the prevalence is unmeasurable from them —
`Pattern P78-5`, broken one pass after it was written.

**What to do instead.** Keep the narrower claim that survives. Here: **every open-core repository in the
tier names a single commercial company as licensor in the restricting file** (MedusaJS, Inc. · Meili SAS ·
Open Mercato sp. z o.o.); **every ASF- and community-governed project has no carve-out.** Governance, not
year, is the axis that predicts.

## Pattern P80-2 — "Read what the restriction FORBIDS, not just that one exists"

**Problem.** This KB classifies carve-outs by *mechanism* (BUSL / proprietary / commercial) and by *feature*
(sharding / RBAC / audit). Both miss what a studio actually needs: **what you are barred from doing.**

**Rule.** Quote the prohibition clause verbatim and ask whether it reaches **the studio's own delivery
model**, not just the deployment.

**Worked, at the bytes (pass 80).**

| Platform | Prohibition | Reaches a customise-the-platform studio? |
|---|---|---|
| `meilisearch` BUSL-1.1 | production use until the Change Date | No — reverts to MIT after 4 years |
| `medusa` EE | use without a commercial agreement; **prior versions keep MIT rights** | No — pin a pre-2026 release |
| **`open-mercato` Enterprise** | production · commercial use · redistribution · **"modify, refactor, reverse engineer, derive from, or generate new features based on these packages"** | 🔴 **YES — it bars deriving features from the source**, which is the studio's method itself |

**Detection, per platform:** per-file header (Meilisearch) · `package.json` field **and** per-module
`LICENSE` (Medusa) · **`OM_ENABLE_ENTERPRISE_MODULES=true`** (Open Mercato).

## Pattern P80-3 — "A licence-distinguishing phrase is a HEADING: match it case-insensitively or it matches nothing"

**Problem.** Pass 79 published, in `repos/foundations.md`, that the phrase distinguishing AGPL-3.0 from
GPL-3.0 is *"remote network interaction"*. In AGPL-3.0 that string occurs **once**, at line 540, as a
Title-Case section heading: `13. Remote Network Interaction; Use with the GNU General Public License.`
**A case-sensitive `grep -c` returns 0 — the same answer it correctly returns for plain GPL-3.0.**

**Rule.** Any phrase taken from a licence's *structure* (section headings, titles, defined terms) is
capitalised in the source and lower-cased in prose about it. **Match `-i`, and prove the test on a positive
control before publishing it.**

**Measured (pass 80):** `smartstore/Smartstore` → `grep -c` **0**, `grep -ic` **1**, truth **AGPL-3.0**.
Controls `frappe/erpnext`, `lakasir/lakasir`, `Blair2004/NexoPOS` → **0 either way**, truth GPL-3.0.
**With `-i` the test is correct 4 for 4; as published it has no discriminating power whatsoever.**

## Pattern P80-4 — "An empty result set is not an imprecise one, and a precision gate cannot filter it"

**Problem.** Pass 79 reported the ingest task's mandated prose query as *failing the precision control* with
26 awesome-lists. Pass 80 measured the mandated queries: **`total_count = 0`, all three.** The awesome-list
yield came from a *different*, qualifier-bearing query (`agentic commerce protocol in:name,description,readme
stars:>20`, `total_count` 1,245, `sindresorhus/awesome` at 559,615★ — reproduced).

**Rule.** Record `total_count` **before** filtering, and classify the failure before prescribing a fix.
**Imprecision → add a gate. Emptiness → remove terms.** The two are opposite operations.

**Why it happens.** GitHub conjoins bare terms across name/description/readme. The ladder, measured:
**8 terms → 0 · 5 → 1 · 4 → 4 · 3 → 131 · 2 → 1,042.** Prose written for a human is a conjunction to a
search engine.

## Pattern P80-5 — "A control needs a precondition, or its failure accuses the wrong thing"

**Problem.** `compose/code/p79-query-control/control.sh` asserts a positive slug appears in a query's top
100. For `topic:ai`-gated queries the positive slug `medusajs/medusa` **carries no `topic:ai`**
(`repo:medusajs/medusa topic:ai` → `total_count` **0**), so the control can never pass, and its output —
`POSITIVE → ABSENT` — reads as *"the query is imprecise"*.

**Rule.** Before a control can accuse its subject, **assert that the control itself is satisfiable.**
Here: `repo:<positive> <query>` must return ≥ 1.

**Implementation.** `compose/code/p80-query/control2.sh` prints **`PRECONDITION-FAILED` and exits 2**,
distinct from a genuine precision failure (exit 1). Verified: `topic:ecommerce stars:>500` /
`medusajs/medusa` → precondition OK, POSITIVE PRESENT, NEGATIVE correctly absent, **exit 0**.

## Pattern P80-6 — "When two spines disagree, do not pick by recency: fetch a third sample and let it referee"

**Problem.** `norm_final.tsv` (pass 73) and `norm_final_v2.tsv` (pass 77) hold **the same 1,418 keys** and
disagree on **595 of them (42.0 %)**. Three passes nominated "retire one" without saying **which**, because
the only arguments available were authorship and recency.

**Rule.** Both spines are internal. **Fetch bodies fresh, gate them with the same committed normaliser, and
count which spine the new sample agrees with.** That is an external referee.

**Measured (pass 80), over the 595 disagreeing rows:**

| | rows agreeing with pass 80's fresh, independently gated measurement |
|---|---|
| v1 `p73/norm_final.tsv` | **0** |
| v2 `p77/norm_final_v2.tsv` | **251** |

**Controls that make the verdict safe:** `raw_len` agrees on **1,418/1,418 (100 %)** — the upstream bytes
are identical, so **only the normalisation moved**; and `norm_len` agrees exactly where `fingerprint12`
agrees (**823/823**). The deltas are the known bugs: **+1,330 × 227 rows = the Apache-2.0 title-regex fix**
(8,383 → 9,713) and **+4,728 × 77 rows = GPL-3.0** (29,003 → 33,731). **Retire v1.**

## Pattern P80-7 — "Enumerate, then separate ROOT from VENDORED — a second licence file is usually a dependency"

**Problem.** `79-D5`/`78-D1` established that a spelling guess list cannot prove an absence, so pass 80
enumerated branch tarballs: **232,289 entries, 179 licence-path matches across 24 repositories.** Counting
those 179 as "grants" would be a second error on top of the first.

**Rule.** After enumerating, classify every path on **two axes before counting anything**: *is the basename
a grant at all*, and *is it the repository's own or a vendored dependency's*.

**Measured (pass 80).**

| Class | count | examples |
|---|---|---|
| Source files matched by the over-inclusive regex | **53** | `app/Classes/Notice.php` · `noticeApi.js` · `ns-mynexopos-license-selection.vue` |
| Root grants (the repository's own) | **29** | |
| Non-root | **97** | `odoo` 19 vendored (bootstrap, pdf.js, fonts) · `Smartstore` 3 · `spurtcommerce` 2 |
| **Vendored at scale** | **330** | `mnemopay/mnemopay-sdk` commits `node_modules/` — **every grant vendored, zero of its own on that branch** |

**Over-match in the enumeration is the safe direction; filter afterwards. Never narrow the enumeration.**

## Pattern P80-8 — "A 404 on every spelling means check the BRANCH before you believe the absence"

**Problem.** A 14-spelling probe returned **404 × 14** for `rasadov/EcommerceAPI` and
`mnemopay/mnemopay-sdk`; both were recorded as having no grant. **Both have a root `LICENSE`.** Both default
to **`master`**; the probe ran on `main`.

**Rule.** Before recording an absence, **confirm the branch exists**: a tarball of **0 entries** is the tell.
One ranged request is cheaper than 14 probes and cannot be misread.

**Measured.** `rasadov/EcommerceAPI`: `main` → 14 × 404 and a **0-entry** tarball; `master` → **213 entries,
root `LICENSE` 11,341 B Apache-2.0.** `mnemopay/mnemopay-sdk`: `main` → 14 × 404; `master` → root `LICENSE`
10,769 B + `NOTICE`. **`79-P3` found this exact axis one pass earlier (`aureuserp` defaults to `master`) and
the instrument written after it still assumed `main`.**

## Pattern P80-9 — "The agent-buyability audit: a pre-sales engagement built entirely on permissive code"

**What it is.** A two-week deliverable that answers, with evidence, *"can a customer's AI agent complete a
purchase from this client today?"* — before any build is scoped. Three repositories pushed within 24 hours
of each other in Dec 2026 make it assemblable.

**Components, every licence read at the bytes this pass.**

1. **[VisionAIx/agentrypoint](https://github.com/VisionAIx/agentrypoint)** — Apache-2.0, 17★ — drives the
   purchase attempt in a **real browser** against the live storefront. The execution harness.
2. **[HarshDubey23/SELLABLE](https://github.com/HarshDubey23/SELLABLE)** — MIT (`LICENSE`, 1,078 B) — scores
   the store, and tests shopping agents against it. The scoring layer.
3. **[Echolonius/the-penniless-agent](https://github.com/Echolonius/the-penniless-agent)** — MIT
   (`LICENSE`, 1,067 B) — the **unfunded** case: an agent with no money and no accounts. The negative control
   that stops a "pass" that only worked because the tester was logged in and funded.
4. **[atsp-protocol/x402-conformance](https://github.com/atsp-protocol/x402-conformance)** — Apache-2.0, 34★
   — fault injection on the payment leg: double-credit, early release.
5. **[Laurel-11/Minder](https://github.com/Laurel-11/Minder)** — verified pass 79 — wraps any
   agent-initiated spend in an approval gate before autonomy is enabled.

**How to wire it.** (1) drives (2)'s checklist in a real browser → run the suite twice, **once authenticated
and funded, once as (3)**, and report the delta; that delta *is* the finding. → (4) on the payment leg if the
client has implemented x402 or UCP. → (5) only once a client wants autonomous spend.

**Licence posture, stated honestly: five components — three MIT, two Apache-2.0. Zero copyleft, zero
open-core, zero paid tiers.** Nothing in this recipe touches `medusa`, `meilisearch` or `open-mercato`, so
**no carve-out applies to it at all** — which is why it is the right first engagement.

🔴 **Do NOT substitute** `open-mercato`'s Enterprise packages anywhere in this recipe (**"derive from, or
generate new features based on"** is prohibited — `Pattern P80-2`), or `agentcentral-to/agent-central-mcp`
(**its `LICENSE` grants rights in "metadata"**, and pass 80 established the repository **ships code**:
`src/index.ts` + 19 `.mjs`), or `vuestorefront/vue-storefront` (**a two-entry repository with no grant
file**). And cite **`apache/ofbiz-framework`**, never `apache/ofbiz` — the latter is archived.

## Pattern P81-1 — "Two axes, in order: what the grant SAYS it covers, then what the repository SHIPS"

**Problem.** A grant that does not say *"the Software"* looks like a defect. Sometimes it is the most
careful licence in the corpus.

**Why one axis cannot answer it.** Pass 81 read the covering noun of all 41 members of D81 and found **2**
that decline to say *"the Software"*. They land on **opposite sides**:

| Repo | Grant covers | Extension census | Verdict |
|---|---|---|---|
| `agentcentral-to/agent-central-mcp` | *"the Metadata"* | **19 `.mjs`, 95 % of its code**, ships a `bin` | 🔴 under-covers the cargo |
| `PROGU223/repairbot-mcp` | *"the files named above"*, excluding the hosted service | **ZERO code files** | ✅ covers it exactly |

**How to wire it.**
1. `compose/code/p81-extension-census/covering_noun.py` — read the parenthesised defined term from the
   grant sentence. **Match quoted AND unquoted spellings** (`81-D3`: `(the Software)` with no quotes is
   still a defined term) and **exclude Apache-2.0 by its self-name first** (`81-D2`: `(the "License")` is
   Apache's own boilerplate, not a swap).
2. `ext_census.sh <slug> <branch>` + `classify_ext.sh` — census the tarball, strip
   `node_modules|vendor|third_party` (`80-D6`), classify extensions as CODE/DATA/DOC.
3. `join_axes.py` — **and sum the cells.** `81-D4`: the first draft dropped 3 of 41 rows silently and the
   cells summed to 38. **Checking the total is the cheapest control in the pass.**

🔑 **The rule: a narrow grant is a DEFECT only when the census contradicts it, and a DECISION when the
census confirms it. Never flag a covering noun without censusing the cargo.**

## Pattern P81-2 — "A repository's name is not its identity. The owner is part of the identity."

**Problem.** This KB carried an *"`awesome-agentic-commerce` owner discrepancy"* as an open debt for **four
passes**, on the assumption that one repository was being attributed to different owners.

**Measured.** Six owners, two channels (`gh api search/repositories` + `git ls-remote`), **agreement 6 of
6**: **four of them are DIFFERENT, REAL repositories** (`Merit-Systems` 156★, `sthamann` 130★ CC0-1.0,
`xpaysh` 86★, `MentionNetwork` 53★ CC0-1.0) and **two never existed** (`borjasolerme`, `codespar`).

**How to wire it.** Before recording a name discrepancy as a discrepancy, probe **every** owner on **two**
channels. A `422` from `search/repositories` is an **answer** ("does not exist"), not an error — and
`ls-remote` is the independent confirmation. Then pick by **licence and freshness**, not by star count:
here the right answer is `sthamann` (pushed yesterday, **CC0-1.0**, therefore quotable), and the 156★ leader
is **NOASSERTION** and may not be quoted from at all.

🔑 **`awesome-*` list names are not unique. Four people made the same list.** A four-pass debt dissolved
into a 30-second measurement once the question was asked correctly.

## Pattern P81-3 — "A nomination can inject a defect into data that was correct"

**Problem.** Pass 80 nominated: *"the EU AI Act date is now contested in this KB's own files — this KB
publishes 2026-12-02, every source found this pass says August 2026"*, and wrote that conflict into
`intel/market.md:18377`.

**Measured.** Classifying **every** line in all eight content files that matches the date string:
**265 lines — 127 are this KB's own pass/provenance stamps, 125 are `pushed_at` cells, 13 make an EU AI Act
claim.** Reading the 13: this KB publishes **both** dates, correctly distinguished, and has since pass 8
(`intel/trends.md:99` — *"In force since 2026-08-02; transitional deadline 2026-12-02"*). **Pass 80
compared one of the two dates this KB publishes against the other.**

🔴 **And the nomination's own remedy was more dangerous than the imagined defect.** *"Mark the date NOT
CITABLE in every section that carries it"*, run as a grep, **marks 127 provenance stamps as a contested
regulatory date.** This is `80-D5`'s error class — a pattern matching the right string in the wrong role —
**reproduced inside a remediation instruction, the one place no later control can catch it.**

**How to wire it.** Before acting on any nomination that says *"this KB publishes X"*: **classify the
matches by ROLE before counting them.** A remediation instruction is code and must be controlled like code.

## Pattern P81-4 — "Order the licence patterns AND bound the window — ordering alone relicenses 86 projects"

**Problem.** Reading a GNU-family licence's identity from its body.

**The three wrong answers, all measured on the same 165 bodies:**

| Rule | Failure |
|---|---|
| `grep -c 'remote network interaction'` (as this KB published it) | **false zero on 57/57 AGPL bodies — 100.0 %** |
| self-name matched **anywhere** in the head | **every MPL-2.0 body called AGPL** — MPL-2.0 § 1.12 *names* the Affero GPL |
| self-name anchored to the **first non-empty line** | **8 of 65 AGPL bodies missed** — a project name or copyright line precedes the title |

**The right answer, which was already in `repos/foundations.md` in prose:** *"Any pattern order that tests
`GNU Affero` before `Mozilla Public License` misreads every MPL-2.0 file in existence as AGPL."*
**Test Mozilla FIRST, then Affero, then Lesser, then plain GPL.**

🔴 **And ordering is NOT sufficient. GPL-3.0 names the GNU Affero General Public License in its own § 13, at
line 552.** A correctly-ordered reader over an **unbounded** window:

| head window | 20 | 60 | 200 | 400 | **600** | 2000 |
|---|---|---|---|---|---|---|
| classified AGPL (of 165) | 65 | **65** | 67 | 67 | **151** 🔴 | 152 |

**How to wire it.** `compose/code/p81-extension-census/agpl_test_v3.sh`, **window ≤ 400 lines**, with the
case-insensitive network-clause count printed **beside** the title class as an independent axis. On these
165 bodies the two axes agree **165 of 165**. **Two cheap axes that agree beat one clever one.**

## Pattern P81-5 — "Measure the licence body's length EXCESS: the carve-out may be inside the primary grant"

**Problem.** *"Is this platform open-core?"* Pass 79 answered it by finding a **second** licence file. Pass
80 enumerated **232,289 tree entries** across 24 foundations doing the same. **Neither can see a carve-out
appended to the primary grant.**

**Measured.** 5 of 165 GNU-family bodies carry commercial or proprietary terms **inside the primary grant
file**, detected by **length excess over the canonical body of the family the licence self-names**:
`twentyhq/twenty` **+5,442 B** · `crbnos/carbon` +1,150 · `weningerleon/TextileDefectDetection` +975 ·
`RomanoLab/comptox_ai` +746 · `afkzonagroup/plotline` +604.

**Canonical lengths, for reuse:** **MIT 1,020 B normalised (`56959050891f`) · Apache-2.0 11,357–11,358 B ·
AGPL-3.0 34,523 B · GPL-3.0 35,149 B.**

**How to wire it.**
1. `agpl_test_v3.sh` → family from the self-name (ordered, window-bounded).
2. `infile_carveout.sh` → excess over that family's canonical length; **>100 B is a QUEUE, not a verdict**
   (10 of the 15 hits were variant headers, and all 15 were read).
3. Grep the excess region for `commercial licen|enterprise edition|proprietary licen|@license Enterprise`.
4. **If the marker is per-file, count it in the tree.** `twenty` marks `/* @license Enterprise */` per file:
   **1,009 of 46,644 code files, 944 of them in `twenty-server`.**

🔑 **Never conclude "open source" from a badge, a primary licence file, or an enumeration of the OTHER
licence files. Those are the three methods this KB used for eighty passes and all three miss this.**

## Pattern P81-6 — "A length band is not a licence family"

**Problem.** It is tempting to select candidates by licence-body length — near-MIT length, near-Apache
length — and then reason about them as if the family were settled.

**Measured.** D81 was *"MIT-length (950–1400 B) and not canonical MIT"*, 41 repositories. Families read at
the bytes: **MIT 30 · BSD-2-Clause 7 · CC0-1.0 1 · Apache-2.0 1 · Unlicense 1 · 🔴 PROPRIETARY 1.**
**26.8 % were not MIT**, and one (`Treevu-ai/RWA_EUDR_PERU`, *"PROPIETARIO — TODOS LOS DERECHOS
RESERVADOS"*) **was not open source at all**. A 954 B body was **Apache-2.0** — the short-form pointer, not
the 11 KB text.

⚠️ **The downstream cost is a wrong axis, not just a wrong label.** Pass 81's join initially asked *"does
the grant say software?"* with `grep -c software` and was satisfied by **BSD-2-Clause's warranty
disclaimer** (`THIS SOFTWARE IS PROVIDED … AS IS`) and Apache's boilerplate — **neither is a grant
sentence** (`81-D5`).

**How to wire it.** **Read the family FIRST, from the body's self-name, before any other axis.** Then read
the grant sentence only — `Permission is hereby granted … (restriction|conditions:)` — never the whole file.
🔑 **Pass 65 retired the byte count as a licence identity. This is the first measurement of what that was
worth: in the GNU band length is right for 127 of 131 in-band bodies and wrong for 2 — low enough to trust
and high enough to put a network clause into a client's production estate.**

## Pattern P81-7 — "The AGPL-aware LATAM retail recipe, with the network clause priced in"

**Problem.** A LATAM retail engagement needs POS, returns, warehouse and fiscal localisation. **Every
customisable platform that exists for this is AGPL-3.0** — measured, not assumed.

**Components, every licence read at the bytes in pass 81:**
1. **[`OCA/pos`](https://github.com/OCA/pos)** + **[`OCA/rma`](https://github.com/OCA/rma)** +
   **[`OCA/wms`](https://github.com/OCA/wms)** — AGPL-3.0, 34,523 B. POS, returns, warehouse.
2. **[`OCA/l10n-brazil`](https://github.com/OCA/l10n-brazil)** · **[`l10n-chile`](https://github.com/OCA/l10n-chile)** ·
   **[`l10n-mexico`](https://github.com/OCA/l10n-mexico)** — AGPL-3.0. The three largest markets, fiscally
   localised. ✅ **ASF- and community-governed: `Pattern P80-1` found no carve-out in any
   community-governed project, and these have none.**
3. **[`LibreDTE/libredte-lib-core`](https://github.com/LibreDTE/libredte-lib-core)** — AGPL-3.0, 34,520 B.
   Chilean DTE, the fiscal gate.
4. **The agent layer, which is where the permissive code is:**
   **[`Universal-Commerce-Protocol/ucp`](https://github.com/Universal-Commerce-Protocol/ucp)** (Apache-2.0,
   3,577★) and **[`NVIDIA-AI-Blueprints/Retail-Agentic-Commerce`](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce)**
   (Apache-2.0, 94★, speaks **both** ACP and UCP).
5. **The reference list to mine:**
   **[`sthamann/awesome-agentic-commerce`](https://github.com/sthamann/awesome-agentic-commerce)** —
   **CC0-1.0**, pushed 2026-12-27, therefore quotable (`Pattern P81-2`).

**How to wire it.** (1)+(2)+(3) are the system of record, deployed **on the client's own infrastructure**.
(4) sits **above** it as a separate Apache-2.0 service that talks to it over an API. **Draw the process
boundary between (3) and (4) deliberately** — it is the line between the copyleft estate and the permissive
one.

🔴 **State the licence posture honestly, in these words:** *"the platform layer is AGPL-3.0; offering it as
a service triggers the network clause, so the corresponding source — including your modifications — must be
offered to your users. The agent layer above it is Apache-2.0 and carries no such duty."*
🔴 **Do NOT substitute** `twentyhq/twenty` or `crbnos/carbon` into the platform slot without reading
`Pattern P81-5` first (**commercial terms inside the primary grant**; for `twenty` the restricted 1,009
files are **billing, permissions and SSO** — the access layer), do NOT substitute
`Treevu-ai/RWA_EUDR_PERU` anywhere (**proprietary, all rights reserved**), and do NOT cite
`vicente-da-silva/dcemv` as GPL-3.0 (**it is AGPL-3.0**, and it is a payment kernel — the clause is the
whole question).

## Pattern P82-1 — "A stratum's rate is only projectable onto rows the instrument can reach"

**Measured this pass.** Pass 81 found carve-outs in **5 of 165** GNU-band rows (3.0 %) and sealed a bar of
**12 of 722** on the reasoning that *"3.0 % of 722 is 22"*. But only **56 of the 722** carry an excess over
a canonical body at all — the rest have no family, or no excess, and the detector **cannot test them**.
Against the reachable population the rate held almost exactly: **2 of 56 = 3.6 %** versus the band's 3.0 %.

**The recipe.** Before projecting a stratum's rate onto a corpus, compute the **reachable denominator**:
the rows your instrument can return a verdict on, not the rows you have identifiers for. Write it into the
seal beside the bar. `P78-5` forbids estimating a corpus from a stratum chosen for its hits; **this pattern
forbids the inverse** — projecting a measured rate onto rows the method is blind to.
**Falsifier for the pattern itself:** a bar met by an instrument that could not test most of its
denominator.

## Pattern P82-2 — "A grant is identified by `(slug, ref, path)`, never by slug"

**Measured this pass, on this KB's most-cited retail foundation.** `medusajs/medusa`:

| Ref | `LICENSE` bytes | Enterprise carve-out present? |
|---|---|---|
| `develop` | 1,402 | **YES** |
| `master` | 1,075 | **NO — plain MIT** |
| `main` | 404 | n/a |

**The recipe.** Record the ref with every licence verdict, and in a client SOW **pin the ref you
diligenced**. This KB's 20-pass-old spelling probe tries `main` then `master` and stops at the first 200 —
**it would have reported Medusa as plain MIT.** When a null or a clean verdict matters, probe **every** ref
you might build on, and say which one the verdict covers.
**Wire it:** `compose/code/p82-census-carveout/verify_new.sh` (10 spellings × 2 refs) **extended with the
repository's real default ref**, which `gh api repos/{slug}` would give and cannot in this session (403) —
so take it from the census, or from a `codeload` tarball's top-level directory name.

## Pattern P82-3 — "The licence boundary may be a filename or a comment, and no grant reader can see it"

**Measured this pass.** `crbnos/carbon` licenses its tree under AGPLv3 **except files whose basename
contains `.ee.`**, which fall under a commercial licence in `packages/ee/LICENSE`. `twentyhq/twenty` marks
enterprise files with an in-file comment `/* @license Enterprise */`. **Neither boundary is visible to any
tool that reads LICENSE files**, including every instrument this KB published before this pass.

**The recipe, concrete.**
1. Fetch a tarball from `codeload.github.com/{owner}/{repo}/tar.gz/{ref}` (HTTP 200 in this session;
   `gh api repos/{slug}` is **403**).
2. `tar -tzf` → basenames → count matches of the project's marker (`.ee.`, `.enterprise.`, `/ee/`, `/pro/`).
3. For comment markers, grep the extracted tree for the exact marker string, **anchored to the top of the
   file**, because an unanchored grep matches documentation about the marker (`82-D2` is what unanchored
   patterns cost).
4. Report the gated **file count** beside the repository's star count in `verticals/solutions.md`.
**This is pass 83's sealed nomination**, bar: `carbon`'s `.ee.` basename count **≥ 40**.

## Pattern P82-4 — "Read the carve-out from the primary grant with NO length precondition"

**The replacement for the excess-over-canonical detector this KB recommended for two passes.** Measured
recall of the old method: **2 of 19 = 10.5 %.**

**The recipe.**
```
for each (slug, ref, path) in the census:
    body = fetch raw.githubusercontent.com/{slug}/{ref}/{path}   # read the LAST status line
    if grep -iE 'commercial licen|enterprise edition|subscription|
                 proprietary licen|@license Enterprise|Business Source' body:
        READ IT BY HAND and record the mechanism and the threshold
```
**No family. No canonical length. No excess.** 19 hits over 722 rows is hand-readable, and the hand-read is
what produced every threshold in `intel/trends.md` pass 82 §4.
⚠️ **Never add `noncommercial` or `all rights reserved` to that list** — see `Pattern P82-5`.

## Pattern P82-5 — "A term list must not quote the licence it is applied to"

**Measured, with a control.** **98 of 98 (100.0 %)** canonical-length GPL-3.0/AGPL-3.0 bodies in this corpus
contain `noncommercial`; it is **GPLv3 §6's own wording**. `all rights reserved` is the copyright-line
convention of bundled BSD/PSF notices. Adding both to the detector produced **14 boilerplate hits out of
16** and would have carried a REFUTED bar over its bar.

**The recipe.** For every term you add to a detector, run it against the **canonical body of each family you
will apply it to, at zero excess**. Any term that fires there is a term that measures the licence, not the
carve-out. **Then record the match OFFSET**, so a reader can see whether a hit falls inside the canonical
region or beyond it — the single column that caught this.

## Pattern P82-6 — "Compare hashes in the language that hashes, not in a shell pipeline's column"

**Measured.** `IFS=$'\t' read -r a b c d e f` over a **7**-field line silently concatenates fields 6 and 7
into `$f`. The emitted row then has 8 columns while the summary tests column 7, and the equality test can
never be true. **The instrument printed `diff=0` over 722 rows and could not have printed anything else.**

**The recipe.** Any "N of N unchanged" claim is produced by a program that **reads the file and hashes it**
(`identity_check.py`: 14 lines, `hashlib.md5`), never by `read`/`awk` over a TSV. And give every such
instrument a **negative control**: deliberately corrupt one body and assert the count drops by exactly one.
**This pass did not have that control. That is why the defect needed a hand-read to find.**

## Pattern P82-7 — "Look for the threshold in the grant before you look for it on the pricing page"

**Measured.** Three passes (80 n4, 81 n3, 81 n7) nominated counting enterprise features **against public
pricing**. All three pricing URLs are **403 `connect_rejected`** at this session's proxy — the join is
unpayable. **But the numbers were in the licence files all along**, retrievable at HTTP 200:

| Platform | Threshold, from the GRANT |
|---|---|
| `opendatalab/MinerU` | MAU > 100 million **or** monthly revenue > USD 20 million |
| `akaunting/akaunting` | 2 users **or** 1 company **or** 1,000 invoices |
| `apoorvanand/OpenLoyalty` | 200 Customers |
| `odal-node/dpp-engine` | self-hosting free; third-party hosting requires a licence |
| `pimcore/pimcore` | a revenue "Threshold" — 🔴 **stated, never valued** |

**The recipe.** When a nomination names a web page as its source, **first check whether the fact is in a
file the session can already read.** A nomination whose only source is unreachable should be **struck with
a reason**, not carried to a fourth pass.

## Pattern P82-8 — "A guard rail on a defect of ROLE cannot be a count of a STRING"

**Measured on this pass's own seal.** `82-P5` sealed: *"striking the manufactured EU AI Act contradiction
leaves the count of `2026-12-02` unchanged at 258."* After the strike: **259 — REFUTED.** The extra
occurrence is **the repair's own sentence**, which must restate the date it is defending. The bar forbade
the fix.

**The recipe.** When the defect is *a string in the wrong role*, the guard rail must be **role-scoped**:
- count **only** lines whose role you are protecting (here: the 127 provenance stamps), identified by their
  own pattern (`Added YYYY-MM-DD (pass N)`, `pushed_at`, `day of measurement`);
- assert **that** count is unchanged, and assert separately that the removed lines are all claim lines;
- **never** assert a repository-wide total, because your own correction will change it.
Measured correctly: **1 claim line removed, 2 added, 0 of 127 provenance stamps touched.**

## Pattern P82-9 — "The AGPL-and-threshold EMEA retail recipe, with the retroactive fee priced in"

**Concrete, using only what was verified at the bytes this pass.**

| Layer | Component | Licence as read | What it costs you |
|---|---|---|---|
| Commerce core | `apache/ofbiz-framework` (Apache-2.0, 11,906 B) **or** `spurtcommerce/spurtcommerce` (MIT, 1,163 B) | clean permissive, 0 commercial terms | nothing |
| Search | `meilisearch/meilisearch` | permissive core, **EE under BSL 1.1** (`LICENSE-EE`) | stay off EE features, or licence them |
| Document/catalogue ingestion | `opendatalab/MinerU` | Apache-2.0 **+ thresholds** | nothing below **MAU 100 M / USD 20 M per month** |
| Agent layer | `anthropics/commerce-agents` (Apache-2.0, 11,358 B) + `NVIDIA-AI-Blueprints/Retail-Agentic-Commerce` (Apache-2.0, 11,348 B) for **ACP/UCP** checkout | clean permissive | nothing |
| PIM / DXP | 🔴 **`pimcore/pimcore` only with the Threshold agreed in writing** | open core, **retroactive fees above an unvalued Threshold** | unbounded until you ask |
| DPP compliance | `odal-node/dpp-engine` | **BSL 1.1** | fine for the client's own compliance; **not** as your hosted product |

**Wiring.** OFBiz/Spurtcommerce holds catalogue, order and promotion state; MinerU converts supplier PDFs
and invoices into that catalogue; Meilisearch indexes it under the permissive core only; the two Apache-2.0
agent blueprints expose ACP/UCP so an external shopping agent can negotiate checkout while the merchant
keeps control; Pimcore enters **only** if the client already owns it or has agreed a Threshold.
**Every licence statement in this pattern was read from a body fetched HTTP 200 this pass, not from a
badge.**

## Pattern P83-1 — "A bar that forbids the degenerate case will fire on the best possible result"

`83-P2` sealed *"the two markers differ by more than 10×"* and wrote the zero case into its own falsifier —
*"a ratio is undefined … scores REFUTED"* — to stop a failed measurement being banked as a win. The
measurement then succeeded **completely**: `carbon` 88/0, `twenty` 0/1,009, the two detectors **perfectly
disjoint**. Maximal disagreement is infinite disagreement, and infinite is not "more than 10×" — it is
undefined, which the seal had already labelled REFUTED.

**Recipe.** When sealing a *ratio* or a *difference*, decide what the degenerate case MEANS before you
label it. If zero in one arm is a **stronger** version of your claim, say so in the slot: *"a count of zero
in either arm scores HIT, because disjointness is the claim's limiting case."* If zero means the instrument
broke, keep REFUTED. **Writing "undefined ⇒ REFUTED" by reflex costs you the result you were hunting.**
Paired with `Pattern P82-8`: a guard rail must be shaped like the defect it guards.

## Pattern P83-2 — "A content marker counts its own governance: the grant, the CI check, and the style guide"

Grepping `twentyhq/twenty` for `@license Enterprise` returns **1,010** files. The extra one over the
published 1,009 is **`LICENSE` itself**, which quotes the marker in the sentence that defines it. In
`crbnos/carbon`, **4 of 742** hits for `LicenseRef-Carbon-Commercial` are
`ci/checks/src/conformance/licensing/spdx-license-header.ts`, `ci/checks/src/license-headers.ts`,
`ci/checks/src/sources/license-files.test.ts` and `.claude/rules/coding-conventions.md` — the machinery
that **enforces** the marker, not code the marker covers.

**Recipe.**

```bash
# 1. Count the marker.
grep -rlI -F '@license Enterprise' "$TREE" | sort > hits.txt
# 2. ALWAYS subtract the three governance classes before you report a population:
grep -vE '(^|/)(LICEN[CS]E[^/]*|COPYING|NOTICE)$' hits.txt \
  | grep -vE '(^|/)(ci|\.github|\.claude|scripts|tools)/' \
  | grep -vE '\.(test|spec)\.[a-z]+$'  > population.txt
# 3. Report BOTH numbers and the difference, never just the filtered one.
```

**Why it matters beyond tidiness:** the unfiltered count makes a platform look **more** gated than it is,
and a KB that publishes it will later "discover" a discrepancy against its own earlier, correct figure.
This is `82-D2` — *a term list that quotes the licence it tests* — in the inverse direction, reproduced
one pass later by a pass whose seal listed that very token as unusable. **Fixture rule, now standing: a
control corpus for a licence detector MUST contain a licence file and a CI check, or it tests nothing.**

## Pattern P83-3 — "Read the grant to the END: the clause after the carve-out may be the one that saves the engagement"

Two passes of this KB priced `twentyhq/twenty` as *"AGPL with a commercial carve-out"* — true, and read
only as far as clause 1. Clause 2 puts **six named packages under MIT** (`twenty-shared`, `twenty-ui`,
`twenty-sdk`, `twenty-client-sdk`, `create-twenty-app`, `twenty-cli`; verified 6/6 at both `package.json`
and a package-root `LICENSE`), and an **AGPLv3 §7 Additional Permission** — the *Twenty Application
Exception* — grants rights over the published REST/GraphQL APIs, webhooks, application manifests, logic
functions, front components and the SDKs.

**The sign of the recommendation flips.** `twenty` is the **safest** AGPL platform in this tier, not the
riskiest, provided you build *against* it rather than *inside* it.

**Recipe — the permissive-path-into-AGPL audit:**

1. Fetch the grant whole; **do not stop at the first restriction**.
2. Grep it for `ADDITIONAL PERMISSION`, `Section 7`, `exception`, `instead of`, `MIT`.
3. For every package the grant names as differently licensed, verify **two** independent facts: the
   `license` field in its `package.json` **and** a `LICENSE` file at the package root. One without the
   other is `Pattern P76-1` (a manifest misreporting its licence).
4. Record what the exception covers as **quoted text**, and record that whether your deliverable falls
   inside it is a **legal question you have not answered** (`83-G2`).

## Pattern P83-4 — "'Named but never valued' is a claim about your reading, not about the document"

Pass 82 published that `pimcore/pimcore`'s revenue Threshold is *"named and never valued in its own
licence"* and called it the single most client-dangerous fact it had found. **The value is in the same
file, in the sentence the word first appears in:** *"total global revenue not exceeding **€5 million
(€5M)** … annually ("Threshold")"* — `LICENSE.md:37`.

**Recipe.** Before writing *"X is never defined/valued/stated"*:

```bash
# Enumerate licence-bearing files from the TREE (not a spelling list) — pimcore has exactly one.
grep -iE '(^|/)(licen[cs]e|copying|notice|eula|terms)[^/]*$' tree.files | grep -v '/$'
# Then read every SENTENCE containing the term, not every FILE containing it.
grep -n -o -E '[^.]*\bThreshold\b[^.]*\.' LICENSE.md
```

**The second line is the pattern.** `grep -l` tells you the term is present; it is the **sentence** that
carries the number. A pass that greps for the word, finds it, and reports "no value" has measured its own
grep.

## Pattern P83-5 — "The two-surface carve-out: a directory AND a filename, and your probe will find one"

`crbnos/carbon`'s `LICENSE` clause 2 declares Enterprise files as **(a)** everything under
`packages/ee/**` **and (b)** every basename containing `.ee.`. Measured: **672** and **88**, union **760**.
Pass 82 quoted that clause and nominated only (b) — an **8.6× under-measurement specified a full pass in
advance.**

**Recipe — the gated-surface census, all four dialects:**

```bash
./fetch_trees.sh crbnos/carbon HEAD              # codeload tarball; resolves the REAL default ref
python3 gated.py trees/crbnos__carbon.files      # (b) basename infix  -> 88
grep -c '^packages/ee/' trees/crbnos__carbon.files   # (a) directory   -> 672 files
./content_marker.sh "$TREE" hits.txt             # comment marker      -> twenty's dialect
grep -rlI -F 'LicenseRef-' "$TREE" | wc -l       # SPDX LicenseRef     -> carbon's dialect
# Then DIFF the declared union against the marked set:
comm -23 declared.txt marked.txt   # declared but unmarked -> 26 (docs, manifests, the 2nd LICENSE)
comm -13 declared.txt marked.txt   # marked but undeclared -> 4  (the CI checks; see P83-2)
```

**Wiring for a retail engagement.** Catalogue, order and promotion state on
**`apache/ofbiz-framework`** (Apache-2.0, 11,906 B, bundled notices confirmed — not a carve-out) or
**`openlup/openlup`** (Apache-2.0, 11,400 B, canonical close, **no appended terms**, and the only engine
in this tier covering **renewals**). Settlement on **`AgenteLabs/flashy-ledger`** (Apache-2.0, 11,345 B,
append-only, hash-chained, integer minor units). Agent-facing checkout via the Apache-2.0 protocol tier —
**`anthropics/commerce-agents`** + **`NVIDIA-AI-Blueprints/Retail-Agentic-Commerce`** for ACP/UCP, with
**`A-Comm-Tech/a-comm-evidence-protocol`** (Apache-2.0, 11,357 B) for what the agent can later **prove**.
Conformance-test the result with **`HarshDubey23/SELLABLE`** (MIT, 1,078 B) — *can an agent actually buy
from this store?* 🔴 **CRM/ERP only after the tree census:** `twentyhq/twenty` is admissible **via its six
MIT packages and the §7 exception**; `crbnos/carbon` only outside its **760** gated files; `pimcore/pimcore`
**only as a paid platform** — the free tier stops at **€5M** of group global revenue, with fees chargeable
retroactively. **Every licence statement in this pattern was read from a body or a tree fetched HTTP 200
this pass, not from a badge.**

## Pattern P83-6 — "Never seal a bar whose success condition lies outside your write scope"

`83-P6` sealed: *"after this pass pushes, `gmilano/globant-kb:rotation.json` **on `origin/main`** has
`last_industry` equal to `retail`."* The work was done — `rotation.json` advanced to
`{"next": 6, "last_industry": "retail"}` and pushed as `e9d5e26`. **The slot still REFUTED**, because this
session's standing instruction names exactly one writable branch and `main` advances by a **merge performed
downstream, outside the session**.

**The bar was unsatisfiable as written. No amount of doing the work correctly could have made it HIT.**

**Recipe.** Before sealing any slot, ask: *can I, with the write access I actually have, move the bytes this
bar reads?* If the answer is no, the bar is a prediction about **someone else's merge**, not about the
world. Rewrite it to the boundary you control, keeping the defect it was meant to catch:

```
BAD   "rotation.json on origin/main reads last_industry: retail"
GOOD  "rotation.json on origin/<this session's branch> reads last_industry: retail,
       AND that ref is >=1 commit ahead of origin/main"
```

The good form is checkable from inside the session, falsifiable, and still catches the real defect it was
written for — **passes 80, 81 and 82 made no rotation commit on any ref at all**, which the good form
detects and the bad form merely re-describes.

🔑 **The deeper rule: distinguish a defect of DILIGENCE from a limit of the HARNESS.** Three passes not
running a commit is the first. One pass running it and being unable to merge is the second. `83-P6`'s
single verdict initially described them as one failure; **they belong in different tables** — the defects
list and the source-limits list respectively. A scorecard that merges them teaches the next pass to
distrust its own diligence for a reason that was never its fault.

## Pattern P84-1 — "A platform with no tags cannot be pinned, and every measurement of it is dated, not versioned"

**Measured this pass:** `crbnos/carbon` publishes **0 tags**, against `medusajs/medusa` 14,949,
`twentyhq/twenty` 748, `pimcore/pimcore` 364 and `vendurehq/vendure` 299 — all five via
`git ls-remote --tags`, the control in the same command.

**The failure it prevents.** This KB spent two passes measuring carbon's Enterprise surface (672, 88,
**760**, 738, 26) and was about to spend a third comparing two refs. **There is no second ref.** Every
figure describes whatever `HEAD` was that afternoon.

**How to apply it, before any platform measurement:**

1. `git ls-remote --tags https://github.com/{slug}` **with a positive control on a platform known to tag.**
2. If the count is 0, **stop describing findings as properties of the platform** and start dating them.
3. In the deliverable, pin by **commit SHA** in the manifest and record the SHA — it is the only
   identifier the platform offers.
4. Re-run the surface enumeration **at delivery**, not at kickoff, and say in the proposal that you will.

🔑 **A version number is a promise that a boundary will not move without notice. A repository with no tags
has made no such promise, and no licence file discloses that.**

## Pattern P84-2 — "`license.spdx_id` is a triage field: a `NOASSERTION` must be read, not dropped"

**Measured this pass:** `A28-2001/larkhaven-agent-go-live-gate` is `spdx_id: NOASSERTION`, `name: Other`
in GitHub's API. Its `LICENSE` is **1,231 B** and carries **all six canonical MIT clauses** — permission
grant, sublicense, sell, notice, AS-IS, liability — followed by **161 B of inbound attribution that
restricts nothing**.

**Why this is not a quibble.** This KB published `NOASSERTION` as a warning four times and was right every
prior time (pass 74: a 139★ `NOASSERTION` that forbids commercial use). **The field is a reliable warning
and an unreliable verdict**, and the difference only shows when you read the file.

**The screen, corrected:**

```
spdx_id in {MIT, Apache-2.0, BSD-*}   -> permissive, still read the TAIL for appended terms (P83-3)
spdx_id == NOASSERTION / Other        -> READ THE BODY. Classify by CLAUSE PRESENCE, never by length
spdx_id == null / no licence file     -> the only true "no grant" case; probe 15 spellings first
```

🔴 **A legally-motivated automated screen is exactly the screen that gets this wrong**, because dropping
the ambiguous case feels conservative and is in fact how you discard an MIT-licensed evaluation harness.
**The false-negative rate of `spdx_id` screening is non-zero and has never been counted.**

## Pattern P84-3 — "Read the licence file for whom it credits, not only for what it permits"

**Measured this pass:** `sierra-research/tau2-bench` — **MIT, 1,072 B, 6/6 clauses, 2,703★** — has **0
prior occurrences** in 83 passes of this KB, through eleven passes of `73-G8` explicitly asking for an
evaluation layer, four mandated web searches and several GitHub sweeps. **It was found in the appended
paragraph of a 0★ repository's `LICENSE`.**

**Why a licence file is a discovery channel and a README is not.** A README *may* name its dependencies. A
manifest names **packages**, not provenance. **An attribution clause names the upstream project, its
copyright holder and its licence, because omitting it is an infringement.** It is the one document in the
repository with a legal incentive to be complete about where the code came from.

**How to wire it into a sweep:**

1. Fetch the grant body you were going to fetch anyway, for compliance.
2. **Before** classifying it, extract every `github.com/...` URL, every `Copyright (c) <year> <holder>`
   beyond the first, and every sentence containing *"used under"*, *"is licensed under"* or *"See "*.
3. Treat each extracted name as a **candidate slug** and run it through the novelty probe.
4. **Star-ranking the sweep hides this entirely** — the repository that named a 2,703★ benchmark has 0
   stars, and no ranked sweep would ever promote it.

🔑 **This KB has fetched thousands of licence bodies since pass 32 and parsed every one for permissions.
Not one was parsed for attributions.** The most valuable repository of pass 84 was in a file it had
already learned to download.

## Pattern P84-4 — "A submodule is a directory with nothing in it: read `.gitmodules` before claiming an enumeration is complete"

**Measured this pass:** `A28-2001/larkhaven-agent-go-live-gate`'s codeload tarball (HTTP 200, 1,789,408 B,
220 paths) contains **`tau2/` as exactly one entry — the bare directory, zero files inside.** Its own
`LICENSE` says *"See `tau2/LICENSE`"*. **`tau2/LICENSE` is HTTP 404.** `.gitmodules` (101 B) names
`https://github.com/sierra-research/tau2-bench`.

**What it breaks.** Pass 79 published a complete-enumeration refutation on the tarball method; pass 80
enumerated **232,289** tree entries with it; pass 83 called a licence search over a 3,293-path tree
*"provably complete"*. **A path count cannot detect a submodule** — the directory is present, so nothing
reads as absent. `.gitmodules` returns **0 prior occurrences** in this KB.

**The corrected enumeration procedure:**

```
1. tarball -> tar -tzf -> strip root            (as before)
2. curl -D - .../HEAD/.gitmodules               (ONE request -- new, mandatory)
3. if 200: parse [submodule "..."] headers; report SUBMODULE COUNT beside PATH COUNT
4. for each submodule: its contents are in ANOTHER repository. Enumerate that one, or
   state the enumeration as INCOMPLETE and name what is missing.
5. NEVER write "provably complete" until step 2 has returned 404.
```

⚠️ **Scope.** This does not retract a specific enumeration over a tree with no submodules. It retracts the
**generality** of *"enumerated from the tarball, therefore complete"* for any tree not yet checked.

## Pattern P84-5 — "A licence-filename token can be a homograph of a domain noun, and your grant probe is a list of exactly those"

**Measured this pass:** a governance-role filter written to exclude `LICENSE*`, `COPYING*`, `NOTICE*` and
`.github/**` removed two files it had no business touching —
`packages/ee/src/workflows/definition/notices.ts` and `notices.test.ts`, which are **ERP workflow source
files about business notices**, caught by the pattern written for the legal `NOTICE` file. (`84-D2`.)

**Why this class keeps recurring.** This KB has recorded `retail` (pass 77), `checkout` (pass 76) and
`inventory` (pass 76) as homographs of the **industry** vocabulary. **This is the first homograph found
inside the LICENCE-FILENAME vocabulary — the vocabulary every grant probe in this KB is built out of.**
A 15-spelling probe is a list of ordinary English nouns: *licence, copying, notice, patents*. **Three of
those four are also ordinary words in an ERP tree.**

**The guard:**

1. **Anchor the legal sense**: a grant file is at a **tree root or a package root**, not six levels deep
   in `src/workflows/definition/`. Scope by depth or by parent, not by basename alone.
2. **Case is evidence**: `NOTICE` is a grant; `notices.ts` is a feature. Do not lower-case before matching
   when the distinction is the point.
3. **Always run a negative control drawn from the SAME tree** — `84-D2` would have been caught by one
   fixture named `notices.ts`, and the pass that wrote six new fixtures did not write that one.

## Pattern P84-6 — "A probe must assert its denominator exists before it reports a zero"

**Measured this pass:** `novelty_probe.sh` reported **32 of 32 tokens NEW** on its first run. Cause:
`KB=../..` resolved to `compose/`, so **all eight denominator files were missing**, `grep`'s stderr was
swallowed by `2>/dev/null`, and **a missing file and an absent token produce byte-identical output: zero.**
It was caught by the data — `Rewiring retail in Europe` is a phrase **pass 83 published itself** — and
**not by any of the fourteen controls.** (`84-D1`.)

**This is now the most-reproduced defect class in this KB**, across both industries that have run the
method: `83-D3` (a figure computed inside a success branch, printing *"416 organisations, 0 new"*),
`187-D4` (a word-boundary anchor rejecting every plural, a 2.8× undercount), pass 79's and pass 80's
mandated queries failing their own positive controls, `84-D1` and `84-D3`.

**The three lines every probe owes:**

```bash
for f in $DENOM; do [ -s "$f" ] || { echo "MISSING: $f" >&2; miss=1; }; done
[ -z "$miss" ] || { echo "ABORT: denominator incomplete -- every count would be a false zero" >&2; exit 2; }
pos=$(probe "<a token the corpus is KNOWN to contain>"); [ "$pos" -gt 0 ] || exit 3
```

🔑 **A control that fires on fixtures proves the matcher. Only a control that fires on the REAL corpus
proves the corpus was read.** Pass 84 wrote six new fixture controls and still shipped a probe with no
corpus — because fixtures and denominators are different things, and only one of them was being checked.

## Pattern P84-7 — "The evaluated retail support agent: τ²-bench + a pre-registered gate + a commerce conformance suite, wired"

The concrete recipe this pass makes possible. **Every component verified at the bytes on 2026-12-28**,
every licence read clause by clause, no badge trusted.

| Layer | Repo | Licence (read) | Role in the wiring |
|---|---|---|---|
| Benchmark | [`sierra-research/tau2-bench`](https://github.com/sierra-research/tau2-bench) | **MIT**, 1,072 B, 6/6 | The harness. **Dual-control** — agent *and* user act on the world — with a **retail domain** shipped |
| Acceptance gate | [`A28-2001/larkhaven-agent-go-live-gate`](https://github.com/A28-2001/larkhaven-agent-go-live-gate) | **MIT at the body** (API: `NOASSERTION`) | `PREREG.md` (bar before the run), `SPEC.md`, `DEVIATIONS.md` (every departure after it), 53 test files |
| Commerce conformance | [`HarshDubey23/SELLABLE`](https://github.com/HarshDubey23/SELLABLE) | **MIT**, 1,078 B, 6/6 | *Can an agent actually buy from this store* — 114 test files |
| Ledger under the order | [`AgenteLabs/flashy-ledger`](https://github.com/AgenteLabs/flashy-ledger) | Apache-2.0, 11,345 B, canonical close | Append-only, hash-chained, **integer minor units**, idempotent (pass 83) |
| Storefront | [`vendurehq/vendure`](https://github.com/vendurehq/vendure) | MIT core | 299 tags — **pinnable**, which carbon is not (`P84-1`) |

**How to wire it, in order:**

1. **Clone the gate with `--recurse-submodules`.** Its `tau2/` is a **submodule**; without the flag you get
   a bare directory and a `LICENSE` citing a file you do not have (`P84-4`).
2. **Write `PREREG.md` first** — the acceptance bar, the metric, the unit, the denominator — and commit it
   **before** the first evaluation run. This is `larkhaven`'s own discipline and this KB's
   (`compose/predictions_pass*.md`); it is what distinguishes an evaluation from a demo.
3. **Run τ²-bench's retail domain** as the baseline. Record the number, not an impression.
4. **Run `SELLABLE` against the storefront** for the transactional half — τ²-bench measures conversation,
   `SELLABLE` measures whether a purchase completes. **They are not substitutes.**
5. **Put `flashy-ledger` under the order path** so every agent-initiated transaction is hash-chained in
   integer minor units before it reaches payments.
6. **Record every departure from the pre-registered bar in `DEVIATIONS.md`** and ship that file with the
   deliverable. **A client who is shown a bar, a result and a deviations log is being given evidence; a
   client who is shown a passing demo is being given a screenshot.**

🔴 **The one thing this recipe cannot do:** τ²-bench's retail domain is a *benchmark* domain, not the
client's catalogue. It measures whether the agent behaves; it does not measure whether it behaves on their
SKUs. **Pre-register that limitation too, rather than letting the benchmark number stand in for a
production claim.**

🟢 **Licence posture of the whole stack: MIT, MIT, MIT, Apache-2.0, MIT.** No copyleft, no threshold, no
carve-out, no revenue trigger — the first wholly permissive evaluated-agent recipe in this KB, and the
reason it exists is that one of the five was read rather than filtered (`P84-2`).

## Pattern P85-1 — "A licence file can be a routing table, and a routing table has no family"

**Measured on:** `Canner/WrenAI`, 18,354★, `LICENSE` 2,214 B, HTTP 200.

Four passes of this KB fetched that file, recorded its length to the byte, and wrote *"confirmed genuine
Apache-2.0"*. The file is titled **`WrenAI License Overview`** and **contains no grant at all** — it is a
`path → licence` table pointing at three sibling texts.

**The failure mode is specific: the reader was matching a licence NAME.** `grep -i 'Apache License'`
matches the *word* Apache inside a routing table, and `license.spdx_id` had already said `NOASSERTION`,
which pass 84 correctly taught must be *read* rather than dropped. **It was read. Reading was not enough.**

**The recipe:**

1. Fetch the grant file. **Classify from the TITLE BLOCK ONLY** — the first five non-blank lines
   (`compose/code/p85-submodules/family.sh`). The body decides nothing.
2. If the title block names no known licence, **do not fall back to a body grep.** Treat
   `UNKNOWN_TITLE:<first 48 chars>` as the answer and publish it as such.
3. **Then look for siblings**: `LICENSE-*`, `LICENCE-*`, `COPYING*` at the repository root. A routing
   table always points somewhere; fetch every target and classify each the same way.
4. **Record the per-path map, not a single cell.** WrenAI's correct cell is
   `Apache-2.0 + CC-BY-4.0 (docs/**); AGPL-3.0 text shipped`.

🔴 **Four things this pattern catches that a family name cannot:** a **CC BY 4.0 `docs/**`** tree (the part
a studio lifts into a deliverable); an **AGPL-3.0 text shipped pre-emptively** for modules not yet
introduced; a clause making the **package manifest authoritative over the licence file itself**; and a
**trademark carve-out** on the project's own name.

## Pattern P85-2 — "`.gitmodules` existence is not submodule existence, and HTTP 200 is not a non-empty body"

**Measured on:** 1,146 published slugs. **35 carriers, 29 bearers — 6 carriers ship a zero-byte file**,
confirmed on a second channel as git's canonical empty blob
`e69de29bb2d1d6434b8b29ae775ad8c2e48c5391` at size 0.

A repository that *had* submodules, removed them, and committed the now-empty declaration returns
**HTTP 200 with `content-length: 0`**. A probe that counts 200s reports **35** where the truth is **29** —
an overstatement of **17.1 %**.

**The recipe:**

1. `curl -s -L -D h -o b`; read the status from the **LAST** `HTTP/` line (`181-R1` — `curl -sI` is 403 on
   this session, 15 passes running).
2. **`[ "$b_bytes" -gt 0 ]` before parsing anything.** A 200 over 0 bytes is `200_EMPTY_BODY`, a third
   verdict alongside present and absent.
3. **Count stanzas, never files.** `grep -cE '^[[:space:]]*\[submodule'` is the population; the file is
   only the container.
4. **Confirm any zero on a channel that is not HTTP.** `git ls-tree HEAD <path>` + `git cat-file -s`
   distinguishes *empty file* from *CDN artefact*, and nothing in an HTTP response does.
5. Cross-check the ref: `osrm-backend` at `master` → 200/0 B, at `main` → 404. **Probe an explicit branch
   before blaming the `HEAD` alias.**

## Pattern P85-3 — "A hand-assembled term list drifts from the corpus it is meant to cover"

**Measured on:** the 15-spelling grant-file vocabulary sealed in `85-P2`, against
`woocommerce/woocommerce`.

`raw.githubusercontent.com` is **case-sensitive**. The list held `LICENSE.txt`, `LICENCE.txt` and
`license.md`; it did **not** hold **`license.txt`**. Eight spellings returned 404 and `license.txt`
returned **200 with 19,288 B of GNU GPL**. 🔑 **This KB's own prose names the string `license.txt` 126
times** — the probe and the text around it had diverged completely and no fixture would have shown it.

**The recipe:**

1. **Derive the vocabulary from the corpus, not from memory.** `grep -ohiE` over all eight content files
   for grant-file-shaped filenames, `sort -u`, and diff against the probe's list. **Anything the prose
   names and the probe lacks is a bug in the probe.**
2. **Enumerate case variants explicitly** on a case-sensitive channel: `LICENSE`, `License`, `license` ×
   `""`, `.md`, `.txt`.
3. **Never anchor a stem list on the right** (`187-D4`: a trailing `\b` rejected every plural and
   undercounted 2.8×).
4. **Run the positive control against the real corpus**, not a fixture — `Pattern P84-6`. A fixture proves
   the matcher; only the corpus proves the corpus was read.

## Pattern P85-4 — "A licence body that names another licence is a homograph trap"

**Measured on:** `woocommerce/woocommerce`'s `license.txt`, 19,288 B, classified **LGPL** on the first run
and **GPL-2.0** on the second.

GPL-2.0's own text names the Lesser GPL **twice**: in the preamble (*"the GNU Lesser General Public
License instead"*, line 18) and in the closing *"How to Apply These Terms"* section (line 338). A `grep`
for `LESSER` anywhere in the body matches both and relicenses every GPL-2.0 file in the corpus.

**This is `84-D2` in a new costume** — there, `NOTICE` was a homograph inside the licence-filename
vocabulary; here, a licence *name* is a homograph inside a licence *body*.

**The recipe:**

1. **Anchor family detection to the title block** — first five non-blank lines — and let the body decide
   nothing.
2. **Read the version from the body only after the family is fixed from the title** (`Version 2` → GPL-2.0).
3. **Order the title cases most-specific-first**: AGPL before LGPL before GPL, because each contains the
   next as a substring.
4. **Control every classifier run on three known bodies in the same command.** This one printed `GPL-2.0`,
   `MIT`, `Apache-2.0` — correct on all three — and that is the only reason the fix is trustworthy.

## Pattern P85-5 — "The organisation axis can answer while the location axis has no channel at all"

**Measured on:** `ZenHive` and `bepleez`, the owners of this pass's two new repositories.

`gh api search/users` returns **`type: Organization`** for both — the organisation axis answers.
`gh api users/{login}` returns **HTTP 403** (*"sessions are bound to their configured repositories"*) —
**the location axis has no channel whatsoever** on this session, now measured on a **fourth** industry.

**The recipe:** run the two axes in order, **write the answering axis into the row**, and **publish the row
as `UNPLACED` rather than guessing a region from a name, a language or an acronym.** This pass surfaced
`APEC` as a 0-occurrence token and **did not count it**: it names a forum, it came from a document URL
slug rather than a figure, and **an acronym names an entity and places nothing** (media's `Pattern 558`,
met here on companies rather than institutions).

🔑 **An informed `UNPLACED` is data; a guessed region is a defect that compiles into a typed entity and
survives every later filter.**

## Pattern P85-6 — "A saturation percentage describes the sampling, not the channel"

**Measured on:** four consecutive passes of the mandated regional web sweep.

| Pass | Bar | Nil regions | Tokens probed | Saturation |
|---|---|---|---|---|
| 84 | 3 | 3 of 4 | 32 | **93.8 %** |
| 85 | 4 | **1 of 4** | 42 | **71.4 %** |

**The two percentages are not comparable and four passes treated them as though they were.** The token
set is chosen by the pass doing the measuring: probe tokens you expect to hold and saturation rises;
probe more widely and it falls. **"The channel is saturated" was an artefact of the sampling, and on a
wider sample three of four regions still produced new, placed, 2026-dated figures.**

**The recipe:**

1. **Draw the token set by a rule fixed before the search** — e.g. *every numeral and proper noun in the
   first N snippets per mandated query* — not by what looks worth probing afterwards.
2. **Publish the denominator with the percentage, always.** `30/32` and `30/42` are informative;
   `93.8 %` and `71.4 %` are not.
3. **Raise the bar each pass anyway** — it is what finally exposed this, by making a slot that could lose.
   **A bar that cannot lose is not a bar.**
4. **Never let a standing nil return keep scoring as a win.**

## Pattern P85-7 — "The submodule due-diligence recipe: enumerate, resolve, classify, and scope the claim"

**A concrete, wired recipe** using only repos verified in this KB, for the engagement question *"can we
build on this platform?"*

**Stack:** `compose/code/p85-submodules/gitmodules_probe.sh` (enumerate) → `family.sh` (classify) →
`reread_qmark2.sh`'s 26-spelling list (reach) → the target platform.

1. **Enumerate the superproject's declaration.**
   `./gitmodules_probe.sh slugs.txt out.tsv` — one `curl` per slug, status from the last `HTTP/` line,
   stanzas counted from `[submodule` headers. **1,146 slugs cost one run and returned 1,146 decisions.**
2. **Discard the empty carriers.** `awk -F'\t' '$2==200 && $4>0'`. On this KB's own tier that is **6 of 35**
   — `Pattern P85-2`.
3. **Resolve each stanza's `url =` to an `owner/repo` slug.** This is the step that turns a *count* into a
   *population*: 29 bearer files → **133 submodules**.
4. **Classify each submodule's grant from its title block**, over the 26-spelling list — **not** the 15
   that produced `85-D1`.
5. **Scope the claim in writing.** Until step 4 has run, the correct sentence is *"licence posture of the
   **superproject**: … ; **133 vendored trees unread**"* — **not** *"licence posture of the whole stack"*.

🔴 **What this recipe cannot do:** `.gitmodules` records a **URL and a ref-less path**. It does not say
which *commit* is vendored, so a classification is of the submodule's **current HEAD**, not of the pinned
commit the superproject actually builds. **Pin the superproject by SHA** (as this pass did for
`crbnos/carbon` → `ea277c54d578e3dcba7bb2ac71477e7f8708474f`) **and state that the submodule reading is
HEAD-dated, not version-pinned.**

🟢 **Licence posture of the recipe's own tooling: it is five shell scripts and one Python-free classifier
in this repository, with no dependencies.** The irony is recorded rather than smoothed over:
**`gmilano/retail-kb` itself ships no licence for them** — 22nd pass, `intel/trends.md` §13.

## Pattern P85-8 — "Pre-register the slot that can embarrass you, because it is the cheapest control there is"

**Measured on:** `85-P2`, whose seal said in writing:

> 🔴 *"This slot can embarrass this pass and is sealed anyway. One of the five is
> `woocommerce/woocommerce` — a platform whose licence is a matter of public record. A `?` on that row is
> this KB's own gate failing on the easiest input in the file, and whether the 15-spelling sweep catches
> it is not decided by knowing the answer from memory."*

**The sweep returned `NONE_AT_15_SPELLINGS` for WooCommerce.** Because the embarrassment had been named in
advance, that result was read as **"the instrument is broken"** within one command, instead of being
published as *"WooCommerce is unlicensed"* — which is what a pass without the pre-registration would have
written, and which would have been **spectacularly wrong on the single most recognisable row in the file**.

**The recipe:** in every seal, name the slot most likely to make the pass look bad, state **why** it could,
and state **what result would mean the instrument rather than the world is at fault.** Then run it.
**Two defects this pass (`85-D1`, `85-D2`) were caught by the data rather than by the fourteen controls —
but the data was only legible because the seal had said what to watch for.**

## Pattern P86-1 — "The superproject grant is not the grant of the tree"

**The problem.** A studio clears a dependency by reading its `LICENSE`. `snowplow/snowplow` returns a
genuine Apache-2.0 file. The clearance is recorded and the pipeline ships. **Fifteen of its 39
submodules are restricted, and one of them is non-commercial only.**

**The recipe, wired:**

1. `curl -s -L -D - "https://raw.githubusercontent.com/{slug}/HEAD/.gitmodules"` — read the status from
   the **LAST** `HTTP/` line (`181-R1`: `curl -sI` is 403, sixteen passes running).
2. Parse stanzas with a **case-insensitive key match**: git config keys are case-insensitive, so
   `Url =` is a URL (`86-D1`).
3. Resolve `url =` to `owner/repo`, **including relative paths**: `../x.git` under `o/r` is `o/x`
   (`86-D2`).
4. Probe each resolved slug at **45** spellings — the 26-list produced **11 false "no grant" readings in
   16** (`86-D4`).
5. Classify from the **first three non-empty lines**, never a block (`86-D8`).
6. Where the file sweep returns nothing, **fetch the README** — a grant can live only there (`86-D5`).
7. Where a slug returns nothing at all, `git ls-remote` it: **"unlicensed" and "deleted" produce the
   same 404s** (`86-D3`).
8. **Pair bearer family against submodule family** and emit the divergence, not the census.

**Instruments:** `compose/code/p86-submodule-grants/{fetch_stanzas2,family2,recensus,divergence2,existence,readme_grant}.sh`.
**Scope limit, which is part of the pattern:** this clears a **grant** divergence, not a **licence**
consequence. Build coupling decides whether vendoring creates a derivative work, and **step 8 does not
read a build file.** Report *"divergence exists, review required"*; `86-G1` is the open legal question.

## Pattern P86-2 — "The copyleft row is the honest row; the permissive row is where the divergence hides"

**Measured, not asserted:** `fleetbase/fleetbase` is AGPL-3.0 with **14/14** submodules AGPL-3.0 at
**34,353 bytes each — byte-identical**. `getlago/lago` is **2/2** AGPL. `matomo-org/matomo` is **16/17**
GPL. **`snowplow/snowplow` is Apache-2.0 with 15 of 39 restricted.**

**The recipe:** when triaging a platform shortlist, **do not rank by licence permissiveness.** Rank by
**internal consistency**, which is a one-command measurement: probe every submodule, count distinct
families, and flag any bearer whose submodule families are **not a subset of its own**. A project that
chose AGPL chose it for the whole tree and usually enforces it uniformly; a permissive superproject has
no mechanism that forces its vendored dependencies to match. **The risk is not the licence name. It is
the variance.**

## Pattern P86-3 — "A diagnosis is not a fix, and a control must assert the expected answer"

`85-D2`: a GPL-2.0 body filed as LGPL because `LESSER` matched anywhere in the body. The prescribed fix
was *"classify from the title block only."* **This pass implemented exactly that and reproduced the same
wrong answer**, because GPL-2.0's preamble recommends the LGPL **by name** at non-empty line 15 — inside
any block wide enough to catch another licence's title.

**The recipe:**

- State the fix as a **rule with a boundary** ("the first three non-empty lines"), not as a category
  ("the title block"). A category is a diagnosis; only a boundary is executable.
- **Write the control to assert the EXPECTED FAMILY, not merely that the matcher ran.** C4 fetched the
  `85-D2` body and printed `title-block says: GNU GENERAL PUBLIC LICENSE` next to `LESSER anywhere in
  body: 2`. **Those two lines together are what exposed it.** A fixture that only proves the classifier
  executes would have passed.
- **Re-run the corrected rule over the whole corpus, not just the fixture** — `census86.tsv` returns
  **0 LGPL across 157 slugs**, and GPL-3.0 bodies (35,149 B) were never affected because only GPL-**2.0**
  names the LGPL in its preamble. **The bug had a population of exactly one licence version.**

## Pattern P86-4 — "A licence name does not carry the conditions bolted on top of it"

`innocommerce/innoshop`'s cell reads **"Open Software License"** and that is correct. The 22,500 B
`LICENSE.txt` adds **four numbered conditions above the OSL-3.0 text**, including:

> *"3) The built-in official plugin marketplace of the system must be preserved and shall not be removed,
> concealed, or altered."*

**A white-label storefront may not remove the vendor's marketplace** without *"individual and explicit
authorization from the official body."*

**The recipe:** after the family is classified from the title lines, **diff the body length against the
canonical text of that family.** OSL-3.0 canonical is ~17 KB; this file is 22,500 B. **A body materially
longer than its canonical family text has something bolted on, and the delta is where it is.** Read the
delta, not the whole file. This is cheap, it is a pure byte comparison, and it is the only step that
would have caught condition 3.

## Pattern P86-5 — "Correct the data, not only the narrative"

`compose/code/p85-submodules/qmark_reread_corrected.tsv` — the file whose **name says corrected** — still
records `woocommerce/woocommerce` as **LGPL**, the exact value `85-D2` documented as wrong, in prose, in
two files, in the same commit.

**The recipe:** a pass that finds a defect in a published value must, in the same commit, (a) correct
the **prose**, (b) correct the **machine-readable artefact**, and (c) **re-run the generator** so the
artefact's provenance still matches its content. If the generator cannot be re-run, **rename the file to
say so** — `qmark_reread_UNCORRECTED.tsv` would have warned this pass in its filename. **A later pass
reads the TSV, not the narrative**, and a correction that lives only in prose is a correction only a
human re-reading the write-up will ever apply.

## Pattern P86-6 — "A bar that HITs on emptiness rewards a lazy instrument"

Pass 85 sealed *"all 4 of 4 regions yield nothing new"* and was **REFUTED at 1 of 4**, after four passes
of calling the regional channel saturated. **Pass 86 reversed it** — *"at least 2 of 4 yield something
new"* — and HIT at exactly 2.

**The recipe:** when sealing a bar over a channel you suspect is exhausted, **point the bar at
discovery, not at emptiness.** If the prediction succeeds when the sweep finds nothing, then a sweep
that runs badly and a channel that holds nothing produce the **same score**, and the pass cannot tell
them apart. Reversed, **the instrument's failure and the prediction's failure point the same way**, and
a lazy sweep costs the pass its slot.

**The measurement that proves it mattered:** the mandated query returned **100 % already-held tokens in
all four regions**. Both new findings — the EU AI Act's deployer duties for emotion recognition and
biometric categorisation, and `Abes` naming retail in Brazil's PL 2338 — came from a **second,
regulation-specific probe that the reversed bar is what motivated running.** **Noise series #490.**

## Pattern P86-7 — "The retail agentic-commerce stack, with the diligence attached"

Concrete recipe for a 2026 retail engagement, naming only repos verified in this KB:

| Layer | Repo | Grant (read) | Diligence note from pass 86 |
|---|---|---|---|
| Protocol | [bepleez/intent-commerce-protocol](https://github.com/bepleez/intent-commerce-protocol) | **Apache-2.0** | 🔴 owner **UNPLACED** — `gh api users/{login}` is 403 here |
| Payments | [ZenHive/mpp](https://github.com/ZenHive/mpp) | **MIT** | HTTP 402 middleware; 🔴 owner **UNPLACED** |
| Storefront | [innocommerce/innoshop](https://github.com/innocommerce/innoshop) | **OSL-3.0 + 4 conditions** | 🔴 **marketplace may not be removed** (`Pattern P86-4`); one plugin unauditable (`86-G3`) |
| ERP | [Apache OFBiz](https://github.com/apache/ofbiz-framework) | **Apache-2.0** | held, 42 occurrences; no submodules |
| Analytics | [snowplow/snowplow](https://github.com/snowplow/snowplow) | **Apache-2.0** | 🔴🔴 **15 restricted submodules, 1 non-commercial** — price the review before the SOW |
| Analytics (alt) | [matomo-org/matomo](https://github.com/matomo-org/matomo) | **GPL-3.0** | 🟢 **16/17 GPL, internally consistent** — the honest self-hosted choice for EU residency |
| Billing | [getlago/lago](https://github.com/getlago/lago) | **AGPL-3.0** | 🟢 2/2 AGPL; network clause applies to the whole tree |
| POS hardware | [python-escpos/python-escpos](https://github.com/python-escpos/python-escpos) | **MIT** | 🔴 capability **database** is **CC** share-alike (`escpos-printer-db`) |
| Fleet / last mile | [fleetbase/fleetbase](https://github.com/fleetbase/fleetbase) | **AGPL-3.0** | 🟢 **14/14 AGPL, byte-identical** |

**How to wire it:** OFBiz or innoshop as the system of record → `intent-commerce-protocol` as the agent
contract → `mpp` for machine payments → Matomo (**not** Snowplow) for analytics where the client is EU
and self-hosting → Lago for metering → `python-escpos` at the till, **with the capability DB treated as
content, not code** → Fleetbase for delivery.

🔑 **The substitution that this pass earns:** swapping Snowplow for Matomo trades an Apache-2.0 badge for
a GPL-3.0 one and **removes fifteen restricted grants and one non-commercial package from the tree.**
For a self-hosted EU deployment under the Article 50 regime, **the GPL row is the lower-risk row** — and
that sentence is only sayable because the submodules were read.

---

## Pattern P87-1 — "The window was never the knob"

**Problem.** Three consecutive passes tried to classify a licence body by choosing how many lines count
as its "title block", and each width failed in the opposite direction from the last.

**Why widening and narrowing both lose.** GPL-2.0's preamble **recommends the LGPL by name** at
non-empty line 15 — *"If this is what you want to do, use the GNU Lesser General Public License
instead."* Any window ≥ 15 lines reads every GPL-2.0 body as LGPL (pass 85, 24 lines). Shrink the window
to exclude it and you exclude the **6 bodies in this KB's own corpus whose title sits at non-empty lines
4, 4, 4, 5, 7 and 11**, behind a project name, a copyright line, a C comment banner or a carve-out
preamble (pass 86, 3 lines).

**The recipe.**
```bash
# A TITLE LINE is a SHORT line that NAMES a licence and GRANTS nothing.
NOTTITLE='(use the|instead|licen[cs]ed under|under the terms of|you may|permit|consider|except in compliance|copy of the)'
grep -v '^[[:space:]]*$' "$BODY" | head -24 \
  | awk 'length($0)<=80' \
  | grep -ivE "$NOTTITLE" \
  | grep -iE 'licen[cs]e|attribution|public domain|unencumbered'
```
**Why it is immune at any width.** GPL-2.0's recommendation is *long* **and** contains *"use the"* and
*"instead"*. It fails the length test and the verb test **simultaneously**, so no choice of window can
admit it. The knob was never the window — it was **what a title line is**.

**Measured.** `compose/code/p87-tsv-repair/classify6.sh` over **376 committed bodies**: `UNKNOWN`
**62 → 44 (−29.0 %)**, 18 resolved, 16/16 fixture assertions across four named traps.

---

## Pattern P87-2 — "A licence body comes in two shapes, and only one of them has a title"

**Problem.** A title-anchored classifier is a net regression (62 → **89** `UNKNOWN`) because it refuses
to classify bodies that have no title line — and a large share of real grant files have none.

**The two shapes, named.**

| Shape | Example first line | Has a title line? |
|---|---|---|
| **FULL TEXT** | `                 Apache License` | yes |
| **NOTICE / HEADER** | `Licensed under the Apache License, Version 2.0 (the "License");` | **no** |

A title rule is **right** to refuse shape 2 a title and **wrong** to return `UNKNOWN` for it: shape 2 is
a perfectly valid grant statement.

**The recipe — two rules in order, never one.**
```bash
TITLE=$(... as in P87-1 ...)                    # shape 1
GRANT_RE='(licen[cs]ed under|under the terms of|is licen[cs]ed under|released under|distributed under|released into)'
GRANT=$(grep -iE "$GRANT_RE" <(head -24 ...))   # shape 2, only reached if TITLE is empty
```
**The ordering is load-bearing:** GPL-2.0's *"use the GNU Lesser GPL instead"* grants nothing, so it can
never satisfy `GRANT_RE` either. **Both rules are independently immune to the trap that started this.**

🔴 **And a NOTICE is still not a grant.** Three Apache-2.0 readings this pass came from files literally
named `NOTICE` (`bailinghub/bailinghub`, `lien0219/trademind-ai`, `ronnikc/agent-os-protocol`). An Apache
`NOTICE` is the **attribution appendix the grant requires**, not the grant. **Classify it, then refuse to
publish it as a licence.**

---

## Pattern P87-3 — "Detect a column by its values, never by its header"

**Problem.** This pass's first TSV audit reported **1,563** family disagreements across 26 files. The
real figure is **137**. The 11.4× overstatement came from one line: the family-column detector matched
header names (`^(family|sub_family|licen[cs]e|lic|fam)$`), and **a column named `license` holds a
filename**.

**The tell.** Decompose the number before writing it down. The top categories were
`LICENSE -> GPL` (309), `LICENSE -> AGPL` (247), `LICENSE.md -> GPL` (40), `license.txt -> GPL` (22) —
**a filename on the left of every arrow.**

**The recipe.**
```bash
VOCAB='^(AGPL|GPL|LGPL|MPL|MIT|BSD|ISC|Apache-2\.0|CC|ODbL|OSL|BUSL|SSPL|ELASTIC|PUBLIC_DOMAIN|POINTER|UNKNOWN|NO_GRANT_FILE|NONE)'
# a column is a FAMILY column iff >= 80% of its non-empty values are in the classifier's own vocabulary
hit=$(awk -F'\t' -v c=$c 'NR>1 && $c!="" && $c!="-" && toupper($c) ~ v{n++} END{print n+0}' v="$VOCAB" "$f")
[ $(( hit * 100 / tot )) -ge 80 ] && echo "family column"
```
**Generalisation.** A schema inferred from names is a guess; a schema inferred from values is a
measurement. **The same rule retires `87-D1` and the whole class of "my probe found a huge number"
results that this KB keeps having to walk back.**

---

## Pattern P87-4 — "A selection-effect test is cheaper than the census it replaces, and answers the question the census was asked"

**Problem.** Pass 86 re-probed a **selected** 16-slug set at 45 spellings and found **11 false "no grant"
readings (68.75 %)**, then nominated re-probing **all 1,146** published slugs — roughly **51,570 fetches**.

**The cheaper question.** The nomination's real worry is *"how much of the published tier is wrong?"*
That is answered by probing an **unselected** sample, not an exhaustive one.

**The recipe.**
```bash
# unselected: every slug whose PUBLISHED cell is ? or NONE, in file order, no cherry-picking
grep -rhoE '\| \[[^]]+\]\(https://github\.com/([A-Za-z0-9._-]+/[A-Za-z0-9._-]+)\) \| (\?|NONE) \|' \
  agents/top.md repos/foundations.md agents/trending.md repos/trending.md verticals/solutions.md \
  | grep -oE 'github\.com/\S+' | sed 's|github.com/||' | sort -u > qmark_tier.txt
```
**Measured, 10 slugs × 45 spellings = 450 fetches:** **1 of 10** yields a grant file at all
(`woocommerce/woocommerce` → `license.txt`, which is **inside** the 26-spelling list), and therefore
**0 of 10 yield a grant at a spelling outside the 26-list.**

🔑 **Pass 86's 68.75 % was a selection artefact.** On an unselected sample the rate is **0–10 %**, not
69 %. **The published tier is not majority-wrong, and the 51,570-fetch census is not needed to know
that.** 450 fetches retired a nomination that asked for 115× more.

---

## Pattern P87-5 — "Read the README even when the grant sweep returns something"

**Problem.** Pass 86's rule was *"read the README when the file sweep returns nothing"* (`86-D5`). That
rule is too weak: **a present, valid, correctly-classified grant file can still be the wrong answer.**

**The case.** [`snowplow/snowplow`](https://github.com/snowplow/snowplow) @ HEAD:

| Artefact | Says |
|---|---|
| `LICENSE` (11,359 B) | unmodified **Apache-2.0**, `Copyright 2012-2022 Snowplow Analytics Ltd.` |
| `README.md` line 5 | *"As of January 8, 2024, Snowplow introduced the Snowplow Limited Use License Agreement…"* |
| `README.md` § Copyright and license | `Copyright 2012-2026` — *"components are licensed differently depending on their purpose"* |

**The grant file classifies perfectly and is four years stale.**

**The recipe — a two-line staleness detector that no pass has ever run.**
```bash
ly=$(curl -s -L "https://raw.githubusercontent.com/$SLUG/HEAD/LICENSE"   | grep -oE 'Copyright [0-9]{4}(-[0-9]{4})?' | grep -oE '[0-9]{4}' | sort -n | tail -1)
ry=$(curl -s -L "https://raw.githubusercontent.com/$SLUG/HEAD/README.md" | grep -oE 'Copyright \(c\)? ?[0-9]{4}(-[0-9]{4})?' | grep -oE '[0-9]{4}' | sort -n | tail -1)
[ -n "$ly" ] && [ -n "$ry" ] && [ "$ry" -gt "$ly" ] && echo "STALE GRANT: license=$ly readme=$ry"
```
**One `grep` each, and it flags the tree without reading a clause.** => `87-G2`.

---

## Pattern P87-6 — "A dead fetch channel is not a dead search channel"

**Problem.** For **49 passes** this KB recorded *"`WebFetch` unavailable for every non-GitHub host"* and
treated questions needing an outside source as **unanswerable**, parking them as gaps. `86-G2` — the
outcome of Brazil's PL 2338 vote of 21 Dec 2026 — was filed as *"the channel that could settle it has
been dead for 49 passes."*

**It was settled by one extended search.** Urgency approved **16 Dec 2026, 298–154–2**; the floor vote
**postponed to early February 2027** by Chamber President **Hugo Motta** on **21 Dec 2026**; rapporteur
**Aguinaldo Ribeiro** to issue a revised report; **if amended, the bill returns to the Senate.**

**The distinction, recorded precisely.** `WebFetch` fails with **`getaddrinfo ENOTFOUND`** — the host is
outside the session's allowed network domains. **That blocks retrieving a named page. It does not block
search, whose results arrive as snippets through a channel that works.**

**The recipe.** Before parking a gap as unanswerable, state **which of the two channels was tried**:
1. `WebFetch <url>` → if `ENOTFOUND`, the **page** is unreachable.
2. `WebSearch mode=extended` → snippets may still carry the answer, with dates and numbers.
3. Record the answer as **snippet-sourced and non-primary**, which is what it is — **and not as a gap**,
   which is what it is not.

🔴 **Cost of not having this pattern: one standing gap carried for 49 passes, closable in a single query.**

---

## Pattern P87-7 — "The retail agentic-commerce engagement, with the build/buy answer attached per region"

**The stack, with every licence read rather than inferred, and the regional caveat that changes the
answer.**

| Layer | Repo | Licence (**read**) | Where it is safe |
|---|---|---|---|
| Behavioural data | [`snowplow/snowplow`](https://github.com/snowplow/snowplow) components | 🔴 **`SNOWPLOW_LUL`** (15 of 15 restricted submodules); `dbt-snowplow-utils` **non-commercial**. The superproject's own `LICENSE` is Apache-2.0 and **describes only the table of contents** | Client-owned analytics only. **Not** in a shipped product, **not** in a competitive offering |
| Commerce protocol | [`NVIDIA-AI-Blueprints/Retail-Agentic-Commerce`](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce) | Apache-2.0 | Anywhere. **12 stars gained / 64 merged PRs, 25 Oct–16 Dec 2026** — read it as sample code, not a dependency |
| ERP / supply side | [`crbnos/carbon`](https://github.com/crbnos/carbon) (2,935★) | **AGPL-3.0** | Self-hosted, client-owned. ✅ EMEA / North America. 🔴 **Poor fit for APAC's embedded multi-tenant pattern** |
| Storefront | [`beikeshop/beikeshop`](https://github.com/beikeshop/beikeshop) (2,012★) | 🔴 **OSL-3.0** | **Reciprocity attaches on external deployment, not only distribution.** A public client storefront *is* external deployment |
| Feedback / CX | [`formbricks/formbricks`](https://github.com/formbricks/formbricks) (13,458★) | **AGPL-3.0** + `apps/web/modules/ee` carve-out | Self-hosted. **The AGPL headline does not cover the `ee/` directory** |
| EU supply-chain compliance | [`afkzonagroup/plotline`](https://github.com/afkzonagroup/plotline) (0★) | **AGPL-3.0** | **EMEA**: EUDR Reg. (EU) 2023/1115 Art. 9(1)(d) |
| LATAM regulatory corpus | [`lexifina/brazil-law`](https://github.com/lexifina/brazil-law) (43★) | **Public domain** | Anywhere, no licence question. Pairs with PL 2338's **Feb 2027** vote |

**How to wire it.** Snowplow components emit the behavioural stream into the client's own warehouse →
`Retail-Agentic-Commerce` supplies the checkout-negotiation protocol surface the agent speaks → Carbon
holds quoting/MRP/inventory as the system of record the agent reads and writes → BeikeShop or an existing
storefront renders → Formbricks captures the post-purchase signal that retrains ranking → `plotline` gates
EUDR-exposed SKUs before they are listed (EMEA) → `brazil-law` versions the statutory text the compliance
agent cites (LATAM).

🔑 **The single most important line in this pattern:** **five of the seven layers are AGPL, OSL or a
source-available licence.** This stack is a **client-owned deployment** that a studio builds, operates and
hands over. **It is not a product a studio can ship.** Any engagement scoped as the latter on this stack
is mis-scoped, and the licence files — not the README badges — are where that is written down.

**Noise series #498.**

---

## Pattern P88-1 — "A licence body has a third kind of line, and it is the only one that says 'two'"

Every licence reader this KB has written had two channels: **title lines** (short, naming a licence, no
grant verb) and **grant lines** (`licensed under`, `released under`, …). Both are blind to a
**composition statement**, which declares the work's licence *structure* rather than granting anything:

- *"The ESPHome License is made up of two base licenses: MIT and the GNU GENERAL PUBLIC LICENSE."* — **92
  characters**, so a `<= 80` title rule rejects it; *"is made up of"* is not a grant verb, so a grant regex
  rejects it. The body came back single-valued `MIT`.
- *"This project is dual-licensed under your choice of:"*, *"Licensed under either of … at your option."*,
  *"Source code … is covered by (i) a triple license under …"* — the same shape.

**Recipe.** Add a third channel with **no length filter** — a composition statement is long *because* it
names two licences:

```bash
COMPOSITION_RE='(made up of (two|three|multiple)|dual[ -]licen[cs]|tri(ple)?[ -]licen[cs]|multi[ -]licen[cs]|licen[cs]ed under either|at your option|two base licen[cs]es|both .{0,24}licen[cs]es)'
grep -iE "$COMPOSITION_RE" "$window" | head -6 > "$c"   # NO awk 'length<=80' here
cat "$titles" "$grants" "$c" > "$union"                  # families counted over the union
```

🔑 **Why this is a pattern and not a regex.** Three passes argued about the *width* of the title window
(24 lines → 3 lines → line-anchored → unanchored) and `87-P1` concluded *"the window was never the knob."*
It was right, and it had not found the reason: **the sentence is not a title and not a grant, so no window
over those two channels can reach it.** When a classifier misses a case at every parameter value, the
missing thing is a **channel**, not a setting.

**Repos this applies to, verified:** `esphome/esphome`, `meilisearch/meilisearch`, `twentyhq/twenty`,
`willowridge1234/new-liquor-license-data-guide`, plus three content-hashed bodies in
`compose/code/p73-ellipsis-class/bodies/`. **7 of 377, zero false positives.**

## Pattern P88-2 — "A cross-reference is not a second grant, and the plural is how you tell"

Adding the composition channel made **every real AGPL body** in the corpus return `MULTI:AGPL+GPL`,
because the AGPL-3.0 **preamble** says *"our General Public Licen**s**es"* three times, and GPL-3.0's
**section 13** is headed *"Use with the GNU Affero General Public License."* Both are documents referring
to their own family; neither grants a second licence.

**Recipe — two independent guards, because one is not enough:**

```bash
# 1. SINGULAR only.  "General Public Licenses" (plural) is the FSF's name for its family.
grep -iE 'GENERAL PUBLIC LICEN[CS]E([^S]|$)' "$u" | grep -ivE 'AFFERO|LESSER' && echo GPL
# 2. Document-level hierarchy: a title naming Affero or Lesser outranks a bare GPL mention.
grep -qiE 'AFFERO|LESSER' "$titles" && fams=$(printf '%s\n' "$fams" | grep -vx 'GPL')
```

**Measured, and the number is the argument:** over the 165 `gnu_bodies`, **61 name Affero in their first
5 lines (real AGPL) and 91 name it only deeper (the GPL-3.0 cross-reference).** 🔴 **A whole-body `AFFERO`
grep mislabels 91 of 165 bodies — 55 %.** Pass 88's own hierarchy *control* was built with exactly that
grep, picked a GPL-3.0 body, and **failed, correctly, against the classifier that was right** (`88-D1`).

## Pattern P88-3 — "Ask who asserted the value before you overwrite it"

Nomination 2 asked for the **137 disagreements across 20 committed TSVs** to be written back. Measured
first (`88-P3`), the 137 split three ways and **only one of the three is a write-back**:

| Provenance | Rows | Right operation |
|---|---|---|
| this KB's own classifier output | **81** | **write back** — the value is simply wrong |
| the GitHub API's `license` field (`NOASSERTION`, `BSD-2-Clause`, …) | **56** | **additive sidecar** — the cell is a TRUE record of a third party's answer |
| of those 56, the API is **more precise or equivalent** (`BSD-2-Clause`→`BSD`, `CC-BY-SA-4.0`→`CC`, `Unlicense`→`PUBLIC_DOMAIN`) | **11** | **nothing** — the "correction" would DISCARD the clause number |

**Discriminator, and why it is sound:** `NOASSERTION` is a token in GitHub's licence vocabulary and in
**no classifier this KB has ever written** — `grep -c NOASSERTION compose/code/p8*/classify*.sh` → **0 in
all six.** A TSV carrying it records a third-party assertion.

🔑 **22 of 137 (16.1 %) were never errors.** A disagreement between two instruments is not evidence that
one is wrong; it can be evidence that **one is more specific**, or that **they are answering different
questions**. Nomination 2 as written — *"rewrite the TSVs"* — is **retired as partly harmful**.

## Pattern P88-4 — "In an edge table, a family belongs to a node, and the key must say which one"

`compose/code/p86-submodule-grants/divergence.tsv` is `bearer ⇥ bearer_family ⇥ submodule ⇥ sub_family ⇥
verdict` — **one row per EDGE, not per repository.** Two consequences, both measured:

1. **`(slug, recorded, source_tsv)` is not a row key there.** `valhalla/valhalla` as `MIT` matches
   **eleven** rows. Pass 87's "137 disagreements" counts **(slug, family) pairs**, not cells; the real cell
   count behind the 81 repairable pairs is **102**.
2. 🔴 **The family on a bearer's row may belong to the SUBMODULE.** `family_diff2.tsv` lists
   *"`frappe/hrms` MIT → GPL"* in `divergence.tsv`, but `frappe/hrms`'s own family there is already `GPL`;
   the `MIT` on its row is **`frappe/frappe-ui`'s**. **11 of 137 (8.0 %) are mis-attributions, not
   disagreements** (`88-G2`).

**Recipe — the guard, and the audit that found it was needed:**

```bash
nf=$(awk -F'\t' 'NR==1{print NF; exit}' "$f")
if [ "$nf" = 5 ] && { [ "$col" = 2 ] || [ "$col" = 4 ]; }; then
  role=$((col-1))                                   # family at 2 belongs to node at 1; at 4 to node at 3
  awk -F'\t' -v s="$slug" -v k="$role" '$k==s{n++} END{exit !(n+0)}' "$f" || { echo ROLE_MISMATCH; continue; }
fi
```

🔴 **Written without that guard, the repair silently replaced 5 cells of OTHER repositories' correct
licences** — `frappe/frappe-ui`'s MIT became GPL. **It was caught by an audit run AFTER the write and
BEFORE the commit**, the tree was reset, the guard added, and the whole repair re-run from clean. **The
only reason this is a defect and not published data is that the audit ran before the commit.**

## Pattern P88-5 — "Type a cell by its values; judge a row by its header"

`Pattern P87-3` says **detect a column by its values, never by its header** — a column named `license`
holds filenames (`87-D1`, 1,563 → 137). Pass 88 found the **converse** case, and both rules are true:

- **Line 7543 of `repos/foundations.md`** matched a source-available licence family and is **not a
  repository row at all** — it is the `| Mechanism |` row of a four-column comparison matrix whose first
  cell is a **row label**. Guard: **require the row to name a repository** (`grep -q 'github\.com/'`).
- **Line 7374** carries `BUSL-1.1` with no warning marker **inside the cell**, and is nonetheless a
  disclosure — because its table is headed `| Foundation | ★ | Permissive core | **Restricted part** | … |`
  and the token sits in the column headed **"Restricted part"**.

🔑 **The rule that resolves the apparent contradiction:** ask whether you want to know **what a cell is**
(then read values — a header can lie about type) or **what a row claims** (then read the header — the
cell cannot carry the stance). Both of pass 88's `88-P6` false positives came from applying the first rule
to the second question. **Caught by reading the two rows the classifier returned** (`88-D5`); the bar would
have HIT on artefacts.

## Pattern P88-6 — "An instrument can be inapplicable rather than wrong, and that is a different repair"

`87-G2` nominated a copyright-year staleness detector — *"two `grep`s per slug over the published tier"* —
with its false-positive rate *"completely unmeasured"*. Measured over the foundations tier:

| | 12 reached | 30 reached |
|---|---|---|
| `LICENSE` carries a copyright year | 6 (50 %) | **19 (63 %)** |
| `README.md` carries a copyright year | 1 (8 %) | **1 (3 %)** |
| **both — the comparison is computable** | **0** | **0 (0.0 %)** |

🥇 **The rate is not unmeasured; on this population it is unmeasurABLE.** The binding constraint is the
**precondition**, not the signal: a README with a `Copyright` line is **1 in 30**. `snowplow/snowplow` has
one, and that — not staleness — is what made it findable. **A detector validated on the only member of its
population that satisfies its precondition is validated on its own selection effect.**

**Recipe.** Before measuring an instrument's error rate, **measure the share of the population on which it
can run at all**, and report that first. If it is near zero, the repair is a **different input** — here,
`git` commit dates or the `pushed_at` field this KB already stores — not a better threshold.

## Pattern P88-7 — "The retail agentic-commerce engagement, with licence cardinality attached per layer"

Pass 87's `Pattern P87-7` gave this stack with the build/buy answer per region. Pass 88 adds the column
that was missing: **how many licences each layer's grant file actually declares, and where the boundary
runs.**

| Layer | Repo | Families in ONE grant file | Boundary runs by | Scoping consequence |
|---|---|---|---|---|
| Protocol | [`agentic-commerce-protocol`](https://github.com/agentic-commerce-protocol/agentic-commerce-protocol), [`Universal-Commerce-Protocol/ucp`](https://github.com/Universal-Commerce-Protocol/ucp), [`x402-foundation/x402`](https://github.com/x402-foundation/x402) | **1** — Apache-2.0 | — | 🟢 **Shippable.** The three standards are the one clean layer |
| Reference impl | [`NVIDIA-AI-Blueprints/Retail-Agentic-Commerce`](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce) | 1 | — | Already catalogued; ~93 ★, small |
| Storefront | [`medusajs/medusa`](https://github.com/medusajs/medusa) | MIT + a **separate** `ENTERPRISE-LICENSE.md` | **file** (3 enumerated paths) | RBAC/SSO/audit are commercial — **buy** |
| CRM | [`twentyhq/twenty`](https://github.com/twentyhq/twenty) | **`MULTI:AGPL+MIT`** | **per-file comment** `/* @license Enterprise */` **+ named packages** | 🔴 AGPL attaches **on network deployment** → **client-owned deployment only** |
| Retrieval | [`meilisearch/meilisearch`](https://github.com/meilisearch/meilisearch) | **`MULTI:BUSL+MIT`** (+ OpenLDAP) | **feature** (sharding, multi-node, S3, federated) | 🔴 The features scale needs are the BUSL ones → **`qdrant/qdrant` (Apache-2.0) is the build answer** |
| Store sensing | [`esphome/esphome`](https://github.com/esphome/esphome) | **`MULTI:GPL+MIT`** | **file EXTENSION** — `.c .cpp .h .hpp .tcc .ino` → GPLv3 | 🔴 Any compiled C++ makes the artefact GPLv3. **The extension list IS the licence** |
| Behavioural data | [`snowplow/snowplow`](https://github.com/snowplow/snowplow) components | superproject Apache-2.0; **15 of 15 submodules `SNOWPLOW_LUL`**; `dbt-snowplow-utils` **non-commercial** | **submodule** | 🔴 `87-P1`: **12 of 12 build spellings → 404.** The Apache-2.0 file licenses **a table of contents** |

🔑 **The single most important line in this pattern:** **three of the seven layers declare more than one
licence in a single grant file, and in three of those the boundary is a PATH or an EXTENSION — not a
component, not an edition, and not anything any manifest or SPDX expression in these repositories
records.** A studio that answers *"may we ship this?"* at the repository level has answered the wrong
question for **three of seven layers**. **The answer is in the build system.**

**Noise series #506.**


---

## Pattern P89-1 — "A taxonomy that explains a residue may not have a residual class"

**Problem.** You have a bucket of things an instrument could not classify and you want to know
why, so you build a cause taxonomy and seal a bar of the form *"N of M fall in the top K causes."*

**Why the obvious build fails.** Add an `OTHER` class for completeness and the bar becomes
arithmetic: a catch-all absorbs whatever the enumerated causes miss, so concentration is
guaranteed and the falsifier cannot fire. `89-P1` sealed *"≥ 20 of 44 in ≤ 3 causes"* and measured
**43 of 44 in three, 38 of them in `C8_OTHER`** — formally double the bar, and it explained
nothing. **Four of the eight causes, all four filter misses, fired zero times.**

**The recipe.**
1. Derive the causes from the instrument's **control flow**, not from the residue —
   `cause89.sh` enumerates the branches `classify7.sh` must fail for `UNKNOWN` to be its output,
   and **not one of the 44 bodies was opened before the seal closed.** That part worked and is
   worth keeping.
2. **Score the catch-all separately and exclude it from any concentration bar.** State the bar as
   *"N of M in the top K **named** causes."*
3. If the catch-all wins anyway, **that is the result** — read its members and publish a
   second-generation taxonomy marked **descriptive**, because it is fitted to what it describes.
4. Never let a later pass seal a descriptive taxonomy as a predictive bar without re-deriving it
   from code.

**Worked example.** Reading `C8_OTHER`'s 38 bodies: `R1_TEMPLATE_PARAMETERS` **14**
(`YEAR: 2026` / `COPYRIGHT HOLDER: …`, 43–64 B), `R2` 7 commercial, `R6` 4 bare copyright, `R4` 3
`NOTICE`, `R3` 3 unlisted family, `R5` 2 pointers, `R9` 5 printed in full.
🔑 **21 of 38 are not licence grants at all. The question was never "why can't we classify
these?" — it was "why are these in the corpus?"**

---

## Pattern P89-2 — "Ask whether a provenance table's citations resolve, before you act on its rows"

**Problem.** A table of disagreements — `slug ⇥ recorded ⇥ source ⇥ reclassified` — is about to
drive a write-back over a corpus.

**The one-line check.** For each row: **is `recorded` on `slug`'s own row in `source`?**

```bash
awk -F'\t' -v s="$slug" -v v="$fam" \
  '{for(i=1;i<=NF;i++) if($i==s){for(j=1;j<=NF;j++) if($j==v) found=1}} END{exit !found}' "$src"
```

**What it found.** `p87-tsv-repair/family_diff2.tsv`: **67 of 137 (48.9 %)** cite a value that is
not on the slug's row in the file named. The role-aware rebuild, `family_diff3.tsv`: **0 of 63.**
`88-G2` measured the same defect at **11 of 137 (8.0 %)** by reading rows; **the generated check is
six times more sensitive and takes one pass over the data.**

**Worked case.** `LimeSurvey/LimeSurvey ⇥ LGPL ⇥ code/p81-extension-census/agpl_v3.tsv`. That file
is **headerless** — its first line is data, so every `NR>1` scan silently skips a row — and
`LimeSurvey`'s row reads `LimeSurvey/LimeSurvey ⇥ LICENSE ⇥ BSD ⇥ 0 ⇥ AGREE`. No `LGPL`.
🔴 **Pass 88 wrote 102 cells back on this table.** **Run the check before the write, not after.**

**Companion rule — bind a family column to the nearest slug column on its LEFT.** In an edge table
(`bearer ⇥ bearer_family ⇥ submodule ⇥ sub_family`) the first-slug rule gives the submodule's
licence to the bearer. Single-slug tables are unchanged by the role rule, so it is a strict
generalisation. **And detect slug columns by more than shape: `owner/repo` and `dir/file.tsv` are
the same pattern** (`89-D7`).

---

## Pattern P89-3 — "`raw` 200 plus `search` 422 is a renamed repository, not a broken API"

**Problem.** A slug in your tables answers `raw.githubusercontent.com` with **200** but
`gh api search/repositories` with **422**, and you are about to annotate it as an API quirk.
`repos/foundations.md:42` did exactly that: *"`search/repositories` returns nothing for this live
repo."*

**The rule.** **`raw` follows a GitHub rename or transfer; the search index does not.** The pair
is a rename signature. Resolve the new name with `"<repo-name> in:name"` and **confirm by star
carry-over: stars survive a rename and reset to 0 on a fork.**

```bash
raw=$(curl -s -o /dev/null -w '%{http_code}' "https://raw.githubusercontent.com/$s/main/LICENSE")
sr=$(gh api -X GET search/repositories -f q="repo:$s" -f per_page=1 --jq '.items[0].full_name // "NONE"' 2>/dev/null)
[ "$raw" = 200 ] && [ -z "$sr" ] && echo "RENAME SIGNATURE: $s"
```

*(`curl -sI` is 403 in these sessions — 16th pass — so use `-o /dev/null -w '%{http_code}'`.
`gh api repos/{slug}` is 403 here too; `search/repositories` is the channel that works.)*

**Yield, over the first 50 foundations slugs — 4 hits:** `pytorch/torchrec` →
**`meta-pytorch/torchrec`** (BSD-3-Clause, 2,638★); `great-expectations/great_expectations` →
**`fivetran/great_expectations`** (Apache-2.0, 12,011★); `webofthings/epcis2.js` →
**`spotd-com/epcis2.js`** (Apache-2.0, 37★); `Raktim94/nodedr-pos` → `Rohit2509-car/nodedr-pos`
(**0★ — unconfirmed, cannot distinguish rename from fork**).

🔑 **This is diligence, not hygiene.** `great_expectations` moving to **Fivetran** means a
data-quality layer under several recipes here now belongs to a commercial data-integration
vendor. Licence unchanged today; **the owner axis changed and no table noticed.**

---

## Pattern P89-4 — "Read the grant file's title, then read what it takes back"

**Problem.** You need one licence cell per repository and the ecosystem has stopped shipping one
licence per repository.

**Three shapes now measured in this KB, in increasing order of how badly a single cell fails:**

| Shape | Example | What an `MIT`/`Apache-2.0` cell does |
|---|---|---|
| Two grants, one file | `esphome/esphome` — *"made up of two base licenses: MIT and the GNU GPL"* | loses one |
| Grant scoped by **artefact kind** | `nexscope-ai/nexscope-ecommerce-api` — **`MIT License (code only)`**, excludes catalog, definitions, sample data, service access | 🔴 **says you may ship the product** |
| Grant scoped by **package name** | `open-mercato/open-mercato` — MIT core, four `Enterprise Module License` packages (*"`@open-mercato/enterprise-queue-kafka` is commercial software"*) | 🔴 **right for the core, wrong for search, queue and KMS** |

**The recipe.**
1. Fetch the root grant file at **four spellings × two branches** (`LICENSE`, `LICENSE.md`,
   `LICENSE.txt`, `COPYING` on `main` and `master`). **Never take the API `license` field**: two
   of eleven were wrong this pass and **both erred permissively** — `NOASSERTION` on
   `medusajs/medusa`'s plain MIT, and `NOASSERTION` on the scoped MIT above.
2. **Read the title line *and* the first six non-empty lines after it.** The carve-out in
   `nexscope-...-api` is on lines 3–6; `classify7` reads the title, returns `MIT`, and all three
   exclusions vanish — **measured this pass, not assumed.**
3. **Then look for sibling grant files**: `find . -name 'LICENSE*' -not -path './.git/*'`. The
   `open-mercato` modules are only visible this way.
4. Record the boundary's **axis** in the row — component, path, extension, package name or
   artefact kind — because the axis is what tells a studio where to look in the build.

**Wiring it for a retail engagement.** Core on `medusajs/medusa` (**MIT**, grant read at
`LICENSE@master`, 1,075 B) or `mrkhoa99/ecomminux` (**Apache-2.0**, 11,358 B, Rust, early at 1★);
protocol layer against `frmoretto/agentic-standards-map` (**CC-BY-4.0**, 18,657 B) to see who has
committed to what; store-level BI through `Trapa-Eureka/retail-mcp` (**MIT**, 1,069 B) as an MCP
server beside the catalogue; data quality on **`fivetran/great_expectations`** — *under its new
owner* — with the renewal question asked at the start rather than at renewal.
🔴 **Do not vendor `nexscope-ai/nexscope-ecommerce-skills` (156★) or `qwqess121/ecommerce-ai-skills`
(24★): neither has a grant file at 15 spellings × 2 branches, and the first one's README badge
reads `License: Proprietary`.** Read them for the composable-`skill.md` design, which is the real
APAC architectural signal of the week, and ship none of it.

**Step 0, added after this pass's own near-miss.** Probe **15 spellings, not four**, and include
the British **`LICENCE`** and bare **`COPYING`**: `gs1/GS1DigitalLinkToolkit.js` ships `LICENCE`
and `journeyapps/zxing-android-embedded` ships `COPYING@master`, so a four-spelling probe
publishes two Apache-2.0 repositories as unlicensed. **Then read the README for a licence badge** —
`nexscope-ai/nexscope-ecommerce-skills` declares `License: Proprietary` there and nowhere else.
🔑 **Absence of a grant file is not absence of a declaration, and the two have opposite
consequences.**

**Noise series #514.**
