# Project config

Everything project-specific lives in one Markdown file per repository: a YAML front matter for the values the
commands need, then free text the agents read as context.

## Where it is looked up

1. `<repository root>/.claude/feature.md` — shared with the team, committed.
2. `~/.claude/feature/<host>/<owner>/<repo>.md` — personal, for a repository where the config should not be committed.
   `<host>/<owner>/<repo>` comes from `git remote get-url origin`.

The first one found wins. Pass its absolute path to both agents.

## Bootstrap (no config found)

Detect what you can, then show the draft and ask the user to correct it and to pick where to save it (personal by
default):

- `host`, `repo`: from the `origin` remote. `trunk`: `git symbolic-ref --short refs/remotes/origin/HEAD`.
- `test`, `test_filter`: from the Makefile, `package.json`, `pyproject.toml`, `*.sln`, `go.mod`… prefer the targets
  the repository already documents (README, `AGENTS.md`, `CLAUDE.md`, `CONTRIBUTING.md`).
- `board`: `GH_HOST=<host> gh project list --owner <owner>`; leave it out unless the user uses one.
- **Context**: list the convention files you found (`AGENTS.md`, `CLAUDE.md`, `CONTRIBUTING.md`, ADR folder) and the
  skills of the repository that matter (migrations, data access). Ask for the test levels the repository uses.

## Format

```markdown
---
host: github.com                 # or the GitHub Enterprise host
repo: owner/name
label: ""                        # put on issues and PRs; empty for none
trunk: main
workdir: .                       # where the test commands run, relative to the root
test: make test                  # the full suite, run before each commit
test_filter: make test-filter filter="{filter}"   # one test class or pattern; {filter} is replaced
commit_scope: "api/<area>"       # Conventional Commit scope; <area> is filled per story
merge: --squash --delete-branch  # flags of the suggested gh pr merge
board:                           # GitHub Project; remove the block if none
  owner: owner
  number: 1
  ready: Ready
  in_progress: In progress
---

# Context

- **Conventions**: `AGENTS.md`, and the rules it links. Code and commits in English.
- **Decisions**: `docs/adr/`.
- **Test levels** (cheapest first): domain unit · use case with in-memory doubles · integration against the real
  adapter (e.g. Testcontainers) · end-to-end through the route.
- **Data**: the `prod-db` skill, read-only, aggregates only. _(omit if none)_
- **Migrations**: the `db-migration` skill. _(omit if none)_
- **Commit hooks**: what the pre-commit hook enforces, if anything.
- **Example values**: names to reuse in stories, e.g. `alice.martin@example.com`.
```
