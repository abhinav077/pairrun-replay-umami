<!-- pairrun -->
## pairrun · ✅ 24 passed

ℹ️ Environment drift: TTFB in "home" fell with run order on both sides (τ −0.61 base, −0.58 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ Environment drift: CLS in "website-sessions" rose with run order on both sides (τ +0.62 base, +0.71 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>24 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | +1% (+4 ms) (±0% … +2%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | +1% (+4 ms) (±0% … +2%) | 10.0% |
| ✅ | home | TTFB | +4% (±0 ms) (−2% … +8%) | 10.0% |
| ✅ | home | Main-thread CPU | ±0% (−2 ms) (−2% … +1%) | 5.0% |
| ✅ | home | Server CPU | ±0% (−1 ms) (−3% … +2%) | 10.0% |
| ✅ | home | Requests in all | 46–47 → 46–47, varies between runs | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | +2% (+9 ms) (±0% … +4%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | −13% (−13 ms) (−20% … −3%) | 15.3% |
| ✅ | website-sessions | TTFB | −2% (±0 ms) (−6% … ±0%) | 10.0% |
| ✅ | website-sessions | Main-thread CPU | +1% (+6 ms) (−1% … +2%) | 5.0% |
| ✅ | website-sessions | Server CPU | +2% (+12 ms) (±0% … +5%) | 10.0% |
| ✅ | website-sessions | Requests in all | 133–134 → 134, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 36, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | +1% (+4 ms) (−1% … +2%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | −1% (−1 ms) (−10% … +8%) | 15.2% |
| ✅ | website-stats | TTFB | +1% (±0 ms) (−5% … +8%) | 10.0% |
| ✅ | website-stats | Main-thread CPU | ±0% (+5 ms) (−1% … +2%) | 5.0% |
| ✅ | website-stats | Server CPU | ±0% (±0 ms) (−1% … +2%) | 10.0% |
| ✅ | website-stats | Requests in all | 114–115 → 114–115, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 63, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 7763 64-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `859d1eba37309c0cf5244058bb65cc6becf57ba9` at merge base `859d1eb`; PR: `7a201ab740d074f4b2b973e86c50f1f7b45368c2` at `7a201ab`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 242 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 11 min 8 s · raw samples: `result.json in the pairrun-results artifact`
</details>
