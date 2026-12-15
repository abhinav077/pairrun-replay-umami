<!-- pairrun -->
## pairrun · ❔ 2 inconclusive · ✅ 22 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | Server CPU | 267 ms | 306 ms | +12% (+32 ms) (+1% … +32%) | Inconclusive |
| ❔ | website-sessions | TTFB | 7 ms | 7 ms | +2% (±0 ms) (−1% … +13%) | Inconclusive |

ℹ️ TTFB in "website-sessions" fell with run order on base only (τ −0.52), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ TTFB in "website-stats" fell with run order on PR only (τ −0.59), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>22 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (+2 ms) (−1% … +2%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (−2 ms) (−1% … +1%) | 10.0% |
| ✅ | home | TTFB | ±0% (±0 ms) (−11% … +5%) | 14.1% |
| ✅ | home | Main-thread CPU | ±0% (−1 ms) (−1% … ±0%) | 5.0% |
| ✅ | home | Requests in all | 46–47 → 47, varies between runs | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | +1% (+3 ms) (−1% … +3%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | −8% (−7 ms) (−18% … +5%) | 17.3% |
| ✅ | website-sessions | Main-thread CPU | +1% (+8 ms) (±0% … +2%) | 5.0% |
| ✅ | website-sessions | Server CPU | +2% (+9 ms) (−1% … +4%) | 10.0% |
| ✅ | website-sessions | Requests in all | 130–131 → 130–131, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 36, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | −1% (−4 ms) (−3% … +1%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −2% (−1 ms) (−10% … +8%) | 14.8% |
| ✅ | website-stats | TTFB | −1% (±0 ms) (−6% … +1%) | 10.0% |
| ✅ | website-stats | Main-thread CPU | ±0% (−1 ms) (−5% … +4%) | 6.4% |
| ✅ | website-stats | Server CPU | −1% (−4 ms) (−13% … +3%) | 13.9% |
| ✅ | website-stats | Requests in all | 112–113 → 112–113, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 63, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, INTEL(R) XEON(R) PLATINUM 8573C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `349e0c7e82692d6752be57d8d1267eb9b74fc401` at merge base `349e0c7`; PR: `ae9d630e26c3ca730e7816ab5cff2d1f3e1454f9` at `ae9d630`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 430 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 11 min 3 s · raw samples: `result.json in the pairrun-results artifact`
</details>
