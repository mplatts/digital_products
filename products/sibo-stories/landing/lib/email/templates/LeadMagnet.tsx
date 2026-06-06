import {
  Body,
  Container,
  Head,
  Heading,
  Hr,
  Html,
  Link,
  Preview,
  Text,
} from "@react-email/components";

type Props = { downloadUrl: string };

export function LeadMagnet({ downloadUrl }: Props) {
  return (
    <Html>
      <Head />
      <Preview>Your SIBO Recovery Map — quick download</Preview>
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
          <Heading style={{ fontSize: "22px", marginTop: 0 }}>The SIBO Recovery Map.</Heading>
          <Text>
            A one-page overview of all ten recovery paths, ranked by how much real-world and
            published evidence stands behind each one. Print it, bring it to your next appointment.
          </Text>
          <Text style={{ margin: "20px 0" }}>
            <Link
              href={downloadUrl}
              style={{
                display: "inline-block",
                backgroundColor: "#c2532f",
                color: "#ffffff",
                padding: "12px 22px",
                borderRadius: "6px",
                textDecoration: "none",
                fontWeight: 600,
              }}
            >
              Download the map (PDF)
            </Link>
          </Text>
          <Text>
            Over the next few days you'll get a short series unpacking what the research actually
            says about the top paths — and you'll be first to hear when the full atlas ships.
            Unsubscribe any time.
          </Text>
          <Hr style={{ borderColor: "#eee", margin: "24px 0" }} />
          <Text style={{ fontSize: "12px", color: "#888" }}>
            Educational content. Not medical advice. SIBO requires a clinician for diagnosis and
            treatment — bring the map to your doctor.
          </Text>
        </Container>
      </Body>
    </Html>
  );
}

export default LeadMagnet;
