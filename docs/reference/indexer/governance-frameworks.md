---
title: Governance framework methods
description: "Indexer v5 methods for governance framework versions and acceptances."
---

# Governance framework methods

:::info Pre-release
This page follows the [indexer v5 specification](https://github.com/verana-labs/verana-spec/tree/main/v5). No stable v5 indexer release and no public v5 network exist yet.
:::

A governance framework version belongs to an ecosystem (EGF), to a corporation (CGF) or to neither, which makes it a version of the network governance framework (NGF). Versions and documents are never deleted.

## The version object

`id`, `ecosystem_id` and `corporation_id` (`null` when not the owner), `created`, `version`, `active_since` (`null` for a draft), `documents` (`id`, `gfv_id`, `created`, `modified`, `language`, `url`, `digest_sri`, `creation_fee`), `subject` (`ECOSYSTEM`, `CORPORATION`, `NETWORK`), `acceptance_deadline`, `in_force` and `in_force_until`.

The `creation_fee` of a document is the coin paid to add it. It is `null` for a document from genesis, and for the first document of an ecosystem or a corporation, whose fee is in the `creation_fee` of that object.

## Get Governance Framework Version

`GET /v5/governance-framework/get/{id}`

| Parameter | Type | Meaning |
|---|---|---|
| `id` (path) | uint64 | Version id |
| `preferred_language` | string | Return one document: this language, else the owner's language, else the earliest |

Language tags are compared without regard to case. Result: `version`. Errors: 404 when the id does not exist.

## List Governance Framework Versions

The versions of one subject.

`GET /v5/governance-framework/list`

| Parameter | Type | Meaning |
|---|---|---|
| `ecosystem_id` | uint64 | EGF versions. Give exactly one of this, `corporation_id` and `network=true` |
| `corporation_id` | uint64 | CGF versions |
| `network` | boolean | NGF versions |
| `active_only` | boolean | Only the version in force |
| `preferred_language` | string | As above |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination) |

Result: `versions`. Errors: 400 unless exactly one subject is given. 404 when the ecosystem or corporation does not exist.

## Get Ecosystem Acceptance

The last EGF version a corporation accepted for an ecosystem.

`GET /v5/governance-framework/acceptance`

| Parameter | Type | Meaning |
|---|---|---|
| `ecosystem_id` | uint64 | Required |
| `corporation_id` | uint64 | Required |

Result: `acceptance` with `ecosystem_id`, `corporation_id`, `version`, `accepted`, `version_in_force`, `current` and `in_grace`. Errors: 404 when there is none. The controller of an ecosystem accepts nothing: use Check Acceptance.

## List Acceptances

Acceptances as current state or history, or the parties that have not accepted yet.

`GET /v5/governance-framework/acceptances`

| Parameter | Type | Meaning |
|---|---|---|
| `kind` | enum | Required. `ECOSYSTEM`, `NETWORK` or `CORPORATION` (a corporation's framework, accepted by each delegate) |
| `ecosystem_id` | uint64 | `ECOSYSTEM`: give this or `corporation_id` |
| `corporation_id` | uint64 | Accepting corporation, or for `CORPORATION` the corporation whose framework it is |
| `delegate` | string | `CORPORATION`: the delegate. Give this or `corporation_id` |
| `version` | integer | Rows of this version |
| `pending` | boolean | Parties that have not accepted the version in force. Not with `history` or `version`. Needs `ecosystem_id` or `corporation_id` as the kind requires |
| `history` | boolean | One row per acceptance event |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination) |

Result: `acceptances`, each with `id`, `kind`, `ecosystem_id`, `corporation_id`, `delegate`, `version`, `accepted`, `version_in_force`, `current`, `in_grace`, and on history rows `height`, `tx_hash`, `activity_id`. Errors: 400 when `kind` or a key it needs is missing, or `pending` is combined with `history` or `version`.

## Get Governance Framework Params

`GET /v5/governance-framework/params`

Result: `params` (`gf_acceptance_grace_min`, `gf_document_creation_fee`), `council_account`, `network_governance_framework_versions`, `ngf_acceptance_deadline`, `ngf_version` and `vpr_id`.

## Check Acceptance

Could a corporation act in an ecosystem at time t? It had to accept the version in force, or a former one inside the grace period, and not be barred there. Use it for acts that reach no transaction, such as accepting a credential.

`GET /v5/governance-framework/check-acceptance`

| Parameter | Type | Meaning |
|---|---|---|
| `ecosystem_id` | uint64 | Required |
| `corporation_id` | uint64 | Required: the corporation that acts |
| `at` | timestamp | The time t. Default: the response block's time. Not later than it |

Result: `ecosystem_id`, `corporation_id`, `at`, `evaluated_height`, `controller_corporation_id`, `is_controller`, `version_in_force`, `version_in_force_gfv_id`, `active_since`, `acceptance_deadline`, `accepted_version`, `accepted_at`, `accepted`, `in_grace`, `passes`, `barred_in_ecosystem` and `may_act`. The answer is in `may_act`: the controller always may act, others need `passes` and no bar.

It does not check the network framework, the bars of a given entry or any role rule.

Errors: 400 when `at` is in the future or malformed. 404 when the ecosystem or corporation does not exist.

```bash
curl -H 'At-Block-Height: 12001' \
  "$INDEXER/v5/governance-framework/check-acceptance?ecosystem_id=1&corporation_id=4&at=2026-12-01T06:40:10Z"
```
