# Patterns of Legacy Displacement: technical patterns

Research stream 02. Source: the "Patterns of Legacy Displacement" series by
Ian Cartwright, Rob Horn and James Lewis, on martinfowler.com. Every page
below was downloaded in full as raw HTML with `curl` and converted to text
before being summarised. All content is paraphrased; short phrases in
quotation marks are verbatim from the cited page.

Method notes and caveats (apply to the whole file):

- Diagrams on these pages are images without captions or alternative text in
  the HTML, so their content is not captured here. Where the prose says "see
  the figure", the figure's content is unknown to this research.
- "Not stated on the page" means the page was read in full and does not
  address the point. Anything marked **Inference** is this researcher's
  reading, not the authors' text.
- Page dates are the publication dates printed on each page.

| Pattern                   | Page date        | URL                                                                                                |
| ------------------------- | ---------------- | -------------------------------------------------------------------------------------------------- |
| Event Interception        | 05 March 2024    | https://martinfowler.com/articles/patterns-legacy-displacement/event-interception.html        |
| Legacy Mimic              | 12 January 2022  | https://martinfowler.com/articles/patterns-legacy-displacement/legacy-mimic.html              |
| Transitional Architecture | 28 March 2022    | https://martinfowler.com/articles/patterns-legacy-displacement/transitional-architecture.html |
| Divert the Flow           | 20 January 2022  | https://martinfowler.com/articles/patterns-legacy-displacement/divert-the-flow.html           |
| Revert to Source          | 07 July 2022     | https://martinfowler.com/articles/patterns-legacy-displacement/revert-to-source.html          |
| Critical Aggregator       | 19 January 2022  | https://martinfowler.com/articles/patterns-legacy-displacement/critical-aggregator.html       |

---

## 1. Event Interception

Source for this whole section:
https://martinfowler.com/articles/patterns-legacy-displacement/event-interception.html

### Page date and history

- Dated 05 March 2024 on the page.
- The page states that the pattern was first published on the site by Martin
  Fowler in 2004 as a bliki entry, and that this text supersedes that earlier
  description.
- The "Significant Revisions" entry for 05 March 2024 has no description text
  in the HTML.

### Intent

Intercept updates to system state and route some of them to a new component
(paraphrase of the page subtitle).

### Problem and forces

- Displacing a legacy system piece by piece means identifying, extracting and
  replacing capabilities; during that time legacy and replacement must
  interact over state changes, commands, queries or user interactions.
- The legacy system is usually hard or expensive to change, often the very
  reason the displacement exists, so a mechanism is needed that integrates new
  capabilities while touching legacy as little as possible.
- The answer is to find the existing integration points between legacy
  components and use them as seams ("technical seams") for introducing new
  capabilities.

### How it works

1. Inventory the candidate interception targets. The page lists message
   consumers, HTTP APIs, SQL connections and batch jobs, among others.
2. Use these existing integration points between legacy components as seams
   to break apart, extract, or integrate with new components.
3. Intercept events travelling from one component to another and route them
   to new components or services.
4. The two stated aims while doing so: minimise changes to the legacy
   components that produce or consume the events, and allow events to reach
   a new system, with or without duplication.

### Implementation variants listed on the page

- **Messaging infrastructure.** Called a lucky case, because messaging already
  decouples producer from consumer. Enterprise Integration Patterns such as
  Wire Tap, Message Router and Content-Based Router can intercept or create
  events routed to new or legacy systems.
  - Simple case: filtering on message headers. The page gives JMS Message
    Selectors as an example. The legacy consumer must be configured with the
    selector so that it effectively filters.
  - Complex case: routing on the message body (Content-Based Routing). A
    routing component consumes the message, inspects the payload and
    re-enqueues it onto new destination queues. The legacy consumer must then
    be reconfigured to read from the new destination.
- **Reverse proxy.** Redirects HTTP(S) requests to different resources.
  Typically routes on simple inspection of host and port, paths, query
  parameters and headers. Routing on form data contents may need a custom
  implementation but gives a lot of flexibility.
- **API Gateway.** A level of indirection between a service's published
  endpoint and its implementation. Coarse-grained: it lets you apply Branch by
  Abstraction by routing all requests to an implementation of your choice.
  Finer-grained: routing per request or per payload content may be possible.
- **Inside a web application: progressive enhancement.** Make one small change
  to the legacy web application, adding a script element to a template (or
  every in-scope page). That script is developed and released independently,
  which decouples the modernisation release cycle from legacy changes, and
  uses progressive enhancement to intercept user actions and change
  behaviour, for example attaching or overriding an event handler to change
  the URL a form submits to.
  - Example on the page: replacing a legacy product images solution on a web
    storefront. A new system let users submit several images per product and
    specialists quality-assure them. A script tag was added to the
    storefront's global template; the script checked whether the new system
    had images for a product and, if so, rendered a carousel. The page reports
    that the richer carousel enabled a higher sale price.
- **Database layer: pre-commit triggers.** The page concedes that by the time
  a change reaches the legacy database one could argue it is too late to
  intercept. Still, a pre-commit trigger can intercept a write and act, for
  example inserting a row in a separate Events table for a new component to
  process, while the original write proceeds (or is aborted). Warning on the
  page: changing the existing write behaviour needs significant care because
  it may break a vital implicit contract.

