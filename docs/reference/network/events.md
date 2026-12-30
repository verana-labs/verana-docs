---
title: Events
description: Every event of the v5 node, when it is emitted and its attributes.
---

# Events

The v5 node emits an event for every change in the VPR modules. An indexer rebuilds lists and history from these events, because the node keeps only the current state.

## Conventions

- The event type is the name of the spec method in snake_case.
- Every event carries `module`. The exceptions are the `poa` events `add_validator` and `remove_validator`.
- Attribute names are the field names of the spec. The block time is `now`.
- A message that runs through a proposal (corporation group or council) also carries `msg`, the message as proto JSON. A directly signed transaction already contains the message.
- A call that changes nothing, such as moving an entry to the service entry it already uses, emits no event. `trigger_resolver` changes no state and is emitted all the same.

Values use these forms:

| Value | Form |
| --- | --- |
| Integer | Decimal |
| Time | RFC 3339, UTC, whole seconds |
| Duration | Seconds |
| Decimal number | 18 digits after the point |
| Account | Bech32 address |
| Enum | Enum name |
| Bytes | Base64 |

An absent value (no value, an empty value or a zero time) is left out. A number or a duration of zero is kept.

A transaction also carries the standard `tx` event with `fee` and `fee_payer`. See [fees](./fees.md).

In the tables below, `module` is not repeated, and `msg` is listed where the event can carry it.

## ac: accreditations and credential exchanges

| Type | Emitted when | Attributes |
| --- | --- | --- |
| `start_onboarding` | An applicant starts an onboarding process | `accreditation_id`, `vs_id`, `schema_id`, `role`, `validator_accreditation_id`, `onboarding_fees`, `onboarding_deposit`, `onboarding_funding_account`, `now`, `msg` |
| `renew_onboarding` | An applicant renews an onboarding process | `accreditation_id`, `onboarding_fees`, `onboarding_deposit`, `onboarding_funding_account`, `now`, `msg` |
| `validate_onboarding` | A validator validates the applicant | `accreditation_id`, `onboarding_exp`, `effective_from`, `effective_until`, `validator_fees`, `validator_deposit`, `applicant_deposit`, `validator_funding_account`, `now`, `msg` |
| `withdraw_onboarding_request` | An applicant withdraws a pending request | `accreditation_id`, `vs_id`, `schema_id`, `role`, `outcome`, `onboarding_fees`, `onboarding_deposit`, `onboarding_funding_account`, `now`, `msg` |
| `create_root_accreditation` | An ecosystem creates a root accreditation | `accreditation_id`, `vs_id`, `schema_id`, `role`, `effective_from`, `now`, `msg` |
| `self_create_accreditation` | A service creates its own accreditation | `accreditation_id`, `vs_id`, `schema_id`, `role`, `validator_accreditation_id`, `effective_from`, `now`, `msg` |
| `set_accreditation_effective_until` | The end of an accreditation is changed | `accreditation_id`, `effective_until`, `now`, `msg` |
| `revoke_accreditation` | An accreditation is revoked, also as the result of a slash. One event per revoked entry | `accreditation_id`, `vs_id`, `schema_id`, `role`, `onboarding_fees`, `onboarding_deposit`, `now`, `msg` |
| `slash_participation_trust_deposit` | A participation is slashed by its ecosystem or validator | `vs_id`, `schema_id`, `role`, `slashed_fiat`, `tu_amount`, `exclude`, `bar_change`, `ecosystem_id`, `corporation_id`, `now`, `msg` |
| `set_participation_exclusion` | A participation is excluded or readmitted | `vs_id`, `schema_id`, `role`, `excluded`, `bar_change`, `ecosystem_id`, `corporation_id`, `now`, `msg` |
| `trigger_resolver` | A resolver is asked to look at a verifiable service again | `vs_id`, `vid`, `accreditation_id`, `msg` |
| `credential_issuance` | A credential issuance is recorded | `exchange_id`, `schema_id`, `issuer_accreditation_id`, `issuer_vs_id`, `vua_issuer_accreditation_id`, `credential_digest`, `credential_valid_until`, `now` |
| `credential_presentation` | A credential presentation is recorded | `exchange_id`, `schema_id`, `issuer_accreditation_id`, `issuer_vs_id`, `verifier_accreditation_id`, `verifier_vs_id`, `vua_issuer_accreditation_id`, `presentation_digest`, `now` |
| `expire_accreditation` | An accreditation reaches its end. Emitted at the end of the block | `accreditation_id`, `vs_id`, `schema_id`, `role`, `effective_until` |
| `expire_accreditation_skipped` | The expiry of an entry failed | `accreditation_id`, `error` |
| `update_accreditation_module_parameters` | The council changes parameters of this module | `msg` |

