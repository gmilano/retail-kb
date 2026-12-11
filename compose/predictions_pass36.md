---
industry: retail
region: Global
updated: 2026-12-11
---

# Sealed predictions — pass 36

**Sealed `2026-12-11T23:05:00Z`, BEFORE the first WebSearch of this pass.** Byte-verifiable: the sha256 of this
file is published in `intel/trends.md` for pass 36. The plane was chosen from measurement only (`GDSN`, `GPC`,
`GLN`, `SSCC`, `Global Product Classification` each = **0** occurrences in this KB on 2026-12-11), not from a
search.

**The plane:** the GS1 **identifier and vocabulary** layer — GTIN, company prefix, GPC classification, GDSN,
GLN, SSCC — as distinct from GS1's *code*, which this KB has already measured at length (306 `GS1` mentions,
`gs1/gs1-syntax-engine` and `gs1/GS1_DigitalLink_Resolver_CE` both Apache-2.0).

**The inherited directive** (from `media` pass 98): *"ask what licence the EMITTED ARTEFACT's vocabulary
carries."* On the media-ownership plane that answer was permissive (BODS schema = Apache-2.0), inverting the
healthcare finding. The directive names GS1 as "the most likely OWNED vocabulary in the fleet."

## Predictions

- **`36-P1` (can fail against this KB's own measurements).** The licence on GS1's *vocabulary* is **restrictive
  and non-redistributable**, inverting BACK to the healthcare shape, even though GS1's *code* is Apache-2.0 and
  already measured so here. Specifically: a GS1 company prefix is **licensed/subscription-based, not sold**, and
  GPC is **not** offered under an OSI-approved licence. **Fails if** any GS1 vocabulary artefact carries a
  permissive or CC licence permitting redistribution.
- **`36-P2` (can fail against pass 97/98's measured split).** The structural law — platform tier skews copyleft,
  pipeline/library tier skews permissive — **holds** on this plane. **Fails if** the pipeline tier is majority
  copyleft.
- **`36-P3` (checkable in code; can fail against retail pass 35).** The MIT grant-body invariant **1,020 B /
  `fe2a9817987f`** under the published rule (strip only `^Copyright (c) <year>` and the title line, collapse
  whitespace) reproduces on this pass's MIT repos. Retail pass 35 reported this invariant *failing*, so this
  prediction is live in both directions.
- **`36-P4` (checkable in code).** Apache-2.0 files in the wild are **prefix truncations** of the canonical
  11,358 B text, never variants: `canonical.startswith(found)` is True after whitespace folding.
- **`36-P5` (the unmeasurability clause, 7-for-7 across industries so far).** The statutory-artefact search terms
  `"GTIN change tracking"`, `"price accuracy tracking"`, `"unit pricing tracking"` each return **0** repos,
  while the duty they implement is real and machine-readable.
- **`36-P6` (instrument).** `gh api repos/{owner}/{repo}` is **refused** for unattached repos;
  `gh api -X GET search/repositories -f q='repo:owner/name'` is the working substitute.
- **`36-P7` (instrument).** The host allowlist still refuses primary standards/legal hosts (`gs1.org`,
  `eur-lex.europa.eu`), making this the **twelfth** consecutive pass with no primary-verified source.
- **`36-P8` (contamination).** `GTIN` is a **clean** discovery term (contamination < 2×) while `SKU` and `POS`
  are catastrophic (> 20×), as `media` pass 98 predicted for this industry.
