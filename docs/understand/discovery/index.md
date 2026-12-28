---
title: Discovery
description: "Find services, credentials and ecosystems: indexers, the trust graph, trust registry queries and agent tools."
---

# Discovery

The registry records facts and announces changes. It is not built to answer questions such as "which verified shops accept this card?". Discovery tools read the registry and the public credentials, and answer.

```mermaid
flowchart LR
  R["Registry"] --> I["Indexer: history, trust resolution, queries"]
  W["Public identity documents and credentials"] --> I
  I --> G["Trust graph: search and walks"]
  I --> Q["Trust registry queries"]
  G --> A["Apps, people and AI agents"]
  Q --> A
  I --> A
```

1. [Indexing](./indexing.md): what an indexer serves and how you follow changes.
2. [Trust graph](./trust-graph.md): search by what services prove.
3. [Trust registry queries](./trqp.md): a standard way to ask who may do what.
4. [MCP](./mcp.md): tools for AI agents.
