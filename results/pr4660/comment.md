<!-- pairrun -->
## pairrun · ⚠️ 2 warnings · ❔ 1 inconclusive · ✅ 21 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ⚠️ | home | TTFB | 6 ms | 8 ms | +20% (+1 ms) (+10% … +31%) | Slower |
| ⚠️ | website-stats | Server CPU | 480 ms | 653 ms | +26% (+127 ms) (+18% … +39%) | Slower |
| ❔ | website-stats | LCP | 330 ms | 354 ms | +8% (+27 ms) (+5% … +11%) | Inconclusive |

ℹ️ LCP in "website-stats" fell with run order on base only (τ −0.57), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>21 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −1% (−4 ms) (−2% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (+1 ms) (−1% … +1%) | 10.0% |
| ✅ | home | Main-thread CPU | −1% (−4 ms) (−2% … ±0%) | 5.0% |
| 🟢 | home | Server CPU | −26% (−79 ms) (−36% … −12%) | 21.4% |
| ✅ | home | Requests in all | 46 → 45–46, varies between runs | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | −1% (−2 ms) (−4% … +2%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | +1% (+1 ms) (−7% … +13%) | 15.4% |
| ✅ | website-sessions | TTFB | −2% (±0 ms) (−9% … +4%) | 11.5% |
| ✅ | website-sessions | Main-thread CPU | −1% (−5 ms) (−2% … ±0%) | 5.0% |
| ✅ | website-sessions | Server CPU | −2% (−8 ms) (−15% … ±0%) | 10.0% |
| ✅ | website-sessions | Requests in all | 133–134 → 133–134, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 35, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −6% (−4 ms) (−12% … ±0%) | 10.0% |
| ✅ | website-stats | TTFB | −5% (±0 ms) (−12% … +2%) | 10.6% |
| ✅ | website-stats | Main-thread CPU | +1% (+11 ms) (−1% … +3%) | 5.0% |
| ✅ | website-stats | Requests in all | 110–111 → 110–111, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 62, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>Screenshots of the slower flows</summary>

In the results folder, next to result.json:

- home · open home: base `diagnostics/home-base-126.step-1.png`, PR `diagnostics/home-pr-127.step-1.png`
- website-stats · open websites: base `diagnostics/website-stats-base-134.step-1.png`, PR `diagnostics/website-stats-pr-135.step-1.png`
- website-stats · open Demo SaaS stats: base `diagnostics/website-stats-base-134.step-2.png`, PR `diagnostics/website-stats-pr-135.step-2.png`
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `ba125461a51547f8e6a4fc7c65fda63875be000e` at merge base `ba12546`; PR: `80aaa447dceeba2721cd6665fef0bfd2b3b5410f` at `80aaa44`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 163 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 8 min 57 s · raw samples: `result.json in the pairrun-results artifact`
</details>
