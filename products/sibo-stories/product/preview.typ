// products/sibo-stories/product/preview.typ
//
// Preview / sample-chapter PDF for "The SIBO Pattern Atlas". The lead-magnet
// version: cover, front matter, full table of contents, the highest-ranked
// chapter in full, and a sales CTA at the end.
//
// Build:  from repo root —
//   typst compile --root . products/sibo-stories/product/preview.typ
// Watch:  from repo root —
//   typst watch --root . products/sibo-stories/product/preview.typ
//
// The --root flag is required because preview.typ imports from shared/ — Typst
// sandboxes file access to the document's directory by default. --root . lets
// the import reach up to the repo root.
//
// Output: preview.pdf — distribute as the email-opt-in lead magnet OR the
// "look inside" button on the landing page.
//
// Status: chapter 1 content is the v0 draft adapted from shared/example.typ.
// Will be revised during chapter drafting (Phase 5 of the research workflow).

#import "../../../shared/template.typ": *

#show: book.with(
  title: "The SIBO Pattern Atlas — Preview",
  condition: "sibo",
  accent: accents.sibo,
  edition: 1,
  year: 2026,
)

// ============================================================
// Front matter
// ============================================================

#cover(
  title: "The SIBO\nPattern Atlas",
  subtitle: "Ten recovery paths, ranked by what's actually working. — Preview edition",
  accent: accents.sibo,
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

// ============================================================
// Atlas overview — the full 10-pattern table of contents
// ============================================================

#atlas-overview(
  accent: accents.sibo,
  patterns: (
    (
      number: 1,
      name: "Antimicrobial, then maintenance",
      summary: "First-line Rifaximin (or herbal) protocol followed by dietary reintroduction and prokinetic maintenance. The textbook path most patients encounter first.",
    ),
    (
      number: 2,
      name: "Methane-dominant (IMO) combination",
      summary: "Rifaximin combined with Neomycin or allicin for methane-dominant SIBO, where single-agent treatment is documented to underperform.",
    ),
    (
      number: 3,
      name: "It wasn't SIBO (or it wasn't only SIBO)",
      summary: "Diagnostic correction: thyroid, post-infectious IBS, mast-cell, autoimmune, or structural conditions misdiagnosed as SIBO. Treatment without re-diagnosis fails.",
    ),
    (
      number: 4,
      name: "High Dose Sulfur (MSM)",
      summary: "An off-label naturopathic protocol — 30g MSM powder daily for 8 weeks after titration — credited by a substantial independent r/SIBO adherent base, especially for hydrogen-sulfide-dominant cases. No peer-reviewed RCT at this dose.",
    ),
    (
      number: 5,
      name: "Elemental diet",
      summary: "2–3 weeks of medically-supervised elemental formula. High effectiveness in studies; hard to actually complete. Not a self-administered protocol.",
    ),
    (
      number: 6,
      name: "The relapse-survivor path",
      summary: "First round worked, then it didn't. Second-round focus on the underlying driver — motility, structure, stress, vagal tone — before repeating the kill phase.",
    ),
    (
      number: 7,
      name: "Herbal, biphasic",
      summary: "Herbal antimicrobial protocols (Candibactin AR/BR, allicin, berberine) in a two-phase structure: kill phase + reinoculation. Comparable efficacy to Rifaximin in head-to-head trials.",
    ),
    (
      number: 8,
      name: "When the structure is the cause",
      summary: "SIBO secondary to anatomical factors — adhesions, gastroparesis, blind-loop, ileocecal valve. Treatment without addressing structure tends to recur.",
    ),
    (
      number: 9,
      name: "When autoimmunity is the driver",
      summary: "SIBO secondary to scleroderma, Hashimoto's, autoimmune gastritis, or post-COVID autoimmune flare. Requires coordination across specialties.",
    ),
    (
      number: 10,
      name: "Managed, not cured",
      summary: "When durable remission is not reached, sustainable management becomes the goal — modified diet long-term, pulsed herbals, lifestyle support, ongoing clinician relationship.",
    ),
  ),
)

// ============================================================
// PATTERN 1 — full sample chapter
// ============================================================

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
  protocols_mentioned: "Rifaximin (Rx), prokinetic maintenance, low-FODMAP reintroduction",
  who_this_fits: "First-time-positive breath test, hydrogen-dominant, no prior treatment",
  key_risk: "Relapse within 3–6 months without a maintenance protocol",
)

The sequence the supporting stories most often describe runs in three steps. The exact specifics each step uses are below — verbatim from the published Pimentel protocols and the recovery stories that follow them.

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Step 1 of 3 · Kill phase",
  name: "Rifaximin",
  classification: "Prescription antibiotic",
  dose: "550 mg",
  frequency: "Three times daily (TID), with meals",
  duration: "14 days",
  form: "Oral tablet",
  brand_notes: "Sold as Xifaxan (US/UK). Prescription-only. Often requires insurance prior-authorisation; cash retail is typically $1,500–$2,000 USD for the 14-day course.",
  cost_approx: "$50–$150 USD with insurance; $1,500–$2,000 cash",
  source: "Pimentel et al. 2011, NEJM (TARGET trials). Replicated in subsequent SIBO-specific observational work.",
)

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Step 2 of 3 · Diet phase",
  name: "Low-FODMAP elimination, then structured reintroduction",
  classification: "Dietary protocol",
  dose: [Strict elimination of high-FODMAP foods (fermentable oligo-, di-, mono-saccharides and polyols)],
  frequency: "All meals, 6–8 weeks elimination",
  duration: "6–8 weeks elimination, then 8–12 weeks structured reintroduction (3 days per food group)",
  form: "Dietary protocol; no supplement",
  brand_notes: "The Monash University Low FODMAP Diet app is the most-cited reference. The Siebecker SIBO-specific diet is a stricter variant some stories follow.",
  cost_approx: "$9 USD (Monash app, one-time). Food costs may rise during reintroduction.",
  source: "Monash University clinical research; Siebecker patient-facing materials at siboinfo.com.",
)

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Step 3 of 3 · Maintenance",
  name: "Prokinetic (motility support)",
  classification: "Prescription, off-label for SIBO",
  dose: "Low-dose: prucalopride 1 mg, OR low-dose erythromycin 50 mg, OR low-dose naltrexone 2.5–4.5 mg",
  frequency: "Once nightly (varies by drug)",
  duration: "Ongoing — most stories describe at least 6 months, often 12+ months",
  form: "Oral tablet",
  brand_notes: "Prucalopride sold as Motegrity (US) / Resolor (UK). Erythromycin and LDN are generic. Prokinetic choice usually depends on insurance + prescriber comfort.",
  cost_approx: "$10–$30/month generic erythromycin or LDN; $400+/month brand prucalopride.",
  source: "Pimentel et al. 2016 on motility maintenance; consensus among SIBO-focused clinicians (Siebecker, Jacobi). Off-label use; not FDA-approved for SIBO specifically.",
)

== The breath test

Anna had been sitting on the result for two weeks before she could get the specialist appointment. The hospital's gastroenterology clinic had a six-month waiting list for new patients, and her GP had ordered the breath test on the basis of two years of symptoms nobody could explain: the bloating that began thirty minutes after every meal regardless of what she ate, the afternoon fog that made one o'clock meetings impossible, the brittle digestion that meant she had stopped accepting dinner invitations.

The result came back hydrogen-dominant. The specific number — 67 parts per million at minute 90 — meant nothing to her. The GP printed the result, circled it with a green pen, and said *"This is what we were looking for."*

== The specialist appointment

The gastroenterologist read the print-out for about twelve seconds. He explained, in a voice that suggested he had done this conversation thousands of times before, that Rifaximin was the standard of care for hydrogen-dominant SIBO and that she would take it three times a day for two weeks. He printed a low-FODMAP food list from his desktop and handed it to her. The appointment lasted nineteen minutes. He did not mention what to do if the symptoms came back.

This is the script the supporting recovery stories describe most often. The diagnosis that took years arrives in nineteen minutes. The protocol that will shape the next year of the patient's life arrives as a printout and a prescription. The maintenance plan — the part that, in retrospect, will turn out to matter as much as the antibiotic — is not part of the conversation.

== The first three weeks

The fourteen days of Rifaximin were transformative in a way Anna would later, in retrospect, recognise as ordinary. The bloating began to subside on day four. By day eight, she could eat a bowl of pasta without feeling like she had inhaled a beach ball. By day fourteen — the last day of the course — she slept through the night for the first time in eighteen months. By the start of week three, she was making plans for the future in a way she had not allowed herself to in two years.

It worked. The standard-of-care protocol worked.

== The relapse

Somewhere between month four and month five, it stopped working.

The relapse did not arrive in a dramatic moment. Anna's recovery had become her new normal, and the first signs of return were quiet enough to be mistaken for ordinary discomfort. A slow bloat after a heavy dinner. An afternoon that felt foggier than it should. Two weeks of subtle tells before she was willing to admit that she was back where she had started.

This is the most-described arc in the recovery literature. The antimicrobial works. The relapse follows. The second round is harder. The patients who eventually break the cycle are the ones who treat the antimicrobial as the *opening move*, not the cure.

== The missing piece

The second specialist appointment was even shorter than the first. The gastroenterologist prescribed another fourteen days of Rifaximin and said, in the same practised voice, *"Sometimes it takes more than one round."*

Anna paused at the door on the way out. *"Is there anything I can do to make it stick this time?"*

The doctor looked up. *"Talk to a dietitian about low-FODMAP."*

She had already done that. She had the Monash University app on her phone. She had eliminated and reintroduced and tracked and labelled. The low-FODMAP work was not the missing piece.

The missing piece — Anna would learn at two in the morning, listening to Dr Allison Siebecker explain migrating motor complexes on a podcast whose name she would forget — was that the antibiotic clears the bacteria, but if the gut's natural housekeeping function (the MMC, the wave-like contractions that sweep the small intestine between meals) is impaired, the bacteria come back. Antibiotics without motility support are buckets without a hole in the bottom. You fill them. They fill back up.

== The second-round protocol

What Anna asked for at her third appointment was different. She had her notes. She wanted to know whether the doctor would consider, in addition to the second course of Rifaximin, a low-dose prokinetic — prucalopride, off-label, 1 mg at bedtime — for the maintenance phase. She had bookmarked the Pimentel 2016 paper. She had a printout of her own food log showing the specific timing of her relapses (worse after high-fat meals, worse after the second espresso). She came in with questions.

The gastroenterologist surprised her by agreeing.

The second round of Rifaximin worked again, though more slowly. By week three the symptoms were lifting; by week six the sleep was back. This time she did not reintroduce trigger foods at week ten the way she had the first time. She held the modified diet for a full twelve weeks. She started the prucalopride during week six. She kept the food log for ninety days, which gave her enough data to identify three foods (raw garlic, dried onion in sauces, stone fruits at certain times of year) that consistently preceded a flare.

== One year out

At twelve months out from the second course, Anna had not had what she would call a full relapse. She had had bad weeks — a tough Christmas, a stomach bug that took her weeks to fully recover from — but the baseline was stable in a way it had never been on standard care alone.

She had not been *cured*. The protocol she ended up running was the maintenance protocol, with periodic herbal pulses if symptoms crept up, and a prokinetic she expected to be on for years. The story she told herself was no longer *"I beat SIBO"* but *"I am managing this, and I know what to do when it tries to come back."*

That, in the end, is the shape of recovery for this pattern. Not a cure, but a system. Not a moment, but a routine.

== What the corpus tells us about this path

Of the stories we analysed where the patient eventually reached durable symptom resolution, this pattern was the most-cited primary approach.

The stories that *failed* on this pattern most often described:

- Not adding a maintenance layer after the initial Rifaximin course
- Reintroducing trigger foods too quickly after symptom relief
- Treating diet as the cure rather than the support for the cure
- Not investigating an underlying driver when the second round failed (see Pattern 6 — *The relapse-survivor path*)

The stories that *succeeded* most often described all four of those mistakes — *and* the realisation, sometimes years later, that the protocol they thought had failed was actually missing a piece. The success arc is not *"I tried Rifaximin and it worked."* It is *"I tried Rifaximin, it worked, it stopped working, and then I figured out what else needed to be in the box."*

This is the version of the protocol the book recommends you take to your gastroenterologist — not the standard nineteen-minute version, but the version that asks about prokinetics and underlying motility and what the second-round plan looks like before the first round even ends. The questions worth bringing to that conversation are on the next page.

#research-box(accent: accents.sibo)[
  *Pimentel et al. (2011, NEJM)* established Rifaximin's efficacy for non-constipation IBS, the population most overlapping with hydrogen-dominant SIBO. Eradication rates in trials cluster around 40–60%, with relapse rates over twelve months reported at roughly 35–45%.

  *Chedid et al. (2014, Global Advances in Health and Medicine)* compared herbal antimicrobial blends (Dysbiocide + FC-Cidal, Candibactin AR + Candibactin BR) head-to-head with Rifaximin and reported comparable normalisation of breath tests at four weeks.

  *Pimentel et al. (2016)* and subsequent work on motility have made the case for prokinetic maintenance — low-dose erythromycin or prucalopride — as the missing ingredient that keeps the migrating motor complex moving between meals and prevents stagnation.

  *Where the literature is thin:* there are no large randomised trials of *the sequence* (antimicrobial → diet reintroduction → prokinetic maintenance) as a complete protocol. The sequence is consensus among SIBO-focused clinicians; the evidence is observational.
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
  "Are there underlying conditions — gastroparesis, ileocecal valve dysfunction, prior abdominal surgery, structural causes — that we should investigate before assuming this is a 'standard' SIBO case?",
))

// ============================================================
// PATTERN 2 — When it's methane (IMO)
// ============================================================

= When it's methane (IMO)

#composite-label()

#evidence-dossier(
  accent: accents.sibo,
  in_corpus_rating: 4,
  in_corpus_text: [Second-most-cited primary path — roughly 25 of 120 stories describe methane-specific combination protocols. Lower share than Pattern 1, but a distinct cohort.],
  rigour_rating: 4,
  rigour_text: [Stories often include both breath-test numbers (CH₄ baseline + 90-minute rise) and clear before/after timelines. Methane patients tend to track their own data.],
  research_rating: 4,
  research_text: [Pimentel et al. on IMO + the 2020 ACG IMO guidelines + Chedid 2014 on the herbal alternative. RCT evidence is thinner than for hydrogen-dominant SIBO.],
)

