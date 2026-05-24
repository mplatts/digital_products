# The SIBO Pattern Atlas — Product Brief

> Status: **pre-launch / positioning** (parallel to acid-reflux retrofit; planning only until acid-reflux ships)
> Owner: Matt
> Brand: **Pattern Atlas** (no personal byline — see [memory/brand-pattern-atlas](file:///Users/matt/.claude/projects/-Users-matt-Sites-digital-marketing/memory/brand_pattern_atlas.md))
> Format: canonical Pattern Atlas template — [`shared/FORMAT.md`](../../shared/FORMAT.md) + [`shared/template.typ`](../../shared/template.typ)
> Last updated: 2026-05-23

## What this product actually is

**The SIBO Pattern Atlas** — the flagship title for the Pattern Atlas brand. A research-synthesised pattern atlas of how people recover from SIBO (small intestinal bacterial overgrowth). 10 archetypal "recovery paths" built as clearly-labelled fictional composites — each path stitched from analysing 100+ publicly shared stories *and* the peer-reviewed research behind the protocols mentioned. Sold to people who'd otherwise spend six weekends scrolling [r/SIBO](https://reddit.com/r/sibo).

**The value prop is research arbitrage, not testimony.** We are not selling "real people's stories." We are selling *"someone read 247 stories and the underlying research and synthesised the patterns so you don't have to."* The composite framing is up-front, methodologically transparent, and — quietly — a stronger marketing hook than "another testimonial book."

**Brand context:** Pattern Atlas publishes recovery atlases for chronic conditions. SIBO is title #1. Reflux is title #2 (retrofit — see [reflux RETROFIT-PLAN.md](../acid-reflux-ebook/RETROFIT-PLAN.md), forthcoming). Future titles in priority order: CFS, Crohns, LPR, IBS. Brand byline only — no Matt-as-person credibility surface exposed.

## Format decision (the spine)

Follows the canonical Pattern Atlas template — see [`shared/FORMAT.md`](../../shared/FORMAT.md) for the full structural spec. SIBO-specific decisions:

- **10 patterns**, 6–8 pages each. Pattern list TBD (see open questions below).
- Each pattern chapter follows the locked block sequence: title → composite label → quick-look fact box → composite narrative → diagram → "what the research says" → cautions + interactions → questions for your doctor → notes space.
- SIBO accent colour: rust/terracotta `#C2532F` (defined in `shared/template.typ` as `accents.sibo`).
- Methodology disclosure: page 5 of the book per template default.
- Treats the reader as someone who'll bring this to their gastroenterologist, not someone looking for a protocol to self-administer. This framing is the legal shield *and* the credibility hook.

## Source material plan

- **Public story corpus (pattern detection only, never reproduction):** [r/SIBO](https://reddit.com/r/sibo) top posts (3-year window), public Facebook SIBO support group discussions (read-only), YouTube SIBO recovery interviews, blog testimonials on practitioner sites.
- **Peer-reviewed research (citation, paraphrase, cite the DOI):** PubMed searches on SIBO + Rifaximin, SIBO + herbal antimicrobials, SIBO + elemental diet, SIBO + prokinetics, SIBO + low-FODMAP. Aim for ≥40 citations across the book.
- **Authority sources to credit but never copy:** Dr Mark Pimentel (Cedars-Sinai) research, Dr Allison Siebecker's [siboinfo.com](https://www.siboinfo.com), Dr Nirala Jacobi's work. Their material is free + well-known; credit liberally, copy nothing.

We do **not** reproduce any individual story verbatim, paraphrased-closely, or with identifying details. If a reader of a source story would recognise themselves, the composite has failed. This isn't optional, it's the IP firewall.

## Working hook angles (test on Meta + Pinterest)

Numbered for ad creative refs:

1. **Ranked-by-what-works** *(primary)* — *"Ten paths to SIBO recovery, ranked by what's actually working."* The strongest hook because it promises both the comprehensiveness ("ten paths") AND the practicality ("ranked") — most SIBO content gives readers either a list or an opinion; we give them both, transparently weighted.
2. **Research-arbitrage / time-saving** — *"I read 247 SIBO recovery stories so you don't have to."*
3. **Taxonomy / identification** — *"There are ten paths out of SIBO. Which one fits you?"*
4. **Pain-mirror** — *"Stop refreshing r/SIBO at 2am."*
5. **Credibility / contrast** — *"Most SIBO advice is anecdote. Here's what the research actually says about Rifaximin, herbal protocols, and the elemental diet."*
6. **Pre-doctor framing** — *"The questions I wish I'd brought to my gastroenterologist appointment."*

Note: angles 3 and 5 name "Rifaximin" / "remission" — those words may trip Meta health review. See [COMPLIANCE.md](./COMPLIANCE.md) for the safe-alternative table before any ad copy ships.

Test 4–6 variants of the top 2–3 angles, leading with angle 1. $50–$100/day per ad set for 3–5 days. Kill losers by day 3.

## Offer

- **Price:** $27 launch → $39 evergreen
  - Higher than acid-reflux ($19/$27) because (a) audience is more desperate — SIBO sufferers spend hundreds on supplement protocols already, (b) research synthesis is more substantive than a single-technique guide, (c) higher AOV gives the optimisation loop more room (target CAC $13.50 vs $9 is more workable on Meta health-vertical CPMs).
- **Format:** PDF + EPUB, delivered via signed-URL magic link (Vercel Blob private + Resend).
- **Length target:** 80–120 pages. 12 patterns × ~6–8 pages each + intro/methodology/research appendix.
- **Refund policy:** 30-day no-questions-asked.
- **Companion (decide before launch):** printable *"Questions to bring to your gastroenterologist"* worksheet — high perceived-value add at zero unit cost.

## Audience hypothesis

- **Primary:** newly-diagnosed (positive breath test in last 6 months), age 28–50, ~70% female (autoimmune/GI demos skew female), high health-information seekers. Currently: drowning in protocol info from doctor + internet.
- **Secondary:** chronic relapsers — completed one round of Rifaximin, relapsed within 3–6 months, frustrated, looking for what's next.
- **Tertiary (cross-sell from acid-reflux-ebook):** acid-reflux buyers whose symptoms didn't fully respond to the technique. SIBO is a recognised underlying cause of reflux symptoms; this is a clean upsell story.

Where they live online: [r/SIBO](https://reddit.com/r/sibo), Facebook SIBO support groups, Instagram accounts of recovery influencers, podcasts of Dr Pimentel + Dr Siebecker, [siboinfo.com](https://www.siboinfo.com).

## Funnel

```
Meta ad / Pinterest pin / Reddit organic
   ↓
Lead magnet: free "SIBO Recovery Map" 1-pager (the 12 paths, no detail)
   ↓
Email sequence (6 emails over 10 days — story-tease + research-tease, then offer)
   ↓
Ebook offer at $27 (launch) / $39 (evergreen)
   ↓
Post-purchase upsell (build after ebook ships):
   - "Doctor's-Appointment Workbook" at $17, or
   - "Protocol Research Deep-Dive" expanded edition at $47
```

Cross-sell path: tag acid-reflux-ebook buyers; offer SIBO at ~7 days post-purchase with the "if the technique didn't fully resolve things, here's the most common underlying cause worth investigating" angle. Track as `utm_source=acid-reflux-list`.

## Channels (in priority order)

1. **Meta (FB + IG)** — primary paid. **Compliance is tighter than reflux** — SIBO involves prescription drugs and supplements that ad reviewers scrutinise harder. Plan for a Special Ad Category designation. Build a backup ad account before you need one.
2. **Pinterest** — secondary paid. Wellness/gut-health pins are evergreen here; audience skews female + health-curious, which is a match.
3. **Reddit ([r/SIBO](https://reddit.com/r/sibo)) — organic only.** Mods aggressively remove anything ad-shaped. Be genuinely useful first (answer 20 questions before you ever link), and link sparingly. Misjudge this and you're banned + the community knows your brand.
4. **Instagram organic** — engage with SIBO recovery accounts. Long game.
5. **YouTube search-intent** — long-term play, not launch-day. Queries like *"Rifaximin not working"* have low volume but high intent.
6. **TikTok** — organic only. Health policy blocks paid in this vertical.
7. **Google Search** — skip. HCRC (Healthcare and Related Content) certification is required for SIBO keywords and we won't qualify.

## Compliance non-negotiables (preview)

Full matrix in [COMPLIANCE.md](./COMPLIANCE.md). Headline rules:

- No *"cure / treat / heal / eradicate / eliminate / get rid of SIBO"* anywhere — landing, ads, email, checkout, ebook.
- No specific protocol *recommendations* — only descriptions of what's in the research literature.
- No drug dosing language as advice (we can say *"published protocols use Rifaximin 550mg three times daily for 14 days"*, we can't say *"take 550mg three times daily for 14 days"*).
- No before/after photos. No "got my life back" income-equivalent claims.
- **Elemental diet warning** required every time it's mentioned: not without medical supervision. This is non-negotiable — unsupervised elemental diet causes electrolyte issues and refeeding syndrome in some people.
- **Pseudoscientific / dangerous protocols are excluded entirely from source material.** Extended dry fasting, unsupervised IV chelation, MMS / chlorine dioxide — even if they appear in source stories, no composite based on them. We don't platform harmful protocols even by description.
- Methodology disclosure on page 1: composites, not real people.
- Disclaimers: landing footer, checkout, top-of-ebook, every protocol-discussing chapter.

## KPI targets for v1

| Metric | Target | Why |
|---|---|---|
| Landing CVR (cold traffic) | 2–3.5% | Slightly above wellness norm — audience is more desperate, info-product fits intent |
| Email opt-in rate | 25%+ | Lead magnet is genuinely useful (the map), should crush a direct offer |
| Email → sale conversion | 4–7% | Desperate audience converts higher off email than impulse-paid |
| CAC | < $13.50 (launch) / < $19.50 (evergreen) | 50% of AOV per CLAUDE.md |
| Refund rate | < 10% | Slightly higher tolerance than reflux — desperate buyers churn more |
| Cross-sell rate from acid-reflux list | 5–10% | If lower, the cross-sell pitch needs work |

## Open questions (need from Matt before ebook writing begins)

Resolved this session (2026-05-23): brand byline (Pattern Atlas, no personal name), title ("The SIBO Pattern Atlas"), format (canonical Pattern Atlas template), pattern count (10, per template default).

Still open:

1. **Cover subtitle** — placeholder in the template is *"Ten recovery paths, the research behind each."* Alternatives worth A/B testing on the landing page (not the cover): *"The map of how people recover from SIBO"*, *"What 247 recovery stories told us about getting better"*, *"From breath test to remission — and back."* The cover subtitle is a longer-lived decision than a landing-page hook; pick once and live with it for the edition's life.
2. **Companion content scope** — Doctor-appointment workbook only, or also: protocol cross-reference table, supplement-interaction warnings page, breath-test interpretation cheat sheet? Recommend: workbook in v1, the others in v2 as a "Reference Pack" upsell.
3. **Lead magnet — full 1-pager map vs 3 patterns teased?** Trade-off: full map gives away the framework (good for trust, bad if it's enough on its own); teasing 3 lets you sell the rest. Recommend full map — the value is the research synthesis behind each pattern, not the pattern names. Add a "want the research and the cautions for each path?" CTA at the bottom of the map.
4. **Original interviews — yes or no?** Pay ~5 SIBO sufferers (~$500 total) for 30-min interviews to inform pattern-detection (interviews are *input*, never reproduced as content). Adds a week, gives the book emotional accuracy without IP risk. Strong recommendation: yes.
5. **Title sequencing — is SIBO genuinely book #1, or should reflux ship first under the new format?** If we're retrofitting reflux anyway, reflux is closer to done; shipping reflux first means SIBO benefits from any format learnings. See [reflux RETROFIT-PLAN.md](../acid-reflux-ebook/RETROFIT-PLAN.md) for the strategic tension here.
