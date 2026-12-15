<!-- pairrun -->
## pairrun · ❔ 6 inconclusive · ✅ 18 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | TTFB | 7 ms | 8 ms | ±0% (±0 ms) (−6% … +15%) | Inconclusive |
| ❔ | website-sessions | FCP | 94 ms | 100 ms | +11% (+10 ms) (+3% … +18%) | Inconclusive |
| ❔ | website-stats | LCP | 460 ms | 474 ms | +3% (+13 ms) (−1% … +7%) | Inconclusive |
| ❔ | website-stats | FCP | 92 ms | 96 ms | +5% (+5 ms) (−4% … +16%) | Inconclusive |
| ❔ | website-stats | TTFB | 8 ms | 8 ms | +10% (+1 ms) (+2% … +18%) | Inconclusive |
| ❔ | website-stats | Server CPU | 705 ms | 815 ms | +6% (+40 ms) (−2% … +17%) | Inconclusive |

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>18 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (±0 ms) (−1% … +1%) | 10.0% |
| ✅ | home | Main-thread CPU | ±0% (+1 ms) (−1% … +2%) | 5.0% |
| ✅ | home | Server CPU | −1% (−2 ms) (−20% … +5%) | 23.2% |
| ✅ | home | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | −1% (−4 ms) (−3% … +1%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | TTFB | ±0% (±0 ms) (−8% … +9%) | 14.0% |
| ✅ | website-sessions | Main-thread CPU | −1% (−5 ms) (−2% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | −2% (−15 ms) (−12% … +6%) | 13.7% |
| ✅ | website-sessions | Requests in all | 136, unchanged (every run) | any change in every run |
| ✅ | website-sessions | Queries in all | 39, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | Main-thread CPU | −1% (−14 ms) (−6% … ±0%) | 5.8% |
| ✅ | website-stats | Requests in all | 112, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 64, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 7763 64-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `c1f0a71743c08298fa01e97e3fc19a6c6f8c0ee5` at merge base `c1f0a71`; PR: `13a2f35e511bf194ab038ab442038517fd5d06ac` at `13a2f35`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 235 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 11 min 3 s · raw samples: `result.json in the pairrun-results artifact`
</details>
