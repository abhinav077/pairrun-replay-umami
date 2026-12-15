<!-- pairrun -->
## pairrun · ❔ 2 inconclusive · ✅ 22 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | Server CPU | 247 ms | 371 ms | +26% (+64 ms) (+1% … +54%) | Inconclusive |
| ❔ | website-stats | TTFB | 7 ms | 8 ms | +8% (+1 ms) (+2% … +19%) | Inconclusive |

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>22 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (±0 ms) (−2% … +2%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (−2 ms) (−1% … +1%) | 10.0% |
| ✅ | home | TTFB | −2% (±0 ms) (−7% … +3%) | 10.0% |
| ✅ | home | Main-thread CPU | +1% (+5 ms) (−1% … +2%) | 5.0% |
| ✅ | home | Requests in all | 45–46 → 45–46, varies between runs | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | −1% (−4 ms) (−3% … +1%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | +3% (+3 ms) (−8% … +16%) | 15.9% |
| ✅ | website-sessions | TTFB | +8% (+1 ms) (−4% … +13%) | 13.7% |
| ✅ | website-sessions | Main-thread CPU | ±0% (−4 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | +2% (+9 ms) (−4% … +7%) | 10.0% |
| ✅ | website-sessions | Requests in all | 127–128 → 127–130, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 36, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | ±0% (+2 ms) (−2% … +2%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −9% (−6 ms) (−20% … +6%) | 19.4% |
| ✅ | website-stats | Main-thread CPU | +1% (+14 ms) (±0% … +3%) | 5.0% |
| ✅ | website-stats | Server CPU | −1% (−6 ms) (−11% … +4%) | 12.6% |
| ✅ | website-stats | Requests in all | 112–113 → 112–113, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 67, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V45 96-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `89b1b1ebe007beafe4b2316f8f04e2307c14f2f3` at merge base `89b1b1e`; PR: `66ac44682ad7f2efbeba386bf24dbc2c0f192a0c` at `66ac446`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 485 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 10 min 30 s · raw samples: `result.json in the pairrun-results artifact`
</details>
