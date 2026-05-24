# Acid Reflux Ebook — Analytics

> What we measure, where it lives, how the cron reads it.
> Last updated: 2026-05-23

The optimisation loop is only as good as the data feeding it. Three sources of truth, in this order:

| Stage | System | What it answers |
|---|---|---|
| Ad delivery | **Meta Marketing API** | Impressions, CTR, CPM, CPC, frequency, spend per ad / ad set |
| On-site behaviour | **PostHog** | Page views, scroll depth, dwell time, CTA clicks, form starts/completes, funnel drop-off, A/B variant assignment |
| Money | **Stripe** | Sessions, paid sessions, refunds, net revenue. Pixel/CAPI under-reports — Stripe is the ground truth. |

The cron joins these on `posthog_distinct_id` (carried into the Stripe Checkout Session as `client_reference_id`) and on `utm_*` parameters propagated from Meta.

---

## Client-side events (PostHog)

All events fire via the PostHog provider in [`landing/lib/analytics/posthog.tsx`](./landing/lib/analytics/posthog.tsx). Names are stable — **don't rename them** without updating the cron's funnel queries.

| Event | Fired when | Properties |
|---|---|---|
| `$pageview` | Auto | (PostHog default) |
| `landing_variant_exposed` | First render after flag resolves | `variant`, `flag_key` |
| `scroll_depth` | Throttled to 25 / 50 / 75 / 100 % | `depth`, `viewport_height`, `doc_height` |
| `dwell_milestone` | At 5s / 15s / 30s / 60s / 120s of active time | `seconds`, `variant` |
| `cta_click_primary` | Main "Get the guide" button | `variant`, `position` (hero / midpage / footer) |
| `cta_click_lead_magnet` | Free trigger-tracker opt-in | `variant`, `position` |
| `lead_magnet_submitted` | Email form POST 200 | `variant`, `email_domain` |
| `checkout_started` | After Stripe session created, before redirect | `variant`, `price_id` |
| `purchase_completed` | Stripe webhook → PostHog capture | `amount`, `variant`, `email_domain` |
| `refund_issued` | Stripe webhook → PostHog capture | `amount`, `reason`, `days_since_purchase` |
| `delivery_email_sent` | Resend success post-webhook | `variant` |
| `delivery_email_opened` | Resend webhook | `variant`, `hours_since_send` |
| `magic_link_clicked` | Signed URL hit | `variant`, `hours_since_send` |

`variant` is the value of the `landing_variant` feature flag at the moment of the event. If the flag hasn't resolved yet, the value is `control`.

**Don't capture PII.** `email_domain` only (the part after `@`). Full email lives in Stripe + Resend, never PostHog.

---

## Server-side events (Meta CAPI)

Mirrored to Meta Conversions API from [`landing/app/api/capi/route.ts`](./landing/app/api/capi/route.ts) for attribution post-iOS 14.5. Same names so PostHog funnel keys line up.

| CAPI event | Source | Notes |
|---|---|---|
| `PageView` | Client beacon to `/api/capi` on initial render | Hashed `fbp`, `fbc`, IP, UA |
| `Lead` | After `lead_magnet_submitted` | `value: 0` (free opt-in, but counted for optimisation) |
| `InitiateCheckout` | After `checkout_started` | `value: 19`, `currency: USD` |
| `Purchase` | Stripe webhook | `value: <amount>`, `currency`, `event_id` matched with client-side Pixel for dedup |

Every CAPI event sends an `event_id` (`crypto.randomUUID()`) and that same id fires on the client-side Pixel so Meta dedups instead of double-counting.

---

## Funnel definitions (PostHog)

The cron reads these via the PostHog Insights API. Keys are stable.

```
funnel_landing_to_purchase   = $pageview → cta_click_primary → checkout_started → purchase_completed
funnel_lead_to_purchase      = lead_magnet_submitted → purchase_completed   (any time)
funnel_ad_to_purchase        = $pageview (utm_source=meta) → purchase_completed
```

A funnel "step" is allowed up to 14 days to complete (paid-traffic LTV is mostly within 7).

---

## A/B test infrastructure

- **One test at a time per page.** Multiplicity = noise.
- **PostHog feature flag** `landing_variant` with payloads `{ "control": {...}, "v1": {...} }`. The flag payload carries copy/colour/headline variations; React reads it via `useFeatureFlagPayload`.
- **Cron is the only writer** of flag rollout percentages. It never edits the payload — copy variants are committed to git and merged into the payload via the PostHog API.
- Minimum sample for a verdict: **n ≥ 2000 per variant AND ≥95% statistical significance** (per CLAUDE.md). Below that, "ties" stay running.

---

## What the cron reads each morning

`landing/lib/loop/sources.ts` exposes one function per source:

| Function | Source | Returns |
|---|---|---|
| `pullMetaInsights()` | Meta Marketing API | Per-ad rows: impressions, clicks, ctr, cpm, cpc, frequency, spend (last 24h + 3-day + 7-day windows) |
| `pullPostHogFunnels()` | PostHog Insights API | Funnel rates + counts per variant, today vs 7-day average |
| `pullStripeStats()` | Stripe API | Paid sessions, gross / net revenue, refunds for the day + 7-day rolling |
| `pullExperimentResults()` | PostHog Experiments API | Active experiment lift, p-value, sample sizes per arm |

Output of each run is written to `products/acid-reflux-ebook/state/runs/<YYYY-MM-DD>.json` so historical analysis is one `git log -p` away.

---

## Dashboards (humans, not the cron)

| Dashboard | Where | Why |
|---|---|---|
| Vercel Analytics | Vercel project → Analytics tab | Real-user LCP / CLS / INP per page |
| PostHog dashboard `acid-reflux-funnel` | PostHog → Dashboards | Funnels, scroll depth, A/B variant performance |
| Stripe Sigma query saved as `daily-revenue` | Stripe dashboard | Money truth |
| Meta Ads Manager | facebook.com/adsmanager | Creative review, never used by the cron |

The cron-written journal at `state/journal.md` is the primary morning-coffee read. Dashboards are for when something looks weird in the journal.
