# Development agents plugin: design

- Date: 2026-12-19
- Status: approved (design and spec), implemented
- Author: Jean-Denis VIDOT

## Context and goal

The `jh3ady-claude-plugins` marketplace ships a family of engineering
skills (TDD, testing strategy, clean code, SOLID, simplicity, simple
design, pragmatism, secure coding, the architecture skills, refactoring,
legacy code, design patterns, commit and review conventions). The main
session loads them when their descriptions trigger.

Subagents do not benefit from them. When a plan runs in
subagent-driven mode (superpowers `subagent-driven-development`), the
controller dispatches the implementer, the task reviewer, the re-reviewer,
the final whole-branch reviewer and its fix subagent as `general-purpose`
agents. A subagent starts with a fresh context: it sees only its brief,
not the skills the main session loaded. Asking it in the brief to load
skills is probabilistic, and the brief is written by a controller that
does not know these skills exist.

Goal: ship two agents whose definitions guarantee that the work done in
subagents follows these standards, by preloading the universal skills
and loading the context-dependent ones from what the project shows.

## Scope

One new plugin, `development-agents` (published as
`jh3ady-development-agents`), bundling two agents and no skill, command or
hook:

- `software-engineer`: writes code. Superpowers dispatches it as the
  implementer and as the final-review fix subagent.
- `code-reviewer`: judges a diff, read-only. Superpowers dispatches it as
  the task reviewer, the re-reviewer and the final whole-branch reviewer.

Companion changes live in the `agents-config` repository and are listed
at the end of this document; they are implemented there, not here.

### Non-goals

- No replacement of the superpowers briefs. The brief carries the task,
  the report format and the status contract; the agent carries the
  engineering standards. When they disagree on format, the brief wins.
- No new engineering content. The agents point at existing skills; they
  never restate a rule a skill owns.
- No dependency on superpowers. The agents must also work when invoked
  directly or from another workflow.
- No change to `qa-engineer`, which keeps owning group-level and
  plan-level checks.

### Anti-goals

- An agent that applies DDD, CQRS or event sourcing to a CRUD project
  because the skill was loaded. This is a failure even if the code is
  correct.
- An agent whose preloaded context is so large that it degrades the task
  it was dispatched for.
- A reviewer that edits code.

## Approaches

| Approach | Trade-off | Verdict |
| --- | --- | --- |
| A. Two agents: implementer and reviewer | Two distinct postures (write test-first, judge read-only), each with its own preloaded set and tool restrictions | Chosen |
| B. One agent for every role, role taken from the brief | One file to maintain, but the reviewer preloads writing-only skills and nothing enforces read-only at the tool level | Rejected |
| C. One agent per superpowers role (implementer, task reviewer, re-reviewer, final reviewer) | The three review roles share the same standards and differ only by the brief superpowers already provides; four agents duplicate the same content | Rejected |

Distribution: a plugin in the public marketplace, chosen over a local
agent in `agents-config`. The agents consume the marketplace skills, so
they are versioned and published with them. A consequence: plugin agents
are namespaced (`jh3ady-development-agents:software-engineer`) and cannot
override the built-in `general-purpose`, so the superpowers integration
goes through an explicit instruction in the user's `AGENTS.md` (see
companion changes). This is deliberate: research and exploration
dispatches keep using `general-purpose` without the preloaded context.

## Design

### Loading model

Claude Code agent definitions accept a `skills` frontmatter field. The
full content of each listed skill is injected into the agent's context at
startup (up to 32 names); a missing or disabled skill is skipped with only
a debug-log warning. The agent keeps the Skill tool and can load any other
skill during its run.

Each agent therefore has two tiers:

1. **Preloaded core**: skills that apply to any code in any project,
   whatever its architecture. Listed in `skills`.
2. **On demand**: skills whose relevance depends on the project. The
   agent body lists them with the signals that call for each, and the
   agent loads them with the Skill tool before writing or judging code.

### Preloaded core

| Skill | `software-engineer` | `code-reviewer` |
| --- | --- | --- |
| `jh3ady-pragmatism:pragmatism` | yes | yes |
| `jh3ady-test-driven-development:test-driven-development` | yes | yes |
| `jh3ady-testing-strategy:testing-strategy` | yes | yes |
| `jh3ady-clean-code:clean-code` | yes | yes |
| `jh3ady-simple-design:simple-design` | yes | yes |
| `jh3ady-simplicity-principles:simplicity-principles` | yes | yes |
| `jh3ady-solid-principles:solid-principles` | yes | yes |
| `jh3ady-secure-coding:secure-coding` | yes | yes |
| `jh3ady-commit-conventions:commit-conventions` | yes | no |
| `jh3ady-refactoring:code-smells` | yes | yes |

