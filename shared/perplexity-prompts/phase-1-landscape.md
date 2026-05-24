# Perplexity Phase 1 — Landscape survey

> Use this template at the start of every new Pattern Atlas book.
> Replace `[CONDITION]` with the specific condition name throughout (e.g. `SIBO`, `acid reflux`, `chronic fatigue syndrome`, `Crohn's disease`).
> Run each numbered query as a separate Perplexity Pro thread so each gets its own citation set.

## Setup

- Use **Perplexity Pro** (~$20/mo) with the **Sonar Pro** model. Free Perplexity caps citation depth.
- Create a Perplexity Space for each book so the threads stay organised.
- After each query, click through every cited link. Save the high-signal URLs into `products/<slug>/research/curated-urls.txt` — one URL per line, ready for batch fetch via `tools/fetch-reddit-story.mjs`.
- Time-box the whole Phase 1 to **2 days max**.

---

## Query 1 — Recovery pattern landscape

```
I am writing a research-synthesis book about how people recover from [CONDITION]. Treat me as a researcher, not a patient.

What are the major recovery patterns described in patient communities (Reddit, Facebook support groups, blogs) AND in the peer-reviewed clinical literature?

For each distinct pattern, give me:
- A short name for the pattern
- The protocol or sequence involved
- Who it tends to fit (which patient subtype)
- The strongest research support, with DOI or citation
- The main risks or contraindications
- 2-3 example Reddit threads, blog posts, or YouTube interviews where this pattern is discussed (with URLs)

Cover both the standard-of-care path and the alternative-medicine path. Note where they disagree. Cite all sources — I will visit each manually.
```

Expected output: ~6-12 candidate pattern names + ~15-30 high-signal source URLs to curate.

---

## Query 2 — Researchers and authorities

```
For [CONDITION], who are the recognised clinical researchers and practitioners whose work I should cite in a serious patient-facing book?

For each name, give me:
- Their institutional affiliation and credentials
- 2-3 of their most-cited or most-influential papers (with DOI)
- Their position on the main treatment debates in [CONDITION]
- Any public talks, podcasts, or YouTube interviews where they explain their work in patient-accessible language

Distinguish between:
1. Mainstream academic researchers
2. Integrative/functional medicine clinicians with publications
3. Influential patient advocates with no clinical credentials (note clearly)
```

Expected output: 5-15 names, weighted toward those with peer-reviewed citations.

---

## Query 3 — Treatment debates and contested protocols

```
For [CONDITION], what are the main treatment debates and contested protocols in the clinical literature and in patient communities?

For each debate:
- One side's position (with strongest representative paper or proponent)
- The other side's position (same)
- Where the disagreement actually lies (mechanism? efficacy? safety? cost? patient selection?)
- Current consensus, if any, or honest "still unresolved"

Examples of the kind of debate I mean: "is the elemental diet first-line or last-line?", "do probiotics help or hurt in [CONDITION]?", "is breath testing reliable?". Don't pick those specifically; surface what's actually contested for this condition.
```

Expected output: 4-8 named debates with citations on each side. Critical for honest framing in chapters.

---

## Query 4 — Subtypes and diagnostic distinctions

```
For [CONDITION], what are the recognised subtypes, phenotypes, or related-but-distinct conditions that affect treatment choice?

For each:
- The subtype name and how it's diagnosed
- How treatment differs from "default" [CONDITION]
- The literature supporting the subtype distinction (with DOI)
- Estimated prevalence of this subtype among diagnosed [CONDITION] cases
- Whether the subtype is recognised in mainstream clinical guidelines or only in specialist subcommunities

Also note: which conditions are commonly *misdiagnosed* as [CONDITION], and what the actual underlying condition usually turns out to be.
```

Expected output: 3-6 subtypes + a "commonly misdiagnosed" list. This drives Pattern 6 (diagnostic correction) in many books.

---

## Query 5 — Pseudoscience and harmful protocols to exclude

```
For [CONDITION], what alternative protocols and "natural cures" are popular online but considered pseudoscientific, harmful, or both?

For each:
- The protocol name
- Why it's popular (mechanism claimed)
- Why it's pseudoscientific or unsafe (with sources)
- Known harms reported

I am writing a research book that EXCLUDES these protocols on principle, even if they appear in patient stories. I need to know the names so I can keep an explicit exclusion list. Be direct, not diplomatic.
```

Expected output: 3-10 named protocols (e.g. MMS/chlorine dioxide, extended dry fasting, urine therapy) with safety citations. Goes into the book's COMPLIANCE.md exclusion list.

---

## Query 6 — Active patient communities

```
For [CONDITION], what are the most active and signal-rich patient communities online?

Cover:
- Reddit subreddits (with subscriber counts and a sample of the top-of-all-time threads)
- Facebook support groups (note if open or closed)
- Discord servers if any
- Specialist blogs and recovery-story sites
- YouTube channels run by patients or clinicians

For each: rough estimate of activity level, signal-to-noise quality, and whether the community welcomes researchers or is private. Note communities to read but NOT to promote into (e.g. r/<community> mods aggressively remove anything ad-shaped).
```

Expected output: a 10-20 item map of where the conversation actually happens. Drives Phase 2 source-collection and later ad-channel strategy.

---

## After running all six queries

Output: a `LANDSCAPE.md` doc in `products/<slug>/research/`.

Suggested structure:

```markdown
# [CONDITION] — Phase 1 landscape

> Phase 1 of the Pattern Atlas research workflow. See shared/RESEARCH-WORKFLOW.md.

## Candidate recovery patterns (Query 1)
1. Pattern name — one-line summary — N sources cited
2. ...

## Authorities to cite (Query 2)
- Researcher: institutional, key paper DOI, public-facing material URL

## Contested protocols (Query 3)
- Debate: side A / side B / where it actually lies

## Subtypes & diagnostic distinctions (Query 4)
- Subtype: diagnostic criteria / treatment shift / prevalence

## Exclusion list (Query 5)
- Protocol — reason for exclusion — safety citation

## Community map (Query 6)
- r/<sub> / FB group / blog: notes

## Curated URLs to fetch next (output to research/curated-urls.txt)
- url1
- url2
- ...
```

Then `LANDSCAPE.md` gets committed, `curated-urls.txt` gets committed (just URLs — no source content), and the `fetch-reddit-story.mjs` batch run in Phase 2 reads from it.
