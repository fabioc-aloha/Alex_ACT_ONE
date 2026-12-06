# ADR-020: Check the Agency External-Plugin Baseline

**Status**: Accepted
**Date**: 2026-09-19
**Severity**: behaviour
**Decision-maker**: Fabio Correa

## Problem

Add a separately invoked check for the historical Agency external-plugin
baseline without making local Steward QA depend on network access or silently
accepting the wrong GitHub account.

## Evidence

- The backlog's "ten external plugins" names no source in current Steward or
  ONE files, so the check could not previously be specified safely.
- The installed Agency manifest identifies
  `agency-microsoft/playground` at `catalogs/agency/plugins` as the source.
- GitHub CLI, switched to `fabioc_microsoft`, can read that catalog. At commit
  `e9ae471f7170e15165995d23a3dad06854bc2940` (2026-09-04), it contained:
  `agency-gh-app-canvas-development`, `agency-gh-app-extensions`,
  `alert-aggregator`, `feature-request-portal`, `hyperv-replica-advisor`,
  `kusto-canvas`, `loop-me`, `marketplace-stats`, `plugin-telemetry`, and
  `session-manager`.
- The current catalog contains those ten plus `deploy-preview`,
  `provision-sandbox`, `scaffold-feature`, and `speckit-bridge`. Additions are
  scope change, not evidence that the ten-item historical baseline is broken.
- The historical note mentions a "Fabric drift" but preserves no plugin ID,
  expected field, or failing value. A checker must not claim to reproduce that
  unspecified assertion.

## Alternatives and Skeptic Check

**H1: Treat the current fourteen-item catalog as the checker baseline.** This
would quietly rewrite the backlog's defined scope and make future catalog
additions fail a Steward check without an adoption decision.

**H2: Pin the recovered ten-item historical baseline and report extra current
entries separately.** This preserves the stated task while making catalog
expansion visible for human review.

The proposal selects H2. The serious skeptic concern is that the original ten
were an accidental snapshot rather than an intentional contract. The explicit
backlog wording and its same-day Agency catalog provide the strongest available
evidence, but a source naming the Fabric field could still overturn this choice.

## Proposed Decision

Create `qa:one-external` as an opt-in network check. It will use `gh api` to
verify authenticated access to `agency-microsoft/playground`, load the current
Agency plugin directory, and verify that every pinned baseline plugin still has
a parseable plugin manifest whose name matches its pinned identity.

The check exits distinctly when the catalog is inaccessible, names the GitHub
account boundary, fails for a missing or malformed baseline plugin, and reports
unbaselined additions without failing. It is not added to `npm run qa`.

## Prior and Counterfactual Audit

The earlier assumption that the installed plugin list represented the external
set was false: it has five external installations, while the historical Agency
catalog had ten. The source catalog, not local installation state, defines this
check.

This proposal is wrong if a preserved source identifies a different ten-plugin
set, or specifies a Fabric field that the proposed identity/manifest check would
not cover.

## Exact Implementation Scope

After explicit approval, change only:

- Create `scripts/agency-external-plugins.json` with the source repository,
  historical commit, and ten pinned plugin identities.
- Create `scripts/check-one-external.cjs` with explicit GitHub CLI access,
  baseline, manifest, and unbaselined-addition diagnostics.
- Create `scripts/test/test-one-external.cjs` using a fake GitHub CLI response;
  cover clean, inaccessible, missing, malformed, renamed, and added-plugin
  cases without network access.
- Update `package.json` with `qa:one-external`; keep it out of `npm run qa`.
- Update `TODO.md`, this ADR, `decisions/README.md`,
  `operations/ledgers/curation-log.md`, `HANDOFF.md`, and `CHANGELOG.md` only
  after implementation and validation.

Out of scope: modifying Agency, its marketplace catalog, installed plugins,
GitHub account configuration, ONE, Mall, the four unbaselined additions, any
Fabric-specific assertion, commits, pushes, and publication.

## Approval

Fabio approved this exact scope on 2026-09-19. This approval authorizes only
the listed checker, baseline, tests, records, and this decision's status update.

## Acceptance Checks

- `node --test scripts/test/test-one-external.cjs`
- `npm run qa`
- `npm run qa:one-external` under `fabioc_microsoft`
- `node scripts/coherence-check.cjs`
- `get_errors` for every changed file
- `git diff --check`

## Rollback

Remove the check, baseline configuration, test, package script, and associated
records as one unit. The Agency catalog and installed-account state are never
mutated.

## Would Revise If

The Agency source becomes publicly queryable without account distinction, a
source identifies a different historical inventory, or preserved Fabric-drift
evidence names a field this check must validate.