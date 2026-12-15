<!-- pairrun -->
## pairrun · ❔ 5 inconclusive · ✅ 19 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | website-sessions | TTFB | 7 ms | 7 ms | +2% (±0 ms) (−5% … +15%) | Inconclusive |
| ❔ | website-sessions | Server CPU | 453 ms | 458 ms | +2% (+10 ms) (−1% … +14%) | Inconclusive |
| ❔ | website-stats | FCP | 72 ms | 72 ms | +6% (+4 ms) (−5% … +15%) | Inconclusive |
| ❔ | website-stats | TTFB | 6 ms | 7 ms | +6% (±0 ms) (−1% … +14%) | Inconclusive |
| ❔ | website-stats | Server CPU | 513 ms | 576 ms | +8% (+40 ms) (+1% … +19%) | Inconclusive |

ℹ️ Environment drift: CLS in "website-sessions" fell with run order on both sides (τ −0.58 base, −0.58 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>19 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (−2 ms) (−2% … +2%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (±0 ms) (−2% … +1%) | 10.0% |
| ✅ | home | TTFB | +1% (±0 ms) (−9% … +11%) | 17.5% |
| ✅ | home | Main-thread CPU | −1% (−2 ms) (−2% … +1%) | 5.0% |
| ✅ | home | Server CPU | −4% (−10 ms) (−20% … ±0%) | 18.2% |
| ✅ | home | Requests in all | 46, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | +1% (+4 ms) (−2% … +3%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | +3% (+2 ms) (−6% … +11%) | 12.8% |
| ✅ | website-sessions | Main-thread CPU | ±0% (−2 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Requests in all | 135 → 134–135, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 39, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | +2% (+6 ms) (−1% … +5%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | Main-thread CPU | +2% (+16 ms) (−1% … +7%) | 7.7% |
| ✅ | website-stats | Requests in all | 110–111 → 111, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 64, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V74 80-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `3b2ecdccccf6a208dd6743bb928cec9128c3459c` at merge base `3b2ecdc`; PR: `83b9548f1de24e27b5e52a267bff16a454206815` at `83b9548`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 407 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 10 min 30 s · raw samples: `result.json in the pairrun-results artifact`
</details>
