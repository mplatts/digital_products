"use client";

import { usePostHogVariant } from "@/components/analytics/PostHogProvider";
import { COPY } from "./copy";

export function SocialProof() {
  const { variant } = usePostHogVariant();
  return (
    <section className="px-6 py-6 border-y border-[var(--color-border)] bg-[var(--color-muted)]/40">
      <p className="mx-auto max-w-2xl text-center text-sm text-[var(--color-muted-foreground)]">
        {COPY[variant].socialProof}
      </p>
    </section>
  );
}
