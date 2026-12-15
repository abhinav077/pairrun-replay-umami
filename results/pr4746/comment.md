<!-- pairrun -->
## pairrun · ⚠️ 2 warnings · ❔ 1 inconclusive · ✅ 21 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ⚠️ | home | Server CPU | 220 ms | 400 ms | +40% (+89 ms) (+34% … +77%) | Slower |
| ⚠️ | website-sessions | TTFB | 7 ms | 8 ms | +17% (+1 ms) (+7% … +29%) | Slower |
| ❔ | website-sessions | Server CPU | 437 ms | 460 ms | +3% (+14 ms) (+1% … +14%) | Inconclusive |

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>21 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (+2 ms) (−1% … +1%) | 10.0% |
| ✅ | home | TTFB | −3% (±0 ms) (−20% … +17%) | 27.9% |
| ✅ | home | Main-thread CPU | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | home | Requests in all | 47, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | −1% (−4 ms) (−4% … +2%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | −3% (−2 ms) (−11% … +4%) | 11.7% |
| ✅ | website-sessions | Main-thread CPU | ±0% (+2 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Requests in all | 136 → 135–136, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 39, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | ±0% (±0 ms) (−2% … +1%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | +3% (+2 ms) (−9% … +12%) | 16.9% |
| ✅ | website-stats | TTFB | −6% (±0 ms) (−18% … +4%) | 22.6% |
| ✅ | website-stats | Main-thread CPU | ±0% (+3 ms) (−1% … +2%) | 5.0% |
| 🟢 | website-stats | Server CPU | −18% (−110 ms) (−26% … −11%) | 12.3% |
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

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `07b52064cea6c734072e226ad7ef9a01ab769715` at merge base `07b5206`; PR: `afda3afc052add3185d09d9d4c7b5aa14d580366` at `afda3af`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 165 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 8 min 44 s · raw samples: `result.json in the pairrun-results artifact`
</details>
