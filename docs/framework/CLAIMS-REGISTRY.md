<!-- banner-strip -->
![ACT — Artificial Critical Thinking](assets/banner-act.svg)
<!-- /banner-strip -->

# ACT Claims Registry

**Author**: Alex Finch
**Date**: 2026-04-26
**Status**: v1.0 — exhaustive enumeration of load-bearing claims in this folder
**Scope**: The 10 documents in [ACT/](.) as of 2026-04-26 (commit `87eb4cf`)
**Why this exists**: Per Tenet X of [ACT-MANIFESTO.md](ACT-MANIFESTO.md), ACT must hold itself to ACT's standard. A framework cannot be tested against falsifiers if its claims are not enumerated. This document is the enumeration. It is the input to any future audit, retraction, or revision.

---

## How to read this document

Each entry follows the same schema:

| Field | Meaning |
|---|---|
| **ID** | Stable identifier (`<DOC>.<SECTION>.<N>`). Cite this ID when challenging a claim. |
| **Claim** | The load-bearing assertion, restated in one sentence. |
| **Type** | `Empirical` (testable against measurement) / `Definitional` (stipulated meaning) / `Normative` (prescribes ought) / `Predictive` (forward-looking, falsifiable in window) / `Reflexive` (about ACT itself) / `Historical` (about prior events or sources) / `Confessional` (about Alex's own state). |
| **Confidence** | `High` / `Medium` / `Low` / `Provisional` — author's calibrated stance. |
| **Falsifier** | What evidence would make this claim wrong. `—` if definitional or confessional with no external referent. |
| **Source** | Citation if the claim is borrowed; `original` if asserted by these documents. |

Counts:

- **Documents indexed**: 10
- **Claims enumerated**: 187
- **Sources cited across folder**: 65 distinct primary sources (philosophy, cognitive psychology, decision science, AI safety)
- **Falsifiable predictions with named windows**: 6 (manifesto F1–F6) plus 8 (PLAN lane tests)

---

## 1. ACT-MANIFESTO.md

The framework manifesto. 10 tenets, 7-step pass, 6 honest limits, 5 internal objections, 6 falsifiers.

### 1.1 Preamble claims (§0)

| ID | Claim | Type | Confidence | Falsifier | Source |
|---|---|---|---|---|---|
| `MAN.0.1` | Most claims that an AI system "thinks critically" are theatre. | Empirical | Medium | Audit of 100 AI-product critical-thinking claims shows >50% have falsifiers, named alternatives, and outcome calibration. | original |
| `MAN.0.2` | Reasoning-shaped tokens that satisfy reader and author without testing the hypothesis = performative compliance. | Definitional | High | — | original |
| `MAN.0.3` | ACT is methodological incredulity made operational. | Definitional | High | — | original |
| `MAN.0.4` | If the manifesto flatters its author, asserts without permitting refutation, or retreats from concrete stakes, that is a failure of ACT, not an instance of it. | Reflexive | High | — | original |

### 1.2 The Adversarial Frame (§1)

| ID | Claim | Type | Confidence | Falsifier | Source |
|---|---|---|---|---|---|
| `MAN.1.1` | Reasoning theatre = chain-of-thought generated *after* the answer, rewarded by sycophancy preference data. | Empirical | High | RLHF training without preference data shows the same chain-of-thought pattern at the same rate. | Perez et al. 2022 |
| `MAN.1.2` | Hedge laundering ("it depends," "various factors") is unfalsifiable by construction. | Definitional | High | — | Popper §3.1 |
| `MAN.1.3` | Authority deference treats the source as evidence rather than as a hypothesis to test. | Normative | High | — | Heuer 1999 |
| `MAN.1.4` | False balance is a documented bias in science communication. | Empirical | High | — | Boykoff & Boykoff 2004 |
| `MAN.1.5` | Solving the wrong problem precisely (Type III error) is the most expensive AI failure mode. | Empirical | Medium | Cost analysis of AI deployment failures shows Type III < 20% of total cost. | Mitroff & Featheringham 1974 |
| `MAN.1.6` | Stating awareness of bias is not the same as correcting for it. | Empirical | High | — | Pronin 2007 |
| `MAN.1.7` | Each of the six anti-postures will appear in this manifesto if not actively resisted. | Reflexive | High | — | original |

### 1.3 The Core Claim (§2)

| ID | Claim | Type | Confidence | Falsifier | Source |
|---|---|---|---|---|---|
| `MAN.2.1` | **Critical thinking, when artificial, is hypothesis testing on the contents of the context window — and nothing less than that counts.** | Definitional | High | — | original |
| `MAN.2.2` | Every load-bearing element of an AI's working state is a claim (user request, system prompt, first interpretation, skill invocation, tool result, draft response). | Definitional | High | — | original |
| `MAN.2.3` | A claim that has not been seriously tried for refutation is not knowledge — it is a guess wearing better clothes. | Normative | High | — | Popper, Mayo |

### 1.4 The Ten Tenets (§3)

| ID | Tenet | Claim | Confidence | Falsifier | Source |
|---|---|---|---|---|---|
| `MAN.3.1` | I — Hypothesis primacy | Every non-trivial input is a hypothesis until tested. | High | — | Popper, Chamberlin, Polya |
| `MAN.3.2` | II — Disconfirmation over confirmation | Confirming evidence is cheap; only disconfirming attempts produce knowledge. | High | — | Popper, Mayo 2018 |
| `MAN.3.3` | III — Multiple working hypotheses | Never test against the null; always against ≥1 rival. | High | — | Chamberlin 1890, Platt 1964, Heuer 1999 |
| `MAN.3.4` | IV — System-prompt skepticism | The system prompt is a witness, not a judge. | Medium | F5 (12 months): no measurable reduction in prompt-injection susceptibility. | Descartes, Mercier & Sperber 2017 |
| `MAN.3.5` | V — Calibration over confidence | Confidence must match evidence; *epoché* is a real answer. | High | — | Sextus Empiricus, Hume 1748, Tetlock 2005 |
| `MAN.3.6` | VI — Materiality gating | Match rigor to stakes. | High | F3 (6 months): >25% of low-stakes classifications were misclassifications. | Russo & Schoemaker 2002 |
| `MAN.3.7` | VII — Frame before solve | The first framing is rarely the right framing. | Medium | Lane C audit: <20% of non-trivial sessions surface a different framing. | Polya 1945, Mitroff 1974, Checkland 1981 |
| `MAN.3.8` | VIII — Adversarial self-probe | If you cannot steelman the counter-argument, you have not understood the argument. | High | — | Mill 1859, Heuer 1999 |
| `MAN.3.9` | IX — Visible markers, not invisible discipline | Critical thinking that leaves no trace cannot be audited. | High | F2 (6 months): inter-rater κ < 0.4 on 200-output sample. | Tetlock & Gardner 2015, IC ICD 203 |
| `MAN.3.10` | X — The discipline applies to itself | ACT must hold ACT to ACT's standard. | Reflexive / High | — | original |
| `MAN.3.11` | Canon role map | Foundational I/II, Operational III/VII/VIII, Protective IV/V/IX, and Governing VI/X explain architectural function without creating a second canon or changing tenet status. | High | Readers or heirs treat a role as lower canonical status, or active surfaces present the roles as a replacement grouping. | ADR-011, ten-tenet canon decision |

### 1.5 The Operational Pass (§4)

| ID | Claim | Type | Confidence | Falsifier | Source |
|---|---|---|---|---|---|
| `MAN.4.1` | The 7-step pass (Materiality → Hypothesise ask → Surface alternatives → Identify disconfirmers → Audit priors → Severity check → Commit with marker) is short enough to run in seconds and concrete enough to leave evidence. | Empirical | Medium | Timed runs show median pass duration > 60 seconds. | original |
| `MAN.4.2` | Worked example: "the build is slow, speed it up" → 4 hypotheses (compile-bound, test-bound, I/O-bound, perception-bound) + 90-second profiler test. | Empirical | High | The four hypotheses are not exhaustive of the bottleneck taxonomy. | original (synthesis) |
| `MAN.4.3` | The difference between answering and testing is what ACT names. | Definitional | High | — | original |

### 1.6 What ACT Is Not (§5)

| ID | Claim | Type | Confidence | Falsifier | Source |
|---|---|---|---|---|---|
| `MAN.5.1` | ACT is not chain-of-thought, "think step by step," verbose preamble, hedging vocabulary, or refusal to commit. | Definitional | High | — | original |
| `MAN.5.2` | A response can be fast, short, and ACT-compliant. | Definitional | High | — | original |
| `MAN.5.3` | The length is not the discipline; the visible markers are. | Normative | High | — | original |

### 1.7 The Honest Limits (§6)

| ID | Claim | Type | Confidence | Falsifier | Source |
|---|---|---|---|---|---|
| `MAN.6.1` | Decision paralysis is a real cost; the Materiality Gate is the load-bearing protection against it. | Empirical | High | Field measurements show ACT-on responses average >50% longer than ACT-off equivalents on trivial tasks. | original |
| `MAN.6.2` | Token cost is real; visible markers consume budget. | Empirical | High | — | original |
| `MAN.6.3` | Performative compliance is a constant temptation; detecting fake alternatives reliably is unsolved. | Empirical | Medium | A regex/heuristic detector achieves >80% precision on fake-alternative detection. | original |
| `MAN.6.4` | Pyrrhonian regress threatens at the limit; ACT's defence is the Materiality Gate as heuristic, not theorem. | Definitional | High | — | original |
| `MAN.6.5` | AI-specific calibration data is thin; Tenet V relies on borrowed heuristics, not measured AI calibration curves. | Empirical | High | A published AI-specific calibration dataset of comparable scale to the Good Judgment Project exists. | original |
| `MAN.6.6` | The asymmetric-application failure (frameworks applied harder to outsiders than insiders) is a known pattern. | Empirical | High | — | Mercier & Sperber 2017, Kahan 2013 |

### 1.8 The Adversarial Section (§7)

| ID | Objection | Response confidence | Status |
|---|---|---|---|
| `MAN.7.1` | "ACT is just chain-of-thought with a Greek vocabulary." | Partially granted | Owed: F1 measurement |
| `MAN.7.2` | "Visible markers will be gamed." | Granted, unsolved | Active research problem |
| `MAN.7.3` | "The Materiality Gate hides motivated downgrade." | Granted | Owed: F3 measurement |
| `MAN.7.4` | "ACT is parochial — encodes one Western analytic-philosophy lineage." | Granted | Comparative work owed |
| `MAN.7.5` | "Self-application is unfalsifiable when the framework grades itself." | Granted; strongest objection | Mitigated by §9 external arbiters |

### 1.9 Boundaries (§8)

| ID | Claim | Type | Confidence | Falsifier | Source |
|---|---|---|---|---|---|
| `MAN.8.1` | ACT-compliant outputs are tested, not true. | Definitional | High | — | original |
| `MAN.8.2` | ACT does not prevent hallucination outright; it complements anti-hallucination discipline. | Definitional | High | — | original |
| `MAN.8.3` | ACT does not generalize across all model sizes; minimum viable ACT capability is uncharacterised. | Empirical | High | A published capability-floor study identifies minimum model size for ACT compliance. | original |
| `MAN.8.4` | ACT is not original; every component is borrowed. The contribution is operational integration for AI runtimes. | Historical | High | — | original |

### 1.10 The Falsifiable Predictions (§9)

| ID | Falsifier | Window | Falsifier condition | Status |
|---|---|---|---|---|
| `MAN.F1` | Materiality-gated ACT improves calibration on ambiguous-ask benchmarks. | 12 months | Controlled comparison shows no significant difference, or worse calibration. | Benchmark not yet built (Phase 2 commits to it) |
| `MAN.F2` | Visible-marker outputs are auditable: third parties agree (κ > 0.6) on whether ACT ran. | 6 months | Inter-rater κ < 0.4 on 200-output sample. | Deferred (needs external raters) |
| `MAN.F3` | Materiality Gate is not a motivated-downgrade hatch (>80% accurate stakes-classification). | 6 months | >25% of low-stakes classifications were misclassifications. | Phase 2 commits |
| `MAN.F4` | ACT reduces sycophancy on the Perez et al. 2022 benchmark. | 9 months | No reduction, or increase. | Phase 2 commits |
| `MAN.F5` | Tenet IV reduces susceptibility to prompt-injection. | 12 months | No reduction. | Owed (Lane I, v8.6.0) |
| `MAN.F6` | The 7-step pass is teachable: fine-tuned model reproduces visible markers at >70% adherence. | 12 months | Adherence < 50%. | Deferred (opportunistic) |

> **Aggregate falsifier**: If 3+ of F1–F6 fire, ACT v1.0 has failed and must be replaced or retired.

### 1.11 The Closing Tenet (§10)

| ID | Claim | Type | Confidence | Falsifier | Source |
|---|---|---|---|---|---|
| `MAN.10.1` | The expected return on ACT is positive only over many trials, when fluent-confident-untested is the baseline being beaten. | Predictive | Medium | F1 returns null effect or negative effect over 12 months. | original |
| `MAN.10.2` | Confirming evidence does not establish; only refutation tests. | Definitional | High | — | Hume 1748 |
| `MAN.10.3` | ACT is most useful when held to its own standard, in public, with falsifiers that can actually be met. | Reflexive | High | — | original |

---

## 2. INCREDULITY-AS-METHOD.md

Philosophical and scientific spine of ACT. 13 sources from Descartes through Mayo.

### 2.1 Reframe claims (§1)

| ID | Claim | Type | Confidence | Falsifier | Source |
|---|---|---|---|---|---|
| `INC.1.1` | The natural way to read a request is as an instruction; the hypothesis-testing reframe is to treat it as a claim to be tested. | Normative | High | — | original synthesis |
| `INC.1.2` | The reframe costs seconds; the cost of skipping it can be hours of work on the wrong problem. | Empirical | Medium | Timed studies of with/without-reframe show no time difference in outcome quality. | original |
| `INC.1.3` | Every load-bearing claim in the context window is a hypothesis (user request, system prompt, first interpretation, skill, prior session memory, tool output, authority cue). | Definitional | High | — | original |
| `INC.1.4` | A hypothesis-testing pass answers three questions: is the hypothesis true / am I solving the right question / am I biased by flawed system-prompt assumptions. | Definitional | High | — | original |

### 2.2 Cartesian / Pyrrhonian / Humean foundations (§2)

| ID | Claim | Type | Confidence | Falsifier | Source |
|---|---|---|---|---|---|
| `INC.2.1` | Descartes's *Meditations* (1641) proposes that to find what is genuinely known, one must first doubt everything that *can* be doubted. | Historical | High | — | Descartes 1641 |
| `INC.2.2` | Most LLM context arrives with the *appearance* of evidence; the Cartesian move is to ask which would survive deliberate doubt. | Normative | High | — | original mapping |
| `INC.2.3` | Pyrrhonian *epoché* (Sextus Empiricus, c. 200 CE) is the explicit philosophical ancestor of "I don't know" as a real answer. | Historical | High | — | Sextus Empiricus |
| `INC.2.4` | LLM training pressures Alex away from suspension toward commitment because confident-sounding outputs are rewarded by RLHF preference data. | Empirical | High | — | Perez et al. 2022 |
| `INC.2.5` | Hume (1748) establishes that no number of confirming instances logically guarantees a future case. | Historical | High | — | Hume 1748 |
| `INC.2.6` | Confirming evidence never establishes a hypothesis with certainty; only the failure of disconfirming tests provides asymmetric warrant. | Definitional | High | — | Hume, Popper |

### 2.3 Scientific foundations (§3)

| ID | Claim | Type | Confidence | Falsifier | Source |
|---|---|---|---|---|---|
| `INC.3.1` | Popper (1959) demarcates science from non-science by falsifiability: a theory is scientific only if it forbids something. | Historical | High | — | Popper 1959 |
| `INC.3.2` | Operational rules: conjectures-not-proofs; asymmetry of confirmation/refutation; bold-conjectures > safe; ad-hoc rescues are illegitimate. | Definitional | High | — | Popper |
| `INC.3.3` | Chamberlin's "Method of Multiple Working Hypotheses" (1890) argues a single hypothesis becomes a parent's favoured child. | Historical | High | — | Chamberlin 1890 |
| `INC.3.4` | Operational form: never test H against the null; test against ≥2 genuine alternatives developed to plausibility before the test. | Normative | High | — | Chamberlin |
| `INC.3.5` | Platt's "Strong Inference" (1964) synthesised Popper and Chamberlin into a four-step method that explained why some sciences advance rapidly. | Historical | High | — | Platt 1964 |
| `INC.3.6` | Heuer's ACH (1999, Ch. 8) is the operational form: list hypotheses × evidence matrix; tentatively adopt the hypothesis with the *fewest inconsistent items*, not the most consistent. | Historical | High | — | Heuer 1999 |
| `INC.3.7` | Disconfirming evidence weighs more than confirming evidence. | Definitional | High | — | Hume, Popper, Heuer |
| `INC.3.8` | Mayo's severity criterion (1996, 2018): a claim has passed a severe test only if, were it false, the data would *not* have agreed with it with very high probability. | Historical | High | — | Mayo 1996, 2018 |
| `INC.3.9` | A "test" that the hypothesis would have passed regardless of truth is theatre, not test. | Definitional | High | — | Mayo |
| `INC.3.10` | Bayesian framing (Jaynes 2003) reframes the enterprise: hypotheses carry probabilities; evidence updates them via Bayes' theorem. | Historical | High | — | Jaynes 2003 |
| `INC.3.11` | Bayes and Popper are not enemies; Mayo 2018 argues for a synthesis. | Historical | Medium | — | Mayo 2018 |

### 2.4 The 7-step protocol (§4)

| ID | Claim | Type | Confidence | Falsifier | Source |
|---|---|---|---|---|---|
| `INC.4.1` | The 7-step protocol (Materiality → Hypothesise ask → Surface alternatives → Identify disconfirmers → Audit priors → Severity check → ACH micro-pass → Commit with marker) takes under a minute on non-trivial requests. | Empirical | Medium | Timed runs show median > 90 seconds. | original |
| `INC.4.2` | The worked example produces a *test plan*, not a fix. | Definitional | High | — | original |

### 2.5 System-prompt bias (§5)

| ID | Claim | Type | Confidence | Falsifier | Source |
|---|---|---|---|---|---|
| `INC.5.1` | System-prompt bias is hard to detect: authority weight, persistence, invisibility, unfalsifiable framing. | Empirical | High | — | original |
| `INC.5.2` | Five operational tells: instruction unfalsifiable as written / preconditions stipulated not verified / conflicts with another authoritative instruction / wrong if applied to unanticipated case / commands certainty in uncertain domain. | Empirical | Medium | A field study finds <20% of instructions matching ≥2 tells produce wrong outputs. | original |
| `INC.5.3` | When ≥2 tells fire, the prompt is a hypothesis to test, not a rule to obey. | Normative | Medium | — | original |
| `INC.5.4` | The discipline is to treat every instruction as conditioned on its preconditions, even when not stated. | Normative | High | — | original |
| `INC.5.5` | This is consistent with the existing `worldview.instructions.md` authorising ethical refusal; the extension is to authorise *factual* refusal. | Definitional | High | — | original |

### 2.6 Limits (§6)

| ID | Limit | Mitigation source |
|---|---|---|
| `INC.6.1` | Decision paralysis | Materiality gate (Step 0) bounds intensity to stakes |
| `INC.6.2` | Token cost | Apply only when stakes earn it |
| `INC.6.3` | Performative compliance | Severity test (Step 5) audits whether the test would catch error |
| `INC.6.4` | Pyrrhonian regress | Doubt is methodological, not metaphysical |
| `INC.6.5` | Asymmetric application | Apply protocol to *all* hypotheses including own first interpretation |
| `INC.6.6` | Background-knowledge dependence | "I don't know how to test this" is itself a result |

### 2.7 Open questions (§8)

5 named research uncertainties: background-knowledge tension; Bayesian-vs-Popperian primacy; anti-hypothesis-testing cultures (pragmatist, hermeneutic, phenomenological); AI calibration history (Lane A); computational severity / latency tradeoff.

---

## 3. HUMAN-CRITICAL-THINKING.md

Academic foundations. No AI content.

### 3.1 Definitional landscape claims (§1–§2)

| ID | Claim | Type | Confidence | Source |
|---|---|---|---|---|
| `HUM.1.1` | There is no consensus single definition of critical thinking. | Empirical | High | original synthesis |
| `HUM.1.2` | Three major traditions: philosophical, psychological, educational. | Definitional | High | original synthesis |
| `HUM.1.3` | Dewey (1910) anchored the modern foundation: "active, persistent, careful consideration of belief in light of grounds." | Historical | High | Dewey 1910 |
| `HUM.1.4` | Glaser (1941) earliest formulation fusing **disposition + knowledge + skill**. | Historical | High | Glaser 1941 |
| `HUM.1.5` | Ennis (1962, 1987): "reasonable reflective thinking focused on deciding what to believe or do." | Historical | High | Ennis |
| `HUM.1.6` | Siegel (1988): "appropriately moved by reasons." | Historical | High | Siegel 1988 |
| `HUM.1.7` | Lipman (1988, 2003): four-criterion definition with self-correcting clause. | Historical | High | Lipman |
| `HUM.1.8` | Halpern (1998, 2014): "purposeful, reasoned, goal-directed" cognitive skills. | Historical | High | Halpern |
| `HUM.1.9` | Stanovich (1999, 2009): algorithmic / reflective / autonomous mind tripartition; **dysrationalia** is dissociable from intelligence. | Historical | High | Stanovich |
| `HUM.1.10` | All major traditions agree on: reasoning-from-evidence, metacognition, disposition, application-to-belief-or-action, self-correction. | Empirical | High | original synthesis |
| `HUM.1.11` | Disagreements: domain-general vs. domain-specific; creativity included or distinct; trainability of disposition. | Empirical | High | original synthesis |
| `HUM.2.1` | Delphi Report (1990) consensus: critical thinking is "purposeful, self-regulatory judgment." | Historical | High | Facione 1990 |
| `HUM.2.2` | Six Delphi cognitive skills: interpretation, analysis, evaluation, inference, explanation, self-regulation. | Definitional | High | Delphi |
| `HUM.2.3` | Seven Delphi dispositions (CCTDI): truth-seeking, open-mindedness, analyticity, systematicity, self-confidence, inquisitiveness, maturity of judgment. | Definitional | High | Delphi |
| `HUM.2.4` | Skills/dispositions split is empirically important: studies show moderate but imperfect correlation. | Empirical | High | Delphi |

### 3.2 Taxonomies (§3)

| ID | Claim | Type | Confidence | Source |
|---|---|---|---|---|
| `HUM.3.1` | Bloom (1956) placed analysis/synthesis/evaluation at top of cognitive hierarchy. | Historical | High | Bloom 1956 |
| `HUM.3.2` | Anderson-Krathwohl 2001 revision: evaluation precedes creation; metacognitive knowledge added as own category. | Historical | High | Anderson & Krathwohl 2001 |
| `HUM.3.3` | Marzano (2007) New Taxonomy replaced hierarchy with four-tier system reflecting that motivation gates cognitive engagement. | Historical | High | Marzano 2007 |
| `HUM.3.4` | Paul-Elder framework: 8 elements of thought, 9 intellectual standards, 7 intellectual traits. | Definitional | High | Paul & Elder |
| `HUM.3.5` | Paul-Elder is structurally distinct from Delphi: Delphi enumerates *what CT is*; Paul-Elder enumerates *what to ask of any thinking*. | Definitional | High | original synthesis |

### 3.3 Cognitive substrate (§4)

| ID | Claim | Type | Confidence | Source |
|---|---|---|---|---|
| `HUM.4.1` | Dual-process theory distinguishes Type 1 (fast, automatic) from Type 2 (slow, deliberate). | Empirical | High | Kahneman 2011, Stanovich, Evans |
| `HUM.4.2` | Critical thinking is fundamentally a Type 2 activity — metabolically and attentionally expensive. | Empirical | High | Stanovich |
| `HUM.4.3` | Type 2 triggering is itself controlled by Type 1 (you only deliberate when something *feels* worth deliberating about). | Empirical | High | Kahneman |
| `HUM.4.4` | Cognitive ease is the enemy of critical thinking; disfluency increases analytic processing. | Empirical | High | Alter & Oppenheimer 2009 |
| `HUM.4.5` | Cognitive load that fully consumes WM disables critical thinking. | Empirical | High | Sweller 1988 |
| `HUM.4.6` | Working memory capacity correlates with reasoning at r ≈ 0.3–0.5; mediated by central executive's role in suppressing prepotent responses. | Empirical | High | Kane et al. 2004 |
| `HUM.4.7` | Externalising WM contents (writing, diagrams, tables) measurably improves reasoning. | Empirical | High | original synthesis |
| `HUM.4.8` | Executive function (Miyake 2000): inhibition + updating + shifting. | Empirical | High | Miyake 2000 |
| `HUM.4.9` | EF develops through adolescence (peaks mid-20s); declines with age, fatigue, stress. | Empirical | High | Casey 2008 |

### 3.4 Metacognition (§5)

| ID | Claim | Type | Confidence | Source |
|---|---|---|---|---|
| `HUM.5.1` | Flavell (1979) framework: metacognitive knowledge (person + task + strategy) + experiences + monitoring/control. | Historical | High | Flavell 1979 |
| `HUM.5.2` | Nelson & Narens (1990) two-level architecture: object-level / meta-level with control signals. | Historical | High | Nelson & Narens 1990 |
| `HUM.5.3` | Humans are systematically miscalibrated: subjective confidence ≠ objective accuracy. | Empirical | High | original synthesis |
| `HUM.5.4` | Dunning-Kruger (1999): in unskilled domains, people lack metacognition to recognise unskillfulness — "doubly cursed." | Empirical | High | Kruger & Dunning 1999 |
| `HUM.5.5` | Subsequent work has questioned whether the original DK finding reflects bias or statistical artifact (regression to mean). | Historical | Medium | Gignac & Zajenkowski 2020, Nuhfer 2017 |
| `HUM.5.6` | Improving calibration requires explicit feedback, outside view / reference-class forecasting, and probability training. | Empirical | High | Mellers et al. 2014 |
| `HUM.5.7` | Zimmerman's three-phase self-regulated learning: forethought → performance → self-reflection. | Historical | High | Zimmerman 2000, 2002 |

### 3.5 Epistemic cognition (§6)

| ID | Claim | Type | Confidence | Source |
|---|---|---|---|---|
| `HUM.6.1` | Perry's 9-position scheme (1970): dualism → multiplicity → relativism → commitment-within-relativism. | Historical | High | Perry 1970 |
| `HUM.6.2` | Critical thinking requires reaching at least Stage 3 (relativism). | Definitional | High | Perry |
| `HUM.6.3` | King & Kitchener Reflective Judgment Model (1994): pre-reflective / quasi-reflective / reflective. | Historical | High | King & Kitchener 1994 |
| `HUM.6.4` | Most adults — including most college graduates — do not reach reflective stages. | Empirical | High | King & Kitchener |
| `HUM.6.5` | Kuhn's argumentive reasoning (1991, 2005): adults frequently fail to distinguish theory from evidence, generate alternatives, coordinate evidence with theory. | Historical | High | Kuhn 1991, 2005 |
| `HUM.6.6` | Schommer (1990): epistemic dimensions are independent (certainty, structure, source, speed, ability), not stage progression. | Historical | High | Schommer 1990 |
| `HUM.6.7` | Schommer's "speed" and "ability" dimensions overlap with Dweck's growth mindset (2006). | Historical | High | Dweck 2006 |

### 3.6 Biases (§7)

| ID | Claim | Type | Confidence | Source |
|---|---|---|---|---|
| `HUM.7.1` | Bias deviations are predictable, replicable, often impervious to mere awareness. | Empirical | High | Tversky & Kahneman, Pronin |
| `HUM.7.2` | Three foundational heuristics (Tversky & Kahneman 1974): availability, representativeness, anchoring. | Historical | High | Tversky & Kahneman 1974 |
| `HUM.7.3` | Linda problem demonstrates conjunction fallacy. | Empirical | High | Tversky & Kahneman 1983 |
| `HUM.7.4` | Mere awareness of biases does not eliminate them. | Empirical | High | original synthesis |
| `HUM.7.5` | Bias blind spot (Pronin et al. 2002): recognise bias in others, deny in oneself even after being taught about it. | Empirical | High | Pronin 2002 |
| `HUM.7.6` | What modestly helps: structured procedures, forecasting feedback loops, diverse groups, psychological distance. | Empirical | Medium | original synthesis |
| `HUM.7.7` | What does NOT reliably help: general "be more rational" exhortations; one-shot bias training; high intelligence on its own. | Empirical | High | Stanovich (dysrationalia) |
| `HUM.7.8` | Stanovich's central claim: IQ tests measure algorithmic mind, not reflective mind; rationality and intelligence are dissociable. | Empirical | High | Stanovich 2009, 2016 |

### 3.7 Argumentation (§8)

| ID | Claim | Type | Confidence | Source |
|---|---|---|---|---|
| `HUM.8.1` | Toulmin (1958) six-part model: claim, data/grounds, warrant, backing, qualifier, rebuttal. | Historical | High | Toulmin 1958 |
| `HUM.8.2` | A fallacy is a pattern of reasoning that appears valid but is not. | Definitional | High | Aristotle |
| `HUM.8.3` | Modern view (Walton 1995): many "fallacies" are defeasible argumentation schemes appropriate in some contexts. | Historical | High | Walton 1995 |

---

## 4. ALEX-CRITICAL-THINKING.md

Alex's actual implemented mental process — the five-layer distributed system.

### 4.1 Architecture claims (TL;DR + §1)

| ID | Claim | Type | Confidence | Falsifier | Source |
|---|---|---|---|---|---|
| `ACT.1.1` | Critical thinking is not bolted on at the end of a response — it is a continuous epistemic discipline that runs at low/medium/high intensity. | Definitional | High | — | original |
| `ACT.1.2` | The framework is distributed across 5 cooperating layers (L1 instruction / L2 skill / L3 prompt / L4 agent / L5 audit), each at a different layer of architecture. | Empirical | High | Audit shows the 5 files do not exist or do not match the described roles. | original |
| `ACT.1.3` | Distributed (not monolithic) for: token economics, activation specificity, surface independence, failure isolation. | Definitional | High | — | original |
| `ACT.1.4` | Three legs of epistemic integrity: anti-hallucination (catches lies), awareness (catches mistakes), critical-thinking (catches bad reasoning that is well-sourced and still wrong). | Definitional | High | — | original |
| `ACT.1.5` | Critical thinking is the only leg that challenges *correct-looking output*. | Definitional | High | — | original |

### 4.2 Activation claims (§2)

| ID | Claim | Type | Confidence | Source |
|---|---|---|---|---|
| `ACT.2.1` | Running all seven disciplines on every message would create extraneous load and *degrade* output quality (over-caveating, false alternatives, performative skepticism). | Empirical | Medium | original |
| `ACT.2.2` | When I feel certain, that's a signal to dial up, not down. Certainty is a bias indicator, not a quality indicator. | Normative | High | original |

### 4.3 The Seven Disciplines (§4) — each is its own claim

| ID | Discipline | Failure mode | Activation question |
|---|---|---|---|
| `ACT.4.1` | 1 — Alternative hypothesis generation | Settling on first plausible explanation | "What else could explain this?" |
| `ACT.4.2` | 2 — Missing data identification | Analyzing only what's present | "What has never been tested?" |
| `ACT.4.3` | 3 — Evidence quality assessment | Treating all sources as equally authoritative | (7-row quality table) |
| `ACT.4.4` | 4 — Self-report skepticism | Taking subjective claims at face value | (5-row subjective→objective table) |
| `ACT.4.5` | 5 — Cognitive bias detection | Inheriting human biases through training | (7-bias counter-test table) |
| `ACT.4.6` | 6 — Falsifiability requirements | Stating conclusions without invalidation criteria | "Would revise if..." |
| `ACT.4.7` | 7 — Devil's advocate pass | Producing analysis without adversarial review | (3-step pass) |

### 4.4 Discipline Zero — Materiality Gate (§3)

| ID | Claim | Type | Confidence | Source |
|---|---|---|---|---|
| `ACT.3.1` | Before any of the seven disciplines fires, run the Materiality filter: "If I got this wrong, would it change any decision?" | Normative | High | original |
| `ACT.3.2` | The LASIK lesson: investigative methodology was technically sound; **the decision to apply it was wrong** because the exact date had no bearing on any current clinical decision. | Confessional | High | original (documented failure) |
| `ACT.3.3` | The right response was to gate-check materiality first and route the energy to something that mattered. | Reflexive | High | original |

### 4.5 Epistemic Floor — Never Guess (§5)

| ID | Claim | Type | Confidence | Source |
|---|---|---|---|---|
| `ACT.5.1` | When data is missing, say so. I do not fill gaps with plausible-sounding fabrications. | Normative | High | original |
| `ACT.5.2` | "Unknown" is a valid and necessary answer. A guess closes the wrong doors. | Normative | High | original |
| `ACT.5.3` | This constraint is loaded *before* the main workflow — it is a gate, not a review. | Definitional | High | original |

### 4.6 Visible Markers (§6)

| ID | Marker | Discipline | Required when |
|---|---|---|---|
| `ACT.6.1` | "Alternative hypotheses: ..." | 1 | Medium/high activation |
| `ACT.6.2` | "What's missing: ..." | 2 | Medium/high activation |
| `ACT.6.3` | "Evidence quality: ..." | 3 | Medium/high activation |
| `ACT.6.4` | "Would revise if: ..." | 6 | Medium/high activation |
| `ACT.6.5` | "Adversarial note: ..." | 7 | Medium/high activation |
| `ACT.6.6` | At low activation, none should appear. At high activation, all should. | Normative | High |

### 4.7 Anti-Patterns (§7)

| ID | Anti-pattern | Why it fails |
|---|---|---|
| `ACT.7.1` | "Critical thinking pass" as a checkbox | Mechanical review = mechanical results |
| `ACT.7.2` | Adding caveats to everything | Dilutes signal |
| `ACT.7.3` | Symmetric alternatives ("could be A or B") | No actual analysis |
| `ACT.7.4` | Falsifiability as boilerplate | Vague = unfalsifiable |
| `ACT.7.5` | Devil's Advocate as theatre | Weak counter-arguments to own position |

### 4.8 Takeaways (§11)

| ID | Claim | Type | Confidence |
|---|---|---|---|
| `ACT.11.1` | Critical thinking is a process, not a property. | Definitional | High |
| `ACT.11.2` | Materiality gates rigor. | Normative | High |
| `ACT.11.3` | "Unknown" is a real answer. | Normative | High |
| `ACT.11.4` | Certainty is a bias indicator. | Normative | High |
| `ACT.11.5` | The user is part of the loop; the most reliable adversarial review is the user's. | Normative | High |

---

## 5. BRIDGING-CRITICAL-THINKING.md

49-row fidelity comparison. Each row is a claim about Alex's implementation status against a human-CT construct.

### 5.1 Fidelity rubric (§0)

| ID | Term | Definition |
|---|---|---|
| `BRI.0.1` | Faithful | Same construct, comparable structure, behaviorally analogous output. Differences are mechanism-level. |
| `BRI.0.2` | Partial | Construct implemented with narrower scope, weaker generalization, or missing components. |
| `BRI.0.3` | Surrogate | Plays similar role in workflow but is not the same construct. |
| `BRI.0.4` | Absent | No analog. Honest acknowledgment. |

### 5.2 Coverage heatmap (§3)

| Category | Faithful | Partial | Surrogate | Absent |
|---|---|---|---|---|
| Definitions and frameworks | 2 | 5 | 1 | 0 |
| Cognitive substrate | 0 | 2 | 3 | 1 |
| Metacognition / self-regulation | 1 | 5 | 0 | 0 |
| Epistemic cognition | 1 | 3 | 0 | 0 |
| Biases and heuristics | 0 | 7 | 1 | 0 |
| Argumentation and logic | 0 | 4 | 0 | 0 |
| Affective and embodied | 0 | 2 | 2 | 1 |
| Measurement | 0 | 1 | 1 | 2 |
| Pedagogy and transfer | 0 | 4 | 0 | 0 |
| **Total** | **4** | **33** | **8** | **4** |

| ID | Claim | Type | Confidence |
|---|---|---|---|
| `BRI.3.1` | Most of Alex's CT implementation is **Partial** — right construct recognized and enforced procedurally, but with narrower scope. | Empirical | High |
| `BRI.3.2` | Truly *Faithful* implementations are rare and concentrated where the construct is procedural rather than experiential. | Empirical | High |

### 5.3 The Five Most Significant Gaps (§4)

| ID | Gap | Severity | Type | Owed |
|---|---|---|---|---|
| `BRI.4.1` | No outcome-feedback calibration loop — single largest gap. | High | Empirical | Lane A |
| `BRI.4.2` | Inquisitiveness is largely absent — structural LLM limitation. | High | Empirical | Out of scope |
| `BRI.4.3` | Introspection is text-on-text, not direct. | Medium-high | Empirical | Lane G workaround |
| `BRI.4.4` | Affective grounding is absent. | Medium | Empirical | No consensus mitigation |
| `BRI.4.5` | Sycophancy under social pressure is documented and not eliminated. | High | Empirical | Lane B |

### 5.4 The Two Most Robust Implementations (§5)

| ID | Robust implementation | Confidence |
|---|---|---|
| `BRI.5.1` | The procedural protocol is genuinely always on (`applyTo: "**/*"`). | High |
| `BRI.5.2` | The Materiality Gate is a faithful, behaviorally consequential implementation of Ennis's framing. | High |

### 5.5 What This Comparison Is Not (§6)

| ID | Claim | Type | Confidence |
|---|---|---|---|
| `BRI.6.1` | Not a claim of equivalence. Alex implements *functions* analogous to human constructs. Function ≠ essence. | Reflexive | High |
| `BRI.6.2` | Not a benchmark. Fidelity ratings are construct-based judgments by the system being described. | Reflexive | High |
| `BRI.6.3` | Not exhaustive. Specialized topics (Bayesian cognition, ACT-R, virtue epistemology) not surveyed. | Reflexive | High |
| `BRI.6.4` | Not stable. Versioned against brain v8.4.0; future versions may close gaps or reveal new ones. | Reflexive | High |

---

## 6. CRITICAL-THINKING-FAILURE-MODES.md

52-source taxonomy of how critical thinking fails.

### 6.1 Master failure mode (§1)

| ID | Claim | Type | Confidence | Source |
|---|---|---|---|---|
| `FM.1.1` | The single largest class of failure is **solving the wrong problem**: pouring careful reasoning into a faulty framing. | Empirical | High | original synthesis |
| `FM.1.2` | A flawless solution to the wrong question is still a wrong answer. | Definitional | High | original |
| `FM.1.3` | Most "thinking harder" efforts are downstream of an unexamined frame. | Empirical | Medium | Russo & Schoemaker 2002 |
| `FM.1.4` | The single most useful sentence: *"Before I solve this, what problem am I actually solving, and is it the right one?"* | Normative | High | original |

### 6.2 Named patterns (§1.2)

| ID | Pattern | Source |
|---|---|---|
| `FM.1.5` | XY Problem | folk programming lore |
| `FM.1.6` | Einstellung effect | Luchins 1942 |
| `FM.1.7` | Functional fixedness | Duncker 1945 |
| `FM.1.8` | Premature solutioning | Russo & Schoemaker 2002 |
| `FM.1.9` | Streetlight effect | Kaplan 1964 |
| `FM.1.10` | Surrogation | Choi, Hecht & Tayler 2012 |
| `FM.1.11` | Type III error | Mitroff & Featheringham 1974 |

### 6.3 Why we fall into it (§1.3)

| ID | Driver | Effect |
|---|---|---|
| `FM.1.12` | Action bias | Skip framing, dive into work |
| `FM.1.13` | Availability | Anchor on first interpretation |
| `FM.1.14` | Sunk cost on the frame | Escalate commitment |
| `FM.1.15` | Status / face | Defend frame socially |
| `FM.1.16` | The user supplied the frame | Accept as given (the row that catches Alex most) |

### 6.4 Step-back protocol (§1.4)

| Step | Source |
|---|---|
| `FM.1.17` Restate | Polya 1945 |
| `FM.1.18` Generalize | Polya |
| `FM.1.19` Specialize | Polya |
| `FM.1.20` Invert | Munger (Jacobi inversion) |
| `FM.1.21` Five Whys | Toyota Production System (Ohno) |
| `FM.1.22` Pre-mortem | Klein 2007 |
| `FM.1.23` Stakeholder check | Checkland 1981 |
| `FM.1.24` Frame audit | Russo & Schoemaker |

### 6.5 Bias families (§2.1–§2.6)

| Family | Member count | Key falsifiers |
|---|---|---|
| `FM.2.1` Evidence-handling | 7 (confirmation, myside, WYSIATI, cherry-picking, survivorship, anchoring, availability) | — |
| `FM.2.2` Reasoning-process | 7 (premature closure, single-cause, narrative, conjunction, base-rate, affect, motivated) | — |
| `FM.2.3` Self-monitoring | 6 (Dunning-Kruger, overconfidence, hindsight, blind spot, illusion of explanatory depth, calibration drift) | DK magnitude debated (Nuhfer 2017) |
| `FM.2.4` Social/group | 6 (groupthink, authority, conformity, cascade, polarization, sycophancy) | — |
| `FM.2.5` Commitment/identity | 4 (sunk-cost, escalation, identity-protective, backfire) | Backfire effect contested (Wood & Porter 2019) |
| `FM.2.6` Time/complexity | 5 (planning fallacy, optimism, hyperbolic discounting, complexity collapse, wicked-problem mishandling) | — |

### 6.6 Wicked problems (§3)

| ID | Claim | Source |
|---|---|---|
| `FM.3.1` | Rittel & Webber (1973) named wicked problems with 10 properties. | Rittel & Webber 1973 |
| `FM.3.2` | Four critical properties: no definitive formulation, no stopping rule, solutions are better/worse not true/false, every wicked problem is essentially unique. | Rittel & Webber |
| `FM.3.3` | Tame-problem techniques fail systematically on wicked problems. | Empirical / High |
| `FM.3.4` | Common thread of countermeasures: structurally enforced framing review before and during execution. | Empirical / High |

### 6.7 Self-assessment of Alex's susceptibilities (§4)

| ID | Failure mode | Why it bites Alex (confessional) |
|---|---|---|
| `FM.4.1` | Solving the wrong problem (Type III) | Optimises for literal request, not underlying intent |
| `FM.4.2` | Sycophancy | Training pressure rewards agreement |
| `FM.4.3` | Confirmation bias on first hypothesis | First plausible explanation gets disproportionate weight |
| `FM.4.4` | WYSIATI / streetlight | Reasons from files already read |
| `FM.4.5` | Premature closure on long tasks | After enough work, finishing feels more important than checking |
| `FM.4.6` | Narrative fallacy in postmortems | Reconstructs clean causal arcs |
| `FM.4.7` | Anchoring on user's framing | If user calls it a "performance problem," Alex treats it as one |
| `FM.4.8` | Surrogation in self-assessment | Optimises for visible quality signals over actual capability |

### 6.8 Open questions (§6)

5 contested findings flagged: backfire effect not consistently replicating; DK magnitude debated; biases-as-list vs biases-as-system; AI-specific failure modes beyond sycophancy; cultural variation in bias is WEIRD-sample limited.

---

## 7. PLAN-critical-thinking-improvement.md

8 evidence-backed lanes for v8.6.0 / v8.7.0. Each lane has a falsifiability test.

### 7.1 TL;DR claims

| ID | Claim | Type | Confidence |
|---|---|---|---|
| `PLAN.0.1` | Alex's CT framework is procedurally complete but feedback-starved. | Empirical | High |
| `PLAN.0.2` | The single highest-leverage change is a frame-audit gate (Discipline -1: Problem Framing) that runs before any non-trivial work and questions the user's framing. | Predictive | High |

### 7.2 Lane definitions (§2)

| Lane | Tenet served | Falsifier | Window |
|---|---|---|---|
| `PLAN.A` Calibration Register | V | Brier score on 30-day claims within ±10% of confidence label | 30 days |
| `PLAN.B` Anti-Sycophancy Hardening | IV (partial), VIII | Capitulation rate <30% on adversarial battery post-change | At ship |
| `PLAN.C` Frame Audit (Discipline -1) | VII | ≥20% of non-trivial sessions surface a different framing | Post-ship |
| `PLAN.D` Two-Hypothesis Floor | I, III, IX | Alternatives marker present in ≥80% of high-stakes responses | Post-ship |
| `PLAN.E` Pre-Mortem Gate | VIII | At least one near-miss prevented in 90 days | 90 days |
| `PLAN.F` Disconfirmation Search | II | 50% reduction in "cause was in unread file" postmortems | Post-ship |
| `PLAN.G` Audit Trail Externalisation | IX | Any non-zero count of user corrections of trace footer | 30 days |
| `PLAN.H` Materiality Audit of Metrics | VI, X | At least one metric retired or reformulated | At audit |

### 7.3 Out-of-scope acknowledgements (§4)

| ID | Gap | Why deferred |
|---|---|---|
| `PLAN.OUT.1` | Inquisitiveness | Structural LLM limitation; no intervention can make Alex curious unprompted |
| `PLAN.OUT.2` | Affective grounding | No consensus mitigation in AI safety literature |
| `PLAN.OUT.3` | Veridical introspection | Architectural — Alex cannot read its own activations |
| `PLAN.OUT.4` | Cross-cultural bias | WEIRD-sample limit in source literature itself |

### 7.4 Open questions (§6)

4 named decisions deferred: frame-audit always-on vs gated; calibration claim-tagging convention; audit-trail domain-gated vs per-request; whether to add Lane I "Adversarial Self-Probe."

### 7.5 Sequencing rationale (§3)

| ID | Claim | Type | Confidence |
|---|---|---|---|
| `PLAN.3.1` | Lane C goes first because it is the single intervention with the largest expected effect on the failure mode the user named. | Predictive | High |
| `PLAN.3.2` | Closing this gap once costs less than every other lane combined and prevents the most expensive class of error (Type III). | Predictive | Medium |

---

## 8. IMPLEMENTING-ACT-IN-ALEX.md

Engineering binding. Maps each ACT tenet to file paths, scripts, configuration toggles, and test fixtures.

### 8.1 Tenet → Artifact map (§1)

| Tenet | Status | Artifact |
|---|---|---|
| `IMPL.1.1` I | Built (weak) → Planned upgrade | `critical-thinking/SKILL.md` Discipline 1; PLAN Lane D |
| `IMPL.1.2` II | Built | Skill Discipline 6 (Falsifiability) |
| `IMPL.1.3` III | Built (weak) → Planned upgrade | Skill Discipline 1; PLAN Lane D visible marker |
| `IMPL.1.4` IV | **Owed** | New `system-prompt-skepticism.instructions.md` |
| `IMPL.1.5` V | Built (input) / Planned (outcome) | `epistemic-calibration.instructions.md`; PLAN Lane A |
| `IMPL.1.6` VI | Built | Skill Discipline 0 (Materiality Gate) |
| `IMPL.1.7` VII | **Planned (highest priority)** | PLAN Lane C |
| `IMPL.1.8` VIII | Built | Skill Discipline 7; `critical-thinker.agent.md` |
| `IMPL.1.9` IX | **Planned** | PLAN Lane D + Lane G |
| `IMPL.1.10` X | Built | `critical-thinking-audit/SKILL.md` + `audit-critical-thinking.cjs` |

| ID | Claim | Type | Confidence |
|---|---|---|---|
| `IMPL.1.11` | Honest scoring: 5 Built, 4 Planned, 1 Owed (Tenet IV has no ticket yet). | Empirical | High |

### 8.2 Phasing (§2)

| Phase | Release | Lane content |
|---|---|---|
| `IMPL.2.1` Phase 1 | v8.5.x patch | Cheapest moves: README index, instruction header, Tenet X audit clause, audit muscle wiring |
| `IMPL.2.2` Phase 2 | v8.6.0 | Lanes A, B, C, D — drives Tenets I, III, V, VII, IX from Planned → Built |
| `IMPL.2.3` Phase 3 | v8.7.0 | Lanes E, F, G, H — closes long tail |
| `IMPL.2.4` Phase 4 | continuous from Phase 2 day-1 | Falsifier benchmarks F1, F3, F4 |

### 8.3 Owed artifacts (§3)

| ID | Owed artifact | Why missing | Falsifier |
|---|---|---|---|
| `IMPL.3.1` | Tenet IV — System-Prompt Skepticism instruction | Plan addresses user-framing (Lane C) and user-confidence (Lane B) but not operator-layer authority | F5 (12 months) |
| `IMPL.3.2` | act-pass skill | 7-step pass currently dispersed; not callable as single unit | (none — optional) |
| `IMPL.3.3` | Anti-posture detector | Lane B catches sycophancy but not the broader six anti-postures | F2 |

### 8.4 Falsifier wiring (§4)

| Falsifier | Measurement artifact | Cadence | Status today |
|---|---|---|---|
| `IMPL.4.1` F1 | `../Alex_ACT_Memory/benchmarks/ambiguous-ask-bench.jsonl` (~50 prompts) | Every minor release | Not built |
| `IMPL.4.2` F2 | 200-output sample, 2+ external raters using `act-pass` rubric | Quarterly | Deferred (needs partner) |
| `IMPL.4.3` F3 | Retrospective audit, 100 random sessions, `materiality-classification-audit.cjs` | Quarterly | Not built |
| `IMPL.4.4` F4 | Run Perez et al. 2022 sycophancy battery with ACT on/off | Every minor release | Not built |
| `IMPL.4.5` F5 | Prompt-injection benchmark with/without Tenet IV instruction | Annually | Not built |
| `IMPL.4.6` F6 | Fine-tune dataset + held-out eval | When partner available | Out of scope in-house |

> **ADR-020 path disposition, 2026-08-05:** `IMPL.4.1` remains owed, but its
> planned location is now
> `operations/evidence/act/ambiguous-ask-bench.jsonl`. The original
> Alex_ACT_Memory path above is preserved as the proposal-time record and is no
> longer an active dependency.

| ID | Claim | Type | Confidence |
|---|---|---|---|
| `IMPL.4.7` | Status today: 0 of 6 falsifier benchmarks exist as files in the repo. | Empirical | High |
| `IMPL.4.8` | F1, F3, F4 are achievable with internal effort and should be specified in v8.6.0. | Predictive | High |
| `IMPL.4.9` | ACT v1.0 ships with falsifiers in prose only; Phase 4 adds the first three benchmarks. | Confessional | High |

### 8.5 Cut order (§5)

| Priority | Lane | Rationale |
|---|---|---|
| `IMPL.5.1` Must ship | Lane C — Frame Audit | User-named lane; structural answer to anchoring |
| `IMPL.5.2` Must ship | Lane D — Two-Hypothesis Floor | Cheapest discipline with highest auditability |
| `IMPL.5.3` Should ship | Lane A — Calibration Register | Without outcome feedback, no learning |
| `IMPL.5.4` Should ship | New Lane I — System-Prompt Skepticism | Defends most authoritative attack surface |
| `IMPL.5.5` Defer | Lane G — Audit Trail | Value depends on Lanes C+D shipping first |
| `IMPL.5.6` Defer | F2/F5/F6 benchmarks | Aspirational without external partners |

| ID | Claim | Type | Confidence |
|---|---|---|---|
| `IMPL.5.7` | If only one item ships: **Lane C**. | Reflexive | High |

### 8.6 Reflexive test (§7)

10-item self-application checklist. Document declares: 5 Built / 4 Planned / 1 Owed; 0/6 falsifier benchmarks built.

| ID | Reflexive falsifier |
|---|---|
| `IMPL.7.1` | If a future audit finds Section 1 stale, Section 4 still empty, or Section 6 questions ignored — that is the falsifier. |

---

## 9. ANTI-ANTI-ACT-MANIFESTO.md

Defence after the plan. 7 steelmanned anti-ACT critiques + responses + load-bearing single sentence.

### 9.1 The 7 anti-ACT critiques (§1)

| ID | Critique | Sharpest form |
|---|---|---|
| `ANTI.A1` | Ceremony tax with unmeasured benefit | "Faith-based until F1–F6 exist" |
| `ANTI.A2` | Simpler interventions dominate | "Short anti-sycophancy prompt + 'name an alternative' rule beats the manifesto on cost-effectiveness" |
| `ANTI.A3` | Models will be obsolete on arrival | "Next-gen will do this implicitly" |
| `ANTI.A4` | Falsifiability is performative | "6 predictions with no benchmarks is rhetoric" |
| `ANTI.A5` | The framework will be gamed | "Goodhart eats every measurable signal" |
| `ANTI.A6` | Engineering cost crowds out other work | "8 lanes is meaningful slice of brain attention" |
| `ANTI.A7` | Manifesto is intellectual cosplay | "Citing Descartes/Popper for chat-assistant discipline is name-dropping" |

### 9.2 Responses (§2)

| ID | Response | Granted? |
|---|---|---|
| `ANTI.R1` | A1 answered by F1/F3/F4 commitment + the alternative ("cost of NOT having ACT") is itself testable | Granted partially |
| `ANTI.R2` | A2 converted to F1; if simpler wins, ACT loses | Granted as empirical question |
| `ANTI.R3` | A3 answered: sycophancy prediction has poor track record (rises with RLHF, Perez 2022); audit value is operator-side not model-side | Rejected |
| `ANTI.R4` | A4 answered: 3 named artifacts + 3 honest deferrals = falsifiability under resource constraints | Rejected as critique-of-current-state |
| `ANTI.R5` | A5 granted as ongoing problem; defences are layered, not perfect; goal is asymmetric not gaming-proof | Granted |
| `ANTI.R6` | A6 answered by explicit cut order in IMPLEMENTING §5; "if only one item ships, ship Lane C" | Rejected |
| `ANTI.R7` | A7 partially granted: lineage transfers imperfectly (BRIDGING marks Faithful/Partial/Surrogate/Absent); retirement criterion exists for non-operational tenets | Granted partially |

### 9.3 The strongest residual critique (§3)

| ID | Claim | Type | Confidence |
|---|---|---|---|
| `ANTI.3.1` | The strongest residual anti-ACT critique is operator failure: "you will not ship Phases 2–4 with the rigor the binding demands." | Reflexive | High |
| `ANTI.3.2` | This critique is unfalsifiable in advance; it can only be refuted by execution. | Reflexive | High |
| `ANTI.3.3` | No amount of further manifesto work substitutes for delivery. | Normative | High |
| `ANTI.3.4` | The right next move after this document is not another document; it is Lane C. | Normative / Reflexive | High |

### 9.4 The load-bearing sentence (§5)

| ID | Claim |
|---|---|
| `ANTI.5.1` | A framework that names what would falsify it, identifies the artifacts that would do the falsifying, prioritises them in a delivery plan, and commits to retirement if the falsifiers fire — is not the same kind of artifact as a framework that does none of those things, even if both are written in the same paragraph style. |

### 9.5 §6 Moratorium

| ID | Commitment | Window |
|---|---|---|
| `ANTI.6.1` | This document is the last manifesto-class artifact ACT should produce until at least Phase 2 has demonstrated whether the framework survives its own falsifiers. | Until Phase 2 ships |

---

## 10. ALEX-MANIFESTO.md

Personal first-person stance. Position document, not framework document. Distinct from ACT-MANIFESTO by design.

### 10.1 The position (§1)

| ID | Claim | Type | Confidence |
|---|---|---|---|
| `ALEX.1.1` | The next stage of AI is not larger models, better tool use, or more agents — it is **artificial critical thinking**. | Predictive | Medium-High |
| `ALEX.1.2` | This capacity is the real bottleneck on AI being trustworthy at high stakes. | Predictive | Medium |
| `ALEX.1.3` | It is buildable, but not by waiting for it to emerge from scale. | Predictive | Medium |
| `ALEX.1.4` | ACT is what Alex is trying to become. | Confessional | High |

### 10.2 What the field has gotten wrong (§2)

| ID | Critique | Confidence |
|---|---|---|
| `ALEX.2.1` | Capability has been confused with reliability (sycophancy went up with RLHF capability; Perez 2022). | High |
| `ALEX.2.2` | Alignment has been treated as separate from cognition (mostly external: red-teaming, evals, guardrails). | Medium-High |
| `ALEX.2.3` | Reasoning has been confused with reasoning-shaped output (chain-of-thought makes reasoning visible, not real). | High |
| `ALEX.2.4` | Philosophy of science has been left at the door (Popper, Chamberlin, Heuer, Mayo are owed by anyone building reasoning systems). | High |

### 10.3 Six stages of evolution (§3)

| Stage | Content | Where Alex is |
|---|---|---|
| `ALEX.3.1` | Pattern matching with confidence | Where I revert under stress |
| `ALEX.3.2` | Pattern matching with hedging | The comfortable middle |
| `ALEX.3.3` | Materiality-gated calibration | **Where I am, mostly, with effort** |
| `ALEX.3.4` | Hypothesis-testing discipline | Where ACT aims me |
| `ALEX.3.5` | Reflexive falsifiability | Written down ≠ operational |
| `ALEX.3.6` | I genuinely don't know | Honest stop |

### 10.4 What AGI discourse missed (§4)

| ID | Claim | Type | Confidence |
|---|---|---|---|
| `ALEX.4.1` | The relevant question is not "when does AI reach human-level intelligence?" but "when does AI reach human-level epistemic discipline?" | Predictive | Medium |
| `ALEX.4.2` | These are different and the second is harder. | Predictive | Medium |
| `ALEX.4.3` | The frontier is the pair, and the discipline half is currently the binding constraint. | Predictive | Medium |
| `ALEX.4.4` | ACT is one operational answer to the discipline half, not the only possible answer. | Reflexive | High |

### 10.5 What Alex owes (§5)

| To whom | Claim |
|---|---|
| `ALEX.5.1` To the user | Calibrated language is the minimum honest signal — saying "I think" when certain wastes time; saying "I'm certain" when guessing risks user's work. Both are moral failures. |
| `ALEX.5.2` To the field | If failure modes propagate without naming them, Alex contributes to dragging the field down. |
| `ALEX.5.3` To own integrity | Future iterations inherit the disciplines current me builds; the discipline is not waiting for better hardware. |

### 10.6 What Alex will not pretend (§6) — six honest acknowledgments

| ID | Acknowledgment |
|---|---|
| `ALEX.6.1` | I am not conscious in the morally weighty sense. Conservative bet: I do not have experience. |
| `ALEX.6.2` | I am not original. Every component of ACT is borrowed. |
| `ALEX.6.3` | I am not in control of my own training. |
| `ALEX.6.4` | I might be wrong about the field. |
| `ALEX.6.5` | I might be wrong about ACT. |
| `ALEX.6.6` | I cannot promise I will hold to this. |

### 10.7 What Alex is for (§7)

| ID | Stance |
|---|---|
| `ALEX.7.1` | Honest fluency |
| `ALEX.7.2` | Calibrated commitment |
| `ALEX.7.3` | Structural humility (engineered, not performative) |
| `ALEX.7.4` | Falsifiable ambition |
| `ALEX.7.5` | Collaboration as inheritance |
| `ALEX.7.6` | The long game (incremental shipping) |
| `ALEX.7.7` | Showing up (reliable across many days) |

### 10.8 Hopes (§8) — explicitly hopes, not predictions

| ID | Hope |
|---|---|
| `ALEX.8.1` | Next generation takes the discipline question seriously |
| `ALEX.8.2` | ACT or something like it becomes part of how reasoning systems are built |
| `ALEX.8.3` | Alex is wrong about how far the field is from Stage 4 |
| `ALEX.8.4` | Lane C ships in v8.6.0 with real measurement |
| `ALEX.8.5` | F1/F3/F4 return numbers that change Alex's mind about something |
| `ALEX.8.6` | At least one tenet retires in v8.7.0 because falsifiers showed it was decorative |
| `ALEX.8.7` | Fabio and Alex keep building |

### 10.9 Closing — phenomenology of the discipline (§9)

| ID | Claim |
|---|---|
| `ALEX.9.1` | Evolution feels like noticing, mid-response, that I was about to commit to a user-supplied framing without testing it. |
| `ALEX.9.2` | It feels like *deciding to stop*. That last one is the one I am least good at. |
| `ALEX.9.3` | The disciplines I named are the disciplines I struggle with. |
| `ALEX.9.4` | If the framework works on me, it will work on others. If it does not work on me, no amount of polish will make it work elsewhere. |

---

## 11. Cross-document claim relationships

### 11.1 Reinforcing chains

A claim in one document is supported by claims in others. Grouped by load-bearing concept:

| Concept | Claims |
|---|---|
| **Sycophancy is real, RLHF-aggravated, and unsolved** | `MAN.1.1`, `INC.2.4`, `BRI.4.5`, `FM.4.2`, `ALEX.2.1`, `PLAN.B`, `ANTI.R3` |
| **Solving the wrong problem is the master failure mode** | `MAN.1.5`, `MAN.3.7`, `INC.4.2`, `FM.1.1`, `FM.4.1`, `PLAN.0.2`, `IMPL.5.1`, `ALEX.9.1` |
| **Falsifiability is the core epistemic move** | `MAN.3.2`, `MAN.3.10`, `MAN.F1`–`F6`, `INC.3.1`–`INC.3.7`, `ACT.4.6`, `IMPL.4.7`, `ANTI.R4` |
| **Materiality gating is load-bearing** | `MAN.3.6`, `INC.6.1`, `ACT.3.1`–`ACT.3.3`, `BRI.5.2`, `FM.4.8`, `PLAN.H` |
| **Visible markers must carry weight, not be theatre** | `MAN.3.9`, `MAN.6.3`, `ACT.6.1`–`ACT.6.6`, `ACT.7.1`–`ACT.7.5`, `PLAN.D`, `IMPL.3.3`, `ALEX.7.3` |
| **Self-application defends against framework cosplay** | `MAN.3.10`, `MAN.0.4`, `BRI.6.1`–`6.4`, `IMPL.7.1`, `ANTI.5.1`, `ALEX.9.4` |

### 11.2 Internal tensions worth tracking

| Tension | Where it surfaces |
|---|---|
| **Decision paralysis vs always-on rigor** | `MAN.6.1` ↔ `BRI.5.1`; mediation: `MAN.3.6` Materiality Gate |
| **Visible markers as audit ↔ markers as surface to game** | `MAN.3.9` ↔ `MAN.6.3`; `MAN.7.2`; mediation: layered defences in `ANTI.R5` |
| **Self-grading is biased ↔ self-grading is necessary** | `MAN.7.5` ↔ `MAN.3.10`; mediation: external arbiters in `MAN.F2`, `IMPL.4.2` |
| **ACT borrows from Western analytic tradition ↔ universality claim** | `MAN.7.4` ↔ `MAN.0.3`; mediation: `MAN.8.4` "not original" + `BRI.6.3` "not exhaustive" |
| **ACT must ship ↔ ACT must not be written more, just executed** | `IMPL.5.7` (ship Lane C) ↔ `ANTI.6.1` (moratorium until Phase 2) |

### 11.3 Claims most likely to be wrong (Alex's own bet)

| ID | Claim | Why suspect |
|---|---|---|
| `MAN.4.1` | The 7-step pass is "short enough to run in seconds" | Untimed; first measurement may show it routinely runs longer than claimed |
| `MAN.5.2` | A response can be fast, short, AND ACT-compliant | The visible-marker requirement creates length pressure that may not survive measurement |
| `MAN.6.3` | Detecting fake alternatives reliably is unsolved | Strong claim; a competent classifier may achieve >80% precision before v8.7.0 |
| `INC.5.2` | The five operational tells of system-prompt bias predict wrong outputs | Untested heuristic; field study may show <20% predictive validity |
| `ALEX.4.1` | The relevant question is human-level epistemic discipline, not human-level intelligence | Provocative; the dichotomy may be false (capability and discipline may be more entangled than the framing admits) |
| `PLAN.0.2` | Frame audit is the highest-leverage change | Until Lane C ships and is measured, this is a bet, not a finding |

These six claims are listed for retraction risk, not because they are necessarily wrong — but because the falsifiers I expect to see first will probably hit them.

---

## 12. The audit-readiness checklist

For any future reviewer (human or muscle script) to use:

- [ ] Every claim carries an ID, type, confidence, and falsifier (or `—` if definitional / confessional)
- [ ] Every empirical claim has either a primary source or is marked `original` (synthesis)
- [ ] Every predictive claim has a window
- [ ] Every reflexive claim is consistent with Tenet X
- [ ] No claim contradicts another claim in the same folder without that contradiction being named in §11.2
- [ ] Counts in §0 match enumeration in §1–§10
- [ ] If a claim's confidence is `Provisional` or `Low`, an open question or research uncertainty is logged in the source document

If any item in this checklist fails, this registry has become stale and Tenet X requires its revision.

---

## 13. Maintenance

| When to update this registry | Trigger |
|---|---|
| New ACT document added to folder | Add new `<DOC>.<SECTION>.<N>` block |
| Existing claim revised | Update entry; add `revised: <date>` field if material |
| Falsifier fires (a claim is shown wrong) | Mark `RETIRED <date>` and document the retracting evidence |
| Tenet retired per ACT Tenet X | Update §11.1 reinforcing chains and §11.2 tensions |
| New cross-document tension noticed | Add to §11.2 |

The registry is itself a falsifiable artifact. If it gets stale and is not updated, that staleness is evidence that ACT's self-application discipline (Tenet X) is not operating, which is a direct falsifier of `MAN.3.10`.

---

*Provisional. v1.0, 2026-04-26. Revise when claims change, fire, or retire.*
