<!-- pairrun -->
## pairrun · ❔ 2 inconclusive · ✅ 22 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | website-sessions | Server CPU | 595 ms | 621 ms | +10% (+60 ms) (−2% … +18%) | Inconclusive |
| ❔ | website-stats | Server CPU | 636 ms | 688 ms | +6% (+36 ms) (−1% … +15%) | Inconclusive |

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>22 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (+2 ms) (−1% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (±0 ms) (−1% … +1%) | 10.0% |
| ✅ | home | TTFB | +6% (±0 ms) (−3% … +12%) | 16.5% |
| ✅ | home | Main-thread CPU | ±0% (−2 ms) (−2% … +1%) | 5.0% |
| 🟢 | home | Server CPU | −23% (−104 ms) (−31% … −4%) | 20.4% |
| ✅ | home | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | +1% (+4 ms) (−1% … +3%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | −2% (−2 ms) (−9% … +7%) | 13.8% |
| ✅ | website-sessions | TTFB | −8% (−1 ms) (−19% … +3%) | 17.8% |
| ✅ | website-sessions | Main-thread CPU | −1% (−6 ms) (−2% … ±0%) | 5.0% |
| ✅ | website-sessions | Requests in all | 137–138 → 137–138, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 39, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | ±0% (±0 ms) (−2% … +4%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −2% (−2 ms) (−10% … +7%) | 12.7% |
| ✅ | website-stats | TTFB | +2% (±0 ms) (−6% … +9%) | 12.2% |
| ✅ | website-stats | Main-thread CPU | ±0% (−6 ms) (−2% … +1%) | 5.5% |
| ✅ | website-stats | Requests in all | 112 → 111–112, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 64, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 7763 64-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `75d6fef9dcea7a74c947d0ea47c5f7e6c223b885` at merge base `75d6fef`; PR: `a166f85640d20a025e374fda6acf92972833dfaa` at `a166f85`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 232 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 10 min 48 s · raw samples: `result.json in the pairrun-results artifact`
</details>
