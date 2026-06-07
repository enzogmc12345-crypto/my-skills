---
name: hyperframes
description: Create video compositions, animations, title cards, overlays, captions, voiceovers, audio-reactive visuals, and scene transitions in HyperFrames HTML. Use when asked to build any HTML-based video content, add captions or subtitles synced to audio, generate text-to-speech narration, create audio-reactive animation (beat sync, glow, pulse driven by music), add animated text highlighting (marker sweeps, hand-drawn circles, burst lines, scribble, sketchout), or add transitions between scenes (crossfades, wipes, reveals, shader transitions). Covers composition authoring, timing, media, and the full video production workflow. For CLI commands (init, lint, preview, render, transcribe, tts) see the hyperframes-cli skill.
---

# HyperFrames

HTML is the source of truth for video. A composition is an HTML file with `data-*` attributes for timing, a GSAP timeline for animation, and CSS for appearance.

## Approach

### Discovery (exploratory requests only)
For open-ended requests, understand intent before picking colors:
- **Audience** — who watches this?
- **Platform** — where does it play? Social (15s), website hero, product demo, internal?
- **Priority** — what matters most? Motion quality? Content accuracy? Brand fidelity?

### Step 1: Design system
If `design.md` or `DESIGN.md` exists in the project, read it first. It's the source of truth for brand colors, fonts, and constraints. Use its exact values.

If no `design.md` exists, offer:
1. **User named a style or mood?** → Read visual-styles.md for the 8 named presets
2. **Want to browse options visually?** → Run the design picker
3. **Want to skip and go fast?** → Ask mood, light or dark, any brand colors/fonts?

### Step 2: Prompt expansion
Always run on every composition (except single-scene pieces and trivial edits).

### Step 3: Plan
Before writing HTML:
1. **What** — narrative arc, key moments, emotional beats
2. **Structure** — how many compositions, which are sub-compositions vs inline
3. **Rhythm** — declare your scene rhythm before implementing
4. **Timing** — which clips drive the duration, where do transitions land
5. **Layout** — build the end-state first (see Layout Before Animation)
6. **Animate** — then add motion

## Layout Before Animation

Position every element where it should be at its **most visible moment** first. Write static HTML+CSS. No GSAP yet.

The `.scene-content` container MUST fill the full scene:
```css
.scene-content {
  display: flex;
  flex-direction: column;
  justify-content: center;
  width: 100%;
  height: 100%;
  padding: 120px 160px;
  gap: 24px;
  box-sizing: border-box;
}
```

Then animate FROM offscreen/invisible TO the CSS position:
```js
tl.from(".title", { y: 60, opacity: 0, duration: 0.6, ease: "power3.out" }, 0);
```

**WRONG — hardcoded absolute positioning:**
```css
.scene-content {
  position: absolute;
  top: 200px;
  left: 160px;
  width: 1920px; /* hardcoded dimensions */
}
```

## Data Attributes

### All Clips
| Attribute | Required | Values |
|-----------|----------|--------|
| `id` | Yes | Unique identifier |
| `data-start` | Yes | Seconds or clip ID reference |
| `data-duration` | Required for img/div/compositions | Seconds |
| `data-track-index` | Yes | Integer. Same-track clips cannot overlap |
| `data-volume` | No | 0-1 (default 1) |

`data-track-index` does NOT affect visual layering — use CSS `z-index`.

## Composition Structure

Sub-compositions use a `<template>` wrapper. **Standalone compositions (main index.html) do NOT use `<template>`.**

Sub-composition structure:
```html
<template id="my-comp-template">
  <div data-composition-id="my-comp" data-width="1920" data-height="1080">
    <style>[data-composition-id="my-comp"] { /* scoped styles */ }</style>
    <script src="https://cdn.jsdelivr.net/npm/gsap@3.14.2/dist/gsap.min.js"></script>
    <script>
      window.__timelines = window.__timelines || {};
      const tl = gsap.timeline({ paused: true });
      // tweens...
      window.__timelines["my-comp"] = tl;
    </script>
  </div>
</template>
```

## Video and Audio

Video must be `muted playsinline`. Audio is always a separate `<audio>` element:
```html
<video id="el-v" data-start="0" data-duration="30" data-track-index="0"
  src="video.mp4" muted playsinline></video>
<audio id="el-a" data-start="0" data-duration="30" data-track-index="2"
  src="video.mp4" data-volume="1"></audio>
```

## Timeline Contract

- All timelines start `{ paused: true }`
- Register every timeline: `window.__timelines["<composition-id>"] = tl`
- Duration comes from `data-duration`, not from GSAP timeline length

## Rules (Non-Negotiable)

**Deterministic:** No `Math.random()`, `Date.now()`, or time-based logic.

**GSAP:** Only animate visual properties (`opacity`, `x`, `y`, `scale`, `rotation`). Do NOT animate `visibility`, `display`, or call `video.play()`/`audio.play()`.

**No `repeat: -1`:** Calculate the exact repeat count: `repeat: Math.ceil(duration / cycleDuration) - 1`.

**Synchronous timeline construction:** Never build timelines inside `async`/`await`, `setTimeout`, or Promises.

## Scene Transitions (Non-Negotiable)

1. **ALWAYS use transitions between scenes.** No jump cuts.
2. **ALWAYS use entrance animations on every scene.** Every element animates IN via `gsap.from()`.
3. **NEVER use exit animations** except on the final scene. The transition IS the exit.
4. **Final scene only:** The last scene may fade elements out.

## Animation Guardrails

- Offset first animation 0.1-0.3s (not t=0)
- Vary eases across entrance tweens — use at least 3 different eases per scene
- 60px+ headlines, 20px+ body, 16px+ data labels for rendered video

## Output Checklist

- [ ] `npx hyperframes lint` and `npx hyperframes validate` both pass
- [ ] Design adherence verified if design.md exists
- [ ] `npx hyperframes inspect` passes
- [ ] Contrast warnings addressed
- [ ] Animation choreography verified
