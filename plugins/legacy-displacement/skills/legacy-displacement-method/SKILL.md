---
name: legacy-displacement-method
description: >-
  This skill should be used when replacing, modernising, or retiring a legacy system (a whole system a business runs on) and deciding how to approach it, applying the method of the Patterns of Legacy Displacement series (Cartwright, Horn, Lewis): agreeing business outcomes before choosing a technology, weighing a big-bang rewrite against an incremental replacement, deciding where to start, slicing the migration into independent parts (product lines, value streams, business capabilities), choosing which slice goes first, resisting the demand for the same features on a new stack (feature parity), defining when the old system can be switched off, and changing the organisation around it. Use it whenever the situation involves deciding how to move a business off an existing system, before any routing or cutover is designed, in any language, however it is phrased: "rewrite it from scratch", "replace our legacy system", "modernise the platform", "where do we start the migration", "how do we slice this migration", "it must do exactly what the old one does", "réécrire from scratch", "par où commencer la migration", even when the series is not named. Not for changing untested code inside one codebase (use `legacy-code-changes` and `legacy-dependency-breaking`), extracting one module of a modular monolith or splitting it into services (use `modular-monolith`), or the Strangler Fig Application and the interception, routing, parallel-run, and cutover mechanics of a displacement (use `legacy-displacement-patterns`).
---

# Legacy Displacement Method

## What displacement is

Legacy displacement replaces a legacy system piece by piece while it keeps running and the business keeps changing,
pushing the old system aside rather than swapping it for the same features on new technology (the *Patterns of Legacy
Displacement* series, Cartwright, Horn, Lewis, martinfowler.com; Thoughtworks Technology Podcast, *Part one*, 2022).
Legacy is defined by business friction, not by age: a slow time to market, a rising cost of change, a high running cost;
recently written software can be legacy (Cartwright, Horn, GOTO Unscripted, 2022).

The series opens on the *legacy replacement treadmill*: one organisation ran three-to-five-year modernisation programmes
one after another, each overtaken by changing business needs, so big-bang work was abandoned or newer technology was
layered on top, and no legacy got decommissioned. The authors put technology at no more than half of the legacy problem
(Cartwright, Horn, Lewis, *Patterns of Legacy Displacement*, 2021, revised 2024).

## The four activities

The series organises its patterns under four activities, done somewhat in sequence but mostly iteratively over the life
of the organisation (Cartwright, Horn, Lewis 2024). Their ordering does not imply a sequence (Fowler,
*Strangler Fig*, 2024):

1. **Understand the outcomes you want to achieve.**
2. **Decide how to break the problem into smaller parts.**
3. **Successfully deliver the parts.**
4. **Change the organisation to allow this to happen on an ongoing basis.**

## Start from outcomes

Agree the outcomes before starting. Different parts of an organisation often hold different views, and most initiatives
pursue several outcomes, so identify which are the priority, then revisit them regularly to keep alignment (Cartwright,
Horn, Lewis 2024; Fowler 2024). The outcome types the overview lists:

- **Reducing the cost of change**: business changes now cost far more than their benefit, and the state of the
  technology dictates the size of change the business can make.
- **Improving the business process**: processes have co-evolved with the legacy's constraints and with off-system
  workarounds, so changing the process means changing the technology.
- **Retiring an old system**: justified by business impact (run cost, risk from lost support or knowledge), not by age.
- **Imminent disruption**: a regulator or a competitor forces a change the organisation can no longer make at a
  proportionate cost.
- **Newer technology**: not a valid reason on its own. Choose technology to meet business needs, avoid choices that
  cannot be redone within two to three years, and beware *Netflix Envy*, copying a large technology company's
  technology and ways of working along with a complexity and cost most businesses do not need.

## Break the problem up

Find seams in the business architecture and the technical architecture together: map the current solution onto business
capabilities, then check which needs can be extracted and delivered independently with minimal dependencies. Looking at
the technology or the processes in isolation is what leads organisations to rule this out, and the alternatives too
often end in Feature Parity and big-bang releases (Cartwright, Horn, Lewis 2024).

- **Get a view of the landscape first**, quickly, without drowning in detail. Collaborative techniques such as Event
  Storming, Wardley Mapping, Business Capability Mapping, and Domain Mapping show how business concepts map onto the
  systems.
- **Do not stop discovery at the legacy boundary.** Talk to users: they expose the workarounds and the shadow IT (Access
  databases, spreadsheets) that actually run part of the business.
- **Compare several slicing strategies** with the business, three or four, and accept the trade-offs; there is rarely
  one clean slice. Seams can follow product lines, user cohorts, content types, business process steps, or business
  capabilities (Thoughtworks Technology Podcast, *Part two*, 2022). Slicing by technical layer (database, logic, user
  interface) stalled in practice (GOTO Unscripted 2022).

**Extract Product Lines** is the full pattern for this activity (Cartwright, Horn, Lewis, *Extract Product Lines*,
2021). One physical system serving several products drifts into over-genericity, and its testing effort grows
combinatorially with the products it serves. Its five steps:

1. Identify the product lines; each becomes a thin slice to build or migrate.
2. Identify the capabilities they share, keeping shared capabilities as few as possible.
3. Choose who goes first by business risk: the authors prefer the **second riskiest** product line, substantial enough
   to hold the business's attention and funding, not so risky that a problem threatens the business.
4. Identify the target architecture for that slice only.
5. Identify the technical migration strategy, which is where `legacy-displacement-patterns` takes over.

Draft stubs in the series, intent only: **Extract Value Streams** (separate key value streams), **Value Stream Map**
(how users accomplish their work), **Event Storming** (understand business processes), **Create Town Plan** and
**Identify Business Capabilities** (both: stable parts of the organisation to structure teams and software around).

