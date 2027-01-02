---
title: Chain clients
description: The changes in messages, routes, events, signing and fees between v4 and v5, with mapping tables.
sidebar_position: 2
---

# Chain clients

For developers of frontends, indexers, resolvers and other clients of the chain. A v4 client does not work against v5.

## Modules

| v4 | v5 | Notes |
| --- | --- | --- |
| `pp` | `ac` | Every message, query and event is renamed |
| | `vs` | Verifiable services: identifier, VS account and its terms |
| | `ds` | Distribution. A council parameter message, no queries |
| | `poa` | Validator set run by the council |
| `de` | `de` | Operator authorizations become delegate authorizations. Sponsorships are new |
| `di` | `di` | Revocation is new |
| `td` | `td` | Trust units instead of shares. Yield reclaim is removed |

Three Cosmos modules are gone: `gov`, `distribution` and `mint`. Their messages and queries no longer exist. `staking` stays for reading, but the chain refuses `MsgCreateValidator`, `MsgDelegate`, `MsgUndelegate`, `MsgBeginRedelegate` and `MsgCancelUnbondingDelegation`.

## Messages

| v4 | v5 |
| --- | --- |
| `pp.MsgStartParticipantOP` | `ac.MsgStartOnboarding` |
| `pp.MsgRenewParticipantOP` | `ac.MsgRenewOnboarding` |
| `pp.MsgSetParticipantOPToValidated` | `ac.MsgValidateOnboarding` |
| `pp.MsgCancelParticipantOPLastRequest` | `ac.MsgWithdrawOnboardingRequest` |
| `pp.MsgCreateRootParticipant` | `ac.MsgCreateRootAccreditation` |
| `pp.MsgSelfCreateParticipant` | `ac.MsgSelfCreateAccreditation` |
| `pp.MsgSetParticipantEffectiveUntil` | `ac.MsgSetAccreditationEffectiveUntil` |
| `pp.MsgRevokeParticipant` | `ac.MsgRevokeAccreditation` |
| `pp.MsgSlashParticipantTrustDeposit` | `ac.MsgSlashParticipationTrustDeposit` |
| `pp.MsgTriggerResolver` | `ac.MsgTriggerResolver` |
| `pp.MsgCreateOrUpdateParticipantSession` | `ac.MsgRecordCredentialIssuance`, `ac.MsgRecordCredentialPresentation` |
| `pp.MsgRepayParticipantSlashedTrustDeposit`, `td.MsgRepaySlashedTrustDeposit` | `td.MsgRepaySlash` |
| `de.MsgGrantOperatorAuthorization` | `de.MsgGrantDelegateAuthorization` |
| `de.MsgRevokeOperatorAuthorization` | `de.MsgRevokeDelegateAuthorization` |
| `td.MsgReclaimTrustDepositYield` | Removed |

New messages: `ac.MsgSetParticipationExclusion`, `co.MsgSetSponsor`, `de.MsgGrantSponsorship`, `de.MsgRevokeSponsorship`, `di.MsgRevokeDigest`, `gf.MsgAcceptGovernanceFrameworkVersion`, `gf.MsgAcceptCorporationGovernanceFramework`, `td.MsgSetCorporationExclusion`, `vs.MsgRegisterVerifiableService`, `vs.MsgUpdateVerifiableService`, `vs.MsgRotateVerifiableIdentifier`, `xr.MsgRescaleExchangeRate`, `ds.MsgUpdateParams`, `vs.MsgUpdateParams` and the three `poa` messages. The full list is in the [message catalog](../../reference/network/message-catalog.md).

## Field changes

- The signing account is `signer` in every VPR module. It replaces `authority` and `operator`. `poa` `MsgAddValidator` and `MsgRemoveValidator` keep `authority`.
- A delegable message also names the `corporation` it acts for.
- `MsgUpdateParams` takes `keys`, the names of the parameters to change. Only those are written.
- `Corporation.did` and `Ecosystem.did` are replaced by `vs_id`, the id of a verifiable service entry.
- `MsgCreateCorporation` takes `vid` instead of `did`, `ngf_version` for the accepted network framework, and optional VS account fields. `MsgCreateEcosystem` and `MsgUpdateEcosystem` take `vs_id` instead of `did`.
- `Ecosystem.corporation_id` and every `modified` field are removed.
- `MsgStartOnboarding`, `MsgSelfCreateAccreditation` and `MsgCreateRootAccreditation` take `vs_id` instead of `did`, and have no `vs_operator` fields. The first two name the validator with `validator_accreditation_id`.
- The fee discounts of `MsgValidateOnboarding` are decimals from 0 to 1, not integers up to 10000.
- `MsgSlashParticipationTrustDeposit` names the participation (`vs_id`, `schema_id`, `role`) and takes `percent` and `exclude`, instead of `id`, `amount` and `reason`. `td.MsgSlashTrustDeposit` takes `percent` and `exclude`. `MsgRepaySlash` takes the same three participation fields, or none for a network slash, and no amount.
- The two exchange messages take `exchange_id` instead of `id`, a mandatory `schema_id`, and name each party by accreditation or by `vs_id`.
- `MsgIncreaseActiveGovernanceFrameworkVersion` takes `acceptance_grace`, and `network` for the network framework.
- `MsgStoreDigest` takes `vs_id` and the raw digest bytes.
- In credential schemas, `*_validation_validity_period` becomes `*_accreditation_validity_period`.
- In exchange rate authorizations, `operator` becomes `feeder`. `MsgCreateExchangeRate` has no `state`. `MsgUpdateExchangeRate` takes `rate_scale` and `rate_scale_set`.
- A trust deposit holds `tu`, `fiat_cost`, `unrepaid_slash`, `unrepaid_fiat` and `excluded` instead of shares and deposit amounts.

