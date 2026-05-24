# SIBO Pattern Atlas — TODO

> Persistent project tracker. **Update on every work session.** Marked-up checkboxes are the canonical state.
> Last updated: 2026-05-24

## Status

- **Phase:** transitioning from research (Phase 1-2 done) → chapter drafting (Phase 5). Phase 3 cluster + Phase 4 literature can run alongside drafting.
- **Catalogue position:** book #1 (active production)
- **Target ship:** ~4–6 weeks full-time-equivalent of focused work. Realistically **8–12 weeks part-time** for a polished v1. Chapter drafting is the single biggest pole.
- **Corpus:** 27 source-notes fetched (target 80–150). MSM/HDS cluster (12 threads) + initial r/SIBO top-of-all-time (7) + Janel blog source-note.

## Current focus

**Matt's review of all 10 chapters.** All chapter narratives drafted in `product/preview.typ` as of 2026-05-24. Preview PDF is 92 pages. Distinct composite characters across chapters (Anna, Marcus, Sarah, Jen, David, Priya, Hannah, Tara, Rachel, James — mix of male/female, 20s through 50s). Each chapter has all required FORMAT.md blocks (evidence dossier, fact box, protocol-detail, composite narrative, research box, cautions box, doctor questions). Pending Matt's pass for tone, structure, anything that should change before the next set of work begins.

After Matt's review: revise based on feedback, then move into Phase 4 (lock peer-reviewed citations per chapter) + chapter diagrams + remaining 8 posters + brand infrastructure (DNS, Resend, Stripe, Meta) + landing page.

## Open decisions (waiting on Matt)

