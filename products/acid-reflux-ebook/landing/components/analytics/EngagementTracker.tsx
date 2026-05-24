"use client";

import { useEffect, useRef } from "react";
import { track, usePostHogVariant } from "@/components/analytics/PostHogProvider";
import { Events } from "@/lib/analytics/events";

const SCROLL_MILESTONES = [25, 50, 75, 100] as const;
const DWELL_MILESTONES_SEC = [5, 15, 30, 60, 120] as const;
const IDLE_AFTER_MS = 30_000;

/**
 * Scroll-depth and active-dwell tracker.
 * Active-dwell pauses if the tab is hidden or the user has been idle >30s.
 */
export function EngagementTracker() {
  const { variant } = usePostHogVariant();
  const firedScroll = useRef(new Set<number>());
  const firedDwell = useRef(new Set<number>());
  const activeMs = useRef(0);
  const lastTick = useRef<number | null>(null);
  const lastActivity = useRef<number>(Date.now());

  useEffect(() => {
    const onScroll = () => {
      const docHeight = document.documentElement.scrollHeight - window.innerHeight;
      if (docHeight <= 0) return;
      const pct = Math.min(100, Math.round((window.scrollY / docHeight) * 100));
      for (const m of SCROLL_MILESTONES) {
        if (pct >= m && !firedScroll.current.has(m)) {
          firedScroll.current.add(m);
          track(Events.scrollDepth, {
            depth: m,
            viewport_height: window.innerHeight,
            doc_height: document.documentElement.scrollHeight,
            variant,
          });
        }
      }
    };

    const onActivity = () => {
      lastActivity.current = Date.now();
    };
    const tick = () => {
      const now = Date.now();
      const visible = document.visibilityState === "visible";
      const idle = now - lastActivity.current > IDLE_AFTER_MS;
      if (visible && !idle && lastTick.current !== null) {
        activeMs.current += now - lastTick.current;
      }
      lastTick.current = now;
      const seconds = Math.floor(activeMs.current / 1000);
      for (const m of DWELL_MILESTONES_SEC) {
        if (seconds >= m && !firedDwell.current.has(m)) {
          firedDwell.current.add(m);
          track(Events.dwellMilestone, { seconds: m, variant });
        }
      }
    };
    const id = window.setInterval(tick, 1000);

    window.addEventListener("scroll", onScroll, { passive: true });
    const activityEvents = ["mousemove", "keydown", "touchstart", "click"] as const;
    for (const e of activityEvents) {
      window.addEventListener(e, onActivity, { passive: true });
    }
    onScroll();

    return () => {
      window.clearInterval(id);
      window.removeEventListener("scroll", onScroll);
      for (const e of activityEvents) {
        window.removeEventListener(e, onActivity);
      }
    };
  }, [variant]);

  return null;
}
