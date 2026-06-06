# Kerbside — Build Spec

> **Working name:** "Kerbside" (placeholder — local businesses, kerbside presence). Rename freely.
> **Audience for this doc:** a coding agent with no prior context. Everything needed to build is here.
> **Author of spec:** strategy/marketing assistant. Facts I'm unsure about are flagged `⚠ CONFIRM`.

---

## 1. What this is

A pipeline that:

1. **Finds** local businesses (in Australia first) that have **no website**, via the Google Places API.
2. **Builds** a small, real, live demo website for each one, populated from their public business data and AI-generated copy.
3. **Reaches out** by email (Spam Act–compliant) showing them the live demo and offering to make it theirs.
4. **Tracks** each prospect through a pipeline (found → site built → contacted → replied → closed) in a simple CRM/dashboard.

**Operator:** solo, Australia-based. Dev-fluent. The human does the selling/closing; the software does the grunt work.

---

## 2. Strategic frame — read before you architect

The owner of this spec is a strong engineer whose actual weakness is *selling*, not *building*. The temptation with this idea is to over-build the automation. **Don't.** The money is NOT in the one-time site build. Build the system so it serves the two parts that actually make money:

```
STEP                      who/what does it     where the money is
──────────────────────────────────────────────────────────────────
1. Find no-website biz    software             $0  (commodity)
2. AI-build a demo site   software             $0  (commodity)
3. Get a reply            outreach + deliverab. ← thin margin, must work
4. Close the sale         the HUMAN, by phone   ← the real revenue event
5. Recurring hosting/SEO  software + retainer   ← the actual LTV ($$/mo)
```

Design implications you must honour:

- **The unit of value is a live demo URL the prospect can click and see**, not a PDF mockup or a promise. The whole pitch is "your site already exists, here it is, $X to keep it + put it on your own domain."
- **Optimise for recurring revenue.** The offer is a small setup fee + a monthly hosting/maintenance retainer. Build billing/state with recurring in mind, not one-off.
- **Volume is throttled, not maximised.** Cold email at scale destroys domain reputation. Cap sends; quality over spray. (See §8.)
- **Speculative builds cost money** (API calls, AI tokens, hosting). Cap how many you build before any are claimed. Default: build on a per-batch basis (e.g. 25–50 at a time), tied to a manual outreach push, not a 24/7 firehose.

---

## 3. Scope & non-goals

**In scope (v1):**
- Prospector CLI/script + stored results.
- Demo site generator (data-driven, one template, AI copy).
- Hosting that serves N demo sites cheaply from one deployment.
- Email outreach with Spam Act compliance + reply/open tracking.
- A simple pipeline dashboard (Kanban or table).

**Out of scope (v1) — explicitly don't build these yet:**
- Payment/billing automation (Stripe). Closes are manual at first; add Stripe once there's a paying customer to model the plan on.
- Custom-domain provisioning automation.
- SMS/phone-call automation.
- Multi-user / team features.
- Anything that auto-sends email without a human pressing "send batch."

---

## 4. Architecture

```
┌─────────────┐   ┌──────────────┐   ┌───────────────┐   ┌──────────────┐
│ PROSPECTOR  │──▶│ SITE GEN     │──▶│ OUTREACH      │──▶│ PIPELINE     │
│ Places API  │   │ template +   │   │ Resend email  │   │ dashboard    │
│ → DB rows   │   │ AI copy → DB │   │ + tracking    │   │ (read DB)    │
└─────────────┘   └──────────────┘   └──────────────┘   └──────────────┘
        │                 │                  │                   │
        └─────────────────┴──── single Postgres DB ─────────────┘
                              (source of truth)

   Demo sites served from ONE Next.js app:  /preview/[slug]  (data-driven render)
```

All four components read/write one Postgres database. No component caches its own state. Truth lives in the DB.

---

## 5. Tech stack

| Concern | Choice | Notes |
|---|---|---|
| Runtime | Node 20+ | Scripts as `.mjs`, no build step for the CLI parts |
| App framework | **Next.js (App Router), latest** | Hosts demo sites + dashboard + tracking endpoints |
| Hosting | **Vercel** | One project serves all demo sites via dynamic route |
| DB | **Neon Postgres** (Vercel Marketplace) | `⚠ CONFIRM` chosen for Vercel-native; SQLite is fine for a purely-local v0 |
| ORM | **Drizzle** | Lightweight, typed, plays well with Neon/serverless |
| Email | **Resend** + react.email | Deliverability, easy templating, webhooks for opens/clicks |
| AI copy | **Anthropic Claude via AI SDK v6** | Model string e.g. `anthropic/claude-sonnet-4-6` via Vercel AI Gateway |
| Styling | **Tailwind v4** + a couple of clean site templates | Demo sites must look genuinely good — this IS the pitch |
| Pkg manager | **pnpm** | |

