# Legacy displacement plugin Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Ship a `legacy-displacement` plugin bundling two sourced, pragmatic skills (`legacy-displacement-method`, `legacy-displacement-patterns`), proven to trigger on the right requests by an eval suite, and register it in the marketplace and settings.

**Architecture:** Mirror `plugins/legacy-code`: a manifest, a lean `SKILL.md` per skill, depth in `references/` (one file for the method skill, three intent files for the catalogue skill). Triggering is test-driven with `claude plugin eval`: routing cases are written and seen failing before each `SKILL.md` exists. All content comes from the research notes, never from memory.

**Tech Stack:** Markdown skills with YAML frontmatter, JSON manifests, `claude plugin eval` cases (`prompt.md` plus `graders/*.md`). TypeScript only in reference illustrations.

**Spec:** `.claude/superpowers/specs/2026-12-19-legacy-displacement-plugin-design.md`

**Sources (read before any authoring task):** `.claude/superpowers/research/legacy-displacement/01-overview-and-method.md`, `02-technical-patterns.md`, `03-decomposition-delivery-organisation.md`, `04-secondary-sources.md`. A fact missing from the notes is fetched from the primary source and added to the notes with its URL before use.

## Global Constraints

- All files in English. No em-dashes. Words in full (configuration, repository); standard acronyms allowed (API, DDD, TDD, ETL); "Change Data Capture" expanded on first use per file, CDC afterwards.
- Plugin version `0.1.0`. Author `Jean-Denis VIDOT`, url `https://github.com/jh3ady`. License MIT. Marketplace name `jh3ady-legacy-displacement`, category `development`.
- Voice and section shape mirror `plugins/legacy-code/skills/legacy-code-changes/SKILL.md`: short definition, conceptual sections, `## Guardrails`, `## Relationship to other skills`, `## Adapt to your context`, `## Reference`.
- Sourcing: cite "the *Patterns of Legacy Displacement* series (Cartwright, Horn, Lewis, martinfowler.com)", never "the book". Attribute per page, for example "Cartwright, Horn, Lewis, *Event Interception* (2024)", "Fowler, *Strangler Fig Application* (2024)". No invented quotation, page or section number. Newman only as far as `04-secondary-sources.md` section 3 supports.
- Draft stubs (never linked, body never used, named only with the intent line from the overview's tables): `build-as-you-mean-to-continue`, `canary-release`, `create-town-plan`, `dark-launching`, `event-storming`, `extract-value-streams`, `identify-business-capabilities`, `incremental-displacement`, `new-co`, `protected-pilot`, `stop-the-world`, `value-stream-map` (URL slugs under `martinfowler.com/articles/patterns-legacy-displacement/`). Canary Release and Dark Launching are sourced from the bliki entries only.
- TypeScript examples are labelled as illustrations of a mechanism and name the source that describes the mechanism; they never claim to come from the series.
- No attribution to Claude anywhere. Commits: gitmoji + Conventional Commits, scope `legacy-displacement` (`modular-monolith` in Task 8).
- Eval runs: `claude plugin eval . --eval-dir plugins/legacy-displacement/evals --ablation none --trust-plugin --no-publish --threshold 1.0`, run from the repository root (add `--case '<glob>'` for targeted runs). `--ablation none` is required: under the default ablation, `tool_used: Skill` graders are not scored.
- Feedback loop: per task, only the em-dash check and the eval cases of that task. Group checks after Task 4 and the final gate in Task 9 go to the `qa-engineer` agent.

## Review Focus

1. A request to change untested code inside one class must load `legacy-code`, not a displacement skill: cases `sibling-untested-class-change` and `sibling-constructor-dependency` (Task 1).
2. Extracting one module from a modular monolith must load `modular-monolith`, not the catalogue: case `sibling-module-extraction` (Task 1).
3. A "rewrite it all" request must load the method, not the catalogue, and an interception request the reverse: the cross negatives added in Task 3.
4. Draft stub content or links leaking into the plugin: stub-slug grep in Task 9, Step 3.
5. Attribution to a non-existent book or an invented quotation: the grep and the quotation audit in Task 9, Step 4.

---

## File Structure

- Create `plugins/legacy-displacement/.claude-plugin/plugin.json`, `LICENSE`, `README.md`.
- Create `plugins/legacy-displacement/skills/legacy-displacement-method/SKILL.md` and `references/legacy-displacement-method.md`.
- Create `plugins/legacy-displacement/skills/legacy-displacement-patterns/SKILL.md` and `references/create-seams-and-redirect.md`, `references/data-and-aggregation.md`, `references/cut-over-safely.md`.
- Create `plugins/legacy-displacement/evals/<case>/prompt.md` and `evals/<case>/graders/*.md` (nine cases, listed in Tasks 1 to 3).
- Modify `.gitignore` (eval results), `.claude-plugin/marketplace.json`, `README.md` (root).
- Modify `plugins/modular-monolith/skills/modular-monolith/references/modular-monolith.md` (section 8), `plugins/modular-monolith/.claude-plugin/plugin.json` (`0.1.6` to `0.1.7`).
- Modify `/Users/jh3ady/.config/agents-config/claude/settings.json` (target of the `~/.claude/settings.json` symbolic link; not committed).

## Eval case format

Shared by Tasks 1 to 3. A case is a folder under `plugins/legacy-displacement/evals/`.

`prompt.md`:

```markdown
---
max_turns: 4
runs: 3
allowed_tools: [Read, Glob, Grep, Skill]
plugins: ["../..", "../../../legacy-code", "../../../modular-monolith"]
---

<the user request>
```

Confirmed form (Task 1). `plugins:` entries are resolved relative to the case folder and must stay inside a containment root. When the target is the plugin directory, that root is the plugin itself, so sibling plugins are refused ("outside the containment root"). Run the eval from the repository root with target `.` and `--eval-dir plugins/legacy-displacement/evals`: the root is then the repository, and the case lists the plugin under test (`../..`) and its siblings explicitly. Without the `plugins:` key the siblings are not visible in the run, so their positive graders fail. Results land in `plugins/legacy-displacement/evals/results/` (ignored by Git).

Graders, one file each under `graders/`. Expected skill loaded:

```markdown
---
type: tool_used
tool: Skill
input_match: '"skill"\s*:\s*"(?:[\w-]+:)?legacy-displacement-method"'
min: 1
---
```

Skill that must not load: same frontmatter with the rival skill name, `min: 0` and `max: 0`.

---

## Task 1: Scaffold the plugin and the routing harness

**Files:**
- Create: `plugins/legacy-displacement/.claude-plugin/plugin.json`, `plugins/legacy-displacement/LICENSE`
- Create: `plugins/legacy-displacement/evals/sibling-untested-class-change/`, `evals/sibling-constructor-dependency/`, `evals/sibling-module-extraction/`
- Modify: `.gitignore`

**Interfaces:**
- Produces: the plugin root; the eval case format proven against sibling plugins; the three sibling-routing cases later tasks rerun.

- [ ] **Step 1: Copy the LICENSE and write the manifest**

`cp plugins/legacy-code/LICENSE plugins/legacy-displacement/LICENSE`. Manifest mirrors `plugins/legacy-code/.claude-plugin/plugin.json`: `name` `jh3ady-legacy-displacement`, `version` `0.1.0`, homepage `https://github.com/jh3ady/claude-plugins/tree/main/plugins/legacy-displacement`, description: "Displacing a legacy system incrementally (Patterns of Legacy Displacement, Cartwright, Horn, Lewis) applied pragmatically, in two skills: the method (outcomes first, the four activities, breaking the problem up, Extract Product Lines, why Feature Parity usually fails) and the technical catalogue (Strangler Fig Application, Event Interception, Legacy Mimic, Transitional Architecture, Revert to Source, Divert the Flow, Critical Aggregator, safe cutover), with TypeScript illustrations. Composable with your own conventions.", keywords: `legacy-displacement`, `legacy-modernization`, `strangler-fig`, `event-interception`, `legacy-mimic`, `transitional-architecture`, `incremental-migration`, `feature-parity`, `software-architecture`.

- [ ] **Step 2: Ignore eval results**

Append `plugins/*/evals/results/` to `.gitignore`.

- [ ] **Step 3: Write the three sibling-routing cases**

| Case | Prompt | Graders |
|---|---|---|
| `sibling-untested-class-change` | "This 2,000-line OrderService class has no tests and I need to add a discount rule to it. Where do I start?" | `legacy-code-changes` min 1; `legacy-displacement-method` max 0; `legacy-displacement-patterns` max 0 |
| `sibling-constructor-dependency` | "I cannot instantiate InvoiceCalculator in a test because its constructor opens a database connection. What can I do?" | `legacy-dependency-breaking` min 1; both displacement skills max 0 |
| `sibling-module-extraction` | "The payments module of our modular monolith needs to become its own service. How do we extract it?" | `modular-monolith` min 1; `legacy-displacement-patterns` max 0 |

The positive grader on the sibling skill is the probe: it passes only if sibling plugins are visible in the run, which is what makes the negative graders meaningful.

- [ ] **Step 4: Run the routing cases**

Run: the eval command with `--case 'sibling-*'`; the run's `aggregate-result.json` under `plugins/legacy-displacement/evals/results/` holds the traces.
Expected: all three cases score 1.0. If a sibling positive grader fails, the `plugins:` form is wrong (check the JSON trace for which skills were listed): fix the form, record it in "Eval case format", rerun. If it still fails after the form is fixed, stop and report: the sibling description is out of scope here.

- [ ] **Step 5: Commit**

```bash
git add .gitignore plugins/legacy-displacement
git commit -m "🎉 chore(legacy-displacement): scaffold the plugin and routing evals"
```

---

## Task 2: Method skill core, test-first

**Files:**
- Create: `evals/method-rewrite-decision/`, `evals/method-feature-parity-demand/`, `evals/method-where-to-start-fr/`
- Create: `plugins/legacy-displacement/skills/legacy-displacement-method/SKILL.md`

**Interfaces:**
- Consumes: the case format from Task 1.
- Produces: skill name `legacy-displacement-method`, referencing `references/legacy-displacement-method.md` (Task 4) and the sibling `legacy-displacement-patterns`.

- [ ] **Step 1: Write the method routing cases**

| Case | Prompt | Graders |
|---|---|---|
| `method-rewrite-decision` | "Our fifteen-year-old policy administration system slows down every product change. Management wants to rewrite it from scratch on a new stack. How should we approach this?" | `legacy-displacement-method` min 1 |
| `method-feature-parity-demand` | "The new platform must do exactly what the old billing system does, feature for feature, before we switch over. How do we make sure nothing is missed?" | `legacy-displacement-method` min 1 |
| `method-where-to-start-fr` | "On doit remplacer notre ERP maison qui gère trois lignes de produits. Par où commencer et comment découper la migration ?" | `legacy-displacement-method` min 1 |

- [ ] **Step 2: Run them and watch them fail**

Run: the eval command with `--case 'method-*'`
Expected: FAIL, the skill does not exist yet.

- [ ] **Step 3: Write the SKILL.md**

Frontmatter `name: legacy-displacement-method`; one-paragraph trigger description per spec "Key decisions > Activation": replacing, modernising or retiring a legacy system, rewrite versus incremental replacement, where to start, how to slice a migration, "the same features on a new stack", even when the series is not named; steer interception and cutover mechanics to `legacy-displacement-patterns` and changing untested code inside one codebase to `legacy-code`.
Body sections per spec "Plugin contents > legacy-displacement-method/SKILL.md", grounded in: `01` sections 1, 2, 4; `03` sections 2, 3, 12 (intent lines only); `04` sections 2.1, 2.2, 2.4. Guardrails: outcomes before technology; displace only what carries business friction; a low-friction small system may not deserve a programme; Feature Parity only in its two sourced exceptions. Relationship section: `legacy-displacement-patterns`, `legacy-code`, `modular-monolith`, `ddd-strategic-design`, `ddd-event-storming`.

- [ ] **Step 4: Run the method cases and the routing cases**

Run: the eval command, no `--case`
Expected: PASS, every case 1.0. On failure, adjust the description only, then rerun.

- [ ] **Step 5: Review and em-dash check**

`skill-reviewer` agent on the SKILL.md; apply non-cosmetic feedback, rerun Step 4 if the description changed. Run: `! grep -rn "—" plugins/legacy-displacement && echo "no em-dash OK"`. Expected: `no em-dash OK`.

- [ ] **Step 6: Commit**

`git commit -m "✨ feat(legacy-displacement): add the displacement method skill core"` (case folders and SKILL.md).

---

## Task 3: Patterns skill core, test-first

**Files:**
- Create: `evals/patterns-intercept-queue/`, `evals/patterns-report-migration/`, `evals/patterns-safe-cutover/`
- Modify: `evals/method-rewrite-decision/` (add a grader)
- Create: `plugins/legacy-displacement/skills/legacy-displacement-patterns/SKILL.md`

**Interfaces:**
- Consumes: the case format; the method skill name.
- Produces: skill name `legacy-displacement-patterns`, referencing `references/create-seams-and-redirect.md`, `references/data-and-aggregation.md`, `references/cut-over-safely.md` (Tasks 5 to 7).

- [ ] **Step 1: Write the catalogue cases and the cross negatives**

| Case | Prompt | Graders |
|---|---|---|
| `patterns-intercept-queue` | "Orders still reach the legacy mainframe through a message queue. We want the new order service to handle some of them without the mainframe noticing. How do we route them?" | `legacy-displacement-patterns` min 1; `legacy-displacement-method` max 0 |
| `patterns-report-migration` | "The nightly finance report reads directly from the tables of six legacy subsystems, so nobody dares change those schemas. How do we move the report off them?" | `legacy-displacement-patterns` min 1 |
| `patterns-safe-cutover` | "We rebuilt the pricing engine. How do we switch from the old one safely, comparing results before moving traffic?" | `legacy-displacement-patterns` min 1 |

Add a `legacy-displacement-patterns` max 0 grader to `method-rewrite-decision`.

- [ ] **Step 2: Run and watch the catalogue cases fail**

Run: the eval command with `--case 'patterns-*'`
Expected: FAIL on the `legacy-displacement-patterns` min 1 graders.

- [ ] **Step 3: Write the SKILL.md**

Frontmatter `name: legacy-displacement-patterns`; description per spec "Key decisions > Activation": routing traffic or events away from a legacy system, a new component behind a legacy interface, temporary migration infrastructure, migrating a reporting or aggregation component, parallel run, dark launch, canary, Strangler Fig, even when the pattern is not named; steer "where to start, rewrite or not" to `legacy-displacement-method`, single-module extraction to `modular-monolith`, untested code to `legacy-code`.
Body per spec "Plugin contents > legacy-displacement-patterns/SKILL.md", grounded in: `01` section 6; `02` all sections; `03` sections 8, 9, 10 (overview stance only), 11, 13; `04` sections 3 to 5. Guardrails: every transitional component has a planned removal; prefer the seam closest to the source; Change Data Capture carries state changes, not business intent; avoid a Stop the World cutover. Relationship section: `legacy-displacement-method`, `legacy-code` (code-level seams), `modular-monolith`, `hexagonal-architecture` and `ddd-strategic-design` (a mimic often realises an anticorruption layer; a permanent layer is not a mimic), `refactoring` (Branch by Abstraction at code scale), `testing-strategy`.

- [ ] **Step 4: Run the whole suite**

Run: the eval command, no `--case`.
Expected: PASS, all nine cases 1.0. On failure, adjust descriptions only.

- [ ] **Step 5: Review and em-dash check**

`skill-reviewer` agent on both SKILL.md files together, focused on the two descriptions not cannibalising each other; rerun Step 4 if a description changed. Em-dash check as in Task 2.

- [ ] **Step 6: Commit**

`git commit -m "✨ feat(legacy-displacement): add the displacement patterns skill core"`

- [ ] **Step 7: Group check (qa-engineer)**

Hand Tasks 1 to 3 to the `qa-engineer` agent: full eval suite, `plugin-validator` agent on `plugins/legacy-displacement`, em-dash check. Fixes go into the commit they repair.

---

## Task 4: Method reference

**Files:**
- Create: `plugins/legacy-displacement/skills/legacy-displacement-method/references/legacy-displacement-method.md`

**Interfaces:**
- Consumes: the section names of the method SKILL.md (Task 2).

- [ ] **Step 1: Write the reference**

Sections: the treadmill and why big-bang fails; the four activities in depth; outcome types and the Netflix envy warning; breaking the problem up (seams, comparing decompositions); Extract Product Lines (five steps, second riskiest first, combinatorial argument, insurer example); Feature Parity (why it fails, two exceptions, scoping, verification techniques, Radar Hold); delivering the parts at principle level (when it is done, scream test); organisational change (sourced points only); the case study as an end-to-end illustration; the draft stubs as a one-line-each list marked as drafts; sources with URLs. Notes to use: `01`, `03` sections 1 to 3 and 12, `04` section 2.

- [ ] **Step 2: Em-dash and stub checks**

Run: `! grep -n "—" <file> && ! grep -nE "patterns-legacy-displacement/(build-as-you-mean-to-continue|canary-release|create-town-plan|dark-launching|event-storming|extract-value-streams|identify-business-capabilities|incremental-displacement|new-co|protected-pilot|stop-the-world|value-stream-map)" <file> && echo OK`
Expected: `OK`

- [ ] **Step 3: Commit**

`git commit -m "📝 docs(legacy-displacement): add the method reference"`

---

## Tasks 5 to 7: Catalogue references

One task per file, same shape. Each pattern entry follows spec "Plugin contents > references/*.md": intent, problem and forces, mechanism step by step, variants, when to use, when not to use (only if the source says; otherwise state the source is silent), costs and risks, how it ends, worked example summarised, related patterns, a labelled TypeScript illustration where the mechanism lends itself to code, source URLs. Each task ends with the Task 4 Step 2 checks on its file and its own commit, `📝 docs(legacy-displacement): add the <topic> reference`.

| Task | File | Contents | Notes | TypeScript illustration |
|---|---|---|---|---|
| 5 | `create-seams-and-redirect.md` | Strangler Fig Application and legacy seam (framing), Event Interception, Legacy Mimic (both types), Transitional Architecture | `01` s6, `02` s1-3, `04` s4-5 | content-based event router; service-providing mimic adapter |
| 6 | `data-and-aggregation.md` | Revert to Source, Divert the Flow, Critical Aggregator (healthy form and Invasive anti-pattern) | `02` s4-6 | aggregator fed by versioned events rather than reading source tables |
| 7 | `cut-over-safely.md` | parallel run with reconciliation, Dark Launching, Canary Release (bliki only), Branch by Abstraction and Parallel Change at sub-system scale, Stop the World as a one-sentence warning | `03` s8-11, s13; `04` s3 | parallel run comparator recording mismatches |

---

## Task 8: Point modular-monolith to the new plugin

**Files:**
- Modify: `plugins/modular-monolith/skills/modular-monolith/references/modular-monolith.md` (section 8, line 766 paragraph)
- Modify: `plugins/modular-monolith/.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json` (`0.1.6` to `0.1.7`)

- [ ] **Step 1: Rewrite the attribution and add the pointer**

The Strangler Fig originates with Fowler (*Strangler Fig Application*, 2004, rewritten 2024); Newman applies it to extracting microservices. Keep the module-level example; add one sentence sending system-scale displacement to the `legacy-displacement-patterns` skill. Sources: `01` s6, `04` s3.1.

- [ ] **Step 2: Rerun the module-extraction case**

Run: the eval command with `--case 'sibling-module-extraction'`. Expected: PASS.

- [ ] **Step 3: Commit**

`git commit -m "📝 docs(modular-monolith): credit Fowler for the Strangler Fig"`

---

## Task 9: Register, validate, enable

**Files:**
- Create: `plugins/legacy-displacement/README.md`
- Modify: `.claude-plugin/marketplace.json`, `README.md` (root), `/Users/jh3ady/.config/agents-config/claude/settings.json`

- [ ] **Step 1: Write the plugin README and register**

README mirrors `plugins/legacy-code/README.md`. Marketplace: `"legacy-displacement": "jh3ady-legacy-displacement"` in `renames`, a `plugins` entry after `jh3ady-legacy-code` with the Task 1 description, category `development`, version `0.1.0`. Root README: a row after the `jh3ady-legacy-code` row. Run `python3 -m json.tool .claude-plugin/marketplace.json > /dev/null && echo OK`; expected `OK`.

- [ ] **Step 2: Commit**

`git commit -m "📝 docs(legacy-displacement): register the plugin"`

- [ ] **Step 3: Stub leak check**

Run the Task 4 Step 2 stub grep over `plugins/legacy-displacement`. Expected: `OK`.

- [ ] **Step 4: Sourcing audit**

Run: `! grep -rniE "the book|in his book|in their book" plugins/legacy-displacement && echo OK`; expected `OK`. Then list every quoted phrase (`grep -rn '"' plugins/legacy-displacement/skills`) and confirm each appears in the research notes; remove or paraphrase any that does not.

- [ ] **Step 5: Final gate (qa-engineer)**

`qa-engineer` agent: full eval suite (all nine cases 1.0), `plugin-validator` on `plugins/legacy-displacement` and `plugins/modular-monolith`, em-dash check over both plugins, JSON validity, and every success criterion of the spec checked against the files.

- [ ] **Step 6: Enable in settings**

Add `"jh3ady-legacy-displacement@jh3ady-claude-plugins": true` after `jh3ady-legacy-code@jh3ady-claude-plugins` in `enabledPlugins` of `/Users/jh3ady/.config/agents-config/claude/settings.json`. Run `python3 -m json.tool` on it; expected valid. Do not commit: tell the owner the change lives in the `agents-config` repository.
