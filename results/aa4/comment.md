<!-- pairrun -->
## pairrun · ❔ 2 inconclusive · ✅ 22 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | Server CPU | 214 ms | 235 ms | +29% (+63 ms) (±0% … +36%) | Inconclusive |
| ❔ | website-sessions | TTFB | 6 ms | 7 ms | +7% (±0 ms) (−1% … +14%) | Inconclusive |

ℹ️ CLS in "website-sessions" fell with run order on base only (τ −0.61), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>22 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (+3 ms) (±0% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (+2 ms) (±0% … +1%) | 10.0% |
| 🟢 | home | TTFB | −16% (−1 ms) (−25% … −8%) | 14.5% |
| ✅ | home | Main-thread CPU | +1% (+2 ms) (±0% … +2%) | 5.0% |
| ✅ | home | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | +1% (+4 ms) (−1% … +4%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | +3% (+2 ms) (−6% … +11%) | 14.2% |
| ✅ | website-sessions | Main-thread CPU | ±0% (+2 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | ±0% (−1 ms) (−12% … +4%) | 12.6% |
| ✅ | website-sessions | Requests in all | 136, unchanged (every run) | any change in every run |
| ✅ | website-sessions | Queries in all | 39, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | −7% (−24 ms) (−10% … −2%) | 6.7% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −3% (−2 ms) (−13% … +7%) | 18.0% |
| ✅ | website-stats | TTFB | −3% (±0 ms) (−19% … +5%) | 21.3% |
| ✅ | website-stats | Main-thread CPU | −1% (−9 ms) (−2% … ±0%) | 5.0% |
| ✅ | website-stats | Server CPU | −16% (−100 ms) (−27% … −1%) | 18.9% |
| ✅ | website-stats | Requests in all | 112 → 111–112, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 64, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `60bcbdb3f1f9261e156e0c5ad57d2b6548ace0d6` at merge base `60bcbdb`; PR: `60bcbdb3f1f9261e156e0c5ad57d2b6548ace0d6` at `60bcbdb`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 162 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 8 min 22 s · raw samples: `result.json in the pairrun-results artifact`
</details>
