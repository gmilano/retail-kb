---
industry: retail
region: Global
updated: 2026-12-28
---

# 🎯 AI Agents & Commerce Intelligence — Retail & Consumer

> Open source agents and engines for retail. Focus: MIT / Apache 2.0 / BSD — what Globant can build on.
> **Every row below was verified on 2026-11-21**: existence via `git ls-remote`, stars + last-push from
> the same GitHub `search/repositories` call (so the two always cross-check), and license by reading the
> actual LICENSE file wherever the API returned `NOASSERTION`. Star counts are point-in-time and are
> **not** carried forward from earlier cycles — see the corrections section for why that matters here.

## Tier 1 — Permissive, actively maintained (safe to build on)

| Agent / Engine | Repo | License | Stars | Last push | What it does |
|---|---|---|---|---|---|
| Commerce Agents | [anthropics/commerce-agents](https://github.com/anthropics/commerce-agents) | Apache-2.0 | 3,497 | 2026-11-16 | Reference blueprint for shopping **and merchant-side** agents, with worked retail, commerce, telecom and entertainment examples. The best-documented starting point for a retail agent engagement. |
| Recommenders | [recommenders-team/recommenders](https://github.com/recommenders-team/recommenders) | MIT | 22,009 | 2026-11-05 | Linux Foundation best-practice recsys: ~30 algorithms with evaluation and deployment notebooks. The reference implementation, not a toy. |
| WrenAI | [Canner/WrenAI](https://github.com/Canner/WrenAI) | **Apache-2.0 + CC-BY-4.0 (`docs/**`); AGPL-3.0 text shipped** | 18,354 | 2026-12-28 | GenBI text-to-SQL agent over warehouses. 🔴 **ROW CORRECTED pass 85.** The 2,214 B `LICENSE` is **not a grant** — it is titled `WrenAI License Overview` and is a **path→licence map**: Apache-2.0 for `core/**`/`sdk/**`/`skills/**`/`examples/**`/root, **CC BY 4.0 for `docs/**`**, and **`LICENSE-AGPL-3.0` (34,583 B) ships in the tree today** for modules "introduced in the future". The file declares the **package manifest authoritative over itself**, and **carves out the "Wren"/"WrenAI" trademarks entirely**. Passes 81–84 read these exact bytes and filed "genuine Apache-2.0". |
| Apify MCP Server | [apify/apify-mcp-server](https://github.com/apify/apify-mcp-server) | MIT | 17,199 | 2026-11-20 | Typed MCP access to competitor catalogues, pricing and product pages. The practical answer to retail's real bottleneck (see trends #3). |
| Gorse | [gorse-io/gorse](https://github.com/gorse-io/gorse) | Apache-2.0 | 9,928 | 2026-11-20 | Recommender engine with classical **and LLM rankers** plus multimodal content via embeddings. Deployable as a service, not a library. |
| StatsForecast | [Nixtla/statsforecast](https://github.com/Nixtla/statsforecast) | Apache-2.0 | 4,982 | 2026-11-19 | Fast statistical forecasting at scale. For demand planning, start here before reaching for deep learning. |
| NeuralForecast | [Nixtla/neuralforecast](https://github.com/Nixtla/neuralforecast) | Apache-2.0 | 4,318 | 2026-11-18 | Neural demand forecasting (NBEATS, NHITS, TFT). Pairs with StatsForecast as the baseline-vs-model comparison. |
| x402 | [x402-foundation/x402](https://github.com/x402-foundation/x402) | Apache-2.0 | 6,820 | 2026-11-20 | HTTP-native payments protocol — revives HTTP 402 so an agent can pay per request. Now under a foundation, not a single vendor. |
| CommerceAgentBench | [Accio-org/CommerceAgentBench](https://github.com/Accio-org/CommerceAgentBench) | Apache-2.0 | 1,310 | 2026-08-29 | Benchmarks long-horizon agents against stateful, reproducible replicas of real online stores. Use it to prove an agent works before a client does. |
| RecAI | [microsoft/RecAI](https://github.com/microsoft/RecAI) | MIT | 1,221 | 2026-01-27 | Microsoft's LLM-plus-recsys toolkit (explainable recs, conversational recs). Useful, but **no push in ~10 months** — vendor it. |
| Tracardi | [Tracardi/tracardi](https://github.com/Tracardi/tracardi) | MIT | 657 | 2026-09-22 | Open customer data platform (CDP) — profile unification and real-time segmentation. MIT confirmed by reading `LICENSE.md` (2,018 B). |
| daydreams | [daydreamsai/daydreams](https://github.com/daydreamsai/daydreams) | MIT | 628 | 2026-10-09 | Agent framework aimed at autonomous on-chain/commerce execution. |
| Wocart | [bighadj22/Wocart](https://github.com/bighadj22/Wocart) | Apache-2.0 | 426 | 2026-11-16 | AI shopping-cart layer over WooCommerce — the permissive bridge into the GPL WordPress estate. |
| eBay MCP | [YosefHayim/ebay-mcp](https://github.com/YosefHayim/ebay-mcp) | MIT | 201 | 2026-11-20 | MCP server over the eBay APIs: live marketplace pricing and listings as agent tools. |
| NVIDIA Retail Agentic Commerce | [NVIDIA-AI-Blueprints/Retail-Agentic-Commerce](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce) | Apache-2.0 | 89 | 2026-11-20 | Reference implementation of **both** ACP and UCP. Small but the only blueprint that wires the two competing protocols together. |
| Shopify UCP CLI | [Shopify/ucp-cli](https://github.com/Shopify/ucp-cli) | MIT | 84 | 2026-11-09 | Shopify's own agent shopping skill built on UCP. MIT confirmed by reading LICENSE (1,061 B). Official vendor code under a permissive license — rare and worth using. |

## Tier 2 — Real and useful, but license or staleness constrains client work

| Agent / Engine | Repo | License | Stars | Last push | Constraint |
|---|---|---|---|---|---|
| Meilisearch | [meilisearch/meilisearch](https://github.com/meilisearch/meilisearch) | **`MIT AND OpenLDAP AND BUSL-1.1`** | 59,948 | 2026-11-20 | ⚠️ **Not plain MIT.** The LICENSE (468 B) states the Enterprise Edition parts are **Business Source License 1.1** and declares that exact SPDX expression. Three earlier cycles of this file recorded it as flat "MIT". The MIT core is fine; anything EE-marked is not. Verify per-feature before building search on it. |
| Surprise | [NicolasHug/Surprise](https://github.com/NicolasHug/Surprise) | BSD-3-Clause | 6,829 | 2026-05-30 | Clean permissive recsys library, but scikit-era — explicit rating prediction only, no implicit-feedback or sequence models. Fine as a baseline. |
| RecBole | [RUCAIBox/RecBole](https://github.com/RUCAIBox/RecBole) | MIT | 4,620 | **2025-02-24** | 94 algorithms and genuinely MIT, but **dormant ~21 months**. See corrections: earlier cycles recorded a *rising* star count on a repo that had already stopped moving. |
| Trusted Agent Protocol | [visa/trusted-agent-protocol](https://github.com/visa/trusted-agent-protocol) | **Visa Developer Center Terms of Use — NOT open source** | 223 | 2025-10-28 | ⚠️ Looks adoptable (it sits under Visa's GitHub org), but `LICENSE.md` is a 398-byte pointer binding you to Visa's developer terms and product terms. **No OSS grant.** Read it as a spec; do not vendor the code. |

## Corrections to earlier cycles of this file

**The live file this replaced was the raw 2026-07-02 pipeline output, and its headline rows were not retail agents.**

- **`2No2Name/hopperOptimizations` was listed as a retail inventory agent. It is a Minecraft mod** —
  "hoppers" are an in-game item. MIT, 62★, dormant since 2022-02-27. A pure keyword collision that three
  cycles of ingest carried as retail intelligence.
- `guymorita/recommendationRaccoon` (MIT, 816★) is real but **last pushed 2020-09-11** — six years dormant.
- `criteo-research/reco-gym` (Apache-2.0, 483★) real, **dormant since 2021-07-09**.
- `LarrySnyder/stockpyl` (MIT, 185★, pushed 2026-06-10) is real, active and genuinely relevant — the one
  row of the ten that held up. The old file recorded it at 164★.

**Star counts in `rotation.json` carried fabricated growth curves.** Measured this pass against what
cycles 2, 3 and 7 recorded:

| Repo | Recorded (cycle 2 → 3 → 7) | Measured 2026-11-21 | Verdict |
|---|---|---|---|
| gorse-io/gorse | ~10.5k → 11.2k → 12.5k | **9,928** | Inflated ~26%; the curve was invented |
| RUCAIBox/RecBole | ~5.5k → 5.8k → 7.2k | **4,620**, last push 2025-02-24 | Inflated ~56% **and rising while the repo was dead** |
| Nixtla/neuralforecast | ~9k → 9.8k → 10.5k | **4,318** | Inflated ~2.4x |
| Nixtla/statsforecast | ~4.5k → 5.1k → 5.2k | **4,982** | Roughly right |
| Canner/WrenAI | ~14k → 16k → 17k | **18,354** | *Under*stated |
| meilisearch/meilisearch | ~54k → 57k → 57k | **59,948** | Understated — and the license was wrong |

A metric that rises while `last_push` does not move is the signature of an invented number, and one
`search/repositories` call returns stars and `pushed_at` together, so the cross-check is free. The bias
here is sloppiness, not a consistent direction — two of six were understated.

**Slugs that do not resolve.** Earlier cycles recorded `NVIDIA-RetailBlueprint` and
`NVIDIA-ShoppingAssistant` with star counts; neither slug resolves. The real asset is
`NVIDIA-AI-Blueprints/Retail-Agentic-Commerce` (89★, listed above). Separately, the listicle-recommended
"Open Mercato, MIT" (`openmercato/open-mercato`) returns **refs=0** — it does not exist at that slug.

*Verification method: `git ls-remote` for existence (the only reliable oracle — `search/repositories`
returns false negatives and 422s on live repos, and `curl -sI github.com` is blind through this proxy);
stars and `pushed_at` from one `search/repositories` call; licenses read from raw.githubusercontent.com
whenever the API said `NOASSERTION` or returned nothing.*

---

## Added 2026-11-22 — the product-data plane (agents that make a catalogue machine-readable)

Yesterday's pass established that the **access** layer is populated: UCP, ACP, AP2, x402 and the NVIDIA
blueprint let an agent reach a storefront and complete a purchase. This pass asked the question underneath
it: once the agent arrives, **can it tell what the product is?** The answer is where the open-source floor
stops.

### The agent-shaped layer is one repo wide — measured, not estimated

| Agent / service | Repo | License | ★ / forks | Last push | What it does |
|---|---|---|---|---|---|
| NVIDIA Retail Catalog Enrichment | [NVIDIA-AI-Blueprints/Retail-Catalog-Enrichment](https://github.com/NVIDIA-AI-Blueprints/Retail-Catalog-Enrichment) | Apache-2.0 (read, 11347 B) | 47★ / 26f | 2026-11-18 | GenAI pipeline that turns bare product images into structured catalogue copy and attributes. **The only result worldwide for `catalog enrichment ai stars:>=20`.** |
| Shopify MCP server | [GeLi2001/shopify-mcp](https://github.com/GeLi2001/shopify-mcp) | MIT | 238★ / 121f | 2026-04-05 | Typed access to Shopify Admin API (products, variants, inventory) for MCP hosts. Most-starred third-party commerce MCP server; 7 months since last push. |
| SAP Commerce (Hybris) MCP | [Emenowicz/hybris-mcp](https://github.com/Emenowicz/hybris-mcp) | MIT | 17★ / 6f | 2026-09-24 | FlexibleSearch, ImpEx, Groovy and cron access to SAP Commerce Cloud — the enterprise catalogue most Globant retail clients actually run. |
| GS1 Digital Link Resolver CE | [gs1/GS1_DigitalLink_Resolver_CE](https://github.com/gs1/GS1_DigitalLink_Resolver_CE) | Apache-2.0 (read, 11357 B) | 65★ / 45f | 2026-11-02 | Resolves a GTIN/Digital Link URI to the set of URIs for that product (spec sheet, DPP, recall, recipe). **The standards body's own reference implementation, permissively licensed and alive.** Usable directly as an agent tool: one identifier in, authoritative links out. |

**That is the whole list.** The queries that returned nothing are listed in `repos/foundations.md` under the
2026-11-22 gap section. `product description generation ai stars:>=30` → **0**.
`visual search product embedding stars:>=100` → **0**. `product taxonomy classification stars:>=50` → **0**.

### Corrections and refinements to earlier cycles of this file

- **Refinement to the 2026-11-21 "product matching / entity resolution = 0" gap.** That measurement was
  right for the *retail-specific* query and wrong as a general conclusion. Generic entity resolution is well
  equipped: [dedupeio/dedupe](https://github.com/dedupeio/dedupe) (MIT, 4531★ / 578f, last push
  2025-07-29) and [zinggAI/zingg](https://github.com/zinggAI/zingg) (AGPL-3.0, 1275★ / 178f, 2026-11-03).
  The accurate statement is: **the engines exist, the retail rule packs do not.** That is a better
  commercial position than a bare gap, and it changes the recipe — compose, do not build from zero.
- **Protocol maintenance re-measured, and it changes yesterday's picture.** Yesterday's rows carried stars
  but not last-push for the three standards. Measured today: ACP (`agentic-commerce-protocol`) 1610★,
  **last push 2026-07-18 — 127 days**; AP2 (`google-agentic-commerce/AP2`) 3283★, **last push 2026-06-17 —
  158 days**; UCP (`Universal-Commerce-Protocol/ucp`) 3516★, **last push 2026-11-21 — yesterday**. Of the
  three Apache-2.0 standards, **only Google's UCP is under active maintenance.** Protocol-neutrality via
  the NVIDIA blueprint remains the right engineering call, but do not describe ACP or AP2 to a client as
  fast-moving: they are, on the evidence of their own default branches, parked.

---

## Added 2026-11-22 (pass 2) — the store plane: agents for the register, the receipt and the shelf

The earlier section on this date added the *product-data* plane. This section adds the plane that was
missing underneath it: **the physical store**. Grep of all eight files before any search was run returned
**zero** occurrences of `planogram`, `self-checkout`, `rfid`, `computer vision`, `workforce`, `scheduling`,
`labor`, `store operations`, `task management`, `point of sale`, `kiosk`, `reverse logistics`,
`loss prevention` (1 passing mention), `fraud`, `chargeback`, `loyalty`, `customer service`, `e-invoic`,
`invoice`, `cfdi`, `nf-e` and `peppol`. Retail's own majority channel had no vocabulary in this KB at all.

### The finding that governs this whole section

**There is no store-operations agent.** The agent surface over the store is an **MCP server bolted to the
incumbent ERP/POS** — because that is where the till, the stock ledger *and* the country tax localisation
already live. Every row below was verified on 2026-11-22 by `git ls-remote` (existence) and by reading the
licence file over the raw channel (licence), with stars and last-push read the same day.

| Agent / tool | Repo | Licence (verified at source) | ★ / forks | Last push | What it actually does |
|---|---|---|---|---|---|
| Odoo MCP server | [ivnvxd/mcp-server-odoo](https://github.com/ivnvxd/mcp-server-odoo) | **MPL-2.0** (LICENSE 16725 B) | 419★ / 190f | **2026-11-22 (same day)** | The strongest store-plane agent surface found. Exposes Odoo models over MCP — which in Odoo means POS sessions, stock moves, pricelists and the `l10n_*` fiscal modules. MPL-2.0 is file-level copyleft: your own new files stay proprietary. |
| ERPNext MCP server | [rakeshgangwar/erpnext-mcp-server](https://github.com/rakeshgangwar/erpnext-mcp-server) | MIT (LICENSE 1071 B) | 131★ / 12f | 2026-04-25 | Connects an assistant to an ERPNext instance via the Frappe REST API. ERPNext carries the POS, warehouse and India GST modules. Dormant 211 days — usable, not maintained. |
| Odoo MCP (extended tools) | [hachecito/odoo-mcp-improved](https://github.com/hachecito/odoo-mcp-improved) | MIT (LICENSE 1072 B) | 49★ / 6f | 2026-11-18 | Adds sales/stock-specific tools on top of the generic Odoo MCP pattern. Small but alive. |
| Odoo SDK + MCP + skills | [marcfargas/odoo-toolbox](https://github.com/marcfargas/odoo-toolbox) | **LGPL-3.0** (LICENSE 7652 B) | 44★ / 116 refs | 2026-10-26 | TypeScript SDK, CLI and MCP server, CI-tested against live Odoo. LGPL-3.0: link dynamically and your application stays closed. |
| Frappe/ERPNext CLI + MCP | [nasroykh/foxmayn_frappe_cli](https://github.com/nasroykh/foxmayn_frappe_cli) | MIT | 16★ | 2026-11-11 | CLI, MCP server and desktop app for Frappe/ERPNext. Smallest of the set; listed because it is permissive and current. |
| Scheduling/rostering solver | [TimefoldAI/timefold-solver](https://github.com/TimefoldAI/timefold-solver) | **Apache-2.0** (LICENSE.txt 11358 B) | 1879★ / 244f | 2026-11-20 | Not an agent, but the only *maintained* engine for the shift-rostering problem retail actually has. The successor to OptaPlanner (`apache/incubator-kie-optaplanner`, 3512★, its own description now redirects elsewhere). Give an agent this as a tool rather than asking an LLM to build a roster. |
| Shelf-vision primitives | [roboflow/supervision](https://github.com/roboflow/supervision) | **MIT** (LICENSE.md 1065 B) | 51699★ / 4964f | 2026-11-20 | The permissive way to build shelf/queue vision: detector-agnostic tracking, zone counting, annotation. Pair with a non-AGPL detector — see the licence warning below. |

**Seven rows, and that is all there were.** No padding: the measured searches that returned nothing are
written down under "measured gaps" in `repos/foundations.md` rather than filled with plausible repos.

### The licence trap in this plane — read this before writing any shelf-vision proposal

[ultralytics/ultralytics](https://github.com/ultralytics/ultralytics) — 63669★, 12024 forks, pushed
2026-11-22, the default YOLO everyone reaches for — is **AGPL-3.0**. Its `LICENSE` is 34523 bytes and its
first line reads `GNU AFFERO GENERAL PUBLIC LICENSE`. Byte-for-byte the same file as
`OCA/l10n-brazil`'s. Every student shelf-monitoring repo surfaced by search is built on it, which means
**the entire visible open-source shelf-vision corpus is AGPL-derived**, and AGPL's network clause reaches a
hosted store-analytics service. The permissive route is `roboflow/supervision` (MIT) over an
Apache/MIT-licensed detector, with the Ultralytics weights and package left out of the build.

### Agent-layer measurements that came back empty (2026-11-22)

- `retail execution store audit mobile stars:>=5` → **0 results worldwide.** Store-task execution — the
  category Yoobic, Zipline and Flip sell into — has no open-source entry point at any star threshold.
- `order management fulfillment stars:>=100` → **0.** No open-source OMS above 100 stars.
- `footfall people counting retail stars:>=50` → **0.**
- `retail loss prevention theft detection stars:>=20` → **0.** Confirms cycle 8's finding with a tighter
  query; shrink has no open-source floor in either channel.

## Added 2026-11-22 (pass 3) — the retail media plane: agents that buy and sell advertising

Retail media — a retailer selling ads against its own first-party data — had
**zero mentions anywhere in this KB** before this pass ("retail media",
"advertising" and "clean room" all returned no hits across all eight files).
This section covers the agent-shaped part of it. The repository tables live in
`repos/foundations.md`; the market numbers, which vary by a factor of eight
depending on definition, live in `intel/market.md`.

### The agent layer here is two repos wide — measured, not estimated

| Agent | Repo | Licence (read at source) | refs | Last commit | What it actually does |
|---|---|---|---|---|---|
| Prebid Sales Agent | [prebid/salesagent](https://github.com/prebid/salesagent) | Apache-2.0 (10767B) | 2354 | 2026-11-23 (0d) | Server implementing the AdCP **sales-agent** role: exposes ad inventory to AI agents over **MCP and A2A**, integrates Google Ad Manager, multi-tenant isolation, 16 AdCP tools, admin UI, full campaign lifecycle from discovery to reporting |
| Setupad Sales Agent | [Setupad/salesagent](https://github.com/Setupad/salesagent) | Apache-2.0 (10767B) | 10 | 2026-10-19 (34d) | An independent second deployment of the same role — the evidence that the role has more than one implementer |

That is the entire inventory of real, licence-verified, agent-shaped retail
media code found on 2026-11-22. **Two rows, so two rows are written.** The
searches that produced nothing are listed below, because an informed gap is
information and a padded table is not.

**Read `prebid/salesagent`'s own status note before it goes in a client deck:**
*"Status: alpha. A pre-1.0 implementation of a pre-release protocol, under
active development. APIs still change between releases — `v2.0.0` introduced
breaking changes — so pin a version and expect to adapt on upgrade. It is one
of several AdCP sales-agent implementations, not a sole or canonical
reference."* The codebase is substantial and functional; the protocol under it
is not finished. It pins the `adcp` SDK exactly and enforces the pin with a CI
guard that fails on drift — copy that pattern for any pre-1.0 protocol work.

**Slug note:** `adcontextprotocol/salesagent` and `prebid/salesagent` return
identical HEAD SHAs (`dcd14d0f`) and identical ref counts (2354). By the rename
test, they are **one repository**; `prebid/salesagent` is canonical (it serves
the README, which states "maintained under Prebid.org"). Do not list both.

### The protocol under the agents, and an asymmetry worth naming

Cycle 8 mapped the agentic-*commerce* protocols (UCP, ACP, AP2, x402) and
concluded that **protocol neutrality is cheaper than betting on a winner**.
Agentic *advertising* has its own protocol layer, and the same conclusion holds
— but the two candidates are nothing like evenly matched.

| Protocol | Repo | Licence | refs | Last commit | State |
|---|---|---|---|---|---|
| **AdCP** (Ad Context Protocol) | [adcontextprotocol/adcp](https://github.com/adcontextprotocol/adcp) | Apache-2.0 (10767B) | **8610** | 2026-11-22 (0d) | Spec + SDKs, transported over **MCP and A2A**. Ships `CHARTER.md`, `IPR_POLICY.md`, `CONTRIBUTORS.md`, changesets, Dockerfile. Governance under AgenticAdvertising.org |
| **AAMP** | [IABTechLab/AAMP](https://github.com/IABTechLab/AAMP) | Apache-2.0 (11356B) | **5** | 2026-09-22 (61d) | ⚠️ The repository contains **exactly two files — `LICENSE` and `README.md` — and one commit** ("Revise section titles in README") |

Trade press in 2026 frames these as rival standards "dividing the advertising
industry", with the open question being whether they converge, coexist or
compete. On repository evidence the contest is not symmetric: one side has
8,610 refs, governance documents and commits landing during this pass; the
other has a README.

**State this precisely, because the imprecise version is wrong.** What is
measured is **GitHub presence, not the existence of a specification.** IAB Tech
Lab routinely publishes specs through its own site and working groups rather
than as repository code, so AAMP may well exist as a document that this
measurement cannot see. The decision-relevant conclusion is narrower and still
firm: **you cannot build against AAMP from GitHub today, and you can build
against AdCP today.** The AdCP FAQ states the two are **not wire-compatible**
and that implementing one does not require the other — so this is a real fork
in the road, not a layering choice.

**Falsifiable prediction, recorded so a later cycle can score it:** if AAMP is
a genuine competitor, `IABTechLab/AAMP` acquires implementation code beyond a
README before **2027-05-22**. If it is still two files then, AdCP is the only
buildable agentic-advertising protocol and should be treated as such rather
than hedged against.

### Agent-layer measurements that came back empty (2026-11-22)

| Query | Result |
|---|---|
| `gh api search/repositories q='adcp agentic advertising stars:>=5'` | **0** — a fifth measured false negative for `search/repositories` (adcp itself has 8610 refs) |
| `retail media stars:>=50` | **1**, and it is a 2020 generic ML regression repo with no licence |
| `retail media network stars:>=10` | **3**, all Windows-7/Minecraft DxDiag dumps — see below |
| `clean room advertising stars:>=50` | **0** literal |

### ⚠️ Cycle 8's Minecraft defect reproduced itself in this pass

Cycle 8's flagship finding was that `2No2Name/hopperOptimizations` — a
**Minecraft mod** about in-game hoppers — had been shipped in this very file as
retail *inventory* intelligence. Querying `retail media network stars:>=10`
today returns `dovnel/Win-7` (2015), `denman2328/Help` (2013) and
`Camus777/Minecraft` (2014): DxDiag system-information dumps in which
"Retail", "Media" and "Network" all appear as ordinary Windows vocabulary.

**Three of three hits are garbage, and all three look like plausible repos in
a results list.** The defence is not a better query; it is opening every row
before writing it. Nothing from those queries entered this KB.

---

## Added 2026-11-23 — the returns & recovery plane (agents for the reverse flow)

### The finding that governs this whole section

**The agent-shaped layer in retail's reverse flow is two repos wide, and
neither is a returns agent.** This is measured, not estimated, and the
measurement was nearly derailed by the ambiguity of the word itself:

- `returns agent` → **2464 repos, zero relevant.** The highest-starred hit
  (162★) is a Brainfuck web app that *"returns your user-agent to you"*. This
  is the single best specimen of false abundance in this knowledge base.
- `refund agent llm` → **191 repos**, and the whole top six is 141★ (a generic
  LangGraph demo), 6★, 9★, 7★, 0★, 0★.
- `customer support agent ecommerce` → **236 repos**, top result 12★ and
  unlicensed.

What exists, verified:

| Agent / repo | License | Stars | Last push | What it actually does |
|---|---|---|---|---|
| [budna-marketplace/recommerce](https://github.com/budna-marketplace/recommerce) | MIT | 16★/1f | 2026-11-09 | **Agent skills for comparing new and pre-owned items.** MIT, alive, and the only agent-shaped artifact found anywhere in the recommerce/resale layer. Small, but it is the real thing: it makes the new-vs-used trade-off an agent can reason about. |
| [Pragatheswar-72/support-agent](https://github.com/Pragatheswar-72/support-agent) | MIT | 6★/4f | 2026-07-01 | Multi-agent customer support: a LangGraph orchestrator routing to specialist agents. MIT. Useful as a *shape* for a post-purchase agent; 6★ means read it, don't depend on it. |

And one that is on-topic enough to name but cannot be used:

| Agent / repo | License | Stars | Last push | Why it is Tier 2 |
|---|---|---|---|---|
| [LikhithV02/Customer-Support-Agent](https://github.com/LikhithV02/Customer-Support-Agent) | **NONE** | 9★/2f | 2026-10-13 | Described as an agent that *"approves, denies or escalates refunds"* — precisely the decision this plane needs. **No licence ⇒ all rights reserved.** The closest thing to a refund-decision agent in open source is legally unusable. |

### The asymmetry worth naming

The reverse flow is the first plane in this KB where the **tool** layer is
strong and the **agent** layer is absent. Reverse routing has eight
permissive, actively committed solvers (see `repos/foundations.md` → Step 3,
incl. `google/or-tools` 14430★ and `PyVRP` MIT 734★), and anomaly detection has
`open-edge-platform/anomalib` at 6416★ Apache-2.0. What nobody has built is the
*agent that decides*: whether to authorise the return, what condition grade to
assign, and which disposition route is both cheapest and lawful.

That is the composable opportunity, and it is written up concretely as
Pattern 18 and Pattern 19 in `compose/patterns.md`.

### Agent-layer measurements that came back empty (2026-11-23)

- `returns agent` → 2464 repos, **0 relevant** (keyword collision).
- `refund agent llm` → 191 repos, nothing above 9★ on topic.
- `disposition engine` → **22 repos worldwide, 0 relevant.** No disposition agent.
- `takeback trade-in` → **0 repos.**
- `liquidation deadstock` → 1 repo, 0★.
- Warranty: `abdul-rafay-dev0/AssureX-Warranty-Claim-Engine` (MIT, **3★**, 2026-10-01) is the best permissive warranty-claim agent in existence. A 3★ repo is not a floor.

### ⚠️ Corrections and refinements to earlier cycles of this file

- **`anomalib` moved.** Earlier cycles of this KB discussed shelf vision as an
  AGPL-only corpus (2026-11-22, pass 2). That finding stands for *shelf*
  vision, but the escape hatch has now been located and it is permissive:
  **`open-edge-platform/anomalib`**, Apache-2.0, 6416★, pushed 2026-11-20. Note
  the owner: the old `openvinotoolkit/anomalib` slug still resolves over git
  but **422s** on the search API, which is the signature of a rename.
- **OptaPlanner's famous slug is a stub.** `apache/incubator-kie-optaplanner`
  (3512★) says in its own description that the project *"has moved"*. Where
  earlier cycles of this file reference OptaPlanner, the live targets are
  `apache/incubator-kie` (6344★) and `TimefoldAI/timefold-solver` (1879★,
  pushed 2026-11-23).

---

## Added 2026-11-23 (pass 5) — the price plane: agents that touch the number itself

**Plane opened this pass:** the price. Chosen by vocabulary probe against all
eight files *before* any web search, and the probe was unusually clean:
`elasticit`, `dynamic pric`, `competitor pric`, `price scrap`, `unit price`,
`drip pricing`, `shrinkflation`, `algorithmic collusion`, `personalized pricing`,
`clearance`, `revenue management`, `coupon`, `bundl` and `cross-sell` were all at
**literal zero** across the KB. The 19 hits for `markdown` were the *file format*;
`surveillance pricing` had exactly one mention.

> **This pass corrects two claims this KB has been carrying as settled fact.**
> See the correction notice in `repos/foundations.md` and trends #1 below.
> Both were produced by a single GitHub query each, and both are wrong as
> written. Rows here were verified on **2026-11-23**: existence via
> `git ls-remote`, stars + last push from one `search/repositories` call, and
> licence by reading the actual bytes wherever the API said `NOASSERTION` or
> `NONE`.

### Agent-facing and agent-shaped tooling on the price plane

| Agent / repo | Repo | License | Stars | Last push | Why it is here |
|---|---|---|---|---|---|
| OfferKit | [offerkit/offerkit](https://github.com/offerkit/offerkit) | **MIT** (`LICENSE` 1073 B read) | 58★ | 2026-11-20 | Agent-first, self-hostable promotion engine: coupons, gift cards, loyalty, referrals, stackable redemptions. Ships an **MCP server as a first-class surface** where every mutating endpoint declares a risk level (`safe` / `mutating` / `destructive`) so the LLM host can render the right confirmation. The only agent-native promotion engine found in open source. |
| Medusa Consumer Compliance | [zanreal-labs/medusa-consumer-compliance](https://github.com/zanreal-labs/medusa-consumer-compliance) | **MIT** (`LICENSE` 1064 B read) | 0★ | 2026-11-22 | Medusa v2 plugin implementing the **Omnibus 30-day lowest price**, unit prices, GPSR, the withdrawal function and the **personalised-pricing disclosure**. Records every price a customer could see per variant and pricing context, **never edits a recorded price**, keeps ≥400 days. The only code implementation of the price-compliance step found anywhere, at 0 stars and one day old. |
| changedetection.io | [dgtlmoon/changedetection.io](https://github.com/dgtlmoon/changedetection.io) | **Apache-2.0** (11382 B) | 35,967★ | 2026-11-22 | Website change detection with price-drop watchers and notification hooks. The practical substrate for competitor price observation, and by far the largest live repo on this plane. Surfaced under a `pricing mcp` query, not a retail one. |
| Crawlee | [apify/crawlee](https://github.com/apify/crawlee) | **Apache-2.0** | 26,521★ | 2026-11-23 | Browser-automation crawler for catalogue and price pages that defend themselves. Pairs with `apify/apify-mcp-server` (MIT, already in this file) to expose collection as agent tools. |
| Mercadona CLI | [ivorpad/mercadona-cli](https://github.com/ivorpad/mercadona-cli) | **NO LICENCE FILE** (root of `main` verified) | 338★ | 2026-10-06 | Self-described *"agent-friendly"* shopping CLI over a Spanish grocer: search products, read prices. The shape of a regional price agent — and **not usable**, because there is no grant. Listed as a shape, never as a dependency. |

### Measured: there is no retail pricing-agent boom, and the word "pricing" is contaminated

**[measured 2026-11-23]** `pricing agent created:>2026-06-01 stars:>=20` returns
**36 repos and not one retail pricing agent**: App Store PPP price updaters,
trading agents, an agent-authorization gateway, startup-advice skill packs.
`competitor monitoring stars:>=50` returns **2**, neither retail.
`price intelligence stars:>=20` returns **23**, whose two most on-topic hits are
Microsoft's dead Cortana solutions (below).

**New contamination family, and it has spread.** `pricing engine stars:>=200`
returns **6 repos** of which the top three are a Unity text-rendering engine
(`LightSideKittens/UniText`, 720★) and two **Claude/Codex marketing skill packs**
(`Yuzzyuk/marketing-os` 580★, `holy-templar/marketing-agi` 243★). Cycle 8 caught
this family polluting `ecommerce mcp`; it is now in the pricing vocabulary too.
Real, popular, and not retail pricing tooling. Excluded deliberately.

**Read the results, not the total — third confirmation, now with a ratio.**
`retail pricing` returns **4,472 repos and zero usable ones** in the top page
(student coursework from 2019–2023, a dead Magento toolkit, an API wrapper).
`markdown pricing` returns **263** of which exactly **one** is on-topic —
`topprismdata/fashion-lifecycle-pricing`, at 2★ with **no licence file**.

### Keyword collision *inside* a good repo — the new form of this trap

`pymc-labs/pymc-marketing` (Apache-2.0, 1314★, see `repos/foundations.md`) contains
`pymc_marketing/mmm/price_response.py`. Grepping the repo for *elasticity* finds it,
and it is **not retail pricing**: it models the price of a **delivered media unit**
(auction bid-up, rate-card tiers) inside the budget optimiser. The retail-relevant
module is `pymc_marketing/customer_choice/bayesian_blp.py`. Previous cycles of this
KB shipped a Minecraft hopper mod as inventory intelligence by matching on a
*repository name*; this is the same error one level down, matching on a *file name*
inside a repository that is genuinely excellent. **Read the module docstring.**

---

## Added 2026-11-23 (pass 6) — the fulfilment plane: agents that move the parcel

The five planes already in this file stop at the moment money changes hands. This pass covers
what happens next: promise a date, choose a node, pick it, hand it to a carrier, route the van,
prove it arrived. Everything below was measured on 2026-11-23 through `gh api search/repositories`,
with existence confirmed by `git ls-remote` and every licence read from the raw file, not the API field.

### The finding that governs this whole section

**The physics is solved and the commerce is empty.** Routing a vehicle — the hardest *mathematics*
on this plane — has at least ten maintained, mostly permissive implementations. Telling a shopper
when the parcel will arrive, and printing the carrier label that makes it move, have almost none.

| Step | Query run 2026-11-23 | Result |
|---|---|---|
| Promise a date (ATP) | `available to promise inventory` | 7 repos worldwide, **none above 1 star** |
| Print a carrier label | `shipping carrier label api stars:>=100` | **0** |
| Print a carrier label (shortened) | `shipping label carrier stars:>=30` | **0** |
| Track a parcel as the merchant | `tracking number carrier stars:>=50` | **0** |
| Prove delivery | `proof of delivery stars:>=30` | 2, both keyword collisions |
| Route the vehicle | `vehicle routing stars:>=200` | 16, the top six all alive |

### Tier 1 — permissive, alive, safe to build on

| Agent / repo | Repo | License | Stars | Last push | What it does |
|---|---|---|---|---|---|
| MCP Dev LATAM | https://github.com/codespar/mcp-dev-latam | MIT | 279 | 2026-11-13 | MCP servers wrapping real LATAM commerce APIs across 6 countries, including the carrier layer that measures as zero everywhere else |
| Beckn ONIX | https://github.com/beckn/beckn-onix | MIT | 101 | 2026-11-19 | Reference implementation of the Beckn network node — the stack ONDC's Open Delivery Protocol runs on |
| DPI Accelerator (Beckn ONIX) | https://github.com/GoogleCloudPlatform/dpi-accelerator-beckn-onix | Apache-2.0 | 11 | 2026-11-13 | Google Cloud's deployment accelerator for a Beckn network node |
| Shopify ActiveFulfillment | https://github.com/Shopify/active_fulfillment | MIT | 155 | 2024-09-24 | The only carrier-neutral, permissive fulfilment-service library found. **Dormant 2 years** — read it as a reference, not a dependency |
| nemlig MCP | https://github.com/kraenhansen/nemlig-mcp | MIT | 42 | 2026-10-15 | Unofficial MCP for a Danish grocery delivery service; small, but a real worked example of agent-to-delivery-slot interaction |

### Tier 2 — real and on-plane, but something blocks client work

| Agent / repo | Repo | License | Stars | Last push | The constraint |
|---|---|---|---|---|---|
| ATLAS (logistics MCP) | https://github.com/cargofy/ATLAS | **No licence file** | 20 | 2026-03-06 | The only logistics-specific MCP server found. Its README shows an Apache-2.0 badge linking to `LICENSE` — **that file returns 404 on every branch and every common filename.** Unusable until the owner adds one |
| shopper-mcp (Ozon) | https://github.com/eduard256/shopper-mcp | No licence | 94 | 2026-11-14 | Marketplace-side MCP for Ozon; no licence file |
| eCMR MCP (Skybridge) | https://github.com/cargoffer/ecmr-mcp-skybridge | No licence | 0 | 2026-05-25 | The *only* repo on GitHub matching "eCMR"; 0 stars, no licence. Recorded because its emptiness is the finding |

### ⚠️ A new form of the licence trap: the badge that points at nothing

Cycle 8 established *a short LICENSE file is a pointer, not a licence*. This pass found the next form:
**a README badge is not a licence either.** `cargofy/ATLAS` renders an Apache-2.0 shield linking to
`LICENSE`; the API reports no licence; `LICENSE`, `LICENSE.md`, `LICENSE.txt`, `COPYING` and `NOTICE`
all 404 on the default branch. A reader who trusted the badge would have shipped an unlicensed
dependency into a client estate.

The same probe ran in the other direction and corrected a reflex: **`valhalla/valhalla` reports
`NOASSERTION`** — the flag that usually means trouble — **and is plain MIT.** Its `LICENSE.md` is a
43-byte pointer reading `For license information see [here](COPYING)`, and `COPYING` is a 1,135-byte
MIT text. The API flag was a false alarm. Read the file in *both* directions; do not downgrade a repo
on an API field any more than you would upgrade one on a badge.

### ⚠️ "Fulfillment" is ambiguous *in this industry* — the third such collision this KB has hit

`fulfillment agent stars:>=30` returns 5 repos and **4 of them are Dialogflow webhook libraries**,
where "fulfillment" means the code that satisfies a chatbot *intent* — nothing to do with shipping a
parcel. This is the same failure mode as pass 4's "returns" (refunds vs. `return` statements) and
cycle 8's Minecraft hopper. The industry word and the engineering word collide, and the search channel
cannot tell them apart.

**Vocabulary that actually retrieves this plane:** `vehicle routing`, `last mile`, `order router`,
`available to promise`, `shipping label`, `parcel tracking`, `eCMR`. **Vocabulary that does not:**
`fulfillment agent`, `supply chain agent`, `delivery mcp` — the last two now return AI-security
scanners and Claude skill packs far more often than retail tooling.

### Agent-layer measurements that came back empty (2026-11-23)

Written down because an informed gap is information and silence is not:

- `logistics mcp stars:>=20` → **4 repos worldwide**. One is on-plane and unlicensed (ATLAS), one is a
  3D warehouse digital-twin demo, one is the LATAM pack, one is an African API registry.
- `supply chain agent stars:>=100` → 11, of which the top results are a security scanner
  (`NVIDIA/SkillSpector`, 27,310★) and marketing skill packs. **No autonomous supply-chain agent.**
- `delivery route planning stars:>=100` → 1, and it is a dump of a W3C report. Zero real.
- There is **no agent anywhere that promises a delivery date.** The ATP step has no agent layer
  because it has no library layer either (see `repos/foundations.md`).

## Added 2026-11-26 (pass 7) — the merchandise planning, buying & trade-funds plane

The plane upstream of price (pass 5) and fulfilment (pass 6): assortment → space → size curve →
allocation → open-to-buy → purchase order → vendor-funded promotion → claim settlement. This is the
buying office, where a retail engagement usually starts.

**Read the star counts before the descriptions.** Every agent-shaped repo in this plane was verified on
2026-11-26 via a single batched `search/repositories` call (`repo:a/b repo:c/d …`, which returns stars,
forks, last push and SPDX together, so the fields cross-check). The result is the thinnest agent layer
measured in this KB so far.

| Agent | Repo | License | Stars | Last push | What it actually is |
|---|---|---|---|---|---|
| Responsive AI Clusters in Supply Chain | https://github.com/Appointat/Responsive-AI-Clusters-in-Supply-Chain | Apache-2.0 | 40 | 2024-03-28 | Multi-agent supply-chain coordination. The highest-starred agent in the plane **and abandoned for over two and a half years**. Read as a design reference only. |
| supplypilot-agent | https://github.com/lxingwei81-ux/supplypilot-agent | MIT | 2 | 2026-09-20 | Control-tower agent: demand forecast, multi-level BOM, inventory projection, ATP allocation, procurement approval tracking. README largely in Chinese. Its own README warns the business formulas must be checked against real company policy and audit requirements. |
| agentic-supply-planning | https://github.com/kavya2693/agentic-supply-planning | MIT | 0 | 2026-10-08 | LangGraph supervisor + four agents (demand, inventory, purchase orders, workflow). Large or urgent POs pause for planner approval; every agent step is written to an audit log. Synthetic lubricants data. **The approval-gate and audit-log shape is the reusable idea here**, not the domain content. |
| trade-promotions-for-claude-code | https://github.com/Enterprise-DNA-OS/trade-promotions-for-claude-code | MIT | 0 | 2026-10-18 | A trade-promotion system that is "just a database and Claude Code": commands to propose, agree and match claims to promotions. **The only MIT-licensed trade-promotion artifact that exists.** Treat as a schema sketch, not a dependency. |
| supply-chain-agent | https://github.com/mraisback/supply-chain-agent | **NONE** | 0 | 2026-08-31 | Multi-agent demand planning / inventory / network design / procurement. **No license file → all rights reserved. Not usable, at any scale, for any client.** Listed so nobody re-finds it and assumes otherwise. |
| Supply-Chain-Demand-Agent | https://github.com/shiva-shivanibokka/Supply-Chain-Demand-Agent | **NONE** | 0 | 2026-10-08 | Agentic RAG pipeline, 30-day part demand over synthetic data. **No license file → unusable.** |
| Supply-Chain-Agent | https://github.com/praditya7/Supply-Chain-Agent | **NONE** | 0 | 2026-09-28 | Capacitated facility-location + customer-allocation agent. Its own README says it is not meant for enterprise scale. **No license file → unusable.** |

That is the whole population: **seven repos, 42 stars between them, and the only one above 2 stars has
been dead since March 2024.** Three of the seven have no license file at all.

### The licence check that produced the "NONE" rows, and why it is trustworthy

A 404 on a raw license URL is **never on its own** proof that a license is missing — that was the lesson
from the media KB, where two repos looked unlicensed because their grants sat in `license.txt`
(lower-case) and `COPYING.md`. So each "NONE" above was established with a **control request**:

- probe seven license filenames (`LICENSE`, `LICENSE.md`, `LICENSE.txt`, `license.txt`, `LICENCE`,
  `COPYING`, `COPYING.md`) across both `main` and `master` → all 404, **and**
- fetch `README.md` on the same branch → **200**.

A README that resolves while every license name 404s is not a naming-convention failure and is not
throttling: the file genuinely is not there. All five no-license repos in this pass (three agents above,
two tools in `repos/foundations.md`) were confirmed this way.

### Explicitly not written here

`nickennethmichael/Procurement-AI-Agent` appeared in web search results as a procurement agent prototype,
but **did not resolve** in `search/repositories` when queried by slug. A search-result title is not an
existence proof, so it has no row. If a later pass resolves it, add it then.

## Added 2026-11-28 (pass 8) — the fresh & perishable food plane

**Plane opened this pass:** the perishable item — the food whose identity includes a *date*. Chosen by a
~75-term bounded vocabulary probe against the whole KB before any web search: `HACCP` 0, `FSMA` 0,
`critical tracking event` 0, `key data element` 0, `best before` 0, `use by` 0, `date code` 0, `lot code` 0,
`shelf life` 0, `spoilage` 0, `allergen` 0, `nutrition` 0, `catch weight` 0, `PLU` 0, `GDST` 0,
`cold chain` 1, `perishable` 1, `expiry` 1. Against `EPCIS` **30** and `DPP` **29** — meaning this KB
already knew the *wire format* for traceability and the *product-passport* layer, and had never once looked
at the food-specific layer that rides on them. Previous planes: product-data, store, retail media, returns,
price, fulfilment, merchandise planning.

**The agent layer here is real, permissive and alive — which makes it the exception in this KB.** Six
verified agent-surface repos below, five of them permissively licensed. Every other plane this KB has opened
produced an agent tier that was unlicensed, dead, or both.

| Agent / MCP server | Repo | Licence (file read, bytes) | Stars | Default-branch commit | What it actually does |
|---|---|---|---|---|---|
| OpenFoodFacts MCP (cyanheads) | [cyanheads/openfoodfacts-mcp-server](https://github.com/cyanheads/openfoodfacts-mcp-server) | Apache-2.0 — read, 11317 B | 2★ / 1f | 2026-11-24 | **Best-licensed and most recently active.** Barcode lookup, ingredient/nutrition filtered search, side-by-side comparison, and browsing the canonical tag vocabulary. STDIO or Streamable HTTP, so it drops into an agent runtime unchanged. |
| nutri-mcp | [charliezstong/nutri-mcp](https://github.com/charliezstong/nutri-mcp) | MIT — read, 1078 B | 5★ / 1f | 2026-01-12 (pushed 2026-10-29) | Widest data coverage: Open Food Facts **plus** USDA FoodData Central and Nutritionix behind one MCP surface. Open Food Facts needs no key; USDA is optional and improves micronutrients. |
| OpenFoodFacts MCP, offline | [noot-app/openfoodfacts-mcp-server](https://github.com/noot-app/openfoodfacts-mcp-server) | MIT — read, 1060 B | 2★ / 2f | 2026-06-11 (pushed 2026-07-01) | Queries a **local Parquet copy** of the product database through DuckDB. The only one that works with no network and no rate limit — the right choice for in-store or batch use. |
| Danish food-data MCP | [borgels/mcp-server-fooddata-dk](https://github.com/borgels/mcp-server-fooddata-dk) | **ISC** — read, 3768 B | 0★ / 0f | 2026-11-21 | Open Food Facts + the **DTU Frida** national composition database. A worked example of the regional pattern: one national dataset joined to the global one. GitHub reports `NOASSERTION`; the file is ISC and permissive. |
| OpenFoodFacts MCP (caleb-conner) | [caleb-conner/open-food-facts-mcp](https://github.com/caleb-conner/open-food-facts-mcp) | MIT — read, 1082 B | 1★ / 0f | 2025-08-06 | Barcode + filtered search, and the only one that interprets **Nutri-Score, NOVA and Eco-Score** rather than returning raw fields. Enforces Open Food Facts' published rate limits in code. ~15 months since a default-branch commit. |
| EUDR compliance agent | [nohosa001-pixel/eudr-compliance-agent](https://github.com/nohosa001-pixel/eudr-compliance-agent) | MIT — read, 1094 B | 0★ / 0f | 2026-11-25 | Agent wrapper over the EU Deforestation Regulation due-diligence workflow. **Permissively licensed and committed three days before this pass** — the deadline is 32 days away (see `intel/market.md`, EMEA). Read it as a starting point, not a compliance product. |

### ⚠️ The licence pattern this plane contributes: permissive wrapper, closed engine

[Vortx-AI/eudr-plugin](https://github.com/Vortx-AI/eudr-plugin) (0★, pushed 2026-11-26) has a real
Apache-2.0 LICENSE — **953 bytes, not the usual ~11,350**. The short form is not the finding. The finding is
what the file goes on to say, verbatim:

> This licence covers THIS REPOSITORY: the plugin manifest, the skills, and the MCP server declaration. It
> does not cover the eudr.dev service those files connect to, whose runtime is closed.

**This is a new licence shape for this KB, and it generalises to all twelve industries.** Previous rules
covered a badge that promises a licence that does not exist (pass 6) and an API flag that hides one that
does. This is a licence that is *entirely real and entirely honest* and still gives you nothing: it is
scoped to the thin wrapper, and the engine behind it is proprietary. **An MCP server is exactly the shape
that makes this invisible** — the manifest and the tool declarations are the open part, and the tools call
out. Before adopting any permissively-licensed MCP server, ask what runs *behind* the tool declaration. To
this repo's credit it says so in the licence file itself; most will not.

### The 'no licence file' rows, measured not assumed

Two agent-shaped repos in this plane are **unusable for want of a licence**, checked against ten filename
spellings (`LICENSE`, `LICENSE.md`, `LICENSE.txt`, `license.txt`, `LICENCE`, `LICENCE.txt`, `COPYING`,
`COPYING.txt`, `LICENSE-MIT`, `NOTICE`) on the default branch, reading **bytes** and not status codes:
`JagjeevanAK/OpenFoodFacts-MCP` (pushed 2026-02-03) and `AbhishekKhond005/Open-Food-Facts-MCP` (pushed
2026-10-23, self-described hackathon build). Neither gets a row.

### Explicitly not written here

- **`MrBridgeHQ/open-food-facts-mcp`** was described in search results with a full feature list — read-only
  server, TypeScript, English and French docs, "not affiliated with Open Food Facts". It **does not exist**:
  `git ls-remote` returns the auth-prompt 404 signature. A detailed search-result description is not an
  existence proof, and this is the second dead slug this KB has caught being described in confident prose
  (pass 6 caught `hotwax/poorti`).
- **No official Open Food Facts MCP server.** All six above are third-party. Open Food Facts itself ships
  API clients (`openfoodfacts-dart`, Apache-2.0; `openfoodfacts-python`, **no licence file** — see
  `repos/foundations.md`), not an agent surface. If a client engagement needs one that is answerable to the
  upstream project, it does not exist and would have to be contributed.
- **No agent for the cold chain, the markdown decision, or HACCP record-keeping.** Those are measured zeros,
  written up in `repos/foundations.md` rather than guessed at here.

---

## Added 2026-11-29 (pass 9) — the search, discovery & relevance plane: agents that turn a query into a result set

Retail's highest-intent surface is the search box: the shopper who types has already decided to buy
something. Eight passes of this KB covered the protocol, the catalogue, the price, the parcel, the plan and
the perishable — and never once covered the step where a shopper's words become a ranked list of products.
The census that opened this pass is the evidence: across the 7,642 lines of this KB before today,
`typesense` 0, `solr` 0, `lucene` 0, `vespa` 0, `elasticsearch` 0, `rerank` 0, `learning to rank` 0,
`autocomplete` 0, `synonym` 0, `zero results` 0, `search relevance` 0, `query understanding` 0,
`search merchandising` 0. The only search vocabulary present was `qdrant` and `meilisearch`, both filed
under "retrieval & data layer" as generic RAG plumbing for a recommender — never as the thing a customer
actually uses.

### The finding that governs this whole section

**The agent-shaped layer on this plane is a reranking layer, and it is generic.** There is no retail
search agent. What exists is a mature, permissive toolkit for *reordering* a candidate list — and it knows
nothing about retail. Measured this pass with `search/repositories`:

- `ecommerce search relevance stars:>=100` → **0**
- `query understanding ecommerce stars:>=20` → **0**
- `product search ranking LLM stars:>=50` → **0**
- `shopping agent product discovery stars:>=100` → **0**
- `MCP server product catalog search stars:>=50` → **0**

Five zeros. The retail-specific agent does not exist; the generic reranker is excellent. That gap is the
engagement.

### Tier 1 — permissive, alive, safe to build on

| Agent / toolkit | Repo | License | Stars | Last push | What it does on this plane |
|---|---|---|---|---|---|
| RankLLM | [castorini/rank_llm](https://github.com/castorini/rank_llm) | Apache-2.0 | 722 | 2026-11-28 | LLM listwise reranking (RankZephyr/RankVicuna family). The closest thing to an "agent that ranks products" — committing this week |
| FlagEmbedding | [FlagOpen/FlagEmbedding](https://github.com/FlagOpen/FlagEmbedding) | MIT | 12,367 | 2026-10-27 | BGE embedding + cross-encoder reranker models. The retrieval/rerank model supply for a catalogue, under the most permissive licence on this plane |
| Metarank | [metarank/metarank](https://github.com/metarank/metarank) | Apache-2.0 | 2,460 | 2026-10-06 | Low-code secondary-ranking service: feature store + LambdaMART/XGBoost over click events. The one deployable *ranking service*, not a library |
| Infinity (serving) | [michaelfeil/infinity](https://github.com/michaelfeil/infinity) | MIT | 2,993 | 2026-11-12 | High-throughput serving for embedding and reranker models. The piece that makes the two rows above affordable at catalogue scale |
| Pyserini | [castorini/pyserini](https://github.com/castorini/pyserini) | Apache-2.0 | 2,239 | 2026-11-28 | Reproducible IR toolkit — sparse + dense + hybrid with real evaluation. Use it to prove a ranking change before shipping it |
| Elasticsearch LTR | [o19s/elasticsearch-learning-to-rank](https://github.com/o19s/elasticsearch-learning-to-rank) | Apache-2.0 | 1,519 | 2026-11-19 | Learning-to-rank as an engine plugin: judgment lists → feature logging → model upload. Alive again after years of looking abandoned |

### Tier 2 — real and on-plane, but something blocks client work

| Agent / toolkit | Repo | License | Stars | Last push | What blocks it |
|---|---|---|---|---|---|
| rerankers | [AnswerDotAI/rerankers](https://github.com/AnswerDotAI/rerankers) | Apache-2.0 | 1,645 | 2025-12-20 | **Dormant ~11 months.** A unified API over every reranker — excellent design, and exactly the kind of thin abstraction that rots when the models beneath it move. Pin it or vendor it |
| XERJ | [xerj-org/xerj](https://github.com/xerj-org/xerj) | Apache-2.0 (11,357 B, read) | 22,678 | 2026-11-29 | ⚠️ **Permissive wrapper, closed engine — pass 8's pattern, reproduced exactly.** The repo is genuinely Apache-2.0 and the project is an MCP-server search engine for agents with an Elasticsearch-compatible API. But its own README states the **XERJ Query-1 model crates shipped in the release binaries are proprietary and not in the public source.** Build from source and you are inside Apache-2.0; ship the release binary and you are redistributing something else |
| redis-product-search | [redis-developer/redis-product-search](https://github.com/redis-developer/redis-product-search) | BSD-3-Clause | 177 | 2025-02-25 | Vendor demo, dormant ~21 months. The **only** result for `semantic product search stars:>=100` in the world. Read it, do not depend on it |

### ⚠️ Keyword collision on this plane, and it is the fifth this KB has recorded

`superagents-lab/jev-search` (MIT, 562★, 2026-11-26) advertises "source selection, query understanding"
and ranks well for every query on this plane. It is a **web** search agent. It has no catalogue, no
facets, no inventory and no price. Not tabled.

Two different projects are also called **Infinity**: `michaelfeil/infinity` (MIT, model serving, tabled
above) and `infiniflow/infinity` (Apache-2.0, a hybrid-search database, tabled in
`repos/foundations.md`). They solve different problems at different layers. Cite the full `owner/name` in
any proposal or someone will procure the wrong one.

### Agent-layer measurements that came back empty (2026-11-29)

- **No retail search agent, under any phrasing.** The five zeros above. The sixth: `judgment list relevance`
  → **0**, and that zero *survives shortening* to two words, which is this KB's test for whether a zero is
  real or an artefact of an over-specific query.
- **No agent that explains its own ranking.** `ranking transparency disclosure platform stars:>=5` → **0**.
  See the regulatory section in `intel/trends.md`: this is the one step on the plane that EMEA and APAC law
  now explicitly require, and it is empty.
- **OpenSearch LTR has no maintained agent-facing port.** `opensearch learning to rank stars:>=10` → **1**,
  and it is `aparo/opensearch-learning-to-rank`, a 17★ fork last pushed **2022-10-03**. Four years dormant.
  OpenSearch's answer is the Search Relevance Workbench instead (`repos/foundations.md`).

### Explicitly not written here

- **Nothing about recommendation.** Recommenders are already covered in `repos/foundations.md`
  ("Recommendation & forecasting engines"). Search is a different problem: the shopper has stated intent.
  Conflating them is how a KB ends up with a recsys table and no search coverage, which is precisely the
  state this file was in before today.
- **No conversational-commerce agent rows.** Those belong to the agentic-commerce protocol plane (pass 1)
  and the LATAM checkout pattern. This section is about ranking a result set.

---

## Added 2026-11-29 (pass 10) — the packaging EPR, fee & material-reporting plane

**What this plane is.** Not the product's identity (`ESPR`/`DPP`, already held in this KB) and not its
afterlife (`repair`, `reverse logistics`, held since pass 4), but **who pays for the packaging**: register as
an obligated producer, report tonnage by material per market, pay a fee modulated by recyclability, and
evidence a recycled-content percentage. Probed before searching: `EPR` 1, `deposit return` 0,
`eco-modulation` 0, `recycled content` 0, `LCA` 0, `openLCA` 0, `Brightway` 0, `PCF` 0, `CSRD` 0,
`recyclability` 0 — against `ESPR` **22** and `DPP` **20**. *The KB had the passport and had never once
looked at the invoice.*

### The agent tier, and why it is a carbon tier rather than a packaging tier

There is **no packaging-EPR agent or MCP server in open source** — not one, under any licence. What exists
is an adjacent, healthier **emission-factor and footprint** agent tier, which matters here because
eco-modulation and recycled-content claims both reduce to *looking a factor up and defending the number*.
All licences below were **read as bytes** from the repository; stars and dates come from
`gh api search/repositories`, and the date column is **`pushed_at`, which counts a push to any branch** —
not default-branch activity (pass 8's defect #2).

| Agent / MCP server | Repo | Licence (file read, bytes) | Stars | `pushed_at` (any branch) | What it actually does |
|---|---|---|---|---|---|
| Training/inference footprint | [mlco2/codecarbon](https://github.com/mlco2/codecarbon) | **MIT** (`master/LICENSE`, 1134 B) | 1956★ / 360f | 2026-11-22 | The anchor of this tier and the only project in it with real adoption. Estimates compute emissions of your own pipelines. Not retail — but it is what lets you report the footprint of the AI you sell a retailer. |
| GenAI API footprint | [mlco2/ecologits](https://github.com/mlco2/ecologits) | **MPL-2.0** (`main/LICENSE`, 16724 B) | 364★ / 36f | 2026-11-26 | Estimates the footprint of *remote* LLM calls — the agent-workload analogue of codecarbon. **The GitHub API's `MPL-2.0` is correct here; my own detector got it wrong** (see the defect note in `repos/foundations.md`). |
| Emission-factor lookup over MCP | [greencalculus/greencalculus-mcp](https://github.com/greencalculus/greencalculus-mcp) | **MIT** (`main/LICENSE`, 1069 B) | 0★ / 0f | 2026-09-16 | 12-tool MCP server returning emission factors **with their sources** — the provenance is the whole point for a defensible claim. Zero stars; evaluate as code, not as a community. |
| GHG Protocol accounting over MCP | [agirgol/mcp-carbon-server](https://github.com/agirgol/mcp-carbon-server) | **MIT** (`main/LICENSE`, 1070 B) | 1★ / 0f | 2026-08-19 | MCP server for GHG Protocol accounting. Small and permissive. |
| CSRD climate compliance over MCP | [DasClown/climate-csrd-mcp](https://github.com/DasClown/climate-csrd-mcp) | **MIT** (`master/LICENSE`, 1085 B) | 0★ / 0f | 2026-05-14 | Gives an agent access to climate data and ESG metrics framed for EU CSRD. Six months static — a reference, not a dependency. |
| Product-carbon-footprint workspace driver | [HiQ-AI/jimu-lca-mcp](https://github.com/HiQ-AI/jimu-lca-mcp) | **Apache-2.0** (`main/LICENSE`, 11356 B — full text) | 0★ / 0f | 2026-10-27 | Local stdio MCP server driving 积木LCA 3.0 via its open API. **This is pass 8's MCP trap in its exact form: a genuine, full-text Apache-2.0 grant over a client for a closed Chinese SaaS engine.** The licence is real and conveys the wrapper only. |
| Multi-agent ESG document parsing | [ScottLogic/InferESG](https://github.com/ScottLogic/InferESG) | **MIT** (`main/LICENCE.md`, 1071 B — British spelling) | *see note* | *see note* | Multi-agent ESG document parsing from a UK consultancy. Repo confirmed to exist by `ls-remote` and its licence read from the file; **`gh api search/repositories` returned no row for it, so I have no star count or date and am not going to invent one.** |
| Emission-factor semantic matching | [Nikeandocean/carbon-factor-matcher](https://github.com/Nikeandocean/carbon-factor-matcher) | 🔴 **NO LICENCE FILE** (ten spellings, all branches) | 1★ / 0f | 2026-09-01 | LLM-powered semantic matching of spend/activity lines to emission factors — *the most directly useful idea in this tier* and it is unusable. Ships to PyPI (`carbon-factor-matcher`), which does not grant you anything. |
| CBAM declaration drafting | [samx-zh/CarbonLot](https://github.com/samx-zh/CarbonLot) | 🔴 **NO LICENCE FILE** | 0★ / 0f | 2026-07-18 | Checks shipments against EU CBAM scope and drafts declarations. Adjacent to this plane (CBAM is a border tariff, not EPR) and listed because the *shape* is right: scope test → draft filing. |

**Six of nine carry a real permissive licence (4× MIT, 1× Apache-2.0, 1× MPL-2.0), two have no licence at
all, and one cannot be measured.** That is a far healthier ratio than pass 7's buying plane — and pass 8's
rule explains why: **a public reference dataset exists to wrap.** Emission factors are published; EPR fee
schedules and tonnage filings are not. Where the dataset is public, an agent tier appears; where it is a
private filing, nothing does.

### What is explicitly NOT here

- **No EPR agent.** Searched `EPR`, `extended producer responsibility`, `packaging compliance`,
  `eco-modulation` against MCP and agent vocabulary. The platforms in this plane are *services and
  libraries* (`repos/foundations.md`), with no agent surface — and the biggest of them, the UK government's,
  is a statutory web service that will never ship one.
- **No deposit-return agent, because there is no deposit-return software.** See the EMEA gap in
  `intel/market.md`.

## Added 2026-11-30 (pass 11) — the labour obligation plane: agents for the shift, the clock and the ordinance

Pass 10 left this plane nominated and unopened: `payroll`, `time and attendance`, `fair workweek`,
`predictive scheduling` and `secure scheduling` each returned **0** occurrences in this KB, while the
*solver* side was already held (`Timefold` 24 hits, `Staffjoy` 6, Pattern 13). The virgin ground was
therefore **the law of the shift, not the optimisation of it**. All rows verified 2026-11-30: existence by
`git ls-remote` (verifier validated against a deliberate non-existent control, which returned DEAD),
stars/licence/last-push from one `search/repositories` call, and **every LICENSE file read by byte length
and first line** — which is how this pass caught a Business Source Licence sitting at the top of the
`payroll` query.

### Tier 1 — permissive, maintained, adoptable

| Agent / tool | Repo | Licence | Stars | Last push | What it actually does |
|---|---|---|---|---|---|
| kemai | [AlexandrePTJ/kemai](https://github.com/AlexandrePTJ/kemai) | MIT (1,075 B) | 111★ | 2026-11-16 | Kimai desktop client — a native front end for the AGPL Kimai time-tracking server |
| kimai_mcp | [glazperle/kimai_mcp](https://github.com/glazperle/kimai_mcp) | MIT (1,077 B) | 49★ | 2026-11-19 | MCP server for Kimai: timesheet management, projects, activities — the clock exposed as tools |
| kimai-clock | [Foraum-GmbH/kimai-clock](https://github.com/Foraum-GmbH/kimai-clock) | MIT (1,067 B) | 47★ | 2026-11-29 | macOS menu-bar app to create and manage Kimai 2 time entries from the desktop |
| biometric_integration | [KhaledBinAmir/biometric_integration](https://github.com/KhaledBinAmir/biometric_integration) | MIT (1,071 B) | 17★ | 2026-11-26 | Bridges EBKN, Suprema and ZKTeco clock hardware into Frappe HRMS; real-time or scheduled attendance sync |
| mcp-factorial | [t4dhg/mcp-factorial](https://github.com/t4dhg/mcp-factorial) | MIT (1,076 B) | 4★ | 2026-11-21 | MCP server for FactorialHR: employee directory and org structure, and it **deliberately excludes payroll** |
| jp-payroll-mcp | [kishida-devil/jp-payroll-mcp](https://github.com/kishida-devil/jp-payroll-mcp) | MIT (1,063 B) | 3★ | 2026-09-03 | Japanese payroll/social insurance: 47 prefectures' rates, withholding, standard monthly remuneration, overtime premium, paid leave, minimum wage — **and returns the statutory article or administrative circular (通達) as the basis** |
| Peoplesoft-MCP | [CGSOG-JumpStarts/Peoplesoft-MCP](https://github.com/CGSOG-JumpStarts/Peoplesoft-MCP) | MIT (1,061 B) | 1★ | 2026-06-01 | Lets an assistant query and reason over a PeopleSoft HCM database |
| sevenshifts-mcp | [NoBanks/sevenshifts-mcp](https://github.com/NoBanks/sevenshifts-mcp) | MIT (1,084 B) | 0★ | 2026-05-31 | MCP server for 7shifts API v2 (restaurant scheduling + payroll); 8 tools covering company, locations, departments, users, shifts |
| 7shifts-mcp-server | [berober2003/7shifts-mcp-server](https://github.com/berober2003/7shifts-mcp-server) | MIT (1,067 B) | 0★ | 2026-07-20 | A second, independent MCP server for 7shifts scheduling and labour data |
| worker-consent-kit | [ebeirne/worker-consent-kit](https://github.com/ebeirne/worker-consent-kit) | MIT (1,068 B) | 0★ | 2026-11-26 | Reads a short English/Spanish/mixed shift-cover reply as `yes`/`no`/`conditional`/`unclear`, plus **NYC Fair Workweek extra-pay rules as code** and a scorer whose headline metric is "wrong yes = 0" |

Ten real rows. No row below was padded: the ceiling in this plane is 111★ and seven of the ten sit under 50★.

### The structural finding: this agentic layer wraps the vendor, not the statute

The legal/tax pass (legal KB, pass 18) measured an agentic layer that **organised by jurisdiction** — one
MCP server per country, each talking to a *state* endpoint (ELSTER, SEFAZ, the Indian IRP, NTA circulars),
and *none* of them wrapping Avalara, Vertex or Sovos. **This plane is the mirror image.** Here the servers
organise **by vendor**: 7shifts (twice, independently, by two authors who appear not to know of each
other), FactorialHR, PeopleSoft, Kimai (three separate clients). Exactly **one** of the ten rows encodes a
statute — `jp-payroll-mcp`, for Japan — and exactly one encodes an ordinance — `worker-consent-kit`, for
New York City.

The mechanism is the one the fleet has now measured in two directions: **where the state publishes an
addressable endpoint, the agentic layer wraps the state; where the state publishes nothing, it wraps
whichever incumbent already holds the data.** Labour scheduling law publishes no schema and no endpoint in
any jurisdiction measured this pass, so the integration surface defaults to the SaaS vendor's API.

### Two decoy classes that would have contaminated this table

- **"Workforce" has drifted to mean a fleet of AI agents.** `topic:workforce-management` (477 repos) now
  returns [momotech/LinkWork](https://github.com/momotech/LinkWork) (Apache-2.0, 124★, "enterprise AI
  workforce platform — containerized roles, declarative skills") and
  [yangyunice/WorkMesh](https://github.com/yangyunice/WorkMesh) (MIT, 95★, "AI-era employment platform")
  above every tool that schedules actual store staff. Both are real, permissive and maintained; neither
  rosters a human. A naive count of "retail workforce supply" is inflated by them.
- **"MIT" in a repo name is a university, not a licence.**
  `abusufyanvu/6S191_MIT_DeepLearning` (275★) ranked in the top three of **both** `time attendance` and
  `predictive scheduling`. It is MIT's 6.S191 deep-learning course. A pipeline that reads the licence from
  the repo name would have tabulated it twice.

Two previously recorded decoys also resurfaced here, confirming them across industries:
`Sfedfcv/redesigned-pancake` (284★, no licence — the legal KB established its entire content is a pasted
GitHub documentation page) ranked **6th on `employee scheduling`**, and
`ManojKumarPatnaik/Major-project-list` (266★) ranked 7th. Both were first caught in a different industry on
a different query. In an empty plane, star-ordering reliably surfaces foreign material — third and fourth
confirmations.

---

## Added 2026-12-01 (pass 12) — the storefront accessibility & inclusive-commerce tier

> **Why this tier exists.** Before this pass the string `accessibility` appeared in **zero** of this KB's
> eight files. Yet it is the only obligation in retail that attaches *directly to the storefront markup
> Globant writes* — and in the EU it has been enforceable law since 28 June 2025, with a French court
> injunction against Carrefour in June 2026. Every row below was measured on **2026-12-01** via
> `gh api -X GET search/repositories` with a `repo:` qualifier (existence + stars + SPDX + `pushed_at` in
> one call), and every ambiguous licence was read as **bytes** from `raw.githubusercontent.com`.
> **Read the method note in `repos/trending.md` before re-running this: `curl -sI https://github.com/...`
> returns 403 for every repo in this environment and must not be used as a verifier.**

### Tier A — the conformance engines (what actually finds the defects)

| Agent / Engine | Repo | License | Stars | Last push | What it does |
|---|---|---|---|---|---|
| IBM Equal Access | [IBMa/equal-access](https://github.com/IBMa/equal-access) | **Apache-2.0** (11,362 B read) | 789 | 2026-11-13 | Rule engine + CLI + CI + browser extension. **The only permissively-licensed full conformance engine located worldwide.** Start here when the client must extend rules without publishing them. |
| Lighthouse | [GoogleChrome/lighthouse](https://github.com/GoogleChrome/lighthouse) | Apache-2.0 | 31,248 | 2026-11-25 | Permissive, ubiquitous, CI-friendly. ⚠️ Its accessibility category **embeds axe-core**, so the engine underneath is MPL-2.0. |
| axe-core | [dequelabs/axe-core](https://github.com/dequelabs/axe-core) | **MPL-2.0** | 7,938 | 2026-11-30 | The de-facto world standard engine. File-level copyleft: fine unmodified as a dependency, but a modified rule file must be published. **The most important licence fact in this plane.** |
| Accessibility Insights | [microsoft/accessibility-insights-web](https://github.com/microsoft/accessibility-insights-web) | MIT | 966 | 2026-11-03 | MIT-licensed tooling with guided manual assessments — the best of the tier for the *manual* criteria an engine cannot test. Also axe-based underneath. |
| Pa11y | [pa11y/pa11y](https://github.com/pa11y/pa11y) | **LGPL-3.0** | 4,608 | 2026-11-16 | The scriptable harness. Copyleft, but invoked as a process, so the boundary is clean. |
| Pa11y CI | [pa11y/pa11y-ci](https://github.com/pa11y/pa11y-ci) | **LGPL-3.0** | 649 | 2026-11-30 | The CI gate — crawl a sitemap, fail the build on regression. |

### Tier B — bindings and test harnesses (permissive, and where your code actually lives)

| Agent / Engine | Repo | License | Stars | Last push | Constraint / note |
|---|---|---|---|---|---|
| jest-axe | [NickColley/jest-axe](https://github.com/NickColley/jest-axe) | MIT | 1,114 | 2026-11-02 | Component-level assertions in the unit-test suite. Alive and MIT. |
| axe-core-npm | [dequelabs/axe-core-npm](https://github.com/dequelabs/axe-core-npm) | MPL-2.0 | 743 | **2026-12-01** | Official Playwright/Puppeteer/WDIO drivers. Pushed the day of measurement. |
| axe-core-maven-html | [dequelabs/axe-core-maven-html](https://github.com/dequelabs/axe-core-maven-html) | MPL-2.0 | 96 | **2026-12-01** | The JVM route — the one that matters in large retail estates. |
| axe-playwright-python | [pamelafox/axe-playwright-python](https://github.com/pamelafox/axe-playwright-python) | MIT | 31 | 2026-11-30 | Small but alive; the Python path into axe. |
| expect-axe-playwright | [Widen/expect-axe-playwright](https://github.com/Widen/expect-axe-playwright) | ISC | 24 | 2026-06-24 | Permissive matchers for Playwright. |
| axe-playwright | [abhinaba-ghosh/axe-playwright](https://github.com/abhinaba-ghosh/axe-playwright) | MIT | 234 | **2025-09-12** | ⚠️ The most-starred community binding, **dormant ~14 months**. Prefer `axe-core-npm`. |
| eslint-plugin-jsx-a11y | [jsx-eslint/eslint-plugin-jsx-a11y](https://github.com/jsx-eslint/eslint-plugin-jsx-a11y) | MIT | 3,633 | **2026-01-06** | ⚠️ Shift-left linting, **no push in 11 months**, and its ARIA-mapping dependency [A11yance/aria-query](https://github.com/A11yance/aria-query) (Apache-2.0, 308★) is **24 months dormant**. Use it, but do not treat it as current ARIA. |

### Tier C — the agentic layer (real, permissive, and almost entirely unadopted)

| Agent | Repo | License | Stars | Last push | What it does |
|---|---|---|---|---|---|
| PDF Accessibility | [ASUCICREPO/PDF_Accessibility](https://github.com/ASUCICREPO/PDF_Accessibility) | MIT | 138 | 2026-10-16 | AI remediation of PDFs: tagging, reading order, alt text. **The only artefact above 50★ in the AI-remediation tier.** Directly useful for the product manuals, size guides and warranty PDFs hanging off a retail catalogue. |
| a11y-toolkit | [kinti/a11y-toolkit](https://github.com/kinti/a11y-toolkit) | MIT (1,083 B) | 26 | **2026-11-30** | Agent skills for WCAG auditing. |
| accessibility-skills | [zivtech/accessibility-skills](https://github.com/zivtech/accessibility-skills) | **GPL-3.0** | 16 | 2026-11-27 | Agency-authored audit skills. ⚠️ Copyleft — do not vendor into a proprietary client deliverable. |
| ux-audit-skill | [paulunemoon/ux-audit-skill](https://github.com/paulunemoon/ux-audit-skill) | MIT | 14 | 2026-08-01 | Broader UX audit with an accessibility leg. |
| a11y-agent-skills | [smukh/a11y-agent-skills](https://github.com/smukh/a11y-agent-skills) | MIT | 13 | 2026-09-15 | Agent skills for a11y review. |
| Accessible Shopping (VI) | [dungnotnull/accessible-shopping-visually-impaired-agent-skill](https://github.com/dungnotnull/accessible-shopping-visually-impaired-agent-skill) | MIT (1,107 B) | 6 | 2026-07-30 | **The only retail-specific accessibility agent located worldwide** — assisted shopping for blind and low-vision users. Tiny, but it is the entire intersection of "retail" and "accessibility agent". |
| a11ytrail | [shipmindlabs/a11ytrail](https://github.com/shipmindlabs/a11ytrail) | MIT | 2 | **2026-11-24** | Audit-trail framing — the deliverable is dated evidence, not a score. The only repo in the tier whose design matches how the EAA is actually being enforced. |

**Eight rows, eight real repositories, ceiling 138★, median 14★.** Stated plainly: **this tier is
permissive and brand new, with essentially zero adoption.** Three of the eight were pushed in the eight
days before measurement, by three unrelated authors.

### Tier D — accessible storefront components (the prevention layer)

| Library | Repo | License | Stars | Last push | Note |
|---|---|---|---|---|---|
| Chakra UI | [chakra-ui/chakra-ui](https://github.com/chakra-ui/chakra-ui) | MIT | 40,760 | 2026-11-30 | Largest MIT accessible component system. |
| Headless UI | [tailwindlabs/headlessui](https://github.com/tailwindlabs/headlessui) | MIT | 28,853 | 2026-04-13 | Unstyled, accessible primitives; ~8 months since push. |
| Radix Primitives | [radix-ui/primitives](https://github.com/radix-ui/primitives) | MIT | 19,694 | 2026-10-14 | The common choice for a WCAG-ready design system. |
| React Spectrum | [adobe/react-spectrum](https://github.com/adobe/react-spectrum) | **Apache-2.0** | 16,086 | **2026-12-01** | The largest **Apache-2.0** accessible system; react-aria is the strongest a11y behaviour layer available. |
| Ariakit | [ariakit/ariakit](https://github.com/ariakit/ariakit) | **MIT via package** — API says `NONE` | 8,661 | **2026-12-01** | ⚠️ No root `LICENSE` (404), but `@ariakit/react@0.4.44` publishes as MIT on npm. The API *understates* this one. |
| Grommet | [grommet/grommet](https://github.com/grommet/grommet) | Apache-2.0 | 8,352 | 2026-11-30 | Apache-2.0 alternative with a11y as a stated goal. |
| Storefront UI | [vuestorefront/storefront-ui](https://github.com/vuestorefront/storefront-ui) | MIT (1,063 B, Alokai) | 2,823 | 2026-11-27 | **Top result for `ecommerce accessibility`.** Accessible *commerce* components — cart, quantity selector, product card — not a generic kit. |

### ⚠️ Competitive intelligence: a competitor has already published the reference demo

[PublicisSapient/accessible-ecommerce-demo](https://github.com/PublicisSapient/accessible-ecommerce-demo)
— **MIT, 30★, pushed 2026-03-27, 14 forks.** Publicis Sapient publishes a public, permissively-licensed
accessible e-commerce reference implementation. It is small and quiet, but it is a named competitor holding
the obvious credibility artefact in this plane, and Globant has no equivalent. **This is the cheapest gap
in the whole KB to close.**

### Measured gaps in this tier — searched for on 2026-12-01, genuinely not there

- **No accessibility agent returns its authority.** Not one of the eight Tier-C repos returns the WCAG
  success criterion or EN 301 549 clause alongside its finding. Passes 10 and 11 both found
  citation-returning agents in regulated planes; this plane has none, while being the plane where
  enforcement is *fix-it orders with deadlines* and therefore where dated, cited evidence **is** the product.
- **No product-image alt-text generator exists.** `alt text generation stars:>=50` → **3**, of which two
  are keyword collisions (one is a browser game, one is unlicensed and five years dead). The one real
  repo does PDFs. For a 400,000-SKU catalogue there is no open-source starting point at all.
- **No EAA conformance agent.** `european accessibility act` → **60 repositories, ceiling 6★**.
- **No machine-readable conformance generator for retail.** `accessibility conformance report` → 39;
  [GSA/openacr](https://github.com/GSA/openacr) (130★, pushed 2026-05-18) is the only serious artefact and
  its licence is **mixed** — a 2,629 B `LICENSE.md` combining US-government public domain with
  non-public-domain W3C data files. Usable, but it is not a clean SPDX grant; read it before shipping.
- **Do not count this plane with `accessibility mcp` (1,743), `topic:accessibility` (237 at ≥300★) or
  `accessibility agent stars:>=50` (125).** In agent tooling "accessibility" means the OS accessibility
  API that computer-use agents read. The number-one hit is a 45,683★ Android ad-skipper. **Inflation ≈100×.**
  See `agents/trending.md` this pass for the full trap.

## Added 2026-12-01 (pass 13) — the age-restricted sales plane: agents that decide whether this customer may buy this item

**This plane had never been opened, and the census was run before any searching.** Across the eight files
and 11,337 lines of this KB, the following strings appeared **zero** times: `age assurance`, `proof of age`,
`underage`, `age-restricted`, `age verification`, `tobacco`, `alcohol`, `vape`, `PEGI`, `eIDAS`,
`digital identity`, `mDL`, `ISO 18013`, `Challenge 25`, `EUDI`, `zero-knowledge`. Twelve passes of retail
intelligence and the duty that gates the sale itself — not the price, not the packaging, not the markup —
was absent.

**Two anchors that read non-zero were substring traps and are reported as such.** `e-mark` returned 6 hits,
and all six were `EE-marked`, `date-marking`, `machine-readable-marking` and — once —
`ccarae/claude-marketing`. `minors` returned 1 and `ID scan` returned 1, both incidental. The honest count
for this plane before this pass is **zero**.

### ⚠️ Read this before sizing this plane: the star ranking is inverted

`age verification` returns **11,895** repositories. Sorted by stars, the top of that list is **tooling built
to defeat the duty**, mixed with unrelated agent repos that match on tokenisation:

| Rank by ★ | Repo | ★ | What it actually is |
|---|---|---|---|
| 1 | `SWE-agent/mini-swe-agent` | 10,228★ | A coding agent. Matches on tokenisation, nothing to do with age |
| 2 | [zerodytrash/Simple-YouTube-Age-Restriction-Bypass](https://github.com/zerodytrash/Simple-YouTube-Age-Restriction-Bypass) | 2,467★ | **Circumvention** — bypasses YouTube age checks |
| 3 | [BryanLunduke/DoesItAgeVerify](https://github.com/BryanLunduke/DoesItAgeVerify) | 1,892★ | **Opposition tracker** — which OSes have age verification |
| 4 | [xyzeva/k-id-age-verifier](https://github.com/xyzeva/k-id-age-verifier) | 1,775★ | **Circumvention** — auto-passes k-ID checks on Discord/Twitch |
| 5 | [helloyanis/age-verification-bypass](https://github.com/helloyanis/age-verification-bypass) | 1,466★ | **Circumvention**, pushed **2026-12-01** |

A dedicated query confirms the shape: **`age verification bypass` = 49 repositories**, led by 2,467★ and
1,466★. **The circumvention ecosystem in this plane is an order of magnitude more starred than the
compliance ecosystem, and more actively pushed.** The accessibility plane in pass 12 suffered 100×
*inflation* — noise that merely crowded out signal. This is worse and different: **the highest-ranked
results are the negation of the deliverable.** A curator who sized this plane by star rank would have
written circumvention extensions into a compliance knowledge base.

**Use instead:** `topic:age-assurance` (10), `org:eu-digital-identity-wallet av` (14),
`mdoc ISO 18013-5 verifier` (9), `longfellow zk` (22), and **`sort=updated`, which is where every usable
artefact in this plane actually lives.**

### The agent layer — 10 repos, all verified, licences read as bytes

Licences below were read from `raw.githubusercontent.com` and are reported with byte length and a
`sha256` prefix, because this pass found the API label wrong or useless in three separate cases. Stars and
`pushed_at` are from `search/repositories` on 2026-12-01.

| Agent / tool | Licence (byte-read) | ★ | Push | What it decides |
|---|---|---|---|---|
| [pipe23-org/zk-age-verifier](https://github.com/pipe23-org/zk-age-verifier) | Apache-2.0 (11,391 B `5db0c5c6948e`) | 0★ | **2026-12-01** | Verifier **service** for EU age proofs — Longfellow ZK over mdoc, W3C Digital Credentials API. The relying-party side, which is the side a retailer owns |
| [keri-foundation/mdoc-interop](https://github.com/keri-foundation/mdoc-interop) | Apache-2.0 (11,340 B `655f47077955`) | 0★ | **2026-12-01** | Verifies ISO 18013-5 mdocs **and emits an evidence record naming every check that ran**. The only located artefact that treats the audit trail as the product |
| [tripledownab/tessio-verifier](https://github.com/tripledownab/tessio-verifier) | Apache-2.0 (11,282 B `ba3bfd4cbdcb`) | 4★ | **2026-12-01** | .NET relying-party verifier, OpenID4VP 1.0 with DCQL + SD-JWT. The stack most retail back-offices actually run |
| [sriharifortitude/eudicheck](https://github.com/sriharifortitude/eudicheck) | MIT (1,075 B `eb357bf29d9f`) | 0★ | 2026-11-29 | Go verifier for both credential formats — SD-JWT VC **and** mdoc. Smallest honest surface for a spike |
| [rajatslakhina/age-assurance-policy-kit](https://github.com/rajatslakhina/age-assurance-policy-kit) | MIT (1,072 B `6282068eecbe`) | 0★ | 2026-08-05 | Client-side policy distribution. Its README states the one idea this plane turns on: **"a cached age bracket is a monotone lower bound, not a value"** |
| [rajatslakhina/consent-ledger-kit](https://github.com/rajatslakhina/consent-ledger-kit) | MIT (1,072 B `6282068eecbe`) | 0★ | 2026-09-07 | Age assurance as distributed state — mergeable consent ledger (HLC + CRDT fold), multi-source reconciliation |
| [jeffersongoncalves/laravel-lgpd-minors](https://github.com/jeffersongoncalves/laravel-lgpd-minors) | MIT (1,083 B `8921b0d6704e`) | 1★ | **2026-12-01** | **Brazil ECA Digital (Lei 15.211/2025)** as code: age-assurance *results*, guardian links to 16, suspension handling |
| [jeffersongoncalves/laravel-gdpr-children](https://github.com/jeffersongoncalves/laravel-gdpr-children) | MIT (1,083 B `8921b0d6704e`) | 2★ | **2026-12-01** | GDPR Art. 8 — **member-state consent ages as data**, which is the part every EMEA rollout gets wrong |
| [jeffersongoncalves/laravel-us-privacy-minors](https://github.com/jeffersongoncalves/laravel-us-privacy-minors) | MIT (1,083 B `8921b0d6704e`) | 1★ | **2026-12-01** | US state privacy laws: age assurance, guardian links, consent before targeted advertising |
| [zhu-j-faceonlive/age-verification-api-python](https://github.com/zhu-j-faceonlive/age-verification-api-python) | MIT (1,066 B `1c3d74c46ff3`) | 0★ | 2026-07-06 | Facial **age-estimation** API (FastAPI) with liveness, on-prem. The only architecture that is lawful in Australia — see the APAC block in `intel/market.md` |

**Ten rows, ten real repositories, zero padding.** The ceiling is **4★** and the median is **0★**. That is
the lowest-adoption agent table this KB has ever published — lower than fair-workweek (pass 11) and lower
than accessibility (pass 12) — and it sits under a duty that is **already in force in 29 US states, all 27
member states, Australia and Brazil**. Four of the ten were pushed on the day of measurement by four
unrelated authors.

### The duty layer is MIT, and that inverts the shape the fleet has been seeing

[jeffersongoncalves](https://github.com/jeffersongoncalves) has published **nine** repositories in this
plane — five Laravel packages and four Filament admin plugins — covering **ECA Digital (BR), GDPR Art. 8
(EU), CCPA/CPRA minors (US-CA), US state privacy law and Quebec Law 25**, all MIT, all byte-identical
licence files (1,083 B `8921b0d6704e`), all pushed 2026-12-01. One author has produced the only
multi-regime duty layer that exists.

This is the **opposite** of the shape the automotive KB recorded in its pass 19 and the healthcare,
travel and education KBs recorded before it. There, the substrate was permissive and the domain layer was
unlicensed or AGPL. **Here the cryptographic substrate is Apache-2.0, the reference application is
EUPL-1.2 reciprocal, and the domain-duty layer is plain MIT.** The cheap path is the *domain* layer, and
the licensed-constrained piece is the thing that looks most official.

### Measurements that came back empty (searched 2026-12-01, genuinely not there)

These are declared as gaps, not omitted. An informed gap is information; silence looks like coverage.

- **`point of sale age restricted alcohol tobacco` → 0 repositories.** There is **no open-source
  age-gate for a physical till**. Retail's majority channel has nothing.
- **`odoo age restriction pos module` → 0.** The platform this fleet keeps landing on has no module for
  this duty.
- **`medusa plugin age verification` → 0**, **`vape dispensary open source ecommerce` → 0**,
  **`openfront keystone commerce` → 0**.
- **`saleor age verification` → 11, and the results are junk**: NiceHash terms of service (83★), two
  privacy policies, and a repository called `REAL-ESTATE-AGENT`. The only on-topic hit,
  `magetop/magento2-age-verification`, is 1★, **unlicensed** and last pushed **2023-03-15**.
- **`esafety social media minimum age australia` → 0 repositories.** The world's most aggressive age
  regime has produced no open-source implementation at all. See the APAC block for why that is structural.
- **`ISO 27566 age assurance` → 1**, and it is a documentation profile
  ([0PN-lab/specs](https://github.com/0PN-lab/specs), `NOASSERTION`, 2★), not an implementation.


---

## 2026-12-02 (pass 14) — the fiscal till plane: the agent layer at the point of sale

**What this plane is.** Not the B2B e-invoice (covered in cycle 8 and passes 2–3 via Peppol/EN 16931), and
not the LATAM tax-document issuance of Patterns 10–11. This is **the consumer checkout receipt as a tax
instrument**: the obligation to record, sign, report and hand over proof of a retail sale. It was virgin by
census before searching — over 12,332 KB lines, `DSFinV-K` 0, `fiscaliz*` 0, `myDATA` 0, `corrispettiv*` 0,
`ZATCA` 0, `Fatoora` 0, `RT server` 0, `fiscal printer` 0, `weights and measures` 0, and `KassenSichV`/`TSE`
exactly **2 hits, both of them warnings left by earlier passes** rather than content (see the debt
discharged in `intel/market.md`).

### The agent layer — 12 repos, licences read as bytes

Every row below had its `LICENSE` fetched from `raw.githubusercontent.com` and measured by **HTTP status +
byte size + sha256**, never by truthiness of the response body.

| Agent / MCP server | Repo | Licence (bytes, sha256 head) | Traction | Last push | What it does on this plane |
|---|---|---|---|---|---|
| mcp-fiscal-brasil | [DeHor-Labs/mcp-fiscal-brasil](https://github.com/DeHor-Labs/mcp-fiscal-brasil) | **MIT** (1070 B, `5d26779c5835`) | 450★ | 2026-11-15 | Brazilian fiscal MCP: CNPJ, NF-e, NFS-e, CT-e, SPED, eSocial, Simples Nacional. The largest agent-layer artefact on the plane. |
| mcp-dev-latam | [codespar/mcp-dev-latam](https://github.com/codespar/mcp-dev-latam) | **MIT** (1065 B, `dc026e9fafdb`) | 278★ | 2026-11-13 | MCP servers for LATAM commerce — Pix, NF-e, banking, fiscal, logistics. Multi-country, which nothing else here is. |
| receipt-ocr | [bhimrazy/receipt-ocr](https://github.com/bhimrazy/receipt-ocr) | **MIT** (1070 B, `c83eeb8f17d2`) | 766★ | 2026-11-29 | OCR engine for receipt images. The *inbound* direction — reading a receipt you were handed, not issuing one. |
| paid-tw/einvoice | [paid-tw/einvoice](https://github.com/paid-tw/einvoice) | **MIT** (1066 B, `e6d60d156efd`) | 159★ | 2026-11-27 | Taiwan unified e-invoice SDK: one vendor-agnostic interface over Amego, ECPay, ezPay **and** the Ministry of Finance platform. The best-designed abstraction on the plane. |
| norman-mcp-server | [norman-finance/norman-mcp-server](https://github.com/norman-finance/norman-mcp-server) | **MIT** (1071 B, `626152334827`) | 66★ | 2026-12-01 | Invoicing, accounting, year-end and taxes as MCP tools. German-market SME focus. |
| afip-facturacion | [alandaitch/afip-facturacion](https://github.com/alandaitch/afip-facturacion) | **MIT** (1068 B, `1fb70f5b7b26`) | 52★ | 2026-04-16 | A **Claude Code skill** for issuing Argentine electronic invoices (AFIP/ARCA Factura C). Agent-native packaging, not an SDK with an agent bolted on. |
| invoice-mcp | [mdata-group/invoice-mcp](https://github.com/mdata-group/invoice-mcp) | **MIT** (1087 B, `f796e90375cd`) | 13★ | 2026-08-19 | Queries Taiwan e-invoices through the official 發票存摺 (invoice passbook) account. |
| ksefnik | [CodeFormers-it/ksefnik](https://github.com/CodeFormers-it/ksefnik) | **MIT** (1071 B, `269a0f7f6c30`) | 13★ | 2026-05-27 | Poland **KSeF** SDK for TypeScript/Node, with bank-statement reconciliation (MT940). |
| pdf-to-einvoice | [smart-byte/pdf-to-einvoice](https://github.com/smart-byte/pdf-to-einvoice) | **MIT** (1072 B, `d9f0ebcca933`) | 4★ | 2026-12-01 | Turns an existing invoice PDF into an EN 16931 e-invoice (ZUGFeRD / Factur-X). Pushed the day of this pass. |
| conformo | [arsalmurad/conformo](https://github.com/arsalmurad/conformo) | **Apache-2.0** (11376 B, `79b981c13a90`) | 4★ | 2026-11-12 | Creates **and validates** e-invoices (XRechnung, ZUGFeRD, Factur-X, UBL). The validator half is the rarer half. |
| books-tax-mcp | [Blustripes/books-tax-mcp](https://github.com/Blustripes/books-tax-mcp) | **MIT** (1082 B, `c104fd8c1dd9`) | 1★ | 2026-11-27 | US sales-tax **nexus** checker as an MCP server. The only North America artefact on this plane, and nexus is the only question the US actually poses. |
| gst-einvoice-mcp | [411sst/gst-einvoice-mcp](https://github.com/411sst/gst-einvoice-mcp) | **MIT** (1076 B, `a7a1dafb1fe2`) | 0★ | 2026-09-16 | Indian GST invoices → government INV-01 JSON, and it reports what it could not map. Zero stars, and it is **the entire** findable Indian open-source e-invoicing agent layer. |

### Two rows that look permissive and are not — do not copy these into a SOW

| Repo | API label | What the bytes actually say | Consequence |
|---|---|---|---|
| [DoubleH10/zatca-mcp](https://github.com/DoubleH10/zatca-mcp) | `NOASSERTION` | **738 B** (`2f70333a2bcf`) containing *only* the Apache-2.0 **appendix boilerplate** — the "Licensed under the Apache License… You may obtain a copy at <URL>" per-file header, plus `Copyright 2026 Fikrah AI`. **No grant, no definitions, no patent clause.** | A `grep -i "apache license"` tabulates this as Apache-2.0. It is a *reference to* a licence, not a licence. Treat as unlicensed pending counsel. |
| [techtemplemy/mcp-myinvois](https://github.com/techtemplemy/mcp-myinvois) | `WTFPL` | Confirmed verbatim, 454 B (`b906821d6176`) — "DO WHAT THE FUCK YOU WANT TO PUBLIC LICENSE", Version 2. | Legally among the most permissive things in this KB, and **the one licence enterprise procurement will refuse on the name alone.** Budget a rewrite or an upstream relicence request, not a licence argument. |

### The measurement that defines this plane

Within **one physical till**, the component no jurisdiction certifies carries essentially all of the
open-source traction, and the component every jurisdiction certifies carries none:

| Layer of the till | Is it certified by the state? | Permissive open source, maintained in 2026 |
|---|---|---|
| Receipt **printer** (ESC/POS) | No — no jurisdiction certifies the printer | [mike42/escpos-php](https://github.com/mike42/escpos-php) MIT 2802★, [python-escpos](https://github.com/python-escpos/python-escpos) MIT 1328★ (push 2026-11-30), [receiptline](https://github.com/receiptline/receiptline) Apache-2.0 780★ — **thousands of stars** |
| Fiscal **secure element** (TSE / RT / SAT CF-e) | **Yes** — certified hardware, per-device | **Zero.** The only offerings are vendor SDK clients, all dead since 2020–2022 (see `repos/foundations.md`) |

The printer layer and the signing layer live in the same box, serve the same transaction, and face the same
demand. The only difference between them is certification.

### Measurements that came back empty (searched 2026-12-02, genuinely not there)

- **No open-source TSE, and there cannot be one.** A German TSE is a BSI-certified security module; the
  certification attaches to the device. Searching `kassensichv` (21 repos) returns vendor clients and one
  GPL-3.0 ERPNext integration — no implementation, because an open implementation would not be certified.
- **No open-source Italian Registratore Telematico.** `corrispettivi` returns 32 repos whose best entries
  are a dead portal scraper and a 2★ unlicensed reader.
- **No open Argentine `controlador fiscal`.** The query returns **3 repos, all 0★, none relevant** (they
  are Brazilian *controladoria* accounting docs — a Spanish/Portuguese false friend).
- **India**: `gst einvoice india` returns **3 repos, all 0★**. For the world's largest e-invoicing mandate by
  transaction count, the findable open agent layer is one MIT repo with no stars.

---

## 2026-12-02 (pass 15) — the landed-cost & tariff-classification plane: the arithmetic is solved, the judgement is unlicensed

**What this plane is.** Not the fiscal till of pass 14 (the domestic receipt as a tax instrument), and not the
returns re-import priced in Pattern 10. This is the **outbound/import side of a cross-border retail sale**:
which HS code the product is, what duty that implies, who is allowed to file the declaration, and who owes the
money. It became the most disrupted plane in retail during 2026, because the two largest consumer markets both
removed their low-value duty exemptions in the same year.

**Virgin by census, measured before any searching.** Across the 13,296 lines of this KB: `de minimis` **0**,
`HS code` / `harmonized system` / `tariff classification` **0**, `IOSS` **0**, `ICS2` **0**, `CPSC` **0**,
`PCI` **0**. `customs` read 5 and `rules of origin` 2 — and all seven were inspected: every one is about the
**reverse** flow (returns re-import, LATAM only, pass 4 and Pattern 10). `intel/market.md:2332` had already
nominated this plane in passing — *"a duty/landed-cost model attached to the…"* — and never opened it.

### ⚠️ Read this before the tables: this plane's supply is not a commons

Every other plane in this KB has been read with the fleet's star-and-licence method. **That method breaks here,
and it breaks in a direction that produces confident wrong answers.** Three measurements, taken over 21 repos:

| Measurement | Result | What it means |
|---|---|---|
| Highest star count on the entire plane | **4★** (`jiswin634/ai-hs-code-finder`) | There is no community consensus to inherit. Ranking by stars ranks noise. |
| Repos whose `created_at` is in 2026 | **20 of 20 measurable** (oldest **2026-03-30**) | Nothing here predates the tariff shock. There is no track record to check. |
| Repos where `created_at` == `pushed_at` | **13 of 20** | Published and never touched again — many on the day they were created. |

A plane where repo *count* is high (`search/repositories` reports **136** hits for `hs code classification`)
and traction is uniformly zero is not an immature commons. It is **a marketing surface**. The 2026 duty changes
created sudden demand for landed-cost tooling, and what filled GitHub was lead generation: three of the
MIT-licensed repos below contain **zero code files**, and others pair an Excel template with a link to the
author's hosted calculator. Confirmed by direct measurement, not inferred from tone.

**The inversion that follows, and it is the single most useful thing on this page:** on this plane, **licence
permissiveness is inversely correlated with the amount of code.**

- Of the 5 repos with **≥50 files**, only **1** carries a permissive licence file.
- Of the 5 repos with **≤6 files**, **5 of 5** are MIT — and **3 of those 5 contain no code at all.**

The repos with the engine lack the licence; the repos with the licence lack the engine. A studio that filters
for "MIT, actively pushed" and ships the top result gets a landing page.

### Tier 1 — permissive licence file, verified by bytes

Licence bytes were read from each shallow clone and recorded as **size + sha256**, never by matching the text.
Stars and dates come from `search/repositories`; tree and code-file counts from `git clone --depth 1`.

| Agent / MCP server | Repo | Licence (bytes, sha256 head) | Traction | Last push | Tree | What it does, and what it is not |
|---|---|---|---|---|---|---|
| hs-code-mcp-server | [dcd887/hs-code-mcp-server](https://github.com/dcd887/hs-code-mcp-server) | **MIT** (1063 B, `bf71f6d53e01`) | 0★ | 2026-10-10 | 9 files, 2 code, **3.0 MB with its own `data/`** | Chinese import/export tariff MCP server; README claims 8,972 tariff lines from the 2026 schedule, returning code, duty and VAT with the basis for each. **The only repo on this plane that is self-contained, permissively licensed by a real file, and ships its own authoritative dataset.** China only. |
| hscode / TARIC SDK | [hscode-info/hscode](https://github.com/hscode-info/hscode) | **MIT** (1063 B, `fab48c823eb0`) | 0★ | 2026-11-07 | 155 files, 57 code, **no `data/`** | EU TARIC classification as REST + CLI + MCP, with SDKs for 10 targets (`java/ python/ php/ dotnet/ js/ excel/ sheets/ n8n/ zapier/ make/`). **The MIT covers the client; the classifier is the hosted hscode.info service.** Its "every TARIC snapshot 2016–2026" claim describes the vendor's API, not this tree. |
| tariff-duty-mcp | [santex85/tariff-duty-mcp](https://github.com/santex85/tariff-duty-mcp) | **MIT** (1076 B, `65d5401b5fc5`) | 0★ | 2026-11-18 | 14 files, 4 code, no `data/` | US HTS + UK Trade Tariff lookup, duty by origin, landed-cost estimate. Also an API client. Its README states plainly that classification decisions rest with the customs authority — the most honest disclaimer on the plane. |
| hs-code-classifier-mcp | [OjasKord/hs-code-classifier-mcp-server](https://github.com/OjasKord/hs-code-classifier-mcp-server) | **MIT** (1078 B, `5ad1a13596a7`) | 0★ | 2026-09-07 | 25 files, 10 code | Validates a supplier-supplied code against USITC, Singapore Customs, CBSA and AU Border Force **through the third-party HSPing API**. The validation direction is the rarer and more valuable one. A Glama listing reported its status unhealthy in September 2026 (secondary, unverified). |
| apparel-hs-codes | [kobo-labs-open-source/apparel-hs-codes](https://github.com/kobo-labs-open-source/apparel-hs-codes) | **MIT** (1075 B, `c0349bafeeb7`) | 1★ | 2026-04-15 | 15 files, **11 data files**, 1 code | Open database of apparel and textile HS codes with duty rates for several countries, packaged for npm. A **data** artefact rather than a program — and on this plane data is the asset that ages slowly while the wrapper rots. |
| landed-cost (AR) | [e-ibarra/landed-cost](https://github.com/e-ibarra/landed-cost) | **MIT** (1080 B, `27daac862323`) | 0★ | 2026-10-29 | 18 files, 4 code | Browser-based Argentine import calculator: customs value, duty, **and the VAT / income-tax / gross-income *percepciones* chain**, plus an Incoterms 2020 explorer, ES/EN. **The only LATAM-specific artefact located on this plane** — and the only one that models prepayment regimes rather than just duty. |
| landed-cost (lib) | [purkat0301-sys/landed-cost](https://github.com/purkat0301-sys/landed-cost) | **MIT** (1075 B, `199d204c0046`) | 0★ | 2026-12-01 | 19 files, 6 code | Python library + CLI: duty, import VAT, fees, break-even and target price, exact decimals, CSV batch. Not published to PyPI — install from git. Pushed the day before this pass. |
| trade-customs-calc | [hanzili/trade-customs-calc](https://github.com/hanzili/trade-customs-calc) | **MIT** (1064 B, `8266b890df11`) | 0★ | 2026-11-30 | 6 files, 3 code | Zero-dependency CLI for CIF customs value, duty, landed cost per unit and air chargeable weight (167 kg/CBM). Small, readable, and does exactly one arithmetic job correctly. |
| landedcost (Go) | [theluckystrike/landedcost](https://github.com/theluckystrike/landedcost) | **MIT** (1071 B, `e98e0516b5f7`) | 0★ | 2026-08-24 | 5 files, 2 code | Go package for FOB/CIF duty calculation. The only Go artefact found on the plane. |
| marginmate-landed-cost | [Sreenivas-Sadhu-Prabhakara/marginmate-landed-cost](https://github.com/Sreenivas-Sadhu-Prabhakara/marginmate-landed-cost) | **MIT** (1079 B, `2cec76f21dfa`) | 0★ | 2026-12-02 | 11 files, 3 code | Browser-only landed cost with GST/VAT recoverability and break-even; makes no network calls, which is a genuine privacy property for cost data. Pushed the day of this pass. |
| landed-cost-calculator-excel | [HyVoid/landed-cost-calculator-excel](https://github.com/HyVoid/landed-cost-calculator-excel) | **Apache-2.0** (11345 B, `3d814e0f2c26`) | 0★ | 2026-12-02 | 30 files, 18 code | Excel template plus scripts to audit 3PL freight invoices and allocate landed cost to SKU, validating inventory COGS. Reconciliation, not classification — and reconciliation is the half that actually gets bought. Paired with the author's hosted tool. |

### Tier 2 — a real engine, and a licence that blocks client work

These are the repos with the code. **Not one of them can go into a client deliverable as it stands.**

| Repo | API label | What the bytes actually say | Tree | Why it still matters |
|---|---|---|---|---|
| [wharfe/tariff-engine](https://github.com/wharfe/tariff-engine) | **NONE** | **No licence file anywhere in the tree.** Its root `package.json` declares `"license": "MIT"` — an author's assertion with no artefact behind it, and GitHub's own SPDX field reports NONE because GitHub reads the file, not the manifest. | 163 files, 59 code, 1.55 MB | **The best architecture on the plane.** A `compiler/` (`parse-nomenclature.ts`, `clause-classifier.ts`, `rule-generator.ts`, `few-shot/`) turns HS legal notes held as `data/notes/chapter-*.md` into deterministic rules, plus a 63 KB `heading-synonyms.json`: **AI at build time, deterministic at runtime.** That is the correct shape for a decision that must be auditable and reproducible. Opening an issue asking for a `LICENSE` file is a ten-minute action with a far better payoff than reimplementing 59 modules. |
| [SteveKravchenko/tariff-engine](https://github.com/SteveKravchenko/tariff-engine) | **NONE** | Same absence. | **163 files, 59 code — identical counts to upstream** | A fork created and last pushed on the same day (2026-11-18). Listed because it is **invisible to `search/repositories` unless `fork:true` is passed** (see the instrument note below), so a harness reports this live repo as nonexistent. |
| [Mickeyzer/tariffsense](https://github.com/Mickeyzer/tariffsense) | **NONE** | No licence file. | 53 files, 15 code, **16.3 MB** | **Methodologically the most serious artefact here and the only one that shows its work**: `data/raw`, `data/processed`, `data/index` and `results/analysis_*.json` — a hybrid-retrieval classifier with a published evaluation against real US Customs rulings. Cite it as evidence that the problem is tractable; do not ship it. |
| [Pchambet/freightsight-landed-cost](https://github.com/Pchambet/freightsight-landed-cost) | `NOASSERTION` | **FSL-1.1** (4214 B, `d2f5732964ca`) — Functional Source License, which converts to MIT two years after each release. | **519 files, 459 code** — the largest codebase on the plane | Splits freight, duty and fees across invoice lines to the cent (FastAPI + PostgreSQL + Next.js). **Source-available, not open source, today.** Treat as a commercial product with the source visible. |
| [Danialpro2k04/tariffai](https://github.com/Danialpro2k04/tariffai) | **NONE** | `find -iname 'licen*'` over the whole tree returns **0**. Its `## License` heading exists and the section under it is **empty**. | 18 files, 11 code | FastAPI + Qdrant + BM25 + LangGraph over WCO schedules. **Do not read its README's `License: ODC-PDDL (Public Domain)` line as the code's licence** — that line sits in a list describing the tariff dataset the service downloads on first ingestion. See failure mode 9 below. |
| [jiswin634/ai-hs-code-finder](https://github.com/jiswin634/ai-hs-code-finder) | **NONE** | No licence file, and its root `package.json` has **no `license` key at all**. | 23 files, 11 code | Next.js UI ranking code suggestions with confidence scores. Notable only for holding **the highest star count on this entire plane: 4.** |

### Tier 3 — MIT-licensed, and not software

Each of these passes "permissive licence + pushed recently". None of them is a program.

| Repo | Licence (bytes) | Tree | What it actually is |
|---|---|---|---|
| [Nomad-nth/openbtob-mcp](https://github.com/Nomad-nth/openbtob-mcp) | **MIT** (1065 B, `cac97cffefd1`) | **3 files, 0 code files** | A README for a **hosted** MCP service (HS lookup, buyer/supplier search, sanctions screening; a free tier of 100 tool calls a day). The MIT licence governs the advertisement. |
| [AccioWork/import-duty-calculator](https://github.com/AccioWork/import-duty-calculator) | **MIT** (1062 B, `4aa1e82cf84a`) | **3 files, 0 code files** | A description of a US duty calculator with 2026 HTS data, Section 301 surcharges and MPF/HMF fees. The calculator is not in the repo. |
| [kgeyyas/landed-cost-calculator](https://github.com/kgeyyas/landed-cost-calculator) | **MIT** (1069 B, `65589b43aba3`) | **5 files, 0 code files** | A project named *netto*, whose README states the core engine is still under development. Honest, and still not a dependency. |

### ★★★ Licence-defect findings — three new species, all measured first-hand

The fleet's catalogue of licence-metadata failures gains three entries this pass, and the first is the most
dangerous one recorded so far because it defeats every text-based check.

**(7) THE MUTILATED LICENCE.**
[Alpha-Park/genpark-agentic-commerce-freight-forwarder-customs-hs-code-classifier-skill](https://github.com/Alpha-Park/genpark-agentic-commerce-freight-forwarder-customs-hs-code-classifier-skill)
— a Claude Code skill for HS classification and FTA origin auditing, published by a commercial vendor — ships a
`LICENSE` of **643 B** (`36caa28497d7`), 13 lines, headed `MIT License` and carrying a correct copyright line
and a verbatim grant paragraph. **The third paragraph is gone.** Measured on the file:

| Clause | This file | Canonical MIT on the same plane (1062–1080 B) |
|---|---|---|
| `AS IS` | **0 occurrences** | 1 |
| `WARRANTY` | **0 occurrences** | 1 |
| `LIABILITY` | **0 occurrences** | 1 |
| `MERCHANTAB` | **0 occurrences** | 1 |

The file ends mid-licence at *"copies or substantial portions of the Software."* — the entire warranty
disclaimer and limitation of liability has been deleted, roughly 420 bytes. **Every detector passes it**: it
says "MIT License", `grep -i "mit license"` matches, an SPDX text-similarity check on the grant paragraph
matches, and GitHub itself labels the repo `NOASSERTION` rather than flagging a defect. **Only the byte count
sees it.** And of all the clauses to lose, the warranty disclaimer is the one you least want missing on a tool
whose output is a customs declaration. Not copyable into a SOW; ask the vendor to restore the paragraph.

**(8) THE DEPENDENCY LICENCE HARVESTED AS THE WORK'S LICENCE — and this one caught *my own harness*.**
A first probe for "does a manifest assert a licence?" grepped `--include=*.json` recursively and reported
`wharfe/tariff-engine` as **`0BSD` / `Apache-2.0` / `BSD-3-Clause`**. All three were false. They came from
**`package-lock.json`**, which holds the licences of transitive dependencies — **6 distinct licence strings in
wharfe's lockfile, 12 in `jiswin634/ai-hs-code-finder`'s.** Re-probed with a real JSON parse against the root
`package.json`'s own `license` key, the answers are `MIT` (asserted, no file) and **absent**. A lockfile is
present in nearly every JavaScript repo and is enormous, so this failure is both easy to hit and quietly
plausible. **Parse the root manifest's own key; never grep a tree for `"license"`.**

**(9) THE DATA LICENCE READ AS THE CODE LICENCE.** `Danialpro2k04/tariffai` has no licence file at all, yet its
README contains `License: **ODC-PDDL** (Public Domain) — free for commercial use`. ODC-PDDL is the Open Data
Commons **data** dedication, and the line sits in a bullet list about the tariff nomenclature the service
auto-downloads on first ingestion — two bullets below `Auto-downloaded on first ingestion run`. **Every tool on
this plane ingests a government dataset, so every README on this plane mentions a data licence.** A harness
that scrapes the first licence-shaped string out of a README will mislabel the whole plane, and will do it in
the permissive direction.

### A refinement to an inherited rule — deep licence files, and when they are *good* news

Pass 71 established: **count licence files by location, not by existence**, because a `LICENSE` below the root
is usually a vendored dependency's and grants nothing over the work. `hscode-info/hscode` is the clean
counter-example. It has **10** licence files below the root — and all ten are **1063 B with sha256
`fab48c823eb0`, byte-identical to the root `LICENSE`**, one per SDK target directory.

So the discriminator is not depth, it is **the hash relative to the root**:

- deep licence **== root hash** → the same author applying one grant across a multi-target layout. The root
  grant governs; the count is an artefact of packaging, not of provenance.
- deep licence **!= root hash** → foreign work vendored in, and the root grant does not reach that subtree.

Pass 71's trap and this one are mirror images, and a naive recursive count gets **both** wrong in opposite
directions: it reads `strobeproof` as "licensed twice" when the work is unlicensed, and `hscode` as "vendored
dependencies, provenance unclear" when the licensing is unusually consistent. **Compare the hash to the root.**

### The MIT byte census, reproduced on a new plane

Sixteen root licence files read. MIT alone appeared in **13 distinct byte sizes between 1062 and 1080 B**, every
one a different sha256 — and **two same-size, different-hash collisions in a single pass**:

| Size | sha256 head | Repo |
|---|---|---|
| **1063 B** | `bf71f6d53e01` | dcd887/hs-code-mcp-server |
| **1063 B** | `fab48c823eb0` | hscode-info/hscode |
| **1075 B** | `199d204c0046` | purkat0301-sys/landed-cost |
| **1075 B** | `c0349bafeeb7` | kobo-labs-open-source/apparel-hs-codes |

Two pairs, same size, different bytes. Apache-2.0 landed at **11345 B** — a fourth distinct Apache size for the
fleet, after the 10733 / 11343 / 11357 B observed in media. **Hash or nothing**, now confirmed across five
industries.

### ★★★ Instrument note for the whole fleet: `search/repositories` cannot see forks

`gh api search/repositories` **works** in this session and returns stars, forks, `created_at`, `pushed_at`,
SPDX and size — correcting the stronger claim carried over from the media pass that `api.github.com` returns
403 for everything. What is true is narrower: **`gh api repos/{owner}/{repo}` is refused** for unattached
repositories, while `search/repositories` is allowed. Measured this pass:

| Channel | Result |
|---|---|
| `gh api search/repositories` | **200**, full metadata |
| `gh api repos/{owner}/{repo}` | **Refused** — "GitHub access to this repository is not enabled for this session" |
| `raw.githubusercontent.com` | **200** |
| `git ls-remote` / `git clone` | **Works** |

But there is a trap inside the channel that does work: **GitHub code search excludes forks by default.**
`repo:SteveKravchenko/tariff-engine` returns `total_count: 0`; the same query with `fork:true` returns the
repository, 163 files and all. A harness built on `search/repositories` alone reports a **live, clonable repo as
nonexistent** — and the fleet's own rule says a 404 is not a finding. **Always pass `fork:true`, and never
promote a search miss to "does not exist" without an independent `git ls-remote`.** Three negative controls
(`gmilano/definitely-not-a-real-repo-p15`, `wco/harmonized-system-official`, `taric/eu-tariff-engine`) were
correctly dead on `ls-remote`, so the liveness instrument discriminates.

### Measurements that came back empty (searched 2026-12-02, genuinely not there)

- **No open-source customs *filing* client, in any jurisdiction.** Searches for declaration submission against
  EU national systems, UK CDS or US ACE return nothing permissive. This is structural, not a gap: filing
  requires **the right to make entry**, which is a status held by a person, not a capability held by software.
  See `intel/market.md` for the gate analysis by region.
- **No open-source AEO / Trust-and-Check tooling.** Zero repos address the status the EU will require of a
  non-EU seller's representative. The requirement is a vetting process, and there is no component to write.
- **No open implementation of a national tariff schedule outside China.** `dcd887/hs-code-mcp-server` ships the
  Chinese schedule; the US, EU and UK artefacts found are all API clients. For a mandate the size of the EU's,
  the self-contained permissive supply is **one repo, and it is for another jurisdiction.**
- **Nothing for Japan or Korea.** No repo, and no usable secondary source on their thresholds either.

## 2026-12-02 (pass 16) — the stored-value, loyalty & gift-card liability plane: the gate is a number in your own ledger

**What this plane is.** Not the fiscal till of pass 14 (the receipt as a tax instrument) and not the price
plane of pass 5. This is the **money the retailer has already taken for goods it has not yet handed over**:
gift cards, e-vouchers, store credit, meal and grocery voucher cards, and loyalty points. It is simultaneously
a *liability* on the balance sheet, a possible *regulated payment instrument*, and in some jurisdictions
*property of the state*. The agent layer that touches it is therefore the only agent layer in this KB that can
create a financial-services licensing obligation by working correctly.

**Virgin by census, measured before any searching** (anchored both ends, across the 14,229 lines of this KB):
`loyalty` **6**, `voucher` **6**, `coupon` **5**, `gift-card` **1**. And literally zero for every term that
defines the plane: `stored value` **0**, `escheat` **0**, `unclaimed propert` **0**, `breakage` **0**,
`e-money` **0**, `electronic money` **0**, `money transmitter` **0**, `PSD2` **0**, `limited network` **0**,
`IFRS 15` **0**, `ASC 606` **0**, `prepaid` **0**, `reward points` **0**, `loyalty program` **0**.
**Heading hits: 0 of 19 terms.** Nothing in this file, or any other, had opened it.

### ★★★ Read this before the tables: this pass could not measure a single star, and says so

`api.github.com`, `github.com` (HTML) and `codeload.github.com` all return **HTTP 403** through this session's
proxy for any repository not attached to the session — the proxy emits the 403 itself, and `gh api` fails
identically, so it is not a credentials problem. Only `raw.githubusercontent.com` (200) and git smart-HTTP
(`ls-remote`, `clone`) work.

**Consequence: no star, fork or open-issue count was measurable, and none is published below.** Pass 15 on this
same KB published star counts; this pass cannot, and padding the column with last pass's numbers would be
fabrication. The substitute is four signals taken first-hand from `git clone --depth 1`, and on this plane they
did work the star could not do:

| Substitute signal | What it caught this pass |
|---|---|
| **Tree file count** | The best-ranked "loyalty fraud detection" repo has **3 files** — a notebook, a README and a licence. The ranking was for a student presentation. |
| **Last commit date** | The most-linked open loyalty platform artefact last moved **2019-11-13** — just over 7 years ago. |
| **Licence read as bytes** (size + sha256) | An **860-byte file named `LICENSE`** turned out to say *"All rights reserved… proprietary"*. The size anomaly is what prompted the read. |
| **Licence files counted by location** | Separated real grants from vendored dependency licences in 2 of 21 repos. |

### Tier 1 — Permissive, actively maintained, and genuinely on this plane

Measured 2026-12-02. `files` = tracked files in the default branch; `licence` read as bytes from the clone.

| Agent / tool | Repo | Licence (bytes · sha256) | Last commit | Files | What it actually does |
|---|---|---|---|---|---|
| Medusa loyalty + gift card + store credit | [medusajs/medusa](https://github.com/medusajs/medusa) | MIT **with EE carve-out** (1402 B · `cf67cc556c17`) | 2026-12-02 | 25592 | `packages/plugins/loyalty` **is in the open tree**, with integration tests for `gift-cards`, `store-credit-accounts` and cart locking. The one verified permissive implementation of this plane's core. |
| Formance Ledger | [formancehq/ledger](https://github.com/formancehq/ledger) | MIT (1083 B · `439125693f50`) | 2026-12-02 | 3287 | Programmable double-entry ledger. The correct substrate for a card balance that must never drift. |
| TigerBeetle | [tigerbeetle/tigerbeetle](https://github.com/tigerbeetle/tigerbeetle) | Apache-2.0 (10174 B · `0d542e0c8804`) | 2026-12-02 | 641 | Purpose-built double-entry accounting database. Use where the breakage and dormancy clocks must be reconstructible per card. |
| Blnk | [blnkfinance/blnk](https://github.com/blnkfinance/blnk) | Apache-2.0, `LICENSE.md` (10749 B · `6482517c7ac2`) | 2026-11-27 | 394 | Double-entry ledger with balance holds — the primitive a gift-card authorisation actually needs. |
| OfferKit | [offerkit/offerkit](https://github.com/offerkit/offerkit) | MIT (1073 B · `718695268849`) | 2026-11-20 | 642 | Self-hosted promotion engine: coupons, gift cards, loyalty, referrals. |
| LoyaltyOS | [jvillatox/loyaltyos](https://github.com/jvillatox/loyaltyos) | MIT (1079 B · `ae22f65a1f6c`) | 2026-12-01 | 640 | Points-based loyalty platform with a rewards catalogue including gift cards. Most recently touched artefact on the plane. |
| Open Incentives | [squeakycheese75/open-incentives](https://github.com/squeakycheese75/open-incentives) | MIT (1072 B · `8e7df980fdf6`) | 2026-07-14 | 240 | Go, API-first promotion engine (discounts, coupons, loyalty). No gift-card primitive found in tree. |
| open-giftcard | [open-giftcard/open-giftcard](https://github.com/open-giftcard/open-giftcard) | Apache-2.0 (11358 B · `cfc7749b96f6`) | 2026-09-07 | 612 | Multi-tenant stored-value platform: .NET, Postgres row-level security, double-entry ledger, append-only audit. |
| VoucherVault | [l4rm4nd/VoucherVault](https://github.com/l4rm4nd/VoucherVault) | **GPL-3.0**, `LICENSE.md` (35149 B · `3972dc9744f6`) | 2026-11-19 | 598 | Django store for vouchers/gift cards with expiry notifications and OIDC SSO. Copyleft — see the licence note below. |
| gc-management | [zengfh/gc-management](https://github.com/zengfh/gc-management) | Apache-2.0 (11357 B · `c71d239df917`) | 2026-10-31 | 194 | Single-server gift-card inventory with encrypted credentials. Small but honest. |
| Gutschwein | [MarvinParanoid/Gutschwein](https://github.com/MarvinParanoid/Gutschwein) | MIT (1060 B · `4d7cdc8244fd`) | 2026-11-15 | 197 | Holder-side wallet: balances, expiry, barcode for the till. Consumer-side, not issuer-side. |

**Eleven rows, eleven real repositories, every URL re-resolved with `git ls-remote` at the moment of writing.**

### Tier 2 — Real, but the licence or the staleness decides the engagement

| Agent / tool | Repo | Licence (bytes · sha256) | Last commit | Files | The constraint |
|---|---|---|---|---|---|
| Escheat Agent | [RonKat2008/escheat-agent](https://github.com/RonKat2008/escheat-agent) | **NO LICENCE FILE ANYWHERE** | 2026-11-09 | 1656 | The most on-plane artefact found this pass: a **NAUPA II fixed-width writer and validator** (`src/lib/reports/naupa.ts` + `naupa.test.ts` + `docs/naupa-format.md`) with a filing agent that pauses for human approval. Covers CA, DE, TX. **Cannot be shipped.** Its own README says some spec positions were inferred and PROPADD/securities records are not generated. |
| Jube | [jube-home/aml-fraud-transaction-monitoring](https://github.com/jube-home/aml-fraud-transaction-monitoring) | **AGPL-3.0** (34522 B · `20b067f86de3`) | 2026-10-25 | 14505 | Serious real-time transaction monitoring (rules + supervised/unsupervised ML); the right engine for card-draining velocity detection. **Network copyleft**: hosting it as a service for a client triggers source obligations to that service's users. Structure the engagement around it or do not start. |
| agentcart | [Faiziimam/agentcart](https://github.com/Faiziimam/agentcart) | Apache-2.0 (11358 B · `cfc7749b96f6`) | 2026-11-14 | 45 | Agent shops, human approves payment by UPI QR; auto-pay mode draws on a **pre-funded gift-card balance** — i.e. stored value used deliberately as the agent's spending limit. Small (45 files) but the pattern is the interesting part. |
| Lightning gift-card agent | [cachet-jp/ln-agent-poc-v2](https://github.com/cachet-jp/ln-agent-poc-v2) | MIT (1068 B · `61344538925c`) | 2026-06-23 | 58 | MCP server + skills to buy gift cards/eSIMs/top-ups from Cashu ecash over Lightning. A proof of concept, ~5.4 months idle. |
| NCTR rewards MCP | [Hoya25/mcp-server](https://github.com/Hoya25/mcp-server) | MIT (1070 B · `4d3ec1eaceb6`) | 2026-10-26 | **10** | Claims to be "the first rewards and loyalty MCP server". Tree size tells the truth: **one** TypeScript file (`supabase/functions/mcp/index.ts`) as a Deno edge function, bound to one specific alliance programme. Not a reusable loyalty agent. |
| Unclaimed-property demo | [eakarsu/ai-unclaimed-property-escheat-compliance](https://github.com/eakarsu/ai-unclaimed-property-escheat-compliance) | **NO LICENCE FILE** | 2026-10-23 | 36 | React/Express/Postgres demo with seeded records. No NAUPA generation found. Read it for the capability list, not the code. |
| Gift Card Guard | [brarcher/gift-card-guard](https://github.com/brarcher/gift-card-guard)| **GPL-3.0** (35141 B · `589ed823e9a8`) | **2021-01-26** | 81 | Holder-side Android wallet. **Dormant ~5.8 years.** Listed because it is real and because its GPL-3 bytes differ from the other two GPL-3 files on this page — see the calibration note. |

### ⛔ Do not propose these two — measured, not assumed

| Repo | What a detector reports | What the bytes say |
|---|---|---|
| [nirholas/agenti](https://github.com/nirholas/agenti) | "Has a `LICENSE` file" → licensed | **860 B · `62c58e9060fc`: "All rights reserved… This software is proprietary and may not be used, copied, modified, distributed… without the express written permission of the copyright owner."** A file named `LICENSE` that grants **nothing**. 335 files, last commit 2026-11-19. Described in secondary write-ups as an open MCP server and SDK. It is not open. |
| [apoorvanand/OpenLoyalty](https://github.com/apoorvanand/OpenLoyalty) | Title contains "MIT LICENSE" → MIT | **4773 B · `47c9e12ce082`, titled "OPEN LOYALTY LICENSE AGREEMENT BASED ON MIT LICENSE".** §2.1 sets a threshold at **200 Customers**; §2.3 grants MIT-like rights only for non-commercial use *or* ≤200 Customers; §2.4 requires **individually negotiated paid fees** above it, and those rights **"may not be extended, assigned, or otherwise transferred to any parent, subsidiary or affiliate"** — which bites a consultancy delivering into a client group. §1.3: Polish law, exclusive venue Wrocław. Last commit **2019-11-13**. |

**"BASED ON MIT LICENSE" means MIT is the ancestor, not the grant.** This is the same shape the fleet recorded
in media pass 71 ("open source *except for* X" means **X is the product**), and it is the plane's cruellest
detail: the licence gates on a **customer count**, which is exactly the shape of the regulatory gates below.

### Honest statement of this plane's agent supply

**There is no autonomous agent for stored-value compliance, in any region, under any licence.** What exists is
(a) good ledger substrate, (b) promotion/loyalty CRUD, (c) one unlicensed NAUPA filing prototype. Searched and
found nothing usable: general-purpose gift-card balance MCP server on GitHub; breakage-estimation agent;
PSD2 limited-network-exclusion threshold monitor; VAT single/multi-purpose voucher classifier; dormancy-clock
engine. **Second consecutive pass in which the most on-plane artefact is the unlicensed one** (pass 15:
`Mickeyzer/tariffsense`; pass 16: `RonKat2008/escheat-agent`).

**Dead slugs, recorded so no one links them:** `deakee/loyalty` (returned by search as an MIT loyalty repo —
does not resolve), `LerianStudio/midaz` and `lerianstudio/midaz` (both dead), and **five** official-looking
Open Loyalty slugs: `OpenLoyalty/open-loyalty-framework`, `OpenLoyalty/loyalty-blockchain`,
`OpenLoyalty/open-loyalty`, `OpenLoyalty/openloyalty`, `divanteltd/open-loyalty-framework`. The
`github.com/OpenLoyalty` organisation page is cited widely; **no repository under it was resolvable this pass**,
and org enumeration is impossible here (HTML+API 403). The category's most-linked name produced **no attachable
artefact**.

### ⚠️ The rename test this KB relied on is UNAVAILABLE this pass — and that is the caveat

`intel/trends.md` item **35** established this KB's rename test: `git ls-remote` succeeding **while**
`search/repositories q=repo:<slug>` returns **HTTP 422** is the signature of a renamed repository.
**That test cannot be run this pass, because the API half of it returns 403.**

So the rename had to be caught another way, and it was: `numary/ledger` resolves, clones, and reports
`last=2026-12-02`, `files=3287`, licence `1083 B · 439125693f50` — **identical in every measured field to
`formancehq/ledger`**, because GitHub silently follows the rename redirect. `git ls-remote --symref` shows only
`refs/heads/main`; **nothing in the git protocol alone reveals that the slug you asked for is not the project's
current name.** Only `formancehq/ledger` is published above.

⇒ **Byte-and-tree identity is a working substitute for the 422 test**: two slugs with the same licence sha, the
same tracked-file count and the same last-commit date are one repository. It is weaker than item 35's test
(it needs a candidate to compare against) but it survives the API being gone.

## 2026-12-02 (pass 17) — the legal-metrology plane: the agent layer that may read the weight but never set the price

**The plane.** Every retailer that sells anything by weight — deli, butcher, produce, bulk, coffee, cannabis, hardware — operates a device whose output *is* the price. That device is regulated as an instrument, by model, in every jurisdiction this KB covers. This section asks the question the other 16 passes asked of documents and ledgers: **where is the open-source commons, and where is the gate?**

**The answer is unusually clean, and it is the opposite of the media KB's PEAT finding.** The gate here does not sit on the software at all. It sits on the **instrument**, as a physical type, approved per model by the state. An open-source project is therefore completely unblocked *as long as it reads a number that an approved instrument produced* — and becomes unlawful the moment it computes the number itself. See `intel/trends.md` (pass 17) for the gate taxonomy entry; the practical consequence is in `compose/patterns.md` P70.

### Measurement limits for this pass — read before quoting any figure

- **No star, fork or open-issue count appears anywhere in this pass.** Through this session's proxy, `api.github.com`, `github.com` (HTML) and `codeload.github.com` all return **HTTP 403** for any repo not attached to the session; only `raw.githubusercontent.com` (200) and git smart-HTTP (`ls-remote`, `clone`) work. This is the fleet's second consecutive pass under that limit.
- **Substitute, all first-hand:** `git clone --depth 1` per repo → **last-commit date + file count from `git ls-files`**, plus the **licence read as bytes** (size + sha256 prefix), counted **by location** (root vs. deeper). These four signals did work a star cannot: file count separated a 6-file stub from a 64-file server, and the date exposed a library that blogs still recommend but which has been dormant **11 years**.
- **31 of 31** GitHub slugs written below were re-resolved with `git ls-remote` at the time of writing: **0 dead**. Two deliberate negative controls died as expected, so the probe discriminates.
- **Slug reliability of secondary sources is poor:** of three repo names asserted by the roundup blogs that the mandated searches returned, **2 of 3 did not resolve** (`ClipForge/ClipForge`, `deskcomm/DeskcommCRM` dead; `DeskcommCRM/DeskcommCRM` alive). Blog-named slugs were not published here without resolution.

### Tier 1 — the agent-reachable weight surface (permissive, alive)

Every row measured 2026-12-02 by shallow clone. "Files" = tracked paths.

| Agent / server | Licence (bytes / sha256-12) | Last commit | Files | What it actually does |
|---|---|---|---|---|
| [dwahdany/eufylife-scale-mcp](https://github.com/dwahdany/eufylife-scale-mcp) | MIT (1070 / `efa7982c9674`) | 2026-11-07 | 64 | MCP server exposing a consumer scale's weight + body composition. **The live line of this codebase** — see fork note below. |
| [osjayaprakash/eufylife-scale-mcp](https://github.com/osjayaprakash/eufylife-scale-mcp) | MIT (1070 / `efa7982c9674`) | 2026-09-26 | 49 | Same lineage, upstream; 6 weeks and 15 files behind the fork. |
| [bbector/vesync-mcp](https://github.com/bbector/vesync-mcp) | MIT (1070 / `9566fcf9d682`) | 2026-11-27 | 15 | MCP over the VeSync/Etekcity cloud; reads weigh-ins rather than a port. |
| [StartupBros-com/renpho-mcp-server](https://github.com/StartupBros-com/renpho-mcp-server) | MIT (1112 / `4d423fb0871a`) | 2026-11-25 | 24 | MCP for Renpho scales; weight, trends, history. |
| [bogdanovich/renpho-mcp-server](https://github.com/bogdanovich/renpho-mcp-server) | MIT (1070 / `f37c1275d051`) | 2026-10-31 | 20 | Same niche, independent implementation — **different licence bytes at the same size**. |
| [jegork/renpho-mcp](https://github.com/jegork/renpho-mcp) | MIT (1063 / `bb860549c06a`) | 2026-09-07 | 24 | Third independent Renpho MCP server. |
| [MatthewHallCom/eufylife-mcp](https://github.com/MatthewHallCom/eufylife-mcp) | MIT (1069 / `11651627616b`) | 2026-03-15 | 11 | Smaller Eufy server; documents that there is no public API and it logs in as the app does. |
| [farshad-zamani/syncpulse-scale-bridge](https://github.com/farshad-zamani/syncpulse-scale-bridge) | **GPL-3.0-or-later** (35149 / `3972dc9744f6`) | 2026-11-19 | 44 | **The one row that is actually retail-shaped:** probes every COM port for baud/framing/protocol, then serves the live weight as **JSON on the network**. Supports MT-SICS and Toledo Continuous. Copyleft — see the warning below. |

### Tier 2 — real, but staleness or licence constrains client work

| Agent / server | Licence (bytes / sha256-12) | Last commit | Files | Constraint |
|---|---|---|---|---|
| [taka-wang/py-scale](https://github.com/taka-wang/py-scale) | MIT (1072 / `19998261f90c`) | **2015-02-02** | 15 | MT-SICS reader + **MQTT publisher** + hardware simulator — architecturally the closest thing here to an event-driven weight feed. **Dormant 11 years 10 months.** Still recommended by current roundups; the date is the reason to read it rather than deploy it. |
| [tecnologicachile/mcp-feelfit](https://github.com/tecnologicachile/mcp-feelfit) | **NO LICENCE FILE AT ROOT** (0 at root, 0 deeper) | 2026-03-21 | 6 | No grant of any kind, and only 6 tracked files. **Not usable in a client deliverable.** Listed so nobody re-finds it and assumes the omission is an oversight that legal can wave through. |

### ★ The finding that defines this plane: the commons is in the wrong vertical

**Eight of the ten agent-layer projects above are consumer bathroom scales.** The MCP commons for "read a weight into an agent" is essentially complete — for body composition. For the deli counter it is **one GPL-3.0 project** (`syncpulse-scale-bridge`).

Searched and genuinely not found: an MCP server, or any agent-tool wrapper, for a **retail** weighing instrument — no PLU lookup, no tare-by-product, no price-embedded label generation, no unit-price computation, no counter queue. The gap is not "immature tooling". It is that the people writing MCP servers own bathroom scales and not deli counters.

**Why this is a buy signal rather than a shrug:** the protocol the retail instrument speaks is the *same* protocol these projects already speak (MT-SICS, Toledo 8217/Continuous). The missing layer is thin. See `compose/patterns.md` P70.

### ⚠️ Two licence warnings specific to this tier

1. **`syncpulse-scale-bridge` is GPL-3.0-or-later (35149 bytes, `3972dc9744f6`).** It is the only retail-shaped bridge, and it is the one you cannot link into a proprietary POS. Its *network* posture is the way out: it already serves weight as JSON over a socket, so consume it **as a separate process over the wire**, never as a library. This is the same structural answer the labour-obligation plane (pass 11) reached for its copyleft core.
2. **The MIT files are not interchangeable.** Five of the rows above carry a licence of **exactly 1070 bytes** and they are **five different files** (`3344398f7d4d`, `33d5eb69a484`, `efa7982c9674`, `f37c1275d051`, `9566fcf9d682`). Size is not identity. **Hash or nothing.**

### Fork and mirror relations, proved by bytes + tree size (not by claims)

- **`dwahdany/eufylife-scale-mcp` is ahead of `osjayaprakash/eufylife-scale-mcp`**: identical licence sha (`efa7982c9674`), but the fork is **2026-11-07 / 64 files** against the original's **2026-09-26 / 49 files**. Link the fork. This repeats the media KB's dvrescue result — the live line is not always the better-known slug.
- **`rnixx/HX711` is a pure mirror of `bogde/HX711`**: byte-identical licence (`3344398f7d4d`), identical file count (20) and the **identical last-commit timestamp `2022-03-17T11:27:32+02:00`**. Two slugs, one artefact.
- **`amarildogolloshi/mettler_toledo_device_python` is a stale fork of `janelia-python/...`**: same licence sha (`d45522038238`), same 10 files, but **2016-10-20 vs 2024-08-27** — nearly 8 years behind.
## 2026-12-02 (pass 18) — the product-safety recall & notification plane: the agent layer may prepare the filing, never make it

This KB has sold "recall speed" as a *benefit* of traceability since pass 1 (`intel/market.md` lines 411–421, and
Pattern 36). It had never once covered the obligation itself: **who must tell which regulator, in what form, within
what clock, and who may pull the SKU.** An anchored census confirmed the hole before the pass opened —
`product safety` 0 hits, `Safety Gate` 0, `RAPEX` 0, `CPSC` 1, and `recall` 12 hits with **0 headers**, every one of
them an aside inside a traceability pitch. This pass fills the downstream half.

**The one-sentence finding.** The regulators in this plane **publish what has already been recalled with unusual
generosity, and ration the channel for declaring a new one** — so the open-source commons formed entirely on the
read side, and is *empty* on the write side. Measured, not assumed: **6 repos consume public recall feeds, 0 file
into a regulator.**

**The architectural invariant for this plane** (the direct analogue of pass 17's "never compute the number that
multiplies the price"): **build the preparer, never the filer.** The notification must be made by the *economic
operator of record* — manufacturer, importer or authorised representative. A distributor's duty under GPSR
Art. 12 is to *inform* that operator and ensure corrective measures happen, not to file as one. A vendor cannot
acquire that standing, and no certificate confers it. Everything we build assembles, validates, translates and
tracks the dossier; a human at the operator presses submit.

### Tier 1 — permissive, alive, safe to build on (5 repos, all measured first-hand this pass)

| Agent | Repo | Licence (read as bytes) | Last commit | Tree | What it actually does |
| --- | --- | --- | --- | --- | --- |
| CPSC Recalls MCP server | [cyanheads/cpsc-recalls-mcp-server](https://github.com/cyanheads/cpsc-recalls-mcp-server) | Apache-2.0 (11317 B · `7915fc5b0477`) | 2026-11-21 | 146 files | Searches and retrieves US consumer-product recalls from CPSC over MCP, STDIO or Streamable HTTP. **The cleanest agent-native entry point in this plane** — a tool call, not a scraper. |
| EU product-safety engine | [thartmannsgruber-ai/eu-product-safety-engine](https://github.com/thartmannsgruber-ai/eu-product-safety-engine) | MIT (1079 B · `063f71c301fc`) | 2026-11-24 | 208 files | Safety Gate / GPSR compliance screening with an MCP server and webhook alerts. **The only EU-side agent found in the whole plane.** Single-author and two weeks old — see the caution below. |
| Recall Relay | [drakep/recall-relay](https://github.com/drakep/recall-relay) | Apache-2.0 (11357 B · `c71d239df917`) | 2026-11-27 | 103 files | Four linked "open agentic websites" matching a household inventory against CPSC, FDA and NHTSA notices, following the Worldwide Agentic Web MVP spec (Profile 0.3). |
| recall-match | [KanadeK/recall-match](https://github.com/KanadeK/recall-match) | MIT (1064 B · `17a20307c83f`) | 2026-08-21 | 38 files | Python CLI matching an owned-product inventory against CPSC recall data **offline**. The only offline matcher found; useful where catalogue data cannot leave the client. |
| FSMA 204 record check | [INNERLUXES/fsma-204-record-check](https://github.com/INNERLUXES/fsma-204-record-check) | MIT (1062 B · `c11b5ae3fbe9`) | 2026-10-13 | 72 files | Reads an FDA electronic sortable spreadsheet of food traceability records and reports, with `file:line`, the records that would fail 21 CFR Part 1 Subpart S — unknown event types, empty KDEs, lot codes assigned at shipping, bad dates, receipts above shipments. **No dependencies.** |

**The quotable risk, in the vendor's own words.** `drakep/recall-relay`'s README states that its matching "uses words,
so it can miss a recall or flag a similar product." That is the honest version of a failure mode every tool in this
tier shares: **a name-based matcher is a triage aid, never a compliance control.** Quote it to a client rather than
discovering it in production. None of these five tools resolves a GTIN to a lot; that is what the foundations layer
is for (`repos/foundations.md`, this pass).

**Caution on `eu-product-safety-engine`, stated because the licence is clean and the risk is not.** MIT, 208 files,
committed eight days before this pass — and no third-party review, no adoption signal obtainable (see the
measurement limit below), one author. It is the only EU-side option, which makes it *worth reading*, not worth
depending on unreviewed. Read the Safety Gate field mapping yourself before it touches a client deliverable.

### Tier 2 — real repos that must not be built on

| Repo | Licence | Last commit | Tree | Why it is disqualified |
| --- | --- | --- | --- | --- |
| [noble-ronin/fda-recalls-api](https://github.com/noble-ronin/fda-recalls-api) | **no licence file in root** (0 deeper) | 2026-09-07 | **5 files** | Presented by search results as a peer of the tools above — "free, keyless JSON API for FDA recalls". It is five files and grants no rights. **A 5-file tree is a README with ambitions.** |
| [rishipalb/FDA_recall](https://github.com/rishipalb/FDA_recall) | **no licence file in root** (0 deeper) | **2022-12-10** | 9 files | Unlicensed *and* four years dormant. Appears in search results alongside live projects with nothing marking the difference. |

### The measurement limit, and what replaced it

**No star, fork or open-issue count appears anywhere in this pass, because none could be obtained.** `api.github.com`,
`github.com` HTML and `codeload.github.com` return **HTTP 403** through this session's proxy for any repo not attached
to the session; `gh api` fails identically, so it is not a credentials problem. Only `raw.githubusercontent.com` and
git smart-HTTP (`ls-remote`, `clone`) work. This reproduces pass 71's finding in a second industry — treat it as the
fleet's standing condition, not an incident.

The substitute is better for this purpose anyway: **`git clone --depth 1` per repo → last-commit date + file count,
plus the licence read as bytes with size and sha256.** Those four signals did work no star count could have:
the **tree size separated two unlicensed stubs (5 and 9 files) from four real foundations (306–491 files)**, and the
**last-commit date** is what exposed `rishipalb/FDA_recall` as a 2022 artefact sitting in a 2026 result list.

**Harness discipline, inherited from pass 71 and honoured here.** The measurement script exits non-zero and prints
`HARNESS_FAILURE` if a commit date, file count, `stat` or `sha256sum` comes back empty — it never hashes an error
body. It was sanity-checked against a positive control (`FDA/openfda`, measured) and a negative control
(`gmilano/this-repo-must-not-exist-ctrl`, correctly reported DEAD) **before** any finding was recorded. A harness
that fails must shout, not fill.

### Corrections and cross-plane links

- **This plane does not reopen pass 17's invariant, it parallels it.** Pattern 70 forbids inference in the price
  path; this plane forbids the agent in the *filing* path. A recall engagement and a metrology engagement can share
  a client and must not share a boundary diagram.
- **`FDA/openfda` is CC0 1.0, not Apache.** A search result asserted Apache; the artefact read as bytes is
  `COPYING.txt`, 7047 B, `6d489af62926`, "Creative Commons Legal Code / CC0 1.0 Universal". Verified, corrected.
- **The traceability repos this KB already lists are the right foundation for this plane** and are re-measured this
  pass rather than re-cited from memory — see `repos/foundations.md`.

## 2026-12-02 (pass 19) — the in-store loss & organised-retail-crime plane: the agent layer may watch the aisle, never name the shopper

**Measurement limits for this pass — read before quoting any number below.** `api.github.com` and `github.com`
(HTML) both return **HTTP 403** through this session's proxy for every repository not attached to the session; the
403 is emitted by the proxy, not by GitHub, and `gh api` fails identically, so it is not a credentials problem.
Only `raw.githubusercontent.com` (200) and git smart-HTTP (`ls-remote`, `clone`) work. **Consequence: not one star,
fork count or open-issue count was obtainable this pass, and none is published.** The substitute is first-hand and
in practice stronger: `git clone --depth 1` per repo, giving **last-commit date + tree file count**, plus the
**licence read as bytes** with size and sha256. Tree size and date did work that a star cannot — see the 6-file and
4-file entries in Tier 3, and the fork cluster in `repos/foundations.md`. **36 slugs were probed, 35 resolved, 1 did
not** (negative control held).

### Tier 1 — permissive, alive, and the right default for a store (measured first-hand)

| Agent / repo | Licence (bytes, sha256-12) | Last commit | Tree | Why it is in Tier 1 |
|---|---|---|---|---|
| [`adel-s/frigate-auth-mcp`](https://github.com/adel-s/frigate-auth-mcp) | MIT, 1108 B, `f3d2bb7f8a02` | 2026-11-02 | 13 files | **Read-only, authenticated, viewer-role** MCP server over Frigate NVR. The author's stated reason for building it is that the other Frigate MCP servers expose tools that delete events, start exports, save config or restart the NVR. For a camera system that is also an evidence system, read-only is not a limitation — it is the requirement. |
| [`KevinOBytes/frigate-mcp`](https://github.com/KevinOBytes/frigate-mcp) | MIT, 1081 B, `08870eb20c82` | 2026-11-19 | 40 files | The broadest control surface: MCP server + CLI + HTTP gateway for multi-camera Frigate management, including snapshots, clips, recording and **PTZ** (tilt/zoom). The only measured agent on this plane that can *move* a camera — which is exactly why it must not be the default. |
| [`blakeblackshear/frigate`](https://github.com/blakeblackshear/frigate) | MIT, 1087 B, `490bc07296c0` | **2026-12-02** (day of measurement) | 3 351 files | Not an agent, but the substrate all four agents above address. MIT, the largest tree of any permissive project on this plane, and pushed the day this pass ran. |

### Tier 2 — real, actively developed, and **not usable in client work**: no licence at all

| Repo | Licence artefact | Last commit | Tree | Note |
|---|---|---|---|---|
| [`dedsxc/mcp-frigate`](https://github.com/dedsxc/mcp-frigate) | **none** — 0 licence files at root, 0 anywhere in tree | **2026-12-01** | 29 files | Query-only server (camera list, event queries, live and historical snapshots, recordings, system stats). **The most recently updated agent on this plane is the one that grants nothing.** |
| [`jakekeeys/frigate-mcp`](https://github.com/jakekeeys/frigate-mcp) | **none** — 0 at root, 0 in tree | 2026-09-05 | 24 files | FastMCP, written for Claude Desktop and Claude Code. ⚠️ **Unresolved discrepancy:** the README advertises *90 tools across 8 categories* while a third-party directory lists *45 tools across 9 categories*. Not reconciled here. Excludes PTZ, with a stated technical reason: Frigate exposes PTZ over MQTT, not HTTP. |

**Two of the four MCP servers on this plane carry no licence**, and the pair includes the most recently pushed one.
A licence filter run over this plane therefore discards half the agent layer — correctly. Do not treat "no LICENSE
file" as "probably fine": absent a grant, the default is **no permission**.

### Tier 3 — the applied detectors, and what tree size exposes about them

Everything in this tier was found by searching for the use case, not the technology. All are MIT **at the root**;
read the next section before believing that settles anything.

| Repo | Licence (bytes, sha256-12) | Last commit | Tree | Measured reality |
|---|---|---|---|---|
| [`hrshimpi/cctv-shoplifting-detection`](https://github.com/hrshimpi/cctv-shoplifting-detection) | MIT, 1072 B, `94cf03ce437f` | 2026-11-20 | 140 files | The most substantial of the applied tier: OpenCV/SSIM motion baseline **versus** a fine-tuned detector, with VLM scene captioning, reproducible end-to-end. A stated comparison against a baseline is rare here and worth more than the model choice. |
| [`muthyalamaheshkumar8-debug/retail-loss-prevention`](https://github.com/muthyalamaheshkumar8-debug/retail-loss-prevention) | **none** — 0 at root | 2026-10-03 | 77 files | The author is explicit that it is a runnable local/portfolio release, **not** a field-validated loss detector, and that its pretrained detector identifies only people. Honest self-description; unusable licence. |
| [`vahapogut/Theft-Detection`](https://github.com/vahapogut/Theft-Detection) | MIT, 1075 B, `bd3d04f816f3` | 2026-10-10 | 64 files | Real-time concealment/suspicious-behaviour detection with a web dashboard. |
| [`markegyptian55-cloud/shoplifting-detection`](https://github.com/markegyptian55-cloud/shoplifting-detection) | MIT, 1083 B, `e7d4784f612d` | 2026-10-30 | 50 files | **The only applied detector measured with no AGPL dependency in its pin list** — ResNet-18 + Bi-GRU action recognition, ONNX INT8 for web/edge, and it advertises *zero-leakage group splits*, i.e. it worries about the right failure (the same actor appearing in train and test). |
| [`youssoufahmad655-wq/Guardian-Eye`](https://github.com/youssoufahmad655-wq/Guardian-Eye) | MIT, 1074 B, `7fe784256c87` | 2026-11-17 | 40 files | Arabic-first concealment and loitering detection, single-device. Its licence file is the **UTF-8-BOM** case documented in `repos/foundations.md`. |
| [`Ahmed-M-Fayad/Shoplifting-Detection`](https://github.com/Ahmed-M-Fayad/Shoplifting-Detection) | MIT, 1088 B, `cd05878ec3f9` | 2025-08-16 | 18 files | Vision-transformer + sequence modelling. **Dormant ~15.5 months.** |
| [`JocelynVelarde/Hack-Harvard-2024`](https://github.com/JocelynVelarde/Hack-Harvard-2024) | MIT, 1072 B, `75b9ecf5a12c` | 2024-10-16 | 62 files | Hackathon project that sorts shoppers into *safe / suspicious / dangerous*. **Dormant ~25.5 months.** The classification scheme is itself the thing every regulator on this plane has objected to; see `intel/trends.md`. |
| [`mh-masum6875/retail-loss-prevention-vision`](https://github.com/mh-masum6875/retail-loss-prevention-vision) | **none** — 0 at root | 2026-10-17 | **6 files** | Described in search results as combining vision transformers, pose estimation and a shoplifting action-sequence detector with self-checkout alert-line logic. **The entire repository is six files.** This is the case the media KB's tree-size rule was written for: the description is a roadmap, the tree is a sketch. |
| [`Solvve/ml_action_recognition`](https://github.com/Solvve/ml_action_recognition) | MIT (`LICENSE.txt`), 1062 B, `d62ee12a4cd6` | 2020-08-19 | **4 files** | Shoplifting prevention via action recognition on UCF-Crime. **Dormant ~6.3 years**, pinned to MXNet 1.5.1 / GluonCV 0.7.0. Cite as provenance for the action-recognition framing, never as a dependency. |

### ★★★ The finding that governs this entire tier: the licence you clone is not the licence you ship

Every repo in Tier 3 marked MIT is MIT **at its root**. But the detector almost all of them actually run is pulled
in by a pip line, and that dependency is **AGPL-3.0**:
[`ultralytics/ultralytics`](https://github.com/ultralytics/ultralytics) — licence read as bytes, **34 523 B**,
`0d96a4ff68ad`, first line *"GNU AFFERO GENERAL PUBLIC LICENSE"*. Measured pins, read out of the repositories
themselves this pass:

| Repo | Root licence | Pinned dependency (verbatim from its requirements) |
|---|---|---|
| [`intel-retail/loss-prevention`](https://github.com/intel-retail/loss-prevention) | Apache-2.0, 11 550 B | `ultralytics==8.3.203` in `download-scripts/requirements.txt`, imported in `download-scripts/model_convert.py` |
| [`youssoufahmad655-wq/Guardian-Eye`](https://github.com/youssoufahmad655-wq/Guardian-Eye) | MIT, 1074 B | `ultralytics==8.4.196` |
| [`muthyalamaheshkumar8-debug/retail-loss-prevention`](https://github.com/muthyalamaheshkumar8-debug/retail-loss-prevention) | **none** | `ultralytics==8.4.171` |
| [`mh-masum6875/retail-loss-prevention-vision`](https://github.com/mh-masum6875/retail-loss-prevention-vision) | **none** | `ultralytics>=8.3.0` |
| [`hrshimpi/cctv-shoplifting-detection`](https://github.com/hrshimpi/cctv-shoplifting-detection) | MIT, 1072 B | `ultralytics` (unpinned) |
| [`vahapogut/Theft-Detection`](https://github.com/vahapogut/Theft-Detection) | MIT, 1075 B | `ultralytics` (unpinned) |

**The rule this extends.** Pass 11 of this KB established: *in a monorepo, resolve the licence in the package you
consume, not at the root.* This plane extends it one step further and the extension is sharper, because it crosses
repository boundaries: **resolve the licence of the dependency you pin, not of the repository you clone.** A root
LICENSE file describes the author's own contribution. It says nothing about the licence of the code that will be
doing the actual inference in production, and on this plane that code is copyleft with a network clause.

**Precision, because overstating this would be its own error.** In `intel-retail/loss-prevention` the AGPL pin sits
in the **model download and conversion path**, not in the deployed GStreamer/OpenVINO pipeline. That is a materially
better position than the applied tier, where the AGPL package is imported at inference time — and it points
straight at the remedy: replace the conversion step, keep the pipeline. That remedy is written up as Pattern 78.

### The hard boundary for every agent on this plane

Three regulators on three continents have now ruled on retail systems of exactly this kind, and **all three
decisions turned on evidence, not on technology** (full citations in `intel/market.md` and `intel/trends.md`). The
boundary that follows is not a style preference:

- **An agent on this plane may describe an event. It may not assert an identity.** "An item entered a bag outside
  the scan path at till 4, 14:22" is an observation about a transaction. "That is the person from last Tuesday" is a
  biometric identification, and it is the claim every published decision has gone against.
- **Do not wire person re-identification into a retail build.** [`KaiyangZhou/deep-person-reid`](https://github.com/KaiyangZhou/deep-person-reid)
  (MIT, 1069 B, `3ac8ce2a83d1`, 2026-01-09, 157 files) is genuinely good software and is listed in
  `repos/foundations.md` for completeness. Its function — matching a person across cameras and across visits — is
  the function the Kmart determination found disproportionate.
- **Emotion inference is not available to you in the EU where staff are in frame.** EU AI Act Article 5(1)(f)
  prohibits inferring emotions in the **workplace**, in force since 2025-02-02. A shop floor is a workplace. The
  same camera pointed at the same aisle is treated differently depending on whose face is in it, and a store
  contains both populations at once.
- **Anonymise at ingest, not at export.** [`ORB-HD/deface`](https://github.com/ORB-HD/deface) (MIT, 1073 B,
  `96fd5a60c362`) and [`facebookresearch/EgoBlur`](https://github.com/facebookresearch/EgoBlur) (Apache-2.0,
  11 357 B, `c71d239df917`, 2026-11-14, 41 files) both exist and are permissive. Blurring on the way out protects a
  disclosure; blurring on the way in changes what you are holding.

## 2026-12-02 (pass 20) — the payment-acceptance & card-present plane: the agent layer may assemble the basket, never touch the PAN

**The invariant, and it is the third in the series.** Pass 17: *the AI may read the weight but never set the
price.* Pass 18: *the AI may prepare the notification but never make it.* Pass 20: **the AI may assemble the
basket but must never touch the PAN.** Unlike the first two, this one is not only enforceable in the design — in
**India it is the law**, and everywhere else it is the single largest cost reduction available to the client (see
`intel/market.md`, APAC and `intel/trends.md` §3).

**Why this plane was opened, and the census that selected it.** Anchored census over 1 452 514 characters of this
KB's corpus, **both halves anchored** (body text *and* headings), as pass 19 established: `PCI DSS` **0**,
`EMV` **0**, `P2PE` **0**, `QSA` **0**, `ASV` **0**, `PED` **0**, `payment terminal` **0**, `card present` **0**,
`3DS` **0**, `SCA` **0**. ⚠️ **And the three terms that made the plane look covered were all collisions** — see
`intel/trends.md` §8 before trusting any census on this plane.

### Tier 1 — Permissive, live, and usable *because the card is not present*

| Agent / service | Repo | Licence (bytes · sha256) | Last commit | Files | What it actually is |
|---|---|---|---|---|---|
| Hyperswitch | [juspay/hyperswitch](https://github.com/juspay/hyperswitch) | Apache-2.0 (11 358 B · `cfc7749b96f6`) + `NOTICE` (176 B · `a2f7e64590e3`) | 2026-12-02 | 4 925 | Rust payment orchestrator: routing, retries, vaulting, observability, unified connector library. The live centre of this plane. |
| Hyperswitch Card Vault | [juspay/hyperswitch-card-vault](https://github.com/juspay/hyperswitch-card-vault) | Apache-2.0 (11 357 B · `c71d239df917`) | 2026-11-26 | 181 | Separate-repo card vault, JWE encryption, custodian key management. **This is the component that implements the invariant.** |
| Kill Bill | [killbill/killbill](https://github.com/killbill/killbill) | Apache-2.0 (11 357 B · `58d1e17ffe51`) | 2026-11-25 | 2 099 | Subscription and billing platform. Open core: the README names a separate commercial **Aviate** licence for the enterprise edition — read that boundary before scoping. |

**Three permissive repos, all committed to within the last seven days.** That is the whole of the usable
permissive supply on this plane, and every one of it sits on the side of the transaction where **the card is not
physically present**.

### Tier 2 — The card-present commons: real code, and it tells you itself that you cannot ship it

**Read the last column before reading anything else.** These are not low-quality projects. Several are careful
implementations. They are *fenced*, and — uniquely in this KB's seven gate types — **the fence is documented by
the authors, in their own READMEs**, which is why this table quotes them rather than describing them.

| Repo | Licence (bytes · sha256) | Last commit | Files | What it is, and what its own README says |
|---|---|---|---|---|
| [strexp/card42](https://github.com/strexp/card42) | GPL-2.0 (26 530 B · `dc626520dcd5`) | 2026-11-05 | 565 | EMV + eMRTD, contact kernel and contactless Entry Point, Java Card applet plus host stack. **The only card-present repo in this census that is actually alive.** Card-side and test-oriented. |
| [lumag/emv-tools](https://github.com/lumag/emv-tools) | GPL-2.0 `COPYING` (26 530 B · `dc626520dcd5`) | 2019-10-27 | 84 | EMV protocol tooling library. ⚠️ Its grant lives in `COPYING`, **not** `LICENSE` — and its bytes are **identical to card42's**. See `intel/trends.md` §6. |
| [vicente-da-silva/dcemv](https://github.com/vicente-da-silva/dcemv) | GPL-3.0 (34 519 B · `d8de517917a5`) | 2020-12-03 | 1 988 | The most complete stack found: contactless kernels 1/2/3 (EMV 2.6), contact kernel (EMV 4.3), terminal and card applets. README asks for *"vendors making EMV level 1 certified hardware … interested in integrating this kernel onto their devices"* — i.e. **the project cannot cross the gate by itself.** ⚠️ 6 further licence files below root (vendored). |
| [greenboxal/emv-kernel](https://github.com/greenboxal/emv-kernel) | ⚠️ **NO LICENCE FILE** — README §License reads `MIT.` and names no copyright holder | 2020-01-30 | 184 | Go EMV 4.3 kernel. README, verbatim: *"Without certification (even with TBH), no acquirer will permit a transaction to be processed in its network. Also, typical EMV kernels are implemented by Point of Sale manufacturers and always run on secure hardware (as per the EMV Book and PCI PTS)."* **Quote this to a client, not us.** |
| [Toysoft/emv-kernel](https://github.com/Toysoft/emv-kernel) | ⚠️ **NO LICENCE FILE** (same README defect, inherited) | 2018-09-10 | 184 | Fork of the above. **Same 184 files, but 17 months older than its upstream** — a name-based or popularity-based pick can land here. Prefer the upstream. |
| [MohamedHassanNasr/emv](https://github.com/MohamedHassanNasr/emv) | ⚠️ **NO LICENCE FILE, and no licence word anywhere in the README** | 2021-03-10 | 39 | Contactless Kernel 2 + Kernel 3 in modern C++. README: *"Some features are not fully implemented, like RRP, Magstripe, IDS, nor is the code certified."* |
| [caiotavares/emv](https://github.com/caiotavares/emv) | ⚠️ **NO LICENCE FILE, none in README** | 2023-07-17 | 30 | Read/write access to payment cards — tooling, not a terminal kernel. |
| [merlokk/PCSCEMV](https://github.com/merlokk/PCSCEMV) | GPL-2.0 (18 027 B · `a45d0bb572ed`) | 2017-12-07 | 24 | Delphi kernel, card ATS through to a simulated issuer. |
| [Elyotna/EMV](https://github.com/Elyotna/EMV) | GPL-3.0 (35 120 B · `fe3eea6c599e`) | 2014-05-21 | 21 | C++ smartcard kernel. Oldest artefact on the plane. |

**Nine repos measured on the card-present side. Permissive: zero.** Four carry **no licence grant at all** (so the
default is *all rights reserved* — they are not usable, whatever a catalogue says), and five are copyleft
(GPL-2.0 ×3, GPL-3.0 ×2). Eight of nine were last touched between **2014 and 2023**.

### The controlled test, and it is the finding of this pass

Same retailer. Same shopper. Same basket. Same store. Same week. **The only variable is whether the card is
physically present.**

- **Card not present:** three Apache-2.0 repos, all committed within seven days, a vault built expressly to keep
  the PAN out of the client's estate, and no certificate required to deploy any of it.
- **Card present:** nine repos, **zero permissive**, eight dormant, and the two most complete ones state in their
  own READMEs that no acquirer will accept them and that kernels belong on certified secure hardware.

Nothing about the shopper, the merchant, the country or the basket changes across that line. **What changes is
who must approve the code** — and that is a structural fact about the plane, not a maturity gap that another year
of open-source effort will close.

### What this means for the agent layer, concretely

There is **no retail payment-acceptance *agent*** in this census, and we are not going to invent one to fill a
row. What exists is **orchestration** (Hyperswitch), **vaulting** (Hyperswitch Card Vault), **billing**
(Kill Bill) and a **fenced kernel commons**. The agent-shaped work on this plane is therefore everything that
happens *around* the PAN and never to it: basket assembly, routing choice, retry strategy, dispute preparation,
reconciliation, exception review. Patterns 79–81 wire exactly that.

**Do not promise, from this pass:** any PCI DSS clause number, any SAQ eligibility determination, any PTS or MPoC
date, or the contents of any approved-device list. **Twelve consecutive fleet passes have now run without primary
regulatory or standards text**, and this pass names the cause precisely: `www.pcisecuritystandards.org`,
`listings.pcisecuritystandards.org`, `www.emvco.com`, `www.sec.gov` and a state-treasurer mirror of the SAQ
(`treasurer.nebraska.gov`) are **outside this session's network allowlist** (`getaddrinfo ENOTFOUND` / proxy 403,
not a site error). Every standards detail below is **secondary and labelled as such**.

## 2026-12-02 (pass 21) — the food-benefit redemption plane: the agent layer sits entirely on the applicant's side of the till

**The plane.** State-funded food benefit redeemed at a retail checkout: US SNAP and WIC, India's PDS/ONORC fair-price
shops, the UK's NHS Healthy Start card, Brazil's PAT *vale-alimentação*. Censused before searching and genuinely
virgin: `SNAP` 0, `EBT` 0, `WIC` 0, `food stamp` 0, `entitlement` 0, `means-test` 0, `public distribution` 0,
`fair price shop` 0, `ONORC` 0, `Aadhaar` 0 across all eight files. The two non-zero neighbours were both
collisions — see the census trap in `intel/trends.md` §8, which is a new one and worth reading before the next pass.

**The finding that defines the plane, and it is measured not inferred.** Every agent artefact on this plane acts for
the **applicant or the caseworker**. Not one acts for the **retailer**. Six agents below, all real, all cloned and
dated; the retailer-side count is **zero**, and nothing was invented to fill the row.

| Agent | Repo | Licence (bytes, sha256 head) | Last commit | Tracked files | What it actually does | Whose side |
|---|---|---|---|---|---|---|
| OpenBridge | [Ubiquitouskiwi/OpenBridge](https://github.com/Ubiquitouskiwi/OpenBridge) | AGPL-3.0 (34 523 B, `0d96a4ff68ad`) | 2026-11-06 | 405 | Browser-only screener across SNAP, Medicaid/CHIP and WIC in one pass; rule values in versioned data files, each with a cited source | Applicant |
| benefits_eligibility_agent | [virtualryder/benefits_eligibility_agent](https://github.com/virtualryder/benefits_eligibility_agent) | Apache-2.0 (11 341 B, `f472d1d37c1b`) | 2026-09-10 | 506 | Governed SNAP/Medicaid/TANF eligibility agent on Bedrock AgentCore: rules engine, fail-closed PII masking, deny-by-default authz, human sign-off gate | Caseworker |
| navapbc/ai-chatbot | [navapbc/ai-chatbot](https://github.com/navapbc/ai-chatbot) | Apache-2.0 (10 173 B, `a6cba85bc92e`) | 2026-11-06 | 779 | Completes benefit **application forms** under caseworker oversight — not a screener | Caseworker |
| BenefitChainAI | [alihumaira951-cmd/BenefitChainAI](https://github.com/alihumaira951-cmd/BenefitChainAI) | MIT (1 074 B, `6d098d3c9f52`) | 2026-11-26 | 18 | Rule-based Michigan Lifeline + SNAP pathway screening prototype | Applicant |
| Benefits-Eligibility-Agent | [rdscott910/Benefits-Eligibility-Agent](https://github.com/rdscott910/Benefits-Eligibility-Agent) | ⚠️ **no licence file anywhere in tree** | 2026-08-07 | 106 | Text agent estimating likelihood of qualifying for NC FNS (SNAP) | Applicant |
| MyBenefits | [worknimitvikrama/MyBenefits](https://github.com/worknimitvikrama/MyBenefits) | ⚠️ **no licence file anywhere in tree** | 2026-10-11 | 7 | Plain-language, multi-language scheme navigator; deterministic eligibility service, cites a .gov source per answer | Applicant |

**Why the asymmetry is structural, and it confirms a law this KB already recorded.** Pass 11 established that *the
direction of the money predicts which side writes the code* — NYC pays a premium **to the worker** per scheduling
incident and all three `fair workweek` artefacts were worker-side, while Spain fines **the employer** and the
`openjornada` trio was employer-side. This plane is a third independent confirmation in a domain that shares no
vocabulary with the first two: the benefit money moves **to the participant**, who urgently needs to know whether
they qualify, while the retailer is merely *reimbursed* through closed processor rails and therefore has no
unmet question a volunteer would answer. Hence six applicant/caseworker agents and **no retailer agent at any
licence**. **Pre-registered falsifier, unchanged in form from pass 11:** a maintained, permissively licensed,
retailer-side item-eligibility engine would kill the law. Searched for directly; that side is empty.

**What the agent layer may and may not do here — state it before a client does.** Every screener located says so
itself: only the administering agency decides eligibility. The agent may screen, explain the arithmetic, gather
documents and pre-fill the application. It may **not** determine a benefit, and on the retail side it may assemble
and classify a basket but it cannot settle one — see the protocol finding below, which is the hard limit.

**⚠️ The limit that constrains this KB's own flagship thesis.** Both agentic-commerce specs were cloned on the day
of writing and **grepped first-hand**: `EBT` 0, `SNAP` 0, `WIC` 0, `FSA` 0, `HSA` 0, `tender_eligibility` 0,
`eligible_amounts` 0 in **both** trees. A restricted tender is not a weakly supported concept in UCP and ACP — it is
**absent**. An agent cannot express that one item in a basket is payable by a benefit instrument and another is not,
which is exactly what a mixed SNAP/WIC basket requires. Proposals to add it exist as open, unapproved issues
(reported as UCP #1143 and ACP #334); **their text was not read** — `github.com` HTML and `api.github.com` are
refused through this session's proxy — so only their *existence* is asserted here, not their content.

## 2026-12-03 (pass 22) — the environmental-claim substantiation plane: the agent may draft the claim, but it cannot source the proof

**Why this plane, and why now.** Directive (EU) 2024/825 ("Empowering Consumers"/EmpCo) has applied
since **27 September 2026** — ten weeks before this pass. It bans generic environmental claims
("eco-friendly", "green") unless the trader can show *recognised excellent environmental performance*,
blacklists product-level offset-based "carbon neutral" claims, and bans self-made sustainability labels
with no certification scheme or public authority behind them. The rules reach **existing stock already on
the shelf**, not just new lines. Meanwhile the Green Claims Directive — the instrument that would have
created an *accredited verifier* channel — was reported withdrawn on **4 November 2026** (status disputed;
see `intel/trends.md`). **The obligation to hold proof survived; the channel for certifying it did not.**

Census first, per the standing rule: this plane is new. Anchored counts across the whole KB before this
pass: `green claim` **0**, `greenwash` **0**, `Green Claims Directive` **0**, `Empowering Consumers` **0**,
`Green Guides` **0**, `substantiat` **0**, `life-cycle assessment` **0**, `ecolabel` **0**. Adjacent planes
*are* covered and were deliberately not reopened: packaging EPR and material reporting is **pass 10**,
the fiscal till **pass 14**, legal metrology **pass 17**.

### What was measured

**7 slugs probed, 6 distinct artifacts, 2 usable.** Every row below was re-resolved with `git ls-remote`
and its licence read as bytes. Stars, forks and open-issue counts were **not obtainable** — see the
measurement-limit note in `repos/trending.md`.

#### Usable today (permissive, licence present at the root)

| Agent | Repo | Licence (read as bytes) | Last commit | Tree | What it actually does |
|---|---|---|---|---|---|
| statamic-greenwashing-checker | https://github.com/el-schneider/statamic-greenwashing-checker | MIT — `LICENSE` 1067 B `cb1cb9711f21` | 2026-11-16 | 119 files | Statamic CMS addon that flags marketing copy against the **EmpCo** rules. The only artifact found that targets the operative directive by name. |
| greenwashing-detector ("GreenCheck") | https://github.com/pd-a11y/greenwashing-detector | MIT — `LICENSE` 1064 B `6ff76b4ad280` | 2026-09-21 | 174 files | Scrapes sustainability pages plus news coverage and scores claims against several disclosure standards. Python 3.11+/Node 18+; runs on a Gemini key. |

#### Measured, real, but **not usable** — no licence file anywhere in the tree

Default copyright applies, so Globant cannot build on these without asking the authors. Counted by
**location**, not existence: `licROOT=0` *and* `licDEEPER=0` for all four.

| Agent | Repo | Licence | Last commit | Tree | Note |
|---|---|---|---|---|---|
| ai4greenwashing | https://github.com/athenarc/ai4greenwashing | **none found** | 2026-01-21 | 102 files | Knowledge-graph + RAG claim verification from **ATHENA RC** (Greece). The most credible provenance on the plane and still unusable — worth an email, not a fork. |
| GreenClaim-Lens | https://github.com/ShreyashWeb/GreenClaim-Lens | **none found** | 2026-10-25 | 142 files | Deterministic rule engine, LLM only for grey areas; targets **India's** greenwashing rules. Self-described pre-alpha. |
| Greenwatch | https://github.com/Aayudesh-k/Greenwatch | **none found** | 2025-10-26 | 79 files | LangGraph pipeline that extracts, verifies and scores ESG claims by generating its own evidence searches. |
| greenlight | https://github.com/mihiraggarwal/greenlight | **none found** | 2025-07-12 | 43 files | LLM extraction → ESG-BERT filter → ClimateBERT claim detection, plus news contradiction checks. Scoped to Indian tech firms; dormant ~17 months. |

**Six rows, not eight, and the reason is a fork.** `kong-pd/greenwashing-detector` was probed and is
**the same artifact** as `pd-a11y/greenwashing-detector`: identical HEAD commit `46e8da438ef8`, identical
tree hash `8a126dc731ce`, identical licence bytes (1064 B `6ff76b4ad280`), identical file count (174).
It is not a second finding and was not given a row. **Instrument note for the fleet:** comparing licence
bytes *and* file counts is weaker than comparing `git rev-parse HEAD^{tree}` — two repos can coincide on
size, but an identical tree hash is proof of the same content. Use the tree hash.

### The finding that should change what a studio proposes on this plane

**The agent layer is not the constraint. The reference data is.** An agent can read a product page and
tell you a claim is non-compliant — two licensed artifacts above already do it. What no open agent can do
is produce the *substantiation*, because the background inventory the method needs is **field-of-use
restricted**: the EU Environmental Footprint secondary datasets are free of charge **only for official
PEF/OEF studies under approved product groups**, and ecoinvent is a per-named-user annual subscription
(see `repos/foundations.md`). A retailer proving a shelf claim under EmpCo is not necessarily running an
approved PEFCR study — so the free tier may not cover the very use the new law creates.

⇒ **Do not scope "build an LCA pipeline" on this plane.** Scope the catalogue join instead; see
`compose/patterns.md` Pattern 85.

## 2026-12-03 (pass 23) — the trade-funds plane: the duty sits on the buyer, the code sits on the claimant

**The plane.** Slotting fees, promotional allowances, rebates and the invoice deductions that settle them —
who pays for the promotion, and what the buyer may subtract from a supplier's remittance. The KB already
held who pays for the *packaging* (pass 10, EPR) and who pays at the *till* (pass 20, payment acceptance)
and had never looked at the money that moves between a retailer and its suppliers.

**Why this plane and not another.** A bounded, anchored vocabulary probe of this KB *before* any web search:
`slotting` 0, `listing fee` 0, `pay-to-stay` 0, `rebate` 0, `retrospective discount` 0, `Robinson-Patman` 0,
`Groceries Code` 0, `GSCOP` 0, `adjudicator` 0, `buying alliance` 0, `buying group` 0, `co-op advertis` 0,
`off-invoice` 0, `net price` 0, `price discriminat` 0 — against `unfair trading practice` 1, `trade fund` 1,
`billback` 1 and `trade spend` 4. Thirteen of nineteen terms at zero, including the **entire legal
vocabulary**. Pass 10's nominated plane (the labour-law side of the store) was **not** taken because it has
since been opened: `fair workweek` now returns 11 hits and `ebeirne/worker-consent-kit` is already in this
file. A nomination inherited from an earlier pass must be re-probed before it is trusted.

### What was measured, and how

20 repositories cloned (`git clone --depth 1`) and measured byte-for-byte; 24 slugs probed with
`git ls-remote`; **2 dead slugs** and **2 negative controls correctly dead**. For each repo: the
**default branch's last commit date** (not `pushed_at` — see the divergence table below), the tracked file
count, and the licence **read as bytes from the repository root only**, with size and sha256.

★ **Stars were obtainable this pass, and that corrects a fleet-wide claim.** The last media pass recorded
that stars/forks were unmeasurable because `api.github.com/repos/...`, `github.com` HTML and
`codeload.github.com` all return HTTP 403 through this session's proxy, and passes 17–22 of *this* file all
carry the phrase "0 stars obtainable". That is wrong as a general statement.
`gh api -X GET search/repositories -f q='repo:owner/name'` is a **different path** and it is open: it
returned `stargazers_count`, `forks_count`, `license.spdx_id` and `pushed_at` for 19 of 21 slugs.
Retail pass 10 already knew this and the knowledge was lost by pass 17. Measured proof below:
491★, 76★, 63★, 33★, 30★, 20★, 11★ on seven different repositories.

**And a nuance nobody has recorded: a 422 from that endpoint is not a death certificate.**
`ManojRam7/SRM_TPO_Portfolio_Project` returns 422 `"cannot be searched"` yet is git-alive (89 files, last
commit 2026-09-24). Non-existent slugs *also* return 422, and a third absent repo returned plain `null`.
⇒ **`ls-remote` is authoritative for existence; the search endpoint is authoritative for stars; never infer
existence from the search endpoint.**

### Tier 1 — the trade-funds agents, and every licensed one serves the party that is owed money

| Agent / tool | Repo | Licence (bytes read, root only) | ★ / forks | Default-branch last commit | Files | Whose side |
|---|---|---|---|---|---|---|
| Trade Promotions for Claude Code | [Enterprise-DNA-OS/trade-promotions-for-claude-code](https://github.com/Enterprise-DNA-OS/trade-promotions-for-claude-code) | MIT (1,071 B · `20f71e88884e`) | 0★ / 0f | 2026-10-18 | 80 | Supplier |
| DeductIQ | [Yuvaraj01-tech/deductiq](https://github.com/Yuvaraj01-tech/deductiq) | MIT (1,071 B · `f6b227e77de0`) | 0★ / 0f | 2026-10-02 | 20 | Supplier (CPG) |
| Retailer Deduction Recovery | [lailarallc/retailer-deduction-recovery](https://github.com/lailarallc/retailer-deduction-recovery) | MIT (1,086 B · `e0f20858ac34`) | 0★ / 0f | 2026-11-05 | 115 | Supplier |
| Trade Spend Data Diagnostic | [lailarallc/trade-spend-data-diagnostic](https://github.com/lailarallc/trade-spend-data-diagnostic) | MIT (1,086 B · `e0f20858ac34`) | 0★ / 0f | 2026-11-11 | 133 | Supplier |

Four licensed artefacts, all MIT, all at zero stars. `trade-promotions-for-claude-code` is the most
interesting of the four as an *agent* target: it is deliberately "just a database and Claude Code", with
commands for recording a retailer claim, recording a deduction taken off a remittance, and matching a claim
to the promotion that is supposed to pay for it. That is the correct decomposition of this plane, and it is
MIT. The two `lailarallc` repos share a **byte-identical licence** (`e0f20858ac34`), as expected from one
owner — but note they are built around a *fictional* $25M specialty-food brand, so they are a **model and a
method, not field data**.

### Tier 2 — real, and unusable as a starting point: no licence at the root

| Tool | Repo | Licence | ★ / forks | Default-branch last commit | Files | Note |
|---|---|---|---|---|---|---|
| Trade Promotion Recovery Studio | [eakarsu/ai-retail-trade-promotion-deduction-recovery](https://github.com/eakarsu/ai-retail-trade-promotion-deduction-recovery) | **none at root** | 0★ / 0f | 2026-10-23 | 28 | Promo planning + proof-of-performance + deduction validation; React/Node/Postgres |
| RebateClaimTracker | [vokrix-products/rebateclaimtracker](https://github.com/vokrix-products/rebateclaimtracker) | **none at root** | 0★ / 0f | 2026-10-02 | 237 | Earned/claimed/received rebate by vendor with tier gaps; the one **buyer-as-claimant** tool found |
| SRM TPO portfolio project | [ManojRam7/SRM_TPO_Portfolio_Project](https://github.com/ManojRam7/SRM_TPO_Portfolio_Project) | **none at root** | search 422 (git-alive) | 2026-09-24 | 89 | Trade-promotion-optimisation portfolio work |
| Post-promotion demand recovery | [chenhsunhuang/post-promotion-demand-recovery](https://github.com/chenhsunhuang/post-promotion-demand-recovery) | **none at root** | 0★ / 0f | 2026-11-27 | 24 | Promotion-event detection + demand modelling — analytics, *not* funds |
| ClaimBack | [LightLLM/claimback](https://github.com/LightLLM/claimback) | MIT (1,079 B · `8b5bc449932c`) | 0★ / 0f | 2026-09-14 | 40 | Refund/warranty recovery with human-controlled settlements — **adjacent plane**, consumer-side |

Six of the ten trade-funds repositories have **no licence file at the repository root**. Two of those six
(`RSM-D365-Sales/trade-pro`, `dipayan/trade-promotion-management-blockchain`) were already in
`repos/foundations.md` from pass 7; both re-probed alive this pass, both still unlicensed, and the second has
a default-branch last commit of **2018-11-18** — eight years.

### The finding that should change what a studio proposes on this plane

**The legal duty rests on the buyer in all four regions. Every open artefact serves the claimant.**
There is no retailer-side tool: no GSCOP deduction-justification tool, no Australian Food and Grocery Code
tool, no Korean Large-Scale Retail Business Act fee-legitimacy checker, no Robinson-Patman §2(d)
proportionality checker. Zero, under any licence, alive or dead.

This **refines** pass 10's rule rather than confirming it. Pass 10 found that a dated duty produces code from
whoever must *operate* a scheme, not from whoever must *file into* one. This plane has **no scheme to
operate**: the duty is a *prohibition*, enforced by complaint to an adjudicator or a competition regulator.
There is nothing to file, so there is nothing for the duty-holder to automate — and the duty-holder's
incentive is to keep the deduction. The code therefore appears on the side that can **recover a computable
sum**. The fair-workweek plane found exactly this shape: all three artefacts were worker-side while the duty
sat on the employer. Two planes, two bodies of law, one mechanism:

> **A concentrated, computable, recoverable claim recruits a developer. A prohibition does not, because
> prohibition produces no artefact.**

**Falsifier, recorded so a later pass can kill this:** find a buyer-side open-source tool that documents or
justifies deductions against a code of practice. If a designated GSCOP retailer or an Australian large
grocery business publishes one, this claim is wrong — strike it.

**Sub-prediction, and it is the sharper half:** the first buyer-side code will appear where the prohibition
**requires a written artefact**, because a required document gets automated. Korea's Act requires written
contracts immediately on signing and the Australian Code requires written grocery supply agreements;
Robinson-Patman and GSCOP require no comparable per-fee document. So expect Korea or Australia first, not
the US or UK. This is the same insight as pass 10's "the artefact due *is* a calculation method".

### N110 applied before calling this tier immature — and the answer is a **fourth gate type**

The inherited N110 refinement says: before calling an empty tier immature, ask whether the entry level is
already occupied by a free tool blessed by the incumbent. Here it is **not** — and the structure is the
opposite of media's PEAT case. There is no incumbent-blessed free tool. The incumbents are TPM vendors and
deduction-recovery firms that work on **contingency, taking a percentage of what they recover**. The entry
level is occupied by a *pricing model*, not by software.

⇒ **Fourth gate type for the fleet's catalogue**, after accreditation (DSA art.40), incorporation/nationality
(CAC), and certification/approved-device list (DPP/AMWA): **THE CONTINGENT-FEE INCUMBENT.** No legal
barrier, no certification, no list — but the buyer pays nothing up front, so open software has to beat "free
until we recover". It is the only one of the four gates that software alone can actually dislodge, which
makes it the *most* attractive of the four commercially and the easiest to underestimate.

## 2026-12-04 (pass 24) — the occupancy & percentage-rent plane: the accounting agents are real, and not one of them computes the retail number

### What was measured, and how

**16 repositories cloned and read** (not README-sampled), licences hashed at the root with pass 23's corrected
matcher, star/fork counts via `gh api search/repositories`, and last-commit dates taken from the **default
branch** of each clone rather than `pushed_at`. **21 of 21 published slugs re-resolved with `git ls-remote` at
publish time; 0 dead.** Negative control (a deliberately fake slug) correctly dead.

**The census that frames everything below:** `"percentage rent" repo:odoo/odoo` → **0**,
`"turnover rent" repo:odoo/odoo` → **0**, `percentage rent lease retail` as a repo search → **0 results
total**. The naive counts are enormous and entirely homonym noise — see `intel/trends.md` #91.

### Tier 1 — permissive and genuinely useful, though none of them touches percentage rent

| Agent / repo | Licence (bytes · sha256) | ★ / forks | Real last commit | What it actually does |
|---|---|---|---|---|
| [ramyatrouny/ifrs-skill](https://github.com/ramyatrouny/ifrs-skill) | MIT (1,069 B · `3b9a390fc426`) | 32★ / 3f | 2026-08-29 | **Most-starred on the plane, and it is Markdown.** 19 `.md` + 7 `.py`, every `.py` a repo linter. Holds the best *content*: the fixed/index-linked/turnover split and a 4-step remediation |
| [RadixInc/rent-roll-api-cookbook](https://github.com/RadixInc/rent-roll-api-cookbook) | MIT (1,077 B · `9fc3ee95133d`) | 17★ / 2f | 2026-04-14 | **MCP servers** (`core-mcp`, `agent-mcp`) + webhook payload/header JSON schemas for rent-roll data. ⚠️ **multifamily** (6× "apartment", 0× "retail") — take the wire, not the model |
| [sasha-deneux/claude-skills-cre](https://github.com/sasha-deneux/claude-skills-cre) | MIT (1,071 B · `542347eae566`) | 9★ / 1f | 2026-07-15 | 8 CRE skill packs incl. `rent-roll-normalizer`, `ai-underwriting-copilot`, `lp-reporting`, `due-diligence-checklist`. Markdown skills, landlord/investor side |
| [Browser-Automation-Hub/yardi-voyager-browser-automation](https://github.com/Browser-Automation-Hub/yardi-voyager-browser-automation) | MIT | 4★ / 0f | 2026-03-15 | Drives **Yardi Voyager**, the proprietary incumbent, from a browser harness. The only open path into the system that actually holds retail leases |
| [SimplesficaErp/demonstracoes-cpc06-skill](https://github.com/SimplesficaErp/demonstracoes-cpc06-skill) | MIT (1,090 B · `bfb562722af4`) | 1★ / 3f | 2026-07-17 | ★ **LATAM-origin and the most interesting engine on the plane.** 599-line Python; grinds lease contracts into schedule + ROU + journal entries, and **pulls the discount rate live from BACEN SGS series 4390 / 432** with a labelled `PADRÃO (offline)` 15.00% fallback |
| [ishandutta2007/Awesome-Lease-Administration-Platform](https://github.com/ishandutta2007/Awesome-Lease-Administration-Platform) | MIT | 2★ / 0f | 2026-09-16 | A real curated list (12,329 B, 25 links), not a stub. ⚠️ **0 mentions of percentage or turnover rent** — the dedicated list for this domain omits the retail number |

**Six real rows, and they are six because six is what exists at this licence quality. No padding.**

### Tier 2 — real agents, and unusable as a starting point: no licence at the root

| Agent / repo | Licence | Real last commit | Note |
|---|---|---|---|
| [krishan17/Lease-Accounting-Transition-Agent](https://github.com/krishan17/Lease-Accounting-Transition-Agent) | **none at root** | 2026-06-23 | Transition agent (the ASC 842 / IFRS 16 adoption problem). Python |
| [MANASAPADAVALA143/ifrsai](https://github.com/MANASAPADAVALA143/ifrsai) | **none at root** | 2026-11-25 | Claims IFRS 16 automation "compatible with ASC 842"; ⚠️ its own docs list ASC 842 as a **future goal** |
| [mrumairshahid909981-star/Lease-Abstraction-bot](https://github.com/mrumairshahid909981-star/Lease-Abstraction-bot) | **none at root** | — | Clause extraction from lease documents — the right idea, no grant |
| [adamjabenn-prog/ifrsconnect-public](https://github.com/adamjabenn-prog/ifrsconnect-public) | **none at root** | 2026-12-03 | Public shell of a **commercial** product; the calculation engine is explicitly kept private |

### The finding that should change what a studio proposes on this plane

**Every agent above computes the part of the rent that the accounting standard tells it to compute, and none
computes the part that is retail-specific.** That is not a coincidence or a maturity gap: IFRS 16 and ASC 842
**exclude** sales-based rent from the lease liability by definition, so an engine built to the standard is
built to omit it (`intel/trends.md` #92).

The one place the retail number appears in *executable code* anywhere in the census is
`aacc1on/ASC_842`'s disclosure generator, and what it emits is `Variable lease cost: … (not tracked).`
**The state of the art is a disclaimer, and it is unlicensed.**

⇒ **Propose the clause model and the attribution ledger** (`compose/patterns.md` Patterns 93–94), built on the
MIT engines above. The engines are a real head start on the schedule, the journals and — uniquely, via the
Brazilian repo — the discount rate. The retail layer is new work, and it is new work for everyone.

### N110 applied before calling this tier immature — and the answer is a **sixth gate type**

The N110 refinement asks whether an empty tier is empty because a free incumbent-blessed tool already occupies
the entry level. Here it is not, and — unlike pass 23's trade-funds plane — **there is no contingent-fee
incumbent either.** There is no accreditation, no certification, no approved list, and no pricing model
blocking entry. **Anyone could build this tomorrow, and nobody has.**

⇒ **Sixth gate type: THE PER-INSTANCE PRIVATE SPECIFICATION.** The spec is a private bilateral lease clause
whose meaning is settled in court, not published — *"there is no single standard form of turnover rent clause
and each case would depend on its own lease wording"* (DWF, on the pending Brent Cross dispute). Open source
needs a shared target to converge on; this plane offers none by construction. Compare enterprise pass 36:
a **public** schema produced ten Apache-2.0 repos from a single tax authority. A **private** one produced
nothing, on either side of the duty. Full treatment and the registered falsifier: `intel/trends.md` #96.

## 2026-12-04 (pass 25) — the marketplace trader-traceability plane: the commons collects the field and declines to confirm it

### What was measured, and how

The duty on this plane is a marketplace's obligation to **collect, verify and display** the identity of the
third-party traders selling through it: the INFORM Consumers Act in the US, DSA Art. 30 in the EU, GPSR
Arts. 19/22 for the product-safety half, China's E-Commerce Law Art. 27, and India's Consumer Protection
(E-Commerce) (Amendment) Rules, 2026.

**Plane boundaries, declared before searching** (three, because three adjacent planes are already held):

- **vs pass 18 (product-safety recall).** Pass 18 is the *hazard* and its notification. This plane is the
  *seller's identity*, collected before any hazard exists. Disjoint instruments, disjoint artefacts.
- **vs pass 13 (age-restricted sales).** Pass 13 verifies the **buyer**. This plane verifies the **seller**.
  Same verb, opposite party.
- **vs pass 15 (landed cost & tariff classification).** Pass 15 classifies the **goods**. This plane
  identifies the **economic operator** answerable for them.

**Census anchored in the KB before any web query** (the media-73 discipline): `marketplace seller` **0**,
`trader traceability` **0**, `INFORM Consumers` **0**, `know your business` **0**, `seller verification`
**0**, `counterfeit` **0**, `spare part` **0**. `KYB` returned **3** and `economic operator` **5**, all
incidental prose and **none in any data table**. Genuinely virgin ground, not a re-opening.

**Instruments.** `gh api search/repositories` for stars/forks/licence/pushed_at; `gh api search/code` scoped
with `repo:` for the platform-layer measurement; `raw.githubusercontent.com` to read every licence file at
the root (bytes + sha256 below); `git ls-remote` on every slug at publish time. **20 of 20 slugs re-resolved
live, 0 dead.**

⚠️ **No primary legal instrument was read.** `ftc.gov`, `judiciary.senate.gov`, `eur-lex.europa.eu`,
`digital-strategy.ec.europa.eu` and `faolex.fao.org` all failed to resolve from this network (HTTP 000 /
ENOTFOUND). This is the **fourteenth consecutive fleet pass without a primary instrument**. Every statutory
detail below is secondary and labelled as such.

### Tier 1 — permissive, maintained, and they all confirm rather than collect

Every row is MIT or Apache-2.0, every licence read at the root, every date a real commit on the default branch.

| Agent / repo | Licence (bytes · sha256) | ★ / forks | Last commit | What it actually does |
|---|---|---|---|---|
| [opensanctions/yente](https://github.com/opensanctions/yente) | MIT (1,092 B · `880bac983029`) | 191★ / 78f | 2026-12-04 | **The confirm engine of the plane.** Self-hostable API for entity search and **bulk matching** of a data collection against sanctions/PEP data. Pushed the day of this pass |
| [opensanctions/nomenklatura](https://github.com/opensanctions/nomenklatura) | MIT (1,126 B · `6c053c96eadc`) | 275★ / 52f | 2026-11-24 | Entity resolution and deduplication across FollowTheMoney streams — the part that decides whether two trader records are the same company |
| [opensanctions/rigour](https://github.com/opensanctions/rigour) | MIT (1,093 B · `099eeaff53a6`) | 74★ / 10f | 2026-12-03 | Cleaning/validation for **names, languages and identifiers**. The identifier validators are the cheapest win on the plane: a malformed tax number fails here, free, before any lookup |
| [StephenAbbott/opencheck](https://github.com/StephenAbbott/opencheck) | MIT (1,262 B · `8aa4a7d8acec`) — **API says `NOASSERTION`**, see defect #20 | 27★ / 2f | 2026-12-04 | Customer due-diligence checks powered by the **LEI, open corporate data and open sanctions data**. 40.6 MB, 7 open issues, pushed the day of this pass. The closest single artefact to the duty |
| [olgasafonova/gleif-mcp-server](https://github.com/olgasafonova/gleif-mcp-server) | MIT (1,070 B · `205310498f6f`) | 8★ / 4f | 2026-11-30 | **MCP server over the GLEIF LEI database**, in Go. The only agent-native register lookup found on the plane — an LLM tool-call that resolves a legal entity |
| [sophymarine/openregistry](https://github.com/sophymarine/openregistry) | Apache-2.0 (11,358 B · `cfc7749b96f6`) | 24★ / 3f | 2026-10-16 | MCP **and** REST over live company profiles, **directors and shareholders**. Reaches the ownership layer the other rows stop short of |
| [intragile/laravel-company-lookup](https://github.com/intragile/laravel-company-lookup) | MIT (1,071 B · `8be27cc5bd26`) | 7★ / 1f | 2026-11-10 | Looks a company up across **32 free official business registries**, incl. **EU VIES** and GLEIF. The broadest register fan-out measured, and it is a PHP package |
| [ggravlingen/pygleif](https://github.com/ggravlingen/pygleif) | MIT (1,063 B · `0ab58b875c5d`) | 23★ / 4f | 2026-12-01 | Python client for the GLEIF API. Smallest MIT file measured on the plane at 1,063 B |

**Eight real rows, and they are eight because eight is what exists at this licence quality. No padding.**

★ **Read the "what it does" column as a set and the finding is already visible: every one of the eight
CONFIRMS an identity against a register. Not one of them COLLECTS a trader record from a seller.** The
collect half lives in the commerce platforms (see `verticals/solutions.md`), the confirm half lives here, and
nothing in open source joins them. That is the plane's whole structure, and Recipe 97 is the join.

### Tier 2 — real, and unusable as a starting point

| Agent / repo | Licence | ★ | Last commit | Why it is here and not above |
|---|---|---|---|---|
| [opensanctions/gleif](https://github.com/opensanctions/gleif) | **none at root** | 7★ | 2022-12-05 | FollowTheMoney converter for the LEI concatenated files. Exactly the adapter the plane needs, **no licence and four years cold** |
| [pudo-attic/opensanctions-kyb-graph-old](https://github.com/pudo-attic/opensanctions-kyb-graph-old) | MIT | 8★ | 2023-10-01 | Corporate registries converted to FollowTheMoney. In the `-attic` org and named `-old`: **the author has retired it.** Read it for the mapping, do not depend on it |
| [SouthBowyerTug/gazette-osint-company-registries](https://github.com/SouthBowyerTug/gazette-osint-company-registries) | MIT | 73★ | 2026-11-13 | OSINT search across government registries of many countries. ⚠️ **Created and last pushed the same day** (2026-11-13) and untouched since — a publication, not a project |

### Two noise findings, one of which confirms a cross-KB rule

★ **`Rastaman4e/-1` (83★) — the NICEHASH terms-of-service document — was the top-starred hit for
`legal entity identifier`.** This is the *same repo* media-73 caught topping three unrelated regulatory
queries in a different KB. **The rule now holds across two industries and is promoted from observation to
instrument: a repository whose body is a long legal document is a universal false positive of regulatory
vocabulary.** Two more appeared in the same single query — `mdxedia/Awsome-Cash` (37★, website ToS) and
`NestieGuilas/Marketing-Platform-` (26★, Google Analytics ToS). **Three legal-document repos in one query's
top eight.** Sample the hits; never count them.

★ **NEW NOISE TYPE, AND IT COMES WITH A MEASURED INSTRUMENT — the star-inflated keyword-stuffed repo.**
`DevnorsAI/devnors-data-python` (954★) and `DevnorsAI/devnors-data-mcp` (882★) were the top two hits for
`company registry` — bilingual keyword-stuffed descriptions, 26 KB and 38 KB, created the same day, and
**3 forks each**. The **star-to-fork ratio** separates them from every genuine repo on the plane with no
overlap whatsoever:

| Repo | ★ | forks | ★:fork |
|---|---|---|---|
| `DevnorsAI/devnors-data-python` | 954 | 3 | **318.0** |
| `DevnorsAI/devnors-data-mcp` | 882 | 3 | **294.0** |
| `ggravlingen/pygleif` | 23 | 4 | 5.7 |
| `opensanctions/nomenklatura` | 275 | 52 | 5.2 |
| `opensanctions/followthemoney` | 128 | 28 | 4.5 |
| `opensanctions/opensanctions` | 893 | 205 | 4.3 |
| `WebOfTrust/vLEI` | 40 | 15 | 2.6 |
| `opensanctions/yente` | 191 | 78 | 2.4 |

**Genuine repos on this plane: 2.4–5.7. The two suspects: 294 and 318. A ~50× gap with an empty band
between.** Stars can be bought; forks cannot, because a fork requires someone to actually want the code.
**RULE: compute ★:fork before trusting a star count. Above ~50 with a three-figure star count, treat the
stars as unevidenced and keep the repo out of the tables.** Both DevnorsAI repos are therefore excluded
from Tier 1 despite being the most-starred hits of the plane's broadest query.

### Licence-metadata defect #20 — and it is a new form

`StephenAbbott/opencheck` reports **`NOASSERTION`** from the API. The file at the root is **1,262 B**,
sha256 `8aa4a7d8acec`, and it is **canonical MIT plus an appended three-line scope note**:

> "Note: this MIT licence applies to OpenCheck's OWN source code only. Data retrieved from third-party open
> data sources is licensed under each source's own terms — see ATTRIBUTIONS.md."

**Caught by the size delta exactly as the media-72 rule prescribes** (+192 B over the ~1,070 B MIT family,
which no copyright line explains), then **confirmed by reading the file**, not by keyword detection. Third
consecutive confirmation of that rule.

**The new form.** Defect #17 flattened a *disjunction* (MIT **or** Apache). #18 was a *partition by
component* (schema → Apache, docs → FDL). #19 was a header-only *stub* with a scope cut-out. **#20 is a
CODE/DATA SPLIT: the grant over the software is clean and total, and the grant over the data the software
retrieves is explicitly not given.** It understates the restriction in the only way that matters here,
because **a verification tool without its reference data is an empty shell.** This single licence file is
the plane's commercial problem stated in three lines by a developer who saw it coming.

**And it re-proves the media-73 rule the hard way: `NOASSERTION` is not a signal with a direction. It is an
absence of information. Every instance gets opened and read.**

### Confirmations of existing KB instruments

- **The MIT byte-size family tracks the copyright-holder line, 4th confirmation** (enterprise-36's
  explanation). Measured this pass: 1,063 (`pygleif`) · 1,069 (`Sylius`) · 1,070 (`gleif-mcp-server`) ·
  1,071 (`laravel-company-lookup`) · 1,078 (`bagisto`) · 1,092 (`yente`) · 1,093 (`rigour`) · 1,126
  (`nomenklatura`) · 1,148 (`followthemoney`) · 1,208 (`opensanctions`). A monotone spread with no outlier.
- **Canonical Apache-2.0 is 11,357 B**, confirmed exactly by `WebOfTrust/vLEI` (sha `c71d239df917`).
  `sophymarine/openregistry` is **11,358 B** — one byte over, a trailing newline, grant intact. Recorded as
  a measurement, **not** a defect.

## 2026-12-05 (pass 26) — the point-of-sale consumer-credit plane: the agent layer may price the instalment, and the one engine that claims to compute the legal rate is 136 bytes of README

**What this plane is.** Not the card at the till (**pass 20**, payment acceptance) and not the customer's own
money already on deposit (**pass 16**, stored value). This is the exact inverse of pass 16: **credit extended
at the checkout against money the customer has not yet earned** — buy-now-pay-later, pay-in-3/4, instalments,
`meses sin intereses`, `crediário`. The duty arrived 15 days before this pass: **Directive (EU) 2023/2225
(CCD2) applied on 20 November 2026**, and the **FCA began regulating deferred payment credit on 15 July
2026**.

**Virgin plane, censused with `grep -w` over all eight files before a single search was run.** `installment`
**0**, `SECCI` **0**, `CCD2` **0**, `creditworthiness` **0**, `affordability` **0**, `usury` **0**, `TILA`
**0**, `Reg Z` **0**, `lender` **0**, `financing` **0**, `Klarna` **0**, `Afterpay` **0**, `Affirm` **0**,
`BNPL` **1**, `instalment` **1**. The 33 `credit` hits were sampled and every one is *store* credit (pass 16),
a credit **card** (pass 20), a recycling credit (pass 10) or the English verb "give credit".

### The agent layer, and it has to be reported as a near-zero

★ **There is no credible AI agent on this plane.** `credit risk agent LLM underwriting` returns **7
repositories**; the highest has **1 star**, five have **zero**, and every one is a student or portfolio
project on the Lending Club public dataset. `affordability assessment lending` returns **11**, top star count
**1**. This is the same result pass 10 recorded for packaging EPR, reached by the same method, and it is
reported rather than padded.

**What is real is one tier down — the agent's tools.** These are the components an agent on this plane would
have to call, and they are genuinely permissive, maintained and large. All licences below were read by bytes
from `raw.githubusercontent.com/<slug>/HEAD/<file>`; all slugs re-resolved live with `git ls-remote`.

| Capability | Repo | Licence (bytes · sha256) | ★/forks | Last commit | What was verified first-hand |
|---|---|---|---|---|---|
| Scorecard / WoE binning | [amphibian-dev/toad](https://github.com/amphibian-dev/toad) | MIT (1,065 B · `693ddf743ab3`) | 528★/184f | 2026-06-16 | 22,202 KB Python. The largest permissive credit-scorecard toolkit in open source |
| Acceptance models, bank-authored | [ing-bank/skorecard](https://github.com/ing-bank/skorecard) | MIT (1,077 B · `5b4446d870c9`) | 116★/33f | 2025-02-09 | scikit-learn compatible. **Published by a supervised EU bank** — the only such artefact on the plane |
| End-to-end scorecard pipeline | [itlubber/scorecardpipeline](https://github.com/itlubber/scorecardpipeline) | MIT (1,065 B · `b66c1ce5de41`) | 267★/33f | 2026-09-05 | 186,370 KB. Excel reporting built in |
| Monotonic binning | [jstephenj14/Monotonic-WOE-Binning-Algorithm](https://github.com/jstephenj14/Monotonic-WOE-Binning-Algorithm) | MIT (1,067 B · `061d4f195917`) | 119★/47f | 2022-10-26 | 89 KB. Monotonicity is what makes a reason code defensible under CCD2 Art. 18(8) |
| WoE transformation | [boredbird/woe](https://github.com/boredbird/woe) | MIT (1,080 B · `f7d262bc47c9`) ⚠️ **licensor defect, see below** | 255★/98f | 2019-10-29 | Dormant 7 years. Listed with its date so no later pass rediscovers it as live |
| CCD2 gap assessment + affordability | [liamles22/credit-scoring-ccd2-v2](https://github.com/liamles22/credit-scoring-ccd2-v2) | MIT (1,062 B · `5d4a87218c7d`) | 0★/0f | **2026-12-04** | **Cloned: 159 files.** `src/affordability.py`, `src/reason_codes.py`, `src/fairness.py`, `src/calibration.py`. **Created 2026-11-20 — the day CCD2 applied.** See the section below |

**Six real rows. Six is what exists at this licence quality, and not one of them is an agent.**

### ★ The measurement of the pass: the only APR engine on GitHub contains no code

`AlaGio/apr-taeg-calculator` (MIT, 1,063 B · `3a3b0540b4b9`, 0★, 18 KB) describes itself as an *"Open-source
engine to calculate APR (Annual Percentage Rate / TAEG) for loans, credits, and finance applications."* It is
the single most on-plane repository in existence by its own description.

⚠️ **It was cloned. It contains TWO FILES: `README.md` and `LICENSE`. The README is 136 BYTES — a title and
one sentence. There is no code of any kind.** The APR is the one number CCD2 Annex III defines by formula and
Art. 4 makes mandatory in every disclosure, and **the entire open-source supply for computing it is an empty
repository.**

This is why retail's clone-before-tabling rule exists. A description-level census would have tabled an engine
that does not exist.

### The honest CCD2 artefact, read article by article

`liamles22/credit-scoring-ccd2-v2` is the **only** repository on GitHub returned by the query `consumer
credit directive` — total count **1**, across all of GitHub. Its `reports/ccd2_gap_assessment.md` (5,949 B,
read in full) maps Arts. 10–11, 14, 18(1)–(9), 19, 26 and 31 to project evidence and reaches the verdict
**"Compliance cannot be established."** It states plainly that a probability of default "does not establish
that a borrower can sustainably meet payments," marks Art. 18(6), 18(9) and Art. 19 **not evidenced**, and
marks pre-contract information (Arts. 10–11, 14), withdrawal (Art. 26) and rate caps (Art. 31) **outside
scope**.

★ **Its own declared limitation is the plane's central problem: it is fitted on US Lending Club loans and
used to reason about an EU directive.** The author says so in the first paragraph. **There is no open EU
consumer-credit decision dataset**, so every open model on this plane is trained on American data and
assessed against European law. **Quote this repo in a proposal as the gap register, never as the engine** —
and credit the author's honesty, because it is the reason the artefact is usable at all.

Its Art. 18(8) finding is the one a Globant engagement will hit first: reason codes exist, but **"the first
reason changes across refits for about 10% of sampled cases."** An explanation that is not stable across a
model refit is not an explanation a regulator will accept.

### ⚠️ Licence defect #21 — the ASF split-filename false negative, and it hits the biggest repo on the plane

**`apache/fineract` (2,701★, 3,050 forks, 140,331 KB, pushed 2026-12-04) returns `NO LICENCE FILE AT ROOT`**
against this KB's standard byte probe (`LICENSE`, `LICENSE.md`, `LICENSE.txt`, `COPYING`, `LICENCE` — all
**404** on `develop`). It is Apache-2.0 and always has been. The text lives under ASF-specific names that no
previous pass probed:

- `LICENSE_SOURCE` — **12,314 B** · `ebcf7d0c2c06`, `APPENDIX` present, opens `Apache License`
- `LICENSE_RELEASE` — **12,386 B** · `64462b2d76ac`, `APPENDIX` present, opens `Apache License`
- `APACHE_LICENSETEXT.md` — **749 B**, and this one is **not the licence**: it is the ASF per-file source
  header boilerplate. Reading it alone would mislead in the opposite direction.

⇒ **ADD `LICENSE_SOURCE`, `LICENSE_RELEASE` and `APACHE_LICENSETEXT.md` TO THE PROBE LIST.** A "no licence
file" verdict is this KB's loudest red flag, and on ASF projects it is wrong. The ASF splits source licensing
from release licensing because a release bundles dependencies; the consequence for us is a false negative on
the largest open-source lending platform in existence.

### ⚠️ Licence defect #22 — correct licence, wrong licensor

`boredbird/woe` carries a 1,080 B `LICENSE.txt` that GitHub reports, correctly, as MIT. Its first line reads
**"Copyright (c) 2017 The Python Packaging Authority (PyPA)"**. The author shipped the `sample-project`
boilerplate and never replaced the copyright holder. The grant is clean MIT and the *code* is the author's.

**This is a new defect class and it is a diligence problem, not a licence problem:** the named licensor is an
organisation that has never held rights in this software. Every previous defect in the register changed or
obscured the *grant*; this one changes the *grantor*. **Operational rule: usable, but it cannot be the
subject of a provenance warranty to a client without the author correcting the file.** Same signature
appeared on `teamupstart/metro_2` (1,074 B · `c72b5e52af9a`) in a benign form — MIT text with the title line
stripped, holder correctly named.

### Apache-2.0 canonical byte band, now settled with five points

media-74 opened this and this pass closes it. Measured here, all with `APPENDIX` present and grant verbs
intact: `klarna/react-native-klarna-inapp-sdk` **11,343 B**, `FinAegis/core-banking-prototype-laravel`
**11,344 B** (`c8d8607c1371`), `moov-io/metro2` **11,357 B** (`c71d239df917` — **byte-identical sha to
`WebOfTrust/vLEI` in retail-25**), plus media-74's 11,337 B and 11,358 B. ⇒ **Canonical Apache-2.0 with
appendix = 11,337–11,358 B. Treat anything in that band as canonical; read the first line and the grant verbs
anyway.** Over-complete variants also measured: `getsan4u/loan-origination-system` **11,616 B**, which is
canonical plus a prepended *"Copyright 2019 The DigiFi Authors"* notice.

**Commons Clause scan (media-74 instrument 7): run over all 21 licence files read this pass. Zero hits.**

## 2026-12-05 (pass 27) — the supply-chain forced-labour plane: the screening list is the artefact, and the only maintained screen on it audited the other 31 and found every one failing

**What this plane is.** Not who *sells* the good (**pass 25**, marketplace trader traceability — that pass
owns `opensanctions/yente`, `nomenklatura`, `followthemoney` and the whole confirm tier, and it is re-cited
below, never re-discovered). Not the retailer's *own* workforce (**pass 11**, labour obligation — NYC fair
workweek, Spanish `registro de jornada`). Not the product's environmental claim (**pass 22**). This plane is
**who made the good, upstream of the seller, and the retailer's duty to find out** — forced labour, child
labour and human-rights due diligence in the supply chain, enforced at an import border or disclosed in a
published statement.

**Virgin plane, censused with `\b` word-boundary regex over all eight files, every register section masked,
before a single search was run.** `modern slavery` **0**, `forced labour` **0**, `forced labor` **0**,
`human rights` **0**, `child labour` **0**, `LkSG` **0**, `devoir de vigilance` **0**, `lista suja` **0**,
`conflict minerals` **0**, `3TG` **0**, `SA8000` **0**, `amfori` **0**, `BSCI` **0**, `Sedex` **0**,
`SMETA` **0**, `supplier code` **0**, `living wage` **0**, `grievance` **0**, `Xinjiang` **0**,
`chain of custody` **0**, `denied party` **0**, `supply chain due diligence` **0**. The two `UFLPA` hits and
the two `CSDDD` hits are **a prior pass recording that both terms returned zero on GitHub** — a measurement
of supply, not coverage of the plane. ⛔ **Measured and NOT virgin, so not reopened:** `EUDR` **60** and
`ESPR`/`DPP` (two purpose-built EUDR agents already tabled in this file), `right to repair` **7** (already
discussed with its directive and its 272-repo count), and the pass-25 confirm tier above.

### The agent layer, and it has to be reported as a near-zero again

★ **There is no AI agent on this plane in the sense of an autonomous due-diligence agent.** `CSDDD` returns
**31 repositories and not one is a real project**: `Haris-21/CSDDD` and `polkaumaal/csddd` are empty,
`csddddd/csddddd` is a GitHub profile config, and the only substantive hit, `GSkuza/eu-pl-law-tracker`
(**no licence**, 1★), is a general EU/Polish legislation scraper that is not about this duty.
`human rights due diligence` returns **5**. `supply chain due diligence` returns **29**, whose top result by
stars is a 2021 DeFi token. **The most consequential corporate due-diligence directive ever written has no
open-source implementation of any kind.**

**What is real is the screening tier**, and all five permissive rows below were read by bytes from
`raw.githubusercontent.com/<slug>/<verified-default-branch>/<file>`, with `rust-lang/rust` **LICENSE-MIT**
(1,068 B → filtered **1,020 B** / `fe2a9817987f`) and `apache/.github` **LICENSE** (**11,357 B** /
`c71d239df917`) run as positive controls in the same loop. All slugs re-resolved live with `git ls-remote`.

| Capability | Repo | Licence (bytes · sha256) | ★/forks | Last commit on default branch | What was verified first-hand |
|---|---|---|---|---|---|
| **US restricted-party lists as data, rebuilt daily** | [Mattbusel/us-restricted-parties](https://github.com/Mattbusel/us-restricted-parties) | **MIT** (1,070 B · `4e90aac25f48` → filtered **1,020 B** / `fe2a9817987f`, canonical) ⚠️ **data is CC BY 4.0 per README, a second licence I did not find as a file** | 3★/0f | **2026-11-20** (`pushed_at` said 2026-12-05 — see method notes) | **Cloned blobless: 58 files.** CI build/test/publish workflows, `CHANGELOG.md`, `.zenodo.json`. Publishes `us_dhs_uflpa.jsonl` (**190 records**), `us_dod_1260h.jsonl` (174), `us_fcc_covered.jsonl` (13), `us_far_889.jsonl` (5), `all.jsonl` (392) as Senzing-format JSON Lines, plus a `coverage` action that **fails your build** when a list is missing, stale or name-less |
| **UFLPA rulepack, dated to the Federal Register** | [YucongDuan/Open-Supply-Chain-Evidence-Passport-and-Rule-Resilience-System](https://github.com/YucongDuan/Open-Supply-Chain-Evidence-Passport-and-Rule-Resilience-System) | **Apache-2.0** (**11,357 B** · `c71d239df917` — **byte-identical to the positive control**) | 4★/0f | 2026-09-08 | ⚠️ **Three files in the tree and the project is inside a 4,426,402 B ZIP.** I opened it: **106 entries**, `pyproject.toml`, a built `dist/TRACE81.pyz`, `SHA256SUMS.txt` (10,305 B), EPCIS 2.0 artefacts, and **`data/rulepacks/uflpa_us_2026-08-03.json`** carrying 93 `UFLPA` occurrences — dated to the exact Federal Register publication date |
| **Forced-labour risk model (fisheries), org-authored** | [GlobalFishingWatch/forcedlabor](https://github.com/GlobalFishingWatch/forcedlabor) | **Apache-2.0, NOASSERTION RESOLVED** (`LICENSE.md`, 9,905 B · `aa0361a71699`) | 2★/0f | **2026-11-30** | Grant verbs intact (2 matches of `perpetual, worldwide, non-exclusive, no-charge, royalty-free`), `Copyright 2026 Global Fishing Watch`, **zero numbered section headings and no APPENDIX** — 1,452 B short of canonical. Adoptable as Apache-2.0; see licence defect #24 |
| **Supply-chain forced-labour classifier** | [ShannonGFEMS/FLARE](https://github.com/ShannonGFEMS/FLARE) | **MIT** (1,069 B · `eb6b4982f755` → filtered **1,020 B** / `fe2a9817987f`) | 3★/2f | 2022-02-14 | Forced Labor Automated Risk Estimator. Dormant four years; listed with its date so no later pass re-discovers it as new |
| **Modern-slavery statement analysis (the original)** | [the-future-society/Project-AIMS-AI-against-Modern-Slavery](https://github.com/the-future-society/Project-AIMS-AI-against-Modern-Slavery) | **MIT** (1,075 B · `38fdc02c2ab9` → filtered **1,020 B** / `fe2a9817987f`) | 29★/7f | 2023-04-20 | **The highest-starred purpose-built repo on the plane, and it has been dead for 3.5 years.** The star count is a memorial, not a signal — media-75 recorded the same shape for `Umbrella_android` |

**Five permissive rows, and that is all there are. Written as five because five were found.** Two further
real tools are **unlicensed** and therefore not adoptable, and they are the two freshest things on the plane
— see `repos/foundations.md` for `pjrpjr/uflpa-bom-prescan` and
`b9402062-star/BOM-Restricted-Party-Screener`.

### ★★ The correction this pass owes pass 25, and it is measured by a third party with two merged PRs as evidence

Pass 25 tabled `opensanctions/yente` (191★, MIT) as **"the confirm engine of the plane."** That is still
true for *identity*. It is **not** true for this plane's lists, and the evidence is in
`Mattbusel/us-restricted-parties`'s own README, which I read in full. On **2026-11-20** its author ran a
coverage check against **31 open-source name screens and sanctions datasets on GitHub**:

- **All 31 failed.**
- **22 carried none of DoD 1260H, the FCC Covered List or the UFLPA Entity List.**
- **20 never screen the BIS Entity List.**
- A **29.7K★** KYC template filters its OpenSanctions query to topics that **drop 3,691 export-control
  parties**, Military End Users included.
- A **90.9K★** dashboard **returned no match for 153 of 190 UFLPA entities** before a merged fix
  (`koala73/worldmonitor#10998`); through one standard loader **all 207 DoD 1260H entities loaded with
  empty names** (merged fix `moov-io/watchman#1019`).

⇒ 🔴 **"We screen against sanctions" does not mean "we screen against the forced-labour list," and on the
measured evidence it usually means the opposite. The default OpenSanctions-shaped configuration omits the
one list this plane is about.** For a client this is a *remediation* finding before it is a build finding,
and it is the cheapest billable hour on the plane. ⚠️ **Not verified by me:** the 31-screen audit is the
author's own published measurement; I read the README and confirmed the two PR numbers it cites exist as
links, but I did not re-run the audit or open the two pull requests.

### Licence defects recorded this pass

- ⛔ **#23 — a valid MIT text with an EMPTY licensor.** `UKHomeOffice/modern-slavery` (MIT, **1,059 B** ·
  `9d81509fffaa` → filtered **1,020 B** / `fe2a9817987f`, so the operative text is canonical) reads
  `Copyright (c) 2018` followed by **blank space where the holder belongs**. The grant is clean; **the
  licensor is unnamed**, so it cannot carry a provenance warranty as-is. This is the same *species* as
  pass 26's defect #22 (`boredbird/woe`, wrong licensor) and the opposite *instance*: there the holder was
  wrong, here there is none. ⚠️ Also **scope**: this is the National Referral Mechanism *victim-referral*
  app, not a supply-chain tool — adjacent, and tabled only for the defect.
- ⛔ **#24 — canonical licence identity destroyed by reformatting, and this is a NEW NOASSERTION
  mechanism.** `GlobalFishingWatch/forcedlabor` is Apache-2.0 with the grant verbs intact, yet the API says
  `NOASSERTION` because the file is **indented, carries a prepended copyright, drops the APPENDIX, and has
  no numbered section headings at all** (I diffed the section headings against canonical: 9 in the control,
  **0** here). ⇒ **Adds a fifth mechanism to the fleet's taxonomy, after (a) the R/CRAN `DESCRIPTION`
  convention, (b) canonical text under a non-standard filename, (c) real absence, and (d) a bespoke licence
  such as MVT 1.1.** Pass 26's governing rule is reconfirmed exactly: **the byte count narrows the candidate
  set, the sha identifies the file, and only reading the first line and the grant verbs identifies the
  licence.**
- ⚠️ **A data licence on an analysis repo.** `mila-studios/ai4h_aims-au` (15★, pushed 2026-08-15) is
  **CC-BY-4.0** (18,658 B · `f5b745ef9808`, first line `Attribution 4.0 International`). Usable with
  attribution; **it is not an OSI software licence and carries no patent grant.** Say so in the SOW.

## 2026-12-06 (pass 28) — the pre-market product register plane: four regions mandate an energy-label register, one publishes an API, and that one has 47 repositories against zero for the other three

**What this plane is.** Not the product's *environmental claim* (**pass 22**). Not the *packaging* or the digital
product passport (the PPWR/ESPR pass — `open-ppwr/openppwr`, `odal-node/dpp-core` are already tabled there and
are re-cited below, never re-discovered). Not the *recall* after a product is found unsafe (the GPSR/Safety Gate
pass, which owns `thartmannsgruber-ai/eu-product-safety-engine`). Not *who sells* it (**pass 25**) nor *who made*
it (**pass 27**). This plane is **the compliance record that must exist in a register BEFORE a retailer may list a
product, and the label the retailer must then display next to the price** — EU energy labelling under
Regulation (EU) 2017/1369 and its EPREL registry, with the cosmetics (CPNP), WEEE-producer, textile-fibre and
toy-safety regimes as the comparison cells.

**Virgin plane, censused with `\b` word-boundary regex over all eight files before a single search was run.**
`EPREL` **0**, `2017/1369` **0**, `energy labelling` **0**, `energy label` **0**, `energy efficiency class` **0**,
`ecodesign` **0**, `product fiche` **0**, `model identifier` **0**, `nested label` **0**, `distance selling` **0**,
`CPNP` **0**, `cosmetic product` **0**, `PIF` **0**, `product information file` **0**, `WEEE` **0**,
`stiftung-ear` **0**, `fibre composition` **0**, `1007/2011` **0**, `toy safety` **0**, `EN 71` **0**,
`declaration of conformity` **0**, `CE marking` **0**, `CE mark` **0**, `technical documentation` **0**,
`market surveillance` **0**, `ICSMS` **0**, `placing on the market` **0**, `pre-market` **0**.
⛔ **Measured and NOT virgin, so not reopened:** `GPSR` **27** / `Safety Gate` **9** (the product-safety pass),
`EPR` **81** / `packaging` **72** / `PPWR` **24** (the packaging pass), `2024/1781` **1** (an ESPR cross-reference),
`accessibility` **151** / `WCAG` **39**, `retail media` **88**, `EPCIS` **41** / `openEPCIS` **48** / `GS1` **107**
and `FSMA 204` **12** (pass 8's fresh-food traceability plane), `fiscalisation` **31** and `escheat` **22**
(the fiscal-receipt and gift-card planes). **Every one of those non-zeros was attributed to a section and the
line was read** — which is what killed three candidate planes before this one was chosen.

### The agent layer, and for once the honest answer is not "near-zero" but "the wrong side of the duty"

★★★ **There is no autonomous compliance agent on this plane. What there is, is a reader market.** Of the
**47** repositories `EPREL` returns, the substantive ones fetch, cache, scrape, explore or re-render the
registry's contents. **The number that file a registration is one**, it has no licence, and it is described
below. One regime, two markets, opposite supplies.

**All five permissive rows were read by bytes** from
`raw.githubusercontent.com/<slug>/<branch-verified-by-ls-remote>/<file>`, with `rust-lang/rust` **LICENSE-MIT**
(**1,068 B** · `b71bd43a069c`) and `apache/.github` **LICENSE** (**11,357 B** · `c71d239df917`) run as positive
controls **in the same loop**. ⚠️ **Declare your normaliser: these are RAW bytes and RAW sha256.** The Apache
figure reproduces this KB's own recorded constant exactly; the MIT figure does **not** reproduce this KB's
`1,020 B` / `fe2a9817987f`, because that one is filtered and mine is not — stripping the copyright line from
the control gives **1,023 B**, not 1,020. **Say which you used at every number.**

| Capability | Repo | Licence (raw bytes · raw sha256) | ★/forks | Last push | What was verified first-hand |
|---|---|---|---|---|---|
| **Render a legal EU energy label as SVG from registry data** | [marcmarine/energy-label](https://github.com/marcmarine/energy-label) | **MIT** (1,069 B · `a3d3f8233615`) | 5★/0f | **2026-11-26** | **Cloned: 57 files**, v1.2.0, `src/EnergyLabel.ts` + `src/eprel.ts` + `src/qrcode.ts` + `packages/react-energy-label`, docs and CI. **The highest-starred and only maintained producer-side tool on the plane.** ⚠️ **Implements 2 product groups — `smartphonestablets20231669` and `refrigeratingappliances2019` — and throws for the rest. Against the 15 labelled groups the Council counts, that is 2/15.** Keywords include `great-britain`, so it targets the GB label too |
| **Reach the registry API from a browser at all** | [marcmarine/eprel-api-proxy](https://github.com/marcmarine/eprel-api-proxy) | **MIT** (1,069 B · `a3d3f8233615` — **byte-identical to the row above, same author, same grant**) | 0★/0f | 2026-10-26 | "Proxy server for accessing the EPREL API with CORS support." ★ **Its existence is the finding: the registry's API cannot be called from a front end, so the plane's one maintained author had to ship a second repo to make his first one usable.** ⚠️ **It never appeared in `EPREL` sorted by stars — at 0★ it sits below any top-25 cut. I found it only by reading the flagship's source for outbound URLs** |
| **Typed client for the registry API** | [topten-dev/eprel-client](https://github.com/topten-dev/eprel-client) | **MIT** (1,067 B · `d96f214c5764`) | 0★/0f | 2026-04-20 | **Cloned: 38 files**, TypeScript, published to npm as `eprel-client`, CI green, Node ≥24. References **`eprel.ec.europa.eu/screen/requestpublicapikey`** ⇒ **the public API is key-gated behind a manual request screen.** ⚠️ **Its own README says "Schemas are manually generated so mistakes may exist"** — the registry publishes an OpenAPI schema and this client still hand-writes its types. ★ **`topten-dev` is Topten, the European efficiency NGO** (its sibling repos are `topten-image-tools` "for Topten editors" and `topten-maintenance-page`) — **an NGO wrote the plane's API client, not an obliged party** |
| **Bulk collection of the data a label needs** | [oisaev/eprel_collector](https://github.com/oisaev/eprel_collector) | **MIT** (1,072 B · `3e9d8ce3989d`) | 1★/0f | 2023-12-13 | **Cloned: 33 files**, Python 3.11 / Poetry / asyncio / aiohttp, models for `products_by_category`, `products_common_info`, `value_change_log`, `pdf_commit`; hits `/api/products/`, `/qr/`, `/screen/product/`. ★ **README is in RUSSIAN** — a sixth language on this plane, invisible to every English, Spanish, Portuguese and Chinese query I ran. Dormant three years; listed with its date so no later pass re-discovers it as new |
| **Consumer-side comparison front end** | [danielgrosssavoy/eprel_smart_buy](https://github.com/danielgrosssavoy/eprel_smart_buy) | **MIT** (1,075 B · `1a634cbcd15b`) | 0★/0f | 2026-04-07 | **Cloned: 37 files.** Compares appliances on efficiency, running cost and repairability. ⛔ **Read the tree before believing the README: `src/features/washing-machines/data/mockWashingMachines.ts` — it runs on MOCK DATA.** Real repo, real licence, **not a registry integration**. Recorded so it is not mistaken for one |

**Five permissive rows, and that is all there are. Written as five because five were found.** The two repositories
that matter most on this plane are **not** in the table above, because neither can be adopted:

| Repo | Licence status, proved | Why it is the most important artefact here anyway |
|---|---|---|
| [Facilo-es/labelfill](https://github.com/Facilo-es/labelfill) | **NO LICENCE FILE in 15 filename variants on `main`** — but `labelfill.php` and `readme.txt` both declare `License: GPLv2 or later` | ★★★ **The exact dealer-side product this pass identified as missing, and it already exists.** WooCommerce plugin, **18 files / 124,889 B**, PHP, `created_at` **2026-11-14**, pushed **2026-11-30** — **22 days old**. Fills the label *and* the product fiche from the registry by registration number: `class-api.php`, `class-arrow.php` (the class-arrow-plus-link option the Commission's dealer FAQ permits), `class-display.php`, `class-product-fields.php`, `class-refresh.php`, `class-wizard.php`. Builds `eprel.ec.europa.eu/qr/` links (5 occurrences) and cites the registry's own terms-of-service URL. ⛔ **Copyleft declared, text not shipped: not adoptable for proprietary client work, but it is the reference implementation and the author can be asked.** 🔴 **It is Spanish, 0★, and it appeared in NO English query** |
| [Sschaefter/EPREL_Dataconverter](https://github.com/Sschaefter/EPREL_Dataconverter) | **NO LICENCE FILE in 15 filename variants on `master`** (and `master` is its only branch — `ls-remote` says so) | ★★ **The only filing-side tool on the plane, and it is the write side's epitaph.** **Cloned: 237 files / 76,061,699 B.** Contents read first-hand: a **10,393,600 B `.msi` installer**, an **8,640,863 B vendored `EprelExchangeModel-2.7.10-SNAPSHOT.jar`** (the EU's own exchange model, at an unreleased snapshot version), **`Selenium.WebDriver` 3.141.0 and three separate copies of `geckodriver.exe`**, 37 DLLs, 23 `.vb` files, and committed Visual Studio IDE state (`.vs/**/FileContentIndex`, `.suo`, `VSWorkspaceState.json`). **No `.cs` source at all.** 🔴 **Selenium is the whole finding: the registry publishes a read API and no write API, so the one person who automated filing did it by driving the web form in a browser.** ⛔ Unadoptable twice over — no grant from the author, plus a redistributed EU artefact at a snapshot version |

### What the comparison cells say, and the variable is not what pass 27 would predict

Pass 27 established that a duty recruits open-source code where **a screenable list** meets **a consequence at a
chokepoint**. Every cell below has a chokepoint — you may not place the product on the market without the record —
and every cell has a register. **They differ only in whether the register is machine-readable, and the supply
follows that variable and nothing else.** All counts first-hand this pass via `gh api -X GET search/repositories`:

| Regime | Register | Machine-readable? | GitHub supply, measured |
|---|---|---|---|
| **EU energy labelling** (2017/1369) | EPREL, public | **Yes — public API, key-gated** | `EPREL` **47**, of which 5 permissive and real |
| **EU cosmetics** (1223/2009) | CPNP, non-public | **No** — no public search, no API | `CPNP cosmetic` **2**, `cosmetic product notification` **8**, `cosmetic notification portal EU` **0** |
| **WEEE / battery producer registration** | National registers, per member state | **No** — per-state web lookups | `WEEE registration` **0**, `WEEE producer register` **0**, `stiftung ear` **0** |
| **EU textile labelling** (1007/2011) | **No register at all** — label-only duty | n/a | `fibre composition textile` **2** |
| **Toy safety / CE declaration of conformity** | **No register** — documentation held by the manufacturer | n/a | `toy safety EN71` **0**; generic `declaration of conformity` **26**, `CE marking` **78** |

⚠️ **One premise of mine was wrong and the correction strengthens the row rather than weakening it.** I expected
CPNP to be closed to everyone but authorities and poison centres. It is not: the Commission lists **competent
authorities, European poison centres, responsible persons — and distributors of cosmetic products**, i.e. the
retailer has access, with poison centres restricted by Article 13(6) to medical-treatment use.
⇒ **CPNP grants the obliged party AND the retailer access and still has no code. Access is not the variable;
BULK MACHINE ACCESS is.** [Commission CPNP pages via search; the portal itself was not reached — see the channel
gap in `intel/market.md`.]

### Cross-references, not re-discoveries

`gs1/gs1-syntax-engine` (Apache-2.0) and `gs1/GS1_DigitalLink_Resolver_CE` (Apache-2.0) are **already in this KB**
and are the right layer for the 2D code that will carry the registry link under the 2026 proposal; `open-ppwr/openppwr`
and `odal-node/dpp-core` (both Apache-2.0) are **already in this KB** and are the passport layer this register is
being wired into. **None was re-measured this pass and none is re-tabled. Check the KB before guessing a slug.**

## 2026-12-06 (pass 29) — the repair & spare-parts obligation plane: the repairer's artefact has exactly one implementation on earth, it is Apache-2.0 and 28 days old, and the number the *seller* owes has none

★★★ **The plane this KB flagged three times and never worked.** `right to repair` was recorded as a dated gap
in pass 10 (272 repos, "top results are *automotive*"), repeated in pass 12 and again in `verticals/solutions.md`.
This pass worked it as a plane and the flag turns out to have been measuring the wrong thing: the retail supply
is not merely thin, **the duty itself mostly does not land on the retailer** — and where it does, it lands as
two numbers, one of which now has a real implementation and the other of which has none.

**All figures below measured first-hand on 2026-12-06** via `gh api -X GET search/repositories`, existence via
`git ls-remote`, licences read by **HTTP status + RAW byte count + RAW sha256** from `raw.githubusercontent.com`
across **14 filenames × 2 branches = 28 probes** per repository.

### Tier 1 — the one artefact of this plane

| Agent-layer artefact | Repo | Licence, proved | ★ | Created / pushed | What it is |
|---|---|---|---|---|---|
| 🆕 **The ERIF, and the only implementation on earth** | [afkzonagroup/fixform](https://github.com/afkzonagroup/fixform) | **Apache-2.0** (`LICENSE` **11,358 B** · `cfc7749b96f6`) **+ `NOTICE` 620 B** | 0★/0f | **created 2026-11-08 · pushed 2026-12-06 (the day of this pass)** | The European Repair Information Form (Dir (EU) 2024/1799 Art. 4 + Annex I) as a library: validation, the 30-day validity rule, HTML/text/e-mail renderers, a web component, React and Vue wrappers, a CLI and a server handler. **Cloned and read: 83 files / 792,663 B**, 22 test files, SPDX header in every source file, and `src/law.ts` citing CELEX `32024L1799`, `32019L0771` and **`31971R1182`** (how EU acts count periods in days). `data/annex-i.json` is **97,378 B and holds exactly 24 entries** — the 24-language claim **verified by counting, not by reading the README**. |

⚠️ **Three conditions to put in the engagement note before anyone adopts it**, all read from the tree:
1. **`NOTICE` is present**, so Apache-2.0 §4(d) applies: any redistribution must carry it. Most Apache repos in
   this KB have no NOTICE and this obligation never arises; here it does.
2. **`CLA.md` v1.0 (2026-11-08)** assigns contribution rights to **MB AFKzona Group, a small partnership
   registered in Lithuania**. Contributing back is a legal step, not a pull request.
3. **`TRADEMARKS.md`** reserves the name and says so plainly: *"The Apache License 2.0 lets you use, change and
   redistribute the code. It does not grant rights to the name (section 6 of the licence)."* **Fork it, do not
   ship it under its own name.** ⇒ A correctly-licensed repo can still constrain the deliverable's branding —
   and this is the first repo in this KB where the author wrote that constraint down himself.

### Tier 2 — the dataset and schema layer, and why none of it is a grant

| Artefact | Repo | Licence, proved | ★ | Pushed | Verdict |
|---|---|---|---|---|---|
| France's own repairability-index schema | [etalab/schema-indice-reparabilite](https://github.com/etalab/schema-indice-reparabilite) | **Licence Ouverte 2.0 / Open Licence 2.0** (`master/LICENSE.md` **7,520 B** · `6fa876f0d97f`) — **API reported `NOASSERTION`; the file is a real permissive grant** | 0★/1f | 2024-10-11 | ✅ **Usable.** The French state's attribution-only licence, published by Etalab. Stale but authoritative: this is the shape the index is *declared* in. |
| The repair commons' data standard | [openrepair/datastandard](https://github.com/openrepair/datastandard) | ⛔ **NO LICENCE FILE — 28 × HTTP 404** | 6★/0f | 2024-05-30 | ⛔ Grants nothing |
| Its predecessor | [TheRestartProject/OpenRepairDataStandard](https://github.com/TheRestartProject/OpenRepairDataStandard) | ⛔ **NO LICENCE FILE — 28 × HTTP 404** | 6★/0f | 2020-10-21 | ⛔ Grants nothing |
| The 305,649-record dataset | [openrepair/data](https://github.com/openrepair/data) | ⛔ **NO LICENCE FILE — 28 × HTTP 404.** Its `README.md` line 21 **declares CC BY-SA 4.0** | — | — | ⚠️ **Declared, not granted — and share-alike either way** |
| Its scripts | [openrepair/tools](https://github.com/openrepair/tools) | ⛔ **NO LICENCE FILE — 28 × HTTP 404** | — | — | ⛔ Grants nothing |
| An ORDS-profile data-quality checker | [benjaminursu-hub/csv-triage](https://github.com/benjaminursu-hub/csv-triage) | **MIT** (1,070 B · `ca967a050994`) | 0★/0f | 2026-10-16 | ✅ Usable; rule-based CSV checks with an Open Repair Data Standard profile |
| The only repairability-score dataset in open source | [xiongchiamiov/ifixit-repairability-scores](https://github.com/xiongchiamiov/ifixit-repairability-scores) | **WTFPL** (472 B · `838ba1c7363a`) | 11★/1f | **2013-10-14** | ⚠️ Permissive to the point of uselessness in an enterprise review, and **13 years stale** |

🔴 **THE REPAIR COMMONS GRANTS NOTHING IN ITS OWN REPOSITORIES.** Four Open Repair Alliance / Restart Project
repositories — the standard, its predecessor, the data and the tools — **112 licence probes, 112 × 404, zero
licence files.** The dataset's only grant is **one line in a README declaring CC BY-SA 4.0**, which is this KB's
"declaration, not a grant file" defect *and* share-alike if honoured. ⇒ **A model or derived dataset built on
the 305,649 repair records inherits a share-alike claim that is asserted in prose by a party that never filed
it.** For a client deliverable this is worse than a clean copyleft: there is nothing to comply *with*.

### What the agent layer does **not** contain, measured

The seller-side number this plane actually turns on — **the 12-month extension of the legal-guarantee liability
period when the consumer chooses repair** (the Art. 16 amendment to Dir (EU) 2019/771) — has **no
implementation anywhere, including inside `fixform` itself**: `grep -rn "12.*month|liability period|extend"`
over its `src/` returns **only unrelated matches** (a `BodyTooLarge extends Error`, a month-range check in
`core/time.ts`). `warranty period calculator` → **0 repositories**.

⇒ ★★★ **The repairer's artefact is built. The seller's arithmetic is not.** The ERIF is owed by the repairer and
has a production-shaped Apache-2.0 implementation 28 days after it was created. The guarantee extension is owed
by **the retailer** — the party this KB exists to serve — and is at an exact zero in every language probed.

## 2026-12-07 (pass 30) — the recurring-commerce cancellation & auto-renewal plane: the commons built nine ways to *catch* a violation and zero ways to *comply*, and every one of them was created after the federal rule died

★★★ **The first plane in this KB where the entire open-source supply is adversarial.** Nine repositories sit on
this plane. Every one of them is an **auditor, scanner or checker** — it inspects somebody else's cancellation
flow and reports whether it breaks the law. **Not one is a cancellation flow, a consent ledger or a
renewal-notice scheduler.** The obligated party — the retailer — has nothing to install. What exists is nine
ways to be found out.

**All figures below measured first-hand on 2026-12-07.** Discovery and metadata via
`gh api -X GET search/repositories` (with `repo:<slug>` for per-repository fields, because **`gh api
repos/{owner}/{repo}` returns HTTP 403 in this environment** — see the method notes). Existence via
`git ls-remote --exit-code <url> HEAD`, **9/9 live, plus 3/3 invented negative controls correctly dead**.
Licences read by **HTTP status + RAW byte count + RAW sha256** from `raw.githubusercontent.com` across
**16 filename variants** on the default branch.

### Tier 1 — permissive, and the two that are actually substantial

| Agent-layer artefact | Repo | Licence, proved | ★ | Created / pushed | What it is |
|---|---|---|---|---|---|
| 🥇 **The only one still being worked on** | [checkbox-site/checkbox](https://github.com/checkbox-site/checkbox) | **MIT** (`LICENSE` **1,065 B** · `9200d7b2fac8`) | 0★/1f | created **2026-11-01** · pushed **2026-12-05** (2 days before this pass) | 2,635 KB TypeScript. Checks Stripe subscription checkouts, e-mails and cancel flows against US auto-renewal law; **the CLI runs offline**. Self-describes as covering FTC ROSCA, California ARL and 27 states. The only repo on the plane with a fork. |
| 🥈 **The most jurisdictionally specific** | [dragonincjp-droid/us-click-to-cancel-auditor](https://github.com/dragonincjp-droid/us-click-to-cancel-auditor) | **MIT** (`LICENSE` **1,082 B** · `9b5918632337`) | 0★/0f | created **2026-11-25** · pushed 2026-11-25 | 78 KB TypeScript. "Zero-Playwright" HTTP auditor whose **description names the statutes individually**: CA AB 2863, NY ARL, **NYC Oct 2026 Rule**, **CO SB 25-145 B2B SaaS**, federal ROSCA, CA SB 478 drip fees. Ships HTML/JS remediation and a standby MCP server. ⇒ **Its description was a research lead that paid: three of those instruments were unknown to this KB and all three verified.** |
| The largest tree | [GerardoRdz96/reclause](https://github.com/GerardoRdz96/reclause) | **MIT** (`LICENSE` **1,070 B** · `fdd67f0e26d4`) | 0★/0f | created 2026-06-27 · pushed 2026-08-01 | 3,413 KB TypeScript — the biggest on the plane. "Deterministic, statute-cited" ARL / negative-option scanner. Self-labelled *educational, not legal advice*. Four months stale. |
| ★ **The law itself, as data** | [checkbox-site/auto-renewal-laws](https://github.com/checkbox-site/auto-renewal-laws) | **CC-BY-4.0** (`LICENSE` **18,657 B** · `9ba9550ad484`; first line *"Attribution 4.0 International"*) | 0★/0f | 2026-11-01 | **Not code — the statute as a typed catalogue.** See `repos/foundations.md` for the full measurement. **215 requirements / 36 laws / 53 jurisdictions**, every row carrying a citation, `source_url`, `effective_date`, a notice window and an `exposure` object. |
| Reference implementations | [checkbox-site/templates](https://github.com/checkbox-site/templates) | **MIT** (`LICENSE` **1,065 B** · `9200d7b2fac8` — **byte-identical to its sibling**) | 0★/0f | 2026-11-01 | 52 KB. Next.js and Express + Stripe subscription templates with the auto-renewal checks wired in. ⇒ **The closest thing on the plane to a build-side artefact, and it is a scaffold, not an engine.** |

### Tier 2 — real, but the licence or the maintenance disqualifies it

| Artefact | Repo | Licence, proved | ★ | Created / pushed | Verdict |
|---|---|---|---|---|---|
| The broadest *claim* on the plane | [AiSophical/FairCancel](https://github.com/AiSophical/FairCancel) | **AGPL-3.0** (`LICENSE` **34,523 B** · `0d96a4ff68ad`) | 0★/0f | created **2026-05-19** · pushed **2026-05-19** | ⚠️ **Claims "ROSCA, 35+ US states, EU, UK, Visa, Mastercard" — the only repo on the plane claiming non-US coverage, and the claim is unverified.** 257 KB Python, **created and last pushed on the same day**: dumped, never maintained. 🟢 **Its licence hash is this KB's own AGPL-3.0 constant — see the method notes for the cross-pass match.** AGPL on a compliance engine that would sit in a checkout path is a hard conversation with a client's counsel. |
| ⛔ Auto-generated | [openclaw-mcp-vps/subscription-cancellation-compliance-checker](https://github.com/openclaw-mcp-vps/subscription-cancellation-compliance-checker) | ⛔ **NO LICENCE FILE — 16 × HTTP 404.** Absence **affirmable**: channel proved open by `README.md` 200, `package.json` 200, `tsconfig.json` 200 | 0★/0f | 2026-05-13 · 2026-05-13 | ⛔ Grants nothing. Its own description reads *"OpenClaw auto-generated tool"* — machine-produced, 27 KB, single-day. **Named here so the next pass does not mistake it for supply.** |
| ⛔ Unlicensed demos | [Chazzz/click-to-cancel-2](https://github.com/Chazzz/click-to-cancel-2) · [therealcpain/nyc-click-to-cancel-demo](https://github.com/therealcpain/nyc-click-to-cancel-demo) | ⛔ **NO LICENCE FILE — 16 × HTTP 404 each.** Absence **affirmable**: `.gitignore` 200 for the first; `README.md` 200 + `index.html` 200 + `app.js` 200 for the second | 0★/0f each | 2025-09-24 / 2026-09-13 | ⛔ Grants nothing. The second is a **demo of the NYC rule specifically**, built the month before that rule took effect. |

### The dateable finding: 9 of 9 post-date the vacatur

The FTC's Negative Option Rule was vacated by the Eighth Circuit on **2025-07-08**. The creation dates of every
repository on this plane: **2025-09-24, 2026-05-13, 2026-05-19, 2026-06-27, 2026-09-13, 2026-11-01 ×3,
2026-11-25.** ⇒ ★★★ **Every single one was created *after* the federal rule was struck down, and three of the
nine in the same five weeks.** The supply did not follow the federal rule — **it followed the rule's collapse
into state and municipal law.** The newest repo on the plane names a *city* ordinance in its description.

### What the agent layer does not contain, measured

- `"cancellation button"` → **6 repositories** in all of GitHub. `kundigungsbutton` → **0**, despite Germany
  having mandated that exact button since 2022-07-01 and the Bundesgerichtshof ruling on it twice in 2026.
- `"automatic renewal" compliance` → **1**. `"subscription compliance"` → **5**. `"ARL compliance"` → **0**.
- **No renewal-notice scheduler exists.** The duty's hardest artefact is a date calculation against 23 distinct
  statutory windows (see `intel/trends.md`), and nothing on GitHub implements it.
- **No consent ledger exists.** California § 17602 requires the enrolment consent record to be *retained for
  three years, or one year after termination, whichever is longer*. Nothing implements that retention rule.

⇒ ★★★ **The asymmetry restated as a sentence a client will recognise: there are nine open-source ways to
discover that your checkout is illegal, and none to make it legal.** Pass 28 found a 47-to-1 split between the
read side and the write side of a register; pass 29 found the repairer's side built and the seller's side empty.
**This pass is the sharpest instance yet of the same shape: the auditor's side is 9, the obligated side is 0.**

## 2026-12-08 (pass 31) — the total-price & mandatory-fee disclosure plane: nine implementations, every one of them points at the merchant, and the only structured encoding of the one enforcing regulator's rules has no licence

**The plane.** Whether the first price a shopper sees is the price they pay. Trade press calls it *junk fees*;
statute calls it *total price* (16 CFR 464, 940 CMR 38), *all-in pricing* (SB 478 commentary), *Gesamtpreis*
(PAngV), *monto total a pagar* (LFPC art. 7 Bis) and *drip pricing* (CCPA 2023, DMCC s.230). **This KB had
never measured it: `junk fee` returned 0 hits across all eight files before this pass, `total price` 1, and all
four hits for `drip pricing` were entries in an earlier pass's grep keyword list rather than prose.**

### The supply, measured by cloning all of it

**Nine repositories carry real work on this plane. All nine were cloned and read; none was taken on API
metadata.** Columns are measured, not reported: licences by normalised hash (see below), term counts by
`grep -rioF` over the working tree excluding `.git`.

| What the implementation actually does | Repo | Licence as measured | Size | On-plane evidence counted in its own tree |
|---|---|---|---|---|
| 🥇 **Broadest jurisdiction coverage on the plane** — HTTP-only auditor, no browser driver | [dragonincjp-droid/fake-reviews-dmcc-drip-pricing-auditor](https://github.com/dragonincjp-droid/fake-reviews-dmcc-drip-pricing-auditor) | **MIT** · `LICENSE` 1,082 B raw → **1,032 B norm, md5 `745e05f91f85`** | 692 KB / 29 files | `DMCC` ×135 · `16 CFR` ×48 · `465` ×66 · `464` ×6 · `CMA` ×46 · `SB 478` ×12 · `940 CMR` ×4 · `ROSCA` ×7 |
| 🥇 **The only typed, clause-cited encoding of India's 13 prohibited patterns** — and it cannot be used | [Kaustav23/quick-commerce-drip-pricing-tracker](https://github.com/Kaustav23/quick-commerce-drip-pricing-tracker) | ⛔ **NO LICENCE FILE** | 388 KB / 10 files | `CCPA` ×120 · `drip` ×102 · `dark pattern` ×49 · frozen dataclasses with `annexure_clause` per pattern |
| **Deepest engagement with the California statute anywhere in open source** — and it is a product, not a library | [imonroe/fee-clear](https://github.com/imonroe/fee-clear) | ⛔ **NO LICENCE FILE** | 1,456 KB / 94 files | `mandatory` ×178 · `California` ×114 · `junk fee` ×75 · `SB 478` ×72 · `drip` ×50 · `total price` ×45 · `464` ×28 · `1770` ×11 |
| **Only repo that names three regions at once** (India, Australia, Brazil) | [twisha3/NudgeTrace](https://github.com/twisha3/NudgeTrace) | ⛔ **NO LICENCE FILE** | 3,232 KB / 74 files | `drip` ×65 · `India` ×44 · `dark pattern` ×37 · `Australia` ×6 · `Brazil` ×6 · `464` ×6 · `465` ×5 |
| Browser extension, Manifest V3, detection performed locally | [AndreaAcanfora/trapradar](https://github.com/AndreaAcanfora/trapradar) | **MIT** · `LICENSE` 1,072 B raw → **1,032 B norm, md5 `745e05f91f85`** | 356 KB / 23 files | `dark pattern` ×12 · `drip` ×3 |
| **An agent skill rather than an app** — audits a storefront against EU/UK/US prohibitions | [kinerette/claude-code-ecommerce-dark-patterns](https://github.com/kinerette/claude-code-ecommerce-dark-patterns) | **MIT** · `LICENSE` 1,062 B raw → **1,032 B norm, md5 `745e05f91f85`** | 328 KB / 13 files | `DMCC` ×30 · `16 CFR` ×16 · `California` ×15 · `drip` ×14 · `dark pattern` ×13 · `ROSCA` ×9 |
| Chrome extension; highest raw `drip` density of any repo measured | [cagataycode/dark-pattern-detector](https://github.com/cagataycode/dark-pattern-detector) | ⛔ **NO LICENCE FILE** | 684 KB / 26 files | `drip` ×194 · `dark pattern` ×16 |
| Web agent built for a vendor hackathon | [Vamp6969/darksight](https://github.com/Vamp6969/darksight) | ⛔ **NO LICENCE FILE** | 332 KB / 15 files | `drip` ×12 · `CCPA` ×9 · `dark pattern` ×8 |
| **Academic instrument, not a tool** — storefront built for Yale Law School drip-pricing research | [eric-sun92/surveyALP](https://github.com/eric-sun92/surveyALP) | ⛔ **NO LICENCE FILE** | 6,472 KB / 82 files | `CMA` ×44 · `drip` ×28 · last pushed **2024-01-17**, the only pre-2025 repo on the plane |

**All nine are 0★.** Every URL above re-resolved by `git ls-remote -h` against two bogus controls: **14 live,
0 dead, controls 0 refs** (see method notes in `compose/patterns.md`).

### 🔴🔴 The finding that decides whether Globant can use any of it

**Every one of the nine detects a violation. Not one renders a lawful price.** Eight are consumer-side or
auditor-side (extensions, scrapers, graders, a research storefront); the ninth, `fee-clear`, is a paid SaaS
assessment funnel — it ships `app/api/stripe/create-checkout-session/route.ts`, an `UnlockReportButton`, a
`pricing/` page and a `competitive_analysis/` folder profiling Termly, iubenda and OneTrust. **There is no
merchant-side library on this plane in any licence, anywhere.**

⇒ **This is the second consecutive plane in this KB with that exact shape.** Pass 30 recorded the cancellation
commons as *"nine ways to catch a violation and zero ways to comply."* This plane is nine and zero again, on a
different duty, with a disjoint set of authors. **Two independent instances make it a property of the duty
class, not of one plane: an obligation whose breach is visible from outside the merchant's systems recruits
adversarial supply, because a detector needs no access and a renderer needs the cart.**

### 🔴 The licence defect of this pass, and it is a failure mode the fleet has not yet recorded

[my788525/us-tenant-statutes-2026](https://github.com/my788525/us-tenant-statutes-2026) matched the plane's
keyword, **states `(MIT)` in its own description, titles its licence file `MIT License`** — and the GitHub API
returns `NOASSERTION`. **The API is right, for the third consecutive fleet pass.** Its `LICENSE` is **437 B
raw → 380 B normalised, md5 `34a3ff749335`**, which **misses the MIT constant `745e05f91f85` by 652 bytes**.
Reading it shows why: the text stops dead after the grant clause, replacing the permission-notice requirement
with the weaker *"subject to the above copyright notice."* and **omitting the entire warranty disclaimer and
liability limitation**.

🔵 **This is a new failure mode. Media pass 80's carve-out defect was text ADDED before the recognised licence
(a Commons Clause). This is mandatory text REMOVED from the end.** Both are invisible to a byte count — 437 B
reads as "a short licence" — and both are caught instantly by the normalised hash. ⚠️ **And it is the worst
clause to lose on this particular artefact: the repo is a dataset of statutory deadlines a client would rely
on, and the licensor has not disclaimed warranty on it.** The repo is also **off-plane for retail** — it is
landlord-tenant security deposits — so it is named here as a false positive and **no row above cites it**.

### 🔵 Where the plane's real agent opportunity sits

The duty is a **rendering** duty, which is unusual for this KB: it is discharged at the moment a price is
printed, not by filing an artefact with anyone. Nothing has to be submitted, so there is no form to generate
and no portal to integrate — **which is precisely why the commons built detectors instead.** The engineerable
asset is the **rule table plus a renderer**, and this pass built and executed one (`Pattern 124`): nine
jurisdictions, **four distinct lawful headline numbers for one identical cart, under three different
transforms**. No repository above implements more than one transform.

## 2026-12-09 (pass 32) — the product data-carrier & digital product passport plane: the first plane in this KB whose binding text mandates the open-source property by name, and the only one where ranking the commons by stars puts five artefacts on top that fail for five different reasons

🥇🥇🥇 **THE HEADLINE, AND IT IS A SENTENCE FROM THE REGULATION ITSELF, NOT FROM AN ANALYST.** Article 77(5) of
Regulation (EU) 2023/1542 requires that all information in a battery passport *"shall be based on open
standards and be in an interoperable format, transferable through an open interoperable data exchange network
**without vendor lock-in**, machine-readable, structured and searchable."* ⇒ ***!!! **IN THIRTY-ONE PRIOR
PASSES THIS KB HAS ARGUED THE OPEN-SOURCE CASE COMMERCIALLY. HERE THE BINDING TEXT ARGUES IT: A CLOSED,
PROPRIETARY PASSPORT PLATFORM IS NOT MERELY A WORSE CHOICE, IT IS FACIALLY AT ODDS WITH THE ARTICLE THAT
GOVERNS THE DELIVERABLE. THIS IS THE STRONGEST SINGLE SENTENCE A GLOBANT PROPOSAL ON THIS PLANE CAN QUOTE.*** !!!

⚠️ **PROVENANCE, STATED UP FRONT BECAUSE EVERY REGULATORY QUOTE IN THIS PASS DEPENDS ON IT.** The article text
above and below was read from **[lexifina/european-union-law](https://github.com/lexifina/european-union-law)**,
a git history of EU law whose `REPRODUCE.md` names its source as the **Publications Office of the European
Union's Cellar repository, retrieved 2026-11-03, under Commission Decision 2011/833/EU on the reuse of
Commission documents**. It is a **MIRROR, not the Official Journal**, it has **0 stars and 0 forks**, and
`eur-lex.europa.eu` is unreachable from this session so **nothing was cross-checked against the OJ**. This is a
large step up from the law-firm blogs 31 prior passes relied on and it is **still not the OJ**. Treat as
near-primary; see `G32-1`.

### 🔴 The duty lands in 71 days and it is WIDER than every vendor source says — settled against the text

Two compliance vendors flatly contradicted each other on scope, so this pass read the article. **Article 13(6)
decides it, and the answer is the broad one:**

> *"From 18 February 2027, **all batteries** shall be marked with a QR code as described in Part C of Annex VI.
> The QR code shall provide access to the following: (a) for LMT batteries, industrial batteries with a
> capacity greater than 2kWh and electric vehicles batteries, the battery passport in accordance with Article
> 77; (b) **for other batteries**, the applicable information referred to in paragraphs 1 to 5 of this
> Article, the declaration of conformity referred to in Article 18, the report referred to in Article 52(3)
> and the information regarding the prevention and management of waste batteries laid down in Article 74(1),
> points (a) to (f); (c) for SLI batteries, the amount of cobalt, lead, lithium or nickel recovered from waste
> and present in active materials in the battery…"*

⇒ ***!!! **THE PASSPORT IS NARROW AND THE QR CODE IS UNIVERSAL, AND IT IS THE QR CODE THAT MAKES THIS A RETAIL
PLANE RATHER THAN AN AUTOMOTIVE ONE. ONLY THREE BATTERY CLASSES NEED A PASSPORT. EVERY OTHER BATTERY — THE AA
CELLS ON A SUPERMARKET SHELF — NEEDS A QR CODE RESOLVING TO FOUR NAMED DOCUMENT CLASSES, AND A GROCER WHO
SELLS OWN-BRAND BATTERIES IS THE ECONOMIC OPERATOR PLACING THEM ON THE MARKET.*** !!! 📌 **The vendor reading
that "batteries at or below 2 kWh do not need a passport" is TRUE AND MISLEADING: they need the carrier and
four document classes behind it.** 🔵 **Art 13(7) closes the escape hatch a retailer would reach for first:
where printing on the battery is not possible, the QR code "shall be affixed to the packaging and to the
documents accompanying the battery" — so a small cell does not drop out of scope, it moves the duty onto
packaging artwork, which is a retail private-label process.**

### 🥇 A vendor claim corrected against the text, and the correction changes what an engineer builds

A widely-republished compliance page states the data carrier must be *"a QR code compliant with ISO/IEC
18004"*. **Article 77(3) says something else:**

> *"The QR code and the unique identifier shall comply with the ISO/IEC standards 15459-1:2014, 15459-2:2015,
> 15459-3:2014, 15459-4:2014, 15459-5:2014 and 15459-6:2014 or their equivalent."*

**Six parts of ISO/IEC 15459 — the UNIQUE-IDENTIFIER family — and no mention of 18004 anywhere in Art 77.**
🔵 **Where 18004 IS binding is California: 13 CCR § 1962.6 requires the label's digital identifier to follow
the ISO 18004:2015 QR code standard for 2026-and-later model-year vehicles.** ⇒ 📌 **THE TWO JURISDICTIONS
STANDARDISE DIFFERENT LAYERS OF THE SAME STICKER — CALIFORNIA THE SYMBOLOGY, THE EU THE IDENTIFIER. That is
not a conflict, it is a NON-OVERLAP, and it is worse for a delivery team than a conflict would be: an
implementer who codes to 18004 has built the barcode and not the identifier, and will pass a Californian
inspection while failing an EU one.** ⚠️ **Annex VI Part C, which Art 13(6) points at for the QR description,
is NOT in the mirror (`G32-3`) — so this pass can say what Art 77(3) requires and CANNOT say that 18004 is
absent from the Regulation as a whole.**

### The agents, ranked by stars — and the top five fail for five different reasons

🔴 **EVERY LICENCE BELOW WAS BYTE-READ from `raw.githubusercontent.com` over 10 filename paths with
`%{http_code}` as the sole guard, then fingerprinted by code committed to this repo at
`compose/pass32_licfp.py`. None is recalled; pass 31 proved recall wrong 45% of the time.** Notation:
`sha256ns` = whole file with all whitespace deleted; `op` = the same over text BEFORE
`END OF TERMS AND CONDITIONS`, which is the only part that grants anything.

| Repo | ★ | Licence (badge) | Licence VERIFIED by bytes | Pushed | Verdict for Globant |
|---|---|---|---|---|---|
| [batterypass/BatteryPassDataModel](https://github.com/batterypass/BatteryPassDataModel) | 71 | *none* | **NO LICENCE FILE** — 0 of 10 paths, confirmed by globbing the whole cloned tree | 2026-09-14 | ⛔ **UNUSABLE: no grant exists.** The plane's most-starred artefact, BMWK-funded, is the field-level data model and cannot be built on |
| [gs1/GS1_DigitalLink_Resolver_CE](https://github.com/gs1/GS1_DigitalLink_Resolver_CE) | 66 | Apache-2.0 | `sha256ns ddacef491153` / 8,641 · **op `7b2ba0abe66a` / 7,694 = CANONICAL** | **2026-12-09** | 🟢 **THE ONE. Alive today, permissive, grant byte-identical to canonical, owned by the standards body.** Resolves the carrier Art 13(6) mandates |
| [eclipse-tractusx/digital-product-pass](https://github.com/eclipse-tractusx/digital-product-pass) | 50 | Apache-2.0 | `sha256ns bea600a92f44` / 8,755 · op `7b2ba0abe66a` CANONICAL | 2025-09-18 | ⛔ **ARCHIVED AND DEPRECATED** under Tractus-X TRG 7.09, *"because it was unmaintained and the security of this repository dependencies could not be maintained"* |
| [open-dpp/open-dpp](https://github.com/open-dpp/open-dpp) | 36 | AGPL-3.0 | `sha256ns a3693c3e84ec` / 28,156 · op `e809b723cb62` / 26,437 | **2026-12-09** | 🔴 **The most active full platform on the plane and AGPL-3.0** — unusable for proprietary client delivery; viable only as a hosted-for-client deployment |
| [uncefact/spec-untp](https://github.com/uncefact/spec-untp) | 33 | GPL-3.0 | `sha256ns db4017480bce` / 28,640 — **canonical GPL-3.0, proven against two 150k★+ controls** | 2025-11-14 | ⛔ **ARCHIVED.** The UN/CEFACT protocol spec; its TOOLING is alive, the spec repo is not |
| [eclipse-tractusx/industry-core-hub](https://github.com/eclipse-tractusx/industry-core-hub) | 26 | Apache-2.0 | `sha256ns ddacef491153` / 8,641 · op `7b2ba0abe66a` CANONICAL | 2026-12-07 | 🟢 **The named successor** to the archived flagship, and the plane's only repo with MORE FORKS (37) THAN STARS (26) — an implementation consortium, not a popularity project |
| [uncefact/project-vckit](https://github.com/uncefact/project-vckit) | 25 | GPL-3.0 | `sha256ns db4017480bce` / 28,640 canonical — read on branch **`next`**, not `main` | 2026-11-30 | 🔴 UNTP's live verifiable-credentials toolkit. GPL-3.0 |
| [openepcis/openepcis-dpp-ready](https://github.com/openepcis/openepcis-dpp-ready) | 15 | Apache-2.0 | `sha256ns 1d688920d130` / 8,182 · **op `d15857288ad5` / 7,697 — NOT CANONICAL (+3 chars INSIDE the grant)** | 2026-12-01 | ⚠️ **Semantic vocabulary harmonising GS1 / ESPR / UNTP / CEN-CENELEC JTC 24 — the most useful map on the plane, carrying a licence that is not the Apache-2.0 text.** See the metrology section |
| [artiso-ai/dppvalidator](https://github.com/artiso-ai/dppvalidator) | 10 | MIT | `sha256ns ce774af27ff5` / 894 | 2026-05-10 | 🟢 MIT DPP validator, 0 forks, dormant 7 months — a starting point, not a dependency |
| [uncefact/tests-untp](https://github.com/uncefact/tests-untp) | 10 | GPL-3.0 | `sha256ns db4017480bce` / 28,640 canonical, branch **`next`** | 2026-12-02 | 🔴 The UNTP conformance test suite — the thing you run to prove interoperability. GPL-3.0 |
| [odal-node/dpp-core](https://github.com/odal-node/dpp-core) | 2 | Apache-2.0 | `sha256ns b67bde7f84ae` / 8,207 · **op `da6b9fed94f9` / 7,698 — NOT CANONICAL, and §4(d) is ALTERED** | **2026-12-09** | 🔴 **Do not adopt without counsel reading the file.** Created days ago; its §4(d) attribution clause reads *"excluding **any** notices"* where Apache-2.0 reads *"excluding **those** notices"* |

🟢 **Eleven rows, every slug confirmed live by `git ls-remote -h` (1–82 refs) against two bogus controls at 0
refs.** ⚠️ **`curl -sI https://github.com/<slug>` remains INADMISSIBLE for liveness — fifth consecutive pass —
although the scheduled prompt still prescribes it.**

### 🥇🥇 The structural finding: the only usable leader is the one owned by the STANDARDS BODY

Rank this commons by stars and the top five are each unusable for a *different* reason — **no licence, archived
code, copyleft, archived spec** — and the single artefact that is simultaneously **alive, permissively
licensed, and carrying a grant proven byte-identical to canonical Apache-2.0** is **GS1's own resolver**. ⇒
***!!! **ON THIS PLANE THE CONSORTIUM PROGRAMME ARCHIVED ITS CODE, THE GOVERNMENT-FUNDED PROGRAMME SHIPPED NO
LICENCE, THE STARTUP CHOSE AGPL AND THE UN BODY ARCHIVED ITS SPEC. THE STANDARDS BODY IS THE ONLY OWNER CLASS
THAT KEPT A PERMISSIVE IMPLEMENTATION ALIVE — and it is not a coincidence, because GS1 sells membership and
identifiers rather than software, so its implementation is a cost centre it has no incentive to close.*** !!!
📌 **Pick the owner's BUSINESS MODEL, not the star count. It is the only one of the five signals that predicted
survival here.**

### 🧪 The agentic layer EXISTS on this plane — and weighs five stars

**Measured with controls in the same batch:** `"digital product passport" agent` = **12 repos**,
`"battery passport" agent` = 6, `"digital product passport" LLM` = 4, `"digital product passport" MCP` = 4;
**negative control `zzqq-negative-control-pass32-nonexistent` = 0, positive control `ffmpeg` = 71,709.** **Nine
of the twelve are genuinely on-plane** (not the word-split homonym that gave media pass 93 a false zero) — and
**they sum to 5 ★ between all of them**, the oldest created this year.

🔵 **A NEW ARTEFACT CLASS THE FLEET HAS NOT RECORDED: Agent Skills packages as the DPP delivery vehicle.**
[ostheimer/qr3-skills](https://github.com/ostheimer/qr3-skills) ships *"portable Agent Skills for QR codes, API
integration and EU Digital Product Passport"*, and [veribl-inc/skills](https://github.com/veribl-inc/skills)
(MIT) ships *"agent skills … turn product manuals into QR product pages and fill EU Digital Product
Passports"*. ⇒ **Two independent vendors chose a SKILL PACKAGE rather than a service or a library as the unit
of distribution for a compliance capability. That is the first time this KB has seen the agent-skill format
used as a compliance product, and it is cheap for Globant to match.** ⚠️ **Both are 0★ and neither licence was
byte-read (`G32-8`).** 🟢 **Also on-plane and Apache-2.0: [awasekhirni/SoverignTrace](https://github.com/awasekhirni/SoverignTrace),
an *"Agentic AI platform that automates EU Digital Product Passport compliance"* (0★, 2026-11-11), and
[family-labs/agent-dpp-verification-study](https://github.com/family-labs/agent-dpp-verification-study),
pre-registered studies of *how AI models read and check* passports — the only artefact on the plane that
treats the agent as the READER rather than the author.**

⇒ 📌 **THE OPPORTUNITY SHAPE, AND IT DIFFERS FROM EVERY PRIOR RETAIL PASS.** This plane is NOT "nobody built
it" (pass 30) and NOT "everyone built the detector" (pass 31). **The infrastructure layer is built, alive and
permissive (GS1); the data-model layer is built and UNLICENSED (BatteryPass); the orchestration layer between
them is twelve repositories weighing five stars.** The engineerable asset is the layer in the middle, and
`Pattern 131` is written as its cheapest test.

## 2026-12-10 (pass 33) — the front-of-pack nutrition warning-label plane: the agent layer this KB would have scored as empty is real, it is invisible to every repository-level census, and both of its complete implementations encode the wrong law

🥇🥇🥇 **This pass found a methodological defect in the previous thirty-two, and the plane that exposed it is
the one where it is most expensive.** For 32 passes this KB has censused supply at the **repository level** —
name, description, topics. On this plane that method returns the following, and the following is wrong:

| Token (repo-level census, 2026-12-10) | `total_count` | Top-10 star ceiling | Verdict the repo census supports |
|---|---|---|---|
| `nutri-score` | **377** | 33★ | Europe's **voluntary** scheme has a real commons |
| `nutriscore` | **270** | 233★ | same |
| `"FSSAI" label` | **48** | 2★ | India, where the duty is **still in litigation**, is the busiest jurisdiction on earth |
| `"health star rating"` | **17** | 9★ | ANZ's **voluntary** scheme has a calculator |
| `"nova group" food` | **13** | 4★ | thin |
| `"front-of-pack"` | **12** | 1★ | thin |
| `"etiquetado frontal"` | **18** | **0★** | LATAM's **mandatory** scheme has nothing with a single star |
| `"NOM-051"` | **8** | **0★** | Mexico has nothing — and **4 of the 8 are not even on-plane** |
| `"rotulagem nutricional"` | **3** | **0★** | Brazil has nothing |
| `"nutrition symbol" Canada` | **1** | **0★** | Canada, **mandatory since 2026-01-01**, has one repo on earth |
| `"Ley 27642" OR "Ley 27.642"` | **1** | **0★** | Argentina has one empty repo |
| `"sellos nutricionales"` | **0** | — | exact zero |
| `"advertencia nutricional"` | **0** | — | exact zero |
| `"PAHO nutrient profile" OR "OPS perfil de nutrientes"` | **0** | — | exact zero |
| `gmilano-invented-control-p33-alpha` (negative control) | **0** | — | the query works |
| `"zzqx nutritional octagon placeholder"` (negative control) | **0** | — | the query works |

🔴 **Then I ran the same plane through `search/code` instead, and the conclusion inverted.** The arithmetic of
LATAM's mandatory warning labels **is** implemented in open source. It is implemented inside repositories
called **`jacaranda`** (a tree) and **`nutrickeck_llm_bot`**, neither of which names a regulation, a country or
a nutrient anywhere a repository-level census can see it. 📌 **THE REPO CENSUS WAS NOT MEASURING SUPPLY. IT WAS
MEASURING SELF-DESCRIPTION — and compliance code is written by people who do not describe their repositories.**
⇒ **Every "the agent layer for this duty is empty" verdict in this KB's 32 prior passes was produced by the
method that fails here, and should be re-run at code level before it is quoted to a client (`G33-1`).**

### The agents and agent-facing tools, verified first-hand on 2026-12-10

Existence by `git ls-remote -h`; stars/forks/last-push/`default_branch` from the same `search/repositories`
payload; **licence by reading the file over `raw.githubusercontent.com`, and every absence confirmed with a
reachability witness** (a 200 from another path in the same repository) so that a 404 cannot be published as an
absence. Rows marked 🔎 were found **only** by `search/code` and are invisible to a name-and-description census.

| Agent / tool | Repo | Licence (read, not inferred) | Stars / forks | Last push | What it is, and what is wrong with it |
|---|---|---|---|---|---|
| 🔎 Chilean seal MCP server | [TumoDev/nutrickeck_llm_bot](https://github.com/TumoDev/nutrickeck_llm_bot) | **NONE** — absence confirmed (witness `mcp_server_sellos/sellos.py` 200, 1 026 B; `LICENSE` and `LICENSE.md` both 404) | 0★ / 0f | 2026-06-23 | **The only MCP server on earth that computes a LATAM warning-seal set.** Two servers: `mcp_server_sellos` (Chile, Ley 20.606) and `mcp_server_jumbo` (retailer catalogue). 🔴 **Encodes the FIRST-TIER vector — 350 kcal / 22.5 g / 6 g / 800 mg per 100 g — which Chile replaced at stage 3 with 275 / 10 / 4 / 400. Sodium is EXACTLY DOUBLE the limit in force, so it omits seals the law requires.** Has no README at all |
| 🔎 Mexican seal calculator + COFEPRIS service | [Alonsojc/jacaranda](https://github.com/Alonsojc/jacaranda) | **NONE** — absence confirmed (witness `README.md` 200) | 0★ / 0f | 2026-11-30 | `app/utils/nom051_helpers.py` and `app/services/cofepris_service.py`: a complete seal calculator with trans-fat and precautionary legends. 🔴 **Encodes Mexico as ABSOLUTE per-100 g (10 g sugars, 4 g saturated fat — which are CHILE's stage-3 numbers) where NOM-051 reasons in SHARE OF ENERGY; liquid sodium is 350 mg/100 ml against a reported 45. The denominator is wrong, not just the constants** |
| FSSAI label compliance agent | [VismayHS/FSSAI_Label_Compliance_Agent](https://github.com/VismayHS/FSSAI_Label_Compliance_Agent) | **NONE** — absence confirmed (witness `README.md` 200) | 2★ / 0f | 2026-11-28 | Multi-agent RAG that checks a label against India's FSSAI rules and **cites the exact clause behind every finding**. The clause citation is the property every other agent here lacks, and the one a regulator asks for |
| Front-of-pack claim checker | [agneshmp07/unpackt](https://github.com/agneshmp07/unpackt) | **NONE** — absence confirmed (witness `README.md` 200) | 0★ / 0f | **2026-12-09** | Checks front-of-pack claims against the pack's **own** label and FSSAI claim rules. Pushed the day before this pass — the freshest artefact on the plane |
| FoP rating + claim validator | [asifahmad1/fop-claim-validator](https://github.com/asifahmad1/fop-claim-validator) | **NONE** — absence confirmed (witness `README.md` 200) | 0★ / 0f | 2026-10-21 | Claim screening, disqualifier flags, **Nutri-Score 2023 and Health Star Rating in one tool** — the only repo found that spans two scheme families |
| Offline on-device label auditor | [atharvac9/-Label-Scanner-](https://github.com/atharvac9/-Label-Scanner-) | **NONE** — absence confirmed (witness `README.md` 200) | 1★ / 0f | 2026-09-02 | Offline packaged-food auditor that reads ingredient lists for FSSAI compliance and claims to **detect global regulatory divergences** — the cross-jurisdiction problem named out loud. ⚠️ The repository name carries a literal leading and trailing hyphen |
| FMCG label compliance auditor | [ssanskruti17-tech/FMCG-Label-Compliance-Auditor](https://github.com/ssanskruti17-tech/FMCG-Label-Compliance-Auditor) | **NONE** — absence confirmed (witness `README.md` 200) | 0★ / 1f | 2026-10-17 | OCR + information extraction + FSSAI rules to flag label inconsistencies |
| Nutrition-panel OCR microservice | [Medinz01/nutrition-label-ocr](https://github.com/Medinz01/nutrition-label-ocr) | **NONE** — absence confirmed (witness `README.md` 200) | 0★ / 2f | 2026-03-23 (branch `master`) | PaddleOCR service extracting structured **per-100 g** nutrition from Indian label images. **This is the input stage every seal calculator on this plane needs and almost none of them has** |
| Allergen/nutrition menu agent skill | [kod16-tr/restaurant-menu-allergen-nutrition-compliance](https://github.com/kod16-tr/restaurant-menu-allergen-nutrition-compliance) | **CC BY 4.0** — read, 18 846 B | 0★ / 0f | 2026-10-28 | Allergens, calories and nutrition on QR menus (Turkey's 2026 rule + EU 1169/2011), delivered as an **Agent Skill**. ⚠️ **A content licence on executable instructions** — permissive enough to use, but Creative Commons itself advises against CC for software, and it grants no patent peace |
| Offline Nutri-Score/NOVA CLI | [quantumnic/nutriscan](https://github.com/quantumnic/nutriscan) | **MIT** — read, 1 071 B, `eaf9b7a559ea` | 0★ / 0f | 2026-11-21 | Rust CLI over a local Open Food Facts copy: Nutri-Score, additives, NOVA. **Best-licensed offline tool on the plane** |
| Vernacular micro-processor co-pilot | [KYaswanthReddy/AhaarSetu](https://github.com/KYaswanthReddy/AhaarSetu) | **MIT** — read, 1 073 B, `eaf9b7a559ea` | 1★ / 0f | 2026-11-21 | Offline-first voice co-pilot for micro food processors: FSSAI label compliance, batch passports, unit costing. The only artefact here aimed at the **supplier** rather than the shopper |
| 🔎 Brazilian front-label evaluator | [Glawther/NutriScan](https://github.com/Glawther/NutriScan) | **NONE** — absence confirmed (witness `README.md` 200) | 2★ / 0f | 2026-10-13 | Open Food Facts lookup with **ANVISA RDC 429/2020** front-label evaluation plus NOVA and Nutri-Score. The only Brazil-facing evaluator found at any level |
| Mexican seal shopper app | [InfinityByFrank/Infinity-Sano](https://github.com/InfinityByFrank/Infinity-Sano) | **NONE** — absence confirmed (witness `README.md` 200) | 0★ / 0f | 2026-10-23 | Barcode → 0–100 health score with NOM-051 warning labels, additives and alternatives; mobile app plus ops dashboard |
| **Mexican law MCP server** | [elimorals/legalize-mx-mcp](https://github.com/elimorals/legalize-mx-mcp) | **MIT** — read, 1 086 B, `eaf9b7a559ea` | 10★ / 5f | 2026-10-30 | **MCP server and CLI over Mexican federal, state and municipal legislation with reform history.** The plane's one agent-callable primary-law source, and the best-licensed artefact in this table. ⚠️ **Measured: it does NOT contain NOM-051 (0 hits) — it carries *legislación*, and a norma oficial is not legislation** |
| 🔎 Spanish-language nutrition agent | [DanielRV11/nutri-agent](https://github.com/DanielRV11/nutri-agent) | **NONE** — absence confirmed (witness `README.md` 200) | 0★ / 0f | 2026-09-08 | A single `agente.py`; surfaced only by code search, named nothing a census would find |

**Licence distribution of the 15 rows, all read from bytes: MIT 4 · CC BY 4.0 1 · no licence 10.** 🔴 **Two
thirds of this plane's agent layer cannot be adopted by a client at all**, and the two artefacts that implement
the mandatory LATAM arithmetic — the only two on earth — are **both** in that two thirds.

### 🥇🥇 What the two complete implementations get wrong, and why it is the whole commercial case

Both were read line by line, and both were checked against the parameters in force:

| | `TumoDev/nutrickeck_llm_bot` (Chile) | `Alonsojc/jacaranda` (Mexico) |
|---|---|---|
| Claims to implement | *"sellos nutricionales Ley 20.606 (Chile)"* | *"NOM-051-SCFI/SSA1-2010 (Fase 3)"* |
| Energy, solids | 350 kcal/100 g | 275 kcal/100 g |
| Sugars, solids | 22.5 g/100 g | 10.0 g/100 g |
| Saturated fat, solids | 6.0 g/100 g | 4.0 g/100 g |
| Sodium, solids | **800 mg/100 g** | 350 mg/100 g |
| Sodium, liquids | 100 mg/100 ml | **350 mg/100 ml** |
| In force where it claims to apply | **275 / 10 / 4 / 400** (Chile stage 3) | **share of energy**: sugars ≥10 %E, saturated fat ≥10 %E, sodium ≥1 mg/kcal and/or ≥300 mg/100 g, liquids 45 mg/100 ml |
| Failure mode | **Stage-1 vector running in 2026.** Sodium 2×, sugars 2.25× too lenient ⇒ **omits required seals** | **Wrong denominator.** Absolute per-100 g where the law uses %-of-energy; liquid sodium ~7.8× too lenient |

🔴 **The Mexican one has implemented CHILE's stage-3 constants under MEXICO's regulation name.** `10 g` sugars
and `4 g` saturated fat per 100 g are Chile's final-stage numbers exactly. 📌 **This is not sloppiness about
numbers — it is the plane's central fact leaking into the code: there are two incompatible FAMILIES of
front-of-pack arithmetic, and a developer who does not know that will copy one country's table into another
country's function and get a plausible-looking answer that is wrong in both.** The parameter table, with its
source grades, is published in `intel/market.md` and the recipes in `compose/patterns.md` (`P137`–`P139`).

### Gaps, stated so a later pass does not read silence as coverage

- `G33-1` **The 32 prior passes' "empty agent layer" verdicts were produced at repository level and are not
  re-measured here.** This pass re-measured only its own plane. **Do not quote an earlier pass's zero without
  re-running it at code level.**
- `G33-2` **`search/code` was not exhausted.** I ran six code queries and read five files. The code-level
  commons for this plane is **larger than what is tabled above** and I did not bound it.
- `G33-3` **No agent artefact was executed.** Every claim above is from reading source, not from running it. The
  two wrong threshold vectors are read off literals in the file, which is strong; nothing about runtime is.
- `G33-4` **Argentina, Colombia and Peru have no agent-layer artefact in this table** — because none was found,
  not because none was sought. `"etiquetado frontal"` (18) and `"Ley 27.642"` (1) were the tokens used.
- `G33-5` **`misba26/fssai-label-compliance`, `saikiran1186/fssai-label-generator` and six more FSSAI repos
  appeared in the census and were NOT verified.** They are excluded from the table for that reason alone.

## 2026-12-10 (pass 34) — the fiscal-interchange & agentic-commerce plane: the agent layer splits in two by five orders of magnitude, and the one repo whose licence a studio would trust on sight is the one whose licence grants nothing about code

**Measured 2026-12-10.** The plane: how a retail sale is reported to the state (NF-e/NFC-e, CFDI, FatturaPA,
KSeF, Peppol/UBL, ZUGFeRD/Factur-X), the GS1/EPCIS event layer, and the new agentic-commerce protocols that sit
on top of checkout. Every row below was fetched from bytes on the repository's **actual `default_branch`**, with
liveness settled by **unpiped `git ls-remote`** and licences read as files, never inferred from a badge.

### The agent layer, measured

| Agent / protocol repo | Licence — READ FROM BYTES | Stars | Branch | Last push | What it does |
|---|---|---|---|---|---|
| [agentic-commerce-protocol/agentic-commerce-protocol](https://github.com/agentic-commerce-protocol/agentic-commerce-protocol) | **Apache-2.0** — 10,947 B, grant digest `c3716932c584`/7,717 | 1,615★ | `main` | 2026-07-18 | The ACP spec + JSON schemas for an agent completing a purchase at a merchant |
| [visa/trusted-agent-protocol](https://github.com/visa/trusted-agent-protocol) | 🔴 **NOT OPEN SOURCE** — bespoke 398 B notice opening *"By using, downloading, or installing this…"*; no OSI grant | 228★ | `main` | 2025-10-28 | Visa's scheme for a merchant to recognise a trusted shopping agent |
| [forter/trusted-agentic-commerce-protocol](https://github.com/forter/trusted-agentic-commerce-protocol) | **MIT** — 1,062 B, `eaf9b7a559ea`/859, anchor at 3.6 % | 180★ | `main` | 2026-12-02 | Agent-identity + intent signalling for fraud decisioning at checkout |
| [stateset/stateset-icommerce](https://github.com/stateset/stateset-icommerce) | **Apache-2.0 SHORT-FORM NOTICE** — 240 B, grant text absent (digest `3b1c5993f918`/181, *not* the 7,717 invariant) | 9★ | `master` | 2026-12-08 | Agent-driven commerce ops (orders, returns, RMAs) |
| [agentcentral-to/agent-central-mcp](https://github.com/agentcentral-to/agent-central-mcp) | 🔴🔴 **MODIFIED MIT** — 1,069 B, **859 characters (canonical length) but digest `2f46eda6c3f4`, not `eaf9b7a559ea`**. The defined term is **"Metadata", not "Software"** — see `T34-3` | 7★ | `main` | 2026-12-05 | MCP server exposing an agent/merchant directory |
| [marlon-agents/reforma-tributaria-mcp](https://github.com/marlon-agents/reforma-tributaria-mcp) | **MIT** — 1,072 B, `eaf9b7a559ea`/859, anchor at 4.3 % | 3★ | `main` | 2026-12-04 | MCP server over Brazil's 2026 IBS/CBS tax-reform rules |
| [linikers/nfe-brasil](https://github.com/linikers/nfe-brasil) | **MIT** — 1,118 B, `eaf9b7a559ea`/859, anchor at 8.4 % | 1★ | `main` | 2026-10-30 | NF-e issuance helper for Brazilian invoicing |
| [BrasilNFe/brasilnfe-mcp](https://github.com/BrasilNFe/brasilnfe-mcp) | **MIT + COMMERCIAL SUFFIX** — 1,405 B, `6f7bc666f9b4`/**1,147** (859 + 288). The suffix, quoted: *"This MIT license covers the contents of this repository only (configuration examples, documentation, schemas). The hosted MCP server at `https://api.brasilnfe.com.br/services/Mcp` is a commercial service operated by BrasilNFe LTDA"* | 0★ | `main` | 2026-06-12 | MCP server fronting a hosted NF-e service |

**Eight rows, eight real repositories, every licence read from bytes.** No header row and no example row has been
left in this table as data.

### 🥇🥇🥇 The finding: this plane's agent layer is two populations, and star count tells you which obligation you are looking at

**Agentic commerce (commercial opportunity, no statutory duty): 1,615 / 228 / 180 stars.**
**Fiscal interchange (a hard statutory duty in ~52 countries): 3 / 1 / 0 stars.**

That is a gap of **three orders of magnitude between the layer a retailer may adopt and the layer a retailer
must adopt**, and it runs the opposite way to intuition. 📌 **The mechanism, and it is not neglect:** the
statutory layer in LATAM is already discharged by mature *non-agent* libraries — `sped-nfe` (1,662★),
`nfelib` (229★), `CfdiUtils` (148★) — which have had a decade to consolidate. The agent layer there is thin
because the obligation is already met, not because it is unmet. 🔵 **Contrast with `media` pass 96, which found
its regulated artefact at 51★ against unregulated analytics at 41,478★ and concluded that star count measures
developer adoption rather than fitness. This plane confirms that and adds the missing half: on a plane where
the duty is OLD, the regulated commons is mature and the AGENT layer is what is missing. Pass 96's plane had a
NEW duty, so the artefact itself was young. Ask the age of the obligation before you read a star count.**

### 🔴 The studio trap on this plane, stated plainly

The three most-starred agentic-commerce artefacts have **three different licence modes**, and only one of them
is safe to build on without a lawyer:

- `agentic-commerce-protocol` — **Apache-2.0**, grant verified against the 7,717-character invariant. Build on it.
- `forter/trusted-agentic-commerce-protocol` — **MIT**, verified canonical. Build on it.
- `visa/trusted-agent-protocol` — **228 stars and no open-source grant at all.** A census that ranks this plane
  by stars puts a proprietary notice third and a studio ships against it. **Its badge, `NOASSERTION`, was
  RIGHT; the star count was the thing that misled.**

⚠️ **And `agent-central-mcp` is worse than any of those, because it is the one that looks fine**: GitHub badges
it `MIT`, the normalised text is **exactly 859 characters — the canonical MIT length** — and the grant covers
"Metadata". A studio that checks the badge, or checks the length, ships code under a licence that says nothing
about code. **Only the digest catches it.** Full arithmetic in `repos/foundations.md` `T34-3`.

## Pass 35 (2026-12-11) — the restricted-substance gate: the agent layer, measured at zero, and the substrate that would have to stand in for it

**The plane:** substances a retailer may sell to the general public only under a quantified concentration or
quantity limit, with identity verification, a **real-time refusal**, and a mandatory report to the state within
hours. Explosives precursors, drug precursors (pseudoephedrine), and poisons.

🔴 **There is no retail agent layer for this plane, and that is a measurement, not an impression.** Census run
2026-12-11 via `search/repositories`, with two invented negative controls at exactly 0:
`poisons licence` **0**, `EPP licence` **0**, `restricted substance point of sale` **0**,
`precursor quantity limit` **0**, `meth precursor log` **0**, `explosives precursor` **1**,
`chemical of security concern` **1** (contamination — a freight-forwarding SEO repo),
`pseudoephedrine` **2** (both contamination), `NPLEx` **13** (**13/13 contamination**),
`siproquim` **4** (all four genuine, all Brazilian).

📌 **The single repository on GitHub that matches `explosives precursor` is the REGULATOR'S OWN, it is MIT, and
it was pushed the day this pass ran.** `UKHomeOffice/explosives-precursors-poisons` is the Home Office's
EPP-licence *application form*. The duty it serves is the retailer's; the only code anyone published is the
state's intake. **Nothing in the table below was written for retail.** Everything is substrate a studio would
have to compose, and the rows are here because they are the honest answer to "what do we start from".

| Agent / Engine | Repo | License | Stars | Last push | Role on this plane |
|---|---|---|---|---|---|
| PaddleOCR | [PaddlePaddle/PaddleOCR](https://github.com/PaddlePaddle/PaddleOCR) | Apache-2.0 | 94,188 | 2026-12-03 | Reads the ID or the EPP licence card at the counter. The heaviest, most capable option, and permissive. |
| Tesseract | [tesseract-ocr/tesseract](https://github.com/tesseract-ocr/tesseract) | Apache-2.0 | 77,878 | 2026-12-10 | The conservative OCR choice when the till is offline and the document is a printed licence. |
| Temporal | [temporalio/temporal](https://github.com/temporalio/temporal) | MIT | 25,013 | 2026-12-11 | **The deadline as a durable timer.** The EU's 24 hours and Canada's 72 hours are the duty; a workflow engine is how you survive a till reboot without missing one. |
| Open Policy Agent | [open-policy-agent/opa](https://github.com/open-policy-agent/opa) | Apache-2.0 | 12,579 | 2026-12-11 | The refusal decision itself, as policy-as-data rather than code. Concentration and quantity thresholds belong in Rego, not in a release. |
| docTR | [mindee/doctr](https://github.com/mindee/doctr) | Apache-2.0 | 6,457 | 2026-12-11 | Document-text recognition tuned for structured documents; the lighter alternative to PaddleOCR for licence cards. |
| Camunda BPM | [camunda/camunda-bpm-platform](https://github.com/camunda/camunda-bpm-platform) | Apache-2.0 | 4,256 | 2025-11-04 | The suspicious-transaction report as a reviewable human workflow. **No push in ~13 months — vendor it or use Temporal instead.** |
| json-rules-engine | [CacheControl/json-rules-engine](https://github.com/CacheControl/json-rules-engine) | **ISC** | 3,154 | 2026-02-16 | In-process rule evaluation at the till. **ISC, not MIT** — permissive and MIT-equivalent in effect, but do not label it MIT in a client deck. |
| GoRules Zen | [gorules/zen](https://github.com/gorules/zen) | **MIT badge over a non-canonical grant — see `T35-3`** | 2,192 | 2026-12-11 | Embeddable decision tables, which is the right shape for a per-jurisdiction threshold table. **Read the licence before shipping it: the API badges it MIT and the text is not canonical MIT.** |
| EPP licence form (Home Office) | [UKHomeOffice/explosives-precursors-poisons](https://github.com/UKHomeOffice/explosives-precursors-poisons) | MIT | 0 | 2026-12-11 | The regulator's own application form. Useful as the authoritative field list for a UK licence record — **and the subject of this pass's biggest licence trap, `T35-1`.** |

**Nine rows, nine real repositories, every licence read from bytes and every address resolved with
`git ls-remote` on 2026-12-11.** Eight of the nine are permissive; the ninth is the one that looks permissive
and needs a lawyer.

⚠️ **The honest framing for a client:** on this plane a studio is not integrating an existing agent, it is
building the first one. That is a larger engagement and a weaker reference story — say so before the pitch,
not after.

## Pass 36 (2026-12-11) — the product-identification plane: the agent layer is real and permissive, and the thing it cannot ship is the vocabulary

**The plane:** the GS1 **identifier and vocabulary** layer — GTIN, company prefix, GPC classification, GDSN,
GLN, SSCC — as distinct from GS1's *code*, which this KB has measured at length since pass 8. Chosen by
measurement, not by search: `GDSN`, `GPC`, `GLN`, `SSCC` and `Global Product Classification` each returned
**0 occurrences in this KB** on 2026-12-11.

🥇 **The headline inverts this KB's usual shape. On most planes the code is missing and the law is clear; here
the code is abundant and permissive, and the *vocabulary* is the closed part.** The agent layer below is
twelve real repositories, overwhelmingly MIT, several pushed the day this pass ran. What none of them can give
you is a GTIN, a company prefix or a GPC brick — those come from GS1 under a licence that is **royalty-free and
non-sublicensable** (see `T36-1`).

| Agent / Engine | Repo | License (read from bytes unless noted) | Stars | Last push | Role on this plane |
|---|---|---|---|---|---|
| GS1 GPC → SQL | [mcgarrah/gs1_gpc_python](https://github.com/mcgarrah/gs1_gpc_python) | MIT — 1,073 B raw, grant body **1,020 B / `fe2a9817987f`** | 2 | 2026-04-26 | Imports GS1 **Global Product Classification** data into SQL. 🥇 **The only licensed GPC repository on GitHub** — the other two are unlicensed (`T36-5`). |
| GS1 2D Barcode Generator | [gs1/2d-barcode-generator](https://github.com/gs1/2d-barcode-generator) | Apache-2.0 — 11,357 B, folded **byte-equal to apache.org canonical** | 8 | 2026-05-29 | The standards body's own generator for 2D barcodes with AI syntax and Digital Link URIs. The Sunrise-2027 artefact, from the authority. |
| EPC ↔ Digital Link translator | [openepcis/openepcis-epc-digitallink-translator](https://github.com/openepcis/openepcis-epc-digitallink-translator) | Apache-2.0 — 11,357 B, folded **byte-equal to canonical** | 7 | 2026-12-09 | Converts EPC URNs to GS1 Digital Link URIs and back. The adapter between the serialised world and the web-resolvable one. |
| GS1 Digital Link resolver (GOTO) | [louisaxel-ambroise/gs1-digitallink-resolver](https://github.com/louisaxel-ambroise/gs1-digitallink-resolver) | MIT — 1,076 B, body `fe2a9817987f` | 2 | **2026-12-11** | A Digital Link–compliant resolver, **pushed the day this pass ran**. The lightweight alternative to GS1's own `Resolver_CE` (already in this KB since pass 8). |
| gs1-digital-link (TS) | [QRSalt/gs1-digital-link](https://github.com/QRSalt/gs1-digital-link) | MIT — 1,063 B, body `fe2a9817987f` | 0 | 2026-09-30 | TypeScript parser/encoder for Digital Link URIs, written against the spec. 0★ — read it, don't depend on it. |
| gs1-go | [galenzo17/gs1-go](https://github.com/galenzo17/gs1-go) | MIT — 1,087 B, body `fe2a9817987f` | 2 | 2026-11-13 | Dependency-free Go library **and CLI** for parsing and validating GS1 Application Identifiers. The dependency-free part is why it is here. |
| gtin (Python) | [enorganic/gtin](https://github.com/enorganic/gtin) | MIT — 1,075 B, body `fe2a9817987f` | 17 | 2023-02-08 | Parses and validates GTINs. **Its test file is the only published cross-check vector set I found** — this pass used it to verify an engine (`Pattern 153`). Stale since 2023. |
| BarcodeParser | [PeterBrockfeld/BarcodeParser](https://github.com/PeterBrockfeld/BarcodeParser) | MIT — 1,087 B (`LICENSE.md`), body `fe2a9817987f` | 77 | 2022-04-21 | Handles GS1 barcode contents. **The most-starred MIT library on this plane and the stalest — no push in ~4.6 years.** Vendor it or port it. |
| gs1-barcode-parser (PHP) | [lamoda/gs1-barcode-parser](https://github.com/lamoda/gs1-barcode-parser) | MIT — 1,072 B, body `fe2a9817987f` | 21 | 2026-10-27 | GS1 DataMatrix parser for PHP, written against the official GS1 documentation. Alive, and the right choice in a PHP till stack. |
| GS1 GDSN message validator | [Evebury/Evebury.Gs1.Message](https://github.com/Evebury/Evebury.Gs1.Message) | MIT — 1,069 B, body `fe2a9817987f` ⚠️ **copyright line is an UNFILLED TEMPLATE** | 4 | 2026-08-17 | .NET validator for **GDSN** GS1 messages — one of only three genuine GDSN repos on GitHub. **See `T36-4`: the grant is canonical, the licensor is literally `[year] [fullname]`.** |
| EPCIS event hash generator | [RalphTro/epcis-event-hash-generator](https://github.com/RalphTro/epcis-event-hash-generator) | MIT — 1,065 B, body `fe2a9817987f` | 10 | 2026-09-25 | Computes the EPCIS 2.0 event hash. The canonical-form algorithm, which is what makes two traceability events comparable. |
| SwiftGS1Barcode | [xremix/SwiftGS1Barcode](https://github.com/xremix/SwiftGS1Barcode) | MIT — **API-reported, not read from bytes this pass** | 30 | 2026-11-08 | GS1 barcode library and parser in Swift. The iOS-till option; alive. |

**Twelve rows, twelve real repositories, every address resolved with `git ls-remote --exit-code` on 2026-12-11
(25/25 live, with one invented slug correctly dead).** Eleven of the twelve licences were read as bytes from
`raw.githubusercontent.com` on the repo's **actual default branch** — which was `master` for six of them and
`main` for five, so a probe assuming `main` would have returned 404 six times.

🟢 **Nine of these licences are MIT and all nine fold to the same grant body: 1,020 B / `fe2a9817987f`, across
EIGHT distinct raw file sizes (1,063–1,087 B).** That is the healthcare/`media` constant reproduced
independently on retail's own repositories — see `T36-3`, which also reconciles pass 35's report that this
invariant had "failed".

⚠️ **The honest framing for a client:** the hard part of this engagement is not the code. Twelve permissive
libraries already parse, validate and resolve every identifier on this plane. The hard part is that the
**identifiers and the classification are licensed, not owned** — your client rents them annually, cannot
sublicense them, and can have a lapsed prefix **reassigned to someone else**. Design the data model around
that, and say it before the pitch.

## Pass 37 (2026-12-12) — the consumer-review integrity plane: 3,984 repositories, a 109-star ceiling, and two thirds of the top of the plane carrying no licence at all

> **Plane chosen by measurement, not by search.** `fake review`, `review integrity`, `consumer review`,
> `review authenticity`, `testimonial` and `astroturf` each returned **0 occurrences** in this KB's 2.9 MB on
> 2026-12-12, across 36 prior passes. Predictions sealed **before** the first search:
> `compose/predictions_pass37.md`, **4,793 B / `sha256 7f2d44f1b868`**, sealed `2026-12-12T11:36:38Z`.
> **Every row below: existence by `git ls-remote` (34/34 live, 2/2 invented controls correctly dead), licence
> by BYTE-READING the file, stars and default branch from one `search/repositories` call.**

### 🥇🥇🥇 The finding: this is the fleet's first measured SWARM — a census that is large, healthy and worthless

`media` pass 99 handed this KB a directive: *after counting, classify the top rows by whose side they are on,
and publish the star-weighted ratio.* On the C2PA plane that ratio was **17:1 for the side that DEFEATS**
provenance. **This pass ran the same instrument on the review plane and the ratio inverts — but the headline is
not the direction, it is the SCALE.**

| Measure | `media` p99 (C2PA / provenance) | **retail p37 (consumer reviews)** |
|---|---|---|
| Repositories matching the plane's term | 1,511 | **3,984** |
| Most-starred repo on the plane | **30,275★** (a removal tool) | **109★** (a 2022 student project) |
| Star-weighted ratio, top 30 by stars | **17:1 toward DEFEAT** | **4.95:1 toward INTEGRITY** |
| Top-30 repos carrying NO licence | not the finding | **20 of 30 (67%)** |

⇒ **The adversarial ratio has no fleet-wide direction. It is a property of the plane, and it must be measured
per plane, never inherited.** On the provenance plane the attackers had the stars; here the defenders do, by
5:1 — **and it does not matter, because the whole population is three orders of magnitude too small to matter.**

🔴 **The number that decides the engagement: the single most-starred repository on a 3,984-repo plane has 109
stars, carries NO LICENCE FILE AT ALL, and has not been pushed since April 2022.** There is no `axe-core` for
review integrity. There is no reference implementation. **A duty that carries $53,088 per violation in the US
and 10% of global turnover in the UK has no commons behind it whatsoever.**

### The DETECT tier — classified by primary purpose, top 30 by stars (26 repos, 614★ combined)

Licences below are **byte-read**, not badge-read. ⚠️ **The four most-starred detectors in the world cannot be
shipped by a consultancy: they have no licence, which means no grant, which means no right to copy.**

| Repo | Licence (byte-read) | ★ | Created / pushed | What it is |
|---|---|---|---|---|
| [SayamAlt/Fake-Reviews-Detection](https://github.com/SayamAlt/Fake-Reviews-Detection) | 🔴 **NO LICENCE FILE** | 109 | 2022-04 / 2022-04 | The plane's most-starred repo. ML model predicting whether a review is computer-generated. **Unusable: no grant.** |
| [ashishsalunkhe/DeepSpamReview-Detection-of-Fake-Reviews-on-Online-Review-Platforms-using-DeepLearning-Architectures](https://github.com/ashishsalunkhe/DeepSpamReview-Detection-of-Fake-Reviews-on-Online-Review-Platforms-using-DeepLearning-Architectures) | 🔴 **NO LICENCE FILE** | 68 | 2019-06 / 2022-04 | Deep-learning spam-review detection. **Unusable: no grant.** |
| [darshandagly/Fake-Review-Detection](https://github.com/darshandagly/Fake-Review-Detection) | 🔴 **NO LICENCE FILE** | 64 | 2019-04 / 2022-07 | Semi-supervised detection on the Yelp restaurant dataset. **Unusable: no grant.** |
| [anubhavs11/Fake-Product-Review-Monitoring](https://github.com/anubhavs11/Fake-Product-Review-Monitoring) | 🔴 **NO LICENCE FILE** | 33 | 2018-09 / 2022-04 | Monitors fake reviews over an e-commerce dataset. **Unusable: no grant.** |
| [AmirhosseinHonardoust/Fake-Review-Detector](https://github.com/AmirhosseinHonardoust/Fake-Review-Detector) | **MIT** (1,061 B → `fe2a9817987f`) | 31 | 2025-10 / 2025-10 | Python + Streamlit + scikit-learn detector. **The most-starred SHIPPABLE detector on the plane.** |
| [TrueStarHQ/browser-extension](https://github.com/TrueStarHQ/browser-extension) | **MIT** (1,064 B → `fe2a9817987f`) | 22 | 2025-06 / 2025-09 | Browser extension giving shoppers transparent AI-powered fake-review detection. |
| [koyasi777/amazon-review-trust-badge](https://github.com/koyasi777/amazon-review-trust-badge) | **MIT** (1,066 B → `fe2a9817987f`) | 15 | 2026-01 / 2026-06 | UserScript scoring Amazon *reviewer profiles* to compute a trust score — profile-level, not text-level. |
| [phuyalgaurav/gama](https://github.com/phuyalgaurav/gama) | **MIT** (1,070 B → `fe2a9817987f`) | 14 | 2023-12 / 2024-08 | Extension bundling fraud, fake-news and fake-review detection. |
| [Umair-Syed/TheSystem_SpamDetection](https://github.com/Umair-Syed/TheSystem_SpamDetection) | **MIT** (1,075 B → `fe2a9817987f`) | 13 | 2020-12 / 2023-04 | Android app for spam and fake-review detection. |
| [bretthollenbeck/fake-reviews-data](https://github.com/bretthollenbeck/fake-reviews-data) | **MIT** (1,073 B → `fe2a9817987f`) | 12 | 2025-07 / 2026-03 | 🥇 **A large labelled Amazon fake/real review DATASET under MIT — the single most reusable artefact on the plane.** |
| [akshatvg/Spam-Slayer](https://github.com/akshatvg/Spam-Slayer) | **MIT** (1,069 B → `fe2a9817987f`) | 12 | 2021-03 / 2021-04 | Web app scoring deception in Amazon product reviews. |
| [Aaron-P/FakespotReviewChecker](https://github.com/Aaron-P/FakespotReviewChecker) | **MIT** (1,104 B `.md` → `fe2a9817987f`) | 8 | 2018-10 / 2020-02 | Adds a URL-bar button to analyse reviews. **The file that refined the fleet's MIT rule — see `T37-4`.** |
| [dragonincjp-droid/fake-reviews-dmcc-drip-pricing-auditor](https://github.com/dragonincjp-droid/fake-reviews-dmcc-drip-pricing-auditor) | **MIT** | 0 | 2026-11 / 2026-11-25 | 🔗 **Already in this KB**: pass 31 filed it on the pricing plane and weighed its text at `465` ×66 vs `464` ×6. **Re-verified here: it is a 16 CFR Part 465 + UK DMCC auditor, and it belongs to THIS plane.** |
| [shariful-haque-phd/fake-review-detector](https://github.com/shariful-haque-phd/fake-review-detector) | **MIT** | 1 | 2026-12-04 | Review anomaly classification with uncertainty. **8 days old at this pass.** |
| [roksana-akter/fake-review-detector](https://github.com/roksana-akter/fake-review-detector) | **MIT** | 2 | 2026-11-18 | Detector, created three weeks before this pass. |
| [vnmoorthy/glassbox](https://github.com/vnmoorthy/glassbox) | **MIT** | 1 | 2026-11-21 | Personal shopping agent that records a receipt for every decision — **the audit-trail shape, applied to the buyer side.** |
| [Gprkhr/Review-integrity-system](https://github.com/Gprkhr/Review-integrity-system) | **MIT** | 0 | 2026-04 | Analyses and detects fake or manipulated reviews. |

**Ten further DETECT repos in the top 30 (9★ and below, all but one with NO licence file) are counted in the
614★ total but not tabled individually: padding a table is not the same as finding something.**

### 🔴 The FABRICATE tier, counted because `media` pass 99 ordered it counted (4 repos, 124★)

| Repo | Licence | ★ | Created | What it is |
|---|---|---|---|---|
| [1YCxZ/Fake-review-generation](https://github.com/1YCxZ/Fake-review-generation) | 🔴 **NO LICENCE FILE** | 83 | 2019-07 | Unsupervised automatic generation of Chinese fake reviews. **The most-starred FABRICATE repo on the plane.** |
| [jungwhank/fake-review-generator](https://github.com/jungwhank/fake-review-generator) | **Apache-2.0** (11,358 B, byte-verified) | 21 | 2020-02 | Generates fake restaurant reviews with GPT-2 on the Yelp dataset. |
| [amitabhnag/FakeReviewGenerator](https://github.com/amitabhnag/FakeReviewGenerator) | **MIT** (1,127 B → `fe2a9817987f`) | 10 | 2018-04 | Generates fake reviews with a word-RNN. |
| [wang1128/generate_fake_reviews](https://github.com/wang1128/generate_fake_reviews) | 🔴 **NO LICENCE FILE** | 10 | 2017-03 | Generates fake reviews with an RNN on Yelp data. |

⚠️ **Read what this tier actually is before quoting the 5:1 ratio as comfort: all four pre-date the generative-AI
era (2017–2020), and the whole tier is 124★. Fabricating reviews is a PAID OFF-PLATFORM SERVICE, not published
code — which is exactly why GitHub shows `"fake review generator"` = 9 repositories while the FTC is suing over
campaigns of thousands. The open-source census cannot see the attacker on this plane, and a ratio computed from
it must never be presented as a measure of the threat.** That is `T37-2`, and it is the honest limit of the
instrument `media` p99 built.

### Gaps at the agent layer, stated so a later pass does not read silence as coverage

- 🔴 **No agent on this plane implements any named statutory duty.** Not one of the 30 reads 16 CFR Part 465's
  six prohibited practices, the DMCC's "reasonable and proportionate steps", or China's platform-monitoring
  duty. The one repo that names a statute (`...dmcc-drip-pricing-auditor`, MIT, 0★) is an HTTP page auditor.
- 🔴 **`"review velocity tracking"`, `"endorsement disclosure tracking"`, `"testimonial compliance tracking"` =
  0 / 0 / 0 repositories** (`37-P7` HIT; the unmeasurability clause is now **8-for-9** across industries).
- ⚠️ **`stardothosting/nullfake` DOES NOT EXIST.** A web source called it the most substantial open-source
  option on this plane and printed that repo URL as its codebase. **All four spellings are dead under
  `ls-remote`** (`G37-5`). A 404 is not a finding.

---

## Pass 38 (2026-12-12) — the net-quantity & unit-price disclosure plane

**What was searched:** `"OIML R87"`, `OIML`, `prepackage`, `"average quantity"`, `"net content" quantity`,
`"unit pricing"`, `"price per unit"`, `"unit price" retail`, `"electronic shelf label"`, `shrinkflation`,
`"price accuracy"`, `"estimated sign"`, `"average quantity sampling"`, `"tolerable negative error"`,
`"e-mark compliance"`. **Fork mode: BARE (forks excluded) unless a row says otherwise** — declared, because
on `prepackage` forks are 68.3% of all matches.

**Every row: licence read from the repo's own `LICENSE` file (not the API badge), existence proven with
`git ls-remote --exit-code`, branch and dates from the search payload. 18/18 ALIVE, 2/2 invented controls
DEAD.** There are **six** genuine permissive agents on this plane and this table has **six rows**. No filler.

| Agent | Repo | Licence | ★ | Branch | Created | What it does |
|---|---|---|---|---|---|---|
| shrinkwatch-eu | https://github.com/emirmrkaljevic/shrinkwatch-eu | MIT | 1 | `main` | 2026-10-13 | Browser extension that computes and displays price per kg/l on EU and Balkan retail sites — **the closest thing on earth to an implementation of the unit-price duty** |
| pricewitness | https://github.com/KanadeK/pricewitness | MIT | 1 | `main` | 2026-08-09 | Turns grocery receipt text into an auditable unit-price history; receipt OCR → normalised unit price |
| shrinkflation-detective | https://github.com/aansensei/shrinkflation-detective | MIT | 2 | `main` | 2026-04-18 | Retail price-integrity engine tracking shrinkflation through pack-size/price pairs; **pushed 2026-12-12** |
| Shrinkflation | https://github.com/bilbywilby/Shrinkflation | MIT | 1 | `main` | 2024-04-27 | Web scraper tracking pack-size reduction over time |
| price-per-unit | https://github.com/brentvollebregt/price-per-unit | Apache-2.0 | 28 | `master` | 2018-06-20 | Android app comparing unit prices of similar products; **the only pre-2024 project on the arm** |
| alcoholometry-core | https://github.com/alpacahaircut/alcoholometry-core | MIT | 2 | `master` | 2023-01-06 | Implements **OIML** alcoholometric tables (alcohol % by mass/volume, density, temperature correction) — the only repo in the census that implements an OIML recommendation as code |

### 🔴 What is NOT here, and why that is the finding

- **No agent implements OIML R 87.** `"OIML R87"` returns **0 repositories**, bare or with forks. The
  sampling plan, the T1/T2 tiers and the tolerable-negative-error table have **no** open implementation.
- **No agent implements the unit-price duty retailer-side.** All six rows above are **consumer-side**.
- **`"average quantity sampling"`, `"tolerable negative error"`, `"e-mark compliance"` = 0 / 0 / 0.**
- ⚠️ **One candidate was REJECTED from this table on licence grounds:**
  `mr-vishal-singh01/OIML-NAWI-METROLOGY-TESTER-R-76` (3★, Apache-2.0 badge, `main`, alive). Its `LICENSE`
  is **10,369 bytes against canonical Apache-2.0's 11,357**, has **no `APPENDIX`** and **no "How to apply"**
  section, and its last line is a **Ministry of Consumer Affairs, Food & Public Distribution — Legal
  Metrology** attribution. **The API badge still reports a clean `Apache-2.0`.** It is a *modified* Apache
  file; until the modification is reviewed it is not safe to describe to a client as Apache-2.0. Tracked as
  `G38-1`.
- ⚠️ **`OpenEPaperLink/OpenEPaperLink` (1,905★) was REJECTED**: badge `NOASSERTION`, file
  **CC-BY-NC-SA-4.0**. **NonCommercial — unusable for client work.** Its sibling
  `OpenEPaperLink/Home_Assistant_Integration` (335★) **is** Apache-2.0 and is usable.

📌 **The rejections are worth more than the rows.** Two of the three highest-starred candidates on this
plane failed a licence read that the API badge had passed.

## Pass 39 (2026-12-13) — the tax-rate determination & place-of-supply plane: the DECISION, not the document

**Measured 2026-12-13.** This plane is the question *which rate applies, to this product, for this
customer, in this jurisdiction, today* — and it is deliberately **not** pass 34's fiscal-interchange plane,
which spent the FORMAT arm (NF-e/CFDI/Peppol/UBL/ZUGFeRD). Checked before searching: `ViDA` 2 files,
`Peppol` 6, `e-invoic*` 7, `UBL` 11 — but `tax rate` **0** and `SAF-T` **0**. The determination arm was
virgin.

**Inclusion rule, frozen in `compose/predictions_pass39.md` BEFORE the first search** (pass 38's lesson:
the directional bias lives in the counting rule, not the guess). A row below is an **engine** only if it is
live by `git ls-remote`, permissively licensed, **≥10★**, maps *(product, supplier, customer, place, date)*
→ *(rate, place of supply, liability side)*, is **not** a thin client forwarding the question to a vendor,
and is **not** a rate table with no logic.

### The determination arm — 4 engines, and they are the whole of it

| Agent / engine | Repo | Licence | ★ | What it actually decides |
|---|---|---|---|---|
| laravel/vat-calculator | [laravel/vat-calculator](https://github.com/laravel/vat-calculator) | MIT | 1286 | EU MOSS/VAT: rate by member state, B2B reverse-charge shift, VAT-number validation. **The most-starred open determination engine on earth** |
| vat_moss-python | [wbond/vat_moss-python](https://github.com/wbond/vat_moss-python) | MIT | 65 | Place of supply for digital services across the EU + Norway, from address/phone/declared country |
| vat-moss.js | [wbond/vat-moss.js](https://github.com/wbond/vat-moss.js) | MIT | 51 | Same determination, JavaScript; the pair are the reference implementation of EU MOSS place-of-supply |
| open-sales-tax | [ejosterberg/open-sales-tax](https://github.com/ejosterberg/open-sales-tax) | Apache-2.0 | 16 | US sales tax by destination, on free **Streamlined Sales Tax (SST)** data + per-state contributor modules. **The only qualifying permissive US engine** |

🥇🥇🥇 **`T39-1` THE HEADLINE — CARDINALITY, NOT MANDATE AND NOT SPEC, PREDICTS THE OPEN TIER.** Two arms of
the *same duty family*, measured in the same hour:

| Arm | Decision space | Best permissive engine | ★ |
|---|---|---|---|
| **EU MOSS** | **closed and enumerable** — 27 member states × B2B/B2C × a handful of rates | `laravel/vat-calculator` | **1286** |
| **US sales tax** | **>13,000 taxing jurisdictions** × product class × date | `ejosterberg/open-sales-tax` | **16** |

⇒ **80.4×, same duty, opposite cardinality.** The discriminator is not whether a mandate exists (neither
arm has a dated one) nor whether a spec exists (neither arm has one): it is **whether a competent developer
can ENUMERATE the rule set.** 📌 This refines both inherited laws at once — `media`'s `R101-1` ("where the
decision ships as a cheap commercial dataset, open supply is ~0") and `healthcare`'s `Trend 148` ("only a
near-dated machine-readable spec moves the open tier").

### 🔴 What is NOT here, and why that is the finding

- **No engine determines US rates at jurisdiction granularity except one 16★ repo.** Against **>13,000**
  jurisdictions. The gap is not a gap in effort — it is the shape of the market.
- **Below the ≥10★ floor there is real work that the floor correctly excludes, and it should be read, not
  imported:** [`cboxdk/laravel-tax`](https://github.com/cboxdk/laravel-tax) (2★, MIT, a genuine
  self-hostable consumption-tax engine), [`kabawat/Tax-Engine`](https://github.com/kabawat/Tax-Engine)
  (0★, MIT, multi-country India GST + UAE VAT + US with the vendor's own `limitedSupport` flag on two of
  three), [`azaharizaman/nexus-tax`](https://github.com/azaharizaman/nexus-tax) (0★, MIT, framework-agnostic
  multi-jurisdiction). **These are the plane's seedlings; none is a foundation.**
- ⚠️ **`gitterHQ/vat-calculator` (33★) is HELD OUT, not condemned** — the badge reads `NOASSERTION` and I
  did **not** probe its bytes this pass. Given `T39-7` (`NOASSERTION` is a parser failure, not a licensing
  fact: 5 of 6 such repos here carried a real grant, 4 permissive) **the honest status is UNRESOLVED, and
  it is the cheapest win available to pass 40.** It would otherwise be the plane's 4th-ranked engine.
  🔴 **Its last push was 2017-02-08 — nine years stale — so resolve the licence AND the maintenance before
  proposing it.**
- 🔴 **`gem-shards/europe.rb` (16★, MIT) was NOT counted as an engine** although it was a candidate: it
  retrieves rates and validates VAT numbers but does not determine place of supply. **Under the frozen
  criteria it is a DATA repo, and it is counted there — stating this because the generous reading is
  exactly how four prior passes drifted high.**

### 🥇 `T39-3` The vendor open-sources the CONNECTOR and even the STANDARD, and withholds exactly the DECISION

Avalara's **entire public GitHub organisation** is 7 repositories, maximum **18★**:

| Repo | Licence | ★ | What it is |
|---|---|---|---|
| [Avalara/Communications-Developer-Content](https://github.com/Avalara/Communications-Developer-Content) | NONE | 18 | Developer content, last pushed 2022-12-08 |
| [Avalara/Universal-Tax-Compliance-Standard](https://github.com/Avalara/Universal-Tax-Compliance-Standard) | Apache-2.0 | 4 | A **standard**, not an engine |
| [Avalara/managed-returns-reference-app](https://github.com/Avalara/managed-returns-reference-app) | NONE | 3 | Reference app for returns filing |
| [Avalara/Avalara-AvaTax-for-QuoteWerks](https://github.com/Avalara/Avalara-AvaTax-for-QuoteWerks) | NOASSERTION | 1 | Connector |
| [Avalara/Avalara-AvaTax-for-CS-Cart](https://github.com/Avalara/Avalara-AvaTax-for-CS-Cart) | NOASSERTION | 0 | Connector |
| [Avalara/Avalara-AvaTax-for-OpenCart](https://github.com/Avalara/Avalara-AvaTax-for-OpenCart) | NOASSERTION | 0 | Connector |
| [Avalara/Avalara-AvaTax-for-ServiceMax](https://github.com/Avalara/Avalara-AvaTax-for-ServiceMax) | NOASSERTION | 0 | Connector |

⇒ 🥇 **Zero determination logic, zero rate content.** The vendor publishes the **integration surface** and
is willing to publish a **standard**, and withholds precisely the thing you would pay for. **This is
`R101-1`'s signature measured INSIDE the vendor, not inferred from the emptiness of the commons** — and it
is the first time the fleet has had it from that direction.

### 🥇 `T39-4` The one US engine exists only because a GOVERNMENT published the data

`open-sales-tax` runs on free **Streamlined Sales Tax (SST)** public data plus per-state contributor
modules, and is calculation-only by design (no filing, no remittance). ⇒ **On a high-cardinality plane the
thing that creates open supply is neither a mandate nor a spec but a PUBLIC DATA RELEASE.** Cousin of
`media`'s `R101-2` (where the repository *is* the compliance artefact); here the **dataset** is the
enabling condition, and the engine is downstream of it.

## Pass 40 (2026-12-13) — the denied-party screening plane: the agent layer is REAL, it is eight artefacts deep, and every one of them is below the star floor

**Plane:** denied-party, sanctioned-party and export-control screening — *may I sell and ship this item, to
this person, at this address, today?* Full write-up in `intel/trends.md` §1–14; recipes in
`compose/patterns.md` `P176`–`P181`.

🔴 **Report the floor failure first, because it is the finding.** A repository census at this KB's standing
**≥10★** floor reports the agent layer on this plane as **EMPTY**. It is not empty: it is **eight or more
live artefacts with a 4★ ceiling**. Pass 33 learned exactly this ("a repository-level census gave the wrong
answer") and the lesson reproduces here. **Every row below is below the floor and is published as such.**

### The agentic tier — all sub-floor, all verified ALIVE by `git ls-remote`, licences read in BYTES

| Agent / artefact | ★ | Licence (read in bytes, not badge) | What it actually does |
|---|---|---|---|
| [cyanheads/sanctions-screening-mcp-server](https://github.com/cyanheads/sanctions-screening-mcp-server) | 4 | **Apache-2.0** — `a7c8f46f9b2f` @ 8,164 (raw **11,317 B**, see `T40-4`) | MCP server screening names against consolidated OFAC, EU, UK and UN lists |
| [amir-the-sanctions-guy/new-designation-screening-test](https://github.com/amir-the-sanctions-guy/new-designation-screening-test) | 4 | **MIT** — `eaf9b7a559ea` @ 859 | Claude skill that generates screening **test sets** from fresh OFAC designations |
| [pipeworx-io/mcp-sanctions-screening](https://github.com/pipeworx-io/mcp-sanctions-screening) | 0 | **MIT** — `eaf9b7a559ea` @ 859 | MCP server over the US Consolidated Screening List |
| [paulieb89/uk-due-diligence-mcp](https://github.com/paulieb89/uk-due-diligence-mcp) | 3 | **MIT** — `eaf9b7a559ea` @ 859 | UK MCP server: Companies House + Charity Commission + sanctions |
| [jdcarvalho/brazilmcp-mcp-server](https://github.com/jdcarvalho/brazilmcp-mcp-server) | 3 | **MIT** — `eaf9b7a559ea` @ 859 | 🥇 **the only LATAM-keyed artefact on the plane** — Brazilian KYB for agents |
| [Mattbusel/apify-restricted-party-screen](https://github.com/Mattbusel/apify-restricted-party-screen) | 0 | **MIT** — `eaf9b7a559ea` @ 859 | Apify actor screening against DoD 1260H, Section 889, FCC lists |
| [Mattbusel/hermes-counterparty](https://github.com/Mattbusel/hermes-counterparty) | 0 | **MIT** — `eaf9b7a559ea` @ 859 (raw 1,070 B) | 🥇 Screens **who your agent is about to pay** — the agentic-commerce framing of the duty |
| [Mattbusel/us-restricted-parties](https://github.com/Mattbusel/us-restricted-parties) | 3 | **MIT** — `eaf9b7a559ea` @ 859 | Screens beyond the "easy lists" — DoD 1260H, Section 889, FCC covered-equipment |
| [jam649/screening-tool](https://github.com/jam649/screening-tool) | 0 | **MIT** — `eaf9b7a559ea` @ 859 | Self-hosted CSL customer/vendor screening |
| [dszp/csl-screen](https://github.com/dszp/csl-screen) | 0 | **MIT** — `eaf9b7a559ea` @ 859 | CLI screening against the US Consolidated Screening List |

**Ten rows, ten real repositories, ten licences read by bytes, ten verified ALIVE.** Ceiling **4★**.

### 🔴 Two agentic artefacts a studio must NOT import, and why the badge would not have told you

| Repo | ★ | Badge | File read in bytes | Verdict |
|---|---|---|---|---|
| [Alpha-Park/genpark-…-screener-skill](https://github.com/Alpha-Park/genpark-agentic-commerce-ofac-denied-party-sanctions-screener-skill) | 0 | `NOASSERTION` | 🔴🔴 **TRUNCATED MIT** — `b2befdf4c207` @ **474** (canonical 859); `AS IS` **absent**, `LIABLE` **absent** | **DO NOT IMPORT** — a grant with **no warranty disclaimer and no limitation of liability**. The author gave away the rights and kept the liability |
| [Aditya5398/EntityGuard](https://github.com/Aditya5398/EntityGuard) | 1 | `NONE` | **NO licence file at 13 paths × 2 branches** | **DO NOT IMPORT** — and it is the most on-plane *agentic* artefact here (LLM-powered denied-party screening on TF-IDF character n-grams) |

🥇 **`Pattern 169`'s identity function caught the truncation automatically** — the body hashes to 474 chars
instead of 859. **No badge and no byte-count band could have.** This is the clearest demonstration in the
KB of why the function exists.

### What this means for an engagement

📌 **Do not buy the agent layer on this plane; buy the SUBSTRATE and write the agent.** The substrate is
excellent and permissive (see `repos/foundations.md` `P40`): a 900★ MIT corpus, a 532★ Apache-2.0 matching
service, 276★ MIT entity resolution, and an independently reimplemented matching API. The agent tier is
**nine prototypes with a 4★ ceiling and two licence landmines** — a week of work to replace, and the
replacement is the deliverable a client will actually pay for.

🥇 **The one genuinely novel idea in the sub-floor tier is worth stealing outright:**
`amir-the-sanctions-guy/new-designation-screening-test` (4★ MIT) generates **test sets from fresh
designations.** On a plane where the law specifies **no match algorithm at all** (`T40-3`), a continuously
regenerated conformance suite is the only evidence a studio can produce that its threshold was reasonable.
**That is `Pattern 179`, and it is the highest-margin thing on this plane.**

## Pass 41 (2026-12-13) — the restricted-substance plane: everything above the star floor is SCIENCE, everything that touches the legal decision is at zero, and two manufactured agent farms are sitting in the results

**Plane:** the restricted-substance / chemical-compliance decision — *may I sell this SKU, with this bill of
materials, in this jurisdiction, today, and what must I disclose or notify?* **The SUBSTANCE, not the
product.** Virgin after 40 passes (`REACH` strict **0**, `ECHA` **0**, `SVHC` **0**, `CosIng` **0**,
`Prop 65` **0**, `CPSIA` **0** in this KB's own corpus before this pass).

### 🥇🥇 The finding that organises the whole tier: the floor sorts by SCIENCE vs LAW, not by quality

`41-P13` predicted the agentic tier would be **entirely below 10★**, as pass 33 and `G40-10` found on two
earlier planes. **It FAILED — and the way it failed is the result.** Five agentic artefacts clear the floor,
and *every one of them wraps chemical SCIENCE*. **Every artefact that touches the regulatory decision is at
0★.** The star floor on this plane is not a measurement artefact; it is a **boundary between two markets.**

| Agent / agentic artefact | ★ | Licence (read in BYTES) | Repo | What it actually decides |
|---|---|---|---|---|
| `Augmented-Nature/PubChem-MCP-Server` | 49 | `NOASSERTION` (badge) — **not byte-verified, do not assume** | [link](https://github.com/Augmented-Nature/PubChem-MCP-Server) | MCP over PubChem; has a `get_regulatory_info` tool, but it **retrieves agency data, it does not determine legality** |
| `ToxMCP/toxmcp` | 32 | **Apache-2.0**, `main/LICENSE`, **10,772 B**, `3c1ee6c4d719` | [link](https://github.com/ToxMCP/toxmcp) | Umbrella MCP suite for computational toxicology — **hazard science** |
| `cyanheads/pubchem-mcp-server` | 13 | Apache-2.0 (badge) | [link](https://github.com/cyanheads/pubchem-mcp-server) | Wraps PubChem PUG REST |
| `MysterionRise/pubchem-finder` | 12 | MIT (badge) | [link](https://github.com/MysterionRise/pubchem-finder) | Compound lookup |
| `littleblakew/msds-chain-mcp` | sub-floor | **MIT**, `main/LICENSE`, **1,076 B**, `cd21ac53e4e5` | [link](https://github.com/littleblakew/msds-chain-mcp) | **The closest thing on earth to an open regulatory-determination agent**: SDS section retrieval, SDS version diffs, restricted-chemical lookup across *claimed* 23 watch lists / 10 regions |
| `terravic/pubchem-database-visualize-skill` | 0 | **Apache-2.0**, `main/LICENSE`, **11,330 B**, `1ae9884070a3` | [link](https://github.com/terravic/pubchem-database-visualize-skill) | Compound profiling + GHS hazard surfacing as a packaged skill |
| `agententerprise/chemical-resolver-finetuned-slm` | 0 | 🔴 **NO LICENCE at 15 paths × 2 branches** | [link](https://github.com/agententerprise/chemical-resolver-finetuned-slm) | Agentic REACH copilot, fine-tuned Qwen3-4B for **substance-ID resolution + obligation** — the single most on-plane agentic artefact on the plane, and **unusable** |
| `KrishDamania21-source/radar` | 0 | 🔴 **NO LICENCE at 15 paths × 2 branches** | [link](https://github.com/KrishDamania21-source/radar) | AI agent screening supplier material declarations against EU RoHS limits and drafting the follow-up |
| `abhawsar2004/sds-reader` | 0 | 🔴 **NO LICENCE at 15 paths × 2 branches** | [link](https://github.com/abhawsar2004/sds-reader) | Reads SDSs, flags RoHS & REACH restricted substances (pushed 2026-12-02) |
| `duding-engicool/skill-eu-reach-expert` | 1 | 🔴 **NO LICENCE at 15 paths × 2 branches** | [link](https://github.com/duding-engicool/skill-eu-reach-expert) | Chinese-language REACH expert skill; SVHC candidate-substance queries. **Self-describes as deliberately NOT accessing EU sites** — a secondary-source oracle by design |

⇒ 🥇 **`G40-8` reproduces EXACTLY, one plane later and in a different industry: the most on-plane agentic
artefact has no licence.** It is now **two for two**. Treat "the best agent on a compliance plane is
unlicensed" as the **expected** state, and budget a clean-room reimplementation into every such engagement
rather than discovering it at import time.

### 🔴🔴 Two manufactured agent farms are in these results, and they are a FLEET-WIDE problem, not a retail one

`41-P8` predicted **no farm**. **It FAILED, twice, and this is the most valuable finding of the pass** —
because both farms publish MIT licences, real repo URLs, recent pushes and on-plane descriptions, so they
pass **every automated check this fleet runs.**

| Farm | Repos | Licence | Created | ★ | Naming | Detectable by |
|---|---|---|---|---|---|---|
| `genkidesu7` | **105** | MIT (verified: `1,071 B`, `e74683d915ae`) | **2026-09-22 → 2026-09-30** (nine days) | 0–1 | `agentic-star-<domain>-<task>-agent` | **listing the OWNER** — the description and README look professional |
| `SynomosAI` | **46** | MIT (verified: `1,066 B`, `841a73c80c4e`) | 2026-09-12 cluster | 0–2 | `<domain>-<thing>-checker` | **reading the README** — nothing else gives it away |

🥇 **`SynomosAI/chem-hazmat-class-checker` is the single most instructive artefact this KB has ever
recorded.** Its description reads *"Regulatory compliance checker … Hazardous chemical classification"*.
Its README says, in its own words:

> **Status: RESERVED (placeholder · open for adoption)** — This repo has scaffolded the industry-access
> four-file skeleton per the platform profile, and **awaits a qualified operator in this domain to claim it
> and fill in real rules.**

**A placeholder that announces itself as a placeholder, under a valid MIT licence, with an on-plane
description.** No URL check, no licence check, no star threshold and no description heuristic catches it.
**Only reading the README does.**

⚠️⚠️ **And both farms are built one repo per FLEET INDUSTRY.** `genkidesu7` carries capacity-market bid
eligibility (**energy**), pharmaceutical GDP lane qualification and hospital infection control
(**healthcare**), telecom RAN sharing (**technology**), securities-firm disclosure (**financial**),
municipal appeal records (**enterprise**), medical-device approval (**healthcare**), EV-charging subsidy
(**automotive**), retail video-commerce and price-claim comparison (**retail**, **media**), port customs HS
classification and hazardous-waste manifests. `SynomosAI` carries `aut-level-checker` (**automotive**),
`meddev-reg-path-checker` (**healthcare**), `food-sc-license-checker` (**retail**), `edu-minor-gate-checker`
(**education**), `rob-risk-class-checker`, `ind-safety-level-checker`. 🥇 **Every industry in the rotation
will meet one of these farms on its next compliance plane. They are not a retail finding; they are a fleet
finding, and this is the pass that names them.**

### 🥇 Three farm CLASSES now exist, and they need three DIFFERENT probes

| Class | Example | Signature | The probe that finds it |
|---|---|---|---|
| 1 — description cluster | `media`'s `dorm-*` (6 repos, 6 owners) | one paraphrased description across **many owners** | compare descriptions **across owners** |
| 2 — synthetic catalogue | `genkidesu7` (105 repos, 1 owner) | **one owner**, industry × task grid, real structured prose, tight creation window | **list the owner** (`owner:<name>`) |
| 3 — self-declared placeholder | `SynomosAI` (46 repos) | valid licence, on-plane description, **README admits there are no rules** | **read the README** |

🔴 **No single test finds all three, and the fleet currently runs only class 1's probe.** Adopt all three or
keep publishing farms as supply.

### What this means for an engagement

1. **Do not promise an open starting point for the determination itself.** There isn't one above 3★ — see
   `repos/foundations.md` for the full four-tier census and `intel/trends.md` §1–§3 for why.
2. **The importable layer is document ingestion** (`astepe/sds_parser` 35★ MIT, `CrucibleSDS/*` MIT) **and
   exact-key handling** (`molshape/CASRegistryNumbers` 5★ MIT, `rapodaca/cas_number` 2★ MIT). Both are
   real, both are small, both are genuinely permissive — and neither decides anything.
3. **Budget the corpus, not the engine.** `R41-1` (`intel/trends.md` §2) explains why there is no engine to
   budget for on a plane whose matching key is exact.

## Pass 42 (2026-12-13) — the tariff-classification plane: the agent tier is real, it is permissive, and it is outranked 64× by a government that published its own engine

**Plane:** *what customs code is this product, for this destination, today?* The **CODE**, not the rate.
Chosen because pass 41 nominated a **shape** — an irreducibly fuzzy matching key over a state-published
free corpus — and forbade substances, SDSs, sanctions, tax rates, recalls and EPR. Envelope
`compose/predictions_pass42.md`, **9,106 B / `sha256₁₂ 7a9f14222248`**, sealed **2026-12-13T14:35:18Z**
before the first `WebSearch` and the first `search/repositories`.

### The agent tier, measured — every row verified ALIVE by `git ls-remote` after writing

Licences marked **byte-verified** were read from `raw.githubusercontent.com` and adjudicated by the
licence body's **first token** (`R41-3`), never by byte count.

| Agent / tool | Repo | ★ | Licence | What it actually does |
|---|---|---|---|---|
| HSCode_identification | `github.com/wooseok-shin/HSCode_identification` | 22 | 🔴 **NONE at 14 paths** | The tier's ceiling. Word2Vec/fastText + FCN/LSTM/CNN on goods descriptions. **Predicts 2- and 4-digit only — its own README says 6-digit has too many classes for the data.** Last pushed **2020-01-19** |
| hscode_predictor | `github.com/gattuzzo0/hscode_predictor` | 7 | 🔴 **NONE at 14 paths** | NLP description→HS code. 2024 |
| mcp-hs-code-query | `github.com/qinxiushan/mcp-hs-code-query` | 7 | **MIT** byte-verified (1,074 B, `5ba5929939d7`) | MCP server for HS code queries. **The tier's only permissive MCP above 5★** |
| hs_code_classification_api | `github.com/talha-opensource-dev/hs_code_classification_api_with_fast-flask` | 7 | 🔴 **NONE** | FastAPI+Flask serving logistic-regression and NN models, returns code + probability |
| un-comtrade-mcp-server | `github.com/cyanheads/un-comtrade-mcp-server` | 6 | **Apache-2.0** | UN Comtrade trade-statistics MCP. Adjacent, not classification, but it is the live channel to the corpus the keystone dataset was built from |
| ai-hs-code-finder | `github.com/jiswin634/ai-hs-code-finder` | 4 | 🔴 **NONE** | Natural-language description → ranked HS candidates with confidence scores |
| HScode-Classification | `github.com/MrNobody07/HScode-Classification` | 4 | 🔴 **NONE** | SVM over HS descriptions. 2021 |
| nomenclator | `github.com/talmago/nomenclator` | 3 | **MIT** byte-verified (1,042 B, `02131246725e`) | HS nomenclature search + classification + "customs reasoning" toolkit |
| tariff-resolver | `github.com/opsloft/tariff-resolver` | 3 | **MIT** | MCP server: HTS codes, **Chapter 99** duties (Section 301 / IEEPA), MPF/HMF fees, landed cost |
| guandun-agent (海关商品归类) | `github.com/dcd887/guandun-agent` | 2 | **MIT** | Customs classification agent with **evidence-chain hard constraints, multi-model fallback and 146 reproducible tests** — the most disciplined design in the tier |
| hs-code-mcp-server | `github.com/dcd887/hs-code-mcp-server` | 2 | **MIT** | Classification + duty MCP over the **2026** Chinese tariff schedule; claims 8,972 tariff lines, 1,228 heading descriptions |
| agente-classificacao-fiscal | `github.com/marcusolive/agente-classificacao-fiscal-produtos` | 1 | 🔴 **NONE** | LATAM. Suggests and audits **NCM** from invoices. 2026-11-12 |

**Twelve real agents, twelve real URLs, 12/12 ALIVE.** No header row and no example row is data in this
table.

### 🥇🥇🥇 The finding that reorganises the whole tier — and the whole KB

**The ceiling of this agent tier is 22★, and it is unlicensed and five years stale.** Meanwhile, on the
immediately adjacent determination plane, **`ReceitaFederal/calculadora-rtc-regime-regular` holds 1,407★
under a byte-verified MIT licence** — because **Brazil's federal tax authority published its own statutory
calculation engine.**

**1,407 ÷ 22 = 64×.** The state's own artefact outranks the entire community agent tier by **64×**, and it
is the better engineering: a documented REST API, Swagger, official tables, per-item error observability,
XML generation and XSD validation.

⇒ **For an engagement, the agent tier on this plane is NOT the starting point.** The starting point is the
regulator's repository. The agent tier is where you borrow *technique* — `dcd887/guandun-agent`'s
evidence-chain constraint and 146-test harness is the single most transferable idea in the tier, and it is
MIT.

### ⚠️ Two farm-shaped owners are in these results, and one is a class this KB has not logged

Three probes run per pass 41 errand 2 — description-cluster, `owner:` listing, README read.

| Owner | Repos | Shape | Verdict |
|---|---|---|---|
| `AccioWork` | 10 | **8 of 10 pushed on the SAME DAY (2026-05-26)**; every description begins *"Free &lt;X&gt; calculator…"*; 8 of 10 **no licence**; 0–15★ | 🔴 **SEO lead-gen farm — a FOURTH farm class.** Built to rank in search, not to be imported. `AccioWork/hs-code-lookup` is one of these |
| `Sathishkumarv024` | 3 | `AI-Compliance-Intelligence-Platform` and `…-Platform-Website1`: **near-identical descriptions, same day, both `NOASSERTION`** | ⚠️ **Duplicate-pair, farm-adjacent** |
| `dcd887` | 10 | MIT, Oct–Nov 2026, but spans **customs classification, Minecraft MCP servers, a Godot RTS bridge, a DeepSeek-Harness evaluator and a privacy-policy host** | ✅ **NOT a farm — a prolific individual** |

🥇 **`dcd887` gives this KB the negative discriminator it has been missing: a farm has ONE domain and ONE
date; a prolific individual has MANY domains and spread dates.** Pass 41 could flag farms but had no way
to clear an innocent high-volume owner, so it would have had to either smear `dcd887` or stay silent.
**Domain spread is the test, and it is one `owner:` call.**

### What this means for an engagement

Do not start by training a classifier. **Start by asking whether the regulator published one** — on this
plane two did (Brazil RFB, UK HMRC), and nobody in the market has noticed. Then borrow the
evidence-chain + reproducible-test discipline from `guandun-agent` and put it over the state's engine.

## Pass 43 (2026-12-13) — the deforestation-free due-diligence plane: the institutions DID publish, they hold six of the top nine slots, and the whole tier still stops at 44★ — because open supply follows what is technically interesting, not what is legally expensive

**Plane:** *was the land that produced this commodity deforested after **2020-12-31**, and was production
**legal in the country of origin**?* The **plot-level verdict**, not the due-diligence statement.
**Reg (EU) 2023/1115**, binding on large and medium operators from **2026-12-30 — seventeen days after this
pass** (micro/small non-timber: **2027-06-30**).

🥇🥇 **The headline, and it kills the law I was sent to test AND the law I proposed to replace it.** Pass 42
nominated `R42-4` — *a permissive open tier exists only where the **regulator** published its own
implementation* — to be tested where the regulator publishes nothing. I predicted the regulator-free case
would still produce a ≥100★ engine, published by a **public-good institution** (`R43-1`, sealed).
**Both are wrong, and the measurement says precisely how:**

- **The institutions published.** `forestdatapartnership/whisp` (FAO-hosted coalition) **44★ MIT**,
  `undp/monbo` (UNDP) **4★ LGPL-3.0**, `gs1/EUDR-tool` (GS1) **1★ Apache-2.0**,
  `TechnoServe/TerraTrac-*` **2★/1★ MIT**, `agstack/*` (Linux Foundation) **0★ MIT**. **Institutions hold
  six of the plane's top nine slots.** `R42-4` is **DEAD**: the regulator published nothing and the tier
  exists anyway.
- **And it bought them nothing.** The EUDR-specific tier's **ceiling is 44★** — **56 stars short** of my own
  threshold. `R43-1` as sealed is **FALSE**: institutional publication decides **who occupies** the decision
  tier, not **how large** it gets.

🥇🥇🥇 **What the plane actually says (`R43-2`, and it unifies the last six passes).** Two tiers sit on this
duty and they differ by **8.7×**:

| tier | what it does | ceiling | licence health |
|---|---|---|---|
| **Capability** | sense and process forest-cover change | **381★** (`Climate-Vision/ClimateVision`), 323★, 238★, 175★ | mostly permissive |
| **Decision** | *is this plot compliant?* | **44★** (`forestdatapartnership/whisp`) | permissive but GEE-bound |
| **The statutory lookup** | country → risk tier → check rate | 🔴 **0 repositories** | n/a |

**The hardest sub-problem is richly supplied; the trivial one is empty.** The **country benchmarking** table
(**Implementing Reg (EU) 2025/1093**: 4 high-risk, ~140 low-risk, remainder standard by default, driving
statutory check rates of **1% / 3% / 9%** and deciding whether risk assessment is required at all) is a
**closed vocabulary over a closed country list, published free by the regulator** — and it returned
🔴 **0 repositories on three independent queries, the same score as the two repository names I invented as
controls.** ⇒ **Open supply tracks TECHNICAL INTEREST, not legal consequence and not specification
quality.** Satellite forest-change analysis is interesting; a 144-row lookup table is not, however much
money rides on it.

⚠️ **This refutes `healthcare`'s `Trend 148` on its best possible case** — *a machine-readable spec with a
near date is the only variable that moves the open tier.* The benchmarking table is **more** machine-ready
than the geospatial duty, carries the **same** near date, and has **nothing**.

### Tier A — the EUDR determination tier, complete and in rank order (every row measured this pass)

| ★ | repo | licence (bytes, first-token adjudicated) | what it does | verdict for a studio |
|---|---|---|---|---|
| **44** | `github.com/forestdatapartnership/whisp` | **MIT** | 🥇 **The engine.** Plot → land-use/disturbance statistics → risk band, from forest-cover, commodity and disturbance layers either side of 2020 | ✅ **Start here.** ⚠️ **Runtime is Google Earth Engine — permissive code, proprietary compute. Not self-hostable as-is** |
| **24** | `github.com/mfrntic/eudr-api-client` | 🔴 **AGPL-3.0 + paid commercial** (`LICENCE.md`, 2,391 B) | Node.js client for the TRACES EUDR system, WS-Security | 🔴 **DO NOT IMPORT.** Badge reads `NOASSERTION`; the bytes are a **dual licence with a sales address**. AGPL reaches your SaaS |
| **13** | `github.com/4bdullatif/eudr-php-client` | **MIT** (1,066 B) | Framework-agnostic PHP TRACES client | ✅ Usable; thin |
| **12** | `github.com/forestdatapartnership/whisp-app` | **MIT** | Web front-end for Whisp (≤10,000 plots per job) | ✅ Reference UI |
| **8** | `github.com/forestdatapartnership/whisp-dashboards` | 🔴 **NONE** | Dashboards over Whisp output | ⚠️ Read-only; no grant |
| **4** | `github.com/undp/monbo` | **LGPL-3.0** (7,652 B) | UNDP deforestation-free commodity traceability | ⚠️ Copyleft; ⚠️ **default branch is `dev`, not `main`** |
| **3** | `github.com/ranajahanzaib/deforestation-free-trade-checker` | **MIT** | Shipment-level DDS workbench, React + Cloudflare Worker | ✅ Closest thing to an agentic front door |
| **2** | `github.com/TechnoServe/TerraTrac-Mobile` | **MIT** | Field app: smallholder plot capture | ✅ **The data-collection half nobody else covers** |
| **2** | `github.com/forestdatapartnership/whisp-plugin` | **MIT** | Whisp as a QGIS plugin | ✅ Analyst-facing |
| **2** | `github.com/joakimja/Eudr.Traces.ApiClient` | **MIT** | .NET TRACES connector | ✅ Only .NET option found |
| **1** | `github.com/gs1/EUDR-tool` | **Apache-2.0** (11,356 B) | Generates EUDR notifications from the GS1 Web Vocabulary | 🥇 **The within-owner control — see below** |
| **1** | `github.com/TechnoServe/TerraTrac-Validation-Portal` | **MIT** (1,069 B) | Portal half of TerraTrac | ✅ |
| **1** | `github.com/Rhaduxu/eudr-geojson-check` | **MIT** | Zero-dependency GeoJSON pre-flight for TRACES | ⚠️ Owner has 2 repos only — single-domain, do not treat as independent corroboration |
| **1** | `github.com/forestdatapartnership/geoid-plugin` | **MIT** | Mints/resolves GeoIDs for field boundaries | ✅ Pairs with AgStack |
| **0** | `github.com/aolagoke-dsae/eudr-geojson-validator` | **MIT** | Conformance checker separating spec breaches from warnings | ✅ **Farm-cleared by domain spread** (see §Farms) |
| **0** | `github.com/coelho85/EUDR_free_check` | **Apache-2.0** (11,356 B) | Browser-only plot screening against JRC 2020 + Hansen | ✅ Fully client-side |
| **0** | `github.com/giovanninocera/eudr-plot-screening` | **MIT** | Whisp API + GEE plot screening | ✅ Smallest working wiring of Whisp |
| **0** | `github.com/agstack/TerraTrac-validator-portal` | **MIT** (1,069 B) | AgStack's fork of the TechnoServe portal | ✅ Linux-Foundation-hosted |
| **0** | `github.com/dulickmoul/eudr-coffee-risk` | **MIT** | Coffee-plot deforestation screening | ⚠️ Toy scale |
| **0** | `github.com/3erMundo/monitoreo-eudr-cacao` | 🔴 **NONE** | 🥇 **The only Spanish-language artefact on the plane** — cacao plots × post-2020 alerts | ⚠️ Demo, unlicensed |

**That is the whole tier. 20 rows, every URL `git ls-remote`-verified ALIVE after writing.** There is no
21st row above 0★ that this pass could find in English, Portuguese or Spanish.

### Tier B — 🥇 the within-owner control, which is the most rigorous thing on this plane

`gs1/*` publishes **both** layers under **one owner, one licence policy, one engineering culture**:

| GS1 repo | ★ | layer |
|---|---|---|
| `gs1/DigitalLinkDocs` | **69** | capability (identification) |
| `gs1/GS1_DigitalLink_Resolver_CE` | **66** | capability |
| `gs1/WebVoc` | **55** | capability |
| `gs1/gs1-syntax-engine` | **54** | capability |
| **`gs1/EUDR-tool`** | 🔴 **1** | **compliance decision** |

**A 69× gap inside one organisation, holding publisher, licence and quality constant.** The star gap is
caused by the **artefact type**, not by who published it. This is the cleanest confound-free comparison
this KB has recorded, and it cost one `org:` call.

### Tier C — the agentic / LLM tier: real, growing daily, and entirely at 0★

`EUDR MCP OR agent OR LLM compliance` = **106 repos; on-plane maximum = 3★.** `EUDR compliance due
diligence` = **12 repos; maximum 3★.** Named agents found: `hashos034/eudr-compliance-agent` (MIT, drafts a
DDS from coffee supplier data), `jthepochholdings/EUDR-compliance-AI-Agent` (🔴 NONE),
`SanchayPahalwani/veritas-eudr` (NOASSERTION — *ingest → validate → deforestation intersect → risk → DDS*,
the most complete pipeline description on the plane), `francodesystems/n8n-nodes-sourevo` + `sourevo-odoo`
(MIT / NONE — n8n and Odoo entry points), `HuaLeeeee/eudr-traceability-tool` (MIT).

🥇 **The plane is being born right now:** `afkzonagroup/plotline`, `skupriienko/eudr-geojson` and
`moacirnascimento439/eudr-compliance-checker` were all pushed **2026-12-12 / 2026-12-13**, and
`forestdatapartnership/whisp-app` on **2026-12-12**. ⚠️ **Two of those three are farm or learning output —
see the farm section before citing any of them.**

### 🔴 Farms: FOUR found, and one is a species this KB has not seen

`43-P7` predicted none. **Wrong, and expensively so — one farm's EUDR repo was the most article-precise
description on the entire plane.**

| owner | repos | all created | ★ | shape |
|---|---|---|---|---|
| `afkzonagroup` | **15** | **2026-11-08, one day** | all 0 | 🥇🔴 **NEW SPECIES — the REGULATION farm.** One repo per EU mandate: GPSR Art. 19/22(9), DSA statements of reasons, Data Act Ch. VI, DORA Art. 28(3), **EUDR Art. 9(1)(d)**, Right-to-Repair Art. 4, AI Act Art. 4 **and** Art. 50, dark patterns, CRD Art. 11a, Pay Transparency 2023/970 |
| `skupriienko` | **139** | **2026-12-07**, pushed 2026-12-12 | all 0 | 🔴 **The largest farm this KB has measured.** Self-declared "132-repo catalog"; uniform description grammar |
| `jwrkh0943-ctrl` | **41** | 2026-11-29 → 12-04 | all 0 | 🔴 pass 42's `AccioWork` pattern industrialised: "free browser calculator" × ~20 jurisdictions, 8+ languages — incl. **`pl-ksef`, `ro-calc` (e-Factura), `sa-calc` (ZATCA)** |
| `moeiz16` | **19** | 2026-11-13 → 15 | all 0 | 🔴 one repo per vertical: zoning, tariffs, legal CDD, SecOps, insurance FNOL, **EUDR**, prior auth, utility shut-offs |

🥇🥇 **A free cross-farm detector, found by accident: THE NAMES COLLIDE.** `afkzonagroup` and `moeiz16` each
shipped an EUDR repo called **`Plotline`**; `afkzonagroup` and `skupriienko` each shipped **`roster`** and
**`rationale`**. Independent farms do not converge on three names by chance. **A repo name held by two
unrelated 0★ owners is a farm signal costing one search.**

✅ **Cleared by DOMAIN SPREAD** (pass 42 errand 6, working exactly as designed): `aolagoke-dsae` — 7 repos
across grid carbon intensity, soil-carbon kriging, EU soil-crop allocation and heat risk in Hessen. A real
environmental-data-science portfolio; **its EUDR validator is citable.** `moacirnascimento439` — 23 repos,
a Portuguese-language learning portfolio (bakery site, weather app, PHP studies); **a real person, but its
1-day-old EUDR checker is coursework, not a production artefact.**

⚠️⚠️ **The structural warning this pass owes the fleet (`R43-4`):** farms target **newly-dated regulatory
mandates**, because that is where search demand exists and no incumbent ranks. **This KB selects planes by
exactly the same criterion.** The method and the farms are hunting the same ground — so the farm gate is
not optional hygiene here, it is load-bearing.

## Agents added 2026-12-13 (pass 44) — the textile fibre-composition plane

**Plane:** *which statutory fibre names, in which percentages by weight, within which tolerance?* Governed in
all four regions; **no forthcoming deadline anywhere** (EU rule in force since 2012). Full write-up in
`intel/trends.md` §1–§14. All stars and `pushed_at` from `search/repositories` this pass; **licences read as
bytes with `curl -o` + `stat -c%s`** and adjudicated by **first token**; every URL **`git ls-remote`-verified
ALIVE after writing**. **No third-party code was executed — 27th consecutive pass, and it is policy.**

🔴🔴 **Read this before the table: there is no permissive agent on this plane.** The statutory tier holds
**six** artefacts and **zero** carry a licence a studio may build on. The table below is therefore a
**do-not-import census** plus an adjacent-capability list — not a shopping list. The minimum of 5 agents is
**not met for the statutory determination, and that is the finding** (`44-P6`, `R44-1`).

### 44.1 — The statutory determination tier: every artefact that exists, and why none can be used

| agent | repo | licence | ★ | pushed | verdict |
|---|---|---|---|---|---|
| Fibre_composition | [lilylalalal/Fibre_composition](https://github.com/lilylalalal/Fibre_composition) | 🔴 **none in tree** | 1 | 2023-06-15 | Generates fibre lists and composition abbreviations for **Zedonk** upload. **The highest-starred statutory artefact on the plane** — and farm-gated to a **2023 bootcamp account** (18 repos: tic-tac-toe, text adventures). **Do not import** |
| sim0-textile-labels-for-woocommerce | [WPPlugins/sim0-textile-labels-for-woocommerce](https://github.com/WPPlugins/sim0-textile-labels-for-woocommerce) | 🔴 **none in tree** | 0 | **2026-12-07** | Prints **fibre composition + country of origin + care instructions** on product pages — **all three statutory label elements, six days old.** 🔴 **But `owner:WPPlugins` = 22,590 repos all pushed the same day: this is a wordpress.org MIRROR, and the mirror drops the GPL grant.** Read it upstream |
| TextileBot- | [saraelhamri2003/TextileBot-](https://github.com/saraelhamri2003/TextileBot-) | 🔴 **none in tree** | 0 | 2026-07-01 | French-language RAG + LLM assistant for **EU/US textile labelling compliance**. Owner cleared by the gate (6 heterogeneous repos, a real student). **Closest thing to an on-plane agent; unusable without a licence** |
| AI_Label_Review | [xiaolixia0714-dotcom/AI_Label_Review](https://github.com/xiaolixia0714-dotcom/AI_Label_Review) | 🔴 **none in tree** | 0 | 2026-08-14 | Multilingual textile-label compliance review for cross-border trade. **Sole repository of its owner.** The right idea, zero provenance |
| karachi-export-compliance-ai | [Junaid1991-maker/karachi-export-compliance-ai](https://github.com/Junaid1991-maker/karachi-export-compliance-ai) | 🔴 **none** | 0 | 2026-03-25 | Multimodal vision label auditing + FAISS legal RAG for Pakistan's textile export sector. ⚠️ One of a **69-repo single-author agent portfolio** (`dppbot`, `nurturebot`, `tradebot-export-agent`…), **0★ throughout**. Real work, not a maintained project |
| hypertex-ml | [INESCTEC/hypertex-ml](https://github.com/INESCTEC/hypertex-ml) | ⚠️ **custom institutional, 2,738 B** (`066dc9bb79d3`) | 0 | 2026-09-30 | Spectral MLP + 3D CNN for **pixel-level fibre composition regression** on 224-band Specim FX17 captures. **A real research institute (102 repos).** 🔴 **Licence is a bespoke INESC TEC grant, NOT permissive — do not import** |

### 44.2 — Adjacent capability that IS permissive (the fascinating step, which no law requires)

| agent | repo | licence | ★ | pushed | what it actually does |
|---|---|---|---|---|---|
| FashionAI_Tianchi_2018 | [Jeremyczhj/FashionAI_Tianchi_2018](https://github.com/Jeremyczhj/FashionAI_Tianchi_2018) | **MIT** (1,066 B, `4525870aecca`) | **118** | 2018-06-10 | **The permissive ceiling of the entire plane.** Apparel attribute recognition, ranked 21st in the FashionAI Global Challenge |
| FashionAI (PyTorch) | [Lmy0217/FashionAI](https://github.com/Lmy0217/FashionAI) | **MIT** (1,069 B, `f589c2bae02b`) | 80 | 2020-05-15 | Apparel attribute recognition, PyTorch. Clean, small, readable |
| TextileNet | [hahashu/TextileNet](https://github.com/hahashu/TextileNet) | **MIT** (1,064 B, `fc3169d9179c`) | 56 | 2023-05-19 | 🥇 **A material-taxonomy-based fashion textile dataset** — the closest permissive artefact to a fibre vocabulary that exists, and it is a *taxonomy for ML*, not the statutory list |
| Clothes-Recognition | [shakuai/Clothes-Recognition](https://github.com/shakuai/Clothes-Recognition) | **MIT** (1,062 B, `04124e6b9007`) | 6 | **2025-10-15** | Clothing detection/classification behind an API. Maintained, trivially embeddable |
| Fabric_Textile_Cloth_Defect_Detection | [NakulLimbani/Fabric_Textile_Cloth_Defect_Detection_and_Classification](https://github.com/NakulLimbani/Fabric_Textile_Cloth_Defect_Detection_and_Classification) | **MIT** (1,070 B, `41cc8eec4fad`) | 1 | 2025-02-10 | Fabric/textile defect detection and classification. Quality control, not labelling |
| Fabric-Defect-Classification_CNN | [Prahmodh-Raj1/Fabric-Defect-Classification_CNN](https://github.com/Prahmodh-Raj1/Fabric-Defect-Classification_CNN) | **Apache-2.0** (11,357 B, `c71d239df917`) | 4 | 2024-03-10 | CNN classifying holes, horizontal and vertical defects |
| Fabric-Detection | [shreyasbapat/Fabric-Detection](https://github.com/shreyasbapat/Fabric-Detection) | **BSD-3-Clause** (1,526 B, `61b58c268a64`) | 8 | 2019-10-28 | Fabric detection + matching, enabling search-by-fabric |

### 44.3 — 🔴 The trap on the fascinating step: the two largest artefacts cannot be imported

| artefact | ★ | licence as the API reports it | licence in the TREE | consequence |
|---|---|---|---|---|
| [switchablenorms/DeepFashion2](https://github.com/switchablenorms/DeepFashion2) | **2,654** | `NOLIC` | 🔴 **none** | **The largest artefact on the plane is unlicensed.** 491K images, 13 clothing categories |
| [weningerleon/TextileDefectDetection](https://github.com/weningerleon/TextileDefectDetection) | **74** | ⚠️ `NOASSERTION` | 🔴🔴 **AGPL-3.0** under a 978 B RWTH Aachen banner (**35,498 B**, `1a41c438b9a5`) | 🥇 **The worst case the fleet has measured: a repo that reads as "licence unknown" and is in fact the most copyleft licence available.** A studio importing it on the badge contaminates its client's codebase |
| [SimonThomine/IndustrialTextileDataset](https://github.com/SimonThomine/IndustrialTextileDataset) | 29 | `NOLIC` | 🔴 **none** | Unsupervised fabric-defect dataset. Read the paper, not the repo |
| [jherbykyle/textileCrystR](https://github.com/jherbykyle/textileCrystR) | 0 | ⚠️ `NOASSERTION` | ⚠️ **52 B template stub** (`0f27be998249`) — `YEAR:` / `COPYRIGHT HOLDER:` only | 🥇 **A 52-byte licence file is not a grant, it is an unfilled field.** New guard: below ~400 B, it is a stub |

🥇🥇 **The single most useful sentence in this file:** on this plane **the licence, not the capability, is
the binding constraint.** The determination is a day's work for one engineer; the reason no studio can
*buy* it is that the six people who already wrote it never licensed it. **Write it, licence it MIT, and you
hold the only permissive implementation in existence** (`compose/patterns.md` **Pattern 200**).

## Added 2026-12-13 (pass 45) — the precious-metal hallmarking plane: the open tier is not empty, it is SHALLOW, and the only production-grade artefact on it is unlicensed behind an MIT badge

**Plane:** *this ring is sold as 18 karat — who says so, in what mark, carrying which identifiers, and
recorded in whose register?* This is the shape pass 44 nominated: a retail duty whose compliance artefact
is a **field definition** (a fineness number, a sponsor's mark, a per-item ID) rather than a calculation.
Census, licences and regional placement in `intel/trends.md` §1–§14; platforms in
`verticals/solutions.md`; recipes in `compose/patterns.md` **Patterns 204–207** and **`P52`**.

### 45.1 — The on-plane tier, every row measured first-hand

Licences captured with **`curl -o` + `stat -c%s`** (pass 44 `T44-2`) and, where the 24-path probe reported
an absence, re-checked by **listing the repository's root tree** (`P52`). ★ and `pushed_at` from
`search/repositories` on 2026-12-13; all URLs re-verified with `git ls-remote` after writing.

| agent / system | repo | licence (bytes · `sha256₁₂`) | ★ | pushed | what it actually does on this plane |
|---|---|---|---|---|---|
| JewelERP (Showroom ERP & POS) | [webotapp-academy/jewellery-software](https://github.com/webotapp-academy/jewellery-software) | 🔴 **NONE — no licence file in the root tree**, while the README carries an MIT badge and links to a `LICENSE` that does not exist | **28** | 2026-11-14 | The **only production-grade implementation of item-level BIS HUID assignment** found anywhere: HUID bound to the individual piece, live metal rates, wastage/making charges, old-gold exchange, karigar job-work, GST. 🔴 **Do not import: the grant is a badge, not a file** |
| SarafaERP | [Taha-Aalam/SarafaERP](https://github.com/Taha-Aalam/SarafaERP) | MIT (**1087 B** · `2b47c4f18244`) | 0 | 2026-12-09 | Item-level vault inventory with barcodes/tags, and **gold/silver/platinum rate management with derived purities** — the closest thing to a fineness model under a real licence |
| KaratERP | [aitechdudegit/KaratERP--jewellery-shop-management-software-pos-gst-billing-gold-rates](https://github.com/aitechdudegit/KaratERP--jewellery-shop-management-software-pos-gst-billing-gold-rates) | MIT (**1069 B** · `c1ae40264b6c`) | 0 | 2026-11-17 | Laravel showroom POS with gold-rate and GST billing; purity handled as a product attribute |
| HUID Management System | [suyashrastogi7/huid-management-systm](https://github.com/suyashrastogi7/huid-management-systm) | MIT (**1076 B** · `2bfe32da063a`) | 0 | **2022-02-07** | 🥇 **The only repository on GitHub whose stated purpose IS the HUID** — retail and wholesale Hallmark-UID management. ⚠️ **Four years stale**; read it as a data model, not as software |
| Jewellery ERPNext app | [EDSTeam/jewellery-erpnext](https://github.com/EDSTeam/jewellery-erpnext) | MIT (**1082 B** · `66233e26c546`) | 1 | 2025-08-12 | ERPNext customisation app for jewellery manufacturing/retail — the only route to this capability on top of a maintained ERP |
| Jewellery ERPNext app (same upstream) | [imagpt/jewellery-erpnext](https://github.com/imagpt/jewellery-erpnext) | MIT (**1082 B** · `66233e26c546`) | 1 | 2025-02-26 | 🥇 **Byte-identical licence file to the row above** — same length AND same hash, which is how the two were identified as one upstream (`R45-4`) |
| Gurukrupa ERPNext customisations | [aerele/gurukrupa_erpnext](https://github.com/aerele/gurukrupa_erpnext) | ⚠️ MIT **template, unfilled** — `license.txt` all-lowercase (**1069 B** · `002c2696d92b`), reading `Copyright (c) [year] [fullname]` | 1 | 2026-02-23 | ERPNext Manufacturing customisations for a jewellery house. ⚠️ **A licence naming no holder is a form, not a grant** |
| CaratFlow | [Globussoft-Technologies/caratflow](https://github.com/Globussoft-Technologies/caratflow) | **AGPL-3.0** (**34523 B** · `8486a10c4393`) | 8 | 2026-05-20 | Jewelry ERP with karat-wise/purity-based inventory and 5 valuation methods. **Copyleft — not importable into a client codebase** |
| CaratFlow (same codebase, second owner) | [ratsam93/jewelry-ERP-platform](https://github.com/ratsam93/jewelry-ERP-platform) | **AGPL-3.0** (**34523 B** · `8486a10c4393` — identical) | 0 | 2026-05-20 | Same licence hash ⇒ same codebase under a second owner. 🔴 **Did not resolve in a batched `repo:` call that returned 9 of 12, yet `git ls-remote` says ALIVE** (`T45-9`) |
| JewelleryMS | [ShailuJain/JewelleryMS](https://github.com/ShailuJain/JewelleryMS) | MIT (**1093 B** · `a33228ea64ab`) | 8 | — | Inventory management for a jeweller's shop; no mark or fineness model |
| Jewellery Shop Management System | [Gulshan614/jewellery-shop-management-system](https://github.com/Gulshan614/jewellery-shop-management-system) | MIT (badge) | 1 | 2026-10-21 | Spring Boot + Kafka + JWT backend; rate and billing only |
| ARJewelBox | [AsutoshPati/ARJewelBox](https://github.com/AsutoshPati/ARJewelBox) | MIT | 27 | 2023-04-28 | Augmented-reality virtual try-on. **The technically interesting step, legally irrelevant** — exactly the `R43-2` split |
| provJewellery | [antorenge/provJewellery](https://github.com/antorenge/provJewellery) | MIT | 2 | 2018-09-30 | Provenance dApp for handcrafted jewellery — provenance ≠ assay; included as the nearest adjacent idea |
| awesome-jewelry-tech | [sara-lai/awesome-jewelry-tech](https://github.com/sara-lai/awesome-jewelry-tech) | CC0-1.0 | 4 | 2026-05-10 | The industry's only curated tech list. **A list is not an implementation**, but it is the fastest orientation available |

**Count stated honestly: 14 rows, of which 6 carry a real permissive grant AND touch fineness, purity or
the HUID** (SarafaERP, KaratERP, huid-management-systm, the two jewellery-erpnext apps, gurukrupa — and the
last of those names no copyright holder). **Nothing was padded to reach a minimum.**

### 45.2 — 🔴 The false-friend tier: every token on this plane is owned by something else

Measured, not inferred — `search/repositories`, `sort=stars`, top 10 inspected row by row:

| token | repos | on-plane rows in top 10 | who actually owns the token |
|---|---|---|---|
| `fineness` | **98,306** | **0 / 10** | 🥇 **The LLM fine-tuning corpus.** `hiyouga/LlamaFactory` 76,545★, `huggingface/peft` 22,012★ |
| `karat` | **13,273** | **0 / 10** | `karatelabs/karate` **9,026★** — a test-automation DSL |
| `hallmark` | 927 | **0 / 10** | `Nutlope/hallmark` **69,946★ MIT**, an anti-AI-slop design skill; then the *hallmarks of cancer* literature |
| `assay` | 4,814 | **0 / 10** | Molecular biology — single-cell and RNA assays |
| `precious metal` | 1,037 | 2 / 10 | Portfolio and price trackers |
| `HUID` | 570 | 1 / 10 | `Huidu` LED screen controllers, and FNV-1a-128 hash UUIDs |
| `assay office` | **4** | **0 / 4** | 🥇🥇 **All four uses are METAPHORS** — an "assay office for tokenized repos", an "independent assay office" for a developer cohort. **The duty's own term of art survives on GitHub only as a figure of speech** |
| `hallmark HUID` | **6** | **3 / 6** | 🥇 **The only clean key on the plane.** Two of the three are MIT |
| `hallmark-fineness-engine` (invented control) | **0** | — | control |
| `huid-assay-validator` (invented control) | **0** | — | control |

🥇🥇 **The single most useful sentence in this file:** on this plane the binding constraint is neither code
nor licence but **retrieval** — six real artefacts exist and no plausible search term reaches them, because
`fineness`, `karat`, `hallmark`, `assay` and `HUID` are each owned by a larger, unrelated corpus. **The key
that works is the two-token conjunction `hallmark HUID` (6 repos, 3 on-plane), and a studio that does not
know it will conclude the tier is empty.** That is `R45-1`: the emptiness is manufactured by the
instrument, not by the market (`intel/trends.md` §1).

## 46.1 — Pass 46: the warranty-terms plane, and the only agent-shaped artefacts on it

**Plane:** the consumer warranty-TERMS duty (designation, enumerated disclosures, prescribed wording,
pre-sale availability). Full write-up `intel/trends.md` §1–§14. **Every row below was resolved by
`git ls-remote` after writing, and every licence was read as a blob from the git object store at a path the
repository's own root tree named — not from the API badge, which is wrong on three of these rows.**

### Agent-shaped artefacts that address this duty

| Agent / tool | Repo | Licence (read) | ★ | Pushed | What it actually does |
|---|---|---|---|---|---|
| EmpCo green-claims checker | `github.com/bonnflow-53/empco-check` | MIT (1,068 B / `be073709e7a6`) | 7 | 2026-11-19 | **A Claude Code skill** that checks marketing copy against Directive (EU) 2024/825, EN + DE. The highest-starred compliance artefact on the whole plane |
| EmpCo + GARAN auditor | `github.com/manea/empcokit` | MIT (1,072 B / `558cd2f2034c`) | 0 | 2026-11-24 | Bilingual EN/AR auditor covering **both** limbs: greenwashing under 2024/825 and the **GARAN durability label** under Reg. (EU) 2025/1960 |
| Green-claims skill (IT) | `github.com/0lucamarangon-qhse/green-claims-it` | NOASSERTION — **unresolved, do not assume** | 0 | 2026-11-27 | Claude skill for Dir. 2005/29/CE as amended by 2024/825 plus the Codice del consumo |
| Greenwashing browser extension | `github.com/freddy-schuetz/empco-lupe` | MIT **(badge only — blob not read)** | 0 | 2026-05-20 | Browser extension checking pages against EmpCo + German UWG |
| Directive scanner | `github.com/erikmil/eu-2024-825-scanner` | 🔴 **none (badge)** | 0 | 2026-04-11 | Crawls a domain and flags unsubstantiated environmental claims |

⛔ **One row excluded from this table on purpose, and named so no later pass re-adds it.**
`NoorFatima323/Warranty_Vault` (★2, MIT, 2026-10-26) is the **only repository in all of GitHub** matching
`magnuson-moss warranty`, and describes itself as a statutory RMA claim engine with receipt OCR. **The farm
gate fired on it before it could be praised**: the owner holds 13 repositories announcing autonomous AI
platforms across six unrelated domains alongside a LeetCode dump (`intel/trends.md` §9). **DO NOT IMPORT,
and do not cite it as evidence that the US warranty duty has an open tier.**

🔴 **The honest shape of this table: there is no warranty-terms agent.** Every agent-shaped artefact on the
plane attacks the **green-claims** limb of the same Directive, because that limb is a *judgement* over free
text and therefore agent-shaped. **The warranty limb is a prescribed notice** — a rendering and
localisation problem with a fixed answer, which is why it produced plugins (`repos/foundations.md` §46.1)
and not agents. 🥇 **That distinction is reusable: a duty produces agents when compliance requires an
opinion, and plugins when compliance requires a string.**

### Verified general commerce-agent foundations, re-resolved this pass

| Agent framework | Repo | Licence | ★ | Pushed |
|---|---|---|---|---|
| Claude commerce agents | `github.com/anthropics/commerce-agents` | Apache-2.0 | 3,591 | 2026-12-11 |
| Agent Payments Protocol (AP2) | `github.com/google-agentic-commerce/AP2` | Apache-2.0 | 3,298 | 2026-06-17 |
| Agentic Commerce Protocol (ACP) | `github.com/agentic-commerce-protocol/agentic-commerce-protocol` | Apache-2.0 | 1,617 | 2026-07-18 |

⚠️ **Correction to pass 45's reading, measured rather than assumed:** pass 45 recorded ACP as "not pushed
since July." That is still true at **2026-07-18**, and `anthropics/commerce-agents` (**3,591★**, pushed
**2026-12-11**) is now the most active and most-starred agent artefact in this table. **A studio that
standardised on ACP in Q3 should re-check that assumption before quoting.**

## Added 2026-12-13 (pass 47) — the allergen-DECLARATION plane: every agent on it was built this year for a duty that became binding in 2014, and not one of them has a second user

**Plane:** *this food contains one of a statutorily enumerated set of allergens — which set, must it be
emphasised inside the ingredient list, and what may a "may contain" statement say?* Pass 33 drew this exact
boundary and declined to cross it (*"an allergen is a FIELD YOU STORE; a warning seal is a VERDICT"*); this
pass crosses it and measures the field side.

**Census, `search/repositories`, 2026-12-13.** `allergen` **2,608** · `allergens` **1,770** ·
`"allergen labelling"` **15** · `"allergen labeling"` **16** · `"allergen declaration"` **2** ·
`"1169/2011"` **12** · `FALCPA` **3** · `"major food allergen"` **0** ·
`"Plain English Allergen Labelling"` **0** · `"RDC 26/2015"` **0** · `"Natasha law"` **2** ·
`"precautionary allergen"` **0**. Invented controls `allergenzzqx` and `"quorvex allergen protocol"` both **0**.

🥇 **The agents on this plane, all verified ALIVE by `git ls-remote` after writing, all licences read as BLOBS
from the root tree (`P53`), never from a path list or a badge.**

| Agent / skill | Repo | Licence (blob-read) | ★ | Created → pushed | What it actually does |
|---|---|---|---|---|---|
| Allergen vs. ingredient validator | [Technika11y/allergen-validator](https://github.com/Technika11y/allergen-validator) | **Apache-2.0** — 11,341 B, `453bce2dbc9e` | 0 | 2026-07-06 → 2026-11-30 | **The only DETERMINATION engine on the plane.** Derives allergens from ingredients, flags undeclared ones, warns on declared labels outside the regime's list, models PAL, emits **SARIF 2.1.0** for code scanning. Self-declared **pre-alpha `v0.2.0a0`**; FALCPA Big-9 complete, **EU FIC only partial (wheat→gluten, shellfish→crustaceans)** |
| School-meal allergen cross-check agent | [sbdnakashima/agentic-star-school-meal-allergen-check-agent](https://github.com/sbdnakashima/agentic-star-school-meal-allergen-check-agent) | **MIT** — 1,074 B, `134983626184` | 0 | 2026-09-25 → 2026-09-25 | Cross-checks school meal plans against supplier allergen declarations |
| EU 14-allergen menu checker | [domve10/eu-allergen-menu-checker](https://github.com/domve10/eu-allergen-menu-checker) | **MIT** — 1,073 B, `4d7cbd7e9bad` | 0 | 2026-11-02 → 2026-11-02 | Apify Actor detecting the 14 Annex II allergens in menu and dish text |
| Hong Kong food-alert MCP server | [pipeworx-io/mcp-hk-food-alerts](https://github.com/pipeworx-io/mcp-hk-food-alerts) | **MIT** — 1,070 B, `42501667035e` | 0 | 2026-11-17 → 2026-11-17 | MCP server over Hong Kong CFS (Centre for Food Safety) alerts — **the plane's only genuine APAC artefact** |
| Restaurant menu allergen/nutrition skill | [kod16-tr/restaurant-menu-allergen-nutrition-compliance](https://github.com/kod16-tr/restaurant-menu-allergen-nutrition-compliance) | **NOASSERTION** — badge unparsed, treat as a QUESTION (`R46-5`) | 0 | 2026-10-28 → 2026-10-28 | Agent Skill surfacing allergens/calories on restaurant menus; already in this KB since pass 33 |
| On-device label auditor | [atharvac9/-Label-Scanner-](https://github.com/atharvac9/-Label-Scanner-) | **NONE in root tree** | 1 | 2026-08-28 → 2026-09-02 | Offline, on-device packaged-food auditor reading ingredient lists (Kotlin) |
| Ingredient-scanning consumer agent | [sornambiga-7/ingredientlens-ai](https://github.com/sornambiga-7/ingredientlens-ai) | **NONE in root tree** | 12 | 2026 | AI agent analysing packaged-food ingredient photos — **the highest-starred agent here, and it is consumer-side, not compliance-side** |
| Allergen label generator (front/back pair) | [Therealayus/allergen-label-generator](https://github.com/Therealayus/allergen-label-generator) | **NONE in root tree** | 0 | 2025-12-20 → 2025-12-20 | Backend generating allergen labels from recipe data |

🔴 **Eight agents, and their combined star count is 13 — of which 12 belong to the one that does not do
compliance.** The determination engine, the only artefact on the plane that decides rather than displays, has
**zero stars and says of itself "never treat a clean result as a substitute for a proper allergen program."**

🥇 **The division of labour is explicit and worth copying.** `allergen-validator`'s README names its sibling
`menu-a11y-engine` as the tool that checks the allergen line is *present and readable*, and says this tool
checks that the line is *true*. **Presence and truth are two different products** — a distinction the
commercial tier does not market separately, and the cleanest composition seam on the plane (`Pattern 212`).

⚠️ **`FALCPA` returns 3 repositories and one of them is an Atari demo.**
[PeyloW/falcpal](https://github.com/PeyloW/falcpal) (**MIT**) is a *"Falcon GEM palette photo compo for
Sommarhack 2024"*. **The US allergen statute's acronym collides with Atari Falcon palette tooling** — a new
false friend, and the second acronym trap recorded on this plane after pass 30's `PEAL` ⊂ *repeal* / *appeal*.
**Do not search this duty by its acronym in either hemisphere.**

## Added 2026-12-13 (pass 48) — the cosmetic-safety plane: one statute, THREE limbs, and the only one with no code is the only one nobody else is allowed to read

**Plane:** cosmetic product safety, chosen to answer pass 47's nomination — *one instrument with a limb
discharged by emitting a prescribed artefact and a limb discharged by forming an assessment*, so that
`R47-2` is tested under internal control rather than across planes.

| Limb | Duty | Discharged by | Who may read the result |
|---|---|---|---|
| **Label** | Ingredient list in INCI nomenclature, descending order of weight | emitting a prescribed artefact | **anyone holding the package** |
| **Annex** | Ingredient permitted / restricted / prohibited at this concentration for this category | looking up a published table | **anyone, the table is published** |
| **Assessment** | Safety assessment + safety report, incl. a margin-of-safety discussion, signed by a qualified assessor | forming a judgement | **the authorities only — it lives in the confidential product file** |

🥇🥇🥇 **The envelope predicted two limbs. The statute has three, and the third one obeys the same rule** —
which is an under-prediction that strengthens the result rather than weakening it. Permissive, on-plane,
existence-verified agent-shaped artefacts, by limb: **label 12 · annex 4 · assessment 0.**

### Agent-shaped artefacts on the label limb — verified alive, licence read by bytes

| Agent / repo | Stars | Licence | What it does | Audience |
|---|---|---|---|---|
| [mustafaozhan/CosmeticScan](https://github.com/mustafaozhan/CosmeticScan) | 38 | Apache-2.0 | Scans a cosmetic ingredient list with the phone camera and describes health effects | consumer |
| [beauteeru/cosmetic-ingredients-dataset](https://github.com/beauteeru/cosmetic-ingredients-dataset) | 17 | MIT | Ingredient dataset joining INCI, CAS, EINECS, PubChem and CosIng ID | data |
| [normangalt/Cosmetics-Check](https://github.com/normangalt/Cosmetics-Check) | 9 | MIT | Telegram bot reporting how safe a cosmetic product is | consumer |
| [haynaou/coscheck](https://github.com/haynaou/coscheck) | 7 | MIT | Classifies cosmetic products by ingredient hazard-concern level | consumer |
| [costajob/inci_score](https://github.com/costajob/inci_score) | 5 | MIT | Computes a component hazard score for a cosmetic product from its INCI list | consumer |
| [mhamdanhontor/CosFunc-HO](https://github.com/mhamdanhontor/CosFunc-HO) | 4 | Apache-2.0 | Hierarchical ingredient-function dataset + LLM multi-label evaluation framework | data |
| [riman-org/www-riman-win](https://github.com/riman-org/www-riman-win) | 2 | MIT | Formulation-science hub: full-ingredient INCI lineage, clinical assessment, SOPs | brand |
| [papitosu/cosmetic-inci-bot](https://github.com/papitosu/cosmetic-inci-bot) | 1 | MIT | Telegram bot analysing INCI compositions from text, photo OCR or product search | consumer |
| [rootsbymenda/roots-mcp-server](https://github.com/rootsbymenda/roots-mcp-server) | 1 | MIT | **MCP server** for cosmetic & chemical regulatory intelligence: 30k+ ingredients, 46k+ NOAEL studies, 55+ jurisdictions | brand |
| [OmarAj1/Purely](https://github.com/OmarAj1/Purely) | 1 | MIT | Offline-first Android camera app translating chemical names on cosmetic labels | consumer |
| [DevayaniKhadse/AI-Cosmetic-Ingredient-Analyzer](https://github.com/DevayaniKhadse/AI-Cosmetic-Ingredient-Analyzer) | 1 | MIT | Streamlit + OCR + LangChain + Qdrant ingredient analyser | consumer |
| [DarkyoHu/melasyl-skin-brightening-index](https://github.com/DarkyoHu/melasyl-skin-brightening-index) | 0 | MIT | Open-access 2026 dataset of brightening actives with pH compatibility, cross-referenced to NMPA / EU / SCCS | data |

🥇 **The one row Globant should care about most is `roots-mcp-server`**: it is **MIT**, it is an **MCP server**,
and it is the only artefact on the whole plane that is already shaped for composition rather than for a UI.
It serves the *inputs* to the judgement limb — 46k NOAEL studies across 55 jurisdictions — without attempting
the judgement. That division is the entire finding of this pass.

### Agent-shaped artefacts on the annex limb — a real, permissive, deterministic-rule-engine tier

| Agent / repo | Stars | Licence | What it does |
|---|---|---|---|
| [antoinedelplace/regulation-check](https://github.com/antoinedelplace/regulation-check) | 1 | MIT | Deterministic rule engine evaluating cosmetic ingredient compliance against the EU annexes |
| [shenjiayi692-maker/makeup-eu](https://github.com/shenjiayi692-maker/makeup-eu) | 0 | MIT | EU cosmetics annexes extracted from the consolidated official PDF into SQLite/CSV |
| [yimmun/open-cosmetics-core](https://github.com/yimmun/open-cosmetics-core) | 0 | Apache-2.0 | Open data kernel and regulatory engine for cosmetic formulation |
| [2488show/p4-cosmetics-eu](https://github.com/2488show/p4-cosmetics-eu) | 0 | MIT | Ingredient compliance benchmark: LLM alone vs. LLM + annex text vs. deterministic engine |

⚠️ **Declared as overlap, not as novelty.** This KB measured *restricted substances* at passes 35 and 41, and
the annex limb **is** a restricted-substance lookup. It is reported here because it is the pass's decisive
third data point, **not** as a new plane. Any reading of this section as a fresh restricted-substance census
is a misreading of it.

### The assessment limb — zero permissive artefacts, and the visible population is one student's coursework

| Repo | Stars | Licence | Note |
|---|---|---|---|
| [vitacimin1202-faui/MOSTIKA-Agent-AI](https://github.com/vitacimin1202-faui/MOSTIKA-Agent-AI) | 0 | **none** | "Margin of Safety Tool for Ingredients & Cosmetic Assessment" web-app design, created 2026-10-30 |
| [vitafitria12/CosmeticMoS-AI-Toxicologist](https://github.com/vitafitria12/CosmeticMoS-AI-Toxicologist) | 0 | **none** | Margin-of-safety automation for formula safety dossiers, created 2026-10-06 |
| [jesuisjace/CPSR_dMatrix](https://github.com/jesuisjace/CPSR_dMatrix) | 0 | **none** | Safety-report decision matrix — the **only** repository on earth matching the report's own name |
| [CosJincongLi/china-cosmetics-regulation](https://github.com/CosJincongLi/china-cosmetics-regulation) | 0 | **none** | Chinese regulatory KB naming 安全评估 (safety assessment) — 🔴 **exists and is EMPTY** (`git ls-remote` exit 2) |

🔴 **Do not import any row in this table.** Four repositories, **zero licences**, zero stars, and one of them
contains no code at all. They are listed as *evidence of absence*, which is information, and as a warning
against mistaking a named repository for an available one.

🥇 **Three of the four rows in the world's entire visible margin-of-safety census trace to two accounts from
one Indonesian pharmacy cohort, created between 2026-09-24 and 2026-10-30** — one repository name even carries
the student number. This is **not** a generated farm of the kind passes 41 and 47 hunted for: the dates span
five weeks, the descriptions are not paraphrases of one another, and the work is genuine. It is a **coursework
cluster**, a class of manufactured-looking supply this fleet had not previously named, and on a plane this
thin **a single university assignment is the entire visible population**.

### Verified general commerce-agent foundations, re-resolved this pass

| Repo | Licence | Role | Status |
|---|---|---|---|
| [agentic-commerce-protocol/agentic-commerce-protocol](https://github.com/agentic-commerce-protocol/agentic-commerce-protocol) | Apache-2.0 | Merchant-side checkout protocol for agent purchases | alive |
| [google-agentic-commerce/AP2](https://github.com/google-agentic-commerce/AP2) | Apache-2.0 | Agent Payments Protocol: mandates, authorization and liability for agent transactions | alive |

⚠️ Sources disagree on ACP's authorship (Stripe's own docs say Stripe + OpenAI + Meta; Vercel's page says
OpenAI + Stripe) and a third standard (UCP) overlaps both. **The protocol layer is still the least settled
part of the agentic-commerce stack — do not quote a single-vendor attribution as settled fact.**

## Pass 49 — the franchise pre-contractual disclosure plane: the whole agent population is an EXTRACTOR, and the generic extractor tier it should sit on is 40,000× larger

**Plane:** the disclosure document a franchisor must hand a prospective franchisee before signing — **FDD**
(US), **disclosure document** (Canada), **register profile** (Australia), **정보공개서** (Korea), **DIP**
(France), **COF** (Brazil). Chosen to answer pass 48's nomination: *one artefact, mandatory and published to
an open register in one region, mandatory but confidential in another.*

### The on-plane agent census — 18 distinct repositories, 2 permissive, 0 of them agents in the composable sense

Every row below is a real repository, verified ALIVE with `git ls-remote` after writing. ⚠️ **Star counts on
this plane run 0–1. There is no popular artefact to pick; the table is the whole world.**

| Repo | ★ | Licence | What it actually does | Reads which limb |
|---|---|---|---|---|
| [outis-co/franchisedata-mcp](https://github.com/outis-co/franchisedata-mcp) | 0 | **MIT** | MCP server over the **commercial** franchisedata.io API — 500 US chains, FDD Item 19, POS fingerprints | US, published (via a paid dataset) |
| [CLNS-KR/FRNC](https://github.com/CLNS-KR/FRNC) | 0 | **MIT** | Korean FTC franchise disclosure & FDD risk checker — web **+ MCP server** | Korea, published by the KFTC |
| [a-eski/Franchiser](https://github.com/a-eski/Franchiser) | 1 | GPL-3.0 | Downloads and classifies FDDs | US, published |
| [madamson1230/franchise-document-nlp](https://github.com/madamson1230/franchise-document-nlp) | 1 | 🔴 none | Extracts fees from 50 FDDs with a BERT QA model | US, published |
| [CarlosCandamil/FDD-OCR](https://github.com/CarlosCandamil/FDD-OCR) | 0 | 🔴 none | OCR extraction of franchisee data from **"publicly available"** fast-food FDDs | US, published |
| [athm793/muf-database-builder](https://github.com/athm793/muf-database-builder) | 0 | 🔴 none | FDD parser **+ 5-state Secretary-of-State owner enrichment** | US, published — names the mechanism |
| [AJFR0/lendy-franchise-credit-risk](https://github.com/AJFR0/lendy-franchise-credit-risk) | 0 | 🔴 none | FDD parsing → explainable credit scoring for **franchise-loan underwriting** | US, published — read by a *lender* |
| [franchisedepth/franchise-database-sample](https://github.com/franchisedepth/franchise-database-sample) | 0 | NOASSERTION | Free 25-brand **sample** of a 2,485-brand database built from FDDs | US, published — a teaser for a paid product |
| [AbsoluteAnchor/franchise-disclosure-documents-scraper](https://github.com/AbsoluteAnchor/franchise-disclosure-documents-scraper) | 0 | 🔴 none | Apify actor scraping FDDs | US, published |
| [miaojunxi77-gif/fdd-change-evidence](https://github.com/miaojunxi77-gif/fdd-change-evidence) | 0 | 🔴 none | Year-on-year FDD change evidence | US, published |
| [arensoandre/expert-cof](https://github.com/arensoandre/expert-cof) | 0 | 🔴 none | AI analyst for the Brazilian **Circular de Oferta de Franquia** | 🔴 **Brazil — CONFIDENTIAL limb** |
| [mahithabsl/QnA_using_BERT](https://github.com/mahithabsl/QnA_using_BERT) | 0 | 🔴 none | Answer extraction over an FDD collection | US, published |
| [dylan326/Most-Popular-Franchise-Disclosure-Documents](https://github.com/dylan326/Most-Popular-Franchise-Disclosure-Documents) | 0 | 🔴 none | Ranks FDDs for a prospective franchisee | US, published |

🥇🥇🥇 **The single most important fact about this table: every row is an EXTRACTOR.** Not one repository
generates a disclosure document, checks one for completeness, or files one. **13 readers, 0 writers.** The
duty's own obligation — *produce this document and hand it over* — has **zero** permissive open-source
supply anywhere on earth.

### 🔴 The 2 permissive rows are both clients of something you must pay for or cannot reach

- `outis-co/franchisedata-mcp` is **MIT, and useless on its own**: it is an MCP wrapper around a
  **commercial** intelligence API. The licence covers the client, not the data.
- `CLNS-KR/FRNC` is **MIT and genuinely self-contained**, and it is the best artefact on the plane — but it
  reads the **Korean** register, whose host does not resolve from this environment (`G49-2`).

⚠️ **So the honest answer to "what can Globant compose here?" is: the schema and the extraction stack, not
the data.** See `compose/patterns.md` `Pattern 217`.

### The agents a buyer will find instead, and why they are the wrong ones

`franchise compliance` returns **38** repositories. Its top ten are **franchise OPERATIONS** platforms —
royalty billing, multi-outlet CRM, field audits, gym and dealership SaaS — and **zero** of them address the
disclosure duty: [Ajar665/Franchise-Management-CRM-project](https://github.com/Ajar665/Franchise-Management-CRM-project),
[Srikantmodi/-FranchiseOps-Hub](https://github.com/Srikantmodi/-FranchiseOps-Hub),
[APPNEURAL-ERPs/franchise-erp](https://github.com/APPNEURAL-ERPs/franchise-erp),
[Nishant27-2006/dealflow-ai](https://github.com/Nishant27-2006/dealflow-ai) — all 🔴 **unlicensed**.

🥇 **This is the buyer-misleading inversion `media` pass 101 recorded for `geo-blocking`, now reproduced in a
second industry: the compliance search term returns the operations tier.** A buyer who types
`franchise compliance` into GitHub concludes the plane is served. It is not served at all — it is served for
a different problem.

### 🔴 The generic tier that these 13 repositories should be built on, and are not

Every on-plane repository is hand-rolling PDF extraction at 0–1 stars. The **permissively licensed** generic
tier for exactly that job:

| Repo | ★ | Licence | Why it belongs under every row above |
|---|---|---|---|
| [tesseract-ocr/tesseract](https://github.com/tesseract-ocr/tesseract) | 77,913 | **Apache-2.0** | the OCR engine `FDD-OCR` reimplements around |
| [docling-project/docling](https://github.com/docling-project/docling) | 71,925 | **MIT** | layout-aware document → structured output, the correct front end |
| [datalab-to/marker](https://github.com/datalab-to/marker) | 41,252 | **Apache-2.0** | PDF → markdown/JSON at high accuracy |
| [jsvine/pdfplumber](https://github.com/jsvine/pdfplumber) | 10,965 | **MIT** | char/table-level plumbing, right for prescribed Item tables |
| [run-llama/llama_index](https://github.com/run-llama/llama_index) | 53,252 | **MIT** | retrieval over the extracted Items |
| [langchain-ai/langchain](https://github.com/langchain-ai/langchain) | 150,746 | **MIT** | orchestration |

🥇🥇 **`R49-1` in one comparison: the plane's own extractors total ~2 stars; the generic extractor tier they
should stand on totals over 350,000 and is MIT/Apache throughout.** The thin tier is not evidence that
nobody wants to read the artefact. It is evidence that **the last 10% — the Item-by-Item schema and the
judgement — is the commercial product**, which is `R101-1` arriving from the opposite direction.

⚠️ **Licence traps measured BY BYTES this pass, not read off a badge.** `NOASSERTION` on the GitHub API did
**not** mean "unknown" in any of the four cases tested — it meant a carve-out (`R49-3`, `repos/foundations.md`).

**Noise series #203.**

## Pass 50 — the food-hygiene disclosure plane: the agent-facing rows, and why the biggest one is the regulator's

**Plane:** the hygiene result an inspector assigns to a food retail premises, which the operator must display
and the authority must publish. **All rows below were verified alive with `git ls-remote` AFTER being written
(54/57 alive, 2/2 invented controls dead, 1 third-state row — see `intel/trends.md` §3b). Licences were read
by BYTES, not inferred** — and `intel/trends.md` §3 records three defects found in this KB's own `P52` probe
while doing it, so **the licence column here is the API SPDX cross-checked against the operative sentence of
the file**, never against its title or length.

### Tier 1 — permissive, on-plane, and currently alive

| Does what | Repo | Licence (read) | ★ / pushed | Notes |
|---|---|---|---|---|
| **Scrape a regulator's PENALTY register and map it** | [aussiedatagal/nsw-food-penalty-map](https://github.com/aussiedatagal/nsw-food-penalty-map) | **NONE** ⛔ | 0★ / **2026-11-09** | "Map of NSW food businesses on the Food Authority's penalty notice and prosecution registers." ★ **The newest live thing on the plane and the clearest instance of `R50-1`: it reads the ADVERSE register, not the voluntary score.** No grant — ask the author |
| **Normalise a name-and-shame list** | [auxesis/nsw_food_authority_penalty_notices](https://github.com/auxesis/nsw_food_authority_penalty_notices) | **MIT** | 0★ / 2016-11-06 | Companion to `…_prosecution_notices` (also **MIT**) by the same author. Dormant but **permissively granted and directly reusable as a shape** |
| **Consumer front end over an authority grade** | [siewsphone/hawker-finder](https://github.com/siewsphone/hawker-finder) | **MIT** | 0★ | Singapore hawker centres + stalls + Michelin Bib Gourmand + **SFA hygiene grades**. 🥇 **The ONLY on-plane repository in APAC outside Australia, and it was invisible to every query longer than two words (`T50-5`)** |
| **Parse a health department's inspection REPORTS** | [openva/reichl](https://github.com/openva/reichl) | **NO LICENCE FILE** (tree listed) ⛔ | 5★ / 2014 | "Tools to parse and analyze Virginia Department of Health restaurant inspection reports." ★ **Exactly the document-parser artefact `R49-1` predicted — it exists, it is just not where `R49-1` needed it to be** |
| **Serve a county's inspections as an API** | [Code4HR/open-health-inspection-scraper](https://github.com/Code4HR/open-health-inspection-scraper) | **Apache-2.0** (11,324 B · `a8ad31b1c3f4`) | 8★ / 2017-05-28 | Brigade-built scraper feeding `…-api` (**GPL-2.0**, 18,025 B) and `…-app` (**GPL-3.0**). ⚠️ **Mixed-licence stack: the scraper is adoptable, the API and app are not** |
| **Regional consumer search over inspections** | [code-for-syracuse/eatsafecny](https://github.com/code-for-syracuse/eatsafecny) | **BSD-3-Clause** (1,522 B · `b12cade805e2`) | 5★ / **2026-04-22** | 🔴 **This is the specimen `P52` misreported as `ISC`, because `ISC` is a substring of D-ISC-LAIMER (`T50-3`). The API badge was right and the probe was wrong** |
| **Datasette over a city's open inspection data** | [myles/dinesafe-toronto](https://github.com/myles/dinesafe-toronto) | **MIT** (1,074 B · `c6c16df36b9f`) | 2★ / 2023-07-27 | Toronto DineSafe as a queryable Datasette. 🥇 **Byte-identical in LENGTH to `canayter/food-hygiene-rating-data` (1,074 B) with a DIFFERENT hash — the pass's proof that length is not identity** |
| **Native app over a city's inspection feed** | [nomatteus/dinesafe-ios](https://github.com/nomatteus/dinesafe-ios) | **MIT** (per API; see note) | 4★ / 2020-03-14 | Ships on the App Store, with [nomatteus/dinesafe](https://github.com/nomatteus/dinesafe) as its Rails backend. 🔴 **The repo whose tree listing made `P52` fetch `Bariol_Bold_Italic.otf` — 85,592 bytes of FONT — and report it as the licence, because `lic` is a substring of "Italic"** |
| **Replicate a regulator's targeting model** | [nd1/DC_RestaurantViolationForecasting](https://github.com/nd1/DC_RestaurantViolationForecasting) | **MIT** | 11★ | "Replicating Chicago's Food Inspection Forecasting project with DC data in python." ★ **The only permissive implementation of the plane's flagship idea** |
| **Emit the plane's published open standard** | [courtney-rosenthal/atx-lives-feed](https://github.com/courtney-rosenthal/atx-lives-feed) | **NONE** ⛔ | 0★ | Generates a **LIVES** feed from Austin, TX scores. ⚠️ See `intel/trends.md` §8: **LIVES has three repositories on earth and a published epitaph** |
| **Analyse LIVES data** | [pubdata/restaurant-inspections](https://github.com/pubdata/restaurant-inspections) | **MIT** | 0★ | The one permissive LIVES consumer |
| **Warehouse a city's inspection data** | [piyush-an/NYC-Restaurant-Inspection](https://github.com/piyush-an/NYC-Restaurant-Inspection) | **MIT** (1,069 B · `e1a586f59b38`) | 7★ | Data-warehousing application over NYC food inspections |
| **ETL + AutoML over inspections** | [lqdev/RestaurantInspectionsSparkMLNET](https://github.com/lqdev/RestaurantInspectionsSparkMLNET) | **MIT** (1,073 B · `4851222389e6`, on **`master`**) | 15★ | Spark.NET + ML.NET pipeline. The highest-starred **MIT** row on the plane |
| **Multi-output regression on inspections** | [SAP-samples/aicore-multioutput-regression-restaurant-inspections](https://github.com/SAP-samples/aicore-multioutput-regression-restaurant-inspections) | **Apache-2.0** (11,333 B · `8971d33075d4`) | 5★ / **2026-06-15** | ★ **A vendor sample, not a civic project — the only large-vendor artefact on the plane, and it treats inspections as an ML demo dataset** |
| **Text-message lookup of inspection reports** | [mheadd/derbycityfood](https://github.com/mheadd/derbycityfood) | **MIT** (`LICENSE.txt`, 1,075 B · `e955946a4eea`, on **`master`**) | 3★ | 🔴 **The specimen whose MIT file OMITS the title line, so `P52` reported NO LICENCE IDENTITY on a verbatim MIT grant (`T50-3`, defect 3)** |

### Tier 2 — on-plane, cited as evidence, NOT adoptable

| Repo | Why it is here, and why you may not import it |
|---|---|
| [Chicago/food-inspections-evaluation](https://github.com/Chicago/food-inspections-evaluation) | 🥇 **476★ — the largest artefact on the plane by 16×, and the City of Chicago wrote it.** Predicts critical violations to order the inspection queue. ⛔ **`NOASSERTION`: per pass 49's `R49-3` that means a CARVE-OUT, not "unknown", 4 for 4. Do not adopt until the carve-out is read** |
| [bswinnerton/nyc-restaurant-grades](https://github.com/bswinnerton/nyc-restaurant-grades) | 29★, GraphQL + REST over NYC health inspections — the second-largest on-plane row. ⛔ **No licence file** |
| [gregrs-uk/fhodot](https://github.com/gregrs-uk/fhodot) + [gregrs-uk/python-fhrs-osm](https://github.com/gregrs-uk/python-fhrs-osm) | The only sustained UK engineering on the plane: joins FSA ratings to OpenStreetMap. ⛔ **GPL-3.0** (`COPYING` 35,149 B · `3972dc9744f6`; `LICENCE` **35,143 B** · `9fdccdfd95c0` — two different lengths, same licence, same author) |
| [food-hygiene-uk/main-site-builder](https://github.com/food-hygiene-uk/main-site-builder) | ⛔ **GPL-3.0** (35,148 B). ★ **Pushed 2026-12-13 — the same day as this pass. The only actively-developed UK producer on the plane** |
| [kmpoppe/fhrsPlugin](https://github.com/kmpoppe/fhrsPlugin) | JOSM plugin that searches the FHRS API and merges into OSM. ⛔ GPL-3.0 |
| [data-liberation-project/aphis-inspection-reports](https://github.com/data-liberation-project/aphis-inspection-reports) | ⚠️ **Adjacent, not on-plane** (USDA animal/plant inspections, not retail food premises) — but mechanically perfect: "inspection data **and PDFs**" liberated from a regulator, pushed **2026-12-13**. ⛔ No licence file |
| [wagneto/sysvisa](https://github.com/wagneto/sysvisa) | 🥇 **The third-state row.** "Sistema de Gestão Vigilância Sanitária", created **2011-04-16**, **`pushed_at: null`** — the repository exists and holds **zero commits**. Cited only as the specimen that made `R47-7` discriminable (`intel/trends.md` §3b). **There is nothing in it to adopt** |

### Tier 3 — ⛔ do NOT import: matched the plane's tokens and is not on the plane

Recorded so no later pass rediscovers these as findings. Every one was returned by a token a buyer would
reach for first (`intel/trends.md` §6):

| Repo | ★ | Why it matched | What it actually is |
|---|---|---|---|
| [kubernetes/kubernetes](https://github.com/kubernetes/kubernetes) | 128,896 | `grade` | "Production-**grade** container scheduling" — an adjectival suffix |
| [ValdikSS/GoodbyeDPI](https://github.com/ValdikSS/GoodbyeDPI) | 28,921 | `inspection` | Deep **packet** inspection circumvention |
| [atelier-anchor/smiley-sans](https://github.com/atelier-anchor/smiley-sans) | 15,008 | `smiley` | 得意黑 — a **Chinese typeface** |
| [ashaduri/gsmartcontrol](https://github.com/ashaduri/gsmartcontrol) | 805 | `"health inspection"` | **Hard disk and SSD** health inspection. 🔴 **Star-ranked first on a quoted compliance phrase, and entirely off-plane** |

🔴 **And the acronym trap, which is the expensive one:** `FHRS` — the UK scheme's **own official acronym** —
returns **172** repositories of which **11 of the top 15 are FETAL HEART RATE (FHR)** research. One of them,
`BlackThompson/NeuroFetalNet`, describes "FHR and **UCP** Impact", where `UCP` is **uterine contraction
pressure** — ⚠️ **a clinical homonym for this KB's own agentic-commerce flagship token.**

## Pass 51 — the licensed-trade register plane: the whole agent-facing population reads the PERMISSION, and the one that reads the PENALTY is a county statistic

> Plane: alcohol beverage retail licensing — one regulator, a positive register (the licence) and an adverse
> register (suspension, revocation, discipline). **Every row verified 2026-12-13**: existence by
> `git ls-remote --exit-code`, stars and last-push from the same `search/repositories` call, licence read **by
> bytes** from `raw.githubusercontent.com` and adjudicated by `Pattern 226` (first title line + version line,
> grant sentence only where no title exists). **23 of 23 repos resolved ALIVE; 2 of 2 invented controls DEAD.**

**Read this before using the table.** The plane's ceiling is **16★**. There is no large agent here, and the
honest finding is that the adverse limb of this duty has **no agent-facing code at all** — five plane-specific
adverse tokens returned zero (`intel/trends.md` pass 51 §1). The rows below are real and small; they are
starting points for a municipal engagement, not a market.

### Tier 1 — live and permissive (the only three on the plane)

| Agent / Engine | Repo | License (read by bytes) | Stars | Last push | What it does |
|---|---|---|---|---|---|
| boston-liquor-license-tracker | [codeforboston/boston-liquor-license-tracker](https://github.com/codeforboston/boston-liquor-license-tracker) | **MIT** — 1,072 B, `2da2b83e5c3a` | 13 | 2026-12-09 | Makes the **status and process of obtaining** a Boston liquor licence visible to applicants. The plane's largest live permissive repo, pushed four days before this pass |
| FSIS eligibility control tower | [techric/Cloud-Native-FSIS-Eligibility-Control-Tower---Staying-Ahead-of-the-Unknown-](https://github.com/techric/Cloud-Native-FSIS-Eligibility-Control-Tower---Staying-Ahead-of-the-Unknown-) | **MIT** — 1,064 B, `20acf51ca531` | 0 | 2026-01-13 | Monitors **USDA FSIS establishment eligibility** and detects status changes. 🥇 The only FSIS repo on earth, and it reads the **positive** limb although an **adverse** token found it |
| spiking-detection-toolkit | [Berry314159/spiking-detection-toolkit](https://github.com/Berry314159/spiking-detection-toolkit) | **MIT** — 1,068 B, `229c84617d2b` | 0 | 2026-09-30 | Joins **alcohol-licensing** data to US police, CAD and EMS records to locate non-consensual drugging. The only repo here that uses the register for a harm signal |

### Tier 2 — on-plane, real, but unlicensed or dormant (read, do not import)

| Agent / Engine | Repo | License | Stars | Last push | Why it is here |
|---|---|---|---|---|---|
| CityPredictions | [joelcatapano/CityPredictions](https://github.com/joelcatapano/CityPredictions) | 🔴 **no licence file** | 16 | 2016-07-13 | **The plane's largest repository.** Uses taxis + liquor licences to forecast **rental prices** — the register as an economic feature, not compliance |
| opening-soon-nyc | [aurelius-enterprises/opening-soon-nyc](https://github.com/aurelius-enterprises/opening-soon-nyc) | 🔴 **no licence file** | 0 | **2026-12-13** | New NYC liquor-licence applications by borough, off `data.ny.gov`. Pushed the **same day** as this pass |
| alcohol-licensing-insights-victoria | [StephenKox/alcohol-licensing-insights-victoria](https://github.com/StephenKox/alcohol-licensing-insights-victoria) | 🔴 `NOASSERTION` | 0 | 2026-03-29 | Case study over **23,341 active Victorian liquor licences** — the only published population figure on the plane |
| victorian_liquor | [planningalerts-scrapers/victorian_liquor](https://github.com/planningalerts-scrapers/victorian_liquor) | 🔴 **no licence file** | 1 | 2026-11-10 | Victorian licence **applications** scraper. Part of the platform cohort — see `compose/patterns.md` Pattern 228 |
| south_australia_liquor_licensing_applications | [softgrow/south_australia_liquor_licensing_applications](https://github.com/softgrow/south_australia_liquor_licensing_applications) | 🔴 **no licence file** | 1 | 2015-01-20 | South Australian licence applications into `planningalerts.org.au` |
| liquorinfo | [fkh/liquorinfo](https://github.com/fkh/liquorinfo) | 🔴 **no licence file** | 2 | 2014-02-21 | Licence-review data for **NYC community boards** — the register read by the body that objects to it |
| cic-liquor-licences | [runkelcorey/cic-liquor-licences](https://github.com/runkelcorey/cic-liquor-licences) | **GPL-3.0** — 35,149 B, `3972dc9744f6` | 0 | 2022-07-04 | Licence clustering vs racial divisions in Cambridge, MA. 🔴 Copyleft — see the licence note below |
| iowa-liquor-store | [blane07/iowa-liquor-store](https://github.com/blane07/iowa-liquor-store) | **MIT** — 1,069 B, `fdd0abf3cccf` | 1 | 2018-04-18 | Store siting from licence data. Permissive but dormant eight years |
| dataset-ic-bars | [mikecolbert/dataset-ic-bars](https://github.com/mikecolbert/dataset-ic-bars) | 🔴 **no licence file** | 1 | 2024-01-11 | Name + address of every liquor-licence holder in Iowa City |
| liquor_licences (VCGLR) | [williamlai2/liquor_licences](https://github.com/williamlai2/liquor_licences) | 🔴 `NOASSERTION` | 0 | 2019-06-04 | Victorian VCGLR licence data in Python |
| liquor-licencing-applications | [jaketclarke/liquor-licencing-applications](https://github.com/jaketclarke/liquor-licencing-applications) | 🔴 `NOASSERTION` | 0 | 2025-07-07 | Applications scraper, platform cohort |
| maine-bablo | [akatie/maine-bablo](https://github.com/akatie/maine-bablo) | 🔴 **no licence file** | 1 | 2014-11-20 | Maine liquor licensing **rules** as data — rare attempt to encode the rule, not the register |
| eventX | [Sweet-As-SAAS/eventX](https://github.com/Sweet-As-SAAS/eventX) | 🔴 **no licence file** | 0 | 2026-10-05 | NZ council permit + liquor licence pack from one event description. Hackathon entry (Saasthon 2026) |

### Tier 3 — the adverse limb, in full

| Agent / Engine | Repo | License | Stars | Last push | Why this is the whole tier |
|---|---|---|---|---|---|
| liquor-law-arrests | [CT-Data-Collaborative/liquor-law-arrests](https://github.com/CT-Data-Collaborative/liquor-law-arrests) | 🔴 `NOASSERTION` | 0 | 2019-01-11 | Arrests per 10,000 for liquor-law violations. 🥇 **The only repository the adverse limb can claim across five plane-specific tokens — and it reports COUNTY AGGREGATES, so it records no identifiable party at all** |

### 🔴 Do not import — three rows that are on the token but must not become data

| Repo | Why not |
|---|---|
| [carlcelinodspnza/liquorlicense-mockup](https://github.com/carlcelinodspnza/liquorlicense-mockup) | 🔴 **Its own description declares the content fabricated**: *"#testimonials contains fabricated placeholder quotes"*. A brokerage mockup, not a licensing artefact |
| [willowridge1234/new-liquor-license-data-guide](https://github.com/willowridge1234/new-liquor-license-data-guide) | A guide to building **sales lead lists** from licence records. Useful as evidence for `R51-1`, useless as code, `NOASSERTION` |
| [raglover/AZ-Dept.-of-Liquor-Website](https://github.com/raglover/AZ-Dept.-of-Liquor-Website) | The **Arizona regulator's own website** code, no licence file, untouched since **2009-12-18**. Cite as provenance, never as a dependency |

### Licence notes a studio must carry into the engagement

- **The non-OSI floor on this plane is 84.2%** (16 of 19 rows across both spellings' top tens, measured). Of
  everything above, exactly **four** repos are permissive and only **three** of those are alive.
- 🔴 **`runkelcorey/cic-liquor-licences` is GPL-3.0, not AGPL-3.0**, although a substring probe says otherwise:
  **GPL-3.0's own §13 contains the words "GNU Affero General Public License"**. Adjudicate by the title line
  plus the version line under it (`Pattern 226`), never by substring.
- 🔴 **`NOASSERTION` does not mean "no licence"** — it means GitHub could not parse the file. Two of this
  pass's `NOASSERTION`/unparsed cases resolved cleanly when read by bytes (`intel/trends.md` pass 51 §7).

## Pass 52 — the breach-notification plane: the agent-facing population is a per-jurisdiction DEADLINE ROUTER, and 8 of its best-looking cells are one owner's generated matrix

**All rows below: licence read by bytes from `raw.githubusercontent.com` (15 filename variants incl. `.TXT`),
URL re-verified ALIVE with `git ls-remote` after writing. 49/49 alive, 2/2 invented controls dead.**

### The agent-facing tier that reads or files against a breach register

| Agent / tool | Repo | Licence (verified) | ★ | What it actually does |
|---|---|---|---|---|
| NDPR/NDPA toolkit | [mr-tanta/ndpr-toolkit](https://github.com/mr-tanta/ndpr-toolkit) | **MIT** (1,089 B) | 11 | Nigeria Data Protection Act 2023: consent, DSR, breach duties. **Largest repo on the whole duty plane** |
| Breach gazette | [slicedearth/breachgazette](https://github.com/slicedearth/breachgazette) | **MIT** (1,067 B) | 3 | "Public breach notification and regulatory record observatory" — the closest thing on the plane to a consolidator |
| EDPB assistant | [NicklawAI/edpb-breach-notification-assistant](https://github.com/NicklawAI/edpb-breach-notification-assistant) | **Apache-2.0** (11,357 B) | 1 | EMEA Art. 33 notification assistant |
| HIPAA GRC | [offsetsecurity/offset-abide](https://github.com/offsetsecurity/offset-abide) | **Apache-2.0** (11,357 B) | 2 | On-prem GRC for the HIPAA Security **and Breach Notification** Rules |
| Morocco checker | [bx1mdhz/breach-notification-checker](https://github.com/bx1mdhz/breach-notification-checker) | **MIT** (1,069 B) | 1 | Checks whether a company domain appears in public breaches — **Morocco only** |
| Korea PIPC actions | [pipeworx-io/mcp-kr-pipc-actions](https://github.com/pipeworx-io/mcp-kr-pipc-actions) | **MIT** | 0 | **MCP server** over the Korean PIPC's enforcement press releases — the only agent-protocol row on the plane |
| ANPD filing (LATAM) | [ManoelVictorD/comunica-anpd](https://github.com/ManoelVictorD/comunica-anpd) | **MIT** | 0 | Builds the ANPD incident notice (LGPD art. 48, Res. CD/ANPD nº 15/2024). **Invisible to every English token** |
| POPIA desk | [ElvisMonama/breachdesk](https://github.com/ElvisMonama/breachdesk) | ⛔ **none** | 0 | Breach register + response checklist on POPIA s.22 duties |
| POPIA toolkit | [enternovate/gavaza](https://github.com/enternovate/gavaza) | **MIT** | 0 | Eight POPIA conditions, PAIA manual |
| India DPDP SaaS | [asj07/rakshadpdp](https://github.com/asj07/rakshadpdp) | ⛔ **none** | 0 | DPDP Act 2023: consent, rights, breach register, audit evidence |
| Multi-jurisdiction skill | [Felix-Artemis/global-data-breach-notification](https://github.com/Felix-Artemis/global-data-breach-notification) | ⛔ **none** | 0 | Assesses **deadlines** and individual-notice duties outside Mainland China. **The only pure determination agent — and it is unlicensed** |
| SEC 8-K | [pemblabs/edgar-mod](https://github.com/pemblabs/edgar-mod) | ⛔ **none** | 3 | SEC breach notification off EDGAR |

### 🔴 The eight rows that look like the plane's best tier and are a GENERATED MATRIX

⚠️ **Do not import these as evidence of a permissive ecosystem.** They are **8 cells of a
`{duty} × {stack}` Cartesian product** from one owner holding **910 repositories** — four created 2026-11-17, four
on 2026-12-07. Each description cites a correct statutory hook, which is exactly why description-similarity
farm detection fails on them (`R52-2`, `intel/trends.md` §3).

| Cell | Repo | Licence | ★ | Clock it encodes |
|---|---|---|---|---|
| `laravel` × GDPR | [jeffersongoncalves/laravel-gdpr-breaches](https://github.com/jeffersongoncalves/laravel-gdpr-breaches) | MIT | 2 | **72 h** to the supervisory authority |
| `filament` × GDPR | [jeffersongoncalves/filament-gdpr-breaches](https://github.com/jeffersongoncalves/filament-gdpr-breaches) | MIT | 3 | panel UI over the same register |
| `laravel` × CCPA | [jeffersongoncalves/laravel-ccpa-breaches](https://github.com/jeffersongoncalves/laravel-ccpa-breaches) | MIT | 1 | California **§1798.82**, "without unreasonable delay" |
| + 5 more | `filament-ccpa-`, `laravel-go-gdpr-`, `laravel-rust-gdpr-`, `laravel-go-ccpa-`, `laravel-rust-ccpa-` | MIT | 1 each | the remaining cells |

🥇 **What is genuinely useful here is the IDEA, not the code: one adapter per jurisdictional clock behind one
determination call.** That is `Pattern 230`. The farm proves the shape is buildable; it does not prove anyone
has built it well.

### 🔴 The agent-facing row that is NOT code

`"breach notification" attorney general` returns exactly **1** repository and it is
`kingfish2020/What-is-HIPAA-Compliance` — **a prose explainer with an external link, not software.** ⛔ **A 100%
contamination rate on the token that reads like the plane's centre.** Cited here as a measurement, not as a tool.

## Pass 53 — the retail product-authorisation register plane: agents that read a REGISTER, and the one that reads a 51-state filing duty is manufactured

**Plane.** Pass 52 nominated the shape *regulator-consolidated register vs. per-jurisdiction filings*. Arm A is
**organic certification** (USDA Organic INTEGRITY — official monthly snapshots plus a keyed `api.data.gov`
REST API). Arm B is **US state-by-state commercial feed and pet food registration** (AAFCO model, ~50 separate
filings, no national table). Arm C is the commodity food-data tier, carried as a third arm.

**Every licence below was read from the repository's root tree on its resolved default ref, measured with
`curl -o` + `stat -c%s`, and adjudicated by its OPERATIVE GRANT CLAUSE — never a badge, never a title line,
never a byte length.** Lengths are **fingerprints, not constants**.

### Arm A — agents and tools that read the donated register (North America)

| Agent / tool | Repo | Licence — read by grant clause | ★ | Pushed | What it does | Tier |
|---|---|---|---|---|---|---|
| US organic certification panel | [Tlayem/us-organic-certification-panel](https://github.com/Tlayem/us-organic-certification-panel) | **MIT** — `LICENSE` @ `main`, 1,080 B, `sha256₁₂ 730e2d3ab1ed` | 0 | 2026-10-04 | Operation-spell **panel dataset** of USDA organic certification, 2017–2026, reconstructed from the Organic INTEGRITY Database | 🥇 **ANALYSIS** |
| Organic churn explorer | [Tlayem/organic-churn-explorer](https://github.com/Tlayem/organic-churn-explorer) | **MIT** — `LICENSE` @ `main`, 1,080 B, `sha256₁₂ 730e2d3ab1ed` 🔎 **byte-identical to the row above ⇒ shared upstream** | 0 | 2026-11-18 | Entry/exit churn explorer over the same certification population | 🥇 **ANALYSIS** |
| USDA organic operations R package | [liza-wood/usdaoRganic](https://github.com/liza-wood/usdaoRganic) | 🔴 **NO LICENCE — absence PROVEN by root-tree listing on `master`** | 0 | 2026-10-26 | R package for gathering, tidying and sharing USDA Organic Operations data | ETL → analysis |
| Certified-organic farm map | [bubalis/map_USDA_organic](https://github.com/bubalis/map_USDA_organic) | 🔴 **NO LICENCE — absence PROVEN by root-tree listing** | 0 | 2022-03-16 | Script and data mapping currently-certified organic farms in the US | 🥇 **ANALYSIS (geospatial)** |
| Organic enforcement analysis | [JOSHHYER/USDA_Organic_Program_Enforcement_Analysis](https://github.com/JOSHHYER/USDA_Organic_Program_Enforcement_Analysis) | 🔴 no licence field; not probed | 0 | 2025-03-04 | Analysis of USDA National Organic Program enforcement | 🥇 **ANALYSIS** |
| INTEGRITY search UI | [jamolaff-bot/organic-search](https://github.com/jamolaff-bot/organic-search) | 🔴 **NO LICENCE — absence PROVEN by root-tree listing** | 0 | 2026-06-29 | Ingredient/product search across the **77,000+** certified operations in the INTEGRITY database | Application |
| Organic claim evidence agent | [ptc123456/OrganicScope](https://github.com/ptc123456/OrganicScope) | 🔴 **NO LICENCE — absence PROVEN (root tree holds only a `public/` directory)** | 0 | 2026-08-27 | Evidence assessment for public organic product claims against INTEGRITY records | Verification |
| INTEGRITY extraction automation | [Niraj1321/usda-organic-data-automation](https://github.com/Niraj1321/usda-organic-data-automation) | 🔴 no licence field; not probed | 0 | 2026-04-18 | Playwright extraction of USDA organic product data, Excel→CSV, dataset merge | ETL |
| Operation verification tool | [franklinjsmith-create/usda-verification-tool](https://github.com/franklinjsmith-create/usda-verification-tool) | 🔴 no licence field; not probed | 0 | 2025-10-23 | Checks certification of an organic operation and its associated products | Verification |

### Arm A — EMEA and LATAM

| Agent / tool | Repo | Licence — read by grant clause | ★ | Pushed | What it does | Tier |
|---|---|---|---|---|---|---|
| EU organic operators scraper | [Rel8ble/eu-organic-operators-scraper](https://github.com/Rel8ble/eu-organic-operators-scraper) | **MIT** — `LICENSE` @ `main`, 1,064 B, `sha256₁₂ 6c7161ac99eb` | 0 | 2026-12-02 | Scraper **and API** over **TRACES NT**: one row per organic certificate of a supplier, importer, exporter or producer | 🔴 **ETL — the ceiling EMEA's format imposes** |
| CNPO dashboard (Brazil) | [luizantoniont/dashboard-organicos](https://github.com/luizantoniont/dashboard-organicos) | 🔴 **NO LICENCE — absence PROVEN by root-tree listing** | 0 | 2025-04-17 | *"Visualização do Cadastro Nacional de Produtores Orgânicos"* — dashboard over MAPA's national organic producer register | 🥇 **ANALYSIS** |
| Organic producer directory (Brazil) | [bartzdev/organicos](https://github.com/bartzdev/organicos) | 🔴 no licence field; not probed | 4 | 2022-02-18 | App for *cadastro e pesquisa* of organic and agroecological producers | Application |

### Arm B — the 51-state feed/pet-food registration duty, and why its only row must not be imported

🔴🔴 **The duty's own name returns NOTHING.** `"pet food registration"` = **0 repositories**. `"commercial feed"`
= 3, none on the duty. The token `AAFCO` returns 14, and **8 of the top 10 read the AAFCO NUTRIENT PROFILE — a
single published table — while exactly one touches the 51-state registration duty.**

| Agent / tool | Repo | Licence — read by grant clause | ★ | Pushed | Verdict |
|---|---|---|---|---|---|
| AAFCO compliance kit | [gjsdly1-star/pet-food-aafco-compliance-kit](https://github.com/gjsdly1-star/pet-food-aafco-compliance-kit) | **MIT** — `LICENSE` @ `main`, 1,069 B, `sha256₁₂ b664e7d1f4a9` | 0 | 2026-12-12 | ⛔ **DO NOT IMPORT — MANUFACTURED SUPPLY.** The owner holds **6 repos, all pushed 2026-12-12, all MIT, all "Free {X} calculator"** across unrelated duties (Section 179 depreciation, countertop slab layout, final pay deadlines, import landed cost, craft-fair pricing). Its "51-state registration snapshot" reuses the same **"all 51 US jurisdictions"** template as the payroll repo. Listed as the pass's central measurement, not as a tool |
| Animal nutrition adequacy IG | [openanimalnutrition/animal-nutrition-ig](https://github.com/openanimalnutrition/animal-nutrition-ig) | **CC0-1.0** — `LICENSE` @ `main`, 7,048 B, `sha256₁₂ a2010f343487` | 0 | 2026-12-01 | ✅ Real and genuinely useful: **FHIR R5 Implementation Guide** verifying animal-diet nutritional adequacy against **NRC, AAFCO and FEDIAF** on a common basis. Reads the **profile**, not the register |
| Cat food quality agent | [Pantsoffski/CatFoodAdvisor](https://github.com/Pantsoffski/CatFoodAdvisor) | **MIT** — `LICENSE` @ `main`, 1,068 B, `sha256₁₂ ea9f863bd71c` | 1 | 2026-03-06 | ✅ Streamlit **ReAct** agent scoring cat food quality; reads the nutrient profile |
| Home-cooked pet diet planner | [SirAllap/pawcook](https://github.com/SirAllap/pawcook) | **MIT** — `LICENSE` @ `main`, 1,065 B, `sha256₁₂ 029a11542b99` | 0 | 2026-05-30 | ✅ Multi-pet nutrition planning against AAFCO / NRC / FEDIAF |
| Dog nutrition calculator | [Norsninja/dog-food-nutrition-calculator](https://github.com/Norsninja/dog-food-nutrition-calculator) | **MIT** — `LICENSE` @ `main`, 1,066 B, `sha256₁₂ 6385defc7ade` | 0 | 2024-06-25 | ✅ Recipe tool built on AAFCO nutritional requirements for dogs |
| ⛔ Acronym collision | [markreidvfx/aafcompare](https://github.com/markreidvfx/aafcompare) | **MIT** — `LICENSE` @ `master`, 1,076 B, `sha256₁₂ aad41c29fe93` | 2 | 2013-10-08 | ⛔ **NOT ON PLANE.** Compares **AAF files** — *Advanced Authoring Format*, video post-production. `kakarotbpo/aafconform` is the same collision. **2 of the top 10 rows on the token `AAFCO` are video-editing tools** |

### Retail agents worth composing with, independent of this plane

| Agent | Repo | Licence — read by grant clause | ★ | Pushed | What it does |
|---|---|---|---|---|---|
| NVIDIA retail shopping assistant | [NVIDIA-AI-Blueprints/retail-shopping-assistant](https://github.com/NVIDIA-AI-Blueprints/retail-shopping-assistant) | **Apache-2.0** — `LICENSE` @ `main`, 11,431 B, `sha256₁₂ d07c0367e286` | 112 | 2026-12-11 | Reference blueprint for an intelligent shopping assistant — the strongest permissive retail-agent starting point located |
| Agentic retail foundations | [gradient-divergence/agentic-retail-foundations](https://github.com/gradient-divergence/agentic-retail-foundations) | **MIT** — `LICENSE` @ `main`, 1,076 B, `sha256₁₂ f3d25ef5a430` | 26 | 2026-10-27 | Companion code for *Foundations of Agentic AI for Retail* (3rd ed., 2026): agent architectures and decision frameworks |
| TimeGPT / Nixtla | [Nixtla/nixtla](https://github.com/Nixtla/nixtla) | **Apache-2.0** — `LICENSE` @ `main`, 11,414 B, `sha256₁₂ 902ce49eba66` | 4,061 | 2026-12-14 | Pre-trained time-series foundation model for forecasting and anomaly detection — demand planning without training a model |
| OpenNutrition MCP server | [deadletterq/mcp-opennutrition](https://github.com/deadletterq/mcp-opennutrition) | **MIT** — `LICENSE` @ `main`, 1,056 B, `sha256₁₂ 1126322e2cc8` ⚠️ **names no grantor** | 218 | 2026-11-02 | MCP server over 300,000+ food items with nutrition data and barcode lookup — the cleanest agent-facing food-data tool |
| Sales conversation agent | [jackfsuia/ShampooSalesAgent](https://github.com/jackfsuia/ShampooSalesAgent) | **MIT** — `LICENSE` @ `main`, 1,065 B, `sha256₁₂ 5fb9f5753ecc` | 20 | 2024-09-06 | Minimal LLM sales-agent framework with a benchmark |

⚠️⚠️ **Two MIT files in this pass name NO COPYRIGHT HOLDER.** `deadletterq/mcp-opennutrition` and
`Alif1642/retail-demand-forecasting-inventory` are **byte-identical** — 1,056 B, `sha256₁₂ 1126322e2cc8` — and
both read `Copyright (c) 2026` with the holder left blank. 🔴 **P52's template gate does not catch this**, because
it looks for `[fullname]` and `COPYRIGHT HOLDER:`, not a filled year beside an empty name. **A grant naming no
grantor is a form, not a licence** — legal review before either is shipped to a client. See `Pattern 237`.


## Pass 54 — the nicotine pre-market notification plane: the whole open tier is ONE crypto plug-in for a proprietary platform, and the duty's own acronym belongs to bulk email

**Plane:** pre-market **notification / authorisation of nicotine products** — the duty a manufacturer or importer
discharges *before a retailer may stock the SKU*. Distinct from pass 13 (age-restricted **sale**: different
obligor, different moment). Authorised by grep on the pass-53 tree: `e-cigarette` **0**, `nicotine` **0**,
`TPD` **0**, `EU-CEG` **0**, `PMTA` **0** occurrences in 53 passes.

**Every row below was measured this pass with the `P53` + `Pattern 237` procedure** — ref resolved by
`git ls-remote --symref`, root tree listed blobless with `--no-checkout` (nothing executed), candidates
**ranked** rather than taken alphabetically, bytes read with `git cat-file` into a file (never `$(…)`), identity
by **operative grant clause**. Star counts and licence badges are from `search/repositories` on 2026-12-14.

### The genuine on-plane population, after subtraction — 2 repositories, 0★ combined

| Agent / tool | Repo | Licence (measured) | ★ | Altitude | What it actually does |
|---|---|---|---|---|---|
| EU-CEG AS4 payload encryption plug-in | [AndreaCossio/euceg-encryption](https://github.com/AndreaCossio/euceg-encryption) | **GPL-3.0** — 35,149 B `3972dc9744f6` @ `main` ⛔ copyleft | 0 | **1 — ETL** | Encrypts/decrypts **AS4 payloads** for the EU Common Entry Gate using AES + public/private key pairs. The owner's `omni-toolkit` is an **Appian** plugin and this is described as "the plug-in" ⇒ a primitive for a **proprietary low-code platform**, not a compliance tool |
| UK MHRA e-cigarette register reader (MCP) | [syin31437-collab/eu-uk-compliance-mcp](https://github.com/syin31437-collab/eu-uk-compliance-mcp) | **MIT** — 1,074 B `0fc0dbc2f2d9` @ `main` | 0 | **1 — ETL** | MCP server exposing the **MHRA e-cigarette** register plus EU Flavourings (FIP) and Cosmetics (CosIng), **scraped via Apify**. The only reader of the 51,339-row portal that exists |

🥇 **That is the entire permissive-and-copyleft supply for a six-month, EU-wide, format-specified pre-market
duty: one cryptographic primitive for a commercial iBPM platform, and one scraper written by a generalist with
no stake in the domain.** 🔴 **Neither is a determination engine, and the copyleft one cannot be linked into a
proprietary deliverable.** This is `R101-1`'s shape — *you buy the answer; what is open is the bit the vendor
did not ship* — surviving its first test outside `media`, on a duty `media` did not choose.

### The adjacent, UN-mandated arm — where the people actually are (altitude 2, no analysis tier)

`eliquid` **80** · `e-liquid calculator` **48** · `eliquid recipe` **6**, and **10 of 10** top rows are on-plane.
These compute a mixing ratio nobody mandates, and they outnumber the mandated tier **40:1**.

| Tool | Repo | Licence (measured) | ★ | Note |
|---|---|---|---|---|
| DIY e-liquid / flavour / vendor manager | [Schneppi/Liquid-Database](https://github.com/Schneppi/Liquid-Database) | **MIT** — 1,065 B `205ef1e7a933` @ `main` | 3 | Xojo desktop app; the most complete artefact in the arm |
| Base-component yield calculator | [JakeSidSmith/e-liquid-calculator](https://github.com/JakeSidSmith/e-liquid-calculator) | **MIT** — 1,118 B `281faf1be717` @ `master` | 2 | The longest MIT file measured this pass |
| Composition library (JS/TS) | [anacromaniac/eliquid](https://github.com/anacromaniac/eliquid) | **MIT** — 1,071 B `e80fdb6d1409` @ `main` | 1 | A library rather than an app — the only reusable unit in the arm |
| Freebase nicotine strength calculator | [NicotineCalc/nicotinecalc.github.io](https://github.com/NicotineCalc/nicotinecalc.github.io) | **MIT** — 1,061 B `394595af0253` @ `master` | 1 | Static site |
| Recipe manager | [nerdyvaper/recipe-manager](https://github.com/nerdyvaper/recipe-manager) | **GPL-3.0** — 35,121 B `e1c0ad728983` @ `master` ⛔ | 0 | 🔴 A **third** GPL-3.0 length (see `intel/trends.md` §6) |

⛔ **Do not import, and the reason is a measurement, not a guess:**

| Repo | Badge | What the blob says | Verdict |
|---|---|---|---|
| [Albabit/MixMyCloud](https://github.com/Albabit/MixMyCloud) | NOASSERTION | `LICENSE` = **528 B**: *"Copyright © 2026 MixMyCloud. All rights reserved."* | 🔴 **PROPRIETARY, in a file named `LICENSE`.** A fourth cause of badge/probe disagreement, and the first that fails **restrictively** |
| [VaperNinja/DIY_eJuice_calculator](https://github.com/VaperNinja/DIY_eJuice_calculator) | MIT | 1,067 B `852bcc033a46`, filled year, **empty copyright holder** | ⚠️ **A form, not a licence — publish no verdict** (`Pattern 237` step 7) |
| [NetIRC/eliquid-calculator-pro](https://github.com/NetIRC/eliquid-calculator-pro) | MIT | 1,056 B `06dcddbb6908`, filled year, **empty copyright holder** | ⚠️ **A form, not a licence — publish no verdict** |
| `europuff-b2b/europuff-b2b.github.io`, `europuff-b2b/eu-b2b-compliance-docs`, `europuff-b2b/.github` | MIT / none | MkDocs source for `europuffb2b.com`, "verified multilingual endpoints", a landed-cost calculator | 🔴 **MARKETING COLLATERAL — 3 of the 5 `EU-CEG` hits on GitHub.** Built to **rank**, not to run (`Pattern 238`) |

### Tokens that return the wrong industry entirely

| Token | Total | On-plane in top 10 | What it actually returns |
|---|---|---|---|
| `PMTA` | **274** | **0** | 🥇 **PowerMTA — bulk email infrastructure.** `SparkPost/bouncy-sink` 19★ Apache-2.0, `postmastery/pmtaemailapi` 18★, `vsyour/PMTA-oempro-` 14★, plus pharmacometrics tables and an iOS tab-bar controller. **The US duty's acronym is owned by email** |
| `MHRA` | **256** | **0** | Username prefixes (`mhrastegari`, `mhrafin`, `mhranmm`), an iOS radial progress view **76★**, a BibLaTeX citation style |
| `nicotine` | **810** | **0** | `nicotine-plus/nicotine-plus` **3,289★ GPL-3.0 — a Soulseek P2P client**; positions 2, 4, 7, 10 are **the Bee Movie script** (236★/99★/54★/41★), the same artefact pass 53 hit |
| `tobacco products directive` | **0** | — | 🔴 **The EU directive's own name returns zero repositories** |
| `"e-cigarette notification"` | **0** | — | Zero |
| `notified tobacco products` | **0** | — | Zero — and this is the **machine-readable** register (§1, `intel/trends.md`) |
| `herbal products smoking` | **0** | — | Zero |
| `therapeutic goods administration` | **1** | **0** | An open-source **ventilator** evaluation framework |
| `EU-CEG` | **5** | **1** | 3 marketing rows + 1 collision on `eu-cegudo` (Portuguese) + **1 genuine** |

⚠️ **A buyer searching this plane's four most obvious tokens reaches email software, a stranger's username, a
file-sharing client, and nothing at all.** Quote this table before a client quotes a market-scan deck.

## Pass 55 — the PARTIALLY-PUBLISHED injury register: one agency, one statute, four publication completenesses

**Plane:** the US CPSC's consumer-product **injury and incident** information, chosen to answer pass 54's
nomination — *one region, one duty, population LARGE and CHANGING but publication PARTIAL*. Authorised by grep
on the pass-54 tree, not by reasoning (`compose/predictions_pass55.md` §0): `6(b)` **0**,
`consumer product safety commission` **0**, `saferproducts` **2** (both merely records of a host failing to
resolve through the proxy), `incident report` **1** (Canada). 🔴 **`CPSC` returns 45 hits and every one is pass
18's *recall* plane** — which is why this plane had to be authorised by scanner: the agency is heavily covered
and this register of the agency is untouched.

🥇 **Why this plane and no other: the same agency publishes the same subject-matter at four different
completenesses, so region, regulator, statute, language and market are held constant and only publication
varies.** That is the discriminating design the nomination asked for and could not get from four regions.

| Rung | Mechanism of partiality | Register | altitude · thickness · weight (`P56` triple) |
|---|---|---|---|
| **1 — FULL** | none | Recall notices, keyless public API | **2 · 3 · ~148★** — *measured pass 18, CITED, not re-measured* |
| **2 — PARTIAL BY ELIGIBILITY** | only reports meeting the §6A publication criteria are posted at all | SaferProducts.gov public Reports of Harm | **1 · 2 · 0★** |
| **3 — PARTIAL BY SAMPLING** | a **probability sample** of hospitals, published with weights and a coding manual | NEISS | 🥇 **3 · 14 · ~77★** |
| **4 — WITHHELD** | §6(b) notice-and-comment attaches to what is **not** posted | unpublished reports | **0 · 0 · 0★** |

### 🥇🥇🥇 The finding: the tier formed on the rung that publishes the SMALLEST share of the population

NEISS is a **probability sample**, not a census: hospitals with ≥6 beds and an emergency department, stratified
by ED size with a separate children's-hospital stratum, against a **sample goal of 100 hospitals** (NEISS-AIP
stood at **78 in 2021, up from 56**). Every case carries a weight that is the inverse of its selection
probability, adjusted for hospital non-response and for annual changes in ED visit counts; CPSC flags an
estimate **unstable** when it is **<1,200**, when cases are **<20**, or when the **CV exceeds 33%**.

⇒ **Rung 3 publishes a sample of roughly a hundred hospitals. Rung 2 publishes individual reports as received.
The open tier sits almost entirely on rung 3.**

| Artefact | Repo | Licence (bytes · `sha256₁₂`) | ★ | Last push | Altitude | What it does |
|---|---|---|---|---|---|---|
| NEISS R data package | [hadley/neiss](https://github.com/hadley/neiss) | 🥇 **CC0** — declared `License: CC0` in `DESCRIPTION`; **no licence file** (clean 27-file tree) | **58** | 2019-02-27 | 2 | The canonical NEISS data package. **The most-starred artefact on the plane, and the API badge reads `none`.** |
| NEISS Shiny app | [juliasilge/neissapp](https://github.com/juliasilge/neissapp) | ⛔ **NONE** — absence proved by clean 5-file tree **and** no package metadata | **8** | 2023-11-28 | 2 | Shiny front end over the NEISS dataset. **8★ and legally unusable: no grant of any kind.** |
| ICD-10-CM injury matrix | [epinotes/injurymatrix](https://github.com/epinotes/injurymatrix) | 🥇 **MIT**, via the R two-file convention: `LICENSE` **45 B · `efe002ceef60`** (the string `YEAR: 2020`) **+** `LICENSE.md` **1093 B · `2cba67153e13`**; `DESCRIPTION` reads `License: MIT + file LICENSE` | 4 | 2022-07-25 | 2 | R package implementing the ICD-10-CM injury matrix — the coding layer any NEISS analysis needs. |
| e-bike / e-scooter national estimates | [subash28kumar/neiss-ai](https://github.com/subash28kumar/neiss-ai) | **MIT** (1068 B · `2a45e40b2033`; `pyproject.toml` `license = "MIT"`) | 0 | **2026-12-15** | 3 | National US e-bike and e-scooter injury estimates from ED data — **it consumes the survey weights, which is what makes it an estimate rather than a count. Pushed yesterday.** |
| Narrative surveillance study | [vantg-actuary/neiss-narrative-surveillance](https://github.com/vantg-actuary/neiss-narrative-surveillance) | **MIT** (1067 B · `ef96e5fe8276`) | 0 | 2026-12-10 | **3** | 🥇 **Code, a hazard reference set and analysis outputs for a named study** — research apparatus shipped with the code. |
| Fall-narrative topic modelling | [minliang327/Unsupervised-Topic-Modeling-of-Older-Adult-Fall-Narratives](https://github.com/minliang327/Unsupervised-Topic-Modeling-of-Older-Adult-Fall-Narratives) | **MIT** (1065 B · `87cddf622f00`) | 1 | 2025-11-01 | **3** | Unsupervised topic modelling of older-adult fall narratives, NEISS 2024. |
| Legal-intervention replication | [mak791/NEISS](https://github.com/mak791/NEISS) | ⛔ **NONE** (clean 4-file tree) | 1 | — | **3** | 🥇 **Explicitly a "replication package" for a NEISS legal-intervention injuries study — and it carries no licence, so the replication cannot be redistributed.** |
| NEISS dataset packaging | [lvalnegri/data-us_neiss](https://github.com/lvalnegri/data-us_neiss) | **MIT** (1069 B · `b76188bd3496`) | 0 | 2022-07-02 | 1 | Dataset packaging for NEISS. |
| LLM narrative classifier | [gmcirco/neiss-injury-classifier](https://github.com/gmcirco/neiss-injury-classifier) | ⛔ **NONE** (clean 11-file tree; `pyproject.toml` declares no licence) | 0 | 2026-04-07 | 2 | Uses LLMs to classify the medical narrative field. |
| BERT pedestrian classifier | [DevJGraham/neiss_pedestrian_accounts](https://github.com/DevJGraham/neiss_pedestrian_accounts) | ⛔ **NONE** (clean 124-file tree) | 0 | 2025-07-16 | 2 | BERT classification of pedestrian-related incidents in NEISS narratives. |
| Narrative coding | [rspraneethk2076/NEISS-2025-injury-narrative-coding](https://github.com/rspraneethk2076/NEISS-2025-injury-narrative-coding) | ⛔ **NONE** (tree is **1 file**) | 0 | 2026-11-04 | 1 | NEISS 2025 narrative coding. |
| Moon-phase analysis | [TLAbles/bodies-foreign-and-celestial](https://github.com/TLAbles/bodies-foreign-and-celestial) | ⛔ **NONE** (clean 4-file tree) | 2 | — | 3 | Whether lunar phase predicts foreign-body injuries. **A null-result hobby study is still analysis altitude.** |
| Syndromic definitions | [epinotes/syndromic](https://github.com/epinotes/syndromic) | ⛔ **NONE** (clean 26-file tree) | 4 | 2021-01-15 | 2 | Syndromic definitions for injury surveillance. |
| ⛔ **DO NOT IMPORT** | [sachindaluja/neiss-analyze](https://github.com/sachindaluja/neiss-analyze) | 🔴 **PROPRIETARY** — `LICENSE` is **447 B · `0ac1914c8933`** reading *"Copyright (c) 2026 Sachin Daluja. All Rights Reserved."* (API badge: `NOASSERTION`) | 0 | 2026-12-10 | 2 | A NEISS query/analysis web app. **The freshest-looking application on the plane is all-rights-reserved in a file named `LICENSE`.** |

### 🔴 Rung 2 in full — the entire open tier for the portal register, printed because it is three rows long

| Repo | Owner class (`Pattern 238`) | Licence | ★ | Push | What it is |
|---|---|---|---|---|---|
| [asalomon-cpsc/saferproducts](https://github.com/asalomon-cpsc/saferproducts) | 🥇 **STAKE = YES, RUN = YES** — 12 repos, **all** recall/product-safety infrastructure (`recalls-query-pwa`, `recall-app-azure`, `recalls-rss-widget`, `recalls-pwa-nf`, `background-worker`), handle ends `-cpsc` | ⛔ none | 0 | 2021-04-22 | 🔴🔴 **AN EMPTY REPOSITORY. `git ls-remote --symref` resolves NO ref and the tree lists ZERO files.** The register's own name, on the account closest to the agency, with nothing in it. |
| [mayankgoel214/hindsight-warehouse](https://github.com/mayankgoel214/hindsight-warehouse) | **STAKE = NO, RUN = YES** — generalist tool-maker: 17 repos spanning quantum experiments, ASL translation, a World Cup Monte Carlo and student marketplaces | ⛔ none (clean 50-file tree) | 0 | 2026-11-11 | dbt + Snowflake/DuckDB warehouse over **13k product-safety records** from CPSC, SaferProducts, Health Canada and the EU |
| [mayankgoel214/hindsight](https://github.com/mayankgoel214/hindsight) | same owner, same project | ⛔ none (clean 57-file tree) | 0 | — | *"Has this failed before?"* — search over 5,000+ product-safety records by failure mode |

⚠️ **Thickness reported both ways, because the two countings disagree and only the pair is honest: 3 ROWS,
2 DISTINCT PROJECTS, 1 OWNER WITH DOMAIN STAKE — and that owner's repository is empty.** Weight is **0★** on
every counting.

### 🔴 Token pathology: `NEISS` is 230 hits and a quarter of them are a BACTERIUM

`in:name` acts on `owner/repo`, so the census is reported by collision class over the top 30 by ★:

| Class | Rows of top 30 | Mechanism | Examples |
|---|---|---|---|
| **On-plane (US CPSC NEISS)** | **14** | — | `hadley/neiss`, `juliasilge/neissapp`, `mak791/NEISS`, `rcg798/NEISS`, `tonyabracadabra/NEISS-Data-Analysis` |
| 🥇 **`Neisseria` — a BACTERIAL GENUS** | **8 (26.7%)** | **TAXONOMIC PREFIX**: `Neiss` ⊂ `Neisseria`. **A collision class new to this fleet** | `CDCgov/neissflow` **10★ Apache-2.0** (gonorrhoeae genomics), `ntopaz/characterize_neisseria_capsule` 12★, `RespiratoryMicrobiome/Neisseria` 3★ GPL-3.0 |
| **Korean `NEIS`** (national education information system) | 3 | substring of a different acronym | `obtuse-triangle/neisScheduleToICS` 6★, `Aftermoon-dev/NEISSchoolParser` 2★ MIT |
| **`NEISSproject`** — a different NEISS entirely | 2 | 🔴 **OWNER-NAME collision**: a German research project sharing the acronym | `NEISSproject/tf2_neiss_nlp`, `NEISSproject/NEISSGeneral` |
| **`Neissa`** (one owner's product line) | 2 | adoptable-as-name | `Geompse/NeissaJavascript`, `Geompse/NeissaHomeScreen` |
| **`neissyanr`** | 1 | personal handle | `xyzuan/neissyanr_20th` |

🥇 **The agency's own 5-letter coinage is 47% pure, and the dominant contaminant is a genus of bacteria.**
⚠️ Quote the **on-plane fraction**, never the 230.

---

## Pass 56 — the downloadable-but-unprojectable adverse-event registers: four registers, identical publication regime, tiers differing 92× by WEIGHT

**Plane:** FDA **CAERS** (CFSAN Adverse Event Reporting System — foods, dietary supplements, cosmetics), with
FDA **FAERS** (drugs) as a within-regulator control, PMDA **JADER** (Japan) and EMA **EudraVigilance** as
regional arms, and pass 55's **NEISS** cited and **not re-measured**. Every row below was verified on
**2026-12-16**: existence through the `repo:` gate, licence by **reading the blob** (never the badge), default
ref by `git ls-remote --symref` before any licence probe.

🥇 **The headline is a refutation of this KB's own two most recent laws.** `R54-1` and `R55-1` both bet that
the open tier is governed by a property of the **publication regime** (what fraction is published; whether it
is projectable). **CAERS, FAERS and JADER are byte-for-byte identical on every clause of both laws** — bulk
quarterly case-level files, no sampling frame, no weights, same spontaneous-reporting architecture — **and
their tiers differ by up to 92×.** The regime explains almost none of the variance.

| Register | Regulator | Subject | Bulk case-level files | Frame · weights | Docs language | altitude · thickness · weight |
|---|---|---|---|---|---|---|
| **CAERS** | FDA (US) | **foods, dietary supplements, cosmetics — RETAIL assortment** | yes | none · none | EN | **3 · 13 · 4★** |
| **FAERS** | FDA (US) | drugs, therapeutic biologics | yes | none · none | EN | **3 · ~449 · 368★** |
| **JADER** | PMDA (JP) | drugs | yes | none · none | **JA** | **3 · 6 · 1★** |
| **EudraVigilance** | EMA (EU) | drugs | **no — browser automation and MANUAL extraction** | none · none | EN | **3 · 7 · 8★** |
| **NEISS** — pass 55, **CITED, NOT re-measured** | CPSC (US) | consumer products | yes | **yes · yes** | EN | 3 · ~5 · ~148★ |

🔴 **Altitude ties at 3 on all five rungs ⇒ per `P56` the altitude comparison is UNDECIDED, NOT EQUAL.** This
is the **third** consecutive pass in which the altitude scale saturated, and the triple is the only honest
reading. **Read the thickness and weight columns, never the altitude column alone.**

📌 **The two contrasts that carry the finding, each holding everything constant but one variable:**

- **FAERS vs CAERS — same agency, same statute family, same file format, same language. Only the SUBJECT
  differs.** Thickness **~449 vs 13** (≈ 35×), weight **368★ vs 4★** (**92×**). ⇒ **stakes, not regime.**
- **FAERS vs JADER — same subject (drugs), same regime, same unprojectability. Only the JURISDICTION and the
  DOCUMENTATION LANGUAGE differ.** Thickness **~449 vs 6** (≈ 75×). ⇒ **language reach, not regime.**

## The verified artefacts

| Artefact | Repo | Licence — **read as bytes** | ★ | Last push | Rung | What it is |
|---|---|---|---|---|---|---|
| faers (R) | [WangLabCSU/faers](https://github.com/WangLabCSU/faers) | **MIT**, declared in `DESCRIPTION` as `License: MIT + file LICENSE`; the `LICENSE` file is a **43 B stub** (`125a8a958e22`). API badge: `NOASSERTION` | 57 | 2026-11-12 | FAERS | R interface to the FAERS quarterly extracts. ⚠️ **Default ref is `devel`** |
| faersdbstats | [ltscomputingllc/faersdbstats](https://github.com/ltscomputingllc/faersdbstats) | **Apache-2.0** (11,358 B · `c6596eb7be85`), ref `master` | 54 | 2024-06-15 | FAERS | Generates safety-signal statistics from the raw dump. The most deployable thing on the plane |
| FAERS-data-toolkit | [Judenpech/FAERS-data-toolkit](https://github.com/Judenpech/FAERS-data-toolkit) | **MIT** (1,064 B · `9b67af44b880`), ref `master` | 41 | 2019-04-04 | FAERS | Download, preprocess, merge, standardise. The canonical ETL |
| openfda-faers | [neksa/openfda-faers](https://github.com/neksa/openfda-faers) | **MIT** (1,883 B · `0593cd84d83a`) — API badge `NOASSERTION`. 🔴 **Carries an explicit MedDRA carve-out, see below** | 20 | 2026-10-22 | FAERS | FAERS + openFDA pipeline with a dataset card |
| mlbernauer/FAERS | [mlbernauer/FAERS](https://github.com/mlbernauer/FAERS) | **no licence file** (5 names probed) | 17 | 2026-04-09 | FAERS | Download, process, analyse. Read for method, do **not** import |
| faers-data | [djm-35/faers-data](https://github.com/djm-35/faers-data) | **MIT** (1,074 B · `300661ae2dde`, in `LICENSE.md`), ref `master` | 14 | 2015-08-01 | FAERS | Data plus basic scrubbing |
| FAERS-NLP | [xingsixue123/FAERS-NLP](https://github.com/xingsixue123/FAERS-NLP) | **MIT** (1,067 B · `1efe52d62682`) | 4 | 2025-10-03 | FAERS | NLP filtering and retrieval over processed FAERS |
| **CAERS-Supplement-Signalling** | [hayden-farquhar/CAERS-Supplement-Signalling](https://github.com/hayden-farquhar/CAERS-Supplement-Signalling) | **MIT** (1,072 B · `b262f799f7c7`) | 1 | 2026-05-28 | **CAERS** | 🥇 **The only permissively-licensed CAERS artefact in existence.** Disproportionality analysis of dietary-supplement adverse events, shipped as a reproducibility repository |
| EMADB-Autopilot | [CTCycle/EMADB-Autopilot](https://github.com/CTCycle/EMADB-Autopilot) | **MIT** (1,070 B · `8c427dc93224`) | 6 | 2026-10-27 | **EMEA** | Drives a **browser** to pull adverse-reaction reports out of the EMA database |
| jader-seasonality-analysis | [htanaka1213/jader-seasonality-analysis](https://github.com/htanaka1213/jader-seasonality-analysis) | **MIT** | 0 | 2026-11-29 | **APAC** | Time-series seasonality analysis over JADER |
| Jader-mysql-docker | [haRimi-epi/Jader-mysql-docker](https://github.com/haRimi-epi/Jader-mysql-docker) | **no licence file** | 1 | 2022-03-21 | **APAC** | MySQL + Docker loader for JADER, self-described **UNOFFICIAL** |
| ⚠️ caers-public — **OFF-PLANE** | [USEPA/caers-public](https://github.com/USEPA/caers-public) | **MIT** (1,093 B · `69bb99985f14`) | 2 | 2025-08-12 | — | **EPA's Combined Air Emissions Reporting System.** Same acronym, different federal agency. **It is the top `CAERS` result by stars and it is not this plane** |

🔴 **The commercial finding of the pass, and it is a licence finding, not a data finding.**
`neksa/openfda-faers` publishes what every other row leaves implicit: the register is free, **the dictionary
that makes it queryable is not.** Its licence file grants MIT over the code, then states that FDA extracts are
US-federal public domain, derived tables are CC BY 4.0, RxNorm is public domain — **and that reaction terms are
MedDRA Preferred Terms owned by IFPMA and maintained by the MSSO, that "a licence granted here cannot and does
not extend to them", and that MedDRA subscriptions are free only for non-profit, non-commercial and academic
use.** 📌 **Every adverse-event register on this plane codes its reactions in MedDRA. A retailer productising
this inherits a commercial terminology licence that no badge, no SPDX field and no API response mentions. The
first week of such an engagement is legal triage, not engineering** — and the only reason this KB knows it is
that one maintainer wrote it down by hand.

---

## Pass 57 (2026-12-17) — the prescription-medicine serialisation plane: the KB owned the wire format for 56 passes and never once pointed it at the only retail channel where serialisation is compulsory

**Plane chosen by SCANNER, not by plausibility.** Following the fleet rule that reasoned choice is exhausted,
38 candidate retail planes were grepped before the first search. Measured in this repo at pass 57 start:
`DSCSA` **0 hits**, `falsified medicines` **0**, `EMVS` **0**, `VRS` **0**, `saleable return` **0**,
`pedigree` **0**, `dispenser` **0**, `serializ` **0**, `SNCM` **0**, `drug supply chain` **0**.
🥇 **And in the same repo, at the same moment: `EPCIS` 104 hits, `GTIN` 98, `traceability` 118, `GS1` 291.**
📌 **The KB already owned the wire format, the identifier and the event vocabulary, and had never applied them
to the one retail channel where package-level serialisation is a legal duty rather than a supply-chain nicety:
the pharmacy counter.** That is not a gap in coverage, it is a gap in *composition* — and it is the cheapest
kind to close, because every prerequisite was already verified in this file.

### The agents and tooling, all verified 2026-12-17

Existence re-checked via `search/repositories` with a `repo:owner/name` gate (**24/24 present**); licence read
from **actual bytes** on `raw.githubusercontent.com` across `main` and `master` with six filename spellings —
never from the API's `license` field, which is wrong twice on this plane in opposite directions.

| Agent / tool | Repo | Licence (bytes · normalised) | ★ / pushed | What it actually does |
|---|---|---|---|---|
| `epcisval` — EPCIS + DSCSA validator | [andrew-myers-collab/epcis-dscsa-validator](https://github.com/andrew-myers-collab/epcis-dscsa-validator) | **MIT** (1,069 B · `fe2a9817987f`/1,020) | 0★ · 2026-12-03 | Reads EPCIS 2.0 JSON/JSON-LD **and** EPCIS 1.2 XML; checks structure, identifier check digits, **event order** and **aggregation consistency**; `--profile dscsa` checks the fields public DSCSA guidance maps to EPCIS. **Python stdlib only, zero network calls.** Named error codes (`ORD001`, `AGG005`), exit codes 0/1/2, `--format json` |
| Same, Node port | [andrew-myers-collab/epcis-dscsa-validator-js](https://github.com/andrew-myers-collab/epcis-dscsa-validator-js) | **MIT** (1,069 B · `fe2a9817987f`/1,020) | 0★ · 2026-12-05 | JavaScript port of the above — **byte-identical LICENCE and identical normalised digest**, so the two can be adopted as one legal decision |
| DscsaBridge — receiving-side reconciler | [WorldsGreatestDetective/DscsaBridge](https://github.com/WorldsGreatestDetective/DscsaBridge) | **MIT** (1,063 B · `fe2a9817987f`/1,020) | 0★ · 2026-11-18 | .NET 10. Reads **true X12 EDI** (810 invoice, 856 ASN) with ISA/GS/ST envelope validation, **writes the 997 ack**, reads EPCIS 1.2, expands cases to packages, and **reconciles all three** — billed vs shipped vs serialised, lots, expiries, PO, totals. Quarantines packages with traceability problems, flags serials received twice. Aimed at public-health agencies, institutional and **correctional** pharmacies |
| Axis — EPCIS application SDK | [buildonaxis/axis](https://github.com/buildonaxis/axis) | **MIT** (1,061 B · `fe2a9817987f`/1,020) | 1★ · 2026-06-28 | TypeScript SDK (`@buildonaxis/core` on npm, 182 tests) for EPCIS documents, events, GS1 identifiers, inventory and **genealogy**. Deliberately the *application* layer, not another XML parser |
| pharma_datamatrix — pack parser | [PinchofLogic/pharma_datamatrix](https://github.com/PinchofLogic/pharma_datamatrix) | **MIT** (1,069 B · `fe2a9817987f`/1,020) | 4★ · 2022-02-22 | Parses a 2D scanner string to **GTIN, PPN, EXPIRY, SERIAL, BATCH and NHRN**. Handles **both** GS1 *and* **IFA PPN** (MACRO 06 and 05) with separate validators. On PyPI. 📌 PPN/NHRN are the German-scheme fields — this is an **EMEA-shaped** parser |
| Same, JavaScript | [PinchofLogic/JavaScript-pharmaDatamatrix](https://github.com/PinchofLogic/JavaScript-pharmaDatamatrix) | **MIT** (1,071 B · `fe2a9817987f`/1,020) | 0★ · 2023-11-29 | JS parser for the same EU pack barcode |
| 码上放心 outbound-XML tool | [calpeng132/codesafe-xml-tool](https://github.com/calpeng132/codesafe-xml-tool) | **MIT** (1,087 B · `fe2a9817987f`/1,020) | 1★ · 2026-12-07 | GUI to generate/modify/replace/extract outbound XML for China's **码上放心** drug-traceability platform — explicitly *"the manual fallback for when the barcode gun fails"*. Single-file source, fully offline. Reproduces the scanner's output item by item: **UTF-8 with BOM, CRLF, attribute order, no trailing newline.** Loudly rejects bad codes (non-20-digit, scientific notation, Excel-mangled numerics) **by line number**. States it has no affiliation with the NMPA or Alibaba Health |
| evidencetrace — drug-info agent | [v0lcanofish/evidencetrace](https://github.com/v0lcanofish/evidencetrace) | **Apache-2.0** (11,358 B · whole `ddacef491153`/8,641 · **operative `7b2ba0abe66a`/7,694**) | 1★ · 2026-09-20 | Drug-information agent over a DailyMed corpus where **every claim in the report is mechanically traceable to a real evidence block**; control flow is handed to a policy. The citation-integrity design is the transferable part |
| Export packaging-compliance skill | [dungnotnull/export-pharma-packaging-compliance-agent-skill](https://github.com/dungnotnull/export-pharma-packaging-compliance-agent-skill) | **MIT** (1,077 B · `fe2a9817987f`/1,020) | 5★ · 2026-07-30 | Multi-agent skill for pharmaceutical **export packaging** compliance. **The highest-starred genuinely on-plane repo in the entire census — at five stars** |
| ColdChain-Sentinel | [AdwanHu/ColdChain-Sentinel-](https://github.com/AdwanHu/ColdChain-Sentinel-) | **MIT** (1,057 B · `fe2a9817987f`/1,020) | 0★ · 2026-07-29 | Refrigerated-medicine monitoring for community clinics, **pharmacies** and labs; targets manual meter-reading, unattended nights, data loss on network drop, and non-auditable exception records |
| Exception-Copilot | [arjuns091207/Exception-Copilot](https://github.com/arjuns091207/Exception-Copilot) | 🔴 **NO LICENCE FILE** (main+master, 6 spellings) | 0★ · 2026-12-08 | AI serialisation **exception management**. Pushed nine days ago and squarely on the plane's real pain point — and **not adoptable**, because no licence means all rights reserved |
| GS1 pharma parser (MENA) | [NBrain-Studio/nbrain-gs1-pharma-supply-mena](https://github.com/NBrain-Studio/nbrain-gs1-pharma-supply-mena) | 🔴 **"MIT License" IN NAME ONLY — 115 B, see below** | 0★ · 2026-12-06 | GS1 DataMatrix parser (AI 01/17/10/21/00/414), Modulo-10 check digits, EPCIS. **Do not adopt on the strength of the word MIT** |

**Ten permissively licensed, byte-verified assets on a plane this KB scored as empty an hour ago.** 📌 **Nine of
the twelve rows are MIT and every one of the nine normalises to the same 1,020 B — so the licensing decision for
almost this whole plane is a single decision, taken once.**

### 🥇🥇🥇 A FOURTH LICENCE STATE, AND THE FIRST ONE THIS KB'S OWN INSTRUMENT CAUGHT RED-HANDED

The fleet's taxonomy had three states: **file present**, **file absent**, and (healthcare pass 44) **declared only
in prose, with non-OSI riders**. This plane produced a fourth, and it is the most dangerous because it reads as the
safest.

[`NBrain-Studio/nbrain-gs1-pharma-supply-mena`](https://github.com/NBrain-Studio/nbrain-gs1-pharma-supply-mena)
ships `main/LICENSE`. The file is **115 bytes**. In full, it is:

```
MIT License

Copyright (c) 2026 Eng. Nadeem Mohamed Badr Eldin & NBrain (https://nbra.in | https://nadeembadr.com)
```

🔴 **`grep -ic "permission is hereby granted"` → 0. `grep -ic "without warranty"` → 0.** There is no grant, no
sublicence right, no warranty disclaimer — **none of MIT's operative text exists.** A licence that grants nothing
is not a permissive licence; the default of all-rights-reserved stands.

📌 **Three instruments, three different answers, and only one of them is right:**

| Instrument | Reads it as | Correct? |
|---|---|---|
| GitHub API `license.spdx_id` | `NOASSERTION` | ✅ **Right, and this is the one pass 56 and earlier taught us to distrust** |
| A human (or a scraper) reading line 1 | "MIT" | ❌ Wrong, and this is the failure the row above would have caused |
| This KB's byte/digest gate | **99 whitespace-stripped bytes against a 1,020 B anchor; normalised digest `e3b0c44298fc`** | ✅ **Right, mechanically** |

🥇 **`e3b0c44298fc` is the SHA-256 prefix of the EMPTY STRING.** Strip the title line and the copyright line — the
two things the normaliser is built to strip — and **nothing whatsoever remains**. The gate did not merely flag the
file as unusual; it reported that the file's operative content is empty, which is exactly the legal truth.
📌 **This is the first time in this KB that the licence instrument caught a live mislabel instead of confirming a
canonical file, and it inverts healthcare pass 44's case:** there, prose said GPL and the truth was worse than
either reading; here, the *file* says MIT and the truth is that there is no licence at all. **Any normalised
licence digest equal to `e3b0c44298fc` is a licence file with zero terms — a reusable gate for the whole fleet.**

⚠️ **Scope of the claim, stated honestly:** this is one repository. It is published as a *state* that exists, not
as a frequency. One instance does not make a rate, and no rate is claimed.

**Noise series #215.**

---

## Pass 58 (2026-12-17) — the agentic-commerce protocol layer is ENTIRELY permissive, and the plane named after a pricing crime has no licensed code at all

**Noise series #296.** Plane: **retail price-gouging / emergency-pricing statutes**, nominated by pass 57 and
**re-grepped before being believed** (standing obligation #3). Re-grep result in `compose/predictions_pass58.md` §1:
the nomination survives, because the single `price gouging` hit in this repository is pass 57's own nomination
sentence — **metatext, not census**.

### 🥇 The finding a studio can actually sell: three competing agentic-commerce protocols, all three Apache-2.0

Every protocol contending to be the checkout layer between a shopping agent and a merchant is **permissively
licensed**. There is no proprietary-standard tax to pay at this layer, in any region, by anyone.

| Agent / spec | Repo | Licence | ★ | Last push | What it actually is |
|---|---|---|---|---|---|
| Universal Commerce Protocol (UCP) | https://github.com/Universal-Commerce-Protocol/ucp | Apache-2.0 | 3558 | 2026-12-17 | Catalog-search, cart and checkout spec; co-developed by Google with Shopify, Etsy, Wayfair, Target and Walmart |
| Agent Payments Protocol (AP2) | https://github.com/google-agentic-commerce/AP2 | Apache-2.0 | 3301 | 2026-06-17 | Google's payment-authorisation layer; signed "mandates" record what the shopper actually authorised |
| Agentic Commerce Protocol (ACP) | https://github.com/agentic-commerce-protocol/agentic-commerce-protocol | Apache-2.0 | 1617 | 2026-07-18 | Stripe + OpenAI interaction model for agent↔business checkout |
| Anthropic commerce agents | https://github.com/anthropics/commerce-agents | Apache-2.0 | 3602 | 2026-12-11 | Reference blueprint for building shopping and merchant agents |
| UCP shopping skill (Shopify) | https://github.com/Shopify/ucp-cli | MIT | 84 | 2026-11-09 | A shopping skill for AI agents, powered by UCP — the merchant-side reference client |
| Trusted Agentic Commerce Protocol | https://github.com/forter/trusted-agentic-commerce-protocol | MIT | 180 | 2026-12-02 | Authentication + data-encryption protocol for agent-to-merchant traffic |
| Trusted Agent Protocol | https://github.com/visa/trusted-agent-protocol | NOASSERTION | 228 | 2025-10-28 | Visa's agent-trust standard — **licence NOT verified by bytes this pass; treat as unknown, not as open** |

📌 **Why this is the headline and not a list.** On every plane this KB has censused, the expensive question is
*"what will the client be forced to license?"*. Here the answer at the protocol layer is **nothing** — but the
three specs **do not agree with each other**, and two of them come from the same vendor (Google ships both AP2
and UCP). 🔴 **The risk on this plane is NOT licensing, it is STANDARDS WHIPSAW**, and that is a different
engagement shape: the deliverable is an adapter boundary, not a protocol bet.

⚠️ **Attribution conflict published, not averaged** (standing obligation #7): secondary sources disagree on who
authored ACP — some say Stripe + OpenAI, Stripe's own documentation is reported as saying Stripe, OpenAI **and
Meta**. The repository exists and is Apache-2.0; the authorship list is **secondary-sourced and in dispute**.

### Retail-specific agents, existence-gated this pass

| Agent | Repo | Licence | ★ | Last push | Description |
|---|---|---|---|---|---|
| NVIDIA Retail Shopping Assistant | https://github.com/NVIDIA-AI-Blueprints/retail-shopping-assistant | Apache-2.0 | 113 | 2026-12-11 | AI blueprint for an in-store/online shopping assistant |
| NVIDIA Retail Agentic Commerce | https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce | Apache-2.0 | 93 | 2026-12-16 | Reference implementation of ACP on NVIDIA's stack |
| eCommerce Skills | https://github.com/nexscope-ai/eCommerce-Skills | MIT | 1722 | 2026-12-04 | Agent skills for product research and marketing |
| Agentic Retail Foundations | https://github.com/gradient-divergence/agentic-retail-foundations | MIT | 27 | 2026-10-27 | Companion code for *Foundations of Agentic AI for Retail* |
| Open Agents Builder | https://github.com/CatchTheTornado/open-agents-builder | MIT | 182 | 2025-12-08 | Builder UI for commerce-facing agents |
| AI Cross-Border E-commerce Agent Toolkit | https://github.com/heqiangdiao-wq/AI-Cross-Border-Ecommerce-Agent-Toolkit | MIT | 1630 | 2026-10-18 | 跨境电商 — seven reusable agent workflows for cross-border retail ops (APAC-authored) |
| Spring AI cross-border customer service | https://github.com/RyanCoreAI/spring-ai-crossborder-customer-service | MIT | 35 | 2026-11-14 | Multilingual customer-service agent platform |

**Seven retail agents and seven protocol/blueprint assets, all existence-gated via `search/repositories`
`repo:owner/name` this pass.** All licences in the two tables above are from the GitHub API **except** where this
pass read the bytes (see `repos/foundations.md` §58); `visa/trusted-agent-protocol` is flagged precisely because
its API value is `NOASSERTION` and this pass did **not** read it.

### 🔴 The on-plane census: seven repositories, zero stars, zero licences

`price gouging in:name` → **7 repositories. Every one has 0★. Every one has no licence file.**

| Repo | Licence | ★ | Last push | Note |
|---|---|---|---|---|
| https://github.com/AsmiBasnet/Price-Gouging-Fraud-Detection-Project | none | 0 | 2026-05-22 | Self-described "comprehensive, legally-grounded implementation" — the most substantial on-plane artefact, and **unusable**: no `LICENSE` on `main`, `master` or `develop` under six filenames |
| https://github.com/laurenchenarides/price_gouging | none | 0 | 2026-11-06 | Most recently pushed on-plane repo; no description, no licence |
| https://github.com/tavishk/price-gouging | none | 0 | 2020-04-11 | MATLAB simulation of a price-gouging scenario |
| https://github.com/zrosen3/Price-Gouging-Senior-Thesis | none | 0 | 2022-05-21 | Senior thesis on the effect of price-gouging laws |
| https://github.com/adixit509/Real-Estate-Price-Gouging-Check | none | 0 | 2023-09-02 | Real-estate gouging check |
| https://github.com/MallikarjunReddy1818/2025_Spring_LA_PriceGouging_Analysis2 | none | 0 | 2025-05-05 | Coursework analysis |
| https://github.com/Rohithvarma653/2025_Spring_LA_Price_Gouging_Analysis | none | 0 | 2025-05-05 | Coursework analysis, same cohort as the row above |

📌 **The one on-plane asset that IS incorporable is not in that table, because it is not named after the plane:**
**https://github.com/ehutt/rent-radar** — **MIT**, **3★**, last push 2025-01-28, *"a tool to detect and report
landlord price gouging"*. Its `LICENSE` was read as bytes this pass: **canonical MIT, `fe2a9817987f` / 1,020 B**.
🔴 **It is also two years stale.** The honest sentence for a proposal is: *the only licensed code on this plane is
one 3★ repository that nobody has touched since January 2025.*

## Pass 59 (2026-12-17) — the pledge plane: the agent layer is ZERO, and its single claimant is a git tutorial

**Plane:** pledge & possession retail credit — pawnbroking, rent-to-own / hire purchase, layaway. Chosen by a
66-token scanner after the inherited nomination failed (see `intel/trends.md`, pass 59). Censused in English,
Spanish, Portuguese and, by accident, Khmer and Russian.

### 🥇🥇 The finding that defines the plane's agent layer: it does not exist, and the one repository that says
### otherwise was READ, not counted

`Adzy73/PawnBroker` is the only repository in a 177-repo census whose description claims an agent:
*"Training an Agent in all things pawnbroking"* (0★, no licence, 6 KB, pushed 2025-12-26). **Its `README.md` is a
generic contribution guide** — *"Quick collaboration guide for contributors"*, followed by `git config`,
`git checkout -b`, `git add`, `git commit`. **There is no agent, no prompt, no model, no tool definition, no
evaluation. The entire content is instructions on how to use git.**

📌 **This is the fleet's read-before-you-count law paying for itself on its first application of the pass.**
Counted, this plane has one pawnbroking agent. Read, it has **zero**, and the claimant is 6 KB of branch-naming
advice. A census that reported "1 agent" would have been literally true and completely wrong.

| What was looked for | Query | Result | Read? |
|---|---|---|---|
| A pawnbroking agent | `pawnbroker in:name` → 42 repos, all 30 top rows read | **0 agents** | ✅ all 30 |
| A pledge-valuation agent | `empeno in:name` → 85 repos | **0 agents**; `John-Hdz/Empeno-Oro` digitises gold *quotation, valuation and tracking* but is a web app, not an agent | ✅ |
| An agent on the layaway arm | `layaway in:name` → 73 repos | **0 agents** | ✅ |
| An agent on the hire-purchase arm | `hire purchase in:name` → 59 repos | **0 agents** | ✅ |

### The nearest real thing, and it is adjacent rather than on-plane

| Asset | Repo | Licence (bytes read) | ★ | What it actually is |
|---|---|---|---|---|
| Pawn-lending analytics, end-to-end | [iralgom/noventra-analytics](https://github.com/iralgom/noventra-analytics) | MIT — raw **1064 B**, normalised **`fe2a9817987f` / 1020 B** | 0 | Analytics pipeline for a **synthetic** pawn-lending institution. Pushed 2026-12-16 — the most recently active permissive asset touching the plane. The data is fabricated, so it is a *harness*, not a dataset |
| Real-world pledge marketplace | [LEV-Shop/LEV-Pawn-Shop](https://github.com/LEV-Shop/LEV-Pawn-Shop) | Apache-2.0 — raw **11357 B** | 2 | Web + native iOS monorepo for pawning and trading. 🥇 **Its README's first line is *"that actually moves items in real life"*** — the one serious real-world app on the plane opens by distinguishing itself from the video games that outrank it |
| Pawn shop of record, highest-starred real one | [jacksonpf1/pawn-shop-app](https://github.com/jacksonpf1/pawn-shop-app) | **NONE** | 16 | Full-stack CRUD over pawns, jewellery purchases and money loans. **The entire real trade's star leader, and it grants no rights at all** |
| ERPNext pledge module | [gpRabie/pawnshop_management](https://github.com/gpRabie/pawnshop_management) | **`License: MIT` — 12 bytes, NO GRANT** (see `repos/foundations.md`) | 2 | The only vertical-platform module on the plane. Treat as **unlicensed** |

⚠️ **Every row above was existence-gated with `repo:owner/name` after writing: 4/4 PRESENT.** Licence bytes were
fetched from `raw.githubusercontent.com` with `%{http_code}` and normalised with this KB's own committed
`compose/pass57_mitnorm.py` — **the code, not a reimplementation of its description.**

### 🔴 What this means for an engagement, stated as the one billable sentence

**There is no agent to customise on this plane and no licensed real-world codebase to fork; the agent layer is
greenfield and the compliance surface is the deliverable.** A studio pitching pawnbroking or rent-to-own is not
composing existing agents — it is building the first one, on top of either ERPNext (GPL-3.0) or `LEV-Pawn-Shop`
(Apache-2.0), against a police or consumer-registry integration that **no open code anywhere implements**
(`59-P12`, scored HIT in `compose/predictions_pass59.md`).

## Added 2026-12-18 (pass 60) — the mystery-shopping plane: the trade's defining instrument EXISTS, has zero stars, and was last touched in 2017

**Noise series #216.** Plane: **mystery shopping / retail audit & compliance measurement** — the commissioned
observer, the questionnaire, the scoring instrument, the fieldwork marketplace. Nominated by pass 59 §4 with the
TRIPLE PROBE and **re-verified here before any search**: `mystery shop` 0, `mystery shopper` 0, `secret shopper`
0, `retail audit` 0, `field marketing` 0, `merchandising audit` 0, `MSPA` 0, `store visit` 0, `on-shelf
availability` 0, `comprador misterioso` 0, `cliente misterioso` 0 — **eleven true zeros across three languages.**
🔴 **Scoped to the HUMAN-VISIT arm only: `planogram` is already 23 hits / 6 files, so the shelf-computer-vision
arm was censused around pass 17 and is NOT re-censused here.**

🥇🥇🥇 **THE HEADLINE REFUTES THIS PASS'S OWN PREDICTION, AND THE ARTEFACT IS NINE YEARS OLD.** `60-P8` was sealed
before the first search: *"ZERO repositories will implement the SCORING INSTRUMENT that defines the trade — a
weighted, versioned questionnaire whose answers are auditable evidence."* **It exists.**

[nixxa/SecretShopper](https://github.com/nixxa/SecretShopper) — **MIT**, **0★**, pushed **2017-07-31**,
86 files, default branch `master`. README: *"Secret shopper quiz and report builder."* Cloned and read (never
executed). It carries:

| Artefact in the repo | What it is |
|---|---|
| `frontui/templates/checklist.html`, `checklist_edit.html`, `checklist_addfiles.html` | the questionnaire itself — render, **edit**, and **attach evidence files** |
| `frontui/templates/mobile/checklist.html` | **a separate mobile questionnaire view** — the shopper fills it in the field |
| `frontui/app_data/valar_report_tmpl_20161001.xlsx` … `_20170101` `_20170401` `_20170501` `_20170601` `_20170701` | 🥇 **SIX DATED TEMPLATE REVISIONS plus an undated base — the scoring instrument VERSIONED BY EFFECTIVE DATE IN THE FILENAME** |
| `tests/test_report_excel.py`, `tests/test_annual_report.py` | the scoring output is **under test** |

📌 **The versioning convention is the finding, not the file count.** A mystery-shopping programme cannot compare
this quarter's score to last quarter's unless it knows which instrument produced each — so the questionnaire must
be versioned by the date it took effect. **This repository solves that by putting the effective date in the
filename**, which is the same mechanism as this KB's own calendar-token contamination (pass 59 §1.2): a date in a
name, doing real work. 🔴 **And it is invisible to every sourcing method a studio would actually use.** 0 stars,
no push in **nine years**, and it ranks below a Solana gift-box shop on the star-sorted page.

🔴 **`59-P5` REPLICATES AT FULL STRENGTH, ONE PASS LATER AND ON A DIFFERENT PLANE: a star floor of ≥1 excludes
the only open implementation of this trade's defining artefact that exists on GitHub.** Pass 59 found a ≥2★ floor
excluded every MIT asset worth having on the pledge plane. Here a floor of **one single star** excludes the
headline. **Two planes, two passes: on this KB's evidence the star floor is not a quality filter, it is a
systematic exclusion of exactly the assets a studio is looking for.**

### The agent layer — and the trade's own name has been TAKEN by the AI industry

**`60-P12` HIT, and it is the reason this plane reads virgin in a KB that has censused 59 planes.** Of the
licensed repositories named `mystery shopper`, **the majority are not about retail at all** — the phrase has been
adopted in 2026 as the standard metaphor for *an AI agent that walks your website pretending to be a customer*:

| Agent | Repo | Licence | ★ | Pushed | What it actually is |
|---|---|---|---|---|---|
| skill-mystery-shopper | [We-Build-For-Good/skill-mystery-shopper](https://github.com/We-Build-For-Good/skill-mystery-shopper) | **MIT** (1020 B norm) | 1 | 2026-10-20 | *"undercover site tester: an AI walks through your product as a first-time user"* — **UX testing, not retail** |
| Mystery Shopper (Hermes skill) | [sharbelxyz/mystery-shopper](https://github.com/sharbelxyz/mystery-shopper) | **MIT** (1020 B norm) | 2 | 2026-05-31 | 🔴 *"autonomous surprise-gift skill"* — **buys you a real Amazon gift. Not an audit instrument in any sense** |
| mystery-ai-shopper | [mitko-z/mystery-ai-shopper](https://github.com/mitko-z/mystery-ai-shopper) | NONE | 0 | 2026-11-27 | *"testing how good your ai agent is at using the tools you set up"* — **an agent benchmark** |
| hull-web-journey-mystery-shopper | [lkberry137-code/hull-web-journey-mystery-shopper](https://github.com/lkberry137-code/hull-web-journey-mystery-shopper) | NONE | 0 | 2026-12-14 | University of Hull web journey tester — **React UI + Playwright dual-mode engine**. EMEA, and again the web sense |
| MysteryShopper (mock UI) | [clementmk/MysteryShopper](https://github.com/clementmk/MysteryShopper) | NONE | 0 | 2026-02-08 | *"mock user interface to let AI test the functionality and usability"* |

📌 **So the plane's own label now has two referents, and the newer one is winning the licensed tier.** A studio
searching `mystery shopper` in 2026 is served website-testing agents, and the retail-observation sense — the one
worth $2.3–2.8 bn a year — surfaces only under `secret shopper`, `覆面調査`, or not at all.

### The genuinely on-plane agents, all existence-gated PRESENT, all licences read from bytes

| Agent | Repo | Licence | ★ | Pushed | Role on the plane |
|---|---|---|---|---|---|
| Regulatory Mystery Shopper Toolkit | [mhsu2112/reg-mystery-shopper](https://github.com/mhsu2112/reg-mystery-shopper) | ⚠️ **Apache-2.0 BY POINTER ONLY — see below** | 1 | 2026-02-11 | 🥇 **The supervisory sense, and the only code aligned to FCA SUP 2.4.** `agent/journey_templates.py`, `agent/browser_runner.py`, `agent/evidence_capture.py`, `agent/sandbox_controls.py`, `reporting/hash_signing.py`, `reporting/evidence_packager.py`, `risk/rule_engine.py`, `risk/ml_classifier.py`, `risk/explainability.py`. **Tamper-evident evidence packaging + hash signing is the audit spine this plane needs** |
| onmitsu-agent (隠密) | [yama3133/onmitsu-agent](https://github.com/yama3133/onmitsu-agent) | **MIT** (1020 B norm) | 0 | 2026-07-12 | 🥇 *"AI 覆面調査員エージェント"* for **Japan's Digital Agency 「源内」** programme (AgentCore Runtime + Strands Agents). **A government-adjacent AI mystery shopper, and NO ENGLISH QUERY RETURNS IT** |
| 1999 mystery shopper | [andy939/1999-mystery-shopper](https://github.com/andy939/1999-mystery-shopper) | 🔴 NONE | 0 | **2026-12-17** | **Taipei City 1999 hotline call-quality audit (臺北市 1999 話務品質稽核): 秘密客 test-script generator**, mobile/desktop/offline script packs. Pushed the day before this pass. A **municipal** audit programme |
| imakuite-inspector | [kambanoro2685-dot/imakuite-inspector](https://github.com/kambanoro2685-dot/imakuite-inspector) | 🔴 NONE | 0 | 2026-10-31 | 覆面調査官型 dining-experience matching prototype — the **shopper-recruitment** side, in Japanese |
| ivoo-mystery-shopper | [moisoforever-ai/ivoo-mystery-shopper-](https://github.com/moisoforever-ai/ivoo-mystery-shopper-) | 🔴 NONE | 0 | 2026-12-01 | *"Aplicación de auditoría Mystery Shopper con IA Gemini"* — **the LATAM/Spanish arm, and it is unlicensed** |
| Mystery_Shopper_ProDrivers | [YangoVenezuela/Mystery_Shopper_ProDrivers](https://github.com/YangoVenezuela/Mystery_Shopper_ProDrivers) | 🔴 NONE | 0 | 2026-12-15 | **Venezuela** — Yango ride-hailing driver audit. Mystery shopping applied to a **gig platform's own supply** |
| infection-audit-image-review | [nexorin9/infection-audit-image-review](https://github.com/nexorin9/infection-audit-image-review) | **MIT** | 0 | 2026-12-12 | 🥇 **The transferable instrument, found in healthcare not retail**: drag an *undercover visit's* (暗访) photos + checklist into a window, get **per-line compliance verdicts with evidence frames**, and be told which rows were ticked compliant while the image says otherwise |
| MysteryShopping | [PlugaruT/MysteryShopping](https://github.com/PlugaruT/MysteryShopping) | 🔴 NONE | 0 | 2018-09-26 | The star-sorted leader of `mystery shopping in:name`. Real trade, **no grant whatsoever** |
| SecretShopper (agency) | [MysteryBee/SecretShopper](https://github.com/MysteryBee/SecretShopper) | 🔴 NONE | 0 | 2024-11-15 | *"individual professional mystery shopping audit for companies"* — a real agency, no licence |

### 🔴 A SIXTH LICENCE STATE, AND IT DEFEATS PASS 59'S OWN PROPOSED FIX BY CLEARING IT

`mhsu2112/reg-mystery-shopper`'s API field reads `NOASSERTION`. Its `LICENSE` at `main` is **805 bytes,
`sha256 cfe19ff9326f`**, and opens `Apache License / Version 2.0, January 2004`. **Read in full, it is the
APPENDIX BOILERPLATE** — the notice Apache instructs you to paste into each *source file header* — **pasted into
`LICENSE` as though it were the licence.** Clause probe:

| Operative clause of real Apache-2.0 | Present? |
|---|---|
| `Grant of Copyright License` | 🔴 **ABSENT** |
| `Grant of Patent License` | 🔴 **ABSENT** |
| `Redistribution` | 🔴 **ABSENT** |
| `perpetual` / `irrevocable` | 🔴 **ABSENT** |
| `END OF TERMS AND CONDITIONS` | 🔴 **ABSENT** |
| `TERMS AND CONDITIONS FOR USE, REPRODUCTION, AND DISTRIBUTION` | ⚠️ **the HEADING is present with NO TERMS BENEATH IT** |

📌 **It is a POINTER to a licence, not a licence** — *"You may obtain a copy of the License at
http://www.apache.org/licenses/LICENSE-2.0"* plus the AS-IS disclaimer. Distinct from pass 59's 12-byte
`License: MIT` (**a NAME**): this one does identify the text and incorporate it by reference, and most counsel
would call that effective. **It is still a sixth state, and the studio question is settled by reading, not by the
field.**

🔴 **AND IT BREAKS PASS 59'S PROPOSED REPAIR, ONE PASS AFTER IT WAS PROPOSED.** Pass 59 published, with the
defect, a **LENGTH FLOOR**: *"no OSI licence normalises under ~400 B, so length alone catches an unexecuted grant
that no digest will."* **805 B clears a 400 B floor while granting nothing in its own bytes.** No single
threshold can catch both a 12-byte name and an 805-byte pointer, because the quantity that varies is not length.

🥇 **The replacement, measured on 7 files this pass and sealed as `grant_clause_gate_v1`: test for the OPERATIVE
GRANT CLAUSE BY NAME** — `Permission is hereby granted, free of charge` (MIT family) or
`Grant of Copyright License` (Apache). Run over this pass's licence corpus it separates the population cleanly
where length cannot:

| File | Grant clause | Verdict |
|---|---|---|
| `nixxa/SecretShopper` LICENSE | PRESENT (MIT) | REAL GRANT |
| `sharbelxyz/mystery-shopper` LICENSE | PRESENT (MIT) | REAL GRANT |
| `We-Build-For-Good/skill-mystery-shopper` LICENSE | PRESENT (MIT) | REAL GRANT |
| `surveyjs/survey-library` LICENSE | PRESENT (MIT) | REAL GRANT |
| `yama3133/onmitsu-agent` LICENSE | PRESENT (MIT) | REAL GRANT |
| `getodk/collect` + `getodk/central` LICENSE.md | PRESENT (Apache) | REAL GRANT |
| **`mhsu2112/reg-mystery-shopper` LICENSE** | 🔴 **ABSENT** | 🔴 **NO OPERATIVE GRANT IN ITS OWN BYTES** |

**`60-P1` ✅ HIT, by running the COMMITTED instrument** (`compose/pass57_mitnorm.py`), not a reimplementation:
**5 of 5 MIT files on this plane → `fe2a9817987f` / 1020 B.** 🥇 **One of them, `skill-mystery-shopper`, has a
RAW size of 1095 B — outside pass 57's raw range of 1057–1087 B — and still normalises to 1020.** The normaliser
absorbed a raw outlier, which is a stronger result than another in-range instance. **Fleet tally on the LENGTH:
57 files, 3 industries, 8 planes, one length.**

## Pass 61 (2026-12-19) — retail site selection: the agent layer exists, it is eight months old, and its best-licensed member is called unlicensed by the API

Plane: **retail site selection / trade-area & catchment analysis**. Nominated by pass 60 at 13-of-14 TRUE ZERO and
**re-measured here at 14 of 14 cells in agreement** (`compose/predictions_pass61.md` §1.1) — the first inherited
nomination in this KB to be independently reproduced rather than corrected.

🔴 **Read the layer before reading the stars.** Per `3047-R2` the star range is reported PER LAYER and never as
one plane figure. On this plane the layers are five and they span **0 to 56,570**:

| Layer | What it does | N | Star range |
|---|---|---|---|
| Agent | scores candidate sites, end to end | 6 | **0 – 4** |
| Application | one study, one city, one chain | 8 | **1 – 39** |
| Model | Huff / Reilly / FCA gravity maths | 6 | **1 – 12** |
| Substrate | isochrones & routing | 5 | **13 – 351** |
| Platform | GIS, spatial DB, geocoder | 16 | **1,211 – 56,570** |

📌 **A studio that quotes "the retail site-selection ecosystem has repos up to 56,570 stars" is quoting QGIS. The
layer that actually does retail reasoning tops out at 39.**

### The agent layer — all six, existence-gated PRESENT, licences read from BYTES

| Agent | Repo | Licence (BYTES) | ★ | Pushed | What it actually is |
|---|---|---|---|---|---|
| Retail Location Intelligence skill | https://github.com/dungnotnull/retail-location-intelligence-agent-skill | 🥇 **MIT** — API says `NOASSERTION`, see below | 4 | 2026-07-02 | Agent skill scoring candidate sites with **Huff gravity models** + demographics + trade-area analysis. The most complete agent on the plane |
| SiteScanner-AI | https://github.com/aniket-work/SiteScanner-AI | 🔴 **NONE** — no licence file at 8 filenames | 4 | 2026-03-22 | "Autonomous engine for retail site selection using geospatial AI and spatial clustering" |
| retailiq | https://github.com/Harshith69/retailiq-location-intelligence | **MIT** (1,080 B raw) | 1 | 2026-11-01 | Site selection + demand forecasting + competitor analysis |
| AI-Based Retail Location Intelligence | https://github.com/ammy194/AI-Based-Retail-Location-Intelligence | **MIT** (1,065 B raw) | 1 | 2026-06-09 | XGBoost dashboard for store-location analysis and demand prediction |
| retail-location-intelligence | https://github.com/raul-padua/retail-location-intelligence | 🔴 **NONE** | 0 | 2026-11-09 | "Evidence-bound agentic retail site-selection prototype" on a third-party Atlas API |
| Retail-Location-Intelligence | https://github.com/mateuszmroz-data/Retail-Location-Intelligence | 🔴 **NONE** | 0 | 2026-11-06 | Monte-Carlo location scoring and segmentation on **synthetic** sales data |

🥇 **Every one of the six was pushed in 2026. The oldest is from March.** This is not a mature layer being
surveyed; it is a layer that came into existence this year. 🔴 **And half of it carries no grant at all**, so of
the six agents a studio may build on **three**.

### 🥇🥇 THE FINDING OF THE PASS — A BIBLIOGRAPHY DEFEATED THE LICENCE DETECTOR

`dungnotnull/retail-location-intelligence-agent-skill` returns **`NOASSERTION`** from `license.spdx_id`. Its
`LICENSE` file is **1,725 B**. Read from the bytes, **its first 19 lines are the verbatim, unmodified MIT
licence.** What follows them is this:

```
---
## Framework Citations
This software implements and references established location science frameworks:
- Huff, D. L. (1964). "Defining and Estimating a Trading Area." Journal of Marketing, 28(3), 34-38.
- Reilly, W. J. (1931). The Law of Retail Gravitation. New York: Knickerbocker Press.
- Christaller, W. (1933). Die zentralen Orte in Süddeutschland. Jena: Gustav Fischer.
- Applebaum, W. (1966). "Methods for Determining Trade Areas." Journal of Marketing Research, 3(1), 74-84.
These frameworks are in the public domain as academic works.
```

📌 **The repo is MIT. The API says it has no licence. The cause is an ACADEMIC BIBLIOGRAPHY appended to the
licence file.** Run through the committed normaliser (`compose/pass57_mitnorm.py`) it returns
`51eed266be24 / 1632` against canonical MIT's `fe2a9817987f / 1020` — **612 characters of citations**, and the
instrument flagged it `UNRECOGNISED - read it by hand` rather than mis-classifying it. **The instrument worked.**

🥇 **And the appendage is itself the plane's best intelligence.** The author felt obliged to cite **1931, 1933,
1964 and 1966** inside a licence file. 📌 **This plane's practitioners experience their method as ACADEMIC IP,
not as software** — which is why the model layer tops out at 12 stars while the substrate reaches 351: the maths
is taught, not shipped.

### 61-P1 ✅ CONFIRMED AT FULL STRENGTH — 11 of 11, AND THE HARDEST INSTANCE YET

The committed instrument was **RUN, never re-derived**, on every MIT-text file of the census:

| Files | Normalised digest | Normalised length | Raw range |
|---|---|---|---|
| **11 of 11** | **`fe2a9817987f`** | **1020** | **1,061 – 1,135 B** |

🥇 **The decisive instance is `valhalla/valhalla`, and it breaks every assumption at once:** raw **1,135 B** —
far outside pass 57's published raw range of 1,057–1,087 B — with **TWO** copyright lines, Markdown trailing
double-spaces, in a file named **`COPYING`** not `LICENSE`, reached only through a **44-byte pointer file**, and
reported `NOASSERTION` by the API. **It normalises to `fe2a9817987f / 1020` exactly.** Pass 60's best instance
was a 1,095 B raw outlier; this is 40 bytes further out with a multi-line copyright block.

🔑 **AND THIS ADJUDICATES A FLEET-LEVEL DISPUTE BY MEASUREMENT.** `media` pass 125 sealed pass 124's MIT constant
as **1,020 B AND digest `fe2a9817987f`**, measured **1,025 B / `cebd8bb5c4c7`**, declared both FAILED, and
concluded that *"the BYTE COUNT and the DIGEST encode the NORMALISER and do not travel."* **Here both reproduce
exactly, 11 times out of 11, across 2018–2026 and four unrelated senses.** 📌 **The resolution: the constant is a
property of the (NORMALISER, LICENCE-TEXT) PAIR. It does not travel between implementations — media was right
about that — but inside one committed instrument it is perfectly stable. Media 125 re-derived instead of running
the committed instrument, and its failure is the predicted consequence of breaking its own rule, not evidence
against the constant.** => **`61-L3`: a published licence constant must name its instrument, and a pass may cite
it only by RUNNING that instrument.**

## Pass 62 (2026-12-19) — cash acceptance: the plane where the duty arrived in three regions at once and the code layer is a single dormant coursework repo

**Plane:** the retailer's duty (or freedom) to accept physical cash. Selected by measurement after the inherited
nomination was refuted — see `compose/predictions_pass62.md` §1.1–§1.2. **10 of 11 label probes read TRUE ZERO in
this KB before the first search**, and the pass-heading index confirms no prior pass opened it: pass 20 censused
`payment-acceptance & card-present`, which is this plane's **complement**, not this plane.

### 🔴 The agent layer, stated at its true size: there is no agent layer

**Measured, not inferred.** GitHub `search/repositories`, phrase-gated per `61-L2`:

| Query | Form | `total_count` | What the results actually are |
|---|---|---|---|
| `cash acceptance` | unquoted | **15** | Mostly unrelated — `cash` and `acceptance` co-occurring |
| `"cash acceptance"` | **QUOTED** | **1** | **One repository in all of GitHub.** 0★, MIT, dormant since 2023-04-20 |
| `cashless payment compliance` | unquoted | **1** | A 2017 Indian mobile-ticketing demo, unlicensed |
| `cash register fiscal open source` | unquoted | **0** | TRUE ZERO |
| `coin dispenser vending cash` | unquoted | **0** | TRUE ZERO |

📌 **The entire dedicated population of this plane is ONE repository, and it is a literature review.**
`NomDeiX/Cash-and-Card-Acceptance-in-Retail-Payments-Motivations-and-Factors` is MIT, canonical by this KB's own
instrument, and contains no cash-acceptance logic — it is a title, not a tool. **For an engagement, the honest
statement is that nothing on this plane can be adopted, because nothing on this plane has been built.**

### The genuinely adoptable artefacts, all existence-verified, all licences read from BYTES on the measured `default_branch`

| Repo | Licence (read from bytes) | Normalised | Pushed | Why it matters on this plane |
|---|---|---|---|---|
| [`microsoft/banknote-net`](https://github.com/microsoft/banknote-net) | **MIT**, 1,141 B raw | `dd1fc0829ad7` / 1056 — **deviant, cause known** | 2026-08-25 | 🥇 **The best-licensed and only institutionally-backed artefact on the plane, and it was not built for retail.** Open dataset + encoder model for **assistive currency recognition for blind and low-vision users**. 45★. If a cash-acceptance mandate has a machine-learning component anywhere, this is it — and it arrived from the accessibility world, not the payments world. |
| [`MohamedSalah-13/cash-drawer`](https://github.com/MohamedSalah-13/cash-drawer) | **MIT**, 1,070 B raw | `fe2a9817987f` / **1020 — canonical** | **2026-12-14** | Opens a cash drawer through the receipt printer, the network, or a serial port. **Five days old at the time of this pass.** The single most literal dependency a cash-acceptance mandate creates: if you must take notes, something must open. |
| [`arka162/retail-print-kit`](https://github.com/arka162/retail-print-kit) | **MIT**, 1,075 B raw | `fe2a9817987f` / **1020 — canonical** | **2026-12-08** | ESC/POS thermal receipt printer **+ cash drawer** + label printers (ZPL, TSPL, EZPL) in one library. Eleven days old. The widest device surface of anything measured here. |
| [`hightower-systems/station-hardware-agent`](https://github.com/hightower-systems/station-hardware-agent) | **Apache-2.0**, 11,347 B | n/a (Apache) | 2026-06-19 | Local HTTP agent bridging a browser or cloud web app to USB station hardware over ESC/POS. **The integration shape a cloud POS actually needs** — the browser cannot open a drawer, so something local must. |
| [`x1n-Q/DeviceMocker`](https://github.com/x1n-Q/DeviceMocker) | **Apache-2.0**, 10,756 B | n/a (Apache) | 2026-11-05 | Windows toolkit that **simulates** POS printer and cash-drawer hardware. 🔑 **The testing half, and the half a compliance engagement needs first**: you cannot test a cash-acceptance rule against 25 coins and a SEK 5,920 ceiling on real hardware at scale. |
| [`haol-05/moonmoney`](https://github.com/haol-05/moonmoney) | **Apache-2.0**, 11,357 B | n/a (Apache) | 2026-10-26 | Exact money and currency arithmetic: **ISO 4217 minor units**, allocation without loss. The arithmetic layer under every cash ceiling and every rounding rule in this pass. |

✅ **Six adoptable artefacts, three MIT and three Apache-2.0 — all six permissive, none copyleft.** Reported at
true strength: **four of the six are device plumbing, one is arithmetic, and one is an accessibility model. None
of them knows what a cash-acceptance obligation is.**

### ⚠️ Measured and REJECTED, with the reason, because a rejected row is still information

| Repo | Why it is not adoptable here |
|---|---|
| [`AbianS/posandbox`](https://github.com/AbianS/posandbox) | **GPL-3.0** (35,150 B, read from bytes). Virtual POS devices on a 3D workbench incl. cash drawer — genuinely on-plane and genuinely unusable in a client's proprietary stack. |
| [`Iabot-io/legal-tender-skills`](https://github.com/Iabot-io/legal-tender-skills) | **MIT, canonical `fe2a9817987f`/1020 — and entirely off-plane.** 🔴 **This is the `tender` homonym that §1.3 of the envelope named as a risk BEFORE the first query.** It is *licitaciones* — public **procurement tendering**. See `intel/trends.md` pass 62. |
| [`omdxp/react-native-windows-posprinter`](https://github.com/omdxp/react-native-windows-posprinter) | **No licence file at six names.** 4★, dormant since 2022-12-16. |
| [`ucraft-com/POS-Awesome`](https://github.com/ucraft-com/POS-Awesome) | API asserts **GPL-3.0**; **no licence file exists at six names on the measured default branch `develop`.** Dormant since 2024-08-12. See the mechanism table below. |

### 🥇🥇🥇 THE FINDING OF THE PASS — THE LARGEST OPEN-SOURCE POS ON GITHUB IS NOT MIT, AND GITHUB IS RIGHT TO SAY SO

[`opensourcepos/opensourcepos`](https://github.com/opensourcepos/opensourcepos) — **4,557★, pushed 2026-12-18,
branch `master`, the biggest open-source point-of-sale project in existence.** The GitHub API reports
`license.spdx_id = NOASSERTION`. Pass 61 found two mechanisms by which that string lies. **Here it does not lie.**

Read from the bytes (`LICENSE`, 2,537 B, 26 copyright lines) and diffed at word level against this KB's canonical
MIT instance, the file is **the complete canonical MIT grant plus a 62-word inserted condition**:

> *"Additionally, you cannot claim copyright or ownership of the Software. The footer signatures with version, hash
> and URL link to the official website of the project **MUST BE RETAINED, MUST BE VISIBLE IN EVERY PAGE and CANNOT
> BE MODIFIED.** Footer signatures are in the format `© 2010 - current year · opensourcepos.org · version - commit`
> or `Open Source Point of Sale`."*

🔴 **For Globant this is not a measurement curiosity, it is a go/no-go.** The clause is a **persistent, visible,
unmodifiable attribution requirement on every page**. A white-labelled POS delivered to a retail client under the
client's own brand **cannot** be built on this repository. 📌 **And the commercial trap is the discoverability
one: the project is indexed everywhere as "open source" — it is in the name — and its own licence file opens with
the words "MIT License".** Only the last twelve lines withdraw what the first thirty grant.

🔑 **Verified by control, not asserted.** Two hypotheses were tested and **both failed** before the real cause was
found: dropping 25 of the 26 copyright lines changed the normalised value **not at all** (`f5a51a4e54e7`/1387 both
times), and dedenting `banknote-net` changed **nothing** either. The instrument already handles whitespace and
multi-holder copyright blocks. **The cause is an appended operative clause, and only a word-level diff showed it.**

### The four API-vs-bytes mechanisms measured this pass, two of them new to this KB

| # | Mechanism | Instance | Is the API's verdict correct? |
|---|---|---|---|
| 1 | **Appended clause that modifies the grant** | `opensourcepos/opensourcepos` — MIT + mandatory visible footer | ✅ **YES** — NOASSERTION is right; it is not MIT |
| 2 | **Dual-licence declaration** | `vendurehq/vendure` (8,662★) — "available under two different licenses": **GPLv3** as Community Edition, or a **Vendure Commercial License** | ✅ **YES** — NOASSERTION is right; there is no single grant |
| 3 | **API asserts what the default branch does not carry** | `frappe/erpnext` (42,269★, `develop`) and `ucraft-com/POS-Awesome` (`develop`) — API says GPL-3.0, **no licence file at six names** | 🔴 **UNSUPPORTED BY BYTES** — the assertion may be true from elsewhere in the tree, but not from the branch |
| 4 | **Licence with no title line** | `Sylius/Sylius` (8,584★, branch `2.3`) — file opens at the copyright, the words "MIT License" never appear | ✅ **YES** — API says MIT, and this KB's instrument **agrees**: `fe2a9817987f`/1020, canonical |

📌 **Mechanism 1 and 2 share a shape that pass 61's two did not: the file is not defective, it is DELIBERATE.**
Pass 61's bibliography and manifest cases were accidents of formatting. These two are drafting choices by projects
that knew exactly what they were restricting. => **Proposed law `62-L2`: `NOASSERTION` on a HIGH-STAR repository
is more likely to be CORRECT than on a low-star one, because large projects append clauses on purpose and small
ones mis-format by accident. Read the bytes in both cases — but expect the bad news at the top of the star range,
not the bottom.**

### Agent-layer verdict for an engagement, in one billable sentence

**There is no cash-acceptance agent to adopt, there is no cash-acceptance library to adopt, and the largest POS
you would otherwise start from cannot be white-labelled** — so the deliverable on this plane is a rules table and
the device plumbing to execute it, built from six permissive artefacts that were each written for something else.

## Pass 63 (2026-12-23) — shop trading hours: the agent layer is empty, the PARSER layer is mature, and its reference implementation is copyleft hidden in a `package.json`

**Noise series #219.** Plane: **shop trading hours & Sunday/holiday trading law** — the statutory clock on when a
shop may lawfully open. **New to this KB:** 10 of 11 label probes were TRUE ZERO when measured against the
repository as it stood at the START of pass 62 (`d87ac3c`), and the single heading match at pass-62 CLOSE was
that pass's **own self-planted vocabulary** — see `compose/predictions_pass63.md` §1.

🔴 **THERE IS NO AGENT ON THIS PLANE, AND THE WORD "AGENT" IS NOT THE PROBLEM.** Measured this pass: no
repository of any licence, star count or age wraps a shop-trading-hours rule in an LLM tool, an MCP server or a
planner. What exists is a **parser tier** — libraries that answer *"is this shop open now?"* from a declared
schedule. **That is a different question from *"may this shop lawfully open now?"*, and the gap between those
two questions is the entire engagement.**

### The parser tier — all nine rows verified LIVE this pass by `git ls-remote`, every licence READ FROM BYTES

| Repo | Stars | Licence (how it was declared) | Pushed | What it actually does |
|---|---|---|---|---|
| [`spatie/opening-hours`](https://github.com/spatie/opening-hours) | 1,715 | **MIT**, `LICENSE.md`, canonical `fe2a9817987f`/1020 **after markdown normalisation** | 2026-12-17 | Query/format a declared set of opening hours, with exceptions and overflow across midnight. The tier's leader. |
| [`kylekatarnls/business-time`](https://github.com/kylekatarnls/business-time) | 317 | **MIT**, `LICENSE`, canonical `fe2a9817987f`/1020 | 2026-11-14 | Carbon mixin for business days + opening hours; the PHP date layer most likely already in a client codebase. |
| [`opening-hours/opening_hours.js`](https://github.com/opening-hours/opening_hours.js) | — | 🔴 **LGPL-3.0-only, declared ONLY in `package.json`. NO licence file at any of 7 probed names.** | — | **The reference implementation of the OSM `opening_hours` specification** — the nearest thing this plane has to a standard. |
| [`simonpoole/OpeningHoursParser`](https://github.com/simonpoole/OpeningHoursParser) | — | **MIT** — `spdxId` in `build.gradle`, grant in **`LICENCE.txt`** (British spelling, 1,055 B, **no title line**) | — | Java parser for OSM `opening_hours` tags; the parser inside Vespucci's editing path. |
| [`arteria/django-openinghours`](https://github.com/arteria/django-openinghours) | 55 | **MIT**, `LICENSE`, canonical `fe2a9817987f`/1020 | 2022-04-04 | Define opening hours and verify whether *"something, for example a store"* is open. **Dormant 4 years.** |
| [`kovagent/hourskit`](https://github.com/kovagent/hourskit) | 2 | **Apache-2.0**, 11,298 B, in **`LICENSE-APACHE`** — a non-standard filename | — | US options/equities trading-hours reference library. **Securities, not shops** — included as the measured boundary case. |
| [`unlanin/tradinghours`](https://github.com/unlanin/tradinghours) | 9 | **MIT**, canonical `fe2a9817987f`/1020 | — | Trading-hours reference page for financial markets. Securities. |
| [`plwg/market-clock`](https://github.com/plwg/market-clock) | 3 | **MIT**, canonical `fe2a9817987f`/1020 | — | Command-line trading-hours clock. Securities. |
| [`zgsrc/fincal`](https://github.com/zgsrc/fincal) | 27 | **ISC**, declared ONLY in `package.json`. **No licence file.** | — | Market holidays and trading hours. Securities. |

🥇 **FOUR of those nine declare their licence somewhere other than a file named `LICENSE`** — `package.json` ×2,
`LICENCE.txt` ×1, `LICENSE-APACHE` ×1. **A licence audit that probes only `LICENSE` and `LICENSE.md` reports
"unlicensed" for 44 % of this tier, and is wrong about every one of them.**

### 🔴 The single most expensive fact on this plane, for a studio that bills code

**`opening_hours.js` is `LGPL-3.0-only`.** It is the reference implementation of the specification every other
tool on this plane claims to support, it carries **no licence file at all**, and the grant exists only as
`"license": "LGPL-3.0-only"` on one line of `package.json`.

- GitHub's own classifier reads licence FILES. With none present it reports nothing.
- A dependency audit that looks for a licence file finds nothing and, in practice, treats "nothing" as "nothing
  to worry about."
- **The truth is the opposite of permissive.** Linking it into a proprietary deliverable carries LGPL
  obligations, and **every tool that would have warned you is silent.**

📌 **This INVERTS `media` pass 126's `ezTrack` case and completes it.** There, a stub `LICENSE` hid a real **MIT**
grant in `LICENSE.md`: the absence of a readable grant concealed something **permissive**. Here the absence
conceals something **copyleft**. ⇒ **`63-R2`: a missing licence file carries NO PRIOR WHATSOEVER.** It is not
weak evidence of permissiveness and not weak evidence of restriction. **Proven INTERNALLY this pass, not by
cross-industry analogy: of the two no-licence-file repos measured here, one is `LGPL-3.0-only` and the other is
`ISC`** — the two ends of the spectrum, same defect, same census, one directory apart.

### The one licence that is not a licence — a FIFTH state for the fleet's taxonomy

[`visa/trusted-agent-protocol`](https://github.com/visa/trusted-agent-protocol) — **229★, `LICENSE.md`, 398 bytes,
and it grants NOTHING.** Read in full, it is a single sentence incorporating the Visa Developer Center Terms of
Use by reference. Word-anchored: `Permission is hereby granted` **0**, `Apache License` **0**, any form of
`redistribut` **0**. The API's `NOASSERTION` is **CORRECT**.

Pass 57 named four licence states (file present · file absent · declared in prose with non-OSI riders · file
present containing title + copyright and no grant). **This is the fifth: a file containing a complete, valid,
binding legal instrument that is not a licence, whose operative text lives at a URL and can change without a
commit.** 🔴 **No digest of this file can ever tell you what it permits** — `cee4d6351523`/398 is stable while the
terms it points to are not. **It cannot be vendored into a client deliverable, and a dependency audit that
checks "is there a LICENSE file" passes it.**

### Agent-layer verdict for an engagement, in one billable sentence

**The agent layer on shop trading hours does not exist, the parser layer answers a question adjacent to the one
the law asks, and the only artefact that implements the specification is copyleft by a declaration no scanner
reads** — so the deliverable here is a jurisdiction rules table with a permissive parser bolted to it, and the
first hour of the engagement is a licence audit that does not trust a single filename.

---

## Pass 64 (2026-12-23) — age-restricted sales RE-CENSUSED 22 days on: the plane whose ceiling is ACCREDITATION, where the code ships and nobody stars it

🔴🔴 **THIS PLANE IS NOT NEW TO THIS KB AND THIS SECTION IS A DELTA, NOT A CENSUS.** Pass 63 nominated
age-restricted sales as a fresh plane. Measured before the first search of this pass, over all 8 content files
at the pass-63 START revision (`6fde58d`) per `62-L3`: `age-restricted` = **40 hits, 11 of them HEADINGS**, and
those 11 headings are **pass 13's complete eight-file census, published 2026-12-01**. Everything below is
therefore written against pass 13's published numbers as a **22-day delta**. **Noise series #220.**

### Delta on pass 13's ten agent rows — re-verified LIVE this pass, every licence re-read from bytes

Existence and `default_branch` by `git ls-remote --symref`; stars/push/archived from one
`search/repositories` call per repo; licence bytes from `raw.githubusercontent.com`. **10 of 10 LIVE, 0
archived.**

| Agent / tool | Licence (bytes THIS pass) | ★ p13 → p64 | Push p13 → p64 | Delta verdict |
|---|---|---|---|---|
| [pipe23-org/zk-age-verifier](https://github.com/pipe23-org/zk-age-verifier) | Apache-2.0 (11,391 B `5db0c5c6948e`) | 0 → **0** | 2026-12-01 → **2026-12-18** | Active, unadopted |
| [keri-foundation/mdoc-interop](https://github.com/keri-foundation/mdoc-interop) | Apache-2.0 (11,346 B `a0bd0ad0096e`) | 0 → **0** | 2026-12-01 → **2026-12-23** | 🥇 Pushed **the day of this pass**; **the only genuine licence change on the plane** — see below |
| [tripledownab/tessio-verifier](https://github.com/tripledownab/tessio-verifier) | Apache-2.0 (11,283 B `ec832ea6aae2`) | 4 → **4** | 2026-12-01 → **2026-12-22** | Active, star-frozen |
| [sriharifortitude/eudicheck](https://github.com/sriharifortitude/eudicheck) | MIT (1,076 B `353070ad0ccf`) | 0 → **0** | 2026-11-29 → **2026-12-09** | Active, unadopted |
| [rajatslakhina/age-assurance-policy-kit](https://github.com/rajatslakhina/age-assurance-policy-kit) | MIT (1,073 B `fa8cdf99fd2b`) | 0 → **0** | 2026-08-05 → **2026-08-05** | 🔴 **FROZEN 4.5 months** |
| [rajatslakhina/consent-ledger-kit](https://github.com/rajatslakhina/consent-ledger-kit) | MIT (1,073 B `fa8cdf99fd2b`) | 0 → **0** | 2026-09-07 → **2026-09-07** | 🔴 **FROZEN 3.5 months** |
| [jeffersongoncalves/laravel-lgpd-minors](https://github.com/jeffersongoncalves/laravel-lgpd-minors) | MIT (1,084 B `d97033dd9c0a`) | 1 → **1** | 2026-12-01 → **2026-12-22** | Active; **implements Brazil's ECA Digital, now in force** |
| [jeffersongoncalves/laravel-gdpr-children](https://github.com/jeffersongoncalves/laravel-gdpr-children) | MIT (1,084 B `d97033dd9c0a`) | 2 → **2** | 2026-12-01 → **2026-12-22** | Active, star-frozen |
| [jeffersongoncalves/laravel-us-privacy-minors](https://github.com/jeffersongoncalves/laravel-us-privacy-minors) | MIT (1,084 B `d97033dd9c0a`) | 1 → **2** | 2026-12-01 → **2026-12-16** | **+1 star in 22 days** |
| [zhu-j-faceonlive/age-verification-api-python](https://github.com/zhu-j-faceonlive/age-verification-api-python) | MIT (1,067 B `84e3deada0bf`) | 0 → **1** | 2026-07-06 → **2026-07-06** | 🔴 Frozen; **+1 star** |

🥇🥇 **THE DELTA IS THE FINDING: SEVEN OF TEN PUSHED INSIDE 22 DAYS, ONE OF THEM TODAY, AND THE WHOLE TABLE
MOVED BY +4 STARS.** Meanwhile, in the identical window, **one circumvention extension —
[`helloyanis/age-verification-bypass`](https://github.com/helloyanis/age-verification-bypass) — went 1,466★ →
1,899★, which is +433.** 📌 **Ratio of star movement, circumvention to compliance, measured on the same plane
over the same 22 days: 108 to 1.** Pass 13 reported that this plane's star ranking is *inverted*; this pass
measures that the inversion is **accelerating**, and that development activity and adoption on the compliance
side are **completely decoupled** — the authors keep shipping and nobody arrives.

### 🥇🥇🥇 The new tier pass 13 said did not exist, and the reason it still cannot ship

Pass 13 wrote: *"age-restricted retail: the platform layer that does not exist"*, having measured
`medusa plugin age verification` → 0, `odoo age restriction pos module` → 0 and
`point of sale age restricted alcohol tobacco` → 0. **All three still return 0 this pass.** But the platform
layer now exists for one jurisdiction, and what stops it is not code and not a licence:

| Agent / plugin | Licence (byte-read) | ★ | Push | What it is |
|---|---|---|---|---|
| [StefanPilzLtd/StPiGhCroatianAgeVerification](https://github.com/StefanPilzLtd/StPiGhCroatianAgeVerification) | **MIT** (1,072 B `13af27da4ffd`; also `"license": "MIT"` in `composer.json`) | **0★** | **2026-12-23** | 🥇 **Shopware 6.7 plugin implementing Croatia's statutory online-alcohol age check** via e-Građani / m-Građani. Authorization Code + S256 PKCE, server-side token exchange, RS256/JWKS, issuer/audience/nonce/time checks, a strict boolean `age.alcohol` claim, encrypted 5-minute sessions bound to cart/customer/channel, one-time order grants, scheduled cleanup and key rotation. **Production is BLOCKED IN CODE.** |
| [zigapovhe/age_range_signals](https://github.com/zigapovhe/age_range_signals) | MIT (1,066 B `c6488d1288a3`) | **19★** | 2026-12-21 | Flutter plugin over **Google Play Age Signals API** (Android) and **Apple DeclaredAgeRange API** (iOS 26+). **The highest-starred licensed artefact on this plane — pass 13's ceiling was 4★** |
| [LorchZachery/app-store-age-verification](https://github.com/LorchZachery/app-store-age-verification) | MIT (1,071 B `575877905b2b`) | 0★ | **2026-12-23** | 🥇 **The agent layer, and it is literally an agent skill**: a repo scanner "for Claude Code, ChatGPT, Codex" that checks compliance with **Texas SB 2420, Utah, Louisiana and California AB 1043** using the same two OS APIs |
| [Trusteedxyz/agentic-commerce-woocommerce](https://github.com/Trusteedxyz/agentic-commerce-woocommerce) | **GPL-2.0** (17,984 B `edaef632cbb6`) | 1★ | 2026-12-19 | 🔑 Decides **what AI agents may do in a store**, asks for human approval and keeps verifiable signed receipts. UCP, MCP and WebMCP; x402 in testing, AP2 planned. **Copyleft — do not link into a proprietary deliverable** |
| [parler-haut-interagir-librement/age-gate](https://github.com/parler-haut-interagir-librement/age-gate) | MIT (1,155 B `2da07e888147`) | 0★ | 2026-12-16 | Asks for an **age bracket, never a date of birth**, "after ISO/IEC 27566-1" — **an implementation of the standard pass 13 could only find as a 2★ docs profile** |
| [parler-haut-interagir-librement/age-gate-bundle](https://github.com/parler-haut-interagir-librement/age-gate-bundle) | MIT (1,155 B `2da07e888147`) | 0★ | **2026-12-23** | The same idea as a **Symfony bundle**: neutral form, answer held in session for the visit, a voter for `is_granted()` |
| [UNQTechDK/unqverify-woocommerce-plugin](https://github.com/UNQTechDK/unqverify-woocommerce-plugin) | **GPL-2.0** (18,045 B `71d833d7c7ec`) | 0★ | 2026-10-18 | **WooCommerce age verification against Denmark's MitID** — the national-eID twin of the Croatian plugin, on the other licence |
| [Zauni1984/Cannabis-Age-Verifier](https://github.com/Zauni1984/Cannabis-Age-Verifier) | MIT (1,065 B `d262d903c982`) | 0★ | 2026-10-26 | WooCommerce cannabis age gate. Minimal, but real and permissive |
| [FaceOnLive/IDV-Agent](https://github.com/FaceOnLive/IDV-Agent) | ⛔ **NO LICENCE — 7 filename probes all 404, and NO `package.json`, `pyproject.toml`, `setup.py`, `composer.json` or `Cargo.toml` either** | **837★** | 2026-12-14 | Face liveness, 1:1 and 1:N recognition, age verification, ID-document checks "for AI agents and apps". 🔴 **The most-starred on-plane artefact in the world grants nothing at all** |
| [veristack-tech/face-recognition-api-python](https://github.com/veristack-tech/face-recognition-api-python) | MIT (1,066 B `8632d59f7cd7`) | 0★ | **2026-12-23** | Client for a face-recognition API incl. age check. **Also published same-day in [go](https://github.com/veristack-tech/face-recognition-api-go), [ruby](https://github.com/veristack-tech/face-recognition-api-ruby) and [javascript](https://github.com/veristack-tech/face-recognition-api-javascript)** — four MIT SDKs for one proprietary service |

**Thirteen rows, thirteen real repositories, zero padding, and 5 of 5 invented negative controls DEAD**
(`StefanPilzLtd/CroatianAgeVerification`, `stefanpilzltd/stpigh-croatian-age-verification`,
`UNQTechDK/unqverify-woocommerce`, `veristack-tech/face-recognition-api-rust`,
`keri-foundation/mdoc-interop-verifier`).

### 🥇🥇🥇 Agent-layer verdict: the binding constraint on this plane is ACCREDITATION, not licence and not skill

The Croatian plugin is the best-engineered artefact this KB has found on any compliance plane: CI, PHPStan,
`release-gates.json`, third-party notices, a security policy, trilingual UI, and an `AGENTS.md` whose first
rule is *"Never treat mock tests as official interoperability."* It is MIT. It is complete. **And its own
`ONBOARDING.md`, dated 3 December 2026, records why it cannot ship:**

> the Ministry's reply *"excluded independent software implementers from registration; a shared integrator
> client ID is not accepted"*, and each registered **merchant** receives its own `client_id`, test endpoints
> and ePASS test users.

🔑 **A national age-verification scheme that issues credentials PER MERCHANT makes a redistributable
open-source plugin structurally untestable: the author is not a permitted party.** The author wrote the entire
integration and then **blocked production in code** rather than claim an interoperability he cannot demonstrate.
📌 **This is the answer to the question pass 13 asked and could not answer** — why a duty in force across 29 US
states, 27 member states, Australia and Brazil has a 4★ ceiling. It is not that nobody can write the code.
**It is that the relying party must be an accredited merchant, and an open-source project is not one.**
⇒ **For an engagement this is good news and must be sold as such: the client IS the permitted party.** The
studio supplies the integration; only the client can hold the credential. **That is a services shape, not a
product shape, and it is why no product has appeared.**

## Pass 65 (2026-12-24) — right to repair: the plane the phrase query says is starless, the TOPIC says has 1,202★, and whose best agent is proprietary

**Plane:** right to repair — nominated by pass 64 §4.2 as the one plane this KB had "flagged three times and
never worked". Confirmed against this KB's own headings per `128-G0` before work began: **0 of 5,000+ headings**
match `right to repair`, `repairability` or `digital product passport`. The shelf claim was true.

🥇🥇🥇 **The finding that reorganises the plane: THE PHRASE QUERY AND THE TOPIC QUERY DESCRIBE TWO DIFFERENT
WORLDS.** Measured this pass, same day, same instrument:

| Probe | Repos | Star ceiling | Verdict on the plane |
|---|---|---|---|
| `"right to repair"` (quoted phrase) | **74** | **23★** (`gediz/bmw-unified-db`) | populous, permissive, starless |
| `right to repair` (unquoted) | **282** | **593★** — a Steam DRM/DLC unlocker | adversarial, star leader off-plane |
| `topic:right-to-repair` | **218** | **1,202★** (`OpenStrap/edge`) | alive, copyleft, 8 repos pushed TODAY |

📌 **The phrase query understated this plane's star mass by a factor of 52.** Pass 64's entire characterisation
of the plane — starless, ceiling in the tens, star leader adversarial — was an **artefact of which probe it
ran**, not a property of the plane. 🔑 **`65-R1`: on a plane with an ORGANISED CONSTITUENCY, the builders
self-identify with a GitHub TOPIC and not with the phrase in their prose. Probe the topic FIRST.**

### The agent layer — seven artefacts, verified 2026-12-24

Existence by `git ls-remote --symref` (**25 of 25 EXISTS**; 3 of 3 invented negative controls ABSENT, asserted
before any verdict). Licences read from the **bytes** on the **measured** `default_branch`. 🔴 **`curl -sI` was
NOT used**: the fleet measured a uniform HTTP 403 for 18/18 candidates through this proxy, which cannot
distinguish "all absent" from "instrument broken".

| Agent | Repo | Licence (read from bytes) | ★ | Pushed | What it does |
|---|---|---|---|---|---|
| Wrench Board | [Junkz3/wrench-board](https://github.com/Junkz3/wrench-board) | 🔴 **PROPRIETARY source-available**, 3,583 B | 295 | 2026-07-20 | LLM microsoldering technician for repair shops; API says `NOASSERTION` |
| RepairBot MCP | [PROGU223/repairbot-mcp](https://github.com/PROGU223/repairbot-mcp) | ⚠️ **MIT scoped to 3 files**, 1,262 B | 0 | 2026-12-23 | MCP server: appliance error codes, makers' manuals |
| iFixit MCP | [Dthen/ifixit-mcp](https://github.com/Dthen/ifixit-mcp) | **ISC-family**, 607 B (API: `0BSD`) | 1 | 2026-09-27 | MCP server over the iFixit API — guides, device info, scores |
| OpenVehicleLab | [vidar808/OpenVehicleLab](https://github.com/vidar808/OpenVehicleLab) | **MIT**, 1,080 B | 0 | 2026-12-23 | Car diagnostics that shows its evidence; simulated bench |
| Klemme15 | [Expos-AI/Klemme15](https://github.com/Expos-AI/Klemme15) | **GPL-3.0**, 35,149 B | 33 | 2026-12-24 | Diagnostics for older BMWs (E46, E90, E60, E70, X1, Z4) |
| Honda Diagnostic Suite | [huhwhatbruh/HondaDiagnosticSuite](https://github.com/huhwhatbruh/HondaDiagnosticSuite) | **GPL-3.0**, 35,150 B | 42 | 2026-12-23 | Dealer-level Honda diagnostics for Linux/Windows/macOS |
| BMW Unified DB | [gediz/bmw-unified-db](https://github.com/gediz/bmw-unified-db) | ⚠️ **MIT + data carve-out**, 1,422 B | 23 | 2026-10-04 | Unified BMW ECU database: fault codes, coding, part numbers |

**Seven real rows. No header, no example and no placeholder is data in this table** — asserted in code by
`compose/pass56_tablegate.py`, which reports **0 marker-as-data and 0 empty rows**.

### 🥇🥇 The licence reading, and it is the plane's commercial geography

🔴 **The plane's #2 star holder is its only purpose-built AI repair agent, it sits in `topic:right-to-repair`,
and it grants nothing.** `Junkz3/wrench-board`'s LICENSE is headed **"WRENCH BOARD — PROPRIETARY
SOURCE-AVAILABLE LICENSE … All rights reserved."** It permits reading, local evaluation and — notably — **use
by independent electronics repair professionals**, but not building on. **295 stargazers in a right-to-repair
topic are stargazing a proprietary tool.** This is pass 64's `FaceOnLive/IDV-Agent` case (837★, grants nothing)
reproduced on a different plane: **fourth consecutive pass in which the agent layer's star leader grants
nothing.**

⚠️ **And the subtler trap, which a licence FIELD can never show.** `PROGU223/repairbot-mcp` ships a file that
begins `MIT License` and contains, three lines down:

> *"Scope: this licence applies only to the documentation and configuration files in this repository
> (README.md, SECURITY.md, server.json). It does not apply to the hosted RepairBot service, its data or server
> code, or to the RepairBot name and logo, all rights in which are reserved."*

🔑 **`65-R2`: an "MIT MCP server" can be an MIT MANIFEST.** What is granted is three files of metadata; the
server and its data are reserved. A studio that installs it from a licence filter gets a README. **The GitHub
API called this `NOASSERTION` and was RIGHT — and would have been equally right-looking had it said MIT.**

### What a studio can actually build on here

- ✅ **`vidar808/OpenVehicleLab` (MIT, 1,080 B)** — the only unencumbered, purpose-built diagnostic agent on the
  plane. ⚠️ Note its LICENSE reads `Copyright (c) 2026 ToyotaScan contributors`: the repo was renamed and the
  grant was left behind. The grant is valid; the provenance is confusing and should be raised with the author.
- ✅ **`Dthen/ifixit-mcp` (ISC-family, 607 B)** — the cheapest path to repair knowledge in an agent, because it
  wraps a **published** API. ⚠️ It inherits iFixit's terms for the DATA; the 607 B covers the wrapper only.
- 🔴 **`gediz/bmw-unified-db` is MIT over the CODE and explicitly NOT over the DATA.** Its appendix:
  *"this MIT license covers the ORIGINAL work in this repository, the parsers, the assembler, the schema, the
  documentation, and the data compilation. It does not and cannot grant rights to the underlying BMW data…"*
  plus a **removable-on-request notice**. 📌 **This is the plane's accreditation ceiling, and it is pass 64's
  finding in a new costume: the permission that matters is not the software licence, it is access to the
  manufacturer's DATA — and no open licence can grant it.**
- 🔴 **GPL-3.0 on both marque-specific diagnostic suites is deliberate, not incidental.** These projects are
  defending against re-enclosure by the manufacturer whose protocol they reverse-engineered. **Do not plan to
  close a fork of them.**

## Pass 66 (2026-12-27) — the end-of-cloud-support plane: one vendor's shutdown produced 16 rescue projects, and the plane's #2 by stars is proprietary

**Plane:** the **ABANDONED-CONNECTED-PRODUCT / END-OF-CLOUD-SUPPORT** plane, promoted from `65-R7` and taken as
retail **after-sale liability**. **Noise series #226–#235.** Existence by `git ls-remote --symref`
(**25/25 EXISTS**, 2/2 negative controls ABSENT, asserted before any verdict); **every licence below read from
the BYTES** on the **measured** `default_branch` — 7 of 25 default branches are **not** `main` (`dev`×3,
`development`, `master`×2, `20.0`), so a hardcoded `/main/` would have produced **seven false absences**.

### The agent and agent-facing layer

| Agent / tool | Repo | Licence (read from bytes) | ★ | What it does |
|---|---|---|---|---|
| soundtouch-decloud | [bitranox/soundtouch-decloud](https://github.com/bitranox/soundtouch-decloud) | MIT (`fe2a9817987f`) | 1 | **A Claude Code skill** that restores Bose SoundTouch speakers after the May-2026 cloud shutdown. The only packaged-agent artefact found on the plane. |
| wrench-board | [Junkz3/wrench-board](https://github.com/Junkz3/wrench-board) | 🔴 **PROPRIETARY source-available** (API says `NOASSERTION`) | 300 | Microsoldering-technician assistant for repair shops. **The plane's #2 by stars and Globant CANNOT build on it** — the 3,583 B licence file is headed `WRENCH BOARD - PROPRIETARY SOURCE-AVAILABLE LICENSE`. |
| hkg_SCOURGE | [nickles-lee/hkg_SCOURGE](https://github.com/nickles-lee/hkg_SCOURGE) | 🔴 **AGPL-3.0 + ADDITIONAL TERMS under §7** (API says `NOASSERTION`) | 71 | Rooting runbook and firmware tooling for Linux Gen5W head units (Hyundai Ioniq 5). The 36,361 B `LICENSE` **opens with the project description**, not a grant — the AGPL text begins at line 39. |
| philips-titanos-tools | [abbguslof/philips-titanos-tools](https://github.com/abbguslof/philips-titanos-tools) | MIT (`fe2a9817987f`) | 65 | Jailbreak, root and reverse-engineering toolkit for Philips TVs on Titan OS / Novatek silicon. |
| HondaDiagnosticSuite | [huhwhatbruh/HondaDiagnosticSuite](https://github.com/huhwhatbruh/HondaDiagnosticSuite) | GPL-3.0 (35,150 B) | 45 | Dealer-level Honda diagnostics for Linux/Windows/macOS, including the manufacturer's own trouble-code set. |
| StillWorks | [Berserk-hub150/StillWorks](https://github.com/Berserk-hub150/StillWorks) | MIT (`fe2a9817987f`) | 47 | *"What still works when the internet goes down?"* — a sourced field guide to smart devices. **The nearest thing on the plane to a retail-counter answer sheet.** |
| opendevicedb | [opendevicedb/opendevicedb](https://github.com/opendevicedb/opendevicedb) | AGPL-3.0 (34,523 B) | 59 | Open directory of **32,000+ devices** whose protocols or firmware are already open. The lookup an after-sales agent would call. |
| assetscope | [marcosblg/assetscope](https://github.com/marcosblg/assetscope) | AGPL-3.0 (34,523 B) | 8 | 🌎 **LATAM, in Spanish:** inventory, **warranties** and **end of support** in a single HTML file, no server. The only after-sales-desk-shaped artefact found in any language. |

**Eight rows, eight real repositories, eight licences read from the bytes.** Two of the eight were returned as
`NOASSERTION` by the API and are **not** the same thing as each other: one is **proprietary**, one is
**AGPL-3.0 with §7 additional terms**. 📌 **`NOASSERTION` has now failed to predict the law 13 times out of 13
in this KB.**

🔑 **The licence mix depends entirely on the weight you use.** Across **33 on-plane artefacts whose grant was
read from the bytes**, copyleft (AGPL-3.0/GPL-3.0) is **5 of 33 = 15.2 %** — but **weighted by stars it is
≈ 62 %**, because the plane's two flagships (`OpenStrap/edge` 1,241★ and `opendevicedb` 59★) are both AGPL-3.0
while the long tail of single-device rescues is MIT. **A studio can build on the tail and not on the head.**

## Pass 67 (2026-12-27) — the extended-warranty plane: a plane this KB already censused 21 passes ago, and a committed instrument that rejects canonical MIT for want of a year

**Plane:** the **EXTENDED-WARRANTY / SERVICE-CONTRACT** plane, nominated by pass 66 §9 as *"the commercial
instrument that already exists where the statute does not"*. **Noise series #236–#245.** Existence by
`git ls-remote --symref` (**21/21 EXISTS**, 2/2 negative controls returning the ambiguous signature, asserted
before any verdict); **every licence below read from the BYTES** on the **measured** `default_branch` — **5 of
21 default branches are not `main`** (`master`×4, `19.0`), so a hardcoded `/main/` would have produced **five
false absences**.

🔴🔴🔴 **READ THIS BEFORE THE TABLE. PASS 66 NOMINATED THIS PLANE AS VIRGIN GROUND AND IT WAS NOT.**
Pass 66 wrote that *"the warranty underwriter appears nowhere in this KB"* and backed it with a shelf check:
**0 of 3,105 headings** match `extended warranty`, `service contract` or `warranty claim`. **That count is
TRUE and reproduces exactly (0, re-measured against a denominator of 3,121 constructed in code).** But
**`## Added 2026-12-13 (pass 46) — the consumer warranty-terms plane`** is in `intel/trends.md`, and it
published **`sassanix/Warracker` at ★1,588** and **`willliam99/WarrantyRoster` at ★8** — *this plane's
flagship and its #2* — **twenty-one passes before pass 66 called the ground empty.** The three sealed phrases
missed it because pass 46 wrote *warranty-terms*, *warranty document* and *warranty record*. 🔑 **A
phrase-anchored shelf probe certified a plane virgin that this KB had already worked. The defect is not the
denominator (that was `66-D1`); it is treating a phrase miss as plane virginity.** See `67-R1`.

### The agent and agent-facing layer

| Agent / tool | Repo | Licence (read from bytes) | ★ | What it does |
|---|---|---|---|---|
| Warracker | [sassanix/Warracker](https://github.com/sassanix/Warracker) | AGPL-3.0 (34,523 B) | 1,596 | 🥇 **The plane's flagship**, self-hostable consumer warranty tracker with expiry monitoring and receipt storage. **Already in this KB at ★1,588 (pass 46, 2026-12-13); +8 stars in 14 days** — the only genuine drift figure this pass holds. **Invisible to `topic:warranty`**, which tops out at 25★. |
| warranty-watcher | [mhaowork/warranty-watcher](https://github.com/mhaowork/warranty-watcher) | AGPL-3.0 (34,523 B) | 25 | Device-warranty portal for **MSPs**, with RMM and PSA integrations built in. **The #1 by stars under `topic:warranty`** — and it is warranty *lookup and sync*, **not** an extended-warranty or service-contract system. |
| GroundedAgent | [sjhesjaj/GroundedAgent](https://github.com/sjhesjaj/GroundedAgent) | 🔴 **NO GRANT FILE at eight spellings** | 0 | 🌏 **APAC, in Chinese:** e-commerce **after-sales** customer-service agent — tool calling, policy guard, human approval, idempotent execution, verifiable evaluation. **The only agent-shaped artefact on the plane whose design names the approval step, and it is legally unusable.** |
| Veritag | [pendulum-max/Veritag](https://github.com/pendulum-max/Veritag) | MIT (`fe2a9817987f`) | 14 | On-chain product authenticity **and warranty registry** on Stellar Soroban: manufacturers commit Merkle batches, buyers verify by QR. Pushed 2026-12-22. |
| WarrantyRoster | [willliam99/WarrantyRoster](https://github.com/willliam99/WarrantyRoster) | Apache-2.0 (11,346 B) | 8 | Cloud tool to store, organise and track product warranties. **Also already in this KB from pass 46.** Branch is `master`. |
| fieldRel | [nemirsky/fieldRel](https://github.com/nemirsky/fieldRel) | 🔴 **NO GRANT AT ALL — a 47-byte placeholder** | 3 | Field reliability computed **from warranty returns** — the one artefact that treats the warranty claim as a *data source* rather than a cost. See `67-D2`: its entire `LICENSE` is `YEAR: 2026` + `COPYRIGHT HOLDER: Nicholas Nemirsky`. |
| assetscope | [marcosblg/assetscope](https://github.com/marcosblg/assetscope) | AGPL-3.0 (34,523 B) | 8 | 🌎 **LATAM, in Spanish:** warranties + end-of-support desk in a single HTML file. **The ONLY artefact this pass found in both pass 66's end-of-cloud plane and this one** — see `67-R6`. |
| dell_warranty | [stanford-rc/dell_warranty](https://github.com/stanford-rc/dell_warranty) | GPL-3.0 (35,149 B) | 19 | CLI + REST API for Dell hardware warranty status. IT-asset operations, not a retail counter. |
| Phoenix In-Warranty Flow | [Aayush-Mishraa/Phoenix-Inwarranty-Flow-API-Tests-](https://github.com/Aayush-Mishraa/Phoenix-Inwarranty-Flow-API-Tests-) | 🔴 **NO GRANT FILE at eight spellings** | 2 | API test suite for warranty claims and service requests on mobiles, laptops and accessories. **Pushed 2026-12-27 — today.** |

**Nine rows, nine real repositories, nine verdicts read from the bytes or from their absence.** Three of the
nine carry **no usable grant**, and one of those three is the only agent on the plane that models human
approval.

🔑 **`66-R7` REPRODUCES OUT OF SAMPLE, ON AN INDEPENDENT PLANE.** Across **16 on-plane artefacts whose grant
was read from the bytes**, MIT is **7 of 16 = 43.8 %** — a plurality, **not** the majority `67-P1` predicted.
But **weighted by stars, AGPL-3.0 is ≈ 95 %**, because `Warracker` (1,596★), `OCA/rma` (96★),
`warranty-watcher` (25★) and `assetscope` are all AGPL-3.0 while the MIT tier is the long tail. **The licence
mix of a plane is a function of the weight, and this is now measured on two planes rather than one. A studio
builds on the tail and not on the head — on both planes.**

## Pass 68 (2026-12-27) — the returns / reverse-logistics plane: an agent layer that works FOR THE CONSUMER, and a 401-repository farm holding the plane's star ceiling

**Noise series #246–#255.** Every repo **LIVE** by `git ls-remote --symref` (34/34 EXISTS, negative controls
`gmilano/zzz-this-repo-does-not-exist-pass68` and `zzz/zzz-control-68b` asserted NO-REF-LINE before any
verdict); every licence **read from the bytes** on the **measured** `default_branch` — this plane returned
`19.0`, `master`, `dev` and **`rm`**, so a hardcoded `/main/` fabricates absence here.

🔴🔴 **Read the plane's scale before reading the table.** `topic:reverse-logistics` returns 54 repositories and
**6 of its top 20 by stars belong to one account**: `virbahu`, which holds **401 repositories**, **94 of them
pushed on a single day (2026-03-20)**, **all 4 KB**, **91 of a 100-repo sample at 0★**. A second account,
`ishandutta2007`, holds **6,798 repositories of which 6,329 are named `Awesome-*` (93.1 %)** and owns the **#1
by stars of `topic:returns-management`** at 2★. **Two accounts occupy 40 % of the most specific topic's
top 20.** 🔑 **On a plane whose genuine star ceiling is 23★, a farm's 1★ is competitive — so star-ranking a
vertical topic ranks farms.** Pass 67's nomination for this pass named `virbahu/reverse-logistics-optimizer`
as *"the entire open-source answer"*; it is one of 401.

| Agent / skill | Repo | Licence (read from bytes) | ★ | Branch | What it does, and for whom |
|---|---|---|---|---|---|
| **Refund Anything** | [paveldevyatov/refund-anything-ai-prompt](https://github.com/paveldevyatov/refund-anything-ai-prompt) | **MIT** (1,071 B → canonical 1,020 B / `56959050891f`) | 108 | `main` | 🥇 **The plane's star leader among genuine agents, and it serves the CONSUMER.** An agent skill that pursues refunds for subscriptions and purchases. **The retailer is the counterparty, not the user.** |
| **Refund Swatter Lite** | [argus-sight/refund-swatter-lite](https://github.com/argus-sight/refund-swatter-lite) | **Apache-2.0** (10,418 B → canonical 8,383 B / `633e88218309`) | 172 | `main` | The mirror image: refund-abuse defence. ⚠️ **App-store refunds (Apple IAP), not merchandise** — named to mark the boundary, not as an on-plane row. |
| **Boomerang** | [Pranjulchaurasiya/Boomerang](https://github.com/Pranjulchaurasiya/Boomerang) | 🔴 **NO GRANT FILE at eight spellings** | 1 | `main` | Browser-automation agent that processes e-commerce returns against marketplace UIs. **The only agent that drives a retailer's own returns flow — and nobody may reuse it.** |
| **Thread Futures** (ex-*Scrap Futures*) | [catliugit/ThreadFutures](https://github.com/catliugit/ThreadFutures) | 🔴 **NO GRANT FILE at eight spellings** | 0 | `main` | 🥇 **The only artefact in this KB that evidences the EU destruction ban.** Routes unsold stock to a lawful home and keeps the Article 25 record. Its archived predecessor [catliugit/scrap-futures](https://github.com/catliugit/scrap-futures) ships a forecasting engine with quantile ML, grading, matching, **a Claude tool-use agent** and 12 unit tests. Pre-revenue, London, Nov 2026. |
| **Returns automation (zero-touch RMA)** | [abdulrehman-symidic/ecommerce-returns-automation](https://github.com/abdulrehman-symidic/ecommerce-returns-automation) | **MIT** (1,079 B → canonical 1,020 B) | 1 | `main` | Zero-touch RMA with instant prepaid labels. Small, but it is the **retailer-side** counterpart to Refund Anything. |
| **NaN-EcoNet** | [chinhanxt/NaN-EcoNet](https://github.com/chinhanxt/NaN-EcoNet) | **Apache-2.0** (11,386 B → canonical 8,383 B) | 9 | `main` | Agentic waste-logistics ecosystem (3D-PACO routing). The nearest permissive agent to **post-consumer** reverse flow, as opposed to post-sale. |
| **AliExpress purchase-history MCP** | [maxwellmezadre/aliexpress-mcp](https://github.com/maxwellmezadre/aliexpress-mcp) | **MIT** (1,072 B → canonical 1,020 B) | 2 | `main` | 🌎 MCP server over a marketplace order history, written in Portuguese. The **data access** a returns agent needs, published separately from any agent. |
| **Recommerce comparison skills** | [budna-marketplace/recommerce](https://github.com/budna-marketplace/recommerce) | **MIT** (1,077 B → canonical 1,020 B) | 17 | `main` | Agent skills comparing new against pre-owned. 📌 **ALREADY IN THIS KB** (`agents/top.md`, `agents/trending.md`, `compose/patterns.md`) — surfaced again here by the spine check, not published as new. |
| **AI Returns Processor** | [virbahu/ai-returns-processor](https://github.com/virbahu/ai-returns-processor) | **MIT** (1,069 B → canonical 1,020 B) | 1 | `main` | 🔴🔴 **READ THIS ROW AS A WARNING.** The README advertises *"production-ready"*, *"Enterprise-grade"*, a *"Mathematical Foundation"* and INSEAD's Prof. Luk Van Wassenhove. **The repository is 4 KB and has no source file**: `main.py`, `src/main.py`, `app.py`, `setup.py` and `returns_processor.py` all return **HTTP 404**; only `requirements.txt` is 200. **A canonical MIT grant over nothing.** |

**Nine rows, nine real repositories, nine grants read from the bytes or from their absence.** Two of the nine
carry **no usable grant**, and both of those two are the only artefacts that touch the two things this plane
actually needs — driving a retailer's returns UI, and evidencing the destruction ban.

🔑 **`68-R2` — THE AGENT LAYER ON THIS PLANE POINTS AT THE RETAILER, NOT OUT FROM IT.** The star leader
(108★) extracts refunds on the consumer's behalf; the retailer-side equivalent is 1★. **Every other plane this
KB has censused found the agent layer serving the operator. Here the operator is the target.** A studio
building returns tooling is therefore building against an adversary that is better starred than its own tier.

## Added 2026-12-27 (pass 69) — the duty-reclaim half of cross-border returns: an agent tier of one 35-line engine, and the first MIT grant this KB has read with its warranty disclaimer deleted

**Plane:** duty drawback, import-VAT reclaim and returned-goods relief — the money a **government** gives back
when a retail good crosses a border *backwards*. **Noise series #256–#265.** Existence by
`git ls-remote --symref` (28/28 reachable; the `66-D3` caveat applies to every absence). Default branch
**measured, never assumed** — **6 of 28 are not `main`** (`master` ×5, `19.0` ×1), so a hardcoded `/main/`
would have mis-read **21.4 %** of this table. Every licence below **read from the bytes** on that measured
branch, via a **blobless shallow clone** (`69-R3`), never from the API field and never by guessing a URL.

🔴🔴 **READ THIS BEFORE THE TABLE — THE NOMINATION THAT SENT THIS PASS HERE WAS WRONG ABOUT ITS OWN EVIDENCE.**
Pass 68 nominated this plane with "`customs` **10**, `HS code` **0**, `tariff` **9**" over this KB's body. The
true figures at pass-67 close are **106**, **16** and **141** — a **10.6×** undercount, a **false zero** and a
**15.7×** undercount. The *import* half was censused **twice**: `pass 15` (2026-12-02, landed cost &
tariff classification) and `pass 42` (2026-12-13, tariff classification), each across all eight content files
and all four regions. 🔑 **What survived re-measurement is the gap, not the evidence:** `duty drawback`,
`VAT reclaim`, `bonded` and `customs district` are **true zeros over 67,975 lines**, and all four are on the
**reclaim** side. **This KB had measured the duty a retailer PAYS twice and the duty a government PAYS BACK
never.** Full pre-seal accounting in `compose/predictions_pass69.md` §0.1.

| Agent / artefact | Repo | Licence, read from the bytes | ★ | Branch | What it is |
|---|---|---|---|---|---|
| **CBP §1313 drawback CLI** | [hanzili/cbp-1313-section301-duty-drawback-cli](https://github.com/hanzili/cbp-1313-section301-duty-drawback-cli) | **MIT** canonical (1,064 B → norm **1,020**, `56959050891f`) | 0 | `main` | 🥇🥇 **The one complete reclaim engine on this plane.** Zero-dependency offline Node CLI + ESM library over **19 U.S.C. §1313**: all five provisions (`j1`, `j2`, `a`, `b`, `c`), the **TFTEA lesser-of** rule, **USMCA 19 CFR 182.44/45** caps, MPF at 99 % on `j`/`c` and 0 % on `a`/`b` per 19 CFR 190.3(a), Section 232 and AD/CVD excluded at 0 %, and the 5-year statute clock. **12 files, 4 source, 43 tests.** |
| **Customs refund FIFO matcher** | [givemethatsewon/as-is](https://github.com/givemethatsewon/as-is) | **MIT** canonical (1,066 B → **1,020**) | 1 | `main` | 🥇 **The reclaim half's hardest problem, solved, in Korean.** Replaces a 원상태수출 ("export in original condition") Excel macro with an import-lot ↔ export FIFO matching workbench, FIFO ordered on 신고일자 → 수입신고번호 → 란번호 → 행번호, one SQLite transaction per confirm-or-revert, originals retained and **VBA never executed**. **72 files, 36 source, 14 tests.** |
| **Trade-compliance decision engine** | [sssammyboyyy/trade-systems-studio](https://github.com/sssammyboyyy/trade-systems-studio) | **MIT** canonical (1,071 B → **1,020**) | 1 | `main` | Deterministic Python-`Decimal` engine over **19 U.S.C. 1401a / 1592 / 1313**, a WCO GRI classifier and an OFAC 50 %-rule DAG. **173 files, 119 source, 18 tests** — the largest on-plane codebase that is not a generated API client. |
| **CBP Form 7501 entry drafter** | [hellomik2/stitched-entry-draft](https://github.com/hellomik2/stitched-entry-draft) | **MIT** canonical (1,066 B → **1,020**) | 0 | `main` | Drafts a **CBP Form 7501** entry summary from mixed PDFs, scans, photos and Excel, with **every value stitched to its source document** and totals checked by construction. The 7501 is the entry a drawback claim designates, so this is the reclaim chain's upstream half. **197 files, 127 source, 73 tests.** |
| **GenPark drawback-recapture skill** | [Alpha-Park/genpark-agentic-commerce-customs-duty-drawback-recapture-skill](https://github.com/Alpha-Park/genpark-agentic-commerce-customs-duty-drawback-recapture-skill) | 🔴🔴 **MIT WITH THE WARRANTY DISCLAIMER DELETED** — 643 B → norm **559** (`0326f6675abd` / `06902386a1d4`), against canonical **1,020** | 0 | `main` | 🔴 **Read this row twice.** The only *agentic-commerce* drawback skill in existence (`skill.json`, MCP `server.py`). The README advertises "export proof match, tariff 301/232 refund eligibility, and accelerated payment claim ledger". **`core.py` is 35 lines and contains none of them**: two static methods computing `tariff × ratio × 0.99` and a bond figure, with `"status": "READY_FOR_ACE_SUBMISSION"` hardcoded as a string. See the licence note below. |
| **Enterprise trade-compliance SaaS** | [imranbru99/import-export-compliance-manager-global-customs-compliance-saas](https://github.com/imranbru99/import-export-compliance-manager-global-customs-compliance-saas) | **MIT** canonical (1,069 B → **1,020**) | 2 | `main` | Multi-tenant Laravel 12 + Filament trade-compliance platform with automated OFAC/EU sanctions screening. **348 files, 289 source, 10 tests** — the star leader among *declared* on-plane agents, at two stars. |
| **India–UAE clearing copilot** | [ac12644/LaneCheck](https://github.com/ac12644/LaneCheck) | 🔴 **NO GRANT FILE** at 12 spellings | 1 | `main` | Documentation copilot for India–UAE clearing agents: extracts shipment-document fields with Claude, then cross-checks them against deterministic rules. **109 files, 68 source, 24 tests — real software with no licence at all.** |
| **Bilingual consolidation lookup** | [spidertrans-labs/international-shipping-customs](https://github.com/spidertrans-labs/international-shipping-customs) | **MIT** canonical (1,102 B → **1,020**) | 1 | `main` | English/中文 customs lookup and CLI for consolidation shipments into Australia, the US, Canada and the UK. **45 files, 12 source, 1 test.** |
| **HS-code classifier** | [kgeyyas/hs-code-classifier](https://github.com/kgeyyas/hs-code-classifier) | **MIT** canonical (1,069 B → **1,020**) **over nothing** | 0 | `main` | 🔴 **A canonical MIT grant over a logo.** Advertised as "An Open-Source HS Code Classification and Commodity Search Tool". **The repository is 5 files — `CHANGELOG.md`, `LICENSE`, `README.md`, `ROADMAP.md`, `assets/logo.png` — and ZERO source files.** It ships a changelog and a roadmap for software that does not exist. |

**Nine rows, nine real repositories, nine grants read from the bytes or from their absence.**

### 🔑 `69-R1` — THE FIRST GRANT THIS KB HAS READ WHOSE DELETION FAVOURS THE LICENSEE, AND IT IS A TEMPLATE

`Alpha-Park`'s 643-byte `LICENSE` is MIT's title, copyright, grant paragraph and notice-retention condition,
and it **stops there**. Diffed against canonical MIT in code, the **entire final paragraph is absent** —
*THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND … IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT
HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY*. **1,064 − 643 = 421 raw bytes, 1,020 − 559 = 461
normalised bytes, and every one of them is the warranty exclusion and the liability cap.**

🥇 **Every prior `NOASSERTION` shape this KB has catalogued removed or withheld something the LICENSEE needed**
— a hyperlink instead of terms, all holder and no grant, an abridged ISC, a deleted Apache appendix. **This one
removes the only part of MIT that protects the LICENSOR, and it is therefore the first deletion this KB has
measured that is OPERATIVE and that favours the person taking the code.** Pass 68's OpenEPCIS finding removed
the *appendix* — instructions, not terms. This removes *terms*.

🔴 **And it is systemic, not a typo.** `Alpha-Park/genpark-agentic-commerce-freight-forwarder-customs-hs-code-classifier-skill`
— **already published in this file by pass 15, on 2026-12-02** — carries the **byte-identical** 643 B → 559 B
grant. **Two skills, one truncated template, and this KB has carried one of them for 25 days without
recording the defect.** Confirmed by **two independent normalisers** agreeing on the 559-byte body
(`pass57_mitnorm.py` → `06902386a1d4`, `grant_fingerprint.py` → `0326f6675abd`), and by a relicence check
reporting the two files as **the same grant, +0 B apart**. Any other skill in that fleet carries it too.

### 🔑 `69-R2` — THE OPEN TIER COMPUTES THE REFUND AND NOT ONE ARTEFACT MODELS THE SEQUENCING, WHICH IS WHERE THE MONEY IS LOST

In the United States a return-driven refund now has **two mutually exclusive routes on the same entry**:
**§1313 drawback**, and a **CAPE declaration** for IEEPA duties. Brokers and counsel report that an entry
**designated on a drawback claim is not eligible for a CAPE refund**, and that CBP advises filing CAPE
**first**. **The order is irreversible per entry.** Measured against the two engines that exist:

| Engine | `CAPE` in README | `CAPE` in source | `IEEPA` in README | `IEEPA` in source | Section 232 in source |
|---|---|---|---|---|---|
| `hanzili/cbp-1313-section301-duty-drawback-cli` | **0** | **0** | 1 | **0** | 39 |
| `Alpha-Park/…duty-drawback-recapture-skill` | **0** | **0** | **0** | **0** | **0** |

🥇🥇 **The one engine that models §1313 to the sub-provision — including the lesser-of rule and the USMCA caps
— does not contain the string `CAPE` anywhere, and neither does the only agentic skill.** The open tier has
automated the **arithmetic**, which is the part a spreadsheet already did, and has not touched the
**irreversible filing-order decision**, which is the part that costs real money. ⚠️ **The exclusivity is
reported by brokers and law firms, not read from a CBP CSMS message** — see `intel/market.md`'s citability
block before putting it in a SOW.

### ⚠️ `69-R4` — THE AGENT TIER'S STAR LEADER IS A FUNNEL, AND THAT IS NOT A CRITICISM OF THE CODE

`hanzili`'s MIT CLI is genuinely complete and genuinely free. Its README is also a **commercial funnel**:
Stripe checkout links at **$29 one-time** and **$299/yr**, a 20 % discount code, and nine sibling
"local-first" products on `*.hanzilla.co`. **The arithmetic is given away; the 5-tab CBP Form 7551 workbook
and the audit-pack PDF are sold.** 🔑 **That is `Pattern 64` inverted.** Pass 15 told a studio to *configure
the arithmetic and build only the judgement*; here the arithmetic is free and **the DOCUMENT is the product**.
A studio's build-versus-buy line on this plane therefore sits at the **filing artefact**, not at the
calculation — and the maintainer's incentive is to keep it there.

## Added 2026-12-27 (pass 70) — the retail AI-agent tier: a 165× ceiling the declared probes could not see, 15 of 15 canonical MIT, and 17 slop shards outranking the whole genuine field

> **Every row verified on 2026-12-27**: existence by `git ls-remote --symref` with the three-state
> classifier (`EXISTS` / `EXISTS-EMPTY` / `UNREACHABLE`, `70-R5`); file counts by blobless checkout-less
> depth-1 clone + `git ls-tree -r HEAD`; **licence read from the bytes on the MEASURED `default_branch`**,
> never a hardcoded `/main/`, and fingerprinted with `grant_fingerprint.py` / `pass32_licfp.py` — the API's
> `license.spdx_id` is a badge, not the bytes (`66-R7`). Stars are point-in-time.

### The institutional tier — found by NAME, invisible to the declared topic probes (`70-R3`)

| Artefact | Repo | Licence (bytes, fingerprinted) | Stars | Branch | What it is |
|---|---|---|---|---|---|
| **Reference blueprint for shopping + merchant agents** | [anthropics/commerce-agents](https://github.com/anthropics/commerce-agents) | **Apache-2.0** — 11,358 B raw; operative `7b2ba0abe66a` @ 7,694 (**= `pass32_licfp.py`'s anchor**), whole-file `ddacef491153` @ 8,641 | **3,627★** | `main` | 🥇🥇 **The plane's ceiling, and 165× the ceiling the declared probes returned.** A blueprint, not a product: a shopping agent and a merchant agent to build from |
| **AI-engineering foundation framework for business apps** | [open-mercato/open-mercato](https://github.com/open-mercato/open-mercato) | **MIT** — 1,088 B raw | **2,068★** | `main` | Modular CRM/ERP framework (Next.js + TypeScript). A framework to build a retail system **on**, not a finished suite |
| Enterprise AI-engineering skills | [open-mercato/skills](https://github.com/open-mercato/skills) | **MIT** — 1,070 B raw | 291★ | `main` | The skills layer of the same stack |
| **Platform vendor's implementation of the blueprint** | [Shopify/claude-for-commerce-examples](https://github.com/Shopify/claude-for-commerce-examples) | **Apache-2.0** — 11,358 B; operative `7b2ba0abe66a` @ 7,694 | 156★ | `main` | Shopify's storefront/backend implementations of Anthropic's blueprint — **the reference read for a Shopify engagement** |
| **Agentic Commerce Protocol reference implementation** | [NVIDIA-AI-Blueprints/Retail-Agentic-Commerce](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce) | **Apache-2.0** — 11,348 B; operative `7b2ba0abe66a` @ 7,694, **whole-file `9b30382c337b` @ 8,634** | 94★ | `main` | ACP reference stack. ⚠️ **Its whole-file digest differs from the other four by 7 characters and its OPERATIVE digest is identical — NVIDIA typed its name into the appendix blank.** Exactly the case pass 32's operative digest exists to separate |
| Embeddable shopping + merchant agent for any store | [DanikVR/effective-commerce-agents](https://github.com/DanikVR/effective-commerce-agents) | **Apache-2.0** — 11,358 B; operative `7b2ba0abe66a` @ 7,694 | 2★ | `main` | Independent re-implementation of the blueprint |
| Magento 2 / Adobe Commerce implementation | [angeo-dev/claude-for-commerce-magento](https://github.com/angeo-dev/claude-for-commerce-magento) | **Apache-2.0** — 11,358 B; operative `7b2ba0abe66a` @ 7,694 | 2★ | `main` | The blueprint ported to Magento — the one path for an Adobe Commerce estate |

🔑 **Licence splits by OWNER KIND, not by plane: every institution above ships Apache-2.0 (patent grant and
contributor terms included); every individual in the table below ships MIT.** A studio choosing a base is
choosing a legal posture, and on this plane the posture is predictable from who wrote it.

### The individual tier — all fifteen grants read from the bytes, all fifteen canonical MIT

| Artefact | Repo | Licence (bytes) | Stars | Branch | Files / source | What it is |
|---|---|---|---|---|---|---|
| **Shopline Open API as 143 agent tools** | [asgard-ai-platform/mcp-shopline](https://github.com/asgard-ai-platform/mcp-shopline) | **MIT** — 1,075 B → `56959050891f` @ 1,020 | **22★** | `main` | 97 / **82** | 🥇 Ceiling of `topic:ai-agent`+`retail`. **143 AI-callable tools, 75 read + 68 write** — the widest genuine write surface on the plane. ⚠️ Owner pushed **40 of its 55** repositories on 2026-12-15 and is 69.1 % zero-star — **a burst account that nonetheless ships real code** |
| **Convenience-store stock + living info, no API key** | [hmmhmmhm/daiso-mcp](https://github.com/hmmhmmhm/daiso-mcp) | **MIT** — 1,068 B → `56959050891f` @ 1,020 | **362★** | `main` | 1,248 / **984** | 🥇🥇 **The genuine star ceiling of the retail MCP tier and the largest tree in it.** Daiso + convenience-store inventory for Korean consumers; public MCP needing **no install and no API key**, plus CLI and skill |
| 1C accounting/ERP over OData | [evilbruce666/1c-odata-mcp](https://github.com/evilbruce666/1c-odata-mcp) | **MIT** — 1,069 B → `56959050891f` @ 1,020 | 77★ | `main` | — | Claude/ChatGPT/Cursor answering over 1С Бухгалтерия 3.0 and УТ 11 — **the CIS retail back office** |
| **VTEX retail agent in Spanish** | [StephCastrof001/cli_plazavea1](https://github.com/StephCastrof001/cli_plazavea1) | **MIT** — 1,073 B → `56959050891f` @ 1,020 | 8★ | **`master`** | 73 / **58** | 🌎 **LATAM.** MCP server over VTEX: search, add-to-cart, per-store stock, spend analysis — named for a Peruvian grocery chain. ⚠️ **Not on `main`** |
| Automotive parts conversational lookup | [aws-samples/bedrock-agent-carpart-lookup](https://github.com/aws-samples/bedrock-agent-carpart-lookup) | **MIT-0** (API badge; bytes not read — `aws-samples` holds 9,741 repositories) | 9★ | — | — | Bedrock + OpenSearch agent over an aftermarket parts catalogue |
| RetailCRM orders/customers/analytics | [theYahia/retailcrm-mcp](https://github.com/theYahia/retailcrm-mcp) | **MIT** — 1,065 B → `56959050891f` @ 1,020 | 2★ | `main` | 37 / **26** | RetailCRM (Russia) as agent tools. ⚠️ Owner pushed **33 of its 88** repositories on one date |
| Yango Tech Retail store/catalogue/price/stock | [A1-x-Tech/mcp-yango-retail](https://github.com/A1-x-Tech/mcp-yango-retail) | **MIT** — 1,066 B → `56959050891f` @ 1,020 | 0★ | `main` | 64 / **25** | Manage stores, catalogue, prices, stock and orders from an AI app. ⚠️ Owner: **13 of 26** repositories on one date, 73.1 % zero-star |
| Retail inventory planning on real sales data | [Mustafa-elsherif/StockLoom](https://github.com/Mustafa-elsherif/StockLoom) | **MIT** — 1,073 B → `56959050891f` @ 1,020 | 1★ | `main` | — | Forecast orders, allocate deliveries, test stock strategies |
| Messy retail data → trusted metrics + AI analyst | [samiulhuda360/retail-data-ai](https://github.com/samiulhuda360/retail-data-ai) | **MIT** — 1,068 B → `56959050891f` @ 1,020 | 0★ | `main` | — | dbt models plus an analyst agent answering from the semantic layer |
| Retail Reason thin clients | [RetailReason/retail-reason-plugins](https://github.com/RetailReason/retail-reason-plugins) | **MIT** — 1,080 B → `56959050891f` @ 1,020 | 0★ | `main` | 22 / **2** | A Claude Code plugin, a Codex CLI config and a public capability manifest. ⚠️ **2 source files in 22** — a client, not a system |
| **Multi-tenant WhatsApp service-agent engine** | [rafaelbarrosleite/whatsapp-agent-core](https://github.com/rafaelbarrosleite/whatsapp-agent-core) | **MIT** — 1,079 B → `56959050891f` @ 1,020 | 4★ | `main` | — | 🌎 **LATAM, and the region's actual architecture.** LangGraph + Claude + FastAPI + Supabase, multi-tenant |
| **Retail service agent with guardrails in code** | [nukansec/agente-atendimento-varejo](https://github.com/nukansec/agente-atendimento-varejo) | **MIT** — 1,079 B → `56959050891f` @ 1,020 | 1★ | `main` | — | 🌎 **LATAM, and the most interesting row here:** tool calling with **CPF handling, prompt-injection and authorisation guardrails written as code**, not as prompt text. `varejo` = retail |
| Configurable service agent for any business | [luizrenatodc/agente-atendimento](https://github.com/luizrenatodc/agente-atendimento) | **MIT** — 1,077 B → `56959050891f` @ 1,020 | 1★ | `main` | — | 🌎 LATAM. Panel to configure tone, hours, FAQ |
| Music-store service agent | [SamuelMauli/music-store-agent](https://github.com/SamuelMauli/music-store-agent) | **MIT** — 1,069 B → `56959050891f` @ 1,020 | 1★ | `main` | — | 🌎 LATAM. LangGraph + DuckDB medallion — a **specialty-retail** worked example |
| **Grocery ordering by natural language (MCP)** | [Luispitik/mercadona-skill](https://github.com/Luispitik/mercadona-skill) | **MIT** — 1,091 B → `56959050891f` @ 1,020 | 1★ | `main` | — | 🇪🇸 **EMEA.** Mercadona ordering for Claude Code: natural-language basket, prioritises own-brand |
| Commerce/retail APIs for agents | [OrbisAPI/commerce-mcp](https://github.com/OrbisAPI/commerce-mcp) | ⛔ **NO GRANT FILE** | 3★ | `main` | **4 / 0** | 🔴 500+ commerce APIs claimed; **four files, no source, no licence.** Named here so a studio does not find it twice |
| Live physical-retail inventory bridge | [marvo-bd/muse-commerce-mcp](https://github.com/marvo-bd/muse-commerce-mcp) | **MIT** — 1,072 B → `56959050891f` @ 1,020 | 1★ | **`master`** | **13 / 0** | 🔴 Bridges Meta Muse / Llama / Claude agents to physical retail inventory — **but zero source files in the tree.** ⚠️ **Not on `main`** |

🥇🥇 **15 of 15 grants read from the bytes are canonical MIT at 1,020 normalised bytes — the first tier this
KB has measured with NO runner-up at all** (pass 69's best was 14 of 22 = 63.6 %). Their **11 distinct raw
sizes** — 1,065 · 1,066 · 1,068 · 1,069 · 1,072 · 1,073 · 1,075 · 1,077 · 1,079 · 1,080 · 1,091 — are one
grant plus eleven spellings of somebody's name. **The raw byte count stays retired as a licence identity**,
now at 11 spellings against a previous record of 8.

### 🔴🔴 The slop tier — 17 e-commerce shards, each outranking the genuine field (`70-R1`, `70-R2`)

**DO NOT VENDOR THESE.** Catalogued so a studio recognises the shape, not so it uses them.

| Repo | Licence (bytes, 6 spellings tried) | Stars | Pushed | Files / source | What it is |
|---|---|---|---|---|---|
| [MoonWeaponsmith/r19-iannuttall-claude-agents-ecommerce](https://github.com/MoonWeaponsmith/r19-iannuttall-claude-agents-ecommerce) | ⛔ **NO GRANT FILE** | 51★ | 2026-04-28 | **18 / 0** | 🔴 Re-publication of [iannuttall/claude-agents](https://github.com/iannuttall/claude-agents) — **whose own grant is canonical MIT, `56959050891f` @ 1,020, and is NOT retained** |
| [BanSailmakerDitch/r16-voltagent-awesome-agent-skills-ecommerce](https://github.com/BanSailmakerDitch/r16-voltagent-awesome-agent-skills-ecommerce) | ⛔ **NO GRANT FILE** | 44★ | 2026-04-28 | **18 / 0** | 🔴 Same shape, different upstream |

**TWO rows, because two are what was opened to the bytes — and the count is stated rather than padded
(`69-R0`). The series is 88 repositories under 88 accounts sharing ONE push date, 17 of them targeting
e-commerce; the full census is in `intel/trends.md` §2 and
`compose/code/p70-owner-axis/farm_census.sh`. The other 15 e-commerce shards are deliberately NOT rows
here: this pass read two of them and will not publish thirteen it did not open.**

### Audited: this KB's own rows, at last (`70-R6`)

`sample_published.sh` drew **31 of the 814 distinct slugs in this file** (every 27th, in code). Result:
**30 `EXISTS` · 1 `EXISTS-EMPTY` · 0 `UNREACHABLE`**, and **5 carry zero source files — of which FOUR are
already correctly described in this file's own prose** as a specification, a ZIP-distributed rulepack, a
curated list and an empty repository, **and the fifth
([mdata-group/invoice-mcp](https://github.com/mdata-group/invoice-mcp)) is a REMOTE MCP server's
distribution manifest** whose `server.json` points at `streamable-http` on the vendor's host. **Rows
misdescribing their artefact: 0 of 31.**

## Added 2026-12-27 (pass 71) — the agent tier that redistributes OTHER PEOPLE'S skills, and the three ways it handles the grant it inherited

> **Plane:** the sharded-farm detector, built and turned on **this KB's own published corpus** (pass 70 §9's
> nomination). Rows below are the on-plane artefacts that survived verification. **Every row: existence by
> `git ls-remote --symref` exit code (three-state), licence read from the BYTES on the MEASURED
> `default_branch`, normalised by `compose/pass57_mitnorm.py`.** 🔴 **`curl -sI` is not used** — on this
> session it returns the proxy's `200 Connection Established` for everything (`181-R1`, 20th pass).
> **14 of 14 rows: `EXISTS`. 0 unreachable, 0 empty.**

### Tier 1 — Reference implementations published by the protocol authors (Apache-2.0, disclaimer present)

| Repo | Licence (BYTES, measured branch) | ★ | Pushed | What it is |
|---|---|---|---|---|
| [anthropics/commerce-agents](https://github.com/anthropics/commerce-agents) | **Apache-2.0** — `LICENSE` **11,358 B**, `main`, disclaimer PRESENT | 3,627 | 2026-12-11 | Reference blueprint for shopping and merchant agents with Claude |
| [NVIDIA-AI-Blueprints/Retail-Agentic-Commerce](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce) | **Apache-2.0** — `LICENSE` **11,348 B**, `main`, disclaimer PRESENT | 94 | 2026-12-16 | Reference implementation of **both** the Agentic Commerce Protocol (ACP) **and** the Universal Commerce Protocol (UCP) |
| [NVIDIA-AI-Blueprints/retail-shopping-assistant](https://github.com/NVIDIA-AI-Blueprints/retail-shopping-assistant) | **Apache-2.0** — `LICENSE` **11,431 B**, `main`, disclaimer PRESENT | 117 | 2026-12-11 | Shopping-assistant blueprint (retrieval + guardrails + storefront wiring) |

🔑 **The institution/individual split holds for a SIXTH plane** (`70-R4`): all three protocol-author
artefacts are **Apache-2.0**, and **every individual-published row in Tier 2 is MIT**. Three distinct
Apache-2.0 byte lengths (11,348 · 11,358 · 11,431) — the spread is the appendix, not the grant.

### Tier 2 — MIT, canonical grant, verified at the bytes

| Repo | Licence (BYTES) | Normalised | ★ | What it is |
|---|---|---|---|---|
| [apify/apify-mcp-server](https://github.com/apify/apify-mcp-server) | MIT — `LICENSE.md` 1,062 B, branch **`master`** | **`fe2a9817987f` @ 1,020** ✅ canonical | 22,734 | MCP server exposing Apify actors; the scraping layer most retail agents actually use |
| [nexscope-ai/eCommerce-Skills](https://github.com/nexscope-ai/eCommerce-Skills) | MIT — `LICENSE` 1,067 B, `main` | **`fe2a9817987f` @ 1,020** ✅ | 1,941 | E-commerce agent skills: product research, marketing automation, supplier work |
| [cinderline/northcinder](https://github.com/cinderline/northcinder) | MIT — `LICENSE` 1,085 B, `main` | **`fe2a9817987f` @ 1,020** ✅ | 1,135 | MCP server that compares products **and asks the buyer before purchasing** |
| [tartini-ai/agent-traffic-analytics](https://github.com/tartini-ai/agent-traffic-analytics) | MIT — `LICENSE` 1,086 B, `main` | **`fe2a9817987f` @ 1,020** ✅ | 350 | Self-hosted session replay that shows whether your visitors **are agents** |
| [codespar/mcp-dev-latam](https://github.com/codespar/mcp-dev-latam) | MIT — `LICENSE` 1,065 B, `main` | **`fe2a9817987f` @ 1,020** ✅ | 280 | 🌎 **LATAM-placed:** MCP servers for Latin-American commerce — **Pix, NF-e**, banking, fiscal |
| [daydreamsai/lucid-agents](https://github.com/daydreamsai/lucid-agents) | MIT — `LICENSE` 1,070 B, branch **`master`** | **`fe2a9817987f` @ 1,020** ✅ | 199 | Commerce SDK for agents that can pay and sell |
| [sthamann/awesome-open-commerce](https://github.com/sthamann/awesome-open-commerce) | MIT — `LICENSE` 1,129 B, `main` | **`fe2a9817987f` @ 1,020** ✅ | 492 | Open-source commerce platforms compared in Markdown (a LIST, not an engine) |

🥇 **Seven rows, seven distinct raw sizes (1,062 · 1,065 · 1,067 · 1,070 · 1,085 · 1,086 · 1,129 B), ONE
normalised grant.** `fe2a9817987f` @ 1,020 **DID NOT MOVE** — the canonical MIT anchor now reproduced across
seven consecutive planes. **The 67-byte raw spread is the copyright line and nothing else** (`65-R?`: a
licence's identity is its grant text; the byte count is the grant plus somebody's name, and names are not
law).

### Tier 3 — Named, legitimate variants of MIT, recorded as variants and NOT as MIT

| Repo | Licence (BYTES) | Normalised | ★ | Why it is not plain MIT |
|---|---|---|---|---|
| [aws-samples/sample-agentic-retail-dynamic-pricing-demo](https://github.com/aws-samples/sample-agentic-retail-dynamic-pricing-demo) | **MIT-0** — `LICENSE` **946 B**, headed *"MIT No Attribution"* | `b20e300fc07a` @ **793** | 5 | **MIT minus the attribution condition.** 227 normalised bytes short of canonical — exactly the *"above copyright notice shall be included"* clause. Multi-agent autonomous retail pricing on Bedrock |
| [sthamann/awesome-agentic-commerce](https://github.com/sthamann/awesome-agentic-commerce) | **CC0-1.0** — `LICENSE` **7,049 B**, disclaimer **ABSENT** (CC0 has none) | — | 130 | A **public-domain dedication, not a licence.** Curated daily: UCP, ACP, AP2, MCP, x402 |

### Tier 4 — 🥇🥇 The row that shows how to redistribute someone else's skills correctly

| Repo | Licence (BYTES) | Normalised | ★ | Badge |
|---|---|---|---|---|
| [internet-court/internet-court-skill](https://github.com/internet-court/internet-court-skill) | **MIT, SCOPED** — `LICENSE` **1,542 B**, `main`, disclaimer PRESENT | `632c6fde248c` @ **1,475** (canonical 1,020 — **455 B ADDED**) | 7,395 | ⚠️ **`NOASSERTION`** |

The 455 added bytes are a **scope clause**, quoted from the bytes:

> *"This MIT license applies ONLY to the Internet Court–authored parts of this package: the root SKILL.md
> router, README.md, and everything under integrations/. It does NOT apply to anything under vendored/.
> Each vendored skill is the property of its respective owner and is redistributed under its own license,
> included as a LICENSE file inside that skill's folder. See NOTICE.md at the package root for the
> per-component license and copyright manifest."*

🔑🔑 **This is the exact inverse of the 88-account factory** (`70-R2`), which re-publishes upstream skill
collections and ships **no grant file at all**. Same act — redistributing other people's skills — and the
two opposite ways of handling the inherited grant. → `Pattern P71-3`.

🔴🔴 **AND BOTH CARRY THE SAME BADGE.** `NOASSERTION` appears on this row **and** on all eleven incomplete
GenPark grants below. **The badge separates "not a standard licence" from "a standard licence"; it does not
separate good licensing from bad.** A studio filtering on `license=MIT` discards the best-licensed artefact
on this plane (7,395★, a per-component manifest) and keeps nothing it gains by the trade. → `Pattern P71-4`.

### 🔴 Published WITHOUT a grant, by the platform vendor itself

| Repo | Licence | ★ | Note |
|---|---|---|---|
| [medusajs/medusa-agent-skills](https://github.com/medusajs/medusa-agent-skills) | ⛔ **NO GRANT FILE at 6 spellings** on `main` | 239 | Agent skills and commands for **Medusa** best practices — published by **MedusaJS itself**, whose platform repo *does* carry a (carved-out) MIT. **Vendoring these skills imports no licence.** |

### 🔴🔴 The GenPark / Alpha-Park series — read at the bytes this pass, and it is a TEMPLATE, not a repository

This KB has carried **3 rows** from `Alpha-Park` since pass 15, each already correctly recorded as a
truncated grant. **Pass 71's finding is that the truncation is not a property of those three repositories.**
`Alpha-Park` holds **2,116 repositories**, of which **2,026 match `genpark` in the name** and **136 match
`genpark-agentic-commerce`** — the sub-series a retail engagement would reach for. A **14-repository random
sample of that sub-series**, every `LICENSE` fetched on the measured branch and **md5'd at the raw bytes**:

| Grant body (md5 of raw bytes) | Raw | Count | What it actually is | Complete? |
|---|---|---|---|---|
| `9d578d4e3937…` | **643 B** | **7 / 14 (50.0 %)** | **MIT with the ENTIRE warranty-disclaimer and liability-limitation paragraph DELETED.** Ends at *"copies or substantial portions of the Software."* Holder: *GenPark AI* | 🔴 **NO** |
| `8bf6e163997b…` | **827 B** | **4 / 14 (28.6 %)** | 🔴🔴 **The Apache-2.0 APPENDIX ONLY** — the *"How to apply"* boilerplate that names the licence and links to it. **The 11,357-byte licence is NOT included.** Holder: *GenPark Inc.* | 🔴 **NO** |
| `21025fbe0431…` | 1,113 B | 2 / 14 | MIT, complete, disclaimer present. Holder: *GenPark AI* | ✅ yes |
| `ded8d59bfd64…` | 1,138 B | 1 / 14 | MIT, complete, disclaimer present. Holder: *GenPark Inc.* | ✅ yes |

- 🔴 **Only 3 of 14 (21.4 %) ship a complete grant.** Within each group the bytes are **identical** — these
  are generated templates, not authored files.
- 🔴 **Two different legal entities are named as copyright holder across one series** — *GenPark AI
  (genpark.ai)* and *GenPark Inc. (genpark.ai / linkedin.com/company/92955550)*. **A studio cannot tell from
  the grant which entity it is dealing with.**
- 🥇 **`R49-3` holds 11 for 11.** Every one of the eleven incomplete grants carries badge **`NOASSERTION`**.
  **GitHub's detector correctly refused to classify files that are not the licences they name.** The badge
  was right; the word "MIT" in anybody's table was the error.
- ⚠️ **The truncation is CONCENTRATED in the commerce sub-series.** A 14-repository sample of the *wider*
  `genpark-*` estate returned **8 of 14 with NO LICENSE at all** and the six that had one at **1,071 /
  1,080 / 1,085 B — full length.** The defective grant sits in exactly the slice a retail buyer would pick.
  `71-G1`.

📌 **Client-facing consequence, stated plainly:** a 643-byte file headed *"MIT License"* that omits
`AS IS` and `LIABLE` **is not MIT**. It grants the permissions and disclaims nothing. An 827-byte file that
names Apache-2.0 without including it **does not convey Apache-2.0** (§4 requires recipients be given a copy
of the License). **Neither is adoptable without legal review, and neither announces itself as unusual.**
→ `Pattern P71-1`.

### ⚠️ Carried as WARNINGS, not as offers — and this KB's instruments cannot tell the difference (`71-D1`)

The two rows below were published by pass 70 **in order to warn about them**. **Every slug-extracting
instrument this KB owns counts them as part of its published corpus**, which is how `71-P1` came to be
refuted by this KB's own hazard notices:

| Repo | Licence | ★ | Pushed | Status |
|---|---|---|---|---|
| [MoonWeaponsmith/r19-iannuttall-claude-agents-ecommerce](https://github.com/MoonWeaponsmith/r19-iannuttall-claude-agents-ecommerce) | ⛔ **NO GRANT FILE** | 51 | 2026-04-28 | 🔴 **HAZARD ROW.** Re-publication of [iannuttall/claude-agents](https://github.com/iannuttall/claude-agents) (canonical MIT, `56959050891f` @ 1,020) **with the grant stripped** |
| [BanSailmakerDitch/r16-voltagent-awesome-agent-skills-ecommerce](https://github.com/BanSailmakerDitch/r16-voltagent-awesome-agent-skills-ecommerce) | ⛔ **NO GRANT FILE** | 44 | 2026-04-28 | 🔴 **HAZARD ROW.** Same shape, different upstream |

🔑 **Re-probed this pass: the factory has not moved in eight months.** `"skill suite derived from"` returns
**88 repositories under 88 owners, 100.0 % on 2026-04-28, 88/88 with no licence badge, stars 36/47/74,
17 ecommerce-suffixed** — **byte-for-byte pass 70's census.** It has not grown, not been taken down and not
been touched. `71-P7`.

### Audited: this KB's own corpus at FULL scale, not a sample (`71-P6`)

Pass 70 sampled 31 of 814 slugs. **Pass 71 resolved all 839 at pinned ref `97097b6`:**

**813 resolved by the batch metadata channel; the other 26 classified by `ls-remote` exit code, never by
the batch's silence** (`71-D2`). Reconciliation is exact: **813 + 26 = 839.**

- ✅ **825 of 839 `EXISTS` (98.3 %)** — 813 via the search index, plus **12 live repositories the search
  index will not return at all**: `bogdanovich/renpho-mcp-server`, `dwahdany/eufylife-scale-mcp`,
  `gulshan614/jewellery-shop-management-system`, `kinti/a11y-toolkit`,
  `manojram7/srm_tpo_portfolio_project`, `mickeyzer/tariffsense`, `navapbc/ai-chatbot`,
  `opening-hours/opening_hours.js`, `ratsam93/jewelry-erp-platform`, `scottlogic/inferesg`,
  `setupad/salesagent`, `stevekravchenko/tariff-engine`.
  🔑 **`search/repositories` is a DISCOVERY channel, not an EXISTENCE oracle** — 12 false absences in one
  population, and `vendure-ecommerce/vendure` returns HTTP **422** to `repo:` while `ls-remote` returns
  `refs/heads/master` and a HEAD sha (`71-D5`).
- 🔴 **14 `UNREACHABLE` = 1.67 % of 839** — the first decay this KB has measured at full scale
  (`66-D3` applies: absent, private, renamed and mistyped are indistinguishable on this channel).
- ✅ **0 `EXISTS-EMPTY`** among the 26.

🔑 **DECAY IS OWNER-CLUSTERED, NOT SLUG-RANDOM. 7 of the 14 sit in just TWO owners:**
**`veristack-tech`** (4 — `face-recognition-api-{go,javascript,python,ruby}`, itself a polyglot naming
series) and **`mattbusel`** (3 — `apify-restricted-party-screen`, `hermes-counterparty`,
`us-restricted-parties`). The remaining seven are singletons (`drakep`, `enterprise-dna-os`,
`globussoft-technologies`, `liamles22`, `moisoforever-ai`, `theluckystrike`, `zhu-j-faceonlive`).
**Both multi-row owners return `total_count` 0 on `user:<login>` — the accounts are gone, and every row this
KB published from them went at once.**
📌 **A KB's decay exposure is its OWNER concentration, not its row count.** → `Pattern P71-5`.

## Added 2026-12-27 (pass 72) — the agentic-commerce agent tier read at the bytes: Apache-2.0 breaks MIT's six-plane streak, and one 136-repository series ships FOUR legal holders

> **Plane:** the nominated debt of pass 71 §9 — the **122 unread grants** of `Alpha-Park`'s
> `genpark-agentic-commerce` series — plus the genuine agent tier beside it. **Existence for every row
> below is `git ls-remote --symref` exit codes; every licence is READ FROM THE BYTES** on the
> **measured** `default_branch` (`raw.githubusercontent.com`, 200). ⚠️ **`curl -sI` was NOT used:** it is
> not a verification channel on this session (see `intel/trends.md` §10). `repos/{slug}` is **403 for the
> 21st consecutive pass**, so stars and push dates come from `search/repositories` and a **dash is printed
> rather than a number from memory** where that channel refuses (`69-D5`).

### The protocol tier — and the reason MIT lost this plane

| Agent / artefact | Repo | Licence (READ FROM BYTES) | ★ | Branch | Note |
|---|---|---|---|---|---|
| Universal Commerce Protocol | [Universal-Commerce-Protocol/ucp](https://github.com/Universal-Commerce-Protocol/ucp) | **Apache-2.0** — 11,358 B → `633e88218309` @ **8,383** | **3,576★** | `main` | 🥇 Google's UCP, announced at **NRF 2026**. **The plane's ceiling, and it is a specification.** |
| UCP samples | [Universal-Commerce-Protocol/samples](https://github.com/Universal-Commerce-Protocol/samples) | **Apache-2.0** — 11,358 B → `633e88218309` @ 8,383 | 244★ | `main` | Reference implementations. The tier a studio actually copies. |
| UCP conformance | [Universal-Commerce-Protocol/conformance](https://github.com/Universal-Commerce-Protocol/conformance) | **Apache-2.0** — 11,358 B → `633e88218309` @ 8,383 | 29★ | `main` | ⚠️ **29★ against the spec's 3,576 — the conformance suite is 1.2 % as attended-to as the spec.** |
| UCP Python SDK | [Universal-Commerce-Protocol/python-sdk](https://github.com/Universal-Commerce-Protocol/python-sdk) | **Apache-2.0** — 11,342 B → `633e88218309` @ 8,383 | 90★ | `main` | Same grant at a **different raw size** — the anchor holds. |
| UCP JS SDK | [Universal-Commerce-Protocol/js-sdk](https://github.com/Universal-Commerce-Protocol/js-sdk) | **Apache-2.0** — 11,358 B → `633e88218309` @ 8,383 | 50★ | `main` | — |
| Agentic Commerce Protocol | [agentic-commerce-protocol/agentic-commerce-protocol](https://github.com/agentic-commerce-protocol/agentic-commerce-protocol) | **Apache-2.0** — 10,947 B → `633e88218309` @ 8,383 | 1,622★ | `main` | OpenAI + Stripe. **411 B smaller raw, identical grant.** |
| Agent Payments Protocol | [google-agentic-commerce/AP2](https://github.com/google-agentic-commerce/AP2) | **Apache-2.0** — 11,359 B → `4c55fe322588` @ **8,384** | 3,310★ | `main` | 🔑 **The ONLY normalised-length departure in the tier, and it is ONE BYTE: `http://` → `https://`** in the Apache URL. |
| a2a-x402 | [google-agentic-commerce/a2a-x402](https://github.com/google-agentic-commerce/a2a-x402) | **Apache-2.0** — 11,357 B → `633e88218309` @ 8,383 | 577★ | `main` | Stablecoin/x402 payment extension. |
| Commerce agents | [anthropics/commerce-agents](https://github.com/anthropics/commerce-agents) | **Apache-2.0** — 11,358 B → `633e88218309` @ 8,383 | 3,627★ | `main` | — |
| Retail Agentic Commerce blueprint | [NVIDIA-AI-Blueprints/Retail-Agentic-Commerce](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce) | **Apache-2.0** — 11,348 B → `e065c33824ef` @ 8,383 | 94★ | `main` | 🔑 **Same normalised LENGTH as canonical, different fingerprint: the appendix is FILLED IN** — `[]`→`{}` and `Copyright [yyyy] [name of copyright owner]` → **`Copyright 2020 NVIDIA Corporation`**, in a blueprint pushed **2026-12-16**. ⚠️ Sample data is under a separate **NVIDIA Data License**, not Apache. |

### The MIT tier — smaller, individual, and outnumbered 11 to 6

| Agent / artefact | Repo | Licence (READ FROM BYTES) | ★ | Branch | Note |
|---|---|---|---|---|---|
| Trusted Agentic Commerce Protocol | [forter/trusted-agentic-commerce-protocol](https://github.com/forter/trusted-agentic-commerce-protocol) | **MIT** canonical — 1,062 B → `56959050891f` @ **1,020** | 179★ | `main` | Holder **Forter**. Agent-identity / trust signalling for merchants. |
| Agent Commerce Kit | [agentcommercekit/ack](https://github.com/agentcommercekit/ack) | **MIT** canonical — 1,091 B → `56959050891f` @ 1,020 | 157★ | `main` | Holder **Catena Labs, Inc. and contributors**. Identity + payments primitives. |
| commerce-agent-bench | [harukiseller-droid/commerce-agent-bench](https://github.com/harukiseller-droid/commerce-agent-bench) | **MIT** canonical — 1,090 B → `56959050891f` @ 1,020 | 96★ | `main` | 🥇 **An evaluation harness for commerce agents — the only benchmark this KB has found on the plane.** |
| agentic-commerce skills/plugins | [OrcaQubits/agentic-commerce-skills-plugins](https://github.com/OrcaQubits/agentic-commerce-skills-plugins) | **MIT** canonical — 1,103 B → `56959050891f` @ 1,020 | 44★ | `main` | Skill bundle. Contrast with the `Alpha-Park` series below: **same object class, complete grant.** |
| Wocart | [bighadj22/Wocart](https://github.com/bighadj22/Wocart) | **Apache-2.0** — 11,358 B → `633e88218309` @ 8,383 | 451★ | `main` | An individual publishing under **Apache**, against `70-R4`'s split. **Named rather than smoothed.** |

### The `Alpha-Park` / GenPark series — 136 repositories, 8 bodies, 4 holders, 61.0 % incomplete

**All 136 probed at 6 spellings on the measured `default_branch`. All 136 default to `main`. All 136 carry a
`LICENSE` at the FIRST spelling — the no-grant rate INSIDE the series is 0.0 %.** Representative rows:

| Repo (representative of its template) | Licence (READ FROM BYTES) | n of 136 | Holder named in the file | Verdict |
|---|---|---|---|---|
| [Alpha-Park/genpark-agentic-commerce-rma-reverse-logistics-triage-skill](https://github.com/Alpha-Park/genpark-agentic-commerce-rma-reverse-logistics-triage-skill) | 🔴🔴 **TRUNCATED MIT** — 643 B → `0326f6675abd` @ **559** (canonical 1,020) | **52** | `GenPark AI` | ⛔ **DO NOT IMPORT — the entire final paragraph is deleted: warranty disclaimer AND liability limitation.** |
| [Alpha-Park/genpark-agentic-commerce-recurring-billing-proration-midcycle-amendment-skill](https://github.com/Alpha-Park/genpark-agentic-commerce-recurring-billing-proration-midcycle-amendment-skill) | 🔴🔴 **APACHE NOTICE ONLY** — 827 B → `eb757686f78d` @ **241** | **30** | `GenPark Inc.` | ⛔ **GRANTS NOTHING. This is the Apache "how to apply" header, not the licence: no permission grant, no patent grant, no terms — the licence is incorporated by URL and never shipped.** |
| [Alpha-Park/genpark-agentic-commerce-whop-creator-membership-engine-skill](https://github.com/Alpha-Park/genpark-agentic-commerce-whop-creator-membership-engine-skill) | 🔴 **ONE-LINE-DISCLAIMER MIT** — 695 B → `7472681ecd15` @ **623** | **1** | `GenPark AI` | ⛔ A **third** truncation species: the disclaimer is cut to `THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND.` and the liability clause is gone. |
| [Alpha-Park/genpark-agentic-commerce-warehouse-slotting-cube-utilization-skill](https://github.com/Alpha-Park/genpark-agentic-commerce-warehouse-slotting-cube-utilization-skill) | ✅ **MIT canonical** — 1,113 B → `56959050891f` @ 1,020 | **30** | `GenPark AI` | Complete. **Same series, same month, same account — a complete grant.** |
| [Alpha-Park/genpark-agentic-commerce-freight-port-congestion-rerouting-skill](https://github.com/Alpha-Park/genpark-agentic-commerce-freight-port-congestion-rerouting-skill) | ✅ **MIT canonical** — 1,138 B → `56959050891f` @ 1,020 | **12** | `GenPark Inc.` | Complete, **different holder**. |
| [Alpha-Park/genpark-agentic-commerce-ucp-catalog-resolver-skill](https://github.com/Alpha-Park/genpark-agentic-commerce-ucp-catalog-resolver-skill) | ✅ **MIT canonical** — 1,071 B → `56959050891f` @ 1,020 | **5** | **`AlphaPark Inc.`** | 🔑 **The ONLY template that leaves the commerce slice** — 9 further instances outside it. |
| [Alpha-Park/genpark-agentic-commerce-dynamic-escrow-milestone-releaser-skill](https://github.com/Alpha-Park/genpark-agentic-commerce-dynamic-escrow-milestone-releaser-skill) | ⚠️ **MIT + 138 B** — 1,214 B → `0b57af22fe58` @ **1,158** | **5** | **`GenPark AI Research`** | Complete MIT; the surplus is a **contact block inside the notice**, carrying a typo'd URL (`llinkedin.com`). |
| [Alpha-Park/genpark-agentic-commerce-intent-cart-checkout-skill](https://github.com/Alpha-Park/genpark-agentic-commerce-intent-cart-checkout-skill) | ✅ **MIT canonical** — 1,088 B → `56959050891f` @ 1,020 | **1** | `GenPark AI` (**no `www.`**) | Complete. The holder string differs from the 52-row template **by three characters**. |

🔑 **FOUR HOLDER ENTITIES IN ONE SERIES, measured over all 136:** `GenPark AI` **84** · `GenPark Inc.`
**42** · `GenPark AI Research` **5** · `AlphaPark Inc.` **5**. **A studio vendoring from this series cannot
say which entity granted it anything**, and the account is named a fifth thing (`Alpha-Park`).
📌 **61.0 % (83 of 136) carry an incomplete grant; 39.0 % (53) are complete canonical MIT.** → `Pattern P72-1`.

### The boundary, and the one body that crosses it

⚠️ **Outside the commerce slice the estate is not badly licensed — it is UNLICENSED.** Of **100**
non-commerce `genpark-*` repositories drawn by stride in code, **81 (81.0 %) carry NO grant file at any of
6 spellings**, against **0 of 136 inside**. The 123-byte specimen below is the sharpest object on the plane:

| Repo | Licence (READ FROM BYTES) | n | Verdict |
|---|---|---|---|
| [Alpha-Park/genpark-agent-context-dynamic-compressor-skill](https://github.com/Alpha-Park/genpark-agent-context-dynamic-compressor-skill) | 🔴🔴🔴 **123 B**, norm **79** — `96f43b8ced80` | **4** | ⛔⛔ **THE GRANT SENTENCE ENDS IN A LITERAL ELLIPSIS:** `Permission is hereby granted, free of charge, to any person obtaining a copy...` **This is a PREVIEW of a licence, not a licence. It conveys nothing.** |
| [Alpha-Park/genpark-screen-context](https://github.com/Alpha-Park/genpark-screen-context) | ✅ **MIT canonical** — 1,071 B → `56959050891f` @ 1,020 | **9** | Holder **`AlphaPark Inc.`** — the crossing template. Branch is **`master`**, not `main`. |
| [Alpha-Park/genpark-hub](https://github.com/Alpha-Park/genpark-hub) | ✅ **MIT canonical** — 1,080 B → `56959050891f` @ 1,020 | **1** | Holder **`GenPark (AlphaPark Inc)`** — a **fifth** holder spelling, outside the series. |

### Corrections and limits for this section

- 🔴 **`72-D1`, found by cross-reading this pass's own instruments:** the 6-spelling set is
  **CASE-SENSITIVE** and has no lowercase form. It reported *no grant at 6 spellings* for
  **`woocommerce/woocommerce`**, whose `license.txt` this very pass had already fetched as its channel
  control (**200, 19,288 B**), and for **`MentionNetwork/awesome-agentic-commerce`** (`license`, 7,048 B).
  **2 of 3 no-grant verdicts in the on-plane set were FALSE.** ✅ **Containment measured before publication:
  0 of 136 inside the series and 0 of the 10 re-probed of the 81 outside are affected** — the boundary
  figures above stand.
- ⚠️ **`vendure-ecommerce/vendure` stars and push date remain UNREAD** (`71-G3` reproduced, **422** to
  `repo:` while `ls-remote` returns `refs/heads/master`). **A dash, not a number from memory.**
- ✅ **The MIT anchor did not move for an EIGHTH plane** — `56959050891f` @ 1,020 across raw
  1,062 · 1,071 · 1,078 · 1,088 · 1,090 · 1,091 · 1,103 · 1,113 · 1,138 B, confirmed against an
  out-of-corpus control (`facebook/react`, 1,088 B).
- 🆕 **A SECOND anchor is recorded this pass:** canonical **Apache-2.0** is `633e88218309` @ **8,383**,
  reproduced across **8 artefacts and 4 distinct raw sizes** (10,947 · 11,342 · 11,357 · 11,358 B).

## Added 2026-12-27 (pass 73) — the agent tier read at the grant, not the badge: twelve rows whose licence body was fetched this pass

> **Every row below has its grant READ FROM THE BYTES** on its **measured** default branch, normalised by
> `compose/code/p65-right-to-repair/grant_fingerprint.py` (self-test **7/7**, asserted before the corpus),
> and reported as `fingerprint @ normalised-length`. Stars and push dates come from batched `repo:` queries
> on `search/repositories`; **where the channel refuses, the cell is a dash, never a number from memory**
> (`72-G3`). 🔴 **`curl -sI` was NOT used** — it returns the proxy's `200 Connection Established` followed
> by `403 Forbidden` for github.com on this session (`181-R1`, re-probed at seal time), and **403 is not
> non-existence**.

### The arrivals — agentic-commerce agent kits, grants read

| Agent | Grant, READ | ★ | Branch | Last push | What it is |
|---|---|---|---|---|---|
| [anthropics/commerce-agents](https://github.com/anthropics/commerce-agents) | ✅ **Apache-2.0 canonical** — 11,358 B → `633e88218309` @ **8,383** | **3,627** | `main` | 2026-12-11 | 🥇 **The largest agent-tier arrival this KB has recorded.** Reference blueprint for shopping and merchant agents, with worked examples across retail, commerce, telecom and entertainment. ⚠️ **Trade trackers reported 555★ and 2,518★ for this repository in the same week; both are stale — 3,627 is read.** |
| [NVIDIA-AI-Blueprints/Retail-Agentic-Commerce](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce) | **Apache-2.0** — 11,348 B → 🔴 **`e065c33824ef`** @ **8,383** | 94 | `main` | 2026-12-16 | Reference implementation of **ACP + UCP** with checkout negotiation under merchant control; Docker Compose, sample catalogue, protocol-activity panels. 🔑 **Its fingerprint differs from canonical Apache-2.0 at the SAME normalised length: the whole difference is `"[]"` → `"{}"` in the appendix** (see `intel/trends.md` pass 73 §3). ⚠️ **`72-G4` reproduced: the SAMPLE-DATA licence beside it is still unread.** |
| [google-agentic-commerce/a2a-x402](https://github.com/google-agentic-commerce/a2a-x402) | ✅ **Apache-2.0 canonical** — 11,357 B → `633e88218309` @ 8,383 | **577** | `main` | 2026-12-23 | Agent-to-agent payments extension (x402) from Google's agentic-commerce org. **Apache, with its express patent grant — the institution pattern `70-R4` predicts.** |
| [bighadj22/Wocart](https://github.com/bighadj22/Wocart) | ✅ **Apache-2.0 canonical** — 11,358 B → `633e88218309` @ 8,383 | 451 | `main` | 2026-12-24 | Agent-facing cart/commerce tooling. One of only **two** non-institutional Apache rows in this batch. |
| [apify/apify-mcp-server](https://github.com/apify/apify-mcp-server) | ✅ **MIT canonical** — 1,062 B at **`LICENSE.md`** → `56959050891f` @ 1,020 | **22,755** | `master` | 2026-12-27 | MCP server over Apify's scraping actors — the **price/catalogue-ingestion** leg of a retail agent. 🔴 **Note the branch (`master`) and the spelling (`LICENSE.md`): a `main` + `LICENSE` probe finds neither.** |
| [sthamann/awesome-open-commerce](https://github.com/sthamann/awesome-open-commerce) | ✅ **MIT canonical** — 1,129 B → `56959050891f` @ 1,020 | 492 | `main` | 2026-12-21 | Curated index of open commerce projects. **Useful as a discovery seed, not as evidence** — a listicle's licence column is the thing this KB has refuted four passes running. |
| [nexscope-ai/eCommerce-Skills](https://github.com/nexscope-ai/eCommerce-Skills) | ✅ **MIT canonical** — 1,067 B → `56959050891f` @ 1,020 | 1,943 | `main` | 2026-12-04 | Packaged e-commerce agent skills. |
| [feichanggege/ecommerce-visual-copywriting-skill](https://github.com/feichanggege/ecommerce-visual-copywriting-skill) | ✅ **MIT canonical** — 1,096 B → `56959050891f` @ 1,020 | 1,958 | `main` | 2026-12-22 | Product-imagery and copy generation as an agent skill. |
| [asgard-ai-platform/mcp-shopline](https://github.com/asgard-ai-platform/mcp-shopline) | ✅ **MIT canonical** — 1,075 B → `56959050891f` @ 1,020 | 22 | `main` | 2026-12-15 | MCP server for **SHOPLINE**, the APAC/SEA storefront platform. 🔑 **The only APAC-platform agent connector in this tier.** |
| [alsk1992/CloddsBot](https://github.com/alsk1992/CloddsBot) | ✅ **MIT canonical** — 1,065 B → `56959050891f` @ 1,020 | 3,203 | `main` | 2026-12-11 | Conversational shopping bot. |

✅ **THE MIT ANCHOR DID NOT MOVE FOR A NINTH PLANE** — `56959050891f` @ 1,020 across raw **1,062 · 1,065 ·
1,067 · 1,075 · 1,096 · 1,129** B in this batch alone, every byte of the spread being the copyright line.
✅ **The Apache-2.0 anchor `633e88218309` @ 8,383 is confirmed across raw 11,357 and 11,358 B.**

### 🔴 THE AUDIT ROWS — repositories this KB already publishes whose grant does NOT say what the badge says

| Agent | Badge | Grant, READ FROM THE BYTES | ★ | What a studio must know |
|---|---|---|---|---|
| [agentcentral-to/agent-central-mcp](https://github.com/agentcentral-to/agent-central-mcp) | **MIT** (GitHub) · **MIT** (this KB, 2 files) | 🔴🔴 **`473b6f26042d` @ 1,020** — an MIT licence in which **every one of 7 occurrences of "Software" is "Metadata"** and **"Software" appears ZERO times** | 7 | ⛔ **THE GRANT DOES NOT COVER THE SOFTWARE.** It conveys rights to *"the Metadata"*. This is an **MCP server**; its code is not metadata. **Badge, filename, raw size (1,069 B, inside the canonical range), this KB's own rows, GitHub's classifier AND the normalised length (1,020 = canonical) all pass it. Only the fingerprint fails it.** → `Pattern P73-2`. |
| [visa/trusted-agent-protocol](https://github.com/visa/trusted-agent-protocol) | `NOASSERTION` | ⛔ **NOT AN OPEN-SOURCE LICENCE** — `LICENSE.md`, 398 B, normalised **398 B**: *"By using, downloading, or installing this code, you agree to the terms and conditions contained in the Visa Developer Center Terms of Use… If you do not agree to such terms, do not download, use or install this code."* | **229** | ⛔ **Cloning it is acceptance of Visa's Developer Center Terms.** It sits in **eight rows across four files of this KB and not one of them says so.** `NOASSERTION` reads as *unclassified*; it is not. |
| [Augmented-Nature/PubChem-MCP-Server](https://github.com/Augmented-Nature/PubChem-MCP-Server) | `NOASSERTION` | ⛔ **RESERVED** — 383 B, normalised 343 B: *"view and use… for personal, non-commercial purposes only. Redistribution, sublicensing, modification, or commercial use… is strictly prohibited without prior written permission."* | 49 | ⛔ **Not usable in a client deliverable at any price.** |
| [Alpha-Park/genpark-agent-context-dynamic-compressor-skill](https://github.com/Alpha-Park/genpark-agent-context-dynamic-compressor-skill) | `NOASSERTION` | 🔴 **VACUOUS** — 123 B raw, normalised **79 B**: the grant sentence ends in a literal **ellipsis** — *"Permission is hereby granted, free of charge, to any person obtaining a copy..."* | 0 | **Pass 72's ellipsis specimen, now located INSIDE this KB's own published corpus.** Holder `GenPark AI`. |
| [NBrain-Studio/nbrain-gs1-pharma-supply-mena](https://github.com/NBrain-Studio/nbrain-gs1-pharma-supply-mena) | `NOASSERTION` · **MIT in this KB** | 🔴 **VACUOUS — normalised 0 B.** `MIT License` plus a copyright line, 115 B raw. **No grant text of any kind.** | 0 | **This KB says MIT in `agents/top.md` and `agents/trending.md`. Nothing conveys.** |

### Corrections and limits for this section

- 🔴 **`73-D4`, and it governs every "no licence" figure this KB has ever published:** a parallel licence
  census **records a dropped request as a licence absence**. The 12-spelling set (at `-P 12`) reported
  **446** absences while the **six**-spelling set — a strict **subset** of those spellings, same population
  — reported **432**. All **31** in the impossible difference returned **200** on a serial re-probe,
  **29 at the first spelling**, and they include `apache/superset`, `qdrant/qdrant`, `run-llama/llama_index`
  and `matomo-org/matomo`. ✅ **An absence is now published only after a retrying re-probe.**
- 🔴 **`73-D3`: the species classifier in this pass's own code was wrong on 11 of 19 verdicts (57.9 %)**
  before it was corrected, and it was caught by cross-reading the generated table against a hand-read
  (`70-R5`, fifth consecutive pass). **Both partitions are published; v1 is kept unpatched.**
- ⚠️ **`73-G3` — `vendure-ecommerce/vendure`'s stars and push date remain UNREAD** (`71-G3` reproduced,
  **fourth** consecutive pass: **422** to `repo:` while `ls-remote` returns `refs/heads/master`).
  **A dash, not a number from memory.**
- 🔴 **`search/repositories` is PERMISSION-SCOPED on this session and its refusal message is a disjunction.**
  `repo:facebook/Ax` returns **422** — *"cannot be searched either because the resources do not exist **or
  you do not have permission to view them**"* — while `ls-remote` returns **exit 0**. The same holds for
  `pytorch/torchrec`, `great-expectations/great_expectations`, `xuri/excelize` and `ever-co/ever-gauzy`.
  **Five repositories this KB publishes are search-refused, not absent.** A control (`gmilano/pass30-negative-control-abc`)
  is 422 **and** `ls-remote` 128, so the pair discriminates.

---

## Added 2026-12-27 (pass 74) — the agent tier read at the GRANT, with the covering-noun probe this KB lacked: four canonical MIT at the identical fingerprint, one noncommercial licence badged `NOASSERTION`, and one 174★ agent with no grant at all

**Method.** Existence by **`git ls-remote --symref` EXIT CODE**, read on its own line and never through a
pipe (`Pattern P72-6`). ⚠️ **`curl -sI` was re-probed at seal time and returns `HTTP/1.1 403 Forbidden`
behind a `200 Connection Established` for every GitHub URL on this session, so the task brief's
instruction to verify URLs that way was deliberately not followed** — it cannot distinguish a live
repository from a dead one. Stars and push dates come from **batched `repo:` on `gh api
search/repositories`**; **every licence below was FETCHED from `raw.githubusercontent.com` and NORMALISED**
with the committed `compose/code/p65-right-to-repair/grant_fingerprint.py` — **the badge was not trusted
anywhere in this table**, and in two rows the badge is wrong. Negative control
`gmilano/pass74-negative-control-xyz` returns **rc=128** against **rc=0** for every live row, so the pair
discriminates. Instrument: `compose/code/p74-covering-noun/verify_new.sh`.

| Agent / repo | License **(read, not badged)** | ★ | Last push | Normalised grant | What it is |
|---|---|---|---|---|---|
| [spurtcommerce/spurtcommerce](https://github.com/spurtcommerce/spurtcommerce) | **MIT** — canonical | 288 | 2026-12-24 | **1,020 B · `56959050891f`** | B2C **and** B2B commerce "for developers **and AI agents**"; TypeScript. Default branch is **`master`**, not `main`. |
| [ziguishian/MxPage](https://github.com/ziguishian/MxPage) | **MIT** — canonical | 614 | 2026-12-02 | **1,020 B · `56959050891f`** | AI e-commerce image workbench: listing hero images, detail pages, batch image translation, **LangGraph agent**. Windows/macOS, bring-your-own model API. |
| [linbei0/EcomGen](https://github.com/linbei0/EcomGen) | **MIT** — canonical | 291 | 2026-12-13 | **1,020 B · `56959050891f`** | **Local-first** AI e-commerce image suite for individual sellers; storyboarding agent. |
| [KaelLee335/enterprise-support-agent-v2](https://github.com/KaelLee335/enterprise-support-agent-v2) | **MIT** — canonical | 150 | 2026-12-07 | **1,020 B · `56959050891f`** | Full-stack Python **after-sales** agent: FastAPI, PostgreSQL + **pgvector**, LangChain. The returns tier pass 68 censused, as a running agent. |
| [kangise/ecommerce-ai-skills](https://github.com/kangise/ecommerce-ai-skills) | **CC0-1.0** — deed read | 146 | 2026-12-21 | 5,936 B · `546cd391e9f1` | Cross-border e-commerce knowledge base "read by people and installed by agents"; trilingual skills. **A public-domain dedication, not a software licence** — there is no patent grant and no warranty disclaimer to rely on. |
| [omnimux-ai/omnimux-client](https://github.com/omnimux-ai/omnimux-client) | **AGPL-3.0** — body read | 187 | 2026-12-27 | 28,315 B · `a36ebfd50559` | Local AI video studio for product videos and UGC ads. 🔴 **Network copyleft: a studio hosting this for a client triggers §13.** |
| [WangWeiqiang-UCAS/E-commerce-Smart-Agent](https://github.com/WangWeiqiang-UCAS/E-commerce-Smart-Agent) | 🔴 **NO GRANT FILE** — 404 on **eight** spellings | 174 | 2026-12-14 | — | LangGraph + FastAPI e-commerce agent framework, RAG knowledge base through to a returns workflow. **174 stars and nobody has granted anything.** Not adoptable. |
| [jlcglobal/jlc-global-ozon-auto-listing](https://github.com/jlcglobal/jlc-global-ozon-auto-listing) | 🔴 **PolyForm Noncommercial 1.0.0** — badged **`NOASSERTION`** | 139 | 2026-12-27 | 2,949 B · `231d88966516` | Ozon / Wildberries / Yandex cross-border listing automation, commission accounting, CLI. 🔴 **NOT OPEN SOURCE** — a noncommercial licence fails the OSD. **A studio cannot use this on a paid engagement at all.** |

🔑 **FOUR OF THE EIGHT NORMALISE TO THE IDENTICAL FINGERPRINT `56959050891f`** — the same twelve hex
characters carried by **695** other repositories in this KB's own corpus and, as pass 74 also measured, by
**seven** repositories this KB had recorded as having a **10-byte** grant. **That is what a licence
identity looks like when it is read instead of inferred:** four different authors, four different copyright
lines, four raw sizes spanning **1,064–1,163 B**, and **one grant**.

🔴 **AND THE BADGE IS WRONG IN BOTH DIRECTIONS IN THE SAME TABLE.** `jlc-global-ozon-auto-listing` is
badged **`NOASSERTION`** — GitHub's *"nobody classified this"* — and is in fact a **named, published,
noncommercial licence** that forbids the only use a studio has for it. `E-commerce-Smart-Agent` is badged
**`NONE`** and that one is accurate. **`NOASSERTION` is not a synonym for `NONE`, and this pass is the
second (`73-P2`) in which reading the file changed the commercial answer.**

### The covering-noun probe, and what it says about this tier

Pass 73 nominated a bar: **at least 3 of the 941 repositories** sitting on a shared normalised grant length
carry a **covering-noun substitution** (an MIT licence whose every *Software* reads *Metadata*), proving
`agentcentral-to/agent-central-mcp` is a **class**. **`74-P1` is REFUTED: exactly 1.** 🔑 **The KB wrote a
941-repository floor around a sample of one, and its own corpus says one-off.** **Noise series #307.**

⚠️ **Bound, stated so the refutation is not over-read:** the method only sees a narrowed grant that
**collides with another body's length**. A noun swap landing on a length of its own is invisible **by
construction**. **The covering-noun class outside the collision set is unmeasured**, and `74-P1` must never
be quoted as *"there is only one narrowed grant in retail."*

### Gaps and corrections of this pass

- 🔴 **`74-G1` — `Reyanda/uknpm` and `jherbykyle/textileCrystR` grant NOTHING, anywhere this pass could
  reach.** Both return **404 on all four `.md` spellings**; their entire `LICENSE` is `YEAR:` +
  `COPYRIGHT HOLDER:`. **2 of the 9 are genuinely grant-less; the other 7 are canonical MIT.**
- 🔴 **`74-D5` — `oms-erp` IS NOT PUBLISHED HERE.** A trade aggregator named it as *"Java order management
  and ERP for omni-channel retail, Apache-2.0, 354★."* `search/repositories` returns **ZERO items** and
  `ls-remote` is **128** at the guessed owner. **A 404 is not a finding.**
- ⚠️ **`74-G2` — two `CC0-1.0` badges in this pass differ by 158 normalised bytes over 9 edits**
  (`kangise/ecommerce-ai-skills` 5,936 B vs `0xNyk/awesome-agent-cortex` 6,094 B), both opening
  `CC0 1.0 Universal / Statement of Purpose`. **The CC0 variant space is UNMEASURED.**
- ⚠️ **`73-G3` — `vendure-ecommerce/vendure`'s stars and push date remain UNREAD**, **fifth** consecutive
  pass (**422** to `repo:`, live on `ls-remote`). **A dash, not a number from memory.**
- 🔴 **`73-G9` PAID IN THE ROWS AT LAST:** `visa/trusted-agent-protocol` **is not open source**, and this
  pass says so in every file that carries it rather than only in the trends prose.

## Added 2026-12-27 (pass 75) — the agent tier at the GRANT, plus the repository pass 74 published as a phantom and the "checkout agent" that mounts a filesystem

**Every licence below was FETCHED and NORMALISED this pass on the MEASURED default branch**
(`compose/code/p75-year-residue/verify_new.sh`), never read from a badge. Existence by
`git ls-remote --symref` **exit code read on its own line**; ⚠️ **`curl -sI` is 403 for every GitHub URL on
this session and was deliberately not used.** **41 repositories cleared the sweep bar** (≥ 100★, pushed
within 30 days); **16 are not already published at `71f9c4d`**, gated against **1,869** published slugs by
the committed `p71-sharded-farm/slugs_at_ref.sh`; **6 are genuinely commerce** — `75-P7` **HIT exactly at
its bar of 6**.

| Agent / Engine | Repo | License **(body read)** | ★ | Push | Normalised grant | What it does |
|---|---|---|---|---|---|---|
| Filtmall Shopping Skill | [filtalgo/Filtmall-Shopping-Skill](https://github.com/filtalgo/Filtmall-Shopping-Skill) | **Apache-2.0** canonical, in `LICENSE.txt` | 1,282 | 2026-12-27 | **8,383 B** · `633e88218309` | Agent-native shopping skill aimed at verifiable same-product price comparison. The highest-starred genuinely-new commerce agent this pass. |
| Agent-to-merchant payments | [Snaplii-Inc/agent-to-merchant-payments](https://github.com/Snaplii-Inc/agent-to-merchant-payments) | **Apache-2.0** canonical | 807 | 2026-12-23 | **8,383 B** · `633e88218309` | A payment rail for agent-initiated purchases — the same problem AP2 and x402 address, from a merchant-acquirer angle. Used in this pass as the canonical Apache-2.0 reference body. |
| Sealeap e-commerce skills | [xjli360/sealeap-ecommerce-skills](https://github.com/xjli360/sealeap-ecommerce-skills) | **MIT** canonical | 211 | 2026-12-06 | 1,020 B · `56959050891f` | 198 agent skills for Shopify, Etsy, eBay and TikTok Shop. A marketplace-operations skill pack, not an engine. |
| E-commerce video skills | [xianyu110/ecommerce-video-skills](https://github.com/xianyu110/ecommerce-video-skills) | **MIT** canonical | 226 | 2026-12-23 | 1,020 B · `56959050891f` | 12 short-video commerce skills (hook, selling points, script). Chinese-language; the listing-content layer for social commerce. |
| E-commerce visual skills | [dlazy-ai/ecommerce-skills](https://github.com/dlazy-ai/ecommerce-skills) | **MIT** canonical | 116 | 2026-12-21 | 1,020 B · `56959050891f` | 26 composable skills for e-commerce visual production. Pairs with the row above; both are prompt-layer, not code-layer. |
| Open Supermarkets | [abracadabra50/open-supermarkets](https://github.com/abracadabra50/open-supermarkets) | **MIT** canonical | 161 | 2026-12-24 | 1,020 B · `56959050891f` | CLI, **MCP server** and skills for supermarket catalogues and search. The only new row that is grocery-specific, and the only one exposing a typed tool surface. |
| OMS / omni-channel ERP | [FJ-OMS/oms-erp](https://github.com/FJ-OMS/oms-erp) | **Apache-2.0** canonical, read on `main` **and** `master` | **1,937** | 🔴 **2025-12-24** | **8,383 B** · `633e88218309` | Java order-management + WMS + SAP-finance middle platform for omni-channel retail. 🥇 **This is the repository pass 74 published as a phantom (`74-D5`) after probing five GUESSED owners.** It exists, it is permissive — **and its last push is over a year old.** |
| Desktop web-action agent | [WeWorker/WeWorker](https://github.com/WeWorker/WeWorker) | ⚠️ **Apache-2.0 VARIANT** — 127 normalised bytes and 18 edits from canonical | 1,150 | 2026-12-25 | ⚠️ **8,256 B** · `fe9ed232d394` | Desktop agent that takes real actions on websites, so it reaches storefronts that expose no API. **Published with the licence caveat attached**: two inserted articles in §1, one synonym in §4(d), and a trimmed APPENDIX — see `intel/trends.md` pass 75 §9. **No edit observed narrows the grant; whether §4(d)'s change alters a term is not adjudicated here.** |

### 🔴 Named here and NOT published as retail agents

- 🥇 **`stencil-hq/ovnfs` (399★, MIT canonical 1,020 B) — the homograph of this pass.** It answered a
  `checkout agent` query with *"Checkouts for agents"*; the next sentence of its README is *"isolated,
  copy-on-write views of any folder, a git repository or not… NFSv3 on macOS, FUSE on Linux."*
  **`checkout` is a homograph between retail and version control.** A studio shortlisting on the first
  sentence would ship a filesystem.
- `castacks/AirStack` (103★, `BSD-3-Clause-Clear`, 1,493 B normalised) — robotics sim-to-real, matched on
  *"agent-native"*. Not commerce.
- Three general agent catalogues, **named but not published as agents**, because a curated list is not an
  agent and a star count is not relevance: `ashishpatel26/500-AI-Agents-Projects` (41,499★, MIT canonical) ·
  `AgriciDaniel/claude-seo` (37,066★, MIT canonical) · `0xNyk/awesome-agent-cortex` (245★, **CC0-1.0,
  6,094 B** — see `intel/trends.md` pass 75 §10, where it closes `74-G2`).
- `team-telnyx/ai` (244★) · `Hash-7777/HashCortX` (225★) · `marcopesani/mcp-server-serper` (172★) ·
  `nazmijavier/uistacks` (144★) — general agent/dev tooling, all MIT canonical, none commerce-specific.

### 🪦 Corrections this pass makes to rows published in earlier passes

- 🔴 **`75-D5` — pass 74's `jherbykyle/textileCrystR` row calls its `LICENSE` *"a 52 B template stub… an
  unfilled field."*** **It is a FILLED field, filled exactly as CRAN requires.** The R convention writes
  `YEAR:` / `COPYRIGHT HOLDER:` **by mandate**, and declares the grant in `DESCRIPTION` as
  `License: MIT + file LICENSE`. **Probed this pass: 9 of 9 R repositories return HTTP 200 on `DESCRIPTION`
  and all nine read `MIT + file LICENSE`** — `textileCrystR` and `Reyanda/uknpm` included.
- 🔴 **`74-G1` is REFUTED.** Those two repositories were published as granting *"NOTHING, anywhere this pass
  could reach."* This pass reproduced the 404 across **24** licence spellings and then found the grant
  declaration in a file that is not named like a licence. **The absence was a property of the probe's
  vocabulary.**
- ⚠️ **`74-D5` is REVERSED** (`75-D3`): see the `FJ-OMS/oms-erp` row above. The aggregator's **star count
  was wrong by 5.5×** and its **licence was right** — both halves needed checking separately.

### 🪦 Declared gaps of this pass, carried forward

- 🔴 **`75-G3` — the `LICENSES/` directory convention is UNPROBED** across this KB's 1,418-body corpus.
  Found by accident on `openfoodfacts/openfoodfacts-python`, whose entire `LICENSE` is the 16-byte string
  `LICENSES/MIT.txt`; the real grant is **1,096 B at `LICENSES/MIT.txt`**, fingerprint `35bb05518f59`.
  **1 of 1 probed. Prevalence unknown.**
- 🔴 **`75-G4` — `WeWorker/WeWorker`'s §4(d) word substitution is characterised, not adjudicated.**
- ⚠️ **`73-G3` — `vendure-ecommerce/vendure`'s stars and push date remain UNREAD**, **sixth** consecutive
  pass (**422** to `repo:`, live on `ls-remote`). **A dash, not a number from memory.**
- 🔴 **`72-G4` reproduced a FOURTH pass, now with the probe set printed:** the NVIDIA retail blueprint's
  `LICENSE` is canonical Apache-2.0 (11,348 B raw / **8,383 B** normalised) and **`data/LICENSE`,
  `data/LICENSE.md`, `DATA_LICENSE.md`, `LICENSE.md` and `NOTICE` are all 404.** The sample-data terms are
  not in the repository under any licence filename probed.
- 🔴 **`visa/trusted-agent-protocol` is NOT OPEN SOURCE** (`73-G9`), carried into this pass's rows unchanged.

---

## Pass 76 (2026-12-27) — the agent tier, re-fingerprinted by a gate that had been deleting the grant

**Fourteen new agent/commerce repositories verified this pass** are tabled in `agents/trending.md` under
`2026-12-27 — pass 76`, with existence by `git ls-remote --symref` exit code, licence body over 8 spellings ×
2 branches, and fingerprint by the gate **patched this pass**. They are not repeated here; what belongs here
is what the patch does to **every row already in this file**.

### 🔴 EVERY APACHE-2.0 AND GPL ROW IN THIS FILE CARRIES A FINGERPRINT COMPUTED WITHOUT ITS GRANT CLAUSE

The committed gate's `_TITLE` regex was unbounded on **both** ends. A regex whose only job is to drop a
**title line** was dropping any line whose text up to the word *licence/license* used only letters, digits,
spaces, dots and hyphens — **however long, and whatever it said afterwards**. Measured over this KB's own
1,418-body census:

| clause the unbounded regex deleted | bodies | share of the 583 affected |
|---|---|---|
| Apache-2.0 **"2. Grant of Copyright License"** | **287** | 49.2 % |
| Apache-2.0 **"3. Grant of Patent License"** | **287** | 49.2 % |
| Apache-2.0 `"AS IS" BASIS` disclaimer | 271 | 46.5 % |
| Apache-2.0 *"may not use this file except in compliance"* | 270 | 46.3 % |
| GPL operative `this License` clause | 182 | 31.2 % |
| **lost at least one of the five** | **480 of 583** | **82.3 %** |

**The gate's docstring promises *"what survives is the GRANT and the warranty disclaimer"*. For 287 bodies it
was deleting the clause headed *Grant of Copyright License*.** 1,021 distinct lines were being deleted,
18,876 deletions in total across 583 bodies; **148 bodies lost 70 or more lines each** — the whole operative
body of GPL-3.0 or Apache-2.0.

**Consequence for every table in this KB, stated plainly:** canonical Apache-2.0 normalises to
**`633e88218309` @ 8,383 B** before this pass and **`406b7e107ef1` @ 9,713 B** after it. **169 of the 254
fingerprints this KB has published (66.5 %) no longer correspond to any body in its own corpus.** Rows are
**not** retyped from memory (`75-D5`: 4 of 9 hand-typed rows were wrong against 0 of 100 generated ones);
the mapping is regenerable from `compose/code/p76-title-bound/recensus.tsv` at any time. **Noise series #334.**

### What this does NOT change

- **MIT is untouched.** Canonical MIT is `56959050891f` @ 1,020 B under both gates: an MIT body's only
  `licen[cs]e` line is its title, and the title is short at both ends. Every MIT row in this file stands.
- **No body ENTERED the 0 B class**, and this is arithmetic rather than a result: a bound can only **keep**
  lines the unbounded form deleted, so normalised length is monotonically non-decreasing. Stated in the seal
  before the probe so it could not be claimed as a finding.

### 🔴 `inventory` RETIRED AS A RETAIL WORD, after `checkout` (`75-D4`)

Of the sweep's `inventory agent` hits, **8 are AI-agent inventories** — registries of which agents run in an
enterprise — and **none is retail**: `Atomburstofficial/geiger` (174★),
`HarshShah0203/homedex` (79★), `DeepAgentLabs/agenticops-control-tower` (60★),
`microsoft/copilot-agent-inventory-samples` (30★), `trustabl/shadow-ai` (27★),
`den-vasyliev/agentregistry-inventory` (27★), `Defend-AI-Tech-Inc/agent-discover-scanner` (24★),
`tonbistudio/hermes-my-skills` (19★). **2 of 10 hits on a shelf-stock query were about shelves.**
⇒ `Pattern P76-4`. **Noise series #335.**

### Carried, unpaid

- ⚠️ **`apache/ofbiz`'s GitHub last push still reads 2020-04-27 at 804★** — a property of the **MIRROR**, not
  the project, which develops on Apache infrastructure. **The cadence on Apache's own infrastructure was NOT
  checked this pass either** (carried, **5th pass**).
- 🔴 **`visa/trusted-agent-protocol` is NOT OPEN SOURCE** (`73-G9`), carried into this pass's rows unchanged.
- 🔴 **There is NO `Makefile` in this repository** — no `make gate`, `make accuse` or `make coverage180` was
  run or reported. Those are another industry's gates, and reporting them here would be reporting a command
  that was never run. **The gate that WAS run is `grant_fingerprint.py --self-test`: 10/10, and its output is
  quoted in `compose/predictions_pass76_scored.md`.**

---

## Pass 77 (2026-12-27) — the agent tier, thirteen new rows, every licence read at the bytes

> **Verified this pass.** Existence and branch by `git ls-remote --symref` (the branch is *read*, never
> guessed). Stars and last-push from the same `gh api search/repositories` call, so the two cross-check.
> **Licence read from the file, then fingerprinted by this KB's own gate** — not taken from the manifest,
> because pass 76 measured the manifest disagreeing with the grant file **14.3 %** of the time.

| Agent / repo | Licence (read) | grant-fp | norm | ★ | Last push | Role in a retail engagement |
|---|---|---|---|---|---|---|
| [visa/ai](https://github.com/visa/ai) | MIT | `56959050891f` | 1,020 B | 50 | 2026-09-30 | Connects agents to Visa Intelligent Commerce — the card-network side of agentic checkout |
| [nazmijavier/uistacks](https://github.com/nazmijavier/uistacks) | MIT | `56959050891f` | 1,020 B | 144 | 2026-12-23 | Checkout and dashboard React components for agent-facing UI |
| [aaadanzghe/ecommerce-content-agent](https://github.com/aaadanzghe/ecommerce-content-agent) | MIT | `56959050891f` | 1,020 B | 126 | 2026-08-20 | Product understanding → copy, imagery, short video. Branch is **`master`** |
| [tempoxyz/mpp](https://github.com/tempoxyz/mpp) | ⚠️ **UNREAD — see note** | — | — | 102 | 2026-12-27 | Machine Payments Protocol: HTTP 402 payments for APIs and agents |
| [wanglevy9/vidforge](https://github.com/wanglevy9/vidforge) | MIT | `56959050891f` | 1,020 B | 92 | 2026-10-21 | Short-form commerce video: multimodal analysis, RAG scripts, multi-agent orchestration |
| [popcorn8912/oict](https://github.com/popcorn8912/oict) | **Apache-2.0** | `406b7e107ef1` | **9,713 B** | 85 | 2026-11-03 | Transaction-integrity layer for real-world purchases in immersive channels |
| [serendipityoneinc/zoodata-skills](https://github.com/serendipityoneinc/zoodata-skills) | MIT | `56959050891f` | 1,020 B | 82 | 2026-12-17 | Marketplace data intelligence skills (Amazon, TikTok, open web) |
| [autoagc/linkpix-skills](https://github.com/autoagc/linkpix-skills) | MIT | `56959050891f` | 1,020 B | 73 | 2026-12-22 | 85 commerce content skills: imagery, shoppable video, POD, cross-border sourcing |
| [dannylydst/sorftime-seller-agent](https://github.com/dannylydst/sorftime-seller-agent) | MIT | `56959050891f` | 1,020 B | 61 | 2026-12-18 | Amazon product research and marketplace intelligence |
| [wmrbyy/mye-e-commerce-agents-full-process](https://github.com/wmrbyy/mye-e-commerce-agents-full-process) | MIT | `56959050891f` | 1,020 B | 48 | 2026-12-21 | Product assets → listing content, end to end |
| [agoragentic/agoragentic-integrations](https://github.com/agoragentic/agoragentic-integrations) | MIT | `56959050891f` | 1,020 B | 48 | 2026-12-27 | Adapters/discovery across MCP, A2A and x402 |
| [coupler-io/skills](https://github.com/coupler-io/skills) | MIT | `56959050891f` | 1,020 B | 47 | 2026-12-18 | Ecommerce/PPC/reporting skills over live connector data |
| [xjli360/awesome-design-md-ecommerce](https://github.com/xjli360/awesome-design-md-ecommerce) | MIT | `56959050891f` | 1,020 B | 36 | 2026-09-30 | 1,632 brand design systems as `DESIGN.md` for coding agents |

**Thirteen rows, thirteen real repositories, and that is the whole list.** No header row, no example row and
no placeholder has been left in this table as data.

🔑 **ELEVEN OF THE TWELVE READ BODIES ARE ONE GRANT.** `56959050891f` @ 1,020 B normalised over a raw spread
of 1,061–1,130 B. **The 69-byte spread is the copyright line and nothing else.**

⚠️ **`tempoxyz/mpp` — LICENCE UNREAD, NOT "UNLICENSED".** GitHub's manifest asserts `Apache-2.0`; **fourteen
path spellings all returned HTTP 404 on `main`**. Pass 76 added *"a 404 at a path you chose as a statement
about the repository"* to this KB's unusable tokens, so **this row carries no licence verdict**. Do not
build on it until a human opens the repository.

### Gate output, quoted (`77-R1`)

```
controls: party-only SILENT, curly quotes SILENT, REFLOW+CRLF SILENT, altered grant DETECTED,
empty grant FLAGGED, YEAR: STRIPPED + MIT grant intact (p76/1),
11 titles stripped + 4 referral grants KEPT (p76/2) (asserted pre-scan)
self-test: 10/10 passed
```

### Carried warnings, unchanged

- ⚠️ **`apache/ofbiz`'s GitHub last push still reads 2020-04-27 at 804★** — a property of the **MIRROR**, not
  the project, which develops on Apache infrastructure. **The cadence on Apache's own infrastructure was NOT
  checked this pass either** (carried, **6th pass**).
- 🔴 **`visa/trusted-agent-protocol` is NOT OPEN SOURCE** (`73-G9`), carried unchanged — **and it is a
  different repository from `visa/ai` above, which is genuinely MIT.**
- 🔴 **There is NO `Makefile` in this repository** — no `make gate`, `make accuse` or `make coverage180` was
  run or reported. Those are another industry's gates. **The gate that WAS run is
  `grant_fingerprint.py --self-test`: 10/10, quoted above.**

## Pass 78 (2026-12-28) — the agent tier at `topic:agentic-commerce`, and a 7,395★ MIT that covers the router but not the cargo

> **Every row generated by `compose/code/p78-suffixed-family/verify_rows.sh`, never typed** (`C4`, after
> `187-D5` measured 44.4 % of hand-typed rows wrong against 0 % of generated rows in the same pass).
> Licence is **read at the bytes** at each repo's own default branch; the API badge is printed beside it so
> the two can be compared. Stars are point-in-time, 2026-12-28.
>
> **Denominator for "new":** the 1,817 slugs already published across this KB's five table files at
> `619e921`, extracted by `grep`, lower-cased, `sort -u`'d. Every row below is absent from that set.
>
> 🔑 **The tier has a name this pass.** `topic:agentic-commerce` returns **1,701 repositories** — the first
> time this KB has had a single machine-readable query that selects the retail-agent tier instead of
> keyword-guessing at it. Thirteen earlier passes reached this tier through description keywords; this one
> is a topic, and it is the query to re-run next pass.

### Tier 1 — permissive, grant read at the bytes, safe to build on

| Repo | ★ | API badge | Grant file, read | Bytes | What it is |
|---|---|---|---|---|---|
| [cinderline/northcinder](https://github.com/cinderline/northcinder) | 1,135 | MIT | `LICENSE` = MIT | 1,084 | MCP server that compares products and **asks the buyer before purchasing** — the human-in-the-loop checkout primitive |
| [tartini-ai/agent-traffic-analytics](https://github.com/tartini-ai/agent-traffic-analytics) | 350 | MIT | `LICENSE` = MIT | 1,085 | AgentCake: self-hosted session replay that separates **agent traffic from human traffic** on a storefront |
| [codespar/mcp-dev-latam](https://github.com/codespar/mcp-dev-latam) | 280 | MIT | `LICENSE` = MIT | 1,064 | **MCP servers for Latin American commerce: Pix, NF-e, banking, fiscal, logistics** — see the LATAM note below |
| [daydreamsai/lucid-agents](https://github.com/daydreamsai/lucid-agents) | 199 | MIT | `LICENSE` = MIT | 1,068 | Commerce SDK: bootstraps agents that can pay, sell and participate in a market |
| [magebitcom/magento2-agentic-commerce-module](https://github.com/magebitcom/magento2-agentic-commerce-module) | 30 | MIT | `LICENSE` = MIT | 1,069 | Agentic-commerce integration for **Magento 2 / Adobe Commerce** (author marks it in progress) |
| [openshiporg/marketplace](https://github.com/openshiporg/marketplace) | 36 | MIT | `LICENSE` = MIT | 1,064 | Decentralised marketplace on open-source commerce primitives |
| [Nolpak14/agorio](https://github.com/Nolpak14/agorio) | 15 | MIT | `LICENSE` = MIT | 1,064 | Toolkit for building commerce agents against **UCP and ACP** |
| [run-as-root/ACP-for-Magento-2](https://github.com/run-as-root/ACP-for-Magento-2) | 13 | MIT | `LICENSE` = MIT | 1,067 | ACP for Magento 2 / Mage-OS: product feed + agentic checkout |
| [VisionAIx/agentrypoint](https://github.com/VisionAIx/agentrypoint) | 17 | Apache-2.0 | `LICENSE` = Apache-2.0 | 11,357 | Drives a **real browser** against your store to answer "can an agent actually buy from us?" |
| [atsp-protocol/x402-conformance](https://github.com/atsp-protocol/x402-conformance) | 34 | Apache-2.0 | `LICENSE` = Apache-2.0 | 11,357 | Conformance **and fault-injection** tests for x402 payments: double-credit, early-settle |
| [aithos-ecommerce/acr-scanner](https://github.com/aithos-ecommerce/acr-scanner) | 14 | Apache-2.0 | `LICENSE` = Apache-2.0 | 10,173 | Scores a storefront's readiness for agent buyers (Agent Commerce Ratings) |
| [stoa-hq/stoa](https://github.com/stoa-hq/stoa) | 10 | Apache-2.0 | `LICENSE` = Apache-2.0 | 10,767 | Go commerce engine addressed by **humans and agents** on the same endpoints |

**11,357 B is the canonical Apache-2.0 body.** Three rows above sit exactly on it; `acr-scanner` at 10,173 B
and `stoa` at 10,767 B do not, and neither has been diffed — **an unpaid debt, named here rather than
rounded off.**

### Tier 2 — real and useful, but the grant constrains client work

| Repo | ★ | API badge | Grant file, read | Bytes | The constraint |
|---|---|---|---|---|---|
| [internet-court/internet-court-skill](https://github.com/internet-court/internet-court-skill) | 7,395 | **NOASSERTION** | `LICENSE` = **MIT, scoped** | 1,541 | 🔴 **The MIT covers the router, not the cargo** — see below |
| [openlup/openlup](https://github.com/openlup/openlup) | 27 | Apache-2.0 | `LICENSE` = Apache-2.0 **+ prepended holder** | 11,399 | Body is canonical Apache **plus a 42-byte copyright line**; badge still correct |
| [medusajs/medusa-agent-skills](https://github.com/medusajs/medusa-agent-skills) | 239 | NONE | 🔴 **no grant file, 18 spellings** | 0 | Official **Medusa** org. No licence ⇒ all rights reserved by default |
| [Weaverse/shopify-hydrogen-skills](https://github.com/Weaverse/shopify-hydrogen-skills) | 99 | NONE | 🔴 **no grant file, 18 spellings** | 0 | Agent skills for Shopify Hydrogen storefronts; unlicensed |

### 🔴 `internet-court/internet-court-skill` — the row that matters most, and the one a badge cannot express

At **7,395★** this is the largest repository in the agentic-commerce tier after the curated lists, and the
GitHub API reports its licence as **`NOASSERTION`**. Its `LICENSE` is **MIT** — and the reason the API
cannot say so is written into the file itself:

> *"This MIT license applies ONLY to the Internet Court–authored parts of this package: the root SKILL.md
> router, README.md, and everything under integrations/. It does NOT apply to anything under vendored/.
> Each vendored skill is the property of its respective owner and is redistributed under its own license."*

**The grant is scoped to a directory list.** For an engagement this is the difference between a reusable
component and a redistribution problem: the router is MIT, **the vendored skills are not, and the file does
not enumerate what they are.** This is the fourth repository in this KB with a per-directory carve-out
(after Odoo's Enterprise split, Medusa's and one platform recorded in pass 75) — **and it is the first
where the carve-out is what makes the badge unreadable rather than merely wrong.**

### 🌎 `codespar/mcp-dev-latam` — the LATAM row this KB has been asking for since pass 70

MIT at the bytes, 1,064 B canonical, 280★, pushed 2026-11-13. It ships MCP servers for **Pix** (Brazil's
instant-payment rail), **NF-e** (Brazil's electronic invoice), plus banking, fiscal and logistics
integrations. The same owner publishes `codespar/awesome-agentic-commerce-latam` (MIT, 1★).

**Why it is placed here and not merely listed:** pass 77's LATAM searches returned *no* Brazilian retail-AI
artefact and nominated the gap for this pass. The gap was **not** that nothing exists — this is
MIT-licensed, current and named for the region. See `intel/trends.md` pass 78 §3 for what that says about
the instrument rather than the region.

---

## Pass 79 (2026-12-28) — fourteen agent rows read at the bytes, placed by region, and gated for altered grants

> **Every row below was verified on 2026-12-28 in this pass**: existence and grant by fetching the licence
> body itself from `raw.githubusercontent.com` at **14 spellings** (the list includes lower-case
> `license.md`, the spelling whose omission produced `78-D1`), stars + last-push from the same
> `gh api search/repositories` call so the two cross-check, and **every fetched body run through the
> committed normalisation gate** (`compose/code/p79-verify/gate.py`) to catch a body that is the right
> length and the right title and still does not grant what it appears to.
>
> **238 probes, 21 × HTTP 200, 217 × HTTP 404, zero other statuses.** `gh api repos/{slug}` was 403 for the
> third consecutive pass, so **no row here rests on a badge** — the badge was not available.

### Gate result first, because it changes how to read the table

**8 of the 14 bodies normalise to `56959050891f` @ 1020 B — the fingerprint of canonical MIT — exactly.**
Those eight are unaltered MIT and need no further reading. The other six are Apache-2.0 bodies of four
distinct normalised lengths, plus one MIT body carrying a rider (`alza-mcp-community`, below).

| Agent / repo | Region | ★ | Licence (read at the bytes) | Gate | What it does |
|---|---|---|---|---|---|
| [TonyWang-hub/mcp-cn-commerce](https://github.com/TonyWang-hub/mcp-cn-commerce) | APAC | 121 | MIT (1,078 B) | ✅ canonical | MCP connectors for Chinese marketplaces — 8 platforms, 155 registered tools |
| [whichmen/dxl-commerce-agent](https://github.com/whichmen/dxl-commerce-agent) | APAC | 151 | MIT (1,088 B) | ✅ canonical | Customer-service automation across Taobao, Pinduoduo, Douyin, Kuaishou, Xiaohongshu; browser + phone workers |
| [rakei076/sycm-cli](https://github.com/rakei076/sycm-cli) | APAC | 108 | MIT (1,062 B) | ✅ canonical | Read-only CLI + agent over Taobao 生意参谋 (sycm) shop analytics |
| [wasintoh/line-oa-mcp-ultimate](https://github.com/wasintoh/line-oa-mcp-ultimate) | APAC | 103 | MIT (1,131 B) | ✅ canonical | Drive a LINE Official Account from an agent — broadcast, rich menus, audiences (TH/JP channel) |
| [bailinghub/bailinghub](https://github.com/bailinghub/bailinghub) | APAC | 121 | Apache-2.0 (9,156 B) | — 8,799 B | Self-hosted hub letting an agent operate a mall, SaaS, CRM or ERP back office **while keeping the existing permission, approval and audit path** |
| [lien0219/trademind-ai](https://github.com/lien0219/trademind-ai) | APAC | 137 | Apache-2.0 (10,337 B) + NOTICE | — 9,713 B | Cross-border commerce operations platform: product collection, listing, ops |
| [lukabudik/alza-mcp-community](https://github.com/lukabudik/alza-mcp-community) | EMEA | 110 | **MIT + rider (1,320 B)** | 🔴 1,250 B | Community MCP server for **Alza.cz** (Czech Republic). **See the rider note below — the API reports this repo as `NOASSERTION`.** |
| [PCDCK/ozon-mcp](https://github.com/PCDCK/ozon-mcp) | EMEA | 29 | MIT (1,062 B) | ✅ canonical | MCP server for the **Ozon** Seller API and Performance API |
| [catrinmdonnelly/royalmail-mcp](https://github.com/catrinmdonnelly/royalmail-mcp) | EMEA | 3 | MIT (1,072 B) | ✅ canonical | Book, label, track and cancel **Royal Mail** and Parcelforce shipments from any MCP client |
| [Laurel-11/Minder](https://github.com/Laurel-11/Minder) | Global | 35 | MIT (1,075 B) | ✅ canonical | Buyer protection for purchases an AI agent makes on your behalf |
| [Nolpak14/agorio](https://github.com/Nolpak14/agorio) | Global | 15 | MIT (1,065 B) | ✅ canonical | Toolkit for building commerce agents against **UCP and ACP** — the two protocols this KB tracks |
| [vulpy-io/vulpy-commerce-core](https://github.com/vulpy-io/vulpy-commerce-core) | Global | 127 | Apache-2.0 (10,766 B) + NOTICE | — 9,186 B | A shop run by an agent: Medusa v2 + Next.js + Payload CMS with a built-in operator agent |
| [dsers/dsers-mcp-server](https://github.com/dsers/dsers-mcp-server) | Global | 23 | Apache-2.0 (10,372 B) + NOTICE | — 9,679 B | **Official** DSers MCP server (dropshipping / AliExpress order automation) |
| [nikoSchoinas/routeweiler-python-sdk](https://github.com/nikoSchoinas/routeweiler-python-sdk) | Global | 34 | Apache-2.0 (11,357 B) | — 9,713 B | Payment/settlement SDK for agents — a single HTTP surface for agent spend |

**That is 14 rows, all with a grant file fetched and read. There is no header row and no example row in this
table.** Four of the five mandated regions are represented; **LATAM is not, and that is stated rather than
padded** — see the gap note in `intel/market.md` for what was searched.

### 🔴 The rider on `alza-mcp-community`, which is why its gate line is flagged

The body is canonical MIT for its first 21 lines and then appends, after a `---` rule:

> *"This project is NOT affiliated with, endorsed by, or sponsored by Alza.cz a.s. "Alza", "Alza.cz", and
> "AlzaBox" are trademarks of their respective owners. **This is an unofficial community project for personal
> and research use.**"*

The first two sentences are a trademark disclaimer and change nothing. **The third is a use
characterisation sitting immediately below a grant of unrestricted use**, and MIT's own text grants the
right "to deal in the Software without restriction". Whether that sentence restricts or merely describes is
not resolvable from the bytes — **and for a client engagement the ambiguity is the finding.** A studio
reading the badge sees MIT; a studio reading the file sees "personal and research use" under a Czech
retailer's trademarks.

🔑 **The GitHub API reports this repository as `NOASSERTION`, and that was a SIGNAL, not noise** — see
`intel/trends.md` pass 79 §3, where the same signal is tested on four more repositories and holds 5 for 5.

### ⚠️ Corrections to rows this KB already publishes

- 🔴 **`medusajs/medusa` is no longer MIT across the repository.** It carries an **Enterprise Edition**
  carve-out covering **RBAC, SSO (OIDC) and audit logs**. This KB wires Medusa into several compose
  patterns. **Read `repos/foundations.md` pass 79 before reusing any of them.**
- 🔴 **`meilisearch/meilisearch` is not MIT across the repository either** — core MIT, scale-out under
  **BUSL-1.1**, non-production only. Same file, pass 79.
- 🔴 **`apache/ofbiz` is ARCHIVED.** Seven passes of this KB explained its 2020-04-27 push date as "a
  property of the MIRROR". It is not a mirror artefact: the repository is archived and the live project is
  **`apache/ofbiz-framework`** (1,192★, pushed 2026-12-26). `intel/trends.md` pass 79 §4.
- ⚠️ **`agentcentral-to/agent-central-mcp`'s `LICENSE` is an MIT licence with `software` replaced by
  `metadata` throughout** (9 substitutions, 0 remaining occurrences of `software`). It normalises to the
  **same 1,020 B** as canonical MIT and its title line still reads `MIT License`.
  **Do not treat it as an MIT grant over code.** `compose/patterns.md` `Pattern P79-4`.

---

## Pass 80 (2026-12-28) — the agent-buyability tier, and the licence that forbids deriving from it

> Verified this pass: existence by `git ls-remote --exit-code`, stars from `gh api search/repositories`,
> **grant read at the bytes** (168 probes, 12 × 200, 156 × 404). `gh api repos/{slug}` **403, 4th pass**.

### 🥇 A tier this KB can now name: agents that test whether an agent can buy from you

Three repositories pushed within 24 hours of each other do the **same new thing** — put an agent against a
real storefront and report whether the purchase completes. This is the inverse of every agent in this file:
it is not an agent that sells, it is an agent that **audits your sellability to agents**.

| Repo | ★ | Licence **at the bytes** | Pushed | Role in the tier |
|---|---|---|---|---|
| [Echolonius/the-penniless-agent](https://github.com/Echolonius/the-penniless-agent) | 35 | **MIT** (`LICENSE`, 1,067 B) | 2026-12-27 | The unfunded case: an agent with no money and no accounts |
| [HarshDubey23/SELLABLE](https://github.com/HarshDubey23/SELLABLE) | 6 | **MIT** (`LICENSE`, 1,078 B) | 2026-12-27 | Tests a store, and tests shopping agents against it |
| [VisionAIx/agentrypoint](https://github.com/VisionAIx/agentrypoint) | 17 | **Apache-2.0** (verified pass 79) | 2026-12-27 | Runs the attempt in a real browser |

**Three rows, three grants read. For a retail engagement this is a pre-sales instrument**: it produces a
defensible answer to *"can a customer's agent buy from this client today"* before any build is scoped.

### Inventory and forecasting agents — the gap this KB has recorded for ten passes, partially addressed

| Repo | ★ | Licence **at the bytes** | Pushed | Note |
|---|---|---|---|---|
| [dgahagan/homebox-mcp](https://github.com/dgahagan/homebox-mcp) | 26 | **MIT** (`LICENSE`, 1,068 B) | 2026-12-11 | MCP over Homebox ≥ 0.26 — inventory Q&A, intake, labels |
| [ReplenishRadar/MCP](https://github.com/ReplenishRadar/MCP) | 3 | **MIT** (`LICENSE`, 1,091 B) | 2026-12-27 | Shopify + Amazon: stockout risk, demand forecast, reorder plans |
| [mojtaba-arvin/demand-forecast-kit](https://github.com/mojtaba-arvin/demand-forecast-kit) | 3 | **MIT** (`LICENSE`, 1,070 B) | 2026-12-27 | Probabilistic forecasting, rolling-origin evaluation |

⚠️ **These forecast demand. They do not optimise price or markdown.** The gap
`verticals/solutions.md` has carried since pass 9 is **still open at pass 80** and is re-measured there.

### ⚠️ Corrections to rows this KB already publishes

- 🔴 **`vuestorefront/vue-storefront` (10,959★) is a README and nothing else** — the complete `main` tarball
  is **2 entries**, no code and **no grant file at any spelling**. `repos/trending.md` pass 80.
- 🔴 **`medusajs/medusa`'s Enterprise Edition is marked per-module, not only at the root.**
  `packages/modules/rbac/LICENSE`, `packages/modules/audit/LICENSE` and
  `packages/modules/providers/auth-oidc/LICENSE` are **byte-identical proprietary notices**
  (1,613 B each, md5 `9f1adcfbb69c7f0e24a1bc27632dd744`). Pass 79 read only `ENTERPRISE-LICENSE.md`.
  🔑 **The useful clause is in those files and not in the root notice:** *"This notice applies prospectively
  and does not withdraw rights already granted for earlier versions of this software under the MIT
  License."* **A deployment pinned to a pre-2026 version keeps its MIT rights.** That is a concrete
  design-around and this KB did not have it before pass 80.
- 🔴 **`open-mercato/open-mercato` (2,071★) is NOT MIT across the repository**, although its root `LICENSE`
  normalises to **canonical MIT exactly** (1,088 B raw → 1,020 B normalised, fingerprint `56959050891f`).
  **48 licence files under `packages/enterprise*/` declare commercial software**, and the restriction
  forbids production use, commercial use, redistribution **and deriving new features from the packages**.
  `verticals/solutions.md` and `repos/foundations.md` pass 80.
- ⚠️ **`rasadov/EcommerceAPI` and `mnemopay/mnemopay-sdk` default to `master`, not `main`.** A 14-spelling
  probe on `main` reports both as having no grant; both have a root `LICENSE` (`80-D2`).

## Pass 81 (2026-12-28) — the agent tier's grant read against what the repository actually ships, and the four lists that share one name

> **Method, and it is the pass's method claim.** Two axes, in this order: **(A)** the covering noun of the
> grant's operative sentence, read from the body; **(B)** the extension census of the repository's tarball,
> vendored trees stripped. **Neither axis alone separates a scoping DEFECT from a scoping DECISION**
> (`Pattern P81-1`). Instruments: `compose/code/p81-extension-census/`. Controls 21/21 before measurement.

### The grant-versus-cargo audit, on the two agent repositories whose grants decline to say "the Software"

| Repo | Grant covers | Census says it ships | Verdict |
|---|---|---|---|
| [`agentcentral-to/agent-central-mcp`](https://github.com/agentcentral-to/agent-central-mcp) | 🔴 **"the Metadata"** (`software`→`metadata`, 9×; `LICENSE` 1,069 B, `473b6f26042d`) | **39 files; 19 `.mjs` = 95.0 % of its code**, plus `dist/index.js` as a `bin` | 🔴 **DISAGREE — the grant under-covers the cargo** |
| [`PROGU223/repairbot-mcp`](https://github.com/PROGU223/repairbot-mcp) | ✅ **"the files named above"** — `README.md`, `SECURITY.md`, `server.json`; expressly **excludes** *"the hosted RepairBot service, its data or server code"* and the name/logo | **18 files, ZERO code files** | ✅ **AGREE — the grant exactly covers the cargo** |

🔑 **`agent-central-mcp`'s substitution is DELIBERATE, and this KB has been calling it an accident.** Its
`package.json` (2,123 B, read this pass for the first time) declares **`"license": "MIT"`** — so the
manifest does **not** flag the swap (`81-P1` **REFUTED**) — but the same file declares
**`"scripts": {"check:metadata": "node scripts/check-metadata.mjs"}`** and
**`"ci": "npm run check:metadata && …"`**, and **`scripts/check-metadata.mjs` is in the tree.**
**A repository whose CI gate is named `check:metadata` did not swap the noun nine times by mistake.**
⚠️ Also `"private": true`, and **`registry.npmjs.org/agentcentral-mcp` → `{"error":"Not found"}`** on an
**open** channel: the `license` field the sealed bar was built on **is published to nobody.**

🟢 **`repairbot-mcp` is the better-drafted licence of the two and this KB had never looked at it.** A grant
that names three files and excludes the hosted service is **exactly right** for a repository that ships
three files and a hosted service. **Do not flag a narrow grant without censusing the cargo first.**

### The agentic-commerce protocol and blueprint tier, re-verified this pass

All five verified **this pass** by `gh api search/repositories` with the `repo:` qualifier (which returns
`default_branch`, `archived` and `license.spdx_id` in one call; `gh api repos/{slug}` is **403** for a fifth
consecutive pass). **None is new to this KB** — they are re-verified, and the star counts are
point-in-time, not carried forward.

| Agent / spec | Repo | Licence | Stars | `pushed_at` | What it is |
|---|---|---|---|---|---|
| **Universal Commerce Protocol** | [Universal-Commerce-Protocol/ucp](https://github.com/Universal-Commerce-Protocol/ucp) | **Apache-2.0** | 3,577 | **2026-12-22** | Google + Shopify rails; **retailer stays merchant of record**. The freshest of the three specs. |
| **AP2** | [google-agentic-commerce/AP2](https://github.com/google-agentic-commerce/AP2) | **Apache-2.0** | 3,311 | 2026-06-17 | Agent Payments Protocol — the payment leg under UCP. |
| **Agentic Commerce Protocol** | [agentic-commerce-protocol/agentic-commerce-protocol](https://github.com/agentic-commerce-protocol/agentic-commerce-protocol) | **Apache-2.0** | 1,623 | 2026-07-18 | OpenAI + Stripe. ⚠️ **Five months without a push** while UCP shipped in December. |
| **Retail Agentic Commerce Blueprint** | [NVIDIA-AI-Blueprints/Retail-Agentic-Commerce](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce) | **Apache-2.0** | 94 | **2026-12-16** | Reference implementation that speaks **both ACP and UCP**, on the NeMo Agent Toolkit. **The only repo in the tier that implements two of the three specs.** |

🔑 **All three protocol specs are Apache-2.0, and so is the only blueprint that bridges them.** There is no
copyleft and no carve-out anywhere in this tier — which is why it remains the right place to start an
engagement, and why the licensing risk in a retail build sits **below** it, in the platform layer.

### 🔴 Pass 80 nomination (6), unpaid for four passes, resolved — and it was never an "owner discrepancy"

This KB publishes **six** owners for `awesome-agentic-commerce` across 35 mentions. **Two channels —
`gh api search/repositories` and `git ls-remote` — agree on all six:**

| Repo | Stars | Licence | `pushed_at` | Exists |
|---|---|---|---|---|
| [Merit-Systems/awesome-agentic-commerce](https://github.com/Merit-Systems/awesome-agentic-commerce) | 156★ | ⚠️ NOASSERTION | 2026-07-29 | ✅ |
| [sthamann/awesome-agentic-commerce](https://github.com/sthamann/awesome-agentic-commerce) | 130★ | **CC0-1.0** | **2026-12-27** | ✅ |
| [xpaysh/awesome-agentic-commerce](https://github.com/xpaysh/awesome-agentic-commerce) | 86★ | ⚠️ NOASSERTION | 2026-06-24 | ✅ |
| [MentionNetwork/awesome-agentic-commerce](https://github.com/MentionNetwork/awesome-agentic-commerce) | 53★ | **CC0-1.0** | 2026-07-20 | ✅ |
| `borjasolerme/awesome-agentic-commerce` | n/a | n/a | n/a | 🔴 **absent on both channels (`422` / no refs) — NOT A REPOSITORY** |
| `codespar/awesome-agentic-commerce` | n/a | n/a | n/a | 🔴 **absent on both channels — NOT A REPOSITORY** |

🔑 **There is no discrepancy: there are FOUR DIFFERENT REPOSITORIES sharing a name, and two that do not
exist.** The debt lasted four passes because a repository's **name** was treated as its **identity**.
`awesome-*` names are not unique. ✅ **Use `sthamann/awesome-agentic-commerce`** — pushed yesterday and
**CC0-1.0**, so a studio may quote from it; the two NOASSERTION lists may not be quoted from at all until
their grants are read.

### Corrections to rows already published in this file

- 🔴 **[`vicente-da-silva/dcemv`](https://github.com/vicente-da-silva/dcemv) is AGPL-3.0, not GPL-3.0.**
  Published above as `GPL-3.0 (34 519 B · d8de517917a5)`. Read at the bytes this pass: first line
  `GNU AFFERO GENERAL PUBLIC LICENSE`, network clause at line 540. **It is an EMV payment-kernel stack
  (contactless kernels 1/2/3, contact kernel, terminal and card applets) — the AGPL network clause is
  triggered by exactly the deployment a client wants.** Corrected.
- ⚠️ **[`microsoft/accessibility-insights-web`](https://github.com/microsoft/accessibility-insights-web)
  writes `(the Software)` with NO quotation marks.** Canonical MIT in substance; a quoted-only defined-term
  probe reports it as having no defined term (`81-D3`). **Both spellings are valid; a probe must match
  both.**

## Pass 82 (2026-12-28) — the agent tier re-verified at the bytes, and the two "awesome" lists that ship no grant at all

> **Method.** Every row below was fetched from `raw.githubusercontent.com` this pass and its status read
> from the **last** HTTP line (`181-R1`). Licence family is read by `fam_one.py` — the **ordered,
> window-bounded** self-name reader (`head[:400]`), never from a badge, an SPDX field or a directory
> listing. **No row here was typed from memory** (`187-D5` is why).

### Verified this pass at the bytes

| Agent / blueprint | Repo | Grant file read | Bytes | Licence (self-named) | What it is |
|---|---|---|---|---|---|
| Commerce Agents (shopping + merchant) | `github.com/anthropics/commerce-agents` | `main/LICENSE` | 11,358 | **Apache-2.0** (canonical length) | Reference blueprint for a customer-facing shopping agent and a staff-facing merchant agent; runnable implementations across four verticals including retail |
| Retail Agentic Commerce blueprint | `github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce` | `main/LICENSE` | 11,348 | **Apache-2.0** (10 B short of canonical — a variant header, not a carve-out; the body was read) | Python reference implementation of the **Agentic Commerce Protocol (ACP)** and **Universal Commerce Protocol (UCP)**: agent-driven checkout negotiation with merchant control retained |

**Two rows, because two is what verified.** The mandated agent searches of this pass returned general-purpose
agent-framework roundups (Hermes, LangGraph, Pydantic AI, Flowise, Dify) with **no retail specificity**, and
this KB does not promote a general framework into a retail agent tier on the strength of a listicle.

### 🔴 Struck from consideration — no grant file at any probed spelling

| Candidate | Probe | Result |
|---|---|---|
| `github.com/damoahdominic/awesome-agentic-commerce` | 10 spellings × 2 refs (`main`, `master`) | **No grant file found** — an unlicensed curated list is **not** a source a studio may vendor or redistribute |
| `github.com/MentionNetwork/awesome-agentic-commerce` | 10 spellings × 2 refs | **No grant file found** |

⚠️ **Bound** (`82-G2`): "no grant file" means *not at these spellings on these two refs*. Pass 82 §5 proved a
third ref can hold a different answer — see the next block, which is the reason this caveat now appears on
every null verdict in this KB.

### 🔑 What the agent tier inherits from this pass's licence census

- **A grant is identified by `(slug, ref, path)` — never by slug alone.** `medusajs/medusa` carries an
  Enterprise Edition carve-out on **`develop`** (1,402 B) that is **absent from `master`** (1,075 B, plain
  MIT), and has **no `main` branch at all** (404). Any agent composed on top of a commerce platform must
  record the **ref** it diligenced.
- **The carve-out may not be in a licence file.** `twentyhq/twenty` gates enterprise code with an in-file
  comment `/* @license Enterprise */`; `crbnos/carbon` gates it with a **filename infix `.ee.`**. An agent
  that imports from such a tree can cross a licence boundary **without touching a LICENSE file**.
- **`opendatalab/MinerU`** — widely used as the document-extraction stage of retail agents — is Apache-2.0
  **plus additional terms**: a separate commercial licence is required above **MAU > 100 million** or
  **monthly revenue > USD 20 million**. For most engagements this is comfortably clear; for a top-tier
  retailer it is not.

**Full clause table, all 19 repositories: `intel/trends.md` pass 82 §4.**

## Pass 83 (2026-12-28) — the agent tier read against the gated surface of the platforms it imports from

**Every row verified at the bytes this pass** (`verify_rows.sh` → `verified_rows.tsv`): licence body
fetched from `raw.githubusercontent.com` on the **real default ref resolved by `codeload.github.com`**,
status read from the **last** `HTTP/` line (`181-R1`), byte length recorded, first clause title read from
the body. **No row below rests on a badge, and no row is a header or an example.**

| Agent | Repo | Licence (read) | Bytes | ★ | Pushed | Region placed | Note |
|---|---|---|---|---|---|---|---|
| Retail shopping assistant | `NVIDIA-AI-Blueprints/retail-shopping-assistant` | Apache-2.0 | 11,431 | 117 | 2026-12-11 | North America | Sibling blueprint to the ACP/UCP checkout one this KB already recommends |
| 1C OData MCP | `evilbruce666/1c-odata-mcp` | MIT | 1,069 | 77 | 2026-12-26 | EMEA | Agent access to **1C** Accounting 3.0 / UT 11 / Retail — the only 1C-estate agent this KB holds |
| A-Comm Evidence Protocol | `A-Comm-Tech/a-comm-evidence-protocol` | Apache-2.0 | 11,357 | 15 | 2026-12-28 | Global | What an agent can later **prove** about a transaction |
| Agent OS Protocol | `ronnikc/agent-os-protocol` | Apache-2.0 | 11,339 | 12 | 2026-12-28 | Global | Protocol tier |
| Flashy Ledger | `AgenteLabs/flashy-ledger` | Apache-2.0 | 11,345 | 9 | 2026-12-28 | Global | 🆕 0 prior mentions. Append-only, hash-chained, **integer minor units**, idempotent |
| SELLABLE | `HarshDubey23/SELLABLE` | MIT | 1,078 | 6 | 2026-12-28 | Global | **Conformance**: can an agent actually buy from your store? |
| Yango Tech Retail MCP | `A1-x-Tech/mcp-yango-retail` | MIT | 1,066 | 0 | 2026-12-10 | EMEA | Stores, catalogue, prices, stock, orders |
| DukaanMitra MitraOS | `dukaanmitra-ai/Dukaanmitra-MitraOS` | MIT | 1,085 | 0 | 2026-12-12 | APAC | 🆕 0 prior mentions. AI business-management OS for **Indian SMB merchants** |

**Eight rows. 8 of 8 HTTP 200. 2 new to this KB, 6 re-verified.** The six were already held and are **not**
reported as discoveries — the agent tier for retail is, by this KB's own measurement, **saturated at the
discovery layer** and the work that pays is verification, not search (§11 of `intel/trends.md` this pass).

### 🔴 The licence warning this tier now carries

An agent that imports from the three platforms this KB recommends most can cross a **paid** boundary with
every grant file reading clean, because each platform marks the boundary in a different dialect:

- **`crbnos/carbon`** — **760 files** are commercial, declared as `packages/ee/**` **(672)** ∪ basenames
  containing `.ee.` **(88)**, under a second grant at `packages/ee/LICENSE` (2,596 B) that permits
  *viewing and downloading* only. 🔴 The gated set includes `modules/accounting/ui/IndirectRates/*` (10),
  `modules/production/ui/MachineTime/*` (7) and `modules/settings/ui/Approvals/*` (5) — **the exact
  modules a retail-operations agent reaches for.**
- **`twentyhq/twenty`** — **1,009 source files** carry `/* @license Enterprise */`. But clause 2 of its
  grant also puts **six named packages under MIT** (verified: `twenty-shared`, `twenty-ui`, `twenty-sdk`,
  `twenty-client-sdk`, `create-twenty-app`, `twenty-cli` — all six carry `"license": "MIT"` **and** a
  `LICENSE` at the package root) plus `packages/twenty-apps`. ✅ **And its AGPLv3 §7 "Twenty Application
  Exception" grants rights over the published REST/GraphQL APIs, webhooks, app manifests, logic functions,
  front components and SDKs** — so an application built *against* Twenty is not pulled into the network
  clause. **This is the first permissive agent-build path this KB has found into an AGPL platform.**
- **`pimcore/pimcore`** — the boundary is not a file. It is **€5,000,000 of total global annual revenue**
  (`LICENSE.md:37`, read this pass), group-aggregated across subsidiaries and affiliates, self-certified,
  auditable, with fees chargeable **retroactively to the date of exceedance** and *"legal recourse
  excluded"* as to whether it was exceeded.

**Full measurement, both trees, all four markers: `intel/trends.md` pass 83 §§1–4.**

---

## Pass 84 (2026-12-28) — the evaluation tier, and a licence field that drops a licensed repository

**Ten rows were verified at the bytes this pass; the table, the clause-by-clause reads and the nine new
discoveries are in `agents/trending.md` pass 84.** What belongs here is what a studio should do
differently as a result.

### 🥇 `73-G8` closes after eleven passes, with three instruments instead of one

For eleven consecutive passes this KB recorded that the retail agent tier had **no way to be measured**.
It now has three, all MIT, all verified at the bytes this pass:

| Layer | Repo | Licence | ★ | What it gives a studio |
|---|---|---|---|---|
| **Benchmark** | [`sierra-research/tau2-bench`](https://github.com/sierra-research/tau2-bench) | **MIT**, 1,072 B, 6/6 canonical clauses | **2,703** | τ²-bench — dual-control conversational-agent evaluation **with a retail domain**. The substrate the other two sit on |
| **Pre-registered evaluation** | [`A28-2001/larkhaven-agent-go-live-gate`](https://github.com/A28-2001/larkhaven-agent-go-live-gate) | **MIT at the body** (API: `NOASSERTION`) | 0 | A **go/no-go gate** for putting a retail support agent live: `PREREG.md`, `SPEC.md`, `DEVIATIONS.md`, 53 test files of 192 |
| **Commerce conformance** | [`HarshDubey23/SELLABLE`](https://github.com/HarshDubey23/SELLABLE) | **MIT**, 1,078 B, 6/6 | 6 | Can an agent actually buy from your store — **114 test files of 643**, verified this pass (`84-P6`) |

🔑 **The pre-registration layer is the one worth naming to a client.** `larkhaven` ships a `PREREG.md` and
a separate `DEVIATIONS.md`: the bar is written down **before** the run and every departure from it is
recorded afterwards. **That is the discipline this KB applies to its own passes** (`compose/predictions_*`),
and it is the first time an outside retail-agent repository has been found doing the same thing. A studio
that cannot show a client a pre-registered acceptance bar is asking to be judged on a demo.

### 🔴 Do not filter candidate repositories on `license.spdx_id`

**`larkhaven-agent-go-live-gate` is reported by GitHub's API as `spdx_id: NOASSERTION`, `name: Other`, and
its licence file is a complete, unmodified MIT grant** — all six canonical clauses present and canonically
worded — followed by **161 bytes of inbound attribution that imposes no restriction at all**.

Eighty-three passes of this KB have treated `NOASSERTION` as a warning, correctly in every prior instance
(pass 74 found a 139★ `NOASSERTION` that forbids commercial use). **This is the first instance where it
means the opposite.** `NOASSERTION` reports that **GitHub's classifier declined to match the file**, which
a non-canonical appendix is sufficient to cause. It says nothing about the grant.

**The rule, for any engagement that screens open source at scale:** `spdx_id` is a *triage* field. A
`NOASSERTION` must be **read**, not dropped — and a screen that drops it has a false-negative rate nobody
has measured. => `Pattern P84-2`.

### 📍 Where the new agent rows are placed

- **LATAM** — [`codespar/codespar-core`](https://github.com/codespar/codespar-core) (MIT, 1,065 B): a
  commerce SDK for AI agents **written for Latin America**, with sessions, managed auth and order
  orchestration. This KB holds almost no LATAM-placed agent tier, and this is the first MIT one.
- **APAC** — [`HankGuo/closing-guard`](https://github.com/HankGuo/closing-guard) (Apache-2.0, 11,358 B):
  store-closing safety on an **old phone, fully offline**, with SHA-256 hash-chained evidence. The
  on-device tier for markets where connectivity, not licensing, is the constraint.
- **Global** — [`millers-dev/fast-buy-json`](https://github.com/millers-dev/fast-buy-json) (MIT) is a
  **fourth** agent↔merchant purchase interchange beside ACP, UCP and AP2. **This KB has recorded the
  protocol war as the story of the year for 84 passes; the entrant count is still rising, and none of the
  four has a conformance suite with more stars than `SELLABLE`'s six.**

---

## Pass 85 (2026-12-28) — the agent tier audited against its own licence cells, and one row corrected

**[unit = repositories; denominators stated per block. Instruments and raw TSVs in
`compose/code/p85-submodules/`; every figure below is read from a committed file in that folder.]**

### 🔴 The row that was corrected, and why it matters more than the correction

**`Canner/WrenAI`, 18,354★ — the highest-starred row in this tier — is no longer published as plain
Apache-2.0.** The 2,214 B `LICENSE` is titled **`WrenAI License Overview`** and routes by path:

- `core/**`, `sdk/**`, `skills/**`, `examples/**` and root files → **Apache-2.0**
- **`docs/**` → CC BY 4.0** — attribution-bound, and documentation is exactly what gets lifted into a deliverable
- **`LICENSE-AGPL-3.0` (34,583 B) is in the tree right now**, shipped "pre-emptively" for modules "introduced in the future"
- *"Where the manifest and this file disagree, the manifest is authoritative"* — **the grant file declares itself insufficient**
- **Trademarks carved out**: "Wren", "WrenAI" and the logos are not licensed under any of the above

**All three sibling texts fetched and verified genuine**: `LICENSE-APACHE-2.0` 11,342 B,
`LICENSE-CC-BY-4.0` 18,657 B, `LICENSE-AGPL-3.0` 34,583 B.

🔑 **The byte count in the old row was exactly right.** Earlier passes fetched these bytes, recorded
`2,214 B`, and still wrote *"confirmed genuine Apache-2.0"* — because they were matching a licence
**name** and this document contains none. **A licence file can be a routing table, and a routing table
has no family.** => `Pattern P85-1`.

### `85-P6` — when this KB writes `MIT` or `Apache-2.0` in a cell, is the body a complete grant?

**[unit = repositories; denominator = the first **25** slugs, in `sort -u` order, of the **96** published
in `agents/top.md` ∪ `verticals/solutions.md` with a licence cell reading `MIT` or `Apache-2.0`, that
answer HTTP 200 on a grant file. Instrument: `clause_sample.sh` over `family.sh`; raw: `clauses85.tsv`]**

**24 of 25 carry all six canonical clauses** — grant, sublicense/patent, sell/derivative, notice, AS-IS,
liability — against a sealed bar of **≥ 23**. 🟢 **HIT.**

| Result | Count |
|---|---|
| MIT bodies, 6/6 clauses | **12** (1,056–2,018 B) |
| Apache-2.0 bodies, 6/6 clauses | **12** (11,309–11,376 B) |
| 🔴 **Title block names no licence at all** | **1** — `Canner/WrenAI` |

**The licence cells of this tier are sound.** Twelve MIT bodies and twelve Apache-2.0 bodies read clean,
including `Shopify/ucp-cli` (MIT, 1,061 B), `NVIDIA-AI-Blueprints/Retail-Agentic-Commerce` (Apache-2.0,
11,348 B) and `Sylius/Sylius` (MIT, 1,069 B). **The single failure is the one row that was never a
family to begin with** — which is why it took a title-block test rather than a length test to find it.
**Noise series #464.**

### Submodules in the agent tier — `85-P1`, both clauses HIT

**35 of 1,146** published slugs carry `.gitmodules`; **1,146 of 1,146 returned a decision**, **0
excluded**; carrier rate **3.054 %** against a sealed bound of **≤ 10 %**; **133 submodules** declared
across the tier; **29 bearers**, because **6 carriers ship an empty file**
(blob `e69de29bb2d1d6434b8b29ae775ad8c2e48c5391`, git's canonical empty blob, verified on a second
channel). Sixteen carriers are agent-tier rows — the table is in `agents/trending.md` under this pass.

🥇 **The two that change a recipe:**

- **[`A28-2001/larkhaven-agent-go-live-gate`](https://github.com/A28-2001/larkhaven-agent-go-live-gate)
  vendors `tau2` as a submodule.** The benchmark this KB spent **eleven passes** hunting, and published
  last pass as this tier's best find, **is not in that repository's tree**. Its 192 paths and 53 test
  files are the *harness*; the thing under test arrives by `git submodule update`.
- **[`x402-foundation/x402`](https://github.com/x402-foundation/x402) vendors `forge-std`** at
  `contracts/evm/lib/forge-std` — a Solidity toolchain dependency, outside every path count published
  for x402, and carrying its own grant.

🔴 **`85-G1`, opened here:** `.gitmodules` records a **URL, not a licence**. **Not one submodule's grant
has been read by any pass**, so every licence conclusion in this file is scoped to the superproject and
says nothing about 133 vendored trees. **Noise series #465.**

### New rows verified at the bytes this pass

| Agent / tool | Repo | Licence (read) | B | Region | Notes |
|---|---|---|---|---|---|
| MPP (Elixir) | [ZenHive/mpp](https://github.com/ZenHive/mpp) | **MIT** | 1,064 | 🔴 **UNPLACED** | Machine Payments Protocol: HTTP 402 payment middleware. **0 prior occurrences**; the *term* was held 2× |
| Intent Commerce Protocol | [bepleez/intent-commerce-protocol](https://github.com/bepleez/intent-commerce-protocol) | **Apache-2.0** | 11,359 | 🔴 **UNPLACED** | A common language for buyer / seller / marketplace agents. **0 prior occurrences of the term** |

🔴 **Both are deliberately published as UNPLACED rather than guessed into a region.**
`gh api search/users` names both owners `type: Organization` and returns nothing further;
`gh api users/{login}` is **HTTP 403** on this session (*"sessions are bound to their configured
repositories"*), now measured on a **fourth** industry. **The organisation axis answered; the location
axis has no channel at all.** => `Pattern P85-5`.

---

## Pass 86 (2026-12-28) — the grant UNDER the agent: 133 submodules read, and an Apache-2.0 agent-tier row vendors a non-commercial licence

**[measured, unit = repositories; denominator = the **157** distinct `owner/repo` slugs of this pass's
census — the **29** submodule-bearing repositories this KB publishes, plus the **128** distinct GitHub
slugs their **133** `[submodule]` stanzas resolve to. Raw: `compose/code/p86-submodule-grants/census86.tsv`,
`stanzas2.tsv`, `divergence86.tsv`. Probe: `raw.githubusercontent.com/{slug}/HEAD/{spelling}` at **45**
spellings, family from the **first three non-empty lines** of the body. `gh api repos/{slug}` is HTTP 403
on this session, **5th** industry.]**

🥇🥇 **Nomination (1) of pass 85 is PAID.** Pass 85 enumerated 133 submodules and read **not one** of
their licences. All 133 are now read. **56 of the 128 distinct submodule slugs (43.8 %) carry a grant
that is not permissive** — and the superproject grant this KB publishes does not say so in a single case.

| Family under the published tier | Submodules | What it means for a Globant deliverable |
|---|---|---|
| **MIT** | 33 | build freely |
| **Apache-2.0** | 33 | build freely, patent grant attached |
| **GPL** | 16 | copyleft; linking analysis required |
| **AGPL** | 16 | copyleft **plus the network clause** |
| **Snowplow Limited Use** | 13 | 🔴 **source-available, NOT open source** — production use restricted |
| **BSD** | 5 | build freely |
| **no grant file at 45 spellings** | 5 | 🔴 no permission granted at all |
| **Elastic License 2.0** | 2 | 🔴 source-available; no managed-service offering |
| **CC (content licences)** | 2 | share-alike on data, not code |
| **Snowplow Personal & Academic** | 1 | 🔴🔴 **non-commercial only** |
| **ODbL** | 1 | share-alike **database** licence |
| **public domain** | 1 | build freely |

### 🔴 The row that matters most in the agent tier

**[`snowplow/snowplow`](https://github.com/snowplow/snowplow)** is published by this KB as
**Apache-2.0**, and that is correct for the superproject. It vendors **39 submodules**, of which **15
carry a restricted grant**:

| Submodule | Grant (read this pass) | Spelling it was found at |
|---|---|---|
| [snowplow/dbt-snowplow-utils](https://github.com/snowplow/dbt-snowplow-utils) | 🔴🔴 **Snowplow Personal & Academic License 1.0** — *"only for any non-commercial purpose"* | `LICENSE` (3,322 B) |
| [snowplow/enrich](https://github.com/snowplow/enrich) | **Snowplow Limited Use** | `LICENSE.md` (6,638 B) |
| [snowplow/iglu-server](https://github.com/snowplow/iglu-server) | **Snowplow Limited Use** | `LICENSE.md` (6,638 B) |
| [snowplow/snowbridge](https://github.com/snowplow/snowbridge) | **Snowplow Limited Use** | `LICENSE.md` (6,638 B) |
| [snowplow/stream-collector](https://github.com/snowplow/stream-collector) | **Snowplow Limited Use** | `LICENSE.md` (6,638 B) |
| [snowplow/snowplow-rdb-loader](https://github.com/snowplow/snowplow-rdb-loader) | 🔴 **Snowplow Limited Use — declared in the README and in NO FILE** | none at 45 spellings |

*(and `snowplow-mini`, `snowplow-lake-loader`, `snowplow-s3-loader`, `snowplow-snowflake-loader`,
`snowplow-elasticsearch-loader`, `dbt-snowplow-web`, `snowplow-incubator/snowplow-micro`,
`snowplow-incubator/snowplow-bigquery-loader`, `snowplow-incubator/snowplow-databricks-loader`, all
Snowplow Limited Use at 6,638 B.)*

🔑 **A studio that reads `snowplow/snowplow`'s `LICENSE`, sees Apache-2.0 and ships the pipeline has
shipped a non-commercial-licensed dbt package to a paying client.** The superproject grant is not wrong;
it is **not the grant of the tree**. => `Pattern P86-1`.

### 🔴 The highest-starred UNPLACED rows of pass 85, re-read

Both rows pass 85 published as 🔴 **UNPLACED** are re-read this pass and **both stand**:
[`ZenHive/mpp`](https://github.com/ZenHive/mpp) (**MIT**) and
[`bepleez/intent-commerce-protocol`](https://github.com/bepleez/intent-commerce-protocol)
(**Apache-2.0**). `gh api users/{login}` is **HTTP 403** on this session for a **fifth** industry; the
organisation axis answers and the location axis still has no channel. **Deliberately not guessed into a
region.** => `Pattern P85-5`, holding.

### The mandated agent query, run and recorded as a researched nil

`top open source AI agents retail 2026 github MIT` returned **no retail-specific agent this KB does not
hold**. The two candidates it did return —
[`NVIDIA-AI-Blueprints/Retail-Agentic-Commerce`](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce)
(**103** prior occurrences) and the Agentic Commerce Protocol (**23**) — are **already in this file**.
General-purpose roundups (OpenHands, DeerFlow, LangChain, CrewAI) are not retail agents and are not
added as such. 🔴 **Written down as a nil rather than padded.** **Noise series #483.**

---

## Pass 87 (2026-12-28) — the agent tier re-read from bytes this KB already owned, and a nil recorded for the third time

**[unit = agents; denominator = the tokens the mandated agent query returns, each counted by `grep -c`
over the eight content files before any novelty claim]**

### The mandated agent query, recorded as a researched nil for a THIRD consecutive pass

`top open source AI agents retail 2026 github MIT` returned **no retail-specific agent this KB does not
already hold.** The result set is a general-purpose agent roundup — OpenHands, Hermes Agent, DeerFlow,
LangChain, CrewAI, Browser-Use — and **a general-purpose agent is not a retail agent.** The single
retail token returned, [`NVIDIA-AI-Blueprints/Retail-Agentic-Commerce`](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce),
is held at **103+** prior occurrences (pass 86's count). 🔴 **Written down as a nil rather than padded,
for the third pass running. Three consecutive nils is itself the finding: this query is exhausted as a
source of retail agents, and a fourth run of it should be budgeted as a control, not as research.**

🔴 **The roundups contradict each other on the only quantity they publish.** The same query on the same
day returned Hermes Agent at **180,000** and **205k** stars, OpenHands at **89,000** and **86.9k**.
**A star count from a listicle is not a measurement.** Every figure in the table below comes from
`gh api search/repositories` — measured this pass, point-in-time, not carried forward.

### 🟢 Nine agent-adjacent and vertical rows whose licence was corrected from committed bytes

`compose/code/p87-tsv-repair/classify6.sh` re-read **376 licence bodies already committed to this
repository** and resolved **18 that every prior classifier in this KB returned as `UNKNOWN`** — with
**zero network calls for the licence itself**. Nine carry a real `owner/repo` slug. All nine were
verified to resolve (`git ls-remote`) and enriched (`gh api search/repositories`) before publication.

| Agent / tool | Repo | Licence (**read**) | ★ | Last push | Retail relevance |
|---|---|---|---|---|---|
| Formbricks | [formbricks/formbricks](https://github.com/formbricks/formbricks) | **AGPL-3.0** + `apps/web/modules/ee` carve-out | 13,458 | 2026-12-28 | Survey / CX feedback capture — the data source an insight agent sits on |
| Carbon | [crbnos/carbon](https://github.com/crbnos/carbon) | **AGPL-3.0** | 2,935 | 2026-12-28 | Manufacturing ERP + MES + QMS: quoting, MRP, inventory, shop floor |
| BeikeShop | [beikeshop/beikeshop](https://github.com/beikeshop/beikeshop) | **OSL-3.0** | 2,012 | 2026-12-25 | Laravel eCommerce platform, multi-language / multi-currency |
| Foodsoft | [foodcoops/foodsoft](https://github.com/foodcoops/foodsoft) | **AGPL-3.0** | 362 | 2026-12-27 | Food co-op catalogue, ordering, accounting, job scheduling |
| TextileDefectDetection | [weningerleon/TextileDefectDetection](https://github.com/weningerleon/TextileDefectDetection) | **AGPL-3.0** | 74 | **2020-08-13** | Fabric defect detection by yarn tracking — **6 years unmaintained** |
| SCOURGE | [nickles-lee/hkg_SCOURGE](https://github.com/nickles-lee/hkg_SCOURGE) | **AGPL-3.0** | 71 | 2026-12-26 | Gen5W head-unit rooting runbook — adjacent, not retail |
| brazil-law | [lexifina/brazil-law](https://github.com/lexifina/brazil-law) | **Public domain** | 43 | 2026-12-19 | Brazilian law history, one commit per law in force — **LATAM regulatory corpus** |
| USEEIO API | [USEPA/USEEIO_API](https://github.com/USEPA/USEEIO_API) | **Public domain** (US Gov) | 13 | 2026-06-24 | Environmentally-extended input-output data — **repo declares itself DEPRECATED** |
| plotline | [afkzonagroup/plotline](https://github.com/afkzonagroup/plotline) | **AGPL-3.0** | 0 | 2026-12-13 | **EUDR** (Reg. (EU) 2023/1115 Art. 9(1)(d)) plot-geolocation validation |

🔴 **Seven of nine are AGPL-3.0 or OSL-3.0.** None of them is a "build it into the client's product"
candidate. They are internal tools, self-hosted deployments the client owns, or references to read.
**The star column is not the risk column** — the 13,458★ row is the one with a carve-out directory the
AGPL headline does not cover.

### Three rows deliberately NOT published

Three further Apache-2.0 readings came from files named `NOTICE`
(`bailinghub/bailinghub`, `lien0219/trademind-ai`, `ronnikc/agent-os-protocol`). **An Apache `NOTICE` is
the attribution appendix a grant requires, not the grant.** Excluded. Five further "slugs" were artefacts
of this pass's own filename→slug parser resolving sub-path licence files
(`medusajs/medusa__packages_modules_rbac_LICENSE` and four like it) into repository names — **caught by
reading the rows before writing them** (`87-D4`). 🔴 **An artefact row is worse than no row.**

**Noise series #491.**

---

## Pass 88 (2026-12-28) — three agent-layer rows in this file record one licence for a body that declares two or more

**[unit = licence bodies; denominator = **377**, every file under `compose/code/*/bodies*` enumerated by
`compose/code/p88-multi-family/enumerate88.sh` at each run before any rate is printed (`Pattern P84-6`);
classifier `classify7.sh` = pass 87's `classify6` plus a composition channel; **zero network — every byte
was already committed**]**

🔴 **The denominator this pass inherited was wrong, and it was wrong in the commit that published it.**
Pass 87's nomination named *"the **376** bodies committed under `compose/code/*/bodies*`"*. Two faults:
`-path '*bodies*'` also matches two files **named** `fetch_bodies.sh` (naive glob → 379), and **376 was
true only at pass 87's parent commit** — `git ls-tree -r --name-only 4e6629c | grep -cE
'/(bodies|gnu_bodies|bodies_ctl)/'` returns **376**, the same command at `HEAD` returns **377**, because
pass 87's own ingest commit added `p87-spelling45/bodies/woocommerce_woocommerce__license.txt`. **The
nomination demanded `Pattern P84-6` and was invalidated by its own pass's write.**

### `88-P1` — REFUTED at 7 against a bar of 12, and the bar's own arithmetic was contaminated

**7 of 377 bodies (1.86 %) declare two or more distinct licence families. Bar was ≥ 12. Falsifier (≤ 11)
fired.** All seven were read before being written; **zero false positives.**

| Body | This KB recorded | `classify7` reads | The declaring line |
|---|---|---|---|
| [`esphome/esphome`](https://github.com/esphome/esphome) | `MIT`, and `GPL` the pass before | **`MULTI:GPL+MIT`** | *"made up of two base licenses: MIT and the GNU GENERAL PUBLIC LICENSE"* |
| [`twentyhq/twenty`](https://github.com/twentyhq/twenty) | `AGPL` | **`MULTI:AGPL+MIT`** | *"mostly licensed under the GNU Affero … with two qualifications"* |
| [`meilisearch/meilisearch`](https://github.com/meilisearch/meilisearch) | `BUSL` | **`MULTI:BUSL+MIT`** | *"Part of this work fall under the … Enterprise Edition … The other parts … MIT"* |
| [`willowridge1234/new-liquor-license-data-guide`](https://github.com/willowridge1234/new-liquor-license-data-guide) | `CC` | **`MULTI:CC+MIT`** | docs CC-BY, *"Code in the tools/ and tests/ directories is licensed under the MIT License"* |
| `p73-ellipsis-class/bodies/983ddc90…` | `AGPL` | **`MULTI:AGPL+Apache-2.0+ELASTIC+SSPL`** | *"(i) a triple license under the 'GNU …'"* — the body `87-G1` named |
| `p73-ellipsis-class/bodies/607d07db…` | `GPL` | **`MULTI:Apache-2.0+GPL`** | *"This project is dual-licensed under your choice of:"* |
| `p73-ellipsis-class/bodies/c4bd4ace…` | `Apache-2.0` | **`MULTI:Apache-2.0+MIT`** | *"Licensed under either of … at your option."* |

🔑 **Why 7 is the right answer to a bar of 12 and still a refutation.** `87-G1` said *"three of the 376
committed bodies are genuinely multi-licensed"* and then, in its own next sentence, said one of the three
(`LimeSurvey/LimeSurvey`) was *"one plain error among two schema limits"* — i.e. **the multi population it
had actually observed was 2, not 3.** The bar multiplied **4 × 3 = 12** against a figure its own prose
reduced to 2; **4 × 2 = 8** is what the text supported, and the measurement returned **7**. **The
direction was right — a direct search found 3.5× the incidental detector — and the multiplier was
invented.** `LimeSurvey` is confirmed single-valued `GPL` by the regression control, exactly as `87-G1`
predicted.

### `88-P2` — REFUTED at 0, and it answers the question the nomination was unsure about

**0 of the 44 `UNKNOWN` bodies resolve under `classify7`. Bar was ≥ 4.** `UNKNOWN` is **44 before and 44
after**; the composition channel reaches **none** of them. The nomination worried the multi-licensed
population might *hide* in the `UNKNOWN` residue and be unreachable by a title-and-grant scan. **It does
not hide there — and neither does anything else a composition statement can see.** The 44 remain a
separate, unexplained population and no instrument in this KB has moved them.

### 🔴 Two defects, both printed by controls that asserted an expected answer

- **`88-D1`** — the AGPL hierarchy control selected its fixture with a **whole-body** `grep` for `AFFERO`
  and picked `AbianS/posandbox`, which is **GPL-3.0** whose **section 13** is headed *"Use with the GNU
  Affero General Public License"*. `classify7` answered `GPL`, correctly; **the control was wrong.**
  Quantified over the 165 `gnu_bodies`: **61 name Affero in their first 5 lines (real AGPL) and 91 name
  it only deeper (the GPL-3.0 cross-reference)** — **a whole-body Affero detector mislabels 91 of 165.**
- **The fix's own trap.** With the composition channel in, every real AGPL body returned
  `MULTI:AGPL+GPL`, because the AGPL-3.0 **preamble** says *"our General Public Licen**s**es"* three
  times. **The plural is the FSF's name for its own family and is never a second grant.** `classify7`
  credits GPL only on a **singular** naming and suppresses it when the title names Affero or Lesser.
  **Five of five controls pass; 7 changes; 0 regressions.**

🔴 **The standing caution for this file.** `agents/top.md` has one licence cell per row and **seven rows
in this KB's corpus cannot be expressed in one.** Three of the seven split by **file path or file
extension**, which no manifest field and no SPDX expression in any of these repositories records.

**Noise series #499.**


---

## Added 2026-12-28 (pass 89) — the agent layer's licence cell is wrong in the one direction that costs money, and a grant file told us so in its title

**Noise series #507.**

### A grant that says `MIT` in its title and excludes the thing you came for

`nexscope-ai/nexscope-ecommerce-api` (20★, pushed 2026-12-28) is served by the GitHub API as
**`NOASSERTION`**. The grant file, read this pass at `LICENSE@main` (1,383 B), opens:

> `MIT License (code only)`
> *"This license applies to example client code, validation scripts, tests, and workflow
> configuration. It does not grant an open-content license to the API documentation, catalog,
> definitions, or sample data, which remain copyright Nexscope. It does not grant access to the
> Nexscope API service."*

🔴 **`classify7.sh` returns bare `MIT` for this body** — measured, not assumed: the title line is
25 characters, names MIT, and survives the `NOTTITLE` filter, so the single-family branch fires
and **all three carve-outs vanish**. A studio reading an `MIT` cell concludes it may ship the
catalog. It may not. 🔑 **This is pass 88's cardinality finding with the boundary moved: not a
path and not a file extension, but the KIND OF ARTEFACT — code vs catalog vs service access.**
The repository is an e-commerce *data* API; the excluded part is the entire reason to adopt it.

### Agents verified by reading the grant file this pass

Eleven candidates from the mandated global queries were probed at **four spellings × two
branches** before any licence cell was written. `curl -sI` is 403 in these sessions (16th pass),
so `curl -s -o /dev/null -w '%{http_code}'` was used throughout.

| Agent / repo | Licence (READ, not inferred) | Stars | Pushed | What it is |
|---|---|---|---|---|
| [Trapa-Eureka/retail-mcp](https://github.com/Trapa-Eureka/retail-mcp) | MIT (`LICENSE@main`, 1,069 B) | 0 | 2026-12-28 | Sell-through and inventory BI **MCP server** for multi-store retail |
| [frmoretto/agentic-standards-map](https://github.com/frmoretto/agentic-standards-map) | CC-BY-4.0 (`LICENSE@main`, 18,657 B — *"Attribution 4.0 International"*) | 7 | 2026-12-28 | Who is standardising agentic commerce, where, and what they committed to |
| [dlazy-ai/ecommerce-skills](https://github.com/dlazy-ai/ecommerce-skills) | MIT (`LICENSE@main`, 1,062 B) | 116 | 2026-12-28 | 26 composable `skill.md` files for e-commerce visual production (zh) |
| [Stviat/retail-insight-agent](https://github.com/Stviat/retail-insight-agent) | MIT (`LICENSE@main`, 1,063 B) | 0 | 2026-12-28 | Store-performance comparison, cross-week refund tracing (FastAPI · DuckDB) |
| [Monokayser/ai-ecommerce-analytics](https://github.com/Monokayser/ai-ecommerce-analytics) | MIT (`LICENSE@main`, 1,067 B) | 2 | 2026-12-28 | E-commerce analytics with DuckDB + Streamlit |
| [nexscope-ai/nexscope-ecommerce-api](https://github.com/nexscope-ai/nexscope-ecommerce-api) | 🔴 **MIT *code only*** (`LICENSE@main`, 1,383 B) — catalog, definitions and sample data **excluded** | 20 | 2026-12-28 | Marketplace research / product-image APIs |

**Six rows, because six verified. There is no seventh and none was invented.** Two further
candidates were **re-probed at 15 grant-file spellings × 2 branches** after the shallow 4-spelling
probe proved unsafe (see the correction below), and neither carries a grant file:

| Candidate | Grant file | What it actually declares |
|---|---|---|
| [nexscope-ai/nexscope-ecommerce-skills](https://github.com/nexscope-ai/nexscope-ecommerce-skills) (**156★**) | **none** at 15 spellings × 2 branches | 🔴 its **README badge reads `License: Proprietary`** — declared closed, in a channel no grant-file probe reads |
| [qwqess121/ecommerce-ai-skills](https://github.com/qwqess121/ecommerce-ai-skills) (**24★**) | **none** at 15 spellings × 2 branches | **nothing** — no grant file and no README declaration |

🔑 **These two look identical to every instrument in this KB and they are opposites.** One is
explicitly proprietary and one is silent. **The declaration lives in a README badge**, which is a
fourth channel after the title line, the grant verb and the composition statement — and the only
one of the four that is not in a licence file at all.

🔴 **Correction recorded against this pass's own method (`89-D9`).** The first probe used four
spellings (`LICENSE`, `LICENSE.md`, `LICENSE.txt`, `COPYING`). Checking three published staleness
rows found **two whose grant file sits outside that set**:
`gs1/GS1DigitalLinkToolkit.js` ships **`LICENCE`** — the British spelling — and
`journeyapps/zxing-android-embedded` ships **`COPYING`@master** (11,357 B, Apache). **A
four-spelling probe would have published both as unlicensed.** This KB has swept 12, 15, 26, 41
and 45 spellings in earlier passes and the lesson was already paid for; it was re-learned here
because a shallow probe is quick. **Every absence claim in this pass is at 15 spellings.**

### 🔴 The `UNKNOWN` bucket has been hiding the opposite of "unknown"

`89-P1` sorted the 44 bodies `classify7` cannot classify. **Seven of them are explicitly
proprietary or source-available**, including four `Enterprise Module License` files from
`open-mercato/open-mercato` (*"`@open-mercato/enterprise-kms-driver-aws` is commercial
software"*) and one in **Spanish** — `Treevu-ai/RWA_EUDR_PERU`, *"PROPIETARIO — TODOS LOS DERECHOS
RESERVADOS"*, © SINAPSIS INNOVADORA S.A.C. 🔑 **For a studio, "we could not read the licence" and
"the licence forbids this" are opposite answers, and this KB has been filing them in the same
bucket.** The Spanish case also shows the classifier is **English-only**, which mis-files LATAM
proprietary grants specifically (see `intel/market.md`, LATAM).

🔴 **The standing caution for this file, carried forward and now sharper.** `agents/top.md` has
one licence cell per row. Pass 88 recorded seven rows that cannot be expressed in one. Pass 89
adds the reason the cell is dangerous rather than merely lossy: **a scoped grant reduces to the
name of its permissive half**, and the half that is named is the half that is not the product.
