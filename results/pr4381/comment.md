<!-- pairrun -->
## pairrun · ❔ 4 inconclusive · ✅ 20 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | TTFB | 7 ms | 7 ms | +4% (±0 ms) (−4% … +12%) | Inconclusive |
| ❔ | website-sessions | Server CPU | 596 ms | 628 ms | ±0% (−3 ms) (−3% … +13%) | Inconclusive |
| ❔ | website-stats | LCP | 380 ms | 384 ms | +3% (+10 ms) (±0% … +5%) | Inconclusive |
| ❔ | website-stats | Server CPU | 590 ms | 591 ms | +6% (+34 ms) (−1% … +16%) | Inconclusive |

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>20 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (+2 ms) (−1% … +1%) | 10.0% |
| ✅ | home | Main-thread CPU | ±0% (+1 ms) (−1% … +1%) | 5.0% |
| ✅ | home | Server CPU | −19% (−65 ms) (−25% … +2%) | 27.9% |
| ✅ | home | Requests in all | 46, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 10, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | ±0% (±0 ms) (−2% … +3%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | ±0% (±0 ms) (−9% … +8%) | 14.6% |
| ✅ | website-sessions | TTFB | −7% (−1 ms) (−14% … +1%) | 13.1% |
| ✅ | website-sessions | Main-thread CPU | ±0% (+1 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Requests in all | 145–146 → 145–146, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 31, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | +4% (+4 ms) (−10% … +20%) | 21.4% |
| ✅ | website-stats | TTFB | −1% (±0 ms) (−9% … +10%) | 13.8% |
| ✅ | website-stats | Main-thread CPU | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | website-stats | Requests in all | 109, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 58, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 7763 64-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `108b9fc28b84d6b513f07ee9e52a3d026f9aeb24` at merge base `108b9fc`; PR: `86fe546263829539a991a260e22d1ae76a6d8772` at `86fe546`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 236 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 10 min 1 s · raw samples: `result.json in the pairrun-results artifact`
</details>
