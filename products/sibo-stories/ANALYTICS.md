# SIBO Recovery Stories — Analytics

> What we measure, where it lives, how the cron reads it.
> Last updated: 2026-05-23

> **Status: planning only.** No landing page exists yet for this product. Code paths below describe the *intended* layout once `landing/` is scaffolded — they mirror the acid-reflux-ebook conventions so the optimisation loop can reuse infrastructure.

The optimisation loop is only as good as the data feeding it. Three sources of truth, in this order:

| Stage | System | What it answers |
|---|---|---|
| Ad delivery | **Meta Marketing API** | Impressions, CTR, CPM, CPC, frequency, spend per ad / ad set |
| On-site behaviour | **PostHog** | Page views, scroll depth, dwell time, CTA clicks, form starts/completes, funnel drop-off, A/B variant assignment |
| Money | **Stripe** | Sessions, paid sessions, refunds, net revenue. Pixel/CAPI under-reports — Stripe is the ground truth. |

The cron joins these on `posthog_distinct_id` (carried into the Stripe Checkout Session as `client_reference_id`) and on `utm_*` parameters propagated from Meta / Pinterest / Reddit.

---

## Channel UTM convention (enforce this from day one)

Reddit organic traffic is a meaningful slice of this funnel and its conversion latency is long (typical SIBO sufferer reads for 2–4 weeks before purchase). Clean UTMs are the only way to attribute it.

| Source | `utm_source` | `utm_medium` | Notes |
|---|---|---|---|
| Meta paid (FB) | `meta` | `cpc` | `utm_campaign` matches Meta campaign name |
| Meta paid (IG) | `meta` | `cpc` | Same; differentiate via `utm_content` |
| Pinterest paid | `pinterest` | `cpc` | |
| Pinterest organic pins | `pinterest` | `organic` | |
| Reddit organic (link in comment) | `reddit` | `organic` | `utm_campaign` = subreddit slug |
| TikTok organic | `tiktok` | `organic` | |
| Email list (acid-reflux cross-sell) | `acid-reflux-list` | `email` | Critical: this is the cross-sell flag |
| Email list (SIBO own list) | `sibo-list` | `email` | |
| YouTube description | `youtube` | `description` | |

The cron buckets ROAS by `utm_source` for budget decisions. The cross-sell bucket is reported separately — its CAC math is different (the audience is already known + warm).

---

## Client-side events (PostHog)

All events fire via the PostHog provider that will live at `landing/lib/analytics/posthog.tsx` (mirroring [acid-reflux-ebook/ANALYTICS.md](../acid-reflux-ebook/ANALYTICS.md)). Names are stable — **don't rename them** without updating the cron's funnel queries.

| Event | Fired when | Properties |
|---|---|---|
| `$pageview` | Auto | (PostHog default) |
| `landing_variant_exposed` | First render after flag resolves | `variant`, `flag_key` |
| `scroll_depth` | Throttled to 25 / 50 / 75 / 100 % | `depth`, `viewport_height`, `doc_height` |
| `dwell_milestone` | At 5s / 15s / 30s / 60s / 120s of active time | `seconds`, `variant` |
| `pattern_section_viewed` | When a "pattern preview" card scrolls into view | `pattern_id` (1–12), `variant` |
| `methodology_section_viewed` | When the methodology block scrolls into view | `variant`, `time_to_scroll_seconds` |
| `cta_click_primary` | Main "Get the atlas" button | `variant`, `position` (hero / midpage / footer) |
| `cta_click_lead_magnet` | Free recovery-map opt-in | `variant`, `position` |
| `lead_magnet_submitted` | Email form POST 200 | `variant`, `email_domain` |
| `checkout_started` | After Stripe session created, before redirect | `variant`, `price_id`, `source_bucket` (cold / cross-sell / list) |
| `purchase_completed` | Stripe webhook → PostHog capture | `amount`, `variant`, `email_domain`, `source_bucket` |
| `refund_issued` | Stripe webhook → PostHog capture | `amount`, `reason`, `days_since_purchase` |
| `delivery_email_sent` | Resend success post-webhook | `variant` |
| `delivery_email_opened` | Resend webhook | `variant`, `hours_since_send` |
| `magic_link_clicked` | Signed URL hit | `variant`, `hours_since_send` |

