# ADR-007: Consolidate the audit layer

**Status**: Accepted
**Date**: 2026-09-07
**Decision-maker**: Fabio Correa

## Context

After ADR-005 and ADR-006, this repository held 14 brain artifacts. Eight of them
existed to inspect the other six: five audit skills, one audit agent, and two
audit instructions, together 66.4 KB of a 105.6 KB brain.

**63 percent of the brain audited the brain**, on top of three scripts and a
mutation suite already checking the same surface mechanically.

Four of the five skills reviewed the same target with different emphasis.
`brain-audit` ran deterministic QA plus file review, `semantic-qa` did
judgment-based review of brain files, `epistemic-integrity-audit` applied ACT
principles to brain files, and `currency-audit` checked freshness and accuracy of
brain files. Their check lists overlapped: falsifier specificity appeared in two,
and self-exemption in two more under different names.

Two of them had also been broken by same-day decisions:

- `semantic-qa`'s default mode read a `lastReviewed` queue from `brain-qa.cjs`
  that ADR-004's completion removed an hour earlier
- `currency-audit` had three of four triggers dead for the same reason, and was
  repaired rather than reconsidered at the time

The `brain-auditor` agent was 20.2 KB, 19 percent of the whole brain. Its bulk
was a frontmatter spec table that `brain-qa.cjs` enforces mechanically, and which
the agent itself conceded wins on disagreement. The `brain-audit` instruction was
a 24-line routing shim to that agent.

The agent form exists to protect a parent context window during a large
sub-task. Fourteen artifacts is not that.

## Decision

**One judgment skill, no audit agent, no routing instruction.**

| Retired | Where it went |
| --- | --- |
| `semantic-qa` | Its six judgment checks merged into `brain-audit` |
| `epistemic-integrity-audit` | Its five ACT-derived checks merged, deduplicated against the six |
| `currency-audit` | Its upstream-drift decision table merged |
| `brain-auditor` agent | Stale-pattern catalog became an executable contract; frontmatter table already lived in `brain-qa.cjs` |
| `brain-audit` instruction | Routing shim to a retired agent |

`brain-audit` survives as the single judgment skill: nine deduplicated checks, a
severity table, the upstream-drift decisions, and a reporting standard. It states
plainly that the mechanical layer runs first and answers a different question.

`coherence-audit` was not touched. It is genuinely cross-repository, checking
this repository against ONE and the Mall, and serves duty 6 directly.

## The retirement gate

Governance rule 5 requires a replacement to carry the capability. Two things
needed carrying, and neither was assumed.

**The nine checks.** Every check from all three skills is in the merged skill,
deduplicated where two named the same defect. Falsifier specificity absorbed
missing revision conditions; slogan creep absorbed overconfident language; tenet
alignment absorbed self-exemption.

**The stale-pattern catalog.** Every row of the agent's catalog was a "does this
text still name a dead thing" test, which is a pattern rather than a judgment. It
is now a `retired-architecture` contract in `brain-semantic-qa.cjs`, mutation
tested, which means it executes on every run instead of applying only when
someone invoked the agent. It caught a live instance on its first run.

That is a strict improvement: prose an agent might apply became a check that
always runs.

## What this also fixed

The consolidation surfaced two defects of its own class:

- `unavailable-edit-tool` was left with an **empty file list** after its only
  target was deleted. A contract with no targets can never fire, which is
  `contract-target-missing` one level up. Repointed, and the mutation suite now
  fails when any contract declares no files, verified by breaking it
- `mall-maintenance-rules` had an `applyTo` matching zero files, aimed at a
  sibling repository path. Retargeted at this repository's Mall surface and
  verified to match

## Consequences

- 14 brain artifacts become 10: five instructions, four skills, no agents
- The audit share falls from 63 percent to roughly 30 percent
- `.github/agents/` is empty. This repository ships no agents, matching ONE
- **Accepted risk**: one skill covering nine checks may get skimmed where three
  narrower skills forced attention. The reporting standard is the mitigation: a
  finding requires opening the file, and a pattern match is a candidate rather
  than a defect

## Would revise if

A defect ships that one of the nine checks names, meaning the merge produced a
skill that is read but not applied. The remedy then is not to re-split by
artifact type, which was ADR-006's mistake in a different costume, but to move
the missed check into the mechanical layer where it executes.

Also revise if the merged skill grows past roughly 200 lines, which would suggest
it is absorbing work that belongs in `compile-brain` or in a script.
