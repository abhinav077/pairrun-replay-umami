<!-- pairrun -->
## pairrun · ⚠️ 4 warnings · ❔ 3 inconclusive · ✅ 21 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ⚠️ | home · open home | Requests | 0× | 1× | `GET /_next/static/chunks/:hash..css` | New request |
| ⚠️ | website-sessions · find Demo SaaS | Requests | 0× | 1× | `GET /_next/static/chunks/:hash..css` | New request |
| ⚠️ | website-sessions · open sessions | Requests | 0× | 1× | `GET /_next/static/chunks/:hash..css` | New request |
| ⚠️ | website-stats · open websites | Requests | 0× | 1× | `GET /_next/static/chunks/:hash..css` | New request |
| ❔ | home | Server CPU | 181 ms | 206 ms | +3% (+5 ms) (−2% … +36%) | Inconclusive |
| ❔ | website-sessions | Server CPU | 408 ms | 422 ms | +3% (+12 ms) (−3% … +19%) | Inconclusive |
| ❔ | website-stats | FCP | 64 ms | 64 ms | +7% (+5 ms) (−7% … +26%) | Inconclusive |
| ℹ️ | home · open home | Requests | 3× | 2× | `GET /_next/static/chunks/:hash.css` | Fewer requests |
| ℹ️ | website-sessions · find Demo SaaS | Requests | 3× | 2× | `GET /_next/static/chunks/:hash.css` | Fewer requests |
| ℹ️ | website-sessions · open sessions | Requests | 4× | 3× | `GET /_next/static/chunks/:hash.css` | Fewer requests |

…and 1 more in the raw results.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>21 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (−2 ms) (−3% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (−2 ms) (−3% … ±0%) | 10.0% |
| ✅ | home | TTFB | +1% (±0 ms) (−7% … +7%) | 10.9% |
| ✅ | home | Main-thread CPU | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | home | Requests in all | 45, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 7, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | +1% (+4 ms) (−2% … +5%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | ±0% (±0 ms) (−4% … +12%) | 12.2% |
| ✅ | website-sessions | TTFB | −2% (±0 ms) (−9% … +7%) | 12.7% |
| ✅ | website-sessions | Main-thread CPU | ±0% (+2 ms) (±0% … +1%) | 5.0% |
| ✅ | website-sessions | Requests in all | 147–149 → 148, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 28, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | −2% (−5 ms) (−5% … +1%) | 5.4% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | TTFB | +8% (±0 ms) (−7% … +28%) | 28.4% |
| ✅ | website-stats | Main-thread CPU | ±0% (−1 ms) (−1% … +1%) | 5.0% |
| ✅ | website-stats | Server CPU | −16% (−85 ms) (−23% … −3%) | 15.7% |
| ✅ | website-stats | Requests in all | 108, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 55, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `1973c3f07402154b5a8c5d4cd763d8b3c9bb0621` at merge base `1973c3f`; PR: `92058fe3b13ac7ff8db307de63974406bac4aed6` at `92058fe`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 158 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 8 min 8 s · raw samples: `result.json in the pairrun-results artifact`
</details>
