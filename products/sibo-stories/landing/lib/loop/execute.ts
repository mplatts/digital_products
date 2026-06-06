import "server-only";
import { pauseAd, pauseAdSet, setAdSetDailyBudget } from "./meta-ads";
import type { Decision } from "./types";

/**
 * Execute the decisions. Returns the decisions with `executed: true` set on
 * any that succeeded. Failures are logged but don't abort the run — the next
 * cron will reconsider from fresh API truth.
 */
export async function executeDecisions(
  decisions: Decision[],
  opts: { dryRun: boolean },
): Promise<Decision[]> {
  if (opts.dryRun) return decisions;
  const out: Decision[] = [];
  for (const d of decisions) {
    try {
      switch (d.kind) {
        case "pause-ad":
          await pauseAd(d.adId);
          out.push({ ...d, executed: true });
          break;
        case "pause-ad-set":
          await pauseAdSet(d.adSetId);
          out.push({ ...d, executed: true });
          break;
        case "raise-budget":
          await setAdSetDailyBudget(d.adSetId, d.toDailyBudget);
          out.push({ ...d, executed: true });
          break;
        case "flip-ab-flag":
          // Implemented when the cron also adjusts PostHog rollout %.
          out.push({ ...d, executed: false });
          break;
        case "no-op":
          out.push(d);
          break;
      }
    } catch (err) {
      console.error("[loop/execute] failed:", d, err);
      out.push(d);
    }
  }
  return out;
}
