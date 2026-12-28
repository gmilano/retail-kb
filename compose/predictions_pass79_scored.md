---
industry: retail
region: Global
updated: 2026-12-28
---

# Scorecard — Pass 79 (2026-12-28)

> Scores `compose/predictions_pass79.md`, which was sealed in its own commit (`209bb94`) **before the first
> research search of this pass**. The envelope is never annotated; this file is the only place outcomes are
> recorded. **3 HIT · 2 REFUTED.** The single most important line in this file is that **the two REFUTED
> slots produced the two most valuable findings of the pass**, and the one slot that "HIT" is the one worth
> the least — see `79-P4`, which met its bar and measured nothing.

## Summary

| slot | subject | bar | measured | verdict |
|---|---|---|---|---|
| `79-P1` | meilisearch `LICENSE` vs `LICENSE-MIT` | NOT byte-identical | **468 B vs 1,070 B, different md5** | ✅ **HIT** |
| `79-P2` | which file governs the engine | `LICENSE` is not a bare MIT body | **a routing document, `MIT AND OpenLDAP AND BUSL-1.1`** | ✅ **HIT** |
| `79-P3` | `aureuserp` sub-directory grant | ≥ 1 non-root grant file | **0 of 17,398 tree entries** | 🔴 **REFUTED** |
| `79-P4` | a region with no citable adoption figure | ≥ 1 of 4 regions | **4 of 4 (bar met, nothing measured)** | 🟡 **HIT, slot DEFECTIVE** |
| `79-P5` | the two MIT fingerprints differ by whitespace | whitespace / line-ending only | **63 positions, `software` → `metadata`** | 🔴 **REFUTED** |

## `79-P1` — HIT, and the rationale is CONFIRMED

- **Bar:** the two bodies are not byte-identical. **Measured: `LICENSE` = 468 B
  (md5 `69c0433c473235abced71f437b4ede2c`), `LICENSE-MIT` = 1,070 B
  (md5 `6f4611b4541bbd79f7c119f5de643989`). `cmp` reports DIFFERENT. Falsifier untriggered.**
- **Channel integrity:** 2 requests, 2 × HTTP 200, zero other statuses. The seal-time channel probe was run
  on a **neutral** path (`spruceid/isomdl`) precisely so that the deciding bytes were not fetched before the
  envelope was committed.
- **Rationale scored separately (`Pattern P78-7`): CONFIRMED.** The prior that a suffixed file merely
  duplicates the primary is refuted a **third** time in this corpus, and for the first time on a repository
  this KB actually recommends.

## `79-P2` — HIT, and this is the finding of the pass

- **Bar:** `LICENSE` is not a bare MIT body. **Measured: it is not a grant at all.** It is a 468 B
  **routing document** that declares `SPDX-License-Identifier: MIT AND OpenLDAP AND BUSL-1.1` and points at
  three other files. **Falsifier untriggered.**
- **Rationale: CONFIRMED.** It is exactly the shape a tiered grant leaves behind. The repository carries
  **four** licence files — `LICENSE` (468 B, routing), `LICENSE-MIT` (1,070 B, bare MIT),
  `LICENSE-EE` (3,121 B, **Business Source License 1.1**), `LICENSE-OPENLDAP` (2,214 B) — and the tree
  listing confirms those four and no others.
- 🔑 **`AND`, NOT `OR`.** `Pattern P76-6` says a dual licence is a CHOICE and recording one arm deletes the
  choice. **This is not a choice.** It is a conjunction of scopes, so recording "MIT" does not delete an
  alternative — it deletes a **production-use restriction**. A different error with a worse consequence.

## `79-P3` — REFUTED, and refuted over a COMPLETE enumeration rather than a guess list

- **Bar:** ≥ 1 grant file below the root. **Measured: 1 grant file in the repository, at the root, and
  0 below it, over a complete tree of 17,398 entries. Falsifier triggered.**