Notes on attributes:

- `outcome` is `deleted` or `validated`. `validated` means the entry was validated before and goes back to that state.
- `bar_change` is `added` or `removed`. It comes with `ecosystem_id` and `corporation_id`. All three are left out when no bar changes, except that `slash_participation_trust_deposit` always carries `corporation_id`.
- `create_root_accreditation` and `self_create_accreditation` carry `effective_from` only when the node sets the default value.
- `revoke_accreditation` carries `onboarding_fees` and `onboarding_deposit` only when an onboarding process was still pending. A revocation that follows a slash carries no `msg`.

## co: corporations

| Type | Emitted when | Attributes |
| --- | --- | --- |
| `create_corporation` | A corporation is created | `corporation_id`, `policy_address`, `gfv_id`, `gfd_id`, `accepted_ngf_version`, `vs_id`, `vid`, `vs_account`, `creation_fee`, `funding_account`, `now`, `msg` |
| `update_corporation` | A corporation changes its verifiable service entry | `corporation_id`, `vs_id`, `former_vs_id`, `msg` |
| `set_sponsor` | A corporation sets or clears its sponsor | `corporation_id`, `msg` |
| `update_module_parameters` | The council changes parameters of this module | `msg` |

- `vs_id` and `vid` are carried only when a verifiable service entry is registered with the corporation, and `vs_account` only with them.
- `creation_fee` is the sum of the fees that the signer paid. `funding_account` is absent when the fee is 0.
- `former_vs_id` is carried only when the corporation had an entry.

## cs: credential schemas

| Type | Emitted when | Attributes |
| --- | --- | --- |
| `create_credential_schema` | A schema is created | `schema_id`, `json_schema`, `credential_anchoring`, `creation_fee`, `funding_account`, `now`, `msg` |
| `update_credential_schema` | A schema is updated | `schema_id`, `issuer_grantor_accreditation_validity_period`, `verifier_grantor_accreditation_validity_period`, `issuer_accreditation_validity_period`, `verifier_accreditation_validity_period`, `holder_accreditation_validity_period`, `presentation_validity_period`, `verifier_credential_schema_ids`, `now`, `msg` |
| `archive_credential_schema` | A schema is archived or restored | `schema_id`, `msg` |
| `update_module_parameters` | The council changes parameters of this module | `msg` |

`credential_anchoring` is carried only when the node sets the default value.

## de: delegation, fee allowances and sponsorship

| Type | Emitted when | Attributes |
| --- | --- | --- |
| `grant_delegate_authorization` | A delegate authorization is granted | `corporation_id`, `delegate`, `msg` |
| `revoke_delegate_authorization` | A delegate authorization is revoked | `corporation_id`, `delegate`, `msg` |
| `grant_fee_allowance` | A fee allowance is granted | `grantor_corporation_id`, `grantee`, `msg_types`, `spend_limit`, `expiration`, `period` |
| `revoke_fee_allowance` | A fee allowance that existed is revoked | `grantor_corporation_id`, `grantee` |
| `set_vs_account_authorization` | The authorization of a VS account changes | `vs_id`, `vs_account`, `former_vs_account`, `fee_allowance_total`, `former_fee_allowance_total`, `fee_allowance_period`, `spend_limit`, `remaining_spend`, `expiration`, `budget_deleted` |
| `revoke_vs_account_authorization` | The authorization of a VS account is removed | `vs_id`, `vs_account`, `fee_allowance_total`, `fee_allowance_period`, `budget_deleted` |
| `grant_sponsorship` | A corporation grants or changes a sponsorship | `sponsor_corporation_id`, `sponsored_corporation_id`, `now`, `msg` |
| `revoke_sponsorship` | A sponsorship is revoked | `sponsor_corporation_id`, `sponsored_corporation_id`, `sponsor_cleared`, `msg` |
| `sponsor_could_not_pay` | The active sponsor does not cover a payment (message type not listed, budget or balance too low), so the corporation pays | `sponsor_corporation_id`, `sponsored_corporation_id`, `msg_type`, `totals` |
| `update_module_parameters` | The council changes parameters of this module | `msg` |

