# Back office – Orders: reward loyal customers with a discount

🎯 **Why** — Customer care hands out loyalty discounts by hand, inconsistently. Loyal customers should get it automatically at checkout.

🧭 _orders · checkout total · back office_

### 📏 Rules

<details><summary><b>A customer with at least five paid orders gets 10% off the order total.</b></summary>

| Given | When | Then |
|-------|------|------|
| `alice.martin@example.com` has 5 paid orders | she checks out an order of `100.00` | total `90.00` |
| she has 4 paid orders | same | total `100.00` |
| she has 4 paid orders and 1 cancelled order | same | total `100.00` |

</details>
<details><summary><b>The loyalty discount never exceeds 20.00.</b></summary>

| Given | When | Then |
|-------|------|------|
| she has 6 paid orders | she checks out an order of `300.00` | total `280.00` |
| she has 5 paid orders | she checks out an order of `200.00` | total `180.00` |

</details>

🚫 **Out of scope** — _showing the discount on the invoice._
