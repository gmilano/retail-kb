# p79 — the query-precision control

Pays **nomination 1 of pass 78**: *"`78-D2` was caught by eye, not by an instrument; a positive/negative
control on search queries does not exist in this KB and every pass pays for its absence."*

`control.sh QUERY POSITIVE_SLUG [NEGATIVE_SLUG]` asserts that a GitHub search query

- **returns** a repository this KB already publishes as retail (the positive control), and
- **does not return** a known non-retail repository (the negative control, default `torvalds/linux`),

exiting non-zero if either fails. **No query should be trusted on its own say-so.**

## Result on first use

| query | returned | POSITIVE `medusajs/medusa` | NEGATIVE | exit |
|---|---|---|---|---|
| `topic:ecommerce stars:>500` | 100 | PRESENT | correctly absent | **0** |
| `open source AI agents retail` | 36 | 🔴 **ABSENT** | correctly absent | **1** |

**The prose query mandated by this KB's own ingest task does not return this KB's flagship retail
foundation.** On `agentic commerce protocol in:name,description,readme stars:>20` the top hit is
`sindresorhus/awesome` at 559,596★; 26 of the top "new" candidates were generic awesome-lists.
**Their yield was discarded rather than published** — see `gated.tsv` / `gated_u.tsv` for the
topic-gated harvest that replaced it, and `candidates.tsv` for the ungated one kept as evidence.

`Pattern P78-1` ("select by TOPIC, not by keyword") is now enforced by an instrument rather than by memory.
