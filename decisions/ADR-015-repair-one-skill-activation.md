# ADR-015: Repair ONE Skill Activation Contracts

**Status:** Accepted
**Date:** 2026-09-18
**Decision-maker:** Repository owner
**Severity:** Behaviour

## Context

Make the five reported activation defects work as advertised while preserving
the uncommitted capability-first meditation changes.

The user requested all reported issues fixed and explicitly approved every
file and operation in this proposal on 2026-09-18.

| Finding | Diagnosis | Proposed repair |
| --- | --- | --- |
| Assessment cannot run | The adopted skill/prompt refer to an executable absent from ONE | Restore the existing read-only analyzer and its tests; resolve it from the actual plugin root |
| Platform scaffolding cannot run | The compilation skill promises a second omitted executable | Restore the existing scaffolder, adapt ONE's prompt layout, preserve preview/consent/overwrite boundaries |
| Chart prompt can falsely report an absent installation | It mixes adopter-relative override paths with ambiguous bundled paths, then stops | Keep local overrides, then use named skill loading or explicit bundled links relative to the installed prompt |
| Continuity consumers lag ADR-014 | Status expects a handoff backlog; proactive recovery does not follow the authoritative task list | Read current state/next action and the linked task source, with TODO fallback; retain proactive inhibition and read-only behavior |
| Chart routing names an obsolete owner | Big Idea names a separate plugin for a skill bundled in ONE | Refer to the bundled chart-big-idea skill |

## Source and Prior-Fix Evidence

ONE's adoption commit `d1e20918e1e974245f0a877f4443c445e3d4f4fe`
carried the Brain Compiler skills without their two root-level scripts.
The prior activation audit checked 60 skill declarations, 15 prompts, and
15 instructions; the 12 explicit skill links resolved. Existence of skill
Markdown did not prove that its documented executable shipped.

The local Mall package retains the implementation:

- `plugins/platform-tooling/alex-act-brain-compiler/scripts/assess-brain.cjs`
- `plugins/platform-tooling/alex-act-brain-compiler/scripts/scaffold-platform.cjs`
- `plugins/platform-tooling/alex-act-brain-compiler/scripts/test/assess-brain.test.cjs`

Provenance: Mall path history at
`f9834ba10c0550ebb8fefba0562165d98b4c44ac`, Brain Compiler v0.4.0.
The source package and ONE carry the same MIT license and copyright holder.
The Mall is a read-only source for this repair, not an edit target.

Source review identified adaptations required before restoration is usable:

- The analyzer accepts manifest asset strings; ONE declares objects with a
  `path` field. Support both shapes while retaining malformed/path-escape checks.
- The scaffolder looks for `.github/prompts` or `commands`; ONE uses `prompts`.
- Recovered tests resolve their root from `scripts/test`; ONE's Node suite
  discovers tests under `tests`. Adjust only the root/component lookup.
- Scaffolding must not follow destination links outside the chosen target or
  overwrite through hard links. Preflight the complete write set and test
  default refusal, preview immutability, and explicit force behavior.
- Requiring either restored module must not execute its command automatically.

The other repairs follow the current sources read during the activation audit.
The continuity integration is specifically required by the newly amended
[ADR-014](ADR-014-meditation-continuity-cleanup.md), not a new capture policy.

## Decision

Restore the omitted capability rather than remove the promises or build a
second implementation. Use the original test suite as the starting point and
add focused tests for ONE's layout, manifest shape, installed/adopter routing,
and current continuity contract.

Keep discovery, static routing, executable availability, and actual host
selection distinct in both tests and reporting. A resolved Markdown link does
not prove that a language model will select the skill.

### Alternatives and Skeptic Check

Remove assessment/scaffolding instructions: smaller diff, but loses an
advertised capability when its maintained implementation is available.

Write new tools from scratch: avoids inherited assumptions, but duplicates
existing parser, immutability, link, and platform tests. Restore and adapt the
known implementation instead.

Copy the files unchanged: fails on ONE's manifest and prompt layout and leaves
scaffolding path boundaries insufficiently checked. The compatibility and
boundary tests are acceptance gates, not optional follow-up.

