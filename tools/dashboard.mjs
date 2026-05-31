#!/usr/bin/env node
// Pattern Atlas catalogue dashboard.
// Reads every products/<slug>/TODO.md, parses its `<!-- dashboard ... -->` block,
// scrapes Current focus + waiting-on-Matt blockers, checks a few filesystem
// artifacts, and writes a single self-contained dashboard.html at the repo root.
//
//   node tools/dashboard.mjs           # regenerate dashboard.html
//   node tools/dashboard.mjs --open    # regenerate + open in the browser
//
// Source of truth for stage state is the dashboard block in each TODO.md — keep
// it current when a stage starts/finishes. Filesystem checks are shown as a faint
// verify badge only; they never override the declared state (legacy files lie).

import { readFileSync, writeFileSync, existsSync, readdirSync } from "node:fs";
import { join, dirname } from "node:path";
import { fileURLToPath } from "node:url";
import { execSync } from "node:child_process";

const ROOT = join(dirname(fileURLToPath(import.meta.url)), "..");
const PRODUCTS = join(ROOT, "products");

// The pipeline. Rename here and it propagates everywhere.
const STAGES = [
  { key: "research", label: "Research", blurb: "Landscape, sources, patterns, citations", artifact: "research/citations.md" },
  { key: "draft",    label: "Draft",    blurb: "Chapters written in Typst",              artifact: "product/preview.typ" },
  { key: "produce",  label: "Produce",  blurb: "PDF + posters + EPUB compiled",          artifact: "product/ebook.pdf" },
  { key: "funnel",   label: "Funnel",   blurb: "Landing + checkout + email built",       artifact: "landing/package.json" },
  { key: "tracking", label: "Tracking", blurb: "Analytics, Pixel/CAPI, loop wired",      artifact: "LOOP.md", gate: true },
  { key: "launch",   label: "Launch",   blurb: "Ads live, loop optimising",              artifact: "state/runs" },
];
const STAGE_ORDER = STAGES.map((s) => s.key);

// --- parsing helpers --------------------------------------------------------

function parseBlock(md) {
  const m = md.match(/<!--\s*dashboard\s*([\s\S]*?)-->/);
  if (!m) return null;
  const out = { stages: {} };
  for (const line of m[1].split("\n")) {
    const kv = line.match(/^\s*([a-z]+)\s*:\s*(.+?)\s*$/i);
    if (!kv) continue;
    const [, key, val] = kv;
    if (key === "stages") {
      for (const tok of val.trim().split(/\s+/)) {
        const [name, st] = tok.split(":");
        if (name && st) out.stages[name] = st;
      }
    } else {
      out[key] = val;
    }
  }
  return out;
}

// Pull the meat of a `## Heading` section (until the next `## `).
function section(md, re) {
  const lines = md.split("\n");
  let start = -1;
  for (let i = 0; i < lines.length; i++) {
    if (/^##\s/.test(lines[i]) && re.test(lines[i])) { start = i + 1; break; }
  }
  if (start === -1) return "";
  const body = [];
  for (let i = start; i < lines.length; i++) {
    if (/^##\s/.test(lines[i])) break;
    body.push(lines[i]);
  }
  return body.join("\n").trim();
}

// First meaningful sentence of Current focus — prefer the first bold line.
function currentFocus(md) {
  const sec = section(md, /current focus/i);
  if (!sec) return "";
  const bold = sec.match(/\*\*(.+?)\*\*/);
  let text = bold ? bold[1] : (sec.split("\n").find((l) => l.trim()) || "");
  text = text.replace(/\[([^\]]+)\]\([^)]+\)/g, "$1").replace(/[`*]/g, "").trim();
  return text;
}

// Open decisions / waiting-on-Matt: the unchecked items only.
function blockers(md) {
  const sec = section(md, /waiting on matt|open decisions/i);
  if (!sec) return [];
  return sec
    .split("\n")
    .filter((l) => /^\s*-\s*\[ \]/.test(l))
    .map((l) =>
      l
        .replace(/^\s*-\s*\[ \]\s*/, "")
        .replace(/\[([^\]]+)\]\([^)]+\)/g, "$1")
        .replace(/[`*]/g, "")
        .trim()
    )
    .map((t) => (t.length > 90 ? t.slice(0, 88).trimEnd() + "…" : t));
}

