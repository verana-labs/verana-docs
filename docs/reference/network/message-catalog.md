---
title: Message catalog
description: Every v5 message, what it does, who signs it, its specification method and its command.
---

# Message catalog

Every message of the VPR modules of the v5 node, with its signer.

## Who signs

The signing account is in the field `signer`. The `poa` messages use other field names, noted in their table.

| Signer | Meaning |
|---|---|
| Delegate | An account that holds a delegate authorization from the corporation |
| VS account | The account of a verifiable service entry, under the terms stored on that entry |
| Corporation by proposal | The corporation's group policy account, when a proposal of its group passes |
| Council | The council account, when a council proposal passes |
| Any account | No authorization is needed |

A message with a delegate or VS account signer also names the `corporation` it acts for. See [Delegable messages](./delegable-messages.md) for the authorization rules. Method ids such as `MOD-AC-MSG-1` point to the [specification](https://verana-labs.github.io/verifiable-trust-vpr-spec/#method-list). A dash in the command column means the message has no command: it is sent as JSON in a group or council proposal.

## Corporation (`co`)

| Message | What it does | Signer | Method | Command |
|---|---|---|---|---|
| `MsgCreateCorporation` | Creates a corporation, its group, its first governance framework version and, with a `vid`, its service entry | Any account | MOD-CO-MSG-1 | `tx co create-corporation` |
| `MsgUpdateCorporation` | Points the corporation at another of its service entries | Delegate, or corporation by proposal | MOD-CO-MSG-2 | `tx co update-corporation` |
| `MsgSetSponsor` | Elects a sponsor, or clears it | Corporation by proposal | MOD-CO-MSG-4 | `tx co set-sponsor` |
| `MsgUpdateParams` | Updates the module parameters | Council | MOD-CO-MSG-3 | - |

## Verifiable service (`vs`)

| Message | What it does | Signer | Method | Command |
|---|---|---|---|---|
| `MsgRegisterVerifiableService` | Registers an identifier, with its VS account and terms | Delegate, or corporation by proposal | MOD-VS-MSG-1 | `tx vs register-verifiable-service` |
| `MsgUpdateVerifiableService` | Changes the VS account and its terms, or the reserved identifier | Delegate, or corporation by proposal | MOD-VS-MSG-2 | `tx vs update-verifiable-service` |
| `MsgRotateVerifiableIdentifier` | Swaps the identifier with the reserved one | Corporation by proposal | MOD-VS-MSG-3 | `tx vs rotate-verifiable-identifier` |
| `MsgUpdateParams` | Updates the module parameters | Council | MOD-VS-MSG-4 | - |

## Ecosystem (`ec`)

| Message | What it does | Signer | Method | Command |
|---|---|---|---|---|
| `MsgCreateEcosystem` | Creates an ecosystem with its first governance framework document | Delegate, or corporation by proposal | MOD-ES-MSG-1 | `tx ec create-ecosystem` |
| `MsgUpdateEcosystem` | Moves the ecosystem to another service entry | Delegate, or corporation by proposal | MOD-ES-MSG-2 | `tx ec update-ecosystem` |
| `MsgArchiveEcosystem` | Archives or restores an ecosystem | Delegate, or corporation by proposal | MOD-ES-MSG-3 | `tx ec archive-ecosystem` |
| `MsgUpdateParams` | Updates the module parameters | Council | MOD-ES-MSG-4 | - |

## Governance framework (`gf`)

| Message | What it does | Signer | Method | Command |
|---|---|---|---|---|
| `MsgAddGovernanceFrameworkDocument` | Adds a document to a framework version of an ecosystem, a corporation or the network | Delegate, or corporation by proposal. Council for the network framework | MOD-GF-MSG-1 | `tx gf add-governance-framework-document` |
| `MsgIncreaseActiveGovernanceFrameworkVersion` | Puts the next version in force, with a grace period | Delegate, or corporation by proposal. Council for the network framework | MOD-GF-MSG-2 | `tx gf increase-active-gf-version` |
| `MsgAcceptGovernanceFrameworkVersion` | Records that a corporation accepts the network framework or an ecosystem's framework | Delegate, or corporation by proposal | MOD-GF-MSG-3 | `tx gf accept-gf-version` |
| `MsgAcceptCorporationGovernanceFramework` | Records that a delegate accepts its corporation's framework | Delegate only | MOD-GF-MSG-4 | `tx gf accept-corporation-gf` |
| `MsgUpdateParams` | Updates the module parameters | Council | MOD-GF-MSG-5 | - |

## Credential schema (`cs`)

| Message | What it does | Signer | Method | Command |
|---|---|---|---|---|
| `MsgCreateCredentialSchema` | Creates a schema with its onboarding modes and declaration | Delegate, or corporation by proposal | MOD-CS-MSG-1 | `tx cs create-credential-schema` |
| `MsgUpdateCredentialSchema` | Changes validity periods, presentation period and verifier schemas | Delegate, or corporation by proposal | MOD-CS-MSG-2 | `tx cs update` |
| `MsgArchiveCredentialSchema` | Archives or restores a schema | Delegate, or corporation by proposal | MOD-CS-MSG-3 | `tx cs archive` |
| `MsgUpdateParams` | Updates the module parameters | Council | MOD-CS-MSG-4 | - |

## Accreditation (`ac`)

| Message | What it does | Signer | Method | Command |
|---|---|---|---|---|
| `MsgStartOnboarding` | Applies under a validator entry and escrows the fees and deposit | Delegate, or corporation by proposal | MOD-AC-MSG-1 | `tx ac start-onboarding` |
| `MsgRenewOnboarding` | Asks to renew a validated entry | Delegate, or corporation by proposal | MOD-AC-MSG-2 | `tx ac renew-onboarding` |
| `MsgValidateOnboarding` | Validates a pending onboarding and settles the escrow | Delegate, VS account of the validator's entry, or corporation by proposal | MOD-AC-MSG-3 | `tx ac validate-onboarding` |
| `MsgWithdrawOnboardingRequest` | Withdraws a pending request and refunds the escrow | Delegate, or corporation by proposal | MOD-AC-MSG-6 | `tx ac withdraw-onboarding-request` |
| `MsgCreateRootAccreditation` | Creates the root entry of a schema | Delegate, or corporation by proposal | MOD-AC-MSG-7 | `tx ac create-root` |
| `MsgSetAccreditationEffectiveUntil` | Changes the end of an entry's window | Delegate, or corporation by proposal | MOD-AC-MSG-8 | `tx ac set-effective-until` |
| `MsgRevokeAccreditation` | Revokes an entry | Delegate, or corporation by proposal | MOD-AC-MSG-9 | `tx ac revoke` |
| `MsgRecordCredentialIssuance` | Records a credential issuance and pays its fees | VS account only | MOD-AC-MSG-10 | `tx ac record-issuance` |
| `MsgSlashParticipationTrustDeposit` | Applies an ecosystem slash to a participation | Delegate, or corporation by proposal | MOD-AC-MSG-12 | `tx ac slash-participation-trust-deposit` |
| `MsgSetParticipationExclusion` | Excludes a participation, or lifts the exclusion | Delegate, or corporation by proposal | MOD-AC-MSG-13 | `tx ac set-participation-exclusion` |
| `MsgSelfCreateAccreditation` | Creates an issuer or verifier entry without a validator | Delegate, or corporation by proposal | MOD-AC-MSG-14 | `tx ac self-create` |
| `MsgTriggerResolver` | Asks resolvers to resolve a service again | Delegate, VS account, or corporation by proposal | MOD-AC-MSG-15 | `tx ac trigger-resolver` |
| `MsgRecordCredentialPresentation` | Records a credential presentation and pays its fees | VS account only | MOD-AC-MSG-16 | `tx ac record-presentation` |
| `MsgUpdateParams` | Updates the module parameters | Council | MOD-AC-MSG-11 | - |

## Trust deposit (`td`)

| Message | What it does | Signer | Method | Command |
|---|---|---|---|---|
| `MsgSlashTrustDeposit` | Applies a network slash to a corporation, with or without exclusion | Council | MOD-TD-MSG-5 | - |
| `MsgRepaySlash` | Repays a slash debt | Delegate, or corporation by proposal | MOD-TD-MSG-6 | `tx td repay-slash` |
| `MsgSetCorporationExclusion` | Excludes a corporation, or lifts the exclusion | Council | MOD-TD-MSG-8 | - |
| `MsgUpdateParams` | Updates the module parameters | Council | MOD-TD-MSG-4 | - |

## Distribution (`ds`)

| Message | What it does | Signer | Method | Command |
|---|---|---|---|---|
| `MsgUpdateParams` | Updates the module parameters | Council | MOD-DS-MSG-1 | - |

## Delegation (`de`)

| Message | What it does | Signer | Method | Command |
|---|---|---|---|---|
| `MsgGrantDelegateAuthorization` | Lets an account send listed messages for the corporation | Delegate that holds this message type, or corporation by proposal | MOD-DE-MSG-3 | `tx de grant-delegate-authz` |
| `MsgRevokeDelegateAuthorization` | Removes a delegate authorization | Delegate, or corporation by proposal | MOD-DE-MSG-4 | `tx de revoke-delegate-authz` |
| `MsgGrantSponsorship` | Declares a budget to pay for another corporation | Corporation by proposal | MOD-DE-MSG-10 | `tx de grant-sponsorship` |
| `MsgRevokeSponsorship` | Ends a sponsorship | Delegate, or corporation by proposal | MOD-DE-MSG-11 | `tx de revoke-sponsorship` |
| `MsgUpdateParams` | Updates the module parameters | Council | MOD-DE-MSG-12 | - |

## Digests (`di`)

| Message | What it does | Signer | Method | Command |
|---|---|---|---|---|
| `MsgStoreDigest` | Stores a digest under a service entry | Delegate, VS account of the entry, or corporation by proposal | MOD-DI-MSG-1 | `tx di store-digest` |
| `MsgRevokeDigest` | Revokes a digest | Delegate or VS account of the owner or of an active grantor above the issuer, delegate of the ecosystem's corporation, or corporation by proposal | MOD-DI-MSG-2 | `tx di revoke-digest` |
| `MsgUpdateParams` | Updates the module parameters | Council | MOD-DI-MSG-3 | - |

## Exchange rate (`xr`)

| Message | What it does | Signer | Method | Command |
|---|---|---|---|---|
| `MsgCreateExchangeRate` | Creates an exchange rate entry | Council | MOD-XR-MSG-1 | - |
| `MsgUpdateExchangeRate` | Pushes a new rate | The feeder account of the entry | MOD-XR-MSG-2 | `tx xr update-exchange-rate` |
| `MsgSetExchangeRateState` | Enables or disables an entry | Council | MOD-XR-MSG-3 | - |
| `MsgGrantExchangeRateAuthorization` | Names a feeder for an entry | Council | MOD-XR-MSG-4 | - |
| `MsgRevokeExchangeRateAuthorization` | Removes a feeder | Council | MOD-XR-MSG-5 | - |
| `MsgRescaleExchangeRate` | Changes the scale of a rate | Council | MOD-XR-MSG-7 | - |
| `MsgUpdateParams` | Updates the module parameters | Council | MOD-XR-MSG-6 | - |

## Validator set (`poa`)

The specification states that the council decides who validates. These messages are how the v5 node does it. They have no method id.

| Message | What it does | Signer | Signer field | Command |
|---|---|---|---|---|
| `MsgAddValidator` | Seats a validator | Council | `authority` | - |
| `MsgRemoveValidator` | Removes a validator | Council | `authority` | - |
| `MsgSelfRemoveValidator` | A validator removes itself. Its self-bond returns after the unbonding time | The validator operator account | `validator_address` | `tx poa self-remove-validator` |

## Group messages

A corporation and the council decide through the Cosmos SDK group module. Proposals, votes and executions are group messages (`tx group`). A council vote or proposal is made only by a proposal of the member corporation's own group.

## Methods that are not messages

Some specification methods run only inside another message: Mint Trust Units, Record Ecosystem Slash, Settle Exchange Fees, Grant and Revoke Fee Allowance, and Set and Revoke VS Account Authorization. No account can send them.