Counterfactual: a fresh adopter with no project-local skill folders but an
installed ONE package must be able to locate the bundled chart skills and run
both tools using absolute plugin paths from an unrelated working directory.

## Exact Scope

Alex_ACT_ONE, only:

- New `scripts/assess-brain.cjs`
- New `scripts/scaffold-platform.cjs`
- New `tests/brain-tools.test.cjs`
- New `tests/activation-routing.test.mjs`
- `skills/assess-brain/SKILL.md`
- `prompts/assess-brain.prompt.md`
- `skills/compile-brain/SKILL.md`
- `prompts/render-chart.prompt.md`
- `prompts/status.prompt.md`
- `skills/proactive-awareness/SKILL.md`
- `skills/big-idea/SKILL.md`
- `README.md`, only the generated skill table if source descriptions require it

Steward:

- This ADR and `decisions/README.md`
- `HANDOFF.md`, `TODO.md`, `CHANGELOG.md`
- `operations/ledgers/curation-log.md`

No edits to the Mall, installed caches, native memory, or episodic records.
No version bump, commit, push, global activation, installation, or publication.
Existing ADR-014 edits and unrelated work remain intact.

## Copy Review

Audience: developers selecting skills. Domain terminology remains unchanged.

| Element | Current | Proposed | Why |
| --- | --- | --- | --- |
| Big Idea picker/body routing | chart-big-idea in the flint-chart-plugin | the bundled chart-big-idea skill | `[ambiguity]` Names the actual available route rather than implying another installation |

## Validation

1. Add/adapt tests first and run them against the missing runtimes and old
   routing. Record failures before implementing the repairs.
2. Run `node --test tests/brain-tools.test.cjs tests/activation-routing.test.mjs`
   from ONE, then its full `node --test` suite.
3. Run restored assessment against ONE with output outside the target, confirm
   `immutability.preserved`, and distinguish errors from advisory findings.
   Do not execute the assessed target's code.
4. Test all scaffold platforms in disposable fixtures, preview without writes,
   refusal to overwrite, explicit force, and escaping destination links.
   Do not scaffold into a real adopter or user profile.
5. Test ONE-shaped manifest objects and invalid/missing/escaping paths alongside
   the original string-shaped manifest fixtures.
6. Verify bundled chart links resolve in a disposable installed layout while
   the unrelated adopter has no local skill directories.
7. Check continuity consumers find current state plus a linked authoritative
   task list or root TODO, without requiring episodes or rewriting records.
8. Run Steward `npm run qa`, `npm run qa:one`, `npm run qa:coherence`, both
   repositories' `git diff --check`, and diagnostics for every changed file.

## Risk and Rollback

The restored analyzer can produce advisory findings not covered by existing
QA; classify them rather than quietly alter unrelated source. Do not promise
that restoration makes the entire brain semantically correct.

The scaffolder writes only on explicit apply. Its fixture tests must establish
that the selected destination, rather than a linked outside location, owns all
writes. Keep refusal visible and fail before partial writes on known conflicts.

Rollback units: restored scripts/tests; their two documentation routes; chart
routing; continuity consumers; and Big Idea ownership wording. Restore only
this proposal's changes with approval, never reset the earlier meditation work.

## Would Revise If

Revise if an advertised executable is omitted again, a valid installed skill is
reported absent because the adopter lacks a source tree, an assessment changes
its target, scaffolding writes outside its authorized target, or a new session
misses pending work because the continuity reader expects an obsolete format.

## Implementation Evidence

All five repairs were implemented locally on 2026-09-18 within the approved
scope. The recovered scripts use only Node built-ins; no dependency installation
was required. The original MIT notice remains covered by ONE's identical
license. No Mall source, installed cache, user profile, or episodic record was
modified, and nothing was committed or published.

### Tests That Failed Before the Fix

- Initial regression run: 40 tests, 39 failures. The remaining test protected
  an existing compilation contract. Failures exposed missing executables and
  the five broken documentation/routing expectations.
- After restoring originals and locating ONE's prompt: all six focused schema,
  path-boundary, hard-link, and import-safety adaptation tests failed before
  their fixes.