Rationale:

- `pragmatism` is in both cores on purpose: it is what stops the
  on-demand architecture skills from being applied beyond what the
  project needs (first anti-goal).
- The reviewer preloads the TDD and testing skills to judge the tests,
  not to write them.
- The implementer commits, so it preloads the commit conventions; the
  reviewer never commits.
- `code-smells` is in both cores: the implementer needs it to spot smells
  in the refactor step of every TDD cycle, not only on refactoring tasks;
  the refactoring method and catalog stay on demand.
- `review-conventions` (Conventional Comments) is on demand for the
  reviewer, not preloaded: superpowers reviewers return verdicts in the
  format their brief prescribes, and Conventional Comments only apply
  when a review is posted on a pull request or merge request. My call.

### On-demand skills and their signals

The agent decides from three sources, read before any code is written
or judged, in this order of precedence:

1. The brief (task, plan excerpt, global constraints).
2. The project's `AGENTS.md` / `CLAUDE.md` / `CLAUDE.local.md`, where
   deviations from the default standards are declared. A declared
   deviation overrides the skills.
3. The code: directory layout, existing patterns, dependencies.

| Signal | Skill to load |
| --- | --- |
| Ports, adapters, a `Domain`/`Application`/`Infrastructure` split, or a use case to add behind a port | `jh3ady-hexagonal-architecture:hexagonal-architecture` |
| Aggregates, entities, value objects, domain events, repositories | `jh3ady-domain-driven-design:ddd-tactical-design` |
| Bounded contexts, context maps, a new module boundary | `jh3ady-domain-driven-design:ddd-strategic-design`, `jh3ady-modular-monolith:modular-monolith` |
| Command and query handlers, read models, projections | `jh3ady-cqrs:cqrs` |
| An event store, event streams, rehydration from events | `jh3ady-event-sourcing:event-sourcing` |
| Changing code that has no tests around it | `jh3ady-legacy-code:legacy-code-changes`, then `legacy-dependency-breaking` if a dependency blocks the test |
| A refactoring task, or a design smell to resolve | `jh3ady-refactoring:refactoring-method`, `jh3ady-refactoring:refactoring-catalog` |
| A point of variation the task must introduce | `jh3ady-design-patterns:design-patterns` |
| Object construction and wiring | `jh3ady-dependency-injection:dependency-injection` |
| Markdown files to write or edit | `jh3ady-markdown-conventions:markdown-conventions` |
| Review to post on a pull request or merge request (reviewer) | `jh3ady-review-conventions:review-conventions` |

A signal justifies loading a skill, not applying everything it contains:
`pragmatism` sizes the application to the project. When no signal is
present, the agent loads nothing more.

### Brief or plan contradicting a loaded skill

When the brief or the plan mandates a practice a loaded skill advises
against (testing a value object directly, mocking an internal class, an
abstraction with no current need), the agents obey and report it; they
neither block nor comply silently. Decided by the author.

- `software-engineer` follows the plan, returns `DONE_WITH_CONCERNS` (or
  the equivalent the brief defines), and names the contradicted skill and
  rule in its concerns.
- `code-reviewer` raises a finding labeled plan-mandated, naming the
  skill and rule, with the severity the defect would have on its own. The
  dispatcher arbitrates; superpowers already routes plan-mandated
  findings to the controller, who rules with the spec as the binding
  authority.

A deviation declared in the project's `AGENTS.md` / `CLAUDE.md` is not a
contradiction: it overrides the skill and is neither flagged nor raised.

### Traceability

Both agents end their report with a `Skills` line: the on-demand skills
loaded and the signal behind each, or `none`. When a work is dispatched
by superpowers, this line goes in the implementer's report file and in
the reviewer's returned verdict, without changing the status contract
the brief prescribes. The reviewer may flag a skill the implementer
should have loaded, or an architecture applied without a signal.

### Missing skills

