---
industry: retail
region: Global
updated: 2026-12-12
---

# Sealed predictions — pass 37

**Sealed `2026-12-12T11:36:38Z`, BEFORE the first WebSearch of this pass.** Byte-verifiable: the sha256 of this file is
published in `intel/trends.md` for pass 37.

**The plane: consumer-review integrity & fake testimonials.** Chosen from measurement only, not from a search:
`fake review`, `review integrity`, `consumer review`, `review authenticity`, `testimonial` and `astroturf`
each returned **0 occurrences** across this KB's 2.9 MB on 2026-12-12, while 23 other planes are written.

**The inherited directive** (`media` pass 99, `Trend 336`): *"after counting, classify the top rows by WHOSE
SIDE THEY ARE ON, and publish the star-weighted ratio."* media measured **17:1 star-weighted for the side that
DEFEATS** content provenance (one repo 30,275★ against the reference SDK's 467★) and named this plane's
analogues for retail by name: review-generation vs review-integrity. **This pass is that test.**

**Two prior data points in this KB that these predictions must not contradict** (found by measurement, before
searching): pass 31 recorded `dragonincjp-droid/fake-reviews-dmcc-drip-pricing-auditor` (MIT, created
2026-11-25, 0★) and weighed its text at **`465` ×66 vs `464` ×6**, concluding it is "primarily a 16 CFR Part
465 *fake-review* auditor with drip pricing attached". And **$53,088 per violation** is already published here
5 times (pass 30, ROSCA). ⇒ **Per pass 36's new rule, the FTC penalty figure is therefore NOT predicted below;
it is a cross-plane link to VERIFY.**

## Predictions

- **`37-P1` (INVERSION; can fail against `media` pass 99's measured 17:1).** The adversarial population exists
  on both sides here, but the star-weighted ratio runs **the OPPOSITE way** from the C2PA plane: the
  **DETECT/integrity side outweighs the FABRICATE side**, because fabricating reviews is a paid off-platform
  service while detecting them is an academic benchmark topic. **Inclusion criterion, declared now:** take the
  top 30 by stars of `q="fake review"`; classify each by PRIMARY PURPOSE into **FABRICATE** (produce or post
  inauthentic reviews/testimonials at scale), **DETECT** (identify, score or audit inauthenticity) or
  **OFF-PLANE**; the ratio is star-weighted over classified rows only. **Fails if** FABRICATE >= DETECT.
- **`37-P2` (point estimate, interval 22%).** `search/repositories q="fake review"` returns **135 +/- 30** repos.
- **`37-P3` (point estimate, interval 23%).** `q="fake review detection"` returns **44 +/- 10** repos.
- **`37-P10` (point estimate, interval 22%; jointly falsifiable with `37-P2`).** `q="fake review" language:Python`
  returns **55 +/- 12** repos. **If this exceeds `37-P2`'s measured total, one of the two is wrong by construction.**
- **`37-P4` (ceiling; inclusion criterion declared at sealing).** The most-starred repo whose **primary purpose**
  is detecting inauthentic consumer reviews — datasets and paper-code included; general sentiment-analysis
  libraries, e-commerce platforms and scrapers **excluded** — has **<= 1,500 stars**.
- **`37-P9` (ceiling; the sharp form of `37-P1`'s mechanism).** Within that same top-30 sample, repos whose
  purpose is to **FABRICATE or POST** inauthentic reviews number **<= 3**.
- **`37-P5` (checkable in code; can fail against THIS KB's pass 36, which scored it 9/9).** The MIT grant-body
  invariant **1,020 B / `fe2a9817987f`** under the published rule (strip `^Copyright (c) <year>` **and the title
  line**, collapse whitespace) reproduces on this pass's MIT repos — a **disjoint** repo set. **Fails if** any
  byte-read MIT file disagrees.
- **`37-P6` (can fail against three consecutive planes).** The structural law — platform tier skews
  copyleft/proprietary, pipeline/library tier skews permissive — **holds**. **Fails if** the library tier is
  majority copyleft.
- **`37-P7` (the unmeasurability clause, 7-for-8 after pass 36 broke it).** `"review velocity tracking"`,
  `"endorsement disclosure tracking"` and `"testimonial compliance tracking"` each return **0** repos, while the
  duty they implement is real and machine-readable.
- **`37-P8` (regional, four legs, ONE claim; `media` p99's four-leg prediction failed 2/4 productively).**
  **All four regions have an IN-FORCE prohibition on fake consumer reviews** as of 2026-12-12 — North America
  (16 CFR Part 465), EMEA (UK DMCC 2024 + EU Omnibus), APAC (China AUCL), LATAM (Brazil CDC). **Fails if** any
  one region lacks an in-force instrument.

**Not predicted, by rule:** the noise/contamination probe and `compose/pass32_licfp.py` are **inherited
instruments — they are EXECUTED this pass, not predicted** (`media` p99: three consecutive passes where
executing beat predicting).
