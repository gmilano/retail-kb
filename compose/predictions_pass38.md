---
industry: retail
region: Global
updated: 2026-12-12
---

# Sealed predictions — retail pass 38

**Plane:** the **net-quantity (average quantity / "e"-mark) & unit-price disclosure** plane.

**Sealed 2026-12-12T23:35:00Z, BEFORE the first WebSearch and before any `search/repositories` call of
this pass.** Hash published in `agents/trending.md` after scoring. Scored id-by-id, with the **signed
error** stated for every point estimate, not merely HIT/MISS (`media` pass 100's standing warning:
`healthcare` failed both numeric predictions HIGH, `media` then aimed LOW and `100-P1` *still* came in
high at predicted 8 / actual 6).

## Why this plane, and why it is not `media`'s nomination

`media` pass 100 nominated the EU **Digital Product Passport** (spec arm) against the **14-day right of
withdrawal** (no-spec arm). **Both arms are already spent in this KB** — DPP at pass 32 (`ESPR` = 27 hits,
`2024/1781` = 2) and withdrawal in the pass-4 returns & recovery plane (`2011/83` = 5 hits). Measured
before accepting the nomination. 📌 **A nomination from another industry must be checked against the
receiving KB's own coverage before it is run; `media` could not see retail's pass list.**

This plane is chosen instead because it **decomposes `media`'s law rather than replicating it**. Trend 148
currently reads: *only a machine-readable spec **with a near date** moves the open tier.* That is a
**conjunction**, and no pass has yet separated the conjuncts. This plane separates them:

- **Spec arm — average quantity / the "e" mark** (Dir 2007/45/EC; Dir 76/211/EEC Annex I–II; OIML R87).
  This is the most completely specified duty the fleet has ever measured: a **statutory statistical
  sampling procedure** with numeric **Tolerable Negative Error** tables, defined sample sizes and
  explicit pass/fail criteria. It is pure arithmetic, fully written down — **and it has NO near date. It
  has been in force since 1976.**
- **No-spec arm — unit price / price-per-unit display** (Dir 98/6/EC Art. 4). EU-wide since 1998,
  enforced at shelf level, **no format whatsoever**.

⇒ If the spec arm's permissive tier is **also** near-empty, then **the NEAR DATE is the operative
conjunct and the spec alone is inert** — which would be the first decomposition of Trend 148 in the fleet.

## Predictions

| id | prediction | why |
|---|---|---|
| `38-P1` | **Point estimate: 3 genuine, live, on-plane permissive repos** across BOTH arms combined, band **0–7**. I state the direction explicitly: the fleet's numeric predictions have failed **HIGH** three passes running, so a low estimate is itself the correction under test. | `repos/foundations.md:2303` already asserts no unit-price checker and no net-content sampling tool exist. |
| `38-P2` **(TRANSFER — the fleet's highest-yield line)** | `media`'s Trend 148 **transfers in its WEAK form only**: the no-spec (unit-price) arm is near-empty, **AND the fully-specified e-mark arm is ALSO near-empty (≤2 genuine permissive repos)**. ⇒ **spec WITHOUT a near date does NOT move the tier.** | Isolates the date conjunct. This is the prediction I am most confident in and therefore, per `media`'s moral, the one most likely to produce the headline. |
| `38-P3` | **MUTUALLY EXCLUSIVE with `38-P4`.** The automatable stage of the unit-price duty sits at **shelf-edge / label RENDERING** (ESL, label templates, print pipelines). | One arm must fail by construction. |
| `38-P4` | **MUTUALLY EXCLUSIVE with `38-P3`.** It sits **upstream, in PRICE-FILE / MASTER-DATA VALIDATION** — arithmetic on data the retailer already holds, before anything is printed. **I predict P4 and declare P3 the sacrificial arm.** | The KB's own note calls it "arithmetic on data a retailer already holds". |
| `38-P5` **(unmeasurability clause — KEEP PERMANENTLY, 9 industries deep)** | `"average quantity sampling"` = **0**, `"tolerable negative error"` = **0**, `"e-mark compliance"` = **0**; two invented controls = **0**; one positive control > 10,000. ⚠️ Scored knowing this clause **already broke once in THIS repo**: pass 36's `36-P5` found `"unit pricing tracking"` = 3 with 2 genuine. So I predict 0 for the three NEW terms and **explicitly do NOT predict 0 for unit-price phrasings**. | The clause's only recorded failure in the fleet is in this very KB. |
| `38-P6` **(four-leg regional)** | **NA:** no federal unit-price duty; a **state/city patchwork**, with package checking under **NIST Handbook 133** rather than a consumer disclosure rule. **EMEA:** both duties EU-wide; the "e" mark **optional for the packer**, which is the arm's key asymmetry. **APAC:** **Australia has the world's only mandatory grocery unit-pricing code** and is the strongest leg. **LATAM:** the **strongest numeric net-content metrology** (Brazil INMETRO RTM, Mexico NOM-002-SCFI) and **zero code**. | Four independent legs; `media` showed the four-leg regional prediction is where the informative failure comes from. |
| `38-P7` | **Adversarial-tier signal (`media` Headline 8a) holds:** unit pricing has **no adversarial tier at all** (nothing to forge or strip). But the e-mark arm **does** have an adversary concept — **underfill / short-weight detection** — so I predict it is **≥1**, i.e. the two arms differ on adversaries. | Tests whether "no artefact ⇒ no adversaries" survives when the duty is arithmetic rather than a published document. |
| `38-P8` **(noise)** | `e-mark` is swamped by **e-marketing / email marketing**, by **≥2 orders of magnitude**; `net content` is swamped by **web content**; the quoted multi-word legal phrase is the only usable query. | `media` Trend 351: two words and an accent separated 0 from 80,866. |
| `38-P9` | **Fork mode must be declared** (`media` Headline 3a): a bare `search/repositories` query omits forks, and on at least one token here forks are **>50%** of all matching repositories. | Every fleet census rests on this undeclared default. |
| `38-P10` | At least one **stale-slug 422** or one **phantom row** (indexed but `ls-remote`-dead) appears in this pass's sweep, and the published table loses **0** rows to either because existence is checked with `git ls-remote --exit-code`, never `curl -sI`. | `media` Headlines 3b + 4. |
| `38-P11` | **MEA does not re-blank.** Pass 37 broke a twelve-pass MEA blank; I predict MEA yields a **named net-content instrument** again (Gulf/GSO or Saudi), i.e. the break was not a one-off. | Tests whether pass 37's MEA result was luck. |
| `38-P12` | **`default_branch` control (`media` Headline 5) fires at least once**: ≥1 candidate in the sweep is not on `main`, and I take `default_branch` from the search payload rather than hardcoding. | Fourth-consecutive-pass finding in the fleet. |

## Declared sacrifices

`38-P3` is designed to fail. If `38-P3` and `38-P4` both appear to hit, the pair was badly posed and I say so
rather than claiming two hits.
