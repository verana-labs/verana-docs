---
title: Exchange rate methods
description: "Indexer v5 methods for exchange rates, prices and feeder authorizations."
---

# Exchange rate methods

:::info Unreleased
This page follows the [indexer v5 specification](https://github.com/verana-labs/verana-spec/tree/main/v5) with its open update, [verana-spec #165](https://github.com/verana-labs/verana-spec/pull/165). No v5 indexer release and no public v5 network exist yet.
:::

The exchange rate module converts between asset pairs. The council creates and enables rates. Authorized feeders update them. Asset types are `COIN` (a denom) and `FIAT` (an ISO 4217 code, amounts in minor units). A rate and an authorization expire by time.

## Get Exchange Rate

One rate, by id or by pair, with its feeder authorizations.

`GET /v5/exchange-rate/get`

| Parameter | Type | Meaning |
|---|---|---|
| `id` | uint64 | Rate id. Give this or the four pair fields |
| `base_asset_type`, `quote_asset_type` | enum | `COIN` or `FIAT` |
| `base_asset`, `quote_asset` | string | Denom or currency code |
| `state` | boolean | Only if enabled, or only if disabled |
| `expires` | timestamp | Only if it expires later |

Result: `exchange_rate` (`id`, the pair, `rate`, `rate_scale`, `anchor_rate`, `anchor_epoch`, `validity_duration`, `expires`, `state`, `updated`, `last_feeder`, `expired`, `usable`, `created_at`, `created_height`) and `authorizations`. Errors: 400 for both or neither key form, 404 when no rate matches.

```bash
curl "$INDEXER/v5/exchange-rate/get?id=1"
```

## List Exchange Rates

`GET /v5/exchange-rate/list`

| Parameter | Type | Meaning |
|---|---|---|
| `base_asset_type`, `quote_asset_type` | enum | `COIN` or `FIAT` |
| `base_asset`, `quote_asset` | string | Asset |
| `state` | boolean | Enabled or disabled |
| `expires` | timestamp | Expires later than this |
| `usable` | boolean | Enabled and not expired |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination) |

Result: `exchange_rates`, without authorizations.

## Get Price

Convert an amount with the rate in force.

`GET /v5/exchange-rate/price`

| Parameter | Type | Meaning |
|---|---|---|
| `base_asset_type`, `quote_asset_type` | enum | Required |
| `base_asset`, `quote_asset` | string | Required |
| `amount` | string | Required: whole number in base units of the base asset |

Result: `price`, `xr_id`, `rate`, `rate_scale`, `expires`. Errors: 400 for bad input, 404 when the pair has no rate, 410 when the rate is disabled or expired.

```bash
curl "$INDEXER/v5/exchange-rate/price?base_asset_type=FIAT&base_asset=USD&quote_asset_type=COIN&quote_asset=uvna&amount=500"
```

```json
{ "price": "525000000", "xr_id": "1", "rate": "1050000", "rate_scale": 0, "expires": "2027-12-01T16:40:00Z", "block_height": "12001" }
```

## List Exchange Rate Authorizations

`GET /v5/exchange-rate/authorizations`

| Parameter | Type | Meaning |
|---|---|---|
| `xr_id` | uint64 | Rate |
| `feeder` | string | Feeder account |
| `only_active` | boolean | Live and not expired |
| `include_deleted` | boolean | Include revoked and replaced ones |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination) |

Result: `authorizations`, each with `id`, `xr_id`, `feeder`, `expiration`, `min_interval`, `max_deviation_bps`, `expired`, `granted_at`, `granted_height`, `last_update_at`, `last_update_height` and the deleted-entry fields.

## Get Exchange Rate History

`GET /v5/exchange-rate/history/{id}`

| Parameter | Type | Meaning |
|---|---|---|
| `id` (path) | uint64 | Rate id |
| `include_authorizations` | boolean | Add feeder authorization items. Default `false` |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination) |

Result: the [history envelope](./index.md#history-items): creation, updates, state changes, rescales and expiries. Errors: 404 when the rate does not exist.

## Get Exchange Rate Params

`GET /v5/exchange-rate/params`

Result: `params` with `twap_window`.
