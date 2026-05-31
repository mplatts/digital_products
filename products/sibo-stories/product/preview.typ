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
  subtitle: "A ranked menu of treatments to try, in order, when nothing's worked. — Preview edition",
  accent: accents.sibo,
  edition: 1,
  year: 2026,
)

#how-to-read(condition: "SIBO", n-protocols: 5, n-unlocks: 2)

#menu-table(
  accent: accents.sibo,
  treatments: (
    (
      number: 1,
      name: "Antimicrobial pathway",
      evidence: 5,
      adoption: 5,
      cost: "$$–$$$",
      rx: "Mixed",
      "try-if": "first-line; or methane-dominant; or antibiotic-averse",
      page: "28",
    ),
    (
      number: 2,
      name: "The motility layer",
      evidence: 4,
      adoption: 4,
      cost: "$–$$$",
      rx: "Mixed",
      "try-if": "round-one didn't last; relapse prevention",
      page: "44",
    ),
    (
      number: 3,
      name: "High-Dose Sulfur (MSM)",
      evidence: 1,
      adoption: 5,
      cost: "$",
      rx: "OTC",
      "try-if": "H₂S phenotype; antimicrobials haven't worked",
      page: "60",
    ),
    (
      number: 4,
      name: "Elemental diet",
      evidence: 4,
      adoption: 2,
      cost: "$$$$",
      rx: "Supervised",
      "try-if": "refractory after kill phases; willing to do the hard thing",
      page: "72",
    ),
    (
      number: 5,
      name: "Treating the upstream",
      evidence: 3,
      adoption: 2,
      cost: "$$",
      rx: "Specialist",
      "try-if": "Hashimoto's, scleroderma, post-COVID autoimmune",
      page: "84",
    ),
  ),
  unlocks: (
    (
      number: 1,
      name: "It wasn't SIBO (diagnostic redo)",
      cost: "$$",
      rx: "Rx",
      "try-if": "treatments keep failing; original diagnosis unclear",
      page: "96",
    ),
    (
      number: 2,
      name: "Structural workup",
      cost: "$$",
      rx: "Rx",
      "try-if": "post-surgical, gastroparesis, blind-loop suspected",
      page: "104",
    ),
  ),
)

#decision-page(
  accent: accents.sibo,
  jump-aheads: (
    (
      condition: "You've already tried Rifaximin twice with no lasting result.",
      then: "Read Unlock U1 (Diagnostic redo) before trying Protocol #3.",
    ),
    (
      condition: "You have a diagnosed autoimmune condition (Hashimoto's, scleroderma, post-COVID).",
      then: "Read Protocol #5 (Treating the upstream) first; the antimicrobial chapter is downstream of that.",
    ),
    (
      condition: "You've had abdominal surgery, gastroparesis, or imaging-confirmed structural issues.",
      then: "Read Unlock U2 (Structural workup) before more antimicrobials. The structure is doing the driving.",
    ),
    (
      condition: "You cannot take antibiotics (C. diff history, severe intolerance, allergy).",
      then: "Skip the first two protocol-detail blocks in Protocol #1 and start at block 1C (herbal).",
    ),
    (
      condition: "Round-one antimicrobials worked, then symptoms returned within 6 months.",
      then: "Go straight to Protocol #2 (The motility layer) — it's the layer most often missing from a relapse.",
    ),
  ),
  stop-flags: (
    "Blood in stool, or stools that look black or tarry",
    "Significant unintended weight loss",
    "Severe abdominal pain that is new or worsening",
    "Persistent vomiting, or vomiting blood",
    "Fever alongside gastrointestinal symptoms",
    "Difficulty or pain when swallowing",
  ),
)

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
// PROTOCOL 1 — Antimicrobial pathway (v2: merges v1 Ch1 + Ch2 + Ch7)
// ============================================================

= Antimicrobial pathway

#composite-label()

#evidence-dossier(
  accent: accents.sibo,
  in_corpus_rating: 5,
  in_corpus_text: [The most-cited starting point by a wide margin. Across its three doors — single-agent, methane-combination, and herbal — roughly 80 of 120 stories begin here.],
  rigour_rating: 4,
  rigour_text: [Supporting stories usually include breath-test numbers, dosing, and 6-month follow-up. The methane and herbal cohorts are especially careful self-trackers.],
  research_rating: 5,
  research_text: [Rifaximin: Pimentel 2011 NEJM. Methane combination: ACG 2020 IMO guideline. Herbal arm: Chedid 2014 head-to-head.],
)

#fact-box(
  title: "Quick-look",
  accent: accents.sibo,
  typical_timeline: "2–8 weeks active phase, depending which door you take",
  protocols_mentioned: "Rifaximin · Rifaximin + Neomycin or allicin · Candibactin or Dysbiocide",
  who_this_fits: "First-line for almost everyone. Your breath-test subtype and your antibiotic tolerance decide which of the three doors you start at.",
  key_risk: "All three relapse within 3–6 months without a maintenance layer — and that layer is Protocol 2, not this chapter. Read both.",
)

This is where most people start, and it has three doors. Which one you take depends on two things: whether your breath test is hydrogen- or methane-dominant, and whether you can take antibiotics. The three sub-options are below. They share one flaw — the kill phase is the opening move, not the cure. The layer that keeps the win is Protocol 2 (The motility layer), and the single most common reason this chapter appears to "fail" is that people stop at the kill phase and never start the maintenance.

=== Door A — Rifaximin (hydrogen-dominant, first-line)

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Door A · single-agent kill phase",
  name: "Rifaximin",
  classification: "Prescription antibiotic",
  dose: "550 mg",
  frequency: "Three times daily (TID), with meals",
  duration: "14 days",
  form: "Oral tablet",
  brand_notes: "Sold as Xifaxan (US/UK). Prescription-only. Often needs insurance prior-authorisation; cash retail is typically $1,500–$2,000 USD for the 14-day course.",
  cost_approx: "$50–$150 with insurance; $1,500–$2,000 cash",
  source: "Pimentel et al. 2011, NEJM (TARGET trials). The standard of care for hydrogen-dominant SIBO.",
)

=== Door B — Rifaximin + a second agent (methane-dominant / IMO)

Single-agent Rifaximin underperforms against methane-producing archaea — they are not bacteria, and the standard SIBO antibiotic alone is less effective against them. The methane door pairs Rifaximin with a second agent. Block B1 is the standard combination; block B2 is the herbal-second-agent alternative when Neomycin is unavailable, unaffordable, or contraindicated.

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Door B1 · methane combination",
  name: "Rifaximin + Neomycin",
  classification: "Two prescription antibiotics in combination",
  dose: "Rifaximin 550 mg + Neomycin 500 mg",
  frequency: "Rifaximin three times daily (TID); Neomycin twice daily (BID)",
  duration: "14 days",
  form: "Both oral tablets",
  brand_notes: "Rifaximin = Xifaxan; Neomycin = generic. Neomycin needs a separate prescription and is sometimes hard to get in the SIBO indication. Combined cash retail typically $1,800–$2,400 USD for the course.",
  cost_approx: "$100–$300 with insurance; $1,800–$2,400 cash",
  source: "Pimentel et al. on IMO combination protocols; ACG 2020 IMO guideline.",
)

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Door B2 · methane combination (no second antibiotic)",
  name: "Rifaximin + Allimax (stabilised allicin)",
  classification: "Prescription antibiotic + OTC herbal",
  dose: "Rifaximin 550 mg + Allimax 450 mg (≈180 mg allicin per capsule)",
  frequency: "Both three times daily (TID), with meals",
  duration: "28 days (longer — the herbal works more slowly)",
  form: "Both oral capsules",
  brand_notes: "Allimax (Allimax International, UK) is the most-cited stabilised-allicin product. Off-the-shelf garlic supplements vary widely in stabilisation and usually contain far less active allicin than the label suggests — the research uses stabilised products specifically.",
  cost_approx: "$60–$100 for Allimax 28-day; Rifaximin as Door A",
  source: "Chedid et al. 2014. Used when Neomycin is unavailable, unaffordable, or contraindicated.",
)

