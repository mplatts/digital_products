#!/usr/bin/env node
// gen-image.mjs — generate images via OpenAI gpt-image-2
//
// Usage:
//   node --env-file=.env.local tools/gen-image.mjs \
//     --prompt "A clean line-art diagram of a person kneeling..." \
//     --out products/acid-reflux-ebook/product/assets/diagrams/step-1.png
//
//   node --env-file=.env.local tools/gen-image.mjs \
//     --prompt-file tools/prompts/upside-down-step-1.txt \
//     --out products/acid-reflux-ebook/product/assets/diagrams/step-1.png \
//     --size 1024x1536 --quality high --n 2
//
// Flags:
//   --prompt        Inline prompt (quote it)
//   --prompt-file   Path to a .txt file containing the prompt
//   --out           Output file path (.png/.jpeg/.webp inferred from extension)
//   --size          1024x1024 | 1536x1024 | 1024x1536 | 2048x2048  (default 1024x1024)
//   --quality       low | medium | high | auto  (default high)
//   --n             Number of variants (default 1). Files are suffixed -1, -2, ...
//   --background    opaque | auto  (default opaque for diagrams)
//   --model         Override model (default gpt-image-2)
//   --dry-run       Print the request body and exit without calling the API

import { writeFile, readFile, mkdir } from "node:fs/promises";
import { dirname, extname, basename, join } from "node:path";

const ENDPOINT = "https://api.openai.com/v1/images/generations";

const args = parseArgs(process.argv.slice(2));

if (!args.out) die("--out is required");
if (!args.prompt && !args["prompt-file"]) die("--prompt or --prompt-file is required");

const prompt = args.prompt ?? (await readFile(args["prompt-file"], "utf8")).trim();
const ext = extname(args.out).slice(1).toLowerCase() || "png";
if (!["png", "jpeg", "jpg", "webp"].includes(ext)) die(`unsupported output extension: .${ext}`);
const outputFormat = ext === "jpg" ? "jpeg" : ext;

const body = {
  model: args.model ?? "gpt-image-2",
  prompt,
  size: args.size ?? "1024x1024",
  quality: args.quality ?? "high",
  n: Number(args.n ?? 1),
  background: args.background ?? "opaque",
  output_format: outputFormat,
};

if (args["dry-run"]) {
  console.log(JSON.stringify(body, null, 2));
  process.exit(0);
}

const key = process.env.OPENAI_API_KEY;
if (!key) die("OPENAI_API_KEY missing. Add it to .env.local and run with `node --env-file=.env.local ...`");

console.error(`→ ${body.model} | ${body.size} | quality=${body.quality} | n=${body.n}`);
const t0 = Date.now();

const res = await fetch(ENDPOINT, {
  method: "POST",
  headers: { Authorization: `Bearer ${key}`, "Content-Type": "application/json" },
  body: JSON.stringify(body),
});

if (!res.ok) {
  const errText = await res.text();
  die(`OpenAI API error ${res.status}: ${errText}`);
}

const json = await res.json();
const images = json.data ?? [];
if (!images.length) die(`no images returned: ${JSON.stringify(json).slice(0, 500)}`);

await mkdir(dirname(args.out), { recursive: true });

const base = args.out.slice(0, -ext.length - 1);
const paths = [];
for (let i = 0; i < images.length; i++) {
  const path = images.length === 1 ? args.out : `${base}-${i + 1}.${ext}`;
  await writeFile(path, Buffer.from(images[i].b64_json, "base64"));
  paths.push(path);
}

// Save the prompt next to the first image for reproducibility
const promptSidecar = join(dirname(paths[0]), basename(paths[0], `.${ext}`) + ".prompt.txt");
await writeFile(promptSidecar, prompt);

const elapsed = ((Date.now() - t0) / 1000).toFixed(1);
console.error(`✓ ${paths.length} image(s) saved in ${elapsed}s`);
for (const p of paths) console.log(p);

function parseArgs(argv) {
  const out = {};
  for (let i = 0; i < argv.length; i++) {
    const a = argv[i];
    if (!a.startsWith("--")) continue;
    const key = a.slice(2);
    const next = argv[i + 1];
    if (next === undefined || next.startsWith("--")) {
      out[key] = true;
    } else {
      out[key] = next;
      i++;
    }
  }
  return out;
}

function die(msg) {
  console.error(`✗ ${msg}`);
  process.exit(1);
}
