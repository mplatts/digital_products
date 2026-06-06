"use client";

import { Button } from "@/components/ui/Button";
import { track, usePostHogVariant } from "@/components/analytics/PostHogProvider";
import { Events } from "@/lib/analytics/events";
import { COPY } from "./copy";

export function Hero() {
  const { variant } = usePostHogVariant();
  const copy = COPY[variant].hero;

  // Pre-launch: the single conversion is the free map opt-in. No checkout yet.
  const onPrimary = () => {
    track(Events.ctaClickLeadMagnet, { variant, position: "hero" });
    const el = document.getElementById("lead-magnet");
    el?.scrollIntoView({ behavior: "smooth" });
    el?.querySelector<HTMLInputElement>('input[type="email"]')?.focus({ preventScroll: true });
  };

  const onSecondary = () => {
    track(Events.ctaClickPrimary, { variant, position: "hero-secondary" });
    document.getElementById("whats-inside")?.scrollIntoView({ behavior: "smooth" });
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
          <Button size="lg" onClick={onPrimary}>
            {copy.primaryCta}
          </Button>
          <Button size="lg" variant="ghost" onClick={onSecondary}>
            {copy.secondaryCta}
          </Button>
        </div>
        <p className="mt-5 text-sm text-[var(--color-muted-foreground)]">
          Free one-page map. No payment. The full atlas is on the way — map-list subscribers hear first.
        </p>
      </div>
    </section>
  );
}
