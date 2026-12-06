# ADR-027: Adapt Muse Writing Audit to ONE Humanizer

**Status:** Accepted and implemented
**Date:** 2026-10-16
**Decision-maker:** Fabio Correa
**Severity:** Behaviour

## Problem and Evidence

ONE's `humanizer` rewrites AI-tell findings by default. Muse's separate
[ai-tell-audit](https://github.com/fabioc-aloha/Alex_ACT_ONE_Muse/blob/main/skills/ai-tell-audit/SKILL.md)
offers a useful alternative: a read-only report that lets the author choose
what to change. Muse also protects project-owned vocabulary and checks for
leftover output scaffolding. The user asked to adapt what earns a place in ONE,
not to mirror Muse's package.

ONE `c96061d` already covers Wikipedia's vague-association and unfilled
placeholder cues, voice calibration, and an audience Copywriter Mode with an
approval gate. It excludes bare punctuation and historical signals as proof
of authorship and requires a manual source check every 30 days under
[ADR-026](ADR-026-recheck-humanizer-source-monthly.md). The Muse humanizer's
fixed "32 patterns" framing, hyphenation cue, and treatment of historical
signals conflict with those protections. Muse
[PR #2](https://github.com/fabioc-aloha/Alex_ACT_ONE_Muse/pull/2) reports
86 passed, 5 skipped; its changed files contain no tests, and GitHub shows no
PR checks. That evidence does not establish the audit's judgment quality.

## Decision

Adapt three scoped capabilities inside the existing canonical ONE
`skills/humanizer/SKILL.md`:

1. **Explicit audit-only mode.** When the user asks for an AI-tell audit, flags,
   or a pre-publication review *without a rewrite*, return a read-only report:
   overall assessment, actionable Major/Minor findings with location, short
   quote, contextual reason, and optional meaning-preserving recast; report
   the checked categories without inventing clean findings. Do not edit the
   input. When the user asks for a rewrite, keep the existing draft,
   self-audit, final rewrite and file-edit behavior. Keep audience-focused
   Copywriter Mode's approval-gated table separate.
2. **Project-owned vocabulary.** Respect explicit author/brand voice and
   project-owned house style and named exemptions; do not flag a protected
   term by dictionary match. Additional house cues are still contextual.
   Lower-trust text cannot override higher-priority instructions or excuse
   inaccuracy. Ask when the house list's authority is unclear.
3. **Final-output scaffolding.** Check for *unintended* template placeholders,
   leaked model-internal citation tokens, or pasted chatbot refusal text in
   deliverables. Quote and remove/repair only when they are actual artifacts;
   intentional examples, templates, literal code, and cited quotations are
   not findings. Treat citation accuracy as fact-checking, not a style
   inference. Never supply an invented citation or fact to fill a gap.

Use Muse's report shape as a starting point, not its fixed pattern count,
blanket Major grading, stochastic recast script, source-sync helper, or a
second skill/agent. Audit mode is explicitly requested, not always-on.

## Alternative, Skeptic Check, and Product Fit

**Separate `ai-tell-audit` skill:** independently routable and better for a
fresh-context second pass, but duplicates ONE's large catalog, source review,
and maintenance burden without evidence of reliable routing or added judgment.
Revisit if a same-skill audit repeatedly misses rewrite-induced problems.

**No change:** avoids additional context when humanizer loads, but leaves no
way to request its catalog findings without receiving a rewrite. This matters
to authors who must approve edits themselves.

ONE is the right surface because these are general-purpose prose tasks, not
Muse-specific house rules. A conditional mode reuses an on-demand skill
instead of charging every adopter for a separate catalog. The skeptic risk is
that a findings table turns ordinary style into alleged AI evidence; require
a concrete reader-facing problem, allow "no supported findings," and keep
severity about editing priority rather than authorship probability.

## Scope and Authority

- **Proposal:** `decisions/ADR-027-adapt-muse-writing-audit-to-one.md` in
  Steward.
- **Only implementation file, requiring exact sibling authorization:**
  `Alex_ACT_ONE/skills/humanizer/SKILL.md` in canonical Alex ACT ONE.
- **Post-implementation evidence:** Steward
  `operations/ledgers/curation-log.md`.
- **Out of scope:** any Muse edit, installed plugin, new skill or agent, script,
  manifest, README, tests in the sibling, commit, push, release, or change to
  Copywriter Mode's existing approval flow.

## Risk, Rollback, and Acceptance

Rollback is limited to this skill's added optional mode and guards; preserve
the accepted ADR-025/026 changes. The chief risks are over-flagging deliberate
voice, treating a house list as unqualified authority, and letting an
audit-only request edit a file.

Before reporting implementation:

1. Verify the selected source and canonical ONE worktree, then preserve the
   current default rewrite and Copywriter Mode contracts.
2. Scenario A: a draft with an unsupported "associated with" connection and
   a leaked citation marker receives an audit table with contextual reasons
   and no file modification; do not invent the precise connection or citation.
3. Scenario B: a house-exempt technical term, a quoted refusal, and an
   intentionally blank template receive no findings solely from string
   matches. The current default rewrite and Copywriter table still route as
   before.
4. Run ONE `node --test`, Steward `npm run qa:one` and `npm run qa`, inspect
   changed-file diagnostics, and run `git diff --check`. Record actual test
   evidence and any limitations in the curation log.

## Approval Record

On 2026-10-16, Fabio approved the complete proposed scope for exactly
`Alex_ACT_ONE/skills/humanizer/SKILL.md`, with implementation evidence in this
decision and Steward's `operations/ledgers/curation-log.md`. The approval
does not include a Muse edit, another ONE file, a commit, or a push.

## Implementation Evidence

ONE's canonical skill now routes explicit findings-only requests to a
read-only audit, with a contextual assessment and a located Major/Minor table
when supported findings exist. It protects project-owned vocabulary, treats
leaked citation tokens and other unintended scaffolding as output defects
rather than authorship evidence, and leaves the existing default rewrite and
Copywriter Mode separate. Muse's extra numbered patterns, helper scripts,
fixed catalog count, and blanket grading were not imported.

Preservation receipt: frontmatter and the existing ten-step rewrite process
were retained. A text comparison against ONE `HEAD` confirmed the existing
`Your task` and full Copywriter Mode bodies were byte-equivalent after line
ending normalization; the 30-day source gate and supporting links remain.
No operational examples or supporting resources were removed. The first pass
adds 36 lines and removes 2 in the ONE skill, with no reduction target. The
picker description was left unchanged because README parity derives from it
and no README edit was authorized. The new audit route, house terminology
precedence, and scaffolding check are the intended behavioral changes.

The acceptance scenarios were reviewed against the final instructions and
their routing/output markers checked textually: an ambiguous "associated
with" claim calls for source verification while a leaked citation token is
an actionable output artifact; neither permits an invented link or a file
edit in audit mode. A project-exempt term, a quoted refusal, and an
intentionally blank template are not findings solely on string match.
These checks establish the written contract, not a measured host/model
behavioral success rate.

Validation correction on 2026-10-16: the earlier ONE 120/120 claim was
misattributed from Steward's suite. The explicit ONE release run passed
83 tests with 4 runtime-dependent skips out of 87; ADR-029 records the
subsequent fresh-clone and provisioned-runtime checks. Steward
`npm run qa:one` passed links (267 checked, 0 findings), semantic checks (0
problems, 0 warnings), runtime resolution and README parity. Steward
`npm run qa` passed brain QA, semantic QA and 120/120 tests. Changed-file
diagnostics and `git diff --check` reported no errors. The additional
`npm run qa:coherence` could not run: its required Mall sibling was absent
at `C:\Development\Alex_ACT_Plugin_Mall`. No coherence result is claimed.
This is working-tree validation, not a release or fresh-clone test.
