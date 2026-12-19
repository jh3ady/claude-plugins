# 04. Secondary and corroborating sources

Research stream: existence check for a book, author talks and podcasts,
Sam Newman's related patterns, Enterprise Integration Patterns used by the
series, and Change Data Capture as an Event Interception mechanism.

Every claim cites the URL it was read from. All text is paraphrased.
Pages were read through a fetch-and-summarise tool, so wording is
second-hand paraphrase of the page; where a page could not be read, it is
flagged as **UNREAD**. Research date: 2026-12-19.

## 1. Is there a book "Patterns of Legacy Displacement"?

**Verdict: no published or announced book was found. The work exists as
an online article series on martinfowler.com.** This is evidence of
absence from the sources checked, not proof that no book is planned.

Evidence:

- The series hub lists Ian Cartwright, Rob Horn and James Lewis
  (Thoughtworks Technical Directors) as authors, first published
  20 July 2021, latest revision dated 5 March 2024. It says the authors
  started with a narrative article and will add patterns progressively.
  It contains no mention of a book, publisher or forthcoming print
  edition (the only "Books" text is site navigation).
  <https://martinfowler.com/articles/patterns-legacy-displacement/>
- Martin Fowler's announcement post (mirrored on Goodreads, 20 July 2021)
  introduces it as an article by colleagues, not a book.
  <https://www.goodreads.com/author_blog_posts/21537151-patterns-of-legacy-displacement>
- The martinfowler.com "legacy modernization" tag page lists the series
  as an article (5 March 2024), with no book entry.
  <https://www.martinfowler.com/tags/legacy%20modernization.html>
- InformIT (Pearson / Addison-Wesley storefront) search for
  "legacy displacement" returned no results.
  <https://www.informit.com/search/index.aspx?query=legacy+displacement>
- Web searches across Google Books, Amazon, O'Reilly, Pearson and
  InformIT surfaced no listing; O'Reilly/Pearson hits were for Feathers'
  *Working Effectively with Legacy Code*, a different book. (Search
  engine results, no single citable page; flagged as negative evidence.)
- Authors' own talks and podcasts point listeners to the martinfowler.com
  series, never to a book: GOTO Copenhagen 2022 abstract
  <https://gotopia.tech/sessions/2167/patterns-of-legacy-displacement>;
  GOTO podcast December 2022 <https://goto.buzzsprout.com/1714721/11832948>;
  Thoughtworks podcast parts 1 and 2 (June 2022, see below).

**Not checked directly (UNREAD):** O'Reilly catalogue search page and
Google Books search page were not fetched as pages; only general web
search covered them. Authors' personal pages (LinkedIn) were not read.

Practical consequence for the plugin: cite the series by its URL and
date; never cite "the book".

## 2. Talks, podcasts and articles by the authors

Only material that adds to or nuances the series is listed.

### 2.1 Thoughtworks Technology Podcast, "Patterns of legacy displacement, Part one"

- URL: <https://www.thoughtworks.com/insights/podcasts/technology-podcasts/patterns-legacy-displacement-pt1>
- Date: 2 June 2022. Host Rebecca Parsons; guests Cartwright, Lewis, Horn.
  Full transcript on page.
- Additions and nuances:
  - **Displacement versus replacement**: "replacement" is commonly heard
    as feature parity on new technology; "displacement" incrementally
    pushes old systems aside, may leave parts in place for a long time,
    and includes changing the business processes around them.
  - **Feature-parity cautionary tale**: a UK grocer, two years into a
    ten-year replacement aimed at matching competitors' current features,
    ignored that competitors keep moving; the programme was cancelled.
  - **Rewrite that degraded into lift-and-shift**: a roughly six million
    line feature-parity rewrite turned into a lift-and-shift under time
    pressure and failed commercially (though the team learned a lot about
    scale and distributed teams).
  - **Successful decomposition**: an insurance comparison site split a
    Visual Basic 6 / SQL Server monolith (home, motor, pet) into
    product-aligned teams on an event-driven stack over about four years.
  - **Finance in the room**: involve finance to see where value is
    generated; teams sometimes migrate functionality that loses money.
  - **Workarounds become requirements**: users who live in Excel because
    the line-of-business application is slow; a like-for-like rewrite
    would miss this. User research and service design expose it.
  - **Let stakeholders vent** and acknowledge past decisions to rebuild
    trust; use event storming or business model canvases to align.
  - **Patterns over antipatterns**: the authors prefer framing failure
    modes as patterns with limited applicability, because people made
    reasonable decisions in their context.
  - **Organisational antibodies**: change boards, quarterly release cycles
    and approval processes pull a programme back into slow batches even
    after engineering practice improves; not sabotage, structure.
  - **New Co** described as the radical option: create a new organisation
    and migrate people into it.
  - Product teams should own services long term rather than hand over to
    a separate operations group.
  - Reference to Goldratt's *The Goal*: ask which old limitations and
    rules existed and which new rules the new technology needs.

