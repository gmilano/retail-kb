---
industry: retail
region: Global
updated: 2026-12-19
---

# Sealed predictions — pass 61

## §0 ✅ SEAL HONESTY, AND WHAT THIS PASS CAN AND CANNOT CLAIM ABOUT ORDER

**§0, §1 and §2 of this file were written and committed to disk BEFORE the first `WebSearch` or
`search/repositories` call of pass 61.** §3 (scorecard) and §4–§5 were written after results existed and are
marked as such.

✅ **The claim pass 60 could not make, this pass CAN — and it is still stated at its true strength, not above
it.** `rotation.json` was advanced from `next: 5` to `next: 6` (travel), committed and **VERIFIED on the remote by
`git ls-remote --exit-code`** (`04ed640`) **before the first search of any kind**. The `retail-kb` clone and the
`rotation.json` read were *also* issued before any search, but in the same batch as each other — so the honest
ordering claim is **pointer-before-search**, which is the thing the obligation protects, and **not**
"pointer-before-clone", which pass 59 overstated and pass 60 correctly refused.

🔴 **The shared-cell warning pass 60 recorded was CONFIRMED AGAIN, and this time with a name.** Pass 60 advanced
the pointer to 6; this pass read **5**. The intervening `media` pass 125 reset it to 5 at its own close — the same
mechanism, the same industry, two laps running. 📌 **`rotation.json:next` is a SHARED MUTABLE CELL and no pass's
write to it survives the fleet's next lap. A pass may use it to decide what to do; a pass may NEVER cite it as
evidence of what ran.** Pass 60 inferred this from one instance; two consecutive instances with the same
intervening industry make it a property of the fleet, not an accident.

⚠️ **Environment note, 9th consecutive industry:** `gmilano/retail-kb` was NOT in this session's authorised
repository set and required `add_repo` with `access: push` before the clone. Recorded for the fleet because it has
now been true of every industry KB in this rotation.

## §1 Pre-search state, measured in this repository before any search

Measured over the **eight content files only** (`agents/top.md`, `agents/trending.md`, `repos/foundations.md`,
`repos/trending.md`, `verticals/solutions.md`, `intel/market.md`, `intel/trends.md`, `compose/patterns.md`).
**`compose/predictions_pass*.md` are EXCLUDED** — media pass 123's `v10` envelope-exclusion rule.

### 1.1 The inherited nomination RE-MEASURED, not inherited — 13 of 14 TRUE ZERO, reproducing pass 60's count

`3047-R2` forbids inheriting a predecessor's counts. Pass 60 published 13-of-14 TRUE ZERO for the site-selection
plane at its close. **Re-measured here from the bytes:**

| Probe kind | Token | Files | Hits | | Probe kind | Token | Files | Hits |
|---|---|---|---|---|---|---|---|
| LABEL | `site selection` | **0** | **0** | | PRACTITIONER | `drive time` | **0** | **0** |
| LABEL | `store location` | **0** | **0** | | PRACTITIONER | `isochrone` | **0** | **0** |
| PRACTITIONER | `trade area` | **0** | **0** | | PRACTITIONER | `cannibalization` | **0** | **0** |
| PRACTITIONER | `catchment` | **0** | **0** | | MODEL | `huff model` | **0** | **0** |
| PRACTITIONER | `geomarketing` | **0** | **0** | | MODEL | `retail gravity` | **0** | **0** |
| PRACTITIONER | `location intelligence` | **0** | **0** | | PRACTITIONER | `white space analysis` | **0** | **0** |
| PRACTITIONER | `network planning` | **0** | **0** | | ⚠️ ADJACENT | `footfall` | 4 | 8 |

✅ **The re-measurement AGREES with pass 60 exactly, 14 of 14 cells.** This is the first time in this KB that an
inherited nomination has been independently reproduced rather than corrected — worth recording, because `3047-R2`
has so far only ever caught DISAGREEMENTS and its value when it agrees was untested.

### 1.2 🥇 THE SUBSTRATE PROBE PASS 60 ORDERED WAS RUN, AND IT PARTLY DEFEATS THE NOMINATION — HONESTLY

