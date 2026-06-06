const FAQS: Array<{ q: string; a: string }> = [
  {
    q: "Is this medical advice?",
    a: "No. The atlas is an educational synthesis of public recovery stories and the published research behind each approach. It is not medical advice and does not replace a gastroenterologist. SIBO needs a clinician to diagnose and to decide what's right for you.",
  },
  {
    q: "Are these real people's stories?",
    a: "No. Every person in the atlas is a clearly-labelled composite — built from patterns across many publicly shared stories plus the research literature. No individual's story is reproduced. The methodology is spelled out on page one, up front.",
  },
  {
    q: "Will it get rid of my SIBO?",
    a: "We make no such claim, and you should be wary of anyone who does. SIBO relapse is common and recovery is individual. The atlas maps what people try and what the research actually says about each path — so you can have a better-informed conversation with your doctor. It is not a cure and does not claim to be.",
  },
  {
    q: "Does it tell me what to take?",
    a: "No. It describes what published protocols and recovery stories involve, with citations, in plain language. It does not give you doses or tell you what to do — that conversation belongs with your prescriber. Each path comes with a questions-for-your-doctor sheet for exactly that reason.",
  },
  {
    q: "Who is this NOT for?",
    a: "Anyone with red-flag symptoms — significant unintended weight loss, blood in stool, severe pain, fever, persistent vomiting, or difficulty swallowing — should see a clinician now, not read an ebook. The atlas opens with the when-to-see-a-doctor list for that reason.",
  },
  {
    q: "What is the free Recovery Map, and when does the full atlas ship?",
    a: "The Map is a free one-page overview of all ten paths, ranked — yours by email today. The full atlas is in production. Join the map list and you'll get it first, at the launch price.",
  },
  {
    q: "Will I get spammed?",
    a: "You'll get the map plus a short email series as the atlas comes together. One-click unsubscribe on every email. We never sell email addresses.",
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
