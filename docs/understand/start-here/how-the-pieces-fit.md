---
title: How the pieces fit
description: "The components around the registry, what each one does, and what talks to what."
sidebar_position: 2
---

# How the pieces fit

:::info Draft
The frontend, hosting provider, VS Agent and graph parts of this page follow draft v5 specifications. No v5 software for them exists yet.
:::

One public registry sits in the middle. The other components read it, write to it, or talk to each other once they have checked it.

```mermaid
flowchart TB
  subgraph shared["Shared infrastructure"]
    N[("Verana network<br/>the registry")]
    IDX["Indexer"]
    G["Verana Graph"]
    N -->|blocks and events| IDX -->|changes| G
  end
  subgraph org["A corporation"]
    FE["Frontend"]
    A["VS Agent<br/>runs a service"]
    B["Application or AI agent"]
    B <--> A
  end
  HP["Hosting provider<br/>runs services for others"]
  W["Personal wallet"]
  FE -->|reads| IDX
  FE -->|signs transactions| N
  A -->|reads| IDX
  A -->|signs with its service account| N
  HP -->|hosts services| A
  W <-->|trusted channel| A
  W -->|checks trust| IDX
```

## What each component does

| Component | What it does |
|---|---|
| The network node | Runs the registry. It stores corporations, services, ecosystems, schemas, accreditations, deposits, delegations, digests and exchange rates. |
| Indexer | Follows the blocks from genesis. It serves current state, history, exchange records, a trust resolver and TRQP. |
| Verana Graph | Follows one indexer. It searches the content of published credentials and walks the relations between services. |
| Frontend | The web application where people create and govern corporations, ecosystems and accreditations. |
| VS Agent | The software that runs a Verifiable Service. It holds the identifier and keys, publishes the DID Document, holds credentials and signs registry messages. |
| Hosting provider | A Verifiable Service that hosts services for others. The customer corporation stays their owner on the registry. |
| Personal wallet | Holds a person's credentials. It verifies who it talks to before it connects. |

Think of a building register. The registry is the official record. The indexer is the clerk who answers questions and remembers old entries. The graph is the search counter. The frontend is the desk where you file forms.

## The registry never verifies

The registry records registrations. It does not resolve a DID or check a credential. A wallet or a service does that itself, using an indexer it chose to trust, or through its own node and indexer.

## Where next

- [What you can do](./what-you-can-do.md)
- [Who runs what](../network/who-runs-what.md)
- Specification: [Verifiable Public Registry](https://verana-labs.github.io/verifiable-trust-vpr-spec/). Component specifications: [verana-spec](https://github.com/verana-labs/verana-spec).
