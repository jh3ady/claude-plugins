# Legacy displacement plugin: design

- Date: 2026-12-19
- Status: builder check done, pending owner approval
- Author: Jean-Denis VIDOT

## Context and goal

The `jh3ady-claude-plugins` marketplace ships a consistent family of
engineering-principle plugins. They share one pattern: a generic, composable
skill presented as a pragmatic baseline rather than a dogma, with a lean
`SKILL.md`, depth pushed into `references/`, adjacent concepts cross-referenced
rather than absorbed, and content sourced rather than written from memory.

The catalogue covers changing legacy code at the scale of a class or a method
(`legacy-code`, Feathers) but nothing at the scale of a whole system. This work
adds one plugin, `legacy-displacement`, that encodes the *Patterns of Legacy
Displacement* article series by Ian Cartwright, Rob Horn, and James Lewis
(Thoughtworks, published on martinfowler.com from July 2021 to March 2024),
together with Martin Fowler's *Strangler Fig Application* bliki entry, which
frames the series.

Why: to complete the catalogue. There is no client mission behind it, so the
target is a faithful, pragmatic rendering of the sources, on the model of the
other plugins.

Central thesis running through both skills: **replace a legacy system
incrementally, driven by business outcomes, never by a big-bang rewrite or a
feature-for-feature copy.** Incremental displacement costs transitional
architecture that will be thrown away; that cost buys a lower risk and an
earlier delivery of value.

## Sources

The research is done and stored under
`.claude/superpowers/research/legacy-displacement/`. Every claim in those notes
carries its source URL; inferences and uncertainties are flagged.

