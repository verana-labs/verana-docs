---
title: Indexer API
description: "The v5 indexer API: base path, versioning, encodings, pagination, historical reads, errors, compatibility and trust results."
---

# Indexer API

:::info Unreleased
These pages follow the [indexer v5 specification](https://github.com/verana-labs/verana-spec/tree/main/v5) with its open update, [verana-spec #165](https://github.com/verana-labs/verana-spec/pull/165). No v5 indexer release and no public v5 network exist yet.
:::

The node keeps current state only. It deletes entries that end, and it does not store exchange records, epoch closings or identifier rotations. The indexer follows every block from genesis and serves that view over REST and WebSocket. In v5, every list of registry data comes from the indexer. Every method is public: none asks for authentication.

For example, to show an issuer's page you need its accreditations, their history and the credentials it recorded. The node can return one entry by its id. The indexer answers all three.

## Base path and versioning

Every path starts with `/v5/`. Path segments are kebab-case, for example `/v5/credential-schema/get/{id}`. A redesign would use a new prefix, `/v5r2`.

`GET /v5/indexer/version` returns `spec_version`, the version of the specification the indexer implements. See [Indexer methods](./indexer-methods.md).

## Method groups

| Group | Paths |
|---|---|
| [Verifiable services](./verifiable-services.md) | `/v5/verifiable-service/*` |
| [Corporations](./corporations.md) | `/v5/corporation/*` |
| [Ecosystems](./ecosystems.md) | `/v5/ecosystem/*` |
| [Governance frameworks](./governance-frameworks.md) | `/v5/governance-framework/*` |
| [Credential schemas](./credential-schemas.md) | `/v5/credential-schema/*` |
| [Accreditations](./accreditations.md) | `/v5/accreditation/*` |
| [Trust deposit](./trust-deposit.md) | `/v5/trust-deposit/*` |
| [Distribution](./distribution.md) | `/v5/distribution/*` |
| [Delegation](./delegation.md) | `/v5/delegation/*` |
| [Digests](./digests.md) | `/v5/digest/*` |
| [Exchange records](./exchange-records.md) | `/v5/exchange-record/*` |
| [Groups](./groups.md) | `/v5/group/*` |
| [Council](./council.md) | `/v5/council/*` |
| [Exchange rates](./exchange-rates.md) | `/v5/exchange-rate/*` |
| [Statistics](./statistics.md) | `/v5/stats/*` |
| [Indexer](./indexer-methods.md) | `/v5/indexer/*` |
| [Verifiable Trust resolver](./verifiable-trust.md) | `/v5/verifiable-trust/*` |
| [TRQP v2](./trqp.md) | `/v5/trqp/v2/*` |

The two WebSocket feeds are described in [Streams](./streams.md).

## Encodings

Values follow the JSON of the node's REST API, so the same value read from both is identical. One exception: an id that is not set, such as `sponsor_corporation_id` with no sponsor, is `null` here, where the node shows `0`.

| Value | Form |
|---|---|
| Ids, amounts, block heights, fees | Decimal strings, for example `"4861"` |
| Versions, validity periods in days, counts | JSON numbers |
| Datetimes | RFC 3339 in UTC with `Z`, for example `2026-04-01T12:00:00Z` |
| Durations | Seconds with an `s`, for example `"86400s"` |
| Coins | `{ "denom": "uvna", "amount": "5000000" }`; a list is an array sorted by denom |
| Decimals (trust units, fiat values, rates) | Strings with exactly 18 fractional digits. Fiat values are in minor units of the main fiat currency |
| Digests | Standard base64. Percent-encode them in a path or query |
| Transaction hashes | Upper-case hexadecimal. Either case is accepted |
| Enums | The names the node returns, for example `ISSUER` or `MSG_TYPE_START_ONBOARDING`. Numeric codes are refused |
| Accounts | Lower-case bech32 |
| Identifiers (DIDs) | Compared as exact, case-sensitive strings |

Field names are snake_case. The [resolver](./verifiable-trust.md) payloads and `trust_data` use camelCase. The [TRQP](./trqp.md) payloads use the upstream ToIP field names.

## Pagination

List and history methods page on `id`.

| Parameter | Meaning |
|---|---|
| `limit` | Items to return, 1 to 1024, default 64, unless the method says otherwise |
| `min_id` | Lowest `id` returned, inclusive |
| `max_id` | Upper bound on `id`, exclusive |
| `sort` | `-id` (default, newest first), `id` or `+id`. Send `+id` as `%2Bid` |

For stable pages, keep the `block_height` of the first page. Then ask for `max_id=<last id of the previous page>` with `At-Block-Height` set to that block.

Some methods also sort by another column, such as `tu`. Ties are ordered by `id`. You cannot combine that sort with `min_id` or `max_id`. The response carries `next_cursor` (`null` after the last page). Send it back as `cursor` with the same filters, sort and block.

Entries that have no on-chain id, such as delegate authorizations or digests, get an `id` assigned by the indexer. Get methods take the entry's key, not this row id.

## Historical reads

Every query method accepts the `At-Block-Height` header. You get the view as it was when that block finished. Without the header you get the last processed block. This block is the response block. Time-based values, such as windows, expiry and counters, are evaluated at its block time.

```bash
curl -H 'At-Block-Height: 12001' "$INDEXER/v5/verifiable-service/get/7"
```

Most responses echo the block as `block_height`, so you can pin your next calls. A height that is not positive, is before the first indexed block or is after the last processed block gets HTTP 400.

Running balances (budgets, remaining spend, spendable balances) are read from the node at the response block. When the node cannot answer for that block, the field is `null` and the response is still HTTP 200. Serving old blocks needs an archive node.

## Deleted entries

The chain deletes entries that end. The indexer keeps their last state. A Get on a deleted entry returns HTTP 200 with these fields; lists leave such entries out unless you pass `include_deleted=true`.

| Field | Meaning |
|---|---|
| `deleted` | `true` when the entry no longer exists at the response block |
| `deleted_at`, `deleted_height` | When it ended |
| `swept_height` | Block where the chain's expiry cleanup removed it, or `null` |
| `end_reason` | For example `REVOKED`, `SLASHED`, `WITHDRAWN`, `EXPIRED`, `REPLACED`, `EMPTIED`, `CLEARED`, `GENESIS_REMOVED` |
| `deleted_tx_hash` | Transaction that ended it, or `null` |

Entries that expire but stay stored, such as an exchange rate, carry `expired` instead.

## History items

Every history method returns `block_height`, `entity_type`, `entity_key` and `activity`, a list of items. Each item says what changed one entry:

| Field | Meaning |
|---|---|
| `id` | Row id and paging cursor |
| `origin` | `TX`, `PROPOSAL`, `END_BLOCK` or `GENESIS` |
| `height`, `time`, `tx_hash`, `msg_index`, `proposal_id` | Where the change happened |
| `msg`, `msg_type_url`, `msg_type`, `message`, `signer`, `corporation_id` | The message that caused it |
| `event`, `attributes` | The chain event |
| `entity_type`, `entity_key` | The changed entry |
| `changes`, `previous` | New and former values of the changed fields |

## Errors

An error is a problem details body ([RFC 9457](https://www.rfc-editor.org/rfc/rfc9457)) with `Content-Type: application/problem+json`: `type`, `title`, `status` and `detail`.

| Status | When |
|---|---|
| 400 | A malformed or out-of-range parameter, an unknown parameter or enum name, parameters that exclude each other, or a bad `At-Block-Height` |
| 404 | No entry has that key at or before the response block. A deleted entry is not a 404. A list with no match returns an empty array |
| 503 | The indexer is not running, has not processed the first block or has lost its storage. Honour `Retry-After` |

## Compatibility

Once the specification is final, a later version within v5 only adds: response fields, optional parameters, enum values, message types and event types. It removes, renames and retypes nothing. A bug fix that must break this rule ships in a new minor version.

Your client must ignore fields and WebSocket message types it does not know, and treat an unknown enum value as unknown, not as an error. The indexer refuses a parameter it does not know with HTTP 400. So check `spec_version` before you use a parameter added later.

## Trust results

Methods that return objects bound to a verifiable service entry can add the resolver's verdict on the entry's current identifier.

| Parameter | Values |
|---|---|
| `trust_data` | `summary` adds a `trust_data` object. `full` also adds the per-credential results. Omitted: no field |
| `trust_sections` | With `trust_data`: comma-separated `identity`, `reasons`, `services`, `evidence` |
| `trust_service_types` | With the `services` section: 1 to 16 DID Document service types to keep |

The `trust_data` object has `did`, `vsId`, `corporationId`, `trusted`, `evaluatedAtTime`, `evaluatedAtBlock`, `expiresAtTime` and `failure`, plus `credentials` with `full`. Its values are read from the resolver's stored evaluations; nothing is fetched for your request. For a full evaluation, use [Resolve](./verifiable-trust.md).

Verifiable service, corporation, ecosystem and accreditation objects also carry `resolved_names`: `service_name`, `controller_name`, `controller_kind` (`ORGANIZATION` or `PERSONA`) and `trusted`. The names are `null` when no authorized issuer stands behind them. Never show a resolved name without the `trusted` value returned with it.

Four lists (verifiable services, corporations, ecosystems, accreditations) accept `trusted` (keep trusted or untrusted objects) and `q` (2 to 64 characters; each word is a prefix of a word of a resolved name, or the string is part of the current identifier).

## Standard list filters

[List Ecosystems](./ecosystems.md), [List Credential Schemas](./credential-schemas.md) and [List Accreditations](./accreditations.md) accept range filters on the counters of their objects. The lower bound is inclusive, the upper bound exclusive.

| Filters | Counts |
|---|---|
| `min_accreditations`, `max_accreditations` | Active accreditations |
| `min_accreditations_ecosystem`, `max_accreditations_ecosystem`, `min_accreditations_issuer_grantor`, `max_accreditations_issuer_grantor`, `min_accreditations_issuer`, `max_accreditations_issuer`, `min_accreditations_verifier_grantor`, `max_accreditations_verifier_grantor`, `min_accreditations_verifier`, `max_accreditations_verifier`, `min_accreditations_holder`, `max_accreditations_holder` | Active accreditations of one role |
| `min_participations`, `max_participations` | Participations. Not valid on List Accreditations |
| `min_tu`, `max_tu` | Trust units |
| `min_issued`, `max_issued` | Recorded credential issuances |
| `min_verified`, `max_verified` | Recorded credential presentations |
| `min_ecosystem_slash_events`, `max_ecosystem_slash_events` | Ecosystem slashes |

## Shared objects

| Object | Fields |
|---|---|
| Trust deposit summary | `corporation_id`, `tu`, `fiat_cost`, `fiat_value`, `tu_peg_value`, `unrepaid_slash`, `unrepaid_fiat`, `slash_count`, `excluded`, `barred` |
| Participation summary | `vs_id`, `schema_id`, `role`, `corporation_id`, `ecosystem_id`, `tu`, `fiat_cost`, `fiat_value`, `unrepaid_slash`, `unrepaid_fiat`, `slash_count`, `excluded`, `barred`, `accreditation_ids` and the deleted-entry fields |
| Entry reference | `vs_id`, `vid` (the identifier at the block the object describes), `corporation_id` |
| Validator reference | `account`, `valoper`, `corporation_id` |
