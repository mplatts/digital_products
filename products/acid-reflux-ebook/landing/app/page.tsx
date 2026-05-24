import { EngagementTracker } from "@/components/analytics/EngagementTracker";
import { FAQ } from "@/components/landing/FAQ";
import { Footer } from "@/components/landing/Footer";
import { Hero } from "@/components/landing/Hero";
import { LeadMagnetForm } from "@/components/landing/LeadMagnetForm";
import { PurchaseCTA } from "@/components/landing/PurchaseCTA";
import { SocialProof } from "@/components/landing/SocialProof";
import { WhatsInside } from "@/components/landing/WhatsInside";

export default function Page() {
  return (
    <main>
      <EngagementTracker />
      <Hero />
      <SocialProof />
      <WhatsInside />
      <PurchaseCTA position="midpage" />
      <LeadMagnetForm />
      <FAQ />
      <PurchaseCTA position="footer" />
      <Footer />
    </main>
  );
}
