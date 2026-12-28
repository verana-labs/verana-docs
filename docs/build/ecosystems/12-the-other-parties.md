---
title: Set up the supplier and the chamber
description: "Create the two other corporations of the story, each with one member and one delegate, so that you can play every part yourself."
sidebar_position: 12.5
persona: ecosystem-builder
surface: cli
verified_on: local v5 chain 2026-12-28
---

# Set up the supplier and the chamber

The next guides need two more corporations: a **supplier** that joins the ecosystem and a **chamber of commerce** that accredits issuers. On a real network they are other organisations, and each one runs its own commands. To try the guides alone, you play both.

## Goal

Two corporations with one member each, and a delegate for daily operations.

## Prerequisites

- [CLI set up](./05-get-started.md), and a [corporation](./10-create-corporation.md) created. This page reuses its `SRI` and `NGF` variables.

## Steps

### 1. Create the keys

Each party has a member (`admin`), a delegate (`ops`) and a VS account (`vs`):

```bash
for party in supplier chamber; do
  for role in admin ops vs; do veranad keys add "$party-$role"; done
done

veranad tx bank multi-send <funded-key> \
  "$(veranad keys show supplier-admin -a)" "$(veranad keys show chamber-admin -a)" \
  100000000uvna "${TX[@]}"
```

### 2. Create the corporation

Do steps 2 to 4 for the supplier, then again with `PARTY=chamber`.

```bash
PARTY=supplier

veranad tx co create-corporation \
  --members "{\"address\":\"$(veranad keys show "$PARTY-admin" -a)\",\"weight\":\"1\"}" \
  --decision-policy '{"@type":"/cosmos.group.v1.ThresholdDecisionPolicy","threshold":"1","windows":{"voting_period":"86400s","min_execution_period":"0s"}}' \
  --language en \
  --doc-url "https://$PARTY.example.com/cgf-v1.pdf" \
  --doc-digest-sri "$SRI" \
  --ngf-version "$NGF" \
  --vid "did:web:$PARTY.example.com" \
  --from "$PARTY-admin" "${TX[@]}"
```

Read `policy_address` and `corporation_id` from the `create_corporation` event, then fund the policy account:

```bash
PARTY_CORP=verana1<policy-address>

veranad tx bank send <funded-key> "$PARTY_CORP" 500000000uvna "${TX[@]}"
```

### 3. Grant the delegate

This list covers what both delegates do in the guides:

```bash
veranad tx de grant-delegate-authz "$(veranad keys show "$PARTY-ops" -a)" \
  --corporation "$PARTY_CORP" --from "$PARTY_CORP" \
  --msg-types register-verifiable-service --msg-types update-verifiable-service \
  --msg-types accept-governance-framework-version \
  --msg-types start-onboarding --msg-types renew-onboarding --msg-types withdraw-onboarding-request \
  --msg-types validate-onboarding --msg-types self-create-accreditation \
  --msg-types set-accreditation-effective-until \
  --msg-types store-digest --msg-types revoke-digest --msg-types repay-slash \
  --expiration 2027-12-31T00:00:00Z \
  --feegrant-spend-limit 100000000uvna \
  --generate-only --chain-id "$CHAIN_ID" --node "$NODE" \
  | jq '.body.messages[0]' > party-grant.json

jq -n --arg p "$PARTY_CORP" --arg a "$(veranad keys show "$PARTY-admin" -a)" --slurpfile m party-grant.json \
  '{group_policy_address:$p, messages:$m, metadata:"", title:"Grant delegate", summary:"Grant the delegate", proposers:[$a]}' \
  > party-proposal.json

veranad tx group submit-proposal party-proposal.json --exec try --from "$PARTY-admin" "${TX[@]}"
```

One member is enough here, so `--exec try` counts the proposer's signature as its vote and executes the proposal at once. Check that the transaction has an `EventExec` with `PROPOSAL_EXECUTOR_RESULT_SUCCESS`. This is also the short way to run every later proposal of the supplier.

### 4. Accept the framework

The delegate accepts the corporation's own framework before its first action:

```bash
veranad tx gf accept-corporation-gf <corporation-id> 1 \
  --from "$PARTY-ops" --fee-granter "$PARTY_CORP" "${TX[@]}"
```

### 5. Keep the ids

```bash
SUPPLIER=verana1<supplier-policy>
SUPPLIER_ID=5
CHAMBER=verana1<chamber-policy>
CHAMBER_ID=6
```

## Verify

```bash
veranad query de get-delegate-authorization "$SUPPLIER_ID" "$(veranad keys show supplier-ops -a)" "${Q[@]}"
veranad query de get-delegate-authorization "$CHAMBER_ID" "$(veranad keys show chamber-ops -a)" "${Q[@]}"
```

Both answers show `accepted_cgf_version` 1.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `EventExec` with `PROPOSAL_EXECUTOR_RESULT_FAILURE` | the message failed | read the reason in the `logs` attribute |
| `EventExec` is missing | the policy needs more votes, or `--exec try` is missing | vote and execute as in [guide 11](./11-delegates-and-proposals.md) |

## Next

- [Sponsor a corporation](./13-sponsor-a-corporation.md).
