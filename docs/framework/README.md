<!-- markdownlint-disable MD041 -->
<!-- MD041: Banner SVG is the established first-line convention across framework docs. -->
<!-- banner-strip -->
![ACT — Artificial Critical Thinking](assets/banner-act.svg)
<!-- /banner-strip -->

# ACT Framework Canon

The canonical ACT framework: the manifesto, the ten tenets, the claims registry,
the failure-modes taxonomy, and the cheat sheets. Duty 1 in
[operations/duties.md](https://github.com/fabioc-aloha/Alex_ACT_ONE_Steward/blob/main/operations/duties.md).

This is the *why*. The always-on instructions that operationalize it are the
*how* and *when*, and they ship in `Alex_ACT_ONE` rather than living here.

## Contents

| File | What it is | Read it when |
| --- | --- | --- |
| [ACT-MANIFESTO.md](ACT-MANIFESTO.md) | The framework argument and the ten tenets | You need the reasoning behind a discipline, not just the rule |
| [ACT-CHEAT-SHEET.md](ACT-CHEAT-SHEET.md) | One-page operational reference | You need the marker vocabulary or pass structure at speed |
| [CLAIMS-REGISTRY.md](CLAIMS-REGISTRY.md) | Every load-bearing claim, with an ID and a falsifier | You are checking whether a claim has evidence behind it |
| [CRITICAL-THINKING-FAILURE-MODES.md](CRITICAL-THINKING-FAILURE-MODES.md) | Taxonomy of how reasoning fails | You are diagnosing a reasoning defect rather than a code defect |
| [EPISTEMIC-INTEGRITY-CHEAT-SHEET.md](EPISTEMIC-INTEGRITY-CHEAT-SHEET.md) | One-page brain self-audit reference | You are auditing a brain, including this one |
| [CURATION-RULES.md](CURATION-RULES.md) | Who may edit this canon and under what gate | Before changing anything in this directory |

## Change gate

Framework edits are constitutional. A bad rename in an instruction file is
annoying; a bad tenet edit rewrites the discipline. Changes require a proposal,
explicit approval, a full ACT pass, and a row in
[brain-qa-changelog.md](https://github.com/fabioc-aloha/Alex_ACT_ONE_Steward/blob/main/operations/ledgers/brain-qa-changelog.md).

[CURATION-RULES.md](CURATION-RULES.md) holds the full protocol.

## Relationship to ONE

Alex ACT ONE ships the runtime that applies this framework. The framework does
not depend on how it is packaged, which is why it transferred intact when the
six-plugin constellation was frozen. See
[ADR-001](../../decisions/ADR-001-scope-and-inheritance.md).
