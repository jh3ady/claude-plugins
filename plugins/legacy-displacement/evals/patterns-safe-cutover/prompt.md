---
max_turns: 4
runs: 3
allowed_tools: [Read, Glob, Grep, Skill]
plugins: ["../..", "../../../legacy-code", "../../../modular-monolith"]
---

We rebuilt the pricing engine. How do we switch from the old one safely, comparing results before moving traffic?
