# ADR-032 Proposal: Publish ONE Operator Tooling and Mall Delivery

**Status:** Accepted and implemented
**Date:** 2026-10-16
**Severity:** Behaviour

## Decision

Commit and push the session's work on `main` in ONE, the Mall and Steward,
then publish ONE `v0.5.0` and point Mall source delivery at that immutable tag.
The user explicitly requested this coordinated publication. A minor version
fits the added operator installer and expanded registration behavior.
Do not rewrite `v0.4.0`, reinstall ONE, enable browser downloads, or change
npm policy.

## Exact Release Scope

In `Alex_ACT_ONE`, preserve the already approved working changes:

- `reinstall-and-check.ps1`
- `install-optional-dependencies.ps1`
- `tests/reinstall-release.test.mjs`
- `tests/install-optional-dependencies.test.mjs`
- `tests/smoke.test.mjs`
- `RELEASE-CHECKLIST.md`
- `README.md`

Additionally update only `plugin.json`, `manifest.json`, and README release
identity/status for `0.5.0`. Replace the source-only notice with wording that
the new scripts ship in `v0.5.0`. Preserve historical host evidence; do not
claim the new version is installed or activated.

In `Alex_Skill_Mall`, exact files:

- `plugins/reasoning-metacognition/alex-act-one/plugin.json`
- `plugins/reasoning-metacognition/alex-act-one/.mall-metadata.json`
- `.github/plugin/marketplace.json`
- `catalog/stores/plugin-mall.json`
- `catalog/stores/plugin-mall.md`
- `catalog/index.json`
- `catalog/categories/reasoning-metacognition.md`
- `README.md`

Preserve source-delivery mode and origin; update version/ref to `0.5.0` /
`v0.5.0`, pin ONE's per-entry catalog provenance to the matching metadata
commit, and use Mall's own renderers. No unrelated store scans, trust changes
or plugin payload copies.

In Steward, commit the approved pending curation evidence, ADR-030/031,
meditation changes in `CHANGELOG.md`, `TODO.md` and `HANDOFF.md`, this decision,
and the publication status update in `mall/README.md`.
After actual delivery, close the publication task with evidence in history,
retain all other open tasks and refresh only restart-critical handoff state.

## Alternatives and Adversarial Review

Publish ONE alone: insufficient because the user installs from the Mall's
pinned source ref. Publish a patch: hides an added operator capability.
Defer everything until browser delivery is solved: the strongest objection,
since package installation currently cannot make both renderers ready.

That last objection is material but distinct from the shipped capability:
the installer deliberately respects lifecycle policy and fails actual
renderer verification instead of claiming readiness. Publish only with this
limitation explicit in README, checklist and release notes, plus regression
coverage for missing-browser failure. Do not report the user's renderers as
working or skip failing release tests to obtain a green build.

The known Muse research-reference coherence flag remains a classified false
positive under ADR-029. No new checker suppression or source-config change
is included. Unexpected parity/reference findings stop publication.

## Checks, Failure and Rollback

1. Confirm clean Mall, expected branches, remote freshness, and unused version.
2. Validate ONE links/semantics/runtime/README and Steward QA/diagnostics.
3. Commit ONE; test a fresh clone of the exact candidate with `node --test`.
   Run no-write bootstrap preview and all three exact pinned MCP versions.
   No instruction/skill/prompt changes are included; the humanizer source
   comparison is not newly claimed for this operator-only release.
4. Review the prior positive/negative/mutation evidence in ADR-030/031.
   Missing browsers must remain explicit failures of installer verification,
   not failures hidden by the release announcement.
5. Push source and annotated `v0.5.0` atomically and publish GitHub release.
   Validate Mall `npm run check`, review exact changed paths, then commit/push
   delivery records and verify live source/tag/catalog/marketplace parity.
6. Update evidence after actual publication; run final Steward QA and
   coherence with the actual Mall path, commit/push all approved Steward work,
   and verify Ubuntu/Windows hosted QA for the exact final SHA.
7. Verify intended worktrees clean and matching remote `main`.

Before public push, failed gates stop the sequence. Never move a public tag
or force-push. After publication, repair forward or request an explicit Mall
rollback; do not silently delete releases or alter installed user state.
Report partial source/Mall delivery if any later operation fails.

