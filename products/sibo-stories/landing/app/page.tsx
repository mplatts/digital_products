import { EngagementTracker } from "@/components/analytics/EngagementTracker";
import { FAQ } from "@/components/landing/FAQ";
import { Footer } from "@/components/landing/Footer";
import { Hero } from "@/components/landing/Hero";
import { LeadMagnetForm } from "@/components/landing/LeadMagnetForm";
import { SocialProof } from "@/components/landing/SocialProof";
import { WhatsInside } from "@/components/landing/WhatsInside";

// Pre-launch lead-capture page. The single CTA is the free SIBO Recovery Map
// opt-in — there is no paid checkout until the atlas ships and brand infra
// (Stripe, Resend, Meta) is wired. The PurchaseCTA / checkout / webhook code
// carried over from the reflux template stays dormant until then.
export default function Page() {
  return (
    <main>
      <EngagementTracker />
      <Hero />
      <SocialProof />
      <WhatsInside />
      <LeadMagnetForm />
      <FAQ />
      <Footer />
    </main>
  );
}
