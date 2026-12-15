<!-- pairrun -->
## pairrun · ✅ 24 passed

ℹ️ LCP in "website-stats" fell with run order on base only (τ −0.66), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ TTFB in "website-stats" fell with run order on base only (τ −0.56), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>24 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −1% (−6 ms) (−2% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (±0 ms) (−1% … +1%) | 10.0% |
| ✅ | home | TTFB | −5% (±0 ms) (−16% … +15%) | 25.4% |
| ✅ | home | Main-thread CPU | ±0% (−1 ms) (−1% … ±0%) | 5.0% |
| ✅ | home | Server CPU | −1% (−1 ms) (−7% … +4%) | 24.8% |
| ✅ | home | Requests in all | 45, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 7, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | ±0% (±0 ms) (−2% … +1%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | −1% (±0 ms) (−12% … +7%) | 15.4% |
| ✅ | website-sessions | TTFB | +2% (±0 ms) (−6% … +10%) | 11.0% |
| ✅ | website-sessions | Main-thread CPU | ±0% (+2 ms) (±0% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | ±0% (+2 ms) (−3% … +6%) | 10.0% |
| ✅ | website-sessions | Requests in all | 143–146 → 145–146, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 28, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | ±0% (±0 ms) (−3% … +3%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | ±0% (±0 ms) (−13% … +9%) | 15.7% |
| ✅ | website-stats | TTFB | ±0% (±0 ms) (−4% … +10%) | 12.0% |
| ✅ | website-stats | Main-thread CPU | ±0% (+3 ms) (−1% … +1%) | 5.0% |
| ✅ | website-stats | Server CPU | ±0% (−2 ms) (−7% … +13%) | 13.4% |
| ✅ | website-stats | Requests in all | 108, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 55, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V74 80-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `1973c3f07402154b5a8c5d4cd763d8b3c9bb0621` at merge base `1973c3f`; PR: `92058fe3b13ac7ff8db307de63974406bac4aed6` at `92058fe`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 583 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 10 min 14 s · raw samples: `result.json in the pairrun-results artifact`
</details>
