<!-- pairrun -->
## pairrun · ❔ 4 inconclusive · ✅ 20 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | Server CPU | 282 ms | 277 ms | +2% (+6 ms) (−3% … +26%) | Inconclusive |
| ❔ | website-sessions | FCP | 92 ms | 102 ms | +3% (+3 ms) (−5% … +17%) | Inconclusive |
| ❔ | website-sessions | TTFB | 8 ms | 8 ms | +6% (±0 ms) (±0% … +15%) | Inconclusive |
| ❔ | website-sessions | Server CPU | 639 ms | 682 ms | +1% (+7 ms) (−1% … +14%) | Inconclusive |

ℹ️ TTFB in "home" fell with run order on base only (τ −0.50), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ TTFB in "website-stats" fell with run order on base only (τ −0.50), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>20 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | +1% (+5 ms) (−1% … +2%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | +1% (+4 ms) (±0% … +1%) | 10.0% |
| ✅ | home | TTFB | −4% (±0 ms) (−10% … +4%) | 10.9% |
| ✅ | home | Main-thread CPU | ±0% (−2 ms) (−2% … +1%) | 5.0% |
| ✅ | home | Requests in all | 48, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | +1% (+4 ms) (−1% … +3%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | Main-thread CPU | ±0% (+1 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Requests in all | 149–151 → 150–151, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 40, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | ±0% (±0 ms) (−2% … +2%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … +0.001) | 0.020 |
| ✅ | website-stats | FCP | +1% (±0 ms) (−9% … +14%) | 16.6% |
| ✅ | website-stats | TTFB | −1% (±0 ms) (−8% … +8%) | 14.3% |
| ✅ | website-stats | Main-thread CPU | +2% (+18 ms) (±0% … +2%) | 5.0% |
| ✅ | website-stats | Server CPU | −1% (−5 ms) (−10% … +5%) | 11.5% |
| ✅ | website-stats | Requests in all | 111, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 62, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 7763 64-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `ccffdacac823b96f5076143ed6a8b0670c0e05e6` at merge base `ccffdac`; PR: `5f01ce00054a11ded7b5cf5779f4f42c9577dbfa` at `5f01ce0`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 243 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 10 min 25 s · raw samples: `result.json in the pairrun-results artifact`
</details>