#fact-box(
  title: "Quick-look",
  accent: accents.sibo,
  typical_timeline: "4–8 weeks active phase, ongoing maintenance",
  protocols_mentioned: "Rifaximin + Neomycin, OR Rifaximin + Allimax (allicin), then LDN for maintenance",
  who_this_fits: "Methane-dominant breath test (CH₄ ≥10 ppm baseline, often rising), constipation-dominant presentation, often years misdiagnosed as IBS-C",
  key_risk: "Methane is harder to shift than hydrogen. Single-agent treatment commonly fails — combination protocols are the norm.",
)

The methane protocol is not the standard SIBO protocol. Single-agent Rifaximin clears hydrogen-dominant SIBO at acceptable rates; against methane-producing archaea, it underperforms on its own. Two combinations dominate the literature and the recovery stories. The third block describes the maintenance layer the high-relapse rate makes essential.

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Option A · Kill phase",
  name: "Rifaximin + Neomycin",
  classification: "Two prescription antibiotics in combination",
  dose: "Rifaximin 550 mg + Neomycin 500 mg",
  frequency: "Rifaximin three times daily (TID); Neomycin twice daily (BID)",
  duration: "14 days",
  form: "Both oral tablets",
  brand_notes: "Rifaximin = Xifaxan; Neomycin = generic. Neomycin requires a separate prescription and is sometimes hard to get in the SIBO indication. Combined cash retail typically $1,800–$2,400 USD for the 14-day course.",
  cost_approx: "$100–$300 with insurance; $1,800–$2,400 cash",
  source: "Pimentel et al. on IMO combination protocols; ACG 2020 IMO guidelines.",
)

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Option B · Kill phase",
  name: "Rifaximin + Allimax (stabilised allicin)",
  classification: "Prescription antibiotic + OTC herbal",
  dose: "Rifaximin 550 mg + Allimax 450 mg (one capsule contains ~180 mg of allicin)",
  frequency: "Both three times daily (TID), with meals",
  duration: "28 days (longer than Option A because the herbal works more slowly)",
  form: "Both oral capsules",
  brand_notes: "Allimax is the most-cited stabilised-allicin product (Allimax International, UK). Other allicin supplements vary widely in stabilisation quality — most have lower active-compound content than the label suggests.",
  cost_approx: "$60–$100 for Allimax 28-day; Rifaximin same as Option A",
  source: "Chedid et al. 2014 on allicin vs antibiotics in methane-dominant SIBO. Used when Neomycin is unavailable, unaffordable, or contraindicated.",
)

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Step 3 · Maintenance",
  name: "Low-dose naltrexone (LDN)",
  classification: "Prescription, off-label for SIBO",
  dose: "2.5 mg → 4.5 mg, titrated up over 2–4 weeks",
  frequency: "Once nightly",
  duration: "Ongoing — most stories describe at least 6 months, often 12+ months",
  form: "Oral tablet (often compounded — most pharmacies don't stock low-dose strengths)",
  brand_notes: "LDN is the preferred prokinetic for methane-dominant maintenance because of the anti-archaeal effect at low dose. Requires a compounding pharmacy that does LDN — not every chemist will. Generic naltrexone exists at 50 mg standard dose; the low-dose 4.5 mg version is compound-only in most jurisdictions.",
  cost_approx: "$20–$50/month compounded LDN",
  source: "Anecdotal-clinical (Siebecker, Jacobi, Pimentel). Off-label use; not FDA-approved for SIBO. The mechanism is the anti-inflammatory + prokinetic effect at low dose, distinct from the addiction-treatment use at 50 mg.",
)

== Six years of IBS-C

Marcus had been diagnosed with irritable bowel syndrome — constipation-predominant — at twenty-eight. He was thirty-four when he sat in a different GP's office and finally got the breath test that explained the previous six years.

The intervening years had followed the script. Fibre supplements that made the bloating worse. Magnesium citrate that worked for a week and stopped. A six-month attempt at low-FODMAP that gave him brief relief and then stopped doing anything. Linaclotide for a while. Various probiotics. The kind of slow, undramatic decline that does not feel like a medical emergency but adds up to a life in which he had stopped accepting after-work drinks because he never knew what his digestion would do.

== The locum's question

His regular GP was on leave. The locum — a woman in her early thirties, ten minutes into the appointment — asked the question nobody else had asked.

*"Has anyone ever ordered a breath test to check for SIBO? Specifically the methane-dominant variant?"*

Marcus had vaguely heard of SIBO. He had not heard the word *methane* in that context. The locum explained, in the kind of efficient summary that suggested she had recently learned this herself: hydrogen-dominant SIBO presents with diarrhoea and bloating. Methane-dominant — now formally called intestinal methanogen overgrowth, IMO — presents with constipation and bloating. The methane gas itself slows transit. Patients with IBS-C without a clear cause often turn out to have IMO.

The breath test was ordered. Two weeks later: methane baseline 14 ppm, rising to 47 ppm at 90 minutes. Both numbers above the diagnostic threshold. Marcus had IMO.

== The combination decision

The gastroenterologist Marcus was referred to was familiar with the IMO protocols. He explained the difference up front. Rifaximin alone — the standard antimicrobial for SIBO — does not work well against methane-producing archaea. The combination protocols do. There were two options.

Option A — Rifaximin paired with Neomycin, both for fourteen days. Strong evidence base, slightly higher cost. Marcus's insurance covered Rifaximin but not Neomycin for an off-label SIBO use. The out-of-pocket would be around \$400.

Option B — Rifaximin paired with stabilised allicin (the active compound in garlic), over twenty-eight days. Comparable outcomes per the published head-to-head trials, lower out-of-pocket, but longer. About \$100 for the allicin.

Marcus chose Option B. The gastroenterologist did not push back. He did note — and this was the part that mattered — that the kill phase was not where most methane patients failed. The relapse rate without a maintenance protocol was high. They needed to plan the maintenance before the kill even started.

== The slow clearance

Methane is slower to shift than hydrogen. Marcus did not have Anna's three-week transformation. He had something quieter and more incremental. By week three of the protocol, his stool frequency had moved from once every three or four days to roughly every other day. By week six (two weeks after the antimicrobial course ended), he was at once a day, sometimes more. The bloating did not vanish so much as recede.

He kept a transit-time log for ninety days, mostly because his wife rolled her eyes at his pre-tracking lifestyle and he wanted to have data to point at when she did it again.

== LDN as the maintenance choice

The maintenance conversation happened at week eight. Marcus's doctor recommended low-dose naltrexone — LDN — at 2.5 mg nightly, titrated up to 4.5 mg over the first month. LDN is the maintenance choice the methane-dominant literature has settled on, partly because of its prokinetic effect (motility support, like prucalopride in the hydrogen-dominant maintenance pattern) and partly because of a separate anti-archaeal effect at low dose that hydrogen patients do not need.

Getting LDN required a compounding pharmacy. Marcus's regular pharmacy did not stock it; his doctor sent the prescription to a specialist compound chemist in the next town. The cost was thirty-eight dollars a month. Marcus had been paying more than that for over-the-counter laxatives that did less.

== One year out

Twelve months after starting Option B, Marcus's last breath test showed methane within normal range. He had not had a methane-driven flare since month four. He had had two minor episodes that he attributed to specific food triggers (raw onion, in particular, which he had pre-emptively excluded for years and reintroduced in month nine — confirming, expensively, that it was indeed a trigger for him).

He kept the LDN. He kept the meal spacing. He kept the data log, more out of habit now than necessity.

His story is the methane-dominant version of the recovery shape: not a cure, but a system. Slower than the hydrogen version. Different maintenance protocol. The same lesson — that the antimicrobial is the opening move and the maintenance is what keeps the win — but with different drugs and a longer arc.

== What the corpus tells us about this path

Of the methane-dominant stories we analysed, the most common failure mode was *single-agent treatment* — patients given Rifaximin alone and surprised when it did not clear the methane. The 2020 ACG IMO guidelines now formally recommend combination treatment for methane, but practice varies and many patients still encounter the single-agent first attempt.

The second most common failure was *skipping the maintenance step*. Without LDN or equivalent prokinetic support, relapse rates among the methane-dominant cohort in our corpus were noticeably higher than the hydrogen-dominant equivalents — consistent with the published observation that methane patients are harder to keep clear.

The third pattern: misdiagnosis duration. Many methane-dominant adherents in our corpus described five to ten years of an "IBS-C" diagnosis before anyone ordered a breath test. The diagnostic question is not always asked, especially in male patients (methane-dominant IMO is more prevalent in women, which sometimes biases referral patterns in the wrong direction).

#research-box(accent: accents.sibo)[
  *Pimentel et al.* established the methane-dominant subtype's distinct clinical profile and the case for combination antimicrobials. Single-agent Rifaximin underperforms against methane-producing archaea (which are not bacteria, technically — and that mechanistic detail is part of why the standard SIBO antibiotic alone is less effective).

  *Chedid et al. 2014* compared herbal antimicrobials including allicin head-to-head with antibiotic protocols. For methane-dominant cases, the allicin-containing herbal arm produced comparable breath-test normalisation — important because it gives patients without affordable access to Neomycin a real second option.

  *ACG 2020 Clinical Guideline on SIBO* formally classified IMO as a distinct diagnostic entity (the term replaces the older "methane-dominant SIBO"). Combination antimicrobial treatment is the recommended approach.

  *LDN as maintenance* is less formally evidenced than the kill protocols. The case for LDN in methane-dominant SIBO maintenance rests on clinical experience (Siebecker, Jacobi), the documented anti-archaeal effect at low dose, and observational data on relapse rates with vs without LDN. There is no large RCT specifically on LDN-maintenance-after-IMO-kill.
]

#cautions-box[
  Neomycin is an aminoglycoside antibiotic with well-documented ototoxicity at high doses, and small accumulating doses over long courses. The 14-day SIBO course is short enough that ototoxicity is rare, but patients with pre-existing hearing loss or kidney impairment should have the risk discussed explicitly with the prescriber.

  Allimax (and other stabilised-allicin products) interact with anticoagulants and may modestly lower blood pressure. The allicin content of off-the-shelf garlic supplements is highly variable — the published research uses specifically Allimax or comparable stabilised products, not raw garlic and not unstabilised garlic-powder supplements.

  Low-dose naltrexone is contraindicated in patients on opioid analgesics or opioid-dependent. Its prokinetic + anti-inflammatory mechanism at low dose is distinct from the addiction-treatment mechanism at 50 mg, but the contraindication on opioids still applies. Compounding-pharmacy quality varies; use one with documented LDN experience.

  Anyone with inflammatory bowel disease, prior bariatric surgery, or current pregnancy should not follow this pattern without explicit clinician oversight. Methane-dominant SIBO/IMO can coexist with structural causes that need their own workup — see Pattern 7 (*When the structure is the cause*).
]

#doctor-questions(accent: accents.sibo, (
  "My breath test shows methane-dominant — does that change which antimicrobial protocol you'd recommend, and how?",
  "Are you familiar with the 2020 ACG IMO guideline? What is your current preferred combination protocol for methane-dominant cases?",
  "If we go with Rifaximin + Neomycin, what is the plan for the ototoxicity risk monitoring (any baseline audiogram, kidney function check)?",
  "If we go with Rifaximin + Allimax, how do you handle the longer 28-day timeline and what would tell us it is working at the right pace?",
  "What is your maintenance plan after the kill phase ends? Specifically, are you comfortable prescribing LDN, and is there a compounding pharmacy you recommend?",
  "Given methane is harder to keep clear than hydrogen, what is the plan if I relapse at six months, twelve months, eighteen months?",
  "Are there underlying causes — slow transit / colonic inertia, post-infectious autoimmune motility, prior abdominal surgery — that you would investigate alongside the SIBO treatment for me specifically?",
))

// ============================================================
// PATTERN 3 — It wasn't SIBO (or it wasn't only SIBO)
// ============================================================

= It wasn't SIBO (or it wasn't only SIBO)

#composite-label()

#evidence-dossier(
  accent: accents.sibo,
  in_corpus_rating: 4,
  in_corpus_text: [Pattern is described by roughly 30 of 120 stories — patients whose SIBO treatments kept failing because a parent condition was driving the overgrowth. Two of our most-upvoted r/SIBO source threads belong here.],
  rigour_rating: 3,
  rigour_text: [Stories are detailed on the diagnostic-detective work but vary on long-term follow-up. The pivot moment is well-documented; the maintenance phase less so.],
  research_rating: 4,
  research_text: [Pimentel's anti-vinculin / IBS-Smart work, scleroderma-GI literature, thyroid-motility literature, established post-bariatric anatomy considerations. Multiple peer-reviewed strands.],
)

#fact-box(
  title: "Quick-look",
  accent: accents.sibo,
  typical_timeline: "1–3 months to re-test and re-route; then patient moves to the protocol that fits the actual diagnosis",
  protocols_mentioned: "IBS-Smart antibody panel, full thyroid panel, motility studies (gastric emptying / SmartPill), abdominal imaging",
  who_this_fits: "Two or more failed SIBO treatments without lasting remission; symptoms that don't fit a 'simple' hydrogen-dominant picture; coexisting symptoms outside the GI (skin, fatigue, joint, cycle)",
  key_risk: "Diagnostic over-testing — patients can collect tests faster than they integrate them. Some private tests have unclear validation.",
)

