---
name: redesign-existing-projects
description: Upgrades existing websites and apps to premium quality. Audits current design, identifies generic AI patterns, and applies high-end design standards without breaking functionality. Works with any CSS framework or vanilla CSS.
---

# Redesign Skill

## How This Works

When applied to an existing project, follow this sequence:

1. Scan — Read the codebase. Identify framework, styling method, and current design patterns.
2. Diagnose — Run through the audit below. List every generic pattern, weak point, and missing state.
3. Fix — Apply targeted upgrades working with the existing stack. Do not rewrite from scratch.

## Design Audit

### Typography
- Browser default fonts or Inter everywhere → Replace with Geist, Outfit, Cabinet Grotesk, Satoshi
- Headlines lack presence → Increase size, tighten letter-spacing, reduce line-height
- Body text too wide → Limit to ~65ch, increase line-height
- Only Regular/Bold weights → Introduce Medium (500) and SemiBold (600)
- Orphaned words → Fix with text-wrap: balance or text-wrap: pretty

### Color and Surfaces
- Pure #000000 background → Use off-black (#0a0a0a, #121212, dark navy)
- Oversaturated accents → Saturation below 80%
- More than one accent color → Pick one, remove the rest
- Mixing warm and cool grays → Stick to one gray family
- Purple/blue "AI gradient" → Replace with neutral bases + single considered accent
- Generic box-shadow → Tint shadows to match background hue
- Flat design with zero texture → Add subtle noise, grain, or micro-patterns
- Random dark sections breaking a light page → Commit to consistent tone

### Layout
- Everything centered and symmetrical → Break symmetry with offset margins, mixed aspect ratios
- Three equal card columns → Replace with 2-column zig-zag, asymmetric grid, masonry, or horizontal scroll
- height: 100vh → Replace with min-height: 100dvh
- Complex flexbox percentage math → Replace with CSS Grid
- No max-width container → Add ~1200-1440px constraint with auto margins
- No overlap or depth → Use negative margins for layering
- Buttons not bottom-aligned in card groups → Pin buttons to card bottom
- Feature lists starting at different vertical positions → Align shared elements across all items

### Interactivity and States
- No hover states on buttons → Add background shift, slight scale, or translate
- No active/pressed feedback → Add scale(0.98) or translateY(1px) on press
- Missing focus ring → Ensure visible focus indicators
- No loading states → Replace generic spinners with skeleton loaders
- No empty states → Design a "getting started" view
- No error states → Add clear inline error messages
- Scroll jumping → Add scroll-behavior: smooth
- Animations using top/left/width/height → Switch to transform and opacity

### Content
- Generic names ("John Doe") → Use diverse, realistic-sounding names
- Fake round numbers (99.99%) → Use organic messy data (47.2%, $99.00)
- Placeholder company names ("Acme Corp") → Invent contextual names
- AI copywriting cliches → Never use "Elevate", "Seamless", "Unleash", "Next-Gen", "Game-changer"
- Exclamation marks in success messages → Remove
- Lorem Ipsum → Never use placeholder latin text
- Title Case On Every Header → Use sentence case instead

### Component Patterns
- Generic card look → Remove border, or use only background color, or use only spacing
- Always one filled + one ghost button → Add text links or tertiary styles
- 3-card carousel testimonials → Replace with masonry wall, embedded social posts, or single rotating quote
- Modals for everything → Use inline editing, slide-over panels, or expandable sections
- Footer link farm with 4 columns → Simplify

### Iconography
- Lucide or Feather icons exclusively → Use Phosphor, Heroicons, or custom set
- Inconsistent stroke widths → Audit and standardize
- Missing favicon → Always include a branded favicon

## Fix Priority

1. Font swap — biggest instant improvement, lowest risk
2. Color palette cleanup — remove clashing or oversaturated colors
3. Hover and active states — makes interface feel alive
4. Layout and spacing — proper grid, max-width, consistent padding
5. Replace generic components — swap cliche patterns for modern alternatives
6. Add loading, empty, and error states — makes it feel finished
7. Polish typography scale and spacing — premium final touch

## Rules

- Work with existing tech stack. Do not migrate frameworks.
- Do not break existing functionality. Test after every change.
- Before importing new library, check project's dependency file first.
- If project uses Tailwind, check version (v3 vs v4) before modifying config.
