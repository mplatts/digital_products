# Pattern Atlas research workflow

> How we go from a condition name to a defensible 10-pattern atlas. Same workflow every book.
> Last updated: 2026-05-23

The methodology page in every Pattern Atlas book is a real promise: we analysed ~100+ publicly shared stories and ~40+ peer-reviewed papers, identified the archetypal recovery paths, and wrote composite cases that capture them. If the book's marketing copy says *"we read 247 stories so you don't have to,"* then **the reading needs to actually have happened.** This document is how that reading actually happens.

---

## The "no bulk scraping" rule (and the line between scraping and curated fetching)

We do not bulk-scrape patient forums. We do not buy access to Pushshift-style archives. We do not run automated content-extraction pipelines against unbounded URL lists.

We **do** fetch individually curated threads via the public Reddit JSON API (`tools/fetch-reddit-story.mjs`) — one story at a time, URLs hand-picked by the editor, low rate, sensible User-Agent. That's the difference between bulk scraping and personal research collection.

Why the distinction matters:

1. **Reddit's TOS prohibits commercial bulk scraping** but does not (and could not) prohibit reading and saving individual threads for research. The API exists precisely for personal access. Saving 150 hand-curated threads to disk is research; pointing a crawler at `r/SIBO/new` is scraping.
2. **Facebook groups** have stricter TOS. We do not save private group content — only public posts, and even then, by hand.
3. **Practitioner blog testimonials** are individually copyrighted. We read them in browser; we do not save them to disk verbatim.
4. **The published output is what matters legally,** not the research inputs. We can save anything publicly readable for personal research; we cannot reproduce it verbatim, closely paraphrase it, or include identifying details in published work. The IP firewall lives at the *publication* boundary, not the *reading* boundary.

## What goes on disk vs what gets published

| Material | Saved to disk? | Where? | Appears in published book? |
|---|---|---|---|
| Reddit threads (curated, via `fetch-reddit-story.mjs`) | Yes, verbatim | `products/<slug>/research/source-notes/` (gitignored) | **No** — composites only |
| Facebook public posts | Hand-noted, never verbatim | Same | No |
| YouTube transcripts (research interviews) | Yes, verbatim | Same | No |
| Peer-reviewed papers (PDFs) | Yes (under fair-use research) | `products/<slug>/research/papers/` (gitignored) | Cited only — DOI + brief paraphrase |
| Author drafts of composite chapters | Yes | `products/<slug>/product/` (committed) | **Yes** — this is the published material |

The discipline is: **source-notes/ never escapes the local machine. Composite chapters cross-check against source-notes/ to ensure no verbatim leakage.** A trivial `rg -F "<unique phrase from source>" products/<slug>/product/` should return zero hits for any source phrase before a chapter ships.

---

## The five-phase workflow per book

### Phase 1 — Landscape survey (1–2 days)

Goal: name the major players, treatments, communities, debates, and dissents in this condition. Output: a `LANDSCAPE.md` doc in `products/<slug>/research/`.

Tools:
- **Perplexity** (web tool, paid tier preferred for citation depth). Queries like:
  - *"What are the most-discussed recovery patterns for [condition] on Reddit and patient forums?"*
  - *"Who are the recognised researchers and clinicians in the [condition] space?"*
  - *"What are the main treatment debates in [condition]?"*
  - *"What protocols are mentioned most frequently in [condition] recovery stories?"*
  - *"What are the recognised subtypes of [condition], and do they require different treatment approaches?"*
- **Google Scholar** for the researcher names that surface. Quick scan of their top papers.
- **PubMed** for clinical guidelines and recent reviews.

Output for Phase 1:
- 10–20 candidate recovery pattern names (will narrow later)
- 5–10 researcher names whose work we'll cite
- 3–5 community/forum URLs to manually read
- List of contested or debunked protocols to either explain critically or exclude

Time-box: 2 days max. If you're still surveying after day 3, you're not converging.

### Phase 2 — Source collection (3–5 days)

Goal: collect 80–150 source stories into the gitignored `products/<slug>/research/source-notes/` directory. Each story is one markdown file with the full thread + top comments + URL + metadata, captured via `tools/fetch-reddit-story.mjs`.

