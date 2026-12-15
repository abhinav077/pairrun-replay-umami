<!-- pairrun -->
## pairrun · ❔ 1 inconclusive · ✅ 23 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | website-sessions | Server CPU | 425 ms | 503 ms | +9% (+39 ms) (−3% … +20%) | Inconclusive |

ℹ️ TTFB in "home" fell with run order on base only (τ −0.49), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ TTFB in "website-sessions" fell with run order on base only (τ −0.56), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ TTFB in "website-stats" fell with run order on base only (τ −0.52), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>23 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −1% (−9 ms) (−3% … ±0%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | −1% (−8 ms) (−3% … ±0%) | 10.0% |
| ✅ | home | TTFB | −5% (±0 ms) (−10% … +6%) | 15.0% |
| ✅ | home | Main-thread CPU | −2% (−6 ms) (−4% … ±0%) | 5.0% |
| ✅ | home | Server CPU | −15% (−50 ms) (−28% … −3%) | 24.9% |
| ✅ | home | Requests in all | 46, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | +1% (+4 ms) (−2% … +4%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | +4% (+3 ms) (−6% … +16%) | 16.2% |
| ✅ | website-sessions | TTFB | ±0% (±0 ms) (−6% … +9%) | 10.4% |
| ✅ | website-sessions | Main-thread CPU | ±0% (−1 ms) (−2% … +1%) | 5.0% |
| ✅ | website-sessions | Requests in all | 134–135 → 135, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 39, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | −2% (−8 ms) (−4% … −1%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | +4% (+2 ms) (−6% … +14%) | 19.7% |
| ✅ | website-stats | TTFB | ±0% (±0 ms) (−6% … +8%) | 11.3% |
| ✅ | website-stats | Main-thread CPU | ±0% (+5 ms) (−4% … +4%) | 5.9% |
| ✅ | website-stats | Server CPU | −1% (−6 ms) (−5% … +8%) | 10.0% |
| ✅ | website-stats | Requests in all | 110–111 → 110–111, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 64, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V45 96-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `d0ce8496b9b3c3ff5286de02b90e354d7f4c3157` at merge base `d0ce849`; PR: `5e0ecd5acfe996e74064e96538a4b9f543fa3011` at `5e0ecd5`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 401 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 9 min 34 s · raw samples: `result.json in the pairrun-results artifact`
</details>
