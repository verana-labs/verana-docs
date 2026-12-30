---
title: Design the fee model
description: "Where the money goes in onboarding and in each issuance and presentation, with worked examples, and how to cap what you pay."
sidebar_position: 41
persona: ecosystem-builder
surface: cli
verified_on: local v5 chain 2026-12-30
---

# Design the fee model

Fees flow up the tree. Each accreditation states what it charges: a **validation fee** to onboard an applicant, an **issuance fee** and a **verification fee** per exchange. The network adds a trust deposit share.

## Goal

Predict what each party pays and receives, then record an issuance with a maximum.

## Prerequisites

- A [tree](./31-root-accreditation-and-grantors.md) with fees: here the root asks 2 VNA per issuance and 3 VNA per verification, the chamber 1 and 1.5.
- A [VS account](./14-register-a-verifiable-service.md) with `record-credential-issuance` or `record-credential-presentation`, and a funded paying corporation.

## The rules

- **Onboarding.** The applicant pays the validator's validation fee plus 5% into escrow. At validation, the validator receives the fee minus 5%, and 5% becomes its trust units. The applicant's 5% becomes its own trust units. A 100 VNA fee costs 105 VNA; the validator gets 95 directly.
- **Exchange.** The payer pays each beneficiary's fee, plus 5% of the fees as its own trust deposit, plus the Verifiable User Agent reward (5% by default) when the holder is a user agent. Each beneficiary receives its fee minus 5%, and 5% as trust units.
- **Discounts.** A validator can discount the issuance fees of an issuing entry, or the verification fees of a verifying entry, from 0 to 1, and never above the discount of the grantor over it.
- **Pricing.** A schema is priced in one asset: the native token, another coin or a fiat currency. With another coin, the fees are paid in that coin, and the trust deposit shares and the user agent reward in the native token at the current rate. With fiat, the fees are settled off chain, and only those shares and the reward are paid on chain. The examples below are priced in the native token.

The percentages are network parameters: `veranad query td params`.

## Worked examples

**Issuance** of a supplier credential, issued by the supplier under the chamber. Beneficiaries are the ancestors of the issuer: root (2 VNA) and chamber (1 VNA).

| | Receives | Trust units |
|---|---|---|
| Trade council (root) | 1.90 VNA | 0.10 VNA |
| Chamber (grantor) | 0.95 VNA | 0.05 VNA |
| Supplier (payer) | pays 3.15 VNA | 0.15 VNA |

With the sponsorship of [guide 13](./13-sponsor-a-corporation.md), which covers issuances and presentations, the trade council pays these amounts for the supplier. The trust units are still the supplier's.

With a user agent holder, the payer also pays 0.15 VNA: 3.30 VNA in total. That applies only when you name the user agent with `--vua-issuer-accreditation-id` as you record the issuance.

**Presentation.** The specification example adds an issuer verification fee of 5 VNA and a verifier grantor of 0.5 VNA: fees are 3 + 0.5 + 1.5 + 5 = 10 VNA. The verifier pays 11 VNA with a user agent holder.

## Steps

### 1. See who will be paid

```bash
veranad query ac beneficiaries 1 --issuer-accreditation-id "$ENTRY" "${Q[@]}"
# a presentation: run it after step 3, which creates the verifier entry
veranad query ac beneficiaries 1 --verification --issuer-accreditation-id "$ENTRY" \
  --verifier-accreditation-id <verifier-entry> "${Q[@]}"
```

### 2. Record the issuance

The issuer's VS account records it. A delegate or the corporation itself cannot. The exchange id is a UUID that the holder chose, written in lower case (on macOS, `uuidgen | tr A-F a-f`). The arguments are the corporation, the exchange id and the schema id. The issuer needs an active `ISSUER` entry: a [slash](./45-sanctions.md) deletes it, and the issuer then onboards again and sets `ENTRY` to the new id.

```bash
CREDENTIAL_DIGEST=$(openssl dgst -sha384 -binary credential.jcs | openssl base64 -A)

veranad tx ac record-issuance "$SUPPLIER" <exchange-uuid> 1 \
  --issuer-accreditation-id "$ENTRY" \
  --credential-digest "$CREDENTIAL_DIGEST" \
  --credential-valid-until 2027-06-30T00:00:00Z \
  --max-trust-fees 3000000 --max-trust-fees-set \
  --from supplier-vs --fee-granter "$SUPPLIER" "${TX[@]}"
```

`--max-trust-fees` is the most you accept as the sum of the discounted fees of the beneficiaries, in the pricing asset. The deposit share and the user agent reward come on top. Always set `--max-trust-fees-set` with it, even for 0. If the tree now asks more, nothing happens.

The credential digest is computed as the VT specification defines for the container. A schema with DIGEST or REVOCABLE_DIGEST needs it; `--credential-valid-until` goes with REVOCABLE_DIGEST only.

The chain does not remember exchange ids. A second send of the same issuance pays again. Record each one once.

### 3. Record a presentation

The verifier's VS account records it. It needs a `VERIFIER` entry. When the verifier mode of the schema is OPEN, as here, a delegate self-creates it:

```bash
veranad tx ac self-create "$SUPPLIER" verifier "$ROOT" "$SUPPLIER_VS" \
  --from supplier-ops --fee-granter "$SUPPLIER" "${TX[@]}"
```

```bash
# accreditation_id from the event
VERIFIER_ENTRY=6
```

An issuer with an active `ISSUER` entry, like the supplier here, is named by that entry; `--issuer-vs-id` is only for an issuer without one.

```bash
veranad tx ac record-presentation "$SUPPLIER" <exchange-uuid> 1 \
  --verifier-accreditation-id "$VERIFIER_ENTRY" --issuer-accreditation-id "$ENTRY" \
  --from supplier-vs --fee-granter "$SUPPLIER" "${TX[@]}"
```

Here the verifier pays 4.5 VNA of verification fees (3 to the root, 1.5 to the chamber) plus 0.225 VNA of trust deposit.

## Verify

Look for `mint_trust_units` and `credential_issuance` or `credential_presentation` in the transaction events. Fee history and revenue are indexer functions, see the [indexer specification](../../reference/specifications.md). Under REVOCABLE_DIGEST, the credential digest is stored and checked with [`get-digest`](./42-digests.md).

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `the trust fees are 3000000, more than the accepted 1000000: trust fees exceed max_trust_fees` (ac 1203) | the tree asks more than your cap | raise the cap or decline |
| `... is not the VS account of entry 7 ...: signer is not an authorized VS account` | a delegate signed | sign with the VS account |
| `participation (7, 2, ISSUER) holds active accreditation 6: invalid credential exchange` (ac 1200) | `--issuer-vs-id` while an entry exists | pass `--issuer-accreditation-id` |

## In the frontend

The draft describes fees on the accreditation detail card and the offer shown to an applicant before it starts. Exchanges are recorded by services, not from the frontend.

## Next

- [Store and revoke digests](./42-digests.md).
- Spec: [Record Credential Issuance](https://verana-labs.github.io/verifiable-trust-vpr-spec/#mod-ac-msg-10-record-credential-issuance), [Settle Exchange Fees](https://verana-labs.github.io/verifiable-trust-vpr-spec/#mod-ac-msg-17-settle-exchange-fees).
- Understand: [business model](../../understand/ecosystems/business-model.md), [trust deposit and reputation](../../understand/ecosystems/trust-deposit-and-reputation.md).