Alternatives and considerations listed separately on the page:

- **The human event interceptor.** If the event comes from a user action,
  intercept it at source by having users do something else. Redesigning the
  business process may make legacy events irrelevant. Otherwise you can
  accept, for a period, a worse user experience and possibly lower operational
  efficiency instead of building a technical seam: "Swivel chair integration",
  where users act on the new system and/or the old one, can provide the seam.
- **Post-commit triggers.** They do not intercept the write, but can create
  events notifying other systems that a state change happened.
- **Change Data Capture (CDC).** Technologies that build an event stream from
  entries appended to a database transaction log. The authors' teams have had
  good experiences using Debezium to produce a Kafka event stream for new
  applications. The page says this is not strictly interception; the stream
  is consumed by a new system running in parallel.
- **Routing events within legacy.** The obvious alternative to an
  interceptor: modify the caller so it calls the new system directly.
  Trade-offs stated:
  - Separation of concerns and complexity: the caller must take on everything
    an interceptor would otherwise own (the new interface contract, message
    structures, error handling, logging, monitoring, alerting).
  - Avoided complexity: modifying legacy avoids yet another piece of
    Transitional Architecture, so less to go wrong, less to operate and lower
    cognitive load.
  - Where several callers share one interface whose provider is being
    replaced, consider Legacy Mimic instead: the new component implements the
    legacy interface and so plays the interceptor role without adding extra
    Transitional Architecture.

### When to use it

- The page says that if you use the Strangler Fig pattern you will also be
  using some form of Event Interception, and that a creative team will find
  many places to create seams with it.

### When not to use it

- Not stated as a list. The "Routing events within legacy" trade-off above is
  the page's closest guidance: when modifying the caller is feasible, it
  avoids adding Transitional Architecture; and when many callers share an
  interface being replaced, Legacy Mimic may be preferable.

### Costs and risks

- Changing existing write behaviour with pre-commit triggers risks breaking a
  "vital implicit contract".
- An interceptor is itself extra Transitional Architecture to build and
  operate (implied by the "Routing events within legacy" trade-off).
- Content-based routing requires reconfiguring the legacy consumer to read
  from the new destination, so it is not zero-change for legacy.
- Human interception trades user experience and operational efficiency for
  speed.

### How it is removed or ends

- Not stated on the Event Interception page itself. The Transitional
  Architecture page classes Event Interception as a seam-creating,
  transitional component and its worked example shows the Event Router
  (an Event Interception instance) being decommissioned once another component
  took over deciding which assets were for disposal (see section 3).

### Worked example: incremental domain extraction (case study)

Context: a client's legacy system had stability issues and had become hard to
maintain and slow to update; the decision was to displace it with
capabilities delivered by a service-based architecture, using Strangler Fig
to extract domains one at a time. Constraints: the legacy system had to stay
in use without interruption; maintenance and enhancement of legacy had to
continue (minimising change to domains being extracted was allowed); changes
to legacy had to be minimal because retained knowledge of it was very scarce.
The legacy architecture was mainly presentation, domain and data layers.

- **Stage 1, dark launch services for one domain.** The team built services for
  a single business domain and kept their data in sync with legacy. The
  services were dark launched (no consumers) so the team could validate that
  migration and synchronisation reached full parity with the legacy store and
  fix reconciliation issues without business impact. Historical data moved
  through a one-shot migration; ongoing sync used CDC, which the page notes
  is not strictly Event Interception.
- **Stage 2, intercept all reads.** The legacy persistence layer was changed to
  redirect all reads for the domain to the new services; writes still went to
  the legacy store. The page calls this Branch by Abstraction: the
  persistence layer's interface stayed the same, with a new implementation
  underneath.
- **Stage 3, intercept all writes.** Writes for the domain were redirected to
  the new services, which became the System of Record because the legacy store
  was no longer updated. Downstream uses of that data, such as reports, had to
  migrate to the new service too.
- **Stage 4, migrate business rules.** Business logic moved into the new
  services, turning anaemic data services into real business services. The
  front end was unchanged and used a legacy facade that redirected to the new
  services.

### Related patterns and how they combine (per the page)

- **Strangler Fig:** Event Interception and Legacy Mimic are described as ways
  to realise the more general Strangler Fig pattern; using Strangler Fig
  implies some form of Event Interception.
- **Branch by Abstraction:** an API Gateway can apply it at coarse grain; stage
  2 of the case study is an instance of it.
- **Legacy Mimic:** an alternative when several callers share an interface
  whose provider is replaced.
- **Transitional Architecture:** an interceptor is a piece of it.
- **Dark Launching, CDC:** used together with interception in the case study.
- Enterprise Integration Patterns named: Wire Tap, Message Router,
  Content-Based Router.

---

## 2. Legacy Mimic

Source for this whole section:
https://martinfowler.com/articles/patterns-legacy-displacement/legacy-mimic.html

### Page date

12 January 2022. The "Significant Revisions" entry for that date has no
description text in the HTML.

### Intent

The new system interacts with the legacy system in a way that leaves the old
system unaware that anything changed (paraphrase of the page subtitle).

### Problem and forces

- During incremental replacement the new world cannot be cleanly isolated from
  the old.
