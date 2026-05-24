# digital_marketing — Pattern Atlas catalogue + workspace

Matt's workspace for **Pattern Atlas** — the publishing brand for recovery atlases on chronic conditions (`patternatlas.press`) — plus any related or standalone digital products. Pattern Atlas books share a brand identity, a 10-pattern atlas format, and a research workflow. The workspace also hosts the marketing infrastructure, the optimisation loop, and per-product funnels. The repo is also a classroom — when we do something marketing-related, explain *why* before *how*.

Matt is **dev-fluent, marketing-novice**. Skip web/dev 101. Teach marketing concepts (funnels, CAC, LTV, attribution, creative testing, audience research, hooks, offer design) inline as we hit them. Link to `lessons/` for anything reusable across products.

---

## How we work together

- **Have opinions.** Pick a default, explain the tradeoff in one line, move. Don't dump options on Matt.
- **One book in active production at a time.** Catalogue order is locked (SIBO #1, reflux retrofit #2). Don't scaffold future books — park ideas in `lessons/product-backlog.md` until the current book ships.
- **Maintain a `TODO.md` in every active product folder.** Read it at the start of any work session on that product. Update it as you work — tick items, add new ones, move the "Current focus" line as priorities shift. The TODO file is the canonical "where is this project right now" doc; chat history is not. See *Per-product TODO discipline* below.
- **Ship → measure → iterate.** Every product needs analytics wired before the first ad dollar runs. No exceptions.
- **Compliance is non-negotiable.** Health, finance, dating, and "make money online" niches get ad accounts banned. Guardrails below.
- **Brand byline only.** No personal name on covers, in ad copy, or in product metadata. Pattern Atlas is the author.
- **No emoji in code or copy unless Matt asks.** Yes, even in CTAs.

When teaching a marketing concept, drop a short note into `lessons/<concept>.md` so it's not lost in chat history.

---

## Per-product TODO discipline

Every product folder under `products/` has a `TODO.md` file. It is the **canonical state of that project** — what's done, what's next, what's blocked, what's waiting on Matt. It survives across sessions; the in-session TodoWrite tool does not.

**Rules:**

1. **Read `products/<slug>/TODO.md` at the start of any work session on that product.** Don't infer state from chat history or by re-reading every BRIEF/COMPLIANCE/ANALYTICS doc.
2. **Update it during work.** Tick off completed items immediately. Add new tasks as they surface. Move the *Current focus* line if priorities shift. Don't batch updates to the end.
3. **Keep the *Status* and *Current focus* sections at the top accurate.** Matt should be able to glance at the top of TODO.md and know exactly what's happening without reading further.
4. **Reference, don't duplicate.** TODO.md links to the strategic docs (BRIEF, COMPLIANCE, RETROFIT-PLAN, PATTERNS, ANALYTICS). The TODO is *operational*; the strategic docs are the *why*.
5. **Add `TODO.md` when a product folder is created.** Empty product folder is a smell — at minimum the TODO should exist with the status, focus, and next 3–5 actionable items.
6. **Use `- [ ]` for pending, `- [x]` for done.** Markdown checkboxes render nicely in editors + GitHub + most tools. No emoji.

**What TODO.md is NOT:**

- Not a journal. Don't log every minor change. Use the cron-written `state/journal.md` for that once the product is live.
- Not the strategic plan. That lives in BRIEF.md / RETROFIT-PLAN.md / etc.
- Not a backlog of every future feature. Park speculative ideas in `lessons/product-backlog.md` or comment them out at the bottom with `<!-- future: ... -->`. The TODO is the *next 4–8 weeks*, not the next 4 years.

**Cross-project view:** When Matt asks "what's the state of the catalogue," `cat products/*/TODO.md | head` (or similar) gives a snapshot. Future tooling could surface this automatically; for now, manual.

---

## Pattern Atlas catalogue

**Pattern Atlas** publishes recovery atlases for chronic conditions under the brand-only byline. Domain: `patternatlas.press` (registered at Porkbun, not yet configured). Every book follows the same:

- **Format** — 10-pattern atlas, ~80–120 pages. Structure locked in [`shared/FORMAT.md`](shared/FORMAT.md).
- **Visual identity** — deep ink `#0E1B2C`, cream `#F2E9D8`, constellation brand mark, per-book accent colour (rust for SIBO, amber for reflux, teal for CFS, etc.). Typst template at [`shared/template.typ`](shared/template.typ); compile-tested via [`shared/example.typ`](shared/example.typ).
- **Research workflow** — 5-phase process (landscape → source collection → pattern detection → literature → drafting). See [`shared/RESEARCH-WORKFLOW.md`](shared/RESEARCH-WORKFLOW.md).
- **Compliance** — no medical claims, fictional composite cases with up-front methodology disclosure, pseudoscience cluster excluded entirely. Brand rules baked into the template; per-book `COMPLIANCE.md` tightens where needed.
- **Site architecture** — brand site at `patternatlas.press/`, condition landing pages at `/sibo`, `/reflux`, etc. Single trust surface, shared email list. *Not* per-product subdomains.

### Catalogue (in order)

1. **The SIBO Pattern Atlas** — book #1, in active production. Phase 1 landscape complete (see `products/sibo-stories/research/LANDSCAPE.md`). Phase 2/3 next.
2. **The Reflux Pattern Atlas** — book #2, full atlas retrofit from existing single-protocol content. See [`products/acid-reflux-ebook/RETROFIT-PLAN.md`](products/acid-reflux-ebook/RETROFIT-PLAN.md).
3. **Backlog (not scaffolded):** CFS, Crohn's, LPR, IBS, fibromyalgia, long COVID. Park ideas in `lessons/product-backlog.md`.

### Design rules — the read-before / update-after contract

[`shared/FORMAT.md`](shared/FORMAT.md) has a **Design rules** section at the bottom. It is the canonical record of every design lesson learned the hard way: density rules, typography hygiene (the `first-line-indent` leak), layout do/don't, front-matter pruning for digital editions, AI-prompt gotchas, Typst implementation traps.

**Two rules around it, both non-negotiable:**

1. **Read `shared/FORMAT.md` — including the Design rules section — before drafting any chapter, poster, landing-page mockup, ad creative, or anything else design-shaped.** Reading the spec before drafting saves the regen + rework cycle. Most of the rules look obvious in hindsight; they were not obvious in foresight.

2. **Update the Design rules section whenever Matt gives any design feedback.** This is the institutional memory mechanism — if Matt notices something visually wrong, that observation is a lesson that should not be re-learned. Capture it as a prescriptive rule with one-line rationale (the *why*, so future-you can apply it to adjacent cases). Then keep working on the immediate fix. Both halves of the contract — read before, update after — are what keep this from becoming a forever-repeated game of design whack-a-mole.

### Adding a new condition to the catalogue (the leverage)

The point of the brand is that book #N+1 ships faster than book #N. The loop:

1. `products/<slug>/` with `BRIEF.md`, `COMPLIANCE.md`, `ANALYTICS.md`, `LOOP.md` (use SIBO as the template).
2. `node --env-file=.env.local tools/perplexity-phase-1.mjs "<condition>" --out products/<slug>/research/LANDSCAPE.md` (~$0.50, ~2 minutes).
3. Read LANDSCAPE.md, curate URLs into `products/<slug>/research/curated-urls.txt`.
4. Batch-fetch via `tools/fetch-reddit-story.mjs` into gitignored `source-notes/`.
5. Read source-notes, cluster patterns into `PATTERNS.md`.
6. Gather peer-reviewed citations via PubMed/Scholar into `research/citations.md`.
7. Draft chapters in `product/ebook.typ` importing `shared/template.typ`.
8. Compile to PDF, set up landing page, wire the loop, ship.

---

## Workspace structure

```
digital_marketing/
├── CLAUDE.md                       ← you are here
├── products/
│   ├── sibo-stories/               ← book #1 (in production)
│   │   ├── TODO.md                 ← operational state (read first, update often)
│   │   ├── BRIEF.md, COMPLIANCE.md, ANALYTICS.md
│   │   ├── PATTERNS-V0.md          ← starter pattern outline (locked in Phase 3)
│   │   ├── research/
│   │   │   ├── LANDSCAPE.md        ← Phase 1 output (from perplexity-phase-1.mjs)
│   │   │   ├── curated-urls.txt    ← URL list for fetch-reddit-story.mjs
│   │   │   ├── source-notes/       ← Phase 2 fetched stories (GITIGNORED)
│   │   │   └── citations.md        ← Phase 4 peer-reviewed papers
│   │   ├── landing/                ← Next.js App Router app (the funnel)
│   │   ├── ads/, email/            ← creative + lifecycle
│   │   ├── product/                ← ebook.typ (imports shared/template.typ) → ebook.pdf
│   │   └── state/                  ← cron output: runs/, escalations/, journal.md
│   └── acid-reflux-ebook/          ← book #2 (queued — atlas retrofit)
│       ├── TODO.md                 ← operational state (read first, update often)
│       └── RETROFIT-PLAN.md        ← retrofit strategy + work-item plan
├── lessons/                        ← cross-cutting marketing concepts (durable notes)
├── shared/                         ← brand + format + workflow shared across the catalogue
│   ├── FORMAT.md                   ← canonical book structure spec
│   ├── template.typ                ← Typst template (cover, sections, constellation mark, helpers)
│   ├── example.typ                 ← compile-tested template demo
│   ├── RESEARCH-WORKFLOW.md        ← Phase 1–5 research process
│   ├── perplexity-prompts/         ← reusable Perplexity query templates per phase
│   └── brand/                      ← brand exploration assets (cover comparisons, etc.)
└── tools/                          ← shell-callable utilities
    ├── fetch-reddit-story.mjs      ← curated Reddit thread → markdown source-note
    ├── perplexity-phase-1.mjs      ← Perplexity API → LANDSCAPE.md per condition
    └── gen-image.mjs               ← OpenAI gpt-image-2 for diagrams/illustrations
```

Don't create a folder until something goes in it.

---

## Tech defaults (don't deviate without a reason)

| Concern | Default | Why |
|---|---|---|
| Framework | **Next.js App Router** (latest) on **Vercel** | PPR, server actions, native analytics, edge-fast LCP |
| Package manager | **pnpm** | Faster, stricter, fewer phantom deps |
| Styling | **Tailwind v4** + **shadcn/ui** | Fast iteration, copy-paste components, no design-system lock-in |
| Forms | **React Hook Form + Zod** | Schema once, validate everywhere |
| Checkout | **Stripe Checkout** (hosted) for v1; embedded later | One-day setup, handles tax/3DS/refunds |
| Email | **Resend** + **react.email** | Devex, deliverability, no SendGrid sludge |
| File delivery (ebooks) | **Vercel Blob (private)** + signed-URL magic link via Resend | Learn the primitives instead of paying Gumroad 10% |
| Product analytics | **PostHog** (self-hosted later if needed) | Funnels, session replay, feature flags, A/B in one tool |
| Web vitals | **Vercel Analytics** | Free, native, real-user |
| Ad tracking | **Meta Pixel + Conversions API** (server-side) | iOS 14.5 killed client-only tracking; CAPI is table stakes now |
| Ad management (programmatic) | **Meta Marketing API** via `landing/lib/loop/meta-ads.ts` | The cron loop reads insights + flips ad status/budget; never creates accounts |
| A/B testing | **PostHog feature flags + experiments** | Flip variant weights without redeploys; cron-safe |
| Daily optimisation cron | **Vercel Cron** → `app/api/cron/optimize/route.ts` per product | Free, observable, idempotent, can't run away if it crashes |
| LLM features (in-app) | **AI SDK v6** via **Vercel AI Gateway** strings (`"anthropic/claude-sonnet-4-6"`) | Provider fallback, observability, no SDK lock-in |
| Research surfacing | **Perplexity Sonar Pro** via API | Best-in-class citation depth for Phase 1 landscape; `tools/perplexity-phase-1.mjs` wraps it |
| Ebook engine | **Typst** with shared template at `shared/template.typ` | Programmatic, reproducible, gorgeous output, cheap to template across the catalogue |
| Env vars | `vercel env pull` → `.env.local`, never commit | Matt has Vercel CLI; install with `npm i -g vercel` if missing. Also stores `PERPLEXITY_API_KEY` for research scripts. |

**Anti-defaults** (push back if Matt asks for these without a strong reason): Wordpress, ClickFunnels, Mailchimp, Google Tag Manager spaghetti, jQuery, Pages Router, Webpack.

## Tooling

Shared utilities live in `tools/`. Loop tooling must exist and be tested before the cron is wired live.

**Research (Pattern Atlas workflow):**
- **`tools/perplexity-phase-1.mjs`** — runs the 6-query landscape survey via Perplexity Sonar Pro and writes a structured `LANDSCAPE.md` to the book's research directory. Requires `PERPLEXITY_API_KEY` in `.env.local`. ~$0.50 per book Phase 1 run, ~90 seconds. Used for every new condition added to the catalogue. See [`shared/perplexity-prompts/phase-1-landscape.md`](shared/perplexity-prompts/phase-1-landscape.md) for the underlying prompts.
- **`tools/fetch-reddit-story.mjs`** — fetches a curated Reddit thread (URL passed as arg) via Reddit's public JSON API and saves post + top comments + metadata as one markdown file in the book's gitignored `source-notes/` directory. Batch via a `curated-urls.txt` file (see header comment). Use only for stories you've personally curated as high-signal; do not bulk-scrape. See [`shared/RESEARCH-WORKFLOW.md`](shared/RESEARCH-WORKFLOW.md) for the IP / discipline rules.

**Creative / content:**
- **`tools/gen-image.mjs`** — generate images via OpenAI `gpt-image-2`. Used for diagrams, illustrations, ad creative drafts, social pins. Requires `OPENAI_API_KEY` in `.env.local`. See `tools/README.md` for usage.
- **PDF rendering** — **Typst**, via `shared/template.typ`. Each book's content lives at `products/<slug>/product/ebook.typ` and imports the shared template. Compile with `typst compile ebook.typ` → `ebook.pdf`.

When generating diagram drafts, **always iterate at `--quality low` first** (~$0.006/image) to nail composition, then re-run the winner at `--quality high` ($0.21). Each run saves a `.prompt.txt` sidecar so good prompts are reusable.

**Optimisation loop (build these before turning on ads):**

Until a second product proves the abstraction, the loop libraries live *inside* each product's landing app at `products/<slug>/landing/lib/loop/` so the cron route can import them directly. They will be extracted to `shared/loop/` (pnpm workspace package) when a second product needs them.

- **`landing/lib/loop/meta-ads.ts`** — Meta Marketing API wrapper. Capabilities: read insights (impressions, CTR, CPM, CPC, frequency, spend), update ad/ad set status (active/paused), change daily budget, fetch creative metadata. **Never** creates ad accounts, pages, or pixels — those stay manual. Requires `META_AD_ACCOUNT_ID`, `META_ACCESS_TOKEN`, `META_APP_ID`, `META_APP_SECRET` in `.env.local`.
- **`landing/lib/loop/posthog-api.ts`** — PostHog API wrapper. Read experiment results, flip feature-flag rollout weights, fetch funnel conversion rates. Requires `POSTHOG_PROJECT_API_KEY` + `POSTHOG_PERSONAL_API_KEY`.
- **`landing/lib/loop/stripe-stats.ts`** — daily revenue + refund rollup. We trust Stripe's numbers, not pixel-side conversion counts (pixel under-reports thanks to iOS/blockers).
- **`landing/lib/loop/decisions.ts`** — pure function. Given pulled data + LOOP.md thresholds, returns the list of changes to make and whether a stop condition has fired. The guardrails live here.
- **`landing/lib/loop/execute.ts`** — applies decisions via the Meta/PostHog wrappers. The only module that mutates external state.
- **`landing/lib/loop/journal.ts`** — writes run snapshots, journal entries, escalations, and CEILING.md.

If any of these is missing for a product, the loop is **not safe to run**. The cron handler must hard-fail with a clear error rather than guessing.

---

## Marketing playbook (defaults — adjust per product)

Funnel skeleton every product starts with:

```
Ad → Landing (single offer, one CTA) → Checkout → Thank-you (upsell or referral) → Email sequence (deliver + nurture + ask for review)
```

**Landing-page rules:**
- Above the fold answers: *Who is this for, what does it do for them, what does it cost, how do I get it.* No hero carousels. No "scroll to learn more."
- One CTA per page. The CTA is a button, not a form (forms cut conversion ~30%).
- Social proof within the first viewport (testimonial, count, logo bar — whichever is true).
- LCP < 1.8s, CLS < 0.05. Vercel Analytics will tell us.
- Mobile-first. ~70% of paid social traffic is mobile.

**Creative testing (paid ads):**
- Test **hooks**, not headlines. The first 1.5 seconds of a video or first 5 words of static decides 80% of CTR.
- Run 4–6 creative variants per ad set on day one. Kill ruthlessly at day 3 if CPM × CTR × CVR doesn't beat target CAC.
- Iterate the *winner's* angle, not the loser's wording.

**Channel selection per product** (recommend, don't blanket-buy):

| Channel | Best for | Avoid when |
|---|---|---|
| **Meta (FB + IG)** | Impulse-priced info products ($7–$97), broad demos, creative-rich offers | Niche B2B, super-strict regulated niches |
| **TikTok** | UGC-friendly products, under-35 audience, low-AOV | Anything that needs polished trust signals |
| **Pinterest** | Wellness, home, food, planning, female-skewing wellness — *secret weapon for evergreen ebook traffic* | Time-sensitive offers, B2B |
| **Google Search** | High-intent ("how to fix X") — buyers ready to buy | Cold awareness, low search volume |
| **YouTube** | Long-form education funnels, $100+ AOV | Sub-$30 impulse buys |
| **Reddit / X** | Niche communities, organic-first | Anything spammy — they'll detect and bury you |

Default for a wellness ebook in the $9–$29 range: **Meta primary, Pinterest secondary, organic TikTok + Reddit for awareness. Skip Google Search until you have a brand to defend.**

**Budgeting reality check:**
- Test budget per channel: $50–$100/day for 3–5 days minimum. Less than that = noise, not data.
- Target CAC < 50% of AOV for v1. If a $19 ebook costs >$9 to acquire, the math only works with backend (upsell, email LTV, bundle).
- Always assume 30%+ of paid traffic won't convert until email follow-up. Build the email sequence *before* turning on ads.

---

## Compliance guardrails (read this, then read it again)

This applies to **every product**, doubly so for health/wellness:

- **No "cure," "treat," "heal," "guaranteed results"** in any landing copy, ad copy, or video script. Meta, Google, and the FTC all weaponize that language against you. Use: *"what worked for me," "natural relief routine," "support," "may help."*
- **No before/after health photos** on Meta. Period.
- **No medical claims without citations.** And even with citations, frame as personal/educational, not prescriptive.
- **Every health/wellness page needs a disclaimer in the footer:** "Educational content. Not medical advice. Consult your doctor." Put it in the checkout flow too.
- **Income/results claims** (if we ever do MMO products): typical-results disclaimers, no screenshots without context.
- **GDPR/cookie consent**: ship `@vercel/analytics` consent-mode + a minimal cookie banner before any EU traffic.
- **Refund policy** visible on landing + checkout. 30-day no-questions-asked is the conversion-tested standard for info products.

Every product folder has a `COMPLIANCE.md` that lists *exactly* what we can and can't claim. Read it before writing ad copy. Update it when policy changes.

---

## The optimisation loop (auto-pilot with guardrails)

Once a product is live and spending, a daily Vercel cron pulls data, decides, and acts within hard limits. Goal: push CAC down and conversion up without Matt babysitting — and **stop** when we're throwing good money after bad.

**The loop:**

```
1. BUILD    landing page live, Stripe wired, Meta Pixel + CAPI firing,
            PostHog experiments configured, LOOP.md committed
2. LAUNCH   4–6 creative variants × 1–2 ad sets, $50–$100/day test budget per ad set
3. MEASURE  daily Vercel cron (06:00 product TZ) pulls Meta + PostHog + Stripe data
            → writes products/<slug>/state/runs/<date>.json
4. DECIDE   cron evaluates each ad/variant/page against the thresholds in LOOP.md
5. ACT      cron applies allowed changes via Meta Marketing API + PostHog flag weights.
            Anything outside guardrails → escalates to state/escalations/ + emails Matt
6. LOG      appends decision + reasoning to state/journal.md (Matt's morning coffee read)
7. STOP     if any stop-condition fires, cron pauses ALL spend, writes state/CEILING.md,
            loop ends until Matt revives it
```

The cron is **stateless** — state lives in git-committed JSON under `products/<slug>/state/`. Truth always comes from API reads, never cached local state. If a run crashes, the next run picks up cleanly.

### Auto-pilot guardrails (CLAUDE MUST OBEY)

Non-negotiable defaults. Per-product `LOOP.md` can *tighten* but never *loosen* them.

**Budget guardrails:**
- Never raise any ad set's daily budget by **>20% in a single cron run**.
- Never raise total daily spend across a product above **3× the original launch budget** without Matt's written approval (file an escalation, don't just do it).
- If total spend in the last 24h exceeds the configured `dailyBudgetCap`, **pause ALL ads immediately**. Don't second-guess; pause first, explain in the journal.

**Auto-kill rules (per ad creative):**
- CTR < 0.5% after ≥1,000 impressions → kill.
- Frequency > 2.5 **AND** CTR dropped >30% from its 3-day peak → kill (creative fatigue).
- CAC > 80% of AOV sustained over 3 consecutive days → pause the **ad set**, not just the creative.

**Auto-scale rules (per ad set):**
- ROAS > 1.5 for 3 consecutive days → raise budget 20% (subject to budget guardrails).
- Never scale a creative that's >7 days old without rotating in 1–2 fresh variants first.

**Landing-page A/B rules:**
- Variants run via PostHog feature flags. The cron **never deploys code** — it only flips flag weights and reads results.
- Declare a winner only at **n ≥ 2000 per variant AND ≥95% statistical significance**. Below that, "ties" stay running.
- **Max 1 A/B test live per page at a time.** No interaction effects, no multiplicity false positives.

**Safety paddles:**
- If Meta returns `account-disabled` or `ad-rejected`, pause everything and escalate. Do not retry.
- If two consecutive cron runs error, email Matt and stop the cron until acknowledged.
- The cron writes a heartbeat to `state/heartbeat.json` so missing runs are detectable.

### Stop conditions (declaring diminishing returns)

The cron declares the loop **done** and pauses spend when **any one** of these is true:

1. **Creative ceiling** — No new creative angle has produced a >20% CTR lift over the running winner in the last 14 days, AND we've tested ≥8 angles.
2. **Landing ceiling** — 3 consecutive A/B tests on the landing page have shown no significant lift (per the n≥2000 / 95% rule), AND conversion rate has been flat ±10% for 14 days.
3. **Unit-economics ceiling** — CAC has been within 10% of the target ceiling (default: 50% of AOV) for 14 consecutive days with no improving trend.
4. **Audience saturation** — Frequency across all active ad sets exceeds 3.5 with CPM rising >25% week-over-week. The audience has seen us; we need a new audience or a new offer.

When a stop fires, write `products/<slug>/state/CEILING.md` summarising: what we learned, what worked / didn't, what we'd try next (broader audience? higher-AOV offer? new channel?). Then wait for Matt.

### Per-product `LOOP.md`

Every product gets a `LOOP.md` that the cron reads at the start of every run. If it's missing, the cron does nothing and emails Matt — fail loud, never fail silent.

```yaml
# products/<slug>/LOOP.md
product: acid-reflux-ebook
aov: 19                          # average order value, USD
targetCac: 9                     # acquisition cost ceiling, USD
dailyBudgetCap: 200              # absolute hard cap across all ad sets, USD
launchBudgetPerAdSet: 75
timezone: America/New_York
cronSchedule: "0 6 * * *"        # 06:00 product TZ
thresholds:
  ctrKillBelow: 0.005
  frequencyFatigue: 2.5
  ctrDropFromPeak: 0.30
  scaleRoasAbove: 1.5
  scaleDailyIncrease: 0.20
  cacCeilingFraction: 0.50       # CAC ceiling as fraction of AOV
stopConditions:
  noLiftAfterAngles: 8
  flatConversionDays: 14
  cacAtCeilingDays: 14
  frequencySaturation: 3.5
```

### Bootstrapping a new product into the loop

Order matters. Don't skip steps.

1. `BRIEF.md`, `COMPLIANCE.md`, `ANALYTICS.md` written.
2. Landing page deployed, Vercel Analytics confirming LCP < 1.8s.
3. Meta Pixel + Conversions API verified end-to-end (test purchase shows up server-side).
4. PostHog wired with at least one experiment scaffold + a default flag.
5. Stripe live, refund policy + disclaimers visible on landing + checkout.
6. Email welcome sequence written + Resend webhook tested.
7. `tools/meta-ads.mjs` + `tools/posthog.mjs` + `tools/stripe-stats.mjs` exist and pass a dry-run for this product's account.
8. `LOOP.md` committed with conservative thresholds for the first 7 days.
9. Cron deployed but **manually triggered first** for 2–3 days while Matt reviews each journal entry.
10. Switch cron to scheduled. Watch the first week closely.

Skipping step 9 is the single most common way to lose money. Don't.

---

## Current book in production: `The SIBO Pattern Atlas` (`products/sibo-stories/`)

**Status:** Phase 1 landscape complete (`products/sibo-stories/research/LANDSCAPE.md`). Phase 2 (curated source-note collection) and Phase 3 (pattern detection from those notes) are next. The v0 pattern outline at [`products/sibo-stories/PATTERNS-V0.md`](products/sibo-stories/PATTERNS-V0.md) is a starting point, not the locked list.

**Pricing:** $27 launch / $39 evergreen (higher than typical wellness ebooks — SIBO audience is more desperate and the research synthesis is substantive).

**Channels:** Meta + Pinterest paid primary, Reddit organic (r/SIBO mods are aggressive — be useful first, link sparingly), TikTok organic. Skip Google paid until brand authority exists (HCRC certification required for SIBO keywords).

**Backend:** free "SIBO Recovery Map" 1-pager email opt-in → 6-email sequence over 10 days → $27 ebook offer → post-purchase upsell (workbook or expanded reference pack).

**Cross-sell hook:** SIBO sufferers often have reflux. Once book #2 ships, tag SIBO buyers and offer reflux at ~7 days post-purchase via `utm_source=sibo-list`.

Full positioning in [`products/sibo-stories/BRIEF.md`](products/sibo-stories/BRIEF.md). Compliance matrix in [`products/sibo-stories/COMPLIANCE.md`](products/sibo-stories/COMPLIANCE.md).

## Next book: `The Reflux Pattern Atlas` (`products/acid-reflux-ebook/`)

**Status:** queued — full atlas retrofit. Existing single-protocol content (Karrfalt's kneeling technique + Tim Spector's gut-diversity layer) becomes one of ten patterns. Need to research the other nine — PPI tapering, weight loss, sleeping position / wedge, alginate therapy, low-FODMAP for reflux, voice therapy for LPR, surgical (fundoplication / LINX), H. pylori eradication where present, diaphragmatic breathing. Full retrofit plan + work breakdown in [`products/acid-reflux-ebook/RETROFIT-PLAN.md`](products/acid-reflux-ebook/RETROFIT-PLAN.md). ~6–8 week project; starts after SIBO ships.

---

## Conventions

- **Commit messages**: imperative, no emoji, no "feat:/fix:" prefixes unless Matt adopts them later.
- **No invented URLs or stats.** Ever. If you cite a benchmark, link the source or say "rough industry estimate."
- **Repo is now git-initialised at the workspace level** (single repo for the whole catalogue). Source notes live in gitignored `products/*/research/source-notes/`. Don't commit `.env.local`.
- **When unsure between "ship the marketing thing" and "teach the marketing thing"**: do both — ship it, then drop a 5-line note into `lessons/`.
- **Brand byline always.** If you find yourself writing "Matt" or "I" in any product-facing artifact (cover, landing, ad, email, ebook body), stop. Pattern Atlas is the author.

---

## When you're stuck

- Marketing strategy question → ask Matt for the goal/constraint, then pick.
- Vercel/Next/AI SDK question → use the matched `vercel:*` skills.
- Health-claim borderline copy → default to the more conservative phrasing, flag the tradeoff.
- "Should we A/B test this?" → only if we have >1000 sessions/week on the page. Otherwise it's vibes, not data.
