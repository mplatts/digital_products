import "server-only";
import type { LoopConfig } from "./config";
import type {
  AdRow,
  AdSetRow,
  Decision,
  ExperimentRow,
  FunnelRow,
  RunSnapshot,
  StopCondition,
  StripeStats,
} from "./types";

type Inputs = {
  config: LoopConfig;
  ads: AdRow[];
  adSets: AdSetRow[];
  funnel: FunnelRow[];
  experiments: ExperimentRow[];
  stripe: StripeStats;
  /** Optional prior run JSON for trend / no-lift-streak detection. */
  history?: Array<Pick<RunSnapshot, "startedAt" | "ads" | "funnel" | "experiments" | "stripe">>;
};

export type DecisionResult = {
  decisions: Decision[];
  stopFired: StopCondition | null;
};

/**
 * Pure function. Given everything we've pulled, return the list of changes
 * to make and whether a stop condition has fired. Caller decides whether to
 * actually execute them (live cron) or just log (dry-run).
 */
export function decide({
  config,
  ads,
  adSets,
  funnel,
  experiments,
  stripe,
  history = [],
}: Inputs): DecisionResult {
  const decisions: Decision[] = [];
  const t = config.thresholds;
  const aov = config.aov;
  const cacCeilingDollars = aov * t.cacCeilingFraction;

  // --- 0. BUDGET-CAP HARD STOP ---
  const totalSpend24 = sum(ads.map((a) => a.spend24));
  if (totalSpend24 > config.dailyBudgetCap) {
    for (const aset of adSets.filter((a) => a.status === "ACTIVE")) {
      decisions.push({
        kind: "pause-ad-set",
        adSetId: aset.adSetId,
        adSetName: aset.adSetName,
        reason: `Daily budget cap hit ($${totalSpend24.toFixed(2)} > $${config.dailyBudgetCap}) — pausing all`,
        executed: false,
      });
    }
    return { decisions, stopFired: null };
  }

  // --- 1. AUTO-KILL CREATIVES ---
  for (const ad of ads.filter((a) => a.status === "ACTIVE")) {
    // Rule A: CTR floor
    if (ad.impressions24 >= t.minImpressionsToJudge && ad.ctr24 < t.ctrKillBelow) {
      decisions.push({
        kind: "pause-ad",
        adId: ad.adId,
        adName: ad.adName,
        reason: `CTR ${(ad.ctr24 * 100).toFixed(2)}% < ${(t.ctrKillBelow * 100).toFixed(2)}% after ${ad.impressions24} impressions`,
        executed: false,
      });
      continue;
    }
    // Rule B: creative fatigue (frequency + CTR drop from peak)
    if (
      ad.frequency3d > t.frequencyFatigue &&
      ad.ctrPeak3d > 0 &&
      ad.ctr24 < ad.ctrPeak3d * (1 - t.ctrDropFromPeak)
    ) {
      decisions.push({
        kind: "pause-ad",
        adId: ad.adId,
        adName: ad.adName,
        reason: `Fatigue — frequency ${ad.frequency3d.toFixed(2)} > ${t.frequencyFatigue}, CTR fell ${((1 - ad.ctr24 / ad.ctrPeak3d) * 100).toFixed(0)}% from peak`,
        executed: false,
      });
    }
  }

  // --- 2. AUTO-PAUSE AD SETS WITH BAD UNIT ECONOMICS ---
  for (const aset of adSets.filter((a) => a.status === "ACTIVE")) {
    const dailyCacs = aset.daily.map((d) => (d.purchases > 0 ? d.spend / d.purchases : Infinity));
    const breached = dailyCacs.slice(-t.cacCeilingDays);
    if (
      breached.length >= t.cacCeilingDays &&
      breached.every((cac) => cac > aov * 0.8)
    ) {
      decisions.push({
        kind: "pause-ad-set",
        adSetId: aset.adSetId,
        adSetName: aset.adSetName,
        reason: `CAC > 80% of AOV for ${t.cacCeilingDays} consecutive days`,
        executed: false,
      });
    }
  }

  // --- 3. AUTO-SCALE WINNERS ---
  for (const aset of adSets.filter((a) => a.status === "ACTIVE")) {
    const last = aset.daily.slice(-t.scaleRoasDays);
    if (last.length >= t.scaleRoasDays && last.every((d) => (d.spend > 0 ? d.revenue / d.spend : 0) > t.scaleRoasAbove)) {
      const newBudget = roundDollars(aset.dailyBudget * (1 + t.scaleDailyIncrease));
      const proposedTotal =
        sum(adSets.map((a) => a.dailyBudget)) - aset.dailyBudget + newBudget;
      if (proposedTotal <= config.dailyBudgetCap) {
        decisions.push({
          kind: "raise-budget",
          adSetId: aset.adSetId,
          adSetName: aset.adSetName,
          fromDailyBudget: aset.dailyBudget,
          toDailyBudget: newBudget,
          reason: `ROAS > ${t.scaleRoasAbove} for ${t.scaleRoasDays} days — scale +${(t.scaleDailyIncrease * 100).toFixed(0)}%`,
          executed: false,
        });
      }
    }
  }

  // --- 4. STOP CONDITIONS ---
  let stopFired: StopCondition | null = null;

  // 4a. Unit-economics ceiling
  const cacHistory = (history ?? []).map((h) =>
    h.stripe.paidSessionsToday > 0
      ? sumAds(h.ads).spend / h.stripe.paidSessionsToday
      : Infinity,
  );
  const cacWindow = cacHistory.slice(-config.stopConditions.cacAtCeilingDays);
  if (
    cacWindow.length >= config.stopConditions.cacAtCeilingDays &&
    cacWindow.every(
      (c) =>
        c >= cacCeilingDollars * (1 - config.stopConditions.cacAtCeilingTolerance) &&
        c <= cacCeilingDollars * (1 + config.stopConditions.cacAtCeilingTolerance),
    )
  ) {
    stopFired = "unit-economics-ceiling";
  }

  // 4b. Audience saturation
  const avgFreq = mean(ads.filter((a) => a.status === "ACTIVE").map((a) => a.frequency3d));
  const cpms24 = ads.filter((a) => a.status === "ACTIVE").map((a) => a.cpm24);
  const cpmsWeekAgo = (history ?? [])
    .filter((h) => daysAgo(h.startedAt) >= 7 && daysAgo(h.startedAt) < 8)
    .flatMap((h) => h.ads.filter((a) => a.status === "ACTIVE").map((a) => a.cpm24));
  const cpmRise =
    cpmsWeekAgo.length > 0 ? mean(cpms24) / mean(cpmsWeekAgo) - 1 : 0;
  if (
    avgFreq > config.stopConditions.frequencySaturation &&
    cpmRise > config.stopConditions.cpmRisingPerWeek
  ) {
    stopFired = stopFired ?? "audience-saturation";
  }

  // 4c. Landing ceiling — three consecutive A/B tests with no significant winner
  const completedTests = experiments.filter((e) => e.status === "completed");
  const lastThree = completedTests.slice(-3);
  if (
    lastThree.length >= 3 &&
    lastThree.every((e) => Math.abs(e.lift) < 0.01 || e.pValue > 1 - config.abTesting.minSignificance)
  ) {
    const cvrs = (history ?? [])
      .slice(-config.stopConditions.flatConversionDays)
      .map((h) => meanCvr(h.funnel));
    if (cvrs.length >= config.stopConditions.flatConversionDays) {
      const lo = Math.min(...cvrs);
      const hi = Math.max(...cvrs);
      if (lo > 0 && (hi - lo) / lo < config.stopConditions.flatConversionTolerance) {
        stopFired = stopFired ?? "landing-ceiling";
      }
    }
  }

  // 4d. Creative ceiling — angle exhaustion (deferred without persisted angle tracking)

  // If stop fired, pause ALL active ad sets in addition to the stop note
  if (stopFired) {
    for (const aset of adSets.filter((a) => a.status === "ACTIVE")) {
      if (!decisions.some((d) => d.kind === "pause-ad-set" && d.adSetId === aset.adSetId)) {
        decisions.push({
          kind: "pause-ad-set",
          adSetId: aset.adSetId,
          adSetName: aset.adSetName,
          reason: `Stop fired (${stopFired})`,
          executed: false,
        });
      }
    }
  }

  if (decisions.length === 0) {
    decisions.push({
      kind: "no-op",
      reason: "All ads, ad sets, and experiments within thresholds.",
      executed: true,
    });
  }

  // Funnel/experiment data is read but A/B flag mutation is out of scope here;
  // we leave a marker so the journal records that we *evaluated* experiments.
  void funnel;
  void stripe;

  return { decisions, stopFired };
}

function sum(xs: number[]): number {
  return xs.reduce((a, b) => a + b, 0);
}

function mean(xs: number[]): number {
  return xs.length === 0 ? 0 : sum(xs) / xs.length;
}

function meanCvr(funnel: FunnelRow[]): number {
  return mean(funnel.map((f) => f.cvr));
}

function sumAds(ads: AdRow[]): { spend: number } {
  return { spend: sum(ads.map((a) => a.spend24)) };
}

function daysAgo(iso: string): number {
  return (Date.now() - Date.parse(iso)) / (1000 * 60 * 60 * 24);
}

function roundDollars(n: number): number {
  return Math.round(n);
}
