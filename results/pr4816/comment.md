<!-- pairrun -->
## pairrun · ❔ 3 inconclusive · ✅ 21 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | Server CPU | 222 ms | 220 ms | ±0% (±0 ms) (−3% … +31%) | Inconclusive |
| ❔ | website-sessions | TTFB | 7 ms | 7 ms | +8% (+1 ms) (−2% … +19%) | Inconclusive |
| ❔ | website-sessions | Server CPU | 476 ms | 605 ms | +8% (+38 ms) (+1% … +21%) | Inconclusive |

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>21 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (−1 ms) (−1% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (+2 ms) (±0% … +1%) | 10.0% |
| ✅ | home | TTFB | −7% (±0 ms) (−15% … −1%) | 12.2% |
| ✅ | home | Main-thread CPU | ±0% (−2 ms) (−1% … ±0%) | 5.0% |
| ✅ | home | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | +2% (+6 ms) (+1% … +5%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | −6% (−4 ms) (−14% … +2%) | 12.7% |
| ✅ | website-sessions | Main-thread CPU | +1% (+4 ms) (±0% … +2%) | 5.0% |
| ✅ | website-sessions | Requests in all | 136–137 → 137, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 39, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | ±0% (±0 ms) (−4% … +2%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −1% (−1 ms) (−14% … +17%) | 23.5% |
| ✅ | website-stats | TTFB | −2% (±0 ms) (−9% … +6%) | 15.0% |
| ✅ | website-stats | Main-thread CPU | ±0% (−5 ms) (−2% … +1%) | 5.0% |
| ✅ | website-stats | Server CPU | −14% (−88 ms) (−17% … −2%) | 12.9% |
| ✅ | website-stats | Requests in all | 112, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 64, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `295548e66737bb1aaa0481b35c4bd009dc3b0cb6` at merge base `295548e`; PR: `8e6e6d199d8da73eab2be6ce6af23f7a06a2ed8a` at `8e6e6d1`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 165 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 9 min 11 s · raw samples: `result.json in the pairrun-results artifact`
</details>
