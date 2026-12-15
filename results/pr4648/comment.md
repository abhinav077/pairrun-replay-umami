<!-- pairrun -->
## pairrun · ✅ 24 passed

ℹ️ 1 pair left out: the CPU speed check just before it was more than 20% off this run's usual speed, so the machine was busy with something else.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>24 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | +1% (+8 ms) (±0% … +2%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | +1% (+6 ms) (±0% … +3%) | 10.0% |
| ✅ | home | TTFB | −3% (±0 ms) (−12% … +4%) | 14.5% |
| ✅ | home | Main-thread CPU | ±0% (±0 ms) (−2% … +2%) | 5.0% |
| ✅ | home | Server CPU | −1% (−1 ms) (−21% … +27%) | 33.2% |
| ✅ | home | Requests in all | 45–46 → 46, varies between runs | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | −2% (−6 ms) (−4% … ±0%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | −5% (−4 ms) (−15% … +5%) | 17.4% |
| ✅ | website-sessions | TTFB | −9% (−1 ms) (−15% … −2%) | 12.7% |
| ✅ | website-sessions | Main-thread CPU | −1% (−5 ms) (−2% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | +5% (+21 ms) (−6% … +17%) | 17.3% |
| ✅ | website-sessions | Requests in all | 134–135 → 134–135, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 35, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | −3% (−10 ms) (−5% … ±0%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | ±0% (±0 ms) (−8% … +6%) | 10.4% |
| ✅ | website-stats | TTFB | −2% (±0 ms) (−9% … +5%) | 10.0% |
| ✅ | website-stats | Main-thread CPU | −2% (−22 ms) (−6% … +2%) | 6.0% |
| ✅ | website-stats | Server CPU | −2% (−9 ms) (−7% … +2%) | 10.7% |
| ✅ | website-stats | Requests in all | 111, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 62, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V45 96-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `a1a90db6b80feb0f4329451df4f7828c79bbcf6c` at merge base `a1a90db`; PR: `969c9e27c791947d32b81b9db4daef7df2d685c5` at `969c9e2`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 406 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 9 min 55 s · raw samples: `result.json in the pairrun-results artifact`
</details>
