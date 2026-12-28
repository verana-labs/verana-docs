---
title: Credential schema methods
description: "Indexer v5 methods for credential schemas and their JSON Schemas."
---

# Credential schema methods

:::info Unreleased
This page follows the [indexer v5 specification](https://github.com/verana-labs/verana-spec/tree/main/v5) with its open update, [verana-spec #165](https://github.com/verana-labs/verana-spec/pull/165). No v5 indexer release and no public v5 network exist yet.
:::

A schema belongs to one ecosystem. Its declarations (`subject_kind`, `presentation_mode`, `credential_format`, `credential_anchoring`, `digest_algorithm`) never change. Its validity periods and verifier schema list can change. Schemas are never deleted.

## The schema object

`id`, `ecosystem_id`, `created`, `modified`, `archived`, `archived_at`, `json_schema`, `json_schema_id` (`vpr:verana:<vpr id>:cs:<id>`), `title`, `description`, `json_schema_digest_sri`, `ecs_kind` (`SERVICE`, `ORGANIZATION`, `PERSONA`, `USER_AGENT`, `BADGE` for an essential schema, else `null`), the five `*_accreditation_validity_period` values in days, `presentation_validity_period`, `issuer_onboarding_mode`, `verifier_onboarding_mode`, `holder_onboarding_mode`, `verifier_credential_schema_ids`, `subject_kind`, `presentation_mode`, `credential_format`, `credential_anchoring`, `digest_algorithm`, `pricing_asset_type`, `pricing_asset`, `root_accreditation_ids`, `active_root_accreditation_id` and the [counters](./index.md#standard-list-filters).

## Get Credential Schema

`GET /v5/credential-schema/get/{id}`

| Parameter | Type | Meaning |
|---|---|---|
| `id` (path) | uint64 | Schema id |

Result: `schema`. Errors: 404 when the id does not exist.

## List Credential Schemas

The chain has no list of schemas; this is the only one.

`GET /v5/credential-schema/list`

| Parameter | Type | Meaning |
|---|---|---|
| `ecosystem_id` | uint64 | Owning ecosystem |
| `archived` | boolean | Archived only, or not archived only |
| `issuer_onboarding_mode`, `verifier_onboarding_mode`, `holder_onboarding_mode` | enum | Onboarding mode |
| `subject_kind`, `presentation_mode`, `credential_format`, `credential_anchoring` | enum | Declaration |
| `verifier_credential_schema_id` | uint64 | Schemas that list this one for verifiers |
| `participant_corporation_id` | uint64 | Schemas where this corporation takes part |
| `json_schema_digest_sri` | string | Exact digest, percent-encoded |
| `ecs_kind` | enum | Essential schema kind |
| `modified_after` | timestamp | Changed after this time |
| [Standard list filters](./index.md#standard-list-filters) | | |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination) |

Result: `schemas`. Errors: 400 on an unknown enum name.

## Get JSON Schema

The stored JSON Schema document. Use it to resolve a `vpr:verana:…:cs:<id>` reference.

`GET /v5/credential-schema/js/{id}`

| Parameter | Type | Meaning |
|---|---|---|
| `id` (path) | uint64 | Schema id |

Result: the document byte for byte, as `application/schema+json`, with no envelope. Errors: 404 when the id does not exist.

## Get Credential Schema Params

`GET /v5/credential-schema/params`

Result: `params` with `credential_schema_schema_max_size`, `credential_schema_creation_fee`, `credential_schema_presentation_validity_period_max_days` and the five `credential_schema_*_accreditation_validity_period_max_days`.

## Get Credential Schema History

Creation, changes of periods and verifier list, archiving and changes of root entries.

`GET /v5/credential-schema/history/{id}`

| Parameter | Type | Meaning |
|---|---|---|
| `id` (path) | uint64 | Schema id |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination) |

Result: the [history envelope](./index.md#history-items). Errors: 404 when the id does not exist.
