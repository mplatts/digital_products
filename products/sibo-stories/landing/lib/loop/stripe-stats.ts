import "server-only";
import { stripe } from "@/lib/stripe";
import type { StripeStats } from "./types";

/**
 * Stripe revenue + refund rollup. Stripe is the ground truth — we never
 * trust pixel-side conversion counts in the optimisation loop.
 */
export async function pullStripeStats(): Promise<StripeStats> {
  const now = Math.floor(Date.now() / 1000);
  const start7d = now - 7 * 24 * 60 * 60;
  const startOfDay = startOfTodayUTC();

  // Charges include refunds via the `refunded` flag and `amount_refunded`.
  type Bucket = {
    date: string;
    paidSessions: number;
    grossRevenue: number;
    netRevenue: number;
    refunds: number;
  };
  const buckets = new Map<string, Bucket>();

  let starting: string | undefined;
  for (let page = 0; page < 10; page++) {
    const list = await stripe().charges.list({
      created: { gte: start7d },
      limit: 100,
      starting_after: starting,
    });
    for (const ch of list.data) {
      if (ch.status !== "succeeded") continue;
      const day = isoDate(ch.created);
      const b = buckets.get(day) ?? {
        date: day,
        paidSessions: 0,
        grossRevenue: 0,
        netRevenue: 0,
        refunds: 0,
      };
      const gross = (ch.amount ?? 0) / 100;
      const refunded = (ch.amount_refunded ?? 0) / 100;
      b.paidSessions += 1;
      b.grossRevenue += gross;
      b.netRevenue += gross - refunded;
      b.refunds += refunded;
      buckets.set(day, b);
    }
    if (!list.has_more) break;
    starting = list.data[list.data.length - 1]?.id;
  }

  const daily = Array.from(buckets.values()).sort((a, b) => a.date.localeCompare(b.date));
  const today = daily.find((d) => d.date === isoDate(startOfDay));
  const net7d = daily.reduce((s, d) => s + d.netRevenue, 0);

  return {
    paidSessionsToday: today?.paidSessions ?? 0,
    grossRevenueToday: today?.grossRevenue ?? 0,
    netRevenueToday: today?.netRevenue ?? 0,
    refundsToday: today?.refunds ?? 0,
    netRevenue7d: net7d,
    daily,
  };
}

function startOfTodayUTC(): number {
  const d = new Date();
  d.setUTCHours(0, 0, 0, 0);
  return Math.floor(d.getTime() / 1000);
}

function isoDate(unixSec: number): string {
  return new Date(unixSec * 1000).toISOString().slice(0, 10);
}
