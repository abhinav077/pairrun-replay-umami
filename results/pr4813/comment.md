<!-- pairrun -->
## pairrun · ⚠️ 1 warning · ❔ 3 inconclusive · ✅ 20 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ⚠️ | website-stats | Server CPU | 577 ms | 720 ms | +18% (+103 ms) (+7% … +32%) | Slower |
| ❔ | home | TTFB | 7 ms | 8 ms | +9% (+1 ms) (−1% … +22%) | Inconclusive |
| ❔ | website-stats | LCP | 394 ms | 406 ms | +2% (+8 ms) (−1% … +6%) | Inconclusive |
| ❔ | website-stats | FCP | 72 ms | 78 ms | +8% (+6 ms) (+3% … +15%) | Inconclusive |

ℹ️ TTFB in "website-sessions" fell with run order on PR only (τ −0.51), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>20 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −1% (−8 ms) (−3% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | −1% (−6 ms) (−3% … +1%) | 10.0% |
| ✅ | home | Main-thread CPU | ±0% (−1 ms) (−1% … +1%) | 5.0% |
| 🟢 | home | Server CPU | −24% (−59 ms) (−28% … −2%) | 24.9% |
| ✅ | home | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | ±0% (−1 ms) (−2% … +2%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | +3% (+2 ms) (±0% … +8%) | 10.0% |
| ✅ | website-sessions | TTFB | −10% (−1 ms) (−16% … −2%) | 11.6% |
| ✅ | website-sessions | Main-thread CPU | ±0% (−1 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | −6% (−30 ms) (−9% … −2%) | 10.0% |
| ✅ | website-sessions | Requests in all | 137, unchanged (every run) | any change in every run |
| ✅ | website-sessions | Queries in all | 39, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | TTFB | −1% (±0 ms) (−10% … +5%) | 13.6% |
| ✅ | website-stats | Main-thread CPU | +1% (+9 ms) (−1% … +2%) | 5.0% |
| ✅ | website-stats | Requests in all | 112, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 64, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>Screenshots of the slower flows</summary>

In the results folder, next to result.json:

- website-stats · open websites: base `diagnostics/website-stats-base-134.step-1.png`, PR `diagnostics/website-stats-pr-135.step-1.png`
- website-stats · open Demo SaaS stats: base `diagnostics/website-stats-base-134.step-2.png`, PR `diagnostics/website-stats-pr-135.step-2.png`
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V74 80-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `9caba951d2423017c3a5a9d64f12f30343add048` at merge base `9caba95`; PR: `5bcdb08ffc86c0b162f81b3581e015763fb47fe9` at `5bcdb08`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 455 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 11 min 6 s · raw samples: `result.json in the pairrun-results artifact`
</details>
