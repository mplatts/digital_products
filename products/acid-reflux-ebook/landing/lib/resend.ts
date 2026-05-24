import "server-only";
import { Resend } from "resend";
import { requireServer, serverEnv } from "./env";

let _client: Resend | null = null;

export function resend(): Resend {
  if (!_client) {
    _client = new Resend(requireServer("RESEND_API_KEY"));
  }
  return _client;
}

export function fromEmail(): string {
  return serverEnv.RESEND_FROM_EMAIL || "Matt <matt@example.com>";
}

export function hasResendConfig(): boolean {
  return Boolean(serverEnv.RESEND_API_KEY);
}
