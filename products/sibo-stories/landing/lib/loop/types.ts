export type AdRow = {
  adId: string;
  adName: string;
  adSetId: string;
  adSetName: string;
  campaignId: string;
  campaignName: string;
  status: "ACTIVE" | "PAUSED" | "DELETED" | "ARCHIVED" | string;
  effectiveStatus: string;
  createdTime: string;
  /** angle parsed from adName (e.g. nightly | tums | foods) */
  angle: string;
  /** Last 24h */
  impressions24: number;
  clicks24: number;
  ctr24: number;
  cpm24: number;
  cpc24: number;
  frequency24: number;
  spend24: number;
  /** Trailing 3-day */
  impressions3d: number;
  ctr3d: number;
  frequency3d: number;
  /** Peak CTR over the last 3 days (any single day) */
  ctrPeak3d: number;
};

export type AdSetRow = {
  adSetId: string;
  adSetName: string;
  campaignId: string;
  status: string;
  dailyBudget: number;
  /** Trailing 3 days */
  spend3d: number;
  revenue3d: number;
  purchases3d: number;
  roas3d: number;
  cac3d: number;
  /** Per-day series for ROAS/CAC trend checks, oldest first */
  daily: Array<{ date: string; spend: number; revenue: number; purchases: number }>;
};

export type FunnelRow = {
  variant: string;
  pageviews: number;
  ctaClicks: number;
  checkoutStarts: number;
  purchases: number;
  cvr: number;
};

export type ExperimentRow = {
  key: string;
  status: "draft" | "running" | "completed";
  /** Lift over control; positive means treatment is winning */
  lift: number;
  /** p-value for the lift estimate; lower = more significant */
  pValue: number;
  arms: Array<{ key: string; sample: number; conversion: number }>;
};

export type StripeStats = {
  paidSessionsToday: number;
  grossRevenueToday: number;
  netRevenueToday: number;
  refundsToday: number;
  /** Rolling 7-day */
  netRevenue7d: number;
  /** Per-day series for the dashboard / journal, oldest first */
  daily: Array<{
    date: string;
    paidSessions: number;
    grossRevenue: number;
    netRevenue: number;
    refunds: number;
  }>;
};

export type RunSnapshot = {
  runId: string;
  startedAt: string;
  finishedAt: string;
  durationMs: number;
  windowDays: number;
  ads: AdRow[];
  adSets: AdSetRow[];
  funnel: FunnelRow[];
  experiments: ExperimentRow[];
  stripe: StripeStats;
  decisions: Decision[];
  escalations: Escalation[];
  stopFired: StopCondition | null;
};

export type Decision =
  | {
      kind: "pause-ad";
      adId: string;
      adName: string;
      reason: string;
      executed: boolean;
    }
  | {
      kind: "pause-ad-set";
      adSetId: string;
      adSetName: string;
      reason: string;
      executed: boolean;
    }
  | {
      kind: "raise-budget";
      adSetId: string;
      adSetName: string;
      fromDailyBudget: number;
      toDailyBudget: number;
      reason: string;
      executed: boolean;
    }
  | {
      kind: "flip-ab-flag";
      flagKey: string;
      reason: string;
      executed: boolean;
    }
  | {
      kind: "no-op";
      reason: string;
      executed: true;
    };

export type Escalation = {
  code:
    | "budget-cap-hit"
    | "account-disabled"
    | "ad-rejected"
    | "stop-condition-fired"
    | "two-failures-in-a-row"
    | "missing-config"
    | "missing-source"
    | "other";
  detail: string;
  at: string;
};

export type StopCondition =
  | "creative-ceiling"
  | "landing-ceiling"
  | "unit-economics-ceiling"
  | "audience-saturation";
