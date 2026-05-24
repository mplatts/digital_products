/**
 * Stable event names. Don't rename without updating ANALYTICS.md and the
 * cron's PostHog funnel queries.
 */
export const Events = {
  variantExposed: "landing_variant_exposed",
  scrollDepth: "scroll_depth",
  dwellMilestone: "dwell_milestone",
  ctaClickPrimary: "cta_click_primary",
  ctaClickLeadMagnet: "cta_click_lead_magnet",
  leadMagnetSubmitted: "lead_magnet_submitted",
  checkoutStarted: "checkout_started",
  purchaseCompleted: "purchase_completed",
  refundIssued: "refund_issued",
  deliveryEmailSent: "delivery_email_sent",
  deliveryEmailOpened: "delivery_email_opened",
  magicLinkClicked: "magic_link_clicked",
} as const;

export type EventName = (typeof Events)[keyof typeof Events];

export const VariantFlag = "landing_variant";
export type Variant = "control" | "v1";
