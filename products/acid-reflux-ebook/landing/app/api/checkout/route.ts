import { NextResponse } from "next/server";
import { z } from "zod";
import { stripe, priceId } from "@/lib/stripe";
import { siteUrl } from "@/lib/utils";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";

const schema = z.object({
  variant: z.string().default("control"),
  source: z.string().optional(),
  posthogDistinctId: z.string().optional(),
});

export async function POST(req: Request) {
  let parsed;
  try {
    parsed = schema.parse(await req.json());
  } catch {
    return NextResponse.json({ error: "Invalid request" }, { status: 400 });
  }

  try {
    const session = await stripe().checkout.sessions.create({
      mode: "payment",
      payment_method_types: ["card"],
      line_items: [{ price: priceId(), quantity: 1 }],
      allow_promotion_codes: true,
      billing_address_collection: "auto",
      success_url: siteUrl("/thank-you?session_id={CHECKOUT_SESSION_ID}"),
      cancel_url: siteUrl("/?canceled=1"),
      metadata: {
        variant: parsed.variant,
        source: parsed.source ?? "",
        posthog_distinct_id: parsed.posthogDistinctId ?? "",
      },
      client_reference_id: parsed.posthogDistinctId,
    });
    return NextResponse.json({ url: session.url });
  } catch (err) {
    const message = err instanceof Error ? err.message : "Stripe error";
    return NextResponse.json({ error: message }, { status: 500 });
  }
}
