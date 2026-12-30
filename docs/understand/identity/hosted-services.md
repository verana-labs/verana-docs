---
title: Hosted services
description: "A provider runs the software and keys of your service. You stay the owner on the registry."
sidebar_position: 11
---

# Hosted services

:::info Draft
This page follows the draft [hosting provider v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/hosting-provider/spec.md). No v5 release exists yet.
:::

You may not want to operate software and keys yourself. A hosting provider does that for you. It is itself a verifiable service, and it hosts services for its customers. A customer is a corporation.

```mermaid
flowchart LR
  C["Your corporation: owns the service entry, pays and answers"] -->|chooses from a catalogue| P["Hosting provider"]
  P -->|keeps keys, runs software, holds the VS account| S["Your hosted service"]
  C -->|registers| R["Registry"]
  R -->|records you as owner| S
```

## Who does what

| The provider | You |
| --- | --- |
| creates the identifier and keys | register the service on the registry |
| runs the software | decide what its VS account may do and spend |
| holds the VS account | pay and answer for the service |
| can suspend or close the hosting | set the facts of your Service credential in the service itself |

The order matters. The provider prepares the identifier first and signs a statement of which identifier and which account to register. Your software checks it, you sign the registration, and only then does the provider activate the service.

```mermaid
sequenceDiagram
  participant Y as You
  participant P as Provider
  participant R as Registry
  Y->>P: choose an offer
  P-->>Y: identifier and account, signed
  Y->>R: register the service
  R-->>P: the entry appears
  P-->>Y: the service is active
```

## Choosing a provider

The draft defines a provider credential. Issuers accredited in a certifying ecosystem issue it, and your software shows only providers certified by an ecosystem it was set to accept. The same interface works with every provider, so one client can serve all of them, including an AI agent acting for you. Some providers also offer their operations as tools for AI agents. An agent never signs for your corporation through them.

## Next

- [Hosting providers](../../build/hosting-providers/index.md)
- [Hosting provider reference](../../reference/hosting-provider/index.md)
