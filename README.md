# claude-plugins

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

A curated marketplace of open-source [Claude Code](https://www.anthropic.com/claude-code)
plugins.

## Installation

Add the marketplace, then install a plugin:

```bash
/plugin marketplace add jh3ady/claude-plugins
/plugin install <plugin>@jh3ady-claude-plugins
```

You can also declare the marketplace in your `settings.json`:

```json
{
  "extraKnownMarketplaces": {
    "jh3ady-claude-plugins": {
      "source": { "source": "github", "repo": "jh3ady/claude-plugins" }
    }
  }
}
```

## Plugins

| Plugin | Description |
| ------ | ----------- |
| [`jh3ady-commit-conventions`](plugins/commit-conventions) | gitmoji + Conventional Commits for commit messages: subject-based scopes, the 50/72 rule, lower-case-verb casing. |
| [`jh3ady-review-conventions`](plugins/review-conventions) | Conventional Comments for pull and merge request reviews: labelled, decorated, actionable comments. |
| [`jh3ady-solid-principles`](plugins/solid-principles) | The five SOLID principles applied pragmatically: recognizable smells, focused refactorings, guardrails against over-engineering. |
| [`jh3ady-simplicity-principles`](plugins/simplicity-principles) | KISS, DRY, and YAGNI applied pragmatically: do-less heuristics, the rule of three, duplication versus the wrong abstraction. |
| [`jh3ady-clean-code`](plugins/clean-code) | Clean code craftsmanship applied pragmatically: naming, small focused functions, intent-revealing comments, error handling. |
| [`jh3ady-simple-design`](plugins/simple-design) | Kent Beck's four rules of simple design, meta first: passes the tests, reveals intention, no duplication, fewest elements, as one priority-ordered procedure for the refactor step, with arbitration when the rules conflict and simple design as emergent, each rule owned by its sibling plugin. |
| [`jh3ady-object-calisthenics`](plugins/object-calisthenics) | Jeff Bay's nine rules of object calisthenics as a training discipline: one indentation level, no else, wrap primitives, first-class collections, one dot per line, no abbreviations, small entities, two instance variables, no getters or setters, applied strictly as an exercise and relaxed with judgement, each rule's principle owned by its sibling plugin. |
| [`jh3ady-modular-monolith`](plugins/modular-monolith) | One deployable unit, strictly bounded modules with public APIs, isolated data, and TypeScript-ecosystem boundary enforcement. |
| [`jh3ady-dependency-injection`](plugins/dependency-injection) | Pure DI (manual constructor injection) first, the composition root, object lifetimes, and the anti-pattern catalogue, with DI containers as a justified option. |
| [`jh3ady-hexagonal-architecture`](plugins/hexagonal-architecture) | Ports and adapters applied pragmatically: the dependency rule, primary and secondary ports and adapters, the application core, composition-root wiring, and the relationship to Onion and Clean Architecture. |
| [`jh3ady-domain-driven-design`](plugins/domain-driven-design) | DDD applied pragmatically in three skills: EventStorming (collaborative domain discovery), strategic design (ubiquitous language, bounded contexts, subdomains, context mapping), and tactical design (entities, value objects, aggregates, domain events, repositories, services, factories). |
| [`jh3ady-event-sourcing`](plugins/event-sourcing) | An append-only event store as the system of record, event-sourced aggregates rehydrated by replaying events, snapshots, projections and read models, schema versioning and upcasting, and the relationship to CQRS. |
| [`jh3ady-cqrs`](plugins/cqrs) | The command/query split promoted to the model level, command and query handlers, the write model versus read models and projections, the levels of separation from a shared store to separate stores, and the consistency trade-off. |
| [`jh3ady-screaming-architecture`](plugins/screaming-architecture) | A top-level structure that announces the business domain and its use cases rather than the framework: package-by-feature over package-by-layer, vertical slices, and composition with hexagonal, clean, and domain-driven design. |
| [`jh3ady-test-driven-development`](plugins/test-driven-development) | TDD in the classical (Detroit) style: a failing test first, red-green-refactor, testing behaviour not implementation, the test-double ladder preferring real objects and in-memory implementations over mocks, and contract tests. |
| [`jh3ady-legacy-code`](plugins/legacy-code) | Working effectively with legacy code (Feathers) in two skills: the method (code without tests, the Legacy Code Change Algorithm, seams, characterization tests, reasoning about effects) and the dependency-breaking catalogue (Sprout, Wrap, Extract Interface, Subclass and Override, and the rest). |
| [`jh3ady-legacy-displacement`](plugins/legacy-displacement) | Displacing a legacy system incrementally (Patterns of Legacy Displacement, Cartwright, Horn, Lewis) in two skills: the method (outcomes first, the four activities, breaking the problem up, Extract Product Lines, why Feature Parity usually fails) and the technical catalogue (Strangler Fig Application, Event Interception, Legacy Mimic, Transitional Architecture, Revert to Source, Divert the Flow, Critical Aggregator, safe cutover). |
| [`jh3ady-refactoring`](plugins/refactoring) | Refactoring (Fowler, 2nd ed., with Beck) in three skills: the method (definition, the two hats, when and why to refactor, small-step mechanics, self-testing code as prerequisite), the code smells (the chapter 3 catalogue, each pointing to its refactorings), and the catalogue (the full set of moves grouped by category, with condensed mechanics and TypeScript examples). |
| [`jh3ady-design-patterns`](plugins/design-patterns) | Design patterns judgement first: the 23 Gang of Four patterns plus modern idioms (Null Object, Result/Either, Specification, functional patterns), framed by when to apply, when to refuse (the rule of three, no speculative abstraction), the minimal TypeScript form, and ownership by level so the generic mechanism lives here while its specialised application lives in hexagonal, CQRS, and DDD. |
| [`jh3ady-testing-strategy`](plugins/testing-strategy) | The macro test-portfolio view above the inner TDD loop: the shapes (pyramid, practical test pyramid, testing trophy, the ice-cream cone anti-pattern), the tiers (unit, integration, contract, end-to-end, acceptance), the size-versus-scope distinction from Software Engineering at Google, consumer-driven contract testing, coverage as a signal rather than a target, and flaky tests. |
| [`jh3ady-secure-coding`](plugins/secure-coding) | Secure coding prevention first: the secure-by-design mindset (Saltzer and Schroeder), the OWASP Proactive Controls 2024 as the what-to-do-while-coding checklist, the OWASP Top 10:2025 as the risk catalogue, ASVS 5.0.0 as the verification standard, and concrete practices for access control, authentication, injection, cryptography and secrets, configuration, the supply chain, exceptional conditions, logging, and SSRF. |
| [`jh3ady-markdown-conventions`](plugins/markdown-conventions) | Markdown formatting that defers to the project: a composable baseline (CommonMark, the markdownlint rule set, Prettier defaults) for how Claude writes markdown, plus a PostToolUse hook that reformats each edited file with the formatter the project already configures (dprint, Prettier, or markdownlint-cli2) and stays inert when none is set. |
| [`jh3ady-repository-conventions`](plugins/repository-conventions) | The standard files of a well-kept repository: README structure and tone, license, contributing guide, community health files (`.github/`), and AI agent instruction files (AGENTS.md, CLAUDE.md), following the majority conventions of popular repositories while deferring to maintainer style. |
| [`jh3ady-impeccable-paper`](plugins/impeccable-paper) | The Impeccable design craft adapted to Paper (paper.design): design-director quality standards, visual-world commitment, critique with heuristic scoring, refinement playbooks, design token extraction, and review-comment workflows, driven through the Paper MCP server on the canvas instead of code. |
| [`jh3ady-pragmatism`](plugins/pragmatism) | Pragmatism as the arbiter above every other principle: size design, architecture, abstraction, and technology to expected lifespan, scale, and reversibility, count the cost of build, carry, delay, and repair, prefer boring technology, treat quality as a negotiated requirement, and never mistake pragmatism for sloppiness; defines what every sibling plugin means by "applied pragmatically". |
| [`jh3ady-development-agents`](plugins/development-agents) | Two subagents for implementation work: a software engineer that works test-first and delivers production-grade code, committed when asked, and a read-only code reviewer, each preloading a core of engineering skills and loading architecture skills on demand. |

## Contributing

Issues and suggestions are welcome. Open an issue to report a problem or
propose a plugin.

## License

Released under the [MIT License](LICENSE). Individual plugins may carry
their own license; see each plugin's directory.
