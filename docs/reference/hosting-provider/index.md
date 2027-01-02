---
title: "Hosting provider interface"
description: "Base path, authentication, operations, errors, states and events of the hosting provider API."
sidebar_position: 0
persona: operator
surface: admin-api
verified_on: pending
---

# Hosting provider interface

:::info Draft
This page follows the draft [hosting provider v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/hosting-provider/spec.md). No hosting provider software exists yet.
:::

The interface of a Verifiable Service Hosting Provider. See [the guides](../../build/hosting-providers/index.md) for how to use it.

## Conventions

- `{base}` is the `uri` of the `VerifiableServiceHostingProvider` entry. Every path starts with `/v5`.
- JSON over `https`, camel case fields, a field without value is `null`. Request bodies are at most 64 KiB.
- The descriptor, the catalogue and the two sign-in calls need no token. Other calls use `Authorization: Bearer <token>`. No cookies.
- Lists take `limit` (1 to 200, 50 by default) and `cursor`, and answer `items` and `nextCursor`.

## Operations

| Name | Call |
|---|---|
| `getProvider` | `GET {base}/v5/provider` (signed, `application/jose`) |
| `getCatalogue` | `GET {base}/v5/catalogue` |
| `getCatalogueItem` | `GET {base}/v5/catalogue/{id}` |
| `createChallenge` | `POST {base}/v5/auth/challenge` |
| `createToken` | `POST {base}/v5/auth/token` |
| `getSession` | `GET {base}/v5/auth/session` |
| `deleteSession` | `DELETE {base}/v5/auth/session` |
| `getCustomer` | `GET {base}/v5/customer` |
| `acceptTerms` | `PUT {base}/v5/customer/terms` |
| `closeCustomer` | `POST {base}/v5/customer/close` |
| `prepareService` | `POST {base}/v5/services` |
| `listServices` | `GET {base}/v5/services` |
| `getService` | `GET {base}/v5/services/{id}` |
| `changeService` | `PATCH {base}/v5/services/{id}` |
| `discardService` | `DELETE {base}/v5/services/{id}` |
| `suspendService` | `POST {base}/v5/services/{id}/suspend` |
| `resumeService` | `POST {base}/v5/services/{id}/resume` |
| `closeService` | `POST {base}/v5/services/{id}/close` |
| `prepareNextIdentifier` | `POST {base}/v5/services/{id}/next-identifier` |
| `discardNextIdentifier` | `DELETE {base}/v5/services/{id}/next-identifier` |
| `createArchive` | `POST {base}/v5/services/{id}/archive` |
| `importArchive` | `POST {base}/v5/services/{id}/import` |
| `listEvents` | `GET {base}/v5/events` |

The last four calls are optional. A provider that does not offer one answers it with `not-found`. The descriptor says what the provider offers: `nextIdentifier` (boolean) and `archiveFormats` (names of archive formats, such as `vs-agent-5`; empty when it offers no archive).

## Errors

Problem details with `type` `urn:verana:vsp:error:<code>`.

| Code | Status |
|---|---|
| `invalid-request` | 400 |
| `unauthenticated`, `signature-invalid` | 401 |
| `payment-required` | 402 |
| `not-admitted`, `not-allowed`, `not-open` | 403 |
| `not-found` | 404 |
| `state-conflict`, `causes-hold`, `reference-conflict` | 409 |
| `too-large` | 413 |
| `invalid-content` | 422 |
| `rate-limited` | 429 |
| `internal` | 500 |
| `unavailable` | 503 |

## Customer account states

`NEW`, `ACTIVE`, `SUSPENDED`, `CLOSED`.

## Hosted service states

| State | Allowed operations |
|---|---|
| `PREPARING` | Read, Discard |
| `PREPARED` | Read, Change, Discard |
| `ACTIVE` | Read, Change, Suspend, Close, Prepare and Discard a next identifier, Ask for an archive, Read an archive |
| `SUSPENDED` | Read, Resume, Close, Ask for an archive |
| `FAILED` | Read, Discard |
| `CLOSED` | Read |

Suspension causes: `CUSTOMER_REQUEST`, `ENTRY_MISMATCH`, `PAYMENT_REQUIRED`, `TERMS`, `OTHER`. `SERVICES_OPEN` appears only when closing a customer account is refused.

## Events

`GET {base}/v5/events?after=<position>&limit=<n>` returns `items`, `position` and `reset`. Events are kept at least 7 days. Types: `customer.state`, `customer.terms`, `service.state`, `service.expiry`, `service.item`, `service.identifier`, `service.archive`, `service.import`, `service.removed`. A provider may offer the same as Server-Sent Events.

## Provider credential

`CertifiedHostingProviderCredential`: services, public, W3C, revocable digest, no open issuance. Its one claim is `id`. The reference digest of the draft schema is `sha384-YPWPpR0HIUyi67auCvtgGMwV/fSIQLpzu7FpWLeammtoRj8c+D5Kur2SZkwCXf/F` and changes with the schema until release.

## AI agents

A provider may offer the same operations as Model Context Protocol tools, at the `mcp` address of its descriptor.
