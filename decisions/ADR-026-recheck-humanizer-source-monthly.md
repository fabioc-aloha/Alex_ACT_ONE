# ADR-026: Review Humanizer Source Every 30 Days

**Status:** Accepted and implemented
**Date:** 2026-10-16
**Decision-maker:** Fabio Correa
**Severity:** Behaviour

## Problem and Evidence

The user wants the canonical Alex ACT ONE humanizer checked against Wikipedia's
living [Signs of AI writing](https://en.wikipedia.org/wiki/Wikipedia:Signs_of_AI_writing)
guide every 30 days, rather than every 90 days. The current
`Alex_ACT_ONE/skills/humanizer/SKILL.md` says "before release and at least every
90 days"; [ADR-025](ADR-025-refresh-humanizer-ai-tell-catalog.md) approved that
manual cadence. Its source-to-catalog mapping remains a useful baseline.

On 2026-10-16, a live MediaWiki API section-tree check matched ADR-025's
classified sections, including the connection/association and placeholder
sections and the ineffective and historical indicator sections. Direct reads
of those article sections confirmed the new contextual cues and the caveat
against judging authorship from style alone. The canonical skill has two
material mismatches: pattern 19's before and after examples are identical and
its blanket curly-quote claim ignores the article's explicit warning that
curly quotes are common in human-authored, professionally edited work; pattern
26's proposed removal of ordinary compound-modifier hyphens can damage
grammar and is not a current article pattern. This is a focused verification,
not proof that every example and claim in the entire skill is source-backed.

## Decision

Change only `Alex_ACT_ONE/skills/humanizer/SKILL.md` in the sibling canonical
repository. Require a **manual** comparison of
the current source at least once per rolling 30-day interval and before a
humanizer release. When the skill is used and the last source check is older
than 30 days, check the article before claiming the catalog is current;
if the source cannot be reached, disclose that the check is overdue and do
not pretend it ran. Compare current sections with the catalog, record a
check date and next due date, and propose updates for portable changes through
the normal approval path. If no relevant source changes occurred, record that
result without changing catalog rules or `lastReviewed` solely to reset a date.
The first review was 2026-10-16; the next is due by 2026-11-15. A skill rule
cannot schedule itself or guarantee a background check when nobody invokes it;
this decision does not authorize a scheduler or an installed-plugin edit.

Correct pattern 19's identical examples and make its wording consistent with
the source's false-positive warning and the publication's typography policy.
Remove pattern 26's unsupported hyphenation heuristic and damaging rewrite,
while retaining any independently useful clarity guidance only if justified
in context. Preserve the existing AI-tell and Copywriter Mode boundaries.

## Alternative and Skeptic Check

An automated monthly job could detect changes without a human invoking the
skill, but would require a new owner, network policy, scheduling, and a
separate approval and test surface. Manual rechecking within the existing
skill is simpler and matches the prior decision, although it cannot guarantee
calendar-timed execution. If the user requires unattended checks, stop and
seek a separate automation decision instead of claiming this rule delivers it.

The strongest objection to the two catalog corrections is that patterns 19
and 26 came from the original upstream humanizer and may be useful in some
styles. Their current universal wording and pattern 26's ungrammatical rewrite
nevertheless create false positives. The criterion is whether a passage is
clearer and still conforms to the intended style, not whether it contains a
typographic feature. If direct article evidence or a valid audience-specific
style requirement supports a stronger rule, revise this proposal.

## Scope, Risk, Rollback, and Checks

- **Proposal file:** `decisions/ADR-026-recheck-humanizer-source-monthly.md`
- **Implementation file requiring separate exact authorization:**
  `Alex_ACT_ONE/skills/humanizer/SKILL.md`
- **Post-implementation record:** `operations/ledgers/curation-log.md` in
  Steward, with the actual approval and validation evidence.
- **Out of scope:** a new agent, scheduler, installed plugin, Copywriter Mode,
  other sibling files, and retroactive changes to ADR-025's historical record.
- **Risk:** a manual interval may lapse when the skill is not invoked; a source
  change may be Wikipedia-only or a false positive. Report the actual last
  check and never silently import a pattern as a universal authorship test.
- **Rollback:** revert only the new edits to the authorized skill file and
  preserve the accepted historical decision and curation evidence.
- **Checks:** compare the live section tree and the three relevant source
  passages with the edited skill; test a legitimate use of typographic quotes
  and grammatically hyphenated compounds against the new guidance; verify an
  overdue or unreachable source does not yield a "current" claim; run Alex ACT
  ONE's `node --test`, Steward `npm run qa:one` and `npm run qa`, plus
  diagnostics for every changed file and `git diff --check`.

## Approval Record

On 2026-10-16, Fabio explicitly approved the 30-day manual recheck and both
bounded catalog corrections in the exact canonical
`Alex_ACT_ONE/skills/humanizer/SKILL.md` file. This did not authorize an agent,
scheduler, installed-plugin edit, commit, push, or another sibling file.

## Implementation Evidence

The authorized skill retains the original 29-pattern numbering and Copywriter
Mode. Its attribution now requires a manual article comparison before release
and at least every 30 days, specifies the last check (2026-10-16) and next due
date (2026-11-15), and requires an overdue/unavailable disclosure rather than
a false freshness claim. Pattern 19 has a real typography example and names
the source's ordinary human use of curly quotation marks. Pattern 26 no longer
labels consistent hyphenation as AI evidence or removes grammatical compound
hyphens. An author choosing curly quotes or correctly hyphenating "high-quality
report" should now pass the false-positive check; an overdue source check
cannot be reported as current without accessing the article.

The live article section tree still matches ADR-025's coverage map. Direct
article-source reads verified the connection, quotation-mark, source-limit,
placeholder, ineffective-indicator, and historical-indicator guidance. The
full catalog has not been independently line-audited against all article
examples; this verification covers those sections and the new corrections.

Validation correction on 2026-10-16: the earlier ONE 120/120 claim was
misattributed from Steward's suite. The explicit ONE release run passed
83 tests with 4 runtime-dependent skips out of 87; ADR-029 records the
subsequent fresh-clone and provisioned-runtime checks. Steward
`npm run qa:one` passed links (267 checked, 0 findings), semantic checks
(0 problems, 0 warnings), runtime resolution and README parity. Steward
`npm run qa` passed brain QA, semantic QA and 120/120 tests. A targeted
contract check confirmed the 30-day interval, overdue/offline response and
both corrected examples; changed-file diagnostics and `git diff --check`
were clean. This is working-tree validation, not release validation.
