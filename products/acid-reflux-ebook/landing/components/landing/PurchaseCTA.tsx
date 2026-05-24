"use client";

import { useTransition } from "react";
import { Button } from "@/components/ui/Button";
import { track, usePostHogVariant } from "@/components/analytics/PostHogProvider";
import { trackPixel } from "@/components/analytics/MetaPixel";
import { Events } from "@/lib/analytics/events";
import { COPY } from "./copy";

export function PurchaseCTA({ position }: { position: "midpage" | "footer" }) {
  const { variant } = usePostHogVariant();
  const copy = COPY[variant];
  const [pending, startTransition] = useTransition();

  const onBuy = () => {
    track(Events.ctaClickPrimary, { variant, position });
    trackPixel("InitiateCheckout", { value: 19, currency: "USD", variant });
    startTransition(async () => {
      const r = await fetch("/api/checkout", {
        method: "POST",
        headers: { "content-type": "application/json" },
        body: JSON.stringify({ variant, source: position }),
      });
      const data = (await r.json()) as { url?: string; error?: string };
      if (data.url) window.location.assign(data.url);
      else alert(data.error || "Couldn't start checkout.");
    });
  };

  return (
    <section className="px-6 py-16">
      <div className="mx-auto max-w-2xl rounded-[calc(var(--radius)*1.4)] border border-[var(--color-border)] bg-white p-8 md:p-12 text-center shadow-[var(--shadow-card)]">
        <div className="flex items-baseline justify-center gap-3">
          <span className="font-serif text-5xl tracking-tight">{copy.price.current}</span>
          {copy.price.original && (
            <span className="text-lg text-[var(--color-muted-foreground)] line-through">
              {copy.price.original}
            </span>
          )}
        </div>
        <p className="mt-2 text-sm text-[var(--color-muted-foreground)]">{copy.price.note}</p>
        <div className="mt-6 flex justify-center">
          <Button size="lg" onClick={onBuy} disabled={pending}>
            {pending ? "Opening checkout…" : copy.hero.primaryCta}
          </Button>
        </div>
        <p className="mt-4 text-xs text-[var(--color-muted-foreground)]">
          30-day refund · PDF + EPUB · Educational guide, not medical advice
        </p>
      </div>
    </section>
  );
}
