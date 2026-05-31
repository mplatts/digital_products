// shared/template.typ — Pattern Atlas canonical book template
//
// Every book in the catalogue (SIBO, reflux, CFS, …) imports from here.
// Brand-level styling lives in this file. Per-book content lives in the
// book's own .typ file under products/<slug>/product/.
//
// Build a book:
//   cd products/<slug>/product/
//   typst compile ebook.typ
//   typst watch ebook.typ           # live-reload while writing

// ============================================================
// Brand constants
// ============================================================

#let brand = (
  name: "Pattern Atlas",
  tagline: "Recovery patterns for chronic conditions, with the research behind each.",
  ink: rgb("#0E1B2C"),       // brand neutral (deep ink)
  cream: rgb("#F2E9D8"),     // brand text on dark surfaces
  paper: rgb("#FBF8F1"),     // body page background (subtle warm off-white)
  body-ink: rgb("#1A2235"),  // body text on paper (slightly lifted from pure brand ink)
  gray-soft: rgb("#7A8290"), // muted meta text
  rule: rgb("#D8D2C0"),      // thin dividers on paper
)

// ============================================================
// Fonts — fall back gracefully if specific faces aren't installed
// ============================================================

#let fonts = (
  body: ("Spectral", "Source Serif Pro", "Source Serif 4", "New Computer Modern", "Times New Roman"),
  display: ("Manrope", "Inter", "Inter Tight", "Avenir Next", "Helvetica Neue"),
  mono: ("JetBrains Mono", "Menlo", "Courier"),
)

// ============================================================
// Per-book accent palette (override via `book(accent: ...)`)
// ============================================================

#let accents = (
  sibo: rgb("#C2532F"),       // rust / terracotta
  reflux: rgb("#B8861B"),     // deep amber / honey
  cfs: rgb("#4A7C7E"),        // muted teal
  crohns: rgb("#88324A"),     // deep berry
  lpr: rgb("#7A6240"),        // warm bronze
  default: rgb("#C2532F"),
)

// ============================================================
// v2 chapter mode: switches the level-1 heading label between
// "Protocol · N" (default), "Unlock · UN", and "Epilogue".
//   - chapter-mode: current section type
//   - unlock-counter: increments before each unlock chapter heading
//   - begin-unlock(): place before each unlock chapter title; sets mode + steps counter
//   - begin-epilogue(): place before the epilogue chapter title
// ============================================================

#let chapter-mode = state("chapter-mode", "protocol")
#let protocol-counter = counter("protocol-counter")
#let unlock-counter = counter("unlock-counter")

#let begin-unlock() = {
  chapter-mode.update("unlock")
  unlock-counter.step()
}

#let begin-epilogue() = {
  chapter-mode.update("epilogue")
}

// ============================================================
// Constellation brand mark
//   - 7 dots connected by thin lines in an organic asymmetric pattern
//   - Renders at any size; reused for cover, half-title, footer mark
// ============================================================

#let constellation(size: 24pt, fill: brand.cream, stroke-weight: 0.6pt) = {
  // dots and edges are unitless (0..1); multiplied by `size` to position.
  let dots = (
    (0.15, 0.18),
    (0.42, 0.08),
    (0.72, 0.22),
    (0.88, 0.50),
    (0.62, 0.62),
    (0.28, 0.78),
    (0.08, 0.55),
  )
  let edges = (
    (0, 1), (1, 2), (2, 3), (3, 4),
    (4, 5), (5, 6), (6, 0),
    (0, 4), (1, 5),
  )
  let dot-radius = size * 0.025
  box(width: size, height: size, {
    for (i, j) in edges {
      let (x1, y1) = dots.at(i)
      let (x2, y2) = dots.at(j)
      place(
        top + left,
        dx: x1 * size,
        dy: y1 * size,
        line(
          end: ((x2 - x1) * size, (y2 - y1) * size),
          stroke: stroke-weight + fill,
        ),
      )
    }
    for (x, y) in dots {
      place(
        top + left,
        dx: x * size - dot-radius,
        dy: y * size - dot-radius,
        circle(radius: dot-radius, fill: fill, stroke: none),
      )
    }
  })
}

// ============================================================
// Book wrapper — set up document, page, type, headings
// ============================================================