- [x] ~~MSM "GI Janel" protocol — attribution~~ **Resolved 2026-05-24.** Source: Dr. Kathleen Janel ND at [gijanel.com/sulfur-deficiency-and-your-microbiome-health](https://gijanel.com/sulfur-deficiency-and-your-microbiome-health/). Protocol = High Dose Sulfur (HDS), MSM powder, target 30 g/day for 8 weeks after 3–6 week titration, using her branded "GI Janel One Powder" product. Full source-note at `research/source-notes/blog-gijanel-sulfur-deficiency.md`. Protocol stub updated in [PATTERNS-V0.md](PATTERNS-V0.md).
- [x] ~~Where MSM lives in the atlas~~ **Resolved 2026-05-24** via r/SIBO search. MSM/HDS now Pattern 9 (its own slot, displacing former Lifestyle/maintenance pattern). Independent adherent base confirmed: 15+ high-engagement MSM-specific r/SIBO threads, multi-month update series from independent users. MSM URLs added to `research/curated-urls.txt` for next batch-fetch. See [PATTERNS-V0.md change log](PATTERNS-V0.md).
- [x] ~~Commercial-disclosure rule~~ **Resolved 2026-05-24.** Codified as a brand-wide rule in [`shared/FORMAT.md`](../../shared/FORMAT.md) — "Practitioner-brand protocols — commercial disclosure + generic equivalents" section. Applies to MSM/Janel, future Siebecker / Metagenics / etc. protocols as they come up.
- [ ] Cover subtitle — placeholder is *"Ten recovery paths, ranked by what's actually working."* Worth A/B testing on landing page but cover subtitle locks once book ships.
- [ ] Companion content scope — doctor-appointment workbook only, or also protocol cross-reference + supplement interaction warnings + breath-test cheat sheet?
- [ ] Original interviews — pay ~$500 for ~5 paid 30-min interviews to inform pattern detection? Recommended yes.
- [ ] Lead magnet scope — full 1-pager map of 10 patterns vs 3 patterns teased?

## Research workflow ([`shared/RESEARCH-WORKFLOW.md`](../../shared/RESEARCH-WORKFLOW.md))

### Phase 1 — Landscape survey
- [x] Run `tools/perplexity-phase-1.mjs SIBO --out research/LANDSCAPE.md`
- [x] Read LANDSCAPE.md for pattern candidates beyond v0 (probiotic rebuild, FMT for refractory)

### Phase 2 — Source collection (target 80–150 stories; currently at 27)
- [x] Seed `research/curated-urls.txt` with r/SIBO top-of-all-time threads
- [x] Batch-fetch initial 7 stories
- [x] Harvest MSM/HDS cluster URLs (12 threads from r/SIBO MSM search) → added to curated-urls.txt → batch-fetched
- [x] Verify all source-notes are gitignored
- [x] Hand-note Dr Kathleen Janel HDS blog post (`blog-gijanel-sulfur-deficiency.md`)
- [ ] Harvest remaining URLs from LANDSCAPE.md Section 6 (community map) → add to curated-urls.txt
- [ ] Harvest remaining URLs from LANDSCAPE.md Section 1 (recovery patterns by pattern) → add to curated-urls.txt
- [ ] Fetch r/SIBO top-of-year threads (different from top-of-all-time)
- [ ] Fetch comorbid-condition threads: r/IBS, r/IBD, r/Hashimotos, r/longCOVID with SIBO overlap
- [ ] Hand-note 5–10 YouTube recovery interviews (Pimentel patients, Siebecker podcast)
- [ ] Hand-note 5–10 blog testimonials (Allison Siebecker patient features, etc.)

### Phase 3 — Pattern detection
- [ ] Cluster source-notes via LLM with full corpus loaded — output JSON of patterns + supporting story counts
- [ ] Cross-reference against `PATTERNS-V0.md` candidates + Perplexity's surfaced patterns
- [ ] Lock final pattern list with composite weights → write `PATTERNS.md` (replaces V0)
- [ ] Decide which v0 patterns get cut/merged (likely: Pattern 8 autoimmune may merge into Pattern 4 diagnostic; Pattern 9 may get reframed)

### Phase 4 — Literature backing + protocol stubs
- [ ] PubMed/Scholar pass for each locked pattern — 3–6 papers per chapter
- [ ] Write `research/citations.md` with full citations + DOIs
- [ ] Verify each pattern has ≥3 peer-reviewed citations (brand quality floor) — exception: Pattern 4 MSM/HDS, where no RCT exists at this dose; chapter must be honest about that
- [ ] Lock exact protocol-detail specifics per pattern (dose, frequency, duration, form, brand, cost, source) — see [`PATTERNS-V0.md`](PATTERNS-V0.md) for v0 stubs
- [ ] Each protocol-detail block has a real source citation (RCT, named clinician's published protocol, named patient account)

### Phase 5 — Chapter drafting (ordered by final book chapter slot per [PATTERNS-V0.md](PATTERNS-V0.md))
- [x] Chapter 1 — Antimicrobial, then maintenance. Full composite narrative drafted (~1100 words), notes-space added, renders cleanly in `product/preview.typ` (pages 11–22). Notable beats: the breath test → the specialist appointment → the first three weeks → the relapse → the missing piece (MMC + prokinetic insight) → the second-round protocol → one year out → corpus commentary. **Outstanding: chapter diagram (decision tree or MMC mechanism) — flagged as v2 because AI-generated decision trees risk garbled labels; Typst-drawn version is the safer bet but adds dev time.**
- [x] Chapter 2 — Methane-dominant (IMO) combination. Full composite narrative drafted (~1100 words; Marcus, male, late-30s, six years of IBS-C misdiagnosis before locum GP asked about methane). Three protocol-detail blocks: Rifaximin + Neomycin combination · Rifaximin + Allimax allicin alternative · LDN maintenance. Renders cleanly in `product/preview.typ` (pages 20–27). Notable beats: the six years of IBS-C → the locum's question → breath test (methane 14→47 ppm) → the combination decision (insurance picks Option B) → slower clearance → LDN maintenance → one year out → corpus commentary on the three common methane-failure modes.
- [x] Chapter 3 — It wasn't SIBO (diagnostic correction). Sarah (female, 30s, three failed Rifaximin rounds, anti-vinculin+ on IBS-Smart). Three diagnostic-investigation blocks (IBS-Smart · full thyroid · motility study). ~1000 words.
- [x] Chapter 4 — High Dose Sulfur (MSM). Jen (female, late-20s, H₂S-dominant, found GI Janel at 2am). Three protocol-detail blocks (titration · target dose · co-factors). Commercial disclosure for Janel built into chapter. ~1100 words.
- [x] Chapter 5 — Elemental diet. David (male, 40s, refractory after 3 antimicrobial rounds). Two blocks (elemental phase · refeeding). The day-7 wall as central narrative beat. ~1100 words.
- [x] Chapter 6 — The relapse-survivor path. Priya (female, 30s, two failed Rifaximin rounds; gastric emptying scan reveals mild gastroparesis). Two blocks (pre-second-round workup · targeted second round). ~1100 words.
- [x] Chapter 7 — Herbal, biphasic. Hannah (female, 30s, prior C-diff trauma drove antibiotic aversion). Three blocks (Candibactin AR+BR · Dysbiocide+FC-Cidal alternative · reinoculation). Practitioner-channel commercial disclosure. ~1100 words.
- [x] Chapter 8 — When the structure is the cause. Tara (female, 40s, prior c-section + appendectomy → adhesions on CT). Two blocks (structural workup · finding-specific treatment). ~1050 words.
- [x] Chapter 9 — When autoimmunity is the driver. Rachel (female, 30s, Hashimoto's + post-COVID flare → LDN bridge). Two blocks (specialist coordination · LDN). ~1100 words.
- [x] Chapter 10 — Managed, not cured. James (male, 50s, decade of SIBO, built sustainable management). Two blocks (sustainable diet · pulsed antimicrobials + maintenance). The "stewardship not treatment" reframe. ~1100 words.

**All 10 chapters drafted as of 2026-05-24.** Preview PDF is 92 pages. Chapters render cleanly in Spectral + Manrope with all FORMAT.md design rules followed. **Ready for Matt's full review.**
- [ ] Generate one diagram per chapter (gpt-image-2 OR Typst-drawn — timeline / decision tree / mechanism, brand-styled). Note: AI-generated diagrams with text labels risk hallucination. Default to Typst-drawn for diagrams with named drugs/doses/percentages; AI-generated for abstract mechanism illustrations.
- [ ] Write glossary (40–60 terms — Rifaximin, IMO, FODMAP, MMC, prokinetic, herxheimer, etc.)
- [ ] Refine red-flag page (v0 in preview.typ — verify against final SIBO red-flag criteria)
- [ ] Write cross-pattern reference table (matrix of pattern × evidence dimensions × timeline × fit)
- [ ] Write "Questions for your clinician" worksheet (composite of per-chapter doctor-questions, printable A4)
- [ ] Pre-publish verbatim-leakage check: `rg -F "<distinctive phrase>" research/source-notes/`

## Book production

- [x] Create `product/preview.typ` (sample chapter PDF) — v0 done, will be revised as Phase 5 progresses
- [ ] Create `product/ebook.typ` — the full book file
- [ ] Compile `product/ebook.pdf` (full book)
- [ ] Generate EPUB version
- [ ] Personalised-per-purchase PDF generation (reader name on inside cover) — decide whether to ship v1 or v2

## Printable poster pack (bundled with ebook)

Per [`shared/FORMAT.md`](../../shared/FORMAT.md) — one A4 poster per pattern, 10 total. **Full-AI generation** (gpt-image-2) from a per-pattern prompt template at `tools/prompts/poster-pattern-N-*.txt`. Single-page strict. v02-timeline is the canonical prompt template (step-led with horizontal week-marker timeline + Kurzgesagt icons per step). Mandatory text-fidelity QA on every poster — see FORMAT.md.

- [x] ~~Typst `poster()` + `poster-steps()` helpers~~ **Replaced 2026-05-24** with full-AI generation. Hybrid approach deprecated — see [shared/FORMAT.md](../../shared/FORMAT.md) poster section. All posters now single-image gpt-image-2 outputs from a per-pattern prompt at `tools/prompts/poster-pattern-N-*.txt`.
- [x] Pattern 1 — Antimicrobial, then maintenance. Final at `posters/pattern-01.{png,pdf}`. Winning prompt: `tools/prompts/poster-pattern-01-v02-timeline.txt`. Style: step-led with horizontal week-marker timeline + Kurzgesagt icons per step.
- [ ] Pattern 2 — Methane-dominant (IMO) combination
- [ ] Pattern 3 — It wasn't SIBO (or it wasn't only SIBO)
- [x] Pattern 4 — High Dose Sulfur (MSM). Final at `posters/pattern-04.{png,pdf}`. Prompt: `tools/prompts/poster-pattern-04-v02-timeline.txt`. QA note: needed one regen — first high-quality attempt had AI-hallucinated tsp conversions on the titration spoon icons ("10g (2 tsp)", "30g (6 tsp)" — wrong math). Fix: changed Step 1 icon to an hourglass (represents titration *time* not dose) which doesn't invite numeric labels. Commercial disclosure for Dr. Janel's GI Janel One Powder + generic alternative is in the cautions box.
- [ ] Pattern 5 — Elemental diet
- [ ] Pattern 6 — The relapse-survivor path
- [ ] Pattern 7 — Herbal, biphasic
- [ ] Pattern 8 — When the structure is the cause
- [ ] Pattern 9 — When autoimmunity is the driver
- [ ] Pattern 10 — Managed, not cured
- [ ] Bundle all 10 PDFs into a single zip or combined PDF for delivery via Resend post-purchase
- [ ] Landing page mentions "+ 10 printable protocol posters" in the value bullets

### Poster v2 considerations (after all 10 v1 shipped)
- Regenerate hero illustrations at wider aspect ratio (e.g. 1536×1024) to fill horizontal space better; current 1:1 leaves cream side margins
- Consider adding a timeline visual (weeks 0–30 with phase markers) below the hero
- Add QR code → patternatlas.press/sibo/doctor-questions for the matching pattern's doctor-question list
- Consider US Letter variant alongside A4 (UK/EU vs US printer paper)

## Brand infrastructure (`patternatlas.press`) — Matt's hands-on items

- [x] Domain registered at Porkbun
- [ ] Move DNS to Cloudflare (free DNS + DDoS + edge) — ~15 min
- [ ] Set up email: `hello@patternatlas.press` via Resend (SPF/DKIM/DMARC) — ~30 min
- [ ] Create Pattern Atlas Stripe account (brand-owned, not personal) — ~30 min
- [ ] Create Pattern Atlas Meta Business Manager + ad account (brand-owned) — ~30 min
- [ ] Brand site landing page at `patternatlas.press/`
- [ ] SIBO product page at `patternatlas.press/sibo`

## Landing page / funnel (`products/sibo-stories/landing/`)

- [ ] Scaffold Next.js App Router app (mirror acid-reflux-ebook layout)
- [ ] Hero — primary hook angle "Ten paths to SIBO recovery, ranked by what's actually working"
- [ ] Methodology section (what's in the book, the ranked-by-evidence frame)
- [ ] Lead-magnet opt-in: "SIBO Recovery Map" (the 1-pager)
- [ ] Embed preview PDF download / "look inside" link
- [ ] Pricing block + Stripe Checkout integration
- [ ] Refund policy + disclaimers (per [`COMPLIANCE.md`](COMPLIANCE.md))
- [ ] Vercel deploy + verify LCP <1.8s, CLS <0.05

## Email (`products/sibo-stories/email/`)

- [ ] Lead-magnet delivery email (signed-URL magic link via Resend)
- [ ] Welcome sequence: 6 emails over 10 days (story tease + research tease + offer)
- [ ] Cart-abandonment recovery (15–25% recovery rate is the target)
- [ ] Post-purchase delivery email (signed-URL for the ebook)
- [ ] Post-purchase nurture sequence (review request, reflux cross-sell when book #2 ships)

## Ads (`products/sibo-stories/ads/`)

- [ ] Compliance pre-check of ad copy against [`COMPLIANCE.md`](COMPLIANCE.md) banned-word list
- [ ] Draft 4–6 variants of primary hook (ranked-by-what-works)
- [ ] Draft 4–6 variants of pain-mirror hook (stop refreshing r/SIBO)
- [ ] Build secondary backup ad account before launch (SIBO has higher account-ban risk than typical wellness)
- [ ] Pinterest pin set (15–25 pins, evergreen)

## Analytics + loop ([`ANALYTICS.md`](ANALYTICS.md), [`LOOP.md`](LOOP.md))

- [ ] PostHog project created + events instrumented per ANALYTICS.md
- [ ] Meta Pixel + CAPI server-side end-to-end test (test purchase visible server-side)
- [ ] Stripe webhook → PostHog event piped through
- [ ] Write `LOOP.md` with conservative thresholds for first 7 days
- [ ] Build `landing/lib/loop/*` modules (meta-ads, posthog-api, stripe-stats, decisions, execute, journal)
- [ ] Manual cron trigger for 2–3 days before scheduled (per CLAUDE.md step 9)

## Launch readiness checklist (run before turning on paid traffic)

- [ ] Three sources of truth wired (Meta + PostHog + Stripe)
- [ ] All compliance disclaimers visible (landing footer, checkout, book front-matter)
- [ ] Refund policy linked from landing + checkout
- [ ] Cookie consent banner live for EU traffic
- [ ] Email sequence written + Resend deliverability test
- [ ] First 7 days of cron runs reviewed manually before scheduled mode
