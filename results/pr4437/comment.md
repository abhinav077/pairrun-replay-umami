<!-- pairrun -->
## pairrun · ✅ 24 passed

ℹ️ TTFB in "home" fell with run order on base only (τ −0.52), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>24 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (±0 ms) (−1% … +2%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (±0 ms) (−1% … +1%) | 10.0% |
| ✅ | home | TTFB | −1% (±0 ms) (−8% … +4%) | 10.7% |
| ✅ | home | Main-thread CPU | ±0% (−1 ms) (−1% … +1%) | 5.0% |
| ✅ | home | Server CPU | −1% (−2 ms) (−3% … +2%) | 14.5% |
| ✅ | home | Requests in all | 47–48 → 47–48, varies between runs | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | ±0% (±0 ms) (−2% … +3%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | +1% (+1 ms) (−11% … +13%) | 17.1% |
| ✅ | website-sessions | TTFB | −2% (±0 ms) (−6% … +2%) | 10.0% |
| ✅ | website-sessions | Main-thread CPU | ±0% (+2 ms) (±0% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | +2% (+6 ms) (±0% … +5%) | 10.0% |
| ✅ | website-sessions | Requests in all | 135–136 → 135–139, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 40, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | +1% (+4 ms) (−1% … +3%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | ±0% (±0 ms) (−11% … +12%) | 16.6% |
| ✅ | website-stats | TTFB | +1% (±0 ms) (−8% … +14%) | 17.2% |
| ✅ | website-stats | Main-thread CPU | +3% (+31 ms) (−2% … +10%) | 10.3% |
| ✅ | website-stats | Server CPU | −1% (−7 ms) (−3% … ±0%) | 10.0% |
| ✅ | website-stats | Requests in all | 114–115 → 114–115, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 62, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `845e80b2557db665b63aaa4056d9b08800ddd7fd` at merge base `845e80b`; PR: `91f6a9fc66848ca622c326b6fb739ba3ecaa6f3d` at `91f6a9f`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 188 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 8 min 37 s · raw samples: `result.json in the pairrun-results artifact`
</details>
