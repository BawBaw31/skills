#!/usr/bin/env bash
# Symlinks each skill and agent of this repository into ~/.claude, so a git pull updates them.
# An existing file or folder of the same name is left alone and reported.
set -euo pipefail

root=$(cd "$(dirname "$0")" && pwd)
claude=${CLAUDE_CONFIG_DIR:-$HOME/.claude}
mkdir -p "$claude/skills" "$claude/agents"

link() {
  local source=$1 target=$2
  if [[ -L "$target" && "$(readlink "$target")" == "$source" ]]; then
    echo "ok       $target"
  elif [[ -e "$target" || -L "$target" ]]; then
    echo "skipped  $target (already exists, move it away first)" >&2
  else
    ln -s "$source" "$target"
    echo "linked   $target"
  fi
}

for skill in "$root"/skills/*/; do
  skill=${skill%/}
  link "$skill" "$claude/skills/$(basename "$skill")"
done
for agent in "$root"/agents/*.md; do
  link "$agent" "$claude/agents/$(basename "$agent")"
done
