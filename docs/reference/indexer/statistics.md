---
title: Statistics methods
description: "Indexer v5 statistics: time buckets, snapshots, counts and rankings."
---

# Statistics methods

:::info Unreleased
This page follows the [indexer v5 specification](https://github.com/verana-labs/verana-spec/tree/main/v5) with its open update, [verana-spec #165](https://github.com/verana-labs/verana-spec/pull/165). No v5 indexer release and no public v5 network exist yet.
:::

The same metrics come in three shapes: a snapshot at one block, a series of time buckets (`HOUR`, `DAY`, `MONTH`, in UTC), and a ranking.

An `entity_type` is `GLOBAL`, `ECOSYSTEM`, `CREDENTIAL_SCHEMA`, `ACCREDITATION`, `CORPORATION` or `VERIFIABLE_SERVICE`. `GLOBAL` takes no id.

## Metrics

`accreditations`, `participations`, `tu`, `fiat_value` (only `GLOBAL` keeps it), `corporations`, `verifiable_services`, `active_ecosystems`, `archived_ecosystems`, `active_schemas`, `archived_schemas`, `issued`, `verified`, `ecosystem_slash_events`, `ecosystem_slashed_tu`, `ecosystem_repaid_tu`, `network_slash_events`, `network_slashed_tu`, `network_repaid_tu`.

Each bucket row has `cumulative_<metric>` and `delta_<metric>`. A bucket exists only when something changed in it. Carry the last cumulative value forward across gaps.

## Get Stats

One bucket, by row id or by its key.

`GET /v5/stats/get`

| Parameter | Type | Meaning |
|---|---|---|
| `id` | string | Row id. Or give the full key below |
| `granularity` | enum | `HOUR`, `DAY`, `MONTH` |
| `timestamp` | timestamp | Bucket start |
| `entity_type` | enum | Scope |
| `entity_id` | string | Required unless `GLOBAL` |

Result: `stats`. Errors: 400 for an incomplete key, 404 when there is no row.

## Get Stats Range

`GET /v5/stats/stats`

| Parameter | Type | Meaning |
|---|---|---|
| `timestamp_from`, `timestamp_until` | timestamp | Required. Start included, end excluded |
| `entity_type` | enum | Required |
| `entity_ids` | string | Comma-separated. Required unless `GLOBAL` |
| `granularity` | enum | Chosen for you when omitted |
| `result_type` | enum | `BUCKETS`, `TOTAL`, `BUCKETS_AND_TOTAL` (default) |

Result: `buckets` and `total` (summed deltas per id, `"global"` for `GLOBAL`). Errors: 400 for a bad range, 404 for an unknown id.

```bash
curl "$INDEXER/v5/stats/stats?entity_type=GLOBAL&timestamp_from=2026-12-01T00:00:00Z&timestamp_until=2026-12-02T00:00:00Z&granularity=DAY"
```

## Count Accreditations

`GET /v5/stats/count-accreditations`

| Parameter | Type | Meaning |
|---|---|---|
| `entity_type` | enum | Required |
| `entity_id` | string | Required unless `GLOBAL` |
| `role` | enum | `ANY` (default) or an `AccreditationRole` name |

Result: `accreditations`. Errors: 400 for an unknown `role`, 404 for an unknown entity.

```bash
curl "$INDEXER/v5/stats/count-accreditations?entity_type=CREDENTIAL_SCHEMA&entity_id=3&role=ISSUER"
```

## Get Stats Snapshot

Every metric of one entity at one block.

`GET /v5/stats/snapshot`

| Parameter | Type | Meaning |
|---|---|---|
| `entity_type` | enum | Default `GLOBAL` |
| `entity_id` | string | Required unless `GLOBAL` |

Result: `entity_type`, `entity_id`, `block_height`, `timestamp`, the accreditation and participation counts per role, and every metric under its bare name. Errors: 404 for an unknown entity.

## List Most Active Entities

`GET /v5/stats/most-active`

| Parameter | Type | Meaning |
|---|---|---|
| `entity_type` | enum | Required: `ECOSYSTEM`, `CREDENTIAL_SCHEMA`, `VERIFIABLE_SERVICE`, `CORPORATION` |
| `timestamp_from`, `timestamp_until` | timestamp | Whole hours. Default: the whole history |
| `limit` | integer | 1 to 100, default 6 |

Result: `entities` (`entity_id`, `issued`, `verified`, `total`), ranked by `issued + verified`; entities at zero are left out. Errors: 400 for bad input, or `sort`, `min_id`, `max_id`, `cursor`.