- A Transitional Architecture requires the new world to provide data or other
  interactions to "keep the lights on" in legacy.
- In that situation the new system has to honour an existing, often implicit,
  contract, so it must become a Legacy Mimic.

### How it works

1. Explore the legacy technical architecture and the target architecture
   vision, and understand current and future business processes, to discover
   seams that split the problem into parts.
2. Legacy Mimic is the enabler for those seams; it creates options for
   different sequencing approaches and is also an implication of them.
3. It often realises Eric Evans's Anti-Corruption Layer (Domain-Driven
   Design), with similar forces: an isolating layer that serves clients in
   their own domain model, talks to the other system through its existing
   interface with little or no change to it, and translates in both
   directions. The page quotes Evans's intent at length; this file only
   paraphrases it.
4. Like an Anti-Corruption Layer, its implementation typically uses Services,
   Adapters, Translators and Facades.

### Implementation variants: the two mimic types

The page says there are at least two common types, best explained as
providing or consuming services:

- **Service Providing Mimic:** wraps a new implementation behind a legacy
  interface. Legacy components keep using the legacy interface without knowing
  they now collaborate with the new implementation.
- **Service Consuming Mimic:** collaborates with not-yet-replaced legacy
  systems through their existing legacy interfaces, again transparently to the
  old system.

### When to use it

- Whenever, during incremental replacement, the new system must meet an
  existing legacy contract to keep legacy working (from the problem section).
- The page's "When to Use It" section is almost entirely the worked example
  below; it does not give a separate list of criteria.

### When not to use it

- The example states that a component that will endure in the target
  architecture (an Anti-Corruption Layer towards an external partner system)
  is not a mimic, because it is not transitional. **Inference:** the page
  frames a mimic as inherently transitional; a permanent translation layer
  should be modelled as an Anti-Corruption Layer instead.

### Costs and risks

- Not discussed explicitly on this page. **Inference:** the new system must
  honour an often implicit contract, which implies discovering and matching
  that contract (schema and semantics) correctly.

### How it is removed or ends

- In the example, both mimics are stated not to endure in the target
  architecture: they are transitional. The page does not describe the removal
  steps.

### Worked example

- A monolithic legacy system supports three business processes: Sales,
  Logistics and Business Performance.
- The option considered is Extract Value Streams for the Logistics capability,
  giving a transitional architecture (shown in a figure not captured here).
- For the new logistics system to process sales fulfilment, Event Interception
  is proposed. The page classifies this Event Interceptor as a **Service
  Providing Mimic**, because it conforms to the legacy interface (consumption
  of legacy events). **Uncertain:** by the page's own definitions this
  classification can read as counter-intuitive (the interceptor consumes
  legacy events); this file reports the page's wording as is.
- To keep the Business Performance process working, a **Service Consuming
  Mimic** replicates the needed logistics metrics into the legacy reporting
  database, conforming to that database's schema and semantics.
- Both components are transitional and will not endure in the target
  architecture.
- The existing Logistics Partner System still has to be integrated, so the new
  Logistics system uses an Anti-Corruption Layer. Because it endures, it is
  not a mimic; it exists so the external system's model does not compromise
  the new Logistics domain model.

### Related patterns and how they combine (per the page)

- **Transitional Architecture:** the mimic is how the new world keeps the
  lights on in legacy.
- **Anti-Corruption Layer:** a mimic often realises it; the distinction is
  permanence.
- **Event Interception:** in the example, an Event Interceptor is a Service
  Providing Mimic.
- **Extract Value Streams:** the sequencing option that creates the need for
  the mimics in the example.

---

## 3. Transitional Architecture

Source for this whole section:
https://martinfowler.com/articles/patterns-legacy-displacement/transitional-architecture.html

### Page date

28 March 2022 ("Initial Publication").

### Intent

Software elements installed to ease the displacement of a legacy system,
intended to be removed once displacement is complete (paraphrase of the page
subtitle).

### Problem and forces

- Successful displacement replaces legacy gradually, delivering benefits early
  and avoiding Big Bang risk.
- Legacy and new must therefore run simultaneously, with behaviour split
  between them, and that split changes often as legacy withers.
- Intermediate configurations may need integrations that have no place in the
  target architecture. Put bluntly by the page: you will have to invest in
  work that will be thrown away.

### How it works

- **Scaffolding metaphor.** Like scaffolding on a building renovation: an
  unavoidable investment that enables critical work, mitigates risk, may
  unlock new options, and is dismantled when the work is done.
- In displacement, the scaffolding is software components that ease or enable
  the current evolutionary step towards the target architecture; they are not
  needed once it is reached and must be removed.
- Displacing a monolith in several steps (by subset of functionality or of
  data, for example with Extract Value Streams and Extract Product Lines)
  requires introducing seams into the monolith. Components that introduce a
  seam are transitional because they disappear when the monolith goes and are
  not needed for the monolith's existing duties.
- **Creating a seam:** look at how parts of the monolith communicate and put a
  component in the communication path that can divert or duplicate traffic.
  Event Interception does this for events, Branch by Abstraction for APIs.
  Legacy Mimics then introduce new components into the legacy flows.
- **Data:** legacy systems often access data directly. If possible, introduce a
  seam by replacing direct data access with an API, for example the
  Repository pattern. When that is impossible, replicate system state; Legacy
  Mimic and Event Interception both help there.
