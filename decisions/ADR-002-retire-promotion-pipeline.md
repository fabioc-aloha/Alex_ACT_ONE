# ADR-002: Retire the Mall-to-product promotion pipeline

**Status**: Accepted
**Date**: 2026-09-07
**Decision-maker**: Fabio Correa

## Context

`promotion-criterion` described a staged pipeline: a capability was incubated in
the Mall, accumulated adoption evidence across heirs, passed a five-criterion
evidence bar, earned a proposal, was implemented and released in the runtime
package, and finally triggered a Mall payload refresh. A demotion path returned
it to Mall-only if usage fell.

That pipeline assumed an architecture that no longer exists. It needed a place to
incubate separate from the shipped package, a published product whose adopters
generated installation signals, and a multi-repository release to coordinate.
Alex ACT ONE is one package, it is unpublished, and its inclusion decisions are
made directly.

The skill also contradicted this repository's own duty definitions. ADR-001 and
`operations/duties.md` describe duty 3 as "editorial judgment about one package
rather than coordination across six repositories, which makes each inclusion a
**direct product decision instead of a merge**." `promotion-criterion` described
exactly the merge that duty 3 says no longer happens.

Three of its inputs could not be obtained at all:

| Input it required | Reality |
| --- | --- |
| "3+ independent heirs have installed it from the Mall" | ONE is unpublished. No adopter installs anything from the Mall |
| Quarterly retraining ADR with a "Mall promotion candidates" section | No such ADR exists here |
| `/evaluate-promotion` | Prompts did not carry from the predecessor |

A gate that cannot obtain its inputs does not gate anything. It either blocks
everything or, more likely, gets skipped.

### How this was found

A terminology sweep replaced "promotion into live Core" with "inclusion in Alex
ACT ONE" across 21 files. That rename made an obsolete workflow read as current
process, which is worse than leaving it visibly stale. The rename was applied
without first asking whether the process being renamed still existed.

## Decision

**Retire `promotion-criterion` entirely.** Delete the skill and remove its
routing from the Mall oversight instruction, the Mall curation skill, and the
authoring skills that referenced candidacy.

Inclusion in Alex ACT ONE is a direct editorial decision under duty 3. It needs a
recorded reason, not a pipeline.

## The gate this retirement had to clear

Governance rule 5 requires that a retirement not be recorded until a replacement
carries the capability. Most of `promotion-criterion` had no capability worth
carrying: fleet-adoption thresholds, stability windows, the decision matrix,
demotion rules, and release choreography all describe the dead architecture.

One question was worth keeping, because ONE's always-on instruction set costs
roughly 12,500 tokens on every turn and that budget is finite:

> Does this capability earn the context cost it imposes on every consumer?

That question moves to `skill-review` Gate 3, which already decides scope fit.
The retirement is not recorded until that check exists there.

| Carried to `skill-review` Gate 3 | Dropped |
| --- | --- |
| Context cost measured against activation frequency | Fleet-adoption thresholds |
| Body size and on-demand reference loading | 30-day Mall stability window |
| Overlap with existing bundled content | Decision matrix and deferral states |
| "Would this help a brand-new adopter on day 1?" | Demotion back to Mall-only |
| | Semver classification and Mall payload refresh |

## Consequences

- The Mall keeps its own curation. Editorial oversight under duty 6 continues.
  What ends is the notion that a Mall plugin can be *promoted* into the product
- `mall-curation` loses its promotion section and keeps catalog review and
  coherence adjudication
- Duty 6 in `operations/duties.md` no longer says "adjudicate promotion
  decisions"
- A `retired-promotion-pipeline` contract in `brain-semantic-qa.cjs` fails if the
  vocabulary returns, so the pipeline cannot be reintroduced by wording drift

## Would revise if

Alex ACT ONE is published and a genuine adoption signal appears that this
repository can measure, and a capability authored outside ONE earns inclusion on
the strength of that signal. At that point the question is no longer "promote
from the Mall" but "what evidence justifies inclusion", and it needs a new record
rather than this one restored.

Also revise if the retirement turns out to have removed a check that was doing
real work, evidenced by a capability shipping in ONE with no recorded reason,
which is duty 3's stated failure condition.
