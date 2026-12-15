<!-- pairrun -->
## pairrun · ❔ 2 inconclusive · ✅ 22 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | TTFB | 7 ms | 7 ms | +5% (±0 ms) (−4% … +17%) | Inconclusive |
| ❔ | website-stats | FCP | 84 ms | 98 ms | +4% (+3 ms) (−6% … +16%) | Inconclusive |

ℹ️ CLS in "website-sessions" fell with run order on base only (τ −0.72), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ TTFB in "website-sessions" fell with run order on base only (τ −0.56), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>22 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (+1 ms) (−1% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | +1% (+4 ms) (±0% … +1%) | 10.0% |
| ✅ | home | Main-thread CPU | ±0% (+2 ms) (±0% … +1%) | 5.0% |
| ✅ | home | Server CPU | −1% (−3 ms) (−21% … +5%) | 25.4% |
| ✅ | home | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | −1% (−6 ms) (−4% … +1%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | −4% (−4 ms) (−12% … +7%) | 15.3% |
| ✅ | website-sessions | TTFB | −1% (±0 ms) (−7% … +5%) | 10.0% |
| ✅ | website-sessions | Main-thread CPU | ±0% (−3 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | +1% (+8 ms) (−5% … +13%) | 14.4% |
| ✅ | website-sessions | Requests in all | 136, unchanged (every run) | any change in every run |
| ✅ | website-sessions | Queries in all | 39, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | ±0% (−2 ms) (−3% … +2%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | TTFB | −1% (±0 ms) (−10% … +6%) | 14.1% |
| ✅ | website-stats | Main-thread CPU | ±0% (+3 ms) (−1% … +2%) | 5.8% |
| ✅ | website-stats | Server CPU | +1% (+8 ms) (−5% … +14%) | 15.0% |
| ✅ | website-stats | Requests in all | 112, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 64, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 7763 64-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `634893afa2b89e64e1c682aaf8765ffb206bdd6b` at merge base `634893a`; PR: `1103be4eae96c28cc59ab13a554531c4b342aa0c` at `1103be4`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 231 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 10 min 35 s · raw samples: `result.json in the pairrun-results artifact`
</details>
