# Email — `acid-reflux-ebook`

Three sequences, sent via Resend + react.email templates rendered server-side from the landing app's `/lib/email/`.

| Sequence | Trigger | Goal |
|---|---|---|
| **Lead nurture** (5 emails / 7 days) | Trigger-tracker opt-in submitted | Build trust, soft-pitch the ebook on email 3, hard-CTA on email 5 |
| **Post-purchase delivery** (1 email, immediate) | Stripe `checkout.session.completed` webhook fires | Deliver signed magic-link to the PDF + EPUB. Critical path. |
| **Post-purchase nurture** (3 emails / 14 days) | Day 1, 4, 14 after purchase | Reduce refund risk, ask for testimonial, tee up future $47 plan |

## Compliance gates (read [`../COMPLIANCE.md`](../COMPLIANCE.md) first)

Every email is bound by the same rules as ads + landing. Specifically:

- No "cure / treat / heal / guaranteed"
- "Educational content. Not medical advice." footer on every send
- Unsubscribe link (CAN-SPAM) on every send
- Physical address in footer (your business mailing address — required by CAN-SPAM and Resend won't send without one)
- No medication callouts; if you mention antacids, say "antacid I personally used to take"

## Sender identity

```
From: Matt <matt@<your-product-domain>.com>
Reply-To: matt@<your-product-domain>.com
```

Real human, real reply-to. The deliverability difference vs `noreply@` is measurable (15–25% in our space).

## Files

```
email/
├── README.md                          ← this file
├── lead-nurture/
│   ├── 01-welcome.md                  ← day 0, 10 min after opt-in
│   ├── 02-the-mistake.md              ← day 1
│   ├── 03-soft-pitch.md               ← day 3
│   ├── 04-the-mechanics.md            ← day 5
│   └── 05-hard-cta.md                 ← day 7
├── post-purchase/
│   ├── delivery.md                    ← immediate
│   ├── 01-day-1-checkin.md            ← day 1 after purchase
│   ├── 02-day-4-testimonial-ask.md    ← day 4 after purchase
│   └── 03-day-14-upsell-tease.md      ← day 14 after purchase
└── transactional/
    └── lead-magnet-delivery.md        ← immediate, free PDF download link
```

The cron does **not** edit emails. Email copy is committed to git and changed via PR. The cron only tracks deliverability (sent, opened, clicked) and refund correlation.
