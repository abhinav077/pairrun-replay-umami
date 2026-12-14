<!-- pairrun -->
## pairrun · ⚠️ 1 warning · ❔ 1 inconclusive · ✅ 22 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ⚠️ | website-stats | Server CPU | 690 ms | 887 ms | +17% (+116 ms) (+12% … +31%) | Slower |
| ❔ | website-stats | LCP | 466 ms | 478 ms | +3% (+13 ms) (±0% … +6%) | Inconclusive |

ℹ️ TTFB in "website-stats" fell with run order on PR only (τ −0.50), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>22 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −1% (−8 ms) (−3% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | −1% (−4 ms) (−1% … ±0%) | 10.0% |
| ✅ | home | TTFB | +4% (±0 ms) (−5% … +13%) | 14.7% |
| ✅ | home | Main-thread CPU | −1% (−3 ms) (−2% … ±0%) | 5.0% |
| 🟢 | home | Server CPU | −24% (−120 ms) (−39% … −16%) | 18.5% |
| ✅ | home | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | ±0% (±0 ms) (−2% … +2%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | +1% (+1 ms) (−7% … +9%) | 12.4% |
| ✅ | website-sessions | TTFB | −6% (±0 ms) (−10% … ±0%) | 10.0% |
| ✅ | website-sessions | Main-thread CPU | ±0% (+5 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | −6% (−36 ms) (−12% … −3%) | 10.0% |
| ✅ | website-sessions | Requests in all | 136, unchanged (every run) | any change in every run |
| ✅ | website-sessions | Queries in all | 39, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | ±0% (±0 ms) (−6% … +6%) | 10.0% |
| ✅ | website-stats | TTFB | +2% (±0 ms) (−4% … +6%) | 10.0% |
| ✅ | website-stats | Main-thread CPU | ±0% (+5 ms) (−3% … +2%) | 5.0% |
| ✅ | website-stats | Requests in all | 112, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 64, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>Screenshots of the slower flows</summary>

In the results folder, next to result.json:

- website-stats · open websites: base `diagnostics/website-stats-base-134.step-1.png`, PR `diagnostics/website-stats-pr-135.step-1.png`
- website-stats · open Demo SaaS stats: base `diagnostics/website-stats-base-134.step-2.png`, PR `diagnostics/website-stats-pr-135.step-2.png`
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, INTEL(R) XEON(R) PLATINUM 8573C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `60bcbdb3f1f9261e156e0c5ad57d2b6548ace0d6` at merge base `60bcbdb`; PR: `60bcbdb3f1f9261e156e0c5ad57d2b6548ace0d6` at `60bcbdb`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 449 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 11 min 24 s · raw samples: `result.json in the pairrun-results artifact`
</details>
