<!-- pairrun -->
## pairrun · ✅ 24 passed

ℹ️ TTFB in "home" fell with run order on base only (τ −0.52), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ TTFB in "website-sessions" fell with run order on PR only (τ −0.50), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>24 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −1% (−4 ms) (−2% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | −1% (−4 ms) (−2% … ±0%) | 10.0% |
| ✅ | home | TTFB | −2% (±0 ms) (−12% … +4%) | 11.4% |
| ✅ | home | Main-thread CPU | ±0% (+2 ms) (−1% … +1%) | 5.0% |
| ✅ | home | Server CPU | −2% (−9 ms) (−21% … +6%) | 26.4% |
| ✅ | home | Requests in all | 46, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | −1% (−6 ms) (−3% … +1%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | −6% (−6 ms) (−13% … +4%) | 14.5% |
| ✅ | website-sessions | TTFB | −9% (−1 ms) (−17% … ±0%) | 14.6% |
| ✅ | website-sessions | Main-thread CPU | +1% (+6 ms) (−1% … +3%) | 5.0% |
| ✅ | website-sessions | Server CPU | ±0% (+2 ms) (−5% … +9%) | 11.7% |
| ✅ | website-sessions | Requests in all | 134–135 → 135, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 35, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | ±0% (−1 ms) (−3% … +4%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | ±0% (±0 ms) (−8% … +10%) | 15.7% |
| ✅ | website-stats | TTFB | ±0% (±0 ms) (−3% … +9%) | 17.3% |
| ✅ | website-stats | Main-thread CPU | −1% (−12 ms) (−2% … +1%) | 5.0% |
| ✅ | website-stats | Server CPU | −1% (−7 ms) (−11% … +6%) | 13.1% |
| ✅ | website-stats | Requests in all | 111 → 110–111, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 62, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 7763 64-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `9dc614b9302bdd64753c2f1a45eab96943ba22d9` at merge base `9dc614b`; PR: `0e27060ce51def2f052ce8f8b37d9d81a752536d` at `0e27060`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 233 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 10 min 57 s · raw samples: `result.json in the pairrun-results artifact`
</details>
