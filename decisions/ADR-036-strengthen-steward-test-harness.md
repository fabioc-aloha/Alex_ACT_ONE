# ADR-036: Strengthen the Steward test harness

**Status:** Accepted; implementation in progress
**Date:** 2026-11-06
**Decision-maker:** Repository owner
**Severity:** Behaviour

## Context and approval

Improve what Steward's tests prove, rather than reducing a lightweight suite
whose green result currently misses reproducible defects.

The read-only review covered all five test files, their checker implementations
and package/CI wiring. The baseline passed 120 tests, but disposable probes
demonstrated the findings below. The owner then explicitly approved:
"improve the test harness. Approved".

This approval covers the reported harness repairs and structural fault coverage.
It does not change installed plugins, sibling repositories, publication, commits
or the existing warning-only policy for structural link findings.

## Inventory and acceptance

| Finding and prior evidence | Approved repair and executable acceptance |
| --- | --- |
| Publication parity returns no findings for marketplace `{}` | Reject invalid marketplace/source shapes and absent version evidence; fixture tests cover clean releases, previews, malformed data, version/ref drift and missing/duplicate records |
| Runtime probes report PASS for syntax errors and unexpected exceptions | Report failed loads, signals and timeouts; retain explicitly recognizable CLI usage exits; real disposable entrypoint tests prove failure and tolerated usage |
| Three active-artifact rules can be disabled while all 120 tests pass | Add positive and negative triage/name fixtures; include literal artifact rules in the existing mutation-coverage guard |
| All 16 mutant executables can be replaced by startup crashes without failing their tests | Require usable clean mutant baselines, recognizable reports and the intended contract violation; a disposable harness self-test rejects unrelated crashes |
| Removing the serializer at the production JSON output leaves five tests green | Exercise the real discovery CLI entrypoint with deterministic filesystem/network fixtures; JSON and Markdown outputs retain evidence paths without credentials or network access |
| Fenced examples create phantom anchors; duplicate-heading links are rejected | Ignore fenced contents when collecting anchors and generate collision-safe heading suffixes; retain inline-code heading text and existing path boundaries |
| Git fixtures inherit signing and hooks configuration | Override signing/hooks for fixture Git commands; inherited hostile configuration cannot prevent a clean fixture from reaching its assertion |
| Failed mutation preconditions leak a repository copy | Protect setup and preconditions with cleanup; injected anchor/copy failures leave no owned sandbox |
| Structural QA has no fault tests | Exercise its real CLI in disposable roots for frontmatter, required fields, dates, legacy fields and warning semantics; no new parser or warning-policy change |

## Exact file scope

Implementation changes:

- `scripts/coherence-check.cjs`
- `scripts/check-one-runtime.cjs`
- `scripts/check-brain-links.cjs`
- `scripts/test/test-coherence-check.cjs`
- `scripts/test/test-one-checks.cjs`
- `scripts/test/test-brain-semantic-qa.cjs`
- `scripts/test/test-discover-mall-candidates.cjs`
- `scripts/test/test-brain-qa.cjs` (new)

Directly related records:

- `decisions/ADR-036-strengthen-steward-test-harness.md`
- `decisions/README.md`
- `operations/ledgers/curation-log.md`
- `CHANGELOG.md`
- `TODO.md`

Tests reuse the existing Node runner and built-in modules. No dependency,
package-script, CI-trigger, framework-canon or instruction change is needed.
The Brain QA changelog and restart-critical handoff are not in scope.

The separate untested CI helper, fleet/reset behavior and wider HTTP error
classification remain backlog work, not silently completed by this change.
Likewise, historical ONE count/README-generator disagreements and the known
coherence research-citation classification remain outside this repair.

## Alternatives and skeptic check

**H1: Fix the proven gates and strengthen their oracles.** This addresses the
observed false assurance while retaining the existing runner and OS matrix.

**H2: Add tests without changing checker behavior.** This would either leave
known defects red or encode false success as intended behavior; it loses for
the reported parity, runtime and anchor defects. It is the right choice for
structural warnings, whose policy was not approved for change.

**Disconfirmer:** If a new test fails because of fixture setup rather than the
reported defect, correct the fixture before changing production. If a valid
documented CLI usage exit becomes a failure, narrow the classification rather
than restoring a catch-all success fallback.

**Risk:** Over-strict runtime classification can expose previously ignored
failures; anchor parsing can change valid heading identities. Counterexamples
and existing package-boundary/usage tests must remain green.

## Validation and rollback

1. Add focused regressions and record their intended RED failures.
2. Implement the smallest corrections and run the focused files together.
3. Run `npm run qa`, syntax checks, changed-file diagnostics and
   `git diff --check`.
4. Repeat the disposable mutation-quality probes: disabled artifact rules,
   unrelated mutant crashes and removed serializer wiring must now be caught.
5. Run the required ONE/coherence checks read-only where their existing
   prerequisites permit; report pre-existing disagreements rather than
   suppressing them. No hosted result is claimed without an authorized push.

Rollback units are each checker and its directly related tests. Reverting a
checker requires retaining a visible failing regression or explicitly reverting
its acceptance contract; do not make a false-success gate green by deleting its
test. No rollback or delivery operation is authorized by this record.

## Implementation evidence

Pending the checks above. This section will record actual outcomes, not proposed
test counts.

## Would revise if

A deliberate loss of the protected behavior remains green, a valid supported
fixture is rejected, a test contacts live services or mutates a sibling, or the
approved scope proves insufficient for a reported finding.
