<!-- pairrun -->
## pairrun · ❔ 1 inconclusive · ✅ 15 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | Server CPU | 238 ms | 229 ms | ±0% (−1 ms) (−26% … +44%) | Inconclusive |

⏭️ Skipped: "website-sessions" fails on both sides (flow broken). Error: `expect(locator).toBeVisible() failed · Locator: getByRole('columnheader', { name: 'Session' }) · Expected: visible · Timeout: 5000ms · Error: element(s) not fo…`

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>15 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (+2 ms) (−1% … +2%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (±0 ms) (−1% … +2%) | 10.0% |
| ✅ | home | TTFB | +3% (±0 ms) (−5% … +17%) | 18.6% |
| ✅ | home | Main-thread CPU | ±0% (−1 ms) (−2% … ±0%) | 5.0% |
| ✅ | home | Requests in all | 45–46 → 46, varies between runs | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | −1% (−2 ms) (−3% … +2%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −1% (−1 ms) (−15% … +11%) | 18.6% |
| ✅ | website-stats | TTFB | −5% (±0 ms) (−13% … +6%) | 13.1% |
| ✅ | website-stats | Main-thread CPU | ±0% (−5 ms) (−2% … +1%) | 5.0% |
| ✅ | website-stats | Server CPU | −1% (−7 ms) (−4% … +1%) | 10.0% |
| ✅ | website-stats | Requests in all | 111–112 → 111–112, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 62, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `67c42ecb21b97cbc10a76d727367553d1a98abee` at merge base `67c42ec`; PR: `8f02fc1a36959b0b71af50b7955035bcc9cc5a36` at `8f02fc1`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 163 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 7 min 21 s · raw samples: `result.json in the pairrun-results artifact`
</details>
