"use client";

import { usePostHogVariant } from "@/components/analytics/PostHogProvider";
import { COPY } from "./copy";

export function WhatsInside() {
  const { variant } = usePostHogVariant();
  const { promise } = COPY[variant];
  return (
    <section className="px-6 py-16">
      <div className="mx-auto max-w-2xl">
        <h2 className="font-serif text-3xl md:text-4xl tracking-tight">{promise.title}</h2>
        <ul className="mt-7 space-y-4">
          {promise.bullets.map((b, i) => (
            <li key={i} className="flex gap-3">
              <span
                aria-hidden
                className="mt-2 inline-block h-1.5 w-1.5 shrink-0 rounded-full bg-[var(--color-accent)]"
              />
              <span className="text-base md:text-lg">{b}</span>
            </li>
          ))}
        </ul>
        <p className="mt-8 text-sm text-[var(--color-muted-foreground)]">
          Personal experience, not medical advice. If you're on prescription medication, work with
          your doctor before changing anything.
        </p>
      </div>
    </section>
  );
}
