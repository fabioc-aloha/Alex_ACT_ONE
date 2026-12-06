# ADR-031 Proposal: Selective Optional Dependency Installer

**Status:** Accepted and implemented
**Date:** 2026-10-16
**Severity:** Behaviour

## Decision

Provide a reproducible PowerShell installer for the five dependencies the user
selected: Flint MCP, Playwright MCP, JSZip, Mermaid CLI, and svgexport.
Exclude Replicate, optional plugins, Pandoc, and Pillow. The latter two are
already present and are outside the requested npm package set.

## Exact Scope

In `Alex_ACT_ONE`:

- Add `install-optional-dependencies.ps1`.
- Add `tests/install-optional-dependencies.test.mjs`.
- Update `RELEASE-CHECKLIST.md` with preview/apply usage and the distinction
  between optional dependency setup and plugin reinstall.

In Steward: this proposal and `operations/ledgers/curation-log.md`.
No installed plugin edits, registry changes, npm policy changes, live installs,
commits, pushes, version bump, or publication are included.

The user explicitly approved this exact scope and isolated tests on
2026-10-16.

During validation, the user additionally approved `tests/smoke.test.mjs`:
its previous directory-level provisioning gate incorrectly treated a partial
runtime as an installation of all servers, including excluded Replicate.
Gate each MCP test on that package's metadata instead, keeping broken
installed packages as failures. Unknown-route rejection needs no packages
and must always run.

## Design and Prior Art

Read pins from `scripts/shared/dependencies.cjs`; do not duplicate versions.
Reuse the existing private runtime convention for MCP packages and JSZip.
Mermaid CLI and svgexport use the configured npm global prefix.

Preview by default: show the configured registry, npm global prefix, private
runtime target, and exact packages without installation or filesystem writes.
Only `-Apply` installs. Before any installation, query every exact pinned
version using the configured registry; a missing pin stops the whole batch.
Do not change the registry, edit npmrc, override fetch policy, or update pins
to work around a delayed proxy. Fail explicitly on native command errors.
Verify exact installed metadata for all packages and the pinned MCP launcher
versions before reporting success.

The existing provisioner installs Replicate unconditionally; using it would
violate the user's explicit exclusion. Changing the existing provisioner's
default contract would broaden the task unnecessarily. A small operator
entry point that reads the shared dependency registry is preferred.
The existing dependency checker also includes non-npm tools and does not
provide selective MCP provisioning.

## Risk and Rollback

Package installation executes third-party lifecycle scripts and may download
browsers. Preview/apply makes that boundary explicit. Installation can
partially succeed before a later package fails; do not report all installed
or automatically remove shared user dependencies.

The current Microsoft proxy lists all five pinned versions, but npm
`EALLOWREMOTE` rejects the feed tarball URLs. This installer must expose that
error and stop, not bypass it or claim that metadata lookup proves downloads.

Rollback of this source change is its three ONE files. Reverting the source
does not undo user installations. No automatic uninstall is included.

## Verification and Revision

Use isolated fake npm state on PowerShell 7 and Windows PowerShell 5.1.
Assert preview writes nothing, pins come from the shared registry,
all versions are checked before installation, scopes are correct, Replicate
is absent, failures stop without policy/registry overrides, and version
verification failures cannot become success.
Run targeted tests, ONE suite, Steward `qa:one` and `qa`, changed-file
diagnostics, and whitespace checks.

Revisit if shared pins or runtime layout changes, if the proxy requires
approved additional configuration, or if the existing provisioner gains a
selective package contract that makes this wrapper redundant.

## Implementation Evidence

The root PowerShell entry point reads `MCP_SERVERS` and `TOOLS` from the
canonical shared registry, selecting only Flint, Playwright, JSZip, Mermaid
CLI, and svgexport. Bare invocation previews the configured registry, exact
specs and installation paths. `-Apply` confirms every exact version before
starting installs, uses private/global scopes as approved, verifies installed
metadata and both MCP launcher versions, and stops on native command errors
without registry or policy changes. Partial installation is explicitly
reported as possible on failure. It never installs Replicate or plugins.

