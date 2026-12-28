---
title: Council methods
description: "Indexer v5 methods for the council and the validator set."
---

# Council methods

:::info Unreleased
This page follows the [indexer v5 specification](https://github.com/verana-labs/verana-spec/tree/main/v5) with its open update, [verana-spec #165](https://github.com/verana-labs/verana-spec/pull/165). No v5 indexer release and no public v5 network exist yet.
:::

The council is the group of corporations that governs the network. It also seats and unseats validators. Its proposals and votes are in the [group methods](./groups.md) with `council=true`.

## Get Council

`GET /v5/council/get`

| Parameter | Type | Meaning |
|---|---|---|
| `trust_data`, `trust_sections`, `trust_service_types` | | [Trust results](./index.md#trust-results), on each member corporation |

Result: `council` with `authority` (the council account), `group_id`, `members`, `member_corporations` (`corporation_id`, `policy_address`, `weight`, `metadata`, `added_at`, `validator`), `members_without_validator`, `validators_without_seat`, `version`, `total_weight` and `policy`. Errors: 400 for a bad trust parameter.

```bash
curl "$INDEXER/v5/council/get"
```

## List Validators

One row per seat, from seating to the end of unbonding.

`GET /v5/council/validators`

| Parameter | Type | Meaning |
|---|---|---|
| `account` | string | `verana1…` or `veranavaloper1…` |
| `corporation_id` | uint64 | Validator of this corporation |
| `status` | enum | `SEATED`, `UNBONDING`, `UNBONDED` |
| `jailed` | boolean | Jail state |
| `trust_data`, `trust_sections`, `trust_service_types` | | [Trust results](./index.md#trust-results) |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination) |

Result: `validators`, each with `id`, `validator`, `status`, `jailed`, `council_member`, `tokens`, `added_at`, `added_height`, `add_proposal_id`, `removed_at`, `removed_height`, `removal` (`COUNCIL` or `SELF`), `remove_proposal_id`, `unbonded_at` and `unbonded_height`. Errors: 400 for a bad filter.
