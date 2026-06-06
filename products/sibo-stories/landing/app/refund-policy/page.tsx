import Link from "next/link";

export const metadata = { title: "Refund Policy" };

export default function Page() {
  return (
    <main className="px-6 py-16">
      <article className="mx-auto max-w-2xl prose-narrow">
        <p>
          <Link href="/" className="text-sm text-[var(--color-muted-foreground)] hover:underline">
            ← Back
          </Link>
        </p>
        <h1 className="mt-6 font-serif text-4xl tracking-tight">Refund policy</h1>
        <p className="mt-6">
          We offer a <strong>30-day, no-questions-asked refund</strong> on the atlas. If it isn't
          useful to you, email{" "}
          <a href="mailto:hello@patternatlas.press">hello@patternatlas.press</a> with your order
          email or Stripe receipt number and we'll refund the full amount.
        </p>
        <p className="mt-4">
          Refunds typically appear on your statement within 5–10 business days, depending on your
          card issuer.
        </p>
        <p className="mt-4">
          We don't require you to delete the files. We'd rather you have them.
        </p>
      </article>
    </main>
  );
}
