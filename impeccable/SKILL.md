---
name: impeccable
description: "Create distinctive, production-grade frontend interfaces with high design quality. Generates creative, polished code that avoids generic AI aesthetics. Use when the user asks to build web components, pages, artifacts, posters, or applications, or when any design skill requires project context. Call with 'craft' to run the full shape-then-build flow, or 'teach' for design context setup."
argument-hint: "[craft|teach]"
user-invocable: true
license: Apache 2.0. Based on Anthropic's frontend-design skill. See NOTICE.md for attribution.
---

This skill guides creation of distinctive, production-grade frontend interfaces that avoid generic "AI slop" aesthetics. Implement real working code with exceptional attention to aesthetic details and creative choices.

## Context Gathering Protocol

Design skills produce generic output without project context. You MUST have confirmed design context before doing any design work.

**Required context** (every design skill needs at minimum):
- **Target audience**: Who uses this product and in what context?
- **Use cases**: What jobs are they trying to get done?
- **Brand personality/tone**: How should the interface feel?

**CRITICAL**: You cannot infer this context by reading the codebase. Code tells you what was built, not who it's for or what it should feel like.

**Gathering order:**
1. **Check current instructions (instant)**: If your loaded instructions already contain a **Design Context** section, proceed immediately.
2. **Check .impeccable.md (fast)**: If not in instructions, read `.impeccable.md` from the project root.
3. **Run impeccable teach (REQUIRED)**: If neither source has context, you MUST run {{command_prefix}}impeccable teach NOW.

---

## Design Direction

Commit to a BOLD aesthetic direction. Then implement working code that is:
- Production-grade and functional
- Visually striking and memorable
- Cohesive with a clear aesthetic point-of-view
- Meticulously refined in every detail

## Frontend Aesthetics Guidelines

### Typography

Choose fonts that are beautiful, unique, and interesting. Pair a distinctive display font with a refined body font.

Font selection procedure:
1. Identify 3 brand-voice words
2. List 3 fonts you'd normally reach for — then REJECT them if they appear in the overused list
3. Browse font catalogs for something that matches the brand as a physical object

Banned fonts (overused AI defaults): Fraunces, Newsreader, Lora, Crimson, Playfair Display, Cormorant, Syne, IBM Plex Mono, IBM Plex Sans, Space Mono, Space Grotesk, Inter, DM Sans, DM Serif Display, Outfit, Plus Jakarta Sans, Instrument Sans, Instrument Serif. **Syne is banned in particular — most overused "distinctive" display font.**

### Color & Theme

- Use OKLCH, not HSL. Perceptually uniform.
- Tint neutrals toward your brand hue (even chroma 0.005–0.01 is perceptible).
- 60-30-10 rule: 60% neutral/surface, 30% secondary text/borders, 10% accent.
- Theme (light vs dark) derived from audience and viewing context, not default.

Color rules:
- DO NOT use gray text on colored backgrounds.
- DO NOT use pure black (#000) or pure white (#fff).
- DO NOT use the AI color palette: cyan-on-dark, purple-to-blue gradients, neon accents.
- DO NOT default to dark mode with glowing accents.

### Layout & Space

- Use a 4pt spacing scale with semantic token names.
- Use `gap` instead of margins for sibling spacing.
- Self-adjusting grid: `grid-template-columns: repeat(auto-fit, minmax(280px, 1fr))`.

Spatial rules:
- DO NOT wrap everything in cards.
- DO NOT nest cards inside cards.
- DO NOT use identical card grids.
- DO NOT center everything.

### Absolute Bans

**BAN 1: Side-stripe borders** — `border-left:` or `border-right:` with width > 1px on cards/list items/callouts/alerts. Rewrite with different structure entirely.

**BAN 2: Gradient text** — `background-clip: text` combined with any gradient background. Use solid color for text instead.

### Motion

- Use motion to convey state changes: entrances, exits, feedback.
- Use exponential easing (ease-out-quart/quint/expo) for natural deceleration.
- DO NOT animate layout properties (width, height, padding, margin). Transform and opacity only.
- DO NOT use bounce or elastic easing.

## The AI Slop Test

If you showed this interface to someone and said "AI made this," would they believe you immediately? If yes, that's the problem.

Review the DON'T guidelines. They are the fingerprints of AI-generated work.

---

## Craft Mode

If invoked with "craft": follow the craft flow (shape-then-build with visual iteration).

## Teach Mode

If invoked with "teach": gather design context for the project.

1. **Explore the codebase** — scan README, config files, existing components, brand assets, design tokens.
2. **Ask UX-focused questions** — Users & Purpose, Brand & Personality, Aesthetic Preferences, Accessibility.
3. **Write Design Context** to `.impeccable.md` in the project root.
