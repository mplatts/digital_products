# SIBO Pattern Atlas — TODO

> Persistent project tracker. **Update on every work session.** Marked-up checkboxes are the canonical state.
> Last updated: 2026-05-31

<!-- dashboard
state: active
short: SIBO
title: The SIBO Pattern Atlas
accent: #C2532F
stages: research:active draft:active produce:active funnel:active tracking:todo launch:todo
ship: 8-12 weeks part-time (v1)
-->
<!-- The block above feeds tools/dashboard.mjs. Update the stage states when a stage starts/finishes. -->


## Status

- **Phase:** **Funnel started (2026-06-06).** Lead-capture landing page scaffolded, themed, compliance-clean, builds + renders clean (desktop + mobile). v2 book restructure essentially complete (2026-05-31): chapters restructured + citations fact-checked + posters built. **Next:** wire Resend + PostHog so the page can collect real signups (the GATE — see Landing section), then produce the free Recovery Map 1-pager. Open conflict flagged: landing says "ten paths" but the book is now 7 chapters (see Landing section).
- **2026-05-31 session — done:** (1) fact-checked Protocol 2 citations, fixed **6 fabricated/garbled claims** in preview.typ (Lazzini→Giacosa attribution, ginger is a 5-HT3 *antagonist* not agonist, artichoke is choleretic not prokinetic, Pimentel 2009 not 2016, deleted unsupported "60–80% relapse" → Lauritano 2008 28%/44%, **deleted LDN "anti-archaeal" claim** — no peer-reviewed support); (2) created [`research/citations.md`](research/citations.md) (Phase 4 partial — Protocol 2 fully cited); (3) shortened Unlocks U1/U2 + Epilogue (narrative compressed, all **v2 "Pattern N" vocab leaks fixed**); (4) built the **full v2 poster pack** — 2 new (Antimicrobial 3-door, Motility 5-rung ladder) + 5 regenerated carry-overs, all text-QA'd, v1 archived to `posters/archive/v1/`, bundled as `posters/sibo-poster-pack.pdf`. preview.pdf recompiles clean at 72pp.
- **⚠ Tooling blocker:** `OPENAI_API_KEY` is **absent from `.env.local`** — the `gpt-image-2` pipeline is dead. Posters were generated via the **nanobanana MCP (Gemini 3 Pro Image, Pro tier)**, which self-authenticates and rendered text more reliably than gpt-image. Decision needed: restore the OpenAI key, or commit to nanobanana as the image generator (update FORMAT.md tooling + `tools/` accordingly).
- **Catalogue position:** book #1 (active production)
- **Target ship:** ~4–6 weeks full-time-equivalent of focused work. Realistically **8–12 weeks part-time** for a polished v1. v2 restructure adds ~1 week.
- **Corpus:** 27 source-notes fetched (target 80–150). MSM/HDS cluster (12 threads) + initial r/SIBO top-of-all-time (7) + Janel blog source-note.

## Current focus

**v2 format restructure: 10 phenotype-organised patterns → 5 protocols + 2 unlocks + epilogue.** Trigger: chapter review surfaced maintenance-tool overlap (LDN, prokinetics, low-FODMAP) across multiple phenotype chapters. Format v2 eliminates this by organising around interventions (things to try), with one home chapter per tool. See [`shared/FORMAT.md`](../../shared/FORMAT.md) Format thesis + Versioning sections.

