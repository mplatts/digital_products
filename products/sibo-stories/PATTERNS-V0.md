# The SIBO Pattern Atlas — v0 protocol menu

> **Status: v2 restructure in flight (2026-05-25).** Restructured from the original v1 phenotype-organised 10-pattern outline into the v2 intervention-organised menu format defined in [`shared/FORMAT.md`](../../shared/FORMAT.md). Filename retained for git-history continuity; content is now a protocol-menu outline.
> Last updated: 2026-05-25

## Honest framing

This is **the ranked menu** for the SIBO Atlas — what the reader sees on page 5 when they open the book. Treatments to try, in order, followed by the unlocks (things to check when treatments keep failing).

Five treatment chapters + two unlock chapters + an epilogue. The number is determined by the toolkit, not a marketing target. SIBO has roughly five mechanistically-distinct treatment categories; force-fitting to ten produces the maintenance-overlap problem the v2 format exists to fix.

## Ordering = composite evidence weight

Per [`shared/FORMAT.md`](../../shared/FORMAT.md), treatments are ordered by `(corpus × 1.5) + rigour + research`, ties broken by corpus rating. Cost / Rx-required / barrier are surfaced as columns in the menu so the reader sees trade-offs but the *order* is evidence-led. The Decision page (book page 07) tells the reader when to skip ahead (e.g. "If Rx is genuinely blocked, start at #3 instead").

| # | Protocol | (corpus, rigour, research) | Composite | Cost | Rx? |
|---|---|---|---|---|---|
| 1 | Antimicrobial pathway (Rifaximin · Rifax+Neo · Herbal) | (5, 4, 5) | **16.5** | $$–$$$ | Mixed |
| 2 | The motility layer | (4, 3, 4) | **13** | $–$$$ | Mixed |
| 3 | High-Dose Sulfur (MSM/HDS) | (5, 4, 1) | **12.5** | $ | OTC |
| 4 | Elemental diet | (3, 4, 4) | **12.5** | $$$$ | Supervised |
| 5 | Treating the upstream autoimmune condition | (2, 3, 3) | **9** | $$ | Specialist |
| — | **Unlocks** (read these if treatments keep failing) | | | | |
| U1 | It wasn't SIBO (diagnostic redo) | (4, 3, 4) | n/a | $$ | Rx |
| U2 | Structural workup | (2, 3, 4) | n/a | $$ | Rx |

**Tiebreaker note:** Protocols 3 (MSM) and 4 (Elemental) both compute to 12.5. MSM ranks higher because its corpus rating (5) beats Elemental's (3). This is the deliberate design of the corpus×1.5 formula — the book's promise is "what patients are trying and what's helping them in the wild," and MSM has more documented adherents than elemental despite elemental's stronger RCT support. The Elemental chapter is explicitly higher-evidence in its research dimension; readers see this in the evidence dossier on page 1 of each chapter.

**Why autoimmune treatment is a protocol not an unlock:** treating Hashimoto's, scleroderma, or post-COVID autoimmunity *is* a treatment with real prescriptions (DMARDs, thyroid hormone, immunomodulators). It belongs in the menu, just with low corpus rating because the addressable population is narrower. Readers without an autoimmune diagnosis self-select out via the "Try if..." column.

---

## Chapter spec per protocol

Each chapter follows the v2 Protocol Chapter spec in [`shared/FORMAT.md`](../../shared/FORMAT.md). Recap of block order:

```
1. Title page                  rank + name + one-line
2. THE ACTIONABLE PAGE         dose / brand / generic / cost / where to get it
3. Evidence dossier            3-dot rating, transparent ranking basis
4. Why this works              mechanism, when it works, when it doesn't
5. The composite               2-page narrative
6. What "didn't work" looks like   signpost to next chapter
7. What the research says      3-6 papers, paraphrased
8. Cautions + interactions     interactions, contraindications
9. Questions for your doctor   5-8 open questions
10. Notes                      printable space
```

The actionable page (block 2) is the page-1 spread for each chapter. A reader who only skims gets the dose, brand, and cost they need.

