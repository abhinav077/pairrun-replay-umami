#!/usr/bin/env bash
# Replay overlay: migrate, then umami's seed with a fixed random sequence and
# clock (perf/fixed-seed.mjs). Calls prisma and tsx from node_modules directly,
# because the script names changed inside the replay window (seed-data → db:seed),
# and so NODE_OPTIONS reaches only the seed, not npx or pnpm.
set -euo pipefail
node_modules/.bin/prisma migrate deploy
NODE_OPTIONS="--import=$PWD/perf/fixed-seed.mjs" node_modules/.bin/tsx scripts/seed-data.ts
