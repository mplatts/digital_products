# Canonical ebook format spec

> The shared structural + visual template every book in the catalogue follows.
> Last updated: 2026-05-25 (v2 — intervention-led menu format)

This spec is the leverage. Every condition-specific book (SIBO, reflux, CFS, LPR, Crohns, IBS, …) is an instance of this template with its content swapped in. Format consistency across the catalogue is what lets one reader trust the next book without re-validating the source.

**Status:** v1. Will iterate after SIBO + reflux ship. Lock the structure, refine the styling.

---

## Format thesis

What we are: a publishing brand that gives readers with a chronic condition **a ranked menu of interventions to try, top to bottom** — drawing on (a) publicly shared patient stories and (b) the peer-reviewed research literature — presented as a structured, beautifully-designed atlas the reader can bring to their own clinician.

**The reader's mental model:** "I have [condition]. I've been searching protocols for ages. Just give me a ranked list of what's worth trying, in what order, with what I need to know to try each one safely." The book opens with a 1-2 page menu, ranked. The reader picks #1, reads that chapter, tries it. If it fails, they move to #2.

This re-centres the format around **interventions** (things to try), not phenotypes (kinds of patient). The toolkit for any chronic condition is finite; the protocols overlap less than the patient experiences do. Organising around interventions means each chapter is a distinct thing the reader can attempt, with no "didn't I just read this?" repetition.

What we are not: medical professionals. Not curing, treating, or healing anything. Not platforming pseudoscience. Not reproducing anyone's individual story.

The format must telegraph this positioning visually and structurally on every page.

*Historical note:* original framing was "patterns of recovery from chronic conditions" — organised by phenotype. Rewritten 2026-05-25 after observing that phenotype-organised chapters share the same maintenance toolkit (prokinetics, LDN, low-FODMAP), producing visible repetition across the book. Intervention-led framing eliminates this by giving each shared tool exactly one home chapter.

---

## Book architecture

Every book is built from these blocks in this order:

```
01  Cover                                  brand-styled, condition title + accent colour
02  Half-title page                        brand mark, book title, edition
03  Copyright / colophon                   brand, year, ISBN if registered

04  How to use this book                   1 page — the menu/decision/try-from-the-top model explained
05  THE MENU                               1–2 pages — ranked protocol list, table form, scannable in 30s
06  HOW WE RANKED                          1 page — composite weight (evidence + adoption) + safety/cost notes
07  THE DECISION PAGE                      1 page — "Start at #1 unless [red flag] — then jump to chapter Y"
08  Red-flag / see-a-doctor-now            1 page — condition-specific symptoms that require immediate care
09  Methodology disclosure                 1 page — composites are synthesised, source process, citations
10  Glossary (front-loaded)                2–4 pages — defining terms up front so body chapters flow

11  Protocol chapters (TREATMENTS)         N chapters ordered by composite evidence weight
                                           (see Protocol Chapter spec below)
12  Unlock chapters (CHECK FIRST IF...)    1–3 short chapters — diagnostic correction, structural workup,
                                           autoimmune workup — things to check when treatments keep failing.
                                           Shorter than protocol chapters (4–5 pages each).

13  Cross-protocol reference table         1–2 pages — side-by-side: protocol × evidence × cost × timeline
14  Questions for your clinician           printable worksheet condensed from per-chapter doctor-questions
15  Citations appendix                     full reference list, every cited paper with DOI

16  EPILOGUE — Managed, not cured          4–6 pages — for readers who exhaust the menu. The destination
                                           chapter: framing, lifestyle layer, long-term outlook.
17  About the brand                        1 page
18  Other books in this catalogue          1 page — cross-sell to other titles
```

**Default N protocol chapters per book = 5–8.** The number is determined by the toolkit, not a marketing constraint. SIBO has ~6 distinct treatment interventions + 3 unlocks. Reflux has ~7 treatments + 1 unlock. CFS will have ~6–7. Force-fitting to ten produces overlap, which is what this format explicitly fixes.

**Why protocols, not patterns:** the consumer ask is "what do I try?" not "which kind of patient am I?" Phenotype-organised books make the reader self-diagnose before they can use the book. Intervention-organised books let the reader start at #1 and work down. This is the format's actual leverage.

**Protocols are ordered by composite evidence weight.** The reader's primary question is "what is most worth trying first?" Ordering by weight answers that on the table of contents. Cost / Rx-required / barrier are shown as columns in the menu so the reader can make their own trade-off but the *ranking* is evidence-led. See *How we ranked* (page 06) and the per-chapter evidence dossier below.

**Unlock chapters are separated from protocols.** They're not "treatments to try" — they're checks ("did you confirm it's actually SIBO?", "have you imaged for structural causes?", "do you have an autoimmune condition driving this?"). The menu signposts them: "If you've tried #1 and #2 and they didn't work, read the Unlocks section before trying #3."

---

## The Menu (page 05) — spec

The menu is the single most important page in the book. It is the buyer-promise made literal.

**Format:** a table that fits on 1–2 pages. Each row is one protocol chapter. Columns:

