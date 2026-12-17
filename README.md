# claude-skills

Personal Claude Code skills and agents.

## Install

```bash
git clone git@github.com:BawBaw31/claude-skills.git && ./claude-skills/install.sh
```

Each skill and agent is symlinked into `~/.claude`; `git pull` updates them. An existing entry of the same name is
never overwritten.

## Skills

### `/feature` — story → test-first PR → independent review

```
/feature <need>          frame a new story, then implement and review it
/feature #<issue>        challenge and rewrite an existing story, then implement and review it
/feature review <pr>     review only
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
