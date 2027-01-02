---
title: "Hosting providers"
description: "What a Verifiable Service Hosting Provider does and how a customer uses one."
sidebar_label: "Overview"
sidebar_position: 0
persona: operator
surface: admin-api
verified_on: pending
---

# Hosting providers

:::info Draft
This page follows the draft [hosting provider v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/hosting-provider/spec.md). No hosting provider software exists yet.
:::

A hosting provider runs verifiable services for others. It keeps their keys, runs their software and operates their VS accounts. Your corporation still owns each service on the registry. Think of a managed web host, except that the name on the door stays yours.

## Who does what

| Step | Who |
|---|---|
| Creates the identifier, the keys and the VS account | The provider |
| Signs a registration statement that names both | The provider |
| Registers the service and pays the creation fee | The customer |
| Activates the service when the registry matches | The provider |
| Sets the credentials and runs the daily work | The customer, at the service itself |

A provider never registers a service for a customer, and never asks for a delegate authorization.

## Flow

```mermaid
sequenceDiagram
  participant C as Customer
  participant P as Provider
  participant R as Registry
  C->>P: choose an item, prepare a service
  P-->>C: identifier, VS account, signed statement
  C->>R: register the verifiable service
  R-->>P: the entry matches
  P-->>C: the service is active
```

## Guides

- [Become a provider](./10-become-a-provider.md)
- [The provider interface](./20-provider-interface.md), for customers and client builders
- [Reference](../../reference/hosting-provider/index.md)

A hosted service is a normal verifiable service. Its own [administration interface](../verifiable-services/index.md) is where you set its Service credential and handle its flows.