=== Door C — Herbal antimicrobials (antibiotic-averse)

For patients who can't or won't take antibiotics — a C. diff history, a prior bad reaction, or a principled preference. The one head-to-head trial showed comparable breath-test normalisation to Rifaximin; the action is slower and more diffuse. Both pairs below are practitioner-channel products — see the cautions box for the commercial disclosure and the generic-cost reality.

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Door C1 · herbal kill phase",
  name: "Candibactin AR + Candibactin BR",
  classification: "Practitioner-channel herbal antimicrobial pair",
  dose: "2 caps Candibactin AR + 2 caps Candibactin BR",
  frequency: "Twice daily, with meals",
  duration: "4–8 weeks",
  form: "Capsules",
  brand_notes: [Metagenics brand. Sold through practitioner channels (Fullscript, Wellevate) with revenue share to the prescriber, or via Amazon at slightly higher cost. Active compounds — berberine, oregano oil, thyme oil — are available generically for less.],
  cost_approx: "$120–$160 USD/month for the pair",
  source: "Chedid et al. 2014 — head-to-head with Rifaximin, comparable normalisation at 4 weeks.",
)

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Door C2 · herbal kill phase (alternative pair)",
  name: "Dysbiocide + FC-Cidal",
  classification: "Practitioner-channel herbal antimicrobial pair",
  dose: "5 caps Dysbiocide + 5 caps FC-Cidal",
  frequency: "Twice daily, with meals",
  duration: "4–8 weeks",
  form: "Capsules",
  brand_notes: "Biotics Research brand. Equivalent efficacy to the Metagenics pair in Chedid 2014. Choice between C1 and C2 is usually driven by which one the practitioner stocks.",
  cost_approx: "$130–$170 USD/month for the pair",
  source: "Chedid et al. 2014 — included in the head-to-head trial alongside the Metagenics pair.",
)

#callout(title: "Then: the maintenance layer (Protocol 2)", accent: accents.sibo)[
  Whichever door you take, the kill phase alone relapses for a substantial share of people within the first 6–9 months (around 28% by 6 months, 44% by 9 in the most-cited recurrence study). The most-cited reason this protocol "didn't work" is that nothing followed it — the antibiotic clears the overgrowth, but if the gut's housekeeping wave is impaired, the bacteria come back. Antibiotics without a motility layer are buckets with a hole in the bottom. The motility layer (prokinetics, LDN, ginger + artichoke, meal spacing) is *Protocol 2*. Read it before your kill phase ends, not after you relapse.
]

== Why this works

The kill phase does one job: knock the overgrowth back. Rifaximin is a gut-selective antibiotic — it acts locally and is barely absorbed, which is why its collateral damage is lower than systemic antibiotics. Against hydrogen-producing bacteria it works well on its own. Against methane-producing archaea it does not, because archaea are a different domain of life with different vulnerabilities; that is why Door B pairs it with a second agent that covers what Rifaximin misses. The herbal pairs in Door C reach the same endpoint through plant antimicrobials — berberine, oregano, thyme, allicin — and the one head-to-head trial we have found them comparable at four weeks.

A short low-FODMAP elimination during the kill phase is common — it starves the overgrowth of fermentable substrate and quiets symptoms — but diet is support, not the kill agent, and reintroduction should follow within weeks, not become a permanent restriction.

What none of the three doors does is fix *why* the overgrowth happened. If the migrating motor complex — the wave that sweeps the small intestine clean between meals — is sluggish, the overgrowth reforms. That is the whole reason the maintenance layer exists, and the whole reason a kill phase on its own so often relapses.

== Three patients, three doors

=== Anna — Door A, single-agent Rifaximin

Anna's breath test came back hydrogen-dominant: 67 ppm at minute 90, a number that meant nothing to her until the GP circled it in green pen. The gastroenterologist read the printout for twelve seconds, said Rifaximin was the standard of care, handed her a low-FODMAP list, and ended the nineteen-minute appointment without mentioning what to do if the symptoms returned.

The fourteen days worked. The bloating eased by day four; by day fourteen she slept through the night for the first time in eighteen months. Then — somewhere between month four and five — it came back. Quietly: a slow bloat after dinner, an afternoon foggier than it should be, two weeks of subtle tells before she admitted she was back where she started.

The missing piece, she learned at 2am listening to a podcast on migrating motor complexes, was that the antibiotic clears the bacteria but does nothing for the housekeeping wave that keeps them from returning. At her third appointment she came in with notes, a food log, and a specific request: a low-dose prokinetic for the maintenance phase. The doctor agreed. The second round held — not because the antibiotic was different, but because this time something followed it. Anna's recovery is the template for this whole chapter: the kill phase is the opening move; Protocol 2 is what keeps the win.

=== Marcus — Door B, the methane combination

Marcus spent six years with a constipation-predominant IBS diagnosis before a locum GP asked the question no one else had: had anyone checked for the methane-dominant variant? His breath test came back methane baseline 14 ppm, rising to 47 — both above threshold. He had IMO.

His gastroenterologist knew the methane protocols and explained the difference up front: single-agent Rifaximin does not clear methane well. Two combination options — Rifaximin + Neomycin (stronger evidence, his insurance would not cover the Neomycin, about \$400 out of pocket), or Rifaximin + stabilised allicin over 28 days (comparable in the head-to-head trials, about \$100). Marcus chose the allicin. The doctor did not push back, but made the point that mattered: methane patients rarely fail at the kill phase, they fail at maintenance, so they would plan the maintenance before the kill even started.

Clearance was slow — methane always is. Stool frequency moved from once every three or four days to every other day by week three, to daily by week six. At week eight he started low-dose naltrexone as a maintenance layer — used here for its anti-inflammatory and motility-supporting effect, not as an antibiotic (nothing about LDN kills the methanogens directly). Compounded, thirty-eight dollars a month — less than he had been spending on laxatives that did less. Twelve months on, his methane was in normal range and he had not had a flare since month four.

=== Hannah — Door C, the herbal route

Hannah had survived a C. diff infection a decade before her SIBO diagnosis — a routine antibiotic for a dental infection had wiped enough flora that C. diff colonised, and it took three months of vancomycin and eventually a fecal transplant to clear. She had been antibiotic-cautious ever since. When her breath test came back positive, her first question about Rifaximin was whether it counted as a broad-spectrum gut-disrupting antibiotic. The honest answer — mostly non-absorbed, much lower C. diff risk than systemic agents — was reassuring, but her threshold for another antibiotic was high, and she asked about alternatives.

