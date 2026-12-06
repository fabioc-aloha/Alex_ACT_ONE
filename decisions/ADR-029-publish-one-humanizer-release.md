# ADR-029 Proposal: Publish ONE v0.4.0 and Coordinated Mall Delivery

**Status:** Accepted and implemented
**Date:** 2026-10-16
**Decision-maker:** Fabio Correa
**Severity:** Behaviour

## Decision and Scope

Publish the approved humanizer and documentation work from ADR-025 through
ADR-028 as ONE `v0.4.0`. A minor release fits the added optional audit behavior;
a patch would conceal an added public capability. Do not reinstall or mutate
the active host during this publication.

ONE files: `skills/humanizer/SKILL.md`, `README.md`,
`RELEASE-CHECKLIST.md`, `plugin.json`, and `manifest.json`.
Keep the reviewed skill edits; align source metadata and README with `0.4.0`,
remove the source-only audit notice for this release, and retain historical
host evidence without implying it tests this version.

Mall repository: `fabioc-aloha/Alex_Skill_Mall`, local
`C:\Development\Alex_Skill_Mall`. Exact candidate files:

- `plugins/reasoning-metacognition/alex-act-one/plugin.json`
- `plugins/reasoning-metacognition/alex-act-one/.mall-metadata.json`
- `.github/plugin/marketplace.json`
- `catalog/stores/plugin-mall.json`
- `catalog/stores/plugin-mall.md`
- `catalog/index.json`
- `catalog/INDEX.md`
- `catalog/categories/reasoning-metacognition.md`
- `README.md`
- `scoring/trust-audit.json`
- `scoring/TRUST-AUDIT.md`
- `sources/SOURCES.md`

Operate Mall-owned publication tools from its repository after exact-file
approval. Preserve source-delivery mode and upstream repository; pin the
new version and both delivery/upstream refs. Review generated output and
stop for approval if any additional changed file is required. Do not refresh
unrelated stores or alter trust weights.

Steward: commit the approved ADR-025 through ADR-028 and curation log, this
release decision, and release history in `CHANGELOG.md`. Repair the now-stale
release claim in `mall/README.md` using verified publication evidence.

## Alternatives, Risk, and Reversal

ONE-only publication fails the user's reinstall goal because the script
installs the Mall's pinned origin tag. Copying local files into installed
caches would bypass the delivery check and is rejected. This release does not
change fleet data, install a plugin, run bootstrap apply, or claim activation.

Public tags and releases are costly to reverse. Never move an existing public
tag. Before publication, failed gates stop the sequence. After publication,
repair with a forward release or an explicitly approved Mall rollback; do not
silently delete published history. Keep a short source-before-Mall transition
and report any partial result rather than calling it delivered.

## Acceptance

1. Current source comparison with Wikipedia and exact-version metadata parity.
2. Commit ONE, validate a fresh clone of the exact commit with `node --test`,
   run a no-write bootstrap preview and all three pinned MCP version commands.
3. Run Steward `qa:one`, `qa`, and coherence using
   `ALEX_ACT_PLUGIN_MALL_ROOT` for the real Mall checkout.
4. Push ONE without force, create an unused annotated `v0.4.0` tag and GitHub
   release, then update and validate Mall delivery with its own tools/tests.
5. Verify live tag/commit and origin/delivery/version parity; commit/push
   Steward evidence and verify hosted QA for that exact SHA.
6. Report installation verification as pending until the user closes hosts
   and consents to a real reinstall. Publishing is not proof of installation.

## Approval

The user explicitly selected "Approve ADR-029 scope and release wording" on
2026-10-16. This authorizes the exact sibling files above, commits, pushes,
the `v0.4.0` tag, and the GitHub release, but not reinstall or host activation.

Approved title: "Humanizer audit mode and updated AI-writing guidance".
Approved notes:

> Adds optional findings-only draft audits, protects house terminology, and
> checks unintended output scaffolding. Refreshes Wikipedia-based editing
> guidance and introduces a manual 30-day source review. Updates usage
> documentation. Findings guide editing; they do not establish authorship.

