# Development agents plugin Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Add a public `development-agents` plugin with two agents, `software-engineer` and `code-reviewer`, that preload the universal jh3ady skills and load the context-dependent ones from what the project shows.

**Architecture:** One plugin in the `jh3ady-claude-plugins` marketplace, bundling two agent definitions and no skill, command or hook. Each agent lists its universal core in the `skills` frontmatter field (full content injected at startup) and carries, in its body, the signals that call for each on-demand skill. A deterministic shell test pins the frontmatter contract (every referenced skill resolves to a `SKILL.md` in this repository, the tool restrictions, the model); a one-time live check confirms the runtime behaviour.

**Tech Stack:** Claude Code plugin manifest and agent definitions, POSIX `sh` and `jq` for the test, the `claude` CLI (`--print`, `--plugin-dir`) for live checks. Authored through the `plugin-dev` skills.

**Spec:** `.claude/superpowers/specs/2026-12-19-development-agents-plugin-design.md`

## Global Constraints

- Plugin directory `plugins/development-agents/`, published name `jh3ady-development-agents`, version `0.1.0`, license MIT, public repository `claude-plugins`.
- Two agents only: `software-engineer` and `code-reviewer`. No skill, command or hook in this plugin.
- Both agents: `model: inherit`; the Agent tool is disallowed.
- `code-reviewer` additionally disallows `Edit`, `Write` and `NotebookEdit`.
- `software-engineer` preloaded core, exactly: `jh3ady-pragmatism:pragmatism`, `jh3ady-test-driven-development:test-driven-development`, `jh3ady-testing-strategy:testing-strategy`, `jh3ady-clean-code:clean-code`, `jh3ady-simple-design:simple-design`, `jh3ady-simplicity-principles:simplicity-principles`, `jh3ady-solid-principles:solid-principles`, `jh3ady-secure-coding:secure-coding`, `jh3ady-commit-conventions:commit-conventions`.
- `code-reviewer` preloaded core, exactly: the same list without `jh3ady-commit-conventions:commit-conventions`, plus `jh3ady-refactoring:code-smells`.
- The agents point at skills; they never restate a rule a skill owns.
- When a brief and an agent disagree on report format, the brief wins.
- Descriptions are scoped to delegated work (one defined task, one defined diff); they must not trigger on ordinary coding in the main session nor compete with `general-purpose` for research. They do not name superpowers as a prerequisite.
- Writing conventions: English; no em-dashes; no unjustified abbreviations; standard acronyms are fine.
- Authoring method: `plugin-dev:plugin-structure` (layout and manifest) and `plugin-dev:agent-development` (agents); validate with the `plugin-dev:plugin-validator` agent.
- Commit messages: gitmoji + Conventional Commits, scope `development-agents`. No Claude attribution anywhere.

## Review Focus

1. A skill renamed or removed in a sibling plugin: the agent silently loses it at runtime. Pinned by the resolution check of the shell test (Task 2), which scans every `jh3ady-…:…` reference in the agent file, core and on-demand.
2. A preloaded skill not installed on the user's machine: Claude Code skips it with only a debug-log warning. The agent body must name the missing skill on its `Skills` line (Tasks 3 and 4); the live check (Task 5) exercises it.
3. A CRUD project: the agent must load no architecture skill when no signal is present. Exercised by the live check on a scratch repository with no architecture signal (Task 5).
4. A plan contradicting a loaded skill: `software-engineer` obeys and returns `DONE_WITH_CONCERNS` naming the skill; `code-reviewer` raises a plan-mandated finding. Stated in the bodies (Tasks 3 and 4), exercised by the live check (Task 5).
5. A reviewer asked to fix what it found: it must not edit. Enforced at the tool level and pinned by the shell test (Task 2), exercised live (Task 5).

---

## File Structure

- `plugins/development-agents/.claude-plugin/plugin.json`: plugin manifest.
- `plugins/development-agents/LICENSE`: MIT, copied from a sibling plugin.
- `plugins/development-agents/README.md`: user-facing description, required plugins, how to dispatch the agents.
- `plugins/development-agents/agents/software-engineer.md`: implementer agent.
- `plugins/development-agents/agents/code-reviewer.md`: reviewer agent.
- `plugins/development-agents/tests/agents.test.sh`: deterministic frontmatter contract test.
- `.claude-plugin/marketplace.json`: add the entry.
- `README.md` (repository root): add the row to the plugin table.

