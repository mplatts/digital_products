import Link from "next/link";

export function Footer() {
  return (
    <footer className="px-6 pt-16 pb-10 border-t border-[var(--color-border)] mt-10">
      <div className="mx-auto max-w-3xl text-sm text-[var(--color-muted-foreground)]">
        <p className="font-medium text-[var(--color-foreground)]">
          Educational content. Not medical advice.
        </p>
        <p className="mt-2 prose-narrow">
          The content of this site and the guide is the personal experience of one person and is
          provided for educational purposes only. It is not intended to diagnose, treat, cure, or
          prevent any disease. If you are on prescription medication or have severe symptoms,
          consult your doctor before making changes to diet, exercise, or medication.
        </p>
        <nav className="mt-6 flex flex-wrap gap-x-6 gap-y-2">
          <Link href="/refund-policy" className="hover:underline">
            Refund policy
          </Link>
          <Link href="/privacy" className="hover:underline">
            Privacy
          </Link>
          <Link href="/terms" className="hover:underline">
            Terms
          </Link>
          <a href="mailto:matt@yourdomain.com" className="hover:underline">
            Contact
          </a>
        </nav>
        <p className="mt-6 text-xs">© {new Date().getFullYear()} · All rights reserved.</p>
      </div>
    </footer>
  );
}
