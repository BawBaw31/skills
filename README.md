# skills

Personal agent skills, plus the subagents some of them use.

## Install

In Claude Code:

```
/plugin install baw --marketplace BawBaw31/skills
```

On Claude Code older than 2.1.275, use two steps:
`/plugin marketplace add BawBaw31/skills`, then `/plugin install baw@baw`.

Skills and agents are namespaced under the plugin: `/baw:feature`.

**Turn on auto-update** (recommended): `/plugin` → Marketplaces → `baw` → enable auto-update. Third-party
marketplaces are off by default, and every commit on `main` is a new version. Without it, run
`/plugin update baw@baw` to update.

To work on the plugin from a clone: `claude --plugin-dir <path-to-clone>`.

## Skills

### `/baw:feature` — story → test-first PR → independent review

```
/baw:feature <need>          frame a new story, then implement and review it
/baw:feature #<issue>        challenge and rewrite an existing story, then implement and review it
/baw:feature review <pr>     review only
```

1. **Story** (in the session): gathers context, asks the business rules one question at a time, drafts a story with
   Given/When/Then examples ([format](skills/feature/story.md)), publishes it as an issue after your approval.
2. **Implement** (agent `feature-implementer`, own worktree): red → green tests at the cheapest level, small
   Conventional Commits, draft PR with its proofs ([format](skills/feature/pr.md)).
3. **Review** (agent `feature-reviewer`, fresh context): story coverage, bugs, repository rules, posted as inline PR
   comments; one fix round by the implementer. You merge.

Works on any GitHub or GitHub Enterprise repository. Project specifics (host, label, test commands, project board,
conventions) live in a per-repository config, created with you on first use: see
[`skills/feature/config.md`](skills/feature/config.md).

Needs `gh` authenticated on the repository's host (`project` scope if you use a board).
