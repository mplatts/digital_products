#!/usr/bin/env node
// tools/perplexity-phase-1.mjs
//
// Run Phase 1 (landscape survey) of the Pattern Atlas research workflow via
// the Perplexity API. Fires the six queries from
// shared/perplexity-prompts/phase-1-landscape.md against Sonar Pro and writes
// a structured LANDSCAPE.md to the book's research/ directory.
//
// USAGE
//   PERPLEXITY_API_KEY=pplx-... node tools/perplexity-phase-1.mjs <condition> [options]
//
//   node tools/perplexity-phase-1.mjs SIBO \
//     --out products/sibo-stories/research/LANDSCAPE.md
//
//   node tools/perplexity-phase-1.mjs "acid reflux" \
//     --out products/acid-reflux-ebook/research/LANDSCAPE.md
//
// Options:
//   --out <path>   Output path for LANDSCAPE.md (required)
//   --model <id>   Perplexity model id (default: sonar-pro)
//   --force        Overwrite an existing LANDSCAPE.md
//   --help, -h     Show this help
//
// COST
//   Sonar Pro pricing as of writing: roughly $5/M input + $15/M output tokens
//   (plus per-request fees on some tiers — confirm at perplexity.ai/pricing).
//   A full Phase 1 run is ~6 queries x ~500 input + ~2000 output tokens
//   = roughly $0.05-0.20 per book. Negligible. Token usage is logged to stderr.
//
// REQUIRES
//   Node 20+. No npm deps. PERPLEXITY_API_KEY in env (or load .env.local first:
//     node --env-file=.env.local tools/perplexity-phase-1.mjs ...)

import { writeFile, mkdir, access } from 'node:fs/promises';
import { dirname } from 'node:path';

const API_URL = 'https://api.perplexity.ai/chat/completions';
const DEFAULT_MODEL = 'sonar-pro';

// The six Phase 1 queries. Mirrors shared/perplexity-prompts/phase-1-landscape.md
// kept in sync by hand — if you edit one, edit the other.
function buildQueries(condition) {
  return [
    {
      id: 1,
      heading: 'Candidate recovery patterns',
      summary:
        'Major recovery patterns from patient communities + peer-reviewed literature.',
      prompt: `I am writing a research-synthesis book about how people recover from ${condition}. Treat me as a researcher, not a patient.

What are the major recovery patterns described in patient communities (Reddit, Facebook support groups, blogs) AND in the peer-reviewed clinical literature?

For each distinct pattern, give me:
- A short name for the pattern
- The protocol or sequence involved
- Who it tends to fit (which patient subtype)
- The strongest research support, with DOI or citation
- The main risks or contraindications
- 2-3 example Reddit threads, blog posts, or YouTube interviews where this pattern is discussed (with URLs)

Cover both the standard-of-care path and the alternative-medicine path. Note where they disagree. Cite all sources — I will visit each manually.`,
    },
    {
      id: 2,
      heading: 'Authorities to cite',
      summary: 'Researchers and practitioners worth citing in a serious book.',
      prompt: `For ${condition}, who are the recognised clinical researchers and practitioners whose work I should cite in a serious patient-facing book?

For each name, give me:
- Their institutional affiliation and credentials
- 2-3 of their most-cited or most-influential papers (with DOI)
- Their position on the main treatment debates in ${condition}
- Any public talks, podcasts, or YouTube interviews where they explain their work in patient-accessible language

Distinguish between:
1. Mainstream academic researchers
2. Integrative / functional medicine clinicians with publications
3. Influential patient advocates with no clinical credentials (note clearly)`,
    },
    {
      id: 3,
      heading: 'Contested protocols and debates',
      summary: 'Where the clinical and patient-community consensus diverges.',
      prompt: `For ${condition}, what are the main treatment debates and contested protocols in the clinical literature and in patient communities?

For each debate:
- One side's position (with strongest representative paper or proponent)
- The other side's position (same)
- Where the disagreement actually lies (mechanism? efficacy? safety? cost? patient selection?)
- Current consensus, if any, or honest "still unresolved"

Don't pick generic examples — surface what's actually contested for this specific condition.`,
    },
    {
      id: 4,
      heading: 'Subtypes and diagnostic distinctions',
      summary:
        'Recognised subtypes that change treatment + commonly misdiagnosed alternatives.',
      prompt: `For ${condition}, what are the recognised subtypes, phenotypes, or related-but-distinct conditions that affect treatment choice?

For each:
- The subtype name and how it's diagnosed
- How treatment differs from "default" ${condition}
- The literature supporting the subtype distinction (with DOI)
- Estimated prevalence of this subtype among diagnosed ${condition} cases
- Whether the subtype is recognised in mainstream clinical guidelines or only in specialist subcommunities

Also note: which conditions are commonly *misdiagnosed* as ${condition}, and what the actual underlying condition usually turns out to be.`,
    },
    {
      id: 5,
      heading: 'Exclusion list (pseudoscience + harmful protocols)',
      summary:
        'Named protocols to exclude from the book + safety citations for each.',
      prompt: `For ${condition}, what alternative protocols and "natural cures" are popular online but considered pseudoscientific, harmful, or both?

For each:
- The protocol name
- Why it's popular (mechanism claimed)
- Why it's pseudoscientific or unsafe (with sources)
- Known harms reported

I am writing a research book that EXCLUDES these protocols on principle, even if they appear in patient stories. I need to know the names so I can keep an explicit exclusion list. Be direct, not diplomatic.`,
    },
    {
      id: 6,
      heading: 'Active patient communities',
      summary:
        'Where the conversation actually happens online — for research + later channel strategy.',
      prompt: `For ${condition}, what are the most active and signal-rich patient communities online?

Cover:
- Reddit subreddits (with subscriber counts and a sample of the top-of-all-time threads with URLs)
- Facebook support groups (note if open or closed)
- Discord servers if any
- Specialist blogs and recovery-story sites
- YouTube channels run by patients or clinicians

For each: rough estimate of activity level, signal-to-noise quality, and whether the community welcomes researchers or is private. Note communities to read but NOT to promote into (e.g. r/<community> mods aggressively remove anything ad-shaped).`,
    },
  ];
}