This chapter is different from the others. The protocol is not a kill phase or a supplement regimen — it is a *re-investigation*. The blocks below describe the three most-cited diagnostic workups in our corpus when standard SIBO treatment keeps failing. Which one matters most depends entirely on what the actual underlying condition turns out to be.

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Investigation 1 of 3",
  name: "IBS-Smart antibody panel",
  classification: "Diagnostic blood test",
  dose: "Anti-vinculin and anti-CdtB antibody titres",
  frequency: "Once (single blood draw)",
  duration: "Results in roughly 7–10 days",
  form: "Venous blood draw, sent to specialist lab",
  brand_notes: "IBS-Smart is the proprietary panel from Gemelli Biotech (US). The 'home-brew' equivalents from other labs vary in validation quality — IBS-Smart is the test with the strongest Pimentel-group evidence base.",
  cost_approx: "$200–$300 USD (cash; rarely covered by insurance)",
  source: "Pimentel et al. on anti-vinculin and post-infectious IBS. Identifies patients whose motility dysfunction is autoimmune-driven following an episode of food poisoning.",
)

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Investigation 2 of 3",
  name: "Full thyroid panel (not just TSH)",
  classification: "Diagnostic blood test",
  dose: "TSH + free T3 + free T4 + reverse T3 + TPO antibodies + thyroglobulin antibodies",
  frequency: "Once initially, repeat if treatment begins",
  duration: "Results in 3–5 days",
  form: "Venous blood draw, standard lab",
  brand_notes: "TSH alone is the standard GP test and misses Hashimoto's, T3 conversion impairment, and DIO2 variant–related issues. A 'full' panel costs more but catches what TSH-only misses. Genetic test for DIO2 variant (e.g. via 23andMe data piped through specialist interpretation) is a useful add-on for patients with poor T4-to-T3 conversion.",
  cost_approx: "$80–$200 USD for the panel; $0–$50 for DIO2 if using existing 23andMe data",
  source: "Established thyroid-motility literature. Hashimoto's is more common than the SIBO community recognises and frequently sits underneath stubborn SIBO presentations.",
)

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Investigation 3 of 3",
  name: "Motility study (gastric emptying scan or SmartPill)",
  classification: "Nuclear medicine imaging or wireless capsule",
  dose: "Standard meal (eggs and toast) + radioactive tracer, OR ingestible motility capsule",
  frequency: "Once",
  duration: "Same-day 4-hour study for gastric emptying scan; 1–5 days for SmartPill (capsule transit time)",
  form: "Imaging (gastric emptying scan) or ingestible device (SmartPill)",
  brand_notes: "Gastric emptying scintigraphy is the gold standard. SmartPill is a wireless motility capsule that measures whole-gut transit. Either identifies gastroparesis (delayed gastric emptying) or colonic inertia (slow large-bowel transit) as a driver behind refractory SIBO.",
  cost_approx: "$400–$1,200 USD with insurance; $1,500–$3,000 cash for SmartPill",
  source: "Standard motility-clinic protocols. Often missed because GI clinics don't routinely order motility studies for SIBO patients.",
)

== Three rounds of Rifaximin

Sarah was around this loop three times before someone asked the right question.

Her first SIBO breath test was positive at twenty-eight. Hydrogen-dominant. The standard Rifaximin protocol. Two weeks of relief, then symptoms back at month four. Second round at month six — same story. Third round at month fourteen. By then the protocol felt less like treatment and more like a hobby she could not quit. She had spreadsheets. She had food logs. She had a folder of test results that no one ever quite looked at together.

== The gastro who finally read the folder

A friend recommended a new gastroenterologist who actually specialised in SIBO. Sarah went mostly because she had nothing left to try. The appointment was an hour long. Half of it was the gastroenterologist reading her folder.

Then she asked the question: *"There's a stomach bug in your history at twenty-two. Has anyone ever ordered an IBS-Smart panel?"*

Sarah had not heard of IBS-Smart. The gastroenterologist explained, with the kind of patience that comes from explaining the same thing five times a week, that food poisoning can leave behind antibodies that disrupt gut motility for years afterward. The bacteria release a toxin called CdtB. The body makes antibodies against CdtB that cross-react with a protein in the gut nerves called vinculin. The result: chronically slow motility, which creates the conditions for bacterial overgrowth, which the breath test then detects.

Standard SIBO treatment clears the overgrowth. It does nothing about the underlying motility dysfunction. The patient relapses. Pattern 3.

== The test

The panel came back two weeks later. Anti-vinculin: high. Anti-CdtB: high. Sarah had post-infectious IBS-D with documented autoimmune motility dysfunction. The bacteria she had been killing every twelve months were a downstream symptom, not the root.

== The re-routing

The treatment plan was different. The gastro added low-dose naltrexone — 4.5 mg nightly — to dampen the autoimmune component. She added prucalopride as a daily prokinetic. The next Rifaximin course was scheduled, but as a *clean-up* of the existing overgrowth, not as the main treatment.

The clean-up Rifaximin held. Six months out — no relapse. Twelve months out — still steady. The first time in five years.

Sarah kept the LDN. She kept the prucalopride. The pattern she eventually settled into looked like maintenance from Chapter 1 with an LDN layer added — but the *story* of how she got there was the diagnostic detour, not the protocol stack.

== One year out

What Sarah took from the arc was not that SIBO was unfixable. It was that her SIBO had a parent condition that was hiding behind a normal-looking blood panel until someone ordered the right test. Pattern 3 is not really about *treatment.* It is about *re-investigation* — the willingness to step back when the protocol keeps failing, ask what else might be going on, and pay for the additional tests that mainstream care does not routinely order.

== What the corpus tells us about this path

Of the stories in our corpus where standard SIBO treatments kept failing, the most-described pivot was finding a parent condition. The four most-cited ones:

- *Post-infectious IBS* with anti-vinculin antibodies (Sarah's pattern). Diagnostic test: IBS-Smart.
- *Thyroid* — Hashimoto's, T3 conversion impairment, DIO2 variant. Diagnostic test: full thyroid panel + DIO2.
- *Mast cell activation syndrome (MCAS)* — for patients whose symptoms include flushing, food intolerances across many categories, and skin reactions.
- *Structural causes* — adhesions, ileocecal valve dysfunction, gastroparesis. Pattern 8 covers this in depth.

The common failure mode in this pattern is *not asking the question.* SIBO treatment is delivered without a workup for what is driving the SIBO. The patients who get out of the cycle are almost always the ones who pushed for, or were lucky enough to be sent for, the parent-condition workup.

#research-box(accent: accents.sibo)[
  *Pimentel et al.* on anti-vinculin and anti-CdtB established the post-infectious autoimmune-motility mechanism. Roughly 60% of IBS-D patients in the original studies showed elevated antibody titres, suggesting that a substantial fraction of "IBS-D-with-SIBO" cases are autoimmune-motility-driven downstream of a long-past food poisoning episode.

  *Thyroid-motility literature* is well-established outside the SIBO community — hypothyroidism (including subclinical hypothyroidism and T3 conversion impairment) slows transit, creates conditions for overgrowth, and recovers when thyroid hormone is restored to physiologic levels. The connection is under-recognised in primary care because TSH alone misses the relevant subset.

  *Motility studies (gastric emptying scintigraphy, SmartPill)* are validated diagnostic tools for gastroparesis and colonic inertia. Often not ordered for SIBO patients because GI clinics route the SIBO complaint to the breath test pathway rather than the motility pathway.

  *Where the literature is thin:* there is no large RCT specifically on *"work up the parent condition first, then treat the SIBO."* The recommendation is consensus among SIBO-focused clinicians (Pimentel, Siebecker, Jacobi). The strongest direct evidence is the post-infectious IBS literature; the rest is mechanistic + clinical-experience.
]

#cautions-box[
  Diagnostic over-testing is the failure mode of this pattern. Patients can collect specialised tests faster than they integrate them, sometimes pursuing every available functional-medicine panel without a coherent hypothesis. The right approach is hypothesis-driven: pick the test that matches your strongest symptom cluster, run it, integrate the result with a clinician, then decide what next.

  Many private SIBO-adjacent tests (heavy metal hair analyses, certain "gut microbiome" panels, organic acids tests) have unclear clinical validation. Spend money on validated tests first — IBS-Smart, full thyroid panel, motility studies, breath tests — before pursuing the less-validated options.

  Low-dose naltrexone is contraindicated in patients on opioid analgesics. The compounding-pharmacy considerations from Pattern 2 still apply.

  Working with a clinician who is willing to order outside-the-standard tests is critical. GP referral to a SIBO-aware gastroenterologist or a functional medicine practitioner with research-grade testing access is usually the unlock.
]

#doctor-questions(accent: accents.sibo, (
  "Has my standard SIBO treatment failed enough times that we should investigate what is underneath, rather than repeating the protocol?",
  "Given my history of food poisoning at any point in life, would you order an IBS-Smart anti-vinculin / anti-CdtB panel?",
  "What is my full thyroid picture beyond TSH — free T3, free T4, reverse T3, TPO antibodies, thyroglobulin antibodies?",
  "Is a gastric emptying scintigraphy or SmartPill motility study warranted for me to rule out gastroparesis or colonic inertia?",
  "Are my non-GI symptoms (fatigue, skin, joint, cycle, mood) potentially part of a single underlying condition that is also driving the SIBO?",
  "If the underlying cause is autoimmune (post-infectious IBS, Hashimoto's), would you consider low-dose naltrexone as part of the long-term plan?",
  "What would change about my treatment if we identified a parent condition versus continuing the SIBO-only approach?",
))

// ============================================================
// PATTERN 4 — High Dose Sulfur (MSM / HDS)
// ============================================================

= High Dose Sulfur (MSM)

#composite-label()

#evidence-dossier(
  accent: accents.sibo,
  in_corpus_rating: 5,
  in_corpus_text: [Twelve high-engagement r/SIBO threads in our corpus describe this protocol, including multi-month independent update series. Disproportionately cited by hydrogen-sulfide-dominant cases.],
  rigour_rating: 4,
  rigour_text: [Several of the supporting stories are unusually rigorous — multi-month update series documenting titration, side effects, monthly progress, and co-factor adjustments. Above average for patient-forum recoveries.],
  research_rating: 1,
  research_text: [No peer-reviewed RCT at 30 g/day for SIBO. MSM has some research at 1.5–6 g/day for osteoarthritis and exercise recovery. The case rests on community adherent data + Dr Janel's clinical experience.],
)

#fact-box(
  title: "Quick-look",
  accent: accents.sibo,
  typical_timeline: "3–6 weeks titration + 8 weeks at target dose = ~11–14 weeks total active phase",
  protocols_mentioned: "MSM (methylsulfonylmethane) powder at 30 g/day; molybdenum + selenium co-factors; soft-food diet initially",
  who_this_fits: "Patients with two or more failed antimicrobial rounds; hydrogen-sulfide-dominant breath tests where standard antibiotics underperform; people seeking a non-antibiotic protocol with a substantial adherent community",
  key_risk: "10–30× standard MSM supplement dosing. No safety data at this dose from controlled trials. Significant Herxheimer-style side effects during ramp-up.",
)

This is the most off-label pattern in the atlas. It is here because the adherent community is substantial enough to surface in any honest analysis of what SIBO patients are actually doing — but the peer-reviewed support at this dose is essentially zero. The chapter is written accordingly: this is what the adherents describe, this is what is known about the mechanism, this is what is not known, and here are the conversations to have with a clinician before considering it.

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Step 1 of 3 · Titration",
  name: "Slow MSM ramp-up",
  classification: "Off-label naturopathic protocol",
  dose: "Start ~1.25 g (½ tsp) daily. Increase by ½ tsp every 3–7 days. At 10 g, ramp faster — ½ tsp every 1–2 days — until reaching 30 g.",
  frequency: "Once daily, in juice (water masks the taste poorly)",
  duration: "3–6 weeks to reach target dose",
  form: "MSM powder, dissolved in juice",
  brand_notes: "Dr Janel's published HDS protocol. The slow titration is critical — going to 30 g without ramping causes substantial GI side effects.",
  cost_approx: "$10–$15 for the titration phase, generic MSM",
  source: "Dr Kathleen Janel, ND. gijanel.com HDS protocol. No peer-reviewed source.",
)

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Step 2 of 3 · Target dose",
  name: "30 g MSM daily",
  classification: "Off-label naturopathic protocol",
  dose: "30 g methylsulfonylmethane",
  frequency: "Once daily, OR divided across the day, dissolved in juice; at or between meals",
  duration: "8 weeks at target",
  form: "MSM powder",
  brand_notes: [Branded option: GI Janel One Powder (Dr Janel's own product; pre-blended with co-factors). Generic option: any food-grade MSM powder from a reputable brand (NOW Foods, Bulk Supplements, Pure Encapsulations) plus standalone molybdenum + selenium — full 11–14 week protocol cost ~\$50–\$80 generic. *Commercial disclosure: Dr Janel developed AND sells the branded product; the generic equivalent is the active ingredient at substantially lower cost.*],
  cost_approx: "$30–$60 for generic at target dose; branded GI Janel One varies",
  source: "Dr Janel's clinical experience (~25 years). No RCT at this dose for SIBO.",
)

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Step 3 of 3 · Co-factors + diet",
  name: "Molybdenum + selenium + soft-food diet",
  classification: "Supportive supplements + dietary protocol",
  dose: "Molybdenum 75–150 mcg/day, Selenium 100–200 mcg/day",
  frequency: "Once daily with food, alongside the MSM",
  duration: "Throughout the protocol, often continuing afterwards",
  form: "Capsules (molybdenum, selenium); diet is gradual food reintroduction",
  brand_notes: "Standard cheap supplement brands. Diet starts gentle (soft foods, lower-fibre) during titration and gradually expands to include whole-food sulfur sources (cruciferous vegetables, alliums) once the protocol is established.",
  cost_approx: "$15–$25 for both supplements (3-month supply)",
  source: "Janel HDS protocol (the co-factors are part of the protocol, not optional).",
)

== When the antibiotics keep failing

Jen had been around the breath-test–Rifaximin–relapse loop twice. Hydrogen-sulfide-dominant on her third breath test (which her doctor had to be talked into ordering — H₂S testing was relatively new in her area, and required a different protocol than the standard hydrogen-methane test). She had read enough by then to know that H₂S-dominant SIBO is the one that responds least well to standard antimicrobials. Her gastroenterologist had honestly admitted, at the second-round appointment, that they were running out of mainstream options.

She found GI Janel's blog at two in the morning of a particularly bad Tuesday.

== The two-in-the-morning blog

Dr Kathleen Janel was a naturopath in the United States who had been using a protocol she called High Dose Sulfur — HDS — for over two decades. The premise: sulfur deficiency contributed to H₂S overgrowth (the body compensated by overproducing hydrogen sulfide gas), and supplementing with very-high-dose methylsulfonylmethane addressed the deficiency and quieted the overgrowth. Thirty grams of MSM powder a day, after a slow ramp-up. Eight weeks at the target dose. Two co-factor supplements.

Jen's first reaction was: that is ten to thirty times the dose on every MSM joint-supplement bottle she had ever seen at the pharmacy.

