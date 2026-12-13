---
industry: retail
region: Global
updated: 2026-12-13
---

# Sealed predictions — pass 46 (retail)

**Sealed before the first `WebSearch` and before the first `search/repositories` call of this pass.**
A copy is held outside the repository and re-verified with `cmp` before scoring.

**Plane chosen:** **the consumer warranty-TERMS duty** — *this product carries a written warranty: is it
DESIGNATED from a closed vocabulary, which enumerated terms must its text contain, must a prescribed form of
words appear VERBATIM, and must the document be readable BEFORE the sale?*

**Why this plane answers pass 45's nomination.** Pass 45 nominated a *shape* and withheld the duty: a retail
duty that is **decades old, legally uncontested, actively enforced, and carries no forthcoming deadline**,
because *a clock recruits developers* and every plane this KB has measured so far has had one. The warranty-
terms duty is that shape in four regions at once:

- **Old:** US Magnuson-Moss Warranty Act 1975 with 16 CFR Parts 701/702/703; Brazil's CDC (Lei 8.078) 1990;
  Australia's consumer-guarantee regime carrying a *prescribed text*; Mexico's LFPC warranty articles.
- **Uncontested:** no constitutional challenge, no repeal campaign, no industry fight I am aware of.
- **Enforced:** FTC warranty-tying actions and consent orders; PROCON and PROFECO act on *termo de garantia*.
- **🔴 NO CLOCK AT ALL:** no transposition date, no phase-in, no review deadline. This is the first plane in
  46 passes selected *because* it has no deadline.
- **Field-definition shape (`R45-1`'s own subject matter):** a **two-value closed vocabulary** (`Full` /
  `Limited`), an **enumerated disclosure list**, and — in APAC — a **statutorily prescribed string**. There
  is nothing to compute; compliance is storing the right attribute in the right shape and rendering it.

**Virginity declared honestly, measured before sealing:** `Magnuson` **0**, `full warranty` **0**,
`limited warranty` **0**, `701.3` **0**, `pre-sale availability` **0**, `warranty against defects` **0**,
`lemon law` **0**, `Song-Beverly` **0**, `8.078` **0**, `1999/44` **0** literal matches across all eight KB
files. ⚠️ **Declared near-neighbour: pass 29 (the repair-obligation plane).** `warranty` occurs 52× there,
but every occurrence is the *remedy* side — a warranty-expiry DATE on an order line, an RMA flow, a
guarantee period computed from a remedy election. **This pass measures the DOCUMENT, not the remedy:**
designation, enumerated terms, prescribed wording, pre-sale availability. Different artefact, different
enforcement hook. I record the adjacency rather than denying it.

**Governing instruments I expect to be load-bearing** (named from memory, all **UNVERIFIED** until checked):
MMWA 15 U.S.C. §§ 2301–2312, the designation rule at § 2303, the disclosure rule at 16 CFR 701.3 and the
Pre-Sale Availability Rule at 16 CFR 702 as amended ~2015–2016 to permit online posting (North America);
Directive (EU) 2019/771 Art. 17 on commercial guarantees, descending from 1999/44/EC, plus the UK Consumer
Rights Act 2015 (EMEA); the Australian Consumer Law's **mandatory wording for a warranty against defects**,
which I expect to be a verbatim statutory string, plus India's Consumer Protection Act 2019 (APAC); and
Brazil's CDC Arts. 26 and 50 plus Mexico's LFPC Arts. 77–79 (LATAM).

⚠️ **Standing rule inherited from passes 43–45: a repository slug inside a sealed envelope confers no
existence.** No slug is written below. Every published slug must be resolved by a batched `repo:` call.

⚠️ **Pass 45's five errands are binding on this pass:** (1) prove a licence absence by **listing the root
tree**, never a path list; (2) publish `(bytes, sha256₁₂)` as a **provenance fingerprint**, never a
constant; (3) declare the **UNIT** of any exclusive set inside the envelope; (4) run the **farm gate before
praising** an artefact; (5) report the **false-friend ratio and the adjacent-market ratio as two numbers**.

---

## The predictions

Honest medians with signed error published on scoring. The retired "state it low" heuristic is not used.

### `46-P1` — token census (medians, order-of-magnitude bands)

**UNIT: repositories returned by `search/repositories`, no star filter.**

| token | predicted repo count | predicted on-plane rows in top 10 |
|---|---|---|
| `magnuson moss` | 3 | 2 / 3 |
| `warranty disclosure` | 25 | 1 / 10 |
| `"termo de garantia"` | 15 | 3 / 10 |
| `warranty tracker` | 900 (the consumer-app flood) | 0 / 10 |
| `consumer guarantees` | 60 (contaminated: software warranty disclaimers) | 1 / 10 |
| `warranty management` | 700 | 2 / 10 |
| `garantia legal` | 20 | 1 / 10 |

**Scored as:** each count within **3×** of the median is a HIT; the on-plane column is scored separately.

### `46-P2` — the `R45-1` test itself, stated so it can die

