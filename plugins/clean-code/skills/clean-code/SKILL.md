---
name: clean-code
description: This skill should be used when writing, modifying, reviewing, or refactoring production code, even when clean code is not explicitly mentioned, applying clean code craftsmanship (naming, small focused functions, intent-revealing comments, error handling). Pragmatic, not dogmatic fragmentation.
---

# Clean code

Readable by default. Applied pragmatically: each heuristic has a cost and must earn
its keep against the actual complexity of the code at hand.

## Heuristics

- **Naming**: names use cryptic abbreviations or placeholders (`tmp`, `flg`, `d`)
  -> use intent-revealing names that encode purpose, unit, and role; for methods, let the verb reveal outcome and cost (`find`/`get`, `load`/`read`/`fetch`)
- **Naming consistency**: several words for one concept (`fetch`/`retrieve`/`get`), or one word for two concepts
  -> pick one word per concept and keep it across the codebase
- **Naming grammar**: a class named after an action, a method named after a noun, or a vague role noun (`Manager`, `Helper`, `Utils`)
  -> nouns for classes, verbs for methods; a name that names no responsibility signals a class that has none
- **Type encoding**: names repeat the type (`user_list`, `strName`, Hungarian notation)
  -> name the meaning, not the storage; the type system already carries the type
- **Domain vocabulary**: code invents technical synonyms for business concepts (`InsuranceUser` for "policyholder")
  -> use the words domain experts use; keep solution-domain names for purely technical concepts
- **Functions**: a function mixes concerns, takes flag arguments that split its behavior, or buries its main path under deeply nested conditionals
  -> extract responsibilities so each function does one thing at one abstraction level; use guard clauses (early returns) to flatten entry validation
- **Comments**: comments restate what the code already says, or dead code accumulates
  -> delete redundant comments; keep comments that explain why, not what
- **Error handling**: null propagates silently, or error codes scatter through callers
  -> prefer exceptions for truly exceptional conditions; return Optional or empty collections for expected absence
- **Boundaries**: third-party calls are scattered across modules, coupling to a vendor API
  -> wrap volatile external dependencies behind a thin adapter; write learning tests

## Guardrails

Do not apply these heuristics as absolute rules:

- Do not fragment functions into trivially small pieces for their own sake. A 30-line
  function that does one clear thing is better than a dozen 3-line helpers whose
  relationship is obscure. The goal is a single level of abstraction, not a line-count target.
- Comments explain intent that code cannot. They are not banned. The smell is redundant
  comments that restate the code, not comments as such. Rationale, caveats, citations,
  and non-obvious constraints are valuable.
- Not every short name is wrong. Conventional loop indices (`i`, `j`), domain-standard
  abbreviations (`url`, `id`, `ctx`), and well-scoped locals can be short without harm.
- Different words are right when contracts differ: `find` and `load` should not be
  unified for the sake of uniformity, because the difference carries meaning.
- Some classes are named after an action by design: CQRS commands and use case classes
  (`PlaceOrder`, `RegisterUser`). Verb-less accessors are idiomatic where the language
  favors properties (`order.total`).
- Naming the representation is intent, not encoding, when two forms of one value share a
  scope (`raw_payload`, `parsed_payload`). Follow language idiom: the `I` interface prefix
  is idiomatic in C#.
- Exceptions vs. error codes and null avoidance are language-dependent and contextual.
  Match the idiom of the language and the semantics of the operation.
- Not every third-party integration warrants a wrapper. Reserve adapters for volatile,
  replaceable dependencies; wrapping stable standard libraries adds indirection without payoff.

The simplest readable design wins.

## Relationship to other skills

- **`simple-design`**: intent-revealing code is the second of Kent Beck's four
  rules of simple design (reveals intention). This skill owns that rule's depth;
  `simple-design` owns how it combines, in priority order, with passes the
  tests, no duplication, and fewest elements as the yardstick of the refactor
  step.
- **`object-calisthenics`**: several of its nine rules train clean-code habits
  directly (no abbreviations, small functions and classes, no getters or
  setters). This skill owns those principles; `object-calisthenics` owns the
  exercise that drills them.
- **`secure-coding`**: this skill owns disciplined error handling in general;
  `secure-coding` owns its security dimension, where an error path must fail
  closed and never leak sensitive detail to the caller.

## Adapt to your context

This skill stays generic on purpose. Layer your own conventions on top:

- Add your project's naming conventions, error-handling strategy, and module boundaries
  in your own `CLAUDE.md` or a higher-priority skill. This skill does not impose them.

## Reference

For canonical rules, before/after examples, and detailed over-application notes for each
area, read `references/clean-code.md`.
