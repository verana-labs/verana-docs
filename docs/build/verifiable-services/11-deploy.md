---
title: "Deploy the agent"
description: "Listeners, one ingress, customer hosts, replicas, storage and secrets of a VS Agent installation."
sidebar_position: 11
persona: operator
surface: admin-api
verified_on: pending
---

# Deploy the agent

:::info Draft
This guide follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

No v5 release exists, so this guide names no image and no chart. It describes the layout that the agent draft expects, on any platform.

## Goal

An installation that serves its public surface to the internet and keeps every internal listener private.

## Prerequisites

- The [requirements](./10-requirements.md).

## Steps

### 1. Separate the listeners

| Listener | Set by | Who reaches it | What it serves |
|---|---|---|---|
| Public | Your platform | The internet, through your edge | Public surface and administration interface of each tenant |
| Tenant management | `TENANCY_LISTEN` | Your control plane only | [Tenant management](./106-multi-tenant.md), health |
| Application | `APP_LISTEN` | The applications of the tenants | [Application interface](./100-events.md), health |
| Metrics | `METRICS_LISTEN` | Your monitoring | Counters, health |

Only the public listener is open to the internet.

A tenant can also serve its application interface at its public address. It is off by default. Turn it on with `public` `true` in the `application-access` setting, for a tenant that holds an application key. The interface is then served at `<tenant origin>/application/v5/tenants/{tenantId}/…`, and every call there needs that key.

:::warning
The tenant management listener has no authentication. Anything that reaches it manages every tenant. Put it on a network that no tenant application reaches.
:::

`TENANCY_LISTEN` and `APP_LISTEN` must differ, or the agent does not start. The agent refuses a request on these two listeners whose `Host` is the host of a tenant.

### 2. Put one ingress in front

A tenant is not an ingress. It is a host name that the agent knows.

```mermaid
flowchart TB
  D["Wildcard DNS record and certificate for the tenant domain"] --> E["Edge: one catch-all rule, keeps the Host header"]
  E --> A["VS Agent: finds the tenant from the Host header"]
```

A new tenant under the tenant domain needs no change to your infrastructure. A single tenant needs one host and one certificate.

The edge must allow long connections: the trusted channel can use a `wss` endpoint, and the event stream is a `GET` that stays open. Do not buffer the event stream.

### 3. Add hosts of your customers

A multi tenant installation can serve a host that a customer owns, such as `agent.customer.example`.

1. The customer points the host to your edge.
2. You check that the customer controls the host. The agent does not check it.
3. You [prepare the tenant](./106-multi-tenant.md) with that `host`.
4. Your edge asks the agent before it gets a certificate:

```http
GET $TENANCY/v5/hosts/agent.customer.example
```

The agent answers `200` for a host that a tenant holds. Get a certificate only on that answer.

### 4. Plan replicas

An installation may run several replicas. The behaviour must stay that of one agent. Three things must be single across replicas: the subscriptions to the indexer, the sender of each VS account, and the owner of each open connection. How a release does this is up to the software.

### 5. Plan storage and secrets

The agent keeps, per tenant, its keys, DID Document and log, credentials, flows with documents, presentations, settings, records, status lists, AnonCreds objects and its transaction queue. Keep the store and the key store together: the agent refuses to start when they do not belong to each other.

A multi tenant installation needs a key vault (`KEY_VAULT_URL`). The only key you can give the agent in its variables is `KEY_ENCRYPTION_KEY`, with single tenant and without a vault. Keep it in a secret manager.

## Verify

```bash
curl -i "$APP/v5/health/live"
curl -i "$APP/v5/health/ready"
```

`$APP` is the base URL of an internal listener. An agent with `TENANCY=single` has none until you set `APP_LISTEN` or `METRICS_LISTEN`. `live` answers `200` when the listener accepts connections. `ready` answers `200` when the installation serves its interfaces, has applied the registry changes and is healthy.

From outside your network, the tenant management and application listeners must not answer.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| Every public path answers `404` | The `Host` header names no tenant | Keep the `Host` header at the edge |
| The agent does not start and logs a variable name | A required variable is missing or invalid | Fix that [variable](./17-configuration.md) |
| The agent does not start after a restore | Store and key store do not match | Restore both from the same backup |

## Next

- [Configure the agent](./17-configuration.md)
