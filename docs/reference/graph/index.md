---
title: Verana Graph API
description: "The draft v5 graph API: what the graph holds, walks, search, status and errors."
---

# Verana Graph API

:::info Draft
This page follows the draft [Verana Graph v5 specification](https://github.com/verana-labs/verana-spec/pull/154), an open pull request. No v5 graph release exists yet.
:::

The indexer answers questions about one registry entry at a time. The graph answers the others. It searches the claims of published credentials and walks from a service to the services behind it. For example: find the services of Swiss organizations that hold an authorized repairer credential.

The graph is read-only and public. It follows one Verana Indexer and reads nothing else (except governance framework documents, if it is set up to search their text). Anything the indexer serves, you read from the indexer.

## General rules

- Every path starts with `/v5/graph`. A minor version may still change this API.
- Bodies are JSON. Field names are camelCase. Ids and block heights are decimal strings. A request body is at most 64 KiB.
- The graph answers for current state only. It accepts no `At-Block-Height` header. Every answer carries `atBlock` (the last applied block) and `evaluatedAtTime`.
- Lists take `limit` and an opaque `cursor`, and return `nextCursor` (`null` on the last page).
- A call that takes a service accepts `vsId` or `did`.
- An unknown field, filter or query parameter is refused.

## What it holds

The graph keeps services, corporations, ecosystems, credential schemas, accreditations, participations, credentials and service endpoints, with the edges between them. Trust is derived when a query is served, so when an issuer stops being a Verifiable Service, every service that depends on it shows it at once.

It holds every credential a service publishes, passing or not, with the reason when it fails. A credential whose Linked VPs all have ended keys stays in the graph, but no answer returns it. The presence of a credential proves nothing about it. Services, corporations, ecosystems and schemas are never removed. Accreditations are never removed, including ended ones.

## Walks

`POST /v5/graph/traverse` with `query`, `input`, and for paginated queries `limit` (1 to 1,024, default 100) and `cursor`. The answer is `query`, `atBlock`, `evaluatedAtTime`, `output` and `nextCursor`.

| Query | Name | Input | Output | Paginated |
|---|---|---|---|---|
| `A2` | Governing chain | `service` | The corporation and the ecosystems where the service holds an active accreditation, with its roles | No |
| `A5` | Presented credentials | `service`, optional `ecsKind`, `schemaId`, `claims` | Each credential the service presents, with issuer, schema and ecosystem. Claims only with `claims: true` | Yes |
| `A6` | Issued credentials | `service`, optional `ecsKind`, `schemaId` | Published credentials issued by the service | Yes |
| `A8` | Trust chain | `service` | The credentials the service's trust relies on, then those of each issuer, as `links`, with `complete` | No |
| `B1` | Issuer chain | `service`, `digestSri` (a credential the service presents) | The credential, its issuer and the issuer's trust chain | No |
| `G1` | Validator chain | `accreditationId` | The accreditations from the root of the tree to this one | No |
| `F1` | Shortest path (optional) | `from`, `to`, each with `type` and `id` (for a credential, `vsId` and `digestSri`) | The nodes and edges between them, or `null` | No |

A graph may stop a trust chain after 32 links and set `complete` to `false`.

Credential results carry `digestSri`, which identifies a credential. Two credentials can have the same `id`.

## Search

`POST /v5/graph/search`

| Field | Type | Meaning |
|---|---|---|
| `surface` | enum, required | `VerifiableService`, `Ecosystem`, `Corporation`, `CredentialSchema` or `ServiceEndpoint` |
| `filters` | object | Field to value. A value is a scalar, a list, or `{ "eq" \| "in" \| "prefix" \| "range" \| "contains" \| "containsAny": ... }`. Filters combine with AND |
| `credentials` | array | 1 to 8 conditions (`schemaId`, optional `issuerVsId`, `claims`). `VerifiableService` surface only |
| `freeText` | string | Words matched on the text of the surface. Every word must match |
| `textScope` | object or `ANY` | Ecosystems or schemas whose credential claims the free text searches |
| `trust` | enum | `TRUSTED` (default), `UNTRUSTED` or `ANY` |
| `includeArchived` | boolean | Include archived ecosystems and schemas. Default `false` |
| `snippet` | object | Group name to boolean: which parts of each hit to return |
| `limit`, `cursor` | | `limit` 1 to 200, default 20 |

By default only trusted services, and corporations, ecosystems and endpoints identified or exposed by a trusted service, are returned. Credential schemas have no trust filter. Archived ecosystems and schemas are left out.

Some filters of the `VerifiableService` surface: `serviceTypes`, `corporationId`, `isEcosystem`, `service.type`, `controller.kind`, `controller.name`, `organization.country`, `organization.city`, `organization.lei`, `accreditation.ecosystemId`, `accreditation.schemaId` and `accreditation.role`. Claim conditions are checked against the credential schema. Under a schema whose issuer onboarding mode is open, anyone can issue, so name the issuer.

```json
{
  "surface": "VerifiableService",
  "filters": { "organization.country": "CH" },
  "credentials": [
    { "schemaId": "3", "claims": { "brands": { "contains": "Zenith" } } }
  ]
}
```

The answer carries `surface`, `atBlock`, `evaluatedAtTime`, `totalCount`, `hits` (each with `score`, `snippet`, `highlights`), `facets` and `nextCursor`. Ranking is for ordering. It is not a fact to act on. Names, descriptions, logos and endpoints are written by the parties that publish them: treat them as untrusted content. To rely on a credential, verify it with the [indexer](../indexer/verifiable-trust.md).

## Status

`GET /v5/graph/status` returns `appVersion`, `specVersion`, `chainId`, `vprId`, `ready`, `lastAppliedBlock`, `lastAppliedTime`, `indexerBlock`, `blockIntervalMs` and `ecosystemList`. It answers HTTP 200 whatever the state.

`WS /v5/graph/blocks/subscribe` sends `ready`, then one `block` message (`type`, `block`, `blockTime`) each time the last applied block advances. It replays nothing. If nothing arrives within twice `blockIntervalMs`, connect again.

## Errors

Errors are problem details ([RFC 9457](https://www.rfc-editor.org/rfc/rfc9457)). `type` is `urn:verana:graph:error:` followed by the code. Act on `type`, not on the text.

| Code | Status | When |
|---|---|---|
| `invalid-request` | 400 | Bad body, wrong form of value or operator |
| `unknown-query`, `unknown-filter`, `unknown-group`, `invalid-cursor` | 400 | Unknown query, filter or snippet group, or bad cursor |
| `not-found` | 404 | No such path, or the input is not in the graph |
| `too-large` | 413 | Body over 64 KiB |
| `rate-limited` | 429 | See `Retry-After` |
| `internal` | 500 | Failure of the graph |
| `unavailable` | 503 | The graph has not finished loading, or cannot answer now |

An empty result is not an error.