Her gastroenterologist was open to the herbal route, and disclosed the commercial dynamic plainly: the supplements were sold through practitioner channels with revenue share. Hannah bought them herself through Amazon. Eight weeks of Candibactin AR + BR, twice daily. No dramatic week-one improvement — the herbal action is slower — but a steady easing from week three, two Herxheimer-ish die-off days in weeks two and three, and a clean breath test by week eight. She under-estimated the reinoculation phase that followed and had to hold the line against reintroducing foods too fast, but by month nine she was eating a near-normal diet. She later added low-dose naltrexone on her doctor's recommendation. Slower than the average Rifaximin recovery, higher cost in time — but lower cost in anxiety, and no second C. diff risk to weigh.

#if-this-fails(accent: accents.sibo)[
  - *It cleared, then came back within 6 months.* The kill worked; the maintenance was missing. This is the most common outcome — go to *Protocol 2 (The motility layer)*.
  - *Single-agent Rifaximin barely touched it and your breath test is methane-dominant.* You needed Door B (combination), not Door A. Methane does not clear on Rifaximin alone.
  - *You have now run two full antimicrobial rounds and nothing lasts.* Stop repeating the same move. Read *Unlock U1 (It wasn't SIBO)* — the diagnosis may be incomplete — or *Unlock U2 (Structural workup)* if you have had abdominal surgery, gastroparesis, or a blind-loop anatomy.
  - *Antibiotics make you ill or you cannot take them.* Door C (herbal) is the same chapter, a different door — start there.
]

#research-box(accent: accents.sibo)[
  *Pimentel et al. (2011, NEJM)* established Rifaximin's efficacy for non-constipation IBS, the population most overlapping with hydrogen-dominant SIBO. Eradication rates cluster around 40–60%, with twelve-month relapse reported at roughly 35–45% — which is precisely why the maintenance layer matters.

  *ACG 2020 Clinical Guideline on SIBO* formally classified IMO (intestinal methanogen overgrowth) as a distinct entity and recommends combination antimicrobial treatment for methane — single-agent Rifaximin underperforms against archaea.

  *Chedid et al. (2014, Global Advances in Health and Medicine)* compared herbal antimicrobial blends (Candibactin AR + BR, Dysbiocide + FC-Cidal) head-to-head with Rifaximin and reported comparable breath-test normalisation at four weeks.

  *Where the literature is thin:* there is no large RCT of the full sequence (kill phase → maintenance) as one protocol. The sequence is consensus among SIBO-focused clinicians; the evidence for it is observational.
]

#cautions-box[
  Rifaximin and Neomycin are prescription antibiotics — self-sourcing is unsafe and usually illegal. *Neomycin* is an aminoglycoside with documented ototoxicity at high cumulative doses; the 14-day course is short enough that this is rare, but patients with pre-existing hearing loss or kidney impairment should discuss it explicitly.

  *Herbal antimicrobials interact with common medications:* berberine lowers blood sugar (caution with diabetic medication); oregano oil and allicin may interact with anticoagulants and modestly lower blood pressure; Candibactin AR's substantial thyme and oregano content is contraindicated in pregnancy.

  *Commercial disclosure:* Metagenics (Candibactin) and Biotics Research (Dysbiocide / FC-Cidal) supplements are sold via clinician referral with revenue share. The active compounds are available generically for less. The convenience case for the branded pre-blends is real; so is the cost case for generics. Name the brand, disclose the relationship, note the generic — then choose.

  Anyone with inflammatory bowel disease, coeliac disease, prior bariatric surgery, or current pregnancy should not follow this pathway without explicit clinician oversight.
]

#doctor-questions(accent: accents.sibo, (
  "Given my breath-test result (hydrogen- vs methane-dominant), which door has the strongest evidence for my case?",
  "If I am prescribed Rifaximin, what is the maintenance plan — and can we plan it before the kill phase ends rather than after I relapse?",
  "If my test is methane-dominant, are you familiar with the 2020 ACG IMO guideline and combination treatment?",
  "If we use Rifaximin + Neomycin, what is the ototoxicity monitoring plan (baseline audiogram, kidney function)?",
  "If antibiotics are a problem for me, are you open to the herbal protocol, and do you have a commercial relationship with the supplement channel I should know about?",
  "What would tell us this pathway is not working, and what is the next step if so — a different door, a maintenance layer, or a re-diagnosis?",
))

#notes-space()

// ============================================================
// PROTOCOL 2 — The motility layer (v2: NEW chapter)
// Built from v1 Ch6 (Priya/relapse) spine + new motility-layer content.
// Consolidates LDN, prokinetics, ginger+artichoke, lifestyle into one home.
// ============================================================

= The motility layer

#composite-label()

#evidence-dossier(
  accent: accents.sibo,
  in_corpus_rating: 4,
  in_corpus_text: [The single most-cited reason a kill phase did not last. Roughly 40 of 120 stories explicitly credit the addition of a motility layer as the unlock between an early relapse and a durable result.],
  rigour_rating: 3,
  rigour_text: [Stories on motility additions are well-tracked on the prescription side (LDN, erythromycin, prucalopride) and looser on the OTC side (ginger + artichoke, lifestyle).],
  research_rating: 4,
  research_text: [Pimentel 2009 on prokinetic maintenance (low-dose tegaserod or erythromycin delaying relapse); gastroparesis-SIBO literature; small trials of a ginger + artichoke combination on gastric emptying and functional dyspepsia.],
)

#fact-box(
  title: "Quick-look",
  accent: accents.sibo,
  typical_timeline: "Ongoing — this is the maintenance layer, not a finite course",
  protocols_mentioned: "Lifestyle (meal spacing, vagal work, sleep) · Ginger + artichoke (OTC) · Low-dose erythromycin · Prucalopride · LDN",
  who_this_fits: "Anyone who finished a Protocol 1 kill phase and wants to keep the win. Especially: post-Rifaximin relapsers, gastroparesis adjacent, anyone for whom the MMC (the gut's housekeeping wave) is sluggish.",
  key_risk: "Skipping this chapter and treating the maintenance layer as optional is the single most common reason Protocol 1 \"failed\". Five options below — start at the lowest barrier that fits you and escalate.",
)

If Protocol 1 is the kill phase, this is the layer that keeps it killed. The antibiotic — or the herbs — clears the overgrowth. The migrating motor complex, the wave-like contractions that sweep the small intestine between meals, is what stops the overgrowth from re-forming. When that wave is weak, the bacteria come back. When it is working, they do not.

