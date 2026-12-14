<!-- pairrun -->
## pairrun · ⚠️ 1 warning · ❔ 1 inconclusive · ✅ 22 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ⚠️ | home | Server CPU | 207 ms | 354 ms | +76% (+156 ms) (+33% … +84%) | Slower |
| ❔ | website-sessions | TTFB | 7 ms | 7 ms | +8% (+1 ms) (±0% … +15%) | Inconclusive |

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>22 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | +2% (+10 ms) (±0% … +3%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | +1% (+6 ms) (±0% … +3%) | 10.0% |
| ✅ | home | TTFB | −8% (±0 ms) (−14% … −1%) | 11.0% |
| ✅ | home | Main-thread CPU | +2% (+5 ms) (±0% … +5%) | 6.0% |
| ✅ | home | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | −1% (−2 ms) (−3% … +2%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | +1% (+1 ms) (−10% … +12%) | 16.8% |
| ✅ | website-sessions | Main-thread CPU | ±0% (+2 ms) (−1% … +2%) | 5.0% |
| ✅ | website-sessions | Server CPU | +3% (+15 ms) (−8% … +7%) | 11.7% |
| ✅ | website-sessions | Requests in all | 136–138 → 137–138, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 39, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | −3% (−11 ms) (−7% … +1%) | 6.2% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −3% (−2 ms) (−16% … +8%) | 19.4% |
| ✅ | website-stats | TTFB | ±0% (±0 ms) (−5% … +7%) | 11.8% |
| ✅ | website-stats | Main-thread CPU | ±0% (−3 ms) (−2% … +1%) | 5.0% |
| 🟢 | website-stats | Server CPU | −16% (−102 ms) (−26% … −11%) | 11.6% |
| ✅ | website-stats | Requests in all | 112 → 111–112, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 64, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>Screenshots of the slower flows</summary>

In the results folder, next to result.json:

- home · open home: base `diagnostics/home-base-126.step-1.png`, PR `diagnostics/home-pr-127.step-1.png`
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V45 96-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `60bcbdb3f1f9261e156e0c5ad57d2b6548ace0d6` at merge base `60bcbdb`; PR: `60bcbdb3f1f9261e156e0c5ad57d2b6548ace0d6` at `60bcbdb`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 402 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 9 min 41 s · raw samples: `result.json in the pairrun-results artifact`
</details>
