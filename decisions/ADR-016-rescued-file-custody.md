# ADR-016: Custody of Rescued Constellation Files

**Status:** Accepted
**Date:** 2026-09-18
**Decision-maker:** Repository owner
**Severity:** Behaviour
**Implementation:** Complete; private remote preservation verified

## Context

Give the rescued local-only files a checkable historical home without
reactivating retired guidance, copying contact information into continuity, or
deleting the originals.

The selected backlog item named nine files rescued during clone removal.
The current inventory found all nine, totaling 38,032 bytes, in the recorded
local rescue directory. No Git marker exists in that directory or its parent
chain up to the development root. This check does not establish the absence of
all possible machine backups; it establishes no verified versioned/off-machine
copy for these files in the evidence reviewed.

Correction to the earlier backlog description: the Scout portion contains
five substantive documents and one index, not six authored assessments. The
remaining three files are metadata for a private internal plugin.

All nine files were reviewed. The two JSON files contain author email fields;
their archival derivatives must omit those fields. No credential-pattern or
user-profile-path matches were found in the scoped content check. This is a
bounded content review, not a guarantee against every possible sensitive value.
The internal plugin metadata is not suitable for a public archive.

Steward visibility was verified through GitHub as PRIVATE on 2026-09-18.
That is a precondition of the proposed destination, not permission to make the
repository or its contents public.

## Decision

The user approved the sanitized archival copies, local commit, and private
Steward push on 2026-09-18, with originals retained and ONE not pushed.

Store a historical, inactive copy under
`operations/archive/constellation-local-only-2026-09-13/`.

- Copy all seven Markdown files byte-for-byte.
- Remove only `authors[*].email` from `agency.json` and `author.email` from
  `plugin.json`. Preserve all other JSON data and mark both as sanitized
  derivatives rather than byte-identical originals.
- Add an archive README stating provenance, historical status, privacy limits,
  sanitization, and the boundary against executing or adopting old guidance.
- Add `manifest.json` with source-relative names, source and archive SHA256,
  byte lengths, and the precise disposition/redacted field paths. Never record
  removed field values.
- Preserve raw archive bytes in Git with a directory-scoped `.gitattributes`.
  The source contains mixed line endings and this checkout uses
  `core.autocrlf=true`; normalization would invalidate the custody hashes.
- Keep every original in the local rescue directory unchanged.
- Close the custody task only after the approved copies pass verification and
  their committed blobs are confirmed on the private remote. A local-only
  commit does not satisfy the off-machine preservation gate.

The archive is evidence, not a skill library, runnable plugin, current plan,
or substitute for canonical product sources. Old versions and recommendations
remain historical. Do not restamp or modernize archived documents.

## Alternatives

Leave the existing folder alone: avoids new copies but does not establish
versioned custody or a verified remote copy.

Write back to the frozen source repositories: preserves original ownership,
but reopens multiple retired surfaces and requires separate named-repository
authorization without improving current discoverability.

Discard the files: removes uncertainty by destroying information. The
assessments retain provenance and decision rationale, and no deletion is
authorized.

Preserve the JSON originals unredacted in Steward: unnecessary for the
historical purpose. Author email fields do not carry the technical decisions.
Preserve the originals locally; admit only minimized derivatives to the archive.

## Exact File Scope

New files below `operations/archive/constellation-local-only-2026-09-13/`:

- `README.md`
- `manifest.json`
- `.gitattributes`, scoped to archive byte preservation only
- `Alex_ACT_Scout__docs-archive/README.md`
- `Alex_ACT_Scout__docs-archive/DOCUMENT-TOOLS-ASSESSMENT.md`
- `Alex_ACT_Scout__docs-archive/ILLUSTRATOR-PLUGIN-ASSESSMENT.md`
- `Alex_ACT_Scout__docs-archive/VISUAL-SKILLS-FLINT-PLAN.md`
- `Alex_ACT_Scout__docs-archive/VISUAL-SKILLS-REFINEMENT-NOTES.md`
- `Alex_ACT_Scout__docs-archive/VISUAL-STORYTELLING-ASSESSMENT.md`
- `alex-act-msft__packages/playground/README.md`
- `alex-act-msft__packages/playground/agency.json`
- `alex-act-msft__packages/playground/plugin.json`

Steward records:

- This ADR and `decisions/README.md`
- `HANDOFF.md`, `TODO.md`, `CHANGELOG.md`
- `operations/ledgers/curation-log.md`

No ONE, Mall, adopter, installed-plugin, native-memory, or episodic edits.
No deletion or modification of the rescue source. No new runtime capabilities.

## Commit and Remote Boundary

Approval must specify whether it includes a local archive commit and a push of
Steward. Any push to Steward also includes its earlier local checkpoint
`a7ff539e3d78d5e871936426cf5375d63246b0e7`; it does not push ONE.
Confirm the configured remote resolves to the verified private repository and
check remote branch state before an ordinary, non-force push.

No tag, release, Mall publication, or plugin installation is included.
If approval is local-only, keep the remote-preservation gate explicitly open.

### Approved Upstream Prerequisite