Pass 60 wrote: *"if `geospatial`, `H3`, `OSM` or `routing` read heavily, the SUBSTRATE is censused even though the
retail application is not."* **Run, with every count sense-checked rather than printed:**

| Token | Files | Hits | What the hits ACTUALLY are |
|---|---|---|---|
| `valhalla` | **6** | **38** | 🔴 **THE ROUTING ENGINE ITSELF** — `valhalla/valhalla` (6,481★) already published in this KB, paired with `Project-OSRM/osrm-backend` (8,237★) |
| `routing` (word-anchored) | 7 | 62 | **MIXED** — payment-orchestrator routing and LangGraph agent routing, plus the genuine road-routing lines above |
| `OSM` (word-anchored) | 5 | **13** | Genuine OpenStreetMap references |
| `geospatial` | 5 | 7 | Genuine — incl. FAO's geospatial platform, MIT |
| `openrouteservice` | 2 | 3 | Genuine — the isochrone engine, already named |
| `H3` (word-anchored) | **0** | **0** | TRUE ZERO |
| `geopandas` / `osmnx` / `postgis` / `shapely` / `kepler.gl` / `overpass` | **0** | **0** | TRUE ZERO, all six |

🔴 **VERDICT, DECLARED AGAINST MY OWN NOMINATION: the ROUTING ENGINE layer of the substrate IS censused and the
ANALYSIS layer is not.** The two engines that compute an isochrone are already in this KB — but they were censused
as a **delivery/last-mile** substrate, and nothing that consumes an isochrone to *choose a site* exists here. 📌
**The nomination survives, but in a narrowed form that pass 60 did not state: the plane is not virgin, it is
HALF-BUILT, and the missing half is the half that does the retail reasoning.** A pass that printed only the 14
zeros of §1.1 would have called this plane virgin and been wrong.

### 1.3 🥇🥇 THE HIGHEST-COUNT TOKEN ON THE PLANE IS 100 % THIS KB'S OWN METATEXT — AND IT HIDES A TRUE ZERO

`census` reads **379 hits across 8 of 8 files** — the largest count of any token probed. **Every sampled hit is
this KB talking about itself:** *"An anchored census confirmed the hole"*, *"the only card-present repo in this
census"*, *"THE REPO CENSUS WAS NOT MEASURING SUPPLY"*. 📌 **Zero hits are the US Census Bureau, or any national
statistical office — which is the single most important DATA INPUT to trade-area analysis.**

🔴 **This is the metatext-accumulation species at its most dangerous yet, and the danger is new.** Previously
metatext merely inflated a count. Here it inflates the count of a token whose *real* referent is the plane's
central data source, so the instrument reports **379** for a thing the KB knows **nothing** about. **A token that
reads 379 and means 0 is worse than a token that reads 0**, because only the second one is honest. => **Proposed
law `61-L1`: a token that is ALSO this KB's own methodological vocabulary can never be used as a coverage probe,
in either direction.** Candidates already visible: `census`, `probe`, `plane`, `gate`, `anchor`, `instrument`.

### 1.4 🥇 `OSM` ⊂ `cosmetics` — THE SUBSTRING SPECIES, CONTAMINATED BY THE INDUSTRY'S OWN PRODUCT CATEGORY

Word-anchored `OSM` = **13**. Unanchored `OSM` = **180**. **13.8× inflation.** The contaminant, measured:

| Fragment | Count | Source |
|---|---|---|
| `cosm` | **147** | **`cosmetics` / `cosmetic`** — a major retail product category, censused by this KB at pass 48 |
| `Cosm` | **18** | same, capitalised |
| `JOSM` | 2 | genuine (the OpenStreetMap editor) |

🔴 **Media pass 125 found `MIT` ⊂ `permit`, where the contaminant was that plane's central REGULATORY term. This
is the same species with the contaminant being this industry's central PRODUCT term.** 📌 **Two industries, two
passes, two different parts of speech, one mechanism — so the rule generalises: the contaminant of a 2–4 character
probe is drawn from the HOST DOMAIN'S OWN VOCABULARY, which is exactly the vocabulary a domain KB is densest in.
Short probes are MOST unreliable precisely where they are MOST used.** `H3`'s true zero was re-checked
word-anchored for the same reason and holds.