Why one Next.js app instead of deploying N sites: deploying a separate Vercel project per prospect is slow, costly, and creates a deployment graveyard. Instead, store each generated site as **data** (JSON content + chosen template id) and render at `/preview/[slug]`. One deploy, infinite demos. When a prospect *pays*, that's when you spin them onto their own domain/project.

---

## 6. Data model (Drizzle / Postgres)

```
prospects
  id              uuid pk
  place_id        text unique         -- Google Places id (dedupe key)
  name            text
  category        text                -- e.g. "plumber", "cafe"
  suburb          text
  region          text                -- state, e.g. "VIC"
  formatted_addr  text
  phone           text                -- nationalPhoneNumber
  lat, lng        double
  maps_uri        text
  rating          numeric
  rating_count    int
  has_website     boolean             -- false = our target; null = unknown
  website_uri     text                -- if any (may be FB/Insta — see §7)
  status          enum                -- found | site_built | contacted | opened | replied | won | lost | unsubscribed
  email           text                -- discovered separately (see §8)
  email_source    text                -- how we got it (maps / website-scrape / manual)
  created_at, updated_at

sites
  id              uuid pk
  prospect_id     uuid fk
  slug            text unique         -- /preview/<slug>
  template_id     text                -- which template
  content         jsonb               -- AI-generated copy, hours, services, etc.
  built_at        timestamptz
  published       boolean

outreach
  id              uuid pk
  prospect_id     uuid fk
  channel         text                -- email (v1)
  subject         text
  body            text
  sent_at         timestamptz
  resend_id       text
  opened_at       timestamptz
  clicked_at      timestamptz         -- clicked the demo link
  replied_at      timestamptz
  unsubscribed_at timestamptz
```

---

## 7. Component 1 — Prospector (Google Places API)

**Goal:** given a category + location, return businesses with no website, deduped into `prospects`.

**API:** Google **Places API (New)** — Text Search.

- Endpoint: `POST https://places.googleapis.com/v1/places:searchText`
- Headers:
  - `Content-Type: application/json`
  - `X-Goog-Api-Key: <KEY>`
  - `X-Goog-FieldMask: places.id,places.displayName,places.formattedAddress,places.nationalPhoneNumber,places.websiteUri,places.location,places.googleMapsUri,places.rating,places.userRatingCount,places.types,places.businessStatus`
- Body: `{ "textQuery": "plumbers in Footscray VIC", "regionCode": "AU", "maxResultCount": 20 }`
- Pagination: response includes `nextPageToken`; pass back as `pageToken`. `⚠ CONFIRM` historical cap was ~60 results (3 pages) per query — verify current limit.

**Detecting "no website":** a place is a target when `websiteUri` is **absent** from the response.

> ⚠ **Important caveat — do not skip:** absence of `websiteUri` in Places ≠ "no web presence." Many have a Facebook/Instagram page they treat as their site, or a `websiteUri` that points to a FB page. Treat `has_website=false` as a *signal*, not truth. Optionally flag prospects whose `websiteUri` is a `facebook.com`/`instagram.com`/`linktr.ee` URL as **"social-only"** — these are often the *best* leads (they care about presence but have no real site). Add a `web_presence` enum: `none | social_only | real_site`.

**Filtering / ranking (cheap heuristics for lead quality):**
- `businessStatus == OPERATIONAL` only.
- `userRatingCount >= 5` (signals a real, active business that can afford a retainer).
- Exclude categories that rarely buy (e.g. `point_of_interest` noise, government, chains).
- Rank by `userRatingCount` desc (busier = more able to pay).

**ToS / legal:** **Use the official Places API. Do NOT scrape google.com/maps HTML** — that violates Google's ToS and risks a key ban. The API is the sanctioned path.

**Cost:** `⚠ CONFIRM at https://mapsplatform.google.com/pricing/` — Places API (New) Text Search with contact fields (website/phone) falls in a higher-priced SKU tier (rough order: tens of dollars per 1,000 requests). Each page of results = 1 request. There's a monthly free credit. **Log estimated spend per run to stderr** and add a `--max-requests` safety cap.

**Email discovery (the gap):** Places usually does **not** return an email address. To email them you need one. Options, in order of preference:
1. If `web_presence == social_only`, the FB page often lists an email — fetch the page (respect robots/ToS) or surface the FB URL for the human to grab manually.
2. Many no-site businesses list email nowhere → **phone is the real channel.** Surface phone prominently; the human cold-calls. (For an AU local-biz play, phone outconverts email anyway.)
3. Manual enrichment field — let the human paste an email into the dashboard.

