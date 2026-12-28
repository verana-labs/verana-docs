---
title: Essential credential schemas
description: "The five identity credentials, who issues them, and how a verifier decides which ecosystem to believe."
sidebar_position: 5
---

# Essential credential schemas

To compare identities across many services, verifiers need the same basic credentials everywhere. These are the essential credential schemas. Their content is fixed by the Verifiable Trust specification.

| Schema | It says | Held by |
| --- | --- | --- |
| Service | what a service is | a service |
| Organization | which legal entity this is | a service |
| Persona | which persona this is, a public identity that a human controls | a service |
| User Agent | which wallet or browser software this is | a software instance |
| Badge | facts about a person who works with an organisation, such as name and badge number | a person, in their wallet |

```mermaid
flowchart LR
  EG["ECS ecosystem"] --> G["Accredited issuers"]
  G -->|Organization or Persona| O["Your organisation's service"]
  O -->|Service| S["Each of your services"]
  V["User agent vendors"] -->|User Agent| W["Wallets and browsers"]
  O -->|Badge| P["Your staff"]
```

## Who issues them

| Schema | Who may issue |
| --- | --- |
| Service | anyone: a verified organisation describes its own services |
| Organization | issuers accredited through an onboarding process |
| Persona | issuers accredited through an onboarding process |
| User Agent | issuers accredited through an onboarding process |
| Badge | anyone: an organisation issues badges to its own people |

A Service credential counts only when its issuer is the service itself or another service of the same corporation.

Organization and Persona credentials are anchored with a revocable digest, so they can be withdrawn. They always expire. The Service credential is anchored with a plain digest. User Agent and Badge credentials are private AnonCreds credentials and are never published.

A Badge states facts. It does not grant permissions. A verifier decides what a badge holder may do.

## Which ecosystem to believe

Anyone can create an [ecosystem](../ecosystems/index.md) and publish a schema called "Organization". So each wallet and each service keeps a whitelist of the ecosystems it trusts for these credentials.

The whitelist names each ecosystem by its registry and its number on that registry, not by its identifier. The number never changes, while the identifier can be rotated. Each line also records when you added it. An ecosystem that was created after that time does not count, which stops someone from claiming a number you listed too early.

```mermaid
flowchart TB
  C["Credential"] --> E["Which ecosystem published its schema?"]
  E --> W{"On my whitelist?"}
  W -->|yes| T["Keep checking"]
  W -->|no| X["Not trusted"]
```

The list should cover all five schemas. A list without the Service schema, or without both Organization and Persona, can trust no service at all.

An ecosystem may offer only some of the five. When a verifier reads an essential schema, it compares the schema with a fixed fingerprint published in the specification, so that an altered schema does not pass.

## Next

- [The attributes of each schema](../../reference/credentials/essential-credential-schemas.md)
- [Trust resolution](./trust-resolution.md)
- Specification: [Verifiable Trust, essential credential schemas](https://verana-labs.github.io/verifiable-trust-spec/#ecs-essential-credential-schemas).
