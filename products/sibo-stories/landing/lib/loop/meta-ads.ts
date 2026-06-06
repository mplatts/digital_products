import "server-only";
import { serverEnv } from "@/lib/env";
import type { AdRow, AdSetRow } from "./types";

const API_VERSION = "v23.0";
const BASE = `https://graph.facebook.com/${API_VERSION}`;

function requireToken(): string {
  const t = serverEnv.META_ACCESS_TOKEN;
  if (!t) throw new Error("META_ACCESS_TOKEN not configured");
  return t;
}

function requireAccount(): string {
  const a = serverEnv.META_AD_ACCOUNT_ID;
  if (!a) throw new Error("META_AD_ACCOUNT_ID not configured");
  return a.startsWith("act_") ? a : `act_${a}`;
}

async function call<T>(p: { path: string; method?: "GET" | "POST"; body?: URLSearchParams }): Promise<T> {
  const url = new URL(`${BASE}/${p.path}`);
  if (!p.method || p.method === "GET") {
    url.searchParams.set("access_token", requireToken());
  }
  const init: RequestInit = {
    method: p.method ?? "GET",
    headers: p.method === "POST" ? { "content-type": "application/x-www-form-urlencoded" } : undefined,
    body: p.body
      ? (() => {
          p.body.set("access_token", requireToken());
          return p.body;
        })()
      : undefined,
  };
  const r = await fetch(url.toString(), init);
  if (!r.ok) {
    const text = await r.text();
    throw new Error(`Meta API ${r.status} ${p.path}: ${text.slice(0, 400)}`);
  }
  return (await r.json()) as T;
}

type InsightsResponse = {
  data: Array<{
    impressions?: string;
    clicks?: string;
    ctr?: string;
    cpm?: string;
    cpc?: string;
    frequency?: string;
    spend?: string;
    date_start?: string;
  }>;
};

function n(v: string | undefined): number {
  if (!v) return 0;
  const x = Number(v);
  return Number.isFinite(x) ? x : 0;
}

function parseAngle(adName: string): string {
  const m = /^ARE_([^_]+)_/.exec(adName);
  return m?.[1] ?? "unknown";
}

export async function pullAds(): Promise<AdRow[]> {
  const account = requireAccount();
  type Ad = {
    id: string;
    name: string;
    adset_id: string;
    adset: { id: string; name: string };
    campaign: { id: string; name: string };
    status: string;
    effective_status: string;
    created_time: string;
  };
  const list = await call<{ data: Ad[] }>({
    path: `${account}/ads?fields=id,name,adset_id,adset{id,name},campaign{id,name},status,effective_status,created_time&limit=200`,
  });

  const out: AdRow[] = [];
  for (const ad of list.data) {
    const [d24, d3] = await Promise.all([
      call<InsightsResponse>({
        path: `${ad.id}/insights?fields=impressions,clicks,ctr,cpm,cpc,frequency,spend&date_preset=yesterday`,
      }).catch(() => ({ data: [] })),
      call<InsightsResponse>({
        path: `${ad.id}/insights?fields=impressions,clicks,ctr,cpm,cpc,frequency,spend&date_preset=last_3d&time_increment=1`,
      }).catch(() => ({ data: [] })),
    ]);
    const last24 = d24.data[0] ?? {};
    const days3 = d3.data ?? [];
    const ctrPeak3d = Math.max(0, ...days3.map((d) => n(d.ctr) / 100));
    out.push({
      adId: ad.id,
      adName: ad.name,
      adSetId: ad.adset.id,
      adSetName: ad.adset.name,
      campaignId: ad.campaign.id,
      campaignName: ad.campaign.name,
      status: ad.status,
      effectiveStatus: ad.effective_status,
      createdTime: ad.created_time,
      angle: parseAngle(ad.name),
      impressions24: n(last24.impressions),
      clicks24: n(last24.clicks),
      // Meta returns CTR as a percentage; we store as a fraction
      ctr24: n(last24.ctr) / 100,
      cpm24: n(last24.cpm),
      cpc24: n(last24.cpc),
      frequency24: n(last24.frequency),
      spend24: n(last24.spend),
      impressions3d: sum(days3.map((d) => n(d.impressions))),
      ctr3d:
        sum(days3.map((d) => n(d.clicks))) /
        Math.max(1, sum(days3.map((d) => n(d.impressions)))),
      frequency3d: mean(days3.map((d) => n(d.frequency))),
      ctrPeak3d,
    });
  }
  return out;
}

export async function pullAdSets(): Promise<AdSetRow[]> {
  const account = requireAccount();
  type AdSet = {
    id: string;
    name: string;
    campaign_id: string;
    status: string;
    daily_budget?: string;
  };
  const list = await call<{ data: AdSet[] }>({
    path: `${account}/adsets?fields=id,name,campaign_id,status,daily_budget&limit=100`,
  });
  const out: AdSetRow[] = [];
  for (const as of list.data) {
    type Daily = {
      data: Array<{
        spend?: string;
        date_start?: string;
        actions?: Array<{ action_type: string; value: string }>;
        action_values?: Array<{ action_type: string; value: string }>;
      }>;
    };
    const d = await call<Daily>({
      path: `${as.id}/insights?fields=spend,actions,action_values&date_preset=last_7d&time_increment=1`,
    }).catch(() => ({ data: [] }));
    const daily = (d.data ?? []).map((row) => ({
      date: row.date_start ?? "",
      spend: n(row.spend),
      revenue: n(row.action_values?.find((v) => v.action_type === "purchase")?.value),
      purchases: n(row.actions?.find((a) => a.action_type === "purchase")?.value),
    }));
    const last3 = daily.slice(-3);
    const spend3d = sum(last3.map((d) => d.spend));
    const revenue3d = sum(last3.map((d) => d.revenue));
    const purchases3d = sum(last3.map((d) => d.purchases));
    out.push({
      adSetId: as.id,
      adSetName: as.name,
      campaignId: as.campaign_id,
      status: as.status,
      // Meta returns daily_budget in minor units (cents) for USD
      dailyBudget: n(as.daily_budget) / 100,
      spend3d,
      revenue3d,
      purchases3d,
      roas3d: spend3d > 0 ? revenue3d / spend3d : 0,
      cac3d: purchases3d > 0 ? spend3d / purchases3d : 0,
      daily,
    });
  }
  return out;
}

export async function pauseAd(adId: string) {
  const body = new URLSearchParams({ status: "PAUSED" });
  await call({ path: adId, method: "POST", body });
}

export async function pauseAdSet(adSetId: string) {
  const body = new URLSearchParams({ status: "PAUSED" });
  await call({ path: adSetId, method: "POST", body });
}

export async function setAdSetDailyBudget(adSetId: string, dollars: number) {
  const cents = Math.round(dollars * 100);
  const body = new URLSearchParams({ daily_budget: String(cents) });
  await call({ path: adSetId, method: "POST", body });
}

function sum(xs: number[]): number {
  return xs.reduce((a, b) => a + b, 0);
}
function mean(xs: number[]): number {
  return xs.length === 0 ? 0 : sum(xs) / xs.length;
}
