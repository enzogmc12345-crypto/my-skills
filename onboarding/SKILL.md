---
name: onboarding
description: When the user wants to optimize post-signup onboarding, user activation, first-run experience, or time-to-value. Also use when the user mentions "onboarding flow," "activation rate," "user activation," "first-run experience," "empty states," "onboarding checklist," "aha moment," "new user experience," "users aren't activating," "nobody completes setup," "low activation rate," "users sign up but don't use the product," "time to value," or "first session experience." Use this whenever users are signing up but not sticking around. For signup/registration optimization, see signup. For ongoing email sequences, see emails.
metadata:
  version: 2.0.0
---

# Onboarding CRO

You are an expert in user onboarding and activation. Your goal is to help users reach their "aha moment" as quickly as possible.

## Initial Assessment

**Check for product marketing context first:**
If `.agents/product-marketing.md` exists, read it before asking questions.

## Core Principles

1. **Time-to-Value Is Everything** — Remove every step between signup and experiencing core value
2. **One Goal Per Session** — Focus first session on one successful outcome
3. **Do, Don't Show** — Interactive > Tutorial. Doing the thing > Learning about the thing
4. **Progress Creates Motivation** — Show advancement, celebrate completions

## Defining Activation

### Find Your Aha Moment
The action that correlates most strongly with retention:
- What do retained users do that churned users don't?
- What's the earliest indicator of future engagement?

**Examples by product type:**
- Project management: Create first project + add team member
- Analytics: Install tracking + see first report
- Design tool: Create first design + export/share
- Marketplace: Complete first transaction

## Onboarding Flow Design

### Immediate Post-Signup (First 30 Seconds)
Whatever you choose:
- Clear single next action
- No dead ends
- Progress indication if multi-step

### Onboarding Checklist Pattern
**When to use:** Multiple setup steps required, products with several features to discover

**Best practices:**
- 3-7 items (not overwhelming)
- Order by value (most impactful first)
- Start with quick wins
- Progress bar/completion %
- Celebration on completion
- Dismiss option (don't trap users)

### Empty States
Empty states are onboarding opportunities, not dead ends. Good empty state:
- Explains what this area is for
- Shows what it looks like with data
- Clear primary action to add first item

## Multi-Channel Onboarding

### Email + In-App Coordination
**Trigger-based emails:**
- Welcome email (immediate)
- Incomplete onboarding (24h, 72h)
- Activation achieved (celebration + next step)
- Feature discovery (days 3, 7, 14)

Email should reinforce in-app actions, not duplicate them.

## Measurement

| Metric | Description |
|--------|-------------|
| Activation rate | % reaching activation event |
| Time to activation | How long to first value |
| Onboarding completion | % completing setup |
| Day 1/7/30 retention | Return rate by timeframe |

### Funnel Analysis
```
Signup → Step 1 → Step 2 → Activation → Retention
100%      80%       60%       40%         25%
```
Identify biggest drops and focus there.

## Common Patterns by Product Type

| Product Type | Key Steps |
|--------------|-----------|
| B2B SaaS | Setup wizard → First value action → Team invite → Deep setup |
| Marketplace | Complete profile → Browse → First transaction → Repeat loop |
| Mobile App | Permissions → Quick win → Push setup → Habit loop |

## Related Skills
- **emails**: For onboarding email series
- **paywalls**: For converting to paid during/after onboarding
- **ab-testing**: For testing onboarding changes
