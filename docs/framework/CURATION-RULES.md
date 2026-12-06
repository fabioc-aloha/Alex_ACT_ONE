<!-- markdownlint-disable MD041 -->
<!-- MD041: Banner SVG is the established first-line convention across framework docs. -->
<!-- banner-strip -->
![ACT — Curation Rules](assets/banner-act.svg)
<!-- /banner-strip -->

# ACT — Curation Rules

**Editorial authority**: ONE Steward, from 2026-09-06.

This directory holds the canonical ACT framework: the manifesto, the ten tenets,
the claims registry, the failure-modes taxonomy, and the cheat sheets. ONE
Steward is the sole editorial authority for it.

The framework does not depend on how it is packaged, which is why it transferred
intact when the six-plugin constellation was frozen. The predecessor repository
remains the record for that architecture and holds the lineage that preceded this
one. See [ADR-001](../../decisions/ADR-001-scope-and-inheritance.md).

## Governance

Framework edits follow a proposal-first protocol.

| Step | Owner | Gate |
| --- | --- | --- |
| 1. Identify candidate change | ONE Steward | None |
| 2. **Write a change proposal** to `decisions/act-framework-YYYY-MM-DD[-NN].md` | ONE Steward | The proposal lists every file, the diagnosis, and the change before any edit. A full ACT pass is mandatory: framework changes are high stakes |
| 3. **Wait for approval** | Fabio Correa | No edits without an explicit approval, full or per item |
| 4. Apply approved changes | ONE Steward | ACT pass markers in the commit body, `qa:brain` and `qa:semantic` clean |
| 5. Append to [brain-qa-changelog.md](https://github.com/fabioc-aloha/Alex_ACT_ONE_Steward/blob/main/operations/ledgers/brain-qa-changelog.md) | ONE Steward | One row per shipped change, citing the proposal |
| 6. Update `CLAIMS-REGISTRY.md` if a load-bearing claim changed | ONE Steward | Same commit as the source change |
| 7. Publish release communication if adopters can see the change | The owning repository's release notes | Framework changes that alter how adopters reason must be announced |

There is no mirroring step. Alex ACT ONE ships one payload that reaches every
host, so a framework change has one destination rather than several.

## What lives here

| File | Change cadence |
| --- | --- |
| `ACT-MANIFESTO.md` | Rare. Evidence-driven proposal or a scheduled review |
| `ACT-CHEAT-SHEET.md` | Tracks the manifesto |
| `CLAIMS-REGISTRY.md` | Append-only. Every load-bearing claim gets an ID and a falsifier |
| `CRITICAL-THINKING-FAILURE-MODES.md` | Evidence-driven, from real adopter feedback |
| `EPISTEMIC-INTEGRITY-CHEAT-SHEET.md` | Tracks the brain self-audit muscle |
| `CURATION-RULES.md` | This file. When the protocol or the authority changes |
| `README.md` | When the file inventory changes |

ONE Steward owns every row.

## What does not live here

- **Always-on operational instructions** (`act-pass`, `epistemic-calibration`,
  `pii-memory-filter`, `system-prompt-skepticism`, `terminal-command-safety`,
  `critical-thinking`, `problem-framing-audit`, `reliance-nudges`,
  `lint-discipline`). Those ship in Alex ACT ONE. This directory is the *why*;
  the instructions are the *how* and *when*
- **Adopter-facing skill bodies.** Those ship in Alex ACT ONE. The skills in this
  repository's `.github/skills/` operate the governance duties and are not
  shipped to adopters
- **Plugin Mall content.** The Mall is independent. The framework may reference
  it and does not depend on it

## Why authority is stated separately

Framework content is different in kind from operational code, and from
operational instructions. A bad rename in `act-pass.instructions.md` is annoying.
A bad tenet edit in `ACT-MANIFESTO.md` rewrites the discipline itself.

Adopters depend on the manifesto being stable. If Tenet IV's meaning drifts, the
entire ACT pass shifts underneath everyone using it, and nothing in the runtime
would report that as a defect.

The proposal-first gate exists to make framework changes deliberately slow. It is
the discipline that stops sole authority from becoming permission to move fast on
the one thing that should not move fast.

## Falsifiability

This protocol is wrong if:

1. Within 90 days a framework change ships with no proposal and causes confusion
   downstream. Proposal-first was bypassed and the gate failed
2. Proposals accumulate unactioned because the gate is too heavy. The protocol is
   friction rather than discipline
3. `CLAIMS-REGISTRY.md` falls more than one release behind the manifesto.
   Registry drift breaks Tenet X, which requires the discipline to apply to itself

Mitigation: track each in
[brain-qa-changelog.md](https://github.com/fabioc-aloha/Alex_ACT_ONE_Steward/blob/main/operations/ledgers/brain-qa-changelog.md), tagged
`[ACT-CURATION]`.
