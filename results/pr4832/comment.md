<!-- pairrun -->
## pairrun · ❔ 5 inconclusive · ✅ 19 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | TTFB | 7 ms | 7 ms | +10% (+1 ms) (−1% … +24%) | Inconclusive |
| ❔ | website-sessions | TTFB | 7 ms | 7 ms | +5% (±0 ms) (−1% … +13%) | Inconclusive |
| ❔ | website-stats | LCP | 340 ms | 352 ms | +3% (+11 ms) (−1% … +7%) | Inconclusive |
| ❔ | website-stats | TTFB | 7 ms | 8 ms | +8% (+1 ms) (−6% … +27%) | Inconclusive |
| ❔ | website-stats | Server CPU | 511 ms | 660 ms | +15% (+77 ms) (+2% … +21%) | Inconclusive |

ℹ️ LCP in "home" fell with run order on PR only (τ −0.66), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ FCP in "home" fell with run order on PR only (τ −0.56), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ LCP in "website-stats" fell with run order on PR only (τ −0.67), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>19 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −1% (−8 ms) (−2% … ±0%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (+2 ms) (±0% … +1%) | 10.0% |
| ✅ | home | Main-thread CPU | −1% (−2 ms) (−2% … +1%) | 5.0% |
| ✅ | home | Server CPU | −24% (−58 ms) (−26% … +1%) | 21.4% |
| ✅ | home | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | ±0% (±0 ms) (−2% … +3%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | ±0% (±0 ms) (−12% … +8%) | 18.1% |
| ✅ | website-sessions | Main-thread CPU | ±0% (−1 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | ±0% (±0 ms) (−4% … +3%) | 11.3% |
| ✅ | website-sessions | Requests in all | 136, unchanged (every run) | any change in every run |
| ✅ | website-sessions | Queries in all | 39, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | ±0% (±0 ms) (−8% … +9%) | 13.3% |
| ✅ | website-stats | Main-thread CPU | +1% (+13 ms) (±0% … +5%) | 5.7% |
| ✅ | website-stats | Requests in all | 111–112 → 112, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 64, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `3d3508dd274d7c083e5d4a04f489520b284d20e0` at merge base `3d3508d`; PR: `84f3bdaea6a1274a5817fe348f15bc45211cbf29` at `84f3bda`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 165 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 9 min 11 s · raw samples: `result.json in the pairrun-results artifact`
</details>
