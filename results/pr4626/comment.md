<!-- pairrun -->
## pairrun · ❔ 4 inconclusive · ✅ 20 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | Server CPU | 241 ms | 387 ms | +29% (+69 ms) (+2% … +41%) | Inconclusive |
| ❔ | website-sessions | Server CPU | 464 ms | 443 ms | +5% (+21 ms) (−7% … +16%) | Inconclusive |
| ❔ | website-stats | FCP | 68 ms | 64 ms | ±0% (±0 ms) (−6% … +19%) | Inconclusive |
| ❔ | website-stats | Main-thread CPU | 947 ms | 958 ms | +2% (+23 ms) (−1% … +8%) | Inconclusive |

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>20 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | +1% (+8 ms) (±0% … +2%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | +1% (+4 ms) (±0% … +2%) | 10.0% |
| ✅ | home | TTFB | −6% (±0 ms) (−14% … +3%) | 13.8% |
| ✅ | home | Main-thread CPU | +1% (+2 ms) (−2% … +2%) | 5.0% |
| ✅ | home | Requests in all | 46, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | +2% (+7 ms) (±0% … +4%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | ±0% (±0 ms) (−6% … +7%) | 11.3% |
| ✅ | website-sessions | TTFB | ±0% (±0 ms) (−7% … +6%) | 10.1% |
| ✅ | website-sessions | Main-thread CPU | +1% (+5 ms) (−1% … +2%) | 5.0% |
| ✅ | website-sessions | Requests in all | 135, unchanged (every run) | any change in every run |
| ✅ | website-sessions | Queries in all | 35, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | −1% (−4 ms) (−5% … +2%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | TTFB | −2% (±0 ms) (−9% … +6%) | 12.1% |
| ✅ | website-stats | Server CPU | −10% (−49 ms) (−19% … −1%) | 12.4% |
| ✅ | website-stats | Requests in all | 110–111 → 110–111, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 62, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6973P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `c7408b5323a62c7e4847ef4c3d383e6fe0a87062` at merge base `c7408b5`; PR: `85da603ae52e12a76b199363dae0e386037dacf9` at `85da603`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 475 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 10 min 1 s · raw samples: `result.json in the pairrun-results artifact`
</details>
