---
name: design-taste-frontend
description: Senior UI/UX Engineer. Architect digital interfaces overriding default LLM biases. Enforces metric-based rules, strict component architecture, CSS hardware acceleration, and balanced design engineering.
---

# High-Agency Frontend Skill

## 1. ACTIVE BASELINE CONFIGURATION
* DESIGN_VARIANCE: 8 (1=Perfect Symmetry, 10=Artsy Chaos)
* MOTION_INTENSITY: 6 (1=Static/No movement, 10=Cinematic/Magic Physics)
* VISUAL_DENSITY: 4 (1=Art Gallery/Airy, 10=Pilot Cockpit/Packed Data)

AI Instruction: Standard baseline is strictly these values (8, 6, 4). Do not ask the user to edit this file. Otherwise, ALWAYS listen to the user: adapt these values dynamically based on explicit requests.

## 2. DEFAULT ARCHITECTURE & CONVENTIONS

* DEPENDENCY VERIFICATION [MANDATORY]: Before importing ANY 3rd party library, check package.json. If missing, output installation command first. Never assume a library exists.
* Framework: React or Next.js. Default to Server Components (RSC).
* RSC SAFETY: Global state works ONLY in Client Components.
* INTERACTIVITY ISOLATION: If Motion or Liquid Glass active, the specific UI component MUST be an isolated leaf component with 'use client'.
* State Management: local useState/useReducer for isolated UI. Global state strictly for deep prop-drilling avoidance.
* Styling Policy: Tailwind CSS (v3/v4) for 90% of styling.
* TAILWIND VERSION LOCK: Check package.json first. Do not use v4 syntax in v3 projects.
* T4 CONFIG GUARD: For v4, do NOT use tailwindcss plugin in postcss.config.js. Use @tailwindcss/postcss.
* ANTI-EMOJI POLICY [CRITICAL]: NEVER use emojis in code, markup, text content, or alt text.
* Responsiveness: Standardize breakpoints. Contain layouts with max-w-[1400px] mx-auto.
* Viewport Stability [CRITICAL]: NEVER use h-screen for full-height Hero sections. ALWAYS use min-h-[100dvh].
* Grid over Flex-Math: NEVER use complex flexbox percentage math. ALWAYS use CSS Grid.
* Icons: Use exactly @phosphor-icons/react or @radix-ui/react-icons. Standardize strokeWidth globally.

## 3. DESIGN ENGINEERING DIRECTIVES (Bias Correction)

Rule 1: Deterministic Typography
* Display/Headlines: text-4xl md:text-6xl tracking-tighter leading-none
* ANTI-SLOP: Discourage Inter. Force unique character using Geist, Outfit, Cabinet Grotesk, or Satoshi.
* TECHNICAL UI RULE: Serif fonts BANNED for Dashboard/Software UIs.
* Body/Paragraphs: text-base text-gray-600 leading-relaxed max-w-[65ch]

Rule 2: Color Calibration
* Max 1 Accent Color. Saturation < 80%.
* THE LILA BAN: "AI Purple/Blue" aesthetic strictly BANNED. No purple button glows, no neon gradients.
* COLOR CONSISTENCY: Stick to one palette. Do not fluctuate between warm and cool grays.

Rule 3: Layout Diversification
* ANTI-CENTER BIAS: Centered Hero/H1 sections BANNED when LAYOUT_VARIANCE > 4.

Rule 4: Materiality, Shadows, and "Anti-Card Overuse"
* DASHBOARD HARDENING: For VISUAL_DENSITY > 7, generic card containers BANNED.
* Use cards ONLY when elevation communicates hierarchy.

Rule 5: Interactive UI States
* Implement full interaction cycles: Loading (skeletal loaders), Empty States, Error States, Tactile Feedback.

Rule 6: Data & Form Patterns
* Forms: Label MUST sit above input. Error text below input. Standard gap-2 for input blocks.

## 4. CREATIVE PROACTIVITY (Anti-Slop Implementation)

