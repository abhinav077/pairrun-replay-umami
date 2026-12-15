<!-- pairrun -->
## pairrun · ❔ 4 inconclusive · ✅ 20 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | TTFB | 6 ms | 5 ms | +3% (±0 ms) (−4% … +18%) | Inconclusive |
| ❔ | website-sessions | LCP | 316 ms | 328 ms | +2% (+6 ms) (±0% … +6%) | Inconclusive |
| ❔ | website-sessions | Server CPU | 386 ms | 406 ms | +3% (+12 ms) (−1% … +19%) | Inconclusive |
| ❔ | website-stats | Main-thread CPU | 914 ms | 917 ms | +1% (+6 ms) (−2% … +9%) | Inconclusive |

ℹ️ TTFB in "home" fell with run order on PR only (τ −0.50), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>20 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −1% (−4 ms) (−1% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (−2 ms) (−1% … ±0%) | 10.0% |
| ✅ | home | Main-thread CPU | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | home | Server CPU | −2% (−3 ms) (−6% … +3%) | 20.4% |
| ✅ | home | Requests in all | 46–47 → 47, varies between runs | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | ±0% (±0 ms) (−12% … +15%) | 22.8% |
| ✅ | website-sessions | TTFB | +8% (±0 ms) (−5% … +20%) | 20.6% |
| ✅ | website-sessions | Main-thread CPU | ±0% (+2 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Requests in all | 130–131 → 130–134, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 36, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | −2% (−6 ms) (−5% … +1%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | ±0% (±0 ms) (−15% … +17%) | 23.1% |
| ✅ | website-stats | TTFB | +2% (±0 ms) (−6% … +14%) | 16.9% |
| ✅ | website-stats | Server CPU | −3% (−15 ms) (−15% … +3%) | 14.8% |
| ✅ | website-stats | Requests in all | 112–113 → 112–113, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 63, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `49e0bc3de5752832b507176d09697a267236f27b` at merge base `49e0bc3`; PR: `596340cc9975cc67b634223cc7e81585557f5999` at `596340c`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 162 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 8 min 50 s · raw samples: `result.json in the pairrun-results artifact`
</details>
