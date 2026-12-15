<!-- pairrun -->
## pairrun · ❔ 3 inconclusive · ✅ 21 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | Server CPU | 315 ms | 472 ms | +25% (+77 ms) (+2% … +33%) | Inconclusive |
| ❔ | website-sessions | TTFB | 8 ms | 8 ms | +8% (+1 ms) (±0% … +13%) | Inconclusive |
| ❔ | website-stats | TTFB | 7 ms | 8 ms | +5% (±0 ms) (−1% … +11%) | Inconclusive |

ℹ️ LCP in "home" fell with run order on base only (τ −0.65), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ FCP in "home" fell with run order on base only (τ −0.59), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>21 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −1% (−6 ms) (−2% … ±0%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | −1% (−7 ms) (−3% … ±0%) | 10.0% |
| ✅ | home | TTFB | −9% (−1 ms) (−18% … −2%) | 12.8% |
| ✅ | home | Main-thread CPU | −1% (−3 ms) (−2% … +1%) | 5.0% |
| ✅ | home | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | −1% (−4 ms) (−3% … ±0%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | −2% (−2 ms) (−8% … +11%) | 15.6% |
| ✅ | website-sessions | Main-thread CPU | −1% (−6 ms) (−2% … ±0%) | 5.0% |
| ✅ | website-sessions | Server CPU | +1% (+5 ms) (−3% … +3%) | 10.0% |
| ✅ | website-sessions | Requests in all | 137, unchanged (every run) | any change in every run |
| ✅ | website-sessions | Queries in all | 39, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | ±0% (−1 ms) (−3% … +2%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −2% (−2 ms) (−9% … +5%) | 11.5% |
| ✅ | website-stats | Main-thread CPU | −4% (−56 ms) (−8% … +1%) | 6.1% |
| ✅ | website-stats | Server CPU | −4% (−30 ms) (−14% … −1%) | 10.0% |
| ✅ | website-stats | Requests in all | 112, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 64, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 7763 64-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `f703fdedf4b21f95e41bb14909d59efaf79f5aaf` at merge base `f703fde`; PR: `448107d17209ec953dabcda467dfb5f55e144868` at `448107d`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 235 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 11 min 14 s · raw samples: `result.json in the pairrun-results artifact`
</details>
