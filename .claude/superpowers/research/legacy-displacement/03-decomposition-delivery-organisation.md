# Patterns of Legacy Displacement: decomposition, delivery and organisation patterns

Research stream 03. Source-cited body of knowledge for a Claude Code skill
plugin. Every claim below is paraphrased from the URL cited in its section;
short verbatim phrases are in quotation marks. Nothing comes from memory.

Retrieval date: 2026-12-19 (raw HTML fetched with `curl`, all pages read in
full).

Base URL of the series:
`https://martinfowler.com/articles/patterns-legacy-displacement/` (abbreviated
below as `PLD/`). Authors: Ian Cartwright, Rob Horn, James Lewis.

## 0. Source status at a glance

| Pattern | URL | Status | Date |
| --- | --- | --- | --- |
| Extract Product Lines | `PLD/extract-product-lines.html` | Full published pattern | 21 July 2021 |
| Feature Parity | `PLD/feature-parity.html` | Full published pattern | 27 July 2021 |
| Extract Value Streams | `PLD/extract-value-streams.html` | Stub, page carries a "Draft, do not share or link" banner | none shown |
| Create Town Plan | `PLD/create-town-plan.html` | Stub, draft banner | none shown |
| Identify Business Capabilities | `PLD/identify-business-capabilities.html` | Stub, draft banner | none shown |
| Value Stream Map | `PLD/value-stream-map.html` | Stub, draft banner | none shown |
| Event Storming (found while checking) | `PLD/event-storming.html` | Stub, one sentence | none shown |
| Canary Release | `PLD/canary-release.html` | Stub, draft banner; points to bliki | none shown |
| Dark Launching | `PLD/dark-launching.html` | Stub, draft banner; points to bliki | none shown |
| Stop the World cutover | `PLD/stop-the-world.html` (NOT `stop-the-world-cutover.html`, which is 404) | Stub, draft banner | none shown |
| Build as you mean to continue | `PLD/build-as-you-mean-to-continue.html` | Stub, draft banner | none shown |
| Incremental Displacement | `PLD/incremental-displacement.html` | Stub, draft banner; body is a near duplicate of Build as you mean to continue | none shown |
| New Co | `PLD/new-co.html` | Stub, draft banner | none shown |
| Protected Pilot | `PLD/protected-pilot.html` | Stub, draft banner | none shown |
| Parallel Running / Parallel Run | `PLD/parallel-running.html`, `PLD/parallel-run.html` | **No page (HTTP 404)**; only mentioned inside other patterns | n/a |
| Reconciliation | `PLD/reconciliation.html` | **No page (HTTP 404)**; only mentioned inside other patterns | n/a |
| Use over Reuse | `https://martinfowler.com/bliki/UseOverReuse.html` | **No page (HTTP 404)**; phrase appears unlinked in Extract Product Lines | n/a |

Bliki entries read in full:

| Entry | URL | Author, date |
| --- | --- | --- |
| Canary Release | https://martinfowler.com/bliki/CanaryRelease.html | Danilo Sato, 25 June 2014 |
| Dark Launching | https://martinfowler.com/bliki/DarkLaunching.html | Martin Fowler, 29 April 2020 |
| Branch By Abstraction | https://martinfowler.com/bliki/BranchByAbstraction.html | Martin Fowler, 7 January 2014 |
| Parallel Change | https://martinfowler.com/bliki/ParallelChange.html | Danilo Sato, 13 May 2014 |

Notes on status (source: https://martinfowler.com/articles/patterns-legacy-displacement/):

- The overview page lists, under "Patterns", only eight fully published
  patterns: Critical Aggregator, Divert the Flow, Event Interception, Extract
  Product Lines, Feature Parity, Legacy Mimic, Revert to Source, Transitional
  Architecture. Its "Significant Revisions" list dates: 20 July 2021 (series
  published), 21 July 2021 (Extract Product Lines), 27 July 2021 (Feature
  Parity), later entries for the other patterns, last 05 March 2024 (Event
  Interception).
- In the overview's four pattern tables, some entries are flagged with a "†"
  footnote meaning "currently only a stub". **UNCERTAIN:** the dagger glyph is
  rendered per table, but in the raw HTML I could not reliably tell which
  individual rows carry it; I determined stub status by opening each page
  instead, and every page in this stream except Extract Product Lines and
  Feature Parity states "This page is a stub" in its own body.
- Every stub page in this stream carries a banner asking readers not to
  share or link the URL until the notice is removed, and says patterns may be
  "renamed, split, or merged". Treat stub content as provisional authorial
  intent, not settled guidance. A skill citing them should say so.

## 1. The overview's structure (context for this stream)

Source: https://martinfowler.com/articles/patterns-legacy-displacement/ (05 March 2024)

The hub article organises all patterns under four activities, done "somewhat
in sequence but mostly iteratively":

1. Understand the outcomes you want to achieve (outcomes listed: reducing the
   cost of change, improving the business process, retiring an old system,
   imminent disruption, newer technology, the last explicitly not a valid
   reason on its own).
2. Decide how to break the problem into smaller parts. Pattern tables:
   "Patterns for Understanding the Problem" (Create Town Plan, Event
   Storming, Identify Business Capabilities, Value Stream Map) and "Patterns
   for Breaking Up the Problem" (Extract Product Lines, Extract Value
   Streams, Feature Parity).
