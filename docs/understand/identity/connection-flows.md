---
title: Connection flows
description: "Who checks whom before two services, a wallet and a service, or two wallets talk."
sidebar_position: 7
---

# Connection flows

In Verana both sides check each other before anything useful happens. A trusted channel proves which identifiers are talking. Verification then proves what they are.

## A wallet connects to a service

```mermaid
sequenceDiagram
  participant W as Wallet
  participant S as Service
  W->>W: resolve the trust of the service
  Note over W: refuse if not trusted
  W->>S: open a trusted channel
  S->>W: ask for the user agent credential
  W->>S: present it
  S->>S: check it
  Note over W,S: both verified, service begins
```

The wallet checks first, so that nothing is sent to an unknown service. The service then asks which software it is talking to. The wallet answers without asking you, because a user agent credential is about the software, not about you. The service may then ask for a Badge, which needs your consent.

## Two services connect

```mermaid
sequenceDiagram
  participant A as Service A
  participant B as Service B
  A->>A: resolve the trust of B
  A->>B: open a trusted channel
  B->>B: resolve the trust of A
  Note over A,B: both verified
```

Each service resolves the other. The service that receives the connection also checks that the caller can be reached over a trusted channel itself.

## Two wallets connect

```mermaid
sequenceDiagram
  participant U1 as Wallet 1
  participant U2 as Wallet 2
  U1->>U2: open a trusted channel
  U2->>U1: ask for the user agent credential
  U1->>U2: present it
  U1->>U2: ask for the user agent credential
  U2->>U1: present it
```

Wallets publish no identity document, so they verify each other over the channel. If either side fails, the channel closes.

## The one exception

A newcomer cannot prove who it is before it has its identity credentials. So a service that issues Organization, Persona, Service or User Agent credentials can run the application and issuance steps with a peer it has not verified yet, and nothing else.

## One-way access

A service can also offer public content and a few standard endpoints without identifying the caller, for example the list that says which credentials are revoked. You still resolve the trust of the service before you use them.

## Next

- [Verifiable user agents](./verifiable-user-agents.mdx)
- Specification: [Verifiable Trust, peer verification](https://verana-labs.github.io/verifiable-trust-spec/#vt-proto-verif-peer-verification).