Fourteen isolated tests passed, seven under PowerShell 7 and seven under
Windows PowerShell 5.1. Fake npm state covers no-write preview, canonical pins,
scope selection, all-pin preflight, missing/wrong proxy versions, policy
failure, installed-version mismatch, and launcher-output mismatch.
Removing installed-version validation in a disposable source copy made the
two version-mismatch tests fail; no live source was mutated.

The smoke-test correction was separately checked against a disposable broken
Flint package: metadata existed but its launcher target did not. The test
failed rather than skipping. Missing package metadata now skips only that
package, while unknown-route rejection always runs.

The real Windows PowerShell preview succeeded using the configured Microsoft
proxy and showed the five approved pins, with no installation. Final ONE
suite: 124 tests, 121 passed, zero failed, three absent-MCP skips. Steward
`qa:one` passed 269 links plus semantic/runtime/README checks; Steward `qa`
passed 120/120 during implementation.

No real `-Apply`, npm policy change, registry change, optional-plugin install,
commit, push, or release was performed for this installer. The earlier
environmental `EALLOWREMOTE` blocker remains; this script does not bypass it.

## Proposed npm 12 Proxy Routing Repair

The user's real apply failed on `emoji-regex@10.6.0`. Inspection of the
actually invoked npm 12.0.2 source shows `allow-remote=none` is its default,
not an explicit override in the inspected user/global configuration. Its
registry-tarball exemption requires the effective tarball URL to match the
configured registry. The proxy metadata advertises a different Microsoft
feed host, so this exemption does not apply.

npm 12 implements `replace-registry-host` with a full URL prefix: it can swap
the backend feed prefix for the configured registry prefix while retaining
the package path. The approved proxy's GET tarball route for the failing
package returned 303 to Microsoft blob delivery (no content saved and no
redirect followed). HEAD is unsupported (405), not evidence the GET route
is absent.

Await approval for the same three ONE installer/test/checklist files plus
this record and the curation log: add an explicit optional
`-RegistryTarballPrefix` parameter, passed only as npm's per-install
`--replace-registry-host` option. Require an HTTPS prefix without credentials,
query or fragment. The default remains unchanged; never switch the registry,
enable `allow-remote`, downgrade npm, or fetch the backend directly.
Document the exact Microsoft prefix verified from the metadata.

Add regression coverage for the exact scoped argument, invalid prefixes,
and continued policy failure. Verify actual proxy routing in a disposable
runtime using only `emoji-regex@10.6.0`, with lifecycle scripts disabled,
the same registry and `allow-remote=none`. No live optional dependency
installation, global npm setting change or source publication is included.

The user explicitly approved this scoped repair and disposable proxy test on
2026-10-16. The real disposable install of `emoji-regex@10.6.0` succeeded
using npm 12.0.2 with the configured Microsoft proxy and the exact feed prefix,
while `allow-remote=none` remained unchanged and lifecycle scripts were
disabled. Installed metadata matched the exact package and version.

The installer now accepts the prefix only by explicit parameter, requires
npm 12 or later and an HTTPS URL without credentials/query/fragment ending
in `/`, previews the routing, and applies it only to npm install commands.
No pin-query arguments or persistent configuration are rewritten. Continued
fetch failures remain fatal. The 34 isolated installer tests passed across
PowerShell 7 and Windows PowerShell 5.1, including routing scope, invalid
prefixes, older npm rejection and retained policy failures.

The real preview displayed the expected mapping to
`https://packagefeedproxy.microsoft.io/npm/`; subsequent queries confirmed
the registry and `allow-remote=none` were unchanged. No live dependency
installation was run. The disposable proxy test proves this package route,
not that every transitive download or browser installer will succeed.

