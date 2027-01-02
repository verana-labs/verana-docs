---
title: "Run many tenants"
description: "Create, activate, export and close tenants with the tenant management interface."
sidebar_position: 106
persona: operator
surface: admin-api
verified_on: pending
---

# Run many tenants

:::info Draft
This guide follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

One installation can hold many services. Your control plane creates and removes them. It never signs for the corporations.

## Goal

Your control plane manages the life of each tenant.

## Prerequisites

- `TENANCY=multi` with `TENANCY_LISTEN`, `TENANT_DOMAIN` and `TENANT_LIMIT`.
- A private network for the management listener.

## Steps

### 1. Check capacity

```http
GET $TENANCY/v5/installation
```

`accepting` is `false` at the tenant limit, or when no indexer answers.

### 2. Prepare

```http
PUT $TENANCY/v5/tenants/acme

{
  "corporationId": "42",
  "ownAccount": false,
  "name": "acme"
}
```

Use `name` for `<name>.<TENANT_DOMAIN>`, or `host` for a customer host. `ownAccount` `true` gives the tenant a VS account of its own. Otherwise the installation shares one account per corporation. Every call can be sent again without harm.

### 3. Hand the values to the customer

```http
GET $TENANCY/v5/tenants/acme
```

Repeat the call until `condition` is `prepared`. This takes at most 60 seconds, and can end as `failed`. Then the corporation [registers](./19-register-the-service.md) the service with `did` and `vsAccount`.

### 4. Activate

```http
POST $TENANCY/v5/tenants/acme/activate

{ "vsId": "812" }
```

The agent checks that the entry names the identifier and the account, and belongs to that corporation. A hosting provider also gives `providerEntry`.

### 5. Follow what happens

```http
GET $TENANCY/v5/facts?after=417&limit=200
```

Facts report states such as `tenant.prepared`, `tenant.active`, `tenant.rotated` and `tenant.identifier-lost`. A first call without `after` returns the position to start from.

### 6. Export, close or discard

```http
POST $TENANCY/v5/tenants/acme/export

{ "destination": "https://storage.example/upload-once" }
```

```http
POST $TENANCY/v5/tenants/acme/close
```

`close` destroys the keys and the data. The identifier stops resolving and its credentials cannot be verified. It is final. `DELETE $TENANCY/v5/tenants/acme` removes a tenant that was never active.

To bring in an archive, use `POST $TENANCY/v5/tenants/{tenantId}/import` with `source`. The corporation then confirms it on the administration interface.

The agent knows nothing about suspension. To suspend a customer, stop traffic in front of it, but keep the open paths so that issued credentials stay verifiable. The installation object lists these paths in `openPaths`.

## Verify

The tenant is `active`, and `GET $TENANCY/v5/hosts/<host>` answers `200` for its host.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `conflict` on activate | The registry entry does not match the tenant | Compare `did`, `vsAccount` and owner |
| `full` | `TENANT_LIMIT` reached | Raise it |
| `conflict` on prepare | The body differs from the first preparation | Use a new `tenantId` or the same body |

## Next

- [Hosting providers](../hosting-providers/index.md)
