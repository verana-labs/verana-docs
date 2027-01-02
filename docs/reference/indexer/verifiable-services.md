---
title: Verifiable service methods
description: "Indexer v5 methods for verifiable service entries, identifier history and VS account checks."
---

# Verifiable service methods

:::info Pre-release
This page follows the [indexer v5 specification](https://github.com/verana-labs/verana-spec/tree/main/v5). No stable v5 indexer release and no public v5 network exist yet.
:::

A verifiable service entry registers one identifier (`vid`, today a DID) for one corporation. The owner never changes. The chain stores only the current and the reserved identifier. The indexer keeps every former one. See the [conventions](./index.md) for encodings, paging, historical reads and errors.

## The VerifiableService object

`id`, `corporation_id`, `vid`, `reserved_vid`, `vs_account`, `msg_types`, `period`, `spend_limit`, `fee_spend_limit`, `created`, `modified`, `creation_fee`, `corporation_identifier`, `ecosystem_ids`, `former_vids` (identifiers still in their transition window), `roles` (its participations), `budget` and `fee_allowance` (the operation budget and fee grant of the VS account), `issued`, `verified`, `resolved_names` and, on request, `trust_data`.

## Get Verifiable Service

One entry by id, or by identifier.

`GET /v5/verifiable-service/get/{id}` or `GET /v5/verifiable-service/get?vid=`

| Parameter | Type | Meaning |
|---|---|---|
| `id` (path) | uint64 | Entry id. Give exactly one of `id` and `vid` |
| `vid` | string | Identifier, compared exactly |
| `trust_data`, `trust_sections`, `trust_service_types` | | [Trust results](./index.md#trust-results) |

By id you get `verifiable_service`. By `vid` you get `verifiable_service` (the current holder, or `null`) and `former_holders` (entries that held the string and are still in their transition window). Holding a string as `reserved_vid` adds no match: that entry is returned only as a former holder whose window is open.

Errors: 400 when you give both or neither of `id` and `vid`, or `id` is `0`. 404 when nothing matches.

```bash
curl -H 'At-Block-Height: 12001' \
  "$INDEXER/v5/verifiable-service/get?vid=did%3Aweb%3Azenith-repairs.example.com"
```

```json
{
  "verifiable_service": null,
  "former_holders": [
    {
      "vs_id": "7",
      "vid": "did:web:zenith-repairs.example.com",
      "current_vid": "did:web:zenith.example.com",
      "match": "FORMER",
      "transition_until": "2027-03-01T13:53:20Z"
    }
  ],
  "block_height": "12001"
}
```

The response above is shortened.

## List Verifiable Services

A filtered list of entries.

`GET /v5/verifiable-service/list`

| Parameter | Type | Meaning |
|---|---|---|
| `corporation_id` | uint64 | Owner |
| `vs_account` | string | Entries with this VS account |
| `vid` | string | Current identifier, exact |
| `include_former` | boolean | With `vid`: also former holders still in their window |
| `vid_prefix` | string | Identifier prefix, for search only |
| `msg_type` | enum | Entries whose VS account may run this message |
| `schema_id` | uint64 | With a participation or accreditation under this schema |
| `ecosystem_id` | uint64 | The same for an ecosystem, or its own identifier entry |
| `has_accreditations` | boolean | With or without a live accreditation |
| `q` | string | Search the resolved names and identifier |
| `trusted` | boolean | Filter on the trust result |
| `modified_after` | timestamp | Changed after this time |
| `trust_data`, `trust_sections`, `trust_service_types` | | [Trust results](./index.md#trust-results) |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination) |

Result: `verifiable_services`. Errors: 400 on an unknown `msg_type`, or `include_former` without `vid`.

## Get Verifiable Service History

The activity of one entry, newest first. Budget debits and cycle resets are not part of it.

`GET /v5/verifiable-service/history/{id}`

| Parameter | Type | Meaning |
|---|---|---|
| `id` (path) | uint64 | Entry id |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination) |

Result: the [history envelope](./index.md#history-items) with `entity_type` `VERIFIABLE_SERVICE`. A `trigger_resolver` item has empty `changes`: it tells you the DID material changed off chain. Errors: 404 when the entry does not exist.

## Get Verifiable Service Params

The module parameters in force.

`GET /v5/verifiable-service/params`

Result: `params` with `vs_creation_fee` (fiat minor units), `vid_rotation_max_transition` (duration), `vs_max_published_credentials` and `vs_max_document_size` (bytes). The last two are `null` while the node has no such parameter.

## Get Identifier History

Every entry that held an identifier as its `vid`, or every identifier that was the `vid` of an entry, with its windows. Reserving an identifier does not count.

`GET /v5/verifiable-service/identifier-history`

| Parameter | Type | Meaning |
|---|---|---|
| `vid` | string | An identifier. Give exactly one of `vid` and `vs_id` |
| `vs_id` | uint64 | An entry |

Result: `rows`, oldest first and not paged. Each has `vid`, `vs_id`, `corporation_id`, `acquired_at`, `acquired_height`, `replaced_at`, `replaced_height`, `transition_until`, `current` and `window_open`. Errors: 400 for both or neither parameter, 404 when no row matches.

```bash
curl "$INDEXER/v5/verifiable-service/identifier-history?vs_id=7"
```

## Check VS Account Message

Would a message signed by the VS account of an entry pass the chain's checks, and what would it debit? Ask before you send it. The answer is advice: your transaction runs at a later block.

`GET /v5/verifiable-service/check`

| Parameter | Type | Meaning |
|---|---|---|
| `vs_id` | uint64 | Entry whose VS account signs. Required |
| `msg_type` | enum | Required. `MSG_TYPE_RECORD_CREDENTIAL_ISSUANCE`, `MSG_TYPE_RECORD_CREDENTIAL_PRESENTATION`, `MSG_TYPE_VALIDATE_ONBOARDING`, `MSG_TYPE_STORE_DIGEST`, `MSG_TYPE_REVOKE_DIGEST` or `MSG_TYPE_TRIGGER_RESOLVER` |
| `schema_id` | uint64 | Issuance and presentation: the schema |
| `issuer_accreditation_id` | uint64 | Issuance, presentation: the issuer entry. Give it or `issuer_vs_id` |
| `issuer_vs_id` | uint64 | The issuer's service entry, without an accreditation |
| `verifier_accreditation_id` | uint64 | Presentation: the verifier entry. Give it or `verifier_vs_id` |
| `verifier_vs_id` | uint64 | The verifier's service entry, without an accreditation |
| `vua_issuer_accreditation_id` | uint64 | Entry that receives the user agent reward |
| `credential_digest` | string | Issuance: the digest, base64 |
| `anchored` | boolean | Presentation: the message carries a presentation digest. Default `false` |
| `id` | uint64 | Validation: the applicant entry. Trigger: the entry to resolve again |
| `digest` | string | Revoke and Store: the digest, base64. Required for Revoke. For Store it tells whether the message creates an entry and pays the creation fee |
| `accreditation_id` | uint64 | Revoke: the entry in whose context the VS account acts |
| `gas_limit` | uint64 | Without it, the network fee is not checked |
| `fee_granted` | boolean | The transaction names the corporation as fee granter. Default `false` |

Result:

| Field | Meaning |
|---|---|
| `allowed` | `false` when `reasons` is not empty, `null` when something could not be checked, else `true` |
| `reasons`, `unevaluated` | Failed checks, and checks that could not run |
| `transaction_required` | Whether the exchange needs a transaction at all |
| `fees` | Issuance and presentation: `trust_fees` (the smallest `max_trust_fees` that passes), `pricing_asset_type`, `pricing_asset`, `debit`. Store: `debit` only. `null` for the other messages, and when the beneficiaries cannot be determined |
| `network_fee` | Required fee in `uvna`, when you give `gas_limit` |
| `funding_account`, `fee_payer` | Who pays, with balance |
| `budget`, `fee_allowance` | State of the VS account's limits |

Reason codes: `WRONG_STATE`, `NGF_BLOCKED`, `EGF_REQUIRED`, `BARRED_IN_ECOSYSTEM`, `PARTICIPATION_BARRED`, `CORPORATION_BARRED`, `VALIDATOR_NOT_ACTIVE`, `COUNTERPARTY_BARRED`, `NO_ACCREDITATION`, `VS_ACCOUNT_NOT_AUTHORIZED`, `BUDGET_EXCEEDED`, `FEE_ALLOWANCE_EXHAUSTED`, `GAS_LIMIT_EXCEEDED`, `FEE_PAYER_INSUFFICIENT_FUNDS`, `INSUFFICIENT_FUNDS`, `NO_EXCHANGE_RATE`, `PRESENTATION_DIGEST_REQUIRED`, `REFERENCE_MISMATCH`, `DIGEST_NOT_FOUND`.

For Store, `debit` is the creation fee of a digest stored directly, in `uvna`. It is `[]` when the fee is 0, or when the `digest` you give already has a live entry. It is `null` when you give no `digest` and the fee is above 0, or when no exchange rate applies. So `BUDGET_EXCEEDED`, `INSUFFICIENT_FUNDS` and `NO_EXCHANGE_RATE` can apply to Store too.

The method does not check the message's own values, such as the form of the exchange id or date fields.

Errors: 400 for a wrong, missing or extra parameter, or a reference to another entry than `vs_id`. 404 when `vs_id`, `schema_id` or a required `id` names no live entry.

```bash
curl "$INDEXER/v5/verifiable-service/check?vs_id=7&msg_type=MSG_TYPE_STORE_DIGEST"
```

```json
{ "allowed": false, "reasons": ["VS_ACCOUNT_NOT_AUTHORIZED"], "unevaluated": [], "transaction_required": true }
```

The response above is shortened.
