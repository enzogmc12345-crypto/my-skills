---
name: stitch-design-taste
description: Semantic Design System Skill for Google Stitch. Generates agent-friendly DESIGN.md files that enforce premium, anti-generic UI standards -- strict typography, calibrated color, asymmetric layouts, perpetual micro-motion, and hardware-accelerated performance.
---

# Stitch Design Taste -- Semantic Design System Skill

## Overview
This skill generates DESIGN.md files optimized for Google Stitch screen generation. It translates battle-tested anti-slop frontend engineering directives into Stitch native semantic design language.

The generated DESIGN.md serves as the single source of truth for prompting Stitch to generate new screens with premium, non-generic design language.

## Prerequisites
- Access to Google Stitch via labs.google.com/stitch
- Optionally: Stitch MCP Server for programmatic integration

## The Goal
Generate a DESIGN.md file encoding:
1. Visual atmosphere -- mood, density, and design philosophy
2. Color calibration -- neutrals, accents, banned patterns with hex codes
3. Typographic architecture -- font stacks, scale hierarchy, anti-patterns
4. Component behaviors -- buttons, cards, inputs with interaction states
5. Layout principles -- grid systems, spacing philosophy, responsive strategy
6. Motion philosophy -- animation engine specs, spring physics, perpetual micro-interactions
7. Anti-patterns -- explicit list of banned AI design cliches

## Analysis & Synthesis Instructions

### 1. Define the Atmosphere
- Density: "Art Gallery Airy" (1-3) -> "Daily App Balanced" (4-7) -> "Cockpit Dense" (8-10)
- Variance: "Predictable Symmetric" (1-3) -> "Offset Asymmetric" (4-7) -> "Artsy Chaotic" (8-10)
- Motion: "Static Restrained" (1-3) -> "Fluid CSS" (4-7) -> "Cinematic Choreography" (8-10)

Default baseline: Variance 8, Motion 6, Density 4.

### 2. Map the Color Palette
For each color: Descriptive Name + Hex Code + Functional Role.

Mandatory constraints:
- Maximum 1 accent color. Saturation below 80%
- "AI Purple/Blue Neon" strictly BANNED
- Never use pure black (#000000) -- use Off-Black, Zinc-950, or Charcoal

### 3. Establish Typography Rules
- Inter is BANNED for premium/creative contexts. Use Geist, Outfit, Cabinet Grotesk, or Satoshi
- Serif fonts banned in dashboards/software UIs
- High-Density Override: When density exceeds 7, all numbers must use Monospace

### 4. Define the Hero Section
- Inline Image Typography: embed small contextual photos between words in headline
- No Overlapping: text must never overlap images or other text
- No Filler Text: "Scroll to explore", scroll arrows, bouncing chevrons are BANNED
- Asymmetric Structure: Centered Hero layouts BANNED when variance exceeds 4
- CTA Restraint: Maximum one primary CTA

### 5. Describe Component Stylings
- Buttons: Tactile push feedback on active state. No neon outer glows. No custom mouse cursors
- Cards: Use ONLY when elevation communicates hierarchy. For high-density layouts, replace with border-top dividers
- Inputs/Forms: Label above, error below. Focus ring in accent color
- Loading States: Skeletal shimmer matching exact layout dimensions. No circular spinners
- Empty States: Composed illustrated compositions

### 6. Define Layout Principles
- No overlapping elements -- clean spatial separation always
- Centered Hero sections BANNED when variance exceeds 4
- Generic "3 equal cards horizontally" feature row BANNED
- CSS Grid over Flexbox math
- Full-height sections: min-h-[100dvh] -- never h-screen

### 7. Define Responsive Rules
- Mobile-First Collapse (< 768px): All multi-column layouts collapse to single column
- No Horizontal Scroll (critical failure)
- Touch Targets: minimum 44px

### 8. Encode Motion Philosophy
- Spring Physics default: stiffness: 100, damping: 20 -- no linear easing
- Perpetual Micro-Interactions: infinite loop state on every active component
- Animate exclusively via transform and opacity

### 9. List Anti-Patterns (AI Tells)
- No emojis, no Inter font, no pure black, no neon/outer glows
- No oversaturated accents, no excessive gradient text
- No custom mouse cursors, no overlapping elements
- No 3-column equal card layouts
- No generic names ("John Doe", "Acme", "Nexus")
- No AI copywriting cliches ("Elevate", "Seamless", "Unleash", "Next-Gen")
- No filler UI text: "Scroll to explore", "Swipe down", scroll arrows

## Output Format (DESIGN.md Structure)

# Design System: [Project Title]

## 1. Visual Theme & Atmosphere
(Evocative description of the mood, density, variance, and motion intensity)

## 2. Color Palette & Roles
- **Canvas White** (#F9FAFB) -- Primary background surface
- **[Accent Name]** (#XXXXXX) -- Single accent for CTAs, active states, focus rings

## 3. Typography Rules
- Display: [Font Name] -- Track-tight, controlled scale, weight-driven hierarchy
- Banned: Inter, generic system fonts

## 4. Component Stylings
- Buttons: Flat, no outer glow. Tactile -1px translate on active
- Cards: Generously rounded corners. Diffused whisper shadow. High-density: replace with border-top

## 5. Layout Principles
(Grid-first responsive architecture. Asymmetric splits for Hero sections)

## 6. Motion & Interaction
(Spring physics for all interactive elements. Staggered cascade reveals)

## 7. Anti-Patterns (Banned)
(Explicit list of all forbidden patterns)
