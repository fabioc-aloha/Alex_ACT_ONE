# ADR-034: Refresh ONE Release State and Retain Mall Installation

**Status:** Accepted; implemented locally with external validation blockers recorded
**Date:** 2026-11-05
**Decision-maker:** Repository owner
**Severity:** Behaviour

## Context

Update Steward's current documentation for ONE's native-first restructuring,
the pending final 0.9.0 release, and the decision to retain Alex Mall, without
changing runtime behavior or publishing either product.

The owner explicitly withdrew the possible Mall deprecation on 2026-11-05.
The owner then explicitly selected "Approve ADR-034 scope and proposed wording"
on 2026-11-05. That approval covers only the exact documentation inventory and
copy below; it grants no sibling-write, installation or publication authority.

## Evidence and Prior Fixes

- GitHub currently publishes ONE `v0.8.0`; its repository candidate is
  `0.9.0-rc.1` at
  [`276f5de`](https://github.com/fabioc-aloha/Alex_ACT_ONE/commit/276f5de9bea070f88fbc94d5a1e9872635505d9f).
  The candidate's
  [hosted verification](https://github.com/fabioc-aloha/Alex_ACT_ONE/actions/runs/42116811547)
  succeeded. ONE has subsequent uncommitted documentation and onboarding-test
  changes; that hosted result does not verify them.
- Mall local and remote `main` both resolve to
  [`b865290`](https://github.com/fabioc-aloha/Alex_Skill_Mall/commit/b865290ea5460e0eca0f35debffedc128c304db6).
  ONE's marketplace entry, plugin metadata, delivery source and upstream ref
  identify `0.8.0` / `v0.8.0`. This is not a new Mall test-suite result.
- Read-only `copilot plugin list --json` reports enabled ONE `0.9.0-rc.1`
  without a marketplace identifier. The owner supplied the successful
  direct-install transcript and its explicit deprecation warning. Neither
  inventory nor installation proves instruction activation or host behavior.
- The exact warning is also recorded in
  [github/copilot-cli#2877](https://github.com/github/copilot-cli/issues/2877).
  The earlier session conclusion that direct installation was not deprecated
  was incorrect: accepted syntax and help examples do not override the
  install-time warning. No removal date was established.
- ONE's [current architecture](../../Alex_ACT_ONE/README.md#native-first-skill-optimization),
  [testing reference](../../Alex_ACT_ONE/docs/testing.md), and
  [scenario evidence](../../Alex_ACT_ONE/docs/verification/README.md)
  own product detail. Current uncommitted scenario records describe scoped
  VS Code observations, blocked CLI execution, and unrun Scout/app cases;
  Steward must not promote those records to fresh independent verification.
- The trusted installed Markdown analyzer assessed Steward before this
  proposal, returned no findings, and preserved its before/after hashes.

| Candidate file | Existing evidence and diagnosis | Proposed update |
| --- | --- | --- |
| `README.md` | Current-status table still presents a 2026-09-19 snapshot; later delivery evidence exists under ADR-032 and ADR-033 | Replace the stale table with dated, evidence-scoped release, candidate, installation and Mall states; link to ONE's architecture and verification instead of copying its inventory |
| `HANDOFF.md` | ADR-033's 2026-10-19 continuity retains the installed 0.4.0 baseline and Architect-only next action | Select final-release follow-up; retain Architect ownership and unresolved renderer/coherence limitations; distinguish new inventory from historical activation evidence |
| `TODO.md` | ADR-032/033 tasks preserve old verification assumptions and the prior humanizer review deadline | Add final 0.9.0 source/Mall/host verification follow-up, reconcile documented humanizer review dates without claiming a fresh source comparison, and account for native-first restructuring when scoping token and helper-coverage work |
| `mall/README.md` | ADR-032's current-state section still presents 0.5.0 delivery as current | Record retained Mall support, recommended marketplace installation, the current 0.8.0 pin and separate final-release gate; keep historical coherence caveats scoped |
| `CHANGELOG.md` | Last project-change entry is the 2026-10-19 ownership update | Add the documentation refresh, corrected deprecation conclusion, evidence boundaries and actual validation results; preserve older entries |
| `decisions/README.md` | Register ends with the Architect decision | Register ADR-034 only; do not reconcile unrelated missing rows |
| `decisions/ADR-034-refresh-one-release-and-mall-guidance.md` | This proposal records the new installation-guidance precedent and its evidence | After explicit approval, record exact approval, implementation and validation outcomes |
| `operations/ledgers/curation-log.md` | Existing entries record completed approved changes through ADR-033 | Add the approved documentation outcome after implementation, with actual checks and limitations |

## Decision

Retain Alex Mall and recommend `alex-act-one@alex-mall` for normal installation.
Direct repository, URL and local-path installs currently work but emit an
explicit deprecation warning; do not present them as the long-term default.
This does not forbid an independently approved candidate test using a currently
available route or authorize switching the owner's installed candidate.

Document ONE `v0.8.0` as the published/Mall baseline and `0.9.0-rc.1` as the
candidate, not final 0.9.0. Keep published release, source HEAD, uncommitted
changes, installed package, profile activation, runtime readiness and live-host
observations separate. Link to ONE-owned architecture, roadmap and evidence.

Preserve all historical release and validation entries. Update current summaries
and task wording only where the new evidence changes their meaning. Do not
retire unresolved tasks merely because ONE now has more tests or smaller
resident instructions.

### Public Copy Review

Audience: maintainers and prospective ONE adopters reading Steward's status
and Mall overview. Preserve the existing direct project voice. Domain
terminology is out of scope; title, banner, tagline and lede remain unchanged.

| Surface | Current | Proposed copy | Reason |
| --- | --- | --- | --- |
| README status introduction | "Verified on 2026-09-19 against current main checkouts and the installed ONE package" | "Reviewed on 2026-11-05. Published release, repository candidate and installed package are separate states; the evidence below does not establish a final 0.9.0 release." | `[ambiguity]` The old introduction makes a historical snapshot appear current |
| README release status | Published 0.3.6 and installed 0.3.5 | "Published release: v0.8.0. Repository candidate: 0.9.0-rc.1 at 276f5de. Its hosted checks passed; later uncommitted ONE edits have separate evidence." | `[ambiguity]` Distinguish the published release from candidate and working-tree state |
| Mall support guidance | No explicit decision about possible Mall deprecation | "Alex Mall remains supported. Use alex-act-one@alex-mall for normal installation. Direct repository, URL and local-path installs still work but emit a deprecation warning; no removal date is established here." | `[ambiguity]` Working syntax is not a promise of future support |

## Alternatives and Skeptic Check

**H1: Refresh the bounded current-state surfaces now.** Steward's current
README is older than its own historical delivery records, and the installation
warning materially changes the recommendation. Update those surfaces while
leaving product execution and publication with their owners.

**H2: Wait for final 0.9.0 and edit only then.** This avoids another version
refresh, but leaves incorrect release and install guidance active during
candidate testing. It loses because clearly labeled candidate state is useful
without announcing a release.

**Strongest objection:** a documentation refresh can accidentally turn passing
candidate CI into a final-release or cross-host certification claim. Every
current summary must carry its evidence boundary; historical host observations
remain dated and new uncommitted records remain source-reported.

**Disconfirmer:** if final 0.9.0 is published before implementation, or Mall's
pin changes, refresh the evidence and proposed status wording before applying
the affected version statements. A maintainer announcement that rescinds the
direct-install warning would also require reconsidering the recommendation.

**Audit of priors:** neither plugin help nor a successful install proves
non-deprecation. Smaller source files do not establish token/quality savings;
test presence does not establish coverage; package inventory does not establish
activation. Prior September/October evidence is history, not today's result.

**Severity and rollback:** this is a reversible behavior-level documentation
change, not framework canon or a constitutional ownership change. Restore only
the exact edits from this task if withdrawn; preserve all unrelated work and
the historical evidence explaining any reversal.

## Exact Scope and Exclusions

Only the eight Steward files in the table are in scope. No instructions,
skills, prompts, framework canon, executable checkers, configuration, fleet
records, native memory or episodic records change.

No ONE, Mall, Architect or installed-plugin file is edited. Do not commit,
push, tag, publish, reinstall, activate instructions, provision dependencies,
download browsers or change runtime/registry policy.

## Executable Checks and Acceptance

1. Recheck relevant branches, worktrees, ONE release state and Mall pin.
2. Run `npm run qa` and inspect diagnostics for every changed file.
3. Run `npm run qa:one` against the explicitly selected ONE checkout.
4. Run `npm run qa:coherence` with
   `ALEX_ACT_PLUGIN_MALL_ROOT=C:\Development\Alex_Skill_Mall`.
   Classify source-candidate/released-pin differences and the known ADR-027
   Muse research-citation flag; do not suppress findings or call a failed
   checker clean.
5. Run the trusted installed Markdown assessment again and read its findings
   and immutability result. Run `git diff --check`.
6. Confirm all changed paths belong to this approved inventory and siblings
   retain their pre-existing work. No new hosted Steward result is implied
   without a separately approved commit and push.

If existing checkers reject ONE's new source layout or generated tables,
record their exact failures in the existing task/evidence records. Do not
silently rewrite scripts, weaken checks or expand the approved file inventory.
Completion requires that the changed documentation and its diagnostics pass,
with any external validation blocker explicitly recorded rather than hidden.

## Would Revise If

Final 0.9.0 is published, Mall changes its delivery pin, an authoritative
Copilot change rescinds or implements direct-install removal, or a proposed
status statement cannot be traced to its stated evidence. Broader Mall
retirement or a replacement delivery route requires a separate owner decision.

## Implementation and Validation Evidence

The owner approved the complete exact-file inventory and proposed wording.
Implemented the documentation changes without editing runtime, instructions,
checkers, configuration or siblings. Current summaries link to ONE-owned
product evidence; historical records remain intact. The curation log records
this local outcome, not a published Steward release.

| Check | Observed result | Evidence boundary |
| --- | --- | --- |
| `npm run qa` | Passed: 120 tests, zero failures, skips, cancellations or todos; structural and semantic checks also passed | Local Steward result; no new hosted result for these uncommitted documents |
| Changed-file diagnostics | All approved changed files reported no errors | Documentation diagnostics, not a clean result for external ONE/coherence checks |
| `npm run qa:one` | Failed in the first, link-check stage: 174 Markdown files and 545 links scanned; one missing target anchor | Later chained stages did not run; they were invoked separately below |
| `npm run qa:one-semantics` | Failed: three `doc-count-drift` findings in ONE's historical native-first plan | The plan explicitly preserves historical inventories; "twelve prompt consolidations" describes candidates, not a package-total assertion |
| `npm run qa:one-runtime` | Passed: 89 scripts and 37 entry scripts scanned, no unresolved requires or load failures | Static entrypoint/load checking, not fresh host connection or renderer behavior |
| `npm run qa:one-readme` | Failed: legacy generator reports a mismatch and lists `convert`, `flint-interactions`, `project-status` and `render-chart` as ungrouped | All named skills already appear in ONE's current table; ONE documents `scripts/update-docs.mjs` as its generator. The legacy comparator's failure is not proof those skills are absent |
| `npm run qa:coherence` with explicit ONE/Mall roots | Failed: three hard findings and no soft findings; input branches were both `main` | Candidate-versus-release version/ref differences plus the known ADR-027 research-reference false positive; no clean exit or final-release readiness claimed |
| `git diff --check` | Passed; final status contains only the approved Steward documentation inventory | No commit or push performed |
| Trusted installed Markdown assessment before edits | No findings; before/after hashes identical | Static Markdown assessment, not semantic or runtime certification |
| Trusted installed Markdown assessment after implementation | No findings; `immutability.preserved` is true with identical pre/post scan hashes | The scan preserved the intentionally updated tree; it does not claim that edited bytes match the pre-edit baseline |

### Findings Inventory and Disposition

1. **ONE broken anchor:** `skills/code-review/references/deep-review.md`
   links to
   `../../adversarial-review/SKILL.md#6-cross-model-external-critic-highest-fidelity`.
   The target is now a compatibility entrypoint without that heading. This is
   a real reference defect, not a count-scan false positive. A repair needs
   separate exact-file ONE approval; no target or anchor was silently changed.
2. **Historical-plan count flags:** the plan labels its baseline and candidate
   inventories as historical. Its prompt-consolidation count is not a claim
   about total commands. Do not edit historical evidence to appease a
   current-total scan. Checker-contract reconciliation remains an open,
   separately approved task rather than a suppressed result.
3. **README generator mismatch:** Steward's editorial groups and output
   contract predate ONE's new skills and canonical generator. The four named
   skills are present in ONE's table; no claim that its full table passes
   either generator is made here. Do not run Steward's legacy write mode
   against ONE to make its check green.
4. **Coherence version/ref findings:** the checker compares source candidate
   `0.9.0-rc.1` with Mall's released `0.8.0` and expects a candidate tag.
   The verified published baseline is `v0.8.0`; those findings describe the
   source/release boundary, not evidence that Mall should serve an unpublished
   candidate. Keep the release pin and require coordinated evidence when final
   publication is approved.
5. **Muse research citation:** the ADR-027 reference is research provenance,
   not a recommendation or statement of Mall membership. ADR-029 already
   classifies this false positive; it remains visible and unsuppressed.

All findings are retained in the existing TODO records. No release, sibling
repair, checker change or suppression is implied by implementing these docs.
ONE's worktree continued changing independently during the refresh; those edits
were not ours and were not reverted or included in this documentation scope.
