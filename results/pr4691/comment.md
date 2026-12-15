<!-- pairrun -->
## pairrun · ⚠️ 1 warning · ✅ 23 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ⚠️ | home | Server CPU | 227 ms | 398 ms | +36% (+81 ms) (+16% … +77%) | Slower |

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>23 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (+2 ms) (−1% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (−1 ms) (−1% … +1%) | 10.0% |
| ✅ | home | TTFB | −2% (±0 ms) (−14% … +6%) | 20.3% |
| ✅ | home | Main-thread CPU | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | home | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | +1% (+4 ms) (−2% … +4%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | −3% (−2 ms) (−13% … +7%) | 17.2% |
| ✅ | website-sessions | TTFB | +4% (±0 ms) (−10% … +15%) | 16.4% |
| ✅ | website-sessions | Main-thread CPU | ±0% (+2 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | +2% (+10 ms) (±0% … +8%) | 10.0% |
| ✅ | website-sessions | Requests in all | 137–138 → 137–138, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 39, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | +1% (+2 ms) (−3% … +4%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | ±0% (±0 ms) (−6% … +7%) | 10.8% |
| ✅ | website-stats | TTFB | −3% (±0 ms) (−10% … +4%) | 10.6% |
| ✅ | website-stats | Main-thread CPU | ±0% (+4 ms) (−1% … +2%) | 5.0% |
| ✅ | website-stats | Server CPU | −13% (−70 ms) (−17% … ±0%) | 16.9% |
| ✅ | website-stats | Requests in all | 112, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 64, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>Screenshots of the slower flows</summary>

In the results folder, next to result.json:

- home · open home: base `diagnostics/home-base-126.step-1.png`, PR `diagnostics/home-pr-127.step-1.png`
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `b5f44a770222f5dcb01a1cde7fa4e3a3b11b836d` at merge base `b5f44a7`; PR: `cf157aa583a3e2a14e337ecd567c7c95f883d8d8` at `cf157aa`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 166 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 8 min 47 s · raw samples: `result.json in the pairrun-results artifact`
</details>
