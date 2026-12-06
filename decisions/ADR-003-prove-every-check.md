# ADR-003: Prove every check as it is written

**Status**: Accepted
**Date**: 2026-09-07
**Decision-maker**: Fabio Correa

## Context

`HANDOFF.md` states the rule three times, most directly: "A check that has never
failed has not been shown to work." Nothing enforced it.

`brain-semantic-qa.cjs` declared 14 contracts. Five had been mutation-tested by
hand during the session that wrote them. Nine were green, and green was
ambiguous: it meant either the repository is clean or the rule is broken. Those
two states are indistinguishable without testing.

ADR-001 recorded that the predecessor's 15 test files and 119 tests did not
carry, and stated the consequence plainly: no automated regression protection,
and dropping the tests silently removed the prompt to notice they were gone.

The failure mode is not hypothetical. During manual testing this session, one
mutation reported nothing. The rule was fine; the injected string did not match
the file's actual heading, so nothing was injected. The output was identical to a
genuine pass. It was caught only because a finding was expected and silence
arrived instead.

## Decision

**Testing happens while authoring, not after.** Catching a defect late costs more
than catching it at the point of writing.

`scripts/test/test-brain-semantic-qa.cjs` carries one mutation per contract:
inject the defect the rule exists to catch, assert it reports, restore, assert
clean. Two guards make the obligation self-enforcing rather than remembered:

| Guard | Behavior |
| --- | --- |
| Coverage | Compares `CONTRACTS` against the mutations registered. A rule with no mutation fails the suite by name |
| Anti-drift | A mutation whose anchor text no longer matches fails instead of passing silently |

A third guard runs the other direction: a mutation naming a rule that no longer
exists fails, because a test for a deleted rule proves nothing.

`npm test` runs the suite. `npm run qa` runs structural QA, semantic QA, and the
suite together.

### Both guards were verified by breaking them

Adding a contract with no mutation turned the suite red and named the rule.
Pointing a mutation at text that no longer exists produced "the anchor text has
drifted, so this test would pass without proving anything." Neither guard was
accepted on the strength of passing.

## The rule found its own defect immediately

`absent-test-harness` existed because this repository shipped no tests, and it
matched any reference to `scripts/test/*.cjs`. Adding a real suite made the rule
fire on the instruction describing that suite. The rule was not wrong when it was
written; its precondition changed.

Contracts may now narrow their own matches by checking reality. `resolve()` looks
for the named harness on disk and the named script in `package.json`, so a true
reference is not a defect and a phantom one still is. A counter-test proves both
directions.

## Consequences

- Adding a contract without proving it turns the suite red. Proving the check is
  part of writing it, in the same change
- The nine previously unproven contracts now have mutations. Each has been shown
  to fail on the defect it exists to catch
- `brain-curation-rules` carries the obligation as a named section, so it is
  instruction rather than folklore
- Mutations edit real files and restore them in `finally`. The suite leaves the
  working tree unchanged, verified with `git status`

## Would revise if

Mutation maintenance becomes friction rather than discipline, evidenced by
contracts being deleted to avoid writing tests for them. Or if a defect ships
that a mutation test should have caught, which would show the mutations are
testing the pattern rather than the behavior.

This ADR does not restore the predecessor's full 119-test suite. It covers the
semantic contracts only. Extending coverage to `brain-qa.cjs`, `coherence-check`,
and the fleet scripts is unaddressed and would need its own record.
