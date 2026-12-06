# ADR-040: Adopt the Agent Plugins 1.0 manifest and name-based skill routes

**Status:** Proposed
**Date:** 2026-12-06
**Decision-maker:** Repository owner (Fabio Correa)

## Context

The awesome-copilot external plugin intake (issue #6849, since withdrawn)
failed two gates on the v0.10.0 submission: the plugin manifest was not an
Agent Plugins 1.0.0 manifest (missing `$schema`, `repository` as an object,
legacy top-level fields `category`, `skills`, `commands`, `mcpServers`), and
the vally valid-refs lint rejected every SKILL.md reference that points
outside the referencing skill's own directory (226 references across 68
files, including this repository's own route declarations between skills).

This repository treated relative path links between skills as its route
mechanism: a skill named its collaborators by linking to their files, and
the test suite resolved those links to verify the routes. Hosts, however,
discover and load skills by name and description; the path was never the
identity. The links also break in any layout where a skill directory is
copied on its own.

## Decision

1. Migrate the plugin manifest to Agent Plugins 1.0: `plugin.json` carries
   only the schema-allowed fields with `repository` as a string, and MCP
   server declarations move to a root `mcp.json` using `${PLUGIN_ROOT}`
   paths. Tooling that read the legacy fields (`build-plugin-package.mjs`,
   `update-docs.mjs`, the Scout MCP registrar) reads the new homes, with a
   fallback to the legacy field where a mixed layout is plausible.
2. Convert every cross-skill reference in `skills/` from a relative path
   link to a named mention of the target skill, instruction, prompt, or
   reference. Route contracts in the test suite now assert the named
   mention and the target's presence in the shipped set instead of
   resolving a path.
3. The four references that execute a script (the brain analyzer and the
   Git auth and session-artifact checkers) bundle a copy of the script
   inside the consuming skill, so execution paths stay inside the skill
   directory.
4. The release carrying this migration is v0.11.0. Slash-command prompts
   are the one component with no confirmed 1.0 home; they stay in
   `prompts/` and their registration under the new format is verified by a
   live `copilot plugin install` test before the release is tagged.

## Would revise if

- The live install test shows prompts or MCP registration regress under
  the 1.0 format and a documented relocation (for example a
  `com.github.copilot/` component directory) restores them; the manifest
  shape would change, not the name-based route decision.
- A future intake or host requires resolvable file routes again and
  provides a mechanism for them that does not reintroduce path identity.
