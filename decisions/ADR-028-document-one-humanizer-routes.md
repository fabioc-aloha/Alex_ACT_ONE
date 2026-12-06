# ADR-028: Document ONE Humanizer Routes and Source Gate

**Status:** Accepted and implemented
**Date:** 2026-10-16
**Decision-maker:** Fabio Correa
**Severity:** Behaviour

## Problem and Evidence

The user wants Alex ACT ONE's documentation and README to explain the
humanizer work. The canonical skill now offers a read-only AI-tell audit,
the established rewrite and approval-gated Copywriter Mode, protection for
project-owned terminology, and a manual Wikipedia source comparison every
30 days and before a humanizer release. The current ONE README lists
`humanizer` only as a humanizing skill in its generated table; it gives no
examples of how to choose its modes. ONE has no `docs/` tree. Its release
checklist does not name the source comparison, so the skill's pre-release
requirement could be missed by a release operator.

The skill behavior was approved and recorded under
[ADR-026](ADR-026-recheck-humanizer-source-monthly.md) and
[ADR-027](ADR-027-adapt-muse-writing-audit-to-one.md). The current ONE worktree
has only the authorized `skills/humanizer/SKILL.md` edit. The README's skill
table is generated and checked from skill metadata; do not hand-edit its rows
or change the skill description to solve a documentation gap.

## Decision

Edit exactly two canonical ONE files after exact-file approval:

1. `Alex_ACT_ONE/README.md`: add a short reader-facing section outside the
   generated table, with concrete prompts for findings-only audit, rewrite,
   and named-audience copy review. Name the different write/approval
   boundaries, protected project vocabulary, and the caution that style cues
   do not establish authorship. Do not imply an audit edits files or that
   a monthly background job exists.
2. `Alex_ACT_ONE/RELEASE-CHECKLIST.md`: add a bounded pre-release step when
   the humanizer changes. Compare the current Wikipedia guide with the skill
   before release, check the last/next source review dates, record either
   updates or a no-change comparison, and stop rather than claiming a current
   comparison when the source is unavailable. Keep this as a source-freshness
   check, not an automated judgment of prose quality.

Do not create a new guide in a directory ONE does not have. Keep the
README's existing hero and generated table intact; re-number later release
steps without changing their procedures.

## Alternatives and Skeptic Check

**README only:** shortest edit, but the maintainer who needs the pre-release
gate would have to discover it in the skill; fails the requested documentation
continuity. **New `docs/humanizer.md`:** a more detailed tutorial duplicates
the skill and introduces a new docs tree and another drift surface for three
short mode distinctions. The current README and release checklist own these
reader and maintainer paths.

Counterfactual: if release guidance already clearly requires a live source
comparison, an additional step is redundant; inspection found no such step.
Skeptic check: the checklist currently excludes subjective content quality.
This step is not an assertion that the prose is good; it only verifies a
dated external dependency the skill itself already requires. If the README
table generator rewrites the proposed section, relocate it outside the
generated markers.

## Scope, Risk, Rollback, and Checks

- **Proposal:** `decisions/ADR-028-document-one-humanizer-routes.md` in
  Steward. Implementation targets, and no other sibling files:
  `Alex_ACT_ONE/README.md` and `Alex_ACT_ONE/RELEASE-CHECKLIST.md`.
- **Post-implementation record:** `operations/ledgers/curation-log.md` in
  Steward.
- **Out of scope:** editing the skill, generated table, Muse, Mall, installed
  copy, tests or metadata, publishing, committing, or pushing.
- **Risk:** a README promise could outrun actual skill behavior, or the
  checklist could imply unattended freshness. Compare every claim against
  the current skill; document the manual and conditional boundaries.
- **Rollback:** revert only the two approved ONE documentation sections.
- **Checks:** ONE `node --test`; Steward `npm run qa:one` (including README
  parity and links) and `npm run qa`; changed-file diagnostics and
  `git diff --check`. Read the exact rendered Markdown sections and confirm
  three prompts route to the skill's three documented outcomes. The
  documentation tests show consistency, not host invocation.

## Approval Record

On 2026-10-16, Fabio approved the two exact canonical ONE files,
`Alex_ACT_ONE/README.md` and `Alex_ACT_ONE/RELEASE-CHECKLIST.md`, including
the proposed reader-facing wording for the README. No change to the skill,
another sibling file, or a commit/push was authorized by this approval.
After the published `v0.3.6` tag was checked and found to lack the audit-only
and house-terminology routes, Fabio also approved a source-checkout notice in
that README section and a linked release-time reminder in the checklist.

## Implementation Evidence

The README now shows three short request examples outside its generated skill
table: read-only AI-tell audit, AI-tell rewrite, and named-audience copy
proposals that wait for approval. It links to the canonical humanizer and
keeps project vocabulary and the non-authorship boundary explicit. The
reader-facing audience is a new adopter; the existing hero was retained, and
the new section's ambiguity and its source-versus-release qualification were
proposed and approved before application. The tag inspection established that
the published `v0.3.6` skill lacks the new audit route, so the README labels
it as available only in the source checkout pending a later release.

The release checklist now gates humanizer releases on a manual comparison
against the current Wikipedia guide and carries a reminder to update the
source-checkout notice when the routes ship. Its prior release and installation
steps are preserved, renumbered as needed. This source-freshness check does
not claim automatic scheduling or guarantee content quality.

Validation correction on 2026-10-16: the earlier ONE 120/120 claim was
misattributed from Steward's suite. The explicit ONE release run passed
83 tests with 4 runtime-dependent skips out of 87; ADR-029 records the
subsequent fresh-clone and provisioned-runtime checks. Steward `npm run qa:one`
passed links (269 checked, 0 findings), semantic checks (0 problems, 0
warnings), runtime resolution and README parity. The changed documentation
had no diagnostics errors, and `git diff --check` passed. These are
working-tree checks, not a fresh-clone release or host behavior test.
