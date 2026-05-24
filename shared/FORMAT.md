# Canonical ebook format spec

> The shared structural + visual template every book in the catalogue follows.
> Last updated: 2026-05-23

This spec is the leverage. Every condition-specific book (SIBO, reflux, CFS, LPR, Crohns, IBS, …) is an instance of this template with its content swapped in. Format consistency across the catalogue is what lets one reader trust the next book without re-validating the source.

**Status:** v1. Will iterate after SIBO + reflux ship. Lock the structure, refine the styling.

---

## Format thesis

What we are: a publishing brand that synthesises **patterns of recovery from chronic conditions** — drawing on (a) publicly shared patient stories and (b) the peer-reviewed research literature — and presents the synthesis as a structured, beautifully-designed atlas the reader can bring to their own clinician.

What we are not: medical professionals. Not curing, treating, or healing anything. Not platforming pseudoscience. Not reproducing anyone's individual story.

The format must telegraph this positioning visually and structurally on every page.

---

## Book architecture

Every book is built from these blocks in this order:

```
01  Cover                                  brand-styled, condition title + accent colour
02  Half-title page                        brand mark, book title, edition
03  Copyright / colophon                   brand, year, ISBN if registered, set in [Typst body]
04  How to read this book                  1 page — what the book is, what it isn't, who it's for
05  Methodology disclosure                 1-2 pages — composites are synthesised, source process, citations
06  How we ranked these                    1 page — composite evidence weight (corpus + rigour + research) explained
07  Red-flag / see-a-doctor-now            1 page — condition-specific symptoms that require immediate care
08  Glossary (front-loaded)                2-4 pages — the audience is novice but health-curious; defining terms up front lets the body chapters flow
09  Atlas overview                         1-2 pages — the N patterns RANKED by evidence weight, one-line each, with a map/diagram
10  Patterns                               N chapters ordered by composite evidence weight (see Pattern Chapter spec below)
11  Cross-pattern reference table          1-2 pages — side-by-side: pattern × evidence dimensions × typical timeline × fit
12  Questions for your clinician           printable worksheet, condensed from the per-chapter doctor-question sections
13  Citations appendix                     full reference list, every cited paper with DOI
14  About the brand                        1 page — who we are, what we do, what we don't claim to be
15  Other books in this catalogue          1 page — cross-sell to other titles
```

**Default N patterns per book = 10.** Honest reason: 10 is a marketing-friendly round number that's also where pattern-detection genuinely settles — beyond 10, additional "patterns" are usually sub-variants of the first 10. If a condition genuinely fits 8 or 12, use that; don't force a fit.

**Patterns are ordered by composite evidence weight, not by narrative or taxonomic order.** The reader's primary question is "which of these is most likely to help me?" Ordering by weight answers that on the table of contents. See *How we ranked these* (page 06) and the per-chapter evidence dossier below.

---

## Pattern chapter spec

Each pattern chapter is **6–8 pages**, with the following blocks **always in this order**:

```
1. Pattern title page                      ~½ page
   - Pattern rank in the atlas ("Path 3 of 10")
   - Pattern name ("Antimicrobial-then-maintenance")
   - One-line summary
   - Accent-colour band across top

2. Evidence dossier                        ~½ page, boxed at top of next page
   - The transparent ranking the chapter's position in the atlas is based on
   - Three rows, each with a 1-5 dot rating + one-line explanation:
     * IN OUR CORPUS    — N stories cite this as their primary recovery path
     * STORY RIGOUR     — median documentation quality across supporting stories
     * RESEARCH BACKING — strength of peer-reviewed support
   - Composite ordering: in_corpus × 1 + rigour × 1 + research × 2, ties broken by research
   - Rendered via shared/template.typ `evidence-dossier()`

3. Quick-look fact box                     ~½ page, boxed below the evidence dossier
   - Typical timeline (eg. "6-12 weeks active phase")
   - Protocols / supplements mentioned (just names, not doses)
   - Who this pattern tends to fit (eg. "post-Rifaximin relapsers")
   - Key risk to know about

3a. Protocol detail blocks                 1 per discrete protocol step (default 2-3 per chapter)
   - The exact specifics the reader needs: dose, frequency, duration, form, brand, cost, source
   - Framed as *description* of what the supporting stories / published protocols specify, not advice
   - Each block names a single protocol component (e.g. "Rifaximin", "Atrantil", "Low-FODMAP elimination")
   - Pattern sequences (e.g. Rifaximin → prokinetic → diet phase) get one block per step
   - Compliance: cautions box at end of chapter covers protocol-level risks; protocol-detail blocks state facts
   - Rendered via shared/template.typ `protocol-detail()`

4. The composite                           2-3 pages, narrative prose
   - Fictional composite character (clearly labeled as composite at chapter open)
   - Reads like a feature article — beginning (diagnosis / pain), middle (path tried), end (where they are now)
   - Specifics about supplements/protocols are *described*, never prescribed
   - Cite research inline as footnotes [^1] when claims are made

5. Diagram                                 1 page, full-bleed
   - Pattern-specific: timeline, decision tree, mechanism, or path-map
   - Brand-consistent style (line-art, single accent colour)
   - Always include a one-line caption + source if data-driven

6. What the research actually says         1-2 pages
   - 3-6 peer-reviewed papers relevant to this pattern
   - Paraphrased findings (no verbatim quotes longer than 1 sentence)
   - DOI links for every citation
   - When studies disagree, say so explicitly
   - Closing line: "This is what's in the literature. Your situation is yours."

7. Cautions + interactions                 ½ page, boxed
   - Supplement/drug interactions to know about
   - Conditions / medications that make this pattern unsuitable
   - When professional supervision is required (e.g. elemental diet)

8. Questions for your doctor               ½ page, numbered list
   - 5-8 specific questions a reader could bring to their next appointment about this pattern
   - Framed as *open* questions, not leading ones
   ("What would tell you that this pattern fits my case?" not "Should I try Rifaximin?")

9. Notes                                   ½ page, ruled lines
   - Printable space for the reader's own notes about this pattern
   - Yes, even in the PDF — readers print these
```

A pattern chapter that omits any of blocks 1, 2, 3, 3a, 6, 7, 8 is incomplete and not ready to publish. Blocks 4, 5, 9 are required-by-default but can be condensed if the pattern genuinely doesn't support them (no narrative composite for a pattern that's purely diagnostic, for instance).

**On block 3a (Protocol detail) — the most important rule:** patterns without exact protocol detail are abstract and unhelpful. *"Antimicrobial therapy"* is not a usable instruction; *"Rifaximin 550mg three times daily for 14 days, then prucalopride 1mg nightly indefinitely"* is. The reader is buying the book to know what to actually consider doing (with their doctor) — give them that. The compliance line is description vs prescription, not specificity vs vagueness. Specific protocols described as *"what the published protocol calls for"* or *"what the supporting stories report taking"* are allowed; specific protocols prescribed as *"take this"* are not.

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

**Honest framing for the reader:** the methodology page (06) explains that corpus counts are not population-level claims — they are signal about which patterns the patient community most commonly describes, not clinical prevalence. The reader gets a ranked atlas of *what is most likely to be worth investigating* given current public + research signal, not a clinical prescription.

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

## Versioning

This spec is `v1`. Any change to the chapter structure or compliance rules is a **major version bump** and triggers a retrofit decision for already-published books. Changes to visual styling (colours, type) are minor and can roll forward without retrofitting. Updates to the *Design rules* section above are minor — they are learnings codified, not structural changes.
