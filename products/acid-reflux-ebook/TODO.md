# Acid Reflux Ebook — TODO

> Persistent project tracker. **Update on every work session.**
> Last updated: 2026-05-24

<!-- dashboard
state: queued
short: Reflux
title: The Reflux Pattern Atlas
accent: #B8861B
stages: research:todo draft:todo produce:todo funnel:todo tracking:todo launch:todo
ship: ~2 weeks after SIBO ships
note: landing/, LOOP.md, ebook.pdf on disk are legacy pre-brand content awaiting rework, not progress
-->
<!-- The block above feeds tools/dashboard.mjs. Update the stage states when a stage starts/finishes. -->


## Status

- **Phase:** queued (waiting for book #1 SIBO to ship)
- **Catalogue position:** book #2 — full atlas retrofit from existing single-protocol content
- **Target ship:** ~2 weeks after SIBO launches (~6–8 weeks of work, started after SIBO ships)

## Current focus

**Not active.** SIBO is the production focus. This file tracks the queue for when reflux moves to active.

When picked up: start with Phase 1 landscape survey (`tools/perplexity-phase-1.mjs "acid reflux"`) and use SIBO's research output structure as the template. Then re-architect existing content (Karrfalt + ZOE) as Patterns 1 and 2 of a new 10-pattern atlas, researching the other 8.

## Retrofit plan reference

Full strategic + work-item breakdown in [`RETROFIT-PLAN.md`](RETROFIT-PLAN.md). Major milestones below mirror that doc.

## Strategic decisions (locked, do not relitigate)

- [x] Format: full atlas retrofit (option A in RETROFIT-PLAN.md), not a Brief sub-format
- [x] Byline: Pattern Atlas brand only — no Matt byline
- [x] Title: *The Reflux Pattern Atlas*
- [x] Catalogue order: book #2 after SIBO ships
- [x] Existing content preserved: Karrfalt technique + ZOE microbiome layer become 1–2 of the 10 patterns

## Research workflow ([`shared/RESEARCH-WORKFLOW.md`](../../shared/RESEARCH-WORKFLOW.md))

Once active, run the same 5-phase loop SIBO is following.

### Phase 1 — Landscape survey
- [ ] Run `tools/perplexity-phase-1.mjs "acid reflux" --out research/LANDSCAPE.md`
- [ ] Identify the 8 other recovery patterns beyond Karrfalt + ZOE (likely candidates: PPI tapering, weight-loss-as-intervention, alginate therapy, sleeping position, low-FODMAP-for-reflux, voice therapy for LPR, surgical/LINX, H. pylori eradication, diaphragmatic breathing)

### Phase 2 — Source collection
- [ ] Seed `research/curated-urls.txt` with r/GERD, r/Heartburn, r/LPR top threads
- [ ] Batch-fetch via `tools/fetch-reddit-story.mjs`
- [ ] Hand-note YouTube recovery interviews + blog testimonials
- [ ] Target corpus: 80–150 stories

### Phase 3 — Pattern detection
- [ ] Cluster source-notes; lock 10-pattern list with evidence weights
- [ ] Decide whether to keep Karrfalt as one pattern or two (technique alone vs technique + gut diversity layer)

### Phase 4 — Literature backing
- [ ] PubMed/Scholar pass for each pattern
- [ ] Karrfalt citation stays inside the book (per existing BRIEF policy)
- [ ] ZOE / Tim Spector citations for the microbiome diversity pattern

### Phase 5 — Chapter drafting (10 chapters)
- [ ] Pattern 1 — TBD (highest evidence weight, likely PPI-managed or weight-loss-led for the wider audience)
- [ ] Pattern 2 — TBD
- [ ] Pattern N — Karrfalt technique (the n=1 case-report path, rewritten with composite framing — Matt's narrative becomes "from the editor" attribution or anonymous composite)
- [ ] Pattern N+1 — Gut-diversity layer (the ZOE-derived 30-plants-per-week pattern)
- [ ] (Remaining chapters)
- [ ] Pre-publish verbatim-leakage check

## Content rewrites (the retrofit-specific work)

- [ ] Strip Matt-as-author byline from all existing reflux files
- [ ] Decide Matt's personal n=1: anonymous "from the editor" frame, or fully composite?
- [ ] Restructure existing `product/ebook.typ` from single-protocol → 10-pattern atlas
- [ ] Update existing landing copy from personal-story voice to brand voice

## Brand + identity changes

- [ ] Cover swap: existing photographic cover (`assets/cover-v1.jpg`) → brand-styled deep ink cover via shared template
- [ ] Reflux accent colour applied: deep amber/honey `#B8861B` (defined as `accents.reflux` in `shared/template.typ`)
- [ ] Title change: *"Quiet Nights"* → *"The Reflux Pattern Atlas"*
- [ ] PDF metadata: author = Pattern Atlas

## Landing page voice update

- [ ] Hero copy: from personal-story to brand voice — "*The 90-second routine that quieted hundreds of reflux nights — and the nine other patterns the research supports.*" (or similar)
- [ ] Add methodology / about-Pattern-Atlas section
- [ ] Add catalogue mention (SIBO Pattern Atlas as the companion book by then live)

## Ad-copy re-voicing

- [ ] [`ads/hook-1-nightly-routine.md`](ads/hook-1-nightly-routine.md) — re-voice from first-person to brand
- [ ] [`ads/hook-2-five-years-of-tums.md`](ads/hook-2-five-years-of-tums.md) — same
- [ ] [`ads/hook-3-foods-i-cut.md`](ads/hook-3-foods-i-cut.md) — same
- [ ] Re-run compliance pre-check on all re-voiced copy

## Email sequence

- [ ] Re-voice welcome sequence + cart-abandon from Matt-voice → brand voice
- [ ] Sender identity: `hello@patternatlas.press` (shared brand domain)

## Infrastructure

- [ ] Stripe product/price for `The Reflux Pattern Atlas` ($19 launch → $27 evergreen)
- [ ] Vercel Blob delivery package re-titled
- [ ] Resend sender = brand domain (shared with SIBO; no new DNS needed)
- [ ] Update existing `landing/` to point at brand domain `/reflux` path (single trust surface)

## Cross-sell wiring (depends on SIBO being live first)

- [ ] Tag SIBO buyers; offer reflux at ~7 days post-purchase
- [ ] Tag reflux buyers; offer SIBO at ~7 days post-purchase
- [ ] Track cross-sell rate via `utm_source=sibo-list` / `utm_source=reflux-list`
- [ ] Target: 5–10% cross-sell rate within 30 days post-purchase
