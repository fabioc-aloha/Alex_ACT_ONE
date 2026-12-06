# ADR-024: Retain AI Operations as an Independent Plugin

**Status:** Accepted
**Date:** 2026-09-19
**Decision-maker:** Fabio Correa
**Severity:** Constitutional

## Context

ADR-023 initially classified `alex-act-ai-operations` as a retained exception
within the legacy-listing retirement backlog because Alex ACT ONE does not
replace provider operations. That still bound an intentionally separate plugin
to a retirement decision that does not describe its purpose.

AI Operations remains a first-party Mall plugin at `v0.2.1`, installed
separately from the Alex ACT runtime. It provides model discovery, explainable
task planning, explicit consent, and provider integration for Foundry, Hugging
Face, and ElevenLabs. Its provider-specific capabilities do not belong in
ONE's general runtime bundle.

## Decision

Treat `alex-act-ai-operations` as an independent plugin from this point
forward. It is outside the Alex ACT constellation-retirement backlog and
remains available in the Mall under its own lifecycle and maintenance
decisions.

All five legacy migration listing identities are withdrawn with migration routes
to ONE. AI Operations has no successor or retirement obligation in that
program.

This changes no AI Operations source, Mall metadata, Marketplace listing,
installed package, provider configuration, or credentials.

## Alternatives Considered

**Keep AI Operations as a retained exception in ADR-023.** Rejected: its
separate installation and purpose make the exception look like deferred
retirement rather than an independent product boundary.

**Fold provider operations into ONE.** Rejected: provider-specific integrations
and their credentials would impose context and configuration on every ONE
adopter without serving the baseline runtime.

**Withdraw it without a replacement.** Rejected: the owner explicitly retains
the plugin, and its distinct capabilities remain available to users who need
them.

## Scope

In scope:

- This ADR and retirement-state records in Steward.

Out of scope:

- Any AI Operations source, Mall listing or metadata, release, installation,
  provider credential, or runtime behavior.

## Validation

1. Verify the Mall listing remains installable and points to its current
   independent source release.
2. Verify Steward retirement records no longer count AI Operations as a
   migration candidate or pending replacement.
3. Run Steward `npm run qa`, coherence, diagnostics, and whitespace checks.

## Would Revise If

The owner asks to retire AI Operations, it gains a different successor, or its
provider operations become a justified default component of ONE.