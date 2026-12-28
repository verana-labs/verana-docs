---
title: The Verifiable Public Registry
description: "What the registry holds, what it leaves to indexers, and what it never does."
sidebar_position: 1
---

# The Verifiable Public Registry

A Verifiable Public Registry (VPR) is a public ledger of the facts that trust decisions rely on. The Verana network is an implementation of it, a blockchain built with the Cosmos SDK.

```mermaid
flowchart TB
  CO["Corporations"] --> VS["Verifiable services"]
  CO --> EC["Ecosystems"] --> CS["Credential schemas"]
  VS --> AC["Accreditations"]
  CS --> AC
  CO --> TD["Trust deposits"]
  CO --> DE["Delegations, sponsorships"]
  VS --> DI["Digests"]
```

## What it holds

- Corporations, each with its group account.
- Verifiable service entries. Each identifier, today a DID, is registered once and owned by one corporation. Other entries point to it, so an identifier can be rotated in one place.
- Ecosystems, governance framework versions and acceptances.
- Credential schemas and their accreditations.
- Trust deposits, slash debts and exclusions.
- Delegate authorisations, fee allowances and sponsorships.
- Credential digests, exchange rates and network parameters.

## Current state only

The registry keeps what is valid now. An expired or revoked accreditation is deleted. Issuances and presentations are recorded as events and not stored. Lists by any field, history and former identifiers come from an indexer, which builds them from the transactions and events.

Think of a shop window that shows today's prices, and a ledger in the back that keeps every past price.

## What it never does

It does not resolve a DID, fetch a credential or decide whether someone is trustworthy. Wallets, services and resolvers do that from public facts. This keeps the registry independent of DID methods and credential formats.

## Who can write

You write as a corporation, directly by proposal or through authorised accounts. Network settings are changed only by the [council](./network-governance.md). Accounts the council authorises update exchange rates. Each transaction pays a [network fee](./fees-and-distribution.md).

## Where next

- [Network governance](./network-governance.md)
- [Indexing](../discovery/indexing.md)
- Reference: [Message catalog](../../reference/network/message-catalog.md), [Parameters](../../reference/network/parameters.md)
- Specification: [Verifiable Public Registry](https://verana-labs.github.io/verifiable-trust-vpr-spec/)
