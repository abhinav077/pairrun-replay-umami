<!-- pairrun -->
## pairrun · ⚠️ 2 warnings · ✅ 22 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ⚠️ | home | Server CPU | 201 ms | 352 ms | +69% (+139 ms) (+38% … +77%) | Slower |
| ⚠️ | website-sessions | TTFB | 6 ms | 7 ms | +11% (+1 ms) (+3% … +18%) | Slower |

ℹ️ TTFB in "home" fell with run order on base only (τ −0.61), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ LCP in "website-stats" fell with run order on base only (τ −0.51), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>22 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | +2% (+10 ms) (±0% … +3%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | +1% (+8 ms) (±0% … +3%) | 10.0% |
| ✅ | home | TTFB | +1% (±0 ms) (−6% … +8%) | 10.0% |
| ✅ | home | Main-thread CPU | ±0% (−1 ms) (−2% … +1%) | 5.0% |
| ✅ | home | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | +1% (+4 ms) (−1% … +4%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | ±0% (±0 ms) (−15% … +13%) | 20.4% |
| ✅ | website-sessions | Main-thread CPU | ±0% (+2 ms) (−2% … +2%) | 5.0% |
| ✅ | website-sessions | Server CPU | +2% (+9 ms) (−8% … +7%) | 10.4% |
| ✅ | website-sessions | Requests in all | 137–138 → 137–138, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 39, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | −1% (−4 ms) (−5% … +3%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | +3% (+2 ms) (−2% … +11%) | 11.8% |
| ✅ | website-stats | TTFB | ±0% (±0 ms) (−6% … +4%) | 25.6% |
| ✅ | website-stats | Main-thread CPU | ±0% (−2 ms) (−2% … +1%) | 5.0% |
| ✅ | website-stats | Server CPU | −11% (−62 ms) (−20% … +2%) | 16.4% |
| ✅ | website-stats | Requests in all | 112, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 64, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>Screenshots of the slower flows</summary>

In the results folder, next to result.json:

- home · open home: base `diagnostics/home-base-126.step-1.png`, PR `diagnostics/home-pr-127.step-1.png`
- website-sessions · find Demo SaaS: base `diagnostics/website-sessions-base-130.step-1.png`, PR `diagnostics/website-sessions-pr-131.step-1.png`
- website-sessions · open sessions: base `diagnostics/website-sessions-base-130.step-2.png`, PR `diagnostics/website-sessions-pr-131.step-2.png`
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V45 96-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `128ad89863aa4932ecfdfb31f54983c112435ee9` at merge base `128ad89`; PR: `128ad89863aa4932ecfdfb31f54983c112435ee9` at `128ad89`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 407 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 9 min 33 s · raw samples: `result.json in the pairrun-results artifact`
</details>