3. Successfully deliver the parts. "Patterns for Delivery": Canary Release,
   Critical Aggregator, Dark Launching, Divert the Flow, Event Interception,
   Legacy Mimic, Revert to Source, Stop the World cutover, Transitional
   Architecture. The prose names "parallel run, fork on ingress and diversion
   of flow" as successful strategies, but parallel run has no table entry.
4. Change the organization to allow this to happen on an ongoing basis.
   "Patterns for ongoing organisational change": Build as you mean to
   continue, Incremental Displacement, New Co, Protected Pilot.

Key framing claims of the hub relevant to this stream:

- The "legacy replacement treadmill": repeated 3 to 5 year programmes, each
  overtaken by changing business needs; either big bang work is abandoned or
  newer technology is layered on top, and nothing gets decommissioned.
  Feature Parity is named as the third key factor in those failures, because
  merely defining the "as is" was a huge effort and led to a big bang
  cut-over plan.
- The authors estimate technology is "at most only 50%" of the legacy
  problem; ways of working, organisation structure and leadership matter as
  much.
- Breaking up the problem means finding seams (linked to
  https://martinfowler.com/bliki/LegacySeam.html) in both the business and
  technical architecture, mapping solution elements to business
  capabilities, and extracting needs that can be delivered independently
  with minimal dependencies. Looking at technology or business process in
  isolation is why organisations wrongly rule this out; the alternatives
  "all too often result in Feature Parity and Big Bang releases".
- Discovery tools listed: Event Storming, Wardley Mapping, Business
  Capability Mapping, Domain Mapping; plus Customer Journey Mapping, Service
  Blueprints and Value Stream Mapping to surface workarounds and shadow IT
  (Access databases, spreadsheets). Discovery should not stop at the legacy
  system's boundary ("here be dragons").
- "Netflix Envy" sidebar: emulating large technology companies leads to
  needlessly complex, costly technology. Avoid choices that cannot be "done
  over" within 2 to 3 years.
- Organisation: Conway's Law and the Inverse Conway Maneuver; "corporate
  antibodies" reject new ways of working (telecoms example where teams spent
  more time on change control forms than on software). If you change only
  the legacy and nothing else, expect to replace it again within a few years.
  The authors say they highlight organisational patterns that let
  modernisation start sooner rather than later. **UNCERTAIN:** the prose says
  "these two" while the table lists four patterns; the text does not say
  which two.
- Goldratt sidebar: paradigm change needs real pressure to improve results,
  everything else within the old paradigm already tried, and help with the
  first step.

## 2. Extract Product Lines (full pattern)

Source: https://martinfowler.com/articles/patterns-legacy-displacement/extract-product-lines.html (21 July 2021)

### Intent

