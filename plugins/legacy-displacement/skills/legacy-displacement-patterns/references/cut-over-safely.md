# Cut Over Safely: Reference

Deeper background for the "Cut over safely" section of the
`legacy-displacement-patterns` skill. The skill body holds the one-paragraph
summaries; this file holds the techniques in full (parallel run with
reconciliation, Dark Launching, Canary Release, Branch by Abstraction and
Parallel Change at sub-system scale), the warning against a Stop the World
cutover, one labelled TypeScript illustration, and the sources.

The sources of this group differ from the other two reference files, and each
entry says which ones it rests on:

- **Parallel run with reconciliation has no page** in the *Patterns of Legacy
  Displacement* series (Cartwright, Horn, Lewis, martinfowler.com). It is
  reconstructed here from mentions on the series' full pages and from the
  Thoughtworks Technology Radar entry those pages link to, with Sam Newman's
  public talk write-ups as a secondary source.
- **Dark Launching and Canary Release** are draft pages in the series. Their
  bodies are not used and the pages are not linked; each entry gives only the
  intent line from the overview's pattern table, marked as a draft, and is
  otherwise defined from the bliki entries (Sato 2014, Fowler 2020).
- **Branch by Abstraction and Parallel Change** are bliki techniques, not
  series patterns. This file covers them at sub-system scale only.

Attribution is per page. Words in quotation marks are the sources' own
wording. Where a point is this plugin's reading rather than a source's text,
it is marked as an inference. The sources contain no code: the TypeScript in
this file illustrates a mechanism a source describes and never comes from the
series.

## Table of contents

