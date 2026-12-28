---
title: Design the fee model
description: "Validation, issuance and verification fees along the tree, discounts, beneficiaries preview, pricing assets, and what the deposit does to every fee."
sidebar_position: 50
persona: ecosystem-builder
surface: frontend, indexer
verified_on: pending (testnet v4)
---

# Design the fee model

Fees are set on accreditations, not on the ecosystem: the root sets what the ecosystem charges, each grantor what it charges in its branch, each issuer what it charges holders and verifiers of its credentials. The registry sums them along the tree at payment time.

## The three fees

| Fee | Set on | Paid by | When |
|---|---|---|---|
| Validation | the validator's accreditation | the applicant | escrowed at application, paid to the validator on validation |
| Issuance | every accreditation above the issuer | the issuer | per credential issued |
| Verification | every accreditation above the verifier, the issuer of the credential and every accreditation above that issuer, each paid once | the verifier | per credential verified |

A validator can grant a discount on issuance and verification fees when it first validates an applicant. The discount of the paying issuer or verifier applies to every fee in the payment.

## What is added on top

On each issuance or verification payment, with the testnet values:

- the recipient gets 95 percent of its fee in its account;
- the payer adds 5 percent of the fee to the recipient's trust deposit, and another 5 percent to its own;
- when the payment names a user agent, the payer adds a 10 percent reward for it;
- when it names a wallet agent, the payer adds another 10 percent.

So a fee of 15 costs the payer about 15.75, or about 18.75 when both a user agent and a wallet agent take part. The network sets these rates.

A validation fee works the same way: the applicant pays 5 percent on top, which goes to its own trust deposit, and 5 percent of the fee goes to the validator's trust deposit.

## Preview the distribution

```bash
curl -s 'https://idx.testnet.verana.network/v4/participant/beneficiaries?issuer_participant_id=<id>' | jq
```

The frontend shows the distribution on the participant card, for schemas priced in the native coin.

## Pricing asset

The schema fixes it at creation. The native coin is what the frontend supports for paid actions today. Trust units protect an ecosystem against coin price swings and need an exchange rate maintained by network governance; fiat records the obligation and settles off chain. Both are browsable in the frontend but not yet payable there.

## Change fees

The fees of an accreditation are set once: by the validator at the first validation, or by the owner at creation for a root or a self-created entry. A renewal cannot change them.

To change them, you need a new accreditation. For a root, set an end date on the current one and create a new root from that date. Entries under the old root keep its fees until they join again under the new one. See [one accreditation at a time](./31-root-participants-grantors.md#one-accreditation-at-a-time).

## Next

- Understand: [The business model](../../understand/ecosystems/business-model.md).
- Specification: VPR v4, Participant sessions, `MOD-PP-QRY-4`, Exchange Rate module.