`variant` is the value of the `landing_variant` feature flag at the moment of the event. If the flag hasn't resolved yet, the value is `control`.

The `pattern_section_viewed` event is SIBO-specific — it tells us which of the 12 paths resonates most with which visitor segments. That's input for both ad-creative iteration ("Path 7 is the most-viewed → make an ad about it") and book-content iteration in v2.

**Don't capture PII.** `email_domain` only (the part after `@`). Full email lives in Stripe + Resend, never PostHog.

---

## Server-side events (Meta CAPI)

Mirrored to Meta Conversions API from `landing/app/api/capi/route.ts`. Same names so PostHog funnel keys line up.

| CAPI event | Source | Notes |
|---|---|---|
| `PageView` | Client beacon to `/api/capi` on initial render | Hashed `fbp`, `fbc`, IP, UA |
| `Lead` | After `lead_magnet_submitted` | `value: 0` |
| `InitiateCheckout` | After `checkout_started` | `value: 27` (launch) / `value: 39` (evergreen), `currency: USD` |
| `Purchase` | Stripe webhook | `value: <amount>`, `currency`, `event_id` matched with client-side Pixel for dedup |

Every CAPI event sends an `event_id` (`crypto.randomUUID()`) and the same id fires on client-side Pixel so Meta dedups.

**SIBO-specific CAPI note:** Meta is more likely to flag this account as Special Ad Category. Once that happens, certain optimisation goals (lookalike audiences in particular) become unavailable. The cron must read the SAC flag from Meta and skip lookalike-related decisions when it's set.

---

## Funnel definitions (PostHog)

```
funnel_landing_to_purchase     = $pageview → cta_click_primary → checkout_started → purchase_completed
funnel_lead_to_purchase        = lead_magnet_submitted → purchase_completed   (any time within 30d)
funnel_ad_to_purchase          = $pageview (utm_source=meta) → purchase_completed
funnel_pinterest_to_purchase   = $pageview (utm_source=pinterest) → purchase_completed
funnel_reddit_to_purchase      = $pageview (utm_source=reddit) → purchase_completed
funnel_cross_sell_from_reflux  = $pageview (utm_source=acid-reflux-list) → purchase_completed
```

A funnel step is allowed up to **30 days** to complete here (vs 14 for reflux). SIBO buyers research significantly longer before purchase — shortening the window will underreport everything except impulse Meta traffic.

The `funnel_cross_sell_from_reflux` is the critical experiment: if the cross-sell rate is < 5%, the cross-sell pitch needs work or the audiences are less overlapping than hypothesised.

---

## A/B test infrastructure

Same rules as acid-reflux:

- **One test at a time per page.** Multiplicity = noise.
- **PostHog feature flag** `landing_variant` with payloads carrying copy/colour/headline variations.
- **Cron is the only writer** of flag rollout percentages. Never edits the payload — copy variants are committed to git and merged into the payload via the PostHog API.
- Minimum sample for a verdict: **n ≥ 2000 per variant AND ≥95% statistical significance**. Below that, ties stay running.

