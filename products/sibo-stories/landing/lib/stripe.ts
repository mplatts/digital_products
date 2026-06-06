import "server-only";
import Stripe from "stripe";
import { requireServer, serverEnv } from "./env";

let _client: Stripe | null = null;

export function stripe(): Stripe {
  if (!_client) {
    _client = new Stripe(requireServer("STRIPE_SECRET_KEY"), {
      apiVersion: "2025-08-27.basil",
      typescript: true,
    });
  }
  return _client;
}

export function priceId(): string {
  return requireServer("STRIPE_PRICE_ID");
}

export function webhookSecret(): string {
  return requireServer("STRIPE_WEBHOOK_SECRET");
}

export function hasStripeConfig(): boolean {
  return Boolean(serverEnv.STRIPE_SECRET_KEY && serverEnv.STRIPE_PRICE_ID);
}
