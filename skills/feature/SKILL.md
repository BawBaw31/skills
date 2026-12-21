---
name: feature
description: "Feature flow for any GitHub repository: frame a story with the user (or challenge and rewrite an existing one) and publish it as an issue, have an implementer agent build it test-first and open a draft PR, then have a fresh reviewer agent review that PR. Manual invocation only: /baw:feature [<need> | #<issue> | review <pr>]."
disable-model-invocation: true
---

# Feature

Three phases, two human gates: the user approves the story, and the user merges. Everything runs from the target
repository's checkout, driven by its **project config** (see [`config.md`](config.md)).

Entry points:

- `/baw:feature <need>` → phase 1, then 2, then 3.
- `/baw:feature #<issue>` → the story exists: phase 1 challenges and rewrites it, then 2, then 3.
- `/baw:feature review <pr>` → phase 3 only.

## Phase 0 — Load the project config

Find the config as [`config.md`](config.md) describes (repository file first, then the personal one keyed by the
`origin` remote). If none exists, bootstrap one with the user as described there, and save it before going on.

From here on, `<host>`, `<repo>`, `<label>`, `<trunk>`, `<workdir>`, `<test>`, `<test-filter>`, `<merge>` and the
board are the config's values. Always prefix `gh` with `GH_HOST=<host>`. Drop `--label <label>` when no label is set,
and every board step when no board is set.

## Phase 1 — Frame the story (this session)

Starting from an existing issue, read it first with its comments (`gh issue view <n> --repo <repo> --comments`),
then restate the need and its rules in your own words, in a few lines, and have the user confirm or correct that
understanding before anything else. The issue is an input to question, not a spec to trust.

1. **Gather before asking.** Read the area's README, its entry points (routes, handlers, jobs), the decision records
   that constrain it, the conventions the config's **Context** lists, and related issues and PRs
   (`gh search issues --repo <repo> "<keywords>"`, same with `prs`). When the config names a data source, use it
   (read-only, aggregates only) to measure the cases the rules will name.
2. **Ask, one question at a time,** with `AskUserQuestion` and one recommended answer: the consumer and persona, the
   problem today, each business rule, each edge case that applies. Never guess a business rule. Stop asking when
   every rule has its examples. For an existing issue, challenge it: an ambiguous term, a rule without an example, an
   example the code or the data contradicts, a missing edge case, a story too big for one PR.
3. **Draft** in the scratchpad (`story-<feature>.md`) following [`story.md`](story.md), rewriting an existing issue
   from scratch rather than patching it. Show it, iterate. For an existing issue, list in a few bullets what changed
   from the original (rule added, clarified, dropped) so the user can check nothing was lost.
4. **Gate**: create nothing without the user's explicit approval. In the same question, ask the integration mode,
   recommending **Show** (Ask only for an uncertain approach or a cross-team impact).
5. **Publish**, creating the issue or replacing the existing one's title and body (GitHub keeps the edit history):
   ```bash
   GH_HOST=<host> gh issue create --repo <repo> --label <label> \
     --title "<title>" --body-file <scratchpad>/story-<feature>.md
   # or, for an existing issue:
   GH_HOST=<host> gh issue edit <n> --repo <repo> \
     --title "<title>" --body-file <scratchpad>/story-<feature>.md
   GH_HOST=<host> bash ${CLAUDE_SKILL_DIR}/scripts/set-status.sh \
     <board-owner> <board-number> <issue-url> "<ready-status>"
   ```
   On a missing-scope error, ask the user to run `! gh auth refresh -h <host> -s project`, then retry.

## Phase 2 — Implement (agent `feature-implementer`)

Launch it with the `Agent` tool: `subagent_type: "baw:feature-implementer"`, `isolation: "worktree"`. The prompt carries
only the issue URL, the integration mode and the config's path — the issue is the whole brief. Tell the user it is
running, then wait for its notification; never predict its result.

When it reports, check it returned a PR URL and the red → green proof. If it stopped on a question, ask the user and
send the answer back with `SendMessage` to the same agent.

## Phase 3 — Review (agent `feature-reviewer`)

Launch a **new** agent: `subagent_type: "baw:feature-reviewer"`, prompt = the PR URL, the issue URL and the config's path,
nothing else — no summary of the implementation, so its reading is not anchored on the implementer's.

When it reports:

- **Blocking findings** → `SendMessage` them to the implementer (one round, it pushes fixes and replies on each
  comment). A finding the implementer disputes goes to the user, not to a second round.
- **None left** → mark the PR ready: `GH_HOST=<host> gh pr ready <pr> --repo <repo>`.

## Hand-off

End with, in a few lines: the PR link, the mode, the findings fixed and those left to the user, and the merge command
`GH_HOST=<host> gh pr merge <pr> --repo <repo> <merge>`. Never merge. For Show, remind the user to share the link with
the team.