**Likely testable axes for SIBO** (don't run all at once — pick one per cycle):

1. **Lead hook** — research-arbitrage angle ("I read 247 stories") vs taxonomy angle ("12 paths") vs pain-mirror ("Stop refreshing r/SIBO at 2am")
2. **Methodology framing** — lead with the methodology (transparency-as-trust) vs lead with the patterns (curiosity-as-pull). Strong hypothesis on each direction.
3. **Price anchor** — flat $27 vs $39 strikethrough → $27. Strikethrough usually wins by 10–20% in info-product testing but ages weirdly if the evergreen price is genuinely $39.
4. **Lead magnet position** — above-fold opt-in field vs inline-mid-page banner.
5. **Companion content** — surface the doctor-questions worksheet on the landing page or save it as a post-purchase surprise.
6. **Hero imagery** — clinical/research (citations on a desk, breath-test tube) vs lifestyle (calm-looking person eating breakfast) vs typographic only.

Hold testing on #6 until at least one paid traffic cohort has stabilised — imagery is the highest-variance axis and burns sample size fastest.

---

## What the cron reads each morning

`landing/lib/loop/sources.ts` will expose one function per source (same shape as acid-reflux):

| Function | Source | Returns |
|---|---|---|
| `pullMetaInsights()` | Meta Marketing API | Per-ad rows: impressions, clicks, ctr, cpm, cpc, frequency, spend (24h + 3-day + 7-day windows) |
| `pullPostHogFunnels()` | PostHog Insights API | Funnel rates + counts per variant, today vs 7-day average |
| `pullStripeStats()` | Stripe API | Paid sessions, gross / net revenue, refunds for the day + 7-day rolling |
| `pullExperimentResults()` | PostHog Experiments API | Active experiment lift, p-value, sample sizes per arm |
| `pullCrossSellAttribution()` | PostHog (filtered by `source_bucket=cross-sell`) | Cross-sell funnel rate from acid-reflux list |

Output of each run is written to `products/sibo-stories/state/runs/<YYYY-MM-DD>.json`.

---

## KPI targets (for the cron's threshold logic)

These mirror [LOOP.md](./LOOP.md) once written — duplicated here so the threshold math is auditable separately from the cron config.

| Metric | Target | Notes |
|---|---|---|
| Landing CVR (cold, Meta) | 2–3.5% | Higher than reflux norm — audience is more desperate |
| Landing CVR (Pinterest) | 1.5–3% | Lower-intent traffic |
| Landing CVR (cross-sell, acid-reflux list) | 5–10% | Warm audience, narrative continuity |
| Email opt-in rate (lead magnet) | 25%+ | Recovery map is a useful artefact in its own right |
| Email → sale conversion | 4–7% | Over 10-day sequence |
| CAC | < $13.50 (launch) / < $19.50 (evergreen) | 50% of AOV per CLAUDE.md |
| Refund rate | < 10% | Slightly higher tolerance than reflux |
| ROAS (steady-state) | 1.8–2.5x | Below 1.5x sustained = pause and rethink the offer |

---

## What we explicitly cannot measure (and how the cron treats it)

- **Meta pixel undercount post-iOS 14.5.** Mitigated by CAPI server-side, but never fully fixed. Stripe is the truth source for revenue; pixel-attributed purchases are upper-bound input only.
- **Reddit organic conversion latency.** Reddit clicks today may convert in 30 days. The cron's 30-day funnel window helps; the cron should still flag Reddit ROAS as "trailing indicator only — do not pause based on < 14-day data."
- **Word-of-mouth from r/SIBO mentions.** When the book gets organically discussed in r/SIBO (it will, eventually), referrer headers are stripped and we'll see a `(direct)` traffic spike. The cron should not panic-attribute these to whatever channel happened to also be running.
- **PDF satisfaction.** No good signal in the analytics. The proxy is refund rate + email replies. If refund rate climbs above 10%, *read the refund reasons* before adjusting anything else — the issue is content, not funnel.

---

## Dashboards (humans, not the cron)

| Dashboard | Where | Why |
|---|---|---|
| Vercel Analytics | Vercel project → Analytics tab | Real-user LCP / CLS / INP per page |
| PostHog dashboard `sibo-funnel` | PostHog → Dashboards | Funnels, scroll depth, A/B variant performance |
| PostHog dashboard `sibo-cross-sell` | PostHog → Dashboards | Cross-sell attribution from acid-reflux list, isolated |
| Stripe Sigma query `sibo-daily-revenue` | Stripe dashboard | Money truth |
| Meta Ads Manager | facebook.com/adsmanager | Creative review, never used by the cron |

The cron-written journal at `state/journal.md` is the primary morning-coffee read.
