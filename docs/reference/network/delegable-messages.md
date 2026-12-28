---
title: Delegable messages
description: The MsgType values, and which of them a delegate or a VS account can send.
---

# Delegable messages

A delegable message is one that a corporation lets another account sign. The corporation names the message types with `MsgType` values. Think of a company that gives one employee the right to sign onboardings and nothing else.

There are two ways to delegate:

- **Delegate authorization.** The corporation grants an account a list of message types. The account acts across the corporation.
- **VS account terms.** The service entry of the corporation names one VS account and its message types. The account acts only for that entry and the accreditations that point to it.

One account cannot use both for the same corporation.

The corporation can send every message below through a passed proposal of its own group, except the two record messages and Accept Corporation Governance Framework. On that path no authorization, spend limit or fee allowance applies.

A delegate must first accept the corporation's governance framework with `MsgAcceptCorporationGovernanceFramework`.

## MsgType values

Each value names the message `Msg<value>`. In JSON the value is written `MSG_TYPE_` plus the name in capitals, for example `MSG_TYPE_START_ONBOARDING`. On the command line it is written without the prefix, in kebab case: `start-onboarding`. The numbers are stable.

| # | Value | Delegate | VS account | Corporation by proposal |
|---|---|---|---|---|
| 1 | `UpdateCorporation` | yes | no | yes |
| 2 | `CreateEcosystem` | yes | no | yes |
| 3 | `UpdateEcosystem` | yes | no | yes |
| 4 | `ArchiveEcosystem` | yes | no | yes |
| 5 | `AddGovernanceFrameworkDocument` | yes | no | yes |
| 6 | `IncreaseActiveGovernanceFrameworkVersion` | yes | no | yes |
| 7 | `CreateCredentialSchema` | yes | no | yes |
| 8 | `UpdateCredentialSchema` | yes | no | yes |
| 9 | `ArchiveCredentialSchema` | yes | no | yes |
| 10 | `StartOnboarding` | yes | no | yes |
| 11 | `RenewOnboarding` | yes | no | yes |
| 12 | `ValidateOnboarding` | yes | yes | yes |
| 13 | `WithdrawOnboardingRequest` | yes | no | yes |
| 14 | `CreateRootAccreditation` | yes | no | yes |
| 15 | `SetAccreditationEffectiveUntil` | yes | no | yes |
| 16 | `RevokeAccreditation` | yes | no | yes |
| 17 | `RecordCredentialIssuance` | no | yes | no |
| 18 | `SlashParticipationTrustDeposit` | yes | no | yes |
| 19 | `SelfCreateAccreditation` | yes | no | yes |
| 20 | `TriggerResolver` | yes | yes | yes |
| 21 | `RepaySlash` | yes | no | yes |
| 22 | `GrantDelegateAuthorization` | yes | no | yes |
| 23 | `RevokeDelegateAuthorization` | yes | no | yes |
| 24 | `StoreDigest` | yes | yes | yes |
| 25 | `RevokeDigest` | yes | yes | yes |
| 26 | `RegisterVerifiableService` | yes | no | yes |
| 27 | `UpdateVerifiableService` | yes | no | yes |
| 28 | `SetParticipationExclusion` | yes | no | yes |
| 29 | `RevokeSponsorship` | yes | no | yes |
| 30 | `AcceptGovernanceFrameworkVersion` | yes | no | yes |
| 31 | `AcceptCorporationGovernanceFramework` | fee allowance only | no | no |
| 32 | `RecordCredentialPresentation` | no | yes | no |

`AcceptCorporationGovernanceFramework` is signed by a delegate alone. No authorization lists it. It exists so that the corporation can pay its delegate's fee: the node adds it to the fee allowance that comes with a delegate authorization.

## What a list may hold

| List | Permitted values |
|---|---|
| Delegate authorization | All except 17, 31 and 32 |
| VS account terms of a service entry | 12, 17, 20, 24, 25 and 32 |
| Fee allowance | All, 31 included |
| Sponsorship | 2, 5, 7, 10, 11, 17, 21, 24, 26, 27 and 32 |

A delegate that holds `GrantDelegateAuthorization` can appoint other delegates. A delegate that holds `RegisterVerifiableService` or `UpdateVerifiableService` can appoint VS accounts and set their budgets. Grant these three with the same care as a signature on the company account.

## Messages that are never delegable

`MsgSetSponsor`, `MsgGrantSponsorship` and `MsgRotateVerifiableIdentifier` need a proposal of the corporation's group. Council messages need a council proposal. `MsgUpdateExchangeRate` is signed by the feeder. `MsgCreateCorporation` needs no authorization. A message cannot be passed on through `x/authz`: the chain refuses it.

## Specification

[Authorization and Fee Grants](https://verana-labs.github.io/verifiable-trust-vpr-spec/#authorization-and-fee-grants) and [MsgType](https://verana-labs.github.io/verifiable-trust-vpr-spec/#msgtype). How to grant a delegate: [Delegates and proposals](../../build/ecosystems/11-delegates-and-proposals.md).