> **Design decision to make explicit:** email-only outreach will have a low match rate for true no-website businesses. Build outreach to support **both email (automated) and "call this number" (human task surfaced in the dashboard).** Don't pretend email alone closes this loop.

**Interface:**
```
node scripts/prospect.mjs --query "plumbers in Footscray VIC" --region AU \
  --min-ratings 5 --max-requests 3 --out-db
```
Writes/dedupes into `prospects` (dedupe on `place_id`). Idempotent.

---

## 8. Component 2 — Site Generator

**Goal:** turn a `prospect` row into a genuinely good-looking, live demo site at `/preview/<slug>`.

**Approach — data-driven, not file-per-site:**
1. AI step: feed the prospect's name, category, suburb, rating, and any public info to Claude (AI SDK v6, `anthropic/claude-sonnet-4-6`). Generate structured `content` JSON: tagline, about paragraph, 3–6 services, hours placeholder, CTA copy, suggested colour accent. **Constrain with a Zod schema** so output is always renderable. No invented facts (no fake awards, fake reviews, fake years-in-business) — copy must be generic-but-plausible and clearly editable.
2. Pick a `template_id` (start with 2–3 templates: "trades", "hospitality", "services"). Templates are React components in the Next app that take `content` as props.
3. Insert `sites` row, render at `/preview/<slug>`.

**Quality bar:** these demos ARE the sales pitch. A generic AI-slop site kills the offer. Invest in 2–3 templates that look like a real $2k local-business site: fast (LCP < 1.8s), mobile-first, real photography placeholders (use category-appropriate stock or generated imagery), click-to-call button, map embed of their actual location, their real phone/address pre-filled. The "wow" is *"this is already MY business, with my address and phone."*

**Imagery:** `⚠` decide — stock (cheap, safe) vs AI-generated hero images (more bespoke, costs tokens). Recommend stock + one AI hero per template to start.

**Cost cap:** AI copy is ~$0.01–0.03/site. Cheap, but cap per batch.

---

## 9. Component 3 — Outreach (Resend + AU Spam Act)

**Goal:** send a compliant email showing the live demo, track engagement, never spam.

### AU Spam Act 2003 — compliance checklist (NON-NEGOTIABLE)

> Not legal advice; ACMA enforces and penalties are real. Confirm with the operator. The Act has three core rules:

- [ ] **Consent.** Rely on *inferred consent*: email a business at an address it has **conspicuously published** (e.g. on its FB page / directory listing), where the message relates to its business function, and where the listing carries no "no marketing" statement. Do **not** email addresses harvested in a way that breaches this. Store `email_source` for every address to prove provenance.
- [ ] **Identify the sender.** Every email must clearly state who is sending it: the operating business/sole-trader name and a real physical/postal address (or ABN). Hard-code this into the template footer.
- [ ] **Unsubscribe.** Every email must contain a **functional, low-friction unsubscribe** that works for ≥30 days. A click must set `prospects.status = unsubscribed` and permanently suppress that address. Honour within 5 business days (do it instantly).
- [ ] Accurate, non-misleading subject lines and sender headers.

Build a **suppression list** that is checked before every send. Once unsubscribed, never contactable again, across all batches.

### Deliverability (the part that actually decides success)

- Send from a **dedicated subdomain** (e.g. `mail.kerbside.com.au`), NOT the main domain — protects the root if reputation tanks.
- Set up **SPF, DKIM, DMARC** on that subdomain (Resend guides this).
- **Warm up:** start at ~10–20 sends/day, ramp slowly. Never blast 500 cold on day one — instant spam-folder.
- Plain-text-feeling HTML, one link, no image-heavy "marketing" look (trips filters).
- Personalise: business name, suburb, the demo link. Generic = spam.
- Monitor bounce/complaint rates; auto-pause sending if complaint rate crosses a threshold.

### The email itself
- One clear pitch: "I built [Business Name] a website — it's live here: [demo link]. If you like it, I'll put it on your own domain for $X + $Y/mo. If not, no worries, unsubscribe below."
- Track: `opened_at` (Resend webhook), `clicked_at` (clicked the demo — highest-intent signal), `replied_at` (manual flag or reply-detection).
- **Sending is human-gated:** dashboard shows a "ready to send" batch; a human reviews and clicks "send batch." No autonomous firehose.

### Reality check to surface to the operator
For true no-website businesses, **phone will outperform email**. Build email, but make the dashboard equally support a "Call list" view (name, phone, demo link to read out / text) so the human can dial. Texting the demo link (where a mobile number exists) may beat both — note SMS has its own Spam Act obligations identical to email.

---

