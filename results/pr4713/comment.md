<!-- pairrun -->
## pairrun · ❔ 3 inconclusive · ✅ 21 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | Server CPU | 485 ms | 494 ms | +27% (+129 ms) (±0% … +33%) | Inconclusive |
| ❔ | website-stats | FCP | 96 ms | 104 ms | +3% (+3 ms) (−9% … +18%) | Inconclusive |
| ❔ | website-stats | TTFB | 8 ms | 8 ms | +5% (±0 ms) (−3% … +18%) | Inconclusive |

ℹ️ LCP in "home" fell with run order on base only (τ −0.50), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ Environment drift: FCP in "home" fell with run order on both sides (τ −0.53 base, −0.63 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>21 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −1% (−8 ms) (−2% … ±0%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (−1 ms) (−1% … +1%) | 10.0% |
| ✅ | home | TTFB | +1% (±0 ms) (−7% … +7%) | 10.9% |
| ✅ | home | Main-thread CPU | ±0% (−2 ms) (−1% … ±0%) | 5.0% |
| ✅ | home | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | ±0% (+2 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | +2% (+2 ms) (−6% … +12%) | 13.6% |
| ✅ | website-sessions | TTFB | +4% (±0 ms) (−3% … +11%) | 11.2% |
| ✅ | website-sessions | Main-thread CPU | ±0% (−3 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | −2% (−11 ms) (−5% … ±0%) | 10.0% |
| ✅ | website-sessions | Requests in all | 136, unchanged (every run) | any change in every run |
| ✅ | website-sessions | Queries in all | 39, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | −3% (−12 ms) (−5% … −1%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | Main-thread CPU | ±0% (−1 ms) (−2% … +1%) | 5.0% |
| ✅ | website-stats | Server CPU | −5% (−31 ms) (−13% … ±0%) | 10.3% |
| ✅ | website-stats | Requests in all | 112, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 64, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, INTEL(R) XEON(R) PLATINUM 8573C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `ce7a789bd2209f90e2219cdae927a184d60eecfc` at merge base `ce7a789`; PR: `39e4c08ff480e0519d8d75021ca30d6771de20a6` at `39e4c08`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 452 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 11 min 12 s · raw samples: `result.json in the pairrun-results artifact`
</details>
