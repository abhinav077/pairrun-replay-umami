<!-- pairrun -->
## pairrun · ❔ 1 inconclusive · ✅ 23 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | website-sessions | FCP | 72 ms | 72 ms | +12% (+8 ms) (−3% … +25%) | Inconclusive |

ℹ️ LCP in "home" fell with run order on PR only (τ −0.70), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ FCP in "home" fell with run order on PR only (τ −0.60), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ Environment drift: TTFB in "home" fell with run order on both sides (τ −0.49 base, −0.50 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ TTFB in "website-sessions" fell with run order on PR only (τ −0.53), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ LCP in "website-stats" fell with run order on base only (τ −0.56), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ TTFB in "website-stats" fell with run order on base only (τ −0.59), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>23 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (±0 ms) (−3% … +2%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (+2 ms) (±0% … +2%) | 10.0% |
| ✅ | home | TTFB | −1% (±0 ms) (−5% … +4%) | 10.0% |
| ✅ | home | Main-thread CPU | +1% (+2 ms) (−1% … +3%) | 5.0% |
| ✅ | home | Server CPU | −3% (−11 ms) (−26% … +2%) | 27.6% |
| ✅ | home | Requests in all | 45, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 7, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | +1% (+4 ms) (−1% … +4%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | TTFB | −4% (±0 ms) (−12% … +12%) | 18.1% |
| ✅ | website-sessions | Main-thread CPU | ±0% (−3 ms) (−2% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | ±0% (+2 ms) (−6% … +11%) | 12.8% |
| ✅ | website-sessions | Requests in all | 144–145 → 144–145, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 28, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | −3% (−10 ms) (−6% … ±0%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −8% (−6 ms) (−17% … +1%) | 15.1% |
| ✅ | website-stats | TTFB | −1% (±0 ms) (−5% … +4%) | 10.5% |
| ✅ | website-stats | Main-thread CPU | +1% (+4 ms) (−1% … +1%) | 5.0% |
| ✅ | website-stats | Server CPU | −6% (−27 ms) (−16% … +1%) | 15.2% |
| ✅ | website-stats | Requests in all | 108, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 55, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V74 80-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `19be22208690765be4ff6471e9a3b624c4124f8e` at merge base `19be222`; PR: `633fe8de15886d9cfa965f6cde155165edaca28d` at `633fe8d`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 726 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 10 min 50 s · raw samples: `result.json in the pairrun-results artifact`
</details>
