---
title: The business model
description: "Fees on the tree, pay per issuance and verification, the payer surcharge and the reward for the wallet vendor."
sidebar_position: 9
---

# The business model

An ecosystem can charge nothing. When it charges, each accreditation in the tree sets its own fees. The registry splits each payment among those who earned it.

## The fees

- **Onboarding fees.** A validator charges an applicant to validate or renew it. See [Onboarding processes](./onboarding-processes.md).
- **Issuance fees.** Paid when a credential is issued, to the parties above the issuer.
- **Verification fees.** Paid when a credential is presented, to the parties above the verifier, the parties above the issuer, and the issuer.

The root ecosystem is paid on every paid exchange. A party that acts without an accreditation, under an open mode, sits directly under the root. Barred parties receive nothing. A validator can grant a discount to an issuer or verifier it validates. It reduces what every payee receives when that party pays.

```mermaid
flowchart TB
  V["Verifier pays"] --> E["Ecosystem"]
  V --> VG["Verifier grantor"]
  V --> IG["Issuer grantor"]
  V --> I["Issuer of the credential"]
  V --> W["Wallet vendor"]
  V --> P["Distribution pool<br/>deposit part"]
```

## Pay per issuance and per verification

When fees are due, the issuer or verifier records the exchange with a transaction before it goes on. The holder checks that it exists and refuses the exchange otherwise. A transaction is also needed to anchor a credential, and to date a presentation that counts for a period.

## Surcharge and reward

- **Payer surcharge.** The payer adds 5% of the fees, which becomes its own trust units.
- **Payee part.** 5% of each payee's share becomes its trust units. The rest is paid to its account.
- **Wallet reward.** When the other side is a Verifiable User Agent, such as a wallet, the payer also pays a reward to the vendor of that wallet. It is at most 5% of the fees, and the vendor can declare less. A barred vendor gets nothing, and nothing is added.

The 5% values are network defaults. Deposit parts are always paid in VNA.

## Example: an issuance

The schema prices in VNA. The ecosystem asks 2 VNA and the issuer grantor 1 VNA per issuance. A wallet takes part. The issuer pays 3 × (1 + 0.05 + 0.05) = 3.30 VNA.

| Party | Account | Trust units worth |
|---|---|---|
| Ecosystem | +1.9 VNA | 0.1 VNA |
| Issuer grantor | +0.95 VNA | 0.05 VNA |
| Issuer (payer) | -3.30 VNA | 0.15 VNA |
| Wallet vendor | +0.1425 VNA | 0.0075 VNA |

0.3075 VNA go to the distribution pool to back the trust units.

## Example: a verification

Per verification, the ecosystem asks 3 VNA, the verifier grantor 0.5, the issuer grantor 1.5 and the issuer 5. That is 10 VNA. A wallet presents the credential. The verifier pays 10 × 1.10 = 11 VNA.

| Party | Account | Trust units worth |
|---|---|---|
| Ecosystem | +2.85 VNA | 0.15 VNA |
| Issuer grantor | +1.425 VNA | 0.075 VNA |
| Issuer | +4.75 VNA | 0.25 VNA |
| Verifier grantor | +0.475 VNA | 0.025 VNA |
| Verifier (payer) | -11 VNA | 0.5 VNA |
| Wallet vendor | +0.475 VNA | 0.025 VNA |

1.025 VNA go to the distribution pool.

## Fiat and other coins

A schema can price in another coin or in a fiat currency. With fiat, the registry records only the deposit parts and the wallet reward, in VNA. The fee itself is settled outside the registry. Exchange rates are kept by network governance. See [Fees and distribution](../network/fees-and-distribution.md).

## Where next

- [Trust deposit and reputation](./trust-deposit-and-reputation.md)
- Build: [Design the fee model](../../build/ecosystems/41-fee-model.md)
- Specification: [Business models](https://verana-labs.github.io/verifiable-trust-vpr-spec/#business-models), [Settle exchange fees](https://verana-labs.github.io/verifiable-trust-vpr-spec/#mod-ac-msg-17-settle-exchange-fees)
