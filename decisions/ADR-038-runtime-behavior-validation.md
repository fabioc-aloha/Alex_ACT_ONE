# ADR-038: Add Runtime Behavior Validation to Steward Duties

**Status:** Proposed
**Renumbered:** proposed as ADR-025 in PR #2 (2026-10-04); renumbered to ADR-038 at merge on 2026-12-06 because ADR-025 had been taken on main in the interim.
**Date:** 2026-10-04
**Decision-maker:** Fabio Correa
**Severity:** Constitutional

## Context

The ONE lineage governs at build and release time: the Steward curates the
framework, audits coherence and currency, gates Mall publication, and keeps
retirement records. The AlexFleetPortfolio pipeline adds a Responsible-AI
review before anything publishes. All of this verifies the artifact. None of
it watches the agent while it works.

UiPath's Runtime Checker (October 2026) established the pattern the
enterprise now expects: agent behavior validated continuously against policy
during execution, not just at build time. The Senate's AI Agent
Accountability Act (October 2026) proposes criminal liability for agent-caused
harm, which moves runtime safeguards from best practice to the question asked
before deployment. An agent fleet that cannot show what its agents did, and
whether that matched policy, will not survive an enterprise security review.

## Decision

Add runtime behavior validation as a Steward duty, alongside framework
authorship, curation, fleet visibility, and reporting:

1. **Define a checkable behavior contract for ONE heirs.** Tool-use
   allowlists, data-exfiltration guards, calibration markers on uncertain
   output, and explicit consent before irreversible actions. The contract is
   versioned with the framework, not per project.
2. **Require periodic attestation.** Heirs report behavior telemetry against
   the contract on a schedule the Steward sets. The Steward keeps the ledger;
   gaps are findings, not mysteries.
3. **Keep it advisory first.** Validation reports; it does not block. Blocking
   comes only after the contract and the telemetry prove stable, by a later
   ADR.

This changes no ONE source, Mall metadata, or installed package. It adds a
duty, a contract document, and a ledger.

## Alternatives Considered

**Build-time governance only (status quo).** Rejected: curation and release
gates cannot see what an agent does in production, which is exactly what
enterprise reviewers and proposed regulation now ask about.

**Adopt UiPath Runtime Checker directly.** Rejected: it is a different
platform's control plane. The pattern transfers; the implementation does not.

**Blocking enforcement from day one.** Rejected: premature blocking on an
unproven contract would punish legitimate agent behavior. Advisory first,
blocking by a later ADR once the telemetry is trustworthy.
