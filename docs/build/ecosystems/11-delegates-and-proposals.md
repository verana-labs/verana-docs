---
title: Delegates and proposals
description: "Act for a corporation through a group proposal, or grant a delegate the message types it needs."
sidebar_position: 11
persona: ecosystem-builder
surface: cli
verified_on: local v5 chain 2026-12-28
---

# Delegates and proposals

A corporation acts in two ways. Its group votes on a proposal. Or a delegate that the group authorized signs alone. Think of a company: the board votes on important things, and the office manager pays the daily bills.

Most operation messages take the corporation (its policy address) and a signer. The signer is a delegate, or the policy account itself through a proposal. A few messages are proposal only, such as setting a sponsor, granting a sponsorship and rotating an identifier.

## Goal

A delegate that runs the trade council's daily operations, granted through a proposal.

## Prerequisites

- A [corporation](./10-create-corporation.md) with `CORP` and `CORP_ID` set.
- A `trade-ops` key. Alice and Bob funded: they pay the fees of their group transactions.

## Steps

### 1. Write the message

Build the message with `--generate-only` and keep its JSON:

```bash
veranad tx de grant-delegate-authz "$(veranad keys show trade-ops -a)" \
  --corporation "$CORP" --from "$CORP" \
  --msg-types create-ecosystem --msg-types update-ecosystem --msg-types archive-ecosystem \
  --msg-types add-governance-framework-document --msg-types increase-active-governance-framework-version \
  --msg-types accept-governance-framework-version \
  --msg-types create-credential-schema --msg-types update-credential-schema --msg-types archive-credential-schema \
  --msg-types create-root-accreditation --msg-types validate-onboarding \
  --msg-types set-accreditation-effective-until --msg-types revoke-accreditation \
  --msg-types slash-participation-trust-deposit --msg-types set-participation-exclusion \
  --msg-types register-verifiable-service --msg-types update-verifiable-service --msg-types trigger-resolver \
  --msg-types update-corporation --msg-types store-digest --msg-types revoke-digest \
  --msg-types grant-delegate-authorization --msg-types revoke-delegate-authorization \
  --msg-types revoke-sponsorship \
  --expiration 2027-12-31T00:00:00Z \
  --feegrant-spend-limit 200000000uvna \
  --generate-only --chain-id "$CHAIN_ID" --node "$NODE" \
  | jq '.body.messages[0]' > grant.json
```

Grant only the types the delegate needs. `--feegrant-spend-limit` makes the corporation pay this delegate's network fees, up to that amount. `--authz-spend-limit` caps the funds the delegate's operations may spend. A period on either limit needs `--expiration`. A period on the fee limit also needs `--authz-spend-limit` and `--authz-spend-limit-period`.

`AcceptCorporationGovernanceFramework`, `RecordCredentialIssuance` and `RecordCredentialPresentation` cannot be delegated this way.

### 2. Submit, vote, execute

```bash
jq -n --arg p "$CORP" --arg a "$(veranad keys show alice -a)" --slurpfile m grant.json \
  '{group_policy_address:$p, messages:$m, metadata:"", title:"Grant delegate", summary:"Grant trade-ops", proposers:[$a]}' \
  > proposal.json

veranad tx group submit-proposal proposal.json --from alice "${TX[@]}"
# read proposal_id from the EventSubmitProposal event
veranad tx group vote <proposal-id> "$(veranad keys show alice -a)" VOTE_OPTION_YES "" --from alice "${TX[@]}"
veranad tx group vote <proposal-id> "$(veranad keys show bob -a)" VOTE_OPTION_YES "" --from bob "${TX[@]}"
veranad tx group exec <proposal-id> --from alice "${TX[@]}"
```

A successful execution emits `EventExec` with `PROPOSAL_EXECUTOR_RESULT_SUCCESS`, and here `grant_delegate_authorization`. A failed message gives `PROPOSAL_EXECUTOR_RESULT_FAILURE`, and the reason is in the `logs` attribute. The group transaction itself still succeeds, so always read the result.

This proposal flow works for any corporation message.

### 3. Let the delegate accept the corporation framework

A delegate must accept the active version of the corporation's governance framework before its first action. It signs this alone:

```bash
veranad tx gf accept-corporation-gf "$CORP_ID" 1 --from trade-ops --fee-granter "$CORP" "${TX[@]}"
```

The delegate now uses the delegate path: its own key as `--from`, the corporation as an argument, and `--fee-granter "$CORP"` when the corporation pays. A transaction whose fee another account pays has a gas limit per message type, so use `--gas auto` as `TX` does.

### 4. Change or remove a delegate

A delegate with `grant-delegate-authorization` can grant others, and one with `revoke-delegate-authorization` can revoke them:

```bash
veranad tx de revoke-delegate-authz <grantee> --corporation "$CORP" --from trade-ops --fee-granter "$CORP" "${TX[@]}"
```

Revoking also removes the fee allowance. A new grant replaces the earlier one for the same grantee.

## Verify

```bash
veranad query de get-delegate-authorization "$CORP_ID" "$(veranad keys show trade-ops -a)" "${Q[@]}"
```

```json
{
  "delegate_authorization": {
    "corporation_id": "4",
    "msg_types": ["MSG_TYPE_CREATE_ECOSYSTEM", "..."],
    "expiration": "2027-12-31T00:00:00Z",
    "accepted_cgf_version": 1
  }
}
```

`veranad query de list-delegate-authorizations "$CORP_ID"` lists all of them.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `must accept version 1 of the governance framework of corporation 4: governance framework version not accepted` (gf 1112) | the delegate has not accepted the active version | run `accept-corporation-gf` with that delegate |
| `delegate authorization not found for this corporation/delegate pair` (de 1105) | the signer is not a delegate | grant it, or check `--from` |
| `delegate authorization does not include requested message type` (de 1107) | the type is missing | grant again with the full list |
| `grantee must not be the signer`, `grantee is a VS account of the corporation`, `... own policy_address` | these accounts cannot be delegates | use a separate key |
| `expiration must be set with a spend limit period` | a period without an expiration | add `--expiration` |
| `delegate authorization not found for this corporation/grantee pair` (de 1109) | revoking a grant that does not exist | check the grantee |

## In the frontend

The draft describes a proposals page to compose, list and vote on proposals (yes, no, abstain, veto), execute and withdraw them, and a delegates tab on the corporation page.

## Next

- [Governance frameworks and acceptances](./12-corporation-governance.md).
- Spec: [Grant Delegate Authorization](https://verana-labs.github.io/verifiable-trust-vpr-spec/#mod-de-msg-3-grant-delegate-authorization).
