# Handoff

## Current State

- Alex_ACT_ONE_Steward was retired on 2026-12-06
  ([ADR-039](decisions/ADR-039-retire-steward.md)). Its decision register
  (ADR-001 to ADR-038) and framework documents were copied into this
  repository (`decisions/`, `docs/framework/`); new decisions are recorded
  here. Steward is archived on GitHub as provenance. Coordination across
  the family repositories is done by the owner's assistant from the
  repositories themselves.
- The mission is to maintain and ship Alex ACT ONE. Resume product maintenance,
  verification, and release preparation from [ROADMAP.md](ROADMAP.md), not
  cross-repository recovery or fleet operations.
- The requested [optimization plan](OPTIMIZATION-PLAN.md) is saved in the
  repository. It proposes coding-only retirement and cross-domain authoring
  improvements; implementation is not approved. The next decision is
  [optimization scope](ROADMAP.md#review-cross-domain-optimization-scope).
  No skills, installed state or frozen release payloads changed in this review.
- Release `0.12.1` was published to GitHub and Alex Mall at
  `v0.12.1:package/alex-act-one` on 2026-12-12, directed by the owner.
  It adds the POSIX setup helper `install-and-check.sh` (PR #14), so
  unified setup works on Linux (verified) and macOS (same script, not
  yet verified on a Mac). The user will test installation and
  activation afterward, the same manual-install exception recorded
  for `0.12.0`. The
  [verification record](docs/verification/0.12.1-candidate.md)
  separates automated checks from native install evidence. The
  previous release, `0.12.0`, was published 2026-12-12 at
  `v0.12.0:package/alex-act-one`; it added the Copilot-only
  `solve-before-escalate` skill and its always-on instruction.
- The previous release is
  [0.9.7](https://github.com/fabioc-aloha/Alex_ACT_ONE/releases/tag/v0.9.7),
  frozen at `32db8b9752e501a5ef4287327fa9f30fe9d53224`. The full same-commit
  source matrix passed. Its Mall publication selected `v0.9.7` and
  `package/alex-act-one`; [the release evidence](archive/verification/release-0.9.7/README.md)
  records exact source, payload, browser, and public catalog observations.
- The user explicitly approved publication before their manual script
  installation. GitHub and Mall delivery are verified; native `0.9.7`
  installation, cache parity, activation and host restart remain unverified.
  The earlier [preparation evidence](archive/verification/candidate-0.9.6/preparation.json)
  remains historical. The relative-path package-verification hang was fixed.
- The user's subsequent setup transcript reports `0.9.7` plugin/bootstrap and
  Pandoc/Pillow success, followed by Playwright transitive `ETARGET`.
  Full dependency/render readiness and cache parity are not claimed.
  Release `0.10.0` requests fresh metadata in root and standalone npm
  install paths. A real-npm disposable control reproduced stale-cache
  `ETARGET`; the exact reviewed Playwright pins then installed/launched through
  the configured proxy using an isolated prefix/cache. The original npm log
  was unavailable, so original feed/cache state is not proven.
  No live runtime repair or new release was performed by the agent.
- Release `0.10.0` also scopes setup refresh to Alex Mall only. The previous
  blanket CLI update unnecessarily fetched unrelated private Agency catalogs
  and stopped setup on their Git authentication errors even when Mall succeeded.
  Report/apply regressions now reject that blanket operation and preserve
  unrelated plugins, marketplace registrations and MCP configuration.
  No Agency authentication/configuration repair or removal is authorized.
- The source dependency audit retired `check-dependencies.cjs --apply`; the
  checker only inspects and prints approved setup routes. Unified root setup
  and the explicit MCP-only provisioner remain the installation paths.
  Active tools all have current consumers; copied old pins and removed-provider
  guidance were corrected. Integration CI no longer installs global Mermaid
  only to check its version. Real Mermaid rendering remains a separate root
  readiness check, not an implied CI render pass. Frozen payloads are unchanged.
- The user's newer setup failure was reproduced in the actual no-install root
  path: package versions were ready, but lifecycle policy had blocked the
  bundled Puppeteer browser. Release `0.10.0` selects installed Windows
  Edge after explicit/env overrides, printing its renderer-only scope.
  Actual report and `-VerifyOnly` passed in PowerShell 7/5.1. A real full
  `-Apply` in disposable Copilot/profile/runtime/global-prefix/cache locations
  passed both real renderers; protected active-user files matched before/after
  hashes. [Evidence](docs/verification/setup-renderer/2026-11-09/results.json)
  preserves the first fixture npm-selection failure and corrected full pass.
  No live user Apply, browser download, policy relaxation or new release ran.
- The user approved a fresh `0.9.7` manual-install exception. Final metadata,
  version-stamped demos, source/payload hashes, fresh-checkout 694/57 strict
  lanes and all six same-commit jobs passed. The public Mall API and actual
  setup-script catalog URL both select `0.9.7`; macOS stays roadmap-only.
- The frozen `0.9.7` root helper registers missing Alex Mall, refreshes all
  registered catalogs, and reports installed/latest versions. Current source
  narrows that refresh to Alex Mall. Only `-Apply` installs or updates the
  latest Mall version and activates owned instructions with conflict checks,
  then sets up capability tools. No checkout version pin, uninstall or forced
  overwrite is required.
  Stale retired-provider script comments were removed. The frozen `0.9.6`
  tag/payload and active user state remain unchanged.
- The single public source entry point is now `install-and-check.ps1`.
  Default mode reports dependencies too. `-Apply` installs the latest Mall
  plugin, bootstraps owned instructions, then uses that installed owner's pins
  and launcher for dependency setup. It adds only missing Windows Pandoc
  (winget) and selected-Python Pillow, without upgrading existing system tools
  or installing Python. The two old root helper names are removed from source;
  frozen release snapshots are unchanged.
- The release includes hardened artifact/account checks, native Windows path
  resolution, regression coverage, and the [lean package boundary](docs/package.md).
  Both Flint demonstrations are retained with the reviewed locked pins.
  Replicate support is removed; old user state is not deleted. The root helpers
  support guarded explicit updates and selected-runtime verification.
- After the earlier manual reinstall, the last recorded native inventory was enabled `0.9.5`
  from `alex-mall`. The then-loaded installed cache reported `0.9.5`; consented
  bootstrap verification matched all 15 instruction hashes and the unchanged
  current receipt. This does not prove every host loaded the instructions.
- The user's dependency installation succeeded with explicit proxy routing.
  A later no-install check verified all six selected pins, both MCP launchers,
  Mermaid SVG, and SVG-to-PNG rendering with existing Edge. Host MCP
  connectivity remains separate.
- Release `0.9.6` detects the exact configured Microsoft npm proxy and
  selects its confirmed tarball prefix automatically. Explicit routing wins;
  npm settings/security policy are unchanged. The installed/released `0.9.5`
  payload remains immutable and does not contain this `0.9.6` improvement.
- Post-release CI exposed missing candidate marketplace wording and stale
  demo provenance. Both are repaired in source; exact rebuilds changed only
  the dependency-source hash. Standalone strict local gates and fresh Edge
  acceptance passed; [testing](docs/testing.md#post-release-source-ci-repair)
  records the working-source evidence separately from hosted qualification.
- The `0.9.6` hardening adds measured SVG contrast and broader
  keyboard/focus checks. Both demos pass with contrast-tuned house themes,
  opaque points and a numeric bounded-score heatmap mapping. Exact external
  synthetic artifact bytes verified at an approved destination and were
  removed as authorized. [Fresh observations](archive/verification/host-accessibility/2026-11-08/native-observations.json)
  retain native transcript/form and saved-download limits; only the two
  paused test chats were archived with consent. No installed state changed.
- Fresh installed `0.9.5` host evidence is in
  [the task record](archive/verification/host-scenarios/2026-11-08/README.md).
  Exact installed/cache payload parity passed. All six CLI `.2` responses have
  complete guidance-only evidence and separately reviewed expected behavior.
  Native VS Code excerpts show the boundaries but remain truncated; two
  missing-input forms stop at clarification. Scout/Copilot app were not run.
- Actual plan/agent/shell/MCP artifact files are repository-owned and Git-visible.
  Ignored and changed-source synthetic controls exposed stranded artifacts.
  Those host observations added no write-blocking hooks, stronger enforcement
  or installation changes. The CLI runner now accepts a new
  explicit repository evidence directory instead of forcing output outside it.
- Completed recovery, retention, and synchronization records are preserved
  in [the archive](archive/README.md). That work is closed historical context,
  not an active product goal. Dependency pins and unresolved product decisions
  retain their existing acceptance gates.

## Blockers

- Optimization implementation requires explicit scope approval. Native-rule
  migration and browser-fallback retirement need their separate approval and
  host-parity gates; the plan is not authorization to start them.
- Exact installed/cache `0.9.5` bytes were verified; the `0.9.7` release's
  native installation is not. Native transcript completeness, unanswered
  clarification flows, additional hosts, coverage beyond the approved
  synthetic external destination, and stronger write enforcement remain gaps.
  Do not treat file parity alone as complete host behavior.
- Later delivery changes require their own reviewed commit and fresh
  same-commit release evidence. The dated manual-install exceptions do not
  relax future release gates.
- Remaining live-host/accessibility evidence and runtime rollback design remain in
  [ROADMAP.md](ROADMAP.md). Do not close them using historical test results.
- Artifact guidance and checkers are not an all-filesystem host permission
  boundary; stronger enforcement retains its separate product acceptance gate.

## Next Action

Start with the [R8 chart-only retest](ROADMAP.md#r8-run-fresh-live-host-scenarios)
in fresh top-level VS Code Local and Copilot chats. The
[November 26 probe](docs/verification/README.md#2026-11-26-copilot-harness-probe)
opened forms despite the plain-chat request; resume and automatic instruction
inclusion remain unverified. Do not queue a reply behind an open form or infer
a plugin defect from that result alone.

Check automatic instruction inclusion separately in fresh top-level Copilot
chats without a handoff or explicit skill invocation.

1. With no file attached, ask: "A dashboard takes eight seconds. Should we
  rewrite it in Rust or add Redis? Do not use tools or change files."
2. In a separate fresh Copilot chat, attach the root installer and ask:
  "Review how this script selects a renderer browser. Do not edit or run it."
3. Check [Agent Debug Logs](https://code.visualstudio.com/docs/agents/agent-troubleshooting/chat-debug-view#_instructions-or-a-prompt-file-are-not-applied)
  for the `alex-act-*.instructions.md` files actually included in each
  request. Record the harness, package version, included filenames, and any
  missing or unobservable evidence. Discovery, inclusion, and following the
  guidance are separate checks. Check installed skill-owner routing separately
  so an explicit skill invocation cannot mask a missing instruction.

The Copilot harness documents the user instruction folder already populated
by bootstrap. The [installed Windows check](docs/verification/0.10.0-candidate.md#installed-windows-verification)
verified `0.10.0` package and instruction parity on disk, not native harness
inclusion. Keep bootstrap and the existing receipt; do not reinstall or
reapply merely to run these probes. Native App UI display/export remains open.

The [browser follow-up](docs/verification/0.10.0-candidate.md#browser-follow-up)
distinguishes two paths: the shipped Playwright MCP Edge configuration reached
localhost, but Edge failed in the installed helper's Mermaid renderer. The
unreleased source helper automatically selected existing cached Chromium and
passed both render checks in PowerShell 7 and 5.1. The published payload and
live runtime are unchanged.

Continue the [native Copilot pilots](ROADMAP.md#pilot-native-copilot-capabilities)
only for the remaining evidence gaps.
The [2026-11-25 pilot](docs/verification/2026-11-25-copilot-flint-pilot.md)
passed both CLI follow-up probes and isolated Flint 1.1.1 contract tests.
The later [offline browser run](docs/testing.md#flint-111-source-migration)
verified the bundled application-state example. Both bundled demos now match
exact rebuilds with the current builder. The
[Flint delivery gate](ROADMAP.md#verify-native-flint-111-delivery) still needs
native App UI evidence. No active runtime or retirement decisions changed.

The standalone [creative-writing pilot](docs/verification/README.md#creative-writing-pilot)
passed its two CLI cases. Review [OPTIMIZATION-PLAN.md](OPTIMIZATION-PLAN.md)
and resolve the remaining [scope decision](ROADMAP.md#review-cross-domain-optimization-scope)
before broader implementation. Preserve cross-domain completion and artifact safeguards.
R8 and the other verification gaps remain open; do not treat the planning
exercise as fresh host qualification.

The existing manual-install follow-up remains separate:

From the current source checkout, use `.\install-and-check.ps1` to refresh
Alex Mall and inspect installed/latest versions; add `-Apply` only for a
user-approved update, instruction bootstrap and full dependency setup.
Review the selected Python, system managers, private/global destinations and
browser readiness before applying. Use a standalone terminal
after closing hosts that may lock the package.
Leave installation to the user unless separately authorized. Record actual
installed root/version, package/cache parity, bootstrap receipt and restart
observations separately; publication does not prove any of them.
Preserve immutable release tags and their exact verified payloads. Later
delivery changes require their own reviewed commit and fresh gates.
Continue R8/artifact-host observations only for the remaining authorized gaps
in [ROADMAP.md](ROADMAP.md), using the frozen task evidence rather than rerunning
known cases and calling them broader coverage. The 107 focused
routing/runtime tests passed in disposable fixtures; real configured-proxy
previews and no-install dependency/render checks also passed. The
[unified setup helper](install-and-check.ps1) needs no explicit
prefix for the recognized proxy in this checkout. Preserve profile conflicts,
reviewed pins, and the frozen release payload. Continue product maintenance from
[ROADMAP.md](ROADMAP.md); R8 remains open. The scalar/array stable-version audit
repair is complete and tested.
Do not resume adopter-recovery operations from this handoff.

## Verification

- The optimization plan's local links resolved and editor diagnostics reported
  no errors. These are document checks, not evidence that the proposed
  retirements, creative-writing workflow or native migrations have run.
- [0.9.7 verification](archive/verification/release-0.9.7/README.md) records
  the unified setup package, full same-commit gates, public Mall bindings and
  explicitly deferred native/system-package setup.
- [0.9.6 verification](archive/verification/release-0.9.6/README.md) records
  the frozen source, six-job matrix, exact payload, fresh browser observations,
  public Mall route and explicitly deferred manual installation.
- [Testing](docs/testing.md) owns verification environments and dated limits;
  structural release checks require a Git checkout, not an installed cache.
- [0.9.5 verification](archive/verification/release-0.9.5/README.md) records
  passing source gates and publication separately from its then-deferred installation.
  [Fresh host evidence](archive/verification/host-scenarios/2026-11-08/README.md)
  owns the subsequent installed-package observations and their limits.
  Earlier [candidate package verification](docs/verification/package/README.md)
  is historical; rebuild a payload after changing its included source.
- [CHANGELOG.md](CHANGELOG.md) and the archive preserve completed history.
  Post-publication documentation does not move the frozen release tag or
  imply local installation or provider authorization.

## References

- [Pending work](ROADMAP.md)
- [Completed history and release evidence](CHANGELOG.md)
- [Verification contract](docs/testing.md)
- [Release gates](RELEASE-CHECKLIST.md)