### 2.2 Thoughtworks Technology Podcast, "Patterns of legacy displacement, Part two"

- URL: <https://www.thoughtworks.com/insights/podcasts/technology-podcasts/patterns-of-legacy-displacement-pt2>
- Date: 16 June 2022. Same host and guests. Full transcript on page.
- Additions and nuances:
  - **Seam types** listed explicitly: product lines, user cohorts,
    content types (a newspaper migrated section by section), business
    process steps (found by event storming), business capabilities.
  - **Compare three or four slicing strategies** with the business and
    accept trade-offs; there is rarely one clean slice.
  - **Town plan stability**: a capability "town plan" stayed stable for
    two to three years on some engagements and served as guiding vision.
  - **When feature parity is legitimate**: narrow cases such as
    safety-critical or hardware-control systems.
  - **Transitional architecture is knowingly accepted technical debt**,
    expected to be thrown away.
  - **Revert to Source example**: retail store data reduced and batched
    every 24 hours into a legacy database while the modern point-of-sale
    held richer near-real-time data; go to the source instead.
  - **Legacy Mimic paired with an anti-corruption layer** so the mimic can
    later be removed without touching new components (Evans' DDD cited).
  - **Divert the Flow analogy**: divert the river before building the
    dam; move the Critical Aggregator's feed early rather than last.
  - **Batch-to-event insight**: on a core banking payments project, batch
    files were recognised as collections of individual transactions, so
    the mainframe could be treated as event-driven and a capability carved
    off.
  - **Defining done**: displacement can stop when the cost of moving a
    function exceeds its revenue over a set period (sometimes leading to
    retiring a product line). Stopping reliance on legacy can precede
    decommissioning; business, operations and finance may each declare
    "done" at different times. Many organisations never define switch-off
    criteria, which produces layers of legacy.
  - **Cost allocation** to business units motivates migration; units
    without budget pressure resist.
  - **Stamina**: programmes of four to six years need sustained
    commitment.
  - **Confidence techniques**: parallel runs, dark launching, data
    reconciliation so the business sees old and new telling the same
    story.
  - **Scream test anecdote**: a legacy desktop application had been
    disconnected for about six weeks unnoticed; temporarily disabling a
    component lets remaining users reveal themselves.

### 2.3 GOTO Copenhagen 2022 talk, "Patterns of Legacy Displacement"

- URL: <https://gotopia.tech/sessions/2167/patterns-of-legacy-displacement>
  (also <https://gotocph.com/2022/sessions/2167>, not fetched)
- Speakers: Ian Cartwright, Rob Horn. Year 2022; exact date not read
  from the page.
- Content readable: abstract only (the "transcript" section repeats the
  abstract). It promises patterns, their context, when to use or avoid
  them, and "anti-patterns" that usually lead to failure; material built
  with Martin Fowler and James Lewis. **No additional substantive ideas
  could be extracted; the video was not transcribed here.**

### 2.4 GOTO podcast / GOTO Unscripted, "Legacy Systems & Digital Transformations"

- URL: <https://goto.buzzsprout.com/1714721/11832948> (9 December 2022,
  Season 2 Episode 48, recorded at GOTO Aarhus; host Hannes Lowette;
  guests Cartwright and Horn). Companion article text:
  <https://gotopia.tech/articles/190/the-impact-of-legacy-systems-on-digital-transformations>
  (no publication date visible).
- Additions and nuances:
  - **Legacy is defined by business friction, not age**: slow time to
    market, rising cost of change, high running cost; end-of-life support
    is a technical trigger. Recently written software can be legacy.
  - **Fixed-scope supplier contracts** turn change control into contract
    negotiation and leave teams unpractised at frequent release.
  - **Frequent releases are the only proof frequent releases are
    possible**: ship value from the start.
  - **Slicing by technical layer (database, logic, UI) stalled in
    practice**; slice by product line, cohort, value stream, capability.
  - **Hidden spreadsheet logic**: a weekly process run in a spreadsheet
    made the legacy data wrong most of the week; only users knew.
  - **IT as cost centre** makes replacement hard to fund; mixed
    business/technology product teams help.
  - **Citizen development limits**: low-code fits internal reports and
    analytics, not customer-facing change lacking source control, tests
    and pipelines.
  - **Cost and revenue per legacy part**: one client spent millions
    migrating about 30 package types when only four earned money.
  - **Celebrate milestones**, agreed upfront with the business, and
    include IT contributors.

### 2.5 InfoQ news article on the series

- URL: <https://www.infoq.com/news/2021/08/legacy-displacement/>
- Date: 12 August 2021. Author Vasco Veloso. Third-party summary, not by
  the authors; useful as corroboration of the early (2021) framing.
- Nuances: frames the early series in three steps (outcomes, decompose,
  deliver incrementally); reports advice to **start with the
  second-riskiest product line** so the business stays engaged without
  betting on the riskiest; mentions the **Inverse Conway Maneuver**;
  lists discovery tools (Event Storming, Wardley Mapping, user feedback);
  says Feature Parity requires system surveys, "systems archaeology",
  instrumentation, feature value mapping and thorough testing.
  **Uncertain**: the "second-riskiest" advice is reported by InfoQ; verify
  against the Extract Product Lines page in the primary-source stream.

### 2.6 Related martinfowler.com material by other Thoughtworks authors

- "Uncovering the Seams in Mainframes for Incremental Modernisation",
  Alessio Ferri and Tom Coggrave, 26 March to 10 April 2024.
  <https://martinfowler.com/articles/uncovering-mainframe-seams.html>
  Applies the series to a roughly 40-year-old mainframe (about 7 million
  lines) using Incremental Legacy Displacement plus Dual Run. Defines
  good seams as observable, easy to divert, usable without changing
  legacy code, and funnel-shaped. Maps seams to patterns: batch file
  ingestion forked to both pipelines (Event Interception, Dual Run); a
  proxy in front of the API gateway with canary migration of customers
  (Event Interception, Dark Launching, Canary Release); database readers
  rebuilt on CDC replicas (Transitional Architecture); writers split by
  product line with outputs compared and data written back through an
  adaptation layer (Legacy Mimic); adapters calling legacy CICS services
  so side effects such as billing and audit still happen (Legacy Mimic,
  Transitional Architecture). Identity rules split into simple rules
  (about 70 percent, incremental with mainframe fallback) and complex
  rules that must cut over together to avoid identity drift. Warns that
  products built directly on a replica couple to the legacy schema;
  project the replica into purpose-built stores, and later invert CDC
  direction per data segment. The work was analysis, design and spikes,
  not run in production.
- Fowler's "Strangler Fig" bliki, revised 22 August 2024, restates the
  series' four activities and notes they are not a sequence; explains the
  rename from "Strangler Application" to "Strangler Fig Application" to
  recover the botanical (non-violent) image.
  <https://martinfowler.com/bliki/StranglerFigApplication.html>
- Tag page also lists "Legacy Modernization meets GenAI" (24 September
  2024) and "Legacy Seam" bliki (4 January 2024), **not read in this
  stream**. <https://www.martinfowler.com/tags/legacy%20modernization.html>

### 2.7 Other listed appearances (UNREAD)

- iSAQB Software Architecture Gathering, Rob Horn, "Patterns of Legacy
  Displacement" (search result indicates November 2024): page timed out.
  <https://conferences.isaqb.org/software-architecture-gathering/session/patterns-of-legacy-displacement/>
- Devoxx talk listing: redirected to devoxx.be; not read.
  <https://www.devoxx.co.uk/talk?id=21369>
- No QCon or InfoQ talk by the three authors on this topic was found.
- No Thoughtworks Insights article authored by Cartwright, Horn or Lewis
  on legacy displacement was found. The Thoughtworks Perspectives
  edition 33 article (September 2024) on modernisation does not reference
  the series or its authors.
  <https://www.thoughtworks.com/en-us/perspectives/edition33-accelerating-modernization/article>

## 3. Sam Newman: Strangler Fig, Branch by Abstraction, Parallel Run

The book *Monolith to Microservices* (O'Reilly) is not freely readable;
its book page lists the patterns but offers no free sample.
<https://samnewman.io/books/monolith-to-microservices/> Chapter 3
("Splitting the Monolith") lists Strangler Fig Application, UI
Composition, Branch by Abstraction, Parallel Run, Decorating
Collaborator and **Change Data Capture**; chapter 4 covers database
decomposition patterns. Definitions below come from publicly readable
talk write-ups reviewed by or reporting on Newman.

Sources:
- InfoQ article adapted from Newman's QCon London talk, reviewed by
  Newman, 9 February 2021.
  <https://www.infoq.com/articles/migrating-monoliths-to-microservices-with-decomposition/>
- InfoQ news, Thomas Betts, 13 May 2020.
  <https://www.infoq.com/news/2020/05/monolith-decomposition-newman/>

### 3.1 Strangler Fig (Newman)

Two concerns: asset capture (which functionality moves) and call
diversion. Put an HTTP proxy in front of the monolith first without
diverting anything, check the added latency is negligible, deploy the new
service unused, then reconfigure the proxy to divert; keep the old code so
reverting the proxy is the rollback. Interception points include HTTP,
FTP, message interceptors and file uploads. Works when calls can be
intercepted **at the perimeter** of the monolith. (InfoQ 2021 and 2020
URLs above.)

### 3.2 Branch by Abstraction (Newman)

For functionality invoked from **inside** the monolith (his example:
notifications). Steps: introduce an abstraction over existing code
(valuable refactoring on its own), build a new implementation that calls
the new service and deploy it unused, switch with a toggle while keeping
the old implementation for rollback, then remove toggle and old code.
Tied to Liskov substitution; lets the team keep shipping while the new
implementation is built. (InfoQ 2021 and 2020 URLs above.)

### 3.3 Parallel Run (Newman)

Both implementations are invoked; **only one is the source of truth**
(otherwise side effects double, for example two emails). Usually the old
implementation stays authoritative while results and non-functional
behaviour (latency, error rate) are compared; remove the old one after
sustained acceptable results. GitHub Scientist cited as tooling. Framed
within progressive delivery: deployment is not release (canary,
blue/green, dark launching). (InfoQ 2021 URL above.)

### 3.4 Alignment and differences with the series

- **Scope**: Newman's patterns target monolith-to-microservices
  decomposition at code and call level. The series addresses whole-estate
  displacement with business outcomes, decomposition strategy and
  organisational change as first-class activities (Strangler Fig bliki,
  <https://martinfowler.com/bliki/StranglerFigApplication.html>; podcast
  part 1 above).
- **Interception**: Newman's perimeter proxy and message interceptors
  correspond to the series' Event Interception, which the series
  implements with EIP routers and Wire Tap (see section 4) at the
  messaging level.
  <https://martinfowler.com/articles/patterns-legacy-displacement/event-interception.html>
- **Branch by Abstraction**: the series hub uses it at subsystem scale,
  keeping queues and a JDBC interface as a stable abstraction while
  swapping flawed middleware, which extends Newman's in-process use.
  <https://martinfowler.com/articles/patterns-legacy-displacement/>
- **Parallel Run**: the series hub lists parallel run among cutover
  strategies alongside fork on ingress and diversion of flow; the
  mainframe article calls the practice Dual Run.
  (<https://martinfowler.com/articles/patterns-legacy-displacement/>,
  <https://martinfowler.com/articles/uncovering-mainframe-seams.html>)
  **Uncertain**: the series does not appear to have a dedicated Parallel
  Run pattern page; Newman's "single source of truth" rule is not
  verified as stated in the series.
- **Behaviour preservation**: Newman stresses the extracted service should
  behave identically (true refactoring). The series warns against Feature
  Parity as a goal for whole-system replacement. These are compatible at
  different scales (one extracted capability versus a whole programme)
  but should not be conflated in the plugin.
- **Data**: Newman calls data movement the hardest part and treats shared
  database access as acceptable only briefly; the series' Revert to
  Source and Transitional Architecture address the data side differently
  (go to the original source; build disposable coexistence plumbing).

## 4. Enterprise Integration Patterns used by Event Interception

The Event Interception page links to enterpriseintegrationpatterns.com
for Wire Tap, Message Router and Content-Based Router; the hub links
Message Translator through its Legacy Event Adapter and also uses Wire
Tap and Content-Based Router in its narrative.
(<https://martinfowler.com/articles/patterns-legacy-displacement/event-interception.html>,
<https://martinfowler.com/articles/patterns-legacy-displacement/>)
The EIP pages are excerpts of the Hohpe and Woolf book; deeper
discussion is in the book and was not read.

- **Message Router**: when processing steps are joined by channels, a
  Message Router is a special filter that takes a message from one
  channel and republishes it on one of several output channels based on
  conditions. It does not alter message content, only its destination;
  surrounding components are unaware of it; routing rules are centralised
  so new message types or rule changes touch only the router. Related
  variants listed: Content-Based Router, Dynamic Router, Message Filter,
  Recipient List.
  <https://www.enterpriseintegrationpatterns.com/patterns/messaging/MessageRouter.html>
- **Content-Based Router**: when one logical function is spread across
  several physical systems, the router inspects each message's content
  (presence or value of fields) and forwards it to the right channel.
  Because it changes often, keep its logic easy to maintain; in complex
  cases make it a configurable rules engine. In legacy displacement this
  is the mechanism for deciding, message by message, whether new or
  legacy consumers handle it.
  <https://www.enterpriseintegrationpatterns.com/patterns/messaging/ContentBasedRouter.html>
- **Wire Tap**: point-to-point channels deliver each message to one
  consumer, which hides traffic. A Wire Tap is a fixed two-output
  Recipient List that forwards an unchanged copy to the main channel and
  to a secondary channel; analysis lives in a separate component, so it
  is non-intrusive and reusable. In displacement it lets new systems
  observe legacy flows (the hub's example feeds warehouse tables that KPI
  reports depend on) without disturbing them.
  <https://www.enterpriseintegrationpatterns.com/patterns/messaging/WireTap.html>
- **Message Translator**: systems use different data formats for the same
  entity; a Message Translator is a filter that converts messages from
  one format to another, the messaging counterpart of the GoF Adapter.
  Related: Canonical Data Model, Normalizer, Content Enricher, Content
  Filter, Channel Adapter. In the series it underpins the Legacy Event
  Adapter that stops the legacy format leaking into the new architecture.
  <https://www.enterpriseintegrationpatterns.com/patterns/messaging/MessageTranslator.html>

## 5. Change Data Capture as an Event Interception mechanism

- **In the series**: the Event Interception page presents CDC as a way to
  derive an event stream from a database's transaction log, citing
  Debezium feeding Kafka for new applications, and notes CDC kept
  migrated data in sync with legacy in its case study.
  <https://martinfowler.com/articles/patterns-legacy-displacement/event-interception.html>
- **Debezium architecture** (docs for Debezium 3.8): connectors read each
  database's own log (MySQL binlog, PostgreSQL logical replication) and by
  default publish one topic per table; transformations can reroute or
  flatten. Runs as Kafka Connect source connectors, as standalone
  Debezium Server (no Kafka; Kinesis, Pub/Sub, Pulsar, etc.), or embedded
  as Debezium Engine in a Java application.
  <https://debezium.io/documentation/reference/stable/architecture.html>
- **Why log-based CDC** (Debezium features page): captures every change
  including deletes, millisecond-range latency without polling load, no
  data model change (no "last updated" column), optionally prior row
  state and transaction metadata; initial and incremental snapshots cover
  existing data.
  <https://debezium.io/documentation/reference/stable/features.html>
- **CDC in strangler-style migrations** (Bilgin Ibryam, Red Hat
  Developer, 14 June 2021, updated 8 May 2024): migrate reads first to a
  CDC-fed new service while writes stay in legacy, then move writes; if
  legacy must keep running after writes move, stream changes back to it.
  Use the outbox pattern to avoid dual writes; use Debezium single message
  transforms as an anti-corruption layer and filters to stream only
  needed tables and columns; a schema registry guards consumers against
  source schema changes. Warns that splitting code before data gives
  false progress. Cyclic (bidirectional) replication risks are **not**
  covered by that article.
  <https://developers.redhat.com/articles/2021/06/14/application-modernization-patterns-apache-kafka-debezium-and-kubernetes>
- **Mainframe practice**: Ferri and Coggrave used CDC to replicate DB2 and
  VSAM data to the cloud as event streams (evaluating Qlik Replicate and
  Precisely Connect) and adapters to send cloud output back; they caution
  against building products directly on the replica schema.
  <https://martinfowler.com/articles/uncovering-mainframe-seams.html>

Caution for the plugin: CDC intercepts **state changes**, not business
intent. Treating row changes as domain events couples consumers to the
legacy schema unless a translation layer (Message Translator / Legacy
Event Adapter, or SMTs) sits in between. This caution is a synthesis of
the Red Hat article's anti-corruption advice and the mainframe article's
replica-coupling warning cited above, not a direct claim of the series.

## 6. Open uncertainties

1. No book found; O'Reilly and Google Books catalogues were checked only
   via web search, not by fetching their search pages.
2. GOTO 2022 talk content beyond the abstract not available as text.
3. iSAQB and Devoxx session pages unread.
4. Whether the series has a dedicated Parallel Run / Dual Run pattern
   page, and whether it states a single-source-of-truth rule, was not
   verified here.
5. InfoQ's "second-riskiest product line" claim needs confirmation in the
   primary Extract Product Lines page.
6. All Newman content comes from InfoQ write-ups, not the book text.
