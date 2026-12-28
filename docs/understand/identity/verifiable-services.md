---
title: Verifiable services
description: "A service you can verify before you connect: it proves what it is, who runs it and where to reach it."
sidebar_position: 1
---

# Verifiable services

A verifiable service is a service that you can check before you connect to it. It can be a chatbot, an API, a web portal or an AI agent. A bank's support bot is one example. You want to know it really belongs to the bank before you type your account details.

A verifiable service is identified by a decentralized identifier (DID), not by a web address. A web address tells you where something is. The identifier leads to a document that says what the service is and how to reach it.

```mermaid
flowchart TB
  DID["Identifier of the service"] --> DOC["Identity document (DID Document)"]
  DOC --> SC["Service credential: what the service is"]
  DOC --> OP["Organization or Persona credential: who runs it"]
  DOC --> MORE["Other public credentials"]
  DOC --> CH["Trusted channel endpoint"]
  DOC --> EP["Other endpoints: MCP, A2A, website"]
```

## Three things make it verifiable

### Essential credentials

The service presents exactly one Service credential. It describes the service: its name, type and description.

It also shows who is accountable. There are two cases.

- The service issued its own Service credential. Then it must also present exactly one Organization or Persona credential.
- Someone else issued the Service credential. Then that issuer presents exactly one Organization or Persona credential, and the service presents none. The issuer and the service must belong to the same [corporation](../ecosystems/corporations-and-delegates.md).

So every verifiable service leads back to a legal entity or a person who answers for it. See [essential credential schemas](./essential-credential-schemas.md).

### Service declaration

The identity document also declares the service's endpoints. A service declares a trusted channel endpoint, and may declare any other endpoint: an MCP server, an A2A endpoint, a plain website.

A peer uses a declared endpoint only after [trust resolution](./trust-resolution.md) of the service succeeded. A link from an e-mail or a QR code is not an endpoint of the service.

### Trusted channel

A trusted channel is a connection where each side proves which identifier it controls. Messages are private, cannot be changed on the way, and are attributable to their sender. The one protocol listed for it today is DIDComm Messaging version 2.

The channel carries the sensitive work: verifying each other, issuing and presenting credentials, and handing out access tokens for other endpoints. Think of the channel as the reception desk, and the other endpoints as the rooms you enter after you showed your badge.

```mermaid
sequenceDiagram
  participant P as Peer
  participant S as Verifiable service
  P->>P: resolve the trust of the service
  P->>S: open a trusted channel
  S->>S: verify the peer
  S->>P: serve, or hand out access to other endpoints
```

## It verifies you too

A verifiable service checks every peer before serving it. A connecting service must be a verifiable service. A connecting wallet or browser must show a user agent credential. The one exception is the issuance of the credentials that a newcomer needs in order to qualify. See [connection flows](./connection-flows.md).

## What it is allowed to do

Identity says who a service is. It does not say what the service may do. The right to issue or verify a kind of credential comes from an [accreditation](../ecosystems/accreditation-tree.md) on the registry, granted under the rules of an [ecosystem](../ecosystems/index.md).

## Next

- [Service registration](./service-registration.md): put the identifier on the registry.
- [VS Agent](./vs-agent.md): software that does this work for you.
- Specification: [Verifiable Trust, service requirements](https://verana-labs.github.io/verifiable-trust-spec/#vs-req-verifiable-service-basic-requirements-and-linked-vps).
