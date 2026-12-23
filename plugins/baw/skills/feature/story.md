# Story format

Title: `<Consumer> – <Feature>: <outcome>` (e.g. `Back office – Orders: list only the open orders of a customer`).

Body, in English, ~15 lines. Drop a section that has nothing to say.

```markdown
🎯 **Why** — 1–2 sentences: who needs it (persona behind the consumer), what hurts today, the measured impact if any.

🧭 _<area or bounded context> · <route or event touched> · <consumer>_

### 📏 Rules

<details><summary><b>Only open orders are listed for their customer.</b></summary>

| Given | When | Then |
|-------|------|------|
| `order1` open, `order2` closed | the back office lists the orders of `alice.martin@example.com` | `200` · [`order1`] |
| no order | same | `200` · `[]` |

</details>
<details><summary><b><Next rule, as a full sentence.></b></summary>

| Given | When | Then |
|-------|------|------|
| … | … | … |

</details>

🚫 **Out of scope** — _what a reader could expect and won't get._

✅ **Decided**
- _<question>_ → **<answer>**
```

Keep the blank line after each `<summary>` and before each `</details>`: without it GitHub does not render the table.

## Rules of writing

- A rule is a full sentence stating the behaviour: reading only the folded rules tells you what the system does; its examples stay folded under it.
- Never number or label rules (no R1, R2…): wherever a rule is referred to, restate it in words.
- Examples are observable from outside the system: status, field values, error text, emitted event, stored row. Never a class, handler or SQL.
- Same named records across examples (`order1`, `alice.martin@example.com`, or the config's example values); no letters, no legend.
- One full payload at most, under `<details>`; the other examples show only the fields their rule is about.
- For each rule, cover the edge cases that apply: no data, a tie, a null, an orphan, invalid input (status + error text), a double send, a caller without access.
- More than ~5 rules or two bounded contexts: propose a split into several stories.
