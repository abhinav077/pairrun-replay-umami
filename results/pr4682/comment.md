<!-- pairrun -->
## pairrun · ❔ 3 inconclusive · ✅ 21 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | website-sessions | FCP | 64 ms | 68 ms | +3% (+2 ms) (−4% … +12%) | Inconclusive |
| ❔ | website-sessions | TTFB | 7 ms | 7 ms | +8% (+1 ms) (+3% … +14%) | Inconclusive |
| ❔ | website-stats | Main-thread CPU | 892 ms | 897 ms | ±0% (−2 ms) (−2% … +9%) | Inconclusive |

ℹ️ Environment drift: CLS in "website-sessions" fell with run order on both sides (τ −0.69 base, −0.69 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>21 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | +1% (+4 ms) (−1% … +2%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | +1% (+3 ms) (−1% … +2%) | 10.0% |
| ✅ | home | TTFB | −2% (±0 ms) (−11% … +7%) | 20.3% |
| ✅ | home | Main-thread CPU | ±0% (+1 ms) (−1% … +1%) | 5.0% |
| ✅ | home | Server CPU | ±0% (±0 ms) (−2% … +2%) | 10.0% |
| ✅ | home | Requests in all | 45–46 → 46, varies between runs | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | ±0% (±0 ms) (−2% … +2%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | Main-thread CPU | ±0% (−1 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | +1% (+3 ms) (±0% … +3%) | 10.0% |
| ✅ | website-sessions | Requests in all | 135, unchanged (every run) | any change in every run |
| ✅ | website-sessions | Queries in all | 35, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | ±0% (±0 ms) (−2% … +2%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | +5% (+3 ms) (−8% … +18%) | 19.3% |
| ✅ | website-stats | TTFB | ±0% (±0 ms) (−9% … +5%) | 14.1% |
| ✅ | website-stats | Server CPU | ±0% (+2 ms) (−1% … +2%) | 10.0% |
| ✅ | website-stats | Requests in all | 110–111 → 110–111, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 62, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `ab591d90ab835d4f97ee1b8d3fe867c30dd88bd5` at merge base `ab591d9`; PR: `ebcc74f94569aa466e0bd78afd98f623f9bb3c53` at `ebcc74f`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 162 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 8 min 51 s · raw samples: `result.json in the pairrun-results artifact`
</details>
