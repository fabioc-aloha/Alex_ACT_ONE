---
name: deep-review
description: "Select the canonical code-review deep mode for high-stakes changes requiring independent perspectives and evidence-backed synthesis. Preserve read-only review; do not require a fixed number of agents or models."
lastReviewed: 2026-07-28
---

# deep-review

Compatibility entrypoint for evidence-backed independent review perspectives.

Load and follow `code-review` in **deep** mode before proceeding. Pass the original inputs and constraints; use its selected reference and output contract. Do not copy its procedure or load this alias again from the owner.

If the owner is unavailable, report the missing capability. If the task does not depend on the missing mode, proceed with direct analysis and note the limitation; stop only when the missing mode is the task. This alias grants no additional write, installation, or publication authority.
