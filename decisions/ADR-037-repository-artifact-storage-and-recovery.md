# ADR-037: Repository artifact storage and historical recovery

**Status:** Accepted; source synchronization separately authorized
**Date:** 2026-11-08
**Severity:** Behaviour

## Scope

Add repository-owned artifact storage guidance to `AGENTS.md`, preserving
Steward's governance and sibling-write boundaries. Recover Steward's own
session-only reports, verification helpers, and supporting evidence under
`operations/evidence/session-recovery/2026-11-08/`, with an index and manifest.
Record implementation evidence in
`operations/ledgers/curation-log.md`.

This proposal does not change the ACT canon, install runtime capabilities,
execute recovered helpers, mutate the fleet, or authorize commits or publication.

## Alternatives and risk

Relying solely on the activated user instruction is smaller, but does not
preserve historical files or portable guidance in a fresh clone.
Bulk-copying session folders would preserve more bytes but would also import
disposable clones, runtime packages, secrets, and unrelated evidence.

Prefer a reviewed, hash-verified recovery of project artifacts. Historical
helpers remain evidence, not newly approved executable capabilities.
Preserve originals and existing work; never overwrite a current source file.
Exclude credentials, raw runtime events, caches, and unapproved personal data.

## Verification and rollback

Verify original/recovered hashes, declared redactions, containment, links,
ignore state, and actual local Git state. Run Steward's existing `npm run qa`
after the guidance change. Scope completion to the reviewed file inventory.

Rollback can remove only the newly created recovery outputs and the scoped
guidance addition after approval. The original session files remain untouched.
Approval of this proposal is required before changing Steward's guidance.

## Approval

On 2026-11-08 the user explicitly approved the scoped local guidance and
artifact recovery, including the named Steward files and evidence directory.
Other repositories remain under their own separately reviewed boundaries.
No commit, push, deployment, or publication was approved.

On 2026-11-08 the user subsequently requested synchronizing each repository
with its remote. This authorizes committing and pushing the scoped source
recovery and guidance changes, following required repository policies without
force-push or bypass. It does not authorize unrelated edits, runtime activation,
production deployment, or another release.