function checkboxProgress(md) {
  const done = (md.match(/-\s*\[x\]/gi) || []).length;
  const open = (md.match(/-\s*\[ \]/g) || []).length;
  const total = done + open;
  return { done, total, pct: total ? Math.round((done / total) * 100) : 0 };
}

function lastUpdated(md) {
  const m = md.match(/Last updated:\s*([0-9]{4}-[0-9]{2}-[0-9]{2})/i);
  return m ? m[1] : null;
}

// --- gather books -----------------------------------------------------------

const books = [];
for (const slug of readdirSync(PRODUCTS)) {
  const dir = join(PRODUCTS, slug);
  const todoPath = join(dir, "TODO.md");
  if (!existsSync(todoPath)) continue;
  const md = readFileSync(todoPath, "utf8");
  const block = parseBlock(md);
  if (!block) continue;

  const artifacts = {};
  for (const s of STAGES) {
    const p = join(dir, s.artifact);
    let present = existsSync(p);
    if (present && s.key === "launch") {
      try { present = readdirSync(p).some((f) => f.endsWith(".json")); } catch { present = false; }
    }
    artifacts[s.key] = present;
  }

  books.push({
    slug,
    state: block.state || "active",
    short: block.short || slug,
    title: block.title || slug,
    accent: block.accent || "#C2532F",
    ship: block.ship || "",
    note: block.note || "",
    stages: block.stages,
    artifacts,
    focus: currentFocus(md),
    blockers: blockers(md),
    progress: checkboxProgress(md),
    updated: lastUpdated(md),
  });
}

// Active books first, then queued/everything else.
const rank = { active: 0, live: 0, queued: 2, shipped: 3 };
books.sort((a, b) => (rank[a.state] ?? 1) - (rank[b.state] ?? 1));

// --- render -----------------------------------------------------------------