Her second reaction, after reading the protocol carefully, was that it was internally consistent. The mechanism was plausible. The dose was extreme but Dr Janel claimed twenty-five years of clinical use without significant safety signals.

Her third reaction — and this took another week to land — was to notice that Dr Janel sold the branded version of the product on her own site. The protocol and the product had the same author. That did not make the protocol wrong. It did make Jen want to verify it elsewhere.

== Verifying it elsewhere

The verification came from r/SIBO. There was a seminal thread from 2020 by a user who had no connection to Dr Janel. There were three multi-month update series from independent users — one-month, two-month, three-month, four-month, ten-month updates documenting dose, side effects, and progress. The adherent community was real. It was not just Dr Janel's direct customers.

Jen also confirmed that the active ingredient in GI Janel One was MSM, with molybdenum and selenium as co-factors. She bought a 1 kg bag of generic MSM from a reputable supplement brand for under \$30, plus standalone molybdenum and selenium bottles. Total cost: about \$50 for the eleven-week protocol versus what she would have spent on the branded version.

== The titration

The first ½ teaspoon was uneventful. The third week — at about 5 g daily — she had her first day of fatigue and a low-grade headache that Dr Janel's blog had warned about as the "sulfur intolerance" phase. It lasted three days. She held the dose, then resumed the ramp.

At 15 g (week four) she had her first proper Herxheimer day — exhausted, mildly nauseous, a brain-fog so thick she had to cancel work. The blog had predicted this. She held for five days, lowered the dose temporarily, then resumed.

At 30 g (week six) she was tolerating the protocol. The first noticeable improvement was the egg-smelling gas — a hallmark H₂S symptom — fading by mid-week eight. The bloating took longer; it began to recede in week ten and was substantially better by week fourteen.

== One year out

Jen finished the eight weeks at target and tapered off the MSM. She kept the molybdenum and selenium at lower maintenance doses. Her last breath test showed H₂S in normal range. She had not relapsed. She still kept a slightly modified diet (lower in cabbage, raw garlic, and certain stone fruits — her individual triggers) but the broad sulfur-rich food categories that she had cut during the protocol were back in rotation.

She is honest about what she does not know. There is no RCT supporting what she did. She cannot say whether the MSM was the actual mechanism of recovery or whether the eight weeks of attention plus dietary discipline plus co-factor supplementation produced an effect that any number of protocols might also have produced. What she can say is that for her, after two failed antimicrobial rounds, the HDS protocol moved her from cyclical relapse to one year of stable. That is what she has.

== What the corpus tells us about this path

The MSM/HDS cluster in our corpus has three distinct sub-patterns:

- *H₂S-dominant cases* who tried standard antimicrobials without lasting success and found HDS via Reddit or Dr Janel's blog. This is the most-cited use case and the one with the strongest community signal.
- *Methane-dominant cases* who tried HDS as an add-on or alternative to the standard Pattern 2 protocol. Mixed results in our corpus — some report it as the unlock, others describe partial improvement only.
- *General refractory SIBO* — patients on round three or four of mainstream treatment who tried HDS as a last-resort. Mixed.

The most-cited failure mode is *ramping too fast* — patients who started at 5 g or 10 g without titrating from 1.25 g hit Herxheimer-level reactions hard enough to abandon the protocol. The slow titration is not optional.

The most-cited success-conditional mode is *running the full eight weeks at target.* Several stories describe attempting to taper off MSM at week four or five because they were feeling better, then experiencing return of symptoms within weeks. The eight weeks at target is the dose-response range Dr Janel describes; shorter courses are inconsistent.

#research-box(accent: accents.sibo)[
  *MSM at standard supplement doses* (1.5–6 g/day) has peer-reviewed support for osteoarthritis (Brien et al. 2008 meta-analysis), exercise-induced muscle damage, and a small number of anti-inflammatory indications. Safety profile at standard doses is benign.

  *MSM at 30 g/day for SIBO* has no peer-reviewed RCT support. The dose is 5–20× the standard supplement label range. The published case for the protocol rests entirely on Dr Janel's clinical experience and the patient testimonials at gijanel.com and on r/SIBO.

  *The proposed mechanism* — that sulfur deficiency contributes to H₂S overgrowth and that supplementation restores normal sulfur metabolism — has theoretical plausibility (sulfur is a real micronutrient with multiple roles in gut wall integrity and detoxification) but has not been validated in controlled studies at this dose.

  *Where the literature is thin:* essentially the entire HDS protocol. The case for inclusion in this atlas is the *community signal*, not the RCT signal, and the chapter is written to make that distinction visible.
]

#cautions-box[
  30 g daily MSM is 10–30× standard MSM supplement dosing. Safety data at this dose is from Dr Janel's clinical experience only — there is no controlled trial.

  *Acute side effects* during titration: headaches, flushing, nausea, fatigue (transient sulfur intolerance), Herxheimer reaction (worsening before improvement). Slow titration is the only protection.

  *Drug interactions:* potential interactions with anticoagulants (warfarin, DOACs) — sulfur compounds may modestly affect platelet function. Mild blood pressure–lowering effect possible.

  *Contraindications:* pregnancy, breast-feeding, prior bariatric surgery, inflammatory bowel disease, kidney impairment (sulfur clearance considerations). Do not start without clinician oversight.

  *Commercial-disclosure note:* Dr Kathleen Janel developed *and* sells the branded supplement (GI Janel One Powder). The protocol's active ingredient (MSM) is widely available cheaper as a generic; the co-factors (molybdenum, selenium) likewise. Buyers should know that the generic protocol is medically equivalent.
]

#doctor-questions(accent: accents.sibo, (
  "Are you familiar with Dr Janel's High Dose Sulfur protocol, and what is your view on the safety of 30 g/day MSM for an 8-week course in my case?",
  "Should I have baseline labs (CBC, comprehensive metabolic panel, kidney function, liver function) before starting, and how often during the protocol?",
  "Are there interactions with my current medications (especially anticoagulants, antiplatelets, or anything affecting blood pressure)?",
  "If I have a Herxheimer reaction during titration, what is your threshold for pausing or stopping the protocol versus pushing through?",
  "What is your view on the H₂S-dominant breath-test result specifically, and does this protocol fit my presentation better than another antimicrobial round?",
  "Would you be willing to supervise this protocol — meaning agreeing to be the prescriber for any monitoring labs and adjusting plan if side effects warrant?",
  "What is the maintenance plan after the 8 weeks at target — taper, hold at lower dose, or stop entirely?",
))

// ============================================================
// PATTERN 5 — Elemental diet
// ============================================================

= The elemental diet

#composite-label()

#evidence-dossier(
  accent: accents.sibo,
  in_corpus_rating: 3,
  in_corpus_text: [Cited by about 18 of 120 corpus stories — fewer than the antimicrobial patterns but more than the structural/autoimmune patterns. Most adherents tried it as a last-resort after multiple antimicrobial rounds failed.],
  rigour_rating: 4,
  rigour_text: [Stories tend to be detailed about the practical reality (the day-7 wall, the social cost, the electrolyte tracking). Patients who have done elemental tend to write up the experience carefully.],
  research_rating: 4,
  research_text: [Pimentel 2004 study reports ~80% breath-test normalisation. Smaller follow-on studies replicate the effect. Limited data on durable remission at 12 months. The study quality is solid but the populations are small.],
)

#fact-box(
  title: "Quick-look",
  accent: accents.sibo,
  typical_timeline: "14–21 days sole nutrition + 4–6 weeks careful refeeding",
  protocols_mentioned: "Vivonex Plus, Physician's Elemental Diet, or homemade equivalent. Electrolyte monitoring. Structured refeeding.",
  who_this_fits: "Refractory SIBO after two or more antimicrobial rounds; patients seeking a non-antibiotic approach; patients with clinician supervision available.",
  key_risk: "Refeeding syndrome, electrolyte derangement, palatability-driven dropout, social/psychological cost of liquid-only nutrition.",
)

This is the closest the SIBO toolkit has to a "reset button." It is also the hardest pattern to actually complete. The clinical evidence is strong, the protocol is short, the formula does not require a prescription — and yet the dropout rate in real-world use is meaningful, mostly because eating nothing solid for two-to-three weeks is genuinely difficult.

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Step 1 of 2 · Elemental phase",
  name: "Elemental formula as sole nutrition",
  classification: "Medical-grade liquid nutrition (medically supervised)",
  dose: [Caloric target tailored to patient (typically 1,800–2,500 kcal/day), split into ~5–6 servings],
  frequency: "Every 2–3 hours during waking hours; nothing else by mouth except water, salt, and approved electrolyte support",
  duration: "14 days minimum, 21 days for refractory cases",
  form: "Powdered formula mixed with water; sometimes flavoured with permitted additions",
  brand_notes: [Vivonex Plus (Nestlé) is the most-cited prescription formula but tastes universally described as terrible. Physician's Elemental Diet by Integrative Therapeutics is the most-cited practitioner-channel option — better taste, slightly higher cost. *Homemade* recipes (Siebecker, Allison Smith) exist using free amino acids + glucose + electrolytes; cheaper but require careful preparation. Do not improvise without a published recipe.],
  cost_approx: "$500–$1,500 USD for the 14-day course (Vivonex insurance-coverage variable; Physician's Elemental Diet cash-only ~$60/day)",
  source: "Pimentel et al. 2004 (PubMed 14991366). Breath-test normalisation at ~80% in the original study population.",
)

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Step 2 of 2 · Refeeding",
  name: "Structured food reintroduction",
  classification: "Dietary protocol",
  dose: "Begin with bone broth and easily-digested proteins, expand over 4–6 weeks",
  frequency: "Small frequent meals initially, returning to normal meal pattern by week 4",
  duration: "4–6 weeks of structured reintroduction",
  form: "Dietary protocol; no supplement",
  brand_notes: "The refeeding phase is the most-skipped part of the protocol. Going straight from elemental to normal eating frequently re-triggers symptoms. The Siebecker SIBO Bi-Phasic Diet refeeding chart is the most-cited practical reference.",
  cost_approx: "Standard food costs; possibly slightly higher during the careful-reintroduction phase",
  source: "Siebecker practitioner materials at siboinfo.com; broad clinician consensus.",
)

== Three rounds of nothing

David was forty-three when he made the decision. He had been around the standard treatment loop three full times — Rifaximin alone, Rifaximin + Neomycin combination, herbal antimicrobial. Each round produced a brief window of relief that closed within months. By the third relapse he was tired in a way that was not just physical. He had a wedding to attend in six months and he wanted to be able to eat at it.

His gastroenterologist brought up the elemental diet at the appointment after the third failed round. She presented it the way clinicians present last-resort options — not as a magic bullet but as the next category of intervention. Strong evidence base from the published trials. Clinical experience supporting it. Real cost in money, time, and quality of life over the two-to-three weeks of liquid nutrition. The decision was David's.

== The math

The cost was real. Vivonex Plus, with his insurance, came to about \$300 for the fourteen-day course. Without insurance, the same course would have been close to \$1,400. He chose Vivonex over the practitioner-channel alternatives because his insurance covered it; the taste was, by every published account, brutal.

The social cost was harder to budget. He told his manager he was on a medically-supervised diet and would not be eating at work events for two weeks. He told his family he could not be at his mother-in-law's seventieth birthday lunch. He told his friends he would be present at the Saturday dinner but would be drinking what looked like a beige milkshake.

== The first week

Days one to three were easier than expected. He had been dreading the formula taste and braced for the worst; the taste was bad but tolerable mixed with cold water and small permitted flavours. The novelty of the protocol carried him through the first three days. His symptoms began to recede by day four.

By day six he had hit what the recovery forums called the wall. The taste was no longer tolerable. He could not face another scoop. He missed chewing. He missed coffee. He missed the social dimension of meals — eating together, the texture of warm food in a bowl, the act of choosing what to eat. He had not appreciated how much of his daily experience was structured around food until he stopped having it.

He spoke to his gastroenterologist's nurse on day seven. She walked him through what nearly every elemental-diet patient goes through. Hold steady. Try a small permitted modification (he was allowed unflavoured grass-fed gelatin, which he had been skipping). Lean on the protocol's structure — the schedule of every-three-hours servings — as a discipline, not a punishment. Day seven was the wall for most patients. Day nine was generally easier than day seven.

== Days eight through fourteen

She was right. Day eight was the hardest. Days nine through twelve were a flat, gentle adaptation. By day fourteen he was on autopilot.

His doctor checked electrolytes at days seven and fourteen. The first reading was unremarkable. The second was slightly low in potassium — easily corrected with a permitted supplement. No emergency. No early termination. He completed the fourteen days as planned.

== The refeeding

The refeeding phase was the part David later said he had under-prepared for. The temptation, after fourteen days of beige formula, was to celebrate with a full meal. His doctor and the SIBO-focused dietitian he had been routed to were unanimous: that would re-trigger the overgrowth almost immediately. The refeeding plan called for clear bone broth on days one and two of refeeding, soft-cooked proteins (eggs, white fish) and easy-digest carbohydrates (white rice, potato) on days three through seven, gradual reintroduction of vegetables in week two, fibre and FODMAP-containing foods slowly across weeks three through six.

He held the line. By week six of refeeding he was eating an almost-normal diet. The wedding was at the end of week eight. He ate at it without incident.

== One year out

David's last breath test was at six months — clean. He had not had a symptomatic flare. He maintained the slightly modified diet (lower-FODMAP-leaning for the first six months, normal by month nine) and a prokinetic for maintenance (Pattern 1's prucalopride layer, prescribed off-label).

What David took away was not that the elemental diet was easy. It was that it worked, that the eighty-percent normalisation rate from the Pimentel trials translated into his own experience, and that the cost-in-money-and-quality-of-life turned out to be worth it for him because the prior three rounds of antimicrobials had cost him more in time across a longer arc.

He also said, more than once, that he could not have done it without his doctor's nurse on call. The day-seven phone call was the difference between completing the protocol and abandoning it.

== What the corpus tells us about this path

Of the elemental-diet stories in our corpus, the cleanest pattern is *do the full course or do not start.* The dropout rate at days six through eight is significant. Patients who complete fourteen days at full caloric replacement have substantially better outcomes than patients who tap out at day eight with sub-target nutrition. Half-doing it is worse than not doing it.