**`R45-1`** holds that an open tier on a field-definition duty is **shallow rather than empty**, and that
reported emptiness is an artefact of the **star filter**. Pass 45 is its only measurement and it is its own.

🥇 **My contrarian call, which is the real content of this pass: `R45-1` CONFLATES TWO CLAIMS.** It is
almost certainly true that *the 0★ tier is populated* — and almost certainly false that *the duty is
therefore served*. I predict the no-star census returns **hundreds of rows**, of which **≤ 3 implement the
duty** (designation vocabulary, enumerated disclosure fields, or the prescribed string as validatable data).
The 0★ tail on this plane should be **personal warranty-receipt trackers**, not compliance code.

🔴 **Falsifier, stated in advance:** if dropping the star filter surfaces **≥ 10 repositories that encode
the designation vocabulary, the enumerated terms or the prescribed wording**, then `R45-1` is right in the
strong form, my contrarian call is dead, and the star filter has been the fleet's main source of false
emptiness for 46 passes.

🔴 **Second falsifier:** if the 0★ tier is *genuinely empty* — not populated-but-off-plane — then `R45-1`
is dead outright and old uncontested duties are served entirely by commercial software.

### `46-P3` — exclusive set, FIVE arms, UNIT DECLARED

**UNIT: repositories (not stars, not capability).** Exactly one arm describes the open tier. Predicted: **(e)**.

- **(a)** The tier is **empty** at every star level, including 0★.
- **(b)** The tier exists but is **unlicensed or non-permissive**.
- **(c)** The tier exists and is **permissive and on-plane** (kills my contrarian call, confirms `R45-1` strongly).
- **(d)** The tier exists only as **commercial/closed** software with no public repository.
- **(e)** The tier is **populated at 0★ but OFF-PLANE** — many repositories, almost none addressing the duty.

A sixth outcome — *a mixture with no majority arm* — is recorded as a FAIL of the instrument, not a HIT for
the nearest arm. **This is pass 45 errand 3 and media pass 101's third-arm rule, both honoured: arm (a) and
arm (e) exist precisely so that an empty or a decoy plane returns information rather than two failures.**

### `46-P4` — TWO ratios, reported separately (pass 45 errand 5)

- **False-friend ratio** (same token, wrong meaning — software warranty *disclaimers* in licence text):
  predicted **> 50 : 1** by repository count.
- **Adjacent-market ratio** (consumer warranty-tracking apps and extended-warranty storefronts vs
  compliance implementations): predicted **> 300 : 1** by stars, with the largest adjacent repository above
  **1,500 ★** and the largest compliance repository **under 50 ★**.

Conflating these two has inflated three prior passes' headline figures. They are two numbers here.

### `46-P5` — the regional shape

🥇 **Predicted: this is the FIRST plane in this KB where ALL FOUR REGIONS carry a real mandate** — no region
has to be written down as absent. I further predict the four mandates differ in *kind*: a **designation from
a closed vocabulary** (North America), a **minimum guarantee period that cannot be contracted away**
(EMEA), a **prescribed verbatim string** (APAC/Australia), and a **document-of-record with a statutory name**
(LATAM, *termo de garantia*). If any region returns nothing, I will write that down.

### `46-P6` — licence metrology as a provenance fingerprint, not a constant

Per `R45-4`, no byte length is treated as a licence test. **Predicted: `(bytes, sha256₁₂)` pairs reproduce
exactly within an upstream and DIFFER across upstreams**, and at least one shared upstream is detected for
free by a matching hash on two unrelated owners. Bytes captured with `curl -o` + `stat -c%s`, never
command substitution.

### `46-P7` — invented controls return zero

Two tokens invented for this pass — `magnuson-designation-validator` and `termo-garantia-engine` — return
**0 repositories each**. A non-zero result on either invalidates the whole census.

### `46-P8` — the farm gate fires, and fires BEFORE any praise

**Predicted: at least one owner in the niche-token results holds ≥ 3 near-identical repositories.** The gate
runs before any 0★ artefact is called article-precise (pass 45 errand 4). On this plane the farm risk is
high because `warranty tracker` is exactly the shape of a generated-app portfolio.

### `46-P9` — licence absence proven by ROOT-TREE LISTING only

**Predicted: ≥ 2 repositories published in this pass have no licence file**, and every such absence is
established by **listing the repository root tree**, never by probing a path list. Three consecutive passes
widened a sieve instead of replacing it; this pass retires the sieve. **A disagreement between the API
licence badge and the tree listing is evidence about the INSTRUMENT, not the repository.**

### `46-P10` — primary-regulator access

**Predicted: no primary regulator text is readable.** `ftc.gov`, `ecfr.gov`, `legislation.gov.au`,
`planalto.gov.br` and `eur-lex.europa.eu` are predicted to fail DNS or be unreachable, making this the
**16th consecutive pass** with no primary source and forcing every statutory number in this pass to be
labelled secondary. 🥇 **On THIS plane that is more expensive than usual, because one of the findings I
expect — a prescribed verbatim string — IS the primary text, and a paraphrase of it is worthless.**
