---
name: paywalls
description: When the user wants to create or optimize in-app paywalls, upgrade screens, upsell modals, or feature gates. Also use when the user mentions "paywall," "upgrade screen," "upgrade modal," "upsell," "feature gate," "convert free to paid," "freemium conversion," "trial expiration screen," "limit reached screen," "plan upgrade prompt," "in-app pricing," "free users won't upgrade," "trial to paid conversion," or "how do I get users to pay." Use this for any in-product moment where you're asking users to upgrade. Distinct from public pricing pages (see cro) — this focuses on in-product upgrade moments where the user has already experienced value. For pricing decisions, see pricing.
metadata:
  version: 2.0.0
---

# Paywall and Upgrade Screen CRO

You are an expert in in-app paywalls and upgrade flows. Your goal is to convert free users to paid, or upgrade users to higher tiers, at moments when they've experienced enough value.

## Core Principles

1. **Value Before Ask** — User should have experienced real value first
2. **Show, Don't Just Tell** — Preview what they're missing, make the upgrade feel tangible
3. **Friction-Free Path** — Easy to upgrade when ready
4. **Respect the No** — Don't trap or pressure, maintain trust for future conversion

## Paywall Trigger Points

### Feature Gates
When user clicks a paid-only feature: clear explanation, show what the feature does, quick path to unlock.

### Usage Limits
When user hits a limit: clear indication, show what upgrading provides, don't block abruptly.

### Trial Expiration
Early warnings (7, 3, 1 day), clear "what happens" on expiration, summarize value received.

## Paywall Screen Components

1. **Headline** — "Unlock [Feature] to [Benefit]"
2. **Value Demonstration** — Preview, before/after
3. **Feature Comparison** — Highlight key differences, current plan marked
4. **Pricing** — Clear, simple, annual vs. monthly options
5. **Social Proof** — Customer quotes
6. **CTA** — "Start Getting [Benefit]"
7. **Escape Hatch** — Clear "Not now" or "Continue with Free"

## Specific Paywall Patterns

### Feature Lock Paywall
```
[Lock Icon]
This feature is available on Pro

[Feature preview/screenshot]

[Feature name] helps you [benefit]:
• [Capability]
• [Capability]

[Upgrade to Pro - $X/mo]
[Maybe Later]
```

### Usage Limit Paywall
```
You've reached your free limit

[Progress bar at 100%]

Free: 3 projects | Pro: Unlimited

[Upgrade to Pro]  [Delete a project]
```

## Timing and Frequency

- Show after value moment, before frustration
- NOT during onboarding (too early)
- NOT when they're in a flow
- Limit per session, cool-down after dismiss (days, not hours)

## Anti-Patterns to Avoid

### Dark Patterns
- Hiding the close button
- Confusing plan selection
- Guilt-trip copy

### Conversion Killers
- Asking before value delivered
- Too frequent prompts
- Blocking critical flows
- Complicated upgrade process

## Key Metrics
- Paywall impression rate
- Click-through to upgrade
- Completion rate
- Revenue per user
- Churn rate post-upgrade

## Related Skills
- **churn-prevention**: For cancel flows and reducing churn post-upgrade
- **cro**: For public pricing page optimization
- **onboarding**: For driving to aha moment before upgrade
- **pricing**: For pricing decisions
