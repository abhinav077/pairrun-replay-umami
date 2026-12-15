<!-- pairrun -->
## pairrun · ❔ 3 inconclusive · ✅ 21 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | website-sessions | Server CPU | 412 ms | 430 ms | +3% (+13 ms) (±0% … +17%) | Inconclusive |
| ❔ | website-stats | LCP | 308 ms | 318 ms | +2% (+6 ms) (−2% … +6%) | Inconclusive |
| ❔ | website-stats | Server CPU | 432 ms | 462 ms | +8% (+33 ms) (+1% … +18%) | Inconclusive |

ℹ️ TTFB in "home" fell with run order on PR only (τ −0.59), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ CLS in "website-sessions" fell with run order on base only (τ −0.59), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>21 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −3% (−16 ms) (−4% … −1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | −1% (−6 ms) (−2% … ±0%) | 10.0% |
| ✅ | home | TTFB | −2% (±0 ms) (−8% … +5%) | 10.5% |
| ✅ | home | Main-thread CPU | −2% (−6 ms) (−4% … −1%) | 5.0% |
| 🟢 | home | Server CPU | −26% (−87 ms) (−42% … −21%) | 21.8% |
| ✅ | home | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | +1% (+2 ms) (−1% … +3%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | −5% (−3 ms) (−13% … +3%) | 14.7% |
| 🟢 | website-sessions | TTFB | −12% (−1 ms) (−15% … −4%) | 10.0% |
| ✅ | website-sessions | Main-thread CPU | +1% (+4 ms) (−1% … +2%) | 5.0% |
| ✅ | website-sessions | Requests in all | 135–136 → 136, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 39, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | ±0% (±0 ms) (−11% … +15%) | 22.0% |
| ✅ | website-stats | TTFB | +7% (±0 ms) (−8% … +16%) | 21.5% |
| ✅ | website-stats | Main-thread CPU | −2% (−16 ms) (−4% … ±0%) | 5.0% |
| ✅ | website-stats | Requests in all | 112, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 64, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V45 96-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `87e487f24852ed7552ebb652e64bba76947994e1` at merge base `87e487f`; PR: `120c5d43ac53c3647eb173aa65152b558e34091c` at `120c5d4`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 400 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 9 min 33 s · raw samples: `result.json in the pairrun-results artifact`
</details>
