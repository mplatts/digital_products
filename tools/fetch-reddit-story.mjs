#!/usr/bin/env node
// tools/fetch-reddit-story.mjs
//
// Fetch a single Reddit post + its top comments via Reddit's public .json
// endpoint and save it as a markdown file for the Pattern Atlas research
// workflow.
//
// USAGE
//   node tools/fetch-reddit-story.mjs <reddit-url> [--out <dir>] [--comments <n>]
//
//   node tools/fetch-reddit-story.mjs \
//     https://www.reddit.com/r/SIBO/comments/abc123/i_finally_recovered/ \
//     --out products/sibo-stories/research/source-notes/
//
// BATCH USAGE
//   cat curated-urls.txt | while read url; do
//     node tools/fetch-reddit-story.mjs "$url" \
//       --out products/sibo-stories/research/source-notes/
//     sleep 2
//   done
//
// ETHICS / LEGAL
//   - Curate URLs by hand. This script is for personal research collection,
//     not bulk scraping. Hammering Reddit with a list of 10,000 URLs is
//     scraping; reading a few hundred curated threads for research is not.
//   - The fetched files must live in a gitignored directory. They are
//     research input only — never reproduced verbatim in published material.
//   - The published Pattern Atlas books use composite cases that combine
//     details from many sources. No individual story is reproduced.
//   - Reddit's public JSON endpoint is accessed at low rate with a sensible
//     User-Agent. We do not use Reddit's OAuth API or work around rate limits.
//
// REQUIRES
//   Node 20+ (native fetch). No npm dependencies.

import { writeFile, mkdir } from 'node:fs/promises';
import { join } from 'node:path';

const USER_AGENT =
  'PatternAtlas-Research/1.0 (private research workflow; ' +
  'https://patternatlas.press)';

function parseArgs(argv) {
  const args = { url: null, out: 'source-notes', maxComments: 30 };
  for (let i = 0; i < argv.length; i++) {
    const a = argv[i];
    if (a === '--out') args.out = argv[++i];
    else if (a === '--comments') args.maxComments = parseInt(argv[++i], 10);
    else if (a === '--help' || a === '-h') {
      showHelp();
      process.exit(0);
    } else if (!a.startsWith('--') && !args.url) {
      args.url = a;
    }
  }
  return args;
}

function showHelp() {
  console.log(`
fetch-reddit-story — save a Reddit thread as markdown for research notes.

Usage:
  node tools/fetch-reddit-story.mjs <reddit-url> [options]

Options:
  --out <dir>          Output directory (default: source-notes/)
  --comments <n>       Max comments to capture, top-sorted (default: 30)
  --help, -h           Show this help

Output filename: <post-id>-<title-slug>.md (post-id is Reddit's stable ID).
Output directory should be gitignored. See shared/RESEARCH-WORKFLOW.md.
`);
}

function slugify(s, max = 60) {
  return (s || '')
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-+|-+$/g, '')
    .slice(0, max);
}

function jsonUrl(rawUrl) {
  const u = new URL(rawUrl);
  let path = u.pathname.replace(/\/+$/, '');
  if (!path.endsWith('.json')) path += '.json';
  // ?sort=top&limit=100 — get top-sorted comments, plenty of headroom
  return `https://www.reddit.com${path}?sort=top&limit=100&raw_json=1`;
}

async function fetchJson(url) {
  const res = await fetch(url, {
    headers: { 'User-Agent': USER_AGENT, Accept: 'application/json' },
  });
  if (!res.ok) {
    throw new Error(`HTTP ${res.status} (${res.statusText}) for ${url}`);
  }
  return res.json();
}

