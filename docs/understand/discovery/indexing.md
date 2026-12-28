---
title: Indexing
description: "An indexer follows the registry from its start, resolves trust, and tells you what changed."
sidebar_position: 1
---

# Indexing

The registry keeps the current state only. It does not keep the history of exchanges, payouts or past values, and it does not check credentials. An indexer fills that gap. It reads every block from the first one and builds a queryable view.

Think of a bank. The vault holds the money. The statements tell you what happened, when and to whom.

```mermaid
flowchart LR
  CH["Registry blocks, transactions and events"] --> IX["Indexer"]
  WEB["Identity documents and credentials"] --> IX
  IX --> E["Entries, history and counters"]
  IX --> T["Trust answers"]
  IX --> S["Change streams"]
```

## What it serves

- Every registry entry, with derived values, its history and its deleted entries.
- Records of credential issuances and presentations, epochs and payouts, which exist only as events.
- [Trust resolution](../identity/trust-resolution.md) results for the services it knows.
- [Trust registry queries](./trqp.md).
- The list of essential credential ecosystems it is configured with, so you know what it trusts.

## When it reads again

An indexer fetches a service's identity document and credentials when something on the registry calls for it: a registration, a rotation, or a service announcing that its documents changed. It does not poll on a timer. So a service that edits its documents must say so.

Time passing changes answers without any event. The indexer works those out when you ask.

## Change streams

Instead of asking again and again, you can follow changes.

```mermaid
sequenceDiagram
  participant A as Your application
  participant I as Indexer
  A->>I: list the services you already know
  A->>I: subscribe to changes
  I-->>A: a service changed
  Note over A: connection lost
  A->>I: give me what changed since my last position
```

- The resolver stream reports changes to what resolvers answer for a service: its trust, identifiers, credentials and accreditations.
- The events stream reports registry activity that concerns you: your entries, your corporation, your accounts, your exchanges.

Both let you catch up after a break.

## Who decides

An indexer computes from public data with published rules, so anyone can check its answers. When a decision is important, verify it yourself.

## Next

- [Indexer reference](../../reference/indexer/index.md)
- [Run an indexer](../../build/run-infrastructure/20-indexer.md)
- Specification: [indexer v5](https://github.com/verana-labs/verana-spec/blob/main/v5/verana-indexer/spec.md).