## 10. Component 4 — Pipeline dashboard

A page in the Next app (auth-gated — even basic password) showing prospects as a board or filterable table:

```
FOUND → SITE BUILT → CONTACTED → OPENED → CLICKED → REPLIED → WON / LOST
```

Per prospect: name, category, suburb, phone, demo link (preview), email + source, status, last touch, engagement (opened/clicked). Actions: build site, mark contacted, send email, mark replied/won/lost, add manual email, **call** (tel: link). A "ready to send" batch view with the human "send" gate. A "call list" view.

This is where the operator runs the daily loop. Keep it boring and fast.

---

## 11. Build order (milestones)

1. **DB + schema** (Drizzle migrations, Neon connected).
2. **Prospector** → can fill `prospects` from a real query. Verify against a known suburb by eye.
3. **Next app skeleton + dashboard (read-only)** → see prospects in a table.
4. **Site generator + `/preview/[slug]`** → one template, one real prospect, live URL that looks great on mobile. *This is the first "wow" checkpoint — stop and look at it on a phone.*
5. **2nd + 3rd templates.**
6. **Resend integration + compliant email template + suppression list + tracking webhooks.**
7. **Dashboard actions** (build, send batch, call list, status changes).
8. **Deliverability setup** (subdomain, SPF/DKIM/DMARC, warmup plan documented).
9. Manual end-to-end on **one** real prospect: find → build → look → (if email exists) send → track. Then 10. Then a batch.

Ship 1–4 before touching anything in 6+. A live, beautiful demo site for one real local business is the proof the whole thing hinges on.

---

## 12. Environment variables

```
GOOGLE_MAPS_API_KEY=          # Places API (New) enabled in Google Cloud console
DATABASE_URL=                 # Neon Postgres
RESEND_API_KEY=
ANTHROPIC_API_KEY=            # or AI Gateway creds if routing via Vercel AI Gateway
SENDER_NAME=                  # for Spam Act identification
SENDER_ABN=                   # AU business identifier
SENDER_POSTAL_ADDRESS=        # required in every email footer
DASHBOARD_PASSWORD=           # basic gate on the dashboard
```
Never commit `.env.local`.

---

## 13. Cost model (order-of-magnitude — `⚠ CONFIRM all`)

| Item | Rough cost |
|---|---|
| Places API per 1,000 lookups (contact-tier) | tens of $ (free monthly credit applies) |
| AI copy per demo site | ~$0.01–0.03 |
| Hosting (one Vercel app, many demos) | hobby/pro tier flat |
| Neon Postgres | free tier ample at this volume |
| Resend | free tier ~3k emails/mo, then cheap |
| Domain + sending subdomain | ~$15–30/yr |

Per-lead marginal cost (find + build) ≈ **a few cents to ~$0.10**. The constraint is deliverability and human selling time, not infra cost.

---

## 14. Risks / honest failure modes

1. **Email match rate is low** for true no-website businesses → the loop stalls at outreach. *Mitigation: phone-first call list, treat email as bonus.*
2. **Deliverability collapse** from sending too fast → everything lands in spam. *Mitigation: warmup, subdomain, volume caps, complaint monitoring.*
3. **"No website" businesses are a hard-sell segment** (content with word-of-mouth, or low digital literacy). *Mitigation: prioritise `social_only` leads — they've shown they care about presence; rank by rating_count for businesses that can afford a retainer.*
4. **Speculative build waste** — building hundreds of sites nobody claims. *Mitigation: batch builds tied to outreach pushes; cap per run.*
5. **The build-the-factory trap** — over-engineering automation before a single sale. *Mitigation: milestones 1–4 first, manual close, recurring retainer is the goal.*
6. **Google key ban** from scraping. *Mitigation: official API only.*

---

## 15. Open decisions for the operator (Matt) to answer before/early in build

- [ ] **Offer & pricing:** setup fee + monthly retainer numbers? (Suggested starting point to validate: ~$0 or low setup + $49–99/mo hosting+maintenance. The recurring is the business.)
- [ ] **Primary channel:** commit to email-first or phone-first? (Recommendation: phone-first, email as support.)
- [ ] **Geography & vertical for first batch:** which suburb(s) + which 1–2 categories? (Narrow beats broad — e.g. "tradies in [specific suburbs]".)
- [ ] **Business entity for Spam Act identification:** sole trader name + ABN + postal address to put in email footers.
- [ ] **Imagery:** stock vs AI-generated for demo heroes.
- [ ] **Domain** for the service + sending subdomain.

---

*Build milestones 1–4, put a demo on a phone, and look at it before building anything downstream. If that demo doesn't make you think "a real plumber would pay for this," nothing after it matters.*
