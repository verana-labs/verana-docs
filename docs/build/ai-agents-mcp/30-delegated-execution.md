---
title: Delegated execution and limits
description: "What a software agent may sign for a corporation in v5: delegates, VS accounts and their limits."
sidebar_position: 30
persona: ai-developer
surface: cli
verified_on: pending
---

# Delegated execution and limits

Software that acts for a corporation signs with its own account. The corporation decides which messages that account may sign and how much it may spend.

:::info Draft
This page follows the published [VPR v5 specification](https://verana-labs.github.io/verifiable-trust-vpr-spec/). No public v5 network exists yet.
:::

## Goal

You know which of the two kinds of account your agent needs and what limits it.

## Prerequisites

- A corporation. See [delegates and proposals](../ecosystems/11-delegates-and-proposals.md).

## Steps

### 1. Choose the account

| | Delegate | VS account |
|---|---|---|
| What it is | An account with a delegate authorization from the corporation | The account a registered service signs with, set on its verifiable service entry |
| Scope | The message types of its authorization | The message types of that entry: record an issuance or a presentation, validate an onboarding, store or revoke a digest, trigger the resolver |
| Exchanges | Cannot record them | Records credential issuances and presentations |

An account cannot be both a delegate and a VS account of the same corporation.

### 2. Set the limits

A delegate authorization lists message types and can set a `spend_limit`, an `expiration` and a renewal `period`, which needs an `expiration`. A VS account configuration lists message types and can set an operation budget with its own renewal `period`, and a `fee_spend_limit` per network fee period. Spend limits do not cover transaction fees: the corporation pays those only through a fee allowance granted to the delegate, or through the `fee_spend_limit` of the entry. A delegate who holds the message types that appoint other accounts can grant spending beyond its own limit, so grant those only to accounts you trust with your funds.

### 3. Know what refuses a call

The registry rejects a message the account is not authorized for, an exhausted budget, an expired authorization and a corporation that has not accepted the governance framework it needs. A delegate must also accept the corporation's governance framework. A delegate cannot pass its authorization on: `x/authz` execution is refused for registry messages.

### 4. Keep a human in the loop

The registry says what an account may do at all. Approving one specific action is your agent runtime's job, before it signs.

## Verify

A message outside the authorization is refused by the chain.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| The account cannot record an issuance | It is a delegate | Use the VS account of the entry |
| A call fails after a budget was used | The `spend_limit` is exhausted | Wait for the next period, if a period is set, or ask the corporation to raise it |

## Next

- [Delegable messages](../../reference/network/delegable-messages.md).