Two complementary collection paths:

**A. Reddit threads (the main source) — use the fetch script.**

```bash
# One story at a time
node tools/fetch-reddit-story.mjs \
  https://www.reddit.com/r/SIBO/comments/<id>/... \
  --out products/sibo-stories/research/source-notes/

# Batched from a curated URL list
cat products/sibo-stories/research/curated-urls.txt | while read url; do
  node tools/fetch-reddit-story.mjs "$url" \
    --out products/sibo-stories/research/source-notes/
  sleep 2
done
```

The script saves the post + top 30 comments + full metadata as one markdown file per story. Curate the URL list by hand: r/<condition> top-of-all-time + top-of-year + threads surfaced by Perplexity in Phase 1. Sleep between fetches; we are not in a hurry.

**B. Non-Reddit sources — hand-noted.**

YouTube recovery interviews, podcast patient features, public blog testimonials: read in browser, hand-write a structured note in the same `source-notes/` directory. Use the same frontmatter shape so Phase 3 clustering works uniformly. Do not copy/paste long blocks verbatim from blogs (they're copyrighted by individuals); do summarise into your own words with the URL preserved.

Suggested structure for hand-noted sources (separate from the script output):

```markdown
---
source_type: youtube | podcast | blog | facebook
source_url: <url>
title: "<title in your own words>"
subreddit_or_show: <where it lives>
score: na
posted: 2024-09-12
fetched: 2026-05-23
pattern_tag: # assign in Phase 3
---

## Summary (your words, not theirs)

Patient tried X, then Y, then Z. Reported symptom resolution at week N. Mentions practitioner W. Key turning point was [specific observation].

## Notable
- One-line observations about pattern fit, surprises, or contradictions with the literature.

## Direct quotes (use sparingly — only what you might want to discuss as research subject)
- "[quote]" — clearly attributed, only if essential.
```

**`source-notes/` is gitignored** at `products/*/research/source-notes/` (see project `.gitignore`). Verify with `git check-ignore -v products/<slug>/research/source-notes/<file>.md` before adding new content.

**Verbatim text in source-notes is OK** because it never leaves the gitignored directory. The IP firewall is at the *publication* boundary, not the *reading* boundary — see the "What goes on disk vs what gets published" section above.

**Before any chapter ships,** run a sanity check:
```bash
# Pick 5-10 distinctive phrases from a draft chapter; grep across source-notes.
# Any hit = potential verbatim leakage. Rewrite.
rg -F "<phrase from draft>" products/<slug>/research/source-notes/
```

### Phase 3 — Pattern detection (1–2 days)

Goal: cluster the 80–150 source notes into archetypal patterns. Output: the locked pattern list for this book (target 10).

Tools:
- An LLM with the full `source-notes/` content loaded into context. Prompt: *"These are structured notes from 120 SIBO recovery stories. Cluster them by protocol pattern. For each cluster, summarise the common timeline, treatments, and outcome shape. Output as JSON."*
- Manual review of the LLM output — patterns that don't have at least 8–10 source-note backers are weak and should be cut or merged.
- Cross-reference against the candidate pattern list from Phase 1. Drop patterns that lacked source support; add patterns that emerged from the data.

Output for Phase 3:
- `products/<slug>/PATTERNS.md` — the locked list of patterns with one-line summaries, source-count, and key-literature-citations-to-include.

### Phase 4 — Literature backing (2–3 days)

Goal: for each pattern, find the 3–6 peer-reviewed papers we'll cite in that chapter's "What the research says" box.

Tools:
- **PubMed** (free, authoritative)
- **Google Scholar** for citation depth + finding follow-on work
- **Sci-Hub** if institutionally locked (judgment call, but most patient-facing books include papers the patients can also read)
- **Connected Papers** (connectedpapers.com) for finding related research clusters

Output for Phase 4:
- `products/<slug>/research/citations.bib` (BibTeX) or `citations.md` (markdown bibliography)
- Per-pattern citation list with DOIs

### Phase 5 — Composite + chapter drafting (1–2 days per pattern)

Goal: write the actual chapter. Composite character draws on patterns *across* multiple source notes — not a 1:1 with any single source.

Hard rules for composites:
- The composite character's specifics must combine details from **at least 4–5 source notes**, not just one.
- If a vivid detail from a single source is so distinctive it would be recognisable, either alter it substantially or leave it out.
- No verbatim quotes. No close paraphrase. The composite is the *pattern shape* written in narrative form.

Tools:
- Draft the narrative manually (writer-led)
- LLM-assisted research-box drafting from the citations.bib
- Diagram generation via `mcp__nanobanana__generate_image` or `tools/gen-image.mjs` (low-quality drafts first, then high-quality finals — per CLAUDE.md tooling note)

---

## Tools we use, summarised

| Tool | What for | Notes |
|---|---|---|
| **Perplexity Pro (Sonar Pro)** | Phase 1 landscape, Phase 2 URL surfacing | ~$20/mo. Best citation depth for research queries. Use the prompts in [`shared/perplexity-prompts/`](./perplexity-prompts/) |
| **`tools/fetch-reddit-story.mjs`** | Phase 2 thread collection | One URL at a time, low rate, sensible UA. Writes structured markdown to gitignored `source-notes/` |
| **PubMed** | Phase 4 peer-reviewed literature | Authoritative, free |
| **Google Scholar** | Phase 4 citation depth | Follow-on research, alt-metrics |
| **Connected Papers** | Phase 4 research-cluster discovery | Visual graph of related work |
| **Reddit's own search + sort** | Phase 2 URL curation | Sort by top/all-time + top/year; pick what to fetch with judgment |
| **YouTube transcripts** | Phase 2 interview material | Open the transcript panel, paste into hand-noted source file |
| **LLM (Claude / GPT)** | Phase 3 pattern clustering, Phase 5 drafting assistance | Loads `source-notes/` for clustering; project context loaded for synthesis |
| **nanobanana / gpt-image** | Phase 5 diagrams + cover art | Low-q drafts, high-q finals per CLAUDE.md tooling note |

## Tools we do NOT use

- **Bulk scrapers / crawlers against patient forums.** TOS violation, ethical issue. The fetch script is curated single-URL fetching, not bulk scraping — see "no bulk scraping" section above for the distinction.
- **Pushshift-style archive dumps.** Mostly defunct since 2023 and same TOS issue.
- **Mass LLM-summarisation of unread content.** Defeats the methodology promise. Source-notes/ collection is to enable *reading*, not to skip it.
- **Generative imagery of real or implied people.** No photos, no human depictions on covers or in chapters. Brand rule per [FORMAT.md](./FORMAT.md).
- **Reddit's OAuth API or rate-limit workarounds.** Stick to public unauthenticated JSON with respectful pacing.

---

## What this workflow actually defends

If we're ever questioned by:

- **A platform reviewer (Meta, Google, Stripe)** — we can show structured methodology, peer-reviewed citations, composite framing, compliance disclaimers.
- **A copyright claimant** — we can demonstrate that no individual story was reproduced or closely paraphrased; `source-notes/` is our defensible record.
- **A reader who asks "is this real?"** — yes, the methodology is honest; the composites are fictional, the patterns and research are not.
- **A future team member who joins the brand** — they can pick up the workflow and produce the next book.

The workflow is also our quality floor. If a book ships and the patterns weren't backed by ≥10 source notes each AND ≥3 peer-reviewed citations each, it's below the brand's bar. Don't ship it.

---

## Source-notes directory layout (per book)

```
products/<slug>/
├── research/
│   ├── LANDSCAPE.md          ← Phase 1 output
│   ├── source-notes/         ← Phase 2 output (gitignored)
│   │   ├── 001.md
│   │   ├── 002.md
│   │   └── ...
│   ├── citations.bib         ← Phase 4 output
│   └── citations.md          ← Phase 4 output (markdown bibliography)
└── PATTERNS.md               ← Phase 3 output (committed)
```

Add `source-notes/` to `.gitignore` for every book. The notes are working material that should not be public.
