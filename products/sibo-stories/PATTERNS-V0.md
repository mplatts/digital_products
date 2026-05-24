# The SIBO Pattern Atlas — v0 pattern outline

> **Status: DRAFT for iteration.** This is the v0 outline I'm starting from. It must be validated against the [research workflow](../../shared/RESEARCH-WORKFLOW.md) — Phase 1 landscape (done, see [LANDSCAPE.md](research/LANDSCAPE.md)), Phase 2 source-note collection, Phase 3 pattern detection — before chapters get written. Expect the final list to shift by ~2 patterns after real source-note clustering.
> Last updated: 2026-05-24

## Honest framing

These ten patterns are drawn from what's well-recognised in the SIBO recovery community + the peer-reviewed literature, **not from a structured analysis of source notes yet**. They're a starting point for the research workflow, not a finished outline.

What that means practically:
- Patterns with strong literature support (1, 2, 4, 6) are unlikely to change much.
- Patterns rooted more in practitioner consensus than peer-review (9) might get reframed.
- Patterns that emerge strongly from real source notes (we'll learn in Phase 3) might displace one or more of these.
- The "honest" patterns (10) might get cut, expanded, or split — depends on whether the source corpus supports them.

The book's marketing promise is *"ten paths to SIBO recovery, ranked by what's actually working."* This outline is what's plausible *before* the reading. The reading will refine it — both the patterns themselves and their ranking.

## Ordering = evidence weight (locked in Phase 3)

Per the [Pattern Atlas format spec](../../shared/FORMAT.md), patterns are ordered in the book by **composite evidence weight** = `(corpus × 1.5) + rigour + research`. Ties broken by corpus rating. The reader's first question is *"which of these is most likely to help me?"* — ordering by weight answers that on the table of contents.

The numbers below are **v0 estimates** of each dimension, based on my prior knowledge of the SIBO literature and community before reading the source-notes corpus + initial r/SIBO search. In Phase 3, the corpus + rigour ratings get locked from actual data (story counts × story-quality scores); research ratings get locked from the citations work in Phase 4. The final ordering comes from those final weights.

Each pattern below has a **tentative composite** in parentheses. The book's chapter order will follow these (or their post-Phase-3 revisions) descending.

| v0 # | Pattern | Tentative (corpus, rigour, research) | Composite |
|---|---|---|---|
| 1 | Antibiotic-then-maintenance (H₂-dominant) | (5, 4, 5) | **16.5** |
| 2 | Methane-dominant (IMO) combination | (4, 4, 4) | **14** |
| 6 | Diagnostic correction ("wasn't actually SIBO") | (4, 3, 4) | **13** |
| 9 | High Dose Sulfur (MSM/HDS) | (5, 4, 1) | **12.5** |
| 4 | Elemental diet | (3, 4, 4) | **12.5** |
| 3 | Relapse-survivor / root-cause work | (4, 3, 3) | **12** |
| 5 | Herbal-only / biphasic | (4, 3, 3) | **12** |
| 7 | Structural / post-surgical | (2, 3, 4) | **10** |
| 8 | Autoimmune-driven | (2, 3, 3) | **9** |
| 10 | Managed, not cured | (3, 2, 1) | **7.5** |

**Anticipated final ordering** (subject to Phase 3 revision): 1 → 2 → 6 → **9 → 4** → 3 → 5 → 7 → 8 → 10. MSM/HDS at chapter slot 4, ahead of Elemental Diet (corpus tiebreaker).

**Change log (2026-05-24, second update):**
1. **Composite formula recalibrated** from `corpus + rigour + (research × 2)` to `(corpus × 1.5) + rigour + research`. Ties now broken by corpus rating. Reasoning: the original 2× research weighting was a defensive choice against ranking pseudoscience high, but it under-weighted the corpus signal that the book's actual premise rests on. Pseudoscience exclusion is now handled separately at the COMPLIANCE.md level, so the formula can serve its actual purpose: surfacing what patients try and what's working.
2. **MSM/HDS rigour bumped 3 → 4.** The Reddit MSM threads include multi-month independent update series (1mo, 2mo, 3mo, 4mo, 10mo updates from the same authors documenting dose, side effects, timeline, co-factor changes). That is more rigorous documentation than most patient-forum recovery posts. Bump is defensible.
3. **Result:** MSM moves from chapter slot 9 to slot 4 — directly behind Diagnostic correction, ahead of Elemental Diet on the corpus tiebreaker.

**Change log (2026-05-24, first update):** v0 Pattern 9 (Lifestyle / maintenance) dropped from the standalone list and folded into Pattern 1's maintenance step + Pattern 10's chronic-management framing. Replaced with **High Dose Sulfur (MSM/HDS)** — confirmed via r/SIBO Reddit search as having a substantial independent adherent base (15+ high-engagement MSM-specific threads on r/SIBO alone, multiple multi-month update series from independent users). Originating practitioner: Dr. Kathleen Janel, ND. See [pattern detail below](#pattern-9--high-dose-sulfur-msmhds-new-2026-05-24).

## Protocol stubs per pattern (locked in Phase 4)

Each pattern chapter needs **exact protocol-detail blocks**: drug/supplement, dose, frequency, duration, form, brand, cost, source. Abstract pattern names ("antimicrobial then maintenance") are not useful to readers; the specifics are. See [`shared/FORMAT.md`](../../shared/FORMAT.md) block 3a and [`shared/template.typ`](../../shared/template.typ) `protocol-detail()`.

What follows is the **v0 protocol skeleton** — what I know now from prior knowledge of the SIBO literature. Each entry needs source-note verification in Phase 4. Numbers may shift.

### Pattern 1 — Antibiotic then maintenance (H₂-dominant)
- **Kill phase:** Rifaximin (Xifaxan) 550 mg TID × 14 days. Source: Pimentel 2011 NEJM.
- **Diet phase:** Low-FODMAP elimination 6–8 weeks, then 8–12 weeks structured reintroduction (3 days per food group). Source: Monash University Low FODMAP Diet research.
- **Maintenance:** prokinetic — prucalopride 1 mg nightly OR low-dose erythromycin 50 mg nightly OR LDN 2.5–4.5 mg nightly. Ongoing. Source: Pimentel 2016 motility work + clinician consensus (Siebecker, Jacobi).

### Pattern 2 — Methane-dominant (IMO)
- **Kill phase:** Rifaximin 550 mg TID + Neomycin 500 mg BID, both × 14 days. Source: Pimentel IMO trials.
- **Alternative kill:** Rifaximin 550 mg TID + Allimax (stabilised allicin) 450 mg TID × 4 weeks. Source: Chedid 2014.
- **Maintenance:** LDN preferred (anti-archaeal effect at low dose). 2.5–4.5 mg nightly.

### Pattern 3 — Elemental diet
- **Protocol:** Vivonex Plus, Physician's Elemental Diet (Integrative Therapeutics), or homemade per recipe. Sole nutrition for 14–21 days. ~$1,000–$1,500 USD total.
- **Required supervision:** clinician oversight for electrolytes, refeeding risk. Not a self-administered protocol.
- **Source:** Pimentel 2004 (~80% breath test normalisation).

### Pattern 4 — It wasn't SIBO (or it wasn't only SIBO)
- **Diagnostic re-testing:** IBS-Smart panel (anti-vinculin / anti-CdtB antibodies), full thyroid panel including TPO antibodies + reverse T3, motility studies, ileocecal valve imaging where indicated.
- **Cost:** $200–$800 USD depending on tests pursued.
- **Source:** Pimentel anti-vinculin work + thyroid-GI literature.
- **No single treatment protocol** — varies by what the actual diagnosis turns out to be.

### Pattern 5 — The relapse-survivor path
- **Pre-second-round workup:** motility study, anatomical imaging where indicated, vagal-tone assessment, food-log review.
- **Second-round protocol:** typically alternates antimicrobial class (Rifaximin → herbal, or vice versa) + adds prokinetic from day 1 + targets the cause-specific finding.

### Pattern 6 — Herbal, biphasic
- **Kill phase option A:** Candibactin AR + Candibactin BR (Metagenics). 2 caps each, twice daily with meals, 4–8 weeks. ~$120–$160/month combined. Source: Chedid 2014.
- **Kill phase option B:** Dysbiocide + FC-Cidal (Biotics Research). Similar dosing.
- **Reinoculation phase:** low-FODMAP-tolerant probiotics + structured diet, 4–8 weeks.
- *(High Dose Sulfur / MSM moved to its own pattern slot as Pattern 9 — see below.)*

### Pattern 7 — When the structure is the cause
- **Workup:** abdominal imaging, motility studies, gastric emptying scan, ICV imaging where indicated.
- **Treatment varies by finding:** adhesions may need surgical review; gastroparesis is managed; post-bariatric anatomy may need long-term protocol cycling.

### Pattern 8 — When autoimmunity is the driver
- **Coordinated care:** rheumatologist (scleroderma), endocrinologist (Hashimoto's, autoimmune gastritis), GI working together.
- **Common shared layer:** LDN 1.5–4.5 mg nightly (anti-inflammatory + prokinetic). Source: scleroderma-GI literature + post-infectious autoimmunity literature.

### Pattern 9 — High Dose Sulfur (MSM/HDS)
- **Substance:** Methylsulfonylmethane (MSM), powder form.
- **Target dose:** 30 g daily.
- **Titration:** start at "a pinch" to ½ tsp (1.25 g) daily. Increase by ½ tsp every 3–7 days. Once at 10 g, ramp faster (rate unspecified). 3–6 weeks to reach target.
- **Duration at target:** 8 weeks. Total protocol ~11–14 weeks including titration.
- **Administration:** dissolved in juice, taken at or between meals, all at once or divided through the day.
- **Co-factors:** molybdenum + selenium (standard supplement doses).
- **Paired dietary support:** gentle soft-food diet initially, gradual expansion to whole-food sulfur sources (cruciferous vegetables, alliums).
- **Branded option:** GI Janel One Powder — Dr. Kathleen Janel's branded formulation, pre-blended with co-factors.
- **Generic option:** food-grade MSM from any reputable supplement brand (NOW Foods, Bulk Supplements, Pure Encapsulations) + standalone molybdenum + standalone selenium. Full 11–14 week generic protocol cost: ~$50–80 USD.
- **Source:** Dr. Kathleen Janel, ND — [gijanel.com](https://gijanel.com/sulfur-deficiency-and-your-microbiome-health/). No peer-reviewed RCT at this dose. Substantial r/SIBO adherent base with multi-month independent update threads. Full source-note at `research/source-notes/blog-gijanel-sulfur-deficiency.md` (gitignored).
- **Commercial disclosure required** in the chapter: Dr. Janel sells the branded supplement her protocol is built around. Per [`shared/FORMAT.md`](../../shared/FORMAT.md) practitioner-brand protocol rule.

*Note: the previous v0 Pattern 9 (Lifestyle / maintenance) has been folded into Pattern 1's maintenance step (meal spacing + vagal tone for MMC support) and Pattern 10's chronic-management section (lifestyle layer for long-term management).*

### Pattern 10 — Managed, not cured
- **Modified diet long-term:** modified low-FODMAP with personal tolerance map, periodic reintroduction attempts.
- **Pulsed herbals:** 1–2× per year, when symptoms creep up.
- **Lifestyle layer + ongoing clinician relationship.**
- **No single named protocol** — by definition this pattern is "find what works for you and sustain it." Honest framing.

---

## The ten patterns (working list)

### Pattern 1 — Antibiotic-then-maintenance (hydrogen-dominant)

**One-line:** First-line Rifaximin protocol followed by dietary reintroduction and prokinetic maintenance. The "textbook" path most people encounter first.

**Fits:** First-time positive hydrogen-dominant breath test, no prior treatment, willing to use prescription antibiotics.

**Components:** Rifaximin 550mg TID for 14 days (the published Pimentel protocol) + low-FODMAP transition + slow reintroduction + prokinetic for migrating-motor-complex support.

**Literature basis (strong):**
- Pimentel et al. 2011 NEJM (Rifaximin foundational trial)
- Pimentel et al. 2016 on motility / prokinetics
- Multiple follow-on RCTs and observational reports on relapse rates

**Key risk:** Relapse within 3–6 months without a maintenance plan. Patients leave the gastro's office with a prescription and no path after the bottle ends.

**Confidence: HIGH** — this is the standard-of-care path; well-documented.

---

### Pattern 2 — Methane-dominant (IMO) combination protocol

**One-line:** Rifaximin combined with Neomycin (or allicin as alternative) for methane-dominant SIBO, where single-agent treatment is documented to underperform.

**Fits:** Methane-dominant breath test (≥10ppm or per protocol thresholds), constipation-dominant presentation, often slower-onset SIBO/IMO.

**Components:** Rifaximin + Neomycin combination (Pimentel-published protocol) OR Rifaximin + allicin (alternative for patients avoiding second antibiotic). 14-day course typical.

**Literature basis (strong):**
- Pimentel et al. work on IMO and methane-archaeal overgrowth
- Chedid et al. 2014 on herbal alternatives (allicin)
- IMO subtype-specific guidelines emerging in recent reviews

**Key risk:** Methane-dominant cases are harder to clear and more prone to relapse. Neomycin has its own resistance and ototoxicity concerns at high doses.

**Confidence: HIGH** — distinct enough from Pattern 1 to warrant its own chapter; recognised in clinical guidelines.

---

### Pattern 3 — The relapse-survivor path (root-cause work)

**One-line:** First round of treatment worked, then it didn't. Second round focuses on *why* the SIBO came back — motility, structure, stress, vagal tone — before repeating the kill phase.

**Fits:** Post-treatment relapsers, especially those for whom multiple rounds of antimicrobials have failed.

**Components:** Underlying-cause investigation (gastroparesis testing, ileocecal valve dysfunction, adhesions, stress / vagal assessment), then a second targeted intervention paired with cause-directed work.

**Literature basis (mixed):**
- Pimentel and others on motility as the underlying driver
- Siebecker's "Underlying Causes" framework (practitioner consensus, less peer-reviewed)
- Emerging research on vagal tone, anti-vinculin antibodies

**Key risk:** Patients spiralling into expensive testing without a clear hypothesis. Some "underlying causes" cited in alt-health spaces aren't evidence-based.

**Confidence: MEDIUM-HIGH** — the pattern is real; the cause taxonomy needs careful framing.

---

### Pattern 4 — The elemental diet path

**One-line:** 2–3 weeks of medically-supervised elemental formula. High effectiveness in studies, hard to actually do.

**Fits:** Severe SIBO, antibiotic-resistant or antibiotic-averse, relapse history, willing to undertake a difficult protocol with clinician oversight.

**Components:** Physician's Elemental Diet, Vivonex Plus, or homemade equivalent for 14–21 days. Strict — no other food. Medical supervision *required*.

**Literature basis (strong but narrow):**
- Pimentel et al. 2004 reported breath-test normalisation in ~80% of subjects
- Limited follow-up data on relapse rates after elemental alone
- Generally considered second-line or last-resort

**Key risk:** **REFEEDING SYNDROME, ELECTROLYTE IMBALANCE.** Not safe to undertake without medical supervision. Palatability is genuinely awful — high dropout rate. Cost is substantial ($500–$1500 for the prescription formulas).

**Confidence: HIGH on the protocol, MEDIUM on the realistic outcomes** — the studies are small and the real-world adherence is poor.

---

### Pattern 5 — The herbal-only / biphasic path

**One-line:** Herbal antimicrobial protocols instead of antibiotics. Two-phase structure (kill phase → reinoculation/repair phase) common in practitioner protocols.

**Fits:** Patients who can't or won't use prescription antibiotics, post-antibiotic relapsers wanting to switch approach, patients with practitioner-led care (functional medicine, naturopathic).

**Components:** Candibactin AR + BR (Metagenics), Dysbiocide + FC-Cidal (Biotics), or comparable. 4–8 week kill phase. Optional reinoculation phase with low-FODMAP-tolerant probiotics + diet work.

**Literature basis (moderate, growing):**
- Chedid et al. 2014 head-to-head with Rifaximin — comparable efficacy in their study
- Practitioner consensus around biphasic structure
- Less RCT data than the antibiotic path

**Key risk:** Several herbs have significant medication interactions (berberine + diabetic meds, oregano oil + anticoagulants, allicin + blood thinners). Some practitioner protocols layer 5–10 supplements with thin evidence.

**Confidence: MEDIUM-HIGH** — the path is well-trodden; the strict evidence base is thinner than antibiotics.

---

### Pattern 6 — The diagnostic correction path ("it was actually X")

**One-line:** "SIBO" treatment failed because the diagnosis was incomplete — patient actually has post-infectious IBS, methane-IMO mis-classified as hydrogen, or another condition entirely.

**Fits:** Patients whose treatment didn't work despite following protocols; patients with conflicting test results; patients whose "SIBO" history is years old without confirmation.

**Components:** Re-testing (breath test interpretation, anti-vinculin / anti-CdtB antibody testing for post-infectious IBS, motility testing, IBS-Smart panel), then re-routing to the actual indicated path.

**Literature basis (strong):**
- Pimentel et al. on anti-vinculin / IBS-Smart
- Multiple papers on breath test interpretation thresholds and pitfalls
- Recent reviews on the SIBO–IBS overlap

**Key risk:** Diagnostic over-testing — patients (and some practitioners) collect tests faster than they integrate them. Some private tests have unclear validation.

**Confidence: HIGH** — this is increasingly recognised as a real pattern; the "every refractory SIBO case might not be SIBO" message has been gaining traction in clinical talks.

---

### Pattern 7 — The structural / post-surgical path

**One-line:** SIBO secondary to anatomical factors — adhesions, gastroparesis, blind-loop syndrome, post-bariatric anatomy, ileocecal valve dysfunction. Treatment without addressing structure tends to recur.

**Fits:** Post-abdominal-surgery SIBO, post-bariatric, post-gallbladder, IBD-related, diabetic gastroparesis.

**Components:** Imaging (when appropriate), motility studies, sometimes surgical or interventional review. Antimicrobial treatment paired with motility support; in some cases structural correction is the only durable answer.

**Literature basis (moderate-strong):**
- Multiple papers on post-bariatric SIBO incidence
- Established research on gastroparesis–SIBO overlap
- Less consolidated review on adhesions, but clinical recognition is solid

**Key risk:** Patients in this pattern have often been mis-treated for years as if their SIBO were idiopathic. The honest framing: not all SIBO is reversible with antibiotics alone.

**Confidence: HIGH on the pattern existing, MEDIUM on what to say about non-surgical management** — needs careful framing about what's realistic.

---

### Pattern 8 — The autoimmune-driven path

**One-line:** SIBO secondary to autoimmunity — scleroderma's GI dysmotility, Hashimoto's, autoimmune gastritis, post-COVID autoimmune flare. Treating SIBO without addressing the underlying immune dysfunction = perpetual relapse.

**Fits:** Patients with known autoimmune diagnoses + recurring SIBO; long-COVID GI presentations; women with multiple "mystery" diagnoses (this demographic is over-represented in autoimmune-driven SIBO).

**Components:** Coordination with the autoimmune-managing specialist (rheumatologist, endocrinologist); SIBO treatment timed around immune flares; sometimes immunomodulators alongside antimicrobials.

**Literature basis (moderate):**
- Scleroderma-SIBO well-documented in rheumatology literature
- Post-infectious autoimmunity (Pimentel's anti-CdtB work) → bridge to Pattern 6
- Growing post-COVID GI literature

**Key risk:** Crossing specialties is logistically hard for patients. This pattern often requires *both* a GI and another specialist working together, which doesn't happen by default.

**Confidence: MEDIUM-HIGH** — real pattern, evidence base is scattered across specialties.

---

### Pattern 9 — High Dose Sulfur (MSM/HDS) [new 2026-05-24]

**One-line:** A naturopathic protocol using oral MSM (methylsulfonylmethane) powder at ~30 g daily for 8 weeks after titration. Credited by a substantial independent adherent base on r/SIBO, particularly for hydrogen-sulfide-dominant SIBO and treatment-refractory cases.

**Fits:** Patients who have tried antimicrobial paths without lasting success; hydrogen-sulfide-dominant breath-test patterns (the H₂S subtype); people seeking a non-antibiotic protocol with a documented adherent community.

**Components:** see protocol stub below. MSM powder titrated up to 30 g/day, held for 8 weeks. Molybdenum + selenium co-factors. Soft-food diet initially.

**Literature basis (weak — that's the honest framing):**
- **Originator:** Dr. Kathleen Janel, ND, who has published her HDS protocol at gijanel.com and claims 25+ years of clinical use.
- **MSM has some peer-reviewed research** for osteoarthritis, joint health, and exercise recovery — generally at doses of 1.5–6 g/day.
- **No RCTs at 30 g/day** for SIBO or any other gut condition. The dose is ~10–30× the supplement-label range.
- **Mechanism claims** (sulfur as antimicrobial / antifungal, gut barrier support, sulfur deficiency contributing to H₂S overgrowth) are not validated in controlled studies.
- **The case for inclusion** rests on: Dr. Janel's clinical experience, a substantial Reddit adherent base with multi-month independent update threads (the seminal r/SIBO post from 2020 has spawned ongoing community discussion), and the fact that several adherents specifically credit it for hydrogen-sulfide presentations where standard antimicrobial paths are weaker.

**Key risk:** High-dose sulfur intake is well outside standard supplement dosing. Side-effect profile (per Dr. Janel and the Reddit threads): headaches, flushing, nausea, fatigue (transient "sulfur intolerance"), Herxheimer reaction. Possible interactions with anticoagulants. Pregnancy contraindication for high-dose supplements. **No safety data from controlled trials at this dose.**

**Confidence: MEDIUM on the pattern existing in the corpus (the Reddit adherent base is real); LOW on clinical validation (no peer-reviewed support at this dose).** The chapter must be honest about both. Reader gets the protocol details + the evidence-gap framing + the commercial-disclosure (Dr. Janel sells GI Janel One Powder, her own MSM formulation) + the generic-equivalent option.

---

### Pattern 10 — The "managed, not cured" path

**One-line:** Some people don't reach durable remission. Sustainable management — modified diet long-term + periodic herbal pulses + lifestyle layer — becomes the goal rather than eradication.

**Fits:** Multi-protocol relapsers; structural underlying causes that can't be corrected; patients with multiple comorbid conditions; patients prioritising function over "cure."

**Components:** Modified low-FODMAP long-term (with periodic reintroduction attempts), pulsed herbal antimicrobials, careful supplement strategy, ongoing relationship with an informed clinician.

**Literature basis (limited; framing-driven):**
- No clean peer-reviewed support for "managed not cured" as a protocol — it's an honest framing the brand chooses to include
- Pimentel and others have acknowledged in recent talks that not everyone achieves durable remission
- Patient-community wisdom strongly recognises this reality

**Key risk:** This chapter could read as defeatist if poorly framed. Alternative risk: framing too positively misleads readers who'd benefit from continued aggressive treatment.

**Confidence: LOW on protocol, HIGH on honesty.** This pattern earns its place because the book's brand promise is *honest synthesis,* and pretending everyone recovers fully would be dishonest. The question is whether 1 in 10 source notes supports including this as a distinct chapter, or whether it should be folded into Pattern 3 (relapse-survivors).

---

## Explicitly NOT in this list (and why)

- **Specific supplement brand protocols** (e.g. a chapter on Candibactin AR/BR specifically) — these belong *within* patterns 1, 2, or 5, not as patterns themselves. Naming brand-protocol chapters reads as endorsement.
- **Carnivore diet, extended fasting, keto-for-SIBO** — fringe protocols without research support. Excluded unless the literature shifts.
- **Coffee enemas, chlorine dioxide / MMS, urine therapy** — pseudoscience cluster, explicitly excluded per [COMPLIANCE.md](./COMPLIANCE.md).
- **"Just take probiotics"** — contested in SIBO literature (some strains worsen symptoms in some patients). Discussed within patterns 5 and 9 with appropriate caution; not its own pattern.
- **MAST cell / histamine intolerance overlap** — real overlap, but a different condition; risks distracting the book from its core scope.

---

## What needs to happen next to lock this list

Following the [research workflow](../../shared/RESEARCH-WORKFLOW.md):

- [ ] **Phase 1 landscape survey** — use Perplexity to validate the pattern names against community consensus + identify any pattern I'm missing
- [ ] **Phase 2 source collection** — 100+ source-notes into `research/source-notes/` (gitignored)
- [ ] **Phase 3 pattern clustering** — LLM-assisted clustering of source-notes, verify that each pattern has ≥10 source-note backers
- [ ] **Phase 4 literature** — 3–6 peer-reviewed citations per pattern collected into `citations.md`
- [ ] **Phase 5 drafting** — chapter by chapter

Two patterns likely to change after Phase 3: Pattern 9 (might get reframed or merged into a "post-treatment" section), Pattern 10 (might get cut or merged into Pattern 3 if source corpus doesn't support a standalone chapter).

If the source corpus surfaces a strong pattern I'm missing — and the candidates are **(a) MCAS / histamine-intolerance overlap**, **(b) post-COVID GI / long-COVID SIBO**, **(c) hormonal-cycle-linked SIBO presentations** — that's a candidate for replacing the weakest pattern in this v0 list.

## Working titles for the chapters

Pattern chapter titles set the cover-to-cover scanning experience. Working titles below — short, descriptive, not preachy:

1. *Antibiotic, then maintenance*
2. *When it's methane (IMO)*
3. *The relapse survivor*
4. *The elemental diet*
5. *Herbal, biphasic*
6. *It wasn't SIBO (or it wasn't only SIBO)*
7. *When the structure is the cause*
8. *When autoimmunity is the driver*
9. *High Dose Sulfur*
10. *Managed, not cured*

Rename freely; these are placeholders.
