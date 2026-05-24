# Acid Reflux — Retrofit to Pattern Atlas

> Status: **plan only, awaiting strategic decision** (see open question below).
> Last updated: 2026-05-23

## The honest problem

The reflux ebook is mid-build (~80% done) under the working title *"Quiet Nights,"* with Matt as the author and a personal-story format built around two research sources:

- The Karrfalt 2022 case report (the 90-second kneeling technique)
- The Tim Spector / ZOE microbiome diversity work (the 30-plants-per-week layer)

Plus Matt's own n=1.

This is a **single-protocol book.** It is not an atlas — it has one main routine, one secondary layer, and one person's lived experience. It is a *good* book in that format. It is *not* naturally a 10-pattern atlas of reflux recovery.

The decision Matt made on 2026-05-23 — *"change my reflux one to be this format too"* — assumed the retrofit was largely byline + cover. It is not. **Forcing single-protocol content into the canonical 10-pattern Pattern Atlas template means one of three things:**

1. Stretching Karrfalt + ZOE into 10 sub-variants — artificial and weak. Readers will notice.
2. Researching 9 other reflux recovery patterns (lifestyle approaches, PPI-tapering protocols, surgical considerations, dietary regimes, etc.) and writing them — that is *another full book's worth of work,* 6-8 weeks.
3. Misrepresenting a single-protocol book as an atlas — bad-faith product, worst option.

None of these are great. So we need a fourth option.

## The fourth option: introduce a "Pattern Atlas Brief" sub-format

Many chronic conditions will resist the 10-pattern atlas mould — sometimes the literature only supports one or two well-evidenced approaches, sometimes a single protocol genuinely is the right product. Forcing every condition into the atlas format would either pad weak research or skip publishable books entirely.

**Proposal:** introduce a second product line under the Pattern Atlas brand.

| Format | Atlas | Brief |
|---|---|---|
| Length | 80–120 pages | 30–50 pages |
| Patterns | 10 (default) | 1–3 |
| Structure | Full atlas template | Compressed: single deep dive with full research/cautions/doctor-questions support |
| Title template | "The [Condition] Pattern Atlas" | "Pattern Atlas Brief: [Subject]" |
| Price | $27 launch / $39 evergreen | $9 launch / $14 evergreen |
| Time to ship (after first) | 4–8 weeks | 1–2 weeks |
| Examples | SIBO, IBS, Crohns, CFS, long COVID, fibromyalgia | Reflux (Karrfalt protocol), the elemental diet, low-FODMAP reintroduction, gut-microbiome diversity |

This **expands** the catalogue strategically rather than constraining it:

- Briefs ship faster → faster catalogue growth → faster cross-sell network effects.
- Briefs are an entry-price product → lower-friction first purchase → upsell to Atlas titles.
- Briefs handle conditions with weak literature *honestly* (one well-researched intervention is one well-researched intervention).
- The reflux book is naturally a Brief — Karrfalt is the protocol, ZOE is the layer, that's the book.

## Three strategic options for reflux

### A) Full atlas retrofit (force-fit)
Research and write 9 additional reflux recovery patterns alongside the existing Karrfalt content. Result: "The Reflux Pattern Atlas," ~100 pages.

- **Effort:** 6–8 weeks of new research + writing
- **Risk:** dilutes the existing good content with weaker patterns; the audience for reflux is mostly looking for *what works,* not a taxonomy
- **Strategic value:** keeps the catalogue format-pure
- **Honest assessment:** the most expensive option for the lowest content gain

