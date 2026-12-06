<!-- banner-strip -->
![ACT — Artificial Critical Thinking](assets/banner-act.svg)
<!-- /banner-strip -->

# Epistemic Integrity Audit — Cheat Sheet

> One-page reference for brain self-audit. The operating procedure is the
> `brain-audit` skill in this repository; this page is the vocabulary behind it.

---

## Quick Start

Run the mechanical layer first, then apply judgment:

```bash
npm run qa    # frontmatter, links, terminology contracts, mutation suite
```

Then read the artifacts under review end to end and apply the checks below. There
is no script that decides these; that is why they are here.

---

## The 5 Checks (ACT-Derived)

| # | Check | Tenet | Pattern | Example Violation |
|:-:|-------|:-----:|---------|-------------------|
| 1 | **Unfalsifiable Claims** | II | always/never/every | "Always use X" (no exceptions) |
| 2 | **Missing Alternatives** | III | "the only way" | Single-path decision table |
| 3 | **Overconfident Language** | V | "best practice" | Authority claim without source |
| 4 | **Missing Revision Conditions** | IX | No "would-revise-if" | Skill with no stated limits |
| 5 | **Self-Exemption** | X | "this rule doesn't apply to..." | Rule excluding itself |

---

## Severity → Action

| Severity | Meaning | Action | Exit Code |
|:--------:|---------|--------|:---------:|
| 🔴 Critical | Self-exemption | Fix immediately | 2 |
| ⚠️ Warning | Unfalsifiable/overconfident | Review & qualify | 1 |
| ℹ️ Info | Minor pattern match | Consider next edit | 1 |

---

## Score Interpretation

| Score | Health | What It Means |
|------:|:------:|---------------|
| 80–100 | ✅ Healthy | Brain applies ACT to itself |
| 60–79 | ⚠️ Attention | Add revision conditions |
| 40–59 | 🟡 Warning | Systematic review needed |
| 0–39 | 🔴 Critical | Self-exemptions or pervasive issues |

**Formula**: `100 - penalties + (revision% × 25) + (tables% × 25)`

---

## Triage Decision Table

| Finding | Fix Now? | Action |
|---------|:--------:|--------|
| Self-exemption (Tenet X) | ✅ | Remove exemption clause |
| "The only way" (Tenet III) | ✅ | Add alternative |
| Unattributed "best practice" | 📋 | Track as debt; add source later |
| "Always X" in rule | 🔍 | Add "unless" or justify absolute |
| No revision conditions | 📋 | Add "would revise if..." next meditation |

---

## Fix Patterns

### ❌ Unfalsifiable → ✅ Qualified

```diff
- Always use dependency injection for testability.
+ Use dependency injection for testability. Would revise if:
+ testing frameworks evolve to make DI unnecessary.
```

### ❌ Absolute → ✅ With Exceptions

```diff
- Never use global state.
+ Avoid global state in application code. Exceptions:
+ logging singletons, config loaded once at startup.
```

### ❌ Unattributed → ✅ Sourced

```diff
- Best practice is to use parameterized queries.
+ Use parameterized queries (OWASP Top 10 A03:2021).
```

---

## When to Run

| Trigger | Why |
|---------|-----|
| After meditation | Meditation creates claims; audit tests them |
| Before release | Ensure brain doesn't ship unfalsifiable content |
| After adding skills | New skills need revision conditions |
| Score drops | Investigate what changed |

---

## Key Metrics

| Metric | Good | Concern |
|--------|:----:|:-------:|
| Files with revision conditions | >40% | <10% |
| Files with decision tables | >50% | <30% |
| Critical findings | 0 | >0 |
| Warning findings | <50 | >200 |

---

## Integration with Other Audits

```text
brain-qa (structural)
    ↓
epistemic-integrity (claims)
    ↓
dream (architecture health)
    ↓
release
```

---

## Limitations

1. **Pattern matching** — flags legitimate "always" in prose (reduced by filtering)
2. **Semantic blindness** — misses subtle self-exemptions
3. **Prescriptive content** — "must" is sometimes appropriate
4. **Surfaces, not verdicts** — human judgment still required

## False Positive Filters

The audit automatically excludes:

- `>` Blockquotes (examples of bad patterns)
- `|` Table rows ("All" in header ≠ absolute claim)
- ❌ Example markers (demonstrations)
- Leading hyphens marking diff removals (what NOT to do)
- "almost never" (qualified absolutes)

---

## Exit Codes

| Code | Meaning |
|:----:|---------|
| 0 | Healthy — no findings |
| 1 | Attention — warnings or info findings |
| 2 | Critical — self-exemptions detected |

---

*Per ACT Tenet X: The discipline applies to itself.*
