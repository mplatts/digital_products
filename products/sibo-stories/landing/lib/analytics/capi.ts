import "server-only";
import crypto from "node:crypto";
import { serverEnv } from "@/lib/env";

/**
 * Meta Conversions API (CAPI) — server-side mirror of the client Pixel.
 * Every event sends the same `eventId` as the client Pixel so Meta dedups.
 *
 * If pixel/token are missing, every send is a no-op. The site stays bookable.
 */

const META_API_VERSION = "v23.0";

function hash(value: string | undefined | null): string | undefined {
  if (!value) return undefined;
  return crypto.createHash("sha256").update(value.trim().toLowerCase()).digest("hex");
}

type UserData = {
  email?: string;
  ip?: string | null;
  userAgent?: string | null;
  fbp?: string | null;
  fbc?: string | null;
};

function buildUserData(u: UserData) {
  return {
    em: u.email ? [hash(u.email)] : undefined,
    client_ip_address: u.ip ?? undefined,
    client_user_agent: u.userAgent ?? undefined,
    fbp: u.fbp ?? undefined,
    fbc: u.fbc ?? undefined,
  };
}

async function send(payload: {
  eventName: "PageView" | "Lead" | "InitiateCheckout" | "Purchase";
  eventId: string;
  value?: number;
  currency?: string;
  user: UserData;
  custom?: Record<string, unknown>;
  sourceUrl?: string;
}) {
  const pixelId = process.env.NEXT_PUBLIC_META_PIXEL_ID;
  const token = serverEnv.META_CAPI_ACCESS_TOKEN;
  if (!pixelId || !token) return;

  const body = {
    data: [
      {
        event_name: payload.eventName,
        event_time: Math.floor(Date.now() / 1000),
        event_id: payload.eventId,
        event_source_url: payload.sourceUrl,
        action_source: "website",
        user_data: buildUserData(payload.user),
        custom_data: {
          ...(payload.value !== undefined ? { value: payload.value } : {}),
          ...(payload.currency ? { currency: payload.currency } : {}),
          ...(payload.custom ?? {}),
        },
      },
    ],
    ...(serverEnv.META_TEST_EVENT_CODE
      ? { test_event_code: serverEnv.META_TEST_EVENT_CODE }
      : {}),
  };

  try {
    await fetch(`https://graph.facebook.com/${META_API_VERSION}/${pixelId}/events`, {
      method: "POST",
      headers: { "content-type": "application/json" },
      body: JSON.stringify({ ...body, access_token: token }),
    });
  } catch (err) {
    console.error("[capi]", payload.eventName, err);
  }
}

export async function sendCapiPageView(opts: {
  eventId: string;
  user: UserData;
  sourceUrl?: string;
}) {
  return send({ eventName: "PageView", ...opts });
}

export async function sendCapiLead(opts: {
  eventId: string;
  email: string;
  variant: string;
  user: Omit<UserData, "email">;
  sourceUrl?: string;
}) {
  return send({
    eventName: "Lead",
    eventId: opts.eventId,
    value: 0,
    currency: "USD",
    user: { ...opts.user, email: opts.email },
    custom: { variant: opts.variant },
    sourceUrl: opts.sourceUrl,
  });
}

export async function sendCapiInitiateCheckout(opts: {
  eventId: string;
  variant: string;
  user: UserData;
  sourceUrl?: string;
}) {
  return send({
    eventName: "InitiateCheckout",
    eventId: opts.eventId,
    value: 19,
    currency: "USD",
    user: opts.user,
    custom: { variant: opts.variant },
    sourceUrl: opts.sourceUrl,
  });
}

export async function sendCapiPurchase(opts: {
  eventId: string;
  email: string;
  amount: number;
  currency: string;
  variant: string;
}) {
  return send({
    eventName: "Purchase",
    eventId: opts.eventId,
    value: opts.amount,
    currency: opts.currency,
    user: { email: opts.email },
    custom: { variant: opts.variant },
  });
}
