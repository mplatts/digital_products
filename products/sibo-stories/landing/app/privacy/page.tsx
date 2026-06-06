import Link from "next/link";

export const metadata = { title: "Privacy Policy" };

export default function Page() {
  return (
    <main className="px-6 py-16">
      <article className="mx-auto max-w-2xl prose-narrow">
        <p>
          <Link href="/" className="text-sm text-[var(--color-muted-foreground)] hover:underline">
            ← Back
          </Link>
        </p>
        <h1 className="mt-6 font-serif text-4xl tracking-tight">Privacy policy</h1>
        <p className="mt-6">Last updated: {new Date().toISOString().slice(0, 10)}</p>

        <h2 className="mt-8 text-xl font-semibold">What we collect</h2>
        <ul className="mt-3 list-disc pl-6">
          <li>Email address (when you opt in or buy)</li>
          <li>Payment details (handled by Stripe — we never see card numbers)</li>
          <li>Anonymous behaviour data: page views, scroll depth, time on page, clicks (PostHog)</li>
          <li>Ad attribution signals (cookies and hashed event IDs sent to Meta CAPI)</li>
        </ul>

        <h2 className="mt-8 text-xl font-semibold">What we never collect</h2>
        <ul className="mt-3 list-disc pl-6">
          <li>Health information beyond what you voluntarily share by email</li>
          <li>Card numbers, bank details, or government identifiers</li>
          <li>Your contacts or location</li>
        </ul>

        <h2 className="mt-8 text-xl font-semibold">Who we share with</h2>
        <ul className="mt-3 list-disc pl-6">
          <li>Stripe — payment processing</li>
          <li>Resend — email delivery</li>
          <li>PostHog — anonymous behaviour analytics</li>
          <li>Meta (Facebook) — ad measurement; we send hashed signals only</li>
          <li>Vercel — hosting and platform analytics</li>
        </ul>
        <p className="mt-3">We do not sell your data. Ever.</p>

        <h2 className="mt-8 text-xl font-semibold">Your rights</h2>
        <p className="mt-3">
          Email <a href="mailto:hello@patternatlas.press">hello@patternatlas.press</a> to request a
          copy of your data, correct it, or delete it. We'll respond within 30 days.
        </p>
      </article>
    </main>
  );
}
