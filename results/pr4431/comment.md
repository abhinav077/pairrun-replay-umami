<!-- pairrun -->
## pairrun · ❔ 1 inconclusive · ✅ 23 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | website-stats | Server CPU | 488 ms | 501 ms | +8% (+38 ms) (−1% … +22%) | Inconclusive |

ℹ️ TTFB in "home" fell with run order on base only (τ −0.61), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ Environment drift: CLS in "website-sessions" rose with run order on both sides (τ +0.62 base, +0.59 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>23 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (±0 ms) (−1% … +1%) | 10.0% |
| ✅ | home | TTFB | +5% (±0 ms) (−2% … +12%) | 12.8% |
| ✅ | home | Main-thread CPU | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | home | Server CPU | ±0% (±0 ms) (−22% … +5%) | 23.4% |
| ✅ | home | Requests in all | 46–47 → 47, varies between runs | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | ±0% (±0 ms) (−3% … +4%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | +2% (+1 ms) (−7% … +10%) | 13.4% |
| ✅ | website-sessions | TTFB | −2% (±0 ms) (−11% … +5%) | 18.1% |
| ✅ | website-sessions | Main-thread CPU | ±0% (+1 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | ±0% (+1 ms) (−15% … +5%) | 15.3% |
| ✅ | website-sessions | Requests in all | 130–132 → 130–131, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 36, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | +1% (+4 ms) (−1% … +4%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | ±0% (±0 ms) (−7% … +9%) | 12.7% |
| ✅ | website-stats | TTFB | −3% (±0 ms) (−10% … +8%) | 15.6% |
| ✅ | website-stats | Main-thread CPU | ±0% (−2 ms) (−4% … +2%) | 5.7% |
| ✅ | website-stats | Requests in all | 112–113 → 112–113, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 63, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `047b01699ff102e21f462a6c79d85cba90071519` at merge base `047b016`; PR: `4802142a9fdca6ad0915e5267f4ce3ece03ce8c8` at `4802142`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 164 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 9 min 7 s · raw samples: `result.json in the pairrun-results artifact`
</details>
