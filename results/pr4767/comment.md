<!-- pairrun -->
## pairrun · ❔ 2 inconclusive · ✅ 22 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | website-sessions | FCP | 68 ms | 74 ms | +8% (+6 ms) (±0% … +18%) | Inconclusive |
| ❔ | website-sessions | TTFB | 7 ms | 7 ms | +3% (±0 ms) (−4% … +27%) | Inconclusive |

ℹ️ LCP in "website-sessions" fell with run order on base only (τ −0.61), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>22 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (−1 ms) (−2% … +2%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | −1% (−4 ms) (−1% … +1%) | 10.0% |
| ✅ | home | TTFB | −2% (±0 ms) (−15% … +2%) | 15.0% |
| ✅ | home | Main-thread CPU | −1% (−2 ms) (−1% … ±0%) | 5.0% |
| ✅ | home | Server CPU | ±0% (−1 ms) (−2% … +4%) | 16.5% |
| ✅ | home | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | +1% (+2 ms) (−1% … +2%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | Main-thread CPU | ±0% (+2 ms) (±0% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | +1% (+3 ms) (−3% … +4%) | 10.3% |
| ✅ | website-sessions | Requests in all | 136 → 135–136, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 39, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | −1% (−2 ms) (−2% … +1%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −2% (−2 ms) (−9% … +6%) | 11.9% |
| ✅ | website-stats | TTFB | +2% (±0 ms) (−7% … +11%) | 16.0% |
| ✅ | website-stats | Main-thread CPU | ±0% (±0 ms) (−2% … +1%) | 5.0% |
| ✅ | website-stats | Server CPU | ±0% (+2 ms) (−1% … +2%) | 10.0% |
| ✅ | website-stats | Requests in all | 112, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 64, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `51b1b86ae02d6688943f9e67ebb89a997b5a6888` at merge base `51b1b86`; PR: `213397f58fac7f1ddda36c6b2e80e0cb7bb9f876` at `213397f`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 172 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 8 min 58 s · raw samples: `result.json in the pairrun-results artifact`
</details>
