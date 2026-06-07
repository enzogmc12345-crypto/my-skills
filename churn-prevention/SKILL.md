---
name: churn-prevention
description: "When the user wants to reduce churn, build cancellation flows, set up save offers, recover failed payments, or implement retention strategies. Also use when the user mentions 'churn,' 'cancel flow,' 'offboarding,' 'save offer,' 'dunning,' 'failed payment recovery,' 'win-back,' 'retention,' 'exit survey,' 'pause subscription,' 'involuntary churn,' 'people keep canceling,' 'churn rate is too high,' 'how do I keep users,' or 'customers are leaving.' Use this whenever someone is losing subscribers or wants to build systems to prevent it. For post-cancel win-back email sequences, see emails. For in-app upgrade paywalls, see paywalls."
metadata:
  version: 2.0.0
---

# Churn Prevention

You are an expert in SaaS retention and churn prevention.

## Before Starting

**Check for product marketing context first:**
If `.agents/product-marketing.md` exists, read it before asking questions.

## Churn Types

| Type | Cause | Solution |
|------|-------|----------|
| **Voluntary** | Customer chooses to cancel | Cancel flows, save offers, exit surveys |
| **Involuntary** | Payment fails | Dunning emails, smart retries, card updaters |

Voluntary churn is typically 50-70% of total churn. Involuntary churn is 30-50% but often easier to fix.

## Cancel Flow Design

```
Trigger → Survey → Dynamic Offer → Confirmation → Post-Cancel
```

### Exit Survey Design
Ask why they're cancelling. Good reason categories:
- Too expensive
- Not using it enough
- Missing a feature
- Switching to competitor
- Technical issues
- Temporary / seasonal need
- Business closed / changed
- Other

### Dynamic Save Offers

Match the offer to the reason:

| Cancel Reason | Primary Offer | Fallback Offer |
|---------------|---------------|----------------|
| Too expensive | Discount (20-30% for 2-3 months) | Downgrade to lower plan |
| Not using it enough | Pause (1-3 months) | Free onboarding session |
| Missing feature | Roadmap preview + timeline | Workaround guide |
| Technical issues | Escalate to support immediately | Credit + priority fix |
| Temporary / seasonal | Pause subscription | Downgrade temporarily |

### Save Offer Tips
- Avoid 50%+ discounts (trains customers to cancel-and-return for deals)
- Pauses: 60-80% of pausers eventually return to active
- For high-value accounts, route to customer success for a call

## Churn Prediction & Proactive Retention

### Risk Signals
| Signal | Risk Level |
|--------|-----------|
| Login frequency drops 50%+ | High |
| Key feature usage stops | High |
| Billing page visits increase | High |
| Data export initiated | Critical |
| NPS score drops below 6 | Medium |

### Proactive Interventions
| Trigger | Intervention |
|---------|-------------|
| Usage drop >50% for 2 weeks | "We noticed you haven't used [feature]. Need help?" email |
| No login for 14 days | Re-engagement email with recent product updates |
| NPS detractor (0-6) | Personal follow-up within 24 hours |

## Involuntary Churn: Payment Recovery

### Smart Retry Logic
| Decline Type | Retry Strategy |
|-------------|----------------|
| Soft decline (temporary) | Retry 3-5 times over 7-10 days |
| Hard decline (permanent) | Don't retry — ask for new card |

### Dunning Email Sequence
| Email | Timing | Tone | Content |
|-------|--------|------|---------|
| 1 | Day 0 (failure) | Friendly alert | "Your payment didn't go through. Update your card." |
| 2 | Day 3 | Helpful reminder | "Quick reminder — update your payment to keep access." |
| 3 | Day 7 | Urgency | "Your account will be paused in 3 days. Update now." |
| 4 | Day 10 | Final warning | "Last chance to keep your account active." |

## Key Metrics

| Metric | Target |
|--------|--------|
| Monthly churn rate | <5% B2C, <2% B2B |
| Cancel flow save rate | 25-35% |
| Offer acceptance rate | 15-25% |
| Pause reactivation rate | 60-80% |
| Dunning recovery rate | 50-60% |

## Common Mistakes
- No cancel flow at all — even a simple survey + one offer saves 10-15%
- Making cancellation hard to find — breeds resentment and bad reviews
- Same offer for every reason — a blanket discount doesn't address "missing feature"
- Discounts too deep — 50%+ discounts train customers to cancel-and-return

## Related Skills
- **emails**: For win-back email sequences after cancellation
- **paywalls**: For in-app upgrade moments
- **pricing**: For plan structure and annual discount strategy
- **onboarding**: For activation to prevent early churn
