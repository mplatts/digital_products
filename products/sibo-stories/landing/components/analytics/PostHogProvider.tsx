"use client";

import { useEffect, useState, createContext, useContext, type ReactNode } from "react";
import posthog from "posthog-js";
import { clientEnv } from "@/lib/env";
import { Events, VariantFlag, type Variant } from "@/lib/analytics/events";

type Ctx = {
  variant: Variant;
  ready: boolean;
};

const PostHogCtx = createContext<Ctx>({ variant: "control", ready: false });

export function usePostHogVariant() {
  return useContext(PostHogCtx);
}

export function PostHogProvider({ children }: { children: ReactNode }) {
  const [variant, setVariant] = useState<Variant>("control");
  const [ready, setReady] = useState(false);

  useEffect(() => {
    if (!clientEnv.NEXT_PUBLIC_POSTHOG_KEY) return;
    if (typeof window === "undefined") return;

    posthog.init(clientEnv.NEXT_PUBLIC_POSTHOG_KEY, {
      api_host: clientEnv.NEXT_PUBLIC_POSTHOG_HOST,
      capture_pageview: true,
      capture_pageleave: true,
      person_profiles: "identified_only",
      bootstrap: {
        featureFlags: { [VariantFlag]: "control" },
      },
      loaded: (ph) => {
        ph.onFeatureFlags(() => {
          const v = (ph.getFeatureFlag(VariantFlag) as Variant) ?? "control";
          setVariant(v);
          setReady(true);
          ph.capture(Events.variantExposed, { variant: v, flag_key: VariantFlag });
        });
      },
    });

    return () => {
      try {
        posthog.reset();
      } catch {
        /* ignore — browser teardown */
      }
    };
  }, []);

  return <PostHogCtx.Provider value={{ variant, ready }}>{children}</PostHogCtx.Provider>;
}

/** Imperative event capture for use inside client components. */
export function track(event: string, properties?: Record<string, unknown>) {
  if (typeof window === "undefined") return;
  try {
    posthog.capture(event, properties);
  } catch {
    /* swallow — analytics must never break the page */
  }
}
