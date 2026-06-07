---
name: industrial-brutalist-ui
description: Raw mechanical interfaces fusing Swiss typographic print with military terminal aesthetics. Rigid grids, extreme type scale contrast, utilitarian color, analog degradation effects. For data-heavy dashboards, portfolios, or editorial sites that need to feel like declassified blueprints.
---

# SKILL: Industrial Brutalism & Tactical Telemetry UI

## 1. Skill Meta
Advanced proficiency in architecting web interfaces that synthesize mid-century Swiss Typographic design, industrial manufacturing manuals, and retro-futuristic aerospace/military terminal interfaces. Absolute mastery over rigid modular grids, extreme typographic scale contrast, purely utilitarian color palettes, and programmatic simulation of analog degradation.

## 2. Visual Archetypes

Pick ONE per project and commit. Do not alternate or mix modes.

### 2.1 Swiss Industrial Print
- High-contrast light modes (newsprint/off-white substrates)
- Monolithic, heavy sans-serif typography
- Unforgiving structural grids with visible dividing lines
- Aggressive, asymmetric negative space with oversized viewport-bleeding numerals
- Heavy use of primary red as alert/accent color

### 2.2 Tactical Telemetry & CRT Terminal
- Dark mode exclusivity
- High-density tabular data presentation
- Absolute dominance of monospaced typography
- Technical framing devices (ASCII brackets, crosshairs)
- Simulated hardware limitations (phosphor glow, scanlines, low bit-depth)

## 3. Typographic Architecture

### Macro-Typography (Structural Headers)
- Neo-Grotesque / Heavy Sans-Serif: Neue Haas Grotesk (Black), Inter (Extra Bold/Black), Archivo Black, Monument Extended
- Scale: clamp(4rem, 10vw, 15rem)
- Tracking: extremely tight (-0.03em to -0.06em)
- Leading: 0.85 to 0.95
- Casing: Exclusively uppercase

### Micro-Typography (Data & Telemetry)
- Monospace / Technical Sans: JetBrains Mono, IBM Plex Mono, Space Mono, VT323
- Scale: fixed and small (10px to 14px)
- Tracking: generous (0.05em to 0.1em)
- Casing: Exclusively uppercase

### Textural Contrast (Artistic Disruption)
- High-Contrast Serif (Playfair Display, EB Garamond, Times New Roman) -- used exceedingly sparingly
- Must be subjected to heavy post-processing (halftone filters, 1-bit dithering)

## 4. Color System

CRITICAL: Choose ONE substrate palette per project. Never mix.

### Swiss Industrial Print (Light)
- Background: #F4F4F0 or #EAE8E3
- Foreground: #050505 to #111111
- Accent: #E61919 or #FF2A2A (Aviation/Hazard Red) -- ONLY accent color

### Tactical Telemetry (Dark)
- Background: #0A0A0A or #121212 (Avoid pure #000000)
- Foreground: #EAEAEA (White phosphor)
- Accent: #E61919 or #FF2A2A
- Terminal Green (#4AF626): Optional, ONLY for a single specific UI element

## 5. Layout and Spatial Engineering

- The Blueprint Grid: Strict CSS Grid architectures. Elements anchored precisely to grid tracks.
- Visible Compartmentalization: solid borders (1px or 2px) to delineate zones.
- Bimodal Density: alternates between extreme data density and vast expanses of calculated negative space
- Geometry: Absolute rejection of border-radius. All corners exactly 90 degrees.

## 6. UI Components and Symbology

- Syntax Decoration: ASCII framing ([ DELIVERY SYSTEMS ], < RE-IND >), directional (>>>, ///)
- Industrial Markers: Registration (r), copyright, trademark symbols as structural geometric elements
- Technical Assets: crosshairs, repeating vertical lines, thick horizontal warning stripes, randomized string data (REV 2.6, UNIT / D-01)

## 7. Textural and Post-Processing Effects

- Halftone and 1-Bit Dithering: dot-matrix patterns via CSS mix-blend-mode: multiply overlays
- CRT Scanlines: repeating-linear-gradient to simulate horizontal electron beam sweeps
- Mechanical Noise: global low-opacity SVG static/noise filter applied to DOM root

## 8. Web Engineering Directives

1. Grid Determinism: display: grid; gap: 1px with contrasting parent/child backgrounds for razor-thin dividing lines
2. Semantic Rigidity: <data>, <samp>, <kbd>, <output>, <dl> tags
3. Typography Clamping: CSS clamp() exclusively for macro-typography
