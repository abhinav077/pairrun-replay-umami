<!-- pairrun -->
## pairrun · ❔ 1 inconclusive · ✅ 23 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | website-stats | Server CPU | 628 ms | 758 ms | +11% (+68 ms) (−3% … +28%) | Inconclusive |

ℹ️ TTFB in "home" fell with run order on PR only (τ −0.59), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ LCP in "website-stats" fell with run order on PR only (τ −0.55), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>23 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −1% (−8 ms) (−2% … ±0%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (−2 ms) (−1% … ±0%) | 10.0% |
| ✅ | home | TTFB | +2% (±0 ms) (−8% … +14%) | 17.5% |
| ✅ | home | Main-thread CPU | −1% (−5 ms) (−2% … ±0%) | 5.0% |
| ✅ | home | Server CPU | −19% (−46 ms) (−24% … ±0%) | 21.2% |
| ✅ | home | Requests in all | 45, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 7, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | ±0% (+2 ms) (−2% … +2%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | −8% (−7 ms) (−15% … +2%) | 17.1% |
| ✅ | website-sessions | TTFB | −1% (±0 ms) (−9% … +10%) | 13.7% |
| ✅ | website-sessions | Main-thread CPU | ±0% (−2 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | −1% (−7 ms) (−13% … +11%) | 16.3% |
| ✅ | website-sessions | Requests in all | 144–145 → 144–145, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 28, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | +1% (+6 ms) (−2% … +4%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −3% (−3 ms) (−14% … +7%) | 16.3% |
| ✅ | website-stats | TTFB | +1% (±0 ms) (−7% … +10%) | 14.9% |
| ✅ | website-stats | Main-thread CPU | −1% (−14 ms) (−3% … ±0%) | 5.0% |
| ✅ | website-stats | Requests in all | 108, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 55, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 7763 64-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `f74b72605d36e6d010635b284b40a4f1275ff937` at merge base `f74b726`; PR: `9264d557733278912c87f999cedd072292a04bb7` at `9264d55`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 236 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 10 min 5 s · raw samples: `result.json in the pairrun-results artifact`
</details>
