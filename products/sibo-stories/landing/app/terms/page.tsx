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
          The SIBO Pattern Atlas is an educational digital product: a synthesis of publicly shared
          recovery stories and peer-reviewed research. The people described in it are composites,
          not real individuals. It is not medical advice and must not be used as a substitute for
          professional medical consultation, diagnosis, or treatment. SIBO is a medical condition
          that requires a clinician.
        </p>
        <p className="mt-4">
          By using this site or purchasing the atlas you agree that you are responsible for your
          own health decisions and that you will consult a qualified medical professional before
          making changes to medication, supplements, or diet — particularly if you are on
          prescription medication or have any of the red-flag symptoms listed in the atlas's
          "when to see a doctor" section.
        </p>
        <p className="mt-4">
          The 30-day refund policy is the sole remedy for dissatisfaction with the product. No
          guarantees of any kind are made or implied as to health outcomes.
        </p>
        <p className="mt-4">
          Files are licensed for personal use only. Please don't redistribute. If you'd like to
          give a copy to a family member, email{" "}
          <a href="mailto:hello@patternatlas.press">hello@patternatlas.press</a> and we'll send them
          their own.
        </p>
      </article>
    </main>
  );
}