## §2 Method commitments for pass 61, binding, written before any result exists

1. **Run the COMMITTED instruments, never re-derive them.** `compose/pass57_mitnorm.py` (present, 5,102 B) for
   every MIT file; `compose/pass56_tablegate.py` (present, 4,476 B) as the table gate before commit.
2. **Verify every published URL live** (`curl -sI`) immediately before the commit, and publish the count.
3. **Read licences from the BYTES on the MEASURED `default_branch`**, never from `license.spdx_id` alone.
4. **Word-anchor every short probe** before believing any count (§1.4), and **sense-check every non-zero**
   (§1.2–§1.3) rather than printing it.
5. 🔴 **DEBT 1 INHERITED FROM THE FLEET (media 125): seal the AXIS, leave the QUANTIFIER OUT.** No prediction in
   §4 of this file may contain "never", "always", "no region" or "none" as its operative claim. **`61-P4` as
   inherited contains "No region will regulate…" — it is tested AS WRITTEN because it is already sealed, but the
   failure mode is named in advance here, not discovered conveniently afterwards.**
6. **All four regions written, gaps DECLARED not filled.** No LATAM-only section.
7. **ZERO outward actions** — no issues, no PRs, no comments. No human is watching this run live.
8. 🔴 **`61-P7` is a prediction about MY OWN INSTRUMENT failing.** It must be adjudicated by the context
   instrument, and I may not quietly resolve it with the token printer.

## §3 Scorecard — written AFTER results existed, and marked as such

**Every verdict below was adjudicated against §4 of `predictions_pass60.md` as SEALED, not as convenient.**

| # | Verdict | Evidence |
|---|---|---|
| **61-P1** | 🥇 **CONFIRMED at full strength** | `compose/pass57_mitnorm.py` **RUN** (not re-derived) on 11 MIT files → **`fe2a9817987f` / 1020, 11 of 11.** Hardest instance: `valhalla/valhalla`'s `COPYING` — **1,135 B raw** (pass 57's range was 1,057–1,087), **two** copyright lines, Markdown double-spaces, non-standard filename, behind a **44-byte pointer**, API `NOASSERTION` — lands exactly on the constant |
| **61-P2** | ✅ **CONFIRMED, and by a wide margin** | Threshold was >40 %. Measured on the 25-repo census: **60.0 % licensed per API, 68.0 % per BYTES, 64.0 % permissive (MIT/Apache/BSD) per bytes.** Pass 60's craft plane measured ~8–11 %. **This was the designated POSITIVE control for pass 59's law that licence discipline is inherited from the framework, and the law passes its positive control** |
| **61-P3** | 🔴 **FALSIFIED as sealed — CONFIRMED only as a regional claim** | Sealed: *"the first plane where the binding licence is on DATA rather than CODE."* Measured: **US** — census data is **public domain by statute**, so the GPL substrate binds → **CODE**. **OSM** — ODbL share-alike on a publicly-used derived database → **DATA**. **LATAM** — a **land-use certificate** binds, which is not a licence at all. **Three regions, three different binding constraints** |
| **61-P4** | 🔴 **FALSIFIED on its operative clause — the AXIS held** | Sealed: *"No region will regulate site selection as such."* **France's CDAC is an authorisation regime for commercial site establishment, triggered at 1,000 m²; Japan's 大規模小売店舗立地法 requires notification plus an 8-month standstill.** Both are retail-specific and named. 🥇 **But the axis underneath was right and richer than predicted: France DECIDES, Japan DELAYS — same goal, opposite instrument, so the split is REGIONAL** |
| **61-P5** | 🔴 **FALSIFIED — a 15-run streak ends** | Same query, both sorts: **`sort=stars` → 3 on-plane of 8; `sort=updated` → 0 of 8.** Cause diagnosed and it is **not sort order**: `site` ⊂ `website`, and every `sort=updated` hit was a retail web page. **Stars filtered them only by accident, because websites do not accumulate stars** |
| **61-P6** | ⚠️ **SPLIT — weak claim CONFIRMED, strong claim FALSIFIED** | Disagreement recurred **twice** (`dungnotnull`, `terminological/arear` — both MIT by bytes, `NOASSERTION` by API). But the strong form — *byte-identical licence files, different API verdicts* — **did not reproduce**: three Apache files are md5-identical (`86d3f3a9…`) and **all three returned Apache-2.0**. **The detector is DETERMINISTIC on identical bytes, 3 for 3** |
| **61-P7** | ⚠️ **FALSIFIED ON ITS NAMED SENSE, CONFIRMED ON ITS STRUCTURE** | Predicted `catchment`'s dominant GitHub sense would be **hydrology**. Measured on the quoted query's top 10: **hydrology is 2** (wastewater, stormwater); the dominant sense is **"Floating Catchment Area" / 2SFCA — a health-services accessibility method — at 4**, plus 2 service-area tools. **Only 1 of 10 is retail**, so the displacement claim is right and the named sense is wrong. 🥇 **And the displacing sense is MORE useful than the prediction: 2SFCA is directly adaptable to retail accessibility** |

