---
title: Corporations and delegates
description: "Who acts on the registry: a group with proposals, its delegates, spend limits and service accounts."
sidebar_position: 5
---

# Corporations and delegates

A corporation is the actor of the registry. It is a group of member accounts with a decision rule. It owns services, ecosystems, accreditations and one trust deposit. It has its own account, which only the group can operate.

```mermaid
flowchart TB
  M["Members"] -->|propose and vote| P["Corporation account"]
  P -->|authorises| D["Delegate<br/>listed actions, limits"]
  P -->|sets on a service| VS["VS account<br/>the running service"]
  D -->|signs for the corporation| R[("Registry")]
  VS -->|signs for the corporation| R
  P -->|passed proposal| R
```

## Group and proposals

Members have a voting weight. The decision rule is a minimum weight of yes votes or a minimum percentage, within a voting period. A member submits a proposal, members vote, and the corporation account executes it. One member is enough to form a corporation. The account that created it keeps no special power.

Some decisions can only be made this way, such as choosing a sponsor.

## Delegates

Voting on every routine action would be slow. So a corporation authorises delegates: accounts that act for it, each for a list of actions. A delegate is usually a person or a back office system.

An authorisation can have:

- a spending limit, which can refill every period;
- an end date. With a refilling limit, this date only ends the first period. The authorisation then renews until you revoke it;
- a fee allowance, so that the corporation pays the delegate's network fees.

A delegate cannot pass its authorisation to another account through a generic forwarding tool. But a delegate allowed to grant authorisations can appoint new delegates, and their spending is not counted against its own limit. The same applies to a delegate allowed to register or update services, because it can set up VS accounts and their budgets. Give these rights only to someone you trust with your funds.

Delegates cannot record credential issuances or presentations. That is the job of the VS account. Delegates must accept the corporation's governance framework before they act.

A company that lets its accountant pay invoices up to a monthly limit does the same thing.

## VS accounts

A VS account is the account that a running service signs with. You set it on the service's registry entry. It can do only these things, and only the ones you list: record issuances and presentations, validate onboarding processes, store and revoke digests, and ask for a new trust resolution.

You can give it a spending budget and a contribution to its fee allowance, which refills every day by default. The same account can serve several services of one corporation, but never two corporations. One account cannot be both a delegate and a VS account of the same corporation.

## Where next

- [Sponsored corporations](./sponsored-corporations.md)
- Build: [Create a corporation](../../build/ecosystems/10-create-corporation.md), [Delegates and proposals](../../build/ecosystems/11-delegates-and-proposals.md)
- Specification: [Authorization and fee grants](https://verana-labs.github.io/verifiable-trust-vpr-spec/#authorization-and-fee-grants)