The five blocks below run from lowest barrier (free, OTC, behavioural) to highest (compounded prescription). The honest order to try them is the order they appear. Most people do not need all five. Many people do well on just the first two. If lifestyle plus ginger and artichoke is not enough, escalate. The protocol-detail blocks specify what each option is; the *Why this works* section after them is the mechanism.

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Block 2A · lowest barrier — start here",
  name: "Lifestyle: meal spacing, vagal work, sleep",
  classification: "Behavioural, no supplement or prescription",
  dose: "Meal spacing 4–5 hours between meals, no grazing between. Vagal practices most days. Sleep prioritisation (7–9 hours, consistent timing).",
  frequency: "Every day",
  duration: "Indefinite — this is a maintenance layer, not a course",
  form: "Behaviour change",
  brand_notes: "Vagal practices that show up most often in the corpus: humming or singing, gargling, cold-water face immersion, slow nasal breathing (4-7-8 pattern), diaphragmatic breathing. Pick one that fits your day; do it most days.",
  cost_approx: "Free",
  source: "Pimentel et al. 2009 on prokinetic maintenance (PMID 20574504); vagal-nerve / MMC literature. The MMC is partly under vagal control and is largely nocturnal — sleep and parasympathetic tone matter as much as supplements.",
)

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Block 2B · OTC, no prescription",
  name: "Ginger root + artichoke leaf extract",
  classification: "OTC herbal prokinetic",
  dose: "Typical: 1 capsule (standardised ginger root + artichoke leaf extract) before meals, 2–3× daily",
  frequency: "Before meals, 2–3 times daily",
  duration: "Indefinite — usually run alongside the lifestyle layer",
  form: "Capsule",
  brand_notes: [Practitioner-channel: *Motility Activator* (Integrative Therapeutics) — pre-blended ginger + artichoke at standardised doses. Generic: any reputable standardised ginger root extract paired with artichoke leaf extract works equivalently — the active compounds are the same. Some users prefer separate bottles to titrate each independently.],
  cost_approx: "$20–$40/month branded or generic",
  source: "Small controlled trials of a standardised ginger + artichoke combination: improved symptoms in functional dyspepsia (Giacosa et al. 2015, n=126) and accelerated gastric emptying in a healthy-volunteer pilot (Lazzini et al. 2016, n=11). Both trials had manufacturer-affiliated authors and small or symptom-based endpoints — read as suggestive, not settled. Mechanistically: ginger promotes gastric motility chiefly through cholinergic pathways (it is a 5-HT3 antagonist, the basis of its anti-nausea effect); artichoke leaf extract is a choleretic (bile-stimulating), with the prokinetic effect in the combination coming mainly from the ginger.",
)

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Block 2C · prescription, generic",
  name: "Low-dose erythromycin",
  classification: "Prescription, off-label for SIBO maintenance",
  dose: "~50 mg at bedtime (a tenth of the antibiotic dose)",
  frequency: "Once nightly",
  duration: "6–12 months minimum; sometimes ongoing",
  form: "Oral tablet (generic)",
  brand_notes: "Generic erythromycin, prescribed at sub-antimicrobial dose. The mechanism at 50 mg is prokinetic (motilin agonist), not antibacterial. Cheap and widely available.",
  cost_approx: "$10–$25/month generic",
  source: "Long-standing off-label use in gastroparesis; extended to SIBO maintenance by clinical consensus. Pimentel et al. 2009 (PMID 20574504) found low-dose nocturnal erythromycin delayed symptom recurrence after treatment — the prokinetic-maintenance layer most often missing from failed kill-only protocols.",
)

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Block 2D · prescription, newer / cleaner profile",
  name: "Prucalopride",
  classification: "Prescription, off-label for SIBO maintenance",
  dose: "1–2 mg daily",
  frequency: "Once daily, morning",
  duration: "6–12 months minimum; sometimes ongoing",
  form: "Oral tablet",
  brand_notes: "Sold as Motegrity (US) / Resolor (UK). 5-HT4 agonist — newer mechanism with cleaner cardiac side-effect profile than erythromycin for long-term use. No generic in many markets, so cost is the main barrier.",
  cost_approx: "$200–$400/month brand-only in most markets",
  source: "Approved for chronic idiopathic constipation; off-label use for SIBO maintenance is clinician-consensus among SIBO-focused practitioners.",
)

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Block 2E · prescription, compounded",
  name: "Low-dose naltrexone (LDN)",
  classification: "Prescription, compounded, off-label",
  dose: "1.5 mg titrated to 4.5 mg nightly over 2–4 weeks",
  frequency: "Once nightly",
  duration: "Indefinite — many stories run LDN for years",
  form: "Compounded capsule or liquid",
  brand_notes: "Compounding pharmacy required — most retail pharmacies do not stock low-dose strengths. Use one with documented LDN experience; quality varies. Mechanism at low dose is distinct from the 50 mg addiction-treatment dose: anti-inflammatory + prokinetic + modulatory effect on autoimmune profile.",
  cost_approx: "$40–$80/month compounded",
  source: "Anecdotal-clinical (Siebecker, Jacobi). LDN's documented action is anti-inflammatory (TLR-4 and opioid-growth-factor modulation; Patten et al. 2018), with a plausible but not directly-trialled motility benefit; some clinicians favour it in autoimmune-driven SIBO (Protocol 5). Note: there is no peer-reviewed evidence that naltrexone inhibits methanogens — the antimethanogen evidence is for statins, not LDN. Vivid dreams during titration are common but transient.",
)

== Why this works

The migrating motor complex — the MMC — is the gut's between-meal cleaning crew. Every 90 to 120 minutes during fasting, a wave of contractions sweeps from the stomach through the small intestine, clearing residual food, bacteria, and debris into the colon. The MMC is the reason bacteria do not normally accumulate in the small bowel. When the MMC is impaired — by stress, by post-infectious autoimmunity, by gastroparesis, by chronic vagal-tone suppression, by simply grazing on snacks that never let the gut fast — the wave weakens and the small bowel becomes hospitable to the overgrowth Protocol 1 just cleared.

Every option above pushes on the MMC, but they push different levers. Lifestyle restores the conditions under which a healthy MMC operates (long fasting windows between meals, parasympathetic tone, nocturnal motility undisrupted by poor sleep). Ginger increases gastric motility chiefly through cholinergic pathways, while artichoke stimulates bile flow — together a gentle prokinetic-and-digestive nudge. Erythromycin is a motilin agonist — at sub-antibiotic doses it directly triggers MMC waves. Prucalopride is a 5-HT4 agonist with a similar prokinetic effect by a different receptor. LDN's mechanism is mixed: prokinetic, anti-inflammatory at low dose, and modulatory on the autoimmune profile that drives so much sluggish motility.

The most common mistake: treating *one* of these as the maintenance layer and stopping. The pattern that succeeds, across the corpus, is two or three of them stacked. Lifestyle plus an OTC option. Lifestyle plus a prescription option. Sometimes lifestyle plus two, when the underlying motility deficit is real and just the OTC option is not enough.

== The composite — Priya, post-Rifaximin relapser

Priya had been through the standard arc twice. First round of Rifaximin at thirty-two, beautifully clean breath test, three good months, then the slow return — the bloating after meals, the heavy fatigue she had forgotten was abnormal, the second appointment, the second course of antibiotics. The second round worked again, more slowly this time, and lasted four months before symptoms came back.

The third appointment was different — partly because Priya came in with notes, partly because the gastroenterologist had been to a conference. He had stopped immediately prescribing a third round of Rifaximin when patients presented for the third time. Instead he ordered a gastric emptying scintigraphy. Priya's stomach was emptying at the slow end of normal, with a mildly delayed second-hour reading. Mild gastroparesis. Not severe enough to be a primary diagnosis on its own, but absolutely enough to explain why every round of antibiotics worked and then unwound.

