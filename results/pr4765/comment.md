<!-- pairrun -->
## pairrun · ⚠️ 2 warnings · ❔ 1 inconclusive · ✅ 21 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ⚠️ | home | TTFB | 6 ms | 8 ms | +17% (+1 ms) (+6% … +28%) | Slower |
| ⚠️ | website-stats | Server CPU | 496 ms | 638 ms | +21% (+105 ms) (+6% … +36%) | Slower |
| ❔ | website-stats | LCP | 326 ms | 348 ms | +8% (+25 ms) (+3% … +13%) | Inconclusive |

ℹ️ LCP in "home" fell with run order on PR only (τ −0.65), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ FCP in "website-sessions" fell with run order on base only (τ −0.53), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>21 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (+2 ms) (±0% … +2%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (±0 ms) (±0% … +3%) | 10.0% |
| ✅ | home | Main-thread CPU | ±0% (+1 ms) (±0% … +2%) | 5.0% |
| ✅ | home | Server CPU | ±0% (+1 ms) (−21% … +5%) | 24.8% |
| ✅ | home | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | −2% (−8 ms) (−6% … ±0%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | ±0% (±0 ms) (−9% … +12%) | 15.6% |
| ✅ | website-sessions | TTFB | −3% (±0 ms) (−9% … +7%) | 13.0% |
| ✅ | website-sessions | Main-thread CPU | −2% (−13 ms) (−5% … ±0%) | 5.0% |
| ✅ | website-sessions | Server CPU | −9% (−39 ms) (−17% … −2%) | 14.2% |
| ✅ | website-sessions | Requests in all | 136, unchanged (every run) | any change in every run |
| ✅ | website-sessions | Queries in all | 39, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | +2% (+1 ms) (−9% … +12%) | 15.3% |
| ✅ | website-stats | TTFB | +3% (±0 ms) (−5% … +17%) | 21.8% |
| ✅ | website-stats | Main-thread CPU | +1% (+8 ms) (−2% … +4%) | 5.0% |
| ✅ | website-stats | Requests in all | 112, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 64, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>Screenshots of the slower flows</summary>

In the results folder, next to result.json:

- home · open home: base `diagnostics/home-base-126.step-1.png`, PR `diagnostics/home-pr-127.step-1.png`
- website-stats · open websites: base `diagnostics/website-stats-base-134.step-1.png`, PR `diagnostics/website-stats-pr-135.step-1.png`
- website-stats · open Demo SaaS stats: base `diagnostics/website-stats-base-134.step-2.png`, PR `diagnostics/website-stats-pr-135.step-2.png`
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6973P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `0bcc95ae26b008838f7b8b0f1c752d5aeb4768e0` at merge base `0bcc95a`; PR: `434940360e067544a23394187ae1ec13cb96fbfb` at `4349403`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 480 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 9 min 34 s · raw samples: `result.json in the pairrun-results artifact`
</details>
