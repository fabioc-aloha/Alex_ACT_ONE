# ADR-019: Retire the Uninstantiable Fleet Dashboard

**Status**: Accepted
**Date**: 2026-09-19
**Severity**: behaviour
**Decision-maker**: Fabio Correa

## Problem

Decide whether to author a new fleet dashboard template or retire
`update-dashboard.cjs`, whose required SVG and Markdown outputs do not exist
and whose only command has never completed in Steward.

## Evidence

- `npm run fleet:dashboard -- --dry-run` exits 1 with `ENOENT` for
  `operations/fleet/dashboard.svg` and does not modify files.
- `update-dashboard.cjs` only performs regex replacements on an existing SVG;
  it cannot create the missing template.
- `operations/fleet/README.md` records that `dashboard.svg` and `DASHBOARD.md`
  are deliberately absent and untracked.
- The active fleet instruction and skill still route every fleet-status run
  through the failing updater and a nonexistent manual Markdown reconciliation.
- The updater entered in the 2026-07-27 predecessor port without its subject;
  no test or release process depends on its output.

## Alternatives and Skeptic Check

**H1: Author a new SVG and Markdown dashboard.** This would restore the
historical workflow, but it first needs an approved reader, publication
surface, tracked artifact policy, and rendering contract. None exists today.

**H2: Retire the updater and preserve the read-only inventory/enrichment
workflow.** This removes a route that always fails while retaining the actual
fleet evidence: local inventory, optional GitHub enrichment, and a session
status report.

The proposal selects H2. The serious skeptic concern is that a local visual
dashboard may become useful for a release decision. That is a new capability
proposal, not evidence that an uninstantiable updater should remain active.

## Proposed Decision

Retire `scripts/update-dashboard.cjs` and the `fleet:dashboard` command.
Remove the impossible SVG/Markdown stages from the active fleet instruction,
skill, duty inventory, and fleet README. Retain local inventory, optional
GitHub enrichment, and session reporting as the fleet-visibility workflow.

Historical records continue to describe the former defect and are not edited.

## Prior and Counterfactual Audit

The prior that a dashboard is a required fleet capability comes from the
predecessor workflow, not a current Steward output or reader need. The current
repository has no template, no generated artifact, and no successful run to
support that prior.

This decision is wrong if a tracked template or an approved audience-specific
fleet reporting requirement exists and the updater can render it without
inventing data or silently changing the existing inventory contract.

## Exact Implementation Scope

After explicit approval, change only:

- Delete `scripts/update-dashboard.cjs`.
- Update `package.json` to remove `fleet:dashboard`.
- Update `operations/duties.md`,
  `.github/instructions/fleet-status.instructions.md`,
  `.github/skills/fleet-status/SKILL.md`, and `operations/fleet/README.md` to
  remove the retired dashboard workflow while preserving inventory, enrichment,
  read-only heirs, and local-only limits.
- Update `TODO.md` to retire this decision item.
- Update this ADR and `decisions/README.md` to record approval and acceptance.
- Update `operations/ledgers/curation-log.md` and `HANDOFF.md` after
  implementation with the outcome and validation evidence.

Out of scope: creating SVG/Markdown dashboards, changing fleet inventory or
enrichment behavior, heir repositories, the Mall, ONE, historical records,
commits, pushes, and publication.

## Approval

Fabio approved this exact scope on 2026-09-19. This approval authorizes only
the listed retirement, active-record updates, and this decision's status update.

## Acceptance Checks

- `npm run qa`
- `node scripts/coherence-check.cjs`
- `git diff --check`
- `get_errors` for every changed file
- A tracked-file search confirms no live reference to `update-dashboard.cjs`,
  `fleet:dashboard`, `dashboard.svg`, or `DASHBOARD.md` remains outside
  historical evidence and this ADR.

## Rollback

Restore the script, package command, routing, README description, backlog
entry, decision status, continuity record, and ledger row as one unit. A future
dashboard renderer must use a separate approved proposal.

## Would Revise If

A tracked dashboard template and an approved reporting audience exist, or a
fleet-release decision requires a visual artifact that the retained
inventory/enrichment/status-report workflow cannot express.