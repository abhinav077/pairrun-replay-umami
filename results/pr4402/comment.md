<!-- pairrun -->
## pairrun · ❔ 3 inconclusive · ✅ 21 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | Server CPU | 213 ms | 228 ms | +2% (+3 ms) (−20% … +31%) | Inconclusive |
| ❔ | website-sessions | FCP | 64 ms | 72 ms | +9% (+6 ms) (−1% … +19%) | Inconclusive |
| ❔ | website-stats | Server CPU | 467 ms | 480 ms | +1% (+6 ms) (−1% … +19%) | Inconclusive |

ℹ️ FCP in "home" fell with run order on base only (τ −0.54), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ TTFB in "home" fell with run order on base only (τ −0.53), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ TTFB in "website-sessions" fell with run order on PR only (τ −0.55), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>21 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (−2 ms) (−2% … +2%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | +1% (+6 ms) (−1% … +2%) | 10.0% |
| ✅ | home | TTFB | +5% (±0 ms) (−6% … +11%) | 13.0% |
| ✅ | home | Main-thread CPU | ±0% (+1 ms) (−1% … +2%) | 5.0% |
| ✅ | home | Requests in all | 48, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | −5% (−15 ms) (−7% … −1%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | TTFB | −4% (±0 ms) (−14% … +5%) | 13.3% |
| ✅ | website-sessions | Main-thread CPU | ±0% (−1 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | −3% (−17 ms) (−14% … +2%) | 13.4% |
| ✅ | website-sessions | Requests in all | 150–151 → 149–151, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 40, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | ±0% (±0 ms) (−3% … +4%) | 5.5% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −1% (±0 ms) (−12% … +13%) | 19.5% |
| ✅ | website-stats | TTFB | ±0% (±0 ms) (−9% … +11%) | 14.7% |
| ✅ | website-stats | Main-thread CPU | −1% (−5 ms) (−2% … ±0%) | 5.0% |
| ✅ | website-stats | Requests in all | 111, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 62, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `c02d1480773786018dbd4d86fdbad8eed33929c4` at merge base `c02d148`; PR: `0eed68ce7855a2b608a591ee4c77502acb88d4fd` at `0eed68c`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 185 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 8 min 45 s · raw samples: `result.json in the pairrun-results artifact`
</details>
