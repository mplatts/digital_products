import { NextResponse } from "next/server";
import { z } from "zod";
import { sendLeadMagnetEmail } from "@/lib/email/send";
import { signDownloadToken } from "@/lib/blob";
import { siteUrl, emailDomain } from "@/lib/utils";
import { captureLead } from "@/lib/analytics/posthog-server";
import { serverEnv } from "@/lib/env";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";

const schema = z.object({
  email: z.string().email(),
  variant: z.string().default("control"),
  posthogDistinctId: z.string().optional(),
});

/**
 * Pre-launch waitlist capture for the free SIBO Recovery Map.
 *
 * This is intentionally tolerant of missing infrastructure: the page ships
 * before Resend/Blob/PostHog are wired, and a valid signup must NEVER 500
 * just because delivery isn't configured yet. Every dependency is best-effort.
 *
 * Durable store of record = PostHog persons (captureLead). Until PostHog is
 * wired, leads are written to the server log so none are silently lost.
 * See products/sibo-stories/TODO.md → "Landing page / funnel" for the wiring
 * gate that must be done before pointing paid traffic here.
 */
export async function POST(req: Request) {
  let parsed;
  try {
    parsed = schema.parse(await req.json());
  } catch {
    return NextResponse.json({ error: "Please enter a valid email address." }, { status: 400 });
  }

  // Always capture the lead. PostHog no-ops gracefully if unconfigured.
  const capture = captureLead({
    distinctId: parsed.posthogDistinctId ?? parsed.email,
    variant: parsed.variant,
    emailDomain: emailDomain(parsed.email),
  }).catch((e) => console.error("[api/lead] capture failed:", e));

  // Attempt to email the map only when delivery is actually wired. The signed
  // download link needs CRON_SECRET (HMAC) + Blob + Resend; skip cleanly if any
  // is absent rather than throwing.
  const canDeliver =
    Boolean(serverEnv.CRON_SECRET) && Boolean(serverEnv.RESEND_API_KEY);

  let delivery: Promise<unknown> = Promise.resolve();
  if (canDeliver) {
    try {
      const { token } = signDownloadToken({
        customerId: parsed.email,
        stripeSessionId: "lead-magnet",
        variant: parsed.variant,
      });
      const downloadUrl = siteUrl(`/api/download/${token}?asset=map`);
      delivery = sendLeadMagnetEmail(parsed.email, downloadUrl).catch((e) =>
        console.error("[api/lead] map email failed:", e),
      );
    } catch (e) {
      console.error("[api/lead] token signing failed:", e);
    }
  } else {
    console.info(
      `[api/lead] waitlist signup (delivery not yet wired): ${parsed.email} variant=${parsed.variant}`,
    );
  }

  await Promise.allSettled([capture, delivery]);
  return NextResponse.json({ ok: true });
}
