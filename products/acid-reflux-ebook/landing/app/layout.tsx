import "./globals.css";
import type { Metadata } from "next";
import { Analytics } from "@vercel/analytics/next";
import { PostHogProvider } from "@/components/analytics/PostHogProvider";
import { MetaPixel } from "@/components/analytics/MetaPixel";
import { CookieBanner } from "@/components/landing/CookieBanner";

export const metadata: Metadata = {
  title: "A calmer evening — a personal guide to acid reflux relief",
  description:
    "What worked for me: a 90-second pre-meal routine and a small set of food rules. Educational guide, not medical advice.",
  metadataBase: new URL(
    process.env.NEXT_PUBLIC_SITE_URL || "https://acid-reflux-ebook.vercel.app",
  ),
  openGraph: {
    type: "website",
    title: "A calmer evening — a personal guide to acid reflux relief",
    description:
      "What worked for me: a 90-second pre-meal routine and a small set of food rules.",
  },
  twitter: { card: "summary_large_image" },
  robots: { index: true, follow: true },
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="en">
      <body className="min-h-dvh antialiased">
        <PostHogProvider>
          <MetaPixel />
          {children}
          <CookieBanner />
        </PostHogProvider>
        <Analytics />
      </body>
    </html>
  );
}