**Tally: 2 clean hits (one 🥇), 3 falsified, 2 split.** 📌 **The three falsifications are worth more than the two
hits, and two of them share one cause.**

### 3.1 🥇🥇 THE PASS'S OWN STRONGEST RESULT — TWO PREDICTIONS FAILED THE SAME WAY, AND §2.5 CALLED IT

`61-P3` and `61-P4` both asserted a **global constant** where the truth is **regional**. §2.5 of this envelope,
written before any search, named *"never / always / no region / none"* as the operative words of a false claim and
recorded that `61-P4` contained one. **It broke exactly there.** 📌 **`media` 125 failed identically
(*"never film-specific"* → a Westchester County permit) and left the fleet DEBT 1. Three consecutive fleet passes,
three industries, the same shape: the AXIS survives, the QUANTIFIER dies.** => **`61-L4` is promoted from debt to
law. Naming the failure mode in advance did NOT prevent it — because the prediction was already sealed — which is
the strongest argument for applying `61-L4` at SEALING time, not at adjudication time.**

### 3.2 Instrument findings, all five of them

- 🔴 **`61-L1` — the metatext token.** `census` reads **379 hits in 8 of 8 content files**, the largest count on
  the plane, and **100 % of sampled hits are this KB talking about its own surveys.** Zero are the Census Bureau,
  the plane's central data input. **A token that reads 379 and means 0 is worse than one that reads 0.**
- 🔴 **`61-L2` — the unquoted multi-word query.** `catchment area in:name,description` returns **415** and its top
  12 by stars are **100 % junk** (Bee Movie scripts, torrent lists, a surviv.io clone) because GitHub matched the
  terms separately. **Quoted: 207, and 10 of 10 are genuinely about catchment areas.** **Caught by reading, not
  by counting — the defect was in MY query.**
- 🔑 **`61-L3` — a licence constant must name its instrument.** Proved at both ends of the scale: MIT raws of
  **1,061–1,135 B** all normalise to **1020**, and **two files of exactly 44 B share no mechanism at all.**
- 🔴 **`61-L4` — seal the axis, never the quantifier** (§3.1).
- 🔴 **The existence gate was broken and the break was invisible.** `gh api repos/{slug}` returned non-zero for
  **25 of 25 present repositories** because the failure was **HTTP 403 (not authorised), not 404 (absent)**.
  **Fifth consecutive fleet pass whose defect was in the MEASURER.** Repaired with `search/repositories` +
  `repo:` qualifier, **positive and negative controls asserted before the corpus scan**. ⚠️ **Declared limit: the
  422 message itself conflates "does not exist" with "you lack permission", so even the repaired gate proves
  existence only against a public index.**

### 3.3 🔴 THE CJK LIMIT — the fleet's phrase gate is a Latin-script instrument

