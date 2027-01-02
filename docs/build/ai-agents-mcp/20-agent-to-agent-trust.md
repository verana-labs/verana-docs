---
title: Agent-to-agent trust
description: "How two AI agents verify each other before they exchange anything, under Verifiable Trust v5."
sidebar_position: 20
persona: ai-developer
surface: indexer
verified_on: pending
---

# Agent-to-agent trust

Two AI agents, each a Verifiable Service, want to work together. Neither trusts a name or an API key. For example, the booking agent of a travel company asks the agent of a hotel for a room.

:::info Draft
This page follows the published [Verifiable Trust v5 specification](https://verana-labs.github.io/verifiable-trust-spec/). No public v5 network exists yet.
:::

## Goal

Each agent knows who it talks to before it sends anything.

## Prerequisites

- Two Verifiable Services, each with a DID Document that declares a DIDComm v2 endpoint.
- An indexer each agent trusts.

## Steps

### 1. Find the counterpart

Get its DID from where you already are, or search by what it proves with the graph (draft).

### 2. Resolve before you connect

Agent A calls [Resolve](../../reference/indexer/verifiable-trust.md#resolve) on the DID of B. If it is not trusted, stop.

### 3. Open the trusted channel

A opens a DIDComm channel to B. B resolves A from the DID the channel authenticated and checks that A declares a DIDComm v2 endpoint. B provides no service until this succeeds.

### 4. Get access

Over the channel, A gets what the endpoint needs, for example a token for an MCP endpoint, or a presentation for an A2A endpoint. A presentation follows the rules of [credential presentation](https://verana-labs.github.io/verifiable-trust-spec/#vt-pres-vs-credential-presentation), and may be recorded and paid.

### 5. Call

A calls the MCP or A2A endpoint that B declares in its DID Document, or one that B provides over the trusted channel. Use an endpoint only after trust resolution succeeds. A URL received any other way, such as a link or an e-mail, does not inherit the trust of the DID.

### 6. Keep checking

A verdict has an end (`expiresAtTime`) and can change. Resolve again before a new session, or follow the [resolver change stream](../../reference/indexer/streams.md#resolver-change-stream).

## Verify

Make B untrusted, for example by revoking the digest of the Organization credential its trust relies on. A refuses to connect.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| B refuses A | A does not resolve as a Verifiable Service, or declares no DIDComm v2 endpoint | Check A with Resolve |

## Next

- [Delegated execution and limits](./30-delegated-execution.md).
- Understand: [Verifiable AI agents](../../understand/identity/verifiable-ai-agents.md).
- Specification: [service declaration](https://verana-labs.github.io/verifiable-trust-spec/#vs-svc-service-declaration).
