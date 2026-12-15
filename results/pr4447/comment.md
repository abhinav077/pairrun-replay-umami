<!-- pairrun -->
## pairrun · ❔ 1 inconclusive · ✅ 23 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | website-stats | Server CPU | 385 ms | 395 ms | +1% (+5 ms) (−11% … +16%) | Inconclusive |

ℹ️ TTFB in "website-stats" fell with run order on base only (τ −0.62), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>23 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (−3 ms) (−2% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (±0 ms) (−1% … +1%) | 10.0% |
| ✅ | home | TTFB | +3% (±0 ms) (−3% … +8%) | 11.5% |
| ✅ | home | Main-thread CPU | ±0% (+1 ms) (−1% … +1%) | 5.0% |
| ✅ | home | Server CPU | −1% (−2 ms) (−23% … +12%) | 28.8% |
| ✅ | home | Requests in all | 47–48 → 47–48, varies between runs | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | ±0% (±0 ms) (−3% … +4%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | ±0% (±0 ms) (−8% … +9%) | 12.7% |
| ✅ | website-sessions | TTFB | −1% (±0 ms) (−9% … +7%) | 20.5% |
| ✅ | website-sessions | Main-thread CPU | −1% (−4 ms) (−2% … ±0%) | 5.0% |
| ✅ | website-sessions | Server CPU | −1% (−4 ms) (−6% … +5%) | 13.6% |
| ✅ | website-sessions | Requests in all | 135–136 → 136, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 40, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | ±0% (±0 ms) (−3% … +3%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −1% (−1 ms) (−8% … +8%) | 11.0% |
| ✅ | website-stats | TTFB | ±0% (±0 ms) (−7% … +5%) | 10.1% |
| ✅ | website-stats | Main-thread CPU | −1% (−4 ms) (−9% … +8%) | 11.9% |
| ✅ | website-stats | Requests in all | 114–115 → 114–115, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 62, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V45 96-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `edaf680d337edc2d5a920c1eb6e992cdf146e940` at merge base `edaf680`; PR: `8a034821733bc029ebf1f666da78efe09d7020ca` at `8a03482`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 571 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 9 min 16 s · raw samples: `result.json in the pairrun-results artifact`
</details>
