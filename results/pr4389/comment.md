<!-- pairrun -->
## pairrun · ✅ 24 passed

ℹ️ TTFB in "home" fell with run order on PR only (τ −0.56), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ LCP in "website-sessions" fell with run order on PR only (τ −0.58), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>24 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −1% (−6 ms) (−2% … ±0%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | −1% (−8 ms) (−2% … ±0%) | 10.0% |
| ✅ | home | TTFB | −7% (±0 ms) (−15% … +3%) | 15.5% |
| ✅ | home | Main-thread CPU | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | home | Server CPU | +1% (+3 ms) (−2% … +14%) | 21.1% |
| ✅ | home | Requests in all | 46, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | ±0% (±0 ms) (−2% … +1%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | ±0% (±0 ms) (−6% … +7%) | 12.5% |
| ✅ | website-sessions | TTFB | −2% (±0 ms) (−10% … +8%) | 13.9% |
| ✅ | website-sessions | Main-thread CPU | ±0% (−2 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | +1% (+4 ms) (−2% … +4%) | 10.0% |
| ✅ | website-sessions | Requests in all | 133–134 → 134, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 35, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | −2% (−6 ms) (−5% … +1%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −1% (−1 ms) (−9% … +6%) | 10.0% |
| ✅ | website-stats | TTFB | −2% (±0 ms) (−10% … +7%) | 16.7% |
| ✅ | website-stats | Main-thread CPU | ±0% (±0 ms) (−5% … +3%) | 7.4% |
| ✅ | website-stats | Server CPU | −2% (−10 ms) (−18% … ±0%) | 12.2% |
| ✅ | website-stats | Requests in all | 110–111 → 111, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 62, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `4e90e8bd4e0855572e06de980d268c122216e5de` at merge base `4e90e8b`; PR: `479f1babe63e819f715552d5d82d4e6ea66cdf31` at `479f1ba`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 163 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 8 min 45 s · raw samples: `result.json in the pairrun-results artifact`
</details>
