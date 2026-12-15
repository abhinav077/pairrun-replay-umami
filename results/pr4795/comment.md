<!-- pairrun -->
## pairrun · ❔ 5 inconclusive · ✅ 19 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | TTFB | 6 ms | 6 ms | +7% (±0 ms) (±0% … +16%) | Inconclusive |
| ❔ | website-sessions | FCP | 72 ms | 74 ms | +6% (+4 ms) (−2% … +16%) | Inconclusive |
| ❔ | website-stats | LCP | 376 ms | 386 ms | +3% (+10 ms) (−1% … +5%) | Inconclusive |
| ❔ | website-stats | FCP | 72 ms | 76 ms | +9% (+6 ms) (±0% … +21%) | Inconclusive |
| ❔ | website-stats | Server CPU | 564 ms | 630 ms | +4% (+21 ms) (−3% … +16%) | Inconclusive |

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>19 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (+2 ms) (±0% … +1%) | 10.0% |
| ✅ | home | Main-thread CPU | ±0% (−1 ms) (−1% … +1%) | 5.0% |
| ✅ | home | Server CPU | −4% (−9 ms) (−23% … ±0%) | 19.4% |
| ✅ | home | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | +1% (+4 ms) (−3% … +4%) | 5.3% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | TTFB | −5% (±0 ms) (−12% … +5%) | 13.9% |
| ✅ | website-sessions | Main-thread CPU | −2% (−12 ms) (−3% … ±0%) | 5.0% |
| ✅ | website-sessions | Server CPU | −5% (−29 ms) (−16% … +5%) | 16.5% |
| ✅ | website-sessions | Requests in all | 137–138 → 137–138, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 39, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | TTFB | +9% (+1 ms) (+3% … +16%) | 16.7% |
| ✅ | website-stats | Main-thread CPU | +1% (+9 ms) (−3% … +3%) | 6.0% |
| ✅ | website-stats | Requests in all | 112, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 64, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V74 80-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `6a483b261250c3b2681ecf09d31fb06942880bdd` at merge base `6a483b2`; PR: `516cad80710e6b5f8cb48b86f5bf5b6972a10099` at `516cad8`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 439 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 10 min 31 s · raw samples: `result.json in the pairrun-results artifact`
</details>
