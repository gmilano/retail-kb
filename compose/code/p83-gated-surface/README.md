# `p83-gated-surface` — instruments for retail pass 83

Committed in the **seal commit**, before the first research search of this pass, per standing
obligation §5.1. Nothing in this folder had been run against `twentyhq/twenty` or `crbnos/carbon`
at seal time; the only bytes present at seal time are the scripts and the control fixtures.

## Why these instruments exist

Pass 82 §3–§4 established that **the licence file is the wrong place to look for a carve-out**:
17 of 19 verified carve-outs sat in files with no licence family, and the two largest platforms
put the boundary **in the source tree** — `twentyhq/twenty` with a `/* @license Enterprise */`
comment, `crbnos/carbon` with a `.ee.` filename infix. Neither is visible to any grant reader.
Pass 82 §15 therefore nominated **counting the gated surface**, named the channel
(`codeload.github.com` tarballs, measured at HTTP 200 for 41+1 tarballs by pass 81) and ruled out
`gh api repos/{slug}` (HTTP 403 in this session, `187-D3` / `82-D3`).

## Files

| File | Role |
|---|---|
| `fetch_trees.sh` | tarball → `trees/<key>.files` (root prefix stripped), `.root`, `.status` |
| `gated.py` | **marker A** — basenames containing the literal infix `.ee.`; paths only, no bodies |
| `content_marker.sh` | **marker B** — files whose CONTENT carries `@license Enterprise`; bodies only |
| `identity_probe.sh` | does a slug resolve, and to WHICH repository (tarball root at `HEAD`) |
| `controls.sh` | 8 controls, positive **and** negative on every matcher, run before any measurement |
| `ctl_paths_pos.files` / `ctl_paths_neg.files` | 6 paths that must match, 8 decoys that must not |

## The two markers are kept apart on purpose

`82-D2` — *a term list that quotes the licence it tests* — and `82-D8` / `Pattern P82-8` —
*a guard rail on a defect of ROLE cannot be a count of a STRING* — are the same failure twice:
one pattern asked to play two roles. Marker A is a **basename** property and needs no file bodies.
Marker B is a **content** property and cannot be computed from a path list. They are different
instruments, they write different files, and `83-P2` is sealed on the claim that **they disagree**.

## Decoys the negative control pins

`committee.ts`, `free.exe`, `a.eex`, `ee.ts`, `packages/x.ee`, `weee.d.ts`, `README.md`, and
`src/.ee/handler.ts` — the last because `.ee.` appears in the **path** but not in the basename.
A regex, or a match against the whole path, fails that one; this KB has shipped exactly that
class of error four times (`64`'s newline detector, `75`'s title regex, `82-D2`, `187-D4`).

## What is committed as evidence, and what was trimmed

Committed: every marker list and the reconciliation inputs —
`trees/crbnos__carbon.files` (the full 13,874-path tree), `.ee_hits` (88),
`.gated_union` (760), `carbon.spdx_hits` (738), `trees/twentyhq__twenty.content_hits` (1,010,
`LICENSE` first), `trees/pimcore__pimcore.files` and `trees/pimcore.licfiles` (one entry),
`ident_results.tsv`, `verified_rows.tsv` and `gated.summary`.

**Trimmed:** `trees/twentyhq__twenty.files`, the 5.9 MB / 64,733-path dump. Its two derived figures
(**0** basename hits, **53,146** files) are recorded in `gated.summary`, and the file regenerates
byte-for-byte with `./fetch_trees.sh twentyhq/twenty HEAD`. Tarballs are excluded by `.gitignore`
(198 MB + 43 MB + 7 MB).

🔴 **Known fixture gap (`83-D1`, nomination (1) for pass 84):** every control fixture here is **source
code**. A licence file and a CI check are missing from the corpus, which is exactly why these controls
passed a content marker that counts its own grant and its own enforcement code. **Add them before
reusing `content_marker.sh` on anything.**