1. [Parallel run with reconciliation](#1-parallel-run-with-reconciliation)
2. [Dark Launching](#2-dark-launching)
3. [Canary Release](#3-canary-release)
4. [Branch by Abstraction and Parallel Change at sub-system scale](#4-branch-by-abstraction-and-parallel-change-at-sub-system-scale)
5. [Stop the World cutover: a warning](#5-stop-the-world-cutover-a-warning)
6. [Choosing within this group](#6-choosing-within-this-group)
7. [Sources](#7-sources)

---

## 1. Parallel run with reconciliation

Sources: Thoughtworks Technology Radar, *Parallel run with reconciliation*
(Trial, October 2020); mentions on the series' overview and on the *Divert the
Flow*, *Revert to Source* and *Event Interception* pages; the *Dark Launching*
and *Branch By Abstraction* bliki entries; Newman, through the InfoQ article
adapted from his QCon London talk (2021).

The series has no page for this technique: it names parallel running and uses
it inside other patterns, but gives no mechanism, steps, costs or failure
modes of its own. What follows presents it as a cross-cutting technique the
series mentions, defined by the Radar entry, not as a documented pattern of
the series.

### Intent

Run the same production flow through the old and the new code, return the
legacy response, and compare the results to gain confidence in the new code
(Thoughtworks Technology Radar, *Parallel run with reconciliation*, 2020).

### Problem and forces

- **A replacement must earn trust before it takes over.** The series' overview
  names parallel run among several successful delivery strategies. In its
  middleware case study, a new v2 API plus callbacks on the legacy storefront
  "enabled the legacy implementation and the new implementation to be run in
  parallel" (Cartwright, Horn, Lewis, *Patterns of Legacy Displacement*,
  2024).
- **Key numbers must keep matching.** When a reporting capability is
  replaced, parallel running may be needed so the business can confirm that
  key numbers match during the initial implementation (Cartwright, Horn,
  Lewis, *Divert the Flow*, 2022).
- **The legacy may transform data silently.** When the new component
  integrates with the originating source rather than with the legacy, parallel
  running and reconciliation confirm that the legacy was not quietly changing
  the data on the way, especially when data reaches several end points by
  different paths and must produce the same results (Cartwright, Horn, Lewis,
  *Revert to Source*, 2022).
- **The legacy is not a perfect oracle.** Legacy reports often contain
  undiscovered bugs, so new outputs rarely match exactly, and mismatches are
  hard to diagnose without understanding the legacy implementation (*Divert
  the Flow*).
- **Side effects must not happen twice.** Both implementations are invoked,
  but only one can be the source of truth; otherwise side effects double, for
  example two emails sent (Newman, InfoQ article adapted from his QCon London
  talk, 2021).

### Mechanism

Assembled from the sources named on each step; the series itself does not
give these steps.

1. **Choose the authoritative implementation.** Usually the old one stays the
   source of truth (Newman 2021), and its response is the one returned
   (Radar 2020).
2. **Send the same production flow through both** (Radar 2020).
3. **Compare.** Compare the results, and also cross-functional behaviour such
   as response time (Radar 2020), latency and error rate (Newman 2021).
4. **Reconcile.** Investigate each mismatch, expecting some to come from bugs
   in the legacy rather than in the new code (*Divert the Flow*). How *Divert
   the Flow* prepares for this, with worked examples of expected outputs agreed
   with users, is summarised in `data-and-aggregation.md`.
5. **Cut over, and keep watching.** After cutover, leave parallel running in
   place for a while and use reconciliation tools that alert when old and new
   diverge too far (*Divert the Flow*).
6. **Retire the old implementation** once results have stayed acceptable over
   a sustained period (Newman 2021).

### Variants

- **Live comparison in production.** The Radar's form. It notes that recent
  implementations build on canary releases and feature toggles and add
  experimentation and data analysis on live results, and credits GitHub's
  Scientist tool; Newman cites the same tool.
- **Comparison in test environments.** Feature flags can run a new supplier in
  test environments to compare its behaviour with the flawed one; Fowler
  reports Steve Smith's variant, which verifies that both implementations
  return the same results (Fowler, *Branch By Abstraction*, 2014).
- **Through a dark launch.** Dark launching can enable parallel running of a
  reimplemented feature: call old and new, compare the results, and return
  only one answer (Fowler, *Dark Launching*, 2020; section 2).
- **Before any consumer exists.** In the *Event Interception* worked example,
  the new services of one domain were dark launched with no consumers, to
  validate that data migration and synchronisation reached full parity with
  the legacy store; issues found by the reconciliation checks were fixed
  without business impact (Cartwright, Horn, Lewis, *Event Interception*, 2024).
- **Report by report, cohort by cohort.** *Divert the Flow* parallel runs the
  reports already delivered, with beta users, while the rest are built, and
  migrates by user cohort, then a parallel period, then cutover.
- **Under another name.** The mainframe article by Ferri and Coggrave on
  martinfowler.com calls the practice Dual Run.

### When to use it

The sources use it whenever the outputs of the new implementation must agree
with the legacy before, during and for a while after cutover: key business
numbers (*Divert the Flow*), data that may be transformed inside the legacy
(*Revert to Source*), and data migration and synchronisation (*Event
Interception*).

### When not to use it

The sources are silent. The nearest constraint is Newman's: only one
implementation can be the source of truth, so a new path that cannot avoid
external side effects cannot simply run alongside the old one.

### Costs and risks

- Mismatches are hard to diagnose without understanding the legacy, and the
  legacy's own bugs produce some of them (*Divert the Flow*).
- Doubled side effects when both paths are allowed to act (Newman 2021).
- *Inference*, not stated by the sources: two implementations run for the
  same work for the whole period, so the period has a running cost, which the
  retirement step in Newman's description bounds.

### How it ends

The old implementation is removed after sustained acceptable results (Newman
2021). In *Divert the Flow*, parallel running continues for a period after
cutover, with reconciliation alerts, before the new implementation stands on
its own.

### Worked example

The series gives no end-to-end example of its own. Its uses are those above:
the middleware case study's v2 API and callbacks (overview), report-level
parallel running in *Divert the Flow* (summarised in
`data-and-aggregation.md`), and the reconciliation of a dark-launched domain in
*Event Interception* (summarised in `create-seams-and-redirect.md`).

### Related patterns

- **Dark Launching** (section 2) and **Canary Release** (section 3), on which
  live implementations build (Radar 2020).
- **Branch by Abstraction** (section 4): its bliki entry compares the old
  and the new supplier behind the abstraction (Fowler 2014).
- **Divert the Flow, Revert to Source** (`data-and-aggregation.md`) and
  **Event Interception** (`create-seams-and-redirect.md`), the host patterns
  that use it.

### TypeScript illustration: a parallel run comparator recording mismatches

*Illustration of a mechanism, not code from the series.* It shows the
mechanism the Technology Radar entry *Parallel run with reconciliation*
describes (the same request goes through old and new code, the legacy response
is returned, the results are compared), with Newman's rule that only one
implementation is the source of truth. The choices below are this
illustration's own:

- both paths start at the same time, and the comparison happens after the
  legacy response has been returned, so it never delays it;
- every comparison is recorded, matches included, so that reconciliation can
  measure how often the two diverge as well as inspect each case;
- the example `Quote` type and its comparator are invented for the
  illustration.

```typescript
const MAX_RECORDED_DIFFERENCES = 10;
const MAX_VALUE_LENGTH = 64;

// One field on which the two implementations disagree, already rendered as
// short strings so that a record can never carry a whole response.
interface FieldDifference {
  readonly field: string;
  readonly legacy: string;
  readonly candidate: string;
}

type ComparisonOutcome =
  | { readonly kind: "match" }
  | {
      readonly kind: "mismatch";
      readonly differences: readonly FieldDifference[];
      readonly omittedDifferences: number;
    }
  | { readonly kind: "candidate-failed"; readonly cause: string }
  | { readonly kind: "candidate-timed-out"; readonly timeoutMs: number };

interface ComparisonRecord {
  readonly operation: string;
  readonly correlationId: string;
  readonly legacyMs: number;
  readonly candidateMs: number;
  readonly outcome: ComparisonOutcome;
}

// Stores every comparison, matches included, so that reconciliation can
// report mismatch rates as well as individual mismatches.
interface ComparisonRecorder {
  record(entry: ComparisonRecord): Promise<void>;
}

// Implementations must not throw: the parallel run logs from places where a
// throwing logger would replace the legacy error or reject unobserved.
interface Logger {
  info(event: string, fields: Readonly<Record<string, string>>): void;
  warn(event: string, fields: Readonly<Record<string, string>>): void;
  error(event: string, fields: Readonly<Record<string, string>>): void;
}

type LegacyPath<Request, Response> = (request: Request) => Promise<Response>;

// The candidate must be free of external side effects (no writes, no
// messages sent): only the legacy path is the source of truth.
type CandidatePath<Request, Response> = (
  request: Request,
  signal: AbortSignal,
) => Promise<Response>;

type Comparator<Response> = (
  legacy: Response,
  candidate: Response,
) => readonly FieldDifference[];

type CandidateResult<Response> =
  | { readonly kind: "returned"; readonly response: Response; readonly elapsedMs: number }
  | { readonly kind: "failed"; readonly cause: string; readonly elapsedMs: number }
  | { readonly kind: "timed-out"; readonly elapsedMs: number };

const TIMED_OUT = Symbol("timed-out");

function bounded(value: string): string {
  return value.length <= MAX_VALUE_LENGTH ? value : `${value.slice(0, MAX_VALUE_LENGTH)}...`;
}

// Total: some thrown values (an object without a prototype, for example)
// throw again when converted to a string.
function describe(error: unknown): string {
  try {
    return error instanceof Error ? `${error.name}: ${error.message}` : String(error);
  } catch {
    return "unprintable thrown value";
  }
}

class ParallelRun<Request, Response> {
  constructor(
    private readonly operation: string,
    private readonly legacy: LegacyPath<Request, Response>,
    private readonly candidate: CandidatePath<Request, Response>,
    private readonly compare: Comparator<Response>,
    private readonly recorder: ComparisonRecorder,
    private readonly logger: Logger,
    private readonly candidateTimeoutMs: number,
  ) {
    if (!Number.isFinite(candidateTimeoutMs) || candidateTimeoutMs <= 0) {
      throw new RangeError("candidateTimeoutMs must be a positive number");
    }
  }

  // Returns exactly what the legacy path returns, or throws what it throws.
  async handle(request: Request, correlationId: string): Promise<Response> {
    const id = bounded(correlationId);
    const candidateController = new AbortController();
    const pendingCandidate = this.runCandidate(request, candidateController);
    const legacyStarted = Date.now();
    let legacyResponse: Response;
    try {
      legacyResponse = await this.legacy(request);
    } catch (error: unknown) {
      // Nothing will be compared, so the candidate's work is stopped now
      // rather than left running until its timeout.
      candidateController.abort();
      this.logger.info("parallel-run.not-compared-legacy-failed", {
        operation: this.operation,
        correlationId: id,
      });
      throw error;
    }
    const legacyMs = Date.now() - legacyStarted;
    // Not awaited: the comparison never delays the legacy response, and
    // compareAndRecord handles all of its own failures.
    void this.compareAndRecord(pendingCandidate, legacyResponse, id, legacyMs);
    return legacyResponse;
  }

  // Never rejects: a failure or a timeout of the candidate becomes a result.
  private async runCandidate(
    request: Request,
    controller: AbortController,
  ): Promise<CandidateResult<Response>> {
    const started = Date.now();
    let timer: ReturnType<typeof setTimeout> | undefined;
    const timeout = new Promise<typeof TIMED_OUT>((resolve) => {
      timer = setTimeout(() => resolve(TIMED_OUT), this.candidateTimeoutMs);
    });
    try {
      const result = await Promise.race([this.candidate(request, controller.signal), timeout]);
      if (result === TIMED_OUT) {
        controller.abort();
        return { kind: "timed-out", elapsedMs: Date.now() - started };
      }
      return { kind: "returned", response: result, elapsedMs: Date.now() - started };
    } catch (error: unknown) {
      return { kind: "failed", cause: bounded(describe(error)), elapsedMs: Date.now() - started };
    } finally {
      clearTimeout(timer);
    }
  }

  private async compareAndRecord(
    pendingCandidate: Promise<CandidateResult<Response>>,
    legacyResponse: Response,
    correlationId: string,
    legacyMs: number,
  ): Promise<void> {
    try {
      const candidate = await pendingCandidate;
      const outcome = this.outcomeOf(candidate, legacyResponse);
      await this.recorder.record({
        operation: this.operation,
        correlationId,
        legacyMs,
        candidateMs: candidate.elapsedMs,
        outcome,
      });
      if (outcome.kind !== "match") {
        this.logger.warn("parallel-run.divergence", {
          operation: this.operation,
          correlationId,
          outcome: outcome.kind,
        });
      }
    } catch (error: unknown) {
      // The legacy response has already been returned; a broken comparator or
      // recorder is reported loudly, never turned into a failed request.
      this.logger.error("parallel-run.comparison-failed", {
        operation: this.operation,
        correlationId,
        cause: bounded(describe(error)),
      });
    }
  }

  private outcomeOf(
    candidate: CandidateResult<Response>,
    legacyResponse: Response,
  ): ComparisonOutcome {
    switch (candidate.kind) {
      case "failed":
        return { kind: "candidate-failed", cause: candidate.cause };
      case "timed-out":
        return { kind: "candidate-timed-out", timeoutMs: this.candidateTimeoutMs };
      case "returned": {
        const differences = this.compare(legacyResponse, candidate.response);
        if (differences.length === 0) {
          return { kind: "match" };
        }
        return {
          kind: "mismatch",
          differences: differences.slice(0, MAX_RECORDED_DIFFERENCES).map((difference) => ({
            field: bounded(difference.field),
            legacy: bounded(difference.legacy),
            candidate: bounded(difference.candidate),
          })),
          omittedDifferences: Math.max(0, differences.length - MAX_RECORDED_DIFFERENCES),
        };
      }
    }
  }
}

// An example comparator, for a quote that both implementations compute.
interface Quote {
  readonly premiumCents: number;
  readonly decision: "accept" | "refer" | "decline";
}

function compareQuotes(legacy: Quote, candidate: Quote): readonly FieldDifference[] {
  const differences: FieldDifference[] = [];
  if (legacy.premiumCents !== candidate.premiumCents) {
    differences.push({
      field: "premiumCents",
      legacy: String(legacy.premiumCents),
      candidate: String(candidate.premiumCents),
    });
  }
  if (legacy.decision !== candidate.decision) {
    differences.push({ field: "decision", legacy: legacy.decision, candidate: candidate.decision });
  }
  return differences;
}
```

What the code does, step by step:

- `handle` creates the `AbortController` that governs the candidate, starts
  the candidate path, then awaits the legacy path. It returns exactly what the
  legacy path returns. If the legacy path throws, `handle` aborts the
  candidate through that controller, since no comparison will be made, logs
  that fact, and rethrows the legacy error unchanged, so callers see what they
  would see without the parallel run. The aborted candidate's result is
  discarded.
- `runCandidate` never rejects. It races the candidate against a timeout; on
  timeout it aborts the candidate through the controller's `AbortSignal` and
  reports `timed-out`. A thrown error, synchronous or not, becomes a `failed`
  result whose cause is capped at 64 characters (plus an ellipsis when cut).
  `describe`, which renders the cause, cannot itself throw: a value that
  cannot be converted to a string becomes "unprintable thrown value". The
  timer is always cleared.
- `compareAndRecord` is not awaited by `handle`. It waits for the candidate's
  result, turns it into an outcome (`match`, `mismatch`,
  `candidate-failed`, `candidate-timed-out`), records it with both durations,
  then logs a warning for every outcome other than a match.
- A mismatch keeps at most 10 differing fields, each field name and value
  capped at 64 characters, and counts the fields it left out. The
  correlation identifier is capped the same way. No record or log entry can
  carry a whole response or an unbounded value.
- If the comparator or the recorder throws, `compareAndRecord` logs the
  failure at error level with its capped cause. The request has already been
  answered from the legacy path, so the failure is reported, not propagated.
- The `Logger` contract, stated in a comment, is that logging never throws:
  `handle` logs just before rethrowing the legacy error, and
  `compareAndRecord` logs in its last catch, where a throwing logger would
  replace that error or leave a rejection nobody observes.
- The constructor refuses a timeout that is not a positive number.

The comparator decides what counts as a difference, so any tolerance belongs
there; *Divert the Flow* expects new outputs rarely to match the legacy
exactly. Alerting when old and new diverge too far, the reconciliation tooling
*Divert the Flow* describes, would read the recorded outcomes; the
illustration leaves it out to stay small. The candidate path must be free of
external side effects, as the comment on `CandidatePath` states: this is
Newman's single source of truth rule, and the code cannot enforce it.

---

## 2. Dark Launching

Source: Fowler, *Dark Launching* (2020),
https://martinfowler.com/bliki/DarkLaunching.html.

The series also lists Dark Launching among its delivery patterns, but its page
is a draft: it is not used here, and not linked.

### Intent

Call new or changed back-end behaviour from existing user interactions
without users noticing, to assess its load and performance before announcing
the capability (Fowler, *Dark Launching*, 2020).

In the series, the overview's pattern table gives the draft pattern the
intent "Call a new back end feature without using results in order to assess
its performance impact" (Cartwright, Horn, Lewis, *Patterns of Legacy
Displacement*, 2024; draft in the source).

### Problem and forces

The load and performance impact of new back-end behaviour has to be assessed
before the capability is announced. Dark launching exercises the behaviour
from existing user interactions, as in production, while users notice
nothing (Fowler 2020).

### Mechanism

Fowler's example is cross-sell recommendations at checkout:

1. **Build the feature without a user interface,** behind a Keystone Interface.
2. **Call it from the existing flow.** Modify the checkout flow to call the
   recommendation engine as it would in production, and discard the results.
3. **Keep a switch.** Put the call behind a Feature Flag, so it can be turned
   off quickly if performance suffers.
4. **Tune** the feature under real load.
5. **Reveal it** by adding the keystone.

### Variants

- **Parallel running.** Call the old and the new implementation of a
  reimplemented feature, compare the results, and return only one answer
  (Fowler 2020); section 1 develops this.
- **A loose term.** Fowler notes that the term has suffered semantic
  diffusion: some use "dark launch" for a canary release or other partial
  release strategies. In this file it keeps Fowler's meaning.

### When to use it

For processes that enhance existing interactions, such as a recommendation
inside an existing checkout (Fowler 2020).

### When not to use it

For things users choose to do; for those, Fowler points to Canary Release
(section 3).

### Costs and risks

The bliki entry names one risk, a performance impact on the existing flow,
and its mitigation, the Feature Flag that switches the call off. It is
otherwise silent on costs.

### How it ends

The dark launch ends when the keystone is added and the capability is
revealed (Fowler 2020). The entry does not say what happens to the flag
afterwards.

### Worked example

Fowler's checkout recommendations above. In the series, the *Event
Interception* worked example starts by dark launching the services of one
domain, with no consumers, to validate data migration and synchronisation
against the legacy store before any consumer used them (Cartwright, Horn,
Lewis, *Event Interception*, 2024; summarised in
`create-seams-and-redirect.md`).

### Related patterns

- **Keystone Interface, Feature Flag:** the building blocks of Fowler's
  mechanism.
- **Canary Release:** the choice for things users choose to do.
- **Parallel run with reconciliation:** the comparing variant (section 1).
- **Event Interception:** the series' use of a dark launch as the first stage
  of extracting a domain.

---

## 3. Canary Release

Source: Sato, *Canary Release* (2014),
https://martinfowler.com/bliki/CanaryRelease.html.

The series also lists Canary Release among its delivery patterns, but its page
is a draft: it is not used here, and not linked.

### Intent

Reduce the risk of introducing a new version of software in production by
rolling it out slowly to a small subset of users before rolling it out to the
whole infrastructure (Sato, *Canary Release*, 2014).

In the series, the overview's pattern table gives the draft pattern the
intent "Roll out a change to a subset of users" (Cartwright, Horn, Lewis,
*Patterns of Legacy Displacement*, 2024; draft in the source).

### Problem and forces

Introducing a new version in production carries risk. Sato presents canary
release as an early warning: the name comes from the canaries once taken into
coal mines. Ramping up load while monitoring metrics also allows capacity
testing in production with a safe rollback, instead of a separate capacity
environment (Sato 2014).

### Mechanism

1. **Deploy without traffic.** As with Blue Green Deployment, deploy the new
   version to part of the infrastructure, with no users routed to it.
2. **Route a few selected users** to the new version.
3. **Widen as confidence grows:** more servers, more users.
4. **Roll back by rerouting** users to the old version if a problem appears.

Rollout can use Phoenix Servers, or new infrastructure built with Immutable
Servers (Sato 2014).

### Variants

- **How users are selected:** a random sample; internal users and employees
  first; a profile or demographic.
- **Partitioning instead of routing.** In large distributed settings,
  partition by region or by brand. Sato reports that Facebook uses several
  canaries, the first one internal only, with all feature flags on.
- **Other names:** phased rollout, incremental rollout.
- **Automatic rollback.** Rolling back automatically on a statistically
  significant regression in business metrics is called a "cluster immune
  system" (Sato, citing IMVU).

### When to use it

To reduce the risk of a new version in production, and to test capacity in
production with a safe rollback (Sato 2014); in particular for things users
choose to do, where a dark launch does not apply (Fowler, *Dark Launching*,
2020).

### When not to use it

Not as an A/B test. A canary detects regressions, in minutes to hours; an A/B
test checks a hypothesis and needs days to reach significance; mixing the two
can corrupt the results (Sato 2014). The entry is otherwise silent on when not
to use a canary.

### Costs and risks

- Several versions run at the same time; keep their number low.
- Software installed on user devices is hard to canary; use Parallel Change on
  the back end and monitor client versions.
- Database changes need Parallel Change, so that the schema supports both
  versions (Sato 2014; section 4).

### How it ends

Sato defines canary release as an application of Parallel Change: the migrate
phase lasts until all users are on the new version, then the old
infrastructure is decommissioned.

### Worked example

Sato's entry gives none beyond the user selection strategies. In the series,
two examples ramp traffic in the same way without using the name, so reading
them as canary releases is an *inference*: the insurer example redirects 1, 5,
10 and up to 100 percent of traffic over several weeks (Cartwright, Horn,
Lewis, *Extract Product Lines*, 2021), and the overview's middleware case study
routes product types to the new components progressively (Cartwright, Horn,
Lewis, *Patterns of Legacy Displacement*, 2024).

### Related patterns

- **Parallel Change:** canary release is one of its applications (section 4).
- **Blue Green Deployment, Phoenix Servers, Immutable Servers:** deployment
  techniques the mechanism builds on.
- **Dark Launching:** the choice for behaviour that enhances existing
  interactions (section 2).
- **Parallel run with reconciliation:** live implementations build on canary
  releases (Radar 2020; section 1).

---

## 4. Branch by Abstraction and Parallel Change at sub-system scale

Sources: Fowler, *Branch By Abstraction* (2014),
https://martinfowler.com/bliki/BranchByAbstraction.html; Sato, *Parallel
Change* (2014), https://martinfowler.com/bliki/ParallelChange.html; the
series' overview for the sub-system use; Newman, through InfoQ write-ups
(2020, 2021).

Both techniques also work inside one codebase, on a class or a method. At
code scale, Branch by Abstraction belongs to the `refactoring-method` skill
(`refactoring` plugin); Parallel Change at code scale has no owning skill in
this catalogue, and Sato's *Parallel Change* bliki entry is the reference for
it. This section covers them only where the unit being swapped is a
sub-system, such as integration middleware, a persistence layer, or a remote
API.

### Intent

- **Branch by Abstraction:** make a large-scale change gradually while still
  releasing regularly, by putting an abstraction in front of the current
  supplier and swapping implementations behind it (Fowler, *Branch By
  Abstraction*, 2014). Paul Hammant introduced the term, crediting Stacy
  Curl, in favour of trunk-based development.
- **Parallel Change**, also called expand and contract: implement a
  backward-incompatible change to an interface safely, in three phases (Sato,
  *Parallel Change*, 2014).

### Problem and forces

- A large change cannot stop delivery: the system must build and run at all
  times so continuous delivery continues (Fowler 2014).
- Clients of an interface cannot all move at once, especially external ones
  (Sato 2014).
- At sub-system scale, in the overview's case study, the team faced
  integration middleware that had to be replaced without disrupting
  operations (below).

### Mechanism

Branch by Abstraction (Fowler 2014):

1. Create an abstraction layer that captures one section of the client code's
   interaction with the current supplier, and route that section through it.
2. Move all client code onto the layer, improving the supplier's unit test
   coverage through it.
3. Build a new supplier for one part of the clients, behind the same
   abstraction, and switch that part.
4. Swap gradually until all clients use the new supplier, then delete the old
   supplier and, optionally, the abstraction.

Parallel Change (Sato 2014):

1. **Expand:** support the old and the new interface side by side.
2. **Migrate:** move all clients to the new interface, incrementally; with
   external clients this is the longest phase.
3. **Contract:** remove the old interface.

**At sub-system scale.** In the overview's middleware case study, the message
queues and the JDBC interface between the systems served as the abstraction
layer, so the new implementation could replace the "flawed supplier" without
disrupting operations (Cartwright, Horn, Lewis, *Patterns of Legacy
Displacement*, 2024). The *Event Interception* worked example names a second
instance: the legacy persistence layer kept its interface while reads for the
domain moved to a new implementation underneath (summarised in
`create-seams-and-redirect.md`).

### Variants

- **All at once.** Sometimes the swap has to happen for all clients together
  (Fowler 2014).
- **By sub-component.** Break the supplier into sub-components and repeat the
  cycle for each (Fowler 2014).
- **Comparing both suppliers,** in test environments with feature flags or by
  checking that both return the same results (Fowler 2014; section 1).
- **Newman's in-process form.** For functionality invoked from inside a
  monolith (his example is notifications): introduce an abstraction over the
  existing code, build a new implementation that calls the new service and
  deploy it unused, switch with a toggle while keeping the old implementation
  for rollback, then remove the toggle and the old code (InfoQ write-ups,
  2020 and 2021). *Inference*: the overview's use extends this in-process
  form to a whole sub-system.
- **Parallel Change applications** Sato lists: refactoring, database
  refactoring and evolutionary database design, deployments (canary release
  and blue green deployment are applications), microservices deployed without
  orchestration, and remote API evolution.

### When to use it

- Branch by Abstraction: for a large-scale change that has to proceed
  gradually while the team keeps releasing (Fowler 2014); in a displacement,
  when a sub-system already has a stable interface, such as queues or a
  database access layer, that can serve as the abstraction (an *inference*
  from the overview's case study).
- Parallel Change: for a backward-incompatible interface change, even when
  you control all the callers, instead of leaning on the compiler (Sato 2014).

The series pages do not link Parallel Change, and the research found no
series page for it. Its place in this group is this plugin's reading
(*inference*), resting on Sato's definition of canary release as an
application of it.

### When not to use it

Both bliki entries are silent on when not to use them.

### Costs and risks

The entries give no list of costs. Sato notes that with external clients the
migrate phase is the longest. *Inference*: the abstraction and the coexisting
implementations stay in the system, and have to be maintained, until the swap
ends. Canary releases add that database changes need Parallel Change so the
schema supports both versions (section 3).

### How it ends

Branch by Abstraction ends by deleting the old supplier and, optionally, the
abstraction (Fowler 2014); Parallel Change ends with the contract phase (Sato
2014). *Inference*, from the definition of Transitional Architecture
(software installed to ease the displacement and removed once it is done,
`create-seams-and-redirect.md`): in a displacement, an abstraction kept only
for the swap is Transitional Architecture and needs its removal planned.

### Worked example

The overview's middleware case study: with the queues and the JDBC interface
as the abstraction, the flawed integration middleware was replaced without
disrupting operations. Its full sequence, from the first Event Router to the
removal of the last transitional component, is summarised in
`create-seams-and-redirect.md`, section 4.

### Related patterns

- **Event Interception and Legacy Mimic:** the other ways to create a seam
  (`create-seams-and-redirect.md`).
- **Canary Release:** an application of Parallel Change (section 3).
- **Parallel run with reconciliation:** compares the two implementations the
  abstraction holds (section 1).
- **`refactoring-method`:** Branch by Abstraction at code scale. Parallel
  Change at code scale has no owning skill here; see Sato's bliki entry.

---

## 5. Stop the World cutover: a warning

Avoid planning a **Stop the World cutover**, a draft pattern whose intent line
in the overview reads "Suspend normal business activities while cutting over
to new system", because in the overview the Feature Parity route leads to a
plan for a single big-bang cut-over release, and seams are favoured over
alternatives that "all too often result in Feature Parity and Big Bang
releases" (Cartwright, Horn,
Lewis, *Patterns of Legacy Displacement*, 2024; the pattern page is a draft in
the source).

---

## 6. Choosing within this group

- **Does the new implementation produce the same outputs as the legacy?**
  Run both with a **parallel run with reconciliation**, legacy response
  returned, and plan for the legacy's own bugs among the mismatches.
- **Will the new back end hold under real load before anyone sees it?** For
  behaviour that enhances an existing interaction, **dark launch** it.
- **Moving users to new behaviour they choose to use?** **Canary release**:
  a small subset first, widened as confidence grows, rollback by rerouting.
  Not an A/B test.
- **Swapping a whole sub-system behind a stable interface?** **Branch by
  Abstraction** at sub-system scale, with **Parallel Change** where the
  interface itself has to change incompatibly.
- **Combining them.** The sources combine these techniques: a dark launch can
  carry a parallel run (Fowler 2020), live parallel runs build on canary
  releases and feature toggles (Radar 2020), and a canary release is an
  application of Parallel Change (Sato 2014).
- **Tempted by one switch-over for everything?** See section 5.

---

## 7. Sources

Thoughtworks Technology Radar:

- *Parallel run with reconciliation*, Techniques, ring Trial, published 28
  October 2020 (not on the current edition):
  https://www.thoughtworks.com/radar/techniques/parallel-run-with-reconciliation

Martin Fowler's bliki:

- Danilo Sato, *Canary Release*, 25 June 2014:
  https://martinfowler.com/bliki/CanaryRelease.html
- Martin Fowler, *Dark Launching*, 29 April 2020:
  https://martinfowler.com/bliki/DarkLaunching.html
- Martin Fowler, *Branch By Abstraction*, 7 January 2014:
  https://martinfowler.com/bliki/BranchByAbstraction.html
- Danilo Sato, *Parallel Change*, 13 May 2014:
  https://martinfowler.com/bliki/ParallelChange.html

Series pages (Ian Cartwright, Rob Horn, James Lewis, martinfowler.com):

- *Patterns of Legacy Displacement*, the overview, first published 20 July
  2021, revised 5 March 2024 (source of the intent lines quoted above and of
  the middleware case study):
  https://martinfowler.com/articles/patterns-legacy-displacement/
- *Divert the Flow*, 20 January 2022:
  https://martinfowler.com/articles/patterns-legacy-displacement/divert-the-flow.html
- *Revert to Source*, 7 July 2022:
  https://martinfowler.com/articles/patterns-legacy-displacement/revert-to-source.html
- *Event Interception*, 5 March 2024:
  https://martinfowler.com/articles/patterns-legacy-displacement/event-interception.html
- *Extract Product Lines*, 21 July 2021:
  https://martinfowler.com/articles/patterns-legacy-displacement/extract-product-lines.html

Sam Newman, from public write-ups only (his book *Monolith to Microservices*
is not freely readable and is not used):

- InfoQ article adapted from his QCon London talk, reviewed by Newman, 9
  February 2021:
  https://www.infoq.com/articles/migrating-monoliths-to-microservices-with-decomposition/
- Thomas Betts, InfoQ news, 13 May 2020:
  https://www.infoq.com/news/2020/05/monolith-decomposition-newman/

Other:

- Alessio Ferri, Tom Coggrave, *Uncovering the Seams in Mainframes for
  Incremental Modernisation*, martinfowler.com, 2024 (the name Dual Run):
  https://martinfowler.com/articles/uncovering-mainframe-seams.html
- GitHub Scientist, credited by the Radar entry and by Newman:
  https://github.com/github/scientist

The series exists only as articles on martinfowler.com; no book was found.
Everything above is paraphrased, with no page or section numbers. The
TypeScript illustration is this plugin's own, written to show the mechanism
the Technology Radar entry describes.
