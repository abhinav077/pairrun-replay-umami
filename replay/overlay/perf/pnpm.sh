#!/usr/bin/env bash
# Runs the pnpm this commit expects (replay overlay): engines.pnpm, else
# packageManager, else pnpm 10 (umami's commits before pnpm was pinned use
# pnpm 10's onlyBuiltDependencies; pnpm 12 refuses those installs).
set -euo pipefail
version=$(node -e '
  const p = require("./package.json");
  const e = ((p.engines || {}).pnpm || "").match(/(\d+\.\d+\.\d+)/);
  const m = (p.packageManager || "").match(/^pnpm@(\d+\.\d+\.\d+)/);
  process.stdout.write(e ? e[1] : m ? m[1] : "10.34.10");
')
exec npx --yes "pnpm@$version" "$@"
