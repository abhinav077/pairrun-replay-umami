<!-- pairrun -->
## pairrun · ❔ 2 inconclusive · ✅ 22 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | Server CPU | 229 ms | 235 ms | +3% (+7 ms) (−4% … +32%) | Inconclusive |
| ❔ | website-stats | FCP | 68 ms | 74 ms | +6% (+4 ms) (−9% … +25%) | Inconclusive |

ℹ️ LCP in "home" fell with run order on base only (τ −0.51), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ Environment drift: FCP in "home" fell with run order on both sides (τ −0.49 base, −0.54 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ Environment drift: LCP in "website-sessions" fell with run order on both sides (τ −0.50 base, −0.65 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ TTFB in "website-sessions" fell with run order on base only (τ −0.57), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ LCP in "website-stats" fell with run order on PR only (τ −0.51), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ Environment drift: TTFB in "website-stats" fell with run order on both sides (τ −0.53 base, −0.60 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>22 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (±0 ms) (−1% … ±0%) | 10.0% |
| ✅ | home | TTFB | −1% (±0 ms) (−11% … +2%) | 10.2% |
| ✅ | home | Main-thread CPU | ±0% (+2 ms) (−1% … +2%) | 5.0% |
| ✅ | home | Requests in all | 46–47 → 46–47, varies between runs | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | −2% (−6 ms) (−4% … ±0%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | −7% (−5 ms) (−18% … +5%) | 18.1% |
| ✅ | website-sessions | TTFB | +2% (±0 ms) (−8% … +9%) | 15.4% |
| ✅ | website-sessions | Main-thread CPU | ±0% (−4 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | +1% (+4 ms) (−2% … +5%) | 10.0% |
| ✅ | website-sessions | Requests in all | 130–131 → 130–131, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 36, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | −1% (−4 ms) (−2% … +1%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | TTFB | +3% (±0 ms) (−3% … +8%) | 12.2% |
| ✅ | website-stats | Main-thread CPU | ±0% (−3 ms) (−1% … +1%) | 5.0% |
| ✅ | website-stats | Server CPU | −3% (−17 ms) (−13% … ±0%) | 10.0% |
| ✅ | website-stats | Requests in all | 112–113 → 113, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 63, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V74 80-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `57b19857c573ba0767240ef7ee6fce5bc73dc13f` at merge base `57b1985`; PR: `92c2bcf57c04e836d62e96c4ecdfd3321a3e4561` at `92c2bcf`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 499 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 11 min 26 s · raw samples: `result.json in the pairrun-results artifact`
</details>
