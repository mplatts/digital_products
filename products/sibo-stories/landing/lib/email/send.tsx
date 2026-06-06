import "server-only";
import { render } from "@react-email/render";
import { resend, fromEmail } from "@/lib/resend";
import { Delivery } from "./templates/Delivery";
import { LeadMagnet } from "./templates/LeadMagnet";

export async function sendDeliveryEmail(to: string, downloadUrl: string, expiresAt: number) {
  const html = await render(<Delivery downloadUrl={downloadUrl} expiresAt={expiresAt} />);
  const text = await render(<Delivery downloadUrl={downloadUrl} expiresAt={expiresAt} />, {
    plainText: true,
  });
  return resend().emails.send({
    from: fromEmail(),
    to,
    subject: "Your SIBO Pattern Atlas is ready — link inside",
    html,
    text,
    tags: [
      { name: "sequence", value: "post-purchase" },
      { name: "kind", value: "delivery" },
    ],
  });
}

export async function sendLeadMagnetEmail(to: string, downloadUrl: string) {
  const html = await render(<LeadMagnet downloadUrl={downloadUrl} />);
  const text = await render(<LeadMagnet downloadUrl={downloadUrl} />, { plainText: true });
  return resend().emails.send({
    from: fromEmail(),
    to,
    subject: "Your SIBO Recovery Map — quick download",
    html,
    text,
    tags: [
      { name: "sequence", value: "transactional" },
      { name: "kind", value: "lead-magnet" },
    ],
  });
}
