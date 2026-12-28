---
title: Distribution methods
description: "Indexer v5 methods for distribution parameters and epoch and validator payouts."
---

# Distribution methods

:::info Unreleased
This page follows the [indexer v5 specification](https://github.com/verana-labs/verana-spec/tree/main/v5) with its open update, [verana-spec #165](https://github.com/verana-labs/verana-spec/pull/165). No v5 indexer release and no public v5 network exist yet.
:::

At each epoch boundary the distribution pool pays the validators, the council and the foundation, and burns the rest. The chain has no query for this module, so the indexer is the only reader of its parameters and payouts.

## Get Distribution Params

`GET /v5/distribution/params`

Result: `params` with `validator_node_budget`, `council_budget`, `foundation_budget` (fiat minor units per epoch), `validator_target_uptime`, `validator_min_uptime`, `foundation_account`, `vna_holder_max_yield_rate`, `unbonding_period` and `bonding_enabled`.

## List Epoch Payouts

`GET /v5/distribution/epochs`

| Parameter | Type | Meaning |
|---|---|---|
| `payout_status` | enum | `PAID`, `SKIPPED`, `FAILED` |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination), keyed on `epoch` |

Result: `epochs`, each with `epoch`, `closed_height`, `closed_at`, `payout_status`, `payout_error`, `epoch_blocks`, `council_payout`, `foundation_payout`, `burned`, the three payout error fields, `validators` and `validator_payout_total`. Errors: 400 for a bad value.

## List Validator Payouts

One row per validator per paid epoch.

`GET /v5/distribution/validator-payouts`

| Parameter | Type | Meaning |
|---|---|---|
| `validator` | string | Account (`verana1…`) or operator address (`veranavaloper1…`) |
| `corporation_id` | uint64 | Validator of this corporation |
| `min_epoch`, `max_epoch` | uint64 | Epoch range |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination) |

Result: `validator_payouts`, each with `id`, `epoch`, `height`, `time`, `validator` ([reference](./index.md#shared-objects)), `signed_blocks`, `member_blocks`, `seat_delay_blocks`, `validator_payout` and `payout_error`. Uptime is `signed_blocks / (member_blocks - seat_delay_blocks)`. Errors: 400 for a bad value.
