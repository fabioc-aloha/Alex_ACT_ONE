# ADR-005: Keep one agent, retire two

**Status**: Accepted
**Date**: 2026-09-07
**Decision-maker**: Fabio Correa

## Context

This repository carried three worker agents. ADR-001 kept all three on the
grounds that "ONE does not provide these." That is true of the *form*, since ONE
ships no agents, and false of the *capability*. The claim was taken from the
artifacts' descriptions rather than checked against what ONE actually ships and
what this repository actually needs.

That is the same error that kept `promotion-criterion` (ADR-002) and the
scheduled-review apparatus (ADR-004) alive: an artifact retained because its
description still read plausibly, with nothing checking whether its subject still
existed.

An audit on 2026-09-07 compared each agent against disk, its invocation sites,
and ONE's catalog.

## Decision

**Keep `brain-auditor`. Retire `context-architect` and `markdown-author`.**

### `brain-auditor` stays

It is the only agent anything invokes: `brain-audit.instructions.md` and
`brain-audit/SKILL.md` both route to it. It audits *this* brain against *this*
repository's contracts, which is work ONE cannot do from inside the package it
governs. It carries the retired-entity catalog that `brain-qa.cjs` cannot express
as a pattern, its frontmatter is compliant, and it has a working falsifier.

It ships with eight stale references, repaired in the same change: it named
`docs/references/README.md` as the canonical frontmatter spec, scoped
`.github/prompts/` and `.github/config/`, and used Extension and Edition
vocabulary. None of those exist here.

### `context-architect` is retired

| Reason | Evidence |
| --- | --- |
| Out of scope | It is a code agent: dependency graphs, imports and exports, type references, splitting PRs. `skill-review` Gate 3 states this brain is project-oriented and not code-scoped by default |
| Violates the spec this repository enforces | `name: 'Context Architect'` is neither kebab-case nor equal to its filename, and it omits `disable-model-invocation`. `brain-auditor`'s own frontmatter table rates that medium severity |
| No falsifier | The only artifact here with no `## Would Revise If`. ADR-004 dropped scheduled review and kept exactly this requirement |
| Duplicated | ONE ships `plan` for sequencing multi-file work and `problem-framing-audit` for deciding what the task actually is |
| Never invoked | Nothing references it. Last reviewed 2026-05-29, the oldest artifact in the repository |

### `markdown-author` is retired

193 of its 306 lines, 63 percent, are a "Frontmatter Standard" the file itself
scopes to `docs/**`. This repository has no `docs/` directory. The section
governs a surface that does not exist.

The rest is covered:

| What it did | What carries it now |
| --- | --- |
| Markdown lint rules, all nine named | ONE's `lint-clean-markdown`, and `lint-discipline` which is always-on at `applyTo: "**"` |
| Anti-drift and link integrity | ONE's `doc-hygiene`, which the agent already delegated to by name |
| American English, no em dashes, no filler | This repository's `copilot-instructions.md` § Writing Rules |
| Diagram boundary, returning an illustrator placeholder | The illustrator agent was dropped by ADR-001. The boundary guards a handoff that no longer exists |
| Frontmatter Standard for `docs/**` | Nothing, because nothing needs it |

`agent-creator` already classified it: a generic worker agent is "project-local;
propose ONE only after evidence." It was never invoked, and was 100 days past its
last review.

## The retirement gate

Governance rule 5 requires a replacement to carry the capability before a
retirement is recorded. Every carrier named above was verified present on disk
before this decision was written, not assumed from a description. That check is
the whole point: assuming from descriptions is what produced this ADR.

Nothing is lost that something else does not already do, except the
`docs/**` frontmatter standard, which had nothing to govern.

## Consequences

- One agent remains. `.github/agents/` holds `brain-auditor` only
- `brain-semantic-qa.cjs` contracts that listed the two retired agents are
  updated, and the mutation test that used `markdown-author` as its fixture now
  uses `brain-auditor`
- ADR-001's "what carried" row for three worker agents is marked superseded

## Would revise if

A task needs multi-file change sequencing inside this repository and ONE's `plan`
skill proves insufficient for governance work specifically, which would show the
retirement removed something real rather than something duplicated.

Or if markdown authored here starts failing lint or drifting from the writing
rules, which would show the agent was doing work the instructions do not actually
enforce.
