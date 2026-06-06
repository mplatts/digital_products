"use client";

import Script from "next/script";
import { useEffect } from "react";
import { clientEnv } from "@/lib/env";

declare global {
  interface Window {
    fbq?: (...args: unknown[]) => void;
    _fbq?: unknown;
  }
}

/**
 * Client-side Meta Pixel. Pairs with server-side CAPI in /api/capi.
 * Every Pixel event sends the same event_id as its CAPI mirror so Meta dedups.
 */
export function MetaPixel() {
  const pixelId = clientEnv.NEXT_PUBLIC_META_PIXEL_ID;

  useEffect(() => {
    if (!pixelId || typeof window === "undefined" || !window.fbq) return;
    const eventId = crypto.randomUUID();
    window.fbq("track", "PageView", {}, { eventID: eventId });

    fetch("/api/capi", {
      method: "POST",
      headers: { "content-type": "application/json" },
      body: JSON.stringify({ event: "PageView", eventId, value: 0 }),
      keepalive: true,
    }).catch(() => {
      /* CAPI is best-effort */
    });
  }, [pixelId]);

  if (!pixelId) return null;

  return (
    <Script
      id="meta-pixel"
      strategy="afterInteractive"
      dangerouslySetInnerHTML={{
        __html: `
          !function(f,b,e,v,n,t,s){if(f.fbq)return;n=f.fbq=function(){
          n.callMethod?n.callMethod.apply(n,arguments):n.queue.push(arguments)};
          if(!f._fbq)f._fbq=n;n.push=n;n.loaded=!0;n.version='2.0';
          n.queue=[];t=b.createElement(e);t.async=!0;t.src=v;
          s=b.getElementsByTagName(e)[0];s.parentNode.insertBefore(t,s)}(window,
          document,'script','https://connect.facebook.net/en_US/fbevents.js');
          fbq('init', '${pixelId}');
        `,
      }}
    />
  );
}

/** Imperative pixel + CAPI fire for conversion-style events. */
export function trackPixel(
  event: "Lead" | "InitiateCheckout" | "Purchase",
  payload: { value?: number; currency?: string; [k: string]: unknown } = {},
) {
  if (typeof window === "undefined") return;
  const eventId = crypto.randomUUID();
  try {
    window.fbq?.("track", event, payload, { eventID: eventId });
  } catch {
    /* ignore */
  }
  fetch("/api/capi", {
    method: "POST",
    headers: { "content-type": "application/json" },
    body: JSON.stringify({ event, eventId, ...payload }),
    keepalive: true,
  }).catch(() => {
    /* ignore */
  });
}