The second pattern: *medical supervision is not optional.* Refeeding syndrome is real (though rare at the SIBO patient population profile — refeeding syndrome is most dangerous in malnourished or post-bariatric patients; standard SIBO patients are less likely to encounter it, but the risk is non-zero). Electrolyte monitoring at days seven and fourteen catches the small fraction of patients whose chemistry drifts.

The third pattern: *the refeeding phase is where stories quietly fail.* Patients who completed the elemental phase and then tried to return immediately to normal eating reported re-emergence of symptoms within weeks. The structured refeeding is part of the protocol, not optional.

#research-box(accent: accents.sibo)[
  *Pimentel et al. 2004* (PubMed 14991366) reported breath-test normalisation in 80% of SIBO patients on a 15-day elemental diet course. The patient population was small (n=93) but the effect size was large. This is the cleanest single-study evidence in any of the SIBO antimicrobial-alternative literatures.

  *Subsequent observational studies* have replicated the breath-test effect at lower percentages (50–70% normalisation in real-world clinic populations, presumably reflecting the dropout effect and looser protocol adherence). The treatment effect is real; the magnitude varies by adherence.

  *Long-term durability data* are thin. The follow-up windows in published studies are typically 6 months or less. Real-world recovery stories include a meaningful fraction of patients who relapse within 12 months without maintenance — consistent with the broader SIBO recovery pattern where the kill phase works and the maintenance layer is what determines durability.

  *Where the literature is thin:* there is no large RCT of *Vivonex Plus vs Physician's Elemental Diet vs homemade* head-to-head. Practitioner choice is driven by cost, palatability, and insurance — not by published differential efficacy.
]

#cautions-box[
  *Refeeding syndrome* — sudden severe drop in phosphorus, magnesium, and potassium when normal feeding resumes after prolonged caloric restriction — is the headline risk. Most SIBO patients are not at the typical refeeding-syndrome demographic (malnourished, post-bariatric, anorexia recovery) but the risk is non-zero. Electrolyte checks at days 7 and 14 of elemental, and at days 1, 3, and 7 of refeeding, are the standard safeguard.

  *Palatability-driven dropout* is the most common failure mode. Patients who hit the day-7 wall and abandon the protocol often re-emerge with the same symptoms plus disappointment. Better to do a shorter course (10 days) with full caloric replacement than to do 14 days under-eating.

  *Vivonex Plus contains corn syrup solids and is not appropriate for patients with corn sensitivity.* Physician's Elemental Diet is dextrose-based and more tolerated.

  *Do not improvise.* Homemade elemental diet recipes work only if precisely followed — the amino acid balance and electrolyte additions matter for safety. Use a published recipe (Siebecker, Allison Smith) or a commercial formula.

  *Contraindications:* pregnancy, severe kidney impairment, history of refeeding syndrome, eating disorder history, type 1 diabetes without endocrinology supervision, current chemotherapy.

  *Plan the refeeding before you start the elemental phase.* Many failure stories in our corpus describe completing the elemental phase well, then improvising refeeding, then relapsing within weeks.
]

#doctor-questions(accent: accents.sibo, (
  "Given my treatment history, is the elemental diet a reasonable next step, or do you see me as a better candidate for a different pattern?",
  "If yes — Vivonex Plus, Physician's Elemental Diet, or a homemade approach? What does my insurance cover?",
  "What is your protocol for electrolyte monitoring during the elemental phase and during refeeding?",
  "If I hit the day-7 wall, what is the threshold for continuing versus terminating early?",
  "Who can I call (you, your nurse, on-call line) when I am in the middle of the protocol and need a phone-call check-in?",
  "What is the structured refeeding plan you would have me follow after the elemental phase ends?",
  "What is the maintenance plan after refeeding — prokinetic, low-FODMAP modification, or something else?",
))

// ============================================================
// PATTERN 6 — The relapse-survivor path
// ============================================================

= The relapse-survivor path

#composite-label()

#evidence-dossier(
  accent: accents.sibo,
  in_corpus_rating: 4,
  in_corpus_text: [Cited by ~22 of 120 corpus stories. The pattern shows up most often as a *retrospective realisation* — patients describing what they wish they had done between round one and round two.],
  rigour_rating: 3,
  rigour_text: [Stories vary: some are detailed about the motility workup, others gesture at "I figured out what was driving it" without specifics. Phase 3 may tighten this.],
  research_rating: 3,
  research_text: [Pimentel and others on motility-as-driver; the underlying-driver framework is consensus among SIBO-focused clinicians. Less RCT data than for the antimicrobial protocols.],
)

#fact-box(
  title: "Quick-look",
  accent: accents.sibo,
  typical_timeline: "1–2 months of root-cause workup between rounds; then a targeted second-round protocol with maintenance from day one",
  protocols_mentioned: "Motility studies, ileocecal valve imaging, vagal-tone assessment; alternated antimicrobial class; prokinetic from day one",
  who_this_fits: "Patients who completed a first-round protocol, relapsed, and are considering a second round — the gap between rounds is the high-leverage window",
  key_risk: "Skipping the workup and repeating the same protocol that failed the first time. Most relapses are the same shape as the first treatment because nothing changed between rounds.",
)

This pattern is about the *space between rounds.* The kill-phase protocol that failed the first time is unlikely to succeed the second time unless something has changed about the underlying conditions. The chapter is built around the workup that goes in the gap, not around a new kill protocol.

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Step 1 of 2 · Pre-second-round workup",
  name: "Underlying-driver investigation",
  classification: "Diagnostic workup (multiple tests)",
  dose: "Gastric emptying scintigraphy OR SmartPill (motility); abdominal imaging if structural cause suspected; vagal tone assessment via HRV or clinical assessment; food-log review",
  frequency: "Investigations run in sequence over 4–8 weeks based on which hypothesis is strongest",
  duration: "1–2 months from first appointment to having results integrated",
  form: "Imaging studies, lab tests, structured clinical assessment",
  brand_notes: "The workup is hypothesis-driven, not shotgun. Pick the test that fits the symptom cluster. Slow transit + bloating → gastric emptying. Right-sided fullness + intermittent severe pain → ileocecal valve imaging. Anxiety/stress correlation → vagal tone assessment.",
  cost_approx: "$200–$2,000 USD depending on which tests are pursued (motility imaging is the expensive one)",
  source: "Pimentel et al. on motility; Siebecker SIBO 'Get out of jail card' framework. Consensus among SIBO-focused clinicians.",
)

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Step 2 of 2 · Targeted second round",
  name: "Antimicrobial + prokinetic + cause-targeted intervention",
  classification: "Combined treatment plan, hypothesis-driven",
  dose: "Antimicrobial chosen based on first-round response (typically alternate class — herbal if Rifaximin failed, vice versa); prokinetic from day 1; cause-specific intervention added",
  frequency: "Antimicrobial per its standard schedule (TID etc.); prokinetic once nightly; cause-targeted varies",
  duration: "Active phase 2–8 weeks; maintenance ongoing",
  form: "Mixed (prescription + supplement + dietary)",
  brand_notes: "The Pattern 6 second-round is rarely the same as the first-round protocol. The whole point is that the first protocol left a gap; the second protocol fills the gap.",
  cost_approx: "Variable: antimicrobial costs as in Pattern 1; prokinetic ~$10–$50/month; cause-specific cost varies wildly",
  source: "Clinician consensus + observational follow-on from the Pattern 1 + Pattern 2 protocols.",
)

== Two rounds, both worked

Priya had been around the antimicrobial loop twice before she stopped to ask why.

Her first round was Rifaximin, fourteen days. Worked beautifully. She was symptom-free at week six, sleeping through the night by week eight, back to a normal diet by week twelve. By month six the bloating was creeping back, gently enough that she rationalised it as stress. By month nine she was back to where she had started.

Second round, same Rifaximin protocol. Same fourteen days. The first round had worked, so she expected the same. It did work — symptoms cleared by week five — and it relapsed faster. By month four the bloating was back. The Rifaximin was not lasting.

She made her gastroenterologist's third appointment expecting to ask for a third round. The gastroenterologist's first question was: *"What do you think we should change this time?"*

== The right question, asked early enough

Priya did not have an answer. The standard SIBO protocol was Rifaximin. She had done Rifaximin. It had worked twice and failed twice. She was thirty-two, a chronic-cycle pattern was forming, and she did not want to be at this same conversation at thirty-five.

The gastroenterologist's framing was different from the previous two appointments. She said, more or less: *"Repeating the protocol that did not last is unlikely to give a different answer. We have time before any decision. Let us spend two months working out why your gut is letting the overgrowth come back, and then decide what to do."*

== The workup

The workup was three things, sequentially. The first was a gastric emptying scintigraphy — a four-hour nuclear medicine study where Priya ate a standard meal (eggs and toast) labelled with a radioactive tracer and an imaging camera tracked how fast her stomach emptied. The standard half-life is around 90 minutes; Priya's was 145 minutes. She had mild gastroparesis — slow stomach emptying — which had been quietly present long enough that she had stopped noticing it.

The second was an evaluation of her ileocecal valve via abdominal ultrasound, which was unremarkable.

The third was a vagal-tone assessment, done as a structured clinical evaluation. Priya's vagal tone was, in her gastroenterologist's words, *"unenthusiastic."* Her resting heart rate was high. She had limited heart rate variability. She had been a person under significant work and family stress for the better part of a decade.

== What was actually happening

The mild gastroparesis was the leading cause. Food was sitting in Priya's stomach for almost twice as long as it should have, which gave bacteria time to colonise the upper small intestine. The compromised vagal tone was likely contributing — the migrating motor complex (the gut's housekeeping wave between meals) is partly under vagus nerve control.

The Rifaximin had been clearing the overgrowth without addressing why the overgrowth kept happening. Each round of antibiotics worked. The gut returned to its slow-transit, low-vagal-tone normal. The overgrowth reformed.

== The targeted second-round

The plan was different this time. The antimicrobial was switched to the Pattern 7 herbal protocol (Candibactin AR + BR, eight weeks) rather than another Rifaximin course — partly because she had already responded to and relapsed from Rifaximin twice, partly because the longer herbal course matched the slower-clearance pattern her gastroparesis predicted.

The prokinetic — low-dose erythromycin, 50 mg nightly — was started from day one of the antimicrobial, not added at week six. Prokinetic support during the kill phase was, in retrospect, a thing the first two rounds had skipped.

The vagal tone intervention was lifestyle-side: structured breathwork three times daily, an hour of cold-water-immersion-adjacent exposure (cold shower at the end of normal showers, four minutes), and a stress-reduction protocol that Priya half-rolled-her-eyes at but did anyway. Meal spacing went from grazing-throughout-the-day to three structured meals with no snacks.

== One year out

Priya's last breath test was at month nine — clean. She had not had a symptomatic flare in eight months. She kept the low-dose erythromycin (her gastroenterologist had agreed to continue it indefinitely as long as no cardiac signal emerged). She kept the meal spacing and the breathwork. The cold water she relaxed on; she had concluded that the discipline was the active ingredient there and any consistent practice would do.

What Priya took from the arc was that the SIBO had never been the actual problem. The actual problem was the slow gastric emptying and the under-engaged vagal nerve, both of which had been present long enough that they felt like personality. The SIBO was the alarm. The first two rounds had silenced the alarm without addressing the wiring.

== What the corpus tells us about this path

The Pattern 6 cluster in our corpus has a consistent shape:

- First-round protocol works. Patient feels grateful, returns to normal life.
- Relapse at 3–9 months. Patient does second round of the same protocol.
- Second round works briefly, relapses faster.
- *Then* one of two paths: keep doing rounds (and graduate to Patterns 4, 5, or 10), or stop and investigate.

The patients who break the cycle are the ones who used the gap between rounds for the workup. The most-cited findings on the workup side were:

- Mild gastroparesis (slow gastric emptying) — Priya's case. Often unnoticed because the patient adapted to it gradually.
- Ileocecal valve dysfunction. Less common.
- Vagal-tone / stress-axis contribution. Almost always present alongside one of the structural findings.
- Underlying-condition discovery (Chapter 3 territory). Sometimes the workup that started as motility surfaces a thyroid or autoimmune driver instead.

#research-box(accent: accents.sibo)[
  *Pimentel et al. on motility maintenance* (2016 and follow-on) established the case for prokinetic support as a maintenance layer after the kill phase. The mechanism: the migrating motor complex's housekeeping wave requires intact motility; prokinetics support it; SIBO patients with poor motility relapse without it.

  *Gastroparesis as a SIBO driver* is documented in the gastroparesis literature, where the SIBO comorbidity rate is significant. Treatment of the gastroparesis (dietary, prokinetic, sometimes electrical stimulation) often improves SIBO outcomes downstream.

  *Vagal tone and the migrating motor complex* — the MMC is partly under vagal control. Vagal nerve stimulation studies in animal models show enhanced MMC frequency; HRV training and stress-axis interventions in humans show consistent motility-supportive effects. Direct RCT evidence in SIBO populations is thin.

  *Where the literature is thin:* there is no large RCT of *"investigate before the second round"* vs *"repeat the protocol."* The framework is consensus among SIBO-focused clinicians (Siebecker, Jacobi, Pimentel). The observational case is strong; the prospective trial does not exist yet.
]

#cautions-box[
  *The biggest risk in this pattern is not running the workup* — repeating the same protocol that did not last the first time, expecting it to last the second time. The cost of repeating is months of life and money; the cost of investigating is the same months and slightly more money, but with directional information about what to change.

  *Low-dose erythromycin* (the prokinetic in Priya's case) is a macrolide antibiotic. Long-term use raises modest concerns about QT prolongation in patients with pre-existing cardiac issues, and about antibiotic-resistance selection at the population level. Cardiac screening before long-term low-dose erythromycin is reasonable; alternatives include prucalopride and low-dose naltrexone.

  *Hypothesis-driven workup, not shotgun.* The temptation in this pattern is to order every available functional-medicine panel. Pick the test that fits the symptom cluster — slow transit suggests motility studies; right-sided fullness suggests ICV imaging; non-GI symptoms suggest Pattern 3's parent-condition workup.

  *Vagal tone intervention is real but slow.* Breathwork, cold exposure, structured stress reduction, sleep prioritisation — all have evidence. None work in two weeks. Pattern 6 patients who add the lifestyle layer and expect rapid results often abandon it. The lifestyle layer is months-to-years scale.

  *Anyone with inflammatory bowel disease, prior bariatric surgery, or known structural causes should follow Pattern 8 rather than Pattern 6.*
]

