<!-- pairrun -->
## pairrun · ✅ 16 passed

⏭️ Skipped: "website-sessions" fails on both sides (flow broken). Error: `expect(locator).toBeVisible() failed · Locator: getByRole('columnheader', { name: 'Session' }) · Expected: visible · Timeout: 5000ms · Error: element(s) not fo…`

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>16 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −1% (−8 ms) (−2% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | −1% (−6 ms) (−2% … +1%) | 10.0% |
| ✅ | home | TTFB | +2% (±0 ms) (−4% … +10%) | 10.2% |
| ✅ | home | Main-thread CPU | −1% (−3 ms) (−2% … +1%) | 5.0% |
| ✅ | home | Server CPU | ±0% (−2 ms) (−19% … +2%) | 17.6% |
| ✅ | home | Requests in all | 45–46 → 45–46, varies between runs | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | ±0% (±0 ms) (−2% … +2%) | 5.0% |
| ✅ | website-stats | CLS | +0.001 (±0.000 … +0.002) | 0.020 |
| ✅ | website-stats | FCP | +1% (+1 ms) (−8% … +12%) | 12.2% |
| ✅ | website-stats | TTFB | −3% (±0 ms) (−8% … +2%) | 10.0% |
| ✅ | website-stats | Main-thread CPU | +1% (+8 ms) (±0% … +2%) | 5.0% |
| ✅ | website-stats | Server CPU | −2% (−14 ms) (−4% … ±0%) | 10.0% |
| ✅ | website-stats | Requests in all | 113 → 112–113, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 67, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 7763 64-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `513d517543534b4b7d88d52dcf1bb3b7e8b3b119` at merge base `513d517`; PR: `c49dda3214474b362c134114717a8f090d63522e` at `c49dda3`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 236 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 9 min 16 s · raw samples: `result.json in the pairrun-results artifact`
</details>
