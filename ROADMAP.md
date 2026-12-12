# Roadmap

Updated 2026-12-12. This is the product backlog for maintaining and shipping
Alex ACT ONE, not a history of incidents or an adopter-fleet work queue.
Optimization scope approval is pending; R8 remains open for
observable host evidence as access permits.
Runtime upgrade recovery requires a
design decision before implementation.

Release version: `v0.12.0`. Native installation and activation are separate
from release verification. This roadmap tracks pending work, not an instruction
to reopen completed repairs or change existing installations automatically. See
[installation sources](docs/install.md#installation-sources) for the distinction.
Current verification belongs in [testing](docs/testing.md),
[scenario evidence](docs/verification/README.md), and
[browser evidence](docs/verification/flint-browser.md), not duplicated here.

## Now

**Product focus:** use VS Code Local as the development control, qualify
priority workflows in the Copilot harness, and verify native delivery of
the Flint 1.1.1 source migration. Use that evidence to decide what ONE can
retire or simplify.
Qualify approved changes through the
[delivery gate](#verify-future-delivery-changes). Completed cross-repository
recovery and synchronization are archived; they do not add ongoing operations
to this backlog.
The [0.10.0 verification record](docs/verification/0.10.0-candidate.md) tracks
the release evidence and its limits.
Await the user's manual installation result; do not infer it from publication.

### Review cross-domain optimization scope

**Status:** the requested [optimization plan](OPTIMIZATION-PLAN.md) was saved
on 2026-11-13. It is a design and acceptance reference, not a second backlog.
The user requested a detailed proposal before changes and selected dedicated
creative-writing support as the preferred direction. Plan creation does not
approve implementation.

The standalone [creative-writing pilot](skills/creative-writing/SKILL.md) was
separately approved. Source registration and the
[two CLI cases](docs/verification/README.md#creative-writing-pilot) passed.
Humanizer remains the owner of audience review and AI-tell editing. The pilot
did not retire skills, change the runtime, or qualify other hosts.

**Next action:** obtain a decision on the proposed coding-only retirement set,
retained cross-domain safeguards, and completion ownership. If approved, use
the plan's dependency sequence and representative noncoding acceptance cases,
and record execution here.

Native instruction delivery and browser-fallback changes retain separate
approval and host-parity gates. Do not remove bootstrap or Playwright merely
because native facilities are documented. Existing R8, artifact-delivery,
accessibility, macOS and runtime-recovery work remains open.

**Done when:** the scope decision is explicit. Approved implementation requires
its own observed acceptance evidence and the existing delivery gates; document
lint and a smaller inventory alone cannot establish success.

### Pilot native Copilot capabilities

**Status:** VS Code Local stays the development control while available;
[Microsoft schedules its removal for February 2027](https://code.visualstudio.com/docs/agents/run/move-to-copilot).
Copilot is the compatibility target, not a claim that its behavior is already
equivalent across VS Code, GitHub Copilot CLI, the Copilot app, and Scout.

**Next actions:**

- Start with [R8](#r8-run-fresh-live-host-scenarios). Hold the prompt, model,
  effort, and permissions constant where possible; compare first response,
  completion, tool friction, and whether the workflow resumes after a reply.
- Pilot native Plan and review using an existing read-only review case and a
  document-planning case. `deep-review` is the first retirement candidate:
  it forwards to `code-review` deep mode. Keep the direct owner route until
  independent perspectives, evidence-backed synthesis, and the read-only
  boundary are verified. Do not infer TDD, mutation, or security-audit parity.
- Where available, use [model comparison](https://code.visualstudio.com/updates/v1_147#_model-comparison-improvements-preview)
  to improve `adversarial-review`: compare a real decision or editorial task
  against one explicit rubric. Keep the portable single-session critique;
  preview availability and agreement between models are not proof of quality.
- Prefer native tools when they can complete a task. Use
  [Skills over MCP](https://code.visualstudio.com/updates/v1_147#_skills-over-mcp)
  only after observing a server advertise and a client load the skill with
  consent. Retain bundled guidance and current bootstrap/browser fallbacks
  until their [transition gates](OPTIMIZATION-PLAN.md#separate-migration-opportunities)
  pass. Migrate only user-facing prompt aliases with a verified invocation gap.

**Done when:** decisions name the replacement, required behavior, supported
clients, fallback, and evidence. Do not retire a skill solely because a native
feature has a similar label. Preserve the separate optimization scope decision.

### R8. Run fresh live-host scenarios

**Status:** fresh installed `0.9.5` CLI and VS Code `.2` cases ran on 2026-11-08.
[The task-local evidence](archive/verification/host-scenarios/2026-11-08/README.md)
records six complete CLI responses with successful guidance-only process gates
and separately reviewed expected observations. Native VS Code responses show
the representative boundaries, but transcript truncation and two unanswered
clarification forms prevent a complete native verdict. Scout and Copilot app
remain not run by explicit user scope. Historical findings/retests remain
in [scenario evidence](docs/verification/README.md), not rewritten as new passes.
The [additional native probes](archive/verification/host-accessibility/2026-11-08/native-observations.json)
reproduced truncated tool arguments and paused clarification forms. Queued
and separately steered synthetic follow-ups exposed no completed answers,
including after the user reported answering the forms. The user approved
archiving only those test chats, preserving history. R8 remains open; another
identical rerun is not the next action without an observable completion path.

The [2026-11-25 pilot](docs/verification/2026-11-25-copilot-flint-pilot.md)
passed both adapted two-turn probes in standalone CLI and observed a read-only
native Plan result. This does not qualify a native review replacement or
establish parity with VS Code Copilot, the Copilot app, or Scout.

The [2026-11-26 Copilot probe](docs/verification/README.md#2026-11-26-copilot-harness-probe)
failed the plain-chat first turn for chart and recovery. Resume and automatic
instruction inclusion were not verified, and the Local control was not run.

Use the [versioned cases and run guide](docs/verification/README.md) to exercise
reasoning, review, recovery, conversion, chart, and draft-only workflows.
Preserve missing-input, denied-tool fixture, unsupported-output, read-only,
and approval-boundary cases rather than testing only successful requests.

**Next actions:**

- Retest just the [text-only chart case](docs/verification/README.md#text-only-clarification-and-resume)
  in fresh top-level VS Code Local and Copilot chats. Match the loaded package,
  model, effort, and permissions where possible. If a form opens, record the
  first-turn failure and stop that probe; do not queue a reply. If it asks in
  chat, record the reply and resulting actions. Check instruction inclusion in
  the Debug Logs separately before attributing the failure to the plugin.
- Repeat in Scout and the Copilot app as access permits. Expand VS Code coverage
  only with separately observed cases, not by inheriting the boundary-test result.
- Record the loaded plugin root, source revision when available, host/version,
  model/settings, instruction state, exact invocation, response, and tool actions.
- For Scout, verify the shared Copilot CLI store, **Load Copilot CLI skills**,
  the plugin-root check, separate MCP registration, and full restart.
  Use the no-write host activation readiness report before any consented apply.
- Keep unavailable hosts marked not run and unavailable observations unverified.
  Synthetic denied-tool facts are not proof that a real host enforced a denial.

**Done when:** each available host has task-local, inspectable results in the
[manual evidence template](RELEASE-CHECKLIST.md#manual-release-evidence), including
failures and limitations. Discovery, instruction loading, MCP connectivity, and
end-to-end behavior must remain separate claims. Do not mark an inaccessible
host freshly verified or infer semantic compliance from structural tests.

### Verify future delivery changes

**Status:** release verification follows the
[release checklist](RELEASE-CHECKLIST.md). Each later source or delivery change
needs its own evidence; an earlier candidate's green CI is not transferable.
The `0.9.4` source hardens reusable artifact/authentication safeguards and
provides a [lean package](docs/package.md), with both Flint demonstrations and
runtime owners retained. Its source-path delivery, publication and installed
parity require separate exact-candidate observations.
[Source and Mall 0.9.5 publication are complete](archive/verification/release-0.9.5/README.md);
after an explicit manual-install publication exception.
The subsequent [host verification](archive/verification/host-scenarios/2026-11-08/README.md)
matched every installed/cache payload file and the preserved instruction
preview against the release. This establishes exact installed bytes, not
complete host semantics or future delivery behavior.
Later changes cannot
inherit those results or move an existing release tag.
The [verification record](docs/testing.md) owns source and package observations;
local Windows results are not a replacement for a green same-commit matrix.

**Next actions:**

- Require the activation fixture boundary, conversion source/media/code
  preservation regressions, and corrected browser settling checks to pass
  for the selected candidate. Keep actual browser observations separate from
  structural tests, as described in the [browser evidence](docs/verification/flint-browser.md).
- Keep Mall-first onboarding and preserve the historical direct-install
  deprecation warning in the
  [candidate-testing record](docs/testing.md#testing-the-repository-candidate).
  Later candidate-route changes need separately approved native installation
  evidence; source mounting or a version string alone is not enough.
- For each candidate, revalidate the exact marketplace source-subdirectory
  schema/adapter when changing the currently published lean route or another
  delivery mechanism.
  Preserve all required runtime owners/resources and both exact Flint demos,
  while keeping maintainer archive and source-only CI tooling out of that package.
  Disposable plugin-directory discovery is not marketplace-install verification.
- For each approved source change, commit and push the reviewed candidate to main.
- Require the Windows/Ubuntu structural matrix, provisioned integration lanes,
  and exact demo rebuilds for that same commit. Verify from a clean clone using
  the [environment contract](docs/testing.md).
- Attach applicable live-host results and explicit unresolved limitations.
  Follow the [release checklist](RELEASE-CHECKLIST.md), not a green-test
  shorthand for release readiness.
- If publication is requested, choose a new version, review source-versus-release
  notices, publish an immutable release, and update the optional Mall route.
  Do not move existing published tags.
- Before enabling automatic plugin replacement, design and test staged delivery
  and rollback without overwriting unrelated profile state. The source helper
  now refreshes only Alex Mall and reports versions by default; explicit
  `-Apply` in `install-and-check.ps1` installs/updates the latest Mall release,
  bootstraps guarded owned instructions and sets up dependencies from that
  installed owner's pins. It never uninstalls first. That is not staged/transactional rollback
  or standing authority for automatic replacement.

**Done when:** the selected delivery operation is verified end to end.
A source push, tagged release, Mall update, plugin installation, profile
activation, and runtime upgrade are separate operations requiring their own
approval. No publication or installation is authorized by this roadmap.

## Next

### Verify native Flint 1.1.1 delivery

**Status:** source pins both Flint packages at `1.1.1`, migrates both demo
annotations to `annotate-text`, and rebuilds both demos against the updated
CI lock. The lock was generated and installed through the Microsoft npm
proxy. [The earlier pilot](docs/verification/2026-11-25-copilot-flint-pilot.md)
retains the original failures and controls. The bundled Interaction Lab now
demonstrates separate highlight, viewport, and population state, with
[offline acceptance evidence](docs/testing.md#flint-111-source-migration).
That example reloads a prevalidated board on filter changes; it does not
verify in-place updates via Flint's application API. The earlier ONE `0.9.7`
and the active runtime were not changed. Native App UI and supported-host
parity remain unverified.

**Next actions:**

- Pilot [fullscreen MCP Apps in VS Code](https://code.visualstudio.com/updates/v1_148#_support-for-fullscreen-mcp-apps).
  Test interaction there and a static artifact wherever App UI is absent.
  Evaluate the upstream Canvas integration separately; it is not a portable
  replacement for Flint execution, output verification, or saved artifacts.
- Use the installed runtime's advertised schemas for map and annotation
  probes. Verify actual state and saved output separately from tool responses.
  A `flint://` resource or `get_flint_skill` does not prove SEP-2640 support.
- Keep Playwright separate. The same proxy listed stable `0.0.85` alongside
  a prerelease `latest` tag, while ONE pins `0.0.84`. Do not adopt the tag or
  silently substitute another version. Investigate the tag separately and
  keep the fallback until native-browser parity is observed.

**Done when:** claimed hosts have separate evidence for live UI and saved
static output, and the exact source passes the delivery gates. Any active
runtime switch requires separate approval and the
[runtime recovery design](#r9-make-runtime-upgrades-reproducible-and-recoverable).

### Verify artifact delivery in supported hosts

**Status:** [fresh VS Code artifact observations](archive/verification/host-scenarios/2026-11-08/README.md)
verify a requested plan, native agent JSON, shell output, and direct MCP file
output in Git-visible repository destinations. Ignored-copy and changed-source
controls failed as expected; copying to a Git-visible destination resolved the
synthetic stranded result. Native browser rendering is observed, while its
inline screenshot did not establish file delivery. Scout/Copilot app and
strong host enforcement remain unverified.
[A user-approved external synthetic destination](archive/verification/host-accessibility/2026-11-08/external-artifact.json)
now has exact-byte verification and approved cleanup. Native trusted
download-button activation exposed neither a download event nor a saved file.
That limitation is not replaced by headless download evidence. Synthetic
checker metadata is not a natural host-stranding incident.

The local [report-and-chart pilot](docs/verification/README.md#report-and-chart-delivery-pilot)
verified the linked files and their data. A missing required SVG kept the
control in draft. This is verification of a repository artifact set, not
evidence of native delivery or host enforcement.

**Next actions:**

- Later canonical instruction updates still require separately approved
  source/package delivery and exact-target bootstrap operations.
- Exercise the [storage contract](skills/proactive-awareness/references/project-artifact-storage.md)
  in fresh supported-host sessions: requested plans, shell/MCP output,
  subagents, ignored deliverables, and explicit external destinations.
- If stronger enforcement is approved, implement the bounded ledger/checker
  and host adapters from the
  [persistence guide](archive/plans/ARTIFACT-PERSISTENCE-FOR-ALEX-ACT-ONE.md).
  First prove supported hook schemas, invocation, and blocking decisions with
  harmless fixtures. Name arbitrary-write and unavailable-host gaps.
- Keep repository storage, frozen recovery integrity, remote backup, installed
  activation, and runtime enforcement as separate verification claims.

**Done when:** available-host observations prove the claimed instruction
behavior and any approved runtime enforcement; unsupported operations remain
explicitly unverified. The recovery checker does not certify future writes.

### Support unified installation and dependencies on macOS

**Priority:** urgent follow-up after the Windows-focused `0.10.0` release.
This does not block `0.10.0` or waive any of its existing release gates.

**Status:** the owner authorized implementation on 2026-12-12. A POSIX
[setup helper](install-and-check.sh) now mirrors the PowerShell helper's
contract on the `freddy/linux-macos-setup` branch: report first,
`--apply` only with explicit approval, Mall-only catalog refresh,
bootstrap conflict preservation, no sudo, and no silent Homebrew, Python,
or Pandoc installation. It is verified on Linux (dedicated tests in
`tests/install-and-check-sh.test.mjs`, plus the existing Ubuntu CI lanes
for the runtime). macOS installation, activation, and optional tool
setup remain unverified until the same script is exercised on a Mac;
no macOS support claim is made yet.

**Next actions:**

- Define supported macOS versions and start with Apple Silicon. Design a
  native setup path that does not require PowerShell; claim Intel support only
  after native Intel verification. Preserve the consent boundary: report
  first, and require explicit approval before installing, updating, or activating.
- Verify Alex Mall registration/refresh, latest-release installation/update,
  installed-owner dependency pins, per-profile instruction bootstrap, conflict
  preservation and environment restoration on the selected native hosts.
- Design missing-Pandoc installation through an existing Homebrew and Pillow
  installation in an explicitly selected existing Python environment. Respect
  externally managed Python environments and configured package sources.
  Do not silently install Homebrew/Python, force upgrades, escalate privileges
  or bypass package-manager policy.
- Handle architecture-specific package prefixes, private/global npm locations,
  executable discovery and paths containing spaces. Select compatible browser
  executables and Playwright launch settings without inheriting Windows paths
  or assuming Edge is installed. Keep browser acquisition separately approved.
- Add macOS test/CI coverage for the declared platform baseline, including
  missing prerequisites, failed/no-op installers, denied changes, profile
  conflicts, version drift and no-install modes. Preserve Windows/Ubuntu
  behavior; do not infer native macOS success from their passing fixtures.

**Done when:** a fresh checkout on each claimed macOS architecture has
inspectable default-report and consented apply results, installed-package and
bootstrap verification, selected-Python/Pandoc probes, MCP launches and real
conversion/render output. Record browser/host limitations and preserved
unrelated user state. Unsupported architectures or hosts remain unverified;
no existing release gains a macOS support claim retroactively.

### R9. Make runtime upgrades reproducible and recoverable

**Status:** design decision pending; active-runtime changes remain deferred.

The [provisioner](skills/setup-dependencies/scripts/provision-runtime.mjs)
installs into shared active state. The [CI/demo lock](ci/runtime/package-lock.json)
protects build reproducibility, not user-runtime upgrade recovery.

**Decide first:**

- Which runtime packages and transitive dependencies are locked, how integrity
  is reviewed, and how selected-server upgrades preserve unselected packages.
- How a candidate runtime is staged, verified, selected, and rolled back across
  supported platforms without silently switching a running host.
- How retained runtimes are owned and eventually cleaned up without removing
  user or unrelated package state.
- What a restore manifest records: exact versions, lock and required artifact
  hashes, prerequisites, and exclusions. Keep credentials and user state out.
  Use the manifest in a disposable rollback exercise; a matching inventory
  alone is not proof that the prior runtime launches and renders.

**Done when:** a failed stage leaves the previous runtime usable; versions,
launches, and real rendering pass before an explicitly approved switch; rollback
is demonstrated in disposable fixtures. Preserve configured registries, npm
policy, explicit runtime-root selection, consent, and host reload boundaries.
Do not use the active user runtime as a failure-test fixture.

### Extend accessibility and browser coverage

**Status:** the [expanded local gate](archive/verification/host-accessibility/2026-11-08/browser.json)
passes baseline SVG text/mark/outline contrast and additional keyboard/focus
restoration on both demos. Approved contrast-tuned theme variants and numeric
heatmap mapping preserve the data and bounded score domain. Screen-reader
speech, remaining gestures/chart families, color-to-color distinguishability,
and integrated-browser saving remain pending.

Build on the [recorded browser scope and limitations](docs/verification/flint-browser.md)
rather than rerunning the same happy path and calling it full accessibility.

**Next actions:**

- Verify actual screen-reader announcements and keyboard traversal across the
  remaining chart types, controls, gestures, and focus-restoration paths.
- Measure SVG text and meaningful chart-color contrast, beyond the sampled shell.
- Verify saved-spec completion in a native integrated browser where supported;
  headless Edge saving is not evidence that the native host saved a file.
- Add browser/OS cases where they change a supported-delivery claim. Decide
  browser provisioning explicitly before adding a required CI browser lane.

**Done when:** the expanded cases have reproducible observations, regression
coverage for fixes, and a published evidence boundary. Unsupported paths stay
blocked or unverified; they must not be hidden behind a passing aggregate.

## Watchlist

- **Native instruction delivery:** retain preview-first bootstrap and receipts
  until supported-host probes establish real activation and safe removal.
  The Copilot harness [supports modular user instructions](https://code.visualstudio.com/docs/agents/reference/custom-instructions-reference#_user-instructions)
  in the folder bootstrap already uses. Before Local retires, verify discovery,
  request inclusion for file and no-file tasks, and skill-owner routing in a
  fresh Copilot session. File parity and skill discovery alone do not prove use.
- **Scout command support:** use owning-skill invocation while plugin prompt
  commands remain unavailable in the recorded baseline. Recheck when the host
  changes; do not add another alias to compensate for a missing host surface.
- **Dependency changes:** review version/integrity changes, launch/render behavior,
  upstream notices, and exact artifact differences before updating pins or locks.
  Do not relax registry policy or artifact checks to make an upgrade pass.

## Completion rules

- Keep this repository focused on maintaining and shipping Alex ACT ONE.
  Adopter files/backlogs and fleet or governance operations remain in their
  owning repositories; a past authorized recovery grants no standing scope.
- Close work against its stated acceptance evidence, not implementation alone.
- Keep evidence with the candidate/task; collect no cross-session skill telemetry
  or standing behavioral ledger.
- Keep related docs, generated catalogs, and links consistent. Link to canonical
  results rather than copying changing totals into the roadmap.
- Preserve explicit consent for installation, activation, sending, publication,
  and runtime switching. No unattended changes are planned.
- Provider-specific operations remain outside ONE; no new shared continuity
  store or replacement for human judgment is planned.