function parseArgs(argv) {
  const args = {
    condition: null,
    out: null,
    model: DEFAULT_MODEL,
    force: false,
  };
  for (let i = 0; i < argv.length; i++) {
    const a = argv[i];
    if (a === '--out') args.out = argv[++i];
    else if (a === '--model') args.model = argv[++i];
    else if (a === '--force') args.force = true;
    else if (a === '--help' || a === '-h') {
      showHelp();
      process.exit(0);
    } else if (!a.startsWith('--') && !args.condition) args.condition = a;
  }
  return args;
}

function showHelp() {
  console.log(`
perplexity-phase-1 — run the Pattern Atlas landscape survey via Perplexity API.

Usage:
  PERPLEXITY_API_KEY=pplx-... node tools/perplexity-phase-1.mjs <condition> --out <path>

Examples:
  node tools/perplexity-phase-1.mjs SIBO \\
    --out products/sibo-stories/research/LANDSCAPE.md

  node tools/perplexity-phase-1.mjs "acid reflux" \\
    --out products/acid-reflux-ebook/research/LANDSCAPE.md

Options:
  --out <path>   Output path for LANDSCAPE.md (required)
  --model <id>   Perplexity model id (default: ${DEFAULT_MODEL})
  --force        Overwrite an existing file
  --help, -h     Show this help

Env:
  PERPLEXITY_API_KEY   Your Perplexity API key (required).
                       Alternative: load via node --env-file=.env.local
`);
}

async function callPerplexity(apiKey, model, query) {
  const res = await fetch(API_URL, {
    method: 'POST',
    headers: {
      Authorization: `Bearer ${apiKey}`,
      'Content-Type': 'application/json',
    },
    body: JSON.stringify({
      model,
      messages: [{ role: 'user', content: query.prompt }],
      return_citations: true,
    }),
  });
  if (!res.ok) {
    const text = await res.text();
    throw new Error(
      `Perplexity API ${res.status} ${res.statusText}\n${text.slice(0, 500)}`
    );
  }
  return res.json();
}

function fmtUsage(usage) {
  if (!usage) return '';
  const p = usage.prompt_tokens ?? '?';
  const c = usage.completion_tokens ?? '?';
  const t = usage.total_tokens ?? '?';
  return `tokens: ${p} in / ${c} out / ${t} total`;
}

