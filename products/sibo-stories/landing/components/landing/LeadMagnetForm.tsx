"use client";

import { useState } from "react";
import { useForm } from "react-hook-form";
import { zodResolver } from "@hookform/resolvers/zod";
import { z } from "zod";
import { Button } from "@/components/ui/Button";
import { track, usePostHogVariant } from "@/components/analytics/PostHogProvider";
import { trackPixel } from "@/components/analytics/MetaPixel";
import { Events } from "@/lib/analytics/events";

const schema = z.object({
  email: z.string().email("Please enter a valid email address."),
});
type Form = z.infer<typeof schema>;

export function LeadMagnetForm() {
  const { variant } = usePostHogVariant();
  const [done, setDone] = useState(false);
  const [serverError, setServerError] = useState<string | null>(null);
  const {
    register,
    handleSubmit,
    formState: { errors, isSubmitting },
  } = useForm<Form>({ resolver: zodResolver(schema) });

  const onSubmit = async (values: Form) => {
    setServerError(null);
    try {
      const r = await fetch("/api/lead", {
        method: "POST",
        headers: { "content-type": "application/json" },
        body: JSON.stringify({ ...values, variant }),
      });
      if (!r.ok) {
        const j = (await r.json().catch(() => ({}))) as { error?: string };
        setServerError(j.error || "Something went wrong. Try again.");
        return;
      }
      track(Events.leadMagnetSubmitted, {
        variant,
        email_domain: values.email.split("@")[1]?.toLowerCase() ?? "",
      });
      trackPixel("Lead", { value: 0, currency: "USD", variant });
      setDone(true);
    } catch {
      setServerError("Network issue. Try again.");
    }
  };

  if (done) {
    return (
      <section id="lead-magnet" className="px-6 py-16">
        <div className="mx-auto max-w-xl rounded-[var(--radius)] border border-[var(--color-border)] bg-[var(--color-muted)] p-8 text-center">
          <h2 className="font-serif text-2xl">You're on the map list.</h2>
          <p className="mt-3 text-[var(--color-muted-foreground)]">
            The SIBO Recovery Map should arrive within a minute. If it's not there, check
            promotions, then reply to it — a real human reads the replies.
          </p>
        </div>
      </section>
    );
  }

  return (
    <section id="lead-magnet" className="px-6 py-16">
      <div className="mx-auto max-w-xl">
        <h2 className="font-serif text-3xl md:text-4xl tracking-tight">
          Start with the free SIBO Recovery Map.
        </h2>
        <p className="mt-4 text-[var(--color-muted-foreground)]">
          A one-page overview of all ten recovery paths, ranked. No payment. You'll also get a
          short email series as the full atlas comes together — and first access when it ships.
          Unsubscribe any time.
        </p>
        <form className="mt-6 flex flex-col sm:flex-row gap-3" onSubmit={handleSubmit(onSubmit)}>
          <label htmlFor="email" className="sr-only">
            Email
          </label>
          <input
            id="email"
            type="email"
            inputMode="email"
            autoComplete="email"
            placeholder="you@somewhere.com"
            className="flex-1 h-12 rounded-[var(--radius)] border border-[var(--color-border)] bg-white px-4 text-base outline-none focus:border-[var(--color-ring)]"
            {...register("email")}
            aria-invalid={!!errors.email}
          />
          <Button type="submit" size="md" disabled={isSubmitting}>
            {isSubmitting ? "Sending…" : "Send me the map"}
          </Button>
        </form>
        {(errors.email || serverError) && (
          <p className="mt-2 text-sm text-red-600" role="alert">
            {errors.email?.message ?? serverError}
          </p>
        )}
        <p className="mt-3 text-xs text-[var(--color-muted-foreground)]">
          We email you the map plus a short series. No spam. One-click unsubscribe. Educational
          content, not medical advice.
        </p>
      </div>
    </section>
  );
}
