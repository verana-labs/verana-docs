---
title: Fees and distribution
description: "One gas price in fiat, creation fees, the distribution pool, the payout order and the burn."
sidebar_position: 3
---

# Fees and distribution

Every transaction pays a network fee in VNA, the network's coin. The fee and every deposit part go to one distribution pool. The pool is paid out at the end of each epoch.

```mermaid
flowchart TB
  F["Network fees"] --> P["Distribution pool"]
  C["Creation fees"] --> P
  D["Deposit parts and repayments"] --> P
  P --> V["1. Network validators"]
  P --> CT["2. Council treasury"]
  P --> FT["3. Foundation treasury"]
  P --> B["4. Bonded holders (off)"]
  P --> X["5. Rest is burned"]
```

## One gas price

Gas measures how much work a transaction needs. The network has one price per unit of gas, set in its main fiat currency. It is turned into VNA once per epoch, one day by default. So every node charges the same, and you can budget in fiat.

The price in VNA can at most double or halve from one epoch to the next.

- The fee you sign is a maximum. Only the required amount is taken.
- A transaction that fails after it was included still pays.
- A transaction whose fee cannot be taken is left out of the block.
- When someone else pays your fee, the gas you may ask for is capped per action.

## Creation fees

Creating a corporation, a service entry, an ecosystem, a credential schema, a governance framework document or a directly stored digest, and reserving a second identifier for a service, costs a fee set by the council in fiat. It prices the space on the ledger and limits spam. It can be zero. It is not refunded and mints no trust units.

## The payout order

At each epoch end, the pool pays in this order:

1. **Network validators**, a fixed budget per node, reduced for poor uptime. Full pay from 99% signed blocks, nothing below 90% by default.
2. **Council treasury**, its budget.
3. **Foundation treasury**, its budget.
4. **Bonded holders**, a capped yield. Bonding is not available and is off at genesis.
5. **The rest is burned.**

Budgets are set in fiat. If there is no valid exchange rate, the payout of that epoch is skipped and the pool is kept. If the pool is too small, validators are paid first.

No new VNA is ever created after launch. The supply at genesis is 1,000,000,000 VNA and can only go down.

## Exchange rates

The council creates each exchange rate and authorises who may update it, within limits on how often and how much. Without a valid rate between VNA and the main currency, minting trust units and repaying slashes stop. So paid exchanges stop, and so do creations that cost a fee. Network fees keep using the last rate.

## Where next

- [Trust deposit and reputation](../ecosystems/trust-deposit-and-reputation.md)
- Reference: [Parameters](../../reference/network/parameters.md)
- Specification: [Network fees](https://verana-labs.github.io/verifiable-trust-vpr-spec/#network-fees), [Distribution module](https://verana-labs.github.io/verifiable-trust-vpr-spec/#distribution-module)