- `01-overview-and-method.md`: the overview article (the four activities, the
  full pattern list with each pattern's draft status, the case study), the
  Strangler Fig Application bliki (2004 original, 2019 rename, 2024 rewrite),
  and the Legacy Seam bliki.
- `02-technical-patterns.md`: Event Interception, Legacy Mimic, Transitional
  Architecture, Divert the Flow, Revert to Source, Critical Aggregator, in
  depth.
- `03-decomposition-delivery-organisation.md`: Extract Product Lines and
  Feature Parity in depth; the status of every other pattern; Canary Release,
  Dark Launching, Branch by Abstraction, Parallel Change (bliki); parallel run.
- `04-secondary-sources.md`: confirmation that no book exists; the authors'
  podcasts (Thoughtworks Technology Podcast parts one and two, 2022; GOTO
  2022); Sam Newman's material (from public write-ups only); Enterprise
  Integration Patterns; Change Data Capture.

Facts the design rests on:

- **There is no book.** Cite "the *Patterns of Legacy Displacement* series"
  (Cartwright, Horn, Lewis, martinfowler.com), never "the book".
- **8 of the 20 patterns are full pages**: Extract Product Lines, Feature
  Parity, Legacy Mimic, Critical Aggregator, Divert the Flow, Transitional
  Architecture, Revert to Source, Event Interception.
- **12 are draft stubs** carrying a "draft, do not share or link" banner:
  Extract Value Streams, Create Town Plan, Identify Business Capabilities,
  Value Stream Map, Event Storming, Canary Release, Dark Launching, Stop the
  World cutover, Build as you mean to continue, Incremental Displacement,
  New Co, Protected Pilot.
- **Parallel run has no page** in the series; it is reconstructed from
  mentions across the full pages and the Technology Radar entry "Parallel run
  with reconciliation".
- **Canary Release and Dark Launching** have real definitions in the bliki
  (Sato 2014, Fowler 2020), not in the series.
- **The overview never uses the word "Strangler"**; the Strangler Fig
  Application bliki is what ties the series to that metaphor.

## Scope

One plugin, `legacy-displacement`, bundling two skills:

- `legacy-displacement-method`: how to approach the displacement of a legacy
  system (the four activities, outcomes, breaking the problem up, the warning
  against Feature Parity and big-bang rewrites, organisational change as far as
  the sources support it).
- `legacy-displacement-patterns`: the technical catalogue for carrying it out
  (Strangler Fig Application at system scale, the six technical patterns, the
  safe cutover techniques, and the implementation mechanisms).

This follows the method and catalogue split of `legacy-code`. Both skill
descriptions mention "legacy system" and "displacement" or "replacement" so a
generic request pulls the relevant one: the method for "where do we start, how
do we cut this up, should we rewrite", the catalogue for "how do we intercept
this flow, how do we cut over safely". No third umbrella skill.

### Boundary

In scope:

- `legacy-displacement-method`:
  - the framing: the legacy replacement treadmill, why big-bang rewrites fail,
    legacy defined by business friction rather than age (GOTO 2022);
  - the four activities, iterative rather than sequential: understand the
    outcomes, break the problem into parts, deliver the parts, change the
    organisation;
  - outcomes: the outcome types the overview lists, technology as a means
    rather than a goal, the "Netflix envy" warning;
  - breaking the problem up: find seams in the business and technical
    architecture, understand the current system first, compare several
    decomposition strategies before choosing one (podcast part two);
    **Extract Product Lines** in full (the five steps, start with the second
    riskiest product line, the combinatorial testing argument, the insurer
    example);
  - **Feature Parity** in full, framed as a pattern to avoid: why organisations
    reach for it, why it usually fails, the two acceptable cases, and, when it
    is genuinely required, how to scope and verify it (surveys, archaeology,
    instrumentation, executable specifications, executable contracts, proxy
    recording and replay); the Technology Radar "Hold" verdict;
  - delivering the parts at the level of principle: incremental, value early,
    when a displacement is done (cost against revenue per legacy component,
    the scream test); the techniques themselves live in the catalogue skill;
  - organisational change, limited to what the sources say: the Inverse Conway
    Maneuver, "corporate antibodies", Goldratt's *The Goal*, involving finance;
  - the draft stubs named in one line each with the intent the overview
    article's tables give (never the stub page itself), marked as drafts in
    the source, never linked and never expanded.
- `legacy-displacement-patterns`:
  - **Strangler Fig Application** at system scale, and the **legacy seam**
    (Fowler 2024, building on Feathers);
  - creating seams and redirecting behaviour: **Event Interception** (message
    routing, reverse proxy, API gateway, progressive enhancement, database
    triggers, Change Data Capture), **Legacy Mimic** (service-providing and
    service-consuming), **Transitional Architecture** (and its planned removal);
  - data and aggregation: **Revert to Source**, **Divert the Flow**,
    **Critical Aggregator** (the healthy form and the Invasive Critical
    Aggregator anti-pattern);
  - cutting over safely: **parallel run with reconciliation**, **Dark
    Launching**, **Canary Release**, **Branch by Abstraction at sub-system
    scale** (as in the overview's case study), and the warning against a Stop
    the World cutover;
  - implementation mechanisms the patterns rely on: Enterprise Integration
    Patterns (Message Router, Content-Based Router, Wire Tap, Message
    Translator) and Change Data Capture, with its limit (it captures state
    changes, not business intent).

Referenced as complementary, never absorbed:

- **`legacy-code`** (Feathers): code-level seams, characterization tests,
  dependency breaking. The legacy seam builds on Feathers' seam; when a
  displacement step needs to change untested code, that plugin takes over.
- **`modular-monolith`**: extracting one module into a service. It keeps its
  module-level Strangler Fig example and points to this plugin for the
  system-scale pattern (see "Changes to sibling plugins").
- **`hexagonal-architecture`** and **`ddd-strategic-design`**: the
  anticorruption layer. A Legacy Mimic often realises an anticorruption layer,
  but a permanent anticorruption layer is not a mimic; that distinction is
  stated, the layer itself is not re-explained.
- **`ddd-event-storming`**: Event Storming as a technique for understanding
  business processes (a stub in the series).
- **`refactoring`**: Branch by Abstraction and Parallel Change at code scale.
  This plugin covers their use at sub-system scale only.
- **`testing-strategy`**: contract tests and the shape of the suite around a
  displacement.

Explicitly out of scope:

- Expanding the twelve draft stubs beyond the one-line intent the source
  gives. The sources do not support it, and writing them from memory is
  forbidden.
- The body text of the draft stub pages, even where it holds material (the
  risks of a Stop the World cutover, legacy-specific cautions on Canary Release
  and Dark Launching, the authors' use of Event Storming). The pages ask not to
  be shared or linked, and paraphrasing them would share them. Decided by the
  owner. Consequences: Stop the World is one sentence resting on the
  overview's stance against big-bang replacement; Canary Release and Dark
  Launching rest on the bliki entries only.
- Names the series cites without defining (ForkByUrl, ForkingOnIngress, "Use
  over Reuse", "Segment by Product", "EA Magic Quadrant"): left out, or named
  only where a full page uses them, without a definition.
- Vendor-specific setup (a particular API gateway, message broker or Change
  Data Capture tool). Debezium may illustrate Change Data Capture, nothing
  more.
- Microservice design in general; the module-to-service extraction stays in
  `modular-monolith`.

## Key decisions

- **One plugin, two skills**: `legacy-displacement-method` (method) and
  `legacy-displacement-patterns` (catalogue). Plugin name `legacy-displacement`,
  marketplace name `jh3ady-legacy-displacement`.
- **This plugin owns the Strangler Fig at system scale.** `modular-monolith`
  keeps its module extraction example and points here.
- **Activation, clearly separated.**
  - `legacy-displacement-method` activates when replacing, modernising or
    retiring a legacy system, when weighing a rewrite against an incremental
    replacement, when deciding where to start or how to slice a migration,
    when someone asks for "the same features on a new stack", even when the
    series is not named.
  - `legacy-displacement-patterns` activates when routing traffic or events
    away from a legacy system, putting a new component behind a legacy
    interface, building temporary migration infrastructure, migrating a
    reporting or aggregation component, cutting over with a parallel run, a
    dark launch or a canary, or applying the Strangler Fig, even when the
    pattern is not named.
  - Neither description triggers on changing untested code inside one
    codebase: that is `legacy-code`.
- **Catalogue grouped by intent.** Three intent groups in
  `legacy-displacement-patterns`, each with its own reference file, as in
  `legacy-dependency-breaking`: create seams and redirect, data and
  aggregation, cut over safely. Strangler Fig Application and the legacy seam
  frame all three in the `SKILL.md`.
- **Sources are cited per page.** Attribute paraphrases to the page and its
  authors, for example "Cartwright, Horn, Lewis, *Event Interception* (2024)",
  "Fowler, *Strangler Fig Application* (2024)". No invented quotation, no
  invented page or section number. Draft stub pages are never linked. Newman
  is cited only for what the public write-ups support.
- **Lean `SKILL.md` per skill.** Definitions, the core practices, pragmatic
  guardrails, references out. Depth, examples and sources live in
  `references/`.
- **Pragmatism baked in.** Outcomes before technology; displace only what
  carries business friction; transitional architecture is a deliberate
  investment with a planned removal, not permanent clutter; a small system
  with low friction may not deserve a displacement programme at all.
- **TypeScript examples, labelled as illustrations.** The sources contain no
  code. Each example illustrates a mechanism the sources describe (an event
  router, a mimic adapter, a Change Data Capture consumer, a parallel run
  comparator) and says which source describes the mechanism. Examples never
  claim to come from the series.

## Plugin structure

Mirrors the existing plugins, with two skills:

```
plugins/legacy-displacement/
  .claude-plugin/plugin.json      # name, version 0.1.0, author, MIT license, homepage, keywords
  README.md                       # covers both skills
  LICENSE                         # MIT
  skills/
    legacy-displacement-method/
      SKILL.md                    # lean core
      references/legacy-displacement-method.md   # method in depth, examples, sources
    legacy-displacement-patterns/
      SKILL.md                    # lean core
      references/
        create-seams-and-redirect.md   # Event Interception, Legacy Mimic, Transitional Architecture
        data-and-aggregation.md        # Revert to Source, Divert the Flow, Critical Aggregator
        cut-over-safely.md             # parallel run, Dark Launching, Canary Release, Branch by Abstraction, Stop the World
```

Writing conventions for all generated files: English, no em-dashes, words
written in full (standard acronyms such as API, CDC after its first expansion,
DDD are fine).

## Plugin contents

### `legacy-displacement-method/SKILL.md` (lean core)

- Frontmatter: `name` and a trigger-oriented `description` (see Key
  decisions).
- **What displacement is**: replacing a legacy system piece by piece while it
  keeps running; legacy as business friction; the treadmill of failed
  rewrites.
- **The four activities**, iterative.
- **Start from outcomes**: the outcome types; technology is not an outcome.
- **Break the problem up**: seams in business and technical architecture;
  compare several decompositions; Extract Product Lines as the main full
  pattern; the stubs named.
- **Do not chase Feature Parity**: why, the two exceptions, the pointer to the
  verification techniques in the reference.
- **Deliver the parts**: incremental, value early, when it is done; pointer to
  `legacy-displacement-patterns` for the techniques.
- **Change the organisation**: the sourced points only.
- **Pragmatic guardrails** and **references out**.
- **Adapt to your context** section plus a pointer to the reference.

### `legacy-displacement-patterns/SKILL.md` (lean core)

- Frontmatter: `name` and a trigger-oriented `description`.
- **Strangler Fig Application and the legacy seam**: the frame for every
  pattern below.
- **Create seams and redirect**: Event Interception, Legacy Mimic,
  Transitional Architecture, one paragraph each with when to use.
- **Data and aggregation**: Revert to Source, Divert the Flow, Critical
  Aggregator.
- **Cut over safely**: parallel run with reconciliation, Dark Launching,
  Canary Release, Branch by Abstraction at sub-system scale; avoid a Stop the
  World cutover.
- **Pragmatic guardrails**: plan the removal of every transitional component;
  prefer the seam closest to the source; Change Data Capture carries state, not
  intent.
- **References out** and **Adapt to your context**.

### `references/*.md`

Each pattern entry gives: intent, problem and forces, mechanism step by step,
variants, when to use, when not to use (only where the source says so; say so
when it does not), costs and risks, how it ends or is removed, the source's
worked example summarised, related patterns, a labelled TypeScript
illustration where a mechanism lends itself to code, and the source URLs.

## Changes to sibling plugins

- `modular-monolith`: in `references/modular-monolith.md`, section
  "Extraction to microservice", keep the module-level Strangler Fig example and
  add a pointer to `legacy-displacement-patterns` for the system-scale pattern.
  Also correct the attribution, which currently reads "the Strangler Fig
  (Newman)": the pattern originates with Fowler (2004, rewritten 2024); Newman
  applies it to extracting microservices. Without this the two plugins
  contradict each other on the origin. (Builder-check call, made by the
  designer.) This is a content change in its own commit, with a patch version
  bump of the plugin and its marketplace entry.
- No change to `legacy-code`, `hexagonal-architecture`, `domain-driven-design`
  or `refactoring` in this work. Adding reverse pointers from them is a
  separate decision.

## Research and validation approach

- **Research is done.** Authoring works from the four notes under
  `.claude/superpowers/research/legacy-displacement/`. If an author needs a fact
  the notes do not hold, they fetch the primary source and add it to the notes
  with its URL; nothing is written from memory.
- **Triggering tests, written first.** Before each `SKILL.md` is written, write
  its triggering scenarios: a handful of realistic requests that must load that
  skill, and a handful that must load a sibling instead (`legacy-code` for
  changing untested code inside one codebase, `modular-monolith` for extracting
  one module, and the other new skill). Run them against the skill once
  written; the descriptions are done when every scenario lands on the expected
  skill. No full pressure testing: disproportionate for documentary content.
  Decided by the owner.
- **Validation and review.** After authoring, review the content for accuracy
  against the notes and sources, internal consistency, and the pragmatism and
  composability framing. The `skill-reviewer` agent assesses triggering quality
  and overlap: the two new descriptions must not cannibalise each other, nor
  `legacy-code` or `modular-monolith`.

## Authoring tools

- `skill-creator` for skill scaffolding and structure.
- `superpowers:writing-skills` for frontmatter and description quality.

## Marketplace and settings integration

- Add `"legacy-displacement": "jh3ady-legacy-displacement"` to the `renames`
  map and one entry to `plugins` in `.claude-plugin/marketplace.json` (name,
  source, description, category, version `0.1.0`).
- Add one row to the root `README.md` plugins table, after `legacy-code`.
- Enable the plugin in `~/.claude/settings.json`: add
  `"jh3ady-legacy-displacement@jh3ady-claude-plugins": true` to
  `enabledPlugins`. That file is a symbolic link into the separate
  `agents-config` repository: edit it, do not commit there; the owner commits
  that repository. (Builder-check call, made by the designer.)

## Success criteria

- One installable plugin following the existing structure and conventions,
  bundling two focused skills.
- Every factual claim traceable to a source in the research notes; no claim
  attributed to a book; no draft stub linked or expanded.
- The eight full patterns, the Strangler Fig Application and the cutover
  techniques can each be applied from the references alone.
- TypeScript examples present where a mechanism lends itself to code, each
  labelled as an illustration of a cited mechanism.
- The two descriptions trigger precisely and overlap neither each other nor
  `legacy-code` or `modular-monolith`, as shown by the triggering scenarios.
- `modular-monolith` points to the new plugin for the system-scale Strangler
  Fig.
- Registered in the marketplace, listed in the README, enabled in settings.
