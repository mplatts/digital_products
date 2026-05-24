import "server-only";
import { mkdir, readFile, writeFile } from "node:fs/promises";
import path from "node:path";
import type { LoopConfig } from "./config";
import type { Decision, Escalation, RunSnapshot, StopCondition } from "./types";

export async function writeRunSnapshot(
  productDir: string,
  config: LoopConfig,
  snapshot: RunSnapshot,
) {
  const dir = path.join(productDir, config.state.runsDir);
  await mkdir(dir, { recursive: true });
  const date = snapshot.startedAt.slice(0, 10);
  const file = path.join(dir, `${date}.json`);
  await writeFile(file, JSON.stringify(snapshot, null, 2), "utf8");
}

export async function appendJournal(
  productDir: string,
  config: LoopConfig,
  snapshot: RunSnapshot,
) {
  const file = path.join(productDir, config.state.journalFile);
  const existing = await readFile(file, "utf8").catch(() => "");
  // Strip the placeholder "Awaiting first run" preamble on first write
  const preserve = existing.includes("Awaiting first cron run")
    ? "# Journal — `" + config.product + "`\n\n"
    : existing.endsWith("\n")
      ? existing
      : existing + "\n";

  const entry = renderJournalEntry(snapshot, config);
  // Newest at top — preserve the header line, then insert entry, then rest.
  const headerEnd = preserve.indexOf("\n\n");
  if (headerEnd === -1) {
    await writeFile(file, preserve + "\n" + entry, "utf8");
    return;
  }
  const header = preserve.slice(0, headerEnd + 2);
  const rest = preserve.slice(headerEnd + 2);
  await writeFile(file, header + entry + "\n" + rest, "utf8");
}

function renderJournalEntry(s: RunSnapshot, c: LoopConfig): string {
  const date = s.startedAt.slice(0, 10);
  const spend24 = sum(s.ads.map((a) => a.spend24));
  const revenue = s.stripe.netRevenueToday;
  const purchases = s.stripe.paidSessionsToday;
  const roas = spend24 > 0 ? revenue / spend24 : 0;
  const cac = purchases > 0 ? spend24 / purchases : 0;

  const decisions = s.decisions.length
    ? s.decisions.map((d) => `- ${describeDecision(d)}`).join("\n")
    : "- _no changes — within thresholds_";

  const escalations = s.escalations.length
    ? s.escalations.map((e) => `- **${e.code}** — ${e.detail}`).join("\n")
    : "- _none_";

  const stop = s.stopFired
    ? `\n\n> ⛔ **Stop condition fired: ${s.stopFired}.** Spend paused. See \`state/CEILING.md\`.\n`
    : "";

  const running = s.adSets
    .filter((a) => a.status === "ACTIVE")
    .map((a) => `${a.adSetName} ($${a.dailyBudget}/day · ROAS ${a.roas3d.toFixed(2)})`)
    .join(", ") || "none";

  return [
    `## ${date} — ${s.runId}`,
    "",
    `**Spend (24h):** $${spend24.toFixed(2)} (cap: $${c.dailyBudgetCap}) · ` +
      `**Revenue:** $${revenue.toFixed(2)} · **ROAS:** ${roas.toFixed(2)} · ` +
      `**CAC:** $${cac.toFixed(2)} (target $${c.targetCac})`,
    "",
    "### What changed",
    decisions,
    "",
    "### What's running",
    `- ${running}`,
    "",
    "### Flags",
    escalations,
    stop,
  ].join("\n");
}

function describeDecision(d: Decision): string {
  switch (d.kind) {
    case "pause-ad":
      return `Paused ad **${d.adName}** — ${d.reason} ${d.executed ? "" : "_(dry-run)_"}`;
    case "pause-ad-set":
      return `Paused ad set **${d.adSetName}** — ${d.reason} ${d.executed ? "" : "_(dry-run)_"}`;
    case "raise-budget":
      return (
        `Raised budget on **${d.adSetName}** $${d.fromDailyBudget} → $${d.toDailyBudget}/day — ` +
        `${d.reason} ${d.executed ? "" : "_(dry-run)_"}`
      );
    case "flip-ab-flag":
      return `Adjusted A/B flag **${d.flagKey}** — ${d.reason} ${d.executed ? "" : "_(dry-run)_"}`;
    case "no-op":
      return `No action — ${d.reason}`;
  }
}

export async function writeHeartbeat(productDir: string, config: LoopConfig) {
  const file = path.join(productDir, config.state.heartbeatFile);
  await mkdir(path.dirname(file), { recursive: true });
  await writeFile(
    file,
    JSON.stringify({ at: new Date().toISOString(), product: config.product }, null, 2),
    "utf8",
  );
}

export async function writeEscalation(
  productDir: string,
  config: LoopConfig,
  escalation: Escalation,
) {
  const dir = path.join(productDir, config.state.escalationsDir);
  await mkdir(dir, { recursive: true });
  const file = path.join(dir, `${escalation.at.replaceAll(":", "-")}_${escalation.code}.md`);
  await writeFile(
    file,
    `# ${escalation.code}\n\n**At:** ${escalation.at}\n\n${escalation.detail}\n`,
    "utf8",
  );
}

export async function writeCeiling(
  productDir: string,
  config: LoopConfig,
  stop: StopCondition,
  body: string,
) {
  const file = path.join(productDir, config.state.ceilingFile);
  const md = `# CEILING reached — ${stop}\n\nWritten ${new Date().toISOString()}\n\n${body}\n`;
  await writeFile(file, md, "utf8");
}

function sum(xs: number[]): number {
  return xs.reduce((a, b) => a + b, 0);
}
