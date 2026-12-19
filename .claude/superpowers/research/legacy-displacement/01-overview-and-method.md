# Patterns of Legacy Displacement: overview article and overall method

Research stream 01. Every claim below is paraphrased from, and cited to, the
page it came from. Short verbatim phrases are in quotation marks. Nothing comes
from memory.

Sources read in full (fetched 2026-12-19 as raw HTML, converted to text, and
the pattern tables inspected in the raw HTML):

- OVERVIEW = <https://martinfowler.com/articles/patterns-legacy-displacement/>
- SFA = <https://martinfowler.com/bliki/StranglerFigApplication.html>
- OSFA = <https://martinfowler.com/bliki/OriginalStranglerFigApplication.html>
- SEAM = <https://martinfowler.com/bliki/LegacySeam.html>
- Each of the 20 pattern pages linked from the overview tables, fetched only to
  determine stub status, intent line and date (URLs in section 2).

## 0. Page dates

| Page | Date shown on page | Source |
| --- | --- | --- |
| Patterns of Legacy Displacement (overview) | 05 March 2024 (latest revision). First published 20 July 2021 per its "Significant Revisions" list | OVERVIEW |
| Strangler Fig (bliki, current version) | 22 August 2024 | SFA |
| Original Strangler Fig Application (bliki) | 29 June 2004; a revision note says the URL and name changed to "Strangler Fig Application" on April 29 2019 | OSFA |
| Legacy Seam (bliki) | 4 January 2024 | SEAM |

Significant revisions of the overview, as listed on the page (OVERVIEW):

- 20 July 2021: overview published
- 21 July 2021: Extract Product Lines
- 27 July 2021: Feature Parity
- 12 January 2022: Legacy Mimic
- 19 January 2022: Critical Aggregator
- 20 January 2022: Divert the Flow
- 28 March 2022: Transitional Architecture (initial publication)
- 07 July 2022: Revert to Source
- 05 March 2024: Event Interception

Authors: Ian Cartwright, Rob Horn and James Lewis, all described as Technical
Directors at Thoughtworks (OVERVIEW). The acknowledgements credit James Emmott
with suggesting the word "displacing" in the title (OVERVIEW).

## 1. Framing: the "legacy replacement treadmill"

Source for this whole section: OVERVIEW, sections "The Legacy Replacement
Treadmill" and "Breaking the cycle".

- The authors present the article as the hub for the pattern series, written
  incrementally: they started with the narrative and add patterns as they write
  them up.
- Their motivating example: an organisation that went through a series of
  3 to 5 year modernisation programmes, each defining a new technical approach.
  Each time, changing business needs overtook the tech strategy mid-programme
  and forced a restart. With a waterfall "big bang" approach, most of the work
  was abandoned; with more incremental approaches, they only stacked a layer of
  slightly newer technology on an already complex landscape. Either way, no
  legacy was decommissioned and the cost-saving and risk-reduction goals were
  not met.
- Three factors they identify in those repeated failures:
  1. The poor outcomes came largely from the organisation itself (leadership,
     structure, ways of working). Expecting different results by changing only
     the technology was, in hindsight, unrealistic.
  2. Modernisation was run as a large change programme kept separate from
     BAU (Business As Usual) work. BAU kept changing the old systems while the
     programme delivered against requirements fixed at its start; the gap
     between signed-off requirements and real needs widened the longer it ran,
     and change control was slow and, due to upfront supplier contracts,
     prohibitively expensive.
  3. The desire for Feature Parity (see section 4).
- Headline observation: technology is "at most only 50%" of the legacy
  problem; ways of working, organisation structure and leadership matter just
  as much.
- The way out: organisations must keep delivering business needs while
  replacing outdated technology. The approaches they describe help break the
  problem into smaller parts so new requirements can be delivered in parallel
  with improved technology. They group them into four categories (below).
- Sequencing: the four activities are done "somewhat in sequence but mostly
  iteratively" over a company's life, and they are the primary structure used
  to organise the patterns (OVERVIEW). The SFA page restates the four
  activities and adds that their ordering "does not imply a sequence" (SFA).