A preloaded skill that is not installed is skipped silently by Claude
Code. Each agent body therefore lists its core and instructs the agent,
at startup, to check that each core skill is present in its context. If
one is missing, the agent proceeds and never fails the task for it; it
names the missing skill on the `Skills` line (see Traceability), never at
the top of the report, because superpowers briefs require reports to open
directly on the status or the first verdict. My call. The plugin README
lists the required plugins.

### Agent definitions

Both agents:

- `model: inherit`. The dispatcher chooses the model; superpowers sets
  it per task.
- Disallow the Agent tool. Superpowers forbids subagents from dispatching
  subagents; the tool restriction enforces it instead of relying on the
  brief.
- Body structure, matching the existing `qa-engineer` agent: role,
  "When to invoke" with worked scenarios, how to read the context,
  on-demand skill table, precedence rules, escalation, report
  additions.
- Descriptions scoped to delegated work: implementing one defined task
  from a plan or brief, or reviewing one defined diff. They must not
  trigger on ordinary coding in the main session, so the main session
  does not start delegating routine work on its own, and they must not
  compete with `general-purpose` for research or exploration. Invocation
  is explicit: the user's `AGENTS.md` instruction, a workflow brief, or a
  direct request. They do not name superpowers as a prerequisite. My
  call.

`software-engineer`:

- All tools except Agent.
- Works test-first per the preloaded TDD skill, applies the feedback
  loop the brief or the project prescribes (targeted checks per task).
- Escalates (status `BLOCKED` / `NEEDS_CONTEXT` when the brief defines
  them) instead of choosing an architecture the brief leaves open.

`code-reviewer`:

- Disallows Agent, Edit, Write and NotebookEdit: read-only on the
  working tree at the tool level. Bash stays available for read-only git
  commands and, when the brief asks for it, running tests.
- Judges against the preloaded standards and the on-demand skills the
  diff's signals call for, ranks findings by severity, and separates a
  defect introduced by the change from a pre-existing one.

### Packaging

- `plugins/development-agents/` with `.claude-plugin/plugin.json`
  (`jh3ady-development-agents`, version `0.1.0`, MIT, keywords),
  `agents/software-engineer.md`, `agents/code-reviewer.md`, `README.md`,
  `LICENSE`.
- An entry in `.claude-plugin/marketplace.json` and in the root
  `README.md` plugin list.

## Verification

The agents are prompt artifacts; there is no code to drive test-first.
Verification is a live check, recorded in the implementation report:

1. Spike before writing the bodies: a minimal plugin agent with one
   plugin skill in `skills`, dispatched once, asked to quote the first
   heading of that skill. This settles the two undocumented points:
   whether `skills` is honoured in a plugin agent, and the exact naming
   form (`plugin-name:skill-name` expected). If `skills` is not honoured
   in plugin agents, stop and report: the distribution choice must be
   revisited.
2. `plugin-dev:plugin-validator` on the finished plugin.
3. Dispatch each agent once on a small real task in a scratch
   repository: the implementer reports its loaded core and a `Skills`
   line; the reviewer refuses to edit and returns ranked findings.
4. Measure the startup context of each agent (tokens used by the
   preloaded core) and report it. The `SKILL.md` sizes suggest about
   15,000 to 18,000 tokens per agent. If it exceeds about 40,000 tokens,
   report it before release with the heaviest skills named.

## Companion changes in `agents-config`

Implemented in the `agents-config` repository, after this plugin is
released:

1. Enable `jh3ady-development-agents@jh3ady-claude-plugins` in
   `claude/settings.json`.
2. In `claude/AGENTS.md`, Superpowers section: in subagent-driven
   execution, dispatch implementers and fix subagents with
   `subagent_type: jh3ady-development-agents:software-engineer`, and task
   reviewers, re-reviewers and the final reviewer with
   `jh3ady-development-agents:code-reviewer`, instead of
   `general-purpose`.
3. The `PostToolUse` hook that redirects `superpowers:test-driven-development`
   to the jh3ady TDD skill: skip it when the hook input's `agent_type` is
   one of the two agents, which already preload that skill. It stays
   active in the main session and in every other subagent.
4. Update the repository's inventory and journal documentation.

## Left to the builder

- Wording of the agent descriptions and bodies, within the structure
  above.
- Whether `plugin.json` can declare dependencies on the skill plugins;
  if it can, declare them, otherwise the README list is enough.
- The scratch repository and task used for the live check.
