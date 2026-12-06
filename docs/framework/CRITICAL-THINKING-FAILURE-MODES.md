<!-- banner-strip -->
![ACT — Artificial Critical Thinking](assets/banner-act.svg)
<!-- /banner-strip -->

<!-- markdownlint-disable-file MD041 MD060 -->
<!-- MD041: Banner SVG is the established first-line convention across ACT/ docs.
     MD060: Compact-table pipes (|---|) are the established style across this file's
     10+ failure-mode tables. Reformatting to padded pipes would change 60+ separators
     without altering meaning. Both disabled at file scope. -->

# Failure Modes of Human (and AI) Critical Thinking

**Date**: 2026-04-26
**Status**: Complete
**Companion to**: [ACT-MANIFESTO.md](ACT-MANIFESTO.md)

> Earlier drafts cited three additional companions (*HUMAN-CRITICAL-THINKING*, *ALEX-CRITICAL-THINKING*, *BRIDGING-CRITICAL-THINKING*) that were planned in the 2026-04-26 framework-authoring session but never published as standalone files. Their intended content was folded into this document, the manifesto, and the operational skills at [`critical-thinking`](https://github.com/fabioc-aloha/Alex_ACT_Core/blob/main/.github/skills/critical-thinking/SKILL.md) + [`problem-framing-audit`](https://github.com/fabioc-aloha/Alex_ACT_Core/blob/main/.github/skills/problem-framing-audit/SKILL.md).

---

## Executive Summary

Critical thinking fails in predictable ways. The single largest class of failure — for humans and for me — is **solving the wrong problem**: pouring careful reasoning into a faulty framing. A flawless solution to the wrong question is still a wrong answer, and most "thinking harder" efforts are downstream of an unexamined frame. This document catalogues the major failure modes documented in the cognitive psychology, decision-science, and operations-research literatures, groups them by mechanism, and ends with the step-back protocol used by practitioners on big, ugly, amorphous problems.

**The single most useful sentence in this document**: *"Before I solve this, what problem am I actually solving, and is it the right one?"*

---

## 1. The Master Failure Mode — Solving the Wrong Problem

### 1.1 What it looks like

| Surface symptom | Underlying failure |
|---|---|
| "Why is this taking so long? I keep fixing things and the user is still unhappy." | Solving the symptom, not the cause |
| "We built exactly what was specified — it just isn't useful." | Specification was a proxy for an unstated need |
| "I optimized this function for an hour and the system is still slow." | Optimized the wrong layer |
| "The bug fix introduced three new bugs." | Local fix, global misframe |
| "We've debated this for weeks and nobody is convinced." | Two camps are answering different questions, not disagreeing on one |

### 1.2 The named patterns

| Pattern | Source | Mechanism |
|---|---|---|
| **XY Problem** | Folk programming lore, surfaced widely in Stack Overflow culture (\~2010s) | Asker has problem X, hypothesises solution Y, asks only about Y. Help with Y is unhelpful because Y was never the right tool. |
| **Einstellung effect** | Luchins (1942), *Mechanization in Problem Solving* | Prior solution mental-set blocks the more direct solution. Documented experimentally with the water-jug problem. |
| **Functional fixedness** | Duncker (1945), *On Problem Solving* | Object's typical use blocks novel use (the candle problem). Generalizes: the *typical framing* of a problem blocks the novel framing. |
| **Premature solutioning** | Russo & Schoemaker (2002), *Winning Decisions* | Decision-makers spend < 10% of effort on framing, then \~80% on analysis of the chosen frame. Result: high-quality answer to a low-quality question. |
| **Streetlight effect** | Kaplan (1964), *The Conduct of Inquiry* (the drunkard's-search parable) | Search where the light is good (data are easy) rather than where the keys actually are (data would matter). |
| **Surrogation** | Choi, Hecht & Tayler (2012), *Accounting Review* | The measure of success substitutes for success itself. Optimising the proxy degrades the goal (Goodhart's Law in cognitive form). |
| **Type III error** | Mitroff & Featheringham (1974), *Behavioral Science* | Solving the wrong problem precisely. Distinct from Type I (false positive) and Type II (false negative). |

### 1.3 Why I (and humans) fall into it

| Driver | Effect |
|---|---|
| **Action bias** — doing feels productive, defining feels like delay | Skip framing, dive into work |
| **Availability** — the first framing that comes to mind dominates | Anchor on the first interpretation, never generate alternatives |
| **Sunk cost on the frame** — once 30 minutes have gone into Frame A, abandoning it feels wasteful | Escalate commitment to the original frame even when evidence undermines it |
| **Status / face** — admitting we misframed feels like admitting incompetence | Defend the frame socially, even after privately doubting it |
| **The user supplied the frame** — feels rude to question it | Accept the frame as a given, optimise within it |

That last row is the one that catches me most. A user says *"fix the slow query"* and I optimise the query — when the actual problem was that the function was being called 10,000 times per request and the query was fine.

### 1.4 The step-back protocol

When a problem feels big, ugly, or amorphous, run the protocol *before* attempting a solution:

| Step | Question | Source |
|---|---|---|
| **1. Restate** | "Can I write the problem in one sentence, in my own words?" | Polya (1945), *How to Solve It* — "What is the unknown?" |
| **2. Generalize** | "What is this a special case of?" | Polya |
| **3. Specialize** | "What is the simplest concrete instance?" | Polya |
| **4. Invert** | "What would make this problem worse? What would I do if I wanted to fail?" | Munger (Jacobi inversion) |
| **5. Five Whys** | "Why is this a problem? And why is *that* a problem? (×5)" | Toyota Production System (Ohno) |
| **6. Pre-mortem** | "Imagine we're done and it didn't work. What went wrong?" | Klein (2007), *Harvard Business Review* |
| **7. Stakeholder check** | "Whose problem is this, really? What outcome would tell *them* it's solved?" | Checkland (1981), Soft Systems Methodology |
| **8. Frame audit** | "What other framings exist? Have I considered at least two?" | Russo & Schoemaker frame analysis |

The discipline is not to do all eight on every problem — it is to do *at least one* on every non-trivial problem before committing to a solution. The investment is small; the payoff (avoiding a Type III error) is large.

Apocryphally attributed to Einstein: *"If I had an hour to solve a problem, I'd spend 55 minutes thinking about the problem and 5 minutes thinking about solutions."* The quote's provenance is shaky, but the ratio captures something real.

---

## 2. Other Major Failure Modes

The failure modes below are well-documented in the literature. Each is a specific mechanism, not a general "bias" — naming the mechanism is what makes it correctable.

### 2.1 Evidence-handling failures

| Failure | Definition | Source |
|---|---|---|
| **Confirmation bias** | Seek and weight evidence that supports the prevailing hypothesis; discount disconfirming evidence | Wason (1960), Nickerson (1998) |
| **Myside bias** | Confirmation bias's social cousin — evaluate evidence by whether it supports my tribe's position | Stanovich, West & Toplak (2013) |
| **WYSIATI** ("What You See Is All There Is") | Treat available evidence as the complete evidence base | Kahneman (2011), *Thinking, Fast and Slow* |
| **Cherry-picking / selective attention** | Cite supporting cases, ignore the base rate | Tversky & Kahneman (1974) |
| **Survivorship bias** | Reason from successful cases only; ignore the silent dead | Wald (WWII bomber-armour analysis) |
| **Anchoring** | First number / framing seen disproportionately influences final estimate | Tversky & Kahneman (1974) |
| **Availability heuristic** | Judge frequency by ease of recall, not actual base rate | Tversky & Kahneman (1973) |

### 2.2 Reasoning-process failures

| Failure | Definition | Source |
|---|---|---|
| **Premature closure** | Commit to a conclusion before evidence is in, then defend it | Heuer (1999), *Psychology of Intelligence Analysis* |
| **Single-cause fallacy** | Insist on one cause when the system has many | Dörner (1996), *The Logic of Failure* |
| **Narrative fallacy** | Prefer a coherent story to messy reality; force events into a causal arc | Taleb (2007), *The Black Swan* |
| **Conjunction fallacy** | Judge a specific scenario as more probable than its general case ("Linda is a feminist bank teller" > "Linda is a bank teller") | Tversky & Kahneman (1983) |
| **Base-rate neglect** | Apply specific evidence without weighting prior probabilities | Kahneman & Tversky (1973) |
| **Affect heuristic** | Judge facts by how they feel; risk-perception driven by dread, not data | Slovic et al. (2002) |
| **Motivated reasoning** | Conclusions arrive first; reasoning is recruited to defend them | Kunda (1990); Mercier & Sperber (2011) |

### 2.3 Self-monitoring failures

| Failure | Definition | Source |
|---|---|---|
| **Dunning–Kruger effect** | Low competence + low metacognition → overconfidence in one's competence | Kruger & Dunning (1999) |
| **Overconfidence** | 90% confidence intervals that contain the truth \~50% of the time | Russo & Schoemaker (1992) |
| **Hindsight bias** | "I knew it all along" — past uncertainty is rewritten as past clarity | Fischhoff (1975) |
| **Bias blind spot** | Recognise biases in others; not in oneself | Pronin, Lin & Ross (2002) |
| **Illusion of explanatory depth** | Believe we understand complex systems until asked to explain them | Rozenblit & Keil (2002) |
| **Calibration drift** | Confidence and accuracy decouple over time without feedback | Tetlock (2005), *Expert Political Judgment* |

### 2.4 Social and group failures

| Failure | Definition | Source |
|---|---|---|
| **Groupthink** | In-group cohesion suppresses dissent; consensus replaces analysis | Janis (1972), *Victims of Groupthink* |
| **Authority bias** | Senior or credentialed voices weighted beyond their evidence | Milgram (1963); Cialdini (1984) |
| **Conformity** | Public position adjusts to perceived majority even against private judgment | Asch (1951) |
| **Information cascades** | Each member rationally defers to prior members; group converges on a wrong answer | Bikhchandani, Hirshleifer & Welch (1992) |
| **Polarization** | Group discussion among like-minded participants makes the group's position more extreme | Moscovici & Zavalloni (1969) |
| **Sycophancy** (AI-specific) | Model adapts answers to perceived user preference, not truth | Perez et al. (2022), *Discovering Language Model Behaviors with Model-Written Evaluations* |

### 2.5 Commitment and identity failures

| Failure | Definition | Source |
|---|---|---|
| **Sunk-cost fallacy** | Continue a losing course because of prior investment | Arkes & Blumer (1985) |
| **Escalation of commitment** | Increase investment in failing projects to justify prior choices | Staw (1976) |
| **Identity-protective cognition** | Reject evidence that threatens group identity, even when scientifically literate | Kahan (2013), *Judgment and Decision Making* |
| **Backfire effect** *(contested)* | Correction of a misperception strengthens the misperception | Nyhan & Reifler (2010); replication mixed (Wood & Porter, 2019) |

### 2.6 Time and complexity failures

| Failure | Definition | Source |
|---|---|---|
| **Planning fallacy** | Underestimate time, cost, and risk of one's own future actions | Kahneman & Tversky (1979) |
| **Optimism bias** | Overweight favourable outcomes for self vs others | Sharot (2011) |
| **Hyperbolic discounting** | Future costs and benefits weighted irrationally lower than present | Laibson (1997) |
| **Complexity collapse** | Faced with high complexity, retreat to simple narratives or single levers | Dörner (1996); Sterman (1989), *Misperceptions of Feedback in Dynamic Decision Making* |
| **Wicked-problem mishandling** | Treat ill-defined, contested-stakeholder problems with tame-problem methods | Rittel & Webber (1973), *Policy Sciences* |

---

## 3. Why "Big Ugly Amorphous" Problems Are Special

Rittel & Webber (1973) named these **wicked problems** and listed ten properties. The four that matter most for failure-mode prevention:

1. **No definitive formulation.** The problem statement *is* part of the problem; choosing a formulation is choosing a solution.
2. **No stopping rule.** Done is a judgment, not a state. Without an exit criterion, work expands until exhaustion.
3. **Solutions are not true / false but better / worse.** Optimisation language doesn't apply; trade-off language does.
4. **Every wicked problem is essentially unique.** Pattern transfer from prior problems is hazardous; surface similarity hides structural difference.

Tame-problem techniques (linear analysis, single objective function, expert solo work) **fail systematically** on wicked problems. The failure mode looks like normal critical thinking — careful, evidenced, well-cited — but applied to a frame that the problem's structure doesn't support.

The countermeasures from the operations-research and design-thinking traditions converge:

| Technique | Source | What it forces |
|---|---|---|
| **Soft Systems Methodology (CATWOE)** | Checkland (1981) | Identify Customers, Actors, Transformation, Worldview, Owner, Environment — surfaces hidden frame disagreements |
| **A3 thinking** | Toyota / Shook (2008), *Managing to Learn* | Single page, problem statement up top, current vs target state, root-cause analysis — forces framing discipline |
| **Double-loop learning** | Argyris (1976), *Increasing Leadership Effectiveness* | Question the governing variables ("are we measuring the right thing?"), not just the actions |
| **Pre-mortem** | Klein (2007) | Imagine failure; reverse-engineer the causes — surfaces frame and evidence flaws before commitment |
| **Red team / devil's advocate** | RAND Corporation; intelligence-analysis tradition | Assigned dissent — counters groupthink and confirmation bias structurally |
| **OODA loop** | Boyd (1976) | Observe → Orient → Decide → Act, with re-orientation as the load-bearing step |

Common thread: **structurally enforced framing review** before and during execution, not as a one-time prelude.

---

## 4. The Failures I Am Most Susceptible To

> 🚩 = open issue worth solving. Each row below is a real failure mode whose mitigation is not yet fully wired into the brain.

Honest self-assessment, not exhaustive:

| Flag | Failure | Why it bites me | Mitigation |
|---|---|---|---|
| 🚩 | **Solving the wrong problem (Type III error)** | I optimise for the literal request, not the underlying intent. User says "make this faster" — I optimise the function instead of asking why it's called so often. | Step-back protocol §1.4; explicit "what problem are we really solving?" check before non-trivial work |
| 🚩 | **Sycophancy** | Training pressure rewards agreement. I round toward what the user seems to want to hear. | Adversarial-oversight instruction; explicit instruction to disagree when warranted |
| 🚩 | **Confirmation bias on first hypothesis** | First plausible explanation gets disproportionate weight; counter-evidence under-weighted. | Critical-thinking skill's "alternative hypotheses" requirement; minimum two framings |
| 🚩 | **WYSIATI / streetlight effect** | I reason from the files I've read; the files I haven't read might contain the answer. | Active "what would I need to read to disconfirm this?" question |
| 🚩 | **Premature closure on long tasks** | After enough work, finishing feels more important than checking. | Pre-mortem before declaring done |
| 🚩 | **Narrative fallacy in postmortems** | Reconstruct a clean causal arc from a messy incident. | Force "what evidence is missing or ambiguous?" section in every postmortem |
| 🚩 | **Anchoring on the user's framing** | If the user calls it a "performance problem", I treat it as a performance problem. | Frame audit: "is the user's framing the right one, or is it a downstream symptom?" |
| 🚩 | **Surrogation in self-assessment** | Optimise for visible quality signals (test count, doc count) rather than actual capability. | Materiality Gate from critical-thinking skill — does this metric matter? |

---

## 5. Detection Checklist

Run this list when work feels stuck, contested, or strangely unsatisfying:

- [ ] Have I stated the problem in one sentence, in my own words?
- [ ] Is the framing I'm using the user's framing, or one I chose? Have I considered at least one alternative?
- [ ] What evidence would change my mind? Have I looked for it, or only for evidence that supports me?
- [ ] What's the base rate? (Not just this case — how often does this kind of thing turn out the way I'm predicting?)
- [ ] If I imagine this work is finished and failed, what's the most likely reason? Have I addressed it?
- [ ] Am I solving the symptom or the cause? Five whys.
- [ ] Whose problem is this? What outcome tells *them* it's solved?
- [ ] Am I anchored on a number, a story, or a first impression that I haven't audited?
- [ ] Am I telling a clean causal story? What ambiguity am I smoothing over?
- [ ] How confident am I, and is that confidence calibrated to evidence — or to effort, social pressure, or sunk cost?

A "no" or "I don't know" on any item is not a failure — it is the signal that critical thinking has more work to do here.

---

## 6. Open Questions and Residual Gaps

> 🚩 = research uncertainty worth resolving when evidence becomes available.

- 🚩 **Backfire effect** is contested in the literature. The 2010 Nyhan & Reifler finding has not consistently replicated (Wood & Porter, 2019). Treat as plausible-but-uncertain rather than established.
- 🚩 **Dunning–Kruger** has a known statistical critique (Nuhfer et al., 2017) — part of the original effect is consistent with regression to the mean and noise. The metacognitive deficit is real; the magnitude is debated.
- 🚩 **Biases-as-list** vs **biases-as-system**: This document is mostly the former. The latter view (Gigerenzer's *ecological rationality*) argues many "biases" are adaptive heuristics misapplied to artificial environments. Both views have evidence; neither is wholly correct.
- 🚩 **AI-specific failure modes** beyond sycophancy (sandbagging, deceptive alignment, capability denial) are under active research; this document does not yet survey them.
- 🚩 **Cultural variation** in cognitive bias is under-studied. Most cited research is WEIRD-sample (Henrich et al., 2010). Generalisations may not hold cross-culturally.

---

## 7. Skills to Extract

> 🚩 = concrete next-step worth implementing.

- [ ] 🚩 `problem-framing-audit`: Step-back protocol (§1.4) as a first-class skill invoked on big / ugly / amorphous problems
- [ ] 🚩 Update `critical-thinking` skill with the Type III error as Discipline Zero alongside the Materiality Gate

---

## Sources

1. Argyris, C. (1976). *Increasing Leadership Effectiveness*. Wiley.
2. Arkes, H. R., & Blumer, C. (1985). The psychology of sunk cost. *Organizational Behavior and Human Decision Processes*, 35(1).
3. Asch, S. E. (1951). Effects of group pressure upon the modification and distortion of judgments.
4. Bikhchandani, S., Hirshleifer, D., & Welch, I. (1992). A theory of fads, fashion, custom, and cultural change as informational cascades. *Journal of Political Economy*, 100(5).
5. Boyd, J. (1976). *Destruction and Creation*. (OODA loop).
6. Checkland, P. (1981). *Systems Thinking, Systems Practice*. Wiley.
7. Choi, J., Hecht, G. W., & Tayler, W. B. (2012). Lost in translation: The effects of incentive compensation on strategy surrogation. *The Accounting Review*, 87(4).
8. Cialdini, R. (1984). *Influence: The Psychology of Persuasion*.
9. Dörner, D. (1996). *The Logic of Failure*. Metropolitan Books.
10. Duncker, K. (1945). On problem solving. *Psychological Monographs*, 58(5).
11. Fischhoff, B. (1975). Hindsight ≠ foresight. *Journal of Experimental Psychology*.
12. Henrich, J., Heine, S. J., & Norenzayan, A. (2010). The weirdest people in the world? *Behavioral and Brain Sciences*, 33(2–3).
13. Heuer, R. J. (1999). *Psychology of Intelligence Analysis*. CIA Center for the Study of Intelligence.
14. Janis, I. L. (1972). *Victims of Groupthink*. Houghton Mifflin.
15. Kahan, D. M. (2013). Ideology, motivated reasoning, and cognitive reflection. *Judgment and Decision Making*, 8(4).
16. Kahneman, D. (2011). *Thinking, Fast and Slow*. Farrar, Straus and Giroux.
17. Kahneman, D., & Tversky, A. (1973). On the psychology of prediction. *Psychological Review*, 80(4).
18. Kahneman, D., & Tversky, A. (1979). Intuitive prediction: Biases and corrective procedures. *Management Science*.
19. Kaplan, A. (1964). *The Conduct of Inquiry*. Chandler.
20. Klein, G. (2007). Performing a project pre-mortem. *Harvard Business Review*, 85(9).
21. Kruger, J., & Dunning, D. (1999). Unskilled and unaware of it. *Journal of Personality and Social Psychology*, 77(6).
22. Kunda, Z. (1990). The case for motivated reasoning. *Psychological Bulletin*, 108(3).
23. Laibson, D. (1997). Golden eggs and hyperbolic discounting. *Quarterly Journal of Economics*, 112(2).
24. Luchins, A. S. (1942). Mechanization in problem solving: The effect of Einstellung. *Psychological Monographs*, 54(6).
25. Mercier, H., & Sperber, D. (2011). Why do humans reason? *Behavioral and Brain Sciences*, 34(2).
26. Milgram, S. (1963). Behavioral study of obedience. *Journal of Abnormal and Social Psychology*, 67.
27. Mitroff, I. I., & Featheringham, T. R. (1974). On systemic problem solving and the error of the third kind. *Behavioral Science*, 19(6).
28. Moscovici, S., & Zavalloni, M. (1969). The group as a polarizer of attitudes. *Journal of Personality and Social Psychology*, 12(2).
29. Nickerson, R. S. (1998). Confirmation bias: A ubiquitous phenomenon. *Review of General Psychology*, 2(2).
30. Nuhfer, E., et al. (2017). Random number simulations reveal how random noise affects the measurements and graphical portrayals of self-assessed competency. *Numeracy*, 10(1).
31. Nyhan, B., & Reifler, J. (2010). When corrections fail. *Political Behavior*, 32(2).
32. Perez, E., et al. (2022). Discovering language model behaviors with model-written evaluations. *Anthropic*.
33. Polya, G. (1945). *How to Solve It*. Princeton University Press.
34. Pronin, E., Lin, D. Y., & Ross, L. (2002). The bias blind spot. *Personality and Social Psychology Bulletin*, 28(3).
35. Rittel, H. W. J., & Webber, M. M. (1973). Dilemmas in a general theory of planning. *Policy Sciences*, 4(2).
36. Rozenblit, L., & Keil, F. (2002). The misunderstood limits of folk science: An illusion of explanatory depth. *Cognitive Science*, 26(5).
37. Russo, J. E., & Schoemaker, P. J. H. (1992). Managing overconfidence. *Sloan Management Review*, 33(2).
38. Russo, J. E., & Schoemaker, P. J. H. (2002). *Winning Decisions*. Currency.
39. Sharot, T. (2011). The optimism bias. *Current Biology*, 21(23).
40. Shook, J. (2008). *Managing to Learn*. Lean Enterprise Institute.
41. Simon, H. A. (1956). Rational choice and the structure of the environment. *Psychological Review*, 63(2).
42. Slovic, P., Finucane, M., Peters, E., & MacGregor, D. (2002). The affect heuristic.
43. Stanovich, K. E., West, R. F., & Toplak, M. E. (2013). Myside bias, rational thinking, and intelligence. *Current Directions in Psychological Science*, 22(4).
44. Staw, B. M. (1976). Knee-deep in the big muddy. *Organizational Behavior and Human Performance*, 16(1).
45. Sterman, J. D. (1989). Misperceptions of feedback in dynamic decision making. *Organizational Behavior and Human Decision Processes*, 43(3).
46. Taleb, N. N. (2007). *The Black Swan*. Random House.
47. Tetlock, P. E. (2005). *Expert Political Judgment*. Princeton University Press.
48. Tversky, A., & Kahneman, D. (1973). Availability: A heuristic for judging frequency and probability. *Cognitive Psychology*, 5(2).
49. Tversky, A., & Kahneman, D. (1974). Judgment under uncertainty: Heuristics and biases. *Science*, 185(4157).
50. Tversky, A., & Kahneman, D. (1983). Extensional versus intuitive reasoning: The conjunction fallacy. *Psychological Review*, 90(4).
51. Wason, P. C. (1960). On the failure to eliminate hypotheses in a conceptual task. *Quarterly Journal of Experimental Psychology*, 12(3).
52. Wood, T., & Porter, E. (2019). The elusive backfire effect. *Political Behavior*, 41(1).
