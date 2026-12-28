---
title: What is Verana
description: "Open, public trust infrastructure for the verifiable internet, in one page."
sidebar_position: 1
---

# What is Verana

Verana is open, public trust infrastructure. It answers three questions. Who is allowed to issue and verify a given credential? Who is behind a service or an AI agent? How do you find services you can trust?

It is not a wallet, not an identity provider and not a certification authority. It is the public layer those things plug into.

## The problem it solves

A domain and a TLS certificate prove that you reached the right server. They do not say who operates it, what it is accredited to do, or whether a credential it issues means anything. An AI agent that talks to another agent has the same gap.

For example, a repair shop says it is an authorised repairer of a household appliance brand. Today you can only take its word, or call the brand.

## What Verana adds

**Ecosystems.** An organisation that governs a domain of trust creates an ecosystem on a public registry. It publishes its governance framework and its credential schemas. It records who may issue and who may verify each of them. In the example, the appliance brand is the ecosystem and the repair shop holds an accreditation in it.

**Identity.** A service or an AI agent becomes a Verifiable Service. It has an identifier, a DID, and it presents credentials that say what it is and who operates it. A wallet or a peer service checks them before it connects. This is called trust resolution.

**Discovery.** The registry and the published credentials are public. An indexer can follow them and answer questions about them.

```mermaid
flowchart LR
  E["Ecosystem<br/>framework, schemas, accreditations"] -->|publishes| R[("Verifiable Public Registry")]
  S["Verifiable Service<br/>or AI agent"] -->|presents credentials| W["Wallet or peer service"]
  R --> I["Indexer"]
  I -->|answers trust questions| W
```

The registry stores facts: who is registered, who is accredited and what was sanctioned. Payments are recorded in its transactions. It does not verify credentials. Verification happens on the side of the party that relies on them.

## What v5 changes

- **Accreditations.** The registry entry is called an accreditation. A service is registered once, as its own entry, and everything else points to it.
- **Delegates.** A corporation acts through delegates and through the accounts of its services.
- **Trust deposits** hold trust units. They are minted by paying, lose value over time and cannot be withdrawn.
- **Sanctions.** Slashing creates a debt and bars the party until it is repaid. Exclusion is a separate sanction.
- **Sponsors.** A corporation can pay for another one.
- **Governance.** A council of corporations governs the network. Holding tokens gives no vote.
- **Fees.** The network has one gas price, set in a fiat currency.
- **History.** The registry keeps current state only. Indexers serve lists and history.

v5 starts from a new genesis. Nothing moves over from v4. The full list is in [From v4](../../build/from-v4/index.md).

## Status

The registry, trust and indexer specifications of v5 are published as drafts of the next version. The node and the indexer are implemented in open pull requests. There is no public v5 network yet. See [Versions and roadmap](../network/versions-and-roadmap.md).

## Where next

- [How the pieces fit](./how-the-pieces-fit.md)
- [What you can do](./what-you-can-do.md)
- Specifications: [Verifiable Public Registry](https://verana-labs.github.io/verifiable-trust-vpr-spec/) and [Verifiable Trust](https://verana-labs.github.io/verifiable-trust-spec/).
