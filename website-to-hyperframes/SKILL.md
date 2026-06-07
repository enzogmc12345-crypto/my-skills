---
name: website-to-hyperframes
description: |
  Capture a website and create a HyperFrames video from it. Use when: (1) a user provides a URL and wants a video, (2) someone says "capture this site", "turn this into a video", "make a promo from my site", (3) the user wants a social ad, product tour, or any video based on an existing website, (4) the user shares a link and asks for any kind of video content. Even if the user just pastes a URL — this is the skill to use.
---

# Website to HyperFrames

Capture a website, then produce a professional video from it.

Users say things like:
- "Capture https://... and make me a 25-second product launch video"
- "Turn this website into a 15-second social ad for Instagram"
- "Create a 30-second product tour from https://..."

The workflow has 7 steps. Each produces an artifact that gates the next.

**Autonomous mode is NOT "skip all gates."** Auto mode covers user-preference questions. The following remain non-skippable even in auto mode:
- Asset Audit (Step 3) — viewing contact sheets and justifying USE/SKIP for each asset
- Per-beat HTML read (Step 5) — structured evidence block per beat
- DoD checklist (Step 6) — including animation-map, per-warning WCAG verification
- Honest disclosure section (Step 6) — "What I did NOT verify" must appear

---

## Step 0: Capture & Understand the Brand

Capture the site, then read the extracted data to understand the brand and product — what it does, who it's for, what voice it speaks in, what mood it lives in.

**Gate:** Site summary printed — strategy-first (what the product does, who it's for, brand voice) before the asset/color/font inventory.

---

## Step 1: Brand Identity

Write DESIGN.md — a brand cheat sheet covering the visual identity: colors, typography, component styles, layout principles.

**Gate:** `DESIGN.md` exists with at minimum: color palette, font choices, and do's/don'ts.

---

## Step 2: Strategy & Messaging

Align with the user on **what the video must communicate** before talking visuals or assets. Parse the user's prompt — they probably already gave you the video type and style.

**Gate:** Video type, duration, format, message, and narrative arc are locked.

---

## Step 3: Storyboard + Script

Write the storyboard concept-first: message → narrative arc → beats that serve the arc → techniques per beat → brand accents pass at the end.

**Gate:** `STORYBOARD.md` + `SCRIPT.md` exist AND the user has approved the plan.

---

## Step 4: VO, Timing + Captions

If no narration — ask about background music, then skip to Step 5. Otherwise: ask the user which TTS provider (HeyGen TTS, ElevenLabs, or Kokoro), generate audio, transcribe, map timestamps to beats.

**Gate:** Either (a) no narration was requested and storyboard has manual beat timings, or (b) `narration.wav` + `transcript.json` exist and beat timings updated.

---

## Step 5: Build Compositions

Build index.html and compositions following the architecture and pacing chosen in the storyboard.

**Gate:** Every `compositions/beat-N.html` has been read top-to-bottom against DESIGN.md and STORYBOARD.md.

---

## Step 6: Validate & Deliver

Lint, validate, take snapshots, and review each one. Fix issues before delivering. Deliver the localhost Studio project URL — only render to MP4 on explicit user request.

**Gate:** `npx hyperframes lint` and `npx hyperframes validate` pass with zero errors, and the final response includes the active Studio project URL.

---

## Quick Reference

### Video Types

| Type | Typical duration | Duration driver | Narration |
|------|-----------------|----------------|-----------|
| Social ad (IG/TikTok) | 10–15s | Platform limit | Optional |
| Product demo | 30–60s | Script length | Full narration |
| Feature announcement | 15–30s | Feature complexity | Full narration |
| Brand reel | 20–45s | Music track | Optional, music focus |
| Launch teaser | 10–20s | Hook energy | Minimal |

### Format
- **Landscape**: 1920x1080 (default)
- **Portrait**: 1080x1920 (Instagram Stories, TikTok)
- **Square**: 1080x1080 (Instagram feed)
