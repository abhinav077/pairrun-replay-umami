<!-- pairrun -->
## pairrun · ⚠️ 1 warning · ❔ 1 inconclusive · ✅ 22 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ⚠️ | home | Server CPU | 235 ms | 398 ms | +35% (+82 ms) (+28% … +66%) | Slower |
| ❔ | website-sessions | TTFB | 7 ms | 8 ms | +7% (±0 ms) (+1% … +14%) | Inconclusive |

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>22 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | +1% (+6 ms) (−1% … +2%) | 7.4% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (+2 ms) (−1% … +2%) | 10.0% |
| ✅ | home | TTFB | −4% (±0 ms) (−10% … +4%) | 13.3% |
| ✅ | home | Main-thread CPU | +1% (+3 ms) (±0% … +1%) | 5.0% |
| ✅ | home | Requests in all | 45, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 7, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | ±0% (−2 ms) (−2% … +2%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | −4% (−4 ms) (−15% … +6%) | 15.7% |
| ✅ | website-sessions | Main-thread CPU | ±0% (+3 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | +4% (+21 ms) (−3% … +7%) | 10.0% |
| ✅ | website-sessions | Requests in all | 143–145 → 144, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 28, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | −2% (−8 ms) (−4% … ±0%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −2% (−2 ms) (−9% … +5%) | 11.1% |
| ✅ | website-stats | TTFB | −1% (±0 ms) (−4% … +4%) | 10.0% |
| ✅ | website-stats | Main-thread CPU | −1% (−10 ms) (−2% … ±0%) | 5.0% |
| 🟢 | website-stats | Server CPU | −18% (−133 ms) (−24% … −10%) | 14.1% |
| ✅ | website-stats | Requests in all | 108, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 55, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>Screenshots of the slower flows</summary>

In the results folder, next to result.json:

- home · open home: base `diagnostics/home-base-126.step-1.png`, PR `diagnostics/home-pr-127.step-1.png`
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 7763 64-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `6935679e099e92c4f5b007263cc7c21e8c3c8475` at merge base `6935679`; PR: `5162727c84b180f4390f5d80253fd7862a5462fc` at `5162727`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 235 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 9 min 54 s · raw samples: `result.json in the pairrun-results artifact`
</details>
