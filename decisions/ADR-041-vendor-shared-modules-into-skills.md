# ADR-041: Vendor shared runtime modules into the skills that use them

**Status:** Proposed
**Date:** 2026-12-06
**Decision-maker:** Repository owner (Fabio Correa)

## Context

The self-containment audit that followed ADR-040 found that the document
converters (`docx-to-md`, `html-to-md`, `md-to-html`, `md-to-eml`,
`md-to-txt`, `md-to-word`) and `setup-dependencies` load their runtime
modules from the plugin root `scripts/shared/` tree, and that a few skills
invoked root-level or sibling tools (`compile-brain`'s scaffold command,
`meditation`'s use of the `compile-brain` link checker, the
`assess-brain` documentation pointing at the root analyzer instead of its
bundled copy). A copied skill folder therefore did not run on its own,
even though its documentation references were already self-contained.

`bootstrap-core` was reviewed separately on the same day and is kept as
is: copying the always-on instructions into the user profile is its
function, so resolving the plugin root is its job, not a dependency leak.

## Decision

1. Each consuming skill bundles byte-identical copies of the shared
   runtime modules it needs under its own `scripts/shared/`, plus the
   single-purpose tools it invokes (`process-launch` for
   `setup-dependencies`, `scaffold-platform` for `compile-brain`, the link
   checker for `meditation`). Imports point inside the skill folder.
2. The canonical sources stay where they are. Copies are generated, never
   hand-edited: `scripts/sync-skill-vendored.mjs --write` refreshes them,
   and a test verifies every copy matches its source byte for byte.
3. A self-containment test guards the boundary: no skill script may load
   code from the plugin root shared tree, and extracted skill folders
   must resolve their shared modules internally.
4. `bootstrap-core` is the declared exception. It resolves the plugin
   root because activating that plugin is its purpose.

## Would revise if

- A host or the Agent Plugins format gains per-skill dependency
  declarations, making vendoring unnecessary.
- The duplication cost (ten shared modules across seven skills) grows
  past the value of standalone folders, shown by sync failures or stale
  copies reaching a release.
