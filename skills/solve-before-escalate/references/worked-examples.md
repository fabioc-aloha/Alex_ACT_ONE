# Worked Examples

## A failing test

Bad escalation:

```text
The test suite fails. There are 3 errors in auth.test and the build is broken.
You may want to look at the token handling.
```

Good escalation (budget spent, still blocked on a real decision):

```text
Problem:  auth.test fails on token refresh, TypeError at session.ts:84.
Tried:    (1) Read the trace and reproduced it locally, fails every run.
          (2) Guarded the null refresh token, test then fails later at the
              expiry assertion, so the null is a symptom.
          (3) Checked git history: commit 9f31c changed refresh to return
              null on network error instead of throwing.
Status:   Partly solved, root cause found, fix needs a contract call:
          should a failed refresh throw (old behavior) or return null?
Ask:      That one decision. Everything else is ready to land either way.
```

## A blocked tool

Bad: "The API returned 403, so I can't finish."

Good: spend attempts 2 and 3 on the supported alternative route (a different endpoint, the local or cached source, the documented fallback), and only then escalate in the format above, naming the exact permission or credential that is missing as the Ask.

## Correcting the user

User: "Just re-run the deploy, it failed because the tests were flaky."

Checked evidence: the deploy log shows the build step failed on a TypeScript error, and the tests never ran.

Response: "That one is not flaky tests. The deploy log shows the build failing on a TypeScript error at `report.ts:112`, and the test step never ran. Fix that line first, then re-run. Want me to patch it?"

Plain, early, evidenced, and it ends with the corrected path, not an argument.