## Do not chase Feature Parity

**Feature Parity** replicates a legacy system's functionality on a new technology stack, answering every "what should it
do?" with "do what the existing system does" (Cartwright, Horn, Lewis, *Feature Parity*, 2021). It looks like the
low-disruption route, and it usually fails: defining the "as is" alone is a huge effort, legacy systems accumulate
features nobody uses, workarounds for old bugs have become requirements, and a design fixed under constraints from ten
or twenty years ago rarely deserves copying. The authors do not recommend it, and the Thoughtworks Technology Radar
placed legacy migration feature parity on Hold (2019, 2020). Step back instead: understand what users need now and
prioritise against business outcomes.

The page accepts two cases, and even there the need is usually local to part of the system:

- **Highly optimised power-user interfaces**, where a loss of operator effectiveness is intolerable.
- **Behaviour defined by a well-known specification**, such as a scientific or engineering solver, where a given input
  must give a given output.

When parity is genuinely required, scope it (system surveys, archaeology, instrumentation of actual usage), verify it
(executable specifications around the existing algorithms, executable contracts for its interfaces, proxy recording and
replay), and track progress by complete end-to-end business processes rather than by menu items. The reference details
each technique.

## Deliver the parts

Replace the isolated parts one at a time. Small components mean less risk, an earlier return on investment, and learning
that improves later decisions; the transitional architecture this requires is code that will be thrown away, and its
cost is outweighed by the reduced risk and earlier value (Fowler 2024). Make that trade-off explicit: quantify what the
business values in the risk mitigation against the cost of the transitional work (Cartwright, Horn, Lewis 2024).

Decide upfront what "done" means. A displacement can stop when moving a function costs more than it earns over a set
period, which sometimes means retiring a product line instead. Stopping reliance on the legacy can precede
decommissioning it, and business, operations, and finance may each declare done at different times; organisations that
never define switch-off criteria accumulate layers of legacy. Temporarily disabling a component (a scream test) reveals
the users still relying on it (Thoughtworks Technology Podcast, *Part two*, 2022).

The interception, redirection, data, and cutover techniques live in the sibling skill `legacy-displacement-patterns`.

## Change the organisation

- **Mind Conway's Law.** Teams organised around the legacy solution may need reorganising, through the Inverse Conway
  Maneuver, to match the new architecture (Cartwright, Horn, Lewis 2024).
- **Expect corporate antibodies.** Parts of the organisation spot something new and act to reject it: unchanged change
  control, change boards, and release cycles pull a programme back into slow batches (Cartwright, Horn, Lewis 2024;
  Thoughtworks Technology Podcast, *Part one*, 2022).
- **Bring finance into the room** to see where value is generated; teams sometimes migrate functionality that loses
  money (Thoughtworks Technology Podcast, *Part one*, 2022).
- **Paradigm change needs three conditions**, after Goldratt (author of *The Goal*): real pressure to improve results,
  everything within the old paradigm already tried, and help with the first step (Cartwright, Horn, Lewis 2024).

Change only the technology and expect to replace the system again within a few years. Draft stubs in the series, intent
only: **Build as you mean to continue** and **Incremental Displacement** (both: create the replacement the way you need
to continue once it is live), **New Co** (a new company to pursue a market disruption), **Protected Pilot** (a pilot for
new work, detached from normal corporate governance).

## Guardrails

- **Outcomes before technology.** A new stack is a means. If nobody can name the business outcome, the programme is not
  ready to start.
- **Displace only what carries business friction.** Legacy is friction, not age; a stable part that costs little to run
  and rarely changes can stay where it is.
- **A small system with low friction may not deserve a displacement programme at all.** The method pays for its
  transitional architecture with reduced risk on large, friction-heavy systems; weigh that cost before applying it.
- **Never slice by technical layer** (database, logic, user interface). Business and technical seams, found together,
  are the slicing lines; a layer-by-layer migration delivers nothing usable until every layer is done.
- **Release from the start.** Frequent releases are the only proof that frequent releases are possible (GOTO Unscripted
  2022).
- **Name the switch-off criteria before the first slice ships**, or the legacy never gets turned off.

## Relationship to other skills

- **`legacy-displacement-patterns`**: the technical catalogue that carries a displacement out (Strangler Fig
  Application at system scale, Event Interception, Legacy Mimic, Transitional Architecture, Revert to Source, Divert the
  Flow, Critical Aggregator, safe cutover). This skill decides what to move and in which order; that one moves it.
- **`legacy-code-changes`** and **`legacy-dependency-breaking`** (`legacy-code`): when a displacement step has to
  change untested code inside one codebase, Feathers' method takes over at code scale.
- **`modular-monolith`**: extracting one module of a modular monolith into a service is a module-level move, not a
  system displacement.
- **`ddd-strategic-design`**: subdomains and bounded contexts are natural seams for breaking the problem up.
- **`ddd-event-storming`**: the workshop technique for understanding the business processes the legacy supports.

## Adapt to your context

This skill stays generic on purpose. Your organisation will have its own outcome metrics, funding model, governance,
and appetite for risk, which decide how slices are chosen and when a displacement is done. Declare those in your own
`CLAUDE.md` or a higher-priority skill, which overrides this baseline. This skill does not impose them.

## Reference

For the method in depth (the outcome types with the authors' examples, the Extract Product Lines insurer case, the
Feature Parity scoping, verification, and tracking techniques with their examples, defining done, the organisational
points, and the source URLs), read `references/legacy-displacement-method.md`.
