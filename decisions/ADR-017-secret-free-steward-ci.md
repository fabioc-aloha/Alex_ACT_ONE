# ADR-017: Secret-Free Steward CI

**Status**: Implemented locally; delivery approved and in progress \
**Date**: 2026-09-18 \
**Severity**: behaviour

The user explicitly approved the exact implementation scope below on
2026-09-18, then separately approved the
[delivery authorization](#delivery-authorization) for ADR-014, ADR-015, and
ADR-017. That authorization governs delivery; unrelated backlog changes remain
outside scope.

## Goal

Run Steward's existing local QA automatically for repository changes without
requiring live sibling repositories, user credentials, or publication access.

**Architecture**: A GitHub Actions workflow checks out only Steward and runs
the existing `npm run qa` entry point in disposable hosted runners. Live ONE,
Mall, marketplace, and installation checks remain separate operations.

**Tech stack**: GitHub Actions, Node.js 24, npm, and the existing Node test runner.

## Evidence and Prior Work

- At proposal time, [the backlog](https://github.com/fabioc-aloha/Alex_ACT_ONE_Steward/blob/main/TODO.md) and [handoff](../HANDOFF.md)
  selected secret-free CI as the next approval decision, not an already
  authorized implementation.
- [The assessment](https://github.com/fabioc-aloha/Alex_ACT_ONE_Steward/blob/main/CHANGELOG.md) records no tracked CI configuration and
  no GitHub workflows or runs at `b919b84`. This is historical evidence, not
  a new remote-state check.
- [The package scripts](https://github.com/fabioc-aloha/Alex_ACT_ONE_Steward/blob/main/package.json) define `qa` as structural QA,
  semantic QA, then tests. Live ONE and coherence checks are separate commands.
  The package declares no dependencies, so this workflow needs no install step.
- Before implementation,
  [the coherence guidance](https://github.com/fabioc-aloha/Alex_ACT_ONE_Steward/blob/main/.github/skills/coherence-audit/SKILL.md) stated
  that this repository shipped no CI workflow. Adding one required replacing
  that statement and preserving the live-audit boundary.
- [The older semantic harness](https://github.com/fabioc-aloha/Alex_ACT_ONE_Steward/blob/main/scripts/test/test-brain-semantic-qa.cjs)
  mutates repository files in place and restores them in `finally` blocks.
  Disposable checkouts contain that risk; they do not repair the harness.
- Existing local changes to HANDOFF, TODO, and CHANGELOG predate this proposal.
  Preserve their content and do not treat them as permission to commit.

## Decision

Add one workflow with `push`, `pull_request`, and `workflow_dispatch` triggers.
Use `ubuntu-latest` and `windows-latest` jobs with Node.js 24, independent
results, and a bounded job timeout. Both operating systems matter because
development is on Windows while hosted CI commonly uses Linux.

Grant only `contents: read`. Check out only this repository, disable checkout
credential persistence, and pin checkout/setup-node to verified official
commit SHAs. Do not enable dependency caching, install packages, consume
repository secrets, or use `pull_request_target`.

Run `npm run qa` and verify that tracked files are unchanged afterward, including
when tests fail. A green job proves only the local checks for that commit; it
does not prove sibling coherence, publication readiness, or runtime activation.

"Secret-free" means no configured repository or user secrets. Checkout still
uses GitHub's automatic read-only job token, including for a private repository.

## Alternatives and Skeptic Check

**H1: Add the local CI gate first.** The entry point and tests already exist;
automation makes their results visible without adding live access requirements.

**H2: Isolate the older harness before adding CI.** Its live-file mutations
are a real interruption risk. This is the strongest alternative, but hosted
jobs already use disposable checkouts; repairing developer-local execution is
a separate backlog item, not a prerequisite for this boundary.

**Counterfactual**: If a clean copy cannot run the suite without sibling files,
credentials, or skipped dependency-sensitive tests, this proposal is not ready.
Investigate the failing boundary and seek approval for any additional files;
do not quietly add secrets, sibling checkouts, or skip conditions.

**Audit of assumptions**: Historical local success does not establish Linux
compatibility or a passing hosted run. The matrix must establish those facts.

**Serious skeptic concern**: A green badge could be mistaken for release
readiness. Name the job as local QA and retain explicit live coherence checks
in the guidance. Do not claim a run exists before the approved commit reaches
GitHub and the exact commit's results have been read.

## Exact Implementation Scope

All paths below are relative to this repository. No sibling edits are proposed.

- Create `.github/workflows/qa.yml`: the local-only workflow described above.
- Update `.github/skills/coherence-audit/SKILL.md`: replace the no-workflow
  statement with exact-commit CI verification and its local-only limits.
- Update this ADR: record explicit approval and actual implementation evidence.
- Update `decisions/README.md`: register this decision using the existing format.
- Update `operations/ledgers/curation-log.md`: record approved implementation,
  exact files, severity, and checks after implementation, not at proposal time.
- Update `TODO.md`: distinguish implemented CI from any pending hosted evidence;
  preserve the other QA priorities and approval boundaries.
- Update `HANDOFF.md`: set the next action from observed state.
- Update `CHANGELOG.md`: record implementation and verification evidence.

Out of scope: package scripts, checker implementation, test-harness refactoring,
framework canon, the Brain QA changelog, ONE/Mall files, repository settings,
branch protection, external-plugin checks, installation, bootstrap, publication,
commits, and pushes. Each requires its own applicable approval.

## Approved Execution Plan

1. Recheck worktree state and record approval for the exact scope above.
2. Read the current guidance-authoring route and existing register/ledger
   formats. Verify official action revisions before selecting immutable pins.
3. Add the workflow with least-privilege permissions, both runners, a timeout,
   and the existing QA command. Do not add a dependency installation step.
4. Validate workflow syntax and its event, permission, checkout, matrix, and
   command settings with an Actions-aware validator when available. If that
   tooling is absent, report the gap instead of claiming schema validation.
5. Update only the CI-verification instruction in the coherence skill. Review
   its meaning before changing `lastReviewed`; keep live checks explicit.
6. Run the acceptance checks below, then record results in the approved
   register, ledger, backlog, handoff, and changelog files.
7. Rerun affected checks after the final record edits. Stop without committing
   or pushing. Hosted evidence remains pending until separately authorized.

## Acceptance Checks

- Run `npm run qa` in an isolated current-worktree copy outside the sibling
  directory. Compare its source bytes before and after the mutation tests.
  Compare the original worktree too, so verification cannot silently alter it.
- Run `node scripts/brain-qa.cjs` and
  `node scripts/brain-semantic-qa.cjs` after the guidance and record changes.
- Run `node scripts/coherence-check.cjs` locally for the edited audit guidance;
  this is implementation evidence, not a new hosted workflow step.
- Inspect diagnostics on every changed file and run `git diff --check`.
- After a separately approved push, run
  `node scripts/check-latest-ci.cjs --repo fabioc-aloha/Alex_ACT_ONE_Steward --commit HEAD --wait`.
  Verify that both matrix jobs ran for that exact SHA with no skipped suite.
- On an isolated copy, introduce one known semantic defect and require a
  nonzero `npm run qa` result. Never inject it into the user's worktree.

## Risks and Rollback

- Platform differences may expose genuine failures. Do not exclude a runner
  or loosen a check silently; report the failure and scope the repair.
- A hosted runner can download actions and Node. Secret-free does not mean
  offline or a network sandbox, and local validation cannot prove hosted access.
- A missing or delayed hosted run is not success. Retain it as pending evidence.
- Roll back the workflow and its related guidance as one unit after approval;
  update the decision and continuity records without deleting historical
  evidence or reverting pre-existing user work.

## Would Revise If

Revise before implementation if the isolated suite needs a live sibling or
credential. Revise after the first authorized hosted run if either platform
fails, tests are skipped, or the reported commit differs from the intended SHA.

## Verification Record

On 2026-09-18, proposal validation copied all 98 tracked and nonignored
untracked files from the current worktree into a temporary directory outside
the sibling tree. The copied `npm run qa` completed with exit 0: 114 tests
passed, zero failed, and zero were skipped. The process received only required
platform environment variables plus temporary home paths and CI settings;
user credential variables were not inherited.

Byte comparisons found no changes in any of those 98 original files or their
copied counterparts after the suite. Editor diagnostics for this ADR were
clean. This is Windows-local evidence using the available Node runtime, not
proof of Node.js 24 compatibility, Linux compatibility, network isolation, or
a hosted Actions result. Diagnostics were checked again after that record edit.

The initial implementation approval covered only the exact scope above.
Subsequent commit, push, release, and installed-plugin authority is recorded in
the delivery authorization below.

### Implementation Evidence

The approved scope was implemented locally on 2026-09-18. The workflow is
[Steward Local QA](https://github.com/fabioc-aloha/Alex_ACT_ONE_Steward/blob/main/.github/workflows/qa.yml). It has both approved runners,
Node.js 24, a ten-minute job timeout, independent matrix results, read-only
contents permission, no automatic package caching, and no persisted checkout
credentials. Its final tracked-file check runs after a successful checkout
even if QA fails. No install step or live sibling check was added.

Official release metadata, action inputs, and `git ls-remote --tags` verified
the immutable pins before authoring:

- `actions/checkout` v7.0.1: `3d3c42e5aac5ba805825da76410c181273ba90b1`.
- `actions/setup-node` v7.0.0: `820762786026740c76f36085b0efc47a31fe5020`.

Validation evidence:

- `actionlint` 1.7.12 passed. Its temporary Windows executable was downloaded
  from the official release and its archive matched the published SHA256.
- The installed assessment skill lacked its executable. The canonical
  `Alex_ACT_ONE/scripts/assess-brain.cjs` was used read-only instead; it found
  no findings and reported identical before/after target hashes. No ONE or
  installed files were changed.
- Isolated `npm run qa` on Windows with Node.js v24.19.0 passed all 114 tests,
  with no failures or skips and no inherited user credential variables.
- A known unavailable-edit-tool defect injected only into the isolated copy
  made the same command exit 1 with the expected semantic diagnostic. The
  mutation anchor was checked for exactly one occurrence before injection.
- All 99 original source files and their copied counterparts retained their
  exact bytes after the positive run, negative run, and fixture restoration.
- The workflow's `git diff --exit-code HEAD --` guard returned 0 for a clean
  throwaway clone and 1 for both unstaged and staged tracked-file mutations.
  Only that disposable clone was staged; no commits were created.
- `node scripts/coherence-check.cjs` passed separately: zero hard and zero
  soft violations. It is not part of the hosted workflow.
- After the implementation-record edits, isolated full QA passed again with
  114 tests and zero skips, both byte comparisons remained unchanged, live
  coherence passed again, all eight changed files had clean diagnostics, and
  `git diff --check` passed. The final changed-file inventory matched the
  eight-file approval exactly.

### Guidance Preservation Receipt

Only procedure step 9 changed in the coherence skill. Its identity, routing,
triggers, steps 1-8, live checks, ownership and approval boundaries, output
template, links, and falsification conditions were retained. No illustrations
were removed. Its review date was not restamped as if the whole skill had been
reaudited. The normalized source grew from 6,678 to 7,213 characters.

Semantic scenario review covered a matching successful pushed commit, which
still requires live coherence evidence, and uncommitted or unpushed changes,
for which hosted verification must remain pending. Failed or skipped matrix
jobs do not satisfy the new instruction. These are instruction-level checks,
not observed hosted runs.

The decision register's obsolete governance heading link was repaired in the
same approved file. Other coverage gaps remain in TODO. Linux execution and
both hosted matrix results are unverified until a separately authorized commit
and push; local validation is not substituted for that evidence.

## Delivery Authorization

On 2026-09-18 the user selected **Yes, complete end-to-end delivery** after
reviewing the following exact scope and activation preview. This supersedes
the earlier delivery exclusions, not the limits on unrelated backlog work.

- ONE: preserve the ADR-014/015 implementation in `4a46fa0`; reconcile upstream
  `README.md`, `ROADMAP.md`, `assets/banner.svg`, `plugin.json`, and
  `tests/smoke.test.mjs` without discarding either history; update release
  versions in `plugin.json` and `manifest.json`; commit, push, and release
  after the owning release gates pass.
- Mall: update only `.github/plugin/marketplace.json` and
  `plugins/reasoning-metacognition/alex-act-one/.mall-metadata.json`, using the
  Mall's review and publication procedure. The separately approved amendments
  below also include `README.md` and
  `plugins/reasoning-metacognition/alex-act-one/plugin.json`. No unrelated
  catalog changes.
- Steward: commit and push the eight implementation files above plus delivery
  authorization/evidence in ADR-014 and ADR-015; verify hosted QA for the exact
  pushed commit and record the outcome in the approved continuity files.
- Installation: use the host's native plugin lifecycle commands for the
  delivered ONE package, not manual cache copies.
- Activation: user-scope instructions at `~/.copilot/instructions`, affecting
  every workspace using that location. The preview reported 15 files: ten
  preserves and five replacements, plus receipt refresh and no overlaps.
  Four replacements were verified as line-ending-only; the session-health
  replacement carries ADR-014's approved behavior. Re-preview after delivery
  and stop if the semantic write scope expands.

Pre-delivery evidence: ONE's tree is clean; a successful fetch found two local
and six upstream commits. All 18 approved source paths are in `4a46fa0`; its
full suite passed 67 tests without skips. The installed 0.2.0 package differs
on 14 of those paths and lacks the four new script/test files. ADR-017 remains
Steward-only and is not to be copied into ONE.

Preserve existing work, do not force-push, and stop a delivery stage on a
failed gate. Source implementation, public delivery, installed bytes, activated
instructions, and app restart/host behavior require distinct evidence.

### Storefront Scope Amendment: Approved

The updated Mall baseline added a gate requiring its storefront to show the
served ONE version and source ref. The initial two-file delivery update passed
61 tests and failed that gate because the README still advertised 0.2.0.

On 2026-09-18 the user explicitly approved adding
`Alex_ACT_Plugin_Mall/README.md`. Run the existing renderer in a disposable
copy, bring back only ONE's generated version/link row, and rerun the unchanged
test and full Mall checks. Do not weaken the test, rewrite the generator, or
include unrelated catalog outputs.

### Source Manifest Scope Amendment: Approved

The storefront repair made all 62 Mall tests and catalog validation pass. The
contribution validator then reported `MARKETPLACE_STALE`: the marketplace
generator reads ONE's local Mall `plugin.json`, omitted from the initial file
inventory, rather than the origin manifest directly. That record still held
0.2.0. The original two-file proposal was incomplete.

The user explicitly approved adding
`plugins/reasoning-metacognition/alex-act-one/plugin.json` on 2026-09-18.
Apply the canonical source-mode packager and marketplace renderer. The complete
authorized Mall diff is now the source manifest, its provenance metadata,
the generated marketplace, and the generated README row. No test, generator,
other catalog, or vendored payload changes are included. The packager preview
reported `applied: false`, `ok: true`, and a two-file source record.

## Delivery Completion Evidence

Delivery completed on 2026-09-18. The Steward checkpoint
`300c7ea81f7e62b3a1e570544a26e1249a5921c4` pushed normally to the confirmed
private repository. GitHub Actions run `35416233284` completed successfully
for that exact SHA: both `Local QA (ubuntu-latest)` and
`Local QA (windows-latest)` ran `Run local QA` and `Verify tracked files were
restored` successfully, with no skipped steps.

ONE merge commit `9dd958945f4f6d738641ba31d2b1c8752893250e`, its `v0.3.0`
tag, its public release, and the published Mall entry were independently
verified. Mall main `47249835` serves `v0.3.0` from that tag; the source
delivery, marketplace, and storefront passed 62 tests, catalog validation, and
contribution validation before PR #39 merged. The installed plugin reports
0.3.0, contains the restored scripts, and its bootstrap is now a 15-file
all-preserve no-op with a current receipt.

This is completion evidence for source, delivery, installation, bootstrap, and
CI. It does not claim that every application has been restarted or that every
host has observed the per-app activation; that remains distinct from the bytes
the bootstrap verified.