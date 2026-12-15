<!-- pairrun -->
## pairrun · ⚠️ 2 warnings · ❔ 2 inconclusive · ✅ 20 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ⚠️ | home | TTFB | 7 ms | 8 ms | +23% (+2 ms) (+8% … +34%) | Slower |
| ⚠️ | website-stats | Server CPU | 616 ms | 830 ms | +30% (+184 ms) (+17% … +33%) | Slower |
| ❔ | website-stats | LCP | 438 ms | 464 ms | +6% (+26 ms) (+3% … +7%) | Inconclusive |
| ❔ | website-stats | FCP | 84 ms | 88 ms | +5% (+4 ms) (−5% … +19%) | Inconclusive |

ℹ️ Environment drift: TTFB in "home" fell with run order on both sides (τ −0.50 base, −0.52 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ CLS in "website-sessions" fell with run order on PR only (τ −0.71), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ LCP in "website-stats" fell with run order on PR only (τ −0.49), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /websites leads back to /, where the flow starts.

<details><summary>20 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −1% (−6 ms) (−2% … ±0%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | −1% (−4 ms) (−1% … +1%) | 10.0% |
| ✅ | home | Main-thread CPU | −1% (−5 ms) (−2% … ±0%) | 5.0% |
| 🟢 | home | Server CPU | −39% (−185 ms) (−41% … −36%) | 10.8% |
| ✅ | home | Requests in all | 46 → 45–46, varies between runs | any change in every run |
| ✅ | home | Queries in all | 12, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-sessions | LCP | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | website-sessions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-sessions | FCP | −11% (−10 ms) (−18% … −1%) | 15.0% |
| ✅ | website-sessions | TTFB | −8% (−1 ms) (−15% … −2%) | 17.0% |
| ✅ | website-sessions | Main-thread CPU | −1% (−5 ms) (−1% … ±0%) | 5.0% |
| ✅ | website-sessions | Server CPU | +2% (+10 ms) (±0% … +6%) | 10.0% |
| ✅ | website-sessions | Requests in all | 133–134 → 134, varies between runs | any change in every run |
| ✅ | website-sessions | Queries in all | 35, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | website-stats | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | website-stats | TTFB | +2% (±0 ms) (−6% … +9%) | 15.4% |
| ✅ | website-stats | Main-thread CPU | ±0% (−1 ms) (−2% … +1%) | 5.0% |
| ✅ | website-stats | Requests in all | 110–111 → 111, varies between runs | any change in every run |
| ✅ | website-stats | Queries in all | 62, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>Screenshots of the slower flows</summary>

In the results folder, next to result.json:

- home · open home: base `diagnostics/home-base-126.step-1.png`, PR `diagnostics/home-pr-127.step-1.png`
- website-stats · open websites: base `diagnostics/website-stats-base-134.step-1.png`, PR `diagnostics/website-stats-pr-135.step-1.png`
- website-stats · open Demo SaaS stats: base `diagnostics/website-stats-base-134.step-2.png`, PR `diagnostics/website-stats-pr-135.step-2.png`
</details>

<details><summary>How this was measured</summary>

20 pairs, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, INTEL(R) XEON(R) PLATINUM 8573C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 160.0.8195.19.
Base: `7ab26a36f8baec3d981a95c2abb54ebf7fe72a4b` at merge base `7ab26a3`; PR: `8b994c527c4ff8e5211017a747f0f5ce142555f7` at `8b994c5`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 439 ms).
Third parties blocked on both sides: 3 domains (`api.umami.is`, `i.umami.is`, `icons.duckduckgo.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from Postgres's statement log; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 11 min 9 s · raw samples: `result.json in the pairrun-results artifact`
</details>
