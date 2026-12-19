# jh3ady-development-agents

A Claude Code plugin with two subagents for implementation work. Each one
preloads a core of engineering skills and loads architecture skills on demand,
so the standards live in the skills and the agents stay thin.

## The agents

- `software-engineer` implements a task: it works test-first, keeps the change
  production-grade, and commits it, following the commit conventions, when the
  brief or the request asks for a commit. It receives a brief (a task, a plan
  excerpt, global constraints) and reports back.
- `code-reviewer` judges a change without touching it. Its `Edit`, `Write`
  and `NotebookEdit` tools are denied, and it preloads the testing skills to
  judge the tests, not to write them. Its read-only use of `Bash` is enforced
  by instruction only: the plugin ships no hook, so nothing technically stops
  a shell command from changing the repository.

Neither agent can dispatch further subagents.

## Preloaded cores

Both agents preload these skills:

- `jh3ady-pragmatism:pragmatism`
- `jh3ady-test-driven-development:test-driven-development`
- `jh3ady-testing-strategy:testing-strategy`
- `jh3ady-clean-code:clean-code`
- `jh3ady-simple-design:simple-design`
- `jh3ady-simplicity-principles:simplicity-principles`
- `jh3ady-solid-principles:solid-principles`
- `jh3ady-secure-coding:secure-coding`
- `jh3ady-refactoring:code-smells`

On top of that, `software-engineer` preloads
`jh3ady-commit-conventions:commit-conventions`.

Pragmatism is in both cores on purpose: it sizes the application of every other
skill to what the project actually needs. Code smells are in both cores so the
engineer spots them in its own refactor step and the reviewer in the diff.

The cores have a context cost: each dispatch starts with about 25,500 tokens
(`software-engineer`) or 24,000 tokens (`code-reviewer`) of preloaded skills
and instructions, measured as the first-turn input of the subagent minus that
of a baseline agent with no preloaded skills.

## Skills loaded on demand

An agent loads one of these only when the brief, the project instructions or the
code calls for it (for example ports and adapters, aggregates, or untested code
to change). With no signal, it loads nothing more.

- `jh3ady-hexagonal-architecture`
- `jh3ady-domain-driven-design`
- `jh3ady-modular-monolith`
- `jh3ady-cqrs`
- `jh3ady-event-sourcing`
- `jh3ady-legacy-code`
- `jh3ady-refactoring`
- `jh3ady-design-patterns`
- `jh3ady-dependency-injection`
- `jh3ady-markdown-conventions`
- `jh3ady-review-conventions` (reviewer)

## Required plugins

The manifest declares the plugins of the preloaded cores as dependencies.
Installing this plugin installs them automatically from the same marketplace
(see the
[plugins reference](https://code.claude.com/docs/en/plugins-reference) for
how dependencies behave). They are also active in your main session.

```bash
/plugin marketplace add jh3ady/claude-plugins
/plugin install jh3ady-development-agents@jh3ady-claude-plugins
```

The required plugins are:

- `jh3ady-clean-code`
- `jh3ady-commit-conventions`
- `jh3ady-pragmatism`
- `jh3ady-refactoring`
- `jh3ady-secure-coding`
- `jh3ady-simple-design`
- `jh3ady-simplicity-principles`
- `jh3ady-solid-principles`
- `jh3ady-test-driven-development`
- `jh3ady-testing-strategy`

## Recommended plugins

The plugins of the other skills loaded on demand are recommended, not
required, and are not installed automatically (`jh3ady-refactoring` is already
required for the code smells of both cores):

- `jh3ady-cqrs`
- `jh3ady-dependency-injection`
- `jh3ady-design-patterns`
- `jh3ady-domain-driven-design`
- `jh3ady-event-sourcing`
- `jh3ady-hexagonal-architecture`
- `jh3ady-legacy-code`
- `jh3ady-markdown-conventions`
- `jh3ady-modular-monolith`
- `jh3ady-review-conventions`

When one of them is absent, an agent that sees its signal proceeds without it
and names the skill after `missing:` on the `Skills` line of its report.

## Dispatching

Use the plugin-qualified subagent type:

- `subagent_type: jh3ady-development-agents:software-engineer`
- `subagent_type: jh3ady-development-agents:code-reviewer`

An `Agent type ... not found` error usually means a required plugin is disabled
or not installed: disabling a dependency disables this plugin.

## Precedence

When sources disagree, the agents follow this order:

1. The brief's own format wins for how to report.
2. A deviation declared in the project's `AGENTS.md`, `CLAUDE.md` or
   `CLAUDE.local.md` overrides the skills.
3. When the plan contradicts a loaded skill, the plan is obeyed and the
   contradiction is reported.

## Tests

Run the command from the repository root:

```bash
sh plugins/development-agents/tests/agents.test.sh [agent-name]
```

The script checks each agent definition against its contract: frontmatter
(name, model, a non-empty description, a valid color), exact preloaded
skills, disallowed tools, that every skill reference resolves to a skill in
this marketplace (its `SKILL.md` exists and its `name` matches), that the
startup check lists exactly the preloaded skills, and that the manifest
dependencies are exactly the plugins of the preloaded skills, all present in
this marketplace. It needs `jq`.

## Composability

It stays generic on purpose: compose it with your own conventions in your own
`CLAUDE.md` or a higher-priority skill.
