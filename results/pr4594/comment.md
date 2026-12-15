<!-- pairrun -->
## pairrun · ❔ 1 inconclusive · ✅ 23 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | website-sessions | FCP | 100 ms | 106 ms | +2% (+2 ms) (−4% … +11%) | Inconclusive |

ℹ️ TTFB in "website-sessions" fell with run order on base only (τ −0.68), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>23 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (+2 ms) (−1% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (+1 ms) (−1% … +1%) | 10.0% |
| ✅ | home | TTFB | −1% (±0 ms) (−5% … +8%) | 10.1% |
| ✅ | home | Main-thread CPU | ±0% (−1 ms) (−1% … +1%) | 5.0% |
| ✅ | home | Server CPU | −1% (−5 ms) (−6% … +2%) | 15.1% |
| ✅ | home | Requests in all | 45–46 → 45–46, varies between runs | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | −1% (−6 ms) (−3% … +1%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | TTFB | +3% (±0 ms) (−2% … +7%) | 10.0% |
| ✅ | website-sessions | Main-thread CPU | −1% (−7 ms) (−1% … ±0%) | 5.0% |
| ✅ | website-sessions | Server CPU | +1% (+7 ms) (−3% … +9%) | 10.0% |
| ✅ | website-sessions | Requests in all | 127–129 → 127–128, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 36, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | +1% (+4 ms) (−1% … +2%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (−0.002 … +0.002) | 0.020 |
| ✅ | website-stats | FCP | +4% (+3 ms) (−9% … +18%) | 19.1% |
| ✅ | website-stats | TTFB | −1% (±0 ms) (−9% … +6%) | 11.5% |
| ✅ | website-stats | Main-thread CPU | ±0% (−2 ms) (−1% … +1%) | 5.0% |
| ✅ | website-stats | Server CPU | −1% (−4 ms) (−4% … +3%) | 10.0% |
| ✅ | website-stats | Requests in all | 112–113 → 112–113, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 67, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 7763 64-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `290b37370e74a664033e3246548693f5b310d2f8` at merge base `290b373`; PR: `ada3df128fb14714f2131ac16cb885a30798add6` at `ada3df1`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 243 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 11 min 18 s · raw samples: `result.json in the pairrun-results artifact`
</details>
