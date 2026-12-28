---
title: Ecosystem methods
description: "Indexer v5 methods for ecosystems, their history and their participants."
---

# Ecosystem methods

:::info Unreleased
This page follows the [indexer v5 specification](https://github.com/verana-labs/verana-spec/tree/main/v5) with its open update, [verana-spec #165](https://github.com/verana-labs/verana-spec/pull/165). No v5 indexer release and no public v5 network exist yet.
:::

An ecosystem is identified by a verifiable service entry, `vs_id`. Its controller is the owner of that entry and never changes. The chain has no list of ecosystems. Ecosystems are never deleted.

## The Ecosystem object

`id`, `vs_id`, `vid`, `corporation_id` (controller), `created`, `modified`, `language`, `archived`, `archived_at`, `active_version`, `acceptance_deadline`, `creation_fee`, `ecosystem_vs_history`, `acceptances`, `acceptances_current`, `barred_corporations`, `active_schemas`, `archived_schemas`, the [counters](./index.md#standard-list-filters), `fiat_value`, `participant_corporations`, `versions`, `resolved_names` and, on request, `trust_data`.

## Get Ecosystem

`GET /v5/ecosystem/get/{id}`

| Parameter | Type | Meaning |
|---|---|---|
| `id` (path) | uint64 | Ecosystem id |
| `gf_data` | enum | `NONE`, `ACTIVE_ONLY` (default), `ALL` |
| `preferred_language` | string | One document per version |
| `trust_data`, `trust_sections`, `trust_service_types` | | [Trust results](./index.md#trust-results) |

Result: `ecosystem`. Errors: 404 when the id does not exist.

## List Ecosystems

`GET /v5/ecosystem/list`

| Parameter | Type | Meaning |
|---|---|---|
| `gf_data`, `preferred_language` | | As above. `gf_data` defaults to `NONE` |
| `archived` | boolean | Archived only, or not archived only |
| `corporation_id` | uint64 | Controller |
| `participant_corporation_id` | uint64 | Where this corporation takes part. Control alone does not match |
| `vs_id` | uint64 | Current identifier entry |
| `vid` | string | Current identifier |
| `include_former` | boolean | With `vid`: also through a transition window |
| `modified_after` | timestamp | Changed after this time |
| `min_active_schemas`, `max_active_schemas` | integer | Number of schemas that are not archived |
| [Standard list filters](./index.md#standard-list-filters) | | |
| `q`, `trusted` | | [Trust results](./index.md#trust-results) |
| `trust_data`, `trust_sections`, `trust_service_types` | | [Trust results](./index.md#trust-results) |
| `limit`, `min_id`, `max_id`, `sort`, `cursor` | | [Pagination](./index.md#pagination). `sort` also takes `tu`, paged with `cursor` |

Result: `ecosystems`, and `next_cursor` with a `tu` sort. Errors: 400 for a `cursor` that does not match.

## Get Ecosystem History

The activity of the ecosystem and of its governance framework versions and documents. Acceptances are in [List Acceptances](./governance-frameworks.md#list-acceptances).

`GET /v5/ecosystem/history/{id}`

| Parameter | Type | Meaning |
|---|---|---|
| `id` (path) | uint64 | Ecosystem id |
| `entity_types` | enum[] | Keep only `ECOSYSTEM`, `GOVERNANCE_FRAMEWORK_VERSION`, `GOVERNANCE_FRAMEWORK_DOCUMENT` |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination) |

Result: the [history envelope](./index.md#history-items). Errors: 404 when the id does not exist.

## List Ecosystem Participants

The participants of an ecosystem, one row per corporation: its participations, sanctions and acceptance of the framework. The controller is not listed.

`GET /v5/ecosystem/participants`

| Parameter | Type | Meaning |
|---|---|---|
| `ecosystem_id` | uint64 | Required |
| `schema_id` | uint64 | Under this schema |
| `role` | enum | With this role |
| `barred` | boolean | Barred in the ecosystem or not |
| `excluded` | boolean | With an excluded participation or not |
| `acceptance_pending` | boolean | Has not accepted the version in force |
| `trust_data`, `trust_sections`, `trust_service_types` | | [Trust results](./index.md#trust-results) |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination), keyed on `corporation_id` |

Result: `participants`, each with `corporation_id`, `vs_id`, `vid`, `participations`, `tu`, `fiat_value`, `trust_deposit`, `ecosystem_bar` and `acceptance`. Errors: 400 for a missing `ecosystem_id` or an unknown `role`. 404 when the ecosystem does not exist.
