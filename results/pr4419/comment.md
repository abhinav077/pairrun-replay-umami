<!-- pairrun -->
## pairrun · ❔ 2 inconclusive · ✅ 14 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | Server CPU | 270 ms | 280 ms | +3% (+9 ms) (−1% … +18%) | Inconclusive |
| ❔ | website-stats | FCP | 74 ms | 82 ms | +6% (+4 ms) (−8% … +21%) | Inconclusive |

⏭️ Skipped: "website-sessions" fails on both sides (flow broken). Error: `expect(locator).toBeVisible() failed · Locator: getByRole('columnheader', { name: 'Session' }) · Expected: visible · Timeout: 5000ms · Error: element(s) not fo…`

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>14 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (±0 ms) (−2% … +2%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (−2 ms) (−2% … +2%) | 10.0% |
| ✅ | home | TTFB | −1% (±0 ms) (−9% … +8%) | 13.4% |
| ✅ | home | Main-thread CPU | −1% (−4 ms) (−3% … +1%) | 5.0% |
| ✅ | home | Requests in all | 45–46 → 45–46, varies between runs | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | +1% (+2 ms) (−1% … +3%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | TTFB | −3% (±0 ms) (−12% … +2%) | 11.2% |
| ✅ | website-stats | Main-thread CPU | ±0% (+2 ms) (−2% … +2%) | 5.0% |
| ✅ | website-stats | Server CPU | −2% (−10 ms) (−9% … +1%) | 10.0% |
| ✅ | website-stats | Requests in all | 112–113 → 112–113, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 67, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V74 80-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `9c453d02de9f18a6c0b5fb04b9217e2ae3ba4ada` at merge base `9c453d0`; PR: `359ecbea3d7dd991ac437f2a227d68f0aa7efd1f` at `359ecbe`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 416 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 8 min 58 s · raw samples: `result.json in the pairrun-results artifact`
</details>
