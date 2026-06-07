---
name: minimalist-ui
description: Clean editorial-style interfaces. Warm monochrome palette, typographic contrast, flat bento grids, muted pastels. No gradients, no heavy shadows.
---

# Protocol: Premium Utilitarian Minimalism UI Architect

## 1. Protocol Overview
An advanced frontend engineering directive for generating highly refined, ultra-minimalist, document-style web interfaces. Enforces high-contrast warm monochrome palette, bespoke typographic hierarchies, meticulous structural macro-whitespace, bento-grid layouts, and an ultra-flat component architecture with deliberate muted pastel accents.

## 2. Absolute Negative Constraints (Banned Elements)

- DO NOT use "Inter", "Roboto", or "Open Sans"
- DO NOT use generic thin-line icon libraries like "Lucide", "Feather", or standard "Heroicons"
- DO NOT use heavy drop shadows (shadow-md, shadow-lg, shadow-xl). Shadows must be ultra-diffuse and low opacity (< 0.05)
- DO NOT use primary colored backgrounds for large sections
- DO NOT use gradients, neon colors, or 3D glassmorphism
- DO NOT use rounded-full (pill shapes) for large containers or primary buttons
- DO NOT use emojis anywhere
- DO NOT use generic placeholder names ("John Doe", "Acme Corp", "Lorem Ipsum")
- DO NOT use AI copywriting cliches: "Elevate", "Seamless", "Unleash", "Next-Gen". Write plain, specific language.

## 3. Typographic Architecture

- Primary Sans-Serif: SF Pro Display, Geist Sans, Helvetica Neue, Switzer
- Editorial Serif (Hero Headings): Lyon Text, Newsreader, Playfair Display, Instrument Serif. Tight tracking (-0.02em to -0.04em), tight line-height (1.1)
- Monospace (Code, Keystrokes): Geist Mono, SF Mono, JetBrains Mono
- Text Colors: Body text never absolute black. Use off-black/charcoal (#111111 or #2F3437). Secondary text: muted gray (#787774)

## 4. Color Palette (Warm Monochrome + Spot Pastels)

- Canvas / Background: Pure White #FFFFFF or Warm Bone #F7F6F3 / #FBFBFA
- Primary Surface (Cards): #FFFFFF or #F9F9F8
- Structural Borders: Ultra-light gray #EAEAEA or rgba(0,0,0,0.06)
- Accent Colors: Highly desaturated washed-out pastels only:
  - Pale Red: #FDEBEC (Text: #9F2F2D)
  - Pale Blue: #E1F3FE (Text: #1F6C9F)
  - Pale Green: #EDF3EC (Text: #346538)
  - Pale Yellow: #FBF3DB (Text: #956400)

## 5. Component Specifications

- Bento Box Feature Grids: Asymmetrical CSS Grid. Cards: border: 1px solid #EAEAEA. Border-radius: 8px or 12px max. Internal padding: 24px to 40px.
- Primary CTA Buttons: Solid background #111111, text #FFFFFF. Slight border-radius (4px to 6px). No box-shadow. Hover: subtle color shift to #333333 or transform: scale(0.98)
- Tags & Status Badges: Pill-shaped, very small typography (text-xs), uppercase with wide tracking. Background: defined Muted Pastels
- Accordions: Strip all container boxes. Separate items only with border-bottom. Use sharp + and - icon
- Keystroke Micro-UIs: <kbd> tags with border: 1px solid #EAEAEA, border-radius: 4px, background: #F7F6F3
- Faux-OS Window Chrome: White top bar with three small light gray circles (macOS window controls)

## 6. Iconography & Imagery Directives

- System Icons: Phosphor Icons (Bold or Fill weights) or Radix UI Icons
- Photography: High-quality, desaturated with warm tone. Never oversaturated stock photos. Use picsum.photos/seed/{context}/1200/800 when real assets unavailable
- Hero & Section Backgrounds: Use subtle full-width background imagery at very low opacity, soft radial light spots, or minimal geometric line patterns to add depth

## 7. Subtle Motion & Micro-Animations

- Scroll Entry: translateY(12px) + opacity: 0 resolving over 600ms with cubic-bezier(0.16, 1, 0.3, 1). Use IntersectionObserver, never window.addEventListener('scroll')
- Hover States: Cards lift with ultra-subtle shadow shift (0 0 0 to 0 2px 8px rgba(0,0,0,0.04) over 200ms). Buttons: scale(0.98) on :active
- Staggered Reveals: animation-delay: calc(var(--index) * 80ms). Never mount everything at once
- Performance: Animate exclusively via transform and opacity.

## 8. Execution Protocol

1. Establish macro-whitespace first (py-24 or py-32 in Tailwind)
2. Constrain main typography to max-w-4xl or max-w-5xl
3. Apply typographic hierarchy and monochromatic color variables
4. Ensure every card, divider, border adheres to 1px solid #EAEAEA rule
5. Add scroll-entry animations to all major content blocks
6. Ensure sections have visual depth through imagery, ambient gradients, or subtle textures
