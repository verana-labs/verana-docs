---
title: Services and wallets
description: What changes for service operators and wallet vendors in v5.
sidebar_position: 3
---

# Services and wallets

:::info Draft
The VS Agent section on this page follows the draft VS Agent v5 specification. No v5 release of the agent exists yet.
:::

For service operators and wallet vendors that move from v4. The rules come from the [Verifiable Trust specification](https://verana-labs.github.io/verifiable-trust-spec/). v5 is a new network, so you issue credentials and register services again.

## Registry steps for a service

- Register a [verifiable service](../../understand/identity/service-registration.md) entry for the identifier of your service. Name a VS account, its message types and its fee spend limit on the entry.
- Record issuances and presentations with the VS account. The registry stores no session.
- After any change of your DID Document, or of a presentation that it links to, send Trigger Resolver.

## Rules for a service

| Topic | Rule |
| --- | --- |
| DID methods | Trust resolution resolves `did:web` and `did:webvh` only |
| Signatures | The specification lists the accepted cryptosuites and JWT algorithms. The lists include ML-DSA |
| Service credential | A service presents exactly one Service credential as a Linked Verifiable Presentation |
| Trusted channel | A service implements DIDComm Messaging v2 and declares its endpoint |
| Schema declarations | Each schema fixes the format, how credentials are presented and how they are anchored |

## Rules for a wallet

| Topic | Rule |
| --- | --- |
| Connections | A Verifiable User Agent implements DIDComm Messaging v2 |
| Own credential | A Verifiable User Agent must be able to present an ECS User Agent credential (AnonCreds) on request |
| Checks | The wallet verifies the issuer of an offered credential and the verifier of a presentation request |
| Formats | A wallet refuses an offer or a request in a format other than the one the schema declares: W3C JSON-LD, AnonCreds, SD-JWT or mdoc |
| mdoc | mdoc credentials are for natural persons. They are issued over OpenID4VCI and presented over OpenID4VP or the Digital Credentials API, under schemas with no digest and no issuance fees. A verification over these protocols works only when it needs no presentation record |
| Persons | Credentials of a person schema are never published in a DID Document. The person consents to each presentation |
| Records | When a presentation record is required, the holder presents only after it has checked the record |
| Revocation | For a schema with revocable digests, a revoked digest means the credential is revoked |
| Rotation | After a service rotates its identifier, a channel opened under the former one only completes work already begun and carries notifications, until the transition ends |

See [verifiable user agents](../../understand/identity/verifiable-user-agents.mdx) and [credential exchanges](../../understand/identity/credential-exchanges.md).

## VS Agent

| v4 | v5 |
| --- | --- |
| One identifier per installation, `PUBLIC_API_BASE_URL` | One identifier per tenant, on its own host |
| `VERANA_CORPORATION_ID`, an account from a mnemonic, `vs_operator` | A corporation per tenant, and a VS account per corporation that the agent creates, with an extra one for a tenant that asks for its own |
| `ADMIN_API_AUTH_MODE`, `AGENT_MODE` | Sign-in settings and policy per tenant |
| Admin API `/v2` | Administration interface `/v5`, and an application interface under `/v5/tenants/{tenantId}/` |
| Flows keyed by `participantSessionId` | Flows keyed by `flowId`, with tasks. Actions are validate, refuse, request information and offer |
| Error fields `error.code` and `error.message` | Problem details with types under `urn:verana:vsa:error:` |
| Events sent to a webhook as `{scope}.{module}.{event}` | Events read after a position, with an optional stream, and a webhook per tenant |
| vt-flow 1.0 over DIDComm v1 and v2 | The DIDComm v2 binding only |
| Transactions sent as they come | One queue per VS account, with checks before sending and reasons for blocked flows |
| The bootstrap creates the identifier | Tenants are prepared and activated |

The application methods of v4 change too. Of the 64 methods of the v4 Administration API, 20 are kept, 11 are changed and 33 are removed. A kept method moves under `/v5/tenants/{tenantId}` and names a peer by `channelId`, not by `connectionId`. The method by method list is in the guide of the draft specification.

Sources: the [VS Agent v5 draft](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). Reference pages: [VS Agent](../../reference/vs-agent/index.md).