A fresh fetch found eight upstream commits and one local checkpoint.
The user explicitly approved merging `origin/main` into local Steward main,
preserving both histories, resolving continuity overlaps, rerunning checks,
and then continuing this archive. No force push or rebase is authorized.

The reviewed upstream tip is
`b6a0b1bb52bf2b15b0474b7cee997ac944d758fe`. Its changes cover:

- `.github/episodic/meditation-2026-09-13-surface-verification.md`, an existing
  historical record being merged, not a newly generated meditation
- `HANDOFF.md`, `README.md`, `operations/duties.md`, `operations/fleet/README.md`,
  and `operations/ledgers/curation-log.md`
- `assets/banner-alex-act-one-steward.svg`
- `scripts/check-brain-links.cjs`, `scripts/check-one-runtime.cjs`,
  `scripts/check-one-semantics.cjs`, `scripts/coherence-check.cjs`,
  `scripts/sync-readme-skills.cjs`, and `scripts/test/test-coherence-check.cjs`

Retain the concise local handoff and move relevant upstream outcomes into the
changelog and task state. Preserve the upstream verification episode unchanged.
The recorded 2026-09-13 Copilot app test can close that historical backlog item;
it does not validate today's new ONE behavior in the app.

The two merge conflicts were resolved by preserving both ledger histories and
the concise local handoff. The historical Copilot app item was closed against
its dated evidence. Validation passed: Steward QA 35 tests, four ONE checks,
and explicit-root coherence with 0 hard / 0 soft violations. Archive preservation
and its remote gate remain separate and pending.

## Verification

1. Re-enumerate the exact nine source files and retain their before/after
   hashes; unexpected changes or additional source files stop the copy.
2. Assert seven Markdown copies have identical hashes.
3. Parse both JSON pairs, remove only the approved email fields from an
   in-memory source copy, and assert deep equality with the archived derivative.
4. Verify the archive contains exactly the nine admitted artifacts plus its
   README, manifest, and scoped attributes; validate every artifact hash and
   byte count, including the staged Git blobs without line-ending conversion.
5. Scan the admitted copies for the removed contact fields/values without
   printing them, and review any new sensitivity indicator before committing.
6. Verify local archive links and current-state links. The former Scout index's
   parent README link now resolves to the historical archive README, which must
   explain that it is not the former installation guide.
7. Run Steward `npm run qa` and `npm run qa:coherence`, whitespace checks, and
   changed-file diagnostics. Historic records do not become active guidance.
8. For authorized remote preservation, confirm the committed tree and matching
   blob hashes through the private remote. Only then remove the custody item
   from active TODO; preserve completion evidence in the changelog/ledger.

## Risk and Rollback

Historical instructions could be mistaken for active policy. The archive
location and wrapper must make the boundary explicit.

Sanitized derivatives deliberately do not preserve contact fields. Both source
hashes and redaction paths remain recorded, and originals remain untouched.

If validation fails, leave the original rescue directory intact and keep the
task open. Revert only approved archival-copy changes if the user later requests
rollback; do not delete the source or rewrite shared history.

## Would Revise If

Revise if the archive becomes publicly exposed, a historical instruction is
treated as current authority, an admitted file loses undocumented content, a
source file changes during preservation, or a completed custody claim cannot
be verified against the committed remote blobs.

## Local Preservation Evidence

The upstream merge is recorded in `8ec843c1122d1e737098a357c7d9670e13195d8a`.
The approved archival copies are now present in the
[historical archive](https://github.com/fabioc-aloha/Alex_ACT_ONE_Steward/blob/main/operations/archive/constellation-local-only-2026-09-13/README.md).

Verification established:

- All nine original SHA256 hashes are unchanged.
- Seven Markdown copies are byte-identical.
- Both JSON derivatives equal their source data with only the two approved
  author-email fields removed; the removed values were not persisted.
- The inventory contains nine artifacts and three archive metadata files.
- All 20 local Markdown links in the archive resolve.
- Scoped Git attributes report `text: unset`; staged blob verification is
  required before commit to confirm no line-ending conversion occurred.
- Steward QA passed 35 tests; coherence returned 0 hard and 0 soft violations;
  all archive-file diagnostics were clean.

At the local-copy checkpoint, remote preservation was not yet claimed.
The receipt below closes that gate.

## Private Remote Preservation Receipt

Archive commit: `14a9570567a9fbdb36d28b766eaa557aa1b232b3`.
Its verified Git tree is `db3986b6e6ca4736717870d9f75ec8dc61274947`.

On 2026-09-18:

- Reconfirmed the approved origin and PRIVATE repository visibility.
- Fetched before pushing, confirmed no unseen upstream commits, and used an
  ordinary branch push with automatic tag following disabled.
- Confirmed remote `main` named the archive commit.
- Read that committed tree through the authenticated GitHub API; the response
  was not truncated.
- Matched all 12 archive blob IDs and byte lengths against the local archive.
  The manifest's nine payload SHA256/byte-count checks and source minimization
  comparisons also passed.
- Reconfirmed that all nine source hashes were unchanged.

The custody TODO is closed. Existing originals remain in place. The remote
holds seven verbatim Markdown files and two minimized JSON derivatives, not
unredacted contact metadata. No ONE push, tag, release, or installation occurred.
