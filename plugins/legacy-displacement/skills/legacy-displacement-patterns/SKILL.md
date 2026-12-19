---
name: legacy-displacement-patterns
description: >-
  This skill should be used when carrying out a legacy displacement at system scale with the Strangler Fig Application and the technical patterns of the Patterns of Legacy Displacement series (Cartwright, Horn, Lewis): routing traffic, messages, or events away from a legacy system to a new component, putting a new component behind a legacy interface so the old system does not notice, building temporary migration infrastructure, migrating a report or aggregation component off legacy tables, and cutting over from the old implementation to its replacement with a parallel run, a dark launch, or a canary release. Use it whenever traffic, events, or data have to be redirected from a running legacy system to new components, however it is phrased: "route some of these messages to the new service", "the old system must not notice", "the report reads the legacy tables directly", "switch over safely", "put a strangler in front of the old system", "intercepter les flux du legacy", "basculer sans risque vers le nouveau système", even when the pattern is not named. Not for deciding how to approach a displacement, its outcomes, or the choice and order of slices (use `legacy-displacement-method`), extracting one module of a modular monolith (use `modular-monolith`), changing untested code inside one codebase (use `legacy-code-changes` and `legacy-dependency-breaking`), or canary and dark launches of an ordinary release where no legacy system is being replaced.
---

# Legacy Displacement Patterns

Once a displacement knows what to move and in which order, these patterns move it: they create seams in a running
legacy system, redirect behaviour and data through them to new components, and cut over without stopping the business
(the *Patterns of Legacy Displacement* series, Cartwright, Horn, Lewis, martinfowler.com). Most of these patterns
cost some temporary software (Transitional Architecture); that cost buys lower risk and earlier value.

## Strangler Fig Application and the legacy seam

The **Strangler Fig Application** frames the whole catalogue. Begin with small additions, often new features, built on
top of yet separate from the legacy, then move behaviour from the legacy into the new code base over time; investment
and returns become gradual and visible (Fowler, *Strangler Fig*, 2024). Fowler's original 2004 entry already named Event
Interception as its fundamental strategy, and reduced risk as the main reason to prefer it over a cut-over rewrite.

A **legacy seam** is a place where the system's behaviour can be altered without editing source code at that place,
with an **enabling point** where the choice of behaviour is made; Fowler takes the term from Feathers. Seams serve
testing and observability, but their most valuable use in legacy work is redirecting flow to new modules: "Effective
legacy displacement is founded on introducing seams" (Fowler, *Legacy Seam*, 2024). The series finds seams in both
the technical and the business architecture; its case study pairs a technical seam (intercepting the messaging between
two systems) with a business seam (routing by product type) (Cartwright, Horn, Lewis, *Patterns of Legacy
Displacement*, 2024).

## Create seams and redirect

- **Event Interception**: intercept updates to system state and route some of them to a new component. Inventory the
  existing integration points (message consumers, HTTP APIs, SQL connections, batch jobs) and use them as seams, keeping
  changes to the legacy producers and consumers minimal. Mechanisms: message routing on headers or content, a reverse
  proxy, an API gateway, a script injected into a legacy web page (progressive enhancement), or a pre-commit database
  trigger, which needs great care because it may break an implicit contract. Change Data Capture (CDC) builds an event
  stream from the database transaction log; the page notes it is not strictly interception. Editing the caller instead
  avoids an extra component but loads the caller with the new contract, error handling, and monitoring. Using the
  Strangler Fig implies some form of Event Interception (Cartwright, Horn, Lewis, *Event Interception*, 2024).
- **Legacy Mimic**: the new system interacts with the legacy one so that the old system is not aware of any change,
  honouring an existing, often implicit, contract. A **Service Providing Mimic** wraps a new implementation behind a
  legacy interface; a **Service Consuming Mimic** collaborates with not-yet-replaced legacy through its existing
  interfaces, for example writing the new system's data into a legacy reporting database. A mimic often realises an
  anticorruption layer, but it is transitional: a translation layer that endures in the target architecture is an
  anticorruption layer, not a mimic (Cartwright, Horn, Lewis, *Legacy Mimic*, 2022).
- **Transitional Architecture**: software elements installed to ease the displacement and removed once it is done, like
  scaffolding on a renovation. Create a seam by placing a component in a communication path that can divert or duplicate
  traffic (Event Interception for events, Branch by Abstraction for APIs), then introduce mimics; where the legacy
  accesses data directly, replace that access with an API such as a Repository, or replicate state. Its value is faster
  time to value and reduced risk; compare it with the cost of building it, path by path, and make sure
  removal happens (Cartwright, Horn, Lewis, *Transitional Architecture*, 2022).

