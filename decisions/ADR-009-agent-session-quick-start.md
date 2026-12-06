# ADR-009: Session Quick Start and Instruction Floor

**Status:** Accepted
**Date:** 2026-09-10
**Decision-maker:** Fabio Correa

## Context

`AGENTS.md` only carried a continuity stub. A fresh agent had to reconstruct
Steward's ownership boundary, authoritative sources, validation commands, and
cross-repository constraints from unrelated documents.

The project Copilot instructions already carried essential operating rules, but
also repeated orientation information that is better read once at session start.

## Decision

Use `AGENTS.md` as the concise session quick start. It directs agents to current
state in `HANDOFF.md`, authoritative project documents, relevant validation, and
the boundary between Steward and its siblings.

Keep `.github/copilot-instructions.md` as a compact always-on invariant layer.
It retains only ownership, approval, authorization, reporting, and verification
constraints that must not depend on an agent completing a session-start read.

## Alternatives Considered

Delete `.github/copilot-instructions.md` and rely on a one-time `AGENTS.md`
read. This loses because session-start reads are not enforced by every host,
while missed approval or cross-repository constraints can cause consequential
unauthorized changes.

Keep the existing detailed project instructions and add a quick start. This
duplicates the same information across two active surfaces and will drift.

## Scope

- `AGENTS.md`
- `.github/copilot-instructions.md`
- `operations/ledgers/curation-log.md`

No sibling repository will change. `HANDOFF.md` remains the source for volatile
session state and open work.

## Risk and Rollback

The risk is an overly thin invariant layer that lets a host miss a required
constraint. Roll back by restoring the prior `AGENTS.md` and project instruction
contents from the parent commit.

## Verification

Run `npm run qa` and inspect editor diagnostics for every changed file. Review
the resulting quick start against a fresh-session question: can an agent locate
current state, authority boundaries, relevant guidance, and validation without
guessing?

## Would Revise If

Revise if a session misses an approval, sibling authorization, or reporting
requirement because it was removed from the always-on instruction floor, or if
agents routinely need guidance not linked from `AGENTS.md` to begin work.