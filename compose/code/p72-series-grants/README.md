# p72 — the 122 unread grants, read at series scale

Instruments for retail pass 72. Plane: `Alpha-Park`'s `genpark-agentic-commerce` series (136
repositories), nominated by pass 71 §9, plus the named boundary around it.

## Rules these scripts enforce

- **Never a hardcoded `/main/`** — the branch is read from `search/repositories.default_branch` and
  carried in field 2 of every TSV. Four of seven platforms measured this pass do not default to `main`.
- **`71-D2`** — a `gh api` result is tested by its **parsed field** or **exit code**, never by string
  non-emptiness. An HTTP 422 body is not empty.
- **`71-D3`** — **no `sort=`** unless the sort order is itself the measurement.
- **`66-D3` / `70-D1`** — an absence is resolved on a second channel (`ls-remote` exit code) into three
  states before it is published: `EXISTS`, `EXISTS-EMPTY`, `UNREACHABLE`.
- **`67-D5`** — samples are drawn by deterministic **stride in code**, never hand-picked.
- **`69-D2`** — a positive control is asserted **before** any zero is believed.

## Scripts

| Script | What it does |
|---|---|
| `series_census.sh` | Retrieves the full series with `default_branch`, `pushed_at`, badge, stars, size. Asserts `retrieved == total_count`. |
| `grant_census.sh` | Fetches `LICENSE` at 6 spellings on the measured branch, md5s the raw bytes, prints the winning spelling. 🔴 **Its spelling set is CASE-SENSITIVE — see `72-D1`.** |
| `classify.sh` | Fetches one representative body per distinct md5 and prints its identifying clauses, so a grant is classified from bytes rather than from a badge. |
| `distribution.sh` | Joins census to classification: md5 × bytes × normalised grant × holder × count. |
| `boundary_probe.sh` | Draws non-commerce `genpark-*` by stride and probes the same way — the named boundary. |
| `species_axis.sh` | `71-R1`: reports **both** farm axes, because each is blind to the species the other catches. |
| `invisible_census.sh` | Re-derives and **NAMES** the search-invisible population (`71-G4`, which recorded only its cardinality). |
| `polarity_axis.sh` | Narrows pass 71's marker set to an imperative-only axis and prints **both** counts. |
| `pair_polarity.sh` | Measures rows carrying 2+ slugs — polarity is a property of the (row, slug) **pair**. |

## Known defect in this directory, recorded not hidden

🔴 **`72-D1`: `grant_census.sh`'s 6 spellings are all upper-case-initial.** It reported `NONE-AT-6` for
`woocommerce/woocommerce` (whose `license.txt` this pass had already fetched as its channel control,
200 / 19,288 B) and for `MentionNetwork/awesome-agentic-commerce` (lowercase `license`, 7,048 B).
**The script is deliberately left as sealed** so the sealed population stays legible; the correction is
published as a **re-probe at 12 spellings, reported separately** (`agents/top.md`, `repos/foundations.md`).
Containment measured: **0 of 136 inside the series, 0 of 10 re-probed of the 81 outside.**

## Reproducing

```sh
./series_census.sh series.tsv              # 136 of total_count 136
./grant_census.sh series.tsv grants.tsv    # 8 distinct bodies
./classify.sh grants.tsv                   # read each body's clauses
./boundary_probe.sh pool.tsv 10 > sample.tsv && ./grant_census.sh sample.tsv boundary.tsv
./species_axis.sh series.tsv               # both axes
./invisible_census.sh 09ce785 40 invisible.tsv
```