## REST routes

| v4 route | v5 |
| --- | --- |
| `/pp/v1/get/{id}` | `/ac/v1/get?id=` |
| `/pp/v1/list` | `/ac/v1/list?vs_id=` |
| `/pp/v1/beneficiaries` | `/ac/v1/beneficiaries`, with new parameters. `schema_id` is mandatory |
| `/pp/v1/params` | `/ac/v1/params` |
| `/pp/v1/session/get/{id}`, `/pp/v1/list_session` | Removed. Read the exchange events |
| `/co/v1/list`, `/ec/v1/list`, `/cs/v1/list`, `/gf/v1/list`, `/xr/v1/list` | Removed. Use an indexer, or read one entry by id |
| `/td/v1/get/{corporation_id}` | `/td/v1/get?corporation_id=` |
| `/de/v1/authz/get/{id}` | `/de/v1/authz/get?corporation_id=&delegate=` |
| `/de/v1/vs-authz/get/{id}`, `/de/v1/vs-authz/list` | Removed. Read the service entry with `/vs/v1/get` |
| `/di/v1/get?digest=` | The `digest` is now the raw digest bytes in base64, not an SRI string |
| `/de/v1/authz/list` | `corporation_id` is mandatory. The `operator` filter is removed |
| `/xr/v1/get` | `state` is a boolean. `expires` replaces `expire_ts` |

All new routes are in [node API](../../reference/network/node-api.md).

## Events

Event names follow the spec method names, and attribute names follow the spec fields. A message run through a proposal carries `msg`.

| v4 event | v5 event |
| --- | --- |
| `start_participant_op` | `start_onboarding` |
| `renew_participant_op` | `renew_onboarding` |
| `set_participant_op_to_validated` | `validate_onboarding` |
| `cancel_participant_op_last_request` | `withdraw_onboarding_request` |
| `create_root_participant` | `create_root_accreditation` |
| `create_participant` | `self_create_accreditation` |
| `set_participant_effective_until` | `set_accreditation_effective_until` |
| `revoke_participant` | `revoke_accreditation` |
| `slash_participant_trust_deposit` | `slash_participation_trust_deposit` |
| `create_update_csps` | `credential_issuance`, `credential_presentation` |
| `repay_participant_slashed_trust_deposit`, `repay_slashed_trust_deposit` | `repay_slash` |
| `grant_operator_authorization` | `grant_delegate_authorization` |
| `revoke_operator_authorization` | `revoke_delegate_authorization` |
| `grant_vs_operator_authorization`, `update_vs_operator_authorization` | `set_vs_account_authorization` |
| `revoke_vs_operator_authorization` | `revoke_vs_account_authorization` |
| `add_gf_document` | `add_governance_framework_document` |
| `increase_active_gf_version` | `increase_active_governance_framework_version` |
| `grant_exchange_rate_authz`, `revoke_exchange_rate_authz` | `grant_exchange_rate_authorization`, `revoke_exchange_rate_authorization` |
| `update_params` | `update_module_parameters` (`ac`: `update_accreditation_module_parameters`) |
| `reclaim_trust_deposit_yield`, `yield_distribution`, `yield_transfer`, `burn_ecosystem_slashed_trust_deposit`, `adjust_trust_deposit`, `operator_authorization_updated`, `vs_operator_authorization_updated` | Removed |

The `fees` and `deposit` attributes of `start_participant_op` are `onboarding_fees` and `onboarding_deposit` in `start_onboarding`. The events of methods that charge a creation fee carry it as `creation_fee`. See [events](../../reference/network/events.md).

## Signing

- Register the v5 converters of `@verana-labs/verana-types/signing`. The v4 `pp` converters match no message.
- Two `gf` amino type names are shorter: `verana/x/gf/MsgAddGFDocument` and `verana/x/gf/MsgIncreaseActiveGFVersion`. The old names are refused with code 4.
- In the TypeScript package, every 64-bit integer is a `Long`, not a `number`. In `toJSON` output, 64-bit values and duration seconds are strings.
- The sign document rules are on [input forms](../../reference/network/input-forms.md#sign-with-amino-json).

## Fees

- A transaction pays `gas_limit × network gas price`, in `uvna` only. The declared fee is a maximum.
- Validators apply no local minimum gas price.
- A fee-granted transaction has a gas cap per message type.
- A corporation pays only for its own messages.
- Simulate a fee-granted transaction with the fee granter set.

See [fees](../../reference/network/fees.md).

## Work by client type

- **Frontend:** move to the `ac`, `vs` and `de` routes, and send `signer` and `corporation` in every delegable message. Build lists from an indexer.
- **Indexer:** subscribe to the new event types. Store exchange records from `credential_issuance` and `credential_presentation`, because the chain keeps none. Serve the lists that the node no longer has.
- **Resolver:** read identifiers from verifiable service entries (`vid`), not from `did` fields, and accreditations from `/ac/v1/*`. After a rotation, the `rotate_verifiable_identifier` event is the only record of the former identifier. It counts as evidence only until `transition_until`, and for anchored schemas only for credentials issued before the rotation.
