import "server-only";
import { serverEnv } from "@/lib/env";
import type { ExperimentRow, FunnelRow } from "./types";

/**
 * PostHog Insights + Experiments API wrapper.
 *
 * We use the personal API key for read access (insights, feature-flag values)
 * and for writing rollout percentages. We never edit experiment payloads here —
 * those are committed copy variants, changed via PR.
 */

function requirePersonalKey(): string {
  const k = serverEnv.POSTHOG_PERSONAL_API_KEY;
  if (!k) throw new Error("POSTHOG_PERSONAL_API_KEY not configured");
  return k;
}

function requireProjectId(): string {
  const id = serverEnv.POSTHOG_PROJECT_ID;
  if (!id) throw new Error("POSTHOG_PROJECT_ID not configured");
  return id;
}

function host(): string {
  return process.env.NEXT_PUBLIC_POSTHOG_HOST || "https://us.i.posthog.com";
}

async function call<T>(p: { path: string; method?: "GET" | "POST" | "PATCH"; body?: unknown }): Promise<T> {
  const r = await fetch(`${host()}/api${p.path}`, {
    method: p.method ?? "GET",
    headers: {
      authorization: `Bearer ${requirePersonalKey()}`,
      "content-type": "application/json",
    },
    body: p.body ? JSON.stringify(p.body) : undefined,
  });
  if (!r.ok) {
    const text = await r.text();
    throw new Error(`PostHog ${r.status} ${p.path}: ${text.slice(0, 400)}`);
  }
  return (await r.json()) as T;
}

/**
 * Pull per-variant funnel performance.
 * Funnel definition: $pageview → cta_click_primary → checkout_started → purchase_completed
 */
export async function pullFunnelByVariant(): Promise<FunnelRow[]> {
  const project = requireProjectId();
  type Query = {
    results?: Array<Array<{ count?: number; breakdown_value?: string[] | string }>>;
  };
  const body = {
    query: {
      kind: "FunnelsQuery",
      series: [
        { event: "$pageview" },
        { event: "cta_click_primary" },
        { event: "checkout_started" },
        { event: "purchase_completed" },
      ],
      breakdownFilter: { breakdown: "variant", breakdown_type: "event" },
      dateRange: { date_from: "-7d" },
    },
  };
  const res = await call<Query>({ path: `/projects/${project}/query/`, method: "POST", body });

  const rows: FunnelRow[] = [];
  for (const series of res.results ?? []) {
    const variant = String(
      Array.isArray(series[0]?.breakdown_value)
        ? series[0]?.breakdown_value?.[0]
        : series[0]?.breakdown_value || "control",
    );
    const [pv, cta, co, p] = series.map((s) => s.count ?? 0);
    rows.push({
      variant,
      pageviews: pv,
      ctaClicks: cta,
      checkoutStarts: co,
      purchases: p,
      cvr: pv > 0 ? p / pv : 0,
    });
  }
  return rows;
}

/** Pull experiment results for any active or recently completed experiments. */
export async function pullExperiments(): Promise<ExperimentRow[]> {
  const project = requireProjectId();
  type Resp = {
    results?: Array<{
      feature_flag_key: string;
      end_date: string | null;
      results?: {
        probability?: Record<string, number>;
        variants?: Array<{ key: string; success_count: number; failure_count: number }>;
      };
    }>;
  };
  const res = await call<Resp>({ path: `/projects/${project}/experiments/?limit=20` });
  return (res.results ?? []).map((e) => {
    const arms =
      e.results?.variants?.map((v) => ({
        key: v.key,
        sample: v.success_count + v.failure_count,
        conversion: v.success_count + v.failure_count > 0
          ? v.success_count / (v.success_count + v.failure_count)
          : 0,
      })) ?? [];
    const control = arms.find((a) => a.key === "control");
    const treatment = arms.find((a) => a.key !== "control");
    const lift =
      control && treatment && control.conversion > 0
        ? treatment.conversion / control.conversion - 1
        : 0;
    const probability =
      Object.values(e.results?.probability ?? {}).reduce((m, x) => Math.max(m, x), 0) || 0;
    return {
      key: e.feature_flag_key,
      status: e.end_date ? "completed" : "running",
      lift,
      pValue: Math.max(0, 1 - probability),
      arms,
    };
  });
}

/** Mutate the rollout percentage of a feature flag (e.g. push winner to 100). */
export async function setFlagRollout(flagKey: string, percent: number) {
  const project = requireProjectId();
  type Flag = { id: number };
  const list = await call<{ results: Array<Flag & { key: string }> }>({
    path: `/projects/${project}/feature_flags/?key=${encodeURIComponent(flagKey)}`,
  });
  const flag = list.results.find((f) => f.key === flagKey);
  if (!flag) throw new Error(`PostHog flag not found: ${flagKey}`);
  await call({
    path: `/projects/${project}/feature_flags/${flag.id}/`,
    method: "PATCH",
    body: {
      filters: {
        groups: [{ properties: [], rollout_percentage: clamp(percent, 0, 100) }],
      },
    },
  });
}

function clamp(n: number, min: number, max: number): number {
  return Math.max(min, Math.min(max, n));
}
