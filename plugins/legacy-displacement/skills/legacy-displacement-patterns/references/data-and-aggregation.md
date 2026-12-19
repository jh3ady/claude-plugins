# Data and Aggregation: Reference

Deeper background for the "Data and aggregation" section of the
`legacy-displacement-patterns` skill. The skill body holds the one-paragraph
summaries; this file holds the three patterns in full (Critical Aggregator,
with its Invasive Critical Aggregator anti-pattern, Divert the Flow and Revert
to Source), one labelled TypeScript illustration, and the sources.

Everything here is paraphrased from the *Patterns of Legacy Displacement*
series (Cartwright, Horn, Lewis, martinfowler.com). Attribution is per page.
Words in quotation marks are the pages' own wording. Where a point is this
plugin's reading rather than the authors' text, it is marked as an inference.
The diagrams on these pages have no alternative text and, apart from one
caption reported in section 1, no caption text, so their content is not
reported here. The sources contain no code: the
TypeScript in this file illustrates a mechanism a page describes and never
comes from the series.

## Table of contents

1. [Critical Aggregator](#1-critical-aggregator)
2. [Divert the Flow](#2-divert-the-flow)
3. [Revert to Source](#3-revert-to-source)
4. [Choosing within this group](#4-choosing-within-this-group)
5. [Sources](#5-sources)

---

## 1. Critical Aggregator

Source: Cartwright, Horn, Lewis, *Critical Aggregator* (2022),
https://martinfowler.com/articles/patterns-legacy-displacement/critical-aggregator.html.

Unlike the other technical patterns of the series, this page describes a
business-system pattern and the anti-pattern it degrades into in legacy, the
**Invasive Critical Aggregator**, rather than a displacement technique. For
displacing one, the page points to Divert the Flow, Revert to Source and
Legacy Mimic.

### Intent

"Combine data from different parts of the business to support making critical
decisions" (the intent line in the overview's pattern table, Cartwright, Horn,
Lewis, *Patterns of Legacy Displacement*, 2024).

### Problem and forces

- Business leaders decide on the basis of activity across the whole
  enterprise. The page's example: a manufacturer's sales margins depend on raw
  material costs, plant operating costs, sales levels and prices, aggregated by
  region, market or organisation and presented in a form people can
  understand.
- A Critical Aggregator knows which systems to "visit", which files, tables or
  APIs to inspect, how the sources relate to each other, and the business
  logic of the aggregation. It delivers printed tables, dashboards, or data
  feeds into its consumers' spreadsheets.
- With encapsulation and separation of concerns, the page says, this is not
  architecturally hard. On legacy, especially monolithic mainframes and data
  warehouses, the implementation almost always reaches directly into
  sub-components. Upstream systems can then no longer change their data
  structures without risking a break in the aggregator, and given its role for
  leadership such a break is especially costly and visible.

### Mechanism (the healthy form)

1. **Define the inputs.** Work out the input data needed to produce an output
   such as a report; it usually already exists in components of the
   architecture.
2. **Load without breaking encapsulation.** Build an implementation that loads
   and processes the source data without tight coupling to source structures
   and without breaking another component's encapsulation. At database level
   this may be ETL; at service level, an API. The page warns that ETL often
   becomes coupled to the source or destination format, which turns into a
   long-term barrier to change.
3. **Process.** Record by record, or, in complex cases, with intermediate state
   triggering the next step; the page notes that many implementations use a
   pipeline of Pipes and Filters.
4. **Handle timeliness.** Source data has to be used at the right moment (for
   example after the trading day), which creates timing dependencies:
   - Scheduled triggering (the page's example is a run at 3am) is vulnerable to
     late sources and can produce results from stale or corrupt data.
   - It is more robust for sources to send or publish their data when it is
     ready, and for the aggregator to run once all its inputs are present:
     results arrive later, but rest on valid input.
   - Timestamped source data, when available (often not easy in legacy),
     allows more advanced processing for consistent results, such as Versioned
     Value.

### Variants

- **Output forms.** Printed tables, dashboards, or data feeds into consumers'
  spreadsheets.
- **Integration level.** ETL at database level or an API at service level,
  with the coupling warning on ETL above.
- **Processing style.** Record by record, or a pipeline of Pipes and Filters.
- **Triggering.** On a schedule, or when the sources publish that their data
  is ready; the page favours the second as more robust.
- **The legacy form.** The Invasive Critical Aggregator, below.

### The anti-pattern: Invasive Critical Aggregator

- **Origin.** Limited network bandwidth and I/O speeds favoured placing
  processing next to storage, and high-volume storage needed specialised
  hardware, hence centralised storage. Together these made legacy aggregators
  tightly coupled to source data structures, dependent on update schedules and
  timing, and often run on the same hardware as the storage.
- **Characteristics.** It puts roots into many parts of the system and is very
  hard to extract: no encapsulation around source data, processing that
  depends directly on source formats, processing and data access code
  intermingled, usually written in batch processing languages. The page notes
  that such aggregators are commonly written in COBOL and assembler, which
  shows both how hard they are to replace and how critical their outputs are.
- **Coupling.** Any change to a source structure immediately affects
  processing and outputs. The usual response is to freeze source formats or to
  put change control on all source data, which becomes very complex with large
  hierarchies of sources.
- **Scaling.** It scales poorly with data volume: missing encapsulation
  hinders optimisation and parallelism, execution time grows with volume, and
  the coupling of processing and data access forces costly vertical scaling of
  the whole system where a well-encapsulated design could use separate
  commodity hardware.
- **Timing.** Late source updates delay the aggregation or cause runs on stale
  data, with serious business consequences. Implementations rely on a "safe
  time window" during which sources must be current and stable, usually a
  documented convention that the system does not enforce. As processing time
  grows, source deadlines move earlier, and an overnight window can overlap
  the working hours of other time zones. Timing and triggering issues are a
  frequent and hard-to-diagnose source of bugs.
- **Change and testing.** Poor separation of concerns makes change and testing
  hard, and the code accumulates workarounds for bugs, format changes and new
  features. Most legacy aggregators end up "frozen", and the freeze spreads to
  the source data and the source systems.
- **Bloated outputs.** Extending an existing report is easier than creating a
  new one, so reports grow in size, complexity and criticality. Replacing them
  first requires breaking down each use of the outputs to find the separate
  user cohorts whose needs simpler, targeted outputs could meet.

The page's Figure 1 is captioned "Reporting using Pervasive Aggregator" while
its text says "Invasive". The page does not reconcile the two terms; this file
uses "Invasive Critical Aggregator", the term of the text.

### When to use it

When there is a genuine need for an overall view across many parts or domains
of the business, typically correlating data from several domains into
summaries or metrics that support decisions.

### When not to use it

The page is silent on when not to build an aggregator. Its guidance concerns
how to build one (the healthy form) and what to avoid (the invasive form).

### Costs and risks

The page discusses them as the challenges of the anti-pattern: coupling that
freezes source systems, poor scaling, fragile timing around the safe time
window, hard change and testing, and bloated outputs (see above).

### Displacing it, and how it ends

The page lists two approaches:

1. **New implementation first**, through Divert the Flow, combined with other
   patterns such as Revert to Source (sections 2 and 3).
2. **Leave it in place**, the more common alternative, and keep feeding it with
   techniques such as Legacy Mimic during the displacement (see
   `create-seams-and-redirect.md`). The page notes that a new implementation is
   needed eventually anyway.

Either way the legacy implementation is replaced in the end, early with the
first approach and late with the second; the page gives no removal procedure.

### Worked example

The page has no end-to-end example beyond the manufacturer's margins and the
3am scheduling example. The Transitional Architecture page points to Critical
Aggregator for the state that legacy integration middleware kept in the shared
database, which fed critical reports through the data warehouse; in that
example the critical reports later moved to data from the new components
through Revert to Source (Cartwright, Horn, Lewis, *Transitional
Architecture*, 2022; summarised in `create-seams-and-redirect.md`).

### Related patterns

- **Divert the Flow and Revert to Source.** Build the new implementation
  first and feed it, where possible, from the originating systems.
- **Legacy Mimic.** Keeps the legacy aggregator fed when it is left until
  last.
- **Pipes and Filters, ETL, Versioned Value.** Implementation techniques the
  page names for a healthy aggregator.

### TypeScript illustration: an aggregator fed by versioned events

*Illustration of a mechanism, not code from the series.* It shows the healthy
form the *Critical Aggregator* page describes: the aggregator does not read
source tables; each source publishes its data when it is ready, and the
aggregator produces its output once all its inputs are present, instead of
running on a schedule against whatever data is there. Two choices are this
illustration's own and not the page's: the published messages carry a schema
version, so the aggregator can accept a new format alongside the old one
during a transition, and refuses a version it does not know rather than
misreading it; and the output is reduced to the page's margin example with
only two inputs, sales and costs. The schema version here is a message
contract version; it is not Versioned Value, which the page names for
timestamped source data.

```typescript
type SourceName = "sales" | "costs";

const EXPECTED_SOURCES: readonly SourceName[] = ["sales", "costs"];
const REPORTING_CURRENCY = "EUR";

// The aggregator's own model of one source's final figures for one day.
interface SourceFigures {
  readonly source: SourceName;
  readonly businessDate: string;
  readonly amountCents: number;
}

interface DailyMarginReport {
  readonly businessDate: string;
  readonly salesCents: number;
  readonly costsCents: number;
  readonly marginCents: number;
}

// Owned by the aggregator. `save` must refuse a second record for the same
// source and business date (a unique key), which closes the race between
// `find` and `save` when the same event is delivered twice at once.
interface ReceivedFigures {
  find(source: SourceName, businessDate: string): Promise<SourceFigures | undefined>;
  save(figures: SourceFigures): Promise<void>;
  forDate(businessDate: string): Promise<readonly SourceFigures[]>;
}

// Upserts by business date, so publishing the same report twice is harmless.
interface ReportSink {
  publish(report: DailyMarginReport): Promise<void>;
}

interface Logger {
  info(event: string, fields: Readonly<Record<string, string>>): void;
  error(event: string, fields: Readonly<Record<string, string>>): void;
}

class InvalidEventError extends Error {
  constructor(readonly reason: string) {
    super(`Rejected source event: ${reason}`);
    this.name = "InvalidEventError";
  }
}

class ConflictingFiguresError extends Error {
  constructor(source: SourceName, businessDate: string) {
    super(`Figures from ${source} for ${businessDate} differ from those already received`);
    this.name = "ConflictingFiguresError";
  }
}

function isRecord(value: unknown): value is Readonly<Record<string, unknown>> {
  return typeof value === "object" && value !== null && !Array.isArray(value);
}

function requireSource(value: unknown): SourceName {
  if (value === "sales" || value === "costs") {
    return value;
  }
  throw new InvalidEventError(`unknown source ${String(value)}`);
}

function requireBusinessDate(value: unknown): string {
  if (typeof value === "string" && /^\d{4}-\d{2}-\d{2}$/.test(value)) {
    return value;
  }
  throw new InvalidEventError("businessDate must be formatted YYYY-MM-DD");
}

function requireCents(value: unknown): number {
  if (typeof value === "number" && Number.isSafeInteger(value) && value >= 0) {
    return value;
  }
  throw new InvalidEventError("amount must be a non-negative integer of cents");
}

// Describes an untrusted value for an error message without letting it grow:
// numbers as they are, strings capped at 64 characters, other types by name.
function boundedDescription(value: unknown): string {
  if (typeof value === "number") {
    return String(value);
  }
  if (typeof value === "string") {
    return JSON.stringify(value.length <= 64 ? value : `${value.slice(0, 64)}...`);
  }
  return `of type ${typeof value}`;
}

// Version 1: { schemaVersion: 1, source, businessDate, amountCents }.
// Version 2: { schemaVersion: 2, source, businessDate,
//              amount: { minorUnits, currency } }.
function parseFiguresEvent(raw: unknown): SourceFigures {
  if (!isRecord(raw)) {
    throw new InvalidEventError("event is not an object");
  }
  // The version is checked first: a version this aggregator was not built for
  // is refused as such, never guessed or misreported as a field error.
  const version = raw.schemaVersion;
  if (version !== 1 && version !== 2) {
    throw new InvalidEventError(`unsupported schemaVersion ${boundedDescription(version)}`);
  }
  const source = requireSource(raw.source);
  const businessDate = requireBusinessDate(raw.businessDate);
  if (version === 1) {
    return { source, businessDate, amountCents: requireCents(raw.amountCents) };
  }
  const amount = raw.amount;
  if (!isRecord(amount) || amount.currency !== REPORTING_CURRENCY) {
    throw new InvalidEventError(`version 2 amount must be in ${REPORTING_CURRENCY}`);
  }
  return { source, businessDate, amountCents: requireCents(amount.minorUnits) };
}

// Identifying fields copied from the raw message for diagnostics, only when
// they are numbers or short strings, so an invalid message cannot flood logs.
function eventContext(raw: unknown): Record<string, string> {
  const context: Record<string, string> = {};
  if (!isRecord(raw)) {
    return context;
  }
  for (const key of ["schemaVersion", "source", "businessDate"] as const) {
    const value = raw[key];
    if (typeof value === "number" || (typeof value === "string" && value.length <= 64)) {
      context[key] = String(value);
    }
  }
  return context;
}

function describe(error: unknown): string {
  return error instanceof Error ? `${error.name}: ${error.message}` : String(error);
}

class DailyMarginAggregator {
  constructor(
    private readonly received: ReceivedFigures,
    private readonly sink: ReportSink,
    private readonly logger: Logger,
  ) {}

  async handle(raw: unknown): Promise<void> {
    try {
      const figures = parseFiguresEvent(raw);
      await this.record(figures);
      await this.publishIfComplete(figures.businessDate);
    } catch (error: unknown) {
      this.logger.error("aggregator.event-failed", {
        ...eventContext(raw),
        cause: describe(error),
      });
      throw error;
    }
  }

  private async record(figures: SourceFigures): Promise<void> {
    const existing = await this.received.find(figures.source, figures.businessDate);
    if (existing === undefined) {
      await this.received.save(figures);
      return;
    }
    if (existing.amountCents !== figures.amountCents) {
      throw new ConflictingFiguresError(figures.source, figures.businessDate);
    }
    this.logger.info("aggregator.duplicate-figures", {
      source: figures.source,
      businessDate: figures.businessDate,
    });
  }

  private async publishIfComplete(businessDate: string): Promise<void> {
    const inputs = await this.received.forDate(businessDate);
    const sales = inputs.find((figures) => figures.source === "sales");
    const costs = inputs.find((figures) => figures.source === "costs");
    if (sales === undefined || costs === undefined) {
      const missing = EXPECTED_SOURCES.filter(
        (source) => !inputs.some((figures) => figures.source === source),
      );
      this.logger.info("aggregator.waiting-for-inputs", {
        businessDate,
        missing: missing.join(","),
      });
      return;
    }
    await this.sink.publish({
      businessDate,
      salesCents: sales.amountCents,
      costsCents: costs.amountCents,
      marginCents: sales.amountCents - costs.amountCents,
    });
    this.logger.info("aggregator.report-published", { businessDate });
  }
}
```

What the code does, step by step:

- `parseFiguresEvent` validates each incoming message strictly. It checks the
  schema version first and rejects, with an `InvalidEventError`, anything
  other than versions 1 and 2 before reading any other field. It then rejects
  an unknown source, a malformed business date, an amount that is not a
  non-negative safe integer, and a version 2 amount that is missing or in
  another currency than the reporting one, and maps both versions to the
  aggregator's own `SourceFigures`.
- `record` stores the first figures received for a source and a business date.
  An identical redelivery is logged and accepted; figures that differ from
  those already stored raise a `ConflictingFiguresError`, because the
  aggregator cannot tell which one is right.
- `publishIfComplete` publishes the daily margin only once both sales and
  costs figures for that date are present, and otherwise logs which sources it
  is still waiting for. Because it runs after every accepted message,
  including a redelivery, a report whose first publication failed is published
  again when the message is redelivered; the sink upserts by date, so this is
  harmless.
- `handle` logs every failure (invalid message, conflicting figures, storage
  or sink error) with its cause and rethrows it. The log entry also carries
  the message's schema version, source and business date when they are
  present as numbers or short strings, so a rejected message can be traced.
  The consumer that calls it decides what a failure means for the message,
  for example leaving it unacknowledged for redelivery or parking it for
  investigation.

The monitoring advice of the *Divert the Flow* page (section 2: check that
updates arrive as expected and stay within known-good bounds) would sit around
this code; the illustration leaves it out to stay small.

---

## 2. Divert the Flow

Source: Cartwright, Horn, Lewis, *Divert the Flow* (2022),
https://martinfowler.com/articles/patterns-legacy-displacement/divert-the-flow.html.

### Intent

"First divert cross-organization activities away from legacy" (the intent
line in the overview's pattern table, Cartwright, Horn, Lewis, *Patterns of
Legacy Displacement*, 2024).

### Problem and forces

- Legacy systems commonly contain a Critical Aggregator that produces
  information vital to running the business, so it cannot be disrupted.
- In legacy it almost always degenerates into an invasive, highly coupled
  implementation that freezes itself and its upstream systems in place.
- The common alternative, leaving the aggregator until last, needs Legacy
  Mimic to keep feeding the legacy aggregator while upstream systems are
  displaced. New components then stay coupled to legacy data structures and
  update frequencies, and a large, often important group of users sees no
  improvement until near the end.
- Either way needs Transitional Architecture: temporary components that keep
  the legacy aggregator fed in place, or that feed the new implementation.

### Mechanism

The core idea is to start the displacement by building a new implementation
of the cross-cutting capability, decoupled as far as possible from its
upstream sources. Once it is in place, the legacy implementation is disabled,
which frees the upstream sources to change or move. The page describes these
steps:

1. **Map the data sources.** Understand how the aggregator links to the rest of
   the estate, down to the ultimate upstream system (the page's example: a
   mainframe treated as the source of truth for sales, while the data
   originates in in-store tills). Draw the aggregator with its upstream and
   downstream dependencies (a system context diagram works), and know exactly
   which data flows from which system and how often. Also record which
   upstream data the legacy discards, and where: legacy is often a data
   bottleneck.
2. **Understand the user requirements.** Learn how end users actually use the
   capability. Aggregators often serve a large mix of users per report;
   aiming for Feature Parity here risks rebuilding bloated reports that miss
   current needs, and a smaller set of simpler reports and dashboards may serve
   better. Parallel running may be needed so the business can confirm that key
   numbers match.
3. **Capture how the outputs are produced.** Ideally, document how each output
   is currently produced (a sequence diagram or a flow chart of how data is
   received and processed), but returns diminish: key knowledge is often lost
   and the legacy code may be the only documentation. The page's anecdote: a
   key financial calculation relied on a legacy export and a very complex
   spreadsheet nobody understood, whose lineage led back through a retired
   employee to a predecessor who had since died; reverse engineering it cost
   more than redefining the calculation from first principles. Even without
   feature parity, key outputs must still agree with the legacy (hourly store
   sales reports are new, but month-end totals must still correlate with the
   existing numbers). Build worked examples of expected outputs for given
   inputs with end users; they help decide later which system, old or new, is
   right.
4. **Deliver and test in slices.** Deliver one report at a time all the way to
   a production-like environment, use parallel running to monitor the reports
   already delivered while building the rest, and gather beta users' feedback.
   Legacy reports often hide undiscovered bugs, so new outputs rarely match
   exactly, and mismatches are hard to explain without understanding the
   legacy. Mitigate with automated tests that inject known data and check the
   outputs: ideally on both old and new, to compare them, but because legacy
   test environments are scarce and data injection is complex, the page's
   recommended minimum is the new system only. Hunt down "off system"
   workarounds; the common case is leadership reports that the legacy cannot
   actually produce, massaged by hand by someone, sometimes for days, without
   leadership knowing.
5. **Go live.** When satisfied, divert users to the new solution, possibly in
   stages: reports for key user cohorts first, then a period of parallel
   running, then the cut-over to the new reports only.
6. **Monitor and alert.** The page calls this vital, especially while
   dependencies remain in the legacy: check that updates arrive as expected,
   that they stay within known-good bounds, and that results are within
   tolerance, since manual checking becomes costly and error-prone. Fix data
   issues upstream rather than reintroducing past workarounds. As an extra
   safety net, keep parallel running for a period, with selective
   reconciliation tooling that alerts when old and new diverge too far.

### Variants

- **Data sourcing.** At first the new implementation may receive data from the
  legacy, for example through Event Interception, or directly from the source
  systems through Revert to Source; in practice the authors usually see a mix.
  As upstream systems are displaced in turn, the aggregator switches sources,
  so its dependency on the legacy shrinks over time, and it can improve data
  format, quality and timeliness as the sources migrate.
- **Staged go-live.** Key user cohorts first, then parallel running, then the
  final cut-over (step 5).
- **A legacy data warehouse.** When a migration requirement says to "support
  the Data Warehouse" and the warehouse is itself legacy, divert the flow from
  it to a better solution. Feeding the legacy warehouse identically from new
  systems is possible, but it recouples the new systems to the legacy format,
  its compromises, its workarounds and its update frequencies; the authors
  have seen organisations replace much of their estate and still run on stale
  data because of the warehouse.

### When to use it

- Most useful for cross-cutting functionality with upstream dependencies on
  other parts of the legacy estate, of which the Critical Aggregator is the
  most common case; such implementations grow large, complex and business
  critical.
- Especially useful when continuing to feed the legacy aggregator would cost a
  lot or add significant complexity, or when business process changes mean the
  reports must change during the migration.
- It lets a programme deliver early improvements in update frequency and data
  timeliness, often key modernisation requirements, especially in combination
  with Revert to Source.
- The legacy data warehouse case above.

### When not to use it

The page does not say when not to use it. It presents leaving the aggregator
until last, fed by a Legacy Mimic, as the common alternative, with the
drawbacks listed under the problem and forces.

### Costs and risks

- Transitional Architecture is needed either way.
- Outputs rarely match the legacy exactly, because of hidden legacy bugs, and
  investigating mismatches is hard.
- Capturing the existing logic has diminishing returns, and the knowledge may
  be lost.
- Hidden manual "off system" workarounds may be missed.
- An ongoing dependency on legacy sources needs monitoring, alerting and
  possibly an extended period of parallel running.

### How it ends

The legacy implementation is disabled once the new one is in place; the new
aggregator then switches its sources away from the legacy, one by one, as the
upstream systems are displaced. The page keeps parallel running and
reconciliation "for a period" after go-live; that they are then retired is an
inference, since the page does not say so.

### Worked example

The page has no single end-to-end case study. Its illustrations are the
summaries above: the tills behind the mainframe's sales data, the lost
spreadsheet calculation, the hourly versus month-end sales reports, and the
leadership reports massaged by hand.

### Related patterns

- **Critical Aggregator.** The pattern's main target (section 1).
- **Event Interception and Revert to Source.** The two ways the new aggregator
  gets its data, usually combined (Event Interception in
  `create-seams-and-redirect.md`, Revert to Source in section 3).
- **Legacy Mimic.** Required by the alternative, leaving the aggregator until
  last.
- **Transitional Architecture.** Required by either approach.
- **Feature Parity.** The trap when rebuilding reports (covered by the
  `legacy-displacement-method` skill).
- **Parallel running and reconciliation.** Validation during delivery, at go
  live and afterwards (covered in `cut-over-safely.md`).

---

## 3. Revert to Source

Source: Cartwright, Horn, Lewis, *Revert to Source* (2022),
https://martinfowler.com/articles/patterns-legacy-displacement/revert-to-source.html.

### Intent

"Identify the originating source of data and integrate to that" (the intent
line in the overview's pattern table, Cartwright, Horn, Lewis, *Patterns of
Legacy Displacement*, 2024).

### Problem and forces

- Once a system has been integrated into, say, the mainframe, it is easier to
  reach its data through the mainframe than to integrate with it again; for a
  monolithic legacy this was sensible. Over time other systems fetch the data
  from the legacy, and the originating system is often "forgotten".
- The legacy becomes the single integration point for many systems and a key
  upstream data source for business processes. Combined with tight coupling
  to legacy data representations (an Invasive Critical Aggregator, for
  example), this makes displacement hard.
- Tracing data back beyond the legacy estate makes it possible to reduce the
  dependency on the legacy early, and to improve data quality and timeliness
  with modern integration.
- Knowing the true sources of data is increasingly vital for business and
  legal reasons such as GDPR, and many organisations only discover them when
  something fails.

### Mechanism

1. **Trace sources and sinks** for the key data flows. Depending on how the
   problem is sliced, not every system needs tracing at once, but mapping the
   main flows helps size the overall work.
2. **Produce a data flow map.** Its format matters less than going beyond the
   legacy systems to the integration points underneath; the authors note that
   many client architecture diagrams ignore what lies behind the legacy.
3. **Trace in both directions.** Organisations tend to think only about data
   sources; the flow from the legacy back to the source systems is often the
   least understood and least documented.
   - *Upstream tracing.* Start from the business processes and trace the data
     into and back through the legacy. The page suggests CRC cards, aiming for
     a data flow diagram plus sequence diagrams for the key process steps, and
     involving the right people: the original builders, or more often the
     current support staff. If that knowledge is lost, start at the source and
     work downstream instead.
   - *Downstream tracing.* Start from an integration point and trace it to the
     capabilities and processes it supports, like a geologist putting dye in a
     possible river source to see where it reappears. It is often neglected,
     partly because Feature Parity focuses attention on existing processes;
     it is especially useful when legacy knowledge is scarce or when building a
     new component or process. When data shows up downstream without a known
     path, compare it with the original source data to detect alteration.
4. **Intercept or copy at the source.** Build a new integration so that new
   components take the data directly from the source rather than from the
   legacy. Account for both the upstream and the downstream flows, though they
   need not be implemented together.
5. **Fall back when that is impossible.** If a new integration cannot be
   built, use Event Interception or a similar technique to copy the flow to the
   new component, as far upstream as possible, to depend less on legacy
   behaviour.

### Variants

- **Upstream or downstream tracing**, chosen by where the knowledge is (step
  3).
- **Direct integration at the source, or Event Interception as far upstream as
  possible** when a direct integration is impossible (steps 4 and 5).
- **Two-way flows, split.** Updates heading back to the source pass through
  the legacy, where they may trigger or update other processes, so they need
  more care; the two directions can be separated, for example by keeping the
  changes back to the source flowing through the legacy while taking updates
  directly from the source.

### When to use it

- When extracting a capability or process that relies on data ultimately
  sourced from an integration point "hiding behind" the legacy.
- It works best when the data passes through the legacy broadly unchanged,
  with little processing or enrichment; the authors find that the legacy often
  acts merely as an integration hub. The typical changes in that case are data
  loss (fields dropped because the legacy could not represent them, or because
  changing it was too costly and risky) and reduced timeliness (batch imports
  and a fixed "safe data update period", which the *Critical Aggregator*
  page calls the "safe time window", section 1).
- There is a strong business case when richer, more timely data is available:
  source systems have often been upgraded, sometimes precisely to improve
  their data, with benefits never realised through the legacy path.

### When not to use it

- **Stated by the page.** Respect the source system's cross-functional
  requirements: it must not be overloaded, and it must be reliable and
  available enough to serve the data directly.
- **Inference** from the condition under which the page says the pattern
  works best (see "When to use it"), not the page's wording: the pattern is
  less suited where the legacy substantially processes or enriches the data on
  its way.

### Costs and risks

- Hidden transformation inside the legacy. Mitigate with parallel running and
  reconciliation, especially when data reaches different end points through
  different paths but must yield the same results.
- Overloading the source system, or depending on one that is not reliable or
  available enough.
- Two-way flows need care, because the legacy may trigger other processes on
  the way back.
- Tracing is hard in older systems with many integration technologies and
  lost knowledge.

### How it ends

The page does not present it as transitional: the new integration with the
source is meant to stay. Flows still sourced from the legacy can be reverted
later (in the example, warehouse stock was a longer-term target). By
inference, not stated on the page, the pattern is complete for a given piece
of data when no new component still depends on the legacy for it.

### Worked example: retail stock

- A retailer with many shops and a newer website. The website took all its
  stock information from the legacy, which received it from a warehouse
  inventory tracking system and from the shops through overnight batch jobs.
- The batch suited the warehouse, where stock left once a day so the morning
  update stayed valid for about 18 hours, but not the shops, where stock moves
  all day. The website therefore sold warehouse stock only.
- Site analytics combined with the next day's shop data revealed lost sales:
  stock had been in a store all day, but the batch integration made it
  unusable.
- A new inventory component was built, first for the website only but aimed
  at becoming the organisation's system of record. It integrated directly with
  the in-store tills, which could provide near-real-time updates; the business
  had already invested in a reliable store network for electronic payments,
  with spare capacity. Warehouse stock was still pulled from the legacy at
  first, with reverting it to its source as a longer-term goal.
- Outcome: the website could offer in-store stock for reservation and online
  sale, with richer and more timely stock movement data, and the organisation
  realised it could also get more timely sales data, which the legacy only
  received by batch. Reference data (product lines, prices) kept flowing to
  the stores through the mainframe, which was acceptable because it rarely
  changed. The example shows the two directions of flow being split.

### Related patterns

- **Critical Aggregator and Invasive Critical Aggregator.** The coupling that
  makes the legacy a hard-to-displace hub, and the "safe data update period",
  which the *Critical Aggregator* page calls the "safe time window" (section
  1).
- **Event Interception.** The fallback when a direct integration with the
  source is impossible (`create-seams-and-redirect.md`).
- **Feature Parity.** One reason downstream tracing gets neglected (covered
  by the `legacy-displacement-method` skill).
- **Parallel running and reconciliation.** To check that the legacy does not
  alter the data (`cut-over-safely.md`).
- **Divert the Flow.** Names Revert to Source as one of the ways the new
  aggregator gets its data (section 2). The Transitional Architecture worked
  example uses it to move critical reports onto data from the new components
  (`create-seams-and-redirect.md`).

---

## 4. Choosing within this group

The three patterns answer one situation: a capability, typically reporting,
that draws on data from across the legacy estate.

- **Is the capability an aggregator that reaches straight into source tables
  or files?** Then it is an **Invasive Critical Aggregator**, and it freezes
  its sources. Decide when to replace it:
  - *First*, with **Divert the Flow**: build a new, decoupled implementation,
    disable the legacy one, and free the upstream systems to change. This
    suits a costly legacy feed, reports that must change during the migration,
    or a need for fresher data early.
  - *Last*, the more common choice according to the *Critical Aggregator*
    page: keep the legacy aggregator fed with a **Legacy Mimic**, accepting
    that new components stay coupled to legacy formats and update frequencies
    and that its users see no improvement until late.
- **Where does the new component get its data?**
  - If the legacy passes the data through broadly unchanged and the source
    system can bear the load: **Revert to Source**, integrating with the
    originating system.
  - If a direct integration is impossible: **Event Interception**, as far
    upstream as possible.
  - In practice, a mix of the two, shifting towards the sources as upstream
    systems are displaced (*Divert the Flow*).
- **Building the new aggregator?** Use the healthy form: no reaching into
  other components' structures, and inputs that sources publish when ready
  rather than a schedule that assumes they are (*Critical Aggregator*).
- **Validating the result:** *Divert the Flow* asks for worked examples of
  expected outputs agreed with users, expects mismatches with legacy outputs,
  and keeps parallel running with reconciliation alerts for a period after go
  live; *Revert to Source* uses parallel running and reconciliation to detect
  a transformation hidden inside the legacy.

---

## 5. Sources

Series pages (Ian Cartwright, Rob Horn, James Lewis, martinfowler.com):

- *Patterns of Legacy Displacement*, the overview, first published 20 July
  2021, revised 5 March 2024 (source of the three intent lines quoted above):
  https://martinfowler.com/articles/patterns-legacy-displacement/
- *Critical Aggregator*, 19 January 2022:
  https://martinfowler.com/articles/patterns-legacy-displacement/critical-aggregator.html
- *Divert the Flow*, 20 January 2022:
  https://martinfowler.com/articles/patterns-legacy-displacement/divert-the-flow.html
- *Revert to Source*, 7 July 2022:
  https://martinfowler.com/articles/patterns-legacy-displacement/revert-to-source.html
- *Transitional Architecture*, 28 March 2022, for the cross-references to its
  worked example:
  https://martinfowler.com/articles/patterns-legacy-displacement/transitional-architecture.html

The series exists only as articles on martinfowler.com. Everything above is
paraphrased, with no page or section numbers. The TypeScript illustration is
this plugin's own, written to show the mechanism the *Critical Aggregator*
page describes.
