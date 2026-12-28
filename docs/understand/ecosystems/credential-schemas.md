---
title: Credential schemas
description: "A JSON schema, a declaration of how its credentials behave, and the rules to issue, verify and hold them."
sidebar_position: 2
---

# Credential schemas

A credential schema is what an ecosystem governs. It has four parts: the shape of the claims, a declaration, the onboarding rules for each role, and how fees are priced. An ecosystem controller creates it.

```mermaid
flowchart TB
  S["Credential schema"] --> J["JSON schema<br/>the claims"]
  S --> D["Declaration<br/>subject, presentation, format, anchoring"]
  S --> M["Onboarding modes<br/>issuer, verifier, holder"]
  S --> P["Pricing and validity periods"]
```

## The shape

A JSON schema describes the claims of the credential, their types and their limits. It is complete in one document: it cannot point to another document. The registry gives it its identifier.

## The declaration

The declaration tells services and wallets how to treat credentials of the schema.

**Who the credential is about.** A service schema covers software, such as a service or a wallet instance. A person schema covers a natural person, who keeps the credential in their wallet.

**How it is presented.** This applies to service credentials only.

| Choice | Meaning | Everyday example |
|---|---|---|
| Public | The service publishes it for anyone to read. | A licence on the shop wall. |
| On request | The service shows it to an authorised verifier without asking its owner. | A badge shown at the gate. |
| On approval | The owner approves each request first. | A contract copy released after a manager says yes. |

A person always decides in the wallet what to show.

**Format.** Each schema has one format: W3C JSON-LD, AnonCreds, SD-JWT or, for persons, mdoc. A public credential is always W3C JSON-LD. If you need the same claims in two formats, create two schemas.

**Anchoring.** It says what the registry records about each issued credential.

| Choice | What happens |
|---|---|
| No digest | Nothing is anchored. The issuer must still be authorised when someone checks, and revocation uses the format's own method. |
| Digest | Each issuance transaction carries a fingerprint of the credential. It dates the credential. |
| Revocable digest | The fingerprint is also stored until the credential expires, and can be revoked. |

W3C credentials are always anchored. AnonCreds credentials are never anchored.

## Onboarding modes

For each role the schema says how a party is admitted.

| Role | Mode | Meaning |
|---|---|---|
| Issuer and verifier | Open | Any corporation may act. No accreditation is needed. |
| Issuer and verifier | Ecosystem onboarding process | The ecosystem validates each applicant. |
| Issuer and verifier | Grantor onboarding process | Accredited grantors validate applicants. |
| Verifier only | Credential based | Any service that holds a credential from a listed public service schema may verify. |
| Holder | Issuer onboarding process | The issuer records each holder before issuing to it. |
| Holder | No onboarding process | No record is needed. A person schema always uses this. |

Open does not mean free of rules. A party still accepts the ecosystem's framework before it records an exchange, and can still be sanctioned. It may also create its own accreditation. An issuer does this, for example, to declare the fees it charges.

## Validity periods and pricing

Each role has a validity period in days. Zero means no expiry. A schema can also say how long one presentation counts as proof of a check.

Fees of a schema are priced in one asset: a coin on the network (VNA or another coin), or a fiat currency. With fiat, the fee itself is paid outside the registry. See [The business model](./business-model.md).

## What never changes

After creation you cannot change the JSON schema, the onboarding modes, the subject, the presentation mode, the format, the anchoring, the digest algorithm or the pricing asset. You can change the validity periods and, for credential based verification, the list of accepted schemas. A new shape means a new schema.

## Where next

- [The accreditation tree](./accreditation-tree.md)
- Build: [Define a credential schema](../../build/ecosystems/30-credential-schemas.md)
- Specification: [CredentialSchema](https://verana-labs.github.io/verifiable-trust-vpr-spec/#credentialschema), [Credential schema declaration](https://verana-labs.github.io/verifiable-trust-spec/#vt-decl-credential-schema-declaration)
