import { NextResponse } from "next/server";
import type Stripe from "stripe";
import { stripe, webhookSecret } from "@/lib/stripe";
import { signDownloadToken } from "@/lib/blob";
import { sendDeliveryEmail } from "@/lib/email/send";
import { siteUrl } from "@/lib/utils";
import { capturePurchase, captureRefund } from "@/lib/analytics/posthog-server";
import { sendCapiPurchase } from "@/lib/analytics/capi";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";

export async function POST(req: Request) {
  const sig = req.headers.get("stripe-signature");
  if (!sig) return NextResponse.json({ error: "Missing signature" }, { status: 400 });

  const raw = await req.text();
  let event: Stripe.Event;
  try {
    event = stripe().webhooks.constructEvent(raw, sig, webhookSecret());
  } catch (err) {
    const message = err instanceof Error ? err.message : "Bad signature";
    return NextResponse.json({ error: message }, { status: 400 });
  }

  try {
    switch (event.type) {
      case "checkout.session.completed": {
        const session = event.data.object as Stripe.Checkout.Session;
        await handlePaid(session);
        break;
      }
      case "charge.refunded": {
        const charge = event.data.object as Stripe.Charge;
        await handleRefund(charge);
        break;
      }
      default:
        // ignore other event types
        break;
    }
    return NextResponse.json({ received: true });
  } catch (err) {
    // Return 500 so Stripe retries — but log enough to debug
    console.error("[stripe-webhook]", event.type, err);
    return NextResponse.json({ error: "handler failed" }, { status: 500 });
  }
}

async function handlePaid(session: Stripe.Checkout.Session) {
  const email = session.customer_details?.email ?? session.customer_email;
  if (!email) {
    console.error("[stripe-webhook] missing email on session", session.id);
    return;
  }

  const variant = (session.metadata?.variant as string) || "control";
  const posthogDistinctId =
    (session.metadata?.posthog_distinct_id as string) || session.client_reference_id || undefined;
  const amount = (session.amount_total ?? 0) / 100;
  const currency = (session.currency ?? "usd").toUpperCase();

  const { token, expiresAt } = signDownloadToken({
    customerId: typeof session.customer === "string" ? session.customer : email,
    stripeSessionId: session.id,
    variant,
  });
  const downloadUrl = siteUrl(`/api/download/${token}`);

  await Promise.allSettled([
    sendDeliveryEmail(email, downloadUrl, expiresAt),
    capturePurchase({
      distinctId: posthogDistinctId ?? email,
      amount,
      currency,
      variant,
      emailDomain: email.split("@")[1]?.toLowerCase() ?? "",
    }),
    sendCapiPurchase({
      eventId: session.id,
      email,
      amount,
      currency,
      variant,
    }),
  ]);
}

async function handleRefund(charge: Stripe.Charge) {
  const email = charge.billing_details?.email ?? charge.receipt_email ?? "";
  const amount = (charge.amount_refunded ?? 0) / 100;
  const variant = (charge.metadata?.variant as string) || "control";
  const created = charge.created * 1000;
  const daysSincePurchase = Math.floor((Date.now() - created) / (1000 * 60 * 60 * 24));

  await captureRefund({
    distinctId: email || charge.id,
    amount,
    variant,
    daysSincePurchase,
    reason: (charge.refunds?.data[0]?.reason as string) || "unknown",
  });
}