The plan they made was a layered one. Start with the lifestyle layer: meal spacing 4 to 5 hours, no grazing, vagal work daily (Priya picked humming, which she could do in the car), sleep prioritised to the same hours every night. Add ginger and artichoke (Motility Activator initially, then she switched to a generic pair at half the price) before the two largest meals. Run that for six weeks alongside a third round of Rifaximin. If at six weeks post-kill the symptoms were holding, stop there. If they crept back in, layer in a prescription prokinetic.

At twelve weeks, Priya's symptoms had not crept back in. She held with lifestyle plus ginger and artichoke. At month six she stopped the ginger and artichoke as an experiment; mild bloating returned within two weeks and she restarted. She is on the lifestyle layer indefinitely now and the ginger and artichoke as her default. The prescription options sit on the shelf; she has not needed them.

Her story is the cheaper end of how this chapter plays out. Other patients in the corpus needed LDN, or prucalopride for a year, or both. The honest framing the chapter holds to: try the lowest-barrier option first, and add only what you need.

#if-this-fails(accent: accents.sibo)[
  - *Lifestyle plus ginger and artichoke is not enough after 6–8 weeks.* Add a prescription prokinetic — block 2C (erythromycin) first if cost matters, block 2D (prucalopride) if you want the cleaner cardiac profile and can afford it.
  - *You are methane-dominant (IMO) and you are relapsing.* The methane cohort leans hardest on the motility layer because slow transit feeds methanogen overgrowth — escalate through the prokinetics rather than stopping at lifestyle. (If your clinician is targeting the methanogens directly, the published antimethanogen agent is a statin, not LDN — ask about that separately.)
  - *Symptoms persist on lifestyle plus two motility supports.* The maintenance layer is not the problem; something else is driving the overgrowth. Read *Unlock U2 (Structural workup)* — gastroparesis confirmed on scintigraphy, blind-loop anatomy, post-surgical adhesions — or *Unlock U1 (It wasn't SIBO)* if the original diagnosis is shaky.
  - *You have a diagnosed autoimmune condition driving relapse.* Read *Protocol 5 (Treating the upstream)* — the maintenance layer alone will not be enough when an autoimmune flare is the engine.
]

#research-box(accent: accents.sibo)[
  *Pimentel et al. (2009)* showed that adding a low-dose prokinetic after treatment — nocturnal tegaserod or erythromycin — significantly delayed symptom recurrence, establishing prokinetic support as the maintenance layer most often missing from failed protocols. The pattern in the corpus mirrors this: kill phases run without any maintenance layer were the ones most likely to relapse.

  *How often does SIBO come back?* In the most-cited recurrence study (Lauritano et al. 2008), SIBO recurred in about 13% of patients by 3 months, 28% by 6 months, and 44% by 9 months after antibiotic treatment — higher in older patients and long-term proton-pump-inhibitor users. Recurrence is common, which is the whole argument for a maintenance layer; the older "most people relapse" framing overstates it.

  *Ginger + artichoke* has small, suggestive trial support: a placebo-controlled functional-dyspepsia trial (Giacosa et al. 2015, n=126) and a healthy-volunteer gastric-emptying pilot (Lazzini et al. 2016, n=11). Both had manufacturer-affiliated authors; treat as preliminary, not proven.

  *Gastroparesis-SIBO overlap* is well-established in the gastroparesis literature. Treating motility improves SIBO outcomes downstream.

  *MMC and vagal tone* — the migrating motor complex is partly under vagal control. Vagal nerve stimulation studies show enhanced MMC frequency in animal models; HRV training and stress-axis interventions show consistent motility-supportive effects in humans. Direct RCT evidence in SIBO populations is thin.

  *LDN long-term safety data* is accumulating; chronic low-dose use over years appears well-tolerated in adjacent indications (MS, fibromyalgia, Crohn's). No large RCT specifically on LDN-as-SIBO-maintenance exists yet.
]

#cautions-box[
  *Low-dose erythromycin* is still a macrolide antibiotic. Long-term use raises modest QT-prolongation concerns in patients with pre-existing cardiac issues; baseline ECG and a discussion with the prescriber are reasonable. There is also a population-level antibiotic-resistance concern — sub-therapeutic chronic use is debated in that frame.

  *Prucalopride* is generally clean but expensive in most markets. Initial nausea or headache during the first week is common.

  *Low-dose naltrexone* is contraindicated on opioid analgesics or opioid dependence. Vivid dreams during the 2–4 week titration are very common but usually transient. Compounding-pharmacy quality varies; use one with documented LDN experience.

  *Ginger and artichoke* are well-tolerated but interact with anticoagulants and may modestly lower blood pressure. High-dose ginger can worsen reflux in a subset of patients.

  *Lifestyle interventions are months-to-years scale.* Vagal training, sleep-architecture change, and meal-pattern shifts do not work in two weeks. Patients expecting rapid results from the lifestyle layer often abandon it prematurely.
]

#doctor-questions(accent: accents.sibo, (
  "Given my relapse pattern, would you investigate motility — gastric emptying scintigraphy or SmartPill — before another round of antimicrobials?",
  "Are you open to starting with the OTC and lifestyle layer first, or do you prefer to go straight to a prescription prokinetic?",
  "If we use low-dose erythromycin, what is the cardiac screening plan (baseline ECG, ongoing monitoring)?",
  "If we use prucalopride, what is your view on long-term use, and how would we know when to stop or step down?",
  "Would LDN be appropriate for me, and is there a compounding pharmacy you trust?",
  "How long would you expect me to need the maintenance layer — is this a 12-month plan or an indefinite one?",
  "What would tell us the maintenance layer is not enough and we need to investigate something else (structural, autoimmune, diagnostic)?",
))

#notes-space()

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
- *Methane-dominant cases* who tried HDS as an add-on or alternative to the standard antimicrobial protocol (Protocol 1). Mixed results in our corpus — some report it as the unlock, others describe partial improvement only.
- *General refractory SIBO* — patients on round three or four of mainstream treatment who tried HDS as a last-resort. Mixed.

The most-cited failure mode is *ramping too fast* — patients who started at 5 g or 10 g without titrating from 1.25 g hit Herxheimer-level reactions hard enough to abandon the protocol. The slow titration is not optional.

The most-cited success-conditional mode is *running the full eight weeks at target.* Several stories describe attempting to taper off MSM at week four or five because they were feeling better, then experiencing return of symptoms within weeks. The eight weeks at target is the dose-response range Dr Janel describes; shorter courses are inconsistent.

#if-this-fails(accent: accents.sibo)[
  - *After 8 weeks at the 30 g target dose, no symptom shift.* The H₂S hypothesis is probably wrong for you. Go back to *Protocol 1 (Antimicrobial pathway)* if you have not run it properly, or to *Protocol 4 (Elemental diet)* if antimicrobials have already failed twice.
  - *The sulfur-intolerance wall hits and does not ease.* Headaches, flushing, nausea that persist after 3–5 days at a given dose mean the ramp is too fast. Step down a level and hold longer before climbing. If the intolerance persists at low dose, MSM is not your protocol.
  - *Symptoms return shortly after stopping.* The MSM run cleared the overgrowth but the maintenance layer is missing — run *Protocol 2 (The motility layer)* alongside, or continue a low-dose MSM maintenance.
  - *You suspect an autoimmune driver (Hashimoto's, scleroderma, post-COVID).* Read *Protocol 5 (Treating the upstream)* first. MSM is downstream of the autoimmunity and unlikely to hold on its own.
]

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

