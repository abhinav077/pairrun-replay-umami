<!-- pairrun -->
## pairrun · ⚠️ 1 warning · ❔ 3 inconclusive · ✅ 20 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ⚠️ | website-stats | Server CPU | 666 ms | 835 ms | +23% (+156 ms) (+14% … +31%) | Slower |
| ❔ | home | TTFB | 6 ms | 8 ms | +18% (+1 ms) (+8% … +30%) | Inconclusive |
| ❔ | website-sessions | FCP | 98 ms | 98 ms | +5% (+4 ms) (−6% … +16%) | Inconclusive |
| ❔ | website-stats | LCP | 480 ms | 504 ms | +3% (+13 ms) (±0% … +5%) | Inconclusive |

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>20 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −2% (−12 ms) (−3% … −1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (+2 ms) (−1% … +1%) | 10.0% |
| ✅ | home | Main-thread CPU | −1% (−6 ms) (−2% … −1%) | 5.0% |
| 🟢 | home | Server CPU | −25% (−113 ms) (−36% … −18%) | 19.8% |
| ✅ | home | Requests in all | 45–46 → 45–46, varies between runs | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | ±0% (±0 ms) (−2% … +1%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | TTFB | −6% (±0 ms) (−10% … +3%) | 10.0% |
| ✅ | website-sessions | Main-thread CPU | −1% (−7 ms) (−2% … ±0%) | 5.0% |
| ✅ | website-sessions | Server CPU | −1% (−8 ms) (−5% … +3%) | 10.0% |
| ✅ | website-sessions | Requests in all | 127–130 → 127–130, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 36, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −3% (−3 ms) (−14% … +8%) | 17.5% |
| ✅ | website-stats | TTFB | −7% (−1 ms) (−16% … +2%) | 24.0% |
| ✅ | website-stats | Main-thread CPU | ±0% (−5 ms) (−1% … +1%) | 5.0% |
| ✅ | website-stats | Requests in all | 112–113 → 112–113, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 67, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>Screenshots of the slower flows</summary>

In the results folder, next to result.json:

- website-stats · open websites: base `diagnostics/website-stats-base-134.step-1.png`, PR `diagnostics/website-stats-pr-135.step-1.png`
- website-stats · open Demo SaaS stats: base `diagnostics/website-stats-base-134.step-2.png`, PR `diagnostics/website-stats-pr-135.step-2.png`
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 7763 64-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `5cbda69b2b513845e13c4a04378c09743a3ee75b` at merge base `5cbda69`; PR: `5c8759d00b9a21b7b41ebc967f24cfb3763a94d7` at `5c8759d`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 237 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 11 min 4 s · raw samples: `result.json in the pairrun-results artifact`
</details>
