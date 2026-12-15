<!-- pairrun -->
## pairrun · ⚠️ 2 warnings · ❔ 1 inconclusive · ✅ 21 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ⚠️ | home | TTFB | 6 ms | 7 ms | +23% (+1 ms) (+14% … +31%) | Slower |
| ⚠️ | website-stats | Server CPU | 486 ms | 610 ms | +23% (+114 ms) (+16% … +35%) | Slower |
| ❔ | website-stats | LCP | 318 ms | 342 ms | +7% (+24 ms) (+5% … +11%) | Inconclusive |

ℹ️ TTFB in "website-sessions" fell with run order on PR only (τ −0.58), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>21 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −1% (−4 ms) (−2% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | −1% (−4 ms) (−3% … ±0%) | 10.0% |
| ✅ | home | Main-thread CPU | −1% (−2 ms) (−3% … +2%) | 5.0% |
| ✅ | home | Server CPU | −20% (−40 ms) (−27% … +2%) | 25.1% |
| ✅ | home | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | −3% (−8 ms) (−6% … −1%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | −1% (−1 ms) (−11% … +8%) | 15.1% |
| ✅ | website-sessions | TTFB | −6% (±0 ms) (−22% … −1%) | 20.2% |
| ✅ | website-sessions | Main-thread CPU | −1% (−5 ms) (−3% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | −9% (−39 ms) (−15% … −2%) | 10.1% |
| ✅ | website-sessions | Requests in all | 136 → 135–136, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 39, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | +1% (+1 ms) (−6% … +9%) | 11.0% |
| ✅ | website-stats | TTFB | −6% (±0 ms) (−14% … ±0%) | 16.2% |
| ✅ | website-stats | Main-thread CPU | +1% (+11 ms) (−1% … +3%) | 5.0% |
| ✅ | website-stats | Requests in all | 112, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 64, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>Screenshots of the slower flows</summary>

In the results folder, next to result.json:

- home · open home: base `diagnostics/home-base-126.step-1.png`, PR `diagnostics/home-pr-127.step-1.png`
- website-stats · open websites: base `diagnostics/website-stats-base-134.step-1.png`, PR `diagnostics/website-stats-pr-135.step-1.png`
- website-stats · open Demo SaaS stats: base `diagnostics/website-stats-base-134.step-2.png`, PR `diagnostics/website-stats-pr-135.step-2.png`
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V45 96-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `83e05e592f614a1cea21e09e6119cd64fdf7ef3e` at merge base `83e05e5`; PR: `5bd314505b8f23065f8880b76664792b57da3c17` at `5bd3145`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 405 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 9 min 31 s · raw samples: `result.json in the pairrun-results artifact`
</details>
