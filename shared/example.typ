// shared/example.typ — sample compilation using the Pattern Atlas template
//
// Build:  cd shared && typst compile example.typ
// Watch:  cd shared && typst watch example.typ
//
// This is a stub for proof-of-rendering. Real books live in
// products/<slug>/product/ebook.typ and import this template by relative path.

#import "template.typ": *

#show: book.with(
  title: "The SIBO Pattern Atlas",
  condition: "sibo",
  accent: accents.sibo,
  edition: 1,
  year: 2026,
)

// === Front matter ===

#cover(
  title: "The SIBO\nPattern Atlas",
  subtitle: "Ten recovery paths, the research behind each.",
  accent: accents.sibo,
  edition: 1,
  year: 2026,
)

#half-title(title: "The SIBO Pattern Atlas")

#colophon(
  title: "The SIBO Pattern Atlas",
  edition: 1,
  year: 2026,
)

#how-to-read(condition: "SIBO", n-patterns: 10)

#methodology(
  condition: "SIBO",
  n-sources: 247,
  n-papers: 42,
)

#how-we-ranked()

#red-flag-page((
  "Significant unintended weight loss",
  "Blood in stool, or stools that look black or tarry",
  "Severe abdominal pain that is new or worsening",
  "Persistent vomiting, or vomiting blood",
  "Fever alongside gastrointestinal symptoms",
  "Difficulty or pain when swallowing",
  "A new diagnosis of inflammatory bowel disease, coeliac disease, or any GI cancer",
))

// === A sample pattern chapter ===

= Antimicrobial, then maintenance

#composite-label()

#evidence-dossier(
  accent: accents.sibo,
  in_corpus_rating: 5,
  in_corpus_text: [Most-cited primary recovery path — 47 of 120 stories cite this as their first-line approach.],
  rigour_rating: 4,
  rigour_text: [Supporting stories typically include breath-test results, dosing details, and 6-month follow-ups.],
  research_rating: 5,
  research_text: [Foundational RCT (Pimentel 2011, NEJM) plus consensus follow-on. Maintenance layer is observational.],
)

#fact-box(
  title: "Quick-look",
  accent: accents.sibo,
  typical_timeline: "6–12 weeks active phase, ongoing maintenance",
  protocols_mentioned: "Rifaximin (Rx), herbal antimicrobial blends, low-FODMAP reintroduction",
  who_this_fits: "First-time-positive breath test, hydrogen-dominant, no prior treatment",
  key_risk: "Relapse within 3–6 months without a maintenance protocol",
)

The first appointment after a positive breath test rarely goes the way patients expect. The gastroenterologist looks at the result, says the word "Rifaximin," and the rest of the conversation feels rushed. Anna left her appointment with a prescription and a print-out of a low-FODMAP food list. She did not leave with a maintenance plan.

For three weeks, the protocol seemed to work. The bloating subsided. The afternoon fatigue lifted. By week six, she was sleeping through the night for the first time in eighteen months. By month five, the symptoms were back.

This is the most-described arc in the recovery literature: the antimicrobial works, the relapse follows, the second round is harder. The patients who break the cycle are the ones who treat the antimicrobial as the *opening move*, not the cure.

== What changed for Anna

She added a prokinetic her gastroenterologist agreed to prescribe off-label. She moved from strict low-FODMAP to a slow reintroduction. She kept a food log for ninety days. She did a second round of herbal antimicrobials at the four-month mark, before the relapse fully landed. None of these are guarantees — but each one is consistent with what the published protocols recommend after a first relapse.

#research-box(accent: accents.sibo)[
  *Pimentel et al. (2011, NEJM)* established Rifaximin's efficacy for non-constipation IBS, the population most overlapping with hydrogen-dominant SIBO. Eradication rates in trials cluster around 40–60%, with relapse rates over twelve months reported at roughly 35–45%.

  *Chedid et al. (2014, Global Advances in Health and Medicine)* compared herbal antimicrobial blends (Dysbiocide + FC-Cidal, Candibactin AR + Candibactin BR) head-to-head with Rifaximin and reported comparable normalisation of breath tests at four weeks.

  *Pimentel et al. (2016)* and subsequent work on motility have made the case for prokinetic maintenance — low-dose erythromycin or prucalopride — as the missing ingredient that keeps the migrating motor complex moving between meals and prevents stagnation.

  Where the literature is thin: there are no large randomised trials of *the sequence* (antimicrobial → diet reintroduction → prokinetic maintenance) as a complete protocol. The sequence is consensus among SIBO-focused clinicians; the evidence is observational.
]

#cautions-box[
  Rifaximin is a prescription antibiotic. Self-sourcing it is unsafe and in most jurisdictions illegal. Herbal antimicrobials interact with several common medications — *berberine* lowers blood sugar (caution with diabetic medication), *oregano oil* and *allicin* may interact with anticoagulants, *Candibactin AR* contains substantial thyme and oregano content that is contraindicated in pregnancy.

  Prokinetics are off-label for SIBO in most jurisdictions. Low-dose erythromycin is a macrolide antibiotic and is not appropriate for everyone — long-term use has known cardiac considerations.

  Anyone with inflammatory bowel disease, coeliac disease, prior bariatric surgery, or current pregnancy should not follow this pattern without explicit clinician oversight.
]

#doctor-questions(accent: accents.sibo, (
  "Given my breath-test result (hydrogen-dominant vs methane-dominant), which antimicrobial approach has the strongest evidence for my case?",
  "If I am prescribed Rifaximin, what is the plan if I relapse — at three months, six months, twelve months?",
  "Is a prokinetic appropriate for me as maintenance, and if so, which one and at what dose?",
  "How long should I stay on low-FODMAP before beginning reintroduction, and what reintroduction protocol do you recommend?",
  "What would tell us that this pattern is not working, and what is the next step if so?",
  "Are there underlying conditions — gastroparesis, ileocecal valve dysfunction, prior abdominal surgery, structural — that we should investigate before assuming this is a 'normal' SIBO case?",
))

// === Back matter (stub for layout verification) ===

#pagebreak()

= Citations

#citation(
  authors: "Pimentel M., et al.",
  year: 2011,
  title: "Rifaximin therapy for patients with irritable bowel syndrome without constipation",
  source: "New England Journal of Medicine, 364(1), 22–32",
  doi: "10.1056/NEJMoa1004409",
)

#citation(
  authors: "Chedid V., et al.",
  year: 2014,
  title: "Herbal therapy is equivalent to rifaximin for the treatment of small intestinal bacterial overgrowth",
  source: "Global Advances in Health and Medicine, 3(3), 16–24",
  doi: "10.7453/gahmj.2014.019",
)

#about-pattern-atlas()

#catalogue(titles: (
  ("The Reflux Pattern Atlas", "Recovery routines for chronic acid reflux and LPR."),
  ("The CFS Pattern Atlas", "Energy-envelope strategies and the post-viral fatigue literature. Forthcoming."),
))