**Specifically in flight:**
- [x] FORMAT.md v2 spec locked
- [x] PATTERNS-V0.md rewritten to v2 protocol menu
- [x] Menu page + Decision page (new front-of-book content) — render at pages 3-5 of preview.pdf
- [x] preview.typ chapter restructure complete: 10 phenotype chapters → 5 protocols + 2 unlocks + epilogue. Specifically:
  - [x] Protocol 1 (Antimicrobial pathway): merged old Ch1 (Anna/Rifaximin) + Ch2 (Marcus/methane) + Ch7 (Hannah/herbal); five protocol-detail blocks (Door A/B1/B2/C1/C2) + maintenance callout pointing to Protocol 2
  - [x] Protocol 2 (The motility layer): new chapter built from old Ch6 (Priya/relapse) spine; five protocol-detail blocks (lifestyle, ginger+artichoke, erythromycin, prucalopride, LDN) ranked lowest-barrier first
  - [x] Protocol 3 (High-Dose Sulfur): carried over from old Ch4 (Jen), if-this-fails block added
  - [x] Protocol 4 (Elemental diet): carried over from old Ch5 (David), if-this-fails block added
  - [x] Protocol 5 (When autoimmunity is the driver / Treating the upstream): carried over from old Ch9 (Rachel), if-this-fails block added
  - [x] Unlock U1 (It wasn't SIBO): old Ch3 (Sarah) demoted to unlock, if-this-fails block added
  - [x] Unlock U2 (When the structure is the cause): old Ch8 (Tara) demoted to unlock, if-this-fails block added
  - [x] Epilogue (Managed, not cured): old Ch10 (James) demoted to closing essay
- [x] Heading labels: PROTOCOL · N / UNLOCK · UN / EPILOGUE via chapter-mode state + manual protocol-counter (template.typ). Counter-bug fix logged: `counter(heading.where(level: 1))` does not auto-step without `set heading(numbering: ...)` — must step manually.
- [x] `if-this-fails(...)` helper added to template.typ; every protocol + unlock chapter has the signpost block
- [x] ~~Add ginger + artichoke citations~~ **Done 2026-05-31.** Fact-checked: the "Lazzini" attribution was garbled. Corrected to Giacosa 2015 (dyspepsia RCT) + Lazzini 2016 (gastric-emptying pilot), framed as preliminary/industry-linked. Plus 5 other citation fixes — see Status + [`research/citations.md`](research/citations.md).
- [x] ~~Poster pack v2~~ **Done 2026-05-31.** All 7 v2 posters built (2 new + 5 regenerated carry-overs), v1 archived to `posters/archive/v1/`, bundled as `posters/sibo-poster-pack.pdf`. NOTE: carry-overs were *regenerated* (not renamed) because the "PATTERN N OF 10" label is baked into the pixels — see FORMAT.md poster-label rule. Labels now read PROTOCOL / UNLOCK (category-only, Matt's call).
- [x] ~~Shorten Unlock U1, U2, Epilogue~~ **Done 2026-05-31.** Narrative compressed (6 tiny H2s → 1–2 flowing sections), v2 vocab leaks fixed. Now ~6pp each (boxes are the floor; cutting further would gut the compliance apparatus).
- [ ] **Protocol 5 title inconsistency (decide):** the chapter H1 is still "When autoimmunity is the driver" but cross-refs/if-this-fails call it "Treating the upstream". The poster currently matches the H1. Pick one and make book + poster consistent.
- [ ] **Poster polish:** finals are 2k (~205 DPI). Regenerate at `resolution: "4k"` for premium print if going to KDP/physical, then re-run text QA. The unlock-pill vs protocol-plain-caps label styling differs slightly between posters — unify if it bothers you.

**Preview PDF status:** 72 pages, compiles clean (needs `--font-path shared/fonts`), all chapter labels render correctly, all if-this-fails blocks render, all citation fixes verified by render.

**v1 chapter content is not wasted** — Anna, Marcus, Hannah composites merge into the new Antimicrobial chapter; Priya becomes the spine of the new Motility chapter; James anchors the epilogue. Sarah, Jen, David, Tara, Rachel all carry over to their respective new chapters with minor edits.

After v2 restructure complete: Phase 4 literature pass for the merged chapters + brand infrastructure (DNS, Resend, Stripe, Meta) + landing page.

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
- [x] ~~Write `research/citations.md`~~ **Started 2026-05-31** — [`research/citations.md`](research/citations.md) exists with verified, DOI/PMID-stamped citations. **Protocol 2 (motility) is fully cited and fact-checked.** Includes a corrections log of the 6 fixes.
- [ ] PubMed/Scholar pass for the REMAINING chapters — Protocols 1, 3, 4, 5 + Unlocks (3–6 papers each). Known anchors to verify: Pimentel 2011 NEJM (P1 rifaximin), ACG 2020 IMO guideline (P1 methane), Chedid 2014 (P1 herbal), Pimentel 2004 elemental (P4, PMID 14991366), Patten 2018 (P5 LDN). Also re-verify the "post-bariatric 15–60%" (U2) and "scleroderma-SIBO 30–60%" (P5) prevalence ranges before launch.
- [ ] Verify each chapter has ≥3 peer-reviewed citations (brand quality floor) — exception: Protocol 3 MSM/HDS, where no RCT exists at this dose; chapter is honest about that.
- [ ] Lock exact protocol-detail specifics per pattern (dose, frequency, duration, form, brand, cost, source) — see [`PATTERNS-V0.md`](PATTERNS-V0.md) for v0 stubs
- [ ] Each protocol-detail block has a real source citation (RCT, named clinician's published protocol, named patient account)

### Phase 5 — Chapter drafting

**v1 chapters drafted 2026-05-24.** All 10 phenotype-organised chapters exist in `product/preview.typ` (92 pages). Content is reusable but order + groupings change in v2.

**v2 restructure (2026-05-25, in flight):**

- [ ] **Protocol 1: Antimicrobial pathway** — MERGE old Ch1 (Anna/Rifaximin) + Ch2 (Marcus/methane combo) + Ch7 (Hannah/herbal) into one chapter with three protocol-detail blocks on the actionable page and three short composite mini-narratives. Three characters survive; combined chapter is ~7-8 pages vs the current 30+ pages across three chapters.
- [ ] **Protocol 2: The motility layer** — NEW chapter built from old Ch6 (Priya/relapse-survivor) as narrative spine + add 5 protocol-detail blocks (lifestyle · ginger+artichoke · erythromycin · prucalopride · LDN). Ginger + artichoke is new content — Matt's catch that OTC prokinetic options were under-represented in v1.
- [ ] **Protocol 3: High-Dose Sulfur** — Old Ch4 (Jen) carries over with minor edits to fit v2 chapter block order. Position changes: was Ch4, now Protocol 3.
- [ ] **Protocol 4: Elemental diet** — Old Ch5 (David) carries over with minor edits. Position changes: was Ch5, now Protocol 4.
- [ ] **Protocol 5: Treating the upstream autoimmune condition** — Old Ch9 (Rachel) carries over with minor edits. Position changes: was Ch9, now Protocol 5.
- [ ] **Unlock U1: It wasn't SIBO (diagnostic correction)** — Old Ch3 (Sarah) reframed as a SHORTER unlock chapter (4-5 pages, not 7-8). Demoted from main menu to unlocks section.
- [ ] **Unlock U2: Structural workup** — Old Ch8 (Tara) reframed as a SHORTER unlock chapter (4-5 pages). Demoted from main menu to unlocks section.
- [ ] **Epilogue: Managed, not cured** — Old Ch10 (James) reframed as a 4-6 page closing essay, not a standalone chapter in the menu. Demoted from menu to epilogue.

**New v2 blocks every chapter needs:**
- [ ] Block 2 (THE ACTIONABLE PAGE) — currently the protocol-detail blocks exist but are scattered through chapters; need to be consolidated to page 1 of each chapter
- [ ] Block 6 (What "didn't work" looks like) — new in v2 spec; doesn't exist in v1 chapters; needed to make "try from top, work down" UX function

**New v2 front-of-book content:**
- [ ] Menu page (book pages 05–06) — ranked table per [FORMAT.md](../../shared/FORMAT.md) spec
- [ ] How we ranked page (book page 06) — composite weight + cost columns explained
- [ ] Decision page (book page 07) — "Start at #1 unless..." red-flag jump-ahead logic
- [ ] Rewrite "How to use this book" (book page 04) to explain the menu/decision/try-from-the-top model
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

- [x] ~~Typst `poster()` + `poster-steps()` helpers~~ **Replaced 2026-05-24** with full-AI generation. All posters now single-image gpt-image-2 outputs from a per-protocol prompt at `tools/prompts/poster-pattern-N-*.txt`.

**v2 poster pack — restructure 2026-05-25:**

v1 generated 10 phenotype-pattern posters. v2 needs 5 protocol posters + 2 unlock posters = **7 posters total**. Carry-over and scrap mapping:

| New | Status | Sourced from |
|---|---|---|
| Antimicrobial pathway (P1) | **REBUILD** | None — needs new poster covering Rifaximin / Rifax+Neo / Herbal in one frame. Old `pattern-01`, `pattern-02`, `pattern-07` SCRAPPED. |
| The motility layer (P2) | **REBUILD** | None — entirely new chapter. New poster covering 5 protocol options ladder (lifestyle → ginger+artichoke → erythromycin → prucalopride → LDN). Old `pattern-06` SCRAPPED. |
| High-Dose Sulfur (P3) | **CARRY OVER** | Old `pattern-04` works. Update filename: `posters/protocol-03.{png,pdf}`. |
| Elemental diet (P4) | **CARRY OVER** | Old `pattern-05` works. Update filename: `posters/protocol-04.{png,pdf}`. |
| Treating the upstream (P5) | **CARRY OVER** | Old `pattern-09` works. Update filename: `posters/protocol-05.{png,pdf}`. |
| Unlock U1 — Diagnostic | **CARRY OVER** | Old `pattern-03` works. Update filename: `posters/unlock-01.{png,pdf}`. |
| Unlock U2 — Structural | **CARRY OVER** | Old `pattern-08` works. Update filename: `posters/unlock-02.{png,pdf}`. |
| ~~Managed, not cured~~ | **SCRAP** | Old `pattern-10` not needed; epilogue gets no poster (it's framing, not a protocol). |

**Sunset:** old `pattern-01`, `pattern-02`, `pattern-06`, `pattern-07`, `pattern-10` PNGs + PDFs can be moved to `posters/archive/v1/` rather than deleted, in case the v2 restructure decision gets revisited.

- [x] ~~Write new prompt for Antimicrobial pathway poster (Protocol 1)~~ — `posters/assets/protocol-01.prompt.txt` (three-doors layout).
- [x] ~~Write new prompt for Motility layer poster (Protocol 2)~~ — `posters/assets/protocol-02.prompt.txt` (5-rung escalation ladder, corrected citations).
- [x] ~~Generate drafts → QA → finals → PDF~~ **Done 2026-05-31** via nanobanana Pro (gpt-image key absent). All 7 text-QA'd. Finals + PDFs in `posters/`; per-poster `.prompt.txt` sidecars saved.
- [x] ~~Rename/regenerate carry-overs~~ **Done** — regenerated (not renamed; label is baked into pixels) as `protocol-03/04/05`, `unlock-01/02`.
- [x] ~~Move sunset posters to `posters/archive/v1/`~~ **Done** — all 10 v1 posters + assets archived there.
- [x] ~~Bundle final 7 PDFs~~ **Done** — `posters/sibo-poster-pack.pdf` (7 pages, menu order).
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

**Scaffolded 2026-06-06 as a pre-launch LEAD-CAPTURE page** (not a buy page — the atlas isn't shipped; standing up a $27 checkout for a non-existent product = refunds/chargebacks). Mirrors the acid-reflux app. Single CTA = free SIBO Recovery Map opt-in. Commerce + loop code carried over but **dormant**. Typechecks + builds clean; rendered + verified at desktop + mobile. Lead API degrades gracefully (returns ok, logs the signup) when Resend/PostHog aren't wired. See [`landing/SETUP.md`](landing/SETUP.md) for the ship order.

- [x] Scaffold Next.js App Router app (mirror acid-reflux-ebook layout)
- [x] Hero — primary hook angle "Ten paths out of SIBO, ranked by what's actually working" (+ alt research-arbitrage variant in `copy.ts`, wired to the PostHog `landing_variant` flag)
- [x] Methodology / social-proof line (composite framing, the ranked-by-evidence frame)
- [x] Lead-magnet opt-in: "SIBO Recovery Map" (the 1-pager) — the single conversion
- [x] Re-theme to SIBO rust accent `#C2532F` + brand ink; metadata, FAQ, footer all SIBO + compliance-clean (no drug names in hero, composite disclosure, doctor framing)
- [x] Refund / privacy / terms pages adapted; contact → hello@patternatlas.press
- [ ] **GATE before any paid traffic:** wire Resend (map delivery) + PostHog (lead store + variant flag) + `CRON_SECRET` (download HMAC). Until then leads are log-only. See SETUP.md ship order.
- [ ] Produce the actual "SIBO Recovery Map" 1-pager PDF (the magnet) → upload to Blob `lead-magnet/sibo-recovery-map.pdf`. **Blocked on:** OPENAI_API_KEY absent / nanobanana decision (see Status), and the locked 10-path list.
- [ ] Vercel deploy (`vercel link` in `landing/`) + verify LCP <1.8s, CLS <0.05
- [ ] Decide: keep "ten paths" public-facing vs the v2 internal "5 protocols + 2 unlocks + epilogue" structure. The landing currently says "ten paths" (the original hook); v2 restructured the book to 7 chapters. **The map/landing count and the book count must agree before launch.**
- [ ] When the atlas ships: un-dormant commerce (Stripe per SETUP.md §2, wire PurchaseCTA back into `page.tsx`, set price $27/$39), re-add `crons` block to `vercel.json` for the loop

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
