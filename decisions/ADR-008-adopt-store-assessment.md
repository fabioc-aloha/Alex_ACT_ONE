# ADR-008: Adopt store assessment as duty 6's admission gate

**Status**: Accepted
**Date**: 2026-09-07
**Decision-maker**: Fabio Correa

## Context

Duty 6 is Mall oversight, and its purpose was clarified on 2026-09-07: curate
marketplaces and their plugins, and choose what the Alex Mall supports. Not
authoring plugins, which happens in separate projects.

Nothing in this repository carried the criteria for that choice.

The predecessor held three Mall documents totalling 1,183 lines that did not
transfer and were not recorded as dropped: a 762-line meta-catalog plan, a
219-line operating model, and a 402-line migration tracker. The transfer audit
found the omission by noticing that `probe-mall-cli-compat.cjs` carried a header
pointing at a plan this repository does not have. The instrument came across; the
plan it served did not.

That plan contained real, tested criteria. On 2026-07-28 a probe classified all
49 registered stores by install mode, and the editorial pass that followed cut 16
stores carrying 364 plugins and kept 5 as reference-only. Installable plugin
count was unchanged at 3,523. The cut removed 9 percent of the catalog and none
of what anyone could install.

The registry has since grown back to 48 stores, so store admission is an ongoing
activity with no recorded criteria governing it.

## Decision

**Adopt the assessment criteria as a skill. Do not adopt the plan.**

`store-assessment` restates what the predecessor's work established, as four
ordered questions:

1. **Is it installable, and how?** `via-marketplace`, `direct`, or `not-cli`.
   Determined by the probe, not assumed
2. **Is the provenance clear?** Remote verified, license identified, upstream
   maintained
3. **What does it add that the registry does not already have?** Overlap costs
   scan time and trust surface without adding reach
4. **If not installable, is it worth indexing anyway?** The `reference_only` bar
   is a directory of standing, not merely an interesting one

The precedent is recorded in the skill, because a criterion with a worked example
is harder to apply decoratively than one without.

### What was not adopted

| Left in the predecessor | Why |
| --- | --- |
| The three-part meta-catalog design and its phased execution | Mall implementation, not Steward oversight. The Mall owns its pipeline |
| Phase 3, the pending ADR-016 draft, and the four questions addressed to Fabio | They concern ephemeral-install mechanics inside the Mall. If the Mall still needs that decision, it belongs to the Mall |
| The migration tracker and its open checklist | A record of a migration that has since completed. The registry it described has moved on |
| Snapshot counts from 2026-08-11 | Superseded. The live catalog is the source of truth |

The distinction that matters: **criteria carry, plans do not.** A criterion is
still true when circumstances change. A phased plan is a claim about what to do
next, and this repository was not present for the phases.

## The boundary this preserves

The Mall scores, scans, and publishes. This repository decides what to carry.
`store-assessment` states that boundary in its first table and routes mechanical
work to the Mall's own `store-evaluation`, `source-inventory`, and
`staleness-discipline`.

The skill does not edit the Mall's registry. An approved admission routes to the
Mall as a request.

## Consequences

- `probe-mall-cli-compat.cjs` is wired to `npm run mall:probe` and its header now
  names the question it answers rather than a plan that does not exist here
- Every admission, rejection, or reclassification gets a curation-log row naming
  the four answers. A store entering or leaving with no recorded reason is duty
  6's failure condition
- Five skills, one more than after ADR-007. The audit consolidation freed room
  for a capability that serves a duty rather than inspecting the brain

## Would revise if

A store admitted through the four questions is later pruned for a reason those
questions should have surfaced, which would show a question is missing.

Or if the Mall's own `store-evaluation` grows to include the admission decision,
at which point this skill defers rather than duplicates.

Or if assessments reach the same answer regardless of the store, which would mean
the questions are decorative and the decision is being made elsewhere.