Identify the product lines a system serves and separate them, so each
becomes its own system (summary line: "Identify and separate systems by
product line").

### Problem it addresses

- Many systems serve several logical products from one physical system,
  usually out of a wish for reuse ("consumer loans look quite similar to
  business loans"). Products that look alike on the surface differ a lot in
  the detail.
- Such systems drift into over-genericity, handling every combination of
  every product. The authors argue the testing effort grows combinatorially
  (they state n products with n changes each gives n factorial combinations),
  which explains why these systems tend to have little automated coverage and
  rely on huge, often manual, regression suites.
- Sidebar "The one with conditionals": in retail banking, static analysis
  found a Java class with 61 nested `if` statements (loans); attributed
  observation from Daniel Terhorst-North that there is no correct number of
  nested ifs, since one more is always easy to justify.
- The argument is economic: one system per product can be cheaper overall
  than one shared system, because products can change simultaneously and the
  combinatorial risk of defects landing in unwanted places is avoided.
- It is a trade-off: not separate applications for red versus black
  trousers, but plausibly for off-the-peg versus made-to-measure, or Home
  versus Pet insurance.
- Product lines often have very different value streams (cross-reference to
  Extract Value Streams).
- Sidebar "The trouble with Tiers": thinking systems architecture first and
  product architecture second produced n-layer systems and ageing COTS
  products with long lead times, since every change spans the layers;
  multi-product n-layer systems cannot be scaled per product line, and
  products rarely share non-functional characteristics. Layering itself is
  still good for organising a codebase (links to
  https://martinfowler.com/bliki/PresentationDomainDataLayering.html).

### How it works (the five steps, in the authors' order)

1. **Identify the product or product lines.** This becomes the thin slice to
   build or migrate. Identify all capabilities the existing system provides
   and map them to the new product, looking through several lenses: data,
   process, users and so on.
2. **Identify shared capabilities.** Check whether product lines share
   business capabilities (the text names an approach "Understanding Your
   Business Capabilities", unlinked; see section 6). The advice is to value
   "Use over Reuse": if in doubt, keep the number of shared capabilities as
   small as possible. **UNCERTAIN:** "Use over Reuse" is written as a
   reference but has no link and no bliki page exists at
   `bliki/UseOverReuse.html` (404); its fuller definition is not available
   from this series.
3. **Choose who goes first.** Think in terms of business risk of migration.
   The authors' preferred heuristic: take *the second riskiest product line*.
   Rationale: the first slice must be substantial enough to hold the
   business's attention and secure funding priority, but not so risky that a
   problem would threaten the business. They acknowledge this feels
   counter-intuitive versus starting with the least risky.
4. **Identify the target software architecture** for that thin slice only.
   The authors very rarely advise big bang replacement, which here would mean
   building software for all products at once.
5. **Identify the technical migration strategy.** Choose from the technology
   migration patterns given current constraints: for a simple web
   application possibly "ForkByUrl"; where "ForkingOnIngress" fits, perhaps
   a "MessageRouter"; and a Transitional Architecture may be needed.
   **UNCERTAIN:** ForkByUrl, ForkingOnIngress and MessageRouter are named
   without links and have no pages in the series; they look like planned or
   renamed patterns.

### When to use it

A system with easily identifiable product lines that would benefit from:

- being worked on independently: teams formed around individual products,
  avoiding change coordination problems such as merge hell and long
  regression cycles;
- different non-functional characteristics: separate service level
  objectives per product (for example different load for a given latency);
- different rates of change: protect stable products from changes to
  products under active development.

The page gives no explicit "when not to use" list. The only stated limit is
the granularity trade-off (do not split trivially different variants, the
trousers example).

### Risks and costs stated

- Moving a product line in its entirety meant the whole question set had to
  be built before any customer could switch (insurance example below); the
  team mitigated with an opt-in beta.
- Identifying shared capabilities is a design decision with a stated bias
  toward fewer shared capabilities.
- A transitional architecture may be needed (cost not quantified here; see
  stream covering Transitional Architecture).

### Worked example: insurer quoting engine

Structured with the hub's four activities.

- **Situation:** a three-tier architecture served as quoting engine for all
  product lines (Vehicle, Life, Home, Pet). Vehicle is high volume, low
  margin; Home the opposite. The market is highly competitive, so speed of
  change matters.
- **Outcomes:** product owners were frustrated with a lead time to change
  that kept growing. A value stream map of the development process showed
  constraints: technical layers were decoupled but business domains were
  tightly coupled, so a Vehicle change often hit Home, Life and others,
  forcing careful analysis, extensive regression testing and fraught
  deployments. The shared architecture also capped how many people could
  work on the codebase safely. Vehicle's growing volume forced frequent data
  store scaling, causing downtime for all other products.
- **Break-up:** move from an n-tier organisation by technical capability to
  one by product line. Capabilities per product were identified (question
  sets, quoting, customer account, plus technical ones such as
  authentication and authorisation). Customer Account was a key shared
  capability (described as the "Coordination approach from the EA Magic
  Quadrant"; **UNCERTAIN:** not linked or defined in the series).
- **Choosing first:** by revenue the order was Vehicle, Home, Life, Pet; by
  customer numbers it was reversed. Home was chosen first, balancing
  business risk against enough revenue to make the choice matter (an
  application of the second-riskiest heuristic).
- **Delivery:** event-driven architecture over RabbitMQ. The Home
  application publishes a `RequestQuote` command when the customer submits
  the "Risk" form; the Quoting Engine (which talked to over 40 other
  insurers through varied protocols) publishes `QuoteReceived` events;
  Account Management and the Enterprise Data Warehouse subscribe; on
  purchase a `PolicyPurchased` event is published and consumed by
  interested capabilities. A simple adapter over the data warehouse
  translated new-world events into the star schema the old warehouse
  needed.
- **Cutover:** the new system was built beside the old one. Because the full
  question set had to exist first, there was a beta phase where some
  customers opted in and gave feedback. After a go/no-go decision, traffic
  was gradually redirected over several weeks: 1 percent, then 5, then 10
  and so on up to 100 percent, building confidence in functional and
  non-functional behaviour. (This is a canary-style ramp, though the page
  does not name Canary Release.) The team then moved to ongoing product
  development.
- **Organisation:** after Home, Vehicle was migrated the same way, and the
  pattern repeated until the old system was turned off. The technical
  organisation moved gradually from project-based to product-centric
  delivery; product ownership is a skill built over time, so the
  transition had teething problems. IT operations followed, moving to
  platform product engineering for on-demand infrastructure, then data and
  analytics.

### Related patterns (as linked or named on the page and elsewhere)

- Extract Value Streams (linked from this page).
- Transitional Architecture, which names Extract Product Lines and Extract
  Value Streams as ways to displace by subset of functionality or data, and
  says Event Interception enables gradual migration of customers using
  them: https://martinfowler.com/articles/patterns-legacy-displacement/transitional-architecture.html
- In the Transitional Architecture example, products were progressively
  routed to new components "(see Extract Product Lines)" until 100 percent
  of traffic avoided the legacy middleware (same URL).
- The hub's middleware example calls the same idea "Segment by Product"
  pattern, using the Event Router to route by product type and product ID,
  progressively increasing the share of products handled by the new
  solution: https://martinfowler.com/articles/patterns-legacy-displacement/
  **UNCERTAIN:** "Segment by Product" has no page; it appears to be an
  earlier or alternate name for Extract Product Lines, but the series never
  says so.
- Feature Parity lists Extract Product Lines as an alternative (section 3).

## 3. Feature Parity (full pattern, framed as a usually-avoid pattern)

Source: https://martinfowler.com/articles/patterns-legacy-displacement/feature-parity.html (27 July 2021)

### Intent

Replicate an existing legacy system's functionality on a new technology
stack. Simple to state: build the new system with exactly the same features
and behaviour, and answer every "what should it do?" with "do what the
existing system does".

### Why organisations reach for it

- Executives with ageing, end-of-life applications, often hosted by third
  parties under inflexible contracts, critical yet a major source of business
  and operational risk.
- A full rethink is disruptive and entangled with BAU commitments, other
  change programmes and departmental budgets, so "simply" replacing the
  technology while leaving the rest "as is" looks like the minimal-impact
  route. People who tried it call it the "feature parity trap".

### Why it usually fails (the authors' argument)

- Effort is greatly underestimated; even defining the "as is" scope can be
  huge for a core system.
- Legacy systems bloat: features get added and never removed. The authors
  cite a 2014 Standish Group report that 50 percent of features are unused.
- Workarounds for old bugs and limitations have become "must have"
  requirements; how people work is shaped by the legacy's limits. Rebuilding
  that is waste and a missed opportunity to build what is needed today.
- Systems specified 10 or 20 years ago under old technology constraints
  rarely deserve replication as is.

### How it works, if genuinely required

To claim parity you must fully understand what the current system does and
be able to verify the new one does the same. Three parts:

#### A. Scope: specify what the old system does

1. **System surveys**
   - User actions: user roles, visible features (menu items), actions; per
     action the screens, data items, visible validation, observable result.
   - Batch processes: which jobs, triggers, processing, observable results.
   - Interfaces and integrations: interfaces provided to customers and
     their contracts (API, cross-functional requirements, behavioural
     expectations and side effects); interfaces consumed and their
     contracts; watch for integration through the database.
   - Core algorithms: known business rules and calculations triggered by
     user actions or batches.
   - Reports and data: which reports, format, source data, schedule; how
     data is mutated in the database (triggers and the procedures they fire,
     "how deep does that rabbit hole go?"); which other systems read or
     change the data and with what observable effect.
2. **Archaeology:** often needed to learn hidden causal chains (changing a
   field on one screen surfaces a value on some report after some batch
   job). Costly in time and in the attention of the most experienced legacy
   people.
3. **Instrumentation:** analyse access and system logs to learn what is
   actually used; if none exist, instrumenting the legacy may pay back by
   letting data rule out unnecessary work.
4. **Feature value:** asking users which features are low value or unused
   helps manage scope, but reintroduces the organisational impact the
   pattern was meant to avoid.

#### B. Verification: prove the new system does what the old one did

The page frames this against the Test Pyramid
(https://martinfowler.com/articles/practical-test-pyramid.html) and warns
of traps pushing toward another shape.

- **User journeys and UX:** acceptance tests to check behaviour from the
  user's perspective, but do not make them the main validation mechanism
  (top of the pyramid), and beware decomposing into screens and flows
  producing too many of them. UI behaviour including client-side validation
  is simple to test (unit-like frameworks for SPAs; something like Cypress
  for server-rendered apps). Layout and look-and-feel testing is harder
  (tool example: Galen with Selenium). Usability and layout likely rely on
  exploratory testing.
- **Core algorithms and business logic:** build a unit test suite around
  these parts of the *existing* system; it becomes an executable
  specification known to pass on the legacy. Port those tests to the new
  stack and use "a modified TDD approach" to build the new implementation.
  Risk: porting the tests wrongly; mutation testing can add reassurance, as
  similar mutations should cause similar failures in old and new.
- **Interfaces, as service provider:** write a test suite against the
  existing system, an "executable contract", then run the same suite
  against the replacement to check contract adherence. Watch that its scope
  does not balloon (as with UI tests).
- **Interfaces, as service consumer:** use test mocks to verify the system
  interacts with provided services as expected; migrate the mocks to the
  new stack; use stubs of external systems to supply known data sets.
- **Both directions, proxy recording:** insert a proxy in the communication
  path to record interactions with the old system. Use the recordings to
  replay customer messages and check the new system's responses, and to
  build stubs that replay known good responses.
- **Databases and reports:** treated as another interface; hard, top of the
  pyramid again, and needs lots of test data that is hard to create and
  manage.

#### C. Implementation and tracking progress

With survey and tests in place, implementation can proceed "with relative
confidence". Three ways to track progress, with the authors' assessment:

- **By menu item or user action** (or other surveyed parts): dangerous,
  because tracked items may be sliced by architectural layer, which delays
  value and hides real progress. It assumes each item delivers value alone,
  which is often false: teams report e.g. 80 percent of process steps done
  yet cannot complete a single business process, so nothing is testable or
  releasable.
- **Vertical slices:** better transparency, but surveys will not produce
  them, so mapping is extra work with a risk that requirements fall through
  the gaps.
- **End-to-end processes:** track by complete migration of individual
  business processes; the test is whether a process can be completed wholly
  in the new system. Can be combined with tracking by user action only if
  step-level work is prioritised by its owning business process.

Authors' preference: the definition of done for any piece of work should
include, where possible, the complete end-to-end scope across all layers.

### When to use it (and when it is acceptable)

- General verdict: "a pattern that we don't recommend". Thoughtworks placed
  it on Hold in its Technology Radar. Better: step back, understand what
  users need now, and prioritise against business outcomes and metrics.
- Acceptable cases the authors have seen:
  1. **Highly optimised power-user interfaces**, for example traders using
     keyboard shortcuts at high speed; proficiency takes long to build and
     any loss of effectiveness is intolerable.
  2. **Behaviour defined by well-known specifications**, for example
     engineering or scientific modelling such as a finite element analysis
     solver, where a given input must give a given output and the physics
     does not change during modernisation.
- Even then, the need is usually localised to part of the system; the
  authors question letting such local needs set the scope approach for the
  whole modernisation. These cases remain "exceptional".
- Typical outcome otherwise: understanding existing features mushrooms in
  cost, corners get cut, unused features rightly go but vital ones too, and
  at best the business pays a lot for no improvement.

### Alternatives listed on the page

- Extract Product Lines or Extract Value Streams: identify thin slices,
  shorten feedback, and let parts of legacy be disabled and turned off
  sooner.
- Make business value explicit in architectural decisions (link to
  https://martinfowler.com/articles/value-architectural-attribute.html via
  `/bliki/value-architectural-attribute.html`).
- Holistic approaches treating technology and business process as one
  problem; they reveal that current processes are consequences of legacy
  workarounds, so swapping technology alone leaves "at least half the
  problem unsolved".
- User research: in one case a few days shadowing staff showed processes
  were badly broken, making parity unsuitable.

### Examples on the page

1. **Logistics package acceptance (failure).** IT-led replacement with low
   business engagement, justified as "just feature parity". A finance review
   showed only a small share of customers, hence of package types, were
   profitable; many lost money due to special handling, and the business
   planned to stop handling them. Much of the parity effort had gone into
   exactly those packages. Result: money spent on requirements the business
   no longer had, and IT's reputation further damaged.
2. **E-commerce mainframe re-platform (failure, abandoned by the authors).**
   Rapid growth without IT investment; sales sometimes throttled to protect
   core systems. Business leaders, burned by disruptive failures, wanted
   minimal disruption; nobody could tell which products made money, so
   prioritising product lines for an incremental approach seemed
   impossible, and parity was chosen as "lowest risk". Documenting the "as
   is" kept uncovering more scope covering nearly the whole business; staff
   did not want the same system (it made their jobs harder and caused
   errors); key processes ran off-system on spreadsheets that extracted and
   re-uploaded mainframe data. The authors withdrew; years later the "as
   is" requirements work was still running. Lesson stated: lacking business
   metrics and prioritisation can force organisations into parity; an
   initial effort to gather product-line metrics could have suggested how to
   split the problem. Right technical decisions need business context.
3. **Financial calculation service (success).** Fixed calculation
   specification, similar interface; only the technology changed (J2EE
   session EJB to a SOAP web service on the then-latest Java). The team
   built a rich test suite around the existing implementation with clean
   separation of set-up, execution and assertion; then swapped the
   execution adapter with minimal risk and built a new implementation
   meeting the same executable specification (figure titled
   "tests_for_feature_parity").

### Corroborating source: Thoughtworks Technology Radar

Source: https://www.thoughtworks.com/radar/techniques/legacy-migration-feature-parity

- Entry "Legacy migration feature parity", ring **Hold** in Nov 2019
  (published 20 November 2019) and again in May 2020. It calls the desire to
  keep parity an antipattern and a missed opportunity, repeats the Standish
  50 percent figure, and advises user research and modern product
  development practices instead.

### Related patterns elsewhere in the series

- Divert the Flow: Critical Aggregator is a classic case where parity leads
  to rebuilding bloated reports; smaller reports and dashboards may serve
  better. Even without parity, key outputs must still agree with legacy:
  https://martinfowler.com/articles/patterns-legacy-displacement/divert-the-flow.html
- Revert to Source: when parity is in play, focus tends to stay only on
  existing business processes, so downstream integration tracing gets
  neglected:
  https://martinfowler.com/articles/patterns-legacy-displacement/revert-to-source.html

## 4. Extract Value Streams (stub)

Source: https://martinfowler.com/articles/patterns-legacy-displacement/extract-value-streams.html (stub, draft banner)

- Intent: identify and separate key value streams.
- Content: legacy systems span many processes and business capabilities;
  techniques such as value stream mapping reveal the value-generating
  activities the system supports; once identified, value streams can be
  extracted and implemented incrementally in a new system.
- No steps, heuristics, risks or example on the page.
- Mentions elsewhere:
  - Extract Product Lines notes product lines often have very different
    value streams (section 2 URL).
  - Feature Parity lists it as an alternative that yields thin slices
    (section 3 URL).
  - Legacy Mimic sketches using Extract Value Streams for the Logistics
    capability of a monolith supporting Sales, Logistics and Business
    Performance, with Event Interception acting as a service-providing mimic:
    https://martinfowler.com/articles/patterns-legacy-displacement/legacy-mimic.html
  - Transitional Architecture names it alongside Extract Product Lines
    (section 2 URL list).
- **Material gap:** no real mechanism documented. Anything beyond the
  above would be invention.

## 5. Create Town Plan (stub)

Source: https://martinfowler.com/articles/patterns-legacy-displacement/create-town-plan.html (stub, draft banner)

- Summary line: identify stable parts of the organisation to structure teams
  and software around (identical to Identify Business Capabilities' summary;
  **UNCERTAIN:** likely a copy-paste in the draft).
- Problem: after years on a system, it is hard to see its big chunks of
  business functionality.
- Approach: think of the capabilities the software helps provide. Working
  definition given: a business capability is the people, processes and
  tools describing a stable boundary within a business. Example: a core
  banking platform containing payment processing, general ledger and
  settlements, customer accounts; these capabilities become seams to target
  for incremental displacement.
- Trap: next diving into exhaustive detail on each capability, i.e.
  analysis paralysis, which the authors say gave SOA a bad name ("go off for
  two years and design all the services").
- Instead: the town planning metaphor sets the level of detail to reach
  before starting. Credited to Erik Doernenburg; James Lewis heard it in the
  late 2000s and it became a key plank of the microservices idea.
- The page stops there: **the actual town-planning level of detail is not
  described.** No steps, risks or example.

## 6. Identify Business Capabilities (stub)

Source: https://martinfowler.com/articles/patterns-legacy-displacement/identify-business-capabilities.html (stub, draft banner)

- Summary line: same as Create Town Plan.
- Content: break a large problem into smaller ones; horizontal layers
  (presentation, processing, data) are not the right parts; the microservices
  article advice to organise around business capabilities still holds; the
  section promises to explain why later discussion centres on business
  capabilities and how they bring people into the conversation.
- Nothing further. No definition beyond Create Town Plan's, no mechanism.
- Extract Product Lines refers to "UnderstandingYourBusinessCapabilities"
  (unlinked) for ways to identify shared capabilities; this stub is the
  closest existing page. **UNCERTAIN** whether they are the same intended
  section.

## 7. Value Stream Map (stub)

Source: https://martinfowler.com/articles/patterns-legacy-displacement/value-stream-map.html (stub, draft banner)

- Summary line: an artefact describing how users accomplish their work.
- Content: useful to understand how users interact with the legacy; value
  stream maps typically show the flow of work from raw materials to finished
  product.
- Usage evidence elsewhere: in the Extract Product Lines insurance example a
  value stream map of the development process exposed the constraints
  behind growing lead times (section 2 URL). The hub's Event Storming sidebar
  says the authors have used Event Storming for value stream mapping and to
  visualise the path to production (hub URL).
- Event Storming page itself is a one-sentence stub: a lightweight workshop
  format to understand business processes at levels from boardroom strategy
  down to bounded contexts and subdomains:
  https://martinfowler.com/articles/patterns-legacy-displacement/event-storming.html

## 8. Canary Release

### Series page (stub)

Source: https://martinfowler.com/articles/patterns-legacy-displacement/canary-release.html (stub, draft banner)

- Intent: roll out a change to a subset of users.
- Legacy-specific value: gradual cutover and traffic ramp-up; combined with
  the right thin slice, a low-risk route to first go-live and to ongoing
  migration.
- Considerations: user experience visibly differs for users sent to the new
  solution, especially when some interactions bounce them back to legacy;
  integration points and reporting need care so the business still sees
  consistent overall metrics while traffic flows change.
- Works well combined with Revert to Source and Divert the Flow.
- Defers to the bliki entry for details.

### Bliki entry

Source: https://martinfowler.com/bliki/CanaryRelease.html (Danilo Sato, 25 June 2014)

- Definition: reduce the risk of a new version in production by slowly
  rolling it out to a small subset of users before the whole
  infrastructure.
- Mechanism: like Blue Green Deployment, deploy the new version to part of
  the infrastructure with no users routed; then route a few selected users;
  increase servers and users as confidence grows. Rollout via Phoenix Servers
  or new infrastructure with Immutable Servers.
- User selection strategies: random sample; internal users and employees
  first; profile or demographic based. In large distributed settings,
  partition instead of routing: by region, by brand. Facebook uses multiple
  canaries, the first internal-only with all feature flags on.
- It is an application of Parallel Change, where the migrate phase lasts
  until all users are on the new version; then decommission old
  infrastructure. Rollback: reroute users back to the old version.
- Benefit: capacity testing in production with safe rollback, by ramping
  load and monitoring metrics, as an alternative to a separate capacity
  environment.
- Also called phased rollout or incremental rollout. Name from coal-mine
  canaries (early warning).
- Do not conflate with A/B testing: canary detects regressions (minutes to
  hours), A/B tests hypotheses (days for significance); mixing them can
  corrupt results. Automatic rollback on statistically significant business
  metric regression is called a "cluster immune system" (IMVU).
- Drawbacks: managing multiple concurrent versions (keep the number low);
  hard for software installed on user devices (use Parallel Change on the
  backend and monitor client versions); database changes need Parallel
  Change so the schema supports both versions.
- Further reading: Humble and Farley, Continuous Delivery.

### Use in the series

- The insurer example's 1, 5, 10 ... 100 percent redirection over several
  weeks (section 2) and the middleware example's progressive product-type
  routing (hub) are canary-style ramps, though neither page uses the name.

## 9. Dark Launching

### Series page (stub)

Source: https://martinfowler.com/articles/patterns-legacy-displacement/dark-launching.html (stub, draft banner)

- Intent: call a new back-end feature without using its results, to assess
  its performance impact.
- Legacy value: send some traffic to the new solution to see how it behaves,
  especially under load.
- Limits: usually requires changes to existing systems, possibly hard
  depending on how they work. Because it hides changes from users, it may
  mean reusing or reimplementing the legacy user experience, which may be
  inappropriate when the goal is to replace legacy business process or UX.
- Defers to the bliki entry.

### Bliki entry

Source: https://martinfowler.com/bliki/DarkLaunching.html (Martin Fowler, 29 April 2020)

- Definition: call new or changed back-end behaviour from existing user
  interactions without users noticing, to assess load and performance
  before announcing the capability.
- Example: cross-sell recommendations at checkout. Build the feature behind
  a Keystone Interface (no UI yet); modify the checkout flow to call the
  engine as in production but discard results; use a Feature Flag to switch
  it off quickly if performance suffers; tune; finally add the keystone to
  reveal it.
- Can also enable parallel running of a reimplemented feature: call old and
  new, compare results, return only one answer.
- Best for processes that enhance existing interactions, not for things
  users choose to do; for those use Canary Release.
- The term has suffered semantic diffusion; some use "dark launch" to mean
  canary release or other partial release strategies.

### Use in the series

- Event Interception example, stage 1: services for one domain were dark
  launched (no consumers) to validate that data migration and
  synchronisation reached 100 percent parity with the legacy store;
  reconciliation check issues were fixed without business impact; historic
  data migrated in a single shot, ongoing sync via Change Data Capture:
  https://martinfowler.com/articles/patterns-legacy-displacement/event-interception.html

## 10. Stop the World cutover (stub, anti-pattern framing)

Source: https://martinfowler.com/articles/patterns-legacy-displacement/stop-the-world.html (stub, draft banner). Note: the requested URL `stop-the-world-cutover.html` returns 404.

- Intent: suspend normal business activity while cutting over to the new
  system.
- Mechanism as described: a long outage (perhaps a weekend) covering data
  migration, reconfiguring other systems to new integration points,
  updating DNS to new websites, and so on.
- Risks: large failures observed, often when the cutover was never
  rehearsed; rollback on problem or overrun must be planned; very large peak
  loads when activity resumes; cutover duration matters when revenue stops.
- Authors' stance: they prefer incremental approaches that migrate business
  in smaller, lower-risk increments.
- No "when to use" guidance and no example on the page.

## 11. Parallel Running / Parallel Run and Reconciliation (no pages)

No dedicated series pages: `PLD/parallel-running.html`,
`PLD/parallel-run.html` and `PLD/reconciliation.html` all return 404, and
the hub has no table entry. Material available only from mentions:

- Hub: "parallel run" is named as one of several successful delivery
  strategies alongside fork on ingress and diversion of flow. In the
  middleware example, a new v2 API plus callbacks on the legacy store front
  "enabled the legacy implementation and the new implementation to be run in
  parallel":
  https://martinfowler.com/articles/patterns-legacy-displacement/
- Divert the Flow: parallel running may be needed so key numbers match
  during initial implementation; link to the Radar entry; parallel run the
  delivered reports while building the rest, with beta users; staged
  migration by user cohort, then a parallel period, then cutover; after
  cutover, leave parallel running for a while and use reconciliation tools
  to alert when old and new diverge too far. It also warns that legacy
  reports often contain undiscovered bugs, so new outputs rarely match
  exactly, and mismatches are hard to diagnose without understanding the
  legacy implementation:
  https://martinfowler.com/articles/patterns-legacy-displacement/divert-the-flow.html
- Revert to Source: combine with Parallel Running and Reconciliation to
  confirm legacy is not silently transforming the data, especially when data
  reaches several end points by different paths but must produce the same
  results:
  https://martinfowler.com/articles/patterns-legacy-displacement/revert-to-source.html
- Event Interception: reconciliation checks during the dark-launch stage
  (section 9 URL).
- Dark Launching bliki: dark launching can enable parallel running by
  calling old and new, comparing results and returning one (section 9 URL).
- Branch By Abstraction bliki: feature flags can run the new supplier in
  test environments to compare behaviour with the flawed supplier; Steve
  Smith describes a variant verifying both implementations return the same
  results (section 13 URL).

External definition the series links to:

Source: https://www.thoughtworks.com/radar/techniques/parallel-run-with-reconciliation (ring Trial, October 2020; published 28 October 2020; "not on the current edition")

- Run the same production flow through old and new code, return the legacy
  response, and compare results to gain confidence in the new code.
- Recent implementations build on canary releases and feature toggles, add
  experimentation and data analysis on live results; also used to compare
  cross-functional results such as response time. Credits GitHub's
  Scientist tool (https://github.com/github/scientist).

**Gap:** no mechanism, steps, cost or failure-mode discussion from the
series authors themselves. A skill should present parallel running and
reconciliation as cross-cutting techniques mentioned by the series, citing
the Radar and the host patterns, not as a documented pattern.

## 12. Organisational patterns (all stubs)

### Build as you mean to continue

Source: https://martinfowler.com/articles/patterns-legacy-displacement/build-as-you-mean-to-continue.html (stub, draft banner)

- Intent: build the replacement the way you need to keep working once it is
  live.
- Argument: business cases almost always promise cheaper, faster, more
  frequent releases; it is unrealistic to aim for one big bang release then
  switch to frequent updates afterwards. If the first production release
  took a year, expect the next to take at least several months. Result:
  frustrated stakeholders and missed return on investment.
- Prescription: if you need better release frequency, cheaper releases or
  faster change, build and deploy that way from the very start.
- Few businesses can afford a change freeze or slower change while a key
  system is replaced; competitors and regulators do not wait. Organisations
  need an approach that absorbs business and technology change while in
  flight.
- Evidence of practice: the hub's middleware example released the Event
  Router to production early and enhanced it via new continuous delivery
  pipelines; over time smaller, more frequent, higher-confidence deployments
  displaced larger, rarer releases, and toggled releases let the business
  adopt changes when ready (hub URL).

### Incremental Displacement

Source: https://martinfowler.com/articles/patterns-legacy-displacement/incremental-displacement.html (stub, draft banner)

- **Its summary line and body are essentially the same text as Build as you
  mean to continue** (minus one sentence about the failure scenario). The
  hub table gives both the same summary.
- **UNCERTAIN:** almost certainly a placeholder or copy; the page provides
  no distinct content about incremental displacement. Do not attribute any
  separate meaning to it from this source.

### New Co

Source: https://martinfowler.com/articles/patterns-legacy-displacement/new-co.html (stub, draft banner)

- Intent: form a brand new company to pursue a market disruption.
- Rationale: legacy systems are products of an organisation and its culture;
  for different outcomes, start a new company. Sometimes done literally;
  sometimes separate office space plus an agreement not to enforce existing
  structures and controls was enough.
- Precondition: the organisation must acknowledge that its biggest
  modernisation challenge is itself.
- No steps, risks or example.

### Protected Pilot

Source: https://martinfowler.com/articles/patterns-legacy-displacement/protected-pilot.html (stub, draft banner)

- Intent: create a pilot programme for new work, detached from normal
  corporate governance.
- Mechanism: like New Co, tackle a new business opportunity or segment to
  avoid early engagement with the wider organisation and its "corporate
  antibodies"; build a new solution rather than building on legacy, then
  migrate existing business onto it later.
- Benefits: builds trust and shows different ways of working can succeed.
- Requirement: an appropriate "thin slice" must be selected.
- Related: New Co (linked). The hub's "corporate antibodies" telecoms story
  shows the failure mode these patterns guard against (hub URL).

## 13. Supporting bliki techniques

### Branch By Abstraction

Source: https://martinfowler.com/bliki/BranchByAbstraction.html (Martin Fowler, 7 January 2014)

- A technique for large-scale change done gradually while still releasing
  regularly. Term introduced by Paul Hammant (credits Stacy Curl), in favour
  of trunk-based development.
- Steps: (1) create an abstraction layer capturing one section of client
  code's interaction with the current supplier and route that section
  through it; (2) move all client code onto the layer, improving the
  supplier's unit test coverage through it; (3) build a new supplier for one
  part of the clients behind the same abstraction and switch that part;
  (4) swap gradually until all clients use the new supplier; delete the old
  supplier and optionally the abstraction.
- Variations: sometimes you must swap for all clients at once; sometimes
  break the supplier into sub-components and repeat per sub-component.
- Common theme: one abstraction, several coexisting implementations; the
  system builds and runs at all times so continuous delivery continues.
- Feature flags can run the new supplier in test environments and compare
  with the flawed one; Steve Smith's variant verifies both return the same
  results.
- Series use: the hub's middleware example applied it at sub-system scale,
  with the queues and JDBC as the abstraction layer, so the new
  implementation could replace the "flawed supplier" without disrupting
  operations (hub URL).

### Parallel Change (expand and contract)

Source: https://martinfowler.com/bliki/ParallelChange.html (Danilo Sato, 13 May 2014)

- Implements backward-incompatible interface changes safely in three
  phases: **expand** (support old and new side by side), **migrate** (move
  all clients, incrementally; longest phase with external clients),
  **contract** (remove the old version).
- Worked example: a `Grid` class moving from `x, y` integers to a
  `Coordinate` value.
- Fits continuous delivery since code can ship in any phase; lowers risk by
  migrating and testing incrementally; useful even when you control all
  callers, instead of leaning on the compiler.
- Applications: refactoring (including delegating old method to new, then
  Inline Method), database refactoring and evolutionary database design,
  deployments (canary releases and blue green deployment are applications),
  microservices without orchestrated deployments, remote API evolution.
- Link to the series: the Canary Release bliki defines canary release as an
  application of Parallel Change (section 8 URL). The series pages in this
  stream do not link Parallel Change directly. **UNCERTAIN** whether the
  series authors intended it as a named pattern; no `PLD/parallel-change.html`
  exists (404).

## 14. Cross-pattern synthesis (only what the sources support)

- Sequence implied by the hub: understand outcomes, then use Town Plan,
  Business Capabilities, Value Stream Map, Event Storming to see the
  landscape, then cut thin slices with Extract Product Lines or Extract
  Value Streams (not Feature Parity), then deliver each slice with
  incremental cutover techniques (Canary Release, Dark Launching, parallel
  running with reconciliation) over seams created by Transitional
  Architecture, while organisational patterns (Build as you mean to
  continue, Protected Pilot, New Co) keep the new way of working alive.
  Sources: hub, section 2, section 3, section 8 URLs.
- Stop the World cutover and Feature Parity are both described as things the
  authors usually advise against; they co-occur in the hub's treadmill
  story, where parity led to a single big bang cutover plan (hub URL).
- Extract Product Lines' insurance example simultaneously demonstrates
  outcome-driven decomposition, the second-riskiest-first heuristic, a
  canary-style ramp, an adapter keeping the old data warehouse fed, and the
  shift to product-centric organisation (section 2 URL).

## 15. Gaps and uncertainties summary

- No real source material (stub of a few sentences or none at all): Extract
  Value Streams, Create Town Plan (stops before describing the town plan),
  Identify Business Capabilities, Value Stream Map, Event Storming, Stop the
  World cutover, Build as you mean to continue, Incremental Displacement
  (duplicate text), New Co, Protected Pilot.
- No page at all (404): Parallel Running / Parallel Run, Reconciliation,
  Use over Reuse (bliki), Parallel Change as a series page,
  `stop-the-world-cutover.html` (actual URL is `stop-the-world.html`).
- Named but undefined in the series: ForkByUrl, ForkingOnIngress,
  MessageRouter, UnderstandingYourBusinessCapabilities, Segment by Product,
  "EA Magic Quadrant" Coordination approach.
- Canary Release and Dark Launching have solid definitions, but from the
  bliki (2014, 2020), not from the series authors; the series stubs only add
  legacy-specific caveats.
- All stub pages ask not to be shared or linked while in draft; any skill
  output quoting them should label them as draft material.