David's last breath test was at six months — clean. He had not had a symptomatic flare. He maintained the slightly modified diet (lower-FODMAP-leaning for the first six months, normal by month nine) and a prokinetic for maintenance (Protocol 2's prucalopride layer, prescribed off-label).

What David took away was not that the elemental diet was easy. It was that it worked, that the eighty-percent normalisation rate from the Pimentel trials translated into his own experience, and that the cost-in-money-and-quality-of-life turned out to be worth it for him because the prior three rounds of antimicrobials had cost him more in time across a longer arc.

He also said, more than once, that he could not have done it without his doctor's nurse on call. The day-seven phone call was the difference between completing the protocol and abandoning it.

== What the corpus tells us about this path

Of the elemental-diet stories in our corpus, the cleanest pattern is *do the full course or do not start.* The dropout rate at days six through eight is significant. Patients who complete fourteen days at full caloric replacement have substantially better outcomes than patients who tap out at day eight with sub-target nutrition. Half-doing it is worse than not doing it.

The second pattern: *medical supervision is not optional.* Refeeding syndrome is real (though rare at the SIBO patient population profile — refeeding syndrome is most dangerous in malnourished or post-bariatric patients; standard SIBO patients are less likely to encounter it, but the risk is non-zero). Electrolyte monitoring at days seven and fourteen catches the small fraction of patients whose chemistry drifts.

The third pattern: *the refeeding phase is where stories quietly fail.* Patients who completed the elemental phase and then tried to return immediately to normal eating reported re-emergence of symptoms within weeks. The structured refeeding is part of the protocol, not optional.

#if-this-fails(accent: accents.sibo)[
  - *You cannot complete the 14–21 day liquid-only phase.* Drop back to *Protocol 1 (Antimicrobial pathway)* with *Protocol 2 (motility layer)* layered aggressively. Not finishing elemental is not a failure — it is most patients.
  - *The day-7 wall hits and you stop.* Take a 2–3 day break, hybrid semi-elemental (one solid meal a day) if your clinician approves, then try again — or accept this is not your protocol and go to *Protocol 3 (MSM)* or back to *Protocol 1*.
  - *Breath test cleared, but symptoms return within weeks of refeeding.* The kill worked; the maintenance is missing — go to *Protocol 2 (The motility layer)*.
  - *Refeeding tolerance is unusually narrow (few foods tolerated).* This is an underlying motility or structural sign — read *Unlock U2 (Structural workup)* and revisit *Protocol 2*.
]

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

This cluster is autoimmunity-driven SIBO. The treatment is shaped by the underlying immune condition, and SIBO becomes a downstream condition to manage alongside it. The crossover that comes up most often in our corpus is LDN — low-dose naltrexone has anti-inflammatory effects useful for the autoimmunity AND prokinetic effects useful for the SIBO maintenance, which makes it the most-cited bridge medication in this pattern.

#protocol-detail(
  accent: accents.sibo,
  sequence_position: "Step 1 of 2 · Specialist coordination",
  name: "Co-management with the autoimmunity-specialist team",
  classification: "Multi-specialist clinical coordination",
  dose: "Per autoimmunity treatment plan (DMARDs for scleroderma, thyroid hormone for Hashimoto's, immunomodulators for autoimmune gastritis, etc.)",
  frequency: "Per the autoimmune protocol",
  duration: "Lifelong management",
  form: "Variable",
  brand_notes: "The unlock for this protocol is having both the GI clinician and the autoimmunity specialist (rheumatologist, endocrinologist, immunologist) talking to each other. The treatment of the autoimmunity usually improves the SIBO; treating the SIBO without the upstream picture rarely lasts.",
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

This cluster in our corpus has four common sub-profiles:

- *Hashimoto's-driven* — the most common autoimmune driver in our corpus. SIBO secondary to thyroid-mediated motility dysfunction.
- *Scleroderma-driven* — smaller but well-documented in the rheumatology literature. Scleroderma is associated with severe GI motility dysfunction and very high SIBO prevalence.
- *Post-COVID autoimmune flare* — Rachel's pattern. Increasingly recognised, especially in patients with pre-existing autoimmunity who took a viral hit.
- *Autoimmune gastritis-driven* — atrophic gastritis with low stomach acid creates conditions favourable to overgrowth.

The common failure mode is *single-specialist treatment.* Gastroenterologists treating the SIBO alone, rheumatologists treating the autoimmunity alone, with neither aware of the other's plan. Patients who get well in this pattern almost always have one specialist who initiated the cross-talk.

#if-this-fails(accent: accents.sibo)[
  - *Treating the upstream condition is in place but SIBO is not shifting.* Run *Protocol 1 (Antimicrobial pathway)* and *Protocol 2 (motility layer)* alongside. Upstream treatment is necessary but not always sufficient.
  - *LDN intolerance or contraindication (opioid analgesics).* The other Protocol 2 options — lifestyle, ginger + artichoke, erythromycin, prucalopride — are available; LDN is not the only motility layer.
  - *Specialist coordination keeps falling apart.* Push for it; coordination is the protocol. If you cannot get rheumatology / endocrinology / immunology talking to gastroenterology, the SIBO arm will keep relapsing.
  - *Autoimmune is in remission but SIBO persists.* That is a win for the upstream — now follow *Protocol 1 + Protocol 2* on a standard cycle. The motility deficit from years of autoimmunity may persist; expect to keep the maintenance layer indefinitely.
]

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

  *Specialist coordination is not optional.* This protocol done badly is when the gastroenterologist and the rheumatologist (or endocrinologist) are not talking. The unlock is the cross-specialty conversation, not the medication.

  *Active autoimmune flares* require the specialist team's lead, not the GI team's. SIBO treatment during an active rheumatologic flare can interact with immunomodulator timing.

  *Anyone with active IBD should follow Unlock U2 (structural workup) coordinated with the IBD team rather than this protocol.*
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
// UNLOCK U1 — It wasn't SIBO (v2: was Pattern 3, demoted to unlock)
// ============================================================

#begin-unlock()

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

== The composite — Sarah, three rounds in

Sarah was around this loop three times before someone asked the right question. First positive breath test at twenty-eight, hydrogen-dominant, the standard Rifaximin protocol: two weeks of relief, symptoms back by month four. Second round at month six, same story. Third round at month fourteen. By then she had spreadsheets, food logs, and a folder of test results no one had ever looked at together.

A new gastroenterologist who actually specialised in SIBO finally did. Half the hour-long appointment was just reading the folder. Then the question: *"There's a stomach bug in your history at twenty-two. Has anyone ever ordered an IBS-Smart panel?"* Food poisoning, the gastro explained, can leave behind antibodies that disrupt motility for years — the bacterial toxin CdtB triggers antibodies that cross-react with vinculin, a protein in the gut nerves. The result is chronically slow motility, which creates the conditions for overgrowth, which the breath test then detects. Standard treatment clears the overgrowth and does nothing about the motility. The patient relapses.

