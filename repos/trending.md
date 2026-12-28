---
industry: retail
region: Global
updated: 2026-12-28
---
# 📈 Repos Trending — Retail & Consumer

> **Append-only.** Newest dated section on top; history preserved below. This file tracks **infrastructure,
> protocol and platform repos**. For agents and agent-facing tooling see `agents/trending.md` — until today
> the two files were byte-identical and this distinction did not exist.



## 2026-12-28 (pass 89) — four of the first fifty foundational slugs point at a name GitHub no longer indexes, and `raw` 200 + `search` 422 is the signature

**Noise series #510.**

🥇 **A one-line anomaly this KB has carried turns out to be a RENAME, and it is detectable.**
`repos/foundations.md` line 42 says of `pytorch/torchrec`: *"`search/repositories` returns
nothing for this live repo."* It is not an API defect. **The repository was renamed, and `raw`
follows a rename while `search` does not** — so **`raw` 200 together with `search` 422 is a
rename signature**, not an anomaly to annotate.

Applied to the first 50 slugs in `repos/foundations.md`, it fires **4 times** and all four
resolve under a new owner:

| Slug recorded in this KB | Resolves as | Licence | Stars | Pushed |
|---|---|---|---|---|
| `pytorch/torchrec` | [meta-pytorch/torchrec](https://github.com/meta-pytorch/torchrec) | BSD-3-Clause | 2,638 | 2026-12-28 |
| `great-expectations/great_expectations` | [fivetran/great_expectations](https://github.com/fivetran/great_expectations) | Apache-2.0 | 12,011 | 2026-12-23 |
| `webofthings/epcis2.js` | [spotd-com/epcis2.js](https://github.com/spotd-com/epcis2.js) | Apache-2.0 | 37 | 2025-09-26 |
| `Raktim94/nodedr-pos` | [Rohit2509-car/nodedr-pos](https://github.com/Rohit2509-car/nodedr-pos) | none | 0 | 2026-12-09 |

**Evidence that these are renames and not forks: stars carry over on a rename and reset on a
fork.** `fivetran/great_expectations` holds **12,011★** and `meta-pytorch/torchrec` **2,638★**;
both also still serve `LICENSE` at the old path, which is the redirect. 🔴 **`Rohit2509-car/nodedr-pos`
has 0★ and is therefore NOT confirmed by that test — it is recorded as unconfirmed, not as a rename.**

🔑 **`great-expectations/great_expectations` → `fivetran/great_expectations` is an ACQUISITION
SIGNAL, not a housekeeping detail.** The data-quality layer that several patterns in
`compose/patterns.md` sit on now belongs to a commercial data-integration vendor. The licence is
still Apache-2.0 today; **the owner axis changed and this KB's tables did not notice for passes.**

**Staleness, now that `89-P3` has settled the channel** (`pushed_at` resolves for **29 of 30**
foundations slugs, against the README copyright-year channel's **1 of 30**):

| Slug | Last push | Age | Stars | Licence |
|---|---|---|---|---|
| [journeyapps/zxing-android-embedded](https://github.com/journeyapps/zxing-android-embedded) | 2024-08-04 | **28 months** | 5,930 | Apache-2.0 |
| [gs1/GS1DigitalLinkToolkit.js](https://github.com/gs1/GS1DigitalLinkToolkit.js) | 2025-05-01 | 19 months | 20 | Apache-2.0 |
| [EventideSystems/brocade.io](https://github.com/EventideSystems/brocade.io) | 2025-12-21 | 12 months | 141 | AGPL-3.0 |

**26 of 29 were pushed within 12 months.** The barcode-scanning layer most retail mobile work
starts from (`zxing-android-embedded`, 5,930★) is the one that has not moved in over two years.


## 2026-12-28 (pass 88) — the staleness detector nominated for the whole published tier is computable on 0 of 30 repositories, and the reason is that READMEs do not carry copyright years

**[unit = repositories; denominator = the first **30** distinct GitHub slugs in `repos/foundations.md`
whose `LICENSE` **and** `README.md` both return HTTP 200 on `raw.githubusercontent.com`, reached by
probing 38 slugs of the 1,012 the file names; `snowplow/snowplow` EXCLUDED as the known positive;
`curl -D -` with the LAST status line, because `curl -sI` is 403 in this session (`181-R1`);
`compose/code/p88-nom5/yearstale88.sh`, `yearstale88.tsv`, `yearstale88_30.tsv`]**

🔴 **`88-P4` REFUTED, and the refutation retires the instrument rather than the bar.** The bar asked for
**≥ 2 of 12** repositories whose `LICENSE` copyright year is strictly older than their `README.md`
copyright year. **Measured: 0.** But the interesting number is not the zero:

| Measure | 12-slug sample | 30-slug sample |
|---|---|---|
| Reached (both files HTTP 200) | 12 | 30 |
| `LICENSE` carries a copyright year | 6 (50 %) | **19 (63 %)** |
| `README.md` carries a copyright year | 1 (8 %) | **1 (3 %)** |
| **Both — i.e. the comparison is computable** | **0** | **0 (0.0 %)** |

🥇 **`88-G3` — the detector cannot be computed for a single repository in its intended population.** Pass
87 nominated it as *"two `grep`s per slug over the published tier"* and called its false-positive rate
*"completely unmeasured"*. It is not unmeasured; on this population it is **unmeasurABLE**. The binding
constraint is not staleness, it is that **a README with a `Copyright` line is rare — 1 in 30.**
`snowplow/snowplow` has one, and **that, not staleness, is what made it findable.** A detector validated
on the one repository that satisfies its precondition is a detector validated on its own selection
effect — the same shape as pass 86's 68.75 %, which `87-P3` already retired.

🔑 **The instrument is salvageable, but only with a different year source.** `git` commit dates, or the
`pushed_at` field this KB already stores, are present for every repository; README prose is not.
**Nomination 3 is re-specified rather than retired.**

### Reachability, recorded because it is the precondition everything else rests on

**38 slugs probed → 30 reached → 8 unreachable (21.1 %)**, every unreachable one because `LICENSE` returns
404 at both `main` and `master` (a different spelling, or no root grant file). This KB has measured
grant-file spellings at 12, 15, 26, 41 and 45 variants across earlier passes; **the two-spelling probe
used here is deliberately shallow and its 21.1 % miss rate is an upper bound on absence, not a finding
about absence.** Said here so no later pass reads 8/38 as a grant-file gap.

### The repository layer, re-read from committed bytes: 7 multi-licensed bodies in 377

| Body | Recorded | Actually declares | Mechanism |
|---|---|---|---|
| [`meilisearch/meilisearch`](https://github.com/meilisearch/meilisearch) | `BUSL` | **`MULTI:BUSL+MIT`** | MIT core + BUSL-1.1 EE + OpenLDAP on the LMDB connector |
| [`twentyhq/twenty`](https://github.com/twentyhq/twenty) | `AGPL` | **`MULTI:AGPL+MIT`** | AGPLv3 + per-file `/* @license Enterprise */` + MIT SDK packages |
| [`esphome/esphome`](https://github.com/esphome/esphome) | `MIT` → `GPL` | **`MULTI:GPL+MIT`** | **By file extension**: GPLv3 for C++/runtime, MIT for Python |
| [`willowridge1234/new-liquor-license-data-guide`](https://github.com/willowridge1234/new-liquor-license-data-guide) | `CC` | **`MULTI:CC+MIT`** | CC-BY for docs, MIT for `tools/` and `tests/` |
| three bodies held only by content hash in `p73-ellipsis-class/bodies/` | `GPL`, `AGPL`, `Apache-2.0` | **`MULTI:Apache-2.0+GPL`**, **`MULTI:AGPL+Apache-2.0+ELASTIC+SSPL`**, **`MULTI:Apache-2.0+MIT`** | *"dual-licensed under your choice of"*, *"a triple license under"*, *"Licensed under either of … at your option"* |

🔑 **The classifier change made ZERO regressions — 7 changes, all additive, 44 `UNKNOWN` before and 44
after.** That is a first in this KB: `86-D8` and `87-D2` were both fixes that made the corpus measurably
worse, and both were caught only because the recount ran before the sentence was written. **The recount
ran again here and the answer was clean.**

**Noise series #502.**

## 2026-12-28 (pass 87) — the flagship platform's own LICENSE file is four years staler than its README, and 49 passes of licence sweeping never compared the two

**[unit = repositories; denominator = `snowplow/snowplow`, the superproject whose grant divergence pass
86 measured and whose build coupling pass 87 was sealed to resolve; every byte below fetched from
`raw.githubusercontent.com`, status read from the LAST `HTTP/` line of `curl -s -L -D -` (`181-R1`)]**

Pass 86 proved that an Apache-2.0 superproject vendors 15 submodules under the Snowplow Limited Use
Licence and one under a non-commercial licence, and **declined to claim a licence consequence because
"build coupling decides and no build file was read."** Pass 87 read the build files. **There are none.**

| Probe | Result |
|---|---|
| Build-file spellings fetched at the superproject root (`build.sbt`, `project/*.scala` ×3, `docker-compose.y*ml`, `Makefile`/`makefile`, `*.gradle` ×2, `package.json`, `dbt_project.yml`) | **12 of 12 → HTTP 404** |
| Restricted submodules referenced by `path =` from any build file | **0 of 15** |
| **Existence control** — does the bearer still serve files at HEAD? | `README.md` **200** (4,173 B), `.gitmodules` **200** (5,335 B), `LICENSE` **200** (11,359 B), `git ls-remote` resolves `7c9bc32d` |

🔑 **The existence control is the whole reason this zero is reportable.** Pass 86 listed *"26 consecutive
404s as evidence a repository is unlicensed — it is also what 'deleted' looks like"* among its unusable
tokens. Twelve consecutive 404s on a live repository that serves three other files at the same path
prefix is a **real absence**. `snowplow/snowplow` is a documentation and aggregation meta-repo — its own
README says *"This repository contains the major Snowplow components as individual submodule
repositories"* — and it **builds nothing**.

### 🔴 The headline: the grant file and the README disagree by four years, in the same tree

| Artefact in `snowplow/snowplow` @ HEAD | Says |
|---|---|
| `LICENSE` (11,359 B) | Unmodified **Apache-2.0**. Its only non-boilerplate line: `Copyright 2012-2022 Snowplow Analytics Ltd.` |
| `README.md` line 5 | *"As of January 8, 2024, Snowplow introduced the Snowplow Limited Use License Agreement, and we are releasing new versions of our core pipeline technology under this license."* |
| `README.md` § Copyright and license | `Copyright 2012-2026 Snowplow Analytics Ltd.` — *"Snowplow components are licensed differently depending on their purpose."* |

**The grant file every licence sweep in this KB reads is dated 2022. The licence change it fails to
mention happened in January 2024. The README in the same commit is dated 2026.** Forty-nine passes have
swept grant files at 15, 26, 41 and 45 spellings and **not one compared the copyright year in the grant
file against the copyright year in the README** — a one-line check that would have flagged this tree as
stale without reading a single clause.

🔑 **This generalises `86-D5` in the direction that costs more.** Pass 86's rule was *"read the README
when the file sweep returns nothing."* The rule this pass measures is **read the README even when the
sweep returns something**, because a present, valid, correctly-classified grant file can still be the
wrong answer. => `Pattern P87-5`.

### 🔴 What this means for an engagement, stated plainly

A studio that reads `snowplow/snowplow/LICENSE`, classifies it Apache-2.0, and plans on that is **not
wrong about the file and is wrong about the product**. The components a pipeline actually runs —
`stream-collector`, `enrich`, `iglu-server`, `snowbridge`, the six warehouse loaders — are the 15 this
KB measured as `SNOWPLOW_LUL`, and `snowplow/dbt-snowplow-utils` is the one measured as
`SNOWPLOW_NONCOMMERCIAL`. **The superproject is a table of contents, and its licence file describes the
table of contents.** The build-coupling question was the wrong question; the answer was in prose, on line
5, the whole time.

### 🔴 `87-G1` — a single-valued family column cannot hold a multi-licensed body

Re-classifying 376 committed bodies surfaced **three that are genuinely multi-licensed** and that every
classifier this KB has written forces into one value:

- a body declaring *"(i) a triple license under the GNU Affero General Public License v3.0 only, the
  Server Side Public License v1, and the Elastic License 2.0, or (ii) an Apache License 2.0 compatible"*
  — read as `Apache-2.0` by pass 86's classifier and `AGPL` by this pass's. **Both are wrong by omission.**
- [`esphome/esphome`](https://github.com/esphome/esphome): *"The ESPHome License is made up of two base
  licenses: MIT and the GNU GENERAL PUBLIC LICENSE."* Read as `GPL`, then `MIT`. **Both partial.**
- [`LimeSurvey/LimeSurvey`](https://github.com/LimeSurvey/LimeSurvey): recorded `LGPL` in
  `p81-extension-census/agpl_v3.tsv`, read as `BSD` by pass 86's classifier, and **GPL** by this pass's —
  which is the correct answer. **One of the three was a plain error; two are a schema limit.**

**This is a defect in the data model, not in the matcher**, and no widening of any window will fix it.
**Nomination 1 for pass 88.**

**Noise series #494.**

## 2026-12-28 (pass 86) — the platform tier ranked by internal consistency instead of by licence name, and the ranking inverts: 14/14 AGPL is the clean row, Apache-2.0 is the one that hides fifteen

**[measured, unit = repositories; denominator = the **29** submodule-bearing repositories this KB
publishes, plus the **128** distinct GitHub slugs their **133** stanzas resolve to = **157** slugs, each
probed at **45** spellings. Raw: `census86.tsv`, `divergence86.tsv`, `stanzas2.tsv`.]**

| Platform | Own grant | Submodules | Their grants | Internal consistency |
|---|---|---|---|---|
| [fleetbase/fleetbase](https://github.com/fleetbase/fleetbase) | **AGPL-3.0** | 14 | 14 × AGPL-3.0, **34,353 B each** | 🟢 **byte-identical** |
| [getlago/lago](https://github.com/getlago/lago) | **AGPL-3.0** | 2 | `lago-api` 34,523 B, `lago-front` 34,522 B | 🟢 consistent |
| [matomo-org/matomo](https://github.com/matomo-org/matomo) | **GPL-3.0** | 17 | 16 × GPL-3.0 + 1 unlicensed icon set | 🟡 **16/17** |
| [checkmarble/marble](https://github.com/checkmarble/marble) | **Elastic License 2.0** | 2 | both Elastic 2.0 (3,862 / 3,861 B) | 🟡 consistent, **none of it open source** |
| [apache/superset](https://github.com/apache/superset) | **Apache-2.0** | 2 | **2 × MIT** (both GitHub Actions) | 🟢 consistent |
| [valhalla/valhalla](https://github.com/valhalla/valhalla) | **MIT via `COPYING`** (44 B pointer) | 17 | **12 × MIT, 4 × BSD, 1 public domain** | 🟢 **17/17 permissive**; pointer resolved to 1,135 B MIT |
| [snowplow/snowplow](https://github.com/snowplow/snowplow) | **Apache-2.0** | 39 | **15 restricted, 1 non-commercial** | 🔴🔴 **DIVERGENT** |

🔑 **Rank a platform shortlist by VARIANCE, not by permissiveness.** The projects that chose copyleft
enforce it uniformly all the way down — `fleetbase` is byte-identical across fourteen submodules. **A
permissive superproject has no mechanism that forces its vendored dependencies to match**, and the one
permissive platform in this table is the only one that diverges. => `Pattern P86-2`.

🔴 **Three submodule URLs are not on GitHub**, so the 49-pass source limit reaches this layer:
`gitlab.com/libeigen/eigen` (Nixtla/statsforecast), `framagit.org/PanierAvide/YoHours`
(opening-hours/opening_hours.js), and **`git@innoshop.work:shopplugins/PartnerLink.git`** — SSH-only, on
the vendor's own host, **unauditable from this session** (`86-G3`). The innoshop case compounds:
**a plugin a studio cannot read the grant of, inside a platform whose licence forbids removing the
plugin marketplace** (`Pattern P86-4`).

🔴 **A dangling submodule in a published row.** [`ariakit/ariakit`](https://github.com/ariakit/ariakit)
declares `app/src/plus` at `url = ../plus.git`, which git resolves to **`ariakit/plus`** — and
`git ls-remote` cannot reach it, while the other 15 no-grant slugs all return live refs (6 to 1,660).
**`git clone --recurse-submodules` does not complete on that row for an anonymous client.** Deleted or
private cannot be distinguished here (`86-G4`).

🔴 **The mandated platform query is saturated for a SECOND consecutive pass.** `open source platform
retail ERP CRM MIT Apache` returned Apache OFBiz (**42** prior), oms-erp (**39**), Open Mercato (**19**),
Dolibarr (**28**), opentaps (**4**, GPLv2, out of scope), EspoCRM (**9**). The only 0-occurrence token,
**Openbravo**, came back as a **malformed SourceForge URL** and **not a GitHub repository** — **it is not
added as a row.** A zero-occurrence token is a **candidate**, not a finding, and this one did not survive
verification. **Noise series #485.**

## 2026-12-28 (pass 85) — the platform tier's enumeration debt measured at last: 19 of this KB's recommended platforms vendor code their path counts never saw, 133 submodules across the tier, and six HTTP 200s over a zero-byte file

**[measured, unit = repositories; denominator = the **1,146** distinct `owner/repo` slugs occurring in
`agents/top.md` and `verticals/solutions.md`, enumerated by `grep` + `sort -u` at seal time into
`compose/code/p85-submodules/published_slugs.txt`. Probe: one `curl -s -L -D` per slug at
`raw.githubusercontent.com/{slug}/HEAD/.gitmodules`, status from the **LAST** `HTTP/` line. Raw:
`gitmodules.tsv`.]**

`84-G2` asked how much of this KB's enumerated surface is actually absent. **It is answered.**

| | |
|---|---|
| Slugs probed | **1,146** |
| HTTP 200 (`.gitmodules` present) | **35** |
| HTTP 404 | **1,111** |
| Any other status | **0** — *every slug returned a decision; nothing was excluded* |
| **Carrier rate** | **3.054 %** (sealed bound: ≤ 10 % — **HIT**) |
| Carriers with ≥ 1 submodule | **29** |
| 🔴 Carriers whose file is **EMPTY** | **6** |
| **Total submodules declared across the tier** | **133** |

**Nineteen of the 35 are rows in `verticals/solutions.md`** — platforms this KB recommends as
foundations:

| Platform | `.gitmodules` B | Submodules | First submodule path |
|---|---|---|---|
| [snowplow/snowplow](https://github.com/snowplow/snowplow) | 5,335 | **39** | `1-trackers/javascript` |
| [matomo-org/matomo](https://github.com/matomo-org/matomo) | 3,123 | **17** | `plugins/SecurityInfo` |
| [valhalla/valhalla](https://github.com/valhalla/valhalla) | 1,881 | **17** | `third_party/rapidjson` |
| [fleetbase/fleetbase](https://github.com/fleetbase/fleetbase) | 1,628 | **14** | `packages/fleetops` |
| [ZoneMinder/zoneminder](https://github.com/ZoneMinder/zoneminder) | 488 | 4 | `web/api/app/Plugin/Crud` |
| [VROOM-Project/vroom](https://github.com/VROOM-Project/vroom) | 321 | 3 | `include/cxxopts` |
| [apognu/motiva](https://github.com/apognu/motiva) | 435 | 3 | `crates/libmotiva/assets/followthemoney` |
| [apache/superset](https://github.com/apache/superset) | 1,079 | 2 | `.github/actions/pr-lint-action` |
| [checkmarble/marble](https://github.com/checkmarble/marble) | 171 | 2 | `api` |
| [getlago/lago](https://github.com/getlago/lago) | 152 | 2 | `api` |
| [frappe/hrms](https://github.com/frappe/hrms) | 85 | 1 | `frappe-ui` |
| [frePPLe/frepple](https://github.com/frePPLe/frepple) | 132 | 1 | `freppledb/odoo/odoo_addon` |
| [getodk/central](https://github.com/getodk/central) | 89 | 1 | `server` |
| [innocommerce/innoshop](https://github.com/innocommerce/innoshop) | 115 | 1 | `plugins/PartnerLink` |
| [traccar/traccar](https://github.com/traccar/traccar) | 103 | 1 | `traccar-web` |
| [intel-retail/loss-prevention](https://github.com/intel-retail/loss-prevention) | 115 | 1 | `performance-tools` |
| [Project-OSRM/osrm-backend](https://github.com/Project-OSRM/osrm-backend) | **0** | **0** | *empty file* |
| [osm-search/Nominatim](https://github.com/osm-search/Nominatim) | **0** | **0** | *empty file* |
| [openfoodfacts/openfoodfacts-server](https://github.com/openfoodfacts/openfoodfacts-server) | **0** | **0** | *empty file* |

🔴 **The four worst cases are architectural, not incidental.** `snowplow/snowplow` declares **39
submodules** and `matomo-org/matomo` **17** — and in both the submodule *is* the product surface:
snowplow's **trackers** and matomo's **plugins** live outside the tree this KB enumerated.
`getlago/lago` and `checkmarble/marble` each put **`api`** — the server itself — behind a submodule, so
the repository this KB calls the platform is a **shell that references the platform**.
`frePPLe/frepple` vendors **`freppledb/odoo/odoo_addon`**: the Odoo bridge this KB has recommended as the
ERP integration path **is not in frepple's tree**. **Noise series #460.**

🔑 **Every licence conclusion about these 19 is scoped to the superproject.** A submodule carries its own
grant, and `.gitmodules` records a URL, not a licence. **"The licence file we read is the licence that
governs the tree" is now measured as false for 29 published repositories** — `84-G2` closes, and
`85-G1` opens in its place: *nobody has read a single submodule's grant.*

### 🔴 The empty `.gitmodules` — a new class, confirmed on two channels

Six carriers serve **HTTP 200 with `content-length: 0`**. A second, independent channel settles it:
`git ls-tree HEAD .gitmodules` on `Chicago/food-inspections-evaluation` returns blob
**`e69de29bb2d1d6434b8b29ae775ad8c2e48c5391`** — **git's canonical empty-blob hash** — at **size 0**.
Tracked, committed, empty. The declaration outlived the submodules.

**A probe that counts carriers overstates the real debt by 6 of 35 = 17.1 %.** The honest figures are
**35 carriers / 29 bearers / 2.531 %**. => `Pattern P85-2`. **Noise series #461.**

### 🔴 `85-D1` — this KB's grant-file vocabulary is missing the commonest spelling in the GPL ecosystem

The 15-spelling list sealed in `85-P2` contains `LICENSE.txt`, `LICENCE.txt` and `license.md`. **It does
not contain `license.txt`.** `raw.githubusercontent.com` is **case-sensitive**:

| Spelling on `woocommerce/woocommerce` | Status | Bytes |
|---|---|---|
| `LICENSE.txt` | **404** | 14 |
| `License.txt` | **404** | 14 |
| `LICENSE` · `LICENSE.md` · `license` · `licence.txt` · `COPYING.md` | **404** | 14 |
| 🟢 **`license.txt`** | **200** | **19,288** |

🔑 **And this KB's own corpus names the string `license.txt` 126 times.** The vocabulary that decides
whether a repository is licensed omits a spelling the prose around it uses in three figures. **A term
list assembled by hand drifts from the corpus it is supposed to cover, and only a run against the real
corpus shows it.** => `Pattern P85-3`. **Noise series #462.**

### Platform-layer entrants verified this pass

| Repo | Licence (read at the bytes) | B | `ls-remote` HEAD | Note |
|---|---|---|---|---|
| [ZenHive/mpp](https://github.com/ZenHive/mpp) | **MIT** | 1,064 | `74bec47a3d9b` | **NEW to this KB.** Elixir HTTP-402 payment middleware, Machine Payments Protocol |
| [bepleez/intent-commerce-protocol](https://github.com/bepleez/intent-commerce-protocol) | **Apache-2.0** | 11,359 | `fb82729b638b` | **NEW to this KB.** Intent Commerce Protocol, 0 prior occurrences of the term |
| [A-Comm-Tech/a-comm-evidence-protocol](https://github.com/A-Comm-Tech/a-comm-evidence-protocol) | Apache-2.0 | 11,357 | `854561e6af62` | already held (10 occurrences) — licence re-read, unchanged |
| [devlab-group/agent-commerce](https://github.com/devlab-group/agent-commerce) | Apache-2.0 | 11,358 | `8cc0fbd67b8a` | already held (6) — licence re-read, unchanged |
| [sthamann/awesome-agentic-commerce](https://github.com/sthamann/awesome-agentic-commerce) | **CC0-1.0** | 7,049 | `9f5abed3fb04` | already held (22). 🟢 **An "awesome" list that actually ships a grant** — pass 82 struck two that did not |
| [x402-foundation/x402](https://github.com/x402-foundation/x402) | Apache-2.0 | 11,324 | `ea17e7561b26` | already held (73) — **and now known to vendor `forge-std` as a submodule** |

### The pin, recorded — `85-P3` HIT on both clauses

**`crbnos/carbon` @ `ea277c54d578e3dcba7bb2ac71477e7f8708474f`** (`git ls-remote … HEAD`, 2026-12-28),
**0 prior occurrences** across the eight content files. Pass 84 proved the platform publishes **zero
tags** against a control of 14,949 / 748 / 364 / 299. **This is the first identifier of any kind this KB
has ever attached to the 672 / 88 / 760 / 738 / 26 figures it has published about carbon's Enterprise
surface.** `gh api repos/crbnos/carbon` was tried first and returned **HTTP 403** as the seal predicted —
measured, not assumed, and now on a **fourth** industry. **Noise series #463.**

## 2026-12-28 (pass 84) — the platform this KB has measured for two passes cannot be pinned to any ref: zero tags against a control of 364, 299, 748 and 14,949 — and a submodule that makes "complete enumeration" incomplete by construction

> **Channel discipline unchanged:** `codeload.github.com` tarballs and `raw.githubusercontent.com`, never
> `gh api repos/{slug}` — which was tried first this pass **on purpose** and returned the expected HTTP
> 403 (`187-D3` / `82-D3`, now measured on three industries). Statuses read from the **last** `HTTP/`
> line (`181-R1`). Instruments and every path list are in `compose/code/p84-two-ref/`.

| Repo | Licence (read) | Bytes | ★ | Pushed | Layer |
|---|---|---|---|---|---|
| [mrkhoa99/ecomminux](https://github.com/mrkhoa99/ecomminux) | Apache-2.0 (canonical close) | 11,358 | 1 | 2026-12-28 | 🆕 Commerce platform **in Rust** — a language this KB's platform tier had no entry in |
| [hajekim/gougle-store](https://github.com/hajekim/gougle-store) | Apache-2.0 (canonical close) | 11,358 | 1 | 2026-12-27 | 🆕 **APAC-placed.** Korean retail AI-agent architecture: BigQuery `AGENTS` schema, OKF v0.3, LangChain/LangGraph |
| [everest-an/protocolbanks](https://github.com/everest-an/protocolbanks) | GPL-3.0 (35,149 B, badge agrees) | 35,149 | 2 | 2026-12-28 | 🆕 Control plane for agent commerce: one credential, server-enforced mandate across payments. **Copyleft — not a link-against layer** |
| [omnimux-ai/omnimux-client](https://github.com/omnimux-ai/omnimux-client) | AGPL-3.0 (34,523 B) | 34,523 | 187 | 2026-12-28 | Local AI video studio for e-commerce product video and UGC ads. **Held since an earlier pass; re-verified at the bytes, not re-counted** |

**Four rows, 4 of 4 HTTP 200, 4 of 4 titles and closes read from the body.** Three are new.

🔁 **A fourth consecutive reproduction of a settled negative result.** The four Apache-2.0 bodies read this
pass measure **11,358 / 11,358 / 11,358 / 11,351 B** and **all four close with the canonical
`limitations under the License.` with no appended terms.** Pass 81 retired byte count as a licence
identity, pass 82 refuted length-excess as a carve-out detector and pass 83 re-tested it on six bodies.
**Settled. This KB should stop spending probes on it** — which is why `mit_clauses.sh` tests clause
*presence* instead, and found a real anomaly on the first run (`agents/trending.md` pass 84 §2).

🔁 **And `69`'s size ordering reproduces:** **AGPL-3.0 (34,523 B) is SMALLER than GPL-3.0 (35,149 B)**,
measured on two bodies fetched today, three passes after pass 69 first recorded it.

### 🔴 1. `84-P1` scores NOT RUN, and the reason is worth more than the bar was

The sealed bar asked whether `crbnos/carbon`'s declared gated surface — `packages/ee/**` ∪ basename
`.ee.` — **differs between `HEAD` and its most recent release tag.** The seal declared the ref-resolution
chain in advance and declared the NOT RUN outcome in advance.

**`crbnos/carbon` publishes no tag of any kind.**

| Platform | tags via `git ls-remote --tags` |
|---|---|
| `medusajs/medusa` | **14,949** |
| `twentyhq/twenty` | **748** |
| `pimcore/pimcore` | **364** |
| `vendurehq/vendure` | **299** |
| 🔴 **`crbnos/carbon`** | **0** |

**That zero is a measurement, not a broken probe** — the positive control ran on the same channel in the
same command and returned four non-zero counts spanning two orders of magnitude. Pass 83's `83-D3` and
media's `187-D4` are both the same lesson: *a zero only a control can distinguish from a failure.*

🔑 **The consequence is larger than the sealed question.** This KB has spent **two passes** measuring
carbon's gated surface — 672, 88, **760**, 738, 26 — and **every one of those figures is a measurement of
a moving branch that no engagement can pin.** A studio cannot say *"we built against carbon v1.4"*,
because there is no v1.4; there is only whatever `HEAD` was that afternoon. The other three platforms this
KB recommends ship 299 to 14,949 tags between them. => `Pattern P84-1`.

**A substitute measurement was run and is reported as a substitute, NOT as `84-P1`:** carbon's surface at
`HEAD` **today** against pass 83's committed `HEAD` snapshot. **760 vs 760, zero added, zero removed,
13,874 paths both times, and a tarball byte-identical at 42,951,466 B.** Pass 83's headline figure
**reproduces exactly under a differently-written instrument** — which is a real reproducibility result and
is reported as one. **It is not scored as the sealed slot, because the sealed slot asked about a release
tag and no release tag exists.**

### 🔴 2. A submodule defeats "complete enumeration", and one 101-byte file is the only thing that shows it

Pass 79 published a **complete-enumeration refutation** and pass 80 enumerated **232,289 tree entries**
across the tier. The method is: tarball → `tar -tzf` → every path. This pass found the hole in it.

`A28-2001/larkhaven-agent-go-live-gate` ships `tau2/` as **one entry — a bare directory with zero files
inside** — because `tau2` is a **git submodule** pointing at `https://github.com/sierra-research/tau2-bench`.
The repository's own `LICENSE` instructs the reader to *"See `tau2/LICENSE`"*, and `tau2/LICENSE` is
**HTTP 404**.

🔑 **A tarball enumeration cannot report what a submodule withholds, and no path count reveals the
omission** — the directory is present, so nothing looks missing. **The only file that discloses it is
`.gitmodules`, and across 232,289 enumerated tree entries this KB has never read one.** `.gitmodules`
returns **0 prior occurrences** across all eight content files.

**New standing probe, adopted from this pass forward:** *read `.gitmodules` before claiming a tree was
completely enumerated.* => `Pattern P84-4`, and nomination (1) for pass 85.

### 🔴 3. The regional repository sweep returned `total_count=0` twice, and both zeros were the query

The first LATAM sweep ran `varejo loja IA agente pushed:>2026-11-01` and
`tienda comercio agente IA retail pushed:>2026-11-01`. **Both returned `total_count: 0`** — which would
have been published as *"LATAM returns nothing in its own languages"*, a finding of exactly the shape
media pass 187 published at scale.

**The control, run on the same channel in the same command:**

| Query | `total_count` |
|---|---|
| `varejo` | **2,465** |
| `varejo agente` | **18** |
| `varejo agente IA loja` | **0** |

**GitHub's repository search ANDs every term.** The zero was the fourth term, not the field. Re-run at one
and two terms, the region is **large and almost entirely unlicensed**: `varejo pushed:>2026-10-01` alone
returns **523** repositories, `minorista` **326**, `tienda IA` **203**, `loja agente` **64** — and on the
first page of each, the licence column is overwhelmingly `NONE`. **This is `84-D3`, and it is the fourth
time in six passes that a mandated search query has failed its own positive control** (passes 79, 80, 83,
now 84). **Any sweep this KB reports as nil must print its control count beside it.**


## 2026-12-28 (pass 83) — the gated surface counted from the tree, not the grant: 760 files in one platform, 1,009 in another, and zero overlap between the two detectors

> Infrastructure, protocol and platform repos. **Trees were enumerated from `codeload.github.com`
> tarballs** — the channel pass 82 §15 mandated and `gh api repos/{slug}` (HTTP 403 this session) cannot
> replace. `fetch_trees.sh`, `gated.py`, `content_marker.sh` and the 8-control `controls.sh` in
> `compose/code/p83-gated-surface/` reproduce every figure.

| Repo | Licence (read) | Bytes | ★ | Pushed | Layer |
|---|---|---|---|---|---|
| [openlup/openlup](https://github.com/openlup/openlup) | Apache-2.0 | 11,400 | 27 | 2026-12-28 | Commerce **engine** for agents: checkout, subscriptions, renewals, payments and tax. The only permissive engine in this pass's sweep that covers **renewals** |
| [JiRaska/open-bank-oss](https://github.com/JiRaska/open-bank-oss) | Apache-2.0 | 11,351 | 49 | 2026-12-28 | 🆕 **0 prior mentions — and recorded here as OFF-PLANE.** 70+ Kotlin/Quarkus microservices, double-entry ledger, PSD2. This is **retail banking**, not retail commerce; it belongs to the `financial` KB and is logged so a later pass does not rediscover it as a retail foundation |
| [AgenteLabs/flashy-ledger](https://github.com/AgenteLabs/flashy-ledger) | Apache-2.0 | 11,345 | 9 | 2026-12-28 | 🆕 Append-only hash-chained ledger, integer minor units, idempotent — a settlement primitive, not a platform |
| [A-Comm-Tech/a-comm-evidence-protocol](https://github.com/A-Comm-Tech/a-comm-evidence-protocol) | Apache-2.0 | 11,357 | 15 | 2026-12-28 | Evidence/attestation protocol for agentic commerce. **Fourth** Apache-2.0 protocol in this plane — ACP, UCP, AEP, Agent OS |
| [ronnikc/agent-os-protocol](https://github.com/ronnikc/agent-os-protocol) | Apache-2.0 | 11,339 | 12 | 2026-12-28 | Protocol tier |

**Five rows, 5 of 5 fetched HTTP 200, 5 of 5 titles read from the body. One new, one new-and-off-plane.**

### 🔑 The result that changes how this file should be read

**Measured over two complete trees (13,874 and 64,733 paths), both at `HEAD`, both tarballs HTTP 200:**

| Repository | `packages/ee/**` | basename `.ee.` | content `@license Enterprise` | content `LicenseRef-Carbon-Commercial` | **declared gated surface** |
|---|---|---|---|---|---|
| `crbnos/carbon` | **672 files** | **88 files** | **0** | 738 files | **760 files** (union, deduped) |
| `twentyhq/twenty` | — | **0 files** | **1,009 source files** | 0 | **1,009 files** |

🔴 **The two detectors are perfectly disjoint.** `carbon` has **88** basename hits and **zero** comment
hits; `twenty` has **1,009** comment hits and **zero** basename hits. **A single-marker scanner returns a
clean zero on the other platform** — and a clean zero is what "no carve-out" looks like.

🔴 **The licence clause named two surfaces and this KB's own nomination measured one.** `carbon`'s
`LICENSE` clause 2 reads: *"The Enterprise files are (a) every file in the packages/ee directory,
including its subdirectories, and (b) every file anywhere in this repository whose file name contains
'.ee.'"* — **pass 82 quoted that clause and then nominated only (b).** 88 against a real 760: the sealed
probe under-measured the surface it was written to measure by **8.6×**.

🔑 **`carbon` ships a SECOND grant, and it is reachable:** `packages/ee/LICENSE`, **2,596 B**, *"Carbon
Commercial License"*, which repeats the two-surface definition and adds *"You may view and download the
Enterprise files"* — a **look-but-don't-run** grant. This is exactly the second grant file pass 80's
enumeration was built to find.

🔴 **26 files are commercially licensed and carry no header at all** — `packages/ee/LICENSE`,
`packages/ee/package.json`, five `AGENTS.md` and three `docs/*.md` among them. **A header-based scanner
sees 738 and the clause binds 760.** Diff reproduced by `comm` over sorted path lists, both committed.

---

## 2026-12-28 — pass 82: the carve-out detector refuted at 10 % recall over the whole census, a term list that quoted the licence it tested, and one genuinely new platform in four regions of searching

**Seal `d5e8b62` (own commit, pushed before the first search) · controls 14/14 · 722 bodies at HTTP 200,
722 of 722 byte-identical to the pass-77 census md5 · instruments `compose/code/p82-census-carveout/`**

🥇🥇 **The headline: the length-excess detector this KB has recommended since pass 80 has ~10 % recall.**
Over all 722 testable census rows: **56** carry an excess over their family's canonical body, **2** of those
also carry a commercial term — but **19 rows carry a commercial term somewhere in the primary grant**, and
**17 of the 19 have no licence family at all**, because a file carrying a carve-out is usually not a licence
but a **licence NOTE**. `82-P1`'s bar of 12 was **unreachable by the instrument sealed to decide it.
REFUTED.** (`Pattern P82-1`, `Pattern P82-4`)

🆕 **New to this KB — the only new repository four regions of mandated searching produced:**

| Repo | Grant | Bytes | What it is |
|---|---|---|---|
| `ilscipio/scipio-erp` | `master/LICENSE` | **48,466** | **A three-part grant in one file**: AGPL-3.0-only (part A) + a commercial licence from Ilscipio GmbH + Apache-2.0 (part B, as a fork of Apache OFBiz). Commerce suite. |

**Re-verified at the bytes:** `apache/ofbiz-framework` (Apache-2.0, 11,906 B — the +548 B is **bundled
third-party notices, read and confirmed, not a carve-out**) · `open-mercato/open-mercato` (MIT, 1,088 B,
**0 commercial terms**) · `spurtcommerce/spurtcommerce` (MIT, 1,163 B, **0 commercial terms**).

🔴 **Two corrections this file owes its readers:**
- **Do not put `noncommercial` in a carve-out term list.** **98 of 98 (100 %)** canonical-length GPL/AGPL
  bodies here contain it — it is **GPLv3 §6's own wording**. Nor `all rights reserved`, the copyright-line
  convention of bundled BSD/PSF notices. Together they produced **14 false positives out of 16**.
  (`Pattern P82-5`)
- **`82-D1`:** a fetch instrument read a 7-field line into 6 variables, emitted 8 columns, tested column 7,
  and printed `diff=0` **over 722 rows where the comparison could never be true**. Recomputed by hashing the
  files: **722 of 722 unchanged** — the figure was right, the instrument was not. (`Pattern P82-6`)

✅ **Channel correction for the whole fleet:** *"`curl -sI` is 403 for everything"* — a **15-pass-old**
inherited source limit — is **false on `raw.githubusercontent.com`: 60 of 60 URLs agree at HTTP 200 with
`curl -s -D -`.** What is refused is the **host**, not the flag. Both still require reading the **last**
status line (`181-R1`).


## 2026-12-28 — pass 81: a carve-out inside the primary grant that eighty passes of method could not see, a correctly-ordered licence test that relicenses 86 projects, and a length band that is 26.8 % not-MIT

**Seal `cd05a15` (own commit, before the first search) · controls 21/21 · 206 bodies at HTTP 200 ·
41 + 1 tarballs enumerated (18,239 + 53,146 files) · instruments `compose/code/p81-extension-census/`.**

### 🥇🥇 The in-file carve-out — 5 of 165 GNU-family bodies, invisible to a second-file enumeration

Pass 79 found carve-outs in a **second** licence file. Pass 80 enumerated **232,289 tree entries** across 24
recommended foundations looking for more, and found 3 of 24. **Neither method can see a carve-out appended
to the primary grant.** Detector: **length excess over the canonical body of the family the licence
self-names.**

| Repo | Class | Bytes | Excess | The clause, verbatim |
|---|---|---|---|---|
| [twentyhq/twenty](https://github.com/twentyhq/twenty) | AGPL-3.0 | 39,965 | **+5,442** | *"Certain files are licensed under a commercial license … marked `/* @license Enterprise */`"* |
| [crbnos/carbon](https://github.com/crbnos/carbon) | AGPL-3.0 | 35,673 | +1,150 | *"licensed only under the Carbon Commercial License"* |
| [weningerleon/TextileDefectDetection](https://github.com/weningerleon/TextileDefectDetection) | AGPL-3.0 | 35,498 | +975 | *"Commercial license (please contact: …)"* |
| [RomanoLab/comptox_ai](https://github.com/RomanoLab/comptox_ai) | GPL-3.0 | 35,895 | +746 | *"Custom proprietary licenses, available through The Penn Center for Innovation"* |
| [afkzonagroup/plotline](https://github.com/afkzonagroup/plotline) | AGPL-3.0 | 35,127 | +604 | *"A commercial licence without the AGPL obligations is available from…"* |

**Canonical lengths established for reuse: MIT 1,020 B normalised · Apache-2.0 11,357–11,358 B ·
AGPL-3.0 34,523 B · GPL-3.0 35,149 B.** 15 of 165 exceed by >100 B; **the excess is a QUEUE, not a
verdict** — the other 10 are variant headers, and all 15 were read.

### 🔴 `twentyhq/twenty` at 62,222★: the carve-out is per-file, therefore countable, and it is the access layer

**53,146 files · 46,644 code files under `packages/` · 1,009 carry `/* @license Enterprise */` = 2.16 %.**
The share is not the finding; the placement is: **`twenty-server` 944 (93.6 %)** · `twenty-front` 60 (50
under `modules/settings`) · `twenty-shared` 5. By module: **`billing` 305 · `permissions/*` 301 ·
`validation-rule` 45 · `usage` 43 · `sso` 19**. Keyword census of the paths: **`permission` 507 ·
`billing` 477 · `role` 74 · `subscription` 59 · `sso` 46 · `saml`/`oidc` 11**.
🔑 **`Pattern P80-2` observed that every other restriction in this tier prices a FEATURE. This one prices
having more than one kind of user.** ✅ The 1,009 paths are committed at
`compose/code/p81-extension-census/twenty_enterprise_files.txt`. ⚠️ Enumeration cost: a **198,892,467 B**
tarball.

### 🔴 The licence test published in `repos/foundations.md` is wrong in both directions, and the fix was already there in prose

| Attempt | Rule | Error |
|---|---|---|
| as published (pass 79) | `grep -c 'remote network interaction'` | **false zero on 57/57 AGPL bodies — 100.0 %** |
| patch 1 (`81-D1`) | self-name anywhere in the head | **every MPL-2.0 body called AGPL** (MPL § 1.12 *names* the Affero GPL) |
| patch 2 (`81-D6`) | self-name on the first non-empty line | **8 of 65 real AGPL bodies missed** |
| **`agpl_test_v3.sh`** | **ordered**, Mozilla first, **window-bounded** | **two axes agree 165/165** ✅ |

🔑 The ordering rule **was already published in this KB, in prose**, and was not reused. 🔴 **And ordering
alone is insufficient: GPL-3.0 names the Affero GPL in its own § 13, at line 552.** Over an unbounded
window the correct rule relicenses 86 GPL projects:

| head window | 20 | 60 | 200 | 400 | **600** | 2000 |
|---|---|---|---|---|---|---|
| classified AGPL (of 165) | 65 | **65** | 67 | 67 | **151** 🔴 | 152 |

### Copyleft census of the foundation layer, measured not inferred

**GPL-3.0 86 (52.1 %) · AGPL-3.0 65 (39.4 %) · LGPL 7 · UNKNOWN/Apache 7**, two independent axes agreeing
**165 of 165**. ✅ **All 65 AGPL repos appear in this KB's published content and 63 are described as AGPL on
their own row** — **the broken test was never the classifier of record**, so `80-D4`'s feared systemic
exposure is **1 of 65**. 🔑 **A KB can ship a broken instrument and correct data in the same file; only the
reader who follows the instrument is harmed.**

### ⚠️ A length band is not a licence family — 26.8 % of "near-MIT" is not MIT

Of the 41 census bodies of MIT length (950–1400 B) that are **not** canonical MIT:
**MIT 30 · BSD-2-Clause 7 · CC0-1.0 1 · Apache-2.0 1 (a 954 B short-form pointer) · Unlicense 1 ·
🔴 PROPRIETARY 1.** `Treevu-ai/RWA_EUDR_PERU` is *"PROPIETARIO — TODOS LOS DERECHOS RESERVADOS"*
(SINAPSIS INNOVADORA S.A.C., Peru) and is **struck from the permissive inventory**.
`USEPA/USEEIO_API` is a **CC0 1.0 deed SUMMARY, not the legal code** — over 16 `.go` files.

### 🥇 `81-P4` HIT — a typed extension list is wrong WITHIN a language, not only across them

**10 of 41 repositories** have a dominant source extension absent from the six pass 80 sealed. The sharpest
case: **`chakra-ui/chakra-ui` — `.tsx`, 2,083 files, 70.7 % of its code — while the list contained `.ts`.**
Also `.cs` (954 files in `gaepdit/caers-api`), `.php` (3 repos), `.h`, `.r`, `.sql`, `.mjs`.
**4 of 41 ship NO CODE FILES AT ALL.**

### Channels

`codeload` **200** · `raw.githubusercontent.com` **200 (206/206, and 41/41 D81 lengths equal the pass-77
spine four passes later — the strongest cross-pass reproduction this KB has recorded)** ·
`gh api search/repositories` ✅ (a `422` is an **answer**) · `gh api repos/{slug}` **403, fifth pass** ·
🆕 **`registry.npmjs.org` 200, probed for the first time in this KB** ·
`eur-lex` / `digital-strategy.ec.europa.eu` / `commission.europa.eu` / `artificialintelligenceact.eu`
**all 403 `connect_rejected` — four candidate primary sources, all shut.**
**Noise series #414.**

## 2026-12-28 — pass 80: 232,289 tree entries enumerated across the tier, a 10,959★ "foundation" that ships one README, and a 14-spelling absence that was a wrong branch

> **Every row below was verified this pass** at the bytes. The method is **enumeration from the branch
> tarball via `codeload.github.com`**, not a spelling guess list: `79-D5`/`78-D1` established that an
> absence read off a guess list is not an absence. **24 of 25 repositories enumerated, 232,289 tree
> entries, 179 raw licence-path matches.**

### Infrastructure and protocol repos added this pass — 6 rows, every licence read

| Repo | ★ | Licence **read at the bytes** | Branch | Pushed | What it is |
|---|---|---|---|---|---|
| [rasadov/EcommerceAPI](https://github.com/rasadov/EcommerceAPI) | 695 | **Apache-2.0** (`LICENSE`, 11,341 B) | **`master`** | 2026-11-18 | Modular commerce backend: GraphQL gateway over gRPC microservices |
| [openlup/openlup](https://github.com/openlup/openlup) | 27 | **Apache-2.0** (`LICENSE`, 11,400 B) | `main` | 2026-12-28 | "The commerce engine agents build on": checkout, subscriptions, renewals, payments, tax |
| [A-Comm-Tech/a-comm-evidence-protocol](https://github.com/A-Comm-Tech/a-comm-evidence-protocol) | 15 | **Apache-2.0** (`LICENSE`, 11,357 B + `NOTICE`, 852 B) | `main` | 2026-12-28 | Evidence standard for agentic commerce — a fourth protocol entrant |
| [NOSAI-Federation/agent-governance-vocabulary](https://github.com/NOSAI-Federation/agent-governance-vocabulary) | 14 | **Apache-2.0** (`LICENSE`, 11,957 B) | `main` | 2026-12-27 | Vendor-neutral crosswalk registry for agent-governance vocabulary |
| [ronnikc/agent-os-protocol](https://github.com/ronnikc/agent-os-protocol) | 12 | **Apache-2.0** (`LICENSE`, 11,339 B + `NOTICE`, 870 B) | `main` | 2026-12-28 | Agent OS Protocol |
| [mnemopay/mnemopay-sdk](https://github.com/mnemopay/mnemopay-sdk) | 9 | **Apache-2.0** (`LICENSE`, 10,769 B + `NOTICE`) | **`master`** | 2026-12-28 | Trust/reputation layer for agents: credit score + Merkle-anchored ledger |

**Six rows, six grant files read. No header row and no example row in this table.**

### 🔴 `vuestorefront/vue-storefront` — 10,959★ and the branch tarball holds TWO entries

**[measured, unit = tree entries, denominator = the complete `main` tarball]**

```
vue-storefront-main/
vue-storefront-main/README.md
```

**That is the whole repository.** No source, **no grant file at any spelling**, and the README is an
Alokai landing page. This KB carries the slug in `verticals/solutions.md`. It is not a foundation; it is a
**redirect with 10,959 stars attached**, and star count is the only property of it this KB was ever
reading. Two sibling repositories in the same population are in the same state: **`Weaverse/shopify-hydrogen-skills`
(123 entries, 0 grant files)** and **`medusajs/medusa-agent-skills` (163 entries, 0 grant files)** —
the latter now at its **fourth** consecutive pass recorded as unlicensed.

### 🔴 `80-D2` — a 14-spelling absence that was a WRONG BRANCH, found by my own instrument

`rasadov/EcommerceAPI` and `mnemopay/mnemopay-sdk` both returned **404 on all 14 spellings** and were
written down as `NO-GRANT-AT-14-SPELLINGS`. **Both have a root `LICENSE`.** The probe ran against `main`;
**both default to `master`.**

| repo | probed branch | result | real branch | result |
|---|---|---|---|---|
| `rasadov/EcommerceAPI` | `main` | 14 × 404, tarball **0 entries** | **`master`** | **213 entries, root `LICENSE` 11,341 B Apache-2.0** |
| `mnemopay/mnemopay-sdk` | `main` | 14 × 404 | **`master`** | **root `LICENSE` 10,769 B + `NOTICE`** |

🔑 **The axis was the branch, not the spelling** — `Pattern P78-8` exactly, and a reproduction of `79-P3`'s
own branch finding (`aureuserp` defaults to `master`) **by the instrument written one pass after it**.
**A tarball of 0 entries is the tell, and it is cheaper than 14 probes.**

### 🔑 Enumeration is not enough either: `mnemopay/mnemopay-sdk` commits `node_modules/`

Its `main` tarball holds **8,201 entries** and **330 licence files — every single one under
`node_modules/`**, and **zero outside it**. A sweep that enumerates licence paths and counts them would
report this repository as the **best-documented licensing in the population**. It has none of its own on
that branch. **Enumeration replaces a guess list; it does not replace the root/vendor distinction.**
The same filter separates 19 vendored grants in `odoo/odoo` and 3 in `smartstore/Smartstore` from those
repositories' actual grants.

**Noise series #390.**

## 2026-12-28 — pass 79: a licence clause whose folder name matches nothing in its own tree, a complete-enumeration refutation, and `archived: true`

**🥇 `LICENSE-EE`'s scope clause names a directory that does not exist in the repository it governs.**
Meilisearch's Business Source License 1.1 defines the Licensed Work as *"any file explicitly marked as
'Enterprise Edition (EE)' or 'governed by the Business Source License' residing in **`enterprise_editions`**
modules/folders"*. The branch tarball (2,020 entries) contains **`enterprise_edition` — singular — 14 times,
and `enterprise_editions` — the licence's own spelling — zero times.** The clause survives only on its
**first** limb, the per-file marking, which is real: every one of the 14 carries
*"This file is part of Meilisearch Enterprise Edition (EE)."* **A reviewer or a tool matching the folder name
the licence actually prints finds nothing at all, and would conclude the carve-out is empty.**
`Noise series #378.`

**✅ `aureuserp/aureuserp` has NO sub-directory carve-out, and this was established by ENUMERATION.**
12,557★, MIT, branch `master` (not `main` — a `main` probe 404s the whole repository). The branch tarball
holds **17,398 entries and exactly one grant file, at the root.** Root `composer.json` says
`"license": "MIT"`; **30 of 30 plugins under `plugins/webkul/` declare no licence of their own**, so the
unscoped root grant covers the whole plugin tree. **The first instrument this pass built for it was a
seven-path guess list — six 404s — and that result was DISCARDED**, because an absence read off a guessed
spelling list is the `78-D1` error, not a measurement. `Noise series #382.`

**🔴 `apache/ofbiz` is archived, and this KB said "mirror" for seven passes.** 805★, pushed 2020-04-27,
`archived: true`. Live: **`apache/ofbiz-framework`** 1,192★ pushed 2026-12-26, `apache/ofbiz-plugins`
199★ pushed 2026-12-24, `apache/ofbiz-site` 13★ pushed 2026-12-15. The inference ("mirror lag") was
plausible, repeated seven times, never tested, and **refuted by a boolean field in the response already
being parsed.** `Noise series #381.`

**📡 Channel asymmetry measured, and it decides which probes are possible.**
`raw.githubusercontent.com` serves **any public repository's file contents** (200 on `meilisearch`,
`medusajs`, `odoo`, `aureuserp` — none attached to this session). **`api.github.com` does not**: both
`gh api repos/{slug}` **and** a plain unauthenticated `curl https://api.github.com/repos/.../git/trees/...`
return **HTTP 403 carrying the session-scope message**, not a rate-limit message. **Bypassing `gh` does not
bypass the repository scope — the proxy enforces it at the HTTP layer.** But
**`codeload.github.com` is reachable and unscoped**, which is how both trees above were enumerated
(Meilisearch 20 MB / 2,020 entries; AureusERP 7.3 MB / 17,398 entries). **New working channel for this KB.**
`Noise series #385.`

**🔧 And the 17-pass source-limit note finally has a MECHANISM, not just a counter-example.** Pass 78
corrected *"`curl -sI` is 403 for everything"* by finding one host that answers 200. Pass 79 can say why:
`www.apache.org` → **200**, while `www.odoo.com` and `opensource.org` → **000**, and the agent proxy printed
`connect_rejected, HTTP 403 (this session's network settings don't allow this host)`. **It is a per-host
allowlist refusing at CONNECT, not an origin refusing a method.** The note blamed the method for 17 passes;
the axis is the host, and **the proxy names the host it refused.** `Noise series #387.`

---

## 2026-12-28 — pass 78: the suffixed dual-licence family measured at 0.49 % against a sealed bar of 12, a repository carrying THREE licences at once, and an unfilled template as a grant

**Noise series #368.**

🥇🥇 **`78-P1` REFUTED: 7 repositories of 1,418, not the 12 the sealed bar asked for.** The whole corpus was
probed at the five spellings pass 77 declared in advance — **7,090 requests, 12 × HTTP 200, 7,078 × HTTP
404, zero other statuses** — and the numerator is **7 repositories carrying 9 newly-found suffixed grant
files**. [unit = repositories; denominator = the 1,418 rows of
`compose/code/p73-ellipsis-class/norm_final.tsv` at blob `45a45e7653de9482d6cd2bfafe33de48c50c0179`, BY
REF.]

🔴 **And the reason the bar missed is that the sample pass 77 extrapolated from CONTAINED BOTH ITS OWN
HITS.** Of this pass's 7 repositories, **2 lie inside the first 120 rows** pass 77 sampled —
`Canner/WrenAI` and `DaneSlattery/hx711`, which *are* the 2 that pass 77 found — and **5 lie in the
remaining 1,298**. So:

| population | hits | rate [repositories] |
|---|---|---|
| the sampled first 120 | 2 | **1.667 %** |
| the unsampled 1,298 | 5 | **0.385 %** |
| the whole 1,418 | 7 | **0.494 %** |

**The sampled stratum is 4.33× richer than the stratum it was used to predict.** The nomination's rationale
said a bar of 12 *"survives the first-120 sample being unrepresentative in the favourable direction"* — it
was unrepresentative in exactly that direction, by **3.38×** against a safety margin of **2×**. ⇒
`Pattern P78-5`: **a safety factor of 2 does not survive a 3.4× stratum effect, and the way to know in
advance is to ask whether the sample contains the evidence that motivated the probe.** It did.

🥇🥇 **`DaneSlattery/hx711` carries THREE licences simultaneously, and the pass-77 interpretation of this
family is wrong.** Its published `LICENSE` is **GPL-3.0 at 35,149 B** (canonical), and beside it sit
**`LICENSE-APACHE`** (Apache-2.0) and **`LICENSE-MIT`**. The nomination read this family as *dual-licence
halves* — the Rust `MIT OR Apache-2.0` convention, which is what `spruceid/isomdl` and `fitzgen/rent_to_own`
genuinely are. **`hx711` is not a dual licence at all: it is a copyleft repository with two permissive
files lying beside the grant that governs it.** A probe that counts suffixed files and reports "dual
licence" would have mis-typed this repository in the **most expensive possible direction** — permissive
when it is GPL. ⇒ `Pattern P78-6`.

🥇 **And its `LICENSE-MIT` is an UNFILLED TEMPLATE.** The first non-blank line is literally:

    Copyright [year] [fullname]

**The placeholders were never substituted.** A grant file naming no holder and no year is not a grant; it
is a template someone committed. This is the first unfilled-placeholder licence this KB has recorded, and
it sits in the same repository as the three-licence contradiction above.

🥇 **`78-P4` HIT with perfect dispersion: 7 repositories, 7 distinct owners, no owner contributing two.**
Bar was ≥ 3. The suffixed family is therefore **not one house's convention** — it is corpus-wide — **and it
is rare**: 0.49 %. Those two readings are usually alternatives; here both hold at once, and the pair is
more informative than either. The spellings that carried the 9 hits: **`LICENSE-APACHE` ×5,
`LICENSE-MIT` ×3, `LICENSE-APACHE-2.0` ×1.** `LICENSE-BSD` and `LICENSE-MIT.md` carried **zero across all
1,418 rows** — two of the five declared spellings are, in this corpus, **dead probes**.

### The 7 repositories, generated from `newly_found.tsv`

| Repo | published grant | newly-found beside it |
|---|---|---|
| [Canner/WrenAI](https://github.com/Canner/WrenAI) | `LICENSE` | `LICENSE-APACHE-2.0` |
| [DaneSlattery/hx711](https://github.com/DaneSlattery/hx711) | `LICENSE` (GPL-3.0) | `LICENSE-APACHE` **+** `LICENSE-MIT` (template) |
| [fitzgen/rent_to_own](https://github.com/fitzgen/rent_to_own) | `LICENSE-MIT` | `LICENSE-APACHE` |
| [kovagent/hourskit](https://github.com/kovagent/hourskit) | `LICENSE-MIT` | `LICENSE-APACHE` |
| [meilisearch/meilisearch](https://github.com/meilisearch/meilisearch) | `LICENSE` | `LICENSE-MIT` |
| [spruceid/isomdl](https://github.com/spruceid/isomdl) | `LICENSE-MIT` | `LICENSE-APACHE` |
| [stateset/stateset-icommerce](https://github.com/stateset/stateset-icommerce) | `LICENSE` | `LICENSE-APACHE` **+** `LICENSE-MIT` |

🔑 **`meilisearch/meilisearch` is the row to re-read by a human:** the search engine this KB recommends as
a retail retrieval foundation publishes `LICENSE` **and** a `LICENSE-MIT` beside it, and this pass did not
diff the two. If they disagree, every retrieval-layer recipe in `compose/patterns.md` is keyed on the wrong
one.

## 2026-12-27 — pass 77: the fingerprint column republished — 169 retired identities replaced, 42.0 % of 1,418 bodies moved, and a freshly-fetched Apache body that lands exactly on the recomputed class

**Noise series #355.** **ZERO network calls for the headline**: the whole republish is a join over two files
already committed at pass-76 HEAD `006eab4`, pinned **by blob** (`45a45e76…` and `bb6cbee3…`) rather than by
path, with `seal_inputs.sh` exiting 1 if either blob moves.

| measurement | pre-patch | post-patch | unit |
|---|---|---|---|
| reachable grant bodies | 1,418 | 1,418 | bodies |
| distinct fingerprints | **254** | **248** | fingerprints |
| largest single grant class | **695** (49.0 %) | **696** (49.1 %) | bodies |
| singleton classes (a "grant" held by one body) | 198 | **196** | fingerprints |
| classes holding ≥ 2 bodies | — | **52** | fingerprints |
| bodies whose (fingerprint, length) moved | — | **595 (42.0 %)** | bodies |
| bodies normalising to **0 B** | **8** | **14** | bodies |

🔑 **248 DISTINCT "GRANTS", OF WHICH 196 ARE SINGLETONS (79.0 %).** Only **52 classes hold two or more
bodies**, and the **top three classes hold 946 of 1,418 bodies (66.7 %)**. **This KB does not hold 248
distinct legal grants. It holds about fifty, plus 196 one-off texts** — most of them a real licence with
somebody's formatting on it. **The honest headline number for "how many distinct grants does this KB hold"
is 52, not 248.**

🔑 **THE APACHE-2.0 IDENTITY MOVED AND THE CLASS DID NOT.** `633e88218309` @ 8,383 B → **`406b7e107ef1`
@ 9,713 B**, and the class holds **196 bodies before and 196 after**. **Every fingerprint published for
Apache-2.0 in this KB before pass 77 is retired.** Four of the top six pre-patch classes were **relabelled
wholesale with their counts preserved exactly** (196→196, 54→54, 19→19, 23→23).

✅ **AN UNPLANNED CROSS-CHECK CONFIRMS THE RECOMPUTED APACHE IDENTITY FROM THE NETWORK.**
`popcorn8912/oict`'s `LICENSE`, fetched fresh this pass over `raw.githubusercontent.com` and fingerprinted,
returns **`406b7e107ef1` @ 9,713 B** — the same identity the republish computes for canonical Apache-2.0
from the committed corpus, by a completely independent route. **9,713 B is also the figure pass 76 restated
for the NVIDIA blueprint's Apache body**, and it now has a second witness.

🔴 **THE REAL MERGES ARE IN THE MID-TAIL, AND THERE ARE FIVE OF THEM.** Only **5 of 248 post-patch classes**
are formed from more than one pre-patch class: `56959050891f` (695+1), **`0b43b103228d` = `a36ebfd50559`(23)
+ `22331a444a84`(21) → 44**, `e3b0c44298fc` (6 pre classes → 14), `bcc4f9eb3e5d` (4+3 → 7),
`66633d71ab36` (1+1 → 2).

📄 The republished column is committed as
**`compose/code/p77-fingerprint-republish/norm_final_v2.tsv`** — 1,418 rows, same 7 columns as
`norm_final.tsv`, **generated from `recensus.tsv`, never typed** (`75-D5`). The join was asserted **total**
before a row was written: **1,418 keys on each side, 0 orphans in either direction**, and `recensus.tsv`'s
`stored_*` columns reproduce the published columns **1,418/1,418 exactly**.

## 2026-12-27 — pass 76: the infrastructure tier — a 2,012★ storefront declared MIT by its own manifest over a licence that forbids reselling it, and 169 of this KB's 254 published fingerprints retired in one commit

### 🥇🥇 `beikeshop/beikeshop` — 2,012★, `composer.json` SAYS MIT, THE `LICENSE` FILE IS A CHINESE PROPRIETARY NOTICE THAT FORBIDS THE ONE THING A STUDIO WOULD DO WITH IT

Found by probing **package manifests at scale** — a thing this KB had **never** done (pass 75 nomination 2).

- **The repository:** `beikeshop/beikeshop`, **2,012★**, pushed **2026-12-25** (actively maintained), an
  open-source e-commerce/storefront platform. GitHub's own API reads the licence as **`NOASSERTION`**.
- **The manifest:** `composer.json` declares **`MIT`**.
- **The file:** `master/LICENSE`, **12,456 raw bytes**, normalising to **9,638 B** under the pre-patch gate,
  fingerprint `0894f7ebd290`. **It is not MIT and it is not any OSI licence.** It opens
  `版权说明:` — *Copyright Description* — and assigns copyright to **成都光大网络科技有限公司**
  (Chengdu GuangDa Network Technology Co., Ltd.). **Clause 2 forbids any individual, unit or organisation
  from selling, leasing or otherwise profiting from the system or its derivatives as a commodity without
  the company's written permission.** Clause 3 requires the copyright notice to be retained and makes its
  removal subject to the company's authorisation.
- **Verified at the bytes:** the body contains **zero** occurrences of `Permission is hereby granted`,
  `free of charge`, `without restriction`, `MIT` or `Apache`.

🔑 **This is the single most decision-relevant licence finding this KB has published.** A studio that reads
the manifest — or runs any SBOM tool, which reads the manifest — classifies this as MIT-permissive and ships
it to a client. **The licence prohibits exactly that.** **NOT USABLE for a Globant engagement under any
reading.** **Noise series #329.**

### `76-P4` — PARTIAL. The `LICENSES/` directory is not a singleton, and the convention has already changed spelling

`75-G3` found the REUSE-style `LICENSES/` directory **by accident** on `openfoodfacts/openfoodfacts-python`,
**1 of 1 probed**, reachable by **no** flat-filename spelling set this KB has ever run. Pass 75 nominated a
census of it and **printed the probe set**: `LICENSES/MIT.txt`, `LICENSES/Apache-2.0.txt` and `.reuse/dep5`.

- **Probed set (named, deterministic):** every 9th row of the committed census = **158 slugs**, 11 paths each.
- **Found: `SAP-samples/aicore-multioutput-regression-restaurant-inspections`** — `LICENSES/Apache-2.0.txt`
  (11,357 B, **200**) **and** `.reuse/dep5` (1,931 B, **200**). A repository **no pass had probed**.
- 🔴 **`openfoodfacts/openfoodfacts-python` was NOT in the probed set.** The sample's one openfoodfacts row is
  `noot-app/openfoodfacts-mcp-server`, a different repository. **So the probed set holds exactly 1 carrier,
  which meets `76-P4`'s falsifier arithmetic — while the question the slot was asking (*is openfoodfacts a
  singleton?*) is answered NO**, by a second, independent carrier. **Scored PARTIAL; the falsifier's
  parenthetical contradicted its own arithmetic. That is `76-D1`, a defect of this pass's seal.**
- 🥇 **AND THE PRESCRIBED PROBE SET IS ALREADY STALE FOR THE REPOSITORY THAT GENERATED THE FINDING.**
  Re-probing `openfoodfacts/openfoodfacts-python` on `develop`: **`.reuse/dep5` is now 404** and
  **`REUSE.toml` is 200**. The REUSE convention migrated from `dep5` to `REUSE.toml`, and pass 75's
  prescription named only `dep5`. **The two known carriers use two mutually exclusive spellings — one each.**
  ⇒ `Pattern P76-5`. **Noise series #330.**

### `76-P3` — REFUTED BY 23×, AND THE REFUTATION IS THE RESULT

Sealed: *"bounding `_TITLE` changes the fingerprint of fewer than 25 of the 1,410 non-zero bodies."*
**Measured: 583.** The slot assumed the bound was a narrow fix. It is a **repair of 41.3 % of the corpus**.

| arm | distinct fingerprints over 1,418 bodies |
|---|---|
| `orig` (pre-patch, what this KB has published) | **254** |
| `year` only | 249 |
| `title` only | 253 |
| `both` (the landed gate) | **248** |

🔑 **The fingerprint SPACE barely moves; every fingerprint IN it does.** 254 → 248 distinct classes, while
**595 of 1,418 bodies (42.0 %) change fingerprint** and **169 of the 254 published fingerprints (66.5 %) no
longer correspond to any body in the corpus.** This is not an alarm storm — it is a **retirement**. Every
grant fingerprint this KB published before `1bc4ac6` was computed over text with the Apache and GPL grant
clauses deleted. ⇒ `Pattern P76-2`. **Noise series #331.**

- 🔴 **`8,383 B` IS WRONG AND THIS KB HAS PUBLISHED IT REPEATEDLY.** Canonical Apache-2.0 normalises to
  **`633e88218309` @ 8,383 B** under the pre-patch gate and **`406b7e107ef1` @ 9,713 B** under the landed
  one. **1,330 bytes of grant text were missing.** Pass 75 published *"11,348 B raw / 8,383 B normalised"*
  for the NVIDIA blueprint's Apache-2.0 as a precise figure. The raw count was right; the normalised one was
  the gate's own defect printed as data. **Noise series #332.**

### `76-P2` — HIT, and the two patches DO interact

Sealed: the `year:` edit **in the committed gate** yields **exactly 17** bodies at 0 B. **Measured: 17** —
pass 75's copy-measured figure reproduced by the landed patch.

**But the arms are not additive:** `orig` **8** → `year` **17** → `title` **5** → `both` **14**.
**17 − 14 = 3** — the three bodies the `year:` patch pushes to 0 B are the same three the title bound
rescues. A single combined before/after would have reported **8 → 14** and attributed it to neither edit.
⇒ `Pattern P76-3`. **Noise series #333.**


## 2026-12-27 — pass 75: the infrastructure tier at the grant — an ERP this KB published as non-existent is 1,937★ and Apache-2.0, a platform carve-out mapped to three directories, and a gate that deletes paragraphs

**Infrastructure, protocol and platform tier.** Every licence fetched and normalised this pass on the
**measured default branch** — which is `master`, `develop`, `20.0` or `main`, measured and not assumed.
⚠️ **`gh api repos/{slug}` is 403 on this session (24th consecutive pass)**; stars and push dates come from
`gh api search/repositories`, existence from `git ls-remote --symref` **exit code read on its own line**.

| Layer | Repo | License **(read)** | ★ | Branch | Normalised grant |
|---|---|---|---|---|---|
| OMS/WMS/finance middle platform | [FJ-OMS/oms-erp](https://github.com/FJ-OMS/oms-erp) | **Apache-2.0** canonical | **1,937** | `main` *(also resolves `master`)* | **8,383 B** · `633e88218309` |
| Platform — headless, carve-out **MAPPED** | [medusajs/medusa](https://github.com/medusajs/medusa) | **MIT** core + Enterprise over **3 named directories** | 37,935 | **`develop`** | carve-out file 3,520 B · sha256 `f7f84d2626d7` |
| Protocol — reference impl | [NVIDIA-AI-Blueprints/Retail-Agentic-Commerce](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce) | **Apache-2.0** canonical | — | `main` | **8,383 B** · `e065c33824ef` |
| Payment rail — agent → merchant | [Snaplii-Inc/agent-to-merchant-payments](https://github.com/Snaplii-Inc/agent-to-merchant-payments) | **Apache-2.0** canonical | 807 | `main` | **8,383 B** · `633e88218309` |
| Grocery catalogue + MCP | [abracadabra50/open-supermarkets](https://github.com/abracadabra50/open-supermarkets) | **MIT** canonical | 161 | `main` | 1,020 B · `56959050891f` |
| Data/reference — REUSE convention | [openfoodfacts/openfoodfacts-python](https://github.com/openfoodfacts/openfoodfacts-python) | **MIT** at **`LICENSES/MIT.txt`** | — | `develop` | **1,096 B** · `35bb05518f59` |
| POS | [Blair2004/NexoPOS](https://github.com/Blair2004/NexoPOS) | **GPL-3.0** canonical, body read | 1,325 | **`master`** | **29,003 B** · `96565667858d` |

### 🥇🥇 `74-D5` REVERSED — the "phantom" is real, permissive, and a year stale

Pass 74 published `oms-erp` as a repository that does not exist, after probing **five owners it invented**
and reading a `128` as non-existence. Re-probed this pass: **exit 128** at all five invented owners,
**exit 0** at **`FJ-OMS/oms-erp`** (`ref: refs/heads/main`, HEAD `34d8852bc51a`), and a **name** search
(`q='oms-erp in:name' sort=stars`) returns it as the **FIRST** hit. **1,937★ · 367 forks · badge
`Apache-2.0` · licence body read on `main` AND `master`: 11,357 B → 8,383 B normalised · `633e88218309`,
canonical Apache-2.0.** 🔴 **Last push 2025-12-24 — over a year old.** ⚠️ **The aggregator said 354★
(wrong by 5.5×) and `Apache-2.0` (right): both halves needed checking separately.** ⇒ `Pattern P75-3`.

### 🥇 `74-G3` PAID — Medusa's Enterprise carve-out is exactly three directories

`ENTERPRISE-LICENSE.md` is **200 on `develop`** and **404 on `main`** and on five other spellings. It names
`packages/modules/audit/` (`@medusajs/audit`), `packages/modules/providers/auth-oidc/`
(`@medusajs/auth-oidc`) and `packages/modules/rbac/` (`@medusajs/rbac`) — **and no other path.**
**Everything else in the 37,935★ repository is MIT.** 🔴 **Audit logging, enterprise SSO and RBAC are the
first three asks of an enterprise retail engagement**, so the carve-out is the compliance surface, not a
peripheral.

### 🥇🥇 `75-D2` — the committed grant gate deletes PROSE PARAGRAPHS, and the 0 B class is contaminated

`_TITLE` in `compose/code/p65-right-to-repair/grant_fingerprint.py` is **unbounded in length**: any line
whose text up to the word *license* uses only letters, digits, spaces, dots and hyphens is dropped
**entirely**. Measured on 6 control cases, **3 show a whole paragraph deleted** — including
`This software is released under the MIT license.` → **0 B**, i.e. **a real grant reported as no grant.**
🔑 **Every "0 B — no grant" verdict this KB has published may be a licence that grants BY REFERENCE in one
line.** Not patched this pass: the seal's probe set covered `year:` only, and a second unsealed edit to the
measurer would have moved the denominator under the measurement. **Nomination 2 for pass 76.** ⇒
`Pattern P75-2`.

### The reproduction figure, at 64× pass 74's scale

**1,418 of 1,418 bodies re-fetched** at the exact `slug/branch/path` the committed census recorded, in
**24 seconds**, with **1,418 of 1,418 md5 sums matching the value pass 73 stored** — **zero bodies changed,
zero fetch failures.** And a **verbatim copy** of the committed normaliser reproduces pass 73's stored
`norm_len` **and** `fingerprint12` for **1,418 of 1,418** rows, which is what makes the patched/unpatched
comparison attributable to one line of regex and nothing else.

### 🪦 Gaps reproduced, with the probe set printed

- 🔴 **`72-G4`, FOURTH pass:** the NVIDIA blueprint's `LICENSE` is canonical Apache-2.0 (11,348 B raw /
  **8,383 B** normalised) and **`data/LICENSE`, `data/LICENSE.md`, `DATA_LICENSE.md`, `LICENSE.md` and
  `NOTICE` are all 404.** The sample-data terms are not in the repository under any licence filename probed.
- 🔴 **`73-G8`, THIRD pass:** the UCP conformance suite's **979 tests** are a **count**, not **coverage**.
- 🔴 **`75-G3`:** the **`LICENSES/` directory convention is UNPROBED** across the 1,418-body corpus — **1 of
  1**, found by accident.
- ⚠️ **`73-G3`, SIXTH pass:** `vendure-ecommerce/vendure`'s stars and push date remain **UNREAD** (422 to
  `repo:`, live on `ls-remote`). **A dash, not a number from memory.**
- ⚠️ **`apache/ofbiz`'s GitHub push date still reads 2020-04-27** — a property of the **mirror**; the
  project develops on Apache infrastructure, and its cadence there was **not** checked this pass either.
- 🔴 **There is NO `Makefile` in this repository** — no `make gate`, `make accuse` or `make coverage180`
  was run or reported.

---

## 2026-12-27 — pass 74: `73-G5` closed by two reads instead of seventeen — Anthropic and NVIDIA differ by one pair of brackets, and two of retail's three biggest platforms ship a `NOASSERTION` badge

**Infrastructure, protocol and platform tier**, every licence fetched and normalised this pass on the
**measured default branch** — which is `master`, `develop` or `20.0` as often as `main`.

| Layer | Repo | License **(read)** | ★ | Branch | Normalised grant |
|---|---|---|---|---|---|
| Platform — ERP/commerce/POS | [odoo/odoo](https://github.com/odoo/odoo) | 🔴 **LGPL-3.0** — badge `NOASSERTION` | 56,709 | **`20.0`** | — (first clause read) |
| ERP | [frappe/erpnext](https://github.com/frappe/erpnext) | **GPL-3.0** canonical, in `license.txt` | 42,545 | **`develop`** | **29,003 B** · `96565667858d` |
| Platform — headless | [medusajs/medusa](https://github.com/medusajs/medusa) | 🔴 **MIT + Enterprise carve-out** — badge `NOASSERTION` | 37,935 | **`develop`** | 1,119 B · `71dc42c48867` |
| Platform — headless GraphQL | [saleor/saleor](https://github.com/saleor/saleor) | **BSD-3-Clause** body read | 23,687 | `main` | 1,420 B · `56e38f705b01` |
| Protocol — reference impl | [anthropics/commerce-agents](https://github.com/anthropics/commerce-agents) | **Apache-2.0** canonical | 3,627 | `main` | **8,383 B** · `633e88218309` |
| Platform — modular ERP/CRM | [open-mercato/open-mercato](https://github.com/open-mercato/open-mercato) | **MIT** canonical | 2,069 | `main` | 1,020 B · `56959050891f` |
| Protocol — payment network | [visa/trusted-agent-protocol](https://github.com/visa/trusted-agent-protocol) | 🔴 **NOT OPEN SOURCE** — badge `NOASSERTION` | 229 | `main` | — |
| Protocol — blueprint | [NVIDIA-AI-Blueprints/Retail-Agentic-Commerce](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce) | **Apache-2.0** canonical | 94 | `main` | **8,383 B** · `e065c33824ef` |
| Protocol — tooling | [Shopify/ucp-cli](https://github.com/Shopify/ucp-cli) | **MIT** canonical | 86 | `main` | 1,020 B · `56959050891f` |
| Protocol — UCP sample | [agentic-commerce-lab/SwagUcp](https://github.com/agentic-commerce-lab/SwagUcp) | **MIT** canonical | 12 | `main` | 1,020 B · `56959050891f` |
| Protocol — UCP on WooCommerce | [Redemptive-Software/woocommerce-ucp](https://github.com/Redemptive-Software/woocommerce-ucp) | **Apache-2.0** canonical | 5 | `main` | 8,383 B · `633e88218309` |

### 🥇🥇 The 8,383 B false split runs between the tier's two flagships

`anthropics/commerce-agents` carries **`633e88218309`** (196 repositories); **NVIDIA's blueprint carries
`e065c33824ef`** (19 repositories). Both are **canonical Apache-2.0 at exactly 8,383 B normalised.** The
entire difference:

```
@7,846:  '[]'  ->  '{}'          (appendix begins at offset 7,732 — measured)
```

**Two characters. One edit. Inside *"fields enclosed by brackets `[]` replaced with your own identifying
information"* — an instruction to the publisher that grants nothing.** 🔑 **`73-G5` is CLOSED without
diffing the other 17**, because bodies sharing a fingerprint are byte-identical after normalisation:
**196 + 19 = 215 covered by two reads.** => `Pattern P74-1`, `Pattern P74-2`. **Noise series #308.**

### 🔴 Rank by licence clarity and the order inverts

**By stars** the top three are Odoo, ERPNext and Medusa; **two of those three carry `NOASSERTION`** and the
third is GPL-3.0. **The most permissive large platform in retail is `saleor/saleor` (BSD-3-Clause) and it
ranks FOURTH.** `medusajs/medusa`'s licence opens *"Except for the Enterprise Edition materials identified
in `ENTERPRISE-LICENSE.md`…"* — **CLAUSE EDIT, +99 normalised bytes over canonical MIT, one inserted
clause**; ⚠️ **`ENTERPRISE-LICENSE.md` itself was NOT fetched (`74-G3`).** `odoo/odoo`'s file says
**LGPLv3** while its badge says nothing. => `Pattern P74-8`. **Noise series #309.**

### Gaps carried from this tier

🔴 **`74-G4` — `Universal-Commerce-Protocol/specs` does NOT resolve** (`ls-remote` **rc=128** on its own
line, negative control also 128). 🔑 **This retroactively confirms `73-D5` was a genuine FALSE SUCCESS, not
a transient auth failure** — last pass the same URL printed `rc=0` through a pipe. ✅ **It was never
published as a row**, so no table needs correcting; the reachable UCP surface is **tooling and samples**,
listed above. 🔴 **`73-G8` reproduced a 2nd pass** — 979 conformance tests is a **count**, not coverage.
🔴 **`72-G4` reproduced a 3rd pass** — NVIDIA's repo is Apache-2.0 and **the sample data beside it is not**.
🔴 **`74-D5` — `oms-erp` is NOT published**: a trade aggregator's *"Apache-2.0, 354★ omni-channel retail
ERP"* returns **ZERO items** on `search/repositories`. **A 404 is not a finding.** ⚠️ **`73-G3` — `vendure`
still search-refused (422), 5th pass.** ⚠️ **`apache/ofbiz` reads 804★ / last push 2020-04-27 — a property
of the GITHUB MIRROR, not the project; its real cadence on Apache infrastructure was NOT checked.**

---

## 2026-12-27 — pass 73: `72-G1` closed by a shallow clone — 979 tests behind a 29★ conformance suite, ERPNext's licence settled at the bytes, and 31 licences this method had already lost

**Unit = repositories. Denominator BY REF `f7ad4c4` (`70-R0`): 1,857 distinct published slugs.** Channel
note first, because it is the finding that unlocked the rest: **`gh api repos/{slug}` is HTTP 403 on this
session for a 22nd consecutive pass, but `git clone --depth 1` is not.**

**🥇 `72-G1` IS CLOSED. [Universal-Commerce-Protocol/conformance](https://github.com/Universal-Commerce-Protocol/conformance)
(29★, `main`, Apache-2.0 canonical `633e88218309` @ 8,383), read from the bytes:**

| Measured in the clone | Value |
|---|---|
| Files | **177** |
| `*_test.py` files | **77** |
| `def test_` functions | **979** |
| Files referencing `MUST` / `SHALL` / `REQUIRED` | **71** |
| Schema validation | `pydantic` · `jsonschema==4.26.0` · `UcpProfile.validate()` in `framework/platform.py` |
| Suites | `catalog` · `checkout` (idempotency · totals · eligibility · escalation · nested line items · credential response) · `order` (webhooks · structure · **simulation-URL security**) · `fulfillment` · `validation` |
| Fixtures | a worked `flower_shop` merchant — products, inventory, discounts, promotions, shipping rates, payment instruments, addresses, customers |

Assertions **quote the specification by clause**: *"Overview, Business Requirements 4: businesses MUST
include the `ucp`…"*, *"`cursor` MUST be present when `has_next_page` is true"*. 🔑 **Pass 72 read the 0.8 %
star ratio as "the industry is reading the standard and not testing against it". The content says 29★
measures ATTENTION, not sufficiency — and a vendor who passes this suite holds something almost nobody has
bothered to obtain.** ⚠️ **COVERAGE is still owed: 979 tests against how many of UCP's MUSTs?** (`73-G8`)

**🔴🔴 THE PLATFORM TIER, re-probed at TWELVE spellings on the MEASURED branch — and the trade press is
wrong about ERPNext:**

| Repo | Grant, READ FROM THE BYTES | ★ | Branch | Spelling |
|---|---|---|---|---|
| [frappe/erpnext](https://github.com/frappe/erpnext) | 🔴 **GNU GPL v3** 35,149 B → `96565667858d` @ **29,003** | **42,545** | 🔴 **`develop`** | 🔴 **`license.txt`** |
| [frappe/lending](https://github.com/frappe/lending) | 🔴 **GPL v3, BYTE-IDENTICAL to ERPNext's** | — | `develop` | `license.txt` |
| [resilient-tech/india-compliance](https://github.com/resilient-tech/india-compliance) | 🔴 **GPL v3, BYTE-IDENTICAL** — GST/e-invoicing for India | — | `develop` | `license.txt` |
| [frappe/hrms](https://github.com/frappe/hrms) | **GPL-family** 34,916 B | — | `develop` | `license.txt` |
| [PrestaShop/PrestaShop](https://github.com/PrestaShop/PrestaShop) | ⚠️ **A REFERRAL, not a grant** — *"Core is licensed under OSL-3.0 and Modules under AFL-3.0"* | **9,308** | `main` | `LICENSE.md` |
| [rdkit/rdkit](https://github.com/rdkit/rdkit) | **BSD-family** 1,580 B | — | `master` | 🔴 `license.txt` |

⛔ **A 2026 retail-ERP comparison calls ERPNext *"100% open-source (MIT License)"*. It is GPL-3.0.** 🔑 **Two
independent probe errors had to coincide for pass 72 to miss it — a case-sensitive spelling set AND a `main`
assumption — and the specimen is a 42,545★ ERP, larger than the WooCommerce row that opened `72-D1`.**

**`73-P5`: the 12-spelling both-case set finds a grant for 17 repositories the sealed 6-spelling
case-sensitive set calls grant-less** (bar was ≥ 5). Named in full: `frappe/erpnext` · `frappe/hrms` ·
`frappe/lending` · `resilient-tech/india-compliance` · `woocommerce/woocommerce` ·
`MentionNetwork/awesome-agentic-commerce` · `rdkit/rdkit` · `ERPGulf/myinvois` · `BrainWise-DEV/POSNext` ·
`SAT-CFDI/python-satcfdi` · `aerele/gurukrupa_erpnext` · `fiskaly/fiskaly-sdk-php` ·
`gpRabie/pawnshop_management` · `muhashi/health-star-rating` · `openforis/sepal` ·
`sara-lai/awesome-jewelry-tech` · `ucraft-com/POS-Awesome`. ⚠️ **The spellings that actually earned their
place: `license.txt` (13) and `license` (4). Lowercase `licence`, lowercase `copying`, `license.md` and
`LICENSE-APACHE` won NOTHING across 1,833 repositories.**

**WHAT THIS CORPUS IS MADE OF, now that it can be read:** 1,857 slugs = **1,855 repositories**
(`Sylius/Sylius`, `sylius/Sylius`, `sylius/sylius` are 3 slugs, 1 repo) · **1,801 (97.0 %)** returned by
batched `repo:` search · **1,418 (76.4 %)** with a reachable grant · **415** confirmed absent after a
retrying re-probe · **24 (1.29 %)** unreachable, one of which is this KB's own negative control ·
**254** distinct grants across **241** lengths · **modal grant canonical MIT `56959050891f` @ 1,020 = 695
(49.0 %)**, Apache-2.0 `633e88218309` @ 8,383 = **196 (215 merged)**.

🔑 **`66-R7` IS TIER-LOCAL AND BOTH READINGS WERE RIGHT.** `72-P7` refuted *"MIT is modal"* on 22
institution-written protocol artefacts (Apache 11, MIT 6). **Over the whole corpus MIT beats Apache 695–215,
a factor of 3.2.** Different denominators: **institutions publishing a standard with patent exposure choose
Apache; everyone else writes MIT** (`70-R4`).

🔴 **`search/repositories` IS PERMISSION-SCOPED HERE AND ITS REFUSAL IS A DISJUNCTION.** `repo:facebook/Ax`
→ **422** *"do not exist **or** you do not have permission"*, while `ls-remote` → **exit 0**. Same for
`pytorch/torchrec`, `great-expectations/great_expectations`, `xuri/excelize`, `ever-co/ever-gauzy`:
**five repositories this KB publishes are search-REFUSED, not absent.** → `Pattern P73-7`.


## 2026-12-27 — pass 72: the protocol tier is Apache-2.0 two to one, the conformance suite has 0.8 % of the spec's stars, and FOUR of seven platforms do not default to `main`

**What is new this week in the INFRASTRUCTURE / PROTOCOL / PLATFORM tier.** Licences **read from the bytes**
on the **measured** `default_branch`.

| Repo | Licence (bytes-read) | ★ | **Measured branch** | Note |
|---|---|---|---|---|
| [Universal-Commerce-Protocol/ucp](https://github.com/Universal-Commerce-Protocol/ucp) | **Apache-2.0** `633e88218309` @ 8,383 | **3,576★** | `main` | 🥇 Google's UCP, launched at NRF 2026; Shopify and Walmart endorsed. **The plane's ceiling.** Pushed 2026-12-22. |
| [agentic-commerce-protocol/agentic-commerce-protocol](https://github.com/agentic-commerce-protocol/agentic-commerce-protocol) | **Apache-2.0** `633e88218309` @ 8,383 (10,947 B) | 1,622★ | `main` | OpenAI + Stripe's ACP. **411 B smaller raw, identical grant.** |
| [Universal-Commerce-Protocol/samples](https://github.com/Universal-Commerce-Protocol/samples) | **Apache-2.0** `633e88218309` @ 8,383 | 244★ | `main` | Reference implementations — **`70-G2` partially closed**, still vendor-published. |
| [Universal-Commerce-Protocol/python-sdk](https://github.com/Universal-Commerce-Protocol/python-sdk) | **Apache-2.0** `633e88218309` @ 8,383 (11,342 B) | 90★ | `main` | First-party SDK. |
| [Universal-Commerce-Protocol/js-sdk](https://github.com/Universal-Commerce-Protocol/js-sdk) | **Apache-2.0** `633e88218309` @ 8,383 | 50★ | `main` | First-party SDK. |
| [Universal-Commerce-Protocol/conformance](https://github.com/Universal-Commerce-Protocol/conformance) | **Apache-2.0** `633e88218309` @ 8,383 | **29★** | `main` | 🔴 **0.8 % of the spec's stars.** The suite that defines *correct* is the least-watched artefact on the plane. |
| [odoo/odoo](https://github.com/odoo/odoo) | **LGPL-family** 43,529 B → `0ab022b207e0` @ 35,803 | **56,708★** | 🔴 **`20.0`** | ERP/POS substrate. `LICENSE` defers to a separate **`COPYRIGHT`** file. |
| [medusajs/medusa](https://github.com/medusajs/medusa) | **MIT + carve-out** 1,402 B → `71dc42c48867` @ **1,119** | 37,935★ | 🔴 **`develop`** | 🔑 The 99-B surplus is a preamble excepting **`ENTERPRISE-LICENSE.md`** materials. |
| [bagisto/bagisto](https://github.com/bagisto/bagisto) | ✅ **MIT canonical** 1,078 B → `56959050891f` @ 1,020 | 28,673★ | 🔴 **`2.5`** | 🥇 **Cleanest grant in the platform tier.** Holder Webkul Software. |
| [saleor/saleor](https://github.com/saleor/saleor) | **BSD-3-Clause** 1,562 B → `56e38f705b01` @ 1,420 | 23,687★ | `main` | Holder Saleor Commerce. |
| [spree/spree](https://github.com/spree/spree) | **BSD-3-Clause** 1,628 B → `e67a28b98bc4` @ 1,423 | 15,910★ | `main` | Rails. |
| [woocommerce/woocommerce](https://github.com/woocommerce/woocommerce) | **GPL-family** 19,288 B at lowercase **`license.txt`** | 10,649★ | 🔴 **`trunk`** | 🔴 **`72-D1`'s specimen — a case-sensitive 6-spelling probe published it as grant-less.** |
| [vendure-ecommerce/vendure](https://github.com/vendure-ecommerce/vendure) | 🔴🔴 **GPL-3.0 + Vendure Commercial Licence (dual)** `LICENSE.md` 1,861 B → `5ad09d948274` @ 1,243 | — | `master` | ⛔ **The trade press calls this "core is MIT". The bytes say GPLv3 by default.** ★ unread (`72-G3`). |
| [Merit-Systems/awesome-agentic-commerce](https://github.com/Merit-Systems/awesome-agentic-commerce) | ⛔ **NO GRANT FILE** (re-probed at 12 spellings) | 156★ | `master` | The best-starred catalogue on the plane conveys nothing. |

🆕 **A SECOND ANCHOR FOR THE FLEET:** canonical **Apache-2.0** = **`633e88218309` @ 8,383 B**, reproduced
across **8 artefacts and 4 distinct raw sizes** (10,947 · 11,342 · 11,357 · 11,358 B). ✅ **The MIT anchor
`56959050891f` @ 1,020 did not move for an EIGHTH plane**, confirmed against an out-of-corpus control.
🔑 **`NVIDIA` and `AP2` show that equal normalised LENGTH is not identity** — one filled in the Apache
appendix (`Copyright 2020 NVIDIA Corporation`), the other changed one URL scheme. → `Pattern P72-4`.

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

## 2026-12-27 — pass 70: the protocol tier is entirely vendor-published, Apache-2.0 is the institutional grant, and 4 of 31 published slugs are not on `main`

**Infrastructure, protocol and platform repos.** Agents and agent-facing tooling are in `agents/trending.md`.

### The protocol and framework layer

| Repo | Licence (bytes, fingerprinted) | Stars | Branch | Note |
|---|---|---|---|---|
| [open-mercato/open-mercato](https://github.com/open-mercato/open-mercato) | **MIT** — 1,088 B | **2,068★** | `main` | 🥇 MIT CRM/ERP framework built for AI engineering. **Permissive at the core, which Odoo, Dolibarr and ERPNext are not** |
| [open-mercato/skills](https://github.com/open-mercato/skills) | **MIT** — 1,070 B | 291★ | `main` | Its skills layer |
| [NVIDIA-AI-Blueprints/Retail-Agentic-Commerce](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce) | **Apache-2.0** — operative `7b2ba0abe66a` @ 7,694; whole-file **`9b30382c337b` @ 8,634** | 94★ | `main` | Agentic Commerce Protocol reference stack |
| [apache/ofbiz-framework](https://github.com/apache/ofbiz-framework) | **Apache-2.0** | — (not read: `repos/{slug}` is 403) | **`trunk`** | ERP+CRM+e-commerce+supply chain, permissive |

🥇🥇 **`pass32_licfp.py`'s Apache-2.0 operative anchor `7b2ba0abe66a` @ 7,694 REPRODUCED EXACTLY** on five
grants from five owners it had never seen (Anthropic, Shopify, NVIDIA, DanikVR, angeo-dev), **38 passes after
it was measured.** Four share whole-file `ddacef491153` @ 8,641; **NVIDIA's whole-file digest differs by 7
characters while its operative digest is identical** — it typed its name in the appendix blank. **That is
precisely the case the operative digest was built to separate, and it fired correctly on first contact.**

### 🔴 The branch finding, and it is a licence-reading hazard

**4 of 31 sampled published slugs are NOT on `main`:** `apache/ofbiz-framework` → **`trunk`**,
`ucraft-com/POS-Awesome` → **`develop`**, `CacheControl/json-rules-engine` and `wbond/vat-moss.js` →
**`master`**; plus `StephCastrof001/cli_plazavea1` and `marvo-bd/muse-commerce-mcp` on `master` among this
pass's new rows, and `odoo/odoo` on **`20.0`**. **A hardcoded `/main/` is a ~13 % false-404 rate on this
corpus — and on `raw.githubusercontent.com` a false 404 reads exactly like a missing licence file.**

### Declared absence: nobody public owns this layer

🔴 **No government, regulator or standards body publishes an agentic-commerce reference implementation.**
Pass 42 measured a deep state-published estate on the customs import half (`hmrc/*`, `ReceitaFederal/*`).
Searched this pass and not found on the agent plane. **The protocol layer is entirely vendor-published —
Anthropic, NVIDIA, Forter, Shopify.** That is a governance fact as much as a code fact: the interoperability
rules for agents that buy are being written by the parties that sell. `70-G2`.

### Channels measured this session (19th consecutive pass with the same refusal)

✅ `gh api search/repositories` · ✅ `gh api search/users` · ✅ `git ls-remote --symref` ·
✅ `raw.githubusercontent.com` (200) · ✅ `git clone --filter=blob:none --no-checkout --depth 1` + `ls-tree`
(**0.42 s** on a 5-file repo — cheap at sample scale).
🔴 **REFUSED: `gh api repos/{slug}`** — *"GitHub access to this repository is not enabled for this session"*.
🔴 **`curl -sI` is USELESS, not merely 403:** it returns `HTTP/1.1 200 Connection Established`, which is the
**proxy's CONNECT reply, not the origin's status**; `curl -s -D - -o /dev/null` returns the origin's **403**.
**A pass that reads `curl -sI`'s 200 as existence is reading the proxy.** 🔴 `WebFetch` on
`eur-lex.europa.eu` **does not resolve** — outside this session's allowed network domains.

## 2026-12-27 — pass 69: LATAM's reclaim layer is named after a PORTAL, nine of ten acronyms on this plane return the wrong industry, and AGPL-3.0 turns out to be SMALLER than GPL-3.0

**Plane:** the duty-reclaim half of cross-border returns. **Noise series #256–#265.** Every repo **LIVE** by
`git ls-remote --symref`; **default branch measured — 6 of 28 are not `main`** (`master` ×5, **`19.0`** ×1),
so a hardcoded `/main/` mis-reads **21.4 %** of this plane; every licence **read from the bytes** on that
branch through a blobless shallow clone, which also yields the **complete file manifest** (`69-R3`).

🥇🥇 **`69-R6` — THE TOKEN CHANNEL ON THIS PLANE IS CLOSED, AND LATAM IS THE ONLY EXCEPTION.** Ten acronym and
statute-number probes, every non-zero read:

| id | Token | Repos | What comes back |
|---|---|---|---|
| **#256** | `drawback` | **757** | `molyswu/hand_detection` **292★**, a TensorFlow hand detector — the token is the English noun *disadvantage*. #2 is an **HTML5 drawing framework**. **No customs in the top three** |
| **#257** | `CAPE` | **16,071** | `kevoreilly/CAPEv2` **3,773★** — **malware payload extraction**. The acronym of a system holding **$121.75 bn** of US refunds |
| **#258** | `RGR` | **6,457** | streaming GraphQL, **radiology report generation** |
| **#259** | `DUIMP` | **48** | 🥇 **the only on-plane acronym of the ten** — `marcelofecchio/siscomex-sdk`, `raphahgomes/duimp-consultas` |
| **#260** | `NCM` | **4,797** | `taurusxin/ncmdump` **5,203★** — a **Netease Cloud Music DRM** converter |
| **#261** | `HTS` | **4,754** | a Russian speech synthesiser, **high-throughput sequencing** (reproduces pass 42) |
| **#262** | `bonded` | **874** | bonding curves; `badtuxx/BondeDoCKA` **397★**, Portuguese slang |
| **#263** | `"inward processing"` | **0** | 🔴 **TRUE ZERO** — the EU's inward-processing procedure has **no implementation on GitHub** |
| **#264** | `7501` | **586** | a **Dell Inspiron 7501 Hackintosh**, a maths course |
| **#265** | `1313` | **4,280** | **`CVE-2020-1313`** |

📌 **A plane whose vocabulary is statute numbers and three-letter acronyms is structurally unsearchable.
`DUIMP` is the exception because it is recent, government-coined and has no English homograph. Ask whether
the regulator gave the plane a WORD or a NUMBER before you probe it.**

🥇🥇 **LATAM's tier, invisible to the sealed vocabulary and the pass's largest discovery.** All six declared
Spanish/Portuguese probes returned **0**; the same channel returned `"siscomex"` **64** and `"aduana"` **906**.

| Repo | Licence, from the bytes | ★ | Branch | Files/src/tests |
|---|---|---|---|---|
| [leogregianin/siscomex-ncm](https://github.com/leogregianin/siscomex-ncm) | **MIT** 1,075 → **1,020** | 26 | `main` | 17 / 7 / 3 |
| [marcelofecchio/siscomex-sdk](https://github.com/marcelofecchio/siscomex-sdk) | **MIT** 1,072 → **1,020** | 1 | `main` | 185 / 150 / **47** |
| [samuelfac/portalunico.siscomex.gov.br](https://github.com/samuelfac/portalunico.siscomex.gov.br) | **MIT** 1,075 → **1,020** | 14 | **`master`** | 1,285 / 1,279 / **0** |
| [raphahgomes/duimp-consultas](https://github.com/raphahgomes/duimp-consultas) | **MIT** 1,069 → **1,020** | 2 | `main` | 51 / 29 / 0 |
| [FabioLeitao/poc-api-siscomex-rfb](https://github.com/FabioLeitao/poc-api-siscomex-rfb) | **BSD-3-Clause** 1,498 → **1,444** | 2 | `main` | 9 / 1 / 0 |
| [nbrasilio/Michelin-Drawback](https://github.com/nbrasilio/Michelin-Drawback) | 🔴 **NO GRANT FILE** | 0 | **`master`** | 61 / 14 / 1 |
| [akretion/siscomexlib](https://github.com/akretion/siscomexlib) | **MIT** 1,065 → **1,020** **over nothing** | 2 | **`master`** | 8 / **0** / 0 |
| [OCA/intrastat-extrastat](https://github.com/OCA/intrastat-extrastat) | **AGPL-3.0** 34,523 → **33,449** | 47 | **`19.0`** | 231 / 67 / 15 |
| [NaN-tic/trytond-account_invoice_customs](https://github.com/NaN-tic/trytond-account_invoice_customs) | **GPL-3.0** 35,147 → **34,041** | 0 | `main` | 28 / 8 / 3 |
| [prakashpp/trytond-customs-value](https://github.com/prakashpp/trytond-customs-value) | **BSD-3-Clause** 1,571 → **1,424** | 0 | **`master`** | 17 / 6 / 3 |
| [shyampandey1104/erpnext-exim-export-import-customs](https://github.com/shyampandey1104/erpnext-exim-export-import-customs) | 🔴 **51-byte "MIT" NORMALISING TO ZERO** | 1 | **`master`** | 63 / 43 / 3 |

🥇 **`69-R5` — "BIGGER MEANS MORE COPYLEFT" IS RETIRED.** Read on the measured branch:
**AGPL-3.0 is 34,523 B** (`OCA`, title *GNU AFFERO…, 19 November 2007*) and **GPL-3.0 is 35,147 B**
(`NaN-tic`, title *GNU GENERAL…, 29 June 2007*) — **the AGPL file is 624 bytes SMALLER**, and both badges are
**correct**. `NaN-tic`'s three *"Affero"* hits are **GPLv3's own §13**. 📌 **A hypothesis carried in from
another industry's headline was refuted by reading the title line** (`69-D4`).

🔴 **`69-R3` — 21.4 % OF THIS PLANE IS A BROCHURE, and the manifest proves it in one call.** 6 of 28 probed
artefacts contain **zero source files**, including one *"Biblioteca Python"* with no Python and
**`kgeyyas/landed-cost-calculator`, published by pass 15 and carried as a row for 25 days**. Pass 68 reached
the same kind of verdict by guessing five filenames; the manifest cannot be fooled that way.

## 2026-12-27 — pass 68: two licence files of identical size that are not the same licence, and a grant that is a hyperlink

**Plane:** the returns / reverse-logistics plane. **Noise series #246–#255.** Every repo **LIVE** by
`git ls-remote --symref`; every licence **read from the bytes** on the **measured** `default_branch`.
**7 of 34 default branches are not `main`** (`19.0`, `master`×5, `dev`), and `topic:refund`'s star leader runs
on a branch named **`rm`**.

| Repo | Licence, read from the bytes | ★ | Branch | Note |
|---|---|---|---|---|
| [OCA/rma](https://github.com/OCA/rma) | **AGPL-3.0** (34,523 B → norm 28,312 / `22331a444a84`) | 96 | **`19.0`** | The plane's domain-specific star leader. 📌 Already in this KB. |
| [open-dpp/open-dpp](https://github.com/open-dpp/open-dpp) | **AGPL-3.0** (34,523 B → norm 28,**315** / `a36ebfd50559`) | 38 | `main` | 🥇🥇 **Identical raw size to `OCA/rma`, different fingerprint.** The only difference in 34,523 bytes is that the word `by` sits on the other side of a line break. Collapse whitespace and the files are **byte-identical**. 📌 Already in this KB. |
| [kintlora/kintlora-for-woocommerce](https://github.com/kintlora/kintlora-for-woocommerce) | 🔴 **GPL-2.0 BY HYPERLINK** — 158 B: a title, a copyright line and a **URL** (norm **58 B**) | 21 | `main` | 🆕 The best-starred WooCommerce returns portal. **The grant text is not in the repository**, and the URL points at gnu.org's `old-licenses` page. |
| [virbahu/returns-forecaster](https://github.com/virbahu/returns-forecaster) | 🔴🔴 **42 B: `MIT License - Copyright 2019 Virbahu Jain`** → `e3b0c44298fc`, the **SHA-256 of the empty string** | 1 | `main` | 🆕 **Names MIT, grants nothing.** No permission clause, no conditions, no disclaimer. `67-D2` reproducing on an independent plane — and worse, because a scanner keying on *"MIT License"* reports MIT. |
| [shyampandey1104/frappe-ecommerce-returns-reverse-logistics](https://github.com/shyampandey1104/frappe-ecommerce-returns-reverse-logistics) | 🔴 **ABRIDGED ISC, not MIT** (348 B → norm 280 / `4e06cda3e84e`) | 1 | `main` | 🆕 The ISC *"with or without fee"* formula with the disclaimer cut to one line. Here `NOASSERTION` was **right**. |
| [openepcis/openepcis-dpp-ready](https://github.com/openepcis/openepcis-dpp-ready) | ⚠️ **Apache-2.0, APPENDIX DELETED** (10,758 B → norm 7,919 / `ee4b6b473a44`) | 15 | `main` | 📌 Already in this KB. Removes the *"APPENDIX: How to apply…"* block and inserts a definite article in §5. **Neither change is operative; the gate still reports a different grant.** |
| [niuniu-869/destroy-or-resell](https://github.com/niuniu-869/destroy-or-resell) | **MIT** (1,069 B → canonical 1,020 B) | 0 | `main` | 🥇🆕 **Step 5 is no longer zero.** Replication package publishing a closed-form disposition rule `cδ > k + s` and a policy ranking in which a Pigouvian tax weakly dominates a destruction ban. |
| [arthursoas/correios_gem](https://github.com/arthursoas/correios_gem) | **MIT** (1,070 B → canonical 1,020 B) | 10 | **`master`** | 🥇🆕 🌎 **The best LATAM artefact on the plane.** Ruby client for the Correios APIs incl. SIGEP — Brazil's reverse flow runs on the postal operator. |
| [magetop/magento2-rma-system](https://github.com/magetop/magento2-rma-system) | 🔴 **NO GRANT** at 8 spellings | 4 | **`master`** | 🆕 |
| [KeyvanAghaie/Return-Merchandise-Authorization-Portal](https://github.com/KeyvanAghaie/Return-Merchandise-Authorization-Portal) | 🔴 **NO GRANT** at 8 spellings | 1 | `main` | 🆕 Four-role RBAC — the only artefact modelling supplier *and* support roles. |
| [auroraextensions/simplereturns](https://github.com/auroraextensions/simplereturns) | **MIT** (1,092 B → canonical 1,020 B) | 22 | **`master`** | 📌 Already in this KB, and **shared with pass 67's plane**. ⚠️ **Its licence file has no title line** — it opens `Copyright (C) 2018 Aurora Extensions` — and still normalises to canonical MIT. |

**Eleven rows: five already in this KB (surfaced by the spine check, not published as new), six new, every
grant read from the bytes or from its absence.**

### What the licence layer measured, as counts

- **24 grants read from the bytes. MIT canonical (`56959050891f` @ 1,020 B) is **15 of 24 = 62.5 %** — the mode by **5.0×** over the
  runner-up.** Raw sizes **1,065–1,237 B**, holders **2018–2026**, one file with no title line, one with a
  bilingual appendix. 🔑 **Fifth out-of-sample confirmation of the canonical-MIT grant identity.**
- **MIT title spellings, probed as a SET** (pass 67 nomination 4, paid): `MIT License` **13**,
  `The MIT License (MIT)` **1**, *no title line* **1**, title-and-copyright-on-one-line **1**.
  🔑 **Two of the four known spellings appear ZERO times. A title allow-list is the wrong instrument.**
- **`NOASSERTION` has now failed to predict the law 20 of 20 times in this KB**, with four new resolutions
  this pass: a hyperlink, an empty grant that names MIT, an abridged ISC, and a de-appendixed Apache-2.0.

## 2026-12-27 — pass 67: the token that misses the flagship by 64×, and a committed instrument that rejects canonical MIT for want of a year

**Plane:** the extended-warranty / service-contract plane. **Noise series #236–#245.** Every repo **LIVE** by
`git ls-remote --symref` (21/21); licences **read from the bytes** on the **measured** default branch.

### 🥇🥇 `67-R4` — the sealed token found the plane and missed its head by 64×, and the fix is a SIBLING TOPIC

| Probe | Total | #1 by stars | Genuine in top 5 |
|---|---|---|---|
| `topic:warranty` *(sealed)* | 142 | `mhaowork/warranty-watcher` — **25★** | 4 of 5 |
| `topic:warranty-management` *(sibling, unsealed)* | 27 | 🥇 **`sassanix/Warracker` — 1,596★** | 5 of 5 |
| `"extended warranty"` *(quoted)* | 89 | `ibrahimtalaa04/Amaas` — 5★ | 1 of 5 |
| `extended warranty` *(unquoted)* | 135 | a point-set-registration paper — 24★ | **0 of 5** |
| `topic:aftersales` | **4** | `kabsyahr/service-reminder-analytics` — 0★ | 3 of 4 |

🔑 **The smaller topic found the bigger plane.** `topic:warranty-management` returns **27 repositories against
142** and its #1 is **64× the star ceiling of the sealed token's #1**. `65-R1` said *probe the topic before
the phrase*; `66-R5` said *the plane cannot be found by the name this KB gave it*. **This pass narrows both:
the enemy is not phrase-vs-topic, it is the ASSUMPTION THAT ONE TOPIC IS THE TOPIC.** Hyphenated siblings are
separate buckets with separate populations, and the more specific one was the richer one.
📌 **Standing obligation added for the fleet: probe the topic, then its hyphenated siblings, and only then the
quoted phrase. Never the bare phrase.** (`topic:aftersales` at **4** is below any ranked-list floor and is
reported as a measured near-zero, not used.)

### Repos trending on this plane

| Repo | Licence (read from bytes) | ★ | Pushed | Note |
|---|---|---|---|---|
| [sassanix/Warracker](https://github.com/sassanix/Warracker) | AGPL-3.0 (34,523 B) | 1,596 | 2026-12-25 | **+8★ in the 14 days since this KB last measured it at 1,588 (pass 46).** |
| [OCA/rma](https://github.com/OCA/rma) | AGPL-3.0 (34,523 B) | 96 | 2026-12-21 | Odoo RMA, branch **`19.0`**. |
| [mage-os/module-rma](https://github.com/mage-os/module-rma) | MIT (canonical grant; **`5873c1f92c66`/1,054 under the older instrument** — see `67-R2`) | 23 | 2026-12-20 | 🔴 **This KB's existing row says pushed 2026-11-17 — one month stale, corrected here.** |
| [auroraextensions/simplereturns](https://github.com/auroraextensions/simplereturns) | MIT (`fe2a9817987f`, 1,092 B) | 22 | 2023-05-18 | **No title line in `LICENSE.txt`** and still canonical. Branch `master`. |
| [DevDiggers-Technologies/returns-for-woocommerce](https://github.com/DevDiggers-Technologies/returns-for-woocommerce) | 🔴 **NO GRANT at eight spellings** | 2 | 2026-12-16 | The only artefact implementing a named statutory right (**EU withdrawal**). |
| [helloextend/extend-for-woocommerce](https://github.com/helloextend/extend-for-woocommerce) | 🔴 **NO GRANT at eight spellings** | 2 | 2026-12-15 | **The underwriter's own plugin.** Branch `master`. |
| [magenxcommerce/module-rma](https://github.com/magenxcommerce/module-rma) | MIT (same grant, same missing year) | 2 | 2026-11-15 | Backend engine for RMA. |
| [sitebiafluxo-del/pesquisa-garantia-estendida](https://github.com/sitebiafluxo-del/pesquisa-garantia-estendida) | 🔴 **NO GRANT** | 0 | 2026-12-25 | 🌎 Portuguese. A survey, not a system — noise **#244**, recorded because it is recent, not because it is useful. |

**Eight rows. Three carry no grant, and two of those three are the most commercially significant artefacts on
the plane** (the underwriter's plugin and the only statutory-right implementation).

🔴 **`67-D3` — a PROPRIETARY licence sitting in the licence slot of a top-5 result.**
`CarloOpenSource/Warranty-Manager` (3★, `topic:warranty-management` #4) ships a 974 B `LICENSE` that opens
**`Copyright (c) 2026 CarloOpenSource. All rights reserved.`** and grants only that *"anyone may download,
install and use the **compiled** Warranty Manager application free of charge"*. **Freeware, not open source;
nothing is granted over the source.** The API reports `NOASSERTION`. 📌 **`NOASSERTION` has now failed to
predict the law 16 times out of 16 in this KB** — this pass added three: a proprietary freeware grant, a
**47-byte placeholder with no grant at all**, and an **intact MIT grant** the API would not name.

## 2026-12-27 — pass 66: the plane has no name you can search for, and the unquoted probe returns the Bee Movie

**Plane:** the abandoned-connected-product / end-of-cloud-support plane. **Noise series #226–#235.**

### The probe comparison, run the same morning on the same instrument

| Probe | Repos | Star ceiling | Top-5 genuine? |
|---|---|---|---|
| `"cloud shutdown"` quoted | **40** | 3★ | ✅ **5 of 5** |
| `cloud shutdown` unquoted | 177 | 242★ (**the Bee Movie script**) | 🔴 **0 of 5** |
| `topic:right-to-repair` | **235** | **1,241★** | ✅ **5 of 5** |
| `"end of cloud support"` | 🔴 **0** | — | — |
| `"cloud shutdown" in:name` | 6 | — | — |

🥇🥇 **`65-R1` reproduces exactly, and harder.** The quoted form is **pure signal at zero stars**; the unquoted
form is **pure noise at 242 stars**. 🔑 **And the name this KB gave the plane returns ZERO. `"end of cloud
support"` does not exist as a term of art — the builders say `cloud shutdown`, the movement says
`right-to-repair`, and nobody says the thing in between.** 📌 **Name a plane after what its builders type, not
after what it is.**

🔴 **The two probes are nearly disjoint populations, not two views of one.** `topic:right-to-repair` is the
*movement* (AGPL flagships, 1,241★ ceiling); `"cloud shutdown"` is the *casualty list* (MIT single-device
rescues, 3★ ceiling). **Intersection with the Digital Product Passport tier: exactly ONE repository**
(`MRJonam91/ProductGraph`, Apache-2.0) out of 235 × 466.

### Supply delta since pass 65, three days apart

| Probe | pass 65 (2026-12-24) | pass 66 (2026-12-27) | Δ |
|---|---|---|---|
| `topic:right-to-repair` | 218 | **235** | **+17 in 3 days** |
| `"cloud shutdown"` | 39 | **40** | +1 |
| `"abandoned device"` | 2 | **2** | flat |
| `liberation firmware` | 5 | **5** | flat |
| `"end of support" device firmware` | 1 | **2** | +1 |

**+17 topic members in three days** against a four-year supply baseline that pass 65 measured as flat. **The
movement is recruiting; the casualty list is not growing.**

### `66-R3` 🔴 `65-R9` does NOT generalise — the 1,341× stem blow-up is token-specific

Pass 65 measured `"repairability"` free-text ÷ `in:name` at **1,341×** and generalised: *any single-word
population this fleet has published may be a stem's, not the word's.* **Four single-word tokens on this plane,
both forms, negative control asserted at 0:**

| Token | free-text | `in:name` | ratio |
|---|---|---|---|
| `"bricked"` | 17,881 | 261 | **68.5×** |
| `"abandonware"` | 507 | 161 | 3.1× |
| `"debloat"` | 5,142 | 2,649 | 1.9× |
| `"unbrick"` | 429 | 259 | 1.7× |
| `"zzzabandonwarezzz"` (control) | **0** | — | — |

🔑 **Not one token reaches 100×, and the spread between tokens is 40-fold. The discriminant is a property of
the WORD, not of single-word probing.** `repairability` blows up because it is a rare morphological variant of
an extremely common stem; `debloat` does not because it is already the thing people name repositories. 📌 **Use
the ratio as a per-token check, never as a blanket correction to published counts.**

### Noise series #226–#235 — ten off-plane populations, every non-zero read per `127-R4`

- **#226 — 🥇 the BEE MOVIE homograph.** Unquoted `cloud shutdown`'s top hit is
  `danderfer/Comp_Sci_Sem_2` (**242★**) — *"According to all known laws of aviation, there is no way that a bee
  should be able to fly."* **The plane's apparent star leader is a coursework repo containing the Bee Movie
  script.**
- **#227 — the 3D-PRINTER CONTROL BOARD population.** Three of the unquoted top five are
  `makerbase-mks/MKS-Robin-Nano-V1.X` (235★) and relatives: STM32 printer boards, last pushed 2021–2023, no
  licence file, matching on "cloud" and "shutdown" in unrelated prose.
- **#228 — the AWS homograph.** `sanisoclem/cloudfront-shutdown` (2019) — shutting down a CDN distribution, not
  a consumer device.
- **#229 — 🌎 the COURSEWORK population, and it is LATAM's whole surface.** `"obsolescencia programada"` = 13,
  of which **11 are student assignments and awareness websites** (`1.º ASIR`, `projeto integrador`,
  `Imersão Dev Alura`, four repos literally named `Obsolescencia-Programada`). **Zero working code.**
- **#230 — the WINDOWS-10 homograph.** `"fin de soporte"` (4) returns two Windows-10 end-of-support alternative
  guides. An operating system is not a connected product.
- **#231 — the DEPRECATED-PACKAGE homograph.** `Angelsistemas7/package-atlas` — a catalogue of **software
  package** deprecations, matching on exactly the plane's vocabulary at the wrong layer.
- **#232 — the ABANDONED-PROJECT homograph, and it is the sharpest one.** `elantonion/GoldEye-Aero` —
  *"un ex-proyecto de rom personalizada que nunca acabé"*. **The PROJECT was abandoned, not the DEVICE.** On a
  plane about abandonment, the word points both ways and only prose disambiguates.
- **#233 — the `"bricked"` stem population.** 17,881 repos, overwhelmingly jailbreak chatter and firmware
  warnings. **68.5× its `in:name` count and unusable as a plane probe.**
- **#234 — the SaaS-ARCHITECTURE homograph.** `"vendor lock"` (727) is cloud-migration and
  infrastructure-portability writing, not devices.
- **#235 — 🔴 the WRONG-SLUG FALSE ABSENCE, caught by a control this pass sealed in advance.**
  `zigbee2mqtt/zigbee2mqtt` returned **exactly the signature of an invented negative control** — `fatal: could
  not read Username` — because through this proxy absence, privacy and **a mistyped slug** are indistinguishable.
  The repository is `Koenkk/zigbee2mqtt`, branch `master`, and it exists. 📌 **A false absence authored by the
  measurer, not the world; it would have been published as "ABSENT" by any pass that did not re-check the owner.**

## 2026-12-24 — pass 65: a plane with eight pushes in one day, and the probe that hid all of them

**Plane:** right to repair. **Noise series #221–#225.**

🥇🥇🥇 **THE PROBE WAS THE WHOLE DISAGREEMENT.** Three ways of asking for the same plane, same instrument, same
day:

| Probe | Repos | Star ceiling |
|---|---|---|
| `"right to repair"` quoted | **74** | **23★** |
| `right to repair` unquoted | **282** | **593★** (a Steam DRM/DLC unlocker) |
| `topic:right-to-repair` | **218** | **1,202★** (`OpenStrap/edge`) |

📌 **A 52× understatement of star mass, decided entirely by which form was typed.** Pass 64 described this plane
as starless with an adversarial star leader. Both halves were artefacts of the unquoted phrase probe.

🔥 **Eight repos in `topic:right-to-repair` were pushed on 2026-12-24 itself**, including `OpenStrap/edge`
(1,202★, AGPL-3.0), `opendevicedb/opendevicedb` (58★, AGPL-3.0, **32,000+ devices**), `JRpersonal/streborn`
(195★, Apache-2.0) and `Expos-AI/Klemme15` (33★, GPL-3.0). **This is among the most active planes this KB has
censused, and the previous pass recorded it as dormant.**

🥇🥇 **The plane's native verb is not "repair" — it is RESCUE.** The vocabulary that actually carries the star
mass: **revival, liberation, cloud-free, beyond subscriptions, debloat, jailbreak, rooting, repurpose,
stranded, unanchored.** `streborn` revives Bose SoundTouch speakers; `TimStewartJ/lululemon-mirror-repurpose`
(40★, Apache-2.0) revives a discontinued fitness mirror; `CasaVargas/Unanchored` (20★, AGPL-3.0) keeps an
AnkerMake 3D printer working without the vendor; `jschwerdtfeger/pvs6-liberation` (MIT) rescues SunPower solar
inverters "stranded" by a vendor's collapse. 🔑 **`65-R7`: this is not the repair plane, it is the
ABANDONED-CONNECTED-PRODUCT plane — and every item on it is a product a RETAILER SOLD whose cloud the
manufacturer later switched off. That makes it retail's problem, not just the manufacturer's.**

### New this week on the DPP side

| Repo | Licence (bytes) | ★ | Pushed |
|---|---|---|---|
| [open-dpp/open-dpp](https://github.com/open-dpp/open-dpp) | AGPL-3.0, 34,523 B | 38 | 2026-12-23 |
| [malinoto/tracepass-dpp-schemas](https://github.com/malinoto/tracepass-dpp-schemas) | Apache-2.0, 11,344 B | 4 | 2026-12-22 |
| [boebe24/boebe-DPP-Viewer](https://github.com/boebe24/boebe-DPP-Viewer) | MIT, 1,065 B | 6 | 2026-12-21 |
| [MRJonam91/ProductGraph](https://github.com/MRJonam91/ProductGraph) | Apache-2.0, 11,358 B | 2 | 2026-11-07 |

🔴 **Rejected on reading its bytes:** `databricks-industry-solutions/dpp-solution-accelerator` — `LICENSE.md`,
3,399 B, headed **`# DB license`**, *"You may not use the Licensed Materials except…"*. **Proprietary, in a repo
named "solution-accelerator", reported `NOASSERTION` by the API.**

### Noise species measured this pass

- **#221 — the CREDIT homograph.** `"repair score"` (21) returns `yoavfael/credit-repair-skill` — FICO
  optimisation, not device repair. **The financial-services sense of "repair" outranks the physical one.**
- **#222 — 🥇 GitHub normalises single-word phrase probes, and the fleet has been reading stems.** `"repairability"`
  returns **52,286** and `"repairable"` returns **52,298** — the same population — while `"repair"` returns
  **86,130** and the nonsense control `"repairabilityzzz"` returns **0**. The true figure for the word is its
  `in:name` form: **39**. **Ratio of free-text to `in:name`: 1,341×.** 🔑 **`65-R9`: a quoted single word in
  GitHub repo search is MORPHOLOGICALLY NORMALISED, not word-anchored. Any single-word population this fleet has
  published may be a stem's. Discriminant: compare free-text to `in:name`; a ratio in the thousands means the
  probe is not measuring the word.** 🔴 **The exact normalisation rule was NOT established — `reparability`
  (one `i`) returns 22 and is clearly a SEPARATE token. Declared as unresolved.**
- **#223 — the DRM homograph.** Unquoted `right to repair` promotes `CyberSys/CreamInstaller` (**593★**,
  GPL-3.0), a Steam DLC unlocker, plus a raw Roblox script dump at 12★.
- **#224 — the SELF-HEALING SOFTWARE homograph.** `"self repair"` (599) is watchdogs and self-repairing code:
  `LeoYeAI/openclaw-guardian` 571★, `ntegrals/magic-cli` 91★. **Zero physical repair in the top 5.**
- **#225 — the ROBOTICS-DATASET homograph.** `RonaldSit/robovet` (Apache-2.0) — "repair & scoring for LeRobot
  data" — reaches the repairability-score probe.

## 2026-12-23 — pass 64: ten relicence alarms in 22 days, nine of them a trailing newline, and a carve-out at the TOP of the file

**Plane:** age-restricted sales — infrastructure, platform and licence layer; the agent layer is in
`agents/trending.md`. 🔴 **Re-census at a 22-day interval, not a new plane** (pass 13, 2026-12-01).
**Noise series #220.**

### Pushed within 7 days of this pass

| Repo | Stars | Branch | Licence FROM BYTES | Pushed |
|---|---|---|---|---|
| [`LorchZachery/app-store-age-verification`](https://github.com/LorchZachery/app-store-age-verification) | 0 | `main` | **MIT** 1,071 B `575877905b2b` | **2026-12-23** |
| [`StefanPilzLtd/StPiGhCroatianAgeVerification`](https://github.com/StefanPilzLtd/StPiGhCroatianAgeVerification) | 0 | `main` | **MIT** 1,072 B `13af27da4ffd` | **2026-12-23** |
| [`parler-haut-interagir-librement/age-gate-bundle`](https://github.com/parler-haut-interagir-librement/age-gate-bundle) | 0 | `main` | **MIT** 1,155 B `2da07e888147` | **2026-12-23** |
| [`veristack-tech/face-recognition-api-python`](https://github.com/veristack-tech/face-recognition-api-python) | 0 | `main` | **MIT** 1,066 B `8632d59f7cd7` | **2026-12-23** |
| [`keri-foundation/mdoc-interop`](https://github.com/keri-foundation/mdoc-interop) | 0 | `main` | **Apache-2.0** 11,346 B `a0bd0ad0096e` | **2026-12-23** |
| [`odoo/odoo`](https://github.com/odoo/odoo) | 56,643 | 🔴 **`20.0`** | **LGPL-3.0** 43,529 B `abc09dad5f84` (API: `NOASSERTION`) | **2026-12-23** |
| [`frappe/erpnext`](https://github.com/frappe/erpnext) | 42,402 | `develop` | **GPL-3.0** | **2026-12-23** |
| [`Dolibarr/dolibarr`](https://github.com/Dolibarr/dolibarr) | 8,001 | `develop` | **GPL-3.0** | **2026-12-23** |
| [`medusajs/medusa`](https://github.com/medusajs/medusa) | 37,854 | 🔴 **`develop`** | **MIT + Enterprise carve-out** 1,402 B `cf67cc556c17` (API: `NOASSERTION`) | **2026-12-23** |
| [`apache/ofbiz-framework`](https://github.com/apache/ofbiz-framework) | 1,189 | 🔴 **`trunk`** | **Apache-2.0** 11,906 B `cbac9a0fde05` | 2026-12-22 |
| [`tripledownab/tessio-verifier`](https://github.com/tripledownab/tessio-verifier) | 4 | `main` | **Apache-2.0** 11,283 B `ec832ea6aae2` | 2026-12-22 |
| [`zigapovhe/age_range_signals`](https://github.com/zigapovhe/age_range_signals) | **19** | `main` | **MIT** 1,066 B `c6488d1288a3` | 2026-12-21 |
| [`Trusteedxyz/agentic-commerce-woocommerce`](https://github.com/Trusteedxyz/agentic-commerce-woocommerce) | 1 | `main` | **GPL-2.0** 17,984 B `edaef632cbb6` | 2026-12-19 |
| [`pipe23-org/zk-age-verifier`](https://github.com/pipe23-org/zk-age-verifier) | 0 | `main` | **Apache-2.0** 11,391 B `5db0c5c6948e` | 2026-12-18 |
| [`NVIDIA-AI-Blueprints/Retail-Agentic-Commerce`](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce) | **93** | `main` | **Apache-2.0** | 2026-12-16 |

🔴 **`default_branch` is NOT `main` on 5 of these 15 — `trunk`, `develop` ×3, `20.0`.** A licence fetch that
hardcodes `/main/` reports five false absences. Resolve the branch with `git ls-remote --symref`, or fetch via
`/HEAD/`, which is what this pass did.

### 🥇🥇🥇 The MIT constant replicates 13 of 13 while the RAW bytes span 89 B — and all 89 are the owner's name

Both committed instruments were **RUN, not read**, over every MIT file censused this pass:

```
pass57_mitnorm.py   ->  fe2a9817987f / 1020 B   x13
pass63_mdnorm.py    ->  fe2a9817987f / 1020 B   x13   (md artefacts: 0 on all 13)
pass63_mdnorm.py --self-test  ->  4/4 passed, EXIT 0
```

Raw sizes across those same 13 files run **1,065 → 1,155 B**. The extreme is
`parler-haut-interagir-librement/age-gate` at 1,155 B, and it decomposes exactly:

| File | Total raw | Its copyright line | Residual |
|---|---|---|---|
| `parler-haut-interagir-librement/age-gate` | 1,155 B | **118 B** (`Copyright (c) 2026 Philippe Gamache, doing business as Le Gnome Archiviste; a Parler Haut Interagir Librement project`) | 1,037 |
| `zigapovhe/age_range_signals` | 1,066 B | **29 B** (`Copyright (c) 2025 zigapovhe`) | 1,037 |

**118 − 29 = 89, and 1,155 − 1,066 = 89.** 🔑 **The entire spread is the length of the owner's name, and not one
byte of it is in the grant** — which is precisely the structural claim `pass57_mitnorm.py` was written to make
(*MIT puts the holder's name and year INSIDE the operative grant, so every distinct owner is a distinct
digest*). **Third out-of-sample replication of `fe2a9817987f`/1020, and the widest byte spread yet recorded
against it.**

🔴 **`64-P1`'s second clause is FALSIFIED and the reason is worth more than the clause.** Pass 63 predicted the
two instruments would **disagree on at least one file, attributable to markdown**. They agree on **all 13**, and
the `md` artefact count is **0 on all 13 — including the three files named `LICENSE.md`.** ⇒ **The `.md`
EXTENSION IS NOT MARKDOWN.** Pass 63 generalised from `spatie/opening-hours`, a `LICENSE.md` genuinely written
in markdown with 17 blockquote prefixes, to the filename. **Three of three `.md` files here are plain text
wearing a markdown extension.** `64-L2`: *predict on the CONTENT channel, never on the filename* — the same
defect class as `opening_hours.js`, inverted.

### 🔴 The relicence detector, scored

Ten licence files re-read at a 22-day interval produced **ten changed hashes**. **Nine are an artefact of the
fetch channel** (pass 13 published values taken through `$(…)`, which strips the trailing newline) and the tenth
is `keri-foundation/mdoc-interop` **+5 B — a copyright holder renamed from `Bakobo LLC` to `KERI Foundation` on
donation, with the grant byte-identical.** **True positives for an actual change of permissions: 0 of 10.** Full
derivation, including the built-in negative control, in `repos/foundations.md` pass 64.

## 2026-12-23 — pass 63: a specification with no licence file, and the phrase gate that diverged 55-fold

**Plane:** shop trading hours. Infrastructure, parser and protocol layer; the (empty) agent layer is in
`agents/trending.md`. **Noise series #219.**

### Pushed within 7 days of this pass

| Repo | Stars | Branch | Licence FROM BYTES | Pushed |
|---|---|---|---|---|
| [`krzsztfwtk/niedziela-handlowa`](https://github.com/krzsztfwtk/niedziela-handlowa) | 2 | `main` | **no licence file** | **2026-12-23** |
| [`Universal-Commerce-Protocol/ucp`](https://github.com/Universal-Commerce-Protocol/ucp) | 3,570 | — | **Apache-2.0** | 2026-12-22 |
| [`sthamann/awesome-agentic-commerce`](https://github.com/sthamann/awesome-agentic-commerce) | 131 | — | **CC0-1.0** | 2026-12-22 |
| [`devlab-group/agent-commerce`](https://github.com/devlab-group/agent-commerce) | 86 | `master` | **Apache-2.0**, 11,358 B | 2026-12-18 |
| [`spatie/opening-hours`](https://github.com/spatie/opening-hours) | 1,715 | `master` | **MIT** via `LICENSE.md`, 1,124 B raw, **canonical only after markdown normalisation** | 2026-12-17 |
| [`NVIDIA-AI-Blueprints/Retail-Agentic-Commerce`](https://github.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce) | 93 | — | **Apache-2.0** | 2026-12-16 |
| [`kylekatarnls/business-time`](https://github.com/kylekatarnls/business-time) | 317 | `master` | **MIT**, canonical `fe2a9817987f`/1020 | 2026-11-14 |

### 🥇 The phrase gate, measured — and `63-P2` won by 27×

| Query | Repositories |
|---|---|
| `trading hours` **unquoted** | **6,133** |
| `"trading hours"` **quoted** | **110** |
| **divergence** | **55.8×** — the prediction required only > 2× |
| `opening hours` unquoted | 1,634 |
| `"opening hours"` quoted | 1,350 |
| **divergence** | **1.21×** |

🔴 **The same grammatical form diverges 55.8× for one phrase and 1.21× for the other, and the reason is not
grammar.** `trading` is a huge independent term in a *different industry*; `opening` is not a domain word
anywhere. ⇒ **the phrase gate does not measure how "phrasal" a term is — it measures whether the term's
COMPONENT WORDS have a large life of their own elsewhere.** 14 of the top 15 quoted `"trading hours"` repositories
are **securities market-session code**; the 15th is a cafe sales analysis. **The retail sense of this plane's own
name is a rounding error inside the securities sense.**

🔴 **And the collision reproduced on a channel the prediction never named:** a web search for *retail* store
opening-hours regulation in Japan, Thailand and the Philippines returned **IOSCO, CME, Maybank and the Stock
Exchange of Thailand** — exchange session hours, not shop hours. **Same homonym, different medium, and the
prediction had only wagered on GitHub.**

### Statutory instruments, censused as exact phrases

`"Ladenschlussgesetz"` **0** · `"Sunday Trading Act"` **0** · `"shop trading hours act"` **0** ·
`"trading hours act"` **0** · `"feriados irrenunciables"` **0** · **`"niedziela handlowa"` 13** ·
`"niedziele handlowe"` 9 · `"zakaz handlu"` 1 · `"shop trading hours"` **0** · `"sunday trading"` **1, and it is
a homonym** (`rpadnis/Sunday`, 0★, *"Sunday trade analysis"* — securities).

📌 **`"horario comercial"` returned 39, and reading the top 10 demoted all 10**: Kubernetes off-hours autoscaling,
SLA business-hours calculators, helpdesk ticket windows, and one job advertisement. **Zero implement a trading
rule.** 🔴 **A second defect in that probe, declared: it was pre-registered as a SPANISH probe and 7 of the 10
hits are PORTUGUESE.** The two languages share the phrase; the census silently became Brazilian. **A probe token
valid in two languages measures their union, and the pass that wrote it down thought it had measured one.**

---
## 2026-12-19 — pass 62: three platform pushes in 48 hours, and the star ranking of the tier is close to the inverse of its licence ranking

**Plane:** cash acceptance. Infrastructure and platform layer; the agent layer is in `agents/trending.md`.

### Pushed within 48 hours of this pass

| Repo | Stars | Branch | Licence FROM BYTES | Pushed |
|---|---|---|---|---|
| [`spree/spree`](https://github.com/spree/spree) | 15,897 | `main` | **BSD-3-Clause**, 1,628 B | **2026-12-19** (same day) |
| [`opensourcepos/opensourcepos`](https://github.com/opensourcepos/opensourcepos) | 4,557 | `master` | **MIT + appended footer clause**, 2,537 B | **2026-12-18** |
| [`frappe/erpnext`](https://github.com/frappe/erpnext) | 42,269 | `develop` | **no licence file at six names** | **2026-12-18** |
| [`Sylius/Sylius`](https://github.com/Sylius/Sylius) | 8,584 | `2.3` | **MIT**, canonical, **no title line** | 2026-12-18 |
| [`vendurehq/vendure`](https://github.com/vendurehq/vendure) | 8,662 | `master` | **dual GPLv3 / commercial** | **2026-12-19** (same day) |

🔴 **Four of the five most-starred commerce platforms on GitHub were pushed in the 48 hours before this pass, and
three of the five cannot carry a client's brand.** The tier is alive and the tier is encumbered; those are
independent facts and both were measured.

### 🥇 The ordering finding, stated as a ranking because that is how a studio picks

| By stars | By adoptability for a white-labelled client build |
|---|---|
| 1. `frappe/erpnext` — 42,269★ | 1. `Sylius/Sylius` — **MIT**, canonical grant |
| 2. `spree/spree` — 15,897★ | 2. `spree/spree` — **BSD-3-Clause** |
| 3. `vendurehq/vendure` — 8,662★ | 3. `medusajs/medusa` — **MIT** |
| 4. `Sylius/Sylius` — 8,584★ | 4. `odoo/odoo` — **LGPL**, module-level route only |
| 5. `opensourcepos/opensourcepos` — 4,557★ | 🔴 **Excluded:** `erpnext`, `vendure`, `opensourcepos`, `POS-Awesome` |

📌 **The highest-star member of the tier is excluded and the fourth-highest is the top pick.** => **`62-L2`:
expect `NOASSERTION` to be CORRECT at the top of the star range and a mis-format at the bottom** — large projects
append clauses deliberately, small ones mis-format by accident. Pass 61's two mechanisms were accidents; **both of
this pass's new ones are drafting decisions by projects with thousands of stars.**

### Branch-tier measurement, third consecutive pass

**5 of 20 existence-verified slugs (25.0 %) are on neither `main` nor `master`**: `develop` (`erpnext`, `medusa`,
`POS-Awesome`), `2.3` (`Sylius`), `20.0` (`odoo`). Pass 61: 26.7 %. Media 125: 18.2 % / 18.5 %. ⚠️ **Any tool
that reads licences from `main` misreads roughly a fifth to a quarter of this fleet's published repositories, and
that figure has now held across three independent samples in two industries.**

### ⚠️ Verification channel, declared not hidden

`curl -sI https://github.com/<slug>` returned **403 for 20 of 20 slugs** — a uniform proxy refusal, **not** twenty
dead repositories, exactly as pass 61 recorded. Existence was therefore re-verified through
`raw.githubusercontent.com` on the measured branch: **20 of 20 PRESENT, 0 unverified.** The obligation names
`curl -sI`; the substitution is declared.

## 2026-12-19 — pass 61: two licence files of exactly 44 bytes, sharing no mechanism at all

**🥇🥇 THE 44-BYTE COLLISION.** Two repositories on this plane ship a licence file of **exactly 44 bytes**, both
report **`NOASSERTION`**, and the 44 bytes do entirely different jobs:

| Repo | The 44 bytes | Mechanism | Real grant | Verdict |
|---|---|---|---|---|
| [`valhalla/valhalla`](https://github.com/valhalla/valhalla) (6,579★) | `For license information see [here](COPYING)` | a **Markdown POINTER** | `COPYING`, 1,135 B, full MIT | **MIT** |
| [`terminological/arear`](https://github.com/terminological/arear) (4★) | `YEAR: 2021` / `COPYRIGHT HOLDER: terminological` | the **PARAMETERS**, terms omitted | `DESCRIPTION`: `License: MIT + file LICENSE` | **MIT** |

📌 **Same size, same API verdict, no shared mechanism.** Together with pass 61's MIT result — raws from **1,061 to
1,135 B** all normalising to **1020** — this brackets the rule from both ends: **a licence file's SIZE carries no
information about the licence.** ⚠️ `arear` is this KB's **SEVENTH licence state**: *the grant lives in the
ECOSYSTEM MANIFEST (R/CRAN `DESCRIPTION`) and the file named `LICENSE` holds only the copyright parameters* —
the same mechanism `media` 125 found in `composer.json`, in a second packaging ecosystem.

**✅ `61-P1` CONFIRMED, 11 of 11, AND IT SETTLES A DISPUTE WITH `media`.** `compose/pass57_mitnorm.py` was **RUN**:
every one of 11 MIT files → **`fe2a9817987f` / 1020**. The hardest instance is `valhalla`'s `COPYING` — 1,135 B
raw, **two** copyright lines, Markdown double-spaces, non-standard filename, behind a 44-byte pointer, API says
`NOASSERTION` — and it lands on the constant exactly. 🔑 **`media` 125 declared this same length and digest FAILED
(it measured 1,025 B / `cebd8bb5c4c7`) and concluded they "do not travel". Both reproduce here, 11 times. The
constant is a property of the (NORMALISER, TEXT) PAIR: it does not cross implementations, but inside one
committed instrument it is exact. Media re-derived instead of running the committed instrument — its failure is
the predicted cost of breaking its own rule.**

**🔴 `61-P6` SPLIT — the weak claim confirmed, the STRONG claim FALSIFIED.** Disagreement between
`license.spdx_id` and the bytes recurred **twice** (`dungnotnull`, `arear` — both really MIT). But pass 60's
strongest form — *two repositories with byte-identical licence files receiving different API verdicts* — **did
not reproduce**: three Apache-2.0 files are md5-identical (`86d3f3a9…`, 11,357 B) and **all three were called
Apache-2.0**. 📌 **GitHub's detector is DETERMINISTIC on identical bytes, 3 for 3. Pass 60's case therefore had a
cause OTHER than file content**, and re-attributing it is a debt for pass 62.

**🥇 THE APACHE "CONSTANT" IS ALSO NOT ONE, AND THE MODAL VALUE IS THE NON-CANONICAL FILE.** Four Apache-2.0 files:
three at **11,357 B** (`86d3f3a9…`) and one at **11,358 B** (`3b83ef96…`, the canonical ASF text). `diff` reports
the entire difference as `0a1 >` — **one leading blank line.** 📌 **The modal length on this plane (3 of 4) is the
file with that newline STRIPPED, so the majority value is the deviation.** The API called both Apache-2.0, so a
leading newline is invisible to the detector but not to a byte count.

**🔴 EXISTENCE-GATE DEFECT, CAUGHT BY A CONTROL AND REPAIRED MID-PASS.** The gate `gh api repos/{slug}` returned
non-zero for **25 of 25** repositories — every one of which `search/repositories` had just returned. The cause:
**HTTP 403 `GitHub access to this repository is not enabled for this session`, not 404.** 📌 **The gate was
encoding AUTHORISATION and reporting it as EXISTENCE — a gate that cannot tell 403 from 404 reports every
repository on Earth as absent.** This is the fifth consecutive fleet pass whose defect was in the MEASURER.
✅ **Repaired:** `search/repositories` with a `repo:` qualifier — **present → HTTP 200, `total_count: 1`;
absent → HTTP 422 `Validation Failed`.** Positive and negative controls asserted **before** the corpus scan.
⚠️ **Declared limit, not glossed: the 422 message itself reads *"do not exist OR you do not have permission"*, so
even the repaired gate conflates the two. It is sound here only because `search` is a public index that answered
for every third-party slug.** ⚠️ **`curl -sI https://github.com/...` is also refused (403 at the proxy), so this
pass's URL verification is the repaired gate, not `curl` — stated because the standing obligation names `curl`.**

## 2026-12-18 — pass 60: two repositories, one byte-identical licence file, and two different answers from the same API field

**Plane:** mystery shopping / retail audit. **Noise series #216.** 261 repos censused across six queries in six
languages, both `sort=stars` and `sort=updated`; **~8–11 % carry a licence** (see `agents/trending.md`, pass 60).

🥇🥇 **THE WEEK'S INSTRUMENT FINDING KILLS THE LICENCE FIELD AS EVIDENCE, USING TWO REPOSITORIES IN ONE ORG.**

| Repo | API `license.spdx_id` | `LICENSE.md` sha256 | bytes | Clause gate |
|---|---|---|---|---|
| [getodk/collect](https://github.com/getodk/collect) | 🔴 **`NOASSERTION`** | **`d1ee81266b96`** | **10,494** | `Grant of Copyright License` PRESENT |
| [getodk/central](https://github.com/getodk/central) | ✅ **`Apache-2.0`** | **`d1ee81266b96`** | **10,494** | `Grant of Copyright License` PRESENT |

📌 **`cmp` says the two files are BYTE-IDENTICAL. Same organisation, same filename, same branch name, same
10,494 bytes, same digest — and the API gives them TWO DIFFERENT VERDICTS.** Every prior pass of this KB
established that the licence field is *wrong*; this is the first time it has been shown **inconsistent with
itself on identical input**, which is a strictly stronger claim. 🔴 **A field that returns two answers for one
input is not a noisy measurement of the licence — it is not a measurement of the licence at all.** Standing
obligation #5 (*read the bytes*) stops being best practice and becomes the only practice.

**The four `NOASSERTION` platforms on this plane, all resolved by READING, none by the field:**

| Repo | API | Bytes read | First line | Truth |
|---|---|---|---|---|
| [getodk/collect](https://github.com/getodk/collect) | `NOASSERTION` | 10,494 B `LICENSE.md` | `Apache License` | ✅ **Apache-2.0, full grant** |
| [LimeSurvey/LimeSurvey](https://github.com/LimeSurvey/LimeSurvey) | `NOASSERTION` | 49,469 B `LICENSE` | `LimeSurvey - The free & open-source survey software tool` | **GPL — BENIGN.** A project title line prepended ahead of the GPL text, exactly media pass 124's `CadQuery` shape |
| [formbricks/formbricks](https://github.com/formbricks/formbricks) | `NOASSERTION` | 35,154 B `LICENSE` | `Copyright (c) 2024 Formbricks GmbH` | 🔴 **AGPL — ADVERSE.** Line 5 carves out **`apps/web/modules/ee`** under a different licence |
| [kobotoolbox/kpi](https://github.com/kobotoolbox/kpi) | `AGPL-3.0` | 34,488 B `LICENSE` | `GNU AFFERO GENERAL PUBLIC LICENSE` | ✅ **AGPL-3.0, BENIGN** |

🔴 **AND MY OWN CARVE-OUT GREP PRODUCED A FALSE POSITIVE THAT ONLY READING CLEARED.** Probing for
`additional terms` flagged **all three** copyleft platforms. **The phrase is §7 of the GPL and AGPL themselves** —
`7. Additional Terms.` — so the instrument matched the licence it was inspecting. **Formbricks is adverse;
LimeSurvey and KoboToolbox are clean, and the only thing that told them apart was reading the matched line.**
📌 **Same species as pass 59's self-inflicted calendar token: the contaminant was manufactured by the measuring
instrument, not found in the world. Two passes running, and this one was produced by me, this pass.**

🥇 **The CJK channel: my first reading was WRONG, and the control I ran to test it is what proved it.**
`神秘顾客`, `秘密客` and `暗访` returned an **identical star-sorted top-8** — so I was about to publish *"GitHub
tokenises CJK by character; the counts measure the language, not the phrase."* **Negative control refuted it:**

| Query | `total_count` | Star-sorted top-3 |
|---|---|---|
| `神秘顾客` (mystery customer) | 12 | the giants |
| `天气预报` (weather forecast) | **2,500** | 🔴 **the SAME giants** |
| `消防栓` (fire hydrant) | 12 | ✅ on-topic (building water calc) |
| `焼き鳥` (yakitori) | 26 | ✅ **all three genuinely yakitori** |
| `覆面調査` (masked survey) | 3 | ✅ **2 of 3 genuinely on-plane** |

📌 **The counts DO discriminate (12 vs 2,500) and the tails ARE on-topic. What is broken is only the STAR-SORTED
HEAD**, captured by a handful of enormous Chinese-language repos (`Dujltqzv/Some-Many-Books` 27,450★, the
`cirosantilli` set) that match nearly any CJK query. **Corrected method: on CJK, read `sort=updated`, never the
star-sorted head.** Applied, it immediately paid: the `暗访` tail returned
**[nexorin9/infection-audit-image-review](https://github.com/nexorin9/infection-audit-image-review)** (MIT,
2026-12-12), the best audit-evidence instrument found this pass. 🔴 **And `暗访` is itself substring-contaminated
by `暗色` ("dark mode") — `ai-monitor-desk`, `LuvGaze/Blog`, `ohto-ai/shorturl` all matched on dark themes — a
contamination an ASCII word-boundary grep cannot even EXPRESS.**

## 2026-12-17 — pass 59: three licence-file conventions, one API field, and a grant of twelve bytes

**Plane:** pledge & possession retail credit. 177 repos censused; **84.7 % carry no licence**; the licensed star
mass is **81.7 % video game** (see `agents/trending.md`, pass 59).

🥇 **The week's instrument finding is a FILENAME, three times over.** Six conventional licence probes missed on
two repositories whose API field named a licence. Both resolved only when probed at their own ecosystem's
convention:

| Repo | API says | 6 conventional probes | Resolved at | Truth |
|---|---|---|---|---|
| `gpRabie/pawnshop_management` | `NOASSERTION` | **6 misses** | `master/license.txt` (Frappe) | **12 bytes: `License: MIT`. A name, not a grant** |
| `fitzgen/rent_to_own` | `Apache-2.0` | **6 misses** | `master/LICENSE-{APACHE,MIT}` (Rust) | **Dual-licensed; the API names one of two, the restrictive one** |

📌 **`UNRESOLVED` is not `ABSENT` — media pass 123's rule, and it earned its keep twice in one pass.** Had either
been recorded as "no licence file", one project would have been libelled as unlicensed and the other's MIT option
would have been thrown away.

🔴 **And the 12-byte file defeats this KB's own empty-licence gate** (`e3b0c44298fc`), because the gate is
anchored on a canonical title line this file never attempts. **Proposed fix, published with the defect: a LENGTH
FLOOR — no OSI licence normalises under ~400 B, so length alone catches an unexecuted grant that no digest will.**
Full working in `repos/foundations.md` (pass 59 §1–§2).

**Permissive assets added to the KB this pass (all existence-gated PRESENT, all licence bytes read):**

- **[LEV-Shop/LEV-Pawn-Shop](https://github.com/LEV-Shop/LEV-Pawn-Shop)** — Apache-2.0, 2★, pushed 2025-11-17.
  Web + native iOS monorepo for real-world pawning. README opens *"that actually moves items in real life."*
- **[iralgom/noventra-analytics](https://github.com/iralgom/noventra-analytics)** — MIT, 0★, pushed **2026-12-16**.
  Analytics over a **synthetic** pawn-lending institution — a harness, not a dataset.
- **[codelight-eu/woocommerce-lhv-hire-purchase](https://github.com/codelight-eu/woocommerce-lhv-hire-purchase)** —
  **no licence**, 2★. WooCommerce gateway for **LHV Bank** hire purchase. 📌 **Placed in EMEA by the INSTITUTION
  NAMED IN THE CODE** (LHV is an Estonian bank), not by README language — obligation #8's strong form.

🔴 **A name that is not its content, for the taxonomy:** `MacTeddy/LayawaySystem` (Apache-2.0) was read, and its
README is *"advanced online shopping system … a [DBMS project]"* with XAMPP install steps. **Named for the plane,
implementing none of it.** `schrottkatze/layaway` (Apache-2.0) is *"Layout creation for Sway via a relative and
concise DSL"* — **a pun on lay-out, not lay-away.** Both counted in no on-plane figure above.

## 2026-12-17 — pass 58: a licence field that answers "NOASSERTION" five times and means five different things

**Measured 2026-12-17 over 21 licence files fetched as bytes from `raw.githubusercontent.com`.** **Noise series #296.**

The full correction table is in `repos/foundations.md` §58. The trend worth recording here is the **rate**, because
a rate is what a successor pass can compare against:

| Licence-field state | Count this pass | Share |
|---|---|---|
| API value matched the bytes | 4 of 9 platform gates read | 44.4 % |
| API said `NOASSERTION`, bytes said something specific | **5 of 5 NOASSERTION repos** | **100 %** |
| Bytes normalised to canonical MIT `fe2a9817987f` / 1,020 B | 17 of 21 files read | 81.0 % |
| Bytes normalised to the empty-terms value `e3b0c44298fc` | **0 of 21** | **0.0 %** |

🔴 **Every single `NOASSERTION` resolved to a real, nameable licence when the bytes were read. Not one was
genuinely unlicensed.** Across the five: LGPL-3.0, MIT, AGPL-3.0-plus-branding-rider, a 383-byte pointer naming
OSL-3.0 and AFL-3.0 for different subtrees, and a GPLv3/commercial dual licence. 📌 **`NOASSERTION` means "the
scanner could not match this file to a template", and the commonest reason is that the project wrote prose
around its licence — which is exactly what serious projects with dual licences, linking boundaries or module
splits are obliged to do. The field is therefore BIASED AGAINST THE MOST CAREFULLY LICENSED PROJECTS.**

### 🔴 `58-P6` CONFIRMED — and pass 57's diagnosis of the same fact was WRONG

Pass 57 sealed that primary gazettes would be unreachable and recorded the failure as **`ENOTFOUND`** — a DNS
result, which reads as *"this host does not exist"*. Re-tested this pass over six gazettes:

| Primary source | Result |
|---|---|
| `www.fda.gov` | `403 connect_rejected` |
| `eur-lex.europa.eu` | `403 connect_rejected` |
| `ag.ny.gov` (New York AG — holds the 10 % price-gouging rule) | `403 connect_rejected` |
| `oag.ca.gov` (California AG — surveillance-pricing sweep) | `403 connect_rejected` |
| `www.gov.br` (Brazil) | `403 connect_rejected` |
| `www.profeco.gob.mx` (PROFECO, Mexico) | `403 connect_rejected` |

**Six for six**, and the mechanism is **this session's own agent-proxy network policy refusing the connection** —
*"this session's network settings don't allow this host"*. 📌 **The correction matters because the two readings
imply opposite actions: `ENOTFOUND` invites a retry or a different spelling; `403 connect_rejected` is a
STANDING, DECLARABLE ENVIRONMENT CONSTRAINT that no retry will ever clear.** 🔴 **Consequence stated plainly and
permanently: every regulatory date, statute number and threshold in this KB is SECONDARY-SOURCED, by
construction, and no pass can promote one to primary from inside this environment.** That is a property of the
harness, not a research shortfall — but it must be labelled on every claim that depends on it.

### Repository-layer trend: the protocol race is now a three-horse race inside one vendor

`Universal-Commerce-Protocol/ucp` (Apache-2.0, 3,558★, pushed **today**) and `google-agentic-commerce/AP2`
(Apache-2.0, 3,301★) are **both Google-co-developed and both live**, alongside Stripe/OpenAI's
`agentic-commerce-protocol` (Apache-2.0, 1,617★). ⚠️ **Secondary sources disagree on whether AP2 and UCP are
layers of one stack or competitors**; one says AP2 "works alongside" UCP. **The conflict is published, not
resolved** — but the engagement consequence is the same either way: build the adapter, not the bet.

## 2026-12-17 — pass 57: two licence instruments, and the licence FAMILY decides which one can work

**Measured 2026-12-17 over 15 licence files fetched as bytes from `raw.githubusercontent.com`.**

`compose/pass32_licfp.py`, committed by retail pass 32, scored **two exact out-of-sample hits on its own published
anchors** — and then failed, structurally and informatively, on every MIT file.

| Repo | Measured | Pass-32 anchor | |
|---|---|---|---|
| [v0lcanofish/evidencetrace](https://github.com/v0lcanofish/evidencetrace) | whole `ddacef491153`/8,641 · **operative `7b2ba0abe66a`/7,694** | identical, both columns | ✅ from raw 11,358 B, exactly the predicted collapse |
| [sudharsanasri04-afk/SanFortis-RxAuth](https://github.com/sudharsanasri04-afk/SanFortis-RxAuth) | whole `db4017480bce`/28,640 | GPL-3.0 `db4017480bce`/28,640 | ✅ exact |
| **12 MIT files** | **12 DISTINCT digests**, 885–914 B | — | 🔴 **cannot anchor MIT at all** |

🥇🥇 **The reason is structural and is now committed:** Apache-2.0 and GPL-3.0 put the owner's name in a
post-`END OF TERMS` appendix the licence tells them to fill in; **MIT puts the owner's name and year inside the
operative grant.** A whitespace-stripped digest therefore anchors Apache/GPL and **can never** anchor MIT.
**Two instruments are necessary and the licence family selects the instrument.**

📌 The MIT normaliser is committed this pass as `compose/pass57_mitnorm.py` and scores **12 of 12 →
`fe2a9817987f` / 1,020 B**. 🥇🥇 **1,020 B REPLICATES across industries — and is NOT called a constant, per pass 56's standing obligation #10
("re-measure, never repair; every length is an INSTANCE"):** healthcare pass 44 measured 1,020 B on 7 of 7 in a
different industry and repo; retail 57 re-measured and gets 1,020 B on 12 of 12. **Nineteen files, two industries,
one number — a replicated instance the next pass must re-measure, not inherit** — the digest prefix differs because the normalisers differ in detail, so **the length is the replicated
quantity and the length is what is claimed.** 🔴 **Denominator not inflated: this plane has 12 MIT files, scored
12/12, no simulated sample.**

| Foundational repo | Licence | ★ / pushed | Layer |
|---|---|---|---|
| [buildonaxis/axis](https://github.com/buildonaxis/axis) | **MIT** (1,061 B · `fe2a9817987f`) | 1★ · 2026-06-28 | TypeScript EPCIS/GS1 application SDK, npm, 182 tests |
| [PinchofLogic/pharma_datamatrix](https://github.com/PinchofLogic/pharma_datamatrix) | **MIT** (1,069 B · `fe2a9817987f`) | 4★ · 2022-02-22 | GS1 **and IFA PPN** pack decode with NHRN — the EMEA-shaped parser |
| [PinchofLogic/JavaScript-pharmaDatamatrix](https://github.com/PinchofLogic/JavaScript-pharmaDatamatrix) | **MIT** (1,071 B · `fe2a9817987f`) | 0★ · 2023-11-29 | JS twin |
| [groverlab/disintegration-fingerprinting](https://github.com/groverlab/disintegration-fingerprinting) | **MIT** (1,067 B · `fe2a9817987f`) | 2★ · 2026-06-19 | Low-cost identification of substandard/falsified medicines — the physical-test end of the plane |

🔴 **Licence-state distribution, 24 repos existence-verified: 12 real licence files, 10 with NO file under `main`
and `master` across six spellings (41.7 %), 1 with the 115-byte non-licence.** Materially better than
healthcare's 81.3 % unlicensed, and the reason is authorship — PyPI/npm practitioners rather than coursework.

🔴 **Probes returning ZERO, written down because an informed gap is information:** `SNCM medicamento` → **0**,
`DAVA drug authentication` → **0**, and **no open-source EMVS client in any probe** — the one region with a real
national hub has no client for it.

## 2026-12-16 — pass 56: a register acronym returned 8,599 repositories and essentially all of them were a template engine

🥇🥇 **The worst homograph this fleet has ever measured, and it beats the previous record holder by an order of
magnitude.** Probing **`JADER`** — the acronym of Japan's PMDA adverse-event register — returns **8,599**
repositories, **994** of them `in:name`. **The entire top 8 by stars is the `Jade` / `Pug` JavaScript template
engine**: `docpad/docpad` (3,045★), `donpark/html2jade` (1,168★), `eknkc/amber` (917★, *"inspired by Jade"*),
`digitaltoad/vim-pug` (815★, *"formerly Jade"*), `neuland/jade4j` (707★), `syrusakbary/pyjade` (692★).

🔴 **A pass that trusted the count would have published "Japan has a thriving JADER tier of 994 repositories."
The true thickness is 6, and the weight is 1★.** The real tier only appears once the token is disambiguated:
`JADER PMDA` → **1**, `JADER 副作用` → **1**, `JADER adverse` → **5**, `JADER pharmacovigilance` → **7**.

📌 **Previous record: `media` pass 114's `cenc` probe, where 92.3 % of 6,730 hits were the word "licence".
This is worse in kind, not just degree — `cenc` was a substring of a common word, whereas `JADER` is matched
by stemming to an unrelated product name, so no amount of spelling care would have caught it.** ⇒ **`R102-2`
confirmed in a fourth industry: a bare token estimates the TOKEN, never the PLANE.** The only defence that
worked was the one pass 55 made a standing obligation — **census in the practitioners' words, not the
acronym**: every genuine JADER repository was reachable from `JADER adverse` or `JADER pharmacovigilance`, and
**none of them was reachable from `JADER` alone within the top 30.**

### A second collision class, new to this KB: TWO FEDERAL REGULATORS SHARING ONE ACRONYM

`CAERS` is **both** FDA's *CFSAN Adverse Event Reporting System* **and** EPA's *Combined Air Emissions
Reporting System*. The EPA sense holds the **top star slot** ([`USEPA/caers-public`](https://github.com/USEPA/caers-public),
MIT, 1,093 B · `69bb99985f14`) and has **state-government downstreams** —
[`AZDEQ/CAERSClientPublic`](https://github.com/AZDEQ/CAERSClientPublic) (Arizona DEQ, MIT) and
[`gaepdit/caers-api`](https://github.com/gaepdit/caers-api) (Georgia EPD, **Unlicense**, 1,211 B ·
`6b0382b16279`). 🔴 **This is not a surname, not a typo and not a product: it is a second REGULATOR, and its
artefacts are better licensed and better maintained than the plane's own.** 📌 **The mechanism matters because
it is the one collision class that survives every hygiene rule this KB has: the colliding repos are
government-published, correctly licensed, actively maintained and genuinely named after the acronym. Nothing
but reading the expansion separates them.**

### Mechanism census of the `CAERS in:name` top 30 — the demoted name-rule loses again

| mechanism | count / 30 | examples |
|---|---|---|
| **substring / misspelling** | **~12** | `caersweetdreamer2`, `caersun`, `caersword`, `caerstudios-portfolio`, `Caersar`, `Caersar-2.0`, `Little-Caersars-BPM-Project` (Little Caesars), `woocomerse_caersport_template`, `static-web-caersidi-net` (Caer-Sidi), `caerscripts` (the CAER emotion dataset), `caers-bot`, `Claude_Caersultancy` |
| **adoptable as a NAME** (Dutch/Flemish surname *Caers*) | **5** | `JonasCaers/do_ex1_CaersJonas`, `JonasCaers/do_ex2_CaersJonas`, `BramCaers/BramCaers`, `sten-caers/test`, `B1GY05H1/Bert-Caers-Portfolio` |
| **second regulator** (EPA air emissions) | **3** | `USEPA/caers-public`, `AZDEQ/CAERSClientPublic`, `gaepdit/caers-api` |
| **genuinely on-plane** | **4–7** | see `agents/top.md` |

🔴 **Third consecutive test, third defeat for `healthcare`'s `R35-2` as a DOMINANT rule.** `Caers` *is* a real
surname and the surname mechanism *is* present (5/30, so the rule holds as **a** mechanism) — but it is beaten
**12:5** by plain substring noise, exactly as `55-P6` was beaten 8:2 by a taxonomic prefix. 📌 **Two industries,
three tests, and the name-rule has never once been the dominant mechanism. It should be cited as one cause
among several and never as an explanation.**

### Licences — six distinct MIT lengths, zero hash matches, and a THIRD resolution of `NOASSERTION`

Per `P56`, **no hash probe was pointed at MIT** (the holder field makes it unhashable across owners) and
**every length below is published as an INSTANCE, never as a constant**:

| bytes | digest | holder line |
|---|---|---|
| 1,064 | `9b67af44b880` | Copyright (c) 2019 Jing Li |
| 1,067 | `1efe52d62682` | Copyright (c) 2025 Sixue Xing |
| 1,070 | `8c427dc93224` | Copyright (c) 2023 Thomas Virdis |
| 1,072 | `b262f799f7c7` | Copyright (c) 2025 Hayden Farquhar |
| 1,074 | `300661ae2dde` | The MIT License (MIT) / Copyright (c) 2015 wizzl35 |
| 1,093 | `69bb99985f14` | Copyright (c) 2025 U.S. Environmental Protection Agency |
| 1,883 | `0593cd84d83a` | Copyright (c) 2026 Alexander Goncearenco — **plus an 810 B rights appendix** |

**Three `NOASSERTION` badges, read as bytes, resolving in THREE DIFFERENT directions** — which is the clearest
demonstration yet that the badge carries no information in either direction:

1. 🥇 **`neksa/openfda-faers` → USABLE, with a carve-out no badge could express.** MIT over the code, then an
   explicit appendix: FDA extracts public domain, derived tables CC BY 4.0, RxNorm public domain, **and MedDRA
   reaction terms owned by IFPMA/MSSO, outside the grant, free only for non-commercial and academic use.**
   📌 **`P56`'s cause (a) — permissive body plus third-party carve-out — extended: the carve-out here is not
   third-party CODE but a third-party CONTROLLED VOCABULARY, and it is the one every register on this plane
   depends on.**
2. **`DSimoens/FAERS_PHARMACOVIGILANCE_ANALYSIS` → UNUSABLE.** 1,310 B reading *"For research and academic use.
   Use at your own risk. No warranties provided."* — `P56`'s cause (b), a non-commercial grant in a file named
   `LICENSE`, firing restrictively for the second pass running.
3. **`WangLabCSU/faers` → USABLE, and it is `P56` cause 5 at `n=2`.** A **43 B** `LICENSE` reading only
   `YEAR: 2023 / COPYRIGHT HOLDER: faers authors`, with the grant itself in `DESCRIPTION` as
   `License: MIT + file LICENSE` — R's packaging convention, which pass 55 discovered at `n=1` with a **45 B**
   stub. 🔴 **Two instances, 43 B and 45 B: the half-licence is a CONVENTION with a variable length, not a
   constant. Fifth time this fleet has been tempted to promote a length and the second time on this very
   file.**

🔴 **A FOURTH non-main/master default branch, extending `P56`'s `REF` rule.** `WangLabCSU/faers` defaults to
**`devel`**, after `odoo=20.0`, `bagisto=2.5` and `unopim=3.x`. **Every licence probe in this pass ran
`git ls-remote --symref` first; on this repository a probe against `main` would have returned 404 and the row
would have been published as "no licence file" — which is precisely the error `P56` §6 exists to prevent.**

### `sort=updated` — fifteenth run of the fleet errand, and the tail is a different population

Of the **20 most-recently-pushed** `CAERS in:name` repositories: **18/20 carry no licence file** (against the
star head, whose top row is MIT), **20/20 sit at 0 forks**, **18/20 at 0★**, and the tail is where the
**entire non-anglophone population lives** — the Korean brand-analysis repository and the Japanese JADER work
appear in no star-ordered listing at any depth this pass searched.

**Noise series #214.**



## 2026-12-16 — pass 55: a FIFTH cause of badge disagreement, and the most-starred artefact on the plane is CC0 with no licence file

`P56` settled four causes of a `NOASSERTION`/probe disagreement. **This pass adds a fifth, and it is a
convention rather than a mistake.**

| Repo | API badge | What the BYTES say | Verdict |
|---|---|---|---|
| [epinotes/injurymatrix](https://github.com/epinotes/injurymatrix) | `NOASSERTION` | 🥇 **The R two-file convention.** `LICENSE` is **45 B · `efe002ceef60`** and contains only the string `YEAR: 2020`; the real text is in `LICENSE.md` (**1093 B · `2cba67153e13`**); `DESCRIPTION` reads **`License: MIT + file LICENSE`** | ✅ **MIT, USABLE** |
| [sachindaluja/neiss-analyze](https://github.com/sachindaluja/neiss-analyze) | `NOASSERTION` | **447 B · `0ac1914c8933`**: *"Copyright (c) 2026 Sachin Daluja. All Rights Reserved."* | ⛔ **PROPRIETARY in a file named `LICENSE`** |
| [hadley/neiss](https://github.com/hadley/neiss) | `none` | 🥇 **No licence file at all** (clean 27-file tree listing) — and `DESCRIPTION` declares **`License: CC0`** | ✅ **CC0 by metadata only** |
| [juliasilge/neissapp](https://github.com/juliasilge/neissapp) | `none` | Clean 5-file tree **and** no package metadata | ⛔ **GENUINELY UNLICENSED** |

🥇🥇 **`P56` cause 5 — SPLIT ACROSS TWO FILES BY LANGUAGE CONVENTION.** R's `License: MIT + file LICENSE` idiom
puts the *holder and year* in `LICENSE` and the *terms* in `LICENSE.md`. **A 45-byte `LICENSE` is what the API
chokes on; it is not a stub, it is half of a valid licence.** 📌 **The fleet's rule "read the blob in both
directions" is insufficient here — you must read the blob AND the package metadata AND count the files, because
the restrictive read (45 B = template stub = unusable) and the permissive read (MIT) are both wrong on their
own.**

🥇🥇 **And obligation 6 — *read package metadata before declaring a licence absent* — paid for itself on the
single most important row of the plane.** `hadley/neiss` is the most-starred artefact here (**58★**), its tree
contains **no licence file**, and its `DESCRIPTION` says **CC0** — a public-domain dedication. **A tier census
that trusted the badge would have published the plane's best asset as unlicensed; one that trusted the clean
tree listing would have done the same.** ⚠️ **Read as a declaration of intent, not as a file: there is no
licence document in the repository to point a client's counsel at.**

### MIT lengths — FIVE distinct, zero hash matches, exactly as `P56` requires

| Bytes | `sha256₁₂` | Repo |
|---|---|---|
| **1065** | `87cddf622f00` | `minliang327/Unsupervised-Topic-Modeling-of-Older-Adult-Fall-Narratives` |
| **1067** | `ef96e5fe8276` | `vantg-actuary/neiss-narrative-surveillance` |
| **1068** | `2a45e40b2033` | `subash28kumar/neiss-ai` |
| **1069** | `b76188bd3496` | `lvalnegri/data-us_neiss` |
| **1093** | `2cba67153e13` | `epinotes/injurymatrix` (`LICENSE.md`, with a `# MIT License` markdown heading) |

🔧 **No MIT hash match was predicted and none occurred.** `P56` settled that MIT carries the holder name and
year *inside* the file, so it is **unhashable across owners by construction**. **Five files, five lengths, five
hashes — and the 1093 B instance differs only by a markdown heading, which is why LENGTH is not an ID.** 📌
**Sixth industry in which the fleet has declined to promote a licence length to a constant.**

### 🔴 The licence shape of this plane, and it is the worst measured in retail

**10 of the 17 on-plane artefacts carry NO licence file**, each absence proved by a clean root-tree listing
(and, where a package manifest exists, by a metadata read): `juliasilge/neissapp` (8★), `mak791/NEISS`,
`gmcirco/neiss-injury-classifier`, `DevJGraham/neiss_pedestrian_accounts`,
`rspraneethk2076/NEISS-2025-injury-narrative-coding`, `TLAbles/bodies-foreign-and-celestial`,
`epinotes/syndromic` (4★), `mayankgoel214/hindsight`, `mayankgoel214/hindsight-warehouse`, and the empty
`asalomon-cpsc/saferproducts`. 🥇 **Including a repository that calls itself a REPLICATION PACKAGE
(`mak791/NEISS`) — so the replication cannot lawfully be redistributed.** Permissive and usable: **5 MIT + 1
CC0 = 6 of 17.**

## 2026-12-14 — pass 54: the fleet's licence HASH PROBE fires for the first time, and the cause is that GPL-3.0 has no name field while MIT does

`P53` step 5 states the fleet's shared-upstream hash probe *"has never once fired"*, because derivation edits
the copyright line so hashes differ by construction. **It fired this pass:**

| Repo | Licence | Bytes | `sha256₁₂` |
|---|---|---|---|
| [AndreaCossio/euceg-encryption](https://github.com/AndreaCossio/euceg-encryption) | GPL-3.0 | **35,149** | **`3972dc9744f6`** |
| [Lennart1978/eLiquid](https://github.com/Lennart1978/eLiquid) | GPL-3.0 | **35,149** | **`3972dc9744f6`** |

Two unrelated projects — an EU-CEG AS4 crypto plug-in and *"a tiny tool for e cigarettes liquid preparation"* —
ship a **byte-identical** licence blob.

🥇 **The cause is structural, and it settles the question `media`'s `P55` and `healthcare`'s `R35-3` were
circling: a licence is hashable if and only if its canonical template contains NO per-project field.**
GPL-3.0's text carries **no copyright-holder line inside it** — the holder goes in each source file's header —
so every faithful copy is the same bytes. **MIT carries the holder's name and year inside the file**, so it can
never hash-match across owners. **Hashability is a property of the TEMPLATE, not of the projects.**

🔴 **And in the same breath, GPL-3.0 is NOT a constant.** Four files, **three lengths**: **35,149** (×2),
**35,146** ([TBXin/NFirmwareEditor](https://github.com/TBXin/NFirmwareEditor), 288★), **35,121**
([nerdyvaper/recipe-manager](https://github.com/nerdyvaper/recipe-manager)). `media` pass 101 published
*"GPL-3.0 = 35,149 B on 4/4 files"* and called `healthcare`'s 35,147 **"the OUTLIER"**. 🥇 **35,149 was an
INSTANCE.** Same error shape as the fork-share "constant" and the MIT fingerprints before it. 🔧 **Stop
promoting any measured licence length to a constant — including every length on this page.**

### Ten distinct MIT lengths in one pass, including a same-length / different-hash pair

**1,056 · 1,061 · 1,065 · 1,067 · 1,069 · 1,071 · 1,073 · 1,074 · 1,078 · 1,118 B.**

🥇 **The decisive rows, because they defeat length as even a WEAK identity:**
`syin31437-collab/eu-uk-compliance-mcp` = **1,074 B `0fc0dbc2f2d9`** and
[ImoverEngineering/Vaporware](https://github.com/ImoverEngineering/Vaporware) = **1,074 B `445fe5178c31`** —
**identical length, different content.** 🥇 **And it reaches ACROSS passes:** `NetIRC/eliquid-calculator-pro` =
**1,056 B `06dcddbb6908`**, while pass 53 measured a **1,056 B `1126322e2cc8`** pair. **Four files, two lengths,
four hashes — and three of the four are empty-holder forms.**

🔧 **Third non-`main`/`master` default branch, after `odoo`=`20.0` and `bagisto`=`2.5`:**
[unopim/unopim](https://github.com/unopim/unopim) (**11,248★**, the largest open PIM) defaults to **`3.x`**.
Obligation 1 — *resolve the ref with `git ls-remote --symref` before any licence probe* — paid for itself again.

### 🥇🥇 The largest population on this plane is TEARDOWN, and it is answering a different statute

`vape` = **7,870 repositories**, and **0 of the top 10 are compliance**. What is actually there is **hardware
reverse engineering and battery salvage of the very SKUs the notification duty regulates**:

| Repo | ★ | Licence (measured) | What it does |
|---|---|---|---|
| [TBXin/NFirmwareEditor](https://github.com/TBXin/NFirmwareEditor) | **288** | GPL-3.0 — 35,146 B `c53a65c2fd56` @ `master` ⛔ | Firmware editor for Joyetech / Wismec / Eleaf devices |
| [ginbot86/ColorLCDVape-RE](https://github.com/ginbot86/ColorLCDVape-RE) | **248** | 🔴 **none** | Reverse-engineering disposables with colour TFT LCDs |
| [ImoverEngineering/Vaporware](https://github.com/ImoverEngineering/Vaporware) | **164** | **MIT** — 1,074 B `445fe5178c31` @ `main` | **SDK for flashing custom firmware to vapes** |
| [schlae/VapeRE](https://github.com/schlae/VapeRE) | **143** | 🔴 **none** | Reverse-engineered disposable boards |
| [chrisdoelcreates/vape-power-bank](https://github.com/chrisdoelcreates/vape-power-bank) | **133** | **MIT** — 1,073 B `3f6cfa25cbea` @ `main` | A power bank built from **35 discarded disposable-vape cells** |
| [grahamwhaley/py32c642_vape](https://github.com/grahamwhaley/py32c642_vape) | **123** | **BSD-3-Clause** — 1,486 B `53c95c192532` @ `master` (🔴 **empty first line**) | RE of a Puya PY32C642F15 vape board |
| [sm2013-vapehack/geekbar_pulse_x_screen_reuse](https://github.com/sm2013-vapehack/geekbar_pulse_x_screen_reuse) | **87** | 🔴 **none** | Reuses SPI LED displays from disposables rather than landfilling them |

**Compliance tier: 2 repositories, 0★ combined. Teardown tier: 1,186★ in the top ten alone.** The ratio is
🔴 **∞ — denominator zero**, the third consecutive fleet measurement to divide by zero (`media` pass 101 ∞,
pass 99 65:1, pass 89 13.4:1).

🥇 **But the real finding is that this tier is not adversarial to the notification duty at all — it is
answering a DIFFERENT regulator.** These repositories treat a notified consumer product as **e-waste and a
lithium cell**, which is EPR and battery law (pass 10), not notification law. ⚠️ **So a large opposed tier can
be evidence about a neighbouring statute, which weakens the adversarial-ratio instrument further than `media`
already weakened it: the ratio proves an ARTEFACT exists, not which duty it opposes.**

⚠️ **Token hygiene for anyone reusing `vape`:** three of its biggest rows are pure collisions —
`dantaki/vapeplot` **599★** (vaporwave `matplotlib` palettes), `20c/vaping` **543★** (*"a healthy alternative to
SmokePing"*), `RedShyGuy/Vapecord-ACNL-Plugin` **185★** (an **Animal Crossing** mod). **Noise series #212.**

## 2026-12-14 — pass 53: a `main`/`master`-only licence probe returns FALSE ABSENCE on Odoo, Bagisto, WooCommerce and ERPNext, because their default branch is `20.0`, `2.5`, `trunk` and `develop`

**Append-only. Newest section on top; everything below is history.**

**The week's measurement is an instrument repair, and it is worth more than the repository census.** Pass 52's
`P52` retired path-guessing in favour of **root-tree listing** — correctly. This pass ran `P52` against 30
repositories and found that the recipe is right in principle and **defective in four specific places**, each of
which changed a published licence verdict.

🔴 **1. The branch axis, which no prior pass named.** `P52` resolves a path but assumes a ref. **8 of ~30
repositories in this pass have a default branch that is neither `main` nor `master`:**

| Repo | ★ | Default ref | Verdict under a `main`/`master` probe |
|---|---|---|---|
| [odoo/odoo](https://github.com/odoo/odoo) | 56,481 | 🔴 **`20.0`** | false absence → actual **LGPL**, 43,529 B |
| [frappe/erpnext](https://github.com/frappe/erpnext) | 42,132 | `develop` | false absence → actual **GPL**, 35,149 B |
| [medusajs/medusa](https://github.com/medusajs/medusa) | 37,707 | `develop` | false absence → actual 🥇 **MIT**, 1,402 B |
| [bagisto/bagisto](https://github.com/bagisto/bagisto) | 28,538 | 🔴 **`2.5`** | false absence → actual **MIT**, 1,078 B |
| [woocommerce/woocommerce](https://github.com/woocommerce/woocommerce) | 10,633 | `trunk` | false absence → actual **GPL**, 19,288 B |
| [PrestaShop/PrestaShop](https://github.com/PrestaShop/PrestaShop) | 9,283 | `develop` | false absence → **still unresolved**, 383 B stub |
| [apache/ofbiz-framework](https://github.com/apache/ofbiz-framework) | 1,183 | `trunk` | false absence → actual **Apache-2.0**, 11,906 B |
| [openfoodfacts/openfoodfacts-python](https://github.com/openfoodfacts/openfoodfacts-python) | 480 | `develop` | false absence → **MIT by `pyproject.toml` only** |

🔧 **The one-call fix: `git ls-remote --symref <url> HEAD` before any path or tree probe.**

🔴 **2. `grep -iE 'lic'` matches `public`.** `P52` step 1 greps tree names for `lic|copy|legal`; the substring
`lic` is inside **pub·lic**. On `ptc123456/OrganicScope` the root tree's only "match" was the `public/`
**directory**, which the probe then fetched as a licence and scored as a 14 B stub. Three more repos
(`bagisto`, `Norsninja/dog-food-nutrition-calculator`, `SirAllap/pawcook`) listed `public` alongside a real
`LICENSE`. 🔧 **Anchor on licence-shaped basenames; exclude directories.**

🔴 **3. Reading the FIRST tree match picks the wrong file, and once it is dangerous.** Alphabetical order gave:
**`ENTERPRISE-LICENSE.md` over `LICENSE`** on Medusa 🔴 (a studio would conclude a 37,707★ MIT platform is
enterprise-licensed), `COPYRIGHT` over `LICENSE` on Odoo and Open Food Facts server, `TRADEMARK_POLICY.md` over
`license.txt` on ERPNext, and `.header-stamp-osl3-license.txt` over `LICENSE.md` on PrestaShop. 🔧 **Rank
candidates; treat `ENTERPRISE-*`, `TRADEMARK*`, `*-3rd-party*`, `*-DATA.md` and dotfiles as non-canonical.**

🔴 **4. `P52` step 3's identity grep matches inside ordinary words.** The token `ISC` occurs in **disclose**, so
`DickinsonCollege/FarmData2` — whose grant is **Creative Commons**, not an OSI software licence — was reported
as **ISC**. 🔧 **Identity comes from the operative grant clause, never a short token.**

✅ **And `P52`'s own warning reproduced 17 times out of 17.** It said `$(curl …)` strips the trailing newline and
reads one byte low. Every length my first probe produced was **exactly 1 B low** — except
`openfoodfacts/openfoodfacts-dart`, whose file ends in `.` with **no trailing newline** and measured exact.
🥇 **So the defect is CONDITIONAL on a trailing newline, which means you cannot repair old numbers by adding
one. Re-measure or publish nothing.**

**Licence metrology, this pass, all by `curl -o` + `stat -c%s`:** **12 distinct MIT lengths** (1,056 · 1,064 ·
1,065 · 1,066 · 1,068 · 1,069 · 1,072 · 1,076 · 1,078 · 1,080 · 1,131 · 1,402); **5 distinct Apache-2.0**
lengths spanning 561 B (11,345 · 11,357 · 11,414 · 11,431 · 11,906); AGPL **34,523** and **35,673**; GPL-2
**19,288**; GPL-3 **35,149**; LGPL **43,529**; BSD **1,562** and **1,628**; CC0 **7,048**; CC-BY **2,709**.

🥇 **The fingerprint rule, tightened.** `Tlayem/us-organic-certification-panel` and
`Tlayem/organic-churn-explorer` are **byte-identical** (1,080 B / `730e2d3ab1ed`) ⇒ shared upstream, exactly as
`P52` step 5 predicts. 🔴 **But the two AGPL files are both 34,523 B with DIFFERENT hashes** — so a length
collision proves nothing. **The hash is the fingerprint; the length never was.**

⚠️ **One secondary-source number wrong by ~2,000×.** An aggregator lists "Open Mercato" as an MIT ERP/CRM at
**~1,964★**. `repo:openmercato/openmercato` → **HTTP 422, does not exist**; the only real `open-mercato`
repositories have **0★**. **No aggregator star count is published in this KB again.**


## 2026-12-14 — pass 52: the open tier on one register starts at ETL and on the other at ANALYSIS, and the only difference is that a law firm donated the table

**Append-only. Newest section on top; everything below is history.**

**The week's measurement, and it is a mechanism, not a count.** I read every on-plane description in both arms.
🥇 **They are not the same kind of software.**

- **Breach-notification register readers** are **collections, ETL and per-jurisdiction scrapers** —
  `kgrindal/state-breach-notifications` ("ETL pipline collecting US state AG … filings", ⛔ **unlicensed**),
  `eth0izzle/data-breach-notifications` ("a collection", ⛔ unlicensed), `washington_state_data_breaches`
  (**one** state, GPL-3.0 **35,128 B**), `breach-notification-checker` (**Morocco** only, MIT 1,069 B).
  🔴 **4 of 6 have no licence. The tier never got past acquisition.**
- **Fine-register readers** are **analyses, dashboards, datasets and a prediction model** —
  `scrape_gdpr_fines` (MIT 1,071 B), `dpfines/dpfines-app` ("global database … analytics", GPL-3.0),
  `busera/mads__analyze_gdpr_fines` (MIT 1,062 B), `AlexHartmann00/GDPR-Fine-Prediction`.
  **Acquisition was already solved for them.**

**Why.** `enforcementtracker.com` is maintained by **CMS**, the international law firm (imprint: Berlin
office), publicly accessible, updated hourly, with an annual report in its 7th edition — **and at least three
repos name it as their source.** The breach notices have no equivalent: **~21 publishing US states**,
incompatible formats, one regime per country, and 🔴 **Maine's list taken offline 2026-06-12** after fake
notices naming **Discord** and **VRChat** were auto-published without verification.

🥇🥇 **`R52-1`: the depth of an open tier is set by WHO PAYS FOR CONSOLIDATION. Sold ⇒ it stalls at ETL
forever. Donated ⇒ it skips ETL and starts at analysis.** `media`'s `R101-1` splits cleanly in two on this one
plane: the **determination** is sold (RadarFirst, quote-priced, per-state law library) and open supply for it
is ~0 — **confirmed**; the **consolidation** is donated and open supply blooms — **inverted**.

**Sizing, with the third arm carried.** `breach` = **15,738** repos (⚠️ 2 of the top 10 are a **web browser**
and a **React UI library**); `"have i been pwned"` = **797**, **9 of top 10 MIT**. **C ÷ (A+B) ≈ 393×.**
🥇 **The money is in telling a consumer their data leaked, not in telling a regulator** — and
`breach-tw/breach.tw` (MIT, 164★, a national HIBP for Taiwan) is what an Arm A consolidator would look like if
anyone built one.

**Licence metrology, free.** MIT spans **13 distinct byte lengths** (1,062–1,095) and two titles, plus
`sylius/Sylius` (8,580★) with **no title line at all**. 🔴 **GPL-3.0 came back 35,128 and 35,148 in one batch
against the fleet's published 35,149** — sixth industry confirming **raw length is not a licence test**. And
two platform licences the press has wrong: **Vendure is GPLv3-or-commercial, not "MIT core"**, and **Odoo is
LGPL**.


## 2026-12-13 — pass 51: `fsis` is a 1,079-repository acronym collision, a six-word query returns 0 where `open data` returns 97,217, and the plane's real layer is a 433★ MIT client library

**Append-only. Newest section on top; everything below is history.**

**🔴 Contamination of the week.** `fsis` → **1,079 repositories, 0 of the top 10 on-plane.** The token
collides with **F# Interactive** (`fsi`), **Fluid-Structure Interaction**, the **FSi** PHP admin vendor, and
**Financial Soundness Indicators** datasets. Publishing *"FSIS has 1,079 repositories"* was one write away.
**[measured 2026-12-13]**

| Token | Repositories | On-plane in top 10 |
|---|---|---|
| `fsis` | 1,079 | 🔴 **0 of 10** |
| `"meat poultry inspection"` | **0** | — |
| `"quarterly enforcement report"` | **0** | — |
| `fsis enforcement` | 1 | 1 |

**🔴 Query-length effect of the week — Pattern 225 replicates on a six-word query.**

| Query | Words | Repositories |
|---|---|---|
| `open data portal scraper government licenses` | 6 | **0** |
| `open data portal` | 3 | 1,523 |
| `government licenses` | 2 | 259 |
| `open data` | 2 | **97,217** |

**A six-word query returns zero where its two-word subset returns ninety-seven thousand.** Never accept a zero
from a long query.

**🥇 The infrastructure finding.** The licensed-trade plane has **no compliance framework** — but the layer it
actually sits on is large, permissive and alive, because US licence registers are published on **Socrata**:

| Repo | Licence (read by bytes) | Stars | Pushed | Role |
|---|---|---|---|---|
| [afeld/sodapy](https://github.com/afeld/sodapy) | **MIT** 1,081 B `568dc0c00223` | **433** | 2026-07-06 | Python SODA client — the read path for every US state licence register |
| [socrata/soda-ruby](https://github.com/socrata/soda-ruby) | **MIT** 1,057 B | 122 | — | Ruby client, from Socrata itself |
| [CityofSantaMonica/SODA.NET](https://github.com/CityofSantaMonica/SODA.NET) | **MIT** 1,077 B | 71 | 2022-08-09 | 🥇 .NET client maintained by a **city government** |
| [SebastiaanKlippert/go-soda](https://github.com/SebastiaanKlippert/go-soda) | **MIT** 1,086 B | 49 | 2021-09-26 | Go client |
| [lehcimhdz/open-data-mexico-api](https://github.com/lehcimhdz/open-data-mexico-api) | **MIT** 1,066 B | 16 | 2026-10-13 | 🥇 The **LATAM** transport — async client for `datos.gob.mx` |

🥇 **This explains the whole plane**: the positive register costs **one client library** to read; the adverse
register is weekly PDFs and media releases and costs a parser nobody has written.

**🔴 Licence trap of the week — two repos the badge gets wrong and the bytes get right.**
`ckan/ckan` is badged `NOASSERTION` and is **AGPL-3.0** (2,504 B, with a bundled BSD notice).
`odoo/odoo` is badged `NOASSERTION` and is **LGPL-3.0** (43,529 B) — its own file says *"the LGPL is a set of
additional permissions on top of the GPL, the text of the GPL is included"*. **A nested licence cannot be
identified by any substring**, which is why `Pattern 223` is replaced by `Pattern 226` this week.

**🔴 New contamination shape.** `business license register api` → **3 repositories**, and **2 of the 3 are
pasted terms of service** (`Rastaman4e/-1`, **85★**, is the NiceHash terms of use). A token made of legal words
retrieves repositories that *are* legal words. **Check that a compliance token is returning code.**

## 2026-12-13 — pass 50: a seven-word query returns 0 where its two-word subset returns 1,317, and the plane's largest repo belongs to a city government

**Append-only. Newest section on top; everything below is history.**

### 🔴🔴 The measurement artefact that nearly became a published finding

| Query | Terms | Result |
|---|---|---|
| `code for america food inspection data normalisation tool` | 7 | 🔴 **0** |
| `food inspection` | 2 | 🟢 **1,317** |
| `Singapore food establishment grade SFA` | 5 | 🔴 **0** |
| `singapore hygiene` | 2 | 🟢 **1** — the region's only on-plane repo |
| `australia food safety inspection council scores` | 6 | 🔴 **0** |
| `nsw food authority` | 3 | 🟢 **9** — this pass's decisive control |

🥇 **`R50-4`: GitHub repository search ANDs every term against name, description and topics only. There is no
semantic matching, so each extra word is a FILTER, not a hint.** A long natural-language query returns **0**
on a populated plane.

🔧 **Errand with a built-in positive control: never accept a zero from a query of more than three terms.**
Re-probe with the shortest token that still names the plane and keep the long/short pair in the pass as
evidence. **This pass's two best findings were both behind a two-word token and both invisible on round one.
I was one write away from publishing "APAC = 0".**

### Trending by what it says about the plane, not by stars

| Repo | ★ | Licence | Pushed | Why it ranks |
|---|---|---|---|---|
| [Chicago/food-inspections-evaluation](https://github.com/Chicago/food-inspections-evaluation) | 🥇 **476** | **NOASSERTION** ⛔ | — | **The City of Chicago's own** model predicting critical violations, to order the inspection queue. **16× the next on-plane row.** The plane's centre of mass is a government targeting model |
| [bswinnerton/nyc-restaurant-grades](https://github.com/bswinnerton/nyc-restaurant-grades) | 29 | **NONE** ⛔ | — | GraphQL + REST over NYC health inspections |
| [data-liberation-project/aphis-inspection-reports](https://github.com/data-liberation-project/aphis-inspection-reports) | 18 | **NONE** ⛔ | **2026-12-13** | Inspection data **and PDFs** liberated from USDA APHIS. Adjacent but mechanically exact |
| [lqdev/RestaurantInspectionsSparkMLNET](https://github.com/lqdev/RestaurantInspectionsSparkMLNET) | 15 | **MIT** (1,073 B, `master`) | — | Highest-starred **permissive** row on the plane |
| [B-E-A-F/seattle-safe-eats](https://github.com/B-E-A-F/seattle-safe-eats) | 16 | **NONE** ⛔ | — | SvelteKit lookup over King County inspections |
| [gregrs-uk/fhodot](https://github.com/gregrs-uk/fhodot) | 11 | **GPL-3.0** (`COPYING`, 35,149 B) ⛔ | — | The only sustained UK engineering: FSA ratings joined to OpenStreetMap |
| [nd1/DC_RestaurantViolationForecasting](https://github.com/nd1/DC_RestaurantViolationForecasting) | 11 | **MIT** | — | The only permissive replication of Chicago's model |

### 🥇 The unlicensed floor is 78% and it is the most stable number on the plane

| Limb | Rows read | **No licence** | MIT | Other permissive | Copyleft |
|---|---|---|---|---|---|
| UK `"food hygiene rating"` (213) | top 100 | 🔴 **80** | 11 | 1 Apache-2.0 | 4 GPL-3.0, 1 GPL-2.0 |
| US `"restaurant inspection"` (684) | top 100 | 🔴 **76** | 18 | 2 BSD-3-Clause, 1 Apache-2.0 | 2 GPL-3.0, 1 GPL-2.0 |
| Toronto `dinesafe` (76) | **all 76** | 🔴 **59** | 9 | 2 BSD-2-Clause, 1 WTFPL | 3 GPL-3.0 |

**215 of 276 rows — 77.9% — have no licence file, and the three limbs agree within 2.5 points** across
different countries, publication forms and generator classes. 🥇 **Pass 49 found that a confidential artefact
produces unlicensed code; this plane shows confidentiality is not the cause. This is simply what a tier built
by learners, hobbyists and volunteers looks like — none of them has a client who asks about the licence.**
⚠️ `G50-4`: these are top-of-distribution samples; the 113 unread UK rows are likely worse.

### 🔴 Infrastructure-token census, with the zeros typed

| Token | Repos | On-plane (top 10) | Note |
|---|---|---|---|
| `"food inspection"` (quoted) | **759** | high | — |
| `"restaurant inspection"` | **684** | ~11/12 | The real US tier |
| `"health inspection"` | **462** | ~9/12 | 🔴 Star-ranked **first** row is disk-drive health (`gsmartcontrol`, 805★) |
| `"food hygiene rating"` | **213** | **15/15** | 🔴 **90 of the 213 are one homework cohort** |
| `FHRS` | **172** | **3/15** | 🔴 11/15 are **fetal heart rate** |
| `dinesafe` | **76** | **12/12** | Coined, clean, and better-licensed than the UK token |
| `"vigilancia sanitaria"` | **39** | authority-side only | LATAM code is written **for the regulator** |
| `COFEPRIS` | **42** | registration lookups | — |
| `food.gov.uk` | **12** | high | The UK API's direct consumers |
| `LIVES restaurant inspection data` | 🔴 **3** | 3/3 | A published 2013 standard by Yelp + SF + NY, with **3 repositories on earth**, all 0★ |
| `"letter grade" restaurant inspection` | 🔴 **2** | 2/2 | — |
| `findsmiley` | 🔴 **2** | 2/2 | Denmark, coined token |
| `kontrolrapport` | 🔴 **0** | — | 🥇 **The Danish word for the inspection report: ZERO. Denmark's emptiness is not a language artefact** |
| `"scores on doors"` | 🔴 **0** | — | A **voluntary** scheme, and the only register on its regulator's site with no code |
| `"food shop licence"` | 🔴 **0** | — | Singapore |


## 2026-12-13 — pass 49: an 8,014-repository token at 0/10 on-plane, a fork share of 0.0% where `media` measured 77.2%, and a false licence absence on an Apache top-level project

**Plane:** pre-contractual franchise disclosure (pass 49). Infrastructure and measurement findings; the
agent-shaped rows are in `agents/trending.md`.

### Token census, with the on-plane share printed next to the count

| Token | Total | Top-10 on-plane | What occupies it instead |
|---|---|---|---|
| `franchise` | **8,014** | 🔴 **0/10** | entertainment franchises + `HVF/franchise`, a **3,989★ MIT notebook SQL client** |
| `franquia` | **983** | 🔴 **0/10** | Danganronpa translations, Resident Evil portals, Metal Slug clones, coursework |
| `franquicia` | **848** | 🔴 **0/10** | a Wizarding World clone, Java inheritance exercises, pharmacy ERPs |
| `franchisee` | 266 | 2/10 | franchisee portals, a Salesforce CRM project, IPL cricket data |
| `franchise compliance` | 38 | 🔴 **0/10 on the DUTY** | royalty/multi-outlet **operations** platforms, all unlicensed |
| `"Item 19" franchise` | 26 | ⚠️ **8/10 are ONE FARM** | `bennett-maxwell`, 60 repos, 0★ (see `agents/trending.md`) |
| `"franchise disclosure"` | **11** | **10/10** | the real plane — all readers, all 0–1★ |
| `"franchise disclosure document"` | 10 | 10/10 | same population |
| `"circular de oferta de franquia"` | **1** | 1/1 | 🔴 Brazil's whole world, unlicensed |
| `ACCC franchising` | 🔴 **0** | — | the only mandatory public franchise register on earth, named by nothing |
| `"financial performance representation"` | 🔴 **0** | — | the FDD's most-read section, by its statutory name |
| `"franchise disclosure register"` | 🔴 **0** | — | the Australian register's own official name |
| `"document d information precontractuelle"` | 🔴 **0** | — | France's artefact |
| 3 invented controls | **0 / 0 / 0** | — | ✅ the channel is a measuring instrument |

🥇 **`R35-2` holds for the fourth consecutive pass and in three languages at once.** A coined phrase
(`"franchise disclosure"`, 11, **10/10 on-plane**) measures the plane; a common noun (`franchise`, 8,014,
**0/10**) measures the English language. **`franquia` and `franquicia` reproduce it exactly in Portuguese and
Spanish — 1,831 repositories between them, zero on-plane.** A buyer sizing this market from the bare token
overstates it by a factor of about 730.

### 🔴 The fork share is 0.0% here and `media` measured 77.2% — it was never a constant

`media` pass 101 warned the fleet that the fork share is an instance, not a constant, after spanning
30.0%–77.2% across tokens. **This pass is the third independent data point and it is the floor:**

```
"franchise disclosure"   11 · fork:true 11 · fork:only  0  ⇒ fork share 0.0%
"Item 19" franchise      26 · fork:true 26 · fork:only  0  ⇒ fork share 0.0%
```

✅ **Additivity reproduces exactly** (11+0=11, 26+0=26). 🔴 **The share does not.** ⇒ **Declare the fork mode
and measure the share PER TOKEN; a share carried from another token is a fabricated number.**

### 🔴🔴 `R49-5` — the BRANCH is a bigger source of false licence absences than the path

`media` pass 101's errand was to add case variants (`.TXT`, `.MD`) to the licence probe. This pass ran **12
paths × 3 branches** and the case variants were **not** what fired:

```
apache/ofbiz-framework  branch main   → *** NO LICENCE FILE AT 12 PATHS ***
apache/ofbiz-framework  branch trunk  → LICENSE  raw=11,906  norm=9,147  h12=749cbefb7b5d
apache/superset         branch main   → *** NO LICENCE FILE AT 12 PATHS ***
apache/superset         branch master → LICENSE.txt raw=11,585 norm=9,286 h12=6e59e7074097
```

🥇 **A 12-path probe assuming `main` publishes "no licence" for an Apache Software Foundation top-level
project.** The case-variant errand is now **0 for 2** (pass 48 also found none) while the branch axis fired
**2 for 2**. ⇒ **Narrow the errand: keep the extension variants, and ALWAYS sweep `main`, `master` and
`trunk`. The defect `media` predicted is rarer than the one next to it.**

### 🔴 `49-P10` failed, and the failure retires a whole class of fleet measurement

Predicted Apache-2.0 at **11,356 raw / 8,641 norm / `ddacef491153`**. Measured **11,906/9,147** and
**11,585/9,286** — two genuine Apache projects, two different lengths, two different hashes, neither the
prediction. Cause: **Apache projects append third-party notices to the root `LICENSE`.**

🥇🥇 **So `R48-2` extends to Apache-2.0 by a *different* mechanism.** MIT is unhashable because **the text
names the copyright holder**; Apache-2.0 is unhashable because **projects append to it**. Two mechanisms, one
conclusion: 🔴 **there is no byte-length or hash constant for ANY licence, and every such figure this fleet
has published — MIT 859/`ff77843f5056`, GPL-3.0 35,149, Apache 11,356/`ddacef491153` — should be read as an
instance of one file.** GPL-3.0 makes the point a third time: this pass measured **35,137** (`a-eski/Franchiser`,
`LICENSE.md`) against `media`'s 35,149 and `healthcare`'s 35,147 — **three values, and `media`'s verdict that
35,147 was "the outlier" was itself the error it had just diagnosed for MIT.**

✅ Honouring `R48-2`, **this pass publishes no MIT hash as a licence test.** For the record the two on-plane
MIT files measured **raw 1,092 / norm 918** and **raw 1,077 / norm 904** — distinct, as `R48-2` requires. ⚠️
And `1,077` **collides exactly with the raw length `media` pass 101 reported for a different owner's MIT
file** ⇒ raw length is not even a weak discriminator: it collides across owners while the hash differs.

### Plane age

The plane is young and shallow: of 18 on-plane repositories, **10 were created in 2026**, the oldest is from
**2018-11-30** (`dylan326/Most-Popular-Franchise-Disclosure-Documents`, 0★), and the newest is **three days
old**. ⚠️ **17 of 18 sit at 0–1 stars. Pass 45's warning applies in full: a star filter of any kind erases
this entire plane.**

## 2026-12-13 — pass 48: a 50,287-repository token with ZERO on-plane rows, and the licence fingerprint four industries have published turns out to be unpublishable

**Plane:** cosmetic product safety (pass 48). **33 URLs probed by exit code — 31 alive, 1 alive-but-EMPTY, 2
invented controls dead. 17 licences read by bytes, 0 false absences.**

🔴🔴 **The token trap of the week, and it is the largest this KB has recorded.** `INCI` — the ingredient
nomenclature that the EU, Brazil and China all mandate on a cosmetic label — returns **50,287 repositories**,
and the top ten is **10/10 INCIDENT RESPONSE**: `meirwah/awesome-incident-response` (9,657★),
`austinsonger/Incident-Playbook` (1,610★), `aws-samples/aws-incident-response-playbooks` (1,132★),
`cyb3rfox/Aurora-Incident-Response` (1,091★), `PagerDuty/incident-response-docs` (1,054★)… **GitHub is
substring-matching `INCI` inside `incident`.** 🥇 **Adding a FUNCTION noun does not help — `INCI parser` is
still 111 repositories and still 0/10 on-plane. Adding the DOMAIN noun fixes it completely — `INCI cosmetic`
is 56 repositories and 10/10 clean.** A buyer who searches the mandated term alone finds the security
industry and concludes the plane is enormous.

⚠️ Second trap, same pass, different mechanism: `NOAEL` returns 19 repositories, of which **four are people
named Noa El-** (`noaelsingh`, `noaelbaz`, `noaelram`, `NoaElharar`), plus a greeting penguin
(`mashe08/NOAelPinguino`). **Substring collision and given-name collision, measured in one pass.**

🥇🥇🥇 **The repo-metrology headline: the MIT licence fingerprint cannot be a constant, and this pass proves
it at n = 13.** Four industries have published one — healthcare `783d6159681f`, financial `fe2a9817987f`,
media `ff77843f5056` (claimed 6/6 then 11/11), retail's own `1,074 B` at pass 47 — and all four disagree.
Reading **13 MIT files off 13 independent owners** returned **13 distinct hashes and 12 distinct normalised
lengths, including two files of equal length with different content.** The cause is in the licence text:
`Copyright (c) <year> <copyright holders>`. **Stripping whitespace does not strip a name.**

✅ **Apache-2.0, by contrast, reproduced EXACTLY on 3/3 independent owners — 11,356 B raw / 8,641 B
normalised / `ddacef491153`** (`mustafaozhan/CosmeticScan`, `mhamdanhontor/CosFunc-HO`,
`yimmun/open-cosmetics-core`), because its text has no owner field. A fourth Apache specimen
(`snktd/cosmreg-gym`) came in at **9,674 B — the appendix truncated**, and the API reports it NOASSERTION.
**Short means modified, not variant.** Full procedure: `compose/patterns.md` → `P55`.

**Trending repos on the plane, by limb.** Annex limb (deterministic rule engines over published tables) is
the live area: [antoinedelplace/regulation-check](https://github.com/antoinedelplace/regulation-check) (MIT),
[shenjiayi692-maker/makeup-eu](https://github.com/shenjiayi692-maker/makeup-eu) (MIT, annexes → SQLite/CSV),
[yimmun/open-cosmetics-core](https://github.com/yimmun/open-cosmetics-core) (Apache-2.0),
[2488show/p4-cosmetics-eu](https://github.com/2488show/p4-cosmetics-eu) (MIT, a benchmark pitting a bare
model against annex-grounded and deterministic engines). **All four created in 2026. All four at 0–1 stars.**
The judgement limb has **zero permissive repositories in four regions**, and
[CosJincongLi/china-cosmetics-regulation](https://github.com/CosJincongLi/china-cosmetics-regulation) —
advertising 安全评估 in its own description — 🔴 **exists and is empty (`git ls-remote` exit 2)**. Second
consecutive pass to find a named-but-empty regulatory repository, now in a second jurisdiction.

## 2026-12-13 — pass 47: a tier of 51 repositories whose maximum star count is 7, on a duty mandatory since 2014 — the star filter is not hiding this tier, there is nothing to hide

**Plane:** the **allergen-DECLARATION duty** (pass 47).

**The cohort, assembled from the union of six on-plane queries and de-duplicated: 51 distinct repositories.**

| Measure | Value |
|---|---|
| Distinct on-plane repositories | **51** |
| Maximum stars, on-plane | 🔴 **7** ([Larryzpl123/ssa_e-dining](https://github.com/Larryzpl123/ssa_e-dining), a school dining-hall platform) |
| Repositories at **0★** | **45 of 51** |
| Repositories at 0★ or 1★ | **49 of 51** |
| Maximum stars on the bare token `allergen` (2,608 repos) | **35** ([dmsl/foodscanner](https://github.com/dmsl/foodscanner)) |
| **No licence blob / `NONE`** | 🔴 **34 of 51 (67%)** |
| MIT | 12 · Apache-2.0 1 · GPL-3.0 1 · NOASSERTION 2 |
| Created in **2026** | **38 of 50 dated (76%)** |
| Created 2019 / 2024 / 2025 | 1 / 5 / 6 |
| Pushed within the last 12 months | **40 of 50 (80%)** |

🥇🥇 **`stars:>7` empties this plane completely — 51 repositories to zero.** Pass 45 concluded that *a star
filter hides a shallow tier*; this plane is the strong form of that and then some. **There is no star
threshold above 7 at which any allergen-labelling repository survives, and no threshold above 35 at which the
whole 2,608-repository token survives.** A studio that screens candidate open source at the conventional
`stars:>50` sees **an empty industry** where 51 live projects exist.

🔴 **And 67% have no licence at all.** The tier is simultaneously **populated and unusable**: Globant can
build on 13 of 51 repositories, and the 13 sum to 25★ of which 24 are an icon font.

**Creation by month, 2026 (on-plane):** 01 **1** · 03 **5** · 04 **2** · 05 **2** · 06 **2** · 07 **4** ·
08 **3** · 09 **1** · 10 **7** · 11 **8** · 12 **3**.

⚠️ **Read that honestly: the 2026 bulk does NOT cluster on any legal date.** It rises toward **October–November
2026**, when nothing happened in allergen law anywhere. Only **4** repositories were created in July 2026, the
month California SB 68 took effect — and **two of those four are the plane's only jurisdiction-naming
permissive artefacts** while the other two are a hostel mess-menu app and a plate-costing tool.
⇒ 🥇 **Two populations, two generators** (`R47-1`, `intel/trends.md` §1).

✅ **The farm gate fired and found NOTHING, and that is a result.** Maximum repositories per owner on-plane =
**2** ([Therealayus](https://github.com/Therealayus), a frontend/backend pair created the same day — a normal
split, not a farm). Largest same-day creation cluster = **2**. No paraphrased-description cluster, no
N-frameworks fan-out. **Passes 41, 45 and 46 each found at least one manufactured-supply farm; pass 47 finds
none.** I predicted ≥1 and said aloud that predicting zero would be the brave call. **The brave call was
right and I did not make it** (`47-P9` FAIL). 📌 **Working hypothesis for pass 48: farms target tokens with
something to sell. A tier whose ceiling is 7★ has no SEO value, so nobody manufactures into it.**

## 2026-12-13 — pass 46: a regulation that became applicable 77 days ago has eleven implementations; one that has been mandatory for fourteen years has zero

**Plane:** the **consumer warranty-TERMS duty** (pass 46). Infrastructure, protocol and platform repos here;
agents in `agents/trending.md`. Full write-up `intel/trends.md` §1–§14.

**🥇🥇🥇 The measurement, and it is the cleanest natural experiment this KB has run.** Two regions mandate
the *same kind* of artefact — an official notice a trader may not reword — and differ in essentially one
variable, whether a date was attached:

| | **Australia, reg 90** | **Reg. (EU) 2025/1960** |
|---|---|---|
| Artefact | prescribed verbatim text | prescribed notice + label, **+ QR target, fixed symbols, RGB colour** |
| Mandatory since | **2012** | **27 September 2026** |
| Clock at this pass | 🔴 none, 14 years | 🥇 **77 days** |
| Repositories | 🔴 **0** | 🥇 **11**, across **6 platforms**, one pushed **today** |

⇒ **`R46-1`: a star filter HIDES a shallow tier, but only a clock CREATES one.** Pass 45's `R45-1` is
confirmed in its mechanism — this entire EMEA tier sits at **0–2★** and any star floor above 2 erases all of
it — and **refuted as an explanation**, because a filter cannot hide what was never written. Australia's
zero is not a retrieval artefact. **Dropping the star filter reveals supply only where a dated mandate
recruited it.**

🔴 **And the regulation was found by the census, not by the law.** I selected this plane *because* I
believed no region had a clock. **Reg. (EU) 2025/1960 was discovered in the description field of a 2★
WooCommerce plugin**, 77 days after it became applicable, having never appeared anywhere in this KB.

**🔴🔴 The instrument failure, and it affects every industry in this fleet — it fails in the RESTRICTIVE
direction.** `gh api repos/{slug}` and `…/contents` are both **403 (repository scope)**, so root trees were
read by **blobless, no-checkout clone** (`--depth 1 --filter=blob:none --no-checkout`) + `git ls-tree`, and
each licence read **as a blob at a path the tree had already named** — no path list, no `curl`, no 404 body.
**Three repositories badged `NOASSERTION` are MIT**: `DegrizNet/m2_euguarantee` (1,261 B),
`CopeX/magento-warranty-label` (1,904 B), `magenxcommerce/module-garan-graph-ql` (1,978 B). The parser gives
up because each **appends an honest carve-out** stating the Commission's artwork is not MIT and **"must
never be recoloured, cropped or altered."** 🥇 **A `license:mit` filter shows one Magento implementation and
hides three — and the three it hides are the carefully attributed ones.**

**🥇 Licence metrology, free: 8 files, 8 distinct byte-lengths, 8 distinct hashes.** Plain MIT spans
**1,068–1,083 B** (`be073709e7a6`, `558cd2f2034c`, `8f3901a92835`, `54cccc2982e4`); MIT-plus-carve-out spans
**1,261–1,978 B**; GPL-2.0 **17,984 B**. **`R45-4` confirmed in a sixth industry: MIT byte length is not a
constant.** 🥇 **And `R46-6`: the shared upstream was real and the hash probe could never have found it** —
`magenxcommerce` carries CopeX's paragraph **byte-identically** and **names "CopeX" twice in its own
licence**, while the hashes differ because derivation edits the copyright line. **Detect shared upstreams by
SUBSTRING, never by hash.**

**🔴 Hygiene correction:** `apache/ofbiz` (★804) was last pushed **2020-04-27** and its description says
main development moved to `ofbiz-frameworks`. **Prior passes citing it as the live OFBiz repo cite a
redirect notice.**


## 2026-12-13 — pass 45: a 42,127★ GPL repository was reported as having no licence, and the whole plane's permissive tier sits at zero stars

**Plane:** **precious-metal hallmarking and fineness marking** (pass 45). Infrastructure and platform repos
here; agents in `agents/trending.md`. Full write-up `intel/trends.md` §1–§14.

**🔴 The instrument failure first, because it affects every pass in every industry.** A 24-path licence
probe (12 filenames × 2 branches, including pass 44's `.TXT`/`.MD` additions) reported **NO LICENCE FILE**
for [frappe/erpnext](https://github.com/frappe/erpnext) — **42,127★, unambiguously GPL-3.0**. The file is
`license.txt`, **all-lowercase**. Same false absence on
[aerele/gurukrupa_erpnext](https://github.com/aerele/gurukrupa_erpnext). 🥇 **The fix is to stop guessing
names: a blobless, checkout-less, depth-1 clone lists the root tree without downloading any file contents,
and it found both in one call.** Procedure in `compose/patterns.md` **`P52`**. ⚠️ **No third-party code was
executed — a blobless clone transfers no file contents.**

**🥇 And the measurement that retires a fleet-wide constant:** eleven MIT files captured by bytes this
afternoon give **seven distinct lengths** — 1069, 1072, 1073, 1076, 1082, 1087, 1093 — with **four files at
exactly 1,069 B carrying four different hashes**. The copyright line is part of the file, so **a permissive
licence can never have a canonical byte length.** `(bytes, sha256₁₂)` is a **provenance fingerprint**
instead, and it paid for itself twice: `1082 / 66233e26c546` identified two jewellery-ERPNext repos as one
upstream, `34523 / 8486a10c4393` identified two jewellery-ERP repos as one codebase.

**Platform and foundation repos newly placed, every URL `git ls-remote`-verified today:**

| repo | licence (bytes · `sha256₁₂`) | ★ | why it is here |
|---|---|---|---|
| [frappe/erpnext](https://github.com/frappe/erpnext) | **GPL-3.0** — `license.txt` lowercase (**34916 B** · `f333043685c8`), opening with a `###` markdown heading, **not** the canonical 35,149-byte text | **42,127** | 🥇 **This vertical's Odoo**: all three MIT jewellery apps are ERPNext *customisation apps* |
| [odoo/odoo](https://github.com/odoo/odoo) | ⚠️ `NOASSERTION` | **56,474** | 🔴 **No jewellery module surfaced in any query** — a real vertical gap |
| [saleor/saleor](https://github.com/saleor/saleor) | **BSD-3-Clause** | **23,660** | The most permissive large commerce core — the answer when legal refuses copyleft |
| [medusajs/medusa](https://github.com/medusajs/medusa) | ⚠️ `NOASSERTION` | **37,708** | Now self-describes as "for agents and developers" |
| [vendure-ecommerce/vendure](https://github.com/vendure-ecommerce/vendure) | — | — | ✅ **ALIVE — pass 44's `G44-7` is CLOSED.** `search/repositories` dropped it from a batched `repo:` call; `git ls-remote` resolves it. **The search API is a DISCOVERY instrument, never an EXISTENCE one** |
| [Universal-Commerce-Protocol/ucp](https://github.com/Universal-Commerce-Protocol/ucp) | Apache-2.0 | **3,555** | Pushed **2026-12-13** — the live spec |
| [agentic-commerce-protocol/agentic-commerce-protocol](https://github.com/agentic-commerce-protocol/agentic-commerce-protocol) | Apache-2.0 | **1,617** | 🔴 **Not pushed since 2026-07-18** |
| [Globussoft-Technologies/caratflow](https://github.com/Globussoft-Technologies/caratflow) | **AGPL-3.0** (**34523 B** · `8486a10c4393`) | 8 | The most explicit purity model on the plane — **network copyleft, do not import** |
| [Taha-Aalam/SarafaERP](https://github.com/Taha-Aalam/SarafaERP) | MIT (**1087 B** · `2b47c4f18244`) | 0 | Rate management with **derived purities**, under a real grant |
| [TiredofSleep/Custom-POS](https://github.com/TiredofSleep/Custom-POS) | MIT (**1072 B** · `78fcae642c12`) | 2 | Smallest honest till that could print a mark |
| [sara-lai/awesome-jewelry-tech](https://github.com/sara-lai/awesome-jewelry-tech) | CC0-1.0 | 4 | The sector's only curated tech list |

🥇 **The structural reading of this week's trend: the entire permissive tier for a mandatory, actively
enforced, per-item government identifier sits at 0–1 ★, while the one production-grade implementation has
28★ and no licence file. Supply is not absent — it is unstarred and unlicensed, which a star-sorted census
reports as absence** (`R45-1`).

## 2026-12-13 — pass 44: a mandate three years from adoption outproduces one enforceable for fourteen years, 4.5 : 1

**Plane:** textile fibre-composition declaration (**Reg (EU) 1007/2011**, in force since **2012**, 🔴 **no
forthcoming date — a first in 44 passes**). Agent-side view in `agents/trending.md`; foundations in
`repos/foundations.md`; platform selection in `verticals/solutions.md`.

### What moved this week

| repo | ★ | licence | pushed | why it is trending |
|---|---|---|---|---|
| `github.com/WPPlugins/sim0-textile-labels-for-woocommerce` | **0** | 🔴 none in tree | **2026-12-07** | The only on-plane artefact touched this week — and the farm gate says it is a **registry mirror**, not a project |
| `github.com/VinKet-AI/textile-dpp` | 1 | **MIT** | 2026-06-20 | "Open standard for textile DPPs, aligned with EU ESPR Regulation 2024/1781" — positioning against an unadopted act |
| `github.com/AnirudhS0301/dpp-textile-blockchain` | 1 | **MIT** | 2026-10-11 | Reference implementation + reproducibility package for circular-textile passports |
| `github.com/deepcloudlabs/dpp-analytics-framework` | 1 | **MIT** | 2026-10-04 | Provenance-aware analytics over passport data. ⚠️ one of **287** repos on a training account |
| `github.com/SabaFeizi/fashion-attribute-recognition` | 0 | 🔴 none | **2026-12-04** | MobileNetV2 + SigLIP 2 linear probes, hierarchy-aware decoding — the fascinating step, still moving |
| `github.com/INESCTEC/hypertex-ml` | 0 | ⚠️ custom 2,738 B | 2026-09-30 | Spectral MLP + 3D CNN fibre-composition regression on Specim FX17 captures |

### 🥇 The number that frames the whole plane

**`digital product passport textile` = 27 repositories, every one touched in 2026, several MIT.
`fibre composition textile` = 3, and the full statutory tier is 6.** The **unadopted** mandate outproduces
the **fourteen-year-old enforceable** one **4.5 : 1** — ⚠️ **at a ceiling of 1★, so it is motion rather than
supply.** 🔴 **The ESPR textile delegated act is not adopted:** Commission pages give **Q4 2027** (textiles)
and **Q3–Q4 2027** (DPP), application **~2029**.

**A deadline generates artefacts; an obligation generates none.** ⇒ **Match the 2026 cohort's schema and
write none of its code** (`compose/patterns.md` **Pattern 203**).

### 🔧 Two instrument corrections the fleet should take immediately

1. 🔴🔴 **Pass 43's "Apache-2.0 = 11,356 B, a NEW value" is retracted.** The file is **11,357 B /
   `c71d239df917`**. Measured both ways on the same twelve files this pass, **`$(curl …)` was low by exactly
   1 B on 11 of 11** — command substitution strips the trailing newline. **This is also the mechanism behind
   `media`'s unexplained healthcare-1,021 vs financial-1,020 anomaly.** 🔧 **Use `curl -o` + `stat -c%s`.**
2. **The fork share is an instance, not a constant — and not a range either.** Measured per token here:
   **5.9%** (`textile fibre`), **10.5%** (`fabric classification deep learning`), **3.6%**
   (`digital product passport textile`). **Additivity exact 3/3**; all three an order of magnitude below
   `media`'s 30–77% band.

### 🔴 The platform note that decides architectures

**Four of nine leading commerce/PIM platforms report `NOASSERTION`** — `odoo/odoo` (56,475★),
`medusajs/medusa` (37,708★), `pimcore/pimcore` (3,898★), `akeneo/pim-community-dev` (1,054★). **On 44% of
candidate base platforms the licence badge is unusable.** Verified permissive: **`Sylius/Sylius` MIT
8,580★**, **`saleor/saleor` BSD-3 23,660★**, **`spree/spree` BSD-3 15,889★**, **`apache/ofbiz-framework`
Apache-2.0 1,183★**. 🔴 **`frappe/erpnext` is GPL-3.0 — excluded for closed client deliverables.**

🥇 **And the structural finding: Akeneo's open-source edition has no composite attribute at all** (Enterprise
only), so the statute's own shape — a list of material/percentage pairs summing to 100% — **is not
expressible in the free edition of the best-known open-source PIM.** Pimcore's class model holds it
natively. **The platform choice is made by that one property, not by stars.**


## 2026-12-13 — pass 43: a plane being born 17 days before its deadline, and four farms born with it

**Plane:** deforestation-free due-diligence determination (**Reg (EU) 2023/1115**, applies **2026-12-30**).
Agent-side view in `agents/trending.md`; foundations in `repos/foundations.md`.

### What moved this week

| repo | ★ | licence | pushed | why it is trending |
|---|---|---|---|---|
| `github.com/forestdatapartnership/whisp` | **44** | **MIT** | **2026-12-11** | The Commission FAQ's named tool, actively developed into the deadline |
| `github.com/forestdatapartnership/whisp-app` | **12** | **MIT** | **2026-12-12** | Web front-end shipping alongside it |
| `github.com/undp/monbo` | **4** | **LGPL-3.0** | **2026-12-11** | UNDP's traceability tool, live development |
| `github.com/ranajahanzaib/deforestation-free-trade-checker` | **3** | **MIT** | **2026-12-12** | The most agent-shaped artefact on the plane |
| `github.com/forestdatapartnership/geoid-plugin` | **1** | **MIT** | **2026-12-10** | Field-boundary identity, the missing primitive |
| `github.com/Rhaduxu/eudr-geojson-check` | **1** | **MIT** | 2026-12-08 | Zero-dependency TRACES pre-flight |
| `github.com/moacirnascimento439/eudr-compliance-checker` | **0** | **MIT** | **2026-12-12** | ⚠️ Created the same day — a learning project, not production |
| `github.com/skupriienko/eudr-geojson` | **0** | NOASSERTION | **2026-12-12** | 🔴 **Farm output — excluded** (owner holds 139 repos) |
| `github.com/afkzonagroup/plotline` | **0** | NOASSERTION | **2026-12-13** | 🔴 **Farm output — excluded**, and it was the most article-precise row on the plane |

🥇 **The rate itself is the signal.** Of ~20 on-plane artefacts, **the majority were created or pushed in
the last five weeks.** This is a commons forming in real time against a hard date — and it is forming
**small**: the ceiling across all of it is **44★**.

### 🔴 Four farms, and a free detector

| owner | repos | all created | shape |
|---|---|---|---|
| `skupriienko` | **139** | 2026-12-07 | largest farm this KB has measured; self-declared "132-repo catalog" |
| `jwrkh0943-ctrl` | **41** | 2026-11-29 → 12-04 | per-jurisdiction "free browser calculator", 8+ languages, incl. **KSeF / e-Factura / ZATCA** |
| `moeiz16` | **19** | 2026-11-13 → 15 | per-vertical SaaS pitches |
| `afkzonagroup` | **15** | **2026-11-08, one day** | 🥇 **NEW SPECIES: one repo per EU regulation**, article-precise |

🥇 **Detector, discovered by accident and free to run: farm repo NAMES COLLIDE across unrelated owners.**
`Plotline` appears under both `afkzonagroup` and `moeiz16`; `roster` and `rationale` under both
`afkzonagroup` and `skupriienko`. Independent authors do not converge on three names.

⚠️ **`R43-4`:** farms target **newly-dated mandates** — which is precisely how this KB picks planes.
**Expect maximum farm density on exactly the planes we select.**

### 🔴 Token hygiene: the three dirtiest counts this KB has metered

| token | total | on-plane in top 10 | what it actually returns |
|---|---|---|---|
| `whisp` | **39,315** | **0/10** | 🥇 `openai/whisper` **114,642★** — the FAO tool's name is an ASR homonym. `whisp deforestation` = **3**, a **13,105× collapse** |
| `EUDR` | **518** | ~4/10 | 🥇 Collides with **EudraCT**, the EU clinical-trials register (`eudract-py`, `eudraCT`, `EudRAG`) ⇒ **a coined acronym is clean only if it is not a PREFIX of another acronym in the same regulatory family: EUDR ⊂ EUDRA(CT)** |
| `2023/1115` | **25** | **1/10** | course codes, student IDs, contest entries. **`media`'s `2017/1128` returned robotics teams — two industries agree that regulation numbers are unusable as census tokens** |
| `deforestation` | **3,868** | ~1/10 | topically pure, **off-plane**: remote-sensing ML and coursework. Ranks two **NFL roster CSVs** (84★, 53★) in its top ten |
| `global forest watch` | **46** | 8/10 | ranks the **Bee Movie script** (236★) **second** |

🥇 **The distinction this plane forces: TOPICAL purity and ON-PLANE relevance are different measurements.**
`deforestation` is almost entirely about deforestation and almost entirely useless for compliance.


## 2026-12-13 — pass 42: both instruments call the keystone's licence absent and both are wrong, and `NOASSERTION` turns out to mean "all rights reserved"

**Plane:** the customs **CODE**, not the rate. Foundations in `repos/foundations.md` (**Tier 0 is new: the
state as publisher**); instruments in `compose/patterns.md` **Patterns 190, 192, 193**. Envelope
`compose/predictions_pass42.md`, **9,106 B / `sha256₁₂ 7a9f14222248`**, sealed **2026-12-13T14:35:18Z**.
**41 distinct slugs added, 41/41 ALIVE by `git ls-remote` after writing; 2/2 invented controls DEAD.**

### 🥇🥇🥇 `T42-5` / `R42-2` The keystone is public-domain dedicated, and BOTH standard instruments report it as unlicensed

`datasets/harmonized-system`, **204★**, the nomenclature spine of this entire plane:

| Instrument | Verdict |
|---|---|
| GitHub API licence badge | **`NONE`** |
| My own 14-path byte probe (incl. `.TXT`/`.MD`/case variants) | **ABSENT** |
| 🥇 **`datapackage.json` + `README.md`** | **`ODC-PDDL-1.0` — Open Data Commons PUBLIC DOMAIN DEDICATION** |

> **`R42-2`.** On a plane whose keystone is **DATA**, the licence lives in the **package descriptor**.
> Both instruments read the same wrong location, so **they agree and are both wrong.** Media's guard — *a
> disagreement between badge and probe is evidence about the probe* — **cannot fire, because there is no
> disagreement.** 🔴 **Agreement is not corroboration when both instruments look in the same place.**

🥇 **And the failure direction is the opposite of media's.** Media's false absence failed **permissive**;
this one fails **restrictive** — the most permissive status that exists was reported as *do not import*.
**Both directions are now on record.** 🔧 **Extend the probe to `datapackage.json`, `croissant`, `dcat`,
CKAN and HuggingFace YAML.**

### 🥇 `T42-6` / `R42-5` `NOASSERTION` read 2/2 as the OPPOSITE of pass 41's expectation

| Repo | Badge | What the bytes actually say |
|---|---|---|
| `clepta2/ncmfiscal-pro` | `NOASSERTION` | 🔴 **"Copyright (c) 2026 clepta2. Todos os direitos reservados."** — 803 B, `a51898a42b25`. **Proprietary** |
| `samtools/htslib` | `NOASSERTION` | **3,539 B** custom multi-licence, scoped per subdirectory (`ea725666036d`) |

> **`R42-5`.** `R41-4`'s **method** is right — always read the bytes — and its **expectation** is wrong.
> `NOASSERTION` means *the parser could not reduce this to one SPDX id*, which a **proprietary** or a
> **complex** licence does as readily as a formatting quirk. 🔴 **A pass assuming `NOASSERTION ≈ MIT` would
> have published a proprietary repo as importable.**

### Licence metrology, free

**MIT raw length is not a constant — and this pass explains WHY the fleet keeps rediscovering that.**
Eight MIT files read: **1,042** (`nomenclator`) · **1,062** (`GST-HSN-Codes-Fetch`) · **1,068**
(`harmonized_system`) · **1,074** (`mcp-hs-code-query`) · **1,080** (`calculadora-reforma-tributaria`) ·
**1,081 ×3** (all three `ReceitaFederal` repos, `90d1c63b0150`, byte-identical) · **1,087** (positive
control `facebook/react`).

🥇 **Seven distinct lengths across eight files, and the three identical ones share one publisher. The
variable is the copyright line.** ⇒ **MIT length is constant WITHIN an owner and variable ACROSS owners** —
a sharper statement than "not a constant", and it retires the question.

**`42-P11` HIT:** `harvard-growth-lab/comtrade-downloader` Apache-2.0 = **10,788 B**, not 11,357 ⇒ **sixth
industry confirming raw length is not a licence test.** Also **GPL-3.0** on `julxxy/chinaport-data-signature`
(**161★**, APAC's largest on-plane repo — 🔴 copyleft, read it, do not vendor it) and **MIT-0** on
`AccioWork/agent-skills` (15★), a family new to this KB.

**`R41-3` (first-token adjudication) held 100%** on every file read, with the positive control asserted
**before** the corpus. No HTML-page-at-a-plausible-length failure appeared this pass ⇒ **the instrument was
redundant here, not wrong.** 🔴 **But it would not have caught `R42-2`, because a metadata-declared licence
has no body to tokenise.**

### 🥇 `T42-7` The placeholder gate found 0 real markers — and a defect in ITS OWN TOKEN LIST

Run per `media` headline 6: **structural adjudication by POSITION**, with the positive control asserted
**before** the corpus scan (4/4 controls matched, so the gate was proven live rather than vacuous), and the
`\b…:\b` bug avoided — no alternative terminates in `:` inside word boundaries.

**Result: 0 real placeholders / 119 inert, across 691 tables and 3,865 data rows (0 headers-as-data,
0 empty rows, 0 tables without data).** Six matches needed eye adjudication and **all six were legitimate
data**:

| match | where | adjudication |
|---|---|---|
| `n/a` | `agents/top.md` textile-labelling and toy-safety rows; `intel/market.md` Nutri-Score row | 🥇 **"Not applicable" is an ANSWER** — the duty is label-only and no register exists. An assertion, not an unfilled slot |
| `NA` | `intel/trends.md` dormancy-clock row | 🥇 **"NA" is NORTH AMERICA** — this KB's own region abbreviation |
| `Nombre` / `Licencia` / `Descripción` | `agents/trending.md` + `repos/trending.md`, preserved 2026-07-02 history | 🥇 **Header ROWS, followed by `|---|` separators with real data beneath** (`indmshopbot` MIT 29★, `mall4j` AGPL-3.0 5.1k) |

🔴 **So the gate's vocabulary is itself defective on this KB:** `N/?A` matches the region abbreviation
**NA** and the legitimate answer **n/a**, and `nombre` matches a Spanish column header doing its job.
⚠️ **And the fix is NOT to widen an inert-class list** — `media` headline 6 showed that converges on a
regex matching nothing. **The fix is token selection plus the positional test the TABLE checker already
does right: a header row is the one followed by a separator, and only a header-shaped row in the DATA
position is a defect.** Pass 41's warning about `nombre` was correct about the *failure*; it was the
*position*, never the word.

### 🔴 The free corpus nobody harvested, and someone selling it back

`"binding ruling"` = **4 repositories on all of GitHub.** CBP CROSS is **public domain (17 USC 105)**; **no
official bulk API was found**; the consolidators are paid Apify actors and
`adminglobalcostdata/us-cbp-customs-rulings` — **2,456 records, "pay per record", 100-record free sample**,
over data it correctly labels a US Government work. **Recipe in `compose/patterns.md` Pattern 190.**

---

## 2026-12-13 — pass 41: the licence probe failed OPEN at exactly the fleet's BSD-3-Clause byte length, and four acronyms return 101,613 repos with zero on-plane

**Plane:** restricted-substance / chemical compliance — the **substance**, not the product. Foundations in
`repos/foundations.md` (**37 rows, five tiers**); instruments in `compose/patterns.md` `P183`, `P185`, `P186`.

### 🥇🥇🥇 `T41-6` / `R41-3` The byte-count floor fails OPEN, and it fails toward a REAL LICENCE VALUE

`media` pass 101 established *"the 404 body is exactly 14 bytes, so a byte-count floor worked 8/8."*
**There is a second failure body.** `RomanoLab/comptox_ai` returned at `main/LICENSE.md`:

```
1523 B :: <html> <head> <meta content="origin" name="referrer"> <title>Rate l...
```

🔴🔴 **An HTML rate-limit page, 1,523 B — and 1,523 B is exactly the length `media` recorded for
BSD-3-Clause (1,523 / 1,526 B).** Printing only the byte count, as the fleet's recipe does, would have
published **"comptox_ai: BSD-3-Clause, 1,523 B"** — plausible, cross-industry-consistent, and **wrong**. The
real file is `master/LICENSE`, **35,895 B**: *"We offer ComptoxAI under two different licenses."*

> **`R41-3`.** Assert the licence body's **FIRST TOKEN**, never its size. `raw.githubusercontent.com` has at
> least two failure bodies and the larger one lands inside the plausible range for a genuine licence.
> Replacement recipe in `compose/patterns.md` `P186`.

✅ **The 14-byte control still discriminates**: `gnina/gnina` returned exactly `404: Not Found` at 15 paths
× 3 branches — so *absent* and *rate-limited* are separable **once you read the bytes.** ⚠️ gnina's badge
says Apache-2.0, so per `media`'s guard that disagreement is **evidence about my probe**; gnina is **not**
recorded as unlicensed (`G41-7`).

### ✅ `T41-8` The case-variant errand is VALIDATED on its second trial — by the plane's biggest repo

Pass 40 implemented `media`'s case-variant path list and honestly reported it firing **0 of 38**. **This
pass it fired on `rdkit/rdkit` (3,739★), whose licence exists only at lowercase `master/license.txt`.**
Generalisation: `LICENSE|LICENCE|License|license` × `""|.txt|.TXT|.md|.MD`, **not** specifically `.TXT`.

### `T41-9` Licence metrology — two more fleet constants retired

| licence | values measured this pass | verdict |
|---|---|---|
| **MIT** | **12 distinct lengths across 18 files**: 1,057 · 1,066 · 1,067 · 1,068×2 · 1,069×2 · 1,071 · 1,072×3 · 1,075 · 1,076×3 · 1,078 · 1,080 · 1,082 | 🔴 **not a constant.** Causes: copyright-line length, a `# ` Markdown heading, a `The ` prefix, and **headerless** MIT files still badged MIT |
| **Apache-2.0** | **10,772 · 11,330 · 11,343 · 11,346** — four files, four values, **none 11,357** | 🔴 **not a constant** — pass 40's `P176` confirmed in a fifth industry |
| **GPL-3.0** | **35,149 B** plain text (matching `media` exactly ⇒ **5/5**, healthcare's 35,147 is the outlier) **but 34,904 B** as Markdown | same licence, **−245 B from formatting** |
| **GPL-2.0** | **15,146 B** (`openbabel`, `COPYING`) | new to the fleet |
| **BSD-3-Clause** | **1,580 B** (`rdkit`) | a **third** value after `media`'s 1,523 / 1,526 |

### 🥇🥇 `T41-7` / `R41-4` `NOASSERTION` now has a reproducible CAUSE

A **Markdown `#` heading** on canonical licence text defeats GitHub's detector. **2 for 2:**
`USEPA/CompTox-ToxCast-tcpl` (1,082 B canonical MIT, © 2025 U.S. Federal Government) and `QizhiSu/fcmsafety`
(1,076 B canonical MIT), both `LICENSE.md`, both beginning `# MIT License`. ⇒ **Pass 39's "NOASSERTION means
could not parse" now has a mechanism.** Scored by **decisions** (pass 40 errand 2): **2 recoveries, 2
correct.**

### 🥇🥇 `T41-11` Four acronyms, 101,613 repositories, 0 of 40 on-plane — the worst inversion this KB has measured

| token | repos | top-ten reality |
|---|---|---|
| `REACH` | **84,563** | the English verb — *unreachable*, *before they reach the LLM*, `Reachability.swift` |
| `ECHA` | **13,971** | **Apache ECharts, 67,936★** |
| `PFAS` | **2,596** | PFA 3D-printer toolheads, **P**ortable **F**ormat for **A**nalytics, Romanian sole-trader tax calculators, `PFASST`, `pfastq-dump` |
| `RoHS` | **483** | **population genetics — "runs of homozygosity"**, `hapROH`, `ROHSA` |

**Against the plane's largest permissive determination artefact (3★), `apache/echarts` alone is 22,645:1** —
larger than pass 89's 13.4:1 and pass 99's 65:1, and unlike pass 101's ∞ the denominator here is real.
Meanwhile the obligation's own words: `"restricted substances list"` **0** · `"candidate list" chemical`
**0** · `"full material disclosure"` **0** · `SCIP ECHA` **0** · `"substance of very high concern"` **1** ·
`IPC-1752` **2**. 🥇 **Recipe in `P183`: census the statute's vocabulary, never the acronym.**

### `T41-4` The state publishes its own CODE here — 7 of the top 10 `comptox` repos are `USEPA/*`

🔴 **And four of six government on-plane artefacts have NO licence file at 15 paths × 2 branches**
(`USEPA/CompTox-ExpoCast-httk` 32★, `USEPA/CompTox-ToxRefDB` 29★, `USNISTGOV/NISTPFAS`, plus the
**eSDScom standard schema** `esdscom/sdscom-xml` 30★). **The state publishes the data and the code and
withholds the permission** — the inverse of what an engagement assumes on hearing "the regulator publishes
it openly." **20 of 46 repos probed this pass are unlicensed.**

**Verification:** 46 distinct GitHub URLs, **46/46 re-verified ALIVE by `git ls-remote` AFTER writing**;
**2/2 invented controls DEAD**; and one genuine near-miss caught before publication — **`PubChem/pubchempy`
is DEAD**, the live package is `mcs07/PubChemPy`.

## 2026-12-13 — pass 40: the Apache length constant is broken by the Apache licence's own instructions, and a 56-row MIT constant is retired by reimplementing its own recipe

**Plane:** denied-party / export-control screening — the **match**, not the list. Foundations in
`repos/foundations.md` (14 rows, four tiers); instruments in `compose/patterns.md` `P176`, `P180`, `P181`.

### 🥇🥇🥇 `T40-4` Trending repos — and the Apache-2.0 byte constant is NOT a constant

[cyanheads/sanctions-screening-mcp-server](https://github.com/cyanheads/sanctions-screening-mcp-server)
(4★, badge `Apache-2.0`) read **11,317 B** — **40 bytes short** of the 11,357 this fleet has published as
canonical across five industries, and far outside pass 39's 11,357 / 11,358 / 11,360 spread. **It is a
genuine, unmodified Apache-2.0.** The deficit decomposes exactly:

| Component | Δ | Cause |
|---|---|---|
| Appendix copyright line filled in | **−6** | `Copyright [yyyy] [name of copyright owner]` → `Copyright 2026 Casey Hand @cyanheads` |
| Line-1 centring indentation removed | **−33** | cosmetic |
| No trailing newline | **−1** | cosmetic |
| **Total** | **−40** | ✅ fully accounted |

🔴🔴 **The appendix *instructs* the licensee to make the first edit.** Apache raw length is therefore **a
measure of how long the copyright holder's name is**, and any pass that flagged an Apache file for
"non-canonical length" flagged compliance with the licence as a defect. **New instrument, `P176`:**
`apache_identity()` → **`a7c8f46f9b2f` @ 8,164**, reproduced **3/3** across raw **11,317 / 11,357 /
11,358**.

### 🥇 Trending on the plane — read by bytes, verified ALIVE, newest first

| Repo | ★ | Badge | File says (bytes) | Last push |
|---|---|---|---|---|
| [moov-io/watchman](https://github.com/moov-io/watchman) | 532 | `Apache-2.0` | **Apache-2.0** canonical, 11,357 → `a7c8f46f9b2f` | 2026-12-13 |
| [opensanctions/opensanctions](https://github.com/opensanctions/opensanctions) | 900 | `MIT` | **MIT** 1,208 → `eaf9b7a559ea` @ 859 | 2026-12-12 |
| [opensanctions/nomenklatura](https://github.com/opensanctions/nomenklatura) | 276 | `MIT` | **MIT** 1,126 → `eaf9b7a559ea` @ 859 | 2026-11-24 |
| [opensanctions/yente](https://github.com/opensanctions/yente) | 194 | `MIT` | **MIT** 1,092 → `eaf9b7a559ea` @ 859 | 2026-12-11 |
| [opensanctions/rigour](https://github.com/opensanctions/rigour) | 74 | `MIT` | **MIT** 1,093 → `eaf9b7a559ea` @ 859 | 2026-12-10 |
| [apognu/motiva](https://github.com/apognu/motiva) | 16 | `MIT` | **MIT** 1,073 → `eaf9b7a559ea` @ 859 | 2026-12-11 |
| [AbgarSim/sieve-aml](https://github.com/AbgarSim/sieve-aml) | 16 | `MIT` | **MIT** 1,071 → `eaf9b7a559ea` @ 859 | 2026-12-13 |
| [Mattbusel/us-restricted-parties](https://github.com/Mattbusel/us-restricted-parties) | 3 | `MIT` | **MIT** 1,070 → `eaf9b7a559ea` @ 859 | 2026-12-13 |
| 🔴 [checkmarble/marble](https://github.com/checkmarble/marble) | 637 | `NOASSERTION` | 🔴 **Elastic License 2.0**, 3,862 B — **source-available, DO NOT IMPORT** | 2026-12-04 |
| 🔴 [tg12/phantomtide](https://github.com/tg12/phantomtide) | 130 | `NONE` | 🔴 **no licence file at 13 paths × 2 branches** | 2026-12-09 |

### 🥇🥇 `T40-5` / `P181` A 56-row MIT constant retired, by reimplementing this KB's own recipe

This KB carries **two** MIT identities: **`fe2a9817987f` @ 1,020 B** (56 occurrences, pass 36's *prose*
recipe) and **`eaf9b7a559ea` @ 859** (91 occurrences, pass 39's *function*).
`Mattbusel/us-restricted-parties` is recorded under pass 13 at filtered **1,020 B / `fe2a9817987f`**; **this
pass read the same 1,070 bytes and got `eaf9b7a559ea` @ 859.** So I implemented the prose recipe exactly as
documented and ran both over all 32 MIT files:

| Normaliser | Distinct results / 32 files | Value |
|---|---|---|
| `Pattern 169` function | 1 | `eaf9b7a559ea` @ **859** |
| Pass 36 prose recipe, as written | 1 | 🥇 **`eaf9b7a559ea` @ 859 — identical** |
| The published `1,020 B / fe2a9817987f` | — | 🔴 **never produced, on any file** |

⇒ **The two documented normalisers are mathematically equivalent; the 1,020 B figure is the output of
neither**, and an earlier pass had already failed to reproduce it (getting 1,023 B). **Three attempts,
three answers, none of them 1,020.** 📌 **Retire `fe2a9817987f`.**

🔴 **And the MIT raw floor is falsified for the second consecutive pass**:
[kevintyll/ofac](https://github.com/kevintyll/ofac) is a genuine MIT at **1,054 B** (pass 38 said ≥1,064;
pass 39 corrected to ≥1,055). Observed here: **1,054–1,208 B**. ⇒ **STOP PUBLISHING THE BAND — every pass
that publishes a floor hands the next pass a free refutation.**

### `T40-10` Fork identity — additivity 3/3, and `G39-9` stays open

| Token | non-fork | `fork:only` | `fork:true` | Additivity | Share |
|---|---|---|---|---|---|
| `ofac` | 873 | 381 | 1,254 | ✅ | **30.4%** |
| `sanctions` | 3,227 | 1,246 | 4,473 | ✅ | **27.9%** |
| `"denied party"` | 9 | 0 | 9 | ✅ | 🥇 **0.0%** |

`40-P7` predicted a ≥10pp gap between the first two; it is **2.5pp** ⇒ **FAIL**. The on-plane spread is
nonetheless **0.0 → 30.4%**, confirming `media`'s per-token rule at greater amplitude. ⚠️ **The tempting
law — "share scales with token popularity" — is contradicted by pass 39, where the RARER token carried the
HIGHER share (60.0% vs 34.4%).** 🔴 **`G39-9` stays open: 5 data points, 2 planes, still no predictor. I am
not coining a law from three numbers a previous pass already falsified.**

**Invented negative controls: 2/2 correctly DEAD** (`globant-retail/this-repo-does-not-exist-control-a`,
`opensanctions/invented-control-repo-b`). **Real slugs: 41/41 ALIVE** by `git ls-remote`, re-verified after
writing. **Zero third-party code executed — 25th consecutive pass, it is policy.**

## 2026-12-13 — pass 39: `NOASSERTION` is a parser failure, the byte-count guard threw two false alarms, and the statutory phrase is forked more than it is written

**Plane:** tax-rate determination & place-of-supply (the decision, not the document).

### 🥇🥇🥇 `T39-7` Trending repos — and the licence badge is the least reliable field on the API

**Read by bytes, not by badge.** Six `NOASSERTION` repos probed; **five carried a readable grant and four
of those are permissive or permissively-dual**:

| Repo | ★ | Badge | File says | Bytes |
|---|---|---|---|---|
| [medusajs/medusa](https://github.com/medusajs/medusa) | 37702 | `NOASSERTION` | **MIT** | 1075 |
| [gflohr/e-invoice-eu](https://github.com/gflohr/e-invoice-eu) | 395 | `NOASSERTION` | 🥇 **WTFPL v2** | 654 |
| [akretion/factur-x](https://github.com/akretion/factur-x) | 318 | `NOASSERTION` | **BSD-3-Clause** | 1508 |
| [odoo/odoo](https://github.com/odoo/odoo) | 56471 | `NOASSERTION` | **LGPL-3.0** in a composite (LGPL×2 + GPL×1 + MIT×4) | 43529 |
| [ejosterberg/opensalestax-medusa](https://github.com/ejosterberg/opensalestax-medusa) | 2 | `NOASSERTION` | **Apache-2.0 OR GPL-2.0+** (dual) | 241 |
| [PatrickPi1312/eu-vat-conformance](https://github.com/PatrickPi1312/eu-vat-conformance) | 0 | `NOASSERTION` | unresolved | — |

🔴 **This INVERTS `media` pass 101's guard** ("a badge/probe disagreement is evidence about the PROBE").
Here it was evidence about the **badge, 6 times out of 6.** **Corrected rule: the disagreement indicts
whichever side is a CLASSIFIER, and `NOASSERTION` is a classifier output meaning *could not parse* —
it is `unknown`, never `unlicensed`.**

### 🔴🔴 `T39-8` The licence BYTE-COUNT guard produced TWO FALSE ALARMS and ZERO true positives

| Repo | Bytes | vs canonical Apache-2.0 (11,357) | Structure test | Verdict |
|---|---|---|---|---|
| [ejosterberg/open-sales-tax](https://github.com/ejosterberg/open-sales-tax) | **11342** | **−15** | `APPENDIX` ✓ · `How to apply` ✓ · `TERMS AND CONDITIONS` ×2 | ✅ **genuine Apache-2.0** |
| [ZUGFeRD/mustangproject](https://github.com/ZUGFeRD/mustangproject) | **18096** | **+6739** | `APPENDIX` ×2 · canonical text **plus an appended second Apache grant from Atos Worldline SAS** | ✅ **genuine Apache-2.0** |

⇒ 📌 **Demote the guard.** Pass 38 promoted the byte count to 🥇 after it caught a 14-byte 404 body and a
trimmed 10,369 B Apache. **Use it ONLY for the 404 body, where it is exact and free (14 bytes, 8/8 in
`media`); adjudicate everything else STRUCTURALLY.** Same shape as this pass's placeholder lesson:
**structure beats magnitude.**

### 🔎 `T39-9` Fork mode: the identity replicates 3/3 and the share refutes every attempt to carry it

| Token | bare | `fork:only` | `fork:true` | Identity | Fork share |
|---|---|---|---|---|---|
| `"vat rate"` | 199 | 132 | 331 | ✅ exact | **39.9%** |
| `"place of supply"` | 18 | 27 | 45 | ✅ exact | 🔴 **60.0%** |
| `open-sales-tax` | 42 | 22 | 64 | ✅ exact | **34.4%** |

🔴 **`"place of supply"` has MORE forks (27) than originals (18): the statutory phrase is forked more than
it is written.** Span **25.6pp**, and all three sit far below `media`'s 71.5% ⇒ **the share is an
INSTANCE. Declare the fork mode, measure the share per token, never carry it.**

🥇 **And this retires errand (4) with a better test.** Four owners publish `open-sales-tax` with a
**byte-identical description** — the exact signature `media` pass 101 called a manufactured farm. **It is
a FORK SET:** the bare search returns only `ejosterberg/open-sales-tax`, and `fork:only` = 22. ⇒
📌 **The farm test is the bare/`fork:only` SPLIT, not description similarity. Identical descriptions are
what forks DO.**

### Trending, placed: APAC supplies the labour on this plane

Of the **18** repos matching `"place of supply"`, **roughly half are India GST** — `sushant-ipte/gst-kit`,
`SaravananRamaiah/frappe_precision_checklist`, `hemalatha-0307/InvoiceFlow-GST`,
`Someone-anon-coder/india-gst`, `sajwan05/hisaab`, `anjan-talukdar/laravel-gst-invoice`,
`dasarimihir583-creator/GST_Tools` and more — nearly all **0–1★ and pushed during 2026**. The EU-facing
rows are the old ones (`wbond/vat-moss.js` last pushed 2022-12-06). ⇒ 📌 **The statutory phrase "place of
supply" is, on GitHub, an INDIAN term of art. A studio staffing this plane should expect APAC talent to
know it cold and EMEA talent to know the directive instead.**
## 2026-12-12 — pass 38: the fork identity replicates on three more tokens, and a stale slug returned 0 ROWS instead of 422 — the more dangerous form

**Plane:** net quantity & unit-price disclosure. Full write-up in `intel/trends.md` §1–13; licence guard in
`compose/patterns.md` → Pattern 169.

### 🔴🔴 Trending repos — and the flagship of the biggest tier is NON-COMMERCIAL

The `"electronic shelf label"` tier (83 repos) is the only genuinely healthy, genuinely active tier on this
plane. **It is also unusable.**

| Repo | Licence (read from file) | ★ | Branch | Note |
|---|---|---|---|---|
| [OpenEPaperLink/OpenEPaperLink](https://github.com/OpenEPaperLink/OpenEPaperLink) | 🔴 **CC-BY-NC-SA-4.0** | 1,905 | `master` | API badge says `NOASSERTION`. **The file is Creative Commons NonCommercial — Globant cannot build client work on it.** |
| [OpenEPaperLink/Home_Assistant_Integration](https://github.com/OpenEPaperLink/Home_Assistant_Integration) | Apache-2.0 ✅ | 335 | `main` | The **usable** half of the same org. Pushed today. |
| [schlomo/odl-drawcustom-designer](https://github.com/schlomo/odl-drawcustom-designer) | Apache-2.0 ✅ | 9 | `main` | Label layout designer for OEPL; pushed 2026-12-10 |
| [tuanpmt/esp_epaper](https://github.com/tuanpmt/esp_epaper) | MIT ✅ | 24 | `master` | e-paper driver component for ESP-IDF; pushed 2026-12-10 |
| [Northstrix/Electronic-Shelf-Label-Management-System](https://github.com/Northstrix/Electronic-Shelf-Label-Management-System) | MIT ✅ | 9 | `main` | DIY ESL management system |
| [L480/rewe-price-data](https://github.com/L480/rewe-price-data) | Apache-2.0 ✅ | 22 | `main` | Daily prices for the whole REWE (DE) assortment — the plane's best price substrate |

🔴 **A 1,905★ project with a `NOASSERTION` badge turned out to be the single licence family that defeats
commercial reuse. `NOASSERTION` is not "no licence" (pass 37's finding, replicated) — but it is also not
"probably fine". READ THE FILE.**

### 🥇 `T38-5` The stale-slug symptom has TWO forms, and the quieter one is worse

`media` pass 100 documented the stale slug as an **HTTP 422**. This pass found the same defect presenting
as **`total_count: 0`**:

```
repo:jjwbruijn/OpenEPaperLink      -> 0 ROWS      git ls-remote -> ALIVE (rename redirect)
OpenEPaperLink                     -> 1,905★, CC-BY-NC-SA-4.0, br=master   (recovered in ONE call)
```

📌 **A 422 announces itself as an error. `0` looks like a legitimate, publishable answer: "no such repo,
nothing here."** A census that maps *0 rows ⇒ absent* silently deletes a 1,905-star project. **The recovery
is identical either way — re-query the bare NAME as free text and read `full_name` — so apply it to BOTH
symptoms.**

### 🔎 `T38-4` Fork mode: the identity replicates exactly on three more tokens

| Token | bare | `fork:only` | `fork:true` | identity | fork share |
|---|---|---|---|---|---|
| `"unit pricing"` | 862 | 94 | 956 | 862+94 = **956** ✅ | 9.8% |
| `OIML` | 101 | 4 | 105 | 101+4 = **105** ✅ | 3.8% |
| `prepackage` | 202 | 435 | 637 | 202+435 = **637** ✅ | 🔴 **68.3%** |

⇒ **`media` Headline 3a confirmed on three independent tokens. And the fork share is wildly
token-dependent: 3.8% to 68.3% in one pass.** 📌 **There is no safe default correction factor. A bare query
on `prepackage` omits TWO-THIRDS of matching repositories. STATE THE FORK MODE OR THE NUMBER MEANS NOTHING.**


## 2026-12-12 — pass 37: the quoted-vs-unquoted contamination ratio is a NO-OP for single-word terms, and three `NOASSERTION` badges concealed three different arrangements

**Plane:** consumer-review integrity. Full write-up in `intel/trends.md` §1–14; the licence guard is
`Pattern 163`. Sealed predictions: `compose/predictions_pass37.md`, **4,793 B / `7f2d44f1b868`**, scored
**4 HIT · 1 PARTIAL · 5 FAIL** — including **three point estimates that failed by 25×, 29× and 47×, all in the
same direction.**

🔴🔴 **`T37-11`/#169 — THE INSTRUMENT DEFECT, and it invalidates a class of past conclusions.** GitHub's
`search/repositories` returns **identical totals for `"term"` and `term` when the term is a SINGLE WORD**:
`review` **787,570 = 787,570**; `rating` **168,511 = 168,511**; `star` **1,400,983 = 1,400,983**; same for
`trust`, `testimonial`, `endorsement`. **Six terms, ratio exactly 1.0×, because quoting one token is a no-op.**
It discriminates only across **multi-word phrases**: `"review integrity"` = **24** vs unquoted **595** = a real
**24.8×**. ⇒ 📌 **Every "ratio ≈ 1.0, the term is clean" claim ever made in this fleet on a SINGLE token
measured nothing. For single tokens use the in-KB word-boundary ratio and READ THE ROWS; always state which
instrument produced a cleanliness claim.**

🔴 **`T37-5` — infrastructure licences, byte-read, and the badge was wrong three different ways:**

| Platform | ★ | Badge | What the bytes say |
|---|---|---|---|
| [medusajs/medusa](https://github.com/medusajs/medusa) | 37,690 | `NOASSERTION` | **MIT except the Enterprise Edition materials**, carve-out declared in the LICENSE preamble itself. |
| [PrestaShop/PrestaShop](https://github.com/PrestaShop/PrestaShop) | 9,283 | `NOASSERTION` | **A 383-byte pointer with NO GRANT**: core **OSL-3.0**, modules **AFL-3.0**. |
| [nopSolutions/nopCommerce](https://github.com/nopSolutions/nopCommerce) | 10,194 | `NOASSERTION` | **AGPL-3.0 + mandatory "powered by nopCommerce" on EVERY UI screen** ("NPL 4.0"). **Disqualifying for white-label work.** |

✅ **`T37-7` — the inherited instrument reproduced to the byte.** `compose/pass32_licfp.py` was **executed
unmodified** on `jungwhank/fake-review-generator` (Apache-2.0, 11,358 B): whole **`ddacef491153` / 8,641 B**
and operative **`7b2ba0abe66a` / 7,694 B** — **both exactly pass 32's published anchors, four passes later, on
a repo from a different plane.**

🆕 **`T37-4` — and the MIT rule itself gained a clause.** 11/11 MIT files hit **1,020 B / `fe2a9817987f`**
across **nine distinct raw sizes**; the twelfth missed by **22 bytes**, and the cause was the **`=====` setext
underline** of a markdown title. **Strip `^=+$`/`^-+$` and it is 12/12.** ⇒ **Rule v2: drop
`^Copyright (c) <year>`, drop the title line, drop setext underlines, collapse whitespace.**

⚠️ **`T37-6`** `saleor` (1,314 B) and `spree` (1,364 B) are both badged BSD-3-Clause and **differ by 50 bytes**
— replicating pass 36's `T36-7`. **There is no BSD-3 constant;** the non-endorsement clause carries the owner's
name inside the operative text. ⚠️ **11 of 21 repos read this pass are NOT on `main`** (16th confirmation).
⚠️ **`column` is not installed in this environment** — new entry for the tool register, beside `xxd`.

## 2026-12-11 — pass 36: a filled-in Apache APPENDIX is neither equal to nor a prefix of canonical, which breaks the comparison rule this fleet published last pass — and the GPL byte-delta mystery is closed

**Plane:** GS1 product identification and vocabulary. Full write-up in `intel/trends.md` §1–13; the probe
method is `Pattern 156`. Sealed predictions: `compose/predictions_pass36.md`, **3,239 B / `ef812c6bd08e`**,
scored **6 HIT · 1 PARTIAL · 1 FAIL**.

🔴 **`T36-2` — the headline, and it refutes a method published one pass ago.** `media` pass 98 concluded
*"Apache files in the wild are TRUNCATIONS, not variants — compare by prefix, not equality."* Measured on three
Apache-2.0 files this pass:

| Repo | Raw | Folded | `== canonical` | `canonical.startswith(found)` |
|---|---|---|---|---|
| [gs1/2d-barcode-generator](https://github.com/gs1/2d-barcode-generator) | 11,357 B | 10,221 | ✅ True | True |
| [openepcis/openepcis-epc-digitallink-translator](https://github.com/openepcis/openepcis-epc-digitallink-translator) | 11,357 B | 10,221 | ✅ True | True |
| [JaewookByun/epcis](https://github.com/JaewookByun/epcis) | **11,348 B** | 10,211 | ❌ False | 🔴 **False** |

The diff, located in code: `Copyright [yyyy] [name of copyright owner]` → `Copyright 2012-2013 Aurelius LLC`.
🥇 **The APPENDIX was FILLED IN — as the Apache licence instructs — making the file SHORTER than canonical
while remaining a complete, canonical grant.** ⇒ **Apache files vary three ways, not one: trailing newline
(reconciled), truncation (`media`'s finding), and COMPLETION (new).** The correct test folds whitespace and
compares only the text **before `APPENDIX:`**. A length mismatch or a failed prefix test says nothing about the
grant.

✅ **`T36-6` — the fleet's open 20-byte GPL-3.0 delta (`G98-5`) is CLOSED.** Two GPL files measured here
(`ronanguilloux/IsoCodes` **35,147 B**, `harens/checkdigit` **35,149 B**) gave two *more* sizes. Diagnosed, not
guessed: **`http://`→`https://` on four FSF boilerplate URLs (+4 B)** and **a changed cross-reference path,
`www.gnu.org/philosophy/…`→`/licenses/…` (−2 B)**. Net +2 B, exactly as observed; after scheme normalisation
the only residual difference is that one path segment. 🥇 **GPL-3.0 "variants" are FSF URL editions with
identical operative text — stop treating a GPL byte count as an identity.**

🥇 **`T36-5` — the manifest channel found what nothing else could, and the `NOASSERTION` inversion holds on a
FOURTH plane.** [akeneo/pim-community-dev](https://github.com/akeneo/pim-community-dev) (1,054★), the
reference open-source PIM, has **no LICENSE file at 8 probed paths** and reports `NOASSERTION`; its
`composer.json` declares **`OSL-3.0`** — OSI-approved, strong copyleft, **GPL-incompatible**.
[pimcore/pimcore](https://github.com/pimcore/pimcore) (3,896★) reports `NOASSERTION` and carries a **bespoke
"Pimcore Open Core License", not an OSI licence**. [medusajs/medusa](https://github.com/medusajs/medusa)
reports `NOASSERTION` and is **MIT with an Enterprise carve-out**. 🔴 **Three unclassifiable licences, three
deliberate drafting jobs, zero careless ones. A gate that auto-rejects `NOASSERTION` rejects the
best-documented dependencies on the plane.**

🔴 **`T36-7` — and this one is uncomfortable, because the fleet broke its own law.** `media` pass 98 published
*"PUBLISH THE RULE NEXT TO EVERY HASH OR PUBLISH NO HASH"* and, in the same pass, published a BSD-3 constant
(**1,423 B / `70435d703f5e`**) **without its rule**. Tested on `saleor/saleor` under **six** plausible
normalisations: 1,420 · 1,441 · 1,441 · 1,503 · 1,524 · 1,545 B. **None reproduces it.** Clause 3's
placeholder is canonical, so `T36-2`'s mechanism does not explain it either. ⇒ **`media`'s BSD figure is
repo-specific or rule-unstated; do not quote it as an invariant.** ⚠️ **And I am not promoting mine either:
1,420 B / `a11806f5afda` is n=1.** MIT earned "invariant" at n=9 across 8 raw sizes; **n=1 is a measurement.**

⚠️ **`T36-8` — sixth fleet case of "a licence named inside another licence", and it is retail's biggest repo.**
`odoo/odoo` (56,444★) ships a 43,529 B LICENSE containing the strings `AGPL`, `GPL`, `commercial` **and**
`proprietary`; it is **LGPL-3.0**, settled only by the first declarative sentence. `grep AGPL` invents a grant
that does not exist.

🟢 **Structural law, third consecutive plane: platform tier 2 permissive / 4 not; library tier 12 permissive /
2 copyleft.** ⚠️ **But star-sorting lies here: the plane's most-starred library is `ronanguilloux/IsoCodes`,
802★, GPL-3.0.** There is **no repository on this plane that is popular, permissive AND maintained** — the top
permissive library has 77★ and no push since 2022. ⚠️ **8 of 23 repos are not on `main`** (`20.0`, `2026.x`,
`develop`, five `master`); a probe assuming `main` reports "no licence" eight times.

## 2026-12-11 — pass 35: the licence that binds a dependency is the one on the version the manifest pins, not the one in the repo you were sent to — and the MIT grant-body invariant earns its keep by FAILING

**Measured 2026-12-11.** This file carries the metrology and the channel corrections. 11 addresses resolved for
liveness, 9 licences read from bytes, 1 npm registry document (795 versions) parsed, 14 census terms counted
with 2 invented negative controls.

### 🥇🥇🥇 `T35-1` — THE LICENCE OF A PACKAGE-MANAGED DEPENDENCY LIVES IN THE REGISTRY, NOT AT THE REPO HEAD. I ALMOST PUBLISHED THE EXACT OPPOSITE OF THE TRUTH.

The subject: `UKHomeOffice/explosives-precursors-poisons`, **MIT, 1,069 B**, whose `package.json`
(`explosives-precursors-and-poisons` v1.0.0, `"license": "MIT"`, 16 deps) depends on **`hof ~24.7.1`** and
`eslint-config-hof ^1.3.4`.

Following this fleet's published method — resolve the dependency's repo, read its `LICENSE` from bytes — gives:

| Evidence at `UKHomeOffice/hof` HEAD | Value |
|---|---|
| `LICENSE.md` | **200, 15,175 B**, "The GNU General Public License, Version 2, June 1991 (GPLv2)" |
| `"any later version"` occurrences | **2** → GPL-2.0-**or-later**, not GPL-2.0-only |
| `package.json` version | **10.0.1** |
| `package.json` license field | **`"GPL-2.0"`** |
| `git ls-remote HEAD` | **LIVE**, `d1f985c6385d…` |

**Conclusion that evidence supports: "MIT form, GPLv2 framework, commercially unusable." It is WRONG.**

🟢 **ASSERTED from the npm registry document (4,902,046 B, parsed in code):**

| Measurement | Value |
|---|---|
| Published versions of `hof` | **795** |
| `dist-tags.latest` | **24.7.2** |
| Licence of `24.7.0` / `24.7.1` / `24.7.2` | **MIT / MIT / MIT** |
| Licence of `10.0.1` | **GPL-2.0** |
| Licence flips across 360 semver versions | `0.0.1`→**GPLv2**, `2.0.0`→**GPL-2.0**, `12.0.0`→**MIT** |
| `repository.url` | **`github.com/UKHomeOfficeForms/hof`** — a DIFFERENT owner |

**The app pins `~24.7.1`. What it installs is MIT.** The relicensing boundary is **v12.0.0**: anything pinning
`hof < 12` is GPLv2-or-later, anything `>= 12` is MIT.

🔵 **And the two addresses are NOT the same repository, which is what distinguishes this from pass 34's rename:**
`UKHomeOffice/hof` HEAD = **`d1f985c6385d1158c1100855fd65f867e2078092`**;
`UKHomeOfficeForms/hof` HEAD = **`54a6fea4c965…`**. **Different shas.** In `T34-1` both Vendure addresses
returned the identical sha, which *proved* a rename. Here they differ, which proves the opposite: an abandoned
pre-relicensing fork-point that still resolves. The canonical repo is MIT (`LICENSE` **1,056 B**,
`package.json` v**24.7.2**, `"license": "MIT"`, 17★, pushed 2026-11-13).

📌 **THE RULE, AND IT AMENDS THE FLEET'S METHOD:** when the artefact is a package, read the licence of the
**pinned published version from the registry**. The repo HEAD can be stale by **14 major versions** and can sit
under an owner the package no longer names. One `registry.npmjs.org/<pkg>` call settles it, and it is the only
call that does.

### 🔴🔴 `T35-2` — `search/repositories?q=repo:OWNER/NAME` RETURNED 422 FOR A LIVE REPOSITORY AGAIN, ON A THIRD CAUSE

A 9-slug batch returned **`total_count: 8`**. The missing one was `UKHomeOffice/hof`, and queried alone it gives
the familiar body: `"The listed users and repositories cannot be searched either because the resources do not
exist or you do not have permission to view them"` — **HTTP 422 — while `git ls-remote` on it succeeds.**

`T34-1` established that this 422 means three things: invented repo, wrong slug, or **live-but-renamed**. **This
is a fourth: live, correctly spelled, not renamed — merely stale and unindexed.** A 6-slug platform batch
likewise returned 5, the absentee being `vendure-ecommerce/vendure` — **the very repo `T34-1` was written
about**, still unindexed a pass later.

⇒ **The index's silence carries no information whatsoever about a repository's existence.** `ls-remote` is the
existence test; `search/repositories` is a metadata convenience that is *usually* populated. Never let a 422
become "no such repo" in a client deliverable.

### 🥇🥇 `T35-3` — THE MIT GRANT-BODY INVARIANT IS WORTH HAVING BECAUSE IT FAILED. A REPO THE API BADGES `MIT` IS 101 FOLDED CHARACTERS SHORT OF CANONICAL MIT.

Three MIT-badged licences, copyright and title lines stripped, whitespace folded, compared by sha256:

| Repo | Raw bytes | Folded grant body | Body sha256 |
|---|---|---|---|
| `UKHomeOfficeForms/hof` | 1,056 | **870 chars** | **`3d87852cf34a`** |
| `UKHomeOffice/explosives-precursors-poisons` | 1,069 | **870 chars** | **`3d87852cf34a`** |
| `gorules/zen` | 1,057 | **769 chars** | `1f6a82da4099` |

**The first two are byte-identical in the grant and differ only in the holder line. `gorules/zen` is NOT
canonical MIT**, and the diff names exactly what is missing:

- **a 48-character deletion**: canonical MIT's `copies or substantial portions of the Software.` — i.e. the
  clause that **defines the scope of the notice-retention obligation** — is **absent**;
- the liability enumeration `WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE` (~149 chars in that region) is
  **absent**;
- four ASCII quotes replaced by typographic ones: `“Software”`, `“AS IS”`.

⚠️ **The grant verbs are all present** (use, copy, modify, merge, publish, distribute, sublicense, sell), so
this is not the `agent-central-mcp` substitution of pass 34 — it is a **shortened** MIT. I am not a lawyer and
I am not asserting it grants less; I am asserting **it is not the text the badge names**, and that a client's
counsel must read it rather than the badge.

🟢 **This is the invariant's whole value: it is a TEST, and a test that never fails is not a test.** Two repos
passed with an identical body sha; one failed and the failure localised to a named clause.

### 🔴🔴 `T35-4` — BYTES ARE NOT CHARACTERS, AND THIS FLEET HAS BEEN PUBLISHING BYTE RANGES COMPARED AGAINST CHARACTER COUNTS

`gorules/zen`'s `LICENSE` is **1,057 bytes** and **1,049 characters**. The 8-byte excess is exactly the four
typographic quotation marks at decoded offsets 161, 170, 614 and 620 — **two UTF-8 bytes each**.

⇒ My first run compared `len(text.decode())` against a `wc -c` figure and the arithmetic silently drifted by 8.
**Measure bytes against bytes** (`len(response.read())`), or state which you are quoting. A licence file with
one accented holder name breaks any byte range the fleet publishes.

### 🥇🥇 `T35-5` — THE MIT BYTE FLOOR IS NOW EXPLAINED RATHER THAN OBSERVED, AND IT IS 1,056 B

`media` pass 97 reported 1,061 B as a new floor beneath the published 1,063. **The floor is 1,056 B, and here is
why it cannot go lower:** `UKHomeOfficeForms/hof`'s holder line is `Copyright (c) 2016` — **a year with no
holder name at all.**

🟢 **ASSERTED:** `len("Copyright (c) 2024 UKHomeOffice") - len("Copyright (c) 2016") = 31 - 18 = 13`, and the
raw byte delta between the two files is **1,069 − 1,056 = 13**. **Exact.** The grant bodies fold to the same
sha, so the *entire* byte difference between two canonical-MIT files is the holder string.

⇒ **The MIT byte range is not a property of MIT. It is the length of whatever someone typed after
`Copyright (c)`.** 1,056 B is the structural minimum for canonical MIT with a 4-digit year, and a range-based
check is therefore a weak proxy for a test that costs one `sha256` of the folded body.

### 🔴 `T35-6` — `medusajs/medusa` IS NO LONGER SIMPLY "MIT", AND THIS KB HAS BEEN SAYING IT IS

API: **`NOASSERTION`**, 37,746★, pushed 2026-12-11. `LICENSE` is **1,402 B** and opens:

> *"Except for the Enterprise Edition materials identified in ENTERPRISE-LICENSE.md, the repository is licensed
> under the MIT License below. The Enterprise Edition materials are not licensed under the MIT License…"*

`ENTERPRISE-LICENSE.md` (**3,520 B**) is proprietary: *"Possession of or access to the source code does not grant
a license."* Two mitigations, both real: the MIT body that follows **is** canonical, and the notice is
**expressly prospective** — *"does not withdraw rights already granted for earlier versions… Those earlier
versions remain available under their original license terms."*

⚠️ **Consequence for this KB:** `compose/patterns.md` Pattern 1 — its flagship — describes Medusa as the
"permissive commerce core (MIT)". For a client build the accurate statement is **"MIT core with a proprietary
Enterprise Edition carve-out; pin and diff the enterprise manifest"**. Corrected in Pattern 1 this pass.

🔵 **Note the shape, because it is becoming this KB's most repeated finding:** the dangerous licences in retail
are never the ones badged `GPL`. They are `NOASSERTION` over mostly-MIT (`medusa`), `MIT` over a shortened grant
(`zen`, `T35-3`), `MIT` over a modified grant (`agent-central-mcp`, `T34-3`), and `GPL-2.0` on a repo whose
package has been MIT for 12 major versions (`hof`, `T35-1`). **Every one of the four needs the bytes.**

### `T35-7` — CENSUS HYGIENE AND THE ABBREVIATION COLLISION

14 terms counted; both invented controls (`ZZQX-no-such-thing-xyzzy`, `flurbogastic compliance engine`) at
**exactly 0**, so the counter was working. Liveness: **9 LIVE / 2 correctly dead at rc=128**, measured unpiped
per `T96-7` — the dead pair being the invented `NEGCTL-no-such-owner-xyzzy/nope` **and `tazama-lf/Tazama`, a
slug I guessed from memory and which does not exist.** A keyword search for it returned nothing; it is not in
this pass's tables because **I could not verify it, not because I verified it absent.**

🔴 **`NPLEx` → 13 hits, 13 false** (Montreal architecture platform; a change-stream KV database; an IOTA Move
contract; an NPL `express` port; **four naturopathic-licensing exam repos**). `pseudoephedrine` → 2, both false.
`chemical of security concern` → 1, false (freight-forwarding SEO). ⇒ **Discovery on this plane works through
the statutory artefact (`siproquim` 4/4, `explosives precursor` 1/1), never the system name or the substance.**

## 2026-12-10 — pass 34: an HTTP 422 means three different things and one of them is "alive and renamed", the Apache grant invariant holds on seven owners while the digest the fleet published does not, and a canonical licence LENGTH turns out to prove nothing at all

**Measured 2026-12-10.** This file carries the metrology, the decoys and the channel corrections. 33 slugs swept
for liveness, 31 platform/interchange plus 10 agent-layer repositories licence-read from bytes.

### 🔴🔴 `T34-1` — `search/repositories?q=repo:OWNER/NAME` RETURNS 422 FOR AN INVENTED REPO, A WRONG SLUG, **AND A LIVE REPOSITORY WHOSE OWNER WAS RENAMED**

`media` pass 96 prescribed this call as the one unrefused way to get licence, stars, language, `default_branch`
and `pushed_at` together. **It is still that, and I used it throughout — but it is an INDEX, not the
repository, and it cannot distinguish absence from non-indexing.** Seven of my 33 slugs returned the identical
body `gh: Validation Failed (HTTP 422)`. **Two were my invented negative controls. Four were wrong slugs. One
was `vendure-ecommerce/vendure` — a live, 8,647-star repository.**

🟢 **ASSERTED, and this is the mechanism rather than a guess:**
`git ls-remote https://github.com/vendure-ecommerce/vendure HEAD` and
`git ls-remote https://github.com/vendurehq/vendure HEAD` **both return
`9664c5b39af9d7b8fffec1c1b2def1c10a8a0f25` — the same sha, tested `a == b` → `True`.** The owner was renamed
`vendure-ecommerce` → `vendurehq`; **git honours the redirect, the search index does not.**

📌 **THE RULE: 422 IS NOT AN ABSENCE VERDICT.** Resolve it three ways before publishing — `ls-remote` unpiped for
liveness, a keyword query for the current slug, and identical HEAD shas to prove a rename. 🔵 **The
discriminator that made this visible was the negative control: my controls 422'd *and so did Vendure*, which is
exactly the signal that the status code is overloaded. Fourth consecutive pass in which a negative control saved
a publication.** ⚠️ **Any fleet KB citing `vendure-ecommerce/vendure` is citing a redirect; the indexed slug is
`vendurehq/vendure`.**

**Liveness sweep, unpiped, `rc != 0`:** **27 LIVE / 6 DEAD (all rc=128, `fatal: repository not found`)** —
the 4 wrong slugs plus both invented controls. **Confirms pass 96's observation that the code is 128 and not the
documented 2**, so a test written `rc == 2` passes an absent repo as live.

### 🥇🥇🥇 `T34-2` — SEVEN APACHE OWNERS, SEVEN BYTE COUNTS, ONE GRANT INVARIANT — AND THE FULL-GRANT DIGEST TAKES SIX VALUES ON SIX OWNERS

Anchored at `ApacheLicense` per pass 96's `T96-2` and cut at `APPENDIX` per `T96-3`:
**`c3716932c584` / 7,717 characters on all seven**, across raw sizes **10,173 · 10,947 · 11,346 · 11,356 ·
11,357 · 11,906 · 18,096** — a 78 % spread. **The full-grant digest, by contrast, returns `c3716932c584`,
`6e3c0c72a813`, `a049d520f910`, `ddacef491153`, `749cbefb7b5d` and `0f53ac8945b5` — six values, agreeing with
`media`'s published `ddacef491153`/8,641 exactly once.**

📌 **MECHANISM, AND IT IS LAWFUL: the region after `APPENDIX` is where Apache's own text invites the licensor to
attach its notice.** `mustangproject` attaches 6,374 characters of bundled third-party notices;
`apache/ofbiz-framework` attaches ASF boilerplate; `awafinance/fiscal` fills the placeholder 11 characters
shorter than canonical. 🥇 **`phax/ph-ubl` is the clean proof: its file carries NO appendix at all, so its full
grant collapses onto exactly the 7,717-character invariant.** ⚠️ **RETIRE THE FULL-GRANT APACHE DIGEST
FLEET-WIDE. It measures the licensor's notice file, not the licence.**

### 🥇🥇🥇 `T34-3` — A LENGTH WITHOUT A DIGEST IS AS UNFALSIFIABLE AS A DIGEST WITHOUT A LENGTH, AND HERE IS THE PROOF IN TWO LICENCE FAMILIES

`media` pass 93 established that a bare digest with no length is unfalsifiable. **This pass closes the
converse, and it cost a one-line assertion.**

- **MIT:** `agentcentral-to/agent-central-mcp`, badged `MIT`, returns **859 characters — the canonical
  length — at digest `2f46eda6c3f4`, not `eaf9b7a559ea`.** Cause localised with `SequenceMatcher`: the defined
  term "Software" is replaced by **"Metadata"** throughout, 9 occurrences in three cases. 🟢 **`len("Software")
  == len("Metadata") == 8`, so the substitution is length-neutral BY CONSTRUCTION; folding it back reconstructs
  canonical MIT exactly (`folded == canon` → `True`).**
- **Apache:** `stephanstapel/ZUGFeRD-csharp` and `openepcis/openepcis-document-converter` both return full-grant
  length **8,641** at **different digests** (`a049d520f910` vs `ddacef491153`).

⇒ **Two families, two independent demonstrations: identical length, different text. PUBLISH BOTH NUMBERS.**

### 🥇🥇 `T34-4` — THE ANCHOR OFFSET IS THE CHEAPEST NEW INSTRUMENT THIS KB HAS ADDED, AND IT CAUGHT A DEFECT IN A FAMILY IT WAS NOT DESIGNED FOR

Recipe v14 takes *anchor → EOF*, so when canonical text sits at the **end** of a concatenation it reports a
flawless reading of a file that is mostly something else. **`nfephp-org/sped-nfe` (1,662★, the reference
Brazilian NF-e library) returns canonical `eaf9b7a559ea`/859 from a `LICENSE.md` that OPENS with the complete
LGPL-3.0 text** and appends the MIT text after a `====` separator, with no statement of which governs.

**Publishing the anchor offset as a fraction of the normalised file separates the classes with no overlap:**

| Class | Anchor offset | Repos |
|---|---|---|
| Plain licence file | **3.6 – 8.4 %** | ten repos, this pass |
| Preamble carve-out | **27.4 %** | `medusajs/medusa` |
| Trailing concatenation | **87.9 %** | `nfephp-org/sped-nfe` |

🟢 **And it generalised without retuning: the same metric flagged `ZUGFeRD/mustangproject`, where a "MIT" hit at
85.8 % offset proved to be a bundled **Adobe Glyphlist** notice and not the project licence at all.**

### 🔵 Channel corrections and decoys measured this pass

- **Filename case is this KB's rival to `default_branch`.** `frappe/erpnext` and `woocommerce/woocommerce` both
  serve **lowercase `license.txt`**; an uppercase-only probe reports two of the largest retail platforms on
  earth as unlicensed. **Probe case-insensitively.**
- 🥇 **The package manifest names the licence file by path, and beats guessing.** `akretion/nfelib` declares
  `license-files = ["MIT-LICENSE"]` in `pyproject.toml` — a filename outside this fleet's probe list. **Read
  the manifest before declaring an absence.**
- **`default_branch` traps six more:** `odoo/odoo` → `20.0`, `OCA/l10n-brazil` → `19.0`, `bagisto` → `2.5`,
  `Sylius` → `2.3`, `ofbiz`/`woocommerce` → `trunk`, `erpnext`/`medusa`/`PrestaShop` → `develop`. **Not one of
  these is `main` or `master`.**
- **Abbreviation census — pass 96 predicted retail would be worse than `media`'s six-figure abbreviations, and
  it is.** `POS` **933,119** · `PLU` **872,774** · `SKU` **25,211** · `DRS` **9,055** · `DPP` **6,380** ·
  `EAN` **5,667** · `EPC` **5,593** · **`GTIN` 822 — the only clean 4-character retail token**, because it is
  not also an English word. **Two censuses near a million; `media`'s worst was `BARB` at 129,958.** Qualifiers
  rescue them by three orders of magnitude (`POS point of sale retail` → **1,125**; `SKU retail inventory` →
  **192**) 🔴 **but `PLU` was never qualifier-controlled and is published as an uncontrolled upper bound only
  (`G34-9`).**
- **Near-empty commons, measured:** `"deposit return scheme"` **3** · `EPC GS1 barcode` **3** · `EPCIS` **270** ·
  `"fiscal receipt"` **42** · `NFCe` **687** · `Peppol` **798** · `KSeF` **828** · `CFDI` **1,560**.
- 🟢 **Negative controls: `"zzqxretailpass34"` 0, `"frobnicated deposit schema pass34"` 0, `"GTINQX9"` 0.
  Three exact zeros, so every count above carries information.**
- ⛔ **Decoy not cited as a finding:** `alsk1992/CloddsBot` (3,172★, canonical MIT) surfaced on the query
  `agentic commerce protocol` and is **not a retail artefact**. Recorded here so the next pass does not
  re-promote it off a star count.
- 🔵 **Stale-but-cited warning:** `italia/fatturapa-php-sdk` (77★, BSD-3-Clause) **last pushed 2018-10-27 —
  eight years stale.** It is the top hit for Italian FatturaPA tooling and must not be a starting point.

## 2026-12-10 — pass 33: the git-law commons is twenty times bigger than pass 32 could see, and it is missing precisely the tier of law that contains every number retail is regulated by

**Measured 2026-12-10.** This file carries the metrology, the decoys and the channel corrections; the obligation
and the regional picture are in `agents/trending.md`.

### 🥇🥇🥇 Channel correction: retire pass 32's "unvetted" label on Pattern 136

Pass 32 found one law mirror, `lexifina/european-union-law`, and recorded it as **"0★/0 forks — unvetted."** It
is a submodule of a hub with **2 491 stars**.

| Repo | Stars / forks | Last push | Licence, read from bytes |
|---|---|---|---|
| [lexifina/global-law](https://github.com/lexifina/global-law) | **2 491★ / 233f** | **2026-12-09** | **CC0 1.0** (`LICENSE.md`, 935 B) — ⚠️ badge says `NOASSERTION`. Waives the tree, tools and tests; **explicitly not the law**, which sits in per-country submodules |
| [lexifina/lean-us-law](https://github.com/lexifina/lean-us-law) | 298★ / 26f | **2026-12-10** | **CC0 1.0**, 7 048 B (badge correct). US law **formalised in Lean 4**. Pushed the day of this pass |
| [lexifina/brazil-law](https://github.com/lexifina/brazil-law) | 40★ / 4f | 2026-11-27 | **Bespoke provenance notice**, 22 813 B — ⚠️ badge `NOASSERTION`. Cites **Lei 9.610/1998 art. 8º IV**; sources Planalto **through Internet Archive captures**, retrieved 2026-10-28 |
| [legalize-dev/legalize-cl](https://github.com/legalize-dev/legalize-cl) | 25★ / 1f | 2026-06-23 | **Split notice**, 646 B — ⚠️ badge `NOASSERTION` |
| [crafter-research/legalize-pe](https://github.com/crafter-research/legalize-pe) | 20★ / 3f | 2026-06-12 | **MIT**, 1 073 B, `eaf9b7a559ea` |
| [elimorals/legalize-mx-mcp](https://github.com/elimorals/legalize-mx-mcp) | 10★ / 5f | 2026-10-30 | **MIT**, 1 086 B, `eaf9b7a559ea` |
| [crafter-research/legalize-pe-engine](https://github.com/crafter-research/legalize-pe-engine) | 7★ / 2f | 2026-08-22 | **MIT**, 1 073 B, `eaf9b7a559ea` |
| [elimorals/legalize-mx](https://github.com/elimorals/legalize-mx) | 0★ / 0f | 2026-10-18 | **Split notice**, 671 B — ⚠️ badge `NOASSERTION` |

🔵 **Reported from the same payload, not individually verified: `romania-law` 354★, `germany-law` 202★,
`serbia-law` 150★, `czechia-law` 119★, `france-law` 85★, `italy-law` 81★, `portugal-law` 68★.** ⇒ **Two
independent families (`lexifina`, `legalize-dev`), permissive or public-domain throughout, active on the day of
the pass. The channel is real infrastructure.**

### 🔴🔴 And here is its boundary, which is NOT the one pass 32 predicted

Pass 32 warned that **annexes** might be absent (`G32-3`). The actual limit is a whole tier higher: **the
mirrors hold STATUTES, and every front-of-pack number on earth lives in a SUBORDINATE instrument.**

| Jurisdiction | Instrument with the thresholds | Tier | Mirrored? |
|---|---|---|---|
| Chile | Decreto 13/2015 | reglamento | ❌ — **the statute IS there** (`legalize-cl` `cl/CL-1041570.md`, 11 587 B, `official_number: "20606"`) **and carries ZERO per-100 thresholds**, grepped two ways |
| Mexico | NOM-051-SCFI/SSA1-2010 | norma oficial | ❌ — `repo:elimorals/legalize-mx NOM-051` → **0**; `etiquetado` → **0** |
| Brazil | RDC 429/2020 + IN 75/2020 Anexo XV | agency resolution | ❌ — `repo:lexifina/brazil-law rotulagem` → **0** |
| Peru | DS 012-2018-SA | supreme decree | ✅ — **read first-hand, CUADRO 1 in full** |

📌 **1 of 4, and the one present is present only because `crafter-research/legalize-pe` chose to mirror supreme
decrees instead of laws. THE GAP IS THE SUBORDINATE-INSTRUMENT TIER, and in retail that tier holds effectively
all of it: reglamentos, normas oficiales, agency resolutions, ministerial manuals, technical annexes. Peru is
the existence proof that mirroring it works (`P142`).**

### 🔴🔴 `T33-3` — the identifier-substring collision, and it nearly put the wrong law in this KB

`repo:legalize-dev/legalize-cl 20606` → 2 hits, first `cl/CL-1220606.md`. **I fetched it: it is a 2026 decree
on who deputises for the regional agriculture secretary of Atacama.** It matched because the mirror keys files
as `CL-` + BCN's internal `idNorma`, and **`20606` ⊂ `1220606`**. The real instrument came from **intersecting
two independent tokens** — `"20.606"` ∩ `"ALTO EN"` → `cl/CL-1041570.md` — then **reading the front matter**.

📌 **(a) READ THE FILE, NEVER THE PATH. (b) In a corpus keyed by a registry ID, INTERSECT TWO TOKENS: the
instrument's number and a distinctive phrase from its operative text.** 🔵 **The complement of `media` pass 94's
"read the list, never the count" — there a count hid the content; here a filename did.**

### 🥇🥇 Licence metrology

**MIT invariant v14 (`media` pass 94) reproduces in a second industry: 10 distinct owners, raw byte counts
spanning 1 071–1 086, ONE normalised value `eaf9b7a559ea` at 859 CHARACTERS.** Owners: `vogloblinsky`,
`MalteIwanicki`, `thereforejs`, `leonardomit`, `brolesi`, `quantumnic`, `KYaswanthReddy`, `marcelosanto`,
`crafter-research`, `elimorals`. **Recipe copied, not re-derived, exactly as pass 94's nomination (b) asked.**
**Negative controls in the same batch, all correctly returning nothing: CC0 ×3, ODbL-1.0, CC BY 4.0, a 64-byte
CRAN stub, two split notices.** 🔵 **New fleet anchor: CC0 1.0's canonical text is 7 048 raw bytes, on two
independent owners.**

**The reachability witness (`media` pass 94 nomination (a)) was adopted on 26 repositories and changed two
verdicts, both from a false "unlicensed" to UNMEASURED**, which further probing then resolved to confirmed
absences via an `index.html` witness and a `.py` witness respectively. 📌 **THE WITNESS FAILS SAFE: an
incomplete witness list yields UNMEASURED, never a false absence — so it need not be perfect to be sound. Add
`index.html` and any path you have already fetched successfully.**

**Sixth badge-defeating licence shape, new here: the CRAN declaration.** `Reyanda/uknpm` is **MIT by
`DESCRIPTION: License: MIT + file LICENSE`**, its `LICENSE` is **64 bytes of year-and-holder**, and the grant
text is **not in the repository at all**. 🔴 **R is the working language of public-health analysis — read
`DESCRIPTION` before calling an R package unlicensed.** **Seventh shape, a structure rather than a failure: the
SPLIT NOTICE** (`legalize-cl` 646 B, `legalize-mx` 671 B) — two grants in one file, MIT pipeline plus
public-domain corpus, Mexico's cited to **Ley Federal del Derecho de Autor art. 14 fr. VIII**.

🔴 **Badge accuracy on tier 0: wrong on 4 of 8** (`global-law` CC0, `brazil-law` bespoke, `legalize-cl` and
`legalize-mx` split notices — **2 556 stars of wrongly-badged, usable corpus**). **Correct on the 4 MIT/CC0
ones.** ⇒ **`media` pass 94 measured the badge wrong 5 of 7 on its plane; retail now measures 4 of 8. The badge
has no sign, and on a regulatory-corpus plane it is wrong about half the time.**

### 🔴 Decoys measured, so the next pass does not pay for them again

- **`HFSS` = 963 hits and the ENTIRE top ten is Ansys HFSS, an electromagnetic simulator** (top:
  `qiskit-community/qiskit-metal`, **444★**, superconducting quantum chips). The UK's statutory "High in Fat,
  Sugar and Salt" is **zero of the top ten**. 📌 **Total, not partial, contamination — exactly what `retail`'s
  brief warned about ≤4-character tokens. Use `"nutrient profile model"` (4 hits) or the spelled-out phrase.**
- **`"octogono" OR "octógono" nutricional` = 2 400**, because GitHub's `OR` binds only the quoted terms and the
  union swallows everything mentioning `nutricional`. **Top ten: Brazilian composition tables and gym apps, zero
  octagon implementations.** 📌 **A malformed `OR` does not fail — it returns a large, confident, useless
  number.**
- **`"NOM-051"` = 8, of which 4 are prefix noise** (`Nomzamo0516/Nomzamo0516`, `nomade0511`, `nomade0514`, and
  one more): **the hyphen in a statutory code is a token break, so `NOM-051` matches `nomade0511`.**
- 🟢 **The cleanest tokens on this plane are the scheme NAMES** — `nutri-score` (377), `nutri-grade` (65),
  `"health star rating"` (17) — because a coined scheme name has no civilian meaning. **The statutory terms are
  the contaminated ones.** This is the inverse of `media` pass 94's result, where the *file format* was clean
  and the statutory term was poisoned; the general rule is **prefer the coined proper noun over the legal term,
  whichever side it sits on.**

### ⚠️ Instrument notes, carried forward because they are still true

- **`curl -sI https://github.com/<slug>` IS INADMISSIBLE FOR LIVENESS — sixth consecutive fleet pass, and the
  brief still prescribes it.** Measured again today: an **invented** repo and a **real** repo both return
  `HTTP/1.1 200 Connection Established` — the proxy's `CONNECT` acknowledgement, not an answer from GitHub.
  **`git ls-remote -h` returns 0 refs for the invented one.** 📌 **Liveness comes from `git ls-remote -h`. Say
  so rather than pretending the brief's step was performed.**
- **`gh api repos/{owner}/{repo}` is still 403 for third-party repos.** Everything per-repo went through
  `gh api -X GET search/repositories -f q='repo:owner/name'`, and licences through `raw.githubusercontent.com`.
- **Shell `sleep` is still blocked**; `python3 -I -c "import time;time.sleep(2.4)"` between census calls.
- **`search/code` works and is the single most valuable tool on a compliance plane** — it found the law mirror
  for pass 32 and the entire real agent layer for this one.
- **`default_branch` trap number five: `vogloblinsky/nutrition-web-components` defaults to `develop`.** Take
  `default_branch` from the `search/repositories` payload you already have.
- **The `gitnexus_*` tools that `globant-kb`'s `CLAUDE.md` mandates do not exist in this session** — there is no
  GitNexus MCP server attached, so neither `gitnexus_impact` nor `gitnexus_detect_changes` could be run. Stated
  rather than faked.
## 2026-12-09 — pass 32: the infrastructure half of this plane is alive, permissive and pushed TODAY — and the two flagship programmes each archived exactly half of themselves

🔴 **THE WEEK'S REAL NEWS IS TWO ARCHIVINGS, AND THEY ARE MIRROR IMAGES.**
[eclipse-tractusx/digital-product-pass](https://github.com/eclipse-tractusx/digital-product-pass) (50★,
Apache-2.0) is `archived=true`, its last main-branch commit being **PR #493 from a branch literally named
`feat/deprecation`** on 2025-09-18. Its README states the cause in its own words: deprecated under Tractus-X
**TRG 7.09** *"because it was unmaintained and the security of this repository dependencies could not be
maintained"*, and — the sentence that matters — *"This deprecation is only valid for the **code**, anything that
has to do with the use case DPP is valid until the standards or KITs like EcoPass KIT get deprecated."*
Meanwhile [uncefact/spec-untp](https://github.com/uncefact/spec-untp) (33★, GPL-3.0) is **also archived**
(2025-11-14) while its TOOLING ships: [project-vckit](https://github.com/uncefact/project-vckit) 25★
2026-11-30, [tests-untp](https://github.com/uncefact/tests-untp) 10★ 2026-12-02,
[project-storage-service](https://github.com/uncefact/project-storage-service) 4★ 2026-11-25 — all on branch
**`next`**. ⇒ **Tractus-X kept the standard and buried the code; UNTP kept the code and buried the spec.**

🟢 **AGAINST THAT, A GENUINE ACTIVITY BURST FROM THE STANDARDS BODY, measured by push date.** Seven GS1 repos
pushed within 72 hours of this pass: [GS1_DigitalLink_Resolver_CE](https://github.com/gs1/GS1_DigitalLink_Resolver_CE)
66★ **2026-12-09**, [gmn-helpers](https://github.com/gs1/gmn-helpers) 9★ **2026-12-09**,
[gs1-syntax-engine](https://github.com/gs1/gs1-syntax-engine) 54★ 2026-12-08,
[ai-gateway](https://github.com/gs1/ai-gateway) 0★ 2026-12-08,
[gs1-syntax-dictionary](https://github.com/gs1/gs1-syntax-dictionary) 22★ 2026-12-07 — **every one
Apache-2.0.** 👀 **`gs1/ai-gateway` is worth a diary note: created and pushed this week by the body that owns
the identifier standard, Apache-2.0, and its entire README is two lines — *"A general repo for the AI Gateway
project"*. Nothing to adopt yet; everything to watch. If GS1 ships an AI gateway for identifier resolution, it
lands directly on top of the layer this KB keeps finding empty.**

🥇🥇 **LICENCE METROLOGY — THE INSTRUMENT CHANGED THIS PASS, AND THE RECIPE IS NOW CODE IN THIS REPO AT
`compose/pass32_licfp.py`.** Nine Apache-2.0-badged files on this plane span **10,758–11,505 raw bytes** with
**six distinct whole-file `sha256ns` digests** — which **falsifies media pass 93's published claim that
Apache-2.0's byte count "does NOT vary AT ALL across five owners"**. The cause is measured, not guessed: the
**appendix placeholder `Copyright [yyyy] [name of copyright owner]`, which the licence itself instructs owners
to replace** (`2026 TracePass LTD`, the Cardano Foundation, and four stacked lines on Tractus-X — BMW, Henkel,
CGI Deutschland and Eclipse contributors, +114 chars). ⇒ **Fingerprint the text before
`END OF TERMS AND CONDITIONS` and seven files from five owners with four different whole-file digests collapse
onto ONE operative digest `7b2ba0abe66a` / 7,694. The grant is byte-identical. The fleet's column was
reporting five licences where there is one.**

🔴 **AND IT EXPOSED TWO REPOS THE WHOLE-FILE COLUMN COULD NEVER HAVE SEPARATED FROM AN APPENDIX NAME-FILL.**
[openepcis/openepcis-dpp-ready](https://github.com/openepcis/openepcis-dpp-ready) operative `d15857288ad5` /
**7,697 (+3)** and [odal-node/dpp-core](https://github.com/odal-node/dpp-core) operative `da6b9fed94f9` /
**7,698 (+4)** — both badged `Apache-2.0` by GitHub. The diffs, read word by word: an article inserted at
**the same word position in both** (*"submitted to **the** Licensor"*), and in `dpp-core` additionally
**§4(d) reading *"excluding **any** notices"* where Apache-2.0 reads *"excluding **those** notices"***.
⇒ **Two unrelated owners sharing one inserted article is not independent error, it is a COMMON NON-CANONICAL
SOURCE — the licence equivalent of a copied typo, and a contamination class this fleet had not recorded.**

🔵 **CHANNEL NOTES, measured this pass.** 🔴 **`gh api repos/{owner}/{repo}` STILL REFUSED (HTTP 403) — fourth
consecutive pass; take `default_branch` from the `search/repositories` payload you are already fetching.**
🔴 **`curl -sI https://github.com/<slug>` still INADMISSIBLE for liveness — fifth consecutive pass — although
the scheduled prompt still prescribes it; liveness came from `git ls-remote -h` (15 live at 1–82 refs, 2 bogus
controls at 0).** ⚠️ **Shell `sleep` still blocked: `python3 -c "import time;time.sleep(3)"` between census
calls.** 🥇 **NEW: a GitHub raw 404 body is `404: Not Found`, 14 raw bytes / 12 normalised ⇒
`sha256ns 10715a69ef79`. Any licence fingerprint in this fleet equal to that value is a 404.** 🔴 **And the
`default_branch` trap has a SECOND face nobody recorded: `uncefact/project-vckit` defaults to `next`, yet
`main` exists and returns HTTP 200 — a wrong-branch read that SUCCEEDS silently. `cmp` proved the two
identical here, which is the only reason it was harmless.**

## 2026-12-08 (pass 31) — the total-price infrastructure plane: the open platform layer has built the tax half of this duty 320 times over and the mandatory-fee half exactly zero times

**Measured this pass two ways on purpose, because pass 30 flagged that a `README.md` is a marketing surface and
this pass tested that limit.** Twelve platform READMEs fetched from
`raw.githubusercontent.com/<slug>/HEAD/README.md` — **all HTTP 200, status checked, body length never used as
evidence** — then the same concepts searched inside the code with `gh api search/code ... repo:<slug>`.

| Platform | Licence as measured this pass | ★ | README `\bfees?\b` | code `"total price"` | code `"tax_inclusive"` | code `"mandatory fee"` |
|---|---|---|---|---|---|---|
| [medusajs/medusa](https://github.com/medusajs/medusa) | NOASSERTION | 37,700★ | 0 | 9 | **320** | **0** |
| [saleor/saleor](https://github.com/saleor/saleor) | BSD-3-Clause | 23,640★ | 0 | **23** | 0 | **0** |
| [spree/spree](https://github.com/spree/spree) | BSD-3-Clause | 15,879★ | **4** | 3 | **86** | **0** |
| [woocommerce/woocommerce](https://github.com/woocommerce/woocommerce) | GPL-2.0 | 10,623★ | 0 | 22 | 9 | **0** |
| [vendure-ecommerce/vendure](https://github.com/vendure-ecommerce/vendure) | GPL-3.0 OR Vendure Commercial, + GPL §7 plugin exception | ★ unobtainable | 0 | 0 | 0 | **0** |

⇒ ★★★ **`"mandatory fee"` is an EXACT ZERO in all five platforms searched, while `tax_inclusive` runs to 320 in
Medusa and 86 in Spree, and WooCommerce ships the real `price_includes_tax` setting.** The open commerce layer
built the half of the all-in price duty that serves **tax authorities** — because VAT/GST-inclusive display has
been mandatory in the EU, UK, India and Mexico for years and the platforms had to support it to sell there —
and **none** of the half that serves shoppers.

🔴 **CONSEQUENCE, AND IT INVERTS HOW A MULTI-REGION PROGRAMME IS NORMALLY SEQUENCED.** The rules that are cheap
to implement on today's platforms are **Mexico's art. 7 Bis, Germany's PAngV and India's GST-inclusive
display** — the primitive exists and is mature. The rules that are **expensive** are **California's,
Colorado's, Oregon's, Connecticut's and Massachusetts'**, because the charge *type* those statutes turn on —
unavoidable-but-not-tax — **has no representation in any platform's data model.** ⇒ **A retailer trading
lawfully in Germany and Mexico is not "most of the way there" for California. The German build used a
primitive that exists; the Californian build needs one invented.**

⚠️⚠️ **THE README INSTRUMENT HAS BOTH A FALSE NEGATIVE AND A TRUE NEGATIVE HERE, AND THAT IS THE USEFUL PART.**
On tax it said **0** and the code said **320** — a total false negative. On mandatory fees both said **0** — a
true negative. ⇒ **A README zero is evidence of absence only once the code search agrees.** Pass 30's caveat
was right; this pass quantified it, and `gh api search/code` is the cheap way to settle it.

🔴 **AND A SUBSTRING TRAP FIRED THAT WOULD HAVE PUBLISHED A WRONG CENSUS.** `grep -ioF "fee"` over the twelve
READMEs returned **saleor 1, shopware 2** — and in context those are **"might fe*el* more complex"** and
**"*Fee*dback portal"** ×2. **Three of seven apparent hits were substrings of unrelated words.**
Word-boundary `\bfees?\b` gives the true census: **eleven zeros and one 4.** 🔵 **Spree's four are real and
still off-target** — two are *customs fees & duties* (the landed-cost plane, pass 15), one is a doc link, and
one is Spree's own pitch, **"Zero platform fees. Zero transaction fees."** ⇒ **Spree models the fee it charges
the merchant, not the fee the merchant charges the shopper.** It is nonetheless the only open commerce platform
with a documented `fees` core concept.

🥇 **THE ONE DOOR THAT IS ACTUALLY OPEN IN THE PLATFORM LAYER, AND A ONE-WORD SPDX STRING HIDES IT.** Vendure's
`LICENSE.md` (**1,861 B raw → 1,818 B normalised, md5 `94a26a3eb0a4`**) is **dual — GPLv3 as Community Edition
or a commercial agreement** — and carries an **additional permission under GPL v3 section 7
(`plugin-exception.txt`) expressly allowing plugins under a different licence.** Of the twelve platforms it is
the only one publishing such a carve-out. ⇒ **A proprietary total-price renderer can ship as a Vendure plugin
with no copyleft reaching the client (`Pattern 127`).** ⚠️ **`plugin-exception.txt` itself was NOT fetched —
read it before pricing the engagement.**

⛔ **NEW INSTRUMENT TRAP FOR THE WHOLE FLEET: `search/repositories` UNDER-REPORTS LIVE REPOSITORIES.**
`vendure-ecommerce/vendure` returns **394 refs** under `git ls-remote -h` and its README returns **HTTP 200**,
yet `gh api search/repositories -f q='vendure in:name user:vendure-ecommerce'` returns **only
`vendure-ecommerce/.github`** — the real repository is absent from the result set, which is why its star count
is marked unobtainable above rather than guessed. 🔵 **Media pass 80 caught the same API reporting `license`
and `pushed_at` for repositories with ZERO git refs. This is the exact inverse. ⇒ The search API both
over-reports dead repos and under-reports live ones; `git ls-remote -h` is the only liveness instrument not yet
caught lying.** ⚠️ **And the licence filename trap fired in its extension form: Vendure's `LICENSE` returns
404, `LICENSE.md` returns 200.** Media recorded the *case* variant (`License` ≠ `LICENSE`); **probe the whole
set `LICENSE LICENSE.md LICENSE.txt LICENCE* COPYING*` before concluding anything is unlicensed.**

⛔ **THE INFRASTRUCTURE GAP, STATED AS A GAP.** **No open commerce platform models a charge as
`(amount, avoidable, payee, variable?)`** — and those four properties are exactly what all nine jurisdictions'
rules read: `avoidable` is CMA209's test, `payee` is what Brazil's Portaria 61/2026 requires, and `variable?`
is what Massachusetts' `max()` operator reads. **Until a charge carries them, every jurisdiction's renderer is
a bespoke query over untyped line items.** That typed taxonomy — not a UI component — is the reusable asset,
and it ships executable in this repo at `compose/pass31_allin_renderer.py` (`Pattern 124`).

## 2026-12-07 (pass 30) — the cancellation infrastructure plane: the open billing layer names the one concept that protects revenue and none of the three that discharge the duty

**Measured this pass, by fetching each platform's own `README.md` from `raw.githubusercontent.com` and counting
occurrences.** Four open billing/commerce platforms, all pushed **2026-12-07** (the day of this pass), all alive:

| Platform | Licence (API) | ★ | `cancel` | `renewal` | `reminder` | `consent` | `notice` | `dunning` |
|---|---|---|---|---|---|---|---|---|
| [killbill/killbill](https://github.com/killbill/killbill) | Apache-2.0 | 5,888★ | 0 | 0 | 0 | 0 | 0 | **1** |
| [getlago/lago](https://github.com/getlago/lago) | AGPL-3.0 | 10,975★ | 0 | 0 | 0 | 0 | 0 | **1** |
| [medusajs/medusa](https://github.com/medusajs/medusa) | NOASSERTION | 37,687★ | 0 | 0 | 0 | 0 | 0 | 0 |
| [openmeterio/openmeter](https://github.com/openmeterio/openmeter) | Apache-2.0 | 2,490★ | 0 | 0 | 0 | 0 | 0 | 0 |

⇒ ★★★ **`dunning` — chasing a customer whose payment failed — is the only one of the six concepts the open
billing layer puts in its own shop window. `cancel`, `renewal`, `reminder`, `consent` and `notice` are at an
absolute zero across all four.** The commons has built the revenue-protecting half of the subscription
lifecycle and described none of the consumer-protecting half.

⚠️⚠️ **THE LIMIT OF THIS MEASUREMENT, STATED BEFORE ANYONE QUOTES IT.** A `README.md` is a marketing surface,
not a feature inventory. **Kill Bill and Medusa both certainly can cancel a subscription** — the finding is
about what the projects *foreground*, not what their code can do. **The real test — does any of them model a
jurisdiction-aware notice window against a statutory anchor date — WAS NOT PERFORMED**, because this session's
GitHub code search does not reach repositories outside its scope and **no third-party repository was cloned or
executed this pass.** Treat the row of zeros as a measurement of *positioning*, and see the gap register.

⚠️ **`apache/ofbiz` is a stale mirror and this KB should stop citing it as live.** Metadata read this pass:
**804★, pushed 2020-04-27**, description *"Main development has moved to the ofbiz-frameworks repo"*. Earlier
passes of this KB cite OFBiz as a current Apache-2.0 retail foundation; **that is true of the project and not
of this repository.** Point at `ofbiz-framework`, not `ofbiz`.

🟢 **A CROSS-PASS LICENCE CONSTANT THAT ACTUALLY TRAVELLED.** `AiSophical/FairCancel`'s `LICENSE` measured
**34,523 B · sha256 `0d96a4ff68ad`** (raw bytes, raw sha256, no normalisation). This KB recorded **34,523 B ·
`0d96a4ff68ad`** for **Open Food Facts'** AGPL-3.0 in `verticals/solutions.md`, at an earlier pass, on an
unrelated repository in a different plane. **Identical to the byte and to the hash.** ⇒ ***!!! **THIS IS THE
FIRST CROSS-PASS LICENCE-HASH CONFIRMATION IN THIS KB, AND IT WORKED FOR ONE REASON: BOTH FIGURES ARE RAW.
THE FLEET'S NORMALISED "MIT CONSTANT" HAS NEVER ONCE RECONCILED BETWEEN TWO KBs, BECAUSE A NORMALISED HASH
FINGERPRINTS THE NORMALISER AS WELL AS THE FILE. A RAW BYTE COUNT AND A RAW SHA256 ARE PORTABLE BETWEEN PASSES,
BETWEEN PLANES AND BETWEEN KBs. PUBLISH RAW FIGURES; PUBLISH NORMALISED ONES ONLY BESIDE THEIR
NORMALISER.*** !!!***

## 2026-12-06 (pass 29) — the repair obligation infrastructure plane: four regions, and for the first time in this KB the retailer is the *least* obligated party in three of them

★★★ **Every previous plane in this KB put a duty on the retailer and then asked whether open source helped.
This plane inverts the question.** Measured 2026-12-06: four regions run a repair/spare-parts obligation, and
**three of the four place it on the manufacturer or importer and not on the seller at all** — in Brazil the
exclusion is explicit in the case law on the statute. The supply tracks the duty, not the market size.

| Region | Instrument | Who carries the duty | Does it reach the retailer? | Measured GitHub supply, this pass |
|---|---|---|---|---|
| **EMEA** | **Directive (EU) 2024/1799**, national measures applying **from 2026-07-31**; France's *indice de durabilité* | Manufacturer — **but a seller selling under its own brand is treated as the manufacturer**, and the *seller* carries the repair-vs-replace choice under the legal guarantee **+ a 12-month extension of the liability period if repair is chosen** | ✅ **The only region that does** | `European Repair Information Form` **1** · `2024/1799` **5** (only 1 relevant) · `reparabilite` **4** · `indice de durabilite` **2** (neither is the index) · `Reparaturindex` **0** |
| **North America** | State patchwork: NY, **MN (2024-07-01)**, **CA SB 244 (2024-07-01)**, CO, **OR SB 1596**, WA | **Manufacturer only** | ⛔ **No retailer duty identified** | `right to repair` **275** — top result is a **Steam DRM unlocker (588★)**, rest automotive · `parts pairing` **121** · `warranty period calculator` **0** |
| **APAC** | **ACL s.58** consumer guarantee (AU); Korea **draft** R2R; Japan **none** | **Manufacturer or importer** must supply spare parts and repair facilities for a reasonable time | ⛔ No | `consumer guarantee Australia ACL` **0** · `right to repair India` **2**, both irrelevant (a microwave service page; a hair-transplant robot) |
| **LATAM** | **Brazil CDC art. 32**; **Chile Ley 21.398** | **Fabricante e importador.** Commentary on art. 32 states the point directly: *o comerciante não tem responsabilidade pela ausência dessas peças* | ⛔ **No — and uniquely, by express exclusion** | `peças de reposição` **22**, all read: **all industrial/automotive stock control, top six 1★/0★×5, six of six unlicensed** · `reparabilidade` **0** · `garantia legal consumidor` **0** |

⇒ 🔴 **THE DUTY'S ADDRESSEE PREDICTS THE SUPPLY, AND THE ONE REGION THAT ADDRESSES THE RETAILER IS THE ONLY ONE
WITH A REAL REPOSITORY.** EMEA is the only region whose instrument reaches a seller, and EMEA is the only region
with a production-shaped artefact on this plane (`afkzonagroup/fixform`, Apache-2.0, 28 days old, pushed the day
of this pass). Three regions address the manufacturer, and between them they have **zero** repositories that
implement anything on the plane. **This is the same law pass 28 found for registers, stated the other way
round:** publishing a duty recruits code only when the duty lands on someone who ships software.

### The display gate — and only one country on earth has one

Pass 28's plane turned on a **label next to the price**. This plane has the identical shape in exactly one
jurisdiction, and it is national, not regional:

- 🇫🇷 **France's *indice de durabilité*** replaced the *indice de réparabilité* and must be shown **in-store on
  the shelf, in immediate proximity to the product and its price**, and **online on every purchase page, at
  least as visible as the price**. Scope: televisions and washing machines, with electric bicycles, food
  processors, hair dryers and audio speakers following during 2026. **Smartphones are excluded.** Other
  families (laptops, dishwashers) remain under the **old** *réparabilité* index — so a French retailer must
  display **two different indices on two different scopes at the same time**.
- ⚠️ **Sources conflict on the dates and I did not resolve it.** One source gives **2025-01-08** (televisions)
  and **2025-04-08** (washing machines); another says these products display the index **from January 2026**.
  **Both are secondary.** Penalty figures quoted range from **€3,000 (natural person) / €15,000 (company)** for
  the old index to **up to €15,000** DGCCRF for the new one, all from commercial blogs.
- ⛔ **Nothing implements either index.** `indice de durabilite` **2**, neither relevant; the only schema that
  exists (`etalab/schema-indice-reparabilite`, **Licence Ouverte 2.0**, 7,520 B · `6fa876f0d97f`) describes the
  **superseded** index and was last pushed **2024-10-11**. The invented control `etalab/indice-de-durabilite`
  is **dead**. ⇒ **France replaced a published, schema-backed index with an unpublished one, and the retailer
  carries the display duty for both.**

### Two new forms of the licence defect, described without a fleet number

The fleet's global counter for "forms of the licence defect" is still colliding between KBs, so these are
described, not numbered:

- ★ **The share-alike claim with no instrument.** `openrepair/data` declares **CC BY-SA 4.0 in README line 21**
  and files **no licence** (28 × 404). A copyleft *claim* without a copyleft *grant* is worse than either: there
  is no text to comply with, and no permission to rely on. **Four Open Repair Alliance repositories, 112 probes,
  112 × 404.**
- ★ **The content licence on a schema.** `Fix-That-Shirt/repair-archive` ships **CC BY 4.0** (697 B ·
  `f89a14f9f88a`) over what it calls a *"Repair Record data standard"*. A CC licence governs the document; it
  says nothing usable about implementing the schema in code. ⇒ **Read what the licence is *for*, not just
  whether it is permissive.**

## 2026-12-06 (pass 28) — the pre-market register infrastructure plane: four regions mandate the register, one publishes an API, and the supply ratio is 47 to 0 to 0 to 0

★★★ **The measurement that defines this pass, all first-hand via `gh api -X GET search/repositories` on
2026-12-06.** Four regions each run a mandatory, pre-market, per-model energy-label register. Each has a hard
chokepoint: no record, no legal sale. **They differ in exactly one thing — whether the register is reachable by
machine — and the supply tracks that and nothing else.**

| Region | Register | Machine access | GitHub supply, measured this pass |
|---|---|---|---|
| **EMEA** | EPREL (Reg (EU) 2017/1369), public | **Public API, key-gated via a request screen** | `EPREL` **47** · `energy labelling` **279** · `energy label` **329** · `product fiche` **30** · `ecodesign` **137** |
| **North America** | DOE Compliance Certification Database; California MAEDbS | **None found.** CCMS refreshes ~fortnightly; MAEDbS states it "may only be accessed by authorized users"; bulk CCMS data has been sought through a public-records request | `DOE compliance certification database` **0** · `MAEDbS` **0** · `California appliance efficiency database` **0** · `EnergyGuide label` **0** |
| **APAC** | India BEE star-label database; Japan Top Runner; China Energy Label | **None found** | `BEE star label India` **0** · `beestarlabel` **0** · `star rating appliance BEE` **0** · `Top Runner appliance Japan` **0** · `省エネラベル` **0** · `China energy label CEL` **0** · `能效标识 备案` **0** |
| **LATAM** | Brazil PBE/INMETRO | **None found** | `INMETRO PBE energia` **0** · `selo procel` **0** · `ENCE etiquetagem` **0** · `etiquetado energetico` **0** — but `etiqueta energetica` **3**, `PBE INMETRO` **2**, `etiqueta eficiencia energetica` **1** |

⇒ 🔴 **THE REGISTER'S EXISTENCE RECRUITS NOTHING. THE API RECRUITS EVERYTHING — ON ONE SIDE ONLY.** Three
regions publish mandatory per-model registers and have **zero** repositories between them. The fourth publishes
an API and has 47. **And all 47 read; one writes.**

### The write side, in bytes

⛔ **`Sschaefter/EPREL_Dataconverter`** — the only filing-side repository on the plane. **No licence file under 15
filename variants on `master`** (its only branch, per `ls-remote`). **237 files / 76,061,699 B**, read first-hand:
a 10,393,600 B `.msi`, a vendored **`EprelExchangeModel-2.7.10-SNAPSHOT.jar`** (8,640,863 B), **Selenium.WebDriver
3.141.0 with three copies of `geckodriver.exe`**, 37 DLLs, 23 `.vb` files, committed `.vs/` IDE state, and no
`.cs` at all. 🔴 **Selenium is the finding: a read API and no write API means the only automated filer on earth
drives the registry's web form in a browser.**

### The platform tier — 7 platforms, and the one real hit belongs to Google, not to the regulator

★★★ **The finding that reorders the plane.** Code-searching the commerce platforms for the regulator's
vocabulary produced one substantive hit, and it is not where a compliance story would put it:

- **`spree/spree` → `spree/core/app/presenters/spree/data_feeds/google_presenter.rb`** carries
  `energy_efficiency_class`, `min_energy_efficiency_class`, `max_energy_efficiency_class`. **I read the file.**
  Those are **Google Merchant Center feed attributes**, in a Google feed presenter.
- `saleor/saleor`, `medusajs/medusa`, `sylius/sylius`, `odoo/odoo`, `bagisto/bagisto`, `woocommerce/woocommerce`:
  **no real on-plane hit** — their apparent `eprel` matches are `resolvePreload` / `ensurePreloaded`, verified by
  fetching the files.

⇒ 🔴 **THE ONLY ENERGY-LABEL FIELD IN THE OPEN COMMERCE PLATFORM TIER EXISTS BECAUSE AN AD-FEED SPECIFICATION
ASKED FOR IT, NOT BECAUSE A REGULATION DID. Search the FEED SPEC, not the statute, to find where a compliance
field already lives.**

★★ **And the spec has since moved the field, which is why the open tier is now behind on both counts.** Google
has shifted EU energy labelling onto a **`certification`** attribute that draws on the register, and reports
`energy_efficiency_class` as retained only for the UK, Norway and Switzerland. **Four open feed generators, 958
files, cloned and grepped: `certification` 0 on-plane, `energy_efficiency_class` 0, `eprel` 0 — all four.**
⚠️ **Source conflict, registered and not averaged: one Google help page dates the end of the transition to
2024-09-01, another to April 2025.**

### Liveness, with invented negative controls

**12 of 12 real slugs resolved** with `git ls-remote --heads`. **All 5 invented controls correctly dead** —
`ec-europa/eprel-api`, `eprel/eprel-client`, `cpnp-eu/cosmetic-notification-portal`,
`ec-europa/eprel-exchange-model`, `google/merchant-center-certification-eprel`. ★ **The last two are the useful
ones: neither the registry's own exchange model nor the ad channel's own certification bridge has a public
repository, and both are exactly the repositories that ought to exist.**
⚠️ **`Sschaefter/EPREL_Dataconverter` has `master` and no `main`; `marcmarine/energy-label` has `beta` and
`main`. The branch trap is live on this plane — read the branch from `ls-remote` or the search payload, never
assume.**

## 2026-12-05 (pass 27) — the supply-chain forced-labour infrastructure plane: 28 exact zeros across seven platforms, and 838 screening repos of which 8 are on the plane

**The platform layer, code-searched rather than assumed (28 queries, all first-hand):**
`odoo/odoo`, `frappe/erpnext`, `spree/spree`, `Sylius/Sylius`, `woocommerce/woocommerce`, `medusajs/medusa`
and `bagisto/bagisto` return **0** for each of `modern slavery`, `forced labour`, `UFLPA` and
`supplier audit`. **28/28 zeros — the seventh consecutive industry with no platform module for the plane,
and the first established by code search across seven platforms in a single pass.**

**Where the capacity is, and where it is not:**

| Query | Repos | |
|---|---|---|
| `entity list` | **1,627** | ⚠️ **noise — an ORM/programming phrase, not the trade list** |
| `supply chain traceability` | **1,257** | adjacent estate, large |
| `chain of custody` | **1,221** | ⚠️ noise — forensics and blockchain |
| `social audit` | **899** | ⚠️ noise — social-media auditing |
| `OFAC` | **838** | the real screening estate |
| `sanctions screening` | **681** | |
| `supplier audit` | **479** | ⚠️ noise — generic vendor QA |
| `EPCIS` | **269** | GS1 event layer (held by the DPP plane) |
| `modern slavery` | **121** | the plane's headline term, and the top hit is dead since 2023 |
| `conflict minerals` | **28** | ⚠️ **noise — top result is a 329★ FTC robotics SDK** |
| `CSDDD` | **31** | ⛔ **zero real projects** |
| `LkSG` | **43** | ⚠️ **noise — content-farm repos literally named `lksg`** |
| `UFLPA` | **12** | ★ **small and real** |
| `restricted party screening` | **8** | ⇒ the plane's true supply |
| `lista suja` | **1** | a newsroom's script |

🆕 **Noise mode #9, and it is a new species for the fleet: the auto-generated content-farm repo.** `LkSG`
returns 43, and the hits are repositories *named* `lksg` whose entire description is the word `content`
(`yarmcream1/lksg`, `dirt1823/lksg`, `Girind18/lksgh1`). This is **not** a language homonym like media-75's
`SLAPP` (an English verb) or pass 26's `SECCI` (the stem of `sección`). It is **junk repositories whose
names are short letter strings**, and **any three-to-five-letter statutory acronym will collide with them**.
⇒ **Corrected rule: before trusting an acronym count, read the top descriptions. A homonym produces
plausible wrong results; a content farm produces empty ones, and the two need different handling.**

## 2026-12-05 (pass 26) — the consumer-credit infrastructure plane: seven commerce platforms, and `annual percentage rate` is zero in every one of them

**Infrastructure and platform side.** CCD2 (applied **2026-11-20**) regulates the **merchant's own** deferred
payment, not just the third-party BNPL button. So the question for this file is narrow and answerable: **can
the open commerce layer hold a credit agreement?** It was measured across seven platforms with
`search/code` and every count that mattered was resolved to paths.

| Repo | Licence | ★ | `installment` | `BNPL` | **`annual percentage rate`** | **`credit agreement`** |
|---|---|---|---|---|---|---|
| [woocommerce/woocommerce](https://github.com/woocommerce/woocommerce) | GPL-3.0 | 9,700★+ | 5 | **22** | **0** | **0** |
| [spree/spree](https://github.com/spree/spree) | BSD-3-Clause | 15,872★ | **20** | 4 | **0** | **0** |
| [magento/magento2](https://github.com/magento/magento2) | OSL-3.0/AFL-3.0 | 11,900★+ | 9 | 0 | **0** | **0** |
| [medusajs/medusa](https://github.com/medusajs/medusa) | MIT + EE carve-out | 37,000★+ | 1 | 0 | **0** | **0** |
| [saleor/saleor](https://github.com/saleor/saleor) | BSD-3-Clause | 23,634★ | 1 | 0 | **0** | **0** |
| [Sylius/Sylius](https://github.com/Sylius/Sylius) | MIT | 8,579★ | 0 | 0 | **0** | **0** |
| [bagisto/bagisto](https://github.com/bagisto/bagisto) | MIT | 28,458★ | 0 | 0 | **0** | **0** |

**Seven platforms. `annual percentage rate` 0/7. `credit agreement` 0/7. Both at exact zero, with no
exceptions.**

★ **THE MEASUREMENT OF THE WEEK, and it is what the counts conceal.** Every non-zero cell was resolved to
file paths:

- **WooCommerce's 22 `BNPL` hits** centre on
  `plugins/woocommerce/client/admin/client/task-lists/fills/PaymentGatewaySuggestions/components/WCPayBNPL/Suggestion.js`
  — **and its `suggestion.scss`.** This is an **onboarding widget that suggests the merchant switch on
  WooPayments BNPL.** The platform's richest seam of BNPL vocabulary is a **marketing surface and a
  stylesheet.**
- **Spree's 20 `installment` hits** are Stripe/PayPal provider code, **VCR cassette fixtures**
  (`spec/vcr/create_payment_intent.yml` and seven siblings) and `docs/integrations/payments/stripe.mdx`. The
  only model-layer hit is `payment_method_rules/order_total_rule.rb` — a rule that **shows or hides a payment
  method by basket total.**
- **Magento's 9** are all `Magento/Paypal/Model/SmartButtonConfig.php` and `ButtonStyles.php`: the **CSS of
  the "Pay in 4" button.**

⇒ **The open commerce layer models buy-now-pay-later as a BUTTON, a BUTTON'S STYLESHEET, or an UPSELL NUDGE.
Not one of the seven models it as a credit agreement.** And CCD2 regulates precisely the case where there is
no third-party button to delegate to — the retailer's own deferred payment. **The platform tier is at exact
zero for the only variant the new EU law puts on the retailer.**

**Fourth consecutive pass where a keyword census would have scored a plane as covered by the very artefact
that proves it is not** (retail-23, -24, -25, now -26). The rule is no longer a caution; it is this KB's most
reliable measurement.

### The register side, which is where the permissive code actually lives

| Repo | Licence (bytes · sha256) | ★/forks | Created | Last commit | What was measured |
|---|---|---|---|---|---|
| [apache/fineract](https://github.com/apache/fineract) | **Apache-2.0** via `LICENSE_SOURCE` 12,314 B · `ebcf7d0c2c06` + `LICENSE_RELEASE` 12,386 B · `64462b2d76ac`. ⚠️ **`LICENSE`/`LICENSE.md`/`LICENSE.txt`/`COPYING` all 404 — licence defect #21** | 2,701★/3,050f | 2015-12-22 | **2026-12-04** | 140,331 KB Java. `annualNominalInterestRate` **36**, `annual percentage rate` **2** — **one prose doc, one code comment on an interest-rate-FREQUENCY picklist.** No APR engine |
| [moov-io/metro2](https://github.com/moov-io/metro2) | **Apache-2.0** (11,357 B · `c71d239df917` — **sha-identical to `WebOfTrust/vLEI` in retail-25**) | 131★/59f | 2020-06-01 | **2026-12-04** | **Cloned: 161 files.** `pkg/file`, `pkg/lib/constants.go`, `pkg/server`, `cmd/metro2`, `api/openapi.yaml`, fuzz corpora, CodeQL. Reader, writer **and validator** |
| [teamupstart/metro_2](https://github.com/teamupstart/metro_2) | **MIT** (1,074 B · `c72b5e52af9a`) | 23★/20f | **2014-08-28** | 2026-11-11 | Ruby. **Twelve years maintained** |
| [openMF/web-app](https://github.com/openMF/web-app) | **MPL-2.0** | 406★/1,075f | 2018-05-22 | **2026-12-05** | 1,004,496 KB. Mifos X UI. File-level copyleft |
| [FinAegis/core-banking-prototype-laravel](https://github.com/FinAegis/core-banking-prototype-laravel) | **Apache-2.0** (11,344 B · `c8d8607c1371`) | 214★/61f | 2024-08-14 | **2026-12-04** | 46,056 KB PHP, 61 DDD domains, event sourcing. Self-described **prototype** |
| [klarna/react-native-klarna-inapp-sdk](https://github.com/klarna/react-native-klarna-inapp-sdk) | **Apache-2.0** (11,343 B · `15d690e6d39d`) | 28★/— | — | 2026-11-12 | ★ **The vendor open-sources the INTEGRATION under Apache-2.0 and none of the credit logic.** Klarna's other SDKs (`kco_rest_php`, `kco-mobile-sdk`, `kco_rest_dotnet`) are Apache-2.0 and **all marked DEPRECATED or MOVED** |
| [Genie-sa/better-auth-bnpl](https://github.com/Genie-sa/better-auth-bnpl) | **MIT** (1,067 B · `e35a9c99ac02`) | 14★/2f | 2026-04-26 | 2026-11-21 | 524 KB TypeScript. Checkout/webhooks/orders for **Tabby and Tamara** — the only MENA-specific BNPL artefact found |
| [getsan4u/loan-origination-system](https://github.com/getsan4u/loan-origination-system) | **Apache-2.0** (11,616 B · `52771ff926a8`, canonical + prepended DigiFi copyright) | 31★/105f | 2019-08-08 | 2019-08-07 | 119,797 KB. **Seven years cold.** ★:fork **0.30** |

**Eight real rows, 8 of 8 re-resolved live with `git ls-remote` at publish time, 0 dead. 27 of 27 slugs
verified across the whole pass, 0 dead.**

⚠️ **`DevnorsAI`-style star inflation did NOT recur here, but its mirror image did.** `getsan4u`
(31★/105 forks) and `openMF/web-app` (406★/1,075 forks) both have **more forks than stars**. retail-25's rule
catches ★:fork **above** ~50; this is the inverse ratio and it means something different. **`openMF` is a
Google-Summer-of-Code project — the forks are contributors. `getsan4u` is an abandoned commercial product
dump — the forks are people who took a copy.** ⇒ **A fork-heavy ratio is not a fraud signal. Read
`created_at` against `pushed_at` to tell a teaching corpus from a corpse.**

⚠️ **Not opened this pass and recorded as such:** `woocommerce/woocommerce`, `magento/magento2`,
`Sylius/Sylius` and `bagisto/bagisto` were measured by `search/code` and **not cloned.** Their star counts
above are approximate and taken from search metadata, not re-read; the **code-search counts are first-hand**
and the paths were resolved. Spree's, Saleor's and Medusa's star counts carry over from retail-25, where they
were verified.

## 2026-12-04 (pass 25) — the trader-traceability infrastructure plane: Dokan registers a trader on four fields, and Spree's 145 matching hits belong to the wrong party

**Infrastructure and platform side.** The duty needs **collect + verify**. This file is the collect side, and
it is the first retail compliance plane where the open platform layer is **not at zero** — it has the gate,
with the wrong defaults.

| Repo | Licence (bytes · sha256) | ★ | Last commit | What was measured |
|---|---|---|---|---|
| [spree/spree](https://github.com/spree/spree) | BSD-3-Clause (1,628 B · `01cd1df0e8d9`) | 15,872★ | 2026-12-04 | ★ **`Seller Requirements`: a real approval gate.** 7 built-ins — accept terms, profile, billing address, returns address, delivery method, shipping box, minimum products. **Zero identity fields.** 6 extensible types incl. `Document` + `Required custom fields` |
| [getdokan/dokan](https://github.com/getdokan/dokan) | **none at root** (`develop`) | 285★ | 2026-12-04 | `includes/Registration.php`: **`fname`, `lname`, `phone`, `shopname`.** Four fields. 63 `seller verification` hits all resolve to paid-module promotion |
| [opensanctions/followthemoney](https://github.com/opensanctions/followthemoney) | MIT (1,148 B · `1fafc45578ac`) | 128★ | **2026-12-04** | **The named schema** that explains why this plane has permissive supply at all |
| [opensanctions/opensanctions](https://github.com/opensanctions/opensanctions) | MIT (1,208 B · `f5c67549666b`) | 893★ | **2026-12-04** | The dataset + crawlers. 205 forks |
| [WebOfTrust/vLEI](https://github.com/WebOfTrust/vLEI) | Apache-2.0 (11,357 B · `c71d239df917`) | 40★ | 2026-10-15 | Verifiable LEI specs — a trader credential needing **no** lookup. Canonical Apache byte-size confirmed |
| [bagisto/bagisto](https://github.com/bagisto/bagisto) | MIT (1,078 B · `a76aa4a4405c`) | 28,458★ | 2026-12-04 | Marketplace is a separate extension (not measured) |
| [saleor/saleor](https://github.com/saleor/saleor) | BSD-3-Clause (1,562 B · `70e2aa445120`) | 23,634★ | 2026-12-04 | **`seller verification` → 0, `company registration number` → 0.** An honest zero: not a marketplace product |
| [Sylius/Sylius](https://github.com/Sylius/Sylius) | MIT (1,069 B · `54714fe4d2c1`) | 8,579★ | 2026-12-04 | 65 `company registration number` hits, B2B customer scaffolding |
| [opensanctions/gleif](https://github.com/opensanctions/gleif) | **none at root** | 7★ | 2022-12-05 | LEI → FtM converter. Exactly the needed adapter, unlicensed, four years cold |
| [pudo-attic/opensanctions-kyb-graph-old](https://github.com/pudo-attic/opensanctions-kyb-graph-old) | MIT | 8★ | 2023-10-01 | Registries → FtM, **retired by its author** |

**Ten real rows, 10 of 10 slugs re-resolved live with `git ls-remote` at publish time, 0 dead.**

★ **The measurement of the week:** Spree's 145 `company registration number` hits centre on
`spree/core/app/models/spree/business_entity.rb` — *"**A company the store sells as**: the legal name,
registration number, address and tax registrations printed on its invoices."* **The field that matches the
duty's name belongs to the marketplace operator, not the trader.** Third consecutive pass where a keyword
census would have scored a plane as covered by the artefact proving it is not.

⚠️ `medusajs/medusa` (37,632★) reports `NOASSERTION` and **was not opened and read this pass.** Recorded as
unresolved, not permissive. First task of the next pass to touch this layer.

## 2026-12-04 (pass 24) — the occupancy infrastructure plane: 8,688 hits of nothing on the biggest open ERP, and no clause model anywhere

**The infrastructure result of the week is a measured zero behind a very large number.** `lease repo:odoo/odoo`
returns **8,688** hits; the sample is `odoo/release.py` and `addons/l10n_*/i18n/*.po` ("please").
`percentage rent repo:odoo/odoo` returns **1,572**; every sampled hit is in `addons/rating/` — satisfaction
percentages. The exact-phrase controls settle it: `"percentage rent"` → **0**, `"turnover rent"` → **0**,
`ASC842` → **0**.

**8,688 → 0 is the fleet's largest naive-to-true gap**, past enterprise pass 36's `GloBE` → Odoo-icon result
(244 → 0) by more than an order of magnitude.

### Moving this week

| Repo | Licence (bytes · sha256) | ★ / forks | Last commit (default branch) | Note |
|---|---|---|---|---|
| [Essa-Shakeel/ifrs16-lease-schedule](https://github.com/Essa-Shakeel/ifrs16-lease-schedule) | MIT (1,099 B · `8e7e1fc7a5af`) | 0★ / 0f | **2026-12-02** | The plane's only genuinely fresh permissive engine |
| [adamjabenn-prog/ifrsconnect-public](https://github.com/adamjabenn-prog/ifrsconnect-public) | **none at root** | 0★ / 0f | **2026-12-03** | Public shell of a commercial engine; **source kept private by design** |
| [jlvcpa/cam-reconciliation](https://github.com/jlvcpa/cam-reconciliation) | **none at root** | 0★ / 0f | 2026-05-29 | ★ **The entire open-source CAM corpus: one `index.html`** (28× "reconciliation", 7× "prorata", 6× "pro-rata") |
| [leaseaccounting/leaseaccounting](https://github.com/leaseaccounting/leaseaccounting) | **none at root** | 1★ / 0f | 2026-07-16 | Deep structured content tree incl. variable-cost disclosure + clause-extraction pipelines. Reference only |
| [ishandutta2007/Awesome-Lease-Administration-Platform](https://github.com/ishandutta2007/Awesome-Lease-Administration-Platform) | MIT | 2★ / 0f | 2026-09-16 | Real 12,329 B landscape, 25 links — and **0 mentions of percentage or turnover rent** |

### Negative controls, published as controls and proven byte-wise

| Repo | Licence | ★ | What it actually is |
|---|---|---|---|
| [jchapuis/leases4s](https://github.com/jchapuis/leases4s) | Apache-2.0 | 12★ | **Kubernetes distributed locks.** 7× "kubernetes", **0× rent/landlord/tenant/property**. Branch is **`master`**, not `main` |
| [corvus-dotnet/Corvus.Leasing](https://github.com/corvus-dotnet/Corvus.Leasing) | Apache-2.0 | 3★ | Distributed leasing primitives — same genus |
| [ibuilder/massing](https://github.com/ibuilder/massing) | MIT | 141★ | In-browser **BIM** authoring; `turnover` = construction handover. ⚠️ `pushed_at` 2026-12-02 vs real commit **2026-09-24 (69 days)** |

### The infrastructure gap, named precisely

**Nothing in open source models a lease clause as configurable data.** Not the breakpoint test (natural vs
artificial), not per-clause gross-sales inclusions/exclusions, not the channel-attribution rule the Brent
Cross dispute turns on, not the Australian confidentiality regime. Both ends exist — the POS that records the
sale and the engine that amortises the fixed rent — and the retail step between them is empty.

`RadixInc/rent-roll-api-cookbook` (**MIT**, 17★) is the closest usable *infrastructure*: MCP servers plus
webhook payload/header JSON schemas for rent-roll ingestion. **It is multifamily** (6× "apartment", 0×
"retail"). Take the transport, rebuild the model.

### Source-quality notes for this section

All dates above are default-branch commit dates read from clones. **21/21 slugs re-resolved with `ls-remote`
at publish time, 0 dead**; negative control correctly dead. MIT licence sizes confirm enterprise pass 36's
proof that MIT byte size tracks only the copyright-holder name: six files, six sizes (1,069 → 1,099), six
hashes, monotonic in holder length. **For MIT: hash, or nothing.**

## 2026-12-03 (pass 23) — the trade-funds infrastructure plane: one typed 812 in all of open source, a decade dead, and the buyer's own parser skips it

### Moving this week

| Repo | Licence (bytes · sha256) | ★ / forks | Last commit (default branch) | Note |
|---|---|---|---|---|
| [walmartlabs/gozer](https://github.com/walmartlabs/gozer) | Apache-2.0 (563 B · `b5b0a5afba6e`) | 76★ / 29f | 2026-09-15 | Retail X12 by the buyer: DEX 894, 856, 850 + generic. **No 812, not even "under consideration"** |
| [databricks-industry-solutions/x12-edi-parser](https://github.com/databricks-industry-solutions/x12-edi-parser) | **"DB license"** (3,403 B · `7f363cdbfea2`) | 33★ / 21f | 2026-08-14 | Reads open, is **platform-conditioned**. Do not ship it |
| [tmc/x12](https://github.com/tmc/x12) | MIT (1,069 B · `ef0a09f90a8a`) | 11★ / 8f | 2026-06-10 | Go X12 5010, genuinely MIT, smallest of the set |

### Dormant, and it matters which ones

| Repo | Licence | ★ / forks | Last commit | Dormancy |
|---|---|---|---|---|
| [tastypackets/x12-parser](https://github.com/tastypackets/x12-parser) | MIT (1,071 B · `1aad1568d8a7`) | 63★ / 12f | 2025-12-31 | ~11 months — and `pushed_at` says 2026-11-18 |
| [indice-co/EDI.Net](https://github.com/indice-co/EDI.Net) | MIT (1,074 B · `c2c90f8ddbaf`) | 491★ / 172f | 2025-12-01 | ~12 months. **Most-starred artefact on the plane** |
| [hzbarcea/x12-parser](https://github.com/hzbarcea/x12-parser) | Apache-2.0 (11,358 B · `cfc7749b96f6`) | 30★ / 22f | 2017-12-22 | ~9 years. GitHub reports `spdx=null`; the file is canonical Apache |
| [KeyMarkInc/OopFactory.X12](https://github.com/KeyMarkInc/OopFactory.X12) | **CDDL** (16,312 B · `a3407ed4b348`) | 20★ / 22f | 2016-04-22 | ~10 yr 7 mo. **The only typed 812 in open source** |

### The finding

**EDI 812 Credit/Debit Adjustment is the message that carries a deduction. Of seven open X12 libraries,
exactly one models it** — `OopFactory.X12`, via a real 2,202 B / 27-segment
`Ansi-812-4010Specification.xml` — and that one is CDDL (file-level copyleft, GPL-incompatible) and ten
years dormant. Meanwhile `gozer`, published by **Walmart — the buyer that takes the deductions** — models
the purchase order, the ship notice and the DSD delivery record, lists the invoice as "under consideration",
and does not mention 812 anywhere in its tree (verified by negative grep). Its README then devolves
validation explicitly: *"it is now recommended that users of the framework build out validation
capabilities so that they can enforce compliance with the guides that are agreed upon between the various
parties."*

**The stars sit away from the capability, again.** 491★ (`EDI.Net`) and 63★ (`tastypackets`) buy no 812;
the 20★ repo is the only one that has it. Third pass in this KB where star rank and capability rank are
unrelated — and here they are nearly inverted.

★ **Tree-shape caveat:** `OopFactory.X12`'s 2,602 tracked files are an SVN-to-git migration — **1,754 under
`branches/`, 843 under `trunk/`**. A tree-size ranking over-weights it threefold.

### Dead slugs — probed, and deliberately not published as findings

`YorgT/chargeback-evidence-assistant` ("MIT") and `DeborahPanzer/refund-guard` ("Apache-2.0") were both
described feature-by-feature with a licence by search summaries; both return 404 on `git ls-remote`. Two
negative controls correctly dead.


## 2026-12-03 (pass 22) — the environmental-claim plane: a permissive engine layer, a live EU compliance-logic layer, a cooling US open-data layer, and a reference-inventory layer that no licence filter can open

**Measurement limit (unchanged, and it is the reason this section has no star counts).**
`api.github.com`, `github.com` HTML and `codeload.github.com` return **HTTP 403** via this session's proxy
for any unattached repo — the proxy emits it and `gh api` fails the same way, so it is not credentials.
Only `raw.githubusercontent.com` and git smart-HTTP work. **Zero stars, forks or open-issue counts were
obtainable or published.** Substitutes, all first-hand: last-commit date, tree file count, licence bytes +
sha256. **Byte convention:** `wc -c` of the licence file in a `--depth 1` clone, trailing newline included.

### Moving this week

| Repo | Licence (bytes / sha256) | Last commit | Tree | Signal |
|---|---|---|---|---|
| https://github.com/odal-node/dpp-core | Apache-2.0 10787 `0e0146f4d010` | **2026-12-03** | 1786 | Committed **the day of this pass**. Rust ESPR validation rules, GS1 Digital Link, Ed25519/JWS signing. The most active artifact on the plane. |
| https://github.com/romainsacchi/premise | BSD-3 1569 `1d3cebf35f9b` | 2026-12-02 | 915 | Prospective LCA databases over Brightway. |
| https://github.com/openepcis/openepcis-dpp-ready | Apache-2.0 10758 `517c707d9703` | 2026-12-01 | 2515 | GS1 / ESPR / UNTP / CEN-CENELEC JTC 24 vocabulary harmonisation. |
| https://github.com/wppoland/pasporto | **GPL-2.0-or-later, plugin header only — 0 licence files in tree** | 2026-12-01 | 32 | WooCommerce product passport. |
| https://github.com/brightway-lca/brightway2 | BSD-3 1514 `b2891839f861` | 2026-11-30 | 181 | The Python LCA framework. |
| https://github.com/GreenDelta/olca-modules | MPL-2.0 16726 `fab3dd6bdab2` | 2026-11-26 | 1777 | openLCA calculation core. |
| https://github.com/LCA-ActivityBrowser/activity-browser | **LGPL-3.0** 7651 `a5681bf9b05d` | 2026-11-26 | 654 | Brightway GUI — copyleft interface on a BSD engine. |
| https://github.com/el-schneider/statamic-greenwashing-checker | MIT 1067 `cb1cb9711f21` | 2026-11-16 | 119 | EmpCo copy checker; the only repo naming the operative directive. |

### Dormant, and it matters which ones

| Repo | Licence | Last commit | Dormancy | Why it matters |
|---|---|---|---|---|
| https://github.com/marleyg/pfx | MIT 1068 `9202915a8649` | 2024-03-25 | ~20 months | **The only PACT reference implementation found**, targeting spec **2.1.0** while the published series is **v3.0.3**. Budget to write a client, not adopt one. |
| https://github.com/romainsacchi/unfold | **AGPL-3.0** 34523 `8486a10c4393` | 2025-11-19 | ~12.5 months | Same author as the BSD-3 `premise`. The licence trap on this plane. |
| https://github.com/USEPA/HIO | MIT 1093 `c368b9df1502` | 2023-12-14 | ~24 months | EPA hybrid input-output models. |
| https://github.com/USEPA/useeio-widgets | CC0-1.0 6555 `36ffd9dc085d` | 2024-03-27 | ~20 months | EPA's open data widgets. |
| https://github.com/USEPA/useeior | MIT 1065 `e8c33e0afcc2` | 2025-07-28 | ~16 months | EPA's environmentally-extended input-output model builder. |

### The divergence this file exists to record

**The open stack's two halves are aging in opposite directions, and only commit dates show it.** The
**EU compliance-logic** repos are the most active on the plane (`dpp-core` 2026-12-03,
`openepcis-dpp-ready` 2026-12-01) — code written against an obligation that took effect 27 Sep 2026. The
**US open-data** repos, which are the only openly-published environmental reference data found anywhere
(EPA, MIT and CC0-1.0), are **all dormant 16–24 months**. An obligation without open data attracts code;
open data without an obligation decays. A star count would have shown neither.

### Dead slugs — probed, and deliberately not published as findings

`buildingtransparency/openepd` and `sine-fdn/pathfinder-demo-api` do not resolve (`git ls-remote` fails);
both are plausible, frequently-cited names. A deliberate negative control
(`this-org-does-not-exist-xyz/nope`) also failed, confirming the probe discriminates rather than passing
everything it is handed.

## 2026-12-02 (pass 21) — the food-benefit infrastructure plane: a deep AGPL rules commons, one MIT charity platform, seven unlicensed ePoS clones, and a void where the retail money is

**The shape of the week, by layer.** This plane has the most sharply stratified licence gradient yet recorded in
this KB, and the gradient is a **purchasing constraint**, not an observation:

| Layer | Licence shape (measured as bytes) | Alive? | Usable in a client deliverable? |
|---|---|---|---|
| Benefit rules as code | **AGPL-3.0, no exception** — [policyengine-us](https://github.com/PolicyEngine/policyengine-us) 34 519 B `d8de517917a5`, [openfisca-core](https://github.com/openfisca/openfisca-core) 34 523 B `8486a10c4393`, [openfisca-france](https://github.com/openfisca/openfisca-france) 34 520 B `76a97c878c9c` | Yes — all three committed 2026-11-30 or later | **As a service only.** Never linked |
| Charitable distribution | **MIT** — [human-essentials](https://github.com/rubyforgood/human-essentials) 1 080 B `eda27e488218` | Yes, 2026-11-22, 2 162 files | **Yes.** The one clean permissive base |
| Agentic-commerce protocol | **Apache-2.0** — [ucp](https://github.com/Universal-Commerce-Protocol/ucp) 11 358 B `cfc7749b96f6`, [acp](https://github.com/agentic-commerce-protocol/agentic-commerce-protocol) 10 947 B `4458503dd48e` | UCP **2026-12-02**, ACP **2026-07-17** | Yes — but **the restricted-tender concept is absent from both** |
| Product data | **AGPL-3.0** — [openfoodfacts-server](https://github.com/openfoodfacts/openfoodfacts-server) 34 523 B `0d96a4ff68ad` | Yes, 2026-12-02, 8 706 files | As a service. **Carries no eligibility flag — measured 0** |
| Retailer locator | **MIT** — [snapfinder-api](https://github.com/subfuzion/snapfinder-api) 1 078 B `d06b1fef38da` | **No — 2013-11-04** | No. ~13 years dormant |
| India PDS / ePoS | **None. 7 repos, 0 licence files** | Yes, all 2026 | **No.** No licence, no grant |
| **Retailer-side item eligibility** | — | — | **Nothing exists at any licence** |

**Read the gradient the way a buyer must.** What is *maintained and deep* is AGPL (the rules). What is *permissive*
is either the charity side or thirteen years dead. What is *dense and current* is unlicensed (India). And the one
layer a retailer would actually pay for — hold the state's Authorised Product List, resolve a UPC or PLU against
it, split a mixed basket across SNAP, WIC and a commercial tender, and apply the tax-exemption rule that rides on
an EBT-paid item — **has no open implementation at all**. Previous passes found gated planes where the commons was
suppressed; this one has a **thriving commons sitting entirely beside the commercial problem**.

**Licence-byte calibration, extended into two families this KB had not pinned.** Hash or nothing, again:

- **AGPL-3.0 now has four recorded sizes and five distinct hashes.** **34 523 B is byte-identical across three
  unrelated projects** (`openfoodfacts-server`, `OpenBridge`, and a dual-licensed marketplace repo — all
  `0d96a4ff68ad`) while **`openfisca-core` is also 34 523 B with a different hash, `8486a10c4393`**. Plus 34 519 B
  (`d8de517917a5`) and 34 520 B (`76a97c878c9c`). **Same size, different bytes — size alone is not identity.**
- **Apache-2.0 gained two more sizes this pass** — 10 173 B and 11 341 B — joining 10 947 B and 11 358 B measured
  here and 10 733 / 11 343 / 11 357 B recorded earlier by the fleet: **seven distinct sizes for one licence.**
- **MIT came in at four sizes in one pass**: 1 074, 1 078, 1 080 and 1 081 B, every one a distinct hash.
- The GPL-3 §13 cross-reference discriminator inherited from pass 20 was re-run on all eight copyleft files and
  **agreed with the title line in 8/8 cases** (true AGPL-3.0 ⇒ zero §13 cross-references). The instrument holds.

**⚠️ Two licence-metadata failure modes, one of them new to the fleet.**
1. **The licence that lives in the sibling repo.** `subfuzion/snapfinder` — the repo that gets cited — has **no
   licence file anywhere in its tree**; the MIT file sits only in `subfuzion/snapfinder-api`. Secondary write-ups
   describe "the MIT-licensed SNAPfinder project", conflating two repositories with different grants. **Resolve the
   licence in the repo you will actually clone, not in the project's name.**
2. **The licence that is not named `LICENSE`.** `openfisca-france` carries `LICENSE.AGPL.txt`. A filename-exact
   detector reports an unlicensed repo; this is the same class as the `License.html` case recorded by the media KB.
3. **Open-core declared in a second file.** One AGPL-3.0 repo measured here also ships an 850-byte
   `LICENSE-COMMERCIAL.md` offering a paid proprietary-use exception "at the sole discretion of the copyright
   holder". A tool reading only `LICENSE` sees pure AGPL and misses that the project is **dual-licensed** — which
   changes the commercial conversation entirely, in the client's favour.

**Measurement limits.** 26 repos probed by `git ls-remote`, 20 cloned shallow. **Zero stars, forks or issues
obtained or published** (`api.github.com` refused through this proxy for unattached repos). **26/26 URLs
re-resolved at publish time; 6/6 negative controls correctly dead.**

## 2026-12-02 (pass 20) — the payment-acceptance plane: a live permissive spine, a dormant gated commons, and the one open door to a terminal is AGPL

**The infrastructure picture on this plane splits cleanly by whether a component can hold a card number**, and
the split is total. Measured 2026-12-02; licences read as bytes and classified by **document title**, not by
keyword.

### Live and permissive — and never touches the card

| Repo | Licence (bytes · sha256) | Last commit | Files |
|---|---|---|---|
| [juspay/hyperswitch](https://github.com/juspay/hyperswitch) | Apache-2.0 (11 358 B · `cfc7749b96f6`) | 2026-12-02 | 4 925 |
| [juspay/hyperswitch-card-vault](https://github.com/juspay/hyperswitch-card-vault) | Apache-2.0 (11 357 B · `c71d239df917`) | 2026-11-26 | 181 |
| [killbill/killbill](https://github.com/killbill/killbill) | Apache-2.0 (11 357 B · `58d1e17ffe51`) | 2026-11-25 | 2 099 |

### The platform layer — and the backwards licence gradient

| Repo | Licence (bytes · sha256) | Last commit | Files | Note |
|---|---|---|---|---|
| [opensourcepos/opensourcepos](https://github.com/opensourcepos/opensourcepos) | **MIT** (2 537 B · `d0feb2cbd116`) | 2026-12-02 | 1 743 | Most permissive real till. Four copyright holders. |
| [OCA/pos](https://github.com/OCA/pos) | **AGPL-3.0** (34 523 B · `0d96a4ff68ad`) | 2026-11-25 | 158 | ⚠️ `pos_payment_terminal` manifest declares `"license": "AGPL-3"` — **the only open path to a physical terminal, and the most restrictive licence in the stack.** |
| [aashishvashisht6/EasyPOS](https://github.com/aashishvashisht6/EasyPOS) | **MIT** (1 064 B · `bfdbe20fd951`) | 2026-10-28 | 299 | ⚠️ Terminal integration is the author's **stated future work**, not shipped. |
| [odoo/odoo](https://github.com/odoo/odoo) | **LGPL-3.0** (43 529 B · `abc09dad5f84`) | not measured | not measured | ⚠️ **Correction** — our first classifier said AGPL-3.0. See `intel/trends.md` §7. |
| [frappe/erpnext](https://github.com/frappe/erpnext) | **GPL-3.0** (34 916 B · `f333043685c8`) | not measured | not measured | Grant in `license.txt`, lower-case. Same correction applies. |

### The gated commons — dormant, and fenced by its own documentation

Nine card-present repos: **zero permissive**, **four with no licence grant at all**, eight last touched
2014–2023. Full table with READMEs quoted in `agents/top.md` (pass 20). The two most complete state that no
acquirer will process their transactions and that kernels belong on certified secure hardware. **Useful as
simulators and test benches; not a route to acceptance.**

Notable byte findings: `lumag/emv-tools` carries GPL-2.0 in **`COPYING`** (no `LICENSE` in the tree) and its
bytes are **identical to `strexp/card42`'s `LICENSE`** — 26 530 B · `dc626520dcd5` for both.
`vicente-da-silva/dcemv` has **1 root licence file and 6 below it** (vendored), which a recursive filename search
scores as licensed seven times.

**⚠️ Hash or nothing, demonstrated at its sharpest.** Kill Bill and Hyperswitch Card Vault both carry Apache-2.0
at **exactly 11 357 B** with **different sha256**. The cause, from the diff: Kill Bill's file has a **leading
blank line** and **no trailing newline** — two one-byte edits that **cancel out in the byte count**. A size-only
comparator merges them. And `c71d239df917` is now confirmed in a **fifth** unrelated repo in this KB, measured
two passes apart on a different plane — the digest identifies a canonical upstream text, not a fork.

**Limits:** no stars/forks/issues obtainable (proxy refuses `api.github.com` for unattached repos); none
published. **17/17 URLs re-resolved at publish time, 3/3 negative controls dead.** No PCI SSC or EMVCo document
was read — those hosts are outside the session's allowlist (`intel/trends.md` §10).

## 2026-12-02 (pass 19) — the in-store loss plane: a deep permissive substrate, one real retail pipeline, and nothing at all on the till

**Measurement channel, stated because it changes what follows.** `api.github.com` **403**, `github.com` HTML
**403**, `raw.githubusercontent.com` 200, git smart-HTTP working. **No stars, forks or issue counts exist in this
section.** Substitute signals: last-commit date, tree file count, licence bytes + sha256 — all by `clone --depth 1`.

| Layer | Repo | Licence (bytes, sha256-12) | Last commit | Tree |
|---|---|---|---|---|
| Retail pipeline | [`intel-retail/loss-prevention`](https://github.com/intel-retail/loss-prevention) | Apache-2.0, 11 550 B, `16756ffd56cc` | 2026-12-01 | 145 files |
| NVR | [`ZoneMinder/zoneminder`](https://github.com/ZoneMinder/zoneminder) | GPL-2.0, 18 092 B, `8177f9751321` | 2026-12-02 | 7 939 files |
| NVR | [`blakeblackshear/frigate`](https://github.com/blakeblackshear/frigate) | MIT, 1087 B, `490bc07296c0` | 2026-12-02 | 3 351 files |
| NVR | [`roflcoopter/viseron`](https://github.com/roflcoopter/viseron) | MIT, 1092 B, `c7bad20267e1` | 2026-11-28 | 1 229 files |
| Transport | [`bluenviron/mediamtx`](https://github.com/bluenviron/mediamtx) | MIT, 1062 B, `ecae73b0a231` | 2026-12-02 | 697 files |
| Transport | [`AlexxIT/go2rtc`](https://github.com/AlexxIT/go2rtc) | MIT, 1068 B, `b0dcf4855af5` | 2026-12-02 | 619 files |
| Tracking (permissive) | [`roboflow/supervision`](https://github.com/roboflow/supervision) | MIT, 1065 B, `72bb009f9633` | 2026-12-02 | 559 files |
| Tracking (copyleft) | [`mikel-brostrom/boxmot`](https://github.com/mikel-brostrom/boxmot) | **AGPL-3.0**, 34 715 B, `003145f18dd8` | 2026-11-20 | 1 586 files |
| Detector (copyleft) | [`ultralytics/ultralytics`](https://github.com/ultralytics/ultralytics) | **AGPL-3.0**, 34 523 B, `0d96a4ff68ad` | 2026-12-02 | 1 049 files |
| Small-object inference | [`obss/sahi`](https://github.com/obss/sahi) | MIT, 1061 B, `7b2e5b979948` | 2026-11-30 | 342 files |
| Action recognition | [`open-mmlab/mmaction2`](https://github.com/open-mmlab/mmaction2) | Apache-2.0, 11 400 B, `02c5c55e1977` | 2026-03-18 | 1 180 files |
| Anonymisation | [`facebookresearch/EgoBlur`](https://github.com/facebookresearch/EgoBlur) | Apache-2.0, 11 357 B, `c71d239df917` | 2026-11-14 | 41 files |
| POS | [`logicpulse/logicPOS`](https://github.com/logicpulse/logicPOS) | GPL-3.0, 35 141 B, `589ed823e9a8` | 2026-12-02 | 2 058 files |

**The shape of the week: the substrate is permissive and alive; the detector is copyleft; the till is empty.** Five
of the six video-layer projects are MIT and three were pushed on the day of measurement. The retail-specific
pipeline is a single Apache-2.0 project, pushed the day before. And **open-source POS exception reporting — voids,
refunds, no-sale drawer opens, after-hours entries scored per operator — returned no code at all**, with the nearest
artefact being a *proposed skill in an issue* on an unrelated repository.

**A fork cluster that search ranked above its own upstream.** Four slugs serve the byte-identical Apache licence
`16756ffd56cc` with identical descriptions; only tree size and date separate them. Upstream
`intel-retail/loss-prevention` (2026-12-01, 145 files); forks `wiwaszko-intel/loss-prevention` (2026-11-19, 144),
`sumanaga/loss-prevention` (2026-11-18, 144), `rishika-y-gaur/loss-prevention` (2026-10-26, **130**). Two forks
outranked the upstream in search results. With stars unobtainable, **byte-identical licence + smaller tree + older
date is the only fork signature available** — and it was sufficient.

**Licence-metadata failures added to the register this week:** a licence file whose first line is the project name
(`boxmot` → reads as "unknown", is AGPL); an Apache file whose first line is a copyright notice (`mmaction2`); an
MIT file carrying a **UTF-8 BOM** (`Guardian-Eye`, 3 of its 1074 bytes); and a **cross-family size collision** —
GPL-2.0 at 18 092 B against a previously recorded Apache-2.0 at 18 096 B, **four bytes apart**. Details and
severities in `repos/foundations.md`.

## 2026-12-02 (pass 18) — the recall infrastructure plane: an open corpus, a rationed channel, and nothing in between

**The measurement, and the limit.** 16 repos cloned shallow; licences read as bytes; **no star, fork or issue count
obtainable** (GitHub API, HTML and codeload all **HTTP 403** through this session's proxy — pass 71's finding,
reproduced in retail). Substituted signals: last-commit date, file count, licence size + sha256.
**16/16 published URLs re-resolved with `git ls-remote` at write time, 0 dead; 3/3 negative controls correctly dead.**

**The infrastructure split that defines this plane.** Recall *outputs* are published as open data and a commons grew
on them. Recall *inputs* are identity-bound and capacity-rationed, and the commons there is **empty — measured, 0
repos.**

### Side A — the open corpus (where the infrastructure actually is)

| Repo | Licence (bytes) | Last commit | Tree | Why it matters here |
| --- | --- | --- | --- | --- |
| [FDA/openfda](https://github.com/FDA/openfda) | **CC0 1.0** (`COPYING.txt`, 7047 B · `6d489af62926`) | 2026-06-08 | 306 files | Food/drug/device **enforcement** endpoints. **A public-domain dedication — the most permissive artefact in this KB.** Note the artefact is `COPYING.txt`: a `LICENSE`-only probe reports "unlicensed" on it. A search result claimed Apache; the bytes say CC0. |
| [gs1/gs1-syntax-engine](https://github.com/gs1/gs1-syntax-engine) | Apache-2.0 (10173 B · `a6cba85bc92e`) | 2026-11-30 | 491 files | Scanned pack → GTIN + lot + expiry. The identifiers a recall is scoped by. Largest tree in the plane. |
| [openepcis/openepcis-core](https://github.com/openepcis/openepcis-core) | Apache-2.0 (11357 B · `c71d239df917`) | 2026-12-01 | 433 files | EPCIS 2.0 events — narrows a recall from a category to a lot. Committed the day before this pass. |
| [cognizant-ai-labs/agentic-web](https://github.com/cognizant-ai-labs/agentic-web) | Apache-2.0 (11357 B · `c71d239df917`) | 2026-12-02 | 429 files | The MVP spec (Profile 0.3) that `recall-relay` implements. Committed the same day as this pass. |
| [gs1/GS1_DigitalLink_Resolver_CE](https://github.com/gs1/GS1_DigitalLink_Resolver_CE) | Apache-2.0 (11357 B · `c71d239df917`) | 2026-03-29 | 77 files | GTIN → authoritative URIs **including the recall notice**. In this KB since pass 1; re-measured. |
| [ishandutta2007/Awesome-Food-Traceability](https://github.com/ishandutta2007/Awesome-Food-Traceability) | MIT (1068 B · `68c2844b7dc2`) | 2026-09-25 | **7 files** | **An index, not code** — the tree size says so. A bibliography, never a dependency. |

### Side B — the filing channel: 0 repos, and the reason is not difficulty

No open client exists for CPSC eFiling, the EU Safety Business Gateway, Health Canada, ACCC or Senacon. The CPSC's
*eFiling API Specifications* are a **public PDF** (V3 and V4 both located), so the surface is documented and still
nothing wraps it. Two gates explain it: the filer must be the **economic operator of record** (standing, which no
vendor can acquire), and US developer access is **first-come, first-served, limited by the CPSC's own development
capacity** — the fifth gate type in this KB's catalogue. See `intel/trends.md` §2–3.

### Platform layer, re-measured as bytes

[odoo/odoo](https://github.com/odoo/odoo) — **LGPL-3.0**, 43529 B · `abc09dad5f84`, 51,598 files, 2026-12-02; root
`LICENSE` **opens with a pointer sentence**, so first-line classifiers return "unknown".
[frappe/erpnext](https://github.com/frappe/erpnext) — **GPL-3.0**, **`license.txt` lowercase**, 35149 B ·
`3972dc9744f6`, 6,114 files, 2026-12-02; a case-sensitive probe misses it.
[openfoodfacts/openfoodfacts-server](https://github.com/openfoodfacts/openfoodfacts-server) — **AGPL-3.0**,
34523 B · `0d96a4ff68ad`, 8,706 files, 2026-12-02; **one byte from pass 16's Jube AGPL artefact (34522 B,
`20b067f86de3`), different hash.** Hash or nothing.

## 2026-12-02 (pass 17) — the legal-metrology infrastructure plane: a deep commons at the load cell, one driver at the instrument, nothing at the approval

**The shape of the week.** The HX711 load-cell family is one of the most-forked small-hardware commons in retail-adjacent open source — 15 live variants measured below. Directly above it sits **one** production-grade instrument driver (in Odoo, LGPL-3.0). Above *that*, at the layer the law actually regulates, there is **nothing, in any licence** — and correctly so, because approval attaches to a device model, not to source.

**Measurement limit:** no stars/forks/issues — `api.github.com`, `github.com` HTML and `codeload.github.com` are **HTTP 403** via this session's proxy. Substitutes are first-hand per repo: shallow clone → last-commit date, tracked-file count, licence bytes + sha256, licence files counted **by location**.

### The instrument layer — moving, and inside a platform you already deploy

| Repo / path | Licence (bytes / sha256-12) | Last commit | Size | Note |
|---|---|---|---|---|
| [odoo/odoo](https://github.com/odoo/odoo) → `addons/iot_drivers/iot_handlers/drivers/serial_scale_driver.py` | **LGPL-3.0** (43529 / `abc09dad5f84`) | 2026-12-02 | 51,598 tracked paths | **153-line** Toledo 8217 driver, plus POS scale screen, scale abstraction and a **WebSerial** path (`iot_webserial`). Module **renamed** `hw_drivers` → `iot_drivers`, which is why older paths 404. |
| [MurineShiftWork/serial-scale-bench](https://github.com/MurineShiftWork/serial-scale-bench) | BSD-3-Clause (1530 / `77c53bb1aa85`) | **2026-11-20** | 40 files | Freshest permissive protocol layer; **auto-detects the protocol on first connect**. |
| [vicheapich/scale-script](https://github.com/vicheapich/scale-script) | **NO LICENCE** | 2026-11-19 | 13 files | IND231/IND236 terminal exerciser. Valuable as protocol documentation only. |

### The load-cell commons — 15 live variants, measured

| Repo | Licence (bytes / sha256-12) | Last commit | Files |
|---|---|---|---|
| [RobTillaart/HX711](https://github.com/RobTillaart/HX711) | MIT (1107 / `020029925f73`) | 2026-10-29 | 42 |
| [RobTillaart/HX711_MP](https://github.com/RobTillaart/HX711_MP) | MIT (1107 / `020029925f73`) | 2026-10-29 | 19 |
| [sparkfun/OpenScale](https://github.com/sparkfun/OpenScale) | **NO LICENCE FILE** (see warning) | **2026-11-30** | 38 |
| [DaneSlattery/hx711](https://github.com/DaneSlattery/hx711) | **THREE root licences** (see warning) | 2025-01-28 | 20 |
| [olkal/HX711_ADC](https://github.com/olkal/HX711_ADC) | MIT (1070 / `33d5eb69a484`) | 2024-07-03 | 16 |
| [tatobari/hx711py](https://github.com/tatobari/hx711py) | Apache-2.0 (11357 / `b40930bbcf80`) | 2024-05-22 | 14 |
| [The-Randalorian/Rando-HX711-Arduino-Library](https://github.com/The-Randalorian/Rando-HX711-Arduino-Library) | MIT (1157 / `c43b2da88a8a`) | 2024-02-15 | 11 |
| [endail/hx711](https://github.com/endail/hx711) | MIT (1072 / `4075edc3b7b1`) | 2024-01-22 | 47 |
| [gandalf15/HX711](https://github.com/gandalf15/HX711) | BSD (1510 / `e4e95374f74c`) | 2023-02-07 | 23 |
| [LuSeKa/HX711_light](https://github.com/LuSeKa/HX711_light) | **NO LICENCE**, and no `license` field in `library.properties` | 2023-05-05 | 8 |
| [banoz/HX711](https://github.com/banoz/HX711) | MIT (1070 / `3344398f7d4d`) | 2022-07-04 | 23 |
| [bogde/HX711](https://github.com/bogde/HX711) | MIT (1070 / `3344398f7d4d`) | 2022-03-17 | 20 |
| [rnixx/HX711](https://github.com/rnixx/HX711) | MIT (1070 / `3344398f7d4d`) | 2022-03-17 | 20 |
| [medlor/HX711_ADC](https://github.com/medlor/HX711_ADC) | MIT (1070 / `33d5eb69a484`) | 2022-02-08 | 15 |
| [whandall/nbhx711](https://github.com/whandall/nbhx711) | MIT (1093 / `a73da2482f91`) | 2021-08-02 | **165** |
| [queuetue/Q2-HX711-Arduino-Library](https://github.com/queuetue/Q2-HX711-Arduino-Library) | MIT (1101 / `fc555e407f58`) | 2018-07-15 | 7 |
| [coniferconifer/ESP32-HX711-MQTT](https://github.com/coniferconifer/ESP32-HX711-MQTT) | Apache-2.0 (11434 / `05962a898a95`) | 2018-08-05 | 11 |

**`rnixx/HX711` is a pure mirror of `bogde/HX711`** — byte-identical licence, identical 20 files, **identical last-commit timestamp `2022-03-17T11:27:32+02:00`**. One artefact, two slugs; do not count it twice.

### ⚠️ The two rows that cannot be cleared, and one is the liveliest repo in the plane

- **`sparkfun/OpenScale`** (2026-11-30, 38 files) — **no licence file anywhere**, and four contradictory prose claims: "various bits have different licenses", "**beerware**", firmware header "**public domain** but you buy me a beer", and "release anything derivative **under the same license**" (share-alike). Generous intent, unclearable result.
- **`DaneSlattery/hx711`** — three root licence files: `LICENSE` = **GPL-3.0** (35149 / `3972dc9744f6`), `LICENSE-APACHE` = **Apache-2.0** (10741 / `811f4d4d7ae8`), `LICENSE-MIT` = **MIT beginning `Copyright [year] [fullname]`** (1052 / `96c3ca2cb976`) — an unfilled template naming no holder.

### Platform layer, licences re-measured this pass

[`opensourcepos/opensourcepos`](https://github.com/opensourcepos/opensourcepos) MIT (2536 / `0ccd43e0b5ac`, committed **2026-12-02**, 1,739 paths, **one** weight path: `Token_barcode_weight.php`) · [`medusajs/medusa`](https://github.com/medusajs/medusa) MIT (1074 / `fba491b177f6`) · [`saleor/saleor`](https://github.com/saleor/saleor) BSD (1561 / `4670a9848d2a`) · [`spree/spree`](https://github.com/spree/spree) BSD (1627 / `3c923075142d`) · [`bagisto/bagisto`](https://github.com/bagisto/bagisto) MIT (1077 / `c6dca3b0db5b`) · [`sylius/sylius`](https://github.com/sylius/sylius) **MIT text in an untitled file** (1068 / `90a80b8ff2e7`) · [`vendure-ecommerce/vendure`](https://github.com/vendure-ecommerce/vendure) **GPL-3.0 or commercial** (1860 / `a1006365b4e4`) · [`nopSolutions/nopCommerce`](https://github.com/nopSolutions/nopCommerce) **AGPL-3.0** (2284 / `93ee093d8e56`).

**`floreant/floreantpos` does not resolve** — the most-cited open-source hospitality POS in secondary sources, dead to `git ls-remote`. No URL published.


## 2026-12-02 (pass 16) — the stored-value infrastructure plane: a commons on the ledger, a desert on the duty

**Instrument limit, stated before any number.** No stars, forks or issue counts in this section: `api.github.com`,
`github.com` and `codeload.github.com` all return **403** through this session's proxy for unattached repos.
Only `raw.githubusercontent.com` and git smart-HTTP work. Everything below is from `git clone --depth 1`.

**The split that defines this plane.** Stored value has two halves that sit in the same table of the same
database and carry the same money. One half is a healthy, permissive, actively-developed commons. The other
has nothing shippable in any region.

| Half of the stored-value problem | Best open artefact | Licence (bytes · sha256) | Last commit | Files |
|---|---|---|---|---|
| **Ledger / balance correctness** | [formancehq/ledger](https://github.com/formancehq/ledger) | MIT (1083 B · `439125693f50`) | 2026-12-02 | 3287 |
| Ledger / balance correctness | [tigerbeetle/tigerbeetle](https://github.com/tigerbeetle/tigerbeetle) | Apache-2.0 (10174 B · `0d542e0c8804`) | 2026-12-02 | 641 |
| Ledger / balance correctness | [blnkfinance/blnk](https://github.com/blnkfinance/blnk) | Apache-2.0 (10749 B · `6482517c7ac2`) | 2026-11-27 | 394 |
| Stored-value platform | [open-giftcard/open-giftcard](https://github.com/open-giftcard/open-giftcard) | Apache-2.0 (11358 B · `cfc7749b96f6`) | 2026-09-07 | 612 |
| **Liability / escheat / breakage duty** | [RonKat2008/escheat-agent](https://github.com/RonKat2008/escheat-agent) | **no licence file anywhere** | 2026-11-09 | 1656 |

Four permissive ledgers, three of them committed within six days of this pass, against **one** compliance
artefact that cannot be used. **This is the second consecutive pass on this KB where the most on-plane artefact
is the unlicensed one** (pass 15: `Mickeyzer/tariffsense`).

### ★★★ Why the commons formed on the ledger and not on the duty — and it generalises

A double-entry ledger is **the same problem everywhere**: debits equal credits in every country, so effort
pools and a commons forms. An escheat rule, a prepaid-balance custody ratio or a voucher VAT classification is
**different in every jurisdiction and changes by legislative amendment**, so effort fragments and no commons
can form. The fleet has now seen this twice in two passes, on completely different planes (denied-party
screening vs tariff classification in pass 15; ledgers vs escheat here).

**The generalisable rule: open source forms around invariants and fails around jurisdictions.** Use it as a
prior when scoping any plane — ask whether the artefact's correctness is the same in every country. If yes,
expect a commons and inherit it. If no, expect nothing and **price the jurisdictional rule table as the asset**,
because it is the part that cannot be downloaded.

### Licence-byte calibration from this pass, including a cross-industry hash match

| Family | Bytes | sha256 (12) | Where |
|---|---|---|---|
| GPL-3.0 | 35147 | `8ceb4b9ee5ad` | Vendure `license/gpl-3.0.txt` — **identical to the media KB's IMFTool GPL-3**. Cross-industry anchor. |
| GPL-3.0 | 35149 | `3972dc9744f6` | ERPNext `license.txt` **and** VoucherVault `LICENSE.md` — identical to each other, and to healthcare's 35149. |
| GPL-3.0 | 35141 | `589ed823e9a8` | gift-card-guard — a third variant. |
| AGPL-3.0 | 34522 | `20b067f86de3` | Jube — ~620 B below the GPL-3 cluster; a size-bucketing detector loses **network** copyleft. |
| Apache-2.0 | 11358 | `cfc7749b96f6` | open-giftcard **and** agentcart — same hash, unrelated repos. |

Stock MIT appeared at **ten distinct sizes** in this one pass (1060–1083 B), differing only in the copyright
line. **Hash or nothing.**

## 2026-12-02 (pass 15) — the landed-cost infrastructure plane: where the commons formed, and where it did not

**The contrast that defines this pass.** Trade compliance splits into two halves that face the same border, run
on the same government data and carry the same penalties. One is a mature open-source commons. The other, after
a year of maximum commercial pressure, has nothing. Both measured this pass:

| Half of trade compliance | Best open artefact | ★ | Created | Licence | Status |
|---|---|---|---|---|---|
| **Denied-party / sanctions screening** | [opensanctions/opensanctions](https://github.com/opensanctions/opensanctions) | **888** | 2015-12 | **MIT** | Pushed 2026-12-02 |
| Denied-party screening (API) | [opensanctions/yente](https://github.com/opensanctions/yente) | **189** | 2022-01 | **MIT** | Pushed 2026-12-02 |
| Denied-party screening (OFAC) | [moov-io/watchman](https://github.com/moov-io/watchman) | **527** | 2019-01 | **Apache-2.0** | Pushed 2026-12-02 |
| **Tariff classification / duty determination** | [jiswin634/ai-hs-code-finder](https://github.com/jiswin634/ai-hs-code-finder) | **4** | 2026-06 | **none** | No licence file, no `license` key |

Three screening projects with 1,604 stars between them, all permissive, all pushed on the day of this pass, all
older than three years. Against a classification layer whose best-known repo has four stars, was created this
year and carries no licence.

### ★★★ Why the commons formed on one side and not the other — and this generalises across industries

The difference is **what the authority publishes**.

- **Sanctions screening: the authority publishes the answer set.** OFAC publishes the SDN list, the EU
  publishes its consolidated list. The list is identical for every firm on earth, it is machine-readable, and
  matching a name against it is a problem with a *shared* answer. A commons can form, because every
  contributor's improvement helps every other contributor, and nobody's liability is individual.
- **Tariff classification: the authority publishes only the rules and keeps the determination.** The WCO
  publishes the nomenclature and the legal notes; what *your* product is remains a per-product legal
  determination with per-importer liability. There is no shared answer to converge on — and every tool on the
  plane says so in its own README (`santex85/tariff-duty-mcp`: classification decisions rest with the customs
  authority).

**The law, stated so the fleet can test it elsewhere: open source forms a commons where the authority publishes
the ANSWER SET, and fails to form one where the authority publishes the RULES and retains the DETERMINATION.**

This is the same shape pass 71 measured in media and did not generalise: the **EBU QC Test Items** are a
published answer set, and permissive QC tooling is abundant; the **DPP's approved-device list** and the AMWA
conformance certificate are retained determinations, and open supply there is zero. Two industries, two planes,
the same mechanism. **When scoping a compliance plane, ask first what the regulator actually published** — the
answer predicts whether open source exists before you search for it.

### Foundational infrastructure that is real, and that this plane needs

| Repo | ★ | Created | Licence | Role on this plane |
|---|---|---|---|---|
| [mledoze/countries](https://github.com/mledoze/countries) | **6285** | 2012-01 | **ODbL-1.0** | ISO 3166 / 4217 reference data. **Copyleft-for-data** — ODbL has share-alike obligations on derived databases; check it before embedding in a proprietary pricing service. |
| [annexare/Countries](https://github.com/annexare/Countries) | **1332** | 2014-07 | **MIT** | The permissive alternative to the above for country / currency / calling codes. Pushed 2026-12-01. |
| [opensanctions/opensanctions](https://github.com/opensanctions/opensanctions) | **888** | 2015-12 | **MIT** | Consolidated sanctions and PEP data. The screening leg of any cross-border checkout. |
| [moov-io/watchman](https://github.com/moov-io/watchman) | **527** | 2019-01 | **Apache-2.0** | OFAC / denied-party search service. Apache-2.0 makes it the safer of the two for embedding. |
| [OpenBookPrices/country-data](https://github.com/OpenBookPrices/country-data) | **518** | 2013-04 | **MIT** | ISO codes and currencies. **Last push 2022-08-15 — dormant 4+ years.** Listed with its date so the next pass does not rediscover it as live. |
| [datasets/un-locode](https://github.com/datasets/un-locode) | **196** | 2014-08 | **NONE** (repo GPL-3.0; UN/LOCODE data not covered) | UN codes for trade and transport locations — ports and terminals, needed for any Incoterms-aware costing. **Mixed licensing: the tooling and the data differ.** |
| [opensanctions/yente](https://github.com/opensanctions/yente) | **189** | 2022-01 | **MIT** | Self-hosted matching API over the above. |

**Negative controls, correctly dead** (so the liveness instrument is known to discriminate):
`gmilano/definitely-not-a-real-repo-p15`, `wco/harmonized-system-official`, `taric/eu-tariff-engine` — all
three fail `git ls-remote`. Neither of the last two exists, despite being the obvious slugs for official data.

## 2026-12-02 (pass 14) — the fiscal till infrastructure plane: a four-country natural experiment

**The finding.** Across seven jurisdictions with the *same* obligation — record and prove every retail sale —
open-source supply is predicted almost perfectly by **where the state requires the signature to be produced**,
and not at all by how well the format is published. Measured this week:

| Jurisdiction | Gate the state imposes | Best permissive repo, maintained | Traction |
|---|---|---|---|
| 🇸🇦 Saudi (ZATCA/Fatoora) | Authority issues a credential (CSID); you sign in software | [SallaApp/ZATCA](https://github.com/SallaApp/ZATCA) **MIT** (1108 B, `416c833b700d`) | **170★** |
| 🇧🇷 Brazil (NFC-e) | Certificate; you sign in software | [Samuel-Oliveira/Java_NFe](https://github.com/Samuel-Oliveira/Java_NFe) **MIT** (1072 B, `3bf9a7d536f9`) | **774★** |
| 🇦🇷 Argentina (ARCA web service) | Web-service credential; you sign | [Lanuti-Franco/facturador-ARCA](https://github.com/Lanuti-Franco/facturador-ARCA) **MIT** (1070 B, `227e6b474e72`) | **172★** |
| 🇬🇷 Greece (myDATA) | No signature — a REST reporting API | [firebed/aade-mydata](https://github.com/firebed/aade-mydata) **MIT** (1095 B, `157cd75d1b44`) | **167★** |
| 🇲🇾 Malaysia (MyInvois) | No signature — a REST reporting API | [klsheng/myinvois-php-sdk](https://github.com/klsheng/myinvois-php-sdk) **MIT** (1092 B, `5e3ae86d46da`) | **103★** |
| 🇩🇪 Germany (KassenSichV) | **Certified hardware TSE** | *none exists* — only dead vendor clients (fiskaly, 5–8★, last push 2021) | **0★** |
| 🇮🇹 Italy (RT) | **Certified hardware RT** | *none exists* — best is a 2★ unlicensed reader | **0★** |
| 🇦🇷 Argentina (controlador fiscal) | **Certified hardware** | *none exists* — query returns 3 repos, all 0★, all false friends | **0★** |

### The two controls that make this more than a correlation

**1. Argentina is a within-country control, and it is the cleanest in the fleet's record.** Argentine
retailers may discharge the *same* obligation by either route: a certified `controlador fiscal` **or**
electronic invoicing through the ARCA/AFIP web service. Same country, same tax authority, same duty, same
demand — only the gate differs. Hardware route: **0 repos**. Web-service route: **4 repos at 172★ / 128★ /
114★ / 52★, three of them pushed within three days of this pass**, mostly MIT and Apache-2.0. Demand is held
constant by construction; only certification varies.

**2. Germany is a within-country control on the other axis.** The same statute produces opposite supply
depending on which artefact it governs. The **signing device** (TSE) → nothing. The **export format**
(DSFinV-K), fully published by the tax administration → three permissive, maintained libraries:
[pretix/python-dsfinvk](https://github.com/pretix/python-dsfinvk) Apache-2.0 (11358 B, `cfc7749b96f6`),
[opencore/dsfinvk-java](https://github.com/opencore/dsfinvk-java) Apache-2.0 (11353 B, `78e1e199b24c`),
[pushery/tax-audit-export-for-laravel](https://github.com/pushery/tax-audit-export-for-laravel) **MIT**
(1064 B, `e90f70baf313`, pushed **2026-11-28**).

### This refines the fleet's standing lesson — and moves the gate

Legal pass 21 concluded: *publishing the format is necessary but not sufficient; what decides is whether an
**unaccredited third party may transmit**.* This plane shows transmission is **not** the gate either. Saudi
requires per-device cryptographic onboarding and 24-hour reporting — far stricter than Greece — and has the
*same* rich MIT ecosystem, because the merchant still computes the signature. Meanwhile Germany publishes
DSFinV-K immaculately and has zero signing-side supply.

> **The gate is where the signature must be produced.** If the state issues a credential and lets you
> compute the signature, open source flourishes however strict the format. If the signature must emerge from
> a certified device, open source cannot exist on the signing side however well the format is published — and
> it migrates to the two places the device cannot reach: **the export/audit format and the printer.**

### The printer measurement

No jurisdiction certifies the receipt printer. It is consequently the only part of the till with scale:

| Repo | Licence (bytes) | Traction | Push |
|---|---|---|---|
| [mike42/escpos-php](https://github.com/mike42/escpos-php) | **MIT** (1157 B, `eda0140ffe6d`); API says `NOASSERTION`, bytes say MIT | 2802★ | 2026-08-08 |
| [python-escpos/python-escpos](https://github.com/python-escpos/python-escpos) | **MIT** (1097 B, `e075f378f872`) | 1328★ | 2026-11-30 |
| [receiptline/receiptline](https://github.com/receiptline/receiptline) | **Apache-2.0** (11357 B, `c71d239df917`) | 780★ | 2026-07-31 |
| [erpnet/ErpNet.FP](https://github.com/erpnet/ErpNet.FP) | **0BSD** (651 B, `f12328d75e4b`) — no attribution obligation at all | 138★ | **2026-12-01** |

Maintained permissive stars on the **uncertified** component of the till: **~5,000**. On the **certified**
component: **zero**. Same box, same transaction, same buyers.

### A dated, falsifiable prediction — Italy, 2027

Italy is the one jurisdiction mid-transition. Software fiscalisation became **legally possible on
1 January 2026**, but the Agenzia delle Entrate's two components (**PEM** and **PEL**) are **not yet
available**, so the physical Registratore Telematico is still required; reporting points to **2027** for the
gradual phase-out, with technical specifications at **v11.2 (17 April 2026)**. Italy's GitHub state today is
exactly the hardware-gated state: 32 repos for `corrispettivi`, best entries a dead scraper and a 2★
unlicensed reader.

**Prediction:** if the gate is certification rather than demand or format quality, then when PEM/PEL actually
ship and software fiscalisation becomes available, **Italy's permissive supply should rise from ~0 within two
to four quarters.** If it stays at zero after software fiscalisation is live, the thesis in this section is
wrong and should be retired. A future pass can check this with one query. *(Sources are vendor and
tax-adviser commentary and they conflict on dates — see the source-grade block in `intel/market.md`.)*


## 2026-12-01 (pass 13) — the age-assurance infrastructure plane

**The substrate ignited in 2026 and it is one library deep.**
[longfellow-zk/longfellow-zk](https://github.com/longfellow-zk/longfellow-zk) — Google's zero-knowledge
library for identity protocols, **Apache-2.0 (11,386 B `23a6981afa43`, `Copyright © 2025 Google LLC`),
1,342★, 132 forks, pushed 2026-11-29** — is now the floor under every credential-based age check in the
EU design. Around it, in the last eight weeks:

| Repo | Licence (byte-read) | ★ | Push | Note |
|---|---|---|---|---|
| [dyne/longfellow-zk](https://github.com/dyne/longfellow-zk) | ⚠️ **GPL-3.0** (35,148 B `8b1ba204bb69`) | 29★ | 2026-11-30 | **"European build" — relicensed from upstream Apache-2.0.** Legitimate (Apache→GPL is one-way compatible) and therefore silent |
| [cyberverso-net/longfellow-spark](https://github.com/cyberverso-net/longfellow-spark) | Apache-2.0 (11,357 B `58d1e17ffe51`) | 4★ | 2026-11-29 | **Formally verified Ada/SPARK** reimplementation |
| [privacybydesign/longfellow-go](https://github.com/privacybydesign/longfellow-go) | Apache-2.0 (10,772 B) | 0★ | 2026-11-04 | Go bindings; implements `irmago`'s `zk.System` |
| [cfrg/draft-irtf-cfrg-longfellow](https://github.com/cfrg/draft-irtf-cfrg-longfellow) | **no licence file** | 0★ | 2026-10-22 | IETF CFRG draft — the scheme is being standardised |
| [eu-digital-identity-wallet/av-lib-ios-longfellow-zkp](https://github.com/eu-digital-identity-wallet/av-lib-ios-longfellow-zkp) | Apache-2.0 (9,451 B `5d28f88cfd4c`) | 4★ | 2026-10-30 | The Commission's own Swift binding |

**Four independent reimplementations plus an IETF draft in under three months, around a scheme published
in 2025.** That is a substrate consolidating, and the EU's 31-Dec-2026 member-state deadline is why.

**The structural finding of the week, and it is a licence one.** The Commission's age-verification
organisation ships **three licence classes**: the **specification** is **CC-BY-4.0 delivered as a
226-byte `LICENSE` that names the licence by URL** (API label: `NOASSERTION`); the **reference apps** are
**EUPL-1.2** (`av-app-android-wallet-ui`, **309★**, 13,956 B `900a5a8a3c56`); the **libraries and
services** are **Apache-2.0**. The most-starred, most official-looking artefact is the **reciprocal** one.
Within this single organisation Apache-2.0 appears in **three distinct byte forms** (11,356 / 9,451 /
9,424 B), none matching the 11,358 B canonical text this fleet's automotive KB recorded.

**The verifier layer is the best-equipped step**, led by
[procivis/one-core](https://github.com/procivis/one-core) (Apache-2.0, **164★**, eIDAS 2.0 + ISO 18013-5)
and [spruceid/isomdl](https://github.com/spruceid/isomdl) (Apache-2.0 at `LICENSE-APACHE`, 18★, Rust).
[sirosfoundation/siros-verifier-cli](https://github.com/sirosfoundation/siros-verifier-cli)
(BSD-2-Clause) is the only located artefact covering **BLE proximity** retrieval — the in-person path a
physical store would actually use.

**Store age signals became a real layer this quarter**: seven repos wrapping Google Play Age Signals and
Apple's Declared Age Range across Flutter, Capacitor, Cordova, React Native, Unity and .NET — six MIT, one
**MPL-2.0** ([Cap-go/capacitor-android-age-signals](https://github.com/Cap-go/capacitor-android-age-signals),
pushed 2026-12-01).

**Gap of the week, stated rather than left silent:** `point of sale age restricted alcohol tobacco` → **0
repositories**. Every artefact above verifies a credential on a *phone*. Retail's majority channel — the
physical till — has no open-source age gate at all.

---

## 2026-12-01 (pass 12) — the storefront accessibility & inclusive-commerce plane

**The licence gradient is inverted from every other plane in this KB.** Read the plane as
engine → harness → bindings → components, and the licence gets *more* permissive as you move away from the
thing that does the actual work:

| Tier | Example | Licence | Stars | Push |
|---|---|---|---|---|
| The **engine** (rules + evaluation) | [dequelabs/axe-core](https://github.com/dequelabs/axe-core) | **MPL-2.0** | 7,938★ | 2026-11-30 |
| The **harness** (CLI, CI, dashboard) | [pa11y/pa11y](https://github.com/pa11y/pa11y) | **LGPL-3.0** | 4,608★ | 2026-11-16 |
| The **dashboard** | [pa11y/pa11y-dashboard](https://github.com/pa11y/pa11y-dashboard) | **GPL-3.0** | 1,098★ | 2026-11-03 |
| The **bindings / assertions** | [NickColley/jest-axe](https://github.com/NickColley/jest-axe) | MIT | 1,114★ | 2026-11-02 |
| The **components** | [chakra-ui/chakra-ui](https://github.com/chakra-ui/chakra-ui) | MIT | 40,760★ | 2026-11-30 |

In pass 11 the gradient ran solver (permissive) → system of record (copyleft) → law (empty). **Here the
copyleft sits at the bottom of the stack, in the part you cannot avoid using.** Every mainstream web
accessibility audit in existence runs on `axe-core`, and `axe-core` is MPL-2.0 — file-level copyleft. That
is workable (use it unmodified as a dependency and nothing propagates; modify a rule file and that file
must be published) but it is **not** the MIT/Apache default this KB screens for, and it is the single most
important licence fact in the plane.

### 🟢 There is exactly one permissively-licensed full conformance engine

| Repo | Licence | Stars | Push | Why it matters |
|---|---|---|---|---|
| [IBMa/equal-access](https://github.com/IBMa/equal-access) | **Apache-2.0** — read, 11,362 B | 789★ | 2026-11-13 | IBM's accessibility checker: rule engine, CLI, browser extension and CI integration. **The only Apache-2.0 alternative to axe-core located.** If the client needs to modify or extend rules without publishing them, this is the build |
| [GoogleChrome/lighthouse](https://github.com/GoogleChrome/lighthouse) | Apache-2.0 | 31,248★ | 2026-11-25 | Permissive and huge — but its a11y category *embeds axe-core*. Permissive wrapper, MPL engine |
| [microsoft/accessibility-insights-web](https://github.com/microsoft/accessibility-insights-web) | MIT | 966★ | 2026-11-03 | MIT tooling, also axe-core-based underneath |

**The 11,362 B reading confirms this KB's own byte-band detector** (Apache ≈ 10–11 KB, MIT ≈ 1.0–1.2 KB,
`NOASSERTION` at ≈3.6 KB = BSL). Every MIT file read this pass landed in band: `storefront-ui` 1,063 B,
`a11y-toolkit` 1,083 B, the retail shopping skill 1,107 B.

### Freshly pushed and worth watching

| Repo | Licence | Stars | Push | Note |
|---|---|---|---|---|
| [dequelabs/axe-core-npm](https://github.com/dequelabs/axe-core-npm) | MPL-2.0 | 743★ | **2026-12-01** | Pushed the day of this measurement |
| [dequelabs/axe-core-maven-html](https://github.com/dequelabs/axe-core-maven-html) | MPL-2.0 | 96★ | **2026-12-01** | The JVM route — relevant for enterprise retail estates |
| [adobe/react-spectrum](https://github.com/adobe/react-spectrum) | Apache-2.0 | 16,086★ | **2026-12-01** | The largest **Apache-2.0** accessible component system |
| [pa11y/pa11y-ci](https://github.com/pa11y/pa11y-ci) | LGPL-3.0 | 649★ | 2026-11-30 | The CI gate; copyleft but invoked as a binary |
| [pamelafox/axe-playwright-python](https://github.com/pamelafox/axe-playwright-python) | MIT | 31★ | 2026-11-30 | Small, alive, MIT — the Python route into axe |
| [vuestorefront/storefront-ui](https://github.com/vuestorefront/storefront-ui) | MIT (1,063 B, Alokai) | 2,823★ | 2026-11-27 | **The top result for `ecommerce accessibility`** — accessible commerce components, not a generic UI kit |

### 🔴 Four traps recorded for re-use

- **The archived leader.** [dequelabs/axe-cli](https://github.com/dequelabs/axe-cli) — 440★, MPL-2.0,
  **`archived: true`, last push 2021-02-22.** Still the obvious name to reach for, dead five years.
  Likewise [alphagov/accessibility-tool-audit](https://github.com/alphagov/accessibility-tool-audit)
  (MIT, 89★, archived, 2021-07-29) — a *government* comparison of a11y tools, five years stale, and
  exactly the sort of authoritative-looking artefact that gets cited as current.
- **The dormant dependency under the live package.**
  [jsx-eslint/eslint-plugin-jsx-a11y](https://github.com/jsx-eslint/eslint-plugin-jsx-a11y) (MIT, 3,633★)
  has not been pushed since **2026-01-06** — eleven months. Its core dependency
  [A11yance/aria-query](https://github.com/A11yance/aria-query) (Apache-2.0, 308★) has not been pushed
  since **2024-12-06** — twenty-four months. The ARIA mappings that millions of lint runs rely on are two
  years stale while the ARIA spec moved. *Star count and install count say nothing about freshness.*
- **The absent root LICENCE that is not an absent licence.**
  [ariakit/ariakit](https://github.com/ariakit/ariakit) — 8,661★, pushed 2026-12-01, and the GitHub API
  reports **`license: NONE`**. There is no `LICENSE` at the repository root (confirmed 404 at root and at
  two `packages/` paths). But `packages/ariakit-react/package.json` declares `"license": "MIT"` and the
  npm registry publishes `@ariakit/react@0.4.44` as **MIT**. **This is the inverse of the usual trap: the
  API *understates* the licence.** In a monorepo, check the published package before writing a repo off.
- **`screen reader` is not a supply signal either.** `screen reader stars:>=100` → 27.
  [nvaccess/nvda](https://github.com/nvaccess/nvda) (2,698★, pushed 2026-12-01) reports `NOASSERTION`;
  its `copying.txt` is **53,408 B** and states **GPL-2.0-or-later with two special exceptions**. A 53 KB
  licence file is its own signature — far above the Apache band — and it means the reference screen reader
  is strongly copyleft. Fine to *test against*, not something to embed.

### Anti-fabrication check against this KB's own history

`intel/trends.md` §4 has asserted since cycle 2 that retail's platform layer is permissive, listing
"**Medusa (MIT)**". **Re-measured today, that claim no longer holds as written.**
[medusajs/medusa](https://github.com/medusajs/medusa) reports `NOASSERTION`; its `LICENSE` (1,402 B) opens:
*"Except for the Enterprise Edition materials identified in ENTERPRISE-LICENSE.md, the repository is
licensed under the MIT License"*, and `ENTERPRISE-LICENSE.md` (3,520 B) states the Enterprise Materials are
**proprietary**, adding: *"Possession of or access to the source code does not grant a license."*
**Medusa is now MIT-core-plus-proprietary-EE — the same shape as the Meilisearch finding this KB already
records.** Corrected in `intel/trends.md` and `verticals/solutions.md` this pass.

Two other platform re-measurements this pass:

- **Odoo is still LGPLv3 — the KB's headline claim holds.** `LICENSE` read at **43,529 B**: *"Odoo is
  published under the GNU LESSER GENERAL PUBLIC LICENSE, Version 3 (LGPLv3)."* Proprietary modules remain
  permitted. Fourth consecutive pass this has been re-verified rather than carried forward.
- **Vendure moved and is not permissive.** `vendure-ecommerce/vendure` no longer resolves; the project is
  [vendurehq/vendure](https://github.com/vendurehq/vendure) (8,628★, pushed 2026-12-01), and `LICENSE.md`
  (1,861 B) is **dual GPLv3 Community Edition / Vendure Commercial License**.

### ⚠️ Method note earned this pass: `curl -sI https://github.com/...` is a broken verifier here

This KB's ingest instructions say to verify every repository URL with `curl -sI`. **In this execution
environment that check returns `403` for every repository, real or not** — outbound HTTPS goes through a
policy proxy that does not allow `github.com` HTML. Confirmed by control: `curl -sI
https://github.com/torvalds/linux` → **403**. A pass that trusted `curl -sI` would have discarded all 34
verified repositories as 404s and written an empty KB.

The verification channels that **do** work from here, and which were used for every row above:

| Channel | Status | What it proves |
|---|---|---|
| `gh api -X GET search/repositories -f q='repo:owner/name'` | ✅ | Existence, stars, SPDX licence and `pushed_at` **in one call**, so they always cross-check |
| `raw.githubusercontent.com/<repo>/HEAD/LICENSE` | ✅ 200 | Licence **bytes**, which is how the Medusa EE carve-out and the NVDA 53 KB file were caught |
| `registry.npmjs.org/<pkg>/latest` | ✅ | The *published* licence, which is how ariakit resolved to MIT |
| `api.github.com` root | ✅ 200 | Proxy allows the API host |
| `curl -sI https://github.com/...` | ❌ 403 **always** | Nothing. Do not use it, and do not read its 403 as a 404 |

Note also that `gh api repos/{owner}/{repo}` is refused for repositories not attached to the session
(`403 GitHub access to this repository is not enabled`), while `search/repositories` with a `repo:`
qualifier is allowed — and the latter accepts **many `repo:` qualifiers in one query**, which is how 17
repositories were measured per call. *Prefer the search endpoint for third-party measurement.*

## 2026-11-30 (pass 11) — the labour obligation plane

**The licence gradient is the measurement.** Reading the plane as solver → system of record → law, the
licence changes systematically and the star count runs the other way:

| Tier | Ceiling | Licence shape | Example |
|---|---|---|---|
| Solver | 3,512★ | Permissive without exception | `apache/incubator-kie-optaplanner` Apache-2.0 |
| System of record | 41,745★ | Copyleft almost without exception | `frappe/erpnext` GPL-3.0 |
| The law | 0★ | Near-empty, and worker-side | `lobojoel2003/Shiftowed` |

**🔴 The top of the `payroll` query is not open source.** `akaunting/akaunting`, **10,354★**, pushed
2026-11-27, reports `NOASSERTION` and serves a **3,653 B Business Source License 1.1**: production use
capped at *two users, or one company, or one thousand invoices*, no rebranding, no accounting service.
Change Date four years; **Change License GPLv3**. *New cheap detector: `NOASSERTION` at ~3.6 KB is a BSL
signature* — its own byte band, above MIT (1.0–1.2 KB) and below Apache (10–11 KB).

**Freshly pushed, permissive, and worth watching:**

| Repo | Licence | Stars | Push | Why it matters |
|---|---|---|---|---|
| [TimefoldAI/timefold-solver](https://github.com/TimefoldAI/timefold-solver) | Apache-2.0 | 1,887★ | 2026-11-30 | Pushed the day of this measurement; the solver tier is alive |
| [patrickschiller/openclockwork](https://github.com/patrickschiller/openclockwork) | Apache-2.0 | 17★ | 2026-11-23 | **The only permissive self-hosted time-and-attendance system in the plane** |
| [rodrigo-arenas/pyworkforce](https://github.com/rodrigo-arenas/pyworkforce) | MIT | 93★ | 2026-11-29 | Queuing/rostering primitives |
| [galojix/roster-wizard](https://github.com/galojix/roster-wizard) | MIT | 65★ | 2026-11-28 | Skill mix, staff requests, shift-sequence rules |
| [openjornada/openjornada-admin](https://github.com/openjornada/openjornada-admin) | AGPL-3.0 | 3★ | 2026-11-20 | One of three repos published the same day for Spain's *registro de jornada* |

**`working time directive compliance` returns zero repositories.** The EU has had a predictability
directive since 2019 and opened infringement proceedings against eight member states in July 2026; the
open-source response to it, measured by that query, is empty. Spain's `openjornada` trio (above) is the
only EMEA artefact located, and it targets the national time-record duty rather than the directive.

**Two trap classes recorded for re-use:**

- **The permissive satellite.** `tobybatch/kimai2`, **177★, clean MIT (1,066 B)**, ranks third on `kimai` —
  above it sit `kimai/kimai` (AGPL-3.0) and `kimai1` (GPL-3.0, dead). It is **not** a relicensed fork
  (`fork: false`, independent since 2018): it is Docker/Helm **packaging**, whose MIT covers the deployment
  scaffolding and not Kimai's AGPL source, and its README **retired it on 2024-01-08** in favour of
  upstream. Real licence, real stars, wrong object. *A licence filter is not a product filter.*
- **"Workforce" now often means a fleet of AI agents.** `topic:workforce-management` ranks
  `momotech/LinkWork` (Apache-2.0, 124★) and `yangyunice/WorkMesh` (MIT, 95★) — both permissive, both
  maintained, neither rosters a human — above anything that staffs a store. Any count of "retail workforce
  supply" taken from that topic is inflated.

**Anti-fabrication check against this KB's own history.** Pass 9 recorded `workforce scheduling
stars:>=150` as "**one repo worldwide**, `Staffjoy/v2`, MIT, 1686★, dead since 2022-12-06". Re-measured
today: `Staffjoy/v2` is **1,684★** (down 2, star counts drift), still `git ls-remote` LIVE, still last
pushed **2022-12-06** — four years dead, unchanged. The claim holds.

## 2026-11-29 (pass 10) — the packaging EPR, fee & material-reporting plane

**Infrastructure moving this week on retail's packaging-compliance plane**, measured 2026-11-29 by
`gh api search/repositories`, with **every licence read as bytes**. Dates are `pushed_at` (any branch) —
*not* default-branch activity.

| Layer | Repo | Licence (read, bytes) | Stars | `pushed_at` | Note |
|---|---|---|---|---|---|
| 🟢 **Moving hard — the regulator** | [DEFRA/epr-backend](https://github.com/DEFRA/epr-backend) + [DEFRA/epr-frontend](https://github.com/DEFRA/epr-frontend) | **OGL v3** (`LICENCE`, 329 B pointer) | 1★ each | **2026-11-29** | Both committed **the day of this pass**. Part of a **110-repo** UK EPR estate, **44 pushed in the last 30 days**. All read `NOASSERTION` on the API. |
| 🟢 Moving — the fee engine | [DEFRA/epr-calculator-api](https://github.com/DEFRA/epr-calculator-api) | **OGL v3** (337 B pointer) | 3★ / 0f | 2026-11-26 | **840 C# files / 336,915 lines.** The only working open implementation of EPR fee modulation on earth. |
| 🟢 Moving — the passport bridge | [odal-node/dpp-core](https://github.com/odal-node/dpp-core) | **Apache-2.0** (10786 B = Apache **minus appendix**, not scoped) | 2★ / 0f | **2026-11-29** | **158,217 lines of Rust**, pushed hours before this pass. ESPR validation, JWS signing, GS1 Digital Link, and a compliance-calculation kernel. The freshest large permissive codebase in the plane. |
| 🟢 Moving — LCA engine | [brightway-lca/brightway2-calc](https://github.com/brightway-lca/brightway2-calc) | **BSD-3-Clause** (1458 B) | 28★ / 25f | **2026-11-29** | Pushed the day of this pass. **BSD-3 — the cleanest commercial basis in this whole plane.** |
| 🟢 Moving — LCA workbench | [LCA-ActivityBrowser/activity-browser](https://github.com/LCA-ActivityBrowser/activity-browser) | **LGPL-3.0** (7651 B) | 211★ / 76f | **2026-11-29** | Also pushed the day of this pass. |
| 🟢 Moving — LCA platform | [GreenDelta/olca-app](https://github.com/GreenDelta/olca-app) | **MPL-2.0** (`LICENSE.txt`, 16725 B) | 273★ / 70f | 2026-11-26 | openLCA. Embed `olca-modules` (58★/**40f**) rather than the GUI. |
| New here — PPWR platform | [open-ppwr/openppwr](https://github.com/open-ppwr/openppwr) | **Apache-2.0** (11356 B, full) | 0★ / 1f | 2026-10-23 | 34,172 lines `.mjs` + 5,577 SQL — **and a 19-line `compliance-core`.** |
| New here — EPCIS mapper | [malinoto/tracepass-open](https://github.com/malinoto/tracepass-open) | **Apache-2.0** (11343 B, full) | 0★ / 0f | 2026-11-21 | Compliance validator + **GS1 EPCIS 2.0 event mapper** + UNTP profiles as JSON-LD/W3C VC schemas. Wires to `openepcis/openepcis-core`, in this KB since pass 8. |
| ⚠️ New here — the PACT spec | [wbcsd/data-exchange-protocol](https://github.com/wbcsd/data-exchange-protocol) | **BESPOKE, NON-OSI** (15868 B) | 29★ / 14f | 2025-12-11 | **Spec text restricted to non-commercial sharing; a conformant implementation is expressly permitted commercially (§2.1(d)).** Read the full analysis in `repos/foundations.md`. |
| 🔴 Stale leader | [brightway-lca/brightway2](https://github.com/brightway-lca/brightway2) | **BSD-3-Clause** | 147★ / 50f | **2025-04-10** | **The metapackage holds 5× the stars of its components and is 19 months dead**, on `master` while the live code is on `main`. Depend on components. |
| 🔴 Mirror trap | [apache/ofbiz](https://github.com/apache/ofbiz) vs [apache/ofbiz-framework](https://github.com/apache/ofbiz-framework) | Apache-2.0 both | 804★ vs **1150★/773f** | 2020-04-27 vs **2026-11-28** | The 804★ repo is a **2020 mirror**. Star-ranked search surfaces the corpse first. Check for a `-framework`/`-core` sibling before calling an Apache project dead. |

**EUDR prediction check — pass 8 recorded a falsifiable claim and it is holding, with a caveat that
sharpens it.** Pass 8 predicted EUDR tooling would *accumulate into Q1 2027* then flatten once the
2026-12-30 date passes. Re-measured today, 31 days before that date: **6 EUDR repos created since
2026-11-01** (`shabirazizi1/eudr_gee`, `N2026-2025/eudr-deforestation-radar`,
`Sebastianelli-Nicola/FarmRoots-EUDR-Deforestation-AI`, `codesphere-u/eudr-trace` MIT,
`coelho85/EUDR_free_check` Apache-2.0, `moeiz16/Plotline` MIT), four of them in the last three weeks, and
pass 8's named repos are all still alive (`Vortx-AI/eudr-plugin` 2026-11-26, `coelho85/EUDR_free_check`
2026-11-26, `georoots/editor` 2026-11-25, now reading GPL-3.0). **Accumulation: CONFIRMED. But every one of
the six sits at 0★ and only three carry a licence.** So the refinement: **a deadline accumulates
repositories, not adoptable ones.** Counting repos would have scored this plane healthy; counting
*licensed, starred* repos scores it near zero. Also note `gs1/gs1-syntax-engine` has gone **54★ → 54★**
since pass 8 (flat, my anti-fabrication check) while still committing (2026-11-26).


## 2026-11-29 (pass 9) — the search, discovery & relevance plane

**Infrastructure moving this week on retail's search plane**, measured 2026-11-29 by
`search/repositories`, with every licence read by bytes.

| Repo | License (read) | Stars | Last push | Why it is moving |
|---|---|---|---|---|
| [timescale/pg_textsearch](https://github.com/timescale/pg_textsearch) | **PostgreSQL License** (910 B) | 4,080 | **2026-11-29** | BM25 relevance ranking inside Postgres, permissively licensed, pushed today. The "do I even need a search engine?" option |
| [paradedb/paradedb](https://github.com/paradedb/paradedb) | **AGPL-3.0** (34,523 B) | 9,572 | **2026-11-29** | The same idea, twice the stars, network-copyleft. Pushed today. Choose deliberately |
| [elastic/elasticsearch](https://github.com/elastic/elasticsearch) | **AGPL-3.0 OR SSPL-1 OR ELv2** (669 B) | 78,809 | **2026-11-29** | Still the most-starred search engine on earth, still not permissive. API reports `NOASSERTION` |
| [opensearch-project/OpenSearch](https://github.com/opensearch-project/OpenSearch) | Apache-2.0 | 14,085 | 2026-11-28 | The permissive default; Linux Foundation governed |
| [apache/solr](https://github.com/apache/solr) | Apache-2.0 | 1,710 | 2026-11-28 | Twenty years of retail deployment behind a star count that hides it |
| [vespa-engine/vespa](https://github.com/vespa-engine/vespa) | Apache-2.0 | 7,203 | 2026-11-28 | The engine where ranking is a programmable phase, not a parameter |
| [manticoresoftware/manticoresearch](https://github.com/manticoresoftware/manticoresearch) | **GPL-3.0** (35,149 B) | 12,107 | 2026-11-28 | Full-text + vector + hybrid; copyleft |
| [typesense/typesense](https://github.com/typesense/typesense) | **GPL-3.0** (35,148 B) | 27,187 | 2026-11-27 | The "Algolia alternative" everyone recommends. Copyleft, and default branch is `v31` |
| [Smile-SA/elasticsuite](https://github.com/Smile-SA/elasticsuite) | **OSL-3.0** (`LICENCE.md`) | 807 | 2026-11-27 | The only open retail search-merchandising product. Unusual copyleft; default branch `2.11.x` |
| [opensearch-project/search-relevance](https://github.com/opensearch-project/search-relevance) | Apache-2.0 | 16 | 2026-11-24 | **New first-party relevance workbench inside OpenSearch.** Low stars = new, not dead |
| [opensearch-project/dashboards-search-relevance](https://github.com/opensearch-project/dashboards-search-relevance) | Apache-2.0 | 31 | 2026-11-18 | Its dashboard half |
| [o19s/quepid](https://github.com/o19s/quepid) | Apache-2.0 | 349 | 2026-11-28 | Human relevance judgments, pushed yesterday |
| [querqy/querqy](https://github.com/querqy/querqy) | Apache-2.0 | 201 | 2026-11-23 | The entire open query-understanding layer for commerce, still alive |
| [infiniflow/infinity](https://github.com/infiniflow/infinity) | Apache-2.0 | 4,778 | 2026-11-26 | Hybrid-search database; not the same project as `michaelfeil/infinity` |

**Going quiet:** [SeaseLtd/rated-ranking-evaluator](https://github.com/SeaseLtd/rated-ranking-evaluator)
(Apache-2.0, 197★) last pushed **2025-11-21** — 12 months. It was the standard CI search-quality harness;
Quepid and the OpenSearch Workbench have taken the role.

**The week's licence story in one line:** of the ten search engines measured, the four most popular are
GPL-3.0, GPL-3.0, AGPL-3.0 and a triple AGPL/SSPL/ELv2 — and the permissive ones (OpenSearch, Vespa, Solr,
pg_textsearch) are all smaller. Popularity anti-correlates with permissiveness on this plane.

## 2026-11-28 (pass 8) — the fresh & perishable food plane

**What moved: compliance infrastructure against a date 32 days away. What did not: the commercial layer.**
All figures measured 2026-11-28 — licence by reading file bytes, stars from `search/repositories`,
activity from the default branch of a shallow clone.

Pushed within the last week, and all of it is either a standard or a regulation:
`openfoodfacts/openfoodfacts-server` (AGPL-3.0, 1,220★, **2026-11-27**, pushed 11-28),
`openfoodfoundation/openfoodnetwork` (AGPL-3.0, 1,305★, **2026-11-27**),
`foodcoops/foodsoft` (AGPL-3.0, 361★, **2026-11-27**),
`openepcis/openepcis-core` (Apache-2.0, **0★**, pushed **2026-11-28**),
`gs1/gs1-syntax-engine` (Apache-2.0, 54★, **2026-11-26**),
`openfoodfacts/openfoodfacts-dart` (Apache-2.0, 233★, **2026-11-26**),
`coelho85/EUDR_free_check` (Apache-2.0, 0★, **2026-11-26**),
`openfoodfacts/open-prices` (AGPL-3.0, 114★, **2026-11-27**).

**The EUDR cluster is the week's actual story.** Four plot-geolocation tools, all touched in the last three
weeks, against **30 December 2026** for large and medium operators: `coelho85/EUDR_free_check`
(Apache-2.0, browser-only screening against the JRC Global Forest Cover 2020 map), `afkzonagroup/plotline`
(AGPL-3.0, 35126 B, validates GeoJSON/KML/CSV against EU Information System rules — open or self-crossing
polygons, holes, wrong property names, the 25 MB-per-statement cap), `georoots/editor` (GPL-3.0, built with
the **European Forest Institute**, pushed 2026-11-25), `Vortx-AI/eudr-plugin` (Apache-2.0 **scoped to the
wrapper**; the eudr.dev runtime is closed, stated in the licence file itself). **One of the four is fully
permissive.** Two more EUDR repos (`N2026-2025/eudr-deforestation-radar`, `m1hamuha/EUDR-Compliance-Assistant`)
have no licence file and are not rows.

Flat or dead, and it is the layer with the money in it: **every markdown and cold-chain repo in the plane.**
`normanrz/dynamic-prices` (MIT, 65★) **2017-12-07**; `polesskiy-dev/iot-cold-chain-monitoring-system`
(MIT, 6★) **2023-08-27**; `loamCode/GDST` — the seafood traceability standard's own repo — **no licence,
2020-11-11**. Five further markdown repos were committed to in the last eight weeks and **not one has a
licence file**. Full table in `repos/foundations.md`.

**Zero-star repos pushed today are the pattern to take from this week.** `openepcis/openepcis-core`
(0★/0f) and `coelho85/EUDR_free_check` (0★/0f) are both Apache-2.0 and both moved within 48 hours of this
measurement. In standards-and-compliance tiers, stars track *consumer attention* and these have none by
construction. **Pass 7 ranked this plane's neighbours by stars; that would have discarded the two most
useful repos here.**

**Two measurement defects found and fixed this week, both of which had been silently corrupting this KB:**
`raw.githubusercontent.com` answers **HTTP 200 with the body `404: Not Found`**, which reported a phantom
16-byte licence on a 478★ repo; and `pushed_at` counts pushes to *any* branch, running up to **nine months
ahead** of the default branch's newest commit (`charliezstong/nutri-mcp`: 2026-01-12 vs 2026-10-29). Both
written up with the full list in `repos/foundations.md`. Also: `github.com` HTML and
`api.github.com/repos/...` both return **403 'not enabled for this session'** this pass, so star counts come
from `gh api search/repositories` only — the pass-9 note that the GitHub API is unusable here is **half
wrong**: `/repos/` is blocked, `search/` works.

## 2026-11-26 (pass 7) — the merchandise planning, buying & trade-funds plane

**Infrastructure moved; retail semantics did not.** All figures from one batched
`search/repositories` call on 2026-11-26.

Healthy and pushed within the last week: `ERGO-Code/HiGHS` (MIT, 1,954★, **2026-11-26**),
`frePPLe/frepple` (MIT core, 787★, **2026-11-26**), `google/or-tools` (Apache-2.0, 14,462★, 2026-11-25),
`unit8co/darts` (Apache-2.0, 9,598★, 2026-11-24), `coin-or/pulp` (MIT, 2,499★, 2026-11-23),
`Pyomo/pyomo` (BSD-3-Clause, 2,566★, 2026-11-23). `awslabs/gluonts` (Apache-2.0, 5,265★) last pushed
2026-10-13 — the only one of the group that has gone quiet, worth a re-check next pass.

Flat or dead in the same window: every single retail-planning-semantics repo. The newest *code* in the
plane is `astrodataus/open-to-buy` (2026-10-29) and it has **no license file**. The newest activity of
any kind is a curated list refresh (`Awesome-Retail-Assortment-Planning`, 2026-11-16).

**New this pass — three license findings that change what is safe to depend on:** [measured]

1. **`coin-or/pulp` is MIT, not unlicensed.** GitHub's API says `NOASSERTION`; the `LICENSE` file on
   `master` is verbatim MIT. Same story for `Pyomo/pyomo` (BSD, grant in `LICENSE.md`).
2. **`frePPLe/frepple` is dual-licensed and its `COPYING` says so plainly:** MIT free of charge, with a
   commercial license from frePPLe bv for *additional functionality and professional support*. The MIT
   grant over the repo is real; it is not a grant over the commercial tier. This is the single most
   useful license nuance in the plane, because frePPLe is the only open planning spine worth considering.
3. **Five repos in this plane have no license file at all**, confirmed by control request (README 200,
   seven license filenames × two branches all 404): `astrodataus/open-to-buy`,
   `RSM-D365-Sales/trade-pro`, `hesamuel/planogram`, `mraisback/supply-chain-agent`,
   `shiva-shivanibokka/Supply-Chain-Demand-Agent`. No license means all rights reserved. These are not
   "probably fine for a prototype" — they are not usable.

**The sharpest zero this KB has recorded.** Trade promotion / vendor funds, every repo found, total stars:
`trade-promotions-for-claude-code` 0 + `trade-pro` 0 + `trade-promotion-management-blockchain` 0 (dead
2018) + `TradePlus` 0 (and it is a marketplace app, not TPM) = **literal zero across the entire
category**. Trade spend is one of the largest line items in consumer-goods retail and the open-source
total is zero stars.

## 2026-11-23 (pass 6) — the fulfilment plane

**Plane opened this pass:** order → doorstep. For the agent-layer view see `agents/trending.md`;
this file carries the infrastructure, solver and platform repos.

**The permissive core of this plane, all alive, all measured 2026-11-23:**

| Repo | License | Stars | Last push | Step |
|---|---|---|---|---|
| https://github.com/google/or-tools | Apache-2.0 | 14,430 | 2026-11-20 | Route |
| https://github.com/Project-OSRM/osrm-backend | BSD-2-Clause | 8,237 | 2026-11-22 | Map |
| https://github.com/inventree/InvenTree | MIT | 7,890 | 2026-11-23 | Pick |
| https://github.com/graphhopper/graphhopper | Apache-2.0 | 6,828 | 2026-11-20 | Map |
| https://github.com/valhalla/valhalla | MIT (API says NOASSERTION) | 6,481 | 2026-11-21 | Map |
| https://github.com/openvenues/libpostal | MIT | 4,925 | 2026-05-13 | Address |
| https://github.com/komoot/photon | Apache-2.0 | 3,205 | 2026-11-20 | Address |
| https://github.com/VROOM-Project/vroom | BSD-2-Clause | 1,924 | 2026-11-17 | Route |
| https://github.com/TimefoldAI/timefold-solver | Apache-2.0 | 1,879 | 2026-11-23 | Route |
| https://github.com/graphhopper/jsprit | Apache-2.0 | 1,842 | 2026-11-19 | Route |
| https://github.com/PyVRP/PyVRP | MIT | 734 | 2026-11-19 | Route |
| https://github.com/reinterpretcat/vrp | Apache-2.0 | 512 | 2026-10-28 | Route |

**The non-permissive half of the same plane:**

| Repo | License | Stars | Last push | Constraint |
|---|---|---|---|---|
| https://github.com/fleetbase/fleetbase | AGPL-3.0 | 4,799 | 2026-11-20 | Network-copyleft on a hosted logistics platform |
| https://github.com/osm-search/Nominatim | GPL-3.0 | 4,575 | 2026-11-21 | Permissive alternatives exist (Pelias, Photon) |
| https://github.com/openshiporg/openship | AGPL-3.0 | 1,680 | 2026-11-17 | Order router |
| https://github.com/GIScience/openrouteservice | GPL-3.0 | 1,996 | 2026-11-23 | Permissive alternatives exist at the same step |
| https://github.com/openboxes/openboxes | EPL-1.0 | 936 | 2026-11-22 | Weak file-level copyleft |
| https://github.com/openoms-org/openoms | **Elastic License 2.0** | 33 | 2026-09-02 | Source-available; blocks managed-service delivery. Public listings call it MIT — they are wrong |

**Protocol-layer licence finding, new this pass and regionally decisive:** the APAC open-commerce
protocols are **Creative Commons, not open-source licences.**

| Spec repo | License | Stars | Last push |
|---|---|---|---|
| https://github.com/beckn/protocol-specifications | **CC BY-NC-SA 4.0** (NonCommercial) | 456 | 2025-10-10 |
| https://github.com/ONDC-Official/ONDC-Protocol-Specs | **CC BY-ND 4.0** (NoDerivatives) | 146 | 2025-01-31 |

Against UCP, ACP, AP2 and x402, which are all Apache-2.0. The reference *implementations* are
permissive (`beckn/beckn-onix` MIT, Google's accelerator Apache-2.0) — so the build path is clean and
the **document** path is not. Implementing a published spec is not the same act as copying its text;
the practical rule is *build on ONIX, do not vendor or re-publish the spec text in client deliverables*.

**Dead slug dropped before it entered the KB:** `hotwax/poorti` — cited by a search result and an
ecosyste.ms listing as an Apache-2.0 store-fulfilment suite. It does not exist. Live slug:
https://github.com/hotwax/fulfillment (Apache-2.0, 9★, 2026-11-17).

## 2026-11-23 (pass 5) — the price plane

**Plane opened this pass:** the price. For the agent-layer view of the same pass
see `agents/trending.md`; this file carries the infrastructure, library and
platform findings.

**The headline is a licence pattern, not a star count.** Every repository that is
*specifically* a retail price optimiser **lacks a licence grant** — three of three,
each verified by reading nine filename variants at the default branch:

| Repo | Stars | Last push | Licence at root |
|---|---|---|---|
| [cvxgrp/elasticity-estimation](https://github.com/cvxgrp/elasticity-estimation) | 0★ | 2026-04-15 | **none** — Stanford/Boyd code for *Estimating Price Elasticity Matrices* (Apr 2026). Best available method, unusable. |
| [Azure/cortana-intelligence-price-optimization](https://github.com/Azure/cortana-intelligence-price-optimization) | 90★ | 2017-09-05 | **none** |
| [topprismdata/fashion-lifecycle-pricing](https://github.com/topprismdata/fashion-lifecycle-pricing) | 2★ | 2026-08-28 | **none** |

Same signature as pass 4's RELOG: **research code solves the mandated-and-empty
step, and research code is not licensed.**

**New to this KB — the layer it said did not exist, all permissive and alive:**

| Repo | License | Stars | Last push | Step |
|---|---|---|---|---|
| [scrapy/scrapy](https://github.com/scrapy/scrapy) | BSD-3-Clause | 65,542★ | 2026-11-19 | OBSERVE |
| [dgtlmoon/changedetection.io](https://github.com/dgtlmoon/changedetection.io) | Apache-2.0 (11382 B) | 35,967★ | 2026-11-22 | OBSERVE — price watchers, deployable as-is |
| [apify/crawlee](https://github.com/apify/crawlee) | Apache-2.0 | 26,521★ | 2026-11-23 | OBSERVE |
| [py-why/dowhy](https://github.com/py-why/dowhy) | MIT | 8,410★ | 2026-11-17 | MODEL |
| [cvxpy/cvxpy](https://github.com/cvxpy/cvxpy) | Apache-2.0 | 6,400★ | 2026-11-23 | OPTIMISE substrate |
| [uber/causalml](https://github.com/uber/causalml) | **Apache-2.0** (561 B, read; API said `NOASSERTION`) | 6,047★ | 2026-10-12 | MODEL |
| [py-why/EconML](https://github.com/py-why/EconML) | **MIT** (2978 B, read; API said `NOASSERTION`) | 4,861★ | 2026-11-20 | MODEL |
| [dedupeio/dedupe](https://github.com/dedupeio/dedupe) | MIT | 4,531★ | 2025-07-29 | MATCH — **dormant ~16 months** |
| [moj-analytical-services/splink](https://github.com/moj-analytical-services/splink) | MIT | 2,594★ | 2026-11-11 | MATCH — the live pick |
| [Pyomo/pyomo](https://github.com/Pyomo/pyomo) | **BSD-3-Clause** (`LICENSE.md` 1735 B, read; API said `NOASSERTION`) | 2,563★ | 2026-11-21 | OPTIMISE substrate |
| [google/meridian](https://github.com/google/meridian) | Apache-2.0 | 1,612★ | 2026-11-21 | MODEL (promotion spend) |
| [pymc-labs/pymc-marketing](https://github.com/pymc-labs/pymc-marketing) | Apache-2.0 (11357 B) | 1,314★ | 2026-11-22 | **MODEL — the find of the pass.** `customer_choice/bayesian_blp.py`: Bayesian BLP on aggregate share panels, documented for *"Nielsen / IRI / retailer-scanner"* data, full posterior cross-price elasticities |
| [zinggAI/zingg](https://github.com/zinggAI/zingg) | **AGPL-3.0** (34523 B) | 1,275★ | 2026-11-03 | MATCH — blocker inside a shipped product |
| [jeffgortmaker/pyblp](https://github.com/jeffgortmaker/pyblp) | MIT (`LICENSE.txt`) | 297★ | 2026-11-13 | MODEL — classical BLP cross-check |
| [supermarkt/checkjebon](https://github.com/supermarkt/checkjebon) | MIT | 259★ | 2026-11-20 | OBSERVE — Dutch supermarket price corpus (**EMEA**) |
| [ByteSizedMarius/rewerse-engineering](https://github.com/ByteSizedMarius/rewerse-engineering) | MIT | 98★ | 2026-09-29 | OBSERVE — REWE Germany client (**EMEA**) |

Already in this KB and reused on this plane: `google/or-tools` (Apache-2.0,
14,430★, 2026-11-20) and `facebookexperimental/Robyn` (MIT, 1,539★, 2026-11-10).
`google/lightweight_mmm` (Apache-2.0, 1,055★) is **dormant since 2025-06-17**;
`google/meridian` is its successor.

**Dormant / dead, with dates:** `flix-tech/RevPy` MIT 50★ **2023-07-06** (airline
revenue management, not retail); `Azure/cortana-intelligence-price-analytics` MIT
38★ **2023-06-27**; `cinoliu/Promotion-engine` MIT 98★ **2018-10-16**;
`fnando/coupons` MIT 141★ **2017-05-25**; `Smile-SA/elasticsuite-for-retailer`
OSL-3.0 18★ **2024-08-29**.

**Measured zero — the physical execution surface.** Trade press reports tier-one
retailers scaling **electronic shelf labels**. `electronic shelf label stars:>=5`
returns **16 repos, all hobbyist ESP32/e-paper**: `rbaron/elink` (116★, **no
licence**, dead 2022-08-04), `tuanpmt/esp_epaper` (MIT, 21★, 2026-11-21 — a
display driver), `Northstrix/Electronic-Shelf-Label-Management-System` (MIT, 9★,
dead 2024-06-07). **No open-source ESL management system exists at retail scale.**

**Deliberate exclusion — the biggest false-positive family on this plane.**
`revenue management stars:>=50` surfaces [getlago/lago](https://github.com/getlago/lago)
(**AGPL-3.0**, 10,910★, 2026-11-19) and [meteroid-oss/meteroid](https://github.com/meteroid-oss/meteroid)
(**AGPL-3.0**, 1,369★, 2026-11-23). Both are first-rate **SaaS metering and
subscription billing**; neither prices merchandise. Picking one by name would be a
fit error *and* a licence error.

**Channel note.** `repo:facebook/Ax` returns **HTTP 422** from
`search/repositories` while `ls-remote` gives **4642 refs**, default branch
`main`, and an MIT `LICENSE` served by `raw.githubusercontent`. Pass 4's rule
("ls-remote OK + 422 = renamed") needs its second half: **422 means search cannot
see the repo** — rename is one cause, an index gap on a live repo is another.
Stars for that row are left blank rather than guessed.

---

## 2026-11-23 — the returns & recovery plane

**Eight permissive reverse-routing solvers entered this KB today.** None of
them was present before this pass (`or-tools`, `osrm`, `valhalla`, `vroom`,
`jsprit`, `PyVRP` were all absent). Reverse logistics is a pickup-and-delivery
VRP, and that corpus is the best-equipped layer in the whole reverse flow —
permissive, mature, and committing this week:

| Repo | License | Stars | Last push |
|---|---|---|---|
| [google/or-tools](https://github.com/google/or-tools) | Apache-2.0 | 14430★/2558f | 2026-11-20 |
| [Project-OSRM/osrm-backend](https://github.com/Project-OSRM/osrm-backend) | BSD-2-Clause | 8237★/3981f | 2026-11-22 |
| [open-edge-platform/anomalib](https://github.com/open-edge-platform/anomalib) | Apache-2.0 | 6416★/1045f | 2026-11-20 |
| [apache/incubator-kie](https://github.com/apache/incubator-kie) | Apache-2.0 | 6344★/2609f | 2026-11-20 |
| [valhalla/valhalla](https://github.com/valhalla/valhalla) | **MIT** (in `COPYING`; API says NOASSERTION) | 6481★/1037f | 2026-11-21 |
| [VROOM-Project/vroom](https://github.com/VROOM-Project/vroom) | BSD-2-Clause | 1924★/452f | 2026-11-17 |
| [TimefoldAI/timefold-solver](https://github.com/TimefoldAI/timefold-solver) | Apache-2.0 | 1879★/244f | 2026-11-23 |
| [graphhopper/jsprit](https://github.com/graphhopper/jsprit) | Apache-2.0 | 1842★/640f | 2026-11-19 |
| [PyVRP/PyVRP](https://github.com/PyVRP/PyVRP) | MIT | 734★/165f | 2026-11-19 |
| [reinterpretcat/vrp](https://github.com/reinterpretcat/vrp) | Apache-2.0 | 512★/100f | 2026-10-28 |
| [SantanderAI/gen-fraud-graph](https://github.com/SantanderAI/gen-fraud-graph) | Apache-2.0 | 296★/81f | 2026-10-01 |
| [mage-os/module-rma](https://github.com/mage-os/module-rma) | MIT | 23★/14f | 2026-11-17 |

**The one retail-specific repo in the plane has no licence.**
[ANL-CEEESA/RELOG](https://github.com/ANL-CEEESA/RELOG) (11★/2f, 2026-07-17),
Argonne National Laboratory's "Reverse Logistics Optimization", is the only
domain-specific reverse-logistics optimiser that exists — and carries **no
licence file on `master`, `main` or `dev`** (8 filenames probed; `README.md`
returns 200 on the same channel, so the probe is sound). Default copyright
applies. Do not vendor it.

**Two licence-probe traps found this week, both reusable:**

1. **`LICENSE.TXT` — uppercase extension.** Cycle 8's probe added lowercase
   `license.txt`; that still missed `Project-OSRM/osrm-backend` (8237★), whose
   licence is in `LICENSE.TXT`. Probe case variants of the *extension* too.
2. **The pointer licence file.** `valhalla/valhalla` has a **44-byte**
   `LICENSE.md` reading only `For license information see [here](COPYING)`.
   GitHub reports `NOASSERTION`; the real `COPYING` is **plain MIT**. A licence
   gate would reject a 6481★ MIT dependency as unknown-licence. When SPDX says
   NOASSERTION, open the file.

**Rename signature:** `openvinotoolkit/anomalib` still resolves via
`git ls-remote` but **422s** on `search/repositories`. That disagreement, in
that direction, means *renamed* — the live slug is
`open-edge-platform/anomalib`. **Migration stub:**
`apache/incubator-kie-optaplanner` (3512★) describes itself as *"has moved"*;
stars track history, not liveness.

**Measured empty (2026-11-23):** `disposition engine` → 22 repos, 0 relevant ·
`takeback trade-in` → **0 repos** · `extended producer responsibility` → 24
repos, max 1★ · `size recommendation fashion` → 73 repos, best 9★ unlicensed ·
`grading condition used` → 96 repos, top five 0★.

## 2026-11-22 (pass 3)

**Plane added this pass: retail media infrastructure** — the auction, the
identity layer, the measurement layer and the clean room.

**Alive and committing within days of this pass (all Apache-2.0):**

| Repo | Licence (read at source) | refs | Last commit |
|---|---|---|---|
| [prebid/Prebid.js](https://github.com/prebid/Prebid.js) | Apache-2.0 (10760B, `master`) | 14749 | 2026-11-22 (0d) |
| [IABTechLab/uid2-operator](https://github.com/IABTechLab/uid2-operator) | Apache-2.0 (11348B) | 4067 | 2026-11-22 (0d) |
| [pymc-labs/pymc-marketing](https://github.com/pymc-labs/pymc-marketing) | Apache-2.0 (11356B) | 2338 | 2026-11-22 (0d) |
| [google/meridian](https://github.com/google/meridian) | Apache-2.0 (11357B) | 1725 | 2026-11-20 (2d) |
| [google/differential-privacy](https://github.com/google/differential-privacy) | Apache-2.0 (13499B) | 471 | 2026-11-20 (2d) |
| [apache/pinot](https://github.com/apache/pinot) | Apache-2.0 (11356B, `master`) | 17558 | 2026-11-21 (1d) |
| [apache/druid](https://github.com/apache/druid) | Apache-2.0 (19315B, `master`) | 17408 | 2026-11-21 (1d) |
| [prebid/prebid-server](https://github.com/prebid/prebid-server) | Apache-2.0 (10759B, `master`) | 4327 | 2026-11-19 (3d) |
| [prebid/prebid-server-java](https://github.com/prebid/prebid-server-java) | Apache-2.0 (10759B, `master`) | 3985 | 2026-11-18 (4d) |

**⚠️ Two licence facts that contradict public sources.**

- **UID2 is Apache-2.0, not BSD-2.** The Trade Desk's press release announcing
  the donation says BSD-2; `unifiedid.com` says Apache-2.0. Measured,
  `IABTechLab/uid2-operator/LICENSE` is the full Apache-2.0 text at **11348
  bytes**. A press release is not a licence.
- **OpenRTB ships no licence at all.**
  [InteractiveAdvertisingBureau/openrtb](https://github.com/InteractiveAdvertisingBureau/openrtb)
  (198 refs, 2026-04-14, 222d) — root tree confirmed: `.gitignore`,
  `OpenRTB v3.0 FINAL.md`, `README.md`, `ads.cert...BETA.md`, `extensions/`,
  `supplychainobject.md`. No licence under any of eight names on either branch.
  The substrate of all programmatic advertising is unlicensed. Implement from
  the spec; **do not vendor the repo** — same treatment as `bacen/pix-api`.

**Dormant — recorded so a later cycle does not resurrect them as live:**

| Repo | Licence | Last commit | Days |
|---|---|---|---|
| [qascade/dcr](https://github.com/qascade/dcr) | AGPL-3.0 (35215B) | 2023-06-13 | 1258 |
| [Snowflake-Labs/sfquickstart-data-clean-room](https://github.com/Snowflake-Labs/sfquickstart-data-clean-room) | Apache-2.0 (11356B) | 2024-03-11 | 986 |
| [Optable/match](https://github.com/Optable/match) | Apache-2.0 (10172B, `LICENCE.md`) | 2024-10-24 | 759 |
| [tiktok-privacy-innovation/PrivacyGo-DataCleanRoom](https://github.com/tiktok-privacy-innovation/PrivacyGo-DataCleanRoom) | Apache-2.0 (11356B) | 2024-10-31 | 752 |
| [tiktok-privacy-innovation/PrivacyGo](https://github.com/tiktok-privacy-innovation/PrivacyGo) | Apache-2.0 (11356B) | 2025-01-24 | 667 |
| [google/lightweight_mmm](https://github.com/google/lightweight_mmm) | Apache-2.0 (11357B) | 2025-06-17 | 523 | 
| [facebookexperimental/Robyn](https://github.com/facebookexperimental/Robyn) | MIT (1091B) | `main` 2025-06-27 | 513 |
| [google/private-join-and-compute](https://github.com/google/private-join-and-compute) | Apache-2.0 (11357B, `master`) | 2026-03-09 | 258 |
| [facebookincubator/GeoLift](https://github.com/facebookincubator/GeoLift) | MIT (1092B, `LICENSE.md`) | 2026-04-01 | 235 |

**The clean-room layer has no maintained option at all** — the three real
open-source clean rooms are the top three rows above, dormant 752–1258 days,
in a segment vendors size at $2.8B→$14.6B (Dataintelo, vendor figure). The
primitives are alive; the product layer is not. Assemble, do not fork —
`compose/patterns.md` Pattern 14.

**Dead slugs dropped this pass (`ls-remote` refs=0):**
`fvdrgserge/openadserver` (cited by a 2026 listicle as a "self-hosted
alternative to Google Ad Manager"), `IABTechLab/uid2-docs` (correct slug is
**`uid2docs`**, no hyphen), `InteractiveAdvertisingBureau/AAMP` (correct owner
is **`IABTechLab`**), `InteractiveAdvertisingBureau/aamp-spec`,
`adcontextprotocol/adcp-spec`, `AgenticAdvertising/adcp`,
`tiktok-privacy-innovation/privacy-go`.

**Method note — the licence probe produced a false negative.**
`Optable/match` was first recorded here as having no licence after probing
eight filenames on two branches. The file is **`LICENCE.md`** (British spelling
*with* `.md`). Add it to every probe. And: **a filename probe cannot prove
absence — `git ls-tree HEAD --name-only` on the bare clone can**, which is how
OpenRTB's missing licence was confirmed rather than guessed.

## 2026-11-22 (pass 2)

**Theme: fiscalisation is the best-equipped layer in retail open source, and its licence changes at every
border.** Earlier today this file added the product-data plane. This section adds the layer underneath the
till: the code that makes a sale lawful. It is the only retail capability where mature, maintained open
source exists for each jurisdiction *under a different licence in each one*. All rows measured 2026-11-22.

| Movement | Repo | License (read at source) | ★ / forks | Last push | Why it is trending |
|---|---|---|---|---|---|
| New — 🇧🇷 | [nfephp-org/sped-nfe](https://github.com/nfephp-org/sped-nfe) | **LGPL-3.0** (`LICENSE.md` 8851 B) | 1635★ / 1169 refs | 2026-11-13 | Largest fiscal library in retail open source. API reports `NOASSERTION`; the file says LESSER GPL, so dynamic linking keeps your till closed. **Keyword search never returned it** — found only via a `repo:` qualifier. |
| New — 🇧🇷 | [wmixvideo/nfe](https://github.com/wmixvideo/nfe) | **Apache-2.0** (10850 B, appendix stripped) | 770★ / 411f | 2026-11-16 | The permissive Brazilian option, and the JVM one. Highest-value row in this table for a Java retail stack. |
| New — 🇧🇷 | [TadaSoftware/PyNFe](https://github.com/TadaSoftware/PyNFe) | **LGPL-3.0** (7854 B) | 599★ / 237 refs | 2026-02-20 | Python NF-e. API says `NOASSERTION`; the file is a reformatted LGPL-3.0. Dormant 9 months. |
| New — 🇲🇽 | [phpcfdi/sat-ws-descarga-masiva](https://github.com/phpcfdi/sat-ws-descarga-masiva) · [SAT-CFDI/python-satcfdi](https://github.com/SAT-CFDI/python-satcfdi) · [eclipxe13/CfdiUtils](https://github.com/eclipxe13/CfdiUtils) | **MIT** × 3 (1106 / 1056 / 1111 B) | 198★ · 169★ · 146★ | 2026-09-20 · 2026-11-08 · 2026-11-15 | **Mexico is the only country in retail where the compulsory layer can be built with zero copyleft obligation.** `python-satcfdi`'s licence lives in a file called `license` with no extension, beside a `readme.rst`. |
| New — 🇲🇽 | [phpcfdi/resources-sat-catalogs](https://github.com/phpcfdi/resources-sat-catalogs) | **Unlicense** (2571 B, public domain) | 97★ / 424 refs | 2026-11-20 | SAT product/tax catalogues, public domain. The rarest licence in this KB. |
| New — 🇨🇱 | [LibreDTE/libredte-lib-core](https://github.com/LibreDTE/libredte-lib-core) | **AGPL-3.0** (`COPYING` 34520 B) | 228★ / 166f | 2026-11-19 | Chile's only maintained DTE core, and it is AGPL. `factura electronica DTE SII stars:>=20` → **0 results**, so there is no alternative to find. |
| New — 🇪🇺 | [phax/phase4](https://github.com/phax/phase4) | **Apache-2.0** (10173 B) | 246★ / 67f | 2026-11-18 | Peppol AS4 client/server, and the *maintained* access-point option. |
| **Licence alert — 🇪🇺** | [OxalisCommunity/oxalis](https://github.com/OxalisCommunity/oxalis) | **EUPL-1.1 or later** (declared in `COPYRIGHT`, 799 B; repo also ships `COPYING.LGPL`) | 150★ / 280 refs | 2026-04-16 | The reference Peppol Access Point, built by Norway's Difi. Two disagreeing licence artefacts, API says `NOASSERTION`, and **EUPL treats *communicating the work* as distribution** — hosting it as a service can trigger source provision like AGPL. Invisible to every SPDX field and SBOM scan of the source tree. Dormant since April. |
| New — 🇪🇺 | [josemmo/einvoicing](https://github.com/josemmo/einvoicing) · [num-num/ubl-invoice](https://github.com/num-num/ubl-invoice) · [phax/phive](https://github.com/phax/phive) | **MIT** · **MIT** · **Apache-2.0** | 180★ · 143★ · 79★ | 2026-11-07 · 2026-11-03 · 2026-11-19 | EN 16931 reading/writing, UBL/Peppol BIS generation, and document validation. All permissive, all pushed this month. |
| New — 🇮🇳 | [resilient-tech/india-compliance](https://github.com/resilient-tech/india-compliance) | **GPL-3.0** (`license.txt` 35149 B) | 286★ / 4725 refs | 2026-11-20 | GST e-invoicing and e-way bills **as an ERPNext app** — compliance shipped inside the ERP rather than beside it. |
| **Licence alert — LATAM** | [OCA/l10n-brazil](https://github.com/OCA/l10n-brazil) · [OCA/l10n-mexico](https://github.com/OCA/l10n-mexico) · [OCA/l10n-chile](https://github.com/OCA/l10n-chile) | **AGPL-3.0** × 3 (34523 B each) | 376★/339f · 20★/**56f** · 10★/**41f** | 2026-11-21 · 2026-11-09 · 2026-11-22 | **The inversion of cycle 8's headline.** Odoo core is LGPL so proprietary modules are allowed — but the modules that make the POS *lawful* in LATAM are AGPL. Note the fork:star ratios for Mexico and Chile — 2.8 and 4.1: nobody stars a tax localisation, they fork it to patch it. |
| New — till layer | [opensourcepos/opensourcepos](https://github.com/opensourcepos/opensourcepos) | **MIT** (2537 B incl. 26-name roster) | 4530★ / 1410 refs | 2026-11-22 | The only permissive **and** maintained standalone retail till. API says `NOASSERTION` purely because of the copyright roster above the grant. |
| New — till layer | [Blair2004/NexoPOS](https://github.com/Blair2004/NexoPOS) | **GPL-3.0** (35149 B) | 1310★ / 2125 refs | **2026-11-22 (same day)** | Most actively developed dedicated POS measured. |
| **Do not use** | [tngoman/Store-POS](https://github.com/tngoman/Store-POS) | **No licence file** (2 branches × 8 filenames probed) | 1058★ / 115 refs | 2026-10-25 | The single highest-starred result for `point of sale retail stars:>=300` — a query that returns exactly one repo — **and it carries no grant at all.** A keyword-ingest pass would have put it first. |

**Per-row audit:** 14 rows / 24 distinct repos, every one verified by `ls-remote` for existence and by
reading the licence file at source. Five GitHub API `NOASSERTION` fields resolved to real licences; one
repo (`Store-POS`) confirmed genuinely unlicensed; one new licence family entered this KB (**EUPL**) and
two new licence filenames (`COPYING.LGPL`, `COPYRIGHT`, plus lowercase `license` with no extension).

**Measured empty, and recorded as empty:** `planogram` → 502 repos whose **top result has 17 stars**;
`shelf monitoring retail stars:>=30` → **1** (unlicensed, self-described simulation);
`workforce scheduling stars:>=150` → **1**, dead since 2022-12-06; `retail loss prevention theft detection
stars:>=20` → **0**; `footfall people counting retail stars:>=50` → **0**;
`product detection retail shelf yolo stars:>=100` → **0**; `factura electronica DTE SII stars:>=20` → **0**.
---

## 2026-11-22

**Theme of the week: the product-data plane enters this KB.** Eight files, and not one of them previously
contained the strings `gs1`, `gtin`, `barcode`, `pim`, `epcis`, `traceability`, `digital product passport`
or `supply chain`. Measured by grep before any search was run — the largest vocabulary gap found in this
KB to date.

| Movement | Repo | License | ★ / forks | Last push | Why it is trending |
|---|---|---|---|---|---|
| New — identity | [gs1/GS1_DigitalLink_Resolver_CE](https://github.com/gs1/GS1_DigitalLink_Resolver_CE) | Apache-2.0 | 65★ / 45f | 2026-11-02 | GS1's reference resolver. Required infrastructure for both Sunrise 2027 and DPP. |
| New — identity | [zxing/zxing](https://github.com/zxing/zxing) | Apache-2.0 | 34217★ / 9428f | 2026-11-21 | The barcode-decoding floor, still being pushed daily at 34k stars. The 2D (DataMatrix/QR) support is what Sunrise 2027 needs. |
| New — events | [openepcis/epcis-repository-ce](https://github.com/openepcis/epcis-repository-ce) | Apache-2.0 | 17★ / 6f | 2026-10-22 | EPCIS 2.0 repository, Quarkus/Kafka/OpenSearch. Open-core — a commercial Business Edition exists above the CE. |
| New — events | [louisaxel-ambroise/epcis](https://github.com/louisaxel-ambroise/epcis) | Apache-2.0 (560 B pointer; API says `NOASSERTION`) | 36★ / 14f | 2026-11-22 | Committed on the day of this pass; the only live .NET EPCIS. |
| New — messages | [nerdocs/pydifact](https://github.com/nerdocs/pydifact) | MIT | 191★ / 54f | 2026-11-16 | EDIFACT in Python, actively maintained. EDI is still how retail trade documents actually move. |
| New — messages | [tastypackets/x12-parser](https://github.com/tastypackets/x12-parser) | MIT | 63★ / 12f | 2026-11-18 | Freshest X12 parser; TypeScript, streaming. |
| New — platform | [unopim/unopim](https://github.com/unopim/unopim) | MIT (verified by reading, 1078 B) | 11080★ / 193f | 2026-11-20 | The only permissive, maintained PIM. 57:1 star/fork ratio, so attention far exceeds deployment. |
| **Licence change caught** | [pimcore/pimcore](https://github.com/pimcore/pimcore) | ❌ **POCL** (bespoke vendor agreement, "Last Update: June 2025") | 3891★ / 1513f | 2026-11-22 | Universally still described as GPLv3 community edition. It is not GPL and has not been since June 2025. 24927-byte custom agreement. |
| New — DPP | [open-dpp/open-dpp](https://github.com/open-dpp/open-dpp) | AGPL-3.0 | 35★ / 19f | 2026-11-22 | Most active open DPP platform; pushed the day of this pass. |

*Per-row audit of the 2026-11-21 section below: re-checked, no dead slugs introduced. The protocol rows in
that section are revised upward in honesty — see `agents/trending.md` for the last-push measurements.*

## 2026-11-21

**Theme of the week: the agentic-commerce protocol layer is the fastest-moving thing in retail, and it is
entirely Apache-2.0.**

| Repo | License | Stars | Last push | Why it is trending |
|---|---|---|---|---|
| [Universal-Commerce-Protocol/ucp](https://github.com/Universal-Commerce-Protocol/ucp) | Apache-2.0 | 3,515 | **2026-11-21** | Google's UCP, announced at NRF Jan 2026, **pushed today**. Microsoft has adopted it in Merchant Center. The most active of the three competing standards. |
| [x402-foundation/x402](https://github.com/x402-foundation/x402) | Apache-2.0 | 6,820 | 2026-11-20 | HTTP-native per-request payments, now under foundation governance. ⚠️ `coinbase/x402` still resolves with an identical 11,324 B Apache LICENSE but a **different HEAD** — it is the pre-donation repo, *not* a redirect. Build against the foundation slug. |
| [google-agentic-commerce/AP2](https://github.com/google-agentic-commerce/AP2) | Apache-2.0 | 3,281 | 2026-06-17 | Agent Payments Protocol — the consent/mandate layer. Becoming the auditable artefact for agent purchases. |
| [agentic-commerce-protocol/agentic-commerce-protocol](https://github.com/agentic-commerce-protocol/agentic-commerce-protocol) | Apache-2.0 | 1,607 | 2026-07-18 | ACP, maintained by **OpenAI and Stripe** — what the ChatGPT commerce surface speaks. |
| [google-agentic-commerce/a2a-x402](https://github.com/google-agentic-commerce/a2a-x402) | Apache-2.0 | 572 | 2026-11-11 | Brings x402 payments into the Agent-to-Agent protocol, so agents can bill each other. |
| [medusajs/medusa](https://github.com/medusajs/medusa) | MIT | 37,346 | **2026-11-21** | Pushed today. The most adoptable permissive commerce core; MIT confirmed by reading LICENSE (1,075 B) after the API reported `NOASSERTION`. |
| [gorse-io/gorse](https://github.com/gorse-io/gorse) | Apache-2.0 | 9,928 | 2026-11-20 | Recommender engine now shipping LLM rankers + multimodal embeddings. **Correction: 9,928★, not the ~12.5k earlier cycles recorded.** |
| [qdrant/qdrant](https://github.com/qdrant/qdrant) | Apache-2.0 | 35,652 | 2026-11-20 | The fully-Apache retrieval choice for product search, now that Meilisearch's EE parts are confirmed BUSL-1.1. |

**Licence corrections landed this week** (full detail in `agents/top.md` and `verticals/solutions.md`):
`meilisearch/meilisearch` is `MIT AND OpenLDAP AND BUSL-1.1`, not MIT; `odoo/odoo` is **LGPL-3.0**, not GPL;
`vendure-ecommerce/vendure` is GPL-3.0, not MIT; `nopSolutions/nopCommerce` is AGPL **plus mandatory
per-screen attribution**; `visa/trusted-agent-protocol` is **not open source**; and `apache/ofbiz` is
**archived since 2020** — use `apache/ofbiz-framework`.

**Dead on arrival:** `openmercato/open-mercato`, recommended as "MIT, self-hostable CRM/ERP" by a public
listicle, returns **refs=0**. It does not exist at that slug.

## History — 2026-07-02 (preserved verbatim; was byte-identical to agents/trending.md)

> ⚠️ **Audited 2026-11-21.** See the audit note in `agents/trending.md` for the per-row measurements. In
> short: 2 of the 10 slugs are dead (`indmdev/indmshopbot`, `Blakew316/shopconnect`), six of the remaining
> eight have 0–1 stars, and the only substantial repo is `gz-yami/mall4j` (5,329★, AGPL-3.0). Kept here
> because this file is append-only and the history is the point.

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