- **Choosing a path:** there are many pathways to a clear destination, each
  enabled by or requiring different Transitional Architecture. Do a
  cost/benefit analysis per path, detailed enough to see whether it affects
  the choice.
- **Plan for removal:** it can be worth investing a little more to add
  affordances that make later removal easier, and removal must actually
  happen: unused leftover components complicate future maintenance and
  evolution.

### Catalogue table on the page: patterns commonly used as Transitional Architecture

- Creating seams: Event Interception, Legacy Mimic, Branch by Abstraction,
  Repository, Anti-Corruption Layer.
- Replicating state new to old ("keeping the lights on"): Legacy Mimic
  (Service Consuming Mimic).
- Replicating state old to new: Legacy Mimic (Service Providing Mimic), Event
  Interception.

### When to use it

- The page argues that disposable does not mean low value; the value must be
  compared with the cost of building it. Two sources of value:
  1. **Faster time to value.** Painter's tape metaphor: taping the trim costs
     time but makes painting faster and less skill-dependent. Example: a new
     dashboard combining legacy data and new-system data can ship sooner with a
     gateway that reads and converts legacy-sourced data; the gateway is
     discarded with legacy, but the integrated dashboard's value in the
     meantime may exceed its cost. If the comparison is close, factor in the
     chance that the legacy replacement takes longer than expected.
  2. **Reduced risk.** Example: Event Interception on a customer management
     system costs something but enables gradual migration of customers (for
     example via Extract Product Lines or Extract Value Streams). Migrating a
     subset lowers the chance and the impact of failure, and Event
     Interception makes reverting to the previous state easy.
- Rule of thumb from the page: teams should always consider Transitional
  Architecture during displacement, brainstorm ways temporary software could
  deliver these benefits, and weigh them against the cost. The authors expect
  people would be surprised how often temporary software repays its cost.

### When not to use it

- Not stated as a rule. The implied criterion is the cost/benefit comparison
  above: when the time-to-value and risk-reduction benefits do not exceed the
  cost of building and removing the temporary software.

### Costs and risks

