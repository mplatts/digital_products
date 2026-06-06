"use client";

import { usePostHogVariant } from "@/components/analytics/PostHogProvider";
import { COPY } from "./copy";

export function WhatsInside() {
  const { variant } = usePostHogVariant();
  const { promise } = COPY[variant];
  return (
    <section id="whats-inside" className="px-6 py-16 scroll-mt-8">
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
          Educational research synthesis, not medical advice. SIBO needs a clinician to diagnose
          and treat. The atlas describes what the research and recovery stories show — it does not
          tell you what to take. Bring it to your doctor.
        </p>
      </div>
    </section>
  );
}
