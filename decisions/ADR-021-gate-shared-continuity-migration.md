# ADR-021: Retire Shared Continuity

**Status**: Accepted
**Date**: 2026-09-19
**Severity**: constitutional
**Decision-maker**: Fabio Correa

## Problem

Retire shared continuity as a product requirement. Alex ACT ONE will not create
or use a shared OneDrive folder, and Scout retirement will no longer require a
shared-continuity replacement.

## Materiality

High. The decision removes a product capability and changes the checkable gate
for Scout retirement. It must not silently become authorization to move or
destroy existing workplace data.

## Evidence

- The 2026-09-06 continuity record identifies the actual source as
  `Documents/ScoutSkills`, not the nine-file historical archive.
- Local aggregate inspection found 66 knowledge-record files below
  `knowledge-base`, plus one root index, and 105 lines in the NDJSON evidence
  store. No record names or contents were read.
- Microsoft 365 returned remote metadata for `ScoutSkills` and its two expected
  child directories, `knowledge-base` and `component-evidence-data`.
- The rescued archive explicitly excludes this shared store. It preserves six
  Scout documents only, so it cannot be claimed as continuity-data custody.
- ADR-001 currently gates Scout retirement on ONE carrying shared continuity
  and these 66 records and 105 evidence events.

## Alternatives and Skeptic Check

**H1: Keep shared continuity as a future requirement.** This preserves the
existing Scout gate, but contradicts the explicit decision not to use shared
OneDrive folders and retains an unowned product obligation.

**H2: Retire shared continuity and remove it from the Scout retirement gate.**
This makes ONE's project-local continuity boundary explicit. Existing records
remain outside Steward and ONE scope unless a separate retention decision says
otherwise.

**H3: Treat the historical archive as a replacement store.** Rejected: its
manifest and README explicitly exclude the knowledge/evidence store.

The proposal selects H2. The serious skeptic concern is that retirement could
be read as permission to delete the current store. The implementation explicitly
does not alter OneDrive, copy records, or decide their retention.

## Proposed Decision

Retire shared continuity as a Steward and ONE requirement. Alex ACT ONE remains
project-local: it does not create, synchronize, or depend on a shared OneDrive
folder. Remove the shared-continuity condition from the `Alex_ACT_Scout` row in
ADR-001's retirement backlog.

Existing `Documents/ScoutSkills` records are neither a product input nor a
retirement prerequisite after this decision. They are unchanged by it. Any
deletion, archival, migration, or future access design requires an independent
proposal with explicit retention, privacy, and verification boundaries.

## Audit of Priors

The prior that ONE's meditation workflow implies shared continuity was false:
the workflow writes per-project records, while Scout's shared store is separate.
The prior that a shared store must be replaced before Scout can retire is now
rejected by owner decision. The prior that the rescued archive preserves Scout
continuity remains false; its own boundary says otherwise.

## Exact Implementation Scope

After explicit approval, change only:

- Update `decisions/ADR-001-scope-and-inheritance.md` to remove shared
  continuity from the Scout retirement gate.
- Update this ADR and `decisions/README.md` to record approval and acceptance.
- Update `TODO.md` to retire the shared-continuity decision item and restate
  the remaining Scout retirement gate.
- Update `HANDOFF.md`, `CHANGELOG.md`, and
  `operations/ledgers/curation-log.md` with the retired capability and retained
  no-data-mutation boundary.

Out of scope: reading or copying record content, modifying OneDrive data,
changing Scout, ONE, the Mall, or the archive; creating a shared store;
retiring Scout; native-memory writes; commits, pushes, or publication.

## Approval

Fabio approved this exact scope on 2026-09-19. This approval authorizes only
the listed record updates and does not authorize any OneDrive or Scout change.

## Acceptance Checks

- `npm run qa`
- `node scripts/coherence-check.cjs`
- `get_errors` for every changed file
- `git diff --check`
- Confirm ADR-001 and the active backlog contain no shared-continuity
  requirement, while retaining the Scout retirement item and the no-data-
  mutation boundary.

## Rollback

Revert the decision status, ADR-001 gate, and active-record updates as one
unit. Do not delete or alter the OneDrive source as part of rollback.

## Would Revise If

The owner restores shared continuity as a product requirement, or an approved
retention decision requires changing the existing OneDrive records.