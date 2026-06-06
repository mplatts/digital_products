import { NextResponse } from "next/server";
import { z } from "zod";
import {
  sendCapiInitiateCheckout,
  sendCapiLead,
  sendCapiPageView,
} from "@/lib/analytics/capi";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";

const schema = z.object({
  event: z.enum(["PageView", "Lead", "InitiateCheckout", "Purchase"]),
  eventId: z.string().uuid(),
  value: z.number().optional(),
  currency: z.string().optional(),
  variant: z.string().optional(),
  email: z.string().email().optional(),
});

export async function POST(req: Request) {
  let body;
  try {
    body = schema.parse(await req.json());
  } catch {
    return NextResponse.json({ error: "Invalid body" }, { status: 400 });
  }

  const ip =
    req.headers.get("x-forwarded-for")?.split(",")[0]?.trim() ||
    req.headers.get("x-real-ip") ||
    null;
  const userAgent = req.headers.get("user-agent");
  const cookieHeader = req.headers.get("cookie") || "";
  const fbp = /(?:^|;\s*)_fbp=([^;]+)/.exec(cookieHeader)?.[1] ?? null;
  const fbc = /(?:^|;\s*)_fbc=([^;]+)/.exec(cookieHeader)?.[1] ?? null;
  const sourceUrl = req.headers.get("referer") ?? undefined;
  const user = { ip, userAgent, fbp, fbc };

  switch (body.event) {
    case "PageView":
      await sendCapiPageView({ eventId: body.eventId, user, sourceUrl });
      break;
    case "Lead":
      if (body.email) {
        await sendCapiLead({
          eventId: body.eventId,
          email: body.email,
          variant: body.variant ?? "control",
          user,
          sourceUrl,
        });
      }
      break;
    case "InitiateCheckout":
      await sendCapiInitiateCheckout({
        eventId: body.eventId,
        variant: body.variant ?? "control",
        user,
        sourceUrl,
      });
      break;
    case "Purchase":
      // Purchase events are sent server-side from the Stripe webhook only.
      // Client beacons for Purchase are ignored to avoid duplicates.
      break;
  }

  return NextResponse.json({ ok: true });
}
