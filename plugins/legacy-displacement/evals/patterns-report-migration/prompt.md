---
max_turns: 4
runs: 3
allowed_tools: [Read, Glob, Grep, Skill]
plugins: ["../..", "../../../legacy-code", "../../../modular-monolith"]
---

The nightly finance report reads directly from the tables of six legacy subsystems, so nobody dares change those schemas. How do we move the report off them?
