---
title: Indexer methods
description: "Indexer v5 methods about the indexer itself: status, version, snapshot, changes, events, network parameters and transactions."
---

# Indexer methods

:::info Unreleased
This page follows the [indexer v5 specification](https://github.com/verana-labs/verana-spec/tree/main/v5) with its open update, [verana-spec #165](https://github.com/verana-labs/verana-spec/pull/165). No v5 indexer release and no public v5 network exist yet.
:::

These report on the indexer and expose its change feed. The live subscription is described in [Streams](./streams.md).

## Get Block Height

`GET /v5/indexer/block-height`

No parameters. Result: `type` (`block-indexed`), `height`, `block_time` and `timestamp` (when it was committed). It ignores `At-Block-Height`.

## Get Indexer Status

`GET /v5/indexer/status`

No parameters. Result: `is_running`, `is_crawling`, `chain_id`, `vpr_id`, `last_processed_height`, `last_processed_time`, `node_latest_height`, `catching_up`, `block_interval_ms`, `earliest_proxy_height`, `history_complete`, `material_from_height`, `segments`, `vpr_whitelist`, `ecs_whitelist`, `ecs_whitelist_from_height`, `stopped_at`, `stopped_reason` and `last_error`. The same health state is in `X-Indexer-Status` and `X-Crawling-*` headers. When `is_running` is `false`, other methods answer 503.

## Get Version

`GET /v5/indexer/version`

No parameters. Result: `app_version` (the release, `5.y.z`), `spec_version` and `environment.network` (`chain_id`, `app_name`, `node_version`, `cosmos_sdk_version`).

## Get Indexer Snapshot

Everything linked to one service entry or identifier, in one call.

`GET /v5/indexer/snapshot`

| Parameter | Type | Meaning |
|---|---|---|
| `vs_id` | string | Entry. Give exactly one of `vs_id` and `vid` |
| `vid` | string | Identifier, current or former |
| `include_deleted` | boolean | Include deleted entries |

Result: `matches`, `vs_ids`, `verifiable_services`, `corporations`, `ecosystems`, `credential_schemas`, `accreditations`, `participations` and `count`. Digests and exchange records are not included. Errors: 400 for both or neither, 404 when nothing matches.

```bash
curl "$INDEXER/v5/indexer/snapshot?vid=did:web:zenith.example.com"
```

## List Changes

All changes of one block, and the next block that has some.

`GET /v5/indexer/changes`

| Parameter | Type | Meaning |
|---|---|---|
| `limit`, `min_id`, `max_id` | | [Pagination](./index.md#pagination). Order is always ascending; `sort` is refused |

Result: `block_height`, `next_change_at` and `activity`. Set `At-Block-Height` to choose the block.

## List Indexer Events

Replay events after a point, with the same filters as the subscription.

`GET /v5/indexer/events` or `POST /v5/indexer/events` (same names in a JSON body, lists as arrays; use it when the query string exceeds 8,192 bytes)

| Parameter | Type | Meaning |
|---|---|---|
| `vs_ids` | string | Comma-separated entry ids |
| `vids` | string | Comma-separated identifiers |
| `vs_accounts` | string | Comma-separated VS accounts, up to 10,000 |
| `corporation_id` | string | Events of its entries and its acts |
| `corporation_ids` | string | Up to 64 |
| `exchange_ids` | string | Comma-separated exchange ids |
| `accounts` | string | Comma-separated accounts, up to 64 |
| `network` | boolean | Add network-wide events (rates, epochs, council, validators, parameters) |
| `after_block_height` | string | Only later blocks |
| `after_id` | string | Only later ids |
| `limit` | number | 1 to 1024, default 100 |

Entry filters (`vs_ids`, `vids`, `vs_accounts`) are combined as a union, and so are the corporation filters. When both kinds are present, an event must match both. `exchange_ids`, `accounts` and `network` add events. An empty list matches nothing. No filter returns everything.

Result: `events`, `count`, `after_block_height`, `next_after_id`, `last_processed_height` and `block_height`. A page shorter than `limit` has reached the last block. Errors: 400 for a malformed or too long list, or a bad `limit`.

## Get Entity History

The history of entries that have no history method of their own, such as a delegate authorization or a sponsorship.

`GET /v5/indexer/history`

| Parameter | Type | Meaning |
|---|---|---|
| `entity_type` | enum | Required |
| `entity_key` | string | Required: the key, for example `<corporation_id>/<delegate>` |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination) |

`entity_type` values served here: `GOVERNANCE_FRAMEWORK_VERSION`, `GOVERNANCE_FRAMEWORK_DOCUMENT`, `ECOSYSTEM_ACCEPTANCE`, `ECOSYSTEM_BAR`, `DIGEST`, `EXCHANGE_RECORD`, `DELEGATE_AUTHORIZATION`, `FEE_GRANT`, `SPONSORSHIP`, `SPONSOR_FAILURE`, `EXCHANGE_RATE_AUTHORIZATION`, `EPOCH`, `MODULE_PARAMS`, `NETWORK_GOVERNANCE`, `GROUP`, `GROUP_PROPOSAL`, `VALIDATOR`. Others have their own method and get 400 here. Errors: 404 when the key has no item.

## Get Network Parameters

Every module's parameters in one call.

`GET /v5/indexer/params`

Result: `params`, grouped as `corporation`, `ecosystem`, `credential_schema`, `accreditation`, `trust_deposit`, `distribution`, `native_denom`, `exchange_rate`, `delegation`, `digests`, `verifiable_service`, `network_fees`, `network_governance` and `governance_framework`.

## Get Transaction

Did a transaction you broadcast succeed?

`GET /v5/indexer/tx/{tx_hash}`

| Parameter | Type | Meaning |
|---|---|---|
| `tx_hash` (path) | string | 64 hexadecimal characters |

Result: `tx_hash`, `status` (`EXECUTED`, `FAILED`, `UNKNOWN`), `height`, `time`, `code`, `codespace`, `log`, `activity` and `proposal_executions` (a proposal can fail while its transaction succeeds, so check it). `UNKNOWN` is HTTP 200: ask again after the block you expect. Errors: 400 for a bad hash.

```bash
curl "$INDEXER/v5/indexer/tx/$TX_HASH"
```
