# ADR-013: Adopt an Evaluate-Before-Adopting Skill into Alex ACT ONE

**Status:** Accepted
**Date:** 2026-09-13
**Decision-maker:** Fabio Correa

## Problem

Alex ACT ONE can install plugins and skills from a catalog of 4,266 across 53
stores. It carries no method for deciding whether a given one is worth adopting,
and the 2026-09-13 session demonstrated that the published signals do not answer
that question.

## What the evidence showed

`mcp-builder` was the highest-confidence candidate in the catalog: first-party,
trust 95, the top band. A close read found:

| Finding | Detail |
| --- | --- |
| Fabricated package | The C# sample used `Microsoft.Mcp.Core`. NuGet returns zero results. |
| Fabricated API | `new McpServerBuilder().WithName().AddTool().Build()` is not in the SDK. |
| Dangling file | `EXTERNAL-API-REGISTRY.md`, absent from the payload and the whole Mall. The Mall's own metadata recorded it as `"reason": "missing-source"` and rewrote the link rather than fixing it. |
| Dangling skill links | Three "Related Skills" that exist in other stores, not in ONE. |

None of this was visible from the score, because **trust scores the store, not the
content**. Every `awesome-copilot` skill scores 40; every `microsoftdocs` skill
scores 34; every first-party skill scores 91 to 95. The number ranks where a skill
lives.

Nor is it visible from the tooling. The vendor packager validates structure. The
submission validator returned `ok: true` on a payload that contained **zero
skills**, because a missing manifest field made the skill copier silently do
nothing. Five separate checks in this session reported success while proving
nothing.

## Decision proposal

Author a skill in Alex ACT ONE that carries the evaluation method. Working name
`evaluate-before-adopting`.

Scope, as evidenced by the session:

- **Read the score correctly.** What trust measures, what it cannot measure, and
  why sorting candidates by trust sorts them by store.
- **Verify the specifics.** Package names against the registry, API shapes against
  the SDK, endpoints against the vendor. A plausible checkable specific attached to
  a real page is the failure a reader cannot detect.
- **Resolve duplicates.** The same skill name exists in several stores at
  different trust. Matching on name attributes it to whichever store the query
  reached first.
- **Follow every reference.** Dangling files and links to skills the destination
  does not have.
- **Check what the freshness stamp is worth.** `lastReviewed` is a claim about when
  someone looked, not about whether the content still holds.
- **Decide on fit, not quality.** A correct skill can still be wrong for the
  destination. Duty 3's four questions apply.

## Duty 3, applied to this skill

| Question | Answer |
| --- | --- |
| **Serves the product?** | Yes. ONE installs from a catalog; nothing in it helps judge what to install. |
| **Earns its context cost?** | Yes. One skill, loaded on demand, description-only when idle. |
| **Day one for a new adopter?** | **Yes.** The first thing a new adopter does is choose plugins. This is the question they have before they have any other. |
| **Right surface?** | Yes. Evaluation is universal, not domain-bound. It is the one capability that does not belong per-project, because every project needs it. |

Four clear passes. `mcp-builder` failed two on the same questions, which is the
contrast that makes this the better inclusion.

## Alternatives considered

**Put it in the Mall.** Rejected: a skill for evaluating Mall content, distributed
through the Mall, is only available to someone who already decided to install
something from the Mall.

**Leave it in Steward as `store-assessment`.** Rejected: `store-assessment` judges
whether a *store* belongs in the registry, which is a curator's question. This is
an adopter's question about a single artifact, and adopters do not have Steward.

**Write nothing and rely on the ACT critical-thinking skills.** Rejected as
insufficient on evidence: `anti-hallucination` and `critical-thinking` were both
installed and active throughout the session, and the fabricated package was found
by querying NuGet, not by general skepticism. The method needs the specific checks.

## Scope

In scope: one new skill in `Alex_ACT_ONE/skills/`, its manifest entry, ONE's
regenerated README, the hardcoded skill counts in README and ROADMAP, this record,
and a curation-log row.

Out of scope: `mcp-toolkit`, the Mall's own scoring, `store-assessment` in Steward,
and any change to the trust formula.

## Rollback

Delete the skill directory, revert the manifest and the two counts, regenerate the
README, revert this record. One commit.

## Acceptance checks

1. The skill exists with valid frontmatter and a falsifier.
2. Every check it prescribes is one a reader can actually run.
3. It names the NuGet and duplicate-attribution findings as worked examples, so
   the method is grounded rather than abstract.
4. `npm run qa:one` passes all four checks; `npm run qa` passes in Steward.

## Sequence

Approved on 2026-09-13 before the skill was written. ADR-012 recorded
implementation running ahead of approval; repeating that while proposing an
evaluate-before-adopting skill would have been its own kind of evidence.

## Implementation evidence

`skills/evaluate-before-adopting/SKILL.md` shipped in Alex ACT ONE, 59 skills to
60. All four `qa:one` checks pass.

The skill was tested by using it. Applying its own step 3 across every catalog
payload that claims a NuGet package produced two results:

- It **caught the known fabrication**. `Microsoft.Mcp.Core` is still live in the
  Mall's `mcp-builder` payload at lines 86 and 148, and returns zero registry
  hits. That defect remains open upstream.
- It **produced four false positives out of six**, by truncating namespaces such
  as `Microsoft.Extensions.DependencyInjection` and `ModelContextProtocol.Server`
  to a two-segment root and querying that. A namespace is not a package name.

The second result was folded back into the skill as an explicit caveat, so the
test improved the artifact rather than merely passing it.

The Mall storefront now documents the evaluate-first path ahead of its install
instructions, pointing at this skill rather than sending readers straight to
`copilot plugin install`.

## Would revise if

Revise if adopters report the skill fires on trivial installs and becomes
ceremony, which would mean it needs a materiality gate rather than a checklist.

Revise if the Mall begins verifying content — compiling samples, resolving
references — at which point the catalog answers part of this and the skill should
shrink to what remains.