- Throwaway investment (stated directly).
- Leftover components that are not removed complicate future teams' work.
- **Cross-reference:** the Event Interception page notes that each extra piece
  of Transitional Architecture means more to go wrong, more to operate and
  more cognitive load
  (https://martinfowler.com/articles/patterns-legacy-displacement/event-interception.html).

### How it is removed or ends

- Removal is part of the pattern; build in removal affordances and make sure
  removal happens. The worked example shows each component removed once the
  responsibility it bridged has moved (see below).

### Worked example: architecture evolution (middleware removal)

The page says this example comes from the overview article and is simplified
from a much larger displacement programme.

- **Legacy configuration.** The main Legacy system priced products and
  published them to a Legacy Storefront through Integration Middleware. The
  middleware consumed product-published events from a Legacy Queue and handled
  the long-running orchestration of how products appeared on the storefront.
  On sale, the storefront called the middleware, which updated product status
  in the shared Legacy Database. The middleware also stored its own state in
  that database, which fed critical reports via the data warehouse (the page
  points to Critical Aggregator).
- **Target architecture.** The Legacy Storefront stays but loses some
  responsibilities to a new Storefront Manager, which consumes business events
  from an Asset Disposal Router when a product is routed to that sales
  channel, publishes the product to the storefront through a new API, and owns
  how the product is displayed. On sale, the storefront calls the Storefront
  Manager through the new API, which emits a business event for a downstream
  Asset Sale Processing component.
- **First enabling step.** An Event Router was added: an instance of Event
  Interception creating a technical seam to route products for sale through
  new components.
- **Introducing the Storefront Manager.** Transitional Architecture served two
  purposes: isolating new components from legacy concerns, and keeping the
  lights on in legacy.
  - Isolation (Anti-Corruption Layer): an Event Transformer turned the legacy
    message routed by the Event Router into a clean business event, a format
    that would endure in the target architecture.
  - The new API between Storefront Manager and Legacy Storefront was added,
    plus internal Event Interception so that on sale the storefront would call
    back to whichever system published the product.
  - Keeping the lights on: a temporary Legacy Database Adapter consumed the new
    sale events and mimicked the Integration Middleware by updating the Legacy
    Database; and an MI Data Mimic, both an Event Interceptor and a Legacy
    Mimic, intercepted events in the new API and wrote to the Legacy Database
    the state needed by business-critical reports.
- **Business outcome: middleware decommissioned.** Legacy still decided which
  assets could be sold and sent products for publishing, but the share routed
  to new components grew (Extract Product Lines) until 100% of traffic flowed
  without the Legacy Middleware, which was then decommissioned. The Storefront
  Manager and the transitional components remained in production.
- **Asset Disposal Router introduced.** It published the new business events
  consumed by the Storefront Manager. The Event Router and Event Transformer
  were then no longer needed and were decommissioned. Since the critical
  reports had moved to data from the new components (Revert to Source), the MI
  Data Mimic was decommissioned too.
- **Safe arrival.** Later the Asset Sale Processing component took over the
  last legacy responsibilities in scope; the last transitional component, the
  Legacy Database Adapter, was then removed, and the Storefront Manager's
  events went to Asset Sale Processing.

### Related patterns and how they combine (per the page)

- Event Interception, Legacy Mimic, Branch by Abstraction, Repository and
  Anti-Corruption Layer as seam-creating components; the two mimic types and
  Event Interception for state replication.
- Extract Value Streams and Extract Product Lines as the slicing strategies
  that create the need for seams.
- Critical Aggregator and Revert to Source appear in the worked example.

---

## 4. Divert the Flow

Source for this whole section:
https://martinfowler.com/articles/patterns-legacy-displacement/divert-the-flow.html

### Page date

20 January 2022. The "Significant Revisions" entry has no description text.

### Intent

Divert cross-organisation activities away from legacy first (paraphrase of the
page subtitle).

### Problem and forces

- Legacy systems commonly contain a Critical Aggregator producing information
  vital to running the business, so it cannot be disrupted.
- In legacy it almost always degenerates into an invasive, highly coupled
  implementation that freezes itself and upstream systems in place.
- The alternative approach, leaving the aggregator until last, requires Legacy
  Mimic to keep feeding the legacy aggregator while upstream systems are
  displaced; new components remain coupled to legacy data structures and
  update frequencies, and a large, often important group of users sees no
  improvement until near the end.
- Either way requires Transitional Architecture: temporary components to keep
  the aggregator fed in place, or to feed the new implementation.

### How it works

Core idea: start the displacement by building a new implementation of the
cross-cutting capability (the Critical Aggregator in the example), decoupled
as far as possible from upstream sources; once it is in place, disable the
legacy implementation, which frees upstream sources to change or move.

- **Data sourcing.** Initially the new implementation may receive data from
  legacy, for example via Event Interception, or directly from source systems
  via Revert to Source; in practice the authors usually see a mix. As upstream
  systems are themselves displaced, the aggregator switches sources, so its
  legacy dependency shrinks over time, and it can improve data format,
  quality and timeliness as sources migrate.

Steps described on the page:

1. **Map data sources.** Understand how the aggregator links to the rest of the
   estate, down to the ultimate upstream system (example: a mainframe treated
   as the sales source of truth, while data originates in in-store tills).
   Draw the aggregator with its upstream and downstream dependencies (a system
   context diagram works); know exactly which data flows from which system and
   how often. Also record which upstream data legacy discards and where,
   because legacy is often a data bottleneck.
2. **User requirements.** Understand how end users use the capability.
   Aggregators often serve a large mix of users per report; Feature Parity
   here risks rebuilding bloated reports that miss current needs, and a
   smaller set of simpler reports and dashboards may be better. Parallel
   running may be needed so the business can confirm key numbers match.
3. **Capture how outputs are produced.** Ideally document current production of
   outputs (sequence diagram or flow chart of data reception and processing),
   but returns diminish: key knowledge is often lost and the legacy code may be
   the only documentation. Anecdote on the page: a key financial calculation
   relied on a legacy export plus a very complex spreadsheet nobody understood;
   its lineage traced back through a retired employee to a predecessor who had
   since died; reverse engineering it cost more than redefining the
   calculation from first principles. Even without feature parity, key outputs
   must still agree with legacy (example: hourly store sales reports are new,
   but month-end totals must correlate with existing numbers). Build worked
   examples of expected outputs for given inputs with end users; they help
   decide later which system, old or new, is right.
4. **Delivery and testing.** Iterate in slices: deliver one report at a time all
   the way to a production-like environment, use Parallel Running to monitor
   delivered reports while building the rest, and get beta-user feedback.
   Legacy reports often hide undiscovered bugs, so new outputs rarely match
   exactly, and mismatches are hard to explain without understanding legacy.
   Mitigation: automated tests injecting known data and checking outputs;
   ideally on both old and new to compare, but because of legacy test
   environment availability and data injection complexity, the recommended
   minimum is the new system only. Hunt down "off system" workarounds; the
   common case is leadership reports that legacy cannot actually produce,
   manually massaged by someone, sometimes for days, without leadership
   knowing.
5. **Go live.** When satisfied, divert users to the new solution, possibly in
   stages: reports for key user cohorts, a period of parallel running, then cut
   over to the new reports only.
6. **Monitoring and alerting.** Described as vital, especially while
   dependencies remain in legacy: check that updates arrive as expected, stay
   within known-good bounds, and that results are within tolerance; manual
   checking becomes costly and error-prone. Fix data issues upstream rather
   than reintroducing past workarounds. As an extra safety net, keep Parallel
   Running for a while with selective reconciliation tooling that alerts when
   old and new diverge too far.

### When to use it

- Most useful for cross-cutting functionality with upstream dependencies on
  other parts of the legacy estate; Critical Aggregator is the most common
  case. Such implementations grow large, complex and business critical.
- Especially useful when the cost and complexity of continuing to feed the
  legacy aggregator is significant, or when business process changes mean
  reports must be modified during the migration.
- Lets a programme deliver early improvements in update frequency and data
  timeliness, often key modernisation requirements, especially combined with
  Revert to Source.
- **Data warehouses:** when a migration requirement is to "support the Data
  Warehouse" and the warehouse is itself legacy, divert the flow from it to a
  better solution. Feeding the legacy warehouse identically from new systems
  is possible but recouples new systems to the legacy format, its compromises,
  workarounds and update frequencies; the authors have seen organisations
  replace much of their estate yet still run on stale data because of the
  warehouse.

### When not to use it

- Not stated explicitly. The page presents "leave the aggregator until last"
  (with Legacy Mimic) as the common alternative.

### Costs and risks

- Requires Transitional Architecture either way.
- Outputs rarely match legacy exactly because of hidden legacy bugs; mismatch
  investigation is hard.
- Capturing existing logic has diminishing returns; knowledge may be lost.
- Hidden manual "off system" workarounds may be missed.
- Ongoing dependency on legacy sources needs monitoring, alerting and possibly
  extended parallel running.

### How it is removed or ends

- The legacy implementation is disabled once the new one is in place; the new
  aggregator then progressively switches its sources away from legacy as
  upstream systems are displaced. Parallel running and reconciliation can be
  kept for a period and then, by implication, retired (**Inference** on the
  "then retired" part; the page only says "for a period").

### Worked example

- No single end-to-end case study on this page. Illustrations: the till
  versus mainframe source-of-truth example, the lost spreadsheet calculation
  anecdote, the hourly versus month-end sales report example, and the
  leadership reports massaged by hand.

### Related patterns and how they combine (per the page)

- **Critical Aggregator:** the main target of the pattern.
- **Legacy Mimic:** required by the alternative "leave until last" approach.
- **Transitional Architecture:** required by either approach.
- **Event Interception and Revert to Source:** the two ways the new aggregator
  gets its data, usually combined.
- **Feature Parity:** a trap when rebuilding reports.
- **Parallel Running (and reconciliation):** validation during delivery, go
  live and afterwards.

---

## 5. Revert to Source

Source for this whole section:
https://martinfowler.com/articles/patterns-legacy-displacement/revert-to-source.html

### Page date

07 July 2022 ("Published").

### Intent

Identify the originating source of data and integrate with it (paraphrase of
the page subtitle).

### Problem and forces

- Once a system has been integrated into, say, the mainframe, it is easier to
  reach it through the mainframe than to repeat the integration; for
  monolithic legacy this was sensible. Over time other systems fetch the data
  from legacy and the originating system is often "forgotten".
- Legacy becomes the single integration point for many systems and a key
  upstream data source for business processes. Combined with tight coupling to
  legacy data representations (for example Invasive Critical Aggregator), this
  makes displacement hard.
- Tracing data back beyond the legacy estate lets you reduce legacy dependency
  early and improve data quality and timeliness with modern integration.
- Knowing true data sources is increasingly vital for business and legal
  reasons such as GDPR; many organisations only discover true sources when
  something fails.

### How it works

1. **Trace sources and sinks** for key data flows. Depending on how the problem
   is sliced, not all systems at once, but mapping the main flows helps size
   the overall work.
2. **Produce a data flow map.** Format matters less than going beyond the
   legacy systems to the underlying integration points; the authors note many
   client architecture diagrams ignore what lies behind legacy.
3. **Trace in both directions.** Organisations tend to think only about data
   sources; the flow from legacy back to source systems is often the least
   understood and least documented.
   - **Upstream tracing:** start from business processes and trace data into
     and back through legacy. Useful technique: CRC cards, aiming for a data
     flow diagram plus sequence diagrams for key process steps. Involve the
     right people (original builders, more often current supporters). If that
     knowledge is lost, start at source and work downstream instead.
   - **Downstream tracing:** start from an integration point and trace to the
     capabilities and processes it supports, like a geologist putting dye in a
     possible river source to see where it appears. Often neglected, partly
     because Feature Parity focuses attention on existing processes;
     especially useful when legacy knowledge is scarce or when creating a new
     component or process. When data shows up downstream without a known path,
     compare it with the original source data to detect alteration.
4. **Intercept or copy at source.** Build a new integration so new components
   take data directly from the source instead of legacy. Account for both
   upstream and downstream flows, but they need not be implemented together.
5. **Fallback.** If a new integration is not possible, use Event Interception
   or similar to copy the flow to the new component, as far upstream as
   possible to reduce dependence on legacy behaviour.

### When to use it

- Extracting a capability or process relying on data ultimately sourced from
  an integration point "hiding behind" legacy.
- Works best when data passes through legacy broadly unchanged, with little
  processing or enrichment; the authors find legacy often acts merely as an
  integration hub. The typical changes in that case are data loss (fields
  dropped because legacy could not represent them or changing legacy was too
  costly and risky) and reduced timeliness (batch imports and a fixed "safe
  data update period", as in Critical Aggregator).
- Strong business case when richer, more timely data is available: source
  systems have often been upgraded, sometimes precisely to improve data, with
  benefits never realised through the legacy path.
- Two-way flows are possible with more care: updates heading to the source go
  through legacy where they may trigger or update other processes, but
  upstream and downstream flows can be split (for example, changes back to
  the source keep flowing through legacy while updates are taken directly from
  source).

### When not to use it

- **Inference** from "works best where" above: less suited where legacy
  substantially processes or enriches the data on its way.
- Stated constraint: respect the source system's cross-functional
  requirements; it must not be overloaded and must be reliable and available
  enough to serve the data directly.

### Costs and risks

- Risk of hidden transformation inside legacy; mitigate with Parallel Running
  and Reconciliation, especially when data reaches different end points via
  different paths but must yield the same results.
- Risk of overloading, or depending on an insufficiently reliable or available,
  source system.
- Two-way flows need care because legacy may trigger other processes on the
  way back.
- Tracing is hard in older systems with many integration technologies and
  lost knowledge.

### How it is removed or ends

- Not a transitional pattern on this page: the new integration to source is
  meant to stay. Remaining legacy-sourced flows can be reverted later (in the
  example, warehouse stock was a longer-term target). **Inference:** the
  pattern ends when no new component still depends on legacy for that data.

### Worked example: retail store

- A retailer with many shops and a newer online website. The website took all
  stock information from legacy, which received it from a warehouse inventory
  tracking system and from the shops via overnight batch jobs.
- The batch was fine for the warehouse (stock left once a day, so the morning
  update stayed valid for about 18 hours) but not for shops, where stock moves
  all day. So the website only sold warehouse stock.
- Site analytics combined with next-day shop data showed lost sales: stock had
  been in a store all day but the batch integration made it unusable.
- A new inventory component was built, first only for the website but aimed at
  becoming the organisation's system of record. It integrated directly with
  in-store tills, which could provide near-real-time updates; the business had
  already invested in a reliable store network (for electronic payments) with
  spare capacity. Warehouse stock was still pulled from legacy initially, with
  reverting it to source a longer-term goal.
- Outcome: the website could offer in-store stock for reservation and online
  sale, with richer, more timely stock movement data; the organisation also
  realised it could get more timely sales data, which legacy only received by
  batch. Reference data (product lines, prices) kept flowing to stores via the
  mainframe, acceptable because it changed rarely. This illustrates splitting
  the two directions of flow.

### Related patterns and how they combine (per the page)

- **Critical Aggregator / Invasive Critical Aggregator:** the coupling that
  makes legacy a hard-to-displace hub; the "safe data update period".
- **Event Interception:** fallback when a direct source integration is not
  possible.
- **Feature Parity:** a reason downstream tracing gets neglected.
- **Parallel Running and Reconciliation:** to validate that legacy does not
  alter the data.
- **Cross-reference:** Divert the Flow names Revert to Source as one of the
  ways the new aggregator gets its data
  (https://martinfowler.com/articles/patterns-legacy-displacement/divert-the-flow.html),
  and the Transitional Architecture example uses it to move critical reports
  to new-component data
  (https://martinfowler.com/articles/patterns-legacy-displacement/transitional-architecture.html).

---

## 6. Critical Aggregator

Source for this whole section:
https://martinfowler.com/articles/patterns-legacy-displacement/critical-aggregator.html

### Page date

19 January 2022. The "Significant Revisions" entry has no description text.

### Nature of the pattern

Unlike the five others, this page describes a business-system pattern and its
legacy anti-pattern form (Invasive Critical Aggregator), not a displacement
technique. Displacement guidance points to Divert the Flow, Revert to Source
and Legacy Mimic.

### Intent

Combine data from different parts of the business to support critical
decisions (paraphrase of the page subtitle).

### Problem and forces

- Business leaders decide based on activity across the whole enterprise
  (example: a manufacturer's sales margins need raw material costs, plant
  operating costs, sales levels and prices), aggregated by region, market or
  organisation, in a comprehensible form.
- A Critical Aggregator knows which systems to "visit", which files, tables
  or APIs to inspect, how to relate sources, and the aggregation business
  logic; it delivers printed tables, dashboards, or data feeds into consumers'
  spreadsheets.
- With encapsulation and separation of concerns this is not architecturally
  hard. On legacy (especially monolithic mainframes or data warehouses) the
  implementation almost always reaches directly into sub-components, so
  upstream systems cannot evolve their data structures without risking a
  break in the now Invasive Critical Aggregator, a failure that is especially
  costly and visible given its role for leadership.
- The page's Figure 1 is captioned "Reporting using Pervasive Aggregator".
  **Uncertain:** the caption says "Pervasive" while the text says "Invasive";
  likely the same concept, but the page does not reconcile the terms.

### How it works (healthy implementation)

1. Define the input data required to produce an output such as a report;
   usually it already exists in components of the architecture.
2. Build an implementation that loads and processes that source data, without
   tight coupling to source structures or breaking another component's
   encapsulation. At database level this may be ETL; at service level, an
   API. Caution: ETL often becomes coupled to the source or destination format,
   which becomes a long-term barrier to change.
3. Process record by record, or, for complex cases, with intermediate state
   triggering the next step: many implementations use a Pipeline of Pipes and
   Filters.
4. Handle timeliness: use source data at the right moments (for example after
   the trading day), which creates timing dependencies.
   - Scheduled triggering (for example run at 3am) is vulnerable to source
     delays and can yield results based on stale or corrupt data.
   - More robust: sources send or publish data when ready, and the aggregator
     runs once all inputs are present; results are later but based on valid
     input.
   - Timestamped source data, if available (often not easy in legacy), enables
     more advanced processing for consistent results, such as Versioned Value.

### When to use it

- When there is a genuine need for an overall view across many parts or
  domains of the business, typically correlating data from several domains
  into summaries or metrics for decision support.

### Legacy manifestation and challenges (the anti-pattern)

- **Origin:** limited network bandwidth and I/O speeds favoured co-locating
  processing with storage, and high-volume storage needed specialised hardware,
  hence centralised storage. Together these made legacy aggregators tightly
  coupled to source data structures, dependent on update schedules and timing,
  and often run on the same hardware as storage.
- **Invasive Critical Aggregator** puts roots into many parts of the system and
  is very hard to extract. Characteristics: no encapsulation around source
  data; processing depends directly on source formats; processing and data
  access code intermingled; usually written in batch processing languages.
- **Coupling:** any source structure change immediately affects processing and
  outputs; the usual response is freezing source formats or adding change
  control on all source data, which becomes very complex with large
  hierarchies of sources.
- **Scaling:** scales poorly with data volume; lack of encapsulation hinders
  optimisation and parallelism; execution time grows with volume; coupling of
  processing and data access forces costly vertical scaling of the whole
  system, where a well-encapsulated design could use separate commodity
  hardware.
- **Timing:** late source updates delay aggregation or cause stale-data runs,
  with serious business consequences. Implementations rely on a "safe time
  window" during which sources must be current and stable, usually a
  documented convention rather than enforced by the system. Growing processing
  time pushes source deadlines earlier; overnight windows can overlap other
  time zones' working hours. Timing and triggering issues are a frequent,
  hard-to-diagnose source of bugs.
- **Change and testing:** poor separation of concerns makes change and testing
  hard; code accumulates workarounds for bugs, format changes and new
  features. Most legacy aggregators end up "frozen", and the freeze spreads to
  source data and source systems.
- **Bloated outputs:** extending an existing report is easier than creating a
  new one, so reports grow in size, complexity and criticality; replacement
  then first requires breaking down each use of the outputs to find separate
  user cohorts whose needs simpler, targeted outputs could meet.
- Commonly implemented in COBOL and assembler, showing both how hard it is to
  replace and how critical its outputs are.

### Displacement approaches (as listed on the page)

1. Create a new implementation via Divert the Flow, combined with other
   patterns such as Revert to Source.
2. The more common alternative: leave the aggregator in place and use
   techniques such as Legacy Mimic to keep feeding it during displacement. The
   page notes a new implementation is needed eventually anyway.

### Costs and risks, removal, worked example

- Costs and risks: see the anti-pattern challenges above.
- Removal: the legacy implementation is ultimately replaced (approach 1 early,
  approach 2 late); the page gives no removal procedure.
- Worked example: none beyond the manufacturer margin illustration and the
  3am scheduling example. **Cross-reference:** the Transitional Architecture
  example points to Critical Aggregator for middleware state feeding critical
  reports through the data warehouse
  (https://martinfowler.com/articles/patterns-legacy-displacement/transitional-architecture.html).

### Related patterns and how they combine (per the page)

- **Divert the Flow + Revert to Source:** new implementation first.
- **Legacy Mimic:** keep the legacy aggregator fed if it is left until last.
- **Pipeline / Pipes and Filters, ETL, Versioned Value:** implementation
  techniques for a healthy aggregator.

---

## Cross-pattern synthesis (all claims cited)

- **Seams then mimics.** Transitional Architecture describes creating seams
  with Event Interception (events) or Branch by Abstraction (APIs), then
  introducing Legacy Mimics into legacy flows
  (https://martinfowler.com/articles/patterns-legacy-displacement/transitional-architecture.html).
- **Direction of state replication.** New to old: Service Consuming Mimic. Old
  to new: Service Providing Mimic and Event Interception
  (https://martinfowler.com/articles/patterns-legacy-displacement/transitional-architecture.html).
- **Interceptor versus mimic versus editing the caller.** Editing the caller
  avoids extra Transitional Architecture but loads the caller with the new
  contract and operability concerns; with many callers on one replaced
  interface, Legacy Mimic can replace a separate interceptor
  (https://martinfowler.com/articles/patterns-legacy-displacement/event-interception.html).
- **Aggregator strategy.** First (Divert the Flow, fed by Event Interception
  and/or Revert to Source) or last (Legacy Mimic feeding the legacy
  aggregator); both need Transitional Architecture
  (https://martinfowler.com/articles/patterns-legacy-displacement/divert-the-flow.html,
  https://martinfowler.com/articles/patterns-legacy-displacement/critical-aggregator.html).
- **Validation.** Dark Launching with reconciliation (Event Interception case
  study), Parallel Running with reconciliation alerts (Divert the Flow),
  Parallel Running and Reconciliation to detect hidden legacy transformations
  (Revert to Source), at the three URLs above.

## Open points and uncertainties

- Diagrams are not captured (no captions or alternative text in the HTML).
- Legacy Mimic classifies the example's Event Interceptor as a Service
  Providing Mimic; reported verbatim in substance, the rationale is only "it is
  conforming to the legacy interface (consumption of legacy events)".
- Critical Aggregator figure caption uses "Pervasive Aggregator" while the
  text uses "Invasive Critical Aggregator".
- Event Interception's 2004 origin is stated on the page as a bliki entry by
  Martin Fowler; the original bliki URL was not checked in this stream.
- Several pages' "Significant Revisions" entries carry a date with no
  description.
