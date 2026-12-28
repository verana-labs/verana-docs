---
title: Trust deposit methods
description: "Indexer v5 methods for trust deposits, participation deposits, ecosystem bars, epochs, gas price, mints and sanctions."
---

# Trust deposit methods

:::info Unreleased
This page follows the [indexer v5 specification](https://github.com/verana-labs/verana-spec/tree/main/v5) with its open update, [verana-spec #165](https://github.com/verana-labs/verana-spec/pull/165). No v5 indexer release and no public v5 network exist yet.
:::

A corporation has one trust deposit, never deleted, and one participation trust deposit for each participation (a service, a schema and a role). The chain deletes an empty participation deposit without any event; the indexer detects it. Balances are in trust units (TU). The fiat value at a time is `tu` times the peg value at that time. See the [conventions](./index.md).

`repay_amount` on a deposit with a debt is what the repayment would debit at the response block. It is `null` with no debt, on a deleted deposit, or when the price is not available.

## Get Trust Deposit

`GET /v5/trust-deposit/get/{corporation_id}`

| Parameter | Type | Meaning |
|---|---|---|
| `corporation_id` (path) | uint64 | The corporation |

Result: `trust_deposit`, the [trust deposit summary](./index.md#shared-objects) plus `last_slashed`, `last_slashed_height`, `last_repaid`, `last_repaid_height`, `participations`, `barred_participations`, `ecosystem_bars` and `repay_amount`. These are network sanctions; ecosystem slashes are on the participations. Errors: 404 when the corporation never minted, was never slashed or excluded.

```bash
curl -H 'At-Block-Height: 12001' "$INDEXER/v5/trust-deposit/get/3"
```

## Get Trust Deposit Params

`GET /v5/trust-deposit/params`

Result: `params` (`trust_deposit_rate`, `main_fiat_currency`, `tu_peg_value_genesis`, `tu_decay_rate`, `epoch_length`, `vua_reward_rate`, `vna_total_supply`, `network_gas_price`, `max_gas_per_msg_type`) and `pending_tu_decay_rate`.

## Get Trust Deposit History

`GET /v5/trust-deposit/history/{corporation_id}`

| Parameter | Type | Meaning |
|---|---|---|
| `corporation_id` (path) | uint64 | The corporation |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination) |

Result: the [history envelope](./index.md#history-items): mints, slashes, repayments and exclusions. The decline of the peg value at each epoch adds no item. Errors: 404 when there is no deposit.

## Get Participation Trust Deposit

One participation, live or deleted.

`GET /v5/trust-deposit/participation`

| Parameter | Type | Meaning |
|---|---|---|
| `vs_id` | uint64 | Required: service entry |
| `schema_id` | uint64 | Required |
| `role` | enum | Required: `AccreditationRole` name |
| `for_corporation_id` | uint64 | Adds `available_actions` and `unavailable_actions` |

Result: `participation_trust_deposit` and `tu_peg_value`. The deposit is the [participation summary](./index.md#shared-objects) plus `id`, `vid`, `last_slashed`, `last_slashed_height`, `last_repaid`, `last_repaid_height`, `slashed_tu`, `slashed_fiat`, `repaid_tu`, `repaid_fiat`, `corporation_barred`, `ecosystem_barred` and `repay_amount`.

The actions are `MSG_TYPE_REPAY_SLASH` for the owner, and `MSG_TYPE_SLASH_PARTICIPATION_TRUST_DEPOSIT` and `MSG_TYPE_SET_PARTICIPATION_EXCLUSION` for the ecosystem controller.

Errors: 400 for a missing key parameter, 404 when the participation never had a deposit. An absent deposit means neither barred nor excluded.

## List Participation Trust Deposits

Participations without an accreditation are listed here too.

`GET /v5/trust-deposit/participations`

| Parameter | Type | Meaning |
|---|---|---|
| `corporation_id`, `vs_id` | uint64 | Owner or service entry |
| `vid` | string | Current identifier |
| `schema_id`, `ecosystem_id` | uint64 | Schema or ecosystem |
| `role` | enum | Role |
| `barred`, `excluded` | boolean | Sanction state |
| `has_accreditations` | boolean | With or without entries |
| `min_tu`, `max_tu` | decimal | Bounds on `tu` |
| `include_deleted` | boolean | Default `false` |
| `for_corporation_id` | uint64 | Adds actions to each deposit |
| `trust_data`, `trust_sections`, `trust_service_types` | | [Trust results](./index.md#trust-results) |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination) |

Result: `participation_trust_deposits`, with `tu_peg_value` once at the top. Errors: 400 for a bad filter.

## Get Participation Trust Deposit History

`GET /v5/trust-deposit/participation-history`

| Parameter | Type | Meaning |
|---|---|---|
| `vs_id` | uint64 | Required |
| `schema_id` | uint64 | Required |
| `role` | enum | Required |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination) |

Result: the [history envelope](./index.md#history-items) with `entity_key` `<vs_id>/<schema_id>/<role>`. Errors: 400 for a missing key parameter, 404 when there never was a deposit.

## Get Ecosystem Bar

The barred participations of a corporation in an ecosystem. They refuse the corporation's acts there.

`GET /v5/trust-deposit/bar`

| Parameter | Type | Meaning |
|---|---|---|
| `ecosystem_id` | uint64 | Required |
| `corporation_id` | uint64 | Required |
| `expand` | enum | `participations` returns each participation's summary |

Result: `ecosystem_bar` with `id`, `ecosystem_id`, `corporation_id`, `participations` and the deleted-entry fields. Errors: 404 when the corporation was never barred there.

## List Ecosystem Bars

`GET /v5/trust-deposit/bars`

| Parameter | Type | Meaning |
|---|---|---|
| `ecosystem_id`, `corporation_id` | uint64 | Give at least one |
| `include_deleted` | boolean | Include cleared bars |
| `expand` | enum | `participations` |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination) |

Result: `ecosystem_bars`. Errors: 400 when neither filter is given.

## Get Network Gas Price

The one gas price of the network for the current epoch. Use it to set your fee.

`GET /v5/trust-deposit/gas-price`

Result: `network_gas_price` (fiat minor units per gas), `network_gas_price_native` (`uvna` per gas), `epoch`, `epoch_ends` and `max_gas_per_msg_type` (gas caps of fee-granted transactions).

```bash
curl "$INDEXER/v5/trust-deposit/gas-price"
```

## List Epochs

One row per closed epoch.

`GET /v5/trust-deposit/epochs`

| Parameter | Type | Meaning |
|---|---|---|
| `payout_status` | enum | `PAID`, `SKIPPED`, `FAILED` |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination), keyed on `epoch` |

Result: `epoch_origin`, `epoch_length` and `epochs`, each with `epoch`, `starts`, `ends`, `closed_height`, `closed_at`, `tu_peg_value`, `tu_decay_rate`, `applied_tu_decay_rate`, `network_gas_price_native` (price of the next epoch), `network_gas_price_native_target`, `network_gas_price_error`, `payout_status` and `payout_error`. Errors: 400 for a bad value.

## Get TU Peg Value

The value of one trust unit at a time.

`GET /v5/trust-deposit/tu-peg-value`

| Parameter | Type | Meaning |
|---|---|---|
| `at` | timestamp | Between genesis and the response block. Default: the response block |

Result: `at`, `tu_peg_value`, `last_closed_epoch`, `updated_height`, `updated_at`, `next_tu_peg_value` and `next_epoch_ends`. Errors: 400 for an `at` out of range.

## List Mints

Each mint of trust units.

`GET /v5/trust-deposit/mints`

| Parameter | Type | Meaning |
|---|---|---|
| `corporation_id`, `vs_id`, `schema_id`, `ecosystem_id` | uint64 | Filters |
| `role` | enum | Role |
| `tx_hash` | string | Transaction |
| `exchange_id` | string | Mints of this exchange record |
| `min_time`, `max_time` | timestamp | Block time range |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination) |

Result: `mints`, each with `id`, `height`, `time`, `tx_hash`, `msg_index`, `msg`, `corporation_id`, `vs_id`, `vid`, `schema_id`, `ecosystem_id`, `role`, `amount`, `minted_tu`, `minted_fiat`, `tu_peg_value`, `exchange_id` and `accreditation_id`. Errors: 400 for a bad filter.

## List Sanctions

Slashes, exclusions and repayments, network wide.

`GET /v5/trust-deposit/sanctions`

| Parameter | Type | Meaning |
|---|---|---|
| `kind` | enum | `ECOSYSTEM_SLASH`, `PARTICIPATION_EXCLUSION`, `NETWORK_SLASH`, `CORPORATION_EXCLUSION`, `REPAYMENT` |
| `corporation_id`, `ecosystem_id` | uint64 | Filters |
| `min_time`, `max_time` | timestamp | Block time range |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination) |

Result: `sanctions`, each with who acted (`acting_corporation_id`, `null` for the council), who is concerned, `percent`, `exclude`, `excluded`, `tu_amount`, `slashed_fiat`, `debt_tu`, `debt_fiat`, `repay_amount`, `funding_account` and `bar_change`. Errors: 400 for a bad filter.
