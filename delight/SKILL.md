---
name: delight
description: "Add moments of joy, personality, and unexpected touches that make interfaces memorable and enjoyable to use. Elevates functional to delightful. Use when the user asks to add polish, personality, animations, micro-interactions, delight, or make an interface feel fun or memorable."
argument-hint: "[target]"
user-invocable: true
---

Identify opportunities to add moments of joy, personality, and unexpected polish that transform functional interfaces into delightful experiences.

## MANDATORY PREPARATION

Invoke {{command_prefix}}impeccable - it contains design principles, anti-patterns, and the Context Gathering Protocol. Follow the protocol before proceeding. Additionally gather: what is appropriate for the domain.

## Assess Delight Opportunities

1. Find natural delight moments: success states, empty states, loading states, achievements, interactions, errors, easter eggs.
2. Understand the context: brand personality, audience, emotional context, appropriateness.
3. Define delight strategy: Subtle sophistication, Playful personality, Helpful surprises, Sensory richness.

CRITICAL: Delight should enhance usability, never obscure it.

## Delight Principles

- Delight moments should be quick (< 1 second). Never delay core functionality.
- Hide delightful details for users to discover.
- Match delight to emotional moment. Respect the user's state.
- Vary responses so delight remains fresh with repeated use.

## Delight Techniques

Button press: transform: translateY(2px) on :active. transform: translateY(-2px) with ease-out-quart on :hover.

Copy personality: Write messages specific to what your product actually does. Avoid AI-slop cliches like "Herding pixels", "Teaching robots to dance".

Loading states: Product-specific messages, not generic filler.

Easter Eggs: Konami code unlocks, hidden keyboard shortcuts, console messages for developers.

## NEVER

- Delay core functionality for delight
- Force users through delightful moments
- Use delight to hide poor UX
- Overdo it (less is more)
- Ignore accessibility
- Make every interaction delightful
- Sacrifice performance for delight
