<!-- pairrun -->
## pairrun · ❔ 3 inconclusive · ✅ 21 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | website-sessions | FCP | 72 ms | 74 ms | +8% (+6 ms) (±0% … +18%) | Inconclusive |
| ❔ | website-stats | TTFB | 6 ms | 7 ms | +5% (±0 ms) (−1% … +13%) | Inconclusive |
| ❔ | website-stats | Server CPU | 510 ms | 531 ms | +5% (+24 ms) (−3% … +16%) | Inconclusive |

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>21 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (−2 ms) (−2% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (±0 ms) (−1% … +1%) | 10.0% |
| ✅ | home | TTFB | +5% (±0 ms) (−1% … +15%) | 21.6% |
| ✅ | home | Main-thread CPU | ±0% (−1 ms) (−2% … +1%) | 5.0% |
| ✅ | home | Server CPU | +1% (+4 ms) (−20% … +29%) | 32.0% |
| ✅ | home | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | +1% (+4 ms) (−1% … +3%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | TTFB | +3% (±0 ms) (−6% … +13%) | 16.1% |
| ✅ | website-sessions | Main-thread CPU | +1% (+5 ms) (±0% … +2%) | 5.0% |
| ✅ | website-sessions | Server CPU | +1% (+3 ms) (−9% … +6%) | 11.1% |
| ✅ | website-sessions | Requests in all | 135–136 → 136, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 39, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | +1% (+2 ms) (−3% … +4%) | 6.3% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −4% (−3 ms) (−15% … +7%) | 18.5% |
| ✅ | website-stats | Main-thread CPU | +1% (+9 ms) (−1% … +3%) | 5.0% |
| ✅ | website-stats | Requests in all | 112, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 64, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V74 80-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `4278f6c785382e3ebf4c9ff0f37572c76e1971fd` at merge base `4278f6c`; PR: `6a8e41915100010a74515aaa00a1fa34da24a8b9` at `6a8e419`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 407 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 10 min 36 s · raw samples: `result.json in the pairrun-results artifact`
</details>
