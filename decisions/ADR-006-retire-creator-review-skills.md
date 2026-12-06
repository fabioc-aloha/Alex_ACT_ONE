# ADR-006: Retire the creator and review skills, rely on compile-brain

**Status**: Accepted
**Date**: 2026-09-07
**Decision-maker**: Fabio Correa

## Context

This repository carried eight artifact-authoring skills: `agent-creator`,
`instruction-creator`, `prompt-creator`, `skill-creator`, and a matching review
skill for each type. Together they are 103 KB, and `skill-creator` alone is
31.4 KB across six files, the largest artifact here.

They were built when this lineage authored its own artifacts and no general tool
existed. Both conditions changed.

**Alex ACT ONE ships `compile-brain`**, whose stated job is "create or improve a
Markdown instruction, skill, prompt, or agent." One skill covers all four types
that four creators covered separately, and it is available in every project
rather than only in this one. It carries a clarification gate, a semantic
preservation gate covering frontmatter identity and falsifiability, token
measurement with a real tokenizer, an adopter-facing copy gate, and review-first
boundaries that forbid overwriting a file or dropping a behavioral invariant to
hit a token target.

**The marketplace covers it too.** The Mall catalog holds 42 authoring-related
plugins, including `make-skill-template` at trust score 95 in the first-party
curated store, and `skill-creator` following Anthropic's published best
practices. Maintaining a local fork of a solved problem is not this repository's
job.

**Creation moved out.** Skill and plugin authoring happens in separate projects
with no connection to this repository. The creators had nothing here to create:
this repository ships no prompts, and the review skills had almost nothing to
review, with zero prompts and one agent.

## Decision

**Retire all eight. Author with `compile-brain`.**

| Retired | Replaced by |
| --- | --- |
| `agent-creator`, `instruction-creator`, `prompt-creator`, `skill-creator` | `compile-brain` in Alex ACT ONE, plus marketplace alternatives |
| `agent-review`, `instruction-review`, `prompt-review`, `skill-review` | `compile-brain`'s gates for quality; `assess-brain` for read-only assessment; duty 3 for the inclusion decision |

## The retirement gate

Governance rule 5 requires a replacement to carry the capability before the
retirement is recorded. `compile-brain` was read in full rather than trusted from
its description, and it covers authoring quality.

One thing it does not cover: **whether an artifact belongs in a given package at
all.** That is scope-fit judgment, not compilation, and ADR-002 had already moved
the context-cost half of it into `skill-review` Gate 3. Retiring that skill
without relocating the question would lose it.

It now lives in `operations/duties.md` under duty 3, as four questions with their
failing answers: does it serve the product, does it earn its context cost, would
it help a brand-new adopter on day one, and is this the right surface. Duty 3
already owned the decision; it was the procedure that was scattered.

That placement is deliberate. A question that decides what ships belongs to the
duty that answers for it, not to a skill that may be retired next.

## Consequences

- 15 skills become 7. The repository keeps audit, curation, and fleet skills:
  the ones that operate a duty rather than author an artifact
- `brain-curation-rules` routing changes from four creator-then-review pairs to a
  single row naming `compile-brain`
- `brain-qa.cjs` and `brain-semantic-qa.cjs` still enforce the mechanical
  contract: frontmatter shape, name and folder agreement, and terminology. What
  is lost is the judgment layer those skills encoded as prose
- **Accepted risk**: the five-gate vocabulary disappears from this repository.
  If a future artifact ships that the gates would have caught, that is evidence
  this ADR was wrong

## Would revise if

An artifact ships here or into ONE that a gate would have caught, and
`compile-brain` plus duty 3's four questions demonstrably would not have. The
remedy then is a single review skill covering all artifact types, matching how
`compile-brain` already treats them, rather than four per-type skills and their
four inverses.

Also revise if authoring in the separate projects starts producing artifacts that
fail this repository's mechanical checks on arrival, which would show the gates
were doing work upstream that nothing now does.
