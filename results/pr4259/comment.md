<!-- pairrun -->
## pairrun · ⚠️ 1 warning · ❔ 1 inconclusive · ✅ 22 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ⚠️ | home | Server CPU | 187 ms | 334 ms | +41% (+77 ms) (+33% … +81%) | Slower |
| ❔ | website-stats | FCP | 60 ms | 60 ms | +6% (+3 ms) (−3% … +16%) | Inconclusive |

ℹ️ TTFB in "home" fell with run order on PR only (τ −0.51), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>22 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | +2% (+14 ms) (+1% … +4%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | +2% (+8 ms) (±0% … +3%) | 10.0% |
| ✅ | home | TTFB | −9% (−1 ms) (−13% … −1%) | 10.1% |
| ✅ | home | Main-thread CPU | +2% (+5 ms) (+1% … +3%) | 5.0% |
| ✅ | home | Requests in all | 45, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 7, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | ±0% (±0 ms) (−2% … +2%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | +1% (±0 ms) (−7% … +9%) | 12.6% |
| ✅ | website-sessions | TTFB | +4% (±0 ms) (−4% … +9%) | 12.4% |
| ✅ | website-sessions | Main-thread CPU | ±0% (+1 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | +1% (+5 ms) (−5% … +5%) | 10.3% |
| ✅ | website-sessions | Requests in all | 143–144 → 144–145, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 28, unchanged (every run) | +5 queries or +20% in a step, in every run |
| 🟢 | website-stats | LCP | −6% (−20 ms) (−9% … −3%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | TTFB | −13% (−1 ms) (−22% … −4%) | 15.7% |
| ✅ | website-stats | Main-thread CPU | −1% (−8 ms) (−2% … ±0%) | 5.0% |
| 🟢 | website-stats | Server CPU | −28% (−177 ms) (−31% … −19%) | 13.0% |
| ✅ | website-stats | Requests in all | 108, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 55, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>Screenshots of the slower flows</summary>

In the results folder, next to result.json:

- home · open home: base `diagnostics/home-base-126.step-1.png`, PR `diagnostics/home-pr-127.step-1.png`
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `148d9f0b3fff7d5ea2d3a4fb317db69a1e5accd6` at merge base `148d9f0`; PR: `cba8dfcae17c886fd6039ed2233af6a6c2e227f3` at `cba8dfc`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 186 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 8 min 30 s · raw samples: `result.json in the pairrun-results artifact`
</details>
