# PR format

Title: a Conventional Commit header, `feat(<commit_scope>): <outcome>`.

Body, in English. The visible part fits one screen; everything else goes under `<details>`.

```markdown
🎯 Closes #<issue> — **<what changes for the consumer, one sentence>.**

### 📏 Rules → tests

| Rule | Test | Level |
|------|------|-------|
| **<the rule, restated as in the story>** | ✅ _<test display name>_ | unit |
| **<another rule>** | ⚠️ _no test — <why>_ | — |

👀 **Look at**
- `path/to/file` — _the 1–3 places where a review pays: a non-obvious choice, a risk, a deviation from the story (with its reason)._

### 🧪 Proofs

- [x] 🔴→🟢 **The new tests fail without the change and pass with it** — `<test class>` _3 failed → 3 passed_
- [x] 💻 **`<test>` passes locally on every commit** — `abc1234` _412 passed_ · `def5678` _415 passed_

<details><summary>🔌 <b>Route & payloads</b></summary>

`POST /…` — request / responses (success and each error status), trimmed to the fields the change touches.

</details>
<details><summary>🧠 <b>Decisions</b></summary>

- **<choice>** — _over <rejected alternative>, because <reason>._

</details>
```

Keep the blank line after each `<summary>` and before each `</details>`: without it GitHub does not render the markdown inside.

## Rules of writing

- Every claim points at its evidence: a test name, a command and its result line. Never "tested locally".
- A proof is ticked only with its evidence on the same line; one not yet obtained stays unticked, with the reason when
  there is one. Never remove an item to hide it.
- A failure outside the diff is written down (test class + result), never hidden.
- Drop a `<details>` block that does not apply (no route for a library change); add a `🗄️ <b>Migration</b>` one (the
  migration excerpt) when there is one.
- The body holds the template's sections and nothing else: no list of commits, no list of changed files, no
  summary of the diff — GitHub already shows them.
- No production data in payloads.
- Never refer to a rule by a number or label (R1…): restate it.
- Level is one of the config's test levels (`unit`, `acceptance`, `integration`, `e2e` by default); a level above the
  cheapest one that could cover the rule says why in **Decisions**.
