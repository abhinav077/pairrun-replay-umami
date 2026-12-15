<!-- pairrun -->
## pairrun · ❔ 1 inconclusive · ✅ 23 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | Server CPU | 227 ms | 391 ms | +34% (+76 ms) (±0% … +57%) | Inconclusive |

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>23 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | +1% (+6 ms) (±0% … +3%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | +1% (+6 ms) (±0% … +3%) | 10.0% |
| ✅ | home | TTFB | −10% (−1 ms) (−20% … +1%) | 16.2% |
| ✅ | home | Main-thread CPU | ±0% (+1 ms) (±0% … +1%) | 5.0% |
| ✅ | home | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | ±0% (±0 ms) (−2% … +2%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | −1% (−1 ms) (−11% … +7%) | 14.6% |
| ✅ | website-sessions | TTFB | +7% (±0 ms) (−2% … +14%) | 17.9% |
| ✅ | website-sessions | Main-thread CPU | ±0% (+1 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | +2% (+9 ms) (−1% … +5%) | 10.0% |
| ✅ | website-sessions | Requests in all | 137, unchanged (every run) | any change in every run |
| ✅ | website-sessions | Queries in all | 39, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | −5% (−18 ms) (−7% … −2%) | 5.9% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −3% (−2 ms) (−13% … +6%) | 16.6% |
| ✅ | website-stats | TTFB | −11% (−1 ms) (−19% … −3%) | 13.9% |
| ✅ | website-stats | Main-thread CPU | −1% (−7 ms) (−2% … ±0%) | 5.0% |
| 🟢 | website-stats | Server CPU | −18% (−120 ms) (−27% … −2%) | 17.5% |
| ✅ | website-stats | Requests in all | 112 → 111–112, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 64, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `ff590b9bd457b29dae69872b3279502e0628427a` at merge base `ff590b9`; PR: `0104c23a52fc38f3ce99592453f36160822ba1df` at `0104c23`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 165 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 8 min 54 s · raw samples: `result.json in the pairrun-results artifact`
</details>
