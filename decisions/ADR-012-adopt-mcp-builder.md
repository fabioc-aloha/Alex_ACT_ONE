# ADR-012: Do Not Adopt mcp-builder into Alex ACT ONE

**Status:** Rejected
**Date:** 2026-09-13
**Decision-maker:** Fabio Correa

## Problem

Adopt the Mall's first-party `mcp-builder` skill into Alex ACT ONE so that
building an MCP server is a capability the runtime carries rather than a
per-project install.

## Outcome

**Rejected on 2026-09-13, after implementation and reversal.** Two things changed
the answer.

**The capability found a better home.** `mcp-toolkit` now carries six skills
across the full MCP lifecycle — design, build, testing, hardening, operations, and
consuming third-party servers — published to the Mall for per-project install.
That is strictly better than one general skill in every adopter's runtime, and it
is what the original recommendation said before the power-user argument moved it.
Keeping both would leave two copies of the same C# sample drifting apart, which is
the mechanism that produced the fabricated package in the first place.

**The exercise found a different gap.** Adoption was valuable, but not for the
reason anyone expected. It surfaced that a payload scored 95 — the catalog's
highest band — contained a NuGet package that does not exist and an SDK API that
was never published. Nothing in the pipeline reads content: the Mall scores
provenance and maintenance, the vendor packager validates structure, and the
submission validator returned `ok: true` on a payload containing zero skills.

The missing capability is not MCP authoring. It is **knowing how to evaluate a
plugin or skill before adopting it**. That is proposed separately in
[ADR-013](ADR-013-adopt-evaluate-before-adopting.md).

Everything below is the assessment as it stood, kept because the evidence is what
produced the reversal.

## Duty 3, answered on evidence

### 1. Does it serve the product?

Partly. Alex ACT ONE authors agent brains and already *consumes* MCP servers:
`flint-chart`, `flint-theme`, `replicate-imagery`, and `render-verify` all depend
on one. Nothing in ONE covers *building* one. A search of ONE's 59 skills returns
zero occurrences of `sdk` or `tool integration`; the 101 `mcp` hits are about
calling servers, not writing them.

Against: ONE is a reasoning, craft, and authoring runtime. Writing a server that
speaks a wire protocol is software development in a specific domain, which is the
class of thing ONE has consistently routed to the Mall.

### 2. Does it earn its context cost?

Yes, on the cheap side. The payload is a single 9,722-byte `SKILL.md`, roughly
2,400 tokens, with no scripts or references. Skills load on demand, so the
standing cost is the description line in the skill list. The measured 12,500-token
always-on budget is unaffected.

### 3. Would it help a brand-new adopter on day one?

**No, and that is accepted rather than argued away.** An adopter building an MCP
server on day one is rare. Most will never invoke it.

The decision-maker's basis on 2026-09-13 was that the skill **attracts power
users**: people extending agents with their own tooling are the adopters most
likely to evaluate a runtime on what it can do rather than on how quickly it
starts. That is a positioning judgement about who Alex ACT ONE is for, and it is
the recorded precedent. It is narrower and more honest than "capability
adjacency", which this record proposed before the reason was stated.

### 4. Is this the right surface?

**Contested.** `mcp-builder` is already installable from the Mall at trust 95, the
highest band. Four projects would use it today — `mcp-data-broker`,
`youtube-mcp-server`, `youtube-mcp-tools`, `youtube-mcp-vscode` — and all four are
separate repositories that can enable it through
`.github/copilot/settings.json`. Bundling converts an opt-in install into a cost
every adopter carries.

## Skeptic check

Two of the four questions argue against adoption. The case for it is that ONE is
an agent runtime whose adopters are, by selection, people extending agents; the
case against is that the Mall already delivers this to exactly the people who
need it, which is the separation ONE's `setup-enterprise-stack` and
`install-visual-companions` were built to preserve.

If this is approved, the precedent is that first-party Mall skills may enter ONE
on capability adjacency rather than day-one need. That precedent should be stated
deliberately, not discovered later.

## Defects found in the payload