## Proposed Public Release Copy

Title: "Operator setup scripts and reliable dependency verification"

Notes:

> Adds a preview-first optional dependency installer with explicit apply,
> verify-only checks, Replicate opt-in and Microsoft proxy routing. Expands
> reinstall preflight to the supported public marketplaces and fixes Windows
> PowerShell inventory handling. Package versions and MCP launchers are
> checked; Mermaid and SVG-to-PNG readiness require actual render output.
> Browser setup remains separate: npm may block Puppeteer's setup scripts,
> and the installer does not enable them or bypass policy. The README and
> release checklist document the commands and limitations.

The user explicitly selected "Approve ADR-032 scope, v0.5.0 and release
wording" on 2026-10-16, authorizing the exact additional files, annotated tag,
release, three main-branch commits/pushes and live delivery checks. No
reinstall, browser downloads, npm policy changes or force-push are authorized.

## Candidate Evidence

ONE candidate `7ec93f42ce9526025fd648e68411325d00acaba7` contains all nine
approved files and leaves its worktree clean. A fresh clone passed all
170 tests, zero failed and zero skipped. The no-argument bootstrap preview
reported `apply: false`, source `0.5.0`, and 15 expected instructions matching
the manifest. Its receipt action is refresh for the currently installed older
release; no apply was run. Launchers reported Flint `0.5.1`, Playwright
`0.0.80` and Replicate `0.9.0`.

Steward preflight QA passed 120/120; `qa:one` passed 272 links and semantic,
runtime and generated-table checks. Changed-file diagnostics and whitespace
checks were clean. Comparing the candidate against `v0.4.0` found no changes
under skills, instructions or prompts. Host evidence is not promoted.

Prepublication coherence found the two expected source/Mall transition
mismatches and the existing Muse citation false positive. The latter is a
read-only research citation in ADR-027, not a claim of Mall membership; no
suppression or new listing is warranted. Delivery parity must resolve before
completion.

## Publication Evidence

ONE `7ec93f42ce9526025fd648e68411325d00acaba7` and annotated tag `v0.5.0`
were pushed atomically. GitHub release:
<https://github.com/fabioc-aloha/Alex_ACT_ONE/releases/tag/v0.5.0>
(published, not draft or prerelease).

Mall metadata commit `17c55c7d300e398df1324a0db1350206857b7a9d` pins origin
delivery to `v0.5.0`; rendered delivery commit
`3a6aea62c1962789828dc920dc08921ba943006e` is pushed to `main`.
All eight authorized Mall files changed, with unrelated scans, source refs,
trust scores and registry content preserved. Catalog provenance links to
the metadata commit containing the new pin, not the old listing.

Mall `npm run check` passed 69/69 with zero skips and catalog validation PASS
(53 stores, 4,862 plugins). Diagnostics and whitespace checks were clean.
The user requested direct main-branch pushes; GitHub accepted the Mall push
using existing maintainer permission and reported bypass of its PR/required
check expectations. No branch protection or workflow configuration was changed;
this record does not claim a PR-only gate ran.

Live raw GitHub API reads verified the ONE source/manifest, marketplace,
and `(plugin-mall, alex-act-one)` catalog versions all equal `0.5.0`;
marketplace, delivery and upstream refs all equal `v0.5.0`, with the correct
origin and provenance commit. Remote `main` and peeled release tag resolve to
the exact ONE candidate; remote Mall `main` resolves to the delivery commit.

The final coherence parity check reports no publication mismatch or tag drift.
Its remaining Muse research-citation flag is classified above; no clean
mechanical coherence exit is claimed. No reinstall, bootstrap apply,
browser acquisition, npm policy change or paid API call was performed.
The user's installed ONE remains `0.4.0` until a separate reinstall.

Steward's publication history, task closure, handoff and Mall status are
updated in the approved final commit. Validate them before push and run
`check-latest-ci.cjs --repo fabioc-aloha/Alex_ACT_ONE_Steward --commit HEAD --wait`
after push. That exact-SHA result is stored in GitHub Actions; older hosted
runs cannot establish the final commit's status.
