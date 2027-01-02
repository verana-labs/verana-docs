---
title: Who runs what
description: "The roles around a v5 network and who takes each one."
sidebar_position: 5
---

# Who runs what

:::info Draft
The frontend, hosting provider, VS Agent and graph rows follow draft v5 specifications. No v5 software for them exists yet.
:::

No public v5 network exists, so no organisation runs a public v5 service yet. This page lists the roles.

```mermaid
flowchart TB
  C["Council corporations"] -->|govern, seat| V["Network validators"]
  V --> N[("v5 network")]
  N --> I["Indexer operators"]
  I --> S["Services and wallets"]
  K["Every corporation"] --> S
```

| Role | Who takes it |
|---|---|
| Council member | A corporation seated by the council. At least three at genesis. |
| Network validator | An operator the council seats. |
| Council and Foundation treasuries | The council account and the account the council names for the Foundation. |
| Exchange rate feeder | An account the council authorises. |
| Node and indexer | Anyone. A wallet or service chooses which indexers it trusts. |
| Graph | Anyone, over one indexer. |
| Frontend | Whoever offers the web application. |
| VS Agent and services | The corporation that owns the service, or a hosting provider on its behalf. |
| Ecosystem | The corporation that controls it. |

The identity credentials that wallets check first come from [essential credential schemas](../identity/essential-credential-schemas.md). Each wallet or service lists which ecosystems it accepts for them.

## Where next

- [Network governance](./network-governance.md)
- [Run the infrastructure](../../build/run-infrastructure/index.md)
- Specification: [Network governance](https://verana-labs.github.io/verifiable-trust-vpr-spec/#network-governance), [ECS ecosystem whitelists](https://verana-labs.github.io/verifiable-trust-spec/#wl-ecs-ecosystem-whitelists-and-vpr-scheme-resolution)
