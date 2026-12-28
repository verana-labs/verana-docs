---
title: Group methods
description: "Indexer v5 methods for corporation and council groups, proposals and votes."
---

# Group methods

:::info Unreleased
This page follows the [indexer v5 specification](https://github.com/verana-labs/verana-spec/tree/main/v5) with its open update, [verana-spec #165](https://github.com/verana-labs/verana-spec/pull/165). No v5 indexer release and no public v5 network exist yet.
:::

Each corporation has a group, and the council is a group of corporations. These methods show only those groups, with their members, proposals and votes. They are read only: you submit, vote and execute with transactions.

## Get Corporation Group

`GET /v5/group/get/{corporation_id}`

| Parameter | Type | Meaning |
|---|---|---|
| `corporation_id` (path) | uint64 | The corporation |

Result: `group` with `corporation_id`, `group_id`, `version`, `total_weight`, `metadata`, `created_at`, `policy` (`address`, `version`, `decision_policy`, `metadata`, `created_at`) and `members` (`address`, `weight`, `metadata`, `added_at`). Errors: 404 when the corporation does not exist.

## List Corporations By Member

In one call: which corporations is this account a member of?

`GET /v5/group/corporations-by-member`

| Parameter | Type | Meaning |
|---|---|---|
| `account` | string | Required: member account |
| `trust_data`, `trust_sections`, `trust_service_types` | | [Trust results](./index.md#trust-results) |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination), keyed on `corporation_id` |

Result: `memberships` (`corporation_id`, `weight`, `metadata`, `added_at`). Errors: 400 for a missing or bad account. For delegates, use [List Delegate Authorizations](./delegation.md#list-delegate-authorizations).

## List Proposals

`GET /v5/group/proposals`

| Parameter | Type | Meaning |
|---|---|---|
| `corporation_id` | uint64 | Proposals of this corporation |
| `group_policy_address` | string | Proposals of this policy account |
| `council` | boolean | Council only, or corporations only |
| `council_proposal_id` | uint64 | Corporation proposals that act on this council proposal |
| `status` | enum | `PROPOSAL_STATUS_SUBMITTED`, `_ACCEPTED`, `_REJECTED`, `_ABORTED`, `_WITHDRAWN` |
| `proposer` | string | Proposed by this account |
| `pending_voter` | string | Open proposals this member has not voted on |
| `pending_voter_corporation_id` | uint64 | The same for a member corporation |
| `vote_of` | string | Add `voter_vote` for this account. Does not filter |
| `modified_after` | timestamp | Changed after this time |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination), keyed on the proposal id |

Result: `proposals`. Each has the group fields (`id`, `group_policy_address`, `metadata`, `proposers`, `submit_time`, versions, `status`, `final_tally_result`, `voting_period_end`, `executor_result`, `messages`, `title`, `summary`) plus `corporation_id`, `council`, `tally`, `executed_height`, `exec_tx_hash`, `earliest_execution`, `decision` (`required_yes_weight`, `missing_yes_weight`, `can_still_pass`) and `council_proposal_id`.

## Get Proposal

`GET /v5/group/proposal/{id}`

| Parameter | Type | Meaning |
|---|---|---|
| `id` (path) | uint64 | Proposal id |

Result: `proposal`. A proposal pruned on chain is still returned. Errors: 404 when it does not exist or targets no corporation or council policy.

## List Votes

`GET /v5/group/votes`

| Parameter | Type | Meaning |
|---|---|---|
| `proposal_id` | uint64 | Votes on a proposal. Give at least one of these two |
| `voter` | string | Votes of an account |
| `limit`, `min_id`, `max_id`, `sort` | | [Pagination](./index.md#pagination) |

Result: `votes` (`id`, `proposal_id`, `voter`, `option`, `metadata`, `submit_time`, `voter_corporation_id`, `via_proposal_id`, `weight`). A member corporation votes on a council proposal through its own proposal; `via_proposal_id` names it. Errors: 400 when neither parameter is given.
