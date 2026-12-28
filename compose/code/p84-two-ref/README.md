# `p84-two-ref` — instruments for retail pass 84

Committed in the **seal commit**, before the first research search of this pass, per standing
obligation §5.1. At seal time nothing here had been run against any remote tree; the bytes present
are the scripts, pass 83's control fixtures (inherited unchanged) and the **new governance
fixtures** that pay nomination (1).

## Why these instruments exist

Pass 83 counted `crbnos/carbon`'s declared gated surface at **one ref** and published **760 files**.
Pass 82 §5 had already found an Enterprise carve-out present on `develop` and **absent from
`master`** in a different platform. A one-ref count is therefore known-unsafe, and pass 83's own
nomination §13 sealed the two-ref comparison as this pass's headline bar (`84-P1`, `83-G1`).

Pass 83 also measured **one of the two surfaces its own quoted clause declares** — basename `.ee.`
(88) and not `packages/ee/**` (672) — and met its bar at 2.2× while under-measuring the surface by
8.6× (`Pattern P83-5`). `surface.py` computes **both** and the union, because `84-P1` is sealed on
the union and nothing else.

## Files

| File | Role |
|---|---|
| `fetch_trees.sh` | tarball → `trees/<key>.files` (root stripped), `.root`, `.status`. **Inherited verbatim from p83** |
| `resolve_ref.sh` | resolve the most recent release tag, **fallback chain declared at seal time** |
| `surface.py` | both declared surfaces — prefix `packages/ee/` and basename infix `.ee.` — and their union |
| `tworef.sh` | `84-P1`: two refs → two unions → `comm`. Prints the verdict against the sealed falsifier |
| `role_marker.sh` | `84-P2`: the naive content marker **and** the governance-ROLE filter that `83-D1` needed |
| `classify26.py` | `84-P3`: the six-class role scheme for the declared-but-unmarked files |
| `conformance_probe.sh` | `84-P6`: does a "conformance" tool ship executable tests, or a README? |
| `controls.sh` | **14** controls (p83's 8 + 6 new), run before any measurement |

## What is new in the control set, and why it is the cheapest fix in this KB

🔴 `83-D1` — *a content marker counts its own grant and its own CI check* — escaped **eight** controls
because **every fixture was source code**. The same omission produced `82-D2`. Controls 9–14 add:

- `ctl_gov/LICENSE` — a grant **that quotes the marker it defines** (the first half of `83-D1`)
- `ctl_gov/.github/workflows/check-license.yml` — the **CI check that enforces** it (the second half)
- `ctl_gov/scripts/verify-license.ts` — the enforcement script **outside** `.github/`
- `ctl_gov/packages/api/src/billing/stripe.ee.ts` — a **genuine** gated source file, the only thing
  either marker should keep
- `ctl_gov/docs/licensing.md` — a decoy that mentions every word and carries no marker

and **two negative controls on the filter itself**, because a role filter that eats ordinary source is
a worse defect than the one it fixes: `src/app.ts` and `src/main.go` must survive, while `LICENSE.md`,
the British spelling `LICENCE` and `docs/COPYING.txt` must all be caught.

## Channel notes inherited, not re-discovered

- `gh api repos/{slug}` and `gh api users/{login}` are **HTTP 403** in this session class
  (`187-D3`, `82-D3`). `resolve_ref.sh` tries the releases endpoint **first anyway** so the
  expectation is measured rather than assumed, then falls through to `git ls-remote --tags`.
- `curl -sI` is **403 at this proxy**; read the **LAST** `HTTP/` line from `curl -D -` (`181-R1`).
- Tarballs are excluded by `.gitignore` — `carbon` alone was 42,951,466 B last pass.

## What is committed as evidence, and what was trimmed

**Committed:** every derived list and every reconciliation input —
`trees/crbnos__carbon_p84.{surface_a,surface_b,gated_union}` (672 / 88 / **760**),
`declared_not_marked.txt` + `.classified` (the 26, classified), `marked_not_declared.txt` (the 4),
`carbon_marked.{governance,role}` (the 5 removed and the 733 kept), `clauses.tsv` (12 bodies, clause by
clause), `verified_rows.tsv`, `novelty.tsv` (32 tokens with both controls), `existence.tsv` (17 of 17),
both `.testfiles` lists, the two small trees, `summary.txt` and every script.

**Trimmed:** `trees/crbnos__carbon.files` (751,560 B) and `.raw` (918,061 B). They are **byte-identical to
pass 83's committed copy** — `md5 7f259cf45a75a1c0eb178f8e73106582`, recorded in `summary.txt` — and
regenerate exactly with `./fetch_trees.sh crbnos/carbon HEAD`. **That identity is itself this pass's
reproducibility result**, so the hash is the evidence and the duplicate is not. Tarballs are
`.gitignore`d (42,951,466 B for carbon alone).

🔴 **Known limits of this folder, declared rather than discovered later:**

- `84-D1` — `novelty_probe.sh` shipped once with `KB=../..`, which resolves to `compose/`, and reported
  **32 of 32 tokens NEW** from a denominator that did not exist. It now asserts all eight files are
  present and non-empty and runs a positive **and** a negative control token, aborting on either.
- `84-D2` — `role_marker.sh`'s `notice*` pattern removes `notices.ts` and `notices.test.ts`, which are
  **ERP workflow source**. The fixture set has no `notices.ts` decoy. **Add one before reusing it.**
- `84-D5` — `gate.py` over-reached three times before it was right: 410 legitimate table headers, then 11
  rows discussing placeholders, then 33 cells reading `n/a`, `NA` or `?`. **`NA` is North America — a
  finding this KB had already published.** It now matches **template text only**, whole-cell.
- `84-G2` — no `.gitmodules` has been fetched for any **published** slug. Until one is, *"enumerated from
  the tarball, therefore complete"* is unsupported for every tree in this KB.
