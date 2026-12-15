<!-- pairrun -->
## pairrun · ✅ 16 passed

⏭️ Skipped: "website-sessions" fails on both sides (flow broken). Error: `expect(locator).toBeVisible() failed · Locator: getByRole('columnheader', { name: 'Session' }) · Expected: visible · Timeout: 5000ms · Error: element(s) not fo…`

ℹ️ TTFB in "home" fell with run order on base only (τ −0.61), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>16 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −2% (−12 ms) (−3% … ±0%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | −1% (−4 ms) (−2% … +1%) | 10.0% |
| ✅ | home | TTFB | −2% (±0 ms) (−6% … +3%) | 10.0% |
| ✅ | home | Main-thread CPU | ±0% (−1 ms) (−1% … ±0%) | 5.0% |
| ✅ | home | Server CPU | −1% (−2 ms) (−19% … +4%) | 20.8% |
| ✅ | home | Requests in all | 46, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | ±0% (±0 ms) (−2% … +2%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −8% (−8 ms) (−14% … +4%) | 14.4% |
| ✅ | website-stats | TTFB | −5% (±0 ms) (−12% … +1%) | 10.0% |
| ✅ | website-stats | Main-thread CPU | −2% (−31 ms) (−7% … +6%) | 9.4% |
| ✅ | website-stats | Server CPU | −4% (−23 ms) (−6% … −1%) | 11.0% |
| ✅ | website-stats | Requests in all | 111–112 → 111–112, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 62, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V74 80-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `ab07a983316f8dcc65b87e6752519da22f6d22c3` at merge base `ab07a98`; PR: `9166a4082ca0cbdc1d9abeea582536c0f500b0d3` at `9166a40`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 224 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 8 min 58 s · raw samples: `result.json in the pairrun-results artifact`
</details>
