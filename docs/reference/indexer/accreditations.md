---
title: Accreditation methods
description: "Indexer v5 methods for accreditations: get, list, history, beneficiaries, pending tasks and parameters."
---

# Accreditation methods

:::info Pre-release
This page follows the [indexer v5 specification](https://github.com/verana-labs/verana-spec/tree/main/v5). No stable v5 indexer release and no public v5 network exist yet.
:::

An accreditation gives a verifiable service entry one role in a credential schema, within a window. The chain deletes an entry when it is revoked, slashed, withdrawn before its first validation or expired. The indexer keeps it.

## The Accreditation object

- On-chain fields: `id`, `schema_id`, `role`, `vs_id`, `created`, `effective_from`, `effective_until`, `validation_fees`, `issuance_fees`, `verification_fees`, `validator_accreditation_id` (`null` for a root), `onboarding_state` (`PENDING`, `VALIDATED`), `onboarding_exp`, `onboarding_last_state_change`, `onboarding_fees`, `onboarding_deposit`, `onboarding_funding_account`, `onboarding_summary_digest`, `issuance_fee_discount`, `verification_fee_discount`, `vua_reward_rate`.
- Identity: `vid`, `corporation_id`, `ecosystem_id`, `validator_vs_id`, `validator_corporation_id`, `resolved_names`.
- State: `accreditation_state`, `renewal_pending`, `active`, `recognized`, `excluded_above`, `barred`.
- Counts: the [counters](./index.md#standard-list-filters), and `children` with `children_issuer_grantor`, `children_issuer`, `children_verifier_grantor`, `children_verifier`, `children_holder` (direct children in any live state).
- `participation`: the [participation summary](./index.md#shared-objects).
- `creation_path` (`ROOT`, `SELF_CREATED`, `ONBOARDING`) and the action hints below.
- `modified`, `adjusted`, the deleted-entry fields and, on request, `trust_data`.

### Accreditation state

The first matching row wins.

| State | Condition |
|---|---|
| `REVOKED`, `SLASHED`, `WITHDRAWN`, `EXPIRED`, `GENESIS_REMOVED` | The entry is deleted: its end reason |
| `PENDING` | `effective_from` is not set |
| `EXPIRED` | `effective_until` has passed (a stored pending renewal) |
| `BARRED` | Its participation or corporation is barred |
| `FUTURE` | `effective_from` is later |
| `ACTIVE` | Otherwise |

`active` means `ACTIVE`. `recognized` is what trust resolution uses: a slash debt does not matter, an exclusion does. `excluded_above` means a validator higher in the tree is excluded.

### Action hints

The indexer lists the messages each related corporation may execute next: `corporation_available_actions` (owner), `validator_available_actions`, `controller_available_actions`. With `for_corporation_id` you also get `available_actions`, the messages that corporation may execute, and `unavailable_actions`, each a `msg_type` with its `reasons`:

`WRONG_STATE`, `NGF_BLOCKED`, `EGF_REQUIRED`, `BARRED_IN_ECOSYSTEM`, `VALIDATOR_NOT_ACTIVE`, `COUNTERPARTY_BARRED`, `ONBOARDING_PENDING`, `NO_TRUST_UNITS`, `OWNER_NETWORK_DEBT`.

These are display hints. The node decides what it accepts. Checks that depend on the signer, the message values or funds are not made.

## Get Accreditation

One entry, live or deleted.

`GET /v5/accreditation/get/{id}`

| Parameter | Type | Meaning |
|---|---|---|
| `id` (path) | uint64 | Accreditation id |
| `trust_data`, `trust_sections`, `trust_service_types` | | [Trust results](./index.md#trust-results) |
| `for_corporation_id` | uint64 | Adds the actions of this corporation |

Result: `accreditation`. Errors: 400 for a bad `id`. 404 when no entry ever had it.

```bash
curl -H 'At-Block-Height: 12001' "$INDEXER/v5/accreditation/get/6"
```

## List Accreditations

Entries across the network.

`GET /v5/accreditation/list`

| Parameter | Type | Meaning |
|---|---|---|
| `corporation_id` | uint64 | Owner of the entry's service |
| `vs_id` | uint64 | Service entry |
| `vid` | string | Current identifier. A former one selects nothing |
| `schema_id`, `ecosystem_id` | uint64 | Schema or ecosystem |
| `role` | enum | `ISSUER`, `VERIFIER`, `ISSUER_GRANTOR`, `VERIFIER_GRANTOR`, `ECOSYSTEM`, `HOLDER` |
| `accreditation_state` | enum | A deleted state implies `include_deleted=true` |
| `onboarding_state` | enum | `PENDING`, `VALIDATED` |
| `renewal_pending` | boolean | Renewal open |
| `validator_accreditation_id` | uint64 | Entries under this validator |
| `validator_corporation_id` | uint64 | Entries under this corporation's validator entries |
| `only_valid` | boolean | Only `active` entries |
| `barred` | boolean | Barred or not |
| `when` | timestamp | Window contains this time |
| `min_effective_until`, `max_effective_until` | timestamp | Bounds on the end of the window |
| `modified_after` | timestamp | Changed after this time |
| `include_deleted` | boolean | Default `false` |
| `q`, `trusted` | | [Trust results](./index.md#trust-results) |
| `trust_data`, `trust_sections`, `trust_service_types` | | [Trust results](./index.md#trust-results) |
| `for_corporation_id` | uint64 | Adds the actions of this corporation |
| `applicant_vs_id` | uint64 | With `applicant_role`: add `onboarding_eligibility` |
| `applicant_role` | enum | `ISSUER_GRANTOR`, `VERIFIER_GRANTOR`, `ISSUER`, `VERIFIER`, `HOLDER`. Give both or neither. It does not filter |
| [Standard list filters](./index.md#standard-list-filters) | | |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination) |

Result: `accreditations`. Errors: 400 for a bad filter, or only one of the two applicant parameters. 404 when `applicant_vs_id` does not exist.

`onboarding_eligibility` is `{ eligible, reasons }`: could this service entry start an onboarding under that validator now? It is `null` on entries whose role cannot validate the requested role. Reasons: `NGF_BLOCKED`, `EGF_REQUIRED`, `BARRED_IN_ECOSYSTEM`, `PARTICIPATION_BARRED`, `CORPORATION_BARRED`, `VALIDATOR_NOT_ACTIVE`, `COUNTERPARTY_BARRED`, `ONBOARDING_PENDING`, `SUCCESSOR_BLOCKED`, `ENTRY_LIMIT`.

## Get Accreditation History

The history survives deletion. It is the only record of a revoked or expired entry.

`GET /v5/accreditation/history/{id}`

| Parameter | Type | Meaning |
|---|---|---|
| `id` (path) | uint64 | Accreditation id |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination) |

Result: the [history envelope](./index.md#history-items). Changes of the participation, such as a slash, are in [its history](./trust-deposit.md). Errors: 400 for a bad `id`, 404 when no entry ever had it.

## Find Beneficiaries

Which entries does an exchange pay? Holders and verifiers use it to compute fees before they accept it. The indexer passes the call to the node.

`GET /v5/accreditation/beneficiaries`

| Parameter | Type | Meaning |
|---|---|---|
| `schema_id` | uint64 | Required |
| `verification` | boolean | Required. `true` for a presentation |
| `issuer_accreditation_id` | uint64 | Issuer entry. Give exactly one issuer reference |
| `issuer_vs_id` | uint64 | Issuer service without an active entry |
| `verifier_accreditation_id` | uint64 | Verifier entry, active. Presentation only |
| `verifier_vs_id` | uint64 | Verifier service without an active entry. No verifier reference means a Verifiable User Agent |
| `trust_data`, `trust_sections`, `trust_service_types` | | [Trust results](./index.md#trust-results) |

Result: `accreditations`, ordered by id, with barred entries left out; `null` when the node cannot answer. Errors: 400 for a wrong combination of references or an entry the node refuses (an inactive verifier entry, an entry of another schema or role, a service entry reference for a party with an active entry), 404 when the node does not find the schema or entry.

```bash
curl "$INDEXER/v5/accreditation/beneficiaries?schema_id=3&verification=true&issuer_accreditation_id=7&verifier_accreditation_id=9"
```

## Pending Flat

The validation tasks of a corporation: pending entries whose validator entry it owns, grouped by ecosystem and schema. A pending renewal whose `effective_until` has passed is not a task: it can no longer be validated, only withdrawn or revoked. List Accreditations still returns it, as `EXPIRED`.

`GET /v5/accreditation/pending/flat`

| Parameter | Type | Meaning |
|---|---|---|
| `corporation_id` | uint64 | Required: owner of the validator entries |
| `trust_data` | enum | `summary` or `full` |
| `for_corporation_id` | uint64 | Adds actions to each entry |
| `limit` | integer | 1 to 1024, default 64. Caps the number of ecosystems |
| `min_id`, `max_id` | string | Bound the ecosystem id |

Result: `ecosystems`, each with `id`, `vs_id`, `vid`, `pending_tasks` and `schemas` (`id`, `title`, `description`, `pending_tasks`, `pending_accreditations`). Errors: 400 for a bad parameter, 404 when the corporation does not exist.

## Get Accreditation Params

`GET /v5/accreditation/params`

Result: `params` with `accreditation_max_entries_per_participation`.
