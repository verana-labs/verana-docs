---
title: Run the graph and search
description: "What the draft v5 graph needs: one indexer, and no v5 release yet."
sidebar_position: 21
persona: operator
surface: indexer
verified_on: pending
---

# Run the graph and search

The graph is a read-only index that searches published credentials and walks between services. It follows one v5 [indexer](./20-indexer.md) and reads nothing else (except governance framework documents, if you enable their text search).

:::info Draft
This page follows the draft [Verana Graph v5 specification](https://github.com/verana-labs/verana-spec/pull/154), an open pull request. No v5 graph or search software exists yet, so there is nothing to install.
:::

## What the draft requires

- One v5 indexer. The graph subscribes to its resolver change stream and builds its records from Resolve.
- It keeps its last applied block across restarts, so it resumes where it stopped.
- Its queries answer `503` until it has finished its first load. Its status route answers all along.
- It may be configured with a list of ecosystems, which becomes the default text scope of a search.

See the [Graph API](../../reference/graph/index.md). For v4 networks, use the [v4 guide](https://docs.verana.io/docs/build/run-infrastructure/graph-and-search).