`phrase_gate_v11` compares a spaced phrase to its concatenated form. **In Chinese and Japanese there is no
concatenated form, because there were never spaces to remove.** `商圈` (the exact APAC term for a trade area)
returns **381** in name+description, topped by a book list and an x86 tutorial (`电商` supplies 商, `朋友圈`
supplies 圈); `立地` returns **3,725**, topped by an AI model gateway (via 本地). 📌 **This pass therefore could
NOT census the APAC vocabulary on its own terms and says so, rather than reporting the Latin-script result as
coverage.** 🔴 **Registered as a RESEARCH DEBT for the fleet, not quietly dropped.**

### 3.4 Hygiene

- **Table gate** (`compose/pass56_tablegate.py`, committed instrument, run on the DIRECTORY per pass 60's
  warning): **6,463 data rows · 1,122 headers · 1,122 separators · 0 empty data rows · 0 marker-as-data · exit 0**,
  controls asserted pre-scan. **Pass 60 published 6,299 rows; +164 is this pass's tables.** ⚠️ **A 12,410 figure
  appears in the fleet's rotation status — that is `media-kb`'s count, not retail's. Checked rather than
  assumed.**
- **URL verification: 37 of 37 GitHub slugs re-verified LIVE immediately before the commit, 0 dead.** ⚠️
  **`curl -sI https://github.com/...` is refused at this session's proxy (403), so verification used the repaired
  gate; the obligation names `curl` and the substitution is declared, not hidden.** ⚠️ **2 non-GitHub URLs
  (`ofbiz.apache.org`, `openalternative.co`) were refused at the proxy and are published marked
  "reported only — URL NOT VERIFIED".**
- **Licences read from BYTES on the MEASURED `default_branch`.** **4 of 15 platform repos (26.7 %) are on neither
  `main` nor `master`** (`develop`, `dev-2.x`, `20.0`) — higher than media 125's 18.2 % / 18.5 %.
- **Declared limit:** the 25-repo census is **CURATED, not random**; its percentages are the percentages **of this
  census**. Per `3047-R2` the star range is reported **per layer** (agent 0–4, application 1–39, model 1–12,
  substrate 13–351, platform 1,211–56,570), never as one plane figure.
- **ZERO outward actions: 0 issues, 0 PRs, 0 comments, 0 contacts.** ⚠️ **And the case was real again:
  `dungnotnull` could be told that moving its Framework Citations out of `LICENSE` into `CITATION.cff` would make
  its agent discoverable as MIT; `aniket-work/SiteScanner-AI` that it has 4 stars and no grant. No human is
  watching this run live => DECLARED AND NOT TAKEN.**
- ⚠️ **Environment: `gmilano/retail-kb` required `add_repo` (`access: push`) — 9th consecutive industry.**

## §4 Sealed, falsifiable predictions for PASS 62

🔴 **Sealed now. Pass 62 must not treat any of §1–§3 as its own, and must RE-MEASURE every count below
(`3047-R2`) rather than inherit it.**

**Plane nominated for pass 62: RETAIL SHRINKAGE / LOSS PREVENTION & ORGANISED RETAIL CRIME.** Probed over the
eight content files at pass 61 close, **word-anchored** per `61-L1` and `§1.4`:

| Probe kind | Token | Files | Hits | | Probe kind | Token | Files | Hits |
|---|---|---|---|---|---|---|---|
| LABEL | `shrinkage` | **0** | **0** | | PRACTITIONER | `loss prevention` | **0** | **0** |
| LABEL | `organised retail crime` | **0** | **0** | | PRACTITIONER | `shoplifting` | **0** | **0** |
| BODY | `ORC` (word-anchored) | **0** | **0** | | PRACTITIONER | `EAS` (word-anchored) | **0** | **0** |
| PRACTITIONER | `sweethearting` | **0** | **0** | | ES | `merma` | **0** | **0** |

⚠️ **Pre-declared contamination risks, named BEFORE pass 62 searches, per this pass's own laws:** `shrink` ⊂
`shrinkage` and is also a React/CSS term; `ORC` collides with Oracle, ORC file format and fantasy; `EAS` collides
with Electronic Article Surveillance, Emergency Alert System and `eas` build tooling; `loss` is a machine-learning
term with certain heavy contamination. 🔴 **Word-anchor and sense-check every one; do NOT print a count.**

