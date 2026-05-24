import { NextResponse } from "next/server";
import { z } from "zod";
import { sendLeadMagnetEmail } from "@/lib/email/send";
import { signDownloadToken } from "@/lib/blob";
import { siteUrl, emailDomain } from "@/lib/utils";
import { captureLead } from "@/lib/analytics/posthog-server";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";

const schema = z.object({
  email: z.string().email(),
  variant: z.string().default("control"),
  posthogDistinctId: z.string().optional(),
});

export async function POST(req: Request) {
  let parsed;
  try {
    parsed = schema.parse(await req.json());
  } catch {
    return NextResponse.json({ error: "Invalid email" }, { status: 400 });
  }

  try {
    const { token, expiresAt } = signDownloadToken({
      customerId: parsed.email,
      stripeSessionId: "lead-magnet",
      variant: parsed.variant,
    });
    void expiresAt;
    const downloadUrl = siteUrl(`/api/download/${token}?asset=tracker`);

    await Promise.allSettled([
      sendLeadMagnetEmail(parsed.email, downloadUrl),
      captureLead({
        distinctId: parsed.posthogDistinctId ?? parsed.email,
        variant: parsed.variant,
        emailDomain: emailDomain(parsed.email),
      }),
    ]);

    return NextResponse.json({ ok: true });
  } catch (err) {
    const message = err instanceof Error ? err.message : "Server error";
    console.error("[api/lead]", message);
    return NextResponse.json({ error: "Couldn't send the email. Try again." }, { status: 500 });
  }
}