After the routing repair, ONE's full suite passed 141 tests with three
absent-MCP skips out of 144. Steward `qa:one` remained clean and final
`qa` passed 120/120. These results validate the source and isolated fixtures;
the actual five-package install remains for the user's explicit apply.

## Proposed Browser-Readiness Correction

The user's apply installed all five package versions, but npm 12 blocked
Puppeteer's lifecycle scripts. Two no-download render checks reproduced the
result: Mermaid cannot find chrome-headless-shell `154.0.8037.57`, and
svgexport cannot find browser revision `756035`. The old svgexport pin
depends on deprecated Puppeteer `3.3.0`; do not silently upgrade or fetch
its browser as part of a validation repair.

The current success message verifies metadata and MCP versions, not the two
renderers. Also, Windows PowerShell wraps native stderr as error records,
which the wrapper returns to Write-Output without converting to text.

Propose the same exact installer/test/checklist and Steward evidence files:
convert captured native output to text while preserving nonzero-exit errors;
render a tiny Mermaid diagram and SVG-to-PNG in disposable files and require
valid output before success. Fail explicitly with browser-setup guidance,
without enabling install scripts, changing pins, changing npmrc, or downloading
browsers. Add isolated regression tests for stderr warnings and both render
failures. Package installation can succeed while renderer verification fails;
report those separately.

Browser repair is a separate decision: per-command Puppeteer script consent
could download browsers outside the delayed npm feed, while using an approved
existing browser would require explicit compatibility work across consumers.
Neither is authorized by this validation proposal.

The user approved "accurate render checks; keep browser downloads blocked" on
2026-10-16. The repair includes `-VerifyOnly` to check existing installations
and temporary render outputs without repeating installation commands.

The corrected installer converts captured native output records to plain
text, preserving warnings while still throwing on nonzero exit codes.
Readiness now requires real Mermaid SVG and svgexport PNG output from
disposable input files, with output-format checks and cleanup. It never
changes lifecycle policy or acquires browsers during verification.

The isolated tests include native stderr, both missing-browser failures,
zero-exit/no-output and invalid-output cases for both renderers, and a
verify-only repeat that does not issue view/install commands. All 50 installer
tests passed as part of the full suite on PowerShell 7 and Windows PowerShell
5.1. Real `-VerifyOnly` selected the five installed versions, verified Flint
and Playwright, and correctly failed on the missing Mermaid browser instead
of returning success. The separate real svgexport probe also failed on its
missing Chromium revision.

Final ONE suite: 160 tests, 159 passed, zero failed, one intentional
Replicate skip. Steward `qa:one` passed and `qa` passed 120/120. Native
configuration checks still show the Microsoft registry, `allow-remote=none`,
and no `allow-scripts` opt-in; Replicate remains absent. No install, rebuild,
browser download, registry change, npm policy change, commit or publication
was performed during this correction. Browser readiness remains blocked
pending a separate approved browser-delivery decision.

Removing the render-verification invocation in a disposable source copy made
all four missing-browser regression cases fail across the two shells,
demonstrating that the new readiness checks detect the previous false-success
behavior. The live installer and installed package state were not mutated.

## Proposed Replicate Opt-In

The user now requests allowing Replicate installation. Propose
`-IncludeReplicate` for the same exact ONE installer, test and checklist
files plus this record and the curation log. Preserve the five-package
default; opt-in selects `MCP_SERVERS.replicate` from the shared registry
(currently `replicate-mcp@0.9.0`), uses the private runtime and checks its
exact version and launcher alongside the other selected MCP packages.

Preview and `-VerifyOnly` must honor the same opt-in selection. Report
selected package/launcher counts instead of hardcoded five/two. Require
no token for install or version checks and never read, print or persist
credentials. Actual image generation still needs a paid account and
`REPLICATE_API_TOKEN`; it is not verified or invoked by this installer.