| # | Protocol | Evidence | Adoption | Cost | Rx? | Try if... | Page |
|---|---|---|---|---|---|---|---|
| 1 | Rifaximin | ★★★★★ | ★★★★★ | $$$ | Rx | first-line, H₂-dominant | 28 |
| 2 | Rifaximin + Neomycin | ★★★★ | ★★★ | $$$ | Rx | methane-dominant (IMO) | 36 |
| 3 | Herbal (Candibactin / Dysbiocide) | ★★★ | ★★★ | $$ | OTC | antibiotic-averse, post-C-diff | 44 |
| 4 | The motility layer | ★★★★ | ★★★★ | $–$$$ | Mixed | relapse prevention / round 2 | 52 |
| 5 | Elemental diet | ★★★★ | ★★ | $$$$ | Supervised | refractory after kill phases | 60 |
| 6 | High-Dose Sulfur (MSM) | ★ | ★★ | $ | OTC | H₂S phenotype | 68 |
| — | **Unlocks** (if treatments keep failing) | | | | | | |
| U1 | It wasn't SIBO (diagnostic redo) | — | — | $$ | Rx | recurrent relapse | 78 |
| U2 | Structural workup | — | — | $$ | Rx | post-surgical, gastroparesis | 84 |
| U3 | Autoimmune driver workup | — | — | $$ | Rx | Hashi/scleroderma/post-COVID | 90 |

**Design rules:**
- The menu is **the table of contents**, not in addition to one. Page numbers on the right are the navigation.
- One row per chapter. No nested sub-options in the table — those live inside each chapter.
- Evidence stars and adoption stars come from the same composite formula used for ranking. Both shown so the reader sees the basis.
- Cost column uses `$ / $$ / $$$ / $$$$` (rough monthly cost in USD; defined on the *How we ranked* page).
- "Rx?" column: `OTC` / `Rx` / `Supervised` / `Surgical`. One word, scannable.
- "Try if..." is the *only* phenotype hint. One short clause per row. Reader who matches the clause should consider that row higher in their personal order; reader who doesn't match still tries top-down as default.
- Unlocks are visually separated with a divider row and prefixed `U1, U2…` so they're never confused with the ranked treatment menu.

---

## The Decision Page (page 07) — spec

One page. Decision-tree visual ideal; bullet list acceptable. Purpose: tell the reader when to *not* just follow the ranked order.

**Required content:**

- **Default:** "Start with #1. If it doesn't work after [protocol-specific timeline], move to #2. Keep going."
- **Red-flag jump-aheads** (3–6 bullets):
  - "If you've already tried #1 twice with no lasting result → read U1 (diagnostic redo) before trying #3"
  - "If you have a diagnosed autoimmune condition (Hashimoto's, scleroderma, post-COVID) → read U3 first"
  - "If you've had abdominal surgery, gastroparesis, or imaging-confirmed structural cause → read U2 first"
  - "If you cannot take antibiotics (C-diff history, intolerance) → start at #3 instead of #1"
- **Stop-and-see-a-doctor flags:** "Blood in stool, unintended weight loss, fever, severe pain → see your doctor before trying anything in this book." (Mirrors the red-flag page; redundancy is intentional.)

The decision page exists because a flat ranked list under-serves readers who already know something about their situation. It's the bridge between "ranked menu" and "personalised order."

---

## Protocol chapter spec

Each protocol chapter is **6–8 pages**, with the following blocks **always in this order**. The defining shift from the v1 ("pattern chapter") spec is that **the actionable page comes first** — a reader who only reads page 1 of the chapter still has the dose, brand, cost, and timeline they need to talk to their doctor.

