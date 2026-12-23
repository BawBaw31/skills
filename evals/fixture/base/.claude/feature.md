---
host: github.com
repo: acme/shop
label: ""
trunk: main
workdir: .
test: python3 -m unittest
test_filter: python3 -m unittest {filter}
commit_scope: "shop/<area>"
merge: --squash --delete-branch
---

# Context

- **Conventions**: `AGENTS.md`.
- **Test levels** (cheapest first): unit.
- **Example values**: `alice.martin@example.com`.
