#!/usr/bin/env bash
# Usage: GH_HOST=<host> set-status.sh <project-owner> <project-number> <issue-url> <status>
# item-add is idempotent, so the issue is added to the project only if needed.
set -euo pipefail

owner=$1
number=$2
issue_url=$3
status=$4

project_id=$(gh project view "$number" --owner "$owner" --format json --jq .id)
read -r field_id option_id < <(
  gh project field-list "$number" --owner "$owner" --format json \
    --jq ".fields[] | select(.name==\"Status\") | .id + \" \" + (.options[] | select(.name==\"$status\") | .id)"
) || true
if [[ -z "${option_id:-}" ]]; then
  echo "Unknown status '$status' in project $owner/$number" >&2
  exit 1
fi

item_id=$(gh project item-add "$number" --owner "$owner" --url "$issue_url" --format json --jq .id)
gh project item-edit --id "$item_id" --project-id "$project_id" \
  --field-id "$field_id" --single-select-option-id "$option_id" > /dev/null
echo "$issue_url → $status"