```
1. Protocol title page                     ~½ page
   - Protocol rank ("Try this 3rd")
   - Protocol name ("Herbal antimicrobials")
   - One-line summary ("Botanical alternative to Rifaximin; comparable normalisation rates")
   - Accent-colour band across top

2. THE ACTIONABLE PAGE                     1 page — the dose / brand / cost / timeline panel
   - One or more protocol-detail blocks stacked:
     * Dose, frequency, duration, form
     * Brand name (+ commercial disclosure where applicable, + generic equivalent + rough cost)
     * Where to get it (Rx route, OTC retailer, compounding pharmacy)
     * Typical timeline (when readers report seeing results; when to call it not-working)
   - Framed as *description* of what supporting stories / published protocols specify, not advice
   - This is the page the reader photographs to bring to their doctor — it must stand alone
   - Rendered via shared/template.typ `protocol-detail()`
   - Multiple protocol-detail blocks per chapter where the protocol has sub-options
     (e.g. Antimicrobial chapter: Rifaximin block + Rifaximin+Neomycin block + Herbal block)

3. Evidence dossier                        ~½ page, boxed at top of page 2
   - The transparent basis for this chapter's rank in the menu
   - Three rows, each with a 1–5 dot rating + one-line explanation:
     * IN OUR CORPUS    — N stories cite this as their primary recovery path
     * STORY RIGOUR     — median documentation quality across supporting stories
     * RESEARCH BACKING — strength of peer-reviewed support
   - Composite weight: `(corpus × 1.5) + rigour + research`, ties broken by corpus
   - Rendered via shared/template.typ `evidence-dossier()`

4. Why this works                          ~1 page
   - Mechanism, explained at brain-fog-friendly reading level
   - When it works best (subtype, phenotype, prior treatments tried)
   - When it doesn't (signpost to the next protocol the reader should consider)
   - Diagrams allowed here; full-bleed mechanism illustration optional

5. The composite                           2 pages, narrative prose
   - Fictional composite character (clearly labelled as composite at chapter open)
   - Reads like a feature article — beginning (where they were), middle (the protocol),
     end (where they are now)
   - Specifics about supplements/protocols are *described*, never prescribed
   - Cite research inline as footnotes [^1] when claims are made
   - Shorter than the v1 spec's 2–3 pages — trust-building, not the centrepiece

6. What "didn't work" looks like           ~½ page, boxed
   - How a reader will know this protocol isn't working for them
   - Timeline for calling it ("If after N weeks you don't see X, this isn't your pattern")
   - Explicit signpost to the next 1–2 chapters by number and title
   - This block is what makes the "try from the top, work down" UX function

7. What the research actually says         ~1 page
   - 3–6 peer-reviewed papers relevant to this protocol
   - Paraphrased findings (no verbatim quotes longer than 1 sentence)
   - DOI links for every citation
   - When studies disagree, say so explicitly

8. Cautions + interactions                 ½ page, boxed
   - Supplement/drug interactions to know about
   - Conditions / medications that make this protocol unsuitable
   - When professional supervision is required (e.g. elemental diet)
   - Commercial-disclosure note where the protocol developer also sells the supplement

9. Questions for your doctor               ½ page, numbered list
   - 5–8 specific questions a reader could bring to their next appointment about this protocol
   - Framed as *open* questions, not leading ones
     ("What would tell you that this protocol fits my case?" not "Should I take Rifaximin?")

10. Notes                                  ½ page, ruled lines
    - Printable space for the reader's own notes
    - Yes, even in the PDF — readers print these
```

A protocol chapter that omits any of blocks 1, 2, 3, 6, 7, 8, 9 is incomplete and not ready to publish. Blocks 4, 5, 10 are required-by-default but can be condensed if the protocol genuinely doesn't support them.

**On block 2 (The Actionable Page) — the most important rule:** the reader is buying the book to know *what to actually consider doing*. A chapter where the dose and brand are buried on page 4 fails the brief. The actionable page is the first content page (after the title) and contains every operational fact: dose, frequency, duration, form, brand, generic equivalent, cost, where to obtain it, timeline. *"Antimicrobial therapy"* is not a usable instruction; *"Rifaximin 550 mg three times daily for 14 days, then prucalopride 1 mg nightly indefinitely (alternative: ginger + artichoke extract 1 capsule before meals if Rx is a barrier)"* is. Specificity is required, framing as *"what the supporting stories report taking"* or *"what the published protocol calls for"* preserves compliance.

**On block 6 (What "didn't work" looks like) — new in v2 spec:** this block is the difference between a phenotype-organised book and an intervention-organised book. A phenotype book never needs to tell the reader to move on because each chapter is a *different patient*. An intervention book MUST tell the reader when to move on, because the reader is moving sequentially through interventions. Skipping this block leaves the reader stuck on one chapter, which defeats the purpose of the ranked-menu format.

### Practitioner-brand protocols — commercial disclosure + generic equivalents

Many SIBO and chronic-illness protocols are developed AND sold by the same practitioner (e.g. Dr. Kathleen Janel's HDS protocol → GI Janel One Powder; Dr. Allison Siebecker's biphasic diet → her materials and supplements; Metagenics Candibactin AR/BR sold through practitioner channels). Whenever the book describes a protocol where the developer also sells the product, the chapter **must** include:

1. **Brand name** stated clearly in the protocol-detail block (`brand_notes` field).
2. **Commercial disclosure** in the protocol-detail block or chapter-level cautions: a one-sentence note that the practitioner sells the supplement the protocol is built around.
3. **Generic equivalent** named alongside the branded option — what the active ingredient is, what reputable generic brands sell it, and a rough cost comparison if the difference is material.

The brand's posture: *"Name the brand. Disclose the commercial relationship. Note the generic equivalent and rough costs. Let the reader choose."* This is what reader-honest publishing looks like — practitioners deserve attribution for documenting protocols; readers deserve to know they can replicate them cheaper if they want.

This is not anti-practitioner. The convenience case for branded products (pre-blended co-factors, consistent sourcing, quality control) is real. The cost case for generics is also real. The book's job is to give the reader both sides and let them decide.

### Evidence dossier — methodology

The three dimensions:

| Dimension | What it measures | 1-dot | 5-dot |
|---|---|---|---|
| **In our corpus** | How many of the analysed stories cite this pattern as their primary recovery path | 1–3 stories | 30+ stories |
| **Story rigour** | Median documentation quality across those stories: do they include timeline, protocol details, side effects, ≥6mo follow-up? | "felt better, the end" | 12-mo+ follow-up, dosing, side-effects, clear cause-effect |
| **Research backing** | Strength of peer-reviewed support for the pattern | Anecdote, single case report | Multiple RCTs + consensus guideline |

