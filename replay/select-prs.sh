#!/usr/bin/env bash
# Picks the pull requests to replay and writes replay/pairs.tsv:
#
#   id <TAB> pr <TAB> base-sha <TAB> merged-sha <TAB> title
#
# Run it in the fork's clone, on the harness branch (its history is upstream's
# <branch>; a blobless clone is enough), with gh logged in:
#
#   replay/select-prs.sh <upstream owner/repo> <branch> <how many> [aa runs] > replay/pairs.tsv
#
# Takes the newest merged pull requests into <branch> whose merge commit is on
# the harness branch's first-parent history, skipping ones that only touch
# files pairrun ignores or that can't change what a browser sees (Markdown,
# docs, tests, CI, editor settings). Squash and merge commits: base = the merge
# commit's first parent. Rebase merges of n commits: base = n commits back.
# Then adds [aa runs] A/A pairs (default 5) on the newest merged commit.
set -euo pipefail

upstream=$1
branch=$2
want=$3
aa=${4:-5}

skip_re='(\.md$|\.mdx$|^docs/|^\.github/|\.test\.|\.spec\.|__tests__/|^e2e/|^tests?/|^cypress/|^playwright/|^\.vscode/|^\.husky/|^\.changeset/|LICENSE|CODEOWNERS|\.gitignore$|\.editorconfig$|^\.devcontainer/)'

first_parent=$(mktemp)
git rev-list --first-parent HEAD -n 5000 > "$first_parent"

gh pr list -R "$upstream" --state merged --base "$branch" --limit $((want * 4)) \
  --json number,title,mergeCommit,files,commits \
  --jq '.[] | [.number, .mergeCommit.oid, (.commits | length), ([.files[].path] | join(" ")), (.title | gsub("[\t\n]"; " "))] | @tsv' |
{
  n=0
  newest=''
  skipped_files=0
  skipped_history=0
  while IFS=$'\t' read -r number merged commits files title; do
    [ "$n" -ge "$want" ] && break
    if ! grep -qx "$merged" "$first_parent"; then
      skipped_history=$((skipped_history + 1))
      continue
    fi
    if [ -n "$files" ] && ! tr ' ' '\n' <<< "$files" | grep -Evq "$skip_re"; then
      skipped_files=$((skipped_files + 1))
      continue
    fi
    parents=$(git rev-list --parents -n 1 "$merged" | wc -w)
    if [ "$parents" -gt 2 ]; then
      base=$(git rev-parse "$merged^1")          # a merge commit
    elif [ "$commits" -gt 1 ] && ! git log -1 --format=%s "$merged" | grep -q "(#$number)"; then
      base=$(git rev-parse "$merged~$commits")   # rebase merge: n commits on the branch
    else
      base=$(git rev-parse "$merged^1")          # squash merge
    fi
    [ -z "$newest" ] && newest=$merged
    n=$((n + 1))
    printf 'pr%s\t%s\t%s\t%s\t%s\n' "$number" "$number" "$base" "$merged" "$title"
  done
  for i in $(seq 1 "$aa"); do
    printf 'aa%s\t-\t%s\t%s\t%s\n' "$i" "$newest" "$newest" "A/A: the newest merged commit against itself"
  done
  echo "select-prs: $n pull requests, $aa A/A pairs; skipped $skipped_files (only ignored files), $skipped_history (not on $branch's first-parent history)" >&2
}
