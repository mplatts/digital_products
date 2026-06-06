import "./globals.css";
import type { Metadata } from "next";
import { Analytics } from "@vercel/analytics/next";
import { PostHogProvider } from "@/components/analytics/PostHogProvider";
import { MetaPixel } from "@/components/analytics/MetaPixel";
import { CookieBanner } from "@/components/landing/CookieBanner";

export const metadata: Metadata = {
  title: "The SIBO Pattern Atlas — ten recovery paths, ranked by the evidence",
  description:
    "A research synthesis of how people recover from SIBO: ten paths, ranked by what the recovery stories and the published research actually show. Educational, not medical advice.",
  metadataBase: new URL(
    process.env.NEXT_PUBLIC_SITE_URL || "https://patternatlas.press",
  ),
  openGraph: {
    type: "website",
    title: "The SIBO Pattern Atlas — ten recovery paths, ranked by the evidence",
    description:
      "Ten paths out of SIBO, ranked by what's actually working. A synthesis of public recovery stories and peer-reviewed research.",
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