The panel came back high on both anti-vinculin and anti-CdtB: post-infectious IBS-D with autoimmune motility dysfunction. The bacteria Sarah had been killing every twelve months were a downstream symptom, not the root. The plan changed — low-dose naltrexone nightly to dampen the autoimmune component, prucalopride as a daily prokinetic, and the next Rifaximin course reframed as a *clean-up* of the existing overgrowth rather than the main event. The clean-up held: no relapse at six months, still steady at twelve, the first time in five years. The pattern she settled into looks like Protocol 2 maintenance with an LDN layer — but the *story* is the diagnostic detour, not the protocol stack. This unlock is not about treatment. It is about re-investigation: stepping back when the protocol keeps failing and paying for the tests mainstream care does not routinely order.

== What the corpus tells us about this path

Of the stories where standard SIBO treatments kept failing, the most-described pivot was finding a parent condition. The four most-cited:

- *Post-infectious IBS* with anti-vinculin antibodies (Sarah's pattern). Diagnostic test: IBS-Smart.
- *Thyroid* — Hashimoto's, T3 conversion impairment, DIO2 variant. Diagnostic test: full thyroid panel + DIO2.
- *Mast cell activation syndrome (MCAS)* — for patients whose symptoms include flushing, food intolerances across many categories, and skin reactions.
- *Structural causes* — adhesions, ileocecal valve dysfunction, gastroparesis. Unlock U2 covers this in depth.

The common failure mode in this pattern is *not asking the question.* SIBO treatment is delivered without a workup for what is driving the SIBO. The patients who get out of the cycle are almost always the ones who pushed for, or were lucky enough to be sent for, the parent-condition workup.

#if-this-fails(accent: accents.sibo)[
  - *All panels come back negative.* The SIBO diagnosis stands. Return to *Protocol 1 (Antimicrobial pathway)* and make sure *Protocol 2 (motility layer)* is in place — the most common "not SIBO" finding is that it was SIBO, just without the maintenance.
  - *IBS-Smart positive (anti-vinculin / anti-CdtB).* Post-infectious autoimmune motility — focus on *Protocol 2 (motility layer)* with LDN; this is functionally *Protocol 5*'s territory.
  - *Thyroid panel reveals Hashimoto's or significant hypothyroidism.* Go to *Protocol 5 (Treating the upstream)* before another antimicrobial round.
  - *Gastric emptying scintigraphy reveals gastroparesis.* Go to *Unlock U2 (Structural workup)* — the structure is doing the driving.
  - *Panels keep coming back inconclusive.* Second opinion from a SIBO-focused clinician. Hypothesis-driven workup is the unlock, not more panels.
]

#research-box(accent: accents.sibo)[
  *Pimentel et al.* on anti-vinculin and anti-CdtB established the post-infectious autoimmune-motility mechanism, and validated the IBS-Smart panel as a biomarker for diarrhoea-predominant IBS. The antibodies are specific but only moderately sensitive — a positive result is informative, a negative one does not rule the mechanism out — so a meaningful subset of "IBS-D-with-SIBO" cases are autoimmune-motility-driven downstream of a long-past food poisoning episode, but the panel will not catch all of them.

  *Thyroid-motility literature* is well-established outside the SIBO community — hypothyroidism (including subclinical hypothyroidism and T3 conversion impairment) slows transit, creates conditions for overgrowth, and recovers when thyroid hormone is restored to physiologic levels. The connection is under-recognised in primary care because TSH alone misses the relevant subset.

  *Motility studies (gastric emptying scintigraphy, SmartPill)* are validated diagnostic tools for gastroparesis and colonic inertia. Often not ordered for SIBO patients because GI clinics route the SIBO complaint to the breath test pathway rather than the motility pathway.

  *Where the literature is thin:* there is no large RCT specifically on *"work up the parent condition first, then treat the SIBO."* The recommendation is consensus among SIBO-focused clinicians (Pimentel, Siebecker, Jacobi). The strongest direct evidence is the post-infectious IBS literature; the rest is mechanistic + clinical-experience.
]

#cautions-box[
  Diagnostic over-testing is the failure mode of this pattern. Patients can collect specialised tests faster than they integrate them, sometimes pursuing every available functional-medicine panel without a coherent hypothesis. The right approach is hypothesis-driven: pick the test that matches your strongest symptom cluster, run it, integrate the result with a clinician, then decide what next.

  Many private SIBO-adjacent tests (heavy metal hair analyses, certain "gut microbiome" panels, organic acids tests) have unclear clinical validation. Spend money on validated tests first — IBS-Smart, full thyroid panel, motility studies, breath tests — before pursuing the less-validated options.

  Low-dose naltrexone is contraindicated in patients on opioid analgesics. The compounding-pharmacy considerations from Protocol 2 still apply.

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
// UNLOCK U2 — Structural workup (v2: was Pattern 8, demoted to unlock)
// ============================================================

#begin-unlock()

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
  brand_notes: "There is no single protocol for this unlock because the variable is the structural finding. The chapter framework is *do the workup, then collaborate with the right specialist on the finding-specific plan.*",
  cost_approx: "Variable",
  source: "Standard subspecialty care; SIBO-aware GI consultation.",
)

== The composite — Tara, two old surgeries behind the relapses

Tara was forty-four and on her third SIBO episode in five years. The clue, in retrospect: a c-section at thirty-two and an emergency appendectomy at thirty-six — two abdominal surgeries before forty. The first two episodes cleared with Rifaximin and stayed away a while; the third relapsed within four months. Her fourth-round gastroenterologist was new, and on first reading the file asked the question no one had: *"Has anyone ever imaged your abdomen specifically for adhesions?"* The CT was clear — moderate adhesions in the lower-right abdomen, almost certainly from the appendectomy, slowing small-bowel transit exactly where the bacteria were accumulating.

The decision that followed is the one this unlock turns on. Surgical lysis was on the table but ruled out: the adhesions were not obstructing, surgery tends to breed new adhesions worse than the originals, and the symptom burden did not justify the risk. The plan was management — cycling antimicrobials (alternating Rifaximin and Candibactin AR/BR every six to nine months as symptoms returned), continuous low-dose erythromycin (50 mg nightly) as a prokinetic, a low-FODMAP-leaning diet Tara calibrated to her own triggers, and monthly visceral physical therapy she found helpful but couldn't isolate from the rest. Her reframe: this was not a failure to cure SIBO, it was the correct plan for SIBO *secondary to a structural cause* — a cause that was real, diagnosable, and permanently part of her anatomy. She called it stewardship rather than treatment, and it landed.

== What the corpus tells us about this path

This cluster in our corpus has five sub-types:

- *Post-surgical adhesions* — Tara's case. Often missed for years because no one orders imaging.
- *Gastroparesis* — diabetic, idiopathic, or post-infectious. Diagnosable via gastric emptying scintigraphy. Treatment is dietary plus prokinetic; sometimes electrical stimulation in severe cases.
- *Post-bariatric anatomy* — gastric bypass and sleeve patients have substantially higher SIBO prevalence. The anatomy is the cause; treatment is cycling.
- *Ileocecal valve dysfunction* — less common, sometimes manageable with manual therapy and dietary modification.
- *IBD-related strictures* — Crohn's patients in particular can have small-bowel strictures that create blind-loop physiology and drive SIBO. Treatment is the IBD team's call.

