---
title: Sponsored corporations
description: "One corporation pays for another, and nothing else changes."
sidebar_position: 6
---

# Sponsored corporations

A corporation can pay for another one. The payer is the sponsor. This helps a party that must not hold the network coin, such as a public body. It works like a parent company that pays a subsidiary's bills: the bills are paid by someone else, but the responsibility stays.

```mermaid
sequenceDiagram
  participant S as Sponsor
  participant R as Registry
  participant C as Sponsored corporation
  S->>R: grant a sponsorship with a budget
  C->>R: choose that sponsor
  C->>R: act as usual
  R->>S: debit the sponsor's account
  Note over R,C: entries and trust units stay with the sponsored corporation
```

## Setting it up

The sponsor grants a budget by proposal. The sponsored corporation then chooses that sponsor, also by proposal. Both steps are needed. Either side can end it at any time.

The sponsor can limit which actions it pays for, how much, per which period and until when. With a period, the sponsorship renews until revoked. To lower a limit, the sponsor revokes and grants again, and the sponsored corporation chooses it again.

The sponsor also decides whether it pays network fees. This covers the transactions of delegates and VS accounts that already have a fee allowance from the sponsored corporation.

## Who pays what

While the sponsorship is active, the sponsor can pay escrow, exchange payments, wallet rewards, slash repayments, creation fees and, if it chose to, network fees. Money the sponsored corporation receives, such as fees earned as a validator, also goes to the sponsor's account. The two settle that between themselves. A refund from escrow returns to whoever funded it.

## What stays with the sponsored party

- Its accreditations, delegates, fee allowances and service accounts.
- Its trust units and its trust score.
- Its slash debts and bars.

The sponsorship adds a payer. It never gives a delegate more power. The sponsor's own deposit and debts are not affected.

## When the sponsor cannot pay

If the action is not covered, the budget is used up, or the sponsor's balance is too low, the sponsored corporation's own account pays. If that account cannot pay either, the action fails. For network fees, the transaction is left out of the block and nothing is charged.

So a sponsored corporation that keeps no funds simply stops until its sponsor can pay.

## Where next

- [Corporations and delegates](./corporations-and-delegates.md)
- Build: [Sponsor a corporation](../../build/ecosystems/13-sponsor-a-corporation.md)
- Specification: [Sponsored corporations](https://verana-labs.github.io/verifiable-trust-vpr-spec/#sponsored-corporations)
