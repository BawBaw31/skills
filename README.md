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

To work on the plugin from a clone: `claude --plugin-dir <path-to-clone>/plugins/baw`.

## Skills

### `/baw:feature` — story → test-first PR → independent review

```
/baw:feature <need>          frame a new story, then implement and review it
/baw:feature #<issue>        challenge and rewrite an existing story, then implement and review it
/baw:feature review <pr>     review only
```

1. **Story** (in the session): gathers context, asks the business rules one question at a time, drafts a story with
   Given/When/Then examples ([format](plugins/baw/skills/feature/story.md)), publishes it as an issue after your approval.
2. **Implement** (agent `feature-implementer`, own worktree): red → green tests at the cheapest level, small
   Conventional Commits, draft PR with its proofs ([format](plugins/baw/skills/feature/pr.md)).
3. **Review** (agent `feature-reviewer`, fresh context): story coverage, bugs, repository rules, posted as inline PR
   comments; one fix round by the implementer. You merge.

Works on any GitHub or GitHub Enterprise repository. Project specifics (host, label, test commands, project board,
conventions) live in a per-repository config, created with you on first use: see
[`plugins/baw/skills/feature/config.md`](plugins/baw/skills/feature/config.md).

Needs `gh` authenticated on the repository's host (`project` scope if you use a board).

## Evals

`evals/` tests the `feature-reviewer` agent with `claude plugin eval`. It sits outside `plugins/baw/`, so it is not
installed with the plugin; each case loads the plugin with `plugins: ["../../plugins/baw"]`. Each case hands it the same story and a PR whose
tests all pass: a correct one, and four with a seeded defect (an off-by-one on the threshold, cancelled orders counted,
a missing cap, rule labels in test names). A case passes when the reviewer posts a review whose inline comment lands
on the defect as **Blocking**, or posts no Blocking comment on the correct PR, and an LLM judge agrees it named the
defect.

```
claude plugin eval . --scaffold --allow-tools Bash --no-publish --ablation none
```

About $0.16 and 30 s a run; 5 cases × 3 runs by default (`--runs 1` for a quick check, `--case review-clean` for one).

The fixture is in `evals/fixture/`: the base project, the story, one folder per PR variant under `prs/`, and the
`scaffold.sh` that builds each case's repository. GitHub is a stand-in (`fixture/gh`) that serves the story and the
diff, and writes the posted review to `.eval/review.txt` (`path:line:severity`) for the graders. The case prompt tells
the reviewer to call it by its path: the eval does not let a case change `PATH`. The real `gh` is not authenticated in
the eval sandbox, so a stray call fails without reaching GitHub.

To add a case: a PR variant under `evals/fixture/prs/<variant>/` (only the files it changes), and a
`evals/review-<case>/` with a `scaffold.sh` calling the fixture's with that variant and a `case.yaml` with its graders and the same `plugins` line.
