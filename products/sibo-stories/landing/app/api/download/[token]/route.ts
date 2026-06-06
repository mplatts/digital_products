import { NextResponse } from "next/server";
import { head } from "@vercel/blob";
import { verifyDownloadToken } from "@/lib/blob";
import { serverEnv } from "@/lib/env";
import { captureMagicLinkClicked } from "@/lib/analytics/posthog-server";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";

const ASSET_PATHS: Record<string, string> = {
  ebook: serverEnv.BLOB_EBOOK_PATH || "ebooks/sibo-pattern-atlas-v1.pdf",
  map: "lead-magnet/sibo-recovery-map.pdf",
};

export async function GET(
  req: Request,
  { params }: { params: Promise<{ token: string }> },
) {
  const { token } = await params;
  const url = new URL(req.url);
  const asset = url.searchParams.get("asset") ?? "ebook";
  const path = ASSET_PATHS[asset];
  if (!path) return NextResponse.json({ error: "Unknown asset" }, { status: 404 });

  const result = verifyDownloadToken(token);
  if (!result.ok || !result.payload) {
    return NextResponse.json({ error: `Invalid or expired link (${result.reason})` }, { status: 410 });
  }

  try {
    const blob = await head(path);
    const downloadUrl = blob.downloadUrl;

    // Fire-and-forget analytics
    void captureMagicLinkClicked({
      distinctId: result.payload.customerId,
      variant: result.payload.variant,
      hoursSinceSend: 0,
    });

    return NextResponse.redirect(downloadUrl, 302);
  } catch (err) {
    console.error("[api/download] head failed", err);
    return NextResponse.json({ error: "File not found" }, { status: 404 });
  }
}
