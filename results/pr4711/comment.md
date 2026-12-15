<!-- pairrun -->
## pairrun · ❔ 3 inconclusive · ✅ 21 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | TTFB | 6 ms | 6 ms | +6% (±0 ms) (−4% … +18%) | Inconclusive |
| ❔ | home | Server CPU | 187 ms | 245 ms | +7% (+14 ms) (−4% … +55%) | Inconclusive |
| ❔ | website-sessions | FCP | 60 ms | 68 ms | +6% (+4 ms) (−6% … +19%) | Inconclusive |

ℹ️ 1 pair left out: the CPU speed check just before it was more than 20% off this run's usual speed, so the machine was busy with something else.

ℹ️ TTFB in "home" fell with run order on PR only (τ −0.61), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ LCP in "website-stats" fell with run order on PR only (τ −0.69), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>21 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (+2 ms) (−1% … +2%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | +1% (+4 ms) (±0% … +2%) | 10.0% |
| ✅ | home | Main-thread CPU | +1% (+2 ms) (±0% … +2%) | 5.0% |
| ✅ | home | Requests in all | 46, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | +1% (+2 ms) (−2% … +3%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | TTFB | ±0% (±0 ms) (−10% … +8%) | 14.4% |
| ✅ | website-sessions | Main-thread CPU | ±0% (−1 ms) (−2% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | −2% (−6 ms) (−7% … +4%) | 11.5% |
| ✅ | website-sessions | Requests in all | 134 → 133–134, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 35, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | +1% (+2 ms) (−6% … +6%) | 8.4% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | +4% (+2 ms) (−6% … +18%) | 17.8% |
| ✅ | website-stats | TTFB | −1% (±0 ms) (−8% … +7%) | 12.1% |
| ✅ | website-stats | Main-thread CPU | −2% (−12 ms) (−4% … +1%) | 5.0% |
| ✅ | website-stats | Server CPU | −4% (−18 ms) (−18% … +10%) | 21.2% |
| ✅ | website-stats | Requests in all | 110–111 → 111, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 62, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V45 96-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `fc39d3d65daf50f810b373a5094249f491bcf31d` at merge base `fc39d3d`; PR: `b74e4081295e0f004496bb02bcef91c6dce00720` at `b74e408`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 398 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 9 min 14 s · raw samples: `result.json in the pairrun-results artifact`
</details>
