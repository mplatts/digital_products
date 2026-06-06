import crypto from "node:crypto";
import { NextResponse } from "next/server";
import { loadLoopConfig, productDir } from "@/lib/loop/config";
import { decide } from "@/lib/loop/decisions";
import { executeDecisions } from "@/lib/loop/execute";
import { loadHistory } from "@/lib/loop/history";
import {
  appendJournal,
  writeCeiling,
  writeEscalation,
  writeHeartbeat,
  writeRunSnapshot,
} from "@/lib/loop/journal";
import { pullAdSets, pullAds } from "@/lib/loop/meta-ads";
import { pullExperiments, pullFunnelByVariant } from "@/lib/loop/posthog-api";
import { pullStripeStats } from "@/lib/loop/stripe-stats";
import type { Escalation, RunSnapshot } from "@/lib/loop/types";
import { serverEnv } from "@/lib/env";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";
export const maxDuration = 300; // 5 minutes — leaves headroom for slow Meta calls

/**
 * Daily optimisation loop. Triggered by Vercel Cron (see vercel.json).
 *
 * Vercel signs cron requests by setting a bearer token = CRON_SECRET. We
 * also allow ?dryRun=1 from anywhere (no live mutation, just write the run
 * snapshot + journal). Manual triggers in days 1-3 of a launch should use
 * dryRun=0 + CRON_SECRET.
 */
export async function GET(req: Request) {
  const startedAt = new Date().toISOString();
  const runId = `${startedAt.replaceAll(/[:.]/g, "-")}_${crypto.randomBytes(3).toString("hex")}`;
  const url = new URL(req.url);
  const dryRun = url.searchParams.get("dryRun") === "1";

  // --- Auth: Vercel sets `authorization: Bearer <CRON_SECRET>` ---
  if (!dryRun) {
    const expected = `Bearer ${serverEnv.CRON_SECRET ?? ""}`;
    if (!serverEnv.CRON_SECRET || req.headers.get("authorization") !== expected) {
      return NextResponse.json({ error: "Unauthorized" }, { status: 401 });
    }
  }

  const dir = productDir();

  // --- Load config — hard-fail if missing ---
  let config;
  try {
    config = await loadLoopConfig(dir);
  } catch (err) {
    return NextResponse.json(
      { error: "LOOP.md invalid", detail: (err as Error).message },
      { status: 500 },
    );
  }

  await writeHeartbeat(dir, config);

  const escalations: Escalation[] = [];
  const safeCall = async <T>(label: string, fn: () => Promise<T>, fallback: T): Promise<T> => {
    try {
      return await fn();
    } catch (err) {
      const detail = (err as Error).message;
      escalations.push({
        code: "missing-source",
        detail: `${label}: ${detail}`,
        at: new Date().toISOString(),
      });
      console.error(`[cron] ${label} failed:`, detail);
      return fallback;
    }
  };

  // --- Pull everything in parallel ---
  const [ads, adSets, funnel, experiments, stripe, history] = await Promise.all([
    safeCall("pullAds", pullAds, []),
    safeCall("pullAdSets", pullAdSets, []),
    safeCall("pullFunnelByVariant", pullFunnelByVariant, []),
    safeCall("pullExperiments", pullExperiments, []),
    safeCall("pullStripeStats", () => pullStripeStats(), {
      paidSessionsToday: 0,
      grossRevenueToday: 0,
      netRevenueToday: 0,
      refundsToday: 0,
      netRevenue7d: 0,
      daily: [],
    }),
    loadHistory(dir, config).catch(() => []),
  ]);

  // --- Decide ---
  const { decisions, stopFired } = decide({
    config,
    ads,
    adSets,
    funnel,
    experiments,
    stripe,
    history,
  });

  // --- Execute ---
  const executed = await executeDecisions(decisions, { dryRun });

  // --- Stop-condition handling ---
  if (stopFired) {
    escalations.push({
      code: "stop-condition-fired",
      detail: stopFired,
      at: new Date().toISOString(),
    });
    await writeCeiling(
      dir,
      config,
      stopFired,
      [
        `**Stop fired:** \`${stopFired}\``,
        ``,
        `### Snapshot`,
        `- 24h spend: $${ads.reduce((s, a) => s + a.spend24, 0).toFixed(2)}`,
        `- Net revenue today: $${stripe.netRevenueToday.toFixed(2)}`,
        `- Avg frequency (active ads): ${avg(ads.map((a) => a.frequency3d)).toFixed(2)}`,
        `- Funnel CVR per variant: ${funnel.map((f) => `${f.variant}=${(f.cvr * 100).toFixed(2)}%`).join(", ")}`,
        ``,
        `### Next ideas (decided by Matt, not the cron)`,
        `- Broaden the audience (new interests, new lookalikes)`,
        `- Lift AOV with a bundle or higher-tier offer`,
        `- Try a new channel (Pinterest if Meta-saturated, vice versa)`,
        `- Iterate on landing-page narrative beyond the variants we've tested`,
      ].join("\n"),
    );
  }

  const finishedAt = new Date().toISOString();
  const snapshot: RunSnapshot = {
    runId,
    startedAt,
    finishedAt,
    durationMs: Date.parse(finishedAt) - Date.parse(startedAt),
    windowDays: 7,
    ads,
    adSets,
    funnel,
    experiments,
    stripe,
    decisions: executed,
    escalations,
    stopFired,
  };

  // --- Persist ---
  await Promise.allSettled([
    writeRunSnapshot(dir, config, snapshot),
    appendJournal(dir, config, snapshot),
    ...escalations.map((e) => writeEscalation(dir, config, e)),
  ]);

  return NextResponse.json({
    ok: true,
    runId,
    dryRun,
    decisions: executed.length,
    stopFired,
    escalations: escalations.length,
  });
}

function avg(xs: number[]): number {
  return xs.length === 0 ? 0 : xs.reduce((a, b) => a + b, 0) / xs.length;
}
