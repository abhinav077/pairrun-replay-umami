<!-- pairrun -->
## pairrun · ⚠️ 1 warning · ❔ 2 inconclusive · ✅ 22 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ⚠️ | website-sessions · open sessions | Requests | 0× | 1× | `GET /_next/static/chunks/:hash.qmbns.js` | New request |
| ❔ | home | Server CPU | 189 ms | 186 ms | +1% (+2 ms) (−13% … +34%) | Inconclusive |
| ❔ | website-sessions | Server CPU | 418 ms | 443 ms | +3% (+11 ms) (−2% … +19%) | Inconclusive |
| ℹ️ | website-sessions · open sessions | Requests | 1× | 0× | `GET /_next/static/chunks/:hash.t6j-2y.js` | Removed request |

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>22 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (−2 ms) (−2% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | −1% (−4 ms) (−2% … ±0%) | 10.0% |
| ✅ | home | TTFB | −4% (±0 ms) (−8% … ±0%) | 10.0% |
| ✅ | home | Main-thread CPU | ±0% (−1 ms) (−1% … ±0%) | 5.0% |
| ✅ | home | Requests in all | 45, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 7, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | −1% (−4 ms) (−3% … +1%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | −4% (−2 ms) (−10% … +4%) | 11.6% |
| ✅ | website-sessions | TTFB | ±0% (±0 ms) (−9% … +5%) | 10.6% |
| ✅ | website-sessions | Main-thread CPU | ±0% (+1 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Requests in all | 143–144 → 143–144, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 28, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | −1% (−4 ms) (−5% … +2%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −2% (−2 ms) (−10% … +6%) | 13.2% |
| ✅ | website-stats | TTFB | −2% (±0 ms) (−15% … +8%) | 16.6% |
| ✅ | website-stats | Main-thread CPU | ±0% (+3 ms) (−1% … +1%) | 5.0% |
| ✅ | website-stats | Server CPU | −12% (−69 ms) (−17% … +2%) | 16.4% |
| ✅ | website-stats | Requests in all | 108, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 55, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `f74b72605d36e6d010635b284b40a4f1275ff937` at merge base `f74b726`; PR: `9264d557733278912c87f999cedd072292a04bb7` at `9264d55`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 186 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 8 min 32 s · raw samples: `result.json in the pairrun-results artifact`
</details>
