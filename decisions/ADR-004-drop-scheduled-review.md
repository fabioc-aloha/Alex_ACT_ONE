# ADR-004: Drop scheduled review

**Status**: Accepted
**Date**: 2026-09-07
**Decision-maker**: Fabio Correa

## Context

The brain carried a scheduled-review apparatus: a quarterly retraining ADR pass,
calendar deadlines on individual artifacts, and periodic re-audit cadences in the
four review skills. An audit on 2026-09-07 found none of it running.

**The quarterly pass never ran.** Its template did not carry from the
predecessor, no such ADR exists here, and the predecessor never produced one
either despite having the template. It was a plan that was cited as a process.

**Nine artifact deadlines had expired**, between 8 and 15 days before the audit,
with no action taken. The instruction that required those deadlines named its own
enforcement: "The next quarterly retraining pass picks up un-acted-on deadlines."
That pass does not exist, so nothing picked them up.

**That instruction's own deadline had also expired**, on 2026-08-23. Its
self-application read: "If by then this instruction hasn't fired on at least 2
new artifacts AND those deadlines haven't influenced any concrete sunset
decision, sunset this instruction." It had not. Nobody noticed, because noticing
was the quarterly pass's job.

**`append-and-review` had no working trigger.** Its required trigger was the
quarterly pass. Its on-demand trigger was `/brain-review`, which the skill itself
hedged as "if/when that prompt exists". It never existed.

The apparatus was supposed to catch stale and unfired artifacts. It did not catch
the retired promotion pipeline, the 25 broken links in the framework canon, or
its own expiry. Every defect closed on 2026-09-07 was found by an event, which
was someone asking a direct question, and not by a schedule.

## Decision

**Drop scheduled review. Keep falsifiability.**

These are different things, and conflating them is what produced an apparatus
that looked rigorous and audited nothing.

| Dropped | Kept |
| --- | --- |
| Calendar deadlines: "revisit by 2026-08-26" | Observable conditions: "wrong if an accepted candidate is reported broken" |
| The quarterly retraining ADR pass | Falsifiers on ADRs and framework claims |
| Periodic re-audit cadences in the review skills | Those skills, fired when there is something to review |
| `falsifiability-deadlines.instructions.md` | ACT Tenet II, which requires claims to be falsifiable |
| `append-and-review` | The judgment it encoded, available on demand |

A date is not a falsifier. "Revisit by 2026-08-26" states when to look, not what
would prove the artifact wrong. Nine such dates passed unobserved. The observable
conditions underneath them, which is where the real content was, are unaffected
and stay.

### The retirement gate

Governance rule 5 requires a replacement to carry the capability before a
retirement is recorded. The capability is noticing that an artifact has stopped
earning its place. Three things carry it, and all three already exist:

| Carrier | What it catches |
| --- | --- |
| Event-based falsifiers, already in every artifact | The artifact failing in the way its author predicted |
| `npm run qa`, including the ADR-003 mutation suite | Contracts that stop working, structural drift, stale counts |
| Audit on demand, as on 2026-09-07 | Everything the other two miss |

The third is the honest one. It is not automated and does not pretend to be. It
found 24 transfer defects, a dead pipeline, and this apparatus in a single
session, which is more than the schedule found in its entire existence.

## Consequences

- **Nothing expires on a date.** An artifact is removed when a stated condition
  fires or when an audit finds it not earning its place
- Artifacts keep their `## Falsifiability` and `## Would Revise If` sections. The
  calendar scaffolding is stripped; the observable conditions remain
- ADRs keep "Would revise if" clauses. Those are conditions, not schedules
- A `scheduled-review` contract fails if calendar-driven review returns, so the
  apparatus cannot rebuild by wording drift
- **Accepted risk**: with no clock, an artifact can sit unexamined indefinitely.
  That was already the real state, since the clock existed and did not run. This
  ADR makes the actual state honest rather than changing it for the worse

## Completion, 2026-09-07

The first pass stripped the calendar scaffolding from prose and retired the two
artifacts whose whole subject was scheduled review. It missed the machinery.

`brain-qa.cjs` still sorted every artifact by `lastReviewed` age and printed a
"semantic review queue", and still failed a commit at 365 days and warned at 180.
An age-based FAIL is scheduled review in its purest form: it fails a commit on a
calendar rather than on a defect. Removed, along with the `--stale-days`,
`--stale-warn`, `--stale-fail`, `--queue-only`, and `--top` flags that configured
it.

`lastReviewed` stays, and is still validated for presence and ISO shape. A record
of when something was last examined is a fact. What it is no longer is a
deadline.

`currency-audit` had four triggers and three were dead: brain-qa's expired-stamp
output, a 90-day cadence, and shipping brain files to heirs, which this
repository does not do. Its "Stale File Decision Table" keyed every row on stamp
expiry. Rewritten around the one live trigger, which is an external change that
puts a file's accuracy in doubt.

The gap was found by asking whether the audit skills still earned their keep, not
by any check. Nothing verifies that a decision was carried all the way into the
tooling it governs.

## Would revise if

An artifact is found to have been dead for a long stretch and an audit that would
have caught it did not happen, showing that on-demand review is too sparse to
substitute for a cadence. The remedy then is a real trigger tied to a real event,
such as a release, and not a calendar date that nothing enforces.

Also revise if dropping deadlines makes authors stop stating falsifiers at all.
The deadline requirement was heavy-handed, but it did make authors say what would
prove them wrong. If that habit decays, the requirement returns in a form tied to
observable conditions.
