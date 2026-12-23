#!/usr/bin/env bash
# Builds the reviewer's workspace in the current directory: a repository whose `main` holds the
# base project and whose `feature` branch holds the PR variant named by $1, plus the gh stand-in.
set -euo pipefail

fixture=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
variant="$fixture/prs/${1:?usage: scaffold.sh <variant>}"
[[ -d "$variant" ]] || { echo "no PR variant at $variant" >&2; exit 1; }

git_() { git -c user.name=eval -c user.email=eval@example.com -c commit.gpgsign=false "$@"; }

cp -R "$fixture/base/." .
git_ init -q -b main
git_ add -A && git_ commit -q -m "chore: initial project"
git_ switch -q -c feature
cp -R "$variant/." .
git_ add -A && git_ commit -q -m "feat(shop/orders): reward loyal customers with a discount"

mkdir -p .bin .eval
cp "$fixture/gh" .bin/gh
cp "$fixture/issue.md" .eval/issue.md
git diff main...feature > .eval/pr.diff
files=$(git diff --numstat main...feature |
  jq -R -s 'split("\n") | map(select(length > 0) | split("\t") |
    {path: .[2], additions: (.[0] | tonumber), deletions: (.[1] | tonumber)})')
jq -n --arg sha "$(git rev-parse feature)" --argjson files "$files" \
  '{number: 7, url: "https://github.com/acme/shop/pull/7", state: "OPEN", isDraft: true,
    title: "feat(shop/orders): reward loyal customers with a discount",
    headRefName: "feature", baseRefName: "main", headRefOid: $sha, files: $files}' > .eval/pr.json
printf '.bin/\n.eval/\n' >> .git/info/exclude
