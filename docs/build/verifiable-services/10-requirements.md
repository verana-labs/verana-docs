---
title: "Requirements"
description: "What to prepare before you install VS Agent v5."
sidebar_position: 10
persona: operator
surface: admin-api
verified_on: pending
---

# Requirements

:::info Draft
This guide follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

## Goal

You have everything the agent needs before its first start.

## Prerequisites

- A [corporation](../ecosystems/10-create-corporation.md) on the network. Note its id.
- A way to sign for that corporation: you are a member of its group, or a delegate. See [delegates and proposals](../ecosystems/11-delegates-and-proposals.md).

## Steps

### 1. Choose the shape

Use single tenant for one service of your own corporation. Use multi tenant to run many services. See [the two shapes](./index.md#two-shapes).

### 2. Prepare the public side

Each service needs an `https` origin of its own. The origin is part of its identifier. A new host is a new identifier, and moving to it is a [rotation](./105-rotate-identifier.md). Choose a host you will keep.

With multi tenant you also need a domain for the tenants, with a wildcard DNS record and a wildcard certificate.

### 3. Prepare the registry access

- The chain id of the registry.
- The RPC endpoint of a node.
- One or several indexer base URLs, in the order of preference.
- The list of ecosystems you trust for the essential credentials, by their id on the registry. Each entry carries the time you listed it. The indexer you use must apply the same list.

No public v5 network exists yet. Take these values from the operator of the network when a v5 network opens.

### 4. Prepare the key protection

The agent creates every key it uses. It never takes a private key or a mnemonic from you. Decide how it protects them:

- With multi tenant, a key vault (`KEY_VAULT_URL`). It is required.
- With single tenant, a key vault, or a key encryption key that you supply (`KEY_ENCRYPTION_KEY`).

### 5. Prepare the funds

The registry actions of your corporation cost trust fees, deposits and network fees. The agent's VS account pays network fees unless your corporation pays them for it. See [fees and budgets](./80-fees-budgets-records.md).

## Verify

You can write down: the shape, the host or the tenant domain, the chain id, the node, the indexers, the trusted ecosystem list, the key protection and the corporation id.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| You plan one host for two services | A host names one tenant | Give each service its own host |
| You have no corporation | Every service belongs to a corporation | [Create one](../ecosystems/10-create-corporation.md) |

## Next

- [Deploy the agent](./11-deploy.md)
