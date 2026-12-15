<!-- pairrun -->
## pairrun · ❔ 1 inconclusive · ✅ 23 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | website-stats | FCP | 72 ms | 74 ms | +3% (+2 ms) (−9% … +21%) | Inconclusive |

ℹ️ Environment drift: CLS in "website-sessions" rose with run order on both sides (τ +0.59 base, +0.67 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ FCP in "website-stats" fell with run order on base only (τ −0.59), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>23 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −1% (−4 ms) (−2% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (−2 ms) (−1% … ±0%) | 10.0% |
| ✅ | home | TTFB | ±0% (±0 ms) (−5% … +6%) | 10.0% |
| ✅ | home | Main-thread CPU | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | home | Server CPU | −1% (−2 ms) (−3% … +1%) | 12.0% |
| ✅ | home | Requests in all | 47–48 → 47–48, varies between runs | any change in every run |
| ✅ | home | Queries in all | 14 → 11, fewer (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | −3% (−12 ms) (−5% … −1%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| 🟢 | website-sessions | FCP | −11% (−8 ms) (−19% … −5%) | 11.7% |
| ✅ | website-sessions | TTFB | −2% (±0 ms) (−12% … +7%) | 16.3% |
| ✅ | website-sessions | Main-thread CPU | −1% (−9 ms) (−3% … ±0%) | 5.0% |
| ✅ | website-sessions | Server CPU | −4% (−19 ms) (−8% … −2%) | 10.0% |
| ✅ | website-sessions | Requests in all | 135–139 → 135–139, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 40 → 34, fewer (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | ±0% (±0 ms) (−2% … +3%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | TTFB | −2% (±0 ms) (−7% … +1%) | 10.0% |
| ✅ | website-stats | Main-thread CPU | −4% (−47 ms) (−11% … +2%) | 9.3% |
| ✅ | website-stats | Server CPU | −1% (−5 ms) (−3% … +1%) | 10.0% |
| ✅ | website-stats | Requests in all | 114–115 → 114–115, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 62 → 59, fewer (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V74 80-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `58ba9ab2bcb52dfcdc57d1ca4029bab7a33c934b` at merge base `58ba9ab`; PR: `df67c7723ad21295fd919b81c7ef40b6ebbc8da8` at `df67c77`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 589 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 10 min 38 s · raw samples: `result.json in the pairrun-results artifact`
</details>
