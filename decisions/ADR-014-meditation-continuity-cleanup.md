# ADR-014: Meditation Saves and Reconciles Session Continuity

**Status:** Accepted, amended 2026-09-18
**Date:** 2026-09-18
**Decision-maker:** Repository owner
**Severity:** Constitutional (bounded persistence authorization)

**Current decision:** The approved
[capability-first amendment](#capability-first-amendment-approved) governs.
It stops meditation's episodic writes and retains four-record continuity plus
capability recommendations. The initial capture design and its receipt below
are historical: they were implemented locally but superseded before release.

## Context

Make an explicit meditation request preserve session changes and lessons,
reconcile unfinished work, and leave a concise restart guide without turning
the handoff into a changelog.

The user selected canonical workflow revision plus Steward continuity cleanup,
then explicitly approved ADR-014 and every file listed below on 2026-09-18.

Evidence read on 2026-09-18:

- ONE's meditation skill explicitly says invocation is not consent to write.
  Its chronicle is optional and its handoff update is limited to session end.
- The meditate prompt repeats the approval gate and requires compaction even
  when no new learning emerged, without a persistence verification gate.
- The session-health instruction includes completed work in handoff contents.
- Steward's handoff contains release history, prior investigations, historical
  test counts, and a long pending queue. Its TODO is a closed transfer record
  that redirects active work back to the handoff.
- ADR-009 already makes AGENTS a session quick start, not a session journal.
  ONE's bootstrap AGENTS and HANDOFF templates provide a minimal starting point.

Prior-fix evidence: ONE commit `6d9b4de` consolidated surface continuity into
meditation. Steward ADR-009 established the quick start; `d57ff75` refreshed
handoff and `fcb2056` corrected stale source-of-truth claims. The current
handoff still contains the accumulated history, so another refresh alone
would not remove the cause.

## Decision

This initial decision is superseded by the capability-first amendment below.

An explicit request to run meditation authorizes routine, minimized continuity
writes in the current repository, subject to repository rules and privacy
constraints. A suggestion to meditate is not authorization. A request to
revise the skill is not itself an invocation of the resulting workflow.

Persist these separate records:

| Artifact | Responsibility |
| --- | --- |
| `.github/episodic/meditation-YYYY-MM-DD-<topic>.md` | Session outcomes, decisions, lessons, failures, verification, and links; automatically save meaningful changed session state, even without a novel reusable pattern |
| Existing project changelog, otherwise root `CHANGELOG.md` | Dated completed-change history, distinguished as local/unreleased or released; no fabricated SHAs or publication claims |
| Existing authoritative task list, otherwise root `TODO.md` | Open actionable work, blockers, pending decisions, and next steps; close only with evidence and preserve unresolved entries |
| Root `HANDOFF.md` | Current objective, restart-critical state, blockers, next action, latest relevant verification, and links; not history or a duplicate backlog |
| Root `AGENTS.md` | Stable orientation and links to the above; preserve unrelated guidance and change only continuity routing that needs repair |

Do not create duplicate task systems or competing release changelogs. Preserve
existing project conventions. If an existing changelog is release-only, keep
non-release session history in episodic memory and follow that project's
release policy.

### Execution Order

1. Read working-tree state, applicable guidance, existing records, and session
   evidence. Inventory changes, completed tasks, unresolved tasks, and lessons.
2. Check for duplicates; separate reusable behavior candidates from factual
   continuity deposits. Filter sensitive data before any write.
3. Save episodic outcomes and change history first. If preservation fails,
   stop cleanup and report the failure; do not compact or claim completion.
4. Reconcile task lists. Deduplicate equivalent tasks, preserve unique details,
   and move completed-item evidence to history before removing it from active
   lists. Cancellation requires an explicit decision, not inactivity.
5. Replace historical handoff material with links. Retain restart-critical
   details, pending authorization, and a concrete next action.
6. Check AGENTS continuity routing. Repair only missing or stale routing when
   authorized; never rewrite project authority or unrelated instructions.
7. Read back the persisted files, check links and repository validation,
   account for every original open task, and report exact writes or blockers.
   On repeat with no new state, make no duplicate entry.
8. Compact only through an available host capability after successful
   persistence verification and applicable authorization. Otherwise report that
   compaction was not performed; never claim a slash command ran as prose.

No automatic native user/repo memory writes, new behavioral rules, commits,
pushes, publication, installed-plugin edits, sibling writes, or fleet mutations
are granted by meditation. Reusable capabilities retain their approval gates.
Repository policy can further constrain continuity writes; surface that limit.

## Alternatives and Skeptic Check

Keep per-file approval and optional chronicles: strongest protection against
unwanted persistence, but fails the requested routine cleanup and leaves the
known split between history and active state unresolved.

Make every session silently persist: captures more, but lacks an explicit
trigger, increases noise, and broadens consent beyond the request. Rejected.

Keep all information in handoff: offers one place to look, but fresh sessions
must sort historical claims from active state. That is the observed failure.

The serious objection is that automatic cleanup can lose the very context it
is meant to preserve. History-first writes, task accounting, explicit unknowns,
readback, and a no-op repeat are required safeguards, not optional polish.

Counterfactual: if history were already separate and all tasks were reconciled,
meditation should make no churn merely to demonstrate activity.

## Exact Scope

Canonical sibling `Alex_ACT_ONE`, only these files:

- `skills/meditation/SKILL.md`
- `prompts/meditate.prompt.md`
- `instructions/session-health-monitoring.instructions.md`
- `skills/bootstrap-project/resources/AGENTS.md`
- `skills/bootstrap-project/resources/HANDOFF.md`

Steward:

- This ADR and `decisions/README.md`
- `AGENTS.md`
- `HANDOFF.md`
- `TODO.md`
- New `CHANGELOG.md`
- New `.github/episodic/meditation-2026-09-18-continuity-cleanup.md`
- New `.github/episodic/continuity-baseline-2026-09-18.md`, a clearly historical
  preservation of the pre-cleanup handoff and closed TODO record
- `operations/ledgers/curation-log.md`

The baseline preserves old statements as dated evidence, not fresh validation.
New changelog entries summarize changes and link to the baseline and existing
chronicles rather than repeat the entire narrative.

Out of scope: ACT canon, Brain QA changelog, installed plugin caches, Mall
delivery, release/version metadata, native memory, unapproved backlog fixes,
and all other sibling files. Do not commit, push, publish, or reinstall.

## Preservation Receipt

Retain review, extraction, duplicate checks, routing to capability authoring,
privacy filtering, native-memory approval, cross-project boundaries,
post-mortems, longer-cycle options, relative links, and falsifiability.

Deliberately change invocation authority for local continuity only; make
changed-state chronicle and cleanup mandatory on explicit invocation; separate
history, tasks, and handoff; gate compaction on verified persistence.

Do not perform a compression pass. Existing operational examples and
post-mortem structure remain; replace only the obsolete handoff example.
Descriptions shown in pickers remain unchanged in this revision.

## Risk and Rollback

Archive before pruning. Do not infer completed tasks from age or historical
green tests. Preserve concurrent changes and stop if edits conflict.

Rollback units are the five canonical workflow/template files, and Steward's
three active continuity files. Restore only this change's hunks with approval;
keep newly written historical evidence. Never reset unrelated work.

## Executable Acceptance Checks

- Steward: `npm run qa`, `npm run qa:one`, and `npm run qa:coherence`.
- ONE: `node --test`, as specified by its release checklist, in the working
  tree for this non-release change. A future release still requires the
  checklist's fresh-clone and other release gates.
- `git diff --check` in both repositories and editor diagnostics for every
  changed file.
- Compare archived baseline text with pre-edit HANDOFF and TODO, normalized
  only for line endings; enumerate every old unchecked task and map it into
  TODO, with no silently dropped entry.
- Check that every local Markdown link introduced resolves and that both
  bootstrap templates retain their existing sections/managed markers.
- Check handoff has no shipped-history or full-backlog section, and that
  AGENTS points to handoff, tasks, history, and episodic memory.

Semantic scenarios to review before completion:

1. Changed session, no reusable insight: save factual episodic outcomes,
   update history/tasks/handoff, do not invent a new skill.
2. Second invocation, no intervening change: no duplicate record or timestamp
   churn; existing unresolved tasks remain.
3. Failed archive write or denied permission: do not prune active records or
   compact; report exact incomplete artifacts.
4. Sensitive source, dirty tree, or unapproved behavior candidate: exclude
   private data, preserve unrelated edits, and retain separate approval gates.
5. New agent: AGENTS leads to one next action and one authoritative backlog
   without requiring a read of the historical baseline.

Static checks and scenario review do not prove every host executes the natural
language workflow. Report this limit; source edits do not activate the installed
plugin.

## Would Revise If

Revise if meditation loses an unresolved item, duplicates history on an
unchanged repeat, rewrites project authority without approval, reports a failed
write as saved, or fresh agents still need the changelog to find the next action.

## Validation Amendment: Approved

The first post-edit QA run found an existing `legacy-terminology` finding at
`operations/fleet/README.md:21`; `git show HEAD:operations/fleet/README.md`
confirms the wording predates this change. It also points readers to HANDOFF
for the dashboard decision, which this approved migration moved to TODO.

The user explicitly approved this amendment on 2026-09-18. Scope addition:
`operations/fleet/README.md`, replacing the legacy
role label in the historical port description with "predecessor" and routing
the pending decision to TODO. No fleet script, inventory, or adopter changes.
Risk is limited to wording and routing; rollback is those two hunks.
Acceptance: `npm run qa`, task-link resolution, and file diagnostics.

## Initial Implementation Receipt

Implemented locally on 2026-09-18 after explicit approval of the scope and
validation amendment. No release or installed-plugin update was performed.
Evidence is in the
[session record](https://github.com/fabioc-aloha/Alex_ACT_ONE_Steward/blob/main/.github/episodic/meditation-2026-09-18-continuity-cleanup.md)
and [curation log](https://github.com/fabioc-aloha/Alex_ACT_ONE_Steward/blob/main/operations/ledgers/curation-log.md).

No reduction pass was performed. Character counts, normalized to LF:

| Canonical artifact | Before | After |
| --- | --- | --- |
| Meditation skill | 7,991 | 14,689 |
| Meditate prompt | 1,869 | 3,429 |
| Session-health instruction | 2,707 | 3,815 |
| Bootstrap AGENTS template | 323 | 852 |
| Bootstrap HANDOFF template | 159 | 534 |

The original routing, privacy boundaries, capability/native-memory approvals,
post-mortem example, longer-cycle options, related links, and falsifiability
remain. Invocation authorization, changed-state capture, record separation,
task reconciliation, and compaction gating changed intentionally. No picker
descriptions changed. The obsolete shipped-history/backlog handoff example
was replaced. No unresolved authority ambiguity remains in the approved scope.

Verification confirmed that both historical records survived, all 11 old
unchecked tasks remain represented, the two prose proposals remain pending,
and the five reviewed semantic scenarios have explicit handling. Tests check
artifacts and package behavior, not guaranteed compliance by a language model.

## Capability-First Amendment: Approved

On 2026-09-18, after a read-only cross-repository episode audit, the user asked
to stop episodic-memory writes and instead consider project skills, broader
adoption, Mall candidates, and other useful recommendations. The four active
continuity records remain AGENTS, HANDOFF, TODO, and CHANGELOG.

The user explicitly approved this amendment, all six named canonical files,
the listed Steward files, and the picker wording on 2026-09-18.

This amendment replaces the earlier episodic-capture decision before release;
it does not claim that historical episodes have no value. The audit found
valuable failure analysis and lessons incorporated into maintained checks,
alongside duplicate bookkeeping, weak retrieval, and ungrounded self-assessment.

### Current Execution Contract

1. Review session outcomes against actual changes and verification. Identify
   unfinished commitments, repeated work, costly failures, and unresolved
   uncertainty. Consult relevant existing evidence, not an entire archive.
2. Check prior art before recommending anything. Prefer a correction to an
   existing skill, a regression test, or deterministic automation over another
   natural-language rule. A one-off task does not automatically earn a skill.
3. Present only material recommendations, with the observed pattern, expected
   benefit, smallest useful change, destination, validation, and required
   approval:
   - Project-specific repeated workflow: project-capability-authoring.
   - Deterministic task or failure: existing script, test, or check.
   - Portable skill: recommend review in its canonical source for broader use.
   - Community-useful capability: recommend a sanitized Mall candidate, with
     provenance and rights review before any separately authorized submission.
   - No demonstrated durable improvement: recommend nothing.
4. Implement only separately approved capability/behavior changes, then verify
   them. A meditation request is not approval to create a skill, change a
   global install, submit to a marketplace, or mutate another repository.
5. Reconcile existing continuity records under the bounded local authorization:
   - CHANGELOG: completed changes and accurate local/released status.
   - TODO: open work and explicit pending decisions; close with evidence.
   - HANDOFF: restart-critical state, blockers, one next action, and links.
   - AGENTS: stable orientation, relevant skill routes, and validation guidance.
     Routine permission covers routing repairs, not new governing rules.
6. Read back the results, verify links/task accounting and applicable checks,
   report what changed and what still needs approval. Failed preservation
   blocks pruning and compaction. An unchanged repeat produces no churn.

Analyze meaningful failures, but put their approved prevention in the owning
skill/test/check, decision rationale in an existing decision record when needed,
and unresolved action in TODO. Do not create a standalone meditation report,
episodic note, calibration journal, replacement memory directory, or a long
session narrative inside the four active records.

Existing episodes remain read-only historical evidence: do not create, append,
rewrite, bulk migrate, or delete them during meditation. No native-memory
writes are part of this workflow. Explicit requests for those operations are
separate tasks with their own authority and privacy checks.

### Alternatives, Risk, and Rollback

Keep selective episodic capture: it retains nuanced reasoning, but the user
explicitly prefers operative capabilities and the existing project records.
Do not replace the archive with a giant changelog or create a skill every time
meditation runs; both recreate the same cost under a different name.

The main risk is losing useful rationale. Keep consequential reasoning in its
existing owning artifact, and retain approved decision-record requirements.
Keep historical episodes intact. Reverse only this amendment's hunks if a
future approved decision restores capture; do not reset earlier user work.

### Exact Amendment Scope

Alex_ACT_ONE:

- `skills/meditation/SKILL.md`
- `prompts/meditate.prompt.md`
- `instructions/session-health-monitoring.instructions.md`
- `skills/project-capability-authoring/SKILL.md` (the obsolete memory handoff)
- `skills/bootstrap-project/resources/AGENTS.md`
- `skills/bootstrap-project/resources/HANDOFF.md`

Steward:

- This ADR and `decisions/README.md`
- `AGENTS.md`, `HANDOFF.md`, `TODO.md`, `CHANGELOG.md`
- `operations/ledgers/curation-log.md`

No new episodic files or edits to existing ones. No Mall files, installed
plugins, global user configuration, archive deletions, commits, or publication.
Bootstrap's existing episodic-directory scaffold is outside this meditation
change; creating a directory README is not a meditation capture workflow.

### Approved Picker Copy

Audience: developers choosing a skill or prompt; domain terms remain intact.

| Element | Current | Proposed | Why |
| --- | --- | --- | --- |
| Meditation description | Consolidate session learning into permanent architecture - extract patterns into skills, instructions, prompts, native memory, or repository handoffs | Review session outcomes, recommend reusable skills or automation, and reconcile project guidance, handoff, tasks, and change history. | `[ambiguity]` Names the actual work instead of implying permanent architecture or memory writes. |
| Meditate prompt description | Consolidate session learning - extract new patterns into skills, instructions, prompts, or memory | Review session outcomes, recommend reusable capabilities, and reconcile project continuity. | `[ambiguity]` Removes the memory-writing promise. |

### Preservation and Verification

Retain session review, prior-art checks, privacy minimization, separate
capability approval, failure/root-cause/prevention analysis, historical
preservation, evidence-backed task closure, narrow AGENTS updates, no-op
repeats, and verified persistence before optional host compaction.

Intentionally replace episodic/native-memory routing and chronicle examples
with recommendations and existing-owner updates. The four-file maintenance
contract remains; broader capability sharing is recommendation-only.

Run Steward `npm run qa`, `npm run qa:one`, and `npm run qa:coherence`;
ONE `node --test` from its explicit working directory; changed-file
diagnostics and `git diff --check` in both repositories.

Record hashes of existing Steward episodic files before/after to prove none
changed. Review these scenarios:

- Routine completed work: update history/tasks/handoff only, no episode.
- Repeated local workflow: prior-art search and a project capability proposal,
  with no unapproved skill creation.
- Cross-project or Mall candidate: minimized recommendation, no sharing.
- One-off failure: prefer an existing check/test; no invented skill.
- No new state or worthwhile candidate: no writes or invented recommendations.
- Blocked preservation or ambiguous authority: report the gap; do not prune.

Would revise if the workflow creates a new narrative archive, fills the
project with unneeded skills, loses unfinished work, silently publishes a
candidate, or prevents a future decision because necessary rationale was lost.

### Amendment Implementation Evidence

Implemented and validated locally on 2026-09-18. No episodic file was selected
for writing; all seven pre-existing files have identical before/after SHA256
hashes and the directory inventory is unchanged.

- Steward `npm run qa`: structural and semantic QA passed; 33 tests passed.
- `npm run qa:one`: all four checks passed after the approved README refresh.
- `npm run qa:coherence`: 0 hard and 0 soft violations.
- ONE `node --test`, from the explicit canonical working directory: 25 tests
  passed, none failed or skipped. No fresh-clone release test was attempted.
- A session-local artifact verifier checked the no-episode-write contract,
  recommendation/approval gates, no-op and failed-preservation handling,
  bootstrap markers and sections, and verification ordering. It confirmed all
  11 inherited unchecked tasks remain represented and 18 task entries are unique.
- Six canonical workflow/template files and six Steward continuity/decision
  files passed local-link checks. Changed-file diagnostics and whitespace
  checks passed.

Semantic review covered all six listed cases: routine work, repeated local
workflow, broader/Mall candidate, one-off failure, unchanged state, and blocked
preservation. These are artifact checks and scenario reasoning, not autonomous
agent execution or evidence that the installed plugin has changed.

The meditation skill is 17,258 LF-normalized characters versus 14,689 in the
earlier local draft; this was a behavior revision, not a compression pass.
Session review, prior art, privacy, failure analysis, narrow continuity
authorization, task preservation, validation, and optional compaction gates
remain. Episodic/native-memory routing and capture examples were intentionally
replaced by candidate evaluation, recommendations, and existing-owner updates.
The approved picker descriptions changed to match that behavior.

### Generated README Integration: Approved

`qa:one-readme` detected the expected mismatch after the approved meditation
description changed. The user explicitly approved adding `Alex_ACT_ONE/README.md`
to the exact sibling scope. `npm run sync:one-readme` regenerated its existing
skill table from the approved picker copy. Diff inspection confirmed exactly
one changed table row and no unrelated README changes. `qa:one` then passed.

### Local Checkpoint

The user subsequently authorized local commits in ONE and Steward only.
ONE source is recorded in `4a46fa0a969f45d185739c45879e73223e9f1af9`,
together with the coupled ADR-015 activation repairs. This Steward checkpoint
records the governance evidence. Earlier uncommitted-state statements describe
the implementation stage; publication and installation remain unauthorized.

### Delivery Authorization

The user separately approved end-to-end delivery on 2026-09-18. The exact
cross-repository scope, native installation route, user-scope activation
preview, and stop conditions are recorded in
[ADR-017](ADR-017-secret-free-steward-ci.md#delivery-authorization). This
supersedes the checkpoint's publication and installation exclusions; it does
not authorize unrelated behavior changes or backlog work.

### Delivery Completion Evidence

Delivery completed on 2026-09-18. ONE merge commit
`9dd958945f4f6d738641ba31d2b1c8752893250e` preserves both prior histories;
its annotated `v0.3.0` tag and public GitHub release resolve to that commit. A
fresh GitHub clone passed 72 tests, including five new Scout-guidance tests
proven by targeted mutations. Mall PR #39 merged the canonical four-file
source delivery at `47249835`, serving `v0.3.0` from the same tag.

The native plugin update installed version 0.3.0 with the restored assessment
and scaffolding scripts. Bootstrap applied the approved session-health update,
verified hashes for all 15 instruction files and a current receipt, then
re-previewed as all-preserve. This proves the installed and user-instruction
bytes; apps still need their own restart and activation observation.
