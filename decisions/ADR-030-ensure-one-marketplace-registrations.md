# ADR-030 Proposal: Ensure ONE's Public Marketplace Registrations

**Status:** Accepted and implemented
**Date:** 2026-10-16
**Severity:** Behaviour

## Problem and Decision

The user wants ONE's reinstall script to register every marketplace needed by
its supported setup routes, not just the Mall. Broaden the registration
preflight to these verified name/source pairs:

| Name | GitHub source | Consumer |
| --- | --- | --- |
| `alex-mall` | `fabioc-aloha/Alex_Skill_Mall` | ONE and Mall companions |
| `awesome-copilot` | `github/awesome-copilot` | Visual companions |
| `copilot-plugins` | `github/copilot-plugins` | Fabric and M365 setup |
| `azure-skills` | `microsoft/azure-skills` | Azure setup |
| `fabric-collection` | `microsoft/skills-for-fabric` | Power BI setup |

The Azure marketplace manifest was verified at
`.claude-plugin/marketplace.json`; the other public sources were verified at
`.github/plugin/marketplace.json`. Current native CLI inventory contains the
first three, but not Azure or Fabric Collection. Private/local Agency sources
are not portable product dependencies and must remain untouched.

## Exact Scope Awaiting Approval

In `Alex_ACT_ONE`:

- `reinstall-and-check.ps1`: ensure the five public marketplaces before
  uninstall/install; preserve configurable primary marketplace parameters.
- `tests/reinstall-release.test.mjs`: exercise missing, existing, default,
  duplicate, mismatched, and failed registration cases with mocked CLI state.
- `RELEASE-CHECKLIST.md`: describe the broadened registration preflight and
  distinguish registration from optional plugin installation.

In Steward: this proposal and `operations/ledgers/curation-log.md`.
No version bump, tag, push, publication, live reinstall, host bootstrap apply,
private-source registration, or optional plugin installation is authorized
by this proposal. Tests use disposable state only.

## Alternatives and Prior Evidence

Keeping Mall-only registration is sufficient for ONE itself, but does not
meet the user's explicit request to prepare all supported setup routes.
Registering all Mall catalog stores adds unrelated sources and would confuse
discovery inventory with runtime requirements. Automatic optional-plugin
installation is a separate consent boundary and is rejected.

The current script already adds the primary marketplace if absent and checks
its source. Reuse that implementation rather than add a second installer.
The existing integration test covers an absent Mall and full bootstrap
verification; extend the same mocked boundary.

## Risks and Rollback

Registration performs user-scope network/configuration changes when the
script is run, even though companion plugins remain optional. Make this
explicit in the checklist and report registration errors rather than
continuing. Repeated runs must not re-add existing registrations. Preserve
unrelated sources and reject ambiguous names or conflicting sources before
uninstalling anything.

Rollback is the scoped source/test/documentation change. Reverting the script
does not unregister marketplaces already added by a user; removal requires
separate consent. If real CLI source formatting changes, fail visibly rather
than assume the source is correct.

## Acceptance and Revision

The user explicitly selected "Approve implementation for all five public
marketplaces" on 2026-10-16, covering the exact files and exclusions above.

Run the targeted Node release-script tests, ONE's full suite, Steward
`qa:one` and `qa`, diagnostics on every changed file, and whitespace checks.
Prove missing registrations are added once; existing/default entries are
preserved; mismatched/duplicate names and failed or unverifiable adds stop
before uninstall. Confirm optional plugins are not installed.

Revisit if a named source changes its marketplace identity or a supported
setup route starts depending on an additional marketplace. No claim that
these public registrations cover every possible plugin ecosystem is intended.

## Implementation Evidence

The approved script now preflights all existing required names for duplicates
and source conflicts before adding missing registrations. It deduplicates
the configurable primary marketplace against the public list, rejects
conflicting required sources, verifies additions against the native inventory,
and reaches uninstall only after every required registration is verified.
Matching default and unrelated entries are unchanged.

The expanded release test uses disposable mocked CLI state. Its 12 cases
passed, including a repeated run, missing/all-existing/partially-existing
registrations, mismatches for each of the five sources, duplicate names,
failed add, successful-but-no-op add, and wrong-source add. Optional plugin
install commands are forbidden by assertions. In a disposable copy, removing
the Fabric Collection requirement made six of those tests fail; the live
script was not mutated.

ONE's full `node --test` run reported 98 tests: 94 passed, zero failed, and
four skipped because optional MCP runtimes are not provisioned. This is not
a fresh-clone or MCP release verification. Steward `qa:one` passed all four
checks (269 links, zero findings); Steward `qa` passed 120/120 with no skips.
No live registration, optional-plugin installation, bootstrap apply,
reinstall, commit, push, or release was performed for this change.

## Windows PowerShell Compatibility Repair

The user reported a false source mismatch during a real Windows PowerShell
run. A read-only reproduction under version 5.1 showed that the parsed JSON
array remained nested inside the array subexpression: one pipeline item
contained the entire inventory. Filtering therefore returned all sources.
PowerShell 7, used by the original tests, did not reproduce this behavior.

Within the already approved script and test scope, normalize parsed
marketplace and plugin arrays before filtering. Preserve the expected-source
checks rather than weaken them. Add Windows PowerShell coverage alongside
PowerShell 7 on Windows, including unrelated marketplace and plugin entries.
The fixture must normalize its own JSON arrays too. No real reinstall or
marketplace mutation is needed to verify this repair.

The corrected tests reproduced seven failures under Windows PowerShell
before the production fix, including the reported multi-source comparison.
After grouping each JSON conversion before array normalization, all 24
registration cases passed: 12 on PowerShell 7 and 12 on Windows PowerShell
5.1. Matching/default entries and unrelated plugins survive the round trip.

A read-only Windows PowerShell 5.1 check loaded only the script's lookup
functions and called native marketplace/plugin inventory commands; it selected
the expected Mall source and ONE plugin without registering, uninstalling,
installing, or applying bootstrap.

Final ONE validation reported 110 tests: 106 passed, zero failed, four
optional-runtime skips. Steward `qa:one` passed (269 links, zero findings)
and `qa` passed 120/120. Changed-file diagnostics and whitespace checks
were clean. This repair remains local and uncommitted.

## Delivery

The implementation-stage statements above describe the prepublication
checks. The approved changes subsequently shipped in ONE `v0.5.0` from
`7ec93f4` with matching Mall delivery `3a6aea62`; see
[ADR-032](ADR-032-publish-one-operator-tooling.md) for exact release evidence.
This publication did not reinstall the user's existing `0.4.0` package.
