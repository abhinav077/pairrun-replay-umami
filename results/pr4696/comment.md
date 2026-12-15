<!-- pairrun -->
## pairrun · ❔ 3 inconclusive · ✅ 21 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | website-stats | LCP | 316 ms | 328 ms | +3% (+10 ms) (±0% … +6%) | Inconclusive |
| ❔ | website-stats | Main-thread CPU | 905 ms | 915 ms | +2% (+15 ms) (±0% … +8%) | Inconclusive |
| ❔ | website-stats | Server CPU | 460 ms | 504 ms | +10% (+45 ms) (+1% … +19%) | Inconclusive |

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>21 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −1% (−6 ms) (−2% … ±0%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (±0 ms) (−1% … +1%) | 10.0% |
| ✅ | home | TTFB | −2% (±0 ms) (−8% … +12%) | 16.7% |
| ✅ | home | Main-thread CPU | ±0% (−1 ms) (−1% … +1%) | 5.0% |
| ✅ | home | Server CPU | −24% (−89 ms) (−31% … −1%) | 32.7% |
| ✅ | home | Requests in all | 46, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | −3% (−10 ms) (−5% … −1%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | +2% (+2 ms) (−6% … +13%) | 15.7% |
| ✅ | website-sessions | TTFB | −8% (−1 ms) (−16% … +2%) | 14.5% |
| ✅ | website-sessions | Main-thread CPU | ±0% (−1 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | −2% (−7 ms) (−13% … +6%) | 13.6% |
| ✅ | website-sessions | Requests in all | 133–134 → 133–134, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 35, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | +3% (+2 ms) (−11% … +9%) | 14.9% |
| ✅ | website-stats | TTFB | −2% (±0 ms) (−10% … +6%) | 12.6% |
| ✅ | website-stats | Requests in all | 111 → 110–111, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 62, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `f7353cfbd25a9753963dfb560bf0c8bca21e9afc` at merge base `f7353cf`; PR: `e1852615a266ec980522f6d69a85c029acf8b32b` at `e185261`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 163 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 8 min 48 s · raw samples: `result.json in the pairrun-results artifact`
</details>
