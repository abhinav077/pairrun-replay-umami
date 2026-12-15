<!-- pairrun -->
## pairrun · ❔ 2 inconclusive · ✅ 22 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | website-stats | Main-thread CPU | 1,049 ms | 1,050 ms | +1% (+6 ms) (−2% … +9%) | Inconclusive |
| ❔ | website-stats | Server CPU | 480 ms | 613 ms | +16% (+77 ms) (+1% … +26%) | Inconclusive |

ℹ️ Environment drift: CLS in "website-sessions" rose with run order on both sides (τ +0.58 base, +0.58 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ TTFB in "website-sessions" fell with run order on PR only (τ −0.51), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ LCP in "website-stats" fell with run order on base only (τ −0.64), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ TTFB in "website-stats" fell with run order on base only (τ −0.54), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>22 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −1% (−6 ms) (−2% … ±0%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | −1% (−6 ms) (−1% … ±0%) | 10.0% |
| ✅ | home | TTFB | ±0% (±0 ms) (−12% … +9%) | 15.6% |
| ✅ | home | Main-thread CPU | −1% (−2 ms) (−1% … ±0%) | 5.0% |
| ✅ | home | Server CPU | −3% (−6 ms) (−22% … +4%) | 24.7% |
| ✅ | home | Requests in all | 46, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | −2% (−8 ms) (−5% … ±0%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | −3% (−2 ms) (−10% … +6%) | 16.4% |
| ✅ | website-sessions | TTFB | ±0% (±0 ms) (−7% … +7%) | 11.2% |
| ✅ | website-sessions | Main-thread CPU | −1% (−5 ms) (−1% … ±0%) | 5.0% |
| ✅ | website-sessions | Server CPU | −3% (−12 ms) (−13% … +1%) | 11.3% |
| ✅ | website-sessions | Requests in all | 135, unchanged (every run) | any change in every run |
| ✅ | website-sessions | Queries in all | 35, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | +2% (+6 ms) (−1% … +5%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −6% (−4 ms) (−16% … +6%) | 17.7% |
| ✅ | website-stats | TTFB | +2% (±0 ms) (−5% … +10%) | 11.3% |
| ✅ | website-stats | Requests in all | 110–111 → 110–111, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 62, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V74 80-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `7d9e81f73b92345b225436dd62f16600bfd7e335` at merge base `7d9e81f`; PR: `f69bfce7c67e05b6fa5d2bddcd53e03abf7a80fd` at `f69bfce`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 402 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 10 min 13 s · raw samples: `result.json in the pairrun-results artifact`
</details>