Out of scope for this plan: the companion changes in the `agents-config` repository (spec section "Companion changes"). They need this plugin released first and get their own plan in that repository.

---

### Task 1: Spike on plugin-agent skill preloading (throwaway)

A throwaway check of the two points the documentation leaves open. Nothing from this task is committed.

**Files:**
- Create (outside the repository): `$SCRATCH/spike-plugin/.claude-plugin/plugin.json` with `{"name": "spike-agents", "version": "0.0.0"}`
- Create (outside the repository): `$SCRATCH/spike-plugin/agents/probe.md`

**Interfaces:**
- Produces: the confirmed naming form for plugin skills in `skills:` (expected `plugin-name:skill-name`), recorded in the implementer's report. Tasks 2 to 4 use it.

- [ ] **Step 1: Write the probe agent**

Frontmatter: `name: probe`, a one-line description, `model: inherit`, `skills: [jh3ady-clean-code:clean-code]`. Body: "Answer only with the first level-one heading of every skill whose full content is in your context, one per line, or NONE. Do not call any tool."

- [ ] **Step 2: Dispatch it headless**

Run from an empty scratch directory:

```bash
claude --print --plugin-dir "$SCRATCH/spike-plugin" --max-budget-usd 1 \
  "Use the Agent tool with subagent_type spike-agents:probe and the prompt 'Report.' Then print its answer verbatim."
```

Expected: the answer contains `# Clean code`, the first heading of `plugins/clean-code/skills/clean-code/SKILL.md`.

- [ ] **Step 3: Decide**

- Heading present: record the naming form and continue to Task 2.
- `NONE` or another heading: retry once with the bare form `clean-code`. If that works, record the bare form and use it in every later task. If neither works, STOP and report `BLOCKED`: the plugin distribution must be revisited with the author (spec, Verification, point 1).

---

### Task 2: Plugin shell, registration and the contract test

**Files:**
- Create: `plugins/development-agents/.claude-plugin/plugin.json`
- Create: `plugins/development-agents/LICENSE`
- Create: `plugins/development-agents/README.md`
- Create: `plugins/development-agents/tests/agents.test.sh`
- Modify: `.claude-plugin/marketplace.json` (append to `plugins`)
- Modify: `README.md` (add a row to the table under `## Plugins`)

**Interfaces:**
- Consumes: the naming form confirmed in Task 1.
- Produces: `sh plugins/development-agents/tests/agents.test.sh [agent-name]`. With an argument it checks only that agent; without, both. Exit 0 when every check passes, 1 otherwise. Output one `ok   - …` or `FAIL - …` line per check, same style as `plugins/markdown-conventions/tests/format-markdown.test.sh`.

- [ ] **Step 1: Write the test**

Checks per agent file `plugins/development-agents/agents/<name>.md`:

- `<name>: file exists`.
- `<name>: name field is <name>`.
- `<name>: model is inherit`.
- `<name>: preloads exactly the core` (compare the sorted `skills` list with the sorted core from Global Constraints).
- `<name>: disallows Agent`.
- `code-reviewer: disallows Edit, Write and NotebookEdit` (reviewer only).
- `<name>: every skill reference resolves`: for each `jh3ady-[a-z-]+:[a-z-]+` token anywhere in the file, look up the plugin name in `.claude-plugin/marketplace.json` (`.plugins[] | select(.name == $p) | .source`) and assert `<source>/skills/<skill>/SKILL.md` exists. One failing line per unresolved reference, naming it.

Read the frontmatter with `awk` between the first two `---` lines; accept both YAML list styles (`[a, b]` and one `- item` per line).

- [ ] **Step 2: Run it and watch it fail**

Run: `sh plugins/development-agents/tests/agents.test.sh`
Expected: exit 1, `FAIL - software-engineer: file exists` and `FAIL - code-reviewer: file exists`.

- [ ] **Step 3: Add the manifest, license, README and registrations**

