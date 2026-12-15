<!-- pairrun -->
## pairrun · ⚠️ 1 warning · ❔ 2 inconclusive · ✅ 21 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ⚠️ | home | Server CPU | 280 ms | 459 ms | +33% (+91 ms) (+4% … +66%) | Slower |
| ❔ | website-sessions | TTFB | 8 ms | 8 ms | +5% (±0 ms) (−1% … +13%) | Inconclusive |
| ❔ | website-sessions | Server CPU | 570 ms | 566 ms | +1% (+7 ms) (−1% … +15%) | Inconclusive |

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>21 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | +2% (+14 ms) (±0% … +3%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | +1% (+6 ms) (±0% … +2%) | 10.0% |
| ✅ | home | TTFB | −9% (−1 ms) (−21% … +5%) | 22.6% |
| ✅ | home | Main-thread CPU | +2% (+7 ms) (+1% … +3%) | 5.0% |
| ✅ | home | Requests in all | 46, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | ±0% (+2 ms) (−2% … +2%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | −8% (−8 ms) (−13% … −1%) | 10.3% |
| ✅ | website-sessions | Main-thread CPU | +1% (+5 ms) (±0% … +1%) | 5.0% |
| ✅ | website-sessions | Requests in all | 134–135 → 135, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 35, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | −3% (−14 ms) (−6% … ±0%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −4% (−4 ms) (−15% … +8%) | 15.7% |
| ✅ | website-stats | TTFB | −4% (±0 ms) (−11% … +4%) | 12.0% |
| ✅ | website-stats | Main-thread CPU | −1% (−16 ms) (−4% … +1%) | 5.4% |
| ✅ | website-stats | Server CPU | −12% (−101 ms) (−24% … −6%) | 13.0% |
| ✅ | website-stats | Requests in all | 111 → 110–111, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 62, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>Screenshots of the slower flows</summary>

In the results folder, next to result.json:

- home · open home: base `diagnostics/home-base-126.step-1.png`, PR `diagnostics/home-pr-127.step-1.png`
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) Platinum 8370C CPU @ 2.80GHz), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `d2533cf963916603d5800eae689728768600fc14` at merge base `d2533cf`; PR: `fba4733f02fec6ab40d8bf906b3435baae305cd3` at `fba4733`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 194 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 10 min 37 s · raw samples: `result.json in the pairrun-results artifact`
</details>
