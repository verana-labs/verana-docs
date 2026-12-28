---
title: Trust deposit and reputation
description: "Trust units, how they are minted, how their value declines, and why the score reflects recent paid use."
sidebar_position: 7
---

# Trust deposit and reputation

Each corporation has one trust deposit. It holds trust units (TU). A trust unit is an accounting unit. It cannot be transferred, converted or withdrawn, and it earns nothing.

```mermaid
flowchart LR
  P["Deposit part of a payment<br/>in VNA"] --> POOL["Distribution pool"]
  P -->|same value| TU["Trust units<br/>in your deposit"]
  TU -->|value per unit declines each epoch| S["Trust score"]
```

## How units are minted

When you pay or receive a fee, a part of it is set aside for trust, 5% by default. See [The business model](./business-model.md). That VNA goes to the network's distribution pool. You receive trust units of the same value at today's rate. Nothing is held in reserve, so there is nothing to withdraw.

Units are recorded per participation: one service, in one schema, in one role. An ecosystem can only sanction the units earned in its own schemas.

Creation fees mint no units. A sponsor can pay the VNA, but the units go to the corporation that did the work.

## Value declines every epoch

Each trust unit has a value in the network's main fiat currency. It starts at one unit of that currency. It falls by a small share at the end of each epoch. The defaults are one day per epoch and 0.1% per epoch. Value halves in about 693 days.

The trust score is the value of your units today: units held multiplied by the value of one unit. So the score shows recent paid use. It cannot be bought from someone else, and it fades if you stop.

## Worked example

Assume the main currency is USD, the rate is 1 VNA = 0.50 USD (an example), and the network has just started, so 1 TU is worth 1 USD.

1. A deposit part of 5 VNA is worth 2.50 USD. You receive 2.5 TU.
2. After 365 epochs, one TU is worth 1 USD × 0.999^365, about 0.694 USD. Your 2.5 TU are worth about 1.74 USD.
3. You pay another deposit part of 5 VNA, still 2.50 USD. At 0.694 USD per unit you receive about 3.602 TU.
4. You now hold about 6.102 TU, worth about 4.24 USD. You paid 5.00 USD.

The registry also remembers what you paid, 5.00 USD here. That cost is what a slash debt is based on. See [Sanctions](./sanctions.md).

## Reputation

The registry publishes balances, slash counts, exclusions and accreditations. You decide how to weigh them. A large deposit gives no vote in the network.

## Where next

- [Sanctions](./sanctions.md)
- Specification: [Trust deposit module](https://verana-labs.github.io/verifiable-trust-vpr-spec/#trust-deposit-module), [Trust unit index](https://verana-labs.github.io/verifiable-trust-vpr-spec/#trust-unit-index)