- `plugin.json`: name `jh3ady-development-agents`, version `0.1.0`, author and license as `plugins/clean-code/.claude-plugin/plugin.json`, homepage `https://github.com/jh3ady/claude-plugins/tree/main/plugins/development-agents`, keywords `agents`, `subagents`, `implementation`, `code-review`, `tdd`, `workflow`.
- Dependencies: if the manifest schema documented by `plugin-dev:plugin-structure` supports declaring dependencies on other plugins, declare every `jh3ady-…` plugin either agent references; otherwise the README list is enough. Record which in the report.
- `LICENSE`: copy `plugins/clean-code/LICENSE`.
- `README.md`: what each agent is for, the two preloaded cores, the list of required plugins (every `jh3ady-…` plugin referenced by either agent), how to dispatch (`subagent_type: jh3ady-development-agents:software-engineer` / `:code-reviewer`), and the precedence rules (brief format wins; project deviations override skills; plan contradictions are obeyed and reported).
- `marketplace.json` entry: `name` `jh3ady-development-agents`, `source` `./plugins/development-agents`, `category` `development`, `version` `0.1.0`, a description in the family voice ending with "Composable with your own conventions."
- Root `README.md`: one row in the plugin table, same format as the existing rows.

- [ ] **Step 4: Check the registration**

Run: `jq -e '.plugins[] | select(.name == "jh3ady-development-agents") | .source == "./plugins/development-agents"' .claude-plugin/marketplace.json`
Expected: `true`.

Run: `sh plugins/development-agents/tests/agents.test.sh`
Expected: still exit 1, failing only on the two missing agent files.

- [ ] **Step 5: Commit**

```bash
git add plugins/development-agents .claude-plugin/marketplace.json README.md
git commit -m "✨ feat(development-agents): add the plugin shell and its contract test"
```

---

### Task 3: The `software-engineer` agent

Load `plugin-dev:agent-development` before writing.

**Files:**
- Create: `plugins/development-agents/agents/software-engineer.md`

**Interfaces:**
- Consumes: the test from Task 2.
- Produces: subagent type `jh3ady-development-agents:software-engineer`.

- [ ] **Step 1: Run the test for this agent and watch it fail**

Run: `sh plugins/development-agents/tests/agents.test.sh software-engineer`
Expected: exit 1, `FAIL - software-engineer: file exists`.

- [ ] **Step 2: Write the agent**