---

## Protocol details (v0 — locked in Phase 4 from citations)

### Protocol 1 — Antimicrobial pathway

The merged chapter. Three protocol-detail blocks stacked on the actionable page:

**Block 1A — Rifaximin (first-line, H₂-dominant)**
- Dose: Rifaximin 550 mg three times daily for 14 days
- Brand: Xifaxan (Salix Pharmaceuticals)
- Generic: rifaximin is on-patent in the US (expensive); international generics exist
- Cost: ~$2,000 retail US (often <$200 with commercial insurance); ~$50–150 internationally
- Source: Pimentel et al. 2011 NEJM (TARGET 1/2 trials)

**Block 1B — Rifaximin + Neomycin (methane-dominant / IMO)**
- Dose: Rifaximin 550 mg TID + Neomycin 500 mg BID, both × 14 days
- Why combo: single-agent Rifaximin underperforms against methane-producing archaea; Neomycin adds anti-archaeal coverage
- Cost: + ~$50 for Neomycin
- Source: Pimentel IMO combination trials

**Block 1C — Herbal antimicrobials (antibiotic-averse, post-C-diff)**
- Dose: Candibactin AR + Candibactin BR (Metagenics), 2 capsules of each twice daily with meals, 4–8 weeks
- Alternative: Dysbiocide + FC-Cidal (Biotics Research)
- Cost: ~$120–160/month
- Generic active compounds: berberine, oregano oil, thyme oil, allicin
- Source: Chedid et al. 2014 (Global Advances in Health and Medicine) — head-to-head comparable normalisation to Rifaximin
- **Commercial disclosure:** Metagenics and Biotics Research supplements are sold via clinician referral with revenue share; the active compounds are available generically at lower cost.

**Composite narratives:** Anna (Rifaximin, female 30s, H₂-dominant) + Marcus (Rifax+Neo, male late-30s, methane after IBS-C misdiagnosis) + Hannah (Herbal, female 30s, prior C-diff drove antibiotic aversion). Three short narratives, one chapter.

**Common cautions:** Rifaximin generally well-tolerated. Neomycin has ototoxicity concerns at high cumulative dose. Herbal interactions: berberine + diabetic meds, oregano + anticoagulants, allicin + blood thinners. Pregnancy contraindication for Candibactin AR (thyme/oregano content).

---

### Protocol 2 — The motility layer

The new chapter that consolidates LDN, prokinetics, ginger+artichoke, and lifestyle work. **Most often the missing layer when first-round antimicrobials don't last.** Multiple protocol-detail blocks stacked from lowest-barrier to highest:

**Block 2A — Lifestyle (free, start here)**
- Meal spacing: 4–5 hours between meals, no grazing, allows MMC (migrating motor complex) sweeps
- Sleep prioritisation (MMC is largely nocturnal)
- Vagal tone practices: cold exposure, humming, gargling, deep breathing
- Source: Pimentel 2016 motility work + clinical consensus

**Block 2B — Ginger + artichoke (OTC, no prescription)**
- Substance: ginger root extract + artichoke leaf extract (often combined)
- Brand option: Motility Activator (Integrative Therapeutics) — practitioner-channel
- Generic option: any reputable ginger root extract + artichoke leaf extract supplement
- Dose: typically 1 capsule before meals 2–3× daily
- Cost: ~$20–40/month
- Source: Lazzini et al. studies on gastric emptying — *citation specifics TBC in Phase 4 literature pass*
- **Commercial disclosure:** practitioner-channel product where applicable; generic equivalents work the same.

**Block 2C — Low-dose erythromycin (Rx)**
- Dose: ~50 mg at bedtime
- Mechanism: motilin agonist; subtherapeutic dose for prokinetic effect, below antimicrobial threshold
- Cost: generic, <$20/month
- Cautions: macrolide antibiotic; QT prolongation concerns in cardiac patients

**Block 2D — Prucalopride (Rx, newer)**
- Dose: 1–2 mg daily
- Mechanism: 5-HT4 agonist
- Cost: ~$200–400/month (no generic in many markets)
- Newer agent; cleaner side-effect profile than erythromycin for long-term use

