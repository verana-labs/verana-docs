---
title: Delegation methods
description: "Indexer v5 methods for delegate authorizations, fee grants, sponsorships, sponsor failures and fee payments."
---

# Delegation methods

:::info Unreleased
This page follows the [indexer v5 specification](https://github.com/verana-labs/verana-spec/tree/main/v5) with its open update, [verana-spec #165](https://github.com/verana-labs/verana-spec/pull/165). No v5 indexer release and no public v5 network exist yet.
:::

Three entries let one account or corporation act or pay for another. A delegate authorization lets an account sign some messages for a corporation. A fee grant lets a corporation pay an account's network fees. A sponsorship lets a sponsor corporation pay another corporation's fund movements. The VS account and its limits are part of the [verifiable service entry](./verifiable-services.md).

Running balances (`remaining_spend`, cycle ends, allowances) are read from the node at the response block.

## List Delegate Authorizations

By granting corporation or by delegate. By delegate answers "which corporations can this account act for?".

`GET /v5/delegation/delegate-authorizations`

| Parameter | Type | Meaning |
|---|---|---|
| `corporation_id` | uint64 | Granting corporation |
| `delegate` | string | Delegate account |
| `msg_type` | enum | Entries covering this message type |
| `only_active` | boolean | Live and not expired |
| `cgf_accepted` | boolean | Delegate accepted the corporation's framework |
| `include_deleted` | boolean | Include revoked and replaced entries |
| `modified_after` | timestamp | Changed after this time |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination) |

Result: `delegate_authorizations`. Errors: 400 for a bad account or `msg_type`.

```bash
curl "$INDEXER/v5/delegation/delegate-authorizations?delegate=$ACCOUNT&only_active=true"
```

## Get Delegate Authorization

`GET /v5/delegation/delegate-authorization`

| Parameter | Type | Meaning |
|---|---|---|
| `corporation_id` | uint64 | Required |
| `delegate` | string | Required |

Result: `delegate_authorization`: `id`, `corporation_id`, `delegate`, `msg_types`, `spend_limit`, `remaining_spend`, `expiration`, `period`, `available_spend` (what the next message can consume), `accepted_cgf_version`, `cgf_accepted`, `delegate_status` (`EXPIRED`, `USABLE`, `ACCEPTANCE_DUE`, `ACCEPTANCE_REQUIRED`), `fee_grant`, `expired`, `granted_at`, `granted_height` and the deleted-entry fields. Errors: 400 for a missing parameter, 404 when there is none.

## List Fee Grants

Before you broadcast, this answers whether the signer can name the corporation as fee `granter`: pass `grantor_corporation_id`, `grantee`, `msg_type` and `only_active=true`.

`GET /v5/delegation/fee-grants`

| Parameter | Type | Meaning |
|---|---|---|
| `kind` | enum | `DELEGATE`, `VS_ACCOUNT`, `SPONSORSHIP` |
| `grantor_corporation_id` | uint64 | Paying corporation |
| `grantee` | string | Account whose fees are paid |
| `vs_id` | uint64 | `VS_ACCOUNT` grants this entry contributes to |
| `msg_type` | enum | Grants covering this message type |
| `allowance_present` | boolean | An allowance exists on chain |
| `only_active` | boolean | Live, not expired, allowance present |
| `include_deleted` | boolean | Include revoked and replaced grants |
| `modified_after` | timestamp | Changed after this time |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination) |

Result: `fee_grants`, each with `id`, `kind`, `grantor_corporation_id`, `grantee`, `granter` (the account to put in the fee), `msg_types`, `allowed_msg_type_urls`, `spend_limit`, `expiration`, `period`, `vs_ids`, `sponsored_corporation_id`, `allowance_present`, `allowance`, `available_fee_spend`, `expired`, `granted_at`, `granted_height` and the deleted-entry fields. Errors: 400 for an unknown `kind` or `msg_type`, or a bad `grantee`.

## Get Sponsorship

`GET /v5/delegation/sponsorship`

| Parameter | Type | Meaning |
|---|---|---|
| `sponsor_corporation_id` | uint64 | Required |
| `sponsored_corporation_id` | uint64 | Required |

Result: `sponsorship`: the two ids, `msg_types` (empty means every paying message), `spend_limit`, `remaining_spend`, `available_spend`, `expiration`, `period`, `covers_fees`, `fee_spend_limit`, `created`, `elected` (the sponsored corporation chose this sponsor), `active` (elected, live and not expired), `expired`, `fee_allowance_present`, `last_raised_at`, `last_raised_height` and the deleted-entry fields. Errors: 400 for a missing parameter, 404 when there is none.

## List Sponsorships

By sponsor or by sponsored corporation, elected or not.

`GET /v5/delegation/sponsorships`

| Parameter | Type | Meaning |
|---|---|---|
| `sponsor_corporation_id`, `sponsored_corporation_id` | uint64 | Sponsor or sponsored |
| `active`, `elected`, `covers_fees` | boolean | State filters |
| `include_deleted` | boolean | Include revoked sponsorships |
| `modified_after` | timestamp | Changed after this time |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination) |

Result: `sponsorships`.

## List Sponsor Failures

Messages of a sponsored corporation that its active sponsor did not cover, so the corporation paid itself.

`GET /v5/delegation/sponsor-failures`

| Parameter | Type | Meaning |
|---|---|---|
| `sponsor_corporation_id`, `sponsored_corporation_id` | uint64 | Sponsor or sponsored |
| `msg_type` | enum | Paying message |
| `min_time`, `max_time` | timestamp | Block time range |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination) |

Result: `sponsor_failures`, each with `id`, the two ids, `msg_type`, `totals`, `origin`, `height`, `time`, `tx_hash`, `msg_index`, `proposal_id`, `msg` and `msg_type_url`.

## List Fee Payments

Network fees of transactions that named a fee granter. The chain keeps no fee ledger.

`GET /v5/delegation/fee-payments`

| Parameter | Type | Meaning |
|---|---|---|
| `fee_payer` | string | Account that paid |
| `payer_corporation_id`, `granter_corporation_id`, `sponsor_corporation_id` | uint64 | Corporations |
| `grantee` | string | Account whose fee was granted |
| `min_time`, `max_time` | timestamp | Block time range |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination) |

Result: `fee_payments`, each with `id`, `height`, `time`, `tx_hash`, `fee`, `fee_payer`, `payer_corporation_id`, `fee_granter`, `granter_corporation_id`, `sponsor_corporation_id`, `sponsor_paid`, `grantee` and `failed` (a failed transaction still paid its fee). Errors: 400 for a bad account.