#doctor-questions(accent: accents.sibo, (
  "I have relapsed after Pattern 1's protocol — do we have time to investigate what is driving the relapse before doing a third round of antimicrobials?",
  "Would a gastric emptying scintigraphy or SmartPill motility study be reasonable for me, given my symptom pattern?",
  "Should we evaluate ileocecal valve function via imaging or manual palpation, given the right-sided abdominal symptoms?",
  "What is your view on vagal tone as a contributor to SIBO relapse — do you assess it formally, and is it worth pursuing in my case?",
  "If we identify mild gastroparesis, what is the layered treatment plan — diet modification, prokinetic, cause-specific intervention?",
  "Should the next antimicrobial round alternate class (Rifaximin → herbal, or vice versa) given the prior protocol did not last?",
  "What is your view on continuing a low-dose prokinetic indefinitely, and what is the monitoring plan if so?",
))

// ============================================================
// PATTERN 7 — Herbal, biphasic
// ============================================================

= Herbal, biphasic

#composite-label()

#evidence-dossier(
  accent: accents.sibo,
  in_corpus_rating: 4,
  in_corpus_text: [~28 of 120 corpus stories cite a herbal-biphasic approach as the primary protocol. Strong adherent base, often patients who chose herbal over antibiotic for principled or experiential reasons.],
  rigour_rating: 3,
  rigour_text: [Stories range from detailed (specific products + dose + timelines) to sparse. Average rigour is adequate but below Pattern 1's level.],
  research_rating: 3,
  research_text: [Chedid 2014 head-to-head with Rifaximin showed comparable normalisation; smaller follow-on studies replicate. Less RCT depth than the antibiotic patterns.],
)

#fact-box(
  title: "Quick-look",
  accent: accents.sibo,
  typical_timeline: "4–8 weeks kill phase + 4–8 weeks reinoculation = roughly 8–16 weeks total",
  protocols_mentioned: "Candibactin AR + Candibactin BR (Metagenics) OR Dysbiocide + FC-Cidal (Biotics); reinoculation with low-FODMAP-tolerant probiotics + structured diet",
  who_this_fits: "Patients who can't or won't use antibiotics (prior bad reactions, principled preference, post-antibiotic-relapse looking for an alternative class)",
  key_risk: "Several herbs interact with common medications. Practitioner-channel supplements have commercial-relationship dynamics. Slower clearance than antibiotics.",
)

The biphasic herbal protocol is the most-cited antibiotic alternative in the SIBO literature. Two reasons it gets chosen: prior bad experience with antibiotics (especially Clostridium difficile infection after a course of broad-spectrum), or principled preference for non-antibiotic interventions where the evidence supports it. The Chedid 2014 head-to-head trial is the strongest single piece of evidence; the practitioner-supplement-channel involvement is a real commercial-relationship that the chapter is honest about.

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Option A · Kill phase",
  name: "Candibactin AR + Candibactin BR",
  classification: "Practitioner-channel herbal antimicrobial pair",
  dose: "2 caps Candibactin AR + 2 caps Candibactin BR",
  frequency: "Twice daily, with meals",
  duration: "4–8 weeks",
  form: "Capsules",
  brand_notes: [Metagenics brand. Available through practitioner channels (Fullscript, Wellevate) or via Amazon at slightly higher cost. *Commercial-disclosure note:* Metagenics supplements are sold via clinician referral with revenue share to the prescribing practitioner; this is a structural commercial relationship to be aware of.],
  cost_approx: "$120–$160 USD/month combined for the pair",
  source: "Chedid et al. 2014 — head-to-head with Rifaximin, comparable breath-test normalisation at 4 weeks.",
)

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Option B · Kill phase",
  name: "Dysbiocide + FC-Cidal",
  classification: "Practitioner-channel herbal antimicrobial pair",
  dose: "5 caps Dysbiocide + 5 caps FC-Cidal",
  frequency: "Twice daily, with meals",
  duration: "4–8 weeks",
  form: "Capsules",
  brand_notes: "Biotics Research brand. Similar practitioner-channel structure to Candibactin. Equivalent efficacy in the Chedid 2014 trial. Choice between Option A and Option B is usually driven by which one the practitioner stocks and which insurance / FSA-eligibility setup the patient has.",
  cost_approx: "$130–$170 USD/month combined for the pair",
  source: "Chedid et al. 2014 — included in the head-to-head trial alongside the Metagenics pair.",
)

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Phase 2 · Reinoculation",
  name: "Low-FODMAP-tolerant probiotics + structured diet expansion",
  classification: "Microbiome restoration phase",
  dose: "Probiotics: typical regimen is Saccharomyces boulardii 5 billion CFU + spore-based probiotics (Bacillus species). Dietary: low-FODMAP-modified with weekly food category reintroduction.",
  frequency: "Probiotics once daily; diet across all meals",
  duration: "4–8 weeks",
  form: "Probiotic capsules + dietary protocol",
  brand_notes: [The Siebecker SIBO Bi-Phasic Diet protocol is the most-cited reference for this phase. *Commercial-disclosure note:* Dr Siebecker's materials and recommended supplements are sold through her own channels; the protocol itself is published openly but specific product recommendations carry her commercial relationship.],
  cost_approx: "$40–$80/month for the probiotic stack",
  source: "Siebecker biphasic diet framework + general microbiome-restoration literature.",
)

== The C-diff that changed everything

Hannah had taken Clostridium difficile twelve years before her SIBO diagnosis. A routine course of clindamycin for a dental infection had wiped enough of her gut flora that C-diff colonised. Three months of vancomycin, two relapses, eventually a fecal microbiota transplant in a research setting. She had been antibiotic-cautious ever since — not anti-antibiotic, but unwilling to take broad-spectrum agents unless absolutely needed.

When the SIBO breath test came back positive at thirty-four, her gastroenterologist's first suggestion was Rifaximin. Hannah's first question was whether Rifaximin counted as a broad-spectrum gut-disrupting antibiotic. The honest answer was that Rifaximin is mostly non-absorbed (it acts locally in the gut) and carries a much lower C-diff risk than systemic antibiotics like clindamycin. But Hannah's threshold for *another* antibiotic course was high, and she asked about alternatives.

== The herbal route

The gastroenterologist was open to it. Chedid 2014 had shown comparable breath-test normalisation between the Metagenics Candibactin AR+BR pair and Rifaximin. The cost was similar. The timeline was longer (eight weeks rather than two), but eight weeks of capsules was less psychologically expensive for Hannah than another antibiotic course.

The gastroenterologist did note the commercial dynamic. The herbal protocol was associated with practitioner-channel supplement sales — the supplements were sold through Fullscript and Wellevate with revenue share to the prescribing clinician. The gastroenterologist herself did not have a Fullscript account but Hannah could buy through Amazon at slightly higher cost. Hannah appreciated the disclosure and bought the supplements herself.

== The kill phase

Eight weeks of two capsules each (AR + BR) twice daily, with meals. The protocol does not have the dramatic week-one improvement that Pattern 1's Rifaximin produces. The herbal action is slower and more diffuse. Hannah's first noticeable shift was around week three — a slow easing of the post-meal bloating that had defined the previous year. By week six, her energy was steadier. By week eight, the breath test was clean.

She had two Herxheimer-style days during weeks two and three — fatigue, mildly nauseous afternoons, the kind of sub-flu malaise the literature describes during antimicrobial die-off. They passed.

== The reinoculation phase

This was the part Hannah had under-estimated. The kill phase had cleared the overgrowth; the reinoculation phase was about rebuilding the microbial environment so the overgrowth did not immediately reform. Saccharomyces boulardii at five billion CFU daily, a spore-based Bacillus probiotic, and the Siebecker biphasic diet's slow reintroduction of fibres and fermentable foods.

The reintroduction was the part where she could have stumbled. The temptation, at week one of reinoculation, was to celebrate with the foods she had been avoiding. The protocol called for *slow* reintroduction — one new food category per week, monitor for symptoms, only expand if clear. She held the line. By week eight of phase two she was eating a substantially normal diet.

== One year out

Hannah's last breath test was at month nine — clean. She continued the probiotic stack at a lower maintenance dose. She added a low-dose prokinetic (low-dose naltrexone, 4.5 mg nightly) at the recommendation of her gastroenterologist, who had read the post-Pattern-1 motility literature.

She is honest about whether the herbal protocol was the right choice in retrospect. Her recovery was slower than the average Rifaximin recovery in the Pimentel trial population, but it suited her. She did not have to weigh another C-diff risk against another two weeks of antibiotic. The cost-in-money was similar to Pattern 1. The cost-in-time was higher. The cost-in-anxiety was lower.

== What the corpus tells us about this path

The herbal-biphasic cluster in our corpus has three distinct sub-patterns:

- *Antibiotic-averse patients* — prior C-diff, prior bad antibiotic reaction, or principled preference. Hannah's profile.
- *Post-antibiotic-relapse patients* — completed Pattern 1 once or twice, relapsed, switched to herbal class for the third round.
- *Practitioner-routed patients* — saw a functional medicine or naturopathic clinician first, who routed them to the herbal protocol by default rather than the antibiotic one.

The most-cited failure mode is *under-completing the kill phase.* Patients who took the herbals for three or four weeks (expecting Pattern 1's two-week timeline) and stopped early did not normalise. The eight-week duration is the protocol's empirical floor — Chedid 2014's trial population took four weeks for the breath test, but real-world clinic data favours the longer course for durability.

The second-most-cited failure mode is *skipping the reinoculation phase.* The biphasic approach is *both* halves; doing only the kill phase produces a clean breath test that relapses within months.

#research-box(accent: accents.sibo)[
  *Chedid et al. 2014* (Global Advances in Health and Medicine) is the foundational head-to-head trial. The Metagenics Candibactin AR+BR pair and the Biotics Dysbiocide+FC-Cidal pair both produced comparable breath-test normalisation to Rifaximin at 4 weeks. Patient population was small (n=104) but the effect was clean.

  *The active compounds* in the herbal preparations include berberine (Candibactin BR), thyme and oregano essential oil derivatives (Candibactin AR), and a similar essential-oil-and-berberine pairing in the Biotics products. The mechanism is broadly antimicrobial via membrane disruption and biofilm-relevant action.

  *Reinoculation literature* — the case for adding probiotics during the post-antimicrobial phase is observational, not RCT-supported for the SIBO-specific indication. Saccharomyces boulardii has the strongest general gut-restoration evidence. Spore-based probiotics are a newer area with growing support.

  *Where the literature is thin:* the herbal protocols are mostly studied in single-RCT or observational contexts. No multi-arm large RCT has been run on AR+BR vs Dysbiocide+FC-Cidal vs Rifaximin vs combined approaches. Practitioner choice is empirical and driven by familiarity, supply chain, and patient preference.
]

#cautions-box[
  *Herbal interactions are real.* Berberine (Candibactin BR) lowers blood sugar — caution with diabetic medications, can cause hypoglycaemia. Oregano oil and thyme (Candibactin AR) interact with anticoagulants (warfarin, DOACs) and may modestly lower blood pressure. Patients on any of these medications need a clinician-supervised approach.

  *Pregnancy contraindication.* Candibactin AR contains substantial thyme and oregano content that is contraindicated in pregnancy.

  *Practitioner-channel commercial dynamics.* Both the Metagenics and the Biotics Research supplement lines are sold through clinician-referral platforms (Fullscript, Wellevate) with revenue share to the prescribing practitioner. This is structural — not unethical, but real. Patients should know about it, and can usually buy the same products through Amazon or other retail channels at slightly higher cost without the practitioner revenue share.

  *Siebecker biphasic diet materials* — Dr Siebecker (Allison) has been the most-cited educator in the SIBO herbal-protocol space for over a decade. Her materials are published openly and her recommended supplements are sold through her own channels with associated revenue dynamics. The information is broadly correct and clinically validated; the commercial relationship is the standard practitioner-channel pattern.

  *Antibiotic-trained microbes.* Patients with multiple prior antibiotic courses sometimes have gut flora that responds poorly to herbal antimicrobials (the surviving bacteria were selected for antibiotic resistance, but herbal-resistance is a different selection pressure). This is not common but is documented.

  *Anyone with active inflammatory bowel disease, prior bariatric surgery, or current pregnancy should follow a different pattern.*
]

#doctor-questions(accent: accents.sibo, (
  "Given my treatment history (or principled preference), is the Chedid 2014 herbal protocol a reasonable first-line for me — and would you support that choice?",
  "Candibactin AR + BR or Dysbiocide + FC-Cidal — do you have a preference, and is it driven by supply chain, evidence, or patient response?",
  "What is your view on the practitioner-channel commercial relationship, and do you have a Fullscript or Wellevate account?",
  "What is the kill-phase duration you would aim for in my case — four weeks or eight weeks?",
  "What is the reinoculation phase plan — which probiotics, what diet, how long?",
  "Are there interactions with any of my current medications (especially diabetic meds, anticoagulants, blood-pressure meds) I should be aware of?",
  "If the herbal protocol does not produce a clean breath test at the end of phase 1, what is the next step?",
))

// ============================================================
// PATTERN 8 — When the structure is the cause
// ============================================================

= When the structure is the cause

#composite-label()

#evidence-dossier(
  accent: accents.sibo,
  in_corpus_rating: 2,
  in_corpus_text: [~12 of 120 corpus stories. Smaller cohort but well-defined — patients whose SIBO is secondary to an identifiable anatomical or motility-structural cause.],
  rigour_rating: 3,
  rigour_text: [Stories include the imaging findings and the surgical or structural intervention details. Adequate rigour, sometimes lighter on long-term follow-up.],
  research_rating: 4,
  research_text: [Post-bariatric SIBO well-documented. Gastroparesis-SIBO overlap well-documented. Adhesions less consolidated but clinical recognition is solid.],
)

#fact-box(
  title: "Quick-look",
  accent: accents.sibo,
  typical_timeline: "1–3 months for imaging and motility workup; treatment varies by finding (sometimes lifelong cycling, sometimes surgical correction)",
  protocols_mentioned: "Abdominal imaging (CT, MRI), motility studies (gastric emptying, SmartPill), antimicrobial cycling, prokinetic maintenance, surgical review where indicated",
  who_this_fits: "Patients with prior abdominal surgery (c-section, appendectomy, hernia repair, bariatric), known motility disorders, IBD with structural complications, severe symptoms that don't fit the typical SIBO profile",
  key_risk: "Treating the SIBO without addressing the structure — recurrence is essentially guaranteed without the structural piece.",
)

