# ADR-022: Add a Host Activation Readiness Coordinator

**Status**: Accepted
**Date**: 2026-09-19
**Severity**: behaviour
**Decision-maker**: Fabio Correa

## Problem

Replace the impossible single-activation promise with one honest entry point
that reports the selected host's activation steps, automation boundary, and
required evidence.

## Evidence

- `bootstrap-core.cjs` writes one resolved instruction target. When an app sets
  its own `COPILOT_HOME`, it resolves a different target; the same script cannot
  discover or activate every host automatically.
- Scout requires a UI discovery setting, a separate MCP registry preview/apply,
  and a full restart. Its existing registrar cannot enable discovery or prove a
  host handshake.
- A host readiness report can reuse the existing no-write bootstrap and Scout
  registration previews, while keeping the independent write commands and
  host-observation boundary explicit.

## Alternatives and Skeptic Check

**H1: Build a Steward/ONE wrapper that writes every known location.** This
could duplicate instruction bytes, but it cannot safely enumerate app-owned
profiles or bypass Scout discovery, separate registration, and restart. It
would conflate installation with observed activation.

**H2: Add one non-mutating host-readiness coordinator under `bootstrap-core`.**
It can present the selected host's exact next action and the evidence it cannot
collect, without claiming universal activation.

**H3: Wait for a host-level activation API.** That remains a valid future path
to genuine single activation, but it does not reduce current setup ambiguity.

The decision selects H2. The serious skeptic concern is that a coordinator
becomes a cosmetic checklist. The implementation therefore needs structured
preview output, no-write tests, and explicit `observedByHost: false` state.

## Proposed Decision

Add `host-readiness.cjs` beside `bootstrap-core.cjs`. It accepts an explicit
host identifier, reuses the existing bootstrap preview, and produces a
human-readable or JSON report. For Scout, it additionally runs the existing
MCP registrar only in JSON preview mode and reports the manual discovery and
restart steps.

The coordinator never writes instructions or registries, never launches or
restarts an app, and never reports a host as observed-active. Existing consented
`--apply` commands remain the only write paths.

## Audit of Priors

The prior that one shared Copilot CLI installation could imply one activation
was false. Installation, instruction activation, MCP registration, process
restart, and host observation are separate states. The coordinator makes those
states visible rather than pretending to collapse them.

## Exact Implementation Scope

After explicit approval, change only:

- Alex ACT ONE: create `skills/bootstrap-core/scripts/host-readiness.cjs` and
  `tests/activation-readiness.test.mjs`; update `bootstrap-core` documentation,
  README, ROADMAP, and smoke tests. Modify `bootstrap-core.cjs` only if a small
  JSON-safe preview seam is necessary.
- Steward: update this ADR, `decisions/README.md`, `TODO.md`, `HANDOFF.md`,
  `CHANGELOG.md`, and `operations/ledgers/curation-log.md` after implementation.

Out of scope: writes to user profiles or Scout registries; discovery toggles;
application launches or restarts; host-handshake automation; installed-package
updates; commits, pushes, releases, and publication.

## Approval

Fabio approved this exact two-repository scope on 2026-09-19. This approval
authorizes implementation only; commit, push, release, and installation remain
separate decisions.

## Implementation Evidence

Implemented locally on 2026-09-19. ONE now provides
`host-readiness.cjs` alongside `bootstrap-core`. It accepts an explicit host,
reports the existing bootstrap preview, and keeps `observedByHost` false. Scout
reports its manual discovery setting, a no-write MCP registration preview, and
the required full restart separately. The command has no `--apply` mode.

The focused readiness and smoke suites passed 33/33; the full ONE suite passed
77/77 with no skips. Steward's `qa:one` passed, and coherence reported zero
hard and zero soft violations. No host profile, registry, discovery setting, or
application process was changed.

## Acceptance Checks

- Alex ACT ONE: focused readiness tests, `node --test`, diagnostics, and
  `git diff --check`.
- Steward: `npm run qa`, `node scripts/coherence-check.cjs`, diagnostics, and
  `git diff --check`.
- Confirm the coordinator leaves disposable target directories unchanged and no
  active documentation promises one action activates every host.

## Rollback

Revert the coordinator, its tests, documentation, and Steward records as one
unit. No host state or external configuration changes are part of rollback.

## Would Revise If

A supported host API can activate every relevant target and prove each host
observed the change, or the coordinator reports a host as active without a
host-provided observation signal.