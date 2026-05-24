import Link from "next/link";

export const metadata = { title: "Terms" };

export default function Page() {
  return (
    <main className="px-6 py-16">
      <article className="mx-auto max-w-2xl prose-narrow">
        <p>
          <Link href="/" className="text-sm text-[var(--color-muted-foreground)] hover:underline">
            ← Back
          </Link>
        </p>
        <h1 className="mt-6 font-serif text-4xl tracking-tight">Terms</h1>
        <p className="mt-6">
          The guide is sold as an educational digital product. The content reflects one person's
          personal experience and is not medical advice. Do not use it as a substitute for
          professional medical consultation, diagnosis, or treatment.
        </p>
        <p className="mt-4">
          By purchasing the guide you agree that you are responsible for your own health decisions
          and that you will consult a qualified medical professional before making changes to
          medication, diet, or exercise — particularly if you are on prescription medication or
          have any of the conditions listed in the guide's "when to see a doctor instead" section.
        </p>
        <p className="mt-4">
          The 30-day refund policy is the sole remedy for dissatisfaction with the product. No
          guarantees of any kind are made or implied as to outcomes.
        </p>
        <p className="mt-4">
          Files are licensed for personal use only. Please don't redistribute. If you'd like to
          give a copy to a family member, email me and I'll send them their own.
        </p>
      </article>
    </main>
  );
}
