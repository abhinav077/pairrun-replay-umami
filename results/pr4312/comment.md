<!-- pairrun -->
## pairrun · ⚠️ 1 warning · ❔ 3 inconclusive · ✅ 20 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ⚠️ | website-stats | Main-thread CPU | 777 ms | 942 ms | +22% (+168 ms) (+15% … +29%) | Slower |
| ❔ | home | Server CPU | 210 ms | 215 ms | +3% (+6 ms) (−7% … +31%) | Inconclusive |
| ❔ | website-sessions | FCP | 64 ms | 70 ms | +6% (+4 ms) (−3% … +13%) | Inconclusive |
| ❔ | website-stats | FCP | 62 ms | 64 ms | +7% (+5 ms) (−7% … +20%) | Inconclusive |

ℹ️ LCP in "home" fell with run order on base only (τ −0.65), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ FCP in "home" fell with run order on PR only (τ −0.52), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ Environment drift: TTFB in "home" fell with run order on both sides (τ −0.49 base, −0.62 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ TTFB in "website-sessions" fell with run order on base only (τ −0.55), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ TTFB in "website-stats" fell with run order on base only (τ −0.48), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>20 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (+2 ms) (−1% … +2%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (±0 ms) (±0% … +2%) | 10.0% |
| ✅ | home | TTFB | −2% (±0 ms) (−8% … +6%) | 15.9% |
| ✅ | home | Main-thread CPU | +1% (+3 ms) (±0% … +2%) | 5.0% |
| ✅ | home | Requests in all | 48, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | −1% (−3 ms) (−5% … +3%) | 6.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | TTFB | +4% (±0 ms) (−4% … +12%) | 12.2% |
| ✅ | website-sessions | Main-thread CPU | +1% (+8 ms) (+1% … +2%) | 5.0% |
| ✅ | website-sessions | Server CPU | −1% (−6 ms) (−12% … +2%) | 11.0% |
| ✅ | website-sessions | Requests in all | 149–151 → 149–150, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 40, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | ±0% (±0 ms) (−4% … +5%) | 6.5% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | TTFB | −3% (±0 ms) (−14% … +14%) | 26.8% |
| ✅ | website-stats | Server CPU | −1% (−5 ms) (−15% … +7%) | 15.2% |
| ✅ | website-stats | Requests in all | 111, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 62, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>Screenshots of the slower flows</summary>

In the results folder, next to result.json:

- website-stats · open websites: base `diagnostics/website-stats-base-134.step-1.png`, PR `diagnostics/website-stats-pr-135.step-1.png`
- website-stats · open Demo SaaS stats: base `diagnostics/website-stats-base-134.step-2.png`, PR `diagnostics/website-stats-pr-135.step-2.png`
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `c9503cc97d8ccce8d6f8958f7d7f928255043c15` at merge base `c9503cc`; PR: `6c8fd3f3dbef54c053f3a65681089fdf5e20559a` at `6c8fd3f`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 185 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 8 min 49 s · raw samples: `result.json in the pairrun-results artifact`
</details>
