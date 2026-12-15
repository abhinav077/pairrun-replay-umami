<!-- pairrun -->
## pairrun · ❔ 1 inconclusive · ✅ 23 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | website-sessions | Server CPU | 405 ms | 416 ms | +1% (+4 ms) (−1% … +11%) | Inconclusive |

ℹ️ CLS in "website-sessions" fell with run order on base only (τ −0.58), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>23 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (−2 ms) (−1% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (+2 ms) (−1% … +1%) | 10.0% |
| ✅ | home | TTFB | +5% (±0 ms) (−4% … +17%) | 17.0% |
| ✅ | home | Main-thread CPU | −1% (−2 ms) (−2% … ±0%) | 5.0% |
| ✅ | home | Server CPU | +1% (+2 ms) (−2% … +2%) | 12.5% |
| ✅ | home | Requests in all | 46, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | +1% (+2 ms) (−2% … +3%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | +3% (+2 ms) (−8% … +13%) | 16.9% |
| ✅ | website-sessions | TTFB | ±0% (±0 ms) (−4% … +7%) | 12.5% |
| ✅ | website-sessions | Main-thread CPU | +1% (+5 ms) (±0% … +2%) | 5.0% |
| ✅ | website-sessions | Requests in all | 133–134 → 134, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 35, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | −1% (−2 ms) (−4% … +2%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | +2% (+1 ms) (−6% … +10%) | 11.9% |
| ✅ | website-stats | TTFB | −2% (±0 ms) (−6% … +9%) | 13.8% |
| ✅ | website-stats | Main-thread CPU | −1% (−13 ms) (−9% … ±0%) | 6.0% |
| ✅ | website-stats | Server CPU | −2% (−11 ms) (−14% … −1%) | 10.0% |
| ✅ | website-stats | Requests in all | 110–111 → 111, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 62, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `30af26ac5ea9b88c7ff7a7b59079ee8def6f39a1` at merge base `30af26a`; PR: `d14c2c81884d36a1cf15920b4bbf0fc03294dbf5` at `d14c2c8`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 162 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 8 min 43 s · raw samples: `result.json in the pairrun-results artifact`
</details>
