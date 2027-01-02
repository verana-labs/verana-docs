---
title: Trust resolution
description: "From an identifier to a yes or no: every credential, issuer and accreditation is checked."
sidebar_position: 6
---

# Trust resolution

Trust resolution answers one question: is this service trustworthy right now? It starts from the service's identifier and checks every link up to an ecosystem you trust. One broken link means the answer is no.

```mermaid
flowchart TB
  A["Read the identity document"] --> B["Check each credential's signature"]
  B --> C["Find its schema and the ecosystem behind it"]
  C --> D["Find when it was issued"]
  D --> E["Was the issuer allowed to issue it?"]
  E --> F["Is the issuer itself a verifiable service?"]
  F -->|check the issuer the same way| A
  C --> G["Trust root: a whitelisted ecosystem"]
```

## Inputs

- The identifier of the service.
- The state of the [registry](../network/verifiable-public-registry.md): entries, accreditations, digests, sanctions.
- The identity documents and credentials, read from the web.
- Your [whitelist](./essential-credential-schemas.md) of essential credential ecosystems.

## The answer

A verifiable trust resolution gives a trusted or not trusted answer, with the reason when it is not. It also gives the credentials it checked, each with its own result, issuer and end date.

The answer holds for one moment, called the evaluated time: the time the resolver ran the check. It comes with the earliest moment it stops holding, such as the first expiry along the chain.

Anyone can run a resolution from public data. In practice an [indexer](../discovery/indexing.md) does it for you, and a verifier that needs certainty can redo it itself. The registry never resolves anything.

## A walk through a chain of trust

A customer opens a chat with "Acme Support".

```mermaid
flowchart TB
  CHAT["Acme Support service"] -->|Service credential, signed by| ACME["Acme's own service"]
  ACME -->|Organization credential, signed by| CERT["Accredited identity issuer"]
  CERT -->|accredited by| ECO["ECS ecosystem (on your whitelist)"]
```

1. The customer's wallet reads the identity document of Acme Support.
2. It finds one Service credential, signed by Acme's own identifier, not by the chat service.
3. So it looks at Acme. Acme presents one Organization credential. Acme and the chat service belong to the same corporation.
4. The Organization credential was signed by an issuer that the ecosystem accredited, at the time it was anchored.
5. The issuer is itself a verifiable service, so it is checked the same way.
6. The chain ends at the ecosystem, which the wallet trusts. The answer is: trusted.

## What makes a service untrusted

- The identifier does not lead to a readable identity document.
- The Service credential is missing, or there is more than one.
- The Organization or Persona credential is missing or doubled, or is present where it must not be.
- The service and the issuer of its Service credential belong to different corporations.
- A signature is wrong, a key is revoked, or the content does not match the schema.
- The issuer was not allowed to issue it when it mattered, or is not itself a verifiable service today.
- The ecosystem behind a schema is not on your whitelist.
- A digest was revoked, or a credential expired.
- A participation or corporation involved was excluded.

A problem with an extra credential only removes that credential. A problem with a credential the service needs makes the whole service untrusted.

## Time, exclusions and windows

**Issued then, checked now.** For an anchored credential, the issuer must have been accredited when it was issued. A later expiry or revocation of that accreditation does not cancel it. For a credential without a digest, the issuer must be allowed to issue now. Where a schema lets anyone issue, no accreditation is needed.

**Holder relationships.** Some schemas require the holder to have an accreditation, validated by the issuer. When it ends, the credential stops counting.

**Exclusion.** An [exclusion](../ecosystems/sanctions.md) is the strong sanction. Everything the excluded participation or corporation issued or validated stops being trusted, whatever its age, and so does the branch below it. An unpaid slash is different: it blocks new actions but cancels nothing already done.

**Rotation.** After an identifier is [rotated](./service-registration.md), credentials naming the former one still count during the transition window, if they were issued before the rotation. A credential without a digest counts until the window closes.

## When the answer changes

A change on the registry, or a service announcing that its documents changed, makes resolvers check again. Some changes need no event: a credential or key simply expires. So a stored answer is always read together with its end time.

## Next

- [Connection flows](./connection-flows.md)
- [Indexing](../discovery/indexing.md)
- Specification: [Verifiable Trust, trust resolution](https://verana-labs.github.io/verifiable-trust-spec/#tr-trust-resolution).
