import Link from "next/link";

export function Footer() {
  return (
    <footer className="px-6 pt-16 pb-10 border-t border-[var(--color-border)] mt-10">
      <div className="mx-auto max-w-3xl text-sm text-[var(--color-muted-foreground)]">
        <p className="font-medium text-[var(--color-foreground)]">
          Educational content. Not medical advice.
        </p>
        <p className="mt-2 prose-narrow">
          SIBO is a medical condition that requires a clinician for diagnosis and treatment. The
          content of this site and the atlas is an educational synthesis of publicly shared
          recovery stories and peer-reviewed research, provided for educational purposes only. The
          people described are composites, not real individuals. Nothing here is intended to
          diagnose, treat, cure, or prevent any disease. Consult your doctor before making changes
          to diet, supplements, or medication.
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
          <a href="mailto:hello@patternatlas.press" className="hover:underline">
            Contact
          </a>
        </nav>
        <p className="mt-6 text-xs">
          © {new Date().getFullYear()} Pattern Atlas · patternatlas.press · All rights reserved.
        </p>
      </div>
    </footer>
  );
}
