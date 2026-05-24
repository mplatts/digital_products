// Reusable styles for the ebook. Edit here; keep ebook.typ for content.

#let disclaimer-footer = [
  Educational content. Not medical advice.
  Consult your doctor before making changes to diet or medication.
]

#let book(
  title: "Untitled",
  author: "",
  body,
) = {
  set document(title: title, author: author)
  set page(
    paper: "a5",
    margin: (inside: 1.6cm, outside: 1.6cm, top: 1.8cm, bottom: 2.2cm),
    footer: context {
      let page-num = counter(page).get().first()
      set text(size: 7.5pt, fill: gray)
      grid(
        columns: (1fr, auto),
        align(left, emph(disclaimer-footer)),
        align(right, [#page-num]),
      )
    },
  )
  set text(font: "New Computer Modern", size: 10.5pt, lang: "en")
  set par(
    justify: true,
    leading: 0.72em,
    first-line-indent: (amount: 1.2em, all: false),
  )
  // Heading sans: Avenir Next is Mac-native. For cross-OS portability, drop
  // a Google Font like Inter into ./fonts/ and run with `typst --font-path ./fonts`.
  show heading: set text(font: "Avenir Next")
  show heading: set par(first-line-indent: 0pt)
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    v(1.2cm)
    text(size: 22pt, weight: "bold")[#it.body]
    v(0.8cm)
  }
  show heading.where(level: 2): it => {
    v(0.6em)
    text(size: 14pt, weight: "semibold")[#it.body]
    v(0.2em)
  }
  body
}

#let cover(title: "", subtitle: "", author: "", cover-image: none) = {
  set page(footer: none, margin: 0pt)
  if cover-image != none {
    // Full-bleed background photo.
    place(top + left, dx: 0pt, dy: 0pt,
      image(cover-image, width: 100%, height: 100%, fit: "cover"))
    // Title in the upper third (where the photo's negative space sits).
    place(top + center, dy: 2.2cm,
      block(width: 84%, [
        #set align(center)
        #text(size: 34pt, weight: "bold", font: "Avenir Next", fill: rgb("#2a2520"))[#title]
        #v(0.35cm)
        #text(size: 11.5pt, style: "italic", fill: rgb("#5a4f44"))[#subtitle]
      ]))
    // Author near the bottom edge.
    place(bottom + center, dy: -1.6cm,
      text(size: 10.5pt, font: "Avenir Next", weight: "medium", tracking: 0.15em, fill: rgb("#3a3530"))[#upper(author)])
  } else {
    set align(center + horizon)
    block(
      inset: 1.5cm,
      [
        #text(size: 28pt, weight: "bold", font: "Avenir Next")[#title]
        #v(0.4cm)
        #text(size: 14pt, style: "italic")[#subtitle]
        #v(1.2cm)
        #text(size: 11pt)[by #author]
      ],
    )
  }
  pagebreak()
}

#let disclaimer-page() = {
  pagebreak(weak: true)
  set align(left + horizon)
  block(width: 90%, [
    #set align(center)
    #text(size: 14pt, weight: "bold")[Important — read first]
    #v(0.6em)
    #set align(left)
    This guide describes a personal lifestyle routine and is for educational
    purposes only. It is *not medical advice*, not a diagnosis, and not a
    substitute for care from a qualified health professional.

    *If you are currently taking prescription medication* (including PPIs such
    as omeprazole, esomeprazole, or pantoprazole), do not change or stop your
    medication without speaking to your doctor. Rebound acid hypersecretion is
    a real risk.

    *See a doctor — do not rely on this guide — if you experience any of:*
    - Difficulty or painful swallowing
    - Vomiting blood, or stools that are black or tarry
    - Unexplained weight loss
    - Chest pain, or pain radiating to the arm or jaw
    - A diagnosis of Barrett's esophagus, peptic ulcer, hiatal hernia, or H. pylori infection
    - Symptoms that are severe, persistent, or worsening
  ])
  pagebreak()
}

#let callout(title: none, body) = {
  block(
    fill: rgb("#f4f1ea"),
    stroke: (left: 2pt + rgb("#b08a4a")),
    inset: (left: 12pt, right: 12pt, top: 10pt, bottom: 10pt),
    radius: 2pt,
    width: 100%,
    {
      if title != none {
        text(weight: "bold", size: 10pt)[#title]
        v(0.3em)
      }
      body
    },
  )
}

#let red-flag(body) = {
  block(
    fill: rgb("#fdf0ed"),
    stroke: (left: 2pt + rgb("#c0392b")),
    inset: 12pt,
    radius: 2pt,
    width: 100%,
    body,
  )
}

#let citation(body) = {
  block(
    fill: luma(245),
    inset: 12pt,
    radius: 2pt,
    width: 100%,
    text(size: 9.5pt, body),
  )
}