Composite weight = `(in_corpus × 1.5) + rigour + research`. Corpus is weighted higher because the book is fundamentally about *what patients try and what's helping them in the wild* — research backing matters and is included in the composite, but a strong adherent base with weak peer-review (MSM/HDS at 30 g/day is the canonical example) belongs ranked higher than the strict RCT-count would suggest. Ties broken by corpus rating, consistent with the weighting philosophy.

*Historical note:* this formula replaced an earlier `corpus + rigour + (research × 2)` weighting on 2026-05-24. The original double-weighted research as a defence against ranking pseudoscience high. The recalibration acknowledges that the book's premise (the catalogue's actual promise to readers) is patient-experience synthesis backed by research, not the inverse. Pseudoscience exclusion is now handled separately via per-product `COMPLIANCE.md` exclusion lists — we don't need formula-level penalty to keep MMS / urine therapy / extended dry fasting out of the book.

**Honest framing for the reader:** the methodology page (09) explains that corpus counts are not population-level claims — they are signal about which protocols the patient community most commonly describes, not clinical prevalence. The reader gets a ranked menu of *what is most likely to be worth investigating* given current public + research signal, not a clinical prescription.

**Cost and barrier are not in the ranking formula — they are columns in the menu.** A reader who can't afford or access Rifaximin (Rx-only, ~$2,000 retail in US, lower with insurance) still needs to see it ranked #1 by evidence — and then see in the cost/Rx columns that this is a high-barrier #1. The decision page tells them they can start at #3 (herbal, OTC) if Rx is genuinely blocked. We do not fake-rank by barrier because that produces an order that doesn't match clinical evidence; we surface barrier as a visible trade-off and let the reader choose.

---

## Visual language

Brand styling specifics depend on the brand name (TBD). Locked decisions:

