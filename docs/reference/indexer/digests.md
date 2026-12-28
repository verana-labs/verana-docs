---
title: Digest methods
description: "Indexer v5 methods for digest entries and credential digest anchorings."
---

# Digest methods

:::info Unreleased
This page follows the [indexer v5 specification](https://github.com/verana-labs/verana-spec/tree/main/v5) with its open update, [verana-spec #165](https://github.com/verana-labs/verana-spec/pull/165). No v5 indexer release and no public v5 network exist yet.
:::

A digest entry exists on chain for a revocable credential digest, or for a notarization. The chain deletes it at `expires`. A credential under a `DIGEST` anchoring schema has no entry: it lives only in the issuance record, which [List Digest Anchorings](#list-digest-anchorings) serves.

A `digest` parameter is standard base64, percent-encoded, and decodes to 48 or 64 bytes.

## Get Digest

`GET /v5/digest/get?digest=`

| Parameter | Type | Meaning |
|---|---|---|
| `digest` | string | Required |

Result: `digest`: `id`, `digest`, `vs_id`, `vid`, `corporation_id`, `schema_id` (`null` for a notarization), `ecosystem_id`, `created`, `revoked`, `expires`, `source` (`STORE_DIGEST`, `CREDENTIAL_ISSUANCE`, `GENESIS`), `created_height`, `anchoring_record_id`, `revoked_height`, `revoked_tx_hash`, `revoked_by_corporation_id`, `revoked_accreditation_id` and the deleted-entry fields. The live entry is returned, else the latest ended one. Errors: 400 for a bad digest, 404 when there never was an entry.

```bash
curl "$INDEXER/v5/digest/get?digest=RdD6tjSzE%2F0XEsZTn2FWbPpQMw8do7lVxsNE%2FxwKxkOXtOU4cxIWo9qXYGrtmj%2Bs"
```

## List Digests

`GET /v5/digest/list`

| Parameter | Type | Meaning |
|---|---|---|
| `vs_id`, `corporation_id` | uint64 | Anchoring entry or its owner |
| `schema_id`, `ecosystem_id` | uint64 | Schema or ecosystem |
| `notarization` | boolean | Notarizations, or credential digests |
| `source` | enum | `STORE_DIGEST`, `CREDENTIAL_ISSUANCE`, `GENESIS` |
| `revoked` | boolean | Revoked or not |
| `include_deleted` | boolean | Include ended entries |
| `min_created`, `max_created` | timestamp | Creation range |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination) |

Result: `digests`.

## List Digest Anchorings

Every issuance record that carried a digest, earliest first. The earliest anchoring under the right issuer and schema dates the credential. A holder checks it when it receives a credential.

`GET /v5/digest/anchorings?digest=`

| Parameter | Type | Meaning |
|---|---|---|
| `digest` | string | Required |
| `vs_id` | uint64 | Anchorings paid by this entry |
| `schema_id` | uint64 | Anchorings of this schema |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination) on the record id. Default order is earliest first |

Result: `digest`, `digest_entry`, `digest_entries` (every entry row, live or ended) and `anchorings`. Each anchoring has `exchange_record_id`, `exchange_id`, `tx_hash`, `height`, `time`, `msg_index`, `schema_id`, `credential_anchoring`, `payer_vs_id`, `vid`, `corporation_id`, `issuer_accreditation_id`, `issuer_vs_id`, `credential_valid_until`, `duplicate`, `stored_digest` and `digest_entry_id`. Errors: 400 for a bad digest. A digest never anchored returns an empty `anchorings`.
