---
title: Network governance
description: "The council of corporations, its proposals and votes, and how network validators are seated."
sidebar_position: 2
---

# Network governance

The network is governed by its council. The council is a group whose members are corporations. There is no token voting. Holding or bonding coins, or holding a large trust deposit, gives no say.

```mermaid
sequenceDiagram
  participant M as Member corporation
  participant C as Council
  participant N as Network
  M->>C: submit a proposal
  Note over M: each member first decides by its own rule
  M->>C: cast its vote
  C->>N: decision rule met, execute
```

## Members

- Every member is a corporation. The network refuses any other address.
- The network starts with at least three member corporations.
- Adding or removing a member, and changing the decision rule, are council decisions. A member cannot leave by itself.
- The network governance framework sets the seat criteria, terms, quorum and majorities.

## Proposals and votes

A member corporation submits a proposal that carries the actions to run. Each member corporation decides its vote under its own rule, then casts it. No delegate or service account can vote or propose for a member. A passed proposal runs all its actions together. If one action fails, the proposal is final and the council must start again with a new one.

A company with a board works the same way: each shareholder company decides internally, then sends one vote.

## What the council decides

- Network parameters, such as fees, rates and limits.
- New versions of the network governance framework.
- Network slashes and corporation exclusions.
- Exchange rates and who may update them.
- Software upgrades and the rules of the validator set.

## Network validators

Network validators run the nodes that produce blocks. The council decides who they are. They are not chosen by stake.

Ecosystem and corporation decisions never go through the council.

## Where next

- [Fees and distribution](./fees-and-distribution.md)
- [Ecosystems and governance frameworks](../ecosystems/ecosystems-and-governance-frameworks.md)
- Specification: [Network governance](https://verana-labs.github.io/verifiable-trust-vpr-spec/#network-governance)
