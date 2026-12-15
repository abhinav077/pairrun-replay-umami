<!-- pairrun -->
## pairrun · ✅ 24 passed

ℹ️ 1 pair left out: the CPU speed check just before it was more than 20% off this run's usual speed, so the machine was busy with something else.

ℹ️ TTFB in "website-stats" fell with run order on PR only (τ −0.59), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>24 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −1% (−6 ms) (−2% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | ±0% (−2 ms) (−3% … +1%) | 10.0% |
| ✅ | home | TTFB | −2% (±0 ms) (−10% … +4%) | 11.7% |
| ✅ | home | Main-thread CPU | ±0% (+2 ms) (−1% … +2%) | 5.0% |
| ✅ | home | Server CPU | +1% (+3 ms) (−21% … +30%) | 31.8% |
| ✅ | home | Requests in all | 48, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 14, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | −1% (−5 ms) (−4% … +1%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | +3% (+2 ms) (−12% … +13%) | 20.4% |
| ✅ | website-sessions | TTFB | +2% (±0 ms) (−6% … +13%) | 15.9% |
| ✅ | website-sessions | Main-thread CPU | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | Server CPU | −6% (−38 ms) (−14% … ±0%) | 12.0% |
| ✅ | website-sessions | Requests in all | 149–151 → 149–150, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 40, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | LCP | −1% (−4 ms) (−4% … +1%) | 5.0% |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | FCP | +3% (+3 ms) (−6% … +12%) | 15.2% |
| ✅ | website-stats | TTFB | −1% (±0 ms) (−11% … +11%) | 18.5% |
| ✅ | website-stats | Main-thread CPU | ±0% (−2 ms) (−1% … +1%) | 5.0% |
| ✅ | website-stats | Server CPU | +1% (+5 ms) (−3% … +14%) | 15.1% |
| ✅ | website-stats | Requests in all | 111, unchanged (every run) | any change in every run |
| ✅ | website-stats | Queries in all | 62, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) Platinum 8370C CPU @ 2.80GHz), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `6591c068f72e105616444611e8a9ca3be9e042f6` at merge base `6591c06`; PR: `6207cc78adff47896ef33227bd8897918154b548` at `6207cc7`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 198 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 9 min 49 s · raw samples: `result.json in the pairrun-results artifact`
</details>
