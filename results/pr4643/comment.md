<!-- pairrun -->
## pairrun · ✅ 24 passed

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>24 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (+2 ms) (−1% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (+2 ms) (−1% … +1%) | 10.0% |
| ✅ | home | TTFB | +1% (±0 ms) (−8% … +9%) | 13.0% |
| ✅ | home | Main-thread CPU | ±0% (+2 ms) (−1% … +2%) | 5.0% |
| ✅ | home | Server CPU | −1% (−2 ms) (−19% … +8%) | 24.8% |
| ✅ | home | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | ±0% (±0 ms) (−2% … +2%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | −1% (−1 ms) (−11% … +7%) | 14.5% |
| ✅ | website-sessions | TTFB | −6% (±0 ms) (−13% … ±0%) | 12.0% |
| ✅ | website-sessions | Main-thread CPU | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | +2% (+12 ms) (−3% … +11%) | 13.1% |
| ✅ | website-sessions | Requests in all | 137, unchanged (every run) | any change in every run |
| ✅ | website-sessions | Queries in all | 39, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | +1% (+4 ms) (−1% … +4%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | +4% (+4 ms) (−7% … +13%) | 14.5% |
| ✅ | website-stats | TTFB | −3% (±0 ms) (−15% … +5%) | 13.9% |
| ✅ | website-stats | Main-thread CPU | −1% (−14 ms) (−8% … +2%) | 6.5% |
| ✅ | website-stats | Server CPU | ±0% (−2 ms) (−8% … +10%) | 13.6% |
| ✅ | website-stats | Requests in all | 112 → 111–112, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 64, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 7763 64-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `bb2e371d906bf7f32f83df57f003ff3f20877486` at merge base `bb2e371`; PR: `7913de0527a7f9144ccdfd557a9b9167e1c4e64a` at `7913de0`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 232 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 10 min 55 s · raw samples: `result.json in the pairrun-results artifact`
</details>
