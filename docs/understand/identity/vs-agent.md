---
title: VS Agent
description: "Software that runs a verifiable service: its identifier, keys, credentials and trusted channel."
sidebar_position: 10
---

# VS Agent

:::info Draft
This page follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

VS Agent is software that runs a [verifiable service](./verifiable-services.md). It does the identity work, so that your application can focus on your business.

```mermaid
flowchart TB
  APP["Your application"] <--> AG["VS Agent"]
  ADM["People and systems of your corporation"] -->|administer| AG
  PEER["Wallets and other services"] <-->|trusted channel and public content| AG
  AG <-->|sign and read| REG["Registry and indexer"]
```

## What it takes care of

- It creates the service's identifier and keys and publishes the identity document.
- It holds the trusted channel and speaks the Verifiable Trust protocol.
- It runs onboarding, issuance and presentation as tasks that a person or your application completes.
- It signs registry transactions with the [VS account](./service-registration.md) of the service.
- It serves what others need to verify your service.

When a task is blocked, for example by a budget limit, missing funds or a governance framework you have not accepted, it says so and tries again once the cause is fixed.

## What it leaves to you

Your corporation registers the service on the registry. The agent does not hold a delegate account and does not decide whether a service is suspended. Your keys for corporation actions stay with your people.

## One service or many

One installation can run a single service for your own organisation, or many services for several corporations. The second shape is what a [hosting provider](./hosted-services.md) uses.

## Next

- [Verifiable services with VS Agent](../../build/verifiable-services/index.md)
- [VS Agent reference](../../reference/vs-agent/index.md)
