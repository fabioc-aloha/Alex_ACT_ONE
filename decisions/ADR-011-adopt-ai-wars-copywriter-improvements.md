# ADR-011: Adopt AI Wars Copywriter Improvements

**Status:** Accepted
**Date:** 2026-09-13
**Decision-maker:** Fabio Correa

## Problem

Adopt the portable copy-review improvements demonstrated in AI Wars of 2026
without importing that publication's audience-specific language rules or its
project-owned review ledger into Alex ACT ONE.

## Evidence

AI Wars' `docs/WORKFLOW.md` and `uat/COPY-REVIEW-PATTERNS.md` add a sixth
`[naturalness]` finding type for copy that is grammatical but awkward in
isolation. They also require a read-aloud check for titles, subtitles,
headings, labels, and short card text.

Alex ACT ONE's `skills/humanizer/SKILL.md` already contains the three-phase
sweep, close-read, and harvest workflow, including a multi-line control scan.
Its taxonomy names only five tags and its worked example does not demonstrate
the isolated-copy check.

## Decision

Update these files in the `Alex_ACT_ONE` sibling repository:

| File | Proposed change |
| --- | --- |
| `skills/humanizer/SKILL.md` | Add `[naturalness]` to the Copywriter Mode taxonomy and require an isolated-copy read-aloud check for titles, subtitles, headings, labels, and short card text. |
| `skills/humanizer/examples/copywriter-mode-example.md` | Demonstrate one `[naturalness]` finding in the hero-review table and include it in the stated review scope. |

Do not change `references/copywriter-sweep-patterns.md`: naturalness is a
semantic judgment, not a phrase family that can be safely added to a
mechanical seed list.

## Alternatives Considered

**Copy AI Wars' complete copy-review workflow and pattern ledger.** Rejected:
the runtime already carries the reusable workflow. AI Wars' ESL-professional
audience, American-English convention, spaced-dash style, and phrase decisions
are publication-owned evidence, not universal behavior.

**Leave the runtime unchanged and retain the improvement only in AI Wars.**
Rejected: the runtime's five-tag taxonomy conflicts with the installed
audience-copy instruction, which already names `[naturalness]`; readers of
other projects would not get the proven isolated-copy test.

## Skeptic Check and Counterfactual

The specific AI Wars wording could be overfit to a long-form publication. The
proposal therefore transfers only the general question a fluent editor can
answer for any reader-facing surface: whether copy sounds natural when read
without its supporting paragraph. It does not transfer any source phrase,
audience assumption, or spelling rule.

If naturalness cannot be distinguished from the existing five tags in actual
review output, the additional tag would create classification noise rather
than improve decisions. In that case, revert both runtime files.

## Scope and Rollback

In scope: the two exact `Alex_ACT_ONE` files listed above and the applicable
Steward curation records.

Out of scope: AI Wars files, all AI Wars phrase decisions, any spelling or
punctuation convention, mechanical sweep patterns, installed-plugin output,
and other sibling repositories.

Rollback is one commit reverting the two `Alex_ACT_ONE` files. No stored data,
public API, or runtime code changes are involved.

## Acceptance Checks

1. The taxonomy in `skills/humanizer/SKILL.md` lists six single tags including
   `[naturalness]` and explains that it covers grammatical but awkward copy.
2. The workflow explicitly applies the isolated-copy check to titles,
   subtitles, headings, labels, and short card text.
3. `examples/copywriter-mode-example.md` includes one independently
   approvable `[naturalness]` row.
4. Alex ACT ONE's documented validation command passes after the change.
5. From Steward, `npm run qa:one` passes and diagnostics for every changed
   file are clean.

## Approved Scope

Approval authorized edits only to these exact files in `Alex_ACT_ONE`:
`skills/humanizer/SKILL.md` and
`skills/humanizer/examples/copywriter-mode-example.md`.

## Approval Record

On 2026-09-13, Fabio approved updating `skills/humanizer/SKILL.md` only. The
worked-example change remains unapproved and is not part of this implementation.

On 2026-09-13, Fabio approved the worked-example update and completion of this
decision record.

## Implementation Evidence

`skills/humanizer/SKILL.md` now lists `[naturalness]` as its sixth taxonomy
tag, defines the isolated-copy check, and carries a 2026-09-13 review stamp.
Focused text assertions and Steward's `npm run qa:one` both passed on
2026-09-13. `skills/humanizer/examples/copywriter-mode-example.md` now includes
an independently approvable `[naturalness]` H1 row and names naturalness in its
review scope. All acceptance checks passed on 2026-09-13.

## Amendment, 2026-09-13

This record's "Would Revise If" condition fired the same day it was accepted.

A comparison of the installed user-level payload against the canonical
repository found that
`~/.copilot/installed-plugins/_direct/fabioc-aloha--Alex_ACT_ONE/skills/humanizer/SKILL.md`
**already carried a six-tag taxonomy including `[naturalness]`**, with a richer
definition, a fuller isolated-copy test, and Phase 2 close-read integration.
Its modification time was 2026-09-13 15:56, and its wording traces to AI Wars'
`uat/COPY-REVIEW-PATTERNS.md`. The installed skill had been edited in place by
another project's session, bypassing the canonical repository and its QA.

The Evidence section above checked only the canonical repository and reported
that absence as the product's state. Verifying absence in one artifact is not
evidence of absence in the runtime.

**Resolution.** Canonical is now the union of both versions rather than either
one. It adopts the installed definition, the installed read-aloud test and its
tag-routing rule, and the installed Phase 2 additions; it keeps the broader
surface list, the frontmatter and scope references to naturalness, the
six-tag consistency corrections, and the worked-example row, none of which the
installed copy had. The decision itself stands; only its evidence was
incomplete.

## Would Revise If

Revise this proposal if a target-repository check shows that `[naturalness]`
already exists with an equivalent isolated-copy test, or if real review output
shows that the tag cannot be reliably distinguished from the existing
taxonomy.