- `msg_types` is a list of names separated by commas.
- `spend_limit`, `remaining_spend` and `expiration` are carried by `set_vs_account_authorization` only when the budget is written.
- `now` is carried by `grant_sponsorship` only for a new sponsorship.

## di: digests

| Type | Emitted when | Attributes |
| --- | --- | --- |
| `store_digest` | A digest is anchored | `digest`, `vs_id`, `expires`, `creation_fee`, `funding_account`, `now`, `msg` |
| `revoke_digest` | A digest is revoked | `digest`, `vs_id`, `schema_id`, `accreditation_id`, `now`, `msg` |
| `expire_digest` | A digest reaches its expiry | `digest`, `vs_id`, `schema_id`, `expires` |
| `expire_digest_skipped` | The expiry of a digest failed | `digest`, `error` |
| `update_module_parameters` | The council changes parameters of this module | `msg` |

A digest that a credential issuance anchors emits no `store_digest`: the `credential_issuance` event carries it.

An `expire_*_skipped` event means that the sweep could not delete the entry. The entry stays stored after its expiry, and the sweep does not try again.

## ds: distribution

| Type | Emitted when | Attributes |
| --- | --- | --- |
| `close_epoch` | The first block after an epoch pays out the pool | `epoch`, `epoch_blocks`, `skipped`, `council_payout`, `council_payout_error`, `foundation_payout`, `foundation_payout_error`, `burned`, `burn_error` |
| `pay_validator` | A validator is paid for an epoch | `validator`, `epoch`, `signed_blocks`, `member_blocks`, `validator_payout`, `payout_error` |
| `update_module_parameters` | The council changes parameters of this module | `msg` |

A skipped `close_epoch` carries only `epoch`, `epoch_blocks` and `skipped`.

## ec: ecosystems

| Type | Emitted when | Attributes |
| --- | --- | --- |
| `create_ecosystem` | An ecosystem is created | `ecosystem_id`, `gfv_id`, `gfd_id`, `creation_fee`, `funding_account`, `now`, `msg` |
| `update_ecosystem` | An ecosystem changes its verifiable service entry | `ecosystem_id`, `vs_id`, `former_vs_id`, `transition_until`, `now`, `msg` |
| `archive_ecosystem` | An ecosystem is archived or restored | `ecosystem_id`, `msg` |
| `update_module_parameters` | The council changes parameters of this module | `msg` |

## gf: governance frameworks

| Type | Emitted when | Attributes |
| --- | --- | --- |
| `add_governance_framework_document` | A document is added or replaced | `gfv_id`, `gfd_id`, `corporation_id`, `creation_fee`, `funding_account`, `msg` |
| `increase_active_governance_framework_version` | A new version becomes active | `gfv_id`, `version`, `active_since`, `acceptance_deadline`, `ecosystem_id`, `corporation_id`, `network`, `msg` |
| `accept_governance_framework_version` | A corporation accepts an ecosystem or network framework | `corporation_id`, `ecosystem_id`, `network`, `version`, `now`, `msg` |
| `accept_corporation_governance_framework` | A corporation accepts the framework of a corporation | `corporation_id`, `signer`, `version`, `now`, `msg` |
| `update_module_parameters` | The council changes parameters of this module | `msg` |

- For the network governance framework, the events carry no `corporation_id`. `increase_active_governance_framework_version` and `accept_governance_framework_version` carry `network`. For `add_governance_framework_document`, read it in `msg`.
- `creation_fee` and `funding_account` are carried only when a document was created. A replaced document has neither.

