<!-- pairrun -->
## pairrun · ❔ 2 inconclusive · ✅ 22 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | website-sessions | LCP | 288 ms | 298 ms | +3% (+8 ms) (±0% … +6%) | Inconclusive |
| ❔ | website-sessions | Server CPU | 462 ms | 481 ms | +5% (+22 ms) (−1% … +18%) | Inconclusive |

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>22 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −2% (−14 ms) (−4% … −1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | −1% (−4 ms) (−2% … ±0%) | 10.0% |
| ✅ | home | TTFB | ±0% (±0 ms) (−6% … +7%) | 10.3% |
| ✅ | home | Main-thread CPU | −1% (−4 ms) (−2% … −1%) | 5.0% |
| ✅ | home | Server CPU | −14% (−49 ms) (−25% … +2%) | 25.9% |
| ✅ | home | Requests in all | 46, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 9, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | ±0% (±0 ms) (−6% … +16%) | 16.7% |
| ✅ | website-sessions | TTFB | −5% (±0 ms) (−14% … +4%) | 13.6% |
| ✅ | website-sessions | Main-thread CPU | +1% (+6 ms) (±0% … +2%) | 5.0% |
| ✅ | website-sessions | Requests in all | 145–147 → 146–147, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 30, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | +1% (+4 ms) (−1% … +3%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −5% (−3 ms) (−15% … +6%) | 15.9% |
| ✅ | website-stats | TTFB | +2% (±0 ms) (−5% … +10%) | 13.4% |
| ✅ | website-stats | Main-thread CPU | −1% (−5 ms) (−2% … ±0%) | 5.0% |
| ✅ | website-stats | Server CPU | +1% (+3 ms) (−7% … +3%) | 13.1% |
| ✅ | website-stats | Requests in all | 109, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 57, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `23befec086474f6c0a17c0af5d7c0e378a348db5` at merge base `23befec`; PR: `c64f99ac9d63f2b209c53a0e1617beece6203e71` at `c64f99a`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 187 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 8 min 36 s · raw samples: `result.json in the pairrun-results artifact`
</details>