Changing the default would override the earlier exclusion for other users;
an explicit switch is the compatible alternative. Browser downloads remain
blocked and the existing renderer-readiness gate remains intact.
Tests must cover excluded-by-default, opt-in preview/apply/verification,
missing Replicate proxy pin, and wrong installed/launcher versions across
both shells. No live installation, paid API calls, commit or publication
is included.

The user explicitly approved the opt-in implementation and isolated tests
on 2026-10-16. This approval does not authorize making Replicate part of the
default selection or installing it in the live runtime during implementation.

The opt-in now selects the shared Replicate pin for preview, private-runtime
install, metadata verification and launcher version verification. The
installer reports selected package/MCP counts dynamically and explains that
version checks neither require credentials nor verify paid API access.
Default exclusion, proxy routing and renderer-readiness behavior remain.

All 60 installer tests passed across PowerShell 7 and 5.1. Added cases cover
Replicate preview, private install plus verify-only repeat, unavailable
proxy pin, wrong installed metadata, and wrong launcher output. Removing the
opt-in selection in a disposable copy made all four selected preview/install
regression cases fail across both shells.

The real no-write preview lists `replicate-mcp@0.9.0`, and a configured-proxy
lookup confirmed that exact version. Full ONE suite: 170 tests, 169 passed,
zero failed, one absent-Replicate skip. Steward `qa:one` passed all four
checks; `qa` passed 120/120. No real Replicate installation, credentials
access, paid call, browser download, commit, push or release was performed.

## Proposed README Documentation

The user requests repository README documentation for the scripts. Await
explicit approval to extend the exact ONE scope with `README.md`; the
implementation scripts and their current behavior remain unchanged.
Record the documentation result here and in the curation log.

Audience: ONE adopters and repository users comfortable with PowerShell.
Preserve the existing README voice and generated skill table. Add a focused
section before Tests linking the root scripts and release checklist:

- "Scripts for reinstalling and optional setup": run from this source
  checkout; distinguish the unshipped optional installer and expanded
  registration checks from published `v0.4.0`.
- "Reinstall and verify ONE": show the command, close locking hosts first,
  describe public marketplace registration, Mall-delivered installation and
  bootstrap apply, and state this is not a no-write preview or optional
  plugin installation.
- "Install or check optional dependencies": show default preview, explicit
  apply, verify-only and Replicate opt-in; describe private/global scope,
  shared pins, configured registry and token/API boundaries.
- Explain optional Microsoft tarball-prefix routing with preview before
  apply, unchanged policy, and the missing-browser failure. Do not suggest
  enabling lifecycle scripts or claim browser readiness is fixed.

Alternative: linking only the checklist is shorter but does not give readers
the requested runnable README entry points. Copying a full parameter
reference would duplicate the scripts; keep advanced overrides in their
source/help instead.

Risk: documentation could imply the new tooling is already published or
safe to preview when it mutates user state. Source-only labeling and explicit
apply/reinstall distinctions address that. Rollback is this README section.
Validate links, generated-table parity and changed-file diagnostics plus
Steward's required documentation/governance checks; no live script apply.

The user approved the README section and wording on 2026-10-16, extending
the exact ONE file scope with `README.md` and authorizing the documentation
and evidence only. The new section links both scripts and the checklist,
documents source-only status, distinguishes preview from mutation, and
includes Replicate, verify-only and proxy examples without changing behavior.

README validation: the added section was read back; `qa:one` checked 272
links with zero findings, current generated-table parity and clean
semantic/runtime checks. Steward `qa` passed 120/120. README diagnostics
and whitespace checks were clean. No script apply or publication occurred.

## Delivery

The implementation-stage local/unreleased statements above are historical.
The approved installer, tests, smoke-test correction and usage documentation
shipped in ONE `v0.5.0` from `7ec93f4`, with matching Mall delivery
`3a6aea62`. [ADR-032](ADR-032-publish-one-operator-tooling.md) records
fresh-clone 170/170 with no skips, live parity and exact publication scope.
Browser acquisition remains unresolved and explicitly documented; publication
did not enable scripts, download browsers or reinstall the user's package.
