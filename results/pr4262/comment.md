<!-- pairrun -->
## pairrun · ⛔ the PR's app failed to build

**The PR's app failed to build**, so nothing was measured. Base (`fcbb27e07a186d6a360ac26b184bfdb4ad33005c`) did fine, so it's the PR.

> "perf/pnpm.sh install --frozen-lockfile &amp;&amp; perf/pnpm.sh build" failed: it exited with code 1

The app's last log lines are in the run log. They never go into comments: they can hold secrets.

<details><summary>How this was measured</summary>

Base: `fcbb27e07a186d6a360ac26b184bfdb4ad33005c` at merge base `fcbb27e`; PR: `91d28708e4492074aba85f177095d348b36aab7c` at `91d2870`. Started with plain commands; the side not being measured was paused.
Took 1 min 59 s · raw samples: `result.json in the pairrun-results artifact`
</details>
