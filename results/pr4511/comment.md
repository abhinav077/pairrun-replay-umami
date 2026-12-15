<!-- pairrun -->
## pairrun · ❔ 3 inconclusive · ✅ 21 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | Server CPU | 272 ms | 270 ms | ±0% (±0 ms) (−3% … +31%) | Inconclusive |
| ❔ | website-sessions | FCP | 80 ms | 86 ms | +8% (+6 ms) (−5% … +27%) | Inconclusive |
| ❔ | website-stats | FCP | 80 ms | 80 ms | +3% (+3 ms) (−5% … +18%) | Inconclusive |

ℹ️ Environment drift: TTFB in "home" fell with run order on both sides (τ −0.49 base, −0.59 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ TTFB in "website-sessions" fell with run order on base only (τ −0.58), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>21 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (−2 ms) (−1% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (+2 ms) (±0% … +1%) | 10.0% |
| ✅ | home | TTFB | ±0% (±0 ms) (−8% … +8%) | 10.0% |
| ✅ | home | Main-thread CPU | +1% (+3 ms) (±0% … +2%) | 5.0% |
| ✅ | home | Requests in all | 46–47 → 46–47, varies between runs | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | ±0% (+2 ms) (−1% … +2%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | TTFB | +1% (±0 ms) (−8% … +8%) | 12.9% |
| ✅ | website-sessions | Main-thread CPU | ±0% (+4 ms) (±0% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | +1% (+5 ms) (±0% … +7%) | 10.0% |
| ✅ | website-sessions | Requests in all | 133–135 → 133–136, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 36, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | −2% (−7 ms) (−6% … +1%) | 5.5% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | TTFB | −8% (−1 ms) (−15% … −2%) | 16.0% |
| ✅ | website-stats | Main-thread CPU | ±0% (+5 ms) (−1% … +2%) | 5.0% |
| ✅ | website-stats | Server CPU | −2% (−14 ms) (−15% … +2%) | 12.4% |
| ✅ | website-stats | Requests in all | 114–115 → 114–115, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 63, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, INTEL(R) XEON(R) PLATINUM 8573C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `40c2ddc7d1a5871f48a5e69308c5e22046866712` at merge base `40c2ddc`; PR: `ee5327f6e0fce6da00a82ab20342c5dd819be6b7` at `ee5327f`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 531 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 11 min 14 s · raw samples: `result.json in the pairrun-results artifact`
</details>