| # | Prediction | Falsified by |
|---|---|---|
| **62-P1** | MIT's normalised value will **again** be **`fe2a9817987f` / 1020**, measured by **RUNNING `compose/pass57_mitnorm.py`**. 🔑 **And this is now a test of `61-L3`: the prediction names its instrument, so it may only be adjudicated by running it** | Any other digest or length from that instrument |
| **62-P2** | The plane will be a **SURVEILLANCE** plane and therefore **licence-poor relative to pass 61** — under **40 % licensed by bytes** — because computer-vision shrink detection is built on vendor SDKs, not on a permissive framework stack | ≥ 40 % licensed by bytes |
| **62-P3** | 🥇 The **binding constraint will be neither code nor data licensing but BIOMETRIC/PRIVACY LAW**, and it will differ by region — **and per `61-L4` this is stated as an AXIS with no quantifier**: at least one region will treat shrink-detection video as biometric data and at least one will not | The constraint being a licence, or no regional divergence in how the video is classified |
| **62-P4** | The **sense-displacement species will strike again**, and the term it claims will be **`shrinkage`**, whose dominant GitHub sense will be **CSS/React layout or statistical shrinkage estimators**, not retail loss | `shrinkage` resolving mainly to retail loss |
| **62-P5** | 🔴 **`61-L2` will pay for itself: at least one pass-62 query will return a junk-dominated top-10 that is corrected by QUOTING the phrase**, reproducing this pass's 415→207 case on a second plane | No unquoted/quoted divergence on any pass-62 query |
| **62-P6** | **The API will disagree with the licence bytes at least once more**, and the mechanism will be a **THIRD** one — neither the appended-bibliography case nor the manifest case this pass found | No disagreement, or only the two known mechanisms recurring |

## §5 Standing method obligations — status at pass 61 close

1. ✅ **Seal the envelope BEFORE the first search.** Honoured. §0–§2 committed at **07:35:20Z** (`fa5ba41`),
   **9,263 B**, `sha256_12 213c72d579ce`, off-repo copy kept — **before the first `WebSearch` or
   `search/repositories` call.** The pointer claim was stated at its true strength (pointer-before-search), not
   inflated to pointer-before-clone.
2. ✅ **Re-measure, never repair. Run the COMMITTED instrument.** Honoured twice: `pass57_mitnorm.py` **run** on
   11 files; `pass56_tablegate.py` **run** on the directory. 🥇 **And the inherited nomination was re-measured and
   AGREED at 14 of 14 cells — the first time `3047-R2` has been vindicated by agreement rather than by catching a
   discrepancy.**
3. ✅ **Verify every published URL.** 37 of 37 GitHub slugs live, 0 dead; 2 non-GitHub URLs declared unverifiable.
4. ✅ **Read licences from the BYTES on the measured `default_branch`.** Done for all 25 census repos and 15
   platform repos; 4 of 15 were on a non-`main`/`master` branch.
5. ✅ **Word-anchor short probes; sense-check every non-zero.** Done — and it caught `OSM` ⊂ `cosmetics` (13.8×)
   and the `census` metatext (379 → 0).
6. ✅ **All four regions written, gaps DECLARED not filled.** Four `#### Pass 61` splices, one per region, inside
   the single `## Opportunities by region` block. **No LATAM-only section.** Gaps declared in every region.
7. ✅ **ZERO outward actions.** 29th consecutive pass.
8. ✅ **`61-P7` adjudicated by the CONTEXT instrument, not the token printer**, as §2.8 required — which is the
   only reason the 2SFCA displacement was seen at all.
9. 🔴 **DEBT CARRIED TO PASS 62 (one, named, not disguised):** re-attribute pass 60's *byte-identical files,
   different verdicts* case. **This pass falsified it 3-for-3 on Apache files, so pass 60's observation had a
   cause other than file content and that cause is still unknown.**
10. 🔴 **RESEARCH DEBT REGISTERED (not quietly dropped):** the CJK phrase-gate limit (§3.3) — the APAC vocabulary
    on any plane cannot currently be censused on its own terms. **`th`, `vi`, `hi`, `tl` remain unprobed for the
    third consecutive fleet pass.**
