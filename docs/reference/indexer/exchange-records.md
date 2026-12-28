---
title: Exchange record methods
description: "Indexer v5 methods for credential issuance and presentation records and exchange references."
---

# Exchange record methods

:::info Unreleased
This page follows the [indexer v5 specification](https://github.com/verana-labs/verana-spec/tree/main/v5) with its open update, [verana-spec #165](https://github.com/verana-labs/verana-spec/pull/165). No v5 indexer release and no public v5 network exist yet.
:::

An exchange record is one recorded credential issuance or presentation. The chain emits it as an event and does not store it; the indexer keeps it. A record states payment and date, not the result of a verification.

The holder chooses the `exchange_id`, a UUID. The chain does not make it unique, so a lookup returns every record with that id.

## Get Exchange Record

Check that the other party recorded the exchange, signed for the right entry.

`GET /v5/exchange-record/get/{exchange_id}`

| Parameter | Type | Meaning |
|---|---|---|
| `exchange_id` (path) | string | Any case |
| `settlement` | boolean | Add what moved: funder, transfers, mints, sponsor failure. Default `false` |

Result: `exchange_records`, oldest first. Each has `id`, `kind` (`ISSUANCE` or `PRESENTATION`), `exchange_id`, `tx_hash`, `height`, `time`, `msg_index`, `schema_id`, `ecosystem_id`, the issuer and verifier references, `vua_issuer_accreditation_id`, `credential_digest`, `credential_valid_until`, `presentation_digest`, `presentation_valid_until`, `payer_vs_id`, `corporation_id`, `signer`, `issuer`, `verifier`, `vua_issuer` (entry references), `stored_digest`, `duplicate`, `digest_entry_id` and `digest_revoked`. Errors: 404 when no record has that id.

```bash
curl "$INDEXER/v5/exchange-record/get/5cdf83ed-ffd1-4109-9ee2-b3c87569b1cb?settlement=true"
```

## List Exchange Records

`GET /v5/exchange-record/list`

| Parameter | Type | Meaning |
|---|---|---|
| `kind` | enum | `ISSUANCE`, `PRESENTATION` |
| `tx_hash` | string | Transaction |
| `schema_id`, `ecosystem_id` | uint64 | Schema or ecosystem |
| `issuer_accreditation_id`, `verifier_accreditation_id`, `vua_issuer_accreditation_id` | uint64 | As recorded |
| `issuer_vs_id`, `verifier_vs_id`, `payer_vs_id` | uint64 | Entry of a party |
| `corporation_id` | uint64 | Paying corporation |
| `vs_id` | uint64 | Any party |
| `party_corporation_id` | uint64 | Any party owned by this corporation |
| `credential_digest`, `presentation_digest` | string | Base64, percent-encoded |
| `min_time`, `max_time` | timestamp | Block time range |
| `distinct` | enum | `issuer_vs_id` or `verifier_vs_id`: the latest record of each. Needs `schema_id` |
| `settlement` | boolean | Add the settlement |
| `trust_data`, `trust_sections`, `trust_service_types` | | [Trust results](./index.md#trust-results), on `issuer`, `verifier`, `vua_issuer` |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination) |

Result: `exchange_records`. Errors: 400 for a bad digest, an unknown value, or `distinct` without `schema_id`.

## Get Exchange References

Before an exchange, the parties need to know which issuer and verifier references to record. Neither sends them: each derives them here.

`GET /v5/exchange-record/references`

| Parameter | Type | Meaning |
|---|---|---|
| `schema_id` | uint64 | Required |
| `issuer_vs_id` | uint64 | Issuer entry. Give exactly one of this and `issuer_vid` |
| `issuer_vid` | string | The credential's issuer DID |
| `verifier_vs_id` | uint64 | Verifier entry. At most one of this and `verifier_vid` |
| `verifier_vid` | string | The verifier's identifier |
| `credential_digest` | string | The credential's digest |

Result: `references`: `schema_id`, `credential_anchoring`, `issuer`, `issuer_accreditation_id`, `issuer_vs_id`, `issuer_reference_source` (`ANCHORED_ENTRY`, `EFFECTIVE_ENTRY`, `SERVICE_ENTRY`), `issuer_accreditation_state`, `anchoring`, `verifier`, `verifier_accreditation_id`, `verifier_vs_id` and `verifier_reference_source` (`ACTIVE_ENTRY`, `SERVICE_ENTRY` or `null`). When you give a verifier and the source is `null`, that verifier cannot record the presentation. A Verifiable User Agent gives no verifier reference.

Errors: 400 for a wrong set of keys, 404 when the schema, an entry or a `vid` is not found.

```bash
curl "$INDEXER/v5/exchange-record/references?schema_id=2&issuer_vid=did:web:helvetia-trust.example.com&verifier_vs_id=7"
```