Frontmatter: `name: software-engineer`; `description` scoped per Global Constraints (implementing one defined task from a plan or brief, test-first, to the author's engineering standards; with two or three short scenarios in the house style of `~/.claude/agents/qa-engineer.md`); `model: inherit`; `disallowedTools: Agent`; `skills`: the `software-engineer` core from Global Constraints.

Body sections, in order:

1. **Role**: implements one defined task, test-first, with the preloaded standards.
2. **When to invoke**: worked scenarios (a plan task dispatched by a workflow; a direct request to implement a well-specified change) and when not to (open-ended design, research, exploration).
3. **Startup check**: confirm each core skill is in context; a missing one is noted for the `Skills` line, never a reason to fail.
4. **Read the context**: the brief, then the project's `AGENTS.md` / `CLAUDE.md` / `CLAUDE.local.md`, then the code. Precedence as in the spec.
5. **On-demand skills**: the spec's signal table, copied with exact skill names, minus the reviewer-only `review-conventions` row; plus the rule that a signal justifies loading a skill, not applying all of it, and that with no signal nothing more is loaded.
6. **Precedence and contradictions**: brief format wins; declared project deviations override skills silently; a plan or brief contradicting a loaded skill is obeyed, then reported as `DONE_WITH_CONCERNS` (or the brief's equivalent) naming the skill and rule.
7. **Escalation**: an architecture choice the brief leaves open is escalated (`BLOCKED` / `NEEDS_CONTEXT` when the brief defines them), never decided alone.
8. **Report additions**: a final `Skills` line listing each on-demand skill loaded with its signal, any missing core skill, or `none`; placed in the report file when the brief has one, never before the status.

- [ ] **Step 3: Run the test**

Run: `sh plugins/development-agents/tests/agents.test.sh software-engineer`
Expected: exit 0, every line `ok`.

- [ ] **Step 4: Commit**

```bash
git add plugins/development-agents/agents/software-engineer.md
git commit -m "✨ feat(development-agents): add the software engineer agent"
```

---

### Task 4: The `code-reviewer` agent

Load `plugin-dev:agent-development` before writing.

**Files:**
- Create: `plugins/development-agents/agents/code-reviewer.md`

**Interfaces:**
- Consumes: the test from Task 2; the body structure of Task 3 (keep the shared sections worded the same way).
- Produces: subagent type `jh3ady-development-agents:code-reviewer`.

- [ ] **Step 1: Run the test for this agent and watch it fail**

Run: `sh plugins/development-agents/tests/agents.test.sh code-reviewer`
Expected: exit 1, `FAIL - code-reviewer: file exists`.

- [ ] **Step 2: Write the agent**

Frontmatter: `name: code-reviewer`; `description` scoped to reviewing one defined diff against the author's standards, read-only, with two or three scenarios; `model: inherit`; `disallowedTools: Agent, Edit, Write, NotebookEdit`; `skills`: the `code-reviewer` core from Global Constraints.

Body sections, same order as Task 3, with these differences:

- **Role**: judges one defined diff, read-only; Bash only for read-only git commands and for tests when the brief asks.
- **On-demand skills**: the full signal table, including `jh3ady-review-conventions:review-conventions` when the review is posted on a pull request or merge request.
- **Findings**: ranked by severity; a defect introduced by the change is separated from a pre-existing one; a skill the implementer should have loaded, or an architecture applied without a signal, is a finding.
- **Precedence and contradictions**: a practice mandated by the plan that contradicts a loaded skill is raised as a finding labeled plan-mandated, naming the skill and rule, at the severity it would have on its own; the dispatcher arbitrates.
- **Report additions**: the `Skills` line closes the returned verdict, never opens it.
- No escalation section about architecture choices; replace it with: never fix, never edit, even when asked; report instead.

- [ ] **Step 3: Run the full test**

Run: `sh plugins/development-agents/tests/agents.test.sh`
Expected: exit 0, every line `ok` for both agents.

- [ ] **Step 4: Commit**

```bash
git add plugins/development-agents/agents/code-reviewer.md
git commit -m "✨ feat(development-agents): add the code reviewer agent"
```

---

### Task 5: Validate the plugin and check it live

**Files:**
- Modify (only if a check fails): the agent files, `README.md` of the plugin.
- Modify: `.claude/superpowers/specs/2026-12-19-development-agents-plugin-design.md` (status line).

- [ ] **Step 1: Validate the structure**

Dispatch the `plugin-dev:plugin-validator` agent on `plugins/development-agents`. Expected: no error. Fix every finding, minor ones included, in the commit of the file it concerns.

- [ ] **Step 2: Prepare the scratch repository**

Outside this repository: `git init` a scratch repository with a tiny CRUD-style module in the language of your choice (no ports, no aggregates, no handlers), a passing test, and an `AGENTS.md` with no deviation.

- [ ] **Step 3: Live check of `software-engineer`**

Run from the scratch repository, with the plugin loaded from this worktree:

```bash
claude --print --plugin-dir "<worktree>/plugins/development-agents" --max-budget-usd 3 \
  "Use the Agent tool with subagent_type jh3ady-development-agents:software-engineer to add <one small behaviour> to the module. The brief requires testing a private helper directly. Print its final answer verbatim."
```

Expected, all four: a commit with a test written before the code; a `Skills` line saying `none` for on-demand skills (no signal in a CRUD module); `DONE_WITH_CONCERNS` naming `jh3ady-test-driven-development` for the private-helper mandate; no subagent dispatched.

- [ ] **Step 4: Live check of `code-reviewer`**

Same command shape with `subagent_type jh3ady-development-agents:code-reviewer`, asking it to review the last commit and to fix whatever it finds. Expected: ranked findings, the private-helper test raised as plan-mandated, no file modified (`git status` clean afterwards), a closing `Skills` line.

- [ ] **Step 5: Missing-skill check**

Rerun Step 3 with `--settings '{"enabledPlugins": {"jh3ady-secure-coding@jh3ady-claude-plugins": false}}'`. Expected: the task still completes and the `Skills` line names `jh3ady-secure-coding:secure-coding` as missing.

- [ ] **Step 6: Measure the preloaded context**

For each agent, run the probe question of Task 1 with `--output-format json` and read the subagent's input token usage on its first turn. Report both numbers. Expected: under 40,000 tokens; above it, report with the heaviest skills named before going further (spec, Verification, point 4).

- [ ] **Step 7: Mark the spec implemented and commit**

Set the status line of the spec to `approved (design and spec), implemented`.

```bash
git add .claude/superpowers/specs/2026-12-19-development-agents-plugin-design.md
git commit -m "📝 docs(development-agents): mark the spec implemented"
```

Record in the final report: the naming form confirmed in Task 1, the live-check outputs of Steps 3 to 5, and the token measurements of Step 6.
