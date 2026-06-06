import { z } from "zod";

const serverSchema = z.object({
  NEXT_PUBLIC_SITE_URL: z.string().url().optional(),
  PRODUCT_SLUG: z.string().default("sibo-stories"),

  STRIPE_SECRET_KEY: z.string().startsWith("sk_").optional(),
  STRIPE_WEBHOOK_SECRET: z.string().startsWith("whsec_").optional(),
  STRIPE_PRICE_ID: z.string().startsWith("price_").optional(),

  RESEND_API_KEY: z.string().startsWith("re_").optional(),
  RESEND_FROM_EMAIL: z.string().optional(),

  BLOB_READ_WRITE_TOKEN: z.string().optional(),
  BLOB_EBOOK_PATH: z.string().default("ebooks/sibo-pattern-atlas-v1.pdf"),

  POSTHOG_PROJECT_API_KEY: z.string().optional(),
  POSTHOG_PERSONAL_API_KEY: z.string().optional(),
  POSTHOG_PROJECT_ID: z.string().optional(),

  META_CAPI_ACCESS_TOKEN: z.string().optional(),
  META_TEST_EVENT_CODE: z.string().optional(),

  META_AD_ACCOUNT_ID: z.string().optional(),
  META_ACCESS_TOKEN: z.string().optional(),
  META_APP_ID: z.string().optional(),
  META_APP_SECRET: z.string().optional(),

  CRON_SECRET: z.string().optional(),
  ALERT_EMAIL: z.string().email().optional(),
});

const clientSchema = z.object({
  NEXT_PUBLIC_SITE_URL: z.string().url().optional(),
  NEXT_PUBLIC_POSTHOG_KEY: z.string().optional(),
  NEXT_PUBLIC_POSTHOG_HOST: z.string().url().default("https://us.i.posthog.com"),
  NEXT_PUBLIC_META_PIXEL_ID: z.string().optional(),
});

export const serverEnv = serverSchema.parse({
  ...process.env,
});

export const clientEnv = clientSchema.parse({
  NEXT_PUBLIC_SITE_URL: process.env.NEXT_PUBLIC_SITE_URL,
  NEXT_PUBLIC_POSTHOG_KEY: process.env.NEXT_PUBLIC_POSTHOG_KEY,
  NEXT_PUBLIC_POSTHOG_HOST: process.env.NEXT_PUBLIC_POSTHOG_HOST,
  NEXT_PUBLIC_META_PIXEL_ID: process.env.NEXT_PUBLIC_META_PIXEL_ID,
});

export function requireServer<K extends keyof typeof serverEnv>(
  key: K,
): NonNullable<(typeof serverEnv)[K]> {
  const v = serverEnv[key];
  if (v === undefined || v === null || v === "") {
    throw new Error(`Missing required env: ${String(key)}. See .env.example.`);
  }
  return v as NonNullable<(typeof serverEnv)[K]>;
}
