---
title: "VS Agent reference"
description: "Interfaces, APIs and protocol of a VS Agent v5 installation."
sidebar_label: "Overview"
sidebar_position: 0
persona: operator
surface: admin-api
verified_on: pending
---

# VS Agent reference

:::info Draft
This page follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

VS Agent holds verifiable services. An installation holds one tenant (single) or many (multi). Each tenant is one identifier with its keys, one credential store, one trusted channel endpoint and one service entry on the registry.

## Interfaces

| Interface | Listener and base | Authentication |
|---|---|---|
| Public | Tenant host | None, or the trusted channel |
| Administration | `{base}/v5`, the tenant origin plus `ADMIN_BASE_PATH` | Wallet login or OpenID Connect |
| Application | `APP_LISTEN`, `/v5/tenants/{tenantId}`. Also `<tenant origin>/application/v5/tenants/{tenantId}` while `public` is `true` in `application-access` | Application key. With `TENANCY=single`, calls without a key are accepted on `APP_LISTEN` until the first key exists. The public address always needs a key |
| Tenant management | `TENANCY_LISTEN`, `/v5` | None: keep it private |
| Health | Internal listeners, `GET /v5/health/live` and `/v5/health/ready` | None |

API references: [administration](../vs-agent-api/administration.tag.mdx), [tenant management](../vs-agent-api/tenant-management.tag.mdx), [application](../vs-agent-api/application.tag.mdx).

## Pages

- [Environment variables](./environment-variables.md)
- [Public endpoints](./public-endpoints.md)
- [Flows and tasks](./flows.md)
- [Events](./events.md)

## Trusted channel protocol

The exchanges between agents follow the [Verifiable Trust Protocol](https://verana-labs.github.io/verifiable-trust-spec/) over the [DIDComm v2 binding, vt-flow 2.0](https://github.com/verana-labs/verifiable-trust-spec/blob/main/bindings/v5/didcomm-v2/spec.md). The flows as the agent reports them are in [flows](./flows.md).

## Errors

The administration and application interfaces answer problem details with `type` `urn:verana:vsa:error:<code>`. Common codes: `invalid-request`, `unauthenticated`, `signature-invalid`, `not-admitted`, `not-allowed`, `invalid-content`, `state-conflict`, `version-conflict`, `not-found`, `sign-in-off`, `rate-limited`, `internal`, `unavailable`, `too-large`, `unsupported-media-type`. The tenant management interface uses `invalid-request`, `not-found`, `conflict`, `full`, `internal` and `unavailable`.

## Guides

See [Verifiable services with VS Agent](../../build/verifiable-services/index.md).
