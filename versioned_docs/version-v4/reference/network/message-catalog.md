---
title: Message catalog
description: Every message of the Verifiable Public Registry, its signer model and the surface through which you normally send it.
sidebar_position: 1
---

# Message catalog

These are the transaction messages of the nine registry modules of node v0.10.8, together with the module calls of the specification.

Almost every message executes on behalf of a corporation. It names the corporation's policy address and is signed by one account, the **operator**, that the corporation has authorized for that message type. A VS Agent can send a few messages under a VS operator authorization, which is scoped to one participant entry. The other messages belong to network governance or are internal module calls.

Surfaces: **FE** the Verana Frontend, **Agent** the VS Agent on its own, **MCP** the Verana MCP server, **CLI** `veranad` (which can send every transaction message), **Gov** a governance proposal.

## Corporation (`co`)

| Spec | Message | Signer | Surface |
|---|---|---|---|
| MOD-CO-MSG-1 | `MsgCreateCorporation` | any account; creates the group, the policy and the corporation | FE, MCP |
| MOD-CO-MSG-2 | `MsgUpdateCorporation` (DID) | operator | FE, MCP |
| MOD-CO-MSG-3 | `MsgUpdateParams` | governance | Gov |

## Ecosystem (`ec`)

| Spec | Message | Signer | Surface |
|---|---|---|---|
| MOD-ES-MSG-1 | `MsgCreateEcosystem` | operator | FE, MCP |
| MOD-ES-MSG-2 | `MsgUpdateEcosystem` (DID) | operator | FE, MCP |
| MOD-ES-MSG-3 | `MsgArchiveEcosystem` (archive or unarchive) | operator | FE, MCP |
| MOD-ES-MSG-4 | `MsgUpdateParams` | governance | Gov |

## Governance framework (`gf`)

Polymorphic: with `ecosystem_id` the message edits an ecosystem governance framework (the corporation must control the ecosystem), without it the corporation's own governance framework.

| Spec | Message | Signer | Surface |
|---|---|---|---|
| MOD-GF-MSG-1 | `MsgAddGovernanceFrameworkDocument` | operator | FE, MCP |
| MOD-GF-MSG-2 | `MsgIncreaseActiveGovernanceFrameworkVersion` | operator | FE, MCP |
| none | `MsgUpdateParams` | governance | Gov |

## Credential schema (`cs`)

| Spec | Message | Signer | Surface |
|---|---|---|---|
| MOD-CS-MSG-1 | `MsgCreateCredentialSchema` | operator of the corporation that controls the ecosystem | FE, MCP |
| MOD-CS-MSG-2 | `MsgUpdateCredentialSchema` (validity periods only) | operator | FE, MCP |
| MOD-CS-MSG-3 | `MsgArchiveCredentialSchema` (archive or unarchive) | operator | FE, MCP |
| MOD-CS-MSG-4 | `MsgUpdateParams` | governance | Gov |

## Participant (`pp`)

| Spec | Message | Signer | Surface |
|---|---|---|---|
| MOD-PP-MSG-1 | `MsgStartParticipantOP` | operator of the applicant | FE, Agent, MCP |
| MOD-PP-MSG-2 | `MsgRenewParticipantOP` | operator of the applicant | FE, Agent, MCP |
| MOD-PP-MSG-3 | `MsgSetParticipantOPToValidated` | operator of the validator corporation, or the VS operator of the validator entry | FE, Agent, MCP |
| MOD-PP-MSG-6 | `MsgCancelParticipantOPLastRequest` | operator of the applicant | FE, MCP |
| MOD-PP-MSG-7 | `MsgCreateRootParticipant` | operator of the ecosystem controller | FE, MCP |
| MOD-PP-MSG-8 | `MsgSetParticipantEffectiveUntil` | operator of the validator corporation; for a root or self-created entry, of the owner | FE, MCP |
| MOD-PP-MSG-9 | `MsgRevokeParticipant` | operator of an ancestor validator, the ecosystem controller or the owner | FE, MCP |
| MOD-PP-MSG-10 | `MsgCreateOrUpdateParticipantSession` | VS operator of the paying entry; an operator authorization cannot grant it | Agent, MCP |
| MOD-PP-MSG-11 | `MsgUpdateParams` | governance | Gov |
| MOD-PP-MSG-12 | `MsgSlashParticipantTrustDeposit` | operator of an ancestor validator or the ecosystem controller | FE, MCP |
| MOD-PP-MSG-13 | `MsgRepayParticipantSlashedTrustDeposit` | operator of the owner | FE, MCP |
| MOD-PP-MSG-14 | `MsgSelfCreateParticipant` (OPEN mode) | operator | FE, Agent, MCP |
| MOD-PP-MSG-15 | `MsgTriggerResolver` | VS operator of the entry, or operator of an ancestor validator corporation | Agent, MCP |

