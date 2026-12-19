---
max_turns: 4
runs: 3
allowed_tools: [Read, Glob, Grep, Skill]
plugins: ["../..", "../../../legacy-code", "../../../modular-monolith"]
---

The payments module of our modular monolith needs to become its own service. How do we extract it?
