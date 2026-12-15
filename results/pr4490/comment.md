<!-- pairrun -->
## pairrun · ❔ 4 inconclusive · ✅ 20 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | TTFB | 6 ms | 7 ms | +8% (+1 ms) (+1% … +17%) | Inconclusive |
| ❔ | website-stats | FCP | 80 ms | 92 ms | +8% (+6 ms) (−4% … +25%) | Inconclusive |
| ❔ | website-stats | Main-thread CPU | 1,211 ms | 1,259 ms | +1% (+11 ms) (−2% … +6%) | Inconclusive |
| ❔ | website-stats | Server CPU | 670 ms | 787 ms | +10% (+67 ms) (−2% … +16%) | Inconclusive |

ℹ️ Environment drift: TTFB in "home" fell with run order on both sides (τ −0.69 base, −0.53 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>20 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (−3 ms) (−2% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (−3 ms) (−1% … +1%) | 10.0% |
| ✅ | home | Main-thread CPU | −1% (−3 ms) (−1% … ±0%) | 5.0% |
| ✅ | home | Server CPU | −12% (−34 ms) (−24% … +1%) | 23.7% |
| ✅ | home | Requests in all | 46–47 → 46–47, varies between runs | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | −1% (−4 ms) (−2% … +1%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | −2% (−2 ms) (−8% … +6%) | 12.1% |
| ✅ | website-sessions | TTFB | −1% (±0 ms) (−6% … +7%) | 14.5% |
| ✅ | website-sessions | Main-thread CPU | −1% (−9 ms) (−2% … ±0%) | 5.0% |
| ✅ | website-sessions | Server CPU | ±0% (+1 ms) (−3% … +4%) | 10.0% |
| ✅ | website-sessions | Requests in all | 134–135 → 134–138, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 36, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | +2% (+8 ms) (−1% … +5%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | TTFB | −1% (±0 ms) (−8% … +4%) | 18.6% |
| ✅ | website-stats | Requests in all | 114–115 → 114–115, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 63, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 7763 64-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `ad98e091a339f586c4c49617d574690b95cf2989` at merge base `ad98e09`; PR: `d8f5821bf5e4da04f47c4f922da28cc0d737a90f` at `d8f5821`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 244 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 10 min 59 s · raw samples: `result.json in the pairrun-results artifact`
</details>
