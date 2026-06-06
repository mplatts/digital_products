import "server-only";
import crypto from "node:crypto";
import { head } from "@vercel/blob";
import { serverEnv, requireServer } from "./env";

const TOKEN_TTL_DAYS = 30;

/**
 * Issue a signed magic link that proxies through our /api/download route.
 * The route validates the HMAC, checks expiry, fetches a fresh short-lived
 * download URL from Vercel Blob, and 302s the user to it.
 *
 * We don't hand out the raw Blob URL because:
 *   (a) the buyer can re-download for 30 days without us having to mint
 *       new URLs;
 *   (b) we get a chance to fire the magic_link_clicked PostHog event.
 */
export function signDownloadToken(payload: {
  customerId: string;
  stripeSessionId: string;
  variant: string;
}): { token: string; expiresAt: number } {
  const secret = requireServer("CRON_SECRET"); // reused as HMAC secret
  const expiresAt = Date.now() + TOKEN_TTL_DAYS * 24 * 60 * 60 * 1000;
  const body = `${payload.customerId}.${payload.stripeSessionId}.${payload.variant}.${expiresAt}`;
  const sig = crypto.createHmac("sha256", secret).update(body).digest("base64url");
  const token = Buffer.from(`${body}.${sig}`, "utf8").toString("base64url");
  return { token, expiresAt };
}

export function verifyDownloadToken(token: string): {
  ok: boolean;
  reason?: string;
  payload?: { customerId: string; stripeSessionId: string; variant: string; expiresAt: number };
} {
  try {
    const secret = requireServer("CRON_SECRET");
    const decoded = Buffer.from(token, "base64url").toString("utf8");
    const parts = decoded.split(".");
    if (parts.length !== 5) return { ok: false, reason: "malformed" };
    const [customerId, stripeSessionId, variant, expiresAtStr, sig] = parts;
    const body = `${customerId}.${stripeSessionId}.${variant}.${expiresAtStr}`;
    const expected = crypto.createHmac("sha256", secret).update(body).digest("base64url");
    if (!crypto.timingSafeEqual(Buffer.from(sig), Buffer.from(expected))) {
      return { ok: false, reason: "bad-signature" };
    }
    const expiresAt = Number(expiresAtStr);
    if (Number.isNaN(expiresAt) || expiresAt < Date.now()) {
      return { ok: false, reason: "expired" };
    }
    return {
      ok: true,
      payload: { customerId, stripeSessionId, variant, expiresAt },
    };
  } catch {
    return { ok: false, reason: "decode-failed" };
  }
}

/** Confirm the configured ebook file exists in Blob, fail loud if not. */
export async function getEbookBlob() {
  const path = serverEnv.BLOB_EBOOK_PATH;
  if (!path) throw new Error("BLOB_EBOOK_PATH not configured");
  return head(path);
}
