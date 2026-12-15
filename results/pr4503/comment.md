<!-- pairrun -->
## pairrun · ❔ 2 inconclusive · ✅ 22 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | website-sessions | Server CPU | 532 ms | 522 ms | +1% (+5 ms) (−4% … +13%) | Inconclusive |
| ❔ | website-stats | Server CPU | 619 ms | 652 ms | +6% (+35 ms) (±0% … +19%) | Inconclusive |

ℹ️ TTFB in "home" fell with run order on base only (τ −0.58), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ LCP in "website-sessions" fell with run order on PR only (τ −0.69), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ TTFB in "website-stats" fell with run order on PR only (τ −0.54), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>22 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −1% (−4 ms) (−2% … ±0%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (−2 ms) (−2% … ±0%) | 10.0% |
| ✅ | home | TTFB | +1% (±0 ms) (−7% … +7%) | 14.3% |
| ✅ | home | Main-thread CPU | −1% (−2 ms) (−1% … +1%) | 5.0% |
| ✅ | home | Server CPU | −3% (−8 ms) (−20% … +1%) | 13.6% |
| ✅ | home | Requests in all | 46–47 → 47, varies between runs | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | +2% (+8 ms) (±0% … +3%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | +1% (+1 ms) (−14% … +16%) | 23.5% |
| ✅ | website-sessions | TTFB | ±0% (±0 ms) (−7% … +9%) | 13.0% |
| ✅ | website-sessions | Main-thread CPU | ±0% (−2 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Requests in all | 130–131 → 130–131, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 36, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | ±0% (−2 ms) (−3% … +1%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −3% (−2 ms) (−12% … +10%) | 17.6% |
| ✅ | website-stats | TTFB | ±0% (±0 ms) (−5% … +4%) | 20.6% |
| ✅ | website-stats | Main-thread CPU | +1% (+17 ms) (−2% … +6%) | 6.8% |
| ✅ | website-stats | Requests in all | 112–113 → 112–113, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 63, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 7763 64-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `0b49c8093cfa6f9487f388e819de0b5288761cd4` at merge base `0b49c80`; PR: `2eb7ef75187ec0af881dc38f12ccc10da2fb8e6a` at `2eb7ef7`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 230 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 11 min 5 s · raw samples: `result.json in the pairrun-results artifact`
</details>
