/**
 * Local dry-run of the cron. Reads .env.local, hits real APIs, writes a
 * snapshot to state/dry-run/ (gitignored). Does NOT mutate Meta or PostHog.
 *
 * Usage:
 *   cd products/acid-reflux-ebook/landing
 *   pnpm cron:dry-run
 *
 * The pnpm script passes `--env-file=.env.local` to Node, so all env vars
 * from .env.local are in process.env by the time we get here.
 */
import { loadLoopConfig, productDir } from "@/lib/loop/config";
import { decide } from "@/lib/loop/decisions";
import { loadHistory } from "@/lib/loop/history";
import { pullAdSets, pullAds } from "@/lib/loop/meta-ads";
import { pullExperiments, pullFunnelByVariant } from "@/lib/loop/posthog-api";
import { pullStripeStats } from "@/lib/loop/stripe-stats";

async function main() {
  const dir = productDir();
  const config = await loadLoopConfig(dir);
  console.log(`Loaded LOOP.md for ${config.displayName}`);

  const t0 = Date.now();
  const [ads, adSets, funnel, experiments, stripe, history] = await Promise.all([
    pullAds().catch((e: Error) => {
      console.error("ads:", e.message);
      return [];
    }),
    pullAdSets().catch((e: Error) => {
      console.error("adSets:", e.message);
      return [];
    }),
    pullFunnelByVariant().catch((e: Error) => {
      console.error("funnel:", e.message);
      return [];
    }),
    pullExperiments().catch((e: Error) => {
      console.error("experiments:", e.message);
      return [];
    }),
    pullStripeStats().catch((e: Error) => {
      console.error("stripe:", e.message);
      return {
        paidSessionsToday: 0,
        grossRevenueToday: 0,
        netRevenueToday: 0,
        refundsToday: 0,
        netRevenue7d: 0,
        daily: [],
      };
    }),
    loadHistory(dir, config).catch(() => []),
  ]);
  console.log(`Pulled sources in ${Date.now() - t0}ms`);
  console.log(
    `  ads=${ads.length} adSets=${adSets.length} funnel=${funnel.length} experiments=${experiments.length} history=${history.length}`,
  );

  const { decisions, stopFired } = decide({
    config,
    ads,
    adSets,
    funnel,
    experiments,
    stripe,
    history,
  });

  console.log(`\nDecisions (${decisions.length}):`);
  for (const d of decisions) console.log(" -", JSON.stringify(d));
  console.log(`\nStop fired: ${stopFired ?? "no"}`);
}

main().catch((err) => {
  console.error("dry-run failed:", err);
  process.exit(1);
});
