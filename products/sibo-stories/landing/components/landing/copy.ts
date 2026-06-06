import type { Variant } from "@/lib/analytics/events";

/**
 * Landing-page copy variants. The PostHog `landing_variant` flag
 * decides which variant a visitor sees; weights are mutated by the cron.
 *
 * COMPLIANCE (see products/sibo-stories/COMPLIANCE.md — read before editing):
 *   - No "cure / treat / heal / eradicate / eliminate / get rid of" anywhere.
 *   - No drug or supplement names in hero/landing copy (Rifaximin, Neomycin,
 *     LDN, etc. are fine *inside the book* with citations, never out here).
 *   - Composite framing disclosed up front. No before/after. No superlatives.
 *   - "Questions to bring to your doctor" is the single safest framing — use it.
 *
 * Adding a new variant:
 *   1. Add the key here.
 *   2. Add it to the `Variant` union in lib/analytics/events.ts.
 *   3. Run a PostHog API call to add it to the feature-flag payload.
 *   4. Wait until the previous test reaches significance before adding more.
 */

export type LandingCopy = {
  hero: {
    eyebrow: string;
    headline: string;
    subhead: string;
    primaryCta: string;
    secondaryCta: string;
  };
  socialProof: string;
  promise: { title: string; bullets: string[] };
  price: { current: string; original?: string; note: string };
};

export const COPY: Record<Variant, LandingCopy> = {
  // Hook angle 1 (primary): ranked-by-what-works.
  control: {
    hero: {
      eyebrow: "Educational research synthesis · not medical advice",
      headline: "Ten paths out of SIBO, ranked by what's actually working.",
      subhead:
        "Most SIBO advice is one person's anecdote or one clinic's opinion. This atlas reads the public recovery stories and the published research behind each path, then ranks them — so you can see the whole map before your next appointment.",
      primaryCta: "Get the free SIBO Recovery Map",
      secondaryCta: "What's inside →",
    },
    socialProof:
      "Built from analysing publicly shared recovery stories and the peer-reviewed research behind each protocol. Clearly-labelled composites — not real individuals.",
    promise: {
      title: "What the atlas covers",
      bullets: [
        "Ten recovery paths, each ranked by how much real-world and published evidence stands behind it",
        "What the research literature actually says about the antimicrobial, dietary, and motility approaches people try",
        "Where each path tends to fit — and the red flags that mean you should see a doctor first",
        "The questions worth bringing to your gastroenterologist for each path",
        "A printable one-page map of all ten paths",
      ],
    },
    price: {
      current: "$27",
      original: "$39",
      note: "Launch price when the atlas ships. Map-list subscribers get first access.",
    },
  },
  // Hook angle 2: research-arbitrage / time-saving.
  v1: {
    hero: {
      eyebrow: "A research synthesis, not another forum thread",
      headline: "Someone read the SIBO recovery stories so you don't have to.",
      subhead:
        "Hundreds of public recovery stories and the studies behind each protocol, synthesised into ten clearly-ranked paths — with the cautions, and the questions to ask your doctor, for every one.",
      primaryCta: "Get the free SIBO Recovery Map",
      secondaryCta: "See the ten paths →",
    },
    socialProof:
      "A synthesis of public recovery stories and peer-reviewed research. The people in the atlas are composites built from patterns — no individual story is reproduced.",
    promise: {
      title: "Inside the atlas",
      bullets: [
        "The ten paths, ranked — so you start where the evidence is strongest, not where the loudest forum post points",
        "What the published research says about each approach, cited, in plain language",
        "When a path is the wrong fit, and the symptoms that mean: stop, see a clinician",
        "A printable questions-for-your-doctor sheet for every path",
        "The one-page recovery map, free, before the full atlas ships",
      ],
    },
    price: {
      current: "$27",
      original: "$39",
      note: "Launch price when the atlas ships. Map-list subscribers get first access.",
    },
  },
};
