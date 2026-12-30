---
title: "Production checklist"
description: "What to check before a VS Agent installation carries real users."
sidebar_position: 18
persona: operator
surface: admin-api
verified_on: pending
---

# Production checklist

:::info Draft
This guide follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

## Goal

You have checked the points that protect your keys, your money and your users.

## Prerequisites

- A [configured](./17-configuration.md) agent.

## Steps

### 1. Network

- Only the public listener is reachable from the internet.
- The tenant management listener is on a network that no tenant application reaches.
- The edge keeps the `Host` header and does not buffer the event stream.
- `ALLOW_PRIVATE_URLS` stays `false`. Only a single tenant installation can allow private addresses.

### 2. Keys

- Keys are in a vault, or encrypted with a key held in a secret manager.
- You have a [backup](./103-observe-and-back-up.md) of the store with its keys, and you have restored it once.

### 3. Money

- The VS account can spend only what you allow. Set a [spend limit](./80-fees-budgets-records.md). Without one, nothing bounds what it spends for your corporation.
- Network fees are paid: the VS account has funds, or your corporation contributes to its fees.

### 4. Access

- You chose who may sign in: wallet login, your identity provider, or both.
- You created an application key before you opened `APP_LISTEN`. With `TENANCY=single` and no key, the application interface accepts every call.
- Each application has its own [application key](./101-admin-access.md). You know how to replace it: a service holds two keys at most.
- A webhook secret has at least 32 characters.

### 5. Watch

- Alert on `ready` answering `503`.
- Alert on blocked flows and failed transactions in the [metrics](./103-observe-and-back-up.md).
- Someone reads the open tasks.

### 6. Know what you cannot undo

- Closing a tenant destroys its keys. The identifier no longer resolves, and credentials it issued can no longer be verified.
- The host is part of the identifier.
- A registered service entry is never removed from the registry.

## Verify

[Check that you are trusted](./23-check-trusted.md), then restore your backup in a separate environment.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| A flow stays blocked for days | No one reads blocked flows | Alert on them |
| Spending surprises you | No spend limit on the service entry | Update the service entry |

## Next

- [Register the service](./19-register-the-service.md)
