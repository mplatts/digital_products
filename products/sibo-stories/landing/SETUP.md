# `sibo-pattern-atlas` — Setup runbook

> Derived from the acid-reflux template. The full commerce + optimisation-loop
> stack (Stripe checkout, webhook, CAPI, cron) is carried over but **dormant** —
> the live page is a pre-launch lead-capture funnel for the free SIBO Recovery
> Map only. Wire the commerce stack later, when the atlas ships.
>
> **Ship order right now (lead-capture only):**
> 1. Section 1 — Vercel project + `patternatlas.press` (or a preview URL).
> 2. Section 4 — Resend (so the map actually sends).
> 3. Section 5 — PostHog (the store of record for leads + the A/B variant flag).
> 4. Section 7 — `CRON_SECRET` (also used as the download-link HMAC secret).
> 5. Upload the SIBO Recovery Map PDF to Blob at `lead-magnet/sibo-recovery-map.pdf` (Section 3).
>
> Until Resend **and** `CRON_SECRET` are both set, `/api/lead` accepts signups
> and logs them but cannot email the map — it never errors. Sections 2 (Stripe),
> 6 (Meta), 9–11 (cron/launch) stay parked until the paid atlas exists. When the
> loop goes live, re-add the `crons` block to `vercel.json` (removed for now so a
> LOOP.md-less deploy doesn't error daily). Step 9 (manual cron trigger first) is
> the single most common way to lose money — don't skip it then.

## 0. Local prerequisites

```bash
node --version      # >= 20
pnpm --version      # >= 9
vercel --version    # `npm i -g vercel` if missing
```

```bash
cd products/sibo-stories/landing
pnpm install
```

## 1. Domain + Vercel project

1. Buy a domain (Cloudflare Registrar is the cheapest no-bullshit option).
2. `vercel link` from inside `landing/`. Pick a project name like `acid-reflux-ebook`.
3. Add your domain in the Vercel dashboard → Settings → Domains.
4. Set `NEXT_PUBLIC_SITE_URL=https://your-domain.com` in `.env.local` *and* in Vercel project env (Production + Preview).

## 2. Stripe

1. Stripe dashboard → Products → create *Acid Reflux Guide*, one-time price **$19 USD**. Note the `price_xxx` id.
2. Developers → API keys → copy the **secret key** into `STRIPE_SECRET_KEY`.
3. Developers → Webhooks → add endpoint `https://your-domain.com/api/webhooks/stripe`. Subscribe to:
   - `checkout.session.completed`
   - `charge.refunded`
   Copy the signing secret into `STRIPE_WEBHOOK_SECRET`.
4. Add `STRIPE_PRICE_ID=price_xxx` to env.

**Test it:**
- `pnpm dev`, click the CTA, complete checkout with test card `4242 4242 4242 4242`.
- In Stripe dashboard → Webhooks → Recent deliveries you should see `checkout.session.completed` returning 200.
- Your email should receive the delivery message with a working magic-link.

## 3. Vercel Blob

1. Vercel dashboard → Storage → create a **Blob store**, link it to the project. `BLOB_READ_WRITE_TOKEN` is auto-injected into env.
2. Upload the PDF:
   ```bash
   # one-time upload of the ebook
   curl -X PUT "https://blob.vercel-storage.com/ebooks/acid-reflux-v1.pdf" \
     -H "authorization: Bearer $BLOB_READ_WRITE_TOKEN" \
     --data-binary @../product/ebook.pdf
   ```
   (Or use the Vercel Blob CLI / web UI. Just keep the path matching `BLOB_EBOOK_PATH`.)
3. Upload the lead-magnet trigger tracker PDF to `lead-magnet/trigger-tracker.pdf`.

## 4. Resend

1. Resend → API Keys → create a key with `Full access` (or scoped to send only). Put in `RESEND_API_KEY`.
2. Add and verify your sending domain (SPF/DKIM records — Resend walks you through it).
3. Set `RESEND_FROM_EMAIL="Matt <matt@your-domain.com>"`.
4. Test: trigger the lead-magnet form on dev or send a test message from the Resend dashboard.

## 5. PostHog

1. posthog.com → new project → copy **Project API key** (`phc_...`) into both `NEXT_PUBLIC_POSTHOG_KEY` and `POSTHOG_PROJECT_API_KEY`.
2. User settings → Personal API keys → create a key with `feature_flag:write`, `experiment:read`, `insight:read`, `query:read`. Put in `POSTHOG_PERSONAL_API_KEY`.
3. Note the **Project ID** (small number in the URL, e.g. `/project/12345/`). Put in `POSTHOG_PROJECT_ID`.
4. Create a multivariate feature flag with key `landing_variant`, variants `control` (50%) and `v1` (50%).
5. Create a saved insight named `acid-reflux-funnel` with the funnel from [`ANALYTICS.md`](../ANALYTICS.md).

## 6. Meta — Pixel + CAPI + Marketing API

1. Business Manager → Events Manager → create a **Pixel**. Copy the ID into `NEXT_PUBLIC_META_PIXEL_ID`.
2. Pixel → Settings → **Generate access token** for the **Conversions API**. Put in `META_CAPI_ACCESS_TOKEN`.
3. While building, also set `META_TEST_EVENT_CODE=TEST12345` so events show up in the Events Manager *Test Events* tab. Remove this for production.
4. Marketing API access:
   - Business Manager → System Users → create a System User with `Admin` access to the ad account.
   - Generate a long-lived token with scopes `ads_management`, `ads_read`, `business_management`. Put in `META_ACCESS_TOKEN`.
   - Set `META_AD_ACCOUNT_ID=act_XXXXXXXXXXXXX`.
   - `META_APP_ID` + `META_APP_SECRET` from your Meta App.
5. **Verify CAPI is firing:** load the landing page in incognito, then check Events Manager → Test Events. You should see PageView arriving server-side within ~30s. **Do a test purchase** with Stripe test card and confirm `Purchase` event arrives server-side.

## 7. Cron secret

```bash
openssl rand -hex 32
```
Put the value in `CRON_SECRET` both locally and in the Vercel project env. The cron route requires `Authorization: Bearer <CRON_SECRET>`; Vercel Cron automatically sets this header.

## 8. Verify the build locally

```bash
pnpm typecheck
pnpm build
pnpm dev
```

Smoke test in the browser:
- Home page renders, variant flag resolves (check PostHog → Live events for `landing_variant_exposed`).
- Lead-magnet form sends the tracker email.
- Checkout opens Stripe, completes with test card, delivery email arrives, magic link downloads the PDF.
- Stripe → Webhooks → 200 OK.
- PostHog → Live events → `purchase_completed` appears.
- Meta Events Manager → Test Events → `Purchase` appears server-side with matching event_id (no dup).

## 9. Manually trigger the cron for 2–3 days

**Do not enable scheduled cron until you've run it manually and read the journal entries.**

```bash
# from any machine with internet:
curl -X GET "https://your-domain.com/api/cron/optimize?dryRun=1" \
  -H "Authorization: Bearer $CRON_SECRET"
```

For the first 2–3 days, run with `dryRun=1`. Read `products/acid-reflux-ebook/state/journal.md` after each run. Verify:
- The data it pulled looks right (spend, impressions, CVR per variant).
- The decisions it *would have* made look sane.
- No escalations fire that shouldn't.

When you're happy, drop `dryRun=1` (still with bearer auth) to make one real-run manually. Re-check the journal.

Local dry-run (no need to deploy):
```bash
pnpm cron:dry-run
```

## 10. Enable scheduled cron

The `vercel.json` schedule is `0 10 * * *` (10:00 UTC = 06:00 EDT / 05:00 EST). Edit if you want a different time. Push to main, Vercel picks it up automatically.

Verify in Vercel → Crons → see the next scheduled run. After it fires, check journal + state/runs/<date>.json.

## 11. Day-1 launch sequence

1. Approve the 3 ad creative briefs in [`../ads/`](../ads/) — get a human (not the cron) to gut-check copy against [`../COMPLIANCE.md`](../COMPLIANCE.md).
2. Upload 4–6 variants per angle to Meta. Name them per the convention in [`../ads/README.md`](../ads/README.md) — the cron parses these names.
3. Set each ad set's daily budget to `launchBudgetPerAdSet` ($75 default).
4. Confirm cron's daily budget cap covers them all (default $200/day across the product). If over, the cron will pause everything in panic.
5. Set the PostHog feature flag rollout: 50/50 control vs v1.
6. Turn ads on. Watch the next morning's journal entry.

## What can go wrong (and what the cron will do)

| Symptom | Cron behaviour |
|---|---|
| Meta API returns 401 | Escalates `missing-source`, continues with no Meta data, no changes attempted |
| Stripe API rate-limit | Same — escalates, continues with empty stats |
| `LOOP.md` missing/invalid | **Refuses to run.** Returns 500. Fix and re-trigger. |
| Daily spend cap breached | Pauses all ad sets immediately, escalates `budget-cap-hit` |
| Two consecutive cron runs error | Heartbeat goes stale (>26h). You won't be alerted yet — set up a Vercel monitor on the heartbeat file or watch the journal |
| Account disabled | Escalates `account-disabled`, does not retry. Manual intervention required. |

## What the cron will NOT do

- Create new ads, ad sets, campaigns, audiences, or pixels.
- Edit landing-page copy or deploy code.
- Spend money beyond `dailyBudgetCap`.
- Make changes if `LOOP.md` is missing or invalid.
- Mutate PostHog experiment payloads (only rollout percentages).
- Send refunds or contact customers.

If any of that needs doing, the cron writes an escalation and waits for you.
