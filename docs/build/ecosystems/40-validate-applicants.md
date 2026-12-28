---
title: Validate applicants
description: "Check an applicant over a trusted channel, validate its pending entry, set its fees and end date, and handle renewals."
sidebar_position: 40
persona: ecosystem-builder
surface: cli
verified_on: local v5 chain 2026-12-28
---

# Validate applicants

A validator answers pending onboarding requests under its own entry. The chain records the decision. The checks themselves happen off chain, over a trusted channel.

## Goal

The chamber validates the supplier's issuer entry, then validates its renewal.

## Prerequisites

- A validator entry you hold, and a [pending entry](./35-join-an-ecosystem.md) under it.
- A delegate with `validate-onboarding`, or a VS account of your entry that has it.
- For step 5, a delegate with `set-accreditation-effective-until`.

## Steps

### 1. Find pending requests

Listing them is an indexer function (`IDX-AC-QRY` in the [indexer specification](../../reference/specifications.md)). On the node, read one by id:

```bash
veranad query ac get "$ENTRY" "${Q[@]}"
```

### 2. Check the applicant on the trusted channel

The exchange is defined by the VT specification. The applicant opens a channel bound to its DID and sends an `onboarding-request` with its `accreditation_id`. Check through your indexer that:

- the entry exists and is pending;
- its validator is one of your entries;
- the identifier of the entry's service is the DID the channel authenticated. This is the applicant's proof of control. No other proof is required.

Then ask for whatever your governance framework requires: forms, documents, presentations of credentials. When you record a summary of the process, keep its digest.

### 3. Validate

The two numbers are the issuance and verification fee discounts, from 0 to 1. An issuance discount applies only to an `ISSUER_GRANTOR` or `ISSUER` entry, and a verification discount only to a `VERIFIER_GRANTOR` or `VERIFIER` entry: pass 0 otherwise. Under a grantor, an entry gets at most the discount of the grantor.

```bash
veranad tx ac validate-onboarding "$CHAMBER" "$ENTRY" 0 0 \
  --from chamber-vs --fee-granter "$CHAMBER" "${TX[@]}"
```

Flags:

| Flag | Use |
|---|---|
| `--effective-until` | the end of the window, in whole seconds, not after the onboarding expiration (default) |
| `--validation-fees`, `--issuance-fees`, `--verification-fees` | the agreed fees of the entry; on a renewal, the values the entry already has |
| `--onboarding-summary-digest` | SRI digest of your summary, in the schema's digest algorithm |

The onboarding expires after the schema's validity period for the role. The escrow is settled at once: you receive 95 of 100 VNA, and 5 VNA is added to your trust deposit as trust units. The applicant's 5 VNA surcharge becomes its trust units. The events are `mint_trust_units` and `validate_onboarding`.

### 4. Validate renewals

The applicant [renews](./35-join-an-ecosystem.md#4-renew-a-validated-entry) its entry. A renewal is a pending entry that already has a window. Validate it the same way, and repeat the fees and discounts of the entry: pass the same two discounts and the same fee flags (a fee flag you leave out counts as 0). A different value is refused. The new expiration is the previous expiration plus the validity period.

### 5. Shorten or extend the window

The validator of an onboarded entry can set its end, up to the onboarding expiration:

```bash
veranad tx ac set-effective-until "$CHAMBER" "$ENTRY" 2028-06-30T00:00:00Z \
  --from chamber-ops --fee-granter "$CHAMBER" "${TX[@]}"
```

For a self-created entry the owner does this, up to the root's end.

## Verify

```bash
veranad query ac get "$ENTRY" "${Q[@]}"
veranad query td get-trust-deposit "$CHAMBER_ID" "${Q[@]}"
```

```json
{ "trust_deposit": { "corporation_id": "6", "tu": "100000000000000000", "fiat_cost": "10000000000000000000" }, "tu_peg_value": "100000000000000000000" }
```

The `tu` and `fiat_cost` values are fixed-point numbers with 18 decimals (here 0.1 trust unit, before the renewal; it is 0.15 after it).

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `validator accreditation 1 is not an entry of corporation 6: not authorized` (ac 1171) | you are not the validator | use the validator's corporation |
| `effective_until must not be later than the onboarding expiration ...` (ac 1142) | end date too far | use an earlier date |
| `effective_until must not be after onboarding_exp` (ac 1142) | the same, on `set-effective-until` | use an earlier date |
| `issuance_fee_discount must be between 0 and 1` (ac 1110) | discount out of range | use a decimal from 0 to 1 |
| `a renewal keeps the fees of the entry` (ac 1110) | on a renewal, a fee differs from the entry (a flag left out counts as 0) | pass the values of the entry |

## In the frontend

The draft describes a pending tasks page listing onboarding requests to validate, and a detail card with validate, set end date and other actions.

## Next

- [Design the fee model](./41-fee-model.md).
- Spec: [Validate Onboarding](https://verana-labs.github.io/verifiable-trust-vpr-spec/#mod-ac-msg-3-validate-onboarding), [onboarding process](https://verana-labs.github.io/verifiable-trust-spec/#vt-proto-op-onboarding-process).
