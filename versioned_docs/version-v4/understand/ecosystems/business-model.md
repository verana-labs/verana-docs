---
title: The business model
description: "Validation fees, pay per issuance and verification, how fees flow along the tree, pricing assets and exchange rates, rewards for wallets."
sidebar_position: 6
---

# The business model

:::warning Tokenomics will change after v4
The fee and trust deposit mechanics on this page are those of v4. Tokenomics updates are on the [roadmap](https://github.com/verana-labs/verana-spec/blob/main/ROADMAP.md) for v5. Design against the model, not the numbers.
:::

An ecosystem can run on Verana without charging anything. When it does charge, the registry settles the fees, shares them along the participant tree, and grows every party's trust deposit as a side effect. Three kinds of fees exist, all recorded on the accreditation of the party that charges them.

## Validation fees

A validator charges a fee for validating an applicant. The applicant pays it when it applies; the registry holds it in escrow and releases it on validation. The ecosystem charges the participants it validates, grantors charge the issuers and verifiers they validate, issuers may charge the holders they onboard. A renewal pays again.

## Pay per issuance and pay per verification

An issuer may owe a fee each time it issues a credential of the schema, and a verifier each time it verifies one. For an issuance, the fee is the sum of what every accreditation above the issuer in the tree charges. For a verification, it is the sum of what every accreditation above the verifier charges, plus what the credential's issuer and every accreditation above the issuer charge. Revoked and slashed accreditations receive nothing. The payer settles the fee by recording a session on the registry before the exchange, and the specification requires the receiving agent to check that session and to refuse an exchange that has none.

```mermaid
flowchart TB
  V[Verifier pays] -->|ecosystem fee| E[Ecosystem]
  V -->|grantor fee| VG[Verifier grantor]
  V -->|grantor fee| IG[Issuer grantor]
  V -->|issuer fee| I[Issuer of the credential]
  V -->|reward| W[Wallet and user agent]
  V -->|share of fees| D[Verifier's trust deposit]
```

## Where the money goes

On every fee paid, the payer adds a share set by the network (five percent on testnet) to its own trust deposit. The same share of every amount received goes to the recipient's deposit, and the recipient can spend the rest. When the session names a wallet and a user agent, the payer also pays two further shares, set at ten percent each on testnet, to reward them: the business model pays the software that protects the user. Because the deposit grows with activity and cannot be withdrawn, long-standing participants accumulate a stake that signals their history.

## Pricing assets and exchange rates

Each schema prices its fees in one asset. The network's coin is the simplest. A schema can also use another coin that exists on the chain. The trust unit is a stable unit of account converted to coin at transaction time through an exchange rate that network governance maintains and bounds; it protects an ecosystem from pricing a validation at a coin amount whose value swings. With a fiat currency, the fee itself is paid off chain; the payer still pays the trust deposit shares and the wallet rewards on chain. Trust deposits are always in the network's coin.

Exchange rates are owned by network governance, not by ecosystems: governance creates a rate and authorises an operator to refresh it within limits (a minimum interval, a maximum deviation), so the oracle stays responsive and bounded. An expired or disabled rate blocks the transactions that depend on it rather than charging an unknown amount. Testnet and devnet have no exchange rates today, so fee-bearing actions work only for schemas priced in the network's coin.

## A worked example

An issuer grantor charges 1000 units to validate an issuer; the issuer pays 1050: 1000 go to escrow, 50 to its own deposit. On validation the grantor receives 950 and its deposit grows by 50. Later the issuer issues a credential under a schema where the ecosystem charges 10 per issuance and the grantor 5: it pays 15, plus 10 percent for the wallet, 10 percent for the user agent and 5 percent to its deposit, 18.75 in total.

## What the frontend supports today

The v4 frontend creates schemas priced in the network's coin only, and pays fees in that coin. Schemas priced in another asset remain browsable, but their fee-bearing actions are disabled. The frontend does not offer to reclaim yield on trust deposits.

## Where next

- [Trust deposit, slashing and reputation](./trust-deposit-and-reputation.md).
- Build: [Design the fee model](../../build/ecosystems/index.md); [Pay per issuance and verification](../../build/verifiable-services/index.md).
- Specification: VPR v4, Participant sessions, Exchange Rate module, Trust Deposit module.
