<!-- pairrun -->
## pairrun · ❔ 2 inconclusive · ✅ 22 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | website-stats | FCP | 96 ms | 102 ms | +11% (+10 ms) (−4% … +24%) | Inconclusive |
| ❔ | website-stats | TTFB | 7 ms | 7 ms | +4% (±0 ms) (−2% … +11%) | Inconclusive |

ℹ️ Environment drift: TTFB in "home" fell with run order on both sides (τ −0.53 base, −0.52 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>22 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (+1 ms) (−1% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (+2 ms) (±0% … +1%) | 10.0% |
| ✅ | home | TTFB | −3% (±0 ms) (−18% … +10%) | 22.3% |
| ✅ | home | Main-thread CPU | ±0% (−1 ms) (−1% … +1%) | 5.0% |
| ✅ | home | Server CPU | −3% (−9 ms) (−23% … +25%) | 28.5% |
| ✅ | home | Requests in all | 45–46 → 46, varies between runs | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | +1% (+4 ms) (−1% … +3%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | −1% (−1 ms) (−12% … +10%) | 17.6% |
| ✅ | website-sessions | TTFB | ±0% (±0 ms) (−6% … +6%) | 10.4% |
| ✅ | website-sessions | Main-thread CPU | ±0% (+2 ms) (±0% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | −1% (−4 ms) (−7% … +12%) | 13.9% |
| ✅ | website-sessions | Requests in all | 128–130 → 128–131, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 36, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | ±0% (−1 ms) (−2% … +2%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (−0.001 … ±0.000) | 0.020 |
| ✅ | website-stats | Main-thread CPU | −1% (−8 ms) (−5% … +5%) | 6.5% |
| ✅ | website-stats | Server CPU | −2% (−13 ms) (−6% … +3%) | 10.9% |
| ✅ | website-stats | Requests in all | 111–112 → 111–112, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 63, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 7763 64-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `bee9460a67ab101a7e41a7c122f6ef1ffba9c0dd` at merge base `bee9460`; PR: `cc67486afca8810dd97e1ea269c265ca4af71838` at `cc67486`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 231 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 11 min 11 s · raw samples: `result.json in the pairrun-results artifact`
</details>
