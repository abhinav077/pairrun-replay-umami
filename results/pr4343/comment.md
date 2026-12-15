<!-- pairrun -->
## pairrun · ⚠️ 1 warning · ❔ 1 inconclusive · ✅ 22 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ⚠️ | website-stats | Server CPU | 436 ms | 540 ms | +19% (+82 ms) (+6% … +31%) | Slower |
| ❔ | website-sessions | FCP | 60 ms | 66 ms | +14% (+8 ms) (±0% … +30%) | Inconclusive |

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>22 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −1% (−4 ms) (−2% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (+2 ms) (−1% … +2%) | 10.0% |
| ✅ | home | TTFB | +3% (±0 ms) (−2% … +14%) | 17.7% |
| ✅ | home | Main-thread CPU | −1% (−3 ms) (−2% … ±0%) | 5.0% |
| ✅ | home | Server CPU | −2% (−3 ms) (−26% … +3%) | 30.1% |
| ✅ | home | Requests in all | 45, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 7, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | −1% (−2 ms) (−4% … +2%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | TTFB | +4% (±0 ms) (−8% … +13%) | 16.4% |
| ✅ | website-sessions | Main-thread CPU | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | −13% (−61 ms) (−19% … −4%) | 14.8% |
| ✅ | website-sessions | Requests in all | 144, unchanged (every run) | any change in every run |
| ✅ | website-sessions | Queries in all | 28, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | +1% (+3 ms) (−2% … +4%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −3% (−2 ms) (−11% … +3%) | 10.7% |
| ✅ | website-stats | TTFB | −1% (±0 ms) (−10% … +6%) | 14.0% |
| ✅ | website-stats | Main-thread CPU | +1% (+8 ms) (±0% … +2%) | 5.0% |
| ✅ | website-stats | Requests in all | 108, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 55, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>Screenshots of the slower flows</summary>

In the results folder, next to result.json:

- website-stats · open websites: base `diagnostics/website-stats-base-134.step-1.png`, PR `diagnostics/website-stats-pr-135.step-1.png`
- website-stats · open Demo SaaS stats: base `diagnostics/website-stats-base-134.step-2.png`, PR `diagnostics/website-stats-pr-135.step-2.png`
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `e8068b1038ddeb1780cfd4c03fb4e7285793ce11` at merge base `e8068b1`; PR: `f83c1eb4a6ad6795e16347af886787fb28831143` at `f83c1eb`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 180 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 8 min 19 s · raw samples: `result.json in the pairrun-results artifact`
</details>
