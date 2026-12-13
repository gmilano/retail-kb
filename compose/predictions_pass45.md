---
industry: retail
region: Global
updated: 2026-12-13
---

# Sealed predictions — pass 45 (retail)

**Sealed before the first `WebSearch` and before the first `search/repositories` call of this pass.**
A copy is held outside the repository and re-verified with `cmp` before scoring.

**Plane chosen:** **precious-metal hallmarking and fineness marking** — *this ring is sold as 18 karat: who
says so, in what mark, carrying which identifiers, recorded in whose register, and is that mark a
PERCENTAGE, a SYMBOL SET, or a PER-ITEM UNIQUE ID?*

**Why this plane answers pass 44's nomination.** Pass 44 nominated a *shape* and withheld the duty: a retail
duty whose compliance artefact is a **FIELD DEFINITION rather than a calculation** — where getting it right
means storing the right attribute in the right shape, and there is nothing to compute. Hallmarking is that
shape in an unusually literal form, because the compliance artefact is **a mark**:

- **Field definition, not calculation:** a fineness number from a closed statutory set (999/958/916/750/585/
  375 for gold), a sponsor/maker's mark, an assay office mark, an optional date letter — and, in India, a
  **six-character alphanumeric HUID stamped per item and bound to a government register row**. There is no
  determination to compute: assay is a laboratory measurement, and everything downstream is identifier
  plumbing.
- **Universally deployed, invisibly:** every jewellery retailer in the UK and India operates this capability
  daily, inside POS, inventory and certification software. **`R44-3` predicts the repository census reads
  ~0 against that deployment.**

**Virginity declared honestly:** `hallmark`, `hallmarking`, `precious metal`, `jewel*`, `assay`, `fineness`
and `HUID` return **0 literal matches** across all eight KB files, measured before sealing. This duty is not
in pass 44's forbidden list of 44 planes, and it is not a near-neighbour of pass 44's textile labelling: a
different instrument family, a different artefact (mark, not percentage-by-weight declaration), and a
different enforcement body (assay offices / BIS, not consumer-protection regulators).

**Governing instruments I expect to be load-bearing** (named from memory, all **UNVERIFIED** until checked):
the UK Hallmarking Act 1973 and the four UK assay offices (EMEA); the Vienna Convention on the Control of
the Fineness and the Hallmarking of Precious Metal Objects, which I expect to be **optional and NOT an EU
instrument** (EMEA); the US National Gold and Silver Stamping Act, 15 U.S.C. §§294–300, plus the FTC
Jewelry Guides at 16 CFR Part 23 (North America); India's BIS **mandatory hallmarking** order with per-item
**HUID** (APAC); and, in LATAM, **I expect to find no mandate at all** and to have to write that down.

⚠️ **Standing rule inherited from passes 43–44: a repository slug inside a sealed envelope confers no
existence.** No slug is written below. Every published slug must be resolved by a batched `repo:` call.

⚠️ **Errand 1 from pass 44 is binding on this pass:** licence bytes are captured with `curl -o` +
`stat -c%s`, never `$(curl …)`, because command substitution strips the trailing newline and every byte
length this fleet published before pass 44 is exactly one byte low.

---

## The predictions

Honest medians with signed error published on scoring. The retired "state it low" heuristic is not used.

### `45-P1` — token census (medians, order-of-magnitude bands)

| token | predicted repo count | predicted on-plane rows in top 10 |
|---|---|---|
| `hallmark` | 1,500 (contaminated: the English word, plus Hallmark Cards and Hallmark Health) | 0 / 10 |
| `hallmarking` | 8 | 4 / 10 |
| `assay office` | 0 | — |
| `HUID` | 40 (contaminated: "hardware unique id", "host UID") | 0 / 10 |
| `BIS hallmarking` | 2 | 2 / 2 |
| `precious metal` | 120 | 1 / 10 |
| `karat` OR `carat` | 300 (contaminated: Carat the fashion/anime name, and `carat` CSS/JS packages) | 1 / 10 |

**Scored as:** each count within **3×** of the median is a HIT; the on-plane column is scored separately.

### `45-P2` — the `R44-3` test itself, stated so it can die

**Prediction: ≤ 2 repositories in all of GitHub implement the hallmark/fineness/HUID data model under a
permissive licence.** Implementation means: encodes the fineness vocabulary, the mark components or the
HUID format as data structures a program can validate against.

🔴 **Falsifier, stated in advance: if a permissive tier of ≥ 10 repositories implements the mark or HUID
model itself, `R44-3` is DEAD on its first independent test, and `R43-2`/`R44-1` carry the KB alone.**

### `45-P3` — exclusive set with FOUR arms (pass 44 errand 3, extended)

Exactly one of these describes the open tier for this duty. Predicted: **(b)**.

- **(a)** The tier is **empty** — no repository addresses the duty at all.
- **(b)** The tier **exists but is unlicensed or non-permissive** — code exists, Globant cannot build on it.
- **(c)** The tier exists and is **permissive and on-plane** (kills `R44-3`).
- **(d)** The tier exists only as **commercial/closed** software with no public repository.

A fifth outcome — *the tier is a mixture with no majority arm* — is recorded as a FAIL of the instrument,
not as a HIT for the nearest arm.

### `45-P4` — the adversarial / adjacent ratio

The adjacent arm is **gold-price trackers, bullion calculators and jewellery storefront templates**.
**Predicted ratio of adjacent stars to compliance stars: > 100 : 1**, and the largest single adjacent
repository exceeds **2,000 ★** while the largest compliance repository is under **100 ★**.

### `45-P5` — the regional shape

**Predicted: the four regions carry FOUR DIFFERENT KINDS of artefact for one physical object** — a
per-item government ID (APAC/India), a struck physical mark with statutory exemption weights (EMEA/UK), a
quality-claim disclosure rule with no mark requirement (North America), and **no mandate located**
(LATAM). I predict at least one region returns nothing and must be written down as a gap.

### `45-P6` — licence metrology under the repaired capture method

MIT measured with `curl -o` + `stat -c%s` reproduces at **1,087 B** (pass 44's corrected figure) with a
stable `sha256₁₂` across owners; Apache-2.0 lands in **11,357–11,360 B**; GPL-3.0 at **35,149 B**.
**Predicted: 6/6 reproduction on owners this KB has not previously measured.**

### `45-P7` — invented controls return zero

Two tokens invented for this pass — `hallmark-fineness-engine` and `huid-assay-validator` — return
**0 repositories each**. A non-zero result on either invalidates the whole census.

### `45-P8` — the farm gate fires at least once

**Predicted: at least one owner in the niche-token results holds ≥ 3 near-identical repositories** (the
generated-farm or registry-mirror shape of passes 41, 43 and 44). On a niche token a farm can be the entire
visible population, so the gate runs **before** any 0★ artefact is called article-precise.

### `45-P9` — contrarian call, against my own `R44-3`

**I predict the capability is NOT absent but RELOCATED: it lives inside jewellery-specific POS/ERP
verticals and inside the government's own portal, neither of which any plane token can see.** If instead I
find the capability genuinely absent — nobody implements it anywhere, including vertically — then the
honest reading is that the duty is served by **paper and a punch**, and `R44-3` is right for the wrong
reason.

### `45-P10` — primary-regulator access

**Predicted: no primary regulator text is readable.** `bis.gov.in`, `assayoffice*.co.uk`, `legislation.gov.uk`
and `ftc.gov` are predicted to fail DNS or be unreachable, making this the **15th consecutive pass** with
no primary source and forcing every statutory number in this pass to be labelled secondary.
