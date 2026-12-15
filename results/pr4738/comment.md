<!-- pairrun -->
## pairrun · ❔ 1 inconclusive · ✅ 23 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | website-stats | Main-thread CPU | 884 ms | 886 ms | +2% (+17 ms) (±0% … +5%) | Inconclusive |

ℹ️ LCP in "website-stats" fell with run order on PR only (τ −0.60), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>23 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (+2 ms) (−1% … +2%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (±0 ms) (−1% … +1%) | 10.0% |
| ✅ | home | TTFB | ±0% (±0 ms) (−4% … +7%) | 16.3% |
| ✅ | home | Main-thread CPU | ±0% (+1 ms) (−1% … +2%) | 5.0% |
| ✅ | home | Server CPU | +1% (+1 ms) (−4% … +7%) | 18.6% |
| ✅ | home | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | −3% (−9 ms) (−5% … ±0%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | −3% (−2 ms) (−12% … +6%) | 14.3% |
| ✅ | website-sessions | TTFB | +1% (±0 ms) (−3% … +3%) | 10.0% |
| ✅ | website-sessions | Main-thread CPU | ±0% (−3 ms) (−2% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | −5% (−19 ms) (−9% … −1%) | 10.0% |
| ✅ | website-sessions | Requests in all | 136, unchanged (every run) | any change in every run |
| ✅ | website-sessions | Queries in all | 39, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | +1% (+2 ms) (−1% … +3%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −3% (−2 ms) (−11% … +8%) | 17.1% |
| ✅ | website-stats | TTFB | +2% (±0 ms) (−5% … +9%) | 18.7% |
| ✅ | website-stats | Server CPU | +1% (+5 ms) (−2% … +4%) | 10.0% |
| ✅ | website-stats | Requests in all | 112, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 64, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V45 96-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `a194bd2c83dbc7af24dbf5cd09af1614aa1c93f9` at merge base `a194bd2`; PR: `4700cf090a84bd9ef82287ca707edd53c9274f34` at `4700cf0`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 402 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 9 min 22 s · raw samples: `result.json in the pairrun-results artifact`
</details>