The messaging mechanisms come from Enterprise Integration Patterns (Hohpe, Woolf): a **Message Router** or
**Content-Based Router** decides, message by message, whether legacy or new consumers handle it; a **Wire Tap** copies
a flow to a new consumer without disturbing it; a **Message Translator** keeps the legacy format from leaking into the
new architecture. CDC streams row-level changes from the database log (a synthesis of Ibryam's Debezium migration
article, Red Hat Developer, 2021, and Ferri and Coggrave's mainframe seams article on martinfowler.com).

## Data and aggregation

- **Critical Aggregator**: combines data from different parts of the business to support critical decisions. Healthy,
  it loads source data without breaking other components' encapsulation. In legacy it degrades into an **Invasive
  Critical Aggregator** that reaches straight into source structures, depends on a safe time window, and freezes its
  sources in place (Cartwright, Horn, Lewis, *Critical Aggregator*, 2022).
- **Divert the Flow**: displace cross-organisation activities such as the aggregator first. Build a new implementation
  decoupled from upstream sources, fed at first through Event Interception or Revert to Source, then disable the legacy
  one, which frees the upstream systems to change. Map the data sources, learn how users actually use the reports
  (rebuilding bloated reports one for one is the Feature Parity trap), deliver one report at a time with parallel
  running, and monitor the feeds. The alternative, leaving the aggregator until last and feeding it with a Legacy Mimic,
  keeps new components coupled to legacy formats (Cartwright, Horn, Lewis, *Divert the Flow*, 2022).
- **Revert to Source**: trace data back past the legacy to the system it originates in and integrate with that source
  directly, in both directions of flow, which need not move together. It works best when the legacy passes data
  through broadly unchanged; respect the source system's capacity and availability, and fall back to Event Interception
  as far upstream as possible when a direct integration is impossible (Cartwright, Horn, Lewis, *Revert to Source*,
  2022).

## Cut over safely

- **Parallel run with reconciliation**: run the same production flow through old and new code, return the legacy
  response, and compare the results (Thoughtworks Technology Radar, *Parallel run with reconciliation*, 2020). The
  series names parallel running as a delivery strategy and applies it in Divert the Flow and Revert to Source, with
  reconciliation alerts when old and new diverge too far; expect mismatches, since legacy outputs often hide
  undiscovered bugs. Newman adds that only one implementation can be the source of truth, or side effects happen twice
  (InfoQ write-up of his QCon London talk, 2021).
- **Dark Launching**: call new or changed back-end behaviour from existing user interactions without users noticing,
  to assess load and performance before revealing it; it can also run old and new, compare, and return one answer. It
  suits processes that enhance existing interactions (Fowler, *Dark Launching*, 2020). The Event Interception case
  study dark launched a domain's services to reconcile their data with the legacy store before any consumer used them.
- **Canary Release**: roll the new version out to a small subset of users, then widen it as confidence grows; rollback
  is rerouting users to the old version. Pick users at random, internal users first, or by profile, or partition by
  region or brand; do not confuse it with A/B testing (Sato, *Canary Release*, 2014). It suits things users choose to
  do, where a dark launch does not (Fowler 2020).
- **Branch by Abstraction at sub-system scale**: keep an existing interface as the abstraction and swap the
  implementation behind it. In the series case study, the message queues and the JDBC writes to the master database
  served as that layer while flawed middleware was replaced (Cartwright, Horn, Lewis 2024; Fowler, *Branch By
  Abstraction*, 2014).

Avoid a **Stop the World cutover** (the series' intent line: suspend normal business activity while cutting over); the
overview traces failed programmes to single big-bang cut-over plans and favours incremental delivery (Cartwright,
Horn, Lewis 2024).

## Guardrails

- **Give every transitional component a removal plan** on the day it is built, with the event that retires it. Leftover
  scaffolding becomes the next legacy.
- **Prefer the seam closest to the source.** Intercepting upstream, or reverting to the originating system, depends
  less on legacy behaviour than tapping a flow after the legacy has transformed it.
- **CDC carries state changes, not business intent.** A row update is not a domain event; translate it before new
  components rely on it.
- **Agree worked examples before a parallel run.** Build expected outputs for given inputs with users beforehand, so
  each mismatch shows which system, old or new, is right.
- **Edit the caller when it is cheap and safe.** Add an interceptor only where it buys reversibility.
- **No Stop the World switch.** Move traffic in slices you can reverse.

## Relationship to other skills

- **`legacy-displacement-method`**: decides the outcomes, the slices, and their order; this skill carries each slice
  out.
- **`legacy-code-changes`** and **`legacy-dependency-breaking`** (`legacy-code`): code-level seams in Feathers' sense;
  when creating a seam means changing untested code inside one codebase, they take over.
- **`modular-monolith`**: extracting one module of a modular monolith into a service, with its module-level Strangler
  Fig; this skill owns the pattern at system scale.
- **`hexagonal-architecture`** and **`ddd-strategic-design`**: the anticorruption layer. A Legacy Mimic often realises
  one; a permanent anticorruption layer is not a mimic.
- **`refactoring-method`** (`refactoring` plugin): Branch by Abstraction at code scale; this skill uses it, and Parallel
  Change, at sub-system scale. Parallel Change at code scale has no owning skill in this catalogue; Sato's *Parallel
  Change* bliki entry is the reference.
- **`testing-strategy`**: contract tests and the shape of the suite around a displacement.

## Adapt to your context

This skill stays generic on purpose. Your estate will have its own integration technology, message broker, gateway,
Change Data Capture tooling, and release practices, which decide where a seam is cheapest and how traffic is switched.
Declare those in your own `CLAUDE.md` or a higher-priority skill, which overrides this baseline. This skill does not
impose them.

## Reference

Each pattern in depth (intent, forces, mechanism, variants, when to use and when not, costs, removal, the worked
example, a labelled TypeScript illustration, and the source URLs):

- `references/create-seams-and-redirect.md`: Event Interception, Legacy Mimic, Transitional Architecture, the
  Enterprise Integration Patterns and Change Data Capture mechanisms.
- `references/data-and-aggregation.md`: Critical Aggregator, Divert the Flow, Revert to Source.
- `references/cut-over-safely.md`: parallel run with reconciliation, Dark Launching, Canary Release, Branch by
  Abstraction at sub-system scale, and the Stop the World warning.
