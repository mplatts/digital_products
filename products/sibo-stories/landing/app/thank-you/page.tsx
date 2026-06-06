import Link from "next/link";

export const metadata = { title: "Thank you" };

type Props = {
  searchParams: Promise<{ session_id?: string }>;
};

export default async function Page({ searchParams }: Props) {
  const params = await searchParams;
  const ok = Boolean(params.session_id);

  return (
    <main className="px-6 py-20">
      <div className="mx-auto max-w-xl rounded-[var(--radius)] border border-[var(--color-border)] bg-white p-10 text-center shadow-[var(--shadow-card)]">
        <p className="text-xs uppercase tracking-[0.18em] text-[var(--color-muted-foreground)]">
          {ok ? "Payment received" : "Order"}
        </p>
        <h1 className="mt-3 font-serif text-3xl tracking-tight">
          Thanks. Your atlas is on its way.
        </h1>
        <p className="mt-4 text-[var(--color-muted-foreground)]">
          Check your inbox in the next minute or two. The delivery email has the PDF and EPUB
          links and is valid for 30 days. If it doesn't arrive, check promotions, then email{" "}
          <a className="underline" href="mailto:hello@patternatlas.press">
            hello@patternatlas.press
          </a>{" "}
          and we'll send a fresh link.
        </p>
        <p className="mt-8">
          <Link href="/" className="text-sm underline">
            Back to the site
          </Link>
        </p>
      </div>
    </main>
  );
}