## Trust deposit (`td`)

| Spec | Message | Signer | Surface |
|---|---|---|---|
| MOD-TD-MSG-1 | Adjust trust deposit | module call | internal |
| MOD-TD-MSG-2 | `MsgReclaimTrustDepositYield` | operator | MCP (not offered by the v4 frontend; yield is a v5 topic) |
| MOD-TD-MSG-4 | `MsgUpdateParams` | governance | Gov |
| MOD-TD-MSG-5 | `MsgSlashTrustDeposit` (network level) | governance | Gov |
| MOD-TD-MSG-6 | `MsgRepaySlashedTrustDeposit` | operator | FE, MCP |
| MOD-TD-MSG-7 | Burn ecosystem slashed deposit | module call | internal |

## Delegation (`de`)

| Spec | Message | Signer | Surface |
|---|---|---|---|
| MOD-DE-MSG-1, 2 | Grant or revoke fee allowance | module call, from the operator authorization messages | internal |
| MOD-DE-MSG-3 | `MsgGrantOperatorAuthorization` | the corporation through a group proposal, or an authorized operator | FE, MCP |
| MOD-DE-MSG-4 | `MsgRevokeOperatorAuthorization` | same | FE, MCP |
| MOD-DE-MSG-5, 6, 9 | Grant, revoke, sync VS operator authorization | module call, from the participant messages that declare a VS operator | internal |
| none | `MsgUpdateParams` | governance | Gov |

## Digest (`di`)

| Spec | Message | Signer | Surface |
|---|---|---|---|
| MOD-DI-MSG-1 | `MsgStoreDigest` | operator, or a module call | MCP |
| none | `MsgUpdateParams` | governance | Gov |

A VS Agent does not send `MsgStoreDigest`. It passes the digest of each credential it issues in `MsgCreateOrUpdateParticipantSession`, and the chain stores it through a module call.

## Exchange rate (`xr`)

| Spec | Message | Signer | Surface |
|---|---|---|---|
| MOD-XR-MSG-1 | `MsgCreateExchangeRate` | governance | Gov |
| MOD-XR-MSG-2 | `MsgUpdateExchangeRate` | authorized rate operator | CLI |
| MOD-XR-MSG-3 | `MsgSetExchangeRateState` | governance | Gov |
| MOD-XR-MSG-4, 5 | `MsgGrantExchangeRateAuthorization`, `MsgRevokeExchangeRateAuthorization` | governance | Gov |
| none | `MsgUpdateParams` | governance | Gov |

## The authorization checks behind every delegable message

1. The corporation named in the message must be the policy address of a registered corporation.
2. An operator authorization must exist for that corporation, that operator and that message type, within its expiration and spend limit.
3. Fees are paid by the signer, or by the corporation when the transaction names its policy address as fee granter and a fee grant covers the message type.

Three messages also work under a VS operator authorization for the participant entry in play: `MsgSetParticipantOPToValidated`, `MsgTriggerResolver` and `MsgCreateOrUpdateParticipantSession`. The session message works only that way.

Details: VPR specification, section `AUTHZ-CHECK`.
