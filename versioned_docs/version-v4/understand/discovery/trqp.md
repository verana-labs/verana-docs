---
title: TRQP
description: "The ToIP Trust Registry Query Protocol, served by the indexer: authorization and recognition questions in a standard shape."
sidebar_position: 3
---

# TRQP

The Trust Registry Query Protocol is the Trust over IP standard for asking a trust registry two questions: is this entity authorized for this action on this resource under this authority, and does this authority recognise that entity. Relying parties that speak TRQP can ask Verana without learning its data model.

```mermaid
flowchart LR
  RP[Relying party<br/>speaks TRQP] -->|authorization query| IDX[Indexer<br/>TRQP endpoint]
  IDX -->|maps to| P[Participant entries<br/>on the registry]
  RP -->|recognition query| IDX
  IDX -->|maps to| E[Ecosystems and the<br/>corporations that control them]
```

## How Verana answers

An authorization query names an authority, an entity, an action and a resource, and can ask about a given time. On Verana the authority is an ecosystem's DID, the entity is a corporation's DID, the action is issuing, verifying, granting one of those two roles, or governing, and the resource is a credential schema. The indexer answers from the participant entries: an active accreditation at that time means yes. A recognition query asks whether a corporation, as authority, recognises an ecosystem: the answer is yes when that corporation controls the ecosystem. A profile endpoint describes the registry and the vocabulary it uses.

## When to use TRQP rather than the graph

TRQP is for relying parties that already integrate trust registries through the standard and want Verana to be one more. The graph and the resolve endpoint are richer: they return the Proof-of-Trust material, the chains, the snippets. A wallet integrating Verana uses the resolve endpoint; a national infrastructure that federates registries through TRQP uses TRQP.

## Where next

- Reference: the TRQP routes in the [Indexer API](../../reference/indexer-api/index.md).
- Specification: [ToIP TRQP](https://trustoverip.github.io/tswg-trust-registry-protocol/); Indexer v4, TRQP section.
