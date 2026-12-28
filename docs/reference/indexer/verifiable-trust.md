---
title: Verifiable Trust resolver
description: "Resolve a DID, list changes, list indexed DIDs and find presented credentials with the v5 indexer."
---

# Verifiable Trust resolver

:::info Unreleased
This page follows the [indexer v5 specification](https://github.com/verana-labs/verana-spec/tree/main/v5) with its open update, [verana-spec #165](https://github.com/verana-labs/verana-spec/pull/165). No v5 indexer release and no public v5 network exist yet.
:::

The resolver applies the [Verifiable Trust specification](https://verana-labs.github.io/verifiable-trust-spec/) to a DID and returns the verdict. For example, before a wallet connects to a repair shop's service, it resolves the shop's DID and reads `trusted`.

Field names on these paths are camelCase. Heights are decimal strings. Request and response headers follow [Conventions](./index.md). The [change stream](./streams.md) pushes changes to these results.

## Resolve

The verdict on a DID at the response block, one result per credential, and optional sections.

`POST /v5/verifiable-trust/resolve`

The body is JSON. The `At-Block-Height` header is accepted.

| Parameter | Type | Meaning |
|---|---|---|
| `did` | string, required | DID to resolve, at most 512 characters, compared as an exact string |
| `vsId` | string | Evaluate the DID for this verifiable service entry. It must hold or have held the DID. Default: the entry that currently holds it, else one that held it before |
| `credentialClaims` | boolean | Add each credential's `credentialSubject` as `claims`. Default `false` |
| `evidence` | boolean | Add the evidence behind the verdict. Default `false` |
| `corporation` | boolean or object | Add the owner corporation. `{ "governanceFramework": true }` adds its active framework |
| `accreditations` | boolean or object | Add the entries of `vsId`, filtered by `states` (default `["ACTIVE"]`), `roles` and `schemaIds` |
| `issuerAuthorizations` | `false` or object | `{ "schemaIds": [...] }` (1 to 100): is the DID authorized to issue each schema |
| `ecosystems` | boolean or object | Add the ecosystems the DID identifies, with `includeArchived`, `governanceFramework`, `credentialSchemas` |
| `presentations` | boolean | Add one item per Linked VP service entry read |
| `services` | boolean | Add the other service entries of the DID Document |
| `statistics` | boolean | Add counters. Default `false` |

Result fields, always returned (`match` and `transitionUntil` only when they apply):

| Field | Meaning |
|---|---|
| `did`, `vsId`, `corporationId` | The DID asked, the entry evaluated and its corporation |
| `match`, `transitionUntil` | Absent for a current identifier. `FORMER` when the DID matches through a former identifier, until `transitionUntil`. `match` is `null` when `vsId` held the DID before and the DID no longer matches it |
| `trusted` | Whether the DID qualifies as a Verifiable Service |
| `evaluatedAtTime`, `evaluatedAtBlock` | The response block |
| `expiresAtTime` | When the trust ends, or `null`. Do not replace it with your own time-to-live |
| `failure` | `{ rule, code, message }` when the DID itself fails, else `null` |
| `credentials` | One result per credential |

Each credential result carries, among others, `id`, `digestSri`, `schemaId`, `ecosystemId`, `ecsKind`, `issuer` (with `did`, `vsId`, `resolvesAsVs`), `trusted`, `failure`, `issuedAtTime` and `expiresAtTime`. With `evidence`, each result also has an `evidence` object with, among others, `exclusions`, `validFrom` and `validUntil`. A `trusted` value of `null` means the indexer cannot tell whether the credential was anchored (`ANCHORING_UNKNOWN`).

```bash
curl -X POST "$INDEXER/v5/verifiable-trust/resolve" \
  -H 'Content-Type: application/json' \
  -d '{ "did": "did:web:zenith.example.com", "corporation": true }'
```

Errors: 400 for a body that does not follow the request schema, or a `vsId` that never held the DID. 404 when no entry ever held the DID.

Resolve reads published Linked VPs only. To check a credential you receive in an exchange, combine the methods of [Accreditations](./accreditations.md), [Trust deposit](./trust-deposit.md), [Governance frameworks](./governance-frameworks.md) and [Digests](./digests.md), or ask [TRQP Authorize](./trqp.md).

## Failure codes

A DID fails with one of these codes in `failure`:

| Code | Meaning |
|---|---|
| `NOT_A_DID` | The identifier is not a DID |
| `DID_METHOD_NOT_ALLOWED` | The DID method is not allowed by the Verifiable Trust specification |
| `DID_DOCUMENT_NOT_FETCHED` | No DID Document is available |
| `SERVICE_CREDENTIAL_MISSING`, `SERVICE_CREDENTIAL_NOT_UNIQUE` | The DID must present exactly one Service credential |
| `IDENTITY_CREDENTIAL_MISSING`, `IDENTITY_CREDENTIAL_NOT_UNIQUE` | Exactly one Organization or Persona credential is required where one is required |
| `IDENTITY_CREDENTIAL_NOT_ALLOWED` | The DID presents an identity credential where it must not |
| `CORPORATION_MISMATCH` | The issuer of the Service credential matches no entry, or belongs to another corporation |

A credential fails on the first of these checks, in this order:

| Order | Code | Meaning |
|---|---|---|
| 1 | `SUBJECT_MISMATCH` | The credential's subject is not the entry that presents it |
| 2 | `SIGNATURE_INVALID`, `DID_DOCUMENT_NOT_FETCHED`, `DID_METHOD_NOT_ALLOWED`, `IDENTIFIER_NOT_MATCHED` | The issuer's signature cannot be verified |
| 3 | `SCHEMA_NOT_RESOLVED`, `SCHEMA_NOT_PUBLIC`, `CREDENTIAL_NOT_CONFORMANT` | The schema does not resolve, is not public, or the credential does not conform |
| 4 | `VTJSC_ISSUER_MISMATCH`, `VTJSC_SIGNATURE_INVALID`, `DID_DOCUMENT_NOT_FETCHED`, `DID_METHOD_NOT_ALLOWED` | The schema credential of the ecosystem fails |
| 5 | `ECOSYSTEM_NOT_WHITELISTED` | An essential credential schema from an ecosystem outside the whitelist |
| 6 | `CREDENTIAL_DATE_INVALID`, `CREDENTIAL_EXPIRED` | The validity dates fail |
| 7 | `NOT_ANCHORED`, `ANCHORING_UNKNOWN`, `DIGEST_REVOKED`, `DIGEST_EXPIRED` | The recorded issuance is missing, unknown, revoked or expired |
| 8 | `ISSUER_NOT_AUTHORIZED` | The issuer was not accredited to issue the schema |
| 9 | `HOLDER_NOT_RECOGNIZED` | The holder accreditation the schema requires is missing |
| 10 | `EXCLUDED` | The issuer, a validator above it or the holder is excluded. A slash debt alone never fails a credential |
| 11 | `ISSUER_NOT_VS` | The issuer does not resolve as a Verifiable Service |

## List Changes

The changes of resolver results for a set of DIDs, from a given block. Use it to catch up after a disconnection from the [change stream](./streams.md#resolver-change-stream).

`GET /v5/verifiable-trust/changes` or `POST /v5/verifiable-trust/changes`

The POST form takes the same parameters as a JSON body, with lists as arrays. Use it for long lists. A GET query string is limited to 8,192 bytes.

| Parameter | Type | Meaning |
|---|---|---|
| `fromBlock` | string, required | First block to scan |
| `dids` | list | DIDs to follow, at most 10,000, plus the entries they validate (one hop) |
| `corporationId` | string | Identifiers of the entries this corporation owns. With `dids` or `vsAccounts`, only the intersection |
| `vsAccounts` | list | Entries whose VS account is one of them, at most 10,000 |
| `schemaIds` | list | DIDs that present credentials of these schemas, at most 100 |
| `includeIssuers` | boolean | Also follow the issuers these DIDs depend on. Default `false` |
| `channels` | list | Channels to report; all when omitted |
| `includeDepositChanges` | list | Channels among `corporation`, `accreditations` that also report deposit changes |
| `limit` | number | Blocks per page, 1 to 1,000, default 100 |

Result: `currentBlock`, `fromBlock`, `blocks` (each with `block`, `blockTime`, `ecsWhitelistFromHeight` and `changes`) and `nextFromBlock` (`null` when the scan reached `currentBlock`). Errors: 400 for a request that does not follow the schema, or a `fromBlock` above `currentBlock` + 1.

## List Indexed DIDs

Every DID that matches an entry at a block: current identifiers and former ones still in their transition window.

`GET /v5/verifiable-trust/dids` or `POST /v5/verifiable-trust/dids`

The `At-Block-Height` header sets the snapshot block. The POST form takes the same parameters as a JSON body.

| Parameter | Type | Meaning |
|---|---|---|
| `dids` | list | As in List Changes. An empty list matches nothing |
| `corporationId` | string | Only the identifiers of this corporation's entries |
| `vsAccounts` | list | As in List Changes, at the snapshot block |
| `match` | enum | `CURRENT` or `FORMER` |
| `cursor` | string | Value of `nextCursor` |
| `limit` | number | 1 to 10,000, default 1,000 |

Result: `atBlock`, `dids` (items with `did`, `vsId`, `corporationId`, `match`, `transitionUntil`) and `nextCursor`. Errors: 400 for a bad filter.

## List Presented Credentials

The DIDs that publish credentials of given schemas as Linked VPs, with the results of those credentials. For example, find the services that publish an authorized repairer credential.

`GET /v5/verifiable-trust/presented-credentials`

| Parameter | Type | Meaning |
|---|---|---|
| `jsonSchemaDigestSri` | string | Schemas with this JSON Schema digest. Give this or `schemaIds` |
| `schemaIds` | list | 1 to 100 schema ids. Give this or `jsonSchemaDigestSri` |
| `ecosystemIds` | list | Only these ecosystems |
| `ecosystemDids` | list | Only the ecosystems these DIDs identify |
| `credentialTrusted` | boolean | `true` (default): only trusted credentials. `false`: every result |
| `didTrusted` | boolean | Only DIDs with this `trusted` value |
| `credentialClaims` | boolean | Add `claims`. Default `false` |
| `trustSections`, `trustServiceTypes` | list | As `trust_sections` and `trust_service_types` in [Trust results](./index.md#trust-results) |
| `cursor` | string | Value of `nextCursor` |
| `limit` | number | DIDs per page, 1 to 1,024, default 100 |

Result: `atBlock`, `items` (by `vsId`, each with the trust summary and the matching `credentials`) and `nextCursor`. Errors: 400 unless exactly one of the two schema parameters is given. 404 when a schema id does not exist.

## What makes results change

The indexer fetches a DID's documents when the DID is registered or rotated, when [Trigger Resolver](https://verana-labs.github.io/verifiable-trust-vpr-spec/#mod-ac-msg-15-trigger-resolver) is sent for its entry, and when it becomes an ecosystem DID. It never refetches on a timer. After you change your DID Document or a published presentation, send Trigger Resolver.

Fetches use `https` only, refuse private and reserved addresses, follow at most 3 redirects and give up after 10 seconds. A document larger than the network's maximum size is refused. A DID Document can use `did:web` or `did:webvh`.