## 2. The four activities

### 2.1 Understand the outcomes you want to achieve

Source: OVERVIEW, section "Understand the outcomes you want to achieve" and
its subsections.

Recommendation and reasoning:

- The organisation must agree the outcomes it wants. Different parts of an
  organisation often hold quite different views; most initiatives involve
  several outcomes, so identify which are the priority before starting.
- SFA adds: be crystal clear on outcomes, establish alignment early, then
  revisit regularly to reinforce alignment and check whether priorities should
  shift; it warns against "muddled objectives" (SFA).

The outcome categories the overview lists, with the authors' reasoning:

- **Reducing the cost of change.** The tipping point is when business changes
  cost far more than their benefit (opportunity cost of delay, or
  implementation cost). Early warning sign: weeks of effort and tens or
  hundreds of thousands spent on a website change for a small gain. At that
  point the state of the technology dictates the size of change the business
  can make (a BAU change versus a project). Those larger projects then attract
  all the small changes that could not be justified on their own, inflating
  scope, cost and risk.
- **Improving the business process.** Processes co-evolve with legacy systems
  and get shaped by their constraints and by "off system" workarounds.
  Examples given: an airline check-in on green-screen terminals that forced a
  strict order (a mistake meant restarting) and handled connecting flights as a
  separate workflow, causing wrong baggage tags when a connection was not
  mentioned; and a stock-ordering process actually run in a Microsoft Access
  database on a team manager's PC, synchronised a few times a week, so the rest
  of the organisation saw stale figures. Changing processes therefore requires
  changing the technology; otherwise people work off-system (spreadsheets,
  export and re-import). A requirement for import and export in a replacement
  system can have its root cause in such a workaround.
- **Retire an old system.** Common driver: unsupported hardware or software,
  rising support costs, end-of-life support contracts. The authors advise
  viewing retirement through the business lens: old technology alone is not a
  sufficient reason; look at the business impact (run costs, risk from lack of
  support or knowledge). Many organisations ignore obsolescence until a crisis,
  which pushes them toward seemingly low-disruption or quick-win approaches
  that are "usually anti-patterns". They recommend surveying legacy tech and
  building a calendar of end-of-life support dates (they report spare parts
  bought on eBay as a common story). They also warn that retirement, though
  often a stated goal, frequently does not happen: the legacy is still in use
  at the end.
- **Imminent disruption.** An external trigger (regulatory change, a start-up
  competitor, a big move by an existing competitor) makes a "must do" change
  reveal that the time and money to respond have grown too large; leadership
  sees it can no longer change at a "Proportionate Cost".
- **Newer technology.** Explicitly *not* a valid reason on its own: new tech
  for its own sake is rarely a key goal. Technology should be chosen to meet
  current and future business needs. Criteria of "useful" listed: competitive
  advantage, matching competitor or market offerings, faster pace of change,
  cheaper to change, lower run cost. Because the useful lifetime of technology
  is shrinking, they recommend not making choices that cannot easily be "done
  over" within 2 to 3 years, and say a huge platform with a 5 to 10 year
  payback is hard to justify.
  - Sidebar "We want to be like Netflix": they warn against "Netflix Envy",
    where tech leaders copy a large tech company's ways of working or
    technology; this often leads to inappropriate choices that bring scale but
    also complexity and cost most businesses do not need.

Patterns attached: none. The overview attaches no pattern table to this
activity (OVERVIEW). Flag: this is an observation from the page structure; the
pattern tables appear only under the other three activities.

### 2.2 Decide how to break the problem into smaller parts

Source: OVERVIEW, section "Decide how to break the problem into smaller parts"
and subsection "Getting Started".

Recommendation and reasoning:

- Find the right [seams](https://martinfowler.com/bliki/LegacySeam.html) in
  the current business *and* technical architecture. Map elements of the
  current solution to business capabilities: usually this means discovering how
  one large technical solution serves several business needs, then checking
  whether individual needs can be extracted for independent delivery on a new
  solution, ideally with minimal dependencies between them.
- Objection addressed: "finding seams is too difficult". The authors agree it
  is hard at first but find it better than the alternatives, which often end
  in Feature Parity and big-bang releases.
- Pitfall: organisations rule out this approach because they look at the
  technology or the business processes *in isolation*. Changing one part of the
  technology or one process alone is likely to fail; considering and
  implementing both together is how to "eat the elephant".
- Getting started: start from where you are; first "climb a tree" to get a
  view of the landscape, i.e. understand the current systems and architecture
  as well as possible in the shortest time. Pitfall: getting bogged down in
  too much detail.
- Collaborative tools named: Event Storming, Wardley Mapping, Business
  Capability Mapping, Domain Mapping. The point is to see how business
  concepts map onto the systems architecture and how that architecture supports
  value generation, a view often missing for legacy systems.
  - Sidebar on Event Storming: the authors call it very versatile and have
    used it for value stream mapping and visualising the path to production as
    well as business processes and domains.
- Pitfall: stopping discovery at the boundary of the legacy systems ("here be
  dragons"). Without crossing it and uncovering how legacy supports or hinders
  business activities, finding thin slices to extract is hard.
- Overlooked source: the users themselves, who expose workarounds and the
  shadow-IT ecosystem (Access databases, versioned Excel spreadsheets that
  "actually" run the business). Tools named for surfacing this: Customer
  Journey Mapping, Service Blueprints, Value Stream Mapping.
- SFA adds: legacy systems rarely consist of independently replaceable
  components, so breaking them down means identifying seams to insert so the
  system can be split, and extracting individual business needs into new
  components; a footnote says that in a well-designed system those seams would
  already exist, "But such systems are unicorns." (SFA)

Patterns attached (two tables, see section 3): "Patterns for Understanding the
Problem" and "Patterns for Breaking Up the Problem" (OVERVIEW).

### 2.3 Successfully deliver the parts

Source: OVERVIEW, section "Successfully deliver the parts".

Recommendation and reasoning:

- The need for faster, incremental and independent change often leads to
  agile delivery alongside a microservices-based architecture; Continuous
  Delivery becomes a must-have for these individually deployable components.
- What makes it harder than ordinary delivery: strategies for cut-over from,
  co-existence with, and ultimately replacement of, parts of a large existing
  solution. Successful strategies named: parallel run, fork on ingress,
  diversion of flow.
- SFA adds: once seams isolate a few components, replace them; small
  components mean less risk, earlier return on investment, and learning that
  improves later decisions. People often balk at building transitional
  architecture (code that goes away after modernisation), but the reduced risk
  and earlier value outweigh its cost (SFA).

Patterns attached: "Patterns for Delivery" table (OVERVIEW; section 3).

### 2.4 Change the organization to allow this to happen on an ongoing basis

Source: OVERVIEW, section "Change the organization to allow this to happen on
an ongoing basis".

Recommendation and reasoning:

- Delivering business requirements is only partly a technology problem: faster,
  cheaper building just exposes bottlenecks in agreeing requirements and
  getting changes into production.
- Organisation structure and process must change to exploit better
  technology; by Conway's Law the architecture must support that. If teams are
  organised around the legacy solution and processes, they may need to be
  reorganised with the Inverse Conway Maneuver to match the new solution.
- Legacy can block modern engineering practices (eXtreme Programming,
  Continuous Delivery); ways of working must change so the replacement does not
  become slow, difficult and expensive to change again.
- Legacy is also a product of culture and leadership; without broader change,
  expect the same outcomes. See section 5 for "corporate antibodies".
- The key constraint is time: few organisations can wait to redo their whole
  delivery approach, structure and processes before modernising. Broad
  organisational transformation is declared out of scope; they offer
  strategies for applying and protecting new ways of working in the legacy
  context. Changing only the legacy and nothing else means expecting to replace
  it again within a few years.
- Sidebar "The hardest shift is the Paradigm Shift": citing an interview with
  Eli Goldratt (author of "The Goal"), three conditions for a paradigm change:
  real pressure to improve results, everything within the old paradigm already
  tried, and help with the first step.
- SFA adds: legacy becomes rigid because the design thinking and processes that
  produced it made it so; without change in culture and leadership, new systems
  end up in a similar mess; reorganise development and its links to the business
  in recognition of Conway's Law (SFA).

Patterns attached: "Patterns for ongoing organisational change" table
(OVERVIEW; section 3).

Flag (inconsistency on the page): the closing paragraph of this section says
they "highlighted these two" strategies, while the table lists four patterns
(OVERVIEW). Probably text left over from an earlier revision; not resolvable
from the page.

## 3. Complete pattern list, as grouped on the overview page

### How stub status was determined (important)

- Each of the four pattern tables on the overview is followed by the footnote
  "† currently only a stub" (raw HTML: `<p class = 'pattern-table-footnote'>`).
- **No row in any table carries a † marker in the raw HTML** (checked by
  grepping the HTML for `†`, `&#8224;` and "stub": the only four hits are the
  four footnotes). The site stylesheet `index.css` contains no rule that would
  inject a dagger via CSS either. So the overview itself does not tie the
  dagger to specific patterns as served today.
- Stub status was therefore established from each pattern page: stub pages
  carry a `<p class = 'stub-notice'>` block saying the page is a stub to be
  expanded later, and that patterns are likely to be "renamed, split, or
  merged". Full pages have no such block and carry a publication date.
- Cross-check: the overview's side menu "Patterns" lists exactly the 8 pages
  found to be full (Critical Aggregator, Divert the Flow, Event Interception,
  Extract Product Lines, Feature Parity, Legacy Mimic, Revert to Source,
  Transitional Architecture), and those 8 match the dated entries in
  "Significant Revisions" (OVERVIEW).

Pattern page URLs are all under
`https://martinfowler.com/articles/patterns-legacy-displacement/`. Intent
lines are as given in the overview tables (identical to the `intent` line on
each pattern page, where checked).

### Patterns for Understanding the Problem (under "Decide how to break the problem")

| Pattern | Intent (from the table) | Status | Date |
| --- | --- | --- | --- |
| [Create Town Plan](https://martinfowler.com/articles/patterns-legacy-displacement/create-town-plan.html) | Identify stable parts of the organisation to structure teams and software around | Stub | none |
| [Event Storming](https://martinfowler.com/articles/patterns-legacy-displacement/event-storming.html) | Technique used to understand business processes | Stub | none |
| [Identify Business Capabilities](https://martinfowler.com/articles/patterns-legacy-displacement/identify-business-capabilities.html) | Identify stable parts of the organisation to structure teams and software around | Stub | none |
| [Value Stream Map](https://martinfowler.com/articles/patterns-legacy-displacement/value-stream-map.html) | Artefact that describes how users accomplish their work | Stub | none |

Flag: Create Town Plan and Identify Business Capabilities share the exact same
intent line on the overview and on their pages. Probably a copy error on the
site; do not infer that they are the same pattern.

### Patterns for Breaking Up the Problem

| Pattern | Intent (from the table) | Status | Date |
| --- | --- | --- | --- |
| [Extract Product Lines](https://martinfowler.com/articles/patterns-legacy-displacement/extract-product-lines.html) | Identify and separate systems by product line | Full | 21 July 2021 |
| [Extract Value Streams](https://martinfowler.com/articles/patterns-legacy-displacement/extract-value-streams.html) | Identify and separate key value streams | Stub | none |
| [Feature Parity](https://martinfowler.com/articles/patterns-legacy-displacement/feature-parity.html) | Replicate existing functionality of a legacy system using a new technology stack | Full | 27 July 2021 |

Note: Feature Parity sits in this table, yet the overview's narrative treats
it as a failure factor (section 4). Whether its own page frames it as an
anti-pattern is for the stream reading that page; not asserted here.

### Patterns for Delivery (under "Successfully deliver the parts")

| Pattern | Intent (from the table) | Status | Date |
| --- | --- | --- | --- |
| [Canary Release](https://martinfowler.com/articles/patterns-legacy-displacement/canary-release.html) | Roll out a change to a subset of users | Stub | none |
| [Critical Aggregator](https://martinfowler.com/articles/patterns-legacy-displacement/critical-aggregator.html) | Combine data from different parts of the business to support making critical decisions | Full | 19 January 2022 |
| [Dark Launching](https://martinfowler.com/articles/patterns-legacy-displacement/dark-launching.html) | Call a new back end feature without using results in order to assess its performance impact | Stub | none |
| [Divert the Flow](https://martinfowler.com/articles/patterns-legacy-displacement/divert-the-flow.html) | First divert cross-organization activities away from legacy | Full | 20 January 2022 |
| [Event Interception](https://martinfowler.com/articles/patterns-legacy-displacement/event-interception.html) | Intercept any updates to system state and route some of them to a new component | Full | 05 March 2024 |
| [Legacy Mimic](https://martinfowler.com/articles/patterns-legacy-displacement/legacy-mimic.html) | New system interacts with legacy system in such a way that the old system is not aware of any changes | Full | 12 January 2022 |
| [Revert to Source](https://martinfowler.com/articles/patterns-legacy-displacement/revert-to-source.html) | Identify the originating source of data and integrate to that | Full | 07 July 2022 |
| [Stop the World cutover](https://martinfowler.com/articles/patterns-legacy-displacement/stop-the-world.html) | Suspend normal business activities while cutting over to new system | Stub | none |
| [Transitional Architecture](https://martinfowler.com/articles/patterns-legacy-displacement/transitional-architecture.html) | Software elements installed to ease the displacement of a legacy system that we intend to remove when the displacement is complete | Full | 28 March 2022 |

### Patterns for ongoing organisational change (under "Change the organization")

| Pattern | Intent (from the table) | Status | Date |
| --- | --- | --- | --- |
| [Build as you mean to continue](https://martinfowler.com/articles/patterns-legacy-displacement/build-as-you-mean-to-continue.html) | Create your legacy replacement in the way you need to continue once it is live | Stub | none |
| [Incremental Displacement](https://martinfowler.com/articles/patterns-legacy-displacement/incremental-displacement.html) | Create your legacy replacement in the way you need to continue once it is live | Stub | none |
| [New Co](https://martinfowler.com/articles/patterns-legacy-displacement/new-co.html) | Form a brand new company to pursue a market disruption | Stub | none |
| [Protected Pilot](https://martinfowler.com/articles/patterns-legacy-displacement/protected-pilot.html) | Create a pilot program for new work and detach it from the normal corporate governance process | Stub | none |

Flag: Incremental Displacement has the same intent line as Build as you mean
to continue, both on the overview and on its own page. Almost certainly a copy
error on the site; the real intent of Incremental Displacement is not stated
by the overview.

### Totals

20 patterns in the four tables: 8 full, 12 stubs. Critical Aggregator appears
in the Delivery table only. Names mentioned in the narrative but **absent from
the tables**: "Segment by Product" (used in the case study), "Archeology"
(mentioned in the case study's closing thoughts), and the delivery strategies
"parallel run" and "fork on ingress" (OVERVIEW). Branch by Abstraction is
referenced from the bliki, not as a series pattern (OVERVIEW).

## 4. Stances stated on the overview page

### Big-bang rewrites

- In the treadmill example, the waterfall "big bang" approach meant abandoning
  most of the work when business needs overtook the strategy (OVERVIEW).
- The Feature Parity route led to a plan for a single large "big bang"
  cut-over release (OVERVIEW).
- Seams are presented as better than alternatives that "all too often result
  in Feature Parity and Big Bang releases" (OVERVIEW).
- Bliki support: the simple-replacement plan (rebuild exactly what the old
  system does in better technology) has gone "down in flames most of the time"
  in the author's experience, because replacement takes long, users cannot wait
  for new features, existing behaviour is hard to pin down, and much of it is
  unwanted (SFA). In 2004: rewrites are more complex than they seem, full of
  risk, with a looming cut-over date, and even old bugs often need to be
  reproduced; reduced risk is the most important reason to prefer a strangler
  fig over a cut-over rewrite (OSFA).
- Nuance: the Delivery table does include "Stop the World cutover" (a stub), so
  the catalogue does not rule out a cut-over as a technique (OVERVIEW). The
  overview gives no further detail on when it applies.

### Feature Parity

- Named as the third key failure factor: programmes promised the business
  exactly what it had today with the technology "improved" behind the covers.
  After past failures, business leaders saw this as lower risk. But even
  defining and agreeing the current "as is" functionality was a huge effort,
  and it led to a big-bang cut-over plan (OVERVIEW).
- Yet it is listed in "Patterns for Breaking Up the Problem" with a neutral
  intent line (OVERVIEW). Treat its full stance as belonging to its own page
  (outside this stream).

### Outcomes versus technology goals

- Agree and prioritise outcomes before starting (OVERVIEW).
- Newer technology "should not be the reason" for modernisation; tech should be
  chosen to meet business needs, and avoid choices that cannot be redone within
  2 to 3 years (OVERVIEW).
- Retirement of old technology must be justified by business impact, not age
  (OVERVIEW).
- Netflix Envy warned against (OVERVIEW).
- Case-study closing advice: be explicit and quantify "What value does the
  business place on this risk mitigation?" and make the trade-off between the
  value of risk mitigation and the cost of transitional architecture
  transparent, since such work is easily seen as throw-away (OVERVIEW).

### Organisational change

- Technology is at most half the problem (OVERVIEW).
- Conway's Law and the Inverse Conway Maneuver: reorganise teams that are
  organised around the legacy solution to match the new architecture
  (OVERVIEW, linking <https://martinfowler.com/bliki/ConwaysLaw.html>).
- "Corporate antibodies": many efforts fail because parts of the organisation
  spot something new and act to reject it. Example: a very large telecoms
  company wanting to build mobile-phone software; leadership understood the
  need for faster feedback, but middle management and existing change-control
  processes were left unchanged and rigorously applied, until teams spent more
  time on change-control forms and meetings than on software (OVERVIEW).
- Without broader change, expect to replace the legacy again within a few years
  (OVERVIEW).

## 5. Case study: Integration Middleware Removal

Source: OVERVIEW, section "An example: Integration Middleware Removal" and its
subsections. The page presents it as one team combining several patterns and
refactorings, as part of a larger modernisation programme, to manage business
risk.

### System

- Out-of-support, hard-to-change, costly integration middleware sitting between
  a legacy backend (an ageing J2EE application with a master database) and a
  legacy store front. Together they sold high-value unique products worth tens
  of millions of pounds daily. The whole backend estate was being replaced, and
  the store front was due for modernisation within a couple of years.
- Flow: users priced and published products in the backend; the backend put a
  "publish product" message on a SwiftMQ queue; the middleware consumed it,
  kept its own view of product state and called a legacy SOAP API on the store
  front, later updating the product state over time (for example "preview only"
  to "newly available"). On a sale, the store front called a middleware API;
  the middleware updated its state and wrote the sale to the backend's master
  database over JDBC.

### Order of application

1. **Understand the outcomes.** Two outcomes defined: *improve the business
   process* (the middleware held core business rules such as which channel to
   sell on and how and when to present a product; it was very hard to change and
   its flawed logic caused periods where a product was not even on sale) and
   *retire the old system as soon as possible* (rising licence and support costs,
   risk of running critical functions on out-of-support middleware and
   databases).
2. **Break the problem up: first seam (technical) and a refactoring.** During
   Inception, a workshop with people who knew the legacy deeply visualised the
   as-is and to-be architectures. The seam found: the messaging integration
   (SwiftMQ queue) plus the JDBC updates, which together formed the interface
   between backend and middleware. Patterns: **Event Interception**, implemented
   as a Content-Based Router. The team realised afterwards ("not spotted at the
   time") that they had applied **Branch by Abstraction** at sub-system scale,
   the queues and JDBC being the abstraction layer behind which the "flawed
   supplier" could be swapped.
   - First step: an **Event Router** added *as a refactoring* (structure changed
     with no observable behaviour change): it moved messages unchanged from the
     original SwiftMQ queue to a new one, and the middleware was repointed to the
     new queue by a trivial configuration change. The router thereby became part
     of the **Transitional Architecture**. Its planned capabilities: re-queueing,
     configurable routing to an alternative destination, and bridging SwiftMQ to
     the target ActiveMQ.
   - Difficulty: SwiftMQ integration was hard (lack of drivers or libraries) and
     the approach was challenged several times; the team persisted because of the
     options it unlocked, released to production, monitored it, and enhanced it
     through new Continuous Delivery pipelines.
3. **Deliver the parts: build out, keep the contract.** A new Store Front
   Manager was built iteratively, with:
   - a Master Database Adapter implementing **Legacy Mimic**, to write sales to
     the master database as part of the abstraction layer;
   - a Legacy Event Adapter (Message Translator) converting legacy messages into
     a new format, so the legacy world is not exposed to the new;
   - a Legacy Storefront Adapter isolating the new code from the coming store
     front replacement;
   - a new (v2) API added to the legacy store front, plus callbacks for products
     published through it, which made it possible to run legacy and new
     implementations **in parallel**.
4. **Deliver the parts: go live through a second seam (business).** Using the
   **Segment by Product** pattern, the Event Router gained configurable routing
   by product type and by individual product ID. The team first tested
   publishing, management and sale of individual products by ID, then routed
   progressively more product types to the new solution. Unrouted products kept
   the old path. Once all products went through the new systems, the middleware
   was decommissioned, saving significant licence, support and hosting fees.
5. **Change the organisation.** Thoughtworks teams had already displaced
   another legacy system elsewhere in the client, where CD, quality practices
   and microservices on a cloud platform were the norm. The new programme had to
   take this other part of the business on the same journey; early risk-managed
   releases earned trust, showed that CD mitigated the risks that had justified
   heavy governance, and replaced infrequent large releases with smaller, more
   frequent ones, with toggled releases to the business when it was ready.

### Lessons (closing thoughts)

- Reality was more complex than the story. Need for "Archeology": after
  testing in production, business-critical management-information reports did
  not tally (products "getting lost"). Cause: the middleware's database was
  replicated to the data warehouse and fed KPI reports via batch jobs, stored
  procedures and views. Fix: additional Legacy Mimics, using a Wire Tap on sales
  messages and JDBC writes into the warehouse tables; these too became
  transitional architecture to remove later.
- Event Interception (technical seam), Legacy Mimics and Transitional
  Architecture broke the problem up; segmenting by product type (business seam)
  gave fine control of rollout and risk; the business moved at a pace
  comfortable to it.
- Risk management has a cost: ask what value the business places on risk
  mitigation, quantify it, and track investment against it; be explicit about
  the "value of risk mitigation" versus "cost of transitional architecture"
  trade-off.

## 6. Strangler Fig and the legacy seam

### History

- **2004 original** (OSFA, dated 29 June 2004): Fowler describes seeing
  strangler figs in Queensland rainforests during a trip to Australia; they seed
  high in a host tree, work down to root in the soil, and eventually kill the
  host. He takes this as a metaphor for rewriting an important system: grow a
  new system gradually around the edges of the old until the old one is
  strangled. He names Event Interception as the fundamental strategy (the page
  now links it to the series' Event Interception pattern) and mentions Asset
  Capture. He cites a project by Chris Stevenson presented at XP 2004 that had
  already delivered valuable function without yet strangling the old app.
  Arguments: reduced risk is the most important reason; steady value and
  frequent releases allow closer monitoring; he doubts it costs more, since
  short release cycles avoid unnecessary features. He also urges designing new
  applications so they are easy to strangle later, because today's new code is
  tomorrow's legacy (paraphrase; see OSFA).
- **2019 rename** (OSFA revision note, April 29 2019): the original title was
  "Strangler Application"; usage drifted to "strangler" with a violent
  connotation detached from the botanical metaphor, so he renamed it "Strangler
  Fig Application" to reinforce the metaphor. SFA footnote 1 adds that the new
  title "strangled the old one" (SFA).
- **2024 rewrite** (SFA, dated 22 August 2024; titled "Strangler Fig"): the
  original text is now kept at OSFA and marked as superseded by SFA (OSFA). Flag:
  SFA dates the rainforest trip to 2001 and says the post came "a couple of
  years later"; OSFA itself is dated 2004.

### Relation to the series

- SFA says the term "Strangler Fig" is now often used for a gradual approach to
  legacy modernisation, and points to Cartwright, Horn and Lewis as having
  defined the four high-level activities for it; it restates them and links the
  series and its Transitional Architecture pattern (SFA).
- SFA's further reading presents the series as going into more detail on the
  incremental approach and as still developing a pattern catalogue (SFA).
- OSFA now embeds a card for the series (dated 5 Mar 2024 there), describing
  it as colleagues capturing experience of replacing legacy gradually so new
  value appears earlier with less risk (OSFA).
- SFA's own description of the approach: begin with small additions, often new
  features, built on top of yet separate from the legacy, and move behaviour
  from legacy into the new code base over time. It does not make the work easy,
  but makes investment and returns gradual and visible, and lets the
  organisation evolve both its software and its way of evolving it (SFA).
- The overview itself never uses the term "Strangler Fig" (checked by text
  search of OVERVIEW). Flag: the link is made from the bliki side.

### Legacy seam (definition)

- A seam, in legacy work, is a place where the system's behaviour can be
  altered without editing source code at that place; Fowler takes the term and
  definition from Michael Feathers' *Working Effectively with Legacy Code*
  (SEAM).
- Each seam has an **enabling point**: where the decision to use one behaviour
  or another is made (Feathers, as quoted in SEAM).
- Uses: break dependencies for testing, insert probes for observability, and
  "probably the most valuable" one, redirect flow to new modules to migrate
  behaviour away from legacy. "Effective legacy displacement is founded on
  introducing seams" and using them to move behaviour gradually (SEAM).
- Mechanisms shown (TypeScript example around a shipping-cost call): pass the
  function as a parameter; a service-locator lookup overridable by subclass; or,
  in JavaScript or TypeScript, a module-level reassignable export. The best
  mechanism depends on language, frameworks and the legacy's style; seams can be
  much more intricate in practice (mainframe article linked), a team can spend
  several months introducing them, and the legacy approach may differ from
  green-field practice (SEAM).
- Design advice: build new software with well-placed seams since every system
  becomes legacy; writing with testing in mind (TDD) tends to produce good seams
  (SEAM).
- In the overview, "seams" in the break-up activity links to this page and
  covers both business and technical architecture; the case study names one
  "technical seam" (event interception) and one "business seam" (segment by
  product) (OVERVIEW).

## 7. Uncertainties and flags (summary)

1. No per-pattern † markers exist in the overview HTML; stub status comes from
   each pattern page's `stub-notice` block, cross-checked against the side menu
   and revision list.
2. Duplicate intent lines on the site: Create Town Plan = Identify Business
   Capabilities; Incremental Displacement = Build as you mean to continue.
3. "We just highlighted these two" versus four organisational patterns listed.
4. "Segment by Product", "Archeology", "parallel run", "fork on ingress" appear
   in the narrative but not in the catalogue tables.
5. Strangler Fig dating: 2001 trip and post "a couple of years later" (SFA)
   versus OSFA dated 29 June 2004; the rewritten SFA is dated 22 August 2024,
   not March 2024.
6. The overview attaches no patterns to "Understand the outcomes".
7. Stub pages may be renamed, split or merged later, per their own notice;
   catalogue content is a snapshot as of fetch date 2026-12-19.
