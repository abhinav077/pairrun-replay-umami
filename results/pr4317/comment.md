<!-- pairrun -->
## pairrun · ❔ 6 inconclusive · ✅ 18 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | website-sessions | LCP | 302 ms | 324 ms | +5% (+16 ms) (+2% … +8%) | Inconclusive |
| ❔ | website-sessions | FCP | 64 ms | 68 ms | +9% (+6 ms) (±0% … +21%) | Inconclusive |
| ❔ | website-sessions | TTFB | 7 ms | 7 ms | +6% (±0 ms) (−2% … +13%) | Inconclusive |
| ❔ | website-sessions | Server CPU | 473 ms | 510 ms | +7% (+32 ms) (±0% … +21%) | Inconclusive |
| ❔ | website-stats | FCP | 64 ms | 70 ms | +11% (+7 ms) (+2% … +20%) | Inconclusive |
| ❔ | website-stats | TTFB | 7 ms | 7 ms | +3% (±0 ms) (−2% … +15%) | Inconclusive |

ℹ️ TTFB in "home" fell with run order on PR only (τ −0.62), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ TTFB in "website-stats" fell with run order on base only (τ −0.66), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>18 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −1% (−8 ms) (−3% … ±0%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | −1% (−4 ms) (−2% … ±0%) | 10.0% |
| ✅ | home | TTFB | −7% (±0 ms) (−12% … −1%) | 10.0% |
| ✅ | home | Main-thread CPU | −2% (−7 ms) (−4% … ±0%) | 5.0% |
| ✅ | home | Server CPU | −3% (−7 ms) (−13% … ±0%) | 25.5% |
| ✅ | home | Requests in all | 45, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 7, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … +0.001) | 0.020 |
| ✅ | website-sessions | Main-thread CPU | +2% (+11 ms) (±0% … +4%) | 5.0% |
| ✅ | website-sessions | Requests in all | 143–145 → 143–145, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 28, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | ±0% (−1 ms) (−3% … +3%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | Main-thread CPU | +1% (+5 ms) (±0% … +2%) | 5.0% |
| ✅ | website-stats | Server CPU | −3% (−16 ms) (−13% … ±0%) | 10.0% |
| ✅ | website-stats | Requests in all | 108, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 55, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V45 96-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `eb1d0ffcdd9f332403d361dd2b9512bb5235f294` at merge base `eb1d0ff`; PR: `3218675e6df0d1e8490a659daed26fcafd8e9801` at `3218675`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 584 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 9 min 56 s · raw samples: `result.json in the pairrun-results artifact`
</details>