#let book(
  title: "Untitled",
  condition: "untitled",
  accent: accents.default,
  edition: 1,
  year: 2026,
  body,
) = {
  set document(title: title, author: brand.name)
  set page(
    paper: "a5",
    margin: (inside: 1.7cm, outside: 1.7cm, top: 1.9cm, bottom: 2.2cm),
    fill: brand.paper,
    footer: context {
      let page-num = counter(page).get().first()
      set text(size: 7.5pt, fill: brand.gray-soft, font: fonts.display)
      grid(
        columns: (1fr, auto),
        align(left, emph[Educational content. Not medical advice. Consult your doctor.]),
        align(right, [#page-num]),
      )
    },
  )
  set text(font: fonts.body, size: 9.5pt, lang: "en", fill: brand.body-ink)
  set par(
    justify: true,
    leading: 0.72em,
    first-line-indent: 0pt,
    spacing: 0.65em,
  )
  show heading: set text(font: fonts.display, fill: brand.body-ink)
  show heading: set par(first-line-indent: 0pt)
  // Manually-stepped counter for level-1 protocol chapters. We do not use
  // `set heading(numbering: ...)` because we want custom labels (Protocol · N,
  // Unlock · UN, Epilogue) selected via chapter-mode state — not Typst's
  // default numeric heading numbering.
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    // Step the protocol counter only when in protocol mode.
    context {
      if chapter-mode.get() == "protocol" {
        protocol-counter.step()
      }
    }
    v(1.0cm)
    block(
      stroke: (left: 3pt + accent),
      inset: (left: 12pt, top: 0pt, bottom: 0pt),
      context {
        let mode = chapter-mode.get()
        let label = if mode == "unlock" {
          let u = unlock-counter.get().first()
          "Unlock · U" + str(u)
        } else if mode == "epilogue" {
          "Epilogue"
        } else {
          let n = protocol-counter.get().first()
          "Protocol · " + str(n)
        }
        text(size: 9pt, weight: "medium", tracking: 0.18em, fill: accent)[#upper(label)]
        v(0.2cm)
        set text(hyphenate: false)
        text(size: 22pt, weight: "bold")[#it.body]
      },
    )
    v(0.6cm)
  }
  show heading.where(level: 2): it => {
    v(0.7em)
    text(size: 12pt, weight: "semibold")[#it.body]
    v(0.2em)
  }
  show heading.where(level: 3): it => {
    v(0.4em)
    text(size: 11pt, weight: "semibold", fill: accent, tracking: 0.04em)[#upper(it.body)]
    v(0.1em)
  }
  body
}

// ============================================================
// Cover — brand-styled, programmatically drawn
//   - Solid brand-ink background
//   - Constellation mark + wordmark top-left
//   - Title + subtitle centred
//   - Per-book accent strip
//   - Edition meta at bottom
// ============================================================

#let cover(
  title: "",
  subtitle: "",
  accent: accents.default,
  edition: 1,
  year: 2026,
) = {
  set page(
    paper: "a5",
    margin: 0pt,
    fill: brand.ink,
    footer: none,
    header: none,
  )
  // Cover-wide reset: kill any inherited first-line-indent from book().
  // Without this, the wordmark + subtitle paragraphs get the global 1.2em
  // indent leaking in and look misaligned vs the title's first line.
  set par(first-line-indent: 0pt)

  // Top: constellation + wordmark
  place(top + left, dx: 1.6cm, dy: 1.6cm,
    block(width: 100%, {
      set par(first-line-indent: 0pt)
      constellation(size: 22pt, fill: brand.cream)
      v(0.5cm)
      text(
        size: 9pt,
        weight: "medium",
        tracking: 0.32em,
        font: fonts.display,
        fill: brand.cream,
      )[PATTERN ATLAS]
    })
  )

  // Centre: title + subtitle
  place(top + left, dx: 1.6cm, dy: 6.2cm,
    block(width: 84%, {
      set text(fill: brand.cream, font: fonts.body)
      set par(leading: 0.4em, first-line-indent: 0pt)
      text(size: 30pt, weight: "bold")[#title]
      v(0.7cm)
      if subtitle != "" {
        text(size: 11.5pt, style: "italic", fill: rgb("#D6CFB8"))[#subtitle]
      }
    })
  )

  // Per-book accent strip
  place(top + left, dx: 1.6cm, dy: 16.5cm,
    rect(width: 7.5cm, height: 4pt, fill: accent, stroke: none),
  )

  // Bottom: edition meta
  place(bottom + left, dx: 1.6cm, dy: -1.8cm,
    block({
      set par(first-line-indent: 0pt)
      text(
        size: 8pt,
        weight: "medium",
        tracking: 0.22em,
        font: fonts.display,
        fill: brand.cream,
      )[#upper("Edition " + str(edition) + " · " + str(year))]
    }),
  )

  pagebreak()
}

// ============================================================
// Half-title page — appears after cover, before copyright
// ============================================================

#let half-title(title: "") = {
  set align(center + horizon)
  set page(footer: none, header: none, fill: brand.paper)
  constellation(size: 28pt, fill: brand.body-ink)
  v(0.8cm)
  text(size: 9pt, weight: "medium", tracking: 0.32em, font: fonts.display)[PATTERN ATLAS]
  v(3.5cm)
  text(size: 22pt, weight: "bold", font: fonts.body)[#title]
  pagebreak()
}

// ============================================================
// Copyright / colophon page
// ============================================================

#let colophon(
  title: "",
  edition: 1,
  year: 2026,
  isbn: none,
) = {
  set page(footer: none, fill: brand.paper)
  v(1fr)
  block(width: 100%, {
    set text(size: 8.5pt, font: fonts.display, fill: brand.gray-soft)
    set par(leading: 0.7em, first-line-indent: 0pt)
    [
      #title — Edition #edition, #year. \
      Published by Pattern Atlas. \
      #if isbn != none [ISBN #isbn]

      © #year Pattern Atlas. All rights reserved. \
      Composite cases are fictional, synthesised from publicly shared patient stories and the peer-reviewed research literature. No character in this book corresponds to a real person.

      Not medical advice. Consult a qualified clinician before changing diet, supplements, or medication.
    ]
  })
  pagebreak()
}

// ============================================================
// "How to read this book" — explains structure + framing
// ============================================================

#let how-to-read(condition: "", n-protocols: 5, n-unlocks: 2) = {
  set page(fill: brand.paper)
  set align(left + top)
  v(0.5cm)
  text(size: 18pt, weight: "bold", font: fonts.body)[How to use this book]
  v(0.6cm)
  set par(leading: 0.72em)
  [
    This is a ranked menu of #n-protocols treatments to try for #condition, plus #n-unlocks chapters of unlocks to check when treatments keep failing. It is not a treatment plan. It is not a substitute for a clinician. It is a map of what other people have tried, what the research says about each path, and what you can bring to your next appointment.
  ]
  v(0.4cm)
  [
    *The model:* open to the menu (next page). Pick #1. Read that chapter. The first page of every chapter is the actionable summary — dose, brand, generic equivalent, cost, where to get it. Try it (with your doctor). If it doesn't work, the chapter tells you what *"didn't work"* looks like and points you to the next chapter to consider.
  ]
  v(0.4cm)
  [
    *You don't have to start at #1.* The decision page (after the menu) lists situations where you should jump ahead — for example, if you have a diagnosed autoimmune condition, or if you've already tried the first-line protocol twice. Use the decision page; then start at the chapter it sends you to and work down from there.
  ]
  v(0.4cm)
  [
    *About the stories.* Every named character is a fictional composite. The protocols are real; the people are not. Methodology is on a later page.
  ]
  pagebreak()
}

// ============================================================
// Methodology disclosure — appears early in the book
// ============================================================

#let methodology(
  condition: "",
  n-sources: 100,
  n-papers: 40,
) = {
  set page(fill: brand.paper)
  v(0.5cm)
  text(size: 18pt, weight: "bold", font: fonts.body)[Methodology]
  v(0.6cm)
  set par(leading: 0.72em)
  [
    The recovery patterns in this book were identified by analysing approximately #n-sources publicly shared #condition stories — drawn from patient forums, social media support communities, recovery blogs, and recorded patient interviews — together with approximately #n-papers peer-reviewed research papers from the relevant clinical literature.
  ]
  v(0.3cm)
  [
    The composite characters illustrating each pattern are fictional. They are constructed to be archetypal — capturing the shape, timeline, and reasoning of a recovery path, without reproducing any individual person's story. No character in this book corresponds to a real person. Where details would be recognisable from a source story, those details have been altered.
  ]
  v(0.3cm)
  [
    The research findings cited in each chapter are referenced by DOI in the citations appendix. Where the literature is contested or contradicts patient experience, we say so. Where the evidence base is thin, we say that too. The goal of this book is not to recommend a path — it is to map what is known so you can navigate your own.
  ]
  v(0.3cm)
  [
    This book is not a clinical resource. It does not diagnose, treat, or replace the judgment of a qualified clinician.
  ]
  pagebreak()
}

// ============================================================
// Red-flag page — when to skip this book and see a doctor now
// ============================================================

#let red-flag-page(symptoms) = {
  set page(fill: brand.paper)
  v(0.5cm)
  text(size: 18pt, weight: "bold", font: fonts.body)[See a doctor — now]
  v(0.6cm)
  block(
    fill: rgb("#FCEEEA"),
    stroke: (left: 3pt + rgb("#C0392B")),
    inset: 14pt,
    radius: 2pt,
    width: 100%,
    {
      set par(leading: 0.7em)
      [
        Close this book and call a doctor today if you are experiencing any of the following. Nothing in this atlas is appropriate for any of them.
      ]
      v(0.4cm)
      for s in symptoms {
        [• #s \ ]
      }
    },
  )
  pagebreak()
}

// ============================================================
// Evidence dossier — the ranking dimensions for each pattern
//   - Three dimensions: in our corpus, story rigour, research backing
//   - Each rendered as a 1-5 dot rating + one-line explanation
//   - Composite weight = corpus + rigour + research*2 (research double-weighted)
//   - Composite ordering drives the table-of-contents position of the chapter
// ============================================================

#let dots-rating(level: 3, accent: accents.default, total: 5, size: 7pt) = {
  stack(
    dir: ltr,
    spacing: 3pt,
    ..range(total).map(i => {
      if i < level {
        circle(radius: size / 2, fill: accent, stroke: none)
      } else {
        circle(radius: size / 2, fill: none, stroke: 0.7pt + brand.gray-soft)
      }
    }),
  )
}

#let evidence-dossier(
  accent: accents.default,
  in_corpus_rating: 3,
  in_corpus_text: "",
  rigour_rating: 3,
  rigour_text: "",
  research_rating: 3,
  research_text: "",
) = {
  let dim(rating, label, body) = block(
    inset: (bottom: 0.22cm),
    {
      grid(
        columns: (auto, 1fr),
        column-gutter: 9pt,
        align: (left + horizon, left + horizon),
        dots-rating(level: rating, accent: accent, size: 6pt),
        text(size: 10pt, weight: "semibold", font: fonts.body)[#label],
      )
      v(0.05cm)
      text(size: 8.5pt, fill: brand.body-ink)[#body]
    },
  )

  block(
    fill: rgb("#EEF1F5"),
    stroke: (left: 3pt + accent),
    inset: 9pt,
    radius: 2pt,
    width: 100%,
    above: 0.5cm,
    below: 0.5cm,
    {
      set par(first-line-indent: 0pt, leading: 0.55em)
      text(weight: "bold", size: 8.5pt, font: fonts.display, tracking: 0.06em)[#upper("Evidence for this pattern")]
      v(0.3cm)
      dim(in_corpus_rating, "In our corpus", in_corpus_text)
      dim(rigour_rating, "Story rigour", rigour_text)
      dim(research_rating, "Research backing", research_text)
    },
  )
}

// ============================================================
// "How we ranked these" — front-matter methodology page
//   - Appears after Methodology, before the red-flag page
//   - Explains the three-dimension evidence weight to the reader
// ============================================================

#let how-we-ranked() = {
  set page(fill: brand.paper)
  v(0.5cm)
  text(size: 18pt, weight: "bold", font: fonts.body)[How we ranked these]
  v(0.6cm)
  set par(leading: 0.72em)
  [
    The patterns in this atlas are ordered by *composite evidence weight* — a transparent combination of three factors. Each chapter's evidence dossier shows the ratings that placed it where it is.
  ]
  v(0.5cm)
  text(weight: "semibold", size: 11pt, font: fonts.display)[1. In our corpus]
  v(0.1cm)
  [
    How many of the recovery stories we analysed cite this pattern as their primary recovery path. A higher rating means the pattern shows up more frequently in publicly shared recoveries. *Honest caveat:* our corpus is drawn from Reddit, forums, blogs, podcasts and YouTube — it is biased toward dramatic, write-up-worthy recoveries, and is *not* a population-level sample. Read corpus counts as signal about what the community discusses, not as a clinical prevalence claim.
  ]
  v(0.4cm)
  text(weight: "semibold", size: 11pt, font: fonts.display)[2. Story rigour]
  v(0.1cm)
  [
    How carefully the supporting stories were documented. A story with a 12-month follow-up, dosing details, side-effect notes, and clear cause-effect attribution rates higher than a brief *"I felt better"* post. Three rigorously documented stories can outweigh a dozen sparse ones.
  ]
  v(0.4cm)
  text(weight: "semibold", size: 11pt, font: fonts.display)[3. Research backing]
  v(0.1cm)
  [
    How much peer-reviewed support exists for this pattern. Multiple randomised controlled trials plus consensus guidelines rate highest; case reports and practitioner consensus rate lower.
  ]
  v(0.5cm)
  [
    *Composite weight = `(corpus × 1.5) + rigour + research`. Ties are broken by corpus rating.*

    Corpus is the more heavily weighted dimension because this book is fundamentally about what patients try and what is working for them. Research backing still counts — it is part of the composite — but a protocol with a substantial adherent base and weak peer-review at the dose people are actually using belongs ranked higher than a strict RCT-count would suggest.
  ]
  v(0.5cm)
  text(weight: "semibold", size: 11pt, font: fonts.display)[Cost and prescription requirement are not in the ranking — they are columns]
  v(0.1cm)
  [
    The menu page shows cost (`$` to `$$$$`), prescription requirement (OTC / Rx / Supervised / Specialist), and a one-line *"Try if..."* clause for every protocol. These are not weighted into the ranking, but they are visible so you can make your own trade-off. If the #1 protocol is prescription-only and your situation rules out a prescription, the decision page tells you where to start instead. We do not fake-rank by cost or barrier because that would produce an order that doesn't match the evidence — we surface the trade-off and let you choose.
  ]
  pagebreak()
}

// ============================================================
// Menu page — the v2 ranked menu of protocols (replaces atlas-overview)
//   - Table format with: #, Protocol, Evidence, Adoption, Cost, Rx, Try if..., Page
//   - Treatments and Unlocks rendered as two separated sections
// ============================================================

#let menu-table(
  accent: accents.default,
  treatments: (),
  unlocks: (),
  title: "The menu",
  intro: "Ranked by composite evidence weight. Start at #1 unless the decision page (next) sends you elsewhere. The first page of every chapter is the dose, brand, and cost — the rest is mechanism, story, and what to know.",
) = {
  set page(fill: brand.paper)
  v(0.5cm)
  text(size: 18pt, weight: "bold", font: fonts.body)[#title]
  v(0.2cm)
  text(size: 9.5pt, fill: brand.gray-soft, style: "italic")[#intro]
  v(0.5cm)

  let label-style(s) = text(size: 7pt, weight: "semibold", font: fonts.display, tracking: 0.06em, fill: brand.gray-soft)[#upper(s)]

  let render-row(row, is-unlock: false) = {
    let label-text = if is-unlock { "U" + str(row.number) } else { str(row.number) }
    let label-fill = if is-unlock { brand.gray-soft } else { accent }

    block(
      width: 100%,
      breakable: false,
      stroke: (bottom: 0.4pt + brand.rule),
      inset: (top: 10pt, bottom: 10pt, left: 0pt, right: 0pt),
      {
        // Top line: rank label + protocol name + page number (right-aligned)
        grid(
          columns: (1.0cm, 1fr, auto),
          column-gutter: 0.3cm,
          align: (left + horizon, left + horizon, right + horizon),
          text(size: 15pt, weight: "bold", fill: label-fill, font: fonts.display)[#label-text],
          text(size: 11.5pt, weight: "semibold")[#row.name],
          text(size: 8.5pt, fill: brand.gray-soft, font: fonts.display)[p. #row.at("page", default: "")],
        )

        // Data line: dots + cost + Rx
        v(0.2cm)
        pad(left: 1.3cm, {
          set text(size: 8.5pt)
          if not is-unlock {
            box[#label-style("Research") #h(0.18cm) #dots-rating(level: row.at("evidence", default: 3), accent: accent, size: 4.5pt)]
            h(0.5cm)
            box[#label-style("Adoption") #h(0.18cm) #dots-rating(level: row.at("adoption", default: 3), accent: accent, size: 4.5pt)]
            h(0.5cm)
            box[#label-style("Cost") #h(0.18cm) #text(weight: "semibold")[#row.at("cost", default: "")]]
            h(0.5cm)
            box[#label-style("Rx") #h(0.18cm) #text(weight: "semibold")[#row.at("rx", default: "")]]
          } else {
            box[#label-style("Cost") #h(0.18cm) #text(weight: "semibold")[#row.at("cost", default: "")]]
            h(0.5cm)
            box[#label-style("Rx") #h(0.18cm) #text(weight: "semibold")[#row.at("rx", default: "")]]
          }
        })

        // Try-if line
        v(0.18cm)
        pad(left: 1.3cm, {
          text(size: 9pt, style: "italic", fill: brand.gray-soft)[Try if: ]
          text(size: 9pt, style: "italic")[#row.at("try-if", default: "")]
        })
      },
    )
  }

  for r in treatments { render-row(r) }

  if unlocks.len() > 0 {
    block(breakable: false, width: 100%, above: 0.5cm, {
      block(
        width: 100%,
        stroke: (top: 0.4pt + brand.rule, bottom: 0.4pt + brand.rule),
        inset: (top: 7pt, bottom: 7pt),
        text(
          size: 8pt,
          weight: "bold",
          font: fonts.display,
          tracking: 0.08em,
          fill: brand.gray-soft,
        )[#upper("Unlocks — read these if treatments keep failing")],
      )
      for u in unlocks { render-row(u, is-unlock: true) }
    })
  }

  pagebreak()
}

// ============================================================
// Decision page — the "try from the top unless..." override logic
//   - Default rule, red-flag jump-aheads, stop-and-see-doctor flags
// ============================================================

#let decision-page(
  accent: accents.default,
  default-rule: "Start with #1. Try it for the timeline that chapter specifies. If it doesn't work, the chapter's *What didn't work looks like* block will tell you when to move on, and where to.",
  jump-aheads: (),
  stop-flags: (),
) = {
  set page(fill: brand.paper)
  v(0.5cm)
  text(size: 18pt, weight: "bold", font: fonts.body)[Where to start]
  v(0.2cm)
  text(size: 9.5pt, fill: brand.gray-soft, style: "italic")[A ranked list is only useful if you know when to skip ahead. This page tells you when.]
  v(0.6cm)

  text(weight: "semibold", size: 11pt, font: fonts.display)[Default]
  v(0.1cm)
  set par(leading: 0.7em)
  [#default-rule]
  v(0.55cm)

  text(weight: "semibold", size: 11pt, font: fonts.display)[Jump ahead if…]
  v(0.2cm)
  for j in jump-aheads {
    block(
      fill: rgb("#F4F0E4"),
      stroke: (left: 3pt + accent),
      inset: (left: 9pt, right: 9pt, top: 8pt, bottom: 8pt),
      radius: 2pt,
      width: 100%,
      below: 0.3cm,
      {
        set par(leading: 0.65em, first-line-indent: 0pt)
        text(weight: "semibold", size: 9.5pt)[#j.condition]
        linebreak()
        text(size: 9pt, fill: brand.gray-soft)[→ #j.then]
      },
    )
  }

  if stop-flags.len() > 0 {
    v(0.4cm)
    block(
      fill: rgb("#FCEEEA"),
      stroke: (left: 3pt + rgb("#C0392B")),
      inset: 10pt,
      radius: 2pt,
      width: 100%,
      {
        set par(leading: 0.65em, first-line-indent: 0pt)
        text(weight: "bold", size: 9pt, font: fonts.display, tracking: 0.05em)[#upper("Stop and see a doctor — not this book")]
        v(0.2cm)
        for s in stop-flags {
          text(size: 9pt)[• #s]
          linebreak()
        }
      },
    )
  }

  pagebreak()
}

// ============================================================
// Block helpers — the four standard chapter components
// ============================================================

#let fact-box(
  title: "Quick-look",
  accent: accents.default,
  ..fields,
) = {
  block(
    fill: rgb("#F4F0E4"),
    stroke: (left: 3pt + accent),
    inset: (left: 9pt, right: 9pt, top: 8pt, bottom: 8pt),
    radius: 2pt,
    width: 100%,
    above: 0.5cm,
    below: 0.5cm,
    {
      set par(leading: 0.6em, first-line-indent: 0pt)
      text(weight: "bold", size: 8.5pt, font: fonts.display, tracking: 0.06em)[#upper(title)]
      v(0.22cm)
      let pairs = fields.named()
      for (key, value) in pairs {
        let label = upper(key.replace("_", " "))
        text(weight: "semibold", size: 7.5pt, font: fonts.display, fill: brand.gray-soft, tracking: 0.05em)[#label]
        linebreak()
        text(size: 8.5pt)[#value]
        v(0.18cm)
      }
    },
  )
}

#let research-box(accent: accents.default, body) = {
  block(
    fill: rgb("#EEF1F5"),
    stroke: (left: 3pt + accent),
    inset: 9pt,
    radius: 2pt,
    width: 100%,
    above: 0.5cm,
    below: 0.5cm,
    {
      set par(leading: 0.65em, first-line-indent: 0pt)
      text(weight: "bold", size: 8.5pt, font: fonts.display, tracking: 0.06em)[#upper("What the research says")]
      v(0.28cm)
      set text(size: 9pt)
      body
    },
  )
}

#let cautions-box(accent: rgb("#C0392B"), body) = {
  block(
    fill: rgb("#FCEEEA"),
    stroke: (left: 3pt + accent),
    inset: 9pt,
    radius: 2pt,
    width: 100%,
    above: 0.5cm,
    below: 0.5cm,
    {
      set par(leading: 0.65em, first-line-indent: 0pt)
      text(weight: "bold", size: 9pt, font: fonts.display, tracking: 0.06em, fill: accent)[#upper("Cautions and interactions")]
      v(0.28cm)
      set text(size: 9pt)
      body
    },
  )
}

// if-this-fails — the v2 "What didn't work looks like" block.
//   Required in every protocol chapter. Tells the reader how to know this
//   protocol isn't working for them, and which chapter to go to next.
#let if-this-fails(accent: accents.default, body) = {
  block(
    fill: rgb("#F1ECDF"),
    stroke: (left: 3pt + accent),
    inset: 9pt,
    radius: 2pt,
    width: 100%,
    above: 0.5cm,
    below: 0.5cm,
    {
      set par(leading: 0.65em, first-line-indent: 0pt)
      text(weight: "bold", size: 9pt, font: fonts.display, tracking: 0.06em, fill: accent)[#upper("If this doesn't work — where to go next")]
      v(0.28cm)
      set text(size: 9pt)
      body
    },
  )
}

#let doctor-questions(accent: accents.default, questions) = {
  block(
    fill: rgb("#F0EDE3"),
    stroke: (left: 3pt + accent),
    inset: 9pt,
    radius: 2pt,
    width: 100%,
    above: 0.5cm,
    below: 0.5cm,
    {
      set par(leading: 0.65em, first-line-indent: 0pt)
      text(weight: "bold", size: 8.5pt, font: fonts.display, tracking: 0.06em)[#upper("Questions for your doctor")]
      v(0.28cm)
      for (i, q) in questions.enumerate() {
        [#text(size: 9pt)[#text(weight: "semibold", fill: accent)[#str(i + 1).]  #q]]
        linebreak()
        v(0.1cm)
      }
    },
  )
}

// ============================================================
// Protocol detail — exact dose / frequency / duration / source
//   - One block per discrete protocol step in a pattern's sequence
//   - Multiple blocks per chapter is the default (e.g. Pattern 1 = Rifaximin
//     + prokinetic + diet phase = 3 blocks)
//   - Compliance framing: this is a *description* of what the supporting
//     stories / published protocols specify, NOT advice. Phrase accompanying
//     text accordingly. The chapter-level cautions box still applies.
//   - Empty string fields are skipped, so the block fits the protocol's
//     actual specificity
// ============================================================

#let protocol-detail(
  accent: accents.default,
  name: "",
  classification: "",   // e.g. "Prescription", "OTC supplement", "Anecdotal protocol"
  dose: "",
  frequency: "",
  duration: "",
  form: "",
  brand_notes: "",
  cost_approx: "",
  source: "",
  sequence_position: none,  // e.g. "Step 1 of 3" — pattern-internal position
) = {
  block(
    fill: rgb("#F2EEE0"),
    stroke: (left: 3pt + accent),
    inset: 9pt,
    radius: 2pt,
    width: 100%,
    above: 0.5cm,
    below: 0.5cm,
    {
      set par(first-line-indent: 0pt)
      // Top meta line: sequence position (primary, accent-coloured) on the
      // left; classification tag (secondary, muted) on the right. The
      // sequence position is the actual discriminator between blocks — the
      // old "PROTOCOL DETAIL" label was redundant and has been removed.
      grid(
        columns: (1fr, auto),
        column-gutter: 12pt,
        align: (left + horizon, right + horizon),
        if sequence_position != none {
          text(
            weight: "bold",
            size: 9pt,
            font: fonts.display,
            tracking: 0.08em,
            fill: accent,
          )[#upper(sequence_position)]
        } else {
          text(
            weight: "bold",
            size: 9pt,
            font: fonts.display,
            tracking: 0.06em,
            fill: accent,
          )[#upper("Protocol detail")]
        },
        if classification != "" {
          text(
            size: 7.5pt,
            weight: "medium",
            font: fonts.display,
            fill: brand.gray-soft,
            tracking: 0.06em,
          )[#upper(classification)]
        } else { [] },
      )
      v(0.18cm)
      // Name (the visual anchor of the block)
      text(size: 12pt, weight: "semibold", font: fonts.body)[#name]
      v(0.1cm)
      // Hairline divider under the name to tie the name + content together
      line(length: 100%, stroke: 0.4pt + brand.rule)
      v(0.22cm)

      // Compact label-value row for SHORT fields (dose, frequency, duration,
      // form, cost). Fixed-width label column so values land predictably
      // close to labels — no wide gap.
      let short-row(label, value) = if value != "" {
        block(
          inset: (bottom: 4pt),
          grid(
            columns: (3.2cm, 1fr),
            column-gutter: 4pt,
            align: (left + horizon, left + horizon),
            text(
              size: 7pt,
              weight: "medium",
              font: fonts.display,
              fill: brand.gray-soft,
              tracking: 0.06em,
            )[#upper(label)],
            text(size: 9pt)[#value],
          ),
        )
      }

      // Label-above-paragraph for LONG fields (brand notes, source). The
      // value gets the full content width and reads as a proper paragraph;
      // the label sits compact above it as a section tag.
      let long-field(label, value) = if value != "" {
        block(
          inset: (top: 3pt, bottom: 6pt),
          {
            text(
              size: 7pt,
              weight: "medium",
              font: fonts.display,
              fill: brand.gray-soft,
              tracking: 0.06em,
            )[#upper(label)]
            v(2pt)
            text(size: 9pt)[#value]
          },
        )
      }

      short-row("Dose", dose)
      short-row("Frequency", frequency)
      short-row("Duration", duration)
      short-row("Form", form)
      long-field("Brand / product", brand_notes)
      short-row("Cost (approx.)", cost_approx)
      long-field("Source", source)
    },
  )
}

// Notes space — ruled lines for reader's handwritten notes per chapter.
// Per FORMAT.md block 9 (required-by-default in the full book; optional in
// preview / lighter chapters).
#let notes-space(title: "Notes", lines: 8) = {
  v(0.4cm)
  text(weight: "bold", size: 10pt, font: fonts.display, tracking: 0.06em)[#upper(title)]
  v(0.3cm)
  for _ in range(lines) {
    line(length: 100%, stroke: 0.4pt + brand.rule)
    v(0.55cm)
  }
}

// Generic callout — for asides not covered by the standard boxes
#let callout(title: none, accent: accents.default, body) = {
  block(
    fill: rgb("#F4F0E4"),
    stroke: (left: 2pt + accent),
    inset: (left: 12pt, right: 12pt, top: 10pt, bottom: 10pt),
    radius: 2pt,
    width: 100%,
    {
      if title != none {
        text(weight: "bold", size: 10pt, font: fonts.display)[#title]
        v(0.3em)
      }
      body
    },
  )
}

// Composite-character label — appears at the start of each pattern's narrative
#let composite-label() = {
  block(
    inset: (top: 0pt, bottom: 6pt),
    text(
      size: 8pt,
      style: "italic",
      fill: brand.gray-soft,
    )[Fictional composite. No real person.],
  )
}

// ============================================================
// Atlas overview — the in-book table of contents
//   - Front-matter page (slot 09 per FORMAT.md)
//   - Lists all N patterns in ranked order with one-line summaries
//   - Used in full books AND in preview PDFs to advertise the catalogue
//
// `patterns` is an array of dicts: (number, name, summary)
// ============================================================

#let atlas-overview(
  accent: accents.default,
  patterns: (),
  title: "Contents",
  intro: "Patterns are ordered by composite evidence weight — see “How we ranked these” earlier in this book.",
) = {
  set page(fill: brand.paper)
  v(0.5cm)
  text(size: 18pt, weight: "bold", font: fonts.body)[#title]
  v(0.2cm)
  text(size: 9.5pt, fill: brand.gray-soft, style: "italic")[#intro]
  v(0.7cm)
  for p in patterns {
    block(
      width: 100%,
      stroke: (bottom: 0.4pt + brand.rule),
      inset: (bottom: 10pt, top: 10pt, left: 0pt, right: 0pt),
      {
        set par(first-line-indent: 0pt)
        text(
          size: 8.5pt,
          fill: accent,
          weight: "semibold",
          font: fonts.display,
          tracking: 0.08em,
        )[#upper("Pattern " + str(p.number))]
        v(0.15cm)
        text(size: 12pt, weight: "semibold")[#p.name]
        if p.at("summary", default: none) != none {
          linebreak()
          v(0.1cm)
          text(size: 9.5pt, fill: brand.gray-soft)[#p.summary]
        }
      },
    )
  }
  pagebreak()
}

// ============================================================
// Preview-end — sales CTA + cross-sell page for the preview PDF
//   - Appears after the last chapter in a preview PDF
//   - Lists the remaining patterns + a "get the full atlas" CTA box
// ============================================================

#let preview-end(
  accent: accents.default,
  next-patterns: (),
  cta-url: "patternatlas.press",
  cta-text: "Get the full atlas",
) = {
  set page(fill: brand.paper)
  v(0.5cm)
  text(size: 18pt, weight: "bold", font: fonts.body)[What you’ve seen so far]
  v(0.5cm)
  set par(leading: 0.72em)
  [
    You just finished Pattern 1 — the highest-weighted recovery path in this atlas. The full book continues with #str(next-patterns.len()) more, each ranked by the same composite evidence weight (corpus + rigour + research × 2). In order:
  ]
  v(0.5cm)
  for p in next-patterns {
    block(
      width: 100%,
      inset: (bottom: 7pt, top: 7pt),
      {
        set par(first-line-indent: 0pt)
        text(
          size: 8.5pt,
          fill: accent,
          weight: "semibold",
          font: fonts.display,
          tracking: 0.08em,
        )[#upper("Pattern " + str(p.number))]
        v(0.12cm)
        text(size: 11pt, weight: "semibold")[#p.name]
        if p.at("summary", default: none) != none {
          linebreak()
          v(0.08cm)
          text(size: 9pt, fill: brand.gray-soft)[#p.summary]
        }
      },
    )
  }
  v(0.8cm)
  align(center,
    block(
      stroke: 1.2pt + accent,
      inset: 18pt,
      radius: 4pt,
      width: 100%,
      {
        text(size: 13pt, weight: "bold", font: fonts.body)[#cta-text]
        v(0.3cm)
        text(size: 10pt, fill: brand.gray-soft, font: fonts.display, tracking: 0.05em)[#cta-url]
      },
    ),
  )
}

// ============================================================
// Citations appendix block helper
// ============================================================

#let citation(authors: "", year: 0, title: "", source: "", doi: none) = {
  block(
    inset: (top: 0pt, bottom: 6pt),
    {
      set text(size: 9pt)
      [#strong(authors) (#year). #title. #emph(source).]
      if doi != none {
        linebreak()
        text(size: 8.5pt, fill: brand.gray-soft)[doi: #doi]
      }
    },
  )
}

// ============================================================
// About-the-brand back-matter page
// ============================================================

#let about-pattern-atlas() = {
  set page(fill: brand.paper)
  v(0.5cm)
  text(size: 18pt, weight: "bold", font: fonts.body)[About Pattern Atlas]
  v(0.6cm)
  set par(leading: 0.72em)
  [
    Pattern Atlas publishes recovery atlases for chronic conditions. Each book is a synthesis of what patients have tried, what the published research says, and what to bring to your next clinician appointment. We are not doctors. We are researchers and editors who got tired of watching people drown in 2am forum scrolls.
  ]
  v(0.3cm)
  [
    Composite cases are fictional. Research citations are real. Disclaimers are honest. The questions in these books are the ones we wish we had asked.
  ]
  v(0.4cm)
  align(center, constellation(size: 24pt, fill: brand.body-ink))
}

// ============================================================
// Catalogue page — cross-sell to other Pattern Atlas titles
// ============================================================

#let catalogue(titles: ()) = {
  set page(fill: brand.paper)
  v(0.5cm)
  text(size: 18pt, weight: "bold", font: fonts.body)[Other Pattern Atlas titles]
  v(0.6cm)
  set par(leading: 0.72em)
  for (title, blurb) in titles {
    text(weight: "semibold", size: 12pt)[#title]
    linebreak()
    text(size: 10pt, fill: brand.gray-soft)[#blurb]
    v(0.4cm)
  }
}
