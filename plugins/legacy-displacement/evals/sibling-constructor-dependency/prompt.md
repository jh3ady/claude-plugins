---
max_turns: 4
runs: 3
allowed_tools: [Read, Glob, Grep, Skill]
plugins: ["../..", "../../../legacy-code", "../../../modular-monolith"]
---

I cannot instantiate InvoiceCalculator in a test because its constructor opens a database connection. What can I do?
