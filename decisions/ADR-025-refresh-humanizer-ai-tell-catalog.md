# ADR-025: Refresh the Humanizer AI-Tell Catalog

**Status:** Accepted and implemented
**Date:** 2026-10-16
**Decision-maker:** Fabio Correa
**Severity:** Behaviour

## Problem

The Alex ACT ONE humanizer describes a fixed 29-pattern AI-tell catalog based
on Wikipedia's guidance, while the current Wikipedia page has evolved and
includes guidance not clearly represented in that catalog.

## Evidence

The installed Alex ACT ONE `humanizer` skill, last reviewed 2026-09-13,
describes its AI-tell mode as scanning 29 documented patterns and attributes
the catalog to Wikipedia's *Signs of AI writing*. The current page
([Wikipedia: Signs of AI writing](https://en.wikipedia.org/wiki/Wikipedia:Signs_of_AI_writing),
checked 2026-10-16) includes a distinct section on vague expressions of
connection or association. It also discusses overgeneralized source counts and
an "Awards and recognition" heading pattern. The skill's current catalog does
not name the connection/association pattern; the heading pattern appears
specific to Wikipedia article structure and may not belong in a general
humanizer.

Steward previously reviewed a humanizer change under
[ADR-011](ADR-011-adopt-ai-wars-copywriter-improvements.md), which updated the
audience-copy taxonomy. That decision did not audit the AI-tell catalog against
the current Wikipedia page. The source to edit is the canonical Alex ACT ONE
repository, not this installed copy; its current canonical contents and
validation must be checked after authorization and before implementation.

## Decision

Update only the existing AI-tell catalog in the canonical Alex ACT ONE
`skills/humanizer/SKILL.md`. Do not create a separate agent or duplicate the
skill in Steward.

Compare every current Wikipedia pattern section with the skill's catalog.
Retain existing coverage, add or revise only portable and actionable cues,
and exclude or explicitly scope guidance that depends on Wikipedia's
encyclopedic structure. Replace the fixed pattern count in the skill's
description with wording that does not go stale when the catalog changes.

Treat patterns as prompts for contextual review, not proof of AI authorship,
banned words, or automatic rewrite rules. Preserve accurate claims, purposeful
voice, and domain language. Keep AI-tell removal distinct from the skill's
audience-focused Copywriter Mode.

Record the source URL and review date in the skill. Recheck the source before a
humanizer release and no later than 90 days after the approved review; this is
a manual freshness check, not an automated monitor.

## Alternatives Considered

**Create a separate always-on writing agent.** Rejected: the existing on-demand
humanizer already owns this task. A second capability would duplicate its
review and increase the risk of flattening legitimate voice or flagging
ordinary language without evidence.

**Copy every Wikipedia example and phrase into the skill.** Rejected: the
article is a Wikipedia-specific editorial guide, not a validated universal
detector. Mechanical phrase matching would overflag normal writing and would
make the skill brittle as the page changes.

**Leave the catalog unchanged and rely on its existing review cycle.**
Rejected: the skill makes a fixed-count freshness claim, and the current page
has at least one distinct portable pattern not named in its catalog.

## Hypotheses, Disconfirmer, and Skeptic Check

- **H1:** Refresh the existing skill's catalog and its source/freshness
  wording. This fits because the skill already owns AI-tell review and the
  current page provides a concrete source for the catalog.
- **H2:** Add an agent or avoid a catalog change. This is weaker because a new
  agent duplicates an existing capability, while leaving the catalog as-is
  preserves a stale fixed-count claim.
- **Disconfirmer:** If checking the canonical skill shows that the current
  page's portable cues are already covered and the fixed count is not present,
  the proposed edit is unnecessary; stop and amend or withdraw this proposal.
- **Skeptic check:** Wikipedia's examples describe patterns seen in Wikipedia
  edits, not a general-purpose authorship test. Adding every listed cue could
  make the humanizer less accurate outside that context. Adoption therefore
  requires a pattern-by-pattern portability judgment and examples that test
  both a real cue and a legitimate use that should not be flagged.

## Scope and Authority

**Proposal file in Steward:** `decisions/ADR-025-refresh-humanizer-ai-tell-catalog.md`

**Implementation target, only after explicit approval:** the exact file
`Alex_ACT_ONE/skills/humanizer/SKILL.md` in the canonical `Alex_ACT_ONE`
repository.

Out of scope: any new agent, any Steward-local duplicate of the humanizer,
installed user-scope plugin files, other sibling repositories, the Wikipedia
page itself, automated monitoring, and changes to Copywriter Mode.

## Risk and Rollback

The main risk is treating stylistic clues as universal rules, which can erase
author voice, alter meaning, or misclassify ordinary writing. The proposed
portability review, contextual-use boundary, and false-positive scenario are
the mitigations.

Rollback is one change reverting the approved `SKILL.md` edit. No installed
copy, external page, or other repository is changed by that rollback.

## Acceptance Checks

1. Before editing, confirm the canonical skill's contents and working-tree
   state; stop if the proposed diagnosis does not hold.
2. Record every current Wikipedia pattern section as already covered,
   adopted, consolidated with an existing entry, or excluded with a
   scope-specific reason. Do not imply the source list is a universal
   detector.
3. Remove any stale fixed pattern count from the skill description and align
   the source attribution and review date with the final catalog.
4. Review two scenarios: one draft with a supported AI-style cue, and one
   legitimate human or domain-specific passage containing a superficially
   similar cue. The first must receive a contextual review; the second must
   not be flagged solely by a word or structure match.
5. Run the canonical Alex ACT ONE repository's documented validation and
   Steward's `npm run qa:one` against the authorized target. Inspect
   diagnostics for every changed file.
6. After approved implementation, record the exact result and evidence in
   Steward's curation records.

## Approval Record

On 2026-10-16, Fabio approved the exact implementation target
`Alex_ACT_ONE/skills/humanizer/SKILL.md`, with no separate agent and a manual
source recheck before release and within 90 days. No other sibling file or
installed copy was authorized.

## Implementation Evidence

The approved skill no longer claims a fixed count. It adds contextual cues for
vague association and unfilled placeholders, expands the existing
overgeneralization and source-limit patterns, and distinguishes historical
signals from current concerns. It also incorporates Wikipedia's cautions
against authorship judgments from style alone, while scoping its markup,
citation, edit-summary, and encyclopedic-structure patterns to Wikipedia work.
Copywriter Mode remains separate and unchanged.

Two scenarios were reviewed against the updated guidance: a vague
"associated with" relationship is rewritten only when the cited source supports
a more precise statement; an unfilled placeholder is completed only from an
approved source and is otherwise removed or qualified. Intended templates and
legitimate uses of those phrases remain valid.

### Source-to-catalog classification

The section numbers below refer to the Wikipedia page's section tree checked
2026-10-16. Every pattern section is classified; the added entries are
contextual review cues, not authorship indicators.

| Wikipedia section(s) | Disposition |
| --- | --- |
| 1 Caveats; 1.1 AI detection tools; 1.2 Your detection ability | Covered by the false-positive boundary: neither detector output nor style alone establishes authorship. |
| 2.1 Undue emphasis on significance, legacy, and broader trends | Covered by catalog pattern 1. |
| 2.2 Canned emphasis on notability, attribution, and media coverage | Covered by catalog pattern 2. |
| 2.3 Superficial analyses | Covered by catalog pattern 3. |
| 2.4 Promotional and advertisement-like language; 2.4.1 Subtypes | Covered by catalog pattern 4; subtype examples remain context-dependent. |
| 2.5 Vague expression of connection or association | Adopted as the supplemental vague-association pattern. |
| 2.6 Vague attributions and overgeneralization of opinions | Covered by catalog pattern 5, with source-overgeneralization guidance expanded. |
| 2.7 Outline-like conclusions about challenges and future prospects | Covered by catalog pattern 6; generic positive conclusions and signposting are also handled in patterns 25 and 28. |
| 2.8 "Awards and recognition" section | Excluded from general prose review: this is an encyclopedic section-structure cue. |
| 3.1 High density of "AI vocabulary" words | Covered by catalog pattern 7; vocabulary alone is not a finding. |
| 3.2 Avoidance of basic copulatives ("is"/"are" phrases) | Covered by catalog pattern 8. |
| 3.3 Negative parallelisms; 3.3.1 "Not just X, but also Y"; 3.3.2 "Not X, but Y"; 3.3.3 "Y rather than X" | Covered by catalog pattern 9; assess repetition and function, not the construction alone. |
| 3.4 Leads treating Wikipedia lists or broad article titles as proper nouns | Excluded: depends on Wikipedia list/title context, not a general prose tell. |
| 3.5 Rule of three | Covered by catalog pattern 10; a three-part list is not inherently a problem. |
| 4.1 Title case | Covered by catalog pattern 17; apply the project's or publication's style. |
| 4.2 Overuse of boldface | Covered by catalog pattern 15. |
| 4.3 Inline-header vertical lists | Covered by catalog pattern 16. |
| 4.4 Heading errors; 4.4.1 Title heading; 4.4.2 Skipping heading levels; 4.4.3 Overuse of level 1 headings; 4.4.4 Headings only containing other headings | Excluded from AI-tell review: these are document-structure and platform-style checks, not general prose cues. |
| 4.5 Emoji as formatting | Covered by catalog pattern 18; judge purpose and audience. |
| 4.6 Unusual use of tables | Excluded from prose humanization: table choice depends on information structure and task, not authorship. |
| 4.7 Curly quotation marks and apostrophes | Covered by catalog pattern 19; punctuation alone is not evidence. |
| 5.1 Collaborative communication | Covered by catalog pattern 20. |
| 5.2 Hedging disclaimers about source availability and recommended usage | Consolidated with catalog pattern 21; distinguish a useful limitation from boilerplate. |
| 5.3 Phrasal templates and placeholder text | Adopted as the supplemental unfilled-template and placeholder pattern. |
| 6 Markup: 6.1 Use of Markdown (including 6.1.1–6.1.4); 6.2 Broken wikitext; 6.3 Internal formatting and reference markup bugs (including 6.3.1–6.3.6); 6.4 Non-existent or out-of-place categories; 6.5 Non-existent templates (including 6.5.1 Links to searches) | Excluded from general prose review: these concern Wikipedia, Markdown, or model-specific markup artifacts; inspect them only when editing the relevant format. |
| 7 Citations: 7.1 Broken external links; 7.2 Invalid DOI and ISBNs; 7.3 DOIs that lead to unrelated articles; 7.4 Book citations without page numbers or URLs; 7.5 Incorrect or unconventional use of references; 7.6 utm_source= (including 7.6.1 Links to searches); 7.7 Named references declared in references section but unused in article body | Excluded from style diagnosis: citation validity and sourcing require fact-checking; Wikipedia reference syntax is platform-specific. |
| 8 Comment-specific indicators | Excluded: specific to Wikipedia discussion and comment contexts. |
| 9 Edit summaries: 9.1 General examples; 9.2 Canned assurance of adherence to Wikipedia policies and guidelines; 9.3 Procedural statements; 9.4 Citation emphasis; 9.5 Parameter/template/markup emphasis; 9.6 Reference to AfC review | Excluded: edit summaries and AfC process statements are editorial workflow metadata, not general prose. |
| 10.1 Pronounced shift in writing style | Excluded as an authorship inference; compare voice only when the user supplies a sample for voice calibration. |
| 10.2 "Submission statements" in AfC drafts; 10.3 Pre-placed maintenance templates; 10.4 Canned user pages; 10.5 Permissions gaming | Excluded: Wikipedia submission, maintenance, user-page, and policy-manipulation contexts. |
| 10.6 Differences between LLMs | Excluded: model-comparison taxonomy, not a reusable prose cue. |
| 10.7 Biases in content; 10.7.1 Pro-authoritarian bias | Excluded from humanization: substantive bias warrants a separate content and ethics review, not a stylistic rewrite. |
| 11 Signs of human writing: 11.1 Age of text relative to ChatGPT launch; 11.2 Ability to explain one's own editorial choices; 11.3 Syntax | Covered only as a caution against overclaiming authorship; none is used as a positive authorship test. |
| 12 Ineffective indicators | Covered by the false-positive boundary; weak surface features are not findings without a contextual problem. |
| 13.1 Statements about knowledge cutoffs; 13.2 Didactic disclaimers; 13.5 Overuse of em dashes; 13.8 Lexical diversity/elegant variation | Covered as weak or historical cues: patterns 21, 14, and 11 explicitly caution against treating them as current signatures. |
| 13.3 Section summaries; 13.4 Prompt refusal; 13.6 Abrupt cut offs | Excluded as context-dependent or historical signals, not general humanization rules. |
| 13.7 Outdated access-date parameters | Excluded: Wikipedia citation metadata belongs to citation maintenance. |

The remaining top-level headings, 14 See also, 15 Notes, 16 References,
17 Further reading, and 18 External links, are navigation and source apparatus,
not AI-writing pattern sections; they are not catalog entries.

Validation correction on 2026-10-16: the earlier ONE 120/120 claim was
misattributed from Steward's suite. The explicit ONE release run passed
83 tests with 4 runtime-dependent skips out of 87; ADR-029 records the
subsequent fresh-clone and provisioned-runtime checks.
Steward `npm run qa:one` passed links (0 findings), semantic checks (0
problems, 0 warnings), runtime resolution, and README parity. Diagnostics for
the changed skill reported no errors, and `git diff --check` was clean. This
was a working-tree test run, not a fresh-clone release validation.

## Would Revise If

Revisit by 2027-01-14, or earlier if the Wikipedia page removes or materially
changes its relevant guidance, the canonical skill already covers the proposed
gaps, or contextual reviews show repeated false positives attributable to the
new catalog.
