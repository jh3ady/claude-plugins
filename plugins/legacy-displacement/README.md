# jh3ady-legacy-displacement

A Claude Code plugin that encodes the *Patterns of Legacy Displacement* series (Cartwright, Horn, Lewis, martinfowler.com) in two matched skills: one for the method (how to approach replacing a legacy system without a big-bang rewrite) and one for the technical catalogue (which pattern to reach for when traffic, events, or data must be redirected from a running legacy system to new components). Together they cover displacing a system piece by piece while it keeps running and the business keeps changing.

It stays generic on purpose: compose it with your own team conventions for outcomes, slicing, routing infrastructure, and cutover practice.

## What it does

When you are replacing, modernising, or retiring a whole legacy system, the two bundled skills apply together. The method skill covers how to decide and where to start; the patterns skill covers how to carry out each slice.

### legacy-displacement-method

When you are deciding how to move a business off an existing system, before any routing or cutover is designed, this skill applies:

- What displacement is: replacing a legacy system piece by piece while it keeps running, pushing the old system aside rather than swapping it for the same features on new technology, and why legacy is defined by business friction rather than by age.
- The four activities: understand the outcomes, decide how to break the problem into smaller parts, deliver the parts, and change the organisation so this can continue.
- Starting from outcomes: agreeing the business outcomes before choosing a technology, and why newer technology is not a valid outcome on its own.
- Breaking the problem up: finding seams in the business and the technical architecture, slicing by product lines, value streams, or business capabilities, and choosing which slice goes first.
- Why Feature Parity usually fails, the two narrow cases where it is accepted, and how to scope and verify parity when it is genuinely required.
- Delivering the parts and changing the organisation around the system.

It ships one reference: `legacy-displacement-method.md`.

### legacy-displacement-patterns

When traffic, events, or data have to be redirected from a running legacy system to new components, this skill is the catalogue. The patterns are grouped by intent, one reference per group:

- Create seams and redirect (`create-seams-and-redirect.md`): the Strangler Fig Application and the legacy seam, Event Interception, Legacy Mimic, Transitional Architecture, and the mechanisms behind them (Enterprise Integration Patterns and Change Data Capture).
- Data and aggregation (`data-and-aggregation.md`): Critical Aggregator, Divert the Flow, and Revert to Source, for reports and aggregation components that read legacy tables directly.
- Cut over safely (`cut-over-safely.md`): parallel run with reconciliation, Dark Launching, Canary Release, Branch by Abstraction and Parallel Change at sub-system scale, and a warning about Stop the World cutovers.

The references include TypeScript illustrations. They illustrate a mechanism and name the source that describes it; they do not come from the series.

## Relationship to other plugins

- `legacy-code`: code-level seams in Feathers' sense. When creating a seam means changing untested code inside one codebase, `legacy-code-changes` and `legacy-dependency-breaking` take over.
- `modular-monolith`: extracting one module of a modular monolith into a service. The patterns skill owns the Strangler Fig Application at system scale; the module-level application belongs there.
- `hexagonal-architecture` and `domain-driven-design`: the anticorruption layer. A Legacy Mimic often realises one; a permanent anticorruption layer is not a mimic.
- `refactoring`: Branch by Abstraction at code scale; the patterns skill uses it, and Parallel Change, at sub-system scale. Parallel Change at code scale has no owning skill in this catalogue; Sato's *Parallel Change* bliki entry is the reference.
- `testing-strategy`: contract tests and the shape of the test suite around a displacement.

## Install

```bash
/plugin marketplace add jh3ady/claude-plugins
/plugin install jh3ady-legacy-displacement@jh3ady-claude-plugins
```

## Adapt to your context

This plugin is a baseline, not a dogma. Your organisation will have its own view of which outcomes matter, how to slice the system, which routing and messaging infrastructure is already in place, and how much risk a cutover may carry. Declare those in your own `CLAUDE.md` or a higher-priority skill. The plugin does not impose them.

## License

Released under the [MIT License](LICENSE).