const esc = (s) => String(s).replace(/[&<>]/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;" }[c]));

function stageState(book, key) {
  return book.stages[key] || "todo";
}

// position of the book on the pipeline = the frontier: furthest-right active
// stage, else furthest-right done stage. Reflects "where the work actually is".
function stagePosition(book) {
  let pos = "Not started";
  let lastDone = null;
  for (const s of STAGES) {
    const st = stageState(book, s.key);
    if (st === "active") pos = s.label;        // keep advancing to the rightmost active
    else if (st === "done") lastDone = s.label;
  }
  if (pos !== "Not started") return pos;
  return lastDone ? `${lastDone} done` : "Not started";
}

function pipelineHtml(book) {
  return STAGES.map((s, i) => {
    const st = stageState(book, s.key);
    const has = book.artifacts[s.key];
    const connector = i < STAGES.length - 1
      ? `<div class="conn ${["done"].includes(stageState(book, STAGE_ORDER[i + 1])) || st === "done" ? "conn-on" : ""}"></div>`
      : "";
    return `
      <div class="stage ${st}" title="${esc(s.blurb)}">
        <div class="dot">${st === "done" ? "&#10003;" : st === "active" ? "" : st === "blocked" ? "!" : ""}</div>
        <div class="stage-label">${s.label}${s.gate ? '<span class="gate" title="Hard gate: required before any ad spend">&#9888;</span>' : ""}</div>
        <div class="verify ${has ? "on" : ""}">${has ? "file on disk" : "&nbsp;"}</div>
      </div>${connector}`;
  }).join("");
}

function bookCard(book) {
  const queued = book.state === "queued";
  const blockersHtml = book.blockers.length
    ? `<div class="blockers"><div class="bl-h">Waiting on you</div>${book.blockers
        .map((b) => `<div class="chip">${esc(b)}</div>`)
        .join("")}</div>`
    : "";
  return `
  <article class="card ${book.state}" style="--accent:${esc(book.accent)}">
    <div class="card-head">
      <div>
        <span class="badge">${esc(book.short)}</span>
        <span class="state-tag ${book.state}">${esc(book.state)}</span>
      </div>
      <div class="ship">${book.ship ? "Ship: " + esc(book.ship) : ""}</div>
    </div>
    <h2>${esc(book.title)}</h2>
    <div class="pos">In <b>${esc(stagePosition(book))}</b> &middot; ${book.progress.done}/${book.progress.total} tasks done${book.updated ? " &middot; updated " + esc(book.updated) : ""}</div>

    <div class="pipeline">${pipelineHtml(book)}</div>
    <div class="bar"><span style="width:${book.progress.pct}%"></span></div>

    ${book.focus ? `<div class="next"><div class="next-h">Next</div><div class="next-b">${esc(book.focus)}</div></div>` : ""}
    ${book.note ? `<div class="note">${esc(book.note)}</div>` : ""}
    ${blockersHtml}
  </article>`;
}

const activeCount = books.filter((b) => b.state === "active").length;
const queuedCount = books.filter((b) => b.state === "queued").length;
const liveCount = books.filter((b) => b.state === "live").length;

const summaryBits = [
  liveCount ? `${liveCount} live` : "",
  activeCount ? `${activeCount} in production` : "",
  queuedCount ? `${queuedCount} queued` : "",
].filter(Boolean).join(" &middot; ");

const html = `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Pattern Atlas — catalogue dashboard</title>
<style>
  :root {
    --ink: #0E1B2C; --ink-2: #13263c; --ink-3: #1b324d;
    --cream: #F2E9D8; --muted: #8aa0bb; --line: #25405e;
    --done: #4FB286; --blocked: #d96a5b;
  }
  * { box-sizing: border-box; }
  body {
    margin: 0; background: var(--ink); color: var(--cream);
    font: 15px/1.5 ui-sans-serif, -apple-system, "Segoe UI", Roboto, sans-serif;
    background-image: radial-gradient(circle at 18% 12%, rgba(255,255,255,.04) 0 1px, transparent 1px),
                      radial-gradient(circle at 72% 30%, rgba(255,255,255,.03) 0 1px, transparent 1px),
                      radial-gradient(circle at 40% 78%, rgba(255,255,255,.035) 0 1px, transparent 1px),
                      radial-gradient(circle at 88% 70%, rgba(255,255,255,.025) 0 1px, transparent 1px);
  }
  .wrap { max-width: 980px; margin: 0 auto; padding: 48px 24px 80px; }
  header { display: flex; align-items: baseline; justify-content: space-between; gap: 16px; flex-wrap: wrap; margin-bottom: 8px; }
  h1 { font-size: 22px; letter-spacing: .3px; margin: 0; font-weight: 650; }
  h1 .mark { color: var(--muted); font-weight: 400; }
  .summary { color: var(--muted); font-size: 13px; }
  .gen { color: var(--line); font-size: 12px; margin: 4px 0 28px; }

  .card {
    position: relative; background: linear-gradient(180deg, var(--ink-2), var(--ink));
    border: 1px solid var(--line); border-radius: 14px; padding: 22px 24px;
    margin-bottom: 22px; border-left: 4px solid var(--accent);
  }
  .card.queued { opacity: .72; }
  .card-head { display: flex; justify-content: space-between; align-items: center; gap: 12px; }
  .badge { display: inline-block; background: var(--accent); color: #fff; font-size: 11px;
    font-weight: 700; letter-spacing: .8px; padding: 3px 9px; border-radius: 5px; text-transform: uppercase; }
  .state-tag { font-size: 11px; letter-spacing: .8px; text-transform: uppercase; color: var(--muted);
    border: 1px solid var(--line); border-radius: 5px; padding: 3px 8px; margin-left: 6px; }
  .state-tag.active { color: var(--done); border-color: var(--done); }
  .state-tag.live { color: #fff; background: var(--done); border-color: var(--done); }
  .ship { color: var(--muted); font-size: 12.5px; }
  h2 { font-size: 19px; margin: 14px 0 4px; font-weight: 600; }
  .pos { color: var(--muted); font-size: 12.5px; margin-bottom: 20px; }
  .pos b { color: var(--cream); }

  .pipeline { display: flex; align-items: flex-start; margin: 6px 0 16px; }
  .stage { display: flex; flex-direction: column; align-items: center; text-align: center; flex: 0 0 auto; width: 92px; }
  .dot { width: 26px; height: 26px; border-radius: 50%; display: grid; place-items: center;
    font-size: 14px; font-weight: 700; border: 2px solid var(--line); background: var(--ink-3); color: var(--cream); }
  .stage.done .dot { background: var(--done); border-color: var(--done); color: var(--ink); }
  .stage.active .dot { border-color: var(--accent); background: var(--accent);
    box-shadow: 0 0 0 4px color-mix(in srgb, var(--accent) 28%, transparent); }
  .stage.blocked .dot { background: var(--blocked); border-color: var(--blocked); color: #fff; }
  .stage.todo .dot { opacity: .5; }
  .stage-label { font-size: 12px; margin-top: 8px; font-weight: 550; }
  .stage.todo .stage-label { color: var(--muted); }
  .stage.active .stage-label { color: var(--accent); font-weight: 700; }
  .gate { color: #e0b15a; margin-left: 3px; font-size: 11px; }
  .verify { font-size: 9.5px; color: var(--line); margin-top: 3px; height: 12px; letter-spacing: .2px; }
  .verify.on { color: var(--muted); }
  .conn { flex: 1 1 auto; height: 2px; background: var(--line); margin-top: 13px; min-width: 8px; }
  .conn-on { background: var(--done); }

  .bar { height: 5px; background: var(--ink-3); border-radius: 3px; overflow: hidden; margin: 4px 0 18px; }
  .bar span { display: block; height: 100%; background: var(--accent); }

  .next { background: color-mix(in srgb, var(--accent) 12%, var(--ink-2)); border: 1px solid color-mix(in srgb, var(--accent) 35%, var(--line));
    border-radius: 10px; padding: 12px 14px; display: flex; gap: 12px; align-items: baseline; }
  .next-h { font-size: 10.5px; font-weight: 800; letter-spacing: 1px; text-transform: uppercase; color: var(--accent); flex: 0 0 auto; }
  .next-b { font-size: 14px; }
  .note { color: var(--muted); font-size: 12px; font-style: italic; margin-top: 10px; }

  .blockers { margin-top: 16px; }
  .bl-h { font-size: 10.5px; font-weight: 800; letter-spacing: 1px; text-transform: uppercase; color: var(--muted); margin-bottom: 8px; }
  .chip { display: inline-block; background: var(--ink-3); border: 1px solid var(--line); border-radius: 999px;
    padding: 4px 11px; font-size: 12px; margin: 0 6px 6px 0; color: var(--cream); }

  .legend { color: var(--muted); font-size: 11.5px; margin-top: 32px; display: flex; gap: 18px; flex-wrap: wrap; }
  .legend i { font-style: normal; }
  .key { display: inline-block; width: 10px; height: 10px; border-radius: 50%; margin-right: 5px; vertical-align: middle; }
</style>
</head>
<body>
  <div class="wrap">
    <header>
      <h1>Pattern Atlas <span class="mark">/ catalogue</span></h1>
      <div class="summary">${summaryBits}</div>
    </header>
    <div class="gen">Generated ${esc(new Date().toISOString().slice(0, 16).replace("T", " "))} · regenerate with <code>node tools/dashboard.mjs</code></div>

    ${books.map(bookCard).join("\n")}

    <div class="legend">
      <span><i class="key" style="background:var(--done)"></i>done</span>
      <span><i class="key" style="background:#C2532F"></i>active (book accent)</span>
      <span><i class="key" style="background:#1b324d;border:1px solid #25405e"></i>to do</span>
      <span><i class="key" style="background:var(--blocked)"></i>blocked</span>
      <span>&#9888; = hard gate before ad spend</span>
    </div>
  </div>
</body>
</html>`;

const outPath = join(ROOT, "dashboard.html");
writeFileSync(outPath, html);
console.log(`Wrote ${outPath} (${books.length} book${books.length === 1 ? "" : "s"})`);

if (process.argv.includes("--open")) {
  try { execSync(`open "${outPath}"`); } catch { /* non-mac, ignore */ }
}
