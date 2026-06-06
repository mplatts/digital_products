import "server-only";
import { readdir, readFile } from "node:fs/promises";
import path from "node:path";
import type { LoopConfig } from "./config";
import type { RunSnapshot } from "./types";

/**
 * Read prior run snapshots from products/<slug>/state/runs/.
 * Returns last N (default 30) sorted oldest → newest, parse failures skipped.
 */
export async function loadHistory(
  productDir: string,
  config: LoopConfig,
  n = 30,
): Promise<RunSnapshot[]> {
  const dir = path.join(productDir, config.state.runsDir);
  let files: string[];
  try {
    files = await readdir(dir);
  } catch {
    return [];
  }
  const sorted = files
    .filter((f) => f.endsWith(".json"))
    .sort()
    .slice(-n);
  const out: RunSnapshot[] = [];
  for (const f of sorted) {
    try {
      const data = JSON.parse(await readFile(path.join(dir, f), "utf8"));
      out.push(data as RunSnapshot);
    } catch {
      // skip malformed
    }
  }
  return out;
}
