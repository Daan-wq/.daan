---
name: email-patterns
description: Email integration patterns. Transactional email (Resend, Postmark), React Email templates, email sequences, deliverability. Use when implementing email features.
allowed-tools: Read, Write, Edit, Glob, Grep
---

# Email Patterns

> Email integration for modern applications.
> **Resend + React Email is the 2025 default stack.**

---

## 🎯 Selective Reading Rule

| File | Description | When to Read |
|------|-------------|--------------|
| `provider-selection.md` | Resend vs Postmark vs SendGrid vs SES | Choosing email provider |
| `react-email.md` | React Email templates, components, preview | Building email templates |
| `transactional.md` | Welcome, password reset, invoice, notification | Transactional emails |
| `sequences.md` | Onboarding drip, re-engagement, lifecycle | Email automation |
| `deliverability.md` | SPF, DKIM, DMARC, warm-up, reputation | Email delivery |

---

## Provider Decision Tree

```
What type of email?
│
├── Transactional (welcome, reset, notifications)
│   ├── Developer-friendly → Resend (best DX, React Email native)
│   ├── High volume → Postmark (best deliverability) or SES (cheapest)
│   └── Already using → SendGrid, Mailgun
│
├── Marketing / sequences
│   └── Loops.so, ConvertKit, or Resend Audiences
│
└── Both transactional + marketing
    └── Resend (unified API) or separate providers
```

## Resend + React Email Setup

```bash
npm install resend @react-email/components
```

```typescript
// lib/email.ts
import { Resend } from 'resend';
const resend = new Resend(process.env.RESEND_API_KEY);

export async function sendWelcomeEmail(to: string, name: string) {
  await resend.emails.send({
    from: 'App <noreply@yourdomain.com>',
    to,
    subject: `Welcome, ${name}!`,
    react: WelcomeEmail({ name }),
  });
}
```

```typescript
// emails/welcome.tsx
import { Html, Head, Body, Container, Text, Button } from '@react-email/components';

export function WelcomeEmail({ name }: { name: string }) {
  return (
    <Html>
      <Head />
      <Body style={{ fontFamily: 'sans-serif' }}>
        <Container>
          <Text>Hi {name}, welcome aboard!</Text>
          <Button href="https://app.example.com/onboarding">
            Get Started
          </Button>
        </Container>
      </Body>
    </Html>
  );
}
```

## Essential Transactional Emails

| Email | Trigger | Priority |
|-------|---------|----------|
| Welcome | After signup | Must have |
| Email verification | After signup | Must have |
| Password reset | User request | Must have |
| Invoice / receipt | After payment | Must have (SaaS) |
| Team invite | Admin action | Must have (SaaS) |
| Usage alert | Approaching limit | Nice to have |
| Weekly digest | Scheduled | Nice to have |

## ⚠️ Core Principles

1. **Never send from gmail/outlook** — use a custom domain
2. **Set up SPF, DKIM, DMARC** — or emails go to spam
3. **Preview before sending** — use React Email preview server
4. **Unsubscribe link** — legally required for non-transactional
5. **Idempotent sends** — prevent duplicate emails on retries

---

## 🔗 Related Skills

| Skill | Use For |
|-------|---------|
| `@[skills/saas-patterns]` | SaaS email lifecycle |
| `@[skills/api-patterns]` | Webhook handling for email events |