### B) Brief sub-format (recommended)
Reframe reflux as "Pattern Atlas Brief: The Reflux Routine" (or similar). Keep the existing content. Update structurally to match the Brief template (which we'd define alongside the retrofit). New cover + brand byline + minor restructuring.

- **Effort:** ~1.5 weeks (template adaptation + cover swap + content restructure to Brief structure + byline removal)
- **Risk:** introducing a new sub-format adds a tiny amount of brand-architecture complexity; pays for itself within 2 future titles
- **Strategic value:** unlocks faster catalogue growth, gives the brand a second product type, expands what conditions can ship under the brand
- **Honest assessment:** the smartest play; aligns brand-consistency with publishing reality

### C) Ship reflux as-is, decide format question later
Keep "Quiet Nights" essentially as-is. Byline change to Pattern Atlas. Cover swap to brand styling. *Don't* call it an atlas or a brief — just publish under the brand as a standalone, deal with the format question after launch data.

- **Effort:** 3–5 days (byline + cover + brand front-matter only)
- **Risk:** introduces a third semi-detached product type into the brand right at launch; confuses readers and future cataloguing
- **Strategic value:** ships fastest; gets reflux launch data into the loop quickest
- **Honest assessment:** good if speed is the only priority, but trades brand clarity for it. The format question doesn't get easier later.

### Open question for Matt

**Pick A, B, or C.** Recommend B. If B, I'll write the Brief format spec into `shared/FORMAT.md`, add a `brief()` variant to `shared/template.typ`, and execute the retrofit in roughly two weeks.

---

## If we go with B (the recommended path): retrofit inventory

This is the change list — assumes Matt picks the Brief sub-format.

### Brand + identity changes
- [ ] Title change: *"Quiet Nights"* → *"Pattern Atlas Brief: The Reflux Routine"* (or similar — open to other Brief naming)
- [ ] Byline change: *Matt Platts* → *Pattern Atlas* (everywhere: cover, half-title, colophon, ebook metadata, landing page, ad copy)
- [ ] Cover swap: existing photographic cover (`assets/cover-v1.jpg`) → brand-styled deep ink cover via `shared/template.typ`
- [ ] Reflux accent colour: deep amber/honey `#B8861B` (already defined in `shared/template.typ` as `accents.reflux`)

### Format changes (Brief structure — to be specified)
- [ ] Brief structure spec written into `shared/FORMAT.md` (target: 30–50 pages, 1–3 deeply-researched protocols, full research + cautions + doctor-questions support, no "10-pattern atlas overview")
- [ ] `shared/template.typ` gets a `brief()` wrapper alongside `book()`, reusing all block helpers
- [ ] Restructure existing reflux content into Brief blocks:
  - Cover → half-title → colophon → how-to-read → methodology → red-flag page
  - Section 1: The Karrfalt routine (composite framing? See content question below) + fact box + research box + cautions + doctor-questions
  - Section 2: The gut-diversity layer + fact box + research box + cautions + doctor-questions
  - Citations appendix → about Pattern Atlas → catalogue

### Content question to resolve
Matt's own n=1 currently anchors the reflux book. Under the brand-byline model, his personal story becomes orphaned. Options:

- **Composite-style rewrite:** Matt's experience becomes one of the source stories that informs a "composite" framing — losing the "Matt's own story" credibility but consistent with the brand methodology.
- **"From the editor" framing:** Keep the personal anchor but attribute it to an anonymous Pattern Atlas editor: *"One of our editors had reflux for X years..."* — keeps the emotional weight, less misleading than full omission.
- **Drop the personal frame entirely:** Cut Matt's lived experience from the book; the Karrfalt research + ZOE work carries it on its own merit.

Recommendation: middle option (editor framing). Keeps the emotional credibility, doesn't require Matt to be the brand's face, doesn't make us strip narrative anchor from a working book.

### Landing-page changes
- [ ] Author/byline references swap to brand
- [ ] Hero copy needs review — current ad-hook angles (*"the nightly routine that quieted my reflux"*) work for a personal byline; they need slight reframing for brand voice. Likely: *"The 90-second routine that quieted hundreds of reflux nights — and the research behind it."*
- [ ] Methodology / about-Pattern-Atlas section added
- [ ] Catalogue mention (SIBO Pattern Atlas as "coming soon")

### Ad-copy changes
- [ ] Existing hooks (`ads/hook-1-nightly-routine.md`, `hook-2-five-years-of-tums.md`, `hook-3-foods-i-cut.md`) need re-voicing for brand — first-person *"my reflux"* → *"hundreds of reflux sufferers' nights"* or similar
- [ ] Compliance review of restructured copy against `COMPLIANCE.md` (likely all still passes, but verify)
- [ ] Ad account configuration: if a new brand-controlled Meta ad account is wanted, build it before relaunch

### Email sequence
- [ ] Welcome sequence + cart-abandon emails re-voiced for brand
- [ ] Sender identity (`from:` address) swap to Pattern Atlas domain (TBD — see brand domain question below)

### Infrastructure
- [ ] Stripe product/price updated with new title
- [ ] Resend sender domain set up (Pattern Atlas brand domain TBD)
- [ ] Vercel Blob delivery package re-titled

### Infrastructure decisions
- [x] **Domain for Pattern Atlas: `patternatlas.press`** (registered at Porkbun 2026-05-24).
- [ ] **DNS configuration.** Move nameservers to Cloudflare for free DNS + DDoS + edge caching. Or stay with Porkbun's nameservers and add records there. Cloudflare is the better long-term play; ~5 minutes to migrate.
- [ ] **Brand site vs per-product subdomains.** Decision: brand site lives at root (`patternatlas.press/`), product landing pages at `/sibo`, `/reflux`, etc. — single domain, shared trust surface, shared email list. *Not* per-product subdomains (splits SEO + trust).
- [ ] **Email sender identity.** Set up `hello@patternatlas.press` via Resend. SPF/DKIM/DMARC records required for deliverability.
- [ ] **Stripe account under Pattern Atlas brand** (separate from any personal-name account).

## Estimated effort breakdown (if Matt picks B)

| Workstream | Days | Notes |
|---|---|---|
| Write Brief format spec into shared/FORMAT.md | 0.5 | Documents the Brief alongside Atlas |
| Add `brief()` variant to shared/template.typ | 0.5 | Reuses all block helpers |
| Restructure reflux content into Brief blocks | 3 | Karrfalt + ZOE → Brief sections; restructure Matt's narrative into editor framing |
| New cover design + render | 0.5 | Uses brand template |
| Landing page voice update + brand surfaces | 2 | Hero, methodology section, byline, brand mark |
| Ad copy re-voicing + compliance review | 1 | All three current hooks |
| Email sequence re-voicing | 1 | Welcome + cart abandon |
| Domain + infrastructure (Resend, Stripe, Vercel) | 1 | Depends on domain registration speed |
| Buffer for unknowns + review | 2 | |
| **Total** | **~11 working days (~2.2 weeks)** | |

This assumes single-person focus on retrofit. Parallel work on SIBO planning continues to be cheap (planning docs).

## What this retrofit does NOT do

- It does not change the reflux content's substance — Karrfalt + ZOE remain the spine.
- It does not change the compliance posture — every claim in [COMPLIANCE.md](./COMPLIANCE.md) still applies.
- It does not change the audience hypothesis or channel plan.
- It does not affect the optimisation-loop infrastructure (Meta Marketing API, PostHog, Stripe stats) — those are brand-agnostic.
