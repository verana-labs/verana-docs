---
title: Sponsor a corporation
description: "Pay the operations of another corporation, within a budget you set, so it can join your ecosystem without holding tokens."
sidebar_position: 13
persona: ecosystem-builder
surface: cli
verified_on: local v5 chain 2026-12-30
---

# Sponsor a corporation

A sponsor pays for some operations of another corporation. The sponsored corporation keeps control of its own actions. A trade council can sponsor a small supplier so that the supplier can join without buying tokens.

## Goal

The trade council sponsors a supplier company, and the supplier elects it.

## Prerequisites

- The trade council, its delegate and members.
- A second corporation with a delegate that has a fee grant: [the supplier](./12-the-other-parties.md), with `SUPPLIER` (policy address) and `SUPPLIER_ID` set.

## Steps

### 1. The sponsor grants

Only a group proposal of the sponsor can grant a sponsorship. Build the message, then run the [proposal flow](./11-delegates-and-proposals.md):

```bash
veranad tx de grant-sponsorship "$SUPPLIER_ID" --from "$CORP" \
  --msg-types register-verifiable-service --msg-types update-verifiable-service \
  --msg-types start-onboarding --msg-types renew-onboarding \
  --msg-types record-credential-issuance --msg-types record-credential-presentation \
  --msg-types store-digest --msg-types repay-slash \
  --spend-limit 500000000uvna --period 720h --expiration <end-of-first-cycle> \
  --covers-fees --fee-spend-limit 20000000uvna \
  --generate-only --chain-id "$CHAIN_ID" --node "$NODE" \
  | jq '.body.messages[0]' > sponsorship.json
```

| Term | Meaning |
|---|---|
| `--msg-types` | the paying message types covered; all of them when absent |
| `--spend-limit` | the most the sponsor pays for operations, per period or in total |
| `--period` | the cycle of the limit; needs a spend limit and an expiration |
| `--expiration` | without a period, the end of the sponsorship; with a period, the end of the first cycle, after which it renews every period until you revoke it. For a cycle of 30 days, give a time about 30 days ahead, such as `2027-01-27T00:00:00Z` |
| `--covers-fees` | the sponsor also pays the network fees |
| `--fee-spend-limit` | the most it pays in network fees, per period or in total; unlimited when absent |

A later grant may only raise the terms. To lower them, revoke and grant again.

### 2. The sponsored corporation elects the sponsor

A sponsorship does nothing until the sponsored corporation chooses it, through its own proposal:

```bash
veranad tx co set-sponsor "$CORP_ID" --from "$SUPPLIER" \
  --generate-only --chain-id "$CHAIN_ID" --node "$NODE" \
  | jq '.body.messages[0]' > setsponsor.json
```

The supplier runs it as a proposal of its own, as in [step 3 of its setup](./12-the-other-parties.md#3-grant-the-delegate).

A corporation has one elected sponsor at a time. `set-sponsor 0` clears the choice.

### 3. See who pays

While the sponsorship covers the operation and the sponsor has enough balance, the sponsor pays. Otherwise the sponsored corporation pays as usual. Here is what the sponsor pays:

- with `--covers-fees`, the network fees of every transaction that the supplier pays for through a fee grant (`--fee-granter "$SUPPLIER"`), whatever the message type. The supplier's own limits still apply;
- creation fees, onboarding escrows, exchange fees, user agent rewards and slash repayments of the covered types.

The sponsor never receives trust units: those of the supplier's own operations belong to the supplier. An escrow that is refunded goes back to the account that funded it. Money paid to the sponsored corporation goes to its sponsor.

In [join an ecosystem](./35-join-an-ecosystem.md) the supplier starts an onboarding process with 105 VNA of escrow. The council pays it: `remaining_spend` goes from 500 VNA to 395 VNA. A refund returns the money to the council and does not raise `remaining_spend` again.

### 4. Revoke

The next guides use this sponsorship. Run this step only when you want to end it. After it, `get-sponsorship` in [Verify](#verify) answers `not found`, and the supplier pays for itself.

```bash
veranad tx de revoke-sponsorship "$SUPPLIER_ID" --corporation "$CORP" \
  --from trade-ops --fee-granter "$CORP" "${TX[@]}"
```

The revocation also clears the supplier's election (`sponsor_cleared: true` in the event).

## Verify

```bash
veranad query de get-sponsorship "$CORP_ID" "$SUPPLIER_ID" "${Q[@]}"
veranad query de list-sponsorships "$CORP_ID" "${Q[@]}"
veranad query co get-corporation "$SUPPLIER_ID" "${Q[@]}" | jq .corporation.sponsor_corporation_id
```

```json
{
  "sponsorship": {
    "sponsor_corporation_id": "4",
    "sponsored_corporation_id": "5",
    "spend_limit": [{ "denom": "uvna", "amount": "500000000" }],
    "remaining_spend": [{ "denom": "uvna", "amount": "500000000" }],
    "period": "2592000s",
    "covers_fees": true
  }
}
```

The indexer records when a sponsor could not pay (`IDX-DE-QRY` in the [indexer specification](../../reference/specifications.md)).

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| proposal result `corporation 4 holds no active sponsorship for corporation 5: invalid sponsor` (co 1120) | elected before a grant | grant first |
| `MSG_TYPE_GRANT_DELEGATE_AUTHORIZATION is not permitted in this list` (de 1101) | that type cannot be sponsored | remove it |
| proposal result `period must be unchanged: sponsorship terms can only be raised` (de 1125) | a grant that lowers or changes terms | revoke, then grant |
| `... does not act for corporation 4: a corporation pays transaction fees only for messages that act for it` | a sponsorship grant sent by a delegate with `--fee-granter` | use a proposal |

## In the frontend

The draft describes a sponsorship tab on the corporation page, to grant, elect and revoke sponsorships.

## Next

- [Register a verifiable service](./14-register-a-verifiable-service.md).
- Spec: [Grant Sponsorship](https://verana-labs.github.io/verifiable-trust-vpr-spec/#mod-de-msg-10-grant-sponsorship).
- Understand: [sponsored corporations](../../understand/ecosystems/sponsored-corporations.md).
