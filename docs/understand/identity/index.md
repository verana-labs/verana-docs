---
title: Identity
description: "How a service proves what it is and who runs it before anyone connects to it."
---

# Identity

Before you hand data to a website, an app or an AI agent, you want two answers. What is it, and who runs it? Verana answers both with credentials that anyone can verify against a public registry.

```mermaid
flowchart LR
  ID["Identifier of the service"] --> DOC["Its identity document"]
  DOC --> CRED["Credentials it presents"]
  CRED --> REG["Registry: was each issuer allowed?"]
  REG --> ANSWER["Trusted or not trusted"]
```

Read these pages in order.

1. [Verifiable services](./verifiable-services.md): what makes a service verifiable.
2. [Service registration](./service-registration.md): the identifier on the registry, and how to change it.
3. [Verifiable trust credentials](./verifiable-trust-credentials.md): the schemas and the four credential containers.
4. [Credential exchanges](./credential-exchanges.md): what gets recorded when a credential is issued or shown.
5. [Essential credential schemas](./essential-credential-schemas.md): the five identity credentials.
6. [Trust resolution](./trust-resolution.md): how a verifier reaches its answer.
7. [Connection flows](./connection-flows.md): who checks whom before they talk.
8. [Verifiable user agents](./verifiable-user-agents.mdx): wallets and browsers that check for you.
9. [Verifiable AI agents](./verifiable-ai-agents.md): the same rules for agents.
10. [VS Agent](./vs-agent.md): software that runs a verifiable service.
11. [Hosted services](./hosted-services.md): someone else runs the software, you stay the owner.

To build a service, go to [Verifiable services](../../build/verifiable-services/index.md).
