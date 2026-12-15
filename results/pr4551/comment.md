<!-- pairrun -->
## pairrun · ✅ 24 passed

ℹ️ TTFB in "website-stats" fell with run order on PR only (τ −0.53), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>24 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (−2 ms) (−2% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (±0 ms) (−1% … ±0%) | 10.0% |
| ✅ | home | TTFB | ±0% (±0 ms) (−7% … +6%) | 10.7% |
| ✅ | home | Main-thread CPU | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | home | Server CPU | +1% (+2 ms) (−2% … +4%) | 15.6% |
| ✅ | home | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | ±0% (±0 ms) (−2% … +2%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | +8% (+7 ms) (−9% … +19%) | 20.2% |
| ✅ | website-sessions | TTFB | +3% (±0 ms) (−2% … +9%) | 10.0% |
| ✅ | website-sessions | Main-thread CPU | ±0% (−4 ms) (−2% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | −1% (−3 ms) (−7% … +2%) | 10.0% |
| ✅ | website-sessions | Requests in all | 130–133 → 130–132, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 36, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | ±0% (±0 ms) (−2% … +1%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −8% (−7 ms) (−14% … +4%) | 16.5% |
| ✅ | website-stats | TTFB | ±0% (±0 ms) (−5% … +6%) | 10.2% |
| ✅ | website-stats | Main-thread CPU | −1% (−15 ms) (−4% … +6%) | 7.5% |
| ✅ | website-stats | Server CPU | +1% (+6 ms) (−3% … +6%) | 10.0% |
| ✅ | website-stats | Requests in all | 112–113 → 112–113, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 63, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 7763 64-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `bbacf76268dd2d6669ef537afb4e469ffa69ad70` at merge base `bbacf76`; PR: `08a55b36210ae07640a5dd1b4a839aaa825bb940` at `08a55b3`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 231 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 11 min 7 s · raw samples: `result.json in the pairrun-results artifact`
</details>
