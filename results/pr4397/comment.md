<!-- pairrun -->
## pairrun · ⚠️ 1 warning · ✅ 23 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ⚠️ | website-stats | Server CPU | 410 ms | 500 ms | +11% (+44 ms) (+3% … +18%) | Slower |

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>23 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | +1% (+4 ms) (−1% … +2%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (+2 ms) (±0% … +1%) | 10.0% |
| ✅ | home | TTFB | +2% (±0 ms) (−4% … +9%) | 10.1% |
| ✅ | home | Main-thread CPU | ±0% (−1 ms) (−2% … ±0%) | 5.0% |
| ✅ | home | Server CPU | −1% (−3 ms) (−24% … +7%) | 30.8% |
| ✅ | home | Requests in all | 48, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | −1% (−2 ms) (−4% … +2%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | −1% (−1 ms) (−10% … +7%) | 13.5% |
| ✅ | website-sessions | TTFB | ±0% (±0 ms) (−3% … +6%) | 10.5% |
| ✅ | website-sessions | Main-thread CPU | ±0% (+1 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | −1% (−4 ms) (−10% … +4%) | 11.2% |
| ✅ | website-sessions | Requests in all | 149–151 → 149–150, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 40, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | +1% (+2 ms) (−3% … +4%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | ±0% (±0 ms) (−12% … +8%) | 14.6% |
| ✅ | website-stats | TTFB | +2% (±0 ms) (−4% … +6%) | 10.0% |
| ✅ | website-stats | Main-thread CPU | ±0% (+1 ms) (−1% … +1%) | 5.0% |
| ✅ | website-stats | Requests in all | 111, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 62, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>Screenshots of the slower flows</summary>

In the results folder, next to result.json:

- website-stats · open websites: base `diagnostics/website-stats-base-134.step-1.png`, PR `diagnostics/website-stats-pr-135.step-1.png`
- website-stats · open Demo SaaS stats: base `diagnostics/website-stats-base-134.step-2.png`, PR `diagnostics/website-stats-pr-135.step-2.png`
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V45 96-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `f40c8dc50d339bfb1134bdf4f7b43614a5096eff` at merge base `f40c8dc`; PR: `c0219b87e174523925e18876c343eca9b7dfd863` at `c0219b8`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 551 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 9 min 19 s · raw samples: `result.json in the pairrun-results artifact`
</details>
