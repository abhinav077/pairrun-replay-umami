<!-- pairrun -->
## pairrun · ❔ 5 inconclusive · ✅ 19 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | TTFB | 6 ms | 7 ms | +5% (±0 ms) (±0% … +14%) | Inconclusive |
| ❔ | website-sessions | FCP | 96 ms | 94 ms | +4% (+4 ms) (−8% … +19%) | Inconclusive |
| ❔ | website-sessions | Server CPU | 562 ms | 577 ms | +3% (+18 ms) (±0% … +14%) | Inconclusive |
| ❔ | website-stats | TTFB | 7 ms | 9 ms | +10% (+1 ms) (−2% … +20%) | Inconclusive |
| ❔ | website-stats | Server CPU | 623 ms | 710 ms | +7% (+41 ms) (+2% … +18%) | Inconclusive |

ℹ️ Environment drift: TTFB in "home" fell with run order on both sides (τ −0.59 base, −0.54 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>19 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | +1% (+6 ms) (±0% … +2%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | +1% (+6 ms) (±0% … +2%) | 10.0% |
| ✅ | home | Main-thread CPU | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | home | Server CPU | −7% (−27 ms) (−21% … +4%) | 20.1% |
| ✅ | home | Requests in all | 46, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | ±0% (−2 ms) (−2% … +1%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | TTFB | −4% (±0 ms) (−9% … +2%) | 10.0% |
| ✅ | website-sessions | Main-thread CPU | −1% (−5 ms) (−1% … ±0%) | 5.0% |
| ✅ | website-sessions | Requests in all | 133–134 → 134, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 35, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | +1% (+4 ms) (−1% … +3%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | ±0% (±0 ms) (−12% … +12%) | 17.3% |
| ✅ | website-stats | Main-thread CPU | ±0% (+2 ms) (−3% … +3%) | 5.1% |
| ✅ | website-stats | Requests in all | 110–111 → 110–111, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 62, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 7763 64-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `8625e505877b9cf74562219242feb7f42645e86c` at merge base `8625e50`; PR: `7b96de6319e183c8519086b7c68a433ca8ee154d` at `7b96de6`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 233 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 10 min 55 s · raw samples: `result.json in the pairrun-results artifact`
</details>
