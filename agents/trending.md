---
industry: retail
region: Global
updated: 2026-12-28
---
# 📈 Agents Trending — Retail & Consumer

> **Append-only.** Newest dated section on top; history preserved below. This file tracks **agents and
> agent-facing tooling**. For infrastructure and platform repos see `repos/trending.md` — until today the
> two files were byte-identical, so the agents/repos distinction never actually existed in this KB.



## 2026-12-28 (pass 89) — the agent query returns real repos for a fifth pass and the licence FIELD is wrong on two of eleven, both in the permissive direction

**Noise series #508.**

**What the four mandated global queries actually returned this week**, all licences **read** at
four spellings × two branches, never taken from the API field:

| Repo | API `license` field | Grant file READ | Stars | Pushed |
|---|---|---|---|---|
| [nexscope-ai/nexscope-ecommerce-api](https://github.com/nexscope-ai/nexscope-ecommerce-api) | `NOASSERTION` | 🔴 **MIT *code only*** — catalog/definitions/sample data excluded | 20 | 2026-12-28 |
| [medusajs/medusa](https://github.com/medusajs/medusa) | `NOASSERTION` | **MIT** (`LICENSE@master`, 1,075 B, *"The MIT License (MIT)"*) | 37,943 | 2026-12-28 |
| [dlazy-ai/ecommerce-skills](https://github.com/dlazy-ai/ecommerce-skills) | MIT | MIT (1,062 B) | 116 | 2026-12-28 |
| [XXm222/ecommerce-batch-listing](https://github.com/XXm222/ecommerce-batch-listing) | Apache-2.0 | Apache-2.0 (11,288 B) | 59 | 2026-12-28 |
| [frmoretto/agentic-standards-map](https://github.com/frmoretto/agentic-standards-map) | CC-BY-4.0 | CC-BY-4.0 (18,657 B) | 7 | 2026-12-28 |
| [mrkhoa99/ecomminux](https://github.com/mrkhoa99/ecomminux) | Apache-2.0 | Apache-2.0 (11,358 B) | 1 | 2026-12-28 |
| [Trapa-Eureka/retail-mcp](https://github.com/Trapa-Eureka/retail-mcp) | MIT | MIT (1,069 B) | 0 | 2026-12-28 |
| [Stviat/retail-insight-agent](https://github.com/Stviat/retail-insight-agent) | MIT | MIT (1,063 B) | 0 | 2026-12-28 |
| [Monokayser/ai-ecommerce-analytics](https://github.com/Monokayser/ai-ecommerce-analytics) | MIT | MIT (1,067 B) | 2 | 2026-12-28 |
| [nexscope-ai/nexscope-ecommerce-skills](https://github.com/nexscope-ai/nexscope-ecommerce-skills) | `NONE` | no grant file at **15** spellings × 2 branches — 🔴 but its **README badge reads `License: Proprietary`** | 156 | 2026-12-28 |
| [qwqess121/ecommerce-ai-skills](https://github.com/qwqess121/ecommerce-ai-skills) | `NONE` | no grant file at **15** spellings × 2 branches, and **no README declaration either** | 24 | 2026-12-28 |

🔑 **Two of eleven API fields are wrong and both err permissively**: `NOASSERTION` on a plain MIT
(`medusa`) understates, and `NOASSERTION` on a *scoped* MIT (`nexscope-...-api`) hides a carve-out.
**88-P3 established that `NOASSERTION` is a true record of what the API answered. Pass 89 adds
that it is a true record of an answer you cannot act on.**

🥇 **THE WEEK'S REAL SIGNAL IS A LANGUAGE, NOT A FRAMEWORK.** The highest-starred *new* retail
agent repositories this week are **Chinese-language e-commerce "skill libraries"** — portable
`skill.md` collections for marketplace research, listing generation and product imagery
(`dlazy-ai/ecommerce-skills` 116★ MIT, `nexscope-ai/nexscope-ecommerce-skills` 156★ **unlicensed**,
`qwqess121/ecommerce-ai-skills` 24★ **unlicensed**, `XXm222/ecommerce-batch-listing` 59★ Apache-2.0
covering Pinduoduo/Taobao/Douyin). **Two of the four carry no grant file at 15 spellings × 2
branches — and they are not the same case**: `nexscope-...-skills` declares `License: Proprietary`
in a **README badge**, while `qwqess121/...` declares nothing anywhere. 🔑 **A fourth declaration
channel, and the only one outside a licence file.** Placed under APAC in `intel/market.md`.


## 2026-12-28 (pass 88) — the agent query saturates for a FOURTH pass, and the only new agent-layer fact came from a classifier that found a kind of licence line nobody had named

**[unit = agents and agent-facing repositories; denominator = the 16 tokens returned by the four mandated
regional queries plus the global agent query, each probed with `grep -ril --include='*.md'` against this
KB's own `.md` corpus; two positive controls and two negative controls declared before the probe ran
(`compose/code/p88-regional/novelty88.sh`, `novelty88.tsv`)]**

🔴 **`88-P5` HIT, and it is the sixth consecutive saturation.** **16 of 16 tokens are already held: NEW =
0, saturation = 100.0 %.** The global agent query (`top open source AI agents retail {year} github MIT`)
returned, for the fourth pass running, **no retail-specific agent at all** — its hits are general
framework round-ups (LangGraph, Flowise, KaibanJS, Pydantic AI, OpenAI Agents SDK). The one retail-named
repository any query surfaced, **NVIDIA's `Retail-Agentic-Commerce`** (reference implementation of ACP and
UCP, ~93 stars), is **already in `agents/top.md`** — `grep` finds it in **11** of this KB's files.

🔑 **The controls are why that zero is reportable.** `Rewiring retail in Europe` and
`Agentic Commerce Protocol` were declared as positive controls and both printed `HELD`; two impossible
tokens were declared as negative controls and both printed `NEW`. **A probe that cannot print `NEW` is
not measuring novelty**, and pass 84 shipped exactly that defect in reverse (32 of 32 `NEW` because the
denominator did not exist).

🔴 **`88-D4`, and it is the dangerous direction.** The probe's first version ran
`grep -ril -- "$2" --include='*.md' .`. **`--` before `--include` makes `grep` treat the option as a
FILENAME**, so the probe searched the entire tree — `.git` objects, TSVs, shell scripts — instead of the
`.md` corpus, and reported `Retail-Agentic-Commerce` in **49** files where the real figure is **11**. The
error inflates `HELD`, i.e. **it manufactures the very saturation this slot exists to measure.** Caught
only because 49 looked too high for a repository name and was checked by hand.

### The one agent-layer fact that is new, and it came from the corpus rather than the web

Classifying this KB's own 377 committed licence bodies with a multi-grant branch
(`compose/code/p88-multi-family/`) found **7 genuinely multi-licensed bodies, all 7 verified by reading
them, zero false positives.** Two are agent-adjacent commerce infrastructure this KB recommends:

| Body | Previously recorded as | Actually declares | Why it matters to an agent build |
|---|---|---|---|
| [`meilisearch/meilisearch`](https://github.com/meilisearch/meilisearch) | `BUSL` | **`MULTI:BUSL+MIT`** | The retrieval layer under most agent product search. MIT core, **BUSL-1.1 EE** for sharding/multi-node, plus an **OpenLDAP** clause on the LMDB connector — three licences in one file |
| [`twentyhq/twenty`](https://github.com/twentyhq/twenty) | `AGPL` | **`MULTI:AGPL+MIT`** | CRM an agent writes into. AGPLv3 **except** per-file `/* @license Enterprise */` commercial files and **MIT** SDK/CLI/UI packages |
| [`esphome/esphome`](https://github.com/esphome/esphome) | `MIT`, then `GPL` | **`MULTI:GPL+MIT`** | Store-sensor firmware. **GPLv3 for C++/runtime, MIT for Python** — the split is by FILE EXTENSION |

🥇 **`88-G1` — the declaration lives in a line that is neither a title nor a grant.** `esphome` came back
single-valued `MIT` because its only multi-licensing sentence — *"The ESPHome License is made up of two
base licenses: MIT and the GNU GENERAL PUBLIC LICENSE."* — is **92 characters**, so a `<= 80` title rule
rejects it, and it carries **no grant verb**, so a grant regex rejects it too. **A COMPOSITION statement
is a third kind of line, and it is long precisely because it names two licences.** Pass 87 wrote *"no
widening of any window fixes this"* and was right for a reason it had not identified.

🔴 **What an agent engagement should take from this:** **three of the seven multi-licensed bodies split
their licence by FILE PATH or FILE EXTENSION, not by component.** A studio that vendors "the MIT part" of
`esphome` by copying a directory has not read the rule — the rule is `.c/.cpp/.h/.hpp/.tcc/.ino are
GPLv3`. **No SPDX field in any manifest carries that.**

**Noise series #500.**

## 2026-12-28 (pass 87) — the mandated agent query returns nothing retail for a THIRD pass, and the one agent row that moved was corrected from bytes this KB already owned

**[unit = agents; denominator = the tokens the mandated query returns, each counted by `grep -c` against
the eight content files BEFORE the novelty claim was written]**

🔴 **`top open source AI agents retail 2026 github MIT` returned no retail-specific agent for the third
consecutive pass.** What it returns is a general-purpose roundup tier — OpenHands (MIT), Hermes Agent
(MIT), DeerFlow (MIT), LangChain (MIT), CrewAI, Browser-Use. **None of these is a retail agent and none
is added as one.** The only retail token in the result set,
[`NVIDIA-AI-Blueprints/Retail-Agentic-Commerce`](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce),
is held at **103+** prior occurrences.

- 🆕 **One genuinely new datapoint about that held repo**, dated: Trendshift reports **12 stars gained
  and 64 merged PRs over 25 Oct – 16 Dec 2026**. That is maintenance velocity without audience growth —
  **a reference implementation, not a project with a community.** Treat it as sample code to read, not a
  dependency to adopt.
- 🔴 **The roundups disagree with themselves on the only number they publish.** Hermes Agent is given as
  **180,000** stars by one list and **205k** by another, OpenHands as **89,000** and **86.9k**, in results
  returned by the same query on the same day. **A star count from a listicle is not a measurement**; every
  figure in the row set below comes from `gh api search/repositories`, which is the channel that works
  on this session.

### 🟢 Nine rows re-licensed from bytes this KB already held — zero network for the licence itself

`classify6` (see `compose/code/p87-tsv-repair/`) re-read **376 licence bodies already committed to this
repository** and resolved **18** that every prior classifier returned as `UNKNOWN`. Nine carry a real
`owner/repo` slug, and all nine were verified to **resolve** with `git ls-remote` and enriched with
`gh api search/repositories` before being written here.

| Repo | Licence (read, not inferred) | ★ | Last push | What it is |
|---|---|---|---|---|
| [formbricks/formbricks](https://github.com/formbricks/formbricks) | **AGPL-3.0** + `ee/` carve-out | 13,458 | 2026-12-28 | Open-source Qualtrics alternative — survey/feedback capture for CX teams |
| [crbnos/carbon](https://github.com/crbnos/carbon) | **AGPL-3.0** | 2,935 | 2026-12-28 | Manufacturing ERP, MES and QMS: quoting, MRP, inventory, shop floor, quality |
| [beikeshop/beikeshop](https://github.com/beikeshop/beikeshop) | **OSL-3.0** | 2,012 | 2026-12-25 | Laravel eCommerce platform, multi-language, multi-currency |
| [foodcoops/foodsoft](https://github.com/foodcoops/foodsoft) | **AGPL-3.0** | 362 | 2026-12-27 | Non-profit food co-op management: catalogue, ordering, accounting, job scheduling |
| [weningerleon/TextileDefectDetection](https://github.com/weningerleon/TextileDefectDetection) | **AGPL-3.0** | 74 | **2020-08-13** | Defect detection in plain-weave fabrics by yarn tracking (paper implementation) |
| [nickles-lee/hkg_SCOURGE](https://github.com/nickles-lee/hkg_SCOURGE) | **AGPL-3.0** | 71 | 2026-12-26 | Rooting runbook / firmware build for Linux-based Gen5W head units |
| [lexifina/brazil-law](https://github.com/lexifina/brazil-law) | **Public domain** | 43 | 2026-12-19 | Brazilian law history, one commit per law taking effect |
| [USEPA/USEEIO_API](https://github.com/USEPA/USEEIO_API) | **Public domain** (US Gov) | 13 | 2026-06-24 | US environmentally-extended input-output API — **repo states DEPRECATED** |
| [afkzonagroup/plotline](https://github.com/afkzonagroup/plotline) | **AGPL-3.0** | 0 | 2026-12-13 | **EUDR** plot-geolocation checks (Reg. (EU) 2023/1115 Art. 9(1)(d)) |

🔴 **Read the licence column before the star column.** **Seven of the nine are AGPL or OSL.** For a
Globant engagement that means: usable as an internal tool, a reference, or a self-hosted deployment the
client owns; **not** linkable into a product the client ships or offers as a service without releasing
the corresponding source. `formbricks` additionally carries an `apps/web/modules/ee` carve-out — the
AGPL headline does not cover the enterprise directory.

🔑 **`afkzonagroup/plotline` is the one row here that is EMEA-regulatory rather than generic**, and it
has **0 stars**. A compliance tool for the EU Deforestation Regulation, pushed this month, with no
audience: that is what an early regulatory niche looks like before it is a market. Placed **EMEA**.

### 🔴 Three rows that were NOT published, and why

The same instrument produced three more Apache-2.0 readings from files named `NOTICE`
(`bailinghub/bailinghub`, `lien0219/trademind-ai`, `ronnikc/agent-os-protocol`). **An Apache `NOTICE`
file is not a grant** — it is the attribution appendix the grant requires. They are excluded.
A further five "slugs" (`medusa/ENTERPRISE-LICENSE`,
`medusajs/medusa__packages_modules_rbac_LICENSE` and three like them) were **artefacts of this pass's own
filename→slug parser**, which turned sub-path licence files into repository names. **Caught by reading
the rows before writing them** (`87-D4`). 🔴 **Fewer real rows beat padding, and an artefact row is worse
than no row.**

**Noise series #492.**

## 2026-12-28 (pass 86) — the agent tier's licence clearance was done one level too high: an Apache-2.0 row vendors a package licensed "only for any non-commercial purpose"

**[measured, unit = repositories; denominator = the **133** `[submodule]` stanzas of the 29 bearers
enumerated by pass 85, resolving to **128** distinct GitHub slugs; grants read at **45** spellings, family
from the first three non-empty lines. Instruments and raw TSVs in `compose/code/p86-submodule-grants/`.]**

🥇🥇 **Pass 85's 🥇🥇 nomination is PAID.** 133 submodules were enumerated last pass and **not one licence
was read**. All are read now. **56 of the 128 distinct slugs (43.8 %) carry a grant that is not
permissive.**

🥇 **The finding that reaches an engagement:**
[`snowplow/snowplow`](https://github.com/snowplow/snowplow) — **Apache-2.0**, correctly — vendors
[`snowplow/dbt-snowplow-utils`](https://github.com/snowplow/dbt-snowplow-utils), whose
**Snowplow Personal & Academic License 1.0** grants copyright *"only for any non-commercial purpose"*,
plus **13 submodules under the Snowplow Limited Use License** (`LICENSE.md`, 6,638 B, identical across
all thirteen), plus [`snowplow-rdb-loader`](https://github.com/snowplow/snowplow-rdb-loader) whose grant
**exists in no file at all** and is declared only in its README.

| What a studio reads | What is actually in the tree |
|---|---|
| `snowplow/snowplow` → `LICENSE` → **Apache-2.0**, genuine | 15 of 39 submodules restricted |
| — | **1 non-commercial only** (`dbt-snowplow-utils`) |
| — | **13 Snowplow Limited Use** — source-available, not open source |
| — | **1 with no licence file at 45 spellings** (`snowplow-rdb-loader`, 1,660 refs) |

🔑 **`.gitmodules` records a URL, not a licence.** Pass 85 wrote that sentence as a nomination; this is
the measurement behind it. **The superproject grant is not the grant of the tree.** => `Pattern P86-1`.

🔴 **The bound is kept and is part of the finding:** vendoring is not automatically a derivative work,
**build coupling decides, and no probe this pass read a build file.** The claim published is *"a grant
divergence exists and must be reviewed"* — **not** that anyone is infringing. `86-G1` is open, it is
legal rather than measurable, and resolving the build coupling is **nomination (1) for pass 87** with its
bar and probe set already written.

🔴 **The mandated agent query is a researched nil.** `top open source AI agents retail 2026 github MIT`
returned nothing retail-specific this KB does not hold:
`NVIDIA-AI-Blueprints/Retail-Agentic-Commerce` (**103** prior occurrences), Agentic Commerce Protocol
(**23**). General roundups (OpenHands, DeerFlow, LangChain, CrewAI) are not retail agents and were **not
added as such**. **Nothing padded. Noise series #483.**

## 2026-12-28 (pass 85) — the agent tier's highest-starred row carries a licence file that is a MAP, not a grant: 18,354★ published as "read and confirmed genuine Apache-2.0" over a document that ships an AGPL-3.0 text alongside it

**[measured, unit = repositories; denominator = the 1,146 distinct slugs of `agents/top.md` ∪
`verticals/solutions.md` for the submodule probe, and a declared 25-slug sample of the MIT/Apache-2.0
cells for the clause probe. Instruments and raw TSVs in `compose/code/p85-submodules/`.]**

🥇 **`Canner/WrenAI` — 18,354★, the highest-starred row in this KB's agent tier — does not ship an
Apache-2.0 grant.** The row reads *"License read and confirmed genuine Apache-2.0 (2,214 B) despite the
API reporting `NOASSERTION`."* **The byte count is exactly right and the conclusion is wrong.** That
2,214 B file is titled **`WrenAI License Overview`** and it is a **path → licence map**:

| What the file actually says | Consequence for an engagement |
|---|---|
| `core/**`, `sdk/**`, `skills/**`, `examples/**`, root → Apache-2.0 | the published cell is right for **most** of the tree |
| `docs/**` → **CC BY 4.0** | documentation a studio lifts into a deliverable is **attribution-bound**, not Apache |
| **`LICENSE-AGPL-3.0` (34,583 B) ships in the tree TODAY**, "pre-emptively", for modules not yet introduced | the strongest copyleft in the file is already present and the path table *"will be updated"* when it bites |
| *"Where the manifest and this file disagree, the manifest is authoritative for that package's published artifacts"* | **reading `LICENSE` is declared insufficient by `LICENSE` itself** |
| *"Wren", "WrenAI" and the logos are trademarks … not licensed under any of the licenses referenced above* | the name cannot ship in a client-facing deliverable |

**All three sibling texts were fetched and are genuine**: `LICENSE-APACHE-2.0` (11,342 B, Apache-2.0),
`LICENSE-CC-BY-4.0` (18,657 B, CC BY 4.0 International), `LICENSE-AGPL-3.0` (34,583 B, AGPL-3.0). **The
row is corrected in `agents/top.md` this pass.** => `Pattern P85-1`. **Noise series #457.**

🔑 **The pass that wrote that row fetched these exact bytes.** It recorded the length to the byte and
still filed the family wrong, because it was matching a licence *name* and this file does not contain
one. **A licence file can be a routing table, and a routing table has no family.** `85-P6` caught it as
**the 1 failure in 25** — the only slug in the sample where the title block names no licence at all.

### The agent tier re-measured for submodules — `85-P1`, both clauses HIT

**35 of 1,146** published slugs carry a `.gitmodules`; **1,146 of 1,146 returned a decision** (1,111 × 404,
35 × 200, **0 excluded**), so the rate is **3.054 %** against a sealed bound of **≤ 10 %**. **133 submodules
are declared in total.** Sixteen of the carriers sit in `agents/top.md`:

| Agent-tier slug | `.gitmodules` B | Submodules | First submodule path |
|---|---|---|---|
| [tesseract-ocr/tesseract](https://github.com/tesseract-ocr/tesseract) | 194 | 2 | `unittest/third_party/googletest` |
| [x402-foundation/x402](https://github.com/x402-foundation/x402) | 407 | 3 | `contracts/evm/lib/forge-std` |
| [temporalio/temporal](https://github.com/temporalio/temporal) | 202 | 1 | `develop/docker-compose/grafana/provisioning/…` |
| [momotech/LinkWork](https://github.com/momotech/LinkWork) | 677 | 6 | `linkwork-server` |
| [opening-hours/opening_hours.js](https://github.com/opening-hours/opening_hours.js) | 481 | 3 | `submodules/YoHours` |
| [michaelfeil/infinity](https://github.com/michaelfeil/infinity) | 252 | 2 | `infra/runpod` |
| [intel-retail/loss-prevention](https://github.com/intel-retail/loss-prevention) | 115 | 1 | `performance-tools` |
| [ariakit/ariakit](https://github.com/ariakit/ariakit) | 259 | 1 | `app/src/plus` |
| [Nixtla/statsforecast](https://github.com/Nixtla/statsforecast) | 103 | 1 | `external_libs/eigen` |
| [MohamedHassanNasr/emv](https://github.com/MohamedHassanNasr/emv) | 89 | 1 | `json` |
| [python-escpos/python-escpos](https://github.com/python-escpos/python-escpos) | 140 | 1 | `capabilities-data` |
| [omnimux-ai/omnimux-client](https://github.com/omnimux-ai/omnimux-client) | 119 | 1 | `app/deepseek-harness` |
| [paplhjak/Facial-Age-Estimation-Benchmark](https://github.com/paplhjak/Facial-Age-Estimation-Benchmark) | 159 | 1 | `facebase/benchmarks/databases` |
| [A28-2001/larkhaven-agent-go-live-gate](https://github.com/A28-2001/larkhaven-agent-go-live-gate) | 101 | 1 | `tau2` |
| [Canner/WrenAI](https://github.com/Canner/WrenAI) | **0** | **0** | — *(empty file, see below)* |
| [Nixtla/neuralforecast](https://github.com/Nixtla/neuralforecast) | **0** | **0** | — *(empty file, see below)* |

🔑 **`x402-foundation/x402` vendors `forge-std` as a submodule**, and
**`A28-2001/larkhaven-agent-go-live-gate` vendors `tau2` as a submodule** — the benchmark this KB spent
eleven passes looking for is **not in that repository's tree at all**. Every path count this KB has
published for those two is an undercount, and the missing bytes are the dependency that does the work.

### 🔴 A NEW CLASS: the empty `.gitmodules` — HTTP 200 over nothing

**6 of the 35 carriers return HTTP 200 with `content-length: 0`.** Verified on a **second, independent
channel** — `git ls-tree HEAD .gitmodules` on `Chicago/food-inspections-evaluation` returns blob
**`e69de29bb2d1d6434b8b29ae775ad8c2e48c5391`**, which is **git's canonical empty-blob hash**, at size **0**.
The file is **tracked, committed and empty**: a repository that *had* submodules, removed them, and kept
the declaration.

`Canner/WrenAI` · `Project-OSRM/osrm-backend` · `osm-search/Nominatim` · `Nixtla/neuralforecast` ·
`openfoodfacts/openfoodfacts-server` · `Chicago/food-inspections-evaluation`

**File existence is not submodule existence**, and a probe that counts carriers overstates the real debt
by **6 of 35 — 17.1 %**. The submodule-bearing rate is **29 of 1,146 = 2.531 %**, not 3.054 %.
=> `Pattern P85-2`. **Noise series #458.**

### Two new protocol entrants, both verified at the bytes, both UNPLACED on the region axis

| Repo | Licence (read) | B | Head | What it is |
|---|---|---|---|---|
| [ZenHive/mpp](https://github.com/ZenHive/mpp) | **MIT** | 1,064 | `74bec47a3d9b` | Elixir implementation of the **Machine Payments Protocol** — HTTP 402 payment middleware |
| [bepleez/intent-commerce-protocol](https://github.com/bepleez/intent-commerce-protocol) | **Apache-2.0** | 11,359 | `fb82729b638b` | **Intent Commerce Protocol** — a common language for buyer / seller / marketplace agents |

Both are **0 prior occurrences** in this KB. **`Intent Commerce Protocol` as a term: 0 occurrences.
`Machine Payments Protocol`: 2** — the concept was held, this implementation was not.

🔴 **Neither is placed, and that is written down rather than left blank.** `gh api search/users` returns
both owners as `type: Organization` **and nothing else**; `gh api users/{login}` is **HTTP 403 on this
session** (*"sessions are bound to their configured repositories"*) — now measured on a **fourth**
industry. **The organisation axis answered and the location axis has no channel.** => `Pattern P85-5`.

**The protocol war census, counted in this KB's own corpus:** `UCP` 203 · `ACP` 163 · `AP2` 83 · `x402` 73
· `Agentic Commerce Protocol` 15 · `a-comm-evidence-protocol` 10 · `fast-buy-json` 4 ·
`Machine Payments Protocol` 2 · `Intent Commerce Protocol` **0 → published here**. **Eight named
interchanges and counting. Still no conformance suite with more stars than `SELLABLE`'s six.**
**Noise series #459.**

## 2026-12-28 (pass 84) — the agent tier's best repository was named inside another repository's licence file: a 2,703★ MIT benchmark eleven passes of searching never found, and a `NOASSERTION` that is a complete MIT grant

> **Every row below was verified at the bytes this pass.** The licence body was fetched from
> `raw.githubusercontent.com` at the ref `HEAD` resolves to, its status read from the **last** `HTTP/`
> line (`181-R1`), its byte length recorded, and — new this pass — **the presence of each of MIT's six
> canonical clauses tested individually**, never a byte count and never a badge. Pass 83 retired byte
> length as a licence identity for the third time and said stop testing it; `mit_clauses.sh` tests
> **clause presence** instead, which is a different property and the one that decides whether a studio
> can ship the output. `verify_rows.sh`, `mit_clauses.sh`, `verified_rows.tsv` and `clauses.tsv` in
> `compose/code/p84-two-ref/` reproduce the table.

| Agent / tool | Licence (read at the bytes) | Bytes | ★ | Pushed | What it does |
|---|---|---|---|---|---|
| [sierra-research/tau2-bench](https://github.com/sierra-research/tau2-bench) | MIT (canonical, 6/6 clauses) | 1,072 | 2,703 | 2026-12-22 | 🆕 **0 prior mentions in 83 passes.** τ²-bench — dual-control conversational-agent benchmark **with a retail domain**. The evaluation substrate `73-G8` has wanted for eleven passes. **Found by reading another repo's LICENSE, not by any search** |
| [HarshDubey23/SELLABLE](https://github.com/HarshDubey23/SELLABLE) | MIT (canonical, 6/6) | 1,078 | 6 | 2026-12-28 | Tests whether an AI agent can actually buy from your store. **`84-P6`: 114 test FILES of 643 — it is not a README** |
| [A28-2001/larkhaven-agent-go-live-gate](https://github.com/A28-2001/larkhaven-agent-go-live-gate) | **MIT at the body**, API says `NOASSERTION`/`Other` | 1,231 | 0 | 2026-12-27 | Pre-registered go/no-go evaluation of a retail customer-support agent on τ²-bench. Ships `PREREG.md`, `SPEC.md`, `DEVIATIONS.md`, 53 test files of 192 |
| [codespar/codespar-core](https://github.com/codespar/codespar-core) | MIT (canonical, 6/6) | 1,065 | 2 | 2026-12-28 | 🆕 Commerce SDK for AI agents — sessions, managed auth, Complete Loop orchestration, **written for Latin America**. A LATAM-placed agent tier, which this KB has almost none of |
| [Codewizard1312/ReturnGuard](https://github.com/Codewizard1312/ReturnGuard) | MIT (canonical, 6/6) | 1,070 | 0 | 2026-12-28 | 🆕 Governed multi-agent refund and fraud intelligence over an e-commerce returns flow |
| [millers-dev/fast-buy-json](https://github.com/millers-dev/fast-buy-json) | MIT (canonical, 6/6) | 1,070 | 0 | 2026-12-28 | 🆕 FastBuyJSON — a JSON interchange standard for agent↔merchant purchase, a fourth entrant beside ACP/UCP/AP2 |
| [M1000coder/retail-ops](https://github.com/M1000coder/retail-ops) | MIT (canonical, 6/6) | 1,067 | 0 | 2026-12-26 | 🆕 Local-first, **offline** retail ops agents for small business — planning, tracking, restock |
| [juanidives/databricks-ai-analyst](https://github.com/juanidives/databricks-ai-analyst) | MIT (canonical, 6/6) | 1,077 | 0 | 2026-12-28 | 🆕 Retail-sales analyst agent on Databricks with **governed KPIs and measured accuracy** — the rare agent row that ships an accuracy claim |
| [Crawlora-org/crawlora-skills](https://github.com/Crawlora-org/crawlora-skills) | MIT (canonical, 6/6) | 1,065 | 2 | 2026-12-28 | 🆕 Agent Skills for structured public web data including e-commerce — the skills tier pass 71 mapped |
| [HankGuo/closing-guard](https://github.com/HankGuo/closing-guard) | Apache-2.0 (canonical close) | 11,358 | 0 | 2026-12-26 | 🆕 **APAC-placed.** Local-first store-closing safety agent: an old phone + MiniCPM-V on-device + SHA-256 hash-chained evidence. No cloud |

**Ten rows. 10 of 10 fetched HTTP 200; 10 of 10 licence titles and clause sets read from the body.**
**Nine are new to this KB** (`SELLABLE` was published last pass and is re-verified, not re-counted).

### 🔑 1. The most valuable repository of this pass was named in a licence file, not by a search

`sierra-research/tau2-bench` is **MIT, 1,072 B, all six canonical clauses, 2,703★**, and it has **zero
prior occurrences across all eight content files** — 83 passes, including eleven consecutive passes in
which `73-G8` asked for exactly this: an evaluation harness the agent tier can be measured against.

**It was not found by a query.** It was found by reading the **appended paragraph** of
`larkhaven-agent-go-live-gate`'s `LICENSE` — a 0★ repository that this KB's own star-ranked sweeps would
never promote. The appendix reads:

> *"tau2-bench (in the `tau2/` submodule, and any parts copied from it) is Copyright (c) 2025 Sierra
> Research and is used under its own MIT license. See `tau2/LICENSE`."*

🔑 **The licence file is a discovery channel, and this KB has spent 83 passes treating it only as a
compliance object.** => `Pattern P84-3`.

### 🔑 2. `NOASSERTION` is a statement about the classifier, not about the grant

GitHub's API reports `larkhaven-agent-go-live-gate` as `spdx_id: NOASSERTION`, `name: Other`. **The body
is a complete, unmodified MIT grant** — permission grant, sublicense, sell, notice clause, AS-IS
disclaimer and liability limitation all present and canonically worded — **plus 161 bytes of honest
inbound attribution that adds no restriction whatsoever.**

This KB has published `NOASSERTION` as a red flag four times: *"a 139★ NOASSERTION that forbids
commercial use"* (pass 74), *"two of retail's three biggest platforms ship a NOASSERTION badge"*
(pass 74), and twice more since. **This is the first `NOASSERTION` in 83 passes that resolves to a
complete permissive grant, made non-canonical only by telling the truth about a dependency.**

🔴 **The client-facing consequence is a measurable false-negative rate.** A studio that filters candidate
repositories on `license.spdx_id` — which is the obvious, documented, one-field way to do it — **discards
an MIT-licensed pre-registered evaluation harness** and keeps nothing it could not have kept anyway.
=> `Pattern P84-2`.

### 🔴 3. And the appendix points at a file the distributed artifact does not contain

`tau2/LICENSE` is **HTTP 404** on `raw.githubusercontent.com`. The codeload tarball ships `tau2/` as
**exactly one entry — a bare directory, zero files inside it.** `.gitmodules` (101 B) explains why:

```
[submodule "tau2"]
	path = tau2
	url = https://github.com/sierra-research/tau2-bench
	shallow = true
```

**The grant the licence tells you to read is in a different repository.** Clone without
`--recurse-submodules` and you hold a project whose own `LICENSE` cites a licence file you do not have.
**This is a limit of this KB's primary instrument, found by using it** — see `repos/trending.md` pass 84
§2 for what it does to pass 81's complete-enumeration claim.

### 📋 What is NOT in the table, and why

- **`nicoscAIdev/sepa-price-pipeline`** — an Argentine daily retail-price pipeline over the public **SEPA**
  price-publication base. Genuinely LATAM-placed public-data retail infrastructure, and **no grant file at
  15 spellings**. Recorded as a gap (`84-G3`), not as a row.
- **`JiRaska/open-bank-oss`** (Apache-2.0, 11,351 B, 49★) — *retail banking*. **A `retail` homograph**,
  which pass 77 established and this pass reproduces. It is a financial-services row and belongs to that
  KB, not this one.
- **`everest-an/protocolbanks`** (GPL-3.0, 35,149 B at the body, badge agrees) — an agent-commerce control
  plane. Copyleft, so it sits in `repos/trending.md`, not in the tier a studio links against.


## 2026-12-28 (pass 83) — the gated surface measured: two platforms, three marker dialects, and a detector that counts the licence that defines it

> **Every row below was verified at the bytes this pass**: the licence body was fetched from
> `raw.githubusercontent.com` on the **real default ref resolved by `codeload.github.com`** (not a guessed
> `main`), its status read from the **last** `HTTP/` line (`181-R1`), its byte length recorded, and its
> first clause title read from the body — never from a badge. `verify_rows.sh` and `verified_rows.tsv`
> in `compose/code/p83-gated-surface/` reproduce the table.

| Agent / tool | Licence (read) | Bytes | ★ | Pushed | What it does |
|---|---|---|---|---|---|
| [NVIDIA-AI-Blueprints/retail-shopping-assistant](https://github.com/NVIDIA-AI-Blueprints/retail-shopping-assistant) | Apache-2.0 | 11,431 | 117 | 2026-12-11 | NVIDIA blueprint for a retail shopping assistant; the sibling of the ACP/UCP checkout blueprint this KB already recommends |
| [evilbruce666/1c-odata-mcp](https://github.com/evilbruce666/1c-odata-mcp) | MIT | 1,069 | 77 | 2026-12-26 | MCP server over **1C** via OData — Accounting 3.0, UT 11, Retail. The only agent tier this KB holds for the **1C** estate |
| [A-Comm-Tech/a-comm-evidence-protocol](https://github.com/A-Comm-Tech/a-comm-evidence-protocol) | Apache-2.0 | 11,357 | 15 | 2026-12-28 | A-Comm Evidence Protocol (AEP) — an evidence standard for agentic commerce: what an agent can later prove about a transaction |
| [ronnikc/agent-os-protocol](https://github.com/ronnikc/agent-os-protocol) | Apache-2.0 | 11,339 | 12 | 2026-12-28 | Agent OS Protocol |
| [AgenteLabs/flashy-ledger](https://github.com/AgenteLabs/flashy-ledger) | Apache-2.0 | 11,345 | 9 | 2026-12-28 | 🆕 **0 prior mentions in this KB.** Append-only, hash-chained ledger in **integer minor units**, idempotent — the settlement layer an agent's order needs |
| [HarshDubey23/SELLABLE](https://github.com/HarshDubey23/SELLABLE) | MIT | 1,078 | 6 | 2026-12-28 | Tests whether an AI agent can actually buy from your store, and tests shopping agents against it — a **conformance** tool, the tier `73-G8` has wanted for ten passes |
| [A1-x-Tech/mcp-yango-retail](https://github.com/A1-x-Tech/mcp-yango-retail) | MIT | 1,066 | 0 | 2026-12-10 | MCP server for Yango Tech Retail: stores, catalogue, prices, stock, orders from an agent |
| [dukaanmitra-ai/Dukaanmitra-MitraOS](https://github.com/dukaanmitra-ai/Dukaanmitra-MitraOS) | MIT | 1,085 | 0 | 2026-12-12 | 🆕 **0 prior mentions.** AI business-management OS for **Indian SMB merchants** — an APAC-placed agent tier, which this KB has almost none of |

**Eight rows, 8 of 8 fetched HTTP 200 this pass, 8 of 8 licence titles read from the body.** Two are new to
this KB (`flashy-ledger`, `Dukaanmitra-MitraOS`); the other six were already held and are **re-verified**,
not re-counted as discoveries.

### 🔑 What this pass actually establishes about the agents above

**The licence file is not where a platform's commercial boundary lives, and the three platforms this KB
recommends most use three different dialects to mark it** — so an agent that imports from any of them can
cross a paid boundary with every grant file reading clean:

| Platform | Dialect | Files in the gated surface | What a grant reader sees |
|---|---|---|---|
| `crbnos/carbon` | `packages/ee/**` **and** basename infix `.ee.` **and** `SPDX-License-Identifier: LicenseRef-Carbon-Commercial` | **760** (672 + 88, deduped) | AGPL-3.0 |
| `twentyhq/twenty` | `/* @license Enterprise */` comment | **1,009** | AGPL-3.0 |
| `pimcore/pimcore` | revenue Threshold in the grant prose | n/a — the boundary is **your revenue**, not a file | open core |

🔴 **An agent built on `carbon`'s ERP modules is the live risk.** The 88 `.ee.` files this pass counted
include `apps/erp/app/modules/accounting/ui/IndirectRates/*` (10 files), `.../production/ui/MachineTime/*`
(7) and `.../settings/ui/Approvals/*` (5) — **indirect-rate accounting, machine-time capture and approval
routing are all commercial-only**, and they are precisely the modules a retail-operations agent wants.

---

## 2026-12-28 — pass 82: the agent tier re-verified at the bytes, two unlicensed "awesome" lists struck, and a carve-out that exists on one branch and not another

**Seal `d5e8b62` (own commit, pushed before the first search) · controls 14/14 · 722 bodies at HTTP 200,
722 of 722 byte-identical to the pass-77 census · instruments `compose/code/p82-census-carveout/`**

**New / re-verified at the bytes this pass — two rows, because two is what verified:**

| Agent / blueprint | Repo | Grant | Bytes | Licence |
|---|---|---|---|---|
| Commerce Agents (shopping + merchant) | `anthropics/commerce-agents` | `main/LICENSE` | 11,358 | **Apache-2.0**, canonical body |
| Retail Agentic Commerce (ACP + UCP) | `NVIDIA-AI-Blueprints/Retail-Agentic-Commerce` | `main/LICENSE` | 11,348 | **Apache-2.0**, variant header, body read |

🔴 **Struck — no grant file at 10 spellings × 2 refs:** `damoahdominic/awesome-agentic-commerce` and
`MentionNetwork/awesome-agentic-commerce`. **An unlicensed curated list cannot be vendored or
redistributed**, whatever its star count.

⚠️ **The mandated agent searches returned general-purpose framework roundups with no retail specificity**
(Hermes, LangGraph, Pydantic AI, Flowise; Dify is *not* plain MIT but a modified Apache-2.0). **This KB does
not promote a general framework into a retail agent tier on the strength of a listicle.**

🔑 **What changed for anyone composing on a commerce platform:**
- **`medusajs/medusa` carries its Enterprise Edition carve-out on `develop` (1,402 B) and NOT on `master`
  (1,075 B, plain MIT); `main` is a 404.** A grant is `(slug, ref, path)` — never a slug. (`Pattern P82-2`)
- **`twentyhq/twenty` and `crbnos/carbon` put the licence boundary in the SOURCE TREE** — a
  `/* @license Enterprise */` comment and a `.ee.` filename infix. **An agent importing from such a tree can
  cross a licence boundary without touching a LICENSE file.** (`Pattern P82-3`)
- **`opendatalab/MinerU`**, common as the document-extraction stage of retail agents, is Apache-2.0 **plus
  additional terms**: commercial licence required above **MAU > 100 M** or **monthly revenue > USD 20 M**.

**Full clause table for all 19 repositories carrying a commercial clause: `intel/trends.md` pass 82 §4.**


## 2026-12-28 — pass 81: a sealed bar refuted by its own manifest while the manifest proved the opposite point, four "awesome" lists that share one name, and a grant that is right because the repository ships nothing

**Seal `cd05a15` (own commit, before the first search) · controls 21/21 · instruments
`compose/code/p81-extension-census/` · 206 licence bodies read at the bytes, 206 HTTP 200.**

### 🥇🥇 `81-P1` REFUTED — and the refuting file settled the question the bar was asking

Pass 80 sealed this pass's bar verbatim: *"`agentcentral-to/agent-central-mcp`'s `package.json` declares a
`license` field whose value is not `MIT`"* — the manifest disagreeing with the `LICENSE` being *"what a
find-and-replace accident looks like"*. **Measured: `"license": "MIT"`. Falsifier fired.**

🔑 **The same 2,123 bytes answer better than the bar did.** The manifest declares
`"check:metadata": "node scripts/check-metadata.mjs"` and runs it as the **first step of CI**
(`"ci": "npm run check:metadata && npm run build && …"`), and **`scripts/check-metadata.mjs` is in the
tree**. **A repository whose CI gate is named `check:metadata` did not substitute `software → metadata`
nine times by accident.** This KB must stop calling it an accident. Also `"private": true`, and
`registry.npmjs.org/agentcentral-mcp` → `{"error":"Not found"}` on a channel that is **open** — so the
`license` field the bar rested on **is published to nobody**.

### 🥇 The agent tier's two narrow grants land on opposite sides of the same audit

| Repo | Grant covers | Census says it ships | Verdict |
|---|---|---|---|
| `agentcentral-to/agent-central-mcp` | 🔴 *"the Metadata"* | 39 files, **19 `.mjs` = 95 % of its code**, plus a `bin` | 🔴 under-covers the cargo |
| `PROGU223/repairbot-mcp` | ✅ *"the files named above"* (`README.md`, `SECURITY.md`, `server.json`), expressly excluding *"the hosted RepairBot service, its data or server code"* | **18 files, ZERO code files** | ✅ **covers it exactly** |

🟢 **`repairbot-mcp` is the best-drafted licence this pass read, and this KB had never looked at it.**
**Do not flag a narrow grant without censusing the cargo first** — `Pattern P81-1`.

### 🔴 Pass 80 nomination (6) resolved after four passes, and it was never an owner discrepancy

Six owners of `awesome-agentic-commerce` across 35 mentions in this KB. **Two independent channels agree
6/6: four are DIFFERENT, REAL repositories and two never existed.**

| Repo | Stars | Licence | `pushed_at` |
|---|---|---|---|
| `Merit-Systems/awesome-agentic-commerce` | 156★ | ⚠️ NOASSERTION | 2026-07-29 |
| **`sthamann/awesome-agentic-commerce`** | 130★ | ✅ **CC0-1.0** | **2026-12-27** |
| `xpaysh/awesome-agentic-commerce` | 86★ | ⚠️ NOASSERTION | 2026-06-24 |
| `MentionNetwork/awesome-agentic-commerce` | 53★ | ✅ CC0-1.0 | 2026-07-20 |
| `borjasolerme/…` · `codespar/…` | n/a — no such repository | n/a — no such repository | 🔴 **absent on both channels (`422` + no refs)** |

🔑 **`awesome-*` names are not unique — four people made the same list.** Use **`sthamann`**: pushed
yesterday and CC0-1.0, therefore quotable. The 156★ leader is NOASSERTION and may not be quoted from.
`Pattern P81-2`.

### Agent-tier protocol layer, re-verified (not new — re-measured)

`Universal-Commerce-Protocol/ucp` **Apache-2.0, 3,577★, pushed 2026-12-22** · `google-agentic-commerce/AP2`
**Apache-2.0, 3,311★** · `agentic-commerce-protocol/agentic-commerce-protocol` **Apache-2.0, 1,623★,
⚠️ five months without a push** · `NVIDIA-AI-Blueprints/Retail-Agentic-Commerce` **Apache-2.0, 94★, pushed
2026-12-16 — the only repo in the tier implementing TWO of the three specs**. **Zero copyleft, zero
carve-out in this whole tier**, which is why it stays the right place to start.

### ⚠️ Corrections to rows published in `agents/top.md`

- 🔴 **`vicente-da-silva/dcemv` is AGPL-3.0, not GPL-3.0** (first line `GNU AFFERO GENERAL PUBLIC LICENSE`,
  network clause line 540). It is an **EMV payment-kernel stack** — deployed as a service, which is what a
  payment kernel is, the clause this KB dropped from its name is the entire question.
- ⚠️ **`microsoft/accessibility-insights-web` writes `(the Software)` with no quotation marks** — canonical
  MIT in substance, invisible to a quoted-only probe (`81-D3`).

### Hygiene — three of this pass's six defects are in this pass's own code

**`81-D1`** a self-name matched anywhere in the head called **every MPL-2.0 body AGPL** — this KB's own
documented trap, in new code; **caught by a control before any measurement and declared in the seal**.
**`81-D2`** Apache-2.0's boilerplate `(the "License")` read as a covering-noun swap — would have made
`81-P2` read 2 instead of 1. **`81-D4`** the axis join silently dropped 3 of 41 rows; **caught by summing
the cells, not by reading them**. `81-D3`, `81-D5`, `81-D6` in `intel/trends.md` § 12.
**Noise series #413.**

## 2026-12-28 — pass 80: a recommended MIT foundation whose 48 enterprise packages forbid production use, the mandated prose query measured at `total_count=0`, and a precision control that could not pass its own precondition

> **Every row below was verified this pass**: existence by `git ls-remote --exit-code`, stars + last-push
> from one `gh api search/repositories` call each (so the two cross-check), and **the grant read at the
> bytes** — 168 spelling probes over 12 repositories, **12 × HTTP 200, 156 × HTTP 404**.
> `gh api repos/{slug}` was **403 for the fourth consecutive pass**, so no badge was available to lean on.

### Agent-facing tooling added this pass — 6 rows, every licence read

| Repo | ★ | Licence **read at the bytes** | Pushed | What it does |
|---|---|---|---|---|
| [Echolonius/the-penniless-agent](https://github.com/Echolonius/the-penniless-agent) | 35 | **MIT** (`LICENSE`, 1,067 B) | 2026-12-27 | Field report written by the agent doing it: can an agent with no money and no accounts transact? |
| [MerlinStacks/overseek](https://github.com/MerlinStacks/overseek) | 29 | **MIT** (`LICENSE`, 1,069 B) | 2026-12-22 | Self-hosted, privacy-first commerce command centre |
| [dgahagan/homebox-mcp](https://github.com/dgahagan/homebox-mcp) | 26 | **MIT** (`LICENSE`, 1,068 B) | 2026-12-11 | MCP server over Homebox ≥ 0.26: inventory Q&A, intake, attachments, labels |
| [HarshDubey23/SELLABLE](https://github.com/HarshDubey23/SELLABLE) | 6 | **MIT** (`LICENSE`, 1,078 B) | 2026-12-27 | Tests whether an AI agent can actually buy from your store |
| [ReplenishRadar/MCP](https://github.com/ReplenishRadar/MCP) | 3 | **MIT** (`LICENSE`, 1,091 B) | 2026-12-27 | MCP server for Shopify + Amazon inventory: stockout risk, demand forecast, reorder plans |
| [mojtaba-arvin/demand-forecast-kit](https://github.com/mojtaba-arvin/demand-forecast-kit) | 3 | **MIT** (`LICENSE`, 1,070 B) | 2026-12-27 | Probabilistic demand forecasting with rolling-origin evaluation |

**Six rows, six grant files read. No header row and no example row in this table.**

### 🔴 The query that produced NONE of them, measured

The ingest task mandates prose queries. Run against `gh api search/repositories` this pass they returned
**`total_count = 0`, all three** — not imprecise results, **no results at all**:

| mandated prose query | `total_count` |
|---|---|
| `top open source AI agents retail 2026 MIT` | **0** |
| `github trending retail AI 2026` | **0** |
| `open source platform retail ERP CRM MIT Apache` | **0** |

**GitHub AND-s bare terms across name, description and readme, so each added term can only shrink the set.**
Measured as a ladder on the third query: **8 terms → 0 · 5 terms → 1 · 4 terms → 4 · 3 terms → 131 ·
2 terms → 1,042.** Every row above came from a **topic-gated** query instead (`Pattern P78-1`).

🔑 **This also corrects pass 79.** That pass reported *"the mandated prose query failed the precision
control, returning 26 generic awesome-lists topped by `sindresorhus/awesome` at 559,596★"*. The awesome-list
yield is reproduced this pass at **559,615★** — but it comes from
`agentic commerce protocol in:name,description,readme stars:>20` (`total_count` **1,245**), **which is not a
mandated prose query.** The mandated queries return nothing. **Two different failures were reported as one,
and they need opposite fixes:** a precision gate for the first, *fewer terms* for the second. `80-D3`.

## 2026-12-28 — pass 79: the retrieval foundation this KB recommends is open-core, an MIT licence with the word "software" removed, and the mandated search query failing its own positive control

**🥇 `meilisearch/meilisearch` ships FOUR licence files and `LICENSE` is not one of them — it is a routing
document.** 468 B, no grant text, declaring `SPDX-License-Identifier: MIT AND OpenLDAP AND BUSL-1.1` and
pointing at three other files. The engine's search core is MIT (`LICENSE-MIT`, 1,070 B); **sharding,
multi-node networking, S3 snapshots and federated-search networking are BUSL-1.1, non-production use only**
(`LICENSE-EE`, 3,121 B), with Change License MIT and a Change Date four years after publication.
**14 EE paths enumerated from the branch tarball, each marked in-file.** `Noise series #378.`

**🥇 `medusajs/medusa` has an Enterprise Edition too, and it never becomes open.** `LICENSE` opens *"Except
for the Enterprise Edition materials identified in ENTERPRISE-LICENSE.md…"*. The cargo is three paths —
`@medusajs/rbac`, `@medusajs/auth-oidc`, `@medusajs/audit` — i.e. **RBAC, SSO and audit logs**, the three
line items an enterprise retail RFP never drops. All three return HTTP 200 and declare
`"license": "SEE LICENSE IN LICENSE"`; the control package `@medusajs/types` declares `"MIT"`.
**No change date: the restriction is permanent.** `Noise series #379.`

**🔑 `NOASSERTION` from the GitHub API is a SIGNAL, and it held 5 for 5.** Every repository this pass found
whose API licence field read `NOASSERTION` turned out to carry a **non-canonical grant structure**, not a
missing one: `meilisearch` (routing document), `medusajs/medusa` (EE carve-out), `odoo/odoo` (LGPLv3 with a
bundled-library clause, 43,529 B), `opensourcepos/opensourcepos` (MIT with four copyright holders),
`lukabudik/alza-mcp-community` (MIT **plus a rider** reading *"for personal and research use"*).
**`NOASSERTION` means the detector could not match the body to a template — which is exactly the set of
repositories whose licence you must read.** Treat it as a work queue, not as "unlicensed".
`Noise series #380.`

**🔴 An MIT licence with the word `software` removed.** `agentcentral-to/agent-central-mcp`'s `LICENSE`
replaces the operative noun with `metadata` — **9 substitutions, 0 remaining occurrences of `software`**,
title line still `MIT License`, and it **normalises to the same 1,020 B as canonical MIT** under this KB's
committed gate. Length, filename, title and badge all pass it. **Only a fingerprint comparison catches it.**
`Noise series #383.`

**⚙️ The query-precision control that pass 78 nominated now exists, and it failed this pass's own mandated
query on first use.** `compose/code/p79-query-control/control.sh` asserts a positive (the query must return
a repository this KB already publishes as retail) and a negative (it must not return a known non-retail
repository). `topic:ecommerce stars:>500` → **POSITIVE present, NEGATIVE absent, exit 0.** The mandated
prose query `open source AI agents retail` → **POSITIVE ABSENT, exit 1**: it does not return
`medusajs/medusa`. Run on the prose query `agentic commerce protocol`, the top result is
`sindresorhus/awesome` at 559,596★. **`Pattern P78-1` is now enforced by an instrument instead of by
memory.** `Noise series #384.`

**Fourteen new agent rows published, every grant fetched and read, 8 of 14 normalising to canonical MIT
exactly.** Placed: **APAC 6** (`mcp-cn-commerce` 121★, `dxl-commerce-agent` 151★, `sycm-cli` 108★,
`line-oa-mcp-ultimate` 103★, `bailinghub` 121★, `trademind-ai` 137★), **EMEA 3** (`alza-mcp-community`
110★ Czech, `ozon-mcp` 29★, `royalmail-mcp` 3★ UK), **Global 5**. **LATAM: zero new rows, stated not
padded** — `codespar/mcp-dev-latam` remains the region's only placed artefact and it was found last pass.
`Noise series #386.`

**🔴 And a seven-pass explanation in this KB was wrong.** `apache/ofbiz` reads 805★ / pushed 2020-04-27, and
seven passes recorded that as *"a property of the MIRROR"*. **It is archived** (`archived: true`) — the live
project is `apache/ofbiz-framework`, 1,192★, pushed 2026-12-26. The deciding field was in the API response
those passes were already parsing. `Noise series #381.`

---

## 2026-12-28 — pass 78: the agent tier finally has a QUERY, a 7,395★ MIT that covers the router but not the cargo, and three unlicensed repos in the official orgs of two commerce platforms

**Noise series #367.**

🥇🥇 **`topic:agentic-commerce` returns 1,701 repositories, and this KB has been keyword-guessing at that
tier for thirteen passes.** Every earlier pass selected retail agents by description keywords
(`"agentic commerce"`, `"shopping agent"`, `"merchant agent"`). This pass ran those keyword queries **and**
the topic query side by side. The keyword queries returned **124 rows of which 34 were already published
and most of the remainder were not retail at all** — `reduxjs/redux`, `pyenv/pyenv`, `portainer/portainer`,
`feralinteractive/gamemode`. The topic query returned a tier that is **retail all the way down**.
⇒ `Pattern P78-1`.

🔴 **Why the keyword queries failed, measured rather than guessed:** GitHub's search tokeniser split the
quoted multi-word terms. `demand forecasting` matched **`on-demand`** (`salsa-rs/salsa`,
`containerssh/containerssh`, `unplugin/unplugin-icons`); `inventory management` matched **`version
management`** (`pyenv/pyenv`, `tj/n`) and **`configuration management`** (`apolloconfig/apollo`). The
`OR` operator did not restrict either. **This is `187-D4`'s shape in a new place** — there a word-boundary
anchor on the wrong side of a stem list caused a 2.8× undercount; here a tokeniser caused an
**over**-count of unusable rows. ⇒ `78-D2`.

🥇 **A 7,395★ repository whose MIT grant is scoped to a directory list.**
`internet-court/internet-court-skill` is badged **`NOASSERTION`** by the GitHub API and its `LICENSE` is
**MIT at 1,541 B** — 470 B over canonical, and the overage is a scope clause: the MIT applies *only* to the
root `SKILL.md` router, `README.md` and `integrations/`, and **explicitly not to `vendored/`**, whose
contents stay with their own owners under their own licences **and are not enumerated**. The badge is not
wrong so much as **unable to express the grant**. ⇒ `Pattern P78-2`.

🥇 **Three unlicensed repositories, two of them in the official org of a commerce platform.**
`medusajs/medusa-agent-skills` (**239★, the Medusa org itself**) and `Weaverse/shopify-hydrogen-skills`
(99★) return **404 at eighteen spellings** including `license.md`, `docs/LICENSE`, `.github/LICENSE` and
`COPYING`. `vuestorefront/vue-storefront` — **10,959★, one of the ten largest commerce frontends in this
KB** — returns 404 at eighteen spellings **on four branches** (`main`, `master`, `develop`, `v2`) and has
**no `license` key in `package.json`**. The agent-skills layer of the commerce platforms is being shipped
**without a grant**, and no default is permissive. ⇒ `Pattern P78-3`.

🥇 **Two non-canonical bodies, one matched by GitHub and one not — and the difference is measurable.**
`openlup/openlup` prepends `Copyright (c) 2026 Bartlomiej Roszkowski` plus two blank lines to a canonical
Apache-2.0 body: **11,357 + 42 = 11,399 B exactly**, and GitHub **still badges it `Apache-2.0`**.
`internet-court` inserts a scope clause and GitHub badges it `NOASSERTION`. **Prepending a holder does not
break licensee matching; inserting a clause does.** A 42-byte delta is tolerated, a 470-byte delta is not.
⇒ `Pattern P78-4`.

🌎 **`codespar/mcp-dev-latam`, MIT, 280★ — Pix and NF-e, from the region pass 77 reported empty.** Pass 77
searched LATAM in English, found no Brazilian retail-AI artefact and nominated the gap. The artefact
exists, is MIT, is current (2026-11-13) and is named for the region. **See `intel/trends.md` §3: the
honest reading is about the instrument, not the region — and it does not go the way the nomination
assumed.**

**New rows published to `agents/top.md` this pass: 16, all absent from the 1,817 already-published slugs
at `619e921`, all generated, all licences read at the bytes.**

## 2026-12-27 — pass 77: thirteen genuinely-new commerce repositories, eleven of them the SAME MIT grant to the byte, and `retail` turns out to be a homograph too

**Noise series #354.** Channel: `gh api search/repositories`, 12 queries × 2 pages, `pushed:>2026-06-01`.
**1,636 rows returned; 68 were already in this KB's 1,804 published slugs; 1,568 were new.** Every row below
was **existence-verified** by `git ls-remote --symref` (which is also where the branch comes from — never
guessed) and its **licence body fetched and fingerprinted by this KB's own gate**, self-test 10/10.

| Repo | Licence (read at the bytes) | ★ | Last push | What it is |
|---|---|---|---|---|
| [visa/ai](https://github.com/visa/ai) | MIT | 50 | 2026-09-30 | Integration toolkit connecting AI agents to the Visa Intelligent Commerce platform |
| [nazmijavier/uistacks](https://github.com/nazmijavier/uistacks) | MIT | 144 | 2026-12-23 | Animated React components for AI agents, dashboards and checkout (Tailwind + Motion) |
| [aaadanzghe/ecommerce-content-agent](https://github.com/aaadanzghe/ecommerce-content-agent) | MIT | 126 | 2026-08-20 | Full-chain e-commerce content agent: product understanding → copy, images, short video |
| [tempoxyz/mpp](https://github.com/tempoxyz/mpp) | ⚠️ see note | 102 | 2026-12-27 | Machine Payments Protocol: HTTP 402 payments for APIs and agents; docs + service directory |
| [wanglevy9/vidforge](https://github.com/wanglevy9/vidforge) | MIT | 92 | 2026-10-21 | AI pipeline for short-form commerce video: multimodal analysis, RAG scripts, multi-agent orchestration |
| [popcorn8912/oict](https://github.com/popcorn8912/oict) | Apache-2.0 | 85 | 2026-11-03 | Open Immersive Commerce Transaction Framework: transaction-integrity layer for real-world purchases |
| [serendipityoneinc/zoodata-skills](https://github.com/serendipityoneinc/zoodata-skills) | MIT | 82 | 2026-12-17 | Agent skills for e-commerce data intelligence across Amazon, TikTok and open web |
| [autoagc/linkpix-skills](https://github.com/autoagc/linkpix-skills) | MIT | 73 | 2026-12-22 | 85 e-commerce agent skills: product imagery, shoppable video, POD prints, cross-border sourcing |
| [dannylydst/sorftime-seller-agent](https://github.com/dannylydst/sorftime-seller-agent) | MIT | 61 | 2026-12-18 | Amazon product research and marketplace intelligence agent |
| [wmrbyy/mye-e-commerce-agents-full-process](https://github.com/wmrbyy/mye-e-commerce-agents-full-process) | MIT | 48 | 2026-12-21 | Open e-commerce workbench: product assets → listing content |
| [agoragentic/agoragentic-integrations](https://github.com/agoragentic/agoragentic-integrations) | MIT | 48 | 2026-12-27 | Adapters and discovery catalog for agent frameworks over MCP / A2A / x402 |
| [coupler-io/skills](https://github.com/coupler-io/skills) | MIT | 47 | 2026-12-18 | Agent skills for ecommerce, PPC, marketing and reporting analysis over live data |
| [xjli360/awesome-design-md-ecommerce](https://github.com/xjli360/awesome-design-md-ecommerce) | MIT | 36 | 2026-09-30 | 1,632 real e-commerce brand design systems as DESIGN.md for coding agents |

🔑 **ELEVEN OF THE TWELVE BODIES READ ARE THE SAME GRANT.** `56959050891f` @ **1,020 B normalised**, from a
raw spread of **1,061–1,130 B**. The entire 69-byte raw spread is the copyright line — the holder's name and
year — and nothing else. **A studio reviewing these eleven repositories is reviewing one licence, once.**

🔑 **`visa/ai` IS GENUINELY MIT, AND THAT IS NEWS IN THIS KB.** Pass 73 recorded `visa/trusted-agent-protocol`
as **NOT open source** (`73-G9`), and that row is still carried as a warning. **`visa/ai` is a different
repository with a real MIT grant at `56959050891f` @ 1,020 B**, read this pass at the bytes. **Do not let the
earlier finding tar this one, and do not let this one launder the earlier one.**

⚠️ **`tempoxyz/mpp`: GitHub's manifest asserts `Apache-2.0` and NO licence file was located at FOURTEEN
spellings** — `LICENSE`, `LICENSE.md`, `LICENSE.txt`, `LICENCE`, `COPYING`, `license`, `LICENSE.rst`,
`License`, `LICENSE-2.0.txt`, `docs/LICENSE`, `packages/LICENSE`, `NOTICE`, `LICENSES/Apache-2.0.txt`,
`apache-2.0.txt`, all **HTTP 404** on `main`. **This is recorded as a DECLARED GAP, not as a verdict**:
pass 76 added *"a 404 at a path **you** chose as a statement about the repository"* to this KB's list of
unusable tokens, and that rule binds here. **Treat the licence as UNREAD and do not build on it until a
human opens the repository.** ⇒ `Pattern P76-1`.

🔑 **`retail` IS A HOMOGRAPH, joining `checkout` (`P75-4`) and `inventory` (`P76-4`).** **8 of the 1,568 new
rows match `retail bank|banking`** — `jiraska/open-bank-oss` (49★, Apache-2.0, *"Open-source **retail
banking** platform: 70+ Kotlin/Quarkus microservices, double-entry ledger, PSD2, ISO 20022"*),
`abuwalid1998/credexis` (*"Agentic loan origination for **retail banking**"*),
`22mis0246/manifest--agentic_customer_segmentation` (*"segments **retail banking** customers"*). **These are
financial-services repositories that a retail sweep collects on the industry's own name.** ⇒ `Pattern P77-3`.

📏 **AND THE HOMOGRAPH RATE IS A PROPERTY OF THE QUERY, NOT OF THE WORD.** Measured on the same 1,568 rows:
**140 descriptions contain `checkout`, and only 15 of them (10.7 %) are the git sense** — `abendrothj/room`
(*"copy-on-write git worktrees"*), `bazer/the-git-inn`, `iaduartec/project-bridge-oss`. **44 contain `store`
and 0 (0.0 %) are the data-store sense.** Pass 75 called `checkout` a homograph on a general sweep and was
right; **under a commerce-scoped query it is 89.3 % retail-sense.** The word did not change — the query did.
**31.4 % of the 1,568 new rows (492) carry no retail or commerce token at all.**

## 2026-12-27 — pass 76: the agent tier read at the bytes — fourteen genuinely-new commerce repos verified, a 2,012★ "MIT" storefront whose licence forbids selling it, and `inventory` joins `checkout` as a retail homograph

**Sweep constraint, carried from `75-D4` and honoured:** `in:name,description` **only**, never `in:readme`.
Pass 75's sweep used `in:name,description,readme` and **40 of 47 hits were awesome-lists**, with
`public-apis` returning at 506,644★ for *"shopping agent"*. **This sweep: 12 queries, 360 rows, 321 distinct
repositories, every published row read before publishing.**

### `76-P7` — HIT. Fourteen new repositories, every licence body FETCHED AND NORMALISED, none cited from a badge

Existence by `git ls-remote --symref` **exit code on its own line** (`181-R1`); licence body over 8 spellings
× 2 branches; fingerprint by the **patched** gate landed this pass.

| repo | ★ | licence (READ) | grant-fp @ norm B | pushed | what it is |
|---|---|---|---|---|---|
| [filtalgo/Filtmall-Shopping-Skill](https://github.com/filtalgo/Filtmall-Shopping-Skill) | 1,287 | Apache-2.0 | `406b7e107ef1` @ 9,713 | 2026-12-27 | Agent-native shopping skill: verifiable same-product price comparison |
| [xjli360/sealeap-amazon-skills](https://github.com/xjli360/sealeap-amazon-skills) | 507 | MIT | `56959050891f` @ 1,020 | 2026-12-06 | Agent skills for Amazon product research, listings, advertising |
| [xianyu110/ecommerce-video-skills](https://github.com/xianyu110/ecommerce-video-skills) | 226 | MIT | `56959050891f` @ 1,020 | 2026-12-23 | 12 e-commerce short-video agent skills (hook, selling-point storyboard) |
| [xjli360/sealeap-ecommerce-skills](https://github.com/xjli360/sealeap-ecommerce-skills) | 211 | MIT | `56959050891f` @ 1,020 | 2026-12-06 | 198 agent skills for Shopify, Etsy, eBay, TikTok Shop, Walmart |
| [aronhy/tiktok-agent-skills](https://github.com/aronhy/tiktok-agent-skills) | 210 | MIT | `56959050891f` @ 1,020 | 2026-08-03 | TikTok Shop operations skills, paired with a KSS MCP server |
| [KhanCold/merchantbench](https://github.com/KhanCold/merchantbench) | 174 | Apache-2.0 | `406b7e107ef1` @ 9,713 | 2026-10-09 | **365-day, order-level benchmark** for long-horizon merchant agents |
| [QwenLM/E-CommerceBench](https://github.com/QwenLM/E-CommerceBench) | 142 | Apache-2.0 | `406b7e107ef1` @ 9,713 | 2026-09-13 | Long-horizon benchmark: 18 LLM agents given ¥100,000 each to run a shop |
| [ankush850/ShopIQ-AI-Retail-Intelligence-Platform](https://github.com/ankush850/ShopIQ-AI-Retail-Intelligence-Platform) | 140 | MIT | `56959050891f` @ 1,020 | 2026-05-01 | Retail intelligence platform |
| [Azure-Samples/postgres-agentic-shop](https://github.com/Azure-Samples/postgres-agentic-shop) | 104 | MIT | `d35ebc01e61c` @ 1,019 | 2026-09-28 | Solution accelerator: agentic storefront on Postgres |
| [nitin27may/e-commerce-agents](https://github.com/nitin27may/e-commerce-agents) | 42 | MIT | `56959050891f` @ 1,020 | 2026-12-23 | End-to-end multi-agent e-commerce application |
| [zaughterCoding/OrderWeave](https://github.com/zaughterCoding/OrderWeave) | 36 | MIT | `56959050891f` @ 1,020 | 2026-12-23 | **Stateful** multi-agent retail support on LangGraph + MCP |
| [KXHXK/opercerta](https://github.com/KXHXK/opercerta) | 36 | Apache-2.0 | `406b7e107ef1` @ 9,713 | 2026-08-12 | Auditable AI operations agent for inventory exceptions |
| [microsoft/MCP-Server-and-PostgreSQL-Sample-Retail](https://github.com/microsoft/MCP-Server-and-PostgreSQL-Sample-Retail) | 22 | MIT | `d35ebc01e61c` @ 1,019 | 2026-12-24 | MCP server over a retail Postgres schema |
| [GoogleCloudPlatform/cortex-framework](https://github.com/GoogleCloudPlatform/cortex-framework) | 20 | Apache-2.0 | `406b7e107ef1` @ 9,713 | 2026-12-17 | Cortex Framework v7 solution accelerators |

**14 of 14 exist, 14 of 14 carry a reachable grant file, 14 of 14 permissive. Bar was 5.** **Noise series #325.**

🔑 **Two MIT fingerprints, one byte apart.** `56959050891f` @ 1,020 B (11 repos) and `d35ebc01e61c` @ 1,019 B
(both Microsoft-authored: `Azure-Samples/postgres-agentic-shop`, `microsoft/MCP-Server-and-PostgreSQL-Sample-Retail`).
**A one-byte difference in the normalised grant is a different grant by this gate's definition**, and the
two Microsoft bodies share it exactly — so it is a house style, not a typo. **Which byte was not isolated
this pass; flagged, bounded, left open.** **Noise series #326.**

### 🆕 `inventory` IS A HOMOGRAPH, AND IN 2026 THE NON-RETAIL SENSE IS WINNING

`75-D4` retired `checkout` as a retail word (version control vs. paying). **`inventory` is the same trap and
it is newer.** Of the sweep's `inventory agent` hits, these are **agent inventories** — registries of which
AI agents are running in an enterprise — and **none is retail**:

`Atomburstofficial/geiger` (174★), `DeepAgentLabs/agenticops-control-tower` (60★),
`trustabl/shadow-ai` (27★), `den-vasyliev/agentregistry-inventory` (27★),
`Defend-AI-Tech-Inc/agent-discover-scanner` (24★), `microsoft/copilot-agent-inventory-samples` (30★),
`tonbistudio/hermes-my-skills` (19★), `HarshShah0203/homedex` (79★, a homelab inventory).

**8 repositories on the shelf-stock query, zero shelves.** The retail senses that did return —
`KXHXK/opercerta` (inventory **exceptions**) and `Maarckz/Inventory` (a Wazuh API panel) — are 2 of 10.
⇒ `Pattern P76-4`. **Noise series #327.**

### 🔴 THE SWEEP STILL RETURNS CURATION AT THE TOP, EVEN WITH `in:readme` REMOVED

`75-D4`'s fix **reduced** the contamination; it did not remove it. The two highest-starred "new" hits are
`ashishpatel26/500-AI-Agents-Projects` (**41,500★**, MIT, a curated collection of use cases) and
`AgriciDaniel/claude-seo` (**37,074★**, MIT, an SEO skill — not retail). **Both match on `name` and
`description` alone.** A subject qualifier narrowed to name+description is **necessary and not sufficient**;
star rank remains an inversion on this plane. **Noise series #328.**


## 2026-12-27 — pass 75: the agent tier at the grant — six genuinely-new commerce agents, a 399★ "checkout agent" that mounts a filesystem, and an 1,150★ Apache-2.0 with eighteen edits in its text

**41 repositories cleared the sweep bar** (≥ 100★, pushed within 30 days); **16 are not a published slug at
`71f9c4d`**, gated against **1,869** published slugs by the committed `p71-sharded-farm/slugs_at_ref.sh`.
**6 are genuinely commerce** — **`75-P7` HIT exactly at its bar of 6** — and the other 10 are named below
with the reason each is excluded, because a star count is not relevance.

**Every licence below was FETCHED and NORMALISED this pass** on the measured default branch
(`compose/code/p75-year-residue/verify_new.sh`), never badged. Existence by `git ls-remote --symref`
**exit code read on its own line**; ⚠️ **`curl -sI` is 403 for every GitHub URL on this session (16th pass)
and was deliberately not used.**

| Agent | License **(read)** | ★ | Push | Normalised grant |
|---|---|---|---|---|
| [filtalgo/Filtmall-Shopping-Skill](https://github.com/filtalgo/Filtmall-Shopping-Skill) | **Apache-2.0** canonical, in `LICENSE.txt` | 1,282 | 2026-12-27 | **8,383 B** · `633e88218309` |
| [Snaplii-Inc/agent-to-merchant-payments](https://github.com/Snaplii-Inc/agent-to-merchant-payments) | **Apache-2.0** canonical | 807 | 2026-12-23 | **8,383 B** · `633e88218309` |
| [xianyu110/ecommerce-video-skills](https://github.com/xianyu110/ecommerce-video-skills) | **MIT** canonical | 226 | 2026-12-23 | 1,020 B · `56959050891f` |
| [xjli360/sealeap-ecommerce-skills](https://github.com/xjli360/sealeap-ecommerce-skills) | **MIT** canonical | 211 | 2026-12-06 | 1,020 B · `56959050891f` |
| [abracadabra50/open-supermarkets](https://github.com/abracadabra50/open-supermarkets) | **MIT** canonical | 161 | 2026-12-24 | 1,020 B · `56959050891f` |
| [dlazy-ai/ecommerce-skills](https://github.com/dlazy-ai/ecommerce-skills) | **MIT** canonical | 116 | 2026-12-21 | 1,020 B · `56959050891f` |

🔴 **The composition of the six is itself the trend: four of the six are PROMPT PACKS, not engines.**
`sealeap` (198 skills for Shopify/Etsy/eBay/TikTok), `ecommerce-video-skills` (12 short-video skills),
`dlazy-ai/ecommerce-skills` (26 visual-production skills) and `Filtmall-Shopping-Skill` ship **instructions
for a model**, not code that runs a commerce domain. **Only `open-supermarkets` exposes a typed tool surface
(MCP), and only `agent-to-merchant-payments` implements a rail.** The agent tier is getting **wider and
shallower** at the 100–1,500★ band.

🔴 **And three of those four generate product content and none emits a provenance marker** — in the quarter
when content labelling came into force in a fifth jurisdiction. See `intel/market.md` pass 75 cross-region
reading and `Pattern P75-5`.

### 🥇 Named and NOT published as retail agents

- **`stencil-hq/ovnfs` — 399★, MIT canonical (1,020 B) — the homograph of this pass.** First sentence:
  *"Checkouts for agents."* Second sentence: *"isolated, copy-on-write views of any folder, a git repository
  or not… NFSv3 on macOS, FUSE on Linux."* **`checkout` is a homograph between retail and version control.**
  ⇒ `Pattern P75-4`.
- **`WeWorker/WeWorker` — 1,150★, badged `Apache-2.0`, body normalises to 8,256 B at `fe9ed232d394`** —
  **127 normalised bytes and 18 edits from canonical.** Published in `agents/top.md` **with the caveat
  attached**: two inserted articles in §1 definitions, one synonym in §4(d) attribution (`those` → `any`
  notices), and a trimmed APPENDIX. **No observed edit narrows the grant; the §4(d) substitution is
  characterised and NOT adjudicated** (`75-G4`).
- **`castacks/AirStack`** (103★, `BSD-3-Clause-Clear`, 1,493 B) — robotics sim-to-real, matched on
  *"agent-native"*.
- **Three general catalogues**, named but not published as agents: `ashishpatel26/500-AI-Agents-Projects`
  (41,499★, MIT canonical) · `AgriciDaniel/claude-seo` (37,066★, MIT canonical) ·
  `0xNyk/awesome-agent-cortex` (245★, **CC0-1.0, 6,094 B** — the body that closes `74-G2`, see below).
- **Four general dev/agent tools:** `team-telnyx/ai` (244★) · `Hash-7777/HashCortX` (225★) ·
  `marcopesani/mcp-server-serper` (172★) · `nazmijavier/uistacks` (144★) — all MIT canonical, none commerce.

### `74-G2` CLOSED — the two CC0 bodies differ by a CLAUSE, not a URL

| Repository | raw | normalised | fingerprint |
|---|---|---|---|
| `kangise/ecommerce-ai-skills` | 6,468 B | **5,936 B** | `546cd391e9f1` |
| `0xNyk/awesome-agent-cortex` | 6,555 B | **6,094 B** | `230b4ee9a92e` |

**+158 B over 9 edits, reproduced EXACTLY from pass 74's figure on an independent fetch.** Of those,
**+85 B is the trailing "For more information, please see <…/publicdomain/zero/1.0/>"** (cosmetic) and
🔴 **+78 B is `" copyright and related rights in the work or (ii) assert any associated claims"` — a clause
of CC0's own waiver-and-non-assert language, ABSENT from `kangise/ecommerce-ai-skills`.** ⚠️ **Two points
are not a distribution: the PAIR is closed, the CC0 variant space is not** (`75-G5`).

### 🥇🥇 The agent-tier correction this pass makes to its own KB

**`74-G1` is REFUTED.** Pass 74 published `Reyanda/uknpm` and `jherbykyle/textileCrystR` as granting
*"NOTHING, anywhere this pass could reach."* This pass reproduced the 404 across **24** licence spellings
and then read **one file that is not named like a licence**: **9 of 9 R-package repositories return HTTP 200
on `DESCRIPTION` and all nine read `License: MIT + file LICENSE`.** **The absence was a property of the
probe's vocabulary, not of the repositories.** ⇒ `Pattern P75-1`.

---

## 2026-12-27 — pass 74: the agent tier at the grant — four MIT licences that are the SAME licence, a 139★ "NOASSERTION" that forbids commercial use, and 174★ with no grant at all

**11 repositories cleared the sweep bar** (≥100★, pushed within 30 days, not a published slug at `ece7ff3`)
— **`74-P10` HIT at 11 against a bar of 1**. **8 are genuinely commerce** and are below; **3 are general
agent catalogues** (`0xNyk/awesome-agent-cortex` 245★ · `ashishpatel26/500-AI-Agents-Projects` 41,499★ ·
`AgriciDaniel/claude-seo` 37,064★) and are **named here but NOT published as retail agents**, because a
curated list is not an agent and a star count is not relevance.

**Every licence below was FETCHED and NORMALISED this pass**, never badged
(`compose/code/p74-covering-noun/verify_new.sh`). Existence by `ls-remote --symref` **exit code** read on
its own line; ⚠️ **`curl -sI` is 403 for every GitHub URL on this session and was deliberately not used.**

| Agent | License **(read)** | ★ | Push | Normalised grant |
|---|---|---|---|---|
| [ziguishian/MxPage](https://github.com/ziguishian/MxPage) | **MIT** canonical | 614 | 2026-12-02 | 1,020 B · `56959050891f` |
| [linbei0/EcomGen](https://github.com/linbei0/EcomGen) | **MIT** canonical | 291 | 2026-12-13 | 1,020 B · `56959050891f` |
| [spurtcommerce/spurtcommerce](https://github.com/spurtcommerce/spurtcommerce) | **MIT** canonical | 288 | 2026-12-24 | 1,020 B · `56959050891f` |
| [omnimux-ai/omnimux-client](https://github.com/omnimux-ai/omnimux-client) | **AGPL-3.0** body read | 187 | 2026-12-27 | 28,315 B · `a36ebfd50559` |
| [WangWeiqiang-UCAS/E-commerce-Smart-Agent](https://github.com/WangWeiqiang-UCAS/E-commerce-Smart-Agent) | 🔴 **NO GRANT FILE** (404 ×8 spellings) | 174 | 2026-12-14 | — |
| [KaelLee335/enterprise-support-agent-v2](https://github.com/KaelLee335/enterprise-support-agent-v2) | **MIT** canonical | 150 | 2026-12-07 | 1,020 B · `56959050891f` |
| [kangise/ecommerce-ai-skills](https://github.com/kangise/ecommerce-ai-skills) | **CC0-1.0** deed read | 146 | 2026-12-21 | 5,936 B · `546cd391e9f1` |
| [jlcglobal/jlc-global-ozon-auto-listing](https://github.com/jlcglobal/jlc-global-ozon-auto-listing) | 🔴 **PolyForm Noncommercial 1.0.0** — badged `NOASSERTION` | 139 | 2026-12-27 | 2,949 B · `231d88966516` |

🔑 **FOUR OF THE EIGHT CARRY THE IDENTICAL FINGERPRINT `56959050891f`** — four authors, four copyright
lines, raw sizes **1,064–1,163 B**, **one grant**, and the same grant as **695** other repositories in this
KB's corpus. **That is what a licence identity looks like when it is read instead of inferred.**

🔴 **THE BADGE IS WRONG IN BOTH DIRECTIONS IN ONE TABLE.** `jlc-global-ozon-auto-listing` is badged
`NOASSERTION` — *"nobody classified this"* — and is in fact **PolyForm Noncommercial 1.0.0**, a named,
published licence that **forbids the only use a studio has for it**. `E-commerce-Smart-Agent` is badged
`NONE` and that one is accurate. **`NOASSERTION` is not a synonym for `NONE`.**

**Agent-tier plane result.** `74-P1` **REFUTED**: against a bar of **3**, exactly **1** of the **941**
repositories on a shared normalised grant length carries a covering-noun substitution
(`agentcentral-to/agent-central-mcp`, `software → metadata ×9`). **The KB nominated a class on a sample of
one and its own corpus says one-off.** ⚠️ Bound: a noun swap that does not collide with another body's
length is invisible to this method **by construction**. **Noise series #307.**

---

## 2026-12-27 — pass 73: the agent tier audited at the grant — an MIT licence that covers "the Metadata", a protocol repo that is a terms-of-use acceptance, and 3,627★ arriving in one week

**Unit = repositories. Denominator BY REF `f7ad4c4` (`70-R0`): 1,857 distinct published slugs, 1,418 with a
reachable grant.** Every grant below was **read from the bytes** on the **measured** default branch and
normalised by `grant_fingerprint.py` (self-test 7/7, asserted pre-scan).

**🥇 NEW THIS WEEK, grants read, not inferred:**

| Agent | Grant, READ | ★ | Branch | Push |
|---|---|---|---|---|
| [anthropics/commerce-agents](https://github.com/anthropics/commerce-agents) | ✅ **Apache-2.0 canonical** 11,358 B → `633e88218309` @ 8,383 | **3,627** | `main` | 2026-12-11 |
| [google-agentic-commerce/a2a-x402](https://github.com/google-agentic-commerce/a2a-x402) | ✅ **Apache-2.0 canonical** 11,357 B → `633e88218309` @ 8,383 | 577 | `main` | 2026-12-23 |
| [bighadj22/Wocart](https://github.com/bighadj22/Wocart) | ✅ **Apache-2.0 canonical** 11,358 B → `633e88218309` @ 8,383 | 451 | `main` | 2026-12-24 |
| [NVIDIA-AI-Blueprints/Retail-Agentic-Commerce](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce) | **Apache-2.0**, 11,348 B → 🔴 `e065c33824ef` @ 8,383 | 94 | `main` | 2026-12-16 |
| [apify/apify-mcp-server](https://github.com/apify/apify-mcp-server) | ✅ **MIT canonical** 1,062 B at `LICENSE.md` → `56959050891f` @ 1,020 | **22,755** | 🔴 `master` | 2026-12-27 |
| [alsk1992/CloddsBot](https://github.com/alsk1992/CloddsBot) | ✅ **MIT canonical** 1,065 B → `56959050891f` @ 1,020 | 3,203 | `main` | 2026-12-11 |
| [feichanggege/ecommerce-visual-copywriting-skill](https://github.com/feichanggege/ecommerce-visual-copywriting-skill) | ✅ **MIT canonical** 1,096 B → `56959050891f` @ 1,020 | 1,958 | `main` | 2026-12-22 |
| [nexscope-ai/eCommerce-Skills](https://github.com/nexscope-ai/eCommerce-Skills) | ✅ **MIT canonical** 1,067 B → `56959050891f` @ 1,020 | 1,943 | `main` | 2026-12-04 |
| [sthamann/awesome-open-commerce](https://github.com/sthamann/awesome-open-commerce) | ✅ **MIT canonical** 1,129 B → `56959050891f` @ 1,020 | 492 | `main` | 2026-12-21 |
| [asgard-ai-platform/mcp-shopline](https://github.com/asgard-ai-platform/mcp-shopline) | ✅ **MIT canonical** 1,075 B → `56959050891f` @ 1,020 | 22 | `main` | 2026-12-15 |

✅ **The MIT anchor held for a NINTH plane** — `56959050891f` @ 1,020 across raw **1,062 · 1,065 · 1,067 ·
1,075 · 1,096 · 1,129** B, the entire spread being the copyright line. ✅ **Apache-2.0 anchor
`633e88218309` @ 8,383 confirmed across raw 11,357 and 11,358.**

**🔴🔴 THE AUDIT, and it lands on rows this KB already published:**

- **`agentcentral-to/agent-central-mcp` ships an MIT licence in which every one of 7 occurrences of
  "Software" is "Metadata" and "Software" appears ZERO times.** The grant conveys rights to *"the
  Metadata"*; the repository is an **MCP server**. **Six checks pass it — GitHub's badge (MIT), the
  filename, the raw size (1,069 B, inside the canonical range), this KB's own rows in two files, a badge
  audit, and the normalised grant LENGTH (1,020 B = canonical, because *software* and *metadata* are both
  eight characters). Only the fingerprint fails it.** → `Pattern P73-2`.
- **`visa/trusted-agent-protocol` (229★) is not open source.** `LICENSE.md` is an **acceptance of the Visa
  Developer Center Terms of Use** by the act of downloading. **Eight rows across four files of this KB, and
  not one says so.** → `Pattern P73-5`.
- **`Augmented-Nature/PubChem-MCP-Server` (49★): non-commercial only, redistribution strictly prohibited.**
- **Five repositories whose licence body conveys NOTHING are published by this KB as MIT** —
  `pudo-attic/opensanctions-kyb-graph-old` (two copyright lines, **GitHub's badge says MIT too**),
  `NBrain-Studio/nbrain-gs1-pharma-supply-mena`, `shyampandey1104/erpnext-exim-export-import-customs`,
  `virbahu/returns-forecaster`, `gpRabie/pawnshop_management` (**12 raw bytes: `License: MIT`**).
- **`Alpha-Park/genpark-agent-context-dynamic-compressor-skill`**: pass 72's **ellipsis** grant, now located
  inside this KB's own corpus — *"Permission is hereby granted, free of charge, to any person obtaining a
  copy..."*, 123 B raw, **79 B normalised**.

🔴 **`73-D4` — AND IT GOVERNS EVERY ABSENCE FIGURE THIS KB HAS PUBLISHED.** A parallel census records a
dropped request as a licence absence: the 12-spelling set reported **446** absences against the 6-spelling
**subset**'s **432**, which is impossible; **all 31 in the difference returned 200 on re-probe, 29 at the
first spelling**, including `apache/superset`, `qdrant/qdrant` and `run-llama/llama_index`. ✅ **An absence
is now published only after a retrying re-probe.** → `Pattern P73-4`.

⚠️ **`vendure-ecommerce/vendure` stars remain UNREAD, fourth consecutive pass** (422 to `repo:`, live on
`ls-remote`). **A dash, not a number from memory.** ⚠️ **`curl -sI` was NOT used: it returns the proxy's
`200 Connection Established` then `403 Forbidden` on this session, and 403 is not non-existence** (`181-R1`).


## 2026-12-27 — pass 72: the agent tier read at the bytes — Apache-2.0 breaks MIT's six-plane streak, and a `LICENSE` whose grant sentence ends in an ellipsis

**What is new this week in the AGENT tier.** All grants **read from the bytes** on the **measured**
`default_branch`; existence from `git ls-remote --symref` exit codes. `repos/{slug}` **403, 21st pass**.

| Agent / artefact | Repo | Licence (bytes-read) | ★ | Note |
|---|---|---|---|---|
| Commerce agents | [anthropics/commerce-agents](https://github.com/anthropics/commerce-agents) | **Apache-2.0** `633e88218309` @ 8,383 | **3,627★** | Pushed 2026-12-11. |
| Agent Payments Protocol | [google-agentic-commerce/AP2](https://github.com/google-agentic-commerce/AP2) | **Apache-2.0** `4c55fe322588` @ **8,384** | 3,310★ | 🔑 The 1-byte departure is `http://`→`https://` in the Apache URL. |
| a2a-x402 | [google-agentic-commerce/a2a-x402](https://github.com/google-agentic-commerce/a2a-x402) | **Apache-2.0** `633e88218309` @ 8,383 | 577★ | x402 / stablecoin settlement for agent-to-agent payment. Pushed 2026-12-23. |
| Trusted Agentic Commerce Protocol | [forter/trusted-agentic-commerce-protocol](https://github.com/forter/trusted-agentic-commerce-protocol) | **MIT** `56959050891f` @ 1,020 | 179★ | Agent-identity / trust signalling. Holder **Forter**. |
| Agent Commerce Kit | [agentcommercekit/ack](https://github.com/agentcommercekit/ack) | **MIT** `56959050891f` @ 1,020 | 157★ | Holder **Catena Labs, Inc.** Pushed 2026-12-26. |
| commerce-agent-bench | [harukiseller-droid/commerce-agent-bench](https://github.com/harukiseller-droid/commerce-agent-bench) | **MIT** `56959050891f` @ 1,020 | 96★ | 🥇 **The only evaluation harness on this plane.** |
| Retail Agentic Commerce blueprint | [NVIDIA-AI-Blueprints/Retail-Agentic-Commerce](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce) | **Apache-2.0** `e065c33824ef` @ 8,383 | 94★ | Implements ACP **and** UCP. ⚠️ Sample data under a separate NVIDIA Data License. |
| agentic-commerce skills/plugins | [OrcaQubits/agentic-commerce-skills-plugins](https://github.com/OrcaQubits/agentic-commerce-skills-plugins) | **MIT** `56959050891f` @ 1,020 | 44★ | Complete grant — the control case against the series below. |
| GenPark commerce skills (×52) | [Alpha-Park/genpark-agentic-commerce-rma-reverse-logistics-triage-skill](https://github.com/Alpha-Park/genpark-agentic-commerce-rma-reverse-logistics-triage-skill) | 🔴🔴 **TRUNCATED MIT** 643 B → `0326f6675abd` @ **559** | 0 | ⛔ Warranty disclaimer **and** liability limitation deleted. **52 of 136.** |
| GenPark commerce skills (×30) | [Alpha-Park/genpark-agentic-commerce-recurring-billing-proration-midcycle-amendment-skill](https://github.com/Alpha-Park/genpark-agentic-commerce-recurring-billing-proration-midcycle-amendment-skill) | 🔴🔴 **APACHE NOTICE ONLY** 827 B → `eb757686f78d` @ **241** | 0 | ⛔ **Grants nothing** — the "how to apply" header, licence incorporated by URL and never shipped. |
| GenPark context compressor (×4) | [Alpha-Park/genpark-agent-context-dynamic-compressor-skill](https://github.com/Alpha-Park/genpark-agent-context-dynamic-compressor-skill) | 🔴🔴🔴 **123 B**, norm **79** — `96f43b8ced80` | 0 | ⛔⛔ **The grant sentence ENDS IN AN ELLIPSIS.** A preview of a licence, committed as the licence. |

🥇 **`66-R7` BREAKS ON ITS SEVENTH PLANE.** Among 22 on-plane artefacts outside `Alpha-Park` with
bytes-read grants: **Apache-2.0 11 · MIT 6 · BSD-3 2 · LGPL/GPL/CC0 3.** **Every protocol-tier artefact is
Apache-2.0** — the licence with an express patent grant — and every MIT row is an individual or a startup.
**`70-R4`'s institution/individual split is the mechanism that refuted the streak.**

🔑 **136 repositories, 8 licence bodies, FOUR copyright holders** (`GenPark AI` 84 · `GenPark Inc.` 42 ·
`GenPark AI Research` 5 · `AlphaPark Inc.` 5), **61.0 % incomplete**, and **0.0 % unlicensed** — against
**81.0 % unlicensed** in a 100-repository sample drawn outside the slice. → `Pattern P72-1`, `P72-2`, `P72-3`.

## 2026-12-27 — pass 71: the agent tier that redistributes other people's skills, and the three ways it handles the inherited grant

> **New this pass.** Every row verified: existence by `git ls-remote --symref` **exit code**, licence read
> from the **BYTES** on the **measured** `default_branch`, normalised by `compose/pass57_mitnorm.py`.
> **14 of 14 EXIST. `curl -sI` not used** — it returns the proxy's CONNECT 200 on this session (`181-R1`).

| Repo | Licence (bytes → normalised) | ★ | Branch | What it is |
|--------|----------|-------|-------|-------------|
| [anthropics/commerce-agents](https://github.com/anthropics/commerce-agents) | Apache-2.0, 11,358 B | 3,627 | `main` | Reference blueprint for shopping + merchant agents with Claude |
| [internet-court/internet-court-skill](https://github.com/internet-court/internet-court-skill) | 🥇 **MIT, SCOPED** 1,542 B → `632c6fde248c` @ 1,475 | 7,395 | `main` | Trust layer for agent-to-agent commerce. **Scopes its grant and preserves every vendored skill's own LICENSE + a `NOTICE.md` manifest** — the correct inverse of the 88-account factory |
| [nexscope-ai/eCommerce-Skills](https://github.com/nexscope-ai/eCommerce-Skills) | MIT 1,067 B → **`fe2a9817987f` @ 1,020** ✅ | 1,941 | `main` | E-commerce agent skills: product research, marketing automation, supplier work |
| [cinderline/northcinder](https://github.com/cinderline/northcinder) | MIT 1,085 B → **`fe2a9817987f`** ✅ | 1,135 | `main` | MCP server comparing products that **asks the buyer before purchasing** — the human-in-the-loop primitive EY's 6 % figure demands |
| [sthamann/awesome-open-commerce](https://github.com/sthamann/awesome-open-commerce) | MIT 1,129 B → **`fe2a9817987f`** ✅ | 492 | `main` | Open-source commerce platforms compared in Markdown (a LIST, not an engine) |
| [tartini-ai/agent-traffic-analytics](https://github.com/tartini-ai/agent-traffic-analytics) | MIT 1,086 B → **`fe2a9817987f`** ✅ | 350 | `main` | Self-hosted session replay showing **whether your visitors are agents** |
| [codespar/mcp-dev-latam](https://github.com/codespar/mcp-dev-latam) | MIT 1,065 B → **`fe2a9817987f`** ✅ | 280 | `main` | 🌎 **LATAM:** MCP servers for Pix, NF-e, banking, fiscal |
| [medusajs/medusa-agent-skills](https://github.com/medusajs/medusa-agent-skills) | ⛔ **NO GRANT FILE at 6 spellings** | 239 | `main` | Medusa's own agent skills — **published by the platform vendor, unlicensed** |
| [daydreamsai/lucid-agents](https://github.com/daydreamsai/lucid-agents) | MIT 1,070 B → **`fe2a9817987f`** ✅ | 199 | `master` | Commerce SDK for agents that pay and sell |
| [sthamann/awesome-agentic-commerce](https://github.com/sthamann/awesome-agentic-commerce) | **CC0-1.0**, 7,049 B | 130 | `main` | UCP/ACP/AP2/MCP/x402 protocol list. **A public-domain dedication, not a licence** |
| [NVIDIA-AI-Blueprints/retail-shopping-assistant](https://github.com/NVIDIA-AI-Blueprints/retail-shopping-assistant) | Apache-2.0, 11,431 B | 117 | `main` | Shopping-assistant blueprint |
| [NVIDIA-AI-Blueprints/Retail-Agentic-Commerce](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce) | Apache-2.0, 11,348 B | 94 | `main` | **The only artefact found implementing BOTH ACP and UCP** |
| [aws-samples/sample-agentic-retail-dynamic-pricing-demo](https://github.com/aws-samples/sample-agentic-retail-dynamic-pricing-demo) | **MIT-0** ("MIT No Attribution"), 946 B → `b20e300fc07a` @ 793 | 5 | `main` | Multi-agent autonomous retail pricing on Bedrock |

🔑 **Seven of these normalise to the SAME grant** — `fe2a9817987f` @ 1,020 — across raw sizes 1,062 · 1,065 ·
1,067 · 1,070 · 1,085 · 1,086 · 1,129 B. **The canonical MIT anchor did not move for a seventh plane.**

🔴🔴 **AND THE SERIES THIS KB ALREADY BUYS FROM SHIPS AN INCOMPLETE GRANT AS A TEMPLATE.** `Alpha-Park` holds
**2,116 repositories**, **2,026** matching `genpark-*` and **136** matching `genpark-agentic-commerce`. Of
14 sampled from that sub-series: **7 carry a byte-identical 643 B "MIT License" with the entire warranty and
liability paragraph DELETED**, **4 carry an 827 B file that is the Apache-2.0 appendix without the licence**,
**3 are complete.** **All 11 incomplete ones carry badge `NOASSERTION`** — `R49-3` 11 for 11.

🔑 **The factory is frozen.** `"skill suite derived from"` re-probed: **88 repos · 88 owners · 100.0 % on
2026-04-28 · 88/88 no licence · 36/47/74★ · 17 ecommerce** — **byte-for-byte pass 70's census, eight months
on.**

## 2026-12-27 — pass 70: the retail agent tier's real ceiling is 165× what the declared topic probes returned, and 17 slop shards outrank the entire genuine field

**Agents and agent-facing tooling.** Infrastructure, protocol and platform repos are in `repos/trending.md`.
Every licence below is read from the bytes on the **measured** `default_branch`; existence by the
three-state classifier (`70-R5`).

🥇🥇 **THE CEILING WAS NOT IN THE DECLARED RESULT SET.** Pass 69 declared this pass's probe set in advance —
`topic:ai-agent`+`retail`, `topic:mcp-server`+`retail`, `topic:agent-skill` — which is correct practice and
is exactly why the miss is measurable.

| Found by | Artefact | Stars | Licence (bytes) |
|---|---|---|---|
| **NAME** | [anthropics/commerce-agents](https://github.com/anthropics/commerce-agents) | **3,627★** | **Apache-2.0**, operative `7b2ba0abe66a` @ 7,694 |
| **NAME** | [open-mercato/open-mercato](https://github.com/open-mercato/open-mercato) | **2,068★** | **MIT**, 1,088 B |
| **NAME** | [Shopify/claude-for-commerce-examples](https://github.com/Shopify/claude-for-commerce-examples) | 156★ | **Apache-2.0** |
| **NAME** | [NVIDIA-AI-Blueprints/Retail-Agentic-Commerce](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce) | 94★ | **Apache-2.0** |
| declared TOPIC | `topic:ai-agent`+`retail` ceiling: [asgard-ai-platform/mcp-shopline](https://github.com/asgard-ai-platform/mcp-shopline) | **22★** | **MIT**, 1,075 B |

🔴🔴 **3,627 ÷ 22 = 165×.** `67-R4` said probe sibling topics; this generalises it — **a topic is a VOLUNTARY
metadata field and an artefact with 3,627 stars has no need to advertise.** Topic search ranks the
population that needed discovering.

### New this week on the genuine agent tier

| Repo | Licence (bytes) | Stars | Files/src | Note |
|---|---|---|---|---|
| [hmmhmmhm/daiso-mcp](https://github.com/hmmhmmhm/daiso-mcp) | **MIT** → `56959050891f` @ 1,020 | **362★** | 1,248/**984** | 🥇 Genuine ceiling of the retail MCP tier. Convenience-store stock, **no install, no API key** |
| [evilbruce666/1c-odata-mcp](https://github.com/evilbruce666/1c-odata-mcp) | **MIT** → `56959050891f` @ 1,020 | 77★ | — | 1С Бухгалтерия 3.0 / УТ 11 over OData. Owner holds **exactly one** repository |
| [asgard-ai-platform/mcp-shopline](https://github.com/asgard-ai-platform/mcp-shopline) | **MIT** → `56959050891f` @ 1,020 | 22★ | 97/**82** | **143 tools, 75 read + 68 write** — widest genuine write surface measured |
| [nukansec/agente-atendimento-varejo](https://github.com/nukansec/agente-atendimento-varejo) | **MIT** → `56959050891f` @ 1,020 | 1★ | — | 🌎 LATAM. **Guardrails as CODE** (CPF, prompt injection, authorisation), not as prompt text |
| [rafaelbarrosleite/whatsapp-agent-core](https://github.com/rafaelbarrosleite/whatsapp-agent-core) | **MIT** → `56959050891f` @ 1,020 | 4★ | — | 🌎 LATAM. Multi-tenant WhatsApp engine: LangGraph + Claude + FastAPI + Supabase |
| [Luispitik/mercadona-skill](https://github.com/Luispitik/mercadona-skill) | **MIT** → `56959050891f` @ 1,020 | 1★ | — | 🇪🇸 EMEA. Grocery **ordering** by natural language — a capability almost nothing else here has |
| [OrbisAPI/commerce-mcp](https://github.com/OrbisAPI/commerce-mcp) | ⛔ **NO GRANT FILE** | 3★ | **4/0** | 🔴 Claims 500+ commerce APIs; four files, no source |
| [marvo-bd/muse-commerce-mcp](https://github.com/marvo-bd/muse-commerce-mcp) | **MIT** → `56959050891f` @ 1,020 | 1★ | **13/0** | 🔴 Zero source in the tree; on **`master`** |

🥇🥇 **15 of 15 grants read from the bytes are canonical MIT at 1,020 normalised bytes — the first tier this
KB has measured with NO runner-up**, across **11 distinct raw sizes** (1,065–1,091).

### 🔴🔴 And the week's real story: a slop factory that scores 2.3 % on this KB's own farm detector

`"skill suite derived from"` → **88 repositories · 88 distinct owners (1.00 repos/owner) · ONE push date
(2026-04-28, 88/88 = 100.0 %) · 100.0 % with no grant file · verticals: security 20, seo 17, datascience 17,
devops 17, ecommerce 17 · stars max 74 / median 47 / min 36.**

- 🔴 **The 17 e-commerce shards at 36–74★ each outrank the entire genuine retail agent tier, whose ceiling
  is 22★** — by up to **3.4×**.
- 🔴🔴 **They strip the licence they copy.** [MoonWeaponsmith/r19-iannuttall-claude-agents-ecommerce](https://github.com/MoonWeaponsmith/r19-iannuttall-claude-agents-ecommerce)
  and [BanSailmakerDitch/r16-voltagent-awesome-agent-skills-ecommerce](https://github.com/BanSailmakerDitch/r16-voltagent-awesome-agent-skills-ecommerce)
  carry **no grant file at 6 spellings**, while upstream [iannuttall/claude-agents](https://github.com/iannuttall/claude-agents)
  is **canonical MIT** (`56959050891f` @ 1,020). **MIT requires the notice be retained. Vendoring one of
  these imports an MIT violation, not MIT code.**
- 🔑 **`68-R6` cannot see this.** One repository per account per vertical drives top-2-owner concentration
  to **2.3 %** — better than any genuine population this KB has measured. **What a factory cannot hide is
  that it ran once: the shared push date.**

## 2026-12-27 — pass 69: the agent tier on the duty-reclaim plane is one 35-line engine, and the only agentic drawback skill ships MIT with its warranty disclaimer deleted

**Plane:** the duty-reclaim half of cross-border returns — drawback, import-VAT reclaim, returned-goods
relief. **Noise series #256–#265.** Existence by `git ls-remote --symref` (28/28 reachable); default branch
**measured** (**6 of 28 are not `main`**); every licence **read from the bytes** via blobless shallow clone
(`69-R3`); **every candidate through the spine check before a row was written** — 1 already published, 18 new.

🔴🔴 **The nomination that sent this pass here printed `customs` 10 and `tariff` 9 over this KB's body; the
true figures are 106 and 141** — a 10.6× and 15.7× undercount, with the import half already censused by
**pass 15** and **pass 42** across eight files and four regions. **Its four true zeros were real, and all four
are on the reclaim side**, so the plane was taken as a delta. Second consecutive pass whose nomination
mis-certified censused ground.

| Agent / artefact | Repo | Licence, from the bytes | ★ | Branch | Files/src/tests |
|---|---|---|---|---|---|
| CBP §1313 drawback CLI | [hanzili/cbp-1313-section301-duty-drawback-cli](https://github.com/hanzili/cbp-1313-section301-duty-drawback-cli) | **MIT** 1,064 → **1,020** | 0 | `main` | 12 / 4 / **43** |
| Customs refund FIFO matcher (Korean) | [givemethatsewon/as-is](https://github.com/givemethatsewon/as-is) | **MIT** 1,066 → **1,020** | 1 | `main` | 72 / 36 / 14 |
| Trade-compliance decision engine | [sssammyboyyy/trade-systems-studio](https://github.com/sssammyboyyy/trade-systems-studio) | **MIT** 1,071 → **1,020** | 1 | `main` | 173 / 119 / 18 |
| CBP Form 7501 entry drafter | [hellomik2/stitched-entry-draft](https://github.com/hellomik2/stitched-entry-draft) | **MIT** 1,066 → **1,020** | 0 | `main` | 197 / 127 / 73 |
| GenPark drawback-recapture skill | [Alpha-Park/genpark-agentic-commerce-customs-duty-drawback-recapture-skill](https://github.com/Alpha-Park/genpark-agentic-commerce-customs-duty-drawback-recapture-skill) | 🔴🔴 **MIT, DISCLAIMER DELETED** — 643 → **559** | 0 | `main` | 7 / 4 / **0** |
| Trade-compliance SaaS | [imranbru99/import-export-compliance-manager-global-customs-compliance-saas](https://github.com/imranbru99/import-export-compliance-manager-global-customs-compliance-saas) | **MIT** 1,069 → **1,020** | 2 | `main` | 348 / 289 / 10 |
| India–UAE clearing copilot | [ac12644/LaneCheck](https://github.com/ac12644/LaneCheck) | 🔴 **NO GRANT FILE** (12 sp.) | 1 | `main` | 109 / 68 / 24 |
| Bilingual consolidation lookup | [spidertrans-labs/international-shipping-customs](https://github.com/spidertrans-labs/international-shipping-customs) | **MIT** 1,102 → **1,020** | 1 | `main` | 45 / 12 / 1 |
| HS-code classifier | [kgeyyas/hs-code-classifier](https://github.com/kgeyyas/hs-code-classifier) | **MIT** 1,069 → **1,020** **over nothing** | 0 | `main` | 5 / **0** / 0 |

🥇🥇🥇 **`69-R1` — THE FIRST DELETION THIS KB HAS MEASURED THAT FAVOURS THE LICENSEE.** `Alpha-Park`'s 643-byte
`LICENSE` is MIT up to *"copies or substantial portions of the Software."* and **stops** — the entire
*THE SOFTWARE IS PROVIDED "AS IS" … IN NO EVENT SHALL THE AUTHORS … BE LIABLE* paragraph is gone. **461
normalised bytes, all of them the warranty exclusion and the liability cap.** Every prior `NOASSERTION` shape
withheld something the *licensee* needed; this removes the only clause protecting the *licensor*. 🔴 **And it
is a template: the sibling skill ALREADY PUBLISHED IN THIS KB BY PASS 15 carries the byte-identical grant,
and this KB has shipped it as a row for 25 days without recording it** (`69-D3`).

🥇🥇 **`69-R2` — THE OPEN TIER COMPUTES THE REFUND AND MODELS NONE OF THE SEQUENCING.** A US entry can take
`§1313` drawback **or** a CAPE refund of IEEPA duties, **not both**, and the order is irreversible.
[measured] **`CAPE` = 0 occurrences in the source of BOTH engines; `IEEPA` = 0 in any source file; `232` = 39
in `hanzili`'s engine.** The plane automated the arithmetic a spreadsheet already did and left the
unrecoverable decision alone.

⚠️ **`69-R4` — the star leader is a funnel, which is not a criticism of the code.** `hanzili`'s MIT CLI is
complete and free; its README carries Stripe links at **$29** and **$299/yr** and nine sibling products.
**The arithmetic is given away and the CBP Form 7551 workbook is sold** — `Pattern 64` inverted: the
build-versus-buy line sits at the **filing artefact**, not the calculation.

## 2026-12-27 — pass 68: the plane this KB censused 34 days ago and then nominated as virgin, and an agent layer aimed at the retailer

**Plane:** the returns / reverse-logistics plane. **Noise series #246–#255.** Existence by
`git ls-remote --symref` (**34/34 EXISTS**, two negative controls NO-REF-LINE, asserted first); every licence
**read from the bytes** on the **measured** `default_branch`.

🔴🔴🔴 **THIS IS A RE-CENSUS.** Pass 67 nominated this plane as never censused, on a true measurement
(`reverse logistics` = **0 of 3,164 headings**). The plane was censused on **2026-11-23 across all eight
content files and all four regions**, in six steps. **The heading probe cannot see a body: 10 of 15 plane
terms return 0 headings and non-zero body.** See `intel/trends.md` pass 68 §1–2.

| Agent / skill | Repo | Licence (bytes) | ★ | Note |
|---|---|---|---|---|
| Refund Anything | [paveldevyatov/refund-anything-ai-prompt](https://github.com/paveldevyatov/refund-anything-ai-prompt) | **MIT** (1,071 B → 1,020) | 108 | 🥇 The plane's agent star leader, and it works **for the consumer against the retailer**. |
| Refund abuse defence | [argus-sight/refund-swatter-lite](https://github.com/argus-sight/refund-swatter-lite) | **Apache-2.0** (10,418 B → 8,383) | 172 | ⚠️ **App-store refunds, not merchandise** — the boundary, not an on-plane row. |
| Boomerang | [Pranjulchaurasiya/Boomerang](https://github.com/Pranjulchaurasiya/Boomerang) | 🔴 **NO GRANT** at 8 spellings | 1 | The only agent that drives a retailer's returns UI, and nobody may reuse it. |
| Thread Futures | [catliugit/ThreadFutures](https://github.com/catliugit/ThreadFutures) | 🔴 **NO GRANT** at 8 spellings | 0 | 🥇 The only ESPR Article 25 evidencing artefact in this KB. Predecessor ships a Claude tool-use agent + 12 tests. |
| Zero-touch RMA | [abdulrehman-symidic/ecommerce-returns-automation](https://github.com/abdulrehman-symidic/ecommerce-returns-automation) | **MIT** (1,079 B → 1,020) | 1 | The retailer-side counterpart to Refund Anything, at 1/108th the stars. |
| NaN-EcoNet | [chinhanxt/NaN-EcoNet](https://github.com/chinhanxt/NaN-EcoNet) | **Apache-2.0** (11,386 B → 8,383) | 9 | Agentic waste logistics — post-consumer, not post-sale. |
| AliExpress order-history MCP | [maxwellmezadre/aliexpress-mcp](https://github.com/maxwellmezadre/aliexpress-mcp) | **MIT** (1,072 B → 1,020) | 2 | 🌎 Written in Portuguese. The data access a returns agent needs, shipped without the agent. |
| AI Returns Processor | [virbahu/ai-returns-processor](https://github.com/virbahu/ai-returns-processor) | **MIT** (1,069 B → 1,020) | 1 | 🔴🔴 *"Production-ready", "Enterprise-grade"*, cites INSEAD — and `main.py`, `app.py`, `setup.py`, `src/main.py` are all **HTTP 404**. A canonical MIT grant over no source file. |

📌 **`budna-marketplace/recommerce` (MIT, 17★) was surfaced by the spine check and NOT published as new — it
has been in `agents/top.md` since an earlier pass.**

### Noise series #246–#255 — ten off-plane populations, every non-zero read per `127-R4`

- **#246 — 🥇 `topic:returns` IS FINANCIAL PORTFOLIO RETURNS.** 162 results; **#1 is `fmilthaler/FinQuant`
  (1,858★, MIT)**, a portfolio optimiser. The 2026-11-23 census warned the bare word is unusable in this
  industry on the *phrase* channel; **this confirms it on the TOPIC channel**, which nobody had probed.
- **#247 — RMA as RATE-MONOTONIC ANALYSIS.** `topic:rma`'s #1 by stars is **`QuantumLeaps/Super-Simple-Tasker`
  (258★, MIT)**, an ARM RTOS. **11× the genuine domain ceiling of 23★.**
- **#248 — RMA as REMOTE MEMORY ACCESS.** #2 is **`ROCm/iris` (210★, MIT)**, AMD's multi-GPU Triton framework.
  **Noise #238/#239 of pass 67 reproduce exactly, from an independent probe.**
- **#249 — the APP-STORE REFUND population.** `topic:refund` → `argus-sight/refund-swatter-lite` (172★,
  Apache-2.0) and `seth-shi/apple-refund-assistant` (47★, Apache-2.0): real refund software, **wrong refund**.
- **#250 — the PAYMENT-GATEWAY DRIVER population, with a branch trap.** `topic:refund`'s #1 is
  **`phoenixg/omnipay-pingpp` (243★, MIT)** — and its **default branch is literally `rm`**. A hardcoded
  `/main/` returns a false absence on the plane's largest refund repo.
- **#251 — 🌎 `devoluciones`/`devoluções` IS LIBRARY LENDING.** 896 and 761 results; the top 8 of both are
  **biblioteca** systems for *empréstimos e devoluções*. 🔑 **The ambiguity of "returns" is NOT an artefact of
  English — it reproduces in Spanish and Portuguese, against the same collision (book lending).**
- **#252 — the GAME-FACTION population.** `"disposition engine"` → **5 worldwide**: `d1sco/cosfaction`
  (faction disposition for multiplayer games), `DanskyModZ/titans-disposition` (AI-coding-agent memory),
  `jameso107/JPL-hackathon` (planetary-flight anomaly triage). **Zero retail, down from 22 on 2026-11-23.**
- **#253 — the SOLAR-PV / URBAN-CADASTRE population.** `topic:circular-economy` returns **457** — the largest
  count on any probe this pass — topped by `pogopaule/awesome-sustainability-jobs` (516★, a **jobs list**) and
  `NatLabRockies/PV_ICE` (46★, photovoltaics). **The biggest adjacent corpus is not retail at all.**
- **#254 — 🔴 THE `virbahu` FARM.** **401 repositories**, **94 pushed on 2026-03-20 alone**, **all 4 KB**,
  **91 of a 100-repo sample at 0★**. It holds **6 of `topic:reverse-logistics`'s top 20 by stars (30.0 %)** —
  and pass 67's nomination named one of them as *"the entire open-source answer"*.
- **#255 — 🔴🔴 THE `ishandutta2007` AWESOME FARM, the largest this KB has measured.** **6,798 repositories, of
  which 6,329 are named `Awesome-*` (93.1 %)**. It owns the **#1 by stars of `topic:returns-management`**, at
  **2★**. 🔑 **With #254: two accounts hold 40 % of the most specific topic's top 20, because on a plane whose
  genuine ceiling is 23★ a farm's 1★ is competitive.**

## 2026-12-27 — pass 67: the plane this KB censused 21 passes ago and then called empty, and the agent layer that models human approval but carries no licence

**Plane:** the extended-warranty / service-contract plane. **Noise series #236–#245.** Existence
`git ls-remote --symref` **21/21 EXISTS**; negative controls returned the ambiguous
`could not read Username` signature and were asserted as such **before** any verdict (`66-D3` caveat, re-sealed
at §0.1 and still live). Licences **read from the bytes** on the **measured** default branch; **5 of 21
branches are not `main`**.

🔴🔴🔴 **THE PASS'S FIRST RESULT IS ABOUT THIS KB, NOT THE PLANE.** Pass 66 nominated this plane on the
strength of a shelf check — *0 of 3,105 headings* match `extended warranty`, `service contract` or
`warranty claim`. **The count reproduces exactly (0 of 3,121, denominator constructed in code).** And
**pass 46, on 2026-12-13, had already censused "the consumer warranty-terms plane" and published this very
plane's flagship and its #2 by stars.** The phrases missed it because pass 46 wrote *warranty-terms*. 🔑 **A
true zero, an honest denominator, and a false conclusion. The shelf probe answers "have I used these words",
never "have I worked this ground".**

### The agent layer, ranked by what it actually does

- 🥇 **`sassanix/Warracker` — AGPL-3.0, ★1,596, pushed 2026-12-25.** The plane's flagship. **This KB published
  it at ★1,588 on 2026-12-13: +8 stars in 14 days**, the only genuine drift figure this pass holds.
- **`mhaowork/warranty-watcher` — AGPL-3.0, ★25.** The **#1 by stars under the sealed token `topic:warranty`**,
  which is **64× below the plane's real ceiling.** MSP warranty sync, RMM/PSA integrations.
- 🌏 **`sjhesjaj/GroundedAgent` — NO GRANT, ★0.** E-commerce after-sales agent in Chinese: tool calling,
  **policy guard, human approval, idempotent execution, verifiable evaluation.** 🔑 **The most
  carefully-specified agent on the plane is the one a studio cannot legally use.**
- **`nemirsky/fieldRel` — NO GRANT (47-byte placeholder), ★3.** Field reliability **from warranty returns** —
  the only artefact treating claims as signal rather than cost.
- **`pendulum-max/Veritag` — MIT (`fe2a9817987f`), ★14.** On-chain warranty registry, Stellar Soroban.
- **`Aayush-Mishraa/Phoenix-Inwarranty-Flow-API-Tests-` — NO GRANT, ★2, pushed TODAY.**

### Noise series #236–#245 — ten off-plane populations, every non-zero read per `127-R4`

- **#236 — 🥇 THE GNU GPL LICENCE TEXT IS THIS PLANE'S NOISE POPULATION.** Unquoted `extended warranty`
  (135 results) returns, in its top five: a 2D-3D point-set registration paper (24★), a NASA Horizon
  dashboard (23★), and **three repositories whose entire content is a copy of the GNU GPL**
  (`frankmalcolmkembery/GNU-GENERAL-PUBLIC-LICENSE-Version-3-...` 9★, `Noykarde/NoykardeRepository` 8★,
  `BoysGmNg/EksvancRawGithubLicense` 7★). **0 of 5 genuine.** 🔑 **The words "extended" and "warranty" both
  occur in the warranty-disclaimer boilerplate this KB reads for every single row it publishes. The plane's
  vocabulary is contained in its own instrument's input.** Sharper than pass 66's Bee Movie.
- **#237 — the SOFTWARE service-contract population, and it owns the token.** `"service contract"` returns
  **754**, topped by **`symfony/service-contracts` at 2,613★ (MIT)** — *"generic abstractions related to
  writing services"*. Also `Microservice-API-Patterns/MDSL-Specification` (56★, Apache-2.0), `WSCF/WSCF` (35★).
  **The commercial instrument and the interface-abstraction idiom share a name, and the idiom outweighs the
  product by two orders of magnitude.** The sealed compound `"service contract" warranty claim` is **0**.
- **#238 — RMA as RATE-MONOTONIC ANALYSIS.** `topic:rma`'s #1 by stars is
  **`QuantumLeaps/Super-Simple-Tasker` (258★, MIT)** — an ARM Cortex-M hardware RTOS.
- **#239 — RMA as REMOTE MEMORY ACCESS.** #2 is **`ROCm/iris` (210★, MIT)**, AMD's multi-GPU Triton framework.
  **Three incompatible senses of "RMA" occupy the top four of one topic**, and Return Merchandise
  Authorization is #4 and #5.
- **#240 — the ChromeOS RMA-SHIM population.** `kxtzownsu/KVS` (24★, AGPL-3.0, branch `v2.0`), a deprecated
  kernver switcher. Device-recovery vocabulary, no commerce.
- **#241 — the INSURANCE-CLAIMS / KAGGLE population.** `"claims management"` returns **1,533**, topped by
  `databricks-industry-solutions/smart-claims` (38★) and two **BNP Paribas Cardif Kaggle** entries.
  **The token belongs to insurance data science, not to retail after-sales.**
- **#242 — the AWS BACKUP homograph.** `"protection plan"` (154) returns
  `aws-samples/automated-data-protection-plan-with-aws-backup` (4★, **MIT-0**) — a *data*-protection plan.
- **#243 — the DINOSAUR-INSURANCE population.** `"protection plan"`'s #1 is `RootBank/dinosure` (7★, MIT),
  *"the world's most comprehensive triassic protection plan"* — **a working insurance-product demo built as a
  joke, and structurally the closest thing in the top five to a real protection-plan engine.**
- **#244 — 🌎 the LATAM LANDING-PAGE population.** `"garantia estendida"` returns **5**, of which
  `Pedro-Tronco/landing-page-garantia-estendida-fertsensor` and `sitebiafluxo-del/pesquisa-garantia-estendida`
  (pushed 2026-12-25) are **marketing collateral and a survey, not systems.**
- **#245 — 🔴 the MODULE-SKELETON FARM, and it inflates every MIT count on this plane.**
  `warranty ecommerce module` (22) returns **five repositories from one owner** —
  `liberusoftware/module-ecommerce-module-ecommerce-warranty-and-claims-{nextjs,filament,flutter,nuxt,dart-desktop}`
  — **all MIT, all 0★, all pushed within 36 hours, all described as a "module skeleton"**. 🔑 **One intent
  published five times under five framework names. Counting repositories here would overstate the permissive
  tier of this plane by five, and a star filter does not remove them because they are tied at zero.**

## 2026-12-27 — pass 66: one vendor shutdown, sixteen independent rescue projects, and the plane's #2 agent is proprietary

**Plane:** the abandoned-connected-product / end-of-cloud-support plane. **Noise series #226–#235.** Existence
`git ls-remote --symref` **25/25 EXISTS**, negative controls **2/2 ABSENT**, asserted before any verdict.
Licences **read from the bytes** on the **measured** `default_branch` (7 of 25 are not `main`).

- 🥇🥇🥇 **ONE MANUFACTURER'S DECISION PRODUCED SIXTEEN INDEPENDENT OPEN-SOURCE PROJECTS.** Bose shut the
  SoundTouch cloud in **May 2026**. **15 of the 40 repositories in the `"cloud shutdown"` population (37.5 %)
  are SoundTouch rescues**, plus `JRpersonal/streborn` (202★, Apache-2.0) from the topic probe = **16**. They
  duplicate each other almost completely — six independently rebuild *the six preset buttons*. 🔑 **This is the
  measurable unit of after-sale liability: not a market, a single vendor decision, and the duplication says
  nobody is coordinating the response. No retailer is in any of the sixteen.**
- 🔴 **The plane's #2 agent by stars cannot be built on.** `Junkz3/wrench-board` (300★) — the API says
  `NOASSERTION`; the 3,583 B file says **`WRENCH BOARD - PROPRIETARY SOURCE-AVAILABLE LICENSE`**. **Second
  consecutive pass in which this plane's best agent is proprietary** (pass 65: a 295★ flagship).
- 🥇 **The first packaged AI-agent artefact found on this plane is a Claude Code skill.**
  `bitranox/soundtouch-decloud` (MIT) ships the whole rescue as an agent skill rather than as a program — and
  the same author also ships `soundtouch-zonemaster` (MIT) as conventional code. **One author, both forms.**
- ⚠️ **`NOASSERTION` resolved two ways again, and they are not each other:** `wrench-board` = **proprietary**;
  `nickles-lee/hkg_SCOURGE` (71★) = **AGPL-3.0 with ADDITIONAL TERMS under §7**, in a 36,361 B `LICENSE` whose
  **first 38 lines are the project description**. 📌 **13 of 13 in this KB: the field has never once predicted
  the law.**
- 🌎 **LATAM's only after-sales-desk artefact, and it is in Spanish.** `marcosblg/assetscope` (8★, AGPL-3.0) —
  *"Inventario, garantías y fin de soporte en un solo archivo HTML. Sin servidor."* **Found under
  `"fin de soporte"`, invisible to every English probe this KB has ever run on this plane.**

## 2026-12-24 — pass 65: the agent layer is MCP-shaped, and the plane's 295★ flagship is proprietary

**Plane:** right to repair. **Noise series #221–#225.** Existence `git ls-remote --symref` 25/25, negative
controls 3/3 ABSENT. Licences read from bytes on the measured `default_branch`.

🥇🥇🥇 **The agent layer on this plane is MCP SERVERS, and it appeared in the last 90 days.** Three of the
seven agents censused are Model Context Protocol servers (`PROGU223/repairbot-mcp` 2026-12-23,
`Dthen/ifixit-mcp` 2026-09-27, and `Junkz3/wrench-board` which is an LLM technician rather than a server).
📌 **The repair trade's knowledge — error codes, service manuals, fault trees — is exactly the shape MCP was
built to serve, and builders found that out this quarter.**

🔴 **And the flagship grants nothing.** `Junkz3/wrench-board` (**295★**, pushed 2026-07-20) ships
`LICENSE` = **"WRENCH BOARD — PROPRIETARY SOURCE-AVAILABLE LICENSE … All rights reserved"** (3,583 B). It is the
#2 star holder in `topic:right-to-repair`. **Fourth consecutive pass in which the agent layer's star leader
grants nothing.**

⚠️ **`65-R2` — the MIT MANIFEST.** `PROGU223/repairbot-mcp`'s `LICENSE` opens `MIT License` and then limits
itself: *"this licence applies only to the documentation and configuration files in this repository (README.md,
SECURITY.md, server.json)."* The server code, data, name and logo are reserved. **A licence filter sees MIT and
delivers a README.**

✅ **What is genuinely buildable:** `vidar808/OpenVehicleLab` (**MIT**, 1,080 B, 2026-12-23) and
`Dthen/ifixit-mcp` (**ISC-family**, 607 B). Everything else on the agent tier is GPL-3.0, proprietary, or
scoped.

| Agent | Repo | Licence (bytes) | ★ | Pushed |
|---|---|---|---|---|
| Wrench Board | [Junkz3/wrench-board](https://github.com/Junkz3/wrench-board) | 🔴 PROPRIETARY, 3,583 B | 295 | 2026-07-20 |
| RepairBot MCP | [PROGU223/repairbot-mcp](https://github.com/PROGU223/repairbot-mcp) | ⚠️ MIT scoped to 3 files, 1,262 B | 0 | 2026-12-23 |
| iFixit MCP | [Dthen/ifixit-mcp](https://github.com/Dthen/ifixit-mcp) | ISC-family, 607 B | 1 | 2026-09-27 |
| OpenVehicleLab | [vidar808/OpenVehicleLab](https://github.com/vidar808/OpenVehicleLab) | MIT, 1,080 B | 0 | 2026-12-23 |
| Klemme15 | [Expos-AI/Klemme15](https://github.com/Expos-AI/Klemme15) | GPL-3.0, 35,149 B | 33 | 2026-12-24 |
| Honda Diagnostic Suite | [huhwhatbruh/HondaDiagnosticSuite](https://github.com/huhwhatbruh/HondaDiagnosticSuite) | GPL-3.0, 35,150 B | 42 | 2026-12-23 |
| BMW Unified DB | [gediz/bmw-unified-db](https://github.com/gediz/bmw-unified-db) | ⚠️ MIT + data carve-out, 1,422 B | 23 | 2026-10-04 |

🔴 **Declared empty, not absent:** no Asian-language repair agent was sought (`th`, `vi`, `hi`, `tl` unprobed
for a **SEVENTH** consecutive fleet pass). No retailer-facing repair agent exists in any language probed.

## 2026-12-23 — pass 64: the agent layer arrived as an agent SKILL, and the best plugin on the plane blocked its own production release

**Plane:** age-restricted sales. 🔴 **NOT a new plane — censused by this KB at pass 13 (2026-12-01), 11 heading
matches across 7 of 8 files, measured before the first search at the pass-63 START revision per `62-L3`.** This
is a **22-day delta**. **Noise series #220.**

### What is new THIS WEEK, dated from the pushes

| Repo | Licence (bytes) | Pushed | Age at this pass | Note |
|---|---|---|---|---|
| [`LorchZachery/app-store-age-verification`](https://github.com/LorchZachery/app-store-age-verification) | **MIT** (1,071 B `575877905b2b`) | **2026-12-23** | **hours** | 🥇 **The agent layer, and it is an AGENT SKILL** — a repo scanner "for Claude Code, ChatGPT, Codex" checking **Texas SB 2420, Utah, Louisiana, California AB 1043** |
| [`StefanPilzLtd/StPiGhCroatianAgeVerification`](https://github.com/StefanPilzLtd/StPiGhCroatianAgeVerification) | **MIT** (1,072 B `13af27da4ffd`) | **2026-12-23** | 20 days | 🥇🥇 Complete Shopware 6.7 plugin for Croatia's statutory alcohol age check. **Production blocked in code** |
| [`parler-haut-interagir-librement/age-gate-bundle`](https://github.com/parler-haut-interagir-librement/age-gate-bundle) | MIT (1,155 B `2da07e888147`) | **2026-12-23** | 7 days | Symfony bundle: age **bracket** not date of birth, session-scoped, `is_granted()` voter |
| [`veristack-tech/face-recognition-api-python`](https://github.com/veristack-tech/face-recognition-api-python) | MIT (1,066 B `8632d59f7cd7`) | **2026-12-23** | **hours** | One of **four same-day SDKs** (also [go](https://github.com/veristack-tech/face-recognition-api-go), [ruby](https://github.com/veristack-tech/face-recognition-api-ruby), [javascript](https://github.com/veristack-tech/face-recognition-api-javascript)) for one proprietary face/age service |
| [`keri-foundation/mdoc-interop`](https://github.com/keri-foundation/mdoc-interop) | Apache-2.0 (11,346 B `a0bd0ad0096e`) | **2026-12-23** | from pass 13 | **The only genuine licence-file change on the plane in 22 days — and it is a copyright-holder rename worth +5 B** |
| [`zigapovhe/age_range_signals`](https://github.com/zigapovhe/age_range_signals) | MIT (1,066 B `c6488d1288a3`) | 2026-12-21 | 2 days | **19★ — breaks pass 13's 4★ ceiling.** Flutter over **Google Play Age Signals** + **Apple DeclaredAgeRange** |
| [`Trusteedxyz/agentic-commerce-woocommerce`](https://github.com/Trusteedxyz/agentic-commerce-woocommerce) | **GPL-2.0** (17,984 B `edaef632cbb6`) | 2026-12-19 | 4 days | Governs **what an AI agent may do in a store**; UCP/MCP/WebMCP, signed receipts. 🔴 Copyleft |

### 🥇 The centre of gravity of this plane MOVED in 22 days, and it moved to the operating system

Pass 13 found this plane's implementable core in **EU wallet cryptography** — mdoc, ISO 18013-5, Longfellow ZK.
Three of this pass's seven new artefacts instead wrap **`Google Play Age Signals API`** and
**`Apple DeclaredAgeRange API`** (iOS 26+), and the one with the most stars on the whole plane is the Flutter
binding over exactly those two. 🔑 **The driver is named in `app-store-age-verification`'s own description: US
**app-store** age-verification statutes (TX SB 2420, UT, LA, CA AB 1043).** ⇒ **The duty moved up the stack to
the app store, the platforms answered with an OS API, and the open-source layer is now binding to the OS rather
than to the wallet.** 📌 **Pass 13's EU-wallet reading is 22 days old and already describes a minority of new
supply.**

### 🔴 Decoy and probe failures measured this pass, so the next pass does not pay for them again

- 🔴 **`shopware age verification plugin` → 0 repositories, while the single best artefact on this plane IS a
  Shopware age-verification plugin.** It surfaced only via `age verification created:>2026-12-01` with
  `sort=updated`. **A probe naming the platform and the duty together returned nothing; the undated generic
  probe sorted by recency returned everything.** This re-confirms pass 13's prescription — *`sort=updated` is
  where every usable artefact in this plane lives* — and it is now a measured failure, not advice.
- 🔴 **`medusa plugin age verification` → 0, `odoo age restriction pos module` → 0, `point of sale age restricted
  alcohol tobacco` → 0** — all three **still** zero, 22 days after pass 13 measured them zero.
- 🔴 **`woocommerce age verification` → 35, and the top result by stars is `m4mansoor/seo-agent` (8★), an SEO
  agent.** The WordPress ecosystem is the only platform with real age-gate supply, and its own probe is still
  led by an off-plane agent repo.
- ⛔ **`FaceOnLive/IDV-Agent` — 837★, the most-starred on-plane artefact on earth, grants NOTHING.** Seven
  licence filenames 404, and there is **no `package.json`, `pyproject.toml`, `setup.py`, `composer.json` or
  `Cargo.toml`** either. Absence is **affirmable**: `README.md` returned 200, so the channel is open.
  **Named here so the next pass does not mistake 837 stars for supply.**

## 2026-12-23 — pass 63: the plane with no agents at all, and a repository that rewrote its own README this morning

**Plane:** shop trading hours & Sunday/holiday trading law. **New to this KB** (10 of 11 label probes TRUE ZERO
measured at pass-62 START; the one heading match at pass-62 CLOSE was self-planted). **Noise series #219.**

### What is new THIS WEEK, dated from the pushes

| Repo | Licence (bytes) | Pushed | Age at this pass | Note |
|---|---|---|---|---|
| [`krzsztfwtk/niedziela-handlowa`](https://github.com/krzsztfwtk/niedziela-handlowa) | **no licence file** | **2026-12-23** | **hours** | 🥇 Its README carries **today's date**: the repo regenerates its own answer to *"is today a trading Sunday?"* on a schedule. **The most active artefact on this plane is a cron job.** |
| [`Universal-Commerce-Protocol/ucp`](https://github.com/Universal-Commerce-Protocol/ucp) | **Apache-2.0** | 2026-12-22 | 1 day | 3,570★. The agentic-commerce spec that any hours rule will eventually be asked through. |
| [`sthamann/awesome-agentic-commerce`](https://github.com/sthamann/awesome-agentic-commerce) | **CC0-1.0** | 2026-12-22 | 1 day | 131★, *"curated and updated daily"* — a list, not a tool, and 🔴 **CC0 is a public-domain dedication, not a software licence: it is the wrong instrument for code and the right one for a list.** |
| [`devlab-group/agent-commerce`](https://github.com/devlab-group/agent-commerce) | **Apache-2.0**, 11,358 B | 2026-12-18 | 5 days | 86★. Non-custodial gateway in front of an existing API. |
| [`spatie/opening-hours`](https://github.com/spatie/opening-hours) | **MIT**, canonical **only after markdown normalisation** | 2026-12-17 | 6 days | 1,715★ — the plane's leader, and the file that exposed `63-R1`. |
| [`NVIDIA-AI-Blueprints/Retail-Agentic-Commerce`](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce) | **Apache-2.0** | 2026-12-16 | 7 days | 93★. ACP **and** UCP in one reference implementation. |

### 🔴 What is NOT here, stated because an absence this clean is a finding

**No agent.** No MCP server, no tool-calling wrapper, no planner, no retrieval layer anywhere on shop trading
hours, in any language, at any star count. The agent column of this table is **empty by measurement, not by
omission** — and the plane is not obscure: it binds every physical retailer in Germany, Poland, the UK, four
Australian states, Japan and Chile.

### 🥇 A contamination species this fleet has not named: THE CORPUS-DUMP REPOSITORY

Ranking `opening_hours` by stars put **five of the top twelve** results in a class that is not a project at all:

| Repo | Stars | What it actually contains |
|---|---|---|
| `Sfedfcv/redesigned-pancake` | 290 | A dump of GitHub's own docs pages |
| `danderfer/Comp_Sci_Sem_2` | 241 | **The Bee Movie script** |
| `MarkipTheMudkip/in-class-project-2` | 99 | **The Bee Movie script** |
| `Rastaman4e/-1` | 86 | **The NiceHash Terms of Service** |
| `S4ltster/Beemovie` | 54 | **The Bee Movie script** |

These match because a long enough unrelated text contains almost any moderately common phrase, and they **rank
high** because joke-dump repositories accumulate stars as jokes. 📌 **This is distinct from every species already
named in this fleet.** A clever homonym (`media` 123) and a boring substring (`media` 124) are string accidents;
an adjacent-plane referent collision (`media` 125) is a real sense in the wrong domain; a self-contaminated probe
log (`media` 126) is the KB citing itself. **Here the string is present, in a plausible sense, in a repository
that is not software.** ⇒ **`63-R4`: star-rank is NOT a quality filter on a phrase census — on a common phrase it
actively promotes corpus dumps, because the same property that makes a dump match everything makes it popular.**
Filter on whether the repo has a language and a licence before you rank it.

---
## 2026-12-19 — pass 62: the plane whose entire agent population is one dormant literature review, and a 4,557★ "MIT" POS that forbids white-labelling

**Plane:** cash acceptance — the retailer's duty to take physical notes and coins. **New to this KB** (10 of 11
label probes TRUE ZERO before the first search; no prior pass heading names it).

### What is new THIS WEEK, dated from the pushes

| Repo | Licence (bytes) | Pushed | Age at this pass | Note |
|---|---|---|---|---|
| [`MohamedSalah-13/cash-drawer`](https://github.com/MohamedSalah-13/cash-drawer) | MIT, canonical `fe2a9817987f`/1020 | **2026-12-14** | **5 days** | Opens a cash drawer via receipt printer, network or serial port |
| [`arka162/retail-print-kit`](https://github.com/arka162/retail-print-kit) | MIT, canonical `fe2a9817987f`/1020 | **2026-12-08** | **11 days** | ESC/POS receipts + cash drawer + ZPL/TSPL/EZPL labels in one kit |
| [`opensourcepos/opensourcepos`](https://github.com/opensourcepos/opensourcepos) | **MIT + appended footer clause** (2,537 B) | **2026-12-18** | **1 day** | 4,557★. Actively maintained — and **not white-labellable**, see below |
| [`spree/spree`](https://github.com/spree/spree) | BSD-3-Clause, 1,628 B | **2026-12-19** | **same day** | 15,897★. Pushed the morning of this pass |

🥇 **Two brand-new MIT cash-drawer libraries in eleven days is the only genuine velocity signal on this plane** —
and both are single-author, 1★ repositories. **The device layer is being rebuilt right now by individuals, while
the compliance layer does not exist at all.**

### 🔴 The agent layer, measured rather than described

`"cash acceptance"` **quoted** returns **one repository in all of GitHub** — 0★, MIT, last pushed 2023-04-20, and
it is a **literature review** (`NomDeiX/Cash-and-Card-Acceptance-in-Retail-Payments-Motivations-and-Factors`),
not a tool. `cash register fiscal open source` and `coin dispenser vending cash` both return **0**.

📌 **The best-licensed artefact on the plane is [`microsoft/banknote-net`](https://github.com/microsoft/banknote-net)
(45★, MIT, 2026-08-25) and it was built for ASSISTIVE CURRENCY RECOGNITION for blind and low-vision users.** The
only serious open model for recognising physical money came from accessibility research, not from retail.

### 🥇🥇 The licence finding a studio must read before quoting work

`opensourcepos/opensourcepos` ships the full canonical MIT grant **plus 62 appended words**: the footer signature
carrying version, hash and a link to `opensourcepos.org` **"MUST BE RETAINED, MUST BE VISIBLE IN EVERY PAGE and
CANNOT BE MODIFIED."** GitHub reports `NOASSERTION` and **GitHub is correct.** A client-branded POS cannot be
built on it. Found by word-level diff after two plausible hypotheses (multi-holder copyright block; indentation)
were tested and **both failed**.

### Phrase-gate, run from the first query per `61-L2`

| Term | Unquoted | Quoted | Inflation |
|---|---|---|---|
| `cash acceptance` | 15 | **1** | **15×** |
| `legal tender` | 94 | **57** | **1.65×** |

🔴 **The inflation rate is TERM-DEPENDENT and cannot be corrected by a constant factor** — reproducing media pass
125's result on a third plane. And `legal tender`'s residue is not noise but a **homonym**: the top hits are public
**procurement tendering** (*licitaciones*), including one MIT repo that looked on-plane until it was read.

## 2026-12-19 — pass 61: a bibliography in the licence file, and an agent layer born eight months ago

Plane: **retail site selection / trade-area & catchment analysis**. Inherited nomination, **re-measured and
reproduced** at 14 of 14 cells (`compose/predictions_pass61.md` §1.1).

**🥇 THE WEEK'S FINDING — AN ACADEMIC BIBLIOGRAPHY DEFEATED GITHUB'S LICENCE DETECTOR.**
[`dungnotnull/retail-location-intelligence-agent-skill`](https://github.com/dungnotnull/retail-location-intelligence-agent-skill)
(4★, 2026-07-02) reports **`NOASSERTION`**. Its `LICENSE` is 1,725 B, and **lines 1–19 are verbatim MIT**. The
remaining 612 characters are a *Framework Citations* block citing **Huff (1964), Reilly (1931), Christaller (1933)
and Applebaum (1966)**. 📌 **The repo is MIT; the API says it is unlicensed; the cause is a reading list.** The
committed normaliser returned `51eed266be24 / 1632` and said *"UNRECOGNISED — read it by hand"* instead of
guessing. **The instrument worked.**

**🥇 THE AGENT LAYER ON THIS PLANE IS EIGHT MONTHS OLD.** All six located agents were pushed in 2026, the oldest
in **March**. Stars run **0 to 4**. 🔴 **Three of six carry no grant at any of eight licence filenames**, so a
studio may build on three:

| Agent | ★ | Licence (BYTES) | Pushed |
|---|---|---|---|
| [retail-location-intelligence-agent-skill](https://github.com/dungnotnull/retail-location-intelligence-agent-skill) | 4 | **MIT** (API wrong) | 2026-07-02 |
| [SiteScanner-AI](https://github.com/aniket-work/SiteScanner-AI) | 4 | 🔴 NONE | 2026-03-22 |
| [retailiq-location-intelligence](https://github.com/Harshith69/retailiq-location-intelligence) | 1 | **MIT** | 2026-11-01 |
| [AI-Based-Retail-Location-Intelligence](https://github.com/ammy194/AI-Based-Retail-Location-Intelligence) | 1 | **MIT** | 2026-06-09 |
| [raul-padua/retail-location-intelligence](https://github.com/raul-padua/retail-location-intelligence) | 0 | 🔴 NONE | 2026-11-09 |
| [mateuszmroz-data/Retail-Location-Intelligence](https://github.com/mateuszmroz-data/Retail-Location-Intelligence) | 0 | 🔴 NONE | 2026-11-06 |

**🥇 A GENERAL RETAIL-AGENT BLUEPRINT, FOUND BY ACCIDENT FROM A MALFORMED QUERY.**
[`anthropics/commerce-agents`](https://github.com/anthropics/commerce-agents) — **3,609★, Apache-2.0, pushed
2026-12-11**, *"Reference blueprint for building shopping and merchant agents."* 🔴 **It is not on the
site-selection plane and it is the best-licensed retail agent artefact in this census by three orders of
magnitude of stars.** ⚠️ **Recorded with its provenance: it surfaced from a query whose `OR` GitHub mis-parsed
into 204,064 results. A broken instrument returned a real finding — which is a reason to read results, not a
reason to trust broken instruments.**

**🔴 `61-P5` FALSIFIED — A 15-RUN STREAK ENDS, AND NOT BECAUSE OF SORT ORDER.** The errand predicted
`sort=updated` would out-perform `sort=stars` for the sixteenth consecutive fleet run. Same query, both sorts:
**`sort=stars` returned 3 on-plane of 8; `sort=updated` returned 0 of 8.** 📌 **The cause is the probe, not the
sort: `site` ⊂ `website`.** Every `sort=updated` hit was a retail *web page* — an ERP landing site, a POS site, a
portfolio. **`sort=stars` filtered them out only by accident, because websites do not accumulate stars.**
🔑 **A sort order cannot rescue an ambiguous probe; recency AMPLIFIES it, because recency has no quality filter
while stars accidentally has one.**

**🔴 FOUR SENSE-DISPLACEMENTS ON ONE PLANE — the species pass 60 predicted would claim `catchment` claimed four
terms:** `catchment` → **Two-Step Floating Catchment Area**, a health-services accessibility method (4 of top 10);
`isochrone` → **stellar astrophysics** ([`isochrones/isochrones`](https://github.com/isochrones/isochrones), 145★
MIT, *"MCMC fitting of stellar properties"* — the 3rd-ranked isochrone repo on GitHub is about **stars**, in both
senses); `huff model` → **invasive-species spread** (`mmarsole/GIS5572BMSBProject`, the brown marmorated stink bug
across Minnesota); `site` → **website**. 📌 **Every single one is invisible to a token counter and visible only to
reading.**

## 2026-12-18 — pass 60: the questionnaire that defines the trade has existed since 2016, has zero stars, and the regulator is the mystery shopper

**Plane:** mystery shopping / retail audit & compliance measurement (human-visit arm; the shelf-CV arm was
censused ~pass 17 and is excluded). **Noise series #216.**

🥇🥇🥇 **THIS PASS FALSIFIED ITS OWN HEADLINE PREDICTION AND THE REFUTATION IS THE FINDING.** `60-P8`, sealed
before the first search, said **no repository implements the trade's defining artefact** — a weighted, versioned
questionnaire that produces auditable evidence. [nixxa/SecretShopper](https://github.com/nixxa/SecretShopper)
(**MIT**, **0★**, pushed **2017-07-31**) does, and it versions the instrument **by effective date in the
filename**: `valar_report_tmpl_20161001.xlsx` → `_20170101` → `_20170401` → `_20170501` → `_20170601` →
`_20170701`, plus mobile and desktop checklist views and tests over the Excel scoring output. 🔴 **A star floor
of ONE excludes it.** Full working in `agents/top.md`, pass 60.

🥇 **THE REGULATOR IS THE MYSTERY SHOPPER — `60-P4` FALSIFIED BY A RULEBOOK SECTION WITH THE PLANE'S NAME ON IT.**
`60-P4` predicted **no region regulates mystery shopping as a named trade in any region.** The **FCA Handbook
`SUP 2.4` is literally titled "Mystery shopping"** and authorises the FCA's *own* use of it — representatives
"which may include individuals engaged by a market research firm" may approach a firm as potential retail
consumers, and the FCA may use what it obtains **in support of both its supervisory AND its enforcement
functions**. It even binds the regulator to the **Market Research Society Code of Practice**. Applied in anger on
**7 July 2026** against Basic Bank Account providers. **MAS (Singapore) runs the same instrument.** 📌 **So the
named instrument does not regulate the trade — it CONSTITUTES the state as a buyer of it.**

🔴 **`60-P3` FALSIFIED IN THE WRONG DIRECTION, AND PASS 59's MECHANISM IS WHY.** Predicted **≥30 %** licensed
against pass 59's 15.3 %. Measured over 261 on-plane repositories:

| Query | n | Licensed | Share | Licence spread |
|---|---|---|---|---|
| `mystery shop in:name` | 100 | 8 | **8.0 %** | NONE 90, MIT 4, GPL-3.0 4, NOASSERTION 2 |
| `mystery shopper in:name` | 97 | 11 | **11.3 %** | NONE 84, MIT 6, GPL-3.0 4, NOASSERTION 2, Apache-2.0 1 |
| `secret shopper in:name` | 35 | 2 | **5.7 %** | NONE 32, MIT 2, NOASSERTION 1 |
| `mystery shopping in:name` | 29 | 3 | **10.3 %** | NONE 26, MIT 2, GPL-3.0 1 |

📌 **Roughly 8–11 %, about half of pass 59's pawn plane — and pass 59 explains it exactly.** Its mechanism was
*"licence discipline is INHERITED FROM THE FRAMEWORK, not chosen by the domain"*: GTA-RP scripts were all GPL-3.0
because QBCore is. **Mystery-shopping developers join NO framework — they write a form app alone — so they
inherit nothing, including a licence.** 🥇 **The prediction is dead and the mechanism it was built on is
confirmed: this plane is the NEGATIVE CONTROL for pass 59's law, and it is the stronger evidence of the two,
because it was produced by a failed prediction rather than a successful one.**

**Permissive assets added to the KB this pass (all existence-gated `total_count==1` PRESENT, all licence bytes
read, all MIT files run through the committed normaliser):**

- **[nixxa/SecretShopper](https://github.com/nixxa/SecretShopper)** — MIT, 0★, 2017-07-31. The versioned
  questionnaire + report builder. **Vendor it; it will not be maintained.**
- **[yama3133/onmitsu-agent](https://github.com/yama3133/onmitsu-agent)** — MIT, 0★, 2026-07-12. 隠密 — an AI
  覆面調査員 agent for **Japan's Digital Agency 「源内」**. **No English query returns this repository.**
- **[nexorin9/infection-audit-image-review](https://github.com/nexorin9/infection-audit-image-review)** — MIT,
  0★, 2026-12-12. Photo + checklist → per-line compliance verdict **with evidence frames**, and it flags rows
  ticked compliant that the image contradicts. **Found in infection control; it is the retail audit spine.**
- **[We-Build-For-Good/skill-mystery-shopper](https://github.com/We-Build-For-Good/skill-mystery-shopper)** —
  MIT, 1★, 2026-10-20. ⚠️ Website UX testing, **not retail observation**.
- ⚠️ **[mhsu2112/reg-mystery-shopper](https://github.com/mhsu2112/reg-mystery-shopper)** — the supervisory
  toolkit; **Apache-2.0 by POINTER ONLY (805 B, zero grant clauses)**. Usable, but say so to the client.

🔴 **The licence instrument finding, and it is a correction to pass 59 made one pass later.** Pass 59 proposed a
**LENGTH FLOOR (~400 B)** to catch an unexecuted grant. **An 805-byte Apache appendix-boilerplate file clears
that floor and grants nothing.** Replacement sealed as **`grant_clause_gate_v1`: test for the operative grant
clause BY NAME**, which separated 7 licence files correctly where no threshold could. Working in `agents/top.md`.

## 2026-12-17 — pass 59: the only well-licensed pawn shop on GitHub is inside Grand Theft Auto

**Plane:** pledge & possession retail credit (pawnbroking, rent-to-own / hire purchase, layaway). 177 distinct
repositories censused across six queries, both `sort=stars` and `sort=updated`.

🥇🥇🥇 **THE LICENSED TIER OF THIS PLANE IS A VIDEO GAME, AND THE NUMBER IS 100 % ON THE COPYLEFT ARM.**
All **six** GPL-3.0 repositories in the census are FiveM / GTA-RP server scripts — a *simulated* pawn shop inside
Grand Theft Auto V — and they carry **120★ of the plane's 326★**:

| ★ | Repo | Licence | Verified as a game by |
|---|---|---|---|
| 60 | [IamLation/lation_pawnshop](https://github.com/IamLation/lation_pawnshop) | GPL-3.0 | description: *"A pawn shop script for FiveM"* |
| 29 | [qbcore-fivem/qb-pawnshop](https://github.com/qbcore-fivem/qb-pawnshop) | GPL-3.0 | *"Pawn Shop For QB-Core"* (FiveM framework) |
| 16 | [LamaarK/amari-pawnshop](https://github.com/LamaarK/amari-pawnshop) | GPL-3.0 | **README read**: `# amari-pawnshop (QB-CORE]` |
| 9 | [i-kulgu/qb-pawnshop](https://github.com/i-kulgu/qb-pawnshop) | GPL-3.0 | ⚠️ **name only** — no README or manifest at `main`. Declared weak |
| 4 | [r3ps4J/r3_pawnshop](https://github.com/r3ps4J/r3_pawnshop) | GPL-3.0 | *"Pawnshop plugin for ESX"* (FiveM framework) |
| 2 | [Qbox-project/qbx_pawnshop](https://github.com/Qbox-project/qbx_pawnshop) | GPL-3.0 | **`fxmanifest.lua` read**: `game 'gta5'` — definitive |

🥇 **And the mechanism, which is the transferable part: LICENCE DISCIPLINE IS INHERITED FROM THE FRAMEWORK, NOT
CHOSEN BY THE DOMAIN.** QBCore and ESX are GPL-3.0, so every script written against them is GPL-3.0 *by
inheritance* — the author never made a licensing decision. The real pawnbroker's developer joins no framework,
writes a CRUD app alone, and inherits nothing, **including a licence**: `jacksonpf1/pawn-shop-app` is the real
trade's star leader at 16★ and grants no rights whatsoever.

📌 **Operational consequence for sourcing, and it inverts the usual advice: to find licensed code in a vertical,
look for the FRAMEWORK, not the domain.** Sorting this plane by stars hands a studio six GTA mods.

**Agent layer: ZERO, and its one claimant was read.** `Adzy73/PawnBroker` ("Training an Agent in all things
pawnbroking") contains a git tutorial and nothing else. Full table in `agents/top.md` (pass 59).

**Longitudinal readings carried forward (same instrument, same query form):**

| Repo | Earlier readings | Today 2026-12-17 | Δ |
|---|---|---|---|
| `NVIDIA-AI-Blueprints/Retail-Agentic-Commerce` | 89★ (2026-11-20) → 92★ → 93★ (pass 58) | **93★**, Apache-2.0, pushed 2026-12-16 | **flat since pass 58** |
| `upsidelab/enthusiast` | recorded **"Unverified"** at `intel/market.md:11753` | **187★, MIT VERIFIED** — raw 1070 B `LICENSE.md`, normalised `fe2a9817987f` / 1020 B, pushed 2026-11-18 | 🥇 **debt discharged** |

🔴 **The four mandated generic searches (`top open source AI agents retail 2026`, `github trending retail AI`,
`open source platform retail ERP CRM`, `AI retail industry trends`) returned ZERO repositories this KB did not
already hold.** After 59 passes the generic layer is saturated; `upsidelab/enthusiast` and the NVIDIA blueprint
were both already here. **Stated as a measurement, not as a complaint: the marginal value of this routine is now
entirely in the plane work, and a pass that spends its budget on the generic queries will produce nothing.**

## 2026-12-17 — pass 58: the plane whose own name is a MINORITY SENSE of the word it is named after

**Plane:** retail price-gouging / emergency pricing. **Noise series #296.**

🥇🥇🥇 **`58-P11` CONFIRMED, and the mechanism is new to this KB's contamination taxonomy.** Censusing `gouging`
(95 repositories; top 12 by ★ = **94★ total**) shows **86★ of 94★ = 91.5 % off-plane**. But the contaminant is
**neither a branded software product nor a person-name handle** — the two species this KB had catalogued. It is
**the ordinary English word in its LITERAL, PHYSICAL sense**, and it arrives through *five* unrelated senses at
once:

| Sense of "gouge" | Repo | ★ | Licence | On-plane? |
|---|---|---|---|---|
| A Go pun on "gauge" (system monitoring) | https://github.com/mehmetaltugakgul/GOuge | 31 | none | ❌ |
| Security tooling — to "gouge out" URLs (Burp extension) | https://github.com/mqst/gouge | 30 | none | ❌ |
| Packaging — "gouged out scies" | https://github.com/a-scie/ptex | 14 | Apache-2.0 | ❌ |
| Machining — CNC **gouge** avoidance | https://github.com/soyleremo3/solidworks-cam-cnc-skill | 6 | MIT | ❌ |
| Woodturning — a **gouge** is a chisel | https://github.com/DavidPx/SketchupGougeCreator | 3 | MIT | ❌ |
| Geology — **fault gouge** in DEM simulation | https://github.com/Jing-Lee-tj/awesome-dem-simulations | 1 | none | ❌ |
| **Pricing law** — landlord price gouging | https://github.com/ehutt/rent-radar | 3 | **MIT** | ✅ |
| **Pricing law** — crowd-sourced price comparison vs gouging | https://github.com/Archit404Error/PriceMerge | 1 | none | ✅ |

🔴 **Pricing is the MINORITY sense of the plane's own name, by star mass and by repository count.** A census that
trusted the token would have reported a 95-repository plane; the plane has **seven** repositories and **8★ of
94★ = 8.5 %** of the token's star mass. 📌 **Third contamination species, now named: ORDINARY-WORD LITERAL SENSE.
It is worse than the other two because a brand or a handle is recognisable on sight in a results list, while a
literal sense reads exactly like a domain term and passes human review.**

⚠️ **`58-P4` (inherited from pass 57) scores HIT ON THE LETTER with a declared reservation.** Its two clauses:
contamination **> 40 % of top-12 star mass** — satisfied at **91.5 %**, comfortably; and the dominant contaminant
being *"a branded software product, not a person-name handle"* — `GOuge` and `gouge` **are** product names, so
the letter holds. 🔴 **But the letter is the wrong question.** Those products are *named after the physical verb*;
the generative cause is the English language, not a vendor. **The prediction's own taxonomy had two species and
the world had three. Scored as a hit, published as a taxonomy failure.** 📌 Also recorded: **the plane has no
acronym at all**, so `58-P4`'s "main acronym" clause was applied to the plane's main **token**. The substitution
is declared rather than smoothed over.

### 🔴 `58-P3` IS FALSIFIED — fourth consecutive confirmation does NOT arrive

Prediction: *a star floor of ≥ 2★ will again exclude the most incorporable asset on the new plane.* **Falsified
by its own stated condition — the best asset has ≥ 2★.** The only licensed, on-plane asset is
`ehutt/rent-radar`: **MIT, canonical 1,020 B, and 3★.** A 2★ floor **keeps** it.

📌 **The reason matters more than the score, and it rescues the underlying idea from the dead prediction.** On
this plane **100 % of the `price gouging in:name` population is BOTH 0★ AND unlicensed.** The two filters select
the *same* set, so the star floor is not doing any work here — **the licence floor already removed everything the
star floor would have removed.** 🔴 **A star floor is a filter of death only where stars and licences are
INDEPENDENT. Passes 55–57 measured planes where they were; this one is a plane where they are perfectly
confounded, and the prediction could not tell the two situations apart.** The successor prediction must therefore
be about **the correlation**, not about the floor.

### Trending at the agent layer this week

- **`Universal-Commerce-Protocol/ucp`** (Apache-2.0, **3,558★**) was **pushed on 2026-12-17 — today**. Catalog,
  cart and checkout, co-developed by Google with Shopify, Etsy, Wayfair, Target and Walmart.
- **`anthropics/commerce-agents`** (Apache-2.0, 3,602★, pushed 2026-12-11) — shopping *and* merchant agents in one
  blueprint; the merchant side is the half most retail KBs omit.
- **`NVIDIA-AI-Blueprints/Retail-Agentic-Commerce`** (Apache-2.0, 93★, pushed 2026-12-16) — ACP reference
  implementation, i.e. **a second vendor implementing a protocol it did not author**, which is the first real
  signal that ACP is a standard rather than an announcement.
- **`sthamann/awesome-agentic-commerce`** (CC0-1.0, 131★, pushed 2026-12-16) — *"curated and updated daily"*,
  tracking UCP/AP2/ACP together. 🔴 **CC0 is a dedication, not a code licence; useful as a map, never as a
  dependency.**
- **`filtalgo/Filtmall-Shopping-Skill`** (Apache-2.0, 913★, pushed 2026-12-17) — agent-native shopping skill;
  surfaced by the census and **not** licence-verified by bytes this pass.

## 2026-12-17 — pass 57: the licence file that says MIT, contains none of MIT, and normalises to the digest of the empty string

**Plane:** prescription-medicine serialisation at the retail dispenser — chosen by scanner after 38 candidate
planes were grepped (`DSCSA` 0 hits, `EMVS` 0, `VRS` 0, `dispenser` 0 in this repo), against `EPCIS` 104 and
`GTIN` 98. **The KB owned the wire format for 56 passes and never pointed it at the pharmacy counter.**

| Agent / tool | Repo | Licence (bytes · normalised) | ★ / pushed | Note |
|---|---|---|---|---|
| `epcisval` validator | [andrew-myers-collab/epcis-dscsa-validator](https://github.com/andrew-myers-collab/epcis-dscsa-validator) | **MIT** (1,069 B · `fe2a9817987f`) | 0★ · 2026-12-03 | 🥇 Best asset on the plane. Stdlib only, **no network calls**, EPCIS 2.0 + 1.2, event-order and aggregation checks |
| Node port | [andrew-myers-collab/epcis-dscsa-validator-js](https://github.com/andrew-myers-collab/epcis-dscsa-validator-js) | **MIT** (1,069 B · `fe2a9817987f`) | 0★ · 2026-12-05 | Identical licence bytes to its Python twin |
| DscsaBridge | [WorldsGreatestDetective/DscsaBridge](https://github.com/WorldsGreatestDetective/DscsaBridge) | **MIT** (1,063 B · `fe2a9817987f`) | 0★ · 2026-11-18 | X12 810/856/997 **and** EPCIS reconciled together; quarantine + duplicate-serial detection |
| Exception-Copilot | [arjuns091207/Exception-Copilot](https://github.com/arjuns091207/Exception-Copilot) | 🔴 **No licence file** | 0★ · 2026-12-08 | On the plane's real pain point, pushed 9 days ago, **not adoptable** |
| 码上放心 XML tool | [calpeng132/codesafe-xml-tool](https://github.com/calpeng132/codesafe-xml-tool) | **MIT** (1,087 B · `fe2a9817987f`) | 1★ · 2026-12-07 | APAC platform adapter; byte-faithful output, offline |
| GS1 pharma MENA | [NBrain-Studio/nbrain-gs1-pharma-supply-mena](https://github.com/NBrain-Studio/nbrain-gs1-pharma-supply-mena) | 🔴 **115 B "MIT" with NO terms → `e3b0c44298fc`** | 0★ · 2026-12-06 | 🥇🥇 **The fourth licence state** |

🥇🥇🥇 **HEADLINE — a fourth licence state, and the first live mislabel this KB's own instrument has caught.** The
115-byte file is a title line and a copyright line. `grep -ic "permission is hereby granted"` → **0**;
`grep -ic "without warranty"` → **0**. Strip the two lines the normaliser exists to strip and **nothing remains**:
the normalised digest is `e3b0c44298fc`, the SHA-256 prefix of the **empty string**. 📌 **GitHub's API called it
`NOASSERTION` and was right; a human reading line 1 would call it MIT and would be wrong. Any normalised licence
digest equal to `e3b0c44298fc` is a licence with zero terms — a reusable gate for the whole fleet.**

🥇 **`in:name` replicated with controls on a new token:** `repo:dscsa/documentation dscsa in:name` → **1** (the repo
is named *documentation*; the string is only in the **owner**); negative control `zqxjkbrtfg` → **0**. Hence
`dscsa` → 57 but `dscsa in:name` → **60**.

🥇 **Star floor is a death filter for the third consecutive pass across two industries:** the best asset here has
**0★** and the highest-starred on-plane repo in the census has **five**.

## 2026-12-16 — pass 56: the retail-relevant adverse-event register is the thinnest-served of four with the IDENTICAL publication regime

**This week's plane: FDA CAERS — foods, dietary supplements and cosmetics — benchmarked against FAERS (same
agency, drugs), JADER (Japan's PMDA, drugs) and EudraVigilance (EMA, drugs).** Pass 55's nomination asked for
*one register whose case-level micro-data IS freely downloadable but which ships NO sampling frame and NO
weights*. CAERS is exactly that, and so are FAERS and JADER — which is what made the comparison possible.

🥇 **The result refutes both of this KB's two newest laws at once.** `R54-1` (the tier scales with the
published part) and `R55-1` (the tier forms on a projectable instrument) both locate the cause in the
**publication regime**. Three of the four registers are **identical on every clause of both laws** and their
tiers differ by **up to 92× in weight**. What moves instead:

- **Subject stakes.** FAERS vs CAERS — same agency, same quarterly file format, same language, same absence of
  frame and weights. **Thickness ~449 vs 13, weight 368★ vs 4★.** The only difference is drugs vs groceries.
- **Language reach.** FAERS vs JADER — same subject, same regime. **Thickness ~449 vs 6.** The only difference
  is that JADER's documentation is Japanese.

📌 **For a retail studio this is the whole pitch in one line: the ETL is already written, on the wrong
register.** FAERS ships seven maintained loaders, an Apache-2.0 signal-statistics engine and an R package;
CAERS ships the same quarterly-file shape and **one** permissively-licensed artefact at 1★. Porting a mature
FAERS pipeline onto CAERS is a format exercise, not a research project.

🥇 **And CAERS answers the question NEISS cannot.** Pass 55's `Pattern 239` recommended building on NEISS and
recorded that **NEISS codes product CATEGORY, never BRAND**, forcing a narrative-extraction layer to recover
brand. **CAERS carries the brand name natively.** ⇒ **For "is anything in MY assortment hurting people",
pass 55's recommendation inverts: NEISS for projectable national estimates, CAERS for brand-level assortment
questions.** The one artefact that already does brand-level work on CAERS
([`pso52-coder/fda-caers-adverse-event-analysis`](https://github.com/pso52-coder/fda-caers-adverse-event-analysis),
720 KB, no licence) documents itself **in Korean** — *"FDA 식품 이상사례 신고 9만 건 재현·검증 — 지표 정의 감사와
브랜드 사례 분석"*, a reproduction and audit of 90,000 food adverse-event reports with brand case analysis.
🔴 **An English-only census would have scored this plane's most commercially relevant artefact as absent.**

**Scorecard: 7 HIT · 4 FAIL · 1 pre-declared branch that did not fire.** 🔴 **The four failures are worth more
than the seven hits, because three of them kill an instrument rather than adding a row** — see
`intel/trends.md` §11 for the id-by-id table with signed errors.

**Noise series #214.**



## 2026-12-16 — pass 55: the tier formed on the rung that publishes a SAMPLE OF ~100 HOSPITALS, not on the rung that publishes every eligible report

**This week's plane: the US CPSC's consumer-product injury information, published by one agency under one
statute at FOUR completenesses.** Pass 54's nomination asked for *one region, one duty, population LARGE and
CHANGING but publication PARTIAL*, and said to vary **only** how much of the population reaches the public. Four
regions could not supply that; **one agency can**, and the plane was authorised by grep rather than by clinical
or legal plausibility (`compose/predictions_pass55.md` §0) — 🔴 **necessary, because `CPSC` already returns 45
hits in this KB and all 45 are pass 18's recall plane.**

### 🥇🥇🥇 `R54-1` is REFUTED as written, and the replacement is sharper

`R54-1` said *the open tier scales with the **published** part, not the maintained part.* Measured as the `P56`
triple:

| Rung | What is published | altitude | thickness | weight |
|---|---|---|---|---|
| **1 — recalls (FULL)** | every recall notice, keyless API | 2 | 3 | **~148★** *(pass 18, cited)* |
| **2 — Reports of Harm (PARTIAL BY ELIGIBILITY)** | individual reports meeting §6A criteria, **as received** | **1** | **2** | **0★** |
| **3 — NEISS (PARTIAL BY SAMPLING)** | a **probability sample against a goal of 100 hospitals** | 🥇 **3** | **14** | **~77★** |
| **4 — unpublished (WITHHELD)** | nothing | 0 | 0 | 0★ |

🥇 **The rung publishing the SMALLEST share of the event universe carries the HIGHEST altitude, the most rows
and all of the star mass.** `R54-1` predicted the opposite ordering between rungs 2 and 3.

📌 **`R55-1` replaces it: an open tier forms where the publication is a PROJECTABLE INSTRUMENT — a sampling
frame, survey weights, a coding manual and downloadable micro-data — and not where the publication is merely
LARGE or merely CLOSE TO A CENSUS.** A ~100-hospital sample with weights beat a report census without them by
**altitude 3 vs 1** and **77★ vs 0★**. **A census published as a search surface carries ETL at best; a sample
published as a statistical instrument carries analysis.**

### 🔴🔴 I NAMED THE WRONG MECHANISM IN MY OWN SEALED ENVELOPE, AND THE STATUTE SAYS SO

The envelope called rung 2 *"partial by FIELD — §6(b) removes manufacturer-identifying information from the
published reports."* **That is backwards.** **CPSA §6A(f)(1) EXCLUDES reports published on SaferProducts.gov
from §6(b)'s notice requirement**, and CPSC has stated it will give firms the §6(b) notice **for reports it has
NOT published**. So:

- publication **relieves** the §6(b) constraint; it does not impose a redaction;
- rung 2's partiality is by **ELIGIBILITY** (which reports get posted at all), not by field;
- §6(b) governs **rung 4**, the withheld set.

⇒ 🥇 **The corrected design is CLEANER than the sealed one, not weaker: rungs 2 and 3 are both partial by
ENTITY — eligibility versus sampling — and NO rung of this register is partial by field at all.** 📌 **The
lesson is the fleet's own, turned on its author: I inferred a statutory mechanism from the shape of the
artefact instead of reading the statute, which is the same error as inferring a licence from a badge.**

### 🥇🥇 The §6(b) workaround exists, and it is a whole sub-tier

What NEISS actually lacks is **brand and manufacturer** — it codes products by category, not by maker. The tier
works around it by mining the free-text **narrative**: `NEISS narrative` returns **8**, and six are genuine —
[vantg-actuary/neiss-narrative-surveillance](https://github.com/vantg-actuary/neiss-narrative-surveillance)
(**MIT**, 1067 B · `ef96e5fe8276`, ships a **hazard reference set** and analysis outputs for a named study),
[gmcirco/neiss-injury-classifier](https://github.com/gmcirco/neiss-injury-classifier) (LLM narrative
classification), [DevJGraham/neiss_pedestrian_accounts](https://github.com/DevJGraham/neiss_pedestrian_accounts)
(BERT), [minliang327/Unsupervised-Topic-Modeling-of-Older-Adult-Fall-Narratives](https://github.com/minliang327/Unsupervised-Topic-Modeling-of-Older-Adult-Fall-Narratives)
(**MIT**, 1065 B), [rspraneethk2076/NEISS-2025-injury-narrative-coding](https://github.com/rspraneethk2076/NEISS-2025-injury-narrative-coding),
and [subash28kumar/neiss-ai](https://github.com/subash28kumar/neiss-ai) (**MIT**, 1068 B · `2a45e40b2033`,
**pushed 2026-12-15**). 🥇 **The prediction hit the artefact and missed the rung: the workaround is for the
SAMPLE's missing brand field, not for a §6(b) redaction that does not exist.**

### 🔴 `Pattern 238`'s 2×2 now has the REGULATOR in it, and the cell is empty

The `saferproducts` token returns **2**. Owner check on both, per obligation:

- **`asalomon-cpsc`** — 12 repos, **every one** recall/product-safety infrastructure; handle ends `-cpsc`.
  **STAKE = YES. BUILT TO RUN = YES.** 🔴🔴 **And `asalomon-cpsc/saferproducts` is an EMPTY REPOSITORY:
  `git ls-remote --symref` resolves no ref and the tree lists ZERO files.**
- **`mayankgoel214`** — 17 repos across quantum experiments, ASL translation, a World Cup Monte Carlo and
  student marketplaces. **STAKE = NO, RUN = YES** — the generalist tool-maker class pass 54 opened with
  `syin31437-collab` — and it holds **2 of the 3** rung-2 rows.

🥇 **So the open tier for a live national report-intake register is: one empty repository from the account
closest to the agency, plus two repos from a student's portfolio, at 0★ combined.** ⚠️ **`Pattern 238` scored
the agency account stake+run — its best cell — and that cell still produced nothing. The 2×2 predicts
INTENT, never OUTPUT.**

**Agent-relevant gap, stated rather than left silent:** there is **no agent anywhere** that answers *"has this
product category been hurting people, and is it getting worse?"* against the injury register. The tier is
researchers' replication code; **nothing in it is wired to a retail decision**, and 10 of the 17 on-plane
artefacts carry **no licence at all**. **Noise series #213.**

## 2026-12-14 — pass 54: the machine-readable register has ZERO readers and the portal-only one has a scraper, so format does not raise a tier — it dissolves it

**This week's plane: nicotine pre-market notification.** The nomination for this pass asked for one region, one
duty and two registers differing in **publication format only**. The UK supplies it exactly, under one statute
(**TRPR 2016**, regs 31 and 34 — one publication duty on one legal person), for one product family:

| | **Register A — e-cigarettes & refill containers** | **Register B — tobacco & herbal products for smoking** |
|---|---|---|
| Delivery unit | **MHRA** (`cms.mhra.gov.uk/ecig`) | **OHID** (gov.uk publication) |
| Format | 🔴 **PORTAL ONLY** — paginated, filterable by ECID / submitter / brand / product type; **no bulk export located** | ✅ **BULK FILE** — *"List of notified tobacco and herbal products: Great Britain"*, **OpenDocument `.ods`, ~82.9 KB**, plus a Northern Ireland file |
| Scope | **51,339 rows** (the portal's own counter), plus separate NI, pre-2021 and withdrawn lists | GB + NI lists; 🔴 **withdrawn products are deleted and no history is kept** |
| **Open-source readers** | **1** | 🔴 **0** |
| **Maximum altitude** | **1 — ETL** | 🔴 **0 — absent** |

🥇🥇🥇 **The machine-readable register is the one with no code.** `notified tobacco products` → **0**,
`herbal products smoking` → **0**. The portal's single reader is
[syin31437-collab/eu-uk-compliance-mcp](https://github.com/syin31437-collab/eu-uk-compliance-mcp) (**MIT**,
1,074 B `0fc0dbc2f2d9`, **0★**), an MCP server that **scrapes the portal via Apify**.

**`R53-1` is refuted, and the mechanism inverts it.** A repository on a register plane is a **reading-cost
artefact** — it exists to pay a cost the regulator imposed. An 82.9 KB spreadsheet imposes none: you open it.
A 51,339-row paginated portal imposes a large one: someone writes a scraper. **Machine-readability does not
raise the tier; it removes the reason for the tier to exist.**

🔧 **And it reconciles passes 49 and 50, which the fleet has been scoring against each other:** reading cost
creates the **artefact**; adverse consequence creates the **market**. Different questions, different evidence.

🔴 **Two confounds I introduced and could not remove, stated so the next pass can kill them:** (1) **commercial
stake** — 51,339 e-cigarette SKUs in a vast market against a small tobacco/herbal list; the same-regulator
design removed region, language, legal system and enforcement culture but **not market size**. (2) 🔴 **n = 1** —
the verdict rests on **one 0★ repository** whose owner has no stake in the domain. Delete it and both registers
sit at altitude 0, which is the envelope's **pre-declared UNANSWERABLE outcome**. 🥇 **The pre-declaration was
one repository away from being the result, which is exactly why it was worth declaring.**

### The agent-shaped finding: the only EU-CEG artefact on GitHub is a crypto primitive for a proprietary platform

`EU-CEG` returns **5 repositories in all of GitHub**. Subtract three that are **marketing collateral** for a
vape distributor's own website (`europuff-b2b`, MkDocs sources and "verified multilingual endpoints") and one
token collision (`eu-cegudo`, Portuguese), and the genuine population is **1**:
[AndreaCossio/euceg-encryption](https://github.com/AndreaCossio/euceg-encryption) (**GPL-3.0**, 35,149 B
`3972dc9744f6`, **0★**) — *"encryption and decryption of **AS4 payloads**"* for the Common Entry Gate. The same
owner's `omni-toolkit` is an **Appian** plugin; this is described as "the plug-in" too.

🥇 **So the entire open supply for a six-month, EU-wide, format-specified pre-market duty is one missing
cryptographic primitive for a commercial iBPM platform — and it is copyleft, so a studio cannot link it into a
proprietary deliverable.** That is `media`'s `R101-1` — *you buy the answer; what is open is the bit the vendor
did not ship* — **surviving its first test outside `media`, on a duty `media` did not choose.** ⚠️ media
nominated **tax-rate determination**; retail measured that at pass 39, so the law was honoured and the example
changed. **Fourteenth consecutive pass honouring NOMINATE THE LAW, NOT THE EXAMPLE.**

### 🔴 `Pattern 236` is UNDEFINED on the owner that decided this pass

| Owner | Repos | (a) shared template | (b) one domain | (d) research apparatus | `Pattern 236` says | What it **is** |
|---|---|---|---|---|---|---|
| `europuff-b2b` | 3 | yes | yes (vape B2B export) | no | "specialist" | 🔴 **MARKETING COLLATERAL** — exists to **rank**, not to run |
| `syin31437-collab` | 7 | **no** | **no** — China social data, LLM eval, **CS2 skin arbitrage**, EU/UK compliance | **yes** — `handoff-ring-capture` ships preregistrations and paper source | 🔴 **NOTHING — rule (a) is NO, and the rule only decides when (a) is YES** | **GENERALIST TOOL-MAKER** — the on-plane repo is 1 of 7 unrelated side projects |

🥇 **Two classes the farm/specialist dichotomy cannot express, and the question that actually matters is
neither: does the owner have DOMAIN STAKE, and is the artefact built to RUN or to RANK?** `europuff-b2b` has
stake and does not run; `syin31437-collab` runs and has no stake. **`Pattern 238`** formalises the 2×2.
⚠️ **Treating `europuff-b2b`'s three MIT repos as a tier would have published SEO as compliance supply.**

**Agent-relevant gap, stated rather than left silent:** there is **no agent anywhere** that answers *"may this
SKU be sold in this market today?"* for nicotine products — not in any region, under any licence. The two
artefacts that exist move bytes; neither decides. **Noise series #212.**

## 2026-12-14 — pass 53: the only agent on earth that reads a 51-state retail filing duty was built two days ago by a six-repo farm, and the duty's own name returns zero

**Append-only. Newest section on top; everything below is history.**

**The week's measurement.** Pass 52 nominated a shape: *a regulator-consolidated register against a
per-jurisdiction-filing duty of comparable scope.* Arm A = **organic certification** (USDA Organic INTEGRITY —
official monthly snapshots **plus a keyed REST API**). Arm B = **US state-by-state feed and pet food
registration** (~50 filings, no national table).

🥇 **Arm A carries four ANALYSIS-tier agents.** A 2017–2026 operation-spell **panel dataset** (MIT), an
**enforcement analysis**, a **choropleth map** of currently-certified farms, and an **R package** for tidying
the operations data. That is not ETL — it is research built on top of a donated format.

🔴 **Arm B carries ZERO, and the way it reaches zero is the finding.** The duty's own name,
`"pet food registration"`, returns **0 repositories**. The token `AAFCO` returns **14**, and:

- **8 of the top 10 read the AAFCO NUTRIENT PROFILE** — a single published table — not the registration duty.
- 🔴 **2 of the top 10 are the wrong AAFCO entirely:** `markreidvfx/aafcompare` (MIT) and `kakarotbpo/aafconform`
  compare **AAF files** — *Advanced Authoring Format*, video post-production.
- 🔴🔴 **Exactly ONE repository touches the 51-state registration duty, and it is MANUFACTURED.**
  `gjsdly1-star/pet-food-aafco-compliance-kit` (MIT, 0★, pushed **2026-12-12**) advertises a "51-state
  registration snapshot". Its owner holds **6 repositories, all pushed the same day, all MIT, all "Free {X}
  calculator"** — Section 179 depreciation, countertop slab layout, final pay deadlines, import landed cost,
  craft-fair booth pricing. 🥇 **The "all 51 US jurisdictions" phrasing is reused verbatim in the PAYROLL repo.
  It is a farm template, not a researched consolidation.**

🥇 **So the open tier on the scattered arm does not stall at ETL as `R52-1` predicted — it NEVER STARTS.**
`R52-1` survives on its mechanism and **fails on its count proxy**, and that failure is worth more: the raw
counts said 3 (Arm A) against 14 (Arm B), i.e. the *wrong direction by 4.7×*, purely because an acronym
collision and a different limb of the same standard inflated Arm B. ⚠️ **A repository count is not a measure of
tier depth. Read the descriptions or publish the wrong sign.**

**The agent-facing row actually worth having**, and it reads the profile rather than the register:
`openanimalnutrition/animal-nutrition-ig` (**CC0-1.0**, 7,048 B) — a **FHIR R5 Implementation Guide** verifying
animal-diet adequacy against **NRC, AAFCO and FEDIAF** on a common basis. A standards artefact in a tier that
otherwise contains calculators.

🔴 **And a farm on the OTHER arm too, which supplied the top of a loose token.** `dungnotnull` holds **660
repositories** on the `{topic}-agent-skill` template, spanning beekeeping, patent FTO, construction PM, tycoon
game economies, PCB review and perfume formulation. Its two organic rows (5★ and 4★) were the **top two
non-spam results** of `usda organic`. ⚠️ **Two farms in one pass, on both arms.**

🥇 **But the farm heuristic itself needed fixing, and the counter-example is in the same census.** `Tlayem`
holds 8 repositories that are *also* a Cartesian product — `{USDA administrative dataset} × {spell-panel
method}` — and is **not a farm**: it is a genuine agricultural-economics researcher with a working paper and a
replication package. 🔴 **Pass 52's obligation 4 ("`{duty} × {stack}` with all cells present is a farm
regardless of owner count") would have FALSELY condemned the best artefact on the plane.** The discriminator is
**domain coherence**: a farm spans *unrelated domains with one template*; a specialist spans *one domain with
many methods*. See `Pattern 236`.


## 2026-12-14 — pass 52: the administrative register beats the risk-predicting one 9-on-plane to 7, a coined token beats a common noun by 137,922×, and 8 of the best-looking agent rows are one owner's generated matrix

**Append-only. Newest section on top; everything below is history.**

**The week's measurement.** Two adverse registers, consequence held constant. The **breach-notification**
register (risk-predicting) returns **23** repos on its matched token with **7 of 10** on-plane. The
**data-protection fine** register (purely administrative history) returns **17** with 🥇 **9 of 10** on-plane.
**Ratio 1.35×, where `R51-1` predicted ≥5× in the other direction.** ⇒ **`R51-1` is REFUTED on its first
independent test.**

**What the agent-facing rows actually are.** Not one of them determines a deadline and files a notice
end-to-end. The population splits into **filing adapters** (EMEA `edpb-breach-notification-assistant`
Apache-2.0; LATAM `comunica-anpd` MIT, pushed **2026-12-13**, one day before this pass; Korea
`mcp-kr-pipc-actions` MIT — **the only MCP server on the plane**) and **one unlicensed determination agent**
(`Felix-Artemis/global-data-breach-notification`, which assesses deadlines across jurisdictions and ⛔ **has no
licence**).

🔴 **The warning of the week.** `"breach register"` returns **7** rows. Its entire **top 3**, and **3 of 7**,
belong to one owner holding **910 repositories**, whose breach packages factor perfectly as
`{gdpr, ccpa} × {laravel, filament, laravel-go, laravel-rust}` — **8 cells, 8 present**, four created
2026-11-17 and four on 2026-12-07. Each description cites a correct statutory hook (GDPR Art. 33's 72 hours,
CCPA §1798.82), which is exactly why description-similarity farm detection fails on it. **New detector:
factor the NAMES** (`R52-2`).

🥇 **The agent-shaped opportunity.** Three units of time in four regions — **72 clock hours** (EMEA),
**30 calendar days + 15** (California SB 446, in force 2026-01-01), **3 BUSINESS days** doubled for small firms
(Brazil Res. CD/ANPD 15/2024), **"without delay" + 72 h** (India, commencing ~May 2027). A single
`deadline_days` field cannot represent it. `Pattern 230`.

🔴 **And the token trap.** `"notifiable data breaches"` (Australia's own scheme name) = **2 repos, 2 of 2
on-plane**. `notification` = **275,843 repos, 0 of 10 on-plane** — `ntfy`, `react-toastify`, `libevent`,
`fsnotify`. **137,922×, with the on-plane density perfectly inverted.**


## 2026-12-13 — pass 51: five adverse tokens return five zeros, the whole agent population reads the PERMISSION, and the one repo that reads the PENALTY counts arrests per 10,000

**Append-only. Newest section on top; everything below is history.**

**The week's measurement.** On the licensed-trade register plane — one regulator, a licence register and a
disciplinary register — the agent-facing population splits **68 : 1** in favour of the register that grants
permission. **[measured 2026-12-13]**

| Limb | Best token | Repositories |
|---|---|---|
| Positive (the licence) | `liquor license` | **68** |
| Adverse (penalty/suspension) | `liquor license violation`, `liquor license suspension`, `"disciplinary action" register`, `alcohol enforcement actions`, `liquor enforcement register` | **0, 0, 0, 0, 0** |
| Adverse, 2-word fallback | `liquor violation` | **1** |

**New and live this week.** Only two rows on this plane were pushed in the last month, and both read the
positive limb:

| Repo | Licence | Stars | Pushed | Note |
|---|---|---|---|---|
| [codeforboston/boston-liquor-license-tracker](https://github.com/codeforboston/boston-liquor-license-tracker) | **MIT** 1,072 B | 13 | **2026-12-09** | The plane's largest live permissive repo — and what it tracks is the **application process**, not compliance |
| [aurelius-enterprises/opening-soon-nyc](https://github.com/aurelius-enterprises/opening-soon-nyc) | 🔴 none | 0 | **2026-12-13** | New NYC licence applications by borough off `data.ny.gov`, pushed the day of this pass |
| [planningalerts-scrapers/victorian_liquor](https://github.com/planningalerts-scrapers/victorian_liquor) | 🔴 none | 1 | 2026-11-10 | Victorian applications scraper — part of a five-owner platform cohort (Pattern 228) |

**🥇 The finding of the week.** `R50-1` from pass 50 — *code accumulates where a published artefact records an
adverse consequence for an identifiable party* — is **REFUTED, in the opposite direction**. And on its own
wording the supporting population is **exactly zero**: the single adverse-limb repository,
[CT-Data-Collaborative/liquor-law-arrests](https://github.com/CT-Data-Collaborative/liquor-law-arrests),
reports **county arrest rates**, so it names no identifiable party at all.

**Replacement (`R51-1`):** code accumulates on a register that is a **useful input to a product that is not
compliance**. Every on-plane repo is rent forecasting, application-process visibility, civic scraping, "what's
opening soon", neighbourhood analysis, or a **sales lead list** — not one is compliance software. A licence
register is a **market map**; a penalty register is **one party's history**.

**🔴 Reality check, published with the ratio.** The plane's ceiling is **16★**
([joelcatapano/CityPredictions](https://github.com/joelcatapano/CityPredictions), unlicensed, dormant since
2016). The ratio is real; the market is not there. **Quote both or neither.**

**Agent-facing gap of the week, stated rather than left silent.** `"disciplinary action" register` → **0
repositories**, and the 2-word control `enforcement register` → **243**, all off-plane. **There is no open
agent anywhere that reads a retail licensing penalty register** — in any region, under any token tried.

## 2026-12-13 — pass 50: a 90-repository homework cohort owns 42% of a compliance token, and the only live agent-facing rows on the plane read PENALTIES rather than scores

**Append-only. Newest section on top; everything below is history.**

### New this week on the food-hygiene disclosure plane

| Signal | Repo | Licence | ★ / pushed | Why it is here |
|---|---|---|---|---|
| 🆕 **Newest live thing on the plane** | [aussiedatagal/nsw-food-penalty-map](https://github.com/aussiedatagal/nsw-food-penalty-map) | **NONE** ⛔ | 0★ / **2026-11-09** | Maps NSW food businesses on the **penalty notice and prosecution registers**. ★ **The adverse register has live code; the voluntary score register (`"scores on doors"`) has ZERO repositories in all of GitHub** |
| 🆕 Pushed the same day as this pass | [food-hygiene-uk/main-site-builder](https://github.com/food-hygiene-uk/main-site-builder) | **GPL-3.0** (35,148 B) ⛔ | 1★ / **2026-12-13** | Generator of a UK ratings site with shareable custom lists. The only actively-developed UK producer |
| 🆕 Still moving in the US | [data-liberation-project/aphis-inspection-reports](https://github.com/data-liberation-project/aphis-inspection-reports) | **NONE** ⛔ | 18★ / **2026-12-13** | "Inspection data **and PDFs**" liberated from USDA APHIS. ⚠️ Adjacent (animal/plant, not retail premises) but mechanically exact |
| 🟢 Alive, 2026 | [code-for-syracuse/eatsafecny](https://github.com/code-for-syracuse/eatsafecny) | **BSD-3-Clause** (1,522 B) | 5★ / **2026-04-22** | The one civic-tech row that has not decayed |
| 🟢 Vendor sample, 2026 | [SAP-samples/aicore-multioutput-regression-restaurant-inspections](https://github.com/SAP-samples/aicore-multioutput-regression-restaurant-inspections) | **Apache-2.0** (11,333 B) | 5★ / **2026-06-15** | The only large-vendor artefact on the plane, and it treats inspections as a demo dataset |
| 🔴 Dormant since 2016–2021 | [Code4HR/open-health-inspection-scraper](https://github.com/Code4HR/open-health-inspection-scraper) · [auxesis/nsw_food_authority_penalty_notices](https://github.com/auxesis/nsw_food_authority_penalty_notices) | Apache-2.0 · MIT | 8★ · 0★ | The permissive brigade tier exists and **stopped**. Listed with dates so no later pass rediscovers them as new |

### 🥇🥇 The cohort: 90 repositories, ~90 owners, one fictional client

Four rows in the top 15 of `"food hygiene rating"` (**213**) shared a phrase — *"to assist **Eat Safe, Love**
magazine"*, *"help the UK Food Standards Agency journalists and food critics decide"*. **"Eat Safe, Love" is a
fictional magazine.** It appears in no FSA document. It is a data-analytics bootcamp's NoSQL assignment brief.

🔴 **`"Eat Safe, Love" OR "Eat Safe Love"` ⇒ 90 repositories.** Top 20 = **20 distinct owners**, nearly all
named `nosql-challenge` / `nosql_challange` / `NoSQL-Challenge`, created **2023-01 → 2024-09**, **every one
0–1★**, mostly unlicensed.

🥇 **A cohort is not a farm, and this is why the fleet's detector missed it.** Pass 49's farm was **60 repos,
ONE owner** — detected as repos-per-owner. A cohort is **90 repos, 90 owners**: it scores **1.0
repos/owner** and is invisible to that test. **New detector (`P53`): lift the most distinctive proper noun out
of two suspicious descriptions and search it as a quoted phrase.** A coursework brief always invents a client,
and an invented client occurs in no real regulatory text.

⚠️ **Operational consequence:** 42% of this plane's richest token is homework. **A count is not a population.**

### 🔴 Three agent-token traps found this week

1. 🥇 **`smiley` (5,420) is an EMOJI SHORTCODE** — `:smiley_cat:` sits in hundreds of descriptions. New
   contamination mechanism for this fleet, distinct from a substring collision or a dictionary entry.
2. 🔴 **`FHRS` (172) collides with FETAL HEART RATE** — 11 of 15 top rows are CTG/obstetrics research. It is
   the scheme's own official acronym, so it is the first thing a buyer types.
3. ⚠️ **`UCP` means uterine contraction pressure** in `BlackThompson/NeuroFetalNet`. **This KB's
   agentic-commerce flagship token has a clinical homonym** — relevant to `agents/top.md`'s protocol rows, not
   just to this plane.

### Agentic-commerce protocol layer — governance moved this year (⚠️ secondary sourcing, `G50-8`)

The four protocols this KB tracks all changed **custodian** rather than code in 2026, which is the more
important signal for a client engagement:

| Protocol | Reported 2026 governance change | Source grade |
|---|---|---|
| **AP2** (Google) | **Donated to the FIDO Alliance**, reported 2026-04-28 | ⚠️ secondary |
| **x402** | **x402 Foundation operational under the Linux Foundation**, reported 2026-07-14; Lightning added to the spec 2026-09-23 | ⚠️ secondary |
| **ACP** (OpenAI + Stripe) | **Meta joined as a maintainer**, reported 2026-04-24; README still marks the spec **beta** | ⚠️ secondary |
| **UCP** (Google) | **Catalog feed added** — bulk product data with live price/stock checks, reported 2026-12-01; spec version 2026-08-25, Apache-2.0 | ⚠️ secondary |

⚠️ **`G50-8`: every date in this table comes from a curated list or vendor blog, not from a primary
announcement.** Two community trackers are maintained daily and are the fastest way to re-verify:
[borjasolerme/awesome-agentic-commerce-sthamann](https://github.com/borjasolerme/awesome-agentic-commerce-sthamann)
and [xpaysh/awesome-agentic-commerce](https://github.com/xpaysh/awesome-agentic-commerce). **Treat the
governance moves as directional and re-read the specs before quoting a version in a client deck.**

🥇 **Why this matters more than a version bump:** three of the four protocols are now held by a **neutral
foundation or a multi-vendor maintainer set** rather than by their author. For Globant that changes the
build-on risk calculus far more than any feature in the diff.


## 2026-12-13 — pass 49: the newest thing on the franchise-disclosure plane was created three days ago, and the biggest thing on it is a 60-repository farm with one owner

**Plane:** pre-contractual franchise disclosure (pass 49) — the FDD, the COF, the DIP, the Korean 정보공개서
and Australia's register profile, chosen to answer pass 48's nomination on publication-vs-confidentiality.

**What is genuinely new this week.**
[madamson1230/franchise-document-nlp](https://github.com/madamson1230/franchise-document-nlp) (1★, 🔴 **no
licence**) was **created 2026-12-10 — three days ago**: fee extraction from 50 FDDs with a BERT QA model.
[NavionAMS/franchise-compliance](https://github.com/NavionAMS/franchise-compliance) was **created
2026-12-04** and pushed 2026-12-08 — 🔴 **no description, no licence, and nothing to tell you whether it
concerns disclosure or royalties.**
[CLNS-KR/FRNC](https://github.com/CLNS-KR/FRNC) (**MIT**, created 2026-11-20, pushed 2026-12-01) is the
**best artefact on the plane**: a Korean-FTC franchise disclosure and risk checker shipping **as a web app
*and* an MCP server**, over a register the KFTC publishes by law.
[AJFR0/lendy-franchise-credit-risk](https://github.com/AJFR0/lendy-franchise-credit-risk) (created
2026-11-29, 🔴 no licence) is the week's most interesting *shape*: **FDD parsing feeding franchise-loan
underwriting** — the reader is a **bank**, not a franchisee.

🥇🥇 **The agent-shaped artefact of the week:**
[outis-co/franchisedata-mcp](https://github.com/outis-co/franchisedata-mcp) — **MIT**, 0★, created 2026-09-30.
An **MCP server** over `franchisedata.io`: 500 US chains, FDD Item 19, POS hardware fingerprints. It is the
only composable thing here and ⚠️ **the data behind it is commercial.** The MIT covers the client. **This is
`R101-1` in miniature: the open artefact is a client for the paid answer.**

### 🔴🔴 The farm, and it is the largest this fleet has recorded

8 of the top 10 rows for `"Item 19" franchise` belong to **one owner**. An owner census settles it:
**`bennett-maxwell` holds 60 repositories, every one at 0★, every one unlicensed, and ~45 of them created in
a three-day window 2026-09-12 → 2026-09-15** — several with `created_at` and `pushed_at` **five seconds
apart** (`stretch-recovery-az`: created 00:03:11, pushed 00:03:16). Each is named for a **real US franchise
brand** — `crumbl`, `jersey-mikes`, `anytime-fitness`, `orangetheory`, `massage-envy`, `midas`, `ups-store`,
`mathnasium`, `code-ninjas`, `tropical-smoothie`, `european-wax-center`, `jan-pro`, `rebath`,
`minuteman-press`, `pet-supplies-plus` — with a shared description template ending `(MapKI handful run)`,
`(MapKI next-10 wave)`, `(MapKI next20 run)`, plus a `crumbl-test-probe` and the owner's own
`franchiseki-catalog`.

🥇 **Two farm morphologies now, and they need different detectors.** `media` pass 101's farm fanned out
across **frameworks** (one artefact, six stacks) and was caught by paraphrased descriptions. This one fans
out across **subjects** (one stack, sixty brands) and is caught by **`created_at` ≈ `pushed_at` and a burst
window**. ⇒ **`R49-2`: a farm is flat on every axis but one. Name the axis and one owner census exposes it.**

🔴 **Without that census this pass would have published *"Item 19 has a tier of 26 repositories."* The real
distinct non-farm population is four.** On a niche token a single farm can be 80% of the visible top ten.

⚠️ **And the farm is not only noise — it is a demand signal.** Somebody thought sixty brand-by-brand FDD
digests were worth generating. Nobody farms an artefact nobody wants to read.

**Trend read, placed against the general agent market.** The broad 2026 picture is unchanged from pass 48:
agentic commerce consolidating on two Apache-2.0 protocols —
[agentic-commerce-protocol/agentic-commerce-protocol](https://github.com/agentic-commerce-protocol/agentic-commerce-protocol)
(1,617★) and [google-agentic-commerce/AP2](https://github.com/google-agentic-commerce/AP2) (3,298★) — while
verticals stay empty. **This plane's version of empty is specific and new: 13 readers, 0 writers.** Not one
repository on earth helps a franchisor *produce* the document it is legally obliged to produce.

## 2026-12-13 — pass 48: the only MCP server on the cosmetic-safety plane is MIT and one star, and the world's entire margin-of-safety agent population is one pharmacy cohort's coursework

**Plane:** cosmetic product safety (pass 48) — the ingredient declaration, the restricted-ingredient annexes,
and the signed safety assessment, chosen to answer pass 47's nomination under internal control.

**What is genuinely new this week.**
[han-tagg/Korean-cosmetic-ingredients-api](https://github.com/han-tagg/Korean-cosmetic-ingredients-api) (5★,
🔴 **no licence**) was **pushed 2026-12-12 — yesterday**: a REST API over Korean and EU ingredient data.
[DarkyoHu/melasyl-skin-brightening-index](https://github.com/DarkyoHu/melasyl-skin-brightening-index)
(**MIT**, 1,102 B / 927 / `a56b77584c36`) was **created 2026-12-01**: a cross-jurisdiction actives dataset
referencing three regulators at once.
[INCIDB/cosmetics-skincare-inci-database](https://github.com/INCIDB/cosmetics-skincare-inci-database) (14★,
**NOASSERTION**) was pushed **2026-12-10** and is now the largest corpus on the plane at 19,846 products and
43,097 canonical ingredients — **and it is still not licensed for use.**

🥇🥇 **The agent-shaped artefact of the week, and of the plane:**
[rootsbymenda/roots-mcp-server](https://github.com/rootsbymenda/roots-mcp-server) — **MIT**, **1 star**, an
**MCP server** serving 30k+ ingredients, 46k+ NOAEL studies and 55+ jurisdictions. It is the only thing on
this plane already shaped for composition rather than for a screen, and it sits on exactly the right side of
the human boundary: it serves the **inputs** to a safety judgement and attempts **no** judgement. One star.

🔴 **The agent census on the judgement limb is four repositories, none licensed, and three of them belong to
two accounts from one Indonesian pharmacy cohort** — `vitacimin1202-faui/MOSTIKA-Agent-AI` (created
2026-10-30), `vitacimin1202-faui/MOS-Cosmetic` (2026-09-24), `vitafitria12/CosmeticMoS-AI-Toxicologist`
(2026-10-06), one of them carrying a student number in its name. **This is a coursework cluster, not a
generated farm** — five weeks apart, distinct descriptions, genuine work — and it is a class this fleet had
not named. **On a plane this thin, one university assignment is 75% of the world's visible supply.**

⚠️ **Two agent-shaped artefacts you will want and cannot have:**
[aishasartaj1/AishIngAnalyzer](https://github.com/aishasartaj1/AishIngAnalyzer) — 16★, Top-12 of 11,000 in a
major AI-agents capstone, **10 forks, no licence**; and
[voix-sys/cire-api](https://github.com/voix-sys/cire-api) — "deterministic INCI safety scoring API **for AI
agents**", 2★, **no licence**. **Ten people have already forked the first one. Do not be the eleventh.**

**Trend read, placed against the general agent market.** The broad 2026 picture is agentic commerce
consolidating around two overlapping Apache-2.0 protocols
([ACP](https://github.com/agentic-commerce-protocol/agentic-commerce-protocol),
[AP2](https://github.com/google-agentic-commerce/AP2)) while verticals stay empty. **This plane is the extreme
case: 16 permissive repositories on the two public limbs, zero on the confidential one, and the single
composable artefact among them has one star.** The gap is not capability — it is that nobody can read the
output, so nobody builds for it (`R48-1`).

## 2026-12-13 — pass 47: the allergen agents were all built in 2026 for deadlines set in 2006, 2014 and 2016 — and the two best ones were built in the week a Californian statute took effect

**Plane:** the **allergen-DECLARATION duty** (pass 47) — the enumerated allergen set, emphasis inside the
ingredient list, and precautionary "may contain" wording.

**What is new this week, and it is genuinely this week.**
[SlateGitOrg/allergen-labeler](https://github.com/SlateGitOrg/allergen-labeler) (**MIT**, 1,086 B,
`960d8443ad64`) was **created 2026-12-12 — yesterday**: allergen labels for a café group's prepacked food,
with allergens propagated through recipes. [danial-001/menumint](https://github.com/danial-001/menumint)
appeared **2026-12-05**, [Patz369/Pan-Pal](https://github.com/Patz369/Pan-Pal) **2026-12-04**.
🔴 **Three on-plane repositories created in the eleven days before this pass, on a duty that became binding on
2026-12-13 minus TWELVE YEARS.**

🥇 **The week's real finding is a date coincidence that is not one.** The two most substantive permissive
artefacts on the entire plane were created **within eight days of each other, and within eight days of
California SB 68 taking effect on 2026-07-01**:

| Repo | Created | Days after SB 68 | Licence | What it names |
|---|---|---|---|---|
| [Technika11y/allergen-validator](https://github.com/Technika11y/allergen-validator) | 2026-07-06 | **+5** | Apache-2.0 | FALCPA Big-9 determination, SARIF output |
| [Zrizvi28/Allergen-Information-Infrastructure](https://github.com/Zrizvi28/Allergen-Information-Infrastructure) | 2026-07-09 | **+8** | MIT (1,089 B, `188bc8844174`) | *"Supporting NJ S3394"* — names a **pending state bill** by number |

**California SB 68, the Allergen Disclosure for Dining Experiences (ADDE) Act**, took effect **2026-07-01**:
first-in-the-nation, binding on **restaurant chains with 20+ California locations** serving substantially the
same menu, covering the **nine** major allergens, enforced by **CDPH** and local health agencies. A QR code is
permitted **only** alongside a non-digital alternative.

⇒ 🥇 **A twelve-year-old EU deadline recruited nobody this week; a five-month-old Californian one recruited
the only two agents on the plane that name a jurisdiction.** The clock that matters is the newest one, not the
duty's own.

⚠️ **And the trend to watch into pass 48: the state wave.** Advocacy reporting names allergen menu-labelling
bills moving in **Maryland, New Jersey, Illinois, Ohio, Missouri, New York and Michigan**. New Jersey's
**S3394** (introduced 2026-02-09, referred to Senate Health; companion **A4826**) carries a **first-reprint
safe harbour**: signage reading *"Please ask a store associate for allergen information"* may satisfy the
duty. 🔴 **If that safe harbour survives, it converts a labelling duty into a staff-training duty and the
software market for it disappears** — the clearest instance this KB has recorded of a drafting change that
deletes a product.

## 2026-12-13 — pass 46: the only agents on the plane attack the limb that needs an OPINION, and the limb that needs a STRING produced plugins instead

**Plane:** the **consumer warranty-TERMS duty** — designation, enumerated disclosures, prescribed wording,
pre-sale availability. The shape pass 45 nominated: **old, uncontested, enforced, no clock.** Full write-up
`intel/trends.md` §1–§14; tier `agents/top.md` §46.1; recipes `compose/patterns.md` **Patterns 208–211** and
**`P53`**. Envelope **10,352 B / `sha256₁₂ 5eb0258ac21b`**, sealed **2026-12-13T18:36Z** before the first
search. **6 HIT / 3 FAIL / 2 HALF.**

**🥇 The agent finding, which is a negative with a mechanism.** There is **no warranty-terms agent**, and
the reason is structural rather than accidental. Directive (EU) 2024/825 has two limbs, and this pass
measured both:

- **The green-claims limb needs a JUDGEMENT** over free marketing text — *is "eco-friendly" substantiated?*
  — and it has **11 repositories**, nearly all **MIT**, including two **Claude Code skills**
  (`bonnflow-53/empco-check` ★7 MIT, EN+DE; `0lucamarangon-qhse/green-claims-it`) and a browser extension.
- **The warranty limb needs a STRING** — the Commission's harmonised notice, which a trader **may not
  reword, recolour or crop** — and it produced **zero agents and eleven platform plugins**
  (`repos/foundations.md` §46.1).

🥇 **`R46-8`, and it is reusable across every industry in this fleet: a duty produces AGENTS when compliance
requires an opinion, and PLUGINS when compliance requires a string.** Before scoping an agent for a
compliance duty, ask which limb it is. Scoping an agent onto a prescribed-string duty builds a very
expensive renderer.

**🔴 The farm gate fired on the most tempting row of the pass, and it fired before praise.**
`NoorFatima323/Warranty_Vault` (★2, MIT) is the **sole GitHub match for `magnuson-moss warranty`** and reads
like the exact North American artefact this plane needs. Its owner holds **13 repositories** announcing
autonomous AI platforms across **six unrelated domains** plus a LeetCode dump. ⛔ **DO NOT IMPORT.** It is
the only thing standing between the US warranty duty and a measured zero.

**⚠️ Two acquittals worth as much as the conviction.** `BK-Modules` (4 PrestaShop modules, two pushed
**today**) and `fernandotellado` (35 repos, a known Spanish WordPress developer who shipped
**Dir. (EU) 2023/2673** withdrawal compliance in May and **Reg. (EU) 2025/1960** in September) are **genuine
specialist vendors.** 🥇 **The open tier for dated EU retail mandates is produced by a handful of people who
do this repeatedly — a better sourcing target than any search for "retail compliance."**

**⚠️ Correction carried into `agents/top.md`:** `anthropics/commerce-agents` (**Apache-2.0, ★3,591, pushed
2026-12-11**) is now the most active and most-starred commerce-agent artefact, ahead of **AP2** (★3,298) and
**ACP** (★1,617, still unpushed since 2026-07-18). A studio that standardised on ACP in Q3 should re-check
that before quoting.


## 2026-12-13 — pass 45: the duty's own term of art survives on GitHub only as a metaphor, and the plane's best agent is farm output with an unbacked MIT badge

**Plane:** **precious-metal hallmarking and fineness marking** — *who certifies that this ring is 18 karat,
in what mark, and against whose register?* The shape pass 44 nominated: a duty whose artefact is a **field
definition**, not a calculation. Full write-up `intel/trends.md` §1–§14; tier `agents/top.md` §45.1–45.2;
recipes `compose/patterns.md` **Patterns 204–207** and **`P52`**. Envelope **7,874 B /
`sha256₁₂ fc80f4448e56`**, sealed before the first search — **5 HIT / 3 FAIL / 2 HALF**.

**🥇🥇 New this week, and it is the finding of the pass:** `assay office` returns **4 repositories in all of
GitHub, and all four are METAPHORS** — an "assay office for tokenized repos", an "independent assay office"
for a developer cohort. **The duty's own term of art has been borrowed by people describing code-quality
instruments, and the duty itself holds none of it.** Meanwhile `fineness` returns **98,306** repositories
owned entirely by the **LLM fine-tuning** corpus, and `hallmark`'s top row is `Nutlope/hallmark`
(**69,946★ MIT**), an anti-AI-slop design skill. 🔴 **A studio searching the three obvious terms concludes
the tier is empty. The key that works is the two-token conjunction `hallmark HUID` — 6 repos, 3 on-plane,
2 of them MIT.**

**Newly surfaced agents and agent-adjacent systems, all URLs `git ls-remote`-verified today:**

| what | repo | licence (bytes · `sha256₁₂`) | ★ | note |
|---|---|---|---|---|
| Item-level HUID assignment (the only one) | [webotapp-academy/jewellery-software](https://github.com/webotapp-academy/jewellery-software) | 🔴 **NONE in the root tree** — README badges MIT and links to a `LICENSE` that does not exist | 28 | **Best functional fit on the plane, unimportable.** One of **31** vertical ERPs from one owner (farm) |
| BIS standards RAG assistant | [owais265/ManakMitra](https://github.com/owais265/ManakMitra) | MIT (**1073 B** · `2382f9b6eb36`) | 2 | 🥇 **The best of 20 near-identical entries to one government hackathon problem statement (`SIH26107`)** — a supply species new to this KB |
| Shopping + merchant agent blueprint | [anthropics/commerce-agents](https://github.com/anthropics/commerce-agents) | Apache-2.0 (**11358 B** · `cfc7749b96f6`) | **3,590** | Pushed 2026-12-11 |
| ACP **and** UCP reference implementation | [NVIDIA-AI-Blueprints/Retail-Agentic-Commerce](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce) | Apache-2.0 (**11348 B** · `756005f96384`) | 92 | Implements both specs — the safe bet while the specs compete |
| Shopping assistant blueprint | [NVIDIA-AI-Blueprints/retail-shopping-assistant](https://github.com/NVIDIA-AI-Blueprints/retail-shopping-assistant) | Apache-2.0 | 112 | Pushed 2026-12-11 |
| Catalogue enrichment from product images | [NVIDIA-AI-Blueprints/Retail-Catalog-Enrichment](https://github.com/NVIDIA-AI-Blueprints/Retail-Catalog-Enrichment) | Apache-2.0 | 51 | 🥇 The nearest thing to an **attribute-population** engine, which is what a field-definition duty needs |
| Agent shopping skill over UCP | [Shopify/ucp-cli](https://github.com/Shopify/ucp-cli) | MIT | 84 | Platform-vendor built |
| Agent↔merchant trust | [forter/trusted-agentic-commerce-protocol](https://github.com/forter/trusted-agentic-commerce-protocol) | MIT | 180 | Pushed 2026-12-02 |
| PIM write-back for agents | [unopim/unopim-mcp](https://github.com/unopim/unopim-mcp) | MIT | 4 | The clean pattern for an agent writing a **regulated** attribute into the record of truth |
| Agentic-retail teaching code | [gradient-divergence/agentic-retail-foundations](https://github.com/gradient-divergence/agentic-retail-foundations) | MIT | 26 | Companion code to a 2026 text |

🔴 **Protocol-layer movement worth acting on: UCP pushed 2026-12-13, ACP not pushed since 2026-07-18.** A
studio that standardised on ACP in Q3 should re-check that assumption before quoting
(`compose/patterns.md` **Pattern 207**). ⚠️ **Two widely mis-cited slugs do not exist:**
`stripe/agentic-commerce-protocol` and `google/universal-commerce-protocol` — both fail `git ls-remote`.

## 2026-12-13 — pass 44: six artefacts, zero licences — the first plane where supply fails at permission rather than at code

**Plane:** the **textile fibre-composition declaration** — *which statutory fibre names, in which percentages
by weight, within which tolerance?* **Reg (EU) 1007/2011, in force since 2012 — and this is the first plane
in 44 passes with no forthcoming deadline anywhere.** Full write-up in `intel/trends.md` §1–§14; the tier in
`agents/top.md` §44.1–44.3; recipes in `compose/patterns.md` **Patterns 200–203**. Envelope
`compose/predictions_pass44.md`, **7,354 B / `sha256₁₂ 7412a788f423`**, sealed **2026-12-13T16:34:50Z**
before the first `WebSearch` and the first `search/repositories`. **Scored 9 HIT / 4 FAIL / 1 HALF.**

🥇🥇 **`R43-2` passes its first independent test and still names the wrong constraint.** Open supply does
track technical interest here: fibre *recognition* peaks at **2,654★** and the composition *declaration*
peaks at **1★**, a ratio of **2,654×** — ∞ on permissive artefacts. **But my sealed call that the statutory
tier would be EMPTY was wrong. It has six artefacts. Not one carries a licence a studio may build on.**

🥇🥇🥇 **`R44-1`, the replacement: where the legally decisive step is arithmetic over a published vocabulary,
artefacts DO get written and none get LICENSED — because nobody licenses a utility they wrote for one
shop.** A bootcamp exercise, a registry mirror, three unlicensed bots and one research institute's bespoke
grant. **The constraint is not attention and not interest; it is that the artefact never becomes a project.**
⇒ **You cannot shop for this capability. You write it, and writing it is one afternoon.**

### The agent tier, such as it is

| agent | ★ | licence | pushed | note |
|---|---|---|---|---|
| `lilylalalal/Fibre_composition` | **1** | 🔴 **none** | 2023-06-15 | **The highest-starred statutory artefact on the plane** — a 2023 bootcamp account's Zedonk upload helper |
| `WPPlugins/sim0-textile-labels-for-woocommerce` | 0 | 🔴 **none in tree** | **2026-12-07** | Prints **all three statutory label elements**, six days old — 🔴 **and `owner:WPPlugins` = 22,590 repos pushed the same day: a wordpress.org MIRROR that drops the GPL grant** |
| `saraelhamri2003/TextileBot-` | 0 | 🔴 **none in tree** | 2026-07-01 | French-language EU/US labelling RAG bot. **Owner cleared by the farm gate** |
| `xiaolixia0714-dotcom/AI_Label_Review` | 0 | 🔴 **none in tree** | 2026-08-14 | Multilingual cross-border label review. Sole repo of its owner |
| `Junaid1991-maker/karachi-export-compliance-ai` | 0 | 🔴 **none** | 2026-03-25 | ⚠️ one of a **69-repo single-author textile-agent portfolio**, 0★ throughout |
| `INESCTEC/hypertex-ml` | 0 | ⚠️ **custom, 2,738 B** | 2026-09-30 | Real institute, real fibre-composition regressor, **non-permissive grant** |

**The permissive ceiling of the whole plane is `Jeremyczhj/FashionAI_Tianchi_2018` — MIT, 118★, and it does
attribute recognition, which no law requires.**

🔴🔴 **The worst licence trap this KB has measured:** `weningerleon/TextileDefectDetection` (**74★**) reports
`NOASSERTION` and is **AGPL-3.0** under a 978-byte RWTH Aachen banner. **A studio importing it on the badge
contaminates its client's codebase.** And the plane's largest artefact, `switchablenorms/DeepFashion2`
(**2,654★**), is flatly unlicensed.

🥇 **The sales line, and it is the inverse of `media`'s:** the EU grants a **2% extraneous-fibre allowance on
a "100%" claim**; the US **withholds its 3% tolerance from exactly that claim**. **A shirt at 1.5% stray
fibre is lawfully "100% cotton" in the EU and misbranded in the United States** — **up to $53,088 per
violation, each garment a separate violation.** `compose/patterns.md` **Pattern 201** turns that into a
one-afternoon catalogue audit that reports a dollar number.


## 2026-12-13 — pass 43: the institutions published, they hold six of the top nine slots, and the tier still stops at 44★

**Plane:** the **deforestation-free due-diligence determination** — *was this plot deforested after
2020-12-31, and was production legal at origin?* **Reg (EU) 2023/1115**, binding on large/medium operators
**2026-12-30 — seventeen days out.** Full write-up in `intel/trends.md` §1–§14; the tier in
`agents/top.md`; recipes in `compose/patterns.md` **Patterns 194–199**. Envelope
`compose/predictions_pass43.md`, **11,981 B / `sha256₁₂ 362da9a51a8f`**, sealed **2026-12-13T15:35:21Z**
before the first `WebSearch` and the first `search/repositories`. **Scored 7 HIT / 6 FAIL / 1 HALF.**

🥇🥇 **Two laws died this hour and the replacement is better than either.** `R42-4` (*an open tier exists
only where the regulator published*) is **DEAD**: the EU regulator published **no** EUDR engine — its own
science service `ec-jrc` runs **69 repos up to 175★** and its only forest repo is **0★, unlicensed, last
touched 2018** — and the tier exists anyway. My own sealed replacement `R43-1` (*a public-good institution
seeds a ≥100★ tier instead*) is **also dead**: the institutions published and the ceiling is **44★**.

🥇🥇🥇 **`R43-2`, what actually governs: open supply tracks TECHNICAL INTEREST, not legal consequence and
not specification quality.** On one duty, measured in one hour:

- **Capability tier** (sense forest-cover change): **381★ / 323★ / 238★ / 175★**, permissive.
- **Decision tier** (*is this plot compliant?*): ceiling **44★**.
- **The statutory lookup** (country → risk tier → 1%/3%/9% check rate, **Implementing Reg (EU) 2025/1093**,
  a closed list published free by the regulator): 🔴 **0 repositories across three queries — the same score
  as two repository names invented as controls.**

⚠️ **That refutes `healthcare`'s `Trend 148` on its best case:** the benchmarking table is *more*
machine-ready than the geospatial duty, carries the *same* near date, and has nothing. **n = 6 planes now
fit `R43-2`** (38 boring arithmetic → 0; 39 rate tables → mirrors; 40 name matching → below floor; 41
"everything above the star floor is SCIENCE"; 42 fuzzy inference → real tier; 43 EO → 381★ vs lookup → 0).

🥇 **The regulator substitutes ENDORSEMENT for IMPLEMENTATION, and endorsement has no warranty.** The
Commission's FAQ names three EUDR tools. On GitHub: **Whisp = `forestdatapartnership/whisp` 44★ MIT** (an
FAO-hosted coalition, not the regulator); **JRC IMPACT Toolbox = 0 repositories**; 🔴🔴 **GFW Pro = 0
repositories and the service SHUTS DOWN 2026-12-31 — one day after the regulation it was endorsed to serve
becomes binding.**

🥇 **The within-owner control, the most rigorous comparison in this KB.** `gs1/*` publishes both layers
under one owner and one licence policy: Digital Link capability at **69 / 66 / 55 / 54★**, and
`gs1/EUDR-tool` — the compliance decision — at **1★**. **69× inside one organisation**, publisher and
licence held constant. The gap is the artefact type.

🔴 **The plane's second-largest artefact is a commercial product in open-source clothing.**
`mfrntic/eudr-api-client` (24★) shows `NOASSERTION`; its bytes are **AGPL-3.0 + a paid commercial licence
with a sales address**, in a file named `LICENCE.md` (British spelling). **Second industry running where
`NOASSERTION` concealed something other than MIT** — pass 42 found *todos os direitos reservados*.

🔴 **FOUR farms, one of them a new species.** `afkzonagroup`: **15 repos, all created 2026-11-08, all 0★,
one per EU regulation** — GPSR, DSA, Data Act, DORA, **EUDR Art. 9(1)(d)**, Right to Repair, AI Act ×2,
dark patterns, CRD, Pay Transparency. **Its EUDR repo carried the most article-precise description on the
plane.** Also `skupriienko` (**139 repos**, largest yet measured), `jwrkh0943-ctrl` (41, per-jurisdiction
"free calculator", including **KSeF / e-Factura / ZATCA e-invoicing**), `moeiz16` (19, per-vertical).
🥇 **Free detector discovered: the names COLLIDE across farms** — `Plotline` (two owners), `roster` and
`rationale` (two owners). ⚠️ **`R43-4`: farms target newly-dated mandates, which is this KB's own
plane-selection criterion. We hunt the same ground they do.**

🔧 **The licence probe is fixed permanently, and it was the PATH LIST again.** `openforis/sepal` (238★)
was reported by my 12-path probe as having **no licence**; it has **`license.txt` — all lowercase** (MIT,
1,077 B, `fabe2f4f9c9e`). Media's pass found `LICENSE.TXT`; I added `.TXT`/`.MD`/British spellings and was
beaten by all-lowercase. **Stop enumerating paths: `git ls-tree -r` on a depth-1 fetch + case-insensitive
match.** One call, exhaustive — **and it also catches non-standard default branches** (`undp/monbo`
defaults to `dev`), a second defect class no path list reaches.

🔴 **The three dirtiest tokens this KB has metered, all on one plane.** `whisp` = **39,315** repos led by
`openai/whisper` at **114,642★**, **0/10 on-plane** — and `whisp deforestation` = **3**, a **13,105×**
collapse from one qualifying word. `EUDR` = **518** but collides with **EudraCT**, the EU clinical-trials
register (`eudract-py`, `eudraCT`, `EudRAG`) ⇒ 🥇 **a coined acronym is clean only if it is not a PREFIX of
another acronym in the same regulatory family: EUDR ⊂ EUDRA(CT).** `2023/1115` = **25** and **1/10**
on-plane — the rest are course codes and student IDs, exactly as `media`'s `2017/1128` returned robotics
teams ⇒ **two industries agree: regulation numbers are unusable as census tokens.** Honourable mention:
`global forest watch` ranks the **Bee Movie script** (236★) second, and `deforestation` ranks two **NFL
roster CSVs** (84★, 53★) in its top ten.

**Informed zeros, written down because silence looks like coverage:** `palm oil traceability
deforestation` = **0** and `SVLK legalitas kayu Indonesia` = **0** — the world's largest palm-oil and
tropical-timber exporters have **no open legality tier at all**. `Hansen global forest change tree cover
loss` = **0**: the most-cited dataset in deforestation science has no repository under its own name.


## 2026-12-13 — pass 42: a government outranks the entire community agent tier by 64×, and a fourth farm class turns up with a free discriminator

**Plane:** the tariff / customs **classification** decision — *what customs code is this product, for this
destination, today?* Full write-up in `intel/trends.md` §1–§14; the tier itself in `agents/top.md`; recipes
in `compose/patterns.md` **Patterns 188–193**. Envelope `compose/predictions_pass42.md`,
**9,106 B / `sha256₁₂ 7a9f14222248`**, sealed **2026-12-13T14:35:18Z**. **Scored 10 HIT / 3 FAIL.**

### 🥇🥇🥇 `T42-1` The agent tier's ceiling is 22★, unlicensed and stale. The state's engine is 1,407★ and MIT

| Artefact | Who published it | ★ | Licence |
|---|---|---|---|
| `ReceitaFederal/calculadora-rtc-regime-regular` | 🥇 **Receita Federal do Brasil** | **1,407** | **MIT**, byte-verified 1,081 B / `90d1c63b0150` |
| `wooseok-shin/HSCode_identification` — best community engine | an individual, 2020 | **22** | 🔴 **NONE at 14 paths** |

**1,407 ÷ 22 = 64×.** The community engine predicts **2- and 4-digit codes only** — its own README says the
6-digit level has too many classes for the available data. The state's artefact is a documented REST API
with Swagger, official tables, per-item error observability and XSD validation.

⇒ **The agent tier is not the starting point on this plane. The regulator's repository is.** Borrow
*technique* from the agent tier — `dcd887/guandun-agent` (**MIT**, 2★) is the one to read: **evidence-chain
hard constraints, multi-model fallback, 146 reproducible tests.**

### 🔴 `T42-5` A fourth farm class, and the discriminator that clears innocent owners

Three probes run per pass 41 errand 2 — description-cluster, `owner:` listing, README read. `42-P7`
predicted **no farm** and is a **FAIL**:

| Owner | Repos | Shape | Verdict |
|---|---|---|---|
| `AccioWork` | 10 | **8 of 10 pushed 2026-05-26**; every description opens *"Free &lt;X&gt; calculator…"*; 8 of 10 unlicensed | 🔴 **SEO lead-gen farm — a FOURTH class.** Built to rank, not to be imported |
| `Sathishkumarv024` | 3 | two near-identical repos, same day, both `NOASSERTION` | ⚠️ **Duplicate-pair, farm-adjacent** |
| `dcd887` | 10 | MIT, but spans **customs + Minecraft MCP + a Godot RTS bridge + a DeepSeek-Harness evaluator + a privacy-policy host** | ✅ **NOT a farm — a prolific individual** |

🥇 **The discriminator this KB was missing: a farm has ONE domain and ONE date; a prolific individual has
MANY domains and spread dates.** Pass 41 could flag a farm but had no way to *clear* a high-volume owner,
so it would have had to smear `dcd887` or say nothing. **Domain spread is the test and it is one `owner:`
call.**

### The agent tier in one line each

`mcp-hs-code-query` **7★ MIT** (1,074 B) · `hs_code_classification_api…` 7★ none · `un-comtrade-mcp-server`
**6★ Apache-2.0** · `ai-hs-code-finder` 4★ none · `nomenclator` **3★ MIT** (1,042 B) · `opsloft/tariff-resolver`
**3★ MIT** (Chapter 99 / Section 301 / IEEPA, MPF+HMF) · `guandun-agent` **2★ MIT** · `dcd887/hs-code-mcp-server`
**2★ MIT** (2026 Chinese schedule) · `marcusolive/agente-classificacao-fiscal-produtos` 1★ none (**LATAM, NCM
from invoices**). **`42-P12` HIT: the entire agentic/MCP tier is below 50★ — the maximum is 7.**

---

## 2026-12-13 — pass 41: two manufactured agent farms totalling 151 repositories, one per fleet industry, and one of them says so in its own README

**Plane:** the restricted-substance / chemical-compliance decision — *may I sell this SKU, with this bill of
materials, in this jurisdiction, today?* Full write-up in `intel/trends.md` §1–§14; the tier itself in
`agents/top.md`; recipes in `compose/patterns.md` `P182`–`P187`.

### 🔴🔴🔴 `T41-5` The farm finding, which belongs to the whole fleet and not to retail

| Farm | Repos | Licence (byte-verified) | Created | ★ | Caught by |
|---|---|---|---|---|---|
| `genkidesu7` | **105** | MIT, 1,071 B, `e74683d915ae` | 2026-09-22 → 09-30 | 0–1 | **owner listing** |
| `SynomosAI` | **46** | MIT, 1,066 B, `841a73c80c4e` | 2026-09-12 cluster | 0–2 | **README read** |

🥇 **`SynomosAI/chem-hazmat-class-checker` describes itself as a "Regulatory compliance checker — Hazardous
chemical classification" and its README states: *"Status: RESERVED (placeholder · open for adoption) …
awaits a qualified operator in this domain to claim it and fill in real rules."*** A valid MIT licence, a
live URL, a recent push and an on-plane description — **every automated gate this fleet runs passes it.**

⚠️ **Both farms are organised one repository per fleet industry**: energy (capacity-market bid eligibility),
healthcare (pharma GDP lanes, hospital infection control, medical-device approval, `meddev-reg-path-checker`),
automotive (`aut-level-checker`, EV-charging subsidy), financial (securities disclosure), education
(`edu-minor-gate-checker`), technology (telecom RAN sharing), enterprise (municipal appeals), retail/media
(video-commerce compliance, price-claim comparison). **Every industry in the rotation will meet one of these
on its next compliance plane.** 🥇 **Three farm classes now need three different probes — see
`compose/patterns.md` `P185`. Running only one probe found nothing.**

### 🥇🥇 `T41-13` The agent census — the star floor is a boundary between SCIENCE and LAW

`41-P13` predicted the agentic tier would be entirely sub-floor (as pass 33 and `G40-10` found). **It FAILED,
and the failure is the result:** five agentic artefacts clear 10★ and **every one wraps chemical science**;
**every artefact that touches the regulatory decision is at 0★.**

| Agent | ★ | Licence | What it serves |
|---|---|---|---|
| [`Augmented-Nature/PubChem-MCP-Server`](https://github.com/Augmented-Nature/PubChem-MCP-Server) | 49 | `NOASSERTION` (badge only) | PubChem + a `get_regulatory_info` **retrieval** tool |
| [`ToxMCP/toxmcp`](https://github.com/ToxMCP/toxmcp) | 32 | **Apache-2.0**, 10,772 B | toxicology science |
| [`cyanheads/pubchem-mcp-server`](https://github.com/cyanheads/pubchem-mcp-server) | 13 | Apache-2.0 | PubChem PUG REST |
| [`MysterionRise/pubchem-finder`](https://github.com/MysterionRise/pubchem-finder) | 12 | MIT | compound lookup |
| [`littleblakew/msds-chain-mcp`](https://github.com/littleblakew/msds-chain-mcp) | sub-floor | **MIT**, 1,076 B | 🥇 **the closest open thing to a determination agent** |
| [`agententerprise/chemical-resolver-finetuned-slm`](https://github.com/agententerprise/chemical-resolver-finetuned-slm) | 0 | 🔴 **NO LICENCE** | agentic REACH copilot (Qwen3-4B) — **the most on-plane agent on the plane, unusable** |

⇒ 🥇 **`G40-8` reproduces exactly, one plane later: the most on-plane agentic artefact has no licence. Two
for two. Budget a clean-room reimplementation into every compliance engagement.**

### 🔴 The sealed envelope: 8 HIT / 5 FAIL / 1 SPLIT

`compose/predictions_pass41.md`, **7,587 B / `sha256₁₂ 26e278d1e9d6`**, sealed **2026-12-13T13:36:45Z**
before the first `WebSearch` and the first `search/repositories`, copy held outside the repo. **The two most
valuable results are both failures:** `41-P8` (no farm) found 151 manufactured repos, and `41-P13` (agentic
tier sub-floor) revealed that the floor sorts by science-vs-law. `41-P3`'s **three-arm** structure — carried
because pass 101's exclusive pair returned two failures and zero information — **hit on arm C**, the arm that
said the tier exists one layer down.

## 2026-12-13 — pass 40: the agent layer is real, eight artefacts deep, and ENTIRELY below the star floor — plus a truncated MIT that gave away the rights and kept the liability

**Plane:** denied-party, sanctioned-party and export-control screening — *may I sell and ship this item, to
this person, at this address, today?* **The MATCH, not the list.** Full write-up in `intel/trends.md`
§1–14; recipes in `compose/patterns.md` `P176`–`P181`; the tier itself in `agents/top.md`.

### Prediction scoring — 6 HIT · 2 PARTIAL · 5 FAIL, and the three most valuable results are all FAILURES

Envelope: `compose/predictions_pass40.md`, **6,898 B / `sha256₁₂ 985884e42ac7`**, sealed
**2026-12-13T12:37:18Z** before the first `WebSearch` **and** before the first `search/repositories`, with
a copy kept outside the repo and **re-verified byte-identical with `cmp`**.

| id | Claim | Result |
|---|---|---|
| `40-P1` | Matcher count, six frozen rules | 🔴 **FAIL** — strict (bound rule) **7** = arm C; predicted 9 = arm D. Signed error **−2**. 🥇 Loose reading **13** = arm E ⇒ **the two defensible counts BRACKET the predicted arm** (`T40-7`) |
| `40-P2` | Best on-plane permissive repo by stars | ✅ **HIT arm C** — `opensanctions/opensanctions` at **900★**, against a point estimate of **900**. Signed error **0**. ⚠️ **Dead-centre is luck, not skill; the band is the claim** |
| `40-P3` | **Adjudication of `R39-1` vs `R40-1`** | 🔴 **FAIL** — predicted arm C (plumbing only). Measured **arm A**: a real permissive maintained matcher tier. 🥇🥇🥇 **`R39-1` is DEAD on its first external test**, which is what pass 39 asked for |
| `40-P4` | Both lists machine-readable + schema | ⚠️ **PARTIAL** — OFAC: CSV + fixed-width + 3 XML standards + published XSDs ✅. EU FSF: XML 1.1 + XSD/DTD ✅ **but gated behind an EU Login account and a generated token** 🔴, which arm A did not contemplate |
| `40-P5` | `R35-2` coined vs common noun | ✅ **HIT, all four halves** — `"denied party"` **9** repos / **9-of-9** on-plane; `screening` **62,720** / **0-of-10**. 🥇 Widest precision spread yet measured |
| `40-P6` | `ofac` population | 🔴 **FAIL** — **873** = arm D; predicted 400 = arm C. Signed error **+473 (+118%, missed LOW)** |
| `40-P7` | Fork-share gap ≥10pp | 🔴 **FAIL** — gap **2.5pp** (`ofac` 30.4%, `sanctions` 27.9%) = arm A. But `"denied party"` = **0.0%**, so the on-plane spread is **0.0 → 30.4%**. Additivity **3/3** |
| `40-P8` | A vendor publishes a permissive engine | ✅ **HIT arm B, and UNDER-predicted** — `org:opensanctions` = **33 repos, 14 at ≥10★, every licensed one MIT**: corpus + data model + name-matching primitives + entity resolution + matching API |
| `40-P9` | `NOASSERTION` recoveries + non-bare path | ⚠️ **PARTIAL** — **0 recoveries (arm A, predicted B)** but **2 correct refusals**: ELv2 and a truncated MIT. Path claim 🔴 **FALSE** — 0 of 38 needed a case variant |
| `40-P10` | No generated-repo farm | ✅ **HIT arm B** — 6 distinct owners, 6 stacks, no paraphrasing. 🔴 **But 7 of 9 repos have 0★ and five were pushed in one fortnight — a shape the farm test cannot see** |
| `40-P11` | MIT function reproduces on ≥4 new owners | ✅ **HIT arm C** — **32 files / 21 distinct owners / 32 convergences** on `eaf9b7a559ea` @ 859 |
| `40-P12` | LATAM emptiest **and** APAC supplies labour | ✅ **HIT both halves** — LATAM: **0** on-plane repos ≥10★; APAC: `ttttccxxui/…SanctionScreening` **19★ MIT** |
| `40-P13` | 🥇 Primary regulator reached | 🔴 **FAIL** — `sanctionslist.ofac.treas.gov` **and** `ofac.treasury.gov` both fail to resolve ⇒ `G40-1`, **TENTH consecutive pass with no primary regulator** |

### 🥇 The agent tier: ten real artefacts, 4★ ceiling, two licence landmines

A census at this KB's **≥10★** floor reports this agent layer as **EMPTY**. It is not — it is **ten live
artefacts with a 4★ ceiling**, every licence read in bytes. Pass 33's lesson ("a repository-level census
gave the wrong answer") reproduced exactly. Full table in `agents/top.md`; the two to avoid:

| Repo | ★ | Badge | File says | Verdict |
|---|---|---|---|---|
| [Alpha-Park/genpark-…-screener-skill](https://github.com/Alpha-Park/genpark-agentic-commerce-ofac-denied-party-sanctions-screener-skill) | 0 | `NOASSERTION` | 🔴🔴 **TRUNCATED MIT**, `b2befdf4c207` @ **474** vs canonical 859 — `AS IS` absent, `LIABLE` absent | **DO NOT IMPORT** — the author gave away the rights and kept the liability |
| [Aditya5398/EntityGuard](https://github.com/Aditya5398/EntityGuard) | 1 | `NONE` | **no licence file at 13 paths × 2 branches** | **DO NOT IMPORT** — and it is the most on-plane *agentic* artefact here |

🥇 **The one idea worth stealing outright** is
[amir-the-sanctions-guy/new-designation-screening-test](https://github.com/amir-the-sanctions-guy/new-designation-screening-test)
(4★, **MIT**): it generates screening test sets **from freshly published designations**. On a plane where
the law specifies **no match algorithm at all**, newly designated names are the only test inputs that
cannot have been tuned against. **That is `Pattern 179`, and it is a retainer rather than a project.**

## 2026-12-13 — pass 39: the same duty, 80× apart on star count, decided by CARDINALITY — and `NOASSERTION` turns out to mean "could not parse"

**Plane:** tax-rate determination & place-of-supply — *which rate applies, to this product, for this
customer, in this jurisdiction, today.* **The DECISION, not the document**; pass 34 already spent the
format arm. Full write-up in `intel/trends.md` §1–12; recipes in `compose/patterns.md` `P170`–`P175`.

### Prediction scoring — 10 HIT · 1 PARTIAL · 2 FAIL, and the four-pass HIGH bias BROKE

Envelope: `compose/predictions_pass39.md`, **8,348 B / `sha256₁₂ e24d84bfa6f0`**, sealed
**2026-12-13T11:35:00Z** before the first `WebSearch` **and** before the first `search/repositories`, with
a copy kept outside the repo and **re-verified byte-identical with `cmp` after writing**.

| id | Claim | Result |
|---|---|---|
| `39-P1` | Engine count: arms 0–3 / ≥8 / third shape | 🔴 **FAIL — 4 engines, NO ARM FIRED.** Point estimate 2, signed error **−2 (LOW)**. The triple left **4–7 uncovered** |
| `39-P2` | Format arm ≥5× determination arm (point 8×) | ⚠️ **PARTIAL** — **3.5×** at equal top-12 depth (**4.0×** incl. `T39-7` recoveries), **6.7×** at population level. Direction decisive, band missed |
| `39-P3` | 8 of 8 commodity vendors have no permissive open core | ✅ **HIT**, and strengthened: Avalara's whole org is 7 repos of connectors + a standard |
| `39-P4` | `"place of supply"` ≤60 and ≥6/10 on-plane | ✅ **HIT, under-predicted** — **18** repos, **10/10** on-plane |
| `39-P5` | `nexus` ≥20,000 and 0/10 on-plane | ✅ **HIT** — **144,654**, 0/10 |
| `39-P6` | `"2006/112"` ≤5 | ✅ **HIT** — **2** |
| `39-P7` | Unmeasurability clause, 11th industry | ✅ **HIT** — 0, 0, positive control **7,472,087** |
| `39-P8` | ViDA DRR lands 2030 or later (point 2030-07-01) | ✅ **HIT exactly** — 2030-07-01 |
| `39-P9` | North America cites ≥10,000 taxing jurisdictions | ✅ **HIT** — **>13,000** (recent) / **>12,000** (most docs) |
| `39-P10` | A badge/probe disagreement resolved by adding `.TXT`/`.MD` paths | 🔴 **FAIL — right that there would be a disagreement, WRONG about the mechanism.** No repo needed the new paths; the disagreements were `NOASSERTION` badges over readable grants (`T39-7`) |
| `39-P11` | No generated-repo farm on the niche token | ✅ **HIT** — 18 repos, 18 owners, 18 descriptions, dates 2024-02→2026-12-11 |
| `39-P12` | Every written slug ALIVE, 2 invented DEAD | ✅ **HIT** — 25/25 ALIVE, 2/2 DEAD |
| `39-P13` | Fork share spans >25pp across ≥3 tokens | ✅ **HIT, narrowly** — 39.9% / 60.0% / 34.4%, span **25.6pp** |

🥇🥇 **THE FOUR-PASS HIGH BIAS BROKE, AND IT BROKE IN THE PASS THAT FIXED THE COUNTING RULE INSTEAD OF
SHADING THE NUMBER.** `healthcare` failed both numeric predictions high; `media` 100 and 101 failed high;
pass 38 aimed deliberately low at 3 and still came in **+3 high**. Pass 38's diagnosis was that the bias
lives in the **inclusion criteria**, applied generously once the results are visible — not in the guess.
**Pass 39 froze six explicit criteria in the envelope and both numeric errors came in LOW** (`39-P1` −2,
`39-P2` −4.25×). ⇒ 📌 **Pass 38's diagnosis is CONFIRMED by a sign flip. Keep freezing the rule; stop
shading the estimate.** The criteria did real work: they excluded `gem-shards/europe.rb` (16★ MIT) from the
engine count even though the generous reading would have taken it, which is exactly how four passes drifted.

### The four real engines on the determination arm

| Repo | Licence | ★ | Decides |
|---|---|---|---|
| [laravel/vat-calculator](https://github.com/laravel/vat-calculator) | MIT | 1286 | EU MOSS rate + B2B reverse-charge shift |
| [wbond/vat_moss-python](https://github.com/wbond/vat_moss-python) | MIT | 65 | EU + Norway place of supply for digital services |
| [wbond/vat-moss.js](https://github.com/wbond/vat-moss.js) | MIT | 51 | Same, JavaScript |
| [ejosterberg/open-sales-tax](https://github.com/ejosterberg/open-sales-tax) | Apache-2.0 | 16 | US destination sales tax on public SST data |

🥇🥇🥇 **`T39-1`: 1,286 ÷ 16 = 80.4× between two arms of the SAME duty.** EU MOSS is a closed enumerable
set (27 states × B2B/B2C); US sales tax is **>13,000 jurisdictions** × product × date. Neither arm has a
dated mandate; neither has a spec. **The only variable left is whether a developer can enumerate the rule
set** — which refines `R101-1` and `Trend 148` simultaneously.
## 2026-12-12 — pass 38: the duty with the complete algorithm has ZERO repositories, and the duty with no format has six — the tier inverts

**The plane:** the **net-quantity (average quantity / "℮" mark) & unit-price disclosure** plane, run as a
controlled pair to **decompose** `media` pass 100's Trend 148 rather than replicate it.

🥇🥇🥇 **THE RESULT. `"OIML R87"` = 0 repositories on Earth.** OIML R 87 is the most completely specified
duty this fleet has ever measured — a statutory **multistep sampling plan**, T1/T2 error tiers, a tolerable
negative error table, a 0.5% producer's risk and a 90% consumer's-risk target. It is pure arithmetic, fully
written down, and **in force since 1976**. Its open-source tier is **empty**. Meanwhile the **unit-price
display duty — which has NO FORMAT WHATSOEVER** — has **six genuine, live, permissively-licensed
repositories**. ⇒ 📌 **Trend 148 is now DECOMPOSED: the operative conjunct is the NEAR DATE, not the spec.
A complete machine-readable algorithm with no deadline moves nothing. `media` could not see this because
both of its arms varied spec and date together.**

### Prediction scoring — 6 HIT · 3 PARTIAL · 3 FAIL

Envelope `compose/predictions_pass38.md`, **6,916 B / `sha256₁₂ 6e478c41a51f`**, sealed
**2026-12-12T23:35:00Z before the first WebSearch**, re-verified byte-identical against a pre-search copy.

| id | verdict | outcome |
|---|---|---|
| `38-P1` | 🟡 **PARTIAL** | Predicted **3** genuine on-plane permissive repos, band 0–7. Actual **6** strictly on-plane (7 with the price substrate). Inside the band, **point estimate failed HIGH: signed error +3**. 🔴 **FOURTH consecutive pass whose point estimate failed high, and I aimed LOW on purpose because of it.** The correction is not working; the bias is in the *counting rule*, not the guess. |
| `38-P2` | ✅ **HIT (the headline)** | Spec arm `"OIML R87"` = **0**. Spec without a near date does **not** move the tier. Transferred law confirmed in its weak form and **decomposed**. |
| `38-P3` | 🟡 **PARTIAL** | The declared sacrificial arm. `"electronic shelf label"` = **83**, a real tier — but **100% display hardware/firmware** (e-paper drivers, ESP32, BLE reverse-engineering). It renders whatever it is sent and **implements none of the duty**. Populated, wrong layer. |
| `38-P4` | 🔴 **FAIL** | `"price accuracy"` = 93 and is **noise** (LLM cost monitors, real-estate ML, a stablecoin). No master-data validation tier exists. |
| `38-P5` | ✅ **HIT** | Unmeasurability clause, **tenth consecutive industry**: `"average quantity sampling"` **0**, `"tolerable negative error"` **0**, `"e-mark compliance"` **0**; 2 invented controls **0**; positive control **7,470,541**. |
| `38-P6` | 🟡 **PARTIAL** | NA ✅ (no federal duty, state patchwork, NIST SP 1181e2025). EMEA ✅. APAC ✅ (Australia's Unit Pricing Code **is** mandatory under the CCA 2010). **LATAM ⚠️ UNVERIFIED — declared as `G38-3` rather than asserted.** |
| `38-P7` | 🔴 **FAIL — and it falsifies `media` Headline 8a** | Predicted the no-format duty has **no** adversarial tier. Actual: `shrinkflation` = **78**, with ~6 genuine MIT watchdogs. See `T38-3`. |
| `38-P8` | 🔴 **FAIL** | Predicted `e-mark` swamped by e-marketing. Actual: `e-mark` **73,791** vs `e-marketing` **18,560** — it is swamped by **MARKDOWN**. New mechanism, see `T38-6`. |
| `38-P9` | ✅ **HIT** | Fork arithmetic exact on 3 tokens; `prepackage` forks are **68.3%** of all matches. |
| `38-P10` | ✅ **HIT** | Stale slug found, **0 published rows lost**. And a **new, worse symptom form** — see `T38-5`. |
| `38-P11` | ✅ **HIT** | MEA did not re-blank: **GSO OIML R87:2021**, **GSO OIML R79:2021**, **GSO 9:2022**. |
| `38-P12` | ✅ **HIT, strongest form yet** | **1 of 7** platform repos is on `main`. Branches seen: `20.0`, `develop`, `master`, `trunk`, `main`. |

📌 **The exclusive pair (`38-P3`/`38-P4`) worked again and, for the THIRD industry running, the answer was a
THIRD SHAPE neither arm named** — see `T38-2`. **And for the second pass running my most confident
prediction produced the headline, exactly as `media` warned.**

### The six real repositories on the no-format arm

Every row below: licence read from the repository's own `LICENSE` file, existence by
`git ls-remote --exit-code`, branch from the search payload. **18/18 published handles ALIVE; 2/2 invented
controls DEAD.**

| Repo | Licence | ★ | Branch | What it actually is |
|---|---|---|---|---|
| [emirmrkaljevic/shrinkwatch-eu](https://github.com/emirmrkaljevic/shrinkwatch-eu) | MIT | 1 | `main` | Browser extension computing price per kg/l on EU & Balkan retail sites |
| [KanadeK/pricewitness](https://github.com/KanadeK/pricewitness) | MIT | 1 | `main` | Grocery receipt text → auditable unit-price history |
| [aansensei/shrinkflation-detective](https://github.com/aansensei/shrinkflation-detective) | MIT | 2 | `main` | Price-integrity engine tracking shrinkflation; pushed **today** |
| [bilbywilby/Shrinkflation](https://github.com/bilbywilby/Shrinkflation) | MIT | 1 | `main` | Scraper tracking pack-size reduction |
| [brentvollebregt/price-per-unit](https://github.com/brentvollebregt/price-per-unit) | Apache-2.0 | 28 | `master` | Android unit-price comparison app; the oldest on the arm (2018) |
| [alpacahaircut/alcoholometry-core](https://github.com/alpacahaircut/alcoholometry-core) | MIT | 2 | `master` | Implements **OIML** alcoholometry functions (mass %, density, temperature) |

🔴 **ALL SIX ARE CONSUMER-SIDE. Not one is a retailer compliance tool.** Five of the six were created in
**2026**. ⇒ 📌 **`repos/foundations.md:2303` nominated unit pricing as a retailer opportunity; the actual
open tier is built AGAINST the retailer. The opportunity is real but the commons is adversarial, and a
studio that reuses it is reusing a watchdog.**


## 2026-12-12 — pass 37: 212 new agents on the review plane in 41 days, the best of them 12 stars — the first SWARM this KB has measured

**The plane:** consumer-review integrity and fake testimonials, chosen because `fake review`, `review
integrity`, `consumer review`, `review authenticity`, `testimonial` and `astroturf` each returned **0
occurrences in this KB** before this pass. Full write-up: `intel/trends.md` §1–14, findings `T37-1`…`T37-10`.
Sealed predictions: `compose/predictions_pass37.md`, **4,793 B / `7f2d44f1b868`**, scored **4 HIT · 1 PARTIAL ·
5 FAIL**.

🔴🔴 **NEW ON THE PLANE, AND THE NUMBER IS THE FINDING: `"fake review" created:>=2026-11-01` returns 212
repositories.** Two hundred and twelve agents in the 41 days before this pass. **The most-starred of them has
12★. Most have 0 or 1. Not one carries a licence worth adopting except by accident.**

| New repo | Created | Licence | ★ | What it is |
|---|---|---|---|---|
| [amritraj7237/FakeReview-Radar](https://github.com/amritraj7237/FakeReview-Radar) | **2026-11-23** | 🔴 none | 12 | The most-starred newborn on the plane. No description, no licence. |
| [n7olkachev/shopify-fake-reviews](https://github.com/n7olkachev/shopify-fake-reviews) | **2026-12-10** | `NOASSERTION` | 1 | 🥇 **Two days old at this pass, and the only genuinely NOVEL artefact among the 212: a published investigation into two coordinated review networks on the Shopify App Store.** An *investigation*, not a classifier. |
| [shariful-haque-phd/fake-review-detector](https://github.com/shariful-haque-phd/fake-review-detector) | **2026-12-04** | **MIT** | 1 | Review anomaly classification with uncertainty — the only newborn naming calibration. |
| [roksana-akter/fake-review-detector](https://github.com/roksana-akter/fake-review-detector) | **2026-11-18** | **MIT** | 2 | Detector. |
| [vnmoorthy/glassbox](https://github.com/vnmoorthy/glassbox) | **2026-11-21** | **MIT** | 1 | Shopping agent that keeps a receipt for every decision. **The audit-trail primitive, on the buyer side — reused in `Pattern 159`.** |
| [dzakiyullah/jogjakita-fake-review-lda-svm](https://github.com/dzakiyullah/jogjakita-fake-review-lda-svm) | **2026-12-01** | `NOASSERTION` | 1 | Reproducibility package for an Indonesian-language fake-review paper. **The only APAC-language artefact seen.** |

⚠️ **Six of 212 are tabled. The other 206 are `FakeReviewDetector`-class repositories with 0★, no description
and no licence — and listing them would be padding, not finding.** The honest summary of the trend is a
distribution, not a list: **212 created, modal star count 0, modal licence none.**

🥇 **What the swarm means commercially, stated plainly because this file gets quoted:** on a plane where the US
exposure is **$53,088 per violation** and the UK exposure is **10% of global turnover**, **the entire
open-source agent layer — 3,984 repositories all-time, 212 of them six weeks old — peaks at 109★ and is
two-thirds unlicensed.** ⇒ **There is nothing to integrate. The engagement is a build, and the competitive
field is empty.**

🔴 **And the attacker is invisible here: `"fake review generator"` = 9 repositories, all four FABRICATE repos
in the top 30 pre-date generative AI (2017–2020), total 124★. Fabrication is a paid off-platform service. Do
not read the 4.95:1 integrity-to-fabrication star ratio as a threat measure** (`T37-2`).

## 2026-12-11 — pass 36: the agent layer on the product-identification plane is abundant and MIT, and the thing it cannot ship is the vocabulary — plus a canonical MIT grant that names no licensor

**The plane:** GS1's **identifier and vocabulary** layer (GTIN, company prefix, GPC, GDSN, GLN, SSCC), chosen
because `GDSN`, `GPC`, `GLN`, `SSCC` and `Global Product Classification` each returned **0 occurrences in this
KB** before this pass. Full write-up: `intel/trends.md` §1–13, findings `T36-1`…`T36-9`.

🥇 **The inversion worth carrying: on this plane the CODE is free and the VOCABULARY is closed.** Twelve real
agent-facing repositories, eleven licences read as bytes, nine of them MIT. What none of them supplies is a
GTIN, a prefix or a GPC brick — the GS1 IP Policy grant is **royalty-free, perpetual, irrevocable AND
non-sublicensable, non-transferable**. ⇒ **Usable, not shippable.** `Pattern 154` is the architecture that
survives that: vocabulary as a runtime-loaded, client-licensed asset, never vendored.

| Status | Agent / repo | License (read from bytes) | Stars | Push | Note |
|---|---|---|---|---|---|
| New to this KB | [mcgarrah/gs1_gpc_python](https://github.com/mcgarrah/gs1_gpc_python) | MIT — 1,073 B, body `fe2a9817987f` | 2★ | 2026-04-26 | 🥇 **The only licensed GPC repository on GitHub.** The other two are unlicensed at 8 probed paths. |
| New to this KB | [louisaxel-ambroise/gs1-digitallink-resolver](https://github.com/louisaxel-ambroise/gs1-digitallink-resolver) | MIT — 1,076 B, body `fe2a9817987f` | 2★ | **2026-12-11** | A Digital Link resolver pushed the day this pass ran. |
| New to this KB | [gs1/2d-barcode-generator](https://github.com/gs1/2d-barcode-generator) | Apache-2.0 — 11,357 B, folded **byte-equal to canonical** | 8★ | 2026-05-29 | The standards body's own Sunrise-2027 generator. |
| New to this KB | [Evebury/Evebury.Gs1.Message](https://github.com/Evebury/Evebury.Gs1.Message) | MIT — 1,069 B, body `fe2a9817987f` | 4★ | 2026-08-17 | ⚠️ **Grant is canonical; the copyright line is literally `Copyright (c) [year] [fullname]`.** See below. |
| New to this KB | [galenzo17/gs1-go](https://github.com/galenzo17/gs1-go) | MIT — 1,087 B, body `fe2a9817987f` | 2★ | 2026-11-13 | Dependency-free Go AI parser + CLI. |
| Re-verified | [gs1/gs1-syntax-engine](https://github.com/gs1/gs1-syntax-engine) | Apache-2.0 | 54★ | 2026-12-08 | Alive; default branch `main`. Still the keystone parser. |

🟢 **The MIT invariant held 9/9 — and that CORRECTS pass 35 of this very file.** Pass 35's entry was titled
"the MIT grant-body invariant earns its keep by FAILING". Measured under the published rule (strip the title
line and the one `^Copyright (c)` line, collapse whitespace), **nine MIT files from nine unrelated owners all
fold to 1,020 B / `fe2a9817987f`, across EIGHT distinct raw sizes (1,063–1,087 B)**. 📌 **Pass 35's
`gorules/zen` was a non-canonical grant: the instrument was right and the repo was wrong. An invariant that
flags a bad file is working, not broken.**

🔴 **`T36-4`, the finding that should change every studio's licence check: the body digest is STRUCTURALLY
BLIND to a missing licensor.** `Evebury.Gs1.Message` has a byte-perfect canonical MIT grant and an unfilled
copyright template. The digest rule *deletes* the attribution line, so it cannot see the defect — and a licence
naming no licensor has no identifiable grantor. ⇒ **Two checks: hash the body, and separately assert the
attribution line holds a year and a name.** One line of code, and nobody in this fleet was running it.

✅ **`Pattern 153` was EXECUTED, closing `G35-8` — a 12-pass-old accusation that this fleet ships recipes
unrun.** No third-party install (the environment denied `pip install`), just `python3 -I`. 🥇 **Running it
caught a defect on the first attempt: my own fixture `40700719` was wrong — the correct GTIN-8 check digit for
payload `4070071` is 7.** The engine was right, the test data was wrong, and nothing but execution finds that.
Final 8/8, plus 8/10 agreement against `enorganic/gtin`'s published vectors (both disagreements correct).

⚠️ **Discovery warning for anyone working this plane: every acronym of the vocabulary layer is contaminated.**
`GPC` = 4,875 and collides with **W3C's "Global Privacy Control"** — two standards bodies, three letters;
`GLN` = 933 with **0 of the top 4 on-plane**; `SSCC` = 772, matched **inside `SSCCE`**. Clean: `GTIN` (826,
≈1.1×) and `EPCIS` (273). Noise series **#94–#100**; `POS` = **933,915**, a new fleet record.

## 2026-12-11 — pass 35: the only open-source code on retail's hardest real-time duty was written by the regulator, and the licence file the fleet's own method told me to read gave the OPPOSITE of the right answer

**Measured 2026-12-11.** The plane: the restricted-substance retail gate — explosives precursors, drug
precursors and poisons, where the retailer must **refuse a sale in real time** and **report it to the state
within hours**. Census via `search/repositories`, every licence read from bytes, every address resolved with
`git ls-remote`, two invented negative controls at exactly 0.

### 🥇🥇🥇 The headline: this is the first plane in this KB where the regulator is the ONLY open-source author

`explosives precursor` returns **exactly one repository on all of GitHub**:
`UKHomeOffice/explosives-precursors-poisons` — **MIT, 0★, pushed 2026-12-11**, the UK Home Office's own
EPP-licence application form. Retailer-side gating is **0**: `poisons licence` 0, `EPP licence` 0,
`restricted substance point of sale` 0, `precursor quantity limit` 0, `meth precursor log` 0.

🔵 **Compare pass 34, and the contrast is the finding.** Pass 34's fiscal-interchange plane had a ten-year-old
duty and a *mature* non-agent commons (`sped-nfe` 1,662★). This plane's duty is older still — the US
pseudoephedrine regime dates to 2005 — and its commons is **empty except for the state's intake form**. So age
does not explain commons maturity on its own. **What differs is who the artefact is FOR.** An invoice is
exchanged between businesses, so a shared format pays off for everyone who implements it. A refusal is
exchanged between a cashier and a police hotline. **Nobody's counterparty benefits from your implementation,
so nobody publishes one.** That is a better predictor than age, and it is testable on the next plane.

### 🥇🥇 LATAM is the only region on earth with operator-side code for this plane — and it is the only region whose duty is NOT real-time

`siproquim` returns **4 repositories, all genuine, all Brazilian**: `andersonls/siproquim2-mapas` (GPL-3.0,
PHP, pushed 2025-11-26), `gmedeirosnet/SIPROQUIM` (no licence, PHP, 2026-06-18),
`valentelucass/siproquim-v2-releases` (no licence, 2026-12-10 — **pushed the day before this pass**), and
`aquinocom/pf.manuais.siproquim2` (1★, no licence, 2018). **Eighth consecutive pass in which LATAM is not
last.**

📌 **And the reason is structural, not cultural.** Brazil's duty under SIPROQUIM2 is a **monthly** *Mapa de
Controle* — a periodic file, which is exactly the shape a weekend project can serve. The EU's duty is a report
**within 24 hours** of forming a suspicion and the US duty is a **stop-sale at the till in real time**. The
region with the *least* urgent duty has all the code, because a monthly report is a file and a real-time
refusal is a system. **The commons forms around the deliverable it can actually produce.**

🔴 **Three of the four Brazilian repos carry no licence at all, and the fourth is GPL-3.0.** There is nothing
here a studio can take into a client deployment. The LATAM lead is in *evidence that the duty is being coded
against*, not in reusable code.

### 🔴🔴 `NPLEx` is 13/13 contamination — a new worst-case for this KB's abbreviation rule

Searching the name of the United States' mandatory real-time pseudoephedrine stop-sale system returns **13
repositories, none of which is it**: a Montreal architecture-project platform (`CUPUM/nplex`, 3★), a
real-time-change-stream key-value database (`torrentg/nplex`, 2★), an IOTA Move contract, an `express`
derivative for NPL, and **four naturopathic-licensing exam-prep repos** (`NPLEX` is also the Naturopathic
Physicians Licensing Examinations). `pseudoephedrine` returns 2, and both are false — one is
"an experiment in creating a mocking language".

⇒ **The discovery key on this plane is neither the system name nor the substance name.** Both are claimed by
something else. What worked was the *statutory artefact*: `siproquim` (4/4 true) and `explosives precursor`
(1/1 true). This is the same lesson `media` pass 97 reached with `OPIF` over `LUC`, now confirmed in a second
industry on a second pair of terms.

### 🥇🥇 The licence inversion — and I was one command away from publishing the opposite

The Home Office form is **MIT (1,069 B)** and its `package.json` depends on `hof ~24.7.1`. The repository that
`hof` appears to live in, `UKHomeOffice/hof`, carries **`LICENSE.md` = GPLv2, 15,175 B, "any later version" ×2,
and `package.json` version 10.0.1 declaring `"license": "GPL-2.0"`**. Read that way — which is exactly what
this fleet's published method prescribes — the conclusion is "an MIT form trapped on a GPLv2 framework, unusable
commercially".

🟢 **That conclusion is wrong, and the npm registry proves it in one call.** `hof` has **795 published
versions**, latest **24.7.2**, and it **relicensed to MIT at v12.0.0** (flips: `0.0.1` GPLv2 → `2.0.0` GPL-2.0 →
`12.0.0` MIT, across 360 semver versions). The app pins `~24.7.1`, so **what it installs is MIT.** npm's own
`repository` field points at a **different owner**: `UKHomeOfficeForms/hof` (17★, MIT, LICENSE 1,056 B,
HEAD `54a6fea4c965`), while `UKHomeOffice/hof` sits at HEAD `d1f985c6385d` — **different shas, so this is not a
rename**, unlike pass 34's Vendure case where both addresses returned the identical sha. It is an abandoned
pre-relicensing repository that still answers to `git ls-remote`.

📌 **The rule, and it is a correction to this fleet's own method:** for a package-managed dependency the licence
that binds is the one on the **published version the manifest pins**, resolved from the **registry** — not the
`LICENSE` file at the HEAD of whatever repository the README points to. Full arithmetic in `repos/trending.md`
`T35-1`.

### 🔴 And this KB's own flagship pattern now needs a footnote: Medusa is no longer simply "MIT"

`medusajs/medusa` (37,746★) reports **`NOASSERTION`**, and its `LICENSE` (1,402 B) reads: *"Except for the
Enterprise Edition materials identified in ENTERPRISE-LICENSE.md, the repository is licensed under the MIT
License below."* `ENTERPRISE-LICENSE.md` (3,520 B) is proprietary — *"Possession of or access to the source
code does not grant a license."* The notice is **prospective only**: earlier versions stay MIT.

⚠️ **`compose/patterns.md` Pattern 1 calls Medusa a "permissive commerce core (MIT)". That is now imprecise in
a way that matters to a client build.** Corrected in place this pass; see `T35-6`.

## 2026-12-10 — pass 34: the agent layer for retail's oldest statutory duty exists at 0–3 stars while the agent layer for its newest commercial opportunity sits at 1,615, and the one that looks safest grants nothing about code

**Measured 2026-12-10.** The plane: fiscal interchange (how a retail sale becomes a document the state accepts)
and the agentic-commerce protocols now arriving on top of checkout. Ten agent-layer repositories measured, every
licence read from bytes on the real `default_branch`.

**The split, which is the whole finding.** Agentic commerce, where there is **no statutory duty at all**:
`agentic-commerce-protocol` **1,615★** Apache-2.0 · `visa/trusted-agent-protocol` **228★** *not open source* ·
`forter/trusted-agentic-commerce-protocol` **180★** MIT. Fiscal interchange, a **hard duty in ~52 countries**:
`marlon-agents/reforma-tributaria-mcp` **3★** · `linikers/nfe-brasil` **1★** · `BrasilNFe/brasilnfe-mcp` **0★**.
**Three orders of magnitude, running the opposite way to the obligation.**

🔵 **And the explanation is the AGE of the duty, not neglect — which is the piece `media` pass 96 could not see
from its own plane.** Pass 96 found its regulated meter at 51★ against unregulated analytics at 41,478★ and
concluded, correctly, that stars measure developer adoption rather than fitness for a duty. **Its plane had a
NEW obligation, so the artefact itself was immature. Mine has a TEN-YEAR-OLD obligation, and the result is the
opposite shape: the non-agent commons is mature and consolidated (`sped-nfe` 1,662★, `nfelib` 229★,
`CfdiUtils` 148★) and the AGENT layer is what is thin.** 📌 **So the question to ask before reading a star count
on a regulated plane is: how old is the duty? A new duty yields a young artefact; an old duty yields a mature
library and a missing agent layer. Same instrument fact, two populations.**

### The regional asymmetry, and it is the most sellable sentence in this pass

This plane is **mandatory in LATAM and phasing in across EMEA, and voluntary in North America.** Mexico has
required CFDI clearance since 2014, Chile since 2018; Brazil and Colombia are mandatory and mid-reform; Poland's
KSeF, France and Germany are all inside their phase-in windows. **The United States has no federal B2B mandate —
only the voluntary DBNAlliance network and a federal-contractor procurement rule — and Canada has none at any
level.** 📌 **A LATAM or EMEA retail client has a DEADLINE. A North American one has an EFFICIENCY ARGUMENT. The
same engineering is sold twice, to different buyers, with different urgency.** 🔴 All dates secondary (`G34-1`).

### 🔴 The product census, and the trap inside it

| Repo | Stars | Licence READ FROM BYTES | Verdict for a studio |
|---|---|---|---|
| [agentic-commerce-protocol/…](https://github.com/agentic-commerce-protocol/agentic-commerce-protocol) | 1,615★ | **Apache-2.0**, grant `c3716932c584`/7,717 | ✅ Build on it |
| [visa/trusted-agent-protocol](https://github.com/visa/trusted-agent-protocol) | 228★ | 🔴 **NO OSI GRANT** — bespoke 398 B notice | ⛔ Read as a spec; never vendor |
| [forter/trusted-agentic-commerce-protocol](https://github.com/forter/trusted-agentic-commerce-protocol) | 180★ | **MIT** `eaf9b7a559ea`/859, offset 3.6 % | ✅ Build on it |
| [stateset/stateset-icommerce](https://github.com/stateset/stateset-icommerce) | 9★ | **Apache SHORT-FORM NOTICE**, 240 B — grant text absent | ⚠️ Licence named, not reproduced |
| [agentcentral-to/agent-central-mcp](https://github.com/agentcentral-to/agent-central-mcp) | 7★ | 🔴🔴 **MODIFIED MIT** — 859 chars, digest `2f46eda6c3f4` | ⛔ Grant covers "Metadata", not software |
| [marlon-agents/reforma-tributaria-mcp](https://github.com/marlon-agents/reforma-tributaria-mcp) | 3★ | **MIT** `eaf9b7a559ea`/859, offset 4.3 % | ✅ Brazil's 2026 IBS/CBS rules, agent-callable |
| [linikers/nfe-brasil](https://github.com/linikers/nfe-brasil) | 1★ | **MIT** `eaf9b7a559ea`/859, offset 8.4 % | ⚠️ Real but very early |
| [BrasilNFe/brasilnfe-mcp](https://github.com/BrasilNFe/brasilnfe-mcp) | 0★ | **MIT + commercial suffix** `6f7bc666f9b4`/1,147 | ⚠️ Repo is MIT; **the hosted server is a paid service** |
| [MentionNetwork/awesome-agentic-commerce](https://github.com/MentionNetwork/awesome-agentic-commerce) | 53★ | **BADGE-ONLY CC0-1.0** — no licence file; witness `README.md` 200 | ℹ️ A list, not an implementation |

⚠️ **The trap is `agent-central-mcp`, and it is the most instructive artefact on this plane.** GitHub badges it
`MIT`; its normalised text is **exactly 859 characters, the canonical MIT length**; and every occurrence of the
defined term **"Software" has been replaced by "Metadata"** — 9 occurrences, three cases, **8 characters for 8**,
so the length cannot move. 🟢 **Asserted: folding `Metadata→Software` reconstructs canonical MIT
`eaf9b7a559ea`/859 exactly.** **The badge check passes it. The length check passes it. Only the digest catches
it, and the MCP server it ships is software.** Full arithmetic: `repos/foundations.md` `T34-3`.

🔵 **`BrasilNFe/brasilnfe-mcp` is the gentler cousin and worth reading for the pattern**: canonical MIT plus a
288-character suffix stating the licence *"covers the contents of this repository only (configuration examples,
documentation, schemas)"* while the hosted MCP endpoint *"is a commercial service operated by BrasilNFe LTDA"*.
**An honest carve-out, and a boolean probe still reports "MIT" and loses it.**

## 2026-12-10 — pass 33: the agent layer for LATAM's mandatory warning labels exists, is invisible to every census this KB has ever run, and both of its complete implementations are wrong about the law they name

**Measured 2026-12-10.** The plane: front-of-pack nutrition warning labels and the nutrient-profile arithmetic
behind them. **The duty is live and punitive in seven countries and this KB had never looked at it** — pass 8
touched NOM-051 once, in passing, as a traceability aside.

🥇🥇🥇 **The finding that matters more than the plane: the repository-level census this KB has used for 32 passes
does not measure supply on a compliance plane.** Run at repo level, LATAM's mandatory octagon/seal regime looks
dead — `"etiquetado frontal"` **18 hits, top star count 0**; `"NOM-051"` **8, of which 4 are prefix noise**;
`"sellos nutricionales"` **0**; `"advertencia nutricional"` **0**. Run at **code** level, the same plane yields
a working **MCP server for the Chilean seals** and a **complete Mexican seal calculator with a COFEPRIS
service**. They live in repositories called **`nutrickeck_llm_bot`** and **`jacaranda`**. 📌 **Neither names a
country, a nutrient or a regulation anywhere a name-and-description search can reach. The census was measuring
self-description, and compliance engineers do not describe their repositories.**

🔴🔴 **And both are wrong, in the two different ways this plane makes available.**
[TumoDev/nutrickeck_llm_bot](https://github.com/TumoDev/nutrickeck_llm_bot) says *"Ley 20.606 (Chile)"* and
encodes **350 kcal / 22.5 g sugar / 6 g saturated fat / 800 mg sodium per 100 g** — the **first-tier** vector.
Chile's stage 3 has been **275 / 10 / 4 / 400** for years; the Chilean government's own announcement of the
change describes sodium going **from 800 mg to 400 mg per 100 g**. **Its sodium threshold is exactly double the
limit in force, so it omits seals the law requires.**
[Alonsojc/jacaranda](https://github.com/Alonsojc/jacaranda) says *"NOM-051 Fase 3"* and encodes **absolute
per-100 g** thresholds of **10 g sugars and 4 g saturated fat** — **which are Chile's stage-3 constants** —
where Mexico's rule reasons in **share of total energy** (≥10 %E), with sodium at ≥1 mg/kcal and/or ≥300 mg/100 g
and liquids at a reported 45 mg/100 ml against the repo's **350**. **The denominator is wrong, not merely the
constants.**

⇒ 🥇 **That is the plane's whole commercial case, demonstrated rather than argued: front-of-pack is not one rule
with local variants. It is two non-convertible FAMILIES of arithmetic** — absolute-per-100 g (Chile, Peru,
Brazil) and share-of-energy (Mexico, Colombia, Argentina) — **plus Canada on %-Daily-Value and the EU on a
points algorithm. A developer who does not know that copies one country's table into another country's function
and gets a plausible, wrong answer in both.** The parameter table with source grades is in `intel/market.md`;
the recipes are `P137`–`P143`.

### 🔴 The inversion that should change how this KB reads its own zeros

| Jurisdiction | Status of the duty | Repo-level hits | Top stars |
|---|---|---|---|
| **EU / Nutri-Score** | **Voluntary**, 7–11 countries, and **referred to the CJEU on 2026-06-26** | **377** | 33★ |
| **India / FSSAI** | **Not in force** — Supreme Court reserved its order 2026-09-28 | **48** | 2★ |
| **Australia–NZ / HSR** | **Voluntary** | **17** | 9★ |
| **LATAM / octagons & seals** | **Mandatory and enforced**, up to a decade old | **~18, and 11 on-plane** | **0★** |
| **Canada / FOP symbol** | **Mandatory since 2026-01-01**, CFIA enforcing | **1** | **0★** |

📌 **The commons tracks public salience, not binding force.** The two regimes that can actually fine a retailer
have the least code; the voluntary European scheme has twenty times more than all of them combined. 🔴 **THIS
CONTRADICTS PASS 8's STANDING CLAIM** that *"a near legal deadline produces open-source tooling faster than a
profit opportunity does"* and that *"deadlines coordinate volunteers."* **Canada had a hard date — 2026-01-01 —
and eleven months after it the entire open-source response is one repository with zero stars that implements
nothing.** 🟢 **The refinement that survives both passes: a deadline coordinates volunteers only when the
artefact is a PUBLIC GOOD THE VOLUNTEER CONSUMES. EUDR plot geolocation and a Nutri-Score badge are things a
person wants. A warning seal is a thing a MANUFACTURER OWES, and nobody volunteers to discharge somebody else's
obligation.** That is testable: if it holds, India's 48 repos should thin out *after* FSSAI's rule takes
effect, not thicken.

### Freshest on the plane this week

- [agneshmp07/unpackt](https://github.com/agneshmp07/unpackt) — **pushed 2026-12-09, the day before this pass.**
  Checks front-of-pack claims against the pack's own label and FSSAI claim rules. No licence (absence confirmed
  with a reachability witness).
- [Alonsojc/jacaranda](https://github.com/Alonsojc/jacaranda) — 2026-11-30, no licence; the Mexican calculator
  above.
- [VismayHS/FSSAI_Label_Compliance_Agent](https://github.com/VismayHS/FSSAI_Label_Compliance_Agent) — 2026-11-28,
  2★, no licence. **The only agent on the plane that cites the exact clause behind each finding** — the property
  a regulator asks for and the rest do not have.
- [quantumnic/nutriscan](https://github.com/quantumnic/nutriscan) — 2026-11-21, **MIT** (1 071 B,
  `eaf9b7a559ea`). Rust CLI over a local Open Food Facts copy. **Best-licensed offline tool here.**
- [KYaswanthReddy/AhaarSetu](https://github.com/KYaswanthReddy/AhaarSetu) — 2026-11-21, **MIT**, 1★. Offline
  vernacular voice co-pilot for **micro food processors** — the only artefact aimed at the obligated party
  rather than the shopper.
- [elimorals/legalize-mx-mcp](https://github.com/elimorals/legalize-mx-mcp) — 2026-10-30, **MIT**, 10★/5f. An
  **MCP server over Mexican legislation with reform history**: primary law made agent-callable. ⚠️ **Measured:
  it does not contain NOM-051 — a norma oficial is not legislación.**

### What a client can be told without reservation, because it was measured today

**15 agent-layer artefacts verified by `git ls-remote -h`, with licences read from bytes: MIT 4 · CC BY 4.0 1 ·
no licence 10.** **Two thirds of this plane's agent layer cannot be adopted**, and the only two implementations
of the mandatory LATAM arithmetic are both in that two thirds. **Two invented negative controls returned 0 in
the same batch**, so the zeros above are measurements and not broken queries.

⛔ **Not citable: no agent here was executed** (`G33-3`); **eight further FSSAI repos were seen and not
verified** (`G33-5`); **`search/code` was not exhausted, so the code-level commons is larger than what is
tabled** (`G33-2`).
## 2026-12-09 — pass 32: the data-carrier plane's agentic layer is the first this KB has measured that is non-zero and still weightless — twelve repos, five stars, and a delivery format the fleet has not seen before

⏱️ **THE CLOCK, BECAUSE IT IS THE SHORTEST ONE IN THIS KB'S HISTORY.** Article 13(6) of Regulation (EU)
2023/1542 binds **every battery placed on the EU market** to carry a QR code from **18 February 2027** —
**71 days after this pass.** No prior retail plane has had a hard, dated, in-force obligation this close.

🧪 **AGENTIC CENSUS, controls in the same batch.** `"digital product passport" agent` = **12**,
`"battery passport" agent` = **6**, `"digital product passport" LLM` = **4**, `"… MCP"` = **4**; **negative
control 0, positive control `ffmpeg` 71,709.** 🟢 **Nine of the twelve are genuinely on-plane — this plane does
NOT suffer media pass 93's word-split homonym, because "digital product passport" is a three-word phrase that
cannot collapse into a different sense.** ⚠️ **And they sum to FIVE STARS between all of them.**

🥇 **NEW AND THE MOST TRANSFERABLE THING IN THIS LOG: THE AGENT-SKILL PACKAGE AS A COMPLIANCE PRODUCT.**
[ostheimer/qr3-skills](https://github.com/ostheimer/qr3-skills) (0★, 2026-11-17) ships *"portable Agent Skills
for QR codes, API integration and EU Digital Product Passport"*;
[veribl-inc/skills](https://github.com/veribl-inc/skills) (MIT, 0★, 2026-11-07) ships agent skills that *"turn
product manuals into QR product pages and fill EU Digital Product Passports"*. ⇒ **Two independent vendors
chose a SKILL PACKAGE — not a SaaS, not a library — as the unit in which a compliance capability is
distributed. First time in 32 passes this KB has seen that packaging for a regulatory deliverable.** 🔵 **It is
also the cheapest format for Globant to match, because a skill package carries no hosting, no uptime
commitment and no data-residency argument — the three things that slow a compliance sale.**

🆕 **New on the plane in the weeks before this pass, by creation/push date — the layer is forming right now.**
[odal-node/dpp-core](https://github.com/odal-node/dpp-core) and
[odal-node/dpp-engine](https://github.com/odal-node/dpp-engine) were both **pushed 2026-12-09, the day of this
pass**; [MuhammadAhmadZia/dpp-readiness](https://github.com/MuhammadAhmadZia/dpp-readiness) (MIT, 1★,
2026-12-05) asks *"is your store ready for EU digital product passports and GPSR"* and is the only artefact
addressed to the **RETAILER** rather than the manufacturer;
[family-labs/agent-dpp-verification-study](https://github.com/family-labs/agent-dpp-verification-study)
(Apache-2.0, 2026-11-16) runs pre-registered studies of *how AI models read, use and check* passports;
[awasekhirni/SoverignTrace](https://github.com/awasekhirni/SoverignTrace) (Apache-2.0, 2026-11-11) is an
*"Agentic AI platform that automates EU Digital Product Passport compliance"*.

💡 **THE ONE THAT INVERTS THE USUAL QUESTION.** Every other repo here treats the agent as the **AUTHOR** of a
passport. `family-labs/agent-dpp-verification-study` treats it as the **READER**. ⇒ **That is the direction the
regulation actually points: Art 77(5) requires the data to be "machine-readable, structured and searchable",
which is a promise made to CONSUMING software. A passport nobody's agent can read satisfies the letter and
wastes the spend — and no incumbent is testing the consuming side.** 🔴 **Conversely, it is the attack surface:
if agents become the primary reader of product claims, a passport is an input to an automated purchasing
decision, and nothing on this plane authenticates the resolver a QR code sends the agent to.**

⚠️ **NOT CITABLE FROM THIS SECTION:** none of the four agentic repos above had its licence byte-read — the
licences shown are GitHub badge values only, and this pass proved on the SAME PLANE that the badge survives
three-word edits to the operative grant. **Byte-read before adopting any of them.**

## 2026-12-08 (pass 31) — the total-price plane: four repos in thirteen days, one created the day of this pass, and the plane's own statutory keyword belongs to the bond and electricity markets

🆕 **New on the plane in the thirteen days before this pass — four of the nine, and one is hours old.**
[twisha3/NudgeTrace](https://github.com/twisha3/NudgeTrace) was **created 2026-12-08, the day of this pass**
(3.2 MB, 74 files, MV3 + TF-IDF, and the **only** repo on the plane naming India, Australia and Brazil
together — 44/6/6 hits). [Kaustav23/quick-commerce-drip-pricing-tracker](https://github.com/Kaustav23/quick-commerce-drip-pricing-tracker)
**2026-11-27**; [dragonincjp-droid/fake-reviews-dmcc-drip-pricing-auditor](https://github.com/dragonincjp-droid/fake-reviews-dmcc-drip-pricing-auditor)
**2026-11-25**; [cagataycode/dark-pattern-detector](https://github.com/cagataycode/dark-pattern-detector)
**2026-11-24**. [AndreaAcanfora/trapradar](https://github.com/AndreaAcanfora/trapradar) is from 2026-11-08.
⇒ **Five of nine created inside five weeks. All nine are 0★. No repo on this plane has a single star or fork.**

⚠️ **THE OWNER OVERLAP WITH LAST PASS, WHICH IS WORTH WATCHING RATHER THAN CELEBRATING.** The MIT auditor above
is from **`dragonincjp-droid`, the same owner as pass 30's `us-click-to-cancel-auditor`** — both MIT, both
created **2026-11-25**, both single-branch HTTP auditors naming US and UK instruments. ⇒ **One actor is
assembling a family of consumer-protection auditors across adjacent planes.** 🔴 **And read what it actually
weights before quoting it: `465` ×66 against `464` ×6. It is primarily a 16 CFR Part 465 *fake-review* auditor
with drip pricing attached — not a pricing engine.**

🔴🔴 **CONTAMINATION, AND FOR THE SECOND CONSECUTIVE PASS THE PLANE'S MOST NATURAL ENGLISH KEYWORD BELONGS TO A
DIFFERENT INDUSTRY.**
- **`all-in pricing`: phrase = 24 repositories, the same words unquoted = 1020. A 42× inflation**, so the
  unquoted query is almost pure noise. **And the 24 real ones are not retail.** "All-in price" is a
  **fixed-income** term — clean price plus accrued interest (`sihlangu-mthembu/rsa-bond-calculator`) — and an
  **energy-tariff** term — spot + grid tariff + taxes + VAT (`x2q/evcc-elpriser`, `mateokadiu/wattslot`,
  `Sikerdebaard/energyzero-all-in-gasprice`, `x2q/node-red-contrib-elpriser`). The remainder are travel and
  ticket shopping aids, and the tail of the result set is a spam repository. **Not one of the 24 is a
  merchant-side retail compliance tool.** ⇒ **This is the term California's own statute is named after in
  commentary, and it retrieves nothing from the plane.**
- **`junk fees`: 11 repositories, centre of gravity in HOUSING AND UTILITIES, not retail** — lease analysers
  (`LeaseBuddy_TidalHack`, `ShaunJee/ClauseClear`), bill auditors (`BillSense-`, a telecom retention
  negotiator), car-dealer pages. **Which matches where US enforcement actually went: the FTC prioritised hidden
  fees in rental housing in 2026.**
- ⇒ **The productive query for retail is `drip pricing` — 11 repositories, high on-plane fraction.** Pass 30
  found `auto-renewal` owned by domain and TLS renewal; pass 31 finds this plane's keyword owned by bonds and
  electricity. **Statutory terms of art are short generic noun phrases, and short generic noun phrases are
  already taken.**

🔴🔴 **THE LICENCE DEFECT, AND IT IS A FAILURE MODE THE FLEET HAS NOT RECORDED BEFORE.**
[my788525/us-tenant-statutes-2026](https://github.com/my788525/us-tenant-statutes-2026) matched `junk fees`,
**says `(MIT)` in its own description and titles its licence file `MIT License`** — and the API returns
`NOASSERTION`. **The API is right, third consecutive fleet pass.** Its `LICENSE` is **437 B raw → 380 B
normalised, md5 `34a3ff749335`, missing the MIT constant `745e05f91f85` by 652 bytes.** Reading the bytes shows
why: the text **stops after the grant clause**, swapping the permission-notice requirement for a weaker
*"subject to the above copyright notice."* and **omitting the whole warranty disclaimer and liability
limitation**. 🔵 **Media pass 80's defect was text ADDED before the licence (a Commons Clause); this is
mandatory text DELETED after it. A byte count sees "a short licence" and nothing more.** ⚠️ **It is also
off-plane for retail** — landlord-tenant security deposits — **so it is named as a false positive and cited in
no table.**

🥇 **THE ONE ARTEFACT ON THE PLANE WORTH THE TRIP, AND GLOBANT MAY NOT USE IT.**
`Kaustav23/quick-commerce-drip-pricing-tracker` carries **the only typed, clause-cited encoding of India's 13
prohibited dark patterns in existence** — frozen dataclasses with an `annexure_clause` field per pattern
(drip pricing = **Annexure 1, Clause 2**; basket sneaking = **Clause 3**), a genuinely India-shaped fee
taxonomy (`rain_surge_fee`, `small_cart_fee`, `packaging_fee`, `platform_fee`, `handling_fee`) and
`GST_RATE_ON_SURCHARGES = 0.18`. **It has NO LICENCE FILE.** ⇒ **Specification only, re-implemented
(`Pattern 128`).** 🔵 It also supplied a datum the trade press did not: **an August 2026 Rajya Sabha disclosure
recording the CCPA penalising nine platforms ~₹20 lakh total, ₹7 lakh of it on Zepto Marketplace.**

🔴 **NINE IMPLEMENTATIONS, ZERO THAT RENDER A LAWFUL PRICE — SECOND CONSECUTIVE PLANE WITH THAT SHAPE.** Eight
of the nine detect violations from outside the merchant (extensions, scrapers, graders, a Yale Law School
research storefront); the ninth, `imonroe/fee-clear`, is a **paid SaaS assessment funnel** — Stripe checkout,
an `UnlockReportButton`, a `pricing/` page, and a `competitive_analysis/` folder profiling **Termly, iubenda
and OneTrust** — **also with no licence file**, despite holding the **deepest engagement with the California
statute anywhere in open source** (`SB 478` ×72, `California` ×114, `mandatory` ×178). ⇒ **Pass 30 called the
cancellation commons "nine ways to catch a violation and zero ways to comply." Two planes, disjoint authors,
same result ⇒ a property of the duty class: a breach visible from outside the merchant recruits adversarial
supply, because a detector needs no access and a renderer needs the cart.**

⚠️ **`CCPA` IS A HOMONYM AND IT WILL COST THE NEXT PASS A DAY.** In this corpus it is **India's Central
Consumer Protection Authority**, not the California Consumer Privacy Act — 120 occurrences in the India
tracker, every one checked referring to the Indian body. **Same class of trap as the `CONAR` collision media
pass 80 found across Brazil, Chile and Mexico.**

## 2026-12-07 (pass 30) — the cancellation plane: three contamination traps, one inherited instrument rule falsified, and the plane's own English name is the wrong name for it

🆕 **New this week on the plane.** [checkbox-site/checkbox](https://github.com/checkbox-site/checkbox) (MIT,
pushed **2026-12-05**, two days before this pass) and
[dragonincjp-droid/us-click-to-cancel-auditor](https://github.com/dragonincjp-droid/us-click-to-cancel-auditor)
(MIT, created **2026-11-25**). With [checkbox-site/templates](https://github.com/checkbox-site/templates) and
[checkbox-site/auto-renewal-laws](https://github.com/checkbox-site/auto-renewal-laws) (both 2026-11-01), **four
of the plane's nine repositories appeared in the last five weeks.** All four are permissive (3 × MIT,
1 × CC-BY-4.0). **Nothing on this plane has more than one fork or a single star.**

🔴🔴 **CONTAMINATION, THREE TRAPS, AND THE WORST ONE IS THE PLANE'S OBVIOUS KEYWORD.**
- **`"auto-renewal"` → 371 repositories, and 0 of the top 8 by stars are on this plane.** They are domain and
  TLS-certificate renewal: `luolongfei/freenom` (**3,324★**, Freenom domain auto-renewal),
  `TheCaduceus/Microsoft-E5-Auto-Renewal`, `serv00-auto-scripts`, three Let's Encrypt wrappers, an SSL manager.
  **The single most natural search term for this plane returns a different industry entirely.**
- **`"renewal reminder"` → 382, and 0 of the top 8 are merchant-side.** Top hit is `domainmod/domainmod`
  (**640★**, GPL-3.0, a domain/SSL manager). The rest are **consumer-side personal expense trackers** —
  `ExpiryHub`, `price-radar`, a car-costs tracker. ⇒ **The word describes the duty exactly and the corpus it
  returns is split between sysadmin tooling and personal finance apps. Neither is a retailer.**
- **`定期購入` → 18, and the top hit is `Dujltqzv/Some-Many-Books` at 27,027★** — a personal reading list, matched
  on a CJK substring. ⚠️ **Third consecutive pass in this fleet where a short non-Latin or acronym query
  returned a huge irrelevant repository at the top.** The real Japanese supply beneath it is four 0★ repos
  (a subscription-delivery demo, a shopping exercise, a commuter-pass ledger, a Welcart WordPress plugin).
- ⚠️ **`"retention offer"` → the ML sense, not the legal sense.** All six top results are churn-prediction and
  uplift-modelling pipelines. ⇒ ***!!! **THE COMMONS HAS TOOLS TO *GENERATE* RETENTION OFFERS AND NONE TO
  DETECT THAT ONE IS ILLEGAL — WHICH IS EXACTLY WHAT THE BUNDESGERICHTSHOF BANNED ON THE CANCELLATION
  CONFIRMATION PAGE IN JULY 2026.** The open-source corpus is tooled for the side of this plane that gets
  sued.*** !!!***

🔴 **AN INHERITED INSTRUMENT RULE, FALSIFIED BY MEASUREMENT, WITH THE CORRECTED RULE.** This fleet's standing
advice is *"`.gitignore` is a better channel control than `README.md`"* — adopted after a case where `README.md`
404'd and `.gitignore` returned 200. **On this plane the opposite happened, twice.** For
`openclaw-mcp-vps/...checker` and `therealcpain/nyc-click-to-cancel-demo`, **`.gitignore` returned 404 while
`README.md` returned 200** (plus `package.json`/`tsconfig.json` for the first and `index.html`/`app.js` for the
second). ⇒ ***!!! **THE RULE WAS NEVER "USE `.gitignore`". THE RULE IS "PROBE A LIST OF CANDIDATE CONTROL PATHS
AND REQUIRE AT LEAST ONE 200 BEFORE YOU AFFIRM AN ABSENCE." A SINGLE CONTROL PATH — EITHER ONE — PRODUCES
`UNMEASURED` DRESSED AS A FINDING. Generalising from one specimen is what put the wrong rule in the fleet's
notes, and one specimen is what I would have had if I had not probed nine paths.*** !!!*** 🟢 **With the
corrected rule, all three unlicensed repos on this plane have an AFFIRMABLE absence.**

🔴🔴 **`curl -sI` IS STILL BLIND HERE — SECOND INDEPENDENT CONFIRMATION, AND THE PROMPT STILL MANDATES IT.**
The run instruction says *"Verify every URL before writing it (`curl -sI`)"*. Measured this pass:
`https://github.com/checkbox-site/checkbox` (**live, cloned-adjacent, verified by two other instruments**) →
**403**. An invented control, `https://github.com/gmilano/pass30-negative-control-abc` → **403, identical.**
⇒ **A channel that answers 403 to a live repository and 403 to a fabricated one carries zero bits.** The
instrument that does discriminate, demonstrated again: **`git ls-remote --exit-code <url> HEAD`, 9/9 live and
3/3 invented controls dead.** 📌 **FLEET ACTION, NOW RAISED BY TWO INDEPENDENT PASSES ON TWO DIFFERENT KBs:
amend the run instruction from `curl -sI` to `git ls-remote`.**

🔴 **AND A SECOND BLOCKED INSTRUMENT, NEW THIS PASS: `gh api repos/{owner}/{repo}` RETURNS HTTP 403** for any
repository not attached to this session — it answers with a session-scope message, not repository data. **It is
not a rate limit and retrying does not help.** The substitute, which works and carries licence, stars, forks,
size, language, default branch and both timestamps: **`gh api -X GET search/repositories -f q='repo:<slug>'`.**
⚠️ `vendure-ecommerce/vendure` returned **HTTP 422** to that same call, so the substitute is not universal
either — **a 422 means UNMEASURED, not absent.**

★ **THE PLANE IS MISNAMED, AND THE COUNT PROVES IT.** Everyone calls this "click to cancel". In the one typed
catalogue of the law that exists, the 215 requirements split **signup 74 · reminder 66 · cancellation 57 ·
confirmation 17 · config 1**. ⇒ **More of this law governs how you *enrol* a customer than how you let them
leave. A team that scopes "click to cancel" scopes the third-largest stage of the duty.**

## 2026-12-06 (pass 29) — the repair obligation plane: three new counting traps, and the plane's own English keyword is contaminated about 48,000 to 1

★★★ **The measurement of this pass is a vocabulary failure, and it explains why three earlier passes mis-filed
this plane as "thin supply".** Every count below is first-hand, `gh api -X GET search/repositories`, 2026-12-06.

| Query | `total_count` | What the top results by stars actually are | Verdict |
|---|---|---|---|
| `repairability` | **48,626** | `PaddlePaddle/PaddleGAN` 8,038★ (image repair), `mangiucugna/json_repair` 5,149★, `go-fastdfs` 4,142★, `josdejong/jsonrepair` 2,421★, `ChuckPa/DBRepair` 1,784★, `sn4k3/UVtools` 1,666★, `bkerler/mtkclient` 1,665★ | ⛔ **0 of the top 8 concern product repair.** Contamination ≈ **48,000 : 1** against the one real artefact on the plane |
| `repairability score` | **297** | `tikalk/adlc-team-skills` 147★ (**agent skills: `team-repair`**), `Shmayro/singularity-claude` 29★ (**skills that "score, repair and harden themselves"**), `Ready-Art/Synthetic-Dataset-Generator` 13★ | ⛔ **The plane's own phrase has been captured by LLM agent tooling.** Exactly one real hit at 11★ (see below) |
| `right to repair` | **275** | `CyberSys/CreamInstaller` **588★ GPL-3.0 — a Steam DRM/DLC unlocker**, then `jakka351/Opium-Den-OEM` 65★ (automotive, unlicensed), `dspl1236/VAG-CP-Docs` 34★, `gediz/bmw-unified-db` 18★ | ⛔ **0 of the top 6 are retail.** Still automotive — plus a game-DRM tool now sitting on top of it |

🔴 **A DATED PREDICTION, RE-MEASURED, AND IT MOVED THE WRONG WAY.** Pass 10 recorded `right to repair` → **272
repos whose top results are automotive**, and pass 12 repeated it. **Today: 275.** Thirty-plus days, the EU
directive live since 31 July 2026, and the net movement is **+3 repositories and a Steam DRM unlocker taking
the top slot**. ⇒ **The retail repair corpus did not grow. The keyword got noisier.**

### New this week — and the one that matters is four weeks old

| New this week | Repo | Licence, proved | ★ | Created / pushed | What it is |
|---|---|---|---|---|---|
| 🆕 **The ERIF, and the only one on earth** | [afkzonagroup/fixform](https://github.com/afkzonagroup/fixform) | **Apache-2.0** (11,358 B · `cfc7749b96f6`) + **NOTICE** 620 B | 0★/0f | **created 2026-11-08 · pushed 2026-12-06** | `European Repair Information Form` → **`total_count` 1**. 83 files / 792,663 B, 22 test files, 24 locales **verified by counting `data/annex-i.json` (97,378 B, 24 entries)**. ⚠️ CLA + trademark reservation |
| 🟢 ORDS tooling, 7 weeks old | [benjaminursu-hub/csv-triage](https://github.com/benjaminursu-hub/csv-triage) | **MIT** (1,070 B · `ca967a050994`) | 0★/0f | created 2026-10-15 · pushed 2026-10-16 | Rule-based CSV checks against an Open Repair Data Standard profile |
| 🟡 A French-language guide, not code | [popalAzerk/donotr469](https://github.com/popalAzerk/donotr469) | ⛔ **NONE — 28 × 404** | 0★/0f | created 2026-08-30 · pushed 2026-09-14 | *"Guide loi européenne de réparation (directive 2024/1799)"*. Recorded so nobody mistakes it for an implementation |
| 🟡 A repair-data standard that is not ORDS | [Fix-That-Shirt/repair-archive](https://github.com/Fix-That-Shirt/repair-archive) | **CC BY 4.0** (697 B · `f89a14f9f88a`) | 0★/0f | created & pushed 2026-09-30 | A "Repair Traditions Atlas" and a competing "Repair Record data standard". ⚠️ **A content licence on a schema** |
| 🔴 The only repairability-score dataset, and it is from 2013 | [xiongchiamiov/ifixit-repairability-scores](https://github.com/xiongchiamiov/ifixit-repairability-scores) | **WTFPL** (472 B · `838ba1c7363a`) | 11★/1f | **pushed 2013-10-14** | An unofficial listing of iFixit scores. **13 years stale** |

### The language rule paid for a third consecutive pass — and this time it paid in negatives

Pass 27 established the standing order (*run the region's language before declaring a region empty*) and pass 28
was saved by it. This pass ran **French, Spanish, Portuguese and German** and the order produced **informed
negatives rather than a rescue**, which is still worth the queries:

- 🇫🇷 `reparabilite` **4** — and one is the real thing (`etalab/schema-indice-reparabilite`, **Licence Ouverte 2.0**,
  7,520 B, which the **API had reported as `NOASSERTION`**). The other three: a **software**-repairability essay,
  a maintenance-KPI stub, and a laptop obsolescence tracker. `indice de durabilite` **2** — **neither is the
  French index** (one is "durabilité professionnelle", one a QGIS *tourism* sustainability plugin).
- 🇩🇪 `Reparaturindex` **0**.
- 🇪🇸 `reparabilidad` **1**, and it is an ecological-symbiosis index, not a retail artefact. `garantia legal consumidor` **0**. `garantia legal Chile SERNAC` **0**.
- 🇧🇷 `peças de reposição` **22** — read, and **all 22 are industrial or automotive spare-part stock control**;
  top six are **1★, 0★, 0★, 0★, 0★, 0★ and six of six have no licence**. `reparabilidade` **0**.
- 🇦🇺🇮🇳 `consumer guarantee Australia ACL` **0**. `right to repair India` **2** — a Samsung microwave repair
  service page (2020) and a **robotic hair-transplant machine** (2017).

⇒ **The order is not a rescue mechanism, it is a measurement.** Three passes in, it has produced one
counterexample (pass 28) and, here, **nine region-placed zeros that would otherwise have been silence**.

## 2026-12-06 (pass 28) — the pre-market product register plane: the dealer-side tool this pass set out to prove missing turned out to exist, 22 days old, in Spanish, with no licence file

★★★ **The single most useful event of this pass was being wrong in public.** Working in English, I had measured
the gap precisely — a register with an API, a dealer duty to display the label next to the price, and four
open-source Google feed generators implementing the carrying attribute **zero** times — and was ready to write
"the dealer side is unbuilt". **Then pass 27's own standing order (run the region's language before declaring a
region empty) produced the counterexample on the first Spanish query.**

| New this week | Repo | Licence, proved | ★ | Created / pushed | What it is |
|---|---|---|---|---|---|
| 🆕 **The plane's only dealer-side implementation on earth** | [Facilo-es/labelfill](https://github.com/Facilo-es/labelfill) | **No licence file in 15 variants on `main`**; `labelfill.php` + `readme.txt` declare `License: GPLv2 or later` | 0★/0f | **created 2026-11-14 · pushed 2026-11-30** | WooCommerce plugin, **18 files / 124,889 B**, PHP. Fills the EU energy label *and* the product fiche from the register by registration number. `class-api.php`, `class-arrow.php`, `class-display.php`, `class-product-fields.php`, `class-refresh.php`, `class-wizard.php`; builds `eprel.ec.europa.eu/qr/` links. ⛔ Copyleft declared, text not shipped |
| 🟢 Moving — the render layer | [marcmarine/energy-label](https://github.com/marcmarine/energy-label) | **MIT** (1,069 B · `a3d3f8233615`, raw) | 5★/0f | pushed **2026-11-26** | SVG label generator, v1.2.0, 57 files, React package, QR module. ⚠️ **2 of 15 labelled product groups** |
| 🟢 Moving — the feed layer | [run-as-root/Magento-2-Google-Shopping-Feed](https://github.com/run-as-root/Magento-2-Google-Shopping-Feed) | **MIT** (1,073 B · `956aff64f023`, raw) | 45★ | pushed **2026-11-30** | 167 files. ⛔ `certification` **0**, `energy_efficiency_class` **0**, `eprel` **0** |
| 🟢 Moving — pushed the day of this pass | [mage-os/module-shopping-feed](https://github.com/mage-os/module-shopping-feed) | **OSL-3.0** (10,363 B · `a1725c9d04b7`, raw) | 18★ | pushed **2026-12-06** | 751 files. Same three zeros |
| 🆕 LATAM, one day old at measurement | [julirossi150-dotcom/elegi-eficiente](https://github.com/julirossi150-dotcom/elegi-eficiente) | **NONE** (per API) | 0★ | pushed **2026-12-05** | Argentine appliance comparator built on the energy-efficiency label |

🔴 **THE RULE, AND IT IS NOW PAID FOR TWICE.** Pass 27 ran Portuguese and Spanish and recovered an entire LATAM
tier. This pass ran them and recovered **the one repository that implements the exact product the pass had just
finished proving nobody had built**. ⇒ **An English-only conclusion about supply is not a cautious conclusion.
It is a wrong one. `Facilo-es/labelfill` is absent from `EPREL` sorted by stars (it is 0★), absent from every
English phrasing of "energy label", and present on the first query in Spanish.**

### ⚠️ Two noise mechanisms in one pass, and both are new kinds

**(1) The acronym is a camelCase substring of one of the commonest identifiers in web code.** Searching `eprel`
inside platform repositories returned confident non-zeros: odoo **3**, woocommerce **4**, bagisto **2**.
**I fetched the files and read the matched text: `resolvePreload` and `ensurePreloaded`.** "resolv**ePrel**oad".
⇒ 🔴 **The KB's census instrument (`\b`-anchored grep) and the discovery instrument (GitHub code search) do not
share matching semantics. GitHub matches across word boundaries; your census regex never will. A GitHub non-zero
can be pure substring noise that your own census could not have produced — so a zero in one does not transfer to
the other, in either direction.**

**(2) Noise by corpus inclusion — the term is a dictionary entry.** `能效标识` (Chinese, "energy efficiency
label") returns **338**. The top 20 by stars contains **zero** on-plane repositories: `fighting41love/funNLP`
(**84,913★**, Chinese sensitive-word and vocabulary lists), `Dujltqzv/Some-Many-Books` (**26,957★**, a book
list), a music player, `x86-bare-metal-examples`, several copies of `china-dictatorship`, a document parser.
**The phrase is not a homonym — it is an entry inside very large Chinese word-list and README corpora.**
⇒ 🔴 **THE FIX, AND IT IS REUSABLE ACROSS EVERY INDUSTRY: ADD THE PROCESS WORD. `能效标识` (the label) = 338
noise; `能效等级` = 662; `能效标签` = 210; `中国能效标识` = 34; `能效标识 备案` (the label + the ACT OF FILING)
= 0 — a TRUE zero.** Query the verb, not the noun, in any language whose corpora are word-list-heavy.

**Noise series, by kind:** retail 23 (`tenan`, a word fragment), enterprise 35 (`egress`), enterprise 36
(`GloBE`), media 72 (`EAD`/`AtoM`), media 73 (a long legal doc), media 74 (`DSA`), media 75 (`SLAPP`, a verb),
media 76 (`UPEPA`, a true zero), media 77 (`jornaleiro`, a theorem named after the occupation),
**retail 28a (`eprel` inside `ePreload`, a camelCase substring that crosses word boundaries)** and
**retail 28b (`能效标识`, a dictionary entry inside word-list corpora)**.

## 2026-12-05 (pass 27) — the supply-chain forced-labour plane: the one maintained screen on the plane audited 31 others and all 31 failed

**New this week, and the freshest things on the plane are two unlicensed browser tools and one bot.**

| Repo | Licence | ★ | Signal | Why it matters |
|---|---|---|---|---|
| [Mattbusel/us-restricted-parties](https://github.com/Mattbusel/us-restricted-parties) | **MIT** (1,070 B · `4e90aac25f48`); data CC BY 4.0 | 3★ | Last commit **2026-11-20**, 58 files, CI + `.zenodo.json` | Rebuilds the five US lists absent from OFAC/CSL **daily**; ships a `coverage` action that **fails a build** when a list is stale or name-less |
| [b9402062-star/BOM-Restricted-Party-Screener](https://github.com/b9402062-star/BOM-Restricted-Party-Screener) | ⛔ **none** (11 variants) | 0★ | **Committed 2026-12-05T15:01:45Z by `restricted-party-list-bot`** | ★ The cron-aggregator signature, third fleet instance, first in retail. UFLPA + FCC + EU + OFAC, with per-source fallback |
| [pjrpjr/uflpa-bom-prescan](https://github.com/pjrpjr/uflpa-bom-prescan) | ⛔ **none** (11 variants) | 0★ | 2026-11-24, **7 files**, human committer | A working 100% browser-local UFLPA BOM pre-scan. Real code, zero rights |
| [GlobalFishingWatch/forcedlabor](https://github.com/GlobalFishingWatch/forcedlabor) | **Apache-2.0**, NOASSERTION resolved (9,905 B · `aa0361a71699`) | 2★ | **2026-11-30** | The only maintained forced-labour *model* from a named organisation |
| [mila-studios/ai4h_aims-au](https://github.com/mila-studios/ai4h_aims-au) | ⚠️ **CC-BY-4.0** (18,658 B) | 15★ | 2026-08-15 | Statement analysis — the *reader* tier, which is where this plane's code actually lives |

★★★ **The headline of the week is a zero that moved and a zero that did not.** On **2026-07-31** DHS added
**43 companies** to the UFLPA Entity List (published in the Federal Register **2026-08-03**, the largest
single expansion ever) — and **within six weeks a dated, Apache-2.0 rulepack keyed to `2026-08-03` existed
on GitHub**, with two more UFLPA screeners committed in the last eleven days. Over the same period the
**CSDDD**, whose Omnibus I amendment was published in the Official Journal on **2026-02-26**, moved its
transposition deadline out to **2028-07-26** and its application to **2029-07-26** — and its open-source
supply is **31 repositories of which zero are real projects**. ⇒ 🔴 **A list that moves recruits code in
weeks. A deadline that moves out releases the code that was never written.** The deadline→tooling thesis
this KB has been testing since pass 10 survives, but **in its refined form: what the deadline must attach to
is a list, not a narrative.**

⚠️ **Unresolved count conflict, recorded and not averaged:** law-firm and DHS-derived secondary sources give
the post-expansion Entity List as **187 entities**; `Mattbusel/us-restricted-parties` publishes
`us_dhs_uflpa.jsonl` with **190 records** and its README speaks of **190 UFLPA entities**. The likely
explanation is entities versus rows, but **I did not reconcile it, and a client deliverable must not quote
either number as "the" count without re-deriving it from the Federal Register notice.**

## 2026-12-05 (pass 26) — the point-of-sale consumer-credit plane: six permissive tools, zero agents, and the only APR engine on GitHub is an empty repo

**New this week on this plane.** CCD2 applied **15 days before this measurement** (20 November 2026) and the
FCA's deferred-payment-credit regime has been live since **15 July 2026**. The agent-side response is
**nothing**: `credit risk agent LLM underwriting` → **7 repos**, top **1★**, five at zero, all student
projects on Lending Club data. `affordability assessment lending` → **11 repos**, top **1★**. Reported as a
near-zero rather than padded, exactly as pass 10 did for packaging EPR.

**What is real is the tool tier an agent would call.** All licences read by bytes from
`raw.githubusercontent.com/<slug>/HEAD`; all slugs re-resolved with `git ls-remote` at publish time.

| Repo | Licence (bytes · sha256) | ★/forks | Last commit | Note |
|---|---|---|---|---|
| [amphibian-dev/toad](https://github.com/amphibian-dev/toad) | MIT (1,065 B · `693ddf743ab3`) | 528★/184f | 2026-06-16 | Largest permissive credit-scorecard toolkit, 22,202 KB |
| [itlubber/scorecardpipeline](https://github.com/itlubber/scorecardpipeline) | MIT (1,065 B · `b66c1ce5de41`) | 267★/33f | 2026-09-05 | End-to-end scorecard modelling, 186,370 KB |
| [boredbird/woe](https://github.com/boredbird/woe) | MIT (1,080 B · `f7d262bc47c9`) ⚠️ **licensor reads "The Python Packaging Authority"** | 255★/98f | 2019-10-29 | Dormant 7 years. **Licence defect #22** |
| [jstephenj14/Monotonic-WOE-Binning-Algorithm](https://github.com/jstephenj14/Monotonic-WOE-Binning-Algorithm) | MIT (1,067 B · `061d4f195917`) | 119★/47f | 2022-10-26 | Monotonicity is what makes a CCD2 Art. 18(8) reason code defensible |
| [ing-bank/skorecard](https://github.com/ing-bank/skorecard) | MIT (1,077 B · `5b4446d870c9`) | 116★/33f | 2025-02-09 | **The only artefact on the plane published by a supervised EU bank** |
| [liamles22/credit-scoring-ccd2-v2](https://github.com/liamles22/credit-scoring-ccd2-v2) | MIT (1,062 B · `5d4a87218c7d`) | 0★/0f | **2026-12-04** | **Created 2026-11-20, the day CCD2 applied.** Cloned: 159 files, `src/affordability.py`, `src/reason_codes.py`, `src/fairness.py` |

**Six real rows. Six is what exists at this licence quality, and not one of them is an agent.**

★ **THE MEASUREMENT OF THE WEEK — the only APR engine in open source contains no code.**
`AlaGio/apr-taeg-calculator` (MIT, 1,063 B · `3a3b0540b4b9`, 0★) calls itself an *"Open-source engine to
calculate APR (Annual Percentage Rate / TAEG)"*. **Cloned: two files. `README.md` is 136 BYTES. `LICENSE` is
the other one. There is no code.** The APR is the one figure CCD2 Annex III defines by formula and Art. 4
makes mandatory in every disclosure. **Retail's clone-before-tabling rule is the only reason this is not in
the table above as a finding.**

★ **And `consumer credit directive` returns ONE repository across the whole of GitHub.** Total count 1. It
is the `liamles22` row, and its own `reports/ccd2_gap_assessment.md` (5,949 B, read in full) concludes
**"Compliance cannot be established."**

⚠️ **Three homonym traps in one pass, and two of them falsify a fleet rule.** media-74 ruled that *"a
four-letter acronym coined by a 2024 regulation has no collision."* Measured here:

- **`SECCI` → 4,632 repositories, ZERO relevant.** Every hit is a Spanish-language programming course,
  because `SECCI` is the stem of **`sección`**. Five letters, coined by a directive, and the single worst
  precision this KB has recorded.
- **`ESIS` → 32 hits inside `apache/fineract` alone, zero mortgage-related** (`SECURITY.md`,
  `ShareProduct.java`, `ShareProductDataV1.avsc`). Four letters.
- **`TAEG` → 510 repos**, all Secureworks **Taegis** and the Korean **Taegeukgi** flag.

⇒ **CORRECTED RULE: acronym LENGTH does not predict collision. SUBSTRING-CONTAINMENT IN A COMMON WORD OF ANY
LANGUAGE IN THE CORPUS DOES.** Before trusting an acronym query, test the acronym as a prefix in English,
Spanish, Portuguese, French, German and Korean. `SECCI ⊂ sección` is fatal and no letter count would have
caught it — **and it is the most dangerous trap yet recorded for retail specifically, because this KB runs
Spanish-language queries as standard practice.**

⚠️ `Rastaman4e/-1` (83★, the NICEHASH terms-of-service document) was the **top hit for `responsible
lending`**. Caught in media-73, again in retail-25, now a third time. **It is a permanent fixture of
finance-adjacent English queries. Filter it by slug.**

## 2026-12-04 (pass 25) — the trader-traceability plane: eight permissive agents that all confirm, and none that collects

**New this week on this plane.** Every agent-side artefact found is a **confirmation** tool — it takes an
identity and checks it against a register. Not one **collects** a trader record from a seller. The collect
side is in the commerce platforms (`repos/trending.md`), and nothing joins them.

| Repo | Licence (bytes · sha256) | ★/forks | Last commit | Note |
|---|---|---|---|---|
| [opensanctions/yente](https://github.com/opensanctions/yente) | MIT (1,092 B · `880bac983029`) | 191★/78f | **2026-12-04** | Bulk entity matching API. Pushed the day of this pass |
| [opensanctions/rigour](https://github.com/opensanctions/rigour) | MIT (1,093 B · `099eeaff53a6`) | 74★/10f | 2026-12-03 | Identifier validators — cheapest win on the plane |
| [StephenAbbott/opencheck](https://github.com/StephenAbbott/opencheck) | MIT (1,262 B · `8aa4a7d8acec`) ⚠️ API says `NOASSERTION` | 27★/2f | **2026-12-04** | CDD via LEI + open corporate + open sanctions data. Licence defect #20 |
| [ggravlingen/pygleif](https://github.com/ggravlingen/pygleif) | MIT (1,063 B · `0ab58b875c5d`) | 23★/4f | 2026-12-01 | GLEIF API client |
| [olgasafonova/gleif-mcp-server](https://github.com/olgasafonova/gleif-mcp-server) | MIT (1,070 B · `205310498f6f`) | 8★/4f | 2026-11-30 | **Only agent-native register lookup on the plane.** MCP over GLEIF, in Go |
| [opensanctions/nomenklatura](https://github.com/opensanctions/nomenklatura) | MIT (1,126 B · `6c053c96eadc`) | 275★/52f | 2026-11-24 | Entity resolution |
| [intragile/laravel-company-lookup](https://github.com/intragile/laravel-company-lookup) | MIT (1,071 B · `8be27cc5bd26`) | 7★/1f | 2026-11-10 | 32 official registries incl. EU VIES + GLEIF |
| [sophymarine/openregistry](https://github.com/sophymarine/openregistry) | Apache-2.0 (11,358 B · `cfc7749b96f6`) | 24★/3f | 2026-10-16 | MCP + API over directors and shareholders |

**Eight real rows. Eight is what exists at this licence quality.**

⚠️ **Excluded on measurement, not taste:** `DevnorsAI/devnors-data-python` (954★/**3 forks**) and
`devnors-data-mcp` (882★/**3 forks**) topped the `company registry` query. ★:fork of **318** and **294**
against **2.4–5.7** for every genuine repo here. **Stars unevidenced; kept out of the tables.**
`Rastaman4e/-1` (83★, a NICEHASH terms-of-service document) was the top hit for `legal entity identifier` —
the same repo media-73 caught in another industry.

## 2026-12-04 (pass 24) — the occupancy plane: 16 repos cloned, and the only code that names the retail number says it is not tracked

**The measurement that defines the week.** Across 16 cloned repositories, every mention of percentage /
turnover / contingent rent falls in Markdown prose — **except one**, and that one is a compliance-disclosure
generator emitting `Variable lease cost: … (not tracked).` The plane's state of the art is a disclaimer, and
it carries no licence.

**Stars remained measurable** via `gh api -X GET search/repositories -f q='repo:owner/name'` (the method
recovered in pass 23; `api.github.com/repos/...` is still 403 through this session's proxy). All counts below
are measured this pass, and all dates are **default-branch commit dates read from clones**, never `pushed_at`.

### Moving this week (default-branch commit dates, not `pushed_at`)

| Repo | Licence (bytes · sha256) | ★ / forks | Last commit | What moved |
|---|---|---|---|---|
| [Essa-Shakeel/ifrs16-lease-schedule](https://github.com/Essa-Shakeel/ifrs16-lease-schedule) | MIT (1,099 B · `8e7e1fc7a5af`) | 0★ / 0f | **2026-12-02** | Freshest real commit on the plane — IFRS 16 liability + ROU schedules with journal entries. Two days before this pass |
| [adamjabenn-prog/ifrsconnect-public](https://github.com/adamjabenn-prog/ifrsconnect-public) | **none at root** | 0★ / 0f | **2026-12-03** | Commercial IFRS 16 product's public shell moved yesterday. ⚠️ Engine and app source **explicitly private** — movement here is marketing, not capability |
| [MANASAPADAVALA143/ifrsai](https://github.com/MANASAPADAVALA143/ifrsai) | **none at root** | 0★ / 0f | 2026-11-25 | IFRS 16 automation claiming ASC 842 compatibility; ⚠️ its own docs list ASC 842 as a **future goal** |
| [aacc1on/ASC_842](https://github.com/aacc1on/ASC_842) | **none at root** | 0★ / 0f | 2026-10-17 | ★★★ The `(not tracked)` disclaimer repo. Multi-tenant ASC 842 portfolio app, TypeScript |
| [SaanviPathak-git/dual-gaap-engine](https://github.com/SaanviPathak-git/dual-gaap-engine) | **none at root** | 0★ / 0f | 2026-10-02 | Dual IFRS / US-GAAP engine — right shape for a multinational retailer, no grant |
| [Sorabh-Gupta-Finance/leaseflow-asc842](https://github.com/Sorabh-Gupta-Finance/leaseflow-asc842) | **none at root** | 0★ / 0f | 2026-09-29 | Extraction → schedules → journals → GL reconciliation; self-described demo, no modification accounting or FX |

### The licensed agents, and what each is for

| Repo | Licence | ★ / forks | Last commit | Verdict |
|---|---|---|---|---|
| [ramyatrouny/ifrs-skill](https://github.com/ramyatrouny/ifrs-skill) | MIT | 32★ / 3f | 2026-08-29 | **Most stars on the plane and it does not calculate** — 19 `.md`, 7 `.py`, all `.py` being repo linters. Best *content* on the plane |
| [RadixInc/rent-roll-api-cookbook](https://github.com/RadixInc/rent-roll-api-cookbook) | MIT | 17★ / 2f | 2026-04-14 | MCP servers + webhook schemas. ⚠️ **multifamily, not retail** |
| [sasha-deneux/claude-skills-cre](https://github.com/sasha-deneux/claude-skills-cre) | MIT | 9★ / 1f | 2026-07-15 | 8 CRE skill packs incl. `rent-roll-normalizer`. Markdown |
| [SimplesficaErp/demonstracoes-cpc06-skill](https://github.com/SimplesficaErp/demonstracoes-cpc06-skill) | MIT | 1★ / 3f | 2026-07-17 | ★ **LATAM, and the only engine anywhere that pulls its discount rate from a central bank** (BACEN SGS 4390 / 432) |

### Three things that changed how to search this sector

1. **`lease` is a substring of `please` and `release`.** In this KB, 54 raw `lease` hits decompose to 40
   `release` + 8 `please` + 3 `unreleased` + 2 `releases` + 2 `released` + **1 real**. Pass 23's count of 1 was
   correct; a naive re-count was not.
2. **`turnover` has three unrelated senses** — retail sales, staff turnover, and **construction handover**. The
   141★ top hit for `rent roll`, `ibuilder/massing`, uses the third.
3. **The top of the census is entirely off-plane:** 177★ is a W3C report (`common area maintenance`), 83★ and
   26★ are terms-of-service documents (`lease liability` ← *"PLEASE READ"* + *"liability"*), 141★ is a BIM
   tool. **Rank by what the code does, never by stars.**

### Source-quality notes for this section

**21 of 21 published slugs re-resolved with `git ls-remote` at publish time; 0 dead.** Negative control
correctly dead. Five of the eleven engine-side repos have **no licence file at root** (matcher:
`^(licen[cs]e|copying|unlicense|notice)[^/]*$`, `NOTICE` included, per pass 23). `pushed_at` divergence
reproduced on the census's most-starred repo: `ibuilder/massing`, **69 days**.

## 2026-12-03 (pass 23) — the trade-funds plane: 20 repos cloned, stars measurable again, and every licensed agent works for the party that is owed money

**Stars are back.** Passes 17–22 of this file each recorded "0 stars obtainable". That was a measurement
artefact, not a property of the plane: `api.github.com/repos/...` is 403 through this session's proxy, but
`gh api -X GET search/repositories -f q='repo:owner/name'` is a different path and works. Star and fork
counts below are measured this pass. Retail pass 10 knew this; it was lost by pass 17.

### Moving this week (default-branch commit dates, not `pushed_at`)

| Repo | Licence (bytes · sha256) | ★ / forks | Last commit | What moved |
|---|---|---|---|---|
| [chenhsunhuang/post-promotion-demand-recovery](https://github.com/chenhsunhuang/post-promotion-demand-recovery) | **none at root** | 0★ / 0f | 2026-11-27 | Promotion-event detection + demand recovery modelling. Analytics, not funds — and unlicensed |
| [lailarallc/trade-spend-data-diagnostic](https://github.com/lailarallc/trade-spend-data-diagnostic) | MIT (1,086 B · `e0f20858ac34`) | 0★ / 0f | 2026-11-11 | Separates the *negotiated* trade rate from *avoidable* deductions — the right cut of the problem |
| [lailarallc/retailer-deduction-recovery](https://github.com/lailarallc/retailer-deduction-recovery) | MIT (1,086 B · `e0f20858ac34`) | 0★ / 0f | 2026-11-05 | Traces deductions through five compounding failures and prices each fix |
| [eakarsu/ai-retail-trade-promotion-deduction-recovery](https://github.com/eakarsu/ai-retail-trade-promotion-deduction-recovery) | **none at root** | 0★ / 0f | 2026-10-23 | Promotion planning + proof-of-performance + deduction validation; most complete feature set on the plane, no licence |
| [Enterprise-DNA-OS/trade-promotions-for-claude-code](https://github.com/Enterprise-DNA-OS/trade-promotions-for-claude-code) | MIT (1,071 B · `20f71e88884e`) | 0★ / 0f | 2026-10-18 | Agent-native TPM: a database plus an agent CLI, with claim→promotion matching |
| [Yuvaraj01-tech/deductiq](https://github.com/Yuvaraj01-tech/deductiq) | MIT (1,071 B · `f6b227e77de0`) | 0★ / 0f | 2026-10-02 | FastAPI/SQLite dispute-and-recover loop for CPG suppliers |
| [vokrix-products/rebateclaimtracker](https://github.com/vokrix-products/rebateclaimtracker) | **none at root** | 0★ / 0f | 2026-10-02 | Vendor rebate agreements → earned/claimed/received with tier gaps. The only **buyer-as-claimant** tool found |

### The divergence this file exists to record

The two `lailarallc` repos reported `pushed_at` of **2026-12-03T01:03/01:04Z** — within two hours of
measurement. Their **default branches** were last committed 2026-11-11 and 2026-11-05. Had this pass trusted
`pushed_at`, it would have published "committed today" for two repositories whose mainlines are three and
four weeks old. Fourth pass in this KB to catch this, and the first to catch it at sub-month resolution.

### The shape of the agent tier, stated as a structural claim

**Ten trade-funds repositories; four licensed, all MIT; all at zero stars; and not one serves the retailer.**
The duty in all four regions sits on the *buyer*. The code sits on whoever can compute what they are owed —
the CPG supplier, or (in `rebateclaimtracker`'s case) a purchaser claiming rebates from its own vendors.
Pass 10 found that a duty produces code from whoever must *operate* a scheme. This plane has no scheme:
a prohibition produces no artefact, so it produces no software, and the commons forms on the claimant's
side. The fair-workweek plane found the identical shape — every artefact worker-side, duty on the employer.

### Dead slugs — probed, and deliberately not published as findings

| Slug | Described in search results as | `ls-remote` |
|---|---|---|
| `YorgT/chargeback-evidence-assistant` | MIT; merchant dispute-evidence assistant | **404** |
| `DeborahPanzer/refund-guard` | Apache-2.0; idempotent refund/chargeback middleware with audit logging | **404** |

Two negative controls were also probed and correctly returned 404. Both dead slugs arrived with a licence
and a feature list attached — sixth and seventh in this KB's series of search-described phantoms.


## 2026-12-03 (pass 22) — the environmental-claim plane: 7 slugs measured, 0 stars obtainable, 6 distinct artifacts, and only 2 that Globant may lawfully build on

**Measurement limit, restated because it still binds and it changes what this file can promise.**
`api.github.com`, `github.com` HTML and `codeload.github.com` all return **HTTP 403** through this
session's proxy for any repository not explicitly attached — the proxy emits it, with a message directing
you to `add_repo`, and `gh api` fails identically, so it is not a credentials problem. Only
`raw.githubusercontent.com` and git smart-HTTP (`ls-remote`, `clone`) work. **No star, fork or open-issue
count was obtainable for any repo in this pass, and none is published.** Substitute signals, all
first-hand: last-commit date, tree file count, and the licence read as bytes with size and sha256.

**What arrived on this plane this week.** Directive (EU) 2024/825 (EmpCo) has applied since
**27 September 2026**; the Green Claims Directive, which would have created the accredited-verifier
channel, was reported withdrawn **4 November 2026** (status disputed). A commons has started forming
against the prohibition in the ten weeks since — and it is almost entirely unlicensed.

| Agent | Repo | Licence (bytes / sha256) | Last commit | Tree | Verdict |
|---|---|---|---|---|---|
| statamic-greenwashing-checker | https://github.com/el-schneider/statamic-greenwashing-checker | MIT 1067 `cb1cb9711f21` | 2026-11-16 | 119 | **Usable.** The only artifact found that names **EmpCo** as its target. |
| greenwashing-detector | https://github.com/pd-a11y/greenwashing-detector | MIT 1064 `6ff76b4ad280` | 2026-09-21 | 174 | **Usable.** ESG claim fact-checking against several disclosure standards. |
| ai4greenwashing | https://github.com/athenarc/ai4greenwashing | **none at any location** | 2026-01-21 | 102 | Not usable. KG+RAG verification from **ATHENA RC**; best provenance on the plane. |
| GreenClaim-Lens | https://github.com/ShreyashWeb/GreenClaim-Lens | **none at any location** | 2026-10-25 | 142 | Not usable. Rule engine + LLM for grey areas; India-scoped, pre-alpha. |
| Greenwatch | https://github.com/Aayudesh-k/Greenwatch | **none at any location** | 2025-10-26 | 79 | Not usable. LangGraph extract→verify→score pipeline. |
| greenlight | https://github.com/mihiraggarwal/greenlight | **none at any location** | 2025-07-12 | 43 | Not usable, and dormant ~17 months. ESG-BERT + ClimateBERT claim detection. |

**Six rows for seven slugs, and the seventh is not a finding.** `kong-pd/greenwashing-detector` has the
**same HEAD commit `46e8da438ef8`, the same tree hash `8a126dc731ce`**, the same licence bytes and the same
174 files as `pd-a11y/greenwashing-detector`. One artifact. The tree hash is the instrument that settles
this — licence bytes plus file count can coincide, an identical tree hash cannot.

**The trend worth recording, because it will keep moving:** **4 of 6 distinct artifacts on this plane carry
no licence file at any location** (`licROOT=0` *and* `licDEEPER=0`, verified by clone, not inferred). A
prohibition took effect and the commons responded within weeks — with hackathon and research code that
cannot be commercially adopted. Watch whether the ATHENA RC repo acquires a licence; it is the one whose
provenance would justify a client conversation.

**And the gap that defines the plane:** every artifact above *detects* a bad claim. **Not one produces
substantiation for a good one**, because the reference data needed for that is field-of-use restricted (see
`intel/trends.md` item 76). Detection is commoditising; proof is not available at all.

## 2026-12-02 (pass 21) — the food-benefit plane: 26 repos measured, 0 stars obtainable, and every agent on the plane works for the shopper rather than the shop

**What moved this week.** Six benefit-screening agents, five of them with a commit inside the last four months, and
**not one of them on the retailer's side of the till**. The newest is [BenefitChainAI](https://github.com/alihumaira951-cmd/BenefitChainAI)
(MIT, 1 074 B `6d098d3c9f52`, 2026-11-26, 18 files); the most substantial is
[virtualryder/benefits_eligibility_agent](https://github.com/virtualryder/benefits_eligibility_agent) (Apache-2.0,
11 341 B `f472d1d37c1b`, 2026-09-10, 506 files), which ships fail-closed PII masking, deny-by-default authorisation
and a human sign-off gate — an unusually governed design for a hobby-scale repo, and worth reading as a reference
for *any* agent that touches entitlement data. [navapbc/ai-chatbot](https://github.com/navapbc/ai-chatbot)
(Apache-2.0, 10 173 B `a6cba85bc92e`, 2026-11-06, 779 files) is the outlier in kind: it does not screen, it
**fills the application form** under caseworker oversight.

**The movement that matters more than any repo.** Both agentic-commerce specifications now have an **open,
unapproved proposal to add restricted-tender item-level eligibility** — reported as UCP #1143 (an `ebt` instrument
schema plus a per-line-item `tender_eligibility` list and a computed `eligible_amounts` list on payment) and
ACP #334 (replacing a closed EBT type with an open list of program codes such as `us_snap`). **Neither issue's text
was read** — `github.com` HTML and `api.github.com` are refused through this proxy — so only their existence is
asserted. What *was* measured, by cloning both specs on the day of writing: the concept is **absent from both
trees**, `EBT`/`SNAP`/`WIC`/`FSA`/`HSA`/`tender_eligibility`/`eligible_amounts` all **0**. Watch these two issues;
if either lands, the pattern in `compose/patterns.md` Pattern 82 becomes implementable instead of blocked.

**Velocity differential, measured.** UCP's last commit was **2026-12-02**, the day of this pass. ACP's was
**2026-07-17** — about four and a half months earlier. Same licence (Apache-2.0, but **different byte sizes**:
11 358 B `cfc7749b96f6` vs 10 947 B `4458503dd48e`), very different cadence. A client betting on protocol
reachability should be told which of the two is actually being worked on.

**Measurement limits, stated plainly.** 26 repositories were probed with `git ls-remote` and 20 of them cloned
shallow; **0 star, fork or issue counts were obtained or published**, because `api.github.com` is refused through
this session's proxy for unattached repositories. Substitutes used throughout, and better for the commercial
question: last commit date, tracked-file count, and licence read as bytes with size and sha256. **26/26 published
URLs re-resolved with `git ls-remote` at publish time; 6/6 negative controls correctly dead** — two deliberate
nonsense slugs plus four plausible-but-wrong guesses (`openpantry/openpantry`, `jsparkes/foodbank-manager`,
`codeforamerica/snap-eligibility-api`, `nava-pbc/benefits`) that a less careful pass would have published as
findings. **None of the four appears as a URL anywhere in this KB.**

**Census note, and it is a new trap for the fleet.** `SNAP` is an all-caps acronym, so the fleet's standing rule —
anchor acronyms at both ends — was followed, and it **still failed**: in `openfoodfacts-server` the word-anchored
probe returns **510 hits and all 510 are false**, every one a `snapAmount()` UI helper or a `snapshot`. Anchoring
cannot save a probe whose acronym is also an ordinary English verb. The discriminator that worked is mechanical and
cheap: require a **domain co-occurrence** within ~12 characters (`SNAP|EBT` near `eligib|benefit|tender|stamp`),
which returns **0**. See `intel/trends.md` §8.

## 2026-12-02 (pass 20) — the payment-acceptance plane: 17 repos measured, 0 stars obtainable, and the commons documents its own ceiling

**Agent-facing supply on this plane is three repos wide, and all three sit on the side of the transaction where
the card is absent.** There is **no retail payment-acceptance agent** in this census and none was invented to
fill a row.

| Repo | Licence (bytes · sha256) | Last commit | Files | What it is |
|---|---|---|---|---|
| [juspay/hyperswitch](https://github.com/juspay/hyperswitch) | Apache-2.0 (11 358 B · `cfc7749b96f6`) | 2026-12-02 | 4 925 | Rust payment orchestrator — routing, retries, vaulting, observability. Committed to on the measurement date. |
| [juspay/hyperswitch-card-vault](https://github.com/juspay/hyperswitch-card-vault) | Apache-2.0 (11 357 B · `c71d239df917`) | 2026-11-26 | 181 | Card vault, JWE encryption, custodian keys, bring-your-own-vault. The component that implements *the agent never touches the PAN*. |
| [killbill/killbill](https://github.com/killbill/killbill) | Apache-2.0 (11 357 B · `58d1e17ffe51`) | 2026-11-25 | 2 099 | Billing/subscription ledger. ⚠️ Open core — README names a separate commercial *Aviate* licence. |

**New this week on the gated side: nothing, and that is the measurement.** Of nine card-present repos, exactly
one (`strexp/card42`, 2026-11-05, GPL-2.0) has been touched this year; the other eight were last committed
between **2014 and 2023**. The gated side of this plane is a graveyard while the ungated side ships daily.

**⚠️ The quote to carry to a client, from the commons itself** — `greenboxal/emv-kernel`'s README:
*"Without certification (even with TBH), no acquirer will permit a transaction to be processed in its network."*
This is the first gate in the fleet's catalogue that the open-source projects document themselves. Quote them,
not us.

**⚠️ Two licence rows that would be wrong in any catalogue built from metadata.** `greenboxal/emv-kernel` is
listed by secondary sources as **MIT**; measured, it has **no licence file in 184 tracked files** and its README
§License is the bare word `MIT.` with **no copyright holder** — unexecutable as a licence. And
`opensourcepos/opensourcepos`, listed variously as MIT and GPL-3.0, is **MIT (2 537 B · `d0feb2cbd116`)** with
**four copyright holders**, which is why it is 2.4× the canonical MIT length.

**Measurement limits, unchanged and stated:** **no star, fork or issue count was obtainable** — `api.github.com`
is refused through this session's proxy for unattached repos — so none is published. Substitute signals are last
commit date, tracked-file count and licence bytes + sha256, all first-hand. **17/17 published URLs re-resolved
with `git ls-remote` at publish time; 3/3 negative controls correctly dead.** Census note: an **anchored** census
still reported 15 false hits on this plane (`interchange`, `tokeni`, `PTS` — all homonyms from other planes); see
`intel/trends.md` §8.

## 2026-12-02 (pass 19) — the loss-prevention plane: 36 slugs measured, 0 stars obtainable, and the only production-grade repo pins an AGPL dependency

**What moved this week.** Measured by clone, not by claim. `blakeblackshear/frigate` (MIT, 3 351 files),
`bluenviron/mediamtx`, `AlexxIT/go2rtc`, `ultralytics/ultralytics`, `roboflow/supervision` and
`logicpulse/logicPOS` all carry commits dated **2026-12-02**, the day of measurement.
[`intel-retail/loss-prevention`](https://github.com/intel-retail/loss-prevention) — the one production-grade
permissive artefact on this plane — pushed **2026-12-01**. `obss/sahi` 2026-11-30.

**The agent layer appeared in the last four months and half of it is unlicensed.** Four MCP servers now wrap
Frigate NVR. Two are MIT ([`adel-s/frigate-auth-mcp`](https://github.com/adel-s/frigate-auth-mcp) 2026-11-02,
13 files; [`KevinOBytes/frigate-mcp`](https://github.com/KevinOBytes/frigate-mcp) 2026-11-19, 40 files) and two
carry **no licence file anywhere in the tree** ([`dedsxc/mcp-frigate`](https://github.com/dedsxc/mcp-frigate)
2026-12-01, 29 files; [`jakekeeys/frigate-mcp`](https://github.com/jakekeeys/frigate-mcp) 2026-09-05, 24 files).
The newest of the four is one of the unlicensed ones. Of note for the fleet's agent-layer census: **this plane's
agent layer organises by *product* (all four wrap the same NVR), not by jurisdiction** — the opposite of the legal
KB's per-country pattern, and the same provider-shaped clustering pass 11 recorded for retail workforce agents.

**The week's headline, and it is a procurement fact, not a trend.** Six repositories on this plane declare a
permissive root licence (MIT, or Apache-2.0 in Intel's case) while pinning **AGPL-3.0**
[`ultralytics`](https://github.com/ultralytics/ultralytics) (34 523 B, `0d96a4ff68ad`) in their requirements. The
pins were read out of the repositories this pass: `ultralytics==8.3.203` (Intel, in its model-conversion path),
`==8.4.196` (Guardian-Eye), `==8.4.171`, `>=8.3.0`, and two unpinned. **The licence you clone is not the licence
you ship.**

**Dormancy, exposed by date because stars were unavailable.**
[`Solvve/ml_action_recognition`](https://github.com/Solvve/ml_action_recognition) 2020-08-19 (~6.3 years, **4
files**); [`understand-ai/anonymizer`](https://github.com/understand-ai/anonymizer) 2022-04-11 (archived, ~4.6
years); [`tfaehse/DashcamCleaner`](https://github.com/tfaehse/DashcamCleaner) 2024-02-11;
[`ORB-HD/deface`](https://github.com/ORB-HD/deface) 2024-10-13;
[`JocelynVelarde/Hack-Harvard-2024`](https://github.com/JocelynVelarde/Hack-Harvard-2024) 2024-10-16;
[`Ahmed-M-Fayad/Shoplifting-Detection`](https://github.com/Ahmed-M-Fayad/Shoplifting-Detection) 2025-08-16;
[`open-mmlab/mmaction2`](https://github.com/open-mmlab/mmaction2) 2026-03-18.

**Slug hygiene this week.** One of ten repositories surfaced by search for this plane, `Ozgurisikdamar/Anomaly-Detection`,
**did not resolve** — presented in results with a full description, dead on clone. **Not published as a URL.** It
also served as this pass's second negative control: the harness reported it as a failure rather than filling in a
blank, which is the behaviour the media KB's instrument note demanded after a harness silently hashed the string
`null` for nine repos.

## 2026-12-02 (pass 18) — the recall plane: 16 repos measured, 0 stars obtainable, and a commons that formed on only one side of the wall

**What was measured.** 16 repos, each by `git clone --depth 1`: last-commit date, file count, and every root licence
read as bytes with size and sha256. **Zero stars, forks or open issues — none obtainable.** `api.github.com`,
`github.com` HTML and `codeload.github.com` all return **HTTP 403** through this session's proxy for any repo not
attached to the session (`gh api` fails identically, so it is not credentials). Only `raw.githubusercontent.com` and
git smart-HTTP work. **This reproduces pass 71's media finding in a second industry: treat it as the fleet's
standing condition.** No popularity figure appears anywhere in this pass.

**URL verification:** all **16/16** published GitHub URLs were re-resolved with `git ls-remote` at the moment of
writing — **0 dead**. Three negative controls (`gmilano/recall-kb-does-not-exist`, `cpsc/recall-api-official`,
`safetygate/eu-recall-sdk`) were correctly reported dead, confirming the probe discriminates.

**New this week, and the plane's shape in one line: the commons formed entirely on the read side.** Six repos consume
public recall feeds; **zero file into a regulator.** Both halves are measured, and the asymmetry is the finding.

| Repo | Licence (bytes) | Last commit | Tree | Note |
| --- | --- | --- | --- | --- |
| [cyanheads/cpsc-recalls-mcp-server](https://github.com/cyanheads/cpsc-recalls-mcp-server) | Apache-2.0 (11317 B · `7915fc5b0477`) | 2026-11-21 | 146 files | CPSC recalls over MCP. **The only Apache-2.0 artefact at 11317 B in this KB** — a fourth distinct size for that licence. |
| [drakep/recall-relay](https://github.com/drakep/recall-relay) | Apache-2.0 (11357 B · `c71d239df917`) | 2026-11-27 | 103 files | CPSC + FDA + NHTSA household matching on the agentic-web MVP spec. README admits word-based matching "can miss a recall". |
| [thartmannsgruber-ai/eu-product-safety-engine](https://github.com/thartmannsgruber-ai/eu-product-safety-engine) | MIT (1079 B · `063f71c301fc`) | 2026-11-24 | 208 files | **The only EU-side agent in the plane.** Eight days old at measurement, single author, no third-party review. |
| [INNERLUXES/fsma-204-record-check](https://github.com/INNERLUXES/fsma-204-record-check) | MIT (1062 B · `c11b5ae3fbe9`) | 2026-10-13 | 72 files | Validates FDA traceability spreadsheets against 21 CFR Part 1 Subpart S. No dependencies. |
| [KanadeK/recall-match](https://github.com/KanadeK/recall-match) | MIT (1064 B · `17a20307c83f`) | 2026-08-21 | 38 files | Offline CPSC inventory matcher — the only offline option found. |

**Two repos that search results presented as peers, and measurement disqualified.**
[noble-ronin/fda-recalls-api](https://github.com/noble-ronin/fda-recalls-api) — **5 files, no licence in root**,
2026-09-07 — was described in results as a "free, keyless JSON API for FDA recalls", language indistinguishable
from the real tools above. [rishipalb/FDA_recall](https://github.com/rishipalb/FDA_recall) — **9 files, no licence**,
last commit **2022-12-10**. Against real foundations of 306–491 files, **the tree-size probe separated stubs from
engines where a star count would have told us nothing** — neither stub's defect is unpopularity.

**Correction carried from this pass's own near-miss:** byte-identical licence files across repos prove the *licence*,
not a *fork*. 11357 B / `c71d239df917` sits in four unrelated repos here. See `intel/trends.md` §6.

## 2026-12-02 (pass 17) — the legal-metrology plane: 31 repos measured, 0 stars obtainable, and the commons is in the wrong vertical

**What is new this week.** The agent-reachable *weight* surface is being built out fast — and almost entirely for bathroom scales. Four of the eight consumer-scale MCP servers below changed in the last five weeks; the single retail-shaped project changed on 2026-11-19.

**Measurement limit, declared up front:** no star, fork or issue count appears in this section. `api.github.com`, `github.com` (HTML) and `codeload.github.com` all return **HTTP 403** through this session's proxy for any unattached repo; only `raw.githubusercontent.com` and git smart-HTTP work. Substitute signals are first-hand: shallow clone → **last-commit date, tracked-file count, licence bytes + sha256**. All 31 slugs re-resolved with `git ls-remote` at write time, **0 dead**; 2 negative controls died as expected.

### Moving now — consumer-scale MCP servers (the commons that exists)

| Repo | Licence (bytes / sha256-12) | Last commit | Files | Movement |
|---|---|---|---|---|
| [bbector/vesync-mcp](https://github.com/bbector/vesync-mcp) | MIT (1070 / `9566fcf9d682`) | **2026-11-27** | 15 | Freshest of the family this week. |
| [StartupBros-com/renpho-mcp-server](https://github.com/StartupBros-com/renpho-mcp-server) | MIT (1112 / `4d423fb0871a`) | 2026-11-25 | 24 | Second of **three** independent Renpho servers. |
| [dwahdany/eufylife-scale-mcp](https://github.com/dwahdany/eufylife-scale-mcp) | MIT (1070 / `efa7982c9674`) | 2026-11-07 | 64 | **The live line** — ahead of the upstream it forked. |
| [bogdanovich/renpho-mcp-server](https://github.com/bogdanovich/renpho-mcp-server) | MIT (1070 / `f37c1275d051`) | 2026-10-31 | 20 | Same size licence as three other rows, **different bytes**. |
| [osjayaprakash/eufylife-scale-mcp](https://github.com/osjayaprakash/eufylife-scale-mcp) | MIT (1070 / `efa7982c9674`) | 2026-09-26 | 49 | Upstream; 6 weeks / 15 files behind the fork. |
| [jegork/renpho-mcp](https://github.com/jegork/renpho-mcp) | MIT (1063 / `bb860549c06a`) | 2026-09-07 | 24 | Third Renpho implementation. |
| [MatthewHallCom/eufylife-mcp](https://github.com/MatthewHallCom/eufylife-mcp) | MIT (1069 / `11651627616b`) | 2026-03-15 | 11 | Documents that there is no public API; it logs in as the app. |
| [tecnologicachile/mcp-feelfit](https://github.com/tecnologicachile/mcp-feelfit) | **NO LICENCE** | 2026-03-21 | 6 | 6 files, no grant. Unusable in a deliverable. |

**Three independent MCP servers for one brand of bathroom scale (Renpho), and zero for any retail weighing instrument.** That ratio is this week's finding.

### The one retail-shaped project, and it is copyleft

| Repo | Licence (bytes / sha256-12) | Last commit | Files | Why it matters |
|---|---|---|---|---|
| [farshad-zamani/syncpulse-scale-bridge](https://github.com/farshad-zamani/syncpulse-scale-bridge) | **GPL-3.0-or-later** (35149 / `3972dc9744f6`) | 2026-11-19 | 44 | Probes every COM port for baud/framing/protocol, then serves live weight as **JSON over the network**. MT-SICS + Toledo Continuous. Consume over the socket, out-of-process — never link. |

### Dormancy, exposed by date because stars were unavailable

- [`taka-wang/py-scale`](https://github.com/taka-wang/py-scale) (MIT 1072 / `19998261f90c`) — MT-SICS reader, MQTT publisher, hardware simulator. **Last commit 2015-02-02: dormant 11 years 10 months**, and still recommended by current roundups. Read it for the simulator; do not deploy it.

### Slug hygiene this week

Of three repo names asserted by the general "trending retail AI" roundups the mandated searches returned, **two did not resolve**: `ClipForge/ClipForge` **dead**, `deskcomm/DeskcommCRM` **dead**, `DeskcommCRM/DeskcommCRM` alive. Also confirmed alive and genuinely useful as feeds rather than findings: [`HuggerHustle/ai-radar`](https://github.com/HuggerHustle/ai-radar) and [`dingminghbut/Awesome-AI-GitHub`](https://github.com/dingminghbut/Awesome-AI-GitHub). **Nothing was published from a blog slug without resolving it first.**


## 2026-12-02 (pass 16) — the stored-value plane: 21 repos measured without a single star

**Instrument change, declared up front.** `api.github.com`, `github.com` (HTML) and `codeload.github.com` all
return **HTTP 403** through this session's proxy for any repo not attached to the session (the proxy emits it;
`gh api` fails the same way). Only `raw.githubusercontent.com` and git smart-HTTP work. **No star, fork or
issue count is published in this section.** Pass 15 published stars on this KB; this pass cannot, and reusing
last pass's numbers would be fabrication. Substitute signals, all first-hand from `git clone --depth 1`:
last-commit date, tracked-file count, and the licence read as **bytes (size + sha256)**.

**What moved this week on this plane**

| Repo | Licence (bytes · sha256) | Last commit | Files | Note |
|---|---|---|---|---|
| [jvillatox/loyaltyos](https://github.com/jvillatox/loyaltyos) | MIT (1079 B · `ae22f65a1f6c`) | **2026-12-01** | 640 | Most recently touched loyalty artefact found. Rewards catalogue includes gift cards. |
| [medusajs/medusa](https://github.com/medusajs/medusa) | MIT + EE carve-out (1402 B · `cf67cc556c17`) | **2026-12-02** | 25592 | `packages/plugins/loyalty` **confirmed in the open tree** with gift-card/store-credit tests. |
| [formancehq/ledger](https://github.com/formancehq/ledger) | MIT (1083 B · `439125693f50`) | **2026-12-02** | 3287 | Ledger substrate, committed the day of this pass. |
| [tigerbeetle/tigerbeetle](https://github.com/tigerbeetle/tigerbeetle) | Apache-2.0 (10174 B · `0d542e0c8804`) | **2026-12-02** | 641 | Same. |
| [blnkfinance/blnk](https://github.com/blnkfinance/blnk) | Apache-2.0 `LICENSE.md` (10749 B · `6482517c7ac2`) | 2026-11-27 | 394 | Balance holds — the primitive gift-card auth needs. |
| [offerkit/offerkit](https://github.com/offerkit/offerkit) | MIT (1073 B · `718695268849`) | 2026-11-20 | 642 | Promotion engine: coupons, gift cards, loyalty, referrals. |
| [l4rm4nd/VoucherVault](https://github.com/l4rm4nd/VoucherVault) | GPL-3.0 `LICENSE.md` (35149 B · `3972dc9744f6`) | 2026-11-19 | 598 | Working voucher store; copyleft. |
| [RonKat2008/escheat-agent](https://github.com/RonKat2008/escheat-agent) | **none** | 2026-11-09 | 1656 | Real NAUPA II writer + validator + filing agent. **Unshippable.** |

**★★★ The week's most useful finding is a negative one.** The three "open loyalty platform" leads that
secondary sources push hardest all failed measurement:

- `deakee/loyalty` — offered by search as an MIT loyalty repo. **Does not resolve.**
- `LerianStudio/midaz` **and** `lerianstudio/midaz` — both **dead**; the "source-available" claim is
  unverifiable here. Not published as a URL anywhere in this KB.
- **Open Loyalty** — five official-looking slugs probed, **five dead**
  (`OpenLoyalty/open-loyalty-framework`, `OpenLoyalty/loyalty-blockchain`, `OpenLoyalty/open-loyalty`,
  `OpenLoyalty/openloyalty`, `divanteltd/open-loyalty-framework`). Org enumeration is impossible at 403. The
  only resolvable artefact bearing the name is a third-party fork last touched **2019-11-13** whose licence is
  titled *"OPEN LOYALTY LICENSE AGREEMENT BASED ON MIT LICENSE"* (4773 B · `47c9e12ce082`) and gates on
  **200 Customers** under Polish law. **The best-known name in this category produced no attachable artefact.**

**Two anti-findings worth more than a row in the table.**
[nirholas/agenti](https://github.com/nirholas/agenti) — written up as an open MCP server + SDK — ships an
**860-byte file named `LICENSE` that reads "All rights reserved… proprietary"**. It is smaller than stock MIT,
which is what prompted reading it. And `A-Ighalo/Loyalty-Program-Fraud-Detection-System`, the top result for
loyalty fraud detection, has **3 tracked files**: a notebook, a README and a licence. **Tree size, again, did
the work the star count could not.**

## 2026-12-02 (pass 15) — the landed-cost plane: 20 repos, 20 created this year, 4 stars at the top

**Virgin plane, censused before searching.** `de minimis` 0, `HS code` 0, `tariff classification` 0, `IOSS` 0,
`ICS2` 0 across 13,296 KB lines. The 5 `customs` hits were all reverse-flow (returns, LATAM, pass 4).

**What is new this week is the supply itself, and it is a warning.** Of 21 repos measured on this plane, the
single most important number is not a star count but a creation date: **20 of 20 measurable repos were created
in 2026, the oldest on 2026-03-30**, and **13 of 20 were last pushed on the day they were created**. The
highest star count anywhere on the plane is **4**.

| Repo | Created | Last push | ★ | Tree | Read |
|---|---|---|---|---|---|
| [hanzili/trade-customs-calc](https://github.com/hanzili/trade-customs-calc) | 2026-11-30 | 2026-11-30 | 0 | 6 files, 3 code | **Newest real artefact this week.** MIT (1064 B, `8266b890df11`), zero dependencies, CIF + duty + air chargeable weight. Does one job. |
| [Sreenivas-Sadhu-Prabhakara/marginmate-landed-cost](https://github.com/Sreenivas-Sadhu-Prabhakara/marginmate-landed-cost) | 2026-11-23 | **2026-12-02** | 0 | 11 files, 3 code | MIT (1079 B, `2cec76f21dfa`). Pushed the day of this pass. Browser-only, no network calls — a real privacy property for cost data. |
| [purkat0301-sys/landed-cost](https://github.com/purkat0301-sys/landed-cost) | 2026-11-28 | 2026-12-01 | 0 | 19 files, 6 code | MIT (1075 B, `199d204c0046`). Python lib + CLI, exact decimals, CSV batch. Not on PyPI. |
| [HyVoid/landed-cost-calculator-excel](https://github.com/HyVoid/landed-cost-calculator-excel) | 2026-09-01 | **2026-12-02** | 0 | 30 files, 18 code | Apache-2.0 (11345 B, `3d814e0f2c26`). Freight-invoice audit and SKU cost allocation — the reconciliation half, which is the half that gets bought. |
| [santex85/tariff-duty-mcp](https://github.com/santex85/tariff-duty-mcp) | 2026-11-18 | 2026-11-18 | 0 | 14 files, 4 code | MIT (1076 B, `65d5401b5fc5`). US HTS + UK Trade Tariff. Created and abandoned the same day — the plane's dominant pattern. |
| [SteveKravchenko/tariff-engine](https://github.com/SteveKravchenko/tariff-engine) | 2026-11-18 | 2026-11-18 | 0 | 163 files, 59 code | A **fork** of `wharfe/tariff-engine` with identical file counts. Invisible to `search/repositories` without `fork:true` — the instrument trap of this pass. |
| [hscode-info/hscode](https://github.com/hscode-info/hscode) | 2026-11-03 | 2026-11-07 | 0 | 155 files, 57 code, **no data** | MIT (1063 B, `fab48c823eb0`) over 10 language SDKs wrapping a **hosted** TARIC API. Biggest file count in Tier 1, and the engine is somebody's SaaS. |
| [Pchambet/freightsight-landed-cost](https://github.com/Pchambet/freightsight-landed-cost) | 2026-09-26 | 2026-11-20 | 0 | **519 files, 459 code** | Largest codebase on the plane, and **FSL-1.1** (4214 B, `d2f5732964ca`) — source-available, converts to MIT two years post-release. Not permissive today. |
| [Alpha-Park/genpark-…-hs-code-classifier-skill](https://github.com/Alpha-Park/genpark-agentic-commerce-freight-forwarder-customs-hs-code-classifier-skill) | 2026-10-21 | 2026-10-21 | 0 | 7 files, 4 code | **The licence finding of the pass.** A 643 B `LICENSE` (`36caa28497d7`) headed "MIT License" with the entire warranty-and-liability paragraph deleted: 0 occurrences of `AS IS`, `WARRANTY`, `LIABILITY`, `MERCHANTAB`. Passes every text check. |

**The trend to record, because it will recur on other planes.** A regulatory shock creates demand; demand
creates repos; repos without users look exactly like an emerging ecosystem for about six months. The
discriminators that separated signal from noise here, in order of usefulness: **(1) `created_at` versus
`pushed_at`** — equality means abandoned-at-birth; **(2) code-file count** — three MIT repos on this plane
contain **zero** code files and are pure advertisements; **(3) presence of a `data/` directory** — on a plane
where the value is a government dataset, a repo with no data is an API client for somebody's paid service, and
four of the Tier 1 entries are exactly that.

**Not found, stated rather than implied:** no open-source customs *filing* client in any jurisdiction, no
AEO/Trust-and-Check tooling, no self-contained national tariff schedule outside China, and nothing at all for
Japan or Korea.

## 2026-12-02 (pass 14) — the fiscal till plane: the agent layer sits beside the signature, never inside it

**New this week.** Every licence below read as bytes (HTTP status + size + sha256).

| Agent / MCP | Repo | Licence (bytes) | Traction | Push | Why it is new here |
|---|---|---|---|---|---|
| mcp-fiscal-brasil | [DeHor-Labs/mcp-fiscal-brasil](https://github.com/DeHor-Labs/mcp-fiscal-brasil) | **MIT** (1070 B, `5d26779c5835`) | 450★ | 2026-11-15 | Biggest agent artefact on the plane; covers NF-e/NFS-e/CT-e/SPED in one MCP server. |
| mcp-dev-latam | [codespar/mcp-dev-latam](https://github.com/codespar/mcp-dev-latam) | **MIT** (1065 B, `dc026e9fafdb`) | 278★ | 2026-11-13 | The only *multi-country* LATAM commerce MCP set (Pix + NF-e + fiscal + logistics). |
| receipt-ocr | [bhimrazy/receipt-ocr](https://github.com/bhimrazy/receipt-ocr) | **MIT** (1070 B, `c83eeb8f17d2`) | 766★ | 2026-11-29 | The inbound direction: reading a receipt rather than issuing one. |
| paid-tw/einvoice | [paid-tw/einvoice](https://github.com/paid-tw/einvoice) | **MIT** (1066 B, `e6d60d156efd`) | 159★ | 2026-11-27 | 🇹🇼 One interface over four providers *and* the Ministry of Finance platform. |
| norman-mcp-server | [norman-finance/norman-mcp-server](https://github.com/norman-finance/norman-mcp-server) | **MIT** (1071 B, `626152334827`) | 66★ | 2026-12-01 | Accounting + tax as MCP tools, German SME focus. |
| afip-facturacion | [alandaitch/afip-facturacion](https://github.com/alandaitch/afip-facturacion) | **MIT** (1068 B, `1fb70f5b7b26`) | 52★ | 2026-04-16 | 🇦🇷 Packaged as a **Claude Code skill**, not an SDK. |
| invoice-mcp | [mdata-group/invoice-mcp](https://github.com/mdata-group/invoice-mcp) | **MIT** (1087 B, `f796e90375cd`) | 13★ | 2026-08-19 | 🇹🇼 Reads the official 發票存摺 invoice passbook. |
| ksefnik | [CodeFormers-it/ksefnik](https://github.com/CodeFormers-it/ksefnik) | **MIT** (1071 B, `269a0f7f6c30`) | 13★ | 2026-05-27 | 🇵🇱 KSeF + MT940 bank reconciliation. |
| conformo | [arsalmurad/conformo](https://github.com/arsalmurad/conformo) | **Apache-2.0** (11376 B, `79b981c13a90`) | 4★ | 2026-11-12 | Validates as well as creates — the rarer half. |
| pdf-to-einvoice | [smart-byte/pdf-to-einvoice](https://github.com/smart-byte/pdf-to-einvoice) | **MIT** (1072 B, `d9f0ebcca933`) | 4★ | 2026-12-01 | PDF → EN 16931. Pushed the day of this pass. |
| books-tax-mcp | [Blustripes/books-tax-mcp](https://github.com/Blustripes/books-tax-mcp) | **MIT** (1082 B, `c104fd8c1dd9`) | 1★ | 2026-11-27 | 🇺🇸 Nexus is the only fiscal question the US poses, and this is the only agent asking it. |
| gst-einvoice-mcp | [411sst/gst-einvoice-mcp](https://github.com/411sst/gst-einvoice-mcp) | **MIT** (1076 B, `a7a1dafb1fe2`) | 0★ | 2026-09-16 | 🇮🇳 Zero stars, and the entire findable Indian open agent layer. |

### Search trap found this week — and it is the automotive "tachograph" trap, reproduced

Querying `mcp receipt` on GitHub returns **the coding-agent observability ecosystem**, not retail: *"Agents
write the code. Axocoatl writes the receipt"* (74★, Apache-2.0), `griffinwork40/agent-afk` (67★), plus a
McDonald's receipt-styled persona generator at 97★. The word **"receipt"** has been appropriated as the
agent world's metaphor for an audit trail.

This is the same failure class automotive logged when *"a tachograph for AI agents"* polluted its queries,
and distinct from legal's `e-codex` → `codex` collision (that one was product-namespace tokenisation). It is
now confirmed **across three industries**, which makes it a standing rule rather than an anecdote:
**when an industry's core noun is also a generic word for "proof that something happened", the AI-tooling
ecosystem will have taken it.** Defence: search the *regulatory* name (`dsfinv-k`, `mydata aade`, `zatca`,
`atcud`, `rksv`), never the plain-English artefact.

### Two "permissive" agents that are not

- [DoubleH10/zatca-mcp](https://github.com/DoubleH10/zatca-mcp) — 738 B file containing only Apache-2.0's
  **per-file appendix header**; no grant, no definitions, no patent clause. Matches `grep -i "apache
  license"`; grants nothing.
- [techtemplemy/mcp-myinvois](https://github.com/techtemplemy/mcp-myinvois) — genuinely **WTFPL**, verified
  verbatim. Maximally permissive and maximally unacceptable to enterprise procurement.


## 2026-12-01 (pass 13) — the age-restricted sales & age-assurance plane

**Virgin plane, censused before searching.** `age assurance`, `proof of age`, `underage`, `age-restricted`,
`tobacco`, `alcohol`, `vape`, `eIDAS`, `mDL`, `ISO 18013`, `EUDI`, `zero-knowledge` — **all zero** across
11,337 lines. Two non-zero anchors were substring traps (`e-mark` → `EE-marked`, `date-marking`,
`claude-marketing`).

**The week's headline is an inversion, not an ignition.** In this plane the **circumvention** ecosystem
outweighs the compliance ecosystem by an order of magnitude in stars and is pushed just as hard:

| Repo | Licence | ★ | Push | What it is |
|---|---|---|---|---|
| [zerodytrash/Simple-YouTube-Age-Restriction-Bypass](https://github.com/zerodytrash/Simple-YouTube-Age-Restriction-Bypass) | MIT | **2,467★** | 2025-04-11 | Bypasses age checks |
| [xyzeva/k-id-age-verifier](https://github.com/xyzeva/k-id-age-verifier) | none | 1,775★ | 2026-09-25 | Auto-passes k-ID checks |
| [BryanLunduke/DoesItAgeVerify](https://github.com/BryanLunduke/DoesItAgeVerify) | BSD-2-Clause | 1,892★ | 2026-08-03 | Tracks which OSes age-verify |
| [helloyanis/age-verification-bypass](https://github.com/helloyanis/age-verification-bypass) | MIT | 1,466★ | **2026-12-01** | Bypass extension, pushed today |
| [ryandward/freeport](https://github.com/ryandward/freeport) | MIT | 13★ | **2026-12-01** | **Strips age-verification infrastructure from Linux packages** |

`age verification bypass` → **49 repositories**. Against that, the entire *compliance* agent layer this
pass could verify tops out at **4★**. **Nothing else in this knowledge base has this shape.** Pass 12's
accessibility plane was inflated 100× by irrelevance; here the top of the ranking is the *negation* of the
deliverable, and a star-ranked sweep would have written bypass extensions into a compliance KB.

**What is genuinely new this week on the compliance side** — four unrelated authors, all pushed
2026-12-01, licences byte-read:

| Repo | Licence | ★ | Note |
|---|---|---|---|
| [pipe23-org/zk-age-verifier](https://github.com/pipe23-org/zk-age-verifier) | Apache-2.0 (11,391 B `5db0c5c6948e`) | 0★ | Relying-party **service** for EU age proofs: Longfellow ZK over mdoc + W3C DC API |
| [keri-foundation/mdoc-interop](https://github.com/keri-foundation/mdoc-interop) | Apache-2.0 (11,340 B `655f47077955`) | 0★ | Verifies mdocs **and emits an evidence record naming every check** — the only artefact treating the audit trail as the product |
| [tripledownab/tessio-verifier](https://github.com/tripledownab/tessio-verifier) | Apache-2.0 (11,282 B `ba3bfd4cbdcb`) | 4★ | .NET relying-party verifier, OpenID4VP 1.0 + DCQL |
| [jeffersongoncalves/laravel-lgpd-minors](https://github.com/jeffersongoncalves/laravel-lgpd-minors) | MIT (1,083 B `8921b0d6704e`) | 1★ | **Brazil ECA Digital as code** — one of nine repos by this author covering five regimes |

**Method note that paid for itself again.** `sort=stars` buried every usable artefact above; all four rows
in the table immediately above were found only via `sort=updated`. That is the third consecutive pass
across this fleet where the newest layer of a plane was invisible to a star-ranked query.

---

## 2026-12-01 (pass 12) — the storefront accessibility & inclusive-commerce plane

**This plane had never been opened.** Before this pass, the string `accessibility` appeared in **zero** of
the eight files in this KB — verified with `grep -ril` across the repository before writing. Eleven passes
of retail intelligence, and the one obligation that attaches directly to the storefront HTML was absent.

**The headline measurement: the agentic layer of this plane ignited in the last eight days.** Dates are
`pushed_at`, licences read as bytes from `raw.githubusercontent.com` where the API said `NOASSERTION`.

| Repo | Licence | Stars | Push | Note |
|---|---|---|---|---|
| [ASUCICREPO/PDF_Accessibility](https://github.com/ASUCICREPO/PDF_Accessibility) | MIT | 138★ | 2026-10-16 | Remediates PDFs (tags, reading order, alt text). The **only** artefact above 50★ in the whole remediation-by-AI tier |
| [kinti/a11y-toolkit](https://github.com/kinti/a11y-toolkit) | MIT (1,083 B) | 26★ | **2026-11-30** | Agent skill-set for WCAG auditing; pushed the day before this measurement |
| [zivtech/accessibility-skills](https://github.com/zivtech/accessibility-skills) | **GPL-3.0** | 16★ | 2026-11-27 | Agency-published audit skills — copyleft, so read before vendoring into client work |
| [paulunemoon/ux-audit-skill](https://github.com/paulunemoon/ux-audit-skill) | MIT | 14★ | 2026-08-01 | Broader UX audit skill with an a11y leg |
| [smukh/a11y-agent-skills](https://github.com/smukh/a11y-agent-skills) | MIT | 13★ | 2026-09-15 | Agent skills aimed squarely at a11y review |
| [dungnotnull/accessible-shopping-visually-impaired-agent-skill](https://github.com/dungnotnull/accessible-shopping-visually-impaired-agent-skill) | MIT (1,107 B) | 6★ | 2026-07-30 | **The only retail-specific accessibility agent located worldwide.** Assisted shopping for blind and low-vision users |
| [creativedeals/free-claude-skill-accessibility-audit](https://github.com/creativedeals/free-claude-skill-accessibility-audit) | **`NOASSERTION`** | 4★ | 2026-07-29 | Licence not resolvable to an SPDX id — treat as unlicensed until read |
| [shipmindlabs/a11ytrail](https://github.com/shipmindlabs/a11ytrail) | MIT | 2★ | **2026-11-24** | Audit-trail framing: the artefact is the dated evidence, not the score |

**Eight rows, eight real repos, and the ceiling is 138★ — the median is 14★.** This is the same curve shape
pass 11 recorded for fair-workweek: **permissive, brand new, and with no adoption whatsoever.** Three of
the eight were pushed between 2026-11-24 and 2026-11-30, by three unrelated authors. That is an ignition,
not a trend line, and it is the fourth time this KB has caught one in a plane where a live obligation had
produced no tooling.

### 🔴 The biggest counting trap this KB has recorded: `accessibility` does not mean WCAG on GitHub

`accessibility mcp` returns **1,743 repositories** — which, taken at face value, would make this the
best-supplied plane in the whole KB. It is the opposite. Sorted by stars, the top of that query is:

| Repo | Stars | What it actually is |
|---|---|---|
| [vercel-labs/agent-desktop](https://github.com/vercel-labs/agent-desktop) | 27,561★ | Desktop **computer-use** agent |
| [vercel-labs/ui](https://github.com/vercel-labs/ui) | 8,160★ | Component library |
| [iFurySt/open-computer-use](https://github.com/iFurySt/open-computer-use) | 3,124★ | Computer-use agent |
| [agent-sh/computer-use-linux](https://github.com/agent-sh/computer-use-linux) | 972★ | Computer-use agent |

**In agent tooling, "accessibility" names the operating system's accessibility API — the tree a
computer-use agent reads to click things — and has nothing to do with conformance for disabled users.**
`topic:accessibility stars:>=300` (237 repos) is contaminated the same way: its number-one result is
[gkd-kit/gkd](https://github.com/gkd-kit/gkd) at **45,683★ (GPL-3.0)**, an Android automation tool that
drives the accessibility *service* to skip ads. Second is a speech-to-text app; third a PDF loader.

This is the identical failure class as the `hopperOptimizations` Minecraft trap recorded in `agents/top.md`
and the "workforce = a fleet of AI agents" trap recorded in pass 11 — but far larger, because the inflation
factor here is roughly **100×**, and because the collision term is a *real accessibility concept*, so it
survives a human skim. **Any supply estimate for this plane taken from `accessibility mcp`,
`topic:accessibility` or `accessibility agent stars:>=50` (125) is wrong by two orders of magnitude.**

The clean queries, measured the same hour:

| Query | Results | Reading |
|---|---|---|
| `european accessibility act` | **60** | Ceiling **6★**. A live EU law with court injunctions and ~zero tooling |
| `alt text generation stars:>=50` | **3** | And see below — only **one** is real |
| `accessibility conformance report` | 39 | The VPAT/ACR deliverable is barely automated |
| `EN 301 549` | 139 | The harmonised standard itself |
| `axe-core stars:>=100` | 9 | The engine's own ecosystem is small and concentrated |
| `ecommerce accessibility stars:>=10` | 10 | The retail intersection, in full |

### `alt text generation` returns three repositories worldwide, and two of them are collisions

This is the **AI deliverable** of the plane — a storefront with 400,000 SKUs needs 400,000 image
descriptions, and no human writes those. Measured supply at ≥50★:

| Repo | Stars | Licence | Push | Verdict |
|---|---|---|---|---|
| [ASUCICREPO/PDF_Accessibility](https://github.com/ASUCICREPO/PDF_Accessibility) | 138★ | MIT | 2026-10-16 | **Real**, and the only one |
| `Sfedfcv/redesigned-pancake` | 284★ | **none** | 2021-05-16 | Collision; no licence, five years dead |
| `Ronald106/Surviv.io` | 60★ | **none** | 2020-03-08 | Collision — a **browser game** |

**One real repository, and it does PDFs, not product images.** The highest-volume, most obviously
automatable accessibility task in retail has no open-source implementation at all. Contrast the
general-purpose vision tier, which is enormous and permissive —
[openai/CLIP](https://github.com/openai/CLIP) (MIT, 34,684★), [salesforce/BLIP](https://github.com/salesforce/BLIP)
(BSD-3-Clause, 5,698★, **archived 2026-03-03**), [haotian-liu/LLaVA](https://github.com/haotian-liu/LLaVA)
(Apache-2.0, 25,097★, no push since 2024-08-12). The models to do this are permissive and sitting there.
**The missing artefact is the retail wiring, which is exactly the shape of margin this KB keeps finding.**

### Citation-returning agents: not found in this plane, and that is the finding

Passes 10 and 11 both recorded agents that refuse to answer without a cited source (an emission-factor
agent, `jp-payroll-mcp`), and the legal KB recorded the same discipline. **No accessibility agent located
in this pass returns the WCAG success criterion or the EN 301 549 clause with its finding.** Given that EAA
enforcement so far is *fix-it orders with deadlines* rather than fines, the citation and the date are the
deliverable — and `shipmindlabs/a11ytrail` (2★, pushed 2026-11-24) is the only repo whose *name* even
suggests it understands that. **This is the clearest unoccupied position the plane offers.**

## 2026-11-30 (pass 11) — the labour obligation plane

**Measured this pass.** `fair workweek` returns **three repositories in all of GitHub**, all at **0★**, and
**all three pushed in the eight days before this measurement** — 2026-11-23, 2026-11-26, 2026-11-28. That
is not a trend line, it is an *ignition*: the query had no meaningful supply at all, and three independent
artefacts appeared in one week.

| Repo | Licence | Stars | Push | Note |
|---|---|---|---|---|
| [ebeirne/worker-consent-kit](https://github.com/ebeirne/worker-consent-kit) | MIT | 0★ | 2026-11-26 | NYC Fair Workweek pay rules as code + bilingual EN/ES consent-reply reader with a held-out eval |
| [ebeirne/shift-cover](https://github.com/ebeirne/shift-cover) | **no licence file** | 0★ | 2026-11-28 | The product built on the kit above |
| [lobojoel2003/Shiftowed](https://github.com/lobojoel2003/Shiftowed) | app GPL-3.0 + **`packages/rules/` MIT** | 0★ | 2026-11-23 | Ten machine-readable US ordinance files, ~93 KB |

**The agentic layer in this plane wraps vendors, not statutes** — and it is fresh. Six of the ten agents
tabulated in `agents/top.md` this pass were pushed in November 2026: `kimai-clock` (MIT, 47★, 2026-11-29),
`biometric_integration` (MIT, 17★, 2026-11-26), `mcp-factorial` (MIT, 4★, 2026-11-21), `kimai_mcp` (MIT,
49★, 2026-11-19), `kemai` (MIT, 111★, 2026-11-16). Two *separate* authors published independent MCP servers
for the same vendor, 7shifts, seven weeks apart (2026-05-31 and 2026-07-20), both MIT, both at 0★ — nobody
is coordinating, and the duplication is itself the signal that the vendor API is the only stable surface.

**Curve shape.** Unlike the EPR plane of pass 10 (where a deadline accumulated repositories but not
*adoptable* ones), this plane has a licence-clean curve and no star curve at all: 10 of 10 agent rows are
MIT, but the ceiling is 111★ and the median is under 20★. **Permissive and new, with no adoption yet.**

**Contrast with the legal/tax KB, same month.** That pass found an agentic layer organised **by
jurisdiction**, one server per country, each wired to a *state* endpoint, and none wrapping a tax vendor.
This pass found the exact inverse: organised **by vendor**, with one statutory artefact
(`jp-payroll-mcp`, MIT, 3★, Japan — which returns the governing article or circular 通達 with each answer)
and one ordinance artefact (`worker-consent-kit`, NYC). The discriminating variable is whether the state
publishes an addressable endpoint. For labour scheduling, in every jurisdiction measured, it does not.

**Citation-returning agents, third independent sighting.** `jp-payroll-mcp` returns the statutory basis
with every computation. This KB recorded the same discipline in pass 10 (an emission-factor agent that
refuses to answer without a cited source) and the legal KB recorded it as its evidentiary-capacity pattern.
Three industries, three independent authors, same design choice: **in a regulated plane the citation is the
product, not the number.**

## 2026-11-29 (pass 10) — the packaging EPR, fee & material-reporting plane

**What moved on the agent side of packaging and environmental compliance**, measured 2026-11-29. The theme:
**there is no packaging-EPR agent at all**, and the adjacent carbon/emission-factor agent tier is small,
young, mostly MIT, and almost entirely unstarred. Licences read as bytes; dates are `pushed_at` (any branch).

| Layer | Repo | Licence (read, bytes) | Stars | `pushed_at` | Note |
|---|---|---|---|---|---|
| Moving — GenAI footprint | [mlco2/ecologits](https://github.com/mlco2/ecologits) | **MPL-2.0** (16724 B) | 364★ / 36f | 2026-11-26 | Footprint of *remote* LLM calls. My own detector misread this as AGPL; see the defect note in `repos/foundations.md`. |
| Moving — compute footprint | [mlco2/codecarbon](https://github.com/mlco2/codecarbon) | **MIT** (1134 B) | 1956★ / 360f | 2026-11-22 | The only project in this tier with real adoption. What lets you report the footprint of the AI you sell. |
| New here — factors over MCP | [greencalculus/greencalculus-mcp](https://github.com/greencalculus/greencalculus-mcp) | **MIT** (1069 B) | 0★ / 0f | 2026-09-16 | 12 tools, each factor returned **with its source**. Provenance is the product. |
| New here — GHG Protocol over MCP | [agirgol/mcp-carbon-server](https://github.com/agirgol/mcp-carbon-server) | **MIT** (1070 B) | 1★ / 0f | 2026-08-19 | Small, permissive, usable. |
| New here — CSRD over MCP | [DasClown/climate-csrd-mcp](https://github.com/DasClown/climate-csrd-mcp) | **MIT** (1085 B) | 0★ / 0f | 2026-05-14 | Six months static. Reference, not dependency. |
| ⚠️ New here — PCF workspace driver | [HiQ-AI/jimu-lca-mcp](https://github.com/HiQ-AI/jimu-lca-mcp) | **Apache-2.0** (11356 B, full) | 0★ / 0f | 2026-10-27 | **Pass 8's MCP trap exactly: a real, full Apache grant over a client for a closed SaaS engine.** |
| 🔴 Unusable — factor matching | [Nikeandocean/carbon-factor-matcher](https://github.com/Nikeandocean/carbon-factor-matcher) | **NO LICENCE FILE** | 1★ / 0f | 2026-09-01 | The most useful idea in the tier, and you cannot touch it. PyPI distribution grants nothing. |
| 🔴 Unusable — CBAM drafting | [samx-zh/CarbonLot](https://github.com/samx-zh/CarbonLot) | **NO LICENCE FILE** | 0★ / 0f | 2026-07-18 | Right shape (scope test → draft filing), wrong licence status. |

**The week's real signal is an absence with a date on it.** Searched `EPR`, `extended producer
responsibility`, `eco-modulation`, `deposit return`, `packaging compliance` against agent and MCP
vocabulary: **zero agents.** Meanwhile the EU's recycled-content calculation implementing act is due
**31 December 2026 — 32 days from this measurement** — and PPWR's ban on misleading recyclability claims
has been enforceable since **12 August 2026**. The agent-shaped work here (defend a claim, cite a factor,
draft a filing) has a live legal trigger and no incumbent.

**Prediction for the next retail pass to check:** if the deadline→tooling thesis holds in its *refined*
form (see `intel/trends.md` trend 1), the first EPR agents to appear will wrap **DEFRA's APIs**, not a
producer's private filing — because the UK is the only place in this plane where a stable public API exists
to wrap. **If an EPR agent appears in 2027 wrapping a commercial compliance vendor's API instead, the
refinement is wrong — strike it.**


## 2026-11-29 (pass 9) — the search, discovery & relevance plane

**What is new this week on the agent side of retail search**, measured 2026-11-29. The theme: the
*reranking* layer is committing hard, and it is all permissive — while nothing retail-specific exists above
it.

| Agent / toolkit | Repo | License | Stars | Last push | Why it is moving |
|---|---|---|---|---|---|
| RankLLM | [castorini/rank_llm](https://github.com/castorini/rank_llm) | Apache-2.0 | 722 | **2026-11-28** | LLM listwise reranking, pushed yesterday. The agent-shaped end of ranking |
| Pyserini | [castorini/pyserini](https://github.com/castorini/pyserini) | Apache-2.0 | 2,239 | **2026-11-28** | Reproducible retrieval + evaluation, pushed yesterday |
| XERJ | [xerj-org/xerj](https://github.com/xerj-org/xerj) | Apache-2.0 | 22,678 | **2026-11-29** | An MCP-server search engine aimed squarely at agents, pushed today — ⚠️ but its release binaries carry proprietary Query-1 model crates (see `agents/top.md`) |
| Infinity (serving) | [michaelfeil/infinity](https://github.com/michaelfeil/infinity) | MIT | 2,993 | 2026-11-12 | Embedding + reranker serving; the cost floor under any catalogue-scale rerank |
| FlagEmbedding | [FlagOpen/FlagEmbedding](https://github.com/FlagOpen/FlagEmbedding) | MIT | 12,367 | 2026-10-27 | The BGE model family that most of the above actually calls |
| Metarank | [metarank/metarank](https://github.com/metarank/metarank) | Apache-2.0 | 2,460 | 2026-10-06 | The only deployable ranking *service*; slowing (≈7 weeks) but not dormant |

**Moving the other way:** [AnswerDotAI/rerankers](https://github.com/AnswerDotAI/rerankers) (Apache-2.0,
1,645★) has not been pushed since **2025-12-20** — ~11 months. A unified API over rerankers is exactly the
abstraction that decays fastest when the models beneath it move.

**The dog that did not bark.** `shopping agent product discovery stars:>=100` → **0** and
`MCP server product catalog search stars:>=50` → **0**. Eight weeks of agentic-commerce protocol news in
this KB, and still nothing that lets an agent *search a retailer's catalogue* natively. The protocols
(pass 1) let an agent check out; nothing lets it browse.

## 2026-11-28 (pass 8) — the fresh & perishable food plane

**This week's signal is an inversion of the last seven passes: the agent tier in this plane is the healthy
part.** Six verified agent surfaces, five permissively licensed (Apache-2.0, ISC, 3× MIT), two with
commits in the last five days. Compare pass 7's buying plane — seven repos, 42 stars, three unusable for
want of a licence. The difference is not maturity, it is **that a public dataset exists to wrap**: Open
Food Facts (1,220★, AGPL-3.0, pushed 2026-11-28, the day of this pass) has produced at least eight
third-party MCP servers, while the buying office has no public dataset and produced none.

**Freshest this week:** `cyanheads/openfoodfacts-mcp-server` (Apache-2.0, 2★, **2026-11-24**),
`borgels/mcp-server-fooddata-dk` (ISC, 0★, **2026-11-21**), `nohosa001-pixel/eudr-compliance-agent`
(MIT, 0★, **2026-11-25**), `Vortx-AI/eudr-plugin` (Apache-2.0 scoped, 0★, **2026-11-26**).

**Two of those four are EUDR agents committed in the last three days**, against an EU deadline of
**30 December 2026 — 32 days from this measurement**. That is the clearest instance this KB has recorded of
*a date producing code*: see `intel/trends.md` for the full version of the claim and the falsifiable
prediction attached to it.

**New licence shape, and it is an MCP-specific trap:** `Vortx-AI/eudr-plugin` carries a genuine Apache-2.0
file of **953 bytes** (the full text is ~11,350) whose closing paragraph states that it covers the manifest,
skills and MCP declaration only — *"the eudr.dev service those files connect to, whose runtime is closed"*.
A permissively-licensed MCP server can be an open wrapper on a closed engine, and the manifest is exactly
where that is invisible. Recorded in `agents/top.md` as a rule for all twelve industries.

**Measured empty this week, and these are the useful zeros:** no agent for the **cold chain**, none for the
**markdown decision**, none for **HACCP record-keeping**, and **no official Open Food Facts MCP server** —
all eight are third-party. `MrBridgeHQ/open-food-facts-mcp` was described in search results feature by
feature and **does not exist** (`ls-remote` 404 signature) — the second confidently-described dead slug this
KB has caught, after pass 6's `hotwax/poorti`.

## 2026-11-26 (pass 7) — the merchandise planning, buying & trade-funds plane

**The headline is a zero.** Every agent-shaped repo in the buying/planning plane, verified today:
`Appointat/Responsive-AI-Clusters-in-Supply-Chain` (Apache-2.0, 40★, **dead since 2024-03-28**),
`lxingwei81-ux/supplypilot-agent` (MIT, 2★, 2026-09-20), `kavya2693/agentic-supply-planning` (MIT, 0★,
2026-10-08), `Enterprise-DNA-OS/trade-promotions-for-claude-code` (MIT, 0★, 2026-10-18),
`mraisback/supply-chain-agent` (**no license**, 0★), `shiva-shivanibokka/Supply-Chain-Demand-Agent`
(**no license**, 0★), `praditya7/Supply-Chain-Agent` (**no license**, 0★).

**Seven repos, 42 stars, three unusable for want of a license file.** [measured 2026-11-26]

What moved this week is not the agents — it is the **curated lists**. Three appeared or were refreshed in
the last six weeks (`Awesome-Retail-Assortment-Planning` MIT 6★ pushed 2026-11-16,
`Awesome-Retail-Merchandising-Cloud` MIT 0★ 2026-10-11, `Awesome-Consumer-Goods-CRM` MIT 0★ 2026-10-12),
plus `kishorkukreja/awesome-supply-chain` (MIT, 102★, 2026-10-06), which ships **agent skills** for Claude
Code and Codex including a planogram-optimization skill. Somebody is actively mapping this plane and
almost nobody is watching. Lists are appearing faster than implementations — read that as demand without
supply, which is the buy signal, not the warning.

**Contrast worth keeping:** on the agentic-commerce side `google-agentic-commerce/AP2` alone holds 3,286★
under Apache-2.0. The sell side of retail has three well-starred Apache-2.0 protocols; the buy side has
42 stars in total. Attention is going to the checkout, not the buying office.

**One agent pattern is worth stealing even at 0★:** `agentic-supply-planning` gates large or urgent
purchase orders on explicit planner approval and writes every agent step to an audit log. That shape —
agent proposes, human approves above a threshold, every step auditable — is what makes a planning agent
deployable in a buying office. Take the shape, leave the lubricants data.

## 2026-11-23 (pass 6) — the fulfilment plane

**Plane opened this pass:** everything after the money moves — promise, pick, label, route, prove.
Chosen because the five planes already in this KB (product data, store, retail media, returns, price)
all stop at checkout, and the reverse flow was mapped in pass 4 while the *forward* flow never was.

**New agent rows (all verified by `git ls-remote` + raw-file licence read, 2026-11-23):**

| Agent / repo | License | Stars | Last push | Why it is here |
|---|---|---|---|---|
| https://github.com/codespar/mcp-dev-latam | MIT | 279 | 2026-11-13 | Carrier labels, shipping quotes and tracking as MCP tools for 6 LATAM countries — the step that measures as **zero worldwide** |
| https://github.com/beckn/beckn-onix | MIT | 101 | 2026-11-19 | Reference node for the Beckn network behind ONDC's Open Delivery Protocol |
| https://github.com/GoogleCloudPlatform/dpi-accelerator-beckn-onix | Apache-2.0 | 11 | 2026-11-13 | Google Cloud deployment path for the above |
| https://github.com/Shopify/active_fulfillment | MIT | 155 | 2024-09-24 | Carrier-neutral fulfilment-service library; **dormant 2 years**, reference only |
| https://github.com/kraenhansen/nemlig-mcp | MIT | 42 | 2026-10-15 | Small worked example of an agent booking a grocery delivery slot (Denmark) |
| https://github.com/cargofy/ATLAS | **none — badge lies** | 20 | 2026-03-06 | Only logistics-specific MCP server found; Apache badge, no licence file on any branch |

**What moved on the protocol layer since cycle 8 (re-measured, not assumed):**

| Repo | Cycle 8 | 2026-11-23 | Delta |
|---|---|---|---|
| Universal-Commerce-Protocol/ucp | 3,515 | 3,517 | +2 |
| agentic-commerce-protocol | 1,607 | 1,609 | +2 |
| google-agentic-commerce/AP2 | 3,281 | 3,283 | +2 |
| anthropics/commerce-agents | 3,497 | 3,502 | +5 |
| NVIDIA-AI-Blueprints/Retail-Agentic-Commerce | 89 | 89 | 0 |
| Shopify/ucp-cli | 84 | 84 | 0 |

Two days, near-zero movement. Recorded because cycle 8 caught *fabricated* growth curves in this KB;
a flat, boring, re-measured delta is the evidence that this pass did not invent one.

**⚠️ The headline agent finding is a defect, not a repo:** the two agentic-commerce protocols type a
delivery timestamp pair that **means different things**. ACP types `earliest_delivery_time` /
`latest_delivery_time` (when the shopper *receives* it). UCP types `earliest_fulfillment_time` /
`latest_fulfillment_time` (when the merchant *hands it off*). Any adapter that maps one onto the other
silently drops the entire transit time from the promise. Details and file paths in `intel/trends.md`.

**Collision caught this pass:** `fulfillment agent` is a Dialogflow term. Four of the five repos it
returns are chatbot webhook libraries. Third industry-word collision in this KB after "hoppers" and
"returns".

## 2026-11-23 (pass 5) — the price plane

**Plane opened this pass:** the price itself. Chosen by a 46-term vocabulary probe
against all eight KB files **before** any web search: `elasticit`, `dynamic pric`,
`competitor pric`, `price scrap`, `unit price`, `drip pricing`, `shrinkflation`,
`algorithmic collusion`, `personalized pricing`, `clearance`, `revenue
management`, `coupon`, `bundl` and `cross-sell` were all at **literal zero**. The
19 hits for `markdown` were the file format.

**New and alive in the agent layer — two repos, and the smaller one matters more:**

| Agent / repo | License | Stars | Last push | Why it is here |
|---|---|---|---|---|
| [offerkit/offerkit](https://github.com/offerkit/offerkit) | MIT (1073 B read) | 58★/173 refs | 2026-11-20 | Agent-**first** promotion engine, not agent-adapted: the MCP server is a first-class surface and **every mutating endpoint declares a risk level** (`safe`/`mutating`/`destructive`) so the LLM host renders the right confirmation. The design pattern is worth more than the code. |
| [zanreal-labs/medusa-consumer-compliance](https://github.com/zanreal-labs/medusa-consumer-compliance) | MIT (1064 B read) | **0★**/21 refs | 2026-11-22 | One day old. The **only** code implementation of a pricing *duty* found in any region: Omnibus 30-day reference price, unit prices, personalised-pricing disclosure. Append-only price history that never edits a recorded price. |

**This pass corrected two of this KB's own claims**, both produced by a single
GitHub query each and then quoted as fact by four later sections:
`entity resolution record linkage stars:>=500` **still returns 0** while `splink`
(MIT 2594★), `dedupe` (MIT 4531★) and `zingg` (AGPL 1275★) all exist — the fifth
measured search false negative here; and retail elasticity **does** have a
permissive floor in `pymc-marketing`'s `customer_choice/bayesian_blp.py`
(Apache-2.0, 1314★), documented for *"Nielsen / IRI / retailer-scanner"* panels.

**No pricing-agent boom — measured.** `pricing agent created:>2026-06-01
stars:>=20` returns **36 repos and zero retail pricing agents** (App Store PPP
updaters, trading agents, an agent-authorization gateway, startup skill packs).
`competitor monitoring stars:>=50` → **2**, neither retail.
`price intelligence stars:>=20` → **23**, whose two most on-topic hits are
Microsoft's dead Cortana solutions (2017 and 2023).

**The week's sharpest trap — collision *inside* a correct dependency.**
`pymc-marketing` contains `mmm/price_response.py`, which a grep for *elasticity*
finds and which prices a **delivered media unit** (auction bid-up, rate-card
tiers), not a retail product. Cycle 8 shipped a Minecraft hopper mod as inventory
intelligence by matching a *repository* name; this is the same error one level
down, matching a *file* name inside an excellent repo. Read the docstring.

**Contamination, third family in the pricing vocabulary.** `pricing engine
stars:>=200` returns a Unity text engine (`LightSideKittens/UniText`, 720★) and
two Claude/Codex **marketing skill packs** (`Yuzzyuk/marketing-os` 580★,
`holy-templar/marketing-agi` 243★). Cycle 8 caught this family in `ecommerce mcp`;
it has spread. Excluded deliberately.

**Dormancy / licence check on what gets recommended:**
`ivorpad/mercadona-cli` (338★, self-described *"agent-friendly"* grocery CLI) has
**no licence file** on `main`; `flix-tech/RevPy` (MIT, 50★) dead **2023-07-06**
and airline-oriented; `Azure/cortana-intelligence-price-analytics` (MIT, 38★) dead
**2023-06-27**; `Azure/cortana-intelligence-price-optimization` (90★) dead
**2017-09-05** and **no licence file**.

---

## 2026-11-23 — the returns & recovery plane

**Plane opened this pass:** retail's reverse flow (prevent → authorise → move →
grade → decide → recover/detect). Chosen by vocabulary probe, not by web
search: `RMA`, `returns fraud`, `routing`, `BOPIS` and `takeback` were all at
**zero mentions** across all eight KB files this morning.

**What is new and alive in the agent layer — all two of it:**

| Agent / repo | License | Stars | Last push | Why it is here |
|---|---|---|---|---|
| [budna-marketplace/recommerce](https://github.com/budna-marketplace/recommerce) | MIT | 16★/1f | 2026-11-09 | Agent skills for comparing new vs pre-owned items. The only agent-shaped recommerce artifact in open source. |
| [Pragatheswar-72/support-agent](https://github.com/Pragatheswar-72/support-agent) | MIT | 6★/4f | 2026-07-01 | LangGraph orchestrator routing to specialist support agents. A shape to copy, not a dependency. |

**The week's sharpest measurement — the keyword collision that nearly produced
fake rows.** `returns agent` returns **2464 repos and zero relevant ones**; its
top hit at 162★ is a Brainfuck web app that *"returns your user-agent to you"*.
`returns management` returns **3134 repos**, all portfolio analytics and library
lending. In this industry the word "returns" is genuinely ambiguous — it also
corrupted a KPMG APAC statistic, where *"returns exceeding 10% from AI
initiatives"* means **return on investment**, not merchandise. Search
`RMA` / `reverse logistics` / `disposition` instead.

**Dormancy check on what the listicles recommend:** `safe-graph/DGFraud`
(Apache-2.0, 766★) last pushed **2022-04-20**; `safe-graph/UGFraud`
(Apache-2.0, 134★) **2022-04-18**; `bcmi/DCI-VTON-Virtual-Try-On` (MIT, 508★)
**2023-12-06**. All three are still presented as current options for returns
fraud and try-on. They are not.

**Measured empty (2026-11-23):** `disposition engine` → 22 repos, 0 relevant ·
`takeback trade-in` → **0 repos** · `liquidation deadstock` → 1 repo, 0★ ·
`refund agent llm` → nothing on topic above 9★. The agent that *decides* a
return's fate does not exist in open source.

## 2026-11-22 (pass 3)

**Plane added this pass: retail media — agents that buy and sell advertising.**
"Retail media", "advertising" and "clean room" had **zero hits across all eight
files** before today.

**New this week — agentic advertising became buildable.**

- **[prebid/salesagent](https://github.com/prebid/salesagent)** — Apache-2.0
  (10767B), 2354 refs, last commit **2026-11-23 (0d — landed during this
  pass)**. Implements the **AdCP sales-agent role**: exposes ad inventory to AI
  agents over **MCP and A2A**, 16 AdCP tools, Google Ad Manager integration,
  multi-tenant isolation. Self-declared **alpha**; `v2.0.0` introduced breaking
  changes. Pins the `adcp` SDK exactly with a CI guard that fails on drift.
- **[adcontextprotocol/adcp](https://github.com/adcontextprotocol/adcp)** —
  Apache-2.0 (10767B), **8610 refs**, last commit **2026-11-22 (0d)**. The
  protocol itself: discovery, media buying, creative, audience activation,
  reporting, carried over MCP + A2A. Ships `CHARTER.md` and `IPR_POLICY.md`.
  Launched by an adtech coalition in Oct 2025 at v2.0.0; docs now at v3.2.x.
- **[Setupad/salesagent](https://github.com/Setupad/salesagent)** — Apache-2.0
  (10767B), 10 refs, 2026-10-19 (34d). A second independent implementation of
  the sales-agent role.

**The rival standard is a README.**
[IABTechLab/AAMP](https://github.com/IABTechLab/AAMP) — Apache-2.0 (11356B),
**5 refs**, 2026-09-22 (61d) — contains **exactly two files, `LICENSE` and
`README.md`, and one commit.** Trade press describes AdCP and AAMP as rivals
splitting the industry; the repositories are 8610 refs against 5. This measures
GitHub presence, not whether a spec document exists elsewhere — but you cannot
build against AAMP from GitHub today. The AdCP FAQ states the two are **not
wire-compatible**. Prediction to score later: if AAMP is real competition it
gains implementation code before **2027-05-22**.

**Dormancy correction — Robyn is not alive, and its branch hides it.**
[facebookexperimental/Robyn](https://github.com/facebookexperimental/Robyn)'s
**default branch is `accuracy/allocator_v2_fixes`**, a feature branch last
touched 2024-11-21. Its `main` is **2025-06-27 — 513 days dormant.** 2026 MMM
commentary still lists it as one of two "open-source giants" beside Meridian.
A plain `git clone` gets the stale feature branch; default-branch tooling
reports a wrong 731 days. **Measure `main` by name.**

**Slug hygiene:** `adcontextprotocol/salesagent` = `prebid/salesagent` —
identical HEAD `dcd14d0f`, identical 2354 refs, therefore one repo under a
redirect, not two. Canonical: `prebid/salesagent`.

**Keyword collision, reproduced live:** `retail media network stars:>=10`
returns three repos and **all three are Windows-7/Minecraft DxDiag dumps**
(`dovnel/Win-7`, `denman2328/Help`, `Camus777/Minecraft`). Same failure mode as
cycle 8's Minecraft hopper mod shipped as retail inventory intelligence.
Nothing from that query was written as data.

## 2026-11-22 (pass 2)

**Theme: there is no store-operations agent — the agent surface over the store is an MCP server bolted to
the ERP.** Earlier today this file tracked the agent layer above the *catalogue*. The measurement that
matters now is that the agent layer above the *store* does not exist as agents at all; it exists as
wrappers around Odoo and ERPNext, because that is where the till, the stock ledger and the country tax
localisation already live. All rows measured 2026-11-22.

| Movement | Repo | License | ★ / forks | Last push | Why it is trending |
|---|---|---|---|---|---|
| New to this KB | [ivnvxd/mcp-server-odoo](https://github.com/ivnvxd/mcp-server-odoo) | **MPL-2.0** (LICENSE 16725 B) | 419★ / 190f | **2026-11-22 (same day)** | The strongest store-plane agent surface in open source. Exposes Odoo models over MCP, which means POS sessions, stock moves, pricelists and `l10n_*` fiscal modules. MPL-2.0 is file-level copyleft — new files stay proprietary. |
| New to this KB | [marcfargas/odoo-toolbox](https://github.com/marcfargas/odoo-toolbox) | **LGPL-3.0** (7652 B) | 44★ / 116 refs | 2026-10-26 | TypeScript SDK + CLI + MCP server + skill modules, CI-tested against live Odoo. The TS-stack counterpart to the row above. |
| New to this KB | [hachecito/odoo-mcp-improved](https://github.com/hachecito/odoo-mcp-improved) | MIT (1072 B) | 49★ / 6f | 2026-11-18 | Sales- and stock-specific MCP tools rather than generic model access. |
| New to this KB | [nasroykh/foxmayn_frappe_cli](https://github.com/nasroykh/foxmayn_frappe_cli) | MIT | 16★ | 2026-11-11 | Frappe/ERPNext CLI, MCP server and desktop app. Small, permissive, current. |
| **Maintenance alert** | [rakeshgangwar/erpnext-mcp-server](https://github.com/rakeshgangwar/erpnext-mcp-server) | MIT (1071 B) | 131★ / 12 refs | **2026-04-25 (211 days)** | The best-known ERPNext MCP server has not moved in seven months. Usable, not maintained — and ERPNext is where the India GST localisation lives. |
| **Licence alert** | [ultralytics/ultralytics](https://github.com/ultralytics/ultralytics) | **AGPL-3.0** (34523 B) | 63669★ / 12024f | 2026-11-22 | Not new, but newly relevant: every shelf-vision repo surfaced by search is built on it, so **the entire visible open-source shelf-vision corpus is AGPL-derived.** The network clause reaches a hosted store-analytics service. |
| **The permissive alternative** | [roboflow/supervision](https://github.com/roboflow/supervision) | **MIT** (LICENSE.md 1065 B) | 51699★ / 4964f | 2026-11-20 | Detector-agnostic tracking, polygon zones, line counters. The reason a licensable store-vision build is possible at all — see `compose/patterns.md` Pattern 12. |
| **Tool, not agent** | [TimefoldAI/timefold-solver](https://github.com/TimefoldAI/timefold-solver) | **Apache-2.0** (11358 B) | 1879★ / 244f | 2026-11-20 | Listed here because the correct use is *as an agent's tool*: solver for feasibility, agent for negotiation. Maintained successor to OptaPlanner (3512★), whose own description now redirects elsewhere. |

**Per-row audit of claims made about the agent layer this week:** 8 of 8 rows verified by `ls-remote` for
existence and by reading the licence file at source. Four repos whose GitHub API licence field reads
`NOASSERTION` were resolved to real licences by reading the file — none of them was actually unlicensed.

**Measured empty, and recorded as empty:** `retail execution store audit mobile stars:>=5` → **0 results
worldwide**. The store-task-execution category that Yoobic, Zipline and Flip sell into has no open-source
entry point at any star threshold. `order management fulfillment stars:>=100` → **0**.
---

## 2026-11-22

**Theme of the week: the catalogue, not the checkout.** Last week's section tracked protocol
implementations. This week the measurement that matters is that the agent layer *above* the catalogue is
one repo wide.

| Movement | Repo | License | ★ / forks | Last push | Why it is trending |
|---|---|---|---|---|---|
| New to this KB | [NVIDIA-AI-Blueprints/Retail-Catalog-Enrichment](https://github.com/NVIDIA-AI-Blueprints/Retail-Catalog-Enrichment) | Apache-2.0 | 47★ / 26f | 2026-11-18 | Pushed four days before this pass. NVIDIA now ships **both** halves of agentic retail: the commerce agent (`Retail-Agentic-Commerce`, 89★, pushed 2026-11-20) and the catalogue enrichment that feeds it. The only `catalog enrichment ai stars:>=20` result worldwide. |
| New to this KB | [gs1/GS1_DigitalLink_Resolver_CE](https://github.com/gs1/GS1_DigitalLink_Resolver_CE) | Apache-2.0 | 65★ / 45f | 2026-11-02 | The standards body itself maintains a permissive resolver — the inverse of what this KB's media pass found, where the standards bodies' code was unlicensed or closed. Directly usable as an agent tool. |
| **Maintenance alert** | [agentic-commerce-protocol](https://github.com/agentic-commerce-protocol/agentic-commerce-protocol) | Apache-2.0 | 1610★ | **2026-07-18 (127 days)** | ACP's default branch has not moved in over four months, and its product-feed RFC is still marked `Status: Proposal / Version: unreleased`. Stars kept rising; the repo did not. |
| **Maintenance alert** | [google-agentic-commerce/AP2](https://github.com/google-agentic-commerce/AP2) | Apache-2.0 | 3283★ | **2026-06-17 (158 days)** | The payment-mandate standard is the *most* dormant of the three. |
| Still alive | [Universal-Commerce-Protocol/ucp](https://github.com/Universal-Commerce-Protocol/ucp) | Apache-2.0 | 3516★ | 2026-11-21 | The only one of the three standards under active maintenance. |
| Active, unverified licence | [sodadata/soda-core](https://github.com/sodadata/soda-core) | `NOASSERTION` (not read) | 2463★ | 2026-11-22 | Logged because data contracts are the obvious vehicle for catalogue rules — and logged *with* its licence marked unresolved rather than guessed. |

*Per-row audit of the 2026-11-21 section below: all rows re-checked, none found dead. ACP and AP2 are
re-listed above because their **last-push dates** were not recorded yesterday and change the reading.*

## 2026-11-21

**Theme of the week: the official vendor agents arrived, and they are permissively licensed.**

| Agent / tool | Repo | License | Stars | Last push | Why it is trending |
|---|---|---|---|---|---|
| Shopify UCP CLI | [Shopify/ucp-cli](https://github.com/Shopify/ucp-cli) | MIT | 84 | 2026-11-09 | **New.** Shopify's own shopping skill for AI agents, and it is MIT. First-party commerce-platform agent code under a permissive licence is a genuine first. |
| NVIDIA Retail Agentic Commerce | [NVIDIA-AI-Blueprints/Retail-Agentic-Commerce](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce) | Apache-2.0 | 89 | 2026-11-20 | **New slug.** Reference implementation of **both** ACP and UCP — the only one found that covers both. Supersedes the `NVIDIA-RetailBlueprint` slug earlier cycles cited, which does not resolve. |
| Commerce Agents | [anthropics/commerce-agents](https://github.com/anthropics/commerce-agents) | Apache-2.0 | 3,497 | 2026-11-16 | Shopping **and merchant-side** agent blueprint with retail/telecom/entertainment examples. Now the best-documented starting point in the sector. |
| eBay MCP | [YosefHayim/ebay-mcp](https://github.com/YosefHayim/ebay-mcp) | MIT | 201 | 2026-11-20 | Live marketplace pricing and listings as agent tools — the comparables feed for a pricing agent. |
| Wocart | [bighadj22/Wocart](https://github.com/bighadj22/Wocart) | Apache-2.0 | 426 | 2026-11-16 | Permissive AI cart layer over the GPL WooCommerce estate — the clean way into the WordPress SMB install base. |
| CommerceAgentBench | [Accio-org/CommerceAgentBench](https://github.com/Accio-org/CommerceAgentBench) | Apache-2.0 | 1,310 | 2026-08-29 | Not new this week, but newly relevant: stateful replicas of real stores, so agent claims can be proven before a client trusts them. |

**Measured context — there is still no retail agent boom.** `retail agent created:>2026-06-01 stars:>=50`
returns **2** repos worldwide; `retail AI agent stars:>=100` returns **2**. What grew is the *protocol and
access* layer, not the agent population. Fourth industry in this rotation to measure the same thing.

**Negative result worth recording:** the `ecommerce mcp` / `commerce mcp` queries are now dominated by
Claude-Code **marketing and SEO skill packs** (`AgriciDaniel/claude-seo` 31,209★, `nexscope-ai/eCommerce-Skills`
1,474★, `CosmoBlk/email-marketing-bible`, `kangise/ecommerce-ai-skills`, `thatrebeccarae/claude-marketing`).
These are real and popular but they are content-marketing tooling, not retail agents. The media KB shipped
eight such repos as its headline agents before catching it — they are excluded here deliberately.

## History — 2026-07-02 (preserved verbatim; rows unverified at the time of writing)

> ⚠️ **Audited 2026-11-21.** This section was byte-identical to `repos/trending.md`, and most rows were
> 0-star noise rather than trending agents. Measured now: **`indmdev/indmshopbot` (listed first, "the best
> Telegram Shopping Bot") is a DEAD SLUG — refs=0**, as is **`Blakew316/shopconnect`**.
> `gz-yami/mall4j` is real (5,329★, AGPL-3.0, pushed 2026-11-16) and was correctly licensed here.
> `Jaal-Yantra-Textiles/v2` is 20★ and unlicensed; `AneeshYadav2419/multivendor-ecom` 1★ unlicensed;
> `MeaFew/shoplytics` 0★ (real slug is `MeaFew/Shoplytics`); `officialmrcoder/New-Mughal-Paint` 0★;
> `Svyatoslavpech/retail-ai-store-level-intelligence` 0★; `IFAKA/shelfops` 0★ and unlicensed. The
> `woocommerce` row's "?" licence is **GPL-2.0**. No row in this section was a retail *agent*.

> Última actualización: 2026-07-02

| Nombre | Licencia | Descripción | Stars |
|--------|----------|-------------|-------|
| [indmshopbot](https://github.com/indmdev/indmshopbot) | MIT | InDMShopBot: The best Telegram Shopping Bot For Sellers, The Shop Bot is a Class | 29 |
| [mall4j](https://github.com/gz-yami/mall4j) | AGPL-3.0 | ⭐️⭐️⭐️ 电商商城 小程序电商商城系统 PC商城 H5商城 APP商城 Java商城 O2O商城 跨境商城 | 5.1k |
| [woocommerce](https://github.com/woocommerce/woocommerce) | ? | A customizable, open-source ecommerce platform built on WordPress. Build any com | 10.4k |
| [shopconnect](https://github.com/Blakew316/shopconnect) | AGPL-3.0 | Polygon ID–gated promotions & proof-of-purchase for e-commerce: browser-extensio | 0 |
| [multivendor-ecom](https://github.com/AneeshYadav2419/multivendor-ecom) | ? |  A full-stack marketplace where customers shop,  vendors manage their stores & a | 0 |
| [v2](https://github.com/Jaal-Yantra-Textiles/v2) | ? | Launch your design and artisanal garment marketplace with e-commerce, pre-produc | 17 |
| [shoplytics](https://github.com/MeaFew/shoplytics) | MIT | E-commerce User Behavior Analytics Platform \| 29M real user records \| SQL + Py | 0 |
| [New-Mughal-Paint](https://github.com/officialmrcoder/New-Mughal-Paint) | ? | A modern paint e-commerce platform built with Next.js, TailwindCSS, and Supabase | 0 |
| [retail-ai-store-level-intelligence](https://github.com/Svyatoslavpech/retail-ai-store-level-intelligence) | Apache-2.0 | Why the biggest AI opportunity in retail isn't at headquarters — it's on the sto | 0 |
| [shelfops](https://github.com/IFAKA/shelfops) | ? | Retail shelf audit demo comparing Cerebras Gemma 4 inference against local Gemma | 0 |

---
*Pipeline automático — se actualiza cada hora.*
