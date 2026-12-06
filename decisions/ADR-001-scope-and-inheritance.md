# ADR-001: Scope and Inheritance

**Status**: Accepted, amended 2026-09-07
**Date**: 2026-09-06
**Decision-maker**: Fabio Correa

## Context

Development on the six-plugin Alex ACT constellation stops. Work moves to
`Alex_ACT_ONE`, a single-install package verified on 2026-09-06 to reach Copilot
CLI, VS Code, and Microsoft Scout from one user-level install.

`Alex_ACT_Steward` governed the constellation and carries 45 decision records,
84 operations files, and 131 constellation files accumulated across that
architecture. Copying them forward would import decisions about a structure that
no longer exists.

## Decision

This repository governs Alex ACT ONE, the Plugin Mall, the ACT framework, and
the adopter fleet. It starts from a curated subset and restates obligations
rather than inheriting them.

### What carried

| Carried | Why |
| --- | --- |
| ACT framework canon: manifesto, cheat sheets, claims registry, failure-modes taxonomy, curation rules | The framework is independent of packaging |
| Seven Steward operating instructions | They govern how this role works, not what it ships |
| Seventeen curation, review, and audit skills. Sixteen as of 2026-09-07, after ADR-002 | They operate the duties |
| Three worker agents: brain auditor, markdown author, context architect | ONE does not provide these. **Superseded 2026-09-07 by [ADR-005](ADR-005-keep-one-agent.md)**: only `brain-auditor` was kept. The claim held for the agent form and not for the capability, which ONE covers with skills |
| Mall, fleet, coherence, and brain-QA tooling | The duties they serve are unchanged |

### What did not carry

| Dropped | Why |
| --- | --- |
| 45 ADRs | Decisions about a structure being frozen. The predecessor remains their record |
| Constellation, operations, architecture, brain, memory, and per-plugin directories | Same |
| Illustrator, document-assembler, and systematic-debugger agents | ONE ships equivalent skills |
| The Steward-side brain-compiler skill | ONE ships `assess-brain` and `compile-brain` |
| `IMPLEMENTING-ACT-IN-ALEX.md` | Describes the constellation's implementation |

## Amendment, 2026-09-07: what left without a decision

A transfer audit compared this repository against the predecessor's
`operations/duties-under-one.md` and against its own QA run on itself. The table
above was incomplete. Four things left with no record either way, which made them
accidents rather than decisions.

| Left unrecorded | Now decided |
| --- | --- |
| The test suite: 15 files, 6 npm scripts, 119 tests | **Dropped, and this is a real loss.** Every suite tested the constellation's structure, so none would run here unmodified. But nothing replaces them, so no check is protected against regression by anything except manual mutation testing. **Partly reversed 2026-09-07 by [ADR-003](ADR-003-prove-every-check.md)** |
| CI: `.github/workflows/brain-qa.yml` | **Dropped as a consequence.** There is nothing to run. `check-latest-ci.cjs` carried anyway and now has no target. Still true: `npm run qa` exists but no workflow runs it |
| Nine `.github/prompts/` entries | **Dropped.** They were verb-prompts for audits the carried skills already cover. `prompt-creator` and `prompt-review` carried and are for authoring new prompts, not for maintaining those nine |
| The docs shell: `index.html`, `manifest.json`, `.markdownlint.json`, `.npmrc`, `SECURITY.md`, `dependabot.yml` | **Dropped deliberately for the shell; the four config files were an oversight.** Their absence left `framework/` carrying nav-strips for a shell that does not exist here, and left markdownlint running its defaults instead of this project's rules |

### Why this matters more than the individual items

The predecessor's checks passed on this repository while four of ten semantic
contracts guarded files it does not ship, and while `framework/` carried 25
broken links. Both checks reported clean. The pattern is the one this lineage
keeps rediscovering: **a check that can only confirm itself proves nothing.**

Dropping the tests removed the layer that would have caught this, and dropping
them silently removed the prompt to notice they were gone.

### Consequences accepted

- No automated regression protection. Mutation testing is manual and unenforced.
  **Superseded 2026-09-07 by [ADR-003](ADR-003-prove-every-check.md)**, which
  adds an enforced mutation suite for the semantic contracts. Coverage for
  `brain-qa.cjs`, `coherence-check`, and the fleet scripts remains open
- `framework/CURATION-RULES.md` still describes constellation governance.
  Restating it is constitutional work and is not authorized by this amendment

## The Eight Duties Under This Scope

Reassessed against measured evidence rather than assumption.

| # | Duty | State |
| --- | --- | --- |
| 1 | Framework authorship | Unchanged |
| 2 | Always-on discipline authorship | Unchanged in substance; ships to ONE |
| 3 | Product curation | Changes character. Was coordinating six repositories; now editorial judgment about one package |
| 4 | Surface adaptation policy | Narrows to documenting per-app differences rather than deciding when a surface earns a fork |
| 5 | Lifecycle and retirement | Becomes the critical path |
| 6 | Mall oversight | Unchanged, and now the largest duty |
| 7 | Fleet visibility | Unchanged. Release coordination shrinks |
| 8 | Reporting | Unchanged |

**Nothing dissolves.** An earlier assessment claimed duty 4 mostly dissolved and
duty 7 shrank sharply. Both were wrong:

- Duty 4 survives because ONE is not uniform across apps. Instructions activate
  per app, Microsoft Scout renames skills with a generated prefix, and the
  GitHub Copilot app is untested.
- Duty 7 survives because the fleet is 16 downstream adopter projects, not the
  constellation repositories. A packaging change does not affect them.

The work does not shrink much. It relocates and gets clearer, because duties 3,
4, and the coordination half of 7 stop being cross-repository problems.

## Retirement Backlog

Duty 5 owns this sequence. Nothing here is authorized yet.

| Item | Gate |
| --- | --- |
| Five legacy migration listing identities | Withdrawn with reader-visible migration routes under [ADR-023](ADR-023-classify-public-legacy-listings-before-withdrawal.md) |
| `alex-act-ai-operations` | Independent plugin lifecycle under [ADR-024](ADR-024-retain-ai-operations-as-independent-plugin.md) |
| `Alex_ACT_Scout` skill package | Its remaining published-user obligations are independently resolved |
| `Alex_ACT_Steward` | Every obligation above resolved |

Each needs a checkable gate before it is recorded as retired.

## Would Revise If

Constellation development resumes, ONE fails to reach publication, a duty
marked unchanged turns out to need a different owner, or this repository begins
accumulating the structure it was created to leave behind.