function renderLandscape(condition, model, results) {
  const lines = [];
  lines.push(`# ${condition} — Phase 1 landscape`);
  lines.push('');
  lines.push(
    `> Phase 1 of the Pattern Atlas research workflow. ` +
      `Generated by \`tools/perplexity-phase-1.mjs\` on ${new Date().toISOString()} ` +
      `using \`${model}\`.`
  );
  lines.push('>');
  lines.push(
    `> See [\`shared/RESEARCH-WORKFLOW.md\`](../../../shared/RESEARCH-WORKFLOW.md) ` +
      `and [\`shared/perplexity-prompts/phase-1-landscape.md\`](../../../shared/perplexity-prompts/phase-1-landscape.md).`
  );
  lines.push('');
  lines.push(
    `**Next step:** read this file carefully. Visit cited URLs. Add high-signal Reddit threads ` +
      `to \`products/<slug>/research/curated-urls.txt\` then batch-fetch them with ` +
      `\`tools/fetch-reddit-story.mjs\`.`
  );
  lines.push('');
  for (const r of results) {
    lines.push(`---`);
    lines.push('');
    lines.push(`## ${r.query.id}. ${r.query.heading}`);
    lines.push('');
    lines.push(`_${r.query.summary}_`);
    lines.push('');
    if (r.error) {
      lines.push(`> **Query failed:** ${r.error}`);
      lines.push('');
      continue;
    }
    lines.push(r.content || '_(no content returned)_');
    lines.push('');
    if (r.citations && r.citations.length) {
      lines.push(`### Citations (Query ${r.query.id})`);
      lines.push('');
      r.citations.forEach((url, i) => {
        lines.push(`${i + 1}. ${url}`);
      });
      lines.push('');
    }
    if (r.usage) {
      lines.push(`<sub>${fmtUsage(r.usage)}</sub>`);
      lines.push('');
    }
  }
  lines.push(`---`);
  lines.push('');
  lines.push('## Total token usage');
  lines.push('');
  let totalIn = 0;
  let totalOut = 0;
  for (const r of results) {
    if (r.usage) {
      totalIn += r.usage.prompt_tokens || 0;
      totalOut += r.usage.completion_tokens || 0;
    }
  }
  lines.push(
    `- Input: **${totalIn.toLocaleString()}** tokens · Output: **${totalOut.toLocaleString()}** tokens · Total: **${(totalIn + totalOut).toLocaleString()}**`
  );
  lines.push('');
  return lines.join('\n');
}

async function fileExists(path) {
  try {
    await access(path);
    return true;
  } catch {
    return false;
  }
}

async function main() {
  const args = parseArgs(process.argv.slice(2));
  if (!args.condition || !args.out) {
    showHelp();
    process.exit(1);
  }

  const apiKey = process.env.PERPLEXITY_API_KEY;
  if (!apiKey) {
    console.error(
      'error: PERPLEXITY_API_KEY not set. Either:\n' +
        '  export PERPLEXITY_API_KEY=pplx-...\n' +
        '  # or:\n' +
        '  node --env-file=.env.local tools/perplexity-phase-1.mjs ...'
    );
    process.exit(1);
  }

  if (!args.force && (await fileExists(args.out))) {
    console.error(
      `error: ${args.out} already exists. Use --force to overwrite.`
    );
    process.exit(1);
  }

  const queries = buildQueries(args.condition);
  const results = [];

  console.error(
    `running phase 1 landscape survey for "${args.condition}" via ${args.model}`
  );
  console.error(`output -> ${args.out}`);
  console.error('');

  for (const q of queries) {
    process.stderr.write(`[${q.id}/${queries.length}] ${q.heading} ... `);
    const start = Date.now();
    try {
      const data = await callPerplexity(apiKey, args.model, q);
      const content = data.choices?.[0]?.message?.content || '';
      const citations = data.citations || data.search_results?.map((s) => s.url) || [];
      const usage = data.usage;
      const elapsed = ((Date.now() - start) / 1000).toFixed(1);
      console.error(
        `done in ${elapsed}s, ${content.length} chars, ${citations.length} citations, ${fmtUsage(usage)}`
      );
      results.push({ query: q, content, citations, usage });
    } catch (err) {
      const elapsed = ((Date.now() - start) / 1000).toFixed(1);
      console.error(`FAILED in ${elapsed}s: ${err.message}`);
      results.push({ query: q, error: err.message });
    }
  }

  await mkdir(dirname(args.out), { recursive: true });
  await writeFile(args.out, renderLandscape(args.condition, args.model, results));

  console.error('');
  console.error(`wrote ${args.out}`);
  const failed = results.filter((r) => r.error).length;
  if (failed > 0) {
    console.error(`warning: ${failed}/${results.length} queries failed`);
    process.exit(2);
  }
}

main().catch((err) => {
  console.error(`error: ${err.message}`);
  process.exit(1);
});
