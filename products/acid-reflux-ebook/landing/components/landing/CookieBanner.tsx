"use client";

import { useEffect, useState } from "react";
import { Button } from "@/components/ui/Button";

const KEY = "are_cookie_consent_v1";

export function CookieBanner() {
  const [show, setShow] = useState(false);

  useEffect(() => {
    if (typeof window === "undefined") return;
    if (window.localStorage.getItem(KEY)) return;
    setShow(true);
  }, []);

  if (!show) return null;

  const accept = (consent: "all" | "essential") => {
    window.localStorage.setItem(KEY, consent);
    setShow(false);
  };

  return (
    <div
      role="dialog"
      aria-label="Cookie consent"
      className="fixed inset-x-3 bottom-3 z-50 mx-auto max-w-2xl rounded-[var(--radius)] border border-[var(--color-border)] bg-white p-4 md:p-5 shadow-[var(--shadow-card)]"
    >
      <p className="text-sm text-[var(--color-foreground)]">
        We use cookies for analytics and ads measurement. You can accept all or just the
        essentials needed to run the site.
      </p>
      <div className="mt-3 flex flex-wrap gap-2">
        <Button size="sm" onClick={() => accept("all")}>
          Accept all
        </Button>
        <Button size="sm" variant="secondary" onClick={() => accept("essential")}>
          Essentials only
        </Button>
      </div>
    </div>
  );
}