- **Type:** **Spectral** (serif body) + **Manrope** (sans display). Both Google Fonts, free, shipped in `shared/fonts/`. Compile commands must include `--font-path shared/fonts` for Typst to find them — see *Engine* section below for the canonical build command. Fallback chains in `shared/template.typ` still list Source Serif Pro / Inter etc. for portability if a teammate compiles without the font path, but the locked design intent is Spectral + Manrope.
- **Whitespace:** generous. The audience is reading on a screen at 2am with brain fog. Crowded layouts get bounced.
- **Accent colour:** one per book (see [open decision below](#open-decisions)). Used for: pattern title bands, fact-box borders, diagram strokes, callouts, footnotes, citation highlights.
- **Fact boxes:** subtle tinted block, accent-colour 8% opacity background, accent-colour left border 3pt.
- **Diagrams:** clean line-art, accent colour for active elements, neutral gray for context. No clip-art. No stock illustrations of "calm woman in hammock." Yes to: timelines, decision trees, schematic body diagrams, network graphs, comparison tables.
- **Photos:** none, except where strictly informational (e.g. a diagram showing what an elemental-diet packet looks like). No lifestyle photography. No before/after. No happy-eating-salad.
- **Cover:** brand mark + book title + accent-colour blocking. Generative imagery (nanobanana / gpt-image) only for *abstract* / *cartographic* / *schematic* covers — never people or stock-y compositions.
- **PDF metadata:** title, author = brand, condition tagged, no Matt's name anywhere.

---

## Engine

- **Typst** for the book itself (already in use for acid-reflux). Reuses cleanly across books via [`shared/template.typ`](./template.typ).
- **Canonical compile command** (from repo root): `typst compile --root . --font-path shared/fonts products/<slug>/product/<file>.typ`. The `--font-path shared/fonts` flag is required for Spectral + Manrope to be picked up; without it, Typst silently falls back to system fonts. Live-reload variant: `typst watch --root . --font-path shared/fonts products/<slug>/product/<file>.typ`.
- **nanobanana / gpt-image** for diagrams, schematic illustrations, cover art, and poster hero illustrations. Low-quality drafts first to nail composition, then high-quality finals.
- **Cross-book reference data** (citation list, glossary, brand boilerplate) lives in `shared/` and is imported into each book's Typst source so updates propagate.

---

## Poster pack (bundled buyer reward)

Every Pattern Atlas book ships with **a printable poster pack** — one A4 portrait poster per pattern (10 posters per book), bundled with the ebook at the same price point. Distributed as separate PDFs alongside the ebook in the post-purchase delivery package.

**Why this exists in the format:**
- Raises perceived value at the same price point without changing the ebook content
- Gives readers a tangible artifact in a digital-only product — print, hang on fridge, use during the protocol
- Brand marketing surface (customers showing them off does work for us)
- Reinforces the protocol-specificity push — the poster IS the protocol, distilled to one printable page
- Scales: same prompt template + style across every future book

**Generation approach: full-AI poster.** Each poster is produced as a single image generation via `tools/gen-image.mjs` (gpt-image-2) or equivalent (nanobanana when available). The AI generates the entire poster — typography, layout, illustration, brand surfaces — as one cohesive composition. This produces a meaningfully more *designed* artifact than a hybrid layout-with-image-stuck-in-it approach. Modern image gen (gpt-image-2 / Gemini 3 Pro Image) renders short text correctly with high reliability when prompted carefully.

**Composition spec (encoded in each poster's prompt):**

```
01  Top band         cream background, rust accent label "PATTERN N OF 10",
                     large serif title in deep ink
02  Hero band        deep-ink background, Kurzgesagt-style flat illustration
                     of the protocol's visual metaphor with brand-palette
                     colour-zoned subjects + friendly mascot elements
03  Step cards       3-column cream cards with rust top-stripe, phase tag
                     + protocol name + exact dose/duration/source
04  Research box     pale blue-grey background with rust left-stripe,
                     3 bullet stat callouts from the chapter's research
05  Cautions box     pale pink background with red left-stripe,
                     condensed safety paragraph
06  Footer band      cream background, constellation mark + brand
                     disclaimer + URL
```

**Required text-fidelity QA (non-negotiable):**

Every full-AI poster must be proofread before shipping. Specifically verify:
- Drug names spelled correctly (Rifaximin, Prucalopride, erythromycin, etc.)
- All numeric doses correct (550 mg, 30 g, 2.5 to 4.5 mg, etc.)
- Time durations correct (14 days, 8 weeks, etc.)
- Citation names correct (Pimentel 2011, Chedid 2014, etc.)
- Brand name "Pattern Atlas" correct in footer
- URL correct (patternatlas.press/sibo)

If any text fails QA, regenerate the whole poster. Iteration cost is ~$0.25/regen at high quality — affordable. Never ship a poster with a wrong dose or garbled drug name.

**Generator note (2026-05-31):** the original SIBO posters were made with OpenAI `gpt-image-2` via `tools/gen-image.mjs`, but that pipeline needs `OPENAI_API_KEY` in `.env.local` — which is currently absent. The working generator is now the **nanobanana MCP (Gemini 3 Pro Image, `model_tier: "pro"`)**, which self-authenticates. In practice it rendered poster text *more* reliably than gpt-image: across 7 SIBO v2 posters at `resolution: "2k"`, `aspect_ratio: "2:3"`, every drug name, dose, and citation year was correct on the first generation, including a "LOW-DOSE NALTREXONE" small-caps tag that gpt-image used to garble. Spell out 3-letter acronyms in small-caps anyway as a cheap insurance. 2k output is ~1696×2528 (~205 DPI at A4) — fine for a home-printed bundle; use `resolution: "4k"` for premium print, then re-run text QA (regeneration is non-deterministic).

**Poster labels are baked into the pixels — a format version bump means *regenerate*, not rename.** When the SIBO atlas went v1→v2 (phenotype "patterns" → ranked "protocols"/"unlocks"), every poster's top band still read "PATTERN N OF 10" inside the image. Renaming `pattern-04.png` → `protocol-03.png` leaves a wrong label embedded. **Rule:** on any version bump that changes chapter vocabulary or numbering, the affected posters must be regenerated (or label-edited), never just renamed. Carry-over posters are carry-over *content*, not carry-over *files*.

**Tooling:**
- Poster prompt source: `tools/prompts/poster-pattern-N-full-ai.txt` (full prompt encoding layout + content + style)
- Drafts: `products/<slug>/posters/assets/pattern-N-full-ai-draft-{1,2,3}.png` (low-quality iteration)
- Final: `products/<slug>/posters/pattern-N.png` (high-quality print-ready, 1024×1536 or 2048×3072)
- Convert to print PDF: `magick pattern-N.png pattern-N.pdf` or via Preview app's export

**Quality bar:** single A4 portrait page (1:1.414 aspect, generated at 1024×1536 minimum, 2048×3072 for premium print quality). Text must pass the verification checklist above. If text is irrecoverable after 2–3 regenerations, fall back to manual design intervention; do not ship a flawed poster.

---

## Compliance baked into the format

The format itself enforces compliance:

- Methodology disclosure is structural, not optional — page 5 in every book.
- "What the research actually says" framing is the description-of-literature shield. Every protocol mention is framed this way.
- "Questions for your doctor" is the everywhere-disclaimer that doesn't feel like a disclaimer.
- Cautions/interactions box is mandatory per chapter — visible safety language for every supplement/protocol named.
- Composite labeling appears at every chapter open + on the methodology page.

If a chapter can only be written by violating these structural rules, the pattern doesn't belong in the book.

---

## Source-material handling (the IP firewall, locked across the catalogue)

Same rules every book:

1. Never reproduce a source story verbatim. Not a sentence. Not a phrase.
2. Never closely paraphrase. If a source author would recognise the cadence, rewrite.
3. Aggregate or alter all identifying details. Composites are *patterns*, not re-skins.
4. No screenshots of Reddit posts, Facebook posts, blog testimonials.
5. Peer-reviewed research is fair-game with citation. DOI, authors, year. Quote sparingly under fair-use.
6. Authority figures in each field (Pimentel for SIBO, Karrfalt for reflux, etc.) get credited as researchers — never used as content sources to lift from.
7. Maintain a private `source-notes/` directory per book (gitignored, never published) documenting which patterns came from which kinds of sources — without identifying authors. Defensive documentation, not publishable content.

---

## Open decisions (need from Matt to finalise visual styling)

1. **Brand name** — Atlas-direction, candidates in the next conversation turn. Locks cover, brand mark, book title template.
2. **Accent-colour approach** — one brand colour everywhere, or unique colour per condition? Recommend: brand uses one neutral primary (deep blue or warm black) for brand-level surfaces (covers' brand mark, brand site), with a **different accent colour per book** for that book's internals (band colours, fact boxes, diagrams). Lets the catalogue look like a coherent series of distinct volumes — think Pelican Books or Phaidon monographs.
3. **Reader's name in PDF metadata** — at purchase, do we personalise the delivered PDF ("For Matt P.") on the inside cover? Costs ~nothing technically (we generate per-purchase), adds a real piracy disincentive, and feels considered. Light recommendation: yes.
4. **Print edition** — eventual KDP paperback? Decide later, but lock the format now so the PDF is print-ready by default (8.5×11" or A4, bleed-safe margins, embedded fonts).

---

## What this spec deliberately does not lock yet

- Per-condition pattern-counts (TBD per book, default 10)
- Specific brand colours (TBD with brand name)
- Page numbering style (TBD with brand mark — fits brand voice)
- Whether each book has an audiobook companion (decide after book #3)
- Translations (decide after first 5 books prove the format)

---

## Design rules — read before drafting any chapter, poster, or book

Lessons learned from drafting Chapter 1 of the SIBO Pattern Atlas (2026-05-24). Codified here because they should not be re-learned.

### Density

Structured boxes (`fact-box`, `protocol-detail`, `research-box`, `cautions-box`, `doctor-questions`, `evidence-dossier`) **must be tight**. A protocol-detail box that takes up half an A5 page is a design failure — the content can be dense without being cramped. Reference values that work *after iterating with Matt twice*:

- Outer inset: **9pt** (was 14pt → 11pt → 9pt)
- Box-title size (e.g. "STEP 1 OF 3 · KILL PHASE"): **8.5pt** (was 10pt → 9pt → 8.5pt)
- Label tags inside boxes (e.g. "DOSE", "FREQUENCY"): **7pt** (was 8.5pt → 7.5pt → 7pt)
- Body text inside boxes: **8.5pt** (was 10pt → 9pt → 8.5pt)
- Row gutters in tables inside boxes: **3.5–4pt** (not 6pt+)
- Body narrative text outside boxes: **9.5pt** (was 10.5pt — A5 page needs smaller body than A4)
- H2 within chapter: **12pt** (was 14pt)
- H1 (Pattern title): **22pt** (kept — this is the visual anchor of each chapter)
- **`above: 0.5cm` AND `below: 0.5cm`** on every structured-box block — without `above`, the first box following a paragraph butts directly against it with no breathing room

When in doubt: tighter. If it feels cramped after compile, loosen by 0.5pt at a time, not by 2pt.

**Iteration lesson:** my first density pass was too conservative. Matt had to push twice to get the page proportions right for A5. For A5 specifically, prose at 9.5pt and structured-box text at 8.5pt is the correct floor for adult readers; going further risks legibility on screen and print. For other paper sizes (A4 reflux retrofit, US Letter print), the sizes should scale up proportionally.

### Typography hygiene (the first-line-indent leak)

`book()` sets `first-line-indent: 1.2em` globally so body narrative paragraphs indent the first line nicely. **This global leaks into anywhere the indent is not explicitly reset** — and indents the first text line after any vertical break. Symptoms: labels in structured boxes look indented while their values (after `linebreak()`, same paragraph) sit flush-left; subtitle on the cover indents 1.2em right of the title; bottom-of-cover edition meta indents off-grid. Any time a single text line on a different vertical position from a previous text element looks "shoved right," this is the cause.

**The rule:** every helper that places text outside the standard narrative flow must include `set par(first-line-indent: 0pt)` at the top of its content scope. This is non-negotiable for:

- All structured-box helpers: `fact-box`, `protocol-detail`, `research-box`, `cautions-box`, `doctor-questions`, `evidence-dossier`, `atlas-overview`, `preview-end`, `notes-space`
- Cover-style functions that place text via `place(...)`: `cover`, `half-title`, `colophon`, `how-we-ranked`, `methodology`, `how-to-read`, `red-flag-page`, `about-pattern-atlas`, `catalogue`
- Any future helper that involves `place()`, `block()`, or a sequence of `text()` + `v()` + `text()` calls

If new content shows a phantom indent on any line, the first thing to check is whether the enclosing block has `set par(first-line-indent: 0pt)`. Add it inside the block scope. If `place()` is involved, also add it inside the `place()`'s block — `place()` does not inherit the surrounding `set`s reliably across all Typst versions.

### Layout

- **Pattern labels (atlas-overview, preview-end, book chapter rank tags) stack ABOVE the title, not beside it.** Side-by-side label+title in a 2-column grid reads as a SaaS dashboard. Stacked reads as book typography. Always stack.
- **Evidence dossier rows are dots-and-label-inline, description full-width below.** Not a 3-column (label | dots | description) table. The 3-column layout creates dead space and disconnected lanes. The compact stacked unit is what works.
- **Title case for content labels inside boxes** (e.g. *In our corpus*), not SCREAMING SMALL-CAPS. Reserve uppercase tracking for the box's outer title (e.g. *EVIDENCE FOR THIS PATTERN*) and field labels in tables (e.g. *DOSE*). Don't use it for content-level headings.
- **Composite narratives use 1–2 flowing sections, not a stack of tiny H2 sub-headers.** The v1 SIBO chapters chopped each composite into 5–6 mini-sections ("The history that should have been a clue", "The right question, finally asked", "One year on", …). Each H2 forces vertical spacing and a visual break, so a short story ballooned to 7 pages and read as over-structured — a slide deck, not prose. **Rule:** a composite story is one `== The composite — <Name>, <one-line situation>` section of flowing paragraphs (a second H2 only if there's a genuine pivot). Reserve H2s for the structural blocks (Why this works, What the corpus tells us, the boxes). This alone took the unlock/epilogue chapters from ~7pp toward the 4–6pp spec target without cutting any boxes. Closing essays (epilogue) should read as continuous prose, not a sectioned chapter.

- **Box headers should be the discriminator, not the category.** If every block of a kind carries the same generic header (e.g. every protocol-detail block originally said *"PROTOCOL DETAIL"* in bold), that header is communicating nothing — every block looks the same at a glance, and the discriminating info (which protocol is this? which step in the sequence?) is buried in smaller gray text. **Rule:** the prominent visual header for each block instance should be whatever distinguishes it from sibling blocks. For protocol-detail: the sequence position (*"STEP 1 OF 3 · KILL PHASE"*, *"OPTION A · KILL PHASE"*). The category/classification can remain present, but demoted to a smaller secondary tag. Apply this principle to any future structured-box helper.

- **Don't use `auto`-width label columns for label-value layouts.** The 2-column table approach (`columns: (auto, 1fr)`) makes the label column fit to its widest content, creating a giant gap between short labels (DOSE) and short values (550 mg). Visually it looks like the value floats disconnected from the label. **Rule:** when laying out label-value rows in a structured box, use a **fixed-width label column** (`3.2cm` is the locked value for protocol-detail; adjust proportionally for other box widths). Short values land close to labels, predictably. Long values wrap into the value column without the label getting pushed around.

- **Mix layouts within one box when field lengths vary widely.** Protocol-detail has two kinds of fields: short structured ones (dose, frequency, duration, form, cost — usually <50 characters) and long prose ones (brand_notes, source — often 100+ characters). Forcing both into the same 2-column row table creates awkwardness either way. **Rule:** in protocol-detail (and any future helper with mixed field types), use the **fixed-label-column** layout for SHORT fields, and a **label-above-paragraph** layout for LONG fields. The transition is visually clear and each layout serves the data shape it gets.

- **A hairline divider under the block name visually anchors the content below.** Without it, the name (large serif) reads as isolated from the table below (small labels + values). With it, the entire block reads as one composition. **Rule:** structured-box helpers with a prominent name + structured body should include a hairline under the name. Use `line(length: 100%, stroke: 0.4pt + brand.rule)` for the standard.

### Paragraph style: block paragraphs, not first-line-indent

Two valid conventions for separating paragraphs in continuous prose:

1. **Novel-style:** first line of each paragraph indented (~1.2em), no blank line between paragraphs. Used in fiction, print books designed for paper efficiency.
2. **Block-style:** no first-line indent, blank line (or `0.5–1em` spacing) between paragraphs. Used in web writing, modern non-fiction, business docs, digital PDFs.

**Pattern Atlas uses block-style.** Reason: digital PDF read on phone/tablet/laptop is the dominant reading context, and block paragraphs scan better there. The reader's eye lands on the start of each paragraph at the consistent left margin rather than chasing a varying indent. Modern research-synthesis voice reads as block-style anyway.

**The rule:** `book()`'s default `set par(...)` includes `first-line-indent: 0pt` and `spacing: 0.65em`. Do not enable first-line-indent globally. *Never* enable both first-line-indent AND blank-line spacing at the same time — combining the two is amateur typesetting.

If a future print edition (KDP paperback) wants the novel-style convention, that's a per-output-mode override, not the default.

### Front-matter pruning (digital editions)

Print books inherit conventions that don't apply to digital PDFs. **Do not include** in a digital edition:

- **Half-title page** — a page with just the book's title between the cover and the colophon/contents. Print-book paper-binding artifact; pointless in digital.
- **Colophon page** — dedicated copyright / publisher / disclaimer page. The legal content (composite-framing disclosure, "not medical advice") is already present on the methodology page + how-to-read page + every page footer. Redundant in digital.
- **Notes-space ("ruled lines for handwriting") per chapter** — optional, often pointless in digital PDFs. Reserve for print editions or workbooks where physical handwriting is intended.
- **Sales CTA pages at end of preview/sample** — appropriate for a "preview" download whose job is to drive purchase, but NOT for the actual ebook. If preview.typ becomes ebook.typ later, strip the CTA page.

The `half-title()`, `colophon()`, `notes-space()`, and `preview-end()` helpers remain in `shared/template.typ` for future use (print editions, workbook variants, sample downloads), but are not called by default in the standard digital ebook.

### Typst gotchas

Implementation-level traps that won't fail-loud:

- **Numbered loops:** Typst variables defined outside a function/closure are read-only inside. `let n = 1; for q in items { ...; n = n + 1 }` will not increment `n` and will silently render every item as "1." with no compile error. Use `for (i, item) in items.enumerate()` and reference `i + 1` instead. This bug bit `doctor-questions` for ~6 hours before being caught.
- **`response_format: "b64_json"`** is not a valid parameter for OpenAI's `gpt-image-2` — newer image models return b64_json by default for synchronous calls. If the script errors with `Unknown parameter: 'response_format'`, drop the field. (Already fixed in `tools/gen-image.mjs`.)
- **Page-number templates for PNG export:** `typst compile foo.typ 'preview-{p}.png'` produces unpadded numbers (`preview-1.png`, `preview-10.png`). Use `'{0p}'` or `'preview-{0p}.png'` for zero-padded variants if your downstream tooling needs sortable filenames.
- **AI-generated icons with nearby dose numbers in the prompt invite hallucinated labels.** If a poster prompt says *"a measuring spoon with growing powder amounts"* and surrounding prompt text mentions *"1.25g, 10g, 30g"*, the AI will helpfully label the spoons with hallucinated tsp conversions. To avoid: either decouple the dose numbers from the icon description, or use a non-quantity-suggesting visual metaphor (hourglass for titration time, etc.).
- **Unescaped `$` triggers math mode.** In Typst markup, `$...$` opens math mode, so writing *"around $400"* in a narrative paragraph causes Typst to try to parse "Option" or whatever follows as a math variable and error out. **Always escape literal dollar signs as `\$400` in body prose.** String literals (e.g. inside `cost_approx: "$1,500–$2,000"`) are safe — the $ is just a character there. The bug only shows up in markup-mode body text. Equivalent gotchas: `_underscore_` opens italic, `*asterisk*` opens bold, `#hash` starts a code expression — all need escaping with `\` if you want the literal character in prose.

- **`\$` inside STRING literals renders the backslash literally.** The previous rule applies to *markup mode* (text inside `[...]` brackets, narrative body prose). Inside a string literal (passed as `"..."` to a helper field like `cost_approx: "$50–$80"`), the backslash is *not* an escape — Typst treats the string as raw characters. Writing `cost_approx: "\$50"` renders as `\$50` with the backslash visible in the PDF. **Rule:** use `$` (no backslash) inside `"..."` string literals; use `\$` (with backslash) inside `[...]` markup blocks or narrative prose. The two contexts have different escape semantics.

- **Consecutive structured blocks need explicit spacing.** Stack two `protocol-detail` blocks (or any structured-box helpers) directly and they butt up against each other with zero vertical gap. **Rule:** the structured-box helpers in `shared/template.typ` set `below: 0.5cm` on their inner `block()` call so consecutive blocks have natural breathing room. If you write a new structured-box helper or call `block(...)` directly in chapter content, include `below: 0.5cm` (or equivalent `v()` after the call) so the spacing doesn't collapse.

- **Three-letter acronyms in small-caps labels get garbled by gpt-image.** "STEP 2 · LDN BRIDGE" rendered as "STEP 2 · LON BRIDGE" — the D read as O. The model misreads tightly-kerned three-letter acronyms inside small-caps labels (LDN, MMC, IBS, IMO all candidates). **Rule:** in AI-generated poster prompts, spell out the acronym in the small-caps label (`LOW-DOSE NALTREXONE` not `LDN BRIDGE`) and let the acronym appear in the larger headline below where rendering is more reliable. Decouples the failure surface.

- **"Compiled cleanly" is not "looks right." Visual inspection is required after every layout change.** Typst will compile a page where the Protocol column is so narrow the words wordwrap into "An-timi-crobial path-way" — no errors, no warnings, looks fine to the typesetter, looks awful to a human. **Rule:** after any change to a `table()`, `block()`, column-width, or page-layout helper, render the affected pages to PNG and Read them. Glancing at one page is not enough; render every page the helper touches (a table that splits across pages can break in different ways on each side of the split). When reporting work as complete, include the screenshot in the response — *"here's how it renders"* — not just *"it compiles."* The cost of one extra render call is ~2 seconds; the cost of shipping a layout bug to Matt is a loop of frustration.

## Versioning

This spec is `v2` (bumped 2026-05-25). v1 was phenotype-organised ("patterns of recovery"); v2 is intervention-organised ("ranked menu of treatments to try"). The bump was triggered by observing maintenance-tool overlap (LDN, prokinetics, low-FODMAP) across multiple phenotype-organised chapters during SIBO Atlas chapter review — see *Format thesis* historical note.

**v1 → v2 migration:** SIBO Atlas is being retrofitted to v2 in flight (chapter content drafted under v1, restructure in progress). Reflux Atlas (book #2) will be drafted under v2 from the start. No published books exist yet, so no retrofit decisions are needed for already-shipped material.

Any future change to the chapter structure or compliance rules is a **major version bump** and triggers a retrofit decision for already-published books. Changes to visual styling (colours, type) are minor and can roll forward without retrofitting. Updates to the *Design rules* section above are minor — they are learnings codified, not structural changes.
