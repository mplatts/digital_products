const FAQS: Array<{ q: string; a: string }> = [
  {
    q: "Is this medical advice?",
    a: "No. This is one person's lived experience of what worked, written up as a guide. Not medical advice. If you're on prescription medication or have severe symptoms, talk to your doctor before changing anything.",
  },
  {
    q: "Who is this NOT for?",
    a: "Anyone with severe or escalating symptoms, blood in stool, unintended weight loss, difficulty swallowing, diagnosed Barrett's oesophagus, ulcers, or H. pylori. The first 8 pages of the guide cover the 'when to see a doctor instead' list in detail.",
  },
  {
    q: "Will this get me off my PPI / antacid?",
    a: "That's not the framing of the guide and not something to attempt without medical supervision. Stopping PPIs abruptly can cause rebound acid hypersecretion. If you're on a PPI, work with your prescriber.",
  },
  {
    q: "How long is it?",
    a: "About 45 pages. PDF and EPUB. Heavy on bullets, light on filler. The last few pages are printable trigger-tracker sheets.",
  },
  {
    q: "What's the refund policy?",
    a: "30 days, no questions. Email us, get refunded. We'd rather you have your $19 back than feel stuck with a thing that didn't help you.",
  },
  {
    q: "Will I get spammed?",
    a: "You'll get the delivery email and three short check-in emails over two weeks. One-click unsubscribe on each. We don't sell email addresses to anyone.",
  },
];

export function FAQ() {
  return (
    <section className="px-6 py-16 bg-[var(--color-muted)]/50">
      <div className="mx-auto max-w-2xl">
        <h2 className="font-serif text-3xl md:text-4xl tracking-tight">Common questions</h2>
        <dl className="mt-8 divide-y divide-[var(--color-border)]">
          {FAQS.map(({ q, a }) => (
            <details key={q} className="group py-5">
              <summary className="flex cursor-pointer items-start justify-between gap-4 text-base md:text-lg font-medium">
                <span>{q}</span>
                <span
                  aria-hidden
                  className="mt-1 inline-block h-5 w-5 shrink-0 rounded-full bg-[var(--color-muted)] text-center text-sm leading-5 group-open:rotate-45 transition-transform"
                >
                  +
                </span>
              </summary>
              <p className="mt-3 text-[var(--color-muted-foreground)] prose-narrow">{a}</p>
            </details>
          ))}
        </dl>
      </div>
    </section>
  );
}
