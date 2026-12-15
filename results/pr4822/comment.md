<!-- pairrun -->
## pairrun · ❔ 2 inconclusive · ✅ 22 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | website-sessions | FCP | 72 ms | 74 ms | +4% (+3 ms) (−3% … +14%) | Inconclusive |
| ❔ | website-stats | Main-thread CPU | 1,136 ms | 1,152 ms | +2% (+28 ms) (−1% … +11%) | Inconclusive |

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>22 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −1% (−6 ms) (−3% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (±0 ms) (−1% … +1%) | 10.0% |
| ✅ | home | TTFB | +1% (±0 ms) (−7% … +9%) | 10.6% |
| ✅ | home | Main-thread CPU | ±0% (−2 ms) (−2% … +2%) | 5.0% |
| ✅ | home | Server CPU | −2% (−4 ms) (−25% … +5%) | 30.7% |
| ✅ | home | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | −1% (−4 ms) (−4% … +2%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | TTFB | −1% (±0 ms) (−6% … +5%) | 10.0% |
| ✅ | website-sessions | Main-thread CPU | +1% (+5 ms) (−1% … +2%) | 5.0% |
| ✅ | website-sessions | Server CPU | ±0% (±0 ms) (−4% … +11%) | 14.2% |
| ✅ | website-sessions | Requests in all | 137, unchanged (every run) | any change in every run |
| ✅ | website-sessions | Queries in all | 39, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | ±0% (±0 ms) (−4% … +2%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −5% (−4 ms) (−13% … +3%) | 12.3% |
| ✅ | website-stats | TTFB | −2% (±0 ms) (−12% … +6%) | 13.9% |
| ✅ | website-stats | Server CPU | −3% (−18 ms) (−11% … +4%) | 10.9% |
| ✅ | website-stats | Requests in all | 112, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 64, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V74 80-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `eceb6ce419720e1a7906692d6d088f431e2055f4` at merge base `eceb6ce`; PR: `b6149b52c00e68c8a92517a8cd67690300fb0fae` at `b6149b5`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 408 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 10 min 43 s · raw samples: `result.json in the pairrun-results artifact`
</details>