// Walk the comment tree in display order (top by default), capturing depth.
function walkComments(children, depth = 0, out = [], limit = Infinity) {
  if (!Array.isArray(children)) return out;
  for (const child of children) {
    if (out.length >= limit) return out;
    if (!child || child.kind !== 't1') continue;
    const c = child.data;
    if (!c || !c.body) continue;
    if (c.body === '[deleted]' || c.body === '[removed]') continue;
    out.push({
      author: c.author,
      score: c.score,
      body: c.body,
      depth,
      permalink: `https://www.reddit.com${c.permalink}`,
      created_utc: c.created_utc,
    });
    const replies = c.replies && c.replies.data && c.replies.data.children;
    if (replies && out.length < limit) {
      walkComments(replies, depth + 1, out, limit);
    }
  }
  return out;
}

function escapeYaml(s) {
  return (s || '').replace(/"/g, '\\"').replace(/\n/g, ' ').trim();
}

function indent(body, depth) {
  if (depth === 0) return body;
  const prefix = '> '.repeat(Math.min(depth, 4));
  return body
    .split('\n')
    .map((line) => (line.length ? prefix + line : prefix.trim()))
    .join('\n');
}

function toMarkdown(post, comments) {
  const lines = [];
  // YAML frontmatter
  lines.push('---');
  lines.push('source_type: reddit');
  lines.push(`source_url: ${post.permalink}`);
  lines.push(`post_id: ${post.id}`);
  lines.push(`title: "${escapeYaml(post.title)}"`);
  lines.push(`author: ${post.author}`);
  lines.push(`subreddit: r/${post.subreddit}`);
  lines.push(`score: ${post.score}`);
  lines.push(`upvote_ratio: ${post.upvote_ratio ?? 'unknown'}`);
  lines.push(`num_comments_total: ${post.num_comments}`);
  lines.push(`num_comments_captured: ${comments.length}`);
  lines.push(`posted: ${new Date(post.created_utc * 1000).toISOString()}`);
  lines.push(`fetched: ${new Date().toISOString()}`);
  lines.push('pattern_tag: # assign in Phase 3');
  lines.push('---');
  lines.push('');
  lines.push(`# ${post.title}`);
  lines.push('');
  lines.push(
    `> Posted by **u/${post.author}** in **r/${post.subreddit}** · ` +
      `score ${post.score} · ` +
      `[original thread](${post.permalink})`
  );
  lines.push('');
  lines.push('## Post');
  lines.push('');
  lines.push(post.selftext || '_(no post body — link or image post)_');
  lines.push('');
  lines.push(`## Comments (top ${comments.length})`);
  lines.push('');
  for (const c of comments) {
    const header =
      `**u/${c.author}** · score ${c.score}` +
      (c.depth > 0 ? ` · depth ${c.depth}` : '') +
      ` · [link](${c.permalink})`;
    lines.push(indent(header, c.depth));
    lines.push(indent('', c.depth));
    lines.push(indent(c.body, c.depth));
    lines.push('');
  }
  return lines.join('\n');
}

async function main() {
  const args = parseArgs(process.argv.slice(2));
  if (!args.url) {
    showHelp();
    process.exit(1);
  }

  const ju = jsonUrl(args.url);
  console.error(`-> fetching ${ju}`);

  const data = await fetchJson(ju);
  if (!Array.isArray(data) || data.length < 2) {
    throw new Error('unexpected response shape from Reddit');
  }

  const postChild = data[0]?.data?.children?.[0];
  if (!postChild || postChild.kind !== 't3') {
    throw new Error('could not find post in response');
  }
  const post = postChild.data;

  const commentChildren = data[1]?.data?.children || [];
  const comments = walkComments(commentChildren, 0, [], args.maxComments);

  const filename = `${post.id}-${slugify(post.title)}.md`;
  await mkdir(args.out, { recursive: true });
  const fullpath = join(args.out, filename);
  await writeFile(fullpath, toMarkdown(post, comments));

  console.error(
    `<- wrote ${fullpath}  (${comments.length} comments, post score ${post.score})`
  );
}

main().catch((err) => {
  console.error(`error: ${err.message}`);
  process.exit(1);
});