The common failure mode is *not doing the workup.* Patients with significant surgical history or known motility disorders are often treated for SIBO three or four times before anyone considers the structural piece. The earlier the workup is done, the better.

#if-this-fails(accent: accents.sibo)[
  - *Imaging is clean (no adhesions, normal gastric emptying, no blind-loop anatomy).* The structural hypothesis is wrong. Go back to *Protocol 2 (motility layer)*, or to *Unlock U1 (Diagnostic redo)* if the original SIBO call is shaky.
  - *Adhesions identified.* Visceral physical therapy first (Barral or comparable). Surgical lysis is reserved for symptomatic obstruction risk; the iatrogenic risk is real.
  - *Gastroparesis identified.* Permanent prokinetic from *Protocol 2* (block 2C erythromycin or 2D prucalopride). Dietary modification alongside.
  - *Post-bariatric anatomy.* Coordinate with the bariatric team. *Protocol 1* cycling 1–2× per year plus permanent *Protocol 2* is the expected long-term plan.
  - *IBD (Crohn's, UC) overlap.* The IBD team leads. SIBO treatment timed around IBD remission, never during an active flare.
]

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

  *Anyone with active IBD must coordinate this structural workup with their gastroenterology team.* SIBO treatment in active IBD can mask or worsen IBD flares depending on the choice.

  *Long-term prokinetic use* requires the same considerations as Protocol 2 — cardiac monitoring for low-dose erythromycin, LDN's opioid contraindication, prucalopride's cost.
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
// EPILOGUE — Managed, not cured (v2: was Pattern 10, demoted to closing essay)
// ============================================================

#begin-epilogue()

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
  brand_notes: "After the structured reintroduction phase has identified personal triggers, the diet stabilises on a personalised low-FODMAP-leaning pattern. Some patients re-test tolerance every 12–18 months because tolerance can shift; some patients lock in the diet permanently. There is no single 'correct' managed-not-cured diet, only the diet that works for the individual.",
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

== The composite — James, ten years in

James was fifty-three and had been treating SIBO since forty-three. By his own count: ten rounds of antimicrobials across several classes, two elemental diet courses, a biphasic herbal, a long stretch of high-dose sulfur, two motility workups, and a course of LDN that had been the single most helpful intervention. He had tried nearly everything in this atlas, some of it twice. He never reached what the literature calls durable remission. He reached, sometime around year seven, what he called *good-enough.*

The reframe took years. The early ones were spent chasing cure — each new protocol arriving with the implicit promise that *this one* would solve it. The middle ones were spent grieving its absence, the slow recognition that for his particular gut, durable remission was not coming. The later ones were spent building a system: he stopped reading new recovery stories around year six, stopped trying new protocols around year seven, and spent the last three stabilising what he had into something he could live with for the next thirty.

At year ten the system looked like this. A personalised low-FODMAP-leaning diet that excluded his own triggers — raw garlic, dried onion, certain stone fruits, fermented dairy, most legumes — while keeping foods most SIBO diets still restrict, because he had tested his own tolerance and found it wider than the guidelines assumed. Continuous LDN at 4.5 mg nightly, five years running, re-assessed every six months. A four-week Candibactin AR+BR pulse roughly once a year, triggered not by a breath test but by the bloating-and-afternoon-fatigue signal he had learned to read as the leading edge of a flare. A lifestyle layer — meal spacing, morning breathwork, an evening walk, sleep, structured stress management — none magic alone, cumulatively the difference between good-enough and not. And a clinician of six years who knew the whole picture and when to push versus step back.

What James asked, interviewed for this book, was that it not be written as a failure story. It is not. He has not been cured; he has built a sustainable life that includes the SIBO rather than excluding it. Some patients reach durable remission, some reach durable management, and the second are not lesser than the first. He preferred *managed, not cured* over *chronic* or *refractory SIBO* — the first describes a state, the second implies something is wrong with him rather than his gut. His last twelve months looked like the eleven before: a March flare the Candibactin pulse caught at week three, steady weeks in August, a hard September when his mother's health declined and his symptoms tracked the stress, a precautionary pulse in October. That is the shape of this path. Not a story arc — a rhythm.

== What the corpus tells us about this path

This is the quietest cluster in the corpus — not the dramatic recovery threads that top r/SIBO, but the long-term update posts from year three, year five, year eight, describing daily life when SIBO is the new normal. Three observations recur:

- *Stewardship, not treatment.* The shift from chasing cure to managing the condition is the central psychological move, usually grieved before it is accepted.
- *Individualisation matters.* The system is by definition personal — the diet, the pulse choice, the lifestyle layer that works are figured out by trial across years.
- *Long-term clinician relationships matter.* These patients almost always describe one clinician who has been with them for years, knows the picture, and has earned trust. That continuity is irreplaceable.

#research-box(accent: accents.sibo)[
  There is no peer-reviewed literature specifically supporting *managed-not-cured* as a treatment plan, because the literature studies *cure*. The absence is itself informative: the patients who do not reach cure are systematically under-represented in the clinical-trial population because they fall out of the study windows.

  *Pulsed antimicrobials for sustained management* is a clinician-consensus framework with limited RCT depth. The framework is consistent with infectious-disease principles for managing chronic colonisation states in other body systems.

  *LDN long-term* has accumulating safety data at low dose; chronic use over years appears well-tolerated in the patient populations where it is studied (multiple sclerosis, fibromyalgia, Crohn's).

  *Where the literature is thin:* essentially the entire chapter. The managed-not-cured path is the part of SIBO reality that the published literature is least equipped to address, because the published literature has different endpoints (cure rates, breath-test normalisation) than the lived experience of long-term management (quality of life, sustainable rhythm, identity).
]

#cautions-box[
  *The biggest risk here is the framing trap.* Patients who arrive at this path because they have tried every protocol and unlock without durable success can read the chapter as a verdict on themselves. It is not. The chapter exists because some patients are here, and pretending they should not be is dishonest.

  *Repeated pulsed antimicrobial use* over years has implications worth tracking — antibiotic resistance selection (for Rifaximin specifically), herbal-supplement long-term safety profiles (less well-characterised than RCT-validated drugs), and the practical cost-over-years adding up. Routine review with the clinician annually is reasonable.

  *This should be a destination, not a default.* If you have not tried the structural workup (Unlock U2), the autoimmunity workup (Protocol 5), or the diagnostic-correction workup (Unlock U1), do those first. The managed-not-cured path is for patients who have genuinely explored the cure-oriented options and arrived at management as the better answer for them.

  *The lifestyle layer is non-optional here.* Pulsed antimicrobials without the diet, prokinetic, and lifestyle layer rarely produce stable long-term management. The system is the whole stack.

  *Anyone considering the managed-not-cured framing should review it with their clinician* — not because permission is needed, but because the framing decision benefits from the clinician's perspective on whether further investigation is warranted before settling into management.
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
