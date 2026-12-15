<!-- pairrun -->
## pairrun · ❔ 7 inconclusive · ✅ 17 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | website-sessions | FCP | 82 ms | 90 ms | +6% (+5 ms) (−6% … +18%) | Inconclusive |
| ❔ | website-sessions | TTFB | 8 ms | 8 ms | +3% (±0 ms) (−4% … +14%) | Inconclusive |
| ❔ | website-sessions | Server CPU | 570 ms | 575 ms | +3% (+20 ms) (+2% … +12%) | Inconclusive |
| ❔ | website-stats | LCP | 438 ms | 456 ms | +3% (+13 ms) (±0% … +6%) | Inconclusive |
| ❔ | website-stats | FCP | 84 ms | 98 ms | +11% (+9 ms) (−3% … +21%) | Inconclusive |
| ❔ | website-stats | TTFB | 7 ms | 8 ms | +5% (±0 ms) (−1% … +13%) | Inconclusive |
| ❔ | website-stats | Server CPU | 700 ms | 833 ms | +2% (+16 ms) (−8% … +17%) | Inconclusive |

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>17 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (−2 ms) (−2% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (−1 ms) (−1% … +1%) | 10.0% |
| ✅ | home | TTFB | −3% (±0 ms) (−17% … +14%) | 24.4% |
| ✅ | home | Main-thread CPU | ±0% (+2 ms) (−1% … +2%) | 5.0% |
| ✅ | home | Server CPU | ±0% (±0 ms) (−22% … +9%) | 31.7% |
| ✅ | home | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | +2% (+10 ms) (+1% … +5%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | Main-thread CPU | ±0% (+3 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Requests in all | 136, unchanged (every run) | any change in every run |
| ✅ | website-sessions | Queries in all | 39, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | Main-thread CPU | ±0% (+3 ms) (−1% … +5%) | 5.6% |
| ✅ | website-stats | Requests in all | 112, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 64, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) Platinum 8370C CPU @ 2.80GHz), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `cba4ef7f00b0200a585dd607fdb99e1de51e5df7` at merge base `cba4ef7`; PR: `cf0ae5695e46f656fddd3658ae560d9c87d55bd5` at `cf0ae56`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 192 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 10 min 33 s · raw samples: `result.json in the pairrun-results artifact`
</details>
