<!-- pairrun -->
## pairrun · ❔ 2 inconclusive · ✅ 22 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | website-sessions | TTFB | 6 ms | 6 ms | +4% (±0 ms) (−4% … +17%) | Inconclusive |
| ❔ | website-stats | Server CPU | 467 ms | 498 ms | +2% (+10 ms) (−8% … +18%) | Inconclusive |

ℹ️ TTFB in "home" fell with run order on base only (τ −0.51), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ TTFB in "website-sessions" fell with run order on base only (τ −0.53), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ TTFB in "website-stats" fell with run order on PR only (τ −0.57), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>22 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (±0 ms) (−1% … +1%) | 10.0% |
| ✅ | home | TTFB | −1% (±0 ms) (−7% … +11%) | 13.0% |
| ✅ | home | Main-thread CPU | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | home | Server CPU | −1% (−2 ms) (−6% … +3%) | 19.0% |
| ✅ | home | Requests in all | 46–47 → 46–47, varies between runs | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | ±0% (±0 ms) (−9% … +11%) | 15.1% |
| ✅ | website-sessions | Main-thread CPU | ±0% (−1 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | +1% (+2 ms) (−7% … +3%) | 12.9% |
| ✅ | website-sessions | Requests in all | 130–131 → 130–131, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 36, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | ±0% (+1 ms) (−2% … +3%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −3% (−2 ms) (−14% … +6%) | 16.6% |
| ✅ | website-stats | TTFB | −1% (±0 ms) (−9% … +6%) | 16.5% |
| ✅ | website-stats | Main-thread CPU | −1% (−9 ms) (−8% … +3%) | 8.3% |
| ✅ | website-stats | Requests in all | 112–113 → 112–113, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 63, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `02bf6aff70202d394647937a439d9311db031964` at merge base `02bf6af`; PR: `17de6eea49ace791fcaded1e4e504631c20f53f5` at `17de6ee`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 162 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 8 min 48 s · raw samples: `result.json in the pairrun-results artifact`
</details>
