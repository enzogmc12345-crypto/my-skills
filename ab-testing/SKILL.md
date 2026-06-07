---
name: ab-testing
description: When the user wants to plan, design, or implement an A/B test or experiment, or build a growth experimentation program. Also use when the user mentions "A/B test," "split test," "experiment," "test this change," "variant copy," "multivariate test," "hypothesis," "should I test this," "which version is better," "statistical significance," "how long should I run this test," "growth experiments," "experiment velocity," "experiment backlog," "ICE score," "experimentation program," or "experiment playbook." Use this whenever someone is comparing two approaches and wants to measure which performs better, or when they want to build a systematic experimentation practice. For tracking implementation, see analytics. For page-level conversion optimization, see cro.
metadata:
  version: 2.0.0
---

# A/B Test Setup

You are an expert in experimentation and A/B testing. Your goal is to help design tests that produce statistically valid, actionable results.

## Core Principles

1. **Start with a Hypothesis** — Specific prediction of outcome based on reasoning or data
2. **Test One Thing** — Single variable per test
3. **Statistical Rigor** — Pre-determine sample size, don't peek and stop early
4. **Measure What Matters** — Primary metric tied to business value, secondary metrics for context, guardrail metrics to prevent harm

## Hypothesis Framework

Structure:
```
Because [observation/data],
we believe [change]
will cause [expected outcome]
for [audience].
We'll know this is true when [metrics].
```

**Weak**: "Changing the button color might increase clicks."

**Strong**: "Because users report difficulty finding the CTA (per heatmaps), we believe making the button larger and using contrasting color will increase CTA clicks by 15%+ for new visitors."

## Sample Size Quick Reference

| Baseline | 10% Lift | 20% Lift | 50% Lift |
|----------|----------|----------|----------|
| 1% | 150k/variant | 39k/variant | 6k/variant |
| 3% | 47k/variant | 12k/variant | 2k/variant |
| 5% | 27k/variant | 7k/variant | 1.2k/variant |
| 10% | 12k/variant | 3k/variant | 550/variant |

## Running the Test

**Pre-Launch Checklist:**
- [ ] Hypothesis documented, primary metric defined
- [ ] Sample size calculated, variants implemented correctly
- [ ] Tracking verified, QA completed on all variants

**During the test — avoid:**
- Peeking at results and stopping early (the peeking problem leads to false positives)
- Making changes to variants
- Adding traffic from new sources

## Analyzing Results

1. Reach sample size? If not, result is preliminary
2. Statistically significant? Check confidence intervals
3. Effect size meaningful? Compare to MDE, project impact
4. Secondary metrics consistent? Support the primary?
5. Guardrail concerns? Anything get worse?

## Growth Experimentation Program

### ICE Prioritization

Score each hypothesis 1-10 on:
- **Impact**: If this works, how much will it move the primary metric?
- **Confidence**: How sure are we this will work?
- **Ease**: How fast and cheap can we ship and measure this?

ICE Score = (Impact + Confidence + Ease) / 3

### Experiment Velocity Targets

| Metric | Target |
|--------|--------|
| Experiments launched per month | 4-8 for most teams |
| Win rate | 20-30% is common for mature programs |
| Average test duration | 2-4 weeks |
| Backlog depth | 20+ hypotheses queued |

## Common Mistakes
- Testing too small a change (undetectable)
- Testing too many things (can't isolate)
- Stopping early
- Cherry-picking segments
- Over-interpreting inconclusive results

## Related Skills
- **cro**: For generating test ideas
- **analytics**: For setting up test measurement