The structural-cause cluster is smaller than the protocol patterns but it is genuinely distinct. The treatment plan is shaped by the *finding*, not by the breath test. Patients in this pattern often spend months on imaging and motility studies before the SIBO protocol is even relevant.

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Step 1 of 2 · Structural workup",
  name: "Imaging and motility studies",
  classification: "Diagnostic workup",
  dose: "Abdominal CT or MRI; gastric emptying scintigraphy or SmartPill; small bowel follow-through if indicated; ileocecal valve assessment if right-sided symptoms",
  frequency: "Sequenced based on history (post-surgical → imaging first; long transit times → motility first)",
  duration: "4–8 weeks to complete workup",
  form: "Imaging studies, capsule motility, sometimes endoscopy",
  brand_notes: "Workup is hypothesis-driven. Adhesion suspicion: contrast CT. Gastroparesis suspicion: gastric emptying scan. Blind-loop or post-bariatric anatomy: small bowel follow-through. Some findings are incidental; some change the treatment plan substantially.",
  cost_approx: "$400–$3,000+ USD depending on which studies; usually well-covered by insurance",
  source: "Standard gastroenterology + radiology workup protocols.",
)

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Step 2 of 2 · Finding-specific treatment",
  name: "Treatment plan depends entirely on the finding",
  classification: "Variable",
  dose: "Surgical review (rarely surgical intervention) for adhesions; long-term prokinetic for gastroparesis; cycling antimicrobial with motility support for blind-loop anatomy; collaboration with specialist for IBD-related structural causes",
  frequency: "Per the finding",
  duration: "Often lifelong management",
  form: "Mixed: prescription drugs, dietary modification, sometimes surgical",
  brand_notes: "There is no single protocol for Pattern 8 because the variable is the structural finding. The chapter framework is *do the workup, then collaborate with the right specialist on the finding-specific plan.*",
  cost_approx: "Variable",
  source: "Standard subspecialty care; SIBO-aware GI consultation.",
)

== The history that should have been a clue

Tara was forty-four when she had her third SIBO episode in five years. The history that should have been a clue, in retrospect, was that she had had a c-section at thirty-two and an emergency appendectomy at thirty-six. Two abdominal surgeries before forty. The first two SIBO episodes had been treated with Rifaximin and went away for a while; the third was treated and relapsed within four months.

== The right question, finally asked

Her gastroenterologist on the fourth round was new — a younger doctor who had recently joined the practice and who, on first reading Tara's file, asked: *"Has anyone ever imaged your abdomen specifically for adhesions?"*

No one had. Tara had been treated for SIBO three times without anyone considering that the surgical history might be structural. The CT scan was ordered and the result was clear: moderate adhesions in the lower-right abdomen, almost certainly secondary to the appendectomy. The adhesions were slowing small-bowel transit in that region. The bacteria were accumulating there.

== The decision tree

The next conversation was the substantial one. The options were:

- *Surgical lysis of adhesions* — operating to cut the adhesions free. Effective short-term but adhesions tend to reform after surgery, often worse. Not generally recommended for SIBO-driving adhesions unless symptoms are severe or there is bowel obstruction risk.
- *Long-term motility support* — accept the structural issue, treat the resulting SIBO with cycling antimicrobials, support motility pharmacologically with a long-term prokinetic. Management rather than cure.
- *Hybrid* — physical therapy specialising in visceral adhesion mobilisation (a manual therapy approach with mixed evidence; some patients report benefit, no large RCT). Combined with motility support.

Tara's gastroenterologist was clear that the first option, surgery, was not appropriate for her case. The adhesions were not causing obstruction; surgery would create new adhesions; the symptom severity did not justify the risk. The plan was option two with a small element of option three (Tara's gastroenterologist had a relationship with a physical therapist who did visceral work).

== One year on management

The settled protocol looked like this: cycling antimicrobial (alternating Rifaximin and Candibactin AR/BR roughly every six to nine months, depending on symptom return), continuous low-dose erythromycin as a prokinetic (50 mg nightly), structured low-FODMAP-leaning diet that Tara had calibrated for her own triggers, and a monthly visceral physical therapy session that Tara reported as helpful but could not isolate from the rest of the protocol.

The reframe Tara took was that this was not a failure to cure SIBO — it was the correct treatment plan for SIBO secondary to a structural cause. The structural cause was real, was diagnosable, and was permanently part of her anatomy. The treatment plan was lifelong management. She used the word *stewardship* rather than treatment, and it landed.

== What the corpus tells us about this path

The Pattern 8 cluster in our corpus has five sub-types:

- *Post-surgical adhesions* — Tara's case. Often missed for years because no one orders imaging.
- *Gastroparesis* — diabetic, idiopathic, or post-infectious. Diagnosable via gastric emptying scintigraphy. Treatment is dietary plus prokinetic; sometimes electrical stimulation in severe cases.
- *Post-bariatric anatomy* — gastric bypass and sleeve patients have substantially higher SIBO prevalence. The anatomy is the cause; treatment is cycling.
- *Ileocecal valve dysfunction* — less common, sometimes manageable with manual therapy and dietary modification.
- *IBD-related strictures* — Crohn's patients in particular can have small-bowel strictures that create blind-loop physiology and drive SIBO. Treatment is the IBD team's call.

The common failure mode is *not doing the workup.* Patients with significant surgical history or known motility disorders are often treated for SIBO three or four times before anyone considers the structural piece. The earlier the workup is done, the better.

#research-box(accent: accents.sibo)[
  *Post-bariatric SIBO* has a documented prevalence of 15–60% in gastric bypass populations (depending on the study and the post-operative interval). The anatomical alteration creates blind-loop physiology that favours overgrowth. Standard antimicrobial protocols work; the relapse cycle is the norm.

  *Gastroparesis-SIBO overlap* is well-established. The slowed gastric emptying creates upper-small-bowel conditions favourable to bacterial accumulation. Treating gastroparesis (dietary, prokinetic) improves SIBO outcomes in observational follow-on data.

  *Adhesion-SIBO* is less consolidated in the formal literature but is clinically well-recognised. The CT or MRI imaging finding is documentable; the causal link is mechanistic plus observational rather than RCT-validated.

  *Where the literature is thin:* visceral manual therapy for adhesion-driven SIBO has small-population studies and a substantial practitioner community but no large RCT. The framework for *when to do surgical lysis* in SIBO-driving adhesions is consensus-based and conservative.
]

#cautions-box[
  *Do not pursue surgical lysis lightly.* Adhesion-lysis surgery often produces new adhesions worse than the originals. Surgical intervention should be reserved for symptomatic obstruction risk or severe symptom burden uncontrolled by medical management.

  *Gastroparesis treatment requires endocrinology / GI coordination.* If diabetes is part of the picture, glycaemic control is the upstream variable. If idiopathic, the prokinetic / dietary plan is the lifelong frame.

  *Post-bariatric patients should be co-managed with the bariatric team.* SIBO cycling in this population is the expected pattern; the treatment plan should be coordinated with the surgery's standard post-operative monitoring.

  *Visceral manual therapy* is variable in quality. Practitioners with formal training (Barral Institute, certain physical therapy specialisations) have a better evidence base than generic "abdominal massage." If pursuing, choose a practitioner with documented training.

  *Anyone with active IBD must coordinate Pattern 8 work with their gastroenterology team.* SIBO treatment in active IBD can mask or worsen IBD flares depending on the choice.

  *Long-term prokinetic use* requires the same considerations as Patterns 1 and 2 — cardiac monitoring for low-dose erythromycin, LDN's opioid contraindication, prucalopride's cost.
]

#doctor-questions(accent: accents.sibo, (
  "Given my surgical / anatomical history, would you order imaging (CT or MRI) to look for adhesions or structural causes before the next SIBO treatment round?",
  "Is a gastric emptying scintigraphy or SmartPill motility study appropriate for me?",
  "If imaging shows adhesions, what is your view on surgical lysis versus long-term medical management?",
  "If gastroparesis is confirmed, what is the layered treatment plan — diet, prokinetic, cause-specific intervention?",
  "Would you consider visceral physical therapy as part of the plan, and do you have a practitioner you trust to refer to?",
  "What is the expected cycling rhythm for SIBO management given my underlying cause — every 6 months, 12 months, only when symptomatic?",
  "Should I be co-managed with another specialist (bariatric team, IBD team, endocrinology) given my underlying cause?",
))

// ============================================================
// PATTERN 9 — When autoimmunity is the driver
// ============================================================

= When autoimmunity is the driver

#composite-label()

#evidence-dossier(
  accent: accents.sibo,
  in_corpus_rating: 2,
  in_corpus_text: [~10 of 120 corpus stories. Smaller cohort but well-defined — patients with known autoimmune conditions whose SIBO is secondary to the autoimmunity.],
  rigour_rating: 3,
  rigour_text: [Stories tend to include diagnosis details for both conditions. Documentation quality varies on how the two treatment plans were coordinated.],
  research_rating: 3,
  research_text: [Scleroderma-SIBO, autoimmune gastritis-SIBO, and post-COVID autoimmune motility are documented in their respective subspecialty literatures. LDN evidence is observational.],
)

#fact-box(
  title: "Quick-look",
  accent: accents.sibo,
  typical_timeline: "Coordinated care indefinitely; SIBO improves when underlying autoimmunity is managed",
  protocols_mentioned: "Autoimmunity-specific treatment (DMARDs, thyroid hormone, immunomodulators); LDN as bridge; cycling antimicrobial as needed",
  who_this_fits: "Known autoimmune diagnosis (scleroderma, Hashimoto's, autoimmune gastritis, post-COVID) + recurrent SIBO; non-GI autoimmune symptoms (joint pain, skin, fatigue) alongside SIBO",
  key_risk: "Treating SIBO in isolation when the autoimmunity is the upstream driver — guaranteed relapse without coordinated specialist care.",
)

The Pattern 9 cluster is autoimmunity-driven SIBO. The treatment is shaped by the underlying immune condition, and SIBO becomes a downstream condition to manage alongside it. The crossover that comes up most often in our corpus is LDN — low-dose naltrexone has anti-inflammatory effects useful for the autoimmunity AND prokinetic effects useful for the SIBO maintenance, which makes it the most-cited bridge medication in this pattern.

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Step 1 of 2 · Specialist coordination",
  name: "Co-management with the autoimmunity-specialist team",
  classification: "Multi-specialist clinical coordination",
  dose: "Per autoimmunity treatment plan (DMARDs for scleroderma, thyroid hormone for Hashimoto's, immunomodulators for autoimmune gastritis, etc.)",
  frequency: "Per the autoimmune protocol",
  duration: "Lifelong management",
  form: "Variable",
  brand_notes: "The unlock for Pattern 9 is having both the GI clinician and the autoimmunity specialist (rheumatologist, endocrinologist, immunologist) talking to each other. The treatment of the autoimmunity usually improves the SIBO; treating the SIBO without the upstream picture rarely lasts.",
  cost_approx: "Variable based on the autoimmune diagnosis",
  source: "Subspecialty-specific guidelines for the underlying autoimmune condition.",
)

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Step 2 of 2 · LDN as the bridge",
  name: "Low-dose naltrexone",
  classification: "Prescription, off-label for both SIBO and autoimmunity",
  dose: "1.5 mg → 4.5 mg, titrated up over 2–4 weeks",
  frequency: "Once nightly",
  duration: "Ongoing — typically 6 months to indefinite",
  form: "Compounded oral tablet (standard 50 mg dose is not appropriate at this indication)",
  brand_notes: "LDN's dual mechanism is useful here — anti-inflammatory at low dose plus prokinetic effect plus modulatory effect on the autoimmune profile. Compounding pharmacy required.",
  cost_approx: "$20–$50/month compounded",
  source: "Growing observational evidence in multiple autoimmune indications; established in the SIBO-maintenance literature.",
)

== Hashimoto's and the post-COVID flare

Rachel had had Hashimoto's autoimmune thyroiditis since her early twenties. It had been quietly managed for over a decade on a stable dose of levothyroxine. Then she caught COVID in late 2022 and never quite recovered.

The post-COVID GI symptoms came on slowly — first as occasional bloating that she put down to stress, then as a near-constant low-grade gut malaise, then as a positive SIBO breath test in mid-2023. Hydrogen-dominant. Her gastroenterologist prescribed Rifaximin. Two weeks of relief, relapse at month three. Second round at month five — relief, faster relapse, back at month four. By the end of 2024 she was on her third round and had stopped trusting the cycle.

== The rheumatologist who connected the dots

Rachel's rheumatologist — whom she had been seeing for her Hashimoto's — was the one who, at a routine follow-up, asked about the gut symptoms. Rachel had not thought to mention them, because the rheumatologist was managing thyroid, not gut. The rheumatologist's response was that post-COVID autoimmune flares were increasingly recognised, that the immune system can broaden its targets after a significant viral hit, and that the gut motility dysfunction Rachel was describing fit a post-viral autoimmune-motility pattern.

The rheumatologist proposed adding low-dose naltrexone. LDN's primary use at the rheumatologist's clinic was as an anti-inflammatory bridge for autoimmune conditions — multiple sclerosis, fibromyalgia, Crohn's, increasingly post-COVID. The side benefit, the rheumatologist noted, was a prokinetic effect that often helped patients with co-existing gut motility issues.

== Coordinated care

The plan required both clinicians to be in the loop. Rachel's gastroenterologist was supportive once the rheumatologist's reasoning was explained. They agreed the next SIBO treatment round would be a clean-up of the existing overgrowth (one more course of Rifaximin) while the LDN was being titrated. Maintenance would be LDN ongoing, with the Hashimoto's-management thyroid hormone unchanged.

Rachel's compounded LDN started at 1.5 mg nightly and titrated to 4.5 mg over four weeks. The first three weeks were uncomfortable — vivid dreams (a documented LDN side effect, usually transient) and some daytime fatigue. By week six the side effects had settled. By month three Rachel reported that her overall sense of well-being had improved beyond what she had attributed to the gut alone — joint stiffness she had not realised was bad had eased, her cognitive sharpness had returned closer to pre-COVID baseline.

== One year out

