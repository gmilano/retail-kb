# p86 — the submodule grant census

Pays nomination (1) of pass 85: pass 85 enumerated **133 submodules across 29 published bearers** and
read **not one** of their licences. All are read here.

## Order of operations

| Step | Script | Output | Note |
|---|---|---|---|
| 0 | — | `bearers.tsv` | 29 bearers / 133 stanzas, `awk` over pass 85's committed `gitmodules.tsv`. **No network.** Generated at seal time. |
| 1 | `controls.sh` | stdout | 4 controls: positive (`snowplow/snowplow`, 39 stanzas), negative (impossible slug), **denominator assertion**, **classifier fixture on the `85-D2` body**. |
| 2 | `fetch_stanzas.sh` | `stanzas.tsv`, `gm_*.gitmodules` | first parse — returned **132** of 133. |
| 3 | `fetch_stanzas2.sh` | `stanzas2.tsv` | corrected parse — **133/133**. Fixes `86-D1` (case-insensitive config keys) and `86-D2` (relative `../` URLs). |
| 4 | `family.sh` | `submodule_grants.tsv`, `bearer_grants.tsv` | 26 spellings — **produced 11 false "no grant" readings** (`86-D4`). |
| 5 | `existence.sh` | `existence.tsv` | `git ls-remote` — separates *unlicensed* from *deleted* (`86-D3`). |
| 6 | `family2.sh` | `reread41.tsv`, `unknown_reread.tsv` | 41 spellings, incl. `LICENSE-2.0.txt`. |
| 7 | `readme_grant.sh` | `readme_grants.tsv` | a grant can live in the **README and in no file** (`86-D5`). |
| 8 | `classify3.sh` + `recensus.sh` | **`census86.tsv`** | the authoritative table: **157 slugs, 45 spellings, family from the first THREE non-empty lines** (`86-D8`). Resolves pointer files. |
| 9 | `divergence2.sh` | **`divergence86.tsv`** | bearer family × submodule family → the engagement question. |
| 10 | `spelling_corpus.sh` + `spelling_diff2.sh` | `counts.tsv`, `derived_strict.txt` | `85-G3`: **24** file-shaped spellings absent from the 26-list. **No network.** |

## Headline numbers (all reproducible from the TSVs)

- **133/133** stanzas parsed; **130** resolve to a GitHub slug (**128** distinct); **3** are off GitHub.
- **56 of 128** submodule slugs (**43.8 %**) carry a non-permissive or absent grant.
- **`snowplow/snowplow`** (Apache-2.0) vendors **15 restricted** submodules of 39, including **1
  non-commercial-only** (`dbt-snowplow-utils`) and **13 Snowplow Limited Use**.
- **3 bearers** show a permissive superproject over a restricted submodule (`86-P6`).
- **0 LGPL across 157 slugs** after the `86-D8` fix — the bug had a population of exactly one licence
  version (GPL-**2.0**, whose preamble names the LGPL).

## Scope limit, stated in the seal and kept

This measures a **grant** divergence, not a **licence** consequence. Build coupling decides whether
vendoring creates a derivative work, and **no script here reads a build file.** `86-G1` is open and is
nomination (1) for pass 87.

## Channels

Working: `raw.githubusercontent.com` (~1,900 fetches), `git ls-remote`.
🔴 Refused: `gh api repos/{slug}`, `gh api users/{login}` — HTTP 403, *"sessions are bound to their
configured repositories"*, **5th** industry. `curl -sI` is 403 for everything (**16th** pass) — read the
**LAST** `HTTP/` line from `curl -D -` (`181-R1`). `WebFetch` on non-GitHub hosts: dead, **49th** pass.
