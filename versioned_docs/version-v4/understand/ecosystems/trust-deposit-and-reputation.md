---
title: Trust deposit, slashing and reputation
description: "The stake every corporation builds, how it is slashed, how it is repaid, and what reputation can be computed from public data."
sidebar_position: 7
---

# Trust deposit, slashing and reputation

:::warning Tokenomics will change after v4
The trust deposit mechanics below are those of v4. See the note on [the business model](./business-model.md).
:::

Every corporation on the registry has one trust deposit. It is not paid in up front; it grows as the corporation acts: a share of every fee it pays and every fee it receives is set aside in it. You cannot withdraw it in v4. It is the corporation's stake, and it is what an ecosystem or the network can take away when the rules are broken.

```mermaid
flowchart LR
  F[Fees paid and received] -->|a share of each| D[Trust deposit<br/>one per corporation]
  D -->|ecosystem slash| S[Burned]
  D -->|network slash| S
  C[Corporation balance] -->|repayment| D
  D -->|yield, when there is some| C
```

## How it grows

Onboarding processes grow the deposits of both applicant and validator. Issuance and verification fees grow the deposit of the payer, of every party in the tree that received a share, and of the rewarded wallets. The share is a network parameter, five percent on testnet. Creating an accreditation without a fee adds nothing.

## Yield

The specification lets a share of block rewards flow to trust deposits, up to a maximum yearly rate. A corporation can reclaim that gain, while the deposit itself stays locked. Testnet and devnet have no funding set up for it today, so deposits there earn nothing.

## Two levels of slashing

The corporation that controls an ecosystem, or a validator above the accreditation in the tree, may slash an accreditation when its owner breaks the ecosystem's governance framework. It can take at most the part of the deposit attached to that accreditation. The framework states what is slashable, how harm is assessed, and what chance the participant gets to make amends first. A slashed accreditation stops working for good. Until the corporation repays, it cannot obtain or renew an accreditation in that ecosystem.

Network governance may slash a corporation's deposit by proposal, for fraud or for breaking the network's governance framework. While a network slash is unrepaid, the corporation cannot start new activity that adds to its deposit and cannot reclaim yield, and the specification requires all its accreditations to be treated as not trustworthy.

Slashed amounts are burned. A repayment is for the exact amount owed. After a slash by network governance it is new coin from the corporation and restores the deposit. After a slash by an ecosystem or a validator, any free credit already in the deposit is used first. The slash itself remains in the history.

## Reputation

Nothing on the registry is a score. Everything needed to compute one is public: the size and age of a deposit, the volume of credentials issued and verified per ecosystem, the accreditations held and lost, every slash and every repayment. A wallet, a graph or an auditor can weigh those as they see fit, and two parties using the same weights reach the same number. The trust graph exposes the inputs; it does not impose the formula.

## Where next

- [Ecosystems and governance frameworks](./ecosystems-and-governance-frameworks.md): where slashing rules are written.
- Build: [Revoke, slash and repay](../../build/ecosystems/index.md).
- Specification: VPR v4, Trust Deposit module and the participant slashing messages.
