<!-- pairrun -->
## pairrun · ❔ 3 inconclusive · ✅ 21 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | TTFB | 7 ms | 7 ms | +7% (±0 ms) (−2% … +23%) | Inconclusive |
| ❔ | home | Server CPU | 256 ms | 286 ms | +4% (+9 ms) (−10% … +31%) | Inconclusive |
| ❔ | website-stats | Server CPU | 615 ms | 643 ms | +10% (+60 ms) (±0% … +17%) | Inconclusive |

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>21 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (+2 ms) (−1% … +2%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (±0 ms) (−1% … +1%) | 10.0% |
| ✅ | home | Main-thread CPU | +1% (+3 ms) (−1% … +2%) | 5.0% |
| ✅ | home | Requests in all | 45, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 7, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | −2% (−10 ms) (−4% … ±0%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | −4% (−3 ms) (−13% … +9%) | 15.7% |
| ✅ | website-sessions | TTFB | +2% (±0 ms) (−5% … +6%) | 10.0% |
| ✅ | website-sessions | Main-thread CPU | −1% (−5 ms) (−2% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | −6% (−36 ms) (−13% … −1%) | 10.0% |
| ✅ | website-sessions | Requests in all | 142–145 → 143–144, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 28, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | +1% (+5 ms) (−2% … +5%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −6% (−6 ms) (−15% … +8%) | 16.9% |
| ✅ | website-stats | TTFB | +1% (±0 ms) (−6% … +10%) | 19.3% |
| ✅ | website-stats | Main-thread CPU | −1% (−6 ms) (−2% … +1%) | 5.0% |
| ✅ | website-stats | Requests in all | 108, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 55, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 7763 64-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `8764d67cb88fc0599bcc179bd5ed1b3629591770` at merge base `8764d67`; PR: `9ce61cd516744e73a3e854bc73fd73e56b4b7737` at `9ce61cd`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 228 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 10 min 14 s · raw samples: `result.json in the pairrun-results artifact`
</details>
