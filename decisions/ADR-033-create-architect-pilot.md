# ADR-033: Create Architect as a documentation-first pilot

**Status:** Accepted and implemented for documentation-only scaffolding \
**Date:** 2026-10-19 \
**Decision-maker:** Repository owner \
**Severity:** Constitutional

## Problem and authority

Create a new local `Alex_ACT_ONE_Architect` repository that owns the pilot's
plans and meta-architecture, while Steward retains only its maintainer
responsibility, decision evidence, and pointers.

The user requested this named repository and documentation split, then
explicitly selected **Approve the exact scope in ADR-033** on 2026-10-19.
That approval covers the exact files, local Git initialization, verified
assessment transfer, Steward responsibility amendment, and ownership copy
listed below. It does not authorize pilot execution or runtime implementation.

This record is the approval source for the documentation-only scaffold.
Implementation evidence is recorded separately after the checks run.

## Evidence and current state

- `C:\Development\Alex_ACT_ONE_Architect` does not exist, checked on
  2026-10-19 before proposing the scaffold.
- Steward's only working-tree addition before this proposal is the
  [adoption assessment](https://github.com/fabioc-aloha/Alex_ACT_ONE_Steward/blob/main/docs/evaluations/arch-pursuit-internal-project-adoption.md).
  It currently contains the project evaluation, proposed model, and pilot plan.
- [ADR-001](ADR-001-scope-and-inheritance.md),
  [duties](https://github.com/fabioc-aloha/Alex_ACT_ONE_Steward/blob/main/operations/duties.md), [AGENTS](https://github.com/fabioc-aloha/Alex_ACT_ONE_Steward/blob/main/AGENTS.md), and the
  [instruction floor](https://github.com/fabioc-aloha/Alex_ACT_ONE_Steward/blob/main/.github/copilot-instructions.md) do not yet establish
  Architect maintenance as a Steward responsibility.
- The trusted installed ONE analyzer assessed Steward before this proposal:
  no findings, with identical before/after hashes and
  `immutability.preserved: true`. This is structural evidence, not proof
  that the new governance boundary is correct.
- The assessment's ISD source evidence remains tied to the recorded source
  commit. This proposal does not claim a new source audit.

## Decision

1. Initialize a local Git repository on `main` at
   `C:\Development\Alex_ACT_ONE_Architect`, without a commit, remote,
   publication, package, installed capability, or dependency.
2. Scaffold documentation only: project orientation, proposed meta-architecture,
   staged pilot plan, scope decision, assessment evidence, and minimal
   project-owned continuity.
3. Make Architect authoritative for project plans, architecture, backlog,
   pilot acceptance, and future implementation decisions.
4. Add a narrow Steward responsibility for maintainer oversight: ownership,
   provenance, adoption decisions, documentation custody, and reporting.
   This amends ADR-001 only for that responsibility; it does not revive
   constellation management or grant automatic sibling-write authority.
5. Transfer the full assessment into Architect after proving byte-for-byte
   custody. Keep only a maintainer pointer at the original Steward path.
6. Keep future implementation, trial execution, integrations, runtime skills,
   packaging, installations, and distribution behind separate approval.

Architect is an authoring/pilot project, not a newly installed adopter or a
shipped plugin. Steward may not mutate it as a fleet target. Any future sibling
edit still requires the named repository and exact files.

## Exact Architect scope

All paths below are relative to
`C:\Development\Alex_ACT_ONE_Architect`. The table records the approved
delivery inventory; no additional scaffold surfaces were created.

| File or metadata | Diagnosis and proposed content |
| --- | --- |
| `.git\` | Initialize local Git metadata only; no commit, remote, hooks, publication, or global Git configuration. |
| `README.md` | New project entry point with documentation-only status, purpose, ownership, navigation, and unapproved next stages. |
| `AGENTS.md` | Minimal project guidance based on the user's documentation-only request; exact proposed contract below. No runtime rules or new skills. |
| `HANDOFF.md` | Current scaffold state, verification, blockers, and next decision; not a project history or duplicate backlog. |
| `TODO.md` | Authoritative open project work: baseline discovery, owners/budget/permissions, contract design, and later gated pilot stages. |
| `CHANGELOG.md` | Record the documentation scaffold and custody evidence only after validation; no claim that the pilot has run. |
| `docs/architecture/META-ARCHITECTURE.md` | Proposed architecture of the reusable capability: domain model, procedure ownership, authority/evidence separation, team views, existing-system boundaries, and deferred tooling. |
| `docs/plans/PILOT-PLAN.md` | Live staged plan, first end-to-end workflow, entry/exit criteria, unchanged proposed evaluation thresholds, rollback, and explicit execution holds. |
| `docs/decisions/ADR-001-project-scope-and-boundaries.md` | Record accepted scaffold/custody scope separately from proposed design and unapproved implementation. |
| `docs/research/isd-adoption-assessment.md` | Preserve the complete assessment first; then label it historical evidence and route current architecture/planning to the live project documents. Retain all findings, evidence entries, and source provenance. |

No editor settings, platform adapters, episodic memory, package manifest,
license grant, CI workflow, skill, prompt, agent worker, MCP configuration,
application source, or generated sample deliverable is included.

## Exact Steward scope

All paths below are relative to `C:\Development\Alex_ACT_ONE_Steward`.

| File | Prior state and proposed change |
| --- | --- |
| `decisions/ADR-033-create-architect-pilot.md` | This decision records approval, delivered scope, validation, and remaining holds. |
| `decisions/README.md` | Existing decision register. Add this decision and the narrow maintenance scope; do not reconstruct unrelated missing historical index entries. |
| `operations/architect-maintenance.md` | New maintainer-only responsibility: custody, provenance, decision/reporting duties, approval boundaries, and links to Architect-owned documents. No duplicate project plan or architecture. |
| `operations/duties.md` | Existing duty definitions. Add Architect maintenance with observable outputs/failure conditions and link this scope amendment; remove the hardcoded duty count from its title. |
| `AGENTS.md` | Existing quick start. Add the maintenance responsibility and routing links while preserving all current authority, fleet, runtime, and continuity boundaries. |
| `.github/copilot-instructions.md` | Existing ownership floor. Add the narrow maintainer role and Architect's ownership of its project documentation; preserve exact-file sibling authorization. |
| `README.md` | Existing ownership overview. Add the maintainer responsibility and link it; clarify that Architect's project documentation is not owned here. Leave unrelated historical status evidence unchanged. |
| `docs/evaluations/arch-pursuit-internal-project-adoption.md` | Current full assessment. After custody checks, replace it with a short relocation/maintainer pointer and no duplicate project design or plan. |
| `TODO.md` | Existing Steward backlog. Add only the maintenance follow-up/Architect pointer, not Architect's project tasks. Preserve all existing open work. |
| `HANDOFF.md` | Existing restart state. Add the new repository/pointer and current scaffold-only boundary; preserve the earlier browser and coherence blockers as earlier evidence. |
| `CHANGELOG.md` | Existing internal history. Record this ownership/scaffold outcome and verification, not the Architect project narrative. |
| `operations/ledgers/curation-log.md` | Existing curation/governance evidence. Add the approved constitutional scope/custody decision after implementation and checks. Do not edit the framework-only Brain QA changelog. |

The original ADR-001 and historical ledger entries remain unchanged. The new
decision explicitly owns the scope amendment.

## Approved Architect guidance

The source for this new contract is the user's current request: a local,
documentation-only pilot with its project documents owned by Architect and
only maintenance documentation in Steward.

```markdown
# Repository guidance

Alex ACT ONE Architect is a documentation-first pilot for internal Microsoft
architecture and project practices. It is not an implemented runtime or plugin.

## Start here

- Read README.md for purpose and document ownership.
- Read HANDOFF.md for restart-critical state and TODO.md for open work.
- Use docs/architecture/META-ARCHITECTURE.md for the proposed design.
- Use docs/plans/PILOT-PLAN.md for the current staged plan and acceptance gates.
- Treat docs/research/isd-adoption-assessment.md as historical evidence, not
  the live plan or proof of internal-policy approval.

## Boundaries

- Work is documentation-only until implementation is explicitly approved.
- Use existing approved ACT capabilities; do not duplicate runtime skills here.
- Do not install dependencies, configure tools, run trials, copy ISD payloads,
  or publish artifacts without the corresponding approval and reuse rights.
- Keep project plans, architecture, tasks, and execution evidence here.
  Steward owns only its maintainer oversight and governance records.
- Cross-repository changes require approval naming the repository and files.
- Do not commit, push, delete, or perform destructive actions without approval.
- Do not store secrets, customer material, personal data, or protected corporate
  templates in this scaffold.

## Validation

Check Git status before editing. Validate changed Markdown links and diagnostics.
Report saved artifacts, checks, unresolved gaps, and approval states separately.
Passing documentation checks does not establish runnable or approved capabilities.
```

The delivered guidance uses relative Markdown links for its existing-file
references. No instruction precedence or runtime identity is redefined.

### Preservation and scenario receipt

Retained invariants: documentation-only scope, Architect project ownership,
Steward maintenance-only ownership, separate reuse/implementation authority,
no automatic sibling writes, no commit/publication, and evidence-bounded
completion. No source procedure is compressed or removed to create this
contract; the full assessment is preserved independently.

Scenario checks for the proposed contract:

- A request to refine the pilot model routes to Architect's design and plan,
  not to a second canonical copy in Steward.
- A request to run a pilot or install a skill remains blocked pending its
  separate authority; a documentation scaffold is not executable approval.
- A future Steward maintenance review remains read-only against Architect
  unless exact sibling files are approved.

## Approved audience copy

Audience: internal Microsoft architects, engineering leads, PMs, and project
maintainers. Domain vocabulary remains in scope as technical vocabulary, not
as a language defect.

Approved Architect README opening:

```markdown
# Alex ACT ONE Architect

A documentation-first pilot for architecture and project practices used by
internal Microsoft teams. The project connects requirements and design
decisions to delivery evidence and operational ownership.

Only plans, proposed architecture, and assessment evidence are scaffolded.
No runtime capabilities are implemented, installed, or validated.
```

No supported language changes were proposed to that draft. Delivered
navigation links the exact project documents listed above.

The approved Steward ownership-introduction change was:

| Element | Current | Proposed | Why |
| --- | --- | --- | --- |
| Ownership introduction | Governance for Alex ACT ONE, the Plugin Mall, the ACT framework, and the adopter fleet. | Governance for Alex ACT ONE, the Plugin Mall, the ACT framework, and the adopter fleet, plus maintainer oversight of Alex ACT ONE Architect. Architect owns its project plans and architecture. | `[ambiguity]` Distinguishes maintenance oversight from project-document ownership. |

The user's exact-scope approval included this copy row.

## ACT pass and alternatives

| Step | Result |
| --- | --- |
| Materiality | High: the change adds a durable Steward responsibility and introduces a sibling documentation/authority boundary. |
| Hypothesis | A separate, documentation-only Architect repository gives the pilot a clear home without turning Steward into its implementation surface. |
| Alternatives | Keep project documents in Steward to avoid fragmentation; or initialize a full plugin scaffold to prepare for distribution. The first conflicts with requested ownership, and the second presumes unapproved implementation and packaging. |
| Disconfirmers | The new documents duplicate competing authorities, the assessment loses evidence during transfer, or basic navigation requires an unapproved service/runtime. Any of these blocks completion. |
| Audit priors | Reusing ONE does not require installing it or modifying its source. A new repository name does not establish a new plugin, adoption success, internal-policy approval, or source reuse permission. |
| Severity | Scope and instruction edits are constitutional. Local Git initialization and new documents are reversible, but lost custody and inherited authority could be hard to detect. |
| Commit | Going with the documentation-only ownership split under the recorded approval. Would revise if the user changes the implementation home or custody/authority checks show that the split cannot remain clear. No Git commit is authorized. |

Strongest objection: the split adds cross-repository navigation before the
pilot proves useful. The response is a small self-contained project document
set, a single maintainer entry in Steward, and no central service or runtime.
If maintaining two project plans is necessary to make it work, the boundary
has failed.

## Implementation and validation contract

1. Obtain exact-file approval, including local Git initialization, the
   assessment transfer, the new Steward responsibility, and any accepted copy.
2. Recheck both worktrees/destination immediately before writes. Stop on
   unexpected destination contents or conflicting changes.
3. Capture the current assessment's hash; copy it to the named Architect
   destination without changing bytes. Check hash equality, all evidence
   entries/findings, and all relative citations before replacing Steward's
   source with a pointer. A failed copy or preservation check blocks pruning.
4. Create the approved project documentation and minimal guidance. Label the
   architecture and trial thresholds proposed; record scaffold approval
   separately from future execution decisions.
5. Add only the approved Steward ownership routes and maintainer record.
   Preserve earlier backlog/history and source evidence.
6. Run `npm run qa` in Steward. Run the applicable read-only coherence check
   against explicitly selected siblings; report the existing research-citation
   false positive rather than suppressing it or claiming a clean exit.
7. Run the trusted installed analyzer against each changed brain root, with
   outputs outside both repositories. Require immutability, classify every
   finding, and check the actual changed-file diagnostics.
8. Check every new/changed local Markdown link, document ownership routes,
   assessment preservation, and absence of unapproved payload/tooling files.
   Review the two representative authority scenarios above.
9. Prove that Architect has a local `main` branch, no commits, and no remotes;
   report both repositories' exact working-tree state. Do not stage or commit.
10. Record actual checks, failures, approval, and custody evidence in this
    decision and the applicable Steward reporting surfaces.

## Implementation evidence

- Created the approved Architect repository on local `main`; its exact
  non-Git inventory is the approved Markdown document set. Git-state checks
  found no commits/refs or remotes. No source payload, package, dependency,
  tool configuration, or executable capability was added.
- Ran the installed bootstrap tool in preview mode only (`apply: false`).
  Its optional settings, adapters, episodic scaffold, and ignore changes were
  not applied because they were outside the approved documentation scope.
- Copied the full assessment before changing its Steward location. Both
  copies matched 58,272 bytes and SHA-256
  `f7cf72809be4ea7cc8fdc73702f3743cdbb50669906b8cd824bb263d9205899d`.
  After adding the delimited historical annotation, removing only that
  annotation reproduced the exact original hash. All findings and evidence
  entries remained intact.
- The live project architecture, plan, tasks, and continuity belong to
  Architect. Steward's original assessment path now contains only a
  maintainer/relocation pointer. Original source citations still resolve
  from the receiving research directory.
- Structural analysis initially rejected a direct sibling link in Steward's
  active guidance as `path-escape`. Routed that entry through the approved
  local maintenance index instead. Reassessment returned no findings and
  preserved hashes on both roots. No analyzer suppression or rule change.
- Steward `npm run qa` passed 120/120 tests with no skips. Changed-file
  diagnostics and explicit document/custody/Git checks passed. Those checks
  concern the scaffold and its boundaries, not runtime or pilot efficacy.
- Read-only `qa:coherence`, using explicitly selected ONE and Mall roots,
  returned the existing Muse research-citation hard flag in ADR-027:
  one hard, zero soft. Branch soundness and publication parity reported no
  findings. The prior classification is in
  [ADR-029](ADR-029-publish-one-humanizer-release.md); this was not a clean
  coherence exit and no checker/configuration change or release is included.
- Source reuse rights, participating projects, owners, budget, policy mapping,
  implementation files, trial execution, distribution, and publication remain
  separate decisions. No approval was inferred from document validation.

## Rollback

Before replacing the Steward assessment, keep its complete verified bytes at
the destination. If a later migration edit fails, restore the source from the
verified copy before any project cleanup, with the required authorization.

Rollback is per named file and preserves pre-existing work. Do not recursively
delete either repository root or remove Git metadata as automatic cleanup.
Any deletion, commit, remote creation, or publication needs separate approval.

## Would revise if

- Architect becomes a shipped runtime/plugin rather than a documentation pilot.
- Steward accumulates a second live project plan, architecture, or backlog.
- A maintainer instruction is interpreted as automatic sibling-edit authority.
- The receiving project cannot navigate its own plans without Steward-specific
  tools, credentials, or installed source payloads.
- Assessment evidence or an existing Steward obligation is lost in the split.
