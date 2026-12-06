# ADR-023: Classify Public Legacy Listings Before Withdrawal

**Status:** Accepted
**Date:** 2026-09-19
**Decision-maker:** Fabio Correa
**Severity:** Constitutional

## Context

ADR-001's retirement backlog says that six published constellation listings
can be removed when ONE is "published and adopted." The phrase does not name
the listings, distinguish capability replacement from usage evidence, or account
for `alex-act-ai-operations`, which ONE deliberately does not replace.

When this decision was adopted, the Mall catalog listed these six legacy
entries as installable:

| Listing | Current release | Classification |
| --- | --- | --- |
| `alex-act-core` | 4.1.0 | ONE-migration candidate |
| `alex-act-illustrator-plugin` | 2.5.2 | ONE-migration candidate |
| `alex-act-document-tools` | 1.2.0 | ONE-migration candidate |
| `alex-act-document-tools-portable` | 0.1.0 | ONE-migration candidate; mutually exclusive with Document Tools |
| `alex-act-enterprise` | 1.1.2 | ONE-migration candidate |
| `alex-act-ai-operations` | 0.2.1 | Independent plugin under ADR-024 |

ONE currently includes the identified bootstrap, public Microsoft ecosystem,
document-conversion, and visual-authoring capabilities of the five migration
candidates. It has no `ai-operations`, model-router, Hugging Face, ElevenLabs,
or Foundry provider-operations capability. The current Mall renderer also has
no per-plugin deprecation, redirect, or withdrawal state: `installable` derives
only from a store-wide `reference_only` field.

The local Copilot registry had none of the six packages installed, and one
locally discovered heir contained each legacy plugin folder. Neither observation
measures public usage, so neither proves adoption or abandonment.

`alex-act-msft` is a private Agency delivery and was never published in the
Mall. `alex-act-brain-compiler` is outside this backlog; ADR-015 restored its
advertised capability into ONE. Neither is one of the six listings governed
here.

## Decision

Replace ADR-001's single "ONE published and adopted" retirement gate with a
listing-specific classification and gate.

1. `alex-act-core`, `alex-act-illustrator-plugin`, both Document Tools
   listings, and `alex-act-enterprise` have completed individually approved
   ONE-migration withdrawals. The two Document Tools listings were evaluated
   together because users must install one instead of the other.
2. `alex-act-ai-operations` is outside this retirement decision under
   [ADR-024](ADR-024-retain-ai-operations-as-independent-plugin.md).
3. No legacy listing may be removed, hidden, or made non-installable until an
   approved Mall-side mechanism provides a reader-visible migration or
   withdrawal surface, and a listing-specific decision records the replacement,
   user impact, rollback, and validation.
4. Local installation checks and local fleet observations are contextual
   evidence only. They do not satisfy an adoption or abandonment gate.

This decision changes no Mall listing, source repository, installed package, or
user profile. It establishes the evidence boundary for a later Mall proposal.

## Implementation Evidence

On 2026-09-19, Mall commit `282978d` added the per-plugin withdrawal
mechanism. Mall commits `1750901` and `8bf0d5a` then withdrew `alex-act-core`.
Mall commit `8ce6cb0` withdrew both mutually exclusive Document Tools listing
identities as one decision. Mall commit `334884f` withdrew
`alex-act-illustrator-plugin` and `alex-act-enterprise`. All five entries are
absent from new installations, remain visible in the catalog, and direct new
users to `alex-act-one@alex-mall`. Their source repositories and existing
installations are unchanged. AI Operations is independently governed by
ADR-024.

## Alternatives Considered

**Retain one all-six adoption gate.** Rejected: a gate that requires an absent
ONE replacement for AI Operations cannot be honestly satisfied, while adoption
is not measurable from the current local-only evidence.

**Withdraw the five migration candidates immediately.** Rejected at adoption:
the Mall had no supported per-plugin withdrawal or redirect mechanism, so
removal would have left users without a migration surface. The mechanism and
the Core and Document Tools withdrawals were subsequently delivered as recorded
above.

**Treat no local installations as public abandonment.** Rejected: the Copilot
registry is one user profile and the fleet scan is one workstation's local
clones; neither enumerates public users.

## Scope

In scope:

- This ADR, ADR-001's retirement gate, the decision register, and Steward's
  backlog, handoff, change history, and curation ledger.

Out of scope:

- Any `Alex_ACT_Plugin_Mall` file, catalog regeneration, listing withdrawal,
  package version, source-repository edit, installed-plugin change, or Scout
  retirement decision.

## Risk and Rollback

The main risk is that a withdrawn package later proves to have a public-user
obligation not met by ONE. That is less harmful than silently leaving new users
on an unmaintained package without a reader-visible transition path. This
governance decision is reversible by a later ADR if a replacement changes the
classification. This Steward implementation makes no additional user-facing
state changes.

## Validation

1. Verify each proposed listing's current catalog state and replacement before
   a future withdrawal proposal.
2. Verify the migration candidate's claimed ONE capabilities against the
   shipped ONE manifest and source, not a historical constellation comparison.
3. Verify the Mall's proposed withdrawal mechanism renders the replacement or
   withdrawal message in the reader-facing catalog before mutating a listing.
4. Run Steward `npm run qa`, coherence, diagnostics for changed files, and
   whitespace checks for this governing-record change.

## Would Revise If

Evidence shows a withdrawn legacy listing has a different public-user
obligation, ONE gains an AI Operations successor, or the owner approves a
different successor or retirement standard for a named listing.