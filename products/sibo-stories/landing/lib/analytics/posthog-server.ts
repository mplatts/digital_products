import "server-only";
import { PostHog } from "posthog-node";
import { serverEnv } from "@/lib/env";
import { Events } from "./events";

let _client: PostHog | null = null;

function client(): PostHog | null {
  if (!serverEnv.POSTHOG_PROJECT_API_KEY) return null;
  if (!_client) {
    _client = new PostHog(serverEnv.POSTHOG_PROJECT_API_KEY, {
      host: process.env.NEXT_PUBLIC_POSTHOG_HOST || "https://us.i.posthog.com",
      flushAt: 1,
      flushInterval: 0,
    });
  }
  return _client;
}

async function shutdown(c: PostHog) {
  // Don't keep the lambda warm waiting for analytics
  try {
    await c.shutdown(2000);
  } catch {
    /* ignore */
  }
}

export async function capturePurchase(opts: {
  distinctId: string;
  amount: number;
  currency: string;
  variant: string;
  emailDomain: string;
}) {
  const c = client();
  if (!c) return;
  c.capture({
    distinctId: opts.distinctId,
    event: Events.purchaseCompleted,
    properties: {
      amount: opts.amount,
      currency: opts.currency,
      variant: opts.variant,
      email_domain: opts.emailDomain,
      $set_once: { first_purchase_at: new Date().toISOString() },
    },
  });
  await shutdown(c);
}

export async function captureRefund(opts: {
  distinctId: string;
  amount: number;
  variant: string;
  daysSincePurchase: number;
  reason: string;
}) {
  const c = client();
  if (!c) return;
  c.capture({
    distinctId: opts.distinctId,
    event: Events.refundIssued,
    properties: {
      amount: opts.amount,
      variant: opts.variant,
      days_since_purchase: opts.daysSincePurchase,
      reason: opts.reason,
    },
  });
  await shutdown(c);
}

export async function captureLead(opts: {
  distinctId: string;
  variant: string;
  emailDomain: string;
}) {
  const c = client();
  if (!c) return;
  c.capture({
    distinctId: opts.distinctId,
    event: Events.leadMagnetSubmitted,
    properties: {
      variant: opts.variant,
      email_domain: opts.emailDomain,
    },
  });
  await shutdown(c);
}

export async function captureMagicLinkClicked(opts: {
  distinctId: string;
  variant: string;
  hoursSinceSend: number;
}) {
  const c = client();
  if (!c) return;
  c.capture({
    distinctId: opts.distinctId,
    event: Events.magicLinkClicked,
    properties: { variant: opts.variant, hours_since_send: opts.hoursSinceSend },
  });
  await shutdown(c);
}
