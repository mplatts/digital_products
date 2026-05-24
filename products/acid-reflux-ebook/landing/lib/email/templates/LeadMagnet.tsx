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
      <Preview>Your trigger tracker — quick download</Preview>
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
          <Heading style={{ fontSize: "22px", marginTop: 0 }}>The trigger tracker.</Heading>
          <Text>Print it, fill it in for a week, look for the pattern.</Text>
          <Text style={{ margin: "20px 0" }}>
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
              Download the tracker (PDF)
            </Link>
          </Text>
          <Text>
            Tomorrow I'll send a short note about the food I thought was helping that was making
            things worse. The series is five short emails. Unsubscribe any time.
          </Text>
          <Hr style={{ borderColor: "#eee", margin: "24px 0" }} />
          <Text style={{ fontSize: "12px", color: "#888" }}>
            Educational content. Not medical advice.
          </Text>
        </Container>
      </Body>
    </Html>
  );
}

export default LeadMagnet;
