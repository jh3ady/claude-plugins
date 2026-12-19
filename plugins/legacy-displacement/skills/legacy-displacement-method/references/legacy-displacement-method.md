# Legacy Displacement Method: Reference

Deeper background for the `legacy-displacement-method` skill. The skill body
holds the working rules; this file holds the authors' reasoning, the outcome
types with their examples, the Extract Product Lines and Feature Parity
patterns in full, the criteria for when a displacement is done, the
organisational points, an end-to-end illustration, and the sources.

Everything here is paraphrased from the *Patterns of Legacy Displacement*
series (Cartwright, Horn, Lewis, martinfowler.com), from Martin Fowler's bliki
entries around it, and from the authors' own podcast and conference
appearances. Attribution is per page or per episode. Words in quotation marks
are the sources' own wording.

## Table of contents

1. [What displacement is](#1-what-displacement-is)
2. [The four activities](#2-the-four-activities)
3. [Start from outcomes](#3-start-from-outcomes)
4. [Break the problem up](#4-break-the-problem-up)
5. [Extract Product Lines](#5-extract-product-lines)
6. [Do not chase Feature Parity](#6-do-not-chase-feature-parity)
7. [Deliver the parts](#7-deliver-the-parts)
8. [Change the organisation](#8-change-the-organisation)
9. [End-to-end illustration: Integration Middleware Removal](#9-end-to-end-illustration-integration-middleware-removal)
10. [Draft patterns in the series](#10-draft-patterns-in-the-series)
11. [Sources](#11-sources)

---

## 1. What displacement is

### Legacy is friction, not age

The authors define legacy by the friction it imposes on the business: a slow
time to market, a rising cost of change, a high running cost. End-of-life
support is a technical trigger, but recently written software can be legacy
too (Cartwright, Horn, GOTO Unscripted, *Legacy Systems & Digital
Transformations*, 2022).

### Displacement, not replacement

The acknowledgements of the overview credit James Emmott with suggesting the
word (Cartwright, Horn, Lewis 2024); in their podcast the authors distinguish
it from replacement: "replacement" is commonly heard as feature parity on new
technology, while displacement pushes the old system aside
incrementally, may leave parts of it in place for a long time, and includes
changing the business processes around it (Thoughtworks Technology Podcast,
*Patterns of legacy displacement, Part one*, 2022).

### The legacy replacement treadmill

The overview opens on an organisation that ran a series of three-to-five-year
modernisation programmes, each defining a new technical approach. Each time,
changing business needs overtook the technical strategy mid-programme and
forced a restart. With a waterfall big-bang approach, most of the work was
abandoned; with more incremental approaches, the organisation only stacked a
layer of slightly newer technology on an already complex landscape. Either
way, no legacy was decommissioned and the cost and risk goals were not met
(Cartwright, Horn, Lewis, *Patterns of Legacy Displacement*, 2021, revised
2024).

The authors identify three factors behind those repeated failures:

1. **The organisation itself.** The poor outcomes came largely from
   leadership, structure, and ways of working. Expecting a different result by
   changing only the technology was, in hindsight, unrealistic.
2. **A programme separated from business as usual.** Business-as-usual work
   kept changing the old systems while the programme delivered against
   requirements fixed at its start. The gap between signed-off requirements
   and real needs widened the longer it ran, and change control was slow and,
   because of upfront supplier contracts, prohibitively expensive.
3. **The desire for Feature Parity** (see section 6).

Their headline observation: technology is "at most only 50%" of the legacy
problem; ways of working, organisation structure, and leadership matter just
as much (Cartwright, Horn, Lewis 2024).

The authors' podcast adds fixed-scope supplier contracts to the picture: they
turn change control into contract negotiation and leave teams unpractised at
releasing frequently (GOTO Unscripted 2022).

### Why big-bang rewrites fail

- In the treadmill, the big-bang approach meant abandoning most of the work
  when business needs overtook the strategy; the Feature Parity route led to a
  plan for a single large big-bang cut-over release (Cartwright, Horn, Lewis
  2024).
- Fowler reports that the simple-replacement plan, rebuilding exactly what the
  old system does in better technology, has gone "down in flames most of the
  time" in his experience: the replacement takes long, users cannot wait for
  new features, existing behaviour is hard to pin down, and much of it is
  unwanted (Fowler, *Strangler Fig*, 2024).
- In the original 2004 entry, rewrites are more complex than they seem and
  full of risk, with a looming cut-over date, and even old bugs often have to
  be reproduced. Reduced risk is the most important reason to grow a new
  system gradually around the old one rather than rewrite it (Fowler,
  *Original Strangler Fig Application*, 2004).
- Two cautionary tales from the authors: a UK grocer two years into a ten-year
  replacement aimed at matching competitors' current features ignored that
  competitors keep moving, and the programme was cancelled; a roughly six
  million line feature-parity rewrite degraded into a lift-and-shift under
  time pressure and failed commercially (Thoughtworks Technology Podcast,
  *Part one*, 2022).

### The way out

Organisations must keep delivering business needs while replacing outdated
technology. The series' approaches break the problem into smaller parts so
that new requirements can be delivered in parallel with improved technology
(Cartwright, Horn, Lewis 2024). Fowler describes the resulting approach as
starting with small additions, often new features, built on top of yet
separate from the legacy, then moving behaviour from the legacy into the new
code base over time. It does not make the work easy, but it makes investment
and returns gradual and visible (Fowler 2024).

---

## 2. The four activities

The overview organises every pattern under four activities, done "somewhat in
sequence but mostly iteratively" over the life of the organisation
(Cartwright, Horn, Lewis 2024). Fowler restates them and adds that their
ordering "does not imply a sequence" (Fowler 2024):

1. **Understand the outcomes you want to achieve** (section 3).
2. **Decide how to break the problem into smaller parts** (sections 4 to 6).
3. **Successfully deliver the parts** (section 7).
4. **Change the organisation to allow this to happen on an ongoing basis**
   (section 8).

The overview attaches pattern tables to the last three activities only:
"Patterns for Understanding the Problem" and "Patterns for Breaking Up the
Problem" under the second, "Patterns for Delivery" under the third, and
"Patterns for ongoing organisational change" under the fourth. No table sits
under the outcomes activity (Cartwright, Horn, Lewis 2024). Of the twenty
patterns in those tables, eight are full pages; the other twelve are drafts
(section 10).

---

## 3. Start from outcomes

### Agree and prioritise

The organisation must agree the outcomes it wants before starting. Different
parts of an organisation often hold quite different views, and most
initiatives involve several outcomes, so identify which are the priority
(Cartwright, Horn, Lewis 2024). Be clear on outcomes, establish alignment
early, then revisit them regularly to reinforce alignment and check whether
priorities should shift; Fowler warns against "muddled objectives" (Fowler
2024).

Alignment has a human side. The authors advise letting stakeholders vent and
acknowledging past decisions to rebuild trust, and using event storming or
business model canvases to align (Thoughtworks Technology Podcast, *Part
one*, 2022).

### The outcome types

All from Cartwright, Horn, Lewis 2024 unless stated.

**Reducing the cost of change.** The tipping point is when business changes
cost far more than their benefit, whether through the opportunity cost of
delay or the implementation cost. The early warning sign the authors give:
weeks of effort and tens or hundreds of thousands spent on a website change
for a small gain. At that point the state of the technology dictates the size
of change the business can make: a business-as-usual change versus a project.
Those larger projects then attract all the small changes that could not be
justified on their own, inflating scope, cost, and risk.

**Improving the business process.** Processes co-evolve with legacy systems
and get shaped by their constraints and by off-system workarounds. The
authors' examples:

- An airline check-in on green-screen terminals forced a strict order, where a
  mistake meant restarting, and handled connecting flights as a separate
  workflow, which produced wrong baggage tags when a connection was not
  mentioned.
- A stock-ordering process actually ran in a Microsoft Access database on a
  team manager's PC, synchronised a few times a week, so the rest of the
  organisation saw stale figures.

Changing such processes therefore requires changing the technology; otherwise
people keep working off-system (spreadsheets, export and re-import). A
requirement for import and export in a replacement system can have its root
cause in exactly such a workaround.

**Retiring an old system.** The common driver is unsupported hardware or
software, rising support costs, or end-of-life support contracts. View
retirement through the business lens: old technology alone is not a
sufficient reason; look at the business impact (run costs, risk from lost
support or knowledge). Many organisations ignore obsolescence until a crisis,
which pushes them toward seemingly low-disruption or quick-win approaches
that are "usually anti-patterns". The authors recommend surveying the legacy
technology and building a calendar of end-of-life support dates (they report
spare parts bought on eBay as a common story). They also warn that
retirement, though often a stated goal, frequently does not happen: the
legacy is still in use at the end.

**Imminent disruption.** An external trigger (a regulatory change, a start-up
competitor, a big move by an existing competitor) makes a must-do change
reveal that the time and money to respond have grown too large; leadership
sees it can no longer change at a "Proportionate Cost".

**Newer technology.** Explicitly not a valid reason on its own: new
technology for its own sake is rarely a key goal. Choose technology to meet
current and future business needs. The criteria of usefulness the authors
list: competitive advantage, matching competitor or market offerings, a
faster pace of change, a cheaper cost of change, a lower run cost. Because
the useful lifetime of technology is shrinking, avoid choices that cannot
easily be "done over" within two to three years; a huge platform with a five
to ten year payback is hard to justify.

### Netflix Envy

A sidebar of the overview warns against "Netflix Envy": technology leaders
copying a large technology company's ways of working or technology. It often
leads to inappropriate choices that bring scale but also a complexity and a
cost most businesses do not need (Cartwright, Horn, Lewis 2024).

---

## 4. Break the problem up

### Seams in the business and the technical architecture together

Find the right seams in the current business and technical architecture. Map
elements of the current solution to business capabilities: usually this means
discovering how one large technical solution serves several business needs,
then checking whether individual needs can be extracted for independent
delivery on a new solution, ideally with minimal dependencies between them
(Cartwright, Horn, Lewis 2024).

The authors answer the objection that finding seams is too difficult: it is
hard at first, but better than the alternatives, which "all too often result
in Feature Parity and Big Bang releases". Organisations rule this approach
out because they look at the technology or the business processes in
isolation. Changing one part of the technology or one process alone is likely
to fail; considering and implementing both together is how to "eat the
elephant" (Cartwright, Horn, Lewis 2024).

Fowler adds that legacy systems rarely consist of independently replaceable
components, so breaking them down means identifying seams to insert and
extracting individual business needs into new components; in a well-designed
system those seams would already exist, "But such systems are unicorns."
(Fowler 2024). A seam, taken from Michael Feathers, is a place where the
system's behaviour can be altered without editing the source at that place;
probably its most valuable use in displacement is redirecting flow to new modules
(Fowler, *Legacy Seam*, 2024). The seam mechanics belong to the sibling skill
`legacy-displacement-patterns`.

### Understand the current system first

- **Climb a tree.** Start from where you are and first "climb a tree" to get
  a view of the landscape: understand the current systems and architecture as
  well as possible in the shortest time, without getting bogged down in
  detail (Cartwright, Horn, Lewis 2024).
- **Collaborative mapping.** The overview names Event Storming, Wardley
  Mapping, Business Capability Mapping, and Domain Mapping. The point is to
  see how business concepts map onto the systems architecture and how that
  architecture supports value generation, a view often missing for legacy
  systems. The authors call Event Storming very versatile: they have used it
  for value stream mapping and visualising the path to production as well as
  for business processes and domains (Cartwright, Horn, Lewis 2024).
- **Cross the legacy boundary.** Do not stop discovery at the edge of the
  legacy systems ("here be dragons"). Without uncovering how the legacy
  supports or hinders business activities, thin slices to extract are hard to
  find (Cartwright, Horn, Lewis 2024).
- **Ask the users.** They expose the workarounds and the shadow-IT ecosystem
  (Access databases, versioned Excel spreadsheets) that actually run part of
  the business. Customer Journey Mapping, Service Blueprints, and Value Stream
  Mapping help surface it (Cartwright, Horn, Lewis 2024). In one engagement a
  weekly process run in a spreadsheet made the legacy data wrong most of the
  week, and only the users knew (GOTO Unscripted 2022). Users who live in
  Excel because the line-of-business application is slow are a requirement a
  like-for-like rewrite would miss; user research and service design expose
  it (Thoughtworks Technology Podcast, *Part one*, 2022).

### Compare several decompositions

- **Seam types.** The authors list product lines, user cohorts, content types
  (a newspaper migrated section by section), business process steps (found by
  event storming), and business capabilities (Thoughtworks Technology
  Podcast, *Part two*, 2022). The GOTO Unscripted episode adds value streams
  (GOTO Unscripted 2022).
- **Three or four candidates.** Compare three or four slicing strategies with
  the business and accept the trade-offs; there is rarely one clean slice
  (*Part two*, 2022).
- **Stable capability maps.** On some engagements a capability town plan
  stayed stable for two to three years and served as a guiding vision (*Part
  two*, 2022).
- **Batches can hide events.** On a core banking payments project, batch files
  were recognised as collections of individual transactions, so the mainframe
  could be treated as event-driven and a capability carved off (*Part two*,
  2022).
- **Not by technical layer.** Slicing by database, logic, and user interface
  stalled in practice (GOTO Unscripted 2022). The Extract Product Lines page
  makes the same point about tiered architectures (section 5).

The two full patterns of this activity are Extract Product Lines (section 5)
and Feature Parity (section 6, a pattern to avoid). The other patterns the
overview lists here are drafts (section 10).

---

## 5. Extract Product Lines

Source for the whole section: Cartwright, Horn, Lewis, *Extract Product Lines*
(2021). Intent line: "Identify and separate systems by product line".

### The problem

Many systems serve several logical products from one physical system,
usually out of a wish for reuse: consumer loans look much like business loans.
Products that look alike on the surface differ a lot in the detail. Such
systems drift into over-genericity, handling every combination of every
product.

**The combinatorial argument.** The authors argue that the testing effort
grows combinatorially: they state that n products with n changes each give n
factorial combinations. That explains why such systems tend to have little
automated coverage and rely on huge, often manual, regression suites. A
sidebar reports a retail banking static analysis that found a Java class with
61 nested `if` statements for loans, with an observation attributed to Daniel
Terhorst-North that there is no correct number of nested ifs, since one more
is always easy to justify.

**The economic case.** One system per product can be cheaper overall than one
shared system, because products can change simultaneously and the
combinatorial risk of a defect landing in an unwanted place disappears. It
remains a trade-off on granularity: not separate applications for red versus
black trousers, but plausibly for off-the-peg versus made-to-measure, or home
versus pet insurance. Product lines often have very different value streams
too.

**The trouble with tiers.** A sidebar argues that putting systems
architecture first and product architecture second produced n-layer systems
and ageing commercial off-the-shelf products with long lead times, since
every change spans the layers. A multi-product n-layer system cannot be
scaled per product line, and products rarely share non-functional
characteristics. Layering itself remains good for organising a code base.

### The five steps

1. **Identify the product or product lines.** Each becomes the thin slice to
   build or migrate. Identify every capability the existing system provides
   and map it to the new product, through several lenses: data, process,
   users, and so on.
2. **Identify shared capabilities.** Check whether product lines share
   business capabilities. The authors value "Use over Reuse": if in doubt,
   keep the number of shared capabilities as small as possible.
3. **Choose who goes first**, by the business risk of migration. The authors'
   preferred heuristic is the **second riskiest** product line: the first
   slice must be substantial enough to hold the business's attention and
   secure funding priority, but not so risky that a problem would threaten the
   business. They acknowledge this feels counter-intuitive next to starting
   with the least risky one. (InfoQ's 2021 summary of the series reports the
   same advice.)
4. **Identify the target software architecture** for that thin slice only. The
   authors very rarely advise big-bang replacement, which here would mean
   building software for all products at once.
5. **Identify the technical migration strategy** from the technology migration
   patterns, given the current constraints; a Transitional Architecture may be
   needed. This is where the sibling skill `legacy-displacement-patterns` takes
   over.

### When to use it

A system with easily identifiable product lines that would benefit from:

- **Independent work**: teams formed around individual products, avoiding
  change coordination problems such as merge hell and long regression cycles.
- **Different non-functional characteristics**: separate service level
  objectives per product, for example a different load for a given latency.
- **Different rates of change**: protecting stable products from changes to
  products under active development.

The page gives no explicit list of when not to use it. Its only stated limit
is the granularity trade-off (do not split trivially different variants).

### Risks and costs

- Moving a product line in its entirety can mean building a large part of it
  before any customer can switch; in the example below the whole question set
  had to exist first, mitigated with an opt-in beta.
- Identifying shared capabilities is a design decision, with a stated bias
  toward fewer shared capabilities.
- A Transitional Architecture may be needed; the page does not quantify its
  cost.

### Worked example: the insurer quoting engine

The page structures the example with the four activities.

- **Situation.** A three-tier architecture served as the quoting engine for
  every product line: vehicle, life, home, pet. Vehicle is high volume and low
  margin, home the opposite. The market is highly competitive, so the speed of
  change matters.
- **Outcomes.** Product owners were frustrated by a lead time to change that
  kept growing. A value stream map of the development process showed the
  constraints: technical layers were decoupled but business domains were
  tightly coupled, so a vehicle change often hit home, life, and the others,
  forcing careful analysis, extensive regression testing, and fraught
  deployments. The shared architecture also capped how many people could work
  on the code base safely, and the growing vehicle volume forced frequent data
  store scaling that caused downtime for every other product.
- **Break-up.** Move from an organisation by technical capability (n tiers) to
  one by product line. The capabilities of each product were identified
  (question sets, quoting, customer account, plus technical ones such as
  authentication and authorisation); Customer Account was a key shared
  capability.
- **Choosing first.** By revenue the order was vehicle, home, life, pet; by
  customer numbers it was the reverse. Home went first, balancing business
  risk against enough revenue to make the choice matter: the second-riskiest
  heuristic applied.
- **Delivery.** An event-driven architecture over RabbitMQ. The home
  application publishes a `RequestQuote` command when the customer submits
  the risk form; the quoting engine, which talked to over 40 other insurers
  through varied protocols, publishes `QuoteReceived` events; account
  management and the enterprise data warehouse subscribe; on purchase a
  `PolicyPurchased` event is published and consumed by the interested
  capabilities. A simple adapter over the data warehouse translated new-world
  events into the star schema the old warehouse needed.
- **Cutover.** The new system was built beside the old one. Because the full
  question set had to exist first, a beta phase let some customers opt in and
  give feedback. After a go or no-go decision, traffic was redirected
  gradually over several weeks: 1 percent, then 5, then 10, and so on up to
  100 percent, building confidence in functional and non-functional
  behaviour.
- **Organisation.** After home, vehicle was migrated the same way, and the
  pattern repeated until the old system was turned off. The technical
  organisation moved gradually from project-based to product-centric
  delivery; product ownership is a skill built over time, so the transition
  had teething problems. IT operations followed, moving to platform product
  engineering for on-demand infrastructure, then data and analytics.

The authors tell a similar story in their podcast: an insurance comparison
site split a Visual Basic 6 and SQL Server monolith (home, motor, pet) into
product-aligned teams on an event-driven stack over about four years
(Thoughtworks Technology Podcast, *Part one*, 2022).

### Related patterns

- Transitional Architecture names Extract Product Lines and Extract Value
  Streams as ways to displace by a subset of functionality or data, and Event
  Interception as what enables the gradual migration of customers between
  them (Cartwright, Horn, Lewis, *Transitional Architecture*, 2022).
- The overview's middleware case study routes by product type and product
  identifier under the name "Segment by Product" (section 9); the series does
  not say whether that is another name for this pattern. The *Transitional
  Architecture* page's example routes products progressively to new
  components in the same way, with the pointer "(see Extract Product Lines)",
  until all traffic avoids the legacy middleware; that link alone does not
  establish that the two names denote the same pattern.
- Feature Parity lists Extract Product Lines as an alternative (section 6).

---

## 6. Do not chase Feature Parity

Source for the whole section, unless stated: Cartwright, Horn, Lewis,
*Feature Parity* (2021).

### What it is

Replicate an existing legacy system's functionality on a new technology
stack: build the new system with exactly the same features and behaviour, and
answer every "what should it do?" with "do what the existing system does".

### Why organisations reach for it

Executives hold ageing, end-of-life applications, often hosted by third
parties under inflexible contracts, that are critical yet a major source of
business and operational risk. A full rethink is disruptive and entangled
with business-as-usual commitments, other change programmes, and departmental
budgets, so replacing only the technology while leaving the rest as it is
looks like the minimal-impact route. People who tried it call it the
"feature parity trap". The overview names it as the third key factor in the
treadmill failures: after past failures, business leaders saw parity as lower
risk, but even defining and agreeing the current functionality was a huge
effort, and it led to a big-bang cut-over plan (Cartwright, Horn, Lewis
2024).

### Why it usually fails

- The effort is greatly underestimated; for a core system, even defining the
  current scope can be huge.
- Legacy systems bloat: features get added and never removed. The authors
  cite a 2014 Standish Group report that 50 percent of features are unused.
- Workarounds for old bugs and limitations have become must-have
  requirements, because the way people work is shaped by the legacy's
  limits. Rebuilding them is waste and a missed opportunity to build what is
  needed today.
- Systems specified ten or twenty years ago under the technology constraints
  of the time rarely deserve replication as they are.

The typical outcome: understanding the existing features mushrooms in cost,
corners get cut, unused features rightly go but vital ones go too, and at
best the business pays a lot for no improvement.

### The verdict

It is "a pattern that we don't recommend". The Thoughtworks Technology Radar
placed "Legacy migration feature parity" on Hold in November 2019 and again
in May 2020, calling the desire to keep parity an antipattern and a missed
opportunity, repeating the Standish figure, and advising user research and
modern product development practices instead (Thoughtworks Technology Radar,
*Legacy migration feature parity*, 2019). Step back instead: understand what
users need now and prioritise against business outcomes and metrics.

The authors still describe it as a pattern rather than an antipattern on
purpose: they prefer framing failure modes as patterns with limited
applicability, because people made reasonable decisions in their context
(Thoughtworks Technology Podcast, *Part one*, 2022).

### The two acceptable cases

1. **Highly optimised power-user interfaces**, for example traders using
   keyboard shortcuts at high speed: proficiency takes long to build and any
   loss of effectiveness is intolerable.
2. **Behaviour defined by a well-known specification**, for example
   engineering or scientific modelling such as a finite element analysis
   solver, where a given input must give a given output and the physics does
   not change during the modernisation.

Even then the need is usually local to part of the system, and the authors
question letting such a local need set the scope approach for the whole
modernisation. These cases remain "exceptional". In their podcast the authors
also name safety-critical and hardware-control systems as narrow legitimate
cases (Thoughtworks Technology Podcast, *Part two*, 2022).

### When parity is genuinely required: scope it

To claim parity you must fully understand what the current system does and
be able to verify that the new one does the same.

1. **System surveys.**
   - User actions: user roles, visible features (menu items), actions; for
     each action the screens, data items, visible validation, and observable
     result.
   - Batch processes: which jobs, their triggers, their processing, their
     observable results.
   - Interfaces and integrations: the interfaces provided to customers and
     their contracts (API, cross-functional requirements, behavioural
     expectations, side effects); the interfaces consumed and their
     contracts; and integration through the database, which is easy to miss.
   - Core algorithms: the known business rules and calculations triggered by
     user actions or batches.
   - Reports and data: which reports, their format, source data, and
     schedule; how data is mutated in the database (triggers and the
     procedures they fire: "how deep does that rabbit hole go?"); which other
     systems read or change the data, and with what observable effect.
2. **Archaeology.** Often needed to learn hidden causal chains, such as
   changing a field on one screen surfacing a value on some report after some
   batch job. It is costly in time and in the attention of the most
   experienced legacy people.
3. **Instrumentation.** Analyse access and system logs to learn what is
   actually used. If no such logs exist, instrumenting the legacy may pay back
   by letting data rule out unnecessary work.
4. **Feature value.** Asking users which features are low value or unused
   helps manage scope, but reintroduces the organisational impact the pattern
   was meant to avoid.

### Verify it

The page frames verification against the Test Pyramid and warns of the traps
that push toward another shape.

- **User journeys and user experience.** Acceptance tests check behaviour from
  the user's perspective, but do not make them the main validation mechanism,
  and beware decomposing into screens and flows that produce too many of them.
  User interface behaviour, client-side validation included, is simple to test
  (unit-like frameworks for single-page applications; something like Cypress
  for server-rendered applications). Layout and look and feel are harder (the
  page names Galen with Selenium). Usability and layout likely rely on
  exploratory testing.
- **Core algorithms and business logic: executable specifications.** Build a
  unit test suite around these parts of the existing system; it becomes an
  executable specification known to pass on the legacy. Port those tests to
  the new stack and build the new implementation with "a modified TDD
  approach". The risk is porting the tests wrongly; mutation testing adds
  reassurance, since similar mutations should cause similar failures in old
  and new.
- **Interfaces as a service provider: executable contracts.** Write a test
  suite against the existing system, an "executable contract", then run the
  same suite against the replacement to check contract adherence. Watch that
  its scope does not balloon, as with user interface tests.
- **Interfaces as a service consumer.** Use test mocks to verify that the
  system interacts with the services it consumes as expected, migrate the
  mocks to the new stack, and use stubs of external systems to supply known
  data sets.
- **Both directions: proxy recording and replay.** Insert a proxy in the
  communication path to record the interactions with the old system. Use the
  recordings to replay customer messages and check the new system's
  responses, and to build stubs that replay known good responses.
- **Databases and reports.** Treat them as another interface. They are hard,
  sit at the top of the pyramid again, and need a lot of test data that is
  hard to create and manage.

### Track progress

With the survey and the tests in place, implementation can proceed "with
relative confidence". Three ways to track progress, with the authors'
assessment:

- **By menu item or user action** (or any other surveyed part): dangerous.
  Tracked items may be sliced by architectural layer, which delays value and
  hides real progress, and it assumes each item delivers value alone, which is
  often false. Teams report, for example, 80 percent of process steps done yet
  cannot complete a single business process, so nothing is testable or
  releasable.
- **By vertical slice**: better transparency, but surveys will not produce
  vertical slices, so mapping to them is extra work, with a risk that
  requirements fall through the gaps.
- **By end-to-end process**: track the complete migration of individual
  business processes; the test is whether a process can be completed wholly in
  the new system. It can be combined with tracking by user action only if
  step-level work is prioritised by its owning business process.

The authors' preference: the definition of done for any piece of work should
include, where possible, the complete end-to-end scope across all layers.

### The page's examples

1. **Logistics package acceptance (failure).** An IT-led replacement with low
   business engagement, justified as "just feature parity". A finance review
   showed that only a small share of customers, hence of package types, were
   profitable; many lost money because of special handling, and the business
   planned to stop handling them. Much of the parity effort had gone into
   exactly those packages: money spent on requirements the business no longer
   had, and IT's reputation further damaged.
2. **E-commerce mainframe re-platform (failure).** Rapid growth without IT
   investment; sales were sometimes throttled to protect core systems.
   Business leaders, burned by disruptive failures, wanted minimal
   disruption; nobody could tell which products made money, so prioritising
   product lines for an incremental approach seemed impossible, and parity was
   chosen as the lowest risk. Documenting the current system kept uncovering
   more scope covering nearly the whole business; staff did not want the same
   system, which made their jobs harder and caused errors; key processes ran
   off-system on spreadsheets that extracted and re-uploaded mainframe data.
   The authors withdrew, and years later the requirements work was still
   running. Their lesson: a lack of business metrics and prioritisation can
   force an organisation into parity, and an initial effort to gather
   product-line metrics could have suggested how to split the problem. Right
   technical decisions need business context.
3. **Financial calculation service (success).** A fixed calculation
   specification and a similar interface; only the technology changed (a J2EE
   session EJB to a SOAP web service on the then-latest Java). The team built
   a rich test suite around the existing implementation with a clean
   separation of set-up, execution, and assertion, then swapped the execution
   adapter with minimal risk and built a new implementation meeting the same
   executable specification.

### Alternatives the page lists

- Extract Product Lines or Extract Value Streams: identify thin slices,
  shorten feedback, and let parts of the legacy be disabled and turned off
  sooner.
- Make business value explicit in architectural decisions.
- Holistic approaches treating technology and business process as one
  problem: they reveal that current processes are consequences of legacy
  workarounds, so swapping the technology alone leaves "at least half the
  problem unsolved".
- User research: in one case a few days shadowing staff showed the processes
  were badly broken, which made parity unsuitable.

Two other full pages warn about parity: Divert the Flow notes that a Critical
Aggregator is a classic case where parity leads to rebuilding bloated reports,
when smaller reports and dashboards may serve better, though key outputs must
still agree with the legacy (Cartwright, Horn, Lewis, *Divert the Flow*,
2022); Revert to Source notes that under parity the focus tends to stay on
existing business processes, so tracing downstream integrations gets
neglected (Cartwright, Horn, Lewis, *Revert to Source*, 2022).

---

## 7. Deliver the parts

This section stays at the level of principle. The interception, redirection,
data, and cutover techniques live in the sibling skill
`legacy-displacement-patterns`.

### Incremental, value early

- The need for faster, incremental, and independent change often leads to
  agile delivery alongside a microservices-based architecture; Continuous
  Delivery becomes a must-have for these individually deployable components.
  What makes displacement harder than ordinary delivery is the strategies for
  cutting over from, coexisting with, and ultimately replacing parts of a
  large existing solution; the overview names parallel run, fork on ingress,
  and diversion of flow as successful ones (Cartwright, Horn, Lewis 2024).
- Once seams isolate a few components, replace them. Small components mean
  less risk, an earlier return on investment, and learning that improves later
  decisions. People often balk at building transitional architecture, code
  that goes away after the modernisation, but the reduced risk and earlier
  value outweigh its cost (Fowler 2024). The authors call transitional
  architecture knowingly accepted technical debt, expected to be thrown away
  (Thoughtworks Technology Podcast, *Part two*, 2022).
- Make that trade-off explicit: ask "What value does the business place on
  this risk mitigation?", quantify it, track investment against it, and keep
  the trade-off between the value of risk mitigation and the cost of
  transitional architecture transparent, since such work is easily seen as
  throw-away (Cartwright, Horn, Lewis 2024).
- Release from the start. Frequent releases are the only proof that frequent
  releases are possible, so ship value from the beginning (GOTO Unscripted
  2022).
- Build confidence that old and new tell the same story: the authors cite
  parallel runs, dark launching, and data reconciliation (Thoughtworks
  Technology Podcast, *Part two*, 2022).
- Agree milestones upfront with the business, celebrate them, and include the
  IT contributors (GOTO Unscripted 2022).

### When a displacement is done

- **Cost against revenue per legacy component.** A displacement can stop when
  the cost of moving a function exceeds the revenue it earns over a set
  period; sometimes that leads to retiring a product line instead
  (Thoughtworks Technology Podcast, *Part two*, 2022). One client spent
  millions migrating about 30 package types when only four earned money (GOTO
  Unscripted 2022).
- **Several kinds of done.** Stopping reliance on the legacy can precede
  decommissioning it, and business, operations, and finance may each declare
  done at different times (*Part two*, 2022).
- **Name the switch-off criteria.** Many organisations never define them,
  which produces layers of legacy (*Part two*, 2022), and the overview warns
  that retirement, though often a stated goal, frequently does not happen
  (Cartwright, Horn, Lewis 2024).
- **The scream test.** A legacy desktop application had been disconnected for
  about six weeks without anyone noticing; temporarily disabling a component
  lets the remaining users reveal themselves (*Part two*, 2022).

### Stamina and funding

Programmes of four to six years need sustained commitment. Allocating costs to
business units motivates migration, while units without budget pressure
resist it (Thoughtworks Technology Podcast, *Part two*, 2022). Treating IT as
a cost centre makes a replacement hard to fund; mixed business and technology
product teams help (GOTO Unscripted 2022).

---

## 8. Change the organisation

Delivering business requirements is only partly a technology problem: building
faster and cheaper just exposes the bottlenecks in agreeing requirements and
getting changes into production. Legacy is also a product of culture and
leadership; without broader change, expect the same outcomes, and an
organisation that changes only the legacy and nothing else should expect to
replace it again within a few years (Cartwright, Horn, Lewis 2024). Fowler
adds that legacy becomes rigid because the design thinking and processes that
produced it made it so (Fowler 2024). The overview declares broad
organisational transformation out of scope and offers strategies for applying
and protecting new ways of working in the legacy context instead (Cartwright,
Horn, Lewis 2024).

The sourced points:

- **Conway's Law and the Inverse Conway Maneuver.** Organisation structure and
  process must change to exploit better technology, and by Conway's Law the
  architecture must support that. Teams organised around the legacy solution
  and its processes may need reorganising, through the Inverse Conway
  Maneuver, to match the new solution (Cartwright, Horn, Lewis 2024; Fowler
  2024).
- **Corporate antibodies.** Many efforts fail because parts of the
  organisation spot something new and act to reject it. The overview's
  example: a very large telecoms company wanted to build mobile-phone
  software; leadership understood the need for faster feedback, but middle
  management and the existing change-control processes were left unchanged and
  rigorously applied, until teams spent more time on change-control forms and
  meetings than on software (Cartwright, Horn, Lewis 2024). The authors
  describe the same force as structure rather than sabotage: change boards,
  quarterly release cycles, and approval processes pull a programme back into
  slow batches even after engineering practice improves (Thoughtworks
  Technology Podcast, *Part one*, 2022).
- **The paradigm shift.** A sidebar cites an interview with Eli Goldratt,
  author of *The Goal*, for three conditions of a paradigm change: real
  pressure to improve results, everything within the old paradigm already
  tried, and help with the first step (Cartwright, Horn, Lewis 2024). In their
  podcast the authors draw a related question from *The Goal*: which old
  limitations and rules existed, and which new rules the new technology needs (*Part one*, 2022).
- **Finance in the room.** Involve finance to see where value is generated;
  teams sometimes migrate functionality that loses money (Thoughtworks
  Technology Podcast, *Part one*, 2022). The Feature Parity logistics example
  (section 6) shows the cost of skipping this.

The overview's pattern table for this activity holds draft patterns only
(section 10).

---

## 9. End-to-end illustration: Integration Middleware Removal

The overview's case study shows one team combining several patterns and
refactorings, inside a larger modernisation programme, to manage business
risk (Cartwright, Horn, Lewis 2024). The technical patterns it names are
detailed in the sibling skill `legacy-displacement-patterns`.

**The system.** An out-of-support, hard-to-change, costly integration
middleware sat between a legacy back end (an ageing J2EE application with a
master database) and a legacy store front. Together they sold high-value
unique products worth tens of millions of pounds daily. The whole back-end
estate was being replaced, and the store front was due for modernisation
within a couple of years. Users priced and published products in the back
end, which put a publish message on a SwiftMQ queue; the middleware consumed
it, kept its own view of product state, called a legacy SOAP API on the store
front, and updated the product state over time. On a sale, the store front
called a middleware API, and the middleware wrote the sale to the back end's
master database over JDBC.

1. **Understand the outcomes.** Two were defined: improve the business process
   (the middleware held core business rules, such as which channel to sell on
   and how and when to present a product; it was very hard to change, and its
   flawed logic caused periods where a product was not even on sale), and
   retire the old system as soon as possible (rising licence and support costs,
   and the risk of running critical functions on out-of-support middleware and
   databases).
2. **Break the problem up: a technical seam.** During an inception workshop,
   people who knew the legacy deeply visualised the current and target
   architectures. The seam: the messaging integration plus the JDBC updates,
   which together formed the interface between back end and middleware. The
   team applied Event Interception, first adding an event router as a pure
   refactoring that moved messages unchanged to a new queue, the middleware
   being repointed by a configuration change. The router became part of the
   Transitional Architecture. The team realised afterwards that it had applied
   Branch by Abstraction at sub-system scale. The approach was challenged
   several times because SwiftMQ integration was hard; the team persisted
   because of the options it unlocked.
3. **Deliver the parts: build out and keep the contract.** A new store front
   manager was built iteratively, with a Legacy Mimic writing sales to the
   master database, an adapter translating legacy messages into a new format,
   an adapter isolating the new code from the coming store front replacement,
   and a new API on the legacy store front that let the legacy and new
   implementations run in parallel.
4. **Deliver the parts: a business seam.** Using what the overview calls the
   "Segment by Product" pattern, the router gained configurable routing by
   product type and by individual product identifier. The team first tested
   individual products, then routed progressively more product types to the
   new solution, while unrouted products kept the old path. Once every product
   went through the new systems, the middleware was decommissioned, saving
   significant licence, support, and hosting fees.
5. **Change the organisation.** The client already had another part of the
   business where Continuous Delivery, quality practices, and microservices on
   a cloud platform were the norm, and the new programme had to take this part
   of the business on the same journey. Early risk-managed releases earned trust,
   showed that Continuous Delivery mitigated the risks that had justified heavy
   governance, and replaced infrequent large releases with smaller, more
   frequent ones, with toggled releases to the business when it was ready.

**Lessons.** Reality was more complex than the story. After testing in
production, business-critical management-information reports did not tally,
because the middleware's database was replicated to the data warehouse and
fed key performance indicator reports through batch jobs, stored procedures,
and views. The fix was additional Legacy Mimics, which became transitional
architecture to remove later too: a reminder that discovery has to cross the
legacy boundary (section 4). The technical seam broke the problem up, the
business seam gave fine control of rollout and risk, and the business moved at
a pace comfortable to it. Risk management has a cost, so ask what value the
business places on risk mitigation and make the trade-off explicit (section
7).

---

## 10. Draft patterns in the series

Twelve of the twenty patterns in the overview's tables are drafts: their
pages are marked as provisional and may be renamed, split, or merged. This
plugin uses only the intent line the overview's tables give them and nothing
from their bodies. Listed here for recognition only, by the activity they sit
under.

Understanding the problem (draft):

- **Create Town Plan**: identify stable parts of the organisation to structure
  teams and software around.
- **Event Storming**: a technique used to understand business processes.
- **Identify Business Capabilities**: identify stable parts of the
  organisation to structure teams and software around (the overview gives it
  the same intent line as Create Town Plan; do not infer they are the same
  pattern).
- **Value Stream Map**: an artefact that describes how users accomplish their
  work.

Breaking up the problem (draft):

- **Extract Value Streams**: identify and separate key value streams.

Delivery (draft):

- **Canary Release**: roll out a change to a subset of users (the catalogue
  skill covers it from the bliki entry only).
- **Dark Launching**: call a new back-end feature without using its results,
  to assess its performance impact (the catalogue skill covers it from the
  bliki entry only).
- **Stop the World cutover**: suspend normal business activities while
  cutting over to the new system.

Ongoing organisational change (draft):

- **Build as you mean to continue**: create the legacy replacement the way you
  need to continue once it is live.
- **Incremental Displacement**: the overview gives it the same intent line as
  Build as you mean to continue, and states no distinct intent.
- **New Co**: form a brand new company to pursue a market disruption.
- **Protected Pilot**: create a pilot programme for new work and detach it
  from the normal corporate governance process.

---

## 11. Sources

Series pages (Ian Cartwright, Rob Horn, James Lewis, martinfowler.com):

- *Patterns of Legacy Displacement*, the overview, first published 20 July
  2021, revised 5 March 2024:
  https://martinfowler.com/articles/patterns-legacy-displacement/
- *Extract Product Lines*, 21 July 2021:
  https://martinfowler.com/articles/patterns-legacy-displacement/extract-product-lines.html
- *Feature Parity*, 27 July 2021:
  https://martinfowler.com/articles/patterns-legacy-displacement/feature-parity.html
- *Divert the Flow*, 20 January 2022, cited for its Feature Parity warning:
  https://martinfowler.com/articles/patterns-legacy-displacement/divert-the-flow.html
- *Transitional Architecture*, 28 March 2022, cited for its relation to
  Extract Product Lines:
  https://martinfowler.com/articles/patterns-legacy-displacement/transitional-architecture.html
- *Revert to Source*, 7 July 2022, cited for its Feature Parity warning:
  https://martinfowler.com/articles/patterns-legacy-displacement/revert-to-source.html

Martin Fowler, bliki:

- *Strangler Fig*, 22 August 2024 ("Strangler Fig Application" remains the
  pattern name): https://martinfowler.com/bliki/StranglerFigApplication.html
- *Original Strangler Fig Application*, 29 June 2004, superseded by the entry
  above: https://martinfowler.com/bliki/OriginalStranglerFigApplication.html
- *Legacy Seam*, 4 January 2024:
  https://martinfowler.com/bliki/LegacySeam.html
- *Conway's Law*, linked from the overview:
  https://martinfowler.com/bliki/ConwaysLaw.html
- The Test Pyramid, as linked from *Feature Parity*:
  https://martinfowler.com/articles/practical-test-pyramid.html

The authors' talks and podcasts (cited at episode level):

- Thoughtworks Technology Podcast, *Patterns of legacy displacement, Part
  one*, 2 June 2022:
  https://www.thoughtworks.com/insights/podcasts/technology-podcasts/patterns-legacy-displacement-pt1
- Thoughtworks Technology Podcast, *Patterns of legacy displacement, Part
  two*, 16 June 2022:
  https://www.thoughtworks.com/insights/podcasts/technology-podcasts/patterns-of-legacy-displacement-pt2
- GOTO Unscripted, *Legacy Systems & Digital Transformations*, Ian Cartwright
  and Rob Horn, 9 December 2022: https://goto.buzzsprout.com/1714721/11832948
  (companion article:
  https://gotopia.tech/articles/190/the-impact-of-legacy-systems-on-digital-transformations)

Corroborating sources:

- Thoughtworks Technology Radar, *Legacy migration feature parity*, Hold,
  November 2019 and May 2020:
  https://www.thoughtworks.com/radar/techniques/legacy-migration-feature-parity
- Vasco Veloso, InfoQ, 12 August 2021, a third-party summary of the early
  series: https://www.infoq.com/news/2021/08/legacy-displacement/

The series exists only as articles on martinfowler.com; no book was found.
Everything above is paraphrased, with no page or section numbers.