## Implementation Evidence

ONE candidate commit: `c3cbf4acbb3aa9d56b6b5ab72c818e3b830cdcbc`.
A fresh local clone of that committed source passed 87/87 tests, with zero
skips. An isolated temporary runtime was provisioned after the user approved
the exact packages and configured registry; Flint `0.5.1`, Playwright
`0.0.80`, and Replicate `0.9.0` each reported the pinned version.
The no-argument bootstrap preview reported `apply: false` and 15 expected
instructions, equal to the manifest. No bootstrap apply or reinstall ran.
Steward `qa:one` passed 269 links and its semantics/runtime/README checks.

Release-time Wikipedia revision `1380310647` retained the previously mapped
section tree. The placeholder and output-markup sections were also fetched
and compared with the contextual guards. No new catalog change was needed;
this is not an independent line audit of every example in the guide.

The prepublication coherence sweep found the expected version/ref transition
from `v0.3.6` to `v0.4.0`, plus a false positive for
`fabioc-aloha/Alex_ACT_ONE_Muse` in ADR-027. That citation documents a
read-only research comparison, not a recommendation or assertion of Mall
membership. Do not add Muse to the catalog or suppress the checker to make
this historical citation disappear. Final delivery parity remains a gate.

The release run exposed an earlier misattribution of Steward's 120-test
suite to ONE. ADR-025 through ADR-028 and the ledger now explicitly correct
that claim. Actual ONE evidence is the fresh-clone 87/87 result above.

## Publication and Final Checks

ONE `c3cbf4a` and annotated `v0.4.0` were pushed atomically. The public GitHub
release is neither draft nor prerelease:
<https://github.com/fabioc-aloha/Alex_ACT_ONE/releases/tag/v0.4.0>.

Mall delivery metadata commit `49be8989` records the exact new source tag;
catalog/marketplace commit `b8730b93` was pushed to `main`.
The final change touched eight of the twelve authorized Mall files.
The broad curated maintenance dry run in a disposable clone also refreshed
unrelated refs, so its output was not adopted. Instead the ONE-only catalog
version and per-entry metadata-commit provenance were updated, and Mall's own
marketplace/catalog renderers produced the matching listings. Unrelated scan
timestamps, source refs, trust scores, and registry content were preserved.
The ONE catalog link resolves to the commit containing its new delivery
metadata rather than the preceding `0.3.6` record.

Mall `npm run check` passed 69/69 with no skips and catalog validation PASS
(53 stores, 4,862 plugins). Missing `yaml` was restored from the existing lock
with `npm ci`, without changing dependency manifests.
Generated LF/CRLF stat-only changes were checked against normalized HEAD blob
hashes before refreshing the index; no unrelated content was staged.

Live GitHub raw-content API checks passed for source and manifest version,
marketplace version, `(plugin-mall, alex-act-one)` catalog version, delivery
and upstream refs, and the origin repository. All four versions are `0.4.0`
and all three release refs are `v0.4.0`. ONE and Mall worktrees were clean.
The checker reports no first-party publication mismatch; its remaining
nonzero result is the explicitly classified Muse research-reference false
positive above. No clean mechanical coherence result is claimed.

Steward QA passed 120/120 with no skips during preparation. Final Steward
diagnostics, validation, commit and exact-SHA hosted verification follow this
record; their outcomes are reported separately rather than pre-claimed.

## Hosted QA Portability Correction

Steward publication-record commit `cef3765` passed local QA and the hosted
Windows job. Hosted Ubuntu run `38940468155` failed five existing external
checker tests: their fixture always wrote a Windows `.cmd` launcher and Linux
could not execute it (`EACCES`). The fixture predates this release, but it
blocks the exact-SHA acceptance gate.

The user explicitly approved a narrow fix to
`scripts/test/test-one-external.cjs`, this record, and `CHANGELOG.md`, followed
by commit/push and both hosted jobs. Keep the Windows wrapper; on Unix run the
same generated Node fixture through a shebang and executable mode. Do not
skip tests, alter the external-check runtime, or change access requirements.
The existing five failing tests provide the regression cases.
