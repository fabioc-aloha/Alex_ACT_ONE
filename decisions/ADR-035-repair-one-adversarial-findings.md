# ADR-035 Proposal: Repair ONE v0.9.0 Adversarial Findings

**Status:** Accepted; implemented locally and validated
**Date:** 2026-11-06
**Decision-maker:** Repository owner
**Severity:** Behaviour

## Context

Repair the complete inventory of findings from the restarted adversarial review
of ONE v0.9.0, with regression evidence, without changing installed packages,
real user profiles or the published release.

The user requested "Fix those issues" after the review reported 15 findings.
ONE and Steward are currently clean. ONE remains on `main` at
[`5ef51f2`](https://github.com/fabioc-aloha/Alex_ACT_ONE/commit/5ef51f20b018afb35a409b2c47976df4e9e57fcf).
The prior exact-commit CI is useful baseline evidence, not proof of the repairs
or the missing failure-path coverage. The detailed review is a session artifact;
the complete defect inventory is restated below so approval does not depend on
an untracked report.

The owner explicitly selected "Approve ADR-035 full exact-file scope for all
15 findings" on 2026-11-06. That approval authorizes implementation in ONE and
Steward only within the inventories and validation boundaries below. It does
not authorize installation, profile changes, commits or publication.

## Inventory, Prior Evidence and Acceptance

| Finding | Current evidence | Proposed repair and executable acceptance |
| --- | --- | --- |
| P1: Wrong-profile reinstall | CLI marketplace/plugin operations precede the selected `COPILOT_HOME` assignment | Resolve one home and scope all CLI/bootstrap operations to it; disposable A/B stores prove the unselected home is unchanged and environment restoration works on success/failure |
| P1: DOCX images lost after cleanup | Pandoc 3.13 extraction produced absolute temporary media paths that the converter's `media/` matcher misses | Normalize extracted references, copy to durable output assets and verify before cleanup; real embedded-image DOCX round-trip checks every rewritten file and image bytes |
| P2: Legacy project-guidance conflict | Singular-only `AGENT.md` is not blocked; generic `AGENTS.md` is created and post-apply blocked state is ignored | Stop before writes pending an explicit migration decision; require unblocked post-apply verification and idempotent normal scaffolds |
| P2: PowerShell 5.1 renderer fixture corruption | Native `node -e` transport loses embedded SVG attribute quotes under legacy argument handling | Use quote-preserving JavaScript transport; fake renderer parses/asserts actual SVG input in PowerShell 5.1 and 7, with nonzero renderer failures retained |
| P2: Stale removal plan | Removal deletes from planning-time classifications without activation's stale-state validation | Check receipt and destination state before deletion; plan/change/apply fixtures prove changed instructions and receipts survive refusal |
| P2: Stale Mermaid PNG in Word | Failed render still replaces current source with a persistent old image reference | Stage fresh output and accept only successful current rendering; failure cannot reuse prior PNG or produce a success-shaped DOCX |
| P2: Destructive Mermaid fallback | Labeled edge syntax drops nodes/relations; unsupported types can become an empty diagram label | Preserve supported nodes/relations or retain the original source with an explicit unsupported-fallback notice; test labeled edges, sequences and unsupported syntax without browser installation |
| P2: Literal code rejected as HTML | Whole-source handler regex matches `one =` before code protection | Screen actual HTML constructs outside code, preserving executable-content rejection; safe fenced/inline code passes while active tags/attributes and encoded unsafe URLs still fail |
| P2: Missing HTML TOC | Pandoc fragment mode suppresses the requested TOC | Produce the requested TOC without duplicate document wrappers; test explicit flag, marker, absence, correct links and heading targets |
| P2: Encoded local image embedding | Encoded image URLs are resolved as literal filesystem names | Share local URL-to-path normalization between HTML/email; test spaces, escaping, remote/data URLs and invalid destinations; actual image/CID content must match |
| P2: Copilot batch-shim inventory | A `.cmd`/`.bat` result reaches `spawnSync` without native/Node entrypoint resolution | Reuse shell-free invocation resolution; test shim-first and native layouts, literal args, failed startup and explicit diagnostics |
| P2: Detached Word dependency omissions | Copy recipe omits unconditional shared imports | Ship a complete documented helper closure; a detached fixture loads and converts without relying on the original checkout |
| P2: Detached compiler resources omitted | Platform scaffold copies Markdown but not mandatory helper scripts | Include compiler helpers with platform-appropriate explicit routes; test all supported adapter payloads, helper execution and existing-file/force preservation boundaries |
| P2: Valid GitHub fragments rejected | Published GitHub HTML proves the double-hyphen heading fragment is valid; shipped slugger collapses it | Match GitHub-compatible heading fragments; known positive/negative, Unicode, punctuation and duplicate-heading cases guard against weakening link checks |
| P3: Dead deep-review method fragment | Target compatibility skill no longer contains the linked section | Route to the canonical method reference and validate its exact fragment |

Findings must be rechecked through failing regressions before repair. If a
finding is disproved or already fixed, record that disposition rather than
manufacturing a change. No item may silently disappear from the final accounting.

## Exact ONE File Authority Requested

Paths are relative to `Alex_ACT_ONE`. This is a maximum authorized inventory,
not an instruction to touch every file unnecessarily.

### Implementations and shared helpers

- `reinstall-and-check.ps1`
- `install-optional-dependencies.ps1`
- `skills/bootstrap-core/scripts/bootstrap-core.cjs`
- `skills/bootstrap-project/scripts/bootstrap-project.cjs`
- `skills/docx-to-md/scripts/docx-to-md.cjs`
- `skills/md-to-word/scripts/md-to-word.cjs`
- `skills/md-to-html/scripts/md-to-html.cjs`
- `skills/md-to-eml/scripts/md-to-eml.cjs`
- `skills/setup-dependencies/scripts/check-dependencies.cjs`
- `scripts/shared/mermaid-pipeline.cjs`
- `scripts/shared/process-command.cjs`
- `scripts/shared/local-image-path.cjs` (new shared helper only if needed)
- `scripts/scaffold-platform.cjs`
- `skills/compile-brain/scripts/check-links.cjs`

### Regression tests

- `tests/reinstall-release.test.mjs`
- `tests/install-optional-dependencies.test.mjs`
- `tests/activation-conflicts.test.mjs`
- `tests/bootstrap-project.test.mjs` (new disposable-project regressions)
- `tests/conversion-runtime.test.cjs`
- `tests/deterministic-helpers.test.cjs`
- `tests/markdown-inline-code.test.cjs`
- `tests/md-to-word.test.mjs`
- `tests/rich-email.test.cjs`
- `tests/runtime-readiness.test.mjs`
- `tests/process-launch.test.mjs`
- `tests/tool-shims.test.cjs`
- `tests/brain-tools.test.cjs`
- `tests/documentation-examples.test.mjs`

### Directly related documentation

- `skills/bootstrap-project/SKILL.md`
- `skills/md-to-word/SKILL.md`
- `skills/compile-brain/SKILL.md`
- `skills/code-review/references/deep-review.md`
- `docs/testing.md`

No product identity, skill/command names, manifest counts, runtime package pins,
release version, generated demo files, root onboarding copy or other skill
behavior changes. Request expanded approval if implementation needs another file.

## Exact Steward Scope

- `decisions/ADR-035-repair-one-adversarial-findings.md`
- `decisions/README.md`
- `operations/ledgers/curation-log.md`
- `CHANGELOG.md`
- `TODO.md`

Record approval before implementation; record actual defect dispositions,
checks and remaining limitations afterward. The Brain QA changelog is not in
scope because framework canon does not change. The existing session review may
gain a repair-status addendum without rewriting its historical findings.

## Alternatives and Adversarial Check

**H1: Repair all confirmed findings in bounded, tested groups.** The inventory
includes destructive-profile and output-content paths as well as smaller
packaging defects. Use existing helpers and runners; add only a shared
local-image path helper if both embedders need it.

**H2: Fix only the two P1s now.** This limits simultaneous changes, but leaves
confirmed supported-path conversion and lifecycle defects unresolved after the
user requested the full inventory. It remains a viable user-selected subset,
not the default interpretation of this request.

**Strongest objection:** static review can overstate defects and a broad repair
can introduce new behavioral regressions. Reproduce each relevant failure,
preserve successful paths and stop on contradicted assumptions. Do not equate
a new regex or green mock with end-to-end content preservation.

**Disconfirmers:** a failing regression is invalidated by the supported
contract, HEAD changes from the reviewed baseline, or a proposed repair would
require an unauthorized dependency, profile write, new public workflow or
unsafe loss of data. Reassess the specific item rather than forcing the fix.

**Risk:** lifecycle changes can target wrong state; converter changes can
silently alter content; sanitization changes can weaken executable-HTML
protection; new detached resources can collide with existing project files.
Use disposable explicit targets, negative tests and content-level assertions.
Keep failures explicit and preserve original files until successful replacement.

**Rollback:** each coherent implementation/test group is a separate rollback
unit. Reverse only task-owned edits if withdrawn, preserving unrelated work.
Do not reset a worktree or roll back installed state.

## Documentation Preservation

Skill edits are limited to the changed contract: legacy bootstrap refusal,
complete detached resources and the corrected method link. Preserve purpose,
triggers, permissions, source ownership, approval boundaries, verification
requirements and supported names. Do not perform a prose overhaul, invent new
skills or introduce telemetry. Public-facing copy changes outside this inventory
require their own proposal.

## Validation and Completion

1. Capture the baseline; add targeted failing regressions before production
   changes. Tests use disposable profiles, workspaces, packages and outputs.
2. Run each coherent group's existing runner with combined selectors.
   Exercise actual Pandoc conversion for image/TOC fidelity; no browser download
   or dependency installation is authorized.
3. Run ONE's documented structural gate and the existing integration gate with
   an explicitly selected already provisioned runtime, if available.
   Missing prerequisites and skipped integration cases remain explicit blockers,
   not proof of readiness.
4. Run relevant full Markdown links, generator check, changed-file diagnostics
   and `git diff --check`. Resolve errors caused by the task; ask before
   architectural or out-of-scope fixes.
5. Run Steward `npm run qa`, `npm run qa:one` and read-only coherence with the
   actual ONE/Mall roots. Preserve the known historical-count/generator and
   research-reference findings unless separately authorized checker work fixes
   them; do not suppress a failed gate.
6. Account for all 15 findings: reproduced/fixed, disproved, or blocked with
   precise evidence. Verify changed paths against this inventory.

Source is not installed merely because local checks pass. No commit, push,
version bump, tag, release, Mall mutation, reinstall, profile activation,
dependency upgrade, browser acquisition or live-email action is authorized.

## Would Revise If

A regression disproves the review's diagnosis, the baseline changes, approved
checks reveal a task-caused regression, or the required repair exceeds this
file/dependency/authority boundary. Any release or installation operation needs
separate explicit approval.

## Implementation Evidence

The approved repair was implemented locally against unchanged source HEAD
`5ef51f2`. Existing published release and installed-package bytes are not
replaced by these working-tree edits.

### Packaging, Routing and Inventory

- RED: focused tests failed for missing preservation helpers in every supported
  compiler adapter, a pre-existing helper conflict not blocking apply, valid
  GitHub fragments, the obsolete deep-review fragment and unsupported Copilot
  npm-shim resolution. A separate documented-copy test reproduced Word's missing
  `process-command.cjs` import.
- GREEN: the combined complete brain-tools, deterministic-helper, process-launch,
  runtime-readiness and Windows shim suites passed 126/126 with no skips.
  Adopted helpers execute from an unrelated working directory; existing helper
  conflicts preserve all project bytes. Root adapters name their actual helper
  location, and the shared payload is deduplicated when all adapters are selected.
- The Word recipe now copies the complete shared-helper directory. Its
  detached-layout load test passes; real detached conversion remains part of
  the converter integration validation.
- The actual dependency checker now uses shell-free package-bin resolution and
  exposes inventory startup errors in its JSON and text output. Fixtures cover
  successful and failed npm-shim launches without touching a real plugin store.
- ONE's catalog generator check and all local links in the changed compiler,
  Word, deep-review and testing documents passed. No catalog regeneration or
  inventory change was necessary.
- The standalone documentation-example suite passed 6/6 without skips,
  including the corrected Word helper closure and the unchanged draft-only
  rich-email example from a detached copy.
- Validation found the reviewed Mermaid CLI already installed at its existing
  npm prefix, but not exposed by the current process PATH. Final checks may
  prepend that existing prefix for the child process only; no installation,
  version change or persistent PATH edit is required.

### Documentation Preservation Receipt

The compiler and Word edits add missing dependency delivery instructions; the
deep-review edit repairs a route to the same existing method. They retain
source-selection, preview/approval, read-only, human-review and publication
boundaries. No prose compression, illustration removal or new capability was
introduced. Normal detached execution and conflicting existing resources are
both exercised rather than assuming a copied Markdown entrypoint is sufficient.

### Lifecycle and Conversion

- Lifecycle RED regressions reproduced wrong-profile CLI mutations, stale
  removal plans, conflicting legacy guidance/post-apply verification and
  PowerShell 5.1's malformed XML input. The combined reinstall, optional
  installer, activation-conflict and project-bootstrap suites passed 118/118
  without skips, including both PowerShell hosts.
- The selected Copilot home now covers every CLI/bootstrap operation with
  environment restoration. Legacy-singular guidance blocks before writes;
  verification rejects blocked/pending state. Removal checks receipt and file
  state before acting. Renderer verification transports JavaScript without
  stripping quoted XML attributes.
- Conversion RED exposed 29 failures in the combined conversion-runtime,
  inline-code, Word and standalone rich-email suites; after repair the combined
  run passed 68/68 with no skips. Pandoc 3.13 exercised actual embedded-image
  DOCX extraction, detached Word conversion, TOC and encoded-image behavior.
- Extracted assets now survive temporary-media cleanup; missing media fails
  explicitly. A failed Mermaid render cannot substitute a stale PNG into a
  new Word document. Supported fallback diagrams preserve labels/relations;
  unsupported syntax retains the source rather than an empty success label.
- HTML screening preserves literal code while rejecting executable HTML.
  TOC flag/marker tests inspect actual links and headings. Shared local-image
  normalization is used by HTML and email embedding with byte/CID assertions.
  Mermaid error cases used controlled tool hooks, not browser acquisition.

### Complete Validation

| Check | Result | Boundary |
| --- | --- | --- |
| ONE strict structural gate | 455 passed, zero failures, skips, todos or cancellations | Local Windows Node 26 result, not a new hosted matrix |
| ONE strict integration gate | 52 passed, zero failures, skips, todos or cancellations | Existing explicitly selected runtime, Pandoc 3.13, Mermaid CLI 11.17.0 and JSZip 3.10.1; no provisioning |
| ONE catalog generator check | Passed | No public asset/name/version change |
| Steward `qa:one` link stage | Passed: 174 Markdown files and 546 links, no findings | Includes the repaired deep-review fragment |
| Steward `qa:one` semantic stage | Still fails on the historical plan's three count flags | Prior classified current-total scan mismatch; no historical evidence rewritten |
| Steward independent ONE runtime check | Passed: 92 scripts, 37 entry scripts, no unresolved requires or load failures | Static runtime-entrypoint evidence, not live-host certification |
| Steward legacy ONE README comparator | Still fails on its older grouping/generation contract | ONE's own canonical generator passes; no unsafe regeneration or suppression |
| Read-only coherence | First-party publication parity passes; known ADR-027 Muse research-citation flag remains | One hard mechanical flag, no soft flags; not a clean checker exit |
| Trusted ONE Markdown assessment | No findings; assessed before/after hashes preserved | Static assessment, not a guarantee of model compliance |
| Final Steward `npm run qa` | 120 passed, zero failures, skips, todos or cancellations | Local validation of the approved governance/evidence changes |
| Changed-file diagnostics and whitespace | Clean across all changed files | No out-of-scope fixes or diagnostics left in touched files |
| Exact-file inventory | 32 ONE paths and five Steward paths; no unexpected paths or remaining test fixtures | Product/manifest metadata unchanged; source HEAD remains `5ef51f2` |

Both strict gates used the existing npm prefix through a process-local PATH
addition only. The integration runtime was read/used, not reinstalled or upgraded.
No browser download, real email action, user-profile bootstrap, installed-plugin
edit or external mutation was performed.

### Finding Accounting

All 15 review findings have a local implementation and regression disposition:
the two P1s, the twelve P2s and the one P3. No finding was silently dropped or
marked fixed solely from an analyzer result. The public v0.9.0 release and
the owner's installed package do not acquire these fixes until a separately
approved delivery operation.

These source changes remain uncommitted. No new release, Mall update or hosted
verification is claimed. The remaining cross-check failures are recorded above
and in TODO; they are not represented as a clean coordinated-release gate.
