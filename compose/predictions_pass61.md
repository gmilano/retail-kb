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
