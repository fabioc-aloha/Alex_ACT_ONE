# Install and host reference

For the step-by-step first install, follow
[your first session](getting-started.md); it is self-contained and in
order. This page is the reference behind it: installation sources, host
support, what each step does, optional tools, and reinstall scripts.

Release version: `0.12.1`. The PowerShell setup helper covers the Windows
release path; the POSIX helper (`install-and-check.sh`) mirrors it on Linux
(verified) and macOS (same script, not yet verified on a Mac).

## Installation sources

| Source | What to use it for |
| --- | --- |
| Mall | The recommended way to install the reviewed release. |
| Repository | Unreleased source. Direct installation is deprecated and is not the normal setup path. |
| Optional runtime | Extra tools for specific skills. Installing ONE does not provision these tools or activate instructions. |

Existing installations do not update automatically. After updating, check
the version and source your app actually loaded before approving profile
changes. A checkout with the same version is not a substitute for the
installed package.

## Where Alex ACT ONE Works

| App | Skills | Activation | Companion tools |
| --- | --- | --- | --- |
| Copilot CLI | Installed plugin | `/alex-act-one bootstrap-core` | MCP registration comes from the plugin. |
| VS Code with GitHub Copilot Chat | Installed plugin | `/alex-act-one bootstrap-core` | MCP registration comes from the plugin. |
| Microsoft Scout | Reuses the Copilot CLI installation | Ask for `bootstrap-core` by name | Register MCP servers separately only if needed. |
| GitHub Copilot app | Installed plugin | Ask for `bootstrap-core` by name | Check what the app exposes before relying on a tool. |

Tool availability and live chart display depend on the host. See the
[verification notes](verification/README.md) for the scope of tested
behavior.

## Install

### 1. Install the plugin

#### Mall option

Install **Alex ACT ONE** from Alex Mall; the terminal commands are in
[step 1 of the first-session guide](getting-started.md#1-install) and in
the [README's manual installation appendix](../README.md#appendix-manual-installation).

### 2. Turn on the always-on instructions, once in each app

Preview activation with the command or skill name for your app in the
table above, review the target profile and proposed changes, and approve
only what you want. Activation is per app and affects every workspace
using that profile. If the preview reports a conflict, activation stops
before writing; the summary and the full procedure are in
[step 2 of the first-session guide](getting-started.md#2-activate) and the
[bootstrap-core skill](../skills/bootstrap-core/SKILL.md#instruction-conflicts).

### What you get after each step

- Installing the plugin makes its skills available in apps that discover
  it.
- Activating instructions adds the always-on behavior to the selected
  app's profile. You can use skills without doing this.
- Setting up a dependency enables the capability that needs it. You can
  wait until that capability is part of your task.

### Using Claude Code instead?

ONE's skills follow the Agent Skills format and are self-contained: copy
the skill folders into your Claude Code profile as described in the
[README appendix](../README.md#use-skills-in-claude-code). Copilot's
activation and command aliases do not transfer. Claude Code execution is
not verified by ONE's Copilot tests.

### On Microsoft Scout, register the MCP servers

Use the same ONE installation as Copilot CLI on Scout, rather than
keeping a second Scout copy, and enable **Load Copilot CLI skills**.
Scout does not expose plugin slash commands, so ask for skills by name.
The short version is in the
[first-session host notes](getting-started.md#host-notes); the full
registration procedure is in the
[Setup Dependencies skill](../skills/setup-dependencies/SKILL.md#registering-the-servers-with-microsoft-scout).
Confirm the preview's plugin root matches the one Scout loaded, review
and approve any changes, then fully quit and restart Scout. A listed
tool does not prove the host can display a live chart or save a file.

### Optional: extra tools for a few skills

Skip full dependency setup unless you need it. Core skills do not require
these tools. If a dependency blocks the requested output, the skill checks
for a supported fallback; if none fits, it loads
[Setup Dependencies](../skills/setup-dependencies/SKILL.md#when-another-skill-is-blocked)
for a read-only check and asks before installing or registering anything.

| If you want to... | You may need |
| --- | --- |
| Convert Word, HTML, Markdown, or email documents | Pandoc |
| Render Mermaid diagrams or export SVG as PNG | Mermaid CLI or svgexport, depending on the output |
| Annotate a screenshot | Pillow in the selected Python environment |
| Render a Flint chart | The Flint MCP runtime matching your installed ONE package |
| Check rendered output in a browser | Your host's browser tools, or the Playwright MCP fallback if needed |

You can also ask for `setup-dependencies` by name, or run
`/alex-act-one setup-dependencies` in Copilot CLI or VS Code. Use the same
package for setup and launch so the pins match.

### Scripts for reinstalling and optional setup

The [README appendix](../README.md#appendix-manual-installation) holds the
script reference: the full installer (installation, activation, and
dependency setup in one deliberate pass), reinstall and verification, and
dependency-only preview modes. None of it is needed for ordinary skill
use.

#### On Linux and macOS

Run `./install-and-check.sh` from a checkout, or from an installed package
for `--dependencies-only`. It mirrors the PowerShell helper's modes and
consent boundary: report first, `--apply` only after approval,
`--verify-only` for strict checks, and only the Alex Mall catalog is
registered or refreshed. Platform differences are deliberate: it never
uses sudo, never installs Pandoc or Python (it prints the manual step,
using an existing Homebrew on macOS or the distribution package manager
on Linux), installs Pillow only into the Python you select, and selects a
browser that is actually installed (cached Playwright Chromium, then
system Chrome/Chromium/Edge) instead of assuming Edge. Linux behavior is
verified by `tests/install-and-check-sh.test.mjs` and by the Ubuntu CI
lanes; macOS runs the same script and remains unverified until it is
exercised on a Mac.
