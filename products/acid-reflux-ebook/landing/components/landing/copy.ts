import type { Variant } from "@/lib/analytics/events";

/**
 * Landing-page copy variants. The PostHog `landing_variant` flag
 * decides which variant a visitor sees; weights are mutated by the cron.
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
  control: {
    hero: {
      eyebrow: "Educational guide · not medical advice",
      headline: "A calmer evening, without the antacid bottle.",
      subhead:
        "I had reflux every night for years. Then I changed two things — a 90-second pre-meal cue and a small food protocol. Here's the guide.",
      primaryCta: "Get the guide — $19",
      secondaryCta: "Free trigger tracker (1-pager)",
    },
    socialProof:
      "Built from one person's working routine — not from clinical trials.",
    promise: {
      title: "What's inside",
      bullets: [
        "The 90-second pre-meal cue, step by step (with diagrams)",
        "Three foods I quietly cut — none of them are the obvious ones",
        "Eight plant types I added back, and when",
        "When NOT to use this approach (see your doctor instead)",
        "Printable trigger tracker pages",
      ],
    },
    price: {
      current: "$19",
      original: "$27",
      note: "Launch price. Reverts to $27 soon.",
    },
  },
  v1: {
    hero: {
      eyebrow: "A 45-page guide, no fluff",
      headline: "What I wish I'd known before five years of Tums.",
      subhead:
        "Forty-five pages of what worked: a posture cue, a food protocol, and a clear list of when this isn't enough and you should see a doctor instead.",
      primaryCta: "Read the guide — $19",
      secondaryCta: "Or get the free 1-page tracker",
    },
    socialProof:
      "First-person account of one person's relief routine — your mileage may vary.",
    promise: {
      title: "Inside the 45 pages",
      bullets: [
        "Pages 1–8: when this isn't the right approach (read first)",
        "Pages 9–22: the cue and the meal-time rules",
        "Pages 23–34: the food protocol and the plant-diversity layer",
        "Pages 35+: printable trigger tracker",
      ],
    },
    price: {
      current: "$19",
      original: "$27",
      note: "Launch price. Goes up next week.",
    },
  },
};
