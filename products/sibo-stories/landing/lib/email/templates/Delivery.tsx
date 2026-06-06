import {
  Body,
  Container,
  Head,
  Heading,
  Hr,
  Html,
  Link,
  Preview,
  Section,
  Text,
} from "@react-email/components";

type Props = {
  downloadUrl: string;
  expiresAt: number;
};

export function Delivery({ downloadUrl, expiresAt }: Props) {
  const expiresStr = new Date(expiresAt).toUTCString();
  return (
    <Html>
      <Head />
      <Preview>Your guide is ready — link inside (valid for 30 days)</Preview>
      <Body
        style={{
          fontFamily: "system-ui, -apple-system, sans-serif",
          backgroundColor: "#faf9f6",
          margin: 0,
          padding: "24px",
        }}
      >
        <Container
          style={{
            maxWidth: "560px",
            margin: "0 auto",
            backgroundColor: "#ffffff",
            padding: "32px",
            borderRadius: "8px",
          }}
        >
          <Heading style={{ fontSize: "22px", marginTop: 0 }}>Your guide is ready.</Heading>
          <Text>Thanks for picking up the guide. Your download link is below.</Text>
          <Section style={{ margin: "24px 0" }}>
            <Link
              href={downloadUrl}
              style={{
                display: "inline-block",
                backgroundColor: "#b85e34",
                color: "#ffffff",
                padding: "12px 22px",
                borderRadius: "6px",
                textDecoration: "none",
                fontWeight: 600,
              }}
            >
              Download the guide
            </Link>
          </Section>
          <Text style={{ fontSize: "13px", color: "#666" }}>
            Link valid until <strong>{expiresStr}</strong>. You can re-download anytime in that
            window — keep this email.
          </Text>
          <Hr style={{ borderColor: "#eee", margin: "28px 0" }} />
          <Text style={{ fontSize: "14px" }}>
            <strong>How to read it:</strong>
          </Text>
          <Text style={{ fontSize: "14px", marginTop: "4px" }}>
            Pages 1–8 are the disclaimers and the "when NOT to use this" list. Read those first.
            Pages 9–22 are the routine. Pages 23–34 are the food piece. The last pages are the
            printable trigger tracker.
          </Text>
          <Hr style={{ borderColor: "#eee", margin: "28px 0" }} />
          <Text style={{ fontSize: "12px", color: "#888" }}>
            Educational content. Not medical advice. If you're on prescription medication, work with
            your doctor before changing anything.
          </Text>
          <Text style={{ fontSize: "12px", color: "#888" }}>
            Refund policy: 30 days, no questions. Just reply to this email.
          </Text>
        </Container>
      </Body>
    </Html>
  );
}

export default Delivery;
