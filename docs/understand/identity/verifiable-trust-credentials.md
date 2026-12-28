---
title: Verifiable trust credentials
description: "JSON Schema credentials, trust credentials, the four containers, and how signatures are checked."
sidebar_position: 3
---

# Verifiable trust credentials

A credential is a signed statement, such as "this company is registered" or "this person may sell insurance". A verifiable trust credential is one that follows the rules of an ecosystem, so that a verifier can tell whether the issuer was allowed to sign it.

Two kinds of credential work together.

- The **JSON Schema credential** is signed by the ecosystem. It says: this schema on the registry is ours. The ecosystem publishes it in its own identity document.
- The **verifiable trust credential** is signed by an accredited issuer. It carries the facts, and it points back to the JSON Schema credential.

```mermaid
flowchart TB
  EC["Ecosystem identifier"] -->|signs| JSC["JSON Schema credential"]
  JSC -->|points to| CS["Credential schema on the registry"]
  ISS["Accredited issuer"] -->|signs| VTC["Verifiable trust credential"]
  VTC -->|points to| JSC
  VTC -->|is about| H["Holder"]
  CS -->|says who may issue| ISS
```

A verifier follows the arrows from the credential up to the ecosystem. See [trust resolution](./trust-resolution.md).

## The four containers

A container is the technical format of a credential. Each schema declares exactly one, and the choice cannot change later.

| Container | Choose it when | Keep in mind |
| --- | --- | --- |
| W3C Verifiable Credential | the credential is public or auditable, and you need a provable issuance date | presentations can be linked |
| AnonCreds | a person or software must show facts without being tracked, including answers like "over 18" without a birth date | no anchored issuance date |
| SD-JWT | the holder reveals only some claims, and you want OpenID4VC wallets or anchored revocation | presentations can be linked |
| ISO mdoc | the holder is a person with a mobile document wallet | persons only; no anchoring and no issuance fee in this version |

For example, a company registration suits W3C: it is public by nature. A proof of age suits AnonCreds: the shop should not be able to follow you from one visit to the next.

Public credentials can appear in a service's identity document. Private ones (AnonCreds, SD-JWT, mdoc) are never published there.

```mermaid
flowchart TB
  Q1{"Must it be public?"}
  Q1 -->|yes| W["W3C"]
  Q1 -->|no| Q2{"Must presentations be unlinkable?"}
  Q2 -->|yes| A["AnonCreds"]
  Q2 -->|no| Q3{"For persons with a mobile document wallet?"}
  Q3 -->|yes| M["mdoc"]
  Q3 -->|no| S["SD-JWT"]
```

A W3C credential does not have to be public. It can also be shown on request, but always whole.

## Signatures and keys

The allowed algorithms are a closed list, so that two verifiers reach the same result.

- Trust resolution accepts identifiers of the did:web or did:webvh method only.
- W3C credentials use an Ed25519 signature or an ML-DSA signature, which is designed to resist quantum computers.
- SD-JWT credentials use ES256 or ML-DSA.
- mdoc credentials use a COSE signature on the P-256 curve.

The signing key must be listed in the issuer's identity document. A key that is expired or revoked stops verification from that moment. An issuer must not alter a key that has signed material still in use. It can remove the key or mark it revoked, and it is advised to keep former keys listed.

## Limits on schemas

The schema describes which facts a credential holds, in JSON Schema 2020-12. To make every verifier compute the same answer, some things are restricted. A verifier fetches nothing while checking a credential against a schema, and does not check text formats.

A schema that breaks the limits validates no credential at all. That happens when the schema:

- declares another JSON Schema version, or none;
- refers to something outside itself, or to something that does not exist;
- declares a version or an identifier below its top level, or uses the same anchor name twice;
- uses certain keywords of older JSON Schema versions, such as the old definitions and dependencies keywords or recursive references;
- contains a loop of references that never reaches the data;
- uses a "multiple of" rule that is not a whole number;
- uses a text pattern outside the allowed set, such as one with a backreference or a lookahead.

A structure that repeats through a property or a list item, such as a tree of departments, is not a loop.

## Next

- [Credential exchanges](./credential-exchanges.md)
- [Credential formats](../../reference/credentials/formats.md): examples of each container.
- [Credential schemas](../ecosystems/credential-schemas.md): how an ecosystem declares them.
- Specification: [Verifiable Trust, credentials](https://verana-labs.github.io/verifiable-trust-spec/#vt-cred-verifiable-trust-credential).
