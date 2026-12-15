<!-- pairrun -->
## pairrun · ⚠️ 2 warnings · ❔ 1 inconclusive · ✅ 21 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ⚠️ | home | Server CPU | 217 ms | 387 ms | +77% (+168 ms) (+71% … +82%) | Slower |
| ⚠️ | website-sessions | TTFB | 6 ms | 7 ms | +19% (+1 ms) (+12% … +28%) | Slower |
| ❔ | website-sessions | FCP | 64 ms | 64 ms | +6% (+4 ms) (±0% … +12%) | Inconclusive |

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>21 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | +2% (+14 ms) (+1% … +3%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | +1% (+8 ms) (±0% … +2%) | 10.0% |
| 🟢 | home | TTFB | −19% (−2 ms) (−25% … −13%) | 10.4% |
| ✅ | home | Main-thread CPU | +1% (+3 ms) (±0% … +2%) | 5.0% |
| ✅ | home | Requests in all | 46, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | +2% (+6 ms) (±0% … +4%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | Main-thread CPU | +1% (+5 ms) (±0% … +2%) | 5.0% |
| ✅ | website-sessions | Server CPU | +1% (+5 ms) (−1% … +3%) | 10.0% |
| ✅ | website-sessions | Requests in all | 135 → 134–135, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 35, unchanged (every run) | +5 queries or +20% in a step, in every run |
| 🟢 | website-stats | LCP | −7% (−27 ms) (−10% … −5%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | +3% (+2 ms) (−3% … +9%) | 12.4% |
| ✅ | website-stats | TTFB | −10% (−1 ms) (−18% … −1%) | 18.7% |
| ✅ | website-stats | Main-thread CPU | ±0% (−3 ms) (−4% … +4%) | 6.4% |
| 🟢 | website-stats | Server CPU | −27% (−172 ms) (−29% … −25%) | 10.0% |
| ✅ | website-stats | Requests in all | 111 → 110–111, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 62, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>Screenshots of the slower flows</summary>

In the results folder, next to result.json:

- home · open home: base `diagnostics/home-base-126.step-1.png`, PR `diagnostics/home-pr-127.step-1.png`
- website-sessions · find Demo SaaS: base `diagnostics/website-sessions-base-130.step-1.png`, PR `diagnostics/website-sessions-pr-131.step-1.png`
- website-sessions · open sessions: base `diagnostics/website-sessions-base-130.step-2.png`, PR `diagnostics/website-sessions-pr-131.step-2.png`
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `54584bb750aec2980668f56f7e48870375d978f1` at merge base `54584bb`; PR: `07b6239cf64e592b98adb67e767263c7bfa9f909` at `07b6239`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 163 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 8 min 47 s · raw samples: `result.json in the pairrun-results artifact`
</details>
