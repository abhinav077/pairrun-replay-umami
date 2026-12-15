<!-- pairrun -->
## pairrun · ❔ 4 inconclusive · ✅ 20 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | website-sessions | TTFB | 6 ms | 6 ms | +1% (±0 ms) (−6% … +15%) | Inconclusive |
| ❔ | website-stats | FCP | 64 ms | 66 ms | +7% (+4 ms) (−1% … +18%) | Inconclusive |
| ❔ | website-stats | TTFB | 6 ms | 7 ms | +4% (±0 ms) (−5% … +13%) | Inconclusive |
| ❔ | website-stats | Server CPU | 464 ms | 506 ms | +7% (+32 ms) (±0% … +21%) | Inconclusive |

ℹ️ FCP in "home" fell with run order on base only (τ −0.62), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ TTFB in "home" fell with run order on base only (τ −0.75), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>20 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −1% (−6 ms) (−2% … ±0%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | −1% (−6 ms) (−1% … ±0%) | 10.0% |
| ✅ | home | TTFB | −4% (±0 ms) (−12% … +7%) | 19.0% |
| ✅ | home | Main-thread CPU | −1% (−4 ms) (−2% … ±0%) | 5.0% |
| ✅ | home | Server CPU | −3% (−7 ms) (−26% … ±0%) | 24.3% |
| ✅ | home | Requests in all | 46–47 → 46–47, varies between runs | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | −2% (−6 ms) (−5% … ±0%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | −2% (−1 ms) (−16% … +7%) | 19.0% |
| ✅ | website-sessions | Main-thread CPU | −1% (−5 ms) (−2% … ±0%) | 5.0% |
| ✅ | website-sessions | Server CPU | ±0% (+1 ms) (−3% … +4%) | 12.2% |
| ✅ | website-sessions | Requests in all | 130–131 → 130–131, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 36, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | +1% (+2 ms) (−1% … +2%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | Main-thread CPU | −1% (−7 ms) (−7% … +5%) | 9.0% |
| ✅ | website-stats | Requests in all | 112–113 → 112–113, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 63, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `df49c8ea782206c0fe24fe417d5c6416922cca00` at merge base `df49c8e`; PR: `8e4aa194a97f1723b4205396f14b4118e17462f5` at `8e4aa19`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 164 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 9 min 1 s · raw samples: `result.json in the pairrun-results artifact`
</details>
