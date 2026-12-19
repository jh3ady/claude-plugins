---
max_turns: 4
runs: 3
allowed_tools: [Read, Glob, Grep, Skill]
plugins: ["../..", "../../../legacy-code", "../../../modular-monolith"]
---

Orders still reach the legacy mainframe through a message queue. We want the new order service to handle some of them without the mainframe noticing. How do we route them?
