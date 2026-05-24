"use client";

import { Button } from "@/components/ui/Button";
import { track, usePostHogVariant } from "@/components/analytics/PostHogProvider";
import { trackPixel } from "@/components/analytics/MetaPixel";
import { Events } from "@/lib/analytics/events";
import { COPY } from "./copy";
import { useTransition } from "react";

export function Hero() {
  const { variant } = usePostHogVariant();
  const copy = COPY[variant].hero;
  const [pending, startTransition] = useTransition();

  const onBuy = () => {
    track(Events.ctaClickPrimary, { variant, position: "hero" });
    trackPixel("InitiateCheckout", { value: 19, currency: "USD", variant });
    startTransition(async () => {
      try {
        const r = await fetch("/api/checkout", {
          method: "POST",
          headers: { "content-type": "application/json" },
          body: JSON.stringify({ variant, source: "hero" }),
        });
        const data = (await r.json()) as { url?: string; error?: string };
        if (data.url) window.location.assign(data.url);
        else alert(data.error || "Couldn't start checkout. Try again in a moment.");
      } catch {
        alert("Network issue. Try again.");
      }
    });
  };

  const onLeadMagnet = () => {
    track(Events.ctaClickLeadMagnet, { variant, position: "hero" });
    document.getElementById("lead-magnet")?.scrollIntoView({ behavior: "smooth" });
  };

  return (
    <section className="px-6 pt-14 pb-12 md:pt-24 md:pb-20">
      <div className="mx-auto max-w-3xl text-center">
        <p className="text-xs uppercase tracking-[0.18em] text-[var(--color-muted-foreground)]">
          {copy.eyebrow}
        </p>
        <h1 className="mt-5 font-serif text-4xl md:text-6xl leading-[1.05] tracking-tight">
          {copy.headline}
        </h1>
        <p className="mt-6 text-lg md:text-xl text-[var(--color-muted-foreground)] mx-auto prose-narrow">
          {copy.subhead}
        </p>
        <div className="mt-9 flex flex-col sm:flex-row items-center justify-center gap-3">
          <Button size="lg" onClick={onBuy} disabled={pending} aria-busy={pending}>
            {pending ? "Opening checkout…" : copy.primaryCta}
          </Button>
          <Button size="lg" variant="ghost" onClick={onLeadMagnet}>
            {copy.secondaryCta} →
          </Button>
        </div>
        <p className="mt-5 text-sm text-[var(--color-muted-foreground)]">
          30-day refund, no questions. PDF + EPUB delivered by email.
        </p>
      </div>
    </section>
  );
}