**Block 2E — Low-dose naltrexone (LDN, Rx compounded)**
- Dose: 1.5 mg titrated to 4.5 mg nightly over 2–4 weeks
- Compounded — requires a pharmacy with documented LDN experience
- Mechanism: anti-inflammatory at low dose + prokinetic effect + autoimmune modulation
- Cost: ~$40–80/month at most compounding pharmacies
- Contraindicated on opioid analgesics. Vivid dreams during titration common but transient.

**Composite narrative:** Priya (the relapse-survivor; gastric emptying scan revealed mild gastroparesis; added motility layer from day 1 of round two). Story arc: why round one didn't last → the motility unlock → trying ginger first, then escalating to LDN when ginger wasn't enough.

**This chapter's job:** make the reader understand that maintenance isn't optional. Single-protocol kill phases without a motility layer relapse 60–80% within 6 months. This is the layer most patients skip and it's the most-cited reason for failure.

---

### Protocol 3 — High-Dose Sulfur (MSM/HDS)

Standalone chapter (corpus tiebreaker over Elemental).

**Actionable page:**
- Substance: methylsulfonylmethane (MSM), powder form
- Target dose: 30 g daily
- Titration: start at "a pinch" to ½ tsp (1.25 g) daily; increase by ½ tsp every 3–7 days; once at 10 g, ramp faster; 3–6 weeks to reach target
- Duration at target: 8 weeks; total protocol ~11–14 weeks
- Co-factors: molybdenum + selenium (standard supplement doses)
- Paired dietary support: gentle soft-food diet initially; gradual expansion to whole-food sulfur sources
- Branded option: GI Janel One Powder (~$60/month)
- Generic option: food-grade MSM (NOW Foods, Bulk Supplements) + standalone molybdenum + selenium — full protocol ~$50–80 USD
- Source: Dr. Kathleen Janel, ND — [gijanel.com](https://gijanel.com/sulfur-deficiency-and-your-microbiome-health/)
- **Commercial disclosure:** Dr. Janel sells the branded supplement her protocol is built around; generic MSM at the same dose with separate co-factors works identically.

**Evidence honesty:** corpus 5 (substantial r/SIBO adherent base, 15+ threads with multi-month update series), rigour 4 (independent update threads at 1mo/3mo/6mo/10mo intervals), research 1 (no RCT at this dose; MSM has osteoarthritis trials at 1.5–6 g/day but nothing at 30 g for SIBO). The chapter is honest about the evidence gap.

**Composite narrative:** Jen (female late-20s, H₂S-dominant, found GI Janel at 2am after three failed Rifaximin rounds). The titration ramp + the "sulfur intolerance" wall + breaking through.

---

### Protocol 4 — Elemental diet

Standalone chapter.

**Actionable page:**
- Protocol: Vivonex Plus, Physician's Elemental Diet (Integrative Therapeutics), or homemade per published recipe
- Sole nutrition for 14–21 days
- Cost: ~$1,000–1,500 USD total for prescription formulas; ~$300–500 homemade
- **Medical supervision required** for electrolyte monitoring + refeeding-syndrome prevention
- Source: Pimentel et al. 2004 — 80% breath-test normalisation in the original trial
- Followed by structured reintroduction over 4–8 weeks (Siebecker biphasic refeeding chart is one published approach)

**Evidence honesty:** corpus 3 (fewer patients actually complete elemental; the day-7 wall is real), rigour 4 (when stories exist they're well-documented because the protocol is intense), research 4 (Pimentel 2004 is small but methodologically clean; some follow-on observational data).

**Composite narrative:** David (male 40s, refractory after three antimicrobial rounds; medically supervised; the day-7 wall as central beat).

**Cautions:** refeeding syndrome (sudden drop in phosphorus, magnesium, potassium) is the headline risk. Electrolyte checks at days 7 and 14. Palatability-driven dropout is the most common failure mode. Contraindicated in pregnancy, severe kidney impairment, eating-disorder history, type-1 diabetes without endocrinology supervision, current chemotherapy.

---

### Protocol 5 — Treating the upstream autoimmune condition

Standalone chapter for patients with diagnosed (or suspected) autoimmune drivers.

**Actionable page (treatment depends on the upstream diagnosis):**
- Hashimoto's → thyroid hormone replacement (levothyroxine ± T3) + slow ramp on prokinetic
- Scleroderma → DMARDs per rheumatology + permanent prokinetic + cycled antimicrobial
- Autoimmune gastritis → B12 + iron repletion + immunomodulator per gastroenterology
- Post-COVID autoimmune motility → emerging; often managed with LDN + lifestyle + symptom-directed
- LDN as a shared bridge across these (1.5 → 4.5 mg titrated, compounded)
- Source: scleroderma-GI literature (Marie et al., Vergne-Salle et al.) + post-infectious autoimmunity (Pimentel anti-CdtB)

**Evidence honesty:** corpus 2 (smaller addressable population), rigour 3, research 3 (strong in rheumatology literature; SIBO-specific arm moderate).

**Composite narrative:** Rachel (female 30s, Hashimoto's + post-COVID flare; LDN bridge; specialist coordination as the unlock).

**Cautions:** active autoimmune flares require the specialist team's lead, not the GI team's. Specialist coordination is non-optional. LDN contraindicated on opioid analgesics.

---

### Unlock U1 — It wasn't SIBO (diagnostic correction)

Short chapter (4–5 pages). Not a treatment — a "before you try another protocol, check this" unlock.

**Actionable page:**
- IBS-Smart panel — anti-vinculin + anti-CdtB antibodies; identifies post-infectious autoimmune driver
- Full thyroid panel — TSH + free T3 + free T4 + reverse T3 + TPO + thyroglobulin antibodies (TSH-only screens miss Hashimoto's and conversion issues)
- Gastric emptying scintigraphy OR SmartPill — identifies gastroparesis or colonic inertia
- IBD workup if symptoms suggest (calprotectin, colonoscopy)

**Composite narrative:** Sarah (female 30s, three failed Rifaximin rounds, turned out to have post-infectious IBS via IBS-Smart anti-vinculin+).

**Why this is an unlock:** the patient who reads this chapter discovers their treatment isn't working because the diagnosis is incomplete or wrong. Result is re-routing to a different chapter (or a different book entirely).

---

### Unlock U2 — Structural workup

Short chapter (4–5 pages). Not a treatment — a "if treatments keep failing, image" unlock.

**Actionable page:**
- Abdominal CT or MRI for adhesions
- Gastric emptying scintigraphy for gastroparesis
- Small-bowel follow-through for blind-loop anatomy
- Surgical history matters: c-section, appendectomy, gallbladder removal, hernia repair, bariatric surgery
- Treatment is finding-specific: adhesions → visceral physical therapy (Barral Institute trained practitioner); gastroparesis → permanent prokinetic; post-bariatric → cycling antimicrobial + bariatric team co-management

**Composite narrative:** Tara (female 40s, prior c-section + appendectomy → adhesions on CT).

---

## Epilogue — Managed, not cured

4–6 page closing essay (not its own chapter in the menu).

For readers who exhaust the menu and don't reach durable remission. Reframe: sustainable management as the goal. Personalised diet + 1–2 pulsed antimicrobial rounds per year + continuous motility layer + ongoing clinician relationship. The "managed not cured" framing is the destination chapter; James's composite narrative anchors it.

**Why demoted from a standalone protocol:** in the v2 frame, "managed not cured" isn't a thing the reader *tries* — it's the *outcome state* for some readers. Belongs at the book's close as framing, not in the menu as a competing intervention.

---

## Explicitly NOT in this menu (and why)

Carried forward from v1 list, unchanged:

- **Specific supplement brand protocols** as their own chapters (e.g. a chapter on Atrantil) — these belong *within* the antimicrobial chapter, not as standalone menu items.
- **Carnivore diet, extended fasting, keto-for-SIBO** — fringe protocols without research support.
- **Coffee enemas, chlorine dioxide / MMS, urine therapy** — pseudoscience cluster, excluded per [COMPLIANCE.md](./COMPLIANCE.md).
- **"Just take probiotics"** — contested in SIBO literature; appears within the herbal/biphasic sub-block as part of reinoculation, not its own chapter.
- **MCAS / histamine intolerance** — real overlap, different condition; distracts from core scope.

---

## Change log

**2026-05-25 — v2 restructure.** Converted 10-pattern phenotype-organised outline to 5-treatment + 2-unlock intervention-organised menu. Trigger: chapter review surfaced maintenance-tool overlap (LDN, prokinetics, low-FODMAP) across multiple phenotype chapters — the v2 format eliminates this by giving each tool one home chapter. See [`shared/FORMAT.md`](../../shared/FORMAT.md) v1 → v2 versioning note for the full reasoning.

Specifically:
- **Old Patterns 1 + 2 + 5 (antibiotic / methane / herbal) merged** into new Protocol 1 (Antimicrobial pathway) as three sub-options within one chapter.
- **Old Pattern 3 (relapse-survivor)** absorbed into new Protocol 2 (Motility layer); the "what to do on round two" content becomes the chapter's narrative spine, with the motility-layer protocol blocks (ginger+artichoke, lifestyle, erythromycin, prucalopride, LDN) as the actionable content.
- **Old Pattern 9 (MSM)** retained as Protocol 3 (corpus tiebreaker).
- **Old Pattern 4 (Elemental)** retained as Protocol 4.
- **Old Pattern 8 (Autoimmune)** retained as Protocol 5.
- **Old Pattern 6 (Diagnostic correction)** demoted to Unlock U1 — it's not a treatment, it's a "check this before trying more treatments."
- **Old Pattern 7 (Structural)** demoted to Unlock U2 — same reasoning.
- **Old Pattern 10 (Managed not cured)** demoted to Epilogue — not an intervention but an outcome-state framing.
- **Ginger + artichoke added** as the OTC option in the motility layer (Matt's catch — OTC prokinetic options are real and under-represented in the v1 outline).

**2026-05-24 (second update):** composite formula recalibrated from `corpus + rigour + (research × 2)` to `(corpus × 1.5) + rigour + research`. MSM rigour bumped 3 → 4 based on r/SIBO multi-month update threads. Pseudoscience exclusion moved to COMPLIANCE.md level.

**2026-05-24 (first update):** v0 Pattern 9 (Lifestyle / maintenance) folded into Pattern 1 maintenance step + Pattern 10. Replaced with High Dose Sulfur (MSM/HDS) confirmed via r/SIBO Reddit search.

---

## What needs to happen next

- [ ] Phase 4 literature pass — lock citations for each new protocol chapter
- [ ] Rewrite preview.typ to the new chapter order (currently has 10 v1 chapters in old order; needs merge of P1+P2+P7 into new Ch1; build new Ch2 motility-layer from P6 + scattered content; demote P10 to epilogue)
- [ ] Build the Menu page + Decision page (new front-of-book content per FORMAT.md v2)
- [ ] Re-design the "What didn't work looks like" block per chapter (new in v2; doesn't exist in current chapters)
- [ ] Regenerate posters: scrap pattern-02 + pattern-06 + pattern-10 PNGs; create a new Antimicrobial pathway poster (or 3 sub-posters within); create a new Motility layer poster
- [ ] Update working titles list below

## Working titles for the new chapters

1. *Antimicrobial pathway* — Rifaximin, methane combination, herbal alternative
2. *The motility layer* — what was missing from round one
3. *High-Dose Sulfur* — when sulfur is the lever
4. *The elemental diet* — when antimicrobials aren't enough
5. *Treating the upstream* — when SIBO is downstream of autoimmunity
6. *Unlock — It wasn't SIBO* — when the diagnosis is the problem
7. *Unlock — Structural workup* — when imaging matters

Epilogue: *Managed, not cured*

Rename freely; these are placeholders.