## td: trust deposit

| Type | Emitted when | Attributes |
| --- | --- | --- |
| `mint_trust_units` | A payment mints trust units for a participation | `corporation_id`, `vs_id`, `schema_id`, `role`, `amount`, `minted_tu`, `minted_fiat`, `tu_peg_value` |
| `slash_trust_deposit` | The council applies a network slash | `corporation_id`, `fiat_amount`, `tu_amount`, `exclude`, `now`, `msg` |
| `repay_slash` | A slash debt is repaid | `corporation_id`, `vs_id`, `schema_id`, `role`, `repay_amount`, `debt_tu`, `debt_fiat`, `funding_account`, `bar_change`, `ecosystem_id`, `now`, `msg` |
| `set_corporation_exclusion` | The council excludes or readmits a corporation | `corporation_id`, `excluded`, `now`, `msg` |
| `close_epoch` | The first block after an epoch updates the trust unit value and the gas price | `epoch`, `tu_peg_value`, `tu_decay_rate`, `applied_tu_decay_rate`, `network_gas_price_native`, `network_gas_price_native_target`, `network_gas_price_error`, `payout_error` |
| `update_module_parameters` | The council changes parameters of this module | `msg`, `pending_tu_decay_rate` |

- `repay_slash` carries `vs_id`, `schema_id` and `role` only for a participation. It carries `repay_amount` and `funding_account` only when the amount is above 0.

## vs: verifiable services

| Type | Emitted when | Attributes |
| --- | --- | --- |
| `register_verifiable_service` | A verifiable service entry is created | `vs_id`, `vid`, `vs_account`, `corporation_id`, `creation_fee`, `funding_account`, `now`, `msg` |
| `update_verifiable_service` | An entry is updated | `vs_id`, `vs_account`, `reserved_vid`, `former_reserved_vid`, `creation_fee`, `funding_account`, `now`, `msg` |
| `rotate_verifiable_identifier` | An entry moves to a new identifier | `vs_id`, `vid`, `former`, `transition_until`, `now`, `msg` |
| `update_module_parameters` | The council changes parameters of this module | `msg` |

`update_verifiable_service` carries `reserved_vid` and `former_reserved_vid` only when the reservation changes, and a fee only when a new identifier is reserved.

## xr: exchange rates

| Type | Emitted when | Attributes |
| --- | --- | --- |
| `create_exchange_rate` | The council creates a rate | `xr_id`, `anchor_epoch`, `updated`, `expires`, `msg` |
| `update_exchange_rate` | A feeder updates a rate | `xr_id`, `anchor_rate`, `anchor_epoch`, `updated`, `expires`, `msg` |
| `rescale_exchange_rate` | The council changes the scale of a rate | `xr_id`, `former_rate_scale`, `rate_scale`, `rate`, `anchor_rate`, `msg` |
| `set_exchange_rate_state` | The council enables or disables a rate | `xr_id`, `msg` |
| `grant_exchange_rate_authorization` | A feeder is authorized | `xr_id`, `feeder`, `msg` |
| `revoke_exchange_rate_authorization` | A feeder authorization is revoked | `xr_id`, `feeder`, `msg` |
| `update_module_parameters` | The council changes parameters of this module | `msg` |

The first update of an epoch moves `anchor_rate` and `anchor_epoch`.

## poa: validators

| Type | Emitted when | Attributes |
| --- | --- | --- |
| `add_validator` | The council seats a validator | `validator`, `tokens`, `msg` |
| `remove_validator` | A validator is removed, by the council or by itself | `validator`, `tokens`, `msg` |
| `hold_validator_record` | The staking record of a removed validator is held | `validator`, `last_height`, `last_time` |
| `release_validator_record` | That record is released | `validator`, `last_height`, `last_time` |

`last_time` is carried only when it is set.

A removed validator can be seated again at once with its own consensus key, unless that key is tombstoned for signing two blocks at the same height. A validator jailed for downtime must also wait for its jail to end. A new key is accepted only after its record is deleted, that is, after its unbonding completes and its hold is released. A validator with a tombstoned key can only come back that way, with a new key.