Rachel had not had a SIBO relapse in eleven months. Her thyroid antibodies — which had been creeping up since the COVID episode — had stabilised and were trending down. She kept the LDN. She kept the levothyroxine. The relationship between her gastroenterologist and rheumatologist had become routine; they exchanged notes at least quarterly.

What Rachel took from the arc was that her SIBO was never going to be solved by a gastroenterologist alone. It was an autoimmune-motility downstream condition. Once the autoimmune layer was addressed — via the LDN — the SIBO maintenance largely sorted itself.

== What the corpus tells us about this path

The Pattern 9 cluster in our corpus has four common sub-profiles:

- *Hashimoto's-driven* — the most common autoimmune driver in our corpus. SIBO secondary to thyroid-mediated motility dysfunction.
- *Scleroderma-driven* — smaller but well-documented in the rheumatology literature. Scleroderma is associated with severe GI motility dysfunction and very high SIBO prevalence.
- *Post-COVID autoimmune flare* — Rachel's pattern. Increasingly recognised, especially in patients with pre-existing autoimmunity who took a viral hit.
- *Autoimmune gastritis-driven* — atrophic gastritis with low stomach acid creates conditions favourable to overgrowth.

The common failure mode is *single-specialist treatment.* Gastroenterologists treating the SIBO alone, rheumatologists treating the autoimmunity alone, with neither aware of the other's plan. Patients who get well in this pattern almost always have one specialist who initiated the cross-talk.

#research-box(accent: accents.sibo)[
  *Scleroderma-SIBO* prevalence is among the highest in any patient population — estimates range from 30% to 60% of scleroderma patients have SIBO at any given time. The mechanism is well-understood: scleroderma's connective-tissue effect impairs small-bowel motility.

  *Hashimoto's and SIBO* — the connection is less well-studied in formal RCTs but is consistently described in the thyroid-GI clinical literature. Hypothyroid motility slowing is the mechanism.

  *Post-COVID autoimmune flare* literature is growing rapidly. Post-viral autoimmunity is well-documented; the GI dysmotility subtype is part of the broader long-COVID syndrome and is increasingly recognised as having an autoimmune component.

  *Low-dose naltrexone* has a growing evidence base across multiple autoimmune indications (multiple sclerosis, fibromyalgia, Crohn's, post-COVID). The mechanism is partly anti-inflammatory (TLR-4 modulation, opioid-growth-factor pathway) and partly the prokinetic effect that makes it useful in SIBO maintenance.

  *Where the literature is thin:* there is no large RCT specifically on *"add LDN to standard care for autoimmunity-driven SIBO."* The case is observational + mechanistic + clinical-experience.
]

#cautions-box[
  *LDN is contraindicated in patients on opioid analgesics or with opioid dependence.* The mechanism at low dose is distinct from the addiction-treatment mechanism at 50 mg, but the interaction with opioids is the same.

  *Vivid dreams during LDN titration* are common and usually transient (1–3 weeks). Persistent sleep disturbance is a reason to lower the dose or discontinue.

  *Compounding pharmacy quality varies.* Use one with documented LDN experience.

  *Specialist coordination is not optional.* Pattern 9 done badly is when the gastroenterologist and the rheumatologist (or endocrinologist) are not talking. The unlock is the cross-specialty conversation, not the medication.

  *Active autoimmune flares* require the specialist team's lead, not the GI team's. SIBO treatment during an active rheumatologic flare can interact with immunomodulator timing.

  *Anyone with active IBD should follow Pattern 8 (structural-cause) coordinated with the IBD team rather than Pattern 9.*
]

#doctor-questions(accent: accents.sibo, (
  "Given my autoimmune diagnosis, do you think my SIBO is secondary to the autoimmunity rather than a separate condition?",
  "Are you in contact with my rheumatologist / endocrinologist / immunologist about the SIBO treatment plan?",
  "Is low-dose naltrexone appropriate as a bridge medication for both the autoimmunity and the SIBO maintenance in my case?",
  "If we add LDN, what is the titration schedule and what side effects should I expect?",
  "Should the autoimmunity treatment be intensified or adjusted alongside the SIBO treatment?",
  "What is the SIBO treatment plan during an autoimmune flare versus during remission?",
  "How will we coordinate care between you and the specialist managing the autoimmunity?",
))

// ============================================================
// PATTERN 10 — Managed, not cured
// ============================================================

= Managed, not cured

#composite-label()

#evidence-dossier(
  accent: accents.sibo,
  in_corpus_rating: 3,
  in_corpus_text: [~15 of 120 corpus stories. Less a recovery pattern than a sustained-management one — patients who never reached durable remission but built a system they can live with.],
  rigour_rating: 2,
  rigour_text: [Stories tend to be reflective rather than protocol-detailed. Patients describe what works for them without claiming generalisable protocol.],
  research_rating: 1,
  research_text: [No RCT supports a *managed-not-cured* approach because such an approach is by definition the absence of cure. The honest framing is that the literature is silent on sustained management because the literature studies cure.],
)

#fact-box(
  title: "Quick-look",
  accent: accents.sibo,
  typical_timeline: "Lifelong",
  protocols_mentioned: "Modified low-FODMAP long-term; pulsed antimicrobials 1–2× per year; ongoing prokinetic; lifestyle layer; clinician relationship",
  who_this_fits: "Patients on round four or beyond of antimicrobial protocols without durable remission; patients with structural underlying causes that cannot be corrected; patients who have decided management is preferable to chasing cure.",
  key_risk: "The framing risk is reading this as failure. It is not failure. It is the correct treatment plan for some patients, and pretending everyone in this category should keep chasing cure is unkind.",
)

This chapter exists because the literature on cure is loud and the literature on management is quiet, but some patients live in the management space and they deserve a chapter that takes their reality seriously. The protocol is less a protocol than a *system* — a sustainable rhythm of diet, supplement, occasional pulsed antimicrobial, and clinician relationship that keeps symptoms tolerable without claiming to have eliminated the underlying condition.

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Step 1 of 2 · The sustainable diet",
  name: "Modified low-FODMAP long-term",
  classification: "Long-term dietary protocol",
  dose: "Personalised low-FODMAP with the individual's identified triggers excluded permanently and the tolerated foods included",
  frequency: "All meals",
  duration: "Indefinite",
  form: "Dietary protocol; no supplement",
  brand_notes: "After the structured reintroduction phase has identified personal triggers, the diet stabilises on a personalised low-FODMAP-leaning pattern. Some patients re-test tolerance every 12–18 months because tolerance can shift; some patients lock in the diet permanently. There is no single 'correct' Pattern 10 diet — it is the diet that works for the individual.",
  cost_approx: "Standard food costs; slightly higher than typical due to careful ingredient selection",
  source: "Patient-individualised; based on personal reintroduction findings.",
)

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Step 2 of 2 · Pulsed antimicrobials + ongoing maintenance",
  name: "1–2× annual pulse + continuous prokinetic + lifestyle layer",
  classification: "Periodic + continuous combined",
  dose: "Pulsed antimicrobial: typically herbal (Candibactin AR+BR, 4 weeks at standard dose) or Rifaximin (550 mg TID 14 days) once or twice per year, triggered by symptom return. Continuous: prokinetic at maintenance dose (LDN 4.5 mg nightly common). Lifestyle: meal spacing, vagal practices, stress management.",
  frequency: "Pulse: 1–2× per year. Continuous: nightly.",
  duration: "Indefinite",
  form: "Mixed",
  brand_notes: "The pulsed-antimicrobial frequency is symptom-driven, not scheduled. Some patients pulse once a year, some twice, some only when a clear flare emerges. The continuous prokinetic is the steady backbone.",
  cost_approx: "Variable: pulse costs depend on agent; continuous LDN ~$20–$50/month",
  source: "Clinician consensus + patient-individualised. No RCT on the pulsed-management approach.",
)

== Ten years

James was fifty-three. He had been treating SIBO since he was forty-three. By his own count, ten rounds of antimicrobials of various classes, two elemental diet courses, one biphasic herbal, a long stretch of HDS, two motility workups, a course of LDN that had been the most-helpful single intervention. He had tried every pattern in this atlas — most of them at least once, two of them twice.

He had never reached what the literature calls durable remission. He had reached, sometime around year seven, what he called *good-enough.*

== The reframe

The reframe took years. The early years were spent chasing cure — each new protocol arrived with the implicit promise that *this one* would be the one that solved it. The middle years were spent grieving the absence of cure — the slow recognition that for his particular gut, his particular underlying causes, the durable remission was not coming.

The later years were spent building a system. James had stopped reading new SIBO recovery stories around year six. He had stopped trying new protocols around year seven. He had instead spent the last three years stabilising what he had into something he could live with for the next thirty.

== The settled system

The system, at year ten, looked like this:

A personalised low-FODMAP-leaning diet that excluded raw garlic, dried onion, certain stone fruits, fermented dairy, and most legumes. Included everything else, including foods most SIBO-aware diets would still restrict — he had tested individual tolerance and found that he tolerated more than the standard guidelines assumed.

Continuous LDN at 4.5 mg nightly. He had been on it for five years. His gastroenterologist re-assessed every six months and had found no reason to discontinue.

Pulsed Candibactin AR+BR for four weeks roughly once a year, triggered by a return of bloating and afternoon fatigue that James had learned to recognise as the leading edge of a flare. He no longer waited until the breath test confirmed; he had calibrated his own internal signal.

A lifestyle layer: meal spacing (three meals, no snacks, four-hour gaps), morning breathwork, an evening walk, sleep prioritisation, structured stress management. None of these were magic individually. Cumulatively they were the difference between good-enough and not-good-enough.

A clinician relationship: his gastroenterologist of the last six years knew the entire picture, knew James's preferences, knew when to be assertive (the pulsed herbal needed to be timed correctly to avoid the worst of a flare) and when to step back (James was the expert on his own day-to-day symptoms).

== The honest framing

What James asked, when interviewed for this chapter, was that the chapter not be written as a failure story. It is not. He has not been cured. He has built a sustainable life that includes the SIBO rather than excluding it. Some patients reach durable remission. Some patients reach durable management. Both are real outcomes, and the patients who reach the latter are not lesser than the patients who reach the former.

The framing the brand chose for this chapter is *managed, not cured* — which James preferred over *chronic SIBO* or *refractory SIBO*. The first is a description of his current state. The second is a label that suggests something is wrong with him rather than with his gut. He preferred the description.

== One year of the same

James's last twelve months looked like the eleven before that. He had one flare in March that the Candibactin pulse caught at week three. He had a stretch of unusually steady weeks in August when his stress was low and his sleep was good. He had a difficult September when his elderly mother's health declined and his own symptoms tracked with the stress. He pulsed Candibactin again in October as a precaution.

That is the shape of Pattern 10. Not a story arc. A rhythm.

== What the corpus tells us about this path

The Pattern 10 cluster in our corpus is the quietest. These are not the dramatic recovery stories that drive r/SIBO top-of-all-time threads. They are the long-term update threads from year three, year five, year eight, that describe what daily life looks like when SIBO is the new normal.

The three observations that come up most often:

- *Stewardship, not treatment.* The framing shift from chasing cure to managing the condition is the central psychological move. It is usually grieved before it is accepted.
- *Individualisation matters.* The Pattern 10 system is by definition personal. The diet, the pulsed antimicrobial choice, the lifestyle layer that works — all of these are figured out by trial across years.
- *Long-term clinician relationships matter.* Pattern 10 patients almost always describe one clinician who has been with them for years, knows the picture, and has earned trust. That continuity is irreplaceable.

#research-box(accent: accents.sibo)[
  There is no peer-reviewed literature specifically supporting *managed-not-cured* as a treatment plan, because the literature studies *cure*. The absence is itself informative: the patients who do not reach cure are systematically under-represented in the clinical-trial population because they fall out of the study windows.

  *Pulsed antimicrobials for sustained management* is a clinician-consensus framework with limited RCT depth. The framework is consistent with infectious-disease principles for managing chronic colonisation states in other body systems.

  *LDN long-term* has accumulating safety data at low dose; chronic use over years appears well-tolerated in the patient populations where it is studied (multiple sclerosis, fibromyalgia, Crohn's).

  *Where the literature is thin:* essentially the entire chapter. Pattern 10 is the part of SIBO reality that the published literature is least equipped to address, because the published literature has different endpoints (cure rates, breath-test normalisation) than the lived experience of long-term management (quality of life, sustainable rhythm, identity).
]

#cautions-box[
  *The biggest risk in this pattern is the framing trap.* Patients who arrive at Pattern 10 because they have tried Patterns 1–9 without durable success can read the chapter as a verdict on themselves. It is not. The chapter exists because some patients are here, and pretending they should not be is dishonest.

  *Repeated pulsed antimicrobial use* over years has implications worth tracking — antibiotic resistance selection (for Rifaximin specifically), herbal-supplement long-term safety profiles (less well-characterised than RCT-validated drugs), and the practical cost-over-years adding up. Routine review with the clinician annually is reasonable.

  *Pattern 10 should be a destination, not a default.* If you have not tried the structural workup (Pattern 8), the autoimmunity workup (Pattern 9), or the diagnostic-correction workup (Pattern 3), do those first. Pattern 10 is for patients who have genuinely explored the cure-oriented options and arrived at management as the better answer for them.

  *The lifestyle layer is non-optional in this pattern.* Pulsed antimicrobials without the diet, prokinetic, and lifestyle layer rarely produce stable Pattern 10 management. The system is the whole stack.

  *Anyone considering Pattern 10 framing should review it with their clinician* — not because permission is needed, but because the framing decision benefits from the clinician's perspective on whether further investigation is warranted before settling into management.
]

#doctor-questions(accent: accents.sibo, (
  "Have I genuinely exhausted the cure-oriented options (workups for parent conditions, structural causes, autoimmunity) before considering long-term management?",
  "What is your view on transitioning my care plan from cure-oriented to management-oriented?",
  "If management, what is the sustainable pulsed-antimicrobial rhythm we would aim for — and what is the trigger for a pulse?",
  "Continuous LDN long-term — what is the monitoring plan and the threshold for discontinuation?",
  "How do we calibrate the diet — re-test tolerance periodically or lock in what works?",
  "What is the lifestyle layer you would emphasise for me specifically — meal spacing, vagal work, stress reduction, sleep?",
  "How often do we meet to review the management plan, and what would trigger an off-plan investigation?",
))
