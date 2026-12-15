<!-- pairrun -->
## pairrun · ❔ 2 inconclusive · ✅ 22 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | Server CPU | 276 ms | 356 ms | +5% (+15 ms) (±0% … +37%) | Inconclusive |
| ❔ | website-sessions | TTFB | 7 ms | 8 ms | +7% (±0 ms) (±0% … +19%) | Inconclusive |

ℹ️ LCP in "website-sessions" fell with run order on PR only (τ −0.52), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ LCP in "website-stats" fell with run order on base only (τ −0.62), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>22 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | +2% (+12 ms) (±0% … +4%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | +2% (+10 ms) (±0% … +4%) | 10.0% |
| ✅ | home | TTFB | +5% (±0 ms) (−5% … +18%) | 30.8% |
| ✅ | home | Main-thread CPU | ±0% (+1 ms) (±0% … +1%) | 5.0% |
| ✅ | home | Requests in all | 46, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 9, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | ±0% (±0 ms) (−3% … +3%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | −3% (−2 ms) (−15% … +10%) | 18.6% |
| ✅ | website-sessions | Main-thread CPU | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | ±0% (+2 ms) (−12% … +4%) | 10.0% |
| ✅ | website-sessions | Requests in all | 146–147 → 145–147, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 30, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | +1% (+2 ms) (−1% … +3%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −3% (−2 ms) (−10% … +8%) | 16.4% |
| ✅ | website-stats | TTFB | −1% (±0 ms) (−11% … +7%) | 13.6% |
| ✅ | website-stats | Main-thread CPU | −1% (−9 ms) (−2% … ±0%) | 5.0% |
| ✅ | website-stats | Server CPU | ±0% (+1 ms) (−3% … +3%) | 10.3% |
| ✅ | website-stats | Requests in all | 109, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 57, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `4e317e6732180e2615a689bb24a1d74366673d54` at merge base `4e317e6`; PR: `5c7e4e27a39396c73b60a9ed30e50d0fd3324213` at `5c7e4e2`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 185 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 8 min 42 s · raw samples: `result.json in the pairrun-results artifact`
</details>