- 🔑 **The method matters more than the verdict here.** My first instrument was a **guess list** of seven
  `enterprise_editions/...`-style paths, and six returned 404 — which is precisely the `78-D1` error
  (an absence read off a spelling list that was never shown to be complete). **That result was discarded.**
  The verdict above comes from `tar -tzf` over the branch tarball, which enumerates rather than guesses.
- **Default branch is `master`, not `main`** — the pass-78 nomination did not say, and a `main` probe
  returns 404 for the whole repository.
- **The refutation is good news and it is publishable:** 12,557★, root `LICENSE` MIT (holder
  **Webkul Software**, not the repository owner), root `composer.json` `"license": "MIT"`, and **30 of 30
  plugins under `plugins/webkul/` declare no licence of their own** — so the unscoped root grant genuinely
  covers the whole plugin tree. **No carve-out.** Contrast `79-P2`.

## `79-P4` — HIT on the bar, DEFECTIVE as a slot, and I am scoring the defect

- **Bar:** ≥ 1 of 4 regions yields no retail-specific adoption figure from a citable source, where citable
  excludes vendor blogs, single-sourced consultancy percentages and second-hand quotations.
  **Measured: under that exclusion, 4 of 4 regions fail. Falsifier untriggered. Bar met.**
- 🔴 **And the bar being met tells us nothing.** Every regional figure this pass found is a single-sourced
  consultancy or vendor number: North America (Business Research Group's 70/56/54 %), EMEA (McKinsey's
  84 %/38 %, Retail Economics' 95 %/5 %), APAC (Deloitte's 29 % → 76 %), LATAM (Clara's 30.9 %, up from
  17.2 %). **The exclusion was written so broadly that it could not discriminate between the four regions
  it exists to compare.** A bar that is met by all four members of its own denominator is not a measurement.
- **Recorded as `79-D3`.** This is the first slot in this KB scored as **defective in design rather than
  wrong in outcome**, and it is scored that way deliberately: the honest reading costs the slot.

## `79-P5` — REFUTED, and the refutation is worth far more than the bar was

- **Bar:** the difference between the two norm_len-1020 MIT fingerprint classes is whitespace or a line
  ending. **Measured: 63 differing byte positions, all word characters. Falsifier triggered.**
- **What it actually is:** class `473b6f26042d` is `agentcentral-to/agent-central-mcp`'s `LICENSE`, and it
  is an MIT licence in which **every occurrence of the operative noun `software` has been replaced by
  `metadata`** — 9 substitutions, **zero occurrences of `software` remaining**, title line still reading
  `MIT License`. The grant, read literally, conveys rights in the *metadata*.
- **Both fingerprints reproduced EXACTLY under the committed gate** (`56959050891f` and `473b6f26042d`), and
  both bodies' md5s re-verified against the values recorded in `norm_final.tsv` by an earlier pass, so
  upstream has not moved.
- 🔴 **Three passes called this "the ONE byte".** Pass 76 nomination 1, pass 77 nomination 2 and pass 78
  nomination 4 each carried the cardinality "one byte" forward **without ever running the `cmp` that would
  have priced it**. It was 63 positions and a semantic substitution. **A cardinality was carried across
  three passes and was wrong by 63×** — the `72-D4` error, committed by the nominations themselves.
- 🟡 **Slot honesty:** the envelope claimed the deciding bytes were "already committed, locally". **For one
  of the two halves that was false** — `473b6f26042d`'s body was not in `p72-series-grants/bodies/` and had
  to be fetched. Recorded as `79-D2`.

## Channel integrity for the whole pass

**Total requests: 2 (P1) + 7 (discarded guess list) + 2 tarballs + 238 verification probes + 8 cargo/control
probes.** Status tally on the verification sweep: **21 × HTTP 200, 217 × HTTP 404, zero other statuses.**
`gh api repos/{slug}` was **403 throughout** (third consecutive pass), and so was unauthenticated
`curl https://api.github.com/...` — **with the session-scope message in the body, not a rate-limit message.**
