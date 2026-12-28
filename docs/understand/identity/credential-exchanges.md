---
title: Credential exchanges
description: "When an issuance or a presentation is recorded on the registry, what a digest is, and what a wallet checks first."
sidebar_position: 4
---

# Credential exchanges

Most of a credential's life happens between two parties, off the registry. The registry only gets involved when there is a fee to pay, a date to prove or a revocation to publish. No personal data goes on the registry.

```mermaid
flowchart TB
  I["Issuance or presentation"] --> F{"Fee due, or a digest to anchor?"}
  F -->|yes| T["Record it on the registry first"]
  F -->|no| N["Nothing is written"]
  T --> D["Then deliver or show the credential"]
```

## When an issuance is recorded

An issuer records an issuance when fees are due, or when the schema requires anchoring. It records it before it delivers the credential.

## When a presentation is recorded

A verifier records a presentation when at least one of these is true:

- fees are due;
- the schema gives presentations a validity period;
- the verifier asks for the presentation to be anchored.

The verifier records it before it receives the presentation. The holder checks the record, then shows the credential. A check that costs nothing and anchors nothing leaves no trace.

Only the [VS account](./service-registration.md) of the issuer or verifier can record an exchange. The registry announces the record as an event and keeps no copy of it. [Indexers](../discovery/indexing.md) keep the history.

A record shows that an issuance or a presentation happened, and when. It does not show whether the verification succeeded.

## Digests

A digest is a fingerprint of a credential. It reveals nothing about the content, but anyone who holds the credential can compute it again and compare.

A schema declares one of three choices, for good.

| Choice | What you get | How revocation works |
| --- | --- | --- |
| No digest | no trace of the credential on the registry | through a status list or revocation registry that the issuer serves |
| Digest | a provable issuance date | the registry cannot revoke it; a W3C credential ends at its expiry or when it stops being published, and an SD-JWT can use a status list |
| Revocable digest | a provable date and a public revocation switch | revoking the digest revokes the credential |

W3C credentials are always anchored. AnonCreds credentials never are. For SD-JWT the ecosystem chooses. mdoc is not anchored in this version.

With a revocable digest, the issuer's corporation, a grantor above the issuer or the ecosystem can revoke. Every such credential carries an expiry date. A self-issued Service credential suits a plain digest. A licence that an authority must be able to withdraw suits a revocable one.

A provable date matters because an issuer cannot backdate it. A credential issued while the issuer was accredited does not stop counting just because the accreditation ends later.

## Presentation validity

An ecosystem can say how long a presentation counts as evidence, for example one year for an identity check. After that, the verifier must ask again. Services that rely on presentations apply this period. It does not change whether a service is trusted.

## What a wallet checks before accepting a credential

```mermaid
flowchart TB
  O["Credential offer"] --> A{"Issuer allowed to issue, not barred or excluded?"}
  A -->|no| R["Refuse"]
  A -->|yes| B{"Signature and schema correct?"}
  B -->|no| R
  B -->|yes| C{"Required record and digest in place?"}
  C -->|no| R
  C -->|yes| K["Keep the credential"]
```

In words, the holder checks that:

- the issuer may issue this kind of credential, and has accepted the ecosystem's governance framework, the version in force or the former one during its grace period (unless it runs the ecosystem itself);
- a Service credential comes from a service of the same corporation;
- the signature is correct and the content matches the schema;
- for an anchored credential, the digest it computes matches the one on the registry;
- when fees are due, the issuance was recorded.

Before it shows a credential, it checks the verifier too: may this party ask for it? Where a schema needs the holder's approval, nothing is revealed before you say yes, and a refusal looks the same as not having the credential.

## Next

- [Connection flows](./connection-flows.md)
- [Fees and business model](../ecosystems/business-model.md)
- Specification: [Verifiable Trust, schema declaration](https://verana-labs.github.io/verifiable-trust-spec/#vt-decl-credential-schema-declaration).
