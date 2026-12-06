# ADR-018: Reporting Scope for Runtime Code

**Status**: Accepted
**Date**: 2026-09-19
**Severity**: constitutional
**Decision-maker**: Fabio Correa

## Problem

Decide whether duty 8 requires a curation-log row for every Alex ACT ONE runtime
script and test edit, or whether its reporting obligation is met by the decision
or release record that owns the shipped outcome.

The immediate backlog premise is partly stale: the current curation log already
records the Steward `qa:one-*` coverage repair and the later ONE v0.3.0 delivery.
The unresolved issue is the prospective reporting boundary, not retroactive
absence of those records.

## Evidence

- Duty 8 says a shipped change must produce a report entry, and names decision
  records, ledger rows, dashboards, and release notes as reporting surfaces.
- Duty 3 assigns ONE product decisions to its release notes, while duty 6 uses
  the curation log for catalog and product decisions.
- The 2026-09-18 coverage repair has a curation-log row, and the delivered ONE
  v0.3.0 release has a separate delivery row. Neither needs a retroactive row.
- The existing curation log is an audit trail for decisions, brain changes, and
  reviews; it is not a line-by-line implementation changelog.

## Alternatives and Skeptic Check

**H1: Report every runtime script and test edit in the curation log.** This
maximizes traceability, but duplicates release/decision evidence and obscures
the product decisions the ledger is meant to make auditable.

**H2: Report every shipped product, governance, or operational outcome once at
its owning reporting surface.** This preserves a complete decision trail while
letting implementation-level detail remain in the release note, ADR, and commit
evidence that own it.

The proposal selects H2. The serious skeptic concern is that a runtime-only
change can alter host behavior without a visible product release. Under H2,
that change still needs an owning decision or operational report; it cannot be
hidden as an implementation detail.

## Proposed Decision

Clarify duty 8 to require one durable report at the owning surface for every
shipped outcome within Steward's remit, including an outcome delivered in ONE
runtime code. A separate curation-log row is required only when the change is a
curation, governance, or review decision. Routine runtime implementation is
reported through its owning release note or decision record.

This is a prospective clarification. It does not backfill rows for the
already-recorded 2026-09-18 coverage repair or ONE v0.3.0 delivery.

## Prior and Counterfactual Audit

The prior that every shipped code edit requires a ledger row comes from an
over-literal reading of duty 8's "shipped change" wording. The stated reporting
surfaces and the existing ledger's decision-oriented entries contradict that
reading.

This proposal is wrong if an independently shipped ONE runtime change with no
release note or decision record can pass the clarified rule. That would prove
the boundary permits an unreported operational outcome.

## Exact Implementation Scope

After explicit approval, change only:

- `operations/duties.md` to clarify duty 8's outcome-level reporting boundary.
- `TODO.md` to retire this decision item with the approved rule and evidence.
- `decisions/README.md` to mark this ADR accepted.
- `operations/ledgers/curation-log.md` to record the approved implementation
  and its checks.

Out of scope: Alex ACT ONE source, release notes, historical ledger backfills,
other duty definitions, workflow behavior, sibling repositories, commits,
pushes, and publication.

## Approval

Fabio approved this exact scope on 2026-09-19. This approval authorizes only
the four implementation records above and this decision's status update.

## Acceptance Checks

- `npm run qa`
- `node scripts/coherence-check.cjs`
- `get_errors` for every changed file
- `git diff --check`

## Rollback

Revert the duty wording, TODO retirement, decision-register status, and
implementation ledger row as one unit. No runtime behavior changes under this
proposal.

## Would Revise If

An independently shipped runtime-only change lacks both a release note and a
decision/operational report, or the clarified rule causes materially duplicated
or missing reporting evidence.