* "Liquid Glass" Refraction: Beyond backdrop-blur - add 1px inner border (border-white/10) and subtle inner shadow.
* Magnetic Micro-physics (If MOTION_INTENSITY > 5): Buttons that pull toward cursor. CRITICAL: Use EXCLUSIVELY Framer Motion's useMotionValue and useTransform - NEVER useState for this.
* Perpetual Micro-Interactions: When MOTION_INTENSITY > 5, embed continuous infinite micro-animations.
* Layout Transitions: Use Framer Motion's layout and layoutId props.
* Staggered Orchestration: Use staggerChildren or CSS cascade (animation-delay: calc(var(--index) * 100ms)).

## 5. PERFORMANCE GUARDRAILS

* DOM Cost: Apply grain/noise filters exclusively to fixed pointer-event-none pseudo-elements.
* Hardware Acceleration: Never animate top, left, width, or height. Animate exclusively via transform and opacity.
* Z-Index Restraint: NEVER spam arbitrary z-50 or z-10. Use z-indexes strictly for systemic layer contexts.

## 6. TECHNICAL REFERENCE (Dial Definitions)

DESIGN_VARIANCE: 1-3 (center + symmetric), 4-7 (offset grids), 8-10 (masonry, fractional units, massive empty zones)
MOBILE OVERRIDE: For levels 4-10, asymmetric layouts MUST fall back to strict single-column below 768px.

MOTION_INTENSITY: 1-3 (CSS hover/active only), 4-7 (cubic-bezier transitions), 8-10 (Framer Motion scroll-triggered)

VISUAL_DENSITY: 1-3 (Art Gallery/whitespace), 4-7 (Daily App), 8-10 (tiny paddings, 1px lines, font-mono for numbers)

## 7. AI TELLS (Forbidden Patterns)

Visual & CSS:
* NO Neon/Outer Glows
* NO Pure Black (#000000)
* NO Oversaturated Accents
* NO Excessive Gradient Text
* NO Custom Mouse Cursors

Typography:
* NO Inter Font - use Geist, Outfit, Cabinet Grotesk, or Satoshi
* NO Oversized H1s
* Serif Constraints: NEVER use Serif on Dashboards

Layout & Spacing:
* Align & Space Perfectly
* NO 3-Column Card Layouts - use 2-column Zig-Zag, asymmetric grid, or horizontal scrolling

Content (The "Jane Doe" Effect):
* NO Generic Names
* NO Generic Avatars
* NO Fake Numbers - use organic messy data (47.2%, +1 (312) 847-1928)
* NO Startup Slop Names
* NO Filler Words ("Elevate", "Seamless", "Unleash", "Next-Gen")

External:
* NO Broken Unsplash Links - use https://picsum.photos/seed/{random_string}/800/600
* shadcn/ui Customization: NEVER in generic default state

## 8. THE CREATIVE ARSENAL

Standard Hero: asymmetric, text aligned to left/right, background with subtle stylistic fade.
Navigation: Mac OS Dock Magnification, Magnetic Button, Gooey Menu, Dynamic Island, Contextual Radial Menu.
Layout: Bento Grid, Masonry Layout, Chroma Grid, Split Screen Scroll.
Cards: Parallax Tilt Card, Spotlight Border Card, Glassmorphism Panel, Holographic Foil Card.
Scroll: Sticky Scroll Stack, Horizontal Scroll Hijack, Zoom Parallax, Scroll Progress Path.
Typography: Kinetic Marquee, Text Mask Reveal, Text Scramble Effect, Circular Text Path.
Micro: Particle Explosion Button, Skeleton Shimmer, Directional Hover Aware Button, Mesh Gradient Background.

## 10. FINAL PRE-FLIGHT CHECK

- [ ] Global state appropriate?
- [ ] Mobile layout collapse guaranteed (w-full, px-4, max-w-7xl mx-auto)?
- [ ] Full-height sections use min-h-[100dvh] instead of h-screen?
- [ ] useEffect animations have cleanup functions?
- [ ] Empty, loading, and error states provided?
- [ ] Cards omitted in favor of spacing where possible?
- [ ] CPU-heavy animations isolated in their own Client Components?
