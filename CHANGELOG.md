# Changelog

Completed-change history lives here; pending work remains in [ROADMAP.md](ROADMAP.md).
An Unreleased entry does not imply publication, installation, or activation.

## 0.12.1 - 2026-12-12

Release route: `v0.12.1:package/alex-act-one`. The owner directed this
release on 2026-12-12 (merge PR #14 and publish to the Mall) and will
test installation and activation after publication, the same
manual-install exception recorded for `0.12.0`; native installation
and activation are not claimed. See the
[verification record](docs/verification/0.12.1-candidate.md) for gate
evidence.

- 2026-12-12: Added `install-and-check.sh`, a POSIX twin of the
  PowerShell setup helper for Linux and macOS (PR #14, owner-directed).
  It mirrors the report-first / `--apply` / `--verify-only` /
  `--dependencies-only` contract, ships in the package file list, and
  is covered by `tests/install-and-check-sh.test.mjs` on Linux.
  Deliberate platform differences: no sudo, no automatic Pandoc or
  Python installation, Pillow only into the selected existing Python,
  and browser selection that never assumes Edge. macOS is
  designed-for, not yet verified.

## 0.12.0 - 2026-12-12

Release route: `v0.12.0:package/alex-act-one`. The owner directed this
release on 2026-12-12 and will test installation and activation after
publication, the same manual-install exception recorded for `0.11.0`;
native installation and activation are not claimed. See the
[verification record](docs/verification/0.12.0-candidate.md) for gate
evidence.

- 2026-12-12: Added `solve-before-escalate` (skill + always-on instruction):
  solution-first ownership with a three-attempt budget before escalation, a
  no-bare-problem escalation format (Problem / Tried / Status / Ask), and a
  plain, evidence-cited pushback rule. Chartered on ACT Tenet VI (reversible
  decisions deserve speed). Companion amendments keep the brake family from
  working against it: critical-thinking passes now end in a commitment and a
  next action; problem-framing-audit stops for a user decision only when a
  reframe changes scope, cost, or the deliverable; the adversarial-review,
  risk-analysis, deep-review, and problem-framing-audit aliases proceed with
  a noted limitation when their owner mode is unavailable and the task does
  not depend on it; systematic-debugging cross-references the shared
  three-attempt budget; code-review routes findings into implementation in
  the same turn when the review is part of an approved fix task.
- 2026-12-12: Release integration for the new skill: assigned
  `solve-before-escalate` to the Reasoning and judgment README group in
  the documentation generator, gave its instruction a named
  **solution-first** execution mode, and regenerated the README
  catalogs and inventory (65 skills, 16 resident instructions).

## 0.11.0 - 2026-12-06

Release route: `v0.11.0:package/alex-act-one`. The owner directed this
release on 2026-12-06 and will test installation and activation after
publication, the same manual-install exception recorded for `0.10.0`;
native installation and activation are not claimed. See the
[verification record](docs/verification/0.11.0-candidate.md) for gate
evidence.

- 2026-12-06: Streamlined the installation documentation. The
  first-session guide is now the single self-contained path (install,
  activate, verify, first workflow, host notes, optional tools), and the
  install page is a reference behind it with the same anchors. The README
  Claude Code appendix now copies only the skill folders, which are
  self-contained. Also fixed the detached Word converter fixture in the
  integration lane, which still built the pre-vendoring layout and failed
  CI on both operating systems after the self-containment merge.
- 2026-12-06: Made skill folders self-contained (ADR-041, Proposed). The
  document converters and setup-dependencies now bundle the shared runtime
  modules they load under their own `scripts/shared/`, compile-brain
  bundles the scaffold command, meditation bundles the link checker, and
  the assess-brain documentation uses its bundled analyzer. Copies are
  generated from the canonical sources by
  `scripts/sync-skill-vendored.mjs` and verified by test. bootstrap-core
  is unchanged: it was reviewed the same day and kept, since copying the
  always-on instructions into the user profile is its function.
- 2026-12-06: Prepared the Agent Plugins 1.0 migration for v0.11.0
  (ADR-040, Proposed). `plugin.json` is schema-clean, MCP servers moved to
  a root `mcp.json`, and all cross-skill references in skills/ are now
  named mentions instead of relative path links; the four script
  references bundle their scripts inside the consuming skill. Release is
  gated on a live `copilot plugin install` test and the Muse edition
  parity sync.
- 2026-12-06: Retired Alex_ACT_ONE_Steward and moved its decision register
  and framework documents into this repository (ADR-039). `decisions/` now
  holds ADR-001 to ADR-039 and `docs/framework/` holds the ACT framework
  documents. Steward is archived on GitHub as provenance. No product files
  (skills, instructions, prompts, packaging) changed.
- 2026-11-26: Reuse existing Playwright Chromium for Windows renderer checks
  when no browser was selected explicitly. The source helper can use a cached
  revision when Playwright's expected revision is absent and retains Edge when
  no cached Chromium is found. Both real renders passed in PowerShell 7 and
  5.1. No browser was downloaded or configured globally. See the
  [browser follow-up](docs/verification/0.10.0-candidate.md#browser-follow-up).
- 2026-11-26: Exclude generated root `.test-*` directories from Git without
  excluding source tests or curated verification evidence.

## 0.10.0 - 2026-11-25

Release route: `v0.10.0:package/alex-act-one`. This release focuses on
Windows setup; macOS setup is pending. See the
[verification record](docs/verification/0.10.0-candidate.md) for test scope
and the manual-install boundary.

- Check for supported fallbacks before optional dependency setup. The
  installed package's `-DependenciesOnly` mode leaves the plugin, catalog,
  and profile instructions alone.

- Add a standalone [creative-writing skill](skills/creative-writing/SKILL.md)
  for original fiction and scoped revision. It preserves protected passages,
  continuity, and narrative voice without replacing Humanizer or adding a
  runtime dependency.

- Refine [Humanizer's pattern catalog](skills/humanizer/references/pattern-catalog.md#30-stacked-verdicts-in-short-form-writing)
  for stacked verdicts in short posts, vague sourcing, and forced contrasts.
  Keep audit-only and Copywriter modes unchanged.
- Bundle [scoped delegation](skills/plan/references/scoped-delegation.md) with
  Plan. It helps brief authorized workers and verify their results without
  granting dispatch or cleanup authority.
- Keep [linked deliverables in draft](skills/proactive-awareness/references/project-artifact-storage.md#draft-to-delivery-handoff)
  when a required file is missing, stale, or unverified. A passed review does
  not authorize publication.

- Migrate source Flint MCP and library pins together to `1.1.1`. Update the
  CI lock through the Microsoft npm proxy, migrate both demo annotations to
  `annotate-text`, and rebuild the editorial and experimental demos. Runtime
  coverage checks structured validation, drawable interaction state, compact
  SVG, region annotations, and map attribution. Playwright, the active
  runtime, and published ONE `0.9.7` are unchanged.

- Bundle the canonical offline Showcase and Interaction Lab with the Flint
  chart skill so they work without a checkout. Adapt Data Formulator's chart
  coordination patterns for Flint `1.1.1`: linked highlight preserves the
  population, period zoom reframes it, and filtering recomputes the total.
  Add application-state and map validation guidance without bringing in Data
  Formulator's runtime or APIs.

- 2026-11-13: Added the root [optimization plan](OPTIMIZATION-PLAN.md) after
  reviewing recent Copilot harness releases against coding and noncoding
  workflows. It proposes retiring coding-only skills while preserving shared
  completion safeguards and improving documentation, creative writing, charts,
  graphics and exports. Local links and editor diagnostics passed; these
  document checks do not establish native replacement parity or quality gains.
  Implementation remains pending scope approval. No skills, installed state,
  frozen release payloads or publication changed.

- Reuse installed Windows Edge for renderer checks when neither an explicit
  browser option nor `PUPPETEER_EXECUTABLE_PATH` is supplied. Report the selected
  executable and pass it only to renderers; no browser downloads, global
  environment changes or npm lifecycle-policy overrides are added. Actual
  root report and `-VerifyOnly` passed in PowerShell 7/5.1, including real
  Mermaid SVG and SVG-to-PNG output. A full real root `-Apply` also passed in
  approved disposable plugin/profile/runtime/npm locations, with protected
  user file hashes unchanged. [Evidence](docs/verification/setup-renderer/2026-11-09/results.json)
  separates those observations from mocked tests and unchanged frozen releases.

- Audited active dependency consumers and removed the legacy checker install
  path. `check-dependencies.cjs` is now read-only; retired `--apply` is rejected
  before probes and directs to the unified helper or explicit MCP provisioner.
  Corrected the stale three-server message, copied Mermaid pin, Word extension
  setup advice and removed-provider Scout wording. All current capability
  dependencies retain actual consumers; unrelated marketplace/plugins are not
  added to the installer. Removed global Mermaid provisioning from CI and its
  duplicate startup-only version checks; real conversion/MCP coverage, locked
  runtimes, platform lanes and root renderer readiness checks remain.

- Restrict the unified setup helper's marketplace refresh to Alex Mall instead
  of every registered marketplace. Unrelated private Agency catalog Git
  authentication failures no longer block Alex setup. Preserve their plugins,
  registrations, credentials and MCP configuration; do not suppress a failure
  from Alex Mall itself. Report/apply regressions exercise that boundary.

- Request fresh npm metadata for exact-pin checks and installs in the unified
  setup helper and standalone provisioner, instead of preferring a potentially
  stale cache. A disposable real-npm control reproduced `ETARGET` with cached
  metadata and succeeded after revalidation. The exact reviewed Playwright
  package and transitive pins installed and launched through the configured
  proxy in a disposable prefix/cache. Continued `ETARGET` stops with explicit
  feed guidance, without retries, cache deletion, version substitution or
  registry/policy changes. The published `0.9.7` payload is unchanged.

## 0.9.7 - 2026-11-09

Published [v0.9.7](https://github.com/fabioc-aloha/Alex_ACT_ONE/releases/tag/v0.9.7)
from `32db8b9752e501a5ef4287327fa9f30fe9d53224` after the six-job matrix,
fresh-checkout 694 structural/57 integration tests, exact demos, package hashes
and browser acceptance passed. Mall passed 69 tests and public-route checks.
[The release record](archive/verification/release-0.9.7/README.md) retains the
user-approved manual-install exception; native setup/activation is unverified.
macOS setup remains a documented roadmap item, not an implemented feature.

- Replaced the two source root helpers with `install-and-check.ps1`.
  Default mode refreshes marketplace catalogs and reports plugin/dependency
  status without installing or activating. `-Apply` installs/updates the latest
  Mall plugin, bootstraps its owned instructions, then uses its own reviewed
  pins and launchers for dependency setup. Missing Windows Pandoc uses winget;
  missing Pillow uses an existing selected Python and configured pip. Existing
  system tools are checked, not silently upgraded; Python installation,
  auto-elevation and policy bypasses are excluded. Strict `-VerifyOnly` remains
  available. Old root names are removed from active source and package inputs,
  not from immutable release snapshots.

- Simplified the source root helper: default mode connects Alex Mall if missing,
  refreshes all registered marketplace catalogs and reports installed/latest
  versions. Only `-Apply` installs or updates the latest stable Mall release
  and activates its owned instructions, retaining profile isolation, conflict,
  duplicate/source and downgrade guards. It no longer needs a refresh switch
  or checkout-pinned expected version and does not add unrelated marketplaces.
  Removed stale retired-provider script comments and strengthened active-script
  absence tests. The immutable `0.9.6` payload remains unchanged; no real
  installation was run while validating these changes.

## 0.9.6 - 2026-11-08

Published [v0.9.6](https://github.com/fabioc-aloha/Alex_ACT_ONE/releases/tag/v0.9.6)
from `0e71824e3a931a3beeb3bd8e97c76d3c7273b93b` after the full six-job matrix,
fresh-checkout structural gate, provisioned integration, exact demos and
browser acceptance passed. Mall publication passed 69 tests and public-route
verification. [The release record](archive/verification/release-0.9.6/README.md)
retains the user's explicit manual-install exception; no local installation,
activation or runtime replacement is claimed.

- Normalize package verification roots before parent-path checks. Relative
  package/source paths no longer cause a non-terminating traversal; a bounded
  regression reproduces the former timeout. This is a source packaging-helper
  repair, not an installed-runtime change.
- Extended the bounded browser gate to measure live SVG text, painted data
  marks and visible outlines, and additional chart keyboard/focus restoration.
  Approved demo theme variants retain house palettes while tuning contrast,
  using opaque points and readable same-hue heatmap ramps. Bounded heatmap
  scores now use an explicit quantitative color mapping, preserving the
  original values and domain instead of dropping intermediate ordinal values.
  Both rebuilt demos passed the expanded
  [Edge gate](archive/verification/host-accessibility/2026-11-08/browser.json).
  [External artifact verification](archive/verification/host-accessibility/2026-11-08/external-artifact.json)
  passed with an explicitly approved synthetic destination and cleanup.
  [Native follow-ups](archive/verification/host-accessibility/2026-11-08/native-observations.json)
  preserve unresolved transcript/form and native-download limits; R8 is not
  closed. These observations do not prove installed activation or strong host
  enforcement.
- Repaired the post-release source CI gates: restored explicit candidate
  marketplace verification wording and rebuilt both Flint demos in the
  reviewed isolated lockfile runtime. Exact comparisons prove that only the
  dependency-source provenance hash changed; chart inputs and rendered bytes
  are otherwise unchanged. Strict local structural/integration gates and
  [fresh Edge acceptance](archive/verification/source-ci/2026-11-08/browser.json)
  passed. The immutable `v0.9.5` tag and payload remain unchanged; `0.9.6`
  requires its own exact-commit hosted qualification.
- Ran fresh installed `0.9.5` CLI/native VS Code scenarios and actual
  plan/agent/shell/MCP artifact-delivery checks.
  [Task evidence](archive/verification/host-scenarios/2026-11-08/README.md)
  separates complete CLI response review from native transcript/missing-input
  limits, and repository file parity from host enforcement. Scout and Copilot
  app remain not run. Repaired the source CLI runner's forced outside-repository
  output restriction while preserving existing-evidence rejection. Earlier
  installed `0.9.5` observations are not native `0.9.6` verification.
- Detect the configured Microsoft packagefeedproxy npm endpoint in the root
  optional installer and MCP provisioner, using one shared exact-endpoint
  matcher. Preview reports the confirmed backend prefix; npm 12+ apply uses
  per-command routing without changing registry/security policy. Other
  registries remain unchanged, explicit prefixes take precedence, and continued
  fetch-policy failures stop without retries. The immutable `v0.9.5` payload
  is unchanged; `0.9.6` includes this routing improvement.

## 0.9.5 - 2026-11-08

- Published [v0.9.5](https://github.com/fabioc-aloha/Alex_ACT_ONE/releases/tag/v0.9.5)
  at `26d0518ec998817ed2d5c27a66855a58747e820c` after the full six-job matrix,
  fresh-checkout 608/57 strict test lanes, exact rebuilt demos and Edge acceptance
  passed. Mall validation passed 69 tests and the public route was verified.
  [Evidence](archive/verification/release-0.9.5/README.md) records manual
  installation as deferred; no user runtime or credentials were replaced.
- Added explicit `-Refresh` for native Mall/plugin updates without uninstalling
  first. Default mismatched-version preservation and activation conflict guards
  remain; an unsuccessful/no-op update cannot activate a stale release.
- Aligned optional dependency runtime selection with the host environment and
  updated the root README's manual plugin/tool setup commands.
- Updated exact npm pins from fresh stable metadata through the configured
  Microsoft proxy: Playwright MCP `0.0.84`, JSZip `3.10.2`, Mermaid CLI `12.0.0`,
  canvas `1.1.0`, Chart.js `4.6.1`, and SDK `1.32.2`. Source compatibility and
  same-commit release gates passed; later changes need their own evidence.
- Repaired the read-only version audit's scalar/array handling, semantic stable
  version comparison, and explicit rejection of ambiguous, prerelease, malformed,
  or regressed registry metadata.
- Removed Replicate's skill, MCP declaration, package pin, installer opt-in, and
  active documentation routes. Charts, SVG, Mermaid, and annotation remain;
  generative imagery requires separately configured host/provider capability.
  Historical release evidence, existing credentials/private packages, and
  user-owned external server registrations are not deleted.

## 0.9.4 - 2026-11-08

- Published [v0.9.4](https://github.com/fabioc-aloha/Alex_ACT_ONE/releases/tag/v0.9.4)
  from `ba657521416a51fbe84696b6676db3fb69a36778` after the full six-job
  same-commit matrix, fresh-checkout gates, exact demos and Edge acceptance
  passed. Mall selects the release's lean runtime path; its curated validation
  passed. [Publication evidence](archive/verification/release-0.9.4/README.md)
  records the explicitly approved manual-install exception. The local
  installation remains `0.9.3`; no upgraded activation or host cache is claimed.
- Canonicalized existing session workspace aliases, including Windows DOS
  short names, with native filesystem resolution. Detection and the
  source-only recovery helper share the same worktree matcher; a different
  explicit `cwd` cannot borrow another worktree's `git_root`. Regressions
  reproduce the prior false `no-matching-sessions` result; linked artifact
  copies still cannot qualify as delivery. Failed candidates were blocked,
  not published.
- Selected the lean `package/alex-act-one` source-path payload for release
  delivery, preserving every declared runtime owner/resource and both Flint
  demonstrations. Source and payload hashes distinguish checkout line endings
  from exact delivered bytes. The release record owns the final same-commit
  gates, disposable marketplace route proof, Mall publication, and local
  installation/activation results; assembly alone is not any of those checks.
- 2026-11-08: Refocused repository guidance, product README, handoff, roadmap,
  and documentation/package indexes on maintaining and shipping Alex ACT ONE.
  Completed recovery and synchronization remain historical incident evidence,
  not active fleet operations or a parallel backlog. The next action is
  qualifying the reusable safeguards and lean package for verified delivery;
  existing dependency, host, accessibility, rollback and provider decisions
  remain open. No publication or installed update is implied.
- 2026-11-08: Separated maintainer history into
  [the archive](archive/README.md) and added a lean
  [documentation index](docs/README.md). The retained frozen recovery artifacts
  moved without content changes; relocation receipts declare index/link edits.
  Added an explicit [candidate package boundary](docs/package.md), retaining
  both exact Flint demonstrations, all runtime owners/resources, user guides,
  reusable verification inputs and the documented standalone email test.
  Packaging excludes maintainer evidence and source-only CI/recovery tooling.
  Tests verify custody, local links, disposable activation/idempotency and
  missing-file rejection. Mall, published versions and live installations are
  unchanged; candidate distribution remains separately approved.
- 2026-11-08: Applied the approved [lean retention review](archive/verification/recovery-retention-review/2026-11-08/README.md):
  pruned 127 redundant/empty/provisional historical files, retained 93
  historical artifacts and all 99 archive recommendations, and preserved
  hashes, decisions and the recovery commit in the manifest. Repaired session
  accounting to validate actual Git-visible bytes and supported manifests,
  detect changed originals, and distinguish unavailable/unsupported scope.
  Repaired Git authentication checks with explicit account selection,
  structured no-refresh status, actual helper/token identity verification,
  read-access probes, prepared configuration validation and atomic rollback.
  These source changes do not publish a release or update installed caches.
- 2026-11-08: Added a task-local, preview-first
  [local recovery helper](scripts/recover-local-artifacts.mjs) and regression
  controls for authorized development-repository artifact recovery.
  The [local inspection and results](archive/verification/development-recovery/2026-11-08/README.md)
  record 128 copied artifacts in eight owning repositories, preserved existing
  archives and originals, portable guidance additions, and explicit privacy/raw
  data exclusions. The user subsequently authorized source synchronization
  through each repository's upstream and required policies. This is not an
  installed update or release; unrelated changes remain outside the commits.

## 0.9.3 - 2026-11-07

- Added deterministic safeguards for both non-interactive multi-account
  GitHub authentication and session-state artifact stranding (`a8aff02`):
  - [`skills/git-workflow/scripts/check-git-auth.cjs`](skills/git-workflow/scripts/check-git-auth.cjs)
    detects missing `gh` credential helpers (`credential.interactive=never`
    failures in Copilot shells) and multi-account `gh` drift (including
    Enterprise Managed User underscore logins), and pins `.git/config` to the
    repository's GitHub account after consent without storing tokens on disk.
  - [`skills/proactive-awareness/scripts/check-session-artifacts.cjs`](skills/proactive-awareness/scripts/check-session-artifacts.cjs)
    scans matching `~/.copilot/session-state` folders read-only to surface any
    deliverables not accounted for in the repository working tree or recovery
    manifest, wired into `proactive-awareness`, `project-status`,
    `git-workflow`, and `bootstrap-project`.
- Recovered stranded project reports, a useful release-verification
  helper, and related historical evidence into the
  [repository recovery index](archive/verification/session-recovery/README.md)
  (`bf74451`). Original and recovered hashes, declared privacy/link edits,
  duplicate verification, and runtime exclusions are retained in its manifest.
  Originals remain untouched; frozen recovered bytes have an independent tested
  checker.
- Added a [shared artifact-storage contract](skills/proactive-awareness/references/project-artifact-storage.md)
  to repository guidance, the resident session-health floor, new project
  scaffolds, and planning/bootstrap/recovery/meditation/rendering/Git owners.
  Requested plans are no longer classified as private planning scratch.
  Instructions do not claim universal filesystem enforcement.
- Recorded the local `0.9.2` installation and dependency audit in
  [verification history](docs/testing.md#092-local-installation-verification),
  added the [Replicate retirement proposal](https://github.com/fabioc-aloha/Alex_ACT_ONE/blob/v0.9.4/ROADMAP.md#consider-retiring-bundled-replicate-support),
  and refreshed offline Flint demonstration provenance for `0.9.3`.

## 0.9.2 - 2026-11-06

- Added an explicit `-BrowserExecutablePath` option to the optional dependency
  installer ([`100433d`](https://github.com/fabioc-aloha/Alex_ACT_ONE/commit/100433d54dcdacbf06c5f39e876a1ccd3d395b3a)).
  It validates the selected or inherited browser path before installing
  packages and passes the selection only to renderer processes. There is no
  automatic browser selection, browser download, or parent-environment change.
- Added actionable fetch-policy and access-denied cleanup diagnostics without
  automatic retries, package-directory deletion, or npm policy changes.
  Updated installation guidance. Local Windows verification passed 80 installer
  regressions across PowerShell 7 and Windows PowerShell 5.1, plus actual Mermaid
  SVG and SVG-to-PNG rendering using an explicitly selected installed Edge.
- Reconciled [HANDOFF.md](HANDOFF.md), [RELEASE-CHECKLIST.md](RELEASE-CHECKLIST.md),
  [docs/testing.md](docs/testing.md), and the `0.9.1` release history below with
  published tag [`v0.9.1`](https://github.com/fabioc-aloha/Alex_ACT_ONE/releases/tag/v0.9.1)
  (`a7b4ba6`, manual CI run `42273804899`) and the `-BrowserExecutablePath` and
  working-tree line-ending (`w/mixed`) verification checks. Refreshed offline
  Flint demonstration provenance for `0.9.2`.

## 0.9.1 - 2026-11-06

- Streamlined push CI to run minimum-Node structural and Node 26 integration
  lanes while retaining the full Node 24/26 matrix on manual dispatch and
  weekly runs, and hardened Windows command discovery with per-process path
  caching in [`a7b4ba6`](https://github.com/fabioc-aloha/Alex_ACT_ONE/commit/a7b4ba6facab0c54ffa435833cc590bb18789b37).
  [Full same-commit manual run 42273804899](https://github.com/fabioc-aloha/Alex_ACT_ONE/actions/runs/42273804899)
  passed 533 Windows structural tests per job, 474 Ubuntu structural tests per
  job on Node 24/26, 58 provisioned integration tests per OS, and both canonical
  Windows demo rebuilds, and was published to `Alex_Skill_Mall` in
  [`3c740ba`](https://github.com/fabioc-aloha/Alex_Skill_Mall/commit/3c740ba9a1e506d9a4f65878b8bd775b0e26e740).
- Confined the Markdown-link smoke scan to tracked source documents after
  release preparation exposed it reading a concurrent, already-removed fixture.
  A failing-then-passing regression preserves shipped-document coverage.
- Fixed the production-review findings in pushed commit
  [`e41ccc4`](https://github.com/fabioc-aloha/Alex_ACT_ONE/commit/e41ccc43a6202af7b83e12d8d133906210c0b14d):
  case-insensitive HTML outputs and source-alias guards, per-output DOCX media
  namespaces, literal-code-aware cleanup, and compatible encoded-image validation.
  Corrected Mermaid fallback claims in the HTML and email guides.
- Restricted activation fixtures to shipped surfaces rather than copying
  concurrent scratch state. A Linux socket regression covers the entry type
  that reached Node's recursive-copy assertion.
- Corrected browser verification to bring resized iframes onscreen, wait beyond
  the renderer debounce, and use trusted keyboard activation for saved specs.
  A longer settling interval alone failed; the decisive visibility intervention
  resumed the same stalled charts without remounting. Pointer actions that did
  not deliver clicks were not counted as successful downloads.
- [Same-commit hosted run 42267875970](https://github.com/fabioc-aloha/Alex_ACT_ONE/actions/runs/42267875970)
  passed all required jobs: Windows structural 526 per job, Ubuntu structural
  467 per job on Node 24/26, provisioned integration 58 per OS, and both exact
  Windows artifacts. A fresh local clone passed 526 structural, 58 integration,
  and both artifact checks with an unchanged checkout. Three fresh standalone
  Edge gates passed both pages. No required lane had skipped or failed tests.
  Related diagnostics and documentation links passed.
- Committed and pushed source repairs in
  [`d0d3215`](https://github.com/fabioc-aloha/Alex_ACT_ONE/commit/d0d3215fe585293bad4b1376703e7462b8d8d5b2)
  and
  [`a6a3038`](https://github.com/fabioc-aloha/Alex_ACT_ONE/commit/a6a3038b5f354e662aa8fa2c95a4e9f5ba3b7bd7):
  email-header and executable-HTML checks, network/device image-path rejection,
  literal-code preservation, staged document/media publication with handled-error
  rollback, and a 256 MiB decompressed PNG budget.
- Changed the source installation helper to verify matching installations in
  place, install only when absent, and refuse automatic replacement or
  cross-source duplicates. This deliberately avoids claiming plugin rollback.
- Local Windows/Node 26 verification for `a6a3038` passed 508 structural and
  56 integration tests, with no failures, skips, cancellations, or todos.
  Related diagnostics and documentation links passed. See
  [verification environments and limits](docs/testing.md).
- Hosted verification for that earlier revision was **not green**:
  [run 42259125372](https://github.com/fabioc-aloha/Alex_ACT_ONE/actions/runs/42259125372)
  passed Windows structural jobs but failed Ubuntu structural jobs on both
  Node 24 and 26; provisioned jobs were skipped. Both Ubuntu jobs report
  `ERR_INTERNAL_ASSERTION` in Node's `fs.cpSync` while preparing the
  canonical-route and redirected-owner cases in
  [native-compatibility.test.mjs](tests/native-compatibility.test.mjs).
  Root cause and same-commit integration/artifact evidence were unresolved at
  that revision; the later `e41ccc4` result above closes that source blocker.
- Applied the installed plugin's project scaffold after preview and consent.
  Project guidance, compatibility adapters, handoff, episodic-directory README,
  and workspace settings were created locally; existing tracked files were
  unchanged. Template comparisons, diagnostics, and a second no-op preview
  passed before continuity reconciliation. The files remained uncommitted during
  the readiness review; this release includes the approved scaffold and continuity
  records without adding episodic summaries.

## Published baseline

The [v0.9.0 release record](https://github.com/fabioc-aloha/Alex_ACT_ONE/releases/tag/v0.9.0)
owns earlier release history and delivery evidence. Its frozen and delivered
package recovery checks passed, completing that roadmap verification item.
The original recovery finding and isolated-source retest remain in
[scenario evidence](docs/verification/README.md).

The repairs above ship in `0.9.1`, `0.9.2`, and `0.9.3`, not `0.9.0`. See the
[0.9.1 release record](https://github.com/fabioc-aloha/Alex_ACT_ONE/releases/tag/v0.9.1),
[0.9.2 release record](https://github.com/fabioc-aloha/Alex_ACT_ONE/releases/tag/v0.9.2),
and [0.9.3 release record](https://github.com/fabioc-aloha/Alex_ACT_ONE/releases/tag/v0.9.3)
for final publication and delivery evidence. Preparing a release does not
automatically upgrade the active plugin, profile instructions, or runtime.
