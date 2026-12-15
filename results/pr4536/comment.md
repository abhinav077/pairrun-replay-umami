<!-- pairrun -->
## pairrun · ❔ 4 inconclusive · ✅ 20 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | website-sessions | FCP | 66 ms | 68 ms | +6% (+4 ms) (−6% … +16%) | Inconclusive |
| ❔ | website-sessions | TTFB | 6 ms | 7 ms | +6% (±0 ms) (±0% … +12%) | Inconclusive |
| ❔ | website-stats | FCP | 72 ms | 76 ms | +6% (+5 ms) (−7% … +22%) | Inconclusive |
| ❔ | website-stats | Server CPU | 477 ms | 489 ms | +3% (+14 ms) (−1% … +19%) | Inconclusive |

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>20 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −1% (−4 ms) (−2% … ±0%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (±0 ms) (−1% … +1%) | 10.0% |
| ✅ | home | TTFB | +2% (±0 ms) (−6% … +13%) | 16.3% |
| ✅ | home | Main-thread CPU | −1% (−2 ms) (−1% … ±0%) | 5.0% |
| ✅ | home | Server CPU | −4% (−8 ms) (−25% … +1%) | 23.1% |
| ✅ | home | Requests in all | 46–47 → 46–47, varies between runs | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | −1% (−4 ms) (−3% … +1%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | Main-thread CPU | ±0% (+3 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | −2% (−10 ms) (−7% … +2%) | 11.4% |
| ✅ | website-sessions | Requests in all | 130–131 → 130–131, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 36, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | +1% (+2 ms) (−2% … +4%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | TTFB | +3% (±0 ms) (−5% … +15%) | 14.7% |
| ✅ | website-stats | Main-thread CPU | ±0% (+3 ms) (−7% … +4%) | 7.2% |
| ✅ | website-stats | Requests in all | 112–113 → 112–113, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 63, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `ba162981ec2492d1a22aac045cacf428c1407a51` at merge base `ba16298`; PR: `495c8797ba3149adc5dfd299df002d9a958cb3ff` at `495c879`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 163 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 9 min 8 s · raw samples: `result.json in the pairrun-results artifact`
</details>
