# ADR-010: Retire the ONE-vs-Constellation Parity Check

**Status:** Accepted
**Date:** 2026-09-10
**Decision-maker:** Fabio Correa

## Context

`scripts/parity-check.cjs`, wired as `npm run qa:one-parity` and folded into
`npm run qa:one`, compares Alex ACT ONE's skills, instructions, and prompts
against seven constellation source repositories (`Alex_ACT_Core`,
`Alex_ACT_Illustrator_Plugin`, `Alex_ACT_Document_Tools`,
`Alex_ACT_AI_Operations`, `alex-act-enterprise`, `Alex_ACT_Brain_Compiler`,
`alex-act-msft`) and reports missing skills and content drift.

[ADR-001](ADR-001-scope-and-inheritance.md) states plainly: "Development on the
six-plugin Alex ACT constellation stops." Those repositories are frozen, not
actively developed, and are not treated as a source of truth for anything ONE
ships going forward. The parity check's premise, that the constellation is an
upstream spec ONE must keep pace with, was true during the 2026-09-06/07
transfer and is not true now.

An end-to-end audit on 2026-09-10 found the check still runs as part of
`npm run qa:one` and its output (13 missing skills, 40 content-drift items at
last run) is easy to misread as a live defect, when it is a frozen-lineage diff
against repositories nothing will ever update again for ONE's benefit.

## Decision

Retire `scripts/parity-check.cjs` and the `qa:one-parity` script entry.
`npm run qa:one` becomes links, semantics, runtime, and README checks.

## Alternatives Considered

**Repoint it at a different baseline** (for example, ONE's own prior release
tag). Rejected: that is what `git diff`/changelog already answers, and no other
authoritative external spec exists to diff ONE's skill set against. Inventing
one would be curation bias with no signal behind it.

**Keep it and document the output as historical noise.** Rejected: a check
whose output must be mentally discounted every time it runs is worse than no
check, per this repository's own recurring finding that self-confirming checks
are a defect class, not a feature.

## What is not lost

The transfer-completeness question this script existed to answer is closed: see
[TODO.md](https://github.com/fabioc-aloha/Alex_ACT_ONE_Steward/blob/main/TODO.md). The 59-skill count was cross-verified against the
constellation union during the transfer itself. Nothing ongoing depends on the
constellation as a live spec, and nothing will be added there for ONE to catch
up on, per ADR-001.

## Risk and Rollback

No test suite exercises `parity-check.cjs`; no semantic contract requires its
existence. It remains recoverable from git history if a future audit needs a
one-time snapshot comparison against the frozen constellation.

## Verification

`npm run qa:one` exits 0 without the parity leg. `npm run qa` is unaffected.

## Would Revise If

Revise if constellation development resumes, or if a genuine ongoing need
emerges to diff ONE's skill set against an external baseline that is not simply
ONE's own release history.
