---
industry: retail
region: Global
updated: 2026-12-28
---

# 🏭 Vertical Platforms — Retail & Consumer

> Real, running commerce/ERP systems you can customise and put an agent layer on top of, instead of
> building a storefront from scratch. **Every license below was read, not inferred** — this layer is where
> retail's licensing traps live, and the public listicles get it wrong consistently.
>
> *This file previously contained a single placeholder row (`| — | — | — | — | Por completar |`) that had
> been live in the KB as data since 2026-07-02.*

## Read this first — the license shape of the retail platform layer

Retail is **unusually lucky**: unlike media (where the platform layer is almost uniformly copyleft), retail
has genuinely permissive, production-grade commerce platforms. That means you rarely need to accept
copyleft to ship a storefront.

The traps are concentrated in the **ERP/CRM** layer and in a few platforms that *look* permissive:

- **`nopSolutions/nopCommerce` is the sharpest trap.** Its "nopCommerce Public License v4.0" is AGPL v3
  **plus a requirement that a visible "powered by nopCommerce" link appear on every single user-interface
  screen**, in the same position, linking to nopcommerce.com — removable only via a paid copyright-removal
  key. That is a hard blocker for any white-label retail client.
- **`vendure-ecommerce/vendure` is GPLv3** (dual-licensed with a commercial VCL), not MIT as commonly
  listed. Default, without a paid agreement, is GPLv3.
- **`PrestaShop/PrestaShop` is OSL-3.0 for core and AFL-3.0 for modules** — two different licenses in one
  repo, which a single "license" field cannot express.
- **`twentyhq/twenty` (CRM) is AGPLv3 + per-file commercial EE + MIT SDK packages.** Public sources
  disagree (one says BSL-1.1, another GPLv3); **both are wrong**. There is an explicit "Twenty Application
  Exception" additional permission under AGPL §7 for building apps against its interfaces.
- **`odoo/odoo` is LGPLv3, not GPL.** This is the single most commercially useful licensing fact in retail
  and it is routinely reported wrong: LGPL means **you can build and sell proprietary Odoo modules**.
- `innocommerce/innoshop` and `beikeshop/beikeshop` are both **Open Software License** — not permissive.

## Platforms — permissive (preferred starting points)

| Platform | Repo | License | Stars | Last push | Stack | Use case |
|---|---|---|---|---|---|---|
| Medusa | [medusajs/medusa](https://github.com/medusajs/medusa) | MIT (1,075 B, read) | 37,346 | 2026-11-21 | Node/TS | Headless commerce. The most adoptable permissive core; modular enough to attach agents per domain |
| Bagisto | [bagisto/bagisto](https://github.com/bagisto/bagisto) | MIT | 28,392 | 2026-11-18 | Laravel/PHP | Full storefront + admin, strong in India/MEA markets |
| Saleor | [saleor/saleor](https://github.com/saleor/saleor) | BSD-3-Clause | 23,591 | 2026-11-20 | Python/GraphQL | GraphQL-native headless commerce; cleanest API surface for agent tooling |
| Spree | [spree/spree](https://github.com/spree/spree) | BSD-3-Clause | 15,848 | 2026-11-20 | Rails | Mature, extensible; good for marketplace models |
| Sylius | [Sylius/Sylius](https://github.com/Sylius/Sylius) | MIT | 8,576 | 2026-11-18 | Symfony/PHP | B2B-leaning commerce with strong domain modelling |
| Shopware | [shopware/shopware](https://github.com/shopware/shopware) | MIT | 3,475 | 2026-11-20 | Symfony/PHP | Strong in DACH/EMEA mid-market |
| Apache OFBiz | [apache/ofbiz-framework](https://github.com/apache/ofbiz-framework) | Apache-2.0 | 1,151 | 2026-11-20 | Java | ERP + CRM + commerce in one framework. **Use this slug** — `apache/ofbiz` is **archived** (last push 2020-04-27) and is what the listicles still link to |

## Platforms — copyleft or restricted (viable, but structure the engagement around it)

| Platform | Repo | License | Stars | Last push | Constraint |
|---|---|---|---|---|---|
| Odoo | [odoo/odoo](https://github.com/odoo/odoo) | **LGPL-3.0** (read, 43,529 B) | 56,000 | 2026-11-21 | LGPL → proprietary modules **are** allowed. The strongest retail ERP story in open source |
| ERPNext | [frappe/erpnext](https://github.com/frappe/erpnext) | GPL-3.0 | 41,489 | 2026-11-21 | Full ERP incl. inventory/POS. GPL → keep customisations as separate apps, expect disclosure |
| Twenty (CRM) | [twentyhq/twenty](https://github.com/twentyhq/twenty) | AGPL-3.0 + EE files + MIT SDKs | 61,273 | 2026-11-21 | Build **against** its interfaces using the AGPL §7 Application Exception and the MIT SDKs |
| WooCommerce | [woocommerce/woocommerce](https://github.com/woocommerce/woocommerce) | GPL-2.0 | 10,607 | 2026-11-21 | Huge SMB install base. Reach it via the Apache-2.0 `bighadj22/Wocart` AI layer rather than forking core |
| nopCommerce | [nopSolutions/nopCommerce](https://github.com/nopSolutions/nopCommerce) | **NPL** = AGPL-3.0 + mandatory per-screen attribution | 10,186 | 2026-11-19 | ⚠️ Avoid for white-label work — see above |
| PrestaShop | [PrestaShop/PrestaShop](https://github.com/PrestaShop/PrestaShop) | OSL-3.0 core / AFL-3.0 modules | 9,259 | 2026-11-20 | Strong in France/Southern Europe/LATAM. Write **modules** (AFL-3.0, permissive-ish), not core patches |
| Vendure | [vendure-ecommerce/vendure](https://github.com/vendure-ecommerce/vendure) | GPL-3.0 (dual w/ commercial VCL) | live (refs=3,168) | — | Modern TS stack, but GPL by default |
| beikeshop | [beikeshop/beikeshop](https://github.com/beikeshop/beikeshop) | Open Software License | 1,988 | 2026-11-17 | Laravel, multilingual; OSL is copyleft |
| innoshop | [innocommerce/innoshop](https://github.com/innocommerce/innoshop) | Open Software License | 670 | 2026-11-19 | Laravel; OSL is copyleft |

## Gap: there is no open-source retail price/markdown engine

Every platform above handles catalogue, cart and checkout. **None** ships pricing optimisation, and no
credible open-source project fills it (see `repos/foundations.md` → Measured gaps). Assortment, markdown
and promotion optimisation are therefore the highest-margin place to build proprietary IP on top of a
permissive base — the client cannot get it off the shelf.

## How to add the AI layer

1. **Pick a permissive base** (Medusa or Saleor if greenfield; Odoo if the client needs ERP breadth and you
   want to sell proprietary modules under LGPL).
2. **Expose the domain as typed tools, not prose** — wrap catalogue/order/inventory as an MCP server. This
   is the step that actually determines whether agents work (see trends #3).
3. **Speak a protocol, not a bespoke API** — implement UCP and/or ACP via the NVIDIA blueprint so the
   client is reachable from ChatGPT and Google surfaces.
4. **Add agents per domain** — merchandising, demand planning, service — each with a scoped tool set.
5. **Keep a human approval step on anything that moves money or price.** Agent-initiated payment consent is
   exactly what AP2 exists to record.

---

## Added 2026-11-22 — PIM, WMS and Digital Product Passport platforms

Yesterday's audit covered storefronts and ERP. The layer missing from this KB entirely was **where product
data actually lives**: the PIM. It is also, measured today, the layer with the *worst* public licence
reporting in all of retail — **three of five PIM licence claims in circulation are wrong.**

### Product Information Management — read the licence table before the feature table

| Platform | Repo | License (as verified 2026-11-22) | ★ / forks | Last push | Verdict for client work |
|---|---|---|---|---|---|
| UnoPim | [unopim/unopim](https://github.com/unopim/unopim) | **MIT** — read, 1078 B, full MIT text, Webkul Software | 11080★ / 193f | 2026-11-20 | ✅ **The only permissive, maintained PIM.** Laravel/PHP, PIM + DAM, vendor markets it with agentic-AI features. Its own vendor page claims MIT in one place and Apache-2.0 in another; the file says MIT. |
| Akeneo Community Edition | [akeneo/pim-community-dev](https://github.com/akeneo/pim-community-dev) | **OSL-3.0** — declared in a **148-byte file named `LICENCE.txt`** (British spelling, `.txt`) | 1053★ / 536f | 2026-11-22 | ⚠️ The de-facto industry standard PIM, but OSL-3.0 is strongly reciprocal with an external-deployment trigger. Not in Globant's permissive set. Also note the copyright line still reads **2013–2017** on a repo pushed today. |
| Pimcore | [pimcore/pimcore](https://github.com/pimcore/pimcore) | ❌ **Pimcore Open Core License (POCL)** — a bespoke 24927-byte vendor agreement, "Last Update: June 2025". **Not an OSI licence.** | 3891★ / 1513f | 2026-11-22 | ❌ **Do not describe Pimcore as open source.** Every listicle — including long-standing "open source alternative" write-ups — still calls the community edition GPLv3. It has not been GPL since June 2025. Highest fork count in the layer (1513), so it does have the real install base; that makes the misreporting more dangerous, not less. |
| AtroPIM / AtroCore | [atrocore/atropim](https://github.com/atrocore/atropim) | GPL-3.0 — read, `master/LICENSE.txt`, 35150 B | 213★ / 36f | 2026-11-19 | ⚠️ Honest, maintained, genuinely configurable. GPL-3.0 rules out proprietary derivative modules. |
| Pimify | [pimify/pimify](https://github.com/pimify/pimify) | Apache-2.0 — read, 11357 B | 23★ / 4f | 2026-11-14 | ⚠️ Correct licence, Python/Django, but 23★ / 4 forks. A starting point to fork, not a platform to stake a programme on. |

**The commercially useful sentence:** in the PIM layer exactly **one of five options is both permissive and
maintained** — UnoPim (MIT). Note also the star/fork anomaly: UnoPim has 11080★ against 193 forks (57:1),
while Akeneo has 1053★ against 536 forks (2:1) and Pimcore 1513 forks. **Stars measure attention; forks
measure deployment.** UnoPim is the right licence bet; Akeneo and Pimcore are where the installed base is.
Plan migrations accordingly rather than assuming the star leader is what the client is running.

### Warehouse / inventory platforms

| Platform | Repo | License | ★ / forks | Last push | Notes |
|---|---|---|---|---|---|
| GreaterWMS | [GreaterWMS/GreaterWMS](https://github.com/GreaterWMS/GreaterWMS) | Apache-2.0 | 4462★ / 1180f | 2026-10-26 | ✅ Largest permissive WMS; originated in Ford Asia-Pacific after-sales logistics. Python/Vue. Strong fork count = real deployments. |
| OpenWMS | [openwms/org.openwms](https://github.com/openwms/org.openwms) | Apache-2.0 | 764★ / 223f | 2026-07-13 | ✅ Java/Spring, modular, more "framework" than product. 4 months since last push. |
| OpenBoxes | [openboxes/openboxes](https://github.com/openboxes/openboxes) | EPL-1.0 | 935★ / 518f | 2026-11-22 | ⚠️ Very active (pushed the day of this pass), strong in health-supply logistics. EPL-1.0 is weak copyleft — file-level reciprocity, generally workable, but it is **not** on the MIT/Apache list. |
| OCA WMS (Odoo) | [OCA/wms](https://github.com/OCA/wms) | AGPL-3.0 | 229★ / 228f | 2026-11-18 | ⚠️ The right answer **if the client already runs Odoo** — and remember Odoo core is LGPL-3.0, so proprietary modules are allowed, but these OCA modules are AGPL. Fork count ≈ star count: pure practitioner repo. |

### Digital Product Passport platforms (EMEA-driven, early)

| Platform | Repo | License | ★ / forks | Last push | Notes |
|---|---|---|---|---|---|
| Eclipse Tractus-X Digital Product Pass | [eclipse-tractusx/digital-product-pass](https://github.com/eclipse-tractusx/digital-product-pass) | Apache-2.0 — read, 11505 B | 50★ / 31f | 2025-09-18 | ✅ Best-licensed DPP viewer, Catena-X/automotive lineage, so it assumes a dataspace. **14 months without a push** — use as a reference implementation, not a dependency. |
| open-dpp | [open-dpp/open-dpp](https://github.com/open-dpp/open-dpp) | AGPL-3.0 — read, 34523 B | 35★ / 19f | 2026-11-22 | ⚠️ The most active DPP platform (pushed the day of this pass), TypeScript. AGPL: run it as a service, do not embed. |
| DPPO (ontology) | [LiUSemWeb/DPPO](https://github.com/LiUSemWeb/DPPO) | ❌ **no licence file** | 11★ | 2026-06-30 | Digital Product Passport ontology from Linköping University. Useful vocabulary, **no grant of rights** — model after it, do not copy it in. |

**State of this sub-layer, stated honestly:** DPP tooling is pre-standard. No ESPR product-group delegated
act has been adopted yet (see `intel/market.md` → EMEA), so every platform here is building against a
moving target. The defensible engagement today is **getting identity and attributes right** (steps 1–3 in
`repos/foundations.md`), because that work is required by DPP, by Sunrise 2027 *and* by agentic commerce —
regardless of which DPP platform eventually wins.

---

## Added 2026-11-22 (pass 2) — till platforms, fiscal platforms and the AGPL inversion

### Point-of-sale platforms that can be customised with AI on top

The retail equivalent of Odoo-for-ERP or OpenMRS-for-healthcare. Verified 2026-11-22 by `ls-remote` plus a
read of the licence file; API licence fields are noted where they disagree with the file.

| Platform | Repo | Licence (read at source) | ★ | Last push | Customisation posture |
|---|---|---|---|---|---|
| **Odoo** (POS + stock + fiscal) | [odoo/odoo](https://github.com/odoo/odoo) | **LGPL-3.0** (API says `NOASSERTION`) | 56025★ | 2026-11-22 | The reference choice. LGPL ⇒ proprietary add-on modules are permitted, which is why Odoo is the standard base for billable vertical work. **But read the AGPL inversion below before promising it for LATAM.** |
| **ERPNext / Frappe** | [frappe/erpnext](https://github.com/frappe/erpnext) | **GPL-3.0** (`license.txt`, Markdown) | 41543★ | 2026-11-22 | POS, warehouse, and the India GST localisation in-tree. GPL ⇒ a modified distribution must be opened; hosting it for one client is fine. |
| **Open Source Point of Sale** | [opensourcepos/opensourcepos](https://github.com/opensourcepos/opensourcepos) | **MIT** (2537 B incl. 26-name roster) | 4530★ | 2026-11-22 | The only permissive *and* maintained standalone till. PHP/CodeIgniter 4 + MySQL, Docker install, multi-tier tax. The clean base when the client wants to own the result outright. |
| **NexoPOS** | [Blair2004/NexoPOS](https://github.com/Blair2004/NexoPOS) | **GPL-3.0** | 1310★ | 2026-11-22 | Laravel/Vue, registers, inventory, most actively developed dedicated POS measured. |
| **Apache OFBiz** | [apache/ofbiz-framework](https://github.com/apache/ofbiz-framework) | **Apache-2.0** | 1151★ / 770f | 2026-11-22 | Still the only Apache-licensed full ERP with a POS module. **Use this slug:** `apache/ofbiz` is archived (last push 2020-04-27) and is what most listicles still link — carried forward from cycle 8. |

**Not usable, despite appearances:** [tngoman/Store-POS](https://github.com/tngoman/Store-POS), 1058★ — the
single highest-starred result for `point of sale retail stars:>=300` — **ships no licence file**.

### Fiscalisation platforms — the layer that makes a till lawful

A POS without fiscalisation is a demo. These are the platform-grade projects, not just libraries:

| Platform | Repo | Licence | ★ | Scope |
|---|---|---|---|---|
| **LibreDTE** (Chile) | [LibreDTE/libredte-app-community](https://github.com/LibreDTE/libredte-app-community) | **AGPL-3.0** | 42★ | Full web application for Chilean DTE/boleta issuance against the SII. Core library `libredte-lib-core` is also AGPL-3.0 (228★ / 166 forks, pushed 2026-11-19). The PHP/Python **API clients are LGPL-3.0**, but they call LibreDTE's *hosted* service — so the permissive path is a dependency on someone else's SaaS, not self-hosting. |
| **Oxalis** (Peppol AP) | [OxalisCommunity/oxalis](https://github.com/OxalisCommunity/oxalis) | **EUPL-1.1+** (declared in `COPYRIGHT`; repo also ships `COPYING.LGPL`) | 150★ | The reference Peppol Access Point, originally built by the Norwegian government agency Difi. Required shape for EU **and** Singapore InvoiceNow. Dormant since 2026-04-16 — the live alternative is `phax/phase4` (Apache-2.0, pushed 2026-11-18). |
| **india-compliance** (India) | [resilient-tech/india-compliance](https://github.com/resilient-tech/india-compliance) | **GPL-3.0** | 286★ / 4725 refs | GST e-invoicing and e-way bills as a Frappe/ERPNext app. The cleanest example in retail of fiscal compliance shipped *as an ERP module* rather than a library. |
| **Odoo OCA localisations** | [OCA/l10n-brazil](https://github.com/OCA/l10n-brazil) · [OCA/l10n-mexico](https://github.com/OCA/l10n-mexico) · [OCA/l10n-chile](https://github.com/OCA/l10n-chile) | **AGPL-3.0** — all three | 376★ / 20★ / 10★ | The modules that make an Odoo POS legal in Brazil, Mexico and Chile. See below. |

### ⚠️ The AGPL inversion — the single most commercially important fact in this pass

Cycle 8 established, correctly, that **Odoo core is LGPL-3.0, not GPL**, and concluded that *proprietary
Odoo modules are allowed* — calling it the most useful licence fact in retail.

**That conclusion inverts the moment the deployment needs LATAM fiscal compliance.** The OCA country
localisations — `l10n-brazil`, `l10n-mexico`, `l10n-chile` — are each **AGPL-3.0**, verified by reading
`LICENSE` at source: 34523 bytes, first line `GNU AFFERO GENERAL PUBLIC LICENSE`, byte-identical to
Ultralytics'. A hosted Odoo that issues NF-e, CFDI or DTE therefore combines LGPL core with **AGPL**
modules, and AGPL's network clause reaches the service your client's customers touch.

Practical consequences, in order of usefulness:

1. **Do not tell a LATAM client "Odoo is LGPL so your modules stay closed."** It is true of the core and
   false of the part that makes them legal.
2. **Keep the fiscal boundary at a process edge.** Run issuance as a separate service speaking a documented
   API, so the AGPL obligation attaches to a replaceable compliance component, not to the client's
   merchandising IP.
3. **Or avoid the Odoo localisation entirely** and build issuance on the permissive national libraries:
   Mexico MIT (`phpcfdi/*`, `python-satcfdi`), Brazil Apache-2.0 (`wmixvideo/nfe`) or LGPL-3.0
   (`sped-nfe`). Chile has no permissive option — `libredte-lib-core` is AGPL-3.0 and there is nothing else:
   `factura electronica DTE SII stars:>=20` returns **0 results**.
4. **Forks, not stars, tell you these are in production.** `l10n-mexico` 20★ / 56 forks, `l10n-chile`
   10★ / 41 forks. They are patched per client, which is also why their licence matters.

### Workforce platforms — the genuinely empty shelf

There is no open-source retail workforce-management platform. `workforce scheduling stars:>=150` returns
exactly one repo, [Staffjoy/v2](https://github.com/Staffjoy/v2) (MIT, 1686★), **abandoned since
2022-12-06**. The honest build is [TimefoldAI/timefold-solver](https://github.com/TimefoldAI/timefold-solver)
(Apache-2.0, 1879★, pushed 2026-11-20) as the constraint engine, with the labour rules, the UI and the
mobile app as Globant-owned work. That is a product, not an integration — and it is the correct way to
describe it in a proposal.

## Added 2026-11-22 (pass 3) — retail media platforms, and the licence trap inside one of them

A retail media network needs four platform pieces: something to **serve** the
ad, something to **identify** the shopper, something to **collect** the
behaviour, and something to **report** to the advertiser. All four exist in
open source. Only one of them is retail-specific, and that one is none of them
— there is **no open-source retail media platform** (see the gap note below).

Every row measured 2026-11-22: refs by `ls-remote`, last commit by bare
`--depth 1` clone, licence read at `raw.githubusercontent.com` with byte size.

### Serve, identify, collect, report

| Platform | Repo | Licence (read at source) | refs | Last commit | Customise with AI on top? |
|---|---|---|---|---|---|
| **Revive Adserver** | [revive-adserver/revive-adserver](https://github.com/revive-adserver/revive-adserver) | ⚠️ **GPL-2.0** (15235B, `master`) | 858 | 2026-11-22 (0d) | The only mature OSS ad server. Alive, but copyleft — wrap, don't embed |
| **Prebid Server** | [prebid/prebid-server](https://github.com/prebid/prebid-server) | Apache-2.0 (10759B, `master`) | 4327 | 2026-11-19 (3d) | Self-hosted auction. Permissive. Add bid-shading / yield models as modules |
| **UID2 Operator** | [IABTechLab/uid2-operator](https://github.com/IABTechLab/uid2-operator) | Apache-2.0 (11348B) | 4067 | 2026-11-22 (0d) | Run your own identity service. The prerequisite for selling audiences |
| **Apache Pinot** | [apache/pinot](https://github.com/apache/pinot) | Apache-2.0 (11356B, `master`) | 17558 | 2026-11-21 (1d) | Advertiser-facing campaign reporting at ad-event volume |
| **Apache Druid** | [apache/druid](https://github.com/apache/druid) | Apache-2.0 (19315B, `master`) | 17408 | 2026-11-21 (1d) | Same role; pick on team familiarity, not features |
| **Apache Superset** | [apache/superset](https://github.com/apache/superset) | Apache-2.0 (11585B, `master`) | 30919 | 2026-11-22 (0d) | The advertiser self-service dashboard, without building a UI |
| **Matomo** | [matomo-org/matomo](https://github.com/matomo-org/matomo) | ⚠️ **GPL-3.0** (35146B) | 12619 | 2026-11-23 (0d) | First-party analytics, self-hosted. Alive but copyleft. ⚠️ default branch is **`6.x-dev`** |

### ⚠️ Snowplow: one product, three licences, and a zero-byte licence file

Snowplow is the usual open-source answer for the first-party behavioural
pipeline a retail media network runs on. Its licence is routinely reported as
Apache-2.0. **That is true only of the repository nobody deploys.**

| Repo | What it is | Licence (read at source) | refs | Last commit |
|---|---|---|---|---|
| [snowplow/snowplow](https://github.com/snowplow/snowplow) | Umbrella / meta repo | **Apache-2.0** (11359B) — and also ships a **0-byte `LICENSE.md`** | 2984 | 2026-10-19 (34d) |
| [snowplow/stream-collector](https://github.com/snowplow/stream-collector) | The collector you actually run | ⚠️ **Snowplow Limited Use License Agreement v1.1 (Nov 2024)** (6637B) | 514 | 2026-10-24 (29d) |
| [snowplow/enrich](https://github.com/snowplow/enrich) | The enrichment you actually run | ⚠️ **Snowplow Limited Use License Agreement v1.1** (6637B) | 1061 | 2026-10-24 (29d) |
| [snowplow/snowplow-javascript-tracker](https://github.com/snowplow/snowplow-javascript-tracker) | The tag in the storefront | **BSD-3-Clause** (1546B) | 5941 | 2026-11-07 (15d) |

So the two server-side components that carry every event — collector and
enrich — are under a **proprietary limited-use licence**, while the repo an
SBOM scanner or a listicle points at declares Apache-2.0, and the browser
tracker is BSD-3. A team that reads "Snowplow is Apache-2.0" and builds a
client's retail media data pipeline on it has mislicensed the core of the
platform.

**The 0-byte `LICENSE.md` deserves its own note.** `snowplow/snowplow` ships
both `LICENSE` (Apache-2.0, 11359B) and `LICENSE.md` at **zero bytes**. Tooling
that prefers the `.md` variant, or that merely tests for a filename, reads an
empty grant. Cycle 8 established that **a short licence file is a pointer, not
a licence**; this pass adds the degenerate case — **an empty licence file is
not a licence either, and it can mask a real one sitting beside it.**

**Generalised rule, and it is the most reusable thing in this pass: the licence
of a product is not the licence of its repository — it is the licence of each
component you deploy.** Audit per artefact, not per project. Cycle 8 reached
the same place from Meilisearch (a 468-byte pointer declaring `MIT AND
OpenLDAP AND BUSL-1.1`); Snowplow is the same lesson with the components split
across four repos instead of one file.

### ⚠️ Second default-branch trap this pass

`matomo-org/matomo`'s default branch is **`6.x-dev`**, not `main` or `master`.
With `facebookexperimental/Robyn` (default `accuracy/allocator_v2_fixes`), that
is **two of this pass's repos whose default branch is neither `main` nor
`master`**. Anyone cloning for a client build gets development code; any ingest
measuring liveness via the default branch measures the wrong branch. **Resolve
the default branch, then measure `main`/`master` by name too.**

### Gap: there is no open-source retail media platform

Searched 2026-11-22. `retail media stars:>=50` returns **one** repo and it is a
2020 machine-learning tutorial. `retail media network stars:>=10` returns
**three** and all three are Windows DxDiag dumps. `clean room advertising
stars:>=50` returns **zero**.

Meanwhile `ad server stars:>=200` returns **51**. The generic adtech platform
layer is populated; the retail-shaped layer does not exist. There is no Odoo of
retail media, no OpenMRS of retail media — **nothing to fork.** A retail media
capability is assembled from the permissive rows above, which is what
`compose/patterns.md` Patterns 14–16 do, and it is therefore a place where
Globant's integration work is the product rather than a thin layer over
someone else's platform. This joins markdown/assortment optimisation (cycle 8)
and shelf vision (pass 2) on the short list of retail capabilities with **no
open-source floor at all**.

---

## Added 2026-11-23 — returns, repair and disposition platforms

### Gap first: there is no open-source returns management platform

Stated before the table, because this is the commercially important fact. The
returns-platform market is entirely commercial — ReverseLogix, Loop, Narvar,
AfterShip, goTRG, SAP Intelligent Returns Management, Pivotree/YANTRA. A
dedicated search for open-source equivalents found **no open-source returns
management platform of any size**, and the code-level searches agree:
`reverse logistics` → 364 repos whose only non-trivial entry is an unlicensed
national-lab research tool; `disposition engine` → 22 repos, zero relevant.

This is the same shape as the retail-media gap recorded on 2026-11-22 (pass 3)
and the price/markdown gap recorded earlier: **a large, well-funded software
category with no open-source floor at all.**

### What does exist: returns as a module inside a platform you already run

Returns in open source are not a product, they are a module. These are
verified by fetching the module definition from the repository, not inferred
from marketing pages:

| Platform | License | The returns/repair capability, verified | Verification |
|---|---|---|---|
| **Odoo** (Community) | LGPL-3.0 | Ships a first-class **`Repairs`** app (`addons/repair`), summary *"Repair damaged products"*, explicitly covering the **warranty concept**, stock impact of a repair, and repair quotations. Present in 17.0, 18.0 and master. | `addons/repair/__manifest__.py` → HTTP 200 on all three branches |
| **ERPNext** | GPL-3.0 | Ships a **`Warranty Claim`** doctype (`erpnext/support/doctype/warranty_claim`), plus credit-note/return flows against Delivery Note. | `warranty_claim.json` → HTTP 200 on `develop` |
| **Mage-OS / Magento** | MIT (module) | [mage-os/module-rma](https://github.com/mage-os/module-rma) — a standalone **MIT** RMA module, 23★/14f, pushed 2026-11-17. The only permissively licensed standalone RMA component found anywhere. | `git ls-remote` + `LICENSE` 1071 B |

The licence consequence is the one this KB already documented on 2026-11-22
(pass 2) and it applies again, unchanged: **Odoo's LGPL and ERPNext's GPL make
the returns module safe to deploy and configure, and unsafe to fork into a
proprietary hosted product.** The Mage-OS RMA module is the only piece of this
layer that can be freely re-licensed into a client's closed codebase.

### The disposition layer has no platform — assemble it

Since 19 July 2026 an EU large company must decide and evidence the
disposition of unsold apparel and footwear (ESPR Article 25 — see
`intel/market.md` → EMEA). No platform implements this. The honest assembly,
all permissive:

| Component | Repo | License | Role |
|---|---|---|---|
| Decision/rules engine | [apache/incubator-kie](https://github.com/apache/incubator-kie) | Apache-2.0 | Drools rules expressing *reuse / repair / recycle / destroy* per jurisdiction. 6344★, pushed 2026-11-20. |
| Condition grading | [open-edge-platform/anomalib](https://github.com/open-edge-platform/anomalib) | Apache-2.0 | Defect/anomaly scoring on the inbound unit. 6416★, pushed 2026-11-20. |
| Reverse route | [VROOM-Project/vroom](https://github.com/VROOM-Project/vroom) + [Project-OSRM/osrm-backend](https://github.com/Project-OSRM/osrm-backend) | BSD-2-Clause | Route the graded unit to the chosen destination. |
| Product identity & evidence | Digital Product Passport stack already in this file | mixed — see the DPP section above | Carries the disposition record. |

**Note the licence inversion against the rest of retail:** the *platform* layer
here is copyleft (Odoo LGPL, ERPNext GPL) while the *disposition* components
are all Apache-2.0/BSD/MIT. That is the opposite of the store plane, where the
platforms were permissive and the fiscal libraries copyleft.

### ⚠️ Repair platforms: the EU created a duty and open source did not respond

The Right to Repair Directive (EU) 2024/1799 has applied since **31 July
2026**, and `right to repair` on GitHub returns **272 repos whose top results
are all automotive** — `jakka351/Opium-Den-OEM` (65★, unlicensed, Chinese
vehicle OEM tooling) and VW component-protection documentation. There is **no
consumer-goods repair-management platform** in open source. Odoo's `Repairs`
app, above, is the closest thing that exists, and it was not built for this
directive.

This is a genuine, dated, unserved platform gap in EMEA.

---

## Added 2026-11-23 (pass 5) — the price plane: what the platforms do and do not ship

### Correction to this file

The section above headed *"Gap: there is no open-source retail price/markdown
engine"* says that *"no credible open-source project fills it"* and that
assortment, markdown and promotion optimisation have no floor. **Half of that
survives re-measurement and half does not.** Corrected:

- **Promotions and discounting: there is now a real, permissive, agent-native
  option.** [offerkit/offerkit](https://github.com/offerkit/offerkit) (**MIT**,
  `LICENSE` 1073 B read, 58★, pushed 2026-11-20).
- **Elasticity estimation: well equipped and permissive** — see
  `repos/foundations.md` → MODEL.
- **Markdown/clearance optimisation: the gap is real**, and the stronger
  statement is that all three retail-specific attempts **carry no licence
  grant**, not merely that they are absent.

### Price capability by platform — what is in-tree today

| Platform | Repo | License | Price capability in-tree | What is missing |
|---|---|---|---|---|
| **Medusa** | [medusajs/medusa](https://github.com/medusajs/medusa) | **MIT** (`LICENSE` 1075 B, read in cycle 8; API still reports `NOASSERTION`) | Price lists with schedules, region/currency pricing contexts, promotion module | No elasticity, no markdown optimiser. Compliance available as a **third-party MIT plugin** (below) — the only platform with one. |
| **Saleor** | [saleor/saleor](https://github.com/saleor/saleor) | **BSD-3-Clause** | Channel-based pricing, discounts, vouchers, promotions via API | No compliance layer, no price-history ledger, no optimiser. |
| **Odoo** | [odoo/odoo](https://github.com/odoo/odoo) | **LGPL-3.0** (43529 B, read in cycle 8 — **not** GPL) | Pricelists with rules and formulas, discounts, coupon/promotion programmes | No elasticity, no reference-price ledger. **LGPL means a proprietary pricing module is permitted** — the most commercially useful licence fact in this KB, and it applies directly here. |
| **OfferKit** | [offerkit/offerkit](https://github.com/offerkit/offerkit) | **MIT** | Discount engine (fixed/percentage, caps, product and collection eligibility), **stackable atomic redemptions**, gift-card balance ledger, loyalty tiers and points ledger, referrals, customer segments, validation rules | Not a pricing engine: it decides *offers*, never the base price. No elasticity, no markdown. |

**Why OfferKit is worth a row of its own.** It is the first platform-layer repo in
this KB built **agent-first rather than agent-adapted**: the MCP server is a
first-class surface, and **every mutating endpoint declares its risk level**
(`safe` / `mutating` / `destructive`) so an LLM host can render the appropriate
confirmation. Procedures opt into MCP exposure declaratively via `.meta()`.
Distribution is one Docker image (`ghcr.io/offerkit/offerkit`) bringing up web,
worker, Postgres and Redis; OpenTelemetry-ready. The README states **MIT
first-party packages, no CLA, no paywalled commercial features** — which, given
how often this KB has caught that claim being false at the platform layer
(nopCommerce's mandatory UI link, Meilisearch's BUSL Enterprise parts, Snowplow's
three licences in one product), is a claim to verify at integration time rather
than accept. The `LICENSE` file itself reads clean MIT at 1073 B.

**Caveat proportional to its size:** 58★ and 173 refs. This is an early project.
Appropriate as a *component you fork and own*, not as a dependency you assume will
be maintained for the life of a client platform.

### The compliance plugin — the only one of its kind, and the shape to copy

[zanreal-labs/medusa-consumer-compliance](https://github.com/zanreal-labs/medusa-consumer-compliance)
(**MIT**, 1064 B read, 0★, pushed **2026-11-22**). Medusa v2 plugin covering the
Omnibus 30-day lowest price, unit prices, GPSR safety information, the online
withdrawal function of Directive (EU) 2023/2673, and the reviews and
**personalised-pricing** disclosures. Documentation in English and Polish; the
legal basis of every rule, with sources and dates, in `docs/legal.en.mdx`. It
states plainly that it supports compliance and does not guarantee it.

**The reusable design, independent of Medusa:**
- Records **every price a customer could see**, per variant **and pricing
  context** (region and currency, price lists and their schedules as applied).
- Three capture paths — product/price events, an **hourly sweep**, and on-demand
  **backfill** — because event streams drop.
- **Never edits a recorded price.** Append-only by construction.
- Retains at least the regulatory window, **400 days by default**.
- **Warns when the history is incomplete**, and when a "reduced" price is not
  actually below the reference. The second check is the one that catches a
  merchandising mistake before a regulator does.
- Encodes member-state variation explicitly: **Poland did not adopt art. 6a(5)**,
  so each step of a gradual reduction is measured on its own; plus goods on offer
  for under 30 days, perishables, relaunch after a break, and the label UOKiK
  expects.

**The platform gap this establishes, stated precisely.** One MIT plugin, for one
platform, in one member state's specifics, at 0 stars, one day old, covering one
of the four regional duties on this plane. Saleor, Odoo, Shopware, Spree and
Bagisto have **nothing equivalent**, and the Digital Fairness Act proposal of
2026-11-11 would widen the duty (RRP-based savings claims restricted, a
consumer-set **maximum price** written into the agent contract by Art. 26). This
is a **dated, named, unserved platform gap in EMEA** — the second such gap this
KB has recorded, alongside the ESPR Art. 25 disposition engine from pass 4.

### Measured: the platform layer does not price, and nothing adjacent fills it

**[measured 2026-11-23]** `promotion engine stars:>=50` returns **2 repos** —
OfferKit and a 2018 Chinese "new retail" demo (`cinoliu/Promotion-engine`, MIT,
98★, dead 2018-10-16). `discount engine stars:>=30` returns **5**, of which the
only real ones are a 2017 Rails coupon gem (`fnando/coupons`, MIT, 141★, dead
2017-05-25) and `ByteSizedMarius/rewerse-engineering` (MIT, 98★ — a German grocer
API client, not an engine). `Smile-SA/elasticsuite-for-retailer` (OSL-3.0, 18★)
is **dead since 2024-08-29** and carries the same Open Software License family
this KB flagged for innoshop and beikeshop in cycle 8.

**Deliberate exclusion, because the names mislead:**
[getlago/lago](https://github.com/getlago/lago) (AGPL-3.0, 10,910★) and
[meteroid-oss/meteroid](https://github.com/meteroid-oss/meteroid) (AGPL-3.0,
1,369★) are the two largest repos that appear under retail pricing vocabulary.
They are **SaaS metering and subscription billing** — usage tracking, invoicing,
plan management. They do not price merchandise, and they are **AGPL**, so
selecting one by name would be both a fit error and a licence error.

---

## Added 2026-11-23 (pass 6) — fulfilment and last-mile platforms

Real systems that run a fulfilment operation and can take an AI layer on top. Licences read from the
raw file on the default branch, 2026-11-23.

### Platform table — read the licence column first

| Platform | Repo | License | Stars | Last push | What it is | Can you white-label it? |
|---|---|---|---|---|---|---|
| Fleetbase | https://github.com/fleetbase/fleetbase | AGPL-3.0 | 4,799 | 2026-11-20 | Modular logistics & supply-chain OS: dispatch, drivers, fleet-ops, storefront extensions | Only with the AGPL obligation accepted, or a commercial licence from the vendor |
| Openship | https://github.com/openshiporg/openship | AGPL-3.0 | 1,680 | 2026-11-17 | Order router: channels (Shopify/Woo) → 3PLs and fulfilment partners | Same constraint |
| Apache OFBiz | https://github.com/apache/ofbiz-framework | Apache-2.0 | 1,151 | 2026-11-22 | ERP with order management, inventory and shipment in-tree | **Yes** — the only permissive full platform at this step |
| OpenBoxes | https://github.com/openboxes/openboxes | EPL-1.0 | 936 | 2026-11-22 | WMS: stock movements, lots, picking | Yes, with EPL file-level source obligations |
| InvenTree | https://github.com/inventree/InvenTree | MIT | 7,890 | 2026-11-23 | Inventory system of record with a strong plugin API | **Yes, unconditionally** |
| Traccar | https://github.com/traccar/traccar | Apache-2.0 | 8,176 | 2026-11-22 | GPS fleet tracking, 200+ device protocols | **Yes** |
| Beckn ONIX | https://github.com/beckn/beckn-onix | MIT | 101 | 2026-11-19 | Network node for a Beckn/ONDC open commerce network | **Yes** |
| HotWax Fulfillment | https://github.com/hotwax/fulfillment | Apache-2.0 | 9 | 2026-11-17 | Store-fulfilment app (in-store pick/pack/ship) | Yes, but it is small — read it as a worked example |
| OpenOMS | https://github.com/openoms-org/openoms | **Elastic License 2.0** | 33 | 2026-09-02 | Order management for e-commerce | **No — ELv2 is not open source.** It forbids offering the software to third parties as a managed service |

### ⚠️ The licence inversion on this plane, and it is the opposite of the price plane

On the price plane (pass 5) the platforms shipped nothing and the components were permissive. Here
the **components are permissive and the platforms are copyleft**: every solver, routing engine and
geocoder worth using is Apache/BSD/MIT, while the two largest platforms (Fleetbase, Openship) are
AGPL-3.0 and the most-advertised OMS is Elastic License.

The practical consequence for an engagement: **assemble, do not adopt.** A fulfilment platform built
from OFBiz or InvenTree plus OR-Tools/VROOM plus Photon/Pelias is entirely permissive end to end and
can be delivered as a client-owned, closed product. Starting from Fleetbase or Openship because they
look finished imports AGPL into the core of the client's operations.

### Gap: there is no open-source delivery-promise engine, and no platform ships one

None of the platforms above computes a delivery date. OFBiz and InvenTree hold stock; Fleetbase and
Openship route orders once the promise is already made; OpenBoxes moves stock inside a warehouse.
The number the shopper actually sees — "arrives Thursday" — is computed nowhere in the open-source
estate (see `repos/foundations.md` → Step 1, 7 repos worldwide, none above 1 star).

### Gap: the fiscal/legal document layer for freight is empty in Europe and full in LATAM

An EU shipment increasingly needs an electronic consignment note (eCMR) and, from 9 July 2027,
authorities must accept freight data from certified eFTI platforms. The open-source response to that
is **one repository with zero stars and no licence**. Meanwhile a Brazilian shipment's fiscal document
(NF-e) and its carrier labels are covered, under MIT, in https://github.com/codespar/mcp-dev-latam.
A European retailer has more regulation and less code than a Brazilian one on exactly this step.

## Added 2026-11-26 (pass 7) — platforms that can carry a merchandise plan

The question for this plane is narrower than "which commerce platform": it is **which running system
already holds a merchandise master, a purchase order and an inventory valuation**, so that an open-to-buy
engine has somewhere to read from and write to. That rules most storefronts out.

| Platform | Repo | License | Stars | Last push | Fit for the buying office |
|---|---|---|---|---|---|
| frePPLe | https://github.com/frePPLe/frepple | **MIT core, dual-licensed** | 787 | 2026-11-26 | The only open planning platform with a real demand/capacity/replenishment data model. License read from `COPYING`: free of charge under MIT, with a paid tier from frePPLe bv for additional functionality and support. **Use it as the planning spine; verify which features sit behind the commercial tier before promising them.** |
| ERPNext | https://github.com/frappe/erpnext | GPL-3.0 | 41,661 | 2026-11-26 | Holds merchandise master data, purchasing, sales, inventory valuation and financial planning in one schema — which is exactly the substrate an OTB needs. **GPL-3.0: integrate across a network/service boundary, do not link an optimiser into it.** The assortment-planning curated list reaches the same conclusion independently. |
| Apache OFBiz | https://github.com/apache/ofbiz-framework | Apache-2.0 | 1,151 | 2026-11-26 | Catalog management, promotion & pricing management, order management under a permissive license. The only Apache-2.0 option at this layer, which makes it the default when a client will not accept copyleft anywhere in the stack. Dated UI; the data model is the asset. |
| Odoo (Community) | https://github.com/odoo/odoo | **LGPL-3.0** | 56,125 | 2026-11-26 | Purchase, inventory and a planning module, with the largest install base here. **License read from `LICENSE` on `master`: LGPLv3** — the API reports `NOASSERTION` and public listicles routinely get this wrong. LGPL is weaker copyleft than ERPNext's GPL, so module-level extension is viable; the Enterprise edition is a separate proprietary license. |

### What is deliberately not in this table

- **No assortment, space-planning or trade-promotion platform**, open or dual-licensed, exists to list.
  The category is commercial only — Oracle Retail Merchandise Financial Planning, Blue Yonder, RELEX,
  Anaplan, Aptos, o9 and SAP are the names that recur, and none has an open counterpart. Stated here as
  an **informed gap**, not an omission.
- **Akeneo PIM** (`akeneo/pim-community-dev`, 1,053★, 2026-11-23) is adjacent and relevant, but its
  license could not be verified from this session: the API returns `NOASSERTION` and all seven license
  filenames 404 on `master` while `README.md` returns 200. Per this KB's own rule that is normally proof
  of absence — but Akeneo is widely described as open-source, so the likelier explanation is a license
  path this probe does not reach. **Unresolved. Do not quote a license for it until a shallow clone
  settles it.** Flagged for the next pass.
- **OpenEC**, named inside the merchandising curated list as an AGPL-3.0 open-source retail analytics
  platform, **did not resolve** in a `search/repositories` query. Not written as data.

## Added 2026-11-28 (pass 8) — platforms that already model a due date

Real, deployed systems for the perishable plane. **Licence read as file bytes on the default branch**,
2026-11-28. Read the licence column first: this plane is overwhelmingly copyleft, and the one MIT platform
is scoped at the household.

| Platform | Repo | Licence (file, bytes) | Stars / forks | Default-branch commit | What it gives a client build |
|---|---|---|---|---|---|
| **grocy** | [grocy/grocy](https://github.com/grocy/grocy) | **MIT** — read (`LICENSE.md`), 1095 B | **9714★ / 840f** | 2026-11-13 | "ERP for your fridge": stock held **by lot with a best-before date**, FEFO consumption order, expiry and near-expiry reporting, batch/location moves. The only mature MIT system in retail open source where **the due date is a first-class field rather than an attribute**. Scope caveat below — it is a household app, and its data model is the asset, not its UI. |
| **Open Food Network** | [openfoodfoundation/openfoodnetwork](https://github.com/openfoodfoundation/openfoodnetwork) | AGPL-3.0 — read (`LICENCE.txt`), 34519 B | **1305★ / 809f** | **2026-11-27** | A production multi-enterprise marketplace for short food supply chains: producers, hubs, order cycles, variable weights, delivery windows. Deployed by food hubs in a dozen-plus countries. The most *operationally real* food platform in open source. AGPL — run as a service. |
| **Foodsoft** | [foodcoops/foodsoft](https://github.com/foodcoops/foodsoft) | AGPL-3.0 — read (`LICENSE.md`), 34976 B | 361★ / 162f | **2026-11-27** | Food-cooperative ordering and distribution: group orders, order cycles, article/supplier catalogues, settlement per member. Fifteen-plus years in continuous production use in European co-ops. GitHub reports `NOASSERTION`; **the file is AGPL-3.0**. |
| **Open Food Facts** | [openfoodfacts/openfoodfacts-server](https://github.com/openfoodfacts/openfoodfacts-server) | AGPL-3.0 — read, 34522 B | 1220★ / 716f | **2026-11-27** | Not a retail platform — the **product-data substrate** underneath one: ingredients, allergens, nutrition, Nutri-Score/NOVA/Eco-Score, taxonomies in many languages. Pair the AGPL server with the **Apache-2.0** `openfoodfacts-dart` client when the client's own code must stay proprietary. |
| **kitchen-safety** | [MustrHQ/kitchen-safety](https://github.com/MustrHQ/kitchen-safety) | AGPL-3.0 — read, 34522 B | 0★ / 0f | 2026-10-26 | Self-hosted HACCP temperature records: login-free tablet front end for staff, protected admin, PWA. **The only working HACCP app found with a licence at all.** Its README is explicit that it does not replace a business-specific HACCP plan. ⚠️ Search results described this repo as MIT — **the file is AGPL-3.0, 34522 B**. |
| **GeoRoots Editor** | [georoots/editor](https://github.com/georoots/editor) | GPL-3.0 — read, 35148 B | 1★ / 0f | 2026-10-21 (pushed 2026-11-25) | Browser-based creation, checking and editing of **EUDR** plot geolocation data, built with the **European Forest Institute**. All processing on the user's device. Its own FAQ is the useful caveat: it checks *geometric and structural validity only* — a clean result is not a compliance verdict. |

### ⚠️ Scope caveat on grocy, stated plainly because the star count will tempt someone

grocy is **9,714★ and MIT** — by a wide margin the most attractive licence/maturity combination in this
plane — and it is **a household inventory app**. It has no multi-store model, no supplier EDI, no POS
integration, no concept of a priced-by-weight retail line. What it does have, and what nothing else in open
source has under a permissive licence, is **a correct, battle-tested model of stock held by lot with a due
date, consumed FEFO**. Use it as the reference model (or the embedded engine for a small-format pilot); do
not propose it as a grocery platform. This is the same trap pass 6 flagged on `berndruecker/flowing-retail`
— a sample is not a product — in the opposite direction: here it is a *product*, for the wrong buyer.

### ⚠️ The licence shape of this plane: copyleft platforms, permissive standards

Six platforms: **one MIT (household-scoped), three AGPL-3.0, one GPL-3.0, and the only permissive options
in the whole plane are the standards libraries** (`gs1-syntax-engine`, `openfoodfacts-dart`,
`openepcis-core`, all Apache-2.0 — see `repos/foundations.md`). This is the **same inversion as the
fulfilment plane (pass 6)**: components permissive, platforms copyleft, therefore **assemble, do not
adopt**. A fully client-owned fresh-food system is reachable from the already-in-KB permissive base
(`InvenTree` MIT, `ofbiz-framework` Apache-2.0) **plus** this plane's Apache-2.0 date/trace libraries — and
is *not* reachable by forking any platform in the table above.

### What is deliberately not in this table

- **No ERP's fresh module.** Odoo and ERPNext (both already extensively in this KB) do carry lot expiry and
  FEFO removal strategies. They are not re-listed as a fresh-food finding, because counting a general ERP's
  expiry field as a perishables platform inflates this plane — the same error pass 9 of media-kb named when
  it refused to count a publishing-side repo in a recording-side tier.
- **No cold-chain platform, because there is none.** Hobby firmware only; the best-licensed one has been
  dormant since 2023-08-27. Written up as a gap in `repos/foundations.md`, not softened into a row here.
- **`O-Nics/haccp`** (multi-tenant HACCP API, Laravel 12) — **no licence file under ten spellings**,
  0★, 2026-10-07. Real code, legally unusable, so no row.
- **`N2026-2025/eudr-deforestation-radar`** and **`m1hamuha/EUDR-Compliance-Assistant`** — both pushed
  within the last month, both with **no licence file**. Not written as data.

---

## Added 2026-11-29 (pass 9) — what the platform layer ships for search, and the licence that comes with it

The question a retail engagement actually asks is not "which search engine?" but "what does the platform we
already run give us, and what does accepting it cost legally?" Verified 2026-11-29, licences read by bytes.

### Platforms and components that ship real search merchandising

| Platform / module | Repo | License (read) | Stars | Last push | What it ships on this plane |
|---|---|---|---|---|---|
| ElasticSuite (Magento 2) | [Smile-SA/elasticsuite](https://github.com/Smile-SA/elasticsuite) | ⚠️ **OSL-3.0** (`LICENCE.md`, 10,364 B) | 807 | 2026-11-27 | Faceted search, virtual categories, result-position rules, search-term reporting, autocomplete. **The only open retail search-merchandising product in existence** |
| Typesense for Magento 2 | [run-as-root/Typesense-Magento-2](https://github.com/run-as-root/Typesense-Magento-2) | **MIT** | 13 | 2026-11-28 | Swaps Magento/Mage-OS search onto Typesense. Permissive glue — but see the engine's own GPL-3.0 below |
| OpenSearch Search Relevance Workbench | [opensearch-project/search-relevance](https://github.com/opensearch-project/search-relevance) | **Apache-2.0** | 16 | 2026-11-24 | Query sets, judgment lists and A/B experiments as a first-party platform feature |
| InstantSearch (front end) | [algolia/instantsearch](https://github.com/algolia/instantsearch) | **MIT** (1,088 B) | 4,064 | 2026-11-27 | Search UI: facets, autocomplete, result grids. MIT widgets from a closed-SaaS vendor, usable against your own engine via an adapter |

### ⚠️ The licence shape of this plane: the platform is permissive, the search module is not

Pass 2 recorded retail's "AGPL inversion" — permissive POS, copyleft fiscal component. **This plane
produces the same inversion one layer up, and it is worse because the module is the one clients actually
want.** Magento/Mage-OS core is OSL-3.0/AFL-3.0; ElasticSuite, the merchandising module, is OSL-3.0; and
stacking Typesense underneath adds GPL-3.0. A retailer can end up with three copyleft licences in the
search path and a procurement document that says "open source, no licence cost".

**OSL-3.0, stated plainly, because almost no one prices it:** OSI-approved strong copyleft, with a patent
retaliation clause and an **external-deployment** trigger — making the modified work available over a
network counts as distribution. It is **not** GPL-compatible, so OSL code and GPL code cannot be combined
into one derived work. Practical consequence: customisations *inside* ElasticSuite are reciprocal, so put
client-specific ranking logic in a **separate service** the module calls, not in a fork of the module.
That is Pattern 39 in `compose/patterns.md`.

### Gap: no retail platform ships query understanding, and none ships ranking disclosure

Measured, not assumed:

- **Query understanding is not a platform feature.** The only maintained open implementation is
  [querqy/querqy](https://github.com/querqy/querqy) (Apache-2.0, 201★) — a *library* for Java engines, not
  a module in any commerce platform. Odoo, Spree, Saleor, Medusa, Sylius and Vendure ship keyword or
  trigram search with no synonym/intent layer; adding one is integration work in every case.
- **No platform ships a ranking-parameter disclosure surface.** `ranking transparency disclosure platform
  stars:>=5` → **0**. Under P2B Article 5 and DSA Article 27(2) this is a published-document obligation for
  EMEA marketplaces (see `intel/trends.md`), and no commerce platform generates it. The deliverable is a
  page plus an auditable record of what the ranking actually weighted — and it does not exist anywhere.

### What is deliberately not in this table

- **The engines themselves** — OpenSearch, Vespa, Solr, pg_textsearch, Typesense, Elasticsearch, ParadeDB,
  Manticore, Infinity. They are infrastructure, not platforms you customise, and they are tabled with
  byte-read licences in `repos/foundations.md`.
- **`quickwit-oss/quickwit`** (Apache-2.0, 11,823★) — log/observability search. Off-plane despite the
  stars and the vocabulary.
- **Vendor SaaS** (Algolia, Bloomreach, Constructor, Coveo, Lucidworks, Fast Simon). They dominate this
  plane commercially and none is open source. `Alpha-Park/genpark-bloomreach-ai-semantic-merchandising-search-reranker-skill`
  (0★, `NOASSERTION`, 2026-11-17) is a *Bloomreach-inspired* personal project, not a platform — not tabled.

---

## Added 2026-11-29 (pass 10) — packaging compliance & environmental-measurement platforms

Real, installable systems that a retailer's packaging and sustainability team can run, in the Odoo /
OpenMRS / Moodle sense: customisable platforms with AI layered on top, not libraries. Licences read as
bytes; dates are `pushed_at` (any branch).

| Platform | Repo | Licence (read, bytes) | Stars | `pushed_at` | Why it is on this shelf |
|---|---|---|---|---|---|
| **UK packaging EPR service (DEFRA)** | [DEFRA/epr-calculator-api](https://github.com/DEFRA/epr-calculator-api) + ~109 sibling repos | **OGL v3** (`LICENCE.md`, 337 B pointer) | 3★ (5★ on `epr-common-data-api`) | 2026-11-26 (44 of the estate pushed in 30 days) | ✅ **The only complete, legally operating EPR scheme implementation in the open, anywhere.** Fee calculator (**336,915 lines of C#**), producer journey, regulator service, payment service, data archive, obligation checker. OGL v3 allows commercial adaptation with attribution. Treat it as the reference architecture for any EPR engagement on earth, including the US. |
| **OpenPPWR Community** | [open-ppwr/openppwr](https://github.com/open-ppwr/openppwr) | **Apache-2.0** (11356 B, full text) | 0★ / 1f | 2026-10-23 | ⚠️ **The only purpose-built open PPWR platform** — and its `compliance-core` is **19 lines**. Real monorepo (API/web/worker + 10 packages), tenant-aware with PostgreSQL RLS, 5,577 lines of SQL migrations. Honest about being a Community Public Beta with orchestration withheld. **Adopt for the data model; do not promise the engine.** |
| **openLCA** | [GreenDelta/olca-app](https://github.com/GreenDelta/olca-app) | **MPL-2.0** (`LICENSE.txt`, 16725 B) | 273★ / 70f | 2026-11-26 | ✅ The reference open LCA desktop platform — the Odoo of this plane: mature, customisable, with a real user base and a commercial sponsor (GreenDelta). Embed [`olca-modules`](https://github.com/GreenDelta/olca-modules) (MPL-2.0, 58★/**40f** — a used library, not an admired one) rather than driving the GUI. |
| **Activity Browser** | [LCA-ActivityBrowser/activity-browser](https://github.com/LCA-ActivityBrowser/activity-browser) | **LGPL-3.0** (`LICENSE.txt`, 7651 B) | 211★ / 76f | **2026-11-29** | ✅ The analyst's workbench over Brightway, committing the day of this pass. **LGPL — ship it as a tool your analysts run, not as a component inside a product.** The right answer when the client wants to own and inspect their own footprint modelling. |
| **Frappe/ERPNext + packaging compliance app** | [saschafo/packaging_compliance](https://github.com/saschafo/packaging_compliance) | **AGPL-3.0** (34522 B) | 3★ / 0f | 2026-08-31 | ⚠️ PPWR tracking (materials, substance thresholds, recyclability grades) **as a Frappe app**, so it inherits a real ERP's master data instead of inventing its own. The pragmatic route for a client already on ERPNext. **AGPL network copyleft: fine inside a client's walls, fatal for a hosted Globant multi-tenant service.** |
| **Apache OFBiz** | [apache/ofbiz-framework](https://github.com/apache/ofbiz-framework) | **Apache-2.0** (`LICENSE`, 11905 B) | 1150★ / 773f | 2026-11-28 | Already in this KB as an ERP/e-commerce suite; re-listed here **only to flag a mirror trap that would have mismeasured it.** |

### ⚠️ The mirror trap, because it would have cost someone this platform

`apache/ofbiz` reports **804★, Apache-2.0, `pushed_at` 2020-04-27, default branch `trunk`** — six and a half
years idle, and it looks abandoned. **It is not the project.** The live repository is
`apache/ofbiz-framework`: **1150★ / 773f, pushed 2026-11-28**, with `apache/ofbiz-plugins` (179★/223f,
2026-11-27) beside it. The stale repo even holds the *larger* share of inbound links and a plausible star
count, so a star-ranked search surfaces the corpse first. **Generalises to every Apache-family project in
every industry: a foundation's GitHub presence is often a set of mirrors of varying freshness. Check for a
`-framework`, `-core` or `-main` sibling before declaring an Apache project dead.** This is the same class
as pass 10's Brightway finding (147★ metapackage, 19 months stale, live components beneath it) — **twice in
one pass, so it is a pattern, not an accident: the repo carrying the stars is frequently not the repo
carrying the code.**

### The genuinely empty shelf on this plane

- **No deposit-return / reverse-vending platform**, open or semi-open, in any jurisdiction. The UK's scheme
  opens **1 October 2027** with a legally mandated return point in every participating grocery store, and
  there is no open software for it — including none for the England/Wales **glass divergence**.
- **No producer-side EPR platform for any US state.** The obligation is annual and arrives every 31 May.
- **No open Recicla+ (Brazil) certificate accounting**, despite it being a tradeable instrument.
- **No open eco-modulation fee calculator outside DEFRA's.** This matters commercially: PPWR makes
  recyclability-grade modulation **mandatory**, so every EU producer will need this arithmetic, and the only
  working open implementation of fee modulation on earth is a British government C# service.

## Added 2026-11-30 (pass 11) — the HR, clock and payroll platform layer, and why it inverts this file's usual advice

This file's standing finding is that retail's *commerce* platform layer is unusually permissive. **The
labour platform layer is the opposite, and it is the sharpest licence inversion recorded in this KB.**
Searching the platform tier for a system that holds the clock, the leave and the payslip returns ten
substantial systems. **Nine are copyleft or source-available. The two permissive ones are small.**

### Platforms — permissive (the only two, and both carry a caveat)

| Platform | Repo | Licence (bytes read) | Stars | Last push | What you get |
|---|---|---|---|---|---|
| OpenClockwork | [patrickschiller/openclockwork](https://github.com/patrickschiller/openclockwork) | **Apache-2.0** (11,311 B) | 17★ | 2026-11-23 | Self-hosted time tracking and attendance for teams. **The only permissive clock-of-record found.** Caveat: 17★ and young — this is an adoption risk, not a licence risk |
| Jorani | [jorani/jorani](https://github.com/jorani/jorani) | **MIT** (1,098 B) | 413★ | 2026-04-04 | Leave and overtime management, multi-language, established. Caveat: ~8 months since last push, and it covers **leave and overtime only** — not scheduling, not payroll |

### Platforms — copyleft or source-available (viable, but structure the engagement around it)

| Platform | Repo | Licence (bytes read) | Stars | Consequence for an engagement |
|---|---|---|---|---|
| Frappe HR | [frappe/hrms](https://github.com/frappe/hrms) | GPL-3.0 (34,916 B) | 9,137★ | The best-maintained full HRMS: attendance, leave, payroll, self-service payslips. Sits on `frappe/erpnext` (41,745★, GPL-3.0), already held in this KB. Deploy-and-configure is clean; **shipping a derived product is not** |
| Horilla | [horilla/horilla-hr](https://github.com/horilla/horilla-hr) | LGPL-2.1 (26,525 B) | 1,532★ | Django suite incl. attendance, payroll, biometrics. **LGPL permits linking from proprietary code** — the most workable copyleft here if you keep modifications at the boundary |
| OrangeHRM | [orangehrm/orangehrm](https://github.com/orangehrm/orangehrm) | GPL-3.0 (35,822 B) | 1,165★ | Long-established; mature module coverage |
| Kimai | [kimai/kimai](https://github.com/kimai/kimai) | AGPL-3.0 (34,522 B) | 5,189★ | The best-supported open time tracker, and the one the whole MIT agent tier points at. **AGPL reaches network use** — if you host it for the client's staff, the obligation is live |
| solidtime | [solidtime-io/solidtime](https://github.com/solidtime-io/solidtime) | AGPL-3.0 (34,366 B) | 9,159★ | Modern time tracker, same AGPL network reach |
| Ever Gauzy | [ever-co/ever-gauzy](https://github.com/ever-co/ever-gauzy) | AGPL-3.0 (34,522 B) | 8,910★ | Broad work/time/payroll platform |
| MintHCM | [minthcm/minthcm](https://github.com/minthcm/minthcm) | AGPL-3.0 (35,182 B) | 440★ | **The only MCP/A2A-native HCM measured**, and it advertises "no vendor lock-in" while its AGPL closes the commercial door — the most useful *reference architecture* in the tier |
| Akaunting | [akaunting/akaunting](https://github.com/akaunting/akaunting) | **BSL 1.1 — not open source** (3,653 B) | 10,354★ | **Do not put this in a proposal.** Production use capped at two users / one company / one thousand invoices; no white-labelling; no accounting service. Change License is **GPLv3**, so waiting four years yields copyleft, not permissive |

**Odoo's HR and payroll modules** inherit Odoo Community's LGPL-3.0 rather than carrying a separately read
grant; this KB's existing Odoo guidance and its AGPL-isolation pattern apply unchanged. Flagged as
**licence inherited from the platform, not byte-read this pass.**

**TimeTrex is a measured dead end, not an option.** All three GitHub variants fail on either licence or
liveness: `maestrano/timetrex` (AGPL-3.0, last push 2016-04-19), `aydancoskun/timetrex-community-edition`
(AGPL-3.0, 2023-01-08), and `timetrex/TimeTrex` under the vendor's own account (**no licence**,
2018-11-06). Licences here are API-reported, not byte-read, because none of them is adoptable regardless.
Listicles still rank TimeTrex as a leading open-source option; its best-maintained copy has not moved in
nearly three years.

### What this means for how you add the AI layer here

The usual advice in this file — take a permissive platform, put agents on top — **does not survive this
tier.** The adoptable platforms are a 17★ clock and a leave tracker; everything with real module coverage
is GPL, AGPL or BSL. Three consequences, in order of how often they will decide a deal:

1. **Let the client own the system of record.** If the retailer already runs a workforce suite, integrate;
   the MIT agent tier in `agents/top.md` exists precisely because wrapping someone else's clock is the
   only permissive position available. Two independent MIT MCP servers for 7shifts and one each for
   FactorialHR and PeopleSoft are the shape of that work.
2. **If something must be self-hosted, split the clock from the compute.** `openclockwork` (Apache-2.0)
   or `jorani` (MIT) as the record, `timefold-solver` (Apache-2.0) as the roster engine, and the
   permissive MIT connector `KhaledBinAmir/biometric_integration` where clock hardware is involved —
   noting that connector targets **Frappe HRMS**, so adopting it pulls a GPL core in behind it. That seam
   is where the licence decision actually lands.
3. **Horilla is the copyleft to pick if a copyleft is unavoidable**, because LGPL-2.1 permits linking from
   proprietary code where GPL-3.0 and AGPL-3.0 do not. Verified genuine: 26,525 B, first line
   `GNU LESSER GENERAL PUBLIC LICENSE`, Version 2.1.

---

## Added 2026-12-01 (pass 12) — accessibility posture of the real platforms

> Every licence below was **re-read as bytes** on 2026-12-01, not carried forward. Two of this KB's
> standing platform claims changed. Stars and `pushed_at` from `search/repositories` the same hour.

### The platform licence table, re-verified

| Platform | Repo | Licence — **read 2026-12-01** | Stars | Push | Change vs this KB's record |
|---|---|---|---|---|---|
| Odoo | [odoo/odoo](https://github.com/odoo/odoo) | **LGPL-3.0** — `LICENSE` 43,529 B, explicit | 56,227★ | 2026-12-01 | ✅ **Holds.** "Odoo is LGPLv3, not GPL" re-confirmed; proprietary modules still permitted |
| Medusa | [medusajs/medusa](https://github.com/medusajs/medusa) | ⚠️ **MIT core + proprietary Enterprise Edition** | 37,531★ | 2026-11-30 | 🔴 **CHANGED.** KB recorded "MIT" |
| Bagisto | [bagisto/bagisto](https://github.com/bagisto/bagisto) | MIT | 28,438★ | 2026-11-25 | ✅ Holds |
| Saleor | [saleor/saleor](https://github.com/saleor/saleor) | BSD-3-Clause | 23,622★ | 2026-11-30 | ✅ Holds |
| Spree | [spree/spree](https://github.com/spree/spree) | BSD-3-Clause | 15,861★ | 2026-11-30 | ✅ Holds |
| WooCommerce | [woocommerce/woocommerce](https://github.com/woocommerce/woocommerce) | GPL-2.0 | 10,617★ | 2026-12-01 | ✅ Holds (copyleft, as recorded) |
| Sylius | [Sylius/Sylius](https://github.com/Sylius/Sylius) | MIT | 8,576★ | 2026-12-01 | ✅ Holds |
| Vendure | [vendurehq/vendure](https://github.com/vendurehq/vendure) | ⚠️ **Dual GPL-3.0 CE / commercial** — `LICENSE.md` 1,861 B | 8,628★ | 2026-12-01 | 🔴 **MOVED + not permissive** |
| Shopware | [shopware/shopware](https://github.com/shopware/shopware) | MIT | 3,480★ | 2026-12-01 | ✅ Holds |

### 🔴 Correction — Medusa is no longer plain MIT

`medusajs/medusa` reports `NOASSERTION`. Its `LICENSE` (1,402 B) begins:

> *"Except for the Enterprise Edition materials identified in ENTERPRISE-LICENSE.md, the repository is
> licensed under the MIT License below. The Enterprise Edition materials are not licensed under the MIT
> License…"*

`ENTERPRISE-LICENSE.md` (3,520 B) is explicit:

> *"The Enterprise Edition materials … are proprietary software. … You may use, reproduce, modify,
> distribute, or otherwise exploit the Enterprise Materials only under a separate, valid commercial
> agreement with MedusaJS, Inc. … **Possession of or access to the source code does not grant a license.**"*

**This is the Meilisearch shape**, already recorded in `agents/top.md`: a permissive core with a
non-open-source tier in the same repository. The MIT core remains fine. **Any Medusa engagement now needs a
per-feature check of whether a module is EE-marked before it is built on** — and the KB's blanket claim
"Medusa (MIT)" in `intel/trends.md` §4 has been corrected this pass.

**`vendure-ecommerce/vendure` no longer resolves.** The project is `vendurehq/vendure`, dual-licensed
GPL-3.0 Community Edition / Vendure Commercial License. Not a permissive option; any KB reference to
Vendure as a permissive storefront was wrong.

### Accessibility posture — what you actually inherit from each platform

**The uncomfortable finding: no open-source commerce platform ships a documented WCAG 2.2 AA / EN 301 549
conformance claim for its default storefront.** `ecommerce accessibility stars:>=10` returns **10
repositories in all of GitHub**, and none of them is a platform's conformance artefact. Practical reading
per layer:

| Layer | What you inherit | What you must build |
|---|---|---|
| **Admin / back office** (Odoo, Saleor dashboard, Medusa admin) | Nothing conformance-wise. These are internal tools and are generally the **worst**-performing surfaces in an audit | If store staff include disabled employees, the admin is an *employment* obligation, not a consumer one — a separate legal theory, and one no platform addresses |
| **Default storefront theme** | Varies, undocumented, and untested | Assume non-conformance. Budget a full audit of the theme, not just the pages |
| **Checkout** | The highest-risk surface and the most customised | Checkout is where US litigation concentrates and where EAA "service" obligations bite hardest. Audit it first |
| **Component layer** | 🟢 **This is the one bright spot.** [vuestorefront/storefront-ui](https://github.com/vuestorefront/storefront-ui) (MIT, 2,823★, pushed 2026-11-27) ships accessible *commerce* widgets | Replace hand-rolled variant pickers, quantity steppers and mini-carts with these. Cheapest real win in the plane |
| **PDF attachments** (size guides, manuals, warranties) | Nothing — and these are in scope as part of the service | [ASUCICREPO/PDF_Accessibility](https://github.com/ASUCICREPO/PDF_Accessibility) (MIT, 138★) is the only open starting point |
| **Product images / alt text** | Nothing at any platform | **No open-source generator exists.** `alt text generation stars:>=50` → 3, one real, PDF-only. Build it (Pattern 51) |

### The reference implementation a competitor already published

[PublicisSapient/accessible-ecommerce-demo](https://github.com/PublicisSapient/accessible-ecommerce-demo)
— **MIT, 30★, 14 forks, pushed 2026-03-27.** A named competitor maintains the public, permissively
licensed accessible-storefront reference. It is small, but it is the artefact a client asks for, and it
carries the competitor's name. Globant has no equivalent in any of the twelve industry KBs.

### Customisable platforms worth pairing with this plane

- **Odoo (LGPL-3.0, 56,227★)** — website builder + eCommerce + POS in one estate. LGPLv3 permits
  proprietary modules, so an accessibility-remediation module is commercially shippable. The single most
  reusable platform fact in this KB, re-verified for the fourth consecutive pass.
- **Saleor (BSD-3-Clause, 23,622★)** — headless; the storefront is yours, so the accessibility obligation
  is entirely yours. Clean permissive licence, no inherited conformance.
- **Bagisto (MIT, 28,438★)** / **Sylius (MIT, 8,576★)** / **Shopware (MIT, 3,480★)** — genuinely MIT
  platforms, so remediation work can be delivered as proprietary modules without licence friction.
- **WooCommerce (GPL-2.0, 10,617★)** — the largest installed base in LATAM and EMEA SMB retail, and
  copyleft. Remediation here ships as GPL. Note the KB's existing WordPress bridge pattern.

## Added 2026-12-01 (pass 13) — age-restricted retail: the platform layer that does not exist

### Gap first, because it is the finding

**There is no open-source commerce platform with an age-assurance capability.** Measured 2026-12-01:

| Query | Result |
|---|---|
| `point of sale age restricted alcohol tobacco` | **0 repositories** |
| `odoo age restriction pos module` | **0** |
| `medusa plugin age verification` | **0** |
| `vape dispensary open source ecommerce` | **0** |
| `openfront keystone commerce` | **0** |
| `saleor age verification` | 11 hits, **none usable** — NiceHash terms of service (83★), two privacy policies, one repo named `REAL-ESTATE-AGENT`; the single on-topic hit `magetop/magento2-age-verification` is 1★, **unlicensed**, last pushed **2023-03-15** |

This is the **fourth** consecutive empty platform shelf this KB has recorded, after price/markdown
(pass 5), returns management and workforce management. It is also the most surprising: unlike those, this
one has a **statutory deadline attached in four regions simultaneously**, and the duty applies to
retailers who already run these platforms.

### The one real platform artefact located

| Platform | Licence (byte-read) | ★ | Push | Note |
|---|---|---|---|---|
| [openshiporg/openfront-vape](https://github.com/openshiporg/openfront-vape) | MIT (1,064 B `dffda80278be`) | 0★ | **2026-12-01** | "Open source Shopify alternative built on Next.js and Keystone.js", published under a **vape-specific** name. Pushed on the day of measurement. **0★ — this is a starting point, not a proven platform**, and nothing in it was verified to implement an age gate; the name signals the vertical, not a capability |

**Stated honestly:** one repository, zero stars, and no verified age-gate feature. That is the entire
open-source platform layer for age-restricted retail. It is reported because an informed gap is
information, and because `openfront-vape` is the only address worth watching.

### What to build on instead — compose, do not adopt

Since no platform carries this duty, the viable structure is a **verification service beside the
platform**, not a module inside it. The permissive pieces exist at every layer except the platform:

| Layer | Use | Licence |
|---|---|---|
| Credential verification | [procivis/one-core](https://github.com/procivis/one-core) (eIDAS 2.0, ISO 18013-5) | Apache-2.0 |
| Relying-party service | [pipe23-org/zk-age-verifier](https://github.com/pipe23-org/zk-age-verifier), [tripledownab/tessio-verifier](https://github.com/tripledownab/tessio-verifier) | Apache-2.0 |
| Evidence record | [keri-foundation/mdoc-interop](https://github.com/keri-foundation/mdoc-interop) | Apache-2.0 |
| Issuer trust-list check | [eu-digital-identity-wallet/av-srv-trust-validator](https://github.com/eu-digital-identity-wallet/av-srv-trust-validator) | Apache-2.0 |
| Duty / consent model | [jeffersongoncalves/laravel-lgpd-minors](https://github.com/jeffersongoncalves/laravel-lgpd-minors) and siblings | MIT |
| Store signal (app retail) | [zigapovhe/age_range_signals](https://github.com/zigapovhe/age_range_signals) | MIT |
| Estimation (where ID may not be required) | [paplhjak/Facial-Age-Estimation-Benchmark](https://github.com/paplhjak/Facial-Age-Estimation-Benchmark) | MIT |

### ⚠️ The platform-layer licence warning that applies here

The obvious move — fork
[av-app-android-wallet-ui](https://github.com/eu-digital-identity-wallet/av-app-android-wallet-ui)
(**309★**, the most-starred artefact in the plane) and rebrand it for a client — selects **EUPL-1.2**, a
**reciprocal** licence, for a client deliverable. The Commission's **libraries** are Apache-2.0 and its
**specification** is CC-BY-4.0. Build from the spec, link the libraries, and leave the app alone. This is
the same class of error as pass 2's EUPL fiscalisation finding and pass 3's Snowplow split — **third
instance in this KB of one publisher shipping one plane under several licences.**

### The proprietary market this would displace

Named for competitive awareness; none is open source and none was verified beyond its market presence:
**Yoti**, **Veriff**, **Ondato**, **AgeWallet**, **k-ID**, **Incode**, **Jumio**, **Persona**. The
distinguishing feature they sell is **indemnity**, not technology — which is precisely why the US market
(29 statutes, no published format) is a vendor market and the EU market is not. See `intel/market.md`.


---

## 2026-12-02 (pass 14) — the fiscal till plane: real platforms you can put a lawful till on

### The platform artefacts located, and what each one actually gives you

| Platform | Repo | Licence (bytes) | Traction | Push | Role on this plane |
|---|---|---|---|---|---|
| **Open Source Point of Sale** | [opensourcepos/opensourcepos](https://github.com/opensourcepos/opensourcepos) | ⚠️ **MIT + two appended obligations** (2537 B, `d0feb2cbd116`) — read the warning below | 4542★ | 2026-12-01 | The till itself: PHP/CodeIgniter 4, multi-tier tax modelled, sales/inventory/customers. |
| **ErpNet.FP** | [erpnet/ErpNet.FP](https://github.com/erpnet/ErpNet.FP) | **0BSD** (651 B, `f12328d75e4b`) | 138★ | **2026-12-01** | A cross-platform HTTP server that drives **certified fiscal printers** — the correct way to touch a certified device from code you own. |
| **ERPNext / Frappe localisations** | [ERPGulf/zatca_erpgulf](https://github.com/ERPGulf/zatca_erpgulf) **MIT** (1064 B, `353310cde818`) 65★ · [ERPGulf/myinvois](https://github.com/ERPGulf/myinvois) MIT 32★ · [Rocket-Quack/erpnext_tse](https://github.com/Rocket-Quack/erpnext_tse) **GPL-3.0** (35149 B, `3972dc9744f6`) 12★ | mixed | — | 2026 | The one platform with *per-country* fiscal apps. Note the licence split: the Gulf apps are MIT, the German TSE app is GPL-3.0. |
| **Balaka** | [artivisi/balaka](https://github.com/artivisi/balaka) | **Apache-2.0** (10774 B, `88f42951abba`) | 48★ | 2026-11-24 | 🇮🇩 Indonesian SME accounting (Spring Boot 4 + Postgres), the Coretax-era substrate. |
| **Dontesta Fisco Hub** | [amusarra/dontesta-fisco-hub](https://github.com/amusarra/dontesta-fisco-hub) | **MIT** (1086 B, `49818b59bb12`) | 4★ | 2026-11-03 | 🇮🇹 Local management/analysis of FatturaPA **and Corrispettivi Telematici** — the only permissive Italian artefact found that touches the receipt side. |

### ⚠️ The platform warning that changes a white-label engagement — `opensourcepos` is not plain MIT

The KB's own **Pattern 10** names `opensourcepos` as the till for the zero-copyleft LATAM build and concludes
*"Total copyleft obligation of this build: none."* The copyleft statement is correct. The implication that the
build is obligation-free is **not**. Reading the 2537-byte `LICENSE` (standard MIT is ~1070 B) shows the MIT
text followed by 26 copyright lines and then **two appended clauses**:

> *"Additionally, you cannot claim copyright or ownership of the Software."*
>
> *"The footer signatures with version, hash and URL link to the official website of the project MUST BE
> RETAINED, MUST BE VISIBLE IN EVERY PAGE and CANNOT BE MODIFIED."* — in the format
> `"© 2010 - current year · opensourcepos.org · version - commit"` or `"Open Source Point of Sale"`.

**This is a non-removable third-party brand mark on every screen of the client's till.** It is not copyleft
and it does not reach your other code, but it is flatly incompatible with a white-labelled POS delivered
under a retailer's own brand — which is the normal shape of this engagement. Consequences to carry:

- **Raise it before the SOW, not during UAT.** The remedy is a licence conversation with the maintainers, a
  negotiated exception, or a different till — all cheap in week one and expensive in month six.
- **GitHub's API reports `NOASSERTION` for this repo, and the API is right.** A `grep -i mit` tabulates it
  as plain MIT. This is the **second** time in the fleet's record that `NOASSERTION` was *informative* rather
  than noise (legal pass 21 found the first, `lexguard-mcp`), and the obligation here is heavier: that one
  wanted credit in product documentation, this one wants an unmodifiable mark on every page.
- It is a **new licence failure mode for the register: MIT-plus-unmodifiable-UI-attribution.**

### What to compose instead, by gate type

The platform question on this plane has a different answer per jurisdiction, because the gate differs:

1. **Certified-device countries (🇩🇪 🇮🇹 🇧🇷-SP 🇦🇷-controlador).** Do **not** look for an open fiscal core —
   it cannot exist. Buy the certified device or cloud TSE, drive it through **ErpNet.FP (0BSD)** or the
   vendor's own SDK, and put your IP in the till, the export and the agent layer. Own the **DSFinV-K**
   export outright (permissive libraries exist, see `repos/foundations.md`) — it is the artefact the auditor
   actually reads, and the one place in a German engagement where open source is both legal and good.
2. **Credential countries (🇸🇦 🇨🇱 🇧🇷-NFC-e 🇦🇷-ARCA 🇵🇪).** Compose entirely from permissive libraries;
   there is no device to buy. This is the only group where a fully open lawful till is achievable.
3. **Reporting-API countries (🇬🇷 🇲🇾 🇹🇼).** Thinnest integration of all — a REST client and a queue.
   `firebed/aade-mydata` (MIT) or `klsheng/myinvois-php-sdk` (MIT) and you are substantially done.
4. **🇺🇸 No fiscal obligation at all.** Do not sell fiscalisation into North America. Sell **nexus and
   rate determination**, where the real work is, and expect to integrate a commercial API rather than
   replace it.

### The proprietary market this would displace

Certified-device jurisdictions are served by **fiskaly** and **fiskaltrust** (cloud TSE / middleware, both
publish MIT client stubs while the certified component stays closed — the licence pattern tells you exactly
where the moat is), Italy by the registered RT manufacturers, Brazil-SP by SAT device vendors, and the US
sales-tax layer by **Avalara, TaxJar and TaxCloud**. In every case the open connectors exist and the
certified or data-holding core does not — which is the commercial shape of this entire plane.

---

## 2026-12-02 (pass 15) — the landed-cost plane: the platform layer already has half of this, and it is the half nobody sells

**The finding, and it should change the shape of the proposal.** On most planes this KB has opened, the vertical
platform layer is the gap: the agents exist, the platforms do not. Here it is reversed. **Landed-cost
*allocation* is a shipped, first-class feature of all three major open ERPs** — it has been for years — while
the classification and filing layer has no permissive supply at all.

Verified by fetching the module file itself, not by reading a feature list, with a negative control:

| Platform | ★ | Licence | Landed-cost module | Probe result |
|---|---|---|---|---|
| [odoo/odoo](https://github.com/odoo/odoo) | **56270** | `NOASSERTION` on the repo — LGPL-3 core with an enterprise edition; **read the split before quoting** | `addons/stock_landed_costs` | `__manifest__.py` → **HTTP 200, EXISTS** (core addon, not OCA, not third-party) |
| [frappe/erpnext](https://github.com/frappe/erpnext) | **41803** | **GPL-3.0** | `Landed Cost Voucher` doctype | `landed_cost_voucher.py` → **HTTP 200, EXISTS** |
| [tryton/tryton](https://github.com/tryton/tryton) | **249** | **NONE** on this mirror (project states GPL-3.0) | `modules/account_stock_landed_cost` | `tryton.cfg` → **HTTP 200, EXISTS** |
| *negative control* | — | — | `addons/stock_definitely_not_a_module` | **HTTP 404, MISSING** — the probe discriminates |

### What each platform actually gives you, and what it still will not do

| Platform | Gives you out of the box | Does **not** do, and will not | Licence posture for a client build |
|---|---|---|---|
| **Odoo** | Allocates freight, duty, insurance and handling across a receipt's lines by value, weight, volume or quantity, and carries the result into inventory valuation | Decide the HS code; fetch a duty rate; file anything | LGPL-3 core allows proprietary modules alongside. **The enterprise/community split is the real commercial risk**, not the copyleft — confirm which edition the client runs before scoping |
| **ERPNext** | The same allocation as a `Landed Cost Voucher` against a Purchase Receipt, posting to inventory | Same three omissions | **GPL-3.0.** Deliver configuration plus an independently-licensed external service over the API; do not distribute a derived app |
| **Tryton** | A dedicated accounting module for landed cost on stock moves; the cleanest double-entry treatment of the three | Same three omissions | GPL-3.0. Small community — a maintenance argument, not a licence one |
| **[saleor/saleor](https://github.com/saleor/saleor)** (**23627★**, **BSD-3-Clause**) | No landed-cost module; **the most permissive licence at this scale** and a tax/plugin interface | Nothing on this plane out of the box | **The preferred base when duty must be shown pre-purchase to the shopper**, because BSD-3 imposes nothing on what you build on top |
| **[medusajs/medusa](https://github.com/medusajs/medusa)** (**37581★**, `NOASSERTION`) | Modular commerce; a natural host for a duty-at-checkout module | Nothing on this plane out of the box | Label needs byte-level confirmation before a SOW — do not quote `NOASSERTION` as permissive |

### The three-layer read a studio should actually sell

The platform layer is not the deliverable here. The honest architecture on this plane has three layers, and
**open source covers exactly one of them**:

1. **Allocation (solved, free, in the ERP).** Do not build this. Configure Odoo's `stock_landed_costs` or
   ERPNext's Landed Cost Voucher and move on. Rebuilding it is the most common avoidable cost on this plane.
2. **Determination (open supply is thin and mostly unlicensed).** Which code, which rate, which origin rule.
   The only self-contained, permissively-licensed classifier found is
   [dcd887/hs-code-mcp-server](https://github.com/dcd887/hs-code-mcp-server) (**MIT**, 1063 B
   `bf71f6d53e01`) and it is China-only; the EU option
   ([hscode-info/hscode](https://github.com/hscode-info/hscode)) is an MIT client over a **hosted** engine. This
   layer is build-or-buy, and the buy side is Avalara / Zonos / iCustoms.
3. **Filing (cannot be open, in any jurisdiction).** Requires the right to make entry — a status held by a
   licensed person, not a capability held by software. Partner; never scope a component.

### ⚠️ Platform-level consequence of the 2026 EU reform that affects the platform choice itself

Secondary sources (law firms and tax consultancies — **no primary text was readable this pass**, see
`intel/market.md`) report that the new Union Customs Code names **the seller or the platform as the "importer
for distance sales"** from **21 September 2027**. If that holds, a marketplace platform stops being a passive
host on this plane and becomes the party carrying the import obligation.

**Why this matters for a platform decision now:** a retailer choosing a commerce platform in 2026 for a 2027
launch is choosing where the importer-of-record data model has to live. None of the five platforms above models
an importer-of-record, a customs value distinct from the sale price, or a per-consignment duty line today.
**That is a real, dateable gap in the open platform layer** — and the only one on this plane where a studio can
credibly be early rather than late.


## 2026-12-02 (pass 16) — the stored-value plane: the platform layer has the ledger and sells the liability

**The shape of this plane's platform layer, measured not assumed.** Every real retail platform can *issue* a
gift card. **Not one of them manages it as a regulated liability** — no platform found this pass models a
dormancy clock per jurisdiction, a breakage estimate, an escheat remittance, a PSD2 limited-network threshold,
or the single-/multi-purpose VAT classification. The platforms give you the *instrument*; the *obligations*
are unbuilt in all of them. That is the gap, and it is the same gap in all four regions.

### Real platforms you can put stored value on

| Platform | Licence (bytes · sha256) | Files · last commit | Stored-value reality |
|---|---|---|---|
| [medusajs/medusa](https://github.com/medusajs/medusa) | MIT + EE carve-out (1402 B · `cf67cc556c17`) | 25592 · 2026-12-02 | **The one to start from.** `packages/plugins/loyalty/` in the open tree, with gift-card, store-credit and RBAC integration tests. |
| [odoo/odoo](https://github.com/odoo/odoo) | LGPL-3.0 (43529 B · `abc09dad5f84`) | 51598 · 2026-12-02 | The Odoo-for-ERP analogue on this plane: Community loyalty/coupon/gift-card modules, customisable, LGPL linking terms. Enterprise is proprietary. |
| [frappe/erpnext](https://github.com/frappe/erpnext) | GPL-3.0 `license.txt` (35149 B · `3972dc9744f6`) | 6114 · 2026-12-02 | Full retail ERP with POS and a loyalty programme. Copyleft: host it, don't embed it. |
| [saleor/saleor](https://github.com/saleor/saleor) | BSD-3-Clause (1562 B · `70e2aa445120`) | 4731 · 2026-12-02 | Most permissive licence of the large platforms. Gift-card surface not verified in tree this pass — declared gap. |
| [sylius/sylius](https://github.com/sylius/sylius) | MIT (1069 B · `46923e16ba0c`) | 12054 · 2026-11-23 | Strong promotions core; gift cards via plugins. Note the trademark licence at root. |
| [bagisto/bagisto](https://github.com/bagisto/bagisto) | MIT (1078 B · `a76aa4a4405c`) | 4343 · 2026-11-25 | Laravel; permissive and live. |
| [vendure-ecommerce/vendure](https://github.com/vendure-ecommerce/vendure) | GPL-3.0 CE **or** commercial (root `LICENSE.md` 1861 B · `b78a9d11922d` is a choice document) | 5978 · 2026-12-02 | Capable platform, but **gift cards are the paid plugin**, enabled by its GPL §7 plugin exception. |
| [nopSolutions/nopCommerce](https://github.com/nopSolutions/nopCommerce) | **nopCommerce Public Licence v4.0** (2285 B · `47abfefc624b`), non-OSI | 6751 · 2026-12-02 | Gift cards ship in the product; read the bespoke licence first. |
| [open-giftcard/open-giftcard](https://github.com/open-giftcard/open-giftcard) | Apache-2.0 (11358 B · `cfc7749b96f6`) | 612 · 2026-09-07 | Not a storefront — a **dedicated stored-value platform**. Use it beside a storefront, not instead of one. |

### The platform layer that does not exist, named precisely

Searched this pass and **not found at any licence**: a platform or module that computes the PSD2 limited-network
€1m rolling-12-month figure at issuer level across countries; a dormancy/escheat engine with per-jurisdiction
rules; a breakage estimator wired to the revenue ledger; a classifier for EU single- vs multi-purpose vouchers;
a Mexican `monedero electrónico` integration honouring the SAT authorised-issuer list. The only artefact that
touches any of this is an **unlicensed** NAUPA II prototype ([RonKat2008/escheat-agent](https://github.com/RonKat2008/escheat-agent)).

**Commercial reading.** On the age-restricted plane (pass 13) the platform layer "did not exist" because no
one had published a format. Here the reason is different and better for a studio: **the platforms deliberately
stop at the instrument, because the obligations are jurisdictional and they sell globally.** A vendor cannot
ship Arizona's dormancy rule or Beijing's 20% custody ratio; an integrator can. The unbuilt layer is unbuilt
for a structural reason, which means it will stay unbuilt.

### The honest caveat on this table

Licence, file count and commit date are first-hand. **"Stored-value reality" is read from the tree only for
Medusa** (module paths and test files inspected). For Odoo, ERPNext, Sylius, Bagisto and nopCommerce the
capability claim comes from vendor documentation and was **not** verified in the tree this pass — verify before
quoting it to a client. Saleor's gift-card surface is an explicit gap.

## 2026-12-02 (pass 17) — the legal-metrology plane: the platform layer splits by whether it touches the instrument

The useful question for this plane is not "which platform is open?" but **"does this platform talk to the weighing instrument, or does it only read what the instrument printed?"** Those are different engagements, with different risk. Every licence below was fetched and hashed this pass (`raw.githubusercontent.com`, the one GitHub host reachable from this session).

### The platform layer, measured

| Platform | Licence (bytes / sha256-12) | Weighing posture — measured, not assumed |
|---|---|---|
| [odoo/odoo](https://github.com/odoo/odoo) | **LGPL-3.0** (43529 / `abc09dad5f84`) | **Talks to the instrument.** Ships `iot_drivers/.../serial_scale_driver.py` (Toledo 8217), a POS scale screen, a scale abstraction and a **WebSerial** browser path. The only platform in this table with a real instrument driver in the open edition. |
| [opensourcepos/opensourcepos](https://github.com/opensourcepos/opensourcepos) | MIT (2536 / `0ccd43e0b5ac`) | **Reads what the instrument printed.** Tree measured at 1,739 paths: exactly **one** weight-related path, `app/Models/Tokens/Token_barcode_weight.php` — a **price/weight-embedded barcode** token. No port, no protocol, no driver. Last commit **2026-12-02** (same day as measurement) — the liveliest platform here. |
| [medusajs/medusa](https://github.com/medusajs/medusa) | MIT (1074 / `fba491b177f6`) | No weighing layer. Headless commerce; weight is a product attribute, not a measurement. |
| [saleor/saleor](https://github.com/saleor/saleor) | BSD (1561 / `4670a9848d2a`) | No weighing layer. |
| [spree/spree](https://github.com/spree/spree) | BSD (1627 / `3c923075142d`) | No weighing layer. |
| [bagisto/bagisto](https://github.com/bagisto/bagisto) | MIT (1077 / `c6dca3b0db5b`) | No weighing layer. Laravel; strong in APAC/India deployments. |
| [sylius/sylius](https://github.com/sylius/sylius) | **MIT text, untitled file** (1068 / `90a80b8ff2e7`) | No weighing layer. See `repos/foundations.md` pass 17, failure shape (9): the licence file never says "MIT". |
| [vendure-ecommerce/vendure](https://github.com/vendure-ecommerce/vendure) | **GPL-3.0 OR commercial** (LICENSE.md 1860 / `a1006365b4e4`) | No weighing layer. **Dual-licensed:** the file states the default without a Vendure Commercial License agreement is **GPLv3** (Community Edition). Structure the engagement before you pick it. |
| [nopSolutions/nopCommerce](https://github.com/nopSolutions/nopCommerce) | **AGPL-3.0** (LICENSE.md 2284 / `93ee093d8e56`) | No weighing layer. AGPL — the network clause makes this the most constrained option in the table for a hosted deliverative. |

**Do not link `floreant/floreantpos`.** It is the most-cited open-source hospitality POS in secondary sources and **it does not resolve** (`git ls-remote` fails). No URL for it appears in this pass.

### How to put the AI layer on this, lawfully

The architecture that works is forced by where the gate sits, and it is the same three boxes in every region:

1. **The approved instrument** determines the weight. You buy it; you never build it. It carries its own model approval and, in most regions, a per-unit verification seal.
2. **An open driver/bridge** moves that number into software: Odoo's `serial_scale_driver.py` (LGPL-3.0, in-platform) or `syncpulse-scale-bridge` (GPL-3.0, over the wire, out-of-process).
3. **Your agent layer** reasons about everything *except* the number: PLU disambiguation ("is this kale or chard?"), tare selection, mislabel and shrink detection, queue and staffing at the counter, markdown on short-dated weighed goods, unit-price display checks.

**The line to hold, and it is the whole engagement:** an agent may *propose* and *audit*; the moment a model's output is the quantity that multiplies the price, the software has entered the regulated instrument. Keep the inference beside the signal path, never inside it.

### Platforms this plane needs and that do not exist

- **No open-source retail scale-management platform** — the layer that pushes PLUs, prices, tares, nutrition and label layouts to a fleet of counter scales and reconciles what each one sold. This is a real, sizeable product (Bizerba, Mettler-Toledo, Dibal, Avery Berkel all sell it) with **no open equivalent found**. It is the strongest platform-shaped gap this pass identified, and notably it is **not gated** — fleet management is not the instrument.
- **No open-source weights-and-measures inspection tool** for the retailer's own side (self-audit of scale accuracy, seal expiry, unit-price label correctness). Searched; nothing.
## 2026-12-02 (pass 18) — the recall plane: the platform layer holds the catalogue and the till, and none of it holds the obligation

The platform question for this plane is narrow and answerable: **a recall needs three things from a system of
record — which lots exist, who bought them, and how to stop selling them.** Every major open retail platform
supplies all three. **None supplies the notification obligation**, and that split is clean enough to scope an
engagement around.

### Platforms that can carry a recall build (all re-measured as bytes this pass)

| Platform | Repo | Licence (read as bytes) | Last commit | Tree | What it gives the recall build — and what it does not |
| --- | --- | --- | --- | --- | --- |
| **Odoo Community** | [odoo/odoo](https://github.com/odoo/odoo) | **LGPL-3.0** (43529 B · `abc09dad5f84`) | 2026-12-02 | 51,598 files | Lot/serial tracking, stock moves, sales history and POS in one schema — the three things a recall needs. **Lot traceability is native.** Nothing for regulator notification. See the licence-shape note below before quoting LGPL to a client. |
| **ERPNext** | [frappe/erpnext](https://github.com/frappe/erpnext) | **GPL-3.0** (`license.txt`, 35149 B · `3972dc9744f6`) | 2026-12-02 | 6,114 files | Batch/serial inventory, quality inspection, and a customer ledger that answers "who bought this lot". **GPL-3.0 — structure the engagement around it**; it is a hosted-service or separate-service pattern, not a library to link. |
| **Open Food Facts** | [openfoodfacts/openfoodfacts-server](https://github.com/openfoodfacts/openfoodfacts-server) | **AGPL-3.0** (34523 B · `0d96a4ff68ad`) | 2026-12-02 | 8,706 files | The largest open product database for packaged food — barcodes, ingredients, allergens. Useful as a **reference corpus for resolving a recalled GTIN to a pack**, not as the client's system of record. **AGPL-3.0: network use triggers the obligation.** Do not host it as the client's service without a licence decision. |

**The Odoo licence-shape note, because it is the eighth metadata trap in this KB's taxonomy.** Odoo Community's root
`LICENSE` opens with *"For copyright information, please see the COPYRIGHT file."* — not with licence text. The words
"LESSER GENERAL PUBLIC LICENSE" appear further down, and `COPYRIGHT` is a separate file. The grant is LGPL-3.0 and is
real; a tool or a reader that classifies from the first line will report "unknown". Confirmed by reading the bytes.

### How to add the recall layer, and where to stop

The platform supplies the state. The recall layer is **three services beside it**, and the third one stops short of
the wall by design:

1. **Lot resolution** — `gs1/gs1-syntax-engine` (Apache-2.0) parses the scanned pack into GTIN + lot + expiry;
   `openepcis/openepcis-core` (Apache-2.0) narrows a recall from a category to a lot using EPCIS 2.0 events. Runs
   against the platform's stock-move history. **This is what "recall speed" has meant in this KB since pass 1, and
   it is the part that is solved.**
2. **Shelf-stop** — a matcher over the public recall corpora (`FDA/openfda`, CC0; the CPSC MCP server, Apache-2.0)
   that flags the client's own SKUs and drives a block at the register. Pattern 75. **Note the invariant it must
   respect**: it blocks a sale, it does not compute a price (pass 17, Pattern 70), and in a weighed-goods aisle both
   rules apply at once.
3. **Dossier preparation** — assembly, notice drafting against the EU template, translation, affected-customer
   lists, evidence retention. Patterns 73 and 74. **It prepares; the client's economic operator files.** Building
   the submission step is not a scope decision, it is a standing problem — see `intel/trends.md` (pass 18).

### Gaps at the platform layer — searched, not there

- **No open-source recall-management platform.** Case intake, regulator correspondence, notice version history,
  consumer-contact tracking, effectiveness-check reporting. Commercial products exist in quantity; **no open
  equivalent was found.** Unlike pass 17's scale-fleet gap, this one is **partly gated** — the product is buildable
  and sellable right up to the filing step, and must stop there.
- **No platform module for regulator notification** in Odoo, ERPNext or any other open retail platform examined.
  Not an omission on their part: see the standing gate.
- **No open Safety-Gate-to-catalogue matcher inside any platform.** The EU publishes the alerts; no open platform
  consumes them against a merchant's own assortment. The closest thing is a two-week-old single-author MIT repo
  (`agents/top.md`).
- **No open implementation of the EU recall-notice template** (Implementing Regulation (EU) 2024/1435), despite it
  being a published structured artefact. Pattern 74.

## 2026-12-02 (pass 19) — the in-store loss plane: the platform layer records the aisle and the till, and neither of them records the justification

Everything below was re-measured as bytes and trees on 2026-12-02; no star counts were obtainable (see
`agents/top.md`).

### Platforms a loss build can actually sit on

| Platform | What it is | Licence (bytes, sha256-12) | Last commit | Tree | Fit for this plane |
|---|---|---|---|---|---|
| [ZoneMinder](https://github.com/ZoneMinder/zoneminder) | Long-lived, full NVR with storage, zones, users, API | **GPL-2.0**, 18 092 B, `8177f9751321` | 2026-12-02 | 7 939 files | The most complete open camera *system of record*, and copyleft. Deploy and extend it; do not embed it in a proprietary deliverable. |
| [Frigate](https://github.com/blakeblackshear/frigate) | NVR with native object detection and an event model | **MIT**, 1087 B, `490bc07296c0` | 2026-12-02 | 3 351 files | **The default recommendation.** Permissive, large, alive, and the only one with an agent layer already built against it (4 MCP servers). Its *event* abstraction is the right primitive for this plane: an event is a thing that happened, not a person who did it. |
| [Viseron](https://github.com/roflcoopter/viseron) | Self-hosted NVR designed around pluggable detectors | **MIT**, 1092 B, `c7bad20267e1` | 2026-11-28 | 1 229 files | Choose over Frigate when the detector must be swapped per store — e.g. to remove an AGPL component (Pattern 78). |
| [Intel Loss Prevention Pipeline](https://github.com/intel-retail/loss-prevention) | Reference video-analytics pipelines for retail loss prevention on GStreamer + OpenVINO | **Apache-2.0**, 11 550 B, `16756ffd56cc` | 2026-12-01 | 145 files | **The only retail-specific platform on this plane.** Ships named scenarios for **fake-scan detection and sweethearting** at self-checkout. ⚠️ Pins AGPL `ultralytics==8.3.203` in its model-conversion path. |
| [logicPOS](https://github.com/logicpulse/logicPOS) | Open POS and back-office client | **GPL-3.0**, 35 141 B, `589ed823e9a8` | 2026-12-02 | 2 058 files | The only measured open source of the **transaction** half of a loss signal. Ships **no exception reporting** — that is the gap, not the platform's fault. |

### How to add the loss layer, and where to stop

1. **Take the transaction signal first.** A non-scan is a *disagreement between two logs you already own* — the
   scanner's and the camera's. It needs no biometrics, no watchlist and no face gallery, and so it is not subject
   to the gate described in `intel/trends.md`. Open-source demos on this plane concede this directly: one states
   that self-checkout non-scan detection requires synchronised camera **and** scanner/POS data, and simulates the
   POS feed because it has none.
2. **Put the camera layer behind an event API.** Frigate's event model, exposed read-only to an agent via
   `adel-s/frigate-auth-mcp` (MIT), gives an assistant the ability to ask *what happened at till 4 at 14:22*
   without the ability to delete, export or reconfigure anything. On a system that is also an evidence system,
   that asymmetry is the product.
3. **Anonymise at ingest.** EgoBlur (Apache-2.0) or deface (MIT) before storage, not before disclosure.
4. **Stop before identity.** No person re-identification across cameras or visits, no watchlist enrolment, no
   emotion inference anywhere staff appear. Each of those three has a published regulator decision against it on
   this exact use case (`intel/market.md`).

### Gaps at the platform layer — searched, not there

- **No open platform does POS exception reporting.** Not logicPOS, not Odoo's POS, not ERPNext. This is the
  cleanest build opportunity on the plane and the one with no regulatory gate.
- **No open platform handles EAS** (tag, deactivation, gate-alarm reconciliation).
- **No open platform carries a *necessity file*** — the DPIA/RIPD, the baseline measurement, the
  less-intrusive-alternatives comparison and the retention schedule that the Kmart, Mercadona and Rite Aid
  decisions each turned on. Every platform above records what the camera saw. **None records why the camera was
  allowed to see it**, which is the artefact that decided all three cases. Pattern 77.

## 2026-12-02 (pass 20) — the payment-acceptance plane: the platform layer holds the till, and the licence gradient runs backwards

**The structural fact.** On this plane the platform layer is where the primary account number **enters the
client's estate**, which makes the usual platform question ("how permissive is it?") the second question. The
first is: *does the till touch the card, or does a listed device touch the card and hand the till a token?* That
one architectural choice moves the client's assessment scope more than any other decision in the engagement.

**And the licence gradient is the opposite of every other plane in this KB.** Elsewhere, permissive components
sit at the edges and copyleft sits in the core, so the socket-and-link pattern resolves it. Here:

- the **permissive** components sit where the card is **absent** (orchestration, vaulting, billing);
- the **one open component that reaches a physical card terminal** carries **AGPL-3.0**, the most restrictive
  licence in the stack.

A studio that reasons "Odoo Community is LGPL-3.0, therefore our POS work is fine" is wrong at exactly the module
that touches the terminal. Measured first-hand, 2026-12-02.

### The platform layer, measured

| Platform | Licence (bytes · sha256), classified by document title | Last commit | Files | Where it sits relative to the card |
|---|---|---|---|---|
| [odoo/odoo](https://github.com/odoo/odoo) (Community) | **LGPL-3.0** (43 529 B · `abc09dad5f84`) | not measured | not measured | Full suite incl. POS. LGPL permits the link; the file bundles the GPL text, which is why it is so long. |
| [OCA/pos](https://github.com/OCA/pos) → `pos_payment_terminal` | **AGPL-3.0** (34 523 B · `0d96a4ff68ad`); module manifest declares `"license": "AGPL-3"` | 2026-11-25 | 158 | ⚠️ **The only open path from an Odoo POS to a physical terminal.** Network copyleft. |
| [frappe/erpnext](https://github.com/frappe/erpnext) | **GPL-3.0** (34 916 B · `f333043685c8`, in `license.txt`) | not measured | not measured | System of record. Over a socket, never linked. |
| [opensourcepos/opensourcepos](https://github.com/opensourcepos/opensourcepos) | **MIT** (2 537 B · `d0feb2cbd116`, four copyright holders) | 2026-12-02 | 1 743 | Standalone POS, actively maintained. The most permissive real till here. |
| [aashishvashisht6/EasyPOS](https://github.com/aashishvashisht6/EasyPOS) | **MIT** (1 064 B · `bfdbe20fd951`) | 2026-10-28 | 299 | POS UI on ERPNext/Frappe. ⚠️ Card/UPI **terminal integration is the author's stated future work** — not shipped. |

**So the honest shape of the platform layer:** two permissive tills that do not themselves reach a terminal
(OSPOS, EasyPOS), one LGPL suite that does but only through an AGPL module, and one GPL system of record. **There
is no permissive, maintained, open-source path from a POS to a physical card reader.** That is not a gap in our
search; it is the plane.

### The three platform choices that actually decide the engagement

1. **Put a listed device between the shopper and the till, always.** The till then receives a token, never a PAN.
   Every permissive component above becomes usable, and the client's assessment scope shrinks to the smallest
   available form. This is the whole of the architectural advice on this plane and it is worth more than any
   component choice below it.
2. **If the client runs Odoo POS with card terminals, surface the AGPL-3.0 module in writing, in week one.**
   Not as a caveat — as a design input. The options are: keep the AGPL module unmodified and at arm's length,
   replace it with a vendor SDK integration, or route the terminal to the acquirer independently of the till.
   All three are legitimate; discovering the licence in month three is not.
3. **Do not let an "open-source POS" discussion become a payments discussion.** The POS software carries no
   licence fee and no acceptance capability. Acceptance comes from an acquirer and a listed device. These are
   separate procurements with separate timelines, and conflating them is the most common scoping error here.

### What this layer does *not* contain, stated so the gap is legible

No open-source **P2PE solution**, no open-source **MPoC/SoftPOS solution**, and no open-source **terminal
estate manager** (deployment, key injection, firmware, tamper response, device inventory across a fleet) surfaced
in this census. The first two are structurally gated — they exist as *listed, validated solutions* or they do not
exist at all, and a listing is granted to an organisation, not to a repository. The third is **not gated** and is
genuinely missing: see Pattern 81 and the regional opportunity tables in `intel/market.md`.

⚠️ **Standards detail in this section is secondary.** No PCI SSC or EMVCo document was read this pass — those
hosts are outside the session's network allowlist. Do not quote a requirement number, a listing status or a
device-approval date from this KB.

## 2026-12-02 (pass 21) — the food-benefit plane: the platform layer holds the till and the catalogue, and not one platform holds the eligibility list

**The question this section answers.** A grocery retailer that accepts SNAP, WIC or a nutrition-incentive programme
needs its platform to do four things at the register: flag each item as eligible or ineligible **per benefit type**,
compute the eligible subtotal, **split the tender** so benefits pay only for eligible lines and the remainder falls
to a commercial tender, and apply the **tax exemption** that an EBT-paid item carries. Industry guidance for the
commercial POS market describes exactly these four requirements, including the "mixed-tender transaction" in which
SNAP and WIC items must be kept separate from their respective tenders. **No open-source platform located here
implements any of the four.**

| Platform | Licence, measured as bytes (size, sha256 head) | What it gives you on this plane | What it does **not** give you |
|---|---|---|---|
| [Apache OFBiz](https://github.com/apache/ofbiz-framework) | **Apache-2.0** (`LICENSE`@master, 11 906 B, `cbac9a0fde05`) | Catalogue, promotion & pricing, order management, POS — the strongest *permissive* retail spine in this KB | No benefit tender, no per-item eligibility, no APL ingest |
| [Odoo](https://github.com/odoo/odoo) | **LGPL-3.0** (`LICENSE`@master, 43 529 B, `abc09dad5f84`) — see the ⚠️ note below, the file is unusual | POS with split payments and product tagging; the LGPL lets proprietary modules link | Eligibility is a *concept you must build*; tagging is not an APL |
| [ERPNext](https://github.com/frappe/erpnext) | **GPL-3.0** (`license.txt`@develop — **lowercase filename, non-`main` branch** — 35 149 B, `3972dc9744f6`) | Full retail/POS and inventory system of record | Same gap; and the GPL shapes the engagement |
| [Open Mercato](https://github.com/open-mercato/open-mercato) | **MIT** (`LICENSE`@main, 1 088 B, `3548f649fe91`) | Newer MIT commerce base intended to be extended | Young; nothing benefit-specific |
| [Human Essentials](https://github.com/rubyforgood/human-essentials) | **MIT** (1 080 B, `eda27e488218`; 2026-11-22, 2 162 files) | **The one platform on this plane built for the domain**: bank→partner distribution, intake, warehouse locations, partner requests, audits. DPGA-recognised digital public good | It is the **charitable** channel, not the commercial till. Its README scopes it to diaper/incontinence/period-supply banks — treat the multi-category food claim as unverified |

**How to add the AI layer here — and the order matters.** Put the benefit **rules** behind a service boundary
([PolicyEngine US](https://github.com/PolicyEngine/policyengine-us) or [OpenFisca](https://github.com/openfisca/openfisca-core),
both AGPL-3.0), keep the **item eligibility list** as client-owned data ingested from the state's published APL, and
keep the **tender split** inside the POS platform where the transaction already lives. The AGPL boundary is not a
formality: these are the only maintained models of the arithmetic, and linking them into a proprietary deliverable
is the mistake this section exists to prevent.

**⚠️ Three ways the "read the licence title on line one" rule failed this pass — all measured, and the fleet should
amend the instrument.** Pass 20 established classifying a licence by its document title rather than by content
keywords. That rule is right and it needs three repairs:

1. **The title is not on line one.** Both `Universal-Commerce-Protocol/ucp` (Apache-2.0) and
   `rubyforgood/pantry_scheduler` (MIT) begin with a **blank line**. ⇒ Use the first **non-blank** line.
2. **The file is not named `LICENSE`.** `openfisca/openfisca-france` ships `LICENSE.AGPL.txt`; `frappe/erpnext`
   ships **lowercase `license.txt`**, and not on a branch named `main` or `master`. ⇒ Search case-insensitively
   across plausible names **and** branches, and treat a miss as *unknown*, never as *unlicensed*.
3. **The first non-blank line is a pointer, not a title — and this one hits the most important retail platform in
   this KB.** Odoo's `LICENSE` opens with *"For copyright information, please see the COPYRIGHT file."* and only
   then states, in prose, that Odoo is published under **LGPLv3** "as included below"; the file then concatenates
   the LGPL-3 additional permissions **with** the GPL-3 text, which is why it measures 43 529 B — far outside every
   recorded single-licence band. ⇒ **A size-band classifier reports "unknown family" and a title classifier reports
   "no licence" on a correctly and clearly licensed project.** Read the first few non-blank lines, not one.

**What not to promise a client on this plane.** No statement that a given platform "supports EBT" — none of the open
ones do. No SNAP retailer authorisation outcome or timeline, no WIC vendor authorisation, no claim about which
items a state's APL contains. The authorisation and the list both belong to the agency, and neither was readable
from this session (see `intel/trends.md` §10).

## 2026-12-03 (pass 22) — the environmental-claim plane: the platform layer will happily store the claim, and not one platform can prove it

Measured 2026-12-03. The question asked of each platform was narrow: **can it hold a structured
environmental claim against a product, and does it carry anything that substantiates it?** Every platform
below answers yes to the first and **no** to the second.

### Platforms and extensions that hold the claim field

| Platform / extension | Repo | Licence (read as bytes, by **location**) | Last commit | Tree | What it gives you |
|---|---|---|---|---|---|
| Sylius 2 — DPP plugin | https://github.com/thibmonier/sylius-digital-product-passport-plugin | MIT — root `LICENSE` 1067 B `1fea77de9db5` | 2026-11-13 | 79 files | Versioned sustainability data model, public passport page. Its own README **disclaims any regulatory-conformance promise** — the most honest artifact on the plane. |
| Odoo 18 — Product Digital Passport | https://github.com/bezurbriggenGH/odoo-digital-product-passport | **LGPL-3** — declared *only* in `addons/product_digital_passport/__manifest__.py`; **zero licence files in the tree** | 2026-11-17 | 25 files | Material composition, recycled content, kg CO2e, circularity indicators, QR passport page + JSON endpoint. |
| WooCommerce — pasporto | https://github.com/wppoland/pasporto | **GPL-2.0-or-later** — declared only in the plugin header and `readme.txt`; **zero licence files in the tree** | 2026-12-01 | 32 files | WordPress/WooCommerce product passport. |
| openLCA (desktop) | https://github.com/GreenDelta/olca-app | MPL-2.0 — `LICENSE.txt` 16726 B `fab3dd6bdab2` | 2026-11-26 | 1825 files | The analyst's workbench. Free tool; the databases are sold separately. |
| Activity Browser | https://github.com/LCA-ActivityBrowser/activity-browser | **LGPL-3.0** — `LICENSE.txt` 7651 B `a5681bf9b05d` | 2026-11-26 | 654 files | GUI over Brightway. Copyleft GUI on a BSD engine. |

### ★ Ninth licence-metadata failure mode: the grant exists **only** in the package manifest

Two of the three commerce extensions above have **no licence file at any location** — `licROOT=0` *and*
`licDEEPER=0` — yet both are licensed:

- **Odoo module:** `"license": "LGPL-3"` sits in `__manifest__.py`, and **not at the repository root** —
  it is at `addons/product_digital_passport/__manifest__.py`. A first probe of `/__manifest__.py` at root
  returned nothing at all, which reads exactly like "no licence declared anywhere". The grant is real; it
  is one directory down, in the file the *package* names.
- **pasporto:** `License: GPL-2.0-or-later` appears in the plugin header comment and again in `readme.txt`.
  Nothing else in the tree grants anything.

⇒ This extends the fleet's standing rule. Pass 71 established *count licence files by **location**, not
existence* (only the root, or the path the manifest names, can grant over **this** work). This pass adds the
inverse case: **when the root holds nothing, the manifest may still grant — and for ecosystems with a
package manifest (Odoo, WordPress, Composer, npm, Cargo) the manifest is the normative place to look.**
A `find -iname 'licen*'` that returns zero is therefore **not** evidence of an unlicensed work, exactly as
a recursive find returning two is not evidence of a licensed one. Both directions of that error were
measured, in two different industries.

Practical consequence, and it is not academic: a scanner that reads only licence files would mark the Odoo
DPP module **unlicensed** (discard a usable LGPL component) and the WooCommerce one **unlicensed** (and
then possibly ship GPL-2.0-or-later code unknowingly). The two errors have opposite signs and the same cause.

### What the platform layer does **not** have

- **No platform holds substantiation.** Every artifact above stores a *number* (kg CO2e, % recycled) as a
  free-text or numeric field. None carries the inventory, the method, the scenario or the evidence file that
  would make that number defensible under EmpCo. The claim is storage, not proof.
- **No platform checks the claim against the law.** The only artifact found that encodes the EmpCo
  prohibitions is a **CMS copy-checker**, not a commerce platform — `el-schneider/statamic-greenwashing-checker`
  (see `agents/top.md`). The check sits in the content layer, where the words are, and not in the catalogue
  layer, where the product is. That split is the engagement.
- **No open platform integrates the EU Ecolabel catalogue**, although the catalogue is published as CSV and
  a public API (see `intel/market.md`, EMEA). That is the cheapest unbuilt thing on this plane.

### Gap, stated as an informed gap rather than silence

No open-source **retailer-side claim substantiation dossier** system was located in any region — nothing
that binds a product, a claim, a method, a dataset version and an evidence file into something auditable.
Searched: open-source greenwashing/claim-check tooling, DPP/ESPR implementations, LCA platforms, PACT
reference implementations. What exists is either a calculator (no claim), a catalogue field (no proof) or a
copy checker (no product). **The join is the gap**, and it is the same shape as the gap recorded for the
price/markdown engine earlier in this KB.

## 2026-12-03 (pass 23) — the trade-funds plane: the platform layer has the customer promotion and not the vendor rebate

Trade funds are the second-largest line in a grocery supplier's P&L after cost of goods, and the money moves
through the same ERP that runs the orders. So the question for this layer is narrow and answerable: does any
open-source commerce/ERP platform model a **vendor rebate, a promotional allowance accrual, or a deduction
dispute**? Measured answer: **no.** What they model is the *customer-facing* promotion.

| Platform | Licence | What it holds on this plane | Verdict for this plane |
|---|---|---|---|
| [Apache OFBiz](https://github.com/apache/ofbiz-framework) | Apache-2.0 | A promotions engine: BOGO, tiered discounts, gift-with-purchase, coupon codes, per-party promotions. Documented as offers applying "to the entire order" | **Customer-side only.** Nothing on vendor rebates, allowance accruals or deductions |
| Odoo Community | LGPL-3.0 | No vendor-rebate module in the open core. Rebate capability exists as a **third-party paid add-on** ("Rebate Agreements", Cerevantix) computing earned rebate from posted vendor bills and customer invoices, with tiered thresholds and a claims/settlement workflow | **Not open core.** The capability is real and it is *sold*, which is itself the finding |
| ERPNext | GPL-3.0 | No rebate or trade-promotion module surfaced in this pass's searches | **Unconfirmed, not absent** — stated as a gap in my coverage, not in the product |

Note the licensing of the two that do exist: OFBiz is Apache-2.0 and therefore the only member of this row
that Globant can build on without structuring the engagement around copyleft — and it is the one with
nothing on the plane. Odoo Community is **LGPL-3.0**, not MIT, and the rebate function is outside it anyway.

### Why this matters more than a missing module usually does

The gap runs the whole depth of the stack, and that is unusual:

1. **No buyer-side tool** — no open artefact helps a retailer justify a deduction against a code of practice
   (see `agents/top.md`, this pass).
2. **No platform module** — no open ERP models a vendor rebate accrual (this table).
3. **One wire-format implementation**, CDDL and ten years dead — the single typed EDI 812 Credit/Debit
   Adjustment in open source (see `repos/foundations.md`, this pass).

A client on this plane is therefore not choosing between open platforms. They are choosing between a
contingent-fee recovery firm and a build. That is the **contingent-fee gate** described in `agents/top.md`,
and it is the one gate type in the fleet's catalogue that software can actually dislodge, because it is a
pricing model rather than a legal or certification barrier.

### ★ The vendored-licence trap recurred, and the count is by location

`subhasundardass/TradePlus` (already in this KB from pass 7) carries **14 licence files in its tree and
exactly one at the root** — MIT, 1,075 B, sha256 `97111fb2cd1f`. A recursive `find -iname 'licen*'` scores
it "licensed fourteen times"; only the root file grants anything over *this* work. `lailarallc/trade-spend-data-diagnostic`
shows the same shape at smaller scale (2 recursive, 1 at root). ⇒ **Count licence files by location, not by
existence** — the rule media recorded, reproduced here in a different vertical.

### Gap, stated as an informed gap rather than silence

I did not examine: SAP/Oracle/Blue Yonder TPM modules (all proprietary, out of scope for this file);
Korean domestic retail ERP, which is the regime with the most active enforcement on this plane and was never
searched; and whether any Odoo *community* (OCA) module covers vendor rebates — I found only the commercial
add-on, and absence in a single search is not absence in the repository.

## 2026-12-04 (pass 24) — the occupancy & percentage-rent plane: the open platform layer is at exact zero, and this time the proprietary layer is a near-monopoly

### What the open platform layer has — measured, with the homonym controlled

The naive numbers on this plane are the largest false positives this KB has recorded, so every count below is
an **exact-phrase** query with a control probe alongside it.

| Platform | Licence | Naive query | Naive hits | Exact-phrase control | Real result |
|---|---|---|---|---|---|
| **Odoo** | LGPL-3.0 | `lease repo:odoo/odoo` | **8,688** | `"percentage rent"` / `"turnover rent"` / `ASC842` | **0 / 0 / 0** |
| **Odoo** | LGPL-3.0 | `percentage rent repo:odoo/odoo` | **1,572** | every sampled hit is in `addons/rating/` | **0 on the plane** |
| **Odoo** | LGPL-3.0 | `IFRS 16 repo:odoo/odoo` | 19 | sample = `l10n_ae`/`l10n_sa`/`l10n_eg`/`l10n_bd`/`l10n_qa` chart-of-accounts templates | **mentions a standard, implements nothing** |
| **ERPNext** | GPL-3.0 | `lease repo:frappe/erpnext` | 1,214 | `"right-of-use"` | **1** |
| **ERPNext** | GPL-3.0 | `ASC 842 repo:frappe/erpnext` | 4 | — | incidental |

**The world's most-deployed open-source ERP has zero percentage-rent capability, and a naive census would have
reported 8,688 hits of coverage.** See `intel/trends.md` #91 — this is the fleet's largest naive-to-true gap,
exceeding enterprise pass 36's `GloBE` → Odoo-icon result (244 → 0) by more than an order of magnitude.

### What the platform layer does **not** have

**No open-source ERP, POS or retail platform produces a turnover-rent certificate, and none models a lease
clause.** Specifically absent, measured: the breakpoint test (natural vs artificial); gross-sales inclusion /
exclusion rules per clause; the channel-attribution rule that the Brent Cross dispute turns on; and the
confidentiality regime Australian statute requires. Both ends of the chain exist in open source — **the POS
that records the sale, and the accounting engine that amortises the fixed rent** — and the retail-specific
step between them is empty. **This is retail's structural law (trends #31, now seven confirmations) and the
platform layer is where it is most visible.**

### Where the capability actually lives: proprietary, and more concentrated than on any prior plane

| System | Status | What it covers on this plane |
|---|---|---|
| **Yardi Voyager** | Proprietary | The incumbent that actually holds retail leases, landlord-side. The **only** open path into it is a browser harness — [`Browser-Automation-Hub/yardi-voyager-browser-automation`](https://github.com/Browser-Automation-Hub/yardi-voyager-browser-automation) (MIT, 4★) |
| **MRI Software** | Proprietary | Lease administration + retail occupancy, landlord and tenant side |
| **Visual Lease** | Proprietary | Explicitly markets variable-rent handling for ASC 842 / IFRS 16 — i.e. the gap named above, sold |
| **LeaseQuery / FinQuery** | Proprietary | Lease accounting, US-centric |
| **Netgain, Black Owl, Rubli** | Proprietary | ASC 842 / IFRS 16 engines |
| **IFRS Connect** | Proprietary, public shell | [`adamjabenn-prog/ifrsconnect-public`](https://github.com/adamjabenn-prog/ifrsconnect-public) exists, but the calculation engine and application source are **kept private** — the clearest statement on the plane of where the value is held |

★ **The pattern differs from pass 23's trade-funds plane in a way that matters commercially.** There, the
platform layer at least carried the *customer* promotion and a paid third-party rebate add-on. **Here there is
no add-on at all** — no Odoo module, no ERPNext app, no third-party marketplace extension for percentage rent
was located. The capability skipped the extensible platform layer entirely and exists only inside vertical
proprietary suites. Fifth industry in which the same mechanism holds (see pass 8's rule): **where there is no
public dataset or public schema to wrap, no open platform layer forms.**

### Adjacent platforms worth knowing, and what they are not

- [`SimplesficaErp/demonstracoes-cpc06-skill`](https://github.com/SimplesficaErp/demonstracoes-cpc06-skill)
  (**MIT**) is the closest thing to a platform-grade open component on the plane: it wires **BACEN SGS**
  (series 4390 / 432) as a live discount-rate source. It is Brazilian, it is CPC 06, and it **does not handle
  aluguel percentual** — measured, not assumed.
- [`RadixInc/rent-roll-api-cookbook`](https://github.com/RadixInc/rent-roll-api-cookbook) (**MIT**, 17★) is a
  real integration pattern — **MCP servers plus webhook schemas** — and is the right *wire* for rent-roll
  ingestion. It is **multifamily** (6× "apartment", 0× "retail"); reuse the transport, rebuild the model.

### Gap, stated as an informed gap rather than silence

- **Apache OFBiz was not probed on this plane.** It surfaced in the general sweep as the strongest
  Apache-2.0 retail ERP/CRM (e-commerce, catalogue, promotion & pricing, order management) and is the single
  most likely place for an Apache-licensed lease or occupancy module to exist. **Not searched — a coverage
  limit of this pass, and the first thing the next occupancy pass should close.**
- **Dolibarr, opentaps and Open Mercato were likewise not probed** for lease capability. (Licence note for
  the next pass: opentaps is **GPLv2** and Open Mercato is **MIT** per the general sweep; neither licence was
  verified at the repository this pass, so **do not quote them** until hashed.)
- **No POS platform was probed for turnover-certificate export** — the sales side of the chain was assumed
  from prior passes rather than re-measured here.

## 2026-12-04 (pass 25) — the trader-traceability plane: the platform layer built the gate, shipped seven defaults, and not one of them is an identity field

This is the first plane in this KB where the open platform layer is **not** at zero. It has the mechanism the
duty requires. What it does not have is the duty's content — and in one case the platform's own documentation
says so in plain words.

### Spree 6.x — `Seller Requirements`, measured from the source and the docs

`spree/spree` (BSD-3-Clause, 1,628 B · `01cd1df0e8d9`, 15,872★, pushed 2026-12-04) ships a configurable
**approval gate**: a checklist a seller must complete before being approved to trade. This is structurally
*exactly* what DSA Art. 30 and INFORM §2 require — a seller who has not supplied the information cannot sell.

**The seven built-in requirements, as documented:**

| # | Built-in requirement | What it asks for | An identity field? |
|---|---|---|---|
| 1 | Accept terms | Reads and accepts marketplace terms | No |
| 2 | Complete profile | Public profile: About text, logo, optional cover photo / contact email | No |
| 3 | Billing address | Address commission invoices are made out to | No |
| 4 | Returns address | Where customer returns are sent | No |
| 5 | Delivery method | At least one shipping option | No |
| 6 | Shipping box | Size and weight of the packing box | No |
| 7 | Minimum products | At least N products listed | No |

**Seven of seven are commercial readiness. Zero of seven are legal identity.** No trade-register number, no
tax registration, no bank account, no identification document, no self-certification of trader status.

**The gate is extensible, and that is why this is an opportunity rather than a dead end.** Six additional
requirement types exist: `Payout account`, `Required custom fields`, `Seller policy`, `Seller confirmation`,
`Manual check`, and `Document` (accepts PDF, JPEG, PNG, HEIC, WebP, Word; repeatable). The docs even
recommend the right fields unprompted — *"A company registration number and a tax registration number, as
**Required custom fields**"* — and note that custom fields persist onto the seller record, *"such as a
company number that you check against a register."*

★ **AND THEN THE PLATFORM'S OWN DOCUMENTATION STATES THE GAP, WHICH IS AS CLEAN A PIECE OF EVIDENCE AS THIS
KB HAS EVER RECORDED:**

> ⚠️ "A requirement records what a seller told you. **It does not verify any of it**, so a license number
> collected as a custom field is a number in a box until somebody checks it against the register. Use a
> **Manual check** for anything that has to be verified by a person, which makes the verification itself a
> step on the checklist rather than something to remember."

**The duty's two verbs are collect and verify. Spree implements `collect` completely and routes `verify` to
a human.** `Manual check` is, in the platform's own words, for *"anything only your team can verify, such as
a tax number against a public register."* The architecture is correct, the hook is there, the automation is
absent.

### Dokan — the WordPress multi-vendor leader, and it is far starker

`getdokan/dokan` (**no licence at root**, default branch `develop`, 285★, pushed 2026-12-04). Measured
directly in `includes/Registration.php`: a vendor registers with **four fields** —

```
fname      → first_name
lname      → last_name
phone      → phone
shopname   → store_name
```

**That is the whole trader record.** No company number, no tax ID, no register entry, no bank account. The
validation messages at lines 169–172 enumerate exactly these four and nothing else.

⚠️ **And the `seller verification` code hits are a trap.** `search/code` returns **63** hits in Dokan for
that phrase, which a naive census would read as coverage. Sampling the paths (the pass-24 discipline) gives
`readme.txt`, `src/BlackFriday/components/ComparisonTable.tsx`, `includes/Admin/Promotion.php`,
`includes/Admin/Dashboard/Pages/Modules.php` — **module-promotion and pricing-comparison surfaces.** Seller
verification in Dokan is a **commercial module being advertised from inside the free plugin**, not a feature
of it. 63 hits of marketing.

### The rest of the platform layer, measured

| Platform | Licence | ★ | `seller verification` | `company registration number` | `tax identification` | Verdict |
|---|---|---|---|---|---|---|
| `spree/spree` | BSD-3-Clause | 15,872★ | 37 | 145 | 22 | **Real gate, no identity defaults** |
| `Sylius/Sylius` | MIT | 8,579★ | 2 | 65 | 3 | B2B customer scaffolding, not trader vetting |
| `bagisto/bagisto` | MIT | 28,458★ | 24 | 38 | 2 | Marketplace is a separate extension |
| `saleor/saleor` | BSD-3-Clause | 23,634★ | **0** | **0** | 26 | Not a marketplace product; honest zero |
| `medusajs/medusa` | `NOASSERTION` (unresolved) | 37,632★ | 1 | 8 | **0** | Largest by stars, emptiest on this duty |
| `getdokan/dokan` | **none** | 285★ | 63 → **all marketing** | 18 | 0 | Four-field vendor registration |

★ **THE COUNT-VERSUS-SAMPLE LESSON, THIRD CONSECUTIVE PASS.** Pass 24 found 8,688 hits of nothing on the
biggest open ERP. Pass 25 found Spree's 145 `company registration number` hits resolving to
`spree/core/app/models/spree/business_entity.rb`, whose own header comment reads:

> "**A company the store sells as**: the legal name, registration number, address and tax registrations
> printed on its invoices"

**The field exists and it points the wrong way.** `registration_number` on `BusinessEntity` is the
**marketplace operator's own** invoicing identity, not the third-party trader's. A keyword census would have
scored this plane as covered by the field that proves it is not. **Read the model comment, not the hit count.**

### Platform-layer verdict

- **Collect:** present, configurable, extensible, and shipped with the wrong seven defaults. Cheap to fix.
- **Verify:** absent everywhere, and explicitly delegated to a human by the one platform that thought about it.
- **Display:** the INFORM §3 consumer-facing disclosure (seller name + contact on listings above the
  $20,000 threshold) was **not** found as a feature in any platform measured. Declared as a gap, not as a
  proven absence — it was measured by code search, not by reading each storefront template.

**HONEST GAPS:** no multi-vendor *extension* was measured (Bagisto Marketplace, Sylius plugins, Marketplace
for Medusa) — only the cores. WooCommerce itself, Magento/Adobe Commerce open source, and PrestaShop were
not searched. Odoo was not re-searched this pass; pass 24 measured it on an adjacent plane.

## 2026-12-05 (pass 26) — the point-of-sale consumer-credit plane: the platform layer has the instalment schedule, has never had the statutory rate, and the biggest ERP took lending OUT

The "Odoo pattern" — take a real, customisable platform and put AI on top — **fails on this plane for a
reason no previous retail pass has recorded: the entry-level platform had this capability and REMOVED it.**

### The platform tier, measured rather than described

| Platform | Repo | Licence (bytes · sha256) | ★/forks | Last commit | The consumer-credit capability, verified by resolving code hits to paths |
|---|---|---|---|---|---|
| **Apache Fineract** | [apache/fineract](https://github.com/apache/fineract) | **Apache-2.0** — `LICENSE_SOURCE` 12,314 B · `ebcf7d0c2c06`, `LICENSE_RELEASE` 12,386 B · `64462b2d76ac`. ⚠️ **the five standard licence filenames all 404** (defect #21) | 2,701★/3,050f | **2026-12-04** | ✅ **The only permissive platform on the plane.** Full loan product, schedule, charges, accrual and accounting, 140,331 KB of Java. ⚠️ `annualNominalInterestRate` **36 hits**, `annual percentage rate` **2** — one prose doc and **one code comment on an interest-rate-FREQUENCY picklist**. **The ledger is there; the statutory rate is not.** |
| **Mifos X** (UI over Fineract) | [openMF/web-app](https://github.com/openMF/web-app) | **MPL-2.0** | 406★/1,075f | **2026-12-05** | Angular/TS back-office, 1,004,496 KB. **File-level copyleft: modified files must be released, unmodified ones need not.** Workable inside a client deployment and a real question for a hosted Globant product — weaker than Apache, far weaker a constraint than AGPL |
| **Frappe Lending** | [frappe/lending](https://github.com/frappe/lending) | **GPL-3.0** (35,149 B · `3972dc9744f6` — **same canonical GPL-3.0 fingerprint media-74 measured on `Goseimyr/openTTPA`**) | 374★/343f | **2026-12-04** | ⚠️ **This is where ERPNext's lending went.** 13,104 KB Python, `installment` **49 hits**. `annual percentage rate` **0**, `amortization` **0**, `credit agreement` **0**. **GPL-3.0 invites the managed-service argument — fine inside a client's walls, a real problem as a hosted multi-tenant Globant product** |
| **ERPNext** | [frappe/erpnext](https://github.com/frappe/erpnext) | GPL-3.0 | — | — | 🔴 **LENDING WAS DEPRECATED AND THEN DELETED.** The top `loan` hits in the tree are literally `erpnext/patches/v14_0/show_loan_management_deprecation_warning.py` and **`erpnext/patches/v15_0/remove_loan_management_module.py`**. `annual percentage rate` **0** |
| **Odoo** (Community) | [odoo/odoo](https://github.com/odoo/odoo) | LGPL-3.0 | — | — | 🔴 **No loan or credit module at all.** `installment` returns **216 hits** and they resolve to **`addons/account_payment/i18n/*.po` translation catalogues** (Indonesian, Albanian, Icelandic, Afrikaans, Gujarati, Vietnamese, Bosnian…) plus `payment_paymob/models/payment_provider.py`. `loan` returns **177** and they resolve to **CLA documents, coding-guideline markdown and more `.po` files**. `annual percentage rate` **0** |
| **FinAegis** (reference) | [FinAegis/core-banking-prototype-laravel](https://github.com/FinAegis/core-banking-prototype-laravel) | **Apache-2.0** (11,344 B · `c8d8607c1371`) | 214★/61f | **2026-12-04** | 46,056 KB PHP, 61 DDD domains, event sourcing. **Self-described prototype** — adopt the domain decomposition, not the runtime |

★ **Across nine codebases — seven commerce platforms (`repos/trending.md` this pass), two ERPs, and the one
dedicated open lending application — `annual percentage rate` returns ZERO. Without exception.** The figure
that CCD2 Art. 4 and Annex III make mandatory in every single consumer-credit disclosure in the European
Union does not appear anywhere in the open platform layer.

### ★ The new failure mode: retreat, not absence

Pass 21 found a platform layer that **held the till but not the eligibility list**. Pass 24 found it at
**exact zero**. Pass 25 found it holding **the gate with the wrong defaults**. This pass finds something new:
**ERPNext shipped Loan Management, deprecated it in v14, and deleted it in v15.** The capability was present
and was withdrawn into a separate GPL-3.0 application.

**Why this matters commercially and not just as trivia.** It means the plane's absence is not immaturity that
time will fix. A maintainer group with 374★ of demand looked at consumer lending inside a general ERP and
**moved it behind a stronger copyleft licence and a separate install.** Lending is being treated as a
regulated specialism rather than an ERP feature — which is correct, and which is exactly why the "customise
the platform" play is weaker here than on any plane this KB has surveyed.

### Entry recommendation, and it has a licence caveat rather than a maturity caveat

- **Where the client self-hosts and self-operates:** **Apache Fineract.** Apache-2.0, 2,701★, committed the
  day before this pass, and the only permissive option. **Budget the APR engine and the disclosure generator
  as new build** — they are not in it, and the measurement above is first-hand.
- **Where Globant must RUN the service:** Fineract still, and **not** `frappe/lending` (GPL-3.0) or
  `openMF/web-app` (MPL-2.0) as the core. Keep both as reference implementations. MPL's per-file obligation
  is survivable; GPL-3.0 on a hosted multi-tenant product is the same argument this KB refused in passes 13,
  19 and 25.
- **Where the client is already on ERPNext:** `frappe/lending` is the pragmatic route and the licence cost is
  the client's, exactly as pass 10 concluded for `saschafo/packaging_compliance`. **State in the SOW that
  ERPNext core no longer contains this module**, because a client on v13 will have it and a client on v15
  will not.
- **Never** present Odoo as a starting point on this plane. Its 216 `installment` hits are translation
  strings for a payment provider's name.

### The proprietary layer, named for honesty

The platforms that do implement CCD2 disclosure and APR are vendor products — the European BNPL and
consumer-credit providers themselves (Klarna, Riverty, Mondu for B2B) and the core-banking and
loan-origination vendors. ⚠️ **Klarna publishes its integration SDKs under Apache-2.0 and none of its credit
logic** — `klarna/react-native-klarna-inapp-sdk` (11,343 B · `15d690e6d39d`, 28★, 2026-11-12) is live and
`kco_rest_php`, `kco-mobile-sdk` and `kco_rest_dotnet` are all Apache-2.0 and all marked DEPRECATED or MOVED.
**The vendor gives away the button and keeps the agreement. That is the same boundary the commons shows, drawn
by the opposite party for the opposite reason.**

## 2026-12-05 (pass 27) — the supply-chain forced-labour plane: the platform layer is at 28 exact zeros, and the seventh consecutive industry to measure it that way

**The measurement, run with `gh api -X GET search/code` against seven open commerce and ERP platforms and
four terms, 28 queries, first-hand:**

| Platform | Licence | `modern slavery` | `forced labour` | `UFLPA` | `supplier audit` |
|---|---|---|---|---|---|
| `odoo/odoo` | LGPL-3 / dual | **0** | **0** | **0** | **0** |
| `frappe/erpnext` | GPL-3.0 | **0** | **0** | **0** | **0** |
| `spree/spree` | BSD-3-Clause | **0** | **0** | **0** | **0** |
| `Sylius/Sylius` | MIT | **0** | **0** | **0** | **0** |
| `woocommerce/woocommerce` | GPL-3.0 | **0** | **0** | **0** | **0** |
| `medusajs/medusa` | MIT | **0** | **0** | **0** | **0** |
| `bagisto/bagisto` | OSL-3.0 | **0** | **0** | **0** | **0** |

**28 of 28 exact zeros. No open ERP, commerce platform or CRM has a supplier social-audit, modern-slavery or
restricted-party module of any kind.** media-75 recorded the sixth consecutive industry with this result;
this is the **seventh**, and it is the first time the zero has been established by code search across seven
platforms in one pass rather than inferred from a module list.

⚠️ **What this zero does and does not mean.** It does not mean the platforms are irrelevant: every one of
them holds the **supplier master** and the **purchase order**, which are the two records any screen must run
against. It means **the screen itself is always net-new build**, and that the platform tier contributes the
data model, never the duty. Pass 26 reached the identical conclusion about the instalment schedule versus
the statutory rate: **the ledger is free; the regulated computation is new build.**

### The platform-shaped assets that DO exist on this plane, and what each one actually is

| Layer | Asset | Licence | Status | How to use it |
|---|---|---|---|---|
| **Reference list data** | [Mattbusel/us-restricted-parties](https://github.com/Mattbusel/us-restricted-parties) | **MIT** code; **CC BY 4.0** data (README) | **Live, rebuilt daily**, 58 files, CI | The only maintained source for the five US lists absent from OFAC and the CSL. Consume the release artefacts at a stable URL; do not re-scrape the Federal Register |
| **Entity resolution** | [opensanctions/yente](https://github.com/opensanctions/yente) + [nomenklatura](https://github.com/opensanctions/nomenklatura) | **MIT** | **Maintained** (held by **pass 25** — re-cited, not re-discovered) | The matching engine. ⚠️ **Its default topic filter omits this plane's lists** — see `agents/top.md` this pass. Wire the UFLPA list in explicitly |
| **Rulepack / evidence dossier** | [YucongDuan/Open-Supply-Chain-Evidence-Passport…](https://github.com/YucongDuan/Open-Supply-Chain-Evidence-Passport-and-Rule-Resilience-System) | **Apache-2.0** | **ZIP-distributed**, 106 entries inside | Read `uflpa_us_2026-08-03.json` as a dated reference rulepack. Vendor it; never depend on it |
| **Risk model** | [GlobalFishingWatch/forcedlabor](https://github.com/GlobalFishingWatch/forcedlabor) | **Apache-2.0** (NOASSERTION resolved) | **Pushed 2026-11-30** | A real org's forced-labour risk model, fisheries-specific. The only maintained *model* on the plane |
| **Statement corpus** | [emendezguzman/rationales_forced_labour](https://github.com/emendezguzman/rationales_forced_labour) | **CC0-1.0** | Static, 2024 | Training/evaluation data for reading statements. Public domain |

**Five platform-tier assets, and five is the number found.** ⛔ **There is no Odoo-for-forced-labour and
nothing resembling one.** The honest architecture is: **the client's existing platform supplies the supplier
master, `yente` supplies the matching, `us-restricted-parties` supplies the lists, and everything between
them is the engagement.**

## 2026-12-06 (pass 28) — the pre-market product register plane: the platform layer has exactly one energy-label field, an ad-feed specification put it there, and the only plugin that does the real job is 22 days old and copyleft

**What the platform layer owes on this plane.** The supplier registers the model; **the dealer must display the
label close to the price on every listing where the product appears — in store, in distance selling, and in list
views with no add-to-cart — showing either the full label or the class arrow linked to the label and the product
fiche.** [Commission dealer FAQ, via search; the Commission's own hosts were unreachable from this session — see
the channel gap.] That duty lands squarely on the storefront, which makes this a platform-layer question.

### The measurement, and it is not the one a compliance narrative predicts

★★★ **Seven platforms code-searched, then every non-zero opened and read.** The result is one real field, and the
regulator did not ask for it:

| Platform | On-plane energy-label support, verified by reading the file | Verdict |
|---|---|---|
| **Spree** | ✅ **`spree/core/app/presenters/spree/data_feeds/google_presenter.rb`** carries `energy_efficiency_class`, `min_energy_efficiency_class`, `max_energy_efficiency_class` | ★ **The tier's only energy-label field — and it is in a GOOGLE FEED PRESENTER.** Present because Merchant Center asked, not because Brussels did |
| **Odoo** | ⛔ None. Its 3 apparent `eprel` matches are `resolvePreload` in `addons/survey/.../survey_preload_image_mixin.js` | False positive, read first-hand |
| **WooCommerce** | ⛔ None in core. Its 4 apparent `eprel` matches are `ePreload`-family identifiers | False positive — **but see the plugin below, which is where WooCommerce's real answer lives** |
| **Bagisto** | ⛔ None. 2 apparent matches = `ensurePreloaded` in `ProductDataGridExport.php` | False positive, read first-hand |
| **Saleor** | ⛔ 0 on every term | True zero |
| **Medusa** | ⛔ 0 on every term | True zero |
| **Sylius** | ⛔ 0 on every term | True zero |

⇒ 🔴 **THE PLATFORM-TIER RULE FOR THIS PLANE: do not ask whether the platform supports the regulation. Ask
whether the platform supports the FEED SPEC the regulation's data travels in. That is where the field is, that
is who maintains it, and that is what breaks when the spec changes — and it has changed.**

### The one platform extension that actually does the job

| Platform | Extension | Licence status, proved | ★ | Age at this pass | What it does |
|---|---|---|---|---|---|
| **WooCommerce** | [Facilo-es/labelfill](https://github.com/Facilo-es/labelfill) | **No licence file in 15 filename variants on `main`**; the plugin header and `readme.txt` both declare **`License: GPLv2 or later`** | 0★/0f | **created 2026-11-14, pushed 2026-11-30 — 22 days** | 18 files / 124,889 B of PHP. Fills the label **and** the product fiche from the register by registration number; renders the class arrow; refreshes stored values; ships an onboarding wizard; builds the register's own QR links |

⛔ **Not adoptable for proprietary client work: GPLv2-or-later is copyleft, and the text is not even shipped.**
✅ **Adoptable as a reference implementation and as proof the integration is tractable at 18 files** — and the
author is one email away from being asked for a dual licence, which in **28 retail passes nobody has ever
attempted** (see the debt register).

★ **Licence doctrine, third ecosystem, and it resolves the opposite way to media-77.** media-77 established
that a **framework skeleton's** manifest licence field grants nothing, because the field came from the template
(`name: laravel/laravel` ⇒ furniture). Here the declaration sits in a **WordPress plugin header** whose
`Plugin Name:` is **the author's own plugin**, not WooCommerce's package name. By media-77's own diagnostic that
makes it **the author's act, not furniture**. ⇒ 🔴 **THE TEST IS NOT "FILE VERSUS MANIFEST". IT IS "WHOSE NAME IS
IN THE FIELD." An author's own name in a declaration is a real grant that happens to be incomplete; a
framework's name in the same field is decoration.** And the third case this pass adds is the one that stings:
**a real grant, correctly attributed, that is still unusable because of what it grants.**

### ⚠️ The instrument warning this layer must carry forward

Pass 27 closed with a method note telling future passes to code-search the platform tier **"repeatable by the
next pass verbatim"**, on the strength of 28 queries returning 28 zeros. **That note is safe only in the zero
direction.** Run verbatim on this plane it produced **nine non-zeros across four platforms, and every single one
was false** — `resolvePreload`, `ensurePreloaded`, and a licence file matching its own licence name.
🔴 **KEEP THE METHOD, ADD THE STEP: a zero from `search/code` is evidence; a non-zero is a hypothesis. Fetch the
file and grep it before it reaches a client deliverable.**

### Not re-tabled

`open-ppwr/openppwr` (Apache-2.0), `saschafo/packaging_compliance` (AGPL-3.0), `odal-node/dpp-core` (Apache-2.0)
and `openfoodfacts/openfoodfacts-server` (AGPL-3.0) are **already in this file** from the packaging and
fresh-food passes and are the adjacent passport and product-data layers. **Not re-measured, not re-tabled.**

## 2026-12-06 (pass 29) — the repair obligation plane: the platform layer has the warranty record and the RMA, has never had a repairability index, and the one platform field this plane needs does not exist

The pattern of the last eight passes holds again, and for the first time it holds on an obligation the platform
layer *looks* ready for. Every commerce platform in this file already models a **warranty period** and a
**return/RMA flow**. None of them models the two things this plane actually requires.

### What the platform layer has, and what the duty needs

| The duty | What a platform already holds | What is missing, measured |
|---|---|---|
| **Seller must offer repair-or-replace under the legal guarantee** (EMEA, from 2026-07-31) | An RMA/returns flow and a warranty end-date on the order line | ⛔ **The choice itself is not modelled as an event.** The directive makes the consumer's choice legally consequential; a platform records a return *reason*, not a *remedy election* |
| **+12 months on the liability period when repair is chosen** (EMEA) | A single warranty-expiry date, usually computed as purchase date + fixed term | ⛔ **No platform in this file recomputes a guarantee period from a remedy election.** `warranty period calculator` → **0 repositories**, in any language |
| **Display a durability/repairability score next to the price** (France only) | A product attribute system that can hold any number, and a price-adjacent shelf/PDP slot (the same slot pass 28 found for the energy label) | ⛔ **No platform ships the field, no platform ships the formula, and the formula's own schema repository covers the superseded index** |
| **Supply spare parts for a reasonable period** (APAC, LATAM, and the manufacturer side of EMEA) | A product catalogue that can carry a parts hierarchy | ⚠️ **Not a retailer duty in APAC or LATAM** — so the platform gap here is real but it is not the client's problem |

### The one field that does exist, and where it came from

Pass 28 found that the platform layer's single energy-label field was put there by **an ad-feed specification**,
not a regulator. This plane has the same story with a different ending: **the repairability field does not exist
in the platform layer at all**, and the reason is that **no ad feed asks for it**. Google's Merchant Center
product specification carries `energy_efficiency_class` (with `min_`/`max_` companions) and carries **no
repairability or durability attribute** under those names.

🔴 **AND A CORRECTION TO PASS 28, FOUND WHILE CHECKING THAT.** Google's 2025 specification update states that
**`energy_efficiency_class` is being replaced in EU countries by the general `certification` attribute**, and
that the energy-efficiency-class attributes **remain available only for products targeting Norway, Switzerland
and the United Kingdom** (per a separate note, from April 2025). Pass 28 read the retail platform layer's
*single energy-label field* as the ad channel's doing; that is still true, but **in the EU that field is now
the legacy one**. The live EU channel is `certification` — which is **generic**, and therefore *could* already
carry a durability index today.

⇒ **The field that reaches a retail platform is the field a demand surface requests — and here the surface
has gone one better and shipped a generic slot nobody fills.** France's index is owed to the *consumer standing
in front of a shelf*; the machine-readable channel to carry it **exists** (`certification`), has existed since
the 2025 spec update, and **nothing populates it with a durability or repairability value**. That is a sharper
finding than an absent field: the pipe is laid and dry.

### The platform-layer verdict for this plane

| Platform | Licence | What it gives you on this plane | What you must build |
|---|---|---|---|
| **Medusa** / **Saleor** | MIT (see pass 12 correction) / BSD-3 | Order line with a warranty term; a returns flow you can extend with custom event types | The remedy-election event, the **+12-month** recomputation, and a durability attribute with a price-adjacent render slot |
| **Odoo** (Community) | **LGPL-3, read first-hand** | Repair orders — **genuinely the closest fit in the open platform layer**. Verified by reading `addons/repair/__manifest__.py` on three branches: **17.0 (1,507 B), 18.0 (1,648 B), master (1,639 B)**, all `'name': 'Repairs'`, all `'license': 'LGPL-3'` — i.e. **Community, not Enterprise**. A repair order, parts lines and a link back to the sale | It models the **workshop's** job, not the **seller's guarantee arithmetic**. The link from a repair order back to an extended legal-guarantee period is the missing join |
| **Apache OFBiz** | Apache-2.0 | A returns and warranty data model deep enough to extend | Same two gaps; **and the module-by-module review is still an open fleet debt, seventh consecutive pass** |
| **nopCommerce** | ⛔ nopCommerce Public License v4.0 (AGPL + mandatory visible link) | — | **Still the sharpest trap in this file; do not white-label** |

⇒ ★★★ **The engagement-shaped observation.** Odoo's `repair` module means the open platform layer is **not** at a
zero on this plane — which is unusual, and it is the first plane in five where that sentence can be written.
But Odoo models the repair *job*; the directive regulates the guarantee *period*. **The deliverable is a join
between an existing repair order and an existing warranty date, driven by a remedy-election event that neither
end currently emits** — days of modelling, not a green field, and the LGPL-3.0 boundary rules from Pattern 11
apply unchanged.

## The subscription-lifecycle platform tier — added 2026-12-07 (pass 30)

**The platform layer owns the renewal date and the payment mandate, has never owned the consent record or the
statutory notice, and the one concept it does advertise is the one that protects the merchant.**

Measured 2026-12-07 by fetching each project's own `README.md` and counting term occurrences — **four
platforms, and `cancel` / `renewal` / `reminder` / `consent` / `notice` are at zero in all four**, while
`dunning` appears in Kill Bill and Lago. The table and the explicit limits of that measurement are in
`repos/trending.md` (pass 30). **A README is positioning, not a feature inventory — the row of zeros is
evidence about what these projects think they are for, and nothing more.**

### What the tier gives you on this plane, and what it cannot

| Platform | Licence | Holds | Does **not** hold |
|---|---|---|---|
| [killbill/killbill](https://github.com/killbill/killbill) | Apache-2.0 (5,888★, pushed 2026-12-07) | Subscription entitlements, the renewal/billing date, dunning | A jurisdiction-aware notice window; a consent record with a statutory retention clock |
| [getlago/lago](https://github.com/getlago/lago) | **AGPL-3.0** (10,975★, pushed 2026-12-07) | Usage metering, invoicing, dunning | The same two; and the licence itself is the engagement question |
| [saleor/saleor](https://github.com/saleor/saleor) | BSD-3-Clause (23,640★) | Orders, customers, channels | Any subscription-duty concept |
| [medusajs/medusa](https://github.com/medusajs/medusa) | ⚠️ **NOASSERTION per API** (37,687★) | Commerce primitives, agent-facing APIs | Any subscription-duty concept |
| [openmeterio/openmeter](https://github.com/openmeterio/openmeter) | Apache-2.0 (2,490★) | Usage aggregation | Price-change notice scheduling |

### 🔴 The field that does not exist in any open commerce platform

**`consent_anchor`** — the tuple *(what the customer agreed to, when, through which medium, and under which
jurisdiction's rules)*. Every requirement in the one typed catalogue of this law resolves against an anchor:
the catalogue's five anchor types are **`renewal`, `cancellation_deadline`, `trial_end`, `price_change` and
`charge`**. A platform that stores only `next_billing_date` can satisfy requirements anchored on `renewal` and
**cannot express the other four at all** — `cancellation_deadline` in particular is a different date from the
renewal date in every statute that uses it, and **11 of the catalogue's 215 requirements hang off it with a
30-to-60-day window.**

⇒ ★★★ **This is the cleanest "missing field" finding in this KB since the energy-label field of pass 28, and it
is cleaner: there, one platform had the field and put it there for an ad feed. Here, no platform has the field,
and the duty is unsatisfiable without it.**

### The customisation that follows

The tier is usable as a substrate and useless as a compliance answer. **Build the consent ledger and the
anchor resolver beside the billing engine, never inside it** — the statutory retention clock (three years, or
one year past termination, whichever is longer, in California) outlives subscription records in every billing
schema this KB has looked at, and a ledger that is deleted with the subscription is evidence destroyed.

## 2026-12-08 (pass 31) — the total-price & mandatory-fee plane: the platform layer already owns the tax arithmetic this duty needs, owns the cart the duty is rendered from, and has no field anywhere for the one charge type the Anglo statutes turn on

**Why this plane lands on the platform layer harder than most in this KB.** Every previous plane here ended in
an artefact filed with somebody — a register, a return, a screen, a notification. **This duty is discharged by
printing a number.** There is no portal, no form and no counterparty. ⇒ **The platform that renders the price
*is* the compliance surface. You cannot bolt this on beside the commerce platform; it has to be inside it.**

### What the real platforms ship, measured this pass

Twelve platforms' READMEs fetched from `raw.githubusercontent.com/<slug>/HEAD/README.md` (**all HTTP 200**),
then the same concepts searched in code via `gh api search/code`. Licences are API `spdx_id` read this pass,
or normalised hashes of bytes fetched this pass — **not recalled** (see the correction table in
`repos/foundations.md`; I got five of eleven wrong from memory before measuring).

| Platform | Licence as measured | ★ | Has the tax primitive? | Has the mandatory-fee primitive? |
|---|---|---|---|---|
| [medusajs/medusa](https://github.com/medusajs/medusa) | NOASSERTION | 37,700★ | ✅ **`tax_inclusive` ×320** | ⛔ `"mandatory fee"` ×0 |
| [spree/spree](https://github.com/spree/spree) | **BSD-3-Clause** | 15,879★ | ✅ `tax_inclusive` ×86 | ⛔ ×0 — its `fees` concept is customs duties + its own platform fees |
| [woocommerce/woocommerce](https://github.com/woocommerce/woocommerce) | **GPL-2.0** | 10,623★ | ✅ `tax_inclusive` ×9, **`price_includes_tax` ×2 (a real setting)** | ⛔ ×0 |
| [saleor/saleor](https://github.com/saleor/saleor) | **BSD-3-Clause** | 23,640★ | ⛔ ×0 | ⛔ ×0 — but `"total price"` ×23, the highest of the five |
| [vendure-ecommerce/vendure](https://github.com/vendure-ecommerce/vendure) | **GPL-3.0 OR Vendure Commercial**, + **GPL §7 plugin exception** | 394 refs (★ unobtainable: `search/*` omits this repo entirely) | ⛔ ×0 | ⛔ ×0 |
| [odoo/odoo](https://github.com/odoo/odoo) | **NOASSERTION** | 56,374★ | not searched | not searched |
| [bagisto/bagisto](https://github.com/bagisto/bagisto) | **MIT** | 28,491★ | not searched | not searched |
| [nopSolutions/nopCommerce](https://github.com/nopSolutions/nopCommerce) | **NOASSERTION** | 10,192★ | not searched | not searched |
| [PrestaShop/PrestaShop](https://github.com/PrestaShop/PrestaShop) | **NOASSERTION** | 9,276★ | not searched | not searched |
| [Sylius/Sylius](https://github.com/Sylius/Sylius) | **MIT** | 8,579★ | not searched | not searched |
| [solidusio/solidus](https://github.com/solidusio/solidus) | **BSD-3-Clause** | 5,350★ | not searched | not searched |
| [shopware/shopware](https://github.com/shopware/shopware) | **MIT** | 3,489★ | not searched | not searched |

⚠️ **Stated so nobody over-reads the table: the last seven rows were measured for licence, stars and README
only. The code search was run on five platforms, not twelve.** `not searched` means exactly that.

### ⇒ The platform-tier conclusion, and it reverses the intuition an Anglophone team will bring

★★★ **The open platform layer has built the half of this duty that serves tax authorities and none of the half
that serves shoppers.** `tax_inclusive` is a first-class, heavily-used concept — **320 hits in Medusa alone** —
because VAT/GST-inclusive display has been required in the EU, UK, India and Mexico for years and the
platforms had to support it to sell there. **`"mandatory fee"` is an exact zero in all five platforms
searched.**

**So the ranking of implementation cost by jurisdiction is the opposite of what it looks like:**

| Jurisdiction | What its rule needs | Cost on today's platforms |
|---|---|---|
| **Mexico** (LFPC art. 7 Bis), **Germany/EU** (PAngV, PID 98/6/EC), **India** (GST-inclusive display) | tax inside the displayed total | 🟢 **Cheap — the primitive exists and is mature** |
| **UK** (DMCC s.230 + CMA209) | tax **and** admin/service/booking/delivery inside the headline | 🟠 **Half built** — tax yes, fee types no |
| **California** (Civ. Code 1770(a)(29)), **Colorado**, **Oregon**, **Connecticut** | mandatory non-tax fees in, tax and reasonable shipping out | 🔴 **Expensive — requires a charge type the data model does not have** |
| **Massachusetts** (940 CMR 38.00) | the **maximum** price, i.e. `max()` over any variable fee, not `sum()` of a representative one | 🔴🔴 **Most expensive — a different operator, not a different field** |
| **Australia** (UTP Act 2026, from 2027-07-01) | base price and mandatory charges shown **adjacently** | 🔴 **No platform has an adjacency concept at all** |
| **Brazil** (Senacon Portaria 61/2026) | the total **and** its split by payee | 🔴 **No platform exposes a payee dimension on a charge** |

⇒ **The sellable observation: a retailer who already trades lawfully in Germany and Mexico is not "most of the
way there" for California. The German build used a primitive that exists; the Californian build needs one
invented.** This is the inverse of how multi-region commerce programmes are normally sequenced.

### 🥇 The one platform-layer door that is actually open

**Vendure is dual-licensed GPLv3-or-commercial and carries an additional permission under GPL v3 section 7
(`plugin-exception.txt`) that expressly permits plugins under a different licence.** Of the twelve platforms,
it is the only one publishing an explicit extension carve-out. ⇒ **A proprietary total-price renderer can ship
as a Vendure plugin without touching the GPLv3 core** (`Pattern 127`). On **Medusa** the door is different and
also open: **NOASSERTION at the repo root, but the `tax_inclusive` machinery is the thing worth extending**,
and the licence must be read per package before anything is delivered (`Pattern 126`). ⚠️ **I did not read
`plugin-exception.txt`; its scope is reported from `LICENSE.md`'s own description and must be verified.**

### ⛔ The platform gap this plane leaves, stated as a gap

**No open commerce platform models a charge as `(amount, avoidable, payee, variable?)`** — and those four
properties are precisely what all nine jurisdictions' rules read. Until a charge carries them, every
jurisdiction's renderer is a bespoke query over untyped line items. **That typed taxonomy, not a UI component,
is the reusable asset on this plane**, and `Pattern 124` ships it together with the executed nine-jurisdiction
conformance table.

## 2026-12-09 (pass 32) — platforms for the data-carrier & DPP plane: the passport is a PIM problem wearing a compliance badge, and the platform layer's own licences are the first obstacle

🔵 **WHY THE PLATFORM LAYER IS THE RIGHT PLACE TO STAND ON THIS PLANE.** A digital product passport is, in
engineering terms, **a resolvable identifier pointing at governed product attributes with per-audience access
control**. Retail already owns all three: the identifier is the GTIN, the attributes live in a PIM or ERP, and
the access control is the platform's role model. ⇒ **Nothing on this plane needs a new system of record. It
needs an EXPORT with a lifecycle and a resolver — which is why `Pattern 131` is written against a PIM and not
against a greenfield passport platform.** 🔴 **The obstacle is not capability. It is that four of the eight
candidate platforms carry a licence that is not what the badge says.**

### Platform licences, every one read from bytes on its OWN default branch

🔴 **Pass 31 recorded that it wrote eleven platform licences from memory and FIVE WERE WRONG (45%). This pass
recalled nothing.** Each file below was fetched from `raw.githubusercontent.com` on the branch the
`search/repositories` payload reports as `default_branch`, then fingerprinted with `compose/pass32_licfp.py`.

| Platform | ★ | GitHub badge | WHAT THE FILE ACTUALLY SAYS | `sha256ns` / ns_len | Fit for a DPP engagement |
|---|---|---|---|---|---|
| [odoo/odoo](https://github.com/odoo/odoo) | 56,404 | `NOASSERTION` | 🟢 **LGPL-3.0.** The file states it outright: *"Odoo is published under the GNU LESSER GENERAL PUBLIC LICENSE, Version 3 (LGPLv3)"*, 43,529 B | `c2a9e1013938` / 35,359 | 🟢 **Best ERP base.** LGPL means a separate DPP module can stay proprietary; the badge is wrong, not the licence. Default branch **`20.0`** |
| [bagisto/bagisto](https://github.com/bagisto/bagisto) | 28,507 | MIT | 🟢 **MIT, verbatim**, 1,078 B, holder *"2010-2025, Webkul Software"* | `eea2313a72ad` / 902 | 🟢 **Cleanest grant of the eight.** Laravel commerce; add the carrier + export. Default branch **`2.5`** |
| [saleor/saleor](https://github.com/saleor/saleor) | 23,643 | BSD-3-Clause | ⚠️ badge only — not byte-read this pass (`G32-8`) | — | 🟢 Likely permissive; verify before pricing |
| [spree/spree](https://github.com/spree/spree) | 15,883 | BSD-3-Clause | ⚠️ badge only — not byte-read this pass (`G32-8`) | — | 🟢 Likely permissive; verify before pricing |
| [medusajs/medusa](https://github.com/medusajs/medusa) | 37,726 | `NOASSERTION` | 🔴 **MIT *plus an Enterprise Edition carve-out incorporated by reference*** — see below | `232daec53cf8` / 1,183 | ⚠️ **Usable, but you must enumerate which files are excluded before quoting.** Default branch **`develop`** |
| [pimcore/pimcore](https://github.com/pimcore/pimcore) | 3,896 | `NOASSERTION` | ⛔ **NOT AN OSI LICENCE.** A bespoke **24,927-byte "PIMCORE OPEN CORE LICENSE AGREEMENT (POCL)"**, last updated June 2025, drafted as a two-party contract between Pimcore GmbH, Salzburg, and "Customer" | `10eb8388cad4` / 21,019 | 🔴 **The most natural PIM for this plane and the one Globant cannot treat as open source.** Default branch **`2026.x`** |
| [akeneo/pim-community-dev](https://github.com/akeneo/pim-community-dev) | 1,054 | `NOASSERTION` | ⚠️ **UNMEASURED — 0 of 5 paths returned 200 on `main`.** Recorded as not located, **NOT as absent** (`G32-6`) | — | ⚠️ The other obvious PIM, and its licence is an open question |
| [vendure-ecommerce/vendure](https://github.com/vendure-ecommerce/vendure) | **unobtainable** | — | ⚠️ `search/repositories` returns **HTTP 422** on `repo:vendure-ecommerce/vendure` for the **second consecutive pass**, while `git ls-remote -h` returns **401 live refs** (pass 31 measured 394, so it is actively developed) | — | 🔵 GPL-3.0 with a §7 plugin exception per pass 31, **which pass 31 flagged as still unread** |

### 🔴 The carve-out family gains a FOURTH structural form, and this one hides in the FILE SET

Medusa's `LICENSE` is **MIT verbatim** — prefix clean, suffix clean, disclaimer and liability limitation all
present. What precedes it is two sentences:

> *"Except for the Enterprise Edition materials identified in ENTERPRISE-LICENSE.md, the repository is licensed
> under the MIT License below. The Enterprise Edition materials are not licensed under the MIT License and are
> governed by ENTERPRISE-LICENSE.md and, where applicable, a separate commercial agreement with MedusaJS, Inc."*

⇒ ***!!! **THIS IS A GENUINELY DIFFERENT SHAPE FROM THE THREE THE FLEET HAS CATALOGUED. Media pass 80's Commons
Clause REMOVED A RIGHT (to sell). Media pass 93's Hippocratic licence IMPOSED A DUTY ON THE CONSULTANCY'S OWN
CLIENT. Enterprise pase 46 found a restriction INCORPORATED BY REFERENCE. Medusa's carve-out restricts NO
CONDUCT AT ALL — it draws a BOUNDARY THROUGH THE FILE SET, and the MIT text it leaves behind is pristine. So
every licence probe this fleet has built — prefix check, suffix check, normalised hash of the MIT body, byte
count — PASSES CLEAN on a repository where an unenumerated subset of files is not MIT at all.*** !!!
📌 **THE DETECTION RULE THAT FOLLOWS: when a `LICENSE` names ANOTHER FILE, the licence is not the file you
read — it is the PAIR. Fingerprinting the MIT body tells you nothing about scope. Fetch the named file and
enumerate what it covers before quoting the engagement.** 🔵 **And it is the open-core business model leaving a
fingerprint in the licence directory: Medusa, Pimcore and Vendure all monetise an edition or a module, and all
three are the three platforms above whose badge misleads.**

### 🟢 The recommended stack, and it is assembled rather than adopted

Because no single platform on this plane is simultaneously permissive, alive and carrier-aware:

1. **System of record:** [odoo/odoo](https://github.com/odoo/odoo) (LGPL-3.0, verified) or
   [bagisto/bagisto](https://github.com/bagisto/bagisto) (MIT, verified) — **never Pimcore for a client who
   needs an OSI licence, however well it fits.**
2. **Identifier + carrier:** [gs1/gs1-syntax-engine](https://github.com/gs1/gs1-syntax-engine) to validate,
   [gs1/GS1_DigitalLink_Resolver_CE](https://github.com/gs1/GS1_DigitalLink_Resolver_CE) to resolve — both
   Apache-2.0 with grants proven byte-identical to canonical.
3. **Vocabulary bridge:** [openepcis/openepcis-dpp-ready](https://github.com/openepcis/openepcis-dpp-ready)
   for the GS1 ↔ ESPR ↔ UNTP ↔ JTC 24 mapping — ⚠️ **with its non-canonical Apache text raised in review.**
4. **Conformance:** [gs1/GS1DL-resolver-testsuite](https://github.com/gs1/GS1DL-resolver-testsuite) for the
   resolver, [uncefact/tests-untp](https://github.com/uncefact/tests-untp) for credential interoperability
   (GPL-3.0 — a test harness you RUN rather than SHIP, which is the distinction that makes copyleft tolerable
   here).
5. **Access tiers:** the platform's own role model, mapped onto **Art 77(2)'s three audiences** — public /
   notified bodies and authorities / holders of a legitimate interest. 🔴 **No platform above has a
   three-tier, per-attribute product-data ACL. This is the one genuinely missing platform FIELD on the plane,
   and it is the same shape of gap pass 29 found for the repairability index.**

## 2026-12-10 (pass 33) — platforms for the front-of-pack warning-label plane: the platform layer stores what the law says you must PRINT and computes nothing the law says you must DECIDE

**Measured 2026-12-10 via `gh api -X GET search/code`, every repository carrying its own indexing control.**

### 🥇🥇 The platform layer stops exactly at the boundary between a stored field and a computed verdict

| Platform | Indexing control (`product`) | Allergen notion | Nutrient-profile / front-of-pack notion |
|---|---|---|---|
| [odoo/odoo](https://github.com/odoo/odoo) | **12 032** ✅ indexed | **`allergen` 65** | **`nutriscore` 0 · `nutritional` 0** |
| [PrestaShop/PrestaShop](https://github.com/PrestaShop/PrestaShop) | **3 528** ✅ indexed | **`allergen` 15** | **`nutriscore` 0** |
| [Sylius/Sylius](https://github.com/Sylius/Sylius) | **2 560** ✅ indexed | **`allergen` 0** | — |
| [saleor/saleor](https://github.com/saleor/saleor) | **1 466** ✅ indexed | — | **`nutrition` 0** |
| [medusajs/medusa](https://github.com/medusajs/medusa) | **4 120** ✅ indexed | — | **`nutrition` 0** |

📌 **Five platforms, every one demonstrably indexed, and the nutrient-profile field count is ZERO in all five.**
Two of them — the two with the deepest European installed base — **do** carry an allergen notion, which is the
part of **Regulation (EU) 1169/2011** that is discharged by *storing and printing a list*. 🥇 **The boundary is
exact and it is the pass's platform-layer finding: an allergen is a FIELD YOU STORE; a warning seal is a VERDICT
YOU COMPUTE from four numbers, a denominator and a jurisdiction — and not one commerce platform on earth
computes it.** ⇒ **This is the cleanest "the platform owns the inputs and not the arithmetic" result in this
KB**, and it is the same shape pass 31 found on total-price and pass 29 on repairability: **the platform layer
reliably has the data and reliably lacks the duty.**

### ⛔ UNMEASURED, and stated so no later pass reads it as a zero

| Probe | Result | Why it is NOT a measurement |
|---|---|---|
| `repo:OCA/l10n-chile sello` | 0 | 🔴 **The indexing control fails: `repo:OCA/l10n-chile impuesto` also returns 0.** A Chilean Odoo localisation cannot fail to mention *impuesto*. **The repository is not indexed by `search/code`** |
| `repo:OCA/l10n-mexico NOM-051` | 0 | Same family, same reason — **UNMEASURED** |
| `repo:OCA/l10n-brazil rotulagem` | 0 | Same family, same reason — **UNMEASURED** |

🥇 **This control earned its keep immediately: without it this file would carry three confident false zeros
about the exact three repositories a LATAM engagement would check first.** 📌 **EVERY `repo:`-SCOPED
`search/code` ZERO NEEDS A PRESENCE CONTROL IN THE SAME BATCH — a token that MUST be there. An unindexed
repository is indistinguishable from an empty one, and `search/code` gives no signal which it is.** This is the
`repo:`-scoped sibling of pass 32's reachability lesson, and it belongs in all twelve KBs (`G33-11`).

### The platforms and systems that can actually carry this plane

| Platform / system | Repo | Licence | What it contributes here |
|---|---|---|---|
| **Open Food Facts** | [openfoodfacts/openfoodfacts-server](https://github.com/openfoodfacts/openfoodfacts-server) | **AGPL-3.0** (34 523 B, `0d96a4ff68ad`) — in this file since pass 8 | The only running system that holds **nutrition per 100 g, ingredients, allergens, Nutri-Score and NOVA** across millions of packs. **It is the product-data substrate for every seal calculation.** ⚠️ **AGPL-3.0: network use triggers the obligation — run it as a service, never embed it in the client's product** |
| **Open Food Facts, permissive client** | [openfoodfacts/openfoodfacts-dart](https://github.com/openfoodfacts/openfoodfacts-dart) | **Apache-2.0** — in this file since pass 8 | The embeddable half. **The licence boundary is the architecture: AGPL server, Apache client** |
| **TACO (Brazilian national composition table)** | [brolesi/taco](https://github.com/brolesi/taco) | **MIT** — read, 1 081 B, `eaf9b7a559ea`, pushed **2026-12-02** | Brazil's reference food-composition data, MIT and maintained. **The input side of an ANVISA front-label decision for own-brand and fresh-prepared lines, where no barcode exists to look up** |
| **TACO as JSON** | [marcelosanto/tabela_taco](https://github.com/marcelosanto/tabela_taco) | **MIT** — read, 1 071 B, `eaf9b7a559ea` | The same table in a form a service can load directly. **Two independent MIT copies of a national composition table is unusual and worth knowing** |
| **ANVISA label generator** | [leonardomit/rotulo-facil-publico](https://github.com/leonardomit/rotulo-facil-publico) | **MIT** — read, 1 072 B, `eaf9b7a559ea` | Django, runs locally, generates labels and nutrition tables for **ANVISA IN 28/2018 and RDC 429/2020**. 🥇 **The only MIT-licensed artefact found anywhere that targets a LATAM mandatory labelling instrument by name.** 0★ — unvetted, but adoptable, which nothing else on the mandatory side is |
| **Mexican law, agent-callable** | [elimorals/legalize-mx-mcp](https://github.com/elimorals/legalize-mx-mcp) | **MIT** — read, 1 086 B, `eaf9b7a559ea` | **MCP server + CLI over Mexican legislation with reform history.** Drops into an agent runtime unchanged. ⚠️ **Does not contain NOM-051 — measured 0** |
| **Peruvian law incl. supreme decrees** | [crafter-research/legalize-pe](https://github.com/crafter-research/legalize-pe) | **MIT** — read, 1 073 B, `eaf9b7a559ea` | **The only mirror on this plane that holds a threshold table** — `pe/DS-012-2018-SA.md`, CUADRO 1 complete. The template for `P142` |
| **Health Star Rating engine** | [muhashi/health-star-rating](https://github.com/muhashi/health-star-rating) | **CC0 1.0** — read, 7 048 B | The ANZ algorithm under a public-domain dedication. **The one scheme on earth whose arithmetic a client can take with no licence conversation at all** |

### What this means for an engagement, concretely

🟢 **The buildable shape is a SERVICE, not a platform module.** The platform has the nutrition fields and no
verdict; the verdict needs a jurisdiction, a date, a denominator and a parameter table that changes by decree.
**Putting that in Odoo or PrestaShop as a field is the wrong architecture — it ages badly and silently, which is
exactly how `TumoDev/nutrickeck_llm_bot` ended up running Chile's 2016 numbers in 2026.** Build it as a
versioned parameter service with the instrument and its date attached to every answer (`P137`, `P140`).

🔴 **The field that does not exist anywhere and cannot be derived: ADDED sugars.** Brazil's RDC 429 triggers on
**added** sugars (≥15 g/100 g solids, ≥7.5 g/100 ml liquids); Chile and Peru trigger on **total** sugars; the
EU's 1169/2011 nutrition declaration **does not collect added sugars at all**. 📌 **Added sugars is not
computable from total sugars by any transformation. A European product record is STRUCTURALLY INCAPABLE of
producing a Brazilian front label, and no amount of AI closes that gap — it is a missing measurement, not a
missing inference.** That is the single most concrete data-supply finding of the pass (`P141`).

⛔ **Gaps in this file.** `G33-11` the three OCA LATAM localisations are **UNMEASURED**, not zero. `G33-12`
**no platform was installed or run** — every platform claim here is a code-index count with a control, not an
inspection of a running schema, and a field can exist in a module outside the core repository. `G33-13`
**`Odoo`'s 65 allergen hits were not read** — I did not check whether they are a product field, a POS feature
or test fixtures.

## 2026-12-10 (pass 34) — platforms for the fiscal-interchange plane: the platform records the sale, but the document the state actually requires is produced by a module whose licence is STRICTER than the platform it plugs into

**Measured 2026-12-10.** The question a studio has to answer on this plane is not "which commerce platform?"
but **"which platform can already emit a legally valid fiscal document in my client's country, and under what
licence does THAT part ship?"** Those are different questions with different answers, and the second one is
where the engagement is won or lost.

| Platform | Platform licence (read from bytes) | Fiscal capability on this plane | Licence of the FISCAL part |
|---|---|---|---|
| [odoo/odoo](https://github.com/odoo/odoo) 56,427★ | **LGPL-3.0**, 43,529 B | ✅ The deepest LATAM coverage of any open platform. Brazilian NF-e/NFC-e, service invoices, the 2026 IBS/CBS reform | 🔴 **AGPL-3.0** — [OCA/l10n-brazil](https://github.com/OCA/l10n-brazil) is **stricter than Odoo's own LGPL-3.0.** A hosted client deployment built on it is a network-copyleft question, not a shrink-wrap one |
| [frappe/erpnext](https://github.com/frappe/erpnext) 42,045★ | **GPL-3.0**, `license.txt`, 35,149 B | ✅ India GST e-invoicing and IRP registration in-tree | **GPL-3.0** — same licence as the platform; no separate module to audit |
| [apache/ofbiz-framework](https://github.com/apache/ofbiz-framework) 1,179★ | **Apache-2.0**, grant `c3716932c584`/7,717 | ⚠️ Accounting and invoicing primitives, **no country fiscal localisation** | **Apache-2.0 throughout.** 🥇 **The only platform on this plane that is permissive end-to-end — and it is permissive precisely where it is also incomplete** |
| [medusajs/medusa](https://github.com/medusajs/medusa) 37,737★ | ⚠️ **MIT + Enterprise carve-out** | ❌ No first-party fiscal document; plugin territory | MIT for the core; `ENTERPRISE-LICENSE.md` governs the EE materials |
| [PrestaShop/PrestaShop](https://github.com/PrestaShop/PrestaShop) 9,281★ | ⚠️ **OSL-3.0 core / AFL-3.0 modules** | ⚠️ Strong FR/ES/LATAM module market for invoicing, mostly third-party | **AFL-3.0 for modules** — the carve-out is the *reason* the module market exists |
| [vendurehq/vendure](https://github.com/vendurehq/vendure) 8,647★ | ⚠️ **GPL-3.0 or Vendure Commercial Licence** | ❌ No fiscal localisation | Dual by election — **a client who will not take GPL-3.0 must buy the VCL** |
| [woocommerce/woocommerce](https://github.com/woocommerce/woocommerce) 10,628★ | **GPL-2.0**, `license.txt`, 19,288 B | ⚠️ Largest SMB footprint in EMEA/LATAM; fiscal via paid third-party plugins | GPL-2.0 inherited from WordPress |
| [saleor/saleor](https://github.com/saleor/saleor) 23,650★ | **BSD-3-Clause**, 1,562 B | ❌ No fiscal localisation | BSD-3 throughout |
| [Sylius/Sylius](https://github.com/Sylius/Sylius) 8,579★ | **MIT**, `eaf9b7a559ea`/859 | ❌ Agency-built per project | MIT throughout |
| [bagisto/bagisto](https://github.com/bagisto/bagisto) 28,520★ | **MIT**, `eaf9b7a559ea`/859 | ⚠️ India/MENA install base, GST extensions third-party | MIT core |
| [spree/spree](https://github.com/spree/spree) 15,884★ · [solidusio/solidus](https://github.com/solidusio/solidus) 5,349★ | **BSD-3-Clause** (1,628 B / 1,579 B) | ❌ No fiscal localisation | BSD-3 throughout |

### 🥇🥇 The finding: on this plane the permissive platforms are the ones that cannot do the job

**Rank the platform layer by fiscal capability and the licence mode inverts.** The two platforms that can
actually emit a statutory document for a real jurisdiction — **Odoo (LATAM) and ERPNext (India)** — are
**LGPL-3.0 and GPL-3.0**, and Odoo's fiscal module is **AGPL-3.0, stricter than Odoo itself**. The six
permissive platforms (OFBiz, Saleor, Spree, Solidus, Sylius, Bagisto) have **no country fiscal localisation
between them**.

📌 **So "pick a permissive platform" and "pick a platform that is already compliant" are, on this plane,
mutually exclusive instructions.** A studio that resolves this by reflex will resolve it wrongly. The honest
options are three, and they should be put to the client in these terms:

1. **Take the copyleft and keep the compliance.** Odoo + `l10n-brazil`, accepting AGPL-3.0 on the fiscal module.
   Cheapest path to a working Brazilian NFC-e today.
2. **Take a permissive platform and buy or build the fiscal layer**, wiring in a permissive interchange library
   (`nfelib` MIT, `CfdiUtils` MIT, `ZUGFeRD-csharp` Apache-2.0) behind the platform's invoice hook. More work;
   leaves the client's own code unencumbered.
3. **Take OFBiz** if the client wants ASF governance and a single Apache-2.0 licence across the whole stack, and
   budget the fiscal localisation as new build.

⚠️ **Do not present option 1 as "open source, no licence issues". `OCA/l10n-brazil` is AGPL-3.0 and a retail
client's commerce deployment is reached over a network.** That is exactly the clause AGPL-3.0 exists to trigger,
and it is the single most expensive thing on this page to discover late.

## Pass 35 (2026-12-11) — the platform layer under a restricted-substance gate, and a correction to this file's most-quoted row

The gate has to live **inside a till or a commerce core**, which makes the platform licence decisive. Measured
2026-12-11 (batched `search/repositories`, licence bytes from `raw.githubusercontent.com`, `git ls-remote` for
existence).

| Platform | Repo | License (as measured) | Stars | Last push | Fit for a restricted-substance gate |
|---|---|---|---|---|---|
| Medusa | [medusajs/medusa](https://github.com/medusajs/medusa) | **`NOASSERTION`: MIT core + proprietary Enterprise Edition carve-out** (LICENSE 1,402 B; `ENTERPRISE-LICENSE.md` 3,520 B) | 37,746 | 2026-12-11 | Still the best-shaped commerce core for custom checkout logic — **but it is no longer accurate to call it simply "MIT"**. See `T35-6`; pin versions and diff the enterprise manifest at upgrade. |
| Odoo (Community) | [odoo/odoo](https://github.com/odoo/odoo) | `NOASSERTION`; LICENSE **43,529 B**, points to `COPYRIGHT` — **LGPL-3.0 community core, and many official retail/fiscal modules are AGPL/proprietary** | 56,441 | 2026-12-11 | Has a real POS. **The licence trap this file already documents applies doubly here**: the gate would sit next to modules whose licences differ from the core's. Read the specific module, never the repo. |
| ERPNext | [frappe/erpnext](https://github.com/frappe/erpnext) | **GPL-3.0** (per API; no LICENSE at the 4 canonical paths — reachability witness satisfied, so treat the SPDX label as the claim and read `license.txt` before relying on it) | 42,072 | 2026-12-11 | Full ERP with POS. GPL-3.0 means a deployed, network-reached retail stack inherits the obligation — the same trap as `OCA/l10n-brazil` documented above. |
| Saleor | [saleor/saleor](https://github.com/saleor/saleor) | **BSD-3-Clause** | 23,652 | 2026-12-11 | **The cleanest licence in the tier** and the one to reach for when the client is white-label or resells. No carve-out, no copyleft. |
| Apache OFBiz | [apache/ofbiz-framework](https://github.com/apache/ofbiz-framework) | Apache-2.0 (LICENSE **11,906 B** — ASF's longer variant, not the 11,358 B canonical) | 1,180 | 2026-12-11 | Single permissive licence across ERP + commerce + order management, ASF governance. Dated stack, smallest community in the tier; budget the UI. |
| grocy | [grocy/grocy](https://github.com/grocy/grocy) | MIT | 9,743 | 2026-12-09 | Not a retail platform — household stock management. Listed because it is **the only MIT system in the tier with a working stock-and-batch model**, useful as a prototype substrate, not a client deployment. |
| nopCommerce | [nopSolutions/nopCommerce](https://github.com/nopSolutions/nopCommerce) | `NOASSERTION` — **nopCommerce Public License v4.0 (AGPL + mandatory on-screen attribution)** | 10,194 | 2026-12-11 | **Still the sharpest trap in this file.** Unchanged from the assessment above; re-measured this pass and still `NOASSERTION`. Do not shortlist for white-label. |

**Seven rows, seven real platforms.**

### 🔴 The correction, stated plainly because this file is quoted in pitches

**Medusa's row previously read "MIT".** As measured on 2026-12-11 the repository is MIT **except** for
Enterprise Edition materials governed by a separate proprietary licence that states *"Possession of or access to
the source code does not grant a license."* The carve-out is **prospective only** — versions published before
the notice remain MIT under their original terms — so an existing pinned build is unaffected. **A new build is
not.** The practical instruction: pin the version, record the licence as of that version, and diff
`ENTERPRISE-LICENSE.md` on every upgrade.

### What this means for the gate specifically

**Put the refusal decision outside the platform.** On every platform in this tier the licence risk is
concentrated in *platform-resident* code, and the threshold table plus the refusal policy are the parts most
likely to be reused across clients. A gate implemented as an **OPA policy bundle plus a small service** is
portable across Saleor (BSD-3), Medusa (MIT core) and OFBiz (Apache-2.0) and does not inherit any of their
terms. A gate implemented as an Odoo module or an ERPNext app does inherit them. **That single architectural
choice is worth more than the platform comparison above.**

## Pass 36 (2026-12-11) — the platform layer for product identification, and the two PIM platforms a studio would have picked by reputation are the two it must not pick by licence

**The question this section answers:** a client needs product master data — GTINs, GPC classification, GDSN
publication, Digital Link resolution. Which real, customisable platform do you start from, and what does its
licence let you do?

| Platform | What it does on this plane | License — established how | Stars | Can a studio build a client deliverable on it? |
|---|---|---|---|---|
| **Akeneo PIM** ([akeneo/pim-community-dev](https://github.com/akeneo/pim-community-dev)) | The reference open-source **Product Information Management** system. Holds the attributes, families, and classification that GDSN publication is built from. | 🥇 **OSL-3.0**, found **only** in `composer.json`. **No LICENSE file at 8 probed paths**; GitHub API reports `NOASSERTION` | 1,054 | ⚠️ **Not without legal review.** OSL-3.0 is OSI-approved but is a **strong copyleft with an external-deployment trigger** and is **GPL-incompatible**. Reputation says "the open PIM"; the licence says "get advice". |
| **Pimcore** ([pimcore/pimcore](https://github.com/pimcore/pimcore)) | PIM/MDM plus DAM and CMS. The other platform every RFP names. | **Pimcore Open Core License (POCL)** — bespoke, 24,927 B, "Last Update: June 2025"; `composer.json` declares `proprietary` | 3,896 | 🔴 **No, not as open source.** This is a bespoke open-core agreement, **not an OSI licence**. Treat as commercial software with source available. |
| **Odoo** ([odoo/odoo](https://github.com/odoo/odoo)) | ERP with product, inventory and barcode modules; the usual ERP answer in this KB. | **LGPL-3.0** — first declarative sentence of a 43,529 B file that also *names* AGPL, GPL, commercial and proprietary | 56,444 | 🟡 **Yes, at arm's length.** LGPL means your *modules* can stay separate; **do not statically bind or fork the core** into proprietary code. Default branch is **`20.0`**. |
| **Saleor** ([saleor/saleor](https://github.com/saleor/saleor)) | API-first commerce platform; holds the product catalogue and variants. | **BSD-3-Clause**, read from bytes (1,562 B) | 23,654 | 🟢 **Yes.** The most permissive serious platform on this plane and the cleanest procurement answer. |
| **Medusa** ([medusajs/medusa](https://github.com/medusajs/medusa)) | Modular commerce backend; good fit for a custom till/ordering layer. | **MIT with an Enterprise Edition carve-out** (`ENTERPRISE-LICENSE.md`) | 37,749 | 🟢 **Yes for the MIT core** — but *enumerate* what you use. The carve-out is real and the API reports `NOASSERTION`. Confirms pass 35's finding independently. |
| **Fuyuko** ([tmjeee/fuyuko](https://github.com/tmjeee/fuyuko)) | A genuine open-source **MDM/PIM**, the only small one that exists. | **LGPL-3.0** — 7,652 B / `e3a994d82e64` | 55 | 🟡 Copyleft, and **no push since 2023-03-06**. Read it for the data model; do not deploy it. |

### 🔧 A correction to how this file has recommended PIM

🔴 **Both of this plane's reputationally obvious choices — Akeneo and Pimcore — fail a naive procurement
check, and they fail it *invisibly*.** Neither has a LICENSE file the GitHub API can classify. A studio that
screens dependencies by `license.spdx_id` sees `NOASSERTION` on both and will either reject them (losing a
legitimate OSI-approved option in Akeneo) or wave them through as "probably MIT" (shipping OSL-3.0 or a bespoke
commercial agreement into a client's stack). **Neither outcome is acceptable, and the screen cannot tell them
apart.** The manifest channel — `composer.json`'s `license` field — settled both in one request each.

🟢 **The defensible recommendation for this plane:** catalogue and commerce on **Saleor (BSD-3)** or the
**Medusa MIT core**; ERP integration with **Odoo (LGPL) at arm's length via its module boundary**; and for PIM
specifically, **either license Akeneo commercially or build the attribute model yourself on Saleor** — because
the thing a PIM actually stores on this plane, the GPC classification and the GDSN attribute set, **is GS1's
licensed vocabulary and is not yours to redistribute regardless of which platform holds it** (`T36-1`).

### Gaps at the platform layer — searched, not there

- **No open-source GDSN data pool exists.** Publishing to GDSN means a commercial data pool or GS1 itself;
  three genuine GDSN repos exist, all libraries, two unlicensed and last pushed 2017.
- **No platform ships GPC classification data.** They ship the *field*; the *values* are licensed from GS1.
- **No open-source Digital Link resolver is bundled in any of the six platforms.** It is always a separate
  service — which is why `Pattern 155` wires one in rather than configuring one.

## Pass 37 (2026-12-12) — the platform layer under a review-integrity duty: the duty lands on whoever PUBLISHES the review, and the two most attractive platforms by licence are the two that store the least

> Licences byte-read this pass; see `repos/foundations.md` for the fingerprints.

The UK duty is the one that decides platform choice, because it is the only one phrased as an engineering
obligation rather than a prohibition: under the **DMCC Act 2024, in force since April 2025**, a business must
take **"reasonable and proportionate steps"** to prevent fake and misleading reviews appearing, and must not
publish consumer reviews without doing so. 🔴 **A prohibition can be satisfied by a policy. A duty of
reasonable steps can only be satisfied by a SYSTEM — and the system has to live inside the platform that
publishes.** That single difference is what makes this plane sellable rather than advisory.

| Platform | Licence (byte-read) | Review storage | Can a studio ship a review-integrity layer on it? |
|---|---|---|---|
| [medusajs/medusa](https://github.com/medusajs/medusa) | **MIT at core, Enterprise Edition carved out** | Modular; reviews via module | ✅ **Yes, at the core.** ⚠️ **Confirm in writing which modules the client keeps are EE: the carve-out is declared in the LICENSE file itself.** |
| [bagisto/bagisto](https://github.com/bagisto/bagisto) | **MIT**, clean | Built-in product reviews | ✅ **Yes — the cleanest licence-to-capability ratio in the set.** |
| [saleor/saleor](https://github.com/saleor/saleor) | **BSD-3-Clause** | API-first; no opinionated review UI | ✅ Yes, and the GraphQL boundary is the natural place to interpose scoring **before** publication — which is what "reasonable steps" means. |
| [Sylius/Sylius](https://github.com/Sylius/Sylius) | **MIT** | Review entity in core | ✅ Yes. |
| [spree/spree](https://github.com/spree/spree) | **BSD-3-Clause** | Reviews via extension | ✅ Yes. |
| [umputun/remark42](https://github.com/umputun/remark42) | **MIT** | 🥇 **This IS the review store** | ✅ **Yes — and it is the only component here whose entire job is holding user-submitted opinion under a permissive licence.** |
| [magento/magento2](https://github.com/magento/magento2) | **OSL-3.0** | Built-in product reviews | ⚠️ Yes, but OSL-3.0 reciprocity reaches anything you distribute with it. |
| [woocommerce/woocommerce](https://github.com/woocommerce/woocommerce) | **GPL-2.0** | Built-in (WordPress comments) | ⚠️ Yes, under GPL-2.0. Largest install base, so the commercial pull is real. |
| [PrestaShop/PrestaShop](https://github.com/PrestaShop/PrestaShop) | **Core OSL-3.0 / Modules AFL-3.0** | Reviews via module | 🔴 **Ask which half.** A review-integrity add-on is a MODULE, so the licence that governs your deliverable is **AFL-3.0**, not the OSL-3.0 the platform is known for. |
| [nopSolutions/nopCommerce](https://github.com/nopSolutions/nopCommerce) | **NPL 4.0 = AGPL-3.0 + per-screen "powered by nopCommerce"** | Built-in | 🔴 **NO for white-label delivery.** The attribution must appear on every user interface screen, in the same position, visible to all users. |

### 🔧 The correction this file owes its readers

This file has recommended platforms on badge licences. **Three of the ten platforms measured this pass are
badged `NOASSERTION` by GitHub, and all three turned out to carry a real, readable, materially different
arrangement** — MIT-with-carve-out, a pointer splitting core from modules, and AGPL-plus-attribution.
🔴 **Not one of them is "unlicensed", which is how a procurement gate reads that badge.** `media` pass 99's
standing order is now confirmed from a third direction: **gate on the bytes, never on the badge** (`T37-5`).

### Gaps at the platform layer — searched, not there

- 🔴 **No open-source platform in this set ships anything that could be called a review-authenticity control.**
  Moderation queues and spam filters, yes. Authenticity scoring, provenance of the reviewer, or an audit trail
  that would evidence "reasonable and proportionate steps" to a regulator: **none, in any of the ten.**
- ⚠️ **ISO 20488 (online consumer reviews) tooling: none located** (`G37-7`).

---

## Pass 38 (2026-12-12) — platforms that can carry a net-quantity / unit-price layer

The question this plane asks of a platform is narrow and answerable: **does it model a unit of measure well
enough to compute a lawful price-per-unit, and can it put that number where a shopper sees it?**

| Platform | Licence | ★ | Branch | UoM / net-quantity capability | Verdict for this plane |
|---|---|---|---|---|---|
| [Odoo](https://github.com/odoo/odoo) | 🔴 `NOASSERTION` — **LGPL-3.0 Community / OEEL Enterprise** | 56,460 | `20.0` | Mature `uom.uom` + `uom.category` with reference-unit conversion; `point_of_sale` and `product` carry it to the till | **Best UoM model of any open ERP.** ⚠️ Community is LGPL-3.0 — fine to extend via addons, and pass 17 already measured its scale driver. The Enterprise edition is **not** open source; be explicit with the client which edition is in scope. |
| [ERPNext](https://github.com/frappe/erpnext) | GPL-3.0 | 42,115 | `develop` | `UOM` + `UOM Conversion Factor` doctypes, per-item stock UoM vs purchase UoM | Strong and widely deployed in APAC/LATAM mid-market. **GPL-3.0: the client's modifications are copyleft.** |
| [Grocy](https://github.com/grocy/grocy) | **MIT** ✅ | 9,749 | `master` | `quantity_units`, `quantity_unit_conversions` per product | **The permissive reference implementation of unit conversion.** Too small to run a chain, ideal to *lift the data model from*. |
| [Apache OFBiz](https://github.com/apache/ofbiz-framework) | **Apache-2.0** ✅ | 1,182 | `trunk` | `Uom`, `UomType`, `UomConversion`, `UomConversionDated` | **The permissive ERP answer** when a client cannot accept copyleft. Dated conversions are a genuine advantage for audit trails. |
| [Open Food Facts](https://github.com/openfoodfacts/openfoodfacts-server) | AGPL-3.0 (code) / **ODbL (data)** | 1,228 | `main` | `quantity`, `product_quantity`, `product_quantity_unit` across millions of GTINs | **The data layer, not the application layer.** 🔴 ODbL share-alike — build and validate against it, never merge it into a client master. |
| [OpenEPaperLink](https://github.com/OpenEPaperLink/OpenEPaperLink) | 🔴 **CC-BY-NC-SA-4.0** | 1,905 | `master` | ESL firmware + AP, ~thousands of tags per access point | 🔴 **DO NOT USE IN CLIENT WORK. NonCommercial.** Badge says `NOASSERTION`; the file says CC NC. |
| [OpenEPaperLink HA Integration](https://github.com/OpenEPaperLink/Home_Assistant_Integration) | **Apache-2.0** ✅ | 335 | `main` | Draw-custom label rendering, tag addressing | **The usable shelf-edge transport.** Same org, opposite licence. |

### 🔴 The platform finding of this pass

**Every platform above models units of measure competently, and not one of them computes a lawful unit
price.** The gap is not the data model — Odoo, ERPNext, OFBiz and Grocy all have the conversion tables. The
gap is the **legal arithmetic**: which reference unit the law requires for this product category, which
exemptions apply, how net vs drained weight is handled, and how the result must be displayed next to the
selling price.

⇒ 📌 **This is a thin, high-value layer that sits ON TOP of four mature permissive-or-LGPL platforms. That
is the most favourable shape a studio can be handed: no platform to build, no data model to invent, and a
missing piece small enough to deliver in an engagement.**

⚠️ **Licence geometry to put in front of the client before anything is designed:** on this plane the two
most capable projects (Odoo 56k★, OpenEPaperLink 1.9k★) are the two with the **most restrictive** terms,
and in both cases the GitHub API badge (`NOASSERTION`) tells you nothing. The permissive options (OFBiz,
Grocy, the HA integration) are 10–50× smaller by stars and entirely adequate here.

## Pass 39 (2026-12-13) — platforms that can carry a tax-determination layer

**The question for this plane is not "which platform computes tax" — all of them do — but "which platform
lets you REPLACE the determination without forking it".** That is the integration seam a studio sells.

| Platform | Licence | Tax seam that exists | What a studio can actually do |
|---|---|---|---|
| [Apache OFBiz](https://github.com/apache/ofbiz-framework) | Apache-2.0 | Built-in catalog, promotion & pricing, order management with its own tax authority model | **The only permissively licensed full ERP/commerce suite on this plane.** Tax authority / rate / category entities are first-class, so determination can be swapped at the entity layer rather than patched |
| [Odoo (Community)](https://github.com/odoo/odoo) | LGPL-3.0 (badge `NOASSERTION`; read from a 43,529 B composite file) | `account.tax` objects with Python-computed amounts; fiscal positions remap taxes per customer/country | Fiscal positions are **exactly a place-of-supply mechanism** and are configuration, not code. **LGPL — link, do not statically bundle** |
| [ERPNext](https://github.com/frappe/erpnext) | GPL-3.0 | Tax templates + Item Tax Templates; the India GST stack rides on it | 🔴 **GPL-3.0 — a determination engine wired in as a Frappe app inherits copyleft.** Build the engine as an external service with an HTTP seam |
| [Medusa](https://github.com/medusajs/medusa) | MIT (badge `NOASSERTION`; file reads "The MIT License (MIT)", 1,075 B) | **A documented tax-provider interface** — pluggable by design | 🥇 **The cleanest seam of the five.** `ejosterberg/opensalestax-medusa` already exists as a provider (**dual Apache-2.0 / GPL-2.0+** — take the Apache arm), which proves the seam works with an open engine |
| [Solidus](https://github.com/solidusio/solidus) | BSD-3-Clause | Tax calculator classes, replaceable per zone | Permissive and Ruby-idiomatic; `solidusio-contrib/solidus_tax_cloud` (9★, BSD-3) is the reference for a third-party calculator |
| [Sylius](https://github.com/Sylius/Sylius) | MIT | Tax calculation strategies + zones; `gewebe/SyliusVATPlugin` (9★, MIT) does VIES validation | MIT end-to-end, and the EU-VAT plugin shows the extension point |

### 🔴 The platform finding of this pass

🥇 **Every one of these platforms ships a tax SEAM and none ships a tax ENGINE worth the name.** The seam
is the platform's answer to the problem: *we will let you plug in Avalara.* ⇒ **The platform layer has
already conceded `R101-1`.** Medusa's tax-provider interface, Odoo's fiscal positions and Solidus's
calculator classes are all shaped for a **paid external determination service**, which is why the one
permissive US engine on the plane (`open-sales-tax`) shipped **as a Medusa provider and a WooCommerce
plugin** rather than as a platform patch.

📌 **So the deliverable is not "add tax to the platform". It is: own the provider slot.** A studio that
implements the provider interface against an open rate table controls the seam the platform already built
and the vendor already occupies — and it is a **30-minute integration** on Medusa or WooCommerce against a
**multi-quarter** one on ERPNext, where the licence forces an out-of-process design anyway.

⚠️ **Licence discipline, because this plane's platforms are the copyleft-heaviest the KB has measured:**
of the six, **two are permissive (Medusa MIT, Sylius MIT), one BSD-3, one Apache-2.0, one LGPL-3.0 and one
GPL-3.0.** The determination engine should be a **separate process with a network boundary** in every case
— which is good architecture here regardless of licence, because rate content changes weekly and the
platform's release train does not.

## Pass 40 (2026-12-13) — platforms that can carry a denied-party screening layer, and the one platform decision that actually matters

**Plane:** denied-party / export-control screening — the **match**, not the list. Write-up in
`intel/trends.md` §1–14.

📌 **The platform question on this plane is unusually simple, and it is not "which platform has a screening
module".** Screening fires at **checkout, at fulfilment and at payout** — three different subsystems — and
the duty attaches to the *merchant of record*, not to the software. So what matters is whether the platform
has **a hookable decision point before the order is captured and before the parcel is released.**

| Platform | Licence (as recorded elsewhere in this file) | Hookable pre-capture point? | Fit for a screening layer |
|---|---|---|---|
| **Odoo** Community | **LGPL-3.0** (`T36-8` — its LICENSE contains the strings `AGPL`, `GPL`, `commercial` and `proprietary`; it is LGPL-3.0) | ✅ sale-order confirm + delivery validate | **Best fit in the ERP tier.** Partner records already carry country and VAT; a screening gate on `sale.order` confirm is a contained change |
| **Medusa** | **MIT** (read in bytes by pass 39 at 1,075 B, badge said `NOASSERTION`) | ✅ cart-completion and fulfilment workflows | **Best fit in the commerce tier** — the workflow engine is designed for exactly this interception |
| **Apache OFBiz** | **Apache-2.0** | ✅ order-entry service hooks | Viable; heaviest to staff |
| **ERPNext** | **GPL-3.0** | ✅ server-side hooks on Sales Order | Viable; **copyleft decides the commercial conversation before the architecture does** |
| **Saleor** | **BSD-3-Clause** | ✅ checkout mutations + webhooks | Viable, and the most permissive of the commerce tier |

🔴 **None of the five ships a sanctions-screening module, and that is the correct state of the world** — a
platform cannot carry the liability, only the hook. **Do not search for the module. Sell the gate.**

### The decision a studio should actually make

🥇 **Put the screening call BEHIND the platform, not inside it.** One pure service —
[moov-io/watchman](https://github.com/moov-io/watchman) (532★, **Apache-2.0**, verified canonical at
11,357 B) or a self-hosted [opensanctions/yente](https://github.com/opensanctions/yente) (194★, **MIT**) —
answered by HTTP, with the platform holding only (a) the call site, (b) the hold state and (c) the audit
record. Reasons, in order of how much money they save:

1. **The three call sites are in three subsystems.** A module lives in one of them.
2. **The corpus updates daily and the platform release cycle does not.**
3. 🥇 **The duty has no statutory algorithm** (`T40-3`), so the threshold will be re-tuned after go-live,
   repeatedly, against a benchmark (`Pattern 179`). **That is a service-shaped change, not a release.**
4. **Two independent implementations of the same matching interface already exist**
   (`yente` and [apognu/motiva](https://github.com/apognu/motiva), 16★ MIT) ⇒ **the HTTP boundary is a real
   standard you can swap behind.** This is the thing pass 39's tax plane could not offer at any price.

⚠️ **The platform-tier caveat that keeps recurring in this file:** a permissive *platform* licence does not
make the *module* permissive, and here it is worse than usual — the two largest screening-adjacent repos on
the plane are **Elastic License 2.0** ([checkmarble/marble](https://github.com/checkmarble/marble), 637★)
and **no licence at all** ([tg12/phantomtide](https://github.com/tg12/phantomtide), 130★). **Read the file,
not the badge, and read it before the architecture review, not after.**

## Pass 41 (2026-12-13) — platforms that can carry a restricted-substance determination layer

**The honest finding first:** 🔴 **no open-source retail/commerce platform ships restricted-substance
determination, and the one platform-native module that exists anywhere is a 3★ Magento extension for a
single US state's warning rule.**

| Platform | Licence | Can it carry this layer? | Evidence |
|---|---|---|---|
| **Magento / Adobe Commerce** | OSL-3.0 (core) | 🥇 **Yes, and it is the ONLY one with a real precedent**: [`TrellisCommerce/magento-proposition-65-compliance`](https://github.com/TrellisCommerce/magento-proposition-65-compliance) (**3★, MIT**, 1,080 B verified) implements Prop 65 warnings as a product attribute + storefront surface | the plane's largest permissive determination artefact is a Magento module |
| **Odoo** | LGPL-3.0 core (apps vary; some **OEEL-1**) | Yes, via **PLM + MRP**: BoM versioning and ECOs give you the per-component structure a substance join needs | Odoo PLM manages engineering changes and parallel-version BoMs |
| **Apache OFBiz** | **Apache-2.0** | Yes, and it is the **most permissive** option: catalog + manufacturing + inventory in one Apache-2.0 codebase | the only fully Apache-2.0 ERP with a product catalogue |
| **Pimcore** | GPL-3.0 **or** PEL (dual) | Yes for the **data model** — PIM is the natural home for a per-SKU, per-jurisdiction substance attribute set | ⚠️ dual licence: the open arm is copyleft |
| **Teamcenter** (proprietary, for context) | commercial | This is where the incumbent substance-compliance workflow actually lives | [`kuldeepumale/MDTWEB`](https://github.com/kuldeepumale/MDTWEB) exists purely to generate **IPC-1752** declarations for Teamcenter users — 🔴 **unlicensed** |

### 🥇 The platform decision that actually matters on this plane

**It is not which platform — it is which LAYER.** `R41-1` says the determination is a **join**, so it must
live where the **bill of materials** lives, not where the storefront lives. Concretely:

- A **PIM/PLM** (Pimcore, Odoo PLM, OFBiz manufacturing) can hold `sku → component → cas_rn` and therefore
  **can** answer the question.
- A **storefront** (Magento, Shopify) can only hold `sku → verdict` — it renders a determination made
  elsewhere. That is exactly what the Trellis Prop 65 module does, and why it is **3★ and sufficient**: the
  warning is a *display* obligation, so the storefront is the right layer for California and the wrong
  layer for ECHA.
- 🔴 **The common engagement failure is putting an EMEA SCIP obligation on a storefront.** A SCIP
  notification is a **filing to a regulator above 0.1% w/w**, not a label. No commerce platform can carry
  it, because the platform does not know the component tree. **If the client's PIM has no BoM, the honest
  answer is that the determination layer cannot be built yet** — and that scoping conversation is worth more
  than the module.

### Platform-adjacent, verified this pass

- [`littleblakew/msds-chain-mcp`](https://github.com/littleblakew/msds-chain-mcp) — **MIT** (1,076 B,
  `cd21ac53e4e5`): an MCP server giving any agent SDS retrieval, SDS version diffs and restricted-chemical
  lookup. 🥇 **The cheapest way to put this plane in front of an LLM today.** ⚠️ Its "23 watch lists / 10
  regions" claim is unverified and its own tool count disagrees across directories (`G41-6`).
- [`ToxMCP/toxmcp`](https://github.com/ToxMCP/toxmcp) — **Apache-2.0** (10,772 B): toxicology MCP suite,
  **32★ and the highest-starred permissive agentic artefact anywhere near this plane** — but it serves
  hazard science, not legality.

## Pass 42 (2026-12-13) — platforms that can carry a tariff-classification layer, and the platform question this plane answers differently from every previous pass

**Plane:** the customs **CODE**, not the rate.

### The platform layer, measured

| Platform | Licence | Classification capability as it actually ships | Verdict for a studio |
|---|---|---|---|
| **Odoo** + OCA `intrastat-extrastat` | 🟡 **AGPL-3.0** (OCA modules) | `product_harmonized_system` adds HS code objects to products; `intrastat_product_hscodes_import` loads HS codes with Intrastat codes, **data present in NL/EN/FR/DE**; `product_harmonized_system_tax_rate` holds import-duty rates by **country of origin × HS code** (18.0 marked **Beta**) | ✅ **The only mainstream ERP with a real, free HS data model.** 🔴 **AGPL-3.0 — copyleft. Fine as a deployed system; not a library to embed in a Globant product** |
| **Odoo Enterprise** `account_intrastat` | Proprietary | The OCA docs state `product_harmonized_system` is **not compatible** with it | ⚠️ **A real fork in the road, documented upstream — decide before the architecture review** |
| **Apache OFBiz** | ✅ **Apache-2.0** | Full ERP/CRM: catalog, order, promotion & pricing, e-commerce. **No HS/tariff determination module found** | ✅ Permissive host for a classification service you build; it will not classify anything for you |
| **ERPNext** | GPL-3.0 | 🔴 **Searched; no HS-code or tariff module surfaced in this pass's results.** An informed gap, not a finding of absence | ⚠️ Unverified — do not assert either way |
| **HMRC customs estate** (`hmrc/customs-declarations`, `customs-declare-exports`, `customs-data-store`, …) | ✅ **Apache-2.0** | 🥇 **A whole national declaration platform** — submission API, export declarations, movements, inventory linking, authorities management, notification, plus a **declarations stub** for testing | 🥇🥇 **The find of this pass. Not an ERP, but it IS a customs platform, it is permissive, and it was pushed this month** |
| **ReceitaFederal `calculadora-rtc-*`** | ✅ **MIT** (byte-verified 1,081 B) | 🥇 A documented REST **determination engine** with Swagger, official tables, per-item observability and XSD validation | 🥇🥇 **Embeddable. MIT. The state's own engine.** For any LATAM retail engagement this is the tax layer |

### 🥇 The platform decision that actually matters on this plane

Every previous pass asked *which ERP can carry this duty?* **On this plane that is the wrong question**,
because the two best platforms are not ERPs — they are **government services published as open source**.

**The decision:**

- **LATAM engagement →** embed `ReceitaFederal/calculadora-rtc-regime-regular` (MIT) as the determination
  engine and treat the ERP as the caller. **Do not reimplement CBS/IBS.** The RFB itself says the tool does
  not replace enterprise systems — it is the **single reference** to reconcile an ERP's logic against,
  which is exactly the role a studio needs.
- **UK / EU engagement →** lift the **architecture** of `hmrc/binding-tariff-*` (Apache-2.0) for any ruling
  or determination workflow. You get the officer-side case manager, which is the artefact nobody ever
  specifies correctly.
- **Anything needing an HS data model inside an ERP →** Odoo + OCA, **and accept AGPL-3.0**, or budget to
  rebuild the model on OFBiz.

### Platform-adjacent, verified this pass

| Item | Licence | Note |
|---|---|---|
| `github.com/AccioWork/agent-skills` | **MIT-0** | 15★. "Free AI agent skills for cross-border ecommerce." 🔴 **Same owner as this pass's SEO farm — the licence is unusually clean (MIT-0, no attribution) but the surrounding estate is lead-gen.** Read, do not depend |
| `github.com/chnjames/tradehot-skill` | 🔴 NONE | 24★. Chinese cross-border trade intelligence producing nine report types incl. HS code and tariff lookup. **Highest-starred non-state artefact on this plane after the keystone dataset** |
| `github.com/PerryLink/dsh-hs-classify` | 🔴 NONE | 3★. Validates that HS chapter/heading/subheading levels are mutually consistent — **a cheap, genuinely useful invariant**, and the only pure validator found |

## Added 2026-12-13 (pass 43) — what the real platforms do about a plot-level deforestation verdict: almost nothing, and the one that tried is source-available

**The duty:** **Reg (EU) 2023/1115**, binding on large/medium operators **2026-12-30**. A retailer must
hold, per consignment, the **geolocation of every plot**, a **deforestation verdict** against a
**2020-12-31** cut-off, a **legality verdict** under the producing country's law, and a submitted **due
diligence statement** with its TRACES reference number.

### 1. Where the duty actually lands in a platform

| platform layer | does it hold the required field? | reality |
|---|---|---|
| **ERP / procurement** (SAP, Odoo, OpenPapyrus) | supplier, PO, lot — **not plot geolocation** | 🔴 **The plot is not an ERP concept.** It is a polygon attached to a farm, upstream of the first supplier the ERP knows |
| **PIM / catalogue** | product attributes | 🔴 Wrong granularity — the verdict is per-consignment-per-plot, not per-SKU |
| **Traceability platform** | plot ↔ lot ↔ consignment | ✅ **This is the right home, and it barely exists in open source** |
| **GIS / EO** | the verdict itself | ✅ Rich and permissive (381★ / 323★ / 238★) — but it answers *was there forest loss*, never *is this operator compliant* |

### 2. The real open platforms, measured

| platform | ★ | licence | EUDR posture |
|---|---|---|---|
| `github.com/agstack/inatrace-backend` | **12** | **MPL-2.0** | 🥇 **The closest thing to a real vertical platform here** — INATrace, cocoa/coffee chain traceability, Linux-Foundation-hosted, pushed **2026-12-12**. File-level copyleft; a studio can build around it |
| `github.com/agstack/asset-registry` | **11** | 🔴 **NONE** | Register a field boundary, get a stable ID — **the exact primitive Art. 9 needs**, and it grants nothing |
| `github.com/papyrussolution/OpenPapyrus` | **290** | ⚠️ **NOASSERTION** | Full ERP/CRM/POS since 1996. **No deforestation concept**; cited as the general retail substrate, not an EUDR answer |
| `github.com/francodesystems/sourevo-odoo` | **0** | 🔴 **NONE** | 🥇 **The only Odoo↔EUDR bridge in existence** — suppliers, plots, receipts and DDS from Odoo. Unlicensed and at zero |
| `github.com/francodesystems/n8n-nodes-sourevo` | **0** | **MIT** | Same vendor's n8n node: submit DDS to TRACES from a workflow. ✅ **Permissive, and the cheapest integration surface on the plane** |
| `github.com/Symbifox/odoo-modules` | **6** | ⚠️ **BUSL-1.1** | 62 Odoo 18 apps, **source-available, not open source** — ⚠️ BUSL is not in the MIT/Apache/BSD set; it converts later |
| `github.com/joakimja/Eudr.Traces.ApiClient` | **2** | **MIT** | .NET TRACES connector — the integration point for a Microsoft-stack retailer |

### 3. 🔴 The finding: `odoo EUDR OR deforestation OR sustainability compliance` = 91 repos, and **not one** is a maintained EUDR module

The 91 are ESG dashboards, hackathon ESG platforms, and **national e-invoicing** add-ons (Saudi ZATCA
Phase 2, Spain Verifactu, Sri Lanka payroll). ⇒ **The Odoo community builds for mandates that bind every
business in a country, and ignores a mandate that binds a few thousand EU importers.** That is `R43-2` seen
from the platform side: supply follows the size of the duty-bearing population, and nobody finds a
144-country lookup table interesting enough to package.

### 4. What a studio actually inherits, stated plainly

- ✅ **The verdict is solvable today** from `forestdatapartnership/whisp` (MIT, 44★) — ⚠️ **but its runtime
  is Google Earth Engine, a proprietary service.** Permissive code, proprietary compute. **It cannot be
  shipped on-premise to a client without replacing the compute layer**, which is the single most important
  sentence in this file.
- ✅ **Field capture is solved** by `TechnoServe/TerraTrac-Mobile` (MIT) — smallholder plot capture, the
  part every commercial vendor charges for.
- 🔴 **Plot identity is not solved.** `asset-registry` is unlicensed; `geoid-plugin` is 1★.
- 🔴 **ERP integration is not solved.** One unlicensed Odoo bridge, one MIT n8n node, one MIT .NET client.
- 🔴 **The statutory country-risk table is not encoded anywhere** — see `repos/foundations.md` §4.

**⚠️ Platform-independent warning:** one of the Commission's three FAQ-named tools, **GFW Pro, shuts down
2026-12-31** — the day after the regulation applies. Any architecture resting on it has a one-day life.

## Platforms added 2026-12-13 (pass 44) — the textile fibre-composition plane

**The question this file has to answer:** if no permissive implementation of the composition declaration
exists (`agents/top.md` §44.1), **what do you customise AI on top of?** The answer on this plane is not a
compliance tool — it is a **commerce or PIM platform**, because the statutory artefact is a **field
definition**, not a calculation (`R44-3`, `intel/trends.md` §7).

### 1. The candidate base platforms, licence-verified this pass

| platform | repo | licence as the API reports it | ★ | pushed | fit for a composition field |
|---|---|---|---|---|---|
| **Saleor** | [saleor/saleor](https://github.com/saleor/saleor) | ✅ **BSD-3-Clause** | **23,660** | 2026-12-11 | 🥇 **Best permissive commerce base.** Typed attributes, GraphQL-first; composition models cleanly as a structured attribute |
| **Spree** | [spree/spree](https://github.com/spree/spree) | ✅ **BSD-3-Clause** | **15,889** | 2026-12-13 | Mature Rails commerce; properties are key/value, so percentage pairs need a custom type |
| **Sylius** | [Sylius/Sylius](https://github.com/Sylius/Sylius) | ✅ **MIT** | **8,580** | 2026-12-11 | 🥇 **The only MIT platform in the set.** Symfony; strong attribute/variant modelling |
| **Apache OFBiz** | [apache/ofbiz-framework](https://github.com/apache/ofbiz-framework) | ✅ **Apache-2.0** | **1,183** | 2026-12-12 | ERP + CRM + catalogue in one. Heavyweight, but the licence is unambiguous and the data model is explicit |
| **Pimcore** | [pimcore/pimcore](https://github.com/pimcore/pimcore) | ⚠️ `NOASSERTION` | 3,898 | 2026-12-13 | 🥇 **Best structural fit of all** — its class model holds GS1-style composite lists **natively**. ⚠️ **Verify the licence before committing: dual GPL/commercial** |
| **Akeneo PIM** | [akeneo/pim-community-dev](https://github.com/akeneo/pim-community-dev) | ⚠️ `NOASSERTION` | 1,054 | 2026-11-29 | 🔴 **The trap, see §2.** Also [akeneo/pim-community-standard](https://github.com/akeneo/pim-community-standard) (439★) |
| **Odoo** | [odoo/odoo](https://github.com/odoo/odoo) | ⚠️ `NOASSERTION` | **56,475** | 2026-12-13 | The reference ERP, and the largest. ⚠️ Community edition licensing must be confirmed per module |
| **Medusa** | [medusajs/medusa](https://github.com/medusajs/medusa) | ⚠️ `NOASSERTION` | 37,708 | 2026-12-13 | Modern headless commerce; verify the licence directly |
| **ERPNext** | [frappe/erpnext](https://github.com/frappe/erpnext) | 🔴 **GPL-3.0** | 42,128 | 2026-12-13 | **Copyleft — excluded** for a client deliverable Globant cannot open-source |

⚠️⚠️ **Four of these nine report `NOASSERTION`** — `odoo`, `medusa`, `pimcore`, `akeneo`. **On 44% of a
studio's candidate base platforms the GitHub licence badge is unusable**, and §44.3 of `agents/top.md` shows
what that costs when you trust it (a 74★ repo that is silently AGPL).

### 2. 🥇🥇 The finding that decides the architecture: the leading open-source PIM cannot express the statute

The duty is a **list of material/percentage pairs summing to 100%**. **GS1 US** standardises exactly that —
each material a two-character code with a two-digit percent indicator. So the shape is settled.

🔴 **But Akeneo's open-source edition has no composite attribute at all — composite attributes are
Enterprise-only.** The statutory structure is therefore **not expressible in the free edition of the
best-known open-source PIM** without writing a custom module. Pimcore's class model holds it out of the box.

⇒ **The platform choice is made by this one property, not by stars:**

- ✅ **Pick Pimcore** if the composition field is the point and you will verify its licence.
- ✅ **Pick Sylius (MIT) or Saleor (BSD-3)** if you need an unambiguous permissive licence and will model
  composition as a typed structured attribute yourself.
- 🔴 **Do not pick Akeneo Community** expecting to model composition natively. It is the obvious choice and
  the wrong one.
- 🔴 **Do not pick ERPNext** for a closed client deliverable — GPL-3.0.

### 3. What is solved, and what is not

- 🔴 **The determination itself is not solved anywhere.** Six artefacts exist, **zero permissive**
  (`agents/top.md` §44.1). **This is the gap, and it is one engineer-afternoon wide** (`compose/patterns.md`
  **Pattern 200**).
- 🔴 **The statutory vocabulary is not published as data** by anyone — EU Annex I and the 16 CFR 303 generic
  names exist as prose only. **Encoding them is the highest-value cheap artefact on this plane.**
- ✅ **Storage is solved** — by Pimcore natively, by Sylius/Saleor with a custom attribute type.
- ✅ **Fibre *identification* is richly solved and legally pointless** — 118★ MIT attribute recognition,
  open NIR datasets (**OpenTextile-NIR**, >11M spectra, Zenodo; a NIST spectroscopic set). **No law
  anywhere requires measuring fibre; the law requires declaring it.** ⚠️ Do not let a client fund a
  spectroscopy pilot as a compliance project.
- 🔴 **Per-jurisdiction label rendering is not solved** and is the actual deliverable, because one stored
  composition yields **four different lawful label texts** (`intel/trends.md` §3).

**⚠️ Platform-independent warning, and it is the commercial core of this plane:** the EU grants a **2%
extraneous-fibre allowance on a "100%" claim** and the US **withholds its 3% tolerance from exactly that
claim**. **A garment at 1.5% stray fibre is lawfully "100% cotton" in the EU and misbranded in the United
States, at up to $53,088 per violation with each item a separate violation.** Any platform configured with a
single global composition string is **generating that exposure at catalogue scale.**

## Added 2026-12-13 (pass 45) — the jewellery vertical: ERPNext is this sector's Odoo, and the capability lives in customisation apps rather than in products

**The question this pass answers for the vertical shelf:** when a client's duty is to *strike a mark and
bind it to a register row*, is there an Odoo-class platform to customise? **Yes, but it is ERPNext, and the
jewellery capability exists only as third-party customisation apps — none of them maintained by the
platform vendor, and none with more than one star.**

| platform | licence | scale | what it gives a jewellery/precious-metal engagement | what it does NOT give |
|---|---|---|---|---|
| [frappe/erpnext](https://github.com/frappe/erpnext) | **GPL-3.0** (`license.txt`, lowercase, **34916 B** · `f333043685c8`) | **42,127 ★** | Manufacturing, batch/serial inventory, multi-branch, accounting — and an **app model** that the three jewellery apps below all use | No fineness vocabulary, no mark model, no HUID field. ⚠️ **GPL-3.0: your app is a derived work** |
| [odoo/odoo](https://github.com/odoo/odoo) | ⚠️ `NOASSERTION` | **56,474 ★** | The larger ERP and the better-known brand in LATAM and EMEA mid-market | 🔴 **No jewellery module surfaced in any query this pass.** The gap is real |
| [EDSTeam/jewellery-erpnext](https://github.com/EDSTeam/jewellery-erpnext) · [imagpt/jewellery-erpnext](https://github.com/imagpt/jewellery-erpnext) | MIT (**1082 B** · `66233e26c546`, **identical in both**) | 1 ★ each | Jewellery manufacturing/retail doctypes on ERPNext. 🥇 **The identical licence hash is how the two were identified as one upstream** | Unmaintained since 2025; no documentation of the purity model |
| [aerele/gurukrupa_erpnext](https://github.com/aerele/gurukrupa_erpnext) | ⚠️ MIT **unfilled template** (`license.txt`, **1069 B** · `002c2696d92b`, `Copyright (c) [year] [fullname]`) | 1 ★ | The most recently pushed ERPNext jewellery customisation (2026-02-23), by an implementation partner | ⚠️ **No copyright holder named — a grant with no grantor** |
| [webotapp-academy/jewellery-software](https://github.com/webotapp-academy/jewellery-software) | 🔴 **NONE in the root tree** (README badges MIT, links to a non-existent `LICENSE`) | 28 ★ | 🥇 **Functionally the best fit in existence**: item-level HUID assignment, live rates, wastage/making charges, old-gold exchange, karigar job-work, GST, savings schemes | 🔴 **Unimportable.** And see the farm note below — this is one of 31 vertical ERPs from a single owner |
| [Globussoft-Technologies/caratflow](https://github.com/Globussoft-Technologies/caratflow) | **AGPL-3.0** (**34523 B** · `8486a10c4393`) | 8 ★ | Karat-wise/purity-based inventory with five valuation methods — the most explicit purity model under any licence | **AGPL: network copyleft.** Fine for an internal pilot, fatal for a client product |
| [Taha-Aalam/SarafaERP](https://github.com/Taha-Aalam/SarafaERP) | MIT (**1087 B** · `2b47c4f18244`) | 0 ★ | Vault inventory with barcodes/tags and **rate management with derived purities** | No mark model, no register integration, pushed 2026-12-09 and very young |

### 🔴 The farm note, because it changes how every row above should be read

`owner:webotapp-academy` holds **31 repositories**, and the top ten are the *same* Laravel+Tailwind
"enterprise-grade ERP" applied to jewellery, a pathology lab, accounting practice, events, a college, a
kirana store, manufacturing, physiotherapy, a law firm and a fertility clinic — **all pushed within three
weeks of each other, 9 of 10 with no licence file, each README carrying an MIT badge.** This is a **new
farm species for this KB**: not generated slop (pass 41), not a registry mirror (pass 44), but a
**one-owner multi-vertical ERP factory**. 🥇 **The consequence for the vertical shelf: the single best
functional fit on this plane is farm output whose licence badge is unbacked — and on a niche plane the farm
can be the entire visible population.** Run `owner:` before you quote any of it (`compose/patterns.md`
**`P52`**).

### What a studio should actually do with this shelf

**Build the mark-and-register capability as an ERPNext app, licence it, and own the only one that exists.**
The functional spec is already written for you — in a repository you may not copy — and the field set is
small: a fineness value from a closed statutory list, a sponsor/responsibility mark, an assay-office or
accreditation reference, a per-item identifier, and an exemption-weight test. **Four of the six regional
regimes measured this pass need exactly those five fields in a different arrangement**
(`intel/market.md`). The work is days, not months; the reason nobody sells it is that the people who
already built it never licensed it — the same conclusion pass 44 reached on a different plane, now
reproduced on a second (`R44-1`).

## 46.1 — Pass 46: where the warranty document actually lives in a customisable platform

**The duty:** a warranty document with designated terms (North America), a prescribed unalterable notice
(EMEA, since 2026-09-27), a verbatim statutory string (APAC, since 2012) or a named document of record with
enumerated fields (LATAM, since 1990). **The platform question: which of these can an off-the-shelf open
platform already express?**

| Platform | What it has today | What this duty needs that it lacks |
|---|---|---|
| **ERPNext** (GPL-3.0, ★42,126) | `Warranty Claim` doctype under Support, linked to Serial No, Issue and Maintenance Visit; **warranty period in days on the Item Master** | A warranty period is a **number**. The duty needs a **document**: designation, enumerated terms, prescribed strings, and proof it was available **before** the sale |
| **Odoo** | 🔴 **No core warranty module.** The practical route is the paid third-party `sr_warranty_management` (Sitaram Solutions), listed **OPL-1** — *not* an open licence | Everything. An OPL-1 add-on cannot be the base of a client deliverable under a permissive-only filter |
| **Magento 2 / Shopware 6** | No native warranty document — but **the only MIT implementations of the EMEA notice exist as plugins here** (`repos/foundations.md` §46.1) | The plugins render the notice; none models the **US designation vocabulary** or the **LATAM enumerated póliza** |
| **WooCommerce / WordPress** | Notice plugins exist, **GPL-2.0 or unlicensed** | Licence, for a permissive-only engagement |
| **Saleor / Medusa / Vendure** | Order lines and returns; no warranty document at all | The whole artefact |

🥇 **The reusable reading, and it is the same conclusion pass 29 reached from the repair side, now
reproduced from the document side:** *the platform layer holds the warranty **date** and has never held the
warranty **text**.* ERPNext stores a period and a claim; nothing in the open platform layer stores a
designation, an enumerated disclosure set, or evidence of pre-sale availability. **That is a customisation
brief with a known shape, not a product gap to be discovered on an engagement.**

🔴 **And the constraint that decides build-vs-buy here:** the EMEA notice's artwork is the European
Commission's, redistributable **only unaltered** and **not relicensable** — so the deliverable is never a
clean permissive package. It is permissive code **plus** a carve-out that must be carried through to the
client, exactly as the three MIT Magento modules do (`intel/trends.md` §7). **A studio that does not
reproduce that carve-out is shipping an attribution defect, not a plugin.**

## Added 2026-12-13 (pass 47) — the allergen field across customisable platforms, and the pass-33 question that is still open

**The platform layer is where this duty is actually discharged, because an allergen is a product attribute
before it is a label.** Pass 33 measured the *indexing* of this field and published the counts below; this
pass adds the licence and the customisation seam, and is explicit about what it did **not** re-measure.

| Platform | Repo | Licence | ★ | Allergen notion | Customisation seam for an AI layer |
|---|---|---|---|---|---|
| **Odoo** | [odoo/odoo](https://github.com/odoo/odoo) | **NOASSERTION** (badge; blob not read this pass) | **56,474** | `allergen` **65** hits (pass 33) | Product attribute + POS; the deepest European grocery installed base |
| **PrestaShop** | [PrestaShop/PrestaShop](https://github.com/PrestaShop/PrestaShop) | **NOASSERTION** (badge) | **9,283** | `allergen` **15** hits (pass 33) | Module API — and a real MIT allergen module exists, below |
| **PrestaShop allergen module** | [mhonty/AllergenModulePsForEU](https://github.com/mhonty/AllergenModulePsForEU) | **MIT** (1,071 B, `0f5112aa6748`) | 0 | Allergen tagging, **multilingual** | Drop-in; the multilingual part is the load-bearing bit for EMEA |
| **Open Food Facts** | [openfoodfacts/openfoodfacts-server](https://github.com/openfoodfacts/openfoodfacts-server) | **AGPL-3.0** (34,523 B, `0d96a4ff68ad`) | **1,228** | Allergen tags over millions of products | API + data dumps — ⚠️ **AGPL: the licence, not the price, is the constraint** |
| **Grav CMS** | [LucaCraft89/grav-plugin-pizzeria-menu](https://github.com/LucaCraft89/grav-plugin-pizzeria-menu) | **MIT** | 0 | EU allergen labelling per dish | Flat-file CMS plugin — viable for single-site hospitality |
| **Microsoft Fabric** | [mjtpena/fabric-app-label-bench](https://github.com/mjtpena/fabric-app-label-bench) | **MIT** (1,075 B, `2489ebcaad7e`) | 0 | Allergen labels + **cross-contact kitchen map** | Fabric App — the only artefact here that models the KITCHEN, not the label |
| **Sylius** | [Sylius/Sylius](https://github.com/Sylius/Sylius) | — | **2,560** | `allergen` **0** (pass 33) | No allergen notion at all |

⚠️ **The pass-33 errand is STILL OPEN and I am not pretending otherwise.** Pass 33 wrote: *"`Odoo`'s 65
allergen hits were not read — I did not check whether they are a product field, a POS feature…"* **I did not
read them either.** `gh api repos/{slug}` is refused under this session's repository scope (re-confirmed this
pass) and a full `odoo/odoo` clone is not justifiable for one count. 🔧 **Carried forward as `G47-6`: the
cheap discharge is `git clone --filter=blob:none --no-checkout` plus `ls-tree -r | grep -i allergen`, which
names the FILES without fetching them.** An honest open errand beats a confident guess about a 56,474★ repo.

🥇 **The commercial tier, named because `R101-1` needs it named.** Allergen determination and label compliance
ship as **products with data behind them**: **Trustwell** (Genesis R&D), **ESHA**, **FoodChain ID**,
**Decernis**, **Ideagen**, **Access Procure Wizard Evo**, **Kafoodle**, **Nutritics**, **AllerCheck**,
**Kitchen CUT**. ⚠️ **None of these was verified against its own product page this pass — they are named from
search summaries and should be treated as a market map, not a specification** (`G47-4`).

🔴 **And the honest correction to `R101-1`'s mechanism.** `media` pass 101 held that permissive supply is ~0
*because you buy the answer*. **On this plane you do not buy it: Open Food Facts gives it away, for free, at
1,228★ — under AGPL-3.0.** ⇒ **The constraint is not price, it is the licence regime that DATA attracts.**
A determination that ships as a dataset lands under AGPL / ODbL / CC-BY-SA far more often than code does, so
the permissive tier is ~0 whether the dataset is sold or donated (`R47-3`, `intel/trends.md` §6).

## Added 2026-12-13 (pass 48) — the vertical layer on the cosmetic-safety plane: a product-information platform is an ERP problem, and the open ERP tier already holds the data model

**The finding that matters for a vertical build:** the three limbs of the plane need three different kinds of
system, and only two of them can be bought open.

| Limb | System it belongs in | Open platform that already models it |
|---|---|---|
| Label (ingredient declaration) | **PIM / product-information management** | [Apache OFBiz](https://github.com/apache/ofbiz) (**Apache-2.0**) — catalog + product-feature model; [Odoo](https://github.com/odoo/odoo) product templates and attributes |
| Annex (restricted-ingredient lookup) | **Rule engine over a published table** | [antoinedelplace/regulation-check](https://github.com/antoinedelplace/regulation-check) (MIT) over [shenjiayi692-maker/makeup-eu](https://github.com/shenjiayi692-maker/makeup-eu) (MIT) as the table |
| Assessment (safety report) | **Document and dossier management, with a named signatory** | 🔴 **nothing open, in any region** — see below |

### Why no open platform covers the assessment limb, and what to do about it

The assessment limb is discharged by **an accredited person signing a confidential document**. There is no
artefact to standardise on, no register to publish to, and no third-party reader to serve — so the open tier
is empty in all four regions simultaneously (`48-P8`). 🥇 **The correct vertical posture is therefore not to
build an assessment engine. It is to build the EVIDENCE PIPELINE that a qualified assessor signs off**:
ingredient identity, concentration, exposure parameters and the toxicological references behind each one,
assembled, versioned and traceable. The signature stays human; everything underneath it is software.

That pipeline **can** be assembled from permissive parts today:

- [rootsbymenda/roots-mcp-server](https://github.com/rootsbymenda/roots-mcp-server) (**MIT**) for the
  toxicological reference layer — 46k+ NOAEL studies, 55+ jurisdictions, already speaking MCP.
- [beauteeru/cosmetic-ingredients-dataset](https://github.com/beauteeru/cosmetic-ingredients-dataset)
  (**MIT**) for identity resolution across INCI / CAS / EINECS / PubChem.
- [mhamdanhontor/CosFunc-HO](https://github.com/mhamdanhontor/CosFunc-HO) (**Apache-2.0**) for ingredient
  function, which is what drives the exposure model.
- [apache/ofbiz](https://github.com/apache/ofbiz) (**Apache-2.0**) as the product master and the place
  formulation versions live.

### Platform notes carried forward and corrected

| Platform | Licence reality | Retail relevance |
|---|---|---|
| **Apache OFBiz** | Apache-2.0, unambiguous | Strongest open ERP match for retail: catalog, promotion & pricing, order management, e-commerce |
| **Odoo** | 🔴 **Two editions — the licence depends on which one.** Verify per edition before quoting | Widest module coverage incl. POS; the usual LATAM mid-market default |
| **Opentaps** | **GPLv2** — not in Globant's permissive target | Covers POS, inventory, MRP, ledger; copyleft rules it out for embedded delivery |
| **Open Mercato** | MIT per directory listing | CRM / quote automation; **no retail-specific feature depth found** — do not sell it as retail-ready |
| **EspoCRM / Dolibarr** | ⚠️ licence **not stated** in the sources read this pass | Treat as unverified until the repository is read |

⚠️ **The ERP/CRM directory sources this pass read are blog and aggregator pages that disagree with each other
on licences and star counts.** Every licence above that is marked unambiguous was confirmed against the
repository; every one marked unverified was not. **Do not let a directory page be the authority for a licence
in a client deck.**

## Pass 49 — franchise disclosure: three public registers, three different payloads, and only the PDF one grew a software tier

**The vertical in one line:** franchising is retail's dominant multi-unit ownership structure, every
jurisdiction on this list mandates a pre-contractual disclosure document, and **the platforms that exist
serve franchise OPERATIONS while the disclosure duty itself has no platform at all.**

### The registers, as systems you could integrate with

| Jurisdiction | System | Mandatory? | Payload a third party can actually read | Open tier it produced |
|---|---|---|---|---|
| **Australia** | Franchise Disclosure Register (`franchisedisclosure.gov.au`, ACCC) | ✅ profile mandatory for every franchisor | **structured profile fields**, annual refresh | 🔴 **ZERO repositories** |
| **Korea** | KFTC 정보공개서 registration (delegated to KOFAIR) | ✅ registration + public disclosure | **the document**, minus trade secrets | 1 repo, **MIT** |
| **United States** | state filings — CA (DFPI DocQnet), MN (CARDS), WI (DFI), IN (SoS) | ✅ in registration states; ❌ no federal filing | **the whole FDD, as a PDF** | **~13 repositories** |
| **Canada** | provincial statutes (ON, AB, BC, MB, NB, PEI, SK) | ✅ delivery only | 🔴 nothing — no register | **0** |
| **France** | DIP, art. L330-3 Code de commerce | ✅ delivery only | 🔴 nothing | **0** |
| **Brazil** | COF, Law 13.966/2019 | ✅ delivery only | 🔴 nothing | 1 repo, unlicensed |
| **Spain** | 🔴 franchisor registry **ABOLISHED** Dec 2018 | disclosure survives; registry gone | 🔴 nothing, by repeal | **0** |

🥇🥇🥇 **Read the first and last columns together.** Australia runs the world's only purpose-built, mandatory,
civil-penalty-enforced **public franchise register** — and it has produced **no software whatsoever**. The
United States has **no federal register at all**, and produced the entire visible tier. **The difference is
the payload: Australia publishes fields, America publishes a 200-page PDF.** A register of fields needs no
parser. That is `R49-1`, and it is the pass's central finding (`intel/trends.md` §1).

### Real platforms you can customise, with what they are honestly for

**Franchise operations — populated, commercial, and not about disclosure.**
Franpos, Erply, KORONA POS, Poster and Squadle all automate royalty collection, multi-unit reporting and
field audits. ⚠️ **GetApp's "open source" filter for franchise management is unreliable** — its listings are
mostly commercial SaaS. Treat that filter as evidence of nothing.

**The one customisable open platform that reaches this vertical:**
**Odoo** + the **Cerevantix Franchise Management** app (Odoo 17.0) covers franchisee application intake,
digital contract signing, territory control, **royalty billing computed from linked POS revenue**, KPI
tracking and compliance audits. ⚠️ **Licence of the app itself is not stated on its listing, and Odoo's own
root `LICENSE` is composite (`R49-3`)** — check both before quoting a build.

**Where to put AI on top of a real system, concretely:**

1. **Odoo/ERPNext as the system of record** for the franchise network (franchisees, territories, royalties).
2. **Docling or marker (MIT/Apache-2.0)** to turn each published FDD into structured Items.
3. **A statutory schema**, because the US FDD's **23 Items are prescribed by rule** — the schema is given to
   you by law, which is rare and is the main reusable asset on this plane (`Pattern 217`).
4. **Stop before the conclusion.** Nothing here should output *"this franchise is a good investment"*.

### 🔴 The commodity tier that already sells the answer

`franchisedata.io` (500 US chains, Item 19, POS fingerprints), `franchisedepth` (a **2,485-brand** database
built from FDDs, published as a 25-brand free sample), FRANdata, and a visible 2026 crop of commercial
FDD-reading tools. **The only MIT repository on the US limb is a client for one of these paid APIs.**

🥇 **The vertical lesson for a studio: on this plane you cannot sell the data and you should not sell the
judgement. You sell the pipeline and the schema** — and you sell it to whoever has to *read* the documents
(a lender, a multi-brand franchisee group, a broker), never to the franchisor who has to *write* one, because
writing one is a lawyer's signature and no software substitutes for it.

**Noise series #205.**

## Pass 50 — the systems that already hold a premises record, and the licence traps in putting a compliance reader on top

**Why this section exists.** Pass 50's plane (`intel/trends.md`) is about reading an authority's published
hygiene result for a food premises. In a client engagement that result has to land **somewhere** — and in
retail that somewhere is almost always an existing store/ERP/POS system, not a new app. These are the real,
customisable systems that already hold the premises record, with licences read rather than inferred.

| Platform | Licence | Holds the premises record as | Fit for a compliance-reader layer |
|---|---|---|---|
| **Odoo** (Community) | **LGPL-3.0** | `res.partner` + inventory/POS per location | ✅ Strong: `res.partner` already carries addresses and external IDs, so an authority rating keys cleanly. ⚠️ LGPL — module boundaries matter |
| **ERPNext / Frappe** | **GPL-3.0** | Warehouse / Customer / Supplier doctypes | ✅ Doctype model makes a custom "Inspection Result" trivial. ⛔ Copyleft. 🔴 **Its licence file is `license.txt`, ALL-LOWERCASE** — the specimen that defeated this KB's 24-path probe at pass 52 |
| **Medusa** | **MIT** (core) | Stock locations, sales channels | ✅ **The permissive default.** ~36.5K★ as of 2026-10-01. Node + PostgreSQL only |
| **Saleor** | **BSD-3-Clause** | Warehouses, channels | ✅ Permissive. ⚠️ Heavier to self-host: Python + Redis + a Celery worker. ~23.4K★ |
| **Spree** | **BSD-3-Clause** (core) | Stock locations | ✅ Permissive, Rails |
| **Vendure** | **GPL-3.0** | Channels, stock locations | ⛔ Copyleft — built for complex B2B. ~8.5K★ |
| **Open Mercato** | **MIT** | Custom entities | ⚠️ Newer (~1,964★, v0.10.0). Listed because it is one of the few genuinely **MIT** ERP-shaped options; retail module depth unverified |
| **Dolibarr** | **GPL-3.0** | Third parties, warehouses | ⛔ Copyleft. ⚠️ Its licence was **not stated** in any directory result — read it, do not trust a listing |

🔴 **Vendor-directory licence filters remain evidence of nothing** (`G49-11`, reconfirmed): a search for
"open source retail ERP, MIT or Apache" returned **ERPNext (GPL-3.0)** and **opentaps (GPL-2.0)** as matches,
and left the licence blank for two others. **Every licence in the table above was read or cross-checked; none
was taken from a directory badge.**

### 🥇 The composition that the plane actually supports

**There is no producer-side tool on this plane in any region** (`repos/foundations.md` pass 50). So a retail
client cannot buy or fork a "hygiene compliance module" — the only available shape is:

> **an existing platform's premises record + a thin authority-reader + a normalised result table.**

Concretely, the one fully-permissive chain this pass can certify:

**Medusa (MIT) stock location → `Code4HR/open-health-inspection-scraper` (Apache-2.0) as the reach layer →
`myles/dinesafe-toronto`'s Datasette pattern (MIT) as the query layer.** Every link permissive, every licence
read by bytes. See `compose/patterns.md` pass 50 for the wiring.

⚠️ **And the warning that belongs in a client conversation, not a deck:** 77.9% of this plane's repositories
carry **no licence file at all** (215 of 276 rows read). The three most useful artefacts on it — Chicago's
476★ targeting model (`NOASSERTION`), NYC's GraphQL API (no licence) and the Virginia report parser (no
licence) — **are all unadoptable.** The plane is deep and the adoptable set is roughly 40 rows.

## Pass 51 — licensed trade: the systems that already hold a licence number, and why the vertical layer is the wrong place to put the compliance logic

> On the pass-51 plane the licence is not a document a retailer produces — it is a **field on the store
> record**, and every system below already has somewhere to put it. **The vertical layer is therefore not
> where the work is.** What is missing is the **register reader** (`compose/patterns.md` Pattern 229), and that
> sits beside these platforms, not inside them. Licences below were **read by bytes** and adjudicated by
> `Pattern 226`, not taken from a badge or a listicle.

| Platform | Repo | License (read by bytes) | Where the licence state goes | Licence trap |
|---|---|---|---|---|
| **Apache OFBiz** | [apache/ofbiz-framework](https://github.com/apache/ofbiz-framework) | **Apache-2.0** — 11,906 B, `cbac9a0fde05` | `Facility` / `ProductStore` party records; licence number as a `PartyIdentification` type | ✅ None. Permissive, and the only full ERP+CRM+commerce stack here a studio may fork freely |
| **Odoo** (Community) | [odoo/odoo](https://github.com/odoo/odoo) | 🔴 **LGPL-3.0** — 43,529 B, `abc09dad5f84` | `res.partner` + `stock.warehouse`; licence as a custom field or a dedicated model | 🔴🔴 **Badged `NOASSERTION`; it is LGPL-3.0.** Module linking is fine; **copying LGPL code into a proprietary module is not.** And **Enterprise is a different licence entirely** |
| **CKAN** | [ckan/ckan](https://github.com/ckan/ckan) | 🔴 **AGPL-3.0** — 2,504 B, `843897bdf5db`, NOTICE BUNDLE | Not a retail system — it is the **portal the regulator publishes the register on**, so it is the other end of the pipe | 🔴🔴 **Network copyleft.** Hosting a modified CKAN for a client triggers AGPL §13. The riskiest row in this file |

### 🥇 The finding that should change where a studio puts the effort

The register is machine-readable on the **positive** limb in North America (NY SLA daily API, California ABC
daily bulk export, Texas TABC portal) and **not machine-readable on the adverse limb anywhere** (California
ABC posts finalised revocations as **weekly reports**; FSIS posts enforcement as **quarterly PDF tables**;
Singapore's police publish revocations as **media releases**).

⇒ **A platform customisation that stores a licence number is a one-day job on any of the three rows above.
The thing a client cannot buy is the reader that keeps that field TRUE over time** — and on the adverse limb
that reader does not exist in open source, in any region, under any token (five tokens, five zeros, pass 51
§1). **That asymmetry, not the ERP work, is the engagement.**

### ⚠️ What this file deliberately does not claim

- **No row here is a licensing-compliance product.** There is no open-source liquor-licence management
  platform; `verticals/` had no candidate to add, so none was invented.
- Star counts for the three platform rows were **not re-measured this pass** and are deliberately omitted
  rather than carried forward from an earlier cycle — the licence bytes and hashes above *were* measured today.

## Pass 52 — the systems that already hold the breach-relevant record, and two platform licences the press has WRONG

**Every licence below read by bytes, not from a badge or a blog.** Two widely-repeated claims are false.

| Platform | Repo | Licence — **read by bytes** | What the secondary press says | Verdict |
|---|---|---|---|---|
| **Odoo** (ERP/POS/CRM) | [odoo/odoo](https://github.com/odoo/odoo) | **LGPL** (43,529 B: *"Odoo is published under the GNU LESSER GENERAL PUBLIC LICENSE"*) | "open source ERP", licence unstated | 🔴 **copyleft — constrains linking** |
| **Apache OFBiz** | [apache/ofbiz-framework](https://github.com/apache/ofbiz-framework) | **Apache-2.0** (**11,905 B** — the standard 11,357 **+ 548 B** of appended third-party notices) | Apache-2.0 ✅ | ✅ correct, and the **cleanest** base here |
| **Medusa** | [medusajs/medusa](https://github.com/medusajs/medusa) | **MIT** (1,074 B, *"The MIT License (MIT)"*) | MIT ✅ | ✅ correct |
| **Saleor** | [saleor/saleor](https://github.com/saleor/saleor) | **BSD-3-Clause** (1,561 B) | BSD-3 ✅ | ✅ correct |
| **Spree** | [spree/spree](https://github.com/spree/spree) | **BSD-3-Clause** (1,627 B) | — | ✅ permissive |
| **Sylius** | [sylius/Sylius](https://github.com/sylius/Sylius) | **MIT** (1,068 B) 🔴 **with NO TITLE LINE** | MIT | ✅ MIT, but see `trends.md` §5 |
| **Bagisto** | [bagisto/bagisto](https://github.com/bagisto/bagisto) | **MIT** (1,077 B) | — | ✅ permissive |
| **Vendure** | [vendure-ecommerce/vendure](https://github.com/vendure-ecommerce/vendure) | 🔴 **DUAL: GPLv3 (Community Edition) OR Vendure Commercial Licence** — GPLv3 is the default | "MIT-licensed core" / "GPLv3" (sources conflict) | 🔴 **NOT MIT.** §7 exception in `plugin-exception.txt` lets **plugins** ship under another licence |
| **EspoCRM** | [espocrm/espocrm](https://github.com/espocrm/espocrm) | **AGPL-3.0** (**34,522 B**, at `LICENSE.txt`) | "open source CRM" | 🔴 **AGPL — network copyleft** |
| **Grocy** | [grocy/grocy](https://github.com/grocy/grocy) | **MIT** (1,095 B) | — | ✅ permissive |

🥇 **The adoptable set for a breach-register engagement is narrow and it is not where you would look.** The
register logic must NOT live in the vertical platform: Odoo is LGPL, EspoCRM is AGPL, Vendure defaults to
GPLv3. ⇒ **Put the determination in a separate permissive service and integrate over an API** — which is also
what Vendure's own plugin exception is designed for, and the only reading of that exception that keeps a
studio's own code proprietary.

### Where the breach-relevant record already lives in a retail estate

| System of record | Holds | Why it matters to the clock |
|---|---|---|
| **POS / payment** (Odoo POS, OFBiz order) | card tokens, transaction PII | the historical POS-compromise path; still the first place counsel asks about |
| **Loyalty / CRM** (EspoCRM, platform-native) | identity graph, contact details | 🥇 **the modern retail breach surface — loyalty data is the largest PII store a retailer owns and it is rarely tokenised** |
| **E-commerce accounts** (Saleor, Medusa, Spree) | credentials, addresses, order history | credential-stuffing target; Thales's 2026 retail survey puts **credential theft at 71%** of named risks |
| **Third-party/vendor integrations** | everything, via someone else | Verizon's 2026 retail breach-claim work puts **third-party attacks at 15%**; Thales puts third-party vulnerability concern at **66%** |

⚠️ **None of these systems knows what the notification deadline is, and none of them should.** The clock is a
function of (jurisdiction of the data subject × record count × data categories × discovery date) — not of the
platform. That is `Pattern 230`.

## Pass 53 — verticals: the platforms that can carry a product-authorisation layer, and the register each one would have to read

**The customisable systems a Globant engagement would actually extend**, with the licence read rather than
badged (full metrology in `repos/foundations.md`):

| Platform | Role | Licence — READ | Default ref ⚠️ | Where a register layer attaches |
|---|---|---|---|---|
| **Odoo** — [odoo/odoo](https://github.com/odoo/odoo) | ERP + CRM + POS, the retail reference suite | 🔴 LGPL, 43,529 B | 🔴 **`20.0`**, not `main` | Product master: an organic/feed authorisation field per product × per jurisdiction |
| **ERPNext** — [frappe/erpnext](https://github.com/frappe/erpnext) | Full ERP, strong in distribution | 🔴 GPL, 35,149 B | 🔴 **`develop`** | Item master + a per-state registration renewal calendar |
| **Medusa** — [medusajs/medusa](https://github.com/medusajs/medusa) | Headless commerce built for agents | 🥇 **MIT**, 1,402 B | 🔴 **`develop`** | 🥇 **The best permissive host for a sellability check at cart time** |
| **Bagisto** — [bagisto/bagisto](https://github.com/bagisto/bagisto) | Laravel storefront + multi-vendor | **MIT**, 1,078 B | 🔴 **`2.5`** | Vendor onboarding: require a certificate id before a vendor may list "organic" |
| **Saleor** — [saleor/saleor](https://github.com/saleor/saleor) | Headless GraphQL commerce API | **BSD-3-Clause**, 1,562 B | `main` | Product-type attribute + GraphQL resolver that blocks an unauthorised claim |
| **Apache OFBiz** — [apache/ofbiz-framework](https://github.com/apache/ofbiz-framework) | Complete Apache-2.0 ERP | **Apache-2.0**, 11,906 B | 🔴 **`trunk`** | The only fully permissive complete-ERP base located |
| **ModernWMS** — [fjykTec/ModernWMS](https://github.com/fjykTec/ModernWMS) | Warehouse management | **Apache-2.0**, 11,357 B | `master` | Lot-level hold on stock whose certificate lapsed |
| **Open Food Facts** — [openfoodfacts/openfoodfacts-server](https://github.com/openfoodfacts/openfoodfacts-server) | The open food product commons | 🔴 AGPL, 34,523 B | `main` | Consume via the **Apache-2.0** Dart or MIT Laravel wrappers; do not embed the server |
| **POSNext** — [BrainWise-DEV/POSNext](https://github.com/BrainWise-DEV/POSNext) | Offline-capable POS for ERPNext | 🔴 AGPL (badge) | — | Till-side block on a product whose state registration lapsed |

⚠️ **A secondary-source star count that is wrong by roughly three orders of magnitude.** An aggregator lists
**"Open Mercato"** as an MIT ERP/CRM at **~1,964★, v0.10.0**, and it was the only MIT ERP/CRM candidate the
web search surfaced. 🔴 **`repo:openmercato/openmercato` returns HTTP 422 (does not exist), and the only GitHub
repositories actually named `open-mercato` are [ctomall/open-mercato](https://github.com/ctomall/open-mercato)
(MIT, 0★) and `raclawski/open-mercato` (0★).** The platform may well be real; **the star count is not, and no
aggregator star count is published in this KB again.** Recorded as `G53-6`.

### The authorisation layer itself — what none of these platforms has

🔴 **Not one of the nine systems above models a PRODUCT AUTHORISATION that varies by jurisdiction and expires.**
They model price, stock, tax and category. The duty measured in pass 53 is none of those: it is
*"may this SKU be offered to a buyer in this jurisdiction today, given a certificate or registration held by a
third party on a clock I do not control?"*

That is deliberately outside the platform, and correctly so — the same argument `Pattern 230` makes for breach
deadlines. The register is the regulator's; the clock is per-jurisdiction; the platform should hold only the
**resolved boolean and its expiry**. The recipe is `Pattern 235`.

**What the four regions force on that design, measured this pass:**

| Region | Register | Published as | What the adapter must do |
|---|---|---|---|
| North America (organic) | USDA Organic INTEGRITY | monthly snapshot **+ keyed REST API** | Diff snapshots; ⚠️ **handle the EU/Canada/Japan equivalence EXCLUSION** |
| North America (feed) | 🔴 **none — ~50 state filings** | per-state portals, fees and renewal cliffs | Maintain a **renewal calendar**, not a lookup |
| EMEA | TRACES NT (Reg. (EU) 2018/848 Art. 35) | 🔴 **viewer only, 5-year window, no bulk export** | **Scrape and diff** — the ceiling, not a choice |
| APAC | Japan MAFF JAS lists | 🔴 **split static PDFs** | **PDF extraction with per-row scope parsing** ("Overseas (excluding China)") |
| LATAM | Brazil MAPA **CNPO** | **open-data spreadsheet, no API** | **Resolve the fresher of two federal portals**; one mirror is 4+ years stale |

## Pass 54 — the notified-product attribute set, and the four platforms that can carry it

**The customisable systems that matter on this plane are not compliance systems — there are none — they are
PIM and commerce platforms that can carry a notification attribute set with a jurisdiction and a date.**

| Platform | What it is | Licence | ★ | Fit for a notified-SKU attribute set |
|---|---|---|---|---|
| [unopim/unopim](https://github.com/unopim/unopim) | Open PIM + DAM on Laravel | **MIT** 1,078 B `4bf47dc29d75` @ **`3.x`** | **11,248** | ✅ **Best permissive fit.** Attribute families and per-locale values map onto *(SKU × jurisdiction × notified attribute)* with no core changes |
| [akeneo/pim-community-dev](https://github.com/akeneo/pim-community-dev) | The incumbent enterprise PIM | ⚠️ **NOASSERTION** | 1,054 | ⚠️ Strong product model; **licence unverified by bytes** — resolve before any client commitment |
| [atrocore/atropim](https://github.com/atrocore/atropim) | Modular PIM on AtroCore | **GPL-3.0** ⛔ | 215 | ⚠️ Deployable as a system; **not linkable** into proprietary code |
| [medusajs/medusa](https://github.com/medusajs/medusa) | Headless commerce (Node/TS) | **MIT** @ `develop` | ~36,500 | ✅ Carries the **cart-time** predicate: *may this SKU ship to this address today?* |

**The attribute set itself — the actual deliverable, and it is a schema, not a feature:**

```
notified_product(
  sku, jurisdiction, register_id,        -- ECID (UK e-cig) | submitter ID (EU-CEG) | PMTA order no. (US)
  regulatory_mode,                       -- notification | authorisation | prescription | prohibited
  notified_on, publishable_from,         -- EU-CEG: submission + 6 months BEFORE placing on market
  status,                                -- notified | withdrawn | refused | never_eligible
  evidence_uri
)
sellable(sku, jurisdiction, as_of) -> bool    -- ONE pure call. No I/O. Unit-testable.
```

🔴 **`regulatory_mode` is the field every vendor schema omits, and it is the one that decides the answer.** A
product is not "compliant or not"; **the four regions ask four structurally different questions** (see
`intel/market.md`, this pass). A schema with a `compliant: bool` cannot express *"legal to sell in Great
Britain, needs a prescription in Australia, and is contraband in Brazil."*

🔴 **`status` must include `withdrawn`, and you must keep your own history, because the regulator does not.**
The GB tobacco/herbal ODS list **deletes withdrawn products with no separate withdrawn list**, while the MHRA
e-cigarette portal **does** keep a withdrawn list. 🥇 **Two registers under one statute, opposite retention
behaviour — so "has this SKU ever been notified?" is answerable for e-cigarettes and unanswerable for tobacco
products.** Snapshot-and-diff on ingest, or the question is lost permanently.

### What to actually wire, per region, with the honest ceiling

| Region | Source | Build | Ceiling |
|---|---|---|---|
| **EMEA (UK)** | MHRA e-cigarette portal, **51,339 rows**, no bulk export | Scrape + diff. [syin31437-collab/eu-uk-compliance-mcp](https://github.com/syin31437-collab/eu-uk-compliance-mcp) (**MIT**) is the only prior art — **0★, treat as a reference, not a dependency** | 🔴 Scraping is the ceiling, not a shortcut |
| **EMEA (UK)** | OHID GB + NI **`.ods`, ~82.9 KB** | Read the spreadsheet directly — **no repository needed, and none exists** | 🔴 Withdrawn rows are deleted; keep your own history |
| **EMEA (EU)** | EU-CEG, Art. 5(5) & 20(13) TPD; formats by Implementing Decisions **(EU) 2015/2186** (tobacco) and **(EU) 2015/2183** (e-cigs) | Submission is via the Commission gateway with a **Submitter ID**; [AndreaCossio/euceg-encryption](https://github.com/AndreaCossio/euceg-encryption) covers **AS4 payload crypto only** ⛔ **GPL-3.0** | 🔴 Member States publish separately; **no central public product list** was located |
| **North America** | FDA Searchable Tobacco Products Database | Portal read; the marketing-granted-orders page is **frozen since 2024-03-28** | 🔴 **~45–48 authorised products** — short enough that a spreadsheet beats a build |
| **APAC (AU)** | Schedule 4 / pharmacy channel | **Nothing to read.** The product left retail for the pharmacy | 🔴 A different statute; a retail integration is out of scope |
| **LATAM (BR)** | **RDC 855/2024** | **Nothing to build.** Sale, import, storage, transport and advertising are prohibited | 🔴 **Blocking the SKU is the deliverable** |

⛔ **Do not customise [Albabit/MixMyCloud](https://github.com/Albabit/MixMyCloud)** despite its NOASSERTION
badge and plausible description: its `LICENSE` is **528 B** reading *"Copyright © 2026 MixMyCloud. All rights
reserved."* — **proprietary, in a file named `LICENSE`.**

## Pass 55 — the injury-register layer: what is customisable, and the one platform question that decides it

There is **no vertical platform** for consumer-product injury surveillance — no Odoo, no OpenMRS, no Moodle
equivalent. What exists is a **statistical data product** (NEISS) plus a **report-intake portal**
(SaferProducts.gov) that cannot be self-hosted. The customisation question is therefore not *which platform*,
but *which layer of someone else's data you stand on*.

| Rung | Source | What a studio can actually build | Ceiling |
|---|---|---|---|
| **North America** | **NEISS** — probability sample, goal **100 hospitals**, weights + coding manual + published instability rules | 🥇 **Sit directly on [hadley/neiss](https://github.com/hadley/neiss) (CC0) + [epinotes/injurymatrix](https://github.com/epinotes/injurymatrix) (MIT).** Add narrative mining for the absent brand field | ✅ **The only rung with a real foundation.** ⚠️ Estimates, never counts |
| **North America** | **SaferProducts.gov** Reports of Harm | 🔴 Build from zero. The agency-adjacent repository is **empty**; the only working code is unlicensed | 🔴 Reading cost is low, **reusable supply is nil** |
| **North America** | Unpublished reports | **Nothing to build.** §6(b) notice-and-comment governs this set | ⛔ Out of scope |
| **EMEA** | **EU-IDB** (European Injury Database) — ED injury cases across the EU + EFTA, standardised, active, with an operating manual and a dashboard | 🔴 **`EU-IDB` returns ONE repository on GitHub and it is a Comcast `idbroker` login URL. Zero on-plane.** `"injury database"` returns 17 and the top six are **sports injuries** (MLB, NBA, NFL) and **cetaceans** | 🔴 **Maintained, documented, and with an open tier of exactly nothing** |
| **APAC / LATAM** | — | **Not located.** No regional consumer-product injury surveillance register with public micro-data was found | 🔴 Declared gap, not coverage |

### 🥇🥇 The EMEA control is the strongest evidence in the pass, and it REFUTES my own prediction

I predicted EU-IDB would be **published worse** than NEISS — discontinued, frozen or aggregate-only. **It is
not.** It is active, standardised across the EU and EFTA, has an operating manual, feeds a published dashboard,
and supports current research (occupational-injury analyses over 2018–2022). ⚠️ **Its own network states it
"cannot ensure systematic, comprehensive injury surveillance in all countries or at EU level" — a coverage
limitation, not a closure.**

🥇 **And its open tier is ZERO — altitude 0, thickness 0, weight 0★ — against NEISS's 3 · 14 · ~77★.** Two
registers of the same subject matter, both maintained, both documented, both institutionally alive, and one has
fourteen readers while the other has none.

📌 **The difference is not publication. It is DOWNLOADABLE MICRO-DATA.** NEISS ships annual case-level files
anyone can fetch; EU-IDB's case-level data reaches researchers through access arrangements. **`R55-1` survives
the control: the tier forms on a projectable instrument you can download, and neither publicity, nor
documentation, nor institutional health substitutes for that.** 🔴 **A client who asks "does Europe have this
data?" should be told yes — and that budgeting a European build as if the US tooling transfers is wrong by the
entire tier.**

---

## Pass 56 — the customisable systems on the adverse-event plane, and the one that is a real platform

**Measured 2026-12-16.** The brief for this file is *real systems that can be customised with AI on top* —
the Odoo / OpenMRS / Moodle class. **On this plane exactly one artefact qualifies, and the honest finding is
that the other ten are pipelines and papers, not platforms.**

| System | Repo | Licence — bytes | ★ | Platform? | Customisation surface |
|---|---|---|---|---|---|
| **FAERS DB Stats** | [ltscomputingllc/faersdbstats](https://github.com/ltscomputingllc/faersdbstats) | **Apache-2.0** (11,358 B · `c6596eb7be85`) | 54 | ✅ **yes** | A schema, a loader and a statistics engine over PostgreSQL. **The only thing here a studio can fork, extend and ship**: add the CAERS file layout beside the FAERS one and the signal maths is unchanged |
| **faers (R package)** | [WangLabCSU/faers](https://github.com/WangLabCSU/faers) | **MIT** via `DESCRIPTION` (43 B stub `LICENSE`) | 57 | ⚠️ library | An R API, not a system. Extend by writing R, not by configuring |
| **Open Targets FAERS ETL** | [opentargets-archive/platform-etl-openfda-faers](https://github.com/opentargets-archive/platform-etl-openfda-faers) | **Apache-2.0** | 11 | ⚠️ archived | Reference architecture for the pipeline tier. **Archived — read, do not depend** |
| **FAERS Shiny review app** | [stomioka/FAERS](https://github.com/stomioka/FAERS) | **GPL-3.0** | 7 | ⚠️ app | A reviewer UI in R/Shiny. 🔴 **GPL-3.0: a derivative ships as GPL-3.0. Fine for internal use, a decision for a product** |
| **EMADB-Autopilot** | [CTCycle/EMADB-Autopilot](https://github.com/CTCycle/EMADB-Autopilot) | **MIT** (1,070 B · `8c427dc93224`) | 6 | ⚠️ collector | The EMEA collector. A platform would not need to drive a browser |

🔴 **Declared negative result, stated rather than padded.** There is **no** Odoo-class, configurable,
multi-tenant product-safety platform in open source — not on this plane, not at any licence, not in any
region. **Five rows above are everything that exists, and only one of them is a system.** 📌 **The neighbouring
planes this KB has already measured do have such platforms (`verticals/solutions.md` above: Open Food Network,
openfoodfacts-server, grocy). Product-harm surveillance has none, and the reason is visible in the licence
column: the people who build on these registers are pharmacovigilance researchers publishing reproducibility
repositories, not vendors building products.**

📌 **Which is the opportunity, stated plainly: `faersdbstats` is Apache-2.0, has the schema and the signal
maths, and has not been pushed since June 2024. The CAERS quarterly files have the same shape as the FAERS
ones. A studio that adds the retail register to that engine owns the only deployable product-harm platform in
open source, and the legal work is bounded and known — the MedDRA terminology licence documented in
`neksa/openfda-faers`.**

---

## Pass 57 (2026-12-17) — the platforms a pharmacy-serialisation layer bolts onto

🔴 **The honest headline first: there is no open-source pharmacy dispensing system on this plane with a
permissive licence, traction and maintenance.** The census found inventory systems, government-platform
adapters and parsers — **no Odoo-of-the-pharmacy**. What follows is what genuinely exists, and the gap is
stated rather than padded.

| Platform | Repo / project | Licence (verified) | Region placed by | What it is, and what it is not |
|---|---|---|---|---|
| **Axis** | [buildonaxis/axis](https://github.com/buildonaxis/axis) | **MIT** (1,061 B · `fe2a9817987f`) | Global | A *framework* for traceability software, on npm with 182 tests — the closest thing to a platform here. **Not** a dispensing system: no patient, no prescription, no reimbursement |
| **DscsaBridge** | [WorldsGreatestDetective/DscsaBridge](https://github.com/WorldsGreatestDetective/DscsaBridge) | **MIT** (1,063 B · `fe2a9817987f`) | North America (X12 + DSCSA by subject) | A receiving system with a SQLite inventory, quarantine and duplicate-serial detection. 🔴 **Its own README says: "a demonstration project, not certified DSCSA compliance software."** Quote that sentence to the client before the pilot, not after |
| **码上放心 XML tool** | [calpeng132/codesafe-xml-tool](https://github.com/calpeng132/codesafe-xml-tool) | **MIT** (1,087 B · `fe2a9817987f`) | APAC (CN platform by subject; disclaimer names NMPA and Alibaba Health) | A desktop fallback client for a **government-mandated platform**. 📌 **Its existence is the finding: somebody wrote, licensed and maintains a manual substitute for the official scanner workflow, and documented byte-level output fidelity to do it** |
| **SiHealth** | [Naliat/SiHealth](https://github.com/Naliat/SiHealth) | 🔴 **No licence file** | LATAM (pt-BR) | Medicine stock and dispensing management. Real software, **unadoptable as published** |
| **isss-trazabilidad** | [wilfredo409/isss-trazabilidad](https://github.com/wilfredo409/isss-trazabilidad) | 🔴 **No licence file** | **LATAM — El Salvador** | 📌 **Placed by a REGULATORY-INSTITUTION name, not by language: `ISSS` is the Instituto Salvadoreño del Seguro Social.** This is the healthcare-pass-44 `ILPI` attribution route replicating in a second industry — **an institution's legal name identifies a jurisdiction; a Spanish README does not** |
| **gtmApp** | [sbalazote/gtmApp](https://github.com/sbalazote/gtmApp) | 🔴 **No licence file** | LATAM (Argentina, ANMAT-era trazabilidad) | The oldest artefact on the plane (last push 2018-02-05). Evidence that LATAM built this once and stopped |

### What was searched and NOT found — an informed gap, written down

Probed on GitHub 2026-12-17 and returning **zero** usable platforms: `SNCM medicamento` → **0 repositories**
(Brazil's national drug-control system has no open-source presence of any kind); `DAVA drug authentication` →
**0**. Probed and returning only unlicensed stock-keeping software: `rastreabilidade medicamento` (pt),
`trazabilidad medicamentos` (es). 🔴 **No open-source European Medicines Verification System client was found in
any probe** — the EMEA side of this plane is parsers, not platforms, and `EMVS` as a bare token returns 780
repositories that are overwhelmingly unrelated.

📌 **For a pharmacy engagement the vertical platform is therefore NOT open source — it is the incumbent dispensing
system (McKesson/EnterpriseRx, PioneerRx, Cegedim, CGM, or a national platform) and the open-source contribution
is the VALIDATION AND RECONCILIATION LAYER BESIDE IT.** That is a different pitch from Odoo-plus-agents, and
pretending otherwise would waste the first two weeks of an engagement.

**Noise series #215.**

---

## Pass 58 (2026-12-17) — the customisable platform layer, re-graded by LICENCE FAMILY rather than by popularity

**Noise series #296.** The question this section exists to answer is *"which real system can a studio put AI on
top of, for this client, without a licensing problem?"* **Pass 58 re-grades the retail platform shelf by what the
licence FILE says, because five of the nine gates this pass carried an API value that meant nothing.**

| Platform | Repo | Licence (verified how) | ★ | Can a studio ship a CLOSED module on top? |
|---|---|---|---|---|
| **Medusa** | https://github.com/medusajs/medusa | **MIT — bytes, canonical 1,020 B** | 37,742 | ✅ **Yes, unconditionally.** API said `NOASSERTION`; the bytes say plain MIT. **The recommended default for agentic retail work.** |
| **Bagisto** | https://github.com/bagisto/bagisto | **MIT — bytes, 1,020 B** | 28,562 | ✅ Yes. Laravel; multi-vendor marketplace built in |
| **Sylius** | https://github.com/Sylius/Sylius | **MIT — bytes, 1,020 B** | 8,583 | ✅ Yes. Headless Symfony |
| **Shopware 6** | https://github.com/shopware/shopware | **MIT — bytes, 1,020 B** | 3,490 | ✅ Yes |
| **Saleor** | https://github.com/saleor/saleor | BSD-3-Clause — API only | 23,672 | ✅ Yes (permissive family), **bytes not read this pass** |
| **Odoo** | https://github.com/odoo/odoo | **LGPL-3.0 — bytes (43,529 B)** | 56,544 | ⚠️ **Only across a LINKING boundary.** The full ERP/CRM/POS suite, and the linking exception is the whole reason a commercial module is possible at all |
| **ERPNext** | https://github.com/frappe/erpnext | GPL-3.0 — API | 42,235 | ❌ **No.** Plain GPL, **no linking exception** — the contrast with Odoo is the single most load-bearing distinction on this shelf |
| **Vendure** | https://github.com/vendurehq/vendure | **GPLv3 OR commercial — bytes (1,861 B)** | 8,655 | ❌ Not on the default licence. Open-core; closed work needs a signed Vendure Commercial Licence |
| **nopCommerce** | https://github.com/nopSolutions/nopCommerce | **NPL v4.0 = AGPL-3.0 + badge rider — bytes (2,285 B)** | 10,194 | ❌ Network copyleft, **plus a "powered by nopCommerce" line required on every page** — a visible UI obligation |
| **PrestaShop** | https://github.com/PrestaShop/PrestaShop | **OSL-3.0 (core) / AFL-3.0 (modules) — bytes: a 383-byte POINTER** | 9,283 | ⚠️ **Depends which subtree.** Modules are AFL-3.0 (permissive); the core is OSL-3.0 (copyleft). **One repo, two answers** |

🥇 **The shelf splits cleanly into three tiers, and the tiers are NOT the popularity order.** Permissive and
shippable: **Medusa, Bagisto, Sylius, Shopware, Saleor**. Conditional on architecture: **Odoo** (link, don't
derive) and **PrestaShop** (module, not core). Off the table for closed work: **ERPNext, Vendure, nopCommerce**.
📌 **The two largest projects on the shelf sit in different tiers — Odoo (56.5k★) is conditional and ERPNext
(42.2k★) is excluded — so "pick the biggest" is not a strategy here, it is a coin flip on the client's
commercial model.**

🔴 **What this shelf does NOT contain: a price-gouging or emergency-pricing module.** None of the ten platforms
ships one, and the plane's own seven repositories are all unlicensed and 0★. **A compliance-pricing capability on
any of these platforms is NEW BUILD, not customisation** — which, on a permissive base like Medusa, is the
cheaper of the two situations, because there is nothing to disentangle.

## Pass 59 (2026-12-17) — the pledge plane: the web says the module does not exist, and the code host has it

**Question asked:** is there a pawnshop / pledge-lending module for a real open vertical platform (Odoo, ERPNext,
Dolibarr, OFBiz) that a studio could customise?

**Two instruments were pointed at that question and they disagreed.**

| Instrument | Query | Answer |
|---|---|---|
| Web search | `open source platform retail ERP CRM pawnshop module Odoo ERPNext MIT Apache` | 🔴 **"The search didn't find any pawnshop module for Odoo or ERPNext."** Returned vendor comparison pages and generic ERP roundups |
| Code host census | `pawnshop in:name` (686 repos) | ✅ **[gpRabie/pawnshop_management](https://github.com/gpRabie/pawnshop_management)** — *"Pawnshop App for GP ERPNext"*, 2★, 741 KB, verified PRESENT |

🥇 **For a plane this small, the SEARCH ENGINE is the wrong instrument and the CODE HOST is the right one.** A
2★ module is below every blog's inclusion threshold and above zero, which is the only threshold a studio cares
about. 📌 **Generalised: any vertical whose whole population is under ~300★ is invisible to web search by
construction, because nothing about it is ever written up. Census the host directly or record a false zero.**

🔴 **But the module cannot be forked.** Its licence file is **12 bytes** (`License: MIT`, no grant — see
`repos/foundations.md` pass 59 §1). **Treat as unlicensed. The usable move is to re-implement it as a Frappe app
against ERPNext itself (GPL-3.0), which is a known quantity, rather than to inherit a two-star module whose
owner never executed a grant.**

**Platform licences, re-stated from source rather than inherited:** ERPNext is **GPL-3.0** (confirmed in this
pass's search results: *"ERPNext is fully open-source under the GPL v3 license"*). Odoo Community is **LGPL-3.0**
— this KB measured that directly at pass 17 against `serial_scale_driver.py` and is not re-asserting it from a
blog. ⚠️ **The search results did not state Odoo's licence at all**, which is why the pass-17 byte reading stands
as the citation and the 2026 roundups do not.

**The customisable stack for a pledge lender, as it actually exists:**

| Layer | What exists | Licence | Verdict |
|---|---|---|---|
| ERP / ledger | **ERPNext** (`frappe/erpnext`) | GPL-3.0 | ✅ Production-grade. Extend as a Frappe app |
| Pledge module | `gpRabie/pawnshop_management` | **12-byte non-grant** | 🔴 Reference only — re-implement |
| Storefront / counter | **LEV-Pawn-Shop** (web + iOS) | Apache-2.0 | ✅ Only permissive real-world counter app on the plane |
| Statutory reporting | **nothing, in any region** | — | 🔴 Build. This is the engagement |
| Customer agent | NVIDIA `Retail-Agentic-Commerce` / `upsidelab/enthusiast` | Apache-2.0 / MIT | ✅ Off-plane but reusable |

## Pass 60 (2026-12-18) — mystery shopping: the one layer in retail where the vertical platform genuinely does not exist, and the substitute is a humanitarian tool

**Noise series #216.** Every licence below was **read from bytes on the measured `default_branch`**, never taken
from `license.spdx_id` — which this pass caught returning **two different answers for one byte-identical file**
(`repos/trending.md`, pass 60).

### The honest answer first: Tier C is empty, and it was measured

This file's job is to name the Odoo / OpenMRS / Moodle of a plane. **For mystery shopping there is none, in any
region, in any language.** Measured:

- **Eleven label/practitioner/body probes → true zero** in this KB before any search; `MSPA` → 0.
- **261 on-plane GitHub repositories**, star leader **2★**, **~8–11 % licensed**, no project with a release
  cadence, no project with more than one maintainer evident.
- 🔴 **`60-P13` ✅ HIT: MSPA — the Mystery Shopping Providers Association, the plane's own trade body — publishes
  no open repository.** This is the **FOURTH CONSECUTIVE INDUSTRY** in which the plane's standards body ships
  zero open code (media 124: ESTA/IATSE; media 123: marine; healthcare c44: IDDSI/ASHA/ESSD). **At four for four
  across three industries this has stopped being a finding and is a structural property of service-sector trade
  bodies: they publish PDFs and codes of practice, never code.**
- The commercial layer is proprietary SaaS and is not open in any sense: the market is **~USD 2.3–3.0 bn (2026,
  estimates CONFLICT across four research firms and are NOT averaged here — see `intel/market.md`)**.

### What to customise instead — the substitute stack, and why it fits

🥇 **The substitute is a humanitarian / public-health field-data platform, and the fit is structural rather than
lucky.** Mystery shopping is: *dispatch a human to a place, have them complete a dated, versioned questionnaire
offline, attach photographic evidence, and sync later.* **That is the exact specification of ODK**, built for
census and epidemiological fieldwork.

| Platform | Repo | License (READ) | Stars | Customisable for this plane? |
|---|---|---|---|---|
| **ODK (Collect + Central)** | [getodk/collect](https://github.com/getodk/collect) · [getodk/central](https://github.com/getodk/central) | ✅ **Apache-2.0** — 10,494 B, `Grant of Copyright License` present, **identical bytes in both repos** | 809 + 233 | 🥇 **YES — the recommended base.** Offline Android capture, photo/GPS/signature, **server-side form VERSIONING**, OData out. Permissive, so a client can ship it closed |
| **SurveyJS** | [surveyjs/survey-library](https://github.com/surveyjs/survey-library) | ✅ **MIT** — 1,102 B raw → **1020 B / `fe2a9817987f`** | 4,951 | 🥇 **YES — for the questionnaire itself.** Forms are JSON with conditional logic and scoring, so the *instrument* is data and can be diffed, versioned and attached to a score |
| **KoboToolbox** | [kobotoolbox/kpi](https://github.com/kobotoolbox/kpi) | ⚠️ **AGPL-3.0**, benign (no carve-out) | 191 | Yes functionally; **AGPL is live over a network.** Use only if the client accepts it |
| **LimeSurvey** | [LimeSurvey/LimeSurvey](https://github.com/LimeSurvey/LimeSurvey) | ⚠️ **GPL**, benign (title line prepended → API said `NOASSERTION`) | 3,821 | Mature survey engine, copyleft. **Not for white-label** |
| **Formbricks** | [formbricks/formbricks](https://github.com/formbricks/formbricks) | 🔴 **AGPL-3.0 + `apps/web/modules/ee` carve-out** | 13,406 | ⚠️ Biggest star count, **most constrained licence, and the weakest fit** (web surveys, not field visits) |
| **ERPNext** (programme admin) | [frappe/erpnext](https://github.com/frappe/erpnext) | 🔴 **GPL-3.0** | 42,244 | Only if the client already runs Frappe — shopper payment, scheduling, client billing. Pass 59 found this ecosystem puts its licence at `license.txt`, so **probe the Frappe convention, not the canonical names** |

🔴 **The trap on this layer, stated plainly: the star ranking and the licence ranking are INVERTED, and so is the
fit ranking.** `formbricks` (13,406★) is the most constrained *and* the worst-fitting; `getodk/*` (1,042★
combined) is the most permissive *and* the best-fitting. 🥇 **This is the rare retail plane where you do not have
to choose between the popular option and the shippable one — but you do have to ignore the star count to see it.**

### What a studio must build, because nobody has

| Capability | Open option | Licence | Verdict |
|---|---|---|---|
| Offline visit capture | ODK Collect | Apache-2.0 | ✅ Adopt |
| Versioned questionnaire + scoring | SurveyJS, **or port `nixxa/SecretShopper`'s dated-template convention** | MIT / MIT | ✅ Adopt |
| Tamper-evident evidence pack | `mhsu2112/reg-mystery-shopper` (⚠️ grant by pointer), `nexorin9/infection-audit-image-review` (MIT) | Apache-by-pointer / MIT | ⚠️ Borrow the mechanism, re-implement the plumbing |
| **Shopper marketplace: dispatch, claim, geofence, pay** | **nothing, in any region** | — | 🔴 **Build. This is the engagement** |
| **Shopper fraud detection (the falsified visit)** | **nothing, anywhere** | — | 🔴 **Build — and see `intel/trends.md` pass 60: it is the plane's defining risk and has no open code** |
| **Worker-classification-safe engagement model** | **nothing — it is a legal artefact, not a repo** | — | 🔴 **The binding constraint in NA. See `intel/market.md`** |

## Pass 61 (2026-12-19) — site selection: the real platforms, and the one tier that has no open equivalent

### The customisable stack — real systems a studio can put AI on top of

| Platform | Licence (BYTES) | ★ | What it replaces | How AI goes on top |
|---|---|---|---|---|
| [QGIS](https://github.com/qgis/QGIS) | 🔴 GPL-2.0 | 15,022 | **ArcGIS Pro / Business Analyst** | Python plugin that calls an agent to rank candidate sites; the two abandoned Huff plugins (2017, 2018) prove the slot exists and nobody filled it |
| [PostGIS](https://github.com/postgis/postgis) + [pgRouting](https://github.com/pgRouting/pgrouting) | 🔴 GPL-2.0 (branch `develop`) | 2,285 / 1,450 | Esri geodatabase | Trade-area polygons and drive-time matrices computed **in the database**, next to the sales data |
| [Valhalla](https://github.com/valhalla/valhalla) | ✅ **MIT** (via `COPYING`) | 6,579 | Esri Network Analyst, Mapbox Isochrone API | **The isochrone tier.** Self-host once, every trade area afterwards is free |
| [Nominatim](https://github.com/osm-search/Nominatim) | 🔴 GPL-3.0 | 4,596 | Google Geocoding API | Geocode the client's own store and competitor files without sending addresses to a third party |
| [H3](https://github.com/uber/h3) | ✅ Apache-2.0 | 6,810 | proprietary grid systems | The join key. Demographics, footfall, sales and competitors all land on one hex index |
| [Apache Sedona](https://github.com/apache/sedona) | ✅ Apache-2.0 | 2,440 | Esri GeoAnalytics Server | National-scale candidate screening on Spark |
| [kepler.gl](https://github.com/keplergl/kepler.gl) | ✅ MIT | 12,156 | Tableau / ArcGIS dashboards | The map the client's property committee actually looks at |
| [OSMnx](https://github.com/gboeing/osmnx) | ✅ MIT | 5,942 | — | Street networks, centrality, walkability straight from OSM |
| [OpenTripPlanner](https://github.com/opentripplanner/OpenTripPlanner) | 🔴 LGPL-3.0 (branch `dev-2.x`) | 2,805 | Remix / Citilabs | **Transit** accessibility — the right tool outside car-first markets |
| [Odoo](https://github.com/odoo/odoo) | 🔴 LGPL-3.0 (branch `20.0`) | 56,570 | SAP / Oracle Retail | The ERP holding the sales history a site model must be trained against |
| [Open Mercato](https://openalternative.co/open-mercato) | MIT ⚠️ **reported only** | — | commerce ERP | Younger MIT alternative where LGPL is unacceptable. 🔴 **URL NOT VERIFIED — `openalternative.co` refused at the proxy (403). Licence and maturity are reported, never measured** |
| [Apache OFBiz](https://ofbiz.apache.org/) | Apache-2.0 ⚠️ **reported only** | — | ERP/CRM/e-commerce | The permissive ERP floor when Odoo's LGPL blocks an on-prem deal. 🔴 **URL NOT VERIFIED — `ofbiz.apache.org` refused at the proxy (403)** |

### 🔴 WHAT NOBODY HAS BUILT — and this is the engagement

| Capability | Open source | Verdict |
|---|---|---|
| **Isochrone → Huff → ranked candidate list, as one pipeline** | **nothing.** The engines are 6,579★; the Huff code is 9★ and five years stale; nothing joins them | 🔴 **BUILD. This is the gap the whole pass measured** |
| **Cannibalisation model** (new store vs. your OWN existing stores) | **nothing, in any region.** `cannibalization` returns no on-plane repo | 🔴 **Build — and it is the question a chain actually asks** |
| **France CDAC authorisation dossier** | **nothing** | 🔴 Build. See `intel/market.md` — it is a legal deliverable with a 1,000 m² trigger |
| **Japan 8-month living-environment filing** | **nothing** | 🔴 Build. Traffic, noise and waste projections, filed 8 months before opening |
| **LATAM `uso de suelo` / zoning pre-check** | **nothing** | 🔴 **Build. The binding constraint in Mexico and Brazil is a land-use certificate, not a model** |
| **ODbL-safe derived-database boundary** | **nothing — it is a legal artefact, not a repo** | 🔴 The constraint on every deliverable built from OSM. See `intel/trends.md` |
| **Retail-specific agent on the plane with a grant** | **three of six** (`dungnotnull`, `Harshith69`, `ammy194`), all ≤ 4★ | ⚠️ Adopt, do not expect |

⚠️ **Verification note, stated because the standing obligation names `curl`:** **37 of 37 GitHub slugs in this
pass were re-verified LIVE immediately before the commit, 0 dead** — using the repaired `search/repositories`
gate, because `curl -sI https://github.com/...` is refused at this session's proxy (403). **The two non-GitHub
rows above could NOT be verified at all** and are marked as reported.

📌 **The substitute stack is complete and permissive at the library tier. What is missing is not a component —
it is the WIRING, plus three jurisdiction-specific legal deliverables that no repository anywhere encodes.**

## Pass 62 (2026-12-19) — the platforms that can carry a cash-acceptance rule, and the one parameter none of them models

**Plane:** cash acceptance. A vertical solution here is a commerce/ERP/POS platform that can be **customised** to
express a statutory cash rule. All licences read from the bytes on the measured `default_branch`.

### The customisable platforms, ranked by what a client engagement can actually do with them

| Platform | Licence (bytes) | Branch | What it is | Cash-acceptance fit |
|---|---|---|---|---|
| [`odoo/odoo`](https://github.com/odoo/odoo) | **LGPL**, 43,529 B | `20.0` | The reference customisable ERP + POS, the Odoo of the spec | ⚠️ **The only platform measured that already ships a cash-rounding concept** (cash rounding for currencies whose smallest coin is withdrawn). Weak copyleft: build **modules**, do not fork the core. |
| [`Sylius/Sylius`](https://github.com/Sylius/Sylius) | **MIT**, canonical `fe2a9817987f`/1020 | `2.3` | Headless commerce on Symfony / API Platform | ✅ **Best permissive base.** Payment-method abstraction is first-class; a cash method with a ceiling is a plugin. |
| [`spree/spree`](https://github.com/spree/spree) | **BSD-3-Clause**, 1,628 B | `main` | DTC, B2B, marketplace, omnichannel; 15,897★ | ✅ Permissive, actively pushed the day of this pass |
| [`medusajs/medusa`](https://github.com/medusajs/medusa) | **MIT**, 1,402 B | `develop` | Headless commerce, TypeScript | ✅ Permissive |
| [`opensourcepos/opensourcepos`](https://github.com/opensourcepos/opensourcepos) | **MIT + mandatory visible footer**, 2,537 B | `master` | 4,557★; the best-known open-source POS by name | 🔴 **Excluded from any white-labelled delivery** — footer with version, hash and project URL must be visible on **every page** and cannot be modified |
| [`frappe/erpnext`](https://github.com/frappe/erpnext) | **no licence file at six names** | `develop` | 42,269★ ERP | 🔴 **Excluded** — API asserts GPL-3.0; the measured branch carries no grant |
| [`vendurehq/vendure`](https://github.com/vendurehq/vendure) | **dual GPLv3 / Vendure Commercial Licence**, 1,861 B | `master` | 8,662★ headless commerce | 🔴 **Excluded** unless the commercial licence is bought; the default is GPLv3 |
| [`ucraft-com/POS-Awesome`](https://github.com/ucraft-com/POS-Awesome) | **no licence file at six names** | `develop` | POS for ERPNext | 🔴 Excluded; dormant since 2024-08-12 |

### 🥇🥇 THE PARAMETER GAP, AND IT IS THE WHOLE ENGAGEMENT

A statutory cash-acceptance duty is **not a boolean**. Measured across four regions this pass, every real mandate
is a conjunction of **four to five parameters**:

| Parameter | Real statutory values measured this pass |
|---|---|
| **Monetary ceiling** | USD 20 per note (New York) · AUD 500 (Australia) · **SEK 5,920** (Sweden, = 1/10 of the price base amount, so it **re-indexes annually**) · NOK 20,000 (Norway) |
| **Coin/denomination limit** | **≤ 25 coins** (Sweden) · no notes larger than USD 20 (New York) |
| **Hours** | **07:00–21:00** (Australia) |
| **Product class** | groceries + fuel (Australia) · groceries + pharmacies (Sweden) · "essential consumer goods": food, beverages, personal hygiene, medicine, medical supplies, fuel (Maryland) |
| **Channel / till type** | **staffed checkouts only** (Sweden) · in-person only, telephone and internet orders exempt (New York) |

🔴 **No platform measured models more than one of these, and most model none.** Odoo has cash rounding; nothing
has a cash **ceiling**, nothing has a **coin count**, nothing has **hours**, nothing has a **product-class**
predicate on a payment method, and nothing re-indexes a ceiling annually. 📌 **A single `accepts_cash: true` flag
— which is what every one of these platforms effectively offers — is WRONG in every jurisdiction that has a
mandate, because the mandate is bounded and the flag is not.**

🔑 **The Swedish 25-coin rule is the sharpest instance and the best demonstration piece:** it is a constraint on
the **physical composition** of a tender, not on its value, and it cannot be expressed in any payment-method
abstraction measured here. It needs the drawer and the arithmetic layer together —
[`haol-05/moonmoney`](https://github.com/haol-05/moonmoney)'s ISO 4217 minor-unit allocation plus a denomination
count — which is precisely why `compose/patterns.md` pass 62 wires those two to a platform rather than to a POS.

### ⚠️ Gaps declared, not filled

- **No open-source fiscal/cash-register platform was found at all** (`cash register fiscal open source` = **0**),
  which matters because several EMEA and LATAM jurisdictions regulate the register itself, not only the payment.
- **No platform ships a jurisdiction rules table for payments.** The nearest analogue in this KB is the
  tax-rate / place-of-supply plane (pass 39), where such tables do exist — so the pattern is proven, just not
  applied to tender.
- `ofbiz.apache.org` and vendor platform sites were **not re-checked this pass**; the platform tier here is
  GitHub-measured only.

## Pass 63 (2026-12-23) — the platforms that could carry a trading-hours rule, and the parameter not one of them models

**Noise series #219.** Every repository below verified **LIVE this pass** by `git ls-remote`; licences carried
from the byte-level reads of passes 57–62 are marked as such rather than re-asserted as new measurements.

### The platform tier — all nine verified live, 2026-12-23

| Platform | Repo | Licence | Layer it occupies for this plane |
|---|---|---|---|
| **Odoo** | [`odoo/odoo`](https://github.com/odoo/odoo) | LGPL-3.0 (community edition) | ERP + POS + e-commerce. The widest surface; the copyleft is on the **server**, which is the reason the agent layer sits beside it, not inside it. |
| **ERPNext** | [`frappe/erpnext`](https://github.com/frappe/erpnext) | GPL-3.0 (🔴 **pass 62 measured NO licence file at six probed names**) | ERP + retail. Large, active, and its licence is declared outside a licence file — the same defect class this pass measured four more times. |
| **Apache OFBiz** | [`apache/ofbiz-framework`](https://github.com/apache/ofbiz-framework) | **Apache-2.0** | 🥇 **The only full ERP/CRM/e-commerce suite on the plane under a permissive licence.** The default answer when a deliverable must be white-labelled. |
| **Saleor** | [`saleor/saleor`](https://github.com/saleor/saleor) | **BSD-3-Clause** | Headless commerce API. Permissive; a natural host for a rules service. |
| **Spree** | [`spree/spree`](https://github.com/spree/spree) | **BSD-3-Clause** | Rails commerce. Permissive. |
| **Medusa** | [`medusajs/medusa`](https://github.com/medusajs/medusa) | **MIT** | Headless commerce, TypeScript — the same runtime as `opening_hours.js`, which matters for the licence trap below. |
| **Sylius** | [`Sylius/Sylius`](https://github.com/Sylius/Sylius) | **MIT** (pass 62: canonical, **no title line**) | Symfony commerce; PHP, so `spatie/opening-hours` drops straight in. |
| **openSourcePOS** | [`opensourcepos/opensourcepos`](https://github.com/opensourcepos/opensourcepos) | 🔴 **MIT + appended footer clause (pass 62)** — **cannot be white-labelled** | The largest open POS on GitHub, and still the one you cannot rebrand. |
| **Open Mercato** | [`open-mercato/open-mercato`](https://github.com/open-mercato/open-mercato) | **MIT**, canonical `fe2a9817987f`/1020 | **NEW this pass.** Self-hosted "AI-native CRM/ERP foundation" — young and unproven, but permissive and purpose-built for an agent layer. |

### 🔴 The parameter none of them models, stated precisely

Every platform above can store **when a store says it is open**. Not one models **when a store is permitted to
be open**. The two differ on exactly the cases that carry the penalty:

1. **A date that moves annually** — Poland's eight trading Sundays, re-set each year by statute.
2. **A rule keyed to STORE CLASS, not store** — Germany's draft would let a *bakery* open 8 h on a Sunday and a
   *library* 6 h, while the shop next door stays shut. The discriminator is the trade, not the premises.
3. **A rule keyed to FLOOR AREA** — the UK's Sunday Trading Act 1994 binds large stores and exempts small ones;
   Japan's Location Act attaches its notification duty to *large-scale* stores specifically.
4. **A clock written into the statute** — Western Australia's metropolitan Sunday rules run to a statutory
   opening time, and the reform bill before the WA parliament moves that time from 11:00 to 08:00 while leaving
   the 17:00 close alone. **A platform with an `is_open` boolean cannot represent a pending amendment to one end
   of a range.**

📌 **Pass 62 recorded the identical shape on cash acceptance: "no platform ships a jurisdiction rules table for
payments."** This pass measures it again on hours, which makes it **the second plane in a row where the platform
tier models the MERCHANT'S INTENT and the law constrains the MERCHANT'S PERMISSION.** The tax-rate /
place-of-supply plane (pass 39) remains the only plane in this KB where such tables actually exist — so **the
pattern is proven and still unapplied, now against two planes instead of one.**

### 🔴 The licence trap this plane adds to the platform choice, which is new

`opening_hours.js` is **LGPL-3.0-only** and it is a **JavaScript/TypeScript** package. The permissive platforms
most likely to be chosen for an agent build — **Medusa (MIT)** and **Saleor (BSD-3-Clause, Python core with a
TS storefront)** — are exactly the runtimes where an `npm install` of the plane's reference parser is the
obvious first move, and where the LGPL obligation attaches **with no licence file anywhere in the dependency
tree to trigger a scanner.**

⇒ **The platform decision and the parser decision are coupled on this plane, and they are usually made by
different people a week apart.** On the JVM, `simonpoole/OpeningHoursParser` gives the same grammar under MIT and
the problem disappears. **That is the single most actionable sentence in this section.**

### Gaps declared, so silence is not mistaken for coverage

- **`odoo.com`, `erpnext.com`, `ofbiz.apache.org` and every vendor platform site were NOT re-checked this pass**
  — the platform tier here is GitHub-measured only. Licences marked *(pass 62)* are carried, not re-read.
- **No platform's trading-hours handling was read in its SOURCE.** The claim above is that none *ships a
  jurisdiction rules table*, measured from documentation and repository search; it is **not** a claim that no
  module anywhere implements one. Two targeted searches for an Odoo opening-hours module returned **0**.
- **The Odoo and ERPNext licences were not re-read from bytes this pass** and are carried from earlier passes.

---

## Pass 64 (2026-12-23) — the platforms that can carry an age gate, and the one that finally does

**Re-census of the plane pass 13 covered on 2026-12-01**, when it concluded *"age-restricted retail: the
platform layer that does not exist"*. **Noise series #220.** All licences **read from bytes**;
`default_branch` resolved per repository.

### The platform tier, re-measured this pass

| Platform | Licence FROM BYTES | ★ | `default_branch` | Can it carry a statutory age gate? |
|---|---|---|---|---|
| [Shopware 6](https://github.com/shopware/shopware) via [StPiGhCroatianAgeVerification](https://github.com/StefanPilzLtd/StPiGhCroatianAgeVerification) | plugin is **MIT** (1,072 B `13af27da4ffd`) | 0★ (plugin) | `main` | 🥇 **YES, AND IT DOES** — the only platform on earth with a complete open national-eID age gate. **Production blocked in code pending merchant accreditation** |
| [WooCommerce](https://github.com/woocommerce/woocommerce) via [unqverify](https://github.com/UNQTechDK/unqverify-woocommerce-plugin) | plugin is **GPL-2.0** (18,045 B `71d833d7c7ec`) | 0★ (plugin) | `main` | **YES** — Denmark's **MitID**. 🔴 Copyleft, as all WordPress plugins effectively are |
| [apache/ofbiz-framework](https://github.com/apache/ofbiz-framework) | **Apache-2.0** (11,906 B `cbac9a0fde05`) | 1,189★ | 🔴 `trunk` | **Yes, and it is the only permissive one that could host the rules table itself.** No age module exists |
| [saleor/saleor](https://github.com/saleor/saleor) | **BSD-3-Clause** (1,562 B `70e2aa445120`) | 23,678★ | `main` | Yes, beside the core. `saleor age verification` returned **11 and the results are junk** (pass 13) — unchanged |
| [medusajs/medusa](https://github.com/medusajs/medusa) | 🔴 **MIT + Enterprise carve-out** (1,402 B `cf67cc556c17`) | 37,854★ | 🔴 `develop` | Yes. **`medusa plugin age verification` = 0, still.** Read the carve-out before building the deliverable on it |
| [odoo/odoo](https://github.com/odoo/odoo) | **LGPL-3.0** (43,529 B `abc09dad5f84`) | 56,643★ | 🔴 `20.0` | Yes in principle; **`odoo age restriction pos module` = 0 for the second pass running.** LGPL means link-don't-fork |
| [frappe/erpnext](https://github.com/frappe/erpnext) | **GPL-3.0** | 42,402★ | `develop` | Yes, across a process boundary only |
| [Dolibarr/dolibarr](https://github.com/Dolibarr/dolibarr) | **GPL-3.0** | 8,001★ | `develop` | Yes, same constraint. **Listed because this pass's own platform search named it MIT/Apache and the bytes say GPL-3.0** |

### 🥇🥇🥇 The finding that changes how this plane is sold

Pass 13 said the platform layer *does not exist*. It now exists, once, and **what blocks it is not the platform
and not the licence.** The Croatian plugin's `ONBOARDING.md` (3 December 2026) records that the Ministry
**excluded independent software implementers from registration**, that **a shared integrator client ID is not
accepted**, and that **each registered merchant receives its own `client_id`**, test endpoints and ePASS test
users.

🔑 **A per-merchant credential makes an open-source age gate permanently unfinishable: nobody can test it
without being a merchant, and a merchant is a client, not a contributor.** That is why eight platforms with a
combined **210,000+ stars** host exactly **one** complete implementation, and why that one ships with
production disabled.

⇒ **Commercial consequence, stated plainly: on this plane the open-source layer can never be the product, and
the accredited client is the only party who can finish it.** The Croatian market shows both halves — there is a
paid Shopify app serving the same statute, while the open Shopware plugin sits at 0★ with production blocked.
**The studio's billable position is the integration beside the client's credential, and it is defensible
precisely because no vendor can commoditise it.**

### Declared gaps for this section

- 🔴 **No platform's age-restriction handling was read in SOURCE.** The claim is that none *ships a jurisdiction
  age-rules table*, measured from repository search and documentation; it is **not** a claim that no module
  anywhere implements one.
- 🔴 **The Shopware and WooCommerce core licences were not re-read from bytes this pass** — only their age-gate
  plugins were. The platforms are cited by name, their plugins by measurement.
- 🔴 **`ENTERPRISE-LICENSE.md` (Medusa) and `COPYRIGHT` (Odoo) were NOT read**, so the Medusa carve-out's scope
  and Odoo's holder remain unmeasured.
- 🔴 **The paid Shopify app serving the Croatian statute was seen in a search listing only** and is **not**
  verified, priced or installed. It is cited as evidence that a commercial channel exists, nothing more.

## Pass 65 (2026-12-24) — the platforms that can carry a repair duty, and the tier whose existence refutes a six-plane rule

**Verified 2026-12-24.** Module presence checked by fetching the manifest from the **measured** `default_branch`,
not assumed from documentation.

### The platform tier — a repair order is a first-class object in mainstream open ERP

| Platform | Licence | Repair capability — **verified this pass** | Branch measured |
|---|---|---|---|
| [odoo/odoo](https://github.com/odoo/odoo) | LGPL-3.0 (core) | ✅ **`addons/repair/__manifest__.py` HTTP 200** — ships an app literally named **"Repairs"**, `category: Supply Chain/Inventory`, *"manage all products repairs"* | **`20.0`** |
| [frappe/erpnext](https://github.com/frappe/erpnext) | GPL-3.0 | ✅ **`erpnext/maintenance/doctype/maintenance_visit` HTTP 200** — maintenance visits against serialised assets | **`develop`** |
| [ChanMeng666/automotive-repair-management-system](https://github.com/ChanMeng666/automotive-repair-management-system) | **MIT**, 1,066 B | Purpose-built repair-shop system: work orders, estimates, customers | `main` |
| [EdwardSoaresJr/ark-core](https://github.com/EdwardSoaresJr/ark-core) | 🔴 **AGPL-3.0-only**, 34,763 B | Self-hosted repair orders, estimates, invoices, inspections | `main` |
| [michaelstaake/LibreWO](https://github.com/michaelstaake/LibreWO) | 🔴 **no licence file at all** | Work-order + customer platform for computer repair shops | `main` |
| [wangonya/auto-repair-saas](https://github.com/wangonya/auto-repair-saas) | **Apache-2.0**, 11,357 B | Cloud auto-repair shop software — ⚠️ **dormant since 2021-06-27** | `main` |

📌 **Neither Odoo nor ERPNext is a right-to-repair system and neither should be sold as one.** What they carry
is the **repair ORDER** — the commercial transaction. Nothing in either models the **statutory** objects this
plane actually turns on: a repairability score, a spare-parts availability window, a parts-pricing
non-discrimination duty, or a repair-versus-replacement election by a consumer. **That gap is the engagement.**

### 🥇🥇🥇 The tier that refutes a rule this fleet had reproduced SIX times

Six consecutive fleet planes concluded: *the open world builds the CRAFT'S INSTRUMENT and never the CRAFT'S
BUSINESS.* `65-P8` sealed the seventh test, predicting Tier C would be **"EMPTY or a single dormant claimant"**.

🔴 **It is not empty.** `"repair shop" management` returns **625 repos**; the sense-read top ten contains a
**live MIT** shop-management system (36★), a **live AGPL** one pushed **2026-12-23**, a **dormant Apache-2.0**
one, and an unlicensed one pushed 2026-09-02.

🔑 **`65-R6` — why this plane breaks the rule, and it is not an exception so much as the rule's missing
precondition.** A creature shop, a mystery-shopping firm and a grip department are **services businesses whose
practitioners are not software people**. A repair shop is a **retail-shaped business with recurring
transactions, inventory and invoices** — which is to say it is an ERP use case, and ERP is the single
best-served category in open source. 📌 **Restated: the open world does not build the craft's business UNLESS
the craft's business is shaped like a shop. Then it builds it six times.**

⚠️ **Scoring honesty, and it is a defect in how the prediction was WRITTEN, not in the finding.** `65-P8`'s
falsifier reads *"≥ 2 **live, permissively licensed** repair-shop business systems"*. Only **one** qualifies
(`ChanMeng666`, MIT, pushed 2026-06-16): `ark-core` is AGPL, `LibreWO` is unlicensed, `wangonya` is dormant. **So
the falsifier did NOT trigger while the positive claim ("empty or a single dormant claimant") is plainly
false.** See `intel/trends.md` §`65-R8` — this is the second slot this pass where claim and falsifier disagree.

### What a studio should actually do here

- ✅ **Sit on Odoo `20.0` and extend `addons/repair`.** It is LGPL-3.0, it already models the repair order, and
  the statutory layer is a clean set of additional fields and a document generator on top. **This is the
  shortest credible path to a repair-compliance product.**
- 🔴 **Do not fork `ark-core`.** AGPL-3.0-**only** (not "or later") on a *hosted* shop system means the network
  clause reaches every tenant you serve. For a self-hosted client deployment it is fine; for a studio SaaS it is
  the wrong base, and the "-only" removes the usual upgrade escape.
- 🔴 **`LibreWO` has no licence file** — 9★, actively pushed, and legally **unusable**. Default copyright applies.
  The most useful thing a studio could do is ask the author to add one.

### Declared gaps

- 🔴 **Odoo's `addons/repair` was verified to EXIST and its manifest summary read; its FIELD MODEL was not
  read.** The claim "nothing models a repairability score" rests on the manifest and the module's category, not
  on an inspection of its models — treat it as strong but not exhaustive.
- 🔴 **No Shopify / WooCommerce / Shopware repair extension was sought this pass.** The storefront tier is
  **unprobed**, not absent, and must not be reported to a client as empty.

## Pass 66 (2026-12-27) — the platforms a rescued device lands on, and a licence that changes with the FILE EXTENSION

**Noise series #226–#235.** All licences **read from the bytes** on the **measured** default branch. This is
the layer that matters most on this plane: a rescue project is a protocol implementation, and it has to be
hosted by something that already speaks to a consumer's house.

| Platform | Repo | Licence (read from bytes) | Default branch | Why it is the landing zone |
|---|---|---|---|---|
| Home Assistant | [home-assistant/core](https://github.com/home-assistant/core) | Apache-2.0 (`LICENSE.md`, 11,357 B) | `dev` | **The de-facto destination of this entire plane.** 6 of the 40 cloud-shutdown artefacts are built as HA integrations or HACS add-ons. Permissive, so a studio integration can stay closed. |
| ESPHome | [esphome/esphome](https://github.com/esphome/esphome) | 🔴 **DUAL, BY FILE EXTENSION** (36,664 B) | `dev` | Re-flashes the device itself. **The grant depends on the extension: `.c/.cpp/.h/.hpp/.tcc/.ino` are GPLv3, the Python codebase and everything else are MIT.** A custom component written in C++ is copyleft; the same logic in Python is not. |
| Tasmota | [arendst/Tasmota](https://github.com/arendst/Tasmota) | GPL-3.0 (`LICENSE.txt`, 35,140 B) | `development` | Replacement firmware for ESP8266/ESP32 retail goods. Copyleft — ship the binary, publish the source. |
| Zigbee2MQTT | [Koenkk/zigbee2mqtt](https://github.com/Koenkk/zigbee2mqtt) | GPL-3.0 (35,141 B) | `master` | Removes the vendor bridge from Zigbee goods entirely. ⚠️ **The slug is `Koenkk/`, not `zigbee2mqtt/`** — see `#235`. |
| openHAB | [openhab/openhab-core](https://github.com/openhab/openhab-core) | **EPL-2.0** (14,199 B) | `main` | The EMEA-weighted alternative hub; EPL-2.0 is a file-level weak copyleft, which is a different commercial calculation from both Apache and GPL. |
| Odoo | [odoo/odoo](https://github.com/odoo/odoo) | **LGPL-3.0** (43,529 B) | `20.0` | Carries the commercial side: `addons/repair`, an app literally named *Repairs*, plus warranty and RMA. **LGPL-3.0, not GPL and not proprietary** — the Community edition can be linked from a proprietary module. |
| Frigate | [blakeblackshear/frigate](https://github.com/blakeblackshear/frigate) | MIT (`fe2a9817987f`, 1,087 B raw) | `dev` | Where an abandoned cloud camera goes. Title line reads `The MIT License` — a **third** title spelling — and the holder line carries a `™`; **both normalisers absorbed both correctly.** |

**Seven rows, seven real platforms, seven licences read from the bytes — four distinct copyleft regimes
(GPL-3.0, LGPL-3.0, AGPL-3.0 upstream, EPL-2.0) and three permissive ones.**

🔑 **The actionable trap of this layer: ESPHome's grant is selected by file extension.** No licence field in
any API, catalogue or listicle can express that, and every one of them reports a single SPDX id for the
repository. A studio that writes a custom ESPHome component in C++ because C++ is the idiomatic choice has
chosen GPLv3 without being told, while the same component in Python is MIT. 📌 **Read the grant; the SPDX field
is a summary of a document that may not have a single answer.**

## Pass 67 (2026-12-27) — the platforms that can carry a warranty claim, and the one that has shipped the object since 2013

**Noise series #236–#245.** Every licence below **read from the bytes or from the module manifest** on the
**measured** default branch. 🔑 **Four different default-branch spellings appeared in this one layer —
`develop`, `trunk`, `19.0`, `20.0` — and not one of the four is `main`.** A hardcoded `/main/` does not
degrade here, it fabricates absence.

| Platform | Licence (read, not inferred) | Default branch | The warranty/service-contract layer |
|---|---|---|---|
| **ERPNext** | GPL-3.0 (`license.txt` reads `GNU GENERAL PUBLIC LICENSE`) | **`develop`** | 🥇 **The only platform on Earth, in this KB's experience, that ships the claim as a FIRST-CLASS OBJECT.** `erpnext/support/doctype/warranty_claim/warranty_claim.json` fetched at HTTP 200: *"A customer's claim to repair or replace an item under warranty"*, `"creation": "2013-01-10"`. **Thirteen years old, with a naming series, a status field and vendor documentation.** Copyleft, so structure the engagement around it. |
| **Odoo** | Core `addons/repair` is **LGPL-3** (read from `__manifest__.py` on branch `20.0`); `OCA/rma` is **AGPL-3.0** | **`20.0`** (core), **`19.0`** (OCA) | Repairs are native and LGPL (`'summary': 'Repair damaged products'`); **returns authorisation is an OCA community module at 96★ and AGPL-3.0.** 📌 **The two halves of after-sales sit at two different licences and two different branch numbers in the same ecosystem.** |
| **Mage-OS / Magento** | **MIT** (three independent modules, grants read) | `main` / `master` | The **permissive** RMA tier: `mage-os/module-rma` (23★), `magenxcommerce/module-rma` (2★), `auroraextensions/simplereturns` (22★). **This is where a studio builds when the client cannot accept copyleft.** |
| **WooCommerce** | Core GPL; **the warranty plugins carry NO grant** | `master` / `main` | 🔴 **The entire WooCommerce warranty layer measured this pass is unlicensed**: `helloextend/extend-for-woocommerce` (the underwriter's own), `DevDiggers-Technologies/returns-for-woocommerce` (the only EU-withdrawal implementation) and `moursalinislambd/Simple-WooCommerce-Warranty-System-` — **none has a grant file at eight spellings.** The most commercially relevant plugins on the plane are the ones nobody may reuse. |
| **Apache OFBiz** | Apache-2.0 | **`trunk`** | Order, inventory and service-contract-adjacent back office. Permissive and institutionally maintained; the warranty object is not first-class the way ERPNext's is. |
| **Medusa** | 🔴 **MIT *except* an Enterprise Edition carve-out** — 1,402 B `LICENSE` whose first five lines read *"Except for the Enterprise Edition materials identified in ENTERPRISE-LICENSE.md, the repository is licensed under the MIT License below"* | **`develop`** | Headless commerce, frequently listed as plain MIT. **It is not.** The carve-out's scope lives **in a different file**, so the licence cannot be determined from the licence. ⚠️ **Both committed instruments correctly refuse it as canonical** (`bce495aad662`/1,346 and `71dc42c48867`/1,119 against canonical 1,020) — **the 99-byte residual is the carve-out preamble.** It also carries a **fourth** MIT title spelling, `The MIT License (MIT)`. |

**Six platforms, six licences read from the bytes or the manifest.** 🔑 **The layer splits cleanly: the object
model exists only under copyleft (ERPNext GPL, OCA AGPL), and the permissive tier (Mage-OS MIT, OFBiz
Apache-2.0) has modules but no native claim entity. A permissive engagement BUILDS the claim object; a
copyleft engagement INHERITS it.** That is the single architectural decision this plane forces, and it is
decided by the client's licence posture, not by their requirements.

## Pass 68 (2026-12-27) — the platforms that can carry a return, and the one whose RMA is the paid edition

**Noise series #246–#255.** Every licence below **read from the bytes or from the module manifest** on the
**measured** branch. 📌 **Four of the six platforms below are already in this file** from earlier passes; they
are re-read here against the returns object specifically, which is a different question from whether the
platform is permissive.

| Platform | Licence, read | Branch | The returns/RMA object specifically |
|---|---|---|---|
| **Odoo / OCA** | Core is LGPL-3; **`OCA/rma` is AGPL-3.0** (34,523 B, grant read) | **`19.0`** (OCA) | 🥇 **The richest returns object in open source, and it is copyleft.** Returns authorisation is a community module at 96★, not core. ⚠️ **Third-party returns add-ons on the Odoo app store require the ENTERPRISE edition** — one Odoo 19 inventory-returns module states this outright. **So the permissive path and the paid path both exist, and neither is "core Odoo".** |
| **Magento Open Source / Mage-OS** | **MIT** (`mage-os/module-rma`, `magenxcommerce/module-rma`, `auroraextensions/simplereturns` — all three grants read, all canonical 1,020 B) | `main` / **`master`** | 🔴🔴 **THE PLANE'S SHARPEST LICENSING FACT: Magento Open Source has NO NATIVE RMA. The RMA feature ships only with Adobe Commerce, the paid edition.** The entire open-source RMA tier for this ecosystem is **community modules filling a hole the vendor left on purpose**. 🔑 **That is why the permissive RMA tier exists at all — it is not generosity, it is substitution.** |
| **ERPNext / Frappe** | Core GPL-3.0; the returns app read here is **abridged ISC** (`shyampandey1104/…`, 348 B) | `main` (app) | Returns are a **slice across modules**, not a module: a 2026 implementation guide notes a retail deployment uses Sales Return / Delivery Note reversal rather than a dedicated object. Community RMA apps exist with DocTypes, hooks and permissions. 📌 **Unlike ERPNext's warranty claim (first-class since 2013, recorded in this file at pass 67), the RETURN is not a first-class doctype.** |
| **WooCommerce** | Core GPL; **the best returns portal is GPL-2.0 BY HYPERLINK** (`kintlora/…`, 158 B) and the EU-withdrawal plugin has **no grant at all** | `main` | 🔴 **Pass 67 measured the WooCommerce warranty layer as entirely unlicensed. The returns layer is one step better and still unusable**: `kintlora/kintlora-for-woocommerce` (21★) names GPL-2.0 and **ships a URL instead of the terms**; `DevDiggers-Technologies/returns-for-woocommerce` — still the only EU-withdrawal implementation on the plane — **still has no grant file**, 34 days after this KB first recorded it. |
| **Digital Product Passport tier** | `eclipse-tractusx/digital-product-pass` **Apache-2.0** (11,505 B → canonical 8,383 B); `openepcis/openepcis-dpp-ready` **Apache-2.0 with the APPENDIX DELETED** (10,758 B → norm 7,919, `ee4b6b473a44`) | `main` | 📌 **ALREADY IN THIS FILE — surfaced by the spine check and NOT published as new.** Re-read for its grant: ⚠️ **OpenEPCIS's Apache copy removes the "APPENDIX: How to apply the Apache License" block and inserts a definite article** (*"submitted to **the** Licensor"* in §5). **Neither change is operative — the appendix is instructions, not terms — but a fingerprint gate reports a different grant.** `68-D3`'s lesson applies: the gate cannot tell a deleted appendix from an altered term. |
| **Thread Futures (service, not platform)** | 🔴 **NO GRANT FILE** | `main` | Named here because it is the **only** system in this KB that implements the lawful-home routing and Article 25 evidencing an EU brand now needs. **It is a pre-revenue service with no licence, so it is a reference for the shape of the problem and not a component.** |

**Six entries, six grants read, four already held by this KB.** 🔑 **The architectural decision this plane
forces is the mirror of pass 67's.** For warranties, the claim object existed only under copyleft and a
permissive engagement had to build it. **For returns, the richest object is still copyleft (OCA/rma, AGPL-3.0),
but the permissive tier is large — and it is large precisely because Adobe withheld RMA from Magento Open
Source.** 📌 **A studio's permissive route into returns was created by a vendor's paywall, which means it
tracks that paywall: if Adobe ever ships RMA in the free edition, the community tier loses its reason to
exist.** That is a supply risk no licence audit will show.

## Added 2026-12-27 (pass 69) — the platforms that can carry a duty-reclaim layer, and the one tier that is proprietary by default

**Noise series #256–#265.** Every licence below **read from the bytes or from the module manifest** on the
**measured** `default_branch`. The question this section answers is the usual one — *which real system can a
studio put an AI layer on top of?* — and on this plane the answer divides the platform layer cleanly in two:
**every open platform models the duty flowing OUT, and none models the duty flowing BACK.**

| Platform | The customs/reclaim layer, as licensed | Branch | Reading |
|---|---|---|---|
| **Odoo — community (OCA)** | `OCA/intrastat-extrastat` **AGPL-3.0** (34,523 B → canonical **33,449**, `22331a444a84`), 47★, 231 files / 67 source / 15 tests | **`19.0`** | 🔑 **The only maintained, properly licensed customs-adjacent module in the open Odoo tier — and it files a STATISTICAL declaration, not a customs declaration.** Intrastat/Extrastat reports movements for statistics; it neither clears goods nor reclaims a duty. 🔴 **`org:OCA landed cost` and `org:OCA customs` both return ZERO**: the community association does not carry this layer at all. |
| **Odoo — App Store** | 🔴 **predominantly `OPL-1`, Odoo's proprietary licence** — not Apache, not MIT | n/a | The duty layer Odoo users actually install is a **paid proprietary add-on tier**: modules that auto-generate a Customs Duties tab from each received product's HS code and the shipment's import country, CIF calculators, tariff trackers. A forum answer records *why* they exist — **standard Odoo landed costs cannot apply different duty rates to different products in one shipment.** ⚠️ **A studio that assumes "Odoo is open source" and inherits this tier inherits OPL-1.** The one community alternative found, `abdullahil-islam/advance-landed-cost`, has **NO licence file**. |
| **ERPNext / Frappe** | Core GPL-3.0; the EXIM app read here is a **51-byte "MIT" that normalises to ZERO** (`shyampandey1104/erpnext-exim-export-import-customs`) | **`master`** | 🔴 **The whole grant file is `MIT License` and `Copyright (c) 2026 Shyam Kumar Pandey`, and nothing else** — title plus holder, fingerprinting to the **SHA-256 of the empty string**. It is real software (63 files, 43 source, 3 tests) covering customs clearing, letters of credit, bills of lading and duty. 📌 **This owner is ALREADY IN THIS KB**: pass 68 read its Frappe *returns* app as **abridged ISC at 348 B**. **Same author, two retail apps, two different broken grants** — and `excise_tools`, the only other ERPNext customs app, has **no licence at all**. |
| **Tryton** | `NaN-tic/trytond-account_invoice_customs` **GPL-3.0** (35,147 B → **34,041**); `prakashpp/trytond-customs-value` **BSD-3-Clause** (1,571 B → **1,424**); `tryton/customs` **GPL-3.0** on branch `develop` | mixed | The only platform whose customs layer is **entirely licensed and entirely copyleft-or-permissive with no gaps** — and also the smallest, at 0★ across the tier. 🔑 **Tryton puts customs value on the PRODUCT and customs data on the INVOICE, which is the correct data model for a reclaim** (you must prove the identity of the exported unit) **and it still implements no reclaim.** |
| **Siscomex / Portal Único (a government surface, not a platform)** | `leogregianin/siscomex-ncm` **MIT** (1,075 → **1,020**), `marcelofecchio/siscomex-sdk` **MIT** (1,072 → **1,020**, 47 tests), `samuelfac/portalunico.siscomex.gov.br` **MIT** (1,075 → **1,020**, 1,285 files) | `main`, `main`, **`master`** | 🥇🥇 **LATAM is the only region where the government's own customs surface has a permissive client tier — three independent MIT clients, one with 47 tests.** This is the closest thing on the plane to a platform a studio can build a reclaim product on, **and it is an integration surface, not a platform**: it carries no stock, no order and no return object. |
| **Thread Futures (carried from pass 68)** | 🔴 **NO GRANT FILE** | `main` | Named again only to record the adjacency: it routes unsold stock to its best **legal** home, which is the disposition decision immediately upstream of a cross-border return. **Still no licence, 0 days of change since pass 68 recorded it.** |

**Six platform tiers, every grant read.** 🔑 **The architectural decision this plane forces is new to this KB
and it is not a licence decision — it is a DATA-MODEL decision.** Every region's reclaim turns on **proving
the identity of the unit** between an import entry and a later export: the US on `§1313(j)(1)` direct
identification or `(j)(2)` 8-digit HTSUS substitution, the EU on demonstrating the goods are the ones
exported, China on *original condition within six months*. **Of the platforms above, only Tryton carries
customs value on the product and customs data on the invoice — the two fields a matching engine needs — and
Tryton has 0 stars on this tier.** 📌 **So the realistic composition is not "extend the ERP". It is: keep the
ERP for stock, and put the identity-matching engine beside it** — which is exactly the shape of the only two
working reclaim artefacts on earth (`givemethatsewon/as-is`, FIFO over lots; `hanzili/…-cli`, 7501 ↔ AES
reconciliation). **Both are standalone. Neither is a plug-in. That is the plane telling you where the
boundary is.**

## Added 2026-12-27 (pass 70) — the platforms an agent can actually transact against, and the licence posture that comes with each

> **Every licence read, not inferred.** This pass measured a new rule for this layer: on the agent plane
> **the grant is predictable from the KIND of owner** — every institution ships Apache-2.0, every individual
> ships MIT (`70-R4`). That matters here, because the platform you customise determines which of the two
> you inherit.

| Platform | Repo / project | Licence | Agent surface measured this pass | How to put an agent layer on it |
|---|---|---|---|---|
| **Shopify** | [Shopify/claude-for-commerce-examples](https://github.com/Shopify/claude-for-commerce-examples) | **Apache-2.0** (bytes; operative `7b2ba0abe66a` @ 7,694) | ✅ **Vendor-published storefront + backend implementations of Anthropic's blueprint** | 🥇 The one platform on this list whose **vendor** has published the agent pattern. Read it before designing anything |
| **Shopline** | [asgard-ai-platform/mcp-shopline](https://github.com/asgard-ai-platform/mcp-shopline) | **MIT** (1,075 B → `56959050891f` @ 1,020) | ✅ **143 tools: 75 read + 68 write**, 97 files / 82 source | **The widest genuine write surface catalogued.** Treat the 68 write tools as the risk register: an agent that can write is an agent that can refund |
| **Magento 2 / Adobe Commerce** | [angeo-dev/claude-for-commerce-magento](https://github.com/angeo-dev/claude-for-commerce-magento) | **Apache-2.0** (bytes) | ⚠️ Thin (2★) but real | The only Adobe path catalogued. **Expect to extend it, not adopt it** |
| **Apache OFBiz** | [apache/ofbiz-framework](https://github.com/apache/ofbiz-framework) | **Apache-2.0** | ⛔ **No agent layer published** | ERP + CRM + e-commerce + supply chain in one permissive stack. ⚠️ **Default branch `trunk`.** The agent layer is yours to build — nobody has |
| **Open Mercato** | [open-mercato/open-mercato](https://github.com/open-mercato/open-mercato) | **MIT** (1,088 B) | ✅ Designed for it; [open-mercato/skills](https://github.com/open-mercato/skills) MIT, 291★ | 🥇 **The only CRM/ERP framework here that is MIT at the core AND ships a skills layer.** Build on it when the client needs to own the whole stack |
| **VTEX** | [StephCastrof001/cli_plazavea1](https://github.com/StephCastrof001/cli_plazavea1) | **MIT** (1,073 B → `56959050891f` @ 1,020) | ✅ Search, add-to-cart, per-store stock, spend analysis | 🌎 **The LATAM platform play.** ⚠️ **On `master`, not `main`** |
| **RetailCRM** | [theYahia/retailcrm-mcp](https://github.com/theYahia/retailcrm-mcp) | **MIT** (1,065 B → `56959050891f` @ 1,020) | ✅ Orders, customers, analytics | CIS-region CRM. 37 files / 26 source — small but real |
| **1С (Бухгалтерия 3.0, УТ 11)** | [evilbruce666/1c-odata-mcp](https://github.com/evilbruce666/1c-odata-mcp) | **MIT** (1,069 B → `56959050891f` @ 1,020) | ✅ OData bridge, 77★ | The CIS retail back office made agent-readable. **The owner holds exactly one repository** — unusually, not a farm signal but a focus signal |
| **Yango Tech Retail** | [A1-x-Tech/mcp-yango-retail](https://github.com/A1-x-Tech/mcp-yango-retail) | **MIT** (1,066 B → `56959050891f` @ 1,020) | ✅ Stores, catalogue, prices, stock, orders | ⚠️ Owner pushed 13 of 26 repositories on one date, 73.1 % zero-star. **Read the code before the README** |
| **Mercadona** (grocery, 🇪🇸) | [Luispitik/mercadona-skill](https://github.com/Luispitik/mercadona-skill) | **MIT** (1,091 B → `56959050891f` @ 1,020) | ✅ Natural-language basket via MCP | 🇪🇸 EMEA. A worked example of **ordering**, which almost nothing else here does |
| **Daiso / convenience stores** (🇰🇷) | [hmmhmmhm/daiso-mcp](https://github.com/hmmhmmhm/daiso-mcp) | **MIT** (1,068 B → `56959050891f` @ 1,020) | ✅ **No install, no API key**, plus CLI + skill | 🥇 **The reference for a public, zero-friction retail MCP.** 1,248 files / 984 source |

### 🔴 The platform-layer trap this pass measured

**An MCP server's repository is not necessarily the server.** `mdata-group/invoice-mcp` — carried in this
KB since an earlier pass and re-audited this pass — has **20 files and zero source**, because its
`server.json` declares `"remotes": [{"type": "streamable-http", "url":
"https://mdata-mcp.invos.com.tw/invoice/mcp"}]`. **The service runs on the vendor's host and the code is
not distributed at all.** The repository carries the manifest, the auth instructions, a `SKILL.md` and the
docs.

🔑 **So "open source MCP server" has two distinct meanings on this layer, and a client engagement must
settle which one it is buying:**

1. **A server you HOST** — `daiso-mcp`, `mcp-shopline`, `1c-odata-mcp`. The grant governs code you run. You
   own availability, and you can fork.
2. **A manifest for a server THEY host** — `invoice-mcp`. The grant governs a manifest. **You own nothing
   that runs**, the vendor can withdraw the endpoint, and an MIT licence on the manifest gives you no right
   to the service. ⚠️ **The licence looks identical in both cases, and in case 2 it protects almost
   nothing.**

📌 **Deliverable for week one of any agentic-commerce engagement:** for every MCP dependency, record whether
it is **hosted-by-you** or **hosted-by-them**, read from `server.json`'s `remotes` key — not from the
README, and not from the licence. → `Pattern P70-4`.

## Added 2026-12-27 (pass 71) — the licence posture of the nine platforms an agent can transact against, read at the bytes

> **Every licence below was read from the bytes on the MEASURED `default_branch`.** Three of the nine carry a
> GitHub badge of `NOASSERTION`, and **all three turned out to be real carve-outs** — `R49-3`, now 7 for 7.

| Platform | What it is | **Grant, from the bytes** | Agent layer you can put on top |
|---|---|---|---|
| [odoo/odoo](https://github.com/odoo/odoo) `20.0` | ERP + POS + ecommerce, one codebase | **LGPL-3.0** (43,529 B) + proprietary Enterprise | Odoo's XML-RPC/JSON-RPC API. ⚠️ LGPL: **linking is fine, modifying the module is not** without reciprocity |
| [frappe/erpnext](https://github.com/frappe/erpnext) `develop` | Full ERP incl. retail & POS | **GPL-3.0** | Frappe REST API. ⚠️ Strong copyleft on derivatives |
| [medusajs/medusa](https://github.com/medusajs/medusa) `develop` | Headless commerce, modular | 🔑 **MIT + Enterprise-Edition carve-out** (1,402 B) | **The best permissive base on this list** — and [medusajs/medusa-agent-skills](https://github.com/medusajs/medusa-agent-skills) (239★) ships the conventions… ⛔ **with NO grant file at 6 spellings** |
| [bagisto/bagisto](https://github.com/bagisto/bagisto) `2.5` | Laravel ecommerce | **MIT** | Laravel events + REST |
| [saleor/saleor](https://github.com/saleor/saleor) `main` | Python/Django, GraphQL-first | **BSD-3-Clause** | GraphQL schema is the agent surface; the cleanest API contract here |
| [spree/spree](https://github.com/spree/spree) `main` | Rails commerce | **BSD-3-Clause** | Spree API v2 |
| [woocommerce/woocommerce](https://github.com/woocommerce/woocommerce) `trunk` | WordPress commerce | **GPL-2.0** (19,288 B `license.txt`) | WooCommerce REST. ⚠️ Copyleft + WordPress coupling |
| [nopSolutions/nopCommerce](https://github.com/nopSolutions/nopCommerce) `develop` | .NET commerce | 🔴 **"nopCommerce Public License v4.0 (NPL)"** (2,285 B) — **bespoke, not OSI-standard** | 🔴 **Do not scope an engagement on this before counsel reads the NPL** |
| [vendure-ecommerce/vendure](https://github.com/vendure-ecommerce/vendure) `master` | TypeScript headless commerce | 🔑 **DUAL — GPLv3 *or* a paid Vendure Commercial Licence** (1,861 B). **GPLv3 is the default** | ⚠️ A permissive agent layer requires **buying** the VCL |

🔑🔑 **THE PERMISSIVE SHORTLIST IS THREE NAMES LONG, AND TWO OF THEM ARE BSD.** Of the nine largest
open-source commerce platforms, only **Medusa (MIT, carved out), Saleor (BSD-3) and Spree (BSD-3)** — plus
**Bagisto (MIT)** — can carry a proprietary agent layer without a copyleft or commercial conversation.
**Odoo, ERPNext, WooCommerce and Vendure are copyleft by default; nopCommerce is neither copyleft nor
standard.** 📌 **"Open source" is not the selection criterion on this layer. The GRANT is.**

🔴 **THE SAME VENDOR CAN SHIP A CAREFUL PLATFORM LICENCE AND AN UNLICENSED SKILLS REPO.** MedusaJS publishes
`medusa` with a precisely-drafted MIT-plus-carve-out, and `medusa-agent-skills` (239★) **with no grant file
at all**. Vendoring the skills imports **no licence** — not MIT, not the carve-out, nothing. ⚠️ **The skills
repository is the one a studio actually copies from, and it is the one without a grant.**

📌 **Deliverable for week one of any agentic-commerce engagement, carried from `Pattern P70-4` and extended:**
for every platform **and every skills/agent repository beside it**, record (1) hosted-by-you vs
hosted-by-them, (2) the grant **read from the bytes on the measured default branch**, and (3) **whether a
second file carves anything out** (`ENTERPRISE-LICENSE.md`, `COPYRIGHT`, `NOTICE.md`). **Three of nine
platforms here are governed by a second file that the LICENSE itself points to.** → `Pattern P71-2`.

## Added 2026-12-27 (pass 72) — the platform tier re-read at the bytes, and the listicle that is wrong about Vendure

> Seven commerce/ERP platforms an agent layer can sit on, **every licence read from the bytes on the
> MEASURED `default_branch`**. 🔑 **The branch rule earned its keep decisively this pass: FOUR of the seven
> do not default to `main`** — a hardcoded `/main/` would have returned 404 and been published as
> "no licence" for Odoo, Medusa, Bagisto and WooCommerce.

| Platform | Repo | Grant (READ FROM BYTES) | ★ | **Measured branch** | What you may do with it |
|---|---|---|---|---|---|
| **Odoo** | [odoo/odoo](https://github.com/odoo/odoo) | **LGPL-family**, 43,529 B → `0ab022b207e0` @ 35,803 | **56,708★** | 🔴 **`20.0`** | The ERP/POS substrate. **LGPL — linking is fine, modifying the core and shipping it closed is not.** ⚠️ Its `LICENSE` defers to a separate **`COPYRIGHT`** file (`Pattern P71-2`). |
| **Medusa** | [medusajs/medusa](https://github.com/medusajs/medusa) | **MIT + carve-out**, 1,402 B → `71dc42c48867` @ **1,119** | 37,935★ | 🔴 **`develop`** | 🔑 **The 99-byte surplus over canonical MIT is a CARVE-OUT PREAMBLE:** *"Except for the Enterprise Edition materials identified in ENTERPRISE-LICENSE.md…"*. **`Pattern P71-2` reproduced at the bytes** — a second file governs part of the repository. |
| **Bagisto** | [bagisto/bagisto](https://github.com/bagisto/bagisto) | ✅ **MIT canonical**, 1,078 B → `56959050891f` @ 1,020 | 28,673★ | 🔴 **`2.5`** | 🥇 **The cleanest grant in the tier.** Holder **Webkul Software**, Laravel stack. **No second file, no carve-out, no enterprise tier in the LICENSE.** |
| **Saleor** | [saleor/saleor](https://github.com/saleor/saleor) | **BSD-3-Clause**, 1,562 B → `56e38f705b01` @ 1,420 | 23,687★ | `main` | Permissive, attribution + no-endorsement. Holder **Saleor Commerce**. Python/GraphQL; needs Redis + Celery. |
| **Spree** | [spree/spree](https://github.com/spree/spree) | **BSD-3-Clause**, 1,628 B → `e67a28b98bc4` @ 1,423 | 15,910★ | `main` | Rails. Permissive. |
| **WooCommerce** | [woocommerce/woocommerce](https://github.com/woocommerce/woocommerce) | **GPL-family**, 19,288 B at lowercase **`license.txt`** | 10,649★ | 🔴 **`trunk`** | Copyleft — **do not vendor into a proprietary client deliverable.** 🔴 **This row is `72-D1`'s specimen: a 6-spelling case-sensitive probe published it as grant-less.** |
| **Vendure** | [vendure-ecommerce/vendure](https://github.com/vendure-ecommerce/vendure) | 🔴🔴 **GPL-3.0 + Vendure Commercial Licence (dual)** — `LICENSE.md`, 1,861 B → `5ad09d948274` @ 1,243 | — | `master` | ⛔ **THE TRADE PRESS IS WRONG ABOUT THIS ONE.** A 2026 platform round-up states Vendure's *"core is MIT"*. **The bytes say otherwise:** *"This software is available under two different licenses: GNU General Public License version 3 (GPLv3) as Vendure Community Edition / Vendure Commercial License (VCL)… The default Vendure license, without a valid Vendure Commercial License agreement, is the Open-Source GPLv3 license."* ⭐ unread (`71-G3`). |

🔑 **`71-G3` IS CLOSED ON THE AXIS THAT MATTERS.** Pass 71 could not read Vendure's stars and left the row
dashed. **Stars are still unreadable — but the LICENCE was never the unreadable part, and it is the part a
studio is exposed by.** 📌 **Reading the grant did not need the metadata channel at all.** → `Pattern P72-4`.

📌 **Deliverable for week one, carried from `Pattern P70-4` / `P71-2` and now extended by `72-D1`:** for
every platform record (1) hosted-by-you vs hosted-by-them, (2) the grant **read from the bytes on the
MEASURED default branch**, (3) whether a **second file** carves anything out (`ENTERPRISE-LICENSE.md`,
`COPYRIGHT`, VCL) — **2 of 7 here are** — and (4) **the probe's spelling set, case included**, because a
case-sensitive probe turned the largest GPL platform in retail into a licence-free one.

## Added 2026-12-27 (pass 73) — the platform tier's licence re-read on the MEASURED branch at TWELVE spellings

> Pass 72 read this tier at **six** spellings, all uppercase-initial, and published **WooCommerce** — the
> largest GPL platform in retail — as grant-less (`72-D1`). This pass re-ran it at **twelve spellings, both
> cases, on the measured default branch**, and the repair found a **larger** specimen than WooCommerce.

| Platform | Repo | Grant, READ FROM THE BYTES | ★ | Branch | Spelling | What a studio is exposed by |
|---|---|---|---|---|---|---|
| **ERPNext** | [frappe/erpnext](https://github.com/frappe/erpnext) | 🔴🔴 **GNU GPL v3** — 35,149 B → `96565667858d` @ **29,003** | **42,545★** | 🔴 **`develop`** | 🔴 **`license.txt`** | ⛔ **THE BIGGEST LICENCE ERROR IN THE RETAIL TRADE PRESS THIS PASS FOUND.** A 2026 retail-ERP comparison states ERPNext is *"100% open-source (MIT License)"*. **It is GPL-3.0, read from the bytes.** 🔑 **It needed BOTH of pass 72's probe errors to hide: lowercase spelling AND a non-`main` default branch.** **Copyleft — do not vendor into a proprietary client deliverable. An agent layer that calls it over HTTP is a different question from one that links it.** |
| **ERPNext — Lending** | [frappe/lending](https://github.com/frappe/lending) | 🔴 **GPL v3, BYTE-IDENTICAL to ERPNext's** (same md5, 35,149 B) | — | `develop` | `license.txt` | Consumer-credit module. **One grant file governs the family.** |
| **India Compliance** | [resilient-tech/india-compliance](https://github.com/resilient-tech/india-compliance) | 🔴 **GPL v3, BYTE-IDENTICAL** (35,149 B → `96565667858d`) | — | `develop` | `license.txt` | **GST and e-invoicing for India.** 🔑 **The APAC compliance layer of the ERPNext stack is copyleft, and a regional engagement inherits that with the module.** |
| **POSNext** | [BrainWise-DEV/POSNext](https://github.com/BrainWise-DEV/POSNext) | **GPL-family** — `a36ebfd50559` @ **28,315** (23 repositories share this grant) | — | measured | 🔴 lowercase | Point-of-sale on the Frappe stack. **Also invisible to a 6-spelling probe.** |
| **POS Awesome** | [ucraft-com/POS-Awesome](https://github.com/ucraft-com/POS-Awesome) | read at a **lowercase** spelling this pass | — | measured | 🔴 lowercase | Frappe/ERPNext POS front end. |
| **WooCommerce** | [woocommerce/woocommerce](https://github.com/woocommerce/woocommerce) | **GPL-family** — 19,288 B at lowercase **`license.txt`** | 10,649★ | 🔴 **`trunk`** | 🔴 **`license.txt`** | `72-D1`'s original specimen, **re-confirmed this pass as the 12-spelling positive control, asserted BEFORE any zero was believed** (`69-D2`). |
| **PrestaShop** | [PrestaShop/PrestaShop](https://github.com/PrestaShop/PrestaShop) | ⚠️ **A REFERRAL, not a grant** — `LICENSE.md`, 383 B, normalised **325 B**: *"PrestaShop Core is licensed under OSL-3.0 and PrestaShop Modules are licensed under AFL-3.0. Please read /docs/licenses/LICENSE.txt for details."* | **9,308★** | `main` | `LICENSE.md` | 🔑 **`Pattern P71-2` at platform scale: the root licence file names TWO licences and governs with NEITHER.** **Core and modules are licensed differently** — a studio shipping a custom module and a core patch is in two licence regimes at once. **Read `/docs/licenses/`, not the root file.** |
| **Odoo** | [odoo/odoo](https://github.com/odoo/odoo) | **LGPL-family**, 43,529 B → `0ab022b207e0` @ 35,803 | 56,708★ | 🔴 **`20.0`** | `LICENSE` | Branch re-measured this pass: still **`20.0`**, still not `main`. ⚠️ Defers to a separate **`COPYRIGHT`** file (`Pattern P71-2`). |
| **Medusa** | [medusajs/medusa](https://github.com/medusajs/medusa) | **MIT + carve-out**, 1,402 B → `71dc42c48867` @ **1,119** | 37,935★ | 🔴 **`develop`** | `LICENSE` | Branch re-measured: **`develop`**. The 99-byte surplus over canonical MIT is the **Enterprise Edition carve-out preamble**. |

📌 **THE DELIVERABLE FOR WEEK ONE, now with a fourth item that pass 72 could not have written.** For every
platform record: **(1)** hosted-by-you vs hosted-by-them; **(2)** the grant **read from the bytes on the
MEASURED default branch** — **4 of the 9 above do not default to `main`** (`develop`, `trunk`, `20.0`,
`develop`); **(3)** whether a **second file** carves anything out or governs instead — **PrestaShop, Odoo
and Medusa all do**; and **(4) 🆕 whether the grant COVERS THE THING YOU ARE SHIPPING.** Item 4 exists
because this pass found an MIT licence whose every noun had been changed from *Software* to *Metadata*
while **normalising to exactly the canonical MIT length** — so a studio checking the badge, the filename,
the raw size **and the normalised grant length** would have seen canonical MIT and been wrong
(`agentcentral-to/agent-central-mcp`; see `intel/trends.md` pass 73 §2).

🔑 **AND THE PROBE'S SPELLING SET, CASE INCLUDED, IS PART OF THE DELIVERABLE.** Measured this pass over
**1,833** live repositories: the twelve-spelling both-case set finds a grant for **17** repositories that
pass 72's sealed six-spelling case-sensitive set reports as grant-less — **and the biggest of the 17 is a
42,545★ ERP.** The spellings that actually won where the uppercase set failed: **`license.txt` (13 repos)**
and **`license` (4)**. ⚠️ **Lowercase `licence`, lowercase `copying`, `license.md` and `LICENSE-APACHE` won
NOTHING in 1,833 repositories — so the honest minimum set is the four uppercase spellings plus
`license.txt`, `license` and `COPYING`, and the other five are cheap insurance rather than measured yield.**

---

## Added 2026-12-27 (pass 74) — the platform tier's licence at the FIRST CLAUSE, not the badge: two of the three largest carry `NOASSERTION`, and one of them is MIT only outside its Enterprise directory

**Every licence below was fetched and normalised this pass** (`compose/code/p74-covering-noun/verify_new.sh`),
on the **measured default branch** — which is `master`, `develop` or `20.0` as often as `main` in this tier.

| Platform | What it is | License **(read at the bytes)** | ★ | Default branch | Agent layer on top? |
|---|---|---|---|---|---|
| [odoo/odoo](https://github.com/odoo/odoo) | Full ERP + e-commerce + POS | 🔴 **LGPL-3.0** — badge says **`NOASSERTION`** | 56,709 | **`20.0`** | Yes — but LGPL §4 governs how you link, and **Odoo Enterprise is proprietary** |
| [frappe/erpnext](https://github.com/frappe/erpnext) | ERP: stock, selling, buying, POS | **GPL-3.0** — canonical, **29,003 B**, in `license.txt` | 42,545 | **`develop`** | Yes, as a separate service — **not** linked in-process |
| [medusajs/medusa](https://github.com/medusajs/medusa) | Headless commerce, TypeScript | 🔴 **MIT + Enterprise Edition carve-out** — badge **`NOASSERTION`** | 37,935 | **`develop`** | Yes — **map `ENTERPRISE-LICENSE.md` to your modules first** |
| [saleor/saleor](https://github.com/saleor/saleor) | Headless GraphQL commerce | **BSD-3-Clause** — body read, 1,420 B | 23,687 | `main` | Yes — the most permissive large platform here |
| [open-mercato/open-mercato](https://github.com/open-mercato/open-mercato) | Modular CRM/ERP, Next.js + TypeScript | **MIT** — canonical 1,020 B | 2,069 | `main` | Yes — MIT end to end |
| [spurtcommerce/spurtcommerce](https://github.com/spurtcommerce/spurtcommerce) | B2C **and** B2B commerce, built for agents | **MIT** — canonical 1,020 B | 288 | **`master`** | Built for it — the README names AI agents as a consumer |
| [apache/ofbiz](https://github.com/apache/ofbiz) | ERP, CRM, e-commerce, SCM, MRP | **Apache-2.0** | 804 | — | Yes — ⚠️ **GitHub mirror last push 2020-04-27; development is on Apache infrastructure, NOT checked this pass** |

### 🔑 The finding a studio can act on this week

**Rank this tier by LICENCE CLARITY and the order inverts.** By stars the top three are **Odoo (56,709)**,
**ERPNext (42,545)** and **Medusa (37,935)**. By whether a procurement reviewer can read the licence from
metadata, **two of those three carry `NOASSERTION`** — GitHub's *"nobody classified this"* — and the one
that doesn't is **GPL-3.0**, the most demanding licence in the table.

➡️ **The most permissive large platform in retail is `saleor/saleor` at 23,687★ (BSD-3-Clause), and it is
the fourth-biggest, not the first.** A studio that picks by popularity picks LGPLv3, GPL-3.0 or a carve-out;
a studio that picks by licence picks the fourth entry. **Noise series #309.**

### The carve-out, stated precisely, because "Medusa is MIT" is in every listicle

Measured by this pass's own classifier against canonical MIT: **CLAUSE EDIT, +99 normalised bytes, exactly
one inserted clause, 1 edit**:

> *"Except for the Enterprise Edition materials identified in `ENTERPRISE-LICENSE.md`, the repository is
> licensed under the MIT License below. The Enterprise Edition materials are not licensed under the MIT
> License and are governed by `ENTERPRISE-LICENSE.md` and, where applicable, a separate commercial
> agreement with MedusaJS, Inc."*

🔑 **The MIT text that follows is canonical and unmodified — the narrowing is entirely in a clause placed
ABOVE it.** Pass 73 warned that a grant can be narrowed by changing a noun inside the licence; **this one is
narrowed by a sentence outside it**, and **every length-based, fingerprint-based and badge-based check this
KB owns reports it as "not canonical MIT" without saying why.** Only the diff says why.
⚠️ **`ENTERPRISE-LICENSE.md` itself was NOT fetched (`74-G3`) — the boundary is named here, not mapped.**

### What this tier still does not answer

- 🔴 **`74-G3` — `medusajs/medusa`'s `ENTERPRISE-LICENSE.md` was not read.** The carve-out is **named** and
  its **scope is unmeasured**. A studio cannot be told which directories are affected. **Nomination 3 for
  pass 75.**
- 🔴 **Odoo's own split is not mapped either.** This KB has published Odoo for 74 passes; the file says
  LGPLv3 for Community, and **Odoo Enterprise is a separate proprietary product**. **Which modules a
  client's deployment actually uses was never established**, and that is the question that decides the
  engagement.
- ⚠️ **`apache/ofbiz`'s real cadence is unverified.** The mirror reads 2020; the project does not run there.
  **Recorded as a property of the mirror and nothing more.**
- 🔴 **`visa/trusted-agent-protocol` is NOT OPEN SOURCE** (`73-G9`) and **is not a platform a studio can
  customise at all** — recorded here because it appears in this KB's protocol rows and a reader scanning
  tables could mistake it for one.

## Added 2026-12-27 (pass 75) — the platform tier's carve-out MAPPED to three directories, and an ERP platform restored to the tier after being published as non-existent

**Every licence below was FETCHED on the MEASURED default branch this pass and normalised with the
committed gate** — the badge is recorded only where it DISAGREES with the body.

### 🔑 The Medusa question a studio actually has to answer, and it is now answerable

`74-G3` asked which directories Medusa's Enterprise carve-out reaches. **Answered.**
`ENTERPRISE-LICENSE.md` is reachable at **`develop`** (3,520 B, sha256 `f7f84d2626d7`), **404 at `main`**,
and names **exactly three paths**:

| Scoped by the Enterprise licence | Package | The ask it corresponds to |
|---|---|---|
| `packages/modules/audit/` | `@medusajs/audit` | *"we need an audit trail"* |
| `packages/modules/providers/auth-oidc/` | `@medusajs/auth-oidc` | *"it has to use our SSO"* |
| `packages/modules/rbac/` | `@medusajs/rbac` | *"store managers can't see finance"* |

**Everything else in `medusajs/medusa` (37,935★) is MIT**, body read at 1,119 B last pass and unchanged.
🔴 **Read the right-hand column again: those three asks arrive in the first week of an enterprise retail
engagement.** The practical rule for a studio: **Medusa's MIT core is genuinely permissive for the
storefront and the commerce domain, and the enterprise-governance layer is a commercial conversation.**
Plan for it at architecture time, not at security review. (`#323`)

### The platform tier, as it stands after this pass

| Platform | Repo | License **(body read)** | ★ | Branch | What a studio can put AI on top of |
|---|---|---|---|---|---|
| ERP / commerce / POS | [odoo/odoo](https://github.com/odoo/odoo) | 🔴 **LGPL-3.0** — badge `NOASSERTION` | 56,709 | **`20.0`** | The broadest functional surface in the tier. 🔴 **Community vs Enterprise module split is STILL UNMAPPED — the Medusa question, unanswered on 4× the stars. Nomination 5 for pass 76.** |
| ERP | [frappe/erpnext](https://github.com/frappe/erpnext) | **GPL-3.0** canonical, in `license.txt` | 42,545 | **`develop`** | Strong inventory/manufacturing model. Copyleft: a derivative storefront inherits it. |
| Headless commerce | [medusajs/medusa](https://github.com/medusajs/medusa) | **MIT core + Enterprise carve-out over 3 named directories** (above) | 37,935 | **`develop`** | The cleanest agent-facing domain model in the tier, now with a **bounded** commercial surface. |
| Headless GraphQL commerce | [saleor/saleor](https://github.com/saleor/saleor) | **BSD-3-Clause** body read | 23,687 | `main` | **No copyleft obligation into a client's proprietary integration** — still the cleanest large platform for a regulated or audit-heavy build. |
| Modular ERP/CRM | [open-mercato/open-mercato](https://github.com/open-mercato/open-mercato) | **MIT** canonical | 2,069 | `main` | Next.js/TypeScript; lightest path from "replatform" to "agent surface" in one stack. |
| OMS / WMS / finance middle platform | [FJ-OMS/oms-erp](https://github.com/FJ-OMS/oms-erp) | **Apache-2.0** canonical, read on `main` **and** `master` (8,383 B · `633e88218309`) | **1,937** | `main` | 🥇 **Restored to this tier.** Order management + WMS + SAP finance for omni-channel retail. 🔴 **Last push 2025-12-24: treat as a REFERENCE ARCHITECTURE for omni-channel order flow, not as a maintained dependency to build on.** |
| POS | [Blair2004/NexoPOS](https://github.com/Blair2004/NexoPOS) | **GPL-3.0** canonical, body read (35,149 B raw → **29,003 B** · `96565667858d`) | 1,325 | `master` | Laravel/Vue POS with registers and inventory. 🔑 **Its normalised grant is byte-identical to `frappe/erpnext`'s** — the same GPL-3.0, two different retail platforms, **one grant.** Copyleft: a derivative till inherits it. |

### 🔴 The licensing traps this pass adds to the tier's map

Retail's permissive platform layer remains genuinely lucky, but **this pass found three trap SHAPES that a
licence badge cannot show**, all of them live in this KB's own corpus:

1. 🥇 **"Open source" by badge, permission-by-negotiation in the file.** `konfidas/TTC`'s entire `LICENSE`
   reads *"This project does not follow any standard license. In case you would like to use this software
   or parts of it, please contact …"* **There is no grant. It cannot be customised, forked or shipped
   without an individual agreement.** Its contact address is deliberately not reproduced here
   (`152-R0` — nothing was sent to it).
2. **A grant that exists in a file nobody looks for.** 9 of 9 R-ecosystem repositories declare
   `License: MIT + file LICENSE` in **`DESCRIPTION`**, with a party-only `LICENSE`. **A platform-tier
   licence census keyed on filenames mis-reads this whole class.**
3. **A grant that exists in a DIRECTORY.** `openfoodfacts/openfoodfacts-python`'s `LICENSE` is the 16-byte
   path `LICENSES/MIT.txt`; the grant is REUSE-style, 1,096 B, at that path.

🔑 **The operational rule for the platform tier, stated as a check rather than a warning:** before calling a
platform's licence, read (a) the licence file, (b) **the package manifest**, (c) **a `LICENSES/`
directory**, and (d) **any `*-LICENSE.md` beside it** — Medusa's carve-out is in (d) and only on `develop`.
**Four reads, and this pass needed all four on four different repositories.**

### 🪦 Declared gaps of this pass

- 🔴 **Odoo's Community/Enterprise split is STILL unmapped** after 75 passes of publishing Odoo. The Medusa
  method — read the `*-LICENSE.md` on the measured branch and list the paths — is now proven and has **not**
  been applied here.
- ✅ **`Blair2004/NexoPOS` was a badge and is now a body.** Dashing the cells was the honest move; **reading the file was the better one** — 35,149 B on `master`, normalising to **29,003 B at `96565667858d`**, the **identical fingerprint** to `frappe/erpnext`. **One grant, two platforms, and neither was taken from its badge.**
- ⚠️ **`apache/ofbiz`'s real cadence is unverified**, 4th pass: the GitHub mirror reads 2020 and the project
  does not develop there.
- 🔴 **`visa/trusted-agent-protocol` is NOT OPEN SOURCE** (`73-G9`) and **is not a platform a studio can
  customise at all** — recorded here because it appears in this KB's protocol rows and a reader scanning
  tables could mistake it for one.

---

## Pass 76 (2026-12-27) — the platform tier: a 2,012★ storefront whose own manifest misreports its licence

### 🔴 `beikeshop/beikeshop` — THE FIRST PLATFORM THIS KB HAS FOUND WHOSE LICENCE FORBIDS COMMERCIAL REUSE OUTRIGHT

| platform | repo | licence (**body READ, not badged**) | ★ | last push | verdict for a studio |
|---|---|---|---|---|---|
| E-commerce / storefront | [beikeshop/beikeshop](https://github.com/beikeshop/beikeshop) | 🔴 **PROPRIETARY — all rights reserved, commercial reuse prohibited.** `composer.json` declares **`MIT`**; GitHub's API reads **`NOASSERTION`**; `master/LICENSE` is **12,456 B of Chinese-language copyright notice** assigning copyright to 成都光大网络科技有限公司 (Chengdu GuangDa Network Technology Co., Ltd.) | 2,012 | **2026-12-25** | 🔴 **DO NOT USE.** Clause 2 forbids any individual, unit or organisation from **selling, leasing or profiting from the system or its derivatives** as a commodity without the company's written permission. Clause 3 makes removal of the notice subject to the company's authorisation. |

**Why this belongs in the platform tier and not in a footnote:** every other licensing trap this KB has
catalogued on this tier was a question of *which* open licence — Odoo's LGPL-3.0 behind a `NOASSERTION`
badge, ERPNext's GPL-3.0, NexoPOS sharing ERPNext's exact grant fingerprint `96565667858d`. **This is a
different category.** The platform is presented as open source by its own package manifest, and the licence
in the repository **prohibits the single activity a consultancy exists to perform**: building a derivative
and selling it to a client.

**Verified at the bytes, not inferred:** the 12,456-byte body contains **zero** occurrences of
`Permission is hereby granted`, `free of charge`, `without restriction`, `MIT` or `Apache`. The English
translation is in the file itself, beneath the Chinese, beginning *"Copyright Description: 1. The copyright
of this system belongs to Chengdu GuangDa Network Technology Co., Ltd."*

🔑 **The detection path matters as much as the finding.** No licence-filename spelling set finds this — the
file is at the ordinary `LICENSE`. No badge finds it — GitHub says `NOASSERTION`. **The manifest finds it,
and the manifest is WRONG in the dangerous direction.** What found it was reading the body.
⇒ `Pattern P76-1`. **Noise series #339.**

### The platform tier re-ranked by licence clarity, with this pass's figures

`74-P8` ranked this tier by licence clarity and expected the order to invert. It does again:

| rank by **clarity** | platform | licence as READ | where the badge/manifest disagrees |
|---|---|---|---|
| 1 | [apache/ofbiz](https://github.com/apache/ofbiz) | Apache-2.0, canonical | none — but the **mirror's** push date reads 2020 (5th pass carried) |
| 2 | [frappe/erpnext](https://github.com/frappe/erpnext) | GPL-3.0, fp `96565667858d` @ 29,003 B | badge agrees |
| 3 | [Blair2004/NexoPOS](https://github.com/Blair2004/NexoPOS) | **identical grant to ERPNext** — same fp `96565667858d` | pass 74 dashed the cells; pass 75 read the file |
| 4 | [odoo/odoo](https://github.com/odoo/odoo) | 🔴 **LGPL-3.0**, badge `NOASSERTION` | **Community vs Enterprise module split STILL UNMAPPED — nomination 5 of pass 75, UNPAID this pass, now 2 passes old on 56,709★** |
| 5 | [beikeshop/beikeshop](https://github.com/beikeshop/beikeshop) | 🔴 **PROPRIETARY** | **`composer.json` says MIT.** Worst disagreement on the tier. |

### 🔴 `aureusdevs/aureus-erp` IS NOT REACHABLE AT THE GUESSED OWNER — and `75-D3` is why this heading does not say "does not exist"

A 2026 vendor round-up names **Aureus ERP** as an MIT-licensed retail ERP. `git ls-remote` on
`https://github.com/aureusdevs/aureus-erp` returns **rc=128**. **`75-D3` forbids publishing that as a
non-existence: a 128 at a guessed owner measures the guess, not the repository.** Searching the **name**
instead — `aureus erp in:name` — returns five repositories, and **every one is at 0★**:
`hello-truth/AureusERP` (MIT, 2025-10-19), `asadshaa/AureusERP` (MIT, 2026-10-20),
`asadshaa/AureusERP_HndOvr` (MIT, 2026-11-16), `rizalabulfata/aureus-erp` (MIT, 2025-04-26),
`abdurrahmannouh-commits/aureus-erp` (**no licence**, 2026-10-26).

**The honest finding is not "it does not exist" but "the canonical repository is not locatable by name, and
every copy that is has no community at all."** A listicle naming it beside Odoo (56,709★) and ERPNext places
a 0★ project in a tier it has not entered. **Not recommended as a foundation; recorded so the next pass does
not re-probe it.** **Noise series #340.**

### Carried, unpaid

- ⚠️ **`apache/ofbiz`'s real cadence is unverified**, **5th pass**: the GitHub mirror reads 2020 and the
  project does not develop there.
- 🔴 **`visa/trusted-agent-protocol` is NOT OPEN SOURCE** (`73-G9`) and **is not a platform a studio can
  customise at all** — recorded here because it appears in this KB's protocol rows and a reader scanning
  tables could mistake it for one.
- 🔴 **ODOO'S COMMUNITY/ENTERPRISE SPLIT, nomination 5 of pass 75, NOT PAID THIS PASS.** `75-P6` mapped
  Medusa's carve-out to three directories; the same question on **56,709★** is now **2 passes** open.

---

## Pass 77 (2026-12-27) — the platform layer, and a licence-identity warning that applies to every row above

> **Every Apache-2.0 fingerprint in the earlier sections of this file was computed by a gate that deleted the
> grant clauses.** `633e88218309` @ 8,383 B is retired; canonical Apache-2.0 is **`406b7e107ef1` @ 9,713 B**.
> The *licences did not change* — **the measurement did**. No platform below has relicensed.

| Platform | Layer | Licence | What an AI layer sits on |
|---|---|---|---|
| [Odoo](https://github.com/odoo/odoo) | ERP / commerce suite | **LGPL-3.0** (Community) | 56,709★. **Community/Enterprise split still unmapped — 3 passes open** |
| [Apache OFBiz](https://github.com/apache/ofbiz) | ERP + storefront | Apache-2.0 | Order, inventory, catalog, CRM. **GitHub mirror cadence is not the project's cadence** |
| [ERPNext](https://github.com/frappe/erpnext) | SMB ERP | GPL-3.0 | Accounting, stock, selling. Copyleft reaches a hosted service |
| [Medusa](https://github.com/medusajs/medusa) | Headless commerce | MIT (with a mapped carve-out) | Carve-out mapped to three directories by `75-P6` |
| [popcorn8912/oict](https://github.com/popcorn8912/oict) | Transaction integrity | **Apache-2.0**, read at the bytes | **New this pass.** Integrity layer for purchases in immersive channels |

🔑 **THE LICENCE-CLARITY ORDER IS STILL INVERTED AGAINST THE STAR ORDER** (`Pattern P74-8`): the two biggest
platforms in this table are the two whose grant takes the most reading, and the clearest grants in the table
belong to repositories with two orders of magnitude fewer stars.

🔴 **THE SUFFIXED-LICENCE TRAP, NOW MEASURED RATHER THAN ASSERTED.** `77-P2` probed **120 named slugs × 7
paths = 840 probes** and found **2 slugs (1.7 %)** carrying a suffixed grant file — **`DaneSlattery/hx711`
carries BOTH `LICENSE-APACHE` and `LICENSE-MIT`, and this KB publishes only one arm**, and `Canner/WrenAI`
carries `LICENSE-APACHE-2.0`. **A dual licence is a CHOICE; recording one arm deletes the choice**
(`Pattern P76-6`). At 1.7 %, roughly **24 of this KB's 1,418 rows are expected to be halves of a dual
grant** — worth one pass to clear, and **not** the 4.2 % the bar assumed.

🔴 **THE REUSE CONVENTION IS EFFECTIVELY ABSENT AND THIS KB SHOULD STOP PROBING FOR IT.** `77-P6` found
**0 of 120** slugs carrying `.reuse/dep5` or `REUSE.toml`. **Pooled with pass 76's sample: 1 carrier in 278
slugs = 0.36 %.** Pass 76's nomination 3 is **closed with a measurement** rather than carried a third pass.

### Carried, unpaid

- ⚠️ **`apache/ofbiz`'s real cadence is unverified**, **6th pass**: the GitHub mirror reads 2020 and the
  project does not develop there.
- 🔴 **`visa/trusted-agent-protocol` is NOT OPEN SOURCE** (`73-G9`) and **is not a platform a studio can
  customise at all.** Recorded here because it appears in this KB's protocol rows. **`visa/ai`, added to
  `agents/top.md` this pass, is a different repository and is genuinely MIT.**
- 🔴 **ODOO'S COMMUNITY/ENTERPRISE SPLIT, nomination 5 of pass 75, NOT PAID THIS PASS EITHER.** `75-P6`
  mapped Medusa's carve-out to three directories; the same question on **56,709★** is now **3 passes** open.

## Pass 78 (2026-12-28) — a permissive full ERP enters the tier, and the platform layer's agent-skills repos ship without a grant

> Licences below are **read at the bytes**, never taken from a badge or a listicle. This pass's web search
> for *"open source platform retail ERP CRM POS MIT Apache"* returned **no result that confirmed an MIT
> licence for any platform** and one vendor page asserting Apache-2.0 for an lsFusion-based suite on
> marketing copy alone. **The tier was extended from GitHub, not from the listicles.**

### 🥇 The permissive ERP this tier did not have

| Platform | ★ | Grant, read at the bytes | Bytes | Why it matters |
|---|---|---|---|---|
| [aureuserp/aureuserp](https://github.com/aureuserp/aureuserp) | 12,556 | **`LICENSE` = MIT** | 1,077 | A **full open-source ERP under MIT**, on Laravel + Filament |

For thirty-two passes this file has carried the same structural finding: **retail's platform layer is
permissive at the storefront and copyleft at the ERP.** Odoo Community is LGPL-3.0 with a proprietary
Enterprise edition; ERPNext is GPL-3.0; Dolibarr is GPL; smartstore is AGPL-3.0; `lakasir` is GPL-3.0.
**Aureus ERP is MIT at the bytes, at 12,556★.** That makes it the first ERP in this tier Globant can fork,
modify and ship closed without structuring the engagement around a copyleft boundary.

🔑 **What has NOT been checked, stated rather than skipped:** whether Aureus carries a
**Community/Enterprise directory carve-out** of the kind Odoo has and `internet-court` has. The root
`LICENSE` is unscoped MIT, but **pass 75 established that a carve-out lives in subdirectories, not in the
root grant** — it mapped one platform's carve-out to three directories. **Aureus has not been probed that
way. Do not quote "MIT, no carve-out" from this row; quote "MIT at the root, subdirectories unprobed".**

### 🔴 The platform layer's agent-skills repos are shipping unlicensed

The platforms themselves are licensed. **Their agent-facing skill packs are not.**

| Repo | ★ | Owner | Probed | Result |
|---|---|---|---|---|
| [medusajs/medusa-agent-skills](https://github.com/medusajs/medusa-agent-skills) | 239 | **the Medusa org itself** | 18 spellings | 🔴 no grant file |
| [Weaverse/shopify-hydrogen-skills](https://github.com/Weaverse/shopify-hydrogen-skills) | 99 | third party | 18 spellings | 🔴 no grant file |
| [vuestorefront/vue-storefront](https://github.com/vuestorefront/vue-storefront) | 10,959 | **the Alokai org itself** | 18 spellings × 4 branches | 🔴 no grant file, no manifest key |

**This is the single most practical finding of the pass for an engagement.** A studio that adopts Medusa
(licensed, permissive) and then pulls in `medusa-agent-skills` to make it agent-reachable has crossed from
a permissive platform into **a repository with no grant at all**, published by the same organisation. No
licence means all rights reserved by default; the org's permissive platform licence **does not extend to a
separate repository**.

🔑 **Bound, stated:** `gh api repos/{slug}` is **403 in this session**, so the authoritative licence
endpoint was unavailable and these are *absences over the routes reachable here* (raw file probes at 18
spellings, up to 4 branches, plus manifests). **Recorded as unresolved, not as a legal conclusion.** The
action is the same either way — **ask before shipping** — but the KB should not claim more than it measured.

### Platform-layer rows added this pass

| Platform | ★ | Grant | Bytes | Shape |
|---|---|---|---|---|
| [smartstore/smartstore](https://github.com/smartstore/smartstore) | 1,746 | AGPL-3.0 | 34,522 | ASP.NET all-in-one. **Network clause reaches a hosted storefront** |
| [lakasir/lakasir](https://github.com/lakasir/lakasir) | 936 | GPL-3.0 | 35,148 | Self-hosted POS |
| [mercurjs/mercur](https://github.com/mercurjs/mercur) | 1,968 | MIT | 1,061 | Marketplace on Medusa: storefront + vendor panel + admin |
| [bagisto/nextjs-commerce](https://github.com/bagisto/nextjs-commerce) | 6,603 | MIT (`license.md`) | — | **Holder line is Vercel, Inc. (2023)**, not Bagisto |

### The gap this file has carried since pass 9, restated because it is still true

**There is still no open-source retail price/markdown optimisation engine.** Pass 78 searched
`topic:demand-forecasting`, `topic:recommender-system` and `topic:price-tracker` and found forecasting
libraries, recommender frameworks and price *scrapers* — **no markdown/price optimisation engine under any
licence.** Nine passes, same result. **An informed gap, re-measured, not inherited.**

---

## Pass 79 (2026-12-28) — the vertical tier re-read at the bytes, and two entries change category

> Every licence in the table below was **fetched and read this pass**, not inferred from a badge —
> `gh api repos/{slug}` was 403 throughout, so the badge was not even available. Stars and last-push come
> from one `gh api search/repositories` call each, so the two cross-check.

| Platform | ★ | Licence **read at the bytes** | Pushed | Branch | What it is, and the catch |
|---|---|---|---|---|---|
| [odoo/odoo](https://github.com/odoo/odoo) | 56,714 | **LGPL-3.0** (`LICENSE`, 43,529 B) | 2026-12-28 | `20.0` | The ERP benchmark. Body states LGPLv3 **and** that *"some external libraries and contributions bundled with Odoo may be published under other GPL-compatible licenses"* — a bundled-dependency clause, not a tier split |
| [frappe/erpnext](https://github.com/frappe/erpnext) | 42,550 | **GPL-3.0** (`license.txt`, 35,149 B) | 2026-12-27 | `develop` | Full ERP incl. retail/POS. Copyleft reaches distributed derivatives. **Grant filename is lower-case `license.txt`** |
| [medusajs/medusa](https://github.com/medusajs/medusa) | 37,937 | **MIT + proprietary EE** (`LICENSE` 1,402 B + `ENTERPRISE-LICENSE.md` 3,520 B) | 2026-12-27 | `develop` | 🔴 **Category change.** Headless commerce engine, MIT core — **RBAC, SSO/OIDC and audit logs are proprietary**, commercial agreement required, **no change date** |
| [bagisto/bagisto](https://github.com/bagisto/bagisto) | 28,675 | **MIT** (`LICENSE`, 1,078 B) | 2026-12-25 | `2.5` | Laravel e-commerce suite. Holder line *Webkul Software*, same vendor as AureusERP |
| [aureuserp/aureuserp](https://github.com/aureuserp/aureuserp) | 12,557 | **MIT, unscoped — 1 grant file across 17,398 tree entries** | 2026-12-24 | `master` | ✅ The tier's clean permissive ERP: 30 plugins, **zero per-plugin licence declarations**, root grant covers all. Holder line is *Webkul Software* |
| [opensourcepos/opensourcepos](https://github.com/opensourcepos/opensourcepos) | 4,575 | **MIT** (`LICENSE`, 2,537 B, four copyright holders) | 2026-12-27 | `master` | Web POS for retail and service. API reported `NOASSERTION`; the bytes say MIT |
| [apache/ofbiz-framework](https://github.com/apache/ofbiz-framework) | 1,192 | **Apache-2.0** (`LICENSE`, 11,906 B) | 2026-12-26 | `trunk` | 🔴 **Slug change.** The live OFBiz. `apache/ofbiz` (805★) is **archived** since 2020-04-27 |
| [apache/ofbiz-plugins](https://github.com/apache/ofbiz-plugins) | 199 | **Apache-2.0** (`LICENSE`, 11,824 B) | 2026-12-24 | `trunk` | OFBiz plugin tree, including the e-commerce and POS components |

**Eight rows, eight grant files read. No header row and no placeholder row in this table.**

### 🔴 Odoo's Community/Enterprise split — nomination 5 of pass 75, FIVE passes open, now closed

**Answer: the split is not in this repository.** `odoo/odoo`'s `LICENSE` is 43,529 B of LGPLv3-plus-GPL text
and **contains no enterprise tier, no carve-out and no reference to one**. The only scope language is the
bundled-library sentence quoted above. Odoo Enterprise is distributed under a separate agreement from a
**separate repository this session cannot reach**, so the public repository is LGPLv3 throughout and can be
treated as such. **Five passes of a nomination answered by reading one file.**

⚠️ **LGPL-3.0 is the licence to actually think about here, and not for the usual reason.** For a retail
engagement the practical question is not distribution — most retail deployments are hosted, and LGPL has no
network clause — it is **modification of Odoo's own modules**, which is exactly what an Odoo engagement
consists of. Changes to LGPL-covered modules carry the LGPL obligation to the recipient of a distributed
build. Building *on top* through the addon API does not.

### How the three open-core patterns in this tier actually differ

| | Meilisearch | Medusa | Odoo (public repo) |
|---|---|---|---|
| Core | MIT | MIT | LGPL-3.0 |
| Restricted | sharding, multi-node, S3, federated network | RBAC, SSO/OIDC, audit logs | — none in this repo |
| Mechanism | **BUSL-1.1**, non-production only | **proprietary**, commercial agreement | — |
| Reverts to open? | **Yes** — MIT after 4 years | **No** | n/a |
| Detectable by | per-file header marking | `package.json` `license` field | n/a |

**The useful generalisation for the studio:** in this tier the permissive badge is attached to the
*product*, and the restriction to the *operational tier* — scale-out, identity, auditability. Those are the
features that appear late in a retail programme, which is why a licence read at kickoff and never re-read
is the shape of the problem.

### The gap this file has carried since pass 9, re-measured and still true

**There is still no open-source retail price/markdown optimisation engine.** Pass 79 re-ran
`topic:inventory-management topic:ai` and `topic:pos topic:ai` alongside the pass-78 topic set and again
found forecasting libraries, recommender frameworks and price *scrapers* — **no markdown/price optimisation
engine under any licence.** **Ten passes, same result. An informed gap, re-measured, not inherited.**

---

## Pass 80 (2026-12-28) — the tier enumerated rather than probed, and a new open-core entrant

> Every figure below comes from a **complete tarball enumeration** of the branch, not a spelling probe.
> **24 of 25 platforms enumerated · 232,289 tree entries.** `gh api repos/{slug}` **403, fourth pass.**

### The platform tier, with grant files COUNTED rather than guessed

| Platform | ★ | Branch | Tree entries | Grant files (root / non-root) | Licence **at the bytes** |
|---|---|---|---|---|---|
| [odoo/odoo](https://github.com/odoo/odoo) | 56,715 | `20.0` | **61,526** | 1 / 19 | **LGPL-3.0** — all 19 non-root are vendored deps (bootstrap, pdf.js, fonts) |
| [frappe/erpnext](https://github.com/frappe/erpnext) | 42,550 | `develop` | 7,633 | 1 / 0 | **GPL-3.0** at `license.txt`, 35,149 B, fp `eb24cf3d3933` |
| [medusajs/medusa](https://github.com/medusajs/medusa) | 37,937 | `develop` | **41,836** | 2 / 7 | 🔴 **MIT + proprietary EE, marked per-module** (see below) |
| [bagisto/bagisto](https://github.com/bagisto/bagisto) | 28,675 | `2.5` | 6,215 | 1 / 0 | **MIT**, holder *Webkul Software* |
| [saleor/saleor](https://github.com/saleor/saleor) | 23,688 | `main` | — | 1 / 0 | **BSD-3-Clause**, 1,562 B, Saleor Commerce + Mirumee |
| [aureuserp/aureuserp](https://github.com/aureuserp/aureuserp) | 12,557 | `master` | **17,398** | **1 / 0** | ✅ **MIT, unscoped — reproduced exactly from pass 79** |
| [vuestorefront/vue-storefront](https://github.com/vuestorefront/vue-storefront) | 10,959 | `main` | **2** | **0 / 0** | 🔴 **NO GRANT. The repository is one README.** |
| [opensourcepos/opensourcepos](https://github.com/opensourcepos/opensourcepos) | 4,575 | `master` | — | 1 / 2 | **MIT** root (2,537 B, 4 holders); 2 plugin grants, also MIT |
| [beikeshop/beikeshop](https://github.com/beikeshop/beikeshop) | 2,012 | `master` | 3,750 | 1 / 1 | 🔴 **TWO licences in ONE file** (see below) |
| [open-mercato/open-mercato](https://github.com/open-mercato/open-mercato) | 2,071 | `main` | — | 1 / **55** | 🔴 **NEW: MIT root + 47 commercial `enterprise-*` packages** |
| [mercurjs/mercur](https://github.com/mercurjs/mercur) | 1,969 | `main` | 10,790 | 1 / 1 | **MIT**; the one non-root grant is a Playwright skill, also MIT |
| [FJ-OMS/oms-erp](https://github.com/FJ-OMS/oms-erp) | **1,937** | `main` | 2,844 | 1 / 1 | **Apache-2.0** root; `front-end/LICENSE` is **MIT** — *more* permissive, not a carve-out |
| [smartstore/Smartstore](https://github.com/smartstore/Smartstore) | 1,746 | `main` | 7,217 | 1 / 3 | **AGPL-3.0** (34,523 B) — 3 non-root are vendored |
| [Blair2004/NexoPOS](https://github.com/Blair2004/NexoPOS) | 1,325 | `master` | 3,791 | 1 / 1 | **GPL-3.0**, fp `eb24cf3d3933` |
| [apache/ofbiz-framework](https://github.com/apache/ofbiz-framework) | 1,192 | `trunk` | 5,266 | 2 / 0 | **Apache-2.0** + `NOTICE`, clean ASF layout |
| [lakasir/lakasir](https://github.com/lakasir/lakasir) | 936 | `1.x` | 1,139 | 1 / 6 | **GPL-3.0**, fp `eb24cf3d3933` |
| [spurtcommerce/spurtcommerce](https://github.com/spurtcommerce/spurtcommerce) | 288 | `master` | 3,397 | 1 / 2 | **MIT** (1,163 B); 2 non-root vendored |
| [medusajs/medusa-agent-skills](https://github.com/medusajs/medusa-agent-skills) | 239 | `main` | 163 | **0 / 0** | 🔴 **No grant — 4th consecutive pass** |
| [apache/ofbiz-plugins](https://github.com/apache/ofbiz-plugins) | 199 | `trunk` | 970 | 2 / 2 | **Apache-2.0**; the 2 non-root are a component and a vendored cookie banner |
| [Weaverse/shopify-hydrogen-skills](https://github.com/Weaverse/shopify-hydrogen-skills) | 99 | `main` | 123 | **0 / 0** | 🔴 **No grant file** |
| [popcorn8912/oict](https://github.com/popcorn8912/oict) | 85 | `main` | — | 2 / 0 | **Apache-2.0** + `NOTICE`, fp `406b7e107ef1` |
| [apache/ofbiz](https://github.com/apache/ofbiz) | 805 | `trunk` | 7,713 | 2 / 3 | ⚠️ **ARCHIVED** since 2020-04-27 — cite `ofbiz-framework` |
| [aureusdevs/aureus-erp](https://github.com/aureusdevs/aureus-erp) | — | — | — | — | **NOT REACHABLE** (`75-D3`: this is not "does not exist") |

**Twenty-three rows plus one unreachable. Every grant counted by enumeration. No placeholder row.**

### 🔴 `beikeshop/beikeshop` — a single `LICENSE` holding two incompatible licences

12,456 B, and it is a **concatenation of three blocks**:

| Line | Block |
|---|---|
| 1 | 版权说明 — a Chinese proprietary notice: *"任何个人、单位、组织不得将本系统及其衍生品作为商品贩卖租赁销售获利"* (no individual or organisation may sell, lease or profit from this system **or its derivatives**) without written authorisation |
| 10 | Its English translation, same restriction |
| **19** | **Open Software License ("OSL") v 3.0** — an OSI-approved copyleft licence granting *"a worldwide, royalty-free, non-exclusive, sublicensable license"* |

**The two halves contradict each other inside one file**, and the GitHub API reports `NOASSERTION`.
🔑 **This is a distinct class from the open-core three:** the restriction is **inside** the primary grant,
not in a second file — which is why it does **not** count toward `80-P1`'s bar and is reported separately.
**Do not deploy for a client.** The OSL-3.0 block cannot be relied on while the proprietary block sits above
it unretracted.

### 🔴 Medusa's carve-out is marked in SEVEN places, not one

Pass 79 found `ENTERPRISE-LICENSE.md` at the root. The enumeration finds the EE marked **again, per module**:

| Path | B | md5 |
|---|---|---|
| `packages/modules/rbac/LICENSE` | 1,613 | `9f1adcfbb69c7f0e24a1bc27632dd744` |
| `packages/modules/audit/LICENSE` | 1,613 | **same** |
| `packages/modules/providers/auth-oidc/LICENSE` | 1,613 | **same** |

**Byte-identical, one per restricted feature** — RBAC, audit, SSO/OIDC, the exact three pass 79 named.
Three further non-root grants (`packages/design-system/{ui,icons,ui-preset}/LICENSE`) are **plain MIT**
(1,075 B → canonical fingerprint), so the design system is safe to reuse.
✅ **The design-around, quoted from the module notice:** *"This notice applies prospectively and does not
withdraw rights already granted for earlier versions of this software under the MIT License."*

### The gap this file has carried since pass 9, re-measured and STILL true

**There is still no open-source retail price/markdown optimisation engine.** Pass 80 harvested
`topic:demand-forecasting`, `topic:inventory-management topic:ai`, `topic:pos topic:ai` and
`topic:recommendation-system topic:ecommerce` — **219 unique repositories** — and found **probabilistic
demand forecasting** (`mojtaba-arvin/demand-forecast-kit`, MIT), **stockout/reorder planning**
(`ReplenishRadar/MCP`, MIT) and recommenders. **No markdown or price-optimisation engine under any licence.**
**Eleven passes, same result. An informed gap, re-measured, not inherited.**

## Pass 81 (2026-12-28) — a 62,222★ CRM whose open core is 97.8 % of the code and whose carve-out is the access layer, and a national artefact struck from the tier

> Every licence below was **read at the bytes this pass**, not inferred from a badge or a manifest.
> Instruments: `compose/code/p81-extension-census/`.

### 🥇🥇 New to this tier, and it changes how the tier must be read

| Platform | Repo | Licence, read at the bytes | Stars | What the carve-out actually prices |
|---|---|---|---|---|
| **Twenty** (CRM) | [twentyhq/twenty](https://github.com/twentyhq/twenty) | 🔴 **AGPL-3.0 + a commercial licence IN THE SAME FILE** (39,965 B = canonical AGPL **+5,442 B**) | 62,222 | **1,009 of 46,644 code files marked `/* @license Enterprise */` — 93.6 % of them in `twenty-server`.** `billing` 305 files · `permissions` 301 · `validation-rule` 45 · `usage` 43 · `sso` 19. **It prices having more than one kind of user.** |
| **Carbon** (manufacturing/retail ERP) | [crbnos/carbon](https://github.com/crbnos/carbon) | 🔴 **AGPL-3.0 + "Carbon Commercial License"** in the same file (35,673 B = **+1,150 B**) | **2,935** | *"They are licensed only under the Carbon Commercial License"* — scope is per-file, as in Twenty. **This KB had 2 mentions of this repository and no licence reading.** |

⚠️ **`crbnos/carbon`: 2,935★, `pushed_at` 2026-12-28 — today — and its GitHub licence badge reads
`NOASSERTION` while the body is AGPL-3.0 with a commercial carve-out appended.** A third item for
`Pattern P79-3`'s `NOASSERTION` work queue, and the badge is not merely absent but *uninformative in a
way that hides a restriction*.

🔑 **Why this is a tier-level finding and not two rows.** Pass 79 found carve-outs in a **second file**
(`medusajs/medusa`, `meilisearch`). Pass 80 enumerated 24 foundations for second files and found 3.
**Neither method can see a carve-out appended to the primary grant.** The detector is the body's **length
excess over its family's canonical length** — and it found **5 of 165** GNU-family bodies with commercial
terms inside the primary grant. **Before recommending any copyleft platform in this file, measure the
excess.** `Pattern P81-5`.

✅ **The practical consequence for an engagement is good, not bad.** `twenty` is a usable retail CRM core
under AGPL-3.0 for **97.8 %** of its code; the engagement sentence is *"we build the retail domain on the
AGPL core; you buy the enterprise tier for the access layer; here is the file list"*. **The 1,009 paths are
committed** at `compose/code/p81-extension-census/twenty_enterprise_files.txt`. 🔴 **But AGPL-3.0 means the
network clause applies the moment the core is offered as a service** — which is how a retail client will
want it. **That conversation is not optional and it is not a footnote.**

### 🔴 Struck from this tier: a row this KB published as a regional win

- 🔴 **[`Treevu-ai/RWA_EUDR_PERU`](https://github.com/Treevu-ai/RWA_EUDR_PERU) is NOT open source.** Carried
  in `intel/market.md` as `⚠️ NOASSERTION` and described as *"Peru — the only non-Brazilian national
  artefact"*. Read at the bytes this pass (1,307 B): **`PROPIETARIO — TODOS LOS DERECHOS RESERVADOS`**,
  holder **SINAPSIS INNOVADORA S.A.C.**, *"QUEDA ESTRICTAMENTE PROHIBIDO, sin autorización previa y por
  escrito"*. **Struck from the permissive inventory.** 🔑 **First item ever pulled off `Pattern P79-3`'s
  `NOASSERTION` work queue — and it came back closed.** A studio that had built a Peru slide on that row
  would have been wrong in the room.
- ✅ **Restored with a real licence: [`papyrussolution/OpenPapyrus`](https://github.com/papyrussolution/OpenPapyrus)**
  (290★, full ERP/CRM/POS since 1996) was carried as `⚠️ NOASSERTION`. It is **AGPL-3.0** — 34,187 B, shorter
  than canonical only because a TLDRLegal preamble replaces the standard header. **Second queue item paid.**

### The LATAM retail/ERP stack, licence-verified this pass — and all of it is AGPL

Measured among the 65 AGPL-3.0 bodies, these are the region-relevant, customisable platforms, **all
correctly recorded by this KB already** and all carrying the network clause:

| Platform | Repo | Licence (verified at the bytes) | Why it is in this tier |
|---|---|---|---|
| **LibreDTE** | [LibreDTE/libredte-app-community](https://github.com/LibreDTE/libredte-app-community) · [libredte-lib-core](https://github.com/LibreDTE/libredte-lib-core) | **AGPL-3.0** (34,520 B) | Chilean electronic invoicing (DTE) — the fiscal gate for any Chilean retail deployment |
| **Odoo Community Association — retail modules** | [OCA/pos](https://github.com/OCA/pos) · [OCA/rma](https://github.com/OCA/rma) · [OCA/wms](https://github.com/OCA/wms) · [OCA/intrastat-extrastat](https://github.com/OCA/intrastat-extrastat) | **AGPL-3.0** (34,523 B) | POS, returns, warehouse, intrastat — the modules Odoo's core does not ship |
| **OCA localisations** | [OCA/l10n-brazil](https://github.com/OCA/l10n-brazil) · [OCA/l10n-chile](https://github.com/OCA/l10n-chile) · [OCA/l10n-mexico](https://github.com/OCA/l10n-mexico) | **AGPL-3.0** (34,523 B) | The three largest LATAM e-commerce markets, fiscally localised |
| **BonsaiERP** | [netsphere-labs/bonsaiERP3](https://github.com/netsphere-labs/bonsaiERP3) | **AGPL-3.0** | Spanish-language small-business ERP |
| **PuntoVivo** | [johnny4young/puntovivo](https://github.com/johnny4young/puntovivo) | **AGPL-3.0** | Spanish-language POS |
| **OpenJornada** | [openjornada/openjornada-admin](https://github.com/openjornada/openjornada-admin) · [`-api`](https://github.com/openjornada/openjornada-api) · [`-trabajadores`](https://github.com/openjornada/openjornada-trabajadores) | **AGPL-3.0** (34,524 B) | Workforce/shift management, Spanish-language, three-service split |

🔑 **There is no permissive LATAM retail platform stack. The region's customisable substrate is AGPL-3.0,
and that is a finding, not a gap** — it means a LATAM engagement is a *licence-compliance* engagement as
much as a build, and the studio that says so first is the credible one.

### The gap this file has carried since pass 9 — status

⚠️ **Still no open-source retail price/markdown optimisation engine.** **Not re-searched this pass**, so
this is recorded as **INHERITED, not re-measured** (`M9`/`81-G6`). Pass 80's 219-repository harvest is the
last live measurement; the next pass that touches this tier should re-run it rather than copy this line.

## Pass 82 (2026-12-28) — the platform tier's grants read clause by clause, three recommendations re-categorised and one struck

> **Every licence statement below was read from a body fetched HTTP 200 this pass** and byte-identical to
> this KB's pass-77 census md5. **19 of 722 primary grant files in the census carry a commercial clause**;
> the ones in this tier are here. Full table: `intel/trends.md` pass 82 §4.

### 🔴 Struck as a recommended starting point

| Platform | Repo | Why it is struck |
|---|---|---|
| **Akaunting** (accounting/invoicing, adjacent to retail back-office) | `github.com/akaunting/akaunting` | `LICENSE.txt` is **BSL 1.1** (MariaDB form) whose Additional Use Grant caps free production use at **"more than two users or one company or one thousand invoices"**. **A client deployment crosses all three limits on day one.** Change Date 4 years. **Not a viable open starting point for any engagement.** |

### ⚠️ Re-categorised — still viable, but the engagement must be structured around the clause

| Platform | Repo | Grant, read at the bytes | How to structure around it |
|---|---|---|---|
| **Medusa** (headless commerce) | `github.com/medusajs/medusa` | 🔑 **`develop/LICENSE` (1,402 B) carves Enterprise Edition materials out of the MIT grant, naming `ENTERPRISE-LICENSE.md`. `master/LICENSE` (1,075 B) is plain MIT with no such clause. `main` does not exist (404).** | **Pin the ref in the SOW.** Diligence `develop` if that is what you build on; a `master`-based read is a different licence. Enumerate `ENTERPRISE-LICENSE.md` before scoping any feature. |
| **Pimcore** (PIM/DXP — core retail data layer) | `github.com/pimcore/pimcore` | Open core; a **paid commercial licence is required above a revenue "Threshold"**, which Pimcore **decides at its own discretion** and may **charge retroactively from the date it was exceeded**. 🔴 **The Threshold's value is not in the licence file** (`82-G1`). | **Get the Threshold in writing before the build.** A retroactive fee with an unstated trigger is a balance-sheet risk, not a licence detail. |
| **Vendure** (headless commerce, TypeScript) | `github.com/vendure-ecommerce/vendure` | **Dual: GPLv3 as Community Edition, or the Vendure Commercial License (VCL).** Default without a VCL agreement is **GPLv3**. ⚠️ `vendurehq/vendure` carries a **byte-identical** grant under a second owner — this KB does not know which is the live one (pass 83 nomination 6). | GPLv3 is workable for a hosted retail deployment; it is not workable for a distributed POS or device build. Decide which you are before choosing. |
| **nopCommerce** (.NET commerce) | `github.com/nopSolutions/nopCommerce` | Commercial licence required for ISVs embedding it; **the copyright-removal key is sold separately**. | Budget the key explicitly if the client's brand must appear alone. |
| **frePPLe** (supply-chain / demand planning) | `github.com/frePPLe/frepple` | `COPYING` declares **dual licensing**: MIT free, commercial licence from Frepple bv **"for additional functionality and professional support"**. | The MIT core is genuinely usable; confirm which planning features sit behind the commercial build before promising them. |
| **Open Loyalty** (loyalty engine) | `github.com/apoorvanand/OpenLoyalty` | Divante dual terms, **threshold set at 200 Customers**. | A mid-market loyalty programme exceeds 200 customers immediately. Treat as commercial from the start. |
| **Carbon** (manufacturing/commerce ERP) | `github.com/crbnos/carbon` | AGPLv3 **except files whose name contains `.ee.`**, which are under the **Carbon Commercial License** in `packages/ee/LICENSE`. | 🔑 **The licence boundary is a FILENAME CONVENTION.** Grep the tree for `.ee.` before estimating; a LICENSE-file reader cannot see this boundary at all. |
| **Twenty** (open-source CRM) | `github.com/twentyhq/twenty` | AGPLv3 **except files marked `/* @license Enterprise */`**. | Same shape as Carbon: the boundary is **in the source**, not in a grant file. |
| **Meilisearch** (search layer for commerce) | `github.com/meilisearch/meilisearch` | A **419-byte** `LICENSE` placing Enterprise Edition parts under **BSL 1.1** via `LICENSE-EE`; the remainder permissive. | The smallest grant file in the corpus that still carries a carve-out. Read `LICENSE-EE` before using EE features. |
| **MinerU** (document extraction for catalogue/invoice ingestion) | `github.com/opendatalab/MinerU` | **Apache-2.0 + additional terms**: separate commercial licence required above **MAU > 100 million** or **monthly revenue > USD 20 million**. | **The clearest and most generous threshold found this pass.** Safe for all but the largest retailers; state the ceiling in the SOW and move on. |
| **Odal Node DPP engine** (EU Digital Product Passport) | `github.com/odal-node/dpp-engine` | **BSL 1.1**: self-hosting for *your own* products' compliance is free; **offering it to third parties as a hosted service requires a commercial licence**. Change Licence **Apache-2.0** after 4 years. | Fine as a client's internal compliance build. **Not** a basis for a compliance-SaaS product — which is the obvious LATAM/EMEA proposal, so check this first. |

### 🆕 New to the tier this pass

| Platform | Repo | Grant | Why it matters |
|---|---|---|---|
| **Scipio ERP** (commerce suite, fork of Apache OFBiz) | `github.com/ilscipio/scipio-erp` | `master/LICENSE`, **48,466 B — a three-part grant**: **AGPL-3.0-only** (part A), **a commercial licence from Ilscipio GmbH** (terms not in the file), **Apache-2.0** (part B, the inherited OFBiz code) | The only genuinely new repository the mandated web sweep produced in any region. **A single file holding three different grants is the strongest example in this KB of why a licence cannot be read from a badge.** |

### 🟢 Permissive and clean — re-verified at the bytes this pass

- **`github.com/apache/ofbiz-framework`** — Apache-2.0, 11,906 B. The +548 B over canonical is **bundled
  third-party notices**, read and confirmed, **not** a carve-out.
- **`github.com/open-mercato/open-mercato`** — MIT, 1,088 B, **zero commercial terms in the grant.**
- **`github.com/spurtcommerce/spurtcommerce`** — MIT, 1,163 B, **zero commercial terms in the grant.**

⚠️ **Open-core status is NOT settled by these three rows.** Pass 80 enumerated second grant files and this
pass read primary ones; for `open-mercato` the question pass 80 and pass 81 both nominated — enterprise
packages against public pricing — **remains unpaid, and `open-mercato.com` is 403 at this session's proxy**
(`82-P4`).

## Pass 83 (2026-12-28) — the platform tier re-categorised from the TREE: one platform's wall is 8.6× bigger than published, one has a documented permissive path through it, and one's threshold finally has a number

Every figure below comes from a **complete tree enumerated from a `codeload.github.com` tarball at
`HEAD`**, not from a grant file and not from a pricing page (`twenty.com` and `open-mercato.com` are both
HTTP 403 `connect_rejected` at this session's proxy — third pass).

### 🔴 `crbnos/carbon` — RE-CATEGORISED: AGPL core with a 760-file commercial wall

**Was published as:** *"gates enterprise code with a filename infix `.ee.`"* — correct, and **less than
one eighth of the story.**

Its `LICENSE` clause 2 declares **two** Enterprise surfaces:

> *"The Enterprise files are (a) every file in the packages/ee directory, including its subdirectories,
> and (b) every file anywhere in this repository whose file name contains '.ee.' … They are licensed only
> under the Carbon Commercial License in packages/ee/LICENSE."*

| Surface | Files |
|---|---|
| (a) `packages/ee/**` | **672** |
| (b) basename contains `.ee.` | **88** |
| **Union, deduped** | **760** |

🔑 **The second grant exists and is readable**: `packages/ee/LICENSE`, **2,596 B**, *"Carbon Commercial
License"*, clause 1 — *"Viewing and sharing. You may view and download the Enterprise files."* **A
look-but-don't-run licence.** Cloning the repository is permitted; running those 760 files is not.

🔴 **26 of the 760 carry no in-file marker at all** — `packages/ee/LICENSE` itself,
`packages/ee/package.json`, five `AGENTS.md` and three `docs/*.md`. A header scanner sees **738**
(`SPDX-License-Identifier: LicenseRef-Carbon-Commercial`); the clause binds **760**. **The gap is
documentation and manifests — the files a developer reads first.**

**Globant verdict:** usable as an AGPL core. ⚠️ The walled modules are
`accounting/ui/IndirectRates/*` (10 files), `production/ui/MachineTime/*` (7) and
`settings/ui/Approvals/*` (5) — **indirect-rate accounting, machine-time capture and approval routing**.
If the engagement needs any of those, `carbon` is a paid platform, not an open one.

### ✅ `twentyhq/twenty` — RE-CATEGORISED UPWARD: the first permissive build path this KB has found into an AGPL platform

Published for two passes as *"gates enterprise code with an in-file comment `/* @license Enterprise */`"*.
True — **1,009 source files** carry it, reproduced exactly this pass. But the grant has **two further
clauses this KB never recorded**, and both help:

1. 🟢 **An MIT tier.** Clause 2: six named packages are **MIT, not AGPLv3** — the toolkit and component
   library. **Verified at the bytes:** `twenty-shared`, `twenty-ui`, `twenty-sdk`, `twenty-client-sdk`,
   `create-twenty-app`, `twenty-cli` — **6 of 6** carry `"license": "MIT"` in `package.json` **and** a
   `LICENSE` file at the package root. Plus everything under `packages/twenty-apps`.
2. 🟢 **An AGPLv3 §7 Additional Permission — the "Twenty Application Exception."** It grants rights over
   *"the published HTTP APIs (REST and GraphQL) and webhooks; the application manifest and configuration
   formats; logic functions executed by the platform's function runtime; front components rendered by the
   platform's component renderer; and the published Twenty SDKs."*

🔑 **An application built against Twenty's interfaces is not pulled into the network copyleft.** Every
prior pass of this KB priced `twenty` as an AGPL risk. **On the bytes it is the safest AGPL platform in
this tier** — provided you build *against* it (MIT SDKs + §7 exception) rather than *inside* it.

### 🔴 `pimcore/pimcore` — the Threshold is €5,000,000, group-aggregated, and decided at Pimcore's discretion

`LICENSE.md:37` — the free tier is for organisations with *"total global revenue not exceeding €5 million
(€5M) … annually"*, **and that test aggregates** *"any … company group whose total combined revenue
exceeds the Threshold."* Fees are chargeable *"retroactively from the date on which Customer exceeded"*,
and `LICENSE.md:41` excludes *"legal recourse … with regard to such decision of Pimcore."*

**Exactly one licence-bearing file exists in the whole 3,293-path tree**, so the enumeration is complete —
there is no second grant and no pricing annex to find. **`82-G1` is closed.**

**Globant verdict changes from *"agree a Threshold in writing"* to *"assume paid."*** €5M group revenue is
below the floor of almost any retail engagement.

### 🟢 `vendurehq/vendure` — the duplicate is retired, and the premise was wrong

Pass 82 nomination (6) asked which of `vendure-ecommerce/vendure` and `vendurehq/vendure` is *"the stale
mirror."* **Measured:** both slugs serve tarballs that are **md5-identical**
(`7e1aaf46b4c3a5778e6423d37f391122`, 48,034,982 B, 7,349 paths each), at HTTP 200, with **no redirect
visible to this session**, and `search/repositories` returns **`vendurehq/vendure`** (8,671★, pushed
2026-12-27) as the canonical name.

**There is no stale mirror. It is one repository under an old owner spelling**, and the
"byte-identical grants under two owners" pass 82 flagged as suspicious was the same grant seen twice.
⚠️ **Bound (`83-D2`):** the tarball-root test **cannot** distinguish owners when the repository *name* is
shared — both roots read `vendure-HEAD`. The disambiguation came from `search/repositories`, not from the
tree.

### 🟢 Permissive and clean at the bytes this pass

- **`openlup/openlup`** — Apache-2.0, **11,400 B**, tail read by hand: canonical close, **no appended
  terms**. Commerce engine covering checkout, subscriptions, **renewals**, payments and tax.
- **`AgenteLabs/flashy-ledger`** — Apache-2.0, **11,345 B**, canonical close, no appended terms.
- **`A-Comm-Tech/a-comm-evidence-protocol`** — Apache-2.0, **11,357 B**, canonical close, no appended terms.

---

## Pass 84 (2026-12-28) — a platform you cannot pin, and thirteen `AGENTS.md` files inside a commercial surface

### 🔴 `crbnos/carbon` publishes no tag. There is no version to put in a statement of work

This KB recommends carbon as a manufacturing-ERP commerce platform and has spent two passes measuring the
boundary of its Enterprise surface. This pass measured something more basic.

| Platform | Tags published (`git ls-remote --tags`) |
|---|---|
| `medusajs/medusa` | 14,949 |
| `twentyhq/twenty` | 748 |
| `pimcore/pimcore` | 364 |
| `vendurehq/vendure` | 299 |
| 🔴 **`crbnos/carbon`** | **0** |

**Zero tags of any kind** — not zero *releases*, zero tags. The positive control ran in the same command
on the same channel and returned four non-zero counts, so this is a property of the repository.

🔑 **What this costs an engagement, concretely:**

1. **There is no ref to name in a contract.** *"Built against carbon `HEAD`, 28 December 2026"* is the
   most precise statement available, and it is not a version.
2. **The Enterprise surface is unpinnable too.** The 672 / 88 / **760** / 738 / 26 figures this KB
   publishes describe a moving branch. A client's legal review approves a boundary that can move the next
   morning without a version number changing, **because there is no version number.**
3. **Diligence must therefore be re-run, not cited.** For carbon alone, every licensing finding in this KB
   carries an implicit *"as at the date measured"* that the other four platforms do not need.

**Mitigation a studio can actually apply:** pin to a **commit SHA** in the dependency manifest and record
the SHA in the deliverable, since carbon offers nothing else; and re-run the two-surface enumeration
(`compose/code/p84-two-ref/surface.py`) at delivery, not at kickoff. => `Pattern P84-1`.

🔁 **The surface itself reproduced exactly.** Carbon's declared surface at `HEAD` today against pass 83's
committed `HEAD` snapshot: **760 against 760, zero added, zero removed, 13,874 paths both times**, from a
tarball byte-identical at **42,951,466 B**, computed by a **differently-written instrument**. Pass 83's
headline figure is reproducible. It is simply reproducible about a moving target.

### 🔴 Thirteen `AGENTS.md` files sit inside the Enterprise surface and carry no licence marker

`84-P3`, **HIT at 20 of 26 against a bar of 8** — 2.5× the sealed bar. Of the **26** files that are inside
carbon's declared gated surface and carry **no** `SPDX-LicenseRef` marker:

| Class | Count | What they are |
|---|---|---|
| **doc** | **17** | **13 of them `AGENTS.md`** — `packages/ee/AGENTS.md` and twelve per-module ones (jira, linear, ramp, onshape, oee, mount, workflows, stripe-connect, issue-sync, indirect-rates, contract-financing, project-control) — plus three Xero integration docs and a workflow event catalogue |
| **manifest** | 2 | `packages/ee/package.json`, `packages/ee/tsconfig.json` |
| **other** | 1 | 🔴 **`packages/ee/LICENSE` itself** — the second grant file is inside the gated surface and carries no marker |
| **source** | 6 | four `.generated.ts` catalogue files, a `paperless-parts` client, `sst-env.d.ts` |

🔑 **For an AI studio this is the most directly relevant fact in the whole platform.** `AGENTS.md` is the
file an agent reads to learn how to work in a repository, and it is the file a consultant copies into a
proposal to show they understand the system. **Thirteen of them are Enterprise-licensed and say nothing
about it** — no header, no marker, nothing a grep for the carve-out would catch. Pass 83's nomination
named this risk from the class counts alone; the classification confirms it and names the modules.

🔴 **And the manifests are the ones that get copied into builds.** `packages/ee/package.json` is unmarked
and inside the surface: a dependency graph assembled from manifests pulls in a gated package with no
licensing signal attached to the file that pulled it.

### 🆕 Two platform rows, both verified at the bytes

- **[`mrkhoa99/ecomminux`](https://github.com/mrkhoa99/ecomminux)** — **Apache-2.0, 11,358 B, canonical
  close, no appended terms.** An open-source commerce platform **in Rust**. This KB's platform tier had no
  Rust entry; for a client already on a Rust service estate it removes a language boundary that previously
  forced a Node or PHP platform. **1★ — early, and recorded as early.**
- **[`hajekim/gougle-store`](https://github.com/hajekim/gougle-store)** — **Apache-2.0, 11,358 B, canonical
  close.** Korean retail AI-agent architecture: a BigQuery `AGENTS` schema, OKF v0.3, LangChain/LangGraph.
  **APAC-placed**, and the rare row that publishes its *agent-to-warehouse schema* rather than its UI.

⚠️ **Neither has been checked for submodules** (`84-G2`). After this pass's `.gitmodules` finding, *"the
licence file we read is the licence that governs the tree"* is an assumption, not a measurement, until
`.gitmodules` has been fetched — and for these two it has not.

---

## Pass 85 (2026-12-28) — the vertical tier's licence answers re-read, and the biggest commerce platform in the file had `?` in its cell

**[unit = repositories; denominators stated per block. Raw:
`compose/code/p85-submodules/qmark_reread_corrected.tsv`, `clauses85.tsv`, `gitmodules.tsv`.]**

### 🔴 `85-P2` — nomination (2) of pass 81 paid after four passes, and REFUTED as sealed

**[unit = repositories; denominator = the **5** distinct slugs this KB publishes with a bare `?` in a
licence cell, enumerated at seal time by `grep '| ? |'` over all eight content files]**

The sealed bar was *"at least 2 of the 5 resolve to a named licence family at one of 15 grant-file
spellings."* **At the sealed 15 spellings: 0 of 5.** 🔴 **REFUTED.** At a corrected 26: **1 of 5** — still
under the bar. **The slot fails on both readings and the failure is the finding.**

| Slug | Grant file found | B | Family (title block) |
|---|---|---|---|
| 🥇 [woocommerce/woocommerce](https://github.com/woocommerce/woocommerce) | **`license.txt`** | **19,288** | **GPL-2.0** |
| [AneeshYadav2419/multivendor-ecom](https://github.com/AneeshYadav2419/multivendor-ecom) | — | — | none at 26 spellings |
| [IFAKA/shelfops](https://github.com/IFAKA/shelfops) | — | — | none at 26 spellings |
| [Jaal-Yantra-Textiles/v2](https://github.com/Jaal-Yantra-Textiles/v2) | — | — | none at 26 spellings |
| [officialmrcoder/New-Mughal-Paint](https://github.com/officialmrcoder/New-Mughal-Paint) | — | — | none at 26 spellings |

🥇 **WooCommerce — one of the largest retail commerce platforms in the world — sat in this KB's tables
with `?` for its licence, and it is GPL-2.0.** That is the single most engagement-relevant licence answer
in the whole vertical tier: **copyleft, at the storefront layer, on a platform a client may already be
running.** It was never unknowable; **it was one lowercase spelling away.**

🔑 **The honest second result:** the remaining **four carry no grant file at any of 26 spellings.** `?`
understated one row and, for four rows, was **too generous** — "unknown" reads as "probably fine", and
**no grant at 26 spellings is not unknown, it is unlicensed.** Those four cannot be built on at all.

### 🔴 `85-D1` — the defect was in this pass's own sealed instrument

`raw.githubusercontent.com` is **case-sensitive**, and the 15-spelling list sealed in `85-P2` contains
`LICENSE.txt`, `LICENCE.txt` and `license.md` but **not `license.txt`** — the WordPress/GPL ecosystem's
commonest spelling:

| Spelling on `woocommerce/woocommerce` | Status | B |
|---|---|---|
| `LICENSE` · `LICENSE.md` · `LICENSE.txt` · `License.txt` · `licence.txt` · `license` · `COPYING.md` | **404** | 14 |
| 🟢 **`license.txt`** | **200** | **19,288** |

🔑 **And this KB's own prose names the string `license.txt` 126 times.** The vocabulary that decides
whether a repository is licensed omits a spelling the surrounding text uses in three figures.
=> `Pattern P85-3`.

### 🔴 `85-D2` — a GPL-2.0 body classified as LGPL by its own text

The first classifier reported `woocommerce/woocommerce` as **LGPL**. The file is
**`GNU GENERAL PUBLIC LICENSE, Version 2, June 1991`**. It was misfiled because **GPL-2.0's own text names
the Lesser GPL twice** — in the preamble (*"the GNU Lesser General Public License instead"*) and in the
closing *"How to Apply These Terms"* section — and a `grep` for `LESSER` anywhere in the body matches
both. **A licence body that names another licence is a homograph trap**, precisely as `NOTICE` was in
`84-D2`.

**Fixed by anchoring the test to the TITLE BLOCK** — `family.sh` reads the first five non-blank lines and
lets the body decide nothing. **Controlled in the same command**: `GPL-2.0` ✓, `MIT` ✓ (tau2-bench),
`Apache-2.0` ✓ (superset). => `Pattern P85-4`. **Noise series #468.**

### Submodules under the platforms this file recommends — `85-P1` HIT

**Nineteen of the 35 carriers are rows in this file.** The full table is in `repos/trending.md` under this
pass. The four that change a build/buy answer:

| Platform | Submodules | First path | Why it matters here |
|---|---|---|---|
| [snowplow/snowplow](https://github.com/snowplow/snowplow) | **39** | `1-trackers/javascript` | the **trackers** — the product surface — are outside the tree |
| [matomo-org/matomo](https://github.com/matomo-org/matomo) | **17** | `plugins/SecurityInfo` | the **plugins**, i.e. the extensibility story, are vendored |
| [getlago/lago](https://github.com/getlago/lago) · [checkmarble/marble](https://github.com/checkmarble/marble) | 2 each | **`api`** | **the server itself is a submodule**; the "platform" repo is a pointer |
| [frePPLe/frepple](https://github.com/frePPLe/frepple) | 1 | `freppledb/odoo/odoo_addon` | **the recommended Odoo bridge is not in frepple's tree** |

🔴 **`85-G1`:** `.gitmodules` records a **URL, not a licence**; **no submodule grant has ever been read**.
Every "licence posture" statement in this file is scoped to the superproject.

### 🟢 The vertical tier's MIT / Apache cells hold up

**24 of 25** sampled MIT/Apache-2.0 cells carry all six canonical clauses (`85-P6`, bar ≥ 23, **HIT**),
including **[`Sylius/Sylius`](https://github.com/Sylius/Sylius)** (MIT, 1,069 B),
**[`GreaterWMS/GreaterWMS`](https://github.com/GreaterWMS/GreaterWMS)** (Apache-2.0, 11,357 B) and
**[`Tracardi/tracardi`](https://github.com/Tracardi/tracardi)** (MIT, 1,069 B via `LICENSE.md`). **The one
failure in 25 is `Canner/WrenAI`**, whose licence file names no family — corrected in `agents/top.md`
this pass.

### Platform candidates from the mandated vertical query — searched, and mostly already held

The mandated query `open source platform retail ERP CRM MIT Apache` returned **`Apache OFBiz`** (held, 41
occurrences), **`oms-erp`** (held, 38) and **`Open Mercato`** (held, 18). 🔴 **Nothing new.** The query is
**saturated for this KB** and the result is written down as a researched nil rather than left blank. The
one genuinely new platform-layer row this pass came from a *protocol* query, not a vertical one:
**[`bepleez/intent-commerce-protocol`](https://github.com/bepleez/intent-commerce-protocol)** (Apache-2.0,
11,359 B, HEAD `fb82729b638b`), 🔴 **UNPLACED** — `gh api users/{login}` is HTTP 403 on this session.

---

## Pass 86 (2026-12-28) — the platform tier's vendored grants, and the mandated query saturated for a second pass

**[measured, unit = platforms; denominator = the subset of this KB's recommended platforms that bear
submodules — enumerated by pass 85, grants read this pass. Raw: `compose/code/p86-submodule-grants/`.]**

### What the recommended platforms vendor underneath themselves

| Platform (published here) | Its own grant | Submodules | Their grants | Verdict for a studio |
|---|---|---|---|---|
| [fleetbase/fleetbase](https://github.com/fleetbase/fleetbase) | **AGPL-3.0** | 14 | **14 × AGPL-3.0** (34,353 B each) | 🟢 **consistent** — the whole tree is AGPL and the network clause applies to all of it |
| [matomo-org/matomo](https://github.com/matomo-org/matomo) | **GPL-3.0** | 17 | **16 × GPL-3.0**, 1 with no grant file (`matomo-org/matomo-icons`) | 🟡 consistent, **minus one unlicensed icon set** |
| [getlago/lago](https://github.com/getlago/lago) | **AGPL-3.0** | 2 | **2 × AGPL-3.0** (`lago-api` 34,523 B, `lago-front` 34,522 B) | 🟢 consistent |
| [snowplow/snowplow](https://github.com/snowplow/snowplow) | **Apache-2.0** | 39 | **15 restricted**, incl. 1 non-commercial | 🔴🔴 **DIVERGENT — see `agents/top.md`** |
| [checkmarble/marble](https://github.com/checkmarble/marble) | **Elastic License 2.0** | 2 | `marble-backend`, `marble-frontend` — **both Elastic License 2.0** (3,862 / 3,861 B) | 🟡 consistent, and **none of it is open source** |
| [innocommerce/innoshop](https://github.com/innocommerce/innoshop) | **OSL-3.0 + 4 conditions** | 1 | 🔴 **unauditable** (SSH-only vendor host) | 🔴 cannot be cleared |
| [frePPLe/frepple](https://github.com/frePPLe/frepple) | **MIT** (via `COPYING`, 1,511 B) | 1 | `freppledb/odoo/odoo_addon` | the **Odoo** bridge is a submodule, not vendored source |
| [apache/superset](https://github.com/apache/superset) | **Apache-2.0** | 2 | **2 × MIT** (both GitHub Actions) | 🟢 consistent |

🔑 **The copyleft platforms are the clean ones.** `fleetbase` (14/14 AGPL), `lago` (2/2 AGPL) and
`matomo` (16/17 GPL) are **internally consistent to the byte** — identical licence sizes across every
submodule. **The one tier that diverges is the permissive one.** A studio's instinct that "AGPL is the
risky row and Apache is the safe row" is **exactly inverted** on this evidence: the AGPL platforms tell
you the truth in one file, and the Apache-2.0 platform hides fifteen restricted grants one level down.
=> `Pattern P86-2`.

### 🔴 `python-escpos` — an MIT receipt printer library with a share-alike database inside

[`python-escpos/python-escpos`](https://github.com/python-escpos/python-escpos) is published here as
**MIT** (1,097 B) and that is correct. Its one submodule,
[`receipt-print-hq/escpos-printer-db`](https://github.com/receipt-print-hq/escpos-printer-db), is
**Creative Commons** (18,651 B) — the *printer capabilities database*, not code. **A POS deliverable that
embeds the capability data inherits a content licence with attribution and share-alike terms that the
MIT cell does not mention.** This is the smallest divergence of the pass and the most likely to reach an
actual retail engagement, because **every ESC/POS integration uses that database.**

### The mandated vertical query — saturated for a SECOND consecutive pass

`open source platform retail ERP CRM MIT Apache` returned **Apache OFBiz** (held, **42** occurrences),
**oms-erp** (**39**), **Open Mercato** (**19**), **Dolibarr** (**28**), **opentaps** (**4**, and GPLv2 so
out of scope), **EspoCRM** (**9**). 🔴 **Nothing new.** The single token with 0 prior occurrences was
**Openbravo**, which the search returned only as a **malformed SourceForge URL**
(`sourceforge.net/projects/openbravo/%7C{{`) and **not as a GitHub repository**. 🔴 **It is NOT added as
a row**: no verified repo URL, no read licence. **A token with zero occurrences is not a finding; it is a
candidate, and this one did not survive verification.** => the rule of `85-D5`, applied before the row
was written rather than after. **Noise series #485.**

---

## Pass 87 (2026-12-28) — the vertical query saturates for a THIRD pass, and two real platforms arrive from this KB's own unread bytes

**[unit = platforms; denominator = the tokens `open source platform retail ERP CRM MIT Apache` returns,
each counted by `grep -c` over the eight content files before the novelty claim]**

### The mandated vertical query — saturated for a THIRD consecutive pass

| Token returned | Prior occurrences in this KB | Verdict |
|---|---|---|
| **Apache OFBiz** (ERP/CRM/e-commerce/SCM, Apache-2.0) | **42** | held |
| **oms-erp** (`FJ-OMS/oms-erp`, Apache-2.0, ~354★) | **39** | held |
| **Open Mercato** (MIT, ~1,964★) | **19** | held |
| **Dolibarr** (ERP/CRM for SMEs) | **28** | held |
| **opentaps** (GPLv2 — out of permissive scope) | **4** | held |
| **EspoCRM** | **9** | held |
| **Openbravo** | — | 🔴 **returned only as a malformed SourceForge URL** (`sourceforge.net/projects/openbravo/%7C{{`), **not as a GitHub repository** |

🔴 **Nothing new, for the third pass running.** The Openbravo token is **the same malformed URL pass 86
recorded**, which means the query is not merely saturated — it is returning *byte-identical broken
output* across passes. **It is NOT added as a row**: no resolvable repo URL, no read licence. **A token
with zero occurrences is a candidate, not a finding, and this one has now failed verification twice.**

### 🟢 Two real vertical platforms, licence read from bytes this KB already held

Neither came from the mandated query. Both came from re-reading **376 licence bodies already committed
to this repository** (`compose/code/p87-tsv-repair/`), where both had been sitting as `UNKNOWN`.

| Platform | Repo | Licence (**read, not inferred**) | ★ | Last push | What you would customise |
|---|---|---|---|---|---|
| **Carbon** | [crbnos/carbon](https://github.com/crbnos/carbon) | **AGPL-3.0** | 2,935 | 2026-12-28 | Manufacturing **ERP + MES + QMS** in one tree: quoting, MRP, inventory, shop floor, quality, logistics. The closest thing in this KB to "Odoo for discrete manufacturing" |
| **BeikeShop** | [beikeshop/beikeshop](https://github.com/beikeshop/beikeshop) | 🔴 **OSL-3.0** | 2,012 | 2026-12-25 | Laravel storefront: multi-language, multi-currency, plugin architecture |
| **Foodsoft** | [foodcoops/foodsoft](https://github.com/foodcoops/foodsoft) | **AGPL-3.0** | 362 | 2026-12-27 | Non-profit food co-op: product catalogue, group ordering, accounting, member job scheduling |

🔴 **BeikeShop's `OSL-3.0` is the licensing trap of this set, and it is the one a listicle will call
"open source Laravel eCommerce" without qualification.** OSL-3.0 is the same family as **Magento's**
licence, which this file already flags: its reciprocal obligation attaches on **external deployment**,
not only on distribution. A client storefront built on BeikeShop and served to the public is an
*external deployment*. **This is not an MIT storefront and must not be slotted in as one.**

🔑 **Carbon is the genuinely useful arrival.** A retail or consumer-goods engagement that needs the
*supply* side — made-to-order quoting, MRP, shop-floor quality — has had no permissive option in this
file. Carbon is AGPL-3.0, which means: **deploy it as the client's own system, put an agent layer on top,
do not link it into a product the client ships.** That is a normal and workable engagement shape, and it
is the honest one.

### 🔴 What the licence column does NOT tell you, measured on this tier

[`formbricks/formbricks`](https://github.com/formbricks/formbricks) (13,458★) presents as **AGPL-3.0**.
Its licence body's first three non-empty lines are **not a licence title at all** — they are a carve-out
preamble: *"Copyright (c) 2024 Formbricks GmbH / Portions of this software are licensed as follows: /
- All content that resides under the `apps/web/modules/ee` directory … is licensed under the license
defined in `apps/web/modules/ee/LICENSE`."* **The AGPL title sits at non-empty line 7, below the
carve-out.** 🔴 **The headline licence of an open-core platform is the licence of the part they gave
away.** This is the population `p82-census-carveout` was built to study, and it is the same population
that defeated pass 86's three-line classifier — **the carve-out that hides the terms also hides the
title.**

**Noise series #495.**

---

## Pass 88 (2026-12-28) — four platform licences in this layer cannot be written in one cell, and three of them split by file path

**[unit = vertical platforms catalogued in this file; denominator = the **377**-body committed corpus
(`compose/code/p88-multi-family/corpus88.tsv`), of which the platform-tier bodies are a subset; every
classification re-read from committed bytes, **zero network**]**

🔑 **This layer is where retail's licensing traps live, and pass 88 found the trap is now structural
rather than factual.** Earlier passes established that the headline licence of an open-core platform is
the licence of the part they gave away (`p82-census-carveout`). Pass 88 establishes something narrower
and worse for a single-valued schema: **four platforms in this tier declare two or more licence families
in one grant file, and the split is by FILE PATH or FILE EXTENSION — not by component, not by edition,
and not by anything a package manifest records.**

| Platform | This KB's cell | What the grant file declares | Where the boundary actually runs |
|---|---|---|---|
| [`meilisearch/meilisearch`](https://github.com/meilisearch/meilisearch) | `BUSL` | **`MULTI:BUSL+MIT`** (+ OpenLDAP) | **Three** licences: MIT core, **BUSL-1.1** for the Enterprise Edition parts, **OpenLDAP** for the LMDB connector (`heed`). Reverts to MIT after 4 years |
| [`twentyhq/twenty`](https://github.com/twentyhq/twenty) | `AGPL` | **`MULTI:AGPL+MIT`** | AGPLv3, **except** files carrying `/* @license Enterprise */` (commercial) and **MIT** packages: `twenty CLI`, `twenty-sdk`, `twenty-client-sdk`, `create-twenty-app`, `twenty-shared`, `twenty-ui`, `packages/twenty-apps` |
| [`esphome/esphome`](https://github.com/esphome/esphome) | `MIT` → `GPL` | **`MULTI:GPL+MIT`** | **By file extension.** `.c .cpp .h .hpp .tcc .ino` → **GPLv3**; Python and everything else → **MIT** |
| [`willowridge1234/new-liquor-license-data-guide`](https://github.com/willowridge1234/new-liquor-license-data-guide) | `CC` | **`MULTI:CC+MIT`** | Documentation and fictitious examples **CC-BY**; code in `tools/` and `tests/` **MIT** |

🔴 **What this does to a customisation engagement.** Every one of the four is a platform a studio would sit
an agent layer on top of, and in three of them **the question "may we ship this?" has no answer at the
repository level — only at the path level.** A vendoring step that copies a directory, or a build that
links a runtime, crosses the boundary silently:

- `esphome` — a store-sensor build that compiles **any** `.cpp` is GPLv3, however much of the product is
  the MIT Python. **The extension list is the licence.**
- `twenty` — the AGPL obligation attaches on **network deployment**. The MIT escape hatch is the SDK and
  the UI library, i.e. **the parts a studio integrates WITH**, not the server it would operate.
- `meilisearch` — sharding and multi-node are the features a retail catalogue at scale needs, and they
  are **exactly** the BUSL-1.1 parts. `qdrant/qdrant` (Apache-2.0) remains this KB's safe default for that
  reason, as already recorded.

🥇 **`88-G1` — and it is why this went unmeasured for 25 passes.** `esphome`'s declaration is a
**92-character** sentence: *"The ESPHome License is made up of two base licenses: MIT and the GNU GENERAL
PUBLIC LICENSE."* A title rule capped at 80 characters rejects it for length; a grant-verb rule rejects it
because *"is made up of"* is not a grant. **A COMPOSITION statement is a third kind of line and it is long
BECAUSE it names two licences.** Every licence reader this KB has written — `classify3` through
`classify6` — had exactly two channels and was blind to it.

### 🟢 What is NOT wrong in this layer, said explicitly

The source-available rows in this tier are **already correctly flagged**: `checkmarble/marble` (Elastic
License 2.0, *"source-available, not permissive"*, recorded by pass 84), `openoms-org/openoms` (Elastic
License 2.0), `elastic/elasticsearch` (the AGPL/SSPL/Elastic triple), `innocommerce/innoshop`
(OSL-3.0). **`88-P6` measured 0 rows in the foundations tier that recommend a non-commercial dependency
without flagging it.** 🔑 **After 25 passes of finding licence traps, the honest finding is that this
KB's platform-tier licence cells are now sound on the FAMILY axis and unsound only on the CARDINALITY
axis — it records the right licence and cannot record the second one.**

**Noise series #503.**


---

## Added 2026-12-28 (pass 89) — a platform tier whose licence traps are now in the MODULE, not the repository

**Noise series #511.**

### `open-mercato/open-mercato`: an MIT core with four commercial modules, and the KB filed all four as `UNKNOWN`

`89-P1` sorted the 44 bodies `classify7` cannot classify. **Five of them belong to
`open-mercato/open-mercato`**, which several public listicles — and one result from this pass's
own mandated query — describe simply as *"MIT-licensed and self-hostable"*:

| Grant file in this corpus | What it actually says |
|---|---|
| `packages/enterprise/LICENSE.md` | *"`@open-mercato/enterprise` and every companion `packages/enterprise-*` package …"* — **commercial** |
| `packages/enterprise-kms-driver-aws/LICENSE.md` | *"`@open-mercato/enterprise-kms-driver-aws` is commercial software"* |
| `packages/enterprise-queue-kafka/LICENSE.md` | *"… is commercial software"* |
| `packages/enterprise-search-algolia/LICENSE.md` | **commercial**; only the default OpenAI OCR provider stays MIT |
| `.ai_specs/LICENSE.md` | *"Specifications Licensing Notes"* — MIT **and** Enterprise specs in one folder |

🔑 **This is the cardinality thesis at its sharpest, and it is not about a repository at all.**
The boundary is the **npm package**: `@open-mercato/core` is MIT, `@open-mercato/enterprise-*` is
not, and the two ship from the same tree. **A studio that answers *"may we ship this?"* at the
repository level answers it for the core and gets the search, queue and KMS drivers wrong —
exactly the three a production commerce deployment needs.** Pass 88 located the boundary in a path
or a file extension; here it is in `package.json`'s `name` field.

### The same shape, one layer out: a grant scoped by ARTEFACT KIND

`nexscope-ai/nexscope-ecommerce-api` (20★) is titled **`MIT License (code only)`** and excludes
*"the API documentation, catalog, definitions, or sample data"* plus *"access to the Nexscope API
service."* **`classify7` returns bare `MIT`** (measured this pass). For a commerce-data platform
the excluded set is the platform.

### Platform-tier licences re-affirmed, not re-typed

Verified by reading this pass: [mrkhoa99/ecomminux](https://github.com/mrkhoa99/ecomminux)
**Apache-2.0** (11,358 B) — an open-source commerce platform in Rust, 1★, a genuinely early
project recorded at its real size; [medusajs/medusa](https://github.com/medusajs/medusa) **MIT**
(`LICENSE@master`, 1,075 B) against an API field of `NOASSERTION`;
[XXm222/ecommerce-batch-listing](https://github.com/XXm222/ecommerce-batch-listing) **Apache-2.0**
(11,288 B), a batch-listing console for Pinduoduo, Taobao/Tmall and Douyin.

🔑 **After 26 passes of licence sweeping the honest summary of this tier has changed.** Pass 88
concluded the platform cells are *"sound on the FAMILY axis and unsound only on the CARDINALITY
axis."* **Pass 89 narrows that: the cardinality failure is not random — it is systematically a
COMMERCIAL module hidden behind a permissive core**, and it has a consistent tell, which is that
the permissive name appears in the repository root and the commercial one appears deeper.
