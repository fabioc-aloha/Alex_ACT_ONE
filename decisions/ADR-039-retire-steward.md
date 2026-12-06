# ADR-039: Retire Alex_ACT_ONE_Steward and move decisions into Alex_ACT_ONE

**Status:** Accepted
**Date:** 2026-12-06
**Decision-maker:** Repository owner (Fabio Correa)

## Context

Alex_ACT_ONE_Steward was created to govern Alex ACT ONE, the Plugin Mall, the
ACT framework, and the adopter fleet. In practice the release loop never ran
through it: ONE shipped v0.9.x and v0.10.0, and the Mall published its pins,
without Steward updates. Steward's own status page, reviewed 2026-11-05,
still listed ONE as published v0.8.0 with a 0.9.0 candidate when ONE was
already at v0.10.0. Its decision register also drifted: the register table
stopped at ADR-035 while ADR-036 to ADR-038 were already merged.

The coordination work Steward was meant to hold is now done by the owner's
personal assistant (Muse, Freddy) across the family repositories, and the
mechanical integration between the repositories does not pass through
Steward at all: the Mall pins ONE by version and source ref in its
marketplace.json, and ONE's RELEASE-CHECKLIST carries the Muse edition
parity gate.

A separate governance repository that nobody is required to consult before
a release is a second ledger that drifts. The owner decided on 2026-12-06 to
retire it.

## Decision

1. Retire Alex_ACT_ONE_Steward as an operating coordinator. The repository
   is frozen with a retirement notice and archived on GitHub, history
   intact, as provenance for ADR-001 to ADR-038 and the original framework
   documents.
2. Decision records for Alex ACT ONE, the ACT framework, and cross-edition
   matters live in this repository, in `decisions/`, in the same format
   Steward used. Numbering continues at ADR-039; ADR-001 to ADR-038 are
   copied here so the register is complete in one place.
3. The framework documents live in this repository at `docs/framework/`,
   copied from Steward.
4. Edition-specific decisions stay in the edition they govern: Muse
   edition decisions in Alex_ACT_ONE_Muse, Mall decisions in
   Alex_Skill_Mall (its commits and changelog). Cross-edition decisions get
   a record here plus a pointer in the affected edition.
5. Steward's checker and inventory scripts are not moved. ONE's release
   checklist and CI reference none of them (verified 2026-12-06), and ONE's
   own verification gate, package tests, and the Muse edition parity
   checker carry the release gating. The scripts remain available in the
   archived Steward repository if a future decision revives one.
6. Steward's open TODO items are closed by this retirement, each marked
   transferred, closed, or dropped in Steward's closing record. Architect
   maintainer oversight ends; Alex_ACT_ONE_Architect keeps its own plans
   and backlog. Any retired item that becomes relevant again is re-raised in
   the owning repository's backlog, not in Steward.
7. Working state for this family is per repository: AGENTS.md (entry point
   and source-of-truth map), HANDOFF.md (resume point), ROADMAP.md or
   TODO.md (backlog), CHANGELOG.md (completed history). A fresh surface
   (VS Code, Copilot CLI, Scout, Muse) clones the repository and works
   from those files alone.

## Would revise if

- A second maintainer or an external contributor starts working across the
  family repositories and needs a neutral governance home outside the
  product repository.
- An audit or adoption requirement asks for decision records held
  independently of the product they govern.
- The per-repository continuity files prove insufficient for a cold surface
  to resume work, shown by a failed handover that the register in this
  repository would have prevented.