- A deterministic concurrent-creation test exposed default apply overwriting a
  file created after preflight. Atomic exclusive creation fixed that failure;
  forced replacement remains atomic and leaves other hard links untouched.

### Passing Evidence

- ONE `node --test`: 67 passed, 0 failed, 0 skipped. Includes 42 restored/new
  runtime and routing regressions plus the original 25 tests.
- All seven scaffold platforms were exercised through `--platform all` in
  disposable targets, producing the expected eight files. Preview, overwrite
  refusal, invalid arguments, incompatible types, junctions, dangling links,
  hard links, and a late-created destination were checked.
- Both commands ran by absolute path from an unrelated adopter directory.
  Chart links resolved in a disposable installed-package layout with no local
  adopter skill directories.
- Restored assessment ran against the actual ONE checkout: 60 skills and
  15 prompts identified, 0 error findings, `immutability.preserved: true`.
  Instruction-like bundled templates are included in its structural counts;
  those counts do not claim additional activated instructions.
- `npm run qa:one`: all four checks passed. `npm run qa:coherence`: 0 hard and
  0 soft violations. The generated README table remained current, so no
  additional README rewrite was needed for this decision.
- Steward `npm run qa`: structural/semantic checks and all 33 tests passed.
  Changed-file diagnostics and both working-tree whitespace checks are clean.

### Assessment Advisories, Triaged

The restored analyzer also emitted four `unrouted-prompt` advisories. Its rule
reports missing explicit Markdown routes, not failed host activation:

| Prompt | Disposition |
| --- | --- |
| `convert` | Retained dynamic format selection and installed-root fallback; named converters exist |
| `rich-email` | Retained named skill selection and its bundled file instruction; target exists |
| `setup-dependencies` | Retained named skill loading and its script procedure; target exists |
| `status` | Intentionally self-contained; does not need to invoke stakeholder status-reporting |

These were not among the five defects: the earlier audit explicitly rejected
equating lack of a Markdown link with a missing capability. No unrelated
prompt changes were made merely to suppress advisory output.

### Preservation Receipt

Restored the existing assessment and scaffolding contracts instead of retiring
them. Kept local chart overrides, fast paths, rendering and verification steps;
changed only bundled resolution. Kept proactive inhibition, ephemeral-context
reads, worktree privacy, and status read-only behavior while adding the task
source. Big Idea's scope is unchanged; only the bundled owner attribution changed.

Artifact tests do not prove that every host will choose a skill for every
natural-language request. Installed-plugin delivery and fresh-clone release
validation remain outside this local repair.

## Local Checkpoint

After explicit approval to commit both repositories without pushing, releasing,
or installing, ONE source was committed as
`4a46fa0a969f45d185739c45879e73223e9f1af9`. The test suite was rerun
before commit; all approved source paths were staged explicitly. This Steward
checkpoint records the decisions and verification without asserting its own
not-yet-known commit identifier.

## Delivery Authorization

The user separately approved end-to-end delivery on 2026-09-18. The exact
cross-repository scope, native installation route, user-scope activation
preview, and stop conditions are recorded in
[ADR-017](ADR-017-secret-free-steward-ci.md#delivery-authorization). All 18
combined ADR-014/015 paths are present in ONE's implementation checkpoint and
its current suite passes 67 tests without skips.

## Delivery Completion Evidence

Delivery completed on 2026-09-18. ONE merge commit
`9dd958945f4f6d738641ba31d2b1c8752893250e` preserves both prior histories;
its annotated `v0.3.0` tag and public GitHub release resolve to that commit. A
fresh GitHub clone passed 72 tests, including the five Scout-guidance tests
proven by targeted mutations. Mall PR #39 merged the canonical four-file
source delivery at `47249835`, serving `v0.3.0` from the same tag.

The native plugin update installed version 0.3.0. Both restored scripts are
present. Bootstrap verified and refreshed all 15 user-scope instruction hashes
and its receipt, then re-previewed as all-preserve. This verifies installed
bytes and the activation write; each application still needs a restart before
its already-per-app activation can be observed.
