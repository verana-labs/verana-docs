---
title: Trust graph
description: "A search index over services, credentials, ecosystems and accreditations."
sidebar_position: 2
---

# Trust graph

:::info Draft
This page follows the draft [Verana Graph v5 specification](https://github.com/verana-labs/verana-spec/pull/154), an open pull request. No v5 release exists yet.
:::

Sometimes you do not know the identifier you are looking for. You want "a verified travel agency in France that accepts my loyalty card". The trust graph answers that kind of question. It follows one indexer and links what it holds into a graph.

```mermaid
flowchart LR
  CO["Corporation"] --> SVC["Service"]
  SVC -->|presents| CR["Credential"]
  CR -->|issued by| ISS["Issuer"]
  CR -->|follows| SC["Credential schema"]
  SC -->|belongs to| EC["Ecosystem"]
  ISS -->|accredited in| EC
  SVC -->|declares| EP["Endpoint"]
```

## What you can do

- Search the facts stated in published credentials, with filters and free text.
- Rank and browse five kinds of result: services, ecosystems, corporations, credential schemas and service endpoints.
- Walk the links: who issued this, which chain of validators stands behind an issuer, which credentials a service presents.

## What to keep in mind

- Results contain trusted entries by default. Credential schemas are the exception: they are listed without a trust check.
- The graph holds the current state, not the history.
- It is public and needs no account.
- A search result is not a verification. It tells you where to look. Before you rely on a service, [resolve its trust](../identity/trust-resolution.md) yourself.

## Next

- [Indexing](./indexing.md)
- [Graph reference](../../reference/graph/index.md)
