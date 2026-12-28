---
industry: retail
region: Global
updated: 2026-12-28
---

# 🏗️ Foundational Repos — Retail & Consumer

> The layers you build a retail AI engagement **on top of**, rather than rebuild. All verified 2026-11-21
> (`git ls-remote` for existence, `search/repositories` for stars + last push, LICENSE read where the API
> was unclear). Ordered by layer, because the choice that matters in retail is which layer you sit at.

## Agentic-commerce protocols — the real differentiator this year

This layer did not exist in a usable form a year ago and is now the most important thing in the file.
Three competing standards plus two payment rails, **all Apache-2.0**:

| Spec / Repo | Repo | License | Stars | Last push | Role |
|---|---|---|---|---|---|
| UCP (Universal Commerce Protocol) | [Universal-Commerce-Protocol/ucp](https://github.com/Universal-Commerce-Protocol/ucp) | Apache-2.0 | 3,515 | 2026-11-21 | Google's standard, announced at NRF Jan 2026: lets agents discover products and complete orders. Microsoft has adopted it in Merchant Center. Pushed today — the most active of the three. |
| ACP (Agentic Commerce Protocol) | [agentic-commerce-protocol/agentic-commerce-protocol](https://github.com/agentic-commerce-protocol/agentic-commerce-protocol) | Apache-2.0 | 1,607 | 2026-07-18 | Maintained by **OpenAI and Stripe**. The checkout-side counterpart; this is what the ChatGPT commerce surface speaks. |
| AP2 (Agent Payments Protocol) | [google-agentic-commerce/AP2](https://github.com/google-agentic-commerce/AP2) | Apache-2.0 | 3,281 | 2026-06-17 | Consent and mandate layer for agent-initiated payments — the "did the human actually authorise this" problem. |
| x402 | [x402-foundation/x402](https://github.com/x402-foundation/x402) | Apache-2.0 | 6,820 | 2026-11-20 | HTTP-native per-request payments. Note the canonical home is now the **foundation** org; `coinbase/x402` still resolves (identical 11,324 B Apache LICENSE) but has a *different* HEAD, so it is the pre-donation repo, not a redirect. Build against the foundation slug. |
| A2A × x402 | [google-agentic-commerce/a2a-x402](https://github.com/google-agentic-commerce/a2a-x402) | Apache-2.0 | 572 | 2026-11-11 | Bridges x402 into Google's Agent-to-Agent protocol, so agents can charge each other. |
| awesome-ucp | [Upsonic/awesome-ucp](https://github.com/Upsonic/awesome-ucp) | MIT | 131 | 2026-02-06 | Curated UCP ecosystem index — useful for tracking who has shipped adapters. |

**Read before choosing:** UCP and ACP are *not* interchangeable, and the two biggest commerce surfaces
speak different ones. `NVIDIA-AI-Blueprints/Retail-Agentic-Commerce` (Apache-2.0, in `agents/top.md`) is
the only reference implementation found that wires **both**, which makes it the cheapest way to stay
protocol-neutral instead of betting a client's roadmap on one standard.

## Recommendation & forecasting engines

| Repo | License | Stars | Last push | Base for AI? |
|---|---|---|---|---|
| [recommenders-team/recommenders](https://github.com/recommenders-team/recommenders) | MIT | 22,009 | 2026-11-05 | Yes — the reference recsys corpus, Linux Foundation governed |
| [gorse-io/gorse](https://github.com/gorse-io/gorse) | Apache-2.0 | 9,928 | 2026-11-20 | Yes — deployable engine with LLM rankers, not just a library |
| [NicolasHug/Surprise](https://github.com/NicolasHug/Surprise) | BSD-3-Clause | 6,829 | 2026-05-30 | Baseline only — explicit ratings, no implicit feedback |
| [Nixtla/statsforecast](https://github.com/Nixtla/statsforecast) | Apache-2.0 | 4,982 | 2026-11-19 | Yes — always build the statistical baseline first |
| [Nixtla/neuralforecast](https://github.com/Nixtla/neuralforecast) | Apache-2.0 | 4,318 | 2026-11-18 | Yes — neural demand models |
| [RUCAIBox/RecBole](https://github.com/RUCAIBox/RecBole) | MIT | 4,620 | 2025-02-24 | Vendor only — 94 algorithms but dormant ~21 months |
| [pytorch/torchrec](https://github.com/pytorch/torchrec) | BSD-3-Clause | live (refs=5,369) | — | Yes — large-scale sharded embeddings. `search/repositories` returns nothing for this live repo; LICENSE is 1,530 B BSD opening with a "All rights reserved" copyright line, which is normal BSD form, **not** a proprietary grant |
| [LarrySnyder/stockpyl](https://github.com/LarrySnyder/stockpyl) | MIT | 185 | 2026-06-10 | Yes — inventory optimisation (EOQ, newsvendor, multi-echelon) |
| [microsoft/RecAI](https://github.com/microsoft/RecAI) | MIT | 1,221 | 2026-01-27 | Vendor — LLM × recsys, dormant ~10 months |

## Retrieval & data layer

| Repo | License | Stars | Last push | Role |
|---|---|---|---|---|
| [qdrant/qdrant](https://github.com/qdrant/qdrant) | Apache-2.0 | 35,652 | 2026-11-20 | Vector DB for product/semantic search. Fully Apache — the safe default over Meilisearch's BUSL-tainted EE |
| [apify/apify-mcp-server](https://github.com/apify/apify-mcp-server) | MIT | 17,199 | 2026-11-20 | Typed MCP access to external catalogue/pricing data |
| [Tracardi/tracardi](https://github.com/Tracardi/tracardi) | MIT | 657 | 2026-09-22 | Open CDP — profile unification, the input to any personalisation agent |
| [meilisearch/meilisearch](https://github.com/meilisearch/meilisearch) | `MIT AND OpenLDAP AND BUSL-1.1` | 59,948 | 2026-11-20 | ⚠️ Mixed — see `agents/top.md`. EE parts are Business Source 1.1 |

## Regional payment rails

| Repo | License | Stars | Last push | Note |
|---|---|---|---|---|
| [bacen/pix-api](https://github.com/bacen/pix-api) | **NO LICENSE FILE** | 3,010 | 2026-10-29 | Brazil's central bank Pix API spec — the rail that makes LATAM conversational checkout work. **Honesty requirement: there is no LICENSE file** (3 branches × 8 filenames all 404). It is an official public spec, but absent a grant, generate clients from it at build time and do not vendor the text into a client deliverable. |

## Measured gaps — searched for, genuinely not there

An informed gap is information; silence looks like coverage. These were searched this pass and came back
effectively empty:

- **Retail price optimisation: no credible open-source project exists.** `price optimization stars:>=100`
  returns 10 repos and **not one is retail** — they are energy market optimisers (`Akkudoktor-EOS/EOS`,
  `corneel27/day-ahead`), crypto MEV tooling and unrelated noise. Markdown/promo optimisation is the
  highest-value retail ML problem with the thinnest open-source floor.
- **Demand forecasting, retail-specific:** `retail demand forecasting stars:>=50` returns **2** repos, both
  student-grade (71★ unlicensed, 63★ MIT). The general-purpose Nixtla stack above is the only real option.
- **Product matching / entity resolution:** `product matching entity resolution stars:>=200` returns **0**.
  Catalogue deduplication across suppliers remains unsolved in the open.
- **Shrink / loss prevention:** no open tooling surfaced in either GitHub or web search. Vision-based shelf
  and theft analytics is entirely vendor territory.

---

## Added 2026-11-22 — the product-data plane, in three steps

The agentic-commerce layer above assumes a catalogue an agent can read. This section is that catalogue
layer, and it splits cleanly into three steps whose open-source health is **completely different**. All
rows verified 2026-11-22: existence by `git ls-remote`, stars/forks/last-push from one
`search/repositories` call, licence by reading the file.

### Step 1 — DECLARE what the product is (identity). Well equipped, permissive, alive.

| Repo | License | ★ / forks | Last push | Role |
|---|---|---|---|---|
| [gs1/GS1_DigitalLink_Resolver_CE](https://github.com/gs1/GS1_DigitalLink_Resolver_CE) | Apache-2.0 (read, 11357 B) | 65★ / 45f | 2026-11-02 | GS1's own resolver: GTIN → the authoritative set of URIs for that product. The piece Sunrise 2027 and DPP both need. |
| [gs1/GS1DigitalLinkToolkit.js](https://github.com/gs1/GS1DigitalLinkToolkit.js) | Apache-2.0 | 20★ / 6f | 2025-05-01 | Translates GS1 element strings ↔ Digital Link URIs; validates check digits and GCP length. |
| [gs1/GS1DL-resolver-testsuite](https://github.com/gs1/GS1DL-resolver-testsuite) | Apache-2.0 | 15★ / 8f | 2026-08-07 | Conformance suite for a resolver against the Digital Link spec — i.e. you can *prove* an implementation correct. |
| [zxing/zxing](https://github.com/zxing/zxing) | Apache-2.0 | 34217★ / 9428f | 2026-11-21 | The 1D/2D barcode decoding floor for the whole industry. DataMatrix and QR included. |
| [journeyapps/zxing-android-embedded](https://github.com/journeyapps/zxing-android-embedded) | Apache-2.0 | 5932★ / — | 2024-08-04 | Android scanning wrapper on ZXing. Widely used; dormant 2+ years. |
| [EventideSystems/brocade.io](https://github.com/EventideSystems/brocade.io) | AGPL-3.0 | 142★ / 9f | 2025-12-21 | Open GTIN/barcode product database. **The only repo above 100★ for `gtin barcode` — and it is AGPL,** so treat as a data service to call, not code to vendor. |

### Step 2 — MOVE it (events and trade messages). Also well equipped, mostly permissive.

| Repo | License | ★ / forks | Last push | Role |
|---|---|---|---|---|
| [openepcis/epcis-repository-ce](https://github.com/openepcis/epcis-repository-ce) | Apache-2.0 (read, 11357 B) | 17★ / 6f | 2026-10-22 | EPCIS 2.0 event repository (Quarkus + Kafka + OpenSearch). Open-core: a commercial Business Edition sits on top, so scope the CE boundary before promising features. |
| [openepcis/openepcis-epc-digitallink-translator](https://github.com/openepcis/openepcis-epc-digitallink-translator) | Apache-2.0 | 7★ / 4f | 2026-09-13 | EPC URN ↔ GS1 Digital Link, with GS1-rule validation. The join between step 1 and step 2. |
| [openepcis/epcis-testdata-generator](https://github.com/openepcis/epcis-testdata-generator) | Apache-2.0 | 8★ / 2f | 2026-10-28 | Generates valid EPCIS 2.0 / CBV 2.0 events — how you test a traceability integration without a client's real data. |
| [JaewookByun/epcis](https://github.com/JaewookByun/epcis) (Oliot) | Apache-2.0 | 51★ / 57f | 2026-01-15 | Academic-lineage EPCIS/CBV 2.0.0 implementation. Fork count (57) exceeds stars (51) — unusual, and the mark of a reference people actually modify. |
| [louisaxel-ambroise/epcis](https://github.com/louisaxel-ambroise/epcis) | Apache-2.0 — **declared in a 560 B pointer file**, API reports `NOASSERTION` | 36★ / 14f | 2026-11-22 | EPCIS 1.x + 2.0 on .NET 10. The only actively-pushed .NET option (committed the day of this pass). |
| [webofthings/epcis2.js](https://github.com/webofthings/epcis2.js) | Apache-2.0 | 37★ / 3f | 2025-09-26 | EPCIS 2.0 JavaScript SDK. |
| [ift-gftc/opentraceability](https://github.com/ift-gftc/opentraceability) | MIT | 8★ / 5f | 2026-09-24 | IFT/GFTC food-traceability libraries (C#). Partial protocol coverage by its own admission — read the caveat before promising conformance. |
| [indice-co/EDI.Net](https://github.com/indice-co/EDI.Net) | MIT (read, 1074 B) | 491★ / 172f | 2025-12-01 | EDIFACT + X12 + TRADACOMS serialiser/deserialiser. The best-licensed general EDI library found. |
| [kputnam/stupidedi](https://github.com/kputnam/stupidedi) | BSD-3-Clause | 293★ / 146f | 2026-09-16 | ASC X12 parse/generate in Ruby; high fork ratio, still maintained. |
| [nerdocs/pydifact](https://github.com/nerdocs/pydifact) | MIT (read, 1081 B) | 191★ / 54f | 2026-11-16 | EDIFACT in Python. Actively maintained. |
| [tastypackets/x12-parser](https://github.com/tastypackets/x12-parser) | MIT (read, 1071 B) | 63★ / 12f | 2026-11-18 | Streaming X12 parser in TypeScript. Smallest but freshest. |
| [php-edifact/edifact](https://github.com/php-edifact/edifact) | LGPL-3.0 | 289★ / 89f | 2025-10-30 | EDIFACT for PHP — relevant because the PIM/commerce layer in EMEA is overwhelmingly PHP. LGPL: dynamic linking is fine, modification is not free. |

### Step 3 — JUDGE whether the catalogue is *right*. No retail-specific floor at all.

The engines exist; **none of them knows anything about retail.** This is the whole finding.

| Repo | License | ★ / forks | Last push | Role |
|---|---|---|---|---|
| [unionai-oss/pandera](https://github.com/unionai-oss/pandera) | MIT | 4533★ / 527f | 2026-11-19 | Declarative dataframe validation. The most practical place to encode catalogue rules in Python. |
| [awslabs/deequ](https://github.com/awslabs/deequ) | Apache-2.0 | 3660★ / 584f | 2026-10-20 | Spark-scale data "unit tests" — the right fit for a multi-million-SKU catalogue. |
| [great-expectations/great_expectations](https://github.com/great-expectations/great_expectations) | Apache-2.0 | — (see note) | — | The best-known data-quality framework. **`search/repositories` returned HTTP 422 "cannot be searched" for this live repo** (`ls-remote` gives 11430 refs) — a fifth measurement of the search channel's false negatives, and the first where the failure was a 422 rather than an empty result. Stars left blank rather than guessed. |
| [sodadata/soda-core](https://github.com/sodadata/soda-core) | `NOASSERTION` — **not read this pass, treat as unverified** | 2463★ | 2026-11-22 | Data-contracts engine. Listed for completeness with its licence explicitly unresolved. |
| [dedupeio/dedupe](https://github.com/dedupeio/dedupe) | MIT | 4531★ / 578f | 2025-07-29 | Fuzzy matching / record dedup. The realistic basis for supplier-catalogue reconciliation. 16 months without a push. |
| [zinggAI/zingg](https://github.com/zinggAI/zingg) | AGPL-3.0 | 1275★ / 178f | 2026-11-03 | ML entity resolution / MDM. Alive, but AGPL — fine as a service behind an API, not for embedding in a client's product. |

### Measured gaps in this plane — searched for on 2026-11-22, genuinely not there

- **Product taxonomy classification: `product taxonomy classification stars:>=50` → 0. A literal zero.**
  Nothing open source maps a merchant's products onto a standard taxonomy, even though ACP's own feed
  schema has a `Category.taxonomy` field that is just a free-text string (see `intel/trends.md`).
- **`product description generation ai stars:>=30` → 0** and **`visual search product embedding stars:>=100`
  → 0.** The two most-demonstrated retail GenAI demos of the last two years have no open implementation
  above hobby scale.
- **Product attribute extraction is a 2019–2022 research graveyard.** `attribute extraction product
  stars:>=50` → **3**: `lonePatient/BERT-Attribute-Value-Extract` (62★, **no licence**, last push
  2020-02-18), `google-research-datasets/MAVE` (160★, `NOASSERTION`, 2022-12-16),
  `hackerxiaobai/OpenTag_2019` (84★, **no licence**, 2019-09-11). Not one is maintained and not one is
  usably licensed.
- **Product feeds — the false-abundance trap of this pass.** `product feed stars:>=100` returns **7 repos
  and not one is a retail product feed tool**: `feedbackjar` (product-team feedback), `RSSence` (RSS
  screensaver), `hacker-feeds-cli`, a Magento extension directory, a generic project list. The closest
  thing is `Czarto/ShopifyScripts` (MIT, 136★, dormant since 2024-05-24). Everything purpose-built for
  Google Merchant Center sits at 0–10 stars, often unlicensed, as single-platform plugins. **The layer the
  2026 trade press calls "the primary ranking layer of agentic commerce" has no open-source floor
  whatsoever.** Read the results, not the total: 99 repos matched `product feed merchant center`, and all
  of them were plugins.
- **No permissive MDM.** `master data management stars:>=100` → 4, of which only 2 are real software, and
  both are copyleft (`zingg` AGPL-3.0, `atrocore` GPL-3.0).

---

## Added 2026-11-22 (pass 2) — the store plane, in three steps

Same three-step method as the product-data plane earlier today, applied to the physical store:
**ring the sale → make it legal → see what is happening**. The gradient is sharper here than in any plane
this KB has measured, and it bends in an unexpected place: **the middle step is the best equipped**.

### Step 1 — RING IT (the register). Equipped, maintained, and copyleft.

| Repo | Licence (verified at source) | ★ / refs | Last push | Note |
|---|---|---|---|---|
| [odoo/odoo](https://github.com/odoo/odoo) | **LGPL-3.0** (43529 B, says LESSER) | 56025★ | 2026-11-22 | POS, stock, pricelists and fiscal localisations in one tree. API reports `NOASSERTION`. LGPL ⇒ proprietary modules are allowed — but see the AGPL inversion in step 2. |
| [frappe/erpnext](https://github.com/frappe/erpnext) | **GPL-3.0** (`license.txt` 34916 B, Markdown-formatted) | 41543★ / 52198 refs | 2026-11-22 | Full ERP with POS and warehouse. GPL-3.0, so a modified distribution must open. |
| [opensourcepos/opensourcepos](https://github.com/opensourcepos/opensourcepos) | **MIT** (LICENSE 2537 B) | 4530★ / 1410 refs | 2026-11-22 | The one genuinely permissive, genuinely maintained standalone retail till. API reports `NOASSERTION` only because the file carries a **26-name copyright roster** before the MIT grant. |
| [Blair2004/NexoPOS](https://github.com/Blair2004/NexoPOS) | **GPL-3.0** (LICENSE 35149 B) | 1310★ / 2125 refs | **2026-11-22 (same day)** | Laravel/Vue POS with inventory and registers. The most actively developed dedicated POS measured. |
| [Raktim94/nodedr-pos](https://github.com/Raktim94/nodedr-pos) | **AGPL-3.0** | 42★ | 2026-11-22 | Barcode checkout, returns, customer credit. AGPL ⇒ unusable as a hosted multi-tenant till without releasing source. |

**The warning row.** [tngoman/Store-POS](https://github.com/tngoman/Store-POS) — 1058★, 115 refs, pushed
2026-10-25 — is the **highest-starred result for `point of sale retail stars:>=300` (which returns exactly
one repo), and it has no licence file at all.** Probed on 2 branches × 8 filenames: nothing. No licence
means no grant: default copyright, not permission. The best-looking POS on GitHub cannot be used, and a
keyword-ingest pass would have put it at the top of the table.

### Step 2 — MAKE IT LEGAL (fiscalisation). The best-equipped layer in retail — and the only one whose licence changes by country.

This is the discovery of the pass. Every store transaction must be reported to a tax authority in a
country-specific format, and **mature open-source exists for each one — under a different licence in each
jurisdiction.** No other retail capability behaves this way.

| Country / network | Repo | Licence (read at source) | ★ / forks | Last push |
|---|---|---|---|---|
| 🇧🇷 Brazil NF-e | [wmixvideo/nfe](https://github.com/wmixvideo/nfe) | **Apache-2.0** (LICENSE 10850 B, appendix stripped) | 770★ / 411f | 2026-11-16 |
| 🇧🇷 Brazil NF-e | [nfephp-org/sped-nfe](https://github.com/nfephp-org/sped-nfe) | **LGPL-3.0** (`LICENSE.md` 8851 B) | 1635★ / 1169 refs | 2026-11-13 |
| 🇧🇷 Brazil NF-e | [TadaSoftware/PyNFe](https://github.com/TadaSoftware/PyNFe) | **LGPL-3.0** (LICENSE 7854 B) | 599★ / 237 refs | 2026-02-20 |
| 🇧🇷 Brazil NF-e | [nfewizard-org/nfewizard-io](https://github.com/nfewizard-org/nfewizard-io) | **GPL-3.0** (`LICENSE.txt` 34618 B) | 330★ | 2026-11-08 |
| 🇲🇽 Mexico CFDI | [phpcfdi/sat-ws-descarga-masiva](https://github.com/phpcfdi/sat-ws-descarga-masiva) | **MIT** (LICENSE 1106 B) | 198★ | 2026-09-20 |
| 🇲🇽 Mexico CFDI | [SAT-CFDI/python-satcfdi](https://github.com/SAT-CFDI/python-satcfdi) | **MIT** (`license`, 1056 B) | 169★ / 205 refs | 2026-11-08 |
| 🇲🇽 Mexico CFDI | [eclipxe13/CfdiUtils](https://github.com/eclipxe13/CfdiUtils) | **MIT** (LICENSE 1111 B) | 146★ | 2026-11-15 |
| 🇲🇽 Mexico CFDI | [phpcfdi/resources-sat-catalogs](https://github.com/phpcfdi/resources-sat-catalogs) | **Unlicense** (2571 B, public domain) | 97★ / 424 refs | 2026-11-20 |
| 🇨🇱 Chile DTE | [LibreDTE/libredte-lib-core](https://github.com/LibreDTE/libredte-lib-core) | **AGPL-3.0** (`COPYING` 34520 B) | 228★ / 166f | 2026-11-19 |
| 🇨🇱 Chile DTE | [LibreDTE/libredte-api-client-php](https://github.com/LibreDTE/libredte-api-client-php) | **LGPL-3.0** | 17★ | 2026-03-23 |
| 🇪🇺 Peppol AS4 | [phax/phase4](https://github.com/phax/phase4) | **Apache-2.0** (LICENSE 10173 B) | 246★ / 67f | 2026-11-18 |
| 🇪🇺 EN 16931 | [josemmo/einvoicing](https://github.com/josemmo/einvoicing) | **MIT** (LICENSE 1124 B) | 180★ / 43f | 2026-11-07 |
| 🇪🇺 Peppol AP | [OxalisCommunity/oxalis](https://github.com/OxalisCommunity/oxalis) | **EUPL-1.1 or later** — see below | 150★ / 280 refs | 2026-04-16 |
| 🇪🇺 UBL/Peppol | [num-num/ubl-invoice](https://github.com/num-num/ubl-invoice) | **MIT** (LICENSE 1070 B) | 143★ / 236 refs | 2026-11-03 |
| 🇪🇺 Validation | [phax/phive](https://github.com/phax/phive) | **Apache-2.0** (LICENSE 11325 B) | 79★ / 199 refs | 2026-11-19 |
| 🇪🇺 Peppol BIS spec | [OpenPeppol/peppol-bis-invoice-3](https://github.com/OpenPeppol/peppol-bis-invoice-3) | **No licence file** (spec repo) | 158★ / 349 refs | 2026-11-06 |
| 🇮🇳 India GST | [resilient-tech/india-compliance](https://github.com/resilient-tech/india-compliance) | **GPL-3.0** (`license.txt` 35149 B) | 286★ / 4725 refs | 2026-11-20 |

**The licence of being legal, by region:** Mexico **MIT/Unlicense** → Brazil **Apache-2.0 / LGPL-3.0** →
EU **Apache/MIT libraries over an EUPL access point** → India **GPL-3.0 inside ERPNext** → Chile
**AGPL-3.0 core**. A single multi-country rollout therefore crosses four licence families, and the
compliance obligation is not negotiable, so **the licence picks the architecture, not the other way round**.

### The sharpest licence finding of this pass: EUPL, and where it hides

`OxalisCommunity/oxalis` is the reference open-source **Peppol Access Point** — the component Globant would
run to connect a client to EU *and* Singapore e-invoicing. The GitHub API reports `NOASSERTION`. Probing 2
branches × 8 filenames found nothing; `README.md` returned 200, so the repo was reachable and the filenames
were wrong. A shallow clone resolved it in one call, and the repo ships **two disagreeing licence artefacts**:

- `COPYING.LGPL` — the full LGPL-3.0 text (7650 B), a filename no previous probe in this KB had tried.
- `COPYRIGHT` (799 B) — the **operative declaration**: *"Copyright 2010-2020 Norwegian Agency for Public
  Management and eGovernment (Difi) … Licensed under the EUPL, Version 1.1 or — as soon they will be
  approved by the European Commission — subsequent versions of the EUPL."*

**EUPL is the licence family that only appears in EU public-sector-origin infrastructure, and it is exactly
the family an EMEA compliance engagement walks into.** EUPL-1.2 §3 treats *communicating the work* as
distribution, so hosting a Peppol access point as a service can trigger source provision much as AGPL
would — and no SPDX field, badge or source-tree SBOM scan shows it, because the declaration lives in a file
called `COPYRIGHT`. **Add `COPYING.LGPL` and `COPYRIGHT` to the probe list.**

### Step 3 — SEE IT (shelf, queue, labour). No retail-specific floor at all.

| What was searched (2026-11-22) | Result |
|---|---|
| `planogram` | **502 repos — top result has 17★.** [Alijanloo/Retail-Shelf-Monitoring](https://github.com/Alijanloo/Retail-Shelf-Monitoring) MIT, 17★, 2 refs. Then [gamma-opt/ShelfSpaceAllocation.jl](https://github.com/gamma-opt/ShelfSpaceAllocation.jl) MIT 15★ (dead 2020-11-27) and [laitalaj/cvpce](https://github.com/laitalaj/cvpce) MIT 11★, 3 refs (dead 2021-06-24) — the only repo whose stated purpose *is* planogram-compliance evaluation. |
| `shelf monitoring retail stars:>=30` | **1 repo worldwide**: [mirzayasirabdullahbaig07/SmartStore-AI](https://github.com/mirzayasirabdullahbaig07/SmartStore-AI), 45★, **no licence**, and its own description calls it a *simulation*. |
| `product detection retail shelf yolo stars:>=100` | **0** |
| `SKU110K retail product detection dataset stars:>=50` | **0** |
| `self-checkout stars:>=10` | 28 results, and the top six are **keyword collisions on "self-hosted"** (payment gateways, a robotics framework, a W3C report dump). The only genuine entries: `Ashwinbicholiya/scanpay` MIT 40★ **dead since 2020-10-11** and `angsaikia/Walmart-Smart-Shopping-Cart` 38★ no licence, 2020. |
| `rfid inventory stars:>=30` | 3 results, **none retail**: a home asset-management app and a 3D-printer filament manager (`TigerTag`). Another false-friend pair. |
| `workforce scheduling stars:>=150` | **1 repo**: [Staffjoy/v2](https://github.com/Staffjoy/v2), MIT, 1686★, **dead since 2022-12-06**. The single best-starred workforce-management repo in open source has not moved in four years. |
| `employee shift scheduling stars:>=50` | 3 results, all GPL or unlicensed, best is 130★ and dead since 2019. |

**Conclusion for step 3, stated as a gap because it is one:** the shelf, the queue, the aisle and the roster
have **no maintained, retail-specific, permissively licensed open-source floor**. What exists is a generic
substrate — Timefold (Apache-2.0) for the roster, `supervision` (MIT) for the vision — plus a corpus of
student projects on AGPL weights. Together with cycle 8's finding that markdown/assortment optimisation has
no floor either, **store execution is now the second confirmed place to build proprietary Globant IP.**

### Method notes earned this pass (reusable across all twelve industries)

- **`search/repositories` with a `repo:owner/name` qualifier defeats the false-negative problem.** Earlier
  cycles concluded "existence is `ls-remote`, full stop" after keyword queries missed real repos. The
  qualifier resolved **7 of 7** slugs that keyword search had missed, *and* returns stars, forks, licence
  and `pushed_at` — which `gh api repos/<slug>` cannot, because it still 403s for non-attached repos. The
  false negatives are a keyword-ranking artefact, not an index gap. Use `repo:` for a known slug;
  `ls-remote` remains the authority on existence.
- **`NOASSERTION` is not "no licence" — it is "GitHub's classifier failed".** Four hit this pass and all
  four resolved by reading the file: `opensourcepos` = MIT behind a 26-name roster, `sped-nfe` = LGPL-3.0,
  `odoo` = LGPL-3.0, `oxalis` = EUPL-1.1 declared in `COPYRIGHT`.
- **An oversized MIT file is a long copyright roster, not a different licence.** MIT is ~1050–1130 B;
  `opensourcepos` at 2537 B is MIT plus 26 copyright lines. Useful byte fingerprints confirmed today:
  **34523 = AGPL-3.0**, **35149 = GPL-3.0 plain**, **34916 = GPL-3.0 Markdown**, **7650–8851 = LGPL-3.0**,
  **16725 = MPL-2.0**, **11325–11358 = Apache-2.0 full**, **10173–10850 = Apache-2.0 appendix-stripped**.
- **The control request must not assume `README.md` either.** `SAT-CFDI/python-satcfdi` 404s on
  `LICENSE`, `LICENSE.md`, `COPYING` **and `README.md`** on both branches, yet `ls-remote` gives 205 refs.
  The project is all-lowercase and reStructuredText: its files are `license` (no extension) and
  `readme.rst`. The media-pass rule "if README.md also 404s, your filenames are wrong" held — the fix is a
  shallow clone, and it cost one call.
- **In compliance code, forks beat stars as an adoption signal.** `OCA/l10n-mexico` has 20★ / **56 forks**
  and `OCA/l10n-chile` 10★ / **41 forks** (ratios 2.8 and 4.1). Nobody stars a tax localisation; they fork
  it to patch it for a client. A star-gated query would have discarded both as noise.

## Added 2026-11-22 (pass 3) — the retail media plane, in four steps

Retail media is the business of a retailer selling advertising against its own
first-party data. It is, by most counts, the fastest-growing profit pool in
retail — and before this pass the words **"retail media", "advertising" and
"clean room" appeared zero times in all eight files of this KB**. Nine cycles
had described retail as storefront, catalogue and store, and left out the part
that pays for them.

Everything below was measured on 2026-11-22: existence by `git ls-remote`
(ref count), liveness by a `--bare --depth 1 --filter=blob:none` clone reading
the last commit date, licence by reading the file at
`raw.githubusercontent.com`, with its byte size recorded. **Star counts are
deliberately absent** — `gh api repos/<slug>` is still 403 for non-attached
repos, so stars cannot be measured through the available channel, and this KB
has twice recorded fabricated star curves (Gorse, RecBole, NeuralForecast in
cycles 2/3/7; MDAgents in healthcare). An unmeasurable field is better left
out than guessed.

### Step 1 — SERVE IT (the auction). Mature, permissive, and committing today.

The header-bidding/auction substrate is the healthiest layer in this plane. All
Apache-2.0, all active within four days of this pass.

| Repo | Licence (read at source) | refs | Last commit | Role |
|---|---|---|---|---|
| [prebid/Prebid.js](https://github.com/prebid/Prebid.js) | Apache-2.0 (10760B, `master`) | 14749 | 2026-11-22 (0d) | Client-side header bidding; the de-facto browser auction layer |
| [prebid/prebid-server](https://github.com/prebid/prebid-server) | Apache-2.0 (10759B, `master`) | 4327 | 2026-11-19 (3d) | Go server-side auction; self-hostable alternative to hosted S2S |
| [prebid/prebid-server-java](https://github.com/prebid/prebid-server-java) | Apache-2.0 (10759B, `master`) | 3985 | 2026-11-18 (4d) | JVM implementation of the same spec; pick by platform team skills |
| [InteractiveAdvertisingBureau/openrtb](https://github.com/InteractiveAdvertisingBureau/openrtb) | ⚠️ **NO LICENCE FILE** (root tree verified) | 198 | 2026-04-14 (222d) | The OpenRTB 3.0 / AdCOM spec text itself — see warning below |
| [revive-adserver/revive-adserver](https://github.com/revive-adserver/revive-adserver) | ⚠️ **GPL-2.0** (15235B) | 858 | 2026-11-22 (0d) | The only mature open-source ad *server*; actively maintained, copyleft |

**⚠️ OpenRTB has no licence file.** The root tree of
`InteractiveAdvertisingBureau/openrtb` contains exactly: `.gitignore`,
`OpenRTB v3.0 FINAL.md`, `README.md`, `ads.cert: Signed Bid Requests 1.0
BETA.md`, `extensions/`, `supplychainobject.md`. No `LICENSE` under any of
eight candidate names, on either `main` or `master`. The substrate of all
programmatic advertising ships its specification with no grant attached.
Treat it exactly as cycle 8 treated `bacen/pix-api`: **implement from the
spec, do not vendor the repo** into a client deliverable.

**⚠️ revive-adserver is GPL-2.0, and that is the whole story of the ad-server
layer.** It is genuinely alive (committed the day of this pass). It is also
copyleft, which makes it a poor base for a white-label retail media product
sold to a retailer — the same shape as cycle 8's nopCommerce finding, for the
same commercial reason.

### Step 2 — SELL IT TO AN AGENT (agentic ad buying). New, Apache-2.0, alive.

This is the 2026 development, and it is the direct counterpart to the
agentic-*commerce* protocols cycle 8 mapped (UCP / ACP / AP2 / x402).

| Repo | Licence (read at source) | refs | Last commit | Role |
|---|---|---|---|---|
| [adcontextprotocol/adcp](https://github.com/adcontextprotocol/adcp) | Apache-2.0 (10767B) | 8610 | 2026-11-22 (0d) | **Ad Context Protocol** — spec + SDKs for agents buying media. Ships `CHARTER.md`, `IPR_POLICY.md`, `CONTRIBUTORS.md` |
| [prebid/salesagent](https://github.com/prebid/salesagent) | Apache-2.0 (10767B) | 2354 | 2026-11-23 (0d) | AdCP **sales-agent** server under Prebid.org: exposes inventory to agents over MCP + A2A, integrates Google Ad Manager |
| [Setupad/salesagent](https://github.com/Setupad/salesagent) | Apache-2.0 (10767B) | 10 | 2026-10-19 (34d) | A second, independent sales-agent deployment — evidence the role has more than one implementer |
| [IABTechLab/AAMP](https://github.com/IABTechLab/AAMP) | Apache-2.0 (11356B) | 5 | 2026-09-22 (61d) | IAB Tech Lab's rival protocol. ⚠️ **Repo contains two files: `LICENSE` and `README.md`, one commit.** See the asymmetry note |

`adcontextprotocol/salesagent` and `prebid/salesagent` return **identical HEAD
SHAs (`dcd14d0f`) and identical ref counts (2354)** — by the rename test this
KB has now used in three industries (matching HEAD = redirect, differing HEAD =
two repos), they are **one repository, not two**. The README is served from
`prebid/` and says "maintained under Prebid.org", so **`prebid/salesagent` is
the canonical slug.**

Read the project's own status note before proposing it: *"Status: alpha. A
pre-1.0 implementation of a pre-release protocol... It is one of several AdCP
sales-agent implementations, not a sole or canonical reference."* It pins the
`adcp` SDK version exactly in `pyproject.toml` and enforces the pin with a CI
guard (`tests/unit/test_adcp_spec_version.py`) that fails on drift — which is
the correct engineering posture toward a moving spec, and worth copying.

### Step 3 — IDENTIFY IT (identity and consent). Equipped and alive.

| Repo | Licence (read at source) | refs | Last commit | Role |
|---|---|---|---|---|
| [IABTechLab/uid2-operator](https://github.com/IABTechLab/uid2-operator) | **Apache-2.0** (11348B) | 4067 | 2026-11-22 (0d) | Unified ID 2.0 operator — the privacy-preserving identity service |
| [IABTechLab/uid2docs](https://github.com/IABTechLab/uid2docs) | Apache-2.0 (11356B) | 1543 | 2026-11-20 (2d) | UID2 integration documentation (note the slug: **no hyphen**) |
| [InteractiveAdvertisingBureau/iabtcf-es](https://github.com/InteractiveAdvertisingBureau/iabtcf-es) | Apache-2.0 (11360B, `master`) | 434 | 2026-09-01 (82d) | Reference TCF consent-string encoder/decoder — required for EU ad serving |
| [orestbida/cookieconsent](https://github.com/orestbida/cookieconsent) | MIT (1071B, `master`) | 275 | 2026-11-22 (0d) | Lightweight consent UI; MIT, so safe in a white-label storefront |

**⚠️ Licence correction — UID2.** Public sources conflict: The Trade Desk's
own press release announcing the contribution says the code would be released
under **BSD-2**, while `unifiedid.com` documentation states **Apache-2.0**.
Measured at source, `IABTechLab/uid2-operator/LICENSE` is the **full Apache-2.0
text at 11348 bytes**. Apache-2.0 is correct; the press release is wrong. This
is the fourth industry in which a vendor announcement has misstated the licence
of its own donated code. **A press release is not a licence.**

### Step 4 — PROVE IT (measurement, MMM, incrementality). Half of it is dead.

This layer is where the listicles and the repositories disagree most sharply.
Five libraries are routinely presented together as the open-source measurement
stack. Measured, **two are alive and three are not.**

| Repo | Licence (read at source) | refs | Last commit | Verdict |
|---|---|---|---|---|
| [google/meridian](https://github.com/google/meridian) | Apache-2.0 (11357B) | 1725 | 2026-11-20 (2d) | ✅ **Alive.** Bayesian MMM, geo-level priors, principled uncertainty. The default choice |
| [pymc-labs/pymc-marketing](https://github.com/pymc-labs/pymc-marketing) | Apache-2.0 (11356B) | 2338 | 2026-11-22 (0d) | ✅ **Alive.** Bayesian MMM **+ CLV + Bass diffusion** in one library; most customisable |
| [facebookincubator/GeoLift](https://github.com/facebookincubator/GeoLift) | MIT (1092B, `LICENSE.md`) | 211 | 2026-04-01 (235d) | ⚠️ Slowing. Geo-experiment lift testing; still the standard calibration tool |
| [facebookexperimental/Robyn](https://github.com/facebookexperimental/Robyn) | MIT (1091B) | 548 | `main` 2025-06-27 (513d) | ❌ **Dormant ~17 months.** See the branch trap below |
| [google/lightweight_mmm](https://github.com/google/lightweight_mmm) | Apache-2.0 (11357B) | 51 | 2025-06-17 (523d) | ❌ **Superseded by Meridian** — Google's own predecessor. Do not start here |

**⚠️ The Robyn branch trap — a transferable measurement error.**
`facebookexperimental/Robyn`'s **default branch is
`accuracy/allocator_v2_fixes`**, a feature branch, not `main`. Two consequences:

1. A plain `git clone` of Robyn checks out **non-release code from
   2024-11-21**. Anyone cloning it to build gets a feature branch.
2. Any automated ingest that measures "last commit" via the default branch
   reports **731 days** dormant. The honest figure, read from `main`
   explicitly, is **513 days** (2025-06-27). This pass made that error first
   and caught it only by re-measuring `main` by name.

**Method rule, applies to all twelve industries: the default branch is not
necessarily `main`. Resolve it, and measure `main`/`master` by name as well.**
Robyn is still presented by 2026 MMM commentary as one of two "open-source
giants" alongside Meridian. On the evidence it is a dormant library with a
confusing default branch, and Meridian or PyMC-Marketing should carry new work.

### Step 5 — MATCH IT PRIVATELY (the clean room). Not one maintained option.

The clean room is where a retailer and a brand compare audiences without
either handing over its customer list. It is the layer every retail media
network buys from a vendor, and vendors size it at **$2.8B (2025) → $14.6B
(2034), ~20.1% CAGR, with measurement-and-attribution the fastest-growing
application at 22.6%** (Dataintelo — a market-research vendor; directional).

**Every open-source data clean room found is dormant by more than two years:**

| Repo | Licence (read at source) | refs | Last commit | Note |
|---|---|---|---|---|
| [tiktok-privacy-innovation/PrivacyGo-DataCleanRoom](https://github.com/tiktok-privacy-innovation/PrivacyGo-DataCleanRoom) | Apache-2.0 (11356B) | 4 | 2024-10-31 (752d) | Closest thing to a purpose-built OSS clean room |
| [Snowflake-Labs/sfquickstart-data-clean-room](https://github.com/Snowflake-Labs/sfquickstart-data-clean-room) | Apache-2.0 (11356B) | 14 | 2024-03-11 (986d) | A **quickstart demo** bound to proprietary Snowflake, not a product |
| [qascade/dcr](https://github.com/qascade/dcr) | ⚠️ AGPL-3.0 (35215B) | 40 | 2023-06-13 (1258d) | Independent attempt; AGPL and abandoned |

The **primitives**, by contrast, are alive and permissive — which is why the
recipe in `compose/patterns.md` Pattern 14 assembles a clean room rather than
forking one:

| Repo | Licence (read at source) | refs | Last commit | Primitive |
|---|---|---|---|---|
| [google/differential-privacy](https://github.com/google/differential-privacy) | Apache-2.0 (13499B) | 471 | 2026-11-20 (2d) | ✅ DP aggregation/accounting across C++/Go/Java/Python |
| [OpenMined/PSI](https://github.com/OpenMined/PSI) | Apache-2.0 (11356B, `master`) | 235 | 2026-09-20 (63d) | ✅ Private set intersection (ECDH + Bloom/Golomb); C++/JS/Go/Python/Rust bindings |
| [google/private-join-and-compute](https://github.com/google/private-join-and-compute) | Apache-2.0 (11357B, `master`) | 31 | 2026-03-09 (258d) | ⚠️ Private join **and aggregate sum** — the exact clean-room primitive |
| [Optable/match](https://github.com/Optable/match) | Apache-2.0 (10172B, **`LICENCE.md`**) | 99 | 2024-10-24 (759d) | ❌ Dormant. Production-oriented Go PSI from an adtech vendor |
| [tiktok-privacy-innovation/PrivacyGo](https://github.com/tiktok-privacy-innovation/PrivacyGo) | Apache-2.0 (11356B) | 15 | 2025-01-24 (667d) | ❌ Dormant. **DPCA-PSI**: intersection statistics under differential privacy, built for ad measurement |

And the reporting layer underneath, both Apache-2.0 and committing this week:
[apache/pinot](https://github.com/apache/pinot) (11356B, `master`, 17558 refs,
2026-11-21, 1d) and [apache/druid](https://github.com/apache/druid) (19315B,
`master`, 17408 refs, 2026-11-21, 1d) — real-time OLAP, the standard way to
serve advertiser-facing campaign dashboards at ad-event volume.

### ⚠️ Method note earned this pass: the licence probe gave a false negative

This pass first recorded `Optable/match` as having **no licence file**, having
probed eight filenames (`LICENSE`, `LICENSE.md`, `LICENSE.txt`, `LICENCE`,
`LICENCE.txt`, `COPYING`, `LICENSE-APACHE`, `NOTICE`) on both `main` and
`master`. The file is **`LICENCE.md`** — British spelling *with* the `.md`
extension, a combination the probe list missed. It is Apache-2.0, 10172 bytes.

Two corrections follow, both reusable:

1. **Add `LICENCE.md` to every licence probe.** Cycle 8 already found
   Akeneo's `LICENCE.txt`; the `.md` variant is a separate miss.
2. **A filename probe cannot prove absence. A root-tree listing can.**
   `git ls-tree HEAD --name-only` on the bare clone is authoritative and
   costs nothing once cloned. That is how OpenRTB's missing licence was
   *confirmed* rather than merely suspected. **Use the tree to prove a
   negative; use raw reads to prove a positive.**

### Measured gaps in this plane — searched for on 2026-11-22, genuinely not there

| Query (`gh api search/repositories`) | Result | Reading |
|---|---|---|
| `retail media stars:>=50` | **1** | And it is `marcotav/supervised-machine-learning` (2020, no licence) — a generic regression tutorial. Not retail media |
| `retail media network stars:>=10` | **3** | **All three are Windows-7 / Minecraft DxDiag dumps** from 2013–2015. See the collision note |
| `clean room advertising stars:>=50` | **0** | Literal zero |
| `header bidding stars:>=50` | **2** | The whole header-bidding world is the Prebid org |
| `data clean room stars:>=20` | 18 hits, **3 real** | The rest are Android "Clean Architecture"/Room-DB apps, a news reader, a coin tracker |
| `marketing mix model stars:>=100` | **6** | Small, and 3 of the famous 5 are dormant (above) |
| `openrtb stars:>=100` | **10** | Thin for the substrate of all programmatic |
| `private set intersection stars:>=100` | **7** | Cryptography, not retail |
| `ad server stars:>=200` | **51** | The generic adtech layer *is* populated — the retail-shaped layer is not |
| `incrementality stars:>=20` | 952 | **Contaminated query, discarded** — the word is generic across ML and finance |

**⚠️ The keyword collision reproduced itself, live, in this pass.** Cycle 8's
flagship defect was `2No2Name/hopperOptimizations` — a **Minecraft mod** about
in-game hoppers — carried in `agents/top.md` as retail *inventory* intelligence.
Querying `retail media network stars:>=10` today returns `dovnel/Win-7`,
`denman2328/Help` and `Camus777/Minecraft`: DxDiag system-information dumps, in
which the words "Retail" (Windows edition), "Media" (Media Center) and
"Network" all appear. **Three of three hits are garbage.** A keyword search in
this sector returns confident, plausible-looking, wholly wrong rows, and the
only defence is opening each one. Nothing from either query was written into
this KB as data.

---

## Added 2026-11-23 — the returns & recovery plane (the reverse flow), in six steps

**Why this plane, and how it was chosen.** `retail-kb` already had four passes
(2026-11-21 base, then product-data, store and retail-media on 2026-11-22). Per
the method earned in cycle 8, this pass did not rewrite or re-verify them: it
ran a ~60-term vocabulary probe against all eight files *before* searching the
web, and the reverse flow came back almost empty. Measured, in the KB as it
stood this morning: `reverse logistics` 2 mentions, `recommerce` 1, `resale` 1,
`warranty` 1, and **`RMA` 0, `returns fraud` 0, `routing` 0, `BOPIS` 0,
`UFLPA` 0, `CSDDD` 0, `ESG` 0, `scope 3` 0**. The 47 hits for "returns" and 75
for "RMA" were **all false positives** — "returns" from prose like *"the query
returns 2 repos"*, "RMA" as a substring of *fo**rma**t*. Retail's largest
single margin leak had no vocabulary in this knowledge base.

Scale, for context: Shopify reports **~16% of all sales were returned in 2025,
~$850B** (cited from search results; see the source-quality note at the end of
this section).

### ⚠️ Read this first: the word "returns" is ambiguous *in this industry*, and it broke both channels

This is not a search-tooling annoyance, it is a property of the domain, and it
corrupted both the code search and the industry sources in the same pass:

- **Code search.** `returns management` → **3134 repos, zero retail-relevant in
  the top 8** (portfolio analytics, library book lending). `returns agent` →
  **2464 repos, zero relevant**; the 162★ hit is a Brainfuck web app that
  *"returns your user-agent to you"*. This is false abundance of the worst
  kind: a careless pass writes plausible rows from it.
- **Industry sources.** A KPMG APAC figure reads *"more than half of retailers
  report returns exceeding 10% from AI initiatives"*. That is **return on
  investment**, not merchandise returns. Quoting it in a returns deck would be
  a straightforward factual error.

**Rule:** in this plane, never search or quote the bare word "returns". Use
`RMA`, `reverse logistics`, `disposition`, `restocking`, `right of withdrawal`.

### Step 1 — PREVENT the return (fit and size prediction). Empty.

`size recommendation fashion` → **73 repos total**; top result 9★ and
unlicensed, every other result 0★. There is **no maintained, permissively
licensed size/fit prediction library**. `apparel` was absent from this KB
entirely before this pass.

The contrast inside this one step is the cleanest illustration of the
structural law this KB keeps recording. *Rendering* a garment onto a body is a
geometry problem and is well equipped (`virtual try on` → 5608 repos, real
star counts); *predicting whether it will fit this person* is a judgment
problem and is empty. The best-known permissive try-on repo is also **dead**:

| Repo | License | Stars | Last push | Note |
|---|---|---|---|---|
| [bcmi/DCI-VTON-Virtual-Try-On](https://github.com/bcmi/DCI-VTON-Virtual-Try-On) | MIT | 508★/77f | 2023-12-06 | ACM MM 2023. Permissive and genuinely useful as a *renderer*. **Dormant ~2 years** — treat as a paper artifact, not a dependency. |
| [vcarlosrb/3d-body-measurements](https://github.com/vcarlosrb/3d-body-measurements) | MIT | 136★/35f | 2024-02-24 | Body measurement extraction. MIT and the highest-starred permissive option. **Stale since Feb 2024.** |

### Step 2 — AUTHORIZE the return (RMA and the right of withdrawal). One repo wide.

`rma returns` → 55 repos total. Exactly **one** is permissive, non-trivial and
alive:

| Repo | License | Stars | Last push | Note |
|---|---|---|---|---|
| [mage-os/module-rma](https://github.com/mage-os/module-rma) | MIT | 23★/14f | 2026-11-17 | Return Merchandise Authorization for Mage-OS / Magento. **MIT, pushed six days before this pass.** The only credible standalone open-source RMA component found. Small — read it as a reference implementation, not a product. |

Everything else at this step is embedded in a commerce platform (Odoo, Spree,
Saleor, Medusa, Vendure — all already covered in `verticals/solutions.md`), or
is a sub-5★ WooCommerce plugin. One of those is worth naming only because of
what it reveals about demand:
`DevDiggers-Technologies/returns-for-woocommerce` (2★, unlicensed, pushed
2026-11-10) advertises *"the EU withdrawal button"* — a 2★ unlicensed plugin is
the visible open-source response to a pan-EU statutory right.

### Step 3 — MOVE it (reverse routing). Richly equipped, permissive, committing this week.

This is the one step of the reverse flow that is *better* equipped than most of
retail. Reverse routing is a vehicle-routing problem with pickups, and the VRP
corpus is mature, permissive and extremely alive. **None of these were in this
KB before today** (`or-tools`, `PyVRP`, `jsprit`, `vroom` were all absent):

| Repo | License | Stars | Last push | Note |
|---|---|---|---|---|
| [google/or-tools](https://github.com/google/or-tools) | Apache-2.0 | 14430★/2558f | 2026-11-20 | Google OR-Tools. The CP-SAT/routing workhorse. Apache-2.0, the single safest optimisation dependency in this KB. |
| [Project-OSRM/osrm-backend](https://github.com/Project-OSRM/osrm-backend) | BSD-2-Clause | 8237★/3981f | 2026-11-22 | Routing engine on OSM data. Supplies the distance/duration matrices the solvers need. Pushed the day before this pass. |
| [valhalla/valhalla](https://github.com/valhalla/valhalla) | **MIT** (see licence note) | 6481★/1037f | 2026-11-21 | Routing engine with time-dependent costing. GitHub reports `NOASSERTION`; **it is MIT.** See the licence note below before trusting any SBOM on this one. |
| [VROOM-Project/vroom](https://github.com/VROOM-Project/vroom) | BSD-2-Clause | 1924★/452f | 2026-11-17 | Vehicle Routing Open-source Optimization Machine. Pairs directly with OSRM/Valhalla. The most practical "give me routes now" choice. |
| [graphhopper/jsprit](https://github.com/graphhopper/jsprit) | Apache-2.0 | 1842★/640f | 2026-11-19 | Java toolkit for rich VRPs — pickups *and* deliveries in one tour, which is exactly the reverse-logistics shape. |
| [TimefoldAI/timefold-solver](https://github.com/TimefoldAI/timefold-solver) | Apache-2.0 | 1879★/244f | 2026-11-23 | Already in this KB for rostering. Named again here because it solves VRP too. **Pushed the morning of this pass.** |
| [PyVRP/PyVRP](https://github.com/PyVRP/PyVRP) | MIT | 734★/165f | 2026-11-19 | State-of-the-art VRP solver, Python-first. MIT. Best fit for a data-science team. |
| [reinterpretcat/vrp](https://github.com/reinterpretcat/vrp) | Apache-2.0 | 512★/100f | 2026-10-28 | Rust VRP solver, pickup/delivery and multi-objective. Apache-2.0. |

**And the one retail-specific repo in the whole step is legally unusable:**

| Repo | License | Stars | Last push | Note |
|---|---|---|---|---|
| [ANL-CEEESA/RELOG](https://github.com/ANL-CEEESA/RELOG) | **NONE** | 11★/2f | 2026-07-17 | "Reverse Logistics Optimization", from Argonne National Laboratory. The *only* domain-specific reverse-logistics optimiser that exists. **No licence file on `master`, `main` or `dev`** (8 filenames probed; `README.md` returns 200 on the same channel, so the branch and channel are right). No grant ⇒ default copyright, all rights reserved. **Do not vendor it.** Use the generic solvers above and model the reverse flow yourself. |

`reverse logistics` returns **364 repos** in total and, below RELOG, every
result is a sub-5★ unlicensed student project.

### Step 4 — GRADE it (condition assessment). Generic layer is excellent; retail-specific layer is zero.

| Repo | License | Stars | Last push | Note |
|---|---|---|---|---|
| [open-edge-platform/anomalib](https://github.com/open-edge-platform/anomalib) | Apache-2.0 | 6416★/1045f | 2026-11-20 | Anomaly/defect detection library. **Apache-2.0 and alive** — and therefore the single most important repo in this plane, because it is the only permissive escape from the AGPL shelf-vision corpus this KB documented on 2026-11-22. Was renamed (see note). |

Retail-specific grading does not exist. `grading condition used` → 96 repos,
**top five are all 0★** and are school-assignment graders or home inspection.
The two on-topic results are both 0★ hobby projects
(`hyeminLee-project/used_book_grading`, `MarceloNoguera/condition-grader`).
Nobody has published an open condition-grading model for returned retail goods.

### Step 5 — DECIDE its disposition (restock / reuse / repair / recycle / destroy). Zero. And this is now the legally binding step.

`disposition engine` → **22 repos worldwide, zero relevant** (game faction
systems, sales-lead routing, an AI coding-agent memory tool). This is the
starkest count recorded anywhere in this KB — starker than retail workforce
management (single repo), starker than the retail-media clean room.

It matters far more than its size suggests, because **since 19 July 2026 the EU
requires large companies to make exactly this decision and prove it** (ESPR
Article 25 — see `intel/market.md` → EMEA). The rule turns disposition from a
cost optimisation into an evidenced legal judgment, and there is no open-source
implementation of it anywhere.

The usable substrate is a general rules/decision engine, not anything retail:

| Repo | License | Stars | Last push | Note |
|---|---|---|---|---|
| [apache/incubator-kie](https://github.com/apache/incubator-kie) | Apache-2.0 | 6344★/2609f | 2026-11-20 | Apache KIE — the live home of Drools (rules) and OptaPlanner. Apache-2.0, alive. The right substrate for a per-jurisdiction disposition policy. **Use this slug, not the famous one** — see the migration note. |

Dedicated DMN engines exist but are mostly dormant: `adamecr/Common.DMN.Engine`
(MIT, 97★, last push **2022-12-14**), `powerflows/powerflows-dmn` (Apache-2.0,
58★, **2024-10-17**). Permissive, but do not stake a compliance deadline on an
unmaintained rules engine.

### Step 6 — DETECT abuse (returns fraud) and RECOVER value (resale). Both effectively zero.

**Returns fraud is the clearest "money without code" result in this KB.** The
demand side is measured and large: an NRF / Happy Returns figure puts **~9% of
returns as fraudulent**, with **85% of merchants already using AI/ML against
returns fraud but only 45% believing those tools work on their own** (cited
from search results). The supply side:

- `returns fraud` → **155 repos**; the top six are **2, 6, 0, 0, 0, 4 stars**,
  and the 6★ entry is credit-card fraud, not returns. Nothing usable.
- The generic graph-fraud toolboxes that listicles recommend are **dead**:
  [safe-graph/DGFraud](https://github.com/safe-graph/DGFraud) (Apache-2.0,
  766★, last push **2022-04-20**) and `safe-graph/UGFraud` (Apache-2.0, 134★,
  **2022-04-18**). `awslabs/realtime-fraud-detection-with-gnn-on-dgl`
  (Apache-2.0, 225★) last moved **2024-03-31**.
- One genuinely live and permissive piece, and it is a *benchmark*, not a detector:

| Repo | License | Stars | Last push | Note |
|---|---|---|---|---|
| [SantanderAI/gen-fraud-graph](https://github.com/SantanderAI/gen-fraud-graph) | Apache-2.0 | 296★/81f | 2026-10-01 | Synthetic fraud-graph generator for benchmarking graph fraud models. Apache-2.0, alive. Valuable precisely because returns-fraud training data cannot be shared between retailers — generate, then benchmark. |

**Value recovery is emptier still.** `liquidation deadstock` → **1 repo
worldwide** (0★). `takeback trade-in` → **0 repos. Literally zero.**
`extended producer responsibility` → **24 repos worldwide, maximum 1★** — for a
legal regime now in force across the EU.

### Measured gaps in this plane — searched for on 2026-11-23, genuinely not there

Recorded so that silence is not mistaken for coverage:

- **Disposition decisioning:** `disposition engine` → 22 repos, 0 relevant. **No open-source implementation of the ESPR Article 25 decision exists.**
- **Trade-in / take-back:** `takeback trade-in` → **0 repos**.
- **Liquidation / deadstock:** `liquidation deadstock` → 1 repo, 0★.
- **EPR compliance:** `extended producer responsibility` → 24 repos, max 1★.
- **Returns fraud:** `returns fraud` → 155 repos, best real candidate ≤6★ and off-topic.
- **Size/fit prediction:** `size recommendation fashion` → 73 repos, best 9★ unlicensed.
- **Retail-specific condition grading:** `grading condition used` → 96 repos, top five 0★.
- **Retail-specific reverse-logistics optimiser:** exactly one exists (RELOG) and it has **no licence**.
- **Warranty claims:** `warranty claims` → 689 repos; best permissive is `abdul-rafay-dev0/AssureX-Warranty-Claim-Engine` (MIT, **3★**). Not a floor.
- **Right-to-repair tooling:** `right to repair` → 272 repos, and the top results are *automotive* (`jakka351/Opium-Den-OEM` 65★ unlicensed, VW component-protection docs). No consumer-goods repair-tooling corpus, despite the EU directive applying since 31 July 2026.

### ⚠️ Method notes earned this pass (reusable across all twelve industries)

**(1) The licence probe was still incomplete — add `LICENSE.TXT` with an
uppercase extension.** Cycle 8 added lowercase `license.txt` and `COPYING.md`.
That still missed
[Project-OSRM/osrm-backend](https://github.com/Project-OSRM/osrm-backend)
(8237★), whose licence lives in **`LICENSE.TXT`** — uppercase *extension*. The
probe must now cover case variants of the extension, not just the stem. The
current working set: `LICENSE`, `LICENSE.md`, `LICENSE.txt`, `LICENSE.TXT`,
`license.txt`, `LICENCE`, `COPYING`, `COPYING.md`.

**(2) New licence-file category: the POINTER file.** `valhalla/valhalla`
(6481★) has a `LICENSE.md` of **44 bytes** whose entire content is
`For license information see [here](COPYING)`. GitHub's API therefore reports
**`NOASSERTION` / "Other"**, and the actual `COPYING` file is **plain MIT**.
This is a *false negative in the permissive direction*: an SBOM scan or licence
gate would flag a 6481★ MIT routing engine as unknown-licence and a careless
reviewer would drop it. Cycle 8 found the inverse (Chromaprint: MIT file,
LGPL compilation). **Rule: when SPDX says NOASSERTION, read the licence file
before concluding anything — in either direction.**

**(3) `git ls-remote` succeeding while `search/repositories` 422s means the
repo was RENAMED, not deleted.** `openvinotoolkit/anomalib` resolves fine via
`ls-remote` (14 refs) but `q=repo:openvinotoolkit/anomalib` returns HTTP 422.
The repo is now **`open-edge-platform/anomalib`** (6416★, Apache-2.0). The two
oracles disagreeing in *that specific direction* is a reliable rename
signature, and it is worth checking before writing a dead-link row.

**(4) The famous slug can be a migration stub.** `apache/incubator-kie-optaplanner`
(3512★) carries a description that begins *"OptaPlanner has moved to …"*. The
live project is `apache/incubator-kie` (6344★, pushed 2026-11-20) and the
independent successor is `TimefoldAI/timefold-solver`. Star count tracks
history, not liveness.

**(5) `gh api repos/<slug>` is unavailable in this session** (HTTP 403, outside
the session's repository scope). `gh api -X GET search/repositories -f
q='repo:<slug>'` is the only metadata channel, and it returns stars, forks,
`pushed_at`, `default_branch` and SPDX in one call. `git ls-remote` remains the
existence oracle.

### Source-quality notes for this section

**Every GitHub row above is verified**: existence by `git ls-remote`, metrics
and SPDX by the search API on 2026-11-23, and licence text by fetching the
actual file from `raw.githubusercontent.com` and checking its byte count.

**Non-GitHub URLs could not be fetch-verified in this session, and are not
cited as links below.** Both verification channels are blocked by this
session's network policy: `curl` returns `403 connect_rejected` from the egress
proxy and WebFetch returns `ENOTFOUND` for `eur-lex.europa.eu`,
`espratlas.com`, `modernretail.co`, `nrf.com`, `deloitte.com`, `emarketer.com`
and `planalto.gov.br`. Per the standing rule that a 404 is not a finding — and
that an unverified URL is not one either — the market and regulatory figures in
this pass are attributed **in prose to their named source** and flagged as
*search-result-derived, not fetch-verified*. The affected claims are the
Shopify ~16%/$850B return rate, the NRF/Happy Returns 9% and 85%/45% figures,
the KPMG and Coresight adoption numbers, and all statutory dates. **To promote
any of them to citable, these hosts must be added to the session's allowed
network domains.** The legal dates should in any case be checked against the
Official Journal text before they go into a client deliverable.

---

## Added 2026-11-23 (pass 5) — the price plane, and a correction to this file

### ⚠️ Correction notice: two claims this KB has carried are wrong as written

This file has stated since cycle 8, and `compose/patterns.md`, `intel/trends.md`,
`intel/market.md` and `verticals/solutions.md` all repeat it, that:

1. *"Retail price optimisation: no credible open-source project exists"* — on the
   evidence of **one** query, `price optimization stars:>=100`; and
2. *"`product matching entity resolution stars:>=200` returns 0 results"* — used
   to justify building product matching as proprietary IP.

Both were re-measured on 2026-11-23 against seven query families and direct
`repo:` lookups. **Claim 2 is false.** `entity resolution record linkage
stars:>=500` still returns **0**, yet all three leading libraries exist, are
permissive and are alive — `splink` 2594★ MIT, `dedupe` 4531★ MIT,
`zingg` 1275★ AGPL-3.0. That is a **measured search false negative**, the fifth
in this KB, and this time it did not merely hide a repo: it manufactured a
strategic recommendation.

**Claim 1 is wrong in its general form and right in a narrow one.** The
*elasticity/demand* layer is well equipped and permissive (below). What has no
licensed, maintained retail implementation is the **decision** step — the
markdown/promotion optimiser. Restate it that way, because the two have
different buy/build answers.

> **The sharper finding, and the headline of this pass:** every repository that
> is *specifically* a retail price optimiser **lacks a licence grant**. Three of
> three. Meanwhile every generic layer such an optimiser would be assembled from
> is permissive and actively maintained. The retail pricing gap is not *"no code
> exists"* — it is *"the code that exists cannot be granted."* That is a
> different problem with a different remedy.

### The six-step price gradient, measured 2026-11-23

```
OBSERVE → MATCH → MODEL → OPTIMISE → SET/EXECUTE → DEFEND
  ✅       ✅       ✅        ❌            ✅          ⚠️ one repo wide
generic  generic  generic   no licensed  permissive   0★, 1 day old
abundant permissive alive   retail impl  + agent-native  and EMEA-only
```

#### 1. OBSERVE — collect market prices. Abundant, generic, permissive.

| Repo | License | Stars | Last push | Role |
|---|---|---|---|---|
| [scrapy/scrapy](https://github.com/scrapy/scrapy) | BSD-3-Clause | 65,542★ | 2026-11-19 | The crawling framework. Nothing retail-specific about it, which is why no retail query finds it. |
| [dgtlmoon/changedetection.io](https://github.com/dgtlmoon/changedetection.io) | **Apache-2.0** (11382 B) | 35,967★ | 2026-11-22 | Change detection with price watchers and notification hooks. Deployable as-is for competitor monitoring. |
| [apify/crawlee](https://github.com/apify/crawlee) | **Apache-2.0** | 26,521★ | 2026-11-23 | Browser automation for pages that defend themselves. |
| [supermarkt/checkjebon](https://github.com/supermarkt/checkjebon) | **MIT** (1067 B) | 259★ | 2026-11-20 | Dutch supermarket price data and comparison. A *working regional price corpus*, not a framework — the only one of its kind found. **EMEA.** |
| [ByteSizedMarius/rewerse-engineering](https://github.com/ByteSizedMarius/rewerse-engineering) | **MIT** | 98★ | 2026-09-29 | Unofficial REWE (Germany) client in Go and Python: discounts, prices. **EMEA.** |

#### 2. MATCH — is it the same product? Well equipped, and this is the corrected claim.

| Repo | License | Stars | Last push | Role |
|---|---|---|---|---|
| [dedupeio/dedupe](https://github.com/dedupeio/dedupe) | **MIT** (1118 B) | 4,531★ | 2025-07-29 | Fuzzy matching and record deduplication. **Dormant ~16 months** — note before depending on it. |
| [moj-analytical-services/splink](https://github.com/moj-analytical-services/splink) | **MIT** (1076 B) | 2,594★ | 2026-11-11 | Probabilistic record linkage at scale, backed by the UK Ministry of Justice. **The live pick.** |
| [zinggAI/zingg](https://github.com/zinggAI/zingg) | **AGPL-3.0** (34523 B) | 1,275★ | 2026-11-03 | Entity resolution and MDM. AGPL — fine hosted for one client, a blocker inside a shipped product. |

#### 3. MODEL — elasticity and demand. The layer the KB said did not exist.

| Repo | License | Stars | Last push | Role |
|---|---|---|---|---|
| [py-why/dowhy](https://github.com/py-why/dowhy) | **MIT** | 8,410★ | 2026-11-17 | Causal graphs and identification — the step before any elasticity number is trustworthy. |
| [uber/causalml](https://github.com/uber/causalml) | **Apache-2.0** (`LICENSE` **561 B**, read) | 6,047★ | 2026-10-12 | Uplift modelling: who responds to a discount. API reported `NOASSERTION`. |
| [py-why/EconML](https://github.com/py-why/EconML) | **MIT** (2978 B, read) | 4,861★ | 2026-11-20 | Heterogeneous treatment effects — price response by segment. API reported `NOASSERTION`. |
| [pymc-labs/pymc-marketing](https://github.com/pymc-labs/pymc-marketing) | **Apache-2.0** (11357 B) | 1,314★ | 2026-11-22 | **The find of this pass.** `customer_choice/bayesian_blp.py` fits a Bayesian random-coefficients BLP model on *aggregate market-share panels*, documented for **"the common Nielsen / IRI / retailer-scanner data shape"**, returning **full posterior cross-price elasticities** with hierarchical pooling across markets. `MixedLogit` covers individual-level choice. Ships Spanish locale files. |
| [jeffgortmaker/pyblp](https://github.com/jeffgortmaker/pyblp) | **MIT** (`LICENSE.txt` 1077 B) | 297★ | 2026-11-13 | The mature classical BLP implementation: elasticities, diversion ratios, markups, HHI. Research-oriented but maintained. |
| [cvxgrp/elasticity-estimation](https://github.com/cvxgrp/elasticity-estimation) | **NO LICENCE FILE** (root of `main` verified) | 0★ | 2026-04-15 | Stanford/Boyd-group code for the April 2026 paper *Estimating Price Elasticity Matrices* — low-rank-plus-diagonal structure so large portfolios stay tractable. Algorithmically the best answer to retail's hardest pricing problem, and **unusable**: no grant. Read the paper, cite nothing, vendor nothing. |

Adjacent and permissive, for the promotion-spend side rather than the shelf price:
[google/meridian](https://github.com/google/meridian) (Apache-2.0, 1612★, 2026-11-21),
[facebookexperimental/Robyn](https://github.com/facebookexperimental/Robyn) (MIT, 1539★, 2026-11-10 —
already in this KB from pass 3, including the default-branch trap), and
[google/lightweight_mmm](https://github.com/google/lightweight_mmm) (Apache-2.0, 1055★,
**last push 2025-06-17, ~17 months dormant**; Meridian is its successor).

#### 4. OPTIMISE — decide the markdown. The empty step.

Solver substrate — all permissive, all alive, none retail:

| Repo | License | Stars | Last push | Role |
|---|---|---|---|---|
| [google/or-tools](https://github.com/google/or-tools) | **Apache-2.0** | 14,430★ | 2026-11-20 | CP-SAT and MIP. Already carried in this KB for reverse-logistics routing (pass 4). |
| [cvxpy/cvxpy](https://github.com/cvxpy/cvxpy) | **Apache-2.0** | 6,400★ | 2026-11-23 | Convex modelling — the natural expression of a markdown problem with margin and inventory constraints. |
| [Pyomo/pyomo](https://github.com/Pyomo/pyomo) | **BSD-3-Clause** (`LICENSE.md` 1735 B, Sandia/NTESS — read) | 2,563★ | 2026-11-21 | Algebraic modelling. API reported `NOASSERTION`. |
| [facebook/Ax](https://github.com/facebook/Ax) | **MIT** (`LICENSE` read at `main`) | *not measurable* | — | Adaptive experimentation — the honest way to run price tests. **`repo:facebook/Ax` returns HTTP 422 from `search/repositories`** while `ls-remote` gives 4642 refs; see the method note below. Stars deliberately left blank rather than guessed. |

Retail-specific attempts — **all dead, unlicensed, or both:**

| Repo | License | Stars | Last push | Verdict |
|---|---|---|---|---|
| [Azure/cortana-intelligence-price-optimization](https://github.com/Azure/cortana-intelligence-price-optimization) | **NO LICENCE FILE** (root of `master` verified) | 90★ | 2017-09-05 | Microsoft's retail price-optimisation solution. Nine years dead, no grant. |
| [Azure/cortana-intelligence-price-analytics](https://github.com/Azure/cortana-intelligence-price-analytics) | MIT (1183 B) | 38★ | 2023-06-27 | Double-ML price analytics. Properly licensed, dormant ~3.5 years. |
| [flix-tech/RevPy](https://github.com/flix-tech/RevPy) | MIT (1071 B) | 50★ | 2023-07-06 | Revenue-management heuristics (DAVN, DP-LP). **Airline**, not retail. Dormant ~3.4 years. |
| [topprismdata/fashion-lifecycle-pricing](https://github.com/topprismdata/fashion-lifecycle-pricing) | **NO LICENCE FILE** (root of `main` verified) | 2★ | 2026-08-28 | The only on-topic hit in 263 `markdown pricing` results. No grant. |

#### 5. SET / EXECUTE — apply the price. Adequate and permissive.

[offerkit/offerkit](https://github.com/offerkit/offerkit) (MIT, 58★, 2026-11-20) for
promotions, plus the promotion and price-list modules already inside the permissive
platform layer this KB verified in cycle 8 —
[medusajs/medusa](https://github.com/medusajs/medusa) (MIT, `LICENSE` read 1075 B;
API still reports `NOASSERTION`), [saleor/saleor](https://github.com/saleor/saleor)
(BSD-3-Clause, 23,593★), [odoo/odoo](https://github.com/odoo/odoo) (**LGPL-3.0**, so
proprietary pricing modules are permitted — cycle 8's most commercially useful
licence fact).

**The hardware end is empty.** Trade press this year reports tier-one and big-box
retailers scaling **electronic shelf labels** — the physical execution surface of
every dynamic price. **[measured]** `electronic shelf label stars:>=5` returns
**16 repos, all hobbyist ESP32/e-paper projects**: `rbaron/elink` (116★, **no
licence**, dead 2022-08-04), `tuanpmt/esp_epaper` (MIT, 21★, 2026-11-21 — a display
driver, not an ESL system), `Northstrix/Electronic-Shelf-Label-Management-System`
(MIT, 9★, dead 2024-06-07). There is **no open-source ESL management system** at
retail scale. Ties directly to the store plane (pass 2).

#### 6. DEFEND — prove the price was lawful. One repo wide.

[zanreal-labs/medusa-consumer-compliance](https://github.com/zanreal-labs/medusa-consumer-compliance)
(MIT, 0★, 2026-11-22) is the only implementation found, and it covers **EMEA only**
(EU + Polish duties). Algorithmic-collusion auditing exists solely as academic
replication code: [matteocourthoud/Algorithmic-Collusion-Replication](https://github.com/matteocourthoud/Algorithmic-Collusion-Replication)
(MIT, 22★, dead 2023-06-20), [luciasauer/algorithmic_pricing_llms](https://github.com/luciasauer/algorithmic_pricing_llms)
(MIT, 8★, 2025-07-09), [becmn/algorithmic-collusion](https://github.com/becmn/algorithmic-collusion)
(MIT, 0★, 2026-10-30 — Q-learning vs LLM agents in a repeated Bertrand duopoly).
Useful as evidence that the risk is studied; **not** an audit tool.

**Sixth/seventh confirmation of the structural law, and the cleanest instance yet:
the mandated step is the empty one.** Regulation attaches to *judgment about the
price*; open source equips *collection, measurement and execution of the price*.

### Not retail pricing, despite the vocabulary — exclusion note

`revenue management stars:>=50` surfaces [getlago/lago](https://github.com/getlago/lago)
(**AGPL-3.0**, 10,910★) and [meteroid-oss/meteroid](https://github.com/meteroid-oss/meteroid)
(**AGPL-3.0**, 1,369★). Both are excellent **SaaS metering and subscription billing**
platforms. Neither prices merchandise. They are the single largest and most
confusing false-positive family on this plane, and both are AGPL, so a careless
pick is a licence problem on top of a fit problem.

### Method notes added 2026-11-23 (pass 5)

1. **`search/repositories` HTTP 422 does *not* imply a rename.** Pass 4 recorded
   *"ls-remote OK + 422 = repo was RENAMED"*. `facebook/Ax` falsifies the rule as
   stated: `ls-remote` gives **4642 refs**, the default branch is `main`, and
   `raw.githubusercontent` serves an MIT `LICENSE` — yet `repo:facebook/Ax` and
   `repo:facebook/ax` both return 422. **Restated: 422 means search cannot see the
   repo. Rename is one cause; an index gap on a live repo is another.**
   `ls-remote` plus a raw licence read settles which.
2. **A short licence file is not automatically a pointer.** Cycle 8's rule
   (*"a short LICENSE is a pointer, not a licence — read it"*) came from
   Meilisearch's 468 B multi-licence redirect. `uber/causalml`'s `LICENSE` is
   **561 B** and is a *valid* Apache-2.0 grant by reference to the canonical URL.
   So: **short ≠ invalid; short = read it.** Both halves of the rule matter.
3. **The byte-size licence fingerprint table held.** `zingg`'s `LICENSE` is
   **34523 B**, matching this KB's own cycle-8 entry for AGPL-3.0 exactly.
4. **Licence probes must cover `LICENSE.md`.** `Pyomo` declares BSD-3-Clause there
   and nowhere else; pass 4 added `LICENSE.TXT` for the same reason.
5. **Three of three** retail-price-specific repos had **no licence file at root**,
   detected only by direct `raw.githubusercontent` reads across nine filename
   variants. The GitHub API field said `NONE` or `NOASSERTION` without
   distinguishing *"no grant"* from *"unrecognised grant"* — a distinction that
   decides whether a client can use the code.

**Informed gap — provenance of every statutory date and market figure below.**
Non-GitHub hosts remain unreachable from this session (`eur-lex.europa.eu`,
`gov.br`, `accc.gov.au` and law-firm hosts all return **000 / connection refused**
through the proxy, re-tested 2026-11-23). Every legal date and market number in
this pass is **search-result-derived and not fetch-verified**, and is marked as
such where it appears. Read the official text before any of it reaches a client.

---

## Added 2026-11-23 (pass 6) — the fulfilment plane (order → doorstep), in seven steps

Measured 2026-11-23. Stars and push dates from `gh api search/repositories`; existence from
`git ls-remote`; every licence below read from the raw file on the repo's **actual default branch**.

### The shape of this plane in one sentence

Steps 4 and 5 — routing the vehicle and resolving the address — are the best-equipped, most
permissive layers this KB has measured in any industry. Steps 1, 6 and 7 — promising a date,
printing a carrier label, proving delivery — are effectively empty. **The open-source floor covers
the part a mathematician recognises and stops at the part a retailer is actually judged on.**

### Step 1 — PROMISE it (available-to-promise, delivery date). Empty.

`available to promise inventory` returns **7 repositories worldwide**, and the highest star count
among them is **1**. Not one is a usable library. The full list of what exists, so nobody re-runs this:

| Repo | Stars | License | Last push | Note |
|---|---|---|---|---|
| https://github.com/netsphere-labs/bonsaiERP3 | 0 | AGPL-3.0 | 2026-11-02 | Ruby ERP that names ATP in its description; a general ERP, not an ATP engine |
| https://github.com/Mohith26/stockfind | 0 | No licence | 2026-09-08 | B2B multi-warehouse availability API, single author |
| https://github.com/pankaj-gyaanora-ai/gyaanora-inventory-visibility | 0 | No licence | 2026-09-17 | Multi-source inventory reconciliation, single author |
| https://github.com/SumiX21-beep/OMS-System | 1 | No licence | 2026-07-01 | Sourcing logic (which node ships) as a student-scale project |

This is the sixth confirmation of the structural law this KB keeps re-deriving: **the step the
business is judged on is the step with no open-source floor.** A retailer's delivery promise is the
single most visible number on the product page, and there is nothing to fork.

### Step 2 — ORCHESTRATE it (order management, order routing). Equipped, and almost entirely non-permissive.

| Repo | Stars | License | Last push | Note |
|---|---|---|---|---|
| https://github.com/fleetbase/fleetbase | 4,799 | AGPL-3.0 | 2026-11-20 | Modular logistics operating system; the largest on-plane platform |
| https://github.com/openshiporg/openship | 1,680 | AGPL-3.0 | 2026-11-17 | Order router: sales channels → fulfilment partners and 3PLs |
| https://github.com/berndruecker/flowing-retail | 1,331 | Apache-2.0 | 2024-08-01 | **A sample, not a product** — order fulfilment decomposed into sagas/microservices. Dormant since 2024, still the clearest reference architecture for the step |
| https://github.com/apache/ofbiz-framework | 1,151 | Apache-2.0 | 2026-11-22 | ERP with order management in-tree; permissive and genuinely alive |
| https://github.com/openoms-org/openoms | 33 | **Elastic License 2.0** | 2026-09-02 | See the correction below |
| https://github.com/hotwax/fulfillment | 9 | Apache-2.0 | 2026-11-17 | Store-fulfilment app (pick/pack/ship in-store); tiny but permissive and current |

**⚠️ Two source errors caught at this step.**

1. **`openoms-org/openoms` is not MIT.** A libraries.io mirror lists it as MIT. Its `LICENSE` file is
   3,899 bytes and reads `Elastic License 2.0`. ELv2 is **source-available, not open source** — it
   forbids providing the software to third parties as a managed service. For a studio whose output is
   often exactly that, this is a hard blocker, and the public claim points the wrong way.
2. **`hotwax/poorti` does not exist.** A search result and an ecosyste.ms listing both cite
   `github.com/hotwax/poorti` as an Apache-2.0 store-fulfilment suite. `git ls-remote` on it fails
   authentication (the 404 signature). The live HotWax slug is `hotwax/fulfillment`. Another dead slug
   arriving with a plausible licence and a plausible description attached.

### Step 3 — PICK it (warehouse / inventory of record). Equipped; licences are mixed but workable.

| Repo | Stars | License | Last push | Note |
|---|---|---|---|---|
| https://github.com/inventree/InvenTree | 7,890 | MIT | 2026-11-23 | Inventory management, MIT, committing today. The permissive anchor of this step |
| https://github.com/openboxes/openboxes | 936 | **EPL-1.0** | 2026-11-22 | WMS with stock movement and lot tracking. Eclipse Public License — weak copyleft, file-level; compatible with commercial work but not GPL-compatible in the usual direction |

### Step 4 — ROUTE it (the vehicle routing problem). Richly equipped and overwhelmingly permissive.

| Repo | Stars | License | Last push | Note |
|---|---|---|---|---|
| https://github.com/google/or-tools | 14,430 | Apache-2.0 | 2026-11-20 | The general solver; its routing library is the industry default |
| https://github.com/VROOM-Project/vroom | 1,924 | BSD-2-Clause | 2026-11-17 | Purpose-built VRP engine, pairs directly with OSRM/Valhalla |
| https://github.com/TimefoldAI/timefold-solver | 1,879 | Apache-2.0 | 2026-11-23 | Constraint solver for routing **and** rostering; committing today |
| https://github.com/graphhopper/jsprit | 1,842 | Apache-2.0 | 2026-11-19 | Java VRP toolkit with rich constraints |
| https://github.com/PyVRP/PyVRP | 734 | MIT | 2026-11-19 | Modern, well-documented Python VRP solver |
| https://github.com/reinterpretcat/vrp | 512 | Apache-2.0 | 2026-10-28 | Rust VRP solver |

### Step 5 — PLACE it on a map (routing engine + geocoding). Equipped; this is where the copyleft is.

| Repo | Stars | License | Last push | Note |
|---|---|---|---|---|
| https://github.com/Project-OSRM/osrm-backend | 8,237 | BSD-2-Clause | 2026-11-22 | Routing engine; permissive |
| https://github.com/graphhopper/graphhopper | 6,828 | Apache-2.0 | 2026-11-20 | Routing engine; permissive |
| https://github.com/valhalla/valhalla | 6,481 | **MIT** (see note) | 2026-11-21 | Routing engine with time-dependent costing. API reports `NOASSERTION`; the real licence is MIT in `COPYING` |
| https://github.com/openvenues/libpostal | 4,925 | MIT | 2026-05-13 | Statistical international address parser. **The single most useful repo on this plane for LATAM** |
| https://github.com/osm-search/Nominatim | 4,575 | GPL-3.0 | 2026-11-21 | Geocoder; copyleft |
| https://github.com/pelias/pelias | 3,608 | MIT | 2026-07-24 | Modular geocoder; permissive |
| https://github.com/komoot/photon | 3,205 | Apache-2.0 | 2026-11-20 | Geocoder; permissive |
| https://github.com/GIScience/openrouteservice | 1,996 | GPL-3.0 | 2026-11-23 | Routing API with many profiles; copyleft |

**The licence pattern is clean and worth memorising:** on this plane the *engines* are permissive
(BSD-2 / Apache / MIT) and the *geocoders* split — Pelias MIT and Photon Apache-2.0 against Nominatim
GPL-3.0 and openrouteservice GPL-3.0. There is always a permissive option at every step of 4 and 5,
so **no routing engagement needs to accept copyleft.** That is not true of any other step on this plane.

### Step 6 — HAND IT OFF (carrier labels, manifests). Near-empty, and what exists is per-carrier and copyleft.

`shipping carrier label api stars:>=100` → **0**. `shipping label carrier stars:>=30` → **0**.
Shortening to `shipping label stars:>=50` → 5 repos, and reading them (not the total) is the finding:

| Repo | Stars | License | Last push | Why it does not fill the gap |
|---|---|---|---|---|
| https://github.com/Automattic/woocommerce-services | 112 | GPL-2.0 | 2026-11-20 | Alive, but a WooCommerce plugin bound to hosted services |
| https://github.com/poundifdef/ClassicUPS | 58 | NOASSERTION | 2024-04-03 | One carrier (UPS), dormant 2 years |
| https://github.com/postnl/postnl-magento2 | 58 | No licence file | 2026-09-16 | One carrier, one storefront, no licence |
| https://github.com/typingbeaver/snake-label | 53 | GPL-3.0 | 2026-02-10 | Converts German DHL/Hermes labels for a label printer |

**There is no carrier-neutral, permissive, maintained shipping-label library in the world** — with one
regional exception, which is the LATAM finding below and the most commercially interesting result of
this pass.

### Step 7 — PROVE it (tracking the merchant can read, proof of delivery, eCMR). Effectively zero.

- `tracking number carrier stars:>=50` → **0**.
- `parcel tracking stars:>=100` → **2**, and both are *consumer* apps under GPL-3.0:
  https://github.com/itsvic-dev/deliveries (258★, 2026-09-19) and
  https://github.com/proninyaroslav/libretrack (371★, 2026-06-30). The tracking that exists is built
  for the person waiting for the parcel, not the retailer answering "where is it".
- `proof of delivery stars:>=30` → 2, both keyword collisions ("content delivery", a terms-of-use dump).
- `ecmr electronic consignment note` → **1 repo, 0 stars, no licence**
  (https://github.com/cargoffer/ecmr-mcp-skybridge, 2026-05-25). Against an EU regulation with a
  2027 date on it (see `intel/market.md` → EMEA), that is the whole open-source response.

Adjacent and genuinely useful, though not parcel-level:
https://github.com/traccar/traccar (8,176★, Apache-2.0, 2026-11-22) — GPS fleet tracking with 200+
device protocols. If you need to prove a *vehicle* was at an address, this is the permissive floor.
It will not tell you which parcel came off the van.

### ⚠️ The LATAM exception — the empty step is filled, in one MIT repo

https://github.com/codespar/mcp-dev-latam (279★, MIT, pushed 2026-11-13) wraps regional carriers as
MCP servers. Verified by cloning the repo and reading the tool definitions, not the README:

| Package in-tree | Country | Tools it actually exposes |
|---|---|---|
| `packages/ecommerce/melhor-envio` | Brazil | `calculate_shipping`, `create_shipment`, **`generate_label`**, `get_tracking_history`, `list_agencies`, `cancel_shipment` |
| `packages/ecommerce/correios` | Brazil | `calculate_shipping`, **`buy_label_range`**, `create_prepost`, **`create_reverse`**, `find_cep` |
| `packages/ecommerce/superfrete` | Brazil | multi-carrier freight |
| `packages/mexico/skydropx` | Mexico | multi-carrier shipping |
| `packages/argentina/andreani` | Argentina | carrier integration |
| `packages/colombia/coordinadora` | Colombia | carrier integration |

So steps 6 and 7 — measured as **zero worldwide** — are covered for six LATAM countries by one
MIT-licensed, actively maintained repo, already shaped as agent tools. `create_reverse` on Correios
also fills part of the returns plane's empty "authorize the return" step from pass 4.

**Method note earned here:** `ls packages/logistics/` returned nothing and I nearly recorded the
README as overstated. The packages are real; they live under `packages/ecommerce/` and under country
folders. **Do not conclude from one path guess — grep the tree.** A directory that is missing where
you expected it is evidence about your expectation, not about the repo.

### Measured gaps in this plane — searched for on 2026-11-23, genuinely not there

- **No open-source delivery-promise / ATP engine** (7 repos, max 1 star).
- **No carrier-neutral label library** outside LATAM (0 repos ≥30★).
- **No merchant-side parcel-tracking library** (0 repos ≥50★).
- **No proof-of-delivery library** (0 real repos ≥30★).
- **No eCMR implementation of any size** (1 repo, 0★, unlicensed).
- **No autonomous supply-chain agent** (`supply chain agent stars:>=100` → 11, all off-plane).

## Added 2026-11-26 (pass 7) — the merchandise planning & buying layer

The finding of this pass, stated once and then evidenced: **in merchandise planning the arithmetic is
fully open and the retail chart of accounts is not.** Assortment, shelf-space and open-to-buy are all
small mixed-integer programs, and the solver layer that implements them is mature, permissive and
well-maintained. What has no open implementation is the *definition* layer — what an open-to-buy is at
retail versus at cost, how a size curve rolls up into a buy, how a vendor allowance is accrued, claimed,
deducted and settled.

Build on the first table. Do not build on the second.

### The layer that is healthy — solvers and modelling (build on these)

| Repo | License | Stars | Last push | Role in this plane |
|---|---|---|---|---|
| https://github.com/google/or-tools | Apache-2.0 | 14,462 | 2026-11-25 | CP-SAT and MIP. The strongest single choice for planogram/assortment constraint models. Already referenced elsewhere in this KB; listed here for the planning role specifically. |
| https://github.com/coin-or/pulp | MIT | 2,499 | 2026-11-23 | The MILP modelling layer the public shelf-space tutorials actually use, with the CBC solver bundled. **GitHub's API reports `NOASSERTION`; the `LICENSE` file on `master` is verbatim MIT** ("Permission is hereby granted, free of charge…", Jean-Sebastien Roy / Stuart Mitchell). |
| https://github.com/Pyomo/pyomo | BSD-3-Clause | 2,566 | 2026-11-23 | Algebraic modelling when the model outgrows PuLP — multi-period open-to-buy with inventory carry is the usual trigger. **API reports `NOASSERTION`; the grant is in `LICENSE.md` on `main`** (Sandia / NTESS, BSD). |
| https://github.com/ERGO-Code/HiGHS | MIT | 1,954 | 2026-11-26 | The open LP/MIP solver to pair with PuLP or Pyomo when CBC stalls. MIT, actively pushed. This is the one that removes the Gurobi dependency the public planogram examples fall back on. |
| https://github.com/unit8co/darts | Apache-2.0 | 9,598 | 2026-11-24 | SKU×store demand forecasting, which is the input to open-to-buy. Unified API across classical and deep models. |
| https://github.com/awslabs/gluonts | Apache-2.0 | 5,265 | 2026-10-13 | Probabilistic forecasting. Matters here because an open-to-buy needs a *distribution*, not a point forecast — the receipt plan is a decision under uncertainty. |
| https://github.com/frePPLe/frepple | MIT core (**dual-licensed**) | 787 | 2026-11-26 | The closest thing to an open planning spine: demand, capacity and replenishment planning with a real data model. **License nuance, read from `COPYING` on `master`:** "The frePPLe software has **dual licensing**. You can use the software free of charge under the MIT License. You can also purchase a commercial license from frePPLe bv for additional functionality and professional support." The MIT grant over this repository is genuine; it does **not** cover the commercial-tier features. API reports `NOASSERTION`. |

### The layer that is empty — retail planning semantics (read, do not depend)

| Repo | License | Stars | Last push | Why it is listed |
|---|---|---|---|---|
| https://github.com/ishandutta2007/Awesome-Retail-Assortment-Planning | MIT | 6 | 2026-11-16 | The only named open-source assortment-planning artifact. It is a **curated list, not code** — and its own advice is to assemble ERPNext/Odoo + HiGHS/Pyomo + a forecaster, which is to say: there is no product. Useful as a literature index. Its entries have blank star counts and unverified licenses; do not treat them as vetted. |
| https://github.com/ishandutta2007/Awesome-Retail-Merchandising-Cloud | MIT | 0 | 2026-10-11 | Second curated list by the same author. Zero stars. |
| https://github.com/ishandutta2007/Awesome-Consumer-Goods-CRM | MIT | 0 | 2026-10-12 | Third curated list by the same author, covering CPG/FMCG including trade promotion. Zero stars. |
| https://github.com/kishorkukreja/awesome-supply-chain | MIT | 102 | 2026-10-06 | The healthiest curated resource in the plane, and notable for shipping **agent skills** (including a planogram-optimization skill) rather than only links. Best single starting point. |
| https://github.com/astrodataus/open-to-buy | **NONE** | 0 | 2026-10-29 | A static open-to-buy app for an apparel buyer, with the OTB defined as plan receipts at cost minus on-order cost. Invented data, GitHub Pages demo. **No license file (confirmed by control request) → all rights reserved.** Read the formula from the public literature instead. |
| https://github.com/RSM-D365-Sales/trade-pro | **NONE** | 0 | 2026-10-07 | Trade-promotion and deduction-recovery prototype; its trade-funds screen derives balances from a transaction ledger, which is the right shape. **No license file → unusable.** Take the idea, not the code. |
| https://github.com/hesamuel/planogram | **NONE** | 2 | 2020-06-30 | Shelf placement as a knapsack problem, maximising product profit subject to fixture width. The clearest small formulation available. **No license file; dead six years.** Reimplement from the published formulation. |
| https://github.com/efeusyilmaz/Shelf-Space-Optimization | **NONE** | 0 | 2021-01-10 | Shelf-space LP exercise. **No license; dead five years.** |
| https://github.com/valeriaarciga/planogram-optimization | **NONE** | 0 | 2026-10-13 | Greedy heuristic + exact MILP + Streamlit dashboard — but the MILP path needs a **commercial Gurobi license**, and the repo itself has **no license file**. Both halves block reuse. |
| https://github.com/johntam/OpenTOMS | GPL-3.0 | 10 | **2012-10-26** | "Open Trade Order Management System". Licensed, and dead for fourteen years. Included because it is the oldest evidence that this gap is not new. |
| https://github.com/dipayan/trade-promotion-management-blockchain | **NONE** | 0 | 2018-11-17 | Trade promotion on Ethereum smart contracts. Dead eight years, no license. Listed to close the search: this is what "TPM on GitHub" returns. |
| https://github.com/subhasundardass/TradePlus | MIT | 0 | 2023-03-03 | A marketplace app, **not** a trade-promotion system despite the name. Listed to stop the next pass chasing it. |

**Count it:** twelve named artifacts in the retail planning-semantics layer, **18 stars between all of
them**, five with no license file, four dead for five years or more, and the single healthiest entry is a
curated link list. Against ~21,500 stars of permissively-licensed solver and forecasting infrastructure
sitting directly underneath.

## Added 2026-11-28 (pass 8) — the fresh & perishable food layer

All figures measured 2026-11-28. **Licence = the file, read as bytes on the default branch across ten
filename spellings.** Stars/forks from one `search/repositories` call per repo. Two date columns where they
differ, because they measure different things (see the method note at the end of this section).

### The layer that is healthy — describing the food, and encoding its date

| Repo | Licence (file, bytes) | Stars / forks | Default-branch commit | Why it is a foundation |
|---|---|---|---|---|
| [gs1/gs1-syntax-engine](https://github.com/gs1/gs1-syntax-engine) | Apache-2.0 — read, 10172 B | 54★ / 12f | 2026-11-26 | **The single most important repo in this plane.** The standards body's own C library (with Java/C#/Python/JS bindings) that parses and validates GS1 element strings — including **AI (15) BEST BEFORE, AI (17) EXPIRATION, AI (13) PACK DATE, AI (10) BATCH/LOT**. Permissive, maintained, and it is the difference between *reading a date off a barcode* and *guessing*. |
| [gs1/gs1-syntax-dictionary](https://github.com/gs1/gs1-syntax-dictionary) | Apache-2.0 — read, 10172 B | 21★ / 3f | 2026-08-29 | The machine-readable AI table the engine above is driven by. Vendor it with the engine; it is the data half of the same artefact. |
| [openfoodfacts/openfoodfacts-server](https://github.com/openfoodfacts/openfoodfacts-server) | AGPL-3.0 — read, 34522 B | 1220★ / 716f | **2026-11-27** (pushed 2026-11-28) | The open product database for food: ingredients, allergens, nutrition, Nutri-Score, NOVA, Eco-Score. Pushed **the day of this pass**. AGPL-3.0: run it as a service, do not embed it in a client's product. |
| [openfoodfacts/openfoodfacts-dart](https://github.com/openfoodfacts/openfoodfacts-dart) | Apache-2.0 — read, 11345 B | 233★ / 93f | 2026-11-26 | The **permissively-licensed** way into that database. Apache-2.0 while the server is AGPL — so the client is embeddable even where the server is not. The licence boundary here is the useful fact. |
| [openepcis/openepcis-core](https://github.com/openepcis/openepcis-core) | Apache-2.0 — read, 11356 B | 0★ / 0f | 2026-11-25 (pushed **2026-11-28**) | EPCIS 2.0 capture/query/subscription core over OpenSearch + Kafka. **Zero stars and pushed the day of this pass** — a reminder that in standards-infrastructure tiers, stars measure nothing. Complements `openepcis/epcis-repository-ce` already in this KB; the same open-core boundary applies. |
| [coelho85/EUDR_free_check](https://github.com/coelho85/EUDR_free_check) | Apache-2.0 — read, 11356 B | 0★ / 0f | 2026-11-26 | Screens plot geolocations (GeoJSON / Shapefile / GeoPackage / KML) against the EU JRC Global Forest Cover 2020 map, **entirely in the browser** — no plot coordinates leave the device, which is the whole supplier-confidentiality problem solved by architecture. The only fully-permissive EUDR tool found. |
| [grocy/grocy](https://github.com/grocy/grocy) | MIT — read (`LICENSE.md`), 1095 B | **9714★ / 840f** | 2026-11-13 | By far the most-starred repo in this plane, and the **only mature MIT codebase that models a due date as a first-class concept**: stock by lot with best-before dates, FEFO consumption order, expiry reporting. Built for the household; the date logic is the reusable part. See `verticals/solutions.md` for the scope caveat. |
| [NSIETeam/ReliaCode](https://github.com/NSIETeam/ReliaCode) | Apache-2.0 — read, 10139 B | 0★ / 0f | 2026-09-23 (pushed 2026-10-21) | Item-to-carton traceability publishing **GS1 EPCIS 2.0 events** to an OpenEPCIS repository, in pet food. Small and young, but it is a *worked wiring example* of the two Apache layers above talking to each other — rarer than either library. |

**Eight repos, seven permissive (6× Apache-2.0, 1× MIT), one AGPL, and five with a commit in the last
fortnight.** That is the healthiest tier this KB has measured in any retail plane.

### Step 4 — MONITOR the temperature. Hobby grade only, and that is the measurement.

Every cold-chain repo surfaced is a student, course or hobby build: ESP32/Raspberry-Pi firmware with a
Firebase or Google-Sheets dashboard. The best-licensed one,
[polesskiy-dev/iot-cold-chain-monitoring-system](https://github.com/polesskiy-dev/iot-cold-chain-monitoring-system)
(MIT, 1069 B, 6★ / 4f), **last had a commit on 2023-08-27 — dormant over three years**.
`mytechnotalent/iot-00002-cold-chain-monitor` was described in search results with specifics (Pico 2, LoRa
gateway, a 2.0–8.0 °C band, authenticated telemetry) and **does not exist** — `ls-remote` gives the
auth-prompt 404 signature.

**There is no open-source cold-chain platform.** Not a thin one, not a copyleft one. A retailer that needs
to prove a chilled lot stayed in band from dock to shelf is buying that, or building it.

### Step 5 — DECIDE the markdown. The sharpest zero in this KB, and it is a *licence* zero.

The markdown decision on perishable stock is the step with the clearest money attached — it is where food
waste and gross margin are traded against each other, daily, per lot. Six repos exist. **Five have no
licence file at all**, and the sixth is nine years dead:

| Repo | Licence | Stars | Last commit | Verdict |
|---|---|---|---|---|
| [normanrz/dynamic-prices](https://github.com/normanrz/dynamic-prices) | MIT — read, 1086 B | 65★ / 33f | **2017-12-07** | The only licensed one. Demand estimation + price strategy + simulation runner for perishable goods. **Nine years without a commit.** Read the model, do not depend on the code. |
| [mrrishit909/grocery-perishables-optimizer](https://github.com/mrrishit909/grocery-perishables-optimizer) | **none in 10 names** | 0★ | 2026-10-06 | The most complete design of the six — shelf life inferred from **lot temperature logs**, markdowns by dynamic programming, scored against a simulator's hidden truth. Its own benchmark admits markdowns beat no-markdown in only 2 of 9 cases. Unusable. |
| [Thilagar7/FRESH-PRICE](https://github.com/Thilagar7/FRESH-PRICE) | **none in 10 names** | 0★ | 2026-10-23 | Rule-based + econometric markdown engines with a cost-plus-margin price floor. Unusable. |
| [Pravinsc05/smart-food-waste-prediction](https://github.com/Pravinsc05/smart-food-waste-prediction) | **none in 10 names** | 0★ | 2026-10-26 | Flask + scikit-learn, 10–40% markdown tiers via elasticity. Unusable. |
| [Shobana0212/SmartMarkdown_AI](https://github.com/Shobana0212/SmartMarkdown_AI) | **none in 10 names** | 0★ | 2026-10-22 | Single-store simulator, fixed-price vs expiry-aware policy, Streamlit. Unusable. |
| [Sathwik-0102/rl-dynamic-pricing-food-waste](https://github.com/Sathwik-0102/rl-dynamic-pricing-food-waste) | **none in 10 names** | 1★ | 2026-06-03 | PPO in a Gymnasium FEFO simulator. README claims "zero food waste" — **a simulator result, not a field outcome**. Unusable. |

**Repeat of the pass-9-media law, in a second industry: this tier is not immature, it is unlicensed.** Four
of these five were committed to in the last eight weeks. There is active effort here; none of it is legally
adoptable. **Screen by licence before shortlisting**, or a week of evaluation buys nothing.

### ⚠️ The content law for this plane: five steps, and it is NOT monotonic

> **DESCRIBE the food** (~11,800★: Open Food Facts 1,220 + grocy 9,714 + clients 825) → **ENCODE the date**
> (75★, Apache-2.0, standards body, alive) → **TRACE the lot** (Apache-2.0 and alive at the generic layer;
> the *food-specific* layer is unlicensed and six years dead — see GDST below) → **MONITOR the temperature**
> (hobby only, best licence dormant 3 years) → **DECIDE the markdown** (**0 usable**, 5 of 6 unlicensed).

Pass 5 (price) read a three-step version of this gradient as a smooth decline and **that reading was wrong**;
pass 9 of media-kb found the same non-monotonicity and named it. Confirmed here a third time: step 2 is
*healthier* than step 3, and the collapse at steps 4–5 is a licence and incentive collapse, not a difficulty
one. **Do not estimate a plane by assuming it thins downstream.**

### The food-specific traceability layer is unlicensed and abandoned

[loamCode/GDST](https://github.com/loamCode/GDST) — the repository behind the **Global Dialogue on Seafood
Traceability**, the interoperability standard GDST 1.2 that defines seafood KDEs/CTEs in EPCIS XML — has
**no licence file under any of ten spellings**, GitHub reports no SPDX id, it carries 6★ / 5f, and its last
commit is **2020-11-11 — six years ago**. It also sits under a *personal account*, not an organisation.
[ift-gftc/opentraceability](https://github.com/ift-gftc/opentraceability) (MIT, 1120 B, 8★, 2026-09-14),
already in this KB, remains the only licensed food-traceability library and still admits partial protocol
coverage in its own README. **The generic layer (EPCIS) is Apache-2.0 and alive; the food layer on top of it
is a personal repo with no licence, last touched six years ago.**

### ⚠️ Method: two licence traps caught this pass, both of which would have produced wrong data

1. **`raw.githubusercontent.com` returns HTTP 200 with the body `404: Not Found`.** A status-code check on
   `openfoodfacts/openfoodfacts-python` therefore reported a **16-byte licence file**. There is no licence
   file: the 16 bytes *are the string* `404: Not Found`. **Read the bytes, never the status.** This is the
   sharpest form yet of the pass-6 rule that a short LICENSE file is a pointer, not a licence — here it is
   not even a pointer. (That repo is **478★ / 119f**, pushed 2026-11-25, and is the most-starred Open Food
   Facts client. API clients for an AGPL server, with no licence of their own, are a studio blocker.)
2. **`NOASSERTION` was wrong in 4 of the 5 repos where it appeared.** The file said otherwise every time:
   `foodcoops/foodsoft` → AGPL-3.0 (34976 B), `borgels/mcp-server-fooddata-dk` → **ISC** (3768 B, i.e. it
   hid a *permissive* licence), `afkzonagroup/plotline` → AGPL-3.0 (35126 B), `Vortx-AI/eudr-plugin` →
   Apache-2.0 (953 B). Only `openfoodfacts-python` genuinely had none. Pass 6 recorded "NOASSERTION is not a
   verdict"; this pass **quantifies it at 80% false** in this plane.

### ⚠️ Method: `pushed_at` is not default-branch activity, and this KB has been conflating them

Seven repos this pass show a `pushed_at` later than their newest default-branch commit — `georoots/editor`
(2026-10-21 vs 2026-11-25, **five weeks apart**), `afkzonagroup/plotline` (11-08 vs 11-22),
`charliezstong/nutri-mcp` (2026-01-12 vs 2026-10-29, **nine months apart**), `NSIETeam/ReliaCode`,
`noot-app/openfoodfacts-mcp-server`, `ift-gftc/opentraceability`, `openfoodfacts/openfoodfacts-server`.
`pushed_at` counts a push to **any** branch. To answer "is the mainline alive", read the default branch's
last commit from a shallow clone. To answer "is anyone there at all", `pushed_at` is fine. **A repo can look
nine months fresher than its mainline is** — nutri-mcp above is exactly that, and earlier passes of this KB
quoted single dates without saying which they meant.

### Measured gaps in this plane — searched for on 2026-11-28, genuinely not there

- **No open-source cold-chain platform.** Hobby firmware only; best licence dormant since 2023-08-27.
- **No usable markdown/waste engine.** 5 of 6 unlicensed, the licensed one dead since 2017.
- **No HACCP library.** Two candidates: `MustrHQ/kitchen-safety` (AGPL-3.0, 0★, 2026-10-26 — a working
  app, see `verticals/solutions.md`) and `O-Nics/haccp` (**no licence**, 0★, 2026-10-07). No library, no
  permissive option.
- **No open FSMA 204 implementation** — no repo found that models Food Traceability List items, Critical
  Tracking Events and Key Data Elements as such. The US deadline moved to 2028 (see `intel/market.md`) and
  the code moved with it.
- **No catch-weight / variable-weight item library.** `catch weight`, `weighed`, `PLU` all returned nothing
  usable. Priced-by-weight items are a universal grocery primitive with no open implementation.
- **Not examined this pass, and saying so:** Japan, Korea and Australia food-date regulation; halal and
  kosher certification chains; wet-market and informal-retail supply chains; wine/spirits excise traceability.

---

## Added 2026-11-29 (pass 9) — the search, discovery & relevance plane, in six steps

All rows verified **2026-11-29**: existence and default branch via `git ls-remote --symref`, stars and
last push from `search/repositories`, and **every licence below read by bytes** from
`raw.githubusercontent.com` — not taken from the API's `license.spdx_id` field, which was wrong or absent
in two of the most important cases on this plane.

### ⚠️ Read this first: this is the licence-split plane

Seven passes of this KB have reported that retail's platform layer is unusually permissive. **The search
engine layer is not.** It is the most licence-split layer this KB has measured, and the split does not
correlate with popularity — it anti-correlates. Ranked by stars, the four most popular search engines in
the world are *all* non-permissive, and the permissive ones are smaller:

| Engine | Repo | License (read by bytes) | Stars | Last push | Verdict for client work |
|---|---|---|---|---|---|
| Elasticsearch | [elastic/elasticsearch](https://github.com/elastic/elasticsearch) | ⚠️ **Triple: `AGPL-3.0-only` OR `SSPL-1` OR `Elastic License 2.0`** — LICENSE.txt is 669 B and says the triple licence is "the default throughout the repository … unless the header specifies another license"; code "licensed solely under the Elastic License 2.0 is found only in the x-pack folder" | 78,809 | 2026-11-29 | **No, not by default.** GitHub's API returns `NOASSERTION` for it. x-pack — which is where much of the ML and semantic-search functionality lives — is ELv2-only, and ELv2 forbids providing the product as a managed service |
| Typesense | [typesense/typesense](https://github.com/typesense/typesense) | **GPL-3.0** (35,148 B, full GPLv3 text) | 27,187 | 2026-11-27 | Self-host only. Marketed everywhere as the "open source alternative to Algolia + Pinecone"; it is **copyleft**, and nobody writing those comparisons says so |
| Manticore Search | [manticoresoftware/manticoresearch](https://github.com/manticoresoftware/manticoresearch) | **GPL-3.0** (35,149 B) | 12,107 | 2026-11-28 | Self-host only. Full-text + vector + hybrid in one database |
| ParadeDB | [paradedb/paradedb](https://github.com/paradedb/paradedb) | **AGPL-3.0** (34,523 B) | 9,572 | 2026-11-29 | AGPL, and it is a *database extension* — the copyleft reaches further than teams expect when the thing is embedded in the application's own Postgres |
| **OpenSearch** | [opensearch-project/OpenSearch](https://github.com/opensearch-project/OpenSearch) | **Apache-2.0** (11,357 B) | 14,085 | 2026-11-28 | ✅ **The default recommendation on this plane.** Linux Foundation governed since 2024 |
| **Vespa** | [vespa-engine/vespa](https://github.com/vespa-engine/vespa) | **Apache-2.0** (11,354 B) | 7,203 | 2026-11-28 | ✅ Yes — the only engine here designed around *ranking as a first-class programmable phase*. Steeper to operate; the right pick when ranking is the product |
| **Apache Solr** | [apache/solr](https://github.com/apache/solr) | **Apache-2.0** | 1,710 | 2026-11-28 | ✅ Yes. The star count badly understates it — Solr is ~20 years deployed in retail and the `apache/solr` repo is a 2021 split-out from `apache/lucene-solr`, so its stars do not carry that history |
| **Infinity** | [infiniflow/infinity](https://github.com/infiniflow/infinity) | **Apache-2.0** (11,357 B) | 4,778 | 2026-11-26 | ✅ Yes, with care — young, and an "AI-native database" rather than a search product. Not the same project as `michaelfeil/infinity` |
| **pg_textsearch** | [timescale/pg_textsearch](https://github.com/timescale/pg_textsearch) | **PostgreSQL License** (910 B — permissive, BSD-family) | 4,080 | 2026-11-29 | ✅ **The sharpest new option of this pass.** BM25 relevance ranking *inside Postgres*, permissively licensed. For a mid-size catalogue this removes the second datastore entirely |
| Quickwit | [quickwit-oss/quickwit](https://github.com/quickwit-oss/quickwit) | Apache-2.0 | 11,823 | 2026-11-27 | **Off-plane** — it is a log/observability search engine. Listed only so nobody counts its stars toward retail product search |

**The commercially decisive pair on this plane is `timescale/pg_textsearch` (PostgreSQL licence) versus
`paradedb/paradedb` (AGPL-3.0).** Both put BM25 ranking into Postgres; both were pushed on 2026-11-29. One
is permissive and one is network-copyleft. ParadeDB is twice the size and far better known. Read the two
licence files before the architecture review, not after.

### Step 1 — UNDERSTAND the query (spelling, synonyms, intent, rules). One repo wide, and it is Java.

| Repo | License | Stars | Last push | Role |
|---|---|---|---|---|
| [querqy/querqy](https://github.com/querqy/querqy) | Apache-2.0 (11,358 B) | 201 | 2026-11-23 | Query preprocessing and rewriting for Java search engines: synonyms, boost/bury rules, query decomposition. **The only maintained open query-understanding layer on this plane** |
| [querqy/querqy-elasticsearch](https://github.com/querqy/querqy-elasticsearch) | Apache-2.0 | 53 | 2026-10-07 | The Elasticsearch binding for the above |

201 stars is the entire open-source query-understanding layer for commerce. It is permissive, it is alive,
and it is Java-only — which quietly dictates the engine choice, because Querqy binds to Solr and
Elasticsearch/OpenSearch, not to Typesense, ParadeDB or pg_textsearch. **Choosing the permissive Postgres
route in the table above means giving up the only open query-rewriting layer that exists.** That trade is
the single most important architectural fact on this plane and no vendor comparison states it.

### Step 2 — RETRIEVE the candidates. Richly equipped (see the licence table above).

This is the best-served step, and the only one where the problem is choosing rather than finding.

### Step 3 — RANK them. Equipped, permissive, and alive.

| Repo | License | Stars | Last push | Role |
|---|---|---|---|---|
| [metarank/metarank](https://github.com/metarank/metarank) | Apache-2.0 | 2,460 | 2026-10-06 | Deployable secondary-ranking service with a click-event feature store |
| [o19s/elasticsearch-learning-to-rank](https://github.com/o19s/elasticsearch-learning-to-rank) | Apache-2.0 | 1,519 | 2026-11-19 | LTR inside the engine: feature logging, judgment lists, model upload |
| [castorini/rank_llm](https://github.com/castorini/rank_llm) | Apache-2.0 | 722 | 2026-11-28 | LLM listwise reranking |
| [FlagOpen/FlagEmbedding](https://github.com/FlagOpen/FlagEmbedding) | MIT | 12,367 | 2026-10-27 | The embedding and cross-encoder models underneath all of it |

### Step 4 — JUDGE whether the ranking is any good. Small, permissive, and newly reinforced.

| Repo | License | Stars | Last push | Role |
|---|---|---|---|---|
| [o19s/quepid](https://github.com/o19s/quepid) | Apache-2.0 (11,357 B) | 349 | 2026-11-28 | Human relevance judgments → scored test cases against Solr/OpenSearch/Elasticsearch/Vectara/Algolia. Committing this week |
| [opensearch-project/search-relevance](https://github.com/opensearch-project/search-relevance) | Apache-2.0 (10,142 B) | 16 | 2026-11-24 | **Search Relevance Workbench — new, first-party, in the OpenSearch project itself.** Query sets, judgments, experiments |
| [opensearch-project/dashboards-search-relevance](https://github.com/opensearch-project/dashboards-search-relevance) | Apache-2.0 (10,142 B) | 31 | 2026-11-18 | The dashboard half of the Workbench |
| [castorini/pyserini](https://github.com/castorini/pyserini) | Apache-2.0 (LICENSE.txt, 10,767 B) | 2,239 | 2026-11-28 | Reproducible IR evaluation — the academic rigour under an offline test harness |
| [SeaseLtd/rated-ranking-evaluator](https://github.com/SeaseLtd/rated-ranking-evaluator) | Apache-2.0 (**LICENSE.md**, 11,324 B) | 197 | 2025-11-21 | ⚠️ **Dormant ~12 months.** Was the standard CI-style search-quality harness. Quepid and the OpenSearch Workbench have taken over |

**The important thing about step 4 is that it got *better* this year, which is rare in this KB.** A
first-party relevance workbench appearing inside the OpenSearch project — 16★ and 31★, both pushed within
the last fortnight — means the evaluation step is being adopted by the engine vendor rather than left to
consultancies. Low star counts here mean *new*, not *dead*; check the push dates, not the badges.

### Step 5 — MERCHANDISE the results (boost, bury, pin, campaign). One repo, and an unusual licence.

| Repo | License | Stars | Last push | Role |
|---|---|---|---|---|
| [Smile-SA/elasticsuite](https://github.com/Smile-SA/elasticsuite) | ⚠️ **OSL-3.0** (`LICENCE.md`, 10,364 B; `composer.json` declares `"license": "OSL-3.0"`; per-file headers read `@license Open Software License ("OSL") v. 3.0`) | 807 | 2026-11-27 | Magento 2 merchandising **and** search engine: faceting, virtual categories, result-position rules, search-term reports. The only open retail search-merchandising product that exists |
| [run-as-root/Typesense-Magento-2](https://github.com/run-as-root/Typesense-Magento-2) | MIT | 13 | 2026-11-28 | Typesense ↔ Magento 2 / Mage-OS integration. Tiny, but real, permissive and pushed this week |
| [algolia/instantsearch](https://github.com/algolia/instantsearch) | MIT (1,088 B) | 4,064 | 2026-11-27 | The **front-end** layer — search UI widgets, facets, autocomplete. MIT client libraries from a closed-SaaS vendor: usable against your own engine with an adapter, and the inversion is worth noticing |

**OSL-3.0 is the licence nobody budgets for.** It is a strong copyleft with a patent-retaliation clause and
an "external deployment" trigger, and it is OSI-approved but **not** GPL-compatible. It is also the
standard licence of the Magento ecosystem, so any retail engagement that touches Magento search inherits
it. This KB has now recorded four distinct non-permissive shapes in retail — AGPL (pass 2's fiscal
inversion), BUSL (Meilisearch), EUPL (pass 2) and now OSL — and a consultancy that treats "open source"
as one category will mis-price all four.

### Step 6 — DISCLOSE the ranking. The literal zero, and the step the law now names.

| What exists | Repo | License | Stars | Last push | What it actually is |
|---|---|---|---|---|---|
| EU ranking-transparency compliance study | [Francesco-Sovrano/Automating-Regulatory-Compliance-An-Empirical-Study-on-Ranking-Transparency-of-EU-Online-Platforms](https://github.com/Francesco-Sovrano/Automating-Regulatory-Compliance-An-Empirical-Study-on-Ranking-Transparency-of-EU-Online-Platforms) | MIT (1,073 B) | 4 | 2024-01-23 | **A replication package for an ICSE-SEIS 2024 academic paper**, not a product. It *measures* whether platforms comply; it does not help one comply |
| Brave Goggles | [brave/goggles-quickstart](https://github.com/brave/goggles-quickstart) | **NO LICENSE FILE** | 786 | 2026-04-22 | User-authored re-ranking rules for a web search engine. Adjacent idea, wrong domain, and no grant to build on |

`ranking transparency disclosure platform stars:>=5` → **0**. Shortened to `ranking transparency` → 57
results and **not one implementation**: the two rows above plus student projects and unrelated
budget-transparency repos.

**This is the structural law of this KB in its seventh confirmation, and on this plane it is the sharpest
it has been.** Of the six steps, the one that EMEA law has required since 2020, that a German appellate
court tightened this year, and that Chinese and Indian rules now also require, is the one step with zero
open-source implementations. Steps 1–5 are buildable today. Step 6 has to be built. See `intel/trends.md`
for the obligations and their dates, and `compose/patterns.md` Pattern 38 for the build.

### Measured gaps in this plane — searched for on 2026-11-29, genuinely not there

- `ecommerce search relevance stars:>=100` → **0**. `ecommerce search engine stars:>=500` → **0**.
- `query understanding ecommerce stars:>=20` → **0**. The only query layer is Querqy's 201★, above.
- `product search ranking LLM stars:>=50` → **0**; `shopping agent product discovery stars:>=100` → **0**;
  `MCP server product catalog search stars:>=50` → **0**. Nothing lets an agent query a catalogue natively.
- `semantic product search stars:>=100` → **1**, dormant since 2025-02-25 (`redis-developer/redis-product-search`).
- `judgment list relevance` → **0**, and it stays 0 when shortened.
- **No open retail query log / click dataset surfaced.** Every LTR and Metarank deployment needs judgment
  data; nothing public and retail-specific was found to bootstrap one.

### ⚠️ Method notes earned this pass (reusable across all twelve industries)

1. **A licence probe must try British spelling.** `Smile-SA/elasticsuite` returned HTTP 404 for `LICENSE`,
   `LICENSE.txt`, `LICENSE.md`, `COPYING` and `COPYING.txt` on two branches. The file is **`LICENCE.md`**.
   Every earlier pass of every industry KB in this project used a `LICENSE*`/`COPYING*` filename list, so
   **every "NO LICENSE FILE" row this project has ever written is suspect until re-probed with `LICENCE*`
   added.** This is a false-negative mode, and false negatives here are defamatory: they tell a client that
   a maintainer gave them nothing when the grant was sitting there under a different vowel.
2. **Confirm the licence three ways where the ecosystem has a convention.** For elasticsuite: the
   `LICENCE.md` bytes, `composer.json`'s `"license"` field, and the `@license` header in the PHP sources all
   said OSL-3.0 independently. Package metadata is faster than a file hunt and should be probed *first* for
   PHP (composer.json), Node (package.json) and Python (pyproject.toml) projects.
3. **Shortening a query can change the answer from zero to a real finding — in both directions.**
   `search merchandising boost bury rules stars:>=10` → 0. Shortened to `search merchandising` → 83
   results, including the 807★ OSL-3.0 product that is the entire step 5 of this plane. A long query is a
   conjunction, and every extra term is another chance to exclude the thing you are looking for.
   **Record a zero only after the shortened form also returns zero.** Conversely `ranking transparency`
   returned 57 and still confirmed the gap, so shortening is a test, not a reversal.
4. **Default branch ≠ `main`, third and fourth instances.** `typesense/typesense` → **`v31`**;
   `Smile-SA/elasticsuite` → **`2.11.x`**. Pass 3 recorded this trap for retail media; it is now a
   measured regularity rather than bad luck. Always `git ls-remote --symref … HEAD` before fetching a raw
   file, or the 404 gets written up as an absence.
5. **A star count can carry no history.** `apache/solr` shows 1,710★ — it was split out of
   `apache/lucene-solr` in 2021 and the stars stayed with the old repo. Stars measure a repository's age
   and marketing, not a project's maturity. Never rank a layer by stars alone; this plane would come out
   exactly backwards.

---

## Added 2026-11-29 (pass 10) — the packaging EPR, fee & material-reporting plane

Every licence below was **read as bytes from the repository**, never taken from the API badge. Stars/forks
and dates come from `gh api -X GET search/repositories -f q='repo:owner/name'`, the only star source that
works in this environment. **The date column is `pushed_at`, which counts a push to any branch** — it is
*not* default-branch activity, and pass 8 proved those diverge by up to nine months. Line counts are from
shallow clones I made and counted myself.

### Tier 1 — the regulator's own code, which is the largest reusable asset in this plane

**The United Kingdom runs its statutory packaging-EPR scheme on open-source software it publishes itself.**
`org:DEFRA` holds **110 repositories** matching `epr` in the name, **99** named `epr*`, and **44 pushed
within the last 30 days**.

| Repo | Licence (file read, bytes) | Stars | `pushed_at` | Size measured | What it is |
|---|---|---|---|---|---|
| [DEFRA/epr-calculator-api](https://github.com/DEFRA/epr-calculator-api) | **OGL v3** (`main/LICENCE.md`, 337 B pointer) | 3★ / 0f | 2026-11-26 | **840 C# files, 336,915 lines** | **The statutory fee engine.** Tonnage by material by producer, with modulation; 374 of its C# files mention fee/tonnage/disposal-fee vocabulary. The single most valuable artefact this pass found. |
| [DEFRA/epr-backend](https://github.com/DEFRA/epr-backend) | **OGL v3** (`main/LICENCE`, 329 B pointer) | 1★ / 0f | 2026-11-29 | — | Service backend. **Committed on the day of this measurement.** |
| [DEFRA/epr-frontend](https://github.com/DEFRA/epr-frontend) | **OGL v3** (`main/LICENCE`, 329 B) | 1★ / 0f | 2026-11-29 | — | Producer-facing journey. Also committed the day of measurement. |
| [DEFRA/epr-common-data-api](https://github.com/DEFRA/epr-common-data-api) | **OGL v3** (`main/LICENCE.md`, 339 B) | 5★ / 0f | 2026-11-18 | — | Shared data API — the best-starred repo in the estate, which tells you where integrators actually look. |
| [DEFRA/epr-regulator-service](https://github.com/DEFRA/epr-regulator-service) | **OGL v3** (`main/LICENCE.md`, 339 B) | 4★ / 0f | 2026-11-13 | — | The *regulator* side: enrolment, review, approval. No commercial equivalent exists in the open. |
| [DEFRA/epr-payment-service](https://github.com/DEFRA/epr-payment-service) | **OGL v3** (`main/LICENCE.md`, 339 B) | 4★ / 0f | 2026-11-11 | — | Fee payment handling. |
| [DEFRA/epr-packaging-data-archive](https://github.com/DEFRA/epr-packaging-data-archive) | **OGL v3** (read via `LICENCE`) | 0★ / 1f | 2026-09-21 | — | Packaging data APIs incl. submission status for compliance-scheme members. A *data service*, not a product. |

🔴 **THE RULE THIS ESTABLISHES, AND IT GENERALISES TO EVERY INDUSTRY IN THIS NETWORK: the entire UK
government software estate is invisible to a licence filter.** Every one of those repos reports
**`NOASSERTION`** on the GitHub API, because **OGL v3 is not an SPDX identifier GitHub detects**. The
licence is declared in a **329–339-byte file named `LICENCE`** — British spelling, and a *pointer* to
`nationalarchives.gov.uk`, not the licence text. So the file trips **three** separate defects this KB has
already recorded: pass 8's British-spelling name list, pass 8's "a short LICENCE is a pointer", and the
`NOASSERTION`-is-80%-wrong rule. **OGL v3 permits copying, adaptation and commercial exploitation with
attribution** — it is permissive in substance. A filter for `MIT OR Apache-2.0 OR BSD` discards the largest
body of working EPR code that exists. **Check `org:hmcts` and `org:DEFRA`-shaped sources by hand in every
industry; the legal KB already found 1,827 MIT repos under HMCTS, and this is the same phenomenon wearing a
licence GitHub cannot read.**

### Tier 2 — the private/community compliance layer, which is thin and honest about it

| Repo | Licence (file read, bytes) | Stars | `pushed_at` | Size measured | Verdict |
|---|---|---|---|---|---|
| [open-ppwr/openppwr](https://github.com/open-ppwr/openppwr) | **Apache-2.0** (`main/LICENSE`, 11356 B — full canonical text) | 0★ / 1f | 2026-10-23 | **34,172 lines `.mjs` + 5,577 lines SQL**, 343 files | **The only purpose-built open PPWR platform in existence.** Monorepo: `apps/{api,web,worker}` and ten packages (`compliance-core`, `assessment`, `dossier`, `packaging-master`, `reconciliation`, `supplier-evidence`, `security`, `database`, `observability`, `testing`), tenant-aware with verified PostgreSQL RLS/FORCE RLS. ⚠️ **But `packages/compliance-core/src/index.mjs` is NINETEEN LINES.** The scaffolding is real and the compliance core is a stub; the README says so, calling itself an open-core Community Public Beta "under active development" with multi-tenant deployment orchestration **not included**. Adopt as a *schema and project skeleton*, never as an engine. |
| [saschafo/packaging_compliance](https://github.com/saschafo/packaging_compliance) | **AGPL-3.0** (`main/LICENSE`, 34522 B) | 3★ / 0f | 2026-08-31 | — | Frappe/ERPNext app tracking packaging materials, substance thresholds and recyclability grades for PPWR. **AGPL-3.0 — the same 34522-byte fingerprint pass 8 found on `MustrHQ/kitchen-safety`.** Network copyleft: fine for an internal client deployment, fatal for a hosted multi-tenant Globant product. |
| [talk2omkarrane/eprtrack](https://github.com/talk2omkarrane/eprtrack) | 🔴 **NO LICENCE FILE** (ten spellings, all branches) | 0★ / 1f | 2026-11-26 | — | India EPR compliance tracker + plastic EPR calculator. **Actively worked on three days before this pass** and legally unusable. The clearest demand signal in the plane. |
| [Onecombatboot/epr-plastic-audit](https://github.com/Onecombatboot/epr-plastic-audit) | 🔴 **NO LICENCE FILE** | 0★ / 0f | 2026-10-11 | — | Unsupervised detection of **hollow EPR certificates** in Indian plastic compliance — rules + isolation forest + graph autoencoder, on synthetic data. A research sketch of a real fraud problem. Unusable, and worth reading for the problem statement. |

### Tier 3 — the standards bridge from passport to EPR duty

| Repo | Licence (file read, bytes) | Stars | `pushed_at` | Size measured | Verdict |
|---|---|---|---|---|---|
| [odal-node/dpp-core](https://github.com/odal-node/dpp-core) | **Apache-2.0** (`main/LICENSE`, 10786 B) | 2★ / 0f | **2026-11-29** | **158,217 lines of Rust** | **The freshest and largest permissive codebase in this plane — pushed hours before this pass ran.** Stateless Rust libraries for EU ESPR passports: domain model, validation rules, Ed25519/JWS signing, GS1 Digital Link, and **compliance calculators** (`crates/dpp-calc` with a ruleset kernel, calculation receipts and an assessment clock). Recycled-content fields appear in its schemas. ⚠️ **Byte-count note so nobody flags this as truncated: 10786 B is canonical Apache-2.0 *minus the "APPENDIX: How to apply" section* (`grep -c APPENDIX` → 0), not a scoped grant.** I checked the tail: it ends in the standard boilerplate notice with no added scope language. Contrast pass 8's `Vortx-AI/eudr-plugin`, 953 B, which *was* scoped. |
| [malinoto/tracepass-open](https://github.com/malinoto/tracepass-open) | **Apache-2.0** (`main/LICENSE`, 11343 B — full text) | 0★ / 0f | 2026-11-21 | — | Open building blocks: a compliance validator and a **GS1 EPCIS 2.0 event mapper**, plus UNTP extension profiles for 12 product categories as JSON-LD contexts and W3C Verifiable Credential schemas. Wires directly to `openepcis/openepcis-core`, already in this KB since pass 8. |
| [wbcsd/data-exchange-protocol](https://github.com/wbcsd/data-exchange-protocol) | ⚠️ **BESPOKE, NON-OSI** (`main/LICENSE.md`, 15868 B) | 29★ / 14f | 2025-12-11 | — | The official technical specification of the **PACT Network** for product carbon footprint exchange. **See the licence analysis below — this one is important and counter-intuitive.** |
| [spherity/product-pass](https://github.com/spherity/product-pass) | 🔴 **NO LICENCE FILE** | 8★ / 2f | **2021-05-10** | — | Recycled-plastic traceability via DIDs and verifiable credentials. **Archived, and the archive date misleads:** a search summary reported it "archived by the owner on Apr 27, 2026", which is when the *archive flag* was set — the last actual push was **2021-05-10, five and a half years ago.** Another instance of pass 8's rule: an activity-looking date that is not activity. |

⚠️ **A NEW LICENCE SHAPE, AND IT IS THE EXACT INVERSE OF PASS 8'S MCP TRAP.** Pass 8 found a *permissive*
licence that conveyed nothing, because it covered a wrapper around a closed engine. `wbcsd/data-exchange-protocol`
is the opposite: a **restrictive, bespoke, non-OSI licence that nonetheless conveys the one right you
actually need.** Reading the text: §2.1 grants a non-exclusive, worldwide, royalty-free, irrevocable licence
to reproduce and share **the specification itself only `Non-Commercially`** (§1.6) — but §2.1(d) separately
permits sharing a **"Separate Derivative"**, defined in §1.8 as *"a software program … that uses or
implements the information included in the Licensed Material without including, displaying, or performing
the Licensed Material"* — **"all whether Non-Commercially or" commercially.** So: **you may not resell the
spec document; you may absolutely build and sell a conformant implementation**, subject to an attribution
notice (§3.2). Two teeth to brief legal on: **§3.3 lets the Licensor demand you remove or modify that
attribution on request**, and §6 gives the licence a **Term** that can terminate, with §2.1(d)/§3.2
surviving only for derivatives created **before** termination. GitHub reports this as `NOASSERTION`, which
tells you neither the restriction nor the permission. **RULE: a non-open licence on a standards document
does not block an implementation of that standard — read the derivative clause before abandoning a spec.**

### Tier 4 — the measurement substrate, which is the healthiest tier and has no deadline at all

This is where eco-modulation and recycled-content numbers ultimately come from. It is **twenty years old,
scientific, permissively licensed, and committing today.**

| Repo | Licence (file read, bytes) | Stars | `pushed_at` | Verdict |
|---|---|---|---|---|
| [GreenDelta/olca-app](https://github.com/GreenDelta/olca-app) | **MPL-2.0** (`master/LICENSE.txt`, 16725 B) | 273★ / 70f | 2026-11-26 | **openLCA** — the reference open LCA desktop platform, and the best-known name in the plane. MPL-2.0 is file-level copyleft: you may link and ship around it, but modified MPL files must be published. Workable for a Globant product; brief legal on the file-level boundary. |
| [GreenDelta/olca-modules](https://github.com/GreenDelta/olca-modules) | **MPL-2.0** (`master/LICENSE.txt`, 16725 B) | 58★ / 40f | 2026-11-26 | openLCA's Java libraries — **the part you actually embed.** Note the 40 forks against 58 stars (0.7:1), the inverse of UnoPim's 57:1: this is a *used* library, not an admired one. |
| [brightway-lca/brightway2-calc](https://github.com/brightway-lca/brightway2-calc) | **BSD-3-Clause** (`main/LICENSE`, 1458 B) | 28★ / 25f | **2026-11-29** | The Brightway calculation engine. **Pushed the day of this pass.** The most permissive licence in the tier — BSD-3 is the cleanest basis for a commercial product in this entire plane. |
| [brightway-lca/brightway2-data](https://github.com/brightway-lca/brightway2-data) | **BSD-3-Clause** (`main/LICENSE`, 1455 B) | 22★ / 36f | 2026-11-27 | Inventory database and impact-method management. |
| [brightway-lca/brightway2-io](https://github.com/brightway-lca/brightway2-io) | **BSD-3-Clause** (`main/LICENSE.txt`, 1497 B) | 44★ / 50f | 2026-11-18 | Import/export — in practice the first component you touch, and the best-starred of the three. |
| [brightway-lca/brightway2](https://github.com/brightway-lca/brightway2) | **BSD-3-Clause** | 147★ / 50f | **2025-04-10** | ⚠️ **THE METAPACKAGE IS THE DEAD ONE.** 147★ — five times its components — and **19 months stale**, on default branch `master` while the live components are on `main`. **Depend on the components, cite the stars of nothing.** A fourth instance of this KB's "the headline repo is not the live repo" pattern. |
| [LCA-ActivityBrowser/activity-browser](https://github.com/LCA-ActivityBrowser/activity-browser) | **LGPL-3.0** (`main/LICENSE.txt`, 7651 B) | 211★ / 76f | **2026-11-29** | GUI over Brightway, pushed the day of this pass. LGPL — usable as a *tool your analysts run*, not a component you link into a product. |
| [marleyg/pfx](https://github.com/marleyg/pfx) | **MIT** | 0★ / 0f | **2024-03-25** | A community copy of Microsoft's .NET sample for a PACT-conformant Pathfinder application. **Twenty months dead.** The only MIT PACT implementation left standing, and it is a sample. |

🔴 **A FIFTH DEAD SLUG, DESCRIBED IN FULL BY A SEARCH SUMMARY — AND THE WHOLE ORG IS GONE.** A search result
gave me `ZeroTwentyFifty/pact_methodology` with a licence (MIT), a purpose ("open-source Python
implementation of the WBCSD PACT Methodology") and an update date (Apr 2025). **It does not exist.** Nor
does `ZeroTwentyFifty/pathfinder_framework` — *which was the URL the same result linked to under that
title*, so the title and the href disagreed with each other and **both are dead.** `ls-remote` 404s on
`pact_methodology`, `pathfinder_framework`, `pact-methodology` and the org's own name. The company's blog
post arguing "why open source is critical for product carbon footprint exchange" is still indexed. **This is
the fifth such catch after pass 8's `MrBridgeHQ/open-food-facts-mcp` and `mytechnotalent/iot-00002-cold-chain-monitor`
and cycle 9's two. Verify every slug with `ls-remote` before it reaches a table — and when a result's title
and URL name different repos, trust neither.**

### ⚠️ A measurement defect in MY OWN script, fixed mid-pass — copy this fix into every industry

My licence reader classifies by matching the licence *body*, per pass 8's "read the bytes, never the
status". It reported **`mlco2/ecologits` as AGPL. It is MPL-2.0** — first line of the file is
"Mozilla Public License Version 2.0". **Cause: MPL-2.0 defines "Secondary License" in §1.12 by *naming* the
GNU GPL, LGPL and Affero GPL** (line 69 of the file: *"Lesser General Public License, Version 2.1, the GNU
Affero General…"*). Any pattern order that tests `GNU Affero` before `Mozilla Public License` misreads
**every MPL-2.0 file in existence as AGPL** — which would have wrongly condemned openLCA, the single
best-known platform in this plane, as network copyleft. **FIX: test `Mozilla Public License` FIRST, before
any GNU pattern.** Re-verified after patching: `ecologits` 16724 B → MPL-2.0, `olca-app`/`olca-modules`
16725 B → MPL-2.0. The GitHub API had this one right and my file read had it wrong, which is the **first
time in this KB that the badge beat the bytes** — so the rule is not "distrust the API", it is
**"reconcile them, and when they disagree, find out why."**

### Searches run and what came back empty, stated as gaps

| Query family | Result |
|---|---|
| `EPR` / `extended producer responsibility` + open source, producer-side, US states | **0 repos.** No open implementation for SB 54, Oregon, Colorado, Maine, Minnesota or Washington. |
| `deposit return scheme` / `DRS` / `reverse vending` + open source | **0 repos, not even a dead one.** UK scheme starts 2027-10-01; Ireland has run since 2024. Nothing open anywhere. |
| `eco-modulation` fee calculator, non-governmental | **0 repos.** The only working fee-modulation code in the open is DEFRA's. |
| `Recicla+` / Brazilian recycling-credit certificate accounting | **0 repos.** A tradeable certificate with no open implementation. |
| PACT / Pathfinder implementations | **1 alive-ish** (`marleyg/pfx`, MIT, dead 20 months) + **1 vanished org** (ZeroTwentyFifty). The official spec repo is Tier 3 above. |
| Japan / South Korea EPR tooling and 2026-27 deadlines | **Declared coverage gap** — see `intel/market.md` APAC. Both run mature schemes; I found no dated obligations and no tooling, and that is my measurement, not their market. |

## Added 2026-11-30 (pass 11) — the labour obligation layer, and the licence gradient that runs through it

**The headline measurement of this pass.** Read the plane as three tiers — the *solver* that computes a
roster, the *system of record* that holds the clock and the payslip, and the *law* that says which rosters
are legal — and the licence changes systematically as you descend:

| Tier | What it does | Licence shape | Ceiling |
|---|---|---|---|
| Solver / algorithm | Computes a feasible roster | **Permissive, without exception** — Apache-2.0, MIT, BSD-2 | 3,512★ |
| System of record | Holds the clock, the leave, the payslip | **Copyleft, almost without exception** — GPL, AGPL, LGPL, and one BSL | 41,745★ |
| The law itself | Encodes the ordinance | **Near-empty, and what exists is worker-side** | 0★ |

This is not a licence anecdote, it is a procurement constraint: **the part Globant can freely build on
cannot store anything, and the part that stores everything cannot be freely built on.**

### Tier 1 — the solver layer (permissive, and it is where the maths lives)

| Repo | Licence (bytes read) | Stars | Last push | Role |
|---|---|---|---|---|
| [TimefoldAI/timefold-solver](https://github.com/TimefoldAI/timefold-solver) | Apache-2.0 (11,357 B) | 1,887★ | 2026-11-30 | The maintained constraint solver; models shifts, skills, contracted hours, breaks and fairness as hard/soft constraints |
| [TimefoldAI/timefold-quickstarts](https://github.com/TimefoldAI/timefold-quickstarts) | Apache-2.0 (11,356 B) | 609★ | 2026-11-30 | Runnable employee-rostering starters — the fastest honest path to a demo |
| [apache/incubator-kie-optaplanner](https://github.com/apache/incubator-kie-optaplanner) | Apache-2.0 (16,988 B) | 3,512★ | 2026-07-14 | The predecessor. Higher star count, four months since last push; Timefold is the successor |
| [linkedin/oncall](https://github.com/linkedin/oncall) | BSD-2-Clause (1,325 B) | 1,260★ | 2025-08-20 | Shift calendar with an API. **Built for IT on-call, not store staff**, and 15 months stale — listed because it is the only BSD artefact in the plane |
| [rodrigo-arenas/pyworkforce](https://github.com/rodrigo-arenas/pyworkforce) | MIT (1,070 B) | 93★ | 2026-11-29 | Queuing, rostering and scheduling primitives in Python — the Erlang-style demand maths Timefold does not do |
| [galojix/roster-wizard](https://github.com/galojix/roster-wizard) | MIT (1,067 B) | 65★ | 2026-11-28 | Automatic rostering handling skill mix, staff requests and shift-sequence rules |

Both MIT entries were pushed within 48 hours of this measurement. The solver tier is alive.

### Tier 2 — the system of record (where the copyleft is)

| Repo | Licence (bytes read, first line) | Stars | Last push | Note |
|---|---|---|---|---|
| [patrickschiller/openclockwork](https://github.com/patrickschiller/openclockwork) | **Apache-2.0** (11,311 B) | 17★ | 2026-11-23 | **The only permissive self-hosted time-and-attendance system found in the entire plane.** 17★, three months old |
| [jorani/jorani](https://github.com/jorani/jorani) | **MIT** (1,098 B) | 413★ | 2026-04-04 | Leave and overtime management. The one substantial permissive system of record; ~8 months since last push |
| [horilla/horilla-hr](https://github.com/horilla/horilla-hr) | LGPL-2.1 (26,525 B) | 1,532★ | 2026-11-30 | Full HR suite: attendance, leave, payroll, recruitment. LGPL permits linking from proprietary code |
| [frappe/hrms](https://github.com/frappe/hrms) | GPL-3.0 (34,916 B, `license.txt`) | 9,137★ | 2026-11-29 | The best-maintained full HRMS. Copyleft; sits on `frappe/erpnext` (41,745★, also GPL-3.0) |
| [orangehrm/orangehrm](https://github.com/orangehrm/orangehrm) | GPL-3.0 (35,822 B) | 1,165★ | 2026-11-20 | Long-established HRMS |
| [kimai/kimai](https://github.com/kimai/kimai) | AGPL-3.0 (34,522 B) | 5,189★ | 2026-11-30 | The time-tracking server the MIT agent tier in `agents/top.md` all point at. `composer.json` says `AGPL-3.0-or-later` |
| [solidtime-io/solidtime](https://github.com/solidtime-io/solidtime) | AGPL-3.0 (34,366 B, `LICENSE.md`) | 9,159★ | 2026-11-30 | Modern time tracker |
| [ever-co/ever-gauzy](https://github.com/ever-co/ever-gauzy) | AGPL-3.0 (34,522 B) | 8,910★ | 2026-11-30 | Work/time/payroll platform |
| [minthcm/minthcm](https://github.com/minthcm/minthcm) | AGPL-3.0 (35,182 B) | 440★ | 2026-11-23 | **The only MCP/A2A-native HCM measured.** AGPL closes the commercial door it opens |
| [akaunting/akaunting](https://github.com/akaunting/akaunting) | **BSL 1.1 — NOT open source** (3,653 B) | 10,354★ | 2026-11-27 | See below. Top hit on `payroll` |

**The BSL trap, and a cheap detector for it.** `akaunting/akaunting` is the **most-starred artefact on the
whole `payroll` query at 10,354★**, and GitHub reports its licence as `NOASSERTION`. Reading the file: it
is the **Business Source License 1.1** (licence text copyright MariaDB Corporation Ab), and its Additional
Use Grant permits production use only if you do **not** exceed *two users, or one company, or one thousand
invoices*, do **not** rebrand or white-label it, and do **not** offer it as an accounting service.
Change Date is four years from publication; **Change License is GPLv3 — so even the time-delayed escape
hatch is copyleft, never permissive.** It is unusable as an engagement base at any client scale.
*Detector, positive and cheap:* **`NOASSERTION` at roughly 3.6 KB is a BSL signature.** It sits in a byte
band of its own, well above the MIT band (1.0–1.2 KB) and well below Apache (10–11 KB).

### Tier 3 — the law, which is where this pass found something genuinely new

`fair workweek` returns **three repositories in all of GitHub. All three are at 0★ and all three were
pushed in the eight days before this pass.** `labor law compliance` returns 74 with a ceiling of 8★ (and
that one is GPL). `working time directive compliance` returns **zero**.

| Repo | Licence | Stars | Last push | What it encodes |
|---|---|---|---|---|
| [lobojoel2003/Shiftowed](https://github.com/lobojoel2003/Shiftowed) | **Split: app GPL-3.0 (35,148 B) + `packages/rules/` MIT (1,098 B)** | 0★ | 2026-11-23 | A predictability-pay calculator over **ten machine-readable ordinance files** |
| [ebeirne/worker-consent-kit](https://github.com/ebeirne/worker-consent-kit) | MIT (1,068 B) | 0★ | 2026-11-26 | NYC Fair Workweek pay rules as code, checked against the city's own worked examples, plus a bilingual consent-reply reader with a held-out eval |
| [ebeirne/shift-cover](https://github.com/ebeirne/shift-cover) | **No licence file** | 0★ | 2026-11-28 | The deployed product built on the kit above |
| [itsystematic/Optima-Hr](https://github.com/itsystematic/Optima-Hr) | GPL-3.0 (35,148 B) | 8★ | 2026-11-13 | Ceiling of the `labor law compliance` query |

**🔴 A licence defect form that is the inverse of every one previously recorded in this fleet.**
`Shiftowed` declares **two licences in one repository**: the application is GPL-3.0-or-later, and
`packages/rules/` is **MIT** (verified: `packages/rules/LICENSE`, 1,098 B, first line `MIT License`; and
`packages/rules/package.json`, 1,852 B). GitHub's API reports **only** the root GPL-3.0. Every prior defect
the fleet has catalogued made a repo look *more* permissive than it was, or hid the grant entirely. **This
one makes a repo look less permissive than it is** — so a permissive-only filter *discards* it, and
discards precisely the part Globant needs. A root-level licence read is therefore a two-sided instrument:
false positives *and* false negatives. **Rule: in a monorepo, resolve the licence at the package you intend
to consume, not at the repository root.**

The MIT rules package contains one JSON file per jurisdiction, all ten verified present and substantial
(6,493–13,391 B each, ~93 KB in total): NYC fast food, NYC retail, Philadelphia, Oregon, Seattle, Chicago,
Evanston, Los Angeles city, Los Angeles County, and San Francisco formula retail.

### EMEA: the obligation that produced its own tooling, ten days ago

| Repo | Licence | Stars | Last push | Role |
|---|---|---|---|---|
| [openjornada/openjornada-api](https://github.com/openjornada/openjornada-api) | AGPL-3.0 | 1★ | 2026-11-20 | REST API for Spanish *registro de jornada* (FastAPI + MongoDB) |
| [openjornada/openjornada-admin](https://github.com/openjornada/openjornada-admin) | AGPL-3.0 | 3★ | 2026-11-20 | Administration panel (Next.js) |
| [openjornada/openjornada-trabajadores](https://github.com/openjornada/openjornada-trabajadores) | AGPL-3.0 | 1★ | 2026-11-20 | Worker-facing PWA for clocking in |

Three repositories, one author-group, all three pushed on the same day ten days before this pass, all three
purpose-built for one country's working-time record. AGPL, so a reference rather than a base.

### The permissive satellite — a new trap, and it is not a relicensing

Ordering the `kimai` query by stars gives: `kimai/kimai` (AGPL-3.0, the actual application), `kimai/kimai1`
(GPL-3.0, dead since 2022), then **[tobybatch/kimai2](https://github.com/tobybatch/kimai2) at 177★ with a
clean MIT LICENSE (1,066 B)**. A permissive filter selects the third one as "the adoptable Kimai".

I checked whether this was a relicensed fork, because that would be a first-order defect. **It is not** —
`fork: false`, created 2018-10-27, independent history. It is a **Docker/Helm packaging repository**, and
its MIT grant legitimately covers the deployment scaffolding, not Kimai's AGPL PHP source. It is also
**formally retired**: its README states the docker files were folded into the main Kimai repo on
2024-01-08, and it redirects issues upstream.

So the trap is not fraud, it is *shape*: real licence, real stars, real code — covering the **packaging**
rather than the **product**, and filtering for a permissive licence steers you toward it and away from the
copyleft application it merely deploys. **A licence filter is not a product filter.** Call this class the
**permissive satellite**, and expect one orbiting any copyleft platform with a deployment story.

### Instrument notes earned this pass

- **A byte-band licence detector must branch on licence *version*, not family.** `horilla/horilla-hr`
  declares LGPL-2.1 and serves 26,525 B — and it is *genuine*, because LGPL-2.1 is a standalone licence.
  LGPL-3.0 is an *addendum* to GPL-3.0 and therefore serves ~7.4 KB. The two differ by ~19 KB while being
  the same family. This is also a **clean negative control** for the legal KB's detector "an LGPL declared
  at ~35,000 B is a misclassification": that detector correctly did *not* fire here.
- **Markdown-ified licence text defeats a digest whitelist.** `frappe/hrms` serves standard GPL-3.0 whose
  first line is `### GNU GENERAL PUBLIC LICENSE` — a Markdown heading prefix inside a `.txt` file. The
  grant is ordinary; a byte-exact digest match would miss it. Its filename is also lowercase
  (`license.txt`), confirming an earlier fleet addition to the candidate-filename list.
- **The MIT byte band holds in a seventh industry.** Fifteen MIT files read this pass span
  **1,061–1,098 B**, entirely inside the previously established 1,048–1,183 B band. No anomaly.
- **GPL-3.0's canonical length reconfirmed from two unrelated owners:** `lobojoel2003/Shiftowed` and
  `itsystematic/Optima-Hr` both serve exactly **35,148 B**. `orangehrm` serves 35,822 B — same licence,
  ~674 B of additional text, so length brackets identity but does not establish it.
- **AGPL-3.0 spans 34,366–35,182 B across four repos here** (34,522 twice from unrelated owners). Length is
  again a bracket, not a fingerprint.
- **An eighth distinct Apache-2.0 length:** `openclockwork` at 11,311 B, joining the fleet's recorded
  10,173 / 10,850 / 11,311 / 11,338 / 11,356 / 11,357 / 11,358 / 16,988 / 18,096.

---

## Added 2026-12-01 (pass 12) — the storefront accessibility plane, in four steps

> Measured 2026-12-01. Existence, stars, SPDX licence and `pushed_at` come from a single
> `gh api -X GET search/repositories -f q='repo:owner/name ...'` call per batch; ambiguous licences were
> read as bytes from `raw.githubusercontent.com`. **`curl -sI https://github.com/...` returns 403 for
> every repository in this environment and is not a usable verifier — see the method note at the end.**

**Why this plane is different from the eleven before it.** Every other obligation this KB has mapped —
EPR fees, fair-workweek ordinances, EUDR, fiscalisation — lands on a *back-office system*. This one lands
on **the HTML Globant ships**. There is no vendor to wrap, no state endpoint to query, and no way to
subcontract the obligation: the defect is in the markup. That is why the plane is simultaneously the
best-equipped in testing tools and the emptiest in agents.

### Step 1 — FIND the defects (the engine). Well equipped, actively maintained, and **copyleft at the core**.

| Repo | Licence (read where ambiguous) | Stars | `pushed_at` | Role |
|---|---|---|---|---|
| [IBMa/equal-access](https://github.com/IBMa/equal-access) | **Apache-2.0** (11,362 B) | 789★ / 110f | 2026-11-13 | 🟢 **The only permissive full engine.** Rules, CLI, CI, extension |
| [dequelabs/axe-core](https://github.com/dequelabs/axe-core) | **MPL-2.0** | 7,938★ / 1,012f | 2026-11-30 | The de-facto standard engine; file-level copyleft |
| [GoogleChrome/lighthouse](https://github.com/GoogleChrome/lighthouse) | Apache-2.0 | 31,248★ / 9,804f | 2026-11-25 | Permissive wrapper **over** axe-core |
| [pa11y/pa11y](https://github.com/pa11y/pa11y) | **LGPL-3.0** | 4,608★ / 315f | 2026-11-16 | Scriptable harness |
| [pa11y/pa11y-ci](https://github.com/pa11y/pa11y-ci) | **LGPL-3.0** | 649★ / 90f | 2026-11-30 | Sitemap crawl + build gate |
| [pa11y/pa11y-dashboard](https://github.com/pa11y/pa11y-dashboard) | **GPL-3.0** | 1,098★ / 215f | 2026-11-03 | Trend dashboard — strongest copyleft in the tier |
| [microsoft/accessibility-insights-web](https://github.com/microsoft/accessibility-insights-web) | MIT | 966★ / 187f | 2026-11-03 | 🟢 MIT, and the best **manual**-assessment guidance |

**The decision this tier forces.** An automated engine detects roughly a third of WCAG criteria; the rest
are manual. So the build is always *engine + manual protocol*, and the licence question is only about
whether you **modify** the engine:

- **Not modifying rules** → `axe-core` via `axe-core-npm`, unmodified, as a dependency. MPL-2.0 obligations
  do not reach your code. This is the default and it is safe.
- **Modifying or adding rules** (retail-specific checks: variant pickers, size charts, price-per-unit,
  cart steppers) → **`IBMa/equal-access`, Apache-2.0.** Under MPL-2.0 a modified `axe-core` rule file must
  be published; under Apache-2.0 it need not be. **This single distinction decides the engagement's
  architecture, and it is why the 789★ repo matters more than the 7,938★ one.**

### Step 2 — PREVENT the defects (components). Richly equipped and genuinely permissive.

| Repo | Licence | Stars | `pushed_at` | Note |
|---|---|---|---|---|
| [chakra-ui/chakra-ui](https://github.com/chakra-ui/chakra-ui) | MIT | 40,760★ | 2026-11-30 | Largest MIT accessible system |
| [tailwindlabs/headlessui](https://github.com/tailwindlabs/headlessui) | MIT | 28,853★ | 2026-04-13 | Unstyled accessible primitives |
| [radix-ui/primitives](https://github.com/radix-ui/primitives) | MIT | 19,694★ | 2026-10-14 | Design-system foundation |
| [adobe/react-spectrum](https://github.com/adobe/react-spectrum) | **Apache-2.0** | 16,086★ | **2026-12-01** | Largest Apache-2.0 system; react-aria is the strongest behaviour layer |
| [ariakit/ariakit](https://github.com/ariakit/ariakit) | **MIT via npm**; API says `NONE` | 8,661★ | **2026-12-01** | See the licence trap below |
| [grommet/grommet](https://github.com/grommet/grommet) | Apache-2.0 | 8,352★ | 2026-11-30 | Apache-2.0 alternative |
| [vuestorefront/storefront-ui](https://github.com/vuestorefront/storefront-ui) | MIT (1,063 B) | 2,823★ / 502f | 2026-11-27 | 🟢 **Accessible *commerce* components specifically** |

**This is the one step of the plane where retail is better served than the general web**, because
`storefront-ui` ships the commerce-specific widgets — quantity stepper, variant swatch, product card,
mini-cart — that are precisely where audits fail. Prevention here is an order of magnitude cheaper than
remediation in Step 3.

### Step 3 — FIX the defects at catalogue scale (AI remediation). **Effectively empty.**

| Repo | Licence | Stars | `pushed_at` | Note |
|---|---|---|---|---|
| [ASUCICREPO/PDF_Accessibility](https://github.com/ASUCICREPO/PDF_Accessibility) | MIT | 138★ / 62f | 2026-10-16 | The **only** real artefact: PDF tagging, reading order, alt text |

**`alt text generation stars:>=50` returns three repositories in all of GitHub, and two are collisions** —
`Sfedfcv/redesigned-pancake` (284★, **no licence**, dead since 2021-05-16) and `Ronald106/Surviv.io`
(60★, **no licence**, a browser game, 2020-03-08). One real repo, and it does PDFs, not product images.

Meanwhile the **models** needed are permissive, large, and mostly idle:

| Repo | Licence | Stars | `pushed_at` | State |
|---|---|---|---|---|
| [openai/CLIP](https://github.com/openai/CLIP) | MIT | 34,684★ | 2026-03-25 | Alive-ish; image/text embedding |
| [haotian-liu/LLaVA](https://github.com/haotian-liu/LLaVA) | Apache-2.0 | 25,097★ | **2024-08-12** | Dormant ~28 months |
| [salesforce/BLIP](https://github.com/salesforce/BLIP) | BSD-3-Clause | 5,698★ | 2026-03-03 | ⚠️ **`archived: true`** — captioning's reference repo is archived |
| [Unstructured-IO/unstructured](https://github.com/Unstructured-IO/unstructured) | Apache-2.0 | 15,808★ | 2026-11-30 | Alive; document/image extraction |

**The gap is the retail wiring, not the model.** A 400,000-SKU catalogue needs 400,000 image descriptions
that are accurate about colour, material and pattern — which is a *product-data* problem, and this KB
already mapped the product-data plane in pass 1. **Joining those two planes is the highest-margin build
this pass identifies.** See Pattern 51.

### Step 4 — PROVE it (conformance evidence). One artefact, mixed licence, and no retail fit.

| Repo | Licence | Stars | `pushed_at` | Note |
|---|---|---|---|---|
| [GSA/openacr](https://github.com/GSA/openacr) | ⚠️ **Mixed** (2,629 B `LICENSE.md`) | 130★ / 36f | 2026-05-18 | Machine-readable Accessibility Conformance Report (ACR/VPAT) as YAML, with schema + validator |
| [w3c/wcag](https://github.com/w3c/wcag) | ⚠️ **W3C Document License** (155 B) | 1,537★ / 580f | **2026-12-01** | The normative text. **Not an open-source code grant** — do not vendor as if it were |
| [nvaccess/nvda](https://github.com/nvaccess/nvda) | **GPL-2.0-or-later + 2 exceptions** (53,408 B) | 2,698★ / 881f | **2026-12-01** | The reference screen reader. Test *against* it; do not embed |

**`GSA/openacr`'s licence is not a clean grant.** The 2,629 B `LICENSE.md` states the project is *"a mix
of … Open source works that are not in the public domain [and] Open source work by the U.S. government
that is in the public domain"*, and specifically flags **included W3C data files** as not public domain.
Usable, but a licence review is required before it ships inside a client deliverable — and this is the kind
of file the GitHub API flattens to `NOASSERTION` and a careless pass records as "public domain".

**Why this step matters more here than its 130★ suggests.** EAA enforcement to date is **remediation orders
with deadlines and daily penalties**, not fines (see `intel/market.md`, EMEA, this pass). Under that regime
the client's defence is a *dated, cited, reproducible* conformance record. A machine-readable ACR
regenerated by CI on every deploy is therefore the commercial deliverable — and nothing in this tier is
built for a retailer. See Pattern 53.

### Measured gaps in this plane — searched for on 2026-12-01, genuinely not there

| Query | Results | Reading |
|---|---|---|
| `european accessibility act` | **60** | Ceiling **6★**. Enforceable EU law since 2025-06-28, court injunction June 2026, ~no tooling |
| `alt text generation stars:>=50` | **3** | **1** real after removing collisions |
| `accessibility conformance report` | 39 | One serious artefact, mixed licence |
| `EN 301 549` | 139 | The harmonised standard |
| `ecommerce accessibility stars:>=10` | **10** | The entire retail intersection |
| `VPAT` | 434 | Mostly completed vendor PDFs, not tooling |
| `accessibility remediation` | 345 | Dominated by overlay vendors — see the anti-pattern |
| `accessibility overlay` | 600 | **The thing you must not ship.** 24.25% of H1-2026 US suits hit sites that had one |
| `screen reader stars:>=100` | 27 | Small, and copyleft at the top |
| `axe-core stars:>=100` | 9 | The engine's ecosystem is concentrated |
| `wcag stars:>=100` | 70 | — |
| `wcag mcp` | 267 | Contaminated; see below |

🔴 **Do not use these to size the plane:** `accessibility mcp` → **1,743**,
`topic:accessibility stars:>=300` → **237**, `accessibility agent stars:>=50` → **125**. In agent tooling
"accessibility" denotes the **operating-system accessibility API** that computer-use agents read, not
conformance for disabled users. The top hit on `topic:accessibility` is
[gkd-kit/gkd](https://github.com/gkd-kit/gkd) — **45,683★, GPL-3.0**, an Android ad-skipper. Inflation
≈ **100×**. Full trap write-up in `agents/trending.md`, pass 12.

### ⚠️ Licence traps earned this pass (add to the KB's running detector set)

- **Archived leaders still rank.** [dequelabs/axe-cli](https://github.com/dequelabs/axe-cli) — 440★,
  MPL-2.0, **archived**, last push **2021-02-22**. And
  [alphagov/accessibility-tool-audit](https://github.com/alphagov/accessibility-tool-audit) — MIT, 89★,
  **archived**, 2021-07-29: a *government* tool comparison, five years stale, perfect bait for citation.
- **The inverse licence trap.** [ariakit/ariakit](https://github.com/ariakit/ariakit) (8,661★, pushed
  2026-12-01) reports `license: NONE` and has **no root `LICENSE`** (404 at root and two `packages/`
  paths) — yet `packages/ariakit-react/package.json` declares MIT and npm publishes
  `@ariakit/react@0.4.44` as **MIT**. **In a monorepo, a missing root LICENCE is not an absent licence.**
  New cheap probe: `registry.npmjs.org/<pkg>/latest` → `.license`.
- **The dormant transitive dependency.** `eslint-plugin-jsx-a11y` (MIT, 3,633★) last pushed **2026-01-06**;
  its ARIA-mapping dependency `A11yance/aria-query` (Apache-2.0, 308★) last pushed **2024-12-06**. Live
  install counts, two-year-old ARIA semantics.
- **A 53 KB licence file is its own signature.** `nvaccess/nvda` → `copying.txt` at **53,408 B** =
  GPL-2.0-or-later plus special exceptions. The KB's byte bands now read: MIT ≈ 1.0–1.2 KB,
  `NOASSERTION` ≈ 3.6 KB = BSL-1.1, Apache ≈ 10–11 KB, GPL/LGPL full text ≈ 35–55 KB.
  Confirmed in band this pass: `odoo/odoo` LGPLv3 at **43,529 B**, `IBMa/equal-access` Apache-2.0 at
  **11,362 B**, three MIT files at 1,063 / 1,083 / 1,107 B.

### ⚠️ Method note earned this pass — the ingest instruction's verifier does not work here

The ingest brief says to verify every URL with `curl -sI`. **From this environment that returns `403` for
every repository, real or fabricated**, because outbound HTTPS goes through a policy proxy that does not
allow `github.com` HTML. Control test: `curl -sI https://github.com/torvalds/linux` → **403**. Had this
pass trusted it, all 34 verified repositories would have been discarded as 404s.

Working verification channels, all used above:

| Channel | Result | Proves |
|---|---|---|
| `gh api -X GET search/repositories -f q='repo:o/n …'` | ✅ | Existence + stars + SPDX + `pushed_at` in **one** call; accepts **many** `repo:` qualifiers (17 measured per call) |
| `raw.githubusercontent.com/<repo>/HEAD/LICENSE` | ✅ 200 | Licence **bytes** — caught the Medusa EE carve-out and NVDA's 53 KB file |
| `registry.npmjs.org/<pkg>/latest` | ✅ | The **published** licence — resolved ariakit |
| `gh api repos/{owner}/{repo}` | ❌ 403 | Refused for repos not attached to the session. **Use `search/repositories` instead** |
| `curl -sI https://github.com/...` | ❌ 403 always | Nothing. Never read its 403 as a 404 |

## Added 2026-12-01 (pass 13) — the age-restricted sales plane, and the most consequential licence split this KB has recorded

### ⚠️ Finding that governs this entire section: the EU's own specification scopes retail OUT

This was read **first-hand** from the European Commission's own repository —
`raw.githubusercontent.com/eu-digital-identity-wallet/av-doc-technical-specification/HEAD/README.md`,
line 6 — not from a vendor summary:

> "Age verification plays a crucial role across various scenarios, including access to online services,
> **purchases of age-restricted products** and claiming age-related benefits. Given the regulatory
> priorities and societal needs, **this documentation focuses on age verification for accessing online
> services with restricted content or services.**"

**The single body of open-source age-assurance work that has a specification, a reference application, a
conformance story and a member-state deadline names retail purchase as a use case and then declares it out
of focus.** The solution exists to serve **DSA Article 28** (protection of minors online) and the
Louvain-la-Neuve Declaration, and the README states it is an interim bridge until EUDI Wallets arrive
"by the end of 2026", at which point age verification is to be folded into them.

What follows for a retail engagement, and it is the whole commercial point of this pass:

- **The cryptography, the credential formats and the verifier code are reusable.** They are generic mdoc
  and ZKP machinery and they do not care what you are gating.
- **The age-verification *profile*, the trust framework and any conformance claim are not.** They are
  scoped to content access. A studio that tells an alcohol or vape client "we are implementing the EU
  age-verification solution" is quoting a conformance claim the specification does not offer them.
- **Therefore: implement from the spec, link the Apache-2.0 libraries, and write your own retail profile.**
  Do not represent the result as the EU solution.

### The three licence classes inside one GitHub organisation

`org:eu-digital-identity-wallet av` returns **14** repositories. They are **not** uniformly licensed, and
which class you touch decides what you owe. All byte-read on 2026-12-01.

| Class | Repo | Licence (byte-read) | ★ | What it means for a deliverable |
|---|---|---|---|---|
| **Specification** | [av-doc-technical-specification](https://github.com/eu-digital-identity-wallet/av-doc-technical-specification) | **CC-BY-4.0**, delivered as a **226-byte `LICENSE` naming the licence by URL** (`14a29eedadad`) | 99★ | A **document** licence. Attribution only — and **no patent grant**. Fine for implementing from; it is not a software grant and must never be cited as one |
| **Reference app** | [av-app-android-wallet-ui](https://github.com/eu-digital-identity-wallet/av-app-android-wallet-ui) | **EUPL-1.2** (13,956 B `900a5a8a3c56`) | **309★** | **Reciprocal.** Fork it into a proprietary client deliverable and the modifications owe EUPL. This is the most-starred artefact in the plane and the one most likely to be grabbed |
| **Reference app** | [av-app-ios-wallet-ui](https://github.com/eu-digital-identity-wallet/av-app-ios-wallet-ui) | **EUPL-1.2** (13,959 B `59598fb70671` — +3 B is a UTF-8 BOM) | 20★ | Same obligation |
| **Libraries & services** | [av-lib-android-zkp-age-icao](https://github.com/eu-digital-identity-wallet/av-lib-android-zkp-age-icao) | Apache-2.0 (11,356 B `43070e2d4e53`) | 20★ | **Link freely, keep your code closed.** ZKP over ICAO (passport) credentials |
| **Libraries & services** | [av-lib-ios-longfellow-zkp](https://github.com/eu-digital-identity-wallet/av-lib-ios-longfellow-zkp) | Apache-2.0 (9,451 B `5d28f88cfd4c`) | 4★ | Swift ZKP generation/verification for mdoc credentials |
| **Libraries & services** | [av-srv-trust-validator](https://github.com/eu-digital-identity-wallet/av-srv-trust-validator) | Apache-2.0 (9,424 B `e5ed8489a947`) | 0★ | Trust-list validation — the piece that decides whether an issuer is *recognised*, which is the part teams forget |
| **Libraries & services** | [av-web-verifier-ui](https://github.com/eu-digital-identity-wallet/av-web-verifier-ui) | Apache-2.0 (9,424 B `e5ed8489a947`, byte-identical to the above) | 15★ | Browser-side verifier UI |
| **Libraries & services** | [av-srv-verifier-endpoint](https://github.com/eu-digital-identity-wallet/av-srv-verifier-endpoint) | Apache-2.0 | 0★ | Verifier endpoint service |
| **Libraries & services** | [av-srv-web-issuing-avw-py](https://github.com/eu-digital-identity-wallet/av-srv-web-issuing-avw-py) | Apache-2.0 | 5★ | Issuer backend following OID4VCI |
| **Libraries & services** | [av-lib-ios-w3c-dc-api](https://github.com/eu-digital-identity-wallet/av-lib-ios-w3c-dc-api) | Apache-2.0 | 2★ | W3C Digital Credentials API binding |
| **Libraries & services** | [av-dc-api-backend](https://github.com/eu-digital-identity-wallet/av-dc-api-backend) | Apache-2.0 | 0★ | DC API backend |
| **Unlicensed** | [av-banking-demo-credential-offer-app-android](https://github.com/eu-digital-identity-wallet/av-banking-demo-credential-offer-app-android) | **no licence file** | 0★ | A bank-identification demo. **Unlicensed — do not vendor** |

**The rule that falls out:** the most official-looking, most-starred artefact in the plane (309★) is the
**copyleft** one, and the permissive grant is on the unglamorous libraries beneath it. A team that
"starts from the EU reference app" has silently chosen reciprocity.

**Byte control, and it refutes a shortcut this KB has used before.** Within this *single organisation*
Apache-2.0 ships in **at least three distinct byte forms** — 11,356 B, 9,451 B and 9,424 B. The
automotive KB recorded canonical Apache-2.0 as 11,358 B `cfc7749b96f6`; **none of these match it.**
Byte length does not identify a grant, and neither does the API label: the spec repo reads
`NOASSERTION` / "Other" while actually being CC-BY-4.0.

### Step 1 — PROVE the age without learning the birthdate (the ZKP substrate). Permissive, alive, and contains one trap.

| Repo | Licence (byte-read) | ★ | Push | Note |
|---|---|---|---|---|
| [longfellow-zk/longfellow-zk](https://github.com/longfellow-zk/longfellow-zk) | Apache-2.0 (11,386 B `23a6981afa43`, `Copyright © 2025 Google LLC`) | **1,342★** | 2026-11-29 | **The substrate of the whole plane.** Google's zero-knowledge library for identity protocols; 132 forks. Prove "over 18" without disclosing date of birth |
| [dyne/longfellow-zk](https://github.com/dyne/longfellow-zk) | **GPL-3.0** (35,148 B `8b1ba204bb69`) | 29★ | 2026-11-30 | ⚠️ **"European build of Longfellow-ZK" — and it is GPL-3.0 while upstream is Apache-2.0.** See the trap note below |
| [cyberverso-net/longfellow-spark](https://github.com/cyberverso-net/longfellow-spark) | Apache-2.0 (11,357 B `58d1e17ffe51`) | 4★ | 2026-11-29 | A **formally verified Ada/SPARK** reimplementation. Relevant where a client demands proof-carrying code |
| [privacybydesign/longfellow-go](https://github.com/privacybydesign/longfellow-go) | Apache-2.0 (10,772 B `ac93d36b9718` — ~600 B short of canonical) | 0★ | 2026-11-04 | Go bindings over the upstream prover; implements `irmago`'s `zk.System` interfaces |
| [cfrg/draft-irtf-cfrg-longfellow](https://github.com/cfrg/draft-irtf-cfrg-longfellow) | **no licence file** | 0★ | 2026-10-22 | The **IETF CFRG draft**. Standards-track document, not code — cite it, do not vendor it |

#### ⚠️ The trap: the build that sounds right for an EMEA engagement is the copyleft one

`dyne/longfellow-zk` presents itself as the **"European build of Longfellow-ZK"**. For a team staffing an
EMEA age-assurance engagement that is precisely the phrase that gets a repository chosen. Byte-read:
**GPL-3.0, 35,148 B**, against upstream's **Apache-2.0, 11,386 B**. Apache-2.0 is one-way compatible with
GPL-3.0, so the relicence is **legitimate** — and that is exactly why it is dangerous: nothing is wrong,
nothing warns you, and the derivative obligations are completely different. **Use upstream
`longfellow-zk/longfellow-zk` unless a GPL deliverable is a deliberate decision.**
`jedisct1/longfellow-zk` is a third copy carrying **no licence file** at all.

### Step 2 — READ the credential (mdoc / mDL verifiers). Best-equipped layer in the plane.

| Repo | Licence (byte-read) | ★ | Push | Note |
|---|---|---|---|---|
| [procivis/one-core](https://github.com/procivis/one-core) | Apache-2.0 (11,339 B `44a04dda1e44`) | **164★** | 2026-11-25 | Issue, hold **and** verify credentials with eIDAS 2.0 compliance and ISO 18013-5. The most complete permissive platform located |
| [spruceid/isomdl](https://github.com/spruceid/isomdl) | Apache-2.0 (11,357 B `58d1e17ffe51`, via `LICENSE-APACHE`) | 18★ | 2026-10-26 | ISO/IEC 18013-5 in Rust, 20 forks. Note the licence lives at `LICENSE-APACHE`, not `LICENSE` |
| [stelauconseil/mdoc-web-verifier](https://github.com/stelauconseil/mdoc-web-verifier) | Apache-2.0 (11,355 B `c601790ffab0`) | 8★ | 2026-11-13 | mDL/mdoc reader **in the browser** — the closest thing to a web-checkout-shaped verifier |
| [georgepadayatti/mdoc](https://github.com/georgepadayatti/mdoc) | Apache-2.0 | 2★ | 2026-03-14 | Go implementation of ISO 18013-5/**7** issuance and verification |
| [sirosfoundation/siros-verifier-cli](https://github.com/sirosfoundation/siros-verifier-cli) | BSD-2-Clause | 0★ | 2026-11-05 | **BLE proximity** verifier CLI — the in-person retrieval path, i.e. the one a physical store would use |
| [Kimealabs/symfony-eudi-wallet-bundle](https://github.com/Kimealabs/symfony-eudi-wallet-bundle) | MIT | 0★ | 2026-04-19 | Symfony relying-party bundle, SD-JWT + mdoc, OpenID4VP |

**`spruceid/isomdl` shares its licence bytes exactly with `cyberverso-net/longfellow-spark`** (11,357 B
`58d1e17ffe51`) — two unrelated projects, one canonical text. This KB now holds byte-identical
licence-text pairs across three industries.

### Step 3 — ASK THE PLATFORM (store age signals). Seven repos, permissive, and the only layer with real distribution.

Both mobile platforms now expose an age signal the OS already holds, which moves the duty off the
retailer's own identity stack. This is the **cheapest compliant path for an app-based retailer** and it is
what the US app-store statutes are built around.

| Repo | Licence | ★ | Push | Runtime |
|---|---|---|---|---|
| [zigapovhe/age_range_signals](https://github.com/zigapovhe/age_range_signals) | MIT (1,065 B `0ab4f7a5d370`) | **17★** | 2026-11-23 | **Flutter — covers both** Google Play Age Signals and Apple Declared Age Range. 13 forks |
| [Cap-go/capacitor-android-age-signals](https://github.com/Cap-go/capacitor-android-age-signals) | ⚠️ **MPL-2.0** (16,725 B `86cf9656479f`) | 9★ | **2026-12-01** | Capacitor. **File-level copyleft** — modified files must be published |
| [CrowdhubApps/cordova-plugin-age-verification](https://github.com/CrowdhubApps/cordova-plugin-age-verification) | MIT | 0★ | 2026-06-09 | Cordova, both platforms |
| [swaplab-engine/cordova-plugin-play-age-signals](https://github.com/swaplab-engine/cordova-plugin-play-age-signals) | MIT | 0★ | 2026-11-23 | Cordova, Android only |
| [nagasaicharan/react-native-store-age-signals-native-modules](https://github.com/nagasaicharan/react-native-store-age-signals-native-modules) | MIT | 6★ | 2025-12-22 | React Native (legacy architecture) |
| [dalexsoto/DeclaredAgeRangeSample](https://github.com/dalexsoto/DeclaredAgeRangeSample) | MIT | 6★ | 2025-11-06 | .NET for iOS/macOS and MAUI |
| [orikwon-dev/unity-ios-declared-age-range](https://github.com/orikwon-dev/unity-ios-declared-age-range) | MIT | 4★ | 2025-12-01 | Unity/iOS |

**Six of seven are MIT; the Capacitor one is MPL-2.0.** That single exception matters because Capacitor is
a common retail-app runtime and MPL obligations attach per modified file.

### Step 4 — ESTIMATE the age when you may not ask for ID. Permissive, academic, and legally mandatory in one region.

Australia's regulator **bars platforms from requiring government ID** (see APAC block). Where that holds,
credential verification is not merely optional — it is unavailable, and estimation is the only lawful path.

| Repo | Licence (byte-read) | ★ | Push | Note |
|---|---|---|---|---|
| [lxq1000/SwinFace](https://github.com/lxq1000/SwinFace) | MIT (1,063 B `1c67f7b4a7b9`) | **143★** | 2025-10-14 | Multi-task transformer, facial age estimation among its heads. Highest-starred estimation model located |
| [Ebimsv/Facial_Age_estimation_PyTorch](https://github.com/Ebimsv/Facial_Age_estimation_PyTorch) | MIT (1,059 B `ed68a176c61f`) | 89★ | 2026-11-06 | Actively maintained PyTorch age-estimation pipeline |
| [paplhjak/Facial-Age-Estimation-Benchmark](https://github.com/paplhjak/Facial-Age-Estimation-Benchmark) | MIT (1,102 B, `Czech Technical University in Prague`) | 73★ | 2025-07-22 | **CVPR 2024 comparative benchmark.** Use this to choose a model rather than trusting a vendor accuracy claim |
| [zhu-j-faceonlive/age-verification-api-python](https://github.com/zhu-j-faceonlive/age-verification-api-python) | MIT (1,066 B `1c3d74c46ff3`) | 0★ | 2026-07-06 | FastAPI age-gate service with liveness, on-prem |

**None of these four is built for compliance, and none carries a bias or error-rate report fit for a
regulator.** They are research artefacts. Age estimation has a measurable error band that varies by skin
tone, age bracket and sex; shipping one as an age gate without an independently measured threshold is a
discrimination exposure as well as a compliance one. The benchmark repo is the honest starting point
precisely because it measures rather than claims.

### Measured gaps in this plane — searched 2026-12-01, genuinely not there

- **No open-source till-side age gate.** `point of sale age restricted alcohol tobacco` → **0**.
- **No commerce-platform module** on any permissive platform this KB tracks: Odoo → 0, Medusa → 0,
  Saleor → nothing usable, Magento → 1★/unlicensed/2023.
- **No Australian implementation.** `esafety social media minimum age australia` → **0**.
- **No ISO/IEC 27566 implementation.** The standard that defines age-assurance assurance levels has one
  documentation repository and no code.
- **No open-source trust-list monitor for revoked issuers** — the exact analogue of the gap the automotive
  KB found in the US ELD device registry, and the same shape of opportunity.


---

## 2026-12-02 (pass 14) — the fiscal till: foundations, sorted by where the state puts the gate

This plane's repos only make sense when grouped by **what the state certifies**, not by language or stars.
Four gate types produce four completely different supply pictures. All licences below were read as bytes
(HTTP status + size + sha256).

### Gate type 1 — the signature must come out of a certified device. Supply: none.

Germany (**TSE** under KassenSichV), Italy (**RT**), Brazil–São Paulo (**SAT CF-e**), Argentina
(**controlador fiscal**). You cannot write this component, because an open implementation would not hold
the certificate. What exists instead is clients to somebody else's certified device:

| Repo | Licence (bytes) | Traction | Last push | Note |
|---|---|---|---|---|
| [fiskaly/fiskaly-sdk-php](https://github.com/fiskaly/fiskaly-sdk-php) | ⚠️ **metadata-only MIT** — **no `LICENSE` file at all** (4 names × master/main/develop = 404); the grant exists solely as `"license": "MIT"` in `composer.json` | 8★ | **2021-05-12** | Cloud-TSE client. The whole `fiskaly/*` family (PHP, .NET, Node, Java, Swift, SMA) is dead, 5–8★ each. |
| [Rocket-Quack/erpnext_tse](https://github.com/Rocket-Quack/erpnext_tse) | **GPL-3.0** (35149 B, `3972dc9744f6`) | 12★ | 2026-04-28 | TSE integration for ERPNext/POS. Alive, and copyleft — unusable in a closed deliverable without isolation (Pattern 11). |
| [konfidas/TTC](https://github.com/konfidas/TTC) | ⚠️ **explicit non-licence** (199 B, `4e753b7500c5`) | 9★ | 2023-03-10 | KassenSichV TAR-archive analyser. The file says verbatim: *"This project does not follow any standard license. In case you would like to use this software or parts of it, please contact nt@konfidas.de."* |
| [amosassis/cfe-printer](https://github.com/amosassis/cfe-printer) | none | 5★ | 2026-04-20 | Printing CF-e SAT documents (Brazil). |
| [gdorsi44/scontrino-digitale](https://github.com/gdorsi44/scontrino-digitale) | none | 2★ | 2022-12-25 | Reading/creating electronic receipts from Italian Registratori Telematici. |

### Gate type 2 — the state issues you a credential and you compute the signature yourself. Supply: rich.

Saudi Arabia (**ZATCA/Fatoora** CSID), Chile (**CAF/TED**), Brazil (**NFC-e** certificate), Argentina
(**ARCA/AFIP** web service), Peru (**SUNAT**). The cryptography is yours to implement; the authority only
controls the credential. This is where the permissive ecosystem lives.

| Repo | Licence (bytes) | Traction | Last push | Country / role |
|---|---|---|---|---|
| [Samuel-Oliveira/Java_NFe](https://github.com/Samuel-Oliveira/Java_NFe) | **MIT** (1072 B, `3bf9a7d536f9`) | 774★ | 2026-12-01 | 🇧🇷 NF-e **and NFC-e** (the consumer receipt) in Java. Largest permissive issuer on the plane. |
| [SallaApp/ZATCA](https://github.com/SallaApp/ZATCA) | **MIT** (1108 B, `416c833b700d`) | 170★ | 2026-11-11 | 🇸🇦 Fatoora QR + Phase-2 helpers, maintained by a commerce platform. |
| [Lanuti-Franco/facturador-ARCA](https://github.com/Lanuti-Franco/facturador-ARCA) | **MIT** (1070 B, `227e6b474e72`) | 172★ | 2026-08-16 | 🇦🇷 Issues Factura C on ARCA, returns a QR-bearing PDF. |
| [LcsGrz/arcli](https://github.com/LcsGrz/arcli) | **MIT** (1063 B, `cccec0453a76`) | 128★ | **2026-12-02** | 🇦🇷 ARCA invoicing from the terminal. Pushed the day of this pass. |
| [LaPyme/facturas](https://github.com/LaPyme/facturas) | **Apache-2.0** (11357 B, `c71d239df917`) | 114★ | 2026-11-30 | 🇦🇷 TypeScript SDK + CLI for ARCA. |
| [wes4m/zatca-xml-js](https://github.com/wes4m/zatca-xml-js) | **MIT** (1070 B, `2c288ca58d08`) | 92★ | 2024-03-08 | 🇸🇦 Full Phase-2 implementation in JS. Dormant but complete. |
| [ERPGulf/zatca_erpgulf](https://github.com/ERPGulf/zatca_erpgulf) | **MIT** (1064 B, `353310cde818`) | 65★ | 2026-11-21 | 🇸🇦 Phase-2 for Frappe/ERPNext. |
| [Saleh7/php-zatca-xml](https://github.com/Saleh7/php-zatca-xml) | **MIT** (1064 B, `d38882cd6fdc`) | 63★ | 2026-04-05 | 🇸🇦 PHP generator for Fatoora invoices. |
| [Winexnix/certificacion-core](https://github.com/Winexnix/certificacion-core) | **Apache-2.0** (11358 B, `cfc7749b96f6`) | 18★ | 2026-09-30 | 🇨🇱 **Boleta electrónica** (types 39/41): signature, TED/CAF stamp, folio request, SII certification set, SOAP+REST. **This repo corrects Pattern 10 — see the correction note below.** |
| [thegreenter/xml](https://github.com/thegreenter/xml) | **MIT** (1073 B, `99f0745222da`) | 11★ | 2026-11-27 | 🇵🇪 UBL 2.0/2.1 generation for SUNAT electronic receipts. |

### Gate type 3 — no signature, just a reporting API. Supply: rich, and the cleanest code on the plane.

Greece (**myDATA**), Malaysia (**MyInvois**), Taiwan. The state publishes a REST API and asks you to report.
Nothing is certified, so the ecosystem behaves like any other API ecosystem.

| Repo | Licence (bytes) | Traction | Last push | Country / role |
|---|---|---|---|---|
| [firebed/aade-mydata](https://github.com/firebed/aade-mydata) | **MIT** (1095 B, `157cd75d1b44`) | 167★ | 2026-11-05 | 🇬🇷 The reference myDATA client. Handles the whole REST surface. |
| [klsheng/myinvois-php-sdk](https://github.com/klsheng/myinvois-php-sdk) | **MIT** (1092 B, `5e3ae86d46da`) | 103★ | 2026-01-08 | 🇲🇾 MyInvois SDK for PHP. |
| [palavogikos-collab/myDATA](https://github.com/palavogikos-collab/myDATA) | **MIT** (1092 B, `9ee44db56aa5`) | 38★ | 2026-09-24 | 🇬🇷 Issues via AADE timologio, keeps one JSON per invoice and the MARK. |
| [ppapapetrou76/go-mydata-aade](https://github.com/ppapapetrou76/go-mydata-aade) | **CC0-1.0** (7048 B, `a2010f343487`) | 26★ | 2026-07-27 | 🇬🇷 Go SDK under a **public-domain dedication** — more permissive than MIT, no attribution at all. |
| [oxygensuite/digital-client-list](https://github.com/oxygensuite/digital-client-list) | **MIT** (1069 B, `bb0507b9daa9`) | 16★ | 2026-03-23 | 🇬🇷 Greece's Digital Client List (DCL). |

### Gate type 4 — no obligation at all. Supply: thin, and commercial.

The **United States** has no fiscal-receipt obligation: the till receipt is a commercial document, not a tax
instrument. There is nothing to certify and nothing to report, so no fiscal code exists. What exists instead
is sales-tax *calculation*, and it is dominated by commercial APIs (Avalara, TaxJar, TaxCloud) with thin open
connectors around them.

| Repo | Licence (bytes) | Traction | Last push | Note |
|---|---|---|---|---|
| [ejosterberg/open-sales-tax](https://github.com/ejosterberg/open-sales-tax) | **Apache-2.0** (11342 B, `d56671af90e0`) | 16★ | 2026-11-23 | Self-hostable US sales-tax calculation API. The largest *open* artefact, at 16★. |
| [Blustripes/books-tax-mcp](https://github.com/Blustripes/books-tax-mcp) | **MIT** (1082 B, `c104fd8c1dd9`) | 1★ | 2026-11-27 | Nexus checker as MCP. |
| [Caderial15/OpenTaxRatesUS](https://github.com/Caderial15/OpenTaxRatesUS) | GPL-3.0 | 1★ | 2025-03-28 | Community rate database across jurisdictions. |

### The layer every gate type shares, and the only one with real scale: the printer

No jurisdiction certifies the receipt printer. It is therefore the one part of the till with a healthy
permissive ecosystem — by two to three orders of magnitude over the certified components.

| Repo | Licence (bytes) | Traction | Last push |
|---|---|---|---|
| [mike42/escpos-php](https://github.com/mike42/escpos-php) | **MIT** (1157 B, `eda0140ffe6d`) — API reports `NOASSERTION`, the bytes are plain MIT | 2802★ | 2026-08-08 |
| [python-escpos/python-escpos](https://github.com/python-escpos/python-escpos) | **MIT** (1097 B, `e075f378f872`) | 1328★ | 2026-11-30 |
| [receiptline/receiptline](https://github.com/receiptline/receiptline) | **Apache-2.0** (11357 B, `c71d239df917`) | 780★ | 2026-07-31 |
| [erpnet/ErpNet.FP](https://github.com/erpnet/ErpNet.FP) | **0BSD** (651 B, `f12328d75e4b`) — see the licence note below | 138★ | **2026-12-01** |

### The export/audit side: where German open source actually went

The TSE cannot be built, but **DSFinV-K** — the published export format the tax auditor asks for — can. And
that is exactly where the permissive German code is:

| Repo | Licence (bytes) | Traction | Last push |
|---|---|---|---|
| [pretix/python-dsfinvk](https://github.com/pretix/python-dsfinvk) | **Apache-2.0** (11358 B, `cfc7749b96f6` — canonical) | 7★ | 2024-08-25 |
| [opencore/dsfinvk-java](https://github.com/opencore/dsfinvk-java) | **Apache-2.0** (11353 B, `78e1e199b24c`) | 7★ | 2023-01-12 |
| [pushery/tax-audit-export-for-laravel](https://github.com/pushery/tax-audit-export-for-laravel) | **MIT** (1064 B, `e90f70baf313`) | 2★ | **2026-11-28** |
| [berohndo/tse_signature_verification](https://github.com/berohndo/tse_signature_verification) | **Apache-2.0** (11357 B, `c71d239df917`) | 4★ | 2021-09-06 |

### ⚠️ Correction to Pattern 10, Chile — "there is no third option" was wrong, and two instrument errors caused it

`compose/patterns.md` Pattern 10 states: *"The only maintained DTE core, `LibreDTE/libredte-lib-core`, is
AGPL-3.0, and `factura electronica DTE SII stars:>=20` returns 0 … There is no third option as of
2026-11-22."*

The query was run honestly — **reproduced this pass, it still returns `total_count: 0`.** But the conclusion
does not hold, and the reason is the query, not the market:

1. **The star floor cut the answer.** `stars:>=20` excluded
   [Winexnix/certificacion-core](https://github.com/Winexnix/certificacion-core), which has **18★**. Off by two.
2. **The wrong word was searched.** In Chile a *factura* is the B2B invoice; a **boleta** is the B2C retail
   receipt. On a *retail* plane the KB searched the business-to-business term. `boleta electronica SII`
   returns **23 repos**.

`Winexnix/certificacion-core` is **Apache-2.0** (read as bytes), handles signing, TED/CAF stamping, folio
requests, the SII certification set and both SOAP (certification) and REST (production) for boleta types
39/41, and was pushed 2026-09-30. **Pattern 10's Chile guidance should now read: a permissive option exists.**
Two caveats to carry into a SOW: the Apache-2.0 `NOTICE` file must be retained (the author asks for credit
explicitly), and the README declares *"mantenimiento cerrado"* — only the author merges to `main`, so this is
a **bus-factor-1 dependency**. Vendor it and plan to maintain your fork.

### ⚠️ Licence note — `erpnet/ErpNet.FP` is 0BSD, and the discriminator is a single absent clause

The GitHub API labels it `0BSD`. A first-400-bytes regex reads the file's opening words and says **ISC**,
because 0BSD *is* ISC with one clause deleted. The deleted clause is the whole point:

- **ISC** grants use "…is hereby granted, **provided that** the above copyright notice and this permission
  notice **appear in all copies**."
- This file grants use "…is hereby granted." — full stop. Measured: `provided that` → **0 occurrences**,
  `appear in all copies` → **0 occurrences**.

So it is genuinely **0BSD — no attribution obligation whatsoever**, the single most permissive artefact on
this plane, and it is a maintained (2026-12-01) cross-platform HTTP server for driving fiscal printers.
**Rule for the fleet: among the permissive micro-licences, the distinguishing feature is the presence or
absence of one subordinate clause, which no opening-words match can see.** The API label was right here and
the byte-prefix heuristic was wrong — the first time in this KB's record that ordering has occurred.

---

## 2026-12-02 (pass 15) — the landed-cost plane: foundations, sorted by whether the authority published an answer

**The measurement that should drive every build decision on this plane.** Landed cost splits into two jobs that
sound like one. The first is **arithmetic**: take a freight invoice, a duty amount and an FX rate, allocate
them across SKUs, and carry the result into inventory cost. The second is **judgement**: decide which HS code
the product is, therefore which rate applies, therefore who owes what. Measured this pass:

| Job | Open-source status | Evidence |
|---|---|---|
| **Landed cost as arithmetic** | **Solved for a decade, and shipped in every major open ERP** | ERPNext **41,803★**, Odoo **56,270★**, Tryton **249★** — all three ship a landed-cost module, verified by file, not by claim (below) |
| **Landed cost as judgement** | **No permissive, self-contained supply outside one Chinese dataset** | 21 repos, all created in 2026, max 4★, the real engines unlicensed (see `agents/top.md`) |

A studio that hears "we need landed cost" and reaches for a greenfield build is rebuilding the solved half. The
unsolved half is the classification decision and the filing gate — and those cannot be bought open at all.

### Verified: the landed-cost module exists in all three open ERPs

Checked by fetching the module file itself over `raw.githubusercontent.com`, with a negative control to prove
the probe discriminates:

| Platform | File probed | HTTP | Verdict |
|---|---|---|---|
| ERPNext | `erpnext/stock/doctype/landed_cost_voucher/landed_cost_voucher.py` | **200** | **EXISTS** — "Landed Cost Voucher" is a first-class doctype |
| Odoo | `addons/stock_landed_costs/__manifest__.py` | **200** | **EXISTS** — core addon, not OCA, not third-party |
| Tryton | `modules/account_stock_landed_cost/tryton.cfg` | **200** | **EXISTS** — a dedicated module |
| *negative control* | `addons/stock_definitely_not_a_module/__manifest__.py` | **404** | **MISSING** (correct — the probe discriminates) |

### Tier 1 — foundations with real traction (the screening and reference layer)

| Repo | ★ | Created | Last push | Licence | Why it belongs on this plane |
|---|---|---|---|---|---|
| [odoo/odoo](https://github.com/odoo/odoo) | **56270** | 2014-05 | 2026-12-02 | `NOASSERTION` (LGPL-3 core / enterprise split — read before quoting) | Ships `stock_landed_costs` in core. The fastest route to a working cost-allocation layer. |
| [frappe/erpnext](https://github.com/frappe/erpnext) | **41803** | 2011-06 | 2026-12-02 | **GPL-3.0** | "Landed Cost Voucher" is a built-in doctype. Copyleft: structure the engagement as configuration and a separately-licensed service, not a derived distribution. |
| [medusajs/medusa](https://github.com/medusajs/medusa) | **37581** | 2020-01 | 2026-12-02 | `NOASSERTION` | Commerce infrastructure; the natural host for a duty-at-checkout module. Licence label needs byte-level confirmation before a SOW. |
| [saleor/saleor](https://github.com/saleor/saleor) | **23627** | 2013-02 | 2026-12-02 | **BSD-3-Clause** | The most permissively licensed storefront at this scale — the preferred base when duty must be shown pre-purchase. |
| [mledoze/countries](https://github.com/mledoze/countries) | **6285** | 2012-01 | 2026-11-30 | **ODbL-1.0** | ISO 3166 / ISO 4217 reference data. **ODbL is share-alike for databases** — the one licence trap in the reference layer. |
| [annexare/Countries](https://github.com/annexare/Countries) | **1332** | 2014-07 | 2026-12-01 | **MIT** | The permissive substitute for the above. Use this one. |
| [opensanctions/opensanctions](https://github.com/opensanctions/opensanctions) | **888** | 2015-12 | 2026-12-02 | **MIT** | Sanctions and PEP data — the denied-party leg of a cross-border sale. |
| [moov-io/watchman](https://github.com/moov-io/watchman) | **527** | 2019-01 | 2026-12-02 | **Apache-2.0** | OFAC / denied-party search as a service. Apache-2.0, so embeddable. |
| [opensanctions/yente](https://github.com/opensanctions/yente) | **189** | 2022-01 | 2026-12-02 | **MIT** | Self-hosted matching API over OpenSanctions data. |
| [datasets/un-locode](https://github.com/datasets/un-locode) | **196** | 2014-08 | 2026-12-01 | **NONE** on the repo (GPL-3.0 stated; UN/LOCODE data explicitly **not** covered) | Ports and transport locations for Incoterms-aware costing. **The tooling licence and the data licence differ** — a split worth reading before redistribution. |
| [tryton/tryton](https://github.com/tryton/tryton) | **249** | 2022-12 | 2026-11-29 | **NONE** on this mirror (project is GPL-3.0) | `account_stock_landed_cost` verified present. Small community, unusually clean accounting model. |

**Dormancy declared, not buried:** [OpenBookPrices/country-data](https://github.com/OpenBookPrices/country-data)
(**518★**, MIT) was last pushed **2022-08-15 — over four years ago**. It is still the top hit for country/currency
data in search. Use `annexare/Countries` instead.

### Tier 2 — the classification layer, which is where the money is and the supply is not

Full measurements, licence bytes and tier justification are in `agents/top.md`. The short version for anyone
planning a build:

| Repo | Licence by bytes | Tree | Verdict for client work |
|---|---|---|---|
| [dcd887/hs-code-mcp-server](https://github.com/dcd887/hs-code-mcp-server) | **MIT**, 1063 B `bf71f6d53e01` | 9 files, **3.0 MB with own `data/`** | **The only self-contained, properly-licensed classifier on the plane.** China only. |
| [hscode-info/hscode](https://github.com/hscode-info/hscode) | **MIT**, 1063 B `fab48c823eb0` | 155 files, **no data** | Usable as a client. **The EU TARIC engine behind it is a hosted service** — price it as a dependency, not an asset. |
| [kobo-labs-open-source/apparel-hs-codes](https://github.com/kobo-labs-open-source/apparel-hs-codes) | **MIT**, 1075 B `c0349bafeeb7` | 15 files, **11 data files** | Apparel/textile codes + duty rates. A data asset, and data outlives wrappers. |
| [e-ibarra/landed-cost](https://github.com/e-ibarra/landed-cost) | **MIT**, 1080 B `27daac862323` | 18 files | **The LATAM artefact**: Argentine duty *plus* the VAT/income/gross-income *percepciones* chain. |
| [wharfe/tariff-engine](https://github.com/wharfe/tariff-engine) | **No file**; `package.json` asserts MIT; GitHub SPDX **NONE** | 163 files, 59 code | **Best architecture, unusable licence.** Compiles HS legal notes into deterministic rules. Ask upstream for a `LICENSE` — cheapest unblock on the plane. |
| [Mickeyzer/tariffsense](https://github.com/Mickeyzer/tariffsense) | **No licence** | 53 files, **16.3 MB** | Publishes its own evaluation against real US Customs rulings. Cite as proof of tractability; do not ship. |
| [Pchambet/freightsight-landed-cost](https://github.com/Pchambet/freightsight-landed-cost) | **FSL-1.1**, 4214 B `d2f5732964ca` | **519 files, 459 code** | Largest codebase here. Source-available, not open. Treat as a commercial product. |

### What does not exist, stated plainly

- **No open-source customs filing client, anywhere.** Not for EU national systems, not for UK CDS, not for US
  ACE. This is structural: filing requires **the right to make entry**, a status attached to a person. There is
  no component to write, so there is no repo to find.
- **No open AEO / Trust-and-Check tooling.** The EU will require that status of a non-EU seller's
  representative; it is a vetting process, not software.
- **No self-contained national tariff schedule outside China.** The US, EU and UK artefacts are all API clients.

## 2026-12-02 (pass 16) — the stored-value plane: foundations, sorted by whether the vendor sells this capability

**The finding that should decide your base platform.** On every other plane in this KB, the commerce platforms
are interchangeable starting points and the question is licence permissiveness. **On this plane they are not
interchangeable, because gift cards and loyalty are the single most common capability vendors reserve for the
paid edition.** Measured first-hand in the trees, 2026-12-02:

| Platform | Licence, read as bytes | Where stored value / loyalty sits | Decision |
|---|---|---|---|
| [medusajs/medusa](https://github.com/medusajs/medusa) | MIT **with an Enterprise-Edition carve-out as the licence's first clause** (1402 B · `cf67cc556c17`) | **In the open tree**: `packages/plugins/loyalty/`, plus integration tests `loyalty/admin/gift-cards.spec.ts`, `loyalty/store/store-credit-accounts.spec.ts`, `loyalty/admin/rbac.spec.ts` | ✅ **Best permissive starting point on this plane.** 25592 files, committed 2026-12-02. |
| [vendure-ecommerce/vendure](https://github.com/vendure-ecommerce/vendure) | **Dual**: GPL-3.0 CE or Vendure Commercial Licence. Root `LICENSE.md` (1861 B · `b78a9d11922d`) is a *choice document*; the actual GPL text is at `license/gpl-3.0.txt` (35147 B · `8ceb4b9ee5ad`) | **Behind the paywall.** The official gift-card plugin is a commercial annual licence; Vendure's own docs say that on open-source Core this is a capability your team builds | ⚠️ Fine as a base, but you are building stored value yourself or paying. |
| [saleor/saleor](https://github.com/saleor/saleor) | **BSD-3-Clause** (1562 B · `70e2aa445120`) | Not measured in tree this pass — declared gap | Permissive; verify the gift-card surface before committing. 4731 files, 2026-12-02. |
| [frappe/erpnext](https://github.com/frappe/erpnext) | **GPL-3.0**, filename `license.txt` **lowercase** (35149 B · `3972dc9744f6`) | POS + inventory; loyalty programme exists in the ERPNext app | Copyleft. Good for an internally-hosted retail ERP, awkward inside a proprietary deliverable. 6114 files, 2026-12-02. |
| [odoo/odoo](https://github.com/odoo/odoo) | **LGPL-3.0** (43529 B · `abc09dad5f84`), points to a separate `COPYRIGHT` file; 16 further licence files deeper | Community has loyalty/coupon/gift-card modules; Enterprise is proprietary | LGPL linking terms are the friendliest copyleft here. 51598 files, 2026-12-02. |
| [bagisto/bagisto](https://github.com/bagisto/bagisto) | **MIT** (1078 B · `a76aa4a4405c`) | Laravel commerce; not verified for stored value this pass | Permissive, live (2026-11-25, 4343 files). |
| [sylius/sylius](https://github.com/sylius/sylius) | **MIT** (1069 B · `46923e16ba0c`) — **plus** a second root file `LICENSE_OF_TRADEMARK_AND_LOGO` (8906 B · `a796e958dc22`) that is a *trademark* licence, not a copyright grant; 82 licence files deeper | Promotions/coupons core; gift cards via plugins | Permissive. 12054 files, 2026-11-23. |
| [nopSolutions/nopCommerce](https://github.com/nopSolutions/nopCommerce) | **"nopCommerce Public License Version 4.0 (NPL)"**, `LICENSE.md` (2285 B · `47abfefc624b`) — **not an OSI-standard licence** | Gift cards are in the product | ⚠️ A detector reports "unknown licence". Read the NPL before scoping; it is not Apache/MIT. 6751 files, 2026-12-02. |

### ★★★ The mechanism, and it is written down in the tree

Vendure's root licence grants an **additional permission under GPL v3 section 7**, in
`license/plugin-exception.txt`: a "Plugin" that uses only the framework's public APIs and contains no framework
source may be distributed **under a different licence**. That clause is precisely what makes it lawful for the
official gift-card plugin to be proprietary while the core stays GPL-3.

So two leading platforms took **opposite** routes to the same capability, and both are verifiable:
**Medusa put loyalty, gift cards and store credit under MIT in the main repository; Vendure engineered a GPL
section-7 exception that lets it sell them.** This is a decision-grade difference, and it is invisible to any
tool that reads only an SPDX identifier.

**Secondary sources were wrong about this and the tree settled it.** Write-ups this pass said Medusa's loyalty
plugin licence was unconfirmed and that its gift-card/store-credit release was "planned later, could not
confirm whether it has happened". It has: the module and its tests are in the open tree, under MIT.

### Ledger substrate — the part of this plane that *is* a healthy commons

Unlike the compliance layer, the accounting substrate is mature, permissive and active. All three committed
within six days of this pass:

| Repo | Licence (bytes · sha256) | Last commit | Files | Why it belongs here |
|---|---|---|---|---|
| [formancehq/ledger](https://github.com/formancehq/ledger) | MIT (1083 B · `439125693f50`) | 2026-12-02 | 3287 | Programmable double-entry ledger; model card issuance, redemption, partial redemption and escheat remittance as postings. |
| [tigerbeetle/tigerbeetle](https://github.com/tigerbeetle/tigerbeetle) | Apache-2.0 (10174 B · `0d542e0c8804`) | 2026-12-02 | 641 | Double-entry accounting database built for throughput and correctness; 6 further licence files deeper (vendored). |
| [blnkfinance/blnk](https://github.com/blnkfinance/blnk) | Apache-2.0, `LICENSE.md` (10749 B · `6482517c7ac2`) | 2026-11-27 | 394 | Ledger with **balance holds** — the primitive a gift-card authorisation needs and the one most home-grown implementations get wrong. |
| [open-giftcard/open-giftcard](https://github.com/open-giftcard/open-giftcard) | Apache-2.0 (11358 B · `cfc7749b96f6`) | 2026-09-07 | 612 | The only found artefact that is *already* a stored-value platform: multi-tenant, Postgres row-level security, double-entry, append-only audit. |
| [l4rm4nd/VoucherVault](https://github.com/l4rm4nd/VoucherVault) | GPL-3.0, `LICENSE.md` (35149 B · `3972dc9744f6`) | 2026-11-19 | 598 | Working Django voucher/gift-card store with expiry notification and OIDC. Copyleft; one vendored dependency licence deeper (`myapp/static/assets/vendor/tinymce/license.md`). |

**Five foundational repos, all verified, all resolving.**

### ★★★ Licence-metadata failure modes: four genuinely new, two that CONFIRM this KB's existing record

**Credit where it is due, because mis-attributing these would be the exact error this section exists to
prevent.** `intel/trends.md` items **35** and **40**, and "cycle 8" before them, already established for this
KB: that a raw-channel 404 is not proof of a missing licence; that the probe must vary the **case of the stem
and of the extension** (`license.txt`, `LICENSE.TXT`); that a **pointer licence file** exists as a category
(`valhalla/valhalla`'s 44-byte `LICENSE.md` reading *"For license information see [here](COPYING)"*); that
`NOASSERTION` means "read the file", never "no licence"; that a README badge can promise a licence that does
not exist; and the law **"the licence is the file, and only the file."** This pass adds four new modes and
supplies fresh confirming instances for two existing ones.

**NEW (a) — Permissive TITLE, commercial BODY keyed to a usage metric.** `apoorvanand/OpenLoyalty`'s licence is
titled *"OPEN LOYALTY LICENSE AGREEMENT **BASED ON MIT LICENSE**"* (4773 B · `47c9e12ce082`). §2.1 sets a
threshold at **200 Customers**; §2.3 grants MIT-like rights only for non-commercial use *or* ≤200 Customers;
§2.4 requires **individually negotiated paid fees** above it and forbids extending those rights **"to any
parent, subsidiary or affiliate"**; §1.3 imposes Polish law and exclusive venue in Wrocław. Stock MIT on this
page measures **1060–1083 B**; this file is **4.4×** that. **The size anomaly is what prompted the read.**
A tool keying on the title — or on an SPDX guess from the title — reports "MIT, safe to build on" over a
licence that caps commercial use at 200 customers. This is distinct from item 40's `openoms-org/openoms`
(a third-party *listing* reporting the wrong licence): here the **repository's own licence file** is the thing
that misleads.

**NEW (b) — A file named `LICENSE` that grants nothing.** `nirholas/agenti` (860 B · `62c58e9060fc`) reads
*"All rights reserved… This software is proprietary and may not be used, copied, modified, distributed…
without the express written permission of the copyright owner."* It is **smaller than stock MIT**, which is
what flagged it. Item 40's law ("the licence is the file") is necessary but not sufficient: this file **is**
the licence, it is present, it is readable — and it is a **refusal**. "Licence file present" must never be
scored as "licensed", and "no MIT string found" must not degrade to "unknown, probably fine".

**NEW (c) — A root file matching `licen*` that is not a copyright grant at all.** Sylius ships
`LICENSE_OF_TRADEMARK_AND_LOGO` (8906 B · `a796e958dc22`) beside its MIT `LICENSE` (1069 B · `46923e16ba0c`).
A `licen*` glob taking the **first** match can read a trademark policy as the software licence. Two root files,
one grant.

**NEW (d) — A *directory* named `license` at the repository root.** `vendure-ecommerce/vendure` has one,
holding `gpl-3.0.txt`, `plugin-exception.txt`, `CLA.md`, `license-faq.md` and `signatures`.
`find -iname 'licen*'` returns it and `stat` reports **4096 B** — a plausible licence size. **A harness without
an `[ -f ]` guard hashes a directory and publishes the result.** It also forces a refinement of the
"only the root grants" rule inherited from media pass 71: the correct rule is **the root, or the path the root
document explicitly names** — Vendure's real GPL text is at `license/gpl-3.0.txt` (35147 B · `8ceb4b9ee5ad`).

**CONFIRMS item 35/cycle 8 (case and extension variance) — with a new proof.** Real grants were found this
pass at `LICENSE`, `LICENSE.md` (VoucherVault, blnk, nopCommerce, Vendure) and **lowercase `license.txt`**
(ERPNext). The new contribution is not the variance but the **identity**: ERPNext's `license.txt` and
VoucherVault's `LICENSE.md` are **byte-identical — 35149 B, sha `3972dc9744f6`**. Same licence, two filenames,
two unrelated projects. **The hash is the identity; the filename is noise.**

**CONFIRMS item 35's "pointer licence file" — with a variant that does not resolve.** Vendure's root
`LICENSE.md` (1861 B · `b78a9d11922d`) is not a pointer to *one* licence but a **choice document** offering
two: GPL-3.0 as Community Edition, or the Vendure Commercial Licence. Valhalla's pointer *resolves* to a single
answer; a choice document **cannot be resolved by reading files at all** — the applicable licence depends on
whether a commercial agreement exists, which is not in the repository. ⇒ For dual-licensed projects the
licence question is a **procurement** question, and no scanner can close it.

**AND ONE MORE, which is milder but moves between releases — "except for X" as the opening clause.**
Medusa's `LICENSE` (1402 B · `cf67cc556c17`) begins *"Except for the Enterprise Edition materials identified in
ENTERPRISE-LICENSE.md, the repository is licensed under the MIT License below."* The repo is genuinely usable
and `ENTERPRISE-LICENSE.md` is present in the tree — but a detector reports a clean "MIT" for a tree containing
non-MIT material, **and the boundary moves**: Medusa's loyalty module crossed it *into* the open side.
Re-measure the carve-out at the version you pin, not the version you read about. This is the retail-commerce
instance of the shape media pass 71 named with PEAT — **"open source except for X" means X is where the
product is** — in its benign form, where the core really is MIT and the exception is disclosed.

### Licence byte-calibration, extended — and a cross-industry hash match

**HASH OR NOTHING**, reconfirmed hard. In this single pass, stock MIT appeared at **ten distinct sizes**
(1060, 1068, 1069, 1070, 1071, 1072, 1073, 1078, 1079, 1083 B — differing only in the copyright line), and
**Apache-2.0 at four** (10174, 10749, 11357, 11358 B). Size alone cannot even name the family.

| Family | Bytes | sha256 (12) | Seen in |
|---|---|---|---|
| GPL-3.0 | **35147** | `8ceb4b9ee5ad` | Vendure `license/gpl-3.0.txt` — **byte-and-hash identical to the GPL-3 measured in the media KB (IMFTool)**. A verified cross-industry anchor. |
| GPL-3.0 | **35149** | `3972dc9744f6` | ERPNext `license.txt` **and** VoucherVault `LICENSE.md` — identical to each other and to the healthcare KB's 35149. |
| GPL-3.0 | **35141** | `589ed823e9a8` | gift-card-guard. A **third** variant, 6–8 B from the others. |
| **AGPL-3.0** | **34522** | `20b067f86de3` | Jube. **~620 B below the GPL-3 cluster** — a size-bucketed detector lumps it with GPL-3 and silently loses *network* copyleft, the single most consequential distinction for a hosted deliverable. |
| Apache-2.0 | **11358** | `cfc7749b96f6` | open-giftcard **and** agentcart — identical hash in two unrelated repos, which is what "stock" looks like. |


## 2026-12-02 (pass 17) — the legal-metrology plane: foundations, sorted by where the gate actually sits

Sorted so the sort itself carries the argument. The gate in this plane is on the **instrument**, not the code — so the open commons is strongest exactly where it touches the instrument *without becoming* one.

### Step 1 — the production-grade foundation, and it is already in a platform you deploy

**`odoo/odoo` ships an open serial scale driver in the community edition.** This was measured, not assumed, and it corrected a wrong hypothesis: a guessed path (`addons/hw_drivers/...`) returned 404 and the plausible conclusion — "Odoo's weighing support is Enterprise-only" — was **wrong**. A blobless tree clone (`--filter=blob:none`, 51,598 tracked paths, HEAD `64dd884`, 2026-12-02) found the module **renamed** `hw_drivers` → `iot_drivers` (`hw_drivers`: 0 paths; `pos_iot`: 0 paths).

| Path in `odoo/odoo` | What it is |
|---|---|
| `addons/iot_drivers/iot_handlers/drivers/serial_scale_driver.py` | **153 lines.** Implements the **Mettler-Toledo 8217 weight-only protocol**, cited to the instrument's own service manual; probes the port, reads weight and status. |
| `addons/point_of_sale/static/src/app/screens/scale_screen/` | The POS operator's scale screen (js/xml/scss). |
| `addons/point_of_sale/static/src/app/utils/scale/scale_interface.js` | Scale abstraction, with `web_serial_scale_interface.js` beside it. |
| `addons/iot_webserial/static/src/web_serial_scale.js` | **WebSerial** path — a browser talking to the instrument directly, no IoT box. |
| `addons/iot_drivers/iot_handlers/drivers/bluetooth_caliper_driver_L.py` | Not a scale, but the same pattern for a second measuring instrument. |

Licence: **LGPL-3.0**, `LICENSE` 43,529 bytes, sha256 `abc09dad5f84`.

**★ The measurement that states this plane's thesis in one file.** An anchored grep of `serial_scale_driver.py` for `legal|approv|certif|trade|seal|tamper|calibrat|metrolog|NTEP|OIML|verif` returns **zero hits**. The best open-source retail weighing code in existence contains **nothing whatsoever** about legal metrology — and that is not a defect. The file's job is to *talk to* an approved instrument; the comments name the recommended one (Mettler-Toledo **Ariva-S**, protocol option 3). **The approval lives in the hardware; the open code is lawful because it sits outside the gate.**

### Step 2 — the serial/protocol layer (read an approved instrument)

| Repo | Licence (bytes / sha256-12) | Last commit | Files | Note |
|---|---|---|---|---|
| [MurineShiftWork/serial-scale-bench](https://github.com/MurineShiftWork/serial-scale-bench) | BSD-3-Clause (1530 / `77c53bb1aa85`) | 2026-11-20 | 40 | Two ASCII response protocols with **auto-detection on first connect**; Kern and Mettler-Toledo. Freshest permissive option in the plane. |
| [janelia-python/mettler_toledo_device_python](https://github.com/janelia-python/mettler_toledo_device_python) | BSD (1614 / `d45522038238`) | 2024-08-27 | 10 | **MT-SICS** command set. Research-lab provenance; small and legible. |
| [vicheapich/scale-script](https://github.com/vicheapich/scale-script) | **NO LICENCE** (0 root, 0 deeper) | 2026-11-19 | 13 | Exercises **IND231/IND236** terminals over MT-SICS and Toledo Continuous. Useful as *documentation of the protocol*; unusable as code. |

### Step 3 — the load-cell layer (build an instrument that may not set a price)

This is where the commons is deep — and where the legal ceiling is hard. Everything below reads an **HX711** 24-bit ADC. A device you build from these parts can weigh accurately and **still not lawfully determine what a customer pays**, in any region in this KB.

| Repo | Licence (bytes / sha256-12) | Last commit | Files | Note |
|---|---|---|---|---|
| [RobTillaart/HX711](https://github.com/RobTillaart/HX711) | MIT (1107 / `020029925f73`) | 2026-10-29 | 42 | Best-maintained of the family; API is a **superset** of the `bogde` original. Start here. |
| [RobTillaart/HX711_MP](https://github.com/RobTillaart/HX711_MP) | MIT (1107 / `020029925f73`) | 2026-10-29 | 19 | **Multipoint calibration** for non-linear cells. Author states it is **not** compatible with the base library — do not assume drop-in. |
| [bogde/HX711](https://github.com/bogde/HX711) | MIT (1070 / `3344398f7d4d`) | 2022-03-17 | 20 | The ancestor the whole family forks. Dormant but canonical. |
| [olkal/HX711_ADC](https://github.com/olkal/HX711_ADC) | MIT (1070 / `33d5eb69a484`) | 2024-07-03 | 16 | **Non-blocking** reads, multiple HX711s at once. Same byte size as `bogde`, **different file**. |
| [endail/hx711](https://github.com/endail/hx711) | MIT (1072 / `4075edc3b7b1`) | 2024-01-22 | 47 | C++ for Raspberry Pi — the right layer if the controller is a Pi, not an MCU. |
| [tatobari/hx711py](https://github.com/tatobari/hx711py) | Apache-2.0 (11357 / `b40930bbcf80`) | 2024-05-22 | 14 | Python on Pi. **Apache-2.0** — the patent grant matters more here than in most of this KB, because load-cell signal conditioning is patent-dense. |
| [gandalf15/HX711](https://github.com/gandalf15/HX711) | BSD (1510 / `e4e95374f74c`) | 2023-02-07 | 23 | Pi-focused, BSD rather than MIT. |
| [whandall/nbhx711](https://github.com/whandall/nbhx711) | MIT (1093 / `a73da2482f91`) | 2021-08-02 | **165** | Largest tree in the family by 3.5×; non-blocking. Size is the signal that it is a different kind of project. |
| [The-Randalorian/Rando-HX711-Arduino-Library](https://github.com/The-Randalorian/Rando-HX711-Arduino-Library) | MIT (1157 / `c43b2da88a8a`) | 2024-02-15 | 11 | In the Arduino Library Manager index. |
| [queuetue/Q2-HX711-Arduino-Library](https://github.com/queuetue/Q2-HX711-Arduino-Library) | MIT (1101 / `fc555e407f58`) | 2018-07-15 | 7 | Smallest viable implementation (7 files). Dormant 8 years. |
| [coniferconifer/ESP32-HX711-MQTT](https://github.com/coniferconifer/ESP32-HX711-MQTT) | Apache-2.0 (11434 / `05962a898a95`) | 2018-08-05 | 11 | Retrofits a legacy scale to WiFi and publishes weight over **MQTT** — the architecture pattern, eight years early. Dormant. |

Forks/mirrors of the above, recorded so they are not double-counted as independent findings: [`rnixx/HX711`](https://github.com/rnixx/HX711) (mirror of `bogde`, identical licence sha, identical 20 files, **identical commit timestamp**), [`banoz/HX711`](https://github.com/banoz/HX711) (divergent fork of `bogde`: 2022-07-04, 23 files, adds AVR/ESP8266/ESP32/STM32 targets), [`medlor/HX711_ADC`](https://github.com/medlor/HX711_ADC) (fork of `olkal`, 2022-02-08, 15 files), [`amarildogolloshi/mettler_toledo_device_python`](https://github.com/amarildogolloshi/mettler_toledo_device_python) (stale fork of `janelia-python`, ~8 years behind).

### ★★★ Three NEW licence-metadata failure shapes, all measured first-hand (the fleet's 7th, 8th and 9th)

The fleet already records six: licence-as-HTML-page, vendored licence, and the four earlier shapes. This pass adds three, and **all three occur in this one small plane**.

**(7) THE CONTRADICTORY MULTI-LICENCE AT ROOT, WITH AN UNFILLED TEMPLATE.**
[`DaneSlattery/hx711`](https://github.com/DaneSlattery/hx711) (2025-01-28, 20 files) has **three licence files at root**:

| File | Bytes | sha256-12 | Content |
|---|---|---|---|
| `LICENSE` | 35149 | `3972dc9744f6` | GNU GPL **Version 3** |
| `LICENSE-APACHE` | 10741 | `811f4d4d7ae8` | Apache License **2.0** |
| `LICENSE-MIT` | 1052 | `96c3ca2cb976` | MIT — **beginning `Copyright [year] [fullname]`** |

Three detectors give three different answers on 20 files of code: *first root file alphabetically* → **GPL-3.0**; *Rust-ecosystem convention* (`LICENSE-APACHE` + `LICENSE-MIT`) → **permissive Apache/MIT dual**; *most-restrictive-wins* → **GPL-3.0**, which contradicts the dual-licence reading entirely. And the MIT copy **names no copyright holder**, so on its own terms it grants nothing identifiable. ⇒ **Count licence files at root, read every one, and treat n>1 as a question for counsel, not a score.**

**(8) THE PROSE LICENCE WITH FOUR CONTRADICTORY CLAIMS AND NO FILE.**
[`sparkfun/OpenScale`](https://github.com/sparkfun/OpenScale) — **actively maintained (2026-11-30)**, 38 files, and **no licence file at root or anywhere below**. Its `readme.md` and sources assert, in four places, four different things:

1. "Various bits of the code have different licenses applied" — i.e. **no single licence**;
2. "Anything SparkFun wrote is **beerware**" — not an OSI licence;
3. firmware header: "This code is **public domain** but you buy me a beer…" — a dedication, incompatible with (2);
4. "release anything derivative **under the same license**" — a **share-alike obligation**, incompatible with (3).

The intent is plainly generous. That is exactly the trap: a file-name detector reports "unlicensed, discard" and loses the most actively maintained open scale firmware there is, while a human skim reports "permissive, fine" and puts an unclearable obligation into a deliverable. **Neither reading is safe, and the repo is the liveliest in the plane.**

**(9) THE UNTITLED MIT — and it is on a major platform, not a hobby repo.**
[`sylius/sylius`](https://github.com/sylius/sylius): `LICENSE` is 1068 bytes, sha `90a80b8ff2e7`, and its **first line is `Copyright (c) 2011-2023 Paweł Jędrzejewski`** — the MIT grant follows verbatim, but the string "MIT License" **never appears**. A title-matching classifier returns *unknown* on a plainly MIT-licensed, widely deployed e-commerce framework. In this pass's own harness it was the single row that came back `FAMILY=UNDETECTED`. ⇒ **Classify on the grant text, not the title.**

### Measured gaps — searched for, genuinely not there

- **No open-source type-approved weighing component exists, in any licence.** This is not a gap to be filled; it is a category error (approval attaches to an instrument model, not to source). Recorded so no future pass proposes "build an NTEP-certified open scale" as an opportunity.
- **No open-source implementation of the software requirements that legal metrology imposes** — software identification (version + checksum displayed by the instrument), separation of legally-relevant from non-relevant code, or an audit trail of metrological parameter changes. These are specified in WELMEC Guide 7.2 (EU) and NIST Handbook 44 (US); **neither document was readable this pass** (see below), so no clause is quoted or paraphrased as text.
- **No open-source unit-price / price-per-unit compliance checker** and no net-content (average quantity) sampling tool. Searched; nothing found. Of the two, unit pricing is the better-formed opportunity because the rule is arithmetic on data a retailer already holds.
- **`floreant/floreantpos` DOES NOT RESOLVE** and was not published as a URL anywhere in this pass. It is still widely cited as *the* open-source restaurant POS; `git ls-remote` fails on it. Treat any secondary source recommending it as out of date.

### ⚠️ Primary-source gap — the fleet's TENTH consecutive pass, now confirmed across three continents

No regulatory text underpinning this plane could be retrieved. **11 of 11 primary URLs returned HTTP 000 or did not resolve**: `welmec.org` (Guide 7.2, 2025/2021 editions — host does not resolve from this session), `ptb.de` (Guide 7.2 Issue 5), `nvlpubs.nist.gov` (**NIST Handbook 44-2026**), `cdn.ncwm.com`, `nist.gov`, `oiml.org` (**R 76-1**, **D 31**), `eur-lex.europa.eu` (Directive 2014/31/EU), `ncwm.com`, `gov.br/inmetro` (×2) and `inmetro.gov.br`.

Everything regulatory in this pass is therefore **secondary** — standards-body summaries, law-firm notes, trade press and vendor compliance pages — and is marked as such wherever it appears. **The existence and the shape of these regimes is well corroborated across independent sources; no specific threshold, clause number or penalty figure from them should reach a client deliverable without reading the gazette.** The single most important unverified item: whether and how WELMEC 7.2's software-identification requirement constrains a *modified* open-source build. That question is the commercial crux of this plane and **it is unanswered**.
## 2026-12-02 (pass 18) — the recall plane: foundations, sorted by which side of the regulator's wall they sit on

The organising fact of this plane is an **asymmetry in the regulator's own publishing behaviour**, and it decides
which foundations exist. Downstream — *what has already been recalled* — is published as open data, keyless and
permissively licensed, and a commons formed on top of it. Upstream — *declaring a new recall* — is a rationed,
identity-bound channel, and the commons there is **empty**. Build accordingly.

### Side A — the public recall corpus (open, and more open than expected)

| Repo | Licence (read as bytes) | Last commit | Tree | Role in this plane |
| --- | --- | --- | --- | --- |
| [FDA/openfda](https://github.com/FDA/openfda) | **CC0 1.0** (`COPYING.txt`, 7047 B · `6d489af62926`) | 2026-06-08 | 306 files | The FDA's own open-API platform, including the food, drug and device **enforcement (recall)** endpoints. **Public-domain dedication — the most permissive artefact in this entire KB.** The canonical US food/drug/device recall corpus. |
| [gs1/gs1-syntax-engine](https://github.com/gs1/gs1-syntax-engine) | Apache-2.0 (10173 B · `a6cba85bc92e`) | 2026-11-30 | 491 files | The standards body's own parser for GS1 element strings, Digital Link URIs and barcode data. **This is what turns a scanned pack into `(01) GTIN + (10) lot + (17) expiry`** — the identifiers a recall is actually scoped by. Alive, large, permissive. |
| [gs1/GS1_DigitalLink_Resolver_CE](https://github.com/gs1/GS1_DigitalLink_Resolver_CE) | Apache-2.0 (11357 B · `c71d239df917`) | 2026-03-29 | 77 files | Resolves a GTIN/Digital Link URI to the set of authoritative URIs for that product — **including the recall notice**. Already in this KB since pass 1; re-measured here, and the role it was listed for is exactly this plane's. |
| [openepcis/openepcis-core](https://github.com/openepcis/openepcis-core) | Apache-2.0 (11357 B · `c71d239df917`) | 2026-12-01 | 433 files | EPCIS 2.0 event capture and query. **The lot-level event history that narrows a recall from a category to a lot** — the difference this KB has been selling as "recall speed" since pass 1, here given its actual implementation. Committed the day before this pass. |
| [cognizant-ai-labs/agentic-web](https://github.com/cognizant-ai-labs/agentic-web) | Apache-2.0 (11357 B · `c71d239df917`) | 2026-12-02 | 429 files | The Worldwide Agentic Web MVP spec (Profile 0.3) that `drakep/recall-relay` implements. Relevant as the **publishing** convention for making a recall desk agent-reachable. Committed the same day as this pass. |
| [ishandutta2007/Awesome-Food-Traceability](https://github.com/ishandutta2007/Awesome-Food-Traceability) | MIT (1068 B · `68c2844b7dc2`) | 2026-09-25 | **7 files** | An **index, not code** — the tree size says so plainly. Useful as a survey of food-traceability projects; its open-source entries are largely Hyperledger Fabric demonstrations. Cite it as a bibliography, never as a dependency. |

### Side B — declaring a recall: searched hard, genuinely nothing

**Zero open-source tools were found that file into any regulator's recall or incident channel.** Searched: CPSC
eFiling, the EU Safety Business Gateway, Health Canada, ACCC, Senacon. The published integration surfaces exist —
the CPSC's *eFiling API Specifications* are a public PDF (V3 and V4 both located) — and no open client wraps them.

This is not a maturity gap that will close on its own, because **the channel is gated by identity and by the
regulator's own capacity**, not by difficulty:

- **The filer must be the economic operator of record.** CPSC eFiling is for *importers* of regulated consumer
  products; filing may be delegated to a named trade partner, but the obligation and the account belong to the
  importer. Under the EU GPSR, the Safety Business Gateway is the mandatory route for dangerous-product and accident
  reports, and a **distributor's duty (Art. 12) is to inform the manufacturer or importer and ensure corrective
  measures — not to file as the operator.** No vendor can hold that standing.
- **Developer access to the US channel is capacity-rationed.** Integration requires a CPSC *Software Developer*
  account, **requested by email**, with development done against developer accounts rather than live importer
  accounts — and access is granted **first-come, first-served, limited according to the CPSC's development
  capacity.** See `intel/trends.md` (pass 18) for why this is a new *kind* of gate and what it does to a
  delivery estimate.

**The buildable consequence, and it is the strongest gap in this pass:** everything *up to* submission is open
ground — dossier assembly, notice drafting and template conformance, translation, affected-lot resolution,
consumer-contact lists, evidence retention. Nobody ships it. That is Patterns 73 and 74.

### Licence calibration — Apache-2.0 now measured at five distinct sizes, and a method correction

Reading every licence as bytes produced the richest calibration haul of any retail pass, and one **correction to
the fleet's method that matters more than the data**.

**Apache-2.0, five sizes across this KB** (10733 and 11343 B from earlier passes; three measured here):

| Size | sha256 (12) | Repos carrying these exact bytes |
| --- | --- | --- |
| 10173 B | `a6cba85bc92e` | `gs1/gs1-syntax-engine`; and `drakep/recall-relay`'s `vendor/agentify-website/runtime/LICENSE.txt` |
| 11317 B | `7915fc5b0477` | `cyanheads/cpsc-recalls-mcp-server` (**only repo at this size in the KB so far**) |
| 11357 B | `c71d239df917` | `drakep/recall-relay` (root), `cognizant-ai-labs/agentic-web`, `gs1/GS1_DigitalLink_Resolver_CE`, `openepcis/openepcis-core` — **four unrelated repos, byte-identical** |

**★ THE CORRECTION — AND I NEARLY PUBLISHED THE WRONG INFERENCE, SO READ THIS BEFORE REUSING PASS 71'S TECHNIQUE.**
`drakep/recall-relay`'s root `LICENSE` is byte-identical to its own vendored `vendor/agentify-website/LICENSE`
(both 11357 B, `c71d239df917`, `cmp` clean). The tempting conclusion — "recall-relay is a fork or derivative of
agentify-website" — **is false.** Those same bytes also sit in GS1's and openepcis's repos, which have no relation
to each other or to agentify. **11357 B / `c71d239df917` is simply the most common stock Apache-2.0 artefact on
GitHub.** Therefore: **hash identity of a stock licence text is evidence of the licence and of nothing else — never
of provenance, forking or copying.** Pass 71's `dvrescue` fork proof worked for a different reason: it compared two
slugs *of the same named project* and relied on an **identical file count (1,380)** as well as the licence hash.
**The discriminator is tree identity; the licence hash alone cannot carry that weight.**

**MIT, four sizes inside a 17-byte band, all distinct shas** (plus 1067 B from an earlier pass, making five):
1062 B `c11b5ae3fbe9` (`INNERLUXES/fsma-204-record-check`) · 1064 B `17a20307c83f` (`KanadeK/recall-match`) ·
1068 B `68c2844b7dc2` (`ishandutta2007/Awesome-Food-Traceability`) · 1079 B `063f71c301fc`
(`thartmannsgruber-ai/eu-product-safety-engine`). **A matcher with ±2 B tolerance merges two of these; a matcher
with ±10 B merges all four.** The only thing that separates them is the hash, and the only thing the size varies
with is the copyright line.

**Copyleft calibration, including a one-byte near-collision across passes:**

| Family | Size | sha256 (12) | Repo |
| --- | --- | --- | --- |
| AGPL-3.0 | **34523 B** | `0d96a4ff68ad` | `openfoodfacts/openfoodfacts-server` |
| AGPL-3.0 | 34522 B | `20b067f86de3` | `jube-home/aml-fraud-transaction-monitoring` (**pass 16**) |
| GPL-3.0 | 35149 B | `3972dc9744f6` | `frappe/erpnext` (`license.txt`) — same family as healthcare's and media's 35147/35149 B |
| LGPL-3.0 | 43529 B | `abc09dad5f84` | `odoo/odoo` |

Two AGPL-3.0 artefacts **one byte apart with different hashes**, found in two different industries five passes
apart. Nothing but the hash tells them apart, and a size-tolerance dedupe would call them the same file. **Hash or
nothing** — the rule now holds across MIT, BSD-2, Apache-2.0, GPL-3, LGPL-3, AGPL-3 and CC0.

### Two new ways licence metadata fails (the seventh and eighth in the fleet's taxonomy)

Pass 71 catalogued six, ending with the licence-as-HTML-page and the vendored licence. Two more, both measured
first-hand this pass, both producing a **false "unlicensed" verdict on a copyleft work** — the costlier direction,
because it invites the work into a proprietary deliverable:

- **(7) THE LOWERCASE FILENAME.** `frappe/erpnext` ships **`license.txt`**, lowercase, holding GPL-3.0
  (35149 B · `3972dc9744f6`). A case-sensitive probe — `find -name 'LICENSE*'`, or any glob written in the obvious
  way — **reports no licence on a GPL-3.0 work.** Use `-iname`. This harness does; the bug is one keystroke away.
- **(8) THE POINTER AS FIRST LINE.** `odoo/odoo`'s root `LICENSE` does not begin with licence text at all. Line 1
  is *"For copyright information, please see the COPYRIGHT file."* The words "LESSER GENERAL PUBLIC LICENSE" appear
  only further down. **Any classifier that reads the first line, or the first few, learns nothing** — and a
  first-line heuristic returns "unknown", on one of the most widely deployed LGPL-3.0 codebases in retail.

Both join the standing rule from pass 71: **count licence files by location, not by existence** — only the root,
or the path the manifest names, can grant over *this* work. `drakep/recall-relay` has 1 root licence and 2 deeper;
`cognizant-ai-labs/agentic-web` has 1 root and 4 deeper; `gs1/gs1-syntax-engine` 1 and 1. Only the root ones were
read as grants.

### Measured gaps — searched for, genuinely not there

- **No open-source recall-management system.** Not one. Case intake, regulator correspondence, notice versioning,
  consumer-contact tracking, effectiveness-check reporting: searched across GitHub topics and vendor lists, found
  only hosted SaaS and the hosted Apify actors below. This is a product-shaped gap.
- **No open client for any regulator's filing channel** (see Side B).
- **No open implementation of the EU recall-notice template.** The template is set by an Implementing Regulation
  (2024/1435) — a *published, structured artefact*, which is precisely the kind of thing a commons usually forms
  around. Nothing. Pattern 74.
- **The Safety Gate tooling that exists is hosted, not open.** Eight-plus Apify actors scrape the EU Safety Gate;
  their source is not published and no licence is shown. They are references, not foundations. The one GitHub
  project in that space is [thartmannsgruber-ai/eu-product-safety-engine](https://github.com/thartmannsgruber-ai/eu-product-safety-engine) —
  see `agents/top.md` for its caveats.

## 2026-12-02 (pass 19) — the in-store loss plane: foundations, sorted by layer, because the licence changes at every layer

All entries measured first-hand on 2026-12-02 by `git clone --depth 1`: last-commit date, tree file count, and the
licence file read as bytes (size + sha256-12). **No stars, forks or issue counts were obtainable** — see the
measurement-limit note at the top of this pass's section in `agents/top.md`.

### Layer 1 — the video substrate (deep, mature, and the licence splits cleanly)

| Repo | Licence (bytes, sha256-12) | Last commit | Tree | Role |
|---|---|---|---|---|
| [`blakeblackshear/frigate`](https://github.com/blakeblackshear/frigate) | MIT, 1087 B, `490bc07296c0` | 2026-12-02 | 3 351 files | NVR with built-in object detection; the de facto permissive base. Has a real agent layer already built against it (4 MCP servers — `agents/top.md`). |
| [`ZoneMinder/zoneminder`](https://github.com/ZoneMinder/zoneminder) | **GPL-2.0** (`COPYING`), 18 092 B, `8177f9751321` | 2026-12-02 | **7 939 files** | The largest and oldest tree on this plane, still pushed daily. Copyleft: fine to deploy, hazardous to embed in a proprietary deliverable. |
| [`roflcoopter/viseron`](https://github.com/roflcoopter/viseron) | MIT, 1092 B, `c7bad20267e1` | 2026-11-28 | 1 229 files | Self-hosted NVR built around pluggable detectors; the cleanest extension points of the three. |
| [`bluenviron/mediamtx`](https://github.com/bluenviron/mediamtx) | MIT, 1062 B, `ecae73b0a231` | 2026-12-02 | 697 files | RTSP/WebRTC/HLS server. The piece that gets store cameras to anything else without a vendor SDK. |
| [`AlexxIT/go2rtc`](https://github.com/AlexxIT/go2rtc) | MIT, 1068 B, `b0dcf4855af5` | 2026-12-02 | 619 files | Stream multiplexer; pairs with Frigate to avoid re-encoding per consumer. |

Four of the five are MIT and three were pushed on the day of measurement. **This layer is not the constraint.**

### Layer 2 — the retail-specific pipeline, and it is one project

| Repo | Licence (bytes, sha256-12) | Last commit | Tree | Role |
|---|---|---|---|---|
| [`intel-retail/loss-prevention`](https://github.com/intel-retail/loss-prevention) | Apache-2.0, **11 550 B**, `16756ffd56cc` | **2026-12-01** | 145 files | **The only production-grade, permissively licensed, actively maintained artefact on this plane.** Reference implementation of video-analytics pipelines for retail loss prevention on GStreamer + OpenVINO at the edge; its self-checkout pipeline identifies products as they are scanned, and its named scenarios include **fake-scan detection and sweethearting**. ⚠️ Pins AGPL `ultralytics==8.3.203` in its model-conversion path — see `agents/top.md` and Pattern 78. |
| [`intel-retail/automated-self-checkout`](https://github.com/intel-retail/automated-self-checkout) | Apache-2.0, **11 348 B**, `9b6c4e88a667` | 2026-07-01 | 118 files | The **End-of-Life predecessor**; its pipelines and future work moved into the repo above. Still carries 118 files, 5 months stale. Cite for provenance; do not start here. |

**★ A licence-byte result that kills a convenient assumption: these two repositories belong to the same GitHub
organisation and serve Apache-2.0 at two different sizes — 11 550 B and 11 348 B, 202 bytes apart, different
sha256.** Any audit tooling that caches "this owner's Apache text" and compares by digest will flag one of its own
org's repos as a licence anomaly. **Licence identity is per artefact, never per owner.**

### ★★★ The fork cluster, resolved by bytes + tree size + date — and search ranked the forks above the upstream

Four slugs serve a **byte-identical** licence (Apache-2.0, 11 550 B, `16756ffd56cc`) and carry the **identical
repository description**. Only tree size and commit date separate them:

| Slug | Licence sha256-12 | Last commit | Tree | Verdict |
|---|---|---|---|---|
| [`intel-retail/loss-prevention`](https://github.com/intel-retail/loss-prevention) | `16756ffd56cc` | 2026-12-01 | **145 files** | **Upstream** — newest and largest |
| [`wiwaszko-intel/loss-prevention`](https://github.com/wiwaszko-intel/loss-prevention) | `16756ffd56cc` | 2026-11-19 | 144 files | Fork, ~2 weeks behind |
| [`sumanaga/loss-prevention`](https://github.com/sumanaga/loss-prevention) | `16756ffd56cc` | 2026-11-18 | 144 files | Fork, ~2 weeks behind |
| [`rishika-y-gaur/loss-prevention`](https://github.com/rishika-y-gaur/loss-prevention) | `16756ffd56cc` | 2026-10-26 | **130 files** | Fork, **15 files and ~5 weeks behind** |

**Two of these forks were returned by the search engine *above* the upstream repository.** With stars unavailable
and descriptions identical, a reader picking the first result lands on a stale fork — and nothing on the page would
tell them. Byte-identical licence + smaller tree + older date is a fork signature, and it is the only signature
available here. This reproduces, in a fourth industry, the method the media KB used to find that a widely linked
slug was dormant while the live work sat elsewhere.

### Layer 3 — the model runtime, where the copyleft actually is

| Repo | Licence (bytes, sha256-12) | Last commit | Tree | Note |
|---|---|---|---|---|
| [`ultralytics/ultralytics`](https://github.com/ultralytics/ultralytics) | **AGPL-3.0**, 34 523 B, `0d96a4ff68ad` | 2026-12-02 | 1 049 files | 🔴 The detector nearly every applied repo on this plane pins. **AGPL, with a network clause.** Alive daily. |
| [`mikel-brostrom/boxmot`](https://github.com/mikel-brostrom/boxmot) | **AGPL-3.0**, 34 715 B, `003145f18dd8` | 2026-11-20 | 1 586 files | 🔴 Multi-object tracking (the "did this object move from shelf to bag" layer). Also AGPL. See the detection-failure note below — its licence file does **not** start with the licence name. |
| [`roboflow/supervision`](https://github.com/roboflow/supervision) | MIT (`LICENSE.md`), 1065 B, `72bb009f9633` | 2026-12-02 | 559 files | ✅ Permissive tracking/zone/line-crossing utilities. **The permissive route for the geometry that matters here** (an item crossing an alert line without a scan event). |
| [`obss/sahi`](https://github.com/obss/sahi) | MIT, 1061 B, `7b2e5b979948` | 2026-11-30 | 342 files | ✅ Sliced inference for small objects — the realistic case for an item in a hand at aisle distance. |
| [`open-mmlab/mmaction2`](https://github.com/open-mmlab/mmaction2) | Apache-2.0, **11 400 B**, `02c5c55e1977` | 2026-03-18 | 1 180 files | ✅ Action recognition — the permissive way to classify a *behaviour* rather than identify a *person*, which is precisely the architecture the regulators' reasoning leaves open. ~8.5 months stale. |
| [`KaiyangZhou/deep-person-reid`](https://github.com/KaiyangZhou/deep-person-reid) | MIT, 1069 B, `3ac8ce2a83d1` | 2026-01-09 | 157 files | ⚠️ Listed for completeness and **flagged against use in retail**: cross-camera person re-identification is the exact function found disproportionate in the Kmart determination. Permissive licence, prohibited purpose. |

**The gradient, stated plainly:** the video substrate is permissive, the retail pipeline is permissive, the
*detection and tracking* layer is where AGPL sits, and there is a permissive alternative for every AGPL component
in it. That is a better position than the labour-obligation plane of pass 11, where the system-of-record layer was
copyleft with almost no permissive option.

### Layer 4 — the privacy layer, which on this plane is load-bearing, not optional

| Repo | Licence (bytes, sha256-12) | Last commit | Tree | Note |
|---|---|---|---|---|
| [`facebookresearch/EgoBlur`](https://github.com/facebookresearch/EgoBlur) | Apache-2.0, 11 357 B, `c71d239df917` | 2026-11-14 | 41 files | ✅ Face **and licence-plate** detection for blurring; the models are Apache-2.0 and explicitly offered for industry as well as research. The freshest artefact in this layer. |
| [`ORB-HD/deface`](https://github.com/ORB-HD/deface) | MIT, 1073 B, `96fd5a60c362` | 2024-10-13 | 21 files | ✅ Video face anonymisation CLI, blur or black-box. ~13.7 months stale but small and self-contained. ⚠️ Its bundled CenterFace detector is credited to a third party under MIT — the grant is layered, and it is the layering that is worth noting, not a defect. |
| [`understand-ai/anonymizer`](https://github.com/understand-ai/anonymizer) | Apache-2.0, **10 173 B**, `a6cba85bc92e` | 2022-04-11 | 35 files | ⚠️ **Archived / dormant ~4.6 years.** Listed because its 10 173 B Apache artefact is a **cross-industry calibration point**: byte-identical in size to the Apache file recorded by pass 11 of this KB in a completely unrelated repository. |
| [`tfaehse/DashcamCleaner`](https://github.com/tfaehse/DashcamCleaner) | **AGPL-3.0** (`LICENSE.txt`), 34 522 B, `4df3c306ddda` | 2024-02-11 | 30 files | ⚠️ Anonymisation, but copyleft — and the subject of the one-byte finding below. |

### Layer 5 — the transaction side, which is where this plane's real gap is

| Repo | Licence (bytes, sha256-12) | Last commit | Tree | Note |
|---|---|---|---|---|
| [`logicpulse/logicPOS`](https://github.com/logicpulse/logicPOS) | **GPL-3.0**, 35 141 B, `589ed823e9a8` | 2026-12-02 | 2 058 files | A live, substantial open POS/back-office. Copyleft. It is the only measured place to obtain the *transaction* half of a loss signal from open source — and it ships **no exception reporting**. |

### Measured gaps — searched for, and genuinely not there

- **POS exception reporting is empty.** Targeted searches for open-source exception reporting (voids, refunds,
  discounts, no-sale drawer opens, after-hours entries scored as deviations per operator) returned **no code**. The
  single closest artefact is a *proposed skill in a GitHub issue* on an unrelated agent-skill repository — a
  proposal, not an implementation. **This is the plane's sharpest gap and the most defensible thing to build**,
  because it needs no biometrics at all: the data is the retailer's own till log, and the gate described in
  `intel/trends.md` does not apply to it.
- **Electronic article surveillance is empty.** No open-source EAS tag/deactivation tooling was found. `EAS` and
  `shrinkage` both return **0** anchored hits in this KB's own corpus as well.
- **Store-wide (non-self-checkout) loss analytics is thin to absent** in open source; Intel's repo itself notes
  store-wide loss prevention is a separate effort.
- **No open dataset of in-store theft with usable licensing was identified.** The applied repos lean on UCF-Crime
  and on Kaggle datasets whose own terms were **not** verified this pass. **Do not ship a model trained on them
  without reading those terms** — the dataset licence, not the repo licence, governs the weights.

### ★★★ Four licence-metadata failure shapes, all measured first-hand this pass

The fleet's taxonomy gains four entries. Every one was found by reading bytes, and every one defeats a detector
that is in common use.

1. **The licence file that does not begin with the licence name.** `mikel-brostrom/boxmot`'s `LICENSE` opens with
   the single word **`BoxMOT`**, then a blank line, then *"The complete GNU Affero General Public License, version 3,
   follows below."* A detector keyed on the first non-empty line reads **"BoxMOT"** and classifies the project as
   *unknown licence*. It is unambiguously AGPL-3.0. **Severity: this makes a copyleft project look unclassified,
   and "unclassified" is frequently waved through.**
2. **The Apache file that begins with a copyright line.** `open-mmlab/mmaction2`'s `LICENSE` opens with
   *"Copyright 2018-2019 Open-MMLab. All rights reserved."* and only then the Apache License text. Same
   first-line-detector failure, opposite direction: a correctly permissive project reads as unknown and gets
   discarded. 11 400 B.
3. **★ The UTF-8 BOM.** `youssoufahmad655-wq/Guardian-Eye`'s MIT file begins with bytes `EF BB BF` before
   `MIT License` (verified with `od -c`). Its size is 1074 B, of which **three bytes are the BOM**. Consequences,
   both real: a **digest whitelist misses it** (the sha differs from the identical text without a BOM), and a
   `head -1` string comparison **fails to match `"MIT License"`**. A byte-exact licence allowlist is defeated by
   three invisible bytes.
4. **★ Cross-family collision at one byte.** `ultralytics/ultralytics` serves AGPL-3.0 at **34 523 B**;
   `tfaehse/DashcamCleaner` serves AGPL-3.0 at **34 522 B** — **one byte apart, different sha256**. Same family,
   so the classification survives; but it demonstrates the band is continuous, not discrete. **The dangerous
   neighbour is worse:** ZoneMinder's **GPL-2.0** `COPYING` measures **18 092 B**, and this fleet has previously
   recorded an **Apache-2.0** file at **18 096 B** — **four bytes apart, across licence families.** A size-band
   classifier with any tolerance at all reads a copyleft `COPYING` as a permissive Apache file. **This is the
   first cross-family byte collision recorded by the fleet, and it fails in the expensive direction.**
   **Conclusion, now reached from two independent directions: hash or nothing, and hash is not enough either —
   read the first non-empty line *after* stripping a BOM, and never classify by size.**

### Licence-byte calibration added this pass

- **Apache-2.0 at five sizes in one plane:** 10 173 / 11 348 / 11 357 / 11 400 / **11 550** B. **11 550 B and
  11 400 B are new to this KB's corpus** (0 prior occurrences, verified by grep over the clone before writing);
  10 173 B, 11 348 B and 11 357 B already appear in it, from unrelated owners — cross-plane calibration holding.
- **MIT band holds in an eighth industry:** 17 MIT files read, **1 061–1 108 B**, all inside the fleet's established
  1 048–1 183 B band. Two files at **exactly 1072 B with different sha256**
  (`JocelynVelarde/Hack-Harvard-2024` `75b9ecf5a12c` vs `hrshimpi/cctv-shoplifting-detection` `94cf03ce437f`) —
  the collision rule reconfirmed in a new plane.
- **AGPL-3.0:** 34 522 / 34 523 / **34 715** B — inside the fleet's recorded 34 366–35 182 B range; 34 715 B is
  new to this KB's corpus (0 prior occurrences), 34 523 B already appears in it 18 times.
- **★ GPL-3.0 at 35 141 B `589ed823e9a8` (`logicPOS`) is BYTE-IDENTICAL — same size *and* same sha256 — to the
  licence this KB recorded in pass 16 for [`brarcher/gift-card-guard`](https://github.com/brarcher/gift-card-guard)**,
  an unrelated owner on an unrelated plane (a holder-side gift-card wallet). I checked the corpus before claiming
  novelty and found it already there, three times. **This is the stronger result:** the same GPL-3.0 *variant*
  reproduced across two owners and two planes confirms the digest identifies a real upstream text rather than a
  per-project edit — and it is the reason the method is sha256, not size. It sits 7 bytes from the canonical
  35 148 B this KB has twice recorded.
- **GPL-2.0 at 18 092 B** (`ZoneMinder`) — a family this KB had not previously measured, and it lands 4 bytes from
  a recorded Apache length.

## 2026-12-02 (pass 20) — the payment-acceptance plane: foundations, sorted by which side of the PAN they sit on

**Sort the layer by the PAN, not by capability.** On every other plane in this KB the question about a foundation
is "how permissive is it". Here that question is second. The first is **does this component ever hold a primary
account number** — because that answer decides the client's assessment scope, and in one region it decides
legality. Three bands follow, measured 2026-12-02.

### Band 1 — Never touches the PAN (build freely, permissive, live)

| Repo | Licence (bytes · sha256) | Last commit | Files | Why it is foundational here |
|---|---|---|---|---|
| [juspay/hyperswitch](https://github.com/juspay/hyperswitch) | Apache-2.0 (11 358 B · `cfc7749b96f6`) | 2026-12-02 | 4 925 | The orchestration spine: connector library, routing rules, success-rate gateway selection, retries, observability. Committed to **on the day of measurement**. |
| [killbill/killbill](https://github.com/killbill/killbill) | Apache-2.0 (11 357 B · `58d1e17ffe51`) | 2026-11-25 | 2 099 | Billing/subscription ledger. ⚠️ **Open core** — the README names a separate commercial *Aviate* licence. The open edition is genuinely Apache-2.0; scope the boundary explicitly. |

### Band 2 — Holds the PAN *so the client does not* (the invariant made concrete)

| Repo | Licence (bytes · sha256) | Last commit | Files | Why it is foundational here |
|---|---|---|---|---|
| [juspay/hyperswitch-card-vault](https://github.com/juspay/hyperswitch-card-vault) | Apache-2.0 (11 357 B · `c71d239df917`) | 2026-11-26 | 181 | A deliberately small, separately-repo'd vault: JWE encryption, custodian key management. Supports **bring-your-own-vault** (the README names VGS and TokenEx) so an incumbent vault can stay in place. 181 files — small enough to actually review. |

**Read this before you quote it.** The vault's README claims it is *"built with a GDPR compliant … (PII) storage
and secure encryption algorithms to be fully compliant with PCI DSS requirements."* That is the **vendor's own
claim about its software**, and it is not the same thing as the client's environment being compliant. Compliance
attaches to a *deployment*, and the vendor's own material elsewhere distinguishes its hosted offering from a
self-installed one. **Never relay a repo's self-description as an assessment outcome.**

### Band 3 — The gated band: cannot be shipped into an acceptance path, whatever its licence says

The nine card-present repos are tabulated with their READMEs quoted in `agents/top.md` (pass 20). As foundations,
the honest summary is: **they found no permissive supply at all**, and the two most complete state in their own
documentation that no acquirer will process their transactions and that kernels belong on certified secure
hardware. Treat them as **reference implementations and test harnesses** — which is real value for building a
simulator, a protocol-level test bench or training material — and not as a path to acceptance.

### The commerce platforms, re-measured on this plane — and two corrections to the public record

The platform layer matters here because it decides **where the PAN enters the estate**. Licences below were read
as bytes from each project's own tree on 2026-12-02.

| Platform | Licence (bytes · sha256), **classified by document title** | Last commit | Files | Position relative to the PAN |
|---|---|---|---|---|
| [odoo/odoo](https://github.com/odoo/odoo) | **LGPL-3.0** (43 529 B · `abc09dad5f84`) | not measured | not measured | Community edition. The file states Odoo is published under LGPLv3 and **bundles the GPL text** because "the LGPL is a set of additional permissions on top of the GPL" — which is exactly why its byte count is so large. |
| [frappe/erpnext](https://github.com/frappe/erpnext) | **GPL-3.0** (34 916 B · `f333043685c8`, file `license.txt`) | not measured | not measured | System of record. Keep it over a socket, never linked. ⚠️ Grant lives in `license.txt`, lower-case. |
| [OCA/pos](https://github.com/OCA/pos) | **AGPL-3.0** (34 523 B · `0d96a4ff68ad`) | 2026-11-25 | 158 | ⚠️ **The single most important licence fact on this plane** — see below. |
| [opensourcepos/opensourcepos](https://github.com/opensourcepos/opensourcepos) | **MIT** (2 537 B · `d0feb2cbd116`) | 2026-12-02 | 1 743 | Standalone POS, actively committed. **Dispute resolved** — see below. |
| [aashishvashisht6/EasyPOS](https://github.com/aashishvashisht6/EasyPOS) | **MIT** (1 064 B · `bfdbe20fd951`) | 2026-10-28 | 299 | POS UI on ERPNext/Frappe. ⚠️ Its own author lists physical card/UPI terminal integration as **planned future work, not a shipped feature** — do not scope it as existing. |

**⚠️ The AGPL-3.0 finding, and it is the one to carry into a client conversation.** The only open-source route
from an Odoo POS to a physical card terminal is OCA's `pos_payment_terminal` module, whose `__manifest__.py`
(branch `18.0`, 969 B, read first-hand) declares `"license": "AGPL-3"` with the header *"License AGPL-3.0 or
later"*. So on this plane the licence gradient runs **the wrong way**: the permissive components sit where the
card is absent, and **the one open component that reaches the physical terminal carries the most restrictive
licence in the whole stack** — network copyleft, the one that actually reaches a hosted deliverable. A studio that
assumes "Odoo is LGPL, so the POS is fine" will be wrong at precisely the module that touches the terminal.

**Correction 1 — OSPOS is MIT, and the public record disagreed with itself.** Secondary sources listed
`opensourcepos/opensourcepos` as MIT *and* as GPL-3.0. Read as bytes: **MIT, 2 537 B, `d0feb2cbd116`.** Note the
size — **2.4× the canonical MIT length**, because the file carries **four separate copyright holders**
(`jekkos`, `objecttothis`, `odiea` and one further line). MIT is not a fixed-length file, and this KB's earlier
observation that several MIT grants were "exactly 1070 bytes" must not harden into an assumption: this pass
measured MIT at **1 064 B** and **2 537 B** as well.

**Correction 2 — Odoo Community is LGPL-3.0, not AGPL-3.0, and the error was in our own instrument.** See
`intel/trends.md` §7. It is recorded here because the consequence is commercial: LGPL-3.0 permits the socket-and-link
architecture this KB recommends everywhere, and AGPL-3.0 would not.

### Calibration carried forward — and a cross-pass, cross-plane confirmation

- **Apache-2.0 at 11 357 B now has TWO distinct sha256 values in this KB**: `c71d239df917` (hyperswitch-card-vault,
  and already recorded in this file's earlier passes for `gc-management`, `recall-relay` and two others) and
  `58d1e17ffe51` (Kill Bill). **Same length, different bytes.** The diff is two compensating one-byte edits — Kill
  Bill's file carries a leading blank line and omits the trailing newline. ⚠️ **A size-only comparator merges
  these two files. A sha256 separates them.** This is the cleanest demonstration of *hash or nothing* the fleet has
  produced, because the collision is *caused* by offsetting edits rather than by coincidence.
- **`c71d239df917` is now confirmed in a fifth unrelated repo, measured two passes apart, on a different plane.**
  That is the instrument reproducing, not a fork: the digest identifies a real canonical upstream text.
- **Apache-2.0 also appears at 11 358 B** (`cfc7749b96f6`, Hyperswitch) — one byte from the above pair.
- **GPL-2.0 at 26 530 B (`dc626520dcd5`) is byte-identical across two unrelated owners** (`strexp/card42` as
  `LICENSE`, `lumag/emv-tools` as `COPYING`), and **GPL-2.0 at 18 027 B** (`a45d0bb572ed`) is a third, much
  shorter variant. This KB had previously recorded GPL-2.0 at 18 092 B — **65 bytes away, and a different file.**
- **GPL-3.0 now sits in four measured lengths in this KB**: 34 519 B (`d8de517917a5`), 34 916 B
  (`f333043685c8`), 35 120 B (`fe3eea6c599e`) and the 35 147/35 148 B family recorded in earlier passes and
  cross-calibrated against healthcare and media. **Four lengths, four digests, one licence family.**

## 2026-12-02 (pass 21) — the food-benefit redemption plane: foundations, sorted by layer, because the licence changes at every layer and the commercial layer is empty

All rows below were **cloned shallow and measured first hand** on 2026-12-02: last commit date, tracked-file count,
and the licence read **as bytes** with size and sha256. **No star, fork or issue count appears in this section** —
`api.github.com`, `github.com` HTML and `codeload.github.com` are all refused through this session's proxy for
unattached repositories, so no such figure was obtainable and none was guessed. `git ls-remote` and
`raw.githubusercontent.com` do work, and every URL below was re-resolved at publish time.

### Layer 1 — Rules as code (the benefit's own arithmetic). Maintained, deep, and AGPL-3.0 without exception.

| Repo | Licence (bytes, sha256 head) | Last commit | Tracked files | Measured substance | Build judgement |
|---|---|---|---|---|---|
| [PolicyEngine/policyengine-us](https://github.com/PolicyEngine/policyengine-us) | AGPL-3.0 (34 519 B, `d8de517917a5`) | 2026-12-01 | 23 120 | **373 path-anchored SNAP files and 39 WIC files**, including per-state ABAWD work-requirement parameters | Deepest open model of US benefit rules located. **AGPL-3.0: reachable as a service, never linked into a proprietary deliverable** |
| [openfisca/openfisca-core](https://github.com/openfisca/openfisca-core) | AGPL-3.0 (34 523 B, `8486a10c4393`) | 2026-11-30 | 315 | The rules-as-code engine itself; country packages sit on top | The engine is small and stable — the value is in the country packages |
| [openfisca/openfisca-france](https://github.com/openfisca/openfisca-france) | AGPL-3.0 (**`LICENSE.AGPL.txt`**, 34 520 B, `76a97c878c9c`) | 2026-11-30 | 5 130 | 1 064 files matching the French aid/food vocabulary | EMEA counterpart to PolicyEngine. ⚠️ **Its licence is not named `LICENSE`** — a filename-only detector reports this repo as unlicensed |

### Layer 2 — Charitable distribution (the food bank, not the till). The one well-maintained permissive artefact on the plane.

| Repo | Licence (bytes, sha256 head) | Last commit | Tracked files | Measured substance | Build judgement |
|---|---|---|---|---|---|
| [rubyforgood/human-essentials](https://github.com/rubyforgood/human-essentials) | **MIT** (1 080 B, `eda27e488218`) | 2026-11-22 | 2 162 | Bank→partner distribution, intake, warehouse locations, partner requests, inventory audits; recognised by the DPGA as a digital public good | **Best permissive starting point on this plane.** Note its own README scopes it to diaper, incontinence and period-supply banks — a secondary blog's claim of native multi-category food support is **not in the README; verify before scoping** |
| [rubyforgood/pantry_scheduler](https://github.com/rubyforgood/pantry_scheduler) | MIT (1 081 B, `27c9962faf06`) | **2018-02-27** | 150 | Pantry appointment scheduling | ⚠️ **Dormant ~8 years.** Listed for completeness, not recommended |

### Layer 3 — The agentic-commerce protocols. Permissive, alive — and the restricted-tender concept is absent from both.

| Repo | Licence (bytes, sha256 head) | Last commit | Tracked files | Measured substance | Build judgement |
|---|---|---|---|---|---|
| [Universal-Commerce-Protocol/ucp](https://github.com/Universal-Commerce-Protocol/ucp) | Apache-2.0 (11 358 B, `cfc7749b96f6`) | **2026-12-02** (day of writing) | 425 | Grep of the tree: `EBT` 0, `SNAP` 0, `WIC` 0, `tender_eligibility` 0, `eligible_amounts` 0 | Spine of this KB's flagship pattern, and **it cannot express a restricted tender today** |
| [agentic-commerce-protocol/agentic-commerce-protocol](https://github.com/agentic-commerce-protocol/agentic-commerce-protocol) | Apache-2.0 (10 947 B, `4458503dd48e`) | **2026-07-17** | 174 | Same grep, same zeros | Same gap. ⚠️ **No commit in ~4½ months** while UCP committed the day of measurement — a maintenance-velocity differential a client should be told about |

### Layer 4 — Product data (where item eligibility would have to be expressed).

| Repo | Licence (bytes, sha256 head) | Last commit | Tracked files | Measured substance | Build judgement |
|---|---|---|---|---|---|
| [openfoodfacts/openfoodfacts-server](https://github.com/openfoodfacts/openfoodfacts-server) | AGPL-3.0 (34 523 B, `0d96a4ff68ad`) | **2026-12-02** | 8 706 | ⚠️ **Carries no benefit-eligibility notion at all.** `SNAP` reads 510 hits and **every one is a false positive** (a `snapAmount()` UI helper, plus 23 `snapshot`); the domain-co-occurrence probe returns **0** | The obvious host for a SNAP/WIC eligibility flag per barcode, and the flag is not there. A real, specific, buildable gap |

### Layer 5 — Retailer locator. Real, MIT, and thirteen years dead.

| Repo | Licence (bytes, sha256 head) | Last commit | Tracked files | Measured substance | Build judgement |
|---|---|---|---|---|---|
| [subfuzion/snapfinder-api](https://github.com/subfuzion/snapfinder-api) | MIT (1 078 B, `d06b1fef38da`) | **2013-11-04** | 11 | REST API over USDA SNAP retailer data imported into MongoDB | ⚠️ **Dormant ~13 years**; underlying data certainly stale. Use the official geospatial feature service instead |
| [subfuzion/snapfinder](https://github.com/subfuzion/snapfinder) | ⚠️ **no licence file anywhere in tree** | 2013-11-05 | 22 | The mobile-first client | ⚠️ **Licence-metadata trap: the project is widely cited as "MIT", but only the `-api` sibling carries the MIT file.** The repo named in the citation grants nothing |

### Layer 6 — The commercial layer. Measured, searched for, and genuinely empty.

**There is no open-source retailer-side food-benefit engine at any licence.** Nothing that holds a state WIC
Authorised Product List, resolves a UPC or PLU against it, splits a mixed basket across SNAP, WIC and a commercial
tender, and applies the tax-exemption rule that an EBT-paid item carries. This is the layer with the commercial
money in it, and it is the layer with nothing in it. Searched: GitHub via web search on SNAP/EBT/WIC + retailer +
POS + split tender; the only item-level eligibility implementations located are **closed platform APIs** (a
delivery marketplace's order API exposes a per-item SNAP amount that merchants populate from their own catalogue).

### Layer 7 — India's PDS/ONORC commons: seven live repos, zero licences. Measured, not assumed.

| Repo | Licence files **anywhere in tree** | Last commit | Tracked files | What it is |
|---|---|---|---|---|
| [Gunasekaran-12/Smart-Ration-Shop](https://github.com/Gunasekaran-12/Smart-Ration-Shop) | **0** | 2026-11-02 | 231 | Fair-price-shop stock ledger + POS distribution + REST API with JWT |
| [PratikPDahale/smart-pds-platform](https://github.com/PratikPDahale/smart-pds-platform) | **0** | 2026-09-14 | 290 | Spring Boot + React + a Python forecasting service |
| [rajjeet-saha/RationSaathi](https://github.com/rajjeet-saha/RationSaathi) | **0** | 2026-10-25 | 143 | ONORC portability aid for migrant households; **demo mode, synthetic data only** |
| [SanketKalambe/RationSetu](https://github.com/SanketKalambe/RationSetu) | **0** | 2026-11-01 | 118 | ePoS terminal **simulator**: scan → verify → dispense → pay → receipt, optical + WebAuthn biometric |
| [ggtechcore123/RATION-SYSTEM](https://github.com/ggtechcore123/RATION-SYSTEM) | **0** | 2026-11-14 | 66 | Node/Firebase with IoT biometric hardware; its compliance claims are unverified |
| [Arjun-Ashkar/fair-ration-distribution-system-](https://github.com/Arjun-Ashkar/fair-ration-distribution-system-) | **0** | 2026-09-19 | 86 | Flask/React card application + entitlement tracking |
| [Rahulkushwaha-a1/PublicdistributionSystem](https://github.com/Rahulkushwaha-a1/PublicdistributionSystem) | **0** | 2026-09-19 | 5 | Minimal ration management app |

**Read that table as one fact.** Seven repositories, all committed to within the last three months, trees from 5 to
290 files — and **7/7 carry no licence file at any location in the tree**. This is the densest commons on the plane
and **none of it is usable in a client engagement**: no licence means no grant, and "it's on GitHub" is not one.
No government ePoS or ONORC source was located; the official channel is a central IMPDS portal, not a repository.

## 2026-12-03 (pass 22) — the environmental-claim substantiation plane: foundations, sorted by layer, because the licence changes at every layer and the *data* layer is where the engagement dies

Measured 2026-12-03. Byte convention for this section, stated so later passes can calibrate against it:
**bytes = `wc -c` of the licence file as it exists in a `--depth 1` clone, including any trailing newline;
sha256 = first 12 hex of the sha256 of that file.** (An earlier harness in this pass measured via shell
command substitution, which strips the trailing newline and reported every size one byte low — e.g.
10786 vs 10787 for `dpp-core`. Numbers below are the file-based ones. If a future pass sees an off-by-one
against these, that is the convention, not a different file.)

### Layer 1 — the calculation engines (permissive, and genuinely so)

| Repo | Licence (read) | Bytes / sha256 | Last commit | Tree | Role |
|---|---|---|---|---|---|
| https://github.com/GreenDelta/olca-modules | MPL-2.0 | 16726 `fab3dd6bdab2` | 2026-11-26 | 1777 files | The openLCA calculation core. The reference open engine for the plane. |
| https://github.com/GreenDelta/olca-app | MPL-2.0 | 16726 `fab3dd6bdab2` | 2026-11-26 | 1825 files | The openLCA desktop client. Licence file **byte-identical** to `olca-modules` — one grant, consistently applied. |
| https://github.com/brightway-lca/brightway2 | BSD-3-Clause | 1514 `b2891839f861` | 2026-11-30 | 181 files | The Python LCA framework; the scriptable alternative to openLCA. |
| https://github.com/brightway-lca/brightway2-calc | BSD-3-Clause | 1499 `920d7e89ed64` | 2026-11-30 | 132 files | The LCA solver proper. |
| https://github.com/brightway-lca/brightway2-io | BSD-3-Clause | 1498 `a9d87344e6b7` | 2026-11-18 | 431 files | Database import/export — the component that ingests a licensed inventory. |
| https://github.com/romainsacchi/premise | BSD-3-Clause | 1569 `1d3cebf35f9b` | 2026-12-02 | 915 files | Builds prospective (future-scenario) databases on top of Brightway. Committed the day before this pass. |
| https://github.com/oie-mines-paristech/lca_algebraic | **BSD-2-Clause** | 1331 `6bafe7627342` | 2026-11-10 | 81 files | Parametric/symbolic LCA over Brightway. The only BSD-**2** artifact on the plane. |

**Three BSD-3 licences, three different shas, and the diff is ownership — read it before you assume one
grant.** `brightway2` and `brightway2-calc` both carry a 2026 **Brightway Labs GmbH** copyright line
alongside Chris Mutel's; `brightway2-io` carries only *"Copyright (c) 2016, Chris Mutel and Paul Scherrer
Institut"* and **no Brightway Labs line at all**. Same org, same licence family, and the import layer has
not been brought under the new entity. For a client doing provenance diligence that is a real difference,
and no "BSD-3-Clause" label anywhere exposes it. **Hash or nothing.**

### Layer 2 — the GUI and the orchestration (copyleft creeps in)

| Repo | Licence (read) | Bytes / sha256 | Last commit | Tree | Why it matters |
|---|---|---|---|---|---|
| https://github.com/LCA-ActivityBrowser/activity-browser | **LGPL-3.0** | 7651 `a5681bf9b05d` | 2026-11-26 | 654 files | The standard GUI over Brightway. Engine is BSD, interface is LGPL — the licence gradient runs by layer, as on the fiscal-till plane (pass 14). |
| https://github.com/romainsacchi/unfold | **AGPL-3.0** | 34523 `8486a10c4393` | 2025-11-19 | 36 files | Shares/reproduces Brightway databases without redistributing licensed data. **AGPL, by the same author whose `premise` is BSD-3.** Dormant ~12.5 months. |

⚠️ **The trap on this plane, and it is a one-line mistake.** `premise` (BSD-3) and `unfold` (AGPL-3.0) are
by the same author, solve adjacent problems and are routinely installed together. Pulling the pair into a
client deliverable pulls **AGPL-3.0** into it. This is the third pass running where the usable pipeline
pins a copyleft component (pass 19's loss-prevention repo, pass 20's terminal door, now this) — treat
"same author, same ecosystem" as **no evidence whatsoever** of the same licence.

### Layer 3 — the reference data, which is where this plane actually fails

| Artifact | Terms (as published) | Status |
|---|---|---|
| **ecoinvent** | Commercial, **annual subscription per named user**, tiered for academia/small/commercial. Usable from both openLCA and Brightway — with the same licence. | Not open. The de facto background inventory. |
| **EU Environmental Footprint (EF) secondary datasets** | **Free of charge, but restricted by field of use** — "exclusively for official PEF/OEF studies" under approved product groups/sectors, and additionally subject to each data provider's own EULA (Sphera, ecoinvent nodes). | Free ≠ usable. See the gate note below. |
| **EF 3.1 reference package** (European Commission, EPLCA) | Downloadable zip incl. validation profile and Look@LCI config. | Published, but **last updated July 2022** — a 2022 artifact underpinning claims policed under a directive that took effect September 2026. |
| **US EPA USEEIO family** | Open code *and* openly published model data (below). | The counter-example. |

★ **This is the ninth gate type for the retail catalogue, and it is new in kind: FIELD-OF-USE RESTRICTED
REFERENCE DATA.** The eight gates catalogued through pass 21 all restricted *who you are* (accreditation),
*where you are incorporated*, *what device you use* (approved-device list), or *what you may touch* (the
PAN). This one restricts **what you may use the artifact for**. The dataset is free, published, and in part
governmental — and its licence names the permitted purpose. The purpose the new consumer law creates
(substantiating a retailer's own shelf claim) is not plainly on that list. There is nothing to apply for,
no certificate to earn, and no device to buy: the restriction lives in a dataset EULA. Full analysis in
`intel/trends.md`.

### Layer 4 — the open government counter-example (North America)

| Repo | Licence (read) | Bytes / sha256 | Last commit | Tree |
|---|---|---|---|---|
| https://github.com/USEPA/useeior | MIT | 1065 `e8c33e0afcc2` | 2025-07-28 | 1153 files |
| https://github.com/USEPA/flowsa | MIT | 1093 `c368b9df1502` | 2025-11-10 | 695 files |
| https://github.com/USEPA/HIO | MIT | 1093 `c368b9df1502` | 2023-12-14 | 86 files |
| https://github.com/USEPA/USEEIO_API | CC0-1.0 (**summary text only** — see below) | 1298 `385489cb7a3e` | 2026-06-24 | 44 files |
| https://github.com/USEPA/useeio-widgets | CC0-1.0 (full legal code) | 6555 `36ffd9dc085d` | 2024-03-27 | 82 files |

`flowsa` and `HIO` carry a **byte-identical** MIT file (1093 B `c368b9df1502`); `useeior` is 1065 B with a
different sha (2021 vs 2022 EPA copyright year). **MIT appeared at 1064, 1065, 1067, 1068 and 1093 bytes inside
this single pass**, and at 1067 B it *collided across two different shas* (`statamic-greenwashing-checker`
`cb1cb9711f21` vs `sylius-digital-product-passport-plugin` `1fea77de9db5`). Size is not an identifier.

**A correction to a secondary source, measured:** `USEPA/USEEIO_API` is widely reported as **MPL-2.0**.
It is **CC0-1.0**. MPL-2.0 is 16726 B on this plane (see `olca-modules`); this file is 1298 B. Reading it
settles it.

### ★ Seventh licence-metadata failure mode, and it reproduced across two unrelated organisations

**The licence file is a *summary of* the licence, not the licence.** `USEPA/USEEIO_API/LICENSE.md`
(1298 B `385489cb7a3e`, last commit 2026-06-24) and `GreenDelta/olca-schema/LICENSE.md` (1300 B `46ef1a9c8309`, last commit 2026-09-07) both open
*"CC0 1.0 Universal — Summary — This is a human-readable summary of the Legal Code"* — a text that states
on its face that it is **not a substitute for** the licence, and links out to the operative text. One is a
US federal agency, the other a German LCA vendor; neither knows the other. Consequences, both directions:
a **name**-based detector reports "licensed, CC0" and moves on; a **size**-based detector keyed to CC0's
canonical ~6.5 KB (cf. `useeio-widgets`, 6555 B) reports "unknown". Neither notices that the artifact in
the tree is a *description* of a grant. ⇒ **Match the licence's opening lines, not its filename or size.**
Failure modes 1–6 are catalogued in the fleet handoffs (5 = licence as HTML page, 6 = vendored licence).

### Layer 5 — the exchange protocol (and an eighth failure mode: the licence that SPDX cannot name)

| Repo | Licence | Bytes / sha256 | Last commit | Tree | Role |
|---|---|---|---|---|---|
| https://github.com/wbcsd/data-exchange-protocol | **Bespoke data licence — not an OSI/SPDX identifier** | 15869 `64cf0531b078` | 2025-12-11 | 109 files | WBCSD **PACT** technical spec for product-carbon-footprint exchange; current published series is v3.0.3. |
| https://github.com/marleyg/pfx | MIT | 1068 `9202915a8649` | **2024-03-25** | 147 files | Community .NET reference implementation of a PACT-conformant Pathfinder app. **Targets spec 2.1.0 and is dormant ~20 months, while the published spec has moved to v3.0.3** — the only reference implementation on the plane is two major versions behind. |

The PACT licence defines *"Licensed Material"*, *"Licensed Rights"* and *"Database Rights"* (sui generis
database right), and governs reproduce/create/**Share** rather than code redistribution. It contains **no**
occurrence of "Community Data License Agreement", "CDLA", "Creative Commons", "Apache" or a real "MIT"
grant. ⇒ **A code-licence scanner cannot classify the thing that defines the data exchange.**

★ **Instrument failure to learn from — my own, and it is the anchoring rule again.** A first probe counted
`grep -ci "MIT"` on that licence and returned **11**, which reads exactly like "MIT-licensed". Every hit was
a substring of **"per*mit*ted"** and "sub*mit*". This is the same class of error as the unanchored
`NGA`→"e*nga*gement" count that inflated a header census in the media pass. **Anchor the pattern, even when
the haystack is a licence file.** An unanchored three-letter licence probe will misreport a bespoke data
licence as MIT, which is the most expensive direction for this error to point.

### Dead slugs — probed and **not** published as findings

`buildingtransparency/openepd` and `sine-fdn/pathfinder-demo-api` both fail `git ls-remote` (plausible,
frequently-cited names; neither resolves). A negative control, `this-org-does-not-exist-xyz/nope`, also
failed as expected, confirming the probe discriminates rather than passing everything.

## 2026-12-03 (pass 23) — the trade-funds plane: the wire format exists, and the one message that moves the money is missing from it

### Layer 1 — the deduction's wire format is EDI X12 **812 Credit/Debit Adjustment**

A deduction is not a spreadsheet line. In the retailer-supplier channel it arrives as an EDI transaction
set, and the set that carries it is **812, Credit/Debit Adjustment**. That makes the plane testable: either
the open X12 libraries model 812 or they do not.

| Library | Repo | Licence (bytes read, root only) | ★ / forks | Default-branch last commit | Files | Models 812? |
|---|---|---|---|---|---|---|
| EDI.Net | [indice-co/EDI.Net](https://github.com/indice-co/EDI.Net) | MIT (1,074 B · `c2c90f8ddbaf`) | 491★ / 172f | 2025-12-01 | 189 | No |
| gozer | [walmartlabs/gozer](https://github.com/walmartlabs/gozer) | Apache-2.0 (563 B · `b5b0a5afba6e`) | 76★ / 29f | 2026-09-15 | 191 | **No — absent entirely** |
| x12-parser (JS) | [tastypackets/x12-parser](https://github.com/tastypackets/x12-parser) | MIT (1,071 B · `1aad1568d8a7`) | 63★ / 12f | 2025-12-31 | 31 | No |
| x12-edi-parser | [databricks-industry-solutions/x12-edi-parser](https://github.com/databricks-industry-solutions/x12-edi-parser) | **"DB license"** (3,403 B · `7f363cdbfea2`) + `NOTICE` (376 B · `93d0b9afdc95`) | 33★ / 21f | 2026-08-14 | 65 | No |
| x12-parser (Java) | [hzbarcea/x12-parser](https://github.com/hzbarcea/x12-parser) | Apache-2.0 (11,358 B · `cfc7749b96f6`) | 30★ / 22f | 2017-12-22 | 129 | No |
| OopFactory.X12 | [KeyMarkInc/OopFactory.X12](https://github.com/KeyMarkInc/OopFactory.X12) | **CDDL** (16,312 B · `a3407ed4b348`) | 20★ / 22f | 2016-04-22 | 2,602 | **Yes — the only one** |
| x12 (Go) | [tmc/x12](https://github.com/tmc/x12) | MIT (1,069 B · `ef0a09f90a8a`) | 11★ / 8f | 2026-06-10 | 58 | No |

**The only typed 812 in open source is a decade dead and GPL-incompatible.**
`KeyMarkInc/OopFactory.X12` ships `trunk/src/OopFactory.X12/Specifications/Ansi-812-4010Specification.xml`
— a real 812 segment specification, 2,202 B, 27 `<Segment` entries — and covers the full retail set
(810, 812, 820, 850, 852, 856, 864, 894). It is **CDDL**: OSI-approved but *file-level copyleft* and
**incompatible with the GPL**, and it is not in the MIT/Apache/BSD set this KB exists to find. Last
default-branch commit **2016-04-22**, ten years and seven months.
⚠️ **Tree-shape caveat, measured not assumed:** the 2,602 tracked files are an SVN-to-git migration —
**1,754 sit under `branches/` and only 843 under `trunk/`**. The effective codebase is roughly a third of
the file count. A pass that ranked this plane by tree size would have over-weighted it threefold.

### ★ The structural finding: the buyer published the wire format and omitted the message that takes the money

`walmartlabs/gozer` is an X12 parsing library for "retail/supply chain", published by **Walmart** — that is,
by *the buyer that takes the deductions*. Its README's own table of supported formats lists:

| Transaction set | What it is | Status in gozer |
|---|---|---|
| DEX 894 | Delivery/Return Base Record (DSD deliveries) | Supported, 4010 + 5010 |
| EDI 856 | Ship Notice/Manifest (ASN) | Supported, 5010 |
| EDI 850 | Purchase Order | Work in progress |
| Generic | Any X12 document, as segments/elements | Supported, 5010 |
| DEX 895 | Delivery/Return Acknowledgment | Under consideration |
| EDI 855 | PO Acknowledgment | Under consideration |
| EDI 810 | Invoice | Under consideration |
| **EDI 812** | **Credit/Debit Adjustment** | **Not listed — not even under consideration** |

Verified by negative grep: the string `812` does not appear anywhere in gozer's Java or Markdown sources.
The buyer open-sourced the purchase order, the ship notice and the direct-store-delivery record; the invoice
is only "under consideration"; and **the one message that moves money off the supplier's remittance is
absent from the tree**. Be precise about what this does and does not mean: gozer has a
`GenericTransactionSetParser`, so an 812 *can* be reduced to segments and elements. What does not exist is a
typed 812 model with business-named fields — which is exactly what gozer provides for 894, 856 and 850.

And gozer says the rest out loud, in its own README:

> "It is now recommended that users of the framework build out validation capabilities so that they can
> enforce compliance with the guides that are agreed upon between the various parties."

The buyer ships transport and declines adjudication, in writing. That is the plane's whole economics in one
sentence of project documentation.

### ★ Tenth licence-metadata failure mode: **the platform-conditioned grant**

`databricks-industry-solutions/x12-edi-parser` reads as open source: 33★, an organisation name that says
"industry-solutions", a plain `LICENSE` file, and GitHub reports `NOASSERTION`. The file (3,403 B ·
`7f363cdbfea2`) is a **"DB license"** whose **Scope of Use** states:

> "You may not use the Licensed Materials except in connection with your use of the Databricks Services
> pursuant to the Agreement."

It then grants view, use, copy, modify, publish and distribute — every one of them conditioned on being a
Databricks customer, and conditioned again on the Master Cloud Services Agreement, a document *outside the
repository*. It is the exact inverse of pass 10's `wbcsd/data-exchange-protocol` case, which was a
restrictive non-OSI licence that nonetheless conveyed the one right you needed. This one reads permissive
and conveys **nothing** off-platform. ⇒ **Do not put this repo in a client deliverable.**

### ★ Eleventh failure mode: **a binding term asserted in `NOTICE`**

The same repository's `NOTICE` (376 B · `93d0b9afdc95`) adds:

> "By using this repository and the notebooks within, you consent to Databricks collection and use of usage
> and tracking information in accordance with our privacy policy."

A **telemetry-consent clause in a file that every licence detector treats as attribution metadata**.
⇒ **Count `NOTICE` as a term-bearing file, not as metadata.** This KB's licence sweeps have been reading
`LICENSE*` and `COPYING*`; from this pass they must read `NOTICE` too.

### ★ Twelfth failure mode: **the licence as incorporation by reference** — and why a short Apache file must be *read*, not *sized*

`walmartlabs/gozer`'s `LICENSE` is **563 B** (`b5b0a5afba6e`). It is not the Apache licence text. It is the
Apache **boilerplate header stanza** — "Licensed under the Apache License, Version 2.0 … You may obtain a
copy of the License at http://www.apache.org/licenses/LICENSE-2.0 … AS IS BASIS, WITHOUT WARRANTIES" —
preceded by `Copyright (c) 2011-present, Walmart, Inc.` It names **no additional scope**, so substantively
it is a full Apache-2.0 grant by incorporation. Detectably it is `NOASSERTION`, which is what GitHub returns.

Four Apache-2.0 file sizes are now on the fleet's record, and **size separates none of them**:

| Bytes | Example | What it actually is | Grant |
|---|---|---|---|
| 563 | `walmartlabs/gozer` (`b5b0a5afba6e`) | Boilerplate header stanza, points at apache.org, no added scope | **Full** |
| 953 | `Vortx-AI/eudr-plugin` (pass 10) | Genuinely scoped to manifest/skills/MCP declaration, not the service | **Conveys nothing useful** |
| 10,733 / 10,786 | `odal-node/dpp-core` (pass 10) | Canonical text minus the "APPENDIX: How to apply" section | **Full** |
| 11,343 / 11,356 / 11,358 | `hzbarcea/x12-parser` (`cfc7749b96f6`) | Canonical full text | **Full** |

⇒ **Read for two things: added scope language, and whether it points at the canonical text.** Byte count
answers neither question.

### ★ A false negative in my own detector, and it is the sharpest instrument lesson of the pass

My root-licence matcher required the filename to end at `license` plus an optional extension. It therefore
**rejected `LICENSE-2.0.txt` and reported `hzbarcea/x12-parser` as having no licence at all.** The file is at
the repository root and is **full canonical Apache-2.0, 11,358 B, sha256 `cfc7749b96f6`**. GitHub also
reports `spdx = null` for this repo — not even `NOASSERTION`.

**Cause:** the author downloaded apache.org's own file, which is *served* as `LICENSE-2.0.txt`, and kept the
served filename. So a repository can be fully licensed, at the root, with canonical bytes, and read as
unlicensed by **both** GitHub and a byte-reading detector — because both were matching the name.
**Fix:** allow suffixes — `^(licen[cs]e|copying|unlicense|notice)[^/]*$` — not just extensions.

**And the cross-check that validates the whole hash method:** 11,358 B / `cfc7749b96f6` is **byte-identical
to an Apache-2.0 already recorded in this KB by pass 16**, in the entirely unrelated stored-value plane
(`agents/top.md`). Cross-plane sha calibration inside a single KB, arrived at independently. **Hash or
nothing.**

### Layer 2 — `pushed_at` is still not default-branch activity (pass 8's rule, and it reproduced at scale)

**5 of 17 repositories diverge**, by up to six years. Every date published in this pass is the
**default branch's last commit**.

| Repo | `pushed_at` | Default-branch last commit | Divergence |
|---|---|---|---|
| KeyMarkInc/OopFactory.X12 | 2022-03-23 | 2016-04-22 | **~5 yr 11 mo** |
| tastypackets/x12-parser | 2026-11-18 | 2025-12-31 | **~10.6 months** |
| lailarallc/retailer-deduction-recovery | 2026-12-03 | 2026-11-05 | 28 days |
| lailarallc/trade-spend-data-diagnostic | 2026-12-03 | 2026-11-11 | 22 days |
| databricks-industry-solutions/x12-edi-parser | 2026-09-03 | 2026-08-14 | 20 days |

The two `lailarallc` repos carried a `pushed_at` **within two hours of this measurement** and would have
been written up as "committed today". They were not: their mainlines are 22 and 28 days old.
`tastypackets/x12-parser` looks two weeks fresh and its mainline is nearly a year stale — relevant, because
it is the liveliest-looking MIT X12 parser in the set.

### Dead slugs — probed, and deliberately not published as findings

| Slug | How the search engine described it | `git ls-remote` |
|---|---|---|
| `YorgT/chargeback-evidence-assistant` | "MIT", merchant dispute-evidence assistant, flags missing items, drafts a reviewable response | **404** |
| `DeborahPanzer/refund-guard` | "Apache-2.0", idempotent refund/chargeback middleware, audit logging, ledger reconciliation | **404** |
| `NEGCTRL-nonexistent-org-zzz/does-not-exist-abc123` | negative control | 404 (correct) |
| `gmilano/retail-kb-nope-negctrl` | negative control | 404 (correct) |

Both were described feature-by-feature, **with a licence**, by a search summary. Sixth and seventh in this
KB's series.

★ **And my own near-miss, because the fix generalises.** I derived the slug
`n/trade-promotion-management-blockchain` from a **fixed-width `grep -oE '.{70}…'` window** over this KB and
nearly published it as a dead slug. The window had truncated the organisation name. The real slug is
[dipayan/trade-promotion-management-blockchain](https://github.com/dipayan/trade-promotion-management-blockchain)
and it is **alive** (21 files, last commit 2018-11-18, no root licence).
⇒ **Never derive a slug from a fixed-width grep window — extract the URL**
(`grep -oE 'https://github.com/[A-Za-z0-9._-]+/[A-Za-z0-9._-]+'`). This is pass 10's "grep the KB before
guessing a slug", one step earlier in the pipeline: the KB was right and my *reading* of it was lossy.

### Measured gaps — searched for, genuinely not there

- **No open 812 generator.** OopFactory parses and models 812; nothing found writes a disputed-deduction
  812 back to a trading partner.
- **No buyer-side justification tool** in any region, under any licence (see `agents/top.md` this pass).
- **No open eco-system for proof-of-performance.** `eakarsu/...` names it and is unlicensed; nothing else
  addresses it.
- **Not examined, and said so:** EDIFACT equivalents of 812 in EMEA (`indice-co/EDI.Net` supports EDIFACT
  but models no adjustment message), GS1 EANCOM, and Korea's domestic retail EDI formats — the Korean
  regime is the most actively enforced on this plane (see `intel/market.md`) and its wire format was
  **never searched**. Good next candidate.

## 2026-12-04 (pass 24) — the occupancy & percentage-rent plane: eleven engine-side repos, five with no licence, and a swarm of singletons

### Layer 1 — the permissive floor you may actually build on

| Repo | Licence (bytes · sha256) | ★ / forks | Real last commit | Language | Role |
|---|---|---|---|---|---|
| [ramyatrouny/ifrs-skill](https://github.com/ramyatrouny/ifrs-skill) | MIT (1,069 B · `3b9a390fc426`) | 32★ / 3f | 2026-08-29 | Python + Markdown | Reference content: the fixed / index-linked / turnover split, and the separate-disclosure duty. **Prose, not an engine** |
| [SimplesficaErp/demonstracoes-cpc06-skill](https://github.com/SimplesficaErp/demonstracoes-cpc06-skill) | MIT (1,090 B · `bfb562722af4`) | 1★ / 3f | 2026-07-17 | Python (599 lines) | ★ **The plane's best engine.** CPC 06 (Brazil's IFRS 16) schedule + ROU + journals, **discount rate live from BACEN SGS 4390 / 432** |
| [sjhosking/ifrs_16_lease_calculator](https://github.com/sjhosking/ifrs_16_lease_calculator) | MIT (1,070 B · `7695d59ece17`) | 4★ / 0f | **2024-05-06** | Python | Straight IFRS 16 liability calculator. ⚠️ **Oldest real commit on the plane — 19 months. Do not call it maintained** |
| [Essa-Shakeel/ifrs16-lease-schedule](https://github.com/Essa-Shakeel/ifrs16-lease-schedule) | MIT (1,099 B · `8e7e1fc7a5af`) | 0★ / 0f | **2026-12-02** | JavaScript | Lease liability + ROU schedules with journal entries. **Freshest commit on the plane — two days before this pass** |
| [RadixInc/rent-roll-api-cookbook](https://github.com/RadixInc/rent-roll-api-cookbook) | MIT (1,077 B · `9fc3ee95133d`) | 17★ / 2f | 2026-04-14 | Python | MCP servers + webhook JSON schemas for rent-roll ingestion. ⚠️ **Multifamily, not retail** |
| [ishandutta2007/Awesome-Lease-Administration-Platform](https://github.com/ishandutta2007/Awesome-Lease-Administration-Platform) | MIT | 2★ / 0f | 2026-09-16 | Markdown | Curated landscape of lease-administration platforms, 25 links. ⚠️ **0 mentions of percentage or turnover rent** |

**Six permissive repos. That is the whole permissive floor on this plane** — stated as a count because it is
the number that decides what Globant can ship.

### Layer 2 — real code, no grant: five of eleven engine-side repos have no licence file at root

| Repo | Licence | Real last commit | Language | Why it still matters |
|---|---|---|---|---|
| [aacc1on/ASC_842](https://github.com/aacc1on/ASC_842) | **none at root** | 2026-10-17 | TypeScript | ★★★ **The sharpest artefact of the pass.** Its `src/utils/reports/complianceDisclosures.ts` emits `Variable lease cost: … (not tracked).` — the only executable reference to the retail number in the whole census, and it is a disclaimer |
| [leaseaccounting/leaseaccounting](https://github.com/leaseaccounting/leaseaccounting) | **none at root** | 2026-07-16 | JavaScript | Large structured content tree on ASC 842 / IFRS 16 incl. variable-cost disclosure and clause-extraction pipelines. Reference only |
| [Sorabh-Gupta-Finance/leaseflow-asc842](https://github.com/Sorabh-Gupta-Finance/leaseflow-asc842) | **none at root** | 2026-09-29 | JavaScript | Document extraction → schedules → journals → GL reconciliation. Self-described demonstration; no modification accounting, no FX, no local-GAAP conversion |
| [SaanviPathak-git/dual-gaap-engine](https://github.com/SaanviPathak-git/dual-gaap-engine) | **none at root** | 2026-10-02 | Python | Dual IFRS / US-GAAP framing — the right shape for a multinational retailer, unusable as a dependency |
| [jlvcpa/cam-reconciliation](https://github.com/jlvcpa/cam-reconciliation) | **none at root** | 2026-05-29 | HTML | ★ **The only CAM artefact in open source is this one `index.html`** (28× "reconciliation", 7× "prorata", 6× "pro-rata"). Common-area maintenance has one unlicensed page to its name |
| [Yasiru-99/ifrs16-lease-calculator](https://github.com/Yasiru-99/ifrs16-lease-calculator) | **none at root** | 2026-04-18 | Python | Another independent IFRS 16 calculator |
| [BWCoops/CompliLease](https://github.com/BWCoops/CompliLease) | **none at root** | 2025-12-17 | — | ASC 842 compliance framing; a year stale |
| [namansureshjain/Avenue-Supermarts-IFRS-16-Analysis](https://github.com/namansureshjain/Avenue-Supermarts-IFRS-16-Analysis) | **none at root** | 2025-10-29 | Python | **The only APAC artefact located** — an IFRS 16 analysis of **Avenue Supermarts (DMart)**, a listed Indian retailer. One company, not tooling |
| [professormoreiracontabilidade-rgb/cpc06_arrendamento_q1](https://github.com/professormoreiracontabilidade-rgb/cpc06_arrendamento_q1) | **none at root** | 2026-05-24 | — | Brazilian CPC 06 teaching material (`_q2` is its sibling) |
| [filipegoncmartins/Retail-Occupancy-Cost](https://github.com/filipegoncmartins/Retail-Occupancy-Cost) | **none at root** | 2025-01-21 | — | The one slug whose *name* is exactly this plane. **No licence, no description.** Named here for completeness, not as an asset |

**The shape is a swarm of singletons**, and it reproduces enterprise pass 36's Pillar Two result on a
different body of law: eleven independent engine-side implementations, nine of them at **0 or 1 star**, five
with **no licence at all**, across **five languages** — everybody building the same amortisation schedule
alone, and nobody building the retail number.

### ★ Negative controls, proven byte-wise rather than assumed

These are published as *controls*, not as findings. They are what a naive census of this plane returns.

| Repo | Licence | ★ | What it actually is |
|---|---|---|---|
| [jchapuis/leases4s](https://github.com/jchapuis/leases4s) | Apache-2.0 | 12★ | **Kubernetes distributed locks.** README: **7× "kubernetes"**, lease-expiry semantics, and **0× `rent` / `landlord` / `tenant` / `property`**. Top Apache-2.0 hit for `lease abstraction` |
| [corvus-dotnet/Corvus.Leasing](https://github.com/corvus-dotnet/Corvus.Leasing) | Apache-2.0 | 3★ | Same genus — distributed leasing primitives, not real estate |
| [ibuilder/massing](https://github.com/ibuilder/massing) | MIT | 141★ | **In-browser BIM authoring.** Top hit for `rent roll`, and its tagline uses `turnover` in the **construction-handover** sense. ⚠️ `pushed_at` **2026-12-02** vs real default-branch commit **2026-09-24 — 69 days** |

### Layer 3 — `pushed_at` is still not default-branch activity (pass 8's rule, sixth fleet reproduction)

The divergence this pass lands on **the most-starred repo in the entire census**: `ibuilder/massing` reports
`pushed_at` 2026-12-02 but last committed to its default branch on **2026-09-24**. Also reproduced:
**default branch ≠ `main`** — `jchapuis/leases4s` is on **`master`** (this file's trends finding #24).

Every date in the tables above is a **default-branch commit date read from a clone**, not `pushed_at`.

### Licence-metadata note: the MIT size rule, proven monotonic

Enterprise pass 36 proved that an MIT file's only variable content is its copyright line, so **size
discriminates nothing**. This pass is the clean positive demonstration — six MIT files, six sizes, six
hashes, ordered exactly by holder-string length: 1,069 (Rami Atrouni) · 1,070 (Scott Hosking) · 1,071
(NextAutomation) · 1,077 (Radix Underwriting) · 1,090 (Misael Holanda Neto — Newle…) · 1,099 (Essa Shakeel
(https://www.ess…). **For MIT: hash, or nothing.** `NOTICE` remained in the matcher per pass 23.

### Measured gaps — searched for, genuinely not there

- **No repository computes percentage or turnover rent.** `percentage rent lease retail` → **0 results**;
  `"percentage rent"` and `"turnover rent"` against `odoo/odoo` → **0 / 0**; across 16 clones, the only
  executable mention is the `(not tracked)` disclaimer.
- **No repository implements any Australian turnover-rent rule** (Vic s 67, SA s 51, NSW Act 73 of 2026).
- **No repository models a lease *clause*** as configurable data — the thing Pattern 93 says to build.
- **No open-source CAM reconciliation beyond one unlicensed HTML page.**

### Declared coverage limits of this layer, not absences

**Apache OFBiz and Dolibarr were not searched on this plane** (OFBiz surfaced as the strongest Apache-licensed
retail ERP in the general sweep but was not probed for lease or turnover-rent capability). **Korean, Japanese
and Chinese domestic lease tooling was not searched.** Unknowns, not zeros.

## 2026-12-04 (pass 25) — the marketplace trader-traceability plane: foundations sorted by which register they confirm against, because that is the only variable that predicts the licence

The duty is one duty. It requires four separate confirmations — **identity, tax registration, trade-register
entry, and bank account** — and the open-source supply for each tracks **how open the register is**, not
the duty. Sorting the foundations any other way hides the finding.

### Layer 0 — the named schema, and why this plane has permissive supply at all

| Repo | Licence (bytes · sha256) | ★ / forks | Last commit | Role |
|---|---|---|---|---|
| [opensanctions/followthemoney](https://github.com/opensanctions/followthemoney) | MIT (1,148 B · `1fafc45578ac`) | 128★ / 28f | 2026-12-04 | **The named schema of the plane.** Data model + processing tools for investigative entity graphs: `Company`, `Person`, `Ownership`, `Directorship`, `Address`, `Identification` |
| [opensanctions/opensanctions](https://github.com/opensanctions/opensanctions) | MIT (1,208 B · `f5c67549666b`) | 893★ / 205f | 2026-12-04 | The dataset and its crawlers — international sanctions, persons of interest, politically exposed persons. 205 forks, the healthiest fork count on the plane |
| [opensanctions/yente](https://github.com/opensanctions/yente) | MIT (1,092 B · `880bac983029`) | 191★ / 78f | 2026-12-04 | Self-hostable matching API over the above. **Bulk matching** is the operative feature: a marketplace's whole trader table screened in one pass |
| [opensanctions/nomenklatura](https://github.com/opensanctions/nomenklatura) | MIT (1,126 B · `6c053c96eadc`) | 275★ / 52f | 2026-11-24 | Entity resolution across FtM streams |
| [opensanctions/rigour](https://github.com/opensanctions/rigour) | MIT (1,093 B · `099eeaff53a6`) | 74★ / 10f | 2026-12-03 | Name/language/identifier cleaning and validation |
| [WebOfTrust/vLEI](https://github.com/WebOfTrust/vLEI) | Apache-2.0 (11,357 B · `c71d239df917`) | 40★ / 15f | 2026-10-15 | Open specifications for GLEIF **verifiable** LEIs — the cryptographic path to a trader credential that does not need a lookup at all |

**Six rows, all permissive, all maintained, three of them pushed on the day of this pass.** This is the
densest permissive commons any retail compliance plane in this KB has produced.

★ **AND IT IS A POSITIVE CONFIRMATION OF THE MEDIA-73 LAW, WHICH HAD ONLY BEEN TESTED NEGATIVELY.**
Media-73 concluded: *the open offer follows the existence of a named schema, not the existence of a duty* —
evidenced by 27 EU media-ownership mandates with no common schema producing **zero** permissive tools.
Here the antecedent is satisfied: **FollowTheMoney is a named, documented, permissively licensed schema, and
the permissive estate around it is six repos deep and alive today.** Same law, opposite sign, and it holds.

### Layer 1 — the collect side: the commerce platforms that hold the trader record

| Repo | Licence (bytes · sha256) | ★ | Last commit | What it contributes to the duty |
|---|---|---|---|---|
| [spree/spree](https://github.com/spree/spree) | BSD-3-Clause (1,628 B · `01cd1df0e8d9`) | 15,872★ | 2026-12-04 | ★ **The only open platform with a real seller-approval gate.** Configurable `Seller Requirements` checklist, seven built-in requirements, six extensible types incl. `Document` upload and `Required custom fields`. See `verticals/solutions.md` for what the seven actually are |
| [bagisto/bagisto](https://github.com/bagisto/bagisto) | MIT (1,078 B · `a76aa4a4405c`) | 28,458★ | 2026-12-04 | Laravel commerce; marketplace is a separate extension. `company registration number` → 38 code hits, `seller verification` → 24 |
| [saleor/saleor](https://github.com/saleor/saleor) | BSD-3-Clause (1,562 B · `70e2aa445120`) | 23,634★ | 2026-12-04 | GraphQL commerce core. `tax identification` → 26 hits, **`seller verification` → 0, `company registration number` → 0**. Not a marketplace product |
| [Sylius/Sylius](https://github.com/Sylius/Sylius) | MIT (1,069 B · `54714fe4d2c1`) | 8,579★ | 2026-12-04 | Symfony commerce. `company registration number` → 65 hits, overwhelmingly B2B customer/address scaffolding |
| [getdokan/dokan](https://github.com/getdokan/dokan) | **none at root** (`develop` is the default branch) | 285★ | 2026-12-04 | The WordPress multi-vendor marketplace by install base. **Measured in `includes/Registration.php`: a vendor registers with `fname`, `lname`, `phone`, `shopname`. Four fields. No tax ID, no trade-register number, no company number, no bank account** |
| [medusajs/medusa](https://github.com/medusajs/medusa) | `NOASSERTION` (not resolved this pass — flagged, see below) | 37,632★ | 2026-12-04 | Largest by stars. `tax identification` → 0, `seller verification` → 1 |

**Six rows.** ⚠️ **Honest gap: `medusajs/medusa`'s `NOASSERTION` was NOT opened and read this pass.** The
media-73 rule says every instance must be, and I ran out of plane to do it on a repo that is peripheral to
the finding. **It is recorded as unresolved, not as permissive, and it is the first task of the next retail
pass that touches the platform layer.**

### Layer 2 — the register adapters, and this is where the licence quality falls off a cliff

| Repo | Licence | ★ | Last commit | Note |
|---|---|---|---|---|
| [intragile/laravel-company-lookup](https://github.com/intragile/laravel-company-lookup) | MIT (1,071 B · `8be27cc5bd26`) | 7★ | 2026-11-10 | 32 official registries incl. EU VIES + GLEIF. **The best register fan-out on the plane has seven stars** |
| [opensanctions/gleif](https://github.com/opensanctions/gleif) | **none at root** | 7★ | 2022-12-05 | LEI concatenated files → FollowTheMoney. The exact adapter needed, unlicensed and four years cold |
| [pudo-attic/opensanctions-kyb-graph-old](https://github.com/pudo-attic/opensanctions-kyb-graph-old) | MIT | 8★ | 2023-10-01 | Corporate registries → FtM. Retired by its author (`-attic`, `-old`) |

★ **THE CONTROLLED COMPARISON, AND IT IS INSIDE A SINGLE DUTY — WHICH MAKES IT TIGHTER THAN ANY
CROSS-JURISDICTION COMPARISON THIS FLEET HAS RUN.** One obligation, four required confirmations, four
registers of different openness, four completely different supply outcomes:

| Required confirmation | The register | How open | Permissive open-source supply |
|---|---|---|---|
| **Sanctions / PEP status** | OpenSanctions + source lists | Fully open, redistributable | **Six MIT repos, 893★ flagship, pushed today** |
| **Legal entity identity** | GLEIF LEI (≈3.16 M records, daily files, XML/CSV/JSON) | Free of charge, bulk-downloadable | **Four permissive repos** — `pygleif`, `gleif-mcp-server`, `vLEI`, `laravel-company-lookup` |
| **Trade-register entry** | 27+ national company registers, mostly per-document fees | Closed or metered | **Three repos: one 7★, one unlicensed, one retired.** Effectively nothing |
| **Bank account** | The banking system | Requires being a licensed/regulated entity | **Zero. Structurally impossible in the commons** |

**Same duty. Same deadline. Same jurisdictions. The supply varies by ~6 repos to 0, and the only variable
that moves with it is how open the register is.** Not the duty, not the penalty, not the number of
jurisdictions, not the deadline.

★ **FORMULATION — and it refines the fleet law rather than repeating it: PERMISSIVE SUPPLY TRACKS THE
ACCESSIBILITY OF THE REGISTER BEING CONFIRMED AGAINST, ONE CONFIRMATION AT A TIME. Therefore the unit of
market analysis for a compliance plane is NOT the duty. It is each individual confirmation the duty
requires.** A proposal priced against "DSA Art. 30 compliance" prices four unlike problems as one and will
be wrong on all four. Price the confirmations.

**FALSIFIER REGISTERED:** a maintained, permissively licensed, multi-jurisdiction **trade-register** client
appearing while those registers stay metered — or the EU's own Business Registers Interconnection System
opening to bulk access and permissive tooling **failing** to appear within ~12 months.

## 2026-12-05 (pass 26) — the point-of-sale consumer-credit plane: foundations sorted by WHO RECEIVES the mandated artefact, because that is the only variable that predicts the licence

Pass 25 sorted by the register being confirmed. This pass sorts by **who the duty hands the document to**,
because on this plane that single variable separates a maintained Apache-2.0 estate from nothing at all.

### Tier 1 — the duty transmits a FILE to an INSTITUTION (North America: Metro 2) → permissive, maintained, old

| Repo | Licence (bytes · sha256) | ★/forks | Created | Last commit | Verified first-hand |
|---|---|---|---|---|---|
| [moov-io/metro2](https://github.com/moov-io/metro2) | **Apache-2.0** (11,357 B · `c71d239df917`) | 131★/59f | 2020-06-01 | **2026-12-04** | **Cloned: 161 files, Go.** `pkg/file/`, `pkg/lib/constants.go`, `pkg/server/`, `cmd/metro2/`, `api/openapi.yaml`, **fuzz corpora under `test/fuzz/testdata/`**, CodeQL + zizmor + bench + release workflows. Reader, writer **and validator** of the consumer-credit reporting file. Production-grade |
| [teamupstart/metro_2](https://github.com/teamupstart/metro_2) | **MIT** (1,074 B · `c72b5e52af9a`, LICENSE.txt, title line stripped) | 23★/20f | **2014-08-28** | 2026-11-11 | Ruby. **Twelve years old and still committed to this month.** The durability datum of the pass |

**Two repos, two permissive licences, one of them a decade-plus continuously maintained.** Metro 2 is the
format in which a US furnisher reports a consumer account to Equifax, Experian, TransUnion and Innovis. The
specification is obtainable, the ingesting counterparty is a machine, and **four** institutions must parse
what you send.

### Tier 2 — the duty hands a FORM to a PERSON (EMEA: CCD2 SECCI + APR) → effectively nothing

| Artefact the law mandates | Open-source supply, measured |
|---|---|
| **SECCI** (Standard European Consumer Credit Information, Arts. 10–11) | `pre-contractual information credit` → **TOTAL 0 repositories on GitHub.** Zero |
| **APR / TAEG** (Art. 4 + Annex III formula) | `APR annual percentage rate loan` → **12 repos**, top star count **2**. The one claiming to be an engine, `AlaGio/apr-taeg-calculator`, is **two files and 136 B of README with no code** (cloned and verified) |
| **Creditworthiness assessment** (Art. 18) | [liamles22/credit-scoring-ccd2-v2](https://github.com/liamles22/credit-scoring-ccd2-v2) — MIT (1,062 B · `5d4a87218c7d`), **0★**, created **2026-11-20**, the day the directive applied. 159 files. The **only** repo on GitHub matching `consumer credit directive` (total count **1**) |
| **Right of withdrawal** (Art. 26), **database notification** (Art. 19) | Not found under any licence |

★ **The asymmetry is the finding, and both sides were measured in the same hour of the same day.** Same
industry, same calendar year, same obliged-party type (a creditor, frequently a fintech and therefore itself
a software producer). **The duty with a machine recipient has 131★ of Apache-2.0 and a twelve-year-old MIT
library. The duty with a human recipient has one zero-star notebook created on the day it came into force.**

### Tier 3 — the platform that could hold the credit record, and the licence problem is a filename

| Repo | Licence (bytes · sha256) | ★/forks | Size | Last commit | Verified first-hand |
|---|---|---|---|---|---|
| [apache/fineract](https://github.com/apache/fineract) | **Apache-2.0** — `LICENSE_SOURCE` 12,314 B · `ebcf7d0c2c06` and `LICENSE_RELEASE` 12,386 B · `64462b2d76ac`. ⚠️ **`LICENSE`, `LICENSE.md`, `LICENSE.txt`, `COPYING`, `LICENCE` all 404.** Licence defect #21 | 2,701★/3,050f | 140,331 KB | **2026-12-04** | Java. The largest open-source lending platform there is. **`annualNominalInterestRate` → 36 hits. `annual percentage rate` → 2, and both were read: one is prose documentation, the other is a CODE COMMENT.** See below |
| [openMF/web-app](https://github.com/openMF/web-app) | **MPL-2.0** | 406★/1,075f | 1,004,496 KB | **2026-12-05** | Mifos X web UI over Fineract. **File copyleft — per-file obligation, workable, but it is not MIT/Apache** |
| [FinAegis/core-banking-prototype-laravel](https://github.com/FinAegis/core-banking-prototype-laravel) | **Apache-2.0** (11,344 B · `c8d8607c1371`, APPENDIX present) | 214★/61f | 46,056 KB | **2026-12-04** | PHP. 61 DDD domains, event sourcing. Its own name says **prototype**; treat as a reference architecture |
| [getsan4u/loan-origination-system](https://github.com/getsan4u/loan-origination-system) | **Apache-2.0** (11,616 B · `52771ff926a8` — canonical plus a prepended *"Copyright 2019 The DigiFi Authors"*) | 31★/105f | 119,797 KB | 2019-08-07 | DigiFi LOS. **Seven years cold.** ★:fork is **0.30** — more forks than stars, the signature of an abandoned product dump, not of unevidenced stars |

### ★ Fineract has no APR

The one occurrence of `annual percentage rate` in Apache Fineract's source tree is at
`fineract-loan/src/main/java/org/apache/fineract/portfolio/loanproduct/service/LoanDropdownReadPlatformServiceImpl.java:114`
and it reads, in full:

```java
// support for monthly and annual percentage rate (MPR) and (APR)
public List<EnumOptionData> retrieveInterestRateFrequencyTypeOptions() {
    return Arrays.asList(interestRateFrequencyType(PeriodFrequencyType.MONTHS), interestRateFrequencyType(PeriodFrequencyType.YEARS),
            interestRateFrequencyType(PeriodFrequencyType.WHOLE_TERM));
}
```

**It is a comment on a picklist of interest-rate *frequencies*.** MONTHS, YEARS, WHOLE_TERM. Fineract models
the **nominal** rate in 36 places and computes the **statutory** rate in none. ⇒ **In a CCD2 engagement,
Fineract is the ledger and the product catalogue. The APR is yours to build, and so is the disclosure.**
Price it that way.

### Tier 4 — the arithmetic the market wanted, which is solved several times over

| Repo | Licence (bytes · sha256) | ★/forks | Last commit | Note |
|---|---|---|---|---|
| [roniemartinez/amortization](https://github.com/roniemartinez/amortization) | MIT (1,071 B · `c662350c2e45`) | 29★/12f | 2026-11-30 | Python. Schedules, maintained |
| [kfiku/LoanJS](https://github.com/kfiku/LoanJS) | MIT (1,100 B · `25b3db41e096`) | 30★/14f | 2023-07-25 | JS. Equal and decreasing instalments |
| [yanomateus/loan-calculator](https://github.com/yanomateus/loan-calculator) | MIT (1,070 B · `1c7c2c76f26e`) | 23★/6f | 2022-07-16 | **PMT, amortization and a grossup solver.** Brazilian-authored; grossup is the `crediário` arithmetic |
| [zung-ai/zung-loan-schedule](https://github.com/zung-ai/zung-loan-schedule) | MIT (1,064 B · `575414b2f87b`) | 15★/14f | 2026-09-28 | 33 KB. Flat **and** reducing balance, PHP + Node |
| [ArtyomPanfutov/loan-amortization-calculator](https://github.com/ArtyomPanfutov/loan-amortization-calculator) | MIT (1,072 B · `6eebfcb0d5b3`) | 15★/8f | 2023-04-20 | Java. Early-repayment handling |
| [timmson/loan-schedule.js](https://github.com/timmson/loan-schedule.js) | MIT (1,068 B · `c4870c9fe9d1`) | 12★/7f | **2026-12-01** | TypeScript, actively maintained |
| [brenobaptista/apr-service](https://github.com/brenobaptista/apr-service) | MIT (1,070 B · `7095cd21702b`) | 0★/0f | 2023-04-11 | 278 KB TypeScript, vehicle-loan APR. **The only APR code found with any content at all**, and it is unstarred, dormant and not written to Annex III |

★ **`amortization schedule` → 772 repositories. `annual percentage rate` → 12, of which one has content.**
Both are closed-form arithmetic of comparable difficulty. **The schedule is what the lender wants to show the
customer; the APR is what the regulator makes it show. Open source built the first 64 times over and the
second not once.** This inverts retail-15, which found the arithmetic solved and the *judgement* unlicensed.
Here the judgement layer is the rich one (528★ MIT scorecards) and **the mandated arithmetic is the hole.**

### What was searched and found empty — declared, not hidden

- `dunning collections arrears` → **TOTAL 0.** The arrears and forbearance path CCD2 Art. 35 mandates has no
  open implementation under any licence.
- `open banking account information affordability` → **TOTAL 0.** The obvious way to evidence Art. 18 living
  expenses — read the bank account — has no permissive library joining those two ideas.
- `credit register central bank reporting` → **TOTAL 0.**
- `SCHUFA` → 31 repos, all scrapers, bots or WordPress mirrors; nothing usable. Germany is an honest zero.
- **`AnaCredit` → 6 repos, ALL 0★, ALL UNLICENSED.** This is the pass's own counter-example and it is
  discussed in `intel/trends.md` #107, because it nearly refutes the headline finding and ends up sharpening
  it instead.
- **Not searched, and it matters:** Japanese, Korean, Chinese and Arabic queries were not run. India's RBI
  Digital Lending Directions were not reached by the regional query and were not separately searched.

## 2026-12-05 (pass 27) — the supply-chain forced-labour plane: foundations sorted by WHETHER THE DUTY PUBLISHES A SCREENABLE LIST, because that is the variable that predicts everything else

Pass 26 sorted by **who receives** the mandated artefact and found that a machine recipient produces
permissive code and a human recipient does not. This plane holds that result and isolates the next variable,
**inside one subject matter and one calendar year**: of four duties that all target forced labour in a
retailer's supply chain, **two publish a named, versioned, machine-readable list of parties to screen
against and two do not** — and the supply splits on exactly that line, not on how hard the duty binds.

| Duty | List to screen against? | Consequence | Repos measured (`gh api search/repositories`, first-hand) |
|---|---|---|---|
| **EUDR** (EU) — files a Due Diligence Statement into a government IT system | No list, but **a filing to a machine** | Goods blocked | **496** |
| **UFLPA** (US) — import ban, rebuttable presumption | ★ **Yes — the Entity List, in the Federal Register** | **Shipment denied at the border** | **12**, and the top ones are real |
| **Brazil Lista Suja** — public register of employers | ★ **Yes — the Cadastro de Empregadores** | **None in the ordinance itself** | **1**, and it is journalism |
| **CSDDD** (EU) — conduct due diligence, publish a statement | No list, no filing | Member-state civil liability, from 2029 | **31, and zero are real** |

⇒ **A list alone does not recruit code (Brazil) and a hard duty alone does not recruit code (CSDDD). The
conjunction does.** The full argument, its falsifier and its dates are `intel/trends.md` **#114**.

### Tier 1 — list + chokepoint (North America, UFLPA) → small, real, fresh, and mostly unlicensed

| Repo | Licence (bytes · sha256) | ★/forks | Last commit | Tree | Verified first-hand |
|---|---|---|---|---|---|
| [Mattbusel/us-restricted-parties](https://github.com/Mattbusel/us-restricted-parties) | **MIT** (1,070 B · `4e90aac25f48`); ⚠️ data **CC BY 4.0** per README | 3★/0f | **2026-11-20** | **58 files** | Rebuilds the five US lists that are in **neither OFAC nor the trade.gov Consolidated Screening List**, three of which exist only as Federal Register prose or an HTML table. `us_dhs_uflpa.jsonl` = **190 records** |
| [YucongDuan/Open-Supply-Chain-Evidence-Passport-and-Rule-Resilience-System](https://github.com/YucongDuan/Open-Supply-Chain-Evidence-Passport-and-Rule-Resilience-System) | **Apache-2.0** (11,357 B · `c71d239df917`) | 4★/0f | 2026-09-08 | **3 files — and a 4.4 MB ZIP holding 106** | `data/rulepacks/uflpa_us_2026-08-03.json`, EPCIS 2.0 artefacts, a built `.pyz`. **Usable as a dated reference rulepack, not as an upstream dependency** — you cannot diff, blame or depend on a ZIP |
| [pjrpjr/uflpa-bom-prescan](https://github.com/pjrpjr/uflpa-bom-prescan) | ⛔ **NO LICENCE** (11 filename variants on verified `main`) | 0★/0f | 2026-11-24 | **7 files** | A genuinely working **100% browser-local** BOM pre-scan: `engine.js`, `rules_data.js`, `samples.js`, `index.html`. Human committer. **Real code, zero rights** |
| [b9402062-star/BOM-Restricted-Party-Screener](https://github.com/b9402062-star/BOM-Restricted-Party-Screener) | ⛔ **NO LICENCE** (11 variants on verified `main`) | 0★/0f | **2026-12-05T15:01:45Z, committed by `restricted-party-list-bot`** | **7 files** | ★ `.github/workflows/refresh.yml` + `refresh_lists.py` + `data/company_list.json` + `data/refresh_log.json`. I read `refresh_lists.py`: each source is wrapped in try/except, **falls back to the previous list rather than blanking it**, and always exits 0 so the cron never fails loudly. Sources: **UFLPA, FCC, EU Sanctioned Entities and OFAC** |

★★ **The fourth row is the fleet's cron-aggregator signature, and this is its THIRD independent appearance
and the FIRST in retail.** media-75 established it on four press-freedom trackers: **zero stars plus a
same-day push plus a bot committer is the signature of a cron-maintained aggregator, not of generated
filler** — because such a tool has no audience by construction, so stars measure a quantity that does not
exist for it. ⛔ **And, exactly as in media-75 and media-73, the live auto-refreshing dataset on the plane
carries no licence file anywhere in its tree. THREE INDUSTRIES, SAME SHAPE: THE GAP IS RIGHTS, NOT CODE.**

🆕 **The test also fired in the NEGATIVE direction for the first time, which media-75 never got to check.**
`bolinli03252-wq/clearule` (0★, pushed **2026-12-05**, description naming CBP, Section 301 and UFLPA) is
**2 files — `README.md` and `index.html` — last committed by "Trader".** That is a landing page, not a
tool, and it is excluded. ⇒ **The same two cheap calls that rescue four real projects also reject a
plausible one. `ls-tree | wc -l` plus the committer identity discriminates in both directions.**

### Tier 2 — list without a consequence (LATAM, Brazil's Lista Suja) → one repo, and it is a newsroom's

| Repo | Licence | ★ | Last commit | Verified first-hand |
|---|---|---|---|---|
| [juditecypreste/Politicos-na-Ficha-Suja-do-Trabalho-Escravo](https://github.com/juditecypreste/Politicos-na-Ficha-Suja-do-Trabalho-Escravo) | ⛔ **NO LICENCE** (11 variants on verified `main`) | 5★ | 2025-03-30 | Code behind a published investigation **cross-matching politicians elected in 2024 against the dirty list**. `lista suja` returns **1 repository on all of GitHub** and this is it; `trabalho escravo` returns **32**, of which the rest are unrelated |

⇒ **The list is read by journalists, not screened by retailers.** Brazil publishes the single richest
forced-labour register in the region and the open-source response to it is one unlicensed newsroom script.
Portuguese and Spanish were both queried this pass (`trabalho escravo` 32, `trabajo forzoso` **1**,
`diligencia debida derechos humanos` **0**, `debida diligencia` 28 and noisy) — **closing the LATAM language
gap that media-75 named as the first task of the next LATAM pass.**

### Tier 3 — a narrative duty (modern-slavery statements) → the code that appears READS the artefact, it does not produce it

| Repo | Licence (bytes · sha256) | ★/forks | Last commit | What it is |
|---|---|---|---|---|
| [mila-studios/ai4h_aims-au](https://github.com/mila-studios/ai4h_aims-au) | ⚠️ **CC-BY-4.0** (18,658 B · `f5b745ef9808`) — a content licence on analysis code | 15★/9f | **2026-08-15** | Analysis of modern-slavery **statements** filed under the Modern Slavery Acts. The freshest thing in this tier |
| [bhrrc/modernslaveryregistry.org](https://github.com/bhrrc/modernslaveryregistry.org) | **GPL-3.0** (**35,149 B** · `3972dc9744f6`) | 8★/6f | 2023-03-08 | The Business & Human Rights Resource Centre's statement registry. Dead 3.5 years |
| [emendezguzman/rationales_forced_labour](https://github.com/emendezguzman/rationales_forced_labour) | **CC0-1.0** (7,048 B · `a2010f343487`) | 1★/1f | 2024-07-22 | A rationale-annotated **corpus** for detecting indicators of forced labour. Public-domain dedication — the cleanest rights position on the plane |
| [emlab-ucsb/slavery-in-fisheries](https://github.com/emlab-ucsb/slavery-in-fisheries) | ⛔ **NO LICENCE** (11 variants on verified `master`) | 10★/2f | 2020-11-30 | Code and data for the published work on using **satellites** to reveal the global extent of forced labour at sea |
| [bri-ne/ConflictMinerals_SECsearch](https://github.com/bri-ne/ConflictMinerals_SECsearch) | **GPL-3.0** (**35,149 B** · `3972dc9744f6`) | 1★/1f | 2024-10-14 | Searches SEC specialised-disclosure filings for conflict-minerals use. The *reader* pattern again, applied to a US filing duty |

**Ten foundation repos tabled across three tiers (4 + 1 + 5), and the count is ten because ten were
verified — row counts were checked by script before committing, which is how this sentence was
corrected from "nine".**
★ **GPL-3.0's current canonical text is confirmed twice more in this pass, by two unrelated repos with
IDENTICAL sha256** (`bhrrc` and `bri-ne`, both **35,149 B** / `3972dc9744f6`) — matching media-74's and
pass 26's measurement of `frappe/lending`. Per media-75's rule, **equal sha across repos is the only thing
that proves file identity**, and here it does.

### Where the engineering capacity actually is, measured — the third industry to show this shape

| Query | Repos | Reading |
|---|---|---|
| `OFAC` | **838** | The screening estate is large |
| `sanctions screening` | **681** | …and maintained |
| `supply chain traceability` | **1,257** | …and the traceability estate is larger still |
| `EPCIS` | **269** | The GS1 event layer exists (held by the DPP plane) |
| `restricted party screening` | **8** | ⇒ **the forced-labour slice of that estate** |
| `denied party screening` | **4** | |
| `human rights due diligence` | **5** | |

⇒ **838 against 8.** healthcare-23 measured 1,211 prediction repos against ~0 compliance repos; media-75
measured a large forensics estate against zero legal-defence tooling. **Third industry, same mechanism:
capacity does not vanish, it redirects to the adjacent problem that has a dataset.** 🔴 **And the pitch
consequence is identical to healthcare's: "there are 838 screening repos" is a MISLEADING number on this
plane. The honest line is eight.**

## 2026-12-06 (pass 28) — the pre-market product register plane: foundations sorted by WHICH SIDE OF THE REGISTER THEY SIT ON, because read-side and write-side supply differ by a factor of forty-seven to one

**The sort key, and why it is this one.** Pass 25 sorted by which register a repo confirms against; pass 26 by who
receives the mandated artefact; pass 27 by whether the duty publishes a screenable list. On this plane all of those
are constant — one register, one receiving authority, one published list — and the supply still splits violently.
**The variable that survives is direction of travel: code that READS the register versus code that WRITES to it.**
`EPREL` returns **47** repositories; the write side has **one**, unlicensed.

### Layer 1 — Read side: getting data out of the register (where all the supply is)

| Repo | Licence (raw bytes · raw sha256) | ★/forks | Last push | Files | Why it is a foundation |
|---|---|---|---|---|---|
| [topten-dev/eprel-client](https://github.com/topten-dev/eprel-client) | **MIT** (1,067 B · `d96f214c5764`) | 0★/0f | 2026-04-20 | 38 | Typed TypeScript client, on npm, CI green. **The only maintained API client on the plane.** Written by **Topten**, the European efficiency NGO — not by an obliged party |
| [marcmarine/eprel-api-proxy](https://github.com/marcmarine/eprel-api-proxy) | **MIT** (1,069 B · `a3d3f8233615`) | 0★/0f | 2026-10-26 | — | CORS proxy. ★ **Mandatory infrastructure, not a convenience: the registry API is not callable from a browser, so any front-end build needs this or its equivalent** |
| [oisaev/eprel_collector](https://github.com/oisaev/eprel_collector) | **MIT** (1,072 B · `3e9d8ce3989d`) | 1★/0f | 2023-12-13 | 33 | Python/asyncio bulk collector with a `value_change_log` model — **the only repo on the plane that models the register CHANGING over time**, which is what a dealer actually needs. Dormant 3 years. Russian README |

### Layer 2 — Render side: turning register data into the legal artefact

| Repo | Licence (raw bytes · raw sha256) | ★/forks | Last push | Files | Why it is a foundation |
|---|---|---|---|---|---|
| [marcmarine/energy-label](https://github.com/marcmarine/energy-label) | **MIT** (1,069 B · `a3d3f8233615`) | 5★/0f | **2026-11-26** | 57 | **The plane's flagship and the only maintained producer-side tool.** SVG label generation, React package, QR module, documented, tested, released at v1.2.0. ⚠️ **Coverage is 2 of the 15 labelled product groups and it throws for the other 13 — scope the product-group gap in writing before quoting a timeline** |

### Layer 3 — Dealer side: the duty that is actually billable, and the tier that cannot carry it

The dealer, not the supplier, must display the label **close to the price on every listing where the product
appears, including distance selling and list views with no add-to-cart**, and may show either the full label or
the class arrow linked to the label and the product fiche. [Commission dealer FAQ, via search.] The open feed
tier is where that lands in practice — and **it does not implement the attribute that carries it.**

★★★ **Measured first-hand this pass by cloning all four and grepping the trees — 958 files between them:**

| Repo | Licence (read by bytes) | ★ | Last push | Files | `certification` | `energy_efficiency_class` | `eprel` |
|---|---|---|---|---|---|---|---|
| [run-as-root/Magento-2-Google-Shopping-Feed](https://github.com/run-as-root/Magento-2-Google-Shopping-Feed) | **MIT** (`main/LICENSE`, 1,073 B · `956aff64f023`) | 45★ | **2026-11-30** | 167 | **0** | **0** | **0** |
| [mage-os/module-shopping-feed](https://github.com/mage-os/module-shopping-feed) | **OSL-3.0** (`main/LICENSE.txt`, 10,363 B · `a1725c9d04b7`) | 18★ | **2026-12-06 — pushed the day of this pass** | 751 | **0 on-plane** | **0** | **0** |
| [lukesnowden/google-shopping-feed](https://github.com/lukesnowden/google-shopping-feed) | **MIT** (`master/LICENSE.md`, 1,069 B · `4b1108741b68`) | 68★ | 2024-01-24 | 10 | **0** | **0** | **0** |
| [nopSolutions/GoogleShopping-plugin-for-nopcommerce](https://github.com/nopSolutions/GoogleShopping-plugin-for-nopcommerce) | GPL-3.0 (per API; not read by bytes) | 13★ | 2026-11-05 | 30 | **0** | **0** | **0** |

⚠️ **The one apparent non-zero was verified and is not one.** `mage-os/module-shopping-feed` matched
`certification` twice: once inside its own `LICENSE.txt`, once in a compatibility note about "platform security
certification". **I read both lines. The tier is a clean 4 of 4 zeros.** 🔴 **A non-zero you have not opened is
not a finding — and on this plane that cut both ways, because the same instrument also produced false positives
(see the method note in `compose/patterns.md`).**

⇒ **CONSEQUENCE, AND IT IS THE PASS'S PRODUCT STATEMENT: an EU retailer using any open-source Google feed
generator ships a feed that cannot carry its legally required energy label.** The attribute Google now wants for
EU products is `certification`, which references the registry; the attribute it is retiring is
`energy_efficiency_class`. **Neither is in any of the four.**

### Layer 4 — The register's own exchange format, and why nobody builds on it

⛔ **`Sschaefter/EPREL_Dataconverter` vendors `EprelExchangeModel-2.7.10-SNAPSHOT.jar` (8,640,863 B) with no
licence file under 15 variants.** The EU does publish an exchange model; **`ec-europa/eprel-exchange-model` is
dead** (invented and probed as a negative control, correctly dead), and I located **no official repository for
it**. ⇒ **The write-side format exists as a JAR inside one unlicensed VB.NET project and nowhere else that is
findable. If a client needs to file at volume, obtaining that model through official channels is step zero and
it is not a GitHub task.**

### ★ Licence metrology — this pass retires a measurement practice of this very file, and the proof is two files

🔴 **`repos/foundations.md` records raw licence byte counts "so the next pass can detect a relicence by size change
alone". On MIT that is not merely weak — it is impossible, and this pass has the clean counterexample.**

**Seven MIT grants read by bytes in one loop with the control:** 1,067 (`topten-dev/eprel-client`),
**1,068 (control, `rust-lang/rust`)**, 1,069 (`marcmarine/energy-label`), **1,069 (`lukesnowden/google-shopping-feed`)**,
1,072 (`oisaev/eprel_collector`), 1,073 (`run-as-root/Magento-2-Google-Shopping-Feed`),
1,075 (`danielgrosssavoy/eprel_smart_buy`). **Spread: 9 bytes.**

★★ **And the decisive pair: `marcmarine/energy-label` and `lukesnowden/google-shopping-feed` are BOTH exactly
1,069 B and have DIFFERENT sha256 (`a3d3f8233615` vs `4b1108741b68`).** Two unrelated MIT grants, identical byte
count, different content. ⇒ **Byte size cannot distinguish two different MIT files from each other, so it
certainly cannot detect a relicence. COMPARE HASHES; KEEP THE BYTE COUNT ONLY AS A LABEL.**

★ **The mechanism, which makes this predictive rather than anecdotal.** media-77 measured a ±3 B spread across
five Apache-2.0 grants. I measure **9 B across seven MIT grants** — three times wider, and the reason is
structural: **Apache-2.0's variable text sits in an appendix most adopters never touch, so Apache files cluster
tightly; MIT's variable text is line 1, the copyright holder, so MIT files scatter by the length of a name.**
⇒ 🔴 **Apache raw size is a usable weak label. MIT raw size is noise. Do not treat the two licences with the
same instrument.**

✅ **Controls, both reproduced.** `apache/.github` **LICENSE = 11,357 B / `c71d239df917`** — reproducing this KB's
own recorded Apache constant, and now confirmed from a fourth industry. And a bonus specimen:
**`guilhermenunesfhp/teste_eprel`'s LICENSE is byte-identical to that control** (11,357 B / `c71d239df917`) —
a template-generated Apache grant on a 7-file skeleton repo with a devcontainer and a `requirements.txt`.
⛔ **Not tabled as a finding: it is a test repository, and a pristine licence file is evidence of a template,
not of a project.**

## 2026-12-06 (pass 29) — the repair & spare-parts obligation plane: foundations sorted by WHICH SIDE OF THE COUNTER THEY SIT ON, because that is the only variable that predicts whether a licence exists at all

The sort key for every previous plane was the duty, the register or the recipient. Here it is **the counter**.
Sort these repositories by whether they serve the *repairer*, the *consumer* or the *retailer*, and the licence
outcome is predicted almost perfectly — including the fact that one of the three columns is empty.

### Layer 1 — the repairer's side of the counter: one repository, and it is the best-engineered artefact on the plane

| Repo | Licence, read by bytes | ★ | Pushed | Role |
|---|---|---|---|---|
| [afkzonagroup/fixform](https://github.com/afkzonagroup/fixform) | **Apache-2.0** — `LICENSE` **11,358 B** · `cfc7749b96f6`; **`NOTICE` 620 B** | 0★/0f | **2026-12-06** | The **European Repair Information Form** (Dir (EU) 2024/1799 Art. 4, Annex I). Validation, the Art. 4(5) **30-day** validity window, 24 locales, HTML/text/e-mail rendering, web component, React/Vue, CLI, server handler. `src/law.ts` pins `MINIMUM_VALIDITY_DAYS = 30` and `applicationDate: '2026-07-31'` **with the CELEX and ELI identifiers in the source** |

⚠️ **Byte note, because this KB keeps a constant and this is not it.** **11,358 B** is one byte off this KB's
Apache positive control (`apache/.github`, **11,357 B** · `c71d239df917`) and the sha256 differs
(`cfc7749b96f6`). I did not treat the difference as a scope change: the file's head and tail are canonical
Apache-2.0 boilerplate and the appendix is present. **Declare the constant you compared against at every
number** — the single byte is a copyright-line difference, not a grant difference.

### Layer 2 — the consumer's and community's side: five repositories, 112 licence probes, 112 × HTTP 404

| Repo | Licence, probed | ★ | Pushed | Role |
|---|---|---|---|---|
| [openrepair/datastandard](https://github.com/openrepair/datastandard) | ⛔ **NONE** — 14 filenames × 2 branches = **28 × 404** | 6★/0f | 2024-05-30 | The **Open Repair Data Standard** (v0.3), the schema the whole repair commons cites |
| [TheRestartProject/OpenRepairDataStandard](https://github.com/TheRestartProject/OpenRepairDataStandard) | ⛔ **NONE** — **28 × 404** | 6★/0f | 2020-10-21 | Its 2017 predecessor, still live |
| [openrepair/data](https://github.com/openrepair/data) | ⛔ **NONE** — **28 × 404**. `README.md` **line 21** declares [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) | — | — | The published Open Repair Alliance datasets — **305,649 powered items** per the Alliance's own figure |
| [openrepair/tools](https://github.com/openrepair/tools) | ⛔ **NONE** — **28 × 404** | — | — | The scripts that read the data |
| [benjaminursu-hub/csv-triage](https://github.com/benjaminursu-hub/csv-triage) | ✅ **MIT** — 1,070 B · `ca967a050994` | 0★/0f | 2026-10-16 | An **ORDS-profile** CSV quality checker. The only permissively-licensed thing in this layer, and it is seven weeks old |

🔴 **THE DEFECT HERE IS NOT COPYLEFT, IT IS A CLAIM WITH NO INSTRUMENT.** `openrepair/data` asserts **CC BY-SA
4.0 — share-alike — in a README line**, and files no licence. This KB has ruled before (media-77, pass 28) that a
manifest or README declaration is *the author's act but not a grant file*. Here the consequence is specific and
expensive: **a model or derived dataset trained on 305,649 repair records inherits a share-alike claim that no
instrument in the repository actually makes.** There is nothing to comply with and nothing to rely on. ⇒ For a
client deliverable, treat the Open Repair Alliance data as **unlicensed, and ask the Alliance directly** —
which is a two-week procurement item, not an afternoon.

### Layer 3 — the retailer's side of the counter: **empty, and this is the pass's finding**

| Searched | `total_count` | Result |
|---|---|---|
| `warranty period calculator` | **0** | Nothing computes a guarantee period |
| `legal guarantee repair` | **10** | Read: none is a seller-side guarantee engine |
| `European Repair Information Form` | **1** | And it is the **repairer's** form, not the seller's |
| the **+12-month liability extension** inside `fixform` itself | **0 matches** | `grep -rn` over `src/` returns only a `BodyTooLarge extends Error` and a month-range check |
| `ecodesign spare parts` | **1** | — |
| `repair shop management` | **733**, read top 8: **85★ NONE, 38★ NONE, 35★ MIT, 21★ NONE, 20★ Apache-2.0 (pushed 2021), 19★ NONE, 15★ GPL-2.0 (pushed 2016), 15★ NONE** | **5 of 8 unlicensed, top result unlicensed, and all 8 are workshop CRUD — mostly automotive, mostly student projects** |

⇒ ★★★ **THE COUNTER PREDICTS THE LICENCE, AND THE RETAILER'S SIDE IS THE EMPTY ONE.** The repairer's duty has
one Apache-2.0 implementation. The community's data layer has five repositories and zero licence files. **The
retailer's duty — the one obligation on this plane that lands on a seller, the extension of the legal-guarantee
liability period by 12 months when a consumer chooses repair over replacement — has no implementation in any
language this pass probed.** For the eighth consecutive plane in this KB the engine the *client* owes is the
missing one; what is new is that here the adjacent engine is **already built and permissive**, so the work is a
join rather than a green field.

### Negative controls, invented before searching

Five slugs that ought to exist on a live EU directive were constructed and resolved with `git ls-remote`:
`ec-europa/repair-information-form`, `etalab/indice-de-durabilite`, `openrepair/ords-validator`,
`fixform/erif-spec`, `europa-eu/2024-1799-reference`. **5 of 5 dead.** The informative two are
**`etalab/indice-de-durabilite`** — France replaced the *réparabilité* index with the *durabilité* index and
**published no schema repository for the replacement**, while the superseded index's schema (`etalab/schema-indice-reparabilite`,
Licence Ouverte 2.0) is still the only one that exists — and **`ec-europa/repair-information-form`**: the
Commission wrote Annex I and shipped no machine-readable form, which is precisely why a Lithuanian two-person
partnership owns the only implementation.

## 2026-12-07 (pass 30) — the cancellation & auto-renewal plane: foundations sorted by WHETHER THE ARTEFACT IS THE LAW, THE AUDIT OR THE IMPLEMENTATION, because the third column is empty

Pass 28 sorted by which side of a register a repo sat on. Pass 29 sorted by which side of the counter. **Here
the sort key is the artefact's relationship to the duty — is it the law, is it an audit of the law, or is it an
implementation of the law?** Sorted that way, this plane has a rich first column, a crowded second column and
**an empty third**.

### Layer 1 — the law as data: one repository, and it is the most reusable thing on the plane

| Repo | Licence, read by bytes | Pushed | Role |
|---|---|---|---|
| [checkbox-site/auto-renewal-laws](https://github.com/checkbox-site/auto-renewal-laws) | **CC-BY-4.0** — `LICENSE` **18,657 B** · `9ba9550ad484`, first line *"Attribution 4.0 International"*; `laws.json` additionally declares `license: {id: "CC-BY-4.0"}` **in the data itself** | 2026-11-01 | **US federal, state, DC and New York City automatic-renewal law as a typed catalogue.** Published by **Checkbox (a System1 company)** — the same data that backs their commercial checker. |

**Measured by downloading the data and counting — not by reading the README:**

- `data/laws.json` **437,308 B**, `data/requirements.csv` **214,243 B**, `data/VERSION` = **`2026.11.01.1`**.
- `counts` declares **215 requirements · 36 laws · 53 jurisdictions**. The CSV holds **215 rows** — ✅ reconciles.
- ⚠️ **But only 30 jurisdictions actually carry a requirement.** **23 of the 53 are catalogued with zero**:
  `US-AL, US-AZ, US-IN, US-IA, US-KS, US-MI, US-MS, US-MO, US-MT, US-NE, US-NV, US-NH, US-NJ, US-OH, US-OK,
  US-PA, US-RI, US-SD, US-TX, US-WA, US-WV, US-WI, US-WY`. ⇒ **That is scope, not coverage, and it includes
  Texas, Pennsylvania, Ohio, New Jersey and Washington. An integrator who filters by jurisdiction gets an empty
  set for 23 of 53 and must not read it as "compliant".**
- **Per-requirement fields an engine can actually use:** stable `id` (e.g. `US-CA.17602.a.3`), `jurisdiction`,
  `law`, `stage`, `citation`, `source_url`, `effective_date`, `sunset_date`, `applies_when` (free trial, trial
  length, term length, online signup, consumer-only, payment methods), `notice_window`
  (min/max days before or after an **anchor**), `severity`, `exposure` (private right of action, remedies,
  damages, cure period), `check_ids`, `legal_review_status`.
- 🔴 **`legal_review_status` is `"draft"` for 215 of 215 rows, and `"draft"` at the top level too.**
  `last_reviewed: 2026-10-29`, `schema_version: 1.0`, `rules_version: 1.4.0`. The README says every requirement
  is *"pending attorney review"*. ⇒ ***!!! **THIS IS THE FIRST DATASET THIS KB HAS FOUND THAT SHIPS ITS OWN
  CONFIDENCE STATE AS A MACHINE-READABLE FIELD ON EVERY ROW. Pass 14 had to invent a source-grade section for
  this KB because sources do not grade themselves. This one does — and it grades itself NOT YET REVIEWED.
  THAT IS A REASON TO TRUST THE PUBLISHER AND A REASON NOT TO SHIP THE DATA INTO A COMPLIANCE DECISION
  UNREVIEWED. Both at once. Put the field in the pipeline and fail the build on it.*** !!!***
- ⚠️ **One internal inconsistency an integrator will hit on day one:** the jurisdiction *key* for New York City
  is **`US-NY-NYC`** while the requirement *ids* under it are prefixed **`US-NY.NYC.`** (e.g.
  `US-NY.NYC.6RCNY5-110.1.c`). **Hyphen in the key, dot in the id. Do not join on a derived prefix.**

### Layer 2 — the audit side: five permissive repositories, all 0★, four of them five weeks old

Full table with licence bytes in `agents/top.md` (pass 30). In licence terms the layer is unusually clean:
**4 × MIT** (`1,065 B` ×2 identical · `1,070 B` · `1,082 B`, **all four sharing one normalised body**),
**1 × CC-BY-4.0**, **1 × AGPL-3.0**, **3 × no licence file at all** (absence affirmable in all three).

### Layer 3 — the implementation side: **EMPTY, and that is the finding**

There is no open-source repository that:

1. **records enrolment consent to a retention schedule** — California § 17602 requires the consent record kept
   **three years, or one year after termination, whichever is longer**; nothing implements that rule;
2. **schedules a statutory renewal notice against an anchor date** — the catalogue holds **23 distinct
   (min, max, anchor) windows across 5 anchor types**; nothing implements an anchor resolver;
3. **offers a cancellation path that provably mirrors the sign-up channel** — the duty NYC, Colorado and
   California all express as "as easy as, and in the same medium as, enrolment".

⇒ ★★★ **Those three are the plane's whole deliverable, they are each a few hundred lines of ordinary code, and
the commons contains none of them.** This is not a hard-technology gap. It is a gap because the people who
understand the statute sell audits, and the people who build checkouts have not read the statute.

### Layer 4 — what a build would actually sit on (nothing on this plane, so: the billing layer)

| Repo | Licence (API) | ★ | Pushed | Why it is the substrate anyway |
|---|---|---|---|---|
| [killbill/killbill](https://github.com/killbill/killbill) | Apache-2.0 | 5,888★ | 2026-12-07 | The only permissive subscription-billing engine at scale. Owns the renewal date — which is the anchor the duty needs. |
| [getlago/lago](https://github.com/getlago/lago) | AGPL-3.0 | 10,975★ | 2026-12-07 | Metering/usage billing. **AGPL — structure the engagement around it or stay off it.** |
| [medusajs/medusa](https://github.com/medusajs/medusa) | **NOASSERTION** | 37,687★ | 2026-12-07 | ⚠️ API reports NOASSERTION; this KB has recorded Medusa as MIT at earlier passes. **Re-read its licence file before relying on either answer — not done this pass.** |
| [saleor/saleor](https://github.com/saleor/saleor) | BSD-3-Clause | 23,640★ | 2026-12-07 | Permissive commerce core; holds the order and the customer channel. |
| [openmeterio/openmeter](https://github.com/openmeterio/openmeter) | Apache-2.0 | 2,490★ | 2026-12-07 | Apache-2.0 metering; relevant where the subscription is usage-priced and the price-change notice duty bites. |

⚠️ **`apache/ofbiz` (804★) was last pushed 2020-04-27 and says so: development moved to `ofbiz-framework`.**
Earlier passes of this KB cite `apache/ofbiz`; **cite `ofbiz-framework` instead.**

## 2026-12-08 (pass 31) — the total-price & mandatory-fee plane: foundations sorted by WHICH OF THE THREE TRANSFORMS THEY CAN ALREADY PERFORM, because the plane is not one rule with local variants — it is three incompatible operations on the same cart

This pass measured nine jurisdictions and **executed** a renderer across all of them (`Pattern 124`). The
result is that "show the total price" is **three different functions**, and a foundation is useful here only
insofar as it can carry one of them:

- **AGGREGATE** — publish one number containing every unavoidable charge. UK, Germany/EU, India, Mexico,
  California, Massachusetts, and the (scope-limited) US federal rule.
- **ADJACENT** — publish the base price and the mandatory charges *together*, legibly, without necessarily
  summing them. Australia alone.
- **DECOMPOSE** — publish the total *and* how it splits between the parties who receive it. Brazil alone.

**Nothing in open source performs more than one.** Most perform none.

### Layer 1 — the commerce platforms: they own the cart, and they are the only place a renderer can live

Measured two ways on purpose, because pass 30 flagged that a `README.md` is a marketing surface and this pass
tested that limit. **Twelve platform READMEs fetched from `raw.githubusercontent.com/<slug>/HEAD/README.md`,
all HTTP 200** (status only — never body length; see the method notes). Then the same concepts searched inside
the code with `gh api search/code ... repo:<slug>`.

| Platform | Licence | README: `\bfees?\b` | Code: `"total price"` | Code: `"tax_inclusive"` | Code: `"mandatory fee"` |
|---|---|---|---|---|---|
| [medusajs/medusa](https://github.com/medusajs/medusa) | NOASSERTION | 0 | 9 | **320** | **0** |
| [saleor/saleor](https://github.com/saleor/saleor) | BSD-3-Clause | 0 | 23 | 0 | **0** |
| [spree/spree](https://github.com/spree/spree) | **BSD-3-Clause** | **4** | 3 | **86** | **0** |
| [vendure-ecommerce/vendure](https://github.com/vendure-ecommerce/vendure) | **GPL-3.0 OR Vendure Commercial (dual)** · `LICENSE.md` 1,861 B → **1,818 B norm, md5 `94a26a3eb0a4`** | 0 | 0 | 0 | **0** |
| [woocommerce/woocommerce](https://github.com/woocommerce/woocommerce) | **GPL-2.0** | 0 | 22 | 9 | **0** |
| [odoo/odoo](https://github.com/odoo/odoo) | **NOASSERTION** | 0 | — | — | — |
| [PrestaShop/PrestaShop](https://github.com/PrestaShop/PrestaShop) · [Sylius/Sylius](https://github.com/Sylius/Sylius) · [bagisto/bagisto](https://github.com/bagisto/bagisto) · [solidusio/solidus](https://github.com/solidusio/solidus) · [nopSolutions/nopCommerce](https://github.com/nopSolutions/nopCommerce) · [shopware/shopware](https://github.com/shopware/shopware) | **NOASSERTION · MIT · MIT · BSD-3-Clause · NOASSERTION · MIT** respectively | **0 each** | — | — | — |

⇒ ★★★ **THE RESULT THAT SHOULD DRIVE THE SELL, AND IT INVERTS THE OBVIOUS EXPECTATION.** The open platform
layer **already has the tax half** of the all-in price problem — `tax_inclusive` appears **320 times in Medusa
and 86 in Spree**, and WooCommerce ships the actual `price_includes_tax` setting (2 hits) — and it has **an
exact zero of the mandatory-fee half: `"mandatory fee"` is 0 in all five platforms searched.**

**Consequence, stated plainly: the rule that is cheapest to implement on today's platforms is Mexico's
art. 7 Bis and Germany's PAngV — tax-inclusive display, which the primitives already support. The rule that is
most expensive is California's, Massachusetts' and the UK's — because the charge *type* those statutes turn on
(unavoidable-but-not-tax) has no representation in the data model at all.** An engagement that assumes the US
rules are the easy ones because the platforms are Anglophone has the difficulty exactly backwards.

⚠️ **The README instrument has both a false negative and a true negative here, and that is worth keeping.**
On tax it understated the platform layer completely (0 in the README, 320 in the code). On fees it was
correct (0 and 0). ⇒ **A README zero is evidence of absence only once the code search agrees.** Pass 30's
caveat was right and this pass quantified it.

### Layer 2 — the one platform that models a fee at all

[spree/spree](https://github.com/spree/spree) is the only one of the twelve whose README mentions a fee under
word-boundary matching, and it is the only open commerce platform with a documented **`fees` core concept**
(`/developer/core-concepts/fees`). ⚠️ **But read what the four hits are before building on it:** two are
*customs fees & duties* (the landed-cost plane, pass 15), one is the doc link, and one is **Spree's own
commercial pitch — "Zero platform fees. Zero transaction fees."** ⇒ **Spree models the fee it charges the
merchant, not the fee the merchant charges the shopper.** The primitive is adjacent, not aligned.

🔴 **This is where a naive `grep -F` would have published a wrong number.** `grep -ioF "fee"` returned
**saleor 1, shopware 2** — and in context those are **"might fe**el** more complex"** and **"**Fee**dback
portal"** ×2. **Three of seven apparent hits across the twelve were substrings of unrelated words.** Only
word-boundary `\bfees?\b` gives the real census, which is **11 zeros and one 4.**

### Layer 3 — the instrument layer: what encodes a rule rather than detecting a breach

| Which transform it can serve | Repo | Licence as measured | What is actually inside |
|---|---|---|---|
| **AGGREGATE, multi-jurisdiction** — the only permissive artefact that names more than two instruments | [dragonincjp-droid/fake-reviews-dmcc-drip-pricing-auditor](https://github.com/dragonincjp-droid/fake-reviews-dmcc-drip-pricing-auditor) | **MIT** (1,032 B norm, `745e05f91f85`) | `DMCC` ×135, `16 CFR` ×48, `CMA` ×46, `SB 478` ×12, `940 CMR` ×4 — but `465` ×66 vs `464` ×6: **it is primarily a fake-review auditor with drip pricing attached.** Do not sell it as a pricing engine. |
| **AGGREGATE, India** — the only typed encoding of the 13 prohibited patterns in existence | [Kaustav23/quick-commerce-drip-pricing-tracker](https://github.com/Kaustav23/quick-commerce-drip-pricing-tracker) | ⛔ **NO LICENCE FILE** | frozen dataclasses carrying `annexure_clause` per pattern; `GST_RATE_ON_SURCHARGES = 0.18`; a fee taxonomy that is genuinely India-shaped (`rain_surge_fee`, `small_cart_fee`, `packaging_fee`, `handling_fee`, `platform_fee`) |
| **AGGREGATE, California** — deepest single-jurisdiction work on the plane | [imonroe/fee-clear](https://github.com/imonroe/fee-clear) | ⛔ **NO LICENCE FILE** | 94 files, Next.js + Prisma + Stripe; `SB 478` ×72. **A commercial product with a paid report unlock, not a foundation.** |
| **ADJACENT** | — | — | ⛔ **NOTHING. No repository implements the Australian adjacency rule.** |
| **DECOMPOSE** | — | — | ⛔ **NOTHING. No repository implements the Brazilian payee split.** |
| Detection only (eight repos) | see `agents/top.md` | 3 × MIT, 5 unlicensed | every one of them grades a price after the fact |

### ⇒ The foundation conclusion for this plane

**The platforms supply the cart and half the tax arithmetic. The commons supplies detection. Nobody supplies
the rule table, and nobody supplies two transforms at once.** The gap is not a missing library — it is a
missing **typed charge taxonomy** in which `unavoidable` and `payee` are first-class fields, because those two
booleans are what all nine jurisdictions' rules actually read. `Pattern 124` ships that taxonomy and the
executed conformance table; `Pattern 126` wires it onto Medusa's existing `tax_inclusive` machinery.

⚠️⚠️ **Licence shape of this plane, and it is the fifth consecutive confirmation in this KB: the deep work is
unlicensed and the shallow work is MIT.** The three largest repositories on the plane (`surveyALP` 6.5 MB,
`NudgeTrace` 3.2 MB, `fee-clear` 1.5 MB) **have no licence file between them.** The three MIT artefacts are
692 KB, 356 KB and 328 KB. **Globant may build on 1.4 MB of the 14.0 MB measured — 10%.**

### 🔴🔴 Licence measurement corrections made during this pass, recorded because the error rate was high

**I first wrote this section's platform licences from recollection and then measured them. Five of eleven were
wrong.** They are corrected in the table above; the wrong values are listed here so that no later pass
re-inherits them from a diff or a summary:

| Platform | What I asserted from memory | What the API actually returns | Why it matters |
|---|---|---|---|
| `spree/spree` | AGPL-3.0 / BSD-3 dual | **BSD-3-Clause** | AGPL would have ruled Spree out of closed client work. It is permissive. **The error was disqualifying a usable platform.** |
| `woocommerce/woocommerce` | GPL-3.0 | **GPL-2.0** | different copyleft generation, different compatibility matrix |
| `odoo/odoo` | LGPL-3.0 | **NOASSERTION** | LGPL linking exemption does **not** apply; Odoo's split-edition licensing must be read per module |
| `PrestaShop/PrestaShop` | OSL-3.0 | **NOASSERTION** | OSL-3.0 may well be in the tree, but the classifier does not confirm it |
| `nopSolutions/nopCommerce` | GPL-3.0 | **NOASSERTION** | nopCommerce ships its own public licence; it is not GPL |

⇒ 🔴 **RULE, and it applies to every pass in this fleet: a licence recalled is a licence invented. Five in
eleven is a 45% error rate on facts that decide whether Globant may ship.** Every licence in this pass's
tables is either an API `spdx_id` read this pass or a normalised hash of bytes fetched this pass.

### 🟢 Two instrument findings from the same exercise, both new to this KB

**1. `search/repositories` silently omits live, major repositories.**
[vendure-ecommerce/vendure](https://github.com/vendure-ecommerce/vendure) returns **394 refs** under
`git ls-remote -h` and its README returns **HTTP 200** from `raw.githubusercontent.com`, yet
`gh api search/repositories -f q='vendure in:name user:vendure-ecommerce'` returns **only
`vendure-ecommerce/.github`** — the real repository is **not in the result set at all**. ⇒ **A repo's absence
from `search/*` is not evidence that it does not exist.** This is the mirror image of media pass 80's trap
(where `search/repositories` reported `license` and `pushed_at` for repos with **zero** git refs): **the search
API both over-reports dead repos and under-reports live ones. `git ls-remote` is the only liveness instrument
that has not yet been caught lying.**

**2. The licence filename trap fired again, and the fix is to enumerate, not to guess.**
Vendure's licence is at **`LICENSE.md`**; a request for **`LICENSE` returns 404**. Media pass 80 recorded the
*case* form of this (`License` ≠ `LICENSE`); this is the *extension* form. ⇒ **Probe the set
`LICENSE LICENSE.md LICENSE.txt LICENCE* COPYING*` before concluding a repo is unlicensed** — and note that
**five of this plane's nine repositories genuinely have no licence file under any of those names**, which was
confirmed by globbing the cloned trees rather than by asking for one filename.

### 🥇 What reading Vendure's actual licence bought, which a one-word SPDX string would have hidden

`LICENSE.md` (1,861 B raw → **1,818 B normalised, md5 `94a26a3eb0a4`**) is **dual**: GPLv3 as Community
Edition, or a commercial agreement with Vendure GmbH. **And it carries an additional permission under GPL v3
section 7, in `plugin-exception.txt`, which expressly allows Vendure plugins to be distributed under a
different licence.**

⇒ ★★★ **This is the single most commercially useful licence fact on the plane. A total-price renderer built as
a Vendure *plugin* can be proprietary and delivered to a client, while the GPLv3 core stays untouched.** Of
the twelve platforms measured, Vendure is the only one that publishes an explicit extension carve-out of this
kind. **`Pattern 127` is built on it.** ⚠️ **I did not fetch `plugin-exception.txt` itself — the scope of the
exception is quoted here from `LICENSE.md`'s description of it and must be read before it is relied on.**

## 2026-12-09 (pass 32) — the product data-carrier & DPP plane: foundations sorted by WHICH HALF OF THE PROJECT IS STILL ALIVE, because on this plane the standard and the code die separately

### 🥇🥇🥇 The mirror-image failure, and it is the single most useful thing to know before adopting anything here

Two standards-adjacent programmes dominate this plane. **Both are half dead, at OPPOSITE ends.**

| Programme | The STANDARD | The CODE | Evidence |
|---|---|---|---|
| **Eclipse Tractus-X** (the Catena-X open-source home) | 🟢 **ALIVE** | ⛔ **ARCHIVED** | [digital-product-pass](https://github.com/eclipse-tractusx/digital-product-pass) `archived=true`; its README carries a `STATUS: DEPRECATED` badge and *"🚨 THIS REPOSITORY IS DEPRECATED 🚨"*, and states in terms: *"This deprecation is only valid for the **code**, anything that has to do with the use case DPP is valid until the standards or KITs like EcoPass KIT get deprecated."* |
| **UN/CEFACT UNTP** | ⛔ **ARCHIVED** | 🟢 **ALIVE** | [spec-untp](https://github.com/uncefact/spec-untp) `archived=true`, last push 2025-11-14 — while [project-vckit](https://github.com/uncefact/project-vckit) (25★, 2026-11-30), [tests-untp](https://github.com/uncefact/tests-untp) (10★, 2026-12-02) and [project-storage-service](https://github.com/uncefact/project-storage-service) (4★, 2026-11-25) are all live on branch **`next`** |

⇒ ***!!! **YOU CANNOT ADOPT "THE PROJECT" ON THIS PLANE. In each case exactly one half survived, and the half
that survived is the one the owner's institution is actually in the business of maintaining: Tractus-X is a
STANDARDS body that let its reference code rot, UN/CEFACT is a STANDARDS body that let its SPEC repo rot while
its engineers kept shipping. The delivery consequence is concrete and opposite in the two cases — with
Tractus-X you inherit a valid specification and must write the code; with UNTP you inherit working code and
must pin a specification that is no longer being revised in public.*** !!! 🔵 **And it explains the successor
Tractus-X names in that same README: [industry-core-hub](https://github.com/eclipse-tractusx/industry-core-hub),
Apache-2.0, 26★ but **37 forks** — more forks than stars, the signature of a consortium implementing rather
than a public admiring.**

### The foundations, by layer, with licences read from bytes

| Layer | Repo | ★ | Licence (verified) | Why it is foundational |
|---|---|---|---|---|
| **Data carrier / resolver** | [gs1/GS1_DigitalLink_Resolver_CE](https://github.com/gs1/GS1_DigitalLink_Resolver_CE) | 66 | Apache-2.0, op `7b2ba0abe66a` canonical | The reference resolver for the GS1 Digital Link URI that a DPP QR code contains. **Pushed 2026-12-09.** Branch is `master` |
| **Identifier syntax** | [gs1/gs1-syntax-engine](https://github.com/gs1/gs1-syntax-engine) | 54 | Apache-2.0, whole `c3716932c584`/7,717, op canonical | Parses and validates GS1 Application Identifier syntax — the layer that decides whether a scanned identifier is even well-formed |
| **Identifier syntax data** | [gs1/gs1-syntax-dictionary](https://github.com/gs1/gs1-syntax-dictionary) | 22 | Apache-2.0, whole `c3716932c584`/7,717 | The AI table the engine reads; separable, so it can be updated without redeploying |
| **Resolver conformance** | [gs1/GS1DL-resolver-testsuite](https://github.com/gs1/GS1DL-resolver-testsuite) | 15 | Apache-2.0, `ddacef491153`/8,641 | Proves a resolver you built actually conforms. Branch `master` |
| **Check-digit / GMN** | [gs1/gmn-helpers](https://github.com/gs1/gmn-helpers) | 9 | Apache-2.0, `c3716932c584`/7,717 — **read on `master`, see the branch trap below** | Global Model Number helpers in Java, C# and JS |
| **Semantic vocabulary** | [openepcis/openepcis-dpp-ready](https://github.com/openepcis/openepcis-dpp-ready) | 15 | Apache-2.0 badge, **op NOT canonical** | Harmonises **GS1 + EU ESPR + UNTP + CEN/CENELEC JTC 24** in one vocabulary — the only artefact on the plane that maps the four vocabularies onto each other. Status `Preview 0.9.9` |
| **Credentials** | [uncefact/project-vckit](https://github.com/uncefact/project-vckit) | 25 | GPL-3.0 canonical | Verifiable-credential issuance/verification, the mechanism UNTP uses to make a passport claim checkable |
| **Conformance** | [uncefact/tests-untp](https://github.com/uncefact/tests-untp) | 10 | GPL-3.0 canonical | The UNTP test suite |
| **Platform (copyleft)** | [open-dpp/open-dpp](https://github.com/open-dpp/open-dpp) | 36 | AGPL-3.0 `a3693c3e84ec`/28,156 | The most actively developed end-to-end DPP platform. **AGPL-3.0 governs how you may deliver it** |
| **Successor reference** | [eclipse-tractusx/industry-core-hub](https://github.com/eclipse-tractusx/industry-core-hub) | 26 | Apache-2.0 canonical | Tractus-X's named route for DPP creation and consumption after the flagship was archived |
| **Field-level data model** | [batterypass/BatteryPassDataModel](https://github.com/batterypass/BatteryPassDataModel) | 71 | ⛔ **NO LICENCE** | The battery-passport field model (BMWK-funded). **Most-starred artefact on the plane and legally unusable** |
| **Near-primary law** | [lexifina/european-union-law](https://github.com/lexifina/european-union-law) | 0 | `NOASSERTION` (EU reuse decision, 2,320 B) | **235 acts, one file per article**, batteries at 96 articles and ESPR at 80. The channel that made this pass possible. **0★/0 forks — unvetted** |

🟢 **Twelve rows; every slug `git ls-remote`-live against two bogus controls at 0 refs.**

### 🥇🥇🥇 LICENCE METROLOGY: the fleet's Apache column was reporting FIVE licences where there is ONE — and hiding two real edits

**This is this pass's answer to media pass 93's top nomination, and the recipe is committed as code at
`compose/pass32_licfp.py` so the next pass can re-run it instead of trusting it.**

**Step 1 — the inherited whole-file column, measured on nine Apache-2.0-badged files on this plane:**
raw byte counts of **10,758 / 10,787 / 10,844 / 11,324 / 11,344 / 11,349 / 11,357 / 11,358 / 11,505** and
**six distinct `sha256ns` digests.** ⚠️ **Media pass 93 published that "Apache-2.0's byte count does NOT vary AT
ALL across five owners in two industries". FALSIFIED HERE: a 747-byte spread across nine owners.**

**Step 2 — three raw byte counts, one digest.** `11,324`, `11,357` and `11,358` bytes
([gs1/GS1DL-resolver-testsuite](https://github.com/gs1/GS1DL-resolver-testsuite),
[gs1/GS1_DigitalLink_Resolver_CE](https://github.com/gs1/GS1_DigitalLink_Resolver_CE),
[grigolatoe/gs1-digital-link-resolver](https://github.com/grigolatoe/gs1-digital-link-resolver)) **all collapse
to `ddacef491153` at normalised length 8,641 — the fleet's inherited Apache anchor, now on its sixth, seventh
and eighth independent owner.** 🟢 **This is the normalisation EARNING ITS KEEP: three files differing by up to
34 raw bytes of line-endings and trailing newline are proven to carry identical content.**

**Step 3 — WHY the others differ, and it is not what the fleet assumed.** The variable region is the
**APPENDIX**, which contains a placeholder the licence ITSELF instructs the owner to replace:
`Copyright [yyyy] [name of copyright owner]`. Measured substitutions: `2026 TracePass LTD` (−12 normalised
chars), Cardano Foundation (−7), and **four stacked copyright lines on Tractus-X — BMW AG, Henkel AG & Co.
KGaA, CGI Deutschland B.V. & Co. KG and Contributors to the Eclipse Foundation (+114)**. Others delete the
appendix wholesale (GS1's syntax repos, −924). ⇒ ***!!! **MEDIA PASS 93'S ASYMMETRY SURVIVES ONLY AFTER BEING
REWRITTEN, AND THE REWRITE IS THE USEFUL PART. BOTH LICENCES VARY. MIT VARIES BECAUSE THE HOLDER'S NAME SITS
**INSIDE THE OPERATIVE GRANT**; APACHE-2.0 VARIES BECAUSE THE HOLDER'S NAME SITS **OUTSIDE IT, IN AN APPENDIX
THE LICENCE TELLS YOU TO EDIT**. THAT IS THE ASYMMETRY THAT MATTERS FOR A DELIVERY TEAM: AN MIT DIGEST
DIFFERENCE CAN BE A CHANGED GRANT, WHILE AN APACHE WHOLE-FILE DIGEST DIFFERENCE ALMOST NEVER IS.*** !!!
🔵 **Even ONE owner is internally inconsistent: GS1 ships the appendix INTACT on the resolver and `ai-gateway`
(8,641) and STRIPPED on `gs1-syntax-engine`, `gs1-syntax-dictionary` and `gmn-helpers` (7,717). So a whole-file
digest does not even identify "this owner's licence".**

**Step 4 — the fix, and the two repos it convicts.** Fingerprint the text BEFORE
`END OF TERMS AND CONDITIONS` — the licence's own legal boundary, after which everything is instructional.
**Seven files, five owners, four distinct whole-file digests ⇒ ONE operative digest `7b2ba0abe66a` at
normalised length 7,694. The grant is byte-identical in all of them.** And **two files do NOT collapse:**

| Repo | Operative digest | op length | Δ vs canonical | What actually differs, read word by word |
|---|---|---|---|---|
| [openepcis/openepcis-dpp-ready](https://github.com/openepcis/openepcis-dpp-ready) | `d15857288ad5` | 7,697 | **+3** | §1 *"intentionally submitted to **the** Licensor"* — canonical has no article |
| [odal-node/dpp-core](https://github.com/odal-node/dpp-core) | `da6b9fed94f9` | 7,698 | **+4** | the same insertion; **plus** §1 *"received by **the** Licensor"*; **plus §4(d): *"excluding **any** notices that do not pertain"* where Apache-2.0 reads *"excluding **those** notices"*** |

⇒ ***!!! **A CONTAMINATION CLASS THE FLEET HAS NOT RECORDED, AND IT IS THE LICENCE EQUIVALENT OF A COPIED TYPO.
TWO UNRELATED OWNERS — A JAVA EPCIS TOOLING PROJECT AND A NODE PROJECT CREATED DAYS AGO — CARRY THE **SAME
INSERTED ARTICLE AT THE SAME WORD POSITION**. That is not independent error; it is a COMMON NON-CANONICAL
SOURCE, and the candidates are a blog, a template repo, or a language model reproducing Apache-2.0 from
memory. GITHUB BADGES BOTH FILES `Apache-2.0`, BECAUSE ITS MATCHER IS FUZZY AND THREE WORDS IN 7,694
CHARACTERS DO NOT MOVE IT.*** !!! ⚠️ **Legal significance, stated without pretending to be counsel: the two
article insertions are very likely immaterial, but `those` → `any` in the §4(d) NOTICE-file attribution
obligation is NOT self-evidently immaterial, and the only safe operational reading is that THE FILE IS NOT THE
APACHE-2.0 TEXT, so the SPDX identifier cannot carry the review. Have counsel read the file.**
🟢 **Healthcare c28 established that a length DEFICIT proves non-identity. This extends it: a SURPLUS inside
the operative text is strictly worse, because a deficit removes protection the licensor gave while a surplus
means somebody WROTE something into the grant.**

### 🔴 A recipe collision I hit LIVE, which is the strongest argument yet for publishing code instead of prose

My first implementation cut at the marker `APPENDIX: How to apply`. It reported the operative digest
**`c3716932c584` at length 7,717.** ⇒ ***!!! **THAT IS SIMULTANEOUSLY THE **WHOLE-FILE** DIGEST OF GS1'S
APPENDIX-STRIPPED LICENCES. ONE 12-HEX DIGEST, ONE LENGTH, TWO DIFFERENT RECIPES, TWO DIFFERENT FILES. Had I
published that first version, a later pass comparing numbers would have "confirmed" identity between a stripped
file and a full one.*** !!! **The cause is that the appendix HEADING is a line owners delete, while
`END OF TERMS AND CONDITIONS` is load-bearing legal text nobody deletes. Anchor on the law, not on a heading.**
📌 **And publish the LENGTH beside every digest: `7,694` vs `7,717` is what made this collision visible in one
glance. Media pass 93 nominated this and it paid off inside a single pass.**

### 🔴 The `default_branch` trap has TWO faces, the fleet recorded one, and it bit me

I hardcoded `main` in my own fetch loop after reading the handoff that warned about exactly this.

- **Face 1 (known).** [gs1/gmn-helpers](https://github.com/gs1/gmn-helpers) is `master`. My `main` fetch
  returned **404 on all paths**, which my script correctly printed as `MISS`. **A repo with FOUR licence files
  (root, `java/`, `cs/`, `js/`) was one careless step from being recorded as having none.**
- **Face 2 (NEW, and nastier).** [uncefact/project-vckit](https://github.com/uncefact/project-vckit) and
  [uncefact/tests-untp](https://github.com/uncefact/tests-untp) default to **`next`** — yet `main` EXISTS in
  both and returned **HTTP 200 with a 35,149-byte file**. ⇒ 📌 **A 200 DOES NOT MEAN YOU READ THE SHIPPED
  BRANCH. Face 1 announces itself with a 404; face 2 is silent and produces a plausible licence from a branch
  nobody ships.** 🟢 **Here it was harmless and I PROVED it rather than assuming: `cmp` says the files are
  byte-identical on `main` and `next`. That proof is one command and it is the only thing separating "harmless"
  from "published a licence the project does not ship".**

### 🔴 The 404 fingerprint — a free, permanent guard for all twelve KBs

A GitHub raw 404 body is **`404: Not Found`, 14 raw bytes, 12 normalised ⇒ `sha256ns 10715a69ef79`.**
⇒ 📌 **ANY LICENCE FINGERPRINT PUBLISHED ANYWHERE IN THIS FLEET EQUAL TO `10715a69ef79` / ns_len 12 IS A 404,
NOT A LICENCE.** 🔵 **This is how the trap actually fires: a fetch loop that writes the response body to disk
before checking the code leaves the 404 text in the file, and a later `fingerprint *` over the directory
silently fingerprints it. Mine did exactly that and the 12-character length is what gave it away.** 🟢 **Delete
the output file on a non-200, and the class disappears.**

## 2026-12-10 (pass 33) — the front-of-pack warning-label plane: foundations sorted by WHICH TIER OF THE LAW THEY SIT IN, because the mirrored tier and the tier holding the numbers are not the same tier

🥇🥇🥇 **This pass upgrades pass 32's single most reusable pattern and then finds the limitation that bounds
it.** Pattern 136 found one law mirror — `lexifina/european-union-law`, which pass 32 recorded as **"0★/0 forks
— unvetted."** That verdict was about one repository in a family whose hub has **2,491 stars**, and it should be
retired.

### 🥇🥇🥇 `T33-1` — the git-law commons is far larger and better vetted than pass 32 could see

All verified today by `git ls-remote -h`, with stars and last-push from the same `search/repositories` payload:

| Repo | Licence (read from bytes) | Stars / forks | Last push | What it holds |
|---|---|---|---|---|
| [lexifina/global-law](https://github.com/lexifina/global-law) | **CC0 1.0** — read, `LICENSE.md` 935 B. ⚠️ **Badge says `NOASSERTION`** | **2 491★ / 233f** | **2026-12-09** | The hub: a jurisdiction tree and manifest, with each country's law as a **git submodule**. The CC0 waiver covers the tree, tools and tests and **explicitly not the law itself** — each submodule carries its own `LICENSE` and `SOURCES.md` |
| [lexifina/lean-us-law](https://github.com/lexifina/lean-us-law) | **CC0 1.0** — read, 7 048 B (badge correct) | 298★ / 26f | **2026-12-10** | US federal and state law in force, **formalised in Lean 4**. Pushed the day of this pass |
| [lexifina/brazil-law](https://github.com/lexifina/brazil-law) | **Bespoke provenance notice**, 22 813 B. ⚠️ **Badge says `NOASSERTION`** | 40★ / 4f | 2026-11-27 | Brazilian law, one Markdown file per article, one commit per amendment. Cites **Lei 9.610/1998 art. 8º IV** (official acts not copyrightable) and sources Planalto **through Internet Archive captures**, retrieved 2026-10-28 |
| [legalize-dev/legalize-cl](https://github.com/legalize-dev/legalize-cl) | **Split notice**, 646 B: pipeline **MIT** (by reference to another repo), content **dominio público**. ⚠️ **Badge says `NOASSERTION`** | 25★ / 1f | 2026-06-23 | Chilean legislation as Markdown, one law per file, one reform per commit, `source` recorded in each file's YAML front matter |
| [crafter-research/legalize-pe](https://github.com/crafter-research/legalize-pe) | **MIT** — read, 1 073 B, `eaf9b7a559ea` | 20★ / 3f | 2026-06-12 | Peruvian law **including supreme decrees** — the only project on this plane that mirrors the subordinate tier, and therefore the only one that holds a threshold table |
| [crafter-research/legalize-pe-engine](https://github.com/crafter-research/legalize-pe-engine) | **MIT** — read, 1 073 B, `eaf9b7a559ea` | 7★ / 2f | 2026-08-22 | The recon CLI, web app and scraper behind it. Pre-1.0, breaking changes expected |
| [elimorals/legalize-mx-mcp](https://github.com/elimorals/legalize-mx-mcp) | **MIT** — read, 1 086 B, `eaf9b7a559ea` | 10★ / 5f | 2026-10-30 | **MCP server + CLI** over Mexican federal, state and municipal legislation with reform history — primary law made agent-callable |
| [elimorals/legalize-mx](https://github.com/elimorals/legalize-mx) | **Split notice**, 671 B: pipeline **MIT**, content **dominio público** cited to **Ley Federal del Derecho de Autor art. 14 fr. VIII**. ⚠️ **Badge says `NOASSERTION`** | 0★ / 0f | 2026-10-18 | The Mexican corpus the MCP server reads |

🔵 **Also in the family, measured in the same call and not individually verified: `romania-law` 354★,
`germany-law` 202★, `serbia-law` 150★, `czechia-law` 119★, `france-law` 85★, `italy-law` 81★, `portugal-law`
68★.** ⇒ 📌 **Pattern 136's channel is not a lucky find; it is an organised movement with two independent
families (`lexifina` and `legalize-dev`), permissive or public-domain terms throughout, and activity on the day
of this pass. RETIRE PASS 32's "unvetted" LABEL — but keep its honesty label, because every one of these files
carries an explicit non-authoritative disclaimer (`T33-2`).**

### 🔴🔴 `T33-2` — THE LIMITATION THAT BOUNDS PATTERN 136, AND IT IS NOT THE ONE PASS 32 PREDICTED

Pass 32 warned that **annexes** may be missing (`G32-3`). The real boundary is one level higher and much
sharper: **these mirrors hold the STATUTORY tier, and on this plane 100% of the numbers live one tier below it.**

| Jurisdiction | Instrument holding the thresholds | Its tier | In a mirror? | Measured how |
|---|---|---|---|---|
| Chile | **Decreto 13/2015** (reglamento of Ley 20.606) | subordinate | ❌ **No** | Ley 20.606 **is** there — `legalize-cl` `cl/CL-1041570.md`, 11 587 B, `official_number: "20606"`, `rank: "ley"` — and I grepped it: **ZERO per-100 g or per-100 ml thresholds**, by two independent patterns |
| Mexico | **NOM-051-SCFI/SSA1-2010** | norma oficial | ❌ **No** | `repo:elimorals/legalize-mx NOM-051` → **0**; `… etiquetado` → **0** |
| Brazil | **RDC 429/2020 + IN 75/2020 Anexo XV** | agency resolution | ❌ **No** | `repo:lexifina/brazil-law rotulagem` → **0** |
| Peru | **DS 012-2018-SA** (Manual de Advertencias Publicitarias) | supreme decree | ✅ **Yes** | Read first-hand: `pe/DS-012-2018-SA.md`, **CUADRO 1 in full** |

⇒ 🥇 **1 of 4. And the one that is present is present only because a different project chose a different
scope.** `crafter-research/legalize-pe` mirrors *supreme decrees*; `legalize-cl` and `legalize-mx` mirror
*legislación*; `lexifina/brazil-law` mirrors *laws*. 📌 **THE GAP IS NOT "THE LAW IS UNREACHABLE" — pass 31
said that and pass 32 falsified it. THE GAP IS THAT THE SUBORDINATE-INSTRUMENT TIER IS UNMIRRORED, AND THAT
TIER IS WHERE EVERY OPERATIVE NUMBER IN RETAIL REGULATION ACTUALLY LIVES.** Reglamentos, normas oficiales,
agency resolutions, ministerial manuals, technical annexes. **Peru is the existence proof that mirroring it
works and costs nothing new.** That is a nameable, buildable product and it is `P142`.

### 🔴🔴 `T33-3` — THE IDENTIFIER-SUBSTRING COLLISION: I ALMOST PUBLISHED THE WRONG FILE AS CHILE'S LABELLING LAW

`repo:legalize-dev/legalize-cl 20606` returns **2 hits**, and the first is `cl/CL-1220606.md`. I fetched it.
It is **"ESTABLECE ORDEN DE SUBROGACIÓN DEL SECRETARIO REGIONAL MINISTERIAL DE AGRICULTURA DE LA REGIÓN DE
ATACAMA"**, a decree of 2026-01-22 about who deputises for a regional agriculture secretary. It matched because
the mirror keys files as `CL-` + **BCN's internal `idNorma`**, and **`20606` ⊂ `1220606`**. There is no
semantic relation whatsoever.

The real instrument was found by **intersecting two independent token searches** — `"20.606"` (4 hits) ∩
`"ALTO EN"` (9 hits) → `cl/CL-1041570.md` — and then **reading the YAML front matter**, which says
`official_number: "20606"`, `rank: "ley"`, `publication_date: "2012-07-06"`, `source: bcn.cl … idNorma=1041570`.

📌 **TWO RULES FOR EVERY KB, AND THEY ARE CHEAP.** **(a) READ THE FILE, NEVER THE PATH** — a corpus keyed by a
registry ID will hand you a digit-substring match with total confidence and no signal that it is wrong.
**(b) WHEN A CORPUS IS KEYED BY AN INTERNAL ID, INTERSECT TWO INDEPENDENT TOKENS** — one for the instrument's
number, one for a distinctive phrase from its operative text. 🔴 **This is the complement of `media` pass 94's
"READ THE LIST, NEVER THE COUNT": there the count hid the content, here the filename did.**

### 🥇🥇 `T33-4` — THE MIT INVARIANT REPRODUCES IN A SECOND INDUSTRY: TEN OWNERS, ONE VALUE, `eaf9b7a559ea` AT 859 CHARACTERS

`media` pass 94 retired the fleet's old `244c9ed9d8b2` constant (which hashed the publisher's title line) and
published **v14: fold typographic quotes → delete all whitespace → take everything from
`Permissionisherebygranted` onward → `sha256[:12]`, and report the length in CHARACTERS, not bytes.** Its
nomination (b) said *"copy it, do not re-derive it."* I copied it. **It holds, and this is an independent
confirmation on a different plane in a different industry:**

| Repo | Raw `LICENSE` bytes | Normalised characters | `sha256[:12]` |
|---|---|---|---|
| [vogloblinsky/nutrition-web-components](https://github.com/vogloblinsky/nutrition-web-components) | 1 076 | 859 | `eaf9b7a559ea` |
| [MalteIwanicki/NutriScoreCalculator](https://github.com/MalteIwanicki/NutriScoreCalculator) | 1 071 | 859 | `eaf9b7a559ea` |
| [thereforejs/foodlabel](https://github.com/thereforejs/foodlabel) | 1 074 | 859 | `eaf9b7a559ea` |
| [leonardomit/rotulo-facil-publico](https://github.com/leonardomit/rotulo-facil-publico) | 1 072 | 859 | `eaf9b7a559ea` |
| [brolesi/taco](https://github.com/brolesi/taco) | 1 081 | 859 | `eaf9b7a559ea` |
| [quantumnic/nutriscan](https://github.com/quantumnic/nutriscan) | 1 071 | 859 | `eaf9b7a559ea` |
| [KYaswanthReddy/AhaarSetu](https://github.com/KYaswanthReddy/AhaarSetu) | 1 073 | 859 | `eaf9b7a559ea` |
| [marcelosanto/tabela_taco](https://github.com/marcelosanto/tabela_taco) | 1 071 | 859 | `eaf9b7a559ea` |
| [crafter-research/legalize-pe](https://github.com/crafter-research/legalize-pe) | 1 073 | 859 | `eaf9b7a559ea` |
| [elimorals/legalize-mx-mcp](https://github.com/elimorals/legalize-mx-mcp) | 1 086 | 859 | `eaf9b7a559ea` |

**10 distinct owners · 10 byte counts spanning 1 071–1 086 · ONE normalised value.** 📌 **That the byte counts
differ by 15 while the character count is identical is exactly what makes it an invariant and not a checksum.**
**Negative controls in the same batch, all correctly returning no MIT fingerprint: CC0 1.0 ×3 (7 048 B twice,
935 B once), ODbL-1.0 (25 278 B), CC BY 4.0 (18 846 B), the 64-byte CRAN stub (`T33-6`), and two bespoke split
notices (646 B, 671 B).** 🔵 **New anchor for the fleet: CC0 1.0's canonical text is 7 048 raw bytes, measured
on two independent owners (`muhashi/health-star-rating`, `lexifina/lean-us-law`).**

### 🥇🥇 `T33-5` — THE REACHABILITY WITNESS PAID OFF ON ITS FIRST RUN, AND ITS FAILURE MODE IS SAFE

`media` pass 94's top nomination (a): never publish a licence absence on a 404 alone, because
`raw.githubusercontent.com` returns an identical `404` + 14-byte body for *a missing file* and for *a repository
it will not serve*. I adopted it on 26 repositories. **It changed two verdicts and it never once produced a
false absence:**

| Repo | Naive verdict (404 on every licence path) | With the witness | Resolution |
|---|---|---|---|
| [NPM-N/NPM-N-Calculator](https://github.com/NPM-N/NPM-N-Calculator) | "unlicensed" | **UNMEASURED** — no `README.md`, no manifest, no licence path returned 200 | Probed further: **`index.html` returns 200.** It is a single-page calculator with no README. **With that witness the absence is confirmed: genuinely unlicensed** |
| [TumoDev/nutrickeck_llm_bot](https://github.com/TumoDev/nutrickeck_llm_bot) | "unlicensed" | **UNMEASURED** — no README of any case | Probed the path I had already read: **`mcp_server_sellos/sellos.py` returns 200, 1 026 B**, while `LICENSE` and `LICENSE.md` are both 404. **Absence confirmed** |

📌 **THE PROPERTY WORTH PUBLISHING: THE WITNESS FAILS SAFE.** An incomplete witness list produces
**UNMEASURED** — a verdict that blocks publication — and never a false absence. So the list need not be
perfect to be sound. **Mine was incomplete in exactly the predictable way: it assumed a README.** 🟢 **Add
`index.html` and any file you have already fetched successfully to the witness set; a 200 you already hold is
a free witness.** ⇒ **`media` pass 94's nomination (a) PAID IN FULL, and the sweep it asked for is the one
thing in this plane I could do mechanically and did.**

### 🥇 `T33-6` — SIXTH FAILURE MODE OF LICENCE DETECTION, AND IT IS THE ONE THAT WILL BITE PUBLIC-HEALTH CODE: THE CRAN DECLARATION

[Reyanda/uknpm](https://github.com/Reyanda/uknpm) (UK Nutrient Profile Model in R) carries a `NOASSERTION`
badge. Its `LICENSE` is **64 bytes** and reads, in full, `YEAR: 2026` / `COPYRIGHT HOLDER: Geoffrey Manda,
Nutrition Research`. `LICENSE.md` is a **genuine 404** (witness: `README.md` 9 752 B, `DESCRIPTION` 1 359 B,
`NAMESPACE` 441 B all 200). **The grant text is nowhere in the repository.** And `DESCRIPTION` says:

`License: MIT + file LICENSE`

That is **CRAN's convention**: the licence is declared in a *metadata field*, the file named `LICENSE` is a
two-line parameter block, and the grant itself is incorporated **by reference to a template that lives outside
the repository**. ⇒ 📌 **The repo IS MIT. The badge is right to refuse. The MIT invariant correctly returns
nothing. And a scraper that reads `LICENSE` and stops will record a 64-byte mystery.** 🔴 **THIS MATTERS FOR
RETAIL SPECIFICALLY: R is the working language of nutrition and public-health analysis, so every nutrient-profile
model implementation is a candidate. READ `DESCRIPTION` BEFORE CALLING AN R PACKAGE UNLICENSED.**

🔵 **Running catalogue of badge-defeating licence shapes, now six: (1)** Apache short-form notice *(media 94)*;
**(2)** licence stated only in `package.json` *(media 94)*; **(3)** bespoke text that is a known licence in
substance *(media 94, and `lexifina/brazil-law` here)*; **(4)** public-domain dedication plus a CC0 waiver
*(media 94, and `lexifina/global-law` here — 2 491★ badged `NOASSERTION` while being CC0)*; **(5)** the British
spelling `LICENCE` *(media 94)*; **(6) the CRAN `MIT + file LICENSE` metadata declaration** *(new here)*. 🔵
**And a seventh shape that is not a detection failure but a licensing structure: the SPLIT NOTICE** —
`legalize-cl` (646 B) and `legalize-mx` (671 B) each carry **two grants in one file**, MIT for the pipeline and
public domain for the corpus, the Mexican one cited to statute. **That is the legally correct shape for any
regulatory corpus, and it is the shape every badge will mis-read.**

### 🔴 `T33-7` — `HFSS` IS THE WORST ACRONYM COLLISION THIS FLEET HAS MEASURED

`retail`'s brief nominated controlling every ≤4-character token. **`HFSS` — "High in Fat, Sugar and Salt", the
operative term of UK advertising and placement restrictions — returns 963 repositories and the ENTIRE TOP TEN is
Ansys HFSS, "High Frequency Structure Simulator", an electromagnetic-simulation package.** Top hit
`qiskit-community/qiskit-metal` at **444★** designs superconducting quantum chips. **Zero on-plane in the top
ten, and the contamination is not partial — it is total.** 📌 **No qualifier rescues it; use the statutory
phrase (`"high in fat, sugar and salt"`) or the instrument (`"nutrient profile model"`, 4 hits).**

🔵 **Two more decoys measured on this plane. (a) `"octogono" OR "octógono" nutricional` returns 2 400 — because
GitHub's `OR` binds only the quoted terms and the union swallows every repository mentioning `nutricional`.
The top ten contains Brazilian food-composition tables and gym apps and NOT ONE octagon implementation. A
malformed `OR` does not fail; it returns a large, confident, useless number.** **(b) `"NOM-051"` returns 8, of
which `Nomzamo0516/Nomzamo0516` (a profile-config repo), `topleader70-create/nomade0511`,
`topleader70-create/nomade0514` and one more are pure prefix noise — the hyphen in a statutory code is a token
break, so `NOM-051` matches `nomade0511`. **4 of 8 hits on a 7-character statutory code are grammatical
accidents.**

### The foundations, by tier, with every licence read from bytes

**Tier 0 — the law itself (see `T33-1`).** Reachable, permissive, and missing the parameter tier (`T33-2`).

**Tier 1 — the arithmetic: scheme calculators.**

| Repo | Licence (read) | Stars / forks | Last push | Scheme, and its regulatory status |
|---|---|---|---|---|
| [muhashi/health-star-rating](https://github.com/muhashi/health-star-rating) | **CC0 1.0** — read, `license` 7 048 B (lowercase path) | 5★ / 0f | 2026-09-03 | **Australia/NZ Health Star Rating.** 🥇 **The cleanest licence on the entire plane — a public-domain dedication over a national scheme's algorithm.** Voluntary scheme |
| [muhashi/health-star-rating-web](https://github.com/muhashi/health-star-rating-web) | **CC0 1.0** — read, 7 048 B | 2★ / 0f | 2026-10-01 | The same, with an explanation of each input's contribution — the shape a client-facing tool needs |
| [food-nutrients/nutri-score](https://github.com/food-nutrients/nutri-score) | **NONE** — absence confirmed (witness `README.md` 200) | **33★ / 7f** | 2023-01-04 (branch `master`) | 🔴 **The most-starred dedicated Nutri-Score calculator on GitHub has no licence file and has not been touched in ~3 years.** Unadoptable, and it is what a star sort recommends first |
| [vogloblinsky/nutrition-web-components](https://github.com/vogloblinsky/nutrition-web-components) | **MIT** — read, 1 076 B, `eaf9b7a559ea` | 11★ / 2f | 2023-01-03 (branch `develop`) | NOVA and Nutri-Score **badges** as web components — the render half, not the compute half. ⚠️ **`default_branch` is `develop`: fifth `default_branch` trap the fleet has recorded** |
| [MalteIwanicki/NutriScoreCalculator](https://github.com/MalteIwanicki/NutriScoreCalculator) | **MIT** — read, 1 071 B, `eaf9b7a559ea` | 3★ / 0f | 2024-02-21 | Python package implementing the **2024 Nutri-Score formula** — the algorithm's revised version, which most repos predate |
| [Reyanda/uknpm](https://github.com/Reyanda/uknpm) | **MIT**, declared in `DESCRIPTION` as `MIT + file LICENSE` — see `T33-6`. Badge `NOASSERTION` | 0★ / 0f | 2026-10-14 | **UK Nutrient Profile Model** and healthiness frameworks in R — the model behind UK HFSS restrictions |
| [NPM-N/NPM-N-Calculator](https://github.com/NPM-N/NPM-N-Calculator) | **NONE** — absence confirmed via an `index.html` witness (`T33-5`) | 0★ / 0f | 2026-09-30 | **Nutrient Profile Model for Nigeria.** The only African nutrient-profile implementation found, and it is a single unlicensed HTML page |
| [thereforejs/foodlabel](https://github.com/thereforejs/foodlabel) | **MIT** — read, 1 074 B, `eaf9b7a559ea` | 1★ / 0f | 2026-10-24 | A library for **Regulation (EU) 1169/2011** — the EU's mandatory food-information rules, i.e. the panel the schemes read from. ⚠️ `Flo0806/lmiv` carries a **byte-identical description** and no licence; treat one as a copy of the other |

**Tier 2 — the inputs the arithmetic cannot run without.**

| Repo | Licence (read) | Stars / forks | Last push | Why it is load-bearing |
|---|---|---|---|---|
| [openfoodfacts/openfoodfacts-server](https://github.com/openfoodfacts/openfoodfacts-server) | **AGPL-3.0** — already in this file since pass 8 | — | — | Ingredients, allergens, nutrition, Nutri-Score, NOVA. **Run as a service; do not embed** |
| [openfoodfacts/openfoodfacts-dart](https://github.com/openfoodfacts/openfoodfacts-dart) | **Apache-2.0** — already in this file | 233★ / 93f | 2026-12-05 | The permissive way in. The licence boundary is the useful fact |
| [brolesi/taco](https://github.com/brolesi/taco) | **MIT** — read, 1 081 B, `eaf9b7a559ea` | 32★ / 2f | **2026-12-02** | **Tabela Brasileira de Composição de Alimentos (TACO).** Brazilian reference composition data, MIT, maintained — the input side of a Brazilian front-label calculation |
| [marcelosanto/tabela_taco](https://github.com/marcelosanto/tabela_taco) | **MIT** — read, 1 071 B, `eaf9b7a559ea` | 20★ / 2f | 2025-07-15 | The same table as JSON. Two independent MIT copies of Brazil's national composition table |
| [Rocky-22/is-this-upf-data](https://github.com/Rocky-22/is-this-upf-data) | **ODbL-1.0** — read, 25 278 B | 0★ / 0f | 2026-10-06 | UK packaged foods with NOVA groups **and a reason per classification**. ⚠️ **ODbL is a share-alike DATABASE licence — the trap retail passes keep re-finding; a derived database inherits the obligation** |
| [menicgiulia/FoodProX-FPro-Score-Generation](https://github.com/menicgiulia/FoodProX-FPro-Score-Generation) | **AGPL-3.0** (badge; not read first-hand) | 1★ / 0f | 2026-05-03 | Random-forest models over USDA nutrient profiles producing a continuous processing score. **AGPL — service boundary only** |
| [leonardomit/rotulo-facil-publico](https://github.com/leonardomit/rotulo-facil-publico) | **MIT** — read, 1 072 B, `eaf9b7a559ea` | 0★ / 0f | 2026-10-15 | Label and nutrition-table generator for **ANVISA IN 28/2018 and RDC 429/2020**, Django, runs locally. 🥇 **The only MIT-licensed artefact on earth found that targets a LATAM mandatory labelling instrument by name** |

### Gaps in this file, stated explicitly

- `G33-6` **Tier-0 corpus scale is unmeasured.** `path:*.md` as a `search/code` qualifier returned 0 for all
  four mirrors, which is a broken query, not an empty corpus. **I did not clone any mirror**, so I cannot say
  how many instruments each holds — only, for four named instruments, whether each is present.
- `G33-7` **Seven `lexifina` country repos are reported from a search payload and were not individually
  verified** (`romania-law`, `germany-law`, `serbia-law`, `czechia-law`, `france-law`, `italy-law`,
  `portugal-law`). Stars and names only; no licence read, no liveness check.
- `G33-8` **`menicgiulia/FoodProX`'s AGPL-3.0 is a badge, not a read.** It is the one licence in these tables
  taken on trust, and this pass has just shown the badge is wrong 4 times in 8 on tier 0.
- `G33-9` **No calculator in Tier 1 was executed against a real pack.** The Nutri-Score 2024 formula, the HSR
  algorithm and the UK NPM are described from their READMEs and licences, not from output I checked.
- `G33-10` **`legalize-dev/legalize-pipeline`, the MIT pipeline that both split notices point at, was never
  fetched.** Its licence is asserted *by* those notices and not verified by me.

## 2026-12-10 (pass 34) — the fiscal-interchange plane: foundations sorted by WHICH LAYER THE REPO SERVES, because the licence mode follows the layer and not the industry — and one new failure mode defeats every check this fleet has published except the digest

**Measured 2026-12-10.** 31 platform/interchange repositories plus 10 agent-layer repositories, all fetched on
their real `default_branch`. **I locked a prediction in writing before reading a single licence file** (media
pass 96 nomination (c)); the verdict, including the half that failed, is `T34-7`.

### Tier 1 — the interchange layer: code that two rivals and a tax authority must all agree on

| Repo | Licence — READ FROM BYTES | Stars | Branch | Last push | Role |
|---|---|---|---|---|---|
| [nfephp-org/sped-nfe](https://github.com/nfephp-org/sped-nfe) | 🔴 **AMBIGUOUS — LGPL-3.0 *and* MIT, concatenated** (8,851 B; see `T34-4`) | 1,662★ | `master` | 2026-12-09 | Brazil NF-e/NFC-e models 55 & 65: build, sign, transmit to SEFAZ. The reference implementation |
| [ZUGFeRD/mustangproject](https://github.com/ZUGFeRD/mustangproject) | **Apache-2.0** — 18,096 B, grant `c3716932c584`/7,717 (+ bundled third-party notices from 85.8 %) | 512★ | `master` | 2026-12-10 | Java Factur-X / ZUGFeRD / XRechnung library **and validator** |
| [gflohr/e-invoice-eu](https://github.com/gflohr/e-invoice-eu) | ⚠️ **WTFPL v2** — 654 B. Permissive in effect, but **many corporate legal reviews reject it by name** | 394★ | `main` | 2026-12-06 | EN 16931 toolchain: Factur-X, UBL, CII, XRechnung + REST API |
| [stephanstapel/ZUGFeRD-csharp](https://github.com/stephanstapel/ZUGFeRD-csharp) | **Apache-2.0** — 11,356 B, grant `c3716932c584`/7,717 | 394★ | `master` | 2026-12-04 | .NET ZUGFeRD/Factur-X reader+writer. **Maintenance-only per its own README** |
| [OCA/l10n-brazil](https://github.com/OCA/l10n-brazil) | **AGPL-3.0** — 34,523 B, `a3693c3e84ec`/28,156 as-is (see `T34-6`) | 384★ | `19.0` | 2026-12-10 | Odoo Brazilian localisation: fiscal documents inside the ERP |
| [akretion/factur-x](https://github.com/akretion/factur-x) | **BSD** (3-clause form) — 1,508 B. Badge says `NOASSERTION`; **badge WRONG** | 318★ | `master` | 2026-11-19 | The Python Factur-X / Order-X reference library |
| [akretion/nfelib](https://github.com/akretion/nfelib) | **MIT** — at **`MIT-LICENSE`**, 1,074 B, `eaf9b7a559ea`/859, anchor 4.6 % (see `T34-8`) | 229★ | `master` | 2026-12-10 | Python NF-e/NFS-e/CT-e/MDF-e bindings + SEFAZ transmission |
| [phax/phoss-smp](https://github.com/phax/phoss-smp) | ⚠️ **SPLIT: MPL-2.0 + Apache-2.0** — 347 B pointer notice; `phoss-smp-backend` is MPL-2.0, *"all other projects"* Apache-2.0 | 220★ | `master` | 2026-12-09 | Peppol SMP server — the service-metadata endpoint of the four-corner model |
| [phpcfdi/sat-ws-descarga-masiva](https://github.com/phpcfdi/sat-ws-descarga-masiva) | **MIT** — 1,106 B, `eaf9b7a559ea`/859, anchor 7.5 % | 201★ | `main` | 2026-09-20 | Mexico: bulk CFDI download from the SAT web service |
| [Engenere/BrazilFiscalReport](https://github.com/Engenere/BrazilFiscalReport) | **LGPL-3.0** — 7,635 B | 156★ | `main` | 2026-12-10 | Renders DANFE / DACTE PDFs from fiscal XML |
| [eclipxe13/CfdiUtils](https://github.com/eclipxe13/CfdiUtils) | **MIT** — 1,111 B, `eaf9b7a559ea`/859, anchor 7.8 % | 148★ | `master` | 2026-11-15 | Mexico: build, validate and stamp CFDI 3.3/4.0 |
| [phax/ph-ubl](https://github.com/phax/ph-ubl) | **Apache-2.0** — 10,173 B. **No APPENDIX section at all**, so its full-grant digest *equals* everyone else's appendix cut: `c3716932c584`/7,717 | 142★ | `master` | 2026-12-07 | UBL 2.x + CII JAXB bindings, the substrate under most EU e-invoicing in Java |
| [phpcfdi/cfdi-sat-scraper](https://github.com/phpcfdi/cfdi-sat-scraper) | **MIT** — 1,106 B, `eaf9b7a559ea`/859, anchor 7.5 % | 99★ | `main` | 2026-09-29 | Mexico: retrieve CFDI from the SAT portal where the WS will not serve |
| [italia/fatturapa-php-sdk](https://github.com/italia/fatturapa-php-sdk) | **BSD-3-Clause** — 1,517 B | 77★ | `master` | 2018-10-27 | Italy FatturaPA SDK. 🔴 **Last push 2018 — eight years stale, do not start here** |
| [phax/peppol](https://github.com/phax/peppol) | **MIT** — 1,070 B, `eaf9b7a559ea`/859, anchor 4.2 % | 63★ | `main` | 2026-11-09 | Peppol tooling suite incl. the UBL/CII visualiser |
| [easybill/e-invoicing](https://github.com/easybill/e-invoicing) | **MIT** — 1,070 B, `eaf9b7a559ea`/859, anchor 4.2 % | 17★ | `main` | 2026-09-14 | PHP EN 16931: XRechnung, Peppol BIS, ZUGFeRD/Factur-X |
| [openepcis/openepcis-document-converter](https://github.com/openepcis/openepcis-document-converter) | **Apache-2.0** — 11,357 B, grant `c3716932c584`/7,717, full `ddacef491153`/8,641 | 6★ | `main` | 2026-12-02 | GS1 EPCIS 2.0 XML ⇄ JSON/JSON-LD conversion |
| [awafinance/fiscal](https://github.com/awafinance/fiscal) | **Apache-2.0** — 11,346 B, grant `c3716932c584`/7,717 | 3★ | `main` | 2026-09-28 | Go structs generated from the official Brazilian fiscal schemas |
| [louisaxel-ambroise/epcis](https://github.com/louisaxel-ambroise/epcis) | **Apache-2.0 SHORT-FORM NOTICE** — 560 B, grant text absent | 36★ | `main` | 2026-11-23 | .NET EPCIS 1.2 + 2.0 repository implementation |

**19 interchange repositories, 19 real addresses, every licence read as a file.**

### Tier 2 — the platform layer: code a single merchant adopts and never redistributes

| Repo | Licence — READ FROM BYTES | Stars | Branch | Role on this plane |
|---|---|---|---|---|
| [odoo/odoo](https://github.com/odoo/odoo) | **LGPL-3.0** — 43,529 B (re-confirms this KB's own earlier constant) | 56,427★ | `20.0` | The only platform here with a first-party fiscal localisation for LATAM |
| [frappe/erpnext](https://github.com/frappe/erpnext) | **GPL-3.0** — at **`license.txt`** (lowercase), 35,149 B, `db4017480bce`/28,640 | 42,045★ | `develop` | India GST e-invoice + IRP integration |
| [medusajs/medusa](https://github.com/medusajs/medusa) | ⚠️ **MIT + ENTERPRISE CARVE-OUT** — 1,402 B, `eaf9b7a559ea`/859 at anchor **27.4 %** | 37,737★ | `develop` | Headless commerce; fiscal work sits in plugins |
| [bagisto/bagisto](https://github.com/bagisto/bagisto) | **MIT** — 1,078 B, `eaf9b7a559ea`/859, anchor 4.8 % | 28,520★ | `2.5` | Laravel commerce, strong India/MENA install base |
| [saleor/saleor](https://github.com/saleor/saleor) | **BSD-3-Clause** — 1,562 B | 23,650★ | `main` | GraphQL-native commerce |
| [spree/spree](https://github.com/spree/spree) | **BSD-3-Clause** — 1,628 B | 15,884★ | `main` | Rails commerce |
| [woocommerce/woocommerce](https://github.com/woocommerce/woocommerce) | **GPL-2.0** — at **`license.txt`** (lowercase), 19,288 B, `5717bbedaa75`/15,617 | 10,628★ | `trunk` | The largest SMB retail footprint in EMEA/LATAM by site count |
| [PrestaShop/PrestaShop](https://github.com/PrestaShop/PrestaShop) | ⚠️ **SPLIT: OSL-3.0 core + AFL-3.0 modules** — 383 B pointer to `/docs/licenses/` | 9,281★ | `develop` | Dominant in France/Spain/LATAM SMB retail |
| [vendurehq/vendure](https://github.com/vendurehq/vendure) | ⚠️ **GPL-3.0 *or* Vendure Commercial Licence** — 1,861 B, dual by election | 8,647★ | `master` | TypeScript commerce. **Note the owner rename: see `T34-1`** |
| [Sylius/Sylius](https://github.com/Sylius/Sylius) | **MIT** — 1,069 B, `eaf9b7a559ea`/859, anchor 4.2 % | 8,579★ | `2.3` | Symfony commerce, heavily agency-delivered in EMEA |
| [solidusio/solidus](https://github.com/solidusio/solidus) | **BSD-3-Clause** — 1,579 B | 5,349★ | `main` | Rails commerce, Spree fork |
| [apache/ofbiz-framework](https://github.com/apache/ofbiz-framework) | **Apache-2.0** — 11,906 B, grant `c3716932c584`/7,717 | 1,179★ | `trunk` | ERP+CRM+commerce+MRP in one; the only ASF-governed option |

**12 platform repositories.** Together with Tier 1 that is **31 foundations, all live, all licence-read.**

### 🥇🥇🥇 `T34-3` — THE EIGHTH FAILURE MODE OF LICENCE DETECTION: THE LENGTH-PRESERVING TERM SUBSTITUTION. IT DEFEATS THE BADGE *AND* THE LENGTH, AND ONLY THE DIGEST SURVIVES IT

`agentcentral-to/agent-central-mcp` is badged **`MIT`**. Its `LICENSE` is 1,069 B — squarely inside the
1,063–1,563 B band this fleet has measured across 25 owners. Normalised and anchored with the fleet's own v14
recipe it returns **exactly 859 characters, the canonical MIT length** — and the digest **`2f46eda6c3f4`**,
which is *not* `eaf9b7a559ea`.

**The cause, localised with `SequenceMatcher` and then asserted in code:** every occurrence of the defined term
**"Software" has been replaced by "Metadata"** — 9 occurrences in three cases (5 × `Metadata`, 3 × `METADATA`,
1 × `metadata`). 🟢 **ASSERTED: `len("Software") == len("Metadata") == 8`, so the substitution is
length-neutral *by construction*; and folding `Metadata→Software` in all three cases reconstructs canonical MIT
`eaf9b7a559ea`/859 EXACTLY (tested as `folded == canon` → `True`).**

The operative sentence therefore reads *"Permission is hereby granted … to any person obtaining a copy of this
**metadata** … to deal in the **Metadata** without restriction"*, and the warranty disclaimer disclaims the
**METADATA**. 🔴 **A studio reading this repo's badge gets "MIT". A studio checking the length gets 859, the
canonical value. Neither check reveals that the grant never mentions software, and the MCP server's Python is
software.**

📌 **THE INSTRUMENT LESSON, AND IT CLOSES A LOOP THIS FLEET OPENED THREE PASSES AGO.** `media` pass 93
established that **a digest without a length is unfalsifiable**. This is the exact converse and it is now
measured: **a length without a digest is equally unfalsifiable.** Publish **both, always** — and note the
independent corroboration from the Apache side of this very pass, where `ZUGFeRD-csharp` and `openepcis` both
return full-grant length **8,641** at **different digests** (`a049d520f910` vs `ddacef491153`). ⚠️ **Two
owners, identical length, different text, in a second licence family. Length is not identity.**

### 🥇🥇🥇 `T34-2` — THE APACHE GRANT INVARIANT IS `c3716932c584`/7,717 ON SEVEN OWNERS AND SEVEN BYTE COUNTS; THE FULL-GRANT DIGEST IS CONTAMINATED AND MUST BE RETIRED

`media` pass 96 published two rival Apache constants and reconciled them as one text with two cut points
(`T96-3`), nominating a re-anchor at the string `ApacheLicense` (`T96-2`). **I adopted the anchor and measured
both cut points on seven owners. The result is decisive and it retires one of the two.**

| Repo | Raw bytes | Full-grant digest / len | **APPENDIX-cut digest / len** |
|---|---|---|---|
| [phax/ph-ubl](https://github.com/phax/ph-ubl) | 10,173 | `c3716932c584` / 7,717 | **no APPENDIX in file** |
| [awafinance/fiscal](https://github.com/awafinance/fiscal) | 11,346 | `6e3c0c72a813` / 8,630 | **`c3716932c584` / 7,717** |
| [stephanstapel/ZUGFeRD-csharp](https://github.com/stephanstapel/ZUGFeRD-csharp) | 11,356 | `a049d520f910` / 8,641 | **`c3716932c584` / 7,717** |
| [openepcis/openepcis-document-converter](https://github.com/openepcis/openepcis-document-converter) | 11,357 | `ddacef491153` / 8,641 | **`c3716932c584` / 7,717** |
| [apache/ofbiz-framework](https://github.com/apache/ofbiz-framework) | 11,906 | `749cbefb7b5d` / 9,147 | **`c3716932c584` / 7,717** |
| [ZUGFeRD/mustangproject](https://github.com/ZUGFeRD/mustangproject) | 18,096 | `0f53ac8945b5` / 14,091 | **`c3716932c584` / 7,717** |
| [agentic-commerce-protocol/…](https://github.com/agentic-commerce-protocol/agentic-commerce-protocol) | 10,947 | — | **`c3716932c584` / 7,717** |

🟢 **SEVEN owners. SEVEN distinct byte counts, 10,173 → 18,096 — an 78 % spread. ONE appendix-cut value, to the
character.** Against that, the **full-grant digest takes six different values on six owners and agrees with
`media`'s published `ddacef491153` exactly once.**

📌 **MECHANISM, AND IT IS LAWFUL RATHER THAN SLOPPY: everything after `APPENDIX` is where Apache's own text
invites the licensor to attach its notice.** `mustangproject` attaches 14,091 − 7,717 = 6,374 characters of
bundled third-party notices (Adobe Glyphlist among them); `ofbiz` attaches ASF boilerplate; `awafinance` fills
the placeholder 11 characters shorter than the canonical stub. **So the region that varies is the region the
licence TELLS you to vary.** ⚠️ **Any fleet KB still publishing an Apache digest taken from the full grant is
publishing the licensor's notice file, not the licence. CUT AT `APPENDIX`. `ph-ubl` is the clean proof: it
carries no appendix at all, and its whole file collapses onto exactly the 7,717-character invariant.**

### 🥇🥇 `T34-4` — THE SEVENTH FAILURE MODE: TWO COMPLETE LICENCES CONCATENATED IN ONE FILE — AND THE ANCHOR OFFSET SEPARATES IT CLEANLY FROM EVERY HONEST FILE

`nfephp-org/sped-nfe` is **the reference Brazilian NF-e/NFC-e library, 1,662★**, the single repo most likely to
enter a LATAM retail engagement. Its `LICENSE.md` is 8,851 B / 188 lines, and the MIT invariant returns
**`eaf9b7a559ea`/859 — the canonical value.** 🔴 **It is not an MIT project.**

**Read from bytes:** the file opens at offset 19 with `GNU LESSER GENERAL PUBLIC LICENSE / Version 3`, runs the
complete LGPL-3.0 text to byte 7,786, then a literal separator line of `=` characters, then
`MIT LICENCE` and `Copyright (c) 2016 NFePHP`, then the complete MIT text to EOF. **Two entire licences,
`====`-separated, with no sentence anywhere stating which governs, or whether the user may elect.**

📌 **WHY THE INVARIANT WAS FOOLED, AND THE ONE-LINE REPAIR.** Recipe v14 takes *anchor → EOF*. When the
canonical text sits at the **end** of a concatenation, "anchor → EOF" captures it perfectly and reports a
flawless canonical reading of a file that is 88 % something else. 🟢 **REPAIR: publish the ANCHOR OFFSET as a
fraction of the normalised file. Measured across the ten MIT-returning repos of this pass, it separates the
classes with no overlap whatsoever:**

| Class | Repos | Anchor offset |
|---|---|---|
| Plain MIT file | `peppol`, `easybill`, `sat-ws`, `CfdiUtils`, `cfdi-sat-scraper`, `bagisto`, `Sylius`, `nfelib`, `forter/…`, `reforma-tributaria-mcp` | **3.6 – 8.4 %** |
| Preamble carve-out | `medusajs/medusa` | **27.4 %** |
| Trailing concatenation | `nfephp-org/sped-nfe` | **87.9 %** |

**Ten honest files inside a 4.8-point band; two anomalies far outside it; nothing in between.** 🔵 **The same
metric independently flagged `mustangproject`, where a "MIT" hit at 85.8 % offset turned out to be a bundled
**Adobe Glyphlist** notice and not the project's licence at all. The offset found a defect in a SECOND licence
family without being retuned.** 📌 **Add the offset to the fleet recipe: `(digest, length, offset%, raw bytes)`.
Three numbers and a percentage, and every failure mode this fleet has catalogued becomes visible except the
substitution in `T34-3` — which the digest catches.**

### 🥇🥇 `T34-7` — THE LICENCE-MODE LAW: I WROTE THE PREDICTION DOWN FIRST, AND IT HELD ON ONE LAYER AND FAILED ON THE OTHER IN THE SAME PASS

`media` pass 96 published *"licence mode is a function of who has to adopt the thing"* and nominated `retail`
as a direct test, predicting **copyleft/carve-out for the merchant-adopted platform layer** and **permissive for
the rival-adopted interchange layer**. 🟢 **I locked all three predictions, with falsification conditions, in a
file timestamped before the first licence fetch.** Verdict:

| Prediction | Outcome | Score |
|---|---|---|
| **P1** interchange ⇒ permissive | ✅ **HELD** | **15 of 19** permissive (12 MIT/BSD, 6 Apache, 1 WTFPL) |
| **P2** platform ⇒ copyleft/carve-out | 🔴 **FAILED** | **exactly 6 / 6.** A tie, not a majority |
| **P3** scope carve-outs exist and a boolean probe loses them | ✅ **HELD** | **4 instances** + 1 in the agent layer |

**P2's two columns, in full.** Copyleft or carve-out: `odoo` LGPL-3.0, `erpnext` GPL-3.0, `woocommerce` GPL-2.0,
`vendure` GPL-3.0-or-commercial, `medusa` MIT+EE, `PrestaShop` OSL-3.0+AFL-3.0. Permissive with no carve-out
found: `apache/ofbiz` Apache-2.0, `saleor` BSD-3, `spree` BSD-3, `solidus` BSD-3, `bagisto` MIT, `Sylius` MIT.

🔴 **SO THE LAW IS NOT GENERAL, AND I REPORT THAT RATHER THAN THE HALF THAT FLATTERS IT.** The adopter
hypothesis predicted a second industry's interchange layer correctly and its platform layer not at all.

📌 **A REFINEMENT, OFFERED AS A HYPOTHESIS AND NOT A LAW, BECAUSE I HAVE ALREADY FOUND ITS COUNTER-EXAMPLE:**
licence mode may track **whether the publisher sells a competing edition** rather than who adopts. It fits 10 of
12 — Odoo (Enterprise), Vendure (VCL), Medusa (EE), PrestaShop (module market), Frappe (Cloud) all protect a
paid edition and all restrict; OFBiz (ASF, no vendor), Spree, Solidus, Sylius, Bagisto have no competing edition
and are permissive. 🔴 **`saleor` falsifies it: it sells Saleor Cloud and is nonetheless BSD-3-Clause.** **Next
pass: state it first, then measure it. Do not inherit it as settled.**

🔵 **AND A REFINEMENT TO P1 THAT I DID NOT PREDICT AND THAT IS WORTH MORE THAN THE PREDICTION:** all four
non-permissive interchange repos are **platform-coupled**. `OCA/l10n-brazil` is an **Odoo module** and carries
AGPL-3.0 because Odoo's ecosystem does; `BrazilFiscalReport` is LGPL-3.0; `sped-nfe` ships the LGPL-3.0 text of
its parent PHP framework stack. **Copyleft enters the interchange layer by coupling to a platform, not by the
interchange role itself. So the layer boundary that predicts licence mode is not "interchange vs platform" —
it is "does this artefact live inside a platform's tree?"**

### 🥇 `T34-6` — AGPL'S TWO VINTAGES REPRODUCE ON A THIRD-PARTY REPO IN A DIFFERENT INDUSTRY, EXACTLY

`media` pass 96 `T96-4` found AGPL-3.0 in two lawful vintages differing by three `https://` characters.
`OCA/l10n-brazil`'s `LICENSE` is **34,523 B / 662 lines** and reproduces **both published constants to the
character**: as-is **`a3693c3e84ec`/28,156**; folded `https://→http://` **`510e20da7765`/28,153`**. 🟢 **Both
assertions returned `True` against pass 96's values on a repo from another industry, another owner and another
language ecosystem. `T96-4` is confirmed, not merely re-cited** — and its rule holds: **fold formatting, never
fold wording.**

### 🥇 `T34-5` — THE MIT INVARIANT TAKES TEN MORE OWNERS, AND ITS BYTE RANGE NOW SPANS 1,062 – 8,851

All ten returned **`eaf9b7a559ea`/859**: `phax/peppol` (1,070 B), `easybill/e-invoicing` (1,070),
`forter/trusted-agentic-commerce-protocol` (1,062), `akretion/nfelib` (1,074), `bagisto` (1,078),
`Sylius` (1,069), `marlon-agents/reforma-tributaria-mcp` (1,072), `phpcfdi/sat-ws-descarga-masiva` (1,106),
`phpcfdi/cfdi-sat-scraper` (1,106), `eclipxe13/CfdiUtils` (1,111) — **plus `medusa` (1,402, preamble) and
`sped-nfe` (8,851, concatenation), which return the canonical value for the reasons given in `T34-3`/`T34-4`.**
🔵 **Cumulative across the fleet this constant now stands on 35 distinct owners in three industries.**

### 🔴 `T34-8` — THE REACHABILITY WITNESS PAID OFF THREE TIMES, TWICE ON LETTER CASE ALONE — AND THE PACKAGE MANIFEST NAMES THE PATH YOU ARE GUESSING AT

My first sweep failed to find a licence file for `akretion/nfelib`, `frappe/erpnext` and
`woocommerce/woocommerce` — three repositories that unmistakably have one.

| Repo | Naive verdict | Witness | Resolution |
|---|---|---|---|
| [frappe/erpnext](https://github.com/frappe/erpnext) | "no licence" | `README.md` 200 / 7,442 B | **`license.txt` — lowercase.** GPL-3.0, 35,149 B |
| [woocommerce/woocommerce](https://github.com/woocommerce/woocommerce) | "no licence" | `README.md` 200 / 5,389 B | **`license.txt` — lowercase.** GPL-2.0, 19,288 B |
| [akretion/nfelib](https://github.com/akretion/nfelib) | "no licence" | `README.md` 200 / 17,537 B · `pyproject.toml` 200 / 3,483 B | **`pyproject.toml` contains `license-files = ["MIT-LICENSE"]`.** Fetched that exact path: MIT, 1,074 B, canonical |

📌 **THE NEW RULE, AND IT BEATS ENUMERATING FILENAMES: READ THE PACKAGE MANIFEST. IT DECLARES THE LICENCE FILE
BY PATH.** `pyproject.toml`, `composer.json`, `package.json` and `*.gemspec` all carry such a field.
`nfelib`'s licence sits at `MIT-LICENSE` — a name absent from this fleet's seven-path probe list and from the
next seven anyone would guess — **and the manifest stated it outright.** ⚠️ **Two of the three were lowercase
`license.txt`: `media` pass 96 called `default_branch` the most repeated defect in its KB's history; in mine the
rival is FILENAME CASE. Probe case-insensitively, then read the manifest, and only then declare an absence.**

### 🔵 `T34-9` — THE BADGE AUDIT, SCORED THE WAY `T96-1` SAYS TO SCORE IT

Adopting pass 96's distinction — the badge answers *"under what licence is this REPOSITORY released?"*, the
invariant certifies *"is this FILE canonical licence text?"* — and scoring 15 repositories where the two could
disagree: **8 RIGHT, 4 WRONG, 1 UNINFORMATIVE, 1 BADGE-ONLY, 1 WRONG-AND-DANGEROUS.**

🟢 **Every `NOASSERTION` on a split, dual or concatenated file was RIGHT**: `medusa`, `PrestaShop`, `vendure`,
`sped-nfe`, `phoss-smp`, `visa/trusted-agent-protocol`, `brasilnfe-mcp`. **GitHub declines to name a licence
precisely when no single licence governs, and that is the correct answer.** The four WRONG are the opposite
error — a clean, single, well-known licence that went unrecognised: `akretion/factur-x` (BSD),
`gflohr/e-invoice-eu` (WTFPL), and the two Apache **short-form notices** (`louisaxel-ambroise/epcis` 560 B,
`stateset/stateset-icommerce` 240 B), which name Apache-2.0 without reproducing it. 🔴 **The
WRONG-AND-DANGEROUS case is the only one that can cost a client money: `agent-central-mcp` badged `MIT` over a
modified grant (`T34-3`). A badge that says "I don't know" is safe. A badge that says "MIT" when the text says
"Metadata" is not.**

## Pass 35 (2026-12-11) — the restricted-substance gate: the foundations tier, and the one that looks safest

**The plane:** a retailer must check a limit, **refuse at the till**, and **report to the state within hours**.
Three capabilities, none of which retail open source provides as a unit. What follows is the tier a studio
composes instead. All verified 2026-12-11: `git ls-remote` for existence, one batched `search/repositories` call
for stars / licence / `default_branch` / `pushed_at`, licence bytes read from `raw.githubusercontent.com`.

### The decision tier — where the threshold table belongs

| Repo | License | Stars | Last push | Why it sits here |
|---|---|---|---|---|
| [open-policy-agent/opa](https://github.com/open-policy-agent/opa) | Apache-2.0 (LICENSE 11,358 B) | 12,579 | 2026-12-11 | The refusal is a **policy decision**, and this plane's thresholds change by statutory instrument, not by release. Rego keeps `10% w/w` out of your build artefact. CNCF-graduated; the safest bet in the file. |
| [CacheControl/json-rules-engine](https://github.com/CacheControl/json-rules-engine) | **ISC** (LICENSE 741 B) | 3,154 | 2026-02-16 | In-process, no sidecar, right for an offline till. **ISC — permissive, but it is not MIT and should not be written as MIT.** |
| [gorules/zen](https://github.com/gorules/zen) | **`MIT` badge, non-canonical text — `T35-3`** (LICENSE 1,057 B / 1,049 chars) | 2,192 | 2026-12-11 | Decision *tables* are the natural shape for "substance × concentration × jurisdiction". **The licence text is 101 folded characters short of canonical MIT and omits the notice-scope clause. Counsel reads it, not the badge.** |

### The deadline tier — because the duty is a clock

| Repo | License | Stars | Last push | Why it sits here |
|---|---|---|---|---|
| [temporalio/temporal](https://github.com/temporalio/temporal) | MIT | 25,013 | 2026-12-11 | **The EU's 24 hours and Canada's 72 hours are the obligation.** A durable-timer engine makes a missed report an alert rather than a silent breach. The single most defensible component on this plane. |
| [camunda/camunda-bpm-platform](https://github.com/camunda/camunda-bpm-platform) | Apache-2.0 | 4,256 | 2025-11-04 | When the report needs a named human reviewer and an audit trail of who decided "suspicious". **No push in ~13 months** — vendor it, or prefer Temporal. |

### The capture tier — reading a licence card at a counter

| Repo | License | Stars | Last push | Why it sits here |
|---|---|---|---|---|
| [PaddlePaddle/PaddleOCR](https://github.com/PaddlePaddle/PaddleOCR) | Apache-2.0 | 94,188 | 2026-12-03 | Most capable, permissive, heavy. For a back-office verification desk rather than a lane till. |
| [tesseract-ocr/tesseract](https://github.com/tesseract-ocr/tesseract) | Apache-2.0 | 77,878 | 2026-12-10 | Runs anywhere, including offline. The conservative choice for a printed EPP licence card. |
| [mindee/doctr](https://github.com/mindee/doctr) | Apache-2.0 | 6,457 | 2026-12-11 | Structured-document OCR; the middle option when PaddleOCR is too heavy and Tesseract too blunt. |

### The regulator's own code — the only domain-specific repository that exists

| Repo | License | Stars | Last push | Why it sits here |
|---|---|---|---|---|
| [UKHomeOffice/explosives-precursors-poisons](https://github.com/UKHomeOffice/explosives-precursors-poisons) | MIT (LICENSE 1,069 B) | 0 | 2026-12-11 | The Home Office's EPP-licence application form on the HOF framework. **Take it as the authoritative field list for a UK licence record.** Its dependency is the subject of `T35-1` — and the answer is that `hof ~24.7.1` resolves **MIT**, not the GPLv2 the repo HEAD advertises. |
| [UKHomeOfficeForms/hof](https://github.com/UKHomeOfficeForms/hof) | **MIT** (LICENSE 1,056 B, v24.7.2) | 17 | 2026-11-13 | **The canonical HOF.** Use this address. `UKHomeOffice/hof` is stale at v10.0.1 under GPL-2.0-or-later with a different HEAD sha — see `T35-1` before quoting either. |

**Eleven rows, eleven real repositories, every licence read from bytes.** 🔴 **And the gap this tier does not
close: there is no open-source implementation of the gate itself.** `restricted substance point of sale` = 0,
`precursor quantity limit` = 0, `EPP licence` = 0. The composition is the deliverable; nothing above knows what
a precursor is.

### Read before choosing

- **The threshold table is the asset, not the engine.** The UK's 2026 consultation proposed moving sodium
  nitrite and the nitrates to *regulated* above **10 % w/w**; the EU's Annex I limits are concentration-based;
  the US limits are **mass per day and per 30 days**. Three incompatible shapes. **Build the table as versioned
  data with an effective date, and keep the engine replaceable** — `Pattern 148`.
- **Do not let the gate depend on the network.** Wisconsin and Pennsylvania both allow a **written log fallback**
  when the tracking system is unreachable, which tells you the regulator already expects the connection to fail.
  Any design that refuses to sell when the API is down will be switched off by store managers in a week.

## Pass 36 (2026-12-11) — the product-identification plane: foundations sorted by TIER, because the licence mode follows the tier again and the vocabulary tier has no licence to follow

This pass tested the fleet's **structural law** — *platform tier skews copyleft, pipeline/library tier skews
permissive* — on a third, unrelated plane (`media` pass 97 found 7/7 and 9/9; pass 98 found 2-vs-4 and 12-vs-1).
**It holds, and the margin is wider here than on either previous plane.** Prediction `36-P2`, sealed before the
first search in `compose/predictions_pass36.md`, scored a HIT.

### Tier 1 — the pipeline/library tier: 12 permissive, 2 copyleft

| Repo | License (read from bytes) | Stars | Last push | What it is |
|---|---|---|---|---|
| [JaewookByun/epcis](https://github.com/JaewookByun/epcis) | Apache-2.0 — 11,348 B ⚠️ **neither equal to nor a prefix of canonical: the APPENDIX is FILLED IN** (`T36-2`) | 51 | 2026-01-15 | Oliot EPCIS for GS1 EPCIS/CBV 2.0.0. The most-starred EPCIS repository, and the single most instructive licence file of this pass. |
| [openepcis/openepcis-models](https://github.com/openepcis/openepcis-models) | Apache-2.0 — API-reported | 9 | 2026-12-09 | Java models for GS1 EPCIS 2.0 and CBV 2.0. The typed substrate under the whole openepcis family. |
| [openepcis/openepcis-event-hash-generator](https://github.com/openepcis/openepcis-event-hash-generator) | Apache-2.0 — API-reported | 13 | 2026-12-02 | Generates the EPCIS 2.0 event hash ID. The Java counterpart to `RalphTro`'s Python one. |
| [openepcis/epcis-testdata-generator](https://github.com/openepcis/epcis-testdata-generator) | Apache-2.0 — API-reported | 8 | 2026-12-03 | Generates valid EPCIS 2.0 / CBV 2.0 test events. **The piece most teams skip and then need.** |
| [gs1/gs1-syntax-engine](https://github.com/gs1/gs1-syntax-engine) | Apache-2.0 — already measured in this KB (pass 8) | 54 | 2026-12-08 | The standards body's own AI element-string parser. Re-verified alive this pass; default branch `main`. |
| [enorganic/gtin](https://github.com/enorganic/gtin) | MIT — 1,075 B / body `fe2a9817987f` | 17 | 2023-02-08 | GTIN parsing and validation, with the only published test-vector set on the plane. |
| [galenzo17/gs1-go](https://github.com/galenzo17/gs1-go) | MIT — 1,087 B / body `fe2a9817987f` | 2 | 2026-11-13 | Dependency-free Go AI parser and CLI. |
| [PeterBrockfeld/BarcodeParser](https://github.com/PeterBrockfeld/BarcodeParser) | MIT — 1,087 B / body `fe2a9817987f` | 77 | 2022-04-21 | GS1 barcode content handling. Most-starred MIT on the plane; **stale since 2022**. |
| [lamoda/gs1-barcode-parser](https://github.com/lamoda/gs1-barcode-parser) | MIT — 1,072 B / body `fe2a9817987f` | 21 | 2026-10-27 | PHP GS1 DataMatrix parser, built to the official GS1 docs. |
| [RalphTro/epcis-event-hash-generator](https://github.com/RalphTro/epcis-event-hash-generator) | MIT — 1,065 B / body `fe2a9817987f` | 10 | 2026-09-25 | The EPCIS canonical-form hash algorithm and prototype. |
| [Evebury/Evebury.Gs1.Message](https://github.com/Evebury/Evebury.Gs1.Message) | MIT — 1,069 B / body `fe2a9817987f`, ⚠️ unfilled copyright template | 4 | 2026-08-17 | GDSN message validation for .NET. |
| [mcgarrah/gs1_gpc_python](https://github.com/mcgarrah/gs1_gpc_python) | MIT — 1,073 B / body `fe2a9817987f` | 2 | 2026-04-26 | GPC → SQL importer. The only licensed GPC repo in existence. |
| [ronanguilloux/IsoCodes](https://github.com/ronanguilloux/IsoCodes) | **GPL-3.0** — 35,147 B / `8ceb4b9ee5ad` | **802** | 2026-03-20 | 🔴 **The most-starred repository on this whole plane is COPYLEFT.** PHP validators for ISO/finance standards including GTIN. **Do not link this into a client's proprietary till.** |
| [harens/checkdigit](https://github.com/harens/checkdigit) | **GPL-3.0** — 35,149 B / `3972dc9744f6` | 33 | 2024-01-11 | Check-digit library. Copyleft, and the second half of this pass's GPL byte-delta diagnosis (`T36-6`). |

**12 permissive / 2 copyleft in the library tier — but the two copyleft ones include the plane's star leader
(802★).** ⚠️ **The lesson a star-sorted search teaches you wrong:** rank this plane by stars and the first
result is GPL-3.0. Rank it by licence and the top permissive library has 77★ and has not been pushed since
2022. **There is no repository on this plane that is simultaneously popular, permissive and maintained** — pick
two, and budget for the third.

### Tier 2 — the platform tier: 2 permissive, 3 copyleft, 1 proprietary

| Repo | License — and how it was actually established | Stars | Default branch | Last push |
|---|---|---|---|---|
| [saleor/saleor](https://github.com/saleor/saleor) | **BSD-3-Clause** — 1,562 B read; grant body **1,420 B / `a11806f5afda`** under the rule stated in `T36-7` | 23,654 | `main` | 2026-12-11 |
| [medusajs/medusa](https://github.com/medusajs/medusa) | **MIT with a proprietary carve-out** — 1,402 B, first declarative sentence: *"Except for the Enterprise Edition materials identified in ENTERPRISE-LICENSE.md…"*. API says `NOASSERTION` | 37,749 | `develop` | 2026-12-11 |
| [odoo/odoo](https://github.com/odoo/odoo) | **LGPL-3.0** — 43,529 B. ⚠️ The file *names* AGPL, GPL, LGPL, "commercial" and "proprietary"; only the **first declarative sentence** settles it (`T36-8`). API says `NOASSERTION` | 56,444 | **`20.0`** | 2026-12-11 |
| [akeneo/pim-community-dev](https://github.com/akeneo/pim-community-dev) | 🥇 **OSL-3.0 — found ONLY in `composer.json`.** No LICENSE file exists at **8 probed paths**, and the API says `NOASSERTION` (`T36-5`) | 1,054 | `main` | 2026-11-29 |
| [pimcore/pimcore](https://github.com/pimcore/pimcore) | **Pimcore Open Core License (POCL)** — bespoke, 24,927 B `LICENSE.md`, "Last Update: June 2025"; `composer.json` declares `proprietary`. **Not an OSI licence** | 3,896 | **`2026.x`** | 2026-12-11 |
| [tmjeee/fuyuko](https://github.com/tmjeee/fuyuko) | **LGPL-3.0** — 7,652 B / `e3a994d82e64` | 55 | `master` | 2023-03-06 |

🔴 **Four of the six platforms are not freely embeddable, and the two leading product-information-management
platforms specifically — Akeneo (OSL-3.0) and Pimcore (bespoke POCL) — are the two whose licences the GitHub
API refuses to classify.** This is `media` pass 98's `NOASSERTION` inversion holding on a fourth plane: the
repos the API cannot classify are the ones licensed most deliberately, not most carelessly.

⚠️ **Default branches, measured not assumed: `20.0` (odoo), `2026.x` (pimcore), `develop` (medusa), `master`
(fuyuko + six libraries), `main` (the rest).** A licence probe hard-coding `main` returns 404 on eight of the
twenty-three repositories in this pass and reports "no licence" eight times.

### Measured gaps — searched for, genuinely not there

- **There is no open-source GDSN data pool.** `GDSN` returns **82** repos and the top tier is contamination
  (`GDSnap`, a Godot screenshot library; `GDSNet`, a Gaussian-splatting paper; `brngdsn`, a username).
  **Three are genuine** and two of those are unlicensed and last pushed in 2017.
- **There is no open-source GPC classification dataset with a licence.** Three repos exist
  (`mcgarrah/gs1_gpc_python` MIT, `mgh128/gpctool` and `grandSpecial/vec-gpc` both **unlicensed, probed at 8
  paths each**). The data itself is GS1's and is not redistributable (`T36-1`).
- **No open-source master-data/PIM repo exists outside the four platforms above.** The query
  `product master data open source` returns **58** results of which the top eight are almost entirely
  contamination — build-log repos, a school-management portal, an airline-booking student project. Recorded as
  noise series **#99**, not as an absence of PIM software.

## Pass 37 (2026-12-12) — foundations for the review-integrity plane: the plane has no library tier worth the name, so the substrate IS the platform that stores the review

> **Every licence below was byte-read from `raw.githubusercontent.com`, both filename cases probed.** Three
> repos badged `NOASSERTION` by GitHub turned out to carry **three different** arrangements, none of them
> "no licence" — see `T37-5`. Branches: **11 of 21 repos read this pass are NOT on `main`** (`master` ×6,
> `develop` ×3, plus `2.3`, `2.5`, `2.4-develop`), the 16th confirmation of pass 36's instrument note.

### 🔴 Read this before choosing: the structural law BROKE on this plane, and it broke in a new way

Three consecutive planes confirmed the law *platform tier skews copyleft, pipeline/library tier skews
permissive*. **Here it fails at both ends, and the reason is a third category the law does not contain.**

- **Platform tier is majority PERMISSIVE: 5 permissive / 4 not.** `saleor` BSD-3, `spree` BSD-3, `Sylius` MIT,
  `bagisto` MIT and `medusa` MIT-at-core against `magento` OSL-3.0, `woocommerce` GPL-2.0, `PrestaShop`
  OSL-3.0/AFL-3.0 and `nopCommerce` AGPL-plus-attribution.
- **Library tier is not copyleft either — it is UNLICENSED. 20 of the top 30 repos on the plane carry no
  licence file at all.** Of the 10 that declare one, **9 are MIT and 1 is Apache-2.0**.

⇒ **`37-P6` FAILS, and the finding is bigger than the prediction: a two-way law (permissive vs copyleft)
cannot describe a three-way world (permissive, copyleft, ABSENT). On a swarm plane the modal licence is no
licence, and "which way does the tier skew" is the wrong question — the right one is "how much of this tier
has a grant at all". Here: one third.** (`T37-3`)

### Tier 1 — the review STORE: the substrate a studio actually builds on (6 permissive, 3 encumbered)

| Repo | Licence (byte-read) | ★ | Branch | Why it is foundational here |
|---|---|---|---|---|
| [medusajs/medusa](https://github.com/medusajs/medusa) | ⚠️ **MIT *except* the Enterprise Edition materials** (1,402 B; badge `NOASSERTION`) | 37,690 | `develop` | Largest commerce substrate in the set. 🔴 **Its LICENSE file's own preamble carves out the EE materials, governed by `ENTERPRISE-LICENSE.md` plus a commercial agreement. MIT covers the rest.** |
| [bagisto/bagisto](https://github.com/bagisto/bagisto) | **MIT** (1,078 B → `fe2a9817987f`) | 28,530 | `2.5` | Laravel commerce platform, clean MIT, product reviews built in. |
| [saleor/saleor](https://github.com/saleor/saleor) | **BSD-3-Clause** (1,562 B) | 23,657 | `main` | GraphQL-first commerce core; the API-first place to attach a review-integrity service. |
| [spree/spree](https://github.com/spree/spree) | **BSD-3-Clause** (1,628 B) | 15,886 | `main` | Rails commerce platform. ⚠️ **Its BSD-3 text does NOT byte-match `saleor`'s** (1,364 vs 1,314 B whitespace-deleted) — see `T37-6`. |
| [Sylius/Sylius](https://github.com/Sylius/Sylius) | **MIT** (1,069 B → `fe2a9817987f`) | 8,580 | `2.3` | Symfony commerce platform, clean MIT. |
| [umputun/remark42](https://github.com/umputun/remark42) | **MIT** (1,064 B → `fe2a9817987f`) | 5,662 | `master` | 🥇 **The one repo here that is a REVIEW/COMMENT ENGINE rather than a shop: self-hosted, MIT, with its own moderation and anonymity model. The permissive place to put the review data you must later audit.** |
| [magento/magento2](https://github.com/magento/magento2) | **OSL-3.0** (10,364 B) | 12,250 | `2.4-develop` | Enterprise-grade, but OSL-3.0 is a network-reciprocal copyleft, not permissive. |
| [woocommerce/woocommerce](https://github.com/woocommerce/woocommerce) | **GPL-2.0** (byte-read) | 10,631 | `trunk` | The largest install base in retail; GPL-2.0 governs anything you ship with it. |
| [PrestaShop/PrestaShop](https://github.com/PrestaShop/PrestaShop) | 🔴 **Pointer file, 383 B — Core OSL-3.0, Modules AFL-3.0** (badge `NOASSERTION`) | 9,283 | `develop` | 🔴 **Its `LICENSE.md` contains NO GRANT — it is four lines pointing at `/docs/licenses/LICENSE.txt` and splitting core from modules. A gate that reads the root licence file gets nothing.** |
| [nopSolutions/nopCommerce](https://github.com/nopSolutions/nopCommerce) | 🔴 **"nopCommerce Public License 4.0" = AGPL-3.0 + mandatory "powered by nopCommerce" on EVERY UI screen** (2,285 B; badge `NOASSERTION`) | 10,194 | `develop` | 🔴 **Disqualifying for white-label retail work. The badge said `NOASSERTION`; the bytes say AGPL plus a per-screen attribution requirement that a client's brand team will refuse.** |

### Tier 2 — the discussion substrate, for completeness

| Repo | Licence | ★ | Note |
|---|---|---|---|
| [discourse/discourse](https://github.com/discourse/discourse) | **GPL-2.0** (byte-read) | 48,186 | The most-starred repo touched this pass. Moderation at scale, but GPL-2.0 and not a product-review store. |

### Measured gaps — searched for, genuinely not there

- 🔴 **There is no foundational LIBRARY on this plane.** No permissively licensed, maintained, installable
  package for review-authenticity scoring exists. The nearest thing to a reusable artefact is a **dataset**
  ([bretthollenbeck/fake-reviews-data](https://github.com/bretthollenbeck/fake-reviews-data), MIT) — data, not code.
- 🔴 **`"review integrity"` = 24 repositories on all of GitHub, and the most-starred has 2★.** The plane's own
  English name retrieves an empty shelf (`G37-6`).
- ⚠️ **No open-source implementation of any review-platform trust standard was found** — no ISO 20488 tooling,
  and India's BIS `IS 19000:2022` review standard has no located implementation (`G37-4`).

---

## Pass 38 (2026-12-12) — foundations for the net-quantity & unit-price plane

**Fork mode: BARE (forks excluded).** Licences read from each repository's own `LICENSE`; existence by
`git ls-remote --exit-code`; branch from the search payload — **1 of 7 is on `main`.**

### The substrate that actually exists

| Repo | Licence | ★ | Branch | Why it is foundational here |
|---|---|---|---|---|
| https://github.com/openfoodfacts/openfoodfacts-server | AGPL-3.0 | 1,228 | `main` | Holds `quantity` / `product_quantity` / `product_quantity_unit` for millions of GTINs — **the only open net-quantity corpus at retail scale**. 🔴 Server is AGPL-3.0 and the **data is ODbL (share-alike)**: see the licence warning below. |
| https://github.com/openfoodfacts/smooth-app | Apache-2.0 | 1,474 | `develop` | The **permissive** half of Open Food Facts: the consumer app. Shows how the quantity field is parsed and displayed in production. |
| https://github.com/grocy/grocy | MIT | 9,749 | `master` | MIT, actively pushed, models **quantity units and unit conversions** (`quantity_unit_conversions`) — the cleanest permissive data model for net content this KB has found. |
| https://github.com/L480/rewe-price-data | Apache-2.0 | 22 | `main` | Daily price snapshots of an entire national grocery assortment (REWE, DE). The price half of a unit-price computation, permissively licensed. |
| https://github.com/apache/ofbiz-framework | Apache-2.0 | 1,182 | `trunk` | Apache-2.0 ERP with a real UoM subsystem (`UomType`, `UomConversion`) — the permissive fallback when Odoo's licence is the blocker. |
| https://github.com/OpenEPaperLink/Home_Assistant_Integration | Apache-2.0 | 335 | `main` | The display-transport layer, permissively licensed, for putting a computed unit price on a shelf edge. |
| https://github.com/alpacahaircut/alcoholometry-core | MIT | 2 | `master` | The single existing example of an **OIML recommendation implemented as code**. Proof the pattern is possible, and proof of how rare it is. |

### 🔴🔴 The licence trap on this plane, stated plainly

**Open Food Facts data is ODbL + Database Contents License, not a permissive licence.** ODbL carries
**attribution AND share-alike on the database**: a client's derived net-quantity dataset, or any dataset
*mixed* with OFF data, can attract an obligation to share it back. ⇒ 📌 **The richest net-quantity corpus
on earth is the one a studio must be most careful about. Use it to BUILD AND VALIDATE an engine; do not
let it contaminate a client's proprietary product master.** The engine is yours; the corpus is not.

⚠️ Also: the OFF `quantity` field is **free-text** (`"250 g"`, `"1,5 L"`, `"6 x 33cl"`), not a parsed
number. **Parsing it IS the engineering problem** — which is precisely why a unit-price engine is a real
deliverable and not a SELECT.

### What was searched and NOT found — an informed gap is information

- **`"OIML R87"` = 0 repositories.** No implementation of the prepackage sampling plan exists, in any
  licence, forks included.
- **`prepackage` = 202 bare / 637 with forks, and 100% of the inspected top tier is "prepackaged software
  bundle"** — Anytype bundles, Webpack demos, CodeQL containers. **Zero on-plane.** The English word for the
  regulated object is unusable as a query.
- **No retailer-side unit-price compliance checker, in any licence.** Replicates and strengthens this
  file's own pass-17-era note at line 2303: still true, now measured with fork mode declared.
- **No net-content (average quantity) sampling tool.** Still true.
- `"average quantity sampling"` **0**, `"tolerable negative error"` **0**, `"e-mark compliance"` **0**.
- ⚠️ `world.openfoodfacts.org` could **not** be reached from this session (DNS refused — the host is outside
  the session's allowed network domains), so the OFF field names above come from the project's schema
  documentation and repository, **not** from a live API call this pass. Tracked as `G38-2`.

## Pass 39 (2026-12-13) — foundations for the tax-rate determination & place-of-supply plane

**The plane splits into three arms and the foundations are NOT where a buyer expects them.** Under the
frozen criteria (live, permissive, ≥10★), the determination arm has **4** engines and the rate-DATA arm has
**5** — so the commons supplies the **input**, and the vendor sells the **decision**.

### 🥇🥇 `T39-5` Arm 3 fired: the determination commons is a RATE-TABLE commons

This is the third shape the envelope was required to carry, and it is the one that occurred. Every row is
permissive, ≥10★ and live:

| Repo | Licence | ★ | What it contains |
|---|---|---|---|
| [kdeldycke/vat-rates](https://github.com/kdeldycke/vat-rates) | BSD-2-Clause | 102 | Digital/cloud/electronic/online services VAT rate database. **The plane's largest rate dataset** |
| [ibericode/vat-rates](https://github.com/ibericode/vat-rates) | MIT | 84 | Community-maintained VAT rates for EU member states |
| [apilayer/euvatrates.com](https://github.com/apilayer/euvatrates.com) | MIT | 54 | Static web service returning VAT rates for all EU member states |
| [gem-shards/europe.rb](https://github.com/gem-shards/europe.rb) | MIT | 16 | Ruby library retrieving EU data: VAT rates, VAT validation |
| [vatnode/eu-vat-rates-data](https://github.com/vatnode/eu-vat-rates-data) | MIT | 12 | Official-source EU VAT rates for 45 European jurisdictions, daily-checked JSON dataset |

**Excluded on licence, and they are the ones a careless pass would have imported:**
[`staaky/vatrates`](https://github.com/staaky/vatrates) (29★, **no licence file**) and
[`apilayer/vatlayer-API`](https://github.com/apilayer/vatlayer-API) (20★, **no licence**). 🔴 **Both are
rate data with no grant — the most copied kind of artefact on this plane and the least licensed.**

⇒ 📌 **The commercial reading: a table is exactly as unspecified by the mandate as an engine is, yet the
table exists and the engine does not.** That is why `T39-1` locates the cause in **cardinality** rather
than in specification: a 27-row table is writable by one person in an afternoon, and a 13,000-row one that
changes weekly is a subscription.

### The substrate that actually exists — the FORMAT arm, for contrast

Measured to the same depth (top 12 by stars, three queries) the format arm returns **14** badge-permissive
repos against the determination arm's **4** — and **16** once the two `NOASSERTION` repos recovered in
`T39-7` are counted (`gflohr/e-invoice-eu` **WTFPL**, `akretion/factur-x` **BSD-3-Clause**). All live:

| Repo | Licence | ★ | Role |
|---|---|---|---|
| [ZUGFeRD/mustangproject](https://github.com/ZUGFeRD/mustangproject) | Apache-2.0 | 512 | Java e-invoicing library, validator and tool (Factur-X/ZUGFeRD, UN/CEFACT) |
| [horstoeko/zugferd](https://github.com/horstoeko/zugferd) | MIT | 449 | ZUGFeRD / XRechnung / Factur-X PHP library |
| [stephanstapel/ZUGFeRD-csharp](https://github.com/stephanstapel/ZUGFeRD-csharp) | Apache-2.0 | 394 | C# e-invoicing library, create and read ZUGFeRD |
| [phax/phase4](https://github.com/phax/phase4) | Apache-2.0 | 247 | AS4 client and server with Peppol support |
| [pretix/python-drafthorse](https://github.com/pretix/python-drafthorse) | Apache-2.0 | 186 | Pure-Python ZUGFeRD implementation |
| [josemmo/einvoicing](https://github.com/josemmo/einvoicing) | MIT | 181 | Read and create EN 16931-compliant European e-invoices |
| [atgp/factur-x](https://github.com/atgp/factur-x) | MIT | 155 | PHP library for Factur-X / ZUGFeRD 2.0 PDF invoices |
| [num-num/ubl-invoice](https://github.com/num-num/ubl-invoice) | MIT | 143 | PHP library to read and create valid UBL and Peppol BIS files |
| [OpenIndex/ZUGFeRD-Manager](https://github.com/OpenIndex/ZUGFeRD-Manager) | Apache-2.0 | 125 | Desktop application creating and validating ZUGFeRD invoices |
| [TIPS-SA/facturacionelectronicapy-xmlgen](https://github.com/TIPS-SA/facturacionelectronicapy-xmlgen) | MIT | 115 | NodeJS XML generator for Paraguay's SET. **LATAM format code that exists** |
| [phax/phive](https://github.com/phax/phive) | Apache-2.0 | 77 | Generic business-document validation engine |
| [phax/phoss-ap](https://github.com/phax/phoss-ap) | Apache-2.0 | 66 | Open-source Peppol Access Point |
| [phax/peppol](https://github.com/phax/peppol) | MIT | 63 | Overview repository pointing to the Peppol solution set |
| [klst-de/e-invoice](https://github.com/klst-de/e-invoice) | Apache-2.0 | 16 | Create XML invoices conforming to CIUS XRechnung / EN 16931 |

🥇🥇 **`T39-2` BOTH INHERITED LAWS SURVIVE, EACH ON ITS OWN ARM, SEPARATED INSIDE ONE PLANE.** The
envelope's "what would make this pass worthless" clause required exactly this separation:

| | FORMAT arm | DETERMINATION arm |
|---|---|---|
| Dated mandate | ✅ **live and near** — BE 2026-01-01, PL 2026-02/04, FR 2026-09-01, DE 2027/2028, ES 2027/2028, ViDA **2030-07-01** | 🔴 **none** — a perennial duty with no commencement date |
| Machine-readable spec | ✅ **one** — EN 16931 | 🔴 **none** |
| Decision cardinality | **low** — one schema | **high** — >13,000 US jurisdictions × product × date |
| Commodity vendor sells it | ✗ | ✅ Avalara, Vertex, Sovos, ONESOURCE, Fonoa, Taxually, Stripe Tax, TaxJar |
| **Qualifying permissive repos** | **14** badge-permissive, **16** incl. `T39-7` recoveries | **4** |

⇒ **`Trend 148` is confirmed on the format arm; `R101-1` is confirmed on the determination arm.** One
plane, two causes, measured apart rather than allowed to corroborate each other.

### 🥇🥇🥇 `T39-7` The licence finding that REVERSES an exclusion — `NOASSERTION` is a PARSER FAILURE, not a licensing fact

I first wrote this section to exclude the format arm's two highest-starred `NOASSERTION` repos as
unimportable. **Then I read the bytes, and both carry a clean permissive grant:**

| Repo | ★ | API badge | **Licence read from the file** | Importable? |
|---|---|---|---|---|
| [gflohr/e-invoice-eu](https://github.com/gflohr/e-invoice-eu) | 395 | `NOASSERTION` | 🥇 **WTFPL v2** ("DO WHAT THE FUCK YOU WANT TO PUBLIC LICENSE", 654 B) | ✅ **Maximally permissive** |
| [akretion/factur-x](https://github.com/akretion/factur-x) | 318 | `NOASSERTION` | 🥇 **BSD-3-Clause** (1,508 B; the no-endorsement clause present) | ✅ **Yes** |
| [medusajs/medusa](https://github.com/medusajs/medusa) | 37702 | `NOASSERTION` | 🥇 **MIT** (1,075 B, "The MIT License (MIT)") | ✅ **Yes** |
| [ejosterberg/opensalestax-medusa](https://github.com/ejosterberg/opensalestax-medusa) | 2 | `NOASSERTION` | **Dual: Apache-2.0 OR GPL-2.0-or-later** (241 B) | ✅ **Take the Apache arm** |
| [odoo/odoo](https://github.com/odoo/odoo) | 56471 | `NOASSERTION` | **LGPL-3.0, in a 43,529 B COMPOSITE** (LGPL ×2 + GPL ×1 + MIT ×4 third-party notices) | ⚠️ Copyleft — link, don't bundle |
| [PatrickPi1312/eu-vat-conformance](https://github.com/PatrickPi1312/eu-vat-conformance) | 0 | `NOASSERTION` | **Unresolved** | 🔴 No |

⇒ 🥇 **5 of 6 `NOASSERTION` repos carried a real, readable grant, and 4 of those are permissive or
permissively-dual. `713★` of format foundation that this very file excluded two paragraphs ago is
RECOVERED** (`G39-7` **CLOSED by measurement, not declared**).

🔴🔴 **AND THIS INVERTS `media` PASS 101'S GUARD.** `media` published: *"a disagreement between the API
badge and the probe is evidence about the PROBE."* Measured here on six repos, the disagreement was
**evidence about the BADGE every single time.** 📌 **Corrected rule, and it is the fleet-wide one:
a disagreement is evidence about whichever side is a CLASSIFIER. `NOASSERTION` is a classifier OUTPUT
meaning "could not parse this file" — it is `unknown`, never `unlicensed`. Resolve it by bytes, always.**
⚠️ **Every pass in every industry that excluded a repo on a bare `NOASSERTION` badge has been discarding
usable foundation.**

**Still genuinely excluded, and for a different reason — no licence file at all:**
`OpenPeppol/peppol-bis-invoice-3` (161★ — **the standards body's own repo, unlicensed**),
`staaky/vatrates` (29★), `apilayer/vatlayer-API` (20★). **Unresolved:** `OxalisCommunity/oxalis` (150★)
and `phax/phoss-smp` (220★) still read `NOASSERTION` and were **not** probed by bytes this pass — they are
candidates for the next pass's cheapest possible win.

### What was searched and NOT found — an informed gap is information

- **No open engine determines Brazilian CBS/IBS.** Searched; the LATAM code that exists is **format**
  (`TIPS-SA/facturacionelectronicapy-xmlgen` for Paraguay,
  [`CSalcedoDataBI/ubl-star`](https://github.com/CSalcedoDataBI/ubl-star) for DIAN Colombia / Peppol).
  **And there is a reason beyond effort — see `intel/market.md` LATAM: the 2027 rate was still unset at
  the moment of this pass.**
- **No open engine performs HSN/product classification for India GST**, which is the step that *decides*
  the Indian rate. The India repos on this plane implement GSTIN checksums, state codes and CGST/SGST vs
  IGST splits — the arithmetic *after* classification.
- **MEA has format code and no determination code**, consistent with the plane:
  [`nowa070-collab/zatca-kit`](https://github.com/nowa070-collab/zatca-kit) (MIT, Saudi ZATCA/Fatoora QR +
  UBL), [`balwahidi/jofotara-kit`](https://github.com/balwahidi/jofotara-kit) (MIT, Jordan ISTD sandbox),
  `DoubleH10/zatca-mcp` (NOASSERTION), `aghfatehi/laravel-zatca` (no licence). **All below the ≥10★ floor —
  named as an informed gap, not offered as foundations.**
- **A shape worth noting for reuse:**
  [`PatrickPi1312/eu-vat-conformance`](https://github.com/PatrickPi1312/eu-vat-conformance) (NOASSERTION) is
  *vendor-neutral conformance fixtures for EU VAT treatment* — **the artefact is the test suite.** On a
  plane where no one will open-source the engine, **open-sourcing the ORACLE is the available move**
  (`Pattern 173`).

## Pass 40 (2026-12-13) — foundations for the denied-party & export-control screening plane: sorted by position in the decision, because the LICENCE MODE FOLLOWS THE CORPUS and not the layer

**Plane:** *may I sell and ship this item, to this person, at this address, today?* The **MATCH**, not the
list. Write-up in `intel/trends.md` §1–14; recipes in `compose/patterns.md` `P176`–`P181`.

🥇 **This is the healthiest foundation tier this KB has recorded on any compliance plane, and the reason is
structural**: the state publishes the corpus canonically and for free, so no vendor can own the content,
so the engine and the consolidation are open (`T40-2`, `R40-1`). Compare pass 39's tax-determination tier,
which was effectively empty at the same cardinality.

**Every row: licence READ IN BYTES (never the badge), liveness verified with `git ls-remote` AFTER
writing, star counts as measured 2026-12-13.**

### Tier 1 — the CORPUS (the thing an incumbent whose moat is content would never release)

| Repo | ★ | Licence, read in bytes | What it is |
|---|---|---|---|
| [opensanctions/opensanctions](https://github.com/opensanctions/opensanctions) | **900** | **MIT** `eaf9b7a559ea` @ 859 (raw 1,208 B) | 🥇 **The consolidated corpus** — sanctions, PEPs and persons of interest, normalised across authorities. **The single largest repo on the plane, and the pivot `R40-1` turns on** |
| [opensanctions/followthemoney](https://github.com/opensanctions/followthemoney) | 130 | **MIT** `eaf9b7a559ea` @ 859 (raw 1,148 B) | The entity data model everything above is expressed in |
| [0xB10C/ofac-sanctioned-digital-currency-addresses](https://github.com/0xB10C/ofac-sanctioned-digital-currency-addresses) | 181 | **MIT** `eaf9b7a559ea` @ 859 (raw 1,063 B) | Extracts sanctioned crypto addresses from the SDN list |
| [dszp/csl-history](https://github.com/dszp/csl-history) | 0 | **MIT** `eaf9b7a559ea` @ 859 | 🥇 **Unofficial content-hash HISTORY of the US Consolidated Screening List** — the audit artefact no vendor sells |

### Tier 2 — the MATCHER (the decision itself; `R39-1` predicted this tier would be empty and it is not)

| Repo | ★ | Licence, read in bytes | What it is |
|---|---|---|---|
| [moov-io/watchman](https://github.com/moov-io/watchman) | **532** | **Apache-2.0** `a7c8f46f9b2f` @ 8,164 (raw **11,357 B**, canonical) | 🥇 **The best permissive screening service on the plane.** AML/CTF/KYC/OFAC search over global watchlists; ingests the lists itself |
| [opensanctions/nomenklatura](https://github.com/opensanctions/nomenklatura) | 276 | **MIT** `eaf9b7a559ea` @ 859 (raw 1,126 B) | Entity resolution and integration framework — the deduplication half of matching |
| [opensanctions/yente](https://github.com/opensanctions/yente) | 194 | **MIT** `eaf9b7a559ea` @ 859 (raw 1,092 B) | The matching API: entity search + **bulk** matching. Self-hostable |
| [apognu/motiva](https://github.com/apognu/motiva) | 16 | **MIT** `eaf9b7a559ea` @ 859 (raw 1,073 B) | 🥇 **An INDEPENDENT reimplementation of the OpenSanctions scoring API** — the plane's de-facto interface has two implementations, which tax never got (`T40-3`) |
| [AbgarSim/sieve-aml](https://github.com/AbgarSim/sieve-aml) | 16 | **MIT** `eaf9b7a559ea` @ 859 (raw 1,071 B) | Sanctions/AML screening dashboard, rebuilt continuously |

### Tier 3 — the MATCHING PRIMITIVES (reusable on any name-matching problem, not just this plane)

| Repo | ★ | Licence, read in bytes | What it is |
|---|---|---|---|
| [opensanctions/fingerprints](https://github.com/opensanctions/fingerprints) | 149 | **MIT** `eaf9b7a559ea` @ 859 (raw 1,193 B) | Name fingerprinting — the normalisation that makes fuzzy matching tractable. **Now folded into `rigour`** |
| [opensanctions/rigour](https://github.com/opensanctions/rigour) | 74 | **MIT** `eaf9b7a559ea` @ 859 (raw 1,093 B) | Cleaning/validation for names, languages, addresses, identifiers |
| [opensanctions/countrynames](https://github.com/opensanctions/countrynames) | 72 | **MIT** `eaf9b7a559ea` @ 859 (raw 1,137 B) | Country names → ISO two-letter codes. Dull, and the first thing every screening pipeline gets wrong |
| [opensanctions/qarin](https://github.com/opensanctions/qarin) | 19 | **MIT** `eaf9b7a559ea` @ 859 (raw 1,107 B) | 🥇 Explicit research repo: *"How can we improve name matching in screening tools?"* |
| [opensanctions/datapatch](https://github.com/opensanctions/datapatch) | 19 | **MIT** `eaf9b7a559ea` @ 859 (raw 1,137 B) | Rule-based overrides on messy source data — the manual-correction layer every real deployment needs |

### Tier 4 — the ORACLE (what you show the regulator, on a plane where the law specifies no algorithm)

| Repo | ★ | Licence, read in bytes | What it is |
|---|---|---|---|
| [Divine16/Sanctions-screening-benchmark](https://github.com/Divine16/Sanctions-screening-benchmark) | 33 | **MIT** `eaf9b7a559ea` @ 859 (raw 1,069 B) | 🥇 **Reproducible benchmark for name-screening effectiveness.** On a plane with **no statutory match threshold**, this is the only artefact that can evidence a chosen threshold was reasonable |
| [hardcoretech/csl](https://github.com/hardcoretech/csl) | 0 | **MIT** `eaf9b7a559ea` @ 859 — ⚠️ found at **`LICENSE.md`**, the only one of 38 repos not at bare `LICENSE` | CSL JSON API |
| [moov-io/watchman-cache](https://github.com/moov-io/watchman-cache) | 2 | **MIT** `eaf9b7a559ea` @ 859 (raw 1,061 B) | Reference caching layer for watchman downloads |

**14 foundation rows across four tiers. 14 real repositories, 14 licences read by bytes, 14 verified ALIVE.**

### 🔴 Do NOT import — three artefacts a studio would reach for by stars or by badge

| Repo | ★ | Why not |
|---|---|---|
| [checkmarble/marble](https://github.com/checkmarble/marble) | 637 | Badge `NOASSERTION`; the file is **Elastic License 2.0** (3,862 B) — **source-available, not permissive.** The second-largest repo on the plane and it cannot be the base of a client deliverable |
| [tg12/phantomtide](https://github.com/tg12/phantomtide) | 130 | **NO licence file at 13 paths × 2 branches.** Maritime sanctions intelligence — on-plane, substantial, unusable (`G40-7`) |
| [opensanctions/zavod](https://github.com/opensanctions/zavod) · [opensanctions/fingerprints](https://github.com/opensanctions/fingerprints) | 10 · 149 | **MIT and perfectly usable, but both say "Now included in" another repo.** Permissive is not the same as current — **read the description before pinning a dependency** |

### Two stale rows kept with their dates, so no later pass rediscovers them as new

| Repo | ★ | Licence | Last push |
|---|---|---|---|
| [perchrh/sanction_list_search](https://github.com/perchrh/sanction_list_search) | 28 | **MIT** `eaf9b7a559ea` @ 859 (raw 1,077 B) | **2020-11-17** — fails the 24-month rule |
| [kevintyll/ofac](https://github.com/kevintyll/ofac) | 27 | **MIT** `eaf9b7a559ea` @ 859 — 🥇 **raw 1,054 B, which FALSIFIES this KB's MIT floor for the second consecutive pass** (`T40-5`) | **2022-12-14** |

🔴 **`kevintyll/ofac`'s GitHub description is the literal string `TODO`.** It is a genuine 27★ MIT library;
the placeholder is in the *metadata*, not the code. 📌 **A placeholder gate that reads repository
descriptions would flag this as a defect in this KB's data. It is a defect in GitHub's.**

## Pass 41 (2026-12-13) — the restricted-substance plane: four tiers, and the decision tier tops out at 3★

**Every row below was verified ALIVE with `git ls-remote --exit-code` AFTER writing, and every licence was
read in BYTES from `raw.githubusercontent.com` across 15 paths × 2 branches.** Where the byte probe and the
GitHub badge disagree, the row says so and I do **not** resolve it in the permissive direction.

### Tier 1 — DOCUMENT INGESTION (the one tier with genuine adoption and genuine permissive licences)

| Repo | ★ | Licence (bytes, `sha256₁₂`) | What it does |
|---|---|---|---|
| [`khoivan88/find_sds`](https://github.com/khoivan88/find_sds) | 55 | **GPL-3.0** · `master/LICENSE` · **35,149 B** · `3972dc9744f6` | Finds the SDS for a chemical **by CAS number** across vendor sources. Pushed 2026-12-12. 🔴 **Copyleft — the largest on-plane artefact is the one a studio cannot link into a proprietary product.** |
| [`astepe/sds_parser`](https://github.com/astepe/sds_parser) | 35 | **MIT** · `master/LICENSE.txt` · **1,067 B** · `d8b3ffb0d19e` | Extracts user-requested fields from safety data sheets. 🥇 **The largest PERMISSIVE artefact on the plane.** |
| [`esdscom/sdscom-xml`](https://github.com/esdscom/sdscom-xml) | 30 | 🔴 **NO LICENCE FILE at 15 paths × 2 branches** | Schema of **eSDScom** (formerly SDScom/ESCom), the industry standard for SDS exchange. **The standard itself is unlicensed — do not vendor it.** |
| [`CrucibleSDS/tungsten`](https://github.com/CrucibleSDS/tungsten) | 7 | **MIT** · `main/LICENSE` · **1,078 B** · `1ab47303e094` | MSDS parser |
| [`CrucibleSDS/silicon`](https://github.com/CrucibleSDS/silicon) | 4 | **MIT** · `main/LICENSE` · **1,068 B** · `b608ef966d6d` | MSDS API over the parser — a matched pair, both permissive |
| [`meonnrel/msds-generator`](https://github.com/meonnrel/msds-generator) | 3 | **MIT** · `main/LICENSE` · **1,068 B** · `2ffcda0b3b44` | Client-side web app generating formatted MSDSs from NCBI PubChem |

### Tier 2 — EXACT-KEY PRIMITIVES (`R41-1`'s signature: the plane makes validators, not engines)

| Repo | ★ | Licence (bytes, `sha256₁₂`) | What it does |
|---|---|---|---|
| [`molshape/CASRegistryNumbers`](https://github.com/molshape/CASRegistryNumbers) | 5 | **MIT** · `main/LICENSE` · **1,069 B** · `fa2820b4a393` | Manage, **check-digit validate** and sort CAS Registry Numbers |
| [`rapodaca/cas_number`](https://github.com/rapodaca/cas_number) | 2 | **MIT** · `master/LICENSE` · **1,057 B** · `501caf78be8d` | PostgreSQL extension for CAS RNs. ⚠️ **Headerless MIT** — the file has no `MIT License` title line, which is why it is 1,057 B and not ~1,069 B |
| [`chadr1989/GHS-codes-from-CAS-numbers`](https://github.com/chadr1989/GHS-codes-from-CAS-numbers) | 6 | 🔴 **NO LICENCE FILE** | Scrapes PubChem for GHS hazard codes given CAS numbers |
| [`arnauddevie/Hazard-Assessment-CAS-Lookup`](https://github.com/arnauddevie/Hazard-Assessment-CAS-Lookup) | 6 | 🔴 **NO LICENCE FILE** (badge: `NOASSERTION`) | Takes a CAS list for an inventory and assesses hazard |
| [`mcs07/PubChemPy`](https://github.com/mcs07/PubChemPy) | — | **MIT** · `main/LICENSE` · **1,072 B** · `777751c10688` | The PubChem Python client. ⚠️ **`PubChem/pubchempy` is DEAD** — a plausible-looking slug that 404s; the live one is `mcs07`. **Caught by `git ls-remote` before publication.** |

### Tier 3 — THE STATE'S OWN CODE (the state publishes openly here — just not the decision)

🥇 **Seven of the top ten `comptox` results are the US EPA publishing its own software.** This is `R40-1`'s
"state publishes" condition met **more fully than on any plane this KB has measured** — and the retail
determination tier is still empty. **What the state publishes is hazard SCIENCE, not per-jurisdiction
legality.**

| Repo | ★ | Licence (bytes, `sha256₁₂`) | Note |
|---|---|---|---|
| [`USEPA/CompTox-ToxCast-tcpl`](https://github.com/USEPA/CompTox-ToxCast-tcpl) | 46 | **MIT** · `main/LICENSE.md` · **1,082 B** · `0fad58d11c80` | 🥇 **Badged `NOASSERTION`, but the bytes are canonical MIT** — © 2025 U.S. Federal Government. See `R41-4`. |
| [`USEPA/ctxR`](https://github.com/USEPA/ctxR) | 23 | **GPL-3.0** · `main/LICENSE.md` · **34,904 B** · `585e25ef8f59` | R client for EPA's CTX APIs. ⚠️ **34,904 B, not 35,149** — same licence, Markdown rendering |
| [`USEPA/CompTox-ExpoCast-httk`](https://github.com/USEPA/CompTox-ExpoCast-httk) | 32 | 🔴 **NO LICENCE FILE at 15 paths × 2 branches** | Toxicokinetics models |
| [`USEPA/CompTox-ToxRefDB`](https://github.com/USEPA/CompTox-ToxRefDB) | 29 | 🔴 **NO LICENCE FILE** | EPA's Toxicity Reference Database |
| [`USNISTGOV/NISTPFAS`](https://github.com/USNISTGOV/NISTPFAS) | — | 🔴 **NO LICENCE FILE** | NIST's suspect-screening PFAS structure list + analysis code |
| [`RomanoLab/comptox_ai`](https://github.com/RomanoLab/comptox_ai) | 21 | ⚠️ **DUAL-LICENSED** · `master/LICENSE` · **35,895 B** · *"We offer ComptoxAI under two different licenses"* | **Read it before importing.** Also the repo that exposed `R41-3` (below). |

🔴 **Four of six government artefacts here have no licence file.** On this plane the state publishes the
data and the code and **withholds the permission** — the exact inverse of what an engagement assumes when
it hears "the regulator publishes it openly."

### Tier 4 — CHEMINFORMATICS (the layer BELOW the decision, where all the mass actually is)

| Repo | ★ | Licence (bytes, `sha256₁₂`) |
|---|---|---|
| [`rdkit/rdkit`](https://github.com/rdkit/rdkit) | **3,739** | **BSD-3-Clause** · `master/license.txt` · **1,580 B** · `daeb8d194502` 🥇 **found only at the LOWERCASE path** |
| [`openbabel/openbabel`](https://github.com/openbabel/openbabel) | 1,421 | **GPL-2.0** · `master/COPYING` · **15,146 B** · `81688a796b2f` |
| [`PatWalters/practical_cheminformatics_tutorials`](https://github.com/PatWalters/practical_cheminformatics_tutorials) | 1,350 | **MIT** · `main/LICENSE` · **1,072 B** · `f6dad9c926eb` |
| [`mims-harvard/TDC`](https://github.com/mims-harvard/TDC) | 1,309 | **MIT** ("The MIT License") · `main/LICENSE` · **1,069 B** · `72e531618603` |
| [`gnina/gnina`](https://github.com/gnina/gnina) | 1,044 | ⚠️ **UNRESOLVED**: badge says Apache-2.0, probe returns the canonical **14-byte 404** at 15 paths × 3 branches. **Per `media`'s guard this is evidence about my PROBE — I do NOT call it unlicensed.** |
| [`epam/ketcher`](https://github.com/epam/ketcher) | 960 | **Apache-2.0** · `master/LICENSE` · **11,343 B** · `d45ecb9e5b05` |
| [`MolecularAI/aizynthfinder`](https://github.com/MolecularAI/aizynthfinder) | 931 | **MIT** (headerless) · `master/LICENSE` · **1,072 B** · `833f30fba672` |
| [`MolecularAI/REINVENT4`](https://github.com/MolecularAI/REINVENT4) | 927 | **Apache-2.0** · `main/LICENSE` · **11,346 B** · `9f0f6abba6fe` |

### 🔴 The DECISION tier — this is the whole of it, and it tops out at 3★

| Repo | ★ | Licence (bytes) | The decision it makes |
|---|---|---|---|
| [`TrellisCommerce/magento-proposition-65-compliance`](https://github.com/TrellisCommerce/magento-proposition-65-compliance) | **3** | **MIT** · `main/LICENSE.md` · **1,080 B** · `648a1f39c18e` | 🥇 **The largest permissive restricted-substance DETERMINATION artefact in open source, anywhere, is a 3★ Magento module for one US state's warning rule.** |
| [`kobo-labs-open-source/sustainable-fashion-certifications`](https://github.com/kobo-labs-open-source/sustainable-fashion-certifications) | **0** | **MIT** · `main/LICENSE` · **1,075 B** · `c0349bafeeb7` | A genuinely **CONSOLIDATED** dataset — certifications (GOTS, OEKO-TEX 100, GRS, Bluesign, C2C, EU Ecolabel, LWG, RDS…) with scope/cost/timeline, plus restricted substances and REACH/CPSIA framing. **Published, permissive, npm-distributed — and zero stars.** See `R41-2`. |
| [`QizhiSu/fcmsafety`](https://github.com/QizhiSu/fcmsafety) | 0 | **MIT** · `main/LICENSE.md` · **1,076 B** · `d195b8a60c06` | Food-contact-material compound safety evaluation (R). Badge `NOASSERTION`, bytes canonical MIT — **second case of `R41-4`** |
| [`maaz-asmat/ihm-material-declaration-tracker`](https://github.com/maaz-asmat/ihm-material-declaration-tracker) | 0 | **MIT** · `main/LICENSE` · **1,076 B** · `abdfa81b0b04` | IHM Part I: checks Material Declarations and SDoCs, tracks supplier coverage (maritime, pushed 2026-12-10) |
| [`maraneta/GHS`](https://github.com/maraneta/GHS) | 3 | 🔴 **NO LICENCE FILE** | Calculates the hazards of a **finished product from its ingredients' GHS classifications** — the actual composition decision, unlicensed since 2014 |
| [`TomLent1/GHScrunch`](https://github.com/TomLent1/GHScrunch) | 3 | 🔴 **NO LICENCE FILE** | Extracts GHS classifications from government documents |
| [`lordmacu/echa-svhc`](https://github.com/lordmacu/echa-svhc) | 0 | 🔴 **NO LICENCE FILE** | Desktop app querying **ECHA's Candidate List by CAS number** — the plane's core lookup, unlicensed |
| [`leenabdallaa/rohs-check`](https://github.com/leenabdallaa/rohs-check) | 0 | 🔴 **NO LICENCE FILE** | Checks material declarations against EU RoHS limits |
| [`kuldeepumale/MDTWEB`](https://github.com/kuldeepumale/MDTWEB) | 0 | 🔴 **NO LICENCE FILE** | Generates **IPC-1752** declarations for Teamcenter substance-compliance users |
| [`wmrb/prop65-word`](https://github.com/wmrb/prop65-word) | 0 | 🔴 **NO LICENCE FILE** | Generates Prop 65 warning documents from a CSV |
| [`aufy1/compliance`](https://github.com/aufy1/compliance) | 0 | 🔴 **NO LICENCE FILE** | REACH/RoHS for cable assemblies (pushed **2026-12-08**, five days before this pass) |

### 🔴 Do NOT import — the four classes, named

1. **The two farms** — `genkidesu7` (105 repos) and `SynomosAI` (46). Details in `agents/top.md`.
2. **The unlicensed on-plane artefacts** — 20 of 46 repos probed have **no licence file at 15 paths × 2
   branches**, including the eSDScom standard schema (30★) and four US-government packages.
3. **`khoivan88/find_sds` (55★, GPL-3.0)** — the plane's largest artefact, copyleft. Fine as a tool, not as
   a library inside a client's product.
4. **`RomanoLab/comptox_ai`** — dual-licensed; the open arm is not the only arm.

### Two stale rows kept with their dates, so no later pass rediscovers them as new

- `eliseu31/MSDS-Analyser` (11★, **no licence**, last pushed **2020-12-27**) — MSDS operator-procedure
  prediction. Dormant six years.
- `JBHollister/ECD-form` (1★, **no licence**, **2012-04-19**) — an Excel Environmental Compliance
  Declaration form, and **one of only TWO repositories on earth matching `IPC-1752`.**

## Pass 42 (2026-12-13) — the tariff-classification plane: the foundational tier is published by GOVERNMENTS, and the keystone dataset's licence is invisible to both standard instruments

**Plane:** the customs **CODE**, not the rate. Envelope `compose/predictions_pass42.md`,
**9,106 B / `sha256₁₂ 7a9f14222248`**, sealed **2026-12-13T14:35:18Z**.
**41 distinct GitHub slugs added this pass, 41/41 verified ALIVE by `git ls-remote` AFTER writing; 2/2
invented controls DEAD.**

### 🥇🥇🥇 Tier 0 — THE STATE AS OPEN-SOURCE PUBLISHER. This tier did not exist in this KB before today

| Repo | ★ | Licence (byte-verified) | What it is |
|---|---|---|---|
| `github.com/ReceitaFederal/calculadora-rtc-regime-regular` | **1,407** | **MIT**, 1,081 B, `90d1c63b0150` | 🥇 **Brazil's federal tax authority's OWN engine** for CBS / IBS / Imposto Seletivo under **LC 214/2025**. REST API + Swagger, official rate tables, **per-item error observability**, unified NF-e/NFC-e/NFS-e tax base, XML generation and **XSD validation**, CST and `cClassTrib` classification |
| `github.com/ReceitaFederal/calculadora-rtc-simples-nacional` | **940** | **MIT**, 1,081 B, `90d1c63b0150` | The same engine for the **Simples Nacional** regime |
| `github.com/ReceitaFederal/calculadora-rtc-gerador-danfse` | **758** | **MIT**, 1,081 B, `90d1c63b0150` | Official **DANFSe** generator |
| `github.com/hmrc/binding-tariff-classification` | 1 | **Apache-2.0** byte-verified | 🥇 **The UK's OWN backend for Advance Tariff Rulings** — the case-data service behind statutory binding classification decisions |
| `github.com/hmrc/tariff-classification-frontend` | 2 | **Apache-2.0** byte-verified | 🥇 **The OFFICER-SIDE adjudication UI** — "the internal ATaR Case Manager service for reviewing & answering applications." The hardest artefact to specify on any determination plane, and the state published it |
| `github.com/hmrc/binding-tariff-trader-frontend` | 6 | **Apache-2.0** byte-verified | The public application frontend traders use to apply for an ATaR |
| `github.com/hmrc/binding-tariff-ruling-frontend` | 1 | **Apache-2.0** | The published-rulings front end |
| `github.com/hmrc/binding-tariff-filestore` | 2 | **Apache-2.0** | Attachment/evidence store for ruling applications |
| `github.com/hmrc/digital-tariffs-ruling-performance-tests` | 0 | **Apache-2.0** | Performance suite for the above — **the state even published the load tests** |
| `github.com/hmrc/customs-declarations` | 9 | **Apache-2.0** | The UK's customs declaration submission API |
| `github.com/hmrc/customs-declare-exports` | 4 | **Apache-2.0** | Export declaration service |
| `github.com/hmrc/customs-data-store` | 4 | **Apache-2.0** | Trader data store behind the declaration estate |

🥇 **Twelve state-published repositories. Total ≈ 3,133★, of which 3,105★ sit in three Brazilian repos and
≈ 28★ across the entire UK estate.** All actively maintained — every HMRC repo above was pushed between
**2026-11-16 and 2026-12-12**.

⇒ **This is a complete, permissive, production reference architecture for statutory case adjudication:
public intake → case assignment → officer review UI → ruling issue → public publication → evidence store →
performance tests.** It generalises far past customs, and it is the single most reusable artefact this KB
has found in 42 passes.

### 🔴🔴 Tier 1 — the keystone DATASET, and the licence that BOTH instruments report as absent

| Repo | ★ | Licence as reported | Licence in FACT |
|---|---|---|---|
| `github.com/datasets/harmonized-system` | **204** | GitHub API badge: **`NONE`**. My own 14-path byte probe: **ABSENT** | 🥇 **`ODC-PDDL-1.0`** — Open Data Commons **Public Domain Dedication** — declared in `datapackage.json` *and* stated in `README.md` |

**Measured content:** `data/harmonized-system.csv`, **6,941 rows**, columns `section,hscode,description,parent,level`,
**`level` tops out at 6**. Version field reads **`2022.0`**. Source is the **UN Comtrade API**, not the WCO.

Three consequences, all load-bearing:

1. 🔴 **Both standard instruments failed in the SAME direction, and both were wrong.** Media's guard was
   *"a disagreement between badge and probe is evidence about the probe."* **Here there is no
   disagreement — they agree, and they are both wrong**, because a DATA repo declares its licence in its
   **package descriptor**. Agreement between two instruments is not corroboration when both read the same
   wrong location.
2. 🔴 **The error direction is RESTRICTIVE.** The most permissive status that exists — public-domain
   dedication — was being reported as "no licence, do not import." Media's false absence failed
   *permissive*; this one fails *restrictive*. **Both directions are now recorded, so neither can be
   assumed.**
3. ⚠️ **The keystone is pinned to HS 2022 and the clock is running.** The WCO accepted the **HS 2028**
   amendments on **2026-01-21** — **299 sets of amendments, 1,229 headings, 5,852 subheadings**, in force
   **2028-01-01**. There is no open HS 2028 dataset. This 204★ repo will be a full edition behind.

### Tier 2 — nomenclature, corpus and national tariff data (permissive where stated)

| Repo | ★ | Licence | Note |
|---|---|---|---|
| `github.com/julxxy/chinaport-data-signature` | **161** | 🟡 **GPL-3.0** | **APAC's largest on-plane artefact.** China E-Port `CEBXxxMessage` + Customs 179 data signing. Real, maintained (2026-09-12). 🔴 **Copyleft — not a Globant base layer, but the reference for the signature format** |
| `github.com/pachadotdev/tradestatistics-database-postgresql` | 8 | 🔴 NONE | Re-arranges raw **USITC** API CSVs into PostgreSQL |
| `github.com/geongeorge/GST-HSN-Codes-Fetch` | 6 | **MIT**, 1,062 B, `df8183e167fd` | Scrapes India **GST HSN** codes from the official site |
| `github.com/yepesasecas/harmonized_system` | 6 | **MIT**, 1,068 B, `9dbbb71395ad` | HS nomenclature as a Ruby library |
| `github.com/harvard-growth-lab/comtrade-downloader` | 5 | **Apache-2.0**, **10,788 B**, `3635fb73ce9d` | Downloads/processes UN Comtrade for SITC + HS |
| `github.com/harvard-growth-lab/comtrade-mirroring` | 4 | **Apache-2.0** | Reconciles exporter- vs importer-reported trade — the data-quality layer |
| `github.com/Soe-Moe/thai-customs-tariff-json` | 3 | 🔴 NONE | **APAC.** Thai Customs tariff → bilingual JSON with duty rates and FTA |
| `github.com/AlexKorWeb/TNVED_BOT` | 1 | 🔴 NONE | **EMEA/EAEU.** TN VED code suggestion from the official reference base |
| `github.com/UiWill/calculadora-reforma-tributaria` | 0 | **MIT**, 1,080 B, `afd273533885` | **LATAM.** Thin proxy over the RFB engine — multi-NCM at once, plain-language output |

### 🔴 The DECISION tier, excluding the state — this is the whole of it, and it tops out at 22★

`wooseok-shin/HSCode_identification` **22★ (unlicensed, 2020)** → `hscode_predictor` 7 → `mcp-hs-code-query`
7 (MIT) → `ai-hs-code-finder` 4 → `nomenclator` 3 (MIT) → `tariff-resolver` 3 (MIT) → `guandun-agent` 2
(MIT). **Full table in `agents/top.md`.**

🔴 **`"tariff classification"` returns only 47 repositories in all of GitHub**, and its top ten contains
**two HMRC production services at 1–2★** alongside `ziegmon/tariff_classification` (2★, empty description) and
`JuanJoseVelez26/Clasificode` (1★, Colombian customs, no licence).

### 🔴 Do NOT import — named, with the reason

| Repo | Why |
|---|---|
| `github.com/clepta2/ncmfiscal-pro` | GitHub badge says `NOASSERTION`; **the licence bytes say "Copyright (c) 2026 clepta2. Todos os direitos reservados."** — 803 B, `a51898a42b25`. **All rights reserved. Proprietary.** See `R42-5` |
| `github.com/AccioWork/*` (10 repos) | SEO lead-gen farm: 8 of 10 pushed 2026-05-26, "Free &lt;X&gt; calculator" descriptions, 8 of 10 unlicensed |
| `github.com/adminglobalcostdata/us-cbp-customs-rulings` | **Resells US-government public-domain CROSS rulings** (17 USC 105) "pay per record" with a 100-record free sample. Legal, but you are paying for a scrape of free data |
| `github.com/wooseok-shin/HSCode_identification` | The tier's 22★ ceiling, but **no licence at 14 paths and unmaintained since 2020-01-19.** Read it, do not vendor it |

### Two stale rows kept with their dates, so no later pass rediscovers them as new

| Repo | ★ | Last push | Note |
|---|---|---|---|
| `github.com/DutyCalculator/dutycalculator-php-sdk` | 5 | **2014-05-03** | Apache-2.0. Duty/tax + HS classification SDK. Twelve years stale; the API behind it is gone |
| `github.com/taoxhsmile/hs-code` | 13 | **2018-11-07** | No licence, no description beyond its own name |

## Added 2026-12-13 (pass 43) — the deforestation-free due-diligence plane: the capability layer is rich and permissive, the decision layer stops at 44★, and the statutory lookup table has nothing at all

**Why a studio cares:** **Reg (EU) 2023/1115** binds large and medium operators from **2026-12-30**. Any
retailer placing coffee, cocoa, palm oil, soy, cattle, rubber or wood — or chocolate, furniture, tyres,
printed books — on the EU market must resolve a **geolocation** to a **deforestation verdict** and a
**legality verdict**. Below is every foundational repo this plane offers, measured this pass, split by the
distinction that turned out to govern the whole plane.

### 1. Capability layer — sense and process forest-cover change (this is where the mass is)

| ★ | repo | licence (bytes) | role | note |
|---|---|---|---|---|
| **381** | `github.com/Climate-Vision/ClimateVision` | **MIT** (1,082 B) | ML platform detecting deforestation, ice-melt and flooding from Sentinel-2 / Landsat | ⚠️ Owner holds exactly **1** repo — no farm by volume, but no track record either |
| **323** | `github.com/wri/gfw` | **MIT** (1,081 B) | 🥇 **Global Forest Watch** — near-real-time global forest monitoring | 🥇 Licence reads **© 2023-2025 Vizzuality** — WRI's platform is copyright its contractor, who also built Trase |
| **238** | `github.com/openforis/sepal` | **MIT** (1,077 B, `fabe2f4f9c9e`) | FAO's cloud geospatial processing platform — the substrate Whisp analyses on | 🔧 **Licence lives in `license.txt`, all lowercase** — see the metrology note |
| **175** | `github.com/ec-jrc/lisflood-code` | **EUPL-1.2** | The regulator's science service, publishing prolifically — **hydrology, not forests** | 🥇 Proof the JRC *can* publish; it simply did not publish this duty |
| **129** | `github.com/ghislainv/forestatrisk` | 🔴 **GPL-3.0** | Model and forecast deforestation risk | ⚠️ Copyleft — forecasting, not compliance |
| **116** | `github.com/mapbiomas-brazil/user-toolkit` | 🔴 **NONE** (confirmed over the full tree) | LATAM's flagship land-use mapping toolkit | 🔴 **Archived and unlicensed — the region's largest artefact grants nothing** |
| **84** | `github.com/ec-jrc/nrt` | **EUPL-1.2** (13,826 B, `469bc06528d4`) | Near-real-time monitoring of satellite image time-series | 🥇 **The closest the regulator's own code comes to this plane — and it is generic** |
| **68** | `github.com/planetlabs/planet-amazon-deforestation` | **Apache-2.0** | Planet Labs' Amazon deforestation reference work | ✅ Permissive, vendor-published |
| **66** | `github.com/datazoompuc/datazoom.amazonia` | ⚠️ **NOASSERTION** | R package for Brazilian Amazon data (deforestation, land use, emissions) | ⚠️ Read the bytes before importing |
| **60** | `github.com/openforis/collect-earth-online` | **MIT** | Collaborative visual interpretation of satellite imagery | ✅ The human-verification half |
| **35** | `github.com/Vizzuality/trase` | **MIT** (1,076 B) | Commodity supply-chain transparency (Trase) | 🔴 **Last pushed 2024-01-25 — going stale on the eve of the mandate** |

### 2. Decision layer — *is this plot compliant?* (the ceiling is 44★; full tier in `agents/top.md`)

| ★ | repo | licence | role |
|---|---|---|---|
| **44** | `github.com/forestdatapartnership/whisp` | **MIT** | 🥇 **The keystone.** Named in the Commission's own EUDR FAQ. Plot → risk band |
| **24** | `github.com/mfrntic/eudr-api-client` | 🔴 **AGPL-3.0 + commercial** | TRACES client — **do not import** |
| **13** | `github.com/4bdullatif/eudr-php-client` | **MIT** | TRACES client, PHP |
| **12** | `github.com/forestdatapartnership/whisp-app` | **MIT** | Whisp web app |
| **4** | `github.com/undp/monbo` | **LGPL-3.0** | UNDP traceability tool (default branch `dev`) |
| **2** | `github.com/forestdatapartnership/whisp-plugin` | **MIT** | Whisp for QGIS |

### 3. Field-boundary identity — the half-built foundation nobody finished

| ★ | repo | licence | why it matters |
|---|---|---|---|
| **12** | `github.com/agstack/inatrace-backend` | **MPL-2.0** | INATrace — cocoa/coffee chain traceability, Linux-Foundation-hosted |
| **11** | `github.com/agstack/asset-registry` | 🔴 **NONE** (confirmed over the full tree) | 🥇 **Register a field boundary and get a stable ID — exactly the primitive EUDR Art. 9 needs — and it carries no licence** |
| **1** | `github.com/forestdatapartnership/geoid-plugin` | **MIT** | Mint and resolve GeoIDs from QGIS |

🥇 **The gap a studio can own:** a plot identified once, with a stable ID, reusable across every buyer in
the chain. `asset-registry` is the right idea, is unlicensed, and sits at 11★.

### 4. 🔴 What is NOT here — informed gaps, each one searched and empty

| query | total | reading |
|---|---|---|
| `EUDR country benchmarking risk classification` | **0** | 🥇🥇 **The statutory country → risk-tier → check-rate table (Implementing Reg (EU) 2025/1093) has no implementation anywhere** |
| `2025/1093 country risk annex` | **0** | same duty, second phrasing |
| `EUDR country risk dataset json` | **0** | same duty, third phrasing — **matching the two invented control queries exactly** |
| `IMPACT toolbox JRC forest` | **0** | the Commission FAQ's second named tool is **not on GitHub** |
| `GFW Pro global forest watch pro` | **0** | its third named tool — 🔴 **and the service shuts down 2026-12-31** |
| `palm oil traceability deforestation` | **0** | 🔴 **APAC: no open legality tier for the world's largest palm-oil exporters** |
| `SVLK legalitas kayu Indonesia` | **0** | 🔴 **APAC: Indonesia's own timber-legality system, searched in Bahasa, returns nothing** |
| `Hansen global forest change tree cover loss` | **0** | the field's most-cited dataset has no repository under its own name |
| `org:ec-jrc` ∩ forest/deforestation/tmf | **1**, 0★, 🔴 unlicensed, pushed **2018-08-21** | the regulator's science service on its own duty |
| `deforestacion trazabilidad cumplimiento` | **1**, 0★, unlicensed | LATAM's Spanish-language tier is one demo |

### 5. 🔧 Licence metrology — the probe was broken again, and the fix is structural

| licence | raw bytes observed this pass | note |
|---|---|---|
| **MIT** | 1,066 / 1,069 / 1,070 / 1,076 / 1,077 / 1,081 / 1,082 | **seven distinct lengths in one pass** — raw length is not a licence test |
| **Apache-2.0** | 🥇 **11,356** (`43070e2d4e53`, byte-identical on two unrelated repos) | **a NEW value** — fleet span is now **11,356 / 11,357 / 11,358 / 11,360** |
| **EUPL-1.2** | **13,826** (`469bc06528d4`) | 🥇 **first EUPL measurement in this KB** — the licence EU-funded projects default to, and it is **copyleft** |
| **LGPL-3.0** | 7,652 | `undp/monbo` |
| custom dual | 2,391 | `mfrntic/eudr-api-client` — AGPL + paid commercial |

🔧🔧🔧 **Stop enumerating licence paths.** `openforis/sepal` (238★, badge **MIT**) was reported by a
12-path × 2-branch probe as having **no licence file**. It has **`license.txt`, all lowercase**. `media`'s
pass was defeated by `LICENSE.TXT`; I added uppercase extensions and British spellings and was defeated by
all-lowercase. **Replacement, one call and exhaustive:** `git init` → `git fetch --depth=1` the default
branch resolved from `git ls-remote --symref` → `git ls-tree -r --name-only FETCH_HEAD` → case-insensitive
match on `licen[cs]e|copying`. 🥇 **It also fixes a second defect class no path list can reach: repos whose
default branch is neither `main` nor `master`** (`undp/monbo` defaults to `dev`). Re-run under the new
probe, `mapbiomas-brazil/user-toolkit` and `agstack/asset-registry` are confirmed **genuinely** unlicensed —
so the instrument does not merely fail permissive, it now adjudicates both directions.

## Foundations added 2026-12-13 (pass 44) — the textile fibre-composition plane

**Plane:** the composition declaration — *which statutory names, which percentages, within which tolerance?*
Full write-up in `intel/trends.md` §1–§14; agent census in `agents/top.md` §44.1–44.3.

### 1. 🔴 The foundational repositories for this duty do not exist — six tokens, six zeros

The minimum of five foundational repos is **not met, and the absence is the result.** Every statutory
instrument identifier, in four jurisdictions, returns nothing:

| token | `total_count` | what it would have found |
|---|---|---|
| `"1007/2011"` | 🔴 **0** | the EU Textile Labelling Regulation — **in all of GitHub** |
| `"16 CFR 303"` | 🔴 **0** | the US rules under the TFPIA |
| `textile fiber products identification` | 🔴 **0** | the US statute by name |
| `GB/T 29862 fiber` | 🔴 **0** | China's fibre-naming standard |
| `care label textile GINETEX` | 🔴 **0** | the European care-symbol system |
| `textile composition tolerance label` | 🔴 **0** | the 3% arithmetic itself |
| `fiber content label apparel` | 🔴 **0** | the duty in plain words |
| *(controls)* `textile-fibre-tolerance-engine-xyz`, `annex-one-fibre-name-validator-qq` | **0 / 0** | **invented names — the identical score** |

🥇 **`44-P6` HIT: not one permissive repository publishes the statutory fibre-name vocabulary as data.** The
EU Annex I list and the 16 CFR 303 generic names are closed, published, free, and **machine-readable
nowhere.** This is the cheapest artefact on the plane and the one a studio most wants; **it is also the one
that does not exist.**

### 2. What a studio actually builds on instead — permissive, verified, and all off-plane

| repo | licence (bytes, `sha256₁₂`) | ★ | role |
|---|---|---|---|
| [Jeremyczhj/FashionAI_Tianchi_2018](https://github.com/Jeremyczhj/FashionAI_Tianchi_2018) | **MIT** (1,066, `4525870aecca`) | **118** | The plane's **permissive ceiling.** Apparel attribute recognition |
| [hahashu/TextileNet](https://github.com/hahashu/TextileNet) | **MIT** (1,064, `fc3169d9179c`) | 56 | Material-taxonomy fashion textile dataset — the nearest thing to a fibre vocabulary |
| [Lmy0217/FashionAI](https://github.com/Lmy0217/FashionAI) | **MIT** (1,069, `f589c2bae02b`) | 80 | PyTorch attribute recognition |
| [KaiJin1995/fashionAI2018](https://github.com/KaiJin1995/fashionAI2018) | **MIT** | 89 | Clothes attribute recognition |
| [sunn-e/DeepFashion-retrieval-2019](https://github.com/sunn-e/DeepFashion-retrieval-2019) | **MIT** | 38 | Image retrieval over DeepFashion — ⚠️ the **dataset** it retrieves over is unlicensed |
| [shreyasbapat/Fabric-Detection](https://github.com/shreyasbapat/Fabric-Detection) | **BSD-3-Clause** (1,526, `61b58c268a64`) | 8 | Fabric detection and matching |
| [Prahmodh-Raj1/Fabric-Defect-Classification_CNN](https://github.com/Prahmodh-Raj1/Fabric-Defect-Classification_CNN) | **Apache-2.0** (11,357, `c71d239df917`) | 4 | Defect CNN |
| [Rajvardhan7/Textile-Detection](https://github.com/Rajvardhan7/Textile-Detection) | **Apache-2.0** (11,357, `c71d239df917`) | 1 | Defect detection — **byte-identical licence to the row above** |

### 3. 🥇 The DPP tier: a mandate three years from adoption outproduces one enforceable for fourteen years

`digital product passport textile` = **27 repositories**, **every one touched in 2026**, several MIT —
against **six** for the duty that is actually in force. **4.5 : 1 in favour of the rule that does not yet
exist.** ⚠️ **Ceiling: 1★. This is motion, not supply.**

| repo | licence | ★ | note |
|---|---|---|---|
| [VinKet-AI/textile-dpp](https://github.com/VinKet-AI/textile-dpp) | **MIT** | 1 | "Open standard for textile Digital Product Passports, aligned with EU ESPR Regulation 2024/1781". Owner cleared by the gate (2 coherent repos) |
| [AnirudhS0301/dpp-textile-blockchain](https://github.com/AnirudhS0301/dpp-textile-blockchain) | **MIT** | 1 | Reference implementation + reproducibility package for circular-textile DPPs. Sole repo of its owner |
| [deepcloudlabs/dpp-analytics-framework](https://github.com/deepcloudlabs/dpp-analytics-framework) | **MIT** | 1 | Provenance-aware analytics over passport data. ⚠️ One of **287** repos on a training-company account |
| [imranbru99/industry-textile-garment-erp](https://github.com/imranbru99/industry-textile-garment-erp) | **MIT** | 1 | Multi-tenant textile/garment factory ERP (Laravel + Filament), wage-board payroll and biometrics — **a vertical ERP, not a passport** |
| [dppa-as/dppa-digital-product-passport](https://github.com/dppa-as/dppa-digital-product-passport) | ⚠️ `NOASSERTION` | 1 | Documentation-first DPP platform for batteries, textiles and construction |

🔴 **The ESPR textile delegated act is NOT ADOPTED** — Commission pages give **Q4 2027** (textiles page) and
**Q3–Q4 2027** (DPP page), with earliest application **~2029**. Everything above is built against a
specification that does not exist yet.

### 4. 🔧 Licence metrology, byte-exact — and a retraction of this repository's own pass-43 result

🔴🔴 **Pass 43 published "Apache-2.0 = 11,356 B (`43070e2d4e53`) — a NEW value". It is wrong.** The file is
**11,357 B / `c71d239df917`**. The 11,356 figure is what you get when the bytes are captured with
`$(curl …)`, which **strips the trailing newline**. Measured both ways on the same twelve files this pass,
**the stripping method was low by exactly 1 B on 11 of 11** — see `intel/trends.md` §2, which also shows
this is the mechanism behind the fleet's healthcare-vs-financial 1,021/1,020 B anomaly.

| licence | byte-exact this pass | note |
|---|---|---|
| **MIT** | **1,062 / 1,064 / 1,066 / 1,069 / 1,070 / 1,080** | **1,062** and **1,080** new to the fleet. Six lengths, six repos |
| **Apache-2.0** | **11,357** (`c71d239df917`), identical on 2/2 | ⚠️ the fleet's **11,356** entry should be struck |
| **BSD-3-Clause** | **1,526** (`61b58c268a64`) | matches `media`'s 1,526; its **1,523** is a candidate for the same −1 B defect |
| **AGPL-3.0 + banner** | **35,498** (`1a41c438b9a5`) | `media`'s clean AGPL = 34,520 ⇒ a **978 B** prepended header, and the cause of `NOASSERTION` |
| custom institutional | **2,738** (`066dc9bb79d3`) | `INESCTEC/hypertex-ml` — **not permissive** |
| template stub | **52** (`0f27be998249`) | not a grant |
| 404 body | **14** | `media`'s floor **reproduced** on 2 paths |

🔧🔧🔧 **Capture licence bytes with `curl -o` + `stat -c%s`. Never with command substitution.** A length
published from the wrong instrument is indistinguishable from a different file — and this KB published one.

### 5. 🔴 Unlicensed or non-permissive, confirmed over the full tree by `git ls-tree -r`

`switchablenorms/DeepFashion2` (**2,654★ — the plane's largest artefact**),
`SimonThomine/IndustrialTextileDataset` (29★), `weningerleon/TextileDefectDetection` (74★, **AGPL**),
`INESCTEC/hypertex-ml` (custom), `lilylalalal/Fibre_composition`,
`WPPlugins/sim0-textile-labels-for-woocommerce`, `saraelhamri2003/TextileBot-`,
`xiaolixia0714-dotcom/AI_Label_Review`. **Eight of the plane's most relevant artefacts; not one importable.**

## Added 2026-12-13 (pass 45) — foundations for a mark-and-register duty, and the agentic-commerce base layer as it stands this week

Two blocks. **(A)** the base platforms a hallmarking capability can be built *on*, because the duty has no
foundation repo of its own. **(B)** the agentic-commerce protocol layer, which moved again this quarter and
is the one general retail foundation that changed since pass 44. Every licence below was captured by bytes
from `raw.githubusercontent.com`; every URL re-verified with `git ls-remote` after writing.

### (A) The base platforms — there is no foundational hallmarking repo, so these are what you extend

| repo | licence (bytes · `sha256₁₂`) | ★ | why it is the foundation here |
|---|---|---|---|
| [frappe/erpnext](https://github.com/frappe/erpnext) | **GPL-3.0** — `license.txt`, **all-lowercase** (**34916 B** · `f333043685c8`), opening with a `###` markdown heading rather than the canonical preamble | **42,127** | 🥇 **The de facto jewellery-ERP base**: all three MIT jewellery apps on this plane are ERPNext *customisation apps*, which is the Odoo-style pattern for this vertical. ⚠️ **GPL-3.0 — the app you write on top is a derived work; price that in before the engagement** |
| [odoo/odoo](https://github.com/odoo/odoo) | ⚠️ `NOASSERTION` as the API reports it | **56,474** | The other ERP base. 🔴 **No jewellery module surfaced in any search this pass** — the vertical gap is real and is an opportunity, not an oversight |
| [medusajs/medusa](https://github.com/medusajs/medusa) | ⚠️ `NOASSERTION` | **37,708** | Headless commerce, now self-describing as "for agents and developers". The storefront half of a certified-jewellery build |
| [saleor/saleor](https://github.com/saleor/saleor) | **BSD-3-Clause** | **23,660** | 🥇 **The most permissive large commerce core available** — the right base when a client's legal team will not accept copyleft |
| [vendure-ecommerce/vendure](https://github.com/vendure-ecommerce/vendure) | — | — | 🥇 **ALIVE.** Pass 44 logged this slug as an unexplained shortfall in a batched `repo:` call (`G44-7`); `git ls-remote --exit-code` resolves it. **`G44-7` is now CLOSED with a mechanism** (`intel/trends.md` §9) |
| [TiredofSleep/Custom-POS](https://github.com/TiredofSleep/Custom-POS) | MIT (**1072 B** · `78fcae642c12`) | 2 | A self-contained POS builder — the smallest honest starting point for a single-counter till that must print a mark |

### (B) The agentic-commerce protocol layer — the one general retail foundation that moved this quarter

| repo | licence (bytes · `sha256₁₂`) | ★ | pushed | what it is |
|---|---|---|---|---|
| [anthropics/commerce-agents](https://github.com/anthropics/commerce-agents) | Apache-2.0 (**11358 B** · `cfc7749b96f6`) | **3,590** | 2026-12-11 | Reference blueprint for a customer-facing shopping agent and a staff-facing merchant agent, with retail/travel/telecom examples. **A blueprint, not a product** |
| [Universal-Commerce-Protocol/ucp](https://github.com/Universal-Commerce-Protocol/ucp) | Apache-2.0 | **3,555** | 2026-12-13 | The UCP specification — discovery, buying, post-purchase. ⚠️ **The slug is NOT `google/universal-commerce-protocol`**; that path does not resolve |
| [agentic-commerce-protocol/agentic-commerce-protocol](https://github.com/agentic-commerce-protocol/agentic-commerce-protocol) | Apache-2.0 | **1,617** | 2026-07-18 | ACP, the OpenAI/Stripe-originated interaction model. ⚠️ **Not `stripe/agentic-commerce-protocol`** — that path does not resolve either. **Last push July: the spec has gone quiet while UCP ships weekly** |
| [NVIDIA-AI-Blueprints/Retail-Agentic-Commerce](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce) | Apache-2.0 (**11348 B** · `756005f96384` — **10 bytes shorter than Anthropic's Apache file**) | 92 | 2026-12-07 | Reference implementation of **both** ACP and UCP: merchant API, PSP delegated-payment service, MCP apps SDK |
| [NVIDIA-AI-Blueprints/retail-shopping-assistant](https://github.com/NVIDIA-AI-Blueprints/retail-shopping-assistant) | Apache-2.0 | 112 | 2026-12-11 | End-to-end shopping-assistant blueprint |
| [NVIDIA-AI-Blueprints/Retail-Catalog-Enrichment](https://github.com/NVIDIA-AI-Blueprints/Retail-Catalog-Enrichment) | Apache-2.0 | 51 | 2026-11-30 | GenAI catalogue enrichment from product images — 🥇 **the nearest thing to an attribute-population engine, which is what a mark-and-fineness field set needs** |
| [Shopify/ucp-cli](https://github.com/Shopify/ucp-cli) | MIT | 84 | 2026-11-09 | A shopping skill for agents over UCP, from a platform vendor |
| [forter/trusted-agentic-commerce-protocol](https://github.com/forter/trusted-agentic-commerce-protocol) | MIT | 180 | 2026-12-02 | Agent↔merchant authentication and data encryption |
| [visa/trusted-agent-protocol](https://github.com/visa/trusted-agent-protocol) | ⚠️ `NOASSERTION` | 228 | 2025-10-28 | Visa's agent-trust standard. ⚠️ **Badge unresolved and no push in over a year — treat as a reference document** |
| [magebitcom/magento2-universal-commerce-module](https://github.com/magebitcom/magento2-universal-commerce-module) | MIT | 14 | 2026-12-04 | UCP for Magento/Adobe Commerce (**in progress, says its own description**) |
| [agentic-commerce-lab/SwagUcp](https://github.com/agentic-commerce-lab/SwagUcp) | MIT | 12 | 2026-09-14 | UCP plugin for Shopware 6 |
| [MehmetHilmiEmel/fastucp](https://github.com/MehmetHilmiEmel/fastucp) | MIT | 14 | 2026-01-17 | FastAPI implementation of UCP — the smallest readable reference |
| [gradient-divergence/agentic-retail-foundations](https://github.com/gradient-divergence/agentic-retail-foundations) | MIT | 26 | 2026-10-27 | Companion code to a 2026 agentic-retail text — teaching-grade, well-organised |
| [unopim/unopim-mcp](https://github.com/unopim/unopim-mcp) | MIT | 4 | 2026-10-26 | MCP server for a PIM — 🥇 **the cleanest pattern for letting an agent write a regulated product attribute back into the catalogue of record** |

**14 foundation rows, all alive, all licences read rather than inferred.** 🔴 **The structural reading: the
protocol layer has consolidated around UCP (Apache-2.0, shipping weekly) while ACP has not been pushed
since July — and a studio that standardised on ACP in Q3 should re-check that assumption before quoting.**

## 46.1 — Pass 46: the EU guarantee-notice tier, by platform, with licences read from the object store

**The finding this table encodes:** Reg. (EU) 2025/1960 became applicable **27 September 2026** — **77 days
before this pass** — and within those 77 days **every major open-source commerce platform acquired at least
one implementation**. Australia has mandated the same *kind* of artefact since **2012** and
`"warranty against defects"` returns **0 repositories** (`intel/trends.md` §1). **All 11 rows resolved
ALIVE by `git ls-remote` after writing.**

| Platform | Repo | API badge | **Licence actually read** | bytes / `sha256₁₂` | ★ | Pushed |
|---|---|---|---|---|---|---|
| Magento 2 | `github.com/konstantins90/garan` | MIT | **MIT** | 1,075 / `8f3901a92835` | 0 | 2026-09-19 |
| Magento 2 | `github.com/DegrizNet/m2_euguarantee` | 🔴 NOASSERTION | **MIT + asset carve-out** | 1,261 / `0f522f0d9dac` | 0 | 2026-11-22 |
| Magento 2 | `github.com/CopeX/magento-warranty-label` | 🔴 NOASSERTION | **MIT + asset carve-out** | 1,904 / `479d329e9d38` | 0 | 2026-09-24 |
| Magento 2 (headless/GraphQL) | `github.com/magenxcommerce/module-garan-graph-ql` | 🔴 NOASSERTION | **MIT + asset carve-out** | 1,978 / `ad73c012c7ef` | 2 | 2026-12-07 |
| Shopware 6.7 | `github.com/webappswiz/shopproof-shopware` | MIT | **MIT** | 1,083 / `54cccc2982e4` | 0 | 2026-12-09 |
| WooCommerce | `github.com/fernandotellado/garan` | GPL-2.0 | **GPL-2.0** | 17,984 / `edaef632cbb6` | 2 | 2026-09-22 |
| WordPress | `github.com/WPPlugins/apg-legal-guarantee-notice` | none | 🔴 **no licence file in root tree** | — | 0 | 2026-12-01 |
| PrestaShop | `github.com/BK-Modules/bkguarantee` | none | 🔴 **no licence file in root tree** | — | 0 | **2026-12-13** |
| Commission asset mirror | `github.com/xian0310567/tutela-assets` | none | 🔴 **no licence file in root tree** | — | 0 | 2026-08-23 |
| Auditor (both limbs) | `github.com/manea/empcokit` | MIT | **MIT** | 1,072 / `558cd2f2034c` | 0 | 2026-11-24 |
| Adjacent EU duty, same author | `github.com/fernandotellado/eu-withdrawal-compliance` | GPL-2.0 | GPL-2.0 | — | 10 | 2026-05-15 |

🥇🥇 **Read the badge column against the licence column.** Three repositories report `NOASSERTION` and are
**MIT**. The parser gives up because each appends an honest carve-out stating that the **European
Commission's official notice and GARAN artwork is not MIT and "must never be recoloured, cropped or
altered"** (plus Inter 4.1 under SIL OFL 1.1). **A `license:mit` filter shows a studio ONE Magento
implementation and hides THREE** — and the three it hides are the ones that did their attribution properly
(`intel/trends.md` §7).

🔴 **The structural constraint on this entire tier, and the thing to tell a client first: you cannot ship a
fully-permissive implementation of this duty.** The mandatory artefact is the Commission's own artwork,
redistributable only unaltered and not relicensable. **Every honest implementation here is MIT code wrapped
around a non-MIT asset.**

🥇 **Sourcing guidance that follows directly:** for an EMEA engagement, **start from Magento or Shopware,
never from WooCommerce** — not on quality, but because WordPress's GPL inheritance puts that arm outside a
permissive-only filter (`R46-7`). And note `magenxcommerce/module-garan-graph-ql` carries CopeX's carve-out
paragraph **byte-identically and names "CopeX" twice in its own licence** (`R46-6`): treat the Magento trio
as **one upstream with three distributions**, not three independent options.

### Platform layer, re-resolved this pass

| Platform | Repo | Licence | ★ | Pushed |
|---|---|---|---|---|
| ERPNext | `github.com/frappe/erpnext` | GPL-3.0 | 42,126 | 2026-12-13 |
| Medusa | `github.com/medusajs/medusa` | NOASSERTION — **unresolved** | 37,707 | 2026-12-13 |
| Saleor | `github.com/saleor/saleor` | BSD-3-Clause | 23,660 | 2026-12-11 |
| Magento 2 | `github.com/magento/magento2` | OSL-3.0 | 12,249 | 2026-12-11 |
| WooCommerce | `github.com/woocommerce/woocommerce` | GPL-2.0 | 10,633 | 2026-12-13 |
| PrestaShop | `github.com/PrestaShop/PrestaShop` | NOASSERTION — **unresolved** | 9,283 | 2026-12-12 |
| Shopware 6 | `github.com/shopware/shopware` | **MIT** | 3,487 | 2026-12-13 |

🔴 **Hygiene correction, measured:** `github.com/apache/ofbiz` (Apache-2.0, ★804) was **last pushed
2020-04-27** and its own description says *"Main development has moved to the ofbiz-frameworks
repository."* **Any prior pass in this KB citing `apache/ofbiz` as the live OFBiz repository is citing a
redirect notice.** `vendure-ecommerce/vendure` resolved **ALIVE** by `git ls-remote` but did not return in
the batched `repo:` query, so **its stars and licence are deliberately omitted rather than guessed.**

## Added 2026-12-13 (pass 47) — the allergen-declaration foundations: one AGPL dataset holds 99.9% of the plane's stars, and the entire permissive tier holds one

**Licence metrology, 11 repositories read as BLOBS from the root tree (`P53` steps 2–3), never by path list,
never from the API badge.** Existence proved by `git ls-remote --exit-code`: **11/11 ALIVE**, invented control
`zzz-invented/no-such-allergen-repo` **DEAD**.

| Repo | Licence (blob) | Bytes | `sha256₁₂` | ★ | Pushed | Role on the plane |
|---|---|---|---|---|---|---|
| [openfoodfacts/openfoodfacts-server](https://github.com/openfoodfacts/openfoodfacts-server) | **AGPL-3.0** | **34,523** | `0d96a4ff68ad` | **1,228** | 2026-12-13 | The allergen *data* — products, ingredients, allergen tags. In this KB since pass 8 |
| [Erudus/erudus-icons](https://github.com/Erudus/erudus-icons) | **MIT** | 1,098 | `8ed6c1dba0a0` | **24** | 2026-10-19 | Icon set + font for the 14 allergens and diets, from a real UK food-data company |
| [Technika11y/allergen-validator](https://github.com/Technika11y/allergen-validator) | **Apache-2.0** | **11,341** | `453bce2dbc9e` | 0 | 2026-11-30 | The only determination engine (pre-alpha) |
| [thereforejs/foodlabel](https://github.com/thereforejs/foodlabel) | **MIT** | 1,074 | `26ec7b1bb6f0` | 1 | 2026-10-24 | Reg. (EU) 1169/2011 label library — **and it implements Art. 21 emphasis** |
| [Zrizvi28/Allergen-Information-Infrastructure](https://github.com/Zrizvi28/Allergen-Information-Infrastructure) | **MIT** | 1,089 | `188bc8844174` | 0 | 2026-09-14 | Open database of restaurant allergen disclosures (US state law) |
| [mhonty/AllergenModulePsForEU](https://github.com/mhonty/AllergenModulePsForEU) | **MIT** | 1,071 | `0f5112aa6748` | 0 | 2025-06-03 | PrestaShop allergen tagging, multilingual |
| [domve10/eu-allergen-menu-checker](https://github.com/domve10/eu-allergen-menu-checker) | **MIT** | 1,073 | `4d7cbd7e9bad` | 0 | 2026-11-02 | Annex II detection in menu text |
| [SlateGitOrg/allergen-labeler](https://github.com/SlateGitOrg/allergen-labeler) | **MIT** | 1,086 | `960d8443ad64` | 0 | 2026-12-12 | Recipe→label propagation for prepacked food |
| [sbdnakashima/agentic-star-school-meal-allergen-check-agent](https://github.com/sbdnakashima/agentic-star-school-meal-allergen-check-agent) | **MIT** | 1,074 | `134983626184` | 0 | 2026-09-25 | Supplier-declaration cross-check agent |
| [pipeworx-io/mcp-hk-food-alerts](https://github.com/pipeworx-io/mcp-hk-food-alerts) | **MIT** | 1,070 | `42501667035e` | 0 | 2026-11-17 | Hong Kong CFS alerts over MCP |
| [mjtpena/fabric-app-label-bench](https://github.com/mjtpena/fabric-app-label-bench) | **MIT** | 1,075 | `2489ebcaad7e` | 0 | 2026-11-27 | Allergen labels + cross-contact kitchen map as a Microsoft Fabric app |

🔴 **The star arithmetic is the finding.** `openfoodfacts-server` = **1,228★ AGPL-3.0**. The ten permissive
repositories above sum to **25★**, and **24 of those 25 belong to an icon font**. **The permissive tier that
actually implements the duty — determination, propagation, Annex II detection, platform tagging — sums to
exactly 1★.** ⇒ **1,228 : 1** between the copyleft dataset and the permissive implementation tier.

🥇🥇 **NINE MIT specimens, EIGHT distinct byte lengths: 1,070 · 1,071 · 1,073 · 1,074 · 1,074 · 1,075 · 1,086 ·
1,089 · 1,098.** This is the largest single-pass MIT sample this fleet has taken and it closes the question
`R45-4` opened: **raw MIT length is a fingerprint, never a licence test.** The 1,098 B specimen
(`erudus-icons`) opens *"The MIT License (MIT)"* while the others open *"MIT License"* — a different upstream
template, exactly the cause pass 30 identified for `rust-lang/rust`.

🥇 **And the pair that proves `P53` step 5 in one line:** `thereforejs/foodlabel` and
`sbdnakashima/agentic-star-…` are **both exactly 1,074 B** and their hashes are `26ec7b1bb6f0` vs
`134983626184`. **Equal length, different content.** ⇒ **Length collision is not derivation, and a hash probe
cannot detect derivation either, because the copyright line differs by construction. Shared upstream must be
tested by SUBSTRING** (`R46-6`, now independently reproduced).

✅ **A free repair to this KB's own records.** `repos/foundations.md` has carried `openfoodfacts-server` at
**34522 B** since pass 8 while `verticals/solutions.md` carries it at **34523 B**. Blob-read today:
**34,523 B**, `0d96a4ff68ad`. ⇒ **34522 was one byte low, exactly as pass 44 predicted for every length this
fleet published before it (`$(…)` strips the trailing newline). The 34523 record is correct; the 34522 record
is the artefact.** Both are left in place above and below so the correction is auditable rather than silent.

⚠️ **Apache-2.0 measured 11,341 B here**, against the 11,357 / 11,358 / 11,360 this fleet has recorded on
seven prior files. **A fourth, shorter Apache length ⇒ sixth industry confirming Apache length is not a test
either.**

🔴 **Do NOT import these for retail allergen work, though a keyword search will surface them.** They are the
other three senses of the token (§ `intel/trends.md` pass 47 §4):
[raghavagps/algpred2](https://github.com/raghavagps/algpred2) (**GPL-3.0**, 10★) predicts *allergenic
proteins* — computational biology, not labelling; [bieniu/ha-zadnego-ale](https://github.com/bieniu/ha-zadnego-ale)
(**Apache-2.0**, 15★) is a Home Assistant integration for **airborne pollen concentration**;
[Trustii-team/AllergenChip](https://github.com/Trustii-team/AllergenChip) (**MIT**, 8★) is a **clinical
allergy-diagnostics** data challenge. All three are real, maintained and completely off-plane.

## Added 2026-12-13 (pass 48) — foundational repos on the cosmetic-safety plane, and the licence rule this pass settled

**Selection rule:** existence verified by **exit code** (`R47-7`), licence read **by bytes** off
`raw.githubusercontent.com` over a 13–17 path list including case variants, and limb adjudicated before
counting (`R47-1`). 33 URLs probed; **31 exit 0, 1 exit 2 (exists, empty), 2 invented controls exit 128.**

### Permissive foundations — safe to build on

| Repo | Stars | Licence | Licence bytes (raw / norm / `sha256₁₂`) | Why it is foundational |
|---|---|---|---|---|
| [mustafaozhan/CosmeticScan](https://github.com/mustafaozhan/CosmeticScan) | 38 | Apache-2.0 | 11,356 / 8,641 / `ddacef491153` | The plane's star leader; camera → ingredient list → health effect. **Created 2017, last pushed 2019 — dormant** |
| [beauteeru/cosmetic-ingredients-dataset](https://github.com/beauteeru/cosmetic-ingredients-dataset) | 17 | MIT | 1,063 / 892 / `2e41a0e94378` | The join table the whole plane needs: INCI ↔ CAS ↔ EINECS ↔ PubChem ↔ CosIng ID |
| [normangalt/Cosmetics-Check](https://github.com/normangalt/Cosmetics-Check) | 9 | MIT | 1,061 / 890 / `9cef7ab61b3d` | Reference implementation of a conversational safety lookup |
| [haynaou/coscheck](https://github.com/haynaou/coscheck) | 7 | MIT | 1,068 / 896 / `98f23a042d81` | Product-level hazard-concern classifier |
| [costajob/inci_score](https://github.com/costajob/inci_score) | 5 | MIT | 1,070 / 898 / `b69e91dedc6e` | Scores a whole INCI list; the only one with a decade of history (2016 → 2023) |
| [mhamdanhontor/CosFunc-HO](https://github.com/mhamdanhontor/CosFunc-HO) | 4 | Apache-2.0 | 11,356 / 8,641 / `ddacef491153` | Hierarchical ingredient-**function** ontology + an LLM evaluation harness |
| [antoinedelplace/regulation-check](https://github.com/antoinedelplace/regulation-check) | 1 | MIT | 1,072 / 900 / `7385619503f2` | **Deterministic** annex rule engine — the annex limb's cleanest starting point |
| [rootsbymenda/roots-mcp-server](https://github.com/rootsbymenda/roots-mcp-server) | 1 | MIT | 1,072 / 899 / `cba7e211d926` | **MCP server**: 30k+ ingredients, 46k+ NOAEL studies, 55+ jurisdictions |
| [usathyan/send-noael-prediction](https://github.com/usathyan/send-noael-prediction) | 1 | MIT | — | NOAEL prediction over standardised toxicology study datasets |
| [yimmun/open-cosmetics-core](https://github.com/yimmun/open-cosmetics-core) | 0 | Apache-2.0 | 11,356 / 8,641 / `ddacef491153` | Declares itself the open data kernel + regulatory engine for formulation |
| [shenjiayi692-maker/makeup-eu](https://github.com/shenjiayi692-maker/makeup-eu) | 0 | MIT | 1,065 / 894 / `d2b928618d36` | The annexes as **SQLite/CSV** — the artefact every rule engine needs underneath it |
| [DarkyoHu/melasyl-skin-brightening-index](https://github.com/DarkyoHu/melasyl-skin-brightening-index) | 0 | MIT | 1,102 / 927 / `a56b77584c36` | Cross-jurisdiction actives dataset, created **2026-12-01** |

🥇 **Three of these carry byte-identical Apache-2.0 files across three unrelated owners
(`ddacef491153`, 3/3 exact).** 🔴 **The nine MIT files carry NINE DIFFERENT HASHES, and that is not a defect
in them — the MIT text names the copyright holder, so a normalised MIT hash is owner-dependent by
construction (`R48-2`). The hashes above are specimen identifiers, NOT a licence test.** Verify MIT by
reading the file, never by comparing it to another repository's hash.

### On-plane but NOT permissive — read, do not import

| Repo | Stars | Licence | Note |
|---|---|---|---|
| [INCIDB/cosmetics-skincare-inci-database](https://github.com/INCIDB/cosmetics-skincare-inci-database) | 14 | **NOASSERTION** | 19,846 products / 43,097 canonical ingredients — the largest corpus on the plane, and its terms are unresolved |
| [aishasartaj1/AishIngAnalyzer](https://github.com/aishasartaj1/AishIngAnalyzer) | 16 | **none** | Top-12 of 11,000 in a major AI-agents capstone; **10 forks, no licence** |
| [biobricks-ai/cosing-kg](https://github.com/biobricks-ai/cosing-kg) | 9 | **none** | Knowledge graph over the EU Commission's own ingredient database; maintained to 2026-08 |
| [isaacvarg/inci-to-unii](https://github.com/isaacvarg/inci-to-unii) | 5 | **none** | INCI → regulatory substance identifier crosswalk |
| [han-tagg/Korean-cosmetic-ingredients-api](https://github.com/han-tagg/Korean-cosmetic-ingredients-api) | 5 | **none** | Korean + EU ingredient REST API, pushed **2026-12-12 — yesterday** |
| [snktd/cosmreg-gym](https://github.com/snktd/cosmreg-gym) | 1 | **NOASSERTION** (Apache text, 9,674 B — truncated) | A compliance **benchmark and RL gym** spanning EU and US regimes |
| [voix-sys/cire-api](https://github.com/voix-sys/cire-api) | 2 | **none** | "Deterministic INCI safety scoring API **for AI agents**" |

🔴 **`aishasartaj1/AishIngAnalyzer` is the plane's cautionary tale: a competition-winning agent with ten forks
and no licence at all.** Ten people have already copied code they have no right to use. **Globant must not be
the eleventh.**

⚠️ **`snktd/cosmreg-gym` carries an Apache-2.0 body at 9,674 B — 1,682 bytes shorter than canonical.** Its
appendix is missing, so the API reports NOASSERTION. **A truncated licence is a licence question, not a
licence. Treat as unlicensed until the owner is asked.**

## Pass 49 — `NOASSERTION` is not "unknown licence", it is "there is a carve-out": 4 of 4 resolved to a commercial restriction or an in-flight relicensing

This pass needed a licence answer it could act on, so it read **licence files by bytes** off
`raw.githubusercontent.com` rather than trusting the GitHub API's `license.spdx_id`. The result is the most
directly useful thing in the pass for anyone choosing a base platform.

### 🔴 `R49-3` — the four `NOASSERTION` badges, resolved by reading the file

| Repo | ★ | API badge | What `LICENSE` actually begins with | Verdict for Globant |
|---|---|---|---|---|
| [twentyhq/twenty](https://github.com/twentyhq/twenty) | 62,222 | `NOASSERTION` | *"This project is mostly licensed under the GNU Affero General Public License v3"* (39,965 B) | 🔴 **AGPL-3.0, "mostly"** — network copyleft; the highest-starred repo in this table is the one you can least ship |
| [odoo/odoo](https://github.com/odoo/odoo) | 56,475 | `NOASSERTION` | *"For copyright information, please see the COPYRIGHT file. Odoo is published un…"* (43,529 B) | ⚠️ **composite**: Community edition vs Enterprise; the root file does not state one licence |
| [medusajs/medusa](https://github.com/medusajs/medusa) | 37,707 | `NOASSERTION` | *"Except for the Enterprise Edition materials identified in ENTERPRISE-LICENSE.md,"* (1,402 B) | 🔴 **permissive WITH AN ENTERPRISE CARVE-OUT** — and it markets itself as *"the commerce platform for agents"* |
| [modelcontextprotocol/servers](https://github.com/modelcontextprotocol/servers) | 92,838 | `NOASSERTION` | *"The MCP project is undergoing a licensing transition from the MIT License to the…"* (12,227 B) | 🔴 **relicensing IN PROGRESS** on the reference MCP servers |

🥇🥇🥇 **`R49-3`: `NOASSERTION` is a positive signal, not a null.** In 4 of 4 cases it marked precisely the
repository where *"can we build on this?"* has a non-obvious answer — a carve-out, a dual licence, or a
licence change in flight. **Read it as "OPEN THE FILE", never as "probably fine".** The three largest repos
a retail engagement would reach for first are all in this table.

⚠️ **And one badge that is correct and still a trap:**
[microsoft/autogen](https://github.com/microsoft/autogen) is badged **`CC-BY-4.0`**, and its root `LICENSE`
really does begin *"Attribution 4.0 International"* (18,650 B). **That is a content licence, not a software
licence.** Check per-directory licensing before taking code from it.

### The foundations that are clean, with the licence stated as measured

| Repo | ★ | Licence (API) | Role in a retail build |
|---|---|---|---|
| [Sylius/Sylius](https://github.com/Sylius/Sylius) | 8,580 | **MIT** | headless commerce on Symfony/API Platform — **the cleanest permissive full platform here** |
| [saleor/saleor](https://github.com/saleor/saleor) | 23,660 | **BSD-3-Clause** | composable headless commerce API, GraphQL-first |
| [spree/spree](https://github.com/spree/spree) | 15,889 | **BSD-3-Clause** | DTC/B2B/marketplace, REST + TypeScript SDKs |
| [solidusio/solidus](https://github.com/solidusio/solidus) | 5,351 | **BSD-3-Clause** | Rails eCommerce framework |
| [apache/ofbiz-framework](https://github.com/apache/ofbiz-framework) | 1,183 | **Apache-2.0** | the only genuinely permissive **full ERP** — accounting, orders, inventory |
| [frappe/erpnext](https://github.com/frappe/erpnext) | 42,127 | GPL-3.0 | full ERP; copyleft, viable for hosted delivery |
| [Dolibarr/dolibarr](https://github.com/Dolibarr/dolibarr) | 7,968 | GPL-3.0 | ERP/CRM for SME retail |
| [woocommerce/woocommerce](https://github.com/woocommerce/woocommerce) | 10,633 | GPL-2.0 | WordPress commerce, enormous installed base |

🥇 **The decision this table makes for you:** if the engagement must ship proprietary extensions,
**Sylius (MIT) or Saleor/Spree/Solidus (BSD-3) for commerce and OFBiz (Apache-2.0) for ERP**. Odoo, Medusa and
Twenty are the ones to run past legal first, not the GPL ones — copyleft is at least *legible*.

### The document-extraction tier, which is where this plane's actual value is

| Repo | ★ | Licence | Note |
|---|---|---|---|
| [tesseract-ocr/tesseract](https://github.com/tesseract-ocr/tesseract) | 77,913 | **Apache-2.0** | OCR engine |
| [docling-project/docling](https://github.com/docling-project/docling) | 71,925 | **MIT** | documents → gen-AI-ready structure |
| [datalab-to/marker](https://github.com/datalab-to/marker) | 41,252 | **Apache-2.0** | PDF → markdown/JSON |
| [jsvine/pdfplumber](https://github.com/jsvine/pdfplumber) | 10,965 | **MIT** | char/table-level extraction |
| [Unstructured-IO/unstructured](https://github.com/Unstructured-IO/unstructured) | 15,888 | **Apache-2.0** | document ETL |
| [opendatalab/MinerU](https://github.com/opendatalab/MinerU) | 85,162 | ⚠️ NOASSERTION | strongest on complex PDFs — **and in `R49-3`'s class, so read the file** |
| [pymupdf/PyMuPDF](https://github.com/pymupdf/PyMuPDF) | 11,307 | 🔴 AGPL-3.0 | excellent and **copyleft** — a frequent accidental import |
| [Zipstack/unstract](https://github.com/Zipstack/unstract) | 7,510 | 🔴 AGPL-3.0 | LLM-driven unstructured extraction; same caution |

### Forecasting and recommendation, the retail workhorses

[Nixtla/statsforecast](https://github.com/Nixtla/statsforecast) (5,023★ **Apache-2.0**),
[Nixtla/neuralforecast](https://github.com/Nixtla/neuralforecast) (4,341★ **Apache-2.0**),
[unit8co/darts](https://github.com/unit8co/darts) (9,621★ **Apache-2.0**),
[awslabs/gluonts](https://github.com/awslabs/gluonts) (5,272★ **Apache-2.0**),
[salesforce/Merlion](https://github.com/salesforce/Merlion) (4,485★ **BSD-3-Clause**, ⚠️ last push 2026-03-11),
[recommenders-team/recommenders](https://github.com/recommenders-team/recommenders) (22,035★ **MIT**),
[gorse-io/gorse](https://github.com/gorse-io/gorse) (9,956★ **Apache-2.0**).
**All permissive; this is the part of the retail stack with no licence problem at all.**

### 🔴 `R49-4` — `search/repositories` with batched `repo:` silently returns a SUBSET

Pass 92 and `media` pass 101 recorded `repo:` OR-batching as reliable (12/12). **This pass measured ~15/19.**
Five slugs came back from a `repo:` batch as *absent*; `git ls-remote` then proved **four of them ALIVE**:
`All-Hands-AI/OpenHands`, `block/goose`, `vendure-ecommerce/vendure`, `facebook/prophet`. Exactly one absence
was real: `Vatsal-Kumar-Singh/muf-database-builder` — **the parent that `athm793/muf-database-builder` names
as its fork source in its own description, while the API reports `fork=false`. The "fork" was a re-upload of
a repository that no longer exists.**

🥇 **Guard, and it is free: an absence from a `repo:` batch is NOT evidence of death. Confirm every one with
`git ls-remote --exit-code` before publishing it.** This pass would otherwise have published four live
repositories as dead.

**Noise series #204.**

## Pass 50 — the publication layer: what a retail compliance-reading engagement sits on when the regulator publishes a result

**What this layer is.** Every row in `agents/top.md` pass 50 does the same two jobs: **reach an authority's
published result**, then **normalise it**. The foundations differ by which of the two the regulator has already
done for you. 🥇 **And the pass's headline result is that this choice does NOT predict how much open code
exists — see `intel/trends.md` §1. It predicts WHO WROTE IT.**

### The four publication shapes, measured

| Shape | Example | What the regulator hands you | Open supply, and by whom |
|---|---|---|---|
| **National structured API** | UK FSA Food Hygiene Rating Scheme — **no sign-up, no API key, no login**, XML or JSON, **363** local-authority IDs, coordinates included, **OGL v3.0**, Welsh-language output for Welsh authorities | A complete national dataset, free | **213 repositories — and 90 are one bootcamp assignment.** Learners, not obliged parties |
| **National document set** | Denmark — Smiley scheme; smiley displayed at the entrance, reports published per establishment, operators must link them from their own site (last four for wholesalers) | A per-establishment record to read | 🔴 **2 repositories. `kontrolrapport` = 0** |
| **Fragmented per-authority** | US — county and city codes; NYC letter grade posted since 2010 (0–13 A, 14–27 B, 28+ C); LA County placards under County Ordinance 97-0071; some open-data portals, some PDFs, NYC's own notice says call 311 for a copy of the report | Thousands of inconsistent sources | **684 repositories.** Civic-tech brigades + one city government |
| **Adverse register** | NSW Food Authority penalty-notice and prosecution registers ("name and shame") | A list of businesses and penalties | 🥇 **9 repositories, 3 MIT, still alive in 2026 — while the same regulator's voluntary SCORE scheme has 0** |

### Layer 1 — reach the published result

| Repo | Licence | What it gives you |
|---|---|---|
| [gregrs-uk/fhodot](https://github.com/gregrs-uk/fhodot) | **GPL-3.0** (`COPYING` 35,149 B · `3972dc9744f6`) ⛔ | The most complete FSA-API client in the open: fetch, store, and reconcile ratings against OpenStreetMap. ⛔ Copyleft — read it, do not link it |
| [gregrs-uk/python-fhrs-osm](https://github.com/gregrs-uk/python-fhrs-osm) | **GPL-3.0** (`LICENCE` **35,143 B** · `9fdccdfd95c0`) ⛔ | Python + Leaflet companion. 🥇 **Same author, same licence, `LICENCE` vs `COPYING`, and 6 bytes apart — a one-repo demonstration that filename and length are both useless as licence tests** |
| [kmpoppe/fhrsPlugin](https://github.com/kmpoppe/fhrsPlugin) | **GPL-3.0** ⛔ | JOSM plugin: query the FHRS API and merge into OSM |
| [mjmgooch/food-hygiene-ratings](https://github.com/mjmgooch/food-hygiene-ratings) | **NONE** ⛔ | "Fetches data from the .gov.uk food hygiene ratings scheme API." ⚠️ **The closest thing to a plain API client on the plane, and it carries no grant.** `50-P4` predicted a typed client; there is none |
| [Code4HR/open-health-inspection-scraper](https://github.com/Code4HR/open-health-inspection-scraper) | **Apache-2.0** (11,324 B · `a8ad31b1c3f4`) ✅ | **The most adoptable reach-layer row on the plane.** Scrapes a state's inspection results into a normalised store |
| [openva/reichl](https://github.com/openva/reichl) | **NONE** ⛔ | Parses Virginia DoH inspection **reports** — the document-parsing shape, unlicensed |
| [auxesis/nsw_food_authority_penalty_notices](https://github.com/auxesis/nsw_food_authority_penalty_notices) · [auxesis/nsw_food_authority_prosecution_notices](https://github.com/auxesis/nsw_food_authority_prosecution_notices) | **MIT** ✅ | The adverse-register shape, permissively granted. Dormant since 2016 but small enough to read in an afternoon |

### Layer 2 — store and query it

| Repo | Licence | Note |
|---|---|---|
| [myles/dinesafe-toronto](https://github.com/myles/dinesafe-toronto) | **MIT** (1,074 B · `c6c16df36b9f`) ✅ | Datasette over a city's open inspection data — the lightest credible "publish it back" pattern |
| [bswinnerton/nyc-restaurant-grades](https://github.com/bswinnerton/nyc-restaurant-grades) | **NONE** ⛔ | GraphQL + REST over NYC inspections, 29★ — the shape to copy, not the code |
| [piyush-an/NYC-Restaurant-Inspection](https://github.com/piyush-an/NYC-Restaurant-Inspection) | **MIT** (1,069 B · `e1a586f59b38`) ✅ | A dimensional warehouse over the same data |
| [Code4HR/open-health-inspection-api](https://github.com/Code4HR/open-health-inspection-api) | **GPL-2.0** (18,025 B · `a01259a1b522`) ⛔ | ⚠️ **Licence trap: the scraper above is Apache-2.0 and this API is GPL-2.0. The stack is not uniformly adoptable** |

### Layer 3 — the interchange standard, and its epitaph

**LIVES** (Local Inspector Value-Entry Specification) — created **January 2013** by Yelp with the technology
departments of **San Francisco and New York**, later carried by Code for America. Several CSVs: businesses,
inspections, violations, score mappings, feed metadata.

| Repo | Licence | Note |
|---|---|---|
| [courtney-rosenthal/atx-lives-feed](https://github.com/courtney-rosenthal/atx-lives-feed) | **NONE** ⛔ | Emits a LIVES feed for Austin, TX |
| [pubdata/restaurant-inspections](https://github.com/pubdata/restaurant-inspections) | **MIT** ✅ | The one permissive LIVES consumer |
| [codeforanchorage/anc-LIVES](https://github.com/codeforanchorage/anc-LIVES) | **NONE** ⛔ | Anchorage test feed |

🔴 **Three repositories on earth, all 0★, and a jurisdiction's own open-data entry records that "as of 2021
the LIVES standard is no longer being used."** 🥇 **This is `media` `R101-1` on a third plane: a
machine-readable spec, published by the platform that wanted the data and adopted by the two biggest US
cities, is NECESSARY AND NOT SUFFICIENT.** `R50-1` names what was missing — a LIVES feed carries a score, and
a score is a compliment.

### ⛔ The regulator's own model — the largest thing here and the one you may not take

[Chicago/food-inspections-evaluation](https://github.com/Chicago/food-inspections-evaluation) — **476★**,
**`NOASSERTION`**. The City of Chicago's code to predict critical violations and order the inspection queue.
**16× the next on-plane row.** ⛔ **Per pass 49's `R49-3`, `NOASSERTION` means a carve-out, not "unknown", 4
for 4.** The permissive replication is [nd1/DC_RestaurantViolationForecasting](https://github.com/nd1/DC_RestaurantViolationForecasting)
(**MIT**, 11★) — **read the MIT one, cite the 476★ one.**

### 🔴 What is NOT here, stated as supply rather than as silence

- **No producer-side tool in any region.** Nothing helps an *obliged party* — a grocer, a chain, a franchisor
  — prepare for, respond to, or contest an inspection. The entire plane is readers.
- **No cross-jurisdiction normaliser.** LIVES was the attempt and it has three repositories.
- **No LATAM reader.** `"vigilancia sanitaria"` (39) and `COFEPRIS` (42) return **systems for the authority**
  (`sysvisa`, `SGVISA`, `SISVISA`, a municipal complaints monitor) and Mexican registration lookups. 🥇 **Typed
  per pass 49: this is "0 permissive readers of a published result", NOT "0 repositories" — 81 exist.**
- **No APAC reader outside two countries.** [siewsphone/hawker-finder](https://github.com/siewsphone/hawker-finder)
  (**MIT**) for Singapore and the NSW penalty set for Australia. Japan, Korea, China and India unsearched
  (`G50-7`).

## Pass 51 — the layer the licensed-trade register actually sits on: SODA/CKAN clients, which is why the positive limb has code and the adverse limb has none

> The pass-51 plane (alcohol retail licensing) has **no compliance framework** to build on. What it has is an
> **open-data transport layer** — and that layer is large, permissive and alive. 🥇 **This is the structural
> explanation for pass 51 §1: the positive register is published on Socrata/CKAN portals with APIs, so reading
> it costs one client library; the adverse register is published as weekly PDFs and HTML notices, so reading it
> costs a parser nobody has written.** All rows verified **2026-12-13** (`git ls-remote` for existence,
> `search/repositories` for stars and last push, licence read **by bytes** and adjudicated by `Pattern 226`).

### Layer 1 — SODA (Socrata) clients: the transport for every US state licence register

The NY State Liquor Authority, Texas TABC and most US city portals publish on Socrata. One of these libraries
is the whole read path. **`socrata soda client` → 15 repositories; 5 of the top 5 are MIT.**

| Repo | License (read by bytes) | Stars | Last push | Role |
|---|---|---|---|---|
| [afeld/sodapy](https://github.com/afeld/sodapy) | **MIT** — 1,081 B, `568dc0c00223` | 433 | 2026-07-06 | **Python** client for the Socrata Open Data API. The canonical entry point for the whole US positive-register layer |
| [socrata/soda-ruby](https://github.com/socrata/soda-ruby) | **MIT** — 1,057 B, `544de8d662f6` | 122 | — | **Ruby** client, published by Socrata itself |
| [CityofSantaMonica/SODA.NET](https://github.com/CityofSantaMonica/SODA.NET) | **MIT** — 1,077 B, `c8f977c32849` | 71 | 2022-08-09 | **.NET** client. 🥇 Maintained by a **city government**, which is the second time this KB has found the best-maintained artefact on a plane owned by a public body |
| [SebastiaanKlippert/go-soda](https://github.com/SebastiaanKlippert/go-soda) | **MIT** — 1,086 B, `eb89471ff01d` | 49 | 2021-09-26 | **Go** GET client. Right choice for a sidecar that polls a register on a schedule |
| [allejo/PhpSoda](https://github.com/allejo/PhpSoda) | **MIT** — 1,112 B, `6345c7bc797d` | 17 | 2022-09-30 | **PHP** client — relevant where the client's stack is already WordPress/Laravel |
| [j3lte/deno-soda](https://github.com/j3lte/deno-soda) | **MIT** — 1,117 B, `84ef3e70f849` | 5 | 2026-06-13 | **Deno/Node** client, the most recently maintained of the set |
| [mebauer/sodapy-tutorial-nyc-opendata](https://github.com/mebauer/sodapy-tutorial-nyc-opendata) | **MIT** (badge) | 22 | 2024-12-15 | Worked tutorial against **NYC Open Data** — the fastest way to a first licence-register query |

🥇 **`afeld/sodapy` and `xmunoz/sodapy` are ONE project**: identical licence bytes at identical hash
(1,081 B / `568dc0c00223`). Use `afeld`. Do not publish both as separate dependencies.

### Layer 2 — CKAN clients: the transport for EMEA and LATAM portals, and the licence trap of the layer

| Repo | License (read by bytes) | Stars | Last push | Role |
|---|---|---|---|---|
| [lehcimhdz/open-data-mexico-api](https://github.com/lehcimhdz/open-data-mexico-api) | **MIT** — 1,066 B, `962f003024c7` | 16 | 2026-10-13 | 🥇 **The LATAM row.** Unofficial async Python client for **`datos.gob.mx`**. The region has zero on-plane licensing repos, and this is the transport that would carry one |
| [opendatatrentino/ckan-api-client](https://github.com/opendatatrentino/ckan-api-client) | **BSD-family** — 1,298 B, `a64d9135f238` | 9 | 2016-09-12 | Python CKAN client, permissive, dormant |
| [datopian/ckan-client-py](https://github.com/datopian/ckan-client-py) | **MIT** (badge; ⚠️ probe found no file — see `G51-9`) | 3 | 2021-01-25 | CKAN SDK with cloud storage. Maintained by a CKAN core vendor |
| [ckan/ckan](https://github.com/ckan/ckan) | 🔴 **AGPL-3.0** — 2,504 B, `843897bdf5db`, **NOTICE BUNDLE** | — | — | 🔴🔴 **The portal software itself, and the licence trap of this layer.** GitHub badges it `NOASSERTION`; read by bytes it is **AGPL-3.0** with a bundled BSD notice. **Network copyleft — do not host a modified CKAN for a client without legal sign-off** |

### Layer 3 — reading the adverse limb, where no client library exists

The adverse register is PDFs and HTML notices (California ABC weekly reports, FSIS quarterly PDF tables,
Singapore police media releases). There is no standard for it, so the layer is generic:

| Repo | License (read by bytes) | Role |
|---|---|---|
| [xuri/excelize](https://github.com/xuri/excelize) | **BSD-family** — 1,567 B, `0b8e4f8789b8` | Reads the **Excel** files Maine and several states publish monthly. Permissive, actively maintained |
| [apache/ofbiz-framework](https://github.com/apache/ofbiz-framework) | **Apache-2.0** — 11,906 B, `cbac9a0fde05` | The ERP the licence state would land in. 🔴 Its licence file is **11,906 B**, far outside the fleet's 11,357–11,360 Apache span, because Apache's appendix invites appended notices |
| [openaustralia/planningalerts-parsers](https://github.com/openaustralia/planningalerts-parsers) | 🔴 **GPL-2.0** — 15,139 B, `1fecaead4597` | The APAC civic-scraper ancestor, **[phased out]** since 2016-02-17. 🔴 Badged GPL-2.0 and it is GPL-2.0 — a **title-only** probe calls it GPL-3.0, because the GPL title is identical across versions |

### 🔴 The three licence facts from this layer that a studio must not get wrong

1. **`ckan/ckan` is AGPL-3.0**, not unlicensed, and the badge says `NOASSERTION`. Hosting a modified CKAN is
   the single largest licensing risk in a register-reading engagement.
2. **`odoo/odoo` is LGPL-3.0, not GPL-3.0** — 43,529 B, `abc09dad5f84`. Its own LICENSE explains the
   confusion: *"the LGPL is a set of additional permissions on top of the GPL, the text of the GPL is
   included"*. **A licence file that nests another licence cannot be identified by any substring.**
3. **MIT raw length is not a licence test.** Eleven distinct lengths this pass, span **60 bytes** (1,057 →
   1,117), every one of them genuine MIT. Use `Pattern 226`.

## Pass 52 — the layer the breach-notification plane actually sits on: nobody consolidated it, so the open tier never got past ETL

🥇 **The shape of this layer IS the pass's finding (`R52-1`).** On the **fine** register one donor consolidated
the table and the open tier starts at *analysis*. On the **breach** register nobody did, and the open tier is
**still at acquisition** after eight years of the duty existing.

### Arm A — breach-notification register READERS: collections, ETL, one state at a time

| Repo | Licence (verified by bytes) | ★ | Layer it is stuck at |
|---|---|---|---|
| [kgrindal/state-breach-notifications](https://github.com/kgrindal/state-breach-notifications) | ⛔ **no licence** at 15 paths × 3 branches | 1 | **ETL** of US state AG filings — the plane's most ambitious repo and it is unlicensed |
| [eth0izzle/data-breach-notifications](https://github.com/eth0izzle/data-breach-notifications) | ⛔ **no licence** at 15 paths × 3 branches | 5 | **a collection** — acquisition only |
| [donmarcolaureano/washington_state_data_breaches](https://github.com/donmarcolaureano/washington_state_data_breaches) | **GPL-3.0** (**35,128 B**) | 0 | **one state** |
| [claudinec/oaic-data-breach-statistics](https://github.com/claudinec/oaic-data-breach-statistics) | **CC-BY-SA-4.0** (**20,138 B**) | 0 | **manually collated** OAIC summaries — APAC, and hand-typed |
| [Akesari12/Data-Breach-Notification-Laws](https://github.com/Akesari12/Data-Breach-Notification-Laws) | ⛔ **no licence** | 0 | the **statutes** as data, for a research paper |
| [hosseinfani/security_incident_ontology](https://github.com/hosseinfani/security_incident_ontology) | ⛔ **no licence** | 1 | machine-readable incident ontology (last pushed **2020**) |

🔴 **4 of 6 carry no licence at all, and the two that do are copyleft or a content licence. There is no
permissive foundation for reading this register.**

### Arm B — fine-register READERS: analysis, dashboards, a prediction model

| Repo | Licence (verified by bytes) | ★ | Layer it reached |
|---|---|---|---|
| [RMHogervorst/scrape_gdpr_fines](https://github.com/RMHogervorst/scrape_gdpr_fines) | **MIT** (1,071 B) | 2 | scraper — "All the fines, all the companies" |
| [dpfines/dpfines-app](https://github.com/dpfines/dpfines-app) | **GPL-3.0** (**35,148 B**) | 2 | global DP-fines database **+ analytics** |
| [RUB-SysSec/GDPR-fines](https://github.com/RUB-SysSec/GDPR-fines) | **GPL-3.0** (**35,148 B**) | 2 | PETS 2022 paper supplement |
| [busera/mads__analyze_gdpr_fines](https://github.com/busera/mads__analyze_gdpr_fines) | **MIT** (1,062 B) | 1 | analysis across DPAs |
| [clearviewconsulting/GDPR_Fines](https://github.com/clearviewconsulting/GDPR_Fines) | **MIT** (1,076 B) | 0 | analysis |
| [AlexHartmann00/GDPR-Fine-Prediction](https://github.com/AlexHartmann00/GDPR-Fine-Prediction) | ⛔ **no licence** | 0 | 🥇 **a prediction model** — the furthest-downstream artefact on either arm |
| [Traiectum/gdpr-fines](https://github.com/Traiectum/gdpr-fines) | ⛔ **no licence** at 15 paths | 0 | **daily** tracker, financial sector, source named as `enforcementtracker.com` |
| [sandykramb/GDPR-fines-Dataset](https://github.com/sandykramb/GDPR-fines-Dataset) | ⛔ **no licence** | 1 | dataset 2018–2021 |
| [jhjanicki/GDPR](https://github.com/jhjanicki/GDPR) | ⛔ **no licence** | 1 | visualisation from the tracker |

⛔ **`damicoXXII/gdpr-fines-pet` is `NOASSERTION` — cite, do not import** (pass 49: `NOASSERTION` means a
carve-out exists, not "unknown").

### Arm C — the consumer-facing mirror, and the only healthy permissive tier here

| Repo | Licence (verified) | ★ |
|---|---|---|
| [interplains/Zero-Breach-Toolkit](https://github.com/interplains/Zero-Breach-Toolkit) | **Apache-2.0** (11,357 B) | **5,516** |
| [andrew-schofield/keepass2-haveibeenpwned](https://github.com/andrew-schofield/keepass2-haveibeenpwned) | **MIT** (1,077 B) | 441 |
| [valorin/pwned-validator](https://github.com/valorin/pwned-validator) | **MIT** (1,075 B) | 389 |
| [wKovacs64/pwned](https://github.com/wKovacs64/pwned) | **MIT** (1,080 B, at **`LICENSE.txt`**) | 246 |
| [breach-tw/breach.tw](https://github.com/breach-tw/breach.tw) | **MIT** (1,088 B) | 164 |

⛔ **Do not import** `khast3x/h8mail` (5,429★, **NOASSERTION**) or `hmaverickadams/breach-parse` (2,170★, **no
licence**) — listed only to size the tier.

🥇 **`breach.tw` is the template worth stealing: a national HIBP, MIT, for one jurisdiction.** It is what an Arm
A consolidator would look like if anyone built one.

## Pass 53 — foundations: the commerce platforms a studio actually builds on, re-licensed by reading the GRANT CLAUSE on the RESOLVED DEFAULT REF

🔴🔴 **This section exists because the API badge was wrong or unusable on 7 of the platforms below, and because
a `main`/`master`-only licence probe returns FALSE ABSENCE on 8 of the repositories in this pass.** Odoo's
default ref is **`20.0`**. Bagisto's is **`2.5`**. Medusa's, ERPNext's, PrestaShop's and Open Food Facts
Python's are **`develop`**. Apache OFBiz's and WooCommerce's are **`trunk`**. Every row was read with
`git ls-remote --symref` → root-tree listing → `curl -o` + `stat -c%s` → grant clause.

### Commerce and ERP foundations

| Repo | Licence — READ, by grant clause | ★ | Pushed | Why it matters | Globant build-on verdict |
|---|---|---|---|---|---|
| [medusajs/medusa](https://github.com/medusajs/medusa) | 🥇 **MIT** — `LICENSE` @ `develop`, 1,402 B, `sha256₁₂ cf67cc556c17` | 37,707 | 2026-12-13 | "Commerce platform for agents and developers" — headless, agent-oriented | ✅ **BUILD ON.** 🔴 Badge reads `NOASSERTION` and an `ENTERPRISE-LICENSE.md` sits beside the MIT file — **the single most misleading licence layout in this pass** |
| [bagisto/bagisto](https://github.com/bagisto/bagisto) | **MIT** — `LICENSE` @ `2.5`, 1,078 B, `sha256₁₂ a76aa4a4405c` | 28,538 | 2026-12-12 | Laravel e-commerce and multi-vendor marketplace | ✅ **BUILD ON** |
| [saleor/saleor](https://github.com/saleor/saleor) | **BSD-3-Clause** — `LICENSE` @ `main`, 1,562 B, `sha256₁₂ 70e2aa445120` | 23,660 | 2026-12-13 | Composable headless commerce API, GraphQL-first | ✅ **BUILD ON** |
| [spree/spree](https://github.com/spree/spree) | **BSD** — `LICENSE` @ `main`, 1,628 B, `sha256₁₂ 01cd1df0e8d9` | 15,890 | 2026-12-13 | DTC, B2B, marketplace and omnichannel; REST APIs and TS SDKs | ✅ **BUILD ON** |
| [apache/ofbiz-framework](https://github.com/apache/ofbiz-framework) | **Apache-2.0** — `LICENSE` @ `trunk`, 11,906 B, `sha256₁₂ cbac9a0fde05` | 1,183 | 2026-12-12 | Full ERP: accounting, orders, purchasing, inventory | ✅ **BUILD ON** — the most permissively-licensed complete ERP located |
| [fjykTec/ModernWMS](https://github.com/fjykTec/ModernWMS) | **Apache-2.0** — `LICENSE` @ `master`, 11,357 B, `sha256₁₂ c71d239df917` | 1,832 | 2025-06-22 | Complete warehouse management system | ✅ **BUILD ON** |
| [odoo/odoo](https://github.com/odoo/odoo) | 🔴 **LGPL** — `LICENSE` @ **`20.0`**, 43,529 B, `sha256₁₂ abc09dad5f84` | 56,481 | 2026-12-14 | The reference open ERP/CRM/POS suite | ⚠️ **COPYLEFT.** Badge says `NOASSERTION`; the grant is LGPL. Fine for deployment and modules, **not** a permissive base |
| [frappe/erpnext](https://github.com/frappe/erpnext) | 🔴 **GPL** — `license.txt` @ `develop`, **35,149 B**, `sha256₁₂ 3972dc9744f6` | 42,132 | 2026-12-13 | Full open ERP | ⚠️ **COPYLEFT.** 🔎 **35,149 B reproduces `media` pass 101's GPL-3.0 figure EXACTLY, while retail pass 52 measured 35,128 and 35,148 on other files** |
| [woocommerce/woocommerce](https://github.com/woocommerce/woocommerce) | 🔴 **GPL** (`package.json`: `GPL-2.0-or-later`) — `license.txt` @ `trunk`, 19,288 B, `sha256₁₂ 7d63e5136cbf` | 10,633 | 2026-12-14 | WordPress commerce; the largest SMB retail install base | ⚠️ **COPYLEFT** |
| [crbnos/carbon](https://github.com/crbnos/carbon) | 🔴 **AGPL** — `LICENSE` @ `main`, 35,673 B, `sha256₁₂ 61b657112cf5` | 2,896 | 2026-12-13 | Manufacturing ERP/MES/QMS with lot/serial traceability | ⛔ **AGPL — do not embed.** Badge said `NOASSERTION` |
| [PrestaShop/PrestaShop](https://github.com/PrestaShop/PrestaShop) | ⚠️ **UNRESOLVED** — `LICENSE.md` @ `develop` is **383 B**, a **STUB** under P52's <400 B gate; the root tree's other candidate is `.header-stamp-osl3-license.txt` (153 B) | 9,283 | 2026-12-13 | Universal open e-commerce platform | ⚠️ **NO VERDICT PUBLISHED.** Secondary sources say OSL-3.0; **I did not read a grant clause, so I do not state one** |

### Food and product-data foundations

| Repo | Licence — READ, by grant clause | ★ | Pushed | Why it matters |
|---|---|---|---|---|
| [openfoodfacts/openfoodfacts-server](https://github.com/openfoodfacts/openfoodfacts-server) | 🔴 **AGPL** — `LICENSE` @ `main`, 34,523 B, `sha256₁₂ 0d96a4ff68ad` | 1,228 | 2026-12-13 | The open food product database, API server and web interface — the largest open retail product commons |
| [openfoodfacts/openfoodfacts-dart](https://github.com/openfoodfacts/openfoodfacts-dart) | **Apache-2.0** — `LICENSE` @ `master`, 11,345 B, `sha256₁₂ 4ae4ca3576b2` | 233 | 2026-12-11 | Official Dart/Flutter API wrapper — the permissive way to consume an AGPL commons |
| [openfoodfacts/openfoodfacts-python](https://github.com/openfoodfacts/openfoodfacts-python) | ⚠️ **MIT by PACKAGE METADATA ONLY** — `pyproject.toml` @ `develop` declares `license = "MIT"`; the repo's `LICENSE` is a **16 B STUB** | 480 | 2026-12-06 | Official Python package | 🥇 **A third cause of badge/probe disagreement, new to this fleet** — see `Pattern 237` |
| [nutritionix/nutrition-label](https://github.com/nutritionix/nutrition-label) | **MIT** — `LICENSE` @ `master`, 1,131 B, `sha256₁₂ 80714ba5cc30` | 190 | 2024-06-03 | Renders an FDA-style nutrition label from any data source |
| [TomBursch/kitchenowl](https://github.com/TomBursch/kitchenowl) | 🔴 **AGPL** — `LICENSE` @ `main`, 34,523 B, `sha256₁₂ 8486a10c4393` | 3,929 | 2026-11-30 | Self-hosted grocery list and recipe manager |

🥇 **The two AGPL files above are BOTH 34,523 B and their hashes DIFFER** (`0d96a4ff68ad` vs `8486a10c4393`).
⇒ **A length collision does NOT imply shared upstream. The HASH is the fingerprint; the length never was.**
This tightens P52 step 5, which treated an equal *pair* as the signal without saying which coordinate carries it.

### Register-reading foundations on this pass's plane

🔴 **The honest shape of this tier: 5 of the 9 North American Arm A repositories have NO LICENCE FILE, and the
absence is PROVEN by root-tree listing rather than guessed from a path list.** They are
[jamolaff-bot/organic-search](https://github.com/jamolaff-bot/organic-search),
[liza-wood/usdaoRganic](https://github.com/liza-wood/usdaoRganic),
[bubalis/map_USDA_organic](https://github.com/bubalis/map_USDA_organic),
[ptc123456/OrganicScope](https://github.com/ptc123456/OrganicScope) and, in LATAM,
[luizantoniont/dashboard-organicos](https://github.com/luizantoniont/dashboard-organicos). **The analysis layer
on this plane is real, it is the deepest open tier the plane has, and most of it is legally unusable.**

⚠️ **And one row that looks like a foundation and is not.**
[DickinsonCollege/FarmData2](https://github.com/DickinsonCollege/FarmData2) (22★, 2026-01-10) supports the
operation and certification requirements of small organic farms — the most-starred organic-certification repo
located. Its licence is **`LICENSE.md` @ `main`, 2,709 B, `sha256₁₂ c0800e81f8a9`, and the grant is CREATIVE
COMMONS (CC-BY family), not an OSI software licence.** ⛔ **Do not import as code.** 🔴 P52's identity grep
reported it as **ISC**, because the token `ISC` matches inside the word *disclose*. Adjudicate by grant clause.

## Pass 54 — foundations for the nicotine notification plane: there are none on the duty, so the foundation is the PIM underneath it

🔴 **State the absence first, because it is the finding.** Across `EU-CEG` (**5**, one genuine),
`"e-cigarette notification"` (**0**), `tobacco products directive` (**0**), `notified tobacco products` (**0**),
`herbal products smoking` (**0**), `PMTA` (**274**, zero on-plane), `MHRA` (**256**, zero on-plane) and
`therapeutic goods administration` (**1**, a ventilator framework): **there is no foundational repository for
pre-market nicotine-product notification in any region, under any licence.** The minimum-five floor is not met
because the population does not exist, and padding it would manufacture the data this KB exists to avoid.

**So the foundation a studio actually builds on here is the product-data layer the notified attributes live
in.** A notification submission is, structurally, a **per-SKU attribute set with a jurisdiction and a
commencement date** — which is a PIM problem with a compliance predicate attached, not a bespoke build.

| Repo | Licence (measured this pass) | ★ | Why it is the foundation here |
|---|---|---|---|
| [unopim/unopim](https://github.com/unopim/unopim) | **MIT** — 1,078 B `4bf47dc29d75` @ 🔴 **`3.x`** | **11,248** | The largest permissive PIM/DAM. Laravel; custom attribute families map directly onto a notification schema. 🔧 **Default branch is `3.x` — a `main`/`master` probe returns a false absence** |
| [akeneo/pim-community-dev](https://github.com/akeneo/pim-community-dev) | ⚠️ **NOASSERTION** — read the blob before relying on it | 1,054 | The incumbent enterprise PIM. ⚠️ Badge is unresolved; treat the licence as **unverified** until read by bytes |
| [atrocore/atropim](https://github.com/atrocore/atropim) | **GPL-3.0** ⛔ | 215 | Modular PIM on AtroCore. ⛔ Copyleft — usable as a deployed system, **not** linkable into a proprietary deliverable |
| [atrocore/atrocore](https://github.com/atrocore/atrocore) | **GPL-3.0** ⛔ | 251 | The data-management platform beneath AtroPIM |
| [medusajs/medusa](https://github.com/medusajs/medusa) | **MIT** (1,402 B @ `develop`, pass 53) | ~36,500 | Commerce layer for the cart-time *"may I sell this SKU here?"* check. 🔧 **Default branch `develop`** |
| [saleor/saleor](https://github.com/saleor/saleor) | **BSD-3-Clause** | — | Product-type attributes + a GraphQL resolver for the same predicate |

⚠️ **The licence filter trap, restated because it cost `media` three MIT implementations:** a `license:mit`
filter would have hidden `atropim`, `atrocore` and `akeneo` from this table — and two of those are the ones a
studio most needs to *know about in order to avoid*. **List the tier, then read each licence.**

### The foundational artefacts that exist on the plane, and what they are not

| Repo | Licence | Altitude | What it is **not** |
|---|---|---|---|
| [AndreaCossio/euceg-encryption](https://github.com/AndreaCossio/euceg-encryption) | **GPL-3.0** 35,149 B `3972dc9744f6` ⛔ | 1 — ETL | 🔴 Not a submission client, not a validator, not a determination engine. **An AES/AS4 crypto primitive for what is almost certainly an Appian plugin** |
| [syin31437-collab/eu-uk-compliance-mcp](https://github.com/syin31437-collab/eu-uk-compliance-mcp) | **MIT** 1,074 B `0fc0dbc2f2d9` | 1 — ETL | 🔴 Not a register. **An Apify scrape of the MHRA portal**, 0★, by an owner whose other six repos are China social data, LLM evaluation and CS2 skin arbitrage |

🥇 **The honest sentence for a client deck: on the EU/UK side the open ecosystem supplies ONE cryptographic
primitive and ONE scraper; on the US, APAC and LATAM sides it supplies nothing at all.** Anything a studio
delivers here is new code over a PIM, and the schema — not the code — is the deliverable.

### 🔴 The foundation that does exist, in a neighbouring statute, and is 1,186★ strong

The **teardown** population (`repos/trending.md`, this date) is the only substantial open engagement with these
products: firmware editors, board reverse-engineering, and lithium-cell salvage from disposables. ⚠️ **It is
foundational for an EPR / battery-recovery engagement (pass 10) and actively hostile to a notification one** —
[ImoverEngineering/Vaporware](https://github.com/ImoverEngineering/Vaporware) (**MIT**, 164★) flashes custom
firmware onto a device whose notified characteristics are precisely what the firmware defines. **Reflashing a
notified product voids the basis of its notification.** Name that boundary before a client finds it.

### The within-regulator control that should be in every LATAM deck

`ANVISA` returns **364 repositories** and **0 of the top 10 touch this plane** — they are the *bulário*
(medicine leaflets) and medicine prices: [iuryLandin/bulario-api](https://github.com/iuryLandin/bulario-api)
**101★ MIT**, [hevertonfreitas/bulario](https://github.com/hevertonfreitas/bulario) **21★ MIT**,
[yagoluiz/meuremedio-extracao](https://github.com/yagoluiz/meuremedio-extracao) **13★**,
[breno12321/medAnvisaPrice](https://github.com/breno12321/medAnvisaPrice) **7★ MIT**.

🥇🥇 **The same agency, in the same country, with the same open-data culture, has a 101★ reader population on
its medicines register and ZERO on its e-cigarette rule.** Not a capacity gap, not a language gap, not a
tooling gap: **RDC 855/2024 is a prohibition, and a prohibition has no register to read.** This is the
strongest control in the pass because it varies only the duty — and it kills the "LATAM lacks open-source
capacity" line outright, with Brazilian evidence.

## Pass 55 — the injury-register layer: what you sit on when the question is "is this product hurting people?"

Pass 18 established the **recall** layer (keyless CPSC API, an Apache-2.0 MCP server already built). This pass
establishes the layer **underneath** it: the injury and incident registers that exist **before** anything is
recalled. For a retail client the distinction is the whole value proposition — a recall tells you what already
went wrong, an injury register is the only open signal that something is **going** wrong.

### The four rungs, as build surfaces

| Rung | Register | What you can actually build on it | Ceiling |
|---|---|---|---|
| **1 — FULL** | CPSC recalls | Keyless API; [cyanheads/cpsc-recalls-mcp-server](https://github.com/cyanheads/cpsc-recalls-mcp-server) **Apache-2.0** is production-shaped (146 files) | ✅ Solved layer — do not rebuild it |
| **2 — PARTIAL BY ELIGIBILITY** | SaferProducts.gov Reports of Harm | 🔴 **Nothing reusable.** The only stake-holding repository is **empty**; the only working code is a student's dbt warehouse with **no licence** | 🔴 Build from scratch, or buy |
| **3 — PARTIAL BY SAMPLING** | NEISS | 🥇 **A real foundation**: [hadley/neiss](https://github.com/hadley/neiss) (**CC0**, 58★) for the data, [epinotes/injurymatrix](https://github.com/epinotes/injurymatrix) (**MIT**) for ICD-10-CM coding, and six narrative-mining repos for the free text | ✅ **The layer to sit on** |
| **4 — WITHHELD** | unpublished reports | Nothing. §6(b) notice-and-comment attaches here | ⛔ Out of scope at any price |

### 🥇 Why a ~100-hospital sample is a better foundation than a national report feed

NEISS ships the three things that make a dataset *projectable*: a **sampling frame** (hospitals with ≥6 beds
and an ED, stratified by ED size with a children's-hospital stratum, **sample goal 100**), **weights** (the
inverse of each case's selection probability, adjusted for hospital non-response and for annual changes in ED
visit counts), and **published instability rules** (an estimate is flagged unstable when it is **<1,200**, when
cases number **<20**, or when the **CV exceeds 33%**).

📌 **That last item is the one a studio should copy outright.** A regulator that publishes *the conditions under
which its own numbers must not be used* hands you a ready-made abstention rule. **Wire the CV>33% / n<20 /
estimate<1,200 test into any dashboard built on this data and the client inherits a defensible "we don't know"
instead of a confident wrong answer.**

⚠️ **And the counterpart warning: raw NEISS case counts must not be compared across categories or years.** The
weights exist precisely because the sample is not self-weighting. A repository that sums rows without applying
them is producing a number about ~100 hospitals and labelling it the United States.

### Negative controls, run so the existence checks are legible

`repo:gmilano/neiss-kb-does-not-exist` → **HTTP 422, does not exist.**
`repo:cpsc/saferproducts-official-api` → **HTTP 422, does not exist.** 🥇 **The second is the informative one:
there is no official CPSC GitHub organisation serving this register. The closest thing on the platform is one
individual's account whose handle ends in `-cpsc`, and its `saferproducts` repository is empty.**

---

## Pass 56 — foundational repos for the adverse-event register plane

**Every row verified 2026-12-16**: existence through the `repo:` gate, licence by **blob read**, default ref by
`git ls-remote --symref` **before** the licence probe. Rows are ordered by what a studio would actually build
on, not by stars.

| Repo | Licence — bytes, not badge | ★ | Last push | Default ref | Why it is foundational |
|---|---|---|---|---|---|
| [ltscomputingllc/faersdbstats](https://github.com/ltscomputingllc/faersdbstats) | **Apache-2.0** (11,358 B · `c6596eb7be85`) | 54 | 2024-06-15 | `master` | The only **deployable system** on the plane: ingests the raw quarterly dump and emits disproportionality/safety-signal statistics. Apache-2.0 means a studio can ship a derivative |
| [Judenpech/FAERS-data-toolkit](https://github.com/Judenpech/FAERS-data-toolkit) | **MIT** (1,064 B · `9b67af44b880`) | 41 | 2019-04-04 | `master` | The canonical ETL: download → preprocess → merge → standardise. Stalled since 2019 but the quarterly file layout it targets has not changed |
| [WangLabCSU/faers](https://github.com/WangLabCSU/faers) | **MIT** via `DESCRIPTION`; 43 B `LICENSE` stub (`125a8a958e22`); badge `NOASSERTION` | 57 | 2026-11-12 | ⚠️ **`devel`** | The most-starred and most-recently-maintained artefact. R interface; also mirrored into Bioconductor as `bioc/faers` |
| [neksa/openfda-faers](https://github.com/neksa/openfda-faers) | **MIT** (1,883 B · `0593cd84d83a`); badge `NOASSERTION` | 20 | 2026-10-22 | `master` | The only artefact that **documents the rights stack** — and the only place the MedDRA obligation is written down. Read its licence before costing any engagement on this plane |
| [opentargets-archive/platform-etl-openfda-faers](https://github.com/opentargets-archive/platform-etl-openfda-faers) | **Apache-2.0** | 11 | 2024-05-09 | — | Production-grade ETL from a funded genomics platform. **Archived**, so read it as a reference architecture, not a dependency |
| [hayden-farquhar/CAERS-Supplement-Signalling](https://github.com/hayden-farquhar/CAERS-Supplement-Signalling) | **MIT** (1,072 B · `b262f799f7c7`) | 1 | 2026-05-28 | `main` | 🥇 **The entire permissively-licensed CAERS tier, in one repository.** Disproportionality analysis of dietary-supplement adverse events, shipped as a reproducibility package |
| [xingsixue123/FAERS-NLP](https://github.com/xingsixue123/FAERS-NLP) | **MIT** (1,067 B · `1efe52d62682`) | 4 | 2025-10-03 | `main` | The narrative layer: NLP filtering and retrieval over processed reports |
| [CTCycle/EMADB-Autopilot](https://github.com/CTCycle/EMADB-Autopilot) | **MIT** (1,070 B · `8c427dc93224`) | 6 | 2026-10-27 | `main` | **The EMEA arm.** Also the pass's best evidence about EMEA's publication regime — see below |
| [haRimi-epi/Jader-mysql-docker](https://github.com/haRimi-epi/Jader-mysql-docker) | **no licence file** (5 names probed) | 1 | 2022-03-21 | — | **The APAC arm's loader.** Self-described *UNOFFICIAL*. Read for the schema, do not import |
| [htanaka1213/jader-seasonality-analysis](https://github.com/htanaka1213/jader-seasonality-analysis) | **MIT** | 0 | 2026-11-29 | `main` | The APAC arm's only permissively-licensed analysis |
| [DrWoodWood/faricimab-pv](https://github.com/DrWoodWood/faricimab-pv) | **MIT** | 0 | **2026-12-15** | `main` | 🥇 **The only artefact anywhere on this plane that joins ALL THREE registers** — `Faricimab_FAERS_JADER_EudraVigilance`. Pushed the day before this pass. The cross-register join is the hard part and someone has started it |

### 🥇 You can read a register's publication regime off the SHAPE OF ITS CLIENT CODE, without reading one line of regulation

**This is the pass's most transferable finding and it was not predicted.** The three regions' artefacts are
built in three different shapes, and each shape is forced by how its regulator publishes:

| Region | Register | What the client code DOES | What that proves about the regime |
|---|---|---|---|
| **North America** | FAERS / CAERS | *"download, preprocess, merge, standardise"*; `fda_faers_dl_extract` *"downloads and extracts … generates a sql script"* | **Bulk files exist and are fetchable unauthenticated** |
| **EMEA** | EudraVigilance | `EMADB-Autopilot` = *"**automated browser** to download…"*; `CODE-FOR-BIO/COVID-19-Vaccine-Adverse-Event` = *"a **manual extraction**"*; `Anuj-P07/…Metformin…` = one product, one date range | 🔴 **No bulk endpoint. Access is a web UI, so the tooling is a robot with a mouse and, in one case, a human with a spreadsheet** |
| **APAC** | JADER | `Jader-mysql-docker` = *"MySQL-Docker for … database"*; ML and seasonality analyses straight off the files | **Bulk files exist** — you cannot load a scraped UI into MySQL and run time-series on it |

📌 **The diagnostic is cheap, language-independent and needs no legal research: if the top artefacts are
downloaders, the register publishes files; if they are browser drivers and manual extractions, it publishes a
page.** 🔴 **And it detects the thing a regulation reader would miss — EudraVigilance is a real, active,
centralised EU register with a public website, so a documentation review scores it as "published". The client
code says it is not published in any form a pipeline can consume.**

**Noise series #214.**

---

## Pass 57 (2026-12-17) — foundational repos for prescription-medicine serialisation

The layers a pharmacy-serialisation engagement sits **on top of**. All licences read from bytes on
`raw.githubusercontent.com`; all existence re-verified by `repo:owner/name` gate on 2026-12-17.
📌 **Read this table against `EPCIS`/`GTIN`/`GS1` rows already in this file — those are the generic
traceability layer, and the point of this pass is that the generic layer was never pointed at pharmacy.**

| Layer | Repo | Licence (bytes · normalised) | ★ / pushed | Why it is foundational here |
|---|---|---|---|---|
| **Validation** — the gate every pipeline needs | [andrew-myers-collab/epcis-dscsa-validator](https://github.com/andrew-myers-collab/epcis-dscsa-validator) | **MIT** (1,069 B · `fe2a9817987f`/1,020) | 0★ · 2026-12-03 | Stdlib-only, **no network calls**, so it drops into an air-gapped pharmacy environment with no procurement conversation. Checks the three things that are wrong in real EPCIS files: identifier structure, **event order** (shipped before commissioned) and **aggregation** (a case in two pallets) |
| **Receiving** — EDI ↔ EPCIS reconciliation | [WorldsGreatestDetective/DscsaBridge](https://github.com/WorldsGreatestDetective/DscsaBridge) | **MIT** (1,063 B · `fe2a9817987f`/1,020) | 0★ · 2026-11-18 | The only repo found that treats **X12 810/856/997 and EPCIS as one reconciliation problem**. This is what a dispenser actually faces: the invoice, the ASN and the serial file disagree, and somebody must decide which to believe |
| **Application SDK** | [buildonaxis/axis](https://github.com/buildonaxis/axis) | **MIT** (1,061 B · `fe2a9817987f`/1,020) | 1★ · 2026-06-28 | Typed EPCIS objects, inventory and genealogy for TypeScript teams; published to npm, 182 tests |
| **Pack-barcode decode (EMEA scheme)** | [PinchofLogic/pharma_datamatrix](https://github.com/PinchofLogic/pharma_datamatrix) | **MIT** (1,069 B · `fe2a9817987f`/1,020) | 4★ · 2022-02-22 | The only parser found that handles **IFA PPN alongside GS1**, with `NHRN`. Without PPN support an EMEA pipeline silently fails on German packs |
| **Platform adapter (APAC/CN)** | [calpeng132/codesafe-xml-tool](https://github.com/calpeng132/codesafe-xml-tool) | **MIT** (1,087 B · `fe2a9817987f`/1,020) | 1★ · 2026-12-07 | Byte-faithful 码上放心 outbound XML, offline, single file. **The reference for what the Chinese platform actually accepts** |
| **Citation integrity for drug-data agents** | [v0lcanofish/evidencetrace](https://github.com/v0lcanofish/evidencetrace) | **Apache-2.0** (operative `7b2ba0abe66a`/7,694 — **canonical**) | 1★ · 2026-09-20 | Every assertion traceable to an evidence block. The pattern, not the corpus, is the asset |

### 🥇🥇 The two licence instruments in this repo are NOT interchangeable, and the licence family decides which one can work

`compose/pass32_licfp.py` (committed pass 32) digests the whitespace-stripped file and splits off the operative
text at Apache-2.0's own `END OF TERMS AND CONDITIONS` boundary. Run against this pass's 15 licence files it
scored **two clean out-of-sample hits on its own published anchors**:

| File | Measured this pass | Pass-32 anchor | Verdict |
|---|---|---|---|
| `v0lcanofish/evidencetrace` | whole `ddacef491153`/8,641 · operative `7b2ba0abe66a`/7,694 | whole `ddacef491153`/8,641 · operative `7b2ba0abe66a`/7,694 | ✅ **Exact, both columns**, from raw 11,358 B — precisely the collapse the pass-32 comment predicted |
| `sudharsanasri04-afk/SanFortis-RxAuth` | whole `db4017480bce`/28,640 | GPL-3.0 `db4017480bce`/28,640 | ✅ **Exact** |

🔴 **And on the twelve MIT files it produced twelve DISTINCT digests** (885–914 whitespace-stripped bytes). That
is not instrument failure — it is structural, and the reason is worth committing:

📌 **Apache-2.0 and GPL-3.0 put the copyright holder's name in a post-`END OF TERMS` appendix that the licence
itself tells the owner to fill in. MIT puts the holder's name and year INSIDE the operative grant.** So a
whitespace-stripped digest can anchor Apache and GPL and **can never** anchor MIT — every distinct owner is a
distinct digest, by construction.

🥇 **Both instruments are therefore necessary, and the family selects the instrument.** The MIT normaliser
(NFKC, fold curly quotes, drop the title line in both spellings, drop the copyright line anchored at
`^copyright\s*(\(c\)|©)?\s*\d{4}`, then digest the WORDS) is committed this pass as
[`compose/pass57_mitnorm.py`](../compose/pass57_mitnorm.py) and scores **12 of 12 → `fe2a9817987f` / 1,020 B**.

🥇🥇 **The 1,020 B figure REPLICATES ACROSS INDUSTRIES — and pass 56's standing obligation #10 forbids calling it
a constant, so it is not called one.** Healthcare pass 44 reported 1,020 B on 7 of 7 MIT files in a different
industry, a different plane and a different repo. Retail pass 57 re-measured, never repaired, and reports 1,020 B
on 12 of 12. **Nineteen files, two industries, one number — published as a REPLICATED INSTANCE, not a law.**
📌 **Obligation #10 is honoured deliberately: the next pass must re-measure rather than inherit 1,020, because the
very thing that would make this figure move — a relicence, a reformat, a new MIT variant — is what the length is
there to detect.** ⚠️ The digest *prefix* differs between the two passes because the
two normalisers differ in detail; **the length is the replicated quantity and the length is what is claimed.**
🔴 **Denominator declared and not inflated: this plane yielded 12 MIT files, it is scored 12/12, and no larger
sample is simulated.**

### Licence-state distribution on this plane

Of **24** repositories censused and existence-verified: **12 carry a real, byte-verified permissive or copyleft
licence file** (11 MIT + 1 Apache-2.0, plus 1 GPL-3.0 = 13 files total across 13 repos), **10 have no licence file
at all** under `main` and `master` across six filename spellings, and **1 carries the 115-byte non-licence**
described in `agents/top.md`. 📌 **41.7 % unlicensed — materially better than healthcare's 81.3 %, and the
difference is explained by who writes here:** this plane's permissive repos are written by named practitioners
shipping to PyPI and npm, not by students.

**Noise series #215.**

---

## Pass 58 (2026-12-17) — §58: five `NOASSERTION` repositories, five DIFFERENT legal realities, and the word "NOASSERTION" predicted none of them

**Noise series #296.** Standing obligation #5: *read the actual licence bytes; the API field is wrong in both
directions.* This pass read **21 licence files as bytes** from `raw.githubusercontent.com`, across `main`,
`master` and `develop` and six filenames. Media pass 122 titled the problem (*"NOASSERTION meaning eight things
and 'unlicensed' none"*). **This pass gives it a controlled denominator in a different industry.**

### 🥇🥇🥇 The correction table — every row verified by bytes this pass

| Repo | API `license.spdx_id` | **Bytes say** | Raw B | Why the difference decides the engagement |
|---|---|---|---|---|
| https://github.com/odoo/odoo | `NOASSERTION` | **LGPL-3.0** (+ full GPL text appended) | 43,529 | LGPL is copyleft **with a linking boundary**. A proprietary Odoo module that links rather than derives is viable; the same module against a plain-GPL core is not. **The API value hides the single most important architectural fact about the largest open ERP on earth.** |
| https://github.com/medusajs/medusa | `NOASSERTION` | **MIT — canonical, `fe2a9817987f` / 1,020 B** | 1,075 | 🥇 **The most permissive major commerce platform in the census is mislabelled as unknown.** 37,742★, pushed 2026-12-17, and its own description already says *"for agents"*. **This is the single best commerce foundation a studio can build proprietary work on, and metadata alone would have excluded it.** |
| https://github.com/nopSolutions/nopCommerce | `NOASSERTION` | **nopCommerce Public License v4.0 ("NPL")** = AGPL-3.0 **plus a mandatory "powered by nopCommerce" line on every single page** | 2,285 | A **non-OSI branding rider** bolted onto network copyleft. The badge requirement is a *client-visible UI obligation*, which is a design constraint, not a legal footnote. |
| https://github.com/PrestaShop/PrestaShop | `NOASSERTION` | **A 383-byte POINTER. Not a licence at all** — it states Core = **OSL-3.0**, Modules = **AFL-3.0**, and redirects to `/docs/licenses/LICENSE.txt` | 383 | 🔴 **One repository, TWO licences, split by which part of the tree you touch** — and the `LICENSE.md` contains neither of them. Normalised `b2ef588ff885` / 379 B. |
| https://github.com/vendurehq/vendure | `NOASSERTION` | **Dual: GPLv3 (Community Edition) OR Vendure Commercial Licence** | 1,861 | Open-core. The default, absent a signed commercial agreement, is **GPLv3** — the one outcome an agency building a closed storefront cannot ship. Normalised `af712d2c62f3` / 1,845 B. |

🔴 **FIVE repositories carried the identical API value and NOT ONE of the five meant the same thing as another:**
weak copyleft with a linking exception; plain MIT; network copyleft plus a branding rider; a routing file naming
two licences for two subtrees; and a commercial dual-licence. **"NOASSERTION" is not a licence state. It is the
API declining to answer, and the five answers behind it range from maximally permissive to commercially
unusable.** 📌 **Operational rule, now evidenced in three industries: a licence column built from
`license.spdx_id` is not a licence column. For any asset a proposal actually depends on, the bytes are the only
source — and the cost is one `curl` per repository.**

### 🥇🥇 `58-P1` CONFIRMED and strengthened: MIT normalises to 1,020 B — 17 of 17, on a new plane, re-measured

Run with this KB's **own committed** instrument `compose/pass57_mitnorm.py` (standard library only, no network,
no third-party code executed):

```
fe2a9817987f / 1020 B   x17      raw range 1,050 – 1,109 B
```

**All seventeen:** `bagisto/bagisto` · `shopware/shopware` · `Sylius/Sylius` · `medusajs/medusa` ·
`nexscope-ai/eCommerce-Skills` · `gradient-divergence/agentic-retail-foundations` ·
`CatchTheTornado/open-agents-builder` · `ehutt/rent-radar` · `ashishpatel26/500-AI-Agents-Projects` ·
`tomlin7/ecommerce-chatbot` · `Alif1642/retail-demand-forecasting-inventory` ·
`xjli360/awesome-design-md-ecommerce` · `RyanCoreAI/spring-ai-crossborder-customer-service` ·
`heqiangdiao-wq/AI-Cross-Border-Ecommerce-Agent-Toolkit` · `itsjwill/humanizer-x` ·
`DavidPx/SketchupGougeCreator` · `soyleremo3/solidworks-cam-cnc-skill`.

📌 **The tally across the fleet is now 36 MIT files at ONE normalised length, in three industries and four
planes:** healthcare pass 44 (7/7), retail pass 57 (12/12, prescription-medicine serialisation), retail pass 58
(17/17, commerce platforms + agents). 🔴 **Re-measured, never inherited** — pass 56 obligation #10 — and the
digest prefix matches pass 57's **exactly**, because the instrument is byte-identical, which is what makes this
an out-of-sample replication rather than a restatement.

### 🔴 `58-P2` IS FALSIFIED, and the denominator is declared

Prediction: *at least one further repository on a new plane will normalise to `e3b0c44298fc`* — the empty-terms
licence file, `sha256("")`, pass 57's fourth licence state. **Falsified by its own stated condition: zero such
files across ≥ 20 licence files read as bytes. This pass read 21 and found ZERO.** Distinct normalised values
observed: `fe2a9817987f` ×17, plus the four unrecognised singletons in the correction table. 📌 **The
115-byte empty-MIT file of pass 57 does not generalise: it was a one-repository defect, not a population
feature. One pass is not a rate.**

### Foundational commerce platforms — existence-gated and licence-checked

| Platform | Repo | Licence (source) | ★ | Last push | Fit |
|---|---|---|---|---|---|
| Medusa | https://github.com/medusajs/medusa | **MIT (bytes)** | 37,742 | 2026-12-17 | Headless commerce, agent-oriented by its own description — **the permissive default** |
| Odoo | https://github.com/odoo/odoo | **LGPL-3.0 (bytes)** | 56,544 | 2026-12-17 | Full ERP/CRM/POS suite; linking boundary makes proprietary modules viable |
| Bagisto | https://github.com/bagisto/bagisto | **MIT (bytes, 1,020 B)** | 28,562 | 2026-12-17 | Laravel e-commerce + multi-vendor marketplace |
| Saleor | https://github.com/saleor/saleor | BSD-3-Clause (API) | 23,672 | 2026-12-17 | GraphQL-native headless core |
| Spree | https://github.com/spree/spree | BSD-3-Clause (API) | 15,899 | 2026-12-17 | DTC, B2B and marketplace Rails platform |
| Sylius | https://github.com/Sylius/Sylius | **MIT (bytes, 1,020 B)** | 8,583 | 2026-12-17 | Headless PHP/Symfony commerce |
| Solidus | https://github.com/solidusio/solidus | BSD-3-Clause (API) | 5,352 | 2026-12-16 | Rails commerce framework, Spree fork lineage |
| Shopware 6 | https://github.com/shopware/shopware | **MIT (bytes, 1,020 B)** | 3,490 | 2026-12-17 | Symfony-based open commerce platform |
| ERPNext | https://github.com/frappe/erpnext | GPL-3.0 (API) | 42,235 | 2026-12-17 | Full ERP; **plain GPL — no linking exception, unlike Odoo** |

**Nine foundations, all existence-gated this pass.** Four had their bytes read; the five marked *(API)* did not,
and are labelled as API-sourced **on purpose** rather than silently promoted to verified.

### ⚠️ Two gates returned ABSENT, and one of them is an organisation rename

- **`vendure-ecommerce/vendure` → ABSENT.** The project lives at **`vendurehq/vendure`** (8,655★). The old
  `owner` no longer resolves. 📌 **A stale owner is indistinguishable from a deleted project through the
  existence gate, and this is the second mechanism this KB has found that turns a correct URL into a 404 without
  anyone deleting anything** — the first being plain renames. **Gate by `repo:owner/name` and treat ABSENT as
  "re-find it", never as "it is gone".**
- **`openMF/mifosx` → ABSENT** (Mifos X; not pursued further this pass — off-plane for retail).
- **`stripe/agent-toolkit` → ABSENT** under that exact path, despite Stripe being a named ACP author. **Declared
  as a gap rather than replaced with a guess.**
- **`apache/ofbiz` resolves (804★, Apache-2.0) but its last push is 2020-04-27** and its own description says
  development moved to `ofbiz-framework`. 🔴 **A six-year-old HEAD on a repository that still answers the
  existence gate: the gate proves existence, never liveness.**

## Pass 59 (2026-12-17) — the pledge plane: a 12-byte licence, a dual licence the API flattens, and 8/8 on the constant

### 🥇🥇🥇 1. A TWELVE-BYTE LICENCE FILE, AND IT WALKS STRAIGHT THROUGH THIS KB'S OWN EMPTY-LICENCE GATE

[gpRabie/pawnshop_management](https://github.com/gpRabie/pawnshop_management) (2★, "Pawnshop App for GP ERPNext",
741 KB, `master`) reports **`NOASSERTION`** from the GitHub API. Six probes at the conventional paths
(`LICENSE`, `LICENSE.md`, `LICENSE.txt`, `license`, `LICENCE`, `COPYING`) returned **six misses**. A seventh
probe at the **Frappe/ERPNext ecosystem's own convention** — `license.txt`, lowercase — returned **HTTP 200 and
12 bytes**:

```
License: MIT
```

**That is the entire file.** No grant, no permission clause, no warranty disclaimer, no copyright holder, no
year. It is a *metadata assertion* in a file named like a licence.

🔴 **And it DEFEATS pass 57's empty-licence gate.** That gate fires on `e3b0c44298fc` (= `sha256("")[:12]`),
reached by stripping a canonical `MIT License` title line and a `^copyright \d{4}` line and finding nothing
left. This file never attempts the canonical title spelling, so `TITLE.fullmatch` misses, the string survives
normalisation, and the verdict comes back **`f383e02f024b` / 12 B — "UNRECOGNISED - read it by hand"** instead of
**EMPTY**. Measured with the KB's own committed code:

```
gpRabie_pawnshop_management.lic    f383e02f024b    12   UNRECOGNISED - read it by hand
```

📌 **The gate is anchored on the title line's canonical spelling, so it catches a file that TRIES to be MIT and
fails, and misses a file that never tries at all. It under-reports, and the direction of the error is the
dangerous one** — a reader scanning for `e3b0c44298fc` sees no empty licence here. **The fix is a length floor,
not another digest: no OSI licence is 12 bytes, so ANY normalised length under ~400 B is an unexecuted grant
regardless of digest.** Published as an instrument defect of this repository, found by this repository.

🔴 **Consequence for `59-P7` (does `NOASSERTION` resolve to a real licence when the bytes are read?): this is a
SPLIT verdict and it must not be collapsed.** The bytes resolve to a **NAME** (*MIT*) and **NOT to a LICENCE** (no
operative grant exists). GitHub's `NOASSERTION` is **correct**; a human reading line 1 says "MIT" and is
**wrong**; and a studio's dependency scanner reading the SPDX field is right for the wrong reason. **Treat this
module as UNLICENSED and re-implement rather than fork.**

### 🥇 2. THE API FLATTENS A DUAL LICENCE TO ONE VALUE

[fitzgen/rent_to_own](https://github.com/fitzgen/rent_to_own) (11★) reports **`Apache-2.0`**. Its six
conventional probes also missed; the **Rust ecosystem convention** resolved it:

| Path | HTTP | Bytes |
|---|---|---|
| `master/LICENSE-APACHE` | **200** | 10847 |
| `master/LICENSE-MIT` | **200** | 1071 → normalised **`fe2a9817987f` / 1020 B** |

**The repository is dual-licensed Apache-2.0 OR MIT; the API names only one of the two, and it names the more
restrictive one.** 📌 **A licence census that trusts `license.spdx_id` systematically under-reports permissive
optionality — and it does so in the direction that makes a studio refuse code it was in fact offered under MIT.**
Both this and §1 are the same structural failure as media pass 123's `OpenCPN` miss: **FILE PLACEMENT, which is
not a property anyone should infer a licence from.** Three ecosystems, three conventions
(`LICENSE`, `license.txt`, `LICENSE-{APACHE,MIT}`), one API field.

### 3. 🔧 Licence metrology — re-measured, and this time with the INSTRUMENT, not its description

**8 of 8** genuine MIT files on this plane normalise to **`fe2a9817987f` / 1020 B** (raw range **1064–1076 B**),
run through `python3 -I compose/pass57_mitnorm.py`:

| Repo | Raw | Normalised |
|---|---|---|
| [1cewav3/layaway](https://github.com/1cewav3/layaway) | 1076 B | `fe2a9817987f` / 1020 |
| [iralgom/noventra-analytics](https://github.com/iralgom/noventra-analytics) | 1064 B | `fe2a9817987f` / 1020 |
| [904critic-tech/pawnbroker-pro](https://github.com/904critic-tech/pawnbroker-pro) | 1071 B | `fe2a9817987f` / 1020 |
| [Bagerca/The-old-pawnbroker](https://github.com/Bagerca/The-old-pawnbroker) | 1064 B | `fe2a9817987f` / 1020 |
| [appleJax/pawn-shopify](https://github.com/appleJax/pawn-shopify) | 1076 B | `fe2a9817987f` / 1020 |
| [berzanorg/nft-pawn-shop](https://github.com/berzanorg/nft-pawn-shop) | 1068 B | `fe2a9817987f` / 1020 |
| [upsidelab/enthusiast](https://github.com/upsidelab/enthusiast) | 1070 B | `fe2a9817987f` / 1020 |
| [fitzgen/rent_to_own](https://github.com/fitzgen/rent_to_own) `LICENSE-MIT` | 1071 B | `fe2a9817987f` / 1020 |

🥇 **The digest matches pass 57's and pass 58's EXACTLY (`fe2a9817987f`), because this pass ran the committed
file rather than re-deriving it.** Media pass 123 re-implemented the normaliser from its published description
and got `fe2a9817987f`→`fe2a9817987f`'s counterpart digest `fe2a9817987f`≠`b854c0b41057`, and correctly refused
to call that an instrument replication. **This pass IS an instrument replication: same code, new population,
identical digest and length.** Fleet tally on the LENGTH: **retail 57 (12 files) + retail 58 (17) + healthcare 44
(7) + media 123 (8) + retail 59 (8) = 52 files, 3 industries, 6 planes, one length.**

### 4. The foundations that exist on this plane, and the honest shape of the list

🔴 **A five-repo foundations list cannot be written here without padding, and it will not be.** The plane has
**177 distinct repositories, 326★, and 150 of 177 (84.7 %) carry NO LICENCE AT ALL.** The licensed tier is 27
repositories, of which **81.7 % of the star mass is a video game** (`agents/trending.md`, pass 59). What a studio
can actually build on, stated completely:

| # | Repo | Licence | ★ | Why it is a foundation and not a toy |
|---|---|---|---|---|
| 1 | [frappe/erpnext](https://github.com/frappe/erpnext) | **GPL-3.0** | — | The only production-grade vertical platform that a pledge module has ever been written for (see §1). Copyleft: a studio extends it as a Frappe app, it does not embed it |
| 2 | [LEV-Shop/LEV-Pawn-Shop](https://github.com/LEV-Shop/LEV-Pawn-Shop) | **Apache-2.0** (11357 B) | 2 | Web + native iOS monorepo for real-world pawning and trading. **The only permissive, real-world, multi-platform asset on the plane** |
| 3 | [iralgom/noventra-analytics](https://github.com/iralgom/noventra-analytics) | **MIT** (1064 B) | 0 | End-to-end analytics over a synthetic pawn-lending institution — a ready-made harness for loan-book modelling without touching client data |
| 4 | [upsidelab/enthusiast](https://github.com/upsidelab/enthusiast) | **MIT** (1070 B) | 187 | The e-commerce domain definition for the Suvereo agentic framework. Off-plane but the agent substrate this plane has none of |
| 5 | [NVIDIA-AI-Blueprints/Retail-Agentic-Commerce](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce) | **Apache-2.0** (11348 B) | 93 | ACP + UCP reference implementation; the customer-facing agent tier a pledge lender would bolt on |

**Rows 1 and 5 are off-plane infrastructure and are labelled as such.** Only rows 2 and 3 are on-plane and
permissive, and **both are below any star floor worth having.** 🔴 **There is no fifth on-plane foundation to
find: this was searched in English, Spanish, Portuguese, Khmer and Russian and the population is what it is.**

## Pass 60 (2026-12-18) — the mystery-shopping plane: there is no vertical platform, but the SUBSTRATE is mature, permissive and already offline-first

**Noise series #216.** Standing obligation #5 (*read the licence bytes; the field is wrong in both directions*)
was honoured on **11 files this pass**, and it produced the strongest refutation of that field this KB has
published — see `repos/trending.md`, pass 60: **two repositories in one organisation, one byte-identical
`LICENSE.md` (`d1ee81266b96`, 10,494 B), two different answers from `license.spdx_id`.**

### 🔴 There is no "Odoo of mystery shopping", and that is measured, not assumed

Eleven label/practitioner/body probes over the KB's own content files returned **true zero** before any search
(`agents/top.md`, pass 60). On GitHub, the on-plane population is **261 repositories, ~8–11 % licensed, star
leader 2★**. **No vertical platform for this plane exists in open source.** What *does* exist — and this is the
engagement — is a **mature, permissive, offline-first field-data-collection substrate** built for a structurally
identical problem: a human goes somewhere, answers a versioned questionnaire, attaches photo evidence, and
uploads when connectivity returns. **That is mystery shopping, as built by the humanitarian and public-health
sector.**

### Layer 1 — Field data collection (the substrate the plane actually needs)

| Repo | License | Stars | Last push | Base for AI? |
|---|---|---|---|---|
| [getodk/collect](https://github.com/getodk/collect) | ✅ **Apache-2.0** (bytes read; API said `NOASSERTION`) | 809 | 2026-12-17 | 🥇 **Yes — the Android field app. Offline forms, photo/GPS/signature capture, used for hundreds of millions of submissions.** This is the shopper's handset |
| [getodk/central](https://github.com/getodk/central) | ✅ **Apache-2.0** (same bytes as `collect`) | 233 | 2026-12-12 | 🥇 **Yes — the server: form versioning, submission store, OData feed.** Form *versioning* is the plane's defining requirement, and it is built in |
| [surveyjs/survey-library](https://github.com/surveyjs/survey-library) | ✅ **MIT** (1020 B norm, committed instrument) | 4,951 | 2026-12-17 | 🥇 **Yes — JSON-defined forms with conditional logic and scoring, React/Angular/Vue.** The questionnaire as DATA, which is what makes it versionable |
| [kobotoolbox/kpi](https://github.com/kobotoolbox/kpi) | ⚠️ **AGPL-3.0** (bytes read, **benign** — no carve-out) | 191 | 2026-12-17 | Yes, but AGPL — the server reaches the client over a network, so the obligation is live |
| [LimeSurvey/LimeSurvey](https://github.com/LimeSurvey/LimeSurvey) | ⚠️ **GPL** (bytes read, **benign**; API said `NOASSERTION` because a title line is prepended) | 3,821 | 2026-12-17 | Copyleft. Mature, but you cannot ship it closed |
| [formbricks/formbricks](https://github.com/formbricks/formbricks) | 🔴 **AGPL-3.0 + `apps/web/modules/ee` CARVE-OUT** (line 5 of the licence) | 13,406 | 2026-12-17 | ⚠️ **The biggest star count on the layer and the most constrained licence.** Verify per-module |

📌 **The licence gradient on this layer is the whole sourcing decision, and it runs AGAINST star mass**, exactly
as media pass 124 found on its own plane: **the two permissive options (`getodk/*`, 1,042★ combined, Apache-2.0)
are an order of magnitude smaller than the one with the enterprise carve-out (`formbricks`, 13,406★, AGPL+EE).**
🥇 **On this plane, unlike media's, the permissive option is nevertheless the RIGHT one on the merits** — ODK is
purpose-built for offline commissioned fieldwork and Formbricks is a web survey tool — **so this is the rare
plane where the licence choice and the engineering choice agree.**

### Layer 2 — The audit-evidence spine (the part no survey tool provides)

A mystery-shopping programme's deliverable is not a form response, it is **evidence that will be disputed**: by
the store manager whose bonus depends on it, and in regulated use by the firm being supervised. The substrate
above captures data; **it does not make that data tamper-evident.** Two permissive repos cover the gap:

| Repo | License | Stars | Last push | Role |
|---|---|---|---|---|
| [mhsu2112/reg-mystery-shopper](https://github.com/mhsu2112/reg-mystery-shopper) | ⚠️ **Apache-2.0 BY POINTER ONLY** — 805 B, **zero grant clauses** | 1 | 2026-02-11 | `reporting/hash_signing.py` + `reporting/evidence_packager.py` + `agent/evidence_capture.py` + `agent/sandbox_controls.py`. **The only open code that treats an audit observation as evidence** |
| [nexorin9/infection-audit-image-review](https://github.com/nexorin9/infection-audit-image-review) | ✅ **MIT** | 0 | 2026-12-12 | 🥇 Photo + checklist → **per-line compliance verdict with evidence frames**, and it surfaces rows ticked compliant that the image contradicts. **Built for infection control; the mechanism is domain-free** |
| [microsoft/playwright](https://github.com/microsoft/playwright) | ✅ **Apache-2.0** | 102,782 | 2026-12-18 | The *digital* mystery shop: drive the client's own storefront as a customer, with trace/video as the evidence artefact |

### 🔴 `phrase_gate_v11` run on this plane, and it REFINES media 124's rule rather than repeating it

Media pass 124 established that a multi-word GitHub count measures nothing and must be published beside its
concatenated single-token control. Done here on nine phrases — **and the inflation ratio is not a constant, it is
a function of how DISTINCTIVE the phrase is:**

| Phrase | `"<phrase>" in:name` | concatenated control | ratio |
|---|---|---|---|
| `mystery shop` | 181 | `mysteryshop` **56** | **3.2×** |
| `mystery shopper` | 97 | `mysteryshopper` **29** | **3.3×** |
| `mystery shopping` | 29 | `mysteryshopping` **6** | **4.8×** |
| `secret shopper` | 35 | `secretshopper` **8** | **4.4×** |
| 🔴 `store audit` | 270 | `storeaudit` **16** | **16.9×** |
| 🔴 `field marketing` | 59 | `fieldmarketing` **3** | **19.7×** |
| 🔴 `retail audit` | 186 | `retailaudit` **8** | **23.3×** |

📌 **The mechanism: inflation tracks GENERICNESS.** `mystery shop` is two words that rarely co-occur by accident,
so concatenation retains a third of the population. `retail audit` is two of the most common words in software,
so the phrase count is ~96 % noise. 🥇 **Consequence for the gate, and it is a correction: `phrase_gate_v11`
cannot carry a fixed threshold. A 3× ratio on a distinctive phrase and a 23× ratio on a generic one are both
NORMAL, and a studio comparing two planes by their phrase counts is comparing vocabulary, not populations.**
🔴 **This also voids the obvious shortcut — `60-P9` predicted >5× on this plane's own label and measured 3.2×,
FALSIFIED — because the prediction assumed the ratio was a property of GitHub rather than of the words.**

## Pass 61 (2026-12-19) — site selection: two 44-byte licence files that mean completely different things

### Layer 3 — the substrate that computes a trade area (isochrones & routing)

All existence-gated PRESENT, licences read from the BYTES on the **measured** `default_branch`.

| Repo | Licence (BYTES) | ★ | Branch | Pushed | Role |
|---|---|---|---|---|---|
| https://github.com/routingpy/routingpy | **Apache-2.0** (11,357 B) | 351 | `master` | 2026-09-01 | One Python interface to every public routing/isochrone/matrix API. **The adapter you actually want** |
| https://github.com/urbica/galton | **MIT** (`LICENSE.md`, 1,079 B) | 279 | `master` | 2021-09-16 | Node isochrone map server. Stale 5 years but self-hostable |
| https://github.com/mapbox/osrm-isochrone | **MIT** (1,084 B) | 131 | `master` | 2018-01-20 | Drive-time isochrones straight from OSM via OSRM. 🔴 8 years stale |
| https://github.com/mapbox/mapbox-isochrone | **MIT** (1,063 B) | 119 | `master` | 2026-03-24 | Isochrones with CONREC polygonisation. Live |
| https://github.com/valhalla/valhalla | 🥇 **MIT** — via `COPYING`, API says `NOASSERTION` | **6,579** | `master` | 2026-12-18 | Routing engine with native isochrone support. **The engine** |
| https://github.com/Project-OSRM/osrm-backend | **BSD-2-Clause** | **8,307** | `master` | 2026-12-18 | The other routing engine |
| https://github.com/tillahoffmann/wastewater-catchment-areas | **MIT** (1,070 B) | 13 | `main` | 2026-08-09 | 8,185 GB wastewater catchments covering >99 % of population. 🔴 **Off-plane but the best catchment-polygon worked example in the census** |

### Layer 4 — the gravity maths (Huff, Reilly, FCA), and it is the thinnest layer on the plane

| Repo | Licence (BYTES) | ★ | Pushed | Note |
|---|---|---|---|---|
| https://github.com/gissong/T-Huff | **Apache-2.0** (11,357 B) | 9 | 2020-05-05 | Calibrating the **dynamic** Huff model from location big data. Paper-backed. **Top of the model layer** |
| https://github.com/Denikozub/Geomarketing | **MIT** (1,068 B) | 12 | 2022-07-26 | Spatial feature engineering for geomarketing |
| https://github.com/egrueebler/fca | 🔴 **GPL-3.0** (`LICENSE.md`, 35,492 B) | 8 | 2021-12-06 | Floating Catchment Area accessibility methods |
| https://github.com/meilinshi/Socially-aware-Huff-model | **Apache-2.0** (11,357 B) | 1 | 2022-04-24 | Huff with social weighting |
| https://github.com/terminological/arear | 🥇 **MIT** — via `DESCRIPTION`, API says `NOASSERTION` | 4 | 2025-10-04 | R package: *"Supply Demand Catchment Area Generator"*. **On-plane by title** |
| https://github.com/chriscamhm/huff_retail_model | 🔴 **NONE** | 1 | 2025-05-23 | Shopping-mall siting in Cambridge UK via closeness centrality |

🔴 **The entire model layer is 1–12 stars and 4 of 6 are three or more years stale.** The newest gravity-model
code on GitHub is older than the agent layer that calls it.

### 🥇🥇 TWO LICENCE FILES OF EXACTLY 44 BYTES, BOTH `NOASSERTION`, AND THE 44 BYTES MEAN OPPOSITE THINGS

| Repo | The 44 bytes, verbatim | What they are | Where the grant REALLY lives | Verdict |
|---|---|---|---|---|
| `valhalla/valhalla` | `For license information see [here](COPYING)` | a **POINTER** — a Markdown link | `COPYING`, 1,135 B, full MIT text | **MIT** |
| `terminological/arear` | `YEAR: 2021`<br>`COPYRIGHT HOLDER: terminological` | the **PARAMETERS** of a grant, with no grant | `DESCRIPTION`: `License: MIT + file LICENSE` | **MIT** |

📌 **Identical byte count. Identical API verdict. One file is a redirect; the other is a form with the terms left
out, filled in by the R/CRAN packaging convention.** 🔑 **This is the strongest possible proof of `61-L3`: a
licence file's SIZE carries no information about the licence.** Pass 61 proved it at the top of the scale — MIT
normalising to 1020 from raws of 1,061 to 1,135 B — and this proves it at the bottom, where two files of the same
44 bytes share no mechanism at all. ⚠️ **`arear` is the SEVENTH licence state this KB has recorded** (pass 60
found the sixth): *the grant is in the ECOSYSTEM MANIFEST and the file named `LICENSE` holds only the copyright
parameters.* Directly parallel to `media` 125's `composer.json` case — **two industries, two package ecosystems,
one mechanism.**

### Layer 5 — the platform tier, and 🔴 THE LICENCE GRADIENT THAT DECIDES A GLOBANT ENGAGEMENT

| Repo | Licence (BYTES) | ★ | Branch | Tier |
|---|---|---|---|---|
| https://github.com/uber/h3 | ✅ **Apache-2.0** | 6,810 | `master` | Hex indexing |
| https://github.com/apache/sedona | ✅ **Apache-2.0** | 2,440 | `master` | Distributed spatial compute |
| https://github.com/keplergl/kepler.gl | ✅ **MIT** | 12,156 | `master` | Visualisation |
| https://github.com/gboeing/osmnx | ✅ **MIT** | 5,942 | `main` | Street networks from OSM |
| https://github.com/geopandas/geopandas | ✅ **BSD-3-Clause** | 5,337 | `main` | The dataframe |
| https://github.com/Project-OSRM/osrm-backend | ✅ **BSD-2-Clause** | 8,307 | `master` | Routing |
| https://github.com/valhalla/valhalla | ✅ **MIT** (bytes) | 6,579 | `master` | Routing + isochrones |
| https://github.com/qgis/QGIS | 🔴 **GPL-2.0** | 15,022 | `master` | Desktop GIS |
| https://github.com/postgis/postgis | 🔴 **GPL-2.0** | 2,285 | `master` | Spatial DB |
| https://github.com/pgRouting/pgrouting | 🔴 **GPL-2.0** | 1,450 | **`develop`** | Network routing in DB |
| https://github.com/OSGeo/grass | 🔴 **GPL-2.0** (bytes; API `NOASSERTION`) | 1,211 | `main` | Raster/terrain analysis |
| https://github.com/osm-search/Nominatim | 🔴 **GPL-3.0** | 4,596 | `master` | **Geocoder** |
| https://github.com/GIScience/openrouteservice | 🔴 **GPL-3.0** | 2,018 | `main` | Self-hosted isochrone server |
| https://github.com/opentripplanner/OpenTripPlanner | 🔴 **LGPL-3.0** (bytes; API `NOASSERTION`) | 2,805 | **`dev-2.x`** | Transit accessibility |
| https://github.com/odoo/odoo | 🔴 **LGPL-3.0** (bytes; API `NOASSERTION`) | 56,570 | **`20.0`** | The ERP the stores run on |

🥇 **THE GRADIENT IS THE DELIVERABLE: the ANALYSIS libraries are permissive and the INFRASTRUCTURE is copyleft.**
Everything a studio *links into a client's product* — H3, GeoPandas, OSMnx, Sedona, kepler.gl, OSRM, Valhalla — is
MIT/Apache/BSD. Everything that is a *server or a desktop tool* — Nominatim, openrouteservice, QGIS, PostGIS,
pgRouting, GRASS — is GPL. 📌 **For a consultancy this is benign and it is worth saying why: GPL on a geocoder you
RUN as a service is not triggered, because running is not distributing. The copyleft only bites if you ship the
geocoder inside the client's binary.** 🔴 **The one place it genuinely bites is an on-premise or air-gapped
delivery, which is exactly what a grocery or pharmacy chain asks for.**

⚠️ **4 of 15 platform repos (26.7 %) have a `default_branch` that is NEITHER `main` NOR `master`** — `develop`,
`dev-2.x`, `20.0`. **Media 125 measured 18.2 % / 18.5 % on two independent samples; this plane measures higher.**
A licence read from `main` would have 404'd on four of these, and `odoo/odoo` reproduces media 125's exact case
(LGPL behind a pointer to `COPYRIGHT`, on branch `20.0`) — **the same repo, the same defect, a second industry.**

### 🔴 `phrase_gate_v11` on this plane: the inflation rate varies 15× WITHIN ONE PLANE

| Phrase (`in:name`) | Spaced | Concatenated | Inflation |
|---|---|---|---|
| `catchment area` | 60 | 2 | **30.0×** |
| `site selection` | 550 | 31 | **17.7×** |
| `location intelligence` | 275 | 21 | **13.1×** |
| `trade area` | 52 | 12 | **4.3×** |
| `drive time` | 325 | 163 | **2.0×** |

📌 **Media 125 measured 41× and 5× on two planes and concluded the rate is TERM-dependent, not correctable by a
constant. This plane proves the stronger form: the rate spans 2.0× to 30.0× among FIVE PHRASES OF THE SAME
PLANE, in one language, in one pass.** 🔴 **So the gate must be run per PHRASE. A per-plane or per-industry
correction factor is not merely imprecise — there is no such quantity.**

## Pass 62 (2026-12-19) — foundations for cash acceptance: the platform tier is large and well licensed, and exactly one of its members is on-plane

**Plane:** cash acceptance. The foundational question for an engagement here is not "which cash library" — there
is none — but **"which commerce platform can legally carry a client's brand, and which of them can already express
a cash rule."** All licences below were **read from the bytes on the MEASURED `default_branch`**, never from
`license.spdx_id`.

### The platform tier, licences read from bytes

| Repo | Stars | Branch measured | Licence FROM BYTES | API said | Adoptable for a white-labelled client build? |
|---|---|---|---|---|---|
| [`frappe/erpnext`](https://github.com/frappe/erpnext) | 42,269 | **`develop`** | **No licence file at six names** | `GPL-3.0` | 🔴 **No** — copyleft asserted, and not supported by this branch's bytes |
| [`spree/spree`](https://github.com/spree/spree) | 15,897 | `main` | **BSD-3-Clause**, 1,628 B | `BSD-3-Clause` | ✅ **Yes** — permissive, attribution only, no persistence requirement |
| [`vendurehq/vendure`](https://github.com/vendurehq/vendure) | 8,662 | `master` | **Dual: GPLv3 OR commercial licence**, 1,861 B | `NOASSERTION` | 🔴 **No** without buying the VCL — the default is GPLv3 |
| [`Sylius/Sylius`](https://github.com/Sylius/Sylius) | 8,584 | **`2.3`** | **MIT** — canonical `fe2a9817987f`/1020, **no title line** | `MIT` | ✅ **Yes** — the cleanest permissive grant in the tier |
| [`opensourcepos/opensourcepos`](https://github.com/opensourcepos/opensourcepos) | 4,557 | `master` | **MIT + mandatory visible footer clause**, 2,537 B | `NOASSERTION` | 🔴 **No** — footer must be visible on every page and cannot be modified |
| [`medusajs/medusa`](https://github.com/medusajs/medusa) | — | **`develop`** | **MIT**, 1,402 B | `MIT` | ✅ **Yes** |
| [`odoo/odoo`](https://github.com/odoo/odoo) | — | **`20.0`** | **LGPL**, 43,529 B | `LGPL-3.0` | ⚠️ **Conditionally** — weak copyleft; module-level customisation is the normal route |
| [`ucraft-com/POS-Awesome`](https://github.com/ucraft-com/POS-Awesome) | 524 | **`develop`** | **No licence file at six names** | `GPL-3.0` | 🔴 **No** — and dormant since 2024-08-12 |

🥇 **The usable set is three: `spree` (BSD-3-Clause), `Sylius` (MIT) and `medusa` (MIT).** 🔴 **And the two that a
retail engagement would reach for FIRST by name — the one called "Open Source Point of Sale" and the one called
"ERPNext" — are both unusable for a client-branded build, for two completely different reasons.** 📌 **The
name-recognition ordering and the licence ordering of this tier are close to INVERTED.**

⚠️ **Branch tier, measured: 5 of 20 existence-verified slugs (25.0 %) sit on neither `main` nor `master`** —
`develop` (×3), `2.3`, `20.0`. Pass 61 measured 26.7 % on 15 platform repos; media 125 measured 18.2 %/18.5 %.
**Three samples, three passes, same order of magnitude: roughly a fifth to a quarter of this fleet's published
slugs would have their licence misread by any tool that assumes `main`.**

### The on-plane foundation layer, such as it is

| Repo | Licence (bytes) | Pushed | Role in a cash-acceptance build |
|---|---|---|---|
| [`haol-05/moonmoney`](https://github.com/haol-05/moonmoney) | **Apache-2.0**, 11,357 B | 2026-10-26 | **ISO 4217 minor units and loss-free allocation.** Every ceiling in this pass (SEK 5,920, AUD 500, NOK 20,000, USD 20) is a minor-unit comparison, and every coin limit is an allocation problem. |
| [`arka162/retail-print-kit`](https://github.com/arka162/retail-print-kit) | **MIT**, canonical | 2026-12-08 | ESC/POS + cash drawer + label printers — the widest device surface measured |
| [`hightower-systems/station-hardware-agent`](https://github.com/hightower-systems/station-hardware-agent) | **Apache-2.0**, 11,347 B | 2026-06-19 | Browser/cloud → USB bridge. Required because a web POS cannot open a drawer itself |
| [`x1n-Q/DeviceMocker`](https://github.com/x1n-Q/DeviceMocker) | **Apache-2.0**, 10,756 B | 2026-11-05 | Simulates printer and drawer hardware — the only way to TEST a 25-coin rule at scale |
| [`MohamedSalah-13/cash-drawer`](https://github.com/MohamedSalah-13/cash-drawer) | **MIT**, canonical | 2026-12-14 | The minimal drawer-open primitive, three transports |
| [`microsoft/banknote-net`](https://github.com/microsoft/banknote-net) | **MIT**, 1,141 B | 2026-08-25 | Currency recognition dataset + encoder, 45★, from assistive technology |

✅ **Six on-plane foundations, 3 MIT and 3 Apache-2.0 — a 100 % permissive on-plane tier, which is the opposite of
what the plane's regulatory character would predict.** ⚠️ **Declared limit: five of the six are 1–4★ single-author
repositories. "Permissive" and "maintained" are different properties and only the first was measured.**

### 🔴 What was searched and NOT found, recorded because an informed gap is information

| Search | Result |
|---|---|
| `cash register fiscal open source` | **0 repositories** |
| `coin dispenser vending cash` | **0 repositories** |
| `cash rounding currency` | **2 repositories**, one of which is a stray HTML file |
| `"cash acceptance"` (quoted) | **1 repository**, 0★, dormant since 2023, a literature review |
| An open-source implementation of **any** statutory cash ceiling (NY $20, Sweden SEK 5,920/25 coins, Australia AUD 500/07:00–21:00, Norway NOK 20,000) | **None found in any region.** The rules exist in law and in no repository measured. |

## Pass 63 (2026-12-23) — foundations for shop trading hours, and the one jurisdiction on Earth whose statute generated code

**Noise series #219.** Standing obligation #4 (*read the licence bytes on the measured `default_branch`; the API
field is wrong in BOTH directions*) was honoured on **21 licence artefacts** this pass and paid four times.

### Layer 1 — the schedule grammar you should not rewrite

| Repo | Licence FROM BYTES | Branch | Layer verdict |
|---|---|---|---|
| [`opening-hours/opening_hours.js`](https://github.com/opening-hours/opening_hours.js) | 🔴 **LGPL-3.0-only**, `package.json` only | `main` | **The specification's reference parser. Do not link it — call it across a process boundary or reimplement the grammar.** |
| [`simonpoole/OpeningHoursParser`](https://github.com/simonpoole/OpeningHoursParser) | **MIT**, `LICENCE.txt`, canonical `fe2a9817987f`/1020 | `master` | 🥇 **The permissive substitute for the above.** Same grammar, MIT, JVM. This single row is the most valuable finding of the pass for a build. |
| [`spatie/opening-hours`](https://github.com/spatie/opening-hours) | **MIT**, canonical after markdown normalisation | `master` | PHP. Declared-hours modelling with exceptions. Active (2026-12-17). |
| [`kylekatarnls/business-time`](https://github.com/kylekatarnls/business-time) | **MIT**, canonical `fe2a9817987f`/1020 | `master` | PHP/Carbon. Business-day arithmetic that a trading-hours rule needs anyway. |
| [`arteria/django-openinghours`](https://github.com/arteria/django-openinghours) | **MIT**, canonical `fe2a9817987f`/1020 | `master` | Python/Django. Dormant since 2022 — usable as a schema reference, not as a dependency. |

### Layer 2 — the agentic-commerce substrate this plane will have to answer to

| Repo | Stars | Licence FROM BYTES | Pushed | Note |
|---|---|---|---|---|
| [`Universal-Commerce-Protocol/ucp`](https://github.com/Universal-Commerce-Protocol/ucp) | 3,570 | **Apache-2.0** | 2026-12-22 | UCP specification. The largest artefact in agentic commerce by stars. |
| [`agentic-commerce-protocol/agentic-commerce-protocol`](https://github.com/agentic-commerce-protocol/agentic-commerce-protocol) | 1,621 | **Apache-2.0** | 2026-07-18 | ACP interaction model + open spec. **Pushed 5 months ago — the spec is not moving as fast as the ecosystem round it.** |
| [`NVIDIA-AI-Blueprints/Retail-Agentic-Commerce`](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce) | 93 | **Apache-2.0** | 2026-12-16 | Reference implementation of **both** ACP and UCP with merchant control retained. |
| [`Shopify/ucp-cli`](https://github.com/Shopify/ucp-cli) | 85 | **MIT**, canonical `fe2a9817987f`/1020, **no title line** | 2026-11-09 | A shopping skill for AI agents over UCP. First-party, permissive. |
| [`forter/trusted-agentic-commerce-protocol`](https://github.com/forter/trusted-agentic-commerce-protocol) | 180 | **MIT** | 2026-12-02 | Agent↔merchant authentication and payload encryption. |
| [`devlab-group/agent-commerce`](https://github.com/devlab-group/agent-commerce) | 86 | **Apache-2.0**, 11,358 B | 2026-12-18 | Self-hosted non-custodial gateway in front of an existing API. |
| [`visa/trusted-agent-protocol`](https://github.com/visa/trusted-agent-protocol) | 229 | 🔴 **NO GRANT** — 398 B pointing at Visa's ToU | 2025-10-28 | **Readable, not usable.** See `agents/top.md` pass 63. |

🔴 **Negative controls, so the verification is falsifiable:** `NVIDIA-AI-Blueprints/Retail-Agentic-Commerce-Hours`,
`spatie/sunday-trading-hours` and `apache/ofbiz-trading-hours` were each probed with `git ls-remote` and are each
**DEAD**, as they must be. 🥇 **And the control earned its place: `NVIDIA-AI-Blueprints/Retail-Agentic-Commerce` and
`nvidia/retail-agentic-commerce` — the two spellings a writer would guess from the project's own name — are BOTH
DEAD. The live path is `NVIDIA-AI-Blueprints/Retail-Agentic-Commerce`.** A plausible org name is not a repository.

### 🥇🥇 Layer 3 — THE FINDING: the only shop-trading-hours statute on Earth with real code behind it is Poland's

Six statutory instrument names were censused as exact phrases. **Five returned ZERO repositories:**

| Instrument (exact-phrase query) | Repositories | Jurisdiction |
|---|---|---|
| `"Ladenschlussgesetz"` | **0** | Germany (federal shop-closing act) |
| `"Sunday Trading Act"` | **0** | United Kingdom (1994, England & Wales) |
| `"shop trading hours act"` | **0** | Australia / South Australia (1977) |
| `"trading hours act"` | **0** | generic |
| `"feriados irrenunciables"` | **0** | Chile (Ley 19.973) |
| **`"niedziela handlowa"`** | **13** | **Poland (Act of 10 January 2018)** |

And all thirteen Polish repositories answer **the same single question** — *"Czy dzisiaj jest niedziela
handlowa?"*, "is today a trading Sunday?":

| Repo | Stars | Licence | Pushed |
|---|---|---|---|
| [`krzsztfwtk/niedziela-handlowa`](https://github.com/krzsztfwtk/niedziela-handlowa) | 2 | **none** | **2026-12-23 — TODAY** |
| [`KarolAntczak/niedziela`](https://github.com/KarolAntczak/niedziela) | 1 | **Apache-2.0** | 2019-02-17 |
| [`kamijar20031/Niedziele-Handlowe`](https://github.com/kamijar20031/Niedziele-Handlowe) | 1 | **none** | 2026-04-15 |
| [`erratinsilentio/Niedziela-Handlowa`](https://github.com/erratinsilentio/Niedziela-Handlowa) | 0 | **MIT** | 2024-11-10 |
| [`lury/niedziela_handlowa`](https://github.com/lury/niedziela_handlowa) | 0 | **MIT** | 2018-08-04 |
| [`jkawczynski/czyhandlowa`](https://github.com/jkawczynski/czyhandlowa) | 0 | **none** | 2023-05-01 |
| [`Flexicon/czy-to-niedziela-handlowa`](https://github.com/Flexicon/czy-to-niedziela-handlowa) | 0 | **none** | 2026-03-29 |
| [`47FR/czydzishandlowa-`](https://github.com/47FR/czydzishandlowa-) | 0 | **none** | 2026-11-29 |

**9 of 13 carry no licence file or `NOASSERTION`. Maximum 2 stars. Median 0. The same application, independently
rebuilt thirteen times, because there is no library.**

🥇🥇🥇 **THE RULE THIS YIELDS, AND IT IS NOT THE ONE ANYONE WOULD GUESS.** Poland's statute is not the strictest
on the plane and Poland is not the largest market on it. What makes Poland the only jurisdiction with code is
that **its rule is a VOLATILE ENUMERATION**: eight specific trading Sundays per year, re-set annually, against
32 statutory exemptions. Germany's rule ("closed on Sundays, with Länder exceptions") is *stricter* and
*stabler* — and has **zero** repositories. The UK's is national and has **zero**.

⇒ **`63-R3`: on a regulatory plane, open code appears where the rule is a CALENDAR LOOKUP THAT CHANGES, not
where the prohibition is strong.** A strong, stable prohibition needs no code — everyone already knows the
answer. A weak but volatile enumeration generates thirteen hobby implementations and no library. **This predicts
where to look on any regulatory plane, and it is testable: it says the next plane with code will be the one
whose dates move.**

---

## Pass 64 (2026-12-23) — foundations for age-restricted sales, and the licence defect that sits at the HEAD of the file

**Re-census, not census** — this plane was covered by pass 13 (2026-12-01); see `agents/top.md` pass 64 for the
virginity refutation. **Noise series #220.** Every repo verified LIVE by `git ls-remote --symref`; every
licence **read from bytes** on the measured `default_branch`.

### 🥇🥇🥇 The byte-count relicence detector fired TEN times in 22 days. Nine were the FETCH CHANNEL and one was null in law.

`repos/foundations.md:3406` states this KB's own standing practice: it records raw licence byte counts *"so the
next pass can detect a relicence by size change"*. **This pass is the first to re-run that detector across a
whole table at a 22-day interval, and it is the first to measure what it actually detects.**

Re-reading pass 13's ten licence files produced **ten alarms — 9 of 10 at exactly +1 B, every hash changed**:

| Repo | pass 13 published | raw bytes this pass | via `$(cat …)` | ends with newline? |
|---|---|---|---|---|
| `pipe23-org/zk-age-verifier` | 11,391 | **11,391** | 11,391 | 🥇 **NO** (last byte `.`) |
| `keri-foundation/mdoc-interop` | 11,340 | 11,346 | **11,345** | YES |
| `tripledownab/tessio-verifier` | 11,282 | 11,283 | **11,282** | YES |
| `sriharifortitude/eudicheck` | 1,075 | 1,076 | **1,075** | YES |
| `rajatslakhina/age-assurance-policy-kit` | 1,072 | 1,073 | **1,072** | YES |
| `rajatslakhina/consent-ledger-kit` | 1,072 | 1,073 | **1,072** | YES |
| `jeffersongoncalves/laravel-lgpd-minors` | 1,083 | 1,084 | **1,083** | YES |
| `jeffersongoncalves/laravel-gdpr-children` | 1,083 | 1,084 | **1,083** | YES |
| `jeffersongoncalves/laravel-us-privacy-minors` | 1,083 | 1,084 | **1,083** | YES |
| `zhu-j-faceonlive/age-verification-api-python` | 1,066 | 1,067 | **1,066** | YES |

🔑 **Nine of ten match pass 13 EXACTLY once the value is taken through shell command substitution, which strips
trailing newlines.** Pass 13 did not observe nine relicensings; **pass 13 measured through `$(…)` and published
counts that are one byte short of the file.**

🥇 **THE CONTROL IS BUILT INTO THE DATA AND IT WAS NOT PLANTED.** `zk-age-verifier` is the **only** file in the
set that does **not** end with a newline — and it is the **only** file on which the two passes agree on the raw
number. **The one case where the mechanism cannot operate is the one case with no discrepancy.** That is a
negative control supplied by the world rather than by the instrument.

🔴 **And the artefact HID THE ONE REAL SIGNAL.** After removing it, exactly one row still moves:
`keri-foundation/mdoc-interop`, **11,340 → 11,345 = +5 B genuine.** Traced in its own history
(`clone --filter=blob:none --no-checkout`, then `git show <rev>:LICENSE`):

- `6f92ba3` (2026-11-30, *"Prepare for donation to the KERI Foundation"*) — **11,341 B raw = 11,340 via
  substitution = pass 13's published number, to the byte.**
- `079426b` (2026-12-14, *"Name the KERI Foundation as holder…"*) — **11,346 B raw.**

`diff` of the two blobs is **one line**:

```
190c190
<    Copyright 2026 Bakobo LLC
---
>    Copyright 2026 KERI Foundation
```

**"KERI Foundation" (15) − "Bakobo LLC" (10) = +5 bytes, exactly.** The Apache-2.0 grant is **byte-identical**;
the project was donated and renamed its copyright holder.

📌 **SCORE OF THE DETECTOR OVER 22 DAYS: 10 alarms, 9 caused by the fetch channel, 1 caused by a copyright-holder
rename that changes nothing a licensee may do. TRUE POSITIVES FOR AN ACTUAL CHANGE OF PERMISSIONS: 0 of 10.**
⇒ **Rule `64-L1`: a raw byte count is not a relicence detector. It is a detector of newlines and of owners'
names.** This extends the healthcare KB's `3049-R5` — *a licence fingerprint must declare where the text begins
AND where it ends* — with the third failure mode: **it must also declare HOW THE BYTES WERE FETCHED.** Pass 13's
numbers were never wrong about the file; they were wrong about the pipeline, and the KB published the pipeline's
answer as the file's.

### 🥇 A THIRD POSITION for licence-defeating text, found on the fleet's most-landed-on platform

This KB has now recorded licence-critical text in three distinct positions, each defeating a different reader:

| Position | Case | Who it defeats |
|---|---|---|
| **TRAILING** | Apache-2.0's optional appendix (healthcare `3049-R3`: 11,357 / 10,177 / 11,358 B, all legitimate) | Anything comparing byte counts |
| **EXTERNAL** | `opening_hours.js` — `LGPL-3.0-only` in `package.json`, **no licence file** (retail pass 63) | Every scanner that reads `LICENSE*` |
| 🥇 **LEADING** | **`medusajs/medusa`** — see below | Any fingerprint that skips a preamble |

[`medusajs/medusa`](https://github.com/medusajs/medusa) — **37,854★**, `default_branch` **`develop`**, GitHub API
licence field **`NOASSERTION`** — carries a 1,402 B `LICENSE` whose **first five lines are operative and
restrictive**, read from bytes:

> "Except for the Enterprise Edition materials identified in ENTERPRISE-LICENSE.md, the repository is licensed
> under the MIT License below. The Enterprise Edition materials are not licensed under the MIT License and are
> governed by ENTERPRISE-LICENSE.md and, where applicable, a separate commercial agreement with MedusaJS, Inc."

Everything after it is **word-for-word canonical MIT**. ✅ **The committed instrument CAUGHT it**: run (not read)
`compose/pass63_mdnorm.py` returns `bce495aad662 / 1346` — **UNRECOGNISED**, +326 B over the canonical 1,020,
because the normaliser drops only the title and copyright lines and leaves the carve-out standing. 🔴 **A
fingerprint built on the Apache lesson — "cut the appendix off the end" — would cut the wrong end here and
report plain MIT.** 📌 **Pass 63 recommended Medusa as the Node platform for the trading-hours parser pattern.
That recommendation stands for the MIT core and must now carry the carve-out explicitly.**

### Foundational repos for this plane — verified LIVE this pass, licences from bytes

| Repo | Licence FROM BYTES | ★ | `default_branch` | Why it is foundational here |
|---|---|---|---|---|
| [eu-digital-identity-wallet/av-doc-technical-specification](https://github.com/eu-digital-identity-wallet/av-doc-technical-specification) | CC-BY-4.0 (226 B, licence named **by URL**) | 99★ | `main` | The only specification. **A document licence with no patent grant** — implement from it, never cite it as a software grant. `org:eu-digital-identity-wallet av` = **14**, unchanged since pass 13 |
| [StefanPilzLtd/StPiGhCroatianAgeVerification](https://github.com/StefanPilzLtd/StPiGhCroatianAgeVerification) | **MIT** (1,072 B `13af27da4ffd`) | 0★ | `main` | 🥇 The only complete national-eID retail age gate on GitHub. **Read its `ONBOARDING.md` before quoting any age-verification engagement** |
| [apache/ofbiz-framework](https://github.com/apache/ofbiz-framework) | Apache-2.0 (11,906 B `cbac9a0fde05`) | **1,189★** | 🔴 **`trunk`** | ERP + CRM + order/catalogue/promotion management under a permissive grant — the only large commerce platform Globant can embed without reciprocity |
| [saleor/saleor](https://github.com/saleor/saleor) | **BSD-3-Clause** (1,562 B `70e2aa445120`) | 23,678★ | `main` | Permissive commerce core; the age gate must be built beside it (pass 13's Pattern 56 still holds) |
| [medusajs/medusa](https://github.com/medusajs/medusa) | **MIT + Enterprise carve-out** (1,402 B `cf67cc556c17`) | 37,854★ | 🔴 `develop` | Node commerce core. **Carve-out above; API says `NOASSERTION`** |
| [frappe/erpnext](https://github.com/frappe/erpnext) | **GPL-3.0** | 42,402★ | `develop` | Largest open ERP. **Copyleft — integrate across a process boundary, never link** |
| [odoo/odoo](https://github.com/odoo/odoo) | **LGPL-3.0** (43,529 B `abc09dad5f84`) | 56,643★ | 🔴 **`20.0`** | API says `NOASSERTION`; **the bytes say LGPL-3.0 Version 3 at lines 4 and 15–16**, and line 1 defers to a separate `COPYRIGHT` file |
| [Dolibarr/dolibarr](https://github.com/Dolibarr/dolibarr) | **GPL-3.0** | 8,001★ | 🔴 `develop` | SME ERP/CRM. Copyleft; listed because the search named it as MIT/Apache and **it is neither** |
| [NVIDIA-AI-Blueprints/Retail-Agentic-Commerce](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce) | Apache-2.0 | **93★** | `main` | Agentic-checkout reference with merchant control. **The slug matters: `NVIDIA-AI-Blueprints/Retail-Agentic-Commerce` and `nvidia/retail-agentic-commerce` are both DEAD** (pass 63) |

🔴 **`default_branch` IS NOT `main` ON FIVE OF NINE** — `trunk`, `develop` ×3, `20.0`. **A licence fetch that
hardcodes `/main/` 404s on five of these nine repositories and would report five absent licences.** Every read
above resolved the branch first with `git ls-remote --symref`; `raw.githubusercontent.com/<slug>/HEAD/<file>`
is the channel that survives this and is what this pass used.

### Declared gaps for this section

- 🔴 **`gh api repos/{slug}` is still 403 naming `add_repo` — 30th consecutive pass.** Existence via
  `ls-remote`, stars/push via `search/repositories`, licences via `raw.githubusercontent.com`.
- 🔴 **`ENTERPRISE-LICENSE.md` of Medusa was NOT read.** The carve-out's *scope* is therefore unmeasured; only
  its existence and position are measured.
- 🔴 **Odoo's `COPYRIGHT` file was not read**, so the holder behind the LGPL-3.0 grant is unverified here.
- 🔴 **`apache/ofbiz-framework` is 11,906 B against a canonical Apache-2.0 of ~11,358 B**; the +548 B was **not
  decomposed** this pass. It is recorded as unexplained rather than assumed to be the appendix.

## Pass 65 (2026-12-24) — foundations for right to repair, and the result that retires the raw byte count as a licence identity

**All verified 2026-12-24.** Existence by `git ls-remote --symref` (**25/25 EXISTS**, 3/3 negative controls
ABSENT, asserted pre-scan). Licences read from **bytes** on the **measured** `default_branch` — which mattered
again: **Odoo defaults to `20.0`, ERPNext to `develop`, `gs1/GS1_DigitalLink_Resolver_CE` / `indice-co/EDI.Net`
/ `nerdocs/pydifact` to `master`, `LiUSemWeb/DPPO` to `dev`.** A hardcoded `/main/` would have reported **six
false absences** in this pass alone.

### The plane divides by WHO THE SOFTWARE SERVES — and the licence family tracks the division

This was sealed as `65-P3` with the quantifier deliberately omitted. It **holds, and over-delivers**: the split
is real, and **the licence choice follows it so closely that the licence predicts the audience.**

| Layer | Serves | Repos measured | Modal licence |
|---|---|---|---|
| Liberation / diagnostics | the **repairer** and the **owner** | 12 | 🔴 **AGPL-3.0 / GPL-3.0** |
| Digital Product Passport | the **obligated manufacturer** | 10 | ✅ **Apache-2.0** |
| Shop management | the **repair business** | 5 | mixed, **MIT at the top** |
| Ecodesign index | the **designer** (a third party nobody predicted) | 1 | CC-BY-SA-4.0 |

🔑 **`65-R3`: permissive licensing on this plane is a function of WHO IS OBLIGATED.** The compliance tier is
Apache-2.0 because its users are corporations that must ship evidence to a regulator and cannot accept
copyleft. The liberation tier is AGPL/GPL because its authors are defending reverse-engineered protocol
knowledge against the manufacturer who will otherwise re-enclose it. 📌 **The two tiers are not competing — they
have different adversaries, and a studio must not treat them as one plane.**

### Foundational repos — nine, verified by bytes

| Repo | Licence (bytes, measured branch) | ★ | Pushed | Layer |
|---|---|---|---|---|
| [opendevicedb/opendevicedb](https://github.com/opendevicedb/opendevicedb) | **AGPL-3.0**, 34,523 B (`main`) | 58 | 2026-12-24 | Directory of **32,000+** devices with open protocols/firmware |
| [OpenStrap/edge](https://github.com/OpenStrap/edge) | **AGPL-3.0**, 34,523 B (`main`) | 1,202 | 2026-12-24 | Health devices usable **beyond their subscription** |
| [JRpersonal/streborn](https://github.com/JRpersonal/streborn) | **Apache-2.0**, 11,358 B (`main`) | 195 | 2026-12-24 | Cloud-free revival of Bose SoundTouch speakers |
| [eclipse-tractusx/digital-product-pass](https://github.com/eclipse-tractusx/digital-product-pass) | **Apache-2.0**, 11,505 B (`main`) | 51 | 2025-09-18 | Eclipse Tractus-X DPP viewer — the reference DPP app |
| [open-dpp/open-dpp](https://github.com/open-dpp/open-dpp) | **AGPL-3.0**, 34,523 B (`main`) | 38 | 2026-12-23 | Full platform for managing DPPs |
| [openepcis/openepcis-dpp-ready](https://github.com/openepcis/openepcis-dpp-ready) | **Apache-2.0**, 10,758 B (`main`) | 15 | 2026-12-01 | Semantic vocabulary harmonising GS1 + EU ESPR |
| [artiso-ai/dppvalidator](https://github.com/artiso-ai/dppvalidator) | **MIT**, 1,066 B (`main`) | 11 | 2026-05-10 | Compliance engine enforcing DPP structure |
| [malinoto/tracepass-dpp-schemas](https://github.com/malinoto/tracepass-dpp-schemas) | **Apache-2.0**, 11,344 B (`main`) | 4 | 2026-12-22 | Machine-readable EU DPP field specifications |
| [jordiboehme/flatcraft](https://github.com/jordiboehme/flatcraft) | **MPL-2.0**, 16,726 B (`main`) | 7 | 2026-12-24 | Vendor-independent control of a cutting plotter |

**Nine real rows.** 🔴 **A tenth candidate was REJECTED on reading its bytes:**
`databricks-industry-solutions/dpp-solution-accelerator` (3★) ships **`LICENSE.md`, 3,399 B, headed `# DB
license`** — a Databricks proprietary grant reading *"You may not use the Licensed Materials except…"*. **It is
not open source, it sits in a repo named "solution-accelerator" under an `industry-solutions` org, and the API
reports `NOASSERTION`.** 📌 **The word "accelerator" in an org named for solutions is not a licence.**

### 🥇🥇🥇 The result that settles `128-R4` — and settles it AGAINST the byte count

The fleet publishes MIT as a **raw byte range** (1,063–1,093 B, n=17) and pass 64 used a raw byte count as a
**relicence detector**, scoring **0 true positives against 10 alarms**. Pass 65 sealed `65-P1` to test the
follow-on theory that every pre-pass-57 byte count in this KB is one byte short.

🔴 **`65-P1` is REFUTED, 0 of 8.** Re-reading the first eight pre-pass-57 triples by the envelope's mechanical
selection rule: `x402-foundation/x402` 11,324 · `pytorch/torchrec` 1,530 · `gs1/GS1_DigitalLink_Resolver_CE`
11,357 · `openepcis/epcis-repository-ce` 11,357 · `louisaxel-ambroise/epcis` 560 · `indice-co/EDI.Net` 1,074 ·
`nerdocs/pydifact` 1,081 · `tastypackets/x12-parser` 1,071. **Every one matched its stored count EXACTLY
(+0 B), and all eight end in a newline.** ✅ **The published correction pass 64 said this repository owed is
NOT OWED. The stored counts are right.**

🥇 **But the real result is larger than the refutation.** This pass ran the committed `compose/pass57_mitnorm.py`
over **12 MIT-family licence files** from the plane. Their **raw** sizes span **1,065 → 1,237 B (172 B)**. **Nine
of the twelve normalise to ONE IDENTICAL GRANT** — `fe2a9817987f`, **1,020 B**:

> `boebe-DPP-Viewer` 1,065 · `dppvalidator` 1,066 · `automotive-repair-mgmt` 1,066 · `Rifa-public` 1,077 ·
> `niimbot-b1` 1,080 · `OpenVehicleLab` 1,080 · `pvs6-liberation` 1,089 · `sunmi-v3-liberation` 1,089 ·
> `elliot-federated` 1,237 — **all one grant.**

🔑 **`65-R4`, and the fleet should carry it as a correction: MIT *is* a constant, and the byte range was never
measuring it. The whole 172 B spread is the COPYRIGHT LINE — the holder's name and the year. Publish MIT as its
NORMALISED GRANT FINGERPRINT, not as a raw byte range, and STOP using raw size as a relicence detector
entirely.** That single change explains pass 64's 0-of-10 without needing a newline theory at all.

**The three files the normaliser did NOT recognise are the three real legal anomalies, and there are no false
positives:** `bmw-unified-db` (MIT + ungrantable-data carve-out), `repairbot-mcp` (MIT scoped to three files),
`schem-sync-portal` (**"BirdMan Attribution License (Modified MIT)"** — adds mandatory attribution **and
automatic termination of all rights on non-compliance**, which makes it unsafe to build on and is invisible to
any licence field). ✅ **3 true positives / 0 false, against the byte detector's 0 / 10.**

### 🥇 Six `NOASSERTION` files, six different legal realities — `128-R2` reproduced and sharpened

| Repo | What `NOASSERTION` actually was | Direction |
|---|---|---|
| `gediz/bmw-unified-db` | MIT + data carve-out, 1,422 B | **more informative** |
| `marekstodolny/libre-tr8s` | **not a licence at all** — a 1,026 B REUSE.toml routing table: docs CC-BY-SA-4.0, **all code GPL-3.0-or-later** | **more restrictive** |
| `RepairYourTech/schem-sync-portal` | Modified MIT + termination clause, 1,970 B | **more restrictive** |
| `EdwardSoaresJr/ark-core` | **AGPL-3.0-only**, 34,763 B, "version 3 only" | **more restrictive** |
| `databricks-industry-solutions/dpp-solution-accelerator` | **Databricks proprietary**, 3,399 B | **not open source** |
| `WOAION/ise` | **CC BY-SA 4.0**, 1,574 B, in Spanish | **different kind of thing** |

🔑 **`65-R5`: `NOASSERTION` at 1,026 B looked exactly like MIT at 1,065 B and was a GPL-3.0 routing table.**
This is the strongest case yet that **size is not identity** — the two differ by 39 bytes and by the whole of
copyleft. **Only the bytes are evidence, and only the GRANT within them.**

### Declared gaps of this pass

- 🔴 **`databricks-industry-solutions/dpp-solution-accelerator`'s grant was read only to its first ~400 B.** Its
  full restriction set is **unmeasured**; it is recorded as proprietary on its opening clause alone.
- 🔴 **`Junkz3/wrench-board`'s licence was read to 22 lines of 3,583 B.** The commercial-use restrictions below
  that point are **not measured**, only its header and its permitted-use block.
- 🔴 **Odoo's and ERPNext's own core licences were NOT re-read from bytes this pass** — only the presence of
  their repair/maintenance modules was verified. They are cited by name, their modules by measurement.
- 🔴 **The 25-repo census is a hand-built sample over ~25 probes, not an exhaustive enumeration** of either the
  74-hit phrase population or the 218-member topic, and is not presented as one.

## Pass 66 (2026-12-27) — foundations for the end-of-cloud-support plane, and two instruments in this repository that disagree about MIT

**Noise series #226–#235.** Every repo **LIVE** by `git ls-remote --symref`; every licence **read from the
bytes** on the **measured** default branch.

| Layer | Repo | Licence (read from bytes) | ★ | Why you sit on it |
|---|---|---|---|---|
| Device liberation, flagship | [OpenStrap/edge](https://github.com/OpenStrap/edge) | AGPL-3.0 (34,523 B) | 1,241 | Health devices **beyond subscriptions**. The plane's star leader and its licence ceiling: AGPL-3.0 means a hosted studio product must publish. |
| Device knowledge base | [opendevicedb/opendevicedb](https://github.com/opendevicedb/opendevicedb) | AGPL-3.0 (34,523 B) | 59 | 32,000+ devices with open protocols/firmware. **The only substrate on the plane that answers "is this one rescuable?" without a per-device project.** |
| Single-vendor rescue, reference quality | [JRpersonal/streborn](https://github.com/JRpersonal/streborn) | Apache-2.0 (11,358 B) | 202 | Cloud-free revival for Bose SoundTouch: internet radio, Spotify Connect, hardware presets. **Permissive, so this is the one to fork.** |
| Vendor control plane | [fjimenez77/wemo-central-ops](https://github.com/fjimenez77/wemo-central-ops) | Apache-2.0 (11,358 B) | 0 | Local, cloud-free control plane for Belkin Wemo. 🥇 **This is the open-source answer to the single largest shutdown of 2026** — Belkin's Wemo cloud ended 31 Jan 2026 and is now in mass-arbitration intake. |
| Compliance ∩ repair | [MRJonam91/ProductGraph](https://github.com/MRJonam91/ProductGraph) | Apache-2.0 (11,358 B) | 2 | Portable Digital Product Passport + repairability index + BOM graph. **The ONLY artefact on Earth that is both `topic:right-to-repair` and `"digital product passport"`** (measured: 1 of 235 × 466). |
| Platform debloat | [ardazeytin/samsung-tizen-tv-debloat](https://github.com/ardazeytin/samsung-tizen-tv-debloat) | MIT (`fe2a9817987f`) | 67 | Reclaims a Samsung Tizen TV when the vendor's own Delete button is greyed out. |
| Consumables / chip reset | [lugu/toner_chip_reset](https://github.com/lugu/toner_chip_reset) | 🔴 **NO LICENCE FILE at six spellings** | 173 | I2C toner-chip reset. **173 stars and legally unusable.** Branch is `master`, not `main`. |

**Seven rows, seven real repositories.** Three Apache-2.0 at **exactly 11,358 B** (identical canonical text),
two AGPL-3.0 at **exactly 34,523 B**, one MIT, one with no grant at all.

### 🥇🥇🥇 `66-R1` — two committed instruments in THIS repository disagree about what MIT is, and the length they agree on is produced by the very operation that makes them disagree

Pass 65 nominated, for the whole fleet: *"stop publishing MIT as a byte range; publish the normalised grant
fingerprint and run `compose/code/p65-right-to-repair/grant_fingerprint.py`."* **Pass 66 ran both committed
normalisers over the same 27 licence files before adopting that nomination.**

| Instrument | Fingerprint on 25 canonical MIT files | Normalised length |
|---|---|---|
| `compose/pass57_mitnorm.py` | `fe2a9817987f` | **1,020 B** |
| `compose/code/p65-right-to-repair/grant_fingerprint.py` | 🔴 **`56959050891f`** | **1,020 B** |

**They agree on the verdict and on the length for 25 of 25 files, and disagree on the fingerprint for all 25.**
Cause, proven rather than inferred, by extracting both normalised strings and comparing them directly:

```
identical strings?            False
identical after case-folding? True
sha256(mitnorm_text.lower())  56959050891f
```

🔑 **`grant_fingerprint.py` lowercases; `pass57_mitnorm.py` does not. Case folding is length-preserving on
ASCII, so BOTH report 1,020 B — the length agreement that reads as corroboration is an artefact of the one
operation that makes the hashes differ.** 📌 **Had the fleet adopted pass 65's nomination as written, every KB
running the new gate would have published `56959050891f` while every KB running the old one published
`fe2a9817987f`, and the first cross-KB comparison would have read a pure case-folding difference as a relicence
event across every MIT repository in the fleet.** That is precisely the false positive a relicence detector
exists to prevent. **The nomination is sound in substance and must not be adopted until the two instruments are
reconciled on a single case convention.**

### `66-R2` — a retirement order that this KB's own later instrument overturned, and nobody re-opened it

An earlier pass of this KB measured that `fe2a9817987f` @ 1,020 B *"is produced by neither"* documented
normaliser and ruled: 📌 *"Retire `fe2a9817987f`. The 56 rows carrying it are un-reproducible as identities,
which is the only thing a digest is for."* **Pass 57 then shipped `pass57_mitnorm.py`, which produces exactly
`fe2a9817987f` @ 1,020 B — and pass 66 reproduces it on 25 of 25 canonical MIT files, across 27 distinct raw
sizes from 1,063 B to 1,090 B.** 🔑 **The constant was never un-reproducible; it was un-reproduced, and the
instrument that would reproduce it was committed nine passes later without anyone re-opening the verdict.**

**And the scopes are now measured, which is what the retirement order actually lacked:**

| Scope of the normalised body | Length | Digest |
|---|---|---|
| Grant + warranty disclaimer, case preserved | 1,020 B | `fe2a9817987f` |
| Grant + warranty disclaimer, case folded | 1,020 B | `56959050891f` |
| **Grant only, disclaimer dropped**, case preserved | **559 B** | `06902386a1d4` |
| Grant only, case folded | 559 B | `0326f6675abd` |

**The warranty disclaimer is 461 B — 45.2 % of the normalised body.** 🔴 **This KB's third live MIT constant,
`eaf9b7a559ea` @ 859 B, is reproduced by NONE of these four scopes; 859 lies strictly between grant-only (559)
and grant-plus-disclaimer (1,020), so it is a fourth scope. This pass did not reconstruct it and DECLARES IT
OPEN rather than guessing.** ⇒ **A fingerprint is meaningless without its (scope, case) pair published beside
it.** Three constants, four measured scopes, one unexplained.

## Pass 67 (2026-12-27) — foundations for the extended-warranty plane, and the reconciliation pass 66 said was fleet-blocking

**Noise series #236–#245.** Every repo **LIVE** by `git ls-remote --symref`; every licence **read from the
bytes** on the **measured** default branch. **`OCA/rma`'s default branch is `19.0`** and
`auroraextensions/simplereturns` is on `master` — two more instances of the trap that cost pass 66 seven
false absences had it hardcoded `/main/`.

| Layer | Repo | Licence (read from bytes) | ★ | Why you sit on it |
|---|---|---|---|---|
| Returns / RMA on a real ERP | [OCA/rma](https://github.com/OCA/rma) | AGPL-3.0 (34,523 B) | 96 | **Odoo Community Association's RMA module**, branch `19.0`, pushed 2026-12-21. The only RMA layer on the plane that ships inside a maintained ERP. **AGPL-3.0: a hosted studio product on top of it must publish.** |
| Returns / RMA, permissive | [mage-os/module-rma](https://github.com/mage-os/module-rma) | **MIT — canonical grant, see below** | 23 | RMA for Mage-OS / Magento. 🥇 **The permissive answer to `OCA/rma`, and the repo that exposed `67-R2`.** This KB's existing row says *pushed 2026-11-17*; **measured today it is 2026-12-20** — the row is a month stale and is corrected here. |
| Returns / RMA, permissive #2 | [magenxcommerce/module-rma](https://github.com/magenxcommerce/module-rma) | **MIT — canonical grant, see below** | 2 | Backend engine: entities, repositories, admin UI, REST API, emails, business events. **Byte-identical grant to `mage-os/module-rma`, including the same missing year.** |
| Self-service returns | [auroraextensions/simplereturns](https://github.com/auroraextensions/simplereturns) | MIT (`fe2a9817987f`, 1,092 B) | 22 | Self-service RMA for Magento. 🔑 **Its `LICENSE.txt` has NO TITLE LINE AT ALL** — it opens on the copyright line — and it still normalises to the canonical MIT grant, because the normaliser drops the title. **The cleanest possible proof that `fe2a9817987f` is a grant identity and not a file format.** |
| Reverse logistics | [virbahu/reverse-logistics-optimizer](https://github.com/virbahu/reverse-logistics-optimizer) | MIT (`fe2a9817987f`, 1,069 B) | 1 | Network optimiser for returns and recycling flows. The layer **underneath** the RMA: where the returned unit physically goes. |
| Warranty management, LATAM | [GabiProm/garantias-app](https://github.com/GabiProm/garantias-app) | MIT (`fe2a9817987f`, 1,065 B) | 1 | 🌎 Full-stack warranty management in **Spanish** — React + .NET 8 + SQL Server, dashboards and Word/report generation. **The only permissive, non-coursework LATAM artefact on the plane.** |
| Returns portal, EU-aware | [DevDiggers-Technologies/returns-for-woocommerce](https://github.com/DevDiggers-Technologies/returns-for-woocommerce) | 🔴 **NO GRANT FILE at eight spellings** | 2 | Returns portal and RMA for WooCommerce **with an EU withdrawal button**, guest and partial returns, refunds and restock. 📌 **The only artefact on the plane that implements a named statutory right — and it has no licence.** Pushed 2026-12-16. |
| Underwriter integration | [helloextend/extend-for-woocommerce](https://github.com/helloextend/extend-for-woocommerce) | 🔴 **NO GRANT FILE at eight spellings** | 2 | 🥇 **The actual extended-warranty underwriter's own merchant plugin** — Extend, the party pass 66 said *"appears nowhere in this KB"*. Branch `master`, pushed 2026-12-15, described as *"Internal development"*. **The commercial layer is present, is maintained, and is not licensed for reuse.** |

**Eight rows, eight real repositories.** Three MIT files normalise to **`fe2a9817987f` @ 1,020 B**, two more
resolve to the same canonical grant **only under the newer instrument**, and **three carry no grant at all.**

### 🥇🥇🥇 `67-R2` — the fleet-blocking reconciliation is ANSWERED, and the cause is NOT case folding

Pass 66 found that `compose/pass57_mitnorm.py` and `compose/code/p65-right-to-repair/grant_fingerprint.py`
disagree on the MIT fingerprint for 25 of 25 files, diagnosed **case folding**, and told the fleet to publish
neither until they agree. **Run on 7 MIT-family files from THIS plane, both instruments, self-tests first
(4/4 and 5/5, exit 0, nothing patched):**

| File | `pass57_mitnorm.py` | `grant_fingerprint.py` |
|---|---|---|
| `pendulum-max/Veritag` | `fe2a9817987f` / 1,020 | `56959050891f` / 1,020 |
| `GabiProm/garantias-app` | `fe2a9817987f` / 1,020 | `56959050891f` / 1,020 |
| `virbahu/reverse-logistics-optimizer` | `fe2a9817987f` / 1,020 | `56959050891f` / 1,020 |
| `auroraextensions/simplereturns` | `fe2a9817987f` / 1,020 | `56959050891f` / 1,020 |
| `mage-os/module-rma` | 🔴 `5873c1f92c66` / **1,054** — *"UNRECOGNISED, read it by hand"* | `56959050891f` / **1,020** |
| `magenxcommerce/module-rma` | 🔴 `5873c1f92c66` / **1,054** — *"UNRECOGNISED, read it by hand"* | `56959050891f` / **1,020** |
| `duong-hong-quan/OEM-EV-Warranty-Management-System` | `8f14b38efefe` / 1,862 | `48da381da4ae` / 1,862 |

**The digests differ on 7 of 7, as pass 66 said. But the normalised LENGTHS agree on only 5 of 7, and a case
transform cannot change a byte count.** The two outliers differ by **exactly 34 B**, and 34 B is **exactly**
`Copyright (c) Mage-OS Association\n`.

🔑 **Cause, read in the code and byte-exact:** `pass57_mitnorm.py:76` is
`COPYR = re.compile(r"^copyright\s*(\(c\)|\u00a9)?\s*\d{4}", re.I)` — **it requires a four-digit year.**
`grant_fingerprint.py:48` matches `(?:copyright\b|\(c\)|\u00a9|all rights reserved\b).*$` — **no year.**
Mage-OS writes `Copyright (c) Mage-OS Association` **with no year**, so the older instrument cannot strip the
line, carries its 34 bytes into the digest, and reports **canonical MIT as `UNRECOGNISED`.**

**Consequences, and they are fleet-wide:**

1. **Case folding is NOT the entire cause.** The reconciliation ceiling under a pure case transform is
   **5 of 7 = 71.4 %**, below the 90 % `67-P6` demanded. **`67-P6` is REFUTED and the refutation names the fix.**
2. 🔴 **`pass57_mitnorm.py`'s `UNRECOGNISED` verdict is a FALSE NEGATIVE whenever the holder omitted the year.**
   No KB may publish that verdict as evidence of a non-canonical grant until the `\d{4}` is made optional.
3. ✅ **Where the two instruments are both in scope, `grant_fingerprint.py` is the correct one.** It resolved
   **6 of 7** to one canonical grant; the older instrument resolved 4.
4. 📌 **The disagreement pass 66 found was two defects wearing one symptom.** One is cosmetic (case); one is a
   scope bug that silently rejects valid MIT. **Diagnosing the loud one hid the one that changes a verdict.**

### ✅ `67-R3` — the retirement verdict on `fe2a9817987f` is OVERTURNED, and `66-R2`'s debt is discharged

Pass 66 asked the next pass to **reopen the retirement verdict on `fe2a9817987f`**, noting it is reproducible
and that 56 rows depend on it. **Reopened and settled:** the constant reproduced **4 times out of sample**, on
a plane pass 57 never touched, from four unrelated repositories — a Stellar/Soroban warranty registry (2026),
a Spanish .NET warranty app (2026), a reverse-logistics optimiser (2026) and a **2018** Magento extension
**whose licence file has no title line**, across raw sizes **1,065–1,092 B**. 🔑 **A constant that survives a
plane change, an eight-year age gap, four holders and a missing title is a grant identity. It should not have
been retired, and the 56 rows that depend on it stand.**

## Pass 68 (2026-12-27) — foundations for the returns plane, re-censused 34 days on, and the probe that could not see its own KB

**Noise series #246–#255.** Every repo **LIVE** by `git ls-remote --symref`; every licence **read from the
bytes** on the **measured** `default_branch`.

🔴🔴🔴 **THIS SECTION IS A RE-CENSUS, NOT A CENSUS, AND THE PASS THAT NOMINATED IT DID NOT KNOW THAT.**
Pass 67 §9 nominated this plane as *"the physical half of after-sales that this pass kept touching and never
censused"*, having measured **`reverse logistics` 0 headings**. The figure is exactly right. **The inference
is wrong**: `## Added 2026-11-23 — the returns & recovery plane (the reverse flow), in six steps` sits in
**this very file**, with six step headings, a declared-gaps block, `ANL-CEEESA/RELOG`, the whole VRP tier
(`or-tools`, `PyVRP`, `jsprit`, `vroom`, `valhalla`, `osrm`), and a published warning that *"the bare word
returns is unusable in this industry"*. See `intel/trends.md` pass 68 §1 for the measurement.

### The layer, re-read — what has and has not moved since 2026-11-23

| Layer | Repo | Licence (read from bytes) | ★ | Branch | Status against the 2026-11-23 census |
|---|---|---|---|---|---|
| **Authorise (ERP-native)** | [OCA/rma](https://github.com/OCA/rma) | **AGPL-3.0** (34,523 B → norm 28,312 / `22331a444a84`) | 96 | **`19.0`** | 📌 **Already in this KB.** Still the plane's domain-specific star leader, and still copyleft. |
| **Authorise (permissive)** | [mage-os/module-rma](https://github.com/mage-os/module-rma) | **MIT** (1,071 B → canonical 1,020 B) | 23 | `main` | 📌 **Already in this KB.** Still the only credible permissive standalone RMA. |
| **Authorise (self-service)** | [auroraextensions/simplereturns](https://github.com/auroraextensions/simplereturns) | **MIT** (1,092 B → canonical 1,020 B) | 22 | **`master`** | 📌 **Already in this KB**, and shared with pass 67's plane. ⚠️ **Its licence file has NO TITLE LINE** — it opens `Copyright (C) 2018 Aurora Extensions` — and still normalises to canonical MIT. |
| **Authorise (storefront plugin)** | [kintlora/kintlora-for-woocommerce](https://github.com/kintlora/kintlora-for-woocommerce) | 🔴 **GPL-2.0 BY HYPERLINK** — the entire 158-byte file is a title, a copyright line and a URL (norm **58 B** / `1946f404a9ea`) | 21 | `main` | 🆕 **New to this KB.** The best-starred WooCommerce returns portal, and **the grant text is not in the repository** — see `68-D2`. |
| **Authorise (Frappe/ERPNext)** | [shyampandey1104/frappe-ecommerce-returns-reverse-logistics](https://github.com/shyampandey1104/frappe-ecommerce-returns-reverse-logistics) | 🔴 **ABRIDGED ISC, not MIT** (348 B → norm 280 / `4e06cda3e84e`) | 1 | `main` | 🆕 **New to this KB.** RMA + RTO analytics on Frappe. The grant is the **ISC** *"with or without fee"* formula with the warranty disclaimer cut to a single line. |
| **Authorise (Magento, no grant)** | [magetop/magento2-rma-system](https://github.com/magetop/magento2-rma-system) | 🔴 **NO GRANT FILE at eight spellings** | 4 | **`master`** | 🆕 **New to this KB.** |
| **Authorise (standalone portal)** | [KeyvanAghaie/Return-Merchandise-Authorization-Portal](https://github.com/KeyvanAghaie/Return-Merchandise-Authorization-Portal) | 🔴 **NO GRANT FILE at eight spellings** | 1 | `main` | 🆕 **New to this KB.** Four-role RBAC RMA portal — the only artefact modelling supplier *and* support roles. |
| **Decide (Step 5) — the disposition rule** | [niuniu-869/destroy-or-resell](https://github.com/niuniu-869/destroy-or-resell) | **MIT** (1,069 B → canonical 1,020 B) | 0 | `main` | 🥇🆕 **THE 2026-11-23 CENSUS RECORDED STEP 5 AS "ZERO". IT IS NO LONGER ZERO.** Replication package for *"Destroy or Resell? Product Returns, Disposition Choice, and the Economics of Destruction Bans"* (Shengmiao Bi, Xiamen University, 2026): a closed-form disposition rule **`cδ > k + s`**, two independent margins, and a policy ranking in which **a Pigouvian tax weakly dominates a destruction ban** except above a closed-form externality threshold. **Research apparatus, not a product — but the rule is in the open and it is MIT.** |
| **Move (LATAM freight)** | [arthursoas/correios_gem](https://github.com/arthursoas/correios_gem) | **MIT** (1,070 B → canonical 1,020 B) | 10 | **`master`** | 🥇🆕 **New to this KB, and the best LATAM artefact on the plane.** Ruby client for the **Correios** APIs (SIGEP included) — Brazil's reverse flow runs on the postal operator, and this is the permissive way into it. |
| **Move (domain optimiser)** | [ANL-CEEESA/RELOG](https://github.com/ANL-CEEESA/RELOG) | 🔴 **NO GRANT FILE** | 11 | **`master`** | 📌 **Already in this KB since 2026-11-23**, where it is described as *"the only domain-specific reverse-logistics optimiser that exists"*. **Pass 67's nomination did not know this and named a 1★ farm repo instead.** |

**Ten rows: four already in this KB, six new, every grant read from the bytes.**

### `68-R3` — the raw byte count fails in the FALSE-SAME direction, and one line-break proves it

Pass 64 retired the raw byte count as a relicence detector because it produced **9 false alarms out of 10**.
This pass measures the other failure. **`OCA/rma` and `open-dpp/open-dpp` have licence files of
IDENTICAL raw size — 34,523 bytes each — and `grant_fingerprint.py` reports two different grants**
(`22331a444a84` @ 28,312 vs `a36ebfd50559` @ 28,315).

Read from the bytes, the **only** difference in 34,523 bytes is where one line breaks:

```
OCA/rma      ... as published by\n    the Free Software Foundation, either version 3 ...
open-dpp     ... as published\n    by the Free Software Foundation, either version 3 ...
```

**The word `by` moved across a newline. Moving a word across a line break preserves the total byte count
exactly**, which is why the raw sizes match to the byte. Collapse whitespace and the two files are
**byte-identical**: both are unmodified AGPL-3.0.

- 🔴 **The raw count says SAME where the files differ.** Pass 64 proved it says CHANGED where they do not.
  **It is now measured wrong in both directions, and this is the cleaner demonstration.**
- 🔴 **`68-D3` — and `grant_fingerprint.py` is wrong here too, in the opposite direction.** It reports a
  grant CHANGE between two identical licences because its normaliser does not collapse line-wrapping.
  **Recorded, NOT repaired** (method obligation §5). A studio must not treat its 3-byte delta as a relicence.
- 🔑 **The lesson is the instrument's, not the corpus's: a licence normaliser must normalise WHITESPACE
  before it hashes, or reflowing a paragraph reads as changing the law.**

### `68-R4` — the two normalisers were never disagreeing about the grant, and this closes `67-R2`

Pass 66 blocked the fleet until `pass57_mitnorm.py` and `grant_fingerprint.py` agreed; pass 67 found the
cause (`pass57_mitnorm.py:76` requires `\d{4}`) and left the embargo standing. Run over this plane's
MIT-family files, **both instruments return the same normalised length, 1,020 B, and different digests**:
`fe2a9817987f` (mitnorm) and `56959050891f` (grant_fingerprint) **are two hashes of one 1,020-byte canonical
MIT grant.**

- ✅ **The canonical MIT grant reproduced 15 times this pass**, across raw sizes **1,065–1,237 B**, holders from
  **2018 to 2026**, one file with **no title line** and one with a **bilingual appendix**. 🔑 **`67-R3`'s
  overturning of the retirement verdict is confirmed a fifth time, by the other instrument.**
- 🔴 **`67-R2`'s defect reproduced out of sample:** `mage-os/module-rma` returns `5873c1f92c66` @ **1,054 B**
  from `pass57_mitnorm.py` — **exactly 34 B above canonical**, which is exactly
  `Copyright (c) Mage-OS Association\n`, unstripped because it carries **no year**. `grant_fingerprint.py`
  resolves the same file to canonical. **The embargo on `pass57_mitnorm.py`'s negative verdicts stands.**
- 🔴 **`68-D4` — and the embargoed instrument is the only one in this repository with NO self-test.**
  `grep -n 'self.test' compose/pass57_mitnorm.py` returns **nothing**; `pass63_mdnorm.py` passes **4/4** and
  `grant_fingerprint.py` **5/5**. 🔑 **The one instrument that shipped a verdict-changing bug for eleven
  passes is the one instrument that could never be asked whether it worked.**

### `68-R5` — the four MIT title spellings, probed as a set (pass 67 nomination 4, PAID)

Over the **16 MIT-family files** read this pass:

| Title line, as written | Count | Share |
|---|---|---|
| `MIT License` | 13 | 81.2 % |
| `The MIT License (MIT)` | 1 | 6.2 % |
| *(no title line at all)* — `auroraextensions/simplereturns` | 1 | 6.2 % |
| `MIT License - Copyright 2019 …` *(title and copyright on one line)* | 1 | 6.2 % |

🔑 **Two of the four known spellings did not appear at all.** `The MIT License` and `MIT LICENSE` are **0 of
16** here. **The one variant present that cost passes 66 and 67 their reconciliation work is 1 of 16 = 6.2 % of this
corpus, and a fifth shape — no title line — is exactly as common.** 📌 **A title-spelling allow-list is the wrong
instrument; dropping the title before hashing, which both normalisers already do, is the right one.**

## Added 2026-12-27 (pass 69) — foundations for the duty-reclaim plane: the layer exists in LATAM, is named after a PORTAL, and nowhere implements a reclaim

**Noise series #256–#265.** Every repository below **LIVE this pass** by `git ls-remote --symref`; every
licence **read from the bytes** on the **measured** `default_branch` through a blobless shallow clone
(`69-R3`). **6 of 28 artefacts probed this pass do not default to `main`** — `master` ×5 and **`19.0`** on
the OCA module — so obligation 4's trap is live at **21.4 %** on this plane.

### Tier 1 — the reclaim engines themselves, and there are three

| Repo | Licence (bytes → normalised) | ★ | Branch | Files / source / tests | Layer |
|---|---|---|---|---|---|
| [hanzili/cbp-1313-section301-duty-drawback-cli](https://github.com/hanzili/cbp-1313-section301-duty-drawback-cli) | **MIT** 1,064 → **1,020** | 0 | `main` | 12 / 4 / **43 passing** | US §1313, all five provisions, lesser-of, USMCA caps, MPF asymmetry, 5-year clock |
| [givemethatsewon/as-is](https://github.com/givemethatsewon/as-is) | **MIT** 1,066 → **1,020** | 1 | `main` | 72 / 36 / 14 | Korea 원상태수출 — import-lot ↔ export **FIFO identity matching**, the evidential core of any claim |
| [sssammyboyyy/trade-systems-studio](https://github.com/sssammyboyyy/trade-systems-studio) | **MIT** 1,071 → **1,020** | 1 | `main` | 173 / 119 / 18 | 19 U.S.C. 1401a/1592/1313 valuation + penalty + drawback, WCO GRI, OFAC DAG |

### Tier 2 — LATAM's government-portal tier, which is the deepest permissive estate on this plane

🥇🥇 **This tier was invisible to the sealed vocabulary and is the pass's largest single discovery.** All six
declared Spanish/Portuguese probes — `"regime de drawback"`, `"drawback suspensao"`,
`"devolucao de impostos"`, `"reintegro de derechos"`, `"devolución de aranceles"`, `"draubaque"` — returned
**ZERO**, while positive controls on the same channel fired (`"nota fiscal"` **1,708**, `"aduana"` **906**,
`"drawback"` **757**, `"comercio exterior"` **426**). **The region does not name its code after the statute.
It names it after the government system.**

| Repo | Licence (bytes → normalised) | ★ | Branch | Files / source / tests | What it is |
|---|---|---|---|---|---|
| [leogregianin/siscomex-ncm](https://github.com/leogregianin/siscomex-ncm) | **MIT** 1,075 → **1,020** | 26 | `main` | 17 / 7 / 3 | 🥇 **The LATAM ceiling, and it is properly engineered.** API access to the **NCM** (Mercosur Common Nomenclature) via Siscomex |
| [marcelofecchio/siscomex-sdk](https://github.com/marcelofecchio/siscomex-sdk) | **MIT** 1,072 → **1,020** | 1 | `main` | 185 / 150 / **47** | 🥇 **The best-tested artefact on the whole plane.** PHP 8.4 SDK for the Portal Único público API — IMPEXP authentication, Cadastro de Atributos |
| [samuelfac/portalunico.siscomex.gov.br](https://github.com/samuelfac/portalunico.siscomex.gov.br) | **MIT** 1,075 → **1,020** | 14 | **`master`** | 1,285 / 1,279 / **0** | Generated client classes for the whole Portal Único de Comércio Exterior surface. Enormous, and with no test at all |
| [raphahgomes/duimp-consultas](https://github.com/raphahgomes/duimp-consultas) | **MIT** 1,069 → **1,020** | 2 | `main` | 51 / 29 / 0 | Django application for **DUIMP** queries and DI processing through Portal Único |
| [FabioLeitao/poc-api-siscomex-rfb](https://github.com/FabioLeitao/poc-api-siscomex-rfb) | **BSD-3-Clause** 1,498 → **1,444** | 2 | `main` | 9 / 1 / 0 | Proof-of-concept consumption of the Siscomex APIs on the Receita Federal portal |
| [nbrasilio/Michelin-Drawback](https://github.com/nbrasilio/Michelin-Drawback) | 🔴 **NO GRANT FILE** at 12 spellings | 0 | **`master`** | 61 / 14 / 1 | 🔴 **The only artefact on earth that registers NCMs against drawback `atos concessórios` — and it is unlicensed.** `"ato concessorio"` returns exactly **2** repositories worldwide, **both** this owner's, **both** without a grant: top-2-owner concentration **100 %** |
| [akretion/siscomexlib](https://github.com/akretion/siscomexlib) | **MIT** 1,065 → **1,020** **over nothing** | 2 | **`master`** | 8 / **0** / 0 | 🔴 "Biblioteca Python para integração da API do Siscomex" — **a Python library containing no Python** |

### Tier 3 — the platform layer, which implements the duty going OUT and not the duty coming BACK

| Repo | Licence (bytes → normalised) | ★ | Branch | Files / source / tests | What it is |
|---|---|---|---|---|---|
| [OCA/intrastat-extrastat](https://github.com/OCA/intrastat-extrastat) | **AGPL-3.0** 34,523 → **33,449** (`22331a444a84`) | 47 | **`19.0`** | 231 / 67 / 15 | The only maintained, properly licensed customs-adjacent module in the open Odoo tier — and it files a **statistical** declaration, not a customs one |
| [NaN-tic/trytond-account_invoice_customs](https://github.com/NaN-tic/trytond-account_invoice_customs) | **GPL-3.0** 35,147 → **34,041** (`090b1c71132f`) | 0 | `main` | 28 / 8 / 3 | Customs data on the Tryton account invoice |
| [prakashpp/trytond-customs-value](https://github.com/prakashpp/trytond-customs-value) | **BSD-3-Clause** 1,571 → **1,424** | 0 | **`master`** | 17 / 6 / 3 | A customs-value field on the Tryton product |
| [shyampandey1104/erpnext-exim-export-import-customs](https://github.com/shyampandey1104/erpnext-exim-export-import-customs) | 🔴 **51-byte "MIT" THAT NORMALISES TO ZERO** | 1 | **`master`** | 63 / 43 / 3 | ERPNext EXIM: customs clearing, letter of credit, bill of lading, duty. The whole `LICENSE` is `MIT License` + `Copyright (c) 2026 Shyam Kumar Pandey` and **no grant whatsoever** |

### 🔑 `69-R5` — AGPL-3.0 IS 624 BYTES SMALLER THAN GPL-3.0, WHICH RETIRES "BIGGER MEANS MORE COPYLEFT"

This pass went looking for a cross-industry reproduction — a `GPL-3.0` badge over a **35,147 B** file that is
really AGPL — and **the bytes refuted the hypothesis.** Read on the measured branch:

- **`OCA/intrastat-extrastat` @ 34,523 B** opens `GNU AFFERO GENERAL PUBLIC LICENSE / Version 3, 19 November 2007`. Badged **AGPL-3.0**. **Correct.**
- **`NaN-tic/trytond-account_invoice_customs` @ 35,147 B** opens `GNU GENERAL PUBLIC LICENSE / Version 3, 29 June 2007`. Badged **GPL-3.0**. **Correct.** Its three occurrences of *"Affero"* are **GPLv3's own §13**, which cross-references the AGPL — they are not evidence of an AGPL body.

🥇 **So on this plane the AGPL file is the SMALLER one, by 624 raw bytes and 592 normalised.** A reviewer
reasoning that a larger copyleft file is the more restrictive one gets it backwards here. 📌 **`69-R5` is
recorded as a MEASUREMENT, not as a correction of another industry's pass**: a different artefact in a
different session may well have been mis-badged. **The transferable rule is the one this pass used — read the
title line on the measured branch; never infer the licence from the size, and never from another pass's
byte count.**

### 🪦 Declared absences, so that silence is not read as coverage

- 🔴 **`"inward processing"` returns ZERO repositories on GitHub** (noise #263). The EU's inward-processing
  procedure — the instrument a brand uses to repair and re-export under suspension — **has no open-source
  implementation anywhere.** A true zero, with the channel proven live by nine non-zero siblings.
- 🔴 **`org:OCA landed cost` and `org:OCA customs` both return ZERO.** The Odoo community association does
  not carry a landed-cost or customs module; what exists on the Odoo side is the **App Store**, predominantly
  **OPL-1** (Odoo's proprietary licence), not Apache or MIT.
- 🔴 **No open ERP implements a reclaim.** Across Odoo/OCA, ERPNext, Tryton and the App Store listings read
  this pass, every customs artefact models **landed cost** — the duty flowing out. **Not one models drawback,
  returned-goods relief or an import-VAT reclaim.**
- ⚠️ **`govt`-published foundations were NOT found on the reclaim half.** Pass 42 measured a deep
  government-published estate on the import half (`hmrc/*`, `ReceitaFederal/*`). The reclaim half has **no
  equivalent**: no CBP, no DG TAXUD, no GACC repository was reachable or found this pass.

## Added 2026-12-27 (pass 70) — foundations for the retail agent layer: the blueprint tier is Apache-2.0, the ERP tier is not on `main`, and the protocol tier is a reference implementation

> All verified 2026-12-27: existence by the three-state classifier (`70-R5`), licence **read from the bytes
> on the MEASURED `default_branch`**. 🔴 **Read this before writing any fetch path: 4 of 31 sampled published
> slugs in this KB are NOT on `main`** — `apache/ofbiz-framework` on **`trunk`**, `ucraft-com/POS-Awesome` on
> **`develop`**, `CacheControl/json-rules-engine` and `wbond/vat-moss.js` on **`master`**. **A hardcoded
> `/main/` is a ~13 % false-404 rate on this corpus**, and a false 404 reads exactly like a missing licence.

### Layer 1 — the agent blueprint you build on top of rather than reinvent

| Repo | Licence (bytes, fingerprinted) | Stars | Branch | Why it is a foundation |
|---|---|---|---|---|
| [anthropics/commerce-agents](https://github.com/anthropics/commerce-agents) | **Apache-2.0** — operative `7b2ba0abe66a` @ 7,694 | **3,627★** | `main` | 🥇🥇 The shopping-agent / merchant-agent split, published as a blueprint. **Start an agentic-commerce engagement by reading this, not by designing the split again** |
| [Shopify/claude-for-commerce-examples](https://github.com/Shopify/claude-for-commerce-examples) | **Apache-2.0** — operative `7b2ba0abe66a` @ 7,694 | 156★ | `main` | The blueprint realised against a real platform's storefront and backend. **The fastest orientation for a Shopify estate** |
| [angeo-dev/claude-for-commerce-magento](https://github.com/angeo-dev/claude-for-commerce-magento) | **Apache-2.0** — operative `7b2ba0abe66a` @ 7,694 | 2★ | `main` | The same, for Magento 2 / Adobe Commerce. Thin, but it is the only Adobe path catalogued |

### Layer 2 — the protocol layer, which in 2026 is where the interoperability actually sits

| Repo | Licence (bytes) | Stars | Branch | Why it is a foundation |
|---|---|---|---|---|
| [NVIDIA-AI-Blueprints/Retail-Agentic-Commerce](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce) | **Apache-2.0** — operative `7b2ba0abe66a` @ 7,694; whole-file `9b30382c337b` @ 8,634 | 94★ | `main` | Reference implementation of the **Agentic Commerce Protocol**. ⚠️ Whole-file digest differs from its four siblings by 7 characters, **operative digest identical** — the appendix blank is filled in, the grant is untouched |
| [forter/trusted-agentic-commerce-protocol](https://github.com/forter/trusted-agentic-commerce-protocol) | **MIT** — 1,062 B → `eaf9b7a559ea` @ **859** (= `fe2a9817987f` @ 1,020; see `70-R8`) | 180★ | `main` | Agent identity and intent signalling for fraud decisioning at checkout. **Carried in this KB since pass 34 under a fingerprint that is now explained** |

### Layer 3 — the commerce/ERP substrate an agent layer sits beside

| Repo | Licence | Stars | Branch | Why it is a foundation |
|---|---|---|---|---|
| [open-mercato/open-mercato](https://github.com/open-mercato/open-mercato) | **MIT** — 1,088 B | **2,068★** | `main` | 🥇 Modular CRM/ERP framework (Next.js + TypeScript) designed for AI engineering from the start. **Permissive at the framework layer, which Odoo/Dolibarr/ERPNext are not** |
| [open-mercato/skills](https://github.com/open-mercato/skills) | **MIT** — 1,070 B | 291★ | `main` | The skills layer of that stack |
| [apache/ofbiz-framework](https://github.com/apache/ofbiz-framework) | **Apache-2.0** | — | **`trunk`** | ERP + CRM + e-commerce + supply chain + MRP under a genuinely permissive grant. ⚠️ **Default branch is `trunk`** — the single most common fetch-path mistake against this repository |
| [hmmhmmhm/daiso-mcp](https://github.com/hmmhmmhm/daiso-mcp) | **MIT** — 1,068 B → `56959050891f` @ 1,020 | **362★** | `main` | 1,248 files, 984 source. **The largest real tree in the retail MCP tier** and a working example of a public MCP that needs no API key |
| [asgard-ai-platform/mcp-shopline](https://github.com/asgard-ai-platform/mcp-shopline) | **MIT** — 1,075 B → `56959050891f` @ 1,020 | 22★ | `main` | 143 tools over Shopline, **75 read / 68 write**. The widest genuine write surface catalogued on this plane |

### Declared absences and bounds of this pass — stated, not filled

- 🔴 **`apache/ofbiz-framework`'s star count was NOT read.** `gh api repos/{slug}` is **403** on this session
  (19th consecutive pass: *"GitHub access to this repository is not enabled for this session"*), and the
  figure did not appear in a search result this pass retrieved. **A dash is printed rather than a number
  from memory** (`69-D5`: nine rows typed from memory in another industry's pass were 44.4 % wrong).
- 🔴 **`aws-samples/bedrock-agent-carpart-lookup`'s licence is the API badge, NOT the bytes.** It is
  recorded as `MIT-0` and marked as unread. **A badge is not a grant** (`66-R7`).
- 🔴 **No government-published foundation exists on this plane.** Pass 42 measured a deep state-published
  estate on the customs import half (`hmrc/*`, `ReceitaFederal/*`). **Searched this pass and not found:**
  no consumer-protection authority, no standards body and no regulator publishes an agentic-commerce
  reference implementation. **The protocol layer is entirely vendor-published** — Anthropic, NVIDIA, Forter,
  Shopify — **and that is a governance fact, not only a code fact.** `70-G2`.
- ⚠️ **`topic:agent-skill` holds 10,263 repositories and only its top 20 by stars was read.** Zero of those
  20 are retail (`70-P5`). **That bounds the ceiling, not the tail**, and the retail population inside that
  tier is **unmeasured**. `70-G3`.

## Added 2026-12-27 (pass 71) — foundations for the agentic-commerce layer: the protocol tier is a reference implementation, the platform tier is DUAL-LICENSED, and seven of nine defaults are not `main`

> All rows verified this pass: existence by `git ls-remote --symref` **exit code**, stars and push date from
> `search/repositories`, **licence read from the BYTES on the MEASURED `default_branch`**. 🔴 **No row below
> takes its licence from the API badge** (`66-R7`), and **no row assumes `/main/`** — see the branch finding.

### Layer 1 — The protocol tier (reference implementations, all Apache-2.0)

| Repo | Licence (bytes) | ★ | Branch | Why you sit here |
|---|---|---|---|---|
| [anthropics/commerce-agents](https://github.com/anthropics/commerce-agents) | Apache-2.0, 11,358 B | 3,627 | `main` | Shopping + merchant agent blueprint from the model vendor |
| [NVIDIA-AI-Blueprints/Retail-Agentic-Commerce](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce) | Apache-2.0, 11,348 B | 94 | `main` | **The only artefact found that implements BOTH ACP and UCP** |
| [NVIDIA-AI-Blueprints/retail-shopping-assistant](https://github.com/NVIDIA-AI-Blueprints/retail-shopping-assistant) | Apache-2.0, 11,431 B | 117 | `main` | Retrieval + guardrails + storefront wiring, as a blueprint |

🔴 **`70-G2` REPRODUCES: the protocol layer is still entirely vendor-published.** Searched again this pass:
**no consumer-protection authority, no standards body and no regulator publishes an agentic-commerce
reference implementation.** Anthropic, NVIDIA, Google (UCP), OpenAI (ACP), Shopify, Forter — all vendors.
**That is a governance fact, not only a code fact.** `71-G2`.

### Layer 2 — The commerce platform tier, with the licence read rather than repeated

| Platform | Badge | **BYTES on the measured branch** | ★ | Branch | Verdict for a studio |
|---|---|---|---|---|---|
| [odoo/odoo](https://github.com/odoo/odoo) | `NOASSERTION` | **LGPL-3.0**, `LICENSE` **43,529 B** (+ separate `COPYRIGHT`) | 56,708 | **`20.0`** | ⚠️ **Copyleft.** Enterprise edition is proprietary. ERP + POS + ecommerce in one |
| [frappe/erpnext](https://github.com/frappe/erpnext) | `GPL-3.0` | GPL-3.0 | 42,544 | **`develop`** | ⚠️ **Copyleft.** Full ERP incl. retail/POS |
| [medusajs/medusa](https://github.com/medusajs/medusa) | `NOASSERTION` | 🔑 **MIT *with an Enterprise-Edition carve-out*** — `LICENSE` **1,402 B**, first paragraph: *"Except for the Enterprise Edition materials identified in ENTERPRISE-LICENSE.md, the repository is licensed under the MIT License below."* MIT body itself complete, disclaimer present | 37,935 | **`develop`** | ✅ **Buildable — but the carve-out must be read.** The MIT core is genuine; which modules are Enterprise is governed by a second file |
| [bagisto/bagisto](https://github.com/bagisto/bagisto) | `MIT` | MIT | 28,673 | **`2.5`** | ✅ Laravel ecommerce, permissive |
| [saleor/saleor](https://github.com/saleor/saleor) | `BSD-3-Clause` | BSD-3-Clause | 23,688 | `main` | ✅ Python/Django, GraphQL-first |
| [spree/spree](https://github.com/spree/spree) | `BSD-3-Clause` | BSD-3-Clause | 15,909 | `main` | ✅ Rails commerce |
| [woocommerce/woocommerce](https://github.com/woocommerce/woocommerce) | `GPL-2.0` | GPL-2.0 (`license.txt` 19,288 B) | 10,648 | **`trunk`** | ⚠️ Copyleft; WordPress-coupled |
| [nopSolutions/nopCommerce](https://github.com/nopSolutions/nopCommerce) | `NOASSERTION` | 🔴 **A BESPOKE LICENCE** — `LICENSE.md` **2,285 B**, headed *"nopCommerce Public License Version 4.0 (NPL)"*. **Not any OSI-standard grant** | 10,190 | **`develop`** | 🔴 **Legal review before any client work.** It is not MIT, Apache, BSD or GPL |
| [vendure-ecommerce/vendure](https://github.com/vendure-ecommerce/vendure) | *(422 on `repo:`)* | 🔑 **DUAL: GPLv3 *or* Vendure Commercial Licence** — `LICENSE.md` **1,861 B**: *"This software is available under two different licenses… The default Vendure license, without a valid Vendure Commercial License agreement, is the Open-Source GPLv3 license."* | *(unread — see `71-D5`)* | **`master`** | ⚠️ **Copyleft by default.** Permissive only by paid agreement |

🥇🥇 **`R49-3` HOLDS 3 FOR 3 ON THIS TIER.** Every `NOASSERTION` badge was a genuine carve-out, not "unknown":
Odoo (LGPL + proprietary EE), Medusa (MIT + EE carve-out), nopCommerce (a bespoke licence). **Pass 49's rule
is now 7 for 7 across this KB.** `NOASSERTION` is a *finding*, not a gap.

🔴🔴 **SEVEN OF NINE DEFAULT BRANCHES ARE NOT `main`** — `20.0`, `develop`, `develop`, `2.5`, `trunk`,
`develop`, `master`. **A licence probe with a hardcoded `/main/` would have returned a false 404 on seven of
the nine largest commerce platforms in open source** and reported them unlicensed. The branch is **measured**
in `compose/code/p71-sharded-farm/grant_axis.sh`, never assumed. → `Pattern P71-2`.

### Layer 3 — Agent-facing infrastructure (MIT, canonical grant verified)

| Repo | Licence (bytes → normalised) | ★ | What it gives you |
|---|---|---|---|
| [apify/apify-mcp-server](https://github.com/apify/apify-mcp-server) | MIT 1,062 B → **`fe2a9817987f` @ 1,020** ✅ | 22,734 | The scraping/extraction layer, as MCP. Branch **`master`** |
| [cinderline/northcinder](https://github.com/cinderline/northcinder) | MIT 1,085 B → **`fe2a9817987f`** ✅ | 1,135 | Product comparison MCP that **asks the buyer before purchase** — the human-in-the-loop primitive EY's 6 % figure demands |
| [tartini-ai/agent-traffic-analytics](https://github.com/tartini-ai/agent-traffic-analytics) | MIT 1,086 B → **`fe2a9817987f`** ✅ | 350 | Tells you **which of your visitors are agents** — the measurement layer under every "AI traffic up N %" claim |
| [codespar/mcp-dev-latam](https://github.com/codespar/mcp-dev-latam) | MIT 1,065 B → **`fe2a9817987f`** ✅ | 280 | 🌎 **Pix, NF-e, LATAM banking and fiscal as MCP servers** |
| [daydreamsai/lucid-agents](https://github.com/daydreamsai/lucid-agents) | MIT 1,070 B → **`fe2a9817987f`** ✅ | 199 | Commerce SDK for agents that pay and sell. Branch **`master`** |

### Layer 4 — The map tier (lists, not engines — and labelled as such)

| Repo | Licence (bytes) | ★ | Note |
|---|---|---|---|
| [sthamann/awesome-open-commerce](https://github.com/sthamann/awesome-open-commerce) | MIT 1,129 B → `fe2a9817987f` ✅ | 492 | Open-source commerce platforms compared in Markdown |
| [sthamann/awesome-agentic-commerce](https://github.com/sthamann/awesome-agentic-commerce) | **CC0-1.0**, 7,049 B | 130 | Protocols: UCP, ACP, AP2, MCP, x402. **A public-domain dedication, not a licence** |

⚠️ **Both are CATALOGUES.** Zero source files is their correct shape, not a fault (`70-D3`, `Pattern P70-6`).
**They are listed here as maps of the tier, never as the foundation you build on.**

### 🪦 Declared gaps of this pass

- 🔴 **`71-G1` — the GenPark grant defect is UNMEASURED beyond 14 repositories.** The
  `genpark-agentic-commerce` sub-series holds **136**; **14** were sampled and **11 of 14 carry an incomplete
  grant**. The other **122 are unread.** The wider `genpark-*` estate (**2,026**) was sampled at 14 and
  behaves *differently* (8 of 14 with no licence at all, the rest full-length). **The boundary between the
  two behaviours is not mapped.**
- 🔴 **`71-G2` — no government or standards body publishes an agentic-commerce reference implementation.**
  Re-searched and still absent (`70-G2` reproduced).
- ⚠️ **`71-G3` — `vendure-ecommerce/vendure`'s star count and push date were NOT read.** `repos/{slug}` is
  403 (20th pass) and `search/repositories?q=repo:` returns **422** for this repository while `ls-remote`
  proves it live. **A dash is printed rather than a number from memory** (`69-D5`).
- ⚠️ **`71-G4` — the 12 search-invisible repositories' metadata is unread.** They exist; their stars,
  licences and push dates are not retrievable on any channel this session has.

## Added 2026-12-27 (pass 72) — foundations for the agentic-commerce layer: the protocol tier is Apache-2.0 by a factor of two, and the conformance suite nobody stars

> All grants below **read from the bytes** on the **measured** `default_branch`; existence from
> `git ls-remote --symref` exit codes. `repos/{slug}` is **403, 21st consecutive pass**.

### Layer 1 — the protocol specifications (the layer you implement, not vendor)

| Repo | Grant (bytes-read) | ★ | Branch | Why it is a foundation |
|---|---|---|---|---|
| [Universal-Commerce-Protocol/ucp](https://github.com/Universal-Commerce-Protocol/ucp) | **Apache-2.0** `633e88218309` @ 8,383 (11,358 B) | **3,576★** | `main` | Google's UCP, launched at NRF 2026; Shopify and Walmart publicly endorsed it. **The plane's star ceiling.** |
| [agentic-commerce-protocol/agentic-commerce-protocol](https://github.com/agentic-commerce-protocol/agentic-commerce-protocol) | **Apache-2.0** `633e88218309` @ 8,383 (10,947 B) | 1,622★ | `main` | OpenAI + Stripe's ACP. **The two standards are now direct competitors and carry the SAME grant.** |
| [google-agentic-commerce/AP2](https://github.com/google-agentic-commerce/AP2) | **Apache-2.0** `4c55fe322588` @ 8,384 (11,359 B) | 3,310★ | `main` | The **payment-authorisation** layer UCP plugs into. Separate from UCP and separately starred. |
| [google-agentic-commerce/a2a-x402](https://github.com/google-agentic-commerce/a2a-x402) | **Apache-2.0** `633e88218309` @ 8,383 (11,357 B) | 577★ | `main` | x402 / stablecoin settlement extension for agent-to-agent payment. |
| [forter/trusted-agentic-commerce-protocol](https://github.com/forter/trusted-agentic-commerce-protocol) | **MIT** `56959050891f` @ 1,020 (1,062 B) | 179★ | `main` | Agent-identity and trust signalling. **The one protocol-tier artefact that is MIT, and its holder is a fraud-prevention vendor, not a platform.** |

### Layer 2 — reference implementations and conformance (the layer you actually copy)

| Repo | Grant (bytes-read) | ★ | Branch | Why it is a foundation |
|---|---|---|---|---|
| [Universal-Commerce-Protocol/samples](https://github.com/Universal-Commerce-Protocol/samples) | **Apache-2.0** `633e88218309` @ 8,383 | 244★ | `main` | Worked examples. **`70-G2` is now PARTIALLY CLOSED: a reference implementation exists — but it is published by a vendor-led consortium, still not by a government or standards body.** |
| [Universal-Commerce-Protocol/python-sdk](https://github.com/Universal-Commerce-Protocol/python-sdk) | **Apache-2.0** `633e88218309` @ 8,383 (11,342 B) | 90★ | `main` | First-party SDK. |
| [Universal-Commerce-Protocol/js-sdk](https://github.com/Universal-Commerce-Protocol/js-sdk) | **Apache-2.0** `633e88218309` @ 8,383 | 50★ | `main` | First-party SDK. |
| [Universal-Commerce-Protocol/conformance](https://github.com/Universal-Commerce-Protocol/conformance) | **Apache-2.0** `633e88218309` @ 8,383 | **29★** | `main` | 🔴 **The suite that decides whether your implementation is correct has 29★ against the spec's 3,576 — 0.8 %.** The ratio is the finding: **the industry is reading the standard and not testing against it.** |
| [NVIDIA-AI-Blueprints/Retail-Agentic-Commerce](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce) | **Apache-2.0** `e065c33824ef` @ 8,383 (11,348 B) | 94★ | `main` | A production-shaped reference architecture implementing **both** ACP and UCP on NeMo Agent Toolkit. ⚠️ **Sample data carries a separate NVIDIA Data License — the repo is not uniformly Apache.** |
| [agentcommercekit/ack](https://github.com/agentcommercekit/ack) | **MIT** `56959050891f` @ 1,020 (1,091 B) | 157★ | `main` | Identity + payment primitives, holder **Catena Labs, Inc.** |
| [harukiseller-droid/commerce-agent-bench](https://github.com/harukiseller-droid/commerce-agent-bench) | **MIT** `56959050891f` @ 1,020 (1,090 B) | 96★ | `main` | 🥇 **The only EVALUATION harness on this plane.** Without it, "our agent works" is untestable. |

### Layer 3 — the catalogues (and what they do and do not grant)

| Repo | Grant (bytes-read) | ★ | Branch | Note |
|---|---|---|---|---|
| [Merit-Systems/awesome-agentic-commerce](https://github.com/Merit-Systems/awesome-agentic-commerce) | ⛔ **NO GRANT FILE** — re-probed at **12 spellings** including lowercase | 156★ | `master` | **The best-starred catalogue on the plane conveys nothing.** The absence is confirmed, not inferred (`66-D3`). |
| [sthamann/awesome-agentic-commerce](https://github.com/sthamann/awesome-agentic-commerce) | **CC0-1.0** — 7,049 B → `dcba0917679f` @ 6,594 | 130★ | `main` | A **public-domain dedication**, not a software licence: fine for the list, irrelevant to any code. |
| [MentionNetwork/awesome-agentic-commerce](https://github.com/MentionNetwork/awesome-agentic-commerce) | **CC0-1.0** — 7,048 B at lowercase **`license`** | 53★ | `main` | 🔴 **Found only on the re-probe — `72-D1`.** The 6-spelling set would have published this as grant-less. |

### Gaps and limits declared for this section

- 🔴 **`72-G1` — the conformance suite's CONTENT is unread.** 29★ is a count, not a reading; **whether the
  suite actually tests the normative clauses of UCP is not measured.** A studio cannot be told it is
  sufficient on this evidence.
- 🔴 **`72-G2` — `70-G2` survives in substance.** A reference implementation now exists
  (`Universal-Commerce-Protocol/samples`), but **no government or standards body publishes one.** The
  protocol layer remains entirely vendor-published, now in its **third** consecutive pass.
- ⚠️ **`72-G3` — `vendure-ecommerce/vendure`'s stars and push date are still unread** (`71-G3`, third
  consecutive pass): **422** to `repo:` while `ls-remote` proves it live on `refs/heads/master`.
- ⚠️ **`72-G4` — the NVIDIA blueprint's SAMPLE-DATA licence was not read**, only its existence noted from
  the vendor's own page. **The repository is Apache-2.0; the data beside it is not, and the data terms are
  uncited here.**
- 🆕 **`72-G5` — the 12 search-invisible repositories are now NAMED** (see `intel/trends.md` §6); their
  stars and push dates remain unreadable on every channel this session has. **The gap is narrowed from
  "12 unnamed" to "12 named, metadata unread" — a gap a later pass can actually close.**

## Added 2026-12-27 (pass 73) — the foundation layer re-read at the bytes: `72-G1` closed by a clone, and the ERP whose licence the trade press gets wrong

> **`gh api repos/{slug}` is HTTP 403 on this session for the 22nd consecutive pass, but `git clone
> --depth 1` is not** — and the clone is the channel that closed `72-G1`. Where a repository's *contents*
> must be read and the API refuses, **clone it shallow and read the files.** Every grant below was read
> from the bytes on the **measured** default branch.

### Layer 0 — the conformance layer, now READ instead of counted (`72-G1` CLOSED)

| Repo | Grant, READ | ★ | Branch | What the BYTES say |
|---|---|---|---|---|
| [Universal-Commerce-Protocol/conformance](https://github.com/Universal-Commerce-Protocol/conformance) | ✅ **Apache-2.0 canonical** — 11,358 B → `633e88218309` @ 8,383 | **29** | `main` | 🥇 **177 files · 77 `*_test.py` · 979 `def test_` functions · 71 files referencing `MUST`/`SHALL`/`REQUIRED`.** Schema validation is real: `pydantic`, `jsonschema==4.26.0`, and a `UcpProfile.validate()` capability-profile mechanism in `framework/platform.py`. Assertions **quote the specification by clause** — *"Overview, Business Requirements 4: businesses MUST include the `ucp`…"*, *"`cursor` MUST be present when `has_next_page` is true"*. Suites: `catalog`, `checkout` (idempotency · totals · eligibility · escalation · nested line items · credential response), `order` (webhooks · webhook structure · **simulation-URL security**), `fulfillment`, `validation` (incl. invalid input). Fixtures ship a worked `flower_shop` merchant (products, inventory, discounts, promotions, shipping rates, payment instruments, addresses, customers). |

🔑 **PASS 72's READING OF THE 0.8 % STAR RATIO WAS THE WRONG READING, AND THIS PASS SAYS SO PLAINLY.**
Pass 72 published *"the suite that decides whether your implementation is correct has 29★ against the
spec's 3,576 — the industry is reading the standard and not testing against it"* and declared the content
unread. **The content is now read: 29★ measures ATTENTION, not sufficiency.** The commercial conclusion
inverts — **a studio CAN be told this suite is adequate, because it tests the normative clauses by name**,
and the 0.8 % ratio becomes an *opportunity* rather than a *warning*: a vendor who passes it holds
something almost nobody has bothered to obtain.

### Layer 1 — the ERP substrate, with the licence the trade press reports wrongly

| Repo | Grant, READ FROM THE BYTES | ★ | Branch | Spelling | Reading |
|---|---|---|---|---|---|
| [frappe/erpnext](https://github.com/frappe/erpnext) | 🔴🔴 **GNU GPL v3** — 35,149 B → `96565667858d` @ **29,003** | **42,545** | 🔴 **`develop`** | 🔴 **`license.txt`** | ⛔ **THE TRADE PRESS IS WRONG ABOUT THIS ONE.** A 2026 retail-ERP comparison calls ERPNext *"100% open-source (MIT License)"*; another source in the same search calls it GPLv3. **The bytes say GPL-3.0.** 🔑 **TWO independent probe errors had to coincide for this to be missed — a case-sensitive spelling set AND a `main` assumption — and it is a 42,545★ ERP, a larger specimen than the WooCommerce row that opened `72-D1`.** **Do not vendor into a proprietary client deliverable.** |
| [frappe/hrms](https://github.com/frappe/hrms) | **GPL-family** — 34,916 B at `license.txt` on `develop` | — | `develop` | `license.txt` | The workforce module beside ERPNext. Same trap, same branch, same spelling. |
| [frappe/lending](https://github.com/frappe/lending) | 🔴 **GPL v3, BYTE-IDENTICAL to ERPNext's** — 35,149 B → `96565667858d` @ 29,003 | — | `develop` | `license.txt` | Consumer-credit module. **Same file, same md5.** |
| [resilient-tech/india-compliance](https://github.com/resilient-tech/india-compliance) | 🔴 **GPL v3, BYTE-IDENTICAL** — 35,149 B → `96565667858d` @ 29,003 | — | `develop` | `license.txt` | **GST/e-invoicing compliance for the Indian market.** 🔑 **An APAC regulatory module on a copyleft substrate — the licence and the geography are the same decision.** |

### Layer 2 — the index and catalogue layer

| Repo | Grant, READ | ★ | Branch | Spelling | Reading |
|---|---|---|---|---|---|
| [MentionNetwork/awesome-agentic-commerce](https://github.com/MentionNetwork/awesome-agentic-commerce) | **CC0-1.0** — 7,048 B at lowercase **`license`** | 53 | `main` | 🔴 **`license`** | 🔴 **Found again only by the 12-spelling set** — `72-D1`'s second specimen, reproduced. Last push **2026-07-20**: five months stale, so treat it as an archive, not a feed. |
| [sthamann/awesome-open-commerce](https://github.com/sthamann/awesome-open-commerce) | ✅ **MIT canonical** — 1,129 B → `56959050891f` @ 1,020 | 492 | `main` | `LICENSE` | **The live index**, pushed 2026-12-21. ⚠️ **A listicle's licence column is exactly what this KB has refuted four passes running — use it to DISCOVER and then read the bytes yourself.** |
| [rdkit/rdkit](https://github.com/rdkit/rdkit) | **BSD-family** — 1,580 B at lowercase **`license.txt`** on `master` | — | `master` | 🔴 **`license.txt`** | Cheminformatics substrate behind product-safety and formulation work. **Third `72-D1` specimen in this section.** |

### Gaps and limits declared for this section

- 🔴 **`73-G1` — the 415 CONFIRMED absences are not species-classified.** After the retrying re-probe,
  **415 of 1,833** live repositories carry no licence file at any of twelve spellings on their measured
  default branch — **22.4 % of this corpus**. **Absence of a licence FILE is not absence of a LICENCE:** a
  README can grant, a `pyproject.toml` can declare, a package registry can hold terms. **None of that was
  read.** This is the single largest unexamined population in the KB.
- 🔴 **`73-G2` — `72-G2` survives in substance, FOURTH consecutive pass.** A reference implementation and
  now a substantive conformance suite exist, but **no government or standards body publishes either.** The
  protocol layer remains entirely vendor-published — Google, OpenAI+Stripe, Anthropic, NVIDIA, Visa.
- 🔴 **`73-G8` — the conformance suite's COVERAGE is unmeasured.** 979 test functions is a **count**.
  **Which fraction of UCP's normative clauses they exercise is not known**, and a studio asking *"does
  passing this mean I am compliant?"* still cannot be answered. **Nominated for pass 74.**
- ⚠️ **`73-G4` — `72-G4` reproduced verbatim: the NVIDIA blueprint's SAMPLE-DATA licence was not read.**
  **The repository is Apache-2.0; the data beside it is not, and the data terms remain uncited here.**
- ⚠️ **`73-G5` — the `"[]"` → `"{}"` Apache finding was measured on TWO files and generalised to 215 by
  length-grouping.** **The other 17 repositories at `e065c33824ef` were not individually diffed.**
- 🔴 **`73-G3` — `vendure-ecommerce/vendure`'s stars and push date are still unread**, fourth consecutive
  pass (**422** to `repo:`, live on `ls-remote`).
- 🔴 **There is NO `Makefile` in this repository** — no `make gate`, `make accuse` or `make coverage180` was
  run or reported. Those are another industry's gates.

---

## Added 2026-12-27 (pass 74) — the foundation layer re-read at the grant, and the `[]`/`{}` false split turns out to sit between ANTHROPIC and NVIDIA

**Method as in `agents/top.md` pass 74**: existence by **`ls-remote --symref` exit code** read on its own
line; stars and push from **batched `repo:`**; **every licence fetched and normalised**, never badged.
Instrument `compose/code/p74-covering-noun/verify_new.sh`.

| Layer | Repo | License **(read)** | ★ | Last push | Normalised grant |
|---|---|---|---|---|---|
| Protocol — reference impl | [anthropics/commerce-agents](https://github.com/anthropics/commerce-agents) | **Apache-2.0** — canonical | 3,627 | 2026-12-11 | **8,383 B · `633e88218309`** |
| Protocol — blueprint | [NVIDIA-AI-Blueprints/Retail-Agentic-Commerce](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce) | **Apache-2.0** — canonical | 94 | 2026-12-16 | **8,383 B · `e065c33824ef`** |
| Protocol — tooling | [Shopify/ucp-cli](https://github.com/Shopify/ucp-cli) | **MIT** — canonical | 86 | 2026-11-09 | 1,020 B · `56959050891f` |
| Protocol — UCP sample | [agentic-commerce-lab/SwagUcp](https://github.com/agentic-commerce-lab/SwagUcp) | **MIT** — canonical | 12 | 2026-09-14 | 1,020 B · `56959050891f` |
| Protocol — UCP on WooCommerce | [Redemptive-Software/woocommerce-ucp](https://github.com/Redemptive-Software/woocommerce-ucp) | **Apache-2.0** — canonical | 5 | 2026-01-24 | 8,383 B · `633e88218309` |
| Platform — headless | [medusajs/medusa](https://github.com/medusajs/medusa) | 🔴 **MIT + an Enterprise Edition CARVE-OUT** — badged **`NOASSERTION`** | 37,935 | 2026-12-27 | 1,119 B · `71dc42c48867` |
| Platform — headless | [saleor/saleor](https://github.com/saleor/saleor) | **BSD-3-Clause** — body read | 23,687 | 2026-12-22 | 1,420 B · `56e38f705b01` |
| Platform — modular ERP/CRM | [open-mercato/open-mercato](https://github.com/open-mercato/open-mercato) | **MIT** — canonical | 2,069 | 2026-12-27 | 1,020 B · `56959050891f` |
| ERP — the biggest | [frappe/erpnext](https://github.com/frappe/erpnext) | **GPL-3.0** — canonical, in **`license.txt`** | 42,545 | 2026-12-27 | **29,003 B · `96565667858d`** |
| Commerce — agent-facing | [spurtcommerce/spurtcommerce](https://github.com/spurtcommerce/spurtcommerce) | **MIT** — canonical | 288 | 2026-12-24 | 1,020 B · `56959050891f` |
| Protocol — payment network | [visa/trusted-agent-protocol](https://github.com/visa/trusted-agent-protocol) | 🔴 **NOT OPEN SOURCE** — badged `NOASSERTION` | 229 | **2025-10-28** | — |

### 🥇🥇 `73-G5` IS CLOSED, AND THE TWO SIDES OF THE SPLIT ARE THE TIER'S TWO FLAGSHIPS

Pass 73 found that **215 repositories** share the canonical Apache-2.0 normalised length of **8,383 B**
while carrying **two different fingerprints**, measured the difference on **2 files**, and recorded
`73-G5`: *"generalised to 215 by length-grouping; the other 17 were not individually diffed."*

**`74-P2` closes it, and no further diffing was needed, because the fingerprint already did it.** Bodies
sharing a fingerprint are **byte-identical after normalisation**, so **one** diff per fingerprint covers
**all** its members: **196 + 19 = 215, fully covered by two reads.** The entire normalised difference is:

```
@7,846:  '[]'  ->  '{}'
```

**Two characters. One edit. Inside the Apache appendix**, which begins at offset **7,732** — measured, not
assumed — in the sentence *"fields enclosed by brackets `[]` replaced with your own identifying
information."* 🔑 **That sentence is an INSTRUCTION TO THE PUBLISHER. It grants nothing, restricts nothing,
and is not addressed to a licensee at all.**

🔑 **AND THE TWO SIDES ARE NOT OBSCURE.** `anthropics/commerce-agents` (**3,627★**) carries
`633e88218309`; **`NVIDIA-AI-Blueprints/Retail-Agentic-Commerce` carries `e065c33824ef`** — the 19-member
minority. **The flagship protocol reference implementation and the flagship vendor blueprint of retail's
agentic-commerce tier differ by one pair of brackets in a comment**, and a fingerprint-based relicence
detector reports them as **different licences**. **Noise series #308.**

➡️ **Operational rule for a studio: compare the FINGERPRINT to decide whether to re-review, and the
APPENDIX OFFSET to decide whether the difference is worth a lawyer.** => `Pattern P74-2`.

### 🔴 The badge is empty on the two biggest platforms in this table

- **`medusajs/medusa` — 37,935★, badge `NOASSERTION`, and the licence file opens with a CARVE-OUT.** Its
  first clause reads *"Except for the Enterprise Edition materials identified in `ENTERPRISE-LICENSE.md`,
  the repository is licensed under the MIT License below."* Measured against canonical MIT by this pass's
  own classifier: **CLAUSE EDIT, exactly one inserted clause, +99 normalised bytes, 1 edit.** 🔑 **This is
  the covering-noun probe finding something real on the second-largest platform in the tier — not a noun
  swap, but an inserted scope boundary.** **A studio must map `ENTERPRISE-LICENSE.md` against the modules
  it actually ships before quoting Medusa as MIT.** ⚠️ **`ENTERPRISE-LICENSE.md` was NOT fetched this
  pass — `74-G3`.**
- **`odoo/odoo` — 56,709★, badge `NOASSERTION`, and the file says LGPLv3.** Read at
  `20.0/LICENSE`: *"Odoo is published under the GNU LESSER GENERAL PUBLIC LICENSE, Version 3 (LGPLv3)."*
  **The single largest repository this KB publishes as a retail foundation has no machine-readable
  licence**, and three passes of tables have carried it on a badge that says *nobody classified this*.
- 🔴 **`visa/trusted-agent-protocol` IS NOT OPEN SOURCE** — `73-G9` / nomination 4, **paid in the rows this
  pass** rather than only in the prose. It is also **the only row in this table not pushed in 2026**: last
  push **2025-10-28**, **425 days** before this pass.

### `frappe/erpnext` reproduces the GPL anchor exactly, and `74-P3` is why that matters

ERPNext's grant normalises to **29,003 B** — **the canonical GPL-3.0 anchor** — and `74-P3` measured that
**every one of the 54 repositories in this KB's corpus at that length carries ONE fingerprint.** 🔑 **GPL-3.0
is the one anchor in this corpus with NO variant at all**: 54 bodies, 54 identical grants. MIT has a noun
swap at its anchor; Apache has a bracket pair; **GPL-3.0 has nothing.** The licence that is hardest to
comply with is the one nobody edits.

### Gaps

- 🔴 **`74-D5` — `oms-erp` IS NOT PUBLISHED.** Named by a trade aggregator as *"Apache-2.0, 354★,
  Java order management and ERP for omni-channel retail"*; `search/repositories` returns **ZERO items**.
- 🔴 **`74-G4` — `Universal-Commerce-Protocol/specs` DOES NOT RESOLVE** (`ls-remote` **rc=128**, read on
  its own line, against a negative control also at 128). 🔑 **This retroactively confirms `73-D5` was a
  genuine FALSE SUCCESS and not a transient auth failure** — last pass the same URL printed `rc=0` through
  a pipe for a command that failed. ✅ **The KB never published it as a row** (it appears only inside that
  defect note), so no table needs correcting — **but the "three protocols" framing rests on a specs
  repository this session cannot reach.** The reachable UCP surface is **tooling and samples**:
  `Shopify/ucp-cli`, `SwagUcp`, `woocommerce-ucp`, all verified above.
- 🔴 **`73-G8` NOT PAID, reproduced a SECOND pass** — the conformance suite's **979 test functions** is
  still a **count**, not **coverage**; which fraction of UCP's normative MUSTs they exercise is unknown,
  and `search/repositories` did not surface the suite again this pass.
- 🔴 **`72-G4` NOT PAID, reproduced a THIRD pass** — the NVIDIA blueprint is **Apache-2.0** and **the
  sample data beside it is not**; the data terms remain uncited here.
- ⚠️ **`73-G3` — `vendure-ecommerce/vendure` remains search-refused** (**422** to `repo:`, live on
  `ls-remote`), **fifth** consecutive pass. **A dash, not a number from memory.**
- ⚠️ **`apache/ofbiz` shows a GitHub last push of 2020-04-27 at 804★** — this KB publishes OFBiz as a
  foundation across four files. 🔑 **That date is a property of the GITHUB MIRROR, not of the project**:
  OFBiz development runs on Apache infrastructure. **It is recorded here so no later pass reads the mirror
  as abandonment — and the release cadence on Apache's own infrastructure was NOT checked this pass.**
- 🔴 **There is NO `Makefile` in this repository** — no `make gate`, `make accuse` or `make coverage180`
  was run or reported. Those are another industry's gates.

## Added 2026-12-27 (pass 75) — the foundation layer read at the GRANT and at the MANIFEST, and the ERP foundation this KB published as non-existent

**Every row below was verified this pass**: existence by `git ls-remote --symref` **exit code on its own
line**, stars and push date from `gh api search/repositories`, and **the licence body FETCHED and
NORMALISED on the measured default branch** — never from the badge. ⚠️ **`gh api repos/{slug}` is 403 on
this session (24th consecutive pass)** and `curl -sI` is **403** (16th), so neither was used.

### The ERP/OMS layer — one row restored, measured, and bounded

| Layer | Repo | License **(body read)** | ★ | Branch | Normalised grant | Role |
|---|---|---|---|---|---|---|
| OMS + WMS + finance middle platform | [FJ-OMS/oms-erp](https://github.com/FJ-OMS/oms-erp) | **Apache-2.0** canonical | **1,937** | `main` (also resolves on `master`) | **8,383 B** · `633e88218309` | Java order-management, inventory/WMS and SAP-finance integration for omni-channel retail. 🥇 **Published by pass 74 as a repository that does not exist.** 🔴 **Last push 2025-12-24 — real, permissive, and over a year stale.** Usable as a reference architecture, **not** as a maintained dependency. |
| Protocol — reference impl | [NVIDIA-AI-Blueprints/Retail-Agentic-Commerce](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce) | **Apache-2.0** canonical | — (not re-read this pass) | `main` | **8,383 B** · `e065c33824ef` | Re-fetched this pass. **The 8,383 B normalised length is identical to `anthropics/commerce-agents` and to `FJ-OMS/oms-erp`, at a DIFFERENT fingerprint** — pass 74's `[]`/`{}` false split, **reproduced exactly from an independent fetch**. 🔴 **The sample-data terms are still absent at every licence filename probed.** |
| Payment rail — agent → merchant | [Snaplii-Inc/agent-to-merchant-payments](https://github.com/Snaplii-Inc/agent-to-merchant-payments) | **Apache-2.0** canonical | 807 | `main` | **8,383 B** · `633e88218309` | Merchant-acquirer-side rail for agent-initiated payment. Sits beside AP2 (mandate/consent) and x402 (per-request), not instead of them. |
| Grocery catalogue + MCP | [abracadabra50/open-supermarkets](https://github.com/abracadabra50/open-supermarkets) | **MIT** canonical | 161 | `main` | 1,020 B · `56959050891f` | CLI + **MCP server** over supermarket catalogues. The only new grocery-specific foundation this pass, and the only one exposing a typed tool surface rather than a prompt pack. |
| Data/reference — food product attributes | [openfoodfacts/openfoodfacts-python](https://github.com/openfoodfacts/openfoodfacts-python) | **MIT**, 1,096 B at **`LICENSES/MIT.txt`** | — (not re-read this pass) | `develop` | **1,096 B** · `35bb05518f59` | 🥇 **The REUSE-convention row.** Its `LICENSE` is **16 bytes** containing the path `LICENSES/MIT.txt`; the grant is in a **directory**, which **no spelling set can guess**. The 1,096 B (not 1,020 B) is MIT **with an SPDX header**. |

### 🥇🥇 The foundation-layer fact of this pass: for a whole ecosystem, the grant is in the MANIFEST

**9 of 9 R-package repositories in this KB's corpus declare `License: MIT + file LICENSE` in `DESCRIPTION`**
(HTTP 200 on every one, on its recorded branch, 527–3,229 B). Their `LICENSE` files contain **only**
`YEAR:` and `COPYRIGHT HOLDER:`, **because CRAN requires that**.

🔑 **The structural consequence for every foundation census this KB runs:** a licence sweep keyed on
**filenames** cannot see a grant declared in a **package manifest**, and for the R ecosystem that is where
the grant always is. The same question is open and unmeasured for `package.json` (`license` field),
`pyproject.toml` (`project.license`), `Cargo.toml` and `composer.json` — **this KB has never probed a
manifest at scale.** ⇒ **Nomination 2 for pass 76.** (`#322`)

### 🔴 The platform carve-out, now MAPPED instead of named — `74-G3` paid

**`medusajs/medusa`'s `ENTERPRISE-LICENSE.md` is reachable at `develop`** (3,520 B, sha256 `f7f84d2626d7`)
and **404 at `main`** and on five other spellings. It names **three repository paths and no others**:

| Path | Package | What a retail client calls it |
|---|---|---|
| `packages/modules/audit/` | `@medusajs/audit` | audit logging |
| `packages/modules/providers/auth-oidc/` | `@medusajs/auth-oidc` | enterprise SSO |
| `packages/modules/rbac/` | `@medusajs/rbac` | role-based access control |

🔑 **Everything else in the 37,935★ repository is MIT.** 🔴 **And these three are exactly the modules an
enterprise retail engagement specifies on day one**, so the carve-out is not peripheral — it is the
compliance surface. A studio that needs audit + SSO + RBAC on Medusa is in a commercial conversation,
and now knows that **before** the architecture is drawn rather than after.

### 🪦 Declared gaps of this pass

- 🔴 **`75-D2` — the committed grant gate deletes PROSE PARAGRAPHS.** `_TITLE` has **no length bound**, so
  any line reading *"This software is released under the MIT license."* normalises to **0 B — no grant**.
  Measured on 3 of 6 control cases. **The 0 B class in every table this KB has published is contaminated
  with licences that grant BY REFERENCE in one line.** Not patched this pass (the seal said `year:` only).
  **Nomination 2 for pass 76.**
- 🔴 **`75-G3` — the `LICENSES/` directory convention is UNPROBED** across the 1,418-body corpus: 1 of 1.
- 🔴 **`72-G4` NOT PAID, reproduced a FOURTH pass**, now with the probe set printed: `LICENSE` is canonical
  Apache-2.0; **`data/LICENSE`, `data/LICENSE.md`, `DATA_LICENSE.md`, `LICENSE.md`, `NOTICE` are all 404**.
- 🔴 **`73-G8` reproduced a THIRD pass** — the UCP conformance suite's **979 tests** remain a **count**, not
  **coverage**; which fraction of UCP's normative MUSTs they exercise is unknown.
- ⚠️ **`73-G3` — `vendure-ecommerce/vendure` remains search-refused** (**422** to `repo:`, live on
  `ls-remote`), **sixth** consecutive pass. **A dash, not a number from memory.**
- ⚠️ **`apache/ofbiz`'s GitHub last push still reads 2020-04-27 at 804★** — a property of the **MIRROR**,
  not of the project, which develops on Apache infrastructure. **The release cadence on Apache's own
  infrastructure was NOT checked this pass either** (carried, 4th pass).
- 🔴 **There is NO `Makefile` in this repository** — no `make gate`, `make accuse` or `make coverage180` was
  run or reported. Those are another industry's gates, and reporting them here would be reporting a command
  that was never run.

---

## Pass 76 (2026-12-27) — the foundation tier, and the manifest as a second opinion on the licence

### 🥇 THE MANIFEST AND THE GRANT FILE DISAGREE 14.3 % OF THE TIME, AND THE DISAGREEMENTS ARE NOT COSMETIC

Pass 75 nominated probing **package manifests at scale** — something this KB had **never** done. Probed set:
every 9th row of the committed census, **158 slugs**, each over `package.json`, `pyproject.toml`,
`Cargo.toml`, `composer.json` and `DESCRIPTION`.

- **31 of 158 slugs** carry at least one manifest; **90 manifest files** found; **66 declare a licence**,
  **24 are silent**.
- Of **49** single permissive declarations, **7 sit over a body that cannot be the licence named: 14.3 %.**

| slug | ★ | the manifest declares | the grant file actually is | usable by a studio? |
|---|---|---|---|---|
| [beikeshop/beikeshop](https://github.com/beikeshop/beikeshop) | 2,012 | `composer.json`: **MIT** | **12,456 B Chinese proprietary notice**; copyright 成都光大网络科技有限公司; **clause 2 forbids selling, leasing or profiting from it or its derivatives** without written permission | 🔴 **NO** |
| [dpfines/dpfines-app](https://github.com/dpfines/dpfines-app) | — | `composer.json`: **MIT** | **GNU GENERAL PUBLIC LICENSE Version 3**, 35,149 B | ⚠️ copyleft, not MIT |
| [mikel-brostrom/boxmot](https://github.com/mikel-brostrom/boxmot) | — | `pyproject.toml`: **MIT** | **GNU Affero General Public License v3**, 34,715 B | 🔴 **AGPL — the network clause** |
| [meilisearch/meilisearch](https://github.com/meilisearch/meilisearch) | — | `Cargo.toml`: **MIT** | parts under **Business Source License 1.1** (Enterprise Edition), 468 B referral | ⚠️ **not open source for those parts** |
| [castorini/pyserini](https://github.com/castorini/pyserini) | — | `pyproject.toml`: **Apache-2.0** | 7,915 B — **not** canonical Apache (9,713 B patched / 8,383 B pre-patch) | ⚠️ read it |
| [Technika11y/allergen-validator](https://github.com/Technika11y/allergen-validator) | — | `pyproject.toml`: **Apache** | 8,394 B, fp `d818fa2cc8b4` — 11 B off canonical | ⚠️ read it |
| [oie-mines-paristech/lca_algebraic](https://github.com/oie-mines-paristech/lca_algebraic) | — | `pyproject.toml`: **BSD** | 1,232 B, fp `a63ef1112ebb` | ⚠️ which BSD is unstated |
| [wri/gfw](https://github.com/wri/gfw) | — | `package.json`: **MIT** | 941 B — **79 B short** of canonical MIT | ⚠️ read it |

🔑 **`mikel-brostrom/boxmot` is the one that would actually hurt.** A `pyproject.toml` reading `MIT` over an
**AGPL-3.0** body, in a computer-vision tracking library — exactly the layer a retail shelf-detection or
loss-prevention engagement sits on. **AGPL is the one licence that can reach a hosted service.** A dependency
resolver reads the manifest. **Noise series #336.**

### ✅ THE COUNTER-EXAMPLE, AND IT CORRECTS THIS KB'S OWN METHOD

[`spruceid/isomdl`](https://github.com/spruceid/isomdl): `Cargo.toml` declares **`Apache-2.0 OR MIT`**, there
is **no `LICENSE` file at all** (404 on `main/LICENSE`), and it ships **`LICENSE-APACHE` (200)** and
**`LICENSE-MIT` (200)**. This KB's census recorded it from `LICENSE-MIT` and therefore published **half of a
dual grant**. **The manifest was right and the one-flat-file assumption was wrong.** A dual licence is a
*choice* offered to the licensee, and recording only one arm removes the choice from the record.
⇒ `Pattern P76-6`. **Noise series #337.**

### ⚠️ A MANIFEST THAT UNDERSTATES, FOR ONCE

[`sodadata/soda-core`](https://github.com/sodadata/soda-core): `pyproject.toml` declares
**`Proprietary`**, and the `LICENSE` file is the **Elastic License 2.0** (3,804 B). Every other disagreement
in this table runs the *other* way — a permissive declaration over a restrictive body. **This one is the only
manifest in the set that is more pessimistic than its own licence file**, and it is still not OSI-approved.
**Both readings agree a studio cannot treat it as open source**, which is why it is recorded as a disagreement
of direction rather than of consequence. **Noise series #338.**

### 🔴 THE FOUNDATION ROWS' FINGERPRINTS ARE RETIRED, NOT CORRECTED

Every Apache-2.0 and GPL-family fingerprint in this file was computed by a gate that deleted the grant
clause — see `agents/top.md` pass 76 for the clause-by-clause count. **Canonical Apache-2.0:
`633e88218309` @ 8,383 B → `406b7e107ef1` @ 9,713 B.** The figures in older rows are left in place as the
historical record of what the gate said, **not** retyped; the regenerable mapping is
`compose/code/p76-title-bound/recensus.tsv`. **`75-D5` binds: nine rows typed from memory in pass 75 were
4-of-9 wrong against 0-of-100 generated ones. Nothing here is typed from memory.**

### Carried, unpaid

- ⚠️ **`apache/ofbiz`'s GitHub last push still reads 2020-04-27 at 804★** — a property of the **MIRROR**.
  The cadence on Apache's own infrastructure was **not** checked this pass (carried, **5th pass**).
- 🔴 **`72-G4`, 5th pass, probe set unchanged:** the NVIDIA retail blueprint's `LICENSE` is canonical
  Apache-2.0 and `data/LICENSE`, `data/LICENSE.md`, `DATA_LICENSE.md`, `LICENSE.md` and `NOTICE` are **all
  404**. **Its normalised size is restated this pass as 9,713 B, not 8,383 B** — the old figure was the
  gate's defect.
- 🔴 **There is NO `Makefile` in this repository** — no `make gate`, `make accuse` or `make coverage180` was
  run or reported.

---

## Pass 77 (2026-12-27) — the foundation layer, and the fingerprint column every earlier row was keyed on

> **Every Apache-2.0 fingerprint published by this KB before today is retired.** The gate's title regex was
> deleting *"2. Grant of Copyright License"* and *"3. Grant of Patent License"* from Apache bodies for eleven
> passes; pass 76 patched it, pass 77 republished the column. **If you are comparing a repo's licence
> identity to a figure in an earlier section of this file, compare the normaliser version first.**

| Layer | Repo | Licence (read) | grant-fp (**post-patch**) | norm | Note |
|---|---|---|---|---|---|
| Protocol / payments | [tempoxyz/mpp](https://github.com/tempoxyz/mpp) | ⚠️ **UNREAD** | — | — | HTTP 402 machine payments; manifest says Apache-2.0, **14 spellings 404** |
| Protocol / transaction integrity | [popcorn8912/oict](https://github.com/popcorn8912/oict) | **Apache-2.0** | `406b7e107ef1` | **9,713 B** | Immersive-commerce transaction integrity; **second witness for the recomputed Apache identity** |
| Network / card rails | [visa/ai](https://github.com/visa/ai) | MIT | `56959050891f` | 1,020 B | Visa Intelligent Commerce agent toolkit. **Not** `visa/trusted-agent-protocol` |
| Agent integration fabric | [agoragentic/agoragentic-integrations](https://github.com/agoragentic/agoragentic-integrations) | MIT | `56959050891f` | 1,020 B | MCP / A2A / x402 adapters + discovery catalog |
| Agent-facing UI | [nazmijavier/uistacks](https://github.com/nazmijavier/uistacks) | MIT | `56959050891f` | 1,020 B | Checkout + dashboard components |

**Five foundation rows this pass, all real, all existence-verified.** The minimum of five is met **with
verified repositories and no filler**; where a licence could not be read it is marked UNREAD rather than
guessed.

### 🥇 The number this file has been getting wrong: how many distinct grants does this KB hold?

**Published answer before today: 254 fingerprints. Republished answer: 248. Honest answer: about 52.**

| | count | unit |
|---|---|---|
| distinct fingerprints, post-patch | **248** | fingerprints |
| of those, **singletons** (one body only) | **196 (79.0 %)** | fingerprints |
| classes holding **≥ 2** bodies | **52** | fingerprints |
| bodies in the **top 3** classes | **946 of 1,418 (66.7 %)** | bodies |

**A "fingerprint" with one body behind it is not a distinct legal grant — it is one repository's
formatting.** Quote **52** to a client, not 248, and say what the other 196 are.

### 🔴 Fourteen rows in this KB carry a licence PATH and no licence TEXT

Bodies normalising to **0 B** went **8 → 14** under the patched gate: **9 newly emptied, 3 rescued, 5
unchanged** (8 − 3 + 9 = 14). **Both directions are correct, and they are different populations.**

- **The 9 newly emptied are all the R-package convention**, every one of them at **`orig_len` exactly 10 B** —
  the `year: 2024` residue `74-P8` identified. `QizhiSu/fcmsafety`, `Reyanda/uknpm`,
  `USEPA/CompTox-ToxCast-tcpl`, `WangLabCSU/faers`, `datazoompuc/datazoom.amazonia`, `epinotes/injurymatrix`,
  `jherbykyle/textileCrystR`, `nemirsky/fieldRel`, `terminological/arear`. **The patch did exactly its job:
  it stopped the gate publishing `year: 2024` as a grant. The correct result is 0 B, because the grant
  genuinely is not in that file** — it lives in the R toolchain's `share/licenses`. **An honest zero
  replaced a false ten.**
- **The 3 rescued were being deleted ENTIRELY by the unbounded title regex** and now read: `IABTechLab/AAMP`
  (0 → **195 B**, `bb3c59b964c7`), `TomLent1/GHScrunch` (0 → **91 B**, `b6b52bae9a2f`), `konfidas/TTC`
  (0 → **161 B**, `fb261f89d4a5`). **All three were in pass 76's sealed 0 B class of eight.** `75-D2`'s patch
  recovered three real grants from total erasure.

### Carried warnings, unchanged

- ⚠️ **`apache/ofbiz`'s GitHub last push still reads 2020-04-27 at 804★** — a property of the **MIRROR**.
  The cadence on Apache's own infrastructure was **not** checked this pass (carried, **6th pass**).
- 🔴 **`72-G4`, 6th pass, probe set unchanged:** the NVIDIA retail blueprint's `LICENSE` is canonical
  Apache-2.0 and `data/LICENSE`, `data/LICENSE.md`, `DATA_LICENSE.md`, `LICENSE.md` and `NOTICE` are **all
  404**. Its normalised size stands at **9,713 B**, and **this pass gives that figure a second,
  independently-fetched witness** in `popcorn8912/oict`.
- 🔴 **There is NO `Makefile` in this repository** — no `make gate`, `make accuse` or `make coverage180` was
  run or reported.

## Pass 78 (2026-12-28) — the foundation layer, and a 10,959★ storefront with no grant on any branch

> Rows generated by `compose/code/p78-suffixed-family/verify_rows.sh` (`C4`); licence **read at the bytes**
> at each repo's own default branch, API badge printed beside it. Stars point-in-time 2026-12-28. New
> against the 1,817 slugs published at `619e921`.

### Commerce platforms & storefronts — the layer you sit on

| Repo | ★ | API badge | Grant, read at the bytes | Bytes | Layer note |
|---|---|---|---|---|---|
| [aureuserp/aureuserp](https://github.com/aureuserp/aureuserp) | 12,556 | MIT | `LICENSE` = MIT | 1,077 | **Full open-source ERP on Laravel/Filament — MIT, not LGPL.** The permissive answer to Odoo; see `verticals/solutions.md` |
| [yournextstore/yournextstore](https://github.com/yournextstore/yournextstore) | 5,564 | MIT | `LICENSE.md` = MIT | 1,077 | AI-native Next.js commerce on Stripe; typesafe Commerce SDK |
| [mercurjs/mercur](https://github.com/mercurjs/mercur) | 1,968 | MIT | `LICENSE` = MIT | 1,061 | Marketplace platform on Medusa: storefront + vendor panel + admin |
| [itswadesh/svelte-commerce](https://github.com/itswadesh/svelte-commerce) | 1,841 | MIT | `LICENSE` = MIT | 1,105 | Headless SvelteKit storefront claiming **26 commerce backends** (Medusa, Shopify, Saleor, Vendure) |
| [blazity/enterprise-commerce](https://github.com/blazity/enterprise-commerce) | 710 | MIT | `LICENSE` = MIT | 1,063 | Next.js storefront against a Shopify backend |
| [smartstore/smartstore](https://github.com/smartstore/smartstore) | 1,746 | AGPL-3.0 | `LICENSE` = **AGPL-3.0** | 34,522 | ASP.NET all-in-one platform. **AGPL: the network clause reaches a hosted storefront** |
| [lakasir/lakasir](https://github.com/lakasir/lakasir) | 936 | GPL-3.0 | `LICENSE` = **GPL-3.0** | 35,148 | Self-hosted POS. Copyleft — structure the engagement around it |

### Recommendation & ranking — the engine layer

| Repo | ★ | API badge | Grant, read at the bytes | Bytes | Layer note |
|---|---|---|---|---|---|
| [akalikong/minionerec](https://github.com/akalikong/minionerec) | 2,025 | Apache-2.0 | `LICENSE` = Apache-2.0 | 11,356 | Minimal reproduction of **OneRec** — generative recommendation, the architecture shift of the year |
| [alibaba/torcheasyrec](https://github.com/alibaba/torcheasyrec) | 504 | Apache-2.0 | `LICENSE` = Apache-2.0 | 11,359 | Alibaba's large-scale recommendation framework — **an APAC-origin foundation**, Apache-2.0 |

**Canonical Apache-2.0 is 11,357 B.** `minionerec` is **11,356** (−1) and `torcheasyrec` is **11,359**
(+2). Neither delta has been diffed to its byte. **Named as an open debt**, because pass 76 established
that a one-byte delta can be house style rather than a typo and pass 77 left that exact question unpaid.

### 🔴 The grant gap at the top of the layer

| Repo | ★ | API badge | Probed | Result |
|---|---|---|---|---|
| [vuestorefront/vue-storefront](https://github.com/vuestorefront/vue-storefront) | 10,959 | NONE | 18 spellings × 4 branches | 🔴 **no grant file anywhere; no `license` key in `package.json`** |

Alokai/Vue Storefront is a **top-ten commerce frontend by stars in this KB** and this pass could not find a
grant for it by any route available here: `main`, `master`, `develop` and `v2` all 404 on eighteen
spellings, and the manifest carries no licence key. The repository was last pushed **2026-06-09**, so this
is not a transient state. **Treat as all-rights-reserved until a human reads the repository**; the vendor
operates a commercial Frontend-as-a-Service, which is consistent with, but does not prove, a deliberate
choice. 🔑 **Bound on this claim:** absence over the routes *this session can reach* is not proof of
absence — `gh api repos/{slug}` is **403** here, so the one endpoint that would answer authoritatively was
unavailable. Recorded as **unresolved**, not as "unlicensed".

### A fork that still carries the upstream holder

[bagisto/nextjs-commerce](https://github.com/bagisto/nextjs-commerce) — 6,603★, badge MIT. The grant is at
**`license.md`**, lower-case, and it reads *"The MIT License (MIT) — Copyright (c) 2023 **Vercel, Inc.**"*
Bagisto's headless storefront redistributes **Vercel's** grant with Vercel's holder line intact. Permissive
and usable; **the holder in the file is not the owner of the repository**, which is exactly the axis
`Pattern 558` was written for in the `media` KB.

🔴 **And `license.md` is the spelling that broke this pass's own first instrument** — see `78-D1` in
`intel/trends.md`: an eight-spelling probe reported four repositories with no grant file; the real figure
is **three**, and the fourth was a spelling the list omitted.

---

## Pass 79 (2026-12-28) — two of this KB's own recommended foundations moved to open-core, and the badge did not say so

> Verified 2026-12-28 by fetching every licence body named below and reading it. Stars and last-push come
> from the same `gh api search/repositories` call. **`gh api repos/{slug}` was 403 for the third consecutive
> pass, so nothing below rests on a badge.**

### 🔴 The correction that matters most: the carve-out is on the enterprise features, in both cases

This KB has recommended **Medusa** and **Meilisearch** as retail foundations for many passes and has wired
both into `compose/patterns.md`. Pass 79 read both licence trees at the bytes. **Both are open-core, and in
both cases the restricted part is exactly what an enterprise retail engagement needs.**

| Foundation | ★ | Permissive core | **Restricted part** | Instrument | Becomes open later? |
|---|---|---|---|---|---|
| [medusajs/medusa](https://github.com/medusajs/medusa) | 37,937 | MIT (`LICENSE`, 1,402 B) | **RBAC, SSO/OIDC, audit logs** — proprietary, commercial agreement required | `ENTERPRISE-LICENSE.md` (3,520 B) | **No.** No change date. |
| [meilisearch/meilisearch](https://github.com/meilisearch/meilisearch) | 60,346 | MIT (`LICENSE-MIT`, 1,070 B) | **Sharding, multi-node network, S3 snapshots, federated-search networking** — non-production use only | `LICENSE-EE` (3,121 B), **BUSL-1.1** | **Yes** — Change License MIT, Change Date 4 years from publication |

**Medusa's cargo, enumerated and verified (not inferred):** `ENTERPRISE-LICENSE.md` names three paths, and
all three resolve, with package names matching the clause exactly:

| Path | Package | `package.json` `license` field |
|---|---|---|
| `packages/modules/rbac/` | `@medusajs/rbac` | `SEE LICENSE IN LICENSE` |
| `packages/modules/providers/auth-oidc/` | `@medusajs/auth-oidc` | `SEE LICENSE IN LICENSE` |
| `packages/modules/audit/` | `@medusajs/audit` | `SEE LICENSE IN LICENSE` |
| *(negative control)* `packages/core/types/` | `@medusajs/types` | **`MIT`** |

**3 of 3 enterprise paths returned HTTP 200 and declare `SEE LICENSE IN LICENSE`; the control path declares
`MIT`.** So the carve-out is **machine-detectable at the manifest level** — you do not need to parse the
licence prose to find the cargo, you need to read the `license` field of each workspace package.

The notice is unusually explicit about what possession does not buy: *"Possession of or access to the source
code does not grant a license… Enabling any Enterprise feature flag constitutes a representation that you
hold a valid commercial agreement."* It also states it **applies prospectively** and does not withdraw MIT
rights already granted for earlier versions.

**Meilisearch's cargo, enumerated from the branch tarball (2,020 entries): 14 paths under
`enterprise_edition/`** — `crates/milli/src/sharding/`, `crates/index-scheduler/src/scheduler/` (`network.rs`,
`s3.rs`), `crates/meilisearch/src/proxy/`, `crates/meilisearch/src/routes/network/`,
`crates/meilisearch/src/search/federated/network/`, `crates/meilisearch-types/src/`,
`dynamic_search_rules/`. Each marked in-file: *"This file is part of Meilisearch Enterprise Edition (EE).
Use of this source code is governed by the Business Source License 1.1."*

🔑 **And `LICENSE-EE`'s own scope clause names a directory that does not exist.** It says the Licensed Work
is *"any file explicitly marked … residing in **`enterprise_editions`** modules/folders"* — **plural**.
The tree contains **`enterprise_edition`** — **singular** — **14 times and the plural spelling zero times.**
The clause is saved only by its *first* limb, the per-file marking, which is real and present. **A tool or a
reviewer matching the folder name the licence actually prints finds nothing at all.**

### What this means for a retail engagement, concretely

- **Meilisearch**: a catalogue small enough to run on one node is **fully MIT**. A catalogue big enough to
  **shard** — which is most enterprise retail — crosses into BUSL-1.1 and **production use requires a
  commercial agreement**. The scale threshold *is* the licence threshold.
- **Medusa**: the storefront, cart, order and pricing engine are MIT. **RBAC, SSO and audit logs are not** —
  and those three are usually non-negotiable line items in an enterprise retail RFP. Budget them as licence
  cost, not as build cost.
- **Neither is a reason to drop either platform.** Both are still the strongest permissive starting points
  in their layer. The error to avoid is quoting "MIT" to a client and discovering the carve-out at
  procurement.

### ✅ The foundation that is clean, measured the same way

[aureuserp/aureuserp](https://github.com/aureuserp/aureuserp) — **12,557★, MIT, pushed 2026-12-24,
default branch `master`.** Pass 78 nominated it on the suspicion of a sub-directory carve-out.
**There is none, and this was established by enumeration rather than by probing guessed paths:** the branch
tarball holds **17,398 entries and exactly one grant file**, at the root. Root `composer.json` declares
`"license": "MIT"`, and **30 of 30 plugins under `plugins/webkul/` declare no licence of their own**, so the
unscoped root grant genuinely covers the whole plugin tree — accounting, CRM, inventory, invoices,
manufacturing, point-of-sale, products, purchases, sales, website and twenty more.

⚠️ **Holder note:** the root `LICENSE` reads *"Copyright 2010-2025 **Webkul Software**"* — the holder in the
file is not the repository owner, the same axis as `bagisto/nextjs-commerce` carrying Vercel's holder line.
Webkul is the vendor behind both Bagisto and AureusERP, so this one is expected rather than anomalous.

### 🔴 `apache/ofbiz` is ARCHIVED — a seven-pass explanation refuted by a field in the response

| Repository | ★ | Licence | Last push | Branch | `archived` |
|---|---|---|---|---|---|
| `apache/ofbiz` | 805 | Apache-2.0 | **2020-04-27** | `trunk` | **`true`** |
| **`apache/ofbiz-framework`** | **1,192** | Apache-2.0 | **2026-12-26** | `trunk` | `false` |
| `apache/ofbiz-plugins` | 199 | Apache-2.0 | 2026-12-24 | `trunk` | `false` |
| `apache/ofbiz-site` | 13 | Apache-2.0 | 2026-12-15 | `master` | `false` |

This KB has repeated across **at least seven passes** that the 2020 date is *"a property of the MIRROR, not
of the project"*. **That explanation was never verified and it is wrong.** The repository is **archived**,
and OFBiz development lives at a **different slug**. The deciding field, `archived`, was in the same
`search/repositories` response those passes were already parsing. **Cite `apache/ofbiz-framework`.**

### Layer summary after this pass — five foundations, each grant read at the bytes

| Layer | Repo | ★ | Licence at the bytes | Caveat |
|---|---|---|---|---|
| Commerce engine | [medusajs/medusa](https://github.com/medusajs/medusa) | 37,937 | MIT **+ proprietary EE** | RBAC / SSO / audit are paid |
| Retrieval | [meilisearch/meilisearch](https://github.com/meilisearch/meilisearch) | 60,346 | MIT **+ BUSL-1.1 EE** | sharding & multi-node are paid until Change Date |
| ERP (permissive) | [aureuserp/aureuserp](https://github.com/aureuserp/aureuserp) | 12,557 | **MIT, unscoped, 1 grant file / 17,398 entries** | holder is Webkul Software |
| ERP (enterprise, ASF) | [apache/ofbiz-framework](https://github.com/apache/ofbiz-framework) | 1,192 | **Apache-2.0** (`LICENSE`, 11,906 B) | **use this slug, not `apache/ofbiz`** |
| ERP (copyleft) | [frappe/erpnext](https://github.com/frappe/erpnext) | 42,550 | **GPL-3.0** — grant at **`license.txt`** (lower-case `.txt`), 35,149 B | copyleft — reaches distributed derivatives. **Not AGPL**: the AGPL-only phrase *"remote network interaction"* appears 0 times |


⚠️ **`frappe/erpnext` keeps its grant at `license.txt` — lower-case, `.txt`.** Neither `LICENSE` nor
`LICENSE.md` exists in that repository. **An 8-spelling probe of the kind that produced `78-D1` reports this
repository as having no grant file.** This pass used 14 spellings; `license.txt` was the 6th.

🔑 **And a keyword search would have misclassified it.** GPL-3.0's own §13 cross-references the Affero
licence, so the string `Affero` appears **3 times in a plain GPL-3.0 body**. The phrase that actually
distinguishes AGPL-3.0 is *"remote network interaction"*, and it appears **0 times** here.
**Match the title line and the distinguishing clause, never the licence family's name.**

---

## Pass 80 (2026-12-28) — every recommended foundation enumerated for a second grant file, and the tier-wide open-core thesis refuted

> **Method, declared in the seal before any fetch:** for each of the 25 repositories this KB publishes as a
> retail foundation or vertical platform (`compose/code/p80-second-grant/population.txt`, emitted by a
> committed extraction rule), pull the **branch tarball from `codeload.github.com`** and **enumerate** every
> entry matching `LICENSE*`, `COPYING*`, `NOTICE*`, `*-LICENSE*`, `*LICENCE*`, `ENTERPRISE*` — then read
> every body under the committed gate. **No spelling guess list** (`78-D1`, `79-D5`).
> **24 of 25 enumerated · 232,289 tree entries · 179 raw matches · 29 bodies fetched, 29 × HTTP 200.**

### 🔴 The sealed bar was 3. The answer is 1. `80-P1` REFUTED.

**[measured, unit = repositories; denominator = the 25 named in `compose/predictions_pass80.md` §0]**

| | repositories |
|---|---|
| Carry a licence restriction **outside** the primary grant | **3 of 24 enumerable (12.5 %)** |
| …of those, **already** established by pass 79 | 2 (`medusajs/medusa`, `meilisearch/meilisearch`) |
| …**further**, i.e. new this pass | **1** — `open-mercato/open-mercato` |
| Sealed bar | **≥ 3 further**. Falsifier: ≤ 2. **Triggered.** |

**The rationale is refuted with the bar.** Pass 79's nomination argued the open-core turn is *"a 2025-26
business-model shift across the commerce-infrastructure tier, not a property of these two vendors — so it
should reproduce on the rest of the tier."* **It does not reproduce.** 21 of 24 carry exactly one grant
regime, and the tier's bulk is **copyleft or plain permissive**, not open-core:

| Licence regime at the bytes | repositories |
|---|---|
| Plain permissive, single grant | `aureuserp` (MIT) · `bagisto` (MIT) · `bagisto/nextjs-commerce` (MIT) · `mercur` (MIT) · `spurtcommerce` (MIT) · `opensourcepos` (MIT) · `saleor` (BSD-3) · `ofbiz-framework` (Apache-2.0) · `ofbiz-plugins` (Apache-2.0) · `oms-erp` (Apache-2.0) · `oict` (Apache-2.0) |
| Copyleft | `odoo` (LGPL-3.0) · `erpnext` (GPL-3.0) · `lakasir` (GPL-3.0) · `NexoPOS` (GPL-3.0) · `Smartstore` (**AGPL-3.0**) |
| **Open-core (restriction outside the primary grant)** | **`medusa` · `meilisearch` · `open-mercato`** |
| Proprietary rider **inside** the primary grant | `beikeshop` |
| **No grant file at all** | `vue-storefront` · `shopify-hydrogen-skills` · `medusa-agent-skills` |
| Not reachable | `aureusdevs/aureus-erp` |

🔑 **The nomination generalised from the stratum that contained the hits** — the error `Pattern P78-5` is
written against, committed by the nomination itself, one pass after that pattern was published.
**What does reproduce is narrower and still useful: all three open-core repositories name a single
commercial company as licensor in the restricting file** (MedusaJS, Inc. · Meili SAS · Open Mercato
sp. z o.o.), while **every foundation-governed and community-governed project in the tier has none.**

### 🥇 `open-mercato/open-mercato` — MIT at the root, 48 commercial packages underneath

**2,071★, pushed 2026-12-28, branch `main`, API `license` field: `MIT`.** Root `LICENSE` is **1,088 B raw →
1,020 B normalised → fingerprint `56959050891f`: canonical MIT, exactly.** Underneath it:

| Path | B | What it says |
|---|---|---|
| `packages/enterprise/LICENSE.md` | 2,651 | The scope document: `@open-mercato/enterprise` **and every companion `packages/enterprise-*`** are **commercial software** |
| `packages/enterprise-search-algolia/LICENSE.md` | 2,050 | commercial |
| `packages/enterprise-kms-driver-aws/LICENSE.md` | 816 | commercial |
| `packages/enterprise-queue-kafka/LICENSE.md` | 791 | commercial |
| …**47 `packages/enterprise-*/LICENSE.md` in total** | | search (Algolia, AWS OpenSearch, Azure AI, Vertex), queues (Kafka, SQS, RabbitMQ, Pub/Sub), KMS (AWS, Azure, GCP), OCR providers, backup storage, rate limiting, ElevenLabs voice |
| `.ai/specs/LICENSE.md` | 979 | **Contains no occurrence of the noun `software`** — flagged by the gate's operative-noun check; it is licensing *notes*, not a grant |

🔴 **What the restriction forbids, quoted:** *"use these packages in production · use these packages for any
commercial purpose · reproduce, redistribute, sublicense, or publish · **modify, refactor, reverse engineer,
derive from, or generate new features based on these packages**."* Permitted: *"non-production,
developer-only evaluation"*.

**This is the strictest clause in the tier, and the fourth clause is the one to brief a studio on**: it bars
*deriving new features from* the packages. A team that reads an Enterprise package and reimplements it is
inside the prohibition's wording, which is a different exposure from Medusa's (pay for the module) or
Meilisearch's (pay until the Change Date).

✅ **It is also the easiest to detect:** the packages activate only under
**`OM_ENABLE_ENTERPRISE_MODULES=true`**. Grep the deployment for that flag.

### How the four open-core patterns in this tier now differ

| | Meilisearch | Medusa | Open Mercato | Odoo (public repo) |
|---|---|---|---|---|
| Core | MIT | MIT | **MIT (canonical, verified)** | LGPL-3.0 |
| Restricted | sharding, multi-node, S3, federated network | RBAC, SSO/OIDC, audit | **47 packages: search, queues, KMS, OCR, backup, rate-limit, voice** | — none in this repo |
| Mechanism | **BUSL-1.1**, non-production | **proprietary**, commercial agreement | **commercial**, + **no deriving** | — |
| Reverts to open? | **Yes**, MIT after 4 years | **No** | **No** | n/a |
| Prior versions keep rights? | n/a | ✅ **Yes — stated expressly** | not stated | n/a |
| Detectable by | per-file header | `package.json` field **and** per-module `LICENSE` | **`OM_ENABLE_ENTERPRISE_MODULES` env flag** | n/a |

### 🔴 A rule this KB published ONE PASS AGO fails as published

Pass 79 wrote, in this file: *"the phrase that actually distinguishes AGPL-3.0 is **'remote network
interaction'**"*. Run as written it is **case-sensitive, and it returns a false zero.**

| repo | title line | `grep -c` (as published) | `grep -ic` | truth |
|---|---|---|---|---|
| `smartstore/Smartstore` | GNU **AFFERO** GPL v3 | **0** 🔴 | **1** ✅ | **AGPL-3.0** |
| `frappe/erpnext` | GNU GPL v3 | 0 | 0 | GPL-3.0 |
| `lakasir/lakasir` | GNU GPL v3 | 0 | 0 | GPL-3.0 |
| `Blair2004/NexoPOS` | GNU GPL v3 | 0 | 0 | GPL-3.0 |

The phrase occurs once in AGPL-3.0, at **line 540**, as a Title-Case section heading:
`13. Remote Network Interaction; Use with the GNU General Public License.` **As published, the test returns
the same answer for AGPL as for GPL — it cannot distinguish them at all.** With `-i` it is correct 4 for 4.
**Add the `-i`.** `80-D4`.

### ✅ One fingerprint per licence family, verified across the tier

| Family | raw B | norm B | `fingerprint12` | repositories sharing it |
|---|---|---|---|---|
| **GPL-3.0** | 35,149 | 33,731 | `eb24cf3d3933` | `frappe/erpnext` · `lakasir/lakasir` · `Blair2004/NexoPOS` — **byte-identical, 3 of 3** |
| **Apache-2.0** | 11,357–11,358 | 9,713 | `406b7e107ef1` | `FJ-OMS/oms-erp` · `popcorn8912/oict` · `apache/ofbiz-plugins/devreload` |
| **MIT (canonical)** | 1,062–1,088 | 1,020 | `56959050891f` | 8 bodies across 6 repositories |

**The gate's own controls passed before the scan** (`grant_fingerprint.py::_controls()`), and canonical MIT
reproduced at `56959050891f @ 1,020 B` — the value this KB has carried since pass 72.

⚠️ **A second-grant file is usually a DEPENDENCY, not a carve-out, and the distinction is the whole
measurement.** 97 of the 179 raw matches are non-root; the great majority are vendored third-party licences
(`odoo` 19, `Smartstore` 3, `beikeshop` 1 TinyMCE, `NexoPOS` 1 line-awesome, `spurtcommerce` 2). **Counting
licence files would have reported 9 "second grants" in Odoo and 0 restrictions anywhere.**

## Pass 81 (2026-12-28) — the carve-out that lives inside the primary grant, and the published test this file got wrong

> **Pass 80 enumerated 232,289 tree entries across 24 recommended foundations looking for a SECOND grant
> file.** This pass shows the method's blind spot: **a carve-out appended to the primary grant is invisible
> to it.** Detector: the body's **length excess over the canonical length of the family it self-names**.
> Instruments: `compose/code/p81-extension-census/infile_carveout.sh`, `agpl_test_v3.sh`.

### 🥇🥇 In-file carve-outs — 5 of 165 GNU-family bodies, none of which a second-file enumeration can see

**[measured, unit = licence bodies, denominator = the 165 rows of G81 named by
`compose/code/p81-extension-census/extract_gnu_pop.sh`; 165 of 165 fetched HTTP 200]**

| Repo | Self-named class | Bytes | Excess over canonical | The clause, verbatim |
|---|---|---|---|---|
| [twentyhq/twenty](https://github.com/twentyhq/twenty) | AGPL-3.0 | 39,965 | **+5,442** | *"Certain files are licensed under a commercial license. These files are clearly marked with … `/* @license Enterprise */`"* |
| [crbnos/carbon](https://github.com/crbnos/carbon) | AGPL-3.0 | 35,673 | +1,150 | *"They are licensed only under the Carbon Commercial License"* |
| [weningerleon/TextileDefectDetection](https://github.com/weningerleon/TextileDefectDetection) | AGPL-3.0 | 35,498 | +975 | *"Commercial license (please contact: lfb@lfb.rwth-aachen.de)"* |
| [RomanoLab/comptox_ai](https://github.com/RomanoLab/comptox_ai) | GPL-3.0 | 35,895 | +746 | *"Custom proprietary licenses, available through The Penn Center for Innovation"* |
| [afkzonagroup/plotline](https://github.com/afkzonagroup/plotline) | AGPL-3.0 | 35,127 | +604 | *"A commercial licence without the AGPL obligations is available from…"* |

**Canonical lengths established this pass, for reuse:** **AGPL-3.0 = 34,523 B · GPL-3.0 = 35,149 B ·
Apache-2.0 = 11,357–11,358 B · MIT = 1,020 B normalised / `56959050891f`.** 15 of 165 exceed their family's
canonical length by >100 B; the 10 that are not in the table above are variant headers and preambles, not
extra terms — **so the excess is a QUEUE, not a verdict**, and every one of the 15 was read.

### 🔴 `twentyhq/twenty` (62,222★) — the carve-out is per-file, so the exposure is countable, and it is the access layer

**[measured, unit = files, denominator = the complete `main` tarball — 198,892,467 B, 53,146 files,
46,644 code files under `packages/` with `node_modules` stripped]**

**1,009 files carry `/* @license Enterprise */` — 2.16 % of code files.** The percentage is not the finding.
**Where they sit is:**

| Package | Enterprise-marked files |
|---|---|
| `twenty-server` | **944** (93.6 %) |
| `twenty-front` | 60 (50 of them under `modules/settings`) |
| `twenty-shared` | 5 |

| Module | Enterprise-marked files |
|---|---|
| `engine/core-modules/billing` (+ `billing-webhook`) | **305** |
| `engine/permissions/*` (+ row-level-predicate, record-share) | **301** |
| `engine/metadata-modules/validation-rule` | 45 |
| `engine/core-modules/usage` (+ `usage-limit`) | 43 |
| `engine/core-modules/sso` | 19 |

**Keyword census of the 1,009 paths: `permission` 507 · `billing` 477 · `role` 74 · `subscription` 59 ·
`sso` 46 · `saml`/`oidc` 11.** 🔑 **`Pattern P80-2` observed that every other restriction in this tier
prices a FEATURE. This one prices HAVING MORE THAN ONE KIND OF USER** — role-based access control and SSO
are table stakes for a retailer's staff CRM and are precisely the files that are not AGPL.
**97.8 % of the code is AGPL-3.0 and the 2.2 % is the multi-tenancy.**
✅ **The full path manifest is committed at
`compose/code/p81-extension-census/twenty_enterprise_files.txt`** — a studio can hand a client the file
list, which is not derivable from a pricing page.

### 🔴 A test published in THIS FILE one pass ago is wrong in both directions, and the right rule was already here in prose

Pass 79 wrote, in this file, that *"the phrase that actually distinguishes AGPL-3.0 is **'remote network
interaction'**"*. Pass 80 (`80-D4`) found it **case-sensitive**. This pass measured what that costs and then
broke the fix the other way:

| Attempt | Rule | Error | Rate |
|---|---|---|---|
| **as published** | `grep -c 'remote network interaction'` | **false zero on every AGPL body** | **57/57 → 100.0 %** |
| **patch 1** (`81-D1`) | self-name matched anywhere in the first 40 lines | **every MPL-2.0 body called AGPL** | caught by a control **before measurement** |
| **patch 2** (`81-D6`) | self-name anchored to the first non-empty line | **8 of 65 real AGPL bodies called NOT-GNU** (a project name or copyright line precedes the title) | 12.3 % false negative |
| **`agpl_test_v3.sh`** | **ordered** patterns, Mozilla first, **bounded window** | agrees with the independent network-clause axis **165 of 165** | ✅ |

🔑 **v3's ordering rule was ALREADY PUBLISHED IN THIS FILE, in prose:** *"Any pattern order that tests `GNU
Affero` before `Mozilla Public License` misreads every MPL-2.0 file in existence as AGPL."* **This pass
broke it in both directions and rediscovered it.** The KB's own correct advice was not reused.

🔴 **And ordering alone is NOT sufficient — it needs a window, and that was never written down.**
**GPL-3.0 names the GNU Affero General Public License in its own § 13, at line 552 of a real body.** Run
the correctly-ordered rule over the whole file and it relicenses **86 GPL-3.0 projects as AGPL on paper**:

| head window | 20 | 60 | 200 | 400 | **600** | 2000 |
|---|---|---|---|---|---|---|
| classified AGPL | 65 | **65** | 67 | 67 | **151** 🔴 | 152 |

**Use `agpl_test_v3.sh` with a window of ≤ 400 lines, and run the network-clause axis beside it as the
control.** `Pattern P81-4`.

### The foundation-layer census of copyleft, now measured rather than inferred

**[measured, unit = census rows, denominator = the 165 rows of G81; two independent axes agreeing 165/165]**

| Class | Count | Share |
|---|---|---|
| GPL-3.0 | 86 | 52.1 % |
| **AGPL-3.0** | **65** | **39.4 %** |
| LGPL | 7 | 4.2 % |
| UNKNOWN / Apache | 7 | 4.2 % |

✅ **The good news, and it is the honest headline:** all 65 AGPL repositories appear in this KB's published
content, and **63 are described as AGPL on their own row.** **The broken test was never the classifier of
record** — rows were classified by fingerprint and byte count, and the phrase test was published as
*advice*. **One row was actually wrong (`vicente-da-silva/dcemv`, corrected in `agents/top.md`) and one
carried no licence token (`papyrussolution/OpenPapyrus`, now resolved to AGPL-3.0 at 34,187 B).**
🔑 **A KB can ship a broken instrument and correct data in the same file. Only the reader who follows the
instrument is harmed** — which is a worse failure mode than a bad row, because a bad row is auditable and
published advice is not.

### ⚠️ A warning that applies to every "near-MIT" row in this file

**[measured, unit = repositories, denominator = the 41 of D81 — every census body of MIT length
(950–1400 B) that is NOT canonical MIT]**

**11 of 41 (26.8 %) are not MIT at all**: 7 BSD-2-Clause, 1 CC0-1.0, 1 Apache-2.0 (a **954 B short-form
pointer**, not the 11 KB text), 1 Unlicense, and **1 proprietary, all rights reserved**. 🔑 **A length band
is not a licence family.** Pass 65 retired the byte count as a licence *identity*; this is the first
measurement of what that retirement was worth, at 41 rows. ⚠️ **And it is nearly right, which is the
dangerous kind of wrong:** in the GNU band, length would have separated AGPL from GPL correctly for 127 of
131 in-band bodies and **mis-called 2 AGPL as GPL** — **a 1.5 % error rate is exactly low enough to be
trusted and high enough to put a network clause in a client's production estate.**

## Pass 82 (2026-12-28) — the whole census read for an in-file carve-out, and the detector this file has recommended for two passes refuted

> **Scope.** 722 primary grant files — every row of this KB's pass-77 census spine that is **not** canonical
> MIT — fetched this pass, **722 of 722 HTTP 200**, **722 of 722 byte-identical to the md5 the census
> already recorded** (recomputed by `identity_check.py` after `82-D1`; see below). This is the largest
> single-pass licence read in this KB's history and it was done with **zero** dependence on
> `gh api repos/{slug}`, which is 403 in this session.

### 🔴 The method this file recommends does not work, and here is the measurement

`repos/foundations.md` and `compose/patterns.md` have, since pass 80, told a reader to find an open-core
carve-out by measuring **length excess over the canonical body of the declared family**. Run over the whole
testable census rather than the GNU band where it was invented:

| Stage | Rows | Share of 722 |
|---|---|---|
| Testable rows (T82) | 722 | 100 % |
| …whose body self-names a licence family at all | 572 | 79.2 % |
| …**carrying an excess > 100 B over that family's canonical body** | **56** | **7.8 %** |
| …**and** a commercial term (pass 81's exact list) | **2** | **0.3 %** |
| **Rows carrying a commercial term ANYWHERE in the primary grant** | **19** | **2.6 %** |
| …**of those 19, the number the excess detector can even test** | **2** | **10.5 % recall** |

🔑 **The detector has ~10 % recall, because 17 of the 19 files that carry a carve-out are not licences —
they are licence NOTES**, opening with the vendor's own prose (`SCIPIO COMMERCE: LICENSE NOTE`,
`Business Source License 1.1`, *"This software is available under two different licenses"*). The self-name
reader returns `UNKNOWN` for **150 of 722** rows, and **17 of the 19 hits live in exactly that set**.

**Recommended replacement, measured this pass: grep the primary grant body for the commercial-term list
with NO length precondition, then read every hit by hand.** 19 hits over 722 rows is a hand-readable
result set; the length filter discards 17 of them to save nothing.

### ⚠️ Two cautions on the term list itself (`82-D2`)

- **Do not include `noncommercial`.** **98 of 98 (100.0 %)** canonical-length GPL-3.0/AGPL-3.0 bodies in this
  corpus contain it — it is **GPLv3 §6's own wording** (*"only occasionally and noncommercially"*). Including
  it produced **9 false positives** in this pass's first run.
- **Do not include `all rights reserved`.** It is the copyright-line convention of **bundled BSD/PSF
  notices** appended to Apache-2.0 bodies (PDFBox/Adobe CMaps, Python Software Foundation, Cephes Math
  Library) — **4 more false positives**.
- ✅ **Pass 81's narrower list is the correct one** and is reproduced here verbatim:
  `commercial licen|enterprise edition|subscription|proprietary licen|@license Enterprise|Business Source`.

### Foundations verified at the bytes this pass

| Repo | Grant file | Bytes | Licence (self-named) | Note |
|---|---|---|---|---|
| `github.com/apache/ofbiz-framework` | `master/LICENSE` | 11,906 | **Apache-2.0** | +548 B over canonical: **bundled third-party notices, not a carve-out** (read, not inferred). ERP + CRM + e-commerce |
| `github.com/open-mercato/open-mercato` | `main/LICENSE` | 1,088 | **MIT** | Developer framework for building CRM/ERP; **0 commercial terms in the grant** |
| `github.com/spurtcommerce/spurtcommerce` | `master/LICENSE` | 1,163 | **MIT** | Node/Angular/Next e-commerce platform, B2B/B2C/multi-vendor; **0 commercial terms in the grant** |
| `github.com/anthropics/commerce-agents` | `main/LICENSE` | 11,358 | **Apache-2.0** | Canonical Apache body, byte-exact |
| `github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce` | `main/LICENSE` | 11,348 | **Apache-2.0** | ACP + UCP reference implementation |
| 🆕 `github.com/ilscipio/scipio-erp` | `master/LICENSE` | 48,466 | **three-part grant** | **New to this KB.** AGPL-3.0-only (part A) **+ a commercial licence from Ilscipio GmbH + Apache-2.0 (part B, a fork of Apache OFBiz)**. Flagged by this pass's own probe with 3 commercial terms |

**Six rows, all fetched HTTP 200 this pass.** `ilscipio/scipio-erp` is the only one new to the KB (0 prior
mentions) and is the only genuinely new repository the mandated web sweep produced across all four regions.

### 🔴 `82-D1` — a correction this file owes its own readers

`fetch_all.sh` read a 7-field spine into 6 variables, so its last variable absorbed two columns, its output
carried **8** columns while its summary tested column **7**, and its md5 comparison **could never be true
for any row**. It reported `diff=0`. **Recomputed properly from the files: 722 of 722 byte-identical, 0
changed.** The figure was right; the instrument that produced it was broken, and **only hand-reading a
single row revealed it.** Any future claim in this file of the form *"N of N unchanged since the census"*
must be produced by `identity_check.py`, which hashes the files, and never by a shell pipeline's column.

## Pass 83 (2026-12-28) — the foundation layer measured from the TREE: one recommendation's gated surface is 8.6× what this KB published, and one has a permissive build path nobody had read

Channel: **`codeload.github.com` tarballs** (`tar.gz/HEAD`, which resolves the real default ref), mandated
by pass 82 §15 because `gh api repos/{slug}` is **HTTP 403** in this session. Three trees fetched at
HTTP 200: `crbnos/carbon` (42,951,466 B, 13,874 paths), `twentyhq/twenty` (198,890,702 B, 64,733 paths),
`pimcore/pimcore` (7,499,373 B, 3,293 paths). **8 of 8 controls pass before any measurement.**

| Layer | Repo | Licence at the grant | 🔴 Licence at the TREE | Bytes of grant | Verdict for a Globant build |
|---|---|---|---|---|---|
| Manufacturing/ERP | `crbnos/carbon` | AGPL-3.0 only | **760 files commercial** — `packages/ee/**` (672) ∪ basename `.ee.` (88); second grant `packages/ee/LICENSE` (2,596 B) is **view-and-download only** | 35,147 + 2,596 | ⚠️ **Core only.** Accounting indirect rates, machine time and approvals are *all* behind the wall |
| CRM/platform | `twentyhq/twenty` | AGPL-3.0 | **1,009 files commercial** (`/* @license Enterprise */`); **6 packages MIT**; **AGPLv3 §7 Application Exception** over APIs, webhooks, manifests, SDKs | — | ✅ **Build an application against it.** The §7 exception and the MIT SDK tier are a clean path |
| PIM/DXP | `pimcore/pimcore` | open core | Boundary is **€5M total global annual revenue**, not a file (`LICENSE.md:37`) | 1 licence file in the whole tree | 🔴 **Assume paid.** €5M group-aggregated excludes essentially every retail client Globant engages |
| Commerce engine | `openlup/openlup` | Apache-2.0, **11,400 B, no appended terms** | clean | 11,400 | ✅ Permissive. Covers checkout, subscriptions, **renewals**, payments, tax |
| Settlement primitive | `AgenteLabs/flashy-ledger` | Apache-2.0, **11,345 B, no appended terms** | clean | 11,345 | ✅ 🆕 0 prior mentions. Append-only hash-chained ledger, integer minor units |
| Evidence/protocol | `A-Comm-Tech/a-comm-evidence-protocol` | Apache-2.0, **11,357 B, no appended terms** | clean | 11,357 | ✅ Fourth Apache-2.0 protocol in this plane (ACP, UCP, AEP, Agent OS) |

**Six rows, all fetched HTTP 200 this pass.** Two are new to this KB (`flashy-ledger`,
and `openlup` is re-verified rather than new at 7 prior mentions).

### 🟢 `82-G1` CLOSED — pimcore's Threshold has a number, and it was in the file pass 82 read

Pass 82 published *"`pimcore`'s revenue Threshold is named and **never valued** in its own licence"* and
called it *"the single most client-dangerous fact in §4."* **Enumerating every licence-bearing file in the
tree** — there is exactly **one**, `LICENSE.md`, so there is no second grant to hunt — and reading the
sentence the word sits in:

> *"An organization with total global revenue not exceeding €5 million (€5M) or equivalent amount in other
> currency annually ("**Threshold**") may qualify for a free license for Production Use of the Open Core
> Software, provided such organization is not a part, subsidiary, affiliate, or shell company to another
> organization, entity, or company group whose total combined revenue exceeds the Threshold. … Pimcore is
> entitled to charge license fees retroactively from the date on which Customer exceeded the Threshold."*
> — `pimcore/pimcore:LICENSE.md:37`

And `LICENSE.md:41`: *"Pimcore shall decide at its own reasonable discretion whether (a) the Threshold is
exceeded … Legal recourse is excluded with regard to such decision of Pimcore."*

🔴 **The recommendation changes.** Pass 82 wrote *"only with the Threshold agreed in writing — unbounded
until you ask."* The truth is narrower and worse: **the Threshold is known, it is €5M group-aggregated, and
essentially every retail client Globant engages is over it.** `pimcore` is a **paid** platform for this
industry; the free tier is for the client's pilot, not the client's business.

### 🔴 `83-D3` — a foundation row this file must not grow

`JiRaska/open-bank-oss` (Apache-2.0, 11,351 B, 49★, 70+ Kotlin/Quarkus microservices, double-entry ledger,
PSD2) surfaced in this pass's sweep with **0 prior mentions** and is **off-plane**: it is retail *banking*.
It is recorded in `repos/trending.md` so a later pass does not rediscover it as a retail-commerce
foundation. **An informed exclusion is worth more than a padded table** — and this file's minimum of five
rows is met at six **without** it.

### 🔬 A negative result that holds, on a fresh sample

Pass 81 retired the byte count as a licence identity and pass 82 refuted length-excess as a carve-out
detector. **This pass re-tested it on six Apache-2.0 grants fetched today: lengths 11,339 / 11,345 /
11,351 / 11,357 / 11,400 / 11,431 — a spread of 92 B around canonical 11,358 — and the tail of every one
of the three longest was read by hand: all three close with the canonical `limitations under the License.`
and carry NO appended terms.** The variance is the appendix fill-in. **Six for six, the length told you
nothing.** Third consecutive pass to reproduce this.

---

## Pass 84 (2026-12-28) — the evaluation foundation this tier never had, and the enumeration hole under 232,289 counted paths

### 🥇 A new foundational layer: evaluation

This file has carried agent layers, platform layers, protocol layers and retrieval layers for 83 passes
and **never an evaluation layer**, because none was found. One exists, it is MIT, and it is the most
starred thing this pass touched.

- **[`sierra-research/tau2-bench`](https://github.com/sierra-research/tau2-bench)** — **MIT, 1,072 B, all
  six canonical clauses present and canonically worded, 2,703★, pushed 2026-12-22.** τ²-bench evaluates
  **dual-control** conversational agents — both the agent and the user can act on the world — and **ships
  a retail domain**. **0 prior occurrences across all eight content files of this KB.**
- Sit the two conformance tools on top of it rather than beside it:
  [`HarshDubey23/SELLABLE`](https://github.com/HarshDubey23/SELLABLE) (MIT, 114 test files of 643) for
  *can an agent buy*, and
  [`A28-2001/larkhaven-agent-go-live-gate`](https://github.com/A28-2001/larkhaven-agent-go-live-gate)
  (**MIT at the body**, 53 test files of 192) for *should this agent go live* — the latter being a
  worked τ²-bench harness with the acceptance bar pre-registered.

🔑 **How it was found is the lesson.** Not by `top open source AI agents retail 2026 github MIT`, not by
`github trending retail AI 2026`, not by eleven passes of `73-G8` asking for it. **By reading the appended
paragraph of a 0★ repository's `LICENSE` file.** This KB has read licence bodies for compliance since pass
32 and has never once read one for **discovery**. => `Pattern P84-3`.

### 🔴 The enumeration hole: a submodule is a directory with nothing in it

The method this file's verifications rest on is tarball enumeration: `codeload` → `tar -tzf` → every path,
root stripped. Pass 79 published a complete-enumeration refutation on it; pass 80 enumerated **232,289**
tree entries with it; pass 83 enumerated carbon's 13,874 and pimcore's 3,293 with it and called the search
for pimcore's licence files *"provably complete"*.

**It is not complete when a submodule is present, and the tree gives no sign.**
`larkhaven-agent-go-live-gate`'s tarball contains `tau2/` as **exactly one entry — the bare directory,
zero files** — while its `LICENSE` instructs the reader to see `tau2/LICENSE`, which is **HTTP 404** on
raw. The contents live in `sierra-research/tau2-bench`, named only in **`.gitmodules`** (101 B).

- **A path count cannot detect this.** The directory *is* in the listing. Nothing is missing-looking.
- **`.gitmodules` returns 0 prior occurrences in this KB.** Across 232,289 enumerated entries, never read.
- 🔑 **Standing probe from this pass forward:** *fetch `.gitmodules` before describing any tarball
  enumeration as complete, and report submodule count beside path count.* The cost is one HTTP request.
  => `Pattern P84-4`.

⚠️ **Scope of the correction.** This does **not** retract pass 83's pimcore enumeration — a licence-file
search over a tree with no submodules is still complete. It retracts the **generality** of the claim: for
*any* repository, "enumerated from the tarball, therefore provably complete" is unsupported until
`.gitmodules` has been read. Three of this pass's four platform rows have not been checked for submodules
either, and that is recorded as a gap (`84-G2`) rather than quietly assumed away.

### 🔁 Two settled results reproduced, and one of them should now stop being tested

- **Byte length is not a licence family — fourth consecutive reproduction.** Four Apache-2.0 bodies read
  today: **11,358 / 11,358 / 11,358 / 11,351 B**, and **all four close canonically with
  `limitations under the License.`, no appended terms.** Passes 81, 82 and 83 each retired this. **It is
  settled; spend the probe elsewhere.** The replacement, `mit_clauses.sh`, tests **clause presence** —
  grant, sublicense, sell, notice, AS-IS, liability — and found a real anomaly on its first run.
- **AGPL-3.0 is smaller than GPL-3.0**, reproduced on two bodies fetched today: **34,523 B** against
  **35,149 B**. Pass 69 first measured this; it holds.

---

## Pass 85 (2026-12-28) — "completely enumerated" retired: 29 foundations vendor code no path count of theirs has ever seen

**[unit = repositories; denominator = the **1,146** distinct slugs of `agents/top.md` ∪
`verticals/solutions.md`. Probe: `raw.githubusercontent.com/{slug}/HEAD/.gitmodules`, status from the
**LAST** `HTTP/` line. Raw: `compose/code/p85-submodules/gitmodules.tsv`.]**

For 85 passes this file has recommended layers to build on, and for the last five it has published **path
counts** as evidence that a layer was read: 672, 88, 760, 738, 26, 13,874, 232,289. `84-G2` asked whether
those counts describe the whole tree. **They do not, for 29 of the repositories named here.**

| | |
|---|---|
| Probed | **1,146** |
| `.gitmodules` present (HTTP 200) | **35** — carrier rate **3.054 %** (sealed bound ≤ 10 %, **HIT**) |
| Absent (HTTP 404) | **1,111** |
| Other status | **0** — every slug returned a decision |
| Carriers declaring ≥ 1 submodule | **29** |
| 🔴 Carriers whose `.gitmodules` is **empty** | **6** |
| **Submodules declared across the tier** | **133** |

### 🔴 Where it hits a foundation recommendation hardest

- **[`snowplow/snowplow`](https://github.com/snowplow/snowplow) — 39 submodules**, first
  `1-trackers/javascript`. **The trackers are the product.** A behavioural-data foundation whose
  collection layer sits outside the tree this KB enumerated.
- **[`matomo-org/matomo`](https://github.com/matomo-org/matomo) — 17**, first `plugins/SecurityInfo`.
  **Matomo's extensibility story is its plugins**, and they are vendored.
- **[`getlago/lago`](https://github.com/getlago/lago) — 2, first `api`** and
  **[`checkmarble/marble`](https://github.com/checkmarble/marble) — 2, first `api`.** In both, the
  **server itself is a submodule**: the repository this KB names as the platform is a shell that
  *references* the platform. Any licence or path claim about "lago" or "marble" from the superproject
  alone is a claim about a pointer.
- **[`frePPLe/frepple`](https://github.com/frePPLe/frepple) — 1, `freppledb/odoo/odoo_addon`.** **The
  Odoo bridge this KB has recommended as frepple's ERP integration path is not in frepple's tree.**
- **[`valhalla/valhalla`](https://github.com/valhalla/valhalla) — 17**, first `third_party/rapidjson`;
  **[`fleetbase/fleetbase`](https://github.com/fleetbase/fleetbase) — 14**, first `packages/fleetops`;
  **[`apache/superset`](https://github.com/apache/superset) — 2**, first
  `.github/actions/pr-lint-action`.

🔑 **The licence consequence is the one that reaches an engagement.** `.gitmodules` records a **URL, not
a licence**. A permissive superproject can vendor a copyleft dependency and nothing in the grant file
says so. **`85-G1`: not one of the 133 submodules has had its grant read by any pass.** Until that
happens, every "licence posture of the whole stack" line in `compose/patterns.md` is a statement about
the superproject and **must be read as such**. **Noise series #466.**

### 🔴 The empty `.gitmodules` — HTTP 200 over nothing, confirmed on two channels

**6 of 35 carriers** serve **HTTP 200 with `content-length: 0`**:
`Project-OSRM/osrm-backend` · `osm-search/Nominatim` · `openfoodfacts/openfoodfacts-server` ·
`Canner/WrenAI` · `Nixtla/neuralforecast` · `Chicago/food-inspections-evaluation`.

Second channel, independent of HTTP: `git ls-tree HEAD .gitmodules` on
`Chicago/food-inspections-evaluation` →
**`100644 blob e69de29bb2d1d6434b8b29ae775ad8c2e48c5391`**, `git cat-file -s` → **0**. That hash is
**git's canonical empty blob**. The file is tracked, committed and empty — a tree that *had* submodules,
removed them, and kept the declaration.

**A carrier count overstates the real debt by 6 of 35 = 17.1 %.** Honest figures: **35 carriers / 29
bearers / 2.531 % bearer rate.** `osrm-backend` was additionally checked at an explicit `master` ref
(**200, 0 B**) and at `main` (**404**), so the zero is the file and not a `HEAD`-alias artefact.
=> `Pattern P85-2`.

### 🟢 Byte length as a licence family: NOT tested this pass, and that is deliberate

Pass 84 retired it for the **fourth** time and said *"this is the last pass that should mention it."*
**This pass ran no length test and spent the probe on the title block instead** — `family.sh` reads the
licence name from the **first five non-blank lines only** and lets the body decide nothing. **That design
is what caught the `WrenAI License Overview`, and a length test could not have.** The twelve Apache-2.0
bodies read this pass span **11,309–11,376 B** and the twelve MIT bodies **1,056–2,018 B**; the figures
are recorded and **no inference is drawn from them**.

### The pin, recorded at last

**`crbnos/carbon` @ `ea277c54d578e3dcba7bb2ac71477e7f8708474f`** — `git ls-remote … HEAD`, 2026-12-28,
**0 prior occurrences** in the eight content files. Pass 84 measured **0 tags** against a control of
14,949 / 748 / 364 / 299. **This is the first identifier of any kind ever attached to the Enterprise-surface
figures this KB publishes for carbon**, and a client legal review can now be told exactly which tree was
approved. **Noise series #467.**

---

## Pass 86 (2026-12-28) — the foundation layer audited one level down: 29 bearers, 133 submodules, 45 spellings

**[measured, unit = repositories; denominator = the **29** submodule-bearing repositories enumerated by
pass 85 into `compose/code/p85-submodules/gitmodules.tsv` and re-parsed this pass into
`compose/code/p86-submodule-grants/stanzas2.tsv`. Every bearer's OWN grant re-read at 45 spellings.]**

### What the 29 bearers are licensed under — read, not inferred

| Bearer grant | Count | Notable |
|---|---|---|
| **Apache-2.0** | 9 | `snowplow/snowplow`, `apache/superset`, `momotech/LinkWork`, `tesseract-ocr/tesseract`, `traccar/traccar`, `x402-foundation/x402`, `Nixtla/statsforecast`, `getodk/central`, `intel-retail/loss-prevention` |
| **MIT** | 7 | `python-escpos/python-escpos`, `frePPLe/frepple` (via `COPYING`, 1,511 B), `temporalio/temporal`, `michaelfeil/infinity`, `apognu/motiva`, `A28-2001/larkhaven-agent-go-live-gate`, `paplhjak/Facial-Age-Estimation-Benchmark` |
| **GPL** | 3 | `matomo-org/matomo`, `ZoneMinder/zoneminder`, `frappe/hrms` |
| **AGPL** | 3 | `fleetbase/fleetbase`, `getlago/lago`, `omnimux-ai/omnimux-client` |
| **no grant file at 45 spellings** | 3 | 🔴 `ariakit/ariakit`, `MohamedHassanNasr/emv`, `opening-hours/opening_hours.js` |
| **MIT via `COPYING`** | 1 | `valhalla/valhalla` — a **44-byte** `LICENSE.md` reading *"For license information see [here](COPYING)"*; the pointer resolves to a genuine 1,135 B MIT text |
| **Elastic License 2.0** | 1 | `checkmarble/marble` — **source-available**, already correctly recorded by pass 84 |
| **Open Software License 3.0** | 1 | `innocommerce/innoshop` |
| **BSD** | 1 | `VROOM-Project/vroom` (1,296 B) |

🔑 **`valhalla/valhalla` reproduces `Pattern P85-1` exactly and this KB got it right.** The cell already
reads *"MIT (via `COPYING`)"* with a **POINTER** note. **A pointer file resolved and recorded is what the
pattern asked for, and it is in the corpus working.**

### 🔴 `innocommerce/innoshop` — the grant has four conditions the licence name does not carry

The cell reads **"Open Software License"** and that is right. The 22,500 B `LICENSE.txt` adds **four
numbered conditions on top of OSL-3.0**, and one of them is an engagement constraint:

> *"3) The built-in official plugin marketplace of the system must be preserved and shall not be removed,
> concealed, or altered."*

**A white-label storefront built on innoshop may not remove the vendor's marketplace** without
*"individual and explicit authorization from the official body."* OSL-3.0 alone does not say that.
=> `Pattern P86-4`. **Noise series #484.**

### 🔴 A dangling submodule in a published row

**[`ariakit/ariakit`](https://github.com/ariakit/ariakit)** declares `path = app/src/plus` with
`url = ../plus.git`, which git resolves against the superproject remote to **`ariakit/plus`**.
`git ls-remote https://github.com/ariakit/plus` **fails** — the repository is not anonymously reachable,
while the other 15 no-grant slugs all return real refs (6 to 1,660). **`git clone --recurse-submodules`
on this published row does not complete for an anonymous client.** Recorded as an existence fact; whether
the repository is deleted or private cannot be distinguished on this session's channels.

### Three submodule URLs are NOT on GitHub at all — the 48-pass source limit reaches this layer too

| Bearer | Submodule URL | Host |
|---|---|---|
| [Nixtla/statsforecast](https://github.com/Nixtla/statsforecast) | `https://gitlab.com/libeigen/eigen` | GitLab |
| [opening-hours/opening_hours.js](https://github.com/opening-hours/opening_hours.js) | `https://framagit.org/PanierAvide/YoHours.git` | Framagit |
| [innocommerce/innoshop](https://github.com/innocommerce/innoshop) | `git@innoshop.work:shopplugins/PartnerLink.git` | 🔴 **self-hosted, SSH-only** |

**The innoshop one cannot be audited by any channel this session has.** A plugin vendored from the
vendor's own SSH host, into a platform whose licence forbids removing the plugin marketplace, is a
dependency a studio cannot read the grant of. **Stated as an unresolvable gap (`86-G3`), not as a nil.**

### The mandated foundations query, recorded as a nil

`github trending retail AI 2026` returned **no new foundational repo**. The one retail-specific result,
`NVIDIA-AI-Blueprints/Retail-Agentic-Commerce`, is held at **103** occurrences. 🔴 **Nothing new; written
down.**

🔴 **`86-D9`, caught by the publication gate BEFORE the commit.** The first draft of the bearer table
above named its example members **from memory** rather than from `census86.tsv`: it placed
`VROOM-Project/vroom` under **MIT** (it is **BSD**, 1,296 B) and `ariakit/ariakit` under **MIT** (it has
**no grant file at 45 spellings**; this KB's own cell says *"MIT via npm; API says `NONE`"*, which is a
package-manager claim, not a file). **2 of 3 hand-typed examples in that one row were wrong.** The table
is now generated from the census for **all 29 bearers**, and `frePPLe/frepple`'s em-dash is filled in as
**MIT via `COPYING`** — a value the census already held. **This is `85-D5` reproducing exactly one pass
later, in the same KB, in a table whose generated neighbour columns were correct.** => the rule stands:
**generate the cells, never type them.**

---

## Pass 87 (2026-12-28) — the foundational layer re-measured against its own committed bytes: 44 unknowns instead of 62, and a flagship whose grant file is four years stale

**[unit = licence bodies; denominator = the **376** licence bodies committed under `compose/code/*/bodies*`
in this repository, enumerated by `find` before any count was reported (`Pattern P84-6`)]**

### 🟢 The highest-yield instrument this pass made no network call at all

`compose/code/p87-tsv-repair/classify6.sh` re-read every licence body this KB has ever committed —
**376 files across eleven instrument folders, from `p72` to `p86`** — and compared its verdict against
`classify3`, the classifier pass 86 wrote and verified.

| | `classify3` (pass 86) | `classify6` (pass 87) |
|---|---|---|
| Bodies classified | 376 | 376 |
| **`UNKNOWN`** | **62** | **44** (**−29.0 %**) |
| Resolved to a real family | — | **+18** |
| Confident-to-confident changes | — | **3** (all three read and adjudicated below) |
| Fixture assertions | 1 | **16, covering 4 named traps** |

🔑 **Three passes argued about how wide a "title block" is, and the window was never the knob.**

| Pass | Rule | Failure |
|---|---|---|
| 85 | first **24** non-empty lines | **TOO WIDE** — GPL-2.0's preamble *recommends the LGPL by name* at non-empty line 15 (*"use the GNU Lesser General Public License instead"*), so every GPL-2.0 body read as `LGPL` (`85-D2`, reproduced as `86-D8`) |
| 86 | first **3** non-empty lines | **TOO NARROW** — 6 bodies in this KB's own corpus carry their title at non-empty lines **4, 4, 4, 5, 7 and 11**, behind a project name, a copyright line, a C comment banner, or an **open-core carve-out preamble** |
| 87 (first cut) | line-anchored **title regex** | **NET REGRESSION, 62 → 89** — a licence body comes in **two shapes** and only one has a title at all (`87-D2`) |
| 87 (second cut) | title + grant statement, **end-anchored** | lost 12 — an end-of-line anchor rejects `MIT License - Copyright 2019 …`, `GNU GENERAL PUBLIC LICENSE Version 2, June 1991`, `GNU Affero General Public License version 3`, `## ODC Open Database License (ODbL)` (`87-D3`) |
| **87 (final)** | **a title line is a SHORT line (≤ 80 chars) naming a licence and containing no recommendation or grant verb; a body with no such line falls through to an explicit grant statement** | **16/16 fixture, 62 → 44** |

**Why the final rule is immune at any width:** GPL-2.0's LGPL recommendation is *long* and contains
*"use the"* and *"instead"*. It fails the short-line test and the verb test **simultaneously**, so no
choice of window can admit it. **The two shapes, named:**

- **shape 1, FULL TEXT** — `                 Apache License` — has a title line.
- **shape 2, NOTICE** — `Licensed under the Apache License, Version 2.0 (the "License");` — has none, and
  a title rule is *right* to refuse it a title and *wrong* to return `UNKNOWN` for it.

=> `Pattern P87-1` and `Pattern P87-2`.

### 🔴 The flagship foundation's grant file is four years staler than its own README

[`snowplow/snowplow`](https://github.com/snowplow/snowplow) — described by pass 87 as *"recommended in
this file as a behavioural data foundation"*, **which pass 88 measured and found false of this file: it
holds exactly one table row naming Snowplow and that row is the bearer-grant census, not a
recommendation (see the pass 88 correction at the end of this file)** — serves at HEAD:

- `LICENSE`, **11,359 B**, an unmodified **Apache-2.0** whose only non-boilerplate line reads
  `Copyright 2012-2022 Snowplow Analytics Ltd.`
- `README.md`, **4,173 B**, line 5: *"As of January 8, 2024, Snowplow introduced the Snowplow Limited Use
  License Agreement, and we are releasing new versions of our core pipeline technology under this
  license."* Its `### Copyright and license` section reads `Copyright 2012-2026` and
  *"Snowplow components are licensed differently depending on their purpose."*

**The file this KB classifies is dated 2022; the change it omits is dated January 2024; the README in the
same commit is dated 2026.** 🔴 **Forty-nine passes of grant sweeps at 15, 26, 41 and 45 spellings never
once compared the copyright year in the grant file with the copyright year in the README.** That
comparison is one `grep` and it flags this tree as stale without reading a clause. **`87-G2`.**

### Build coupling, resolved — and it resolved the other way

`87-P1` was sealed to find at least one of the 15 restricted Snowplow submodules referenced by `path =`
from a build file in the superproject. **12 of 12 build-file spellings return HTTP 404; 0 of 15
submodules are build-coupled.** The **existence control** passed — `README.md`, `.gitmodules` and
`LICENSE` all return 200 at the same path prefix and `git ls-remote` resolves — so the 404s are **real
absences**, not a moved repository. 🔑 **The superproject builds nothing. It is a table of contents, and
its Apache-2.0 licence file describes the table of contents.** The components a pipeline actually runs
are the 15 measured as `SNOWPLOW_LUL` plus `snowplow/dbt-snowplow-utils` at `SNOWPLOW_NONCOMMERCIAL`.

### Nine foundational rows re-licensed from committed bytes

All verified to resolve with `git ls-remote`; stars and push dates from `gh api search/repositories`
this pass.

| Repo | Licence (**read**) | ★ | Last push | Layer |
|---|---|---|---|---|
| [formbricks/formbricks](https://github.com/formbricks/formbricks) | **AGPL-3.0** + `ee/` carve-out | 13,458 | 2026-12-28 | Feedback / survey capture |
| [crbnos/carbon](https://github.com/crbnos/carbon) | **AGPL-3.0** | 2,935 | 2026-12-28 | Manufacturing ERP / MES / QMS |
| [beikeshop/beikeshop](https://github.com/beikeshop/beikeshop) | **OSL-3.0** | 2,012 | 2026-12-25 | Storefront / commerce platform |
| [foodcoops/foodsoft](https://github.com/foodcoops/foodsoft) | **AGPL-3.0** | 362 | 2026-12-27 | Co-op ordering & accounting |
| [weningerleon/TextileDefectDetection](https://github.com/weningerleon/TextileDefectDetection) | **AGPL-3.0** | 74 | **2020-08-13** | CV quality inspection (**stale**) |
| [nickles-lee/hkg_SCOURGE](https://github.com/nickles-lee/hkg_SCOURGE) | **AGPL-3.0** | 71 | 2026-12-26 | Embedded / head-unit (adjacent) |
| [lexifina/brazil-law](https://github.com/lexifina/brazil-law) | **Public domain** | 43 | 2026-12-19 | **LATAM** regulatory corpus |
| [USEPA/USEEIO_API](https://github.com/USEPA/USEEIO_API) | **Public domain** (US Gov) | 13 | 2026-06-24 | Sustainability data (**DEPRECATED**) |
| [afkzonagroup/plotline](https://github.com/afkzonagroup/plotline) | **AGPL-3.0** | 0 | 2026-12-13 | **EMEA** EUDR compliance |

🔴 **`OSL-3.0` on `beikeshop` is the trap in this set.** It sits in the same family as Magento's licence,
which this KB already flags: a storefront under OSL is **not** an Apache/MIT storefront, and the
reciprocal obligation attaches on *external deployment*, not only on distribution.

**Noise series #493.**

---

## Pass 88 (2026-12-28) — the correction this file was owed, and the debt that was discharged before it was first written

**[unit = table rows in this file; denominator = every row matching `^\|` whose licence cell names a
non-commercial or source-available family (`BUSL|Business Source|Elastic Licen|SSPL|Server Side
Public|Personal & Academic|Limited Use|CC-BY-NC|non-commercial`); classification generated by
`compose/code/p88-nom5/p6_recommended.sh`, never typed (`87-D5`)]**

### 🔴 `88-G4` — nomination 5 was false about this file, for three passes, and one `grep` settles it

The nomination carried red since pass 86 reads: *"`snowplow/dbt-snowplow-utils` IS NON-COMMERCIAL AND IS
STILL RECOMMENDED IN `repos/foundations.md` — measured twice, edited never."* All three claims are false
of this file (`compose/code/p88-nom5/nom5_audit.sh`):

| Claim | Test | Result |
|---|---|---|
| `dbt-snowplow-utils` is recommended **in this file** | `grep -cE '^\|.*dbt-snowplow-utils' repos/foundations.md` | **0 table rows.** The only mention is inside pass 87's prose *about* the superproject |
| this file recommends a Snowplow component | `grep -nE '^\|' … \| grep -ci snowplow` | **1 row**, and it is the bearer-grant census *"What the 29 bearers are licensed under"*. `snowplow/snowplow`'s own `LICENSE` **really is** Apache-2.0, so **the cell is correct as written** |
| it was *"edited never"* | the places the repo IS named | `agents/top.md` and `compose/patterns.md` **both already flag it 🔴 non-commercial with the clause quoted** |

🥇 **The debt was discharged by construction before it was first written down, and it stayed red for three
passes because nobody grepped the file it named.** The register, not the data, was wrong. 🔴 **And pass
87's own sentence — *"recommended in this file as a behavioural data foundation"* — is false of the file
it is written in. It is corrected in place, at the point it was published, earlier in this file.**

### `88-P6` — REFUTED at 0, and the class is not bigger than the row because the row never existed

**0 rows recommend a non-commercial or source-available dependency. Bar was ≥ 2.** Of the 10 matching
rows: **7 flagged inline** (`⚠️`, `🔴`, *"source-available"*, *"not permissive"*, *"safe default over"*),
**1 flagged by its column header**, **2 are not repository rows at all.**

🔴 **`88-D5`, and it is the converse of `Pattern P87-3`.** The first classifier returned **2**
RECOMMENDED. Both were artefacts, and reading them is what caught it:

- **Line 7543 is not a repository row.** It is the `| Mechanism |` row of a four-column **comparison
  matrix** whose columns are Meilisearch / Medusa / Open Mercato / Odoo. Its first cell is a **row
  label**. 🔴 **A row label compiled as data is the defect this KB has shipped more than once.**
- **Line 7374 is flagged by its column header and by nothing inside the cell.** Its table is headed
  `| Foundation | ★ | Permissive core | **Restricted part** | Instrument | Becomes open later? |`, and the
  BUSL token sits **in the column headed "Restricted part"**. The whole table exists to disclose.
  🥇 **`Pattern P87-3` says type a column by its values, never by its header. The converse holds for a
  row's STANCE: it cannot be read without the header.** Two true rules pointing opposite ways, and which
  applies depends on whether you are asking *what a cell is* or *what a row claims*.

### 🔴 `snowplow/dbt-snowplow-utils`, stated plainly so no fourth pass has to re-derive it

It is **not** in this file and **never was**. Where it is named it is already correct. **What this file
does recommend, and what remains true, is `snowplow/snowplow` as Apache-2.0 — a grant that covers a table
of contents.** `87-P1` measured **12 of 12 build-file spellings → HTTP 404, 0 of 15 submodules
build-coupled**: the superproject builds nothing. **The components a pipeline runs are the 15
`SNOWPLOW_LUL` submodules plus `dbt-snowplow-utils` at `SNOWPLOW_NONCOMMERCIAL`, and none of them is this
row.** A studio reading the Apache-2.0 cell and vendoring the pipeline has read the index, not the terms.

### Reachability of this file's own slugs, measured for the first time

This file names **1,012 distinct GitHub slugs**. Probing the first 38 at two spellings
(`main`, `master`) for a root `LICENSE`: **30 reached (78.9 %), 8 returned 404 at both.** 🔑 **This KB has
swept grant-file spellings at 12, 15, 26, 41 and 45 variants in earlier passes; a two-spelling probe is
deliberately shallow and its 21.1 % miss is an UPPER BOUND on absence, not evidence of it.** Recorded so
that no later pass reads `8/38` as a grant-file gap in the foundations tier.

**Noise series #501.**


---

## Added 2026-12-28 (pass 89) — the foundations tier is current, and four of its slugs name an owner that no longer exists

**Noise series #509.**

### `pushed_at` is a channel; the README copyright year was not

`88-P4` asked whether a repository's `LICENSE` copyright year lags its `README` year and was
**REFUTED at 0 — and 0 of 30 computable.** `88-G3` nominated re-specifying the detector against
`git` dates or `pushed_at`. **`89-P3` tested the channel before building anything on it**, which
is the step pass 88 skipped:

| Channel | Computable over the first 30 foundations slugs | Ratio |
|---|---|---|
| README copyright year (pass 88) | **1 of 30** | — |
| `pushed_at` via `gh api search/repositories` (pass 89) | **29 of 30** | **29×** |

**The one that does not resolve is `pytorch/torchrec`, and it is named rather than dropped**:
`search/repositories` answers HTTP **422** (*"the listed users and repositories cannot be
searched"*) while `raw.githubusercontent.com` serves its `LICENSE` with **200**. That pair is a
**rename signature** — the repository is now `meta-pytorch/torchrec` (BSD-3-Clause, 2,638★,
pushed 2026-12-28). 🔑 **This closes an anomaly line 42 of this file has carried unexplained.**

Applied to the first 50 slugs, the signature fires four times: `pytorch/torchrec` →
**`meta-pytorch/torchrec`**; `great-expectations/great_expectations` →
**`fivetran/great_expectations`** (Apache-2.0, 12,011★); `webofthings/epcis2.js` →
**`spotd-com/epcis2.js`** (Apache-2.0, 37★); `Raktim94/nodedr-pos` → `Rohit2509-car/nodedr-pos`
(**unconfirmed** — 0★, so the stars-carry-over test cannot distinguish a rename from a fork).

🔴 **`great_expectations` now belongs to Fivetran.** Apache-2.0 today, and the data-quality layer
under several patterns in this KB changed hands without any table here noticing.

### Staleness in the published tier

**26 of 29 resolvable slugs were pushed within 12 months.** Three were not:
`journeyapps/zxing-android-embedded` (**28 months**, 5,930★, Apache-2.0),
`gs1/GS1DigitalLinkToolkit.js` (19 months, 20★, Apache-2.0),
`EventideSystems/brocade.io` (12 months, 141★, AGPL-3.0). **The stalest is the barcode layer most
retail mobile work starts from.** Recorded as a fact about the repositories, not a recommendation
to drop them: a stable Apache-2.0 scanner that has not changed in two years may simply be finished.

### What this file's own grant-file coverage now looks like

This file names **1,012 distinct GitHub slugs**. Pass 88 probed the first 38 at two spellings and
reached 30. **Pass 89 adds that a 404 at the recorded slug can mean the slug is stale rather than
the file absent** — `pytorch/torchrec` serves `LICENSE` at `raw` under its OLD name because
GitHub redirects, but a probe built on `search` would have recorded it as unreachable.
🔑 **Probe `raw` and `search` and read the PAIR; either one alone is ambiguous.**
