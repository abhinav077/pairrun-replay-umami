<!-- pairrun -->
## pairrun · ❔ 7 inconclusive · ✅ 17 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | Server CPU | 211 ms | 224 ms | +2% (+4 ms) (−2% … +36%) | Inconclusive |
| ❔ | website-sessions | FCP | 64 ms | 72 ms | +10% (+6 ms) (−5% … +23%) | Inconclusive |
| ❔ | website-sessions | TTFB | 6 ms | 7 ms | +6% (±0 ms) (±0% … +18%) | Inconclusive |
| ❔ | website-stats | LCP | 322 ms | 328 ms | +3% (+10 ms) (±0% … +6%) | Inconclusive |
| ❔ | website-stats | FCP | 64 ms | 76 ms | +13% (+8 ms) (+2% … +25%) | Inconclusive |
| ❔ | website-stats | TTFB | 6 ms | 7 ms | +10% (+1 ms) (+1% … +23%) | Inconclusive |
| ❔ | website-stats | Server CPU | 469 ms | 617 ms | +18% (+86 ms) (−1% … +30%) | Inconclusive |

ℹ️ TTFB in "home" fell with run order on base only (τ −0.61), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ TTFB in "website-sessions" fell with run order on base only (τ −0.50), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>17 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (±0 ms) (−1% … +1%) | 10.0% |
| ✅ | home | TTFB | +4% (±0 ms) (−1% … +9%) | 14.3% |
| ✅ | home | Main-thread CPU | +1% (+4 ms) (±0% … +2%) | 5.0% |
| ✅ | home | Requests in all | 46–47 → 46–47, varies between runs | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | +1% (+2 ms) (−1% … +3%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | Main-thread CPU | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | +2% (+10 ms) (±0% … +7%) | 10.0% |
| ✅ | website-sessions | Requests in all | 134–136 → 134–136, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 36, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | Main-thread CPU | −2% (−14 ms) (−6% … +1%) | 5.0% |
| ✅ | website-stats | Requests in all | 114–115 → 114–115, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 63, unchanged (every run) | +5 queries or +20% in a step, in every run |

Changed files no flow loaded: `packages/api-client/src/client.ts`, `packages/api-client/src/errors.ts`, `packages/api-client/src/generated/operations.ts`, `packages/api-client/src/http.ts`, `packages/mcp/src/cli.ts`, `packages/mcp/src/lib/dates.ts`, `packages/mcp/src/lib/errors.ts`, `packages/mcp/src/lib/filters.ts`, `packages/mcp/src/lib/limits.ts`, `packages/mcp/src/lib/logger.ts`, and 13 more
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `69d5bc4429b00017e400c19a936eb45d22a30f94` at merge base `69d5bc4`; PR: `67d7e05dbbed7dd67be34446747f8ce3322c1567` at `67d7e05`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 188 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 9 min 1 s · raw samples: `result.json in the pairrun-results artifact`
</details>
