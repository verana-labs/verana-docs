---
title: Corporation methods
description: "Indexer v5 methods to get and list corporations and read their history."
---

# Corporation methods

:::info Unreleased
This page follows the [indexer v5 specification](https://github.com/verana-labs/verana-spec/tree/main/v5) with its open update, [verana-spec #165](https://github.com/verana-labs/verana-spec/pull/165). No v5 indexer release and no public v5 network exist yet.
:::

A corporation acts through the policy account of its group. The chain has no list of corporations and no lookup by that account. The indexer offers both. Corporations are never deleted.

## The Corporation object

- Identity: `id`, `policy_address`, `created`, `language`, `vs_id` and `vid` (`null` when none), `group_id`, `modified`, `creation_fee`.
- Governance: `active_version`, `acceptance_deadline`, `accepted_ngf_version`, `ngf_pending`, `ngf_in_grace`, `council_member`, `versions`.
- Activity: `verifiable_service_count`, `controlled_ecosystem_ids`, the `accreditations*` and `participations*` counts, `group` (`member_count`, `total_weight`, `decision_policy`), `open_proposals`, `delegate_count`, `pending_validations`.
- Money: `sponsor_corporation_id`, `sponsorship_active`, `trust_deposit` ([summary](./index.md#shared-objects)), `spendable_balance`.
- Trust: `resolved_names` and, on request, `trust_data`.

## Get Corporation

One corporation.

`GET /v5/corporation/get/{id}`

| Parameter | Type | Meaning |
|---|---|---|
| `id` (path) | uint64 | Corporation id |
| `gf_data` | enum | Governance framework versions returned: `NONE`, `ACTIVE_ONLY` (default), `ALL` |
| `preferred_language` | string | One document per version, in this language if possible |
| `trust_data`, `trust_sections`, `trust_service_types` | | [Trust results](./index.md#trust-results) |

Result: `corporation`. Errors: 404 when the id does not exist.

```bash
curl -H 'At-Block-Height: 17281' "$INDEXER/v5/corporation/get/3?gf_data=NONE"
```

```json
{
  "corporation": {
    "id": "3",
    "language": "en",
    "vid": "did:web:helvetia-trust.example.com",
    "council_member": true,
    "accreditations": 1,
    "accreditations_issuer": 1,
    "group": { "member_count": 1, "total_weight": "1" },
    "open_proposals": 0
  },
  "block_height": "17281"
}
```

The response above is shortened.

## List Corporations

A filtered list. You can rank by trust units.

`GET /v5/corporation/list`

| Parameter | Type | Meaning |
|---|---|---|
| `gf_data`, `preferred_language` | | As above. `gf_data` defaults to `NONE` |
| `vs_id` | uint64 | Owner of this entry |
| `vid` | string | Owner of the entry with this current identifier |
| `include_former` | boolean | With `vid`: also former holders in their window |
| `policy_address` | string | Comma-separated, 1 to 64 accounts |
| `sponsor_corporation_id` | uint64 | Elected this sponsor |
| `council_member` | boolean | Council members or not |
| `barred`, `excluded` | boolean | Sanction state of the trust deposit |
| `ngf_pending` | boolean | Network governance framework not yet accepted |
| `q`, `trusted` | | [Trust results](./index.md#trust-results) |
| `modified_after` | timestamp | Changed after this time |
| `trust_data`, `trust_sections`, `trust_service_types` | | [Trust results](./index.md#trust-results) |
| `limit`, `min_id`, `max_id`, `sort`, `cursor` | | [Pagination](./index.md#pagination). `sort` also takes `tu` and `-tu`, paged with `cursor` |

Result: `corporations`, and `next_cursor` with a `tu` sort. Errors: 400 for a bad or too long `policy_address`, or a `cursor` that does not match.

If you know the policy accounts an account can act for, for example from [List Corporations By Member](./groups.md), resolve them all with one `policy_address` call.

## Get Corporation History

The activity of a corporation, its governance framework versions and documents, the ecosystem acceptances it records and its group. Trust deposit changes are in [Get Trust Deposit History](./trust-deposit.md).

`GET /v5/corporation/history/{id}`

| Parameter | Type | Meaning |
|---|---|---|
| `id` (path) | uint64 | Corporation id |
| `entity_types` | enum[] | Keep only `CORPORATION`, `GOVERNANCE_FRAMEWORK_VERSION`, `GOVERNANCE_FRAMEWORK_DOCUMENT`, `ECOSYSTEM_ACCEPTANCE`, `GROUP` |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination) |

Result: the [history envelope](./index.md#history-items). Errors: 404 when the id does not exist.
