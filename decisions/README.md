# Decision Register

Decision records for Alex ACT ONE, the Plugin Mall, the ACT framework, and the
adopter fleet, plus Architect maintainer oversight.

ADR-001 to ADR-038 were copied from Alex_ACT_ONE_Steward on 2026-12-06, when
Steward was retired and this repository became the decision home
([ADR-039](ADR-039-retire-steward.md)). Steward is archived on GitHub and
keeps the frozen originals as provenance. New records are written here.
Relative links inside the copied records that pointed at Steward-only files
were rewritten to the archived Steward URLs at migration, and links to files
copied here were repointed to their new locations; record texts are
otherwise unchanged.

## Register

| ADR | Title | Status | Falsifier |
| --- | --- | --- | --- |
| [ADR-001](ADR-001-scope-and-inheritance.md) | Scope and inheritance | Accepted, amended 2026-09-07 | Observable conditions only |
| [ADR-002](ADR-002-retire-promotion-pipeline.md) | Retire the Mall-to-product promotion pipeline | Accepted | Observable conditions only |
| [ADR-003](ADR-003-prove-every-check.md) | Prove every check as it is written | Accepted | Observable conditions only |
| [ADR-004](ADR-004-drop-scheduled-review.md) | Drop scheduled review | Accepted | Observable conditions only |
| [ADR-005](ADR-005-keep-one-agent.md) | Keep one agent, retire two | Accepted | Observable conditions only |
| [ADR-006](ADR-006-retire-creator-review-skills.md) | Retire the creator and review skills, rely on compile-brain | Accepted | Observable conditions only |
| [ADR-007](ADR-007-consolidate-audit-layer.md) | Consolidate the audit layer | Accepted | Observable conditions only |
| [ADR-008](ADR-008-adopt-store-assessment.md) | Adopt store assessment as duty 6's admission gate | Accepted | Observable conditions only |
| [ADR-009](ADR-009-agent-session-quick-start.md) | Session quick start and instruction floor | Accepted | Observable conditions only |
| [ADR-010](ADR-010-retire-parity-check.md) | Retire the ONE-vs-constellation parity check | Accepted | Observable conditions only |
| [ADR-011](ADR-011-adopt-ai-wars-copywriter-improvements.md) | Adopt AI Wars Copywriter improvements | Accepted | Observable conditions only |
| [ADR-012](ADR-012-adopt-mcp-builder.md) | Do not adopt mcp-builder into Alex ACT ONE | Rejected | Observable conditions only |
| [ADR-013](ADR-013-adopt-evaluate-before-adopting.md) | Adopt an evaluate-before-adopting skill | Accepted | Observable conditions only |
| [ADR-014](ADR-014-meditation-continuity-cleanup.md) | Capability-first meditation and four-record continuity | Accepted, amended 2026-09-18 | Unneeded skills, lost work, episodic writes, or unauthorized sharing |
| [ADR-015](ADR-015-repair-one-skill-activation.md) | Repair ONE skill activation contracts | Accepted | Missing executables, false absence, unsafe scaffolding, or missed task state |
| [ADR-016](ADR-016-rescued-file-custody.md) | Custody of rescued constellation files | Accepted | Content loss, sensitive disclosure, or unverifiable remote custody |
| [ADR-017](ADR-017-secret-free-steward-ci.md) | Secret-free Steward CI | Delivered and hosted-verified 2026-09-18 | Live dependency required, failed or skipped matrix job, or wrong commit verified |
| [ADR-018](ADR-018-reporting-scope-for-runtime-code.md) | Reporting scope for runtime code | Accepted | An independently shipped runtime change lacks an owning report |
| [ADR-019](ADR-019-retire-uninstantiable-fleet-dashboard.md) | Retire the uninstantiable fleet dashboard | Accepted | A tracked template and approved reporting audience need a dashboard |
| [ADR-020](ADR-020-check-agency-external-plugin-baseline.md) | Check the Agency external-plugin baseline | Accepted | A different source inventory or Fabric-field assertion emerges |
| [ADR-021](ADR-021-gate-shared-continuity-migration.md) | Retire shared continuity | Accepted | The owner restores shared continuity as a product requirement |
| [ADR-022](ADR-022-retire-single-activation-mechanism.md) | Add a host activation readiness coordinator | Accepted | A host-level shared activation contract exists |
| [ADR-023](ADR-023-classify-public-legacy-listings-before-withdrawal.md) | Classify public legacy listings before withdrawal | Accepted | A supported Mall withdrawal mechanism, replacement, or public-user obligation changes a listing's classification |
| [ADR-024](ADR-024-retain-ai-operations-as-independent-plugin.md) | Retain AI Operations as an independent plugin | Accepted | The owner retires AI Operations, selects a successor, or makes provider operations a ONE default |
| [ADR-033](ADR-033-create-architect-pilot.md) | Create Architect as a documentation-first pilot | Accepted; documentation scaffold delivered | Duplicated live project docs, lost custody, or implied sibling-write authority |
| [ADR-034](ADR-034-refresh-one-release-and-mall-guidance.md) | Refresh ONE release state and retain Mall installation | Accepted; local documentation implemented, external validation blockers recorded | Final release or Mall pin changes, authoritative direct-install policy changes, or an unsupported status claim |
| [ADR-035](ADR-035-repair-one-adversarial-findings.md) | Repair ONE v0.9.0 adversarial findings | Accepted; local repairs implemented and validated | A diagnosis is disproved, regression occurs, or repair exceeds the approved files and authority |
| [ADR-036](ADR-036-strengthen-steward-test-harness.md) | Strengthen the Steward test harness | Accepted; implementation in progress | Observable conditions only |
| [ADR-037](ADR-037-repository-artifact-storage-and-recovery.md) | Repository artifact storage and historical recovery | Accepted; source synchronization separately authorized | Observable conditions only |
| [ADR-038](ADR-038-runtime-behavior-validation.md) | Add Runtime Behavior Validation to Steward Duties | Proposed | Observable conditions only |
| [ADR-039](ADR-039-retire-steward.md) | Retire Alex_ACT_ONE_Steward and move decisions into Alex_ACT_ONE | Accepted | A second maintainer needs a neutral governance home, an audit requires independently held records, or a cold-surface handover fails for lack of this register |
| [ADR-040](ADR-040-agent-plugins-1-manifest-and-name-based-routes.md) | Adopt the Agent Plugins 1.0 manifest and name-based skill routes | Proposed | A live install test shows prompts or MCP registration regress under the 1.0 format, or a host requires resolvable file routes again |
| [ADR-041](ADR-041-vendor-shared-modules-into-skills.md) | Vendor shared runtime modules into the skills that use them | Proposed | A host gains per-skill dependency declarations, or sync failures show the duplication cost exceeds the value |

## What earns a record

Per this repository's authority rules in [AGENTS.md](../AGENTS.md), any
change that establishes a rule outliving its immediate task gets a record here
before implementation.

A record is also required when a decision reverses an earlier one. ADR-001
reversed the predecessor's assessment that duty 4 mostly dissolved and duty 7
shrank sharply. A reversal with no record is how a false statement survives.

## Relationship to the predecessor

`Alex_ACT_Steward` holds 45 decision records covering the six-plugin
constellation. This repository does not inherit them and does not link into their
paths. Where one of those obligations still applies, it is restated here as a
current decision with current evidence, and the predecessor is named in prose so
the origin stays traceable.

## Required sections

Every record carries status, date, decision-maker, context, decision, and a
"Would revise if" clause naming an observable condition. A decision that cannot
be falsified is a preference, and preferences do not need records.

Records do not carry calendar review dates. Per
[ADR-004](ADR-004-drop-scheduled-review.md), a date states when to look rather
than what would prove the decision wrong.
