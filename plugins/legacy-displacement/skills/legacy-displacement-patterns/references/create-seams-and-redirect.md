# Create Seams and Redirect: Reference

Deeper background for the "Strangler Fig Application and the legacy seam" and
"Create seams and redirect" sections of the `legacy-displacement-patterns`
skill. The skill body holds the one-paragraph summaries; this file holds the
framing, the three patterns in full (Event Interception, Legacy Mimic,
Transitional Architecture), the messaging and data mechanisms they rely on,
two labelled TypeScript illustrations, and the sources.

Everything here is paraphrased from the *Patterns of Legacy Displacement*
series (Cartwright, Horn, Lewis, martinfowler.com), from Martin Fowler's bliki
entries around it, from the Enterprise Integration Patterns pages the series
links to, and from the Change Data Capture sources listed at the end.
Attribution is per page. Words in quotation marks are the sources' own
wording. The sources contain no code: the TypeScript in this file illustrates
a mechanism a source describes and never comes from the series.

## Table of contents

1. [Strangler Fig Application and the legacy seam](#1-strangler-fig-application-and-the-legacy-seam)
2. [Event Interception](#2-event-interception)
3. [Legacy Mimic](#3-legacy-mimic)
4. [Transitional Architecture](#4-transitional-architecture)
5. [Mechanisms: Enterprise Integration Patterns and Change Data Capture](#5-mechanisms-enterprise-integration-patterns-and-change-data-capture)
6. [Choosing within this group](#6-choosing-within-this-group)
7. [Sources](#7-sources)

---

## 1. Strangler Fig Application and the legacy seam

This section frames the whole catalogue rather than describing one more
pattern: every pattern in this file is a way to create a seam or to redirect
flow through one, in service of a Strangler Fig Application.

### The approach

Begin with small additions, often new features, built on top of the legacy
system yet separate from it, and move behaviour from the legacy into the new
code base over time. Fowler is explicit that this does not make the work easy;
what it changes is that investment and returns become gradual and visible, and
that the organisation evolves both its software and its way of evolving it
(Fowler, *Strangler Fig*, 2024).

The term "Strangler Fig" is now often used for any gradual approach to legacy
modernisation. The 2024 entry points to Cartwright, Horn and Lewis as having
defined the four high-level activities of that approach, restates them, and
links the series and its Transitional Architecture pattern; it presents the
series as the place that goes into more detail and is still growing a pattern
catalogue (Fowler, *Strangler Fig*, 2024). The link runs from the bliki side:
the overview article itself does not use the term.

### History

- **2004.** Fowler saw strangler figs in Queensland rainforests: they seed high
  in a host tree, work their way down to root in the soil, and eventually kill
  the host. He took them as a metaphor for rewriting an important system: grow
  a new system gradually around the edges of the old one until the old one is
  strangled. He named Event Interception as the fundamental strategy (the page
  now links that phrase to the series' pattern) and mentioned Asset Capture.
  His arguments: reduced risk is the most important reason to prefer it over a
  cut-over rewrite; steady value and frequent releases allow closer monitoring
  of progress; and he doubted it costs more, because short release cycles avoid
  building unnecessary features. He also urged designing new applications so
  they are easy to strangle later, since today's new code is tomorrow's legacy
  (Fowler, *Original Strangler Fig Application*, 2004).
- **2019.** The title was "Strangler Application" until April 2019. Usage had
  drifted to "strangler", with a violent connotation detached from the
  botanical image, so Fowler renamed it "Strangler Fig Application" to
  reinforce the metaphor (revision note on *Original Strangler Fig
  Application*).
- **2024.** The entry was rewritten under the title *Strangler Fig*; the
  original text is kept on its own page, marked as superseded (Fowler,
  *Strangler Fig*, 2024). The rewritten entry dates the rainforest trip to
  2001 and the post to a couple of years later, while the original page is
  dated 29 June 2004.

This plugin keeps "Strangler Fig Application" as the pattern name and cites
the 2024 entry as Fowler, *Strangler Fig* (2024).

### The legacy seam

A seam, in legacy work, is a place where the system's behaviour can be altered
without editing source code at that place. Each seam has an **enabling
point**, where the decision to use one behaviour or the other is made. Fowler
takes both terms from Michael Feathers' *Working Effectively with Legacy Code*
(Fowler, *Legacy Seam*, 2024).

Seams have three uses: breaking dependencies for testing, inserting probes for
observability, and, the one Fowler calls "probably the most valuable",
redirecting flow to new modules so behaviour migrates away from the legacy.
"Effective legacy displacement is founded on introducing seams" and on using
them to move behaviour gradually (Fowler, *Legacy Seam*, 2024).

What the page says about building them:

- **Mechanisms.** Around a shipping-cost call, the page shows passing the
  function as a parameter, a service-locator lookup that a subclass can
  override, and, in JavaScript or TypeScript, a module-level export that can
  be reassigned. The best mechanism depends on the language, the frameworks
  and the legacy's own style.
- **Effort.** Seams can be far more intricate in practice (the page links an
  article on mainframe seams), a team can spend several months introducing
  them, and the right approach in legacy may differ from green-field practice.
- **Design advice.** Build new software with well-placed seams, since every
  system becomes legacy; writing with testing in mind, as in TDD, tends to
  produce good seams.

### Seams in the business and the technical architecture

In the overview, the seams found while breaking the problem into parts cover
both the business and the technical architecture. Its case study names one of
each: a **technical seam**, intercepting the messaging between two systems
(Event Interception), and a **business seam**, segmenting by product
(Cartwright, Horn, Lewis, *Patterns of Legacy Displacement*, 2024). The
TypeScript illustration in section 2 combines the two: a technical
interception point that routes on a business criterion.

### Where code-level seams take over

The legacy seam builds on Feathers' code-level seam. When creating a seam for
a displacement means changing untested code inside one codebase, the
`legacy-code-changes` and `legacy-dependency-breaking` skills (`legacy-code`
plugin) take over; this file stays at system scale.

### When not to use it

The bliki entries do not give conditions under which a Strangler Fig
Application should not be used; the sources are silent on this point.

---

## 2. Event Interception

Source: Cartwright, Horn, Lewis, *Event Interception* (2024),
https://martinfowler.com/articles/patterns-legacy-displacement/event-interception.html.
The page states that the pattern was first published by Fowler as a bliki
entry in 2004 and that this text supersedes that description.

### Intent

Intercept updates to system state and route some of them to a new component.

### Problem and forces

- Displacing a legacy system piece by piece means identifying, extracting and
  replacing capabilities. Throughout that period, the legacy and its
  replacement must interact over state changes, commands, queries or user
  interactions.
- The legacy is usually hard or expensive to change, often the very reason the
  displacement exists. A mechanism is needed that integrates new capabilities
  while touching the legacy as little as possible.
- The answer is to find the existing integration points between legacy
  components and to use them as seams, which the page calls "technical seams".

### Mechanism

1. **Inventory the interception targets.** The page lists message consumers,
   HTTP APIs, SQL connections and batch jobs, among others.
2. **Use those integration points as seams** to break apart, extract, or
   integrate with new components.
3. **Intercept the events** travelling from one component to another and route
   them to new components or services.
4. **Hold two aims while doing so:** keep changes to the legacy components that
   produce or consume the events minimal, and let events reach the new system,
   with or without duplication.

### Variants

The page lists the following implementation options.

- **Messaging infrastructure.** The page calls this the lucky case, because
  messaging already decouples producer from consumer. Enterprise Integration
  Patterns such as Wire Tap, Message Router and Content-Based Router can
  intercept events, or create them, and route them to new or legacy systems
  (see section 5).
  - *Simple case: filter on message headers.* The page gives JMS Message
    Selectors as an example. The legacy consumer must be configured with the
    selector so that it actually filters.
  - *Complex case: route on the message body* (Content-Based Routing). A
    routing component consumes the message, inspects the payload and
    re-enqueues it onto new destination queues. The legacy consumer must then
    be reconfigured to read from its new destination.
- **Reverse proxy.** Redirects HTTP or HTTPS requests to different resources,
  typically on simple inspection of host and port, path, query parameters and
  headers. Routing on the content of form data may need a custom
  implementation but gives a lot of flexibility.
- **API gateway.** A level of indirection between a service's published
  endpoint and its implementation. At coarse grain it lets you apply Branch by
  Abstraction by routing all requests to the implementation of your choice; at
  finer grain, routing per request or per payload content may be possible.
- **Inside a web application: progressive enhancement.** Make one small change
  to the legacy web application: add a script element to a template, or to
  every in-scope page. The script is developed and released independently,
  which decouples the modernisation release cycle from legacy changes, and it
  uses progressive enhancement to intercept user actions and change behaviour,
  for example by attaching or overriding an event handler so a form submits to
  a different URL. The page's example replaced a legacy product images
  solution on a web storefront: a new system let users submit several images
  per product and let specialists quality-assure them; a script added to the
  storefront's global template checked whether the new system held images for
  a product and, if so, rendered a carousel. The page reports that the richer
  carousel enabled a higher sale price.
- **Database layer: pre-commit triggers.** The page concedes that by the time a
  change reaches the legacy database, one could argue it is too late to
  intercept. A pre-commit trigger can still intercept a write and act on it,
  for example by inserting a row in a separate events table for a new
  component to process, while the original write proceeds (or is aborted).
  Changing the existing write behaviour needs significant care, because it may
  break a "vital implicit contract".

The page lists further alternatives and considerations separately:

- **The human event interceptor.** When the event comes from a user action,
  intercept it at the source by having users do something else. Redesigning
  the business process may make the legacy events irrelevant. Otherwise you can
  accept, for a period, a worse user experience and possibly lower operational
  efficiency instead of building a technical seam: "Swivel chair integration",
  where users act on the new system, the old one, or both, can provide the
  seam.
- **Post-commit triggers.** They do not intercept the write, but they can
  create events that notify other systems that a state change happened.
- **Change Data Capture (CDC).** Technologies that build an event stream from
  the entries appended to a database transaction log. The authors' teams have
  had good experiences using Debezium to produce a Kafka event stream for new
  applications. The page notes that this is not strictly interception: the
  stream is consumed by a new system running in parallel (see section 5).
- **Routing events within the legacy.** The obvious alternative to an
  interceptor is to modify the caller so it calls the new system directly. The
  page weighs it:
  - *Separation of concerns and complexity.* The caller must take on
    everything an interceptor would otherwise own: the new interface contract,
    the message structures, error handling, logging, monitoring and alerting.
  - *Avoided complexity.* Modifying the legacy avoids yet another piece of
    Transitional Architecture: less to go wrong, less to operate, and a lower
    cognitive load.
  - *Several callers on one interface.* Where several callers share one
    interface whose provider is being replaced, consider Legacy Mimic instead:
    the new component implements the legacy interface and so plays the
    interceptor's role without adding extra Transitional Architecture.

### When to use it

The page says that if you use the Strangler Fig pattern, you will also be using
some form of Event Interception, and that a creative team will find many places
to create seams with it.

### When not to use it

The page gives no list. Its closest guidance is the "Routing events within
legacy" trade-off above: when modifying the caller is feasible, doing so avoids
adding Transitional Architecture; and when many callers share an interface that
is being replaced, Legacy Mimic may be the better choice.

### Costs and risks

- Changing existing write behaviour with a pre-commit trigger risks breaking a
  "vital implicit contract".
- An interceptor is itself a piece of Transitional Architecture to build and
  operate: more to go wrong, more to operate, more cognitive load.
- Content-based routing is not zero-change for the legacy: its consumer has to
  be reconfigured to read from the new destination.
- Human interception trades user experience and operational efficiency for
  speed.

### How it ends

The Event Interception page does not describe the removal of an interceptor.
The Transitional Architecture page classes Event Interception as a
seam-creating, transitional component, and its worked example decommissions
the Event Router, an instance of Event Interception, once another component
took over deciding which assets were for disposal (section 4).

### Worked example: incremental domain extraction

A client's legacy system had stability issues and had become hard to maintain
and slow to update. The decision was to displace it with capabilities
delivered by a service-based architecture, using the Strangler Fig to extract
domains one at a time. Constraints: the legacy had to stay in use without
interruption; its maintenance and enhancement had to continue (minimising
change to the domains being extracted was allowed); and changes to it had to
be minimal because retained knowledge of it was very scarce. The legacy was
layered into presentation, domain and data.

1. **Dark launch the services of one domain.** The team built services for a
   single business domain and kept their data in sync with the legacy. The
   services had no consumers, so the team could check that migration and
   synchronisation reached full parity with the legacy store and fix
   reconciliation issues without business impact. Historical data moved in a
   one-shot migration; ongoing synchronisation used CDC, which the page notes
   is not strictly Event Interception.
2. **Intercept all reads.** The legacy persistence layer was changed to
   redirect all reads for the domain to the new services, while writes still
   went to the legacy store. The page calls this Branch by Abstraction: the
   persistence layer kept its interface, with a new implementation underneath.
3. **Intercept all writes.** Writes for the domain were redirected to the new
   services, which became the System of Record because the legacy store was no
   longer updated. Downstream uses of that data, such as reports, had to move
   to the new service as well.
4. **Migrate the business rules.** Business logic moved into the new services,
   turning anaemic data services into real business services. The front end
   was unchanged and used a legacy facade that redirected to the new services.

### Related patterns

- **Strangler Fig Application.** Event Interception and Legacy Mimic are ways
  to realise it; using it implies some form of Event Interception.
- **Branch by Abstraction.** An API gateway can apply it at coarse grain, and
  the second stage of the worked example is an instance of it (see
  `cut-over-safely.md` for its use at sub-system scale).
- **Legacy Mimic.** The alternative when several callers share an interface
  whose provider is being replaced.
- **Transitional Architecture.** An interceptor is a piece of it.
- **Dark Launching and CDC.** Used together with interception in the worked
  example (Dark Launching is covered in `cut-over-safely.md`).
- **Enterprise Integration Patterns.** Wire Tap, Message Router and
  Content-Based Router, named on the page (section 5).

### TypeScript illustration: a content-based event router

*Illustration of a mechanism, not code from the series.* It shows the
content-based routing that the *Event Interception* page describes for
messaging infrastructure (a routing component consumes the message, inspects
the payload, and re-enqueues it to a new destination), with the behaviour of a
Content-Based Router as the Enterprise Integration Patterns pages describe it:
the router changes the destination, never the content, and keeps its rules in
one easy-to-change place. The routing criterion, the product type, is the kind
of business seam the overview's case study uses.

```typescript
const MAX_LOGGED_LENGTH = 64;

interface LegacyMessage {
  readonly id: string;
  readonly headers: Readonly<Record<string, string>>;
  readonly body: unknown;
}

interface Destination {
  readonly name: string;
  send(message: LegacyMessage): Promise<void>;
}

interface Logger {
  info(event: string, fields: Readonly<Record<string, string>>): void;
  error(event: string, fields: Readonly<Record<string, string>>): void;
}

class UnroutableMessageError extends Error {
  constructor(
    readonly messageId: string,
    readonly reason: string,
  ) {
    super(`Message ${messageId} cannot be routed: ${reason}`);
    this.name = "UnroutableMessageError";
  }
}

// Message identifiers and causes come from outside the router: cap them before
// they reach a log entry or an error message.
function bounded(value: string): string {
  return value.length <= MAX_LOGGED_LENGTH ? value : `${value.slice(0, MAX_LOGGED_LENGTH)}...`;
}

// Total: some thrown values (an object without a prototype, for example)
// throw again when converted to a string.
function describe(error: unknown): string {
  try {
    return bounded(error instanceof Error ? error.message : String(error));
  } catch {
    return "unprintable thrown value";
  }
}

function productTypeOf(message: LegacyMessage): string | undefined {
  const body = message.body;
  if (typeof body !== "object" || body === null || !("productType" in body)) {
    return undefined;
  }
  return typeof body.productType === "string" ? body.productType : undefined;
}

// Routes each legacy message, unchanged, either to the legacy consumer's
// queue or to the new component's queue. The set of migrated product types is
// the enabling point: widening it moves a slice, narrowing it reverts one.
class ProductTypeRouter {
  constructor(
    private readonly migratedProductTypes: ReadonlySet<string>,
    private readonly legacyQueue: Destination,
    private readonly newComponentQueue: Destination,
    private readonly logger: Logger,
  ) {}

  async route(message: LegacyMessage): Promise<void> {
    const destination = this.destinationFor(message);
    try {
      await destination.send(message);
    } catch (error: unknown) {
      this.logger.error("message.delivery-failed", {
        messageId: bounded(message.id),
        destination: destination.name,
        cause: describe(error),
      });
      throw error;
    }
    this.logger.info("message.routed", {
      messageId: bounded(message.id),
      destination: destination.name,
    });
  }

  private destinationFor(message: LegacyMessage): Destination {
    const productType = productTypeOf(message);
    if (productType === undefined) {
      // Never guess: a message the router cannot classify must not silently
      // reach either system.
      const messageId = bounded(message.id);
      const error = new UnroutableMessageError(messageId, "no product type");
      this.logger.error("message.unroutable", {
        messageId,
        reason: error.reason,
      });
      throw error;
    }
    return this.migratedProductTypes.has(productType)
      ? this.newComponentQueue
      : this.legacyQueue;
  }
}
```

The caller that consumes from the original queue decides what an
`UnroutableMessageError` or a failed `send` means for the message (left
unacknowledged for redelivery, or parked for investigation); the router logs
both failures, rethrows them, and never acknowledges a message it did not
deliver. The message identifier and the failure cause come from outside the
router, so both are capped at 64 characters (plus an ellipsis when cut) before
they reach a log entry or the error message. Everything not yet migrated keeps
flowing to the legacy consumer, which the page notes must now read from its
new destination queue.

---

## 3. Legacy Mimic

Source: Cartwright, Horn, Lewis, *Legacy Mimic* (2022),
https://martinfowler.com/articles/patterns-legacy-displacement/legacy-mimic.html.

### Intent

The new system interacts with the legacy system in a way that leaves the old
system unaware that anything has changed.

### Problem and forces

- During an incremental replacement, the new world cannot be cleanly isolated
  from the old one.
- A Transitional Architecture requires the new world to provide data or other
  interactions to "keep the lights on" in the legacy.
- In that situation the new system has to honour an existing, often implicit,
  contract: it has to become a Legacy Mimic.

### Mechanism

1. Explore the legacy technical architecture and the target architecture
   vision, and understand the current and future business processes, to
   discover the seams that split the problem into parts.
2. Legacy Mimic is the enabler for those seams: it creates options for
   different sequencing approaches, and it is also an implication of them.
3. It often realises Eric Evans' anticorruption layer (from *Domain-Driven
   Design*), with similar forces: an isolating layer that serves its clients in
   their own domain model, talks to the other system through its existing
   interface with little or no change to it, and translates in both
   directions.
4. Like an anticorruption layer, it is typically implemented with services,
   adapters, translators and facades.

### Variants: the two mimic types

The page names at least two common types, best explained as providing or
consuming services:

- **Service Providing Mimic.** Wraps a new implementation behind a legacy
  interface. Legacy components keep using the legacy interface without knowing
  that they now collaborate with the new implementation.
- **Service Consuming Mimic.** Collaborates with legacy systems that have not
  been replaced yet, through their existing legacy interfaces, again
  transparently to the old system.

The Transitional Architecture page adds the direction of state each type
carries: a Service Consuming Mimic replicates state from new to old ("keeping
the lights on"); a Service Providing Mimic, like Event Interception, replicates
state from old to new (Cartwright, Horn, Lewis, *Transitional Architecture*,
2022).

### When to use it

Whenever, during an incremental replacement, the new system must meet an
existing legacy contract so that the legacy keeps working. The page's "When to
Use It" section is almost entirely the worked example below; it gives no
separate list of criteria.

### When not to use it

The page gives one boundary through its example: a component that will endure
in the target architecture, such as an anticorruption layer towards an external
partner system, is not a mimic, because it is not transitional. Read as a
rule, which is an inference from the example rather than the page's wording,
this means a permanent translation layer is an anticorruption layer (see the
`hexagonal-architecture` and `ddd-strategic-design` skills) and a mimic is
meant to go. Beyond that, the page is silent.

### Costs and risks

The page does not discuss them explicitly. What follows from its problem
statement is that the contract to honour is often implicit, so it has to be
discovered and matched, both in structure and in meaning, before the legacy
can be left unaware.

### How it ends

In the example, both mimics are stated not to endure in the target
architecture. The page does not describe the removal steps; the Transitional
Architecture worked example removes the MI Data Mimic, and later the Legacy
Database Adapter that mimicked the middleware, once the responsibility each
bridged had moved (section 4).

### Worked example: extracting logistics

- A monolithic legacy system supports three business processes: Sales,
  Logistics and Business Performance.
- The option considered is Extract Value Streams for the Logistics capability,
  giving a transitional architecture shown in a figure. Extract Value Streams
  is a draft pattern in the series; its intent line on the overview reads
  "Identify and separate key value streams" (Cartwright, Horn, Lewis,
  *Patterns of Legacy Displacement*, 2024).
- For the new logistics system to process sales fulfilment, the page proposes
  Event Interception, and classifies that event interceptor as a **Service
  Providing Mimic** because it conforms to the legacy interface, in the form of
  consuming legacy events. By the page's own definitions this classification
  can read as counter-intuitive, since the interceptor consumes events; this
  file reports the page's classification as it stands.
- To keep the Business Performance process working, a **Service Consuming
  Mimic** replicates the logistics metrics it needs into the legacy reporting
  database, conforming to that database's schema and semantics.
- Both components are transitional and will not endure in the target
  architecture.
- The existing Logistics Partner System still has to be integrated, so the new
  logistics system uses an anticorruption layer. Because that layer endures, it
  is not a mimic; it exists so that the external system's model does not
  compromise the new logistics domain model.

### Related patterns

- **Transitional Architecture.** The mimic is how the new world keeps the
  lights on in the legacy.
- **Anticorruption layer.** A mimic often realises one; the difference is
  permanence.
- **Event Interception.** In the example, an event interceptor is a Service
  Providing Mimic; the Event Interception page also suggests considering a
  mimic instead of a separate interceptor when several callers share one
  replaced interface.
- **Extract Value Streams.** The sequencing option that creates the need for
  the mimics in the example.

### TypeScript illustration: a service-providing mimic adapter

*Illustration of a mechanism, not code from the series.* It shows a Service
Providing Mimic as the *Legacy Mimic* page defines it: a new implementation
wrapped behind a legacy interface, so legacy callers keep their contract and do
not know they now talk to the new component, with translation in both
directions as in an anticorruption layer. The legacy contract below (field
names, padded strings, status codes) is a made-up example of the kind of
implicit contract the page warns about; in a real estate it is discovered by
observing the legacy, not designed.

```typescript
const MAX_LOGGED_LENGTH = 64;

// The legacy contract, as legacy callers already use it. Hypothetical values:
// quantities arrive as zero-padded strings; status "00" means reserved,
// "05" means insufficient stock, "99" means the request failed.
interface LegacyReserveRequest {
  readonly ITEM_CODE: string;
  readonly QTY: string;
}

type LegacyStatus = "00" | "05" | "99";

interface LegacyReserveReply {
  readonly STATUS: LegacyStatus;
  readonly RESERVATION_REF: string;
}

interface LegacyStockReservation {
  reserveStock(request: LegacyReserveRequest): Promise<LegacyReserveReply>;
}

// The new component's own model, free of legacy formats.
type ReservationOutcome =
  | { readonly kind: "reserved"; readonly reservationId: string }
  | { readonly kind: "insufficient-stock"; readonly available: number };

interface InventoryReservations {
  reserve(sku: string, quantity: number): Promise<ReservationOutcome>;
}

interface Logger {
  error(event: string, fields: Readonly<Record<string, string>>): void;
}

// Request fields and causes are untrusted: cap them before they are logged.
function bounded(value: string): string {
  return value.length <= MAX_LOGGED_LENGTH ? value : `${value.slice(0, MAX_LOGGED_LENGTH)}...`;
}

// Total: some thrown values (an object without a prototype, for example)
// throw again when converted to a string.
function describe(error: unknown): string {
  try {
    return bounded(error instanceof Error ? error.message : String(error));
  } catch {
    return "unprintable thrown value";
  }
}

// Transitional: implements the legacy interface on top of the new component,
// and is removed once no legacy caller remains.
class StockReservationMimic implements LegacyStockReservation {
  constructor(
    private readonly inventory: InventoryReservations,
    private readonly logger: Logger,
  ) {}

  async reserveStock(request: LegacyReserveRequest): Promise<LegacyReserveReply> {
    const rawQuantity = request.QTY.trim();
    const quantity = /^\d+$/.test(rawQuantity) ? Number.parseInt(rawQuantity, 10) : NaN;
    const sku = request.ITEM_CODE.trim();
    if (sku === "" || !Number.isInteger(quantity) || quantity <= 0) {
      this.logger.error("mimic.invalid-legacy-request", {
        itemCode: bounded(request.ITEM_CODE),
        quantity: bounded(request.QTY),
      });
      return { STATUS: "99", RESERVATION_REF: "" };
    }

    let outcome: ReservationOutcome;
    try {
      outcome = await this.inventory.reserve(sku, quantity);
    } catch (error: unknown) {
      // Legacy callers already handle "99" as a failure; the cause is logged
      // here, where the new component's diagnostics live.
      this.logger.error("mimic.reservation-failed", {
        sku: bounded(sku),
        cause: describe(error),
      });
      return { STATUS: "99", RESERVATION_REF: "" };
    }

    return toLegacyReply(outcome);
  }
}

function toLegacyReply(outcome: ReservationOutcome): LegacyReserveReply {
  switch (outcome.kind) {
    case "reserved":
      return { STATUS: "00", RESERVATION_REF: outcome.reservationId };
    case "insufficient-stock":
      return { STATUS: "05", RESERVATION_REF: "" };
    default: {
      const unhandled: never = outcome;
      throw new Error(`Unhandled reservation outcome: ${JSON.stringify(unhandled)}`);
    }
  }
}
```

The failure path returns the status the legacy callers already treat as a
failure, because honouring the existing contract is the point of a mimic; the
cause is not swallowed, it is logged on the new side. Every value the mimic
logs (the raw request fields, the item code, the cause) is capped at 64
characters, plus an ellipsis when cut, because it comes from a legacy caller
or from the new component's error. If the legacy contract
reports failures differently (an exception, a fault message), the mimic must
reproduce that instead.

---

## 4. Transitional Architecture

Source: Cartwright, Horn, Lewis, *Transitional Architecture* (2022),
https://martinfowler.com/articles/patterns-legacy-displacement/transitional-architecture.html.

### Intent

Software elements installed to ease the displacement of a legacy system,
intended to be removed once the displacement is complete.

### Problem and forces

- A successful displacement replaces the legacy gradually, delivering benefits
  early and avoiding the risk of a big bang.
- The legacy and the new system therefore run simultaneously, with behaviour
  split between them, and that split changes often as the legacy withers.
- Intermediate configurations may need integrations that have no place in the
  target architecture. Put bluntly by the page: you will have to invest in work
  that will be thrown away.

### Mechanism

1. **Treat it as scaffolding.** Like scaffolding on a building renovation, it
   is an unavoidable investment that enables critical work, mitigates risk, may
   unlock new options, and is dismantled when the work is done. In a
   displacement, the scaffolding is software that eases or enables the current
   evolutionary step towards the target architecture; it is not needed once the
   target is reached and must then be removed.
2. **Introduce seams into the monolith.** Displacing a monolith in several
   steps, by subset of functionality or of data (for example with Extract
   Value Streams and Extract Product Lines), requires seams. Components that
   introduce a seam are transitional: they disappear with the monolith and are
   not needed for its existing duties.
3. **Create a seam on a communication path.** Look at how the parts of the
   monolith communicate and put a component in the communication path that can
   divert or duplicate traffic: Event Interception for events, Branch by
   Abstraction for APIs. Legacy Mimics then introduce new components into the
   legacy flows.
4. **Deal with direct data access.** Legacy systems often access data
   directly. If possible, introduce a seam by replacing direct data access with
   an API, for example the Repository pattern. When that is impossible,
   replicate system state; Legacy Mimic and Event Interception both help there.
5. **Choose a path by cost and benefit.** There are many pathways to a clear
   destination, each enabled by or requiring different Transitional
   Architecture. Analyse cost and benefit per path, in enough detail to see
   whether it affects the choice.
6. **Plan for removal.** It can be worth investing a little more in affordances
   that make later removal easier, and removal must actually happen: leftover
   components complicate future maintenance and evolution.

### Variants

The page tabulates the patterns commonly used as Transitional Architecture:

| Purpose | Patterns |
| --- | --- |
| Creating seams | Event Interception, Legacy Mimic, Branch by Abstraction, Repository, anticorruption layer |
| Replicating state from new to old ("keeping the lights on") | Legacy Mimic (Service Consuming Mimic) |
| Replicating state from old to new | Legacy Mimic (Service Providing Mimic), Event Interception |

### When to use it

Disposable does not mean low value; the value has to be compared with the cost
of building it. The page names two sources of value:

- **Faster time to value.** Its metaphor is painter's tape: taping the trim
  costs time but makes painting faster and less dependent on skill. Example: a
  new dashboard combining legacy data and data from the new system can ship
  sooner with a gateway that reads and converts the legacy-sourced data. The
  gateway is discarded with the legacy, but the integrated dashboard's value in
  the meantime may exceed its cost. When the comparison is close, factor in the
  chance that the legacy replacement takes longer than expected.
- **Reduced risk.** Example: Event Interception on a customer management system
  costs something but enables a gradual migration of customers (for example
  through Extract Product Lines or Extract Value Streams). Migrating a subset
  lowers both the chance and the impact of failure, and the interception makes
  reverting to the previous state easy.

The page's rule of thumb: teams should always consider Transitional
Architecture during a displacement, brainstorm ways temporary software could
deliver these benefits, and weigh them against its cost. The authors expect
people would be surprised how often temporary software repays its cost.

### When not to use it

The page states no rule. The criterion it implies is the comparison above:
when the gains in time to value and risk do not exceed the cost of building
and then removing the temporary software.

### Costs and risks

- It is a throwaway investment, which the page states directly.
- Components that are not removed complicate future teams' work.
- Each extra piece of it means more to go wrong, more to operate and more
  cognitive load (Cartwright, Horn, Lewis, *Event Interception*, 2024).

### How it ends

Removal is part of the pattern: build in removal affordances and make sure the
removal happens. The worked example removes each component once the
responsibility it bridged has moved.

### Worked example: removing the integration middleware

The page takes this example from the overview article and simplifies it from a
much larger displacement programme.

- **Legacy configuration.** The main legacy system priced products and published
  them to a Legacy Storefront through Integration Middleware. The middleware
  consumed product-published events from a legacy queue and handled the
  long-running orchestration of how products appeared on the storefront. On a
  sale, the storefront called the middleware, which updated the product status
  in the shared legacy database. The middleware also kept its own state in that
  database, which fed critical reports through the data warehouse (a Critical
  Aggregator, covered in `data-and-aggregation.md`).
- **Target architecture.** The Legacy Storefront stays but hands some
  responsibilities to a new Storefront Manager. The manager consumes business
  events from an Asset Disposal Router when a product is routed to that sales
  channel, publishes the product to the storefront through a new API, and owns
  how the product is displayed. On a sale, the storefront calls the manager
  through the new API, which emits a business event for a downstream Asset Sale
  Processing component.
- **First enabling step.** An Event Router, an instance of Event Interception,
  creates a technical seam to route products for sale through new components.
- **Introducing the Storefront Manager.** Transitional Architecture serves two
  purposes here:
  - *Isolating new components from legacy concerns.* An Event Transformer, an
    anticorruption layer, turns the legacy message routed by the Event Router
    into a clean business event, in a format that will endure in the target
    architecture.
  - The new API between the Storefront Manager and the Legacy Storefront is
    added, with internal Event Interception so that, on a sale, the storefront
    calls back whichever system published the product.
  - *Keeping the lights on in the legacy.* A temporary Legacy Database Adapter
    consumes the new sale events and mimics the Integration Middleware by
    updating the legacy database. An MI Data Mimic, both an event interceptor
    and a Legacy Mimic, intercepts events in the new API and writes to the
    legacy database the state that the business-critical reports need.
- **Business outcome: middleware decommissioned.** The legacy still decides
  which assets can be sold and sends products for publishing, but the share
  routed to new components grows (Extract Product Lines) until all traffic
  flows without the middleware, which is then decommissioned. The Storefront
  Manager and the transitional components stay in production.
- **Asset Disposal Router introduced.** It publishes the business events the
  Storefront Manager consumes. The Event Router and the Event Transformer are no
  longer needed and are decommissioned. The critical reports have moved to data
  from the new components (Revert to Source), so the MI Data Mimic is
  decommissioned too.
- **Safe arrival.** The Asset Sale Processing component later takes over the
  last legacy responsibilities in scope; the last transitional component, the
  Legacy Database Adapter, is removed, and the Storefront Manager's events go to
  Asset Sale Processing.

### Related patterns

- **Event Interception, Legacy Mimic, Branch by Abstraction, Repository,
  anticorruption layer.** The seam-creating components; the two mimic types and
  Event Interception also replicate state.
- **Extract Value Streams and Extract Product Lines.** The slicing strategies
  that create the need for seams (Extract Product Lines is covered by the
  `legacy-displacement-method` skill; Extract Value Streams is a draft pattern
  in the series, whose overview intent line is "Identify and separate key value
  streams").
- **Critical Aggregator and Revert to Source.** Both appear in the worked
  example (`data-and-aggregation.md`).

---

## 5. Mechanisms: Enterprise Integration Patterns and Change Data Capture

The patterns above rely on two families of mechanism: messaging patterns from
Enterprise Integration Patterns (Hohpe, Woolf), and Change Data Capture. Vendor
setup is out of scope; the products named below only illustrate.

### Enterprise Integration Patterns

The Event Interception page links to the Enterprise Integration Patterns
catalogue for Wire Tap, Message Router and Content-Based Router; the overview
links Message Translator through its Legacy Event Adapter and also uses Wire
Tap and Content-Based Router in its narrative. The catalogue pages are excerpts
of the Hohpe and Woolf book; the descriptions below come from those pages only.

- **Message Router.** Where processing steps are joined by channels, a filter
  that takes a message from one channel and republishes it on one of several
  output channels according to conditions. It changes only the destination,
  never the content; the surrounding components are unaware of it; and its
  routing rules sit in one place, so a new message type or a rule change touches
  only the router. Variants listed there include Content-Based Router, Dynamic
  Router, Message Filter and Recipient List.
- **Content-Based Router.** Where one logical function is spread across several
  physical systems, it inspects each message's content (the presence or value of
  fields) and forwards it to the right channel. Because its rules change often,
  keep them easy to maintain; in complex cases, make it a configurable rules
  engine. In a displacement this is how you decide, message by message, whether
  the legacy or the new consumer handles it (section 2's illustration).
- **Wire Tap.** Point-to-point channels deliver each message to one consumer,
  which hides the traffic. A Wire Tap is a fixed, two-output Recipient List that
  forwards an unchanged copy to the main channel and to a secondary channel, so
  any analysis lives in a separate component; it is non-intrusive and reusable.
  In a displacement it lets a new system observe a legacy flow without
  disturbing it; the overview's example feeds warehouse tables that key
  performance indicator reports depend on.
- **Message Translator.** Systems use different data formats for the same
  entity; a Message Translator is a filter that converts a message from one
  format to another, the messaging counterpart of the Gang of Four Adapter.
  Related entries: Canonical Data Model, Normalizer, Content Enricher, Content
  Filter, Channel Adapter. In the series it underpins the Legacy Event Adapter
  that keeps the legacy format from leaking into the new architecture.

### Change Data Capture

**In the series.** The Event Interception page presents CDC as a way to derive
an event stream from a database's transaction log, cites Debezium feeding Kafka
for new applications, and uses CDC to keep migrated data in sync with the
legacy in its case study, while noting that CDC is not strictly interception
(Cartwright, Horn, Lewis, *Event Interception*, 2024).

**How log-based capture works, with Debezium as the example.** Connectors read
each database's own log (for example the MySQL binary log or PostgreSQL logical
replication) and by default publish one topic per table; transformations can
reroute or flatten the records. Debezium runs as Kafka Connect source
connectors, as a standalone server that needs no Kafka, or embedded in a Java
application (Debezium, *Architecture*). Capturing from the log records every
change, deletes included, with latency in the millisecond range and without the
load of polling, requires no change to the data model (no "last updated"
column), can carry the prior row state and transaction metadata, and covers
existing data through initial and incremental snapshots (Debezium,
*Features*).

**CDC in a strangler-style migration** (Ibryam, Red Hat Developer, 2021):

- Move reads first, to a new service fed by CDC, while writes stay in the
  legacy; move writes afterwards. If the legacy must keep running once writes
  have moved, stream the changes back to it.
- Use the outbox pattern to avoid dual writes.
- Use transformations on the stream as an anticorruption layer, and filters to
  stream only the tables and columns needed; a schema registry protects
  consumers from changes to the source schema.
- Splitting the code before the data gives false progress.
- The article does not cover the risks of cyclic, bidirectional replication.

**On a mainframe** (Ferri, Coggrave, *Uncovering the Seams in Mainframes for
Incremental Modernisation*, 2024): the authors used CDC to replicate DB2 and
VSAM data to the cloud as event streams, with adapters sending cloud output
back, and caution against building products directly on the replica schema.

**Its limit: state changes, not business intent.** CDC captures that a row
changed, not why. Treating row changes as domain events couples every consumer
to the legacy schema unless a translation layer (a Message Translator, a Legacy
Event Adapter, or transformations on the stream) sits in between. This caution
is a synthesis of Ibryam's anticorruption advice and Ferri and Coggrave's
warning about the replica schema, not a direct claim of the series.

---

## 6. Choosing within this group

All three patterns create a seam or work through one; they differ in where the
seam sits and in which direction state flows.

- **Is there an integration point to use as a seam** (a queue, an HTTP call, a
  batch file, a database write)?
  - Yes: **Event Interception**, choosing the mechanism by the integration
    technology: header filtering or a Content-Based Router on messaging, a
    reverse proxy or an API gateway on HTTP, a script injected into the page in
    a web front end, a trigger as a last resort at the database.
  - Only the database log is reachable: **CDC**, accepting that it is not
    strictly interception and that its events need translating.
  - The event comes from a person: consider the **human event interceptor**, a
    redesigned process or swivel chair integration for a period.
- **Is the caller cheap and safe to edit?** Route the event within the legacy
  instead, and avoid one more piece of Transitional Architecture, accepting
  that the caller takes on the new contract and its error handling, logging and
  monitoring.
- **Do several legacy callers share an interface whose provider you are
  replacing?** A **Service Providing Mimic** behind that interface plays the
  interceptor's role.
- **Does the legacy still need data or behaviour the new system now owns?** A
  **Service Consuming Mimic** keeps the lights on through the legacy's existing
  interfaces.
- **Will the translation layer outlive the legacy?** Then it is an
  anticorruption layer, not a mimic.
- **For every component above:** it is **Transitional Architecture**. Weigh its
  value (faster time to value, reduced risk) against the cost of building and
  removing it, path by path, and give it a removal plan.

---

## 7. Sources

Series pages (Ian Cartwright, Rob Horn, James Lewis, martinfowler.com):

- *Patterns of Legacy Displacement*, the overview, first published 20 July
  2021, revised 5 March 2024:
  https://martinfowler.com/articles/patterns-legacy-displacement/
- *Event Interception*, 5 March 2024:
  https://martinfowler.com/articles/patterns-legacy-displacement/event-interception.html
- *Legacy Mimic*, 12 January 2022:
  https://martinfowler.com/articles/patterns-legacy-displacement/legacy-mimic.html
- *Transitional Architecture*, 28 March 2022:
  https://martinfowler.com/articles/patterns-legacy-displacement/transitional-architecture.html

Martin Fowler, bliki:

- *Strangler Fig*, 22 August 2024 ("Strangler Fig Application" remains the
  pattern name): https://martinfowler.com/bliki/StranglerFigApplication.html
- *Original Strangler Fig Application*, 29 June 2004, superseded by the entry
  above: https://martinfowler.com/bliki/OriginalStranglerFigApplication.html
- *Legacy Seam*, 4 January 2024:
  https://martinfowler.com/bliki/LegacySeam.html

Enterprise Integration Patterns (Hohpe, Woolf), catalogue pages:

- *Message Router*:
  https://www.enterpriseintegrationpatterns.com/patterns/messaging/MessageRouter.html
- *Content-Based Router*:
  https://www.enterpriseintegrationpatterns.com/patterns/messaging/ContentBasedRouter.html
- *Wire Tap*:
  https://www.enterpriseintegrationpatterns.com/patterns/messaging/WireTap.html
- *Message Translator*:
  https://www.enterpriseintegrationpatterns.com/patterns/messaging/MessageTranslator.html

Change Data Capture:

- Debezium documentation, *Architecture*:
  https://debezium.io/documentation/reference/stable/architecture.html
- Debezium documentation, *Features*:
  https://debezium.io/documentation/reference/stable/features.html
- Bilgin Ibryam, Red Hat Developer article on CDC in strangler-style
  migrations, 14 June 2021, updated 8 May 2024:
  https://developers.redhat.com/articles/2021/06/14/application-modernization-patterns-apache-kafka-debezium-and-kubernetes
- Alessio Ferri, Tom Coggrave, *Uncovering the Seams in Mainframes for
  Incremental Modernisation*, martinfowler.com, 26 March to 10 April 2024:
  https://martinfowler.com/articles/uncovering-mainframe-seams.html

The series exists only as articles on martinfowler.com; no book was found.
Everything above is paraphrased, with no page or section numbers. The
TypeScript illustrations are this plugin's own, written to show the mechanisms
the cited pages describe.
