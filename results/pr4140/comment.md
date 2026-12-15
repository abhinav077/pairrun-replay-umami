<!-- pairrun -->
## pairrun · ❔ 4 inconclusive · ✅ 20 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | TTFB | 5 ms | 5 ms | +8% (±0 ms) (+2% … +21%) | Inconclusive |
| ❔ | home | Server CPU | 315 ms | 323 ms | +5% (+16 ms) (−1% … +39%) | Inconclusive |
| ❔ | website-sessions | FCP | 60 ms | 68 ms | +6% (+4 ms) (−7% … +23%) | Inconclusive |
| ❔ | website-stats | Server CPU | 403 ms | 434 ms | +4% (+17 ms) (+1% … +11%) | Inconclusive |

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>20 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | +1% (+4 ms) (±0% … +3%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | +1% (+4 ms) (±0% … +3%) | 10.0% |
| ✅ | home | Main-thread CPU | ±0% (+1 ms) (−1% … +1%) | 5.0% |
| ✅ | home | Requests in all | 45, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 7, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | −1% (−4 ms) (−5% … +2%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | TTFB | +1% (±0 ms) (−7% … +12%) | 17.7% |
| ✅ | website-sessions | Main-thread CPU | −1% (−4 ms) (−2% … ±0%) | 5.0% |
| ✅ | website-sessions | Server CPU | −6% (−28 ms) (−14% … +1%) | 11.1% |
| ✅ | website-sessions | Requests in all | 143–144 → 144, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 28, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | +1% (+2 ms) (−1% … +3%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −6% (−4 ms) (−13% … +3%) | 14.8% |
| ✅ | website-stats | TTFB | −2% (±0 ms) (−13% … +7%) | 31.4% |
| ✅ | website-stats | Main-thread CPU | +1% (+4 ms) (±0% … +1%) | 5.0% |
| ✅ | website-stats | Requests in all | 108, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 55, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `c66cdaf0ac1284ebe9c88a67f620e45372925f99` at merge base `c66cdaf`; PR: `0a21103fb5817bbb70c19ce21280fa7414d16f33` at `0a21103`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 182 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 8 min 19 s · raw samples: `result.json in the pairrun-results artifact`
</details>