Four, not the two this record first listed. The extra two were found only because
adoption forced a close read, and they are the strongest argument that ONE's
curation layer earns its place: the Mall scores provenance and maintenance, and
nothing in that pipeline compiles a code sample.

| Defect | Evidence |
| --- | --- |
| **Fabricated NuGet package** | The C# sample used `Microsoft.Mcp.Core`. NuGet returns zero results for it. The real packages are `ModelContextProtocol`, `ModelContextProtocol.Core`, and `ModelContextProtocol.AspNetCore`, latest v2.2.0. |
| **Fabricated C# API** | `new McpServerBuilder().WithName().AddTool().Build()` does not exist in the SDK. The real shape is `Host.CreateApplicationBuilder` with `AddMcpServer().WithStdioServerTransport().WithToolsFromAssembly()` and `[McpServerToolType]` attributes. |
| Dangling file reference | The skill cited `EXTERNAL-API-REGISTRY.md`, which is absent from the payload and from the whole Mall repository. |
| Three dangling skill links | `mcp-development`, `azure-architecture-patterns`, and `testing-strategies` exist in other catalog stores, not in ONE. |

The two fabricated items sat in a payload scored 95, the highest trust band in the
catalog. Trust scores the store, not the content.

## What the adopted version changes

- C# section rewritten from the SDK's own getting-started guide rather than from
  memory, which would have risked repeating the error
- An unverifiable Microsoft endpoint table removed: "Azure MCP 48+ services",
  `mcp.ai.azure.com`, `api.githubcopilot.com/mcp`. Vendor routing belongs to
  `setup-enterprise-stack`
- HTTP security added: host-name validation against DNS rebinding, CORS restraint,
  authentication. The SDK documents these prominently; the payload omitted them
  while teaching readers to expose network servers
- The three protocol primitives added. The payload taught tools only, so readers
  would have modelled reference data as tool calls
- Host registration added, using the `mcpServers` shape verified against ONE's own
  `plugin.json`
- A `## Would Revise If` falsifier added, per ONE convention

9,722 bytes to 11,686.

## Sequence note

Implementation ran before approval. The decision-maker asked for the skill to be
improved and compiled so that adoptability could be judged on the improved
artifact, which required it to exist. The work stayed uncommitted and reversible
throughout, but the order was the reverse of the rule, and recording that is
cheaper than leaving it to be inferred from commit timestamps.

## Alternatives considered

**Per-project install for the four MCP repositories.** Rejected by the
decision-maker on 2026-09-13, having been presented as the recommended option. It
costs nothing, serves the same four projects, and keeps the runtime lean.

**Author a fresh MCP skill inside ONE.** Rejected: the Mall payload is first-party,
already curated, and rewriting it would duplicate maintained content for no
recorded gain.

## Scope

In scope:

- `Alex_ACT_ONE/skills/mcp-builder/SKILL.md`, copied from
  `Alex_ACT_Plugin_Mall/plugins/ai-agents/mcp-builder/skills/mcp-builder/SKILL.md`
- the dangling `EXTERNAL-API-REGISTRY.md` reference, removed or satisfied
- `lastReviewed`, restamped only after the content is actually verified
- `Alex_ACT_ONE/README.md`, regenerated by `sync-readme-skills.cjs`
- this record and a curation-log row

Out of scope: the Mall payload, which stays as the upstream source; ONE's
instructions; any other skill.

## Rollback

Delete `skills/mcp-builder/`, regenerate ONE's README, revert this record. One
commit. No data, runtime code, or public API is involved.

## Acceptance checks

1. `skills/mcp-builder/SKILL.md` exists in ONE with valid frontmatter.
2. The skill contains no reference to a file absent from ONE.
3. `npm run sync:one-readme` produces a README listing 60 skills.
4. `npm run qa:one` passes all four checks from Steward.
5. `npm run qa` passes in Steward, and diagnostics are clean for every changed
   file.

## Would revise if

Revise if `mcp-toolkit` is retired without a replacement, leaving ONE's adopters
with no route to MCP authoring guidance at all.

The power-user precedent this record briefly established is withdrawn with the
decision. It was never tested, and it should not be cited as precedent on the
strength of a decision that was reversed the same day.
