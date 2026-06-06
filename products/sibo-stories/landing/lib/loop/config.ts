import "server-only";
import { readFile } from "node:fs/promises";
import path from "node:path";
import YAML from "yaml";
import { z } from "zod";

const schema = z.object({
  product: z.string(),
  displayName: z.string(),
  aov: z.number().positive(),
  targetCac: z.number().positive(),
  dailyBudgetCap: z.number().positive(),
  launchBudgetPerAdSet: z.number().positive(),
  maxBudgetMultipleOfLaunch: z.number().positive().default(3),
  timezone: z.string(),
  cronSchedule: z.string(),

  thresholds: z.object({
    ctrKillBelow: z.number(),
    minImpressionsToJudge: z.number(),
    frequencyFatigue: z.number(),
    ctrDropFromPeak: z.number(),
    cacCeilingFraction: z.number(),
    cacCeilingDays: z.number(),
    scaleRoasAbove: z.number(),
    scaleRoasDays: z.number(),
    scaleDailyIncrease: z.number(),
    scaleCreativeMinAgeDays: z.number().default(0),
    scaleCreativeMaxAgeBeforeRefresh: z.number().default(7),
  }),

  abTesting: z.object({
    flagKey: z.string(),
    minSamplePerVariant: z.number(),
    minSignificance: z.number(),
    maxConcurrentTestsPerPage: z.number(),
  }),

  stopConditions: z.object({
    noLiftAfterAngles: z.number(),
    noLiftCtrThreshold: z.number(),
    flatConversionDays: z.number(),
    flatConversionTolerance: z.number(),
    cacAtCeilingDays: z.number(),
    cacAtCeilingTolerance: z.number(),
    frequencySaturation: z.number(),
    cpmRisingPerWeek: z.number(),
  }),

  safety: z.object({
    pauseOnAccountDisabled: z.boolean(),
    pauseOnAdRejected: z.boolean(),
    maxConsecutiveCronFailures: z.number(),
    heartbeatStaleHours: z.number(),
  }),

  state: z.object({
    runsDir: z.string(),
    journalFile: z.string(),
    escalationsDir: z.string(),
    heartbeatFile: z.string(),
    ceilingFile: z.string(),
  }),

  alerts: z.object({
    email: z.string().email().optional(),
    escalateOn: z.array(z.string()),
  }),
});

export type LoopConfig = z.infer<typeof schema>;

/**
 * Read products/<slug>/LOOP.md, strip the markdown wrapper, parse the YAML
 * block, validate. Hard-fail on any error — the cron is allowed to skip a
 * run, never to guess at config.
 */
export async function loadLoopConfig(productDir: string): Promise<LoopConfig> {
  const loopMdPath = path.join(productDir, "LOOP.md");
  let raw: string;
  try {
    raw = await readFile(loopMdPath, "utf8");
  } catch (err) {
    throw new Error(`LOOP.md not found at ${loopMdPath}: ${(err as Error).message}`);
  }

  const yamlMatch = /```yaml\n([\s\S]*?)```/.exec(raw);
  if (!yamlMatch) {
    throw new Error(`LOOP.md has no yaml fenced block at ${loopMdPath}`);
  }

  const data = YAML.parse(yamlMatch[1]);
  const parsed = schema.safeParse(data);
  if (!parsed.success) {
    throw new Error(
      `LOOP.md schema invalid:\n${parsed.error.issues
        .map((i) => `  - ${i.path.join(".")}: ${i.message}`)
        .join("\n")}`,
    );
  }

  return parsed.data;
}

/**
 * Resolve the absolute product dir.
 * The landing app's cwd is products/<slug>/landing/, so the product dir is "..".
 * Override via `PRODUCT_DIR` env var if invoked from elsewhere (e.g. local dry-run).
 */
export function productDir(): string {
  if (process.env.PRODUCT_DIR) return path.resolve(process.env.PRODUCT_DIR);
  return path.resolve(process.cwd(), "..");
